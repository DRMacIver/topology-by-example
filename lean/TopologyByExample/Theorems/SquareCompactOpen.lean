/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.RigidSquare
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The compact-open topology on homeomorphisms of a square

When every homeomorphism acts coordinatewise up to swapping the factors,
the two coordinates on the diagonal determine it up to two choices. This
transfers discreteness to the square. When compact subsets are finite, the
action on the first coordinate embeds the original homeomorphism group.
This transfers a failure of the topological group property to the square.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X]

private theorem continuous_diagonal {Y : Type} [TopologicalSpace Y]
    {F : Y → X × X ≃ₜ X × X}
    (hc : @Continuous _ _ _ (compactOpenHomeoTopology (X × X)) F)
    (p : X × X → X) (hp : Continuous p)
    (r : Y → X ≃ₜ X) (hr : ∀ y x, p (F y (x, x)) = r y x) :
    @Continuous _ _ _ (compactOpenHomeoTopology X) r := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
  intro K hk U hu
  let d : X → X × X := fun x ↦ (x, x)
  have he : {y | MapsTo (r y) K U} =
      (fun y ↦ (F y).toContinuousMap) ⁻¹'
      {f : C(X × X, X × X) | MapsTo f (d '' K) (p ⁻¹' U)} := by
    ext y
    change MapsTo (r y) K U ↔ MapsTo (F y) (d '' K) (p ⁻¹' U)
    constructor
    · rintro h _ ⟨x, hx, rfl⟩
      change p (F y (x, x)) ∈ U
      exact (hr y x).symm ▸ h hx
    · intro h x hx
      rw [← hr]
      exact h (mem_image_of_mem d hx)
  change IsOpen {y | MapsTo (r y) K U}
  rw [he]
  exact (ContinuousMap.isOpen_setOfPred_mapsTo (hk.image (continuous_id.prodMk continuous_id))
    (hu.preimage hp)).preimage (continuous_induced_dom.comp hc)

/-- On a square with no other homeomorphisms, discreteness passes to the square. -/
theorem square_discrete [T1Space X]
    (hd : @DiscreteTopology (X ≃ₜ X) (compactOpenHomeoTopology X))
    (h : RigidSquare X) :
    CompactOpenHomeoGroup (X × X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  have : T1Space (X × X ≃ₜ X × X) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  have hex (e : X × X ≃ₜ X × X) : ∃ f g : X ≃ₜ X,
      (∀ x, (e (x, x)).1 = f x) ∧ (∀ x, (e (x, x)).2 = g x) ∧
      (e = f.prodCongr g ∨ e = (g.prodCongr f).trans (Homeomorph.prodComm X X)) := by
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨f, g, fun _ ↦ rfl, fun _ ↦ rfl, .inl rfl⟩
    · exact ⟨g, f, fun _ ↦ rfl, fun _ ↦ rfl, .inr rfl⟩
  choose f g hf hg hb using hex
  have cf : Continuous f := continuous_diagonal continuous_id _ continuous_fst f hf
  have cg : Continuous g := continuous_diagonal continuous_id _ continuous_snd g hg
  have : DiscreteTopology (X × X ≃ₜ X × X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro e
    let S := (f ⁻¹' {f e}) ∩ (g ⁻¹' {g e})
    have ho : IsOpen S := ((isOpen_discrete _).preimage cf).inter ((isOpen_discrete _).preimage cg)
    have hs : S.Finite := by
      refine (finite_singleton ((g e).prodCongr (f e) |>.trans (Homeomorph.prodComm X X))
        |>.insert ((f e).prodCongr (g e))).subset ?_
      rintro u ⟨hu, hv⟩
      change f u = f e at hu
      change g u = g e at hv
      rw [mem_insert_iff, mem_singleton_iff, ← hu, ← hv]
      exact hb u
    have he : e ∈ S := ⟨rfl, rfl⟩
    simpa [inter_eq_right.mpr (singleton_subset_iff.mpr he)] using
      ho.sdiff (hs.sdiff (t := {e})).isClosed
  exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩


/-- If compact sets are finite, failure of continuity of the homeomorphism
group operations passes to the square. -/
theorem square_not_cog (hk : ∀ K : Set X, IsCompact K → K.Finite)
    (hn : ¬ CompactOpenHomeoGroup X) : ¬ CompactOpenHomeoGroup (X × X) := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × X ≃ₜ X × X) := compactOpenHomeoTopology (X × X)
  let L (f : X ≃ₜ X) := f.prodCongr (Homeomorph.refl X)
  have hc : Continuous L := by
    rw [continuous_iff_continuousAt]
    intro f
    change Tendsto L (𝓝 f) (𝓝 (L f))
    conv => arg 3; rw [nhds_induced]
    rw [tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro K hK U hu hmap
    have hf : K.Finite :=
      ((hk _ (hK.image continuous_fst)).prod (hk _ (hK.image continuous_snd))).subset
        fun p hp ↦ ⟨mem_image_of_mem _ hp, mem_image_of_mem _ hp⟩
    change ∀ᶠ g in 𝓝 f, ∀ z ∈ K, L g z ∈ U
    apply (eventually_all_finite hf).mpr
    intro z hz
    have he : Continuous (fun g : X ≃ₜ X ↦ g z.1) :=
      (show Continuous (fun g : C(X, X) ↦ g z.1) from continuous_eval_const _).comp
        (continuous_induced_dom (f := Homeomorph.toContinuousMap))
    exact ((he.prodMk (continuous_const (y := z.2))).continuousAt
      (hu.mem_nhds (hmap hz)))
  apply hn
  constructor
  · exact continuous_diagonal (h.continuous_comp.comp
      ((hc.comp continuous_fst).prodMk (hc.comp continuous_snd))) _ continuous_fst _
      (fun _ _ ↦ rfl)
  · exact continuous_diagonal (h.continuous_symm.comp hc) _ continuous_fst _ (fun _ _ ↦ rfl)

end TopologyByExample.HomeoGroups
