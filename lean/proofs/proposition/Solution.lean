-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.MutualVisibility.AndrasfaiActual

open D5.S3.Combinatorics.Graph.MutualVisibility

theorem wishpool_solution : wishpool_target_prop := by
  have hcount (m : ℕ) : A391632.count m = Andrasfai.count m := by
    change Nat.card (Configuration (Andrasfai.host m)) = Andrasfai.count m
    unfold Andrasfai.count
    rw [Nat.card_eq_fintype_card]
  unfold wishpool_target_prop A391632.generatingSeries
  simp only [hcount]
  exact AndrasfaiActual.result
