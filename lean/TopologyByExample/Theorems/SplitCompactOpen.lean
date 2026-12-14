/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.UnequalFactors
public import Mathlib.Topology.NoetherianSpace

/-!
# Compact-open group operations on products

When all homeomorphisms split, the two coordinate restrictions identify each
homeomorphism. If the two factor groups are discrete in the compact-open
topology, the product space therefore has a discrete homeomorphism group too.

In the other direction, suppose Y is T₁ with only finite compact subsets.
A compact subset of X × Y lies on finitely many horizontal slices, each compact.
The tube lemma on these slices shows that acting on Y alone embeds its
homeomorphism group continuously. Restriction to a vertical line then recovers
the operations on that group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Testing the compact open complement of a point determines each homeomorphism
by the image of the omitted point. -/
public theorem discrete_of_noetherian_uniquelyHomogeneous [NoetherianSpace X]
    [T1Space X] [UniquelyHomogeneousSpace X] :
    @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  rw [discreteTopology_iff_isOpen_singleton]
  intro f
  rcases isEmpty_or_nonempty X with hempty | h
  · have he : ({f} : Set (X ≃ₜ X)) = univ :=
      eq_univ_of_forall fun _ ↦ Homeomorph.ext fun x ↦ isEmptyElim x
    rw [he]
    exact isOpen_univ
  obtain ⟨x⟩ := h
  have he : {f} = {g : X ≃ₜ X | MapsTo g {x}ᶜ {f x}ᶜ} := by
    ext g
    constructor
    · rintro rfl z hz he
      exact hz (g.injective he)
    · intro hg
      have he : g.symm (f x) = x := by
        by_contra hn
        exact hg (show g.symm (f x) ∈ ({x}ᶜ : Set X) from hn) (g.apply_symm_apply _)
      exact (UniquelyHomogeneousSpace.out x (f x)).unique (g.symm_apply_eq.mp he).symm rfl
  rw [he]
  have hk : IsCompact ({x}ᶜ : Set X) := noetherianSpace_iff_isCompact.mp inferInstance _
  exact (ContinuousMap.isOpen_setOfPred_mapsTo hk
    (isClosed_singleton (x := f x)).isOpen_compl).preimage continuous_induced_dom

private theorem continuous_restriction {Z : Type} [TopologicalSpace Z]
    {F : Z → Y ≃ₜ Y} (hf : @Continuous _ _ _ (compactOpenHomeoTopology Y) F)
    (i : C(X, Y)) (p : C(Y, X)) (r : Z → X ≃ₜ X)
    (hr : ∀ z x, p (F z (i x)) = r z x) :
    @Continuous _ _ _ (compactOpenHomeoTopology X) r := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  rw [continuous_induced_rng]
  have hc : Continuous (fun z ↦ p.comp ((F z).toContinuousMap.comp i)) :=
    (ContinuousMap.continuous_postcomp p).comp
      ((ContinuousMap.continuous_precomp i).comp (continuous_induced_dom.comp hf))
  exact hc.congr fun z ↦ ContinuousMap.ext (hr z)

variable [Nonempty X] [Nonempty Y]

/-- For a product with only coordinatewise homeomorphisms, discrete factor groups
give a compact-open topological homeomorphism group. -/
public theorem SplitsProduct.discrete (h : SplitsProduct X Y)
    (hx : @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X))
    (hy : @DiscreteTopology (Y ≃ₜ Y) (compactOpenHomeoTopology Y)) :
    CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  choose f g he using h
  have cf : Continuous f := continuous_restriction continuous_id
    ⟨fun u ↦ (u, y), continuous_id.prodMk continuous_const⟩ ⟨Prod.fst, continuous_fst⟩ f
    (fun e u ↦ congrArg (fun a : X × Y ≃ₜ X × Y ↦ (a (u, y)).1) (he e))
  have cg : Continuous g := continuous_restriction continuous_id
    ⟨fun v ↦ (x, v), continuous_const.prodMk continuous_id⟩ ⟨Prod.snd, continuous_snd⟩ g
    (fun e v ↦ congrArg (fun a : X × Y ≃ₜ X × Y ↦ (a (x, v)).2) (he e))
  have : DiscreteTopology (X × Y ≃ₜ X × Y) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    have hs : {e} = (f ⁻¹' {f e}) ∩ (g ⁻¹' {g e}) := by
      ext u
      refine ⟨by rintro rfl; exact ⟨rfl, rfl⟩, fun hu ↦ ?_⟩
      exact (he u).trans ((congrArg₂ Homeomorph.prodCongr hu.1 hu.2).trans (he e).symm)
    rw [hs]
    exact ((isOpen_discrete _).preimage cf).inter ((isOpen_discrete _).preimage cg)
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩

omit [Nonempty Y] in
/-- Failure of the compact-open group condition passes from a T₁ factor with
only finite compact sets to its product with any nonempty space. -/
public theorem notCog_prod_of_finite_compacts (hk : ∀ K : Set Y, IsCompact K → K.Finite)
    (hn : ¬ CompactOpenHomeoGroup Y) [T1Space Y] : ¬ CompactOpenHomeoGroup (X × Y) := by
  intro h
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  let L (f : Y ≃ₜ Y) := (Homeomorph.refl X).prodCongr f
  have hc : Continuous L := by
    rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
    intro K hK U hu
    change IsOpen {f | MapsTo (L f) K U}
    apply isOpen_iff_mem_nhds.mpr
    intro f hf
    have hs (y : Y) : ∀ᶠ g in 𝓝 f, ∀ x : X, (x, y) ∈ K → (x, g y) ∈ U := by
      let S := Prod.fst '' (K ∩ Prod.snd ⁻¹' {y})
      have hS : IsCompact S :=
        (hK.inter_right (isClosed_singleton.preimage continuous_snd)).image continuous_fst
      have hsub : S ×ˢ {f y} ⊆ U := by
        rintro ⟨x, v⟩ ⟨⟨⟨a, b⟩, ⟨hab, rfl⟩, rfl⟩, rfl⟩
        exact hf hab
      obtain ⟨V, W, _, hw, hv, hy, hVW⟩ :=
        generalized_tube_lemma hS isCompact_singleton hu hsub
      have he : Continuous (fun g : Y ≃ₜ Y ↦ g y) :=
        (show Continuous (fun g : C(Y, Y) ↦ g y) from continuous_eval_const _).comp
          (continuous_induced_dom (f := Homeomorph.toContinuousMap))
      filter_upwards [he.continuousAt (hw.mem_nhds (hy (mem_singleton _)))] with g hg
      exact fun x hx ↦ hVW ⟨hv ⟨(x, y), ⟨hx, rfl⟩, rfl⟩, hg⟩
    have hp := hk _ (hK.image continuous_snd)
    filter_upwards [(eventually_all_finite hp).mpr (fun y _ ↦ hs y)] with g hg
    exact fun z hz ↦ hg z.2 (mem_image_of_mem _ hz) z.1 hz
  obtain ⟨x⟩ := ‹Nonempty X›
  let i : C(Y, X × Y) := ⟨fun y ↦ (x, y), continuous_const.prodMk continuous_id⟩
  let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  apply hn
  constructor
  · exact continuous_restriction (h.continuous_comp.comp
      ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))) i p _ (fun _ _ ↦ rfl)
  · exact continuous_restriction (h.continuous_symm.comp hc) i p _ (fun _ _ ↦ rfl)

end TopologyByExample.HomeoGroups
