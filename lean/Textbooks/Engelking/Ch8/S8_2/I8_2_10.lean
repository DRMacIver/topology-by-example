import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_4.I3_4_20
import Engelking.Ch8.S8_2.I8_2_9
open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: every point `y` of a uniform space whose topology is induced by `U` has, for each
entourage `V ∈ U`, an open neighbourhood `H` with `H × H ⊆ V`. -/
private theorem exists_nbhd_square_subset_8_2_10 {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hind : InducedBy U (inferInstance : TopologicalSpace Y))
    (V : Set (Y × Y)) (hV : V ∈ U) (y : Y) :
    ∃ H : Set Y, IsNbhd y H ∧ ∀ a ∈ H, ∀ b ∈ H, (a, b) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  have hWu : W ∈ @uniformity Y hU.uniformSpace := by
    rw [hU.uniformity_eq]
    exact (hU.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
  have hball := @SetRel.ball_mem_nhds Y hU.uniformSpace y W hWu
  obtain ⟨H, hHsub, hHo, hyH⟩ := @mem_nhds_iff Y hU.uniformSpace.toTopologicalSpace _ _ |>.1 hball
  refine ⟨H, ⟨(hind H).2 hHo, hyH⟩, fun a ha b hb => hWV ?_⟩
  have ha' : (a, y) ∈ W := hHsub ha
  have hb' : (b, y) ∈ W := hHsub hb
  exact ⟨y, ha', (isDiag_mem_swap_iff (hU.diag W hW) y b).1 hb'⟩

/-- Auxiliary (Engelking 8.2.8, proved here directly): an equicontinuous family with respect to a
uniformity `𝒰` inducing the topology of `Y` is evenly continuous. -/
private theorem isEvenlyContinuousFamily_of_equicontinuous_8_2_10 {X : Type*} [TopologicalSpace X]
    {Y : Type*} [TopologicalSpace Y] (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U (inferInstance : TopologicalSpace Y)) (F : Set (X → Y))
    (hF : IsEquicontinuousWrt U F) : IsEvenlyContinuousFamily F := by
  intro x y H hH
  -- a ball `B(y, V) ⊆ H` coming from the induced topology
  obtain ⟨V, hV, hballH⟩ := (hind H).1 hH.1 y hH.2
  -- a triangle entourage `W` with `W ∘ W ⊆ V`
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  obtain ⟨G, hG, hGW⟩ := hF x W hW
  -- an open neighbourhood `H'` of `y` whose pairs all lie in `W`
  obtain ⟨H', hH'nb, hH'sq⟩ := exists_nbhd_square_subset_8_2_10 hU hind W hW y
  refine ⟨G, H', hG, hH'nb, fun f hf hfx x' hx' => ?_⟩
  have h1 : (y, f x) ∈ W := hH'sq y hH'nb.2 (f x) hfx
  have h2 : (f x, f x') ∈ W := hGW f hf x' hx'
  exact hballH (hWV ⟨f x, h1, h2⟩)

/-- Engelking 8.2.10. Ascoli's theorem. Let `X` be a k-space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`.
A closed subset `F` of `Y^X = C(X, Y)`, with the compact-open topology, is compact if and only if `F` is
equicontinuous with respect to `𝒰` and, for every `x ∈ X`, the set of values `{f x : f ∈ F}` has compact closure. -/
theorem isCompact_iff_isEquicontinuous_and_pointwise_isCompact_closure {X : Type u} [TopologicalSpace X]
    (hX : IsKSpace X) {Y : Type v} [TopologicalSpace Y] (hY : IsTychonoff Y)
    (U : Set (Set (Y × Y))) (hU : IsUniformityOnSpace Y U)
    (F : Set C(X, Y)) (hF : @IsClosed C(X, Y) ContinuousMap.compactOpen F) :
    @IsCompact C(X, Y) ContinuousMap.compactOpen F ↔
      (IsEquicontinuousWrt U ((fun f : C(X, Y) => (f : X → Y)) '' F) ∧
        ∀ x : X, IsCompact (closure ((fun f : C(X, Y) => f x) '' F))) := by
  obtain ⟨hUu, hind⟩ := hU
  have hYreg : IsRegularSpace Y := by
    obtain ⟨h1, _⟩ := isTychonoff_iff.1 hY
    exact isRegularSpace_iff.2 ⟨h1, inferInstance⟩
  constructor
  · intro hc
    obtain ⟨hEv, hK⟩ :=
      (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).1 hc
    refine ⟨?_, hK⟩
    refine isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure hY U hUu hind _ ?_ hEv ?_
    · rintro _ ⟨g, -, rfl⟩
      exact g.continuous
    · intro x
      rw [Set.image_image]
      exact hK x
  · rintro ⟨hEq, hK⟩
    have hEv := isEvenlyContinuousFamily_of_equicontinuous_8_2_10 U hUu hind _ hEq
    exact (isCompact_iff_evenlyContinuous_and_compact_closure_image X Y hX hYreg F hF).2 ⟨hEv, hK⟩

end Engelking
