import Mathlib

open SimpleGraph PowerSeries

/-- Original graph index n = m + 1. -/
abbrev A391632.Vertex (m : ℕ) := ZMod (3 * m + 2)

private instance a391632ModulusNeZero (m : ℕ) : NeZero (3 * m + 2) := ⟨by omega⟩

/-- The Cayley graph with connection representatives 1, 4, ..., 3m+1. -/
def A391632.host (m : ℕ) : SimpleGraph (A391632.Vertex m) where
  Adj u v := (v - u).val % 3 = 1
  symm := ⟨by
    intro u v h
    have hn : v - u ≠ 0 := by intro hz; simp [hz] at h
    have hb := ZMod.val_lt (v - u)
    have hp := (ZMod.val_pos).mpr hn
    rw [show u - v = -(v - u) by ring, ZMod.neg_val, ite_eq_right hn]
    omega⟩
  loopless := ⟨by intro u h; simp at h⟩

/-- Every distinct selected pair admits a shortest walk in the original
graph whose selected vertices are just its two endpoints. -/
def A391632.Visible {V : Type*} [DecidableEq V]
    (H : SimpleGraph V) (S : Finset V) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, u ≠ v →
    ∃ p : H.Walk u v, p.length = H.dist u v ∧
      ∀ z ∈ p.support, z ∈ S → z = u ∨ z = v

/-- Cardinality of all labelled mutual-visibility subsets. -/
noncomputable def A391632.count (m : ℕ) : ℕ :=
  Nat.card {S : Finset (A391632.Vertex m) // A391632.Visible (A391632.host m) S}

/-- Coefficient n for n ≥ 1 counts subsets of the original nth graph. -/
noncomputable def A391632.generatingSeries : PowerSeries ℚ :=
  X * PowerSeries.mk (fun m => (A391632.count m : ℚ))

/-- Howroyd's conjectured ordinary generating function in OEIS A391632. -/
def wishpool_target_prop : Prop :=
  A391632.generatingSeries =
    (X * (4 - 19 * X + 33 * X^2 - 40 * X^3 + 8 * X^4)) *
      (1 - 10 * X + 29 * X^2 - 32 * X^3 + 8 * X^4)⁻¹
