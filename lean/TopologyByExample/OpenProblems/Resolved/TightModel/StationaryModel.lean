/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.OpenProblems.Resolved.TightModel.Heights

/-!
# Elementary submodels with prescribed stationary heights

At a closure point the height of the union is exactly the point.
A finite list of arbitrary ground parameters can be included.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ z δ A R S : ZFSet.{u}}

private theorem mono_insert {i j : ZFSet.{u}} (h : i ⊆ j) : insert z i ⊆ insert z j :=
  fun _ h' ↦ ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp h').imp_right fun h' ↦ h h')

/-- At a cofinal closure point all countable ordinals in the hull are below it. -/
theorem height_at (hδ : δ ∈ aleph1In V) (hne : δ ≠ ∅)
    (ha : insert z δ ⊆ A)
    (h : ∀ i ∈ δ, ∃ b ∈ δ, i ∈ b ∧ ∃ j ∈ δ, HeightBound V A R z b j) :
    Model.height V (skolemHull A R (insert z δ)) = δ := by
  have hn : ∃ x, x ∈ δ := by
    by_contra h
    apply hne
    exact ZFSet.ext fun x ↦ iff_of_false (fun hx ↦ h ⟨x, hx⟩) (ZFSet.notMem_empty x)
  let I := {x : ZFSet.{u} // x ∈ δ}
  have he : Nonempty I := ⟨⟨_, hn.choose_spec⟩⟩
  let X (i : I) := insert z i.val
  have ho := isOrdinal_aleph1In.mem hδ
  have hs (i : I) : X i ⊆ A := fun _ h ↦ ha (mono_insert (ho.subset_of_mem i.property) h)
  have hd (i j : I) : ∃ k : I, X i ⊆ X k ∧ X j ⊆ X k := by
    have hi := ho.mem i.property
    have hj := ho.mem j.property
    rcases hi.mem_trichotomous hj with h | h | h
    · exact ⟨j, mono_insert (hj.subset_of_mem h), fun _ h ↦ h⟩
    · obtain rfl := Subtype.ext h
      exact ⟨i, fun _ h ↦ h, fun _ h ↦ h⟩
    exact ⟨i, fun _ h ↦ h, mono_insert (hi.subset_of_mem h)⟩
  have hu (x) : x ∈ insert z δ ↔ ∃ i : I, x ∈ X i := by
    constructor
    · intro hx
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact ⟨he.some, ZFSet.mem_insert _ _⟩
      obtain ⟨b, hb, hxb, -⟩ := h _ hx
      exact ⟨⟨b, hb⟩, ZFSet.mem_insert_of_mem _ hxb⟩
    rintro ⟨i, hi⟩
    exact mono_insert (ho.subset_of_mem i.property) hi
  ext x
  rw [Model.height, ZFSet.mem_inter]
  refine ⟨fun ⟨hx, hx'⟩ ↦ ?_, fun hx ↦
    ⟨skolemHull_subset_base ha (ZFSet.mem_insert_of_mem z hx),
      isOrdinal_aleph1In.isTransitive.mem_trans hx hδ⟩⟩
  obtain ⟨i, hi⟩ := (skolemHull_directed_union X hs hd hu _).mp hx
  obtain ⟨b, hb, hib, j, hj, _, -, rfl, _, -, rfl, hh⟩ := h _ i.property
  have hsub : X i ⊆ X ⟨b, hb⟩ := mono_insert ((ho.mem hb).subset_of_mem hib)
  exact ho.subset_of_mem hj (hh _ (skolemHull_mono (hs i) (hs ⟨b, hb⟩) hsub hi) hx')

/-- Any stationary set contains the height of a submodel containing a fixed parameter. -/
theorem stationary_param (hs : IsStationaryIn V S) (hz : z ∈ V) :
    ∃ θ K, Model V θ K ∧ z ∈ K ∧ Model.height V K ∈ S := by
  obtain ⟨θ, hθ, hr, h1, hzA⟩ := exists_regular_uncountable_cardinal_with hz
  have hA := heredCardLtIn_mem hθ
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hA
  have hi (i) (hi : i ∈ aleph1In V) := stage_model hθ hr h1 hz hzA hR hw hi
  obtain ⟨C, hC, hcl, h⟩ := cofinal_club (height_def hA hR hz) (by
    intro i hi'
    obtain ⟨H, hsub⟩ := hi i hi'
    have hj := union_mem_of_isOrdinal isOrdinal_aleph1In H.height_mem
      (isLimitOrdinal_aleph1In.2.2 i hi')
    refine ⟨_, hj, ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)), _,
      (mem_powersetIn hA).mpr ⟨insert_mem hz (trans aleph1In_mem hi'), hsub⟩, rfl,
      _, (mem_powersetIn hA).mpr ⟨H.elem.1, H.elem.2.2.1⟩, rfl, fun k hk hk' ↦ ?_⟩
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨hk, hk'⟩)))
  obtain ⟨δ, hδ, hc⟩ := hs.2 _ hC hcl
  obtain ⟨H, ha⟩ := hi _ (hs.1 hδ)
  refine ⟨θ, _, H, skolemHull_subset_base ha (ZFSet.mem_insert _ _), ?_⟩
  rwa [height_at (hs.1 hδ) (h _ hc).1 ha (h _ hc).2]

/-- The stationary-height choice for a finite list of parameters. -/
theorem stationary_model (hs : IsStationaryIn V S) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, Model V θ K ∧ Model.height V K ∈ S ∧ ∀ x ∈ l, x ∈ K := by
  have pack : ∃ z ∈ V, ∀ θ K, Model V θ K → z ∈ K → ∀ x ∈ l, x ∈ K := by
    induction l with
    | nil => exact ⟨∅, empty_mem _, by simp⟩
    | cons x l ih =>
      obtain ⟨y, hy, h⟩ := ih fun _ hx ↦ hl _ (List.mem_cons_of_mem x hx)
      refine ⟨_, pair_mem (hl x (List.mem_cons_self)) hy, fun θ K H hz z h' ↦ ?_⟩
      rcases List.mem_cons.mp h' with rfl | h'
      · exact (H.unpair hz).1
      exact h _ _ H (H.unpair hz).2 z h'
  obtain ⟨z, hz, h⟩ := pack
  obtain ⟨θ, K, H, hk, hδ⟩ := stationary_param hs hz
  exact ⟨_, _, H, hδ, h _ _ H hk⟩

end TopologyByExample.Forcing.TreePromises
