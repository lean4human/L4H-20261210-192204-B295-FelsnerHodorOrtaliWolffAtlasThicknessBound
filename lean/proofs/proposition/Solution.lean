-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.Poset.AtlasThickness.FunctionalBound

open D5.S3.Combinatorics.Poset.AtlasThickness

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hBound
  obtain ⟨bound, hBound⟩ := hBound
  obtain ⟨m, _, _, hThree, _, hNoAtlas⟩ :=
    dimension_three_unbounded_atlas_thickness (bound 3)
  unfold HasRealizer at hThree
  obtain ⟨rank, hRankInjective, hRealizes⟩ := hThree
  have hFaithful : Function.Injective (fun x i => rank i x) := by
    intro x y hxy
    exact hRankInjective (0 : Fin 3) (congrFun hxy (0 : Fin 3))
  obtain ⟨k, hk, charts, hChartInjective, hCover⟩ :=
    hBound 3 (Word m) _ rank hFaithful
  apply hNoAtlas k hk charts
  refine ⟨hChartInjective, ?_⟩
  intro x
  obtain ⟨j, hj⟩ := hCover x
  refine ⟨j, ?_⟩
  intro y
  exact (hRealizes x y).trans (hj y)
