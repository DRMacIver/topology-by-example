/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Tags
import all TopologyByExample.Spaces.TightSigma.TagsRigid
import TopologyByExample.Theorems.Category
import Mathlib.Topology.Connected.LocallyConnected

/-!
# Compact intersections and local connectedness with comparison tags

Saturation includes both endpoints of every comparison. A cover of the
trace of a compact saturated set thus lifts to a cover of the whole set
after closing the cover under finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TightTags

variable {X : Type} [o : LinearOrder X] [TopologicalSpace X]

local notation "P" => Point X o
local notation "ι" => Point.old (o := o)
local notation "A" => Point.a (o := o)
local notation "B" => Point.b (o := o)
local notation "C" => Point.c (o := o)

/-- Each tag has an original point above it. -/
theorem dense : DenseRange ι := by
  have step (x : X) {p : P} (h : ι x ⤳ p) : p ∈ closure (range ι) :=
    closure_mono (singleton_subset_iff.mpr (mem_range_self x))
      (specializes_iff_mem_closure.mp h)
  rintro (x | x | x | z)
  · exact subset_closure (mem_range_self x)
  · exact step _ (old_a x)
  · exact step _ ((old_a x).trans (a_b x))
  · exact step _ ((old_a _).trans (left z))

/-- Baireness passes from the dense original subspace. -/
theorem baire [BaireSpace X] : BaireSpace P :=
  baireSpace_of_isInducing_of_denseRange oldEmbedding.isInducing dense

/-- The components of open sets are closed under generalization.
Their traces are open by local connectedness. -/
theorem localConnected [LocallyConnectedSpace X] : LocallyConnectedSpace P := by
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro U hu p _
  have step {x y : P} (h : x ⤳ y) (hy : y ∈ connectedComponentIn U p) :
      x ∈ connectedComponentIn U p := by
    have hyu := connectedComponentIn_subset U p hy
    have pc : IsPreconnected ({y, x} : Set P) :=
      isPreconnected_singleton.subset_closure (subset_insert _ _)
        (insert_subset (specializes_iff_mem_closure.mp h) subset_closure)
    rw [connectedComponentIn_eq hy]
    exact pc.subset_connectedComponentIn (mem_insert _ _)
      (insert_subset hyu (singleton_subset_iff.mpr (h.mem_open hu hyu))) (by simp)
  refine ⟨isOpen_iff_mem_nhds.mpr ?_, fun x ↦ step (old_a x), fun x ↦ step (a_b x),
    fun z h ↦ ⟨step (left z) h, step (right z) h⟩⟩
  intro x hx
  have hx' : x ∈ ι ⁻¹' U := connectedComponentIn_subset U p hx
  apply Filter.mem_of_superset (hu.1.connectedComponentIn.mem_nhds (mem_connectedComponentIn hx'))
  intro y hy
  change ι y ∈ connectedComponentIn U p
  rw [connectedComponentIn_eq hx]
  exact connectedComponentIn_mono _ (image_preimage_subset ι U)
    (oldEmbedding.continuous.continuousOn.mapsTo_connectedComponentIn hx' hy)

private theorem outside {K : Set P} (hk : IsCompact K) : (K \ range ι).Finite := by
  refine hk.induction_on (p := fun T ↦ (T \ range ι).Finite)
    (by simp) (fun _ _ h ht ↦ ht.subset (sdiff_subset_sdiff_left h))
    (fun _ _ hs ht ↦ by rw [union_sdiff_distrib]; exact hs.union ht) ?_
  have fin (F G : Set X) (H : Set (Edge X)) (hf : F.Finite) (hg : G.Finite) (hh : H.Finite) :
      (traceSet F G H \ range ι).Finite := by
    refine (((hf.image A).union (hg.image B)).union (hh.image C)).subset ?_
    rintro (x | x | x | z) ⟨h, hn⟩
    · exact (hn (mem_range_self x)).elim
    · exact Or.inl (Or.inl (mem_image_of_mem A h))
    · exact Or.inl (Or.inr (mem_image_of_mem B h))
    · exact Or.inr (mem_image_of_mem C h)
  have tag (x : X) : IsOpen (traceSet {x} {x} ∅) :=
    ⟨isOpen_univ, fun _ _ ↦ trivial, fun _ h ↦ h, fun _ h ↦ False.elim h⟩
  rintro (x | x | x | z) _
  · exact ⟨_, mem_nhdsWithin_of_mem_nhds (oldEmbedding.isOpen_range.mem_nhds (mem_range_self x)),
      by simp⟩
  · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((tag x).mem_nhds rfl),
      fin _ _ _ (by simp) (by simp) (by simp)⟩
  · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((tag x).mem_nhds rfl),
      fin _ _ _ (by simp) (by simp) (by simp)⟩
  · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((around z).mem_nhds rfl),
      fin _ _ _ (by simp) (by simp) (by simp)⟩

private def enlarge (U : Set X) : Set P := {p | match p with
  | .old x | .a x | .b x => x ∈ U
  | .c z => z.val.1 ∈ U ∧ z.val.2 ∈ U}

private theorem compact_trace {K : Set P} (hk : IsCompact K) (sk : IsSaturated K) :
    IsCompact (ι ⁻¹' K) := by
  classical
  refine isCompact_of_finite_subcover fun {I} U hu hcov ↦ ?_
  let V (F : Finset I) := ⋃ i ∈ F, U i
  have op (F) : IsOpen (enlarge (V F)) :=
    ⟨isOpen_biUnion fun i _ ↦ hu i, fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩
  have mon : Monotone (fun F ↦ enlarge (V F)) := by
    intro F G h
    have sub : V F ⊆ V G := by
      intro x hx
      obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨i, h hi, hm⟩
    rintro (x | x | x | z) hx
    · exact sub hx
    · exact sub hx
    · exact sub hx
    · exact ⟨sub hx.1, sub hx.2⟩
  have cover : K ⊆ ⋃ F, enlarge (V F) := by
    intro p hp
    have above (x : X) (h : ι x ⤳ p) : ∃ i, x ∈ U i :=
      mem_iUnion.mp (hcov (isSaturated_iff_forall_specLE.mp sk p hp _
        (specLE_iff_specializes.mpr h)))
    have single (x : X) (h : ι x ⤳ p) : ∃ F, x ∈ V F := by
      obtain ⟨i, hi⟩ := above x h
      exact ⟨{i}, mem_iUnion₂.mpr ⟨i, by simp, hi⟩⟩
    apply mem_iUnion.mpr
    cases p with
    | old x => exact single x (specializes_refl _)
    | a x => exact single x (old_a x)
    | b x => exact single x ((old_a x).trans (a_b x))
    | c z =>
      obtain ⟨i, hi⟩ := above _ ((old_a _).trans (left z))
      obtain ⟨j, hj⟩ := above _ ((old_a _).trans ((a_b _).trans (right z)))
      exact ⟨{i, j}, mem_iUnion₂.mpr ⟨i, by simp, hi⟩, mem_iUnion₂.mpr ⟨j, by simp, hj⟩⟩
  obtain ⟨F, hf⟩ := hk.elim_directed_cover _ op cover mon.directed_le
  exact ⟨F, fun _ hx ↦ hf hx⟩

/-- Intersect the compact traces and add back the finitely many remaining tags. -/
theorem coherent [T2Space X] : CoherentSpace P := by
  refine ⟨fun S T hs ss ht st ↦ ?_⟩
  have hc := (compact_trace hs ss).inter (compact_trace ht st)
  have hf : ((S ∩ T) \ range ι).Finite := (outside hs).subset fun _ hz ↦ ⟨hz.1.1, hz.2⟩
  have eq : ι '' (ι ⁻¹' S ∩ ι ⁻¹' T) ∪ ((S ∩ T) \ range ι) = S ∩ T := by
    rw [← preimage_inter, image_preimage_eq_inter_range, inter_union_sdiff]
  rw [← eq]
  exact (hc.image oldEmbedding.continuous).union hf.isCompact

open Cardinal in
omit [TopologicalSpace X] in
/-- The extra points fit in two copies of the space and a subset of its square. -/
theorem size (h : #X ≤ continuum) : #P ≤ continuum := by
  let f : X ⊕ X ⊕ X ⊕ Edge X → P := Sum.elim ι (Sum.elim A (Sum.elim B C))
  have hf : Function.Surjective f := by
    rintro (x | x | x | z)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    · exact ⟨.inr (.inr (.inl x)), rfl⟩
    · exact ⟨.inr (.inr (.inr z)), rfl⟩
  apply (mk_le_of_surjective hf).trans
  simp only [mk_sum, lift_id]
  have ha := aleph0_le_continuum
  refine add_le_of_le ha h (add_le_of_le ha h (add_le_of_le ha h ?_))
  refine (mk_le_of_injective (Subtype.val_injective (p := fun z : X × X ↦ z.1 < z.2))).trans ?_
  rw [mk_prod, lift_id]
  exact mul_le_of_le ha h h

end TopologyByExample.TightTags
