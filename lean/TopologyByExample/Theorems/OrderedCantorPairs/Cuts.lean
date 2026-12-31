/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.DiscreteSubset

/-!
# Clopen cuts avoiding finitely many links

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u

namespace Extension

variable {X : Type u} [TopologicalSpace X]

theorem discrete_tips : IsDiscrete (range (@tip X)) := by
  apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
  intro B hb
  have hc : IsClosed B := by
    rw [← image_preimage_eq_of_subset hb]
    exact closed_tips _
  exact ⟨B, hc, inter_eq_left.mpr hb⟩

/-- Compact sets involve only finitely many pairs. -/
theorem finite_tips {K : Set (Extension X)} (hk : IsCompact K) : (tip ⁻¹' K).Finite := by
  have hc : IsClosed (range (@tip X)) := by rw [← image_univ]; exact closed_tips _
  have hf := (hk.inter_right hc).finite (discrete_tips.mono inter_subset_right)
  exact (hf.preimage tip_injective.injOn).subset fun e he ↦ ⟨he, mem_range_self e⟩

/-- The endpoints attached to new points of the subspace. -/
def ends (S : Set (Extension X)) : Set X :=
  Edge.left '' (tip ⁻¹' S) ∪ Edge.right '' (tip ⁻¹' S)

omit [TopologicalSpace X] in
theorem ends_finite {S : Set (Extension X)} (hf : (tip ⁻¹' S).Finite) : (ends S).Finite :=
  (hf.image _).union (hf.image _)

/-- A clopen set avoiding all relevant endpoints remains clopen in the
subspace, even though it need not be closed in the entire extension. -/
theorem clopen_trace {S : Set (Extension X)} {V : Set X}
    (ho : IsClopen V) (hd : Disjoint V (ends S)) :
    IsClopen ((Subtype.val : S → Extension X) ⁻¹' (base '' V)) := by
  refine ⟨isOpen_compl_iff.mp ?_, (embedding.isOpenMap V ho.2).preimage continuous_subtypeVal⟩
  let W := base '' Vᶜ ∪ tip '' (tip ⁻¹' S)
  have hpre : base ⁻¹' W = Vᶜ := by ext x; simp [W]
  have hw : IsOpen W := by
    rw [open_iff, hpre]
    refine ⟨ho.1.isOpen_compl, fun e he ↦ ?_⟩
    have hm : tip e ∈ S := by simpa [W] using he
    have ha : e.left ∈ Vᶜ := fun h ↦ Set.disjoint_left.mp hd h (Or.inl ⟨e, hm, rfl⟩)
    have hb : e.right ∈ Vᶜ := fun h ↦ Set.disjoint_left.mp hd h (Or.inr ⟨e, hm, rfl⟩)
    exact ⟨mem_nhdsWithin_of_mem_nhds (ho.1.isOpen_compl.mem_nhds ha),
      mem_nhdsWithin_of_mem_nhds (ho.1.isOpen_compl.mem_nhds hb)⟩
  have he : ((Subtype.val : S → Extension X) ⁻¹' (base '' V))ᶜ = Subtype.val ⁻¹' W := by
    ext ⟨x, hx⟩
    cases x <;> simp [W, hx]
  rw [he]
  exact hw.preimage continuous_subtypeVal

/-- A base point outside the finite set of endpoints can be separated
by a clopen set from any other point in the subspace. -/
theorem cut [ZeroDimensionalSpace X] [T1Space X] {S : Set (Extension X)}
    (hf : (tip ⁻¹' S).Finite) {x : X} (hx : x ∉ ends S) (hs : base x ∈ S)
    (y : S) (hne : base x ≠ y.val) :
    ∃ U : Set S, IsClopen U ∧ (⟨base x, hs⟩ : S) ∈ U ∧ y ∉ U := by
  have ht := (ends_finite hf).union ((finite_singleton y.val).preimage base_injective.injOn)
  obtain ⟨V, hv, hV, hsub⟩ := exists_isClopen_mem_of_isOpen ht.isClosed.isOpen_compl
    (show x ∈ (ends S ∪ base ⁻¹' {y.val})ᶜ from fun h ↦ h.elim hx hne)
  refine ⟨_, clopen_trace hv (Set.disjoint_left.mpr fun _ ha hb ↦ hsub ha (Or.inl hb)),
    ⟨x, hV, rfl⟩, ?_⟩
  rintro ⟨z, hz, he⟩
  exact hsub hz (Or.inr he)

end Extension

end TopologyByExample.OrderedCantorPairs
