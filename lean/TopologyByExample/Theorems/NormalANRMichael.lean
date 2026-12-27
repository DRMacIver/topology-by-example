/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalANR

/-!
# A left inverse continuous at an embedded copy

Isolate all the points outside an embedded copy of an absolute
neighbourhood retract. Normality of this Michael modification follows
if disjoint relatively closed sets already admit disjoint neighbourhoods
in the ambient space. The construction works in every universe.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.IsNormalANR

universe u

variable {Y K : Type u} [TopologicalSpace Y] [t : TopologicalSpace K] [T1Space K]
  {e : Y → K}

/-- If disjoint closed sets have disjoint ambient neighbourhoods,
an absolute neighbourhood retract for normal spaces has a left inverse
continuous at each point of its image. -/
theorem leftInverse_continuousAt (hY : IsNormalANR Y) (he : IsEmbedding e)
    (hsep : ∀ A B : Set Y, IsClosed A → IsClosed B → Disjoint A B →
      SeparatedNhds (e '' A) (e '' B)) :
    ∃ f : K → Y, LeftInverse f e ∧ ∀ y, ContinuousAt f (e y) := by
  classical
  have h_inj := he.injective
  have h_orig := he.isInducing.nhds_eq_comap
  let τ : TopologicalSpace K := {
    IsOpen U := ∀ y, e y ∈ U → U ∈ 𝓝 (e y)
    isOpen_univ := fun _ _ ↦ univ_mem
    isOpen_inter _ _ hu hv := fun y h ↦ inter_mem (hu y h.1) (hv y h.2)
    isOpen_sUnion _ h := fun y hy ↦ by
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hy
      exact mem_of_superset (h U hu y hx) (subset_sUnion_of_mem hu) }
  have hle : τ ≤ t := by
    let _ := t
    intro U ho y hy
    exact ho.mem_nhds hy
  have hn (y) : @nhds K τ (e y) = @nhds K t (e y) := by
    refine le_antisymm (nhds_mono hle) ?_
    intro U h
    obtain ⟨V, hv, ho, hy⟩ := mem_nhds_iff.mp h
    exact mem_of_superset (ho y hy) hv
  have hs (S T : Set K) (hc : @IsClosed K τ T) (hd : Disjoint S T)
      (U : Set K) (ho : @IsOpen K t U) (hi : e '' (e ⁻¹' S) ⊆ U) :
      @IsOpen K τ (S ∪ (U \ T)) := by
    let _ := t
    intro y hy
    rcases hy with h | h
    · exact mem_of_superset (inter_mem (ho.mem_nhds (hi ⟨y, h, rfl⟩))
        (hc.isOpen_compl y (disjoint_left.mp hd h))) subset_union_right
    exact mem_of_superset (inter_mem (ho.mem_nhds h.1) (hc.isOpen_compl y h.2))
      subset_union_right
  have ht : @T1Space K τ := t1Space_antitone hle inferInstance
  have hi : IsClosedEmbedding e := by
    refine ⟨⟨isInducing_iff_nhds.mpr fun y ↦ ?_, h_inj⟩,
      isOpen_compl_iff.mp fun y h ↦ (h (mem_range_self y)).elim⟩
    rw [hn]
    exact h_orig y
  have : NormalSpace K := by
    constructor
    intro S T hS hT hd
    obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := hsep _ _ (hS.preimage hi.continuous)
      (hT.preimage hi.continuous) (hd.preimage e)
    refine ⟨_, _, hs S T hT hd U hu hU, hs T S hS hd.symm V hv hV, subset_union_left,
      subset_union_left, disjoint_left.mpr ?_⟩
    rintro x (a | a) (b | b)
    · exact disjoint_left.mp hd a b
    · exact b.2 a
    · exact a.2 b
    exact disjoint_left.mp hd' a.1 b.1
  obtain ⟨W, r, ho, hw, hr, heq⟩ := hY.2.2.2 K e inferInstance ht hi
  let f := Function.extend Subtype.val r (fun _ ↦ hY.2.2.1.some)
  have hf : f ∘ (Subtype.val : W → K) = r := extend_comp Subtype.val_injective _ _
  refine ⟨f, fun y ↦ (congrFun hf ⟨e y, hw (mem_range_self y)⟩).trans (heq y _), fun y ↦ ?_⟩
  have hc : ContinuousAt f (e y) := by
    rw [← ho.isOpenEmbedding_subtypeVal.continuousAt_iff
      (x := (⟨e y, hw (mem_range_self y)⟩ : W)), hf]
    exact hr.continuousAt
  let _ := t
  rw [ContinuousAt, ← hn]
  exact hc

/-- For a dense embedding it suffices to separate the traces, since
disjointness is detected on the dense subspace. -/
theorem leftInverse_continuousAt_of_dense (hY : IsNormalANR Y) (he : IsDenseEmbedding e) :
    ∃ f : K → Y, LeftInverse f e ∧ ∀ y, ContinuousAt f (e y) := by
  have := hY.1
  apply hY.leftInverse_continuousAt he.isEmbedding
  intro A B hA hB hd
  obtain ⟨U, V, hu, hv, hU, hV, h⟩ := normal_separation hA hB hd
  obtain ⟨S, hs, rfl⟩ := he.isEmbedding.isInducing.isOpen_iff.mp hu
  obtain ⟨T, ht, rfl⟩ := he.isEmbedding.isInducing.isOpen_iff.mp hv
  refine ⟨S, T, hs, ht, image_subset_iff.mpr hU, image_subset_iff.mpr hV, ?_⟩
  by_contra hn
  obtain ⟨y, hy⟩ := he.dense.exists_mem_open (hs.inter ht) (not_disjoint_iff.mp hn)
  exact disjoint_left.mp h hy.1 hy.2

end TopologyByExample.IsNormalANR
