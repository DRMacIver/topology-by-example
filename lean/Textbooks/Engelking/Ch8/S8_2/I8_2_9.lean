import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_2.I8_2_D_evenly_continuous_recalled
open Set Topology
namespace Engelking

/-- Auxiliary: every point `y` of a uniform space whose topology is induced by `U` has, for each
entourage `V ∈ U`, an open neighbourhood `H` with `H × H ⊆ V`. -/
private theorem exists_nbhd_square_subset {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))}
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

/-- Engelking 8.2.9. Let `X` be a topological space, `Y` a Tychonoff space and `𝒰` a uniformity on `Y`
inducing its topology. If a family `F` of continuous maps `X → Y` is evenly continuous, and for each
`x ∈ X` the set `{f x : f ∈ F}` has compact closure, then `F` is equicontinuous with respect to `𝒰`. -/
theorem isEquicontinuousWrt_of_isEvenlyContinuousFamily_of_isCompact_closure
    {X : Type*} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (hY : IsTychonoff Y) (U : Set (Set (Y × Y))) (hU : IsUniformity U)
    (hind : InducedBy U (inferInstance : TopologicalSpace Y))
    (F : Set (X → Y)) (hF : ∀ f ∈ F, Continuous f)
    (hev : IsEvenlyContinuousFamily F)
    (hcompact : ∀ x : X, IsCompact (closure ((fun f : X → Y => f x) '' F))) :
    IsEquicontinuousWrt U F := by
  -- Tychonoff-ness and continuity of the members of `F` are not needed for this argument.
  have _ : IsTychonoff Y := hY
  have _ : ∀ f ∈ F, Continuous f := hF
  intro x V hV
  -- For each point `y`, a small open neighbourhood `H y` (all of whose pairs lie in `V`), and the
  -- neighbourhoods `G y` of `x`, `H' y` of `y` supplied by even continuity at `(x, y)`.
  have hsmall : ∀ y : Y, ∃ H : Set Y, IsNbhd y H ∧ ∀ a ∈ H, ∀ b ∈ H, (a, b) ∈ V :=
    fun y => exists_nbhd_square_subset hU hind V hV y
  choose H hHnb hHV using hsmall
  have hev' : ∀ y : Y, ∃ (G : Set X) (H' : Set Y), IsNbhd x G ∧ IsNbhd y H' ∧
      ∀ f ∈ F, f x ∈ H' → ∀ x' ∈ G, f x' ∈ H y :=
    fun y => hev x y (H y) (hHnb y)
  choose G H' hG hH' hGH using hev'
  -- The closure of `{f x : f ∈ F}` is compact, so finitely many `H' y` cover it.
  have hcov : ∀ y ∈ closure ((fun f : X → Y => f x) '' F), H' y ∈ 𝓝 y := fun y _ =>
    (hH' y).1.mem_nhds (hH' y).2
  obtain ⟨t, -, hsub⟩ := (hcompact x).elim_nhds_subcover H' (fun y hy => hcov y hy)
  refine ⟨⋂ y ∈ t, G y, ⟨isOpen_biInter_finset fun y _ => (hG y).1,
    mem_iInter₂.2 fun y _ => (hG y).2⟩, ?_⟩
  intro f hf x' hx'
  have hfx : f x ∈ closure ((fun f : X → Y => f x) '' F) :=
    subset_closure (mem_image_of_mem _ hf)
  obtain ⟨y, hyt, hfy⟩ := mem_iUnion₂.1 (hsub hfx)
  have h1 : f x' ∈ H y := hGH y f hf hfy x' (mem_iInter₂.1 hx' y hyt)
  have h2 : f x ∈ H y := hGH y f hf hfy x (hG y).2
  exact hHV y _ h2 _ h1

end Engelking
