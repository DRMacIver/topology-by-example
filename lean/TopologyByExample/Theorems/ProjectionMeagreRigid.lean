/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Spaces.RigidDendrite

/-!
# Rigidity of the finite-support tree

Puncturing the tree at the branch point with index `k` leaves exactly
`k + 3` path components. The open components of the punctured dendrite meet
the dense tree, and two points in one component can be joined in the
punctured tree by truncating a path. All other points have order at most
two. Thus every homeomorphism fixes the dense set of branch points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection.MeagreTree

open RigidDendriteConstruction

/-- At least `m` different path components remain after removal of `x`. -/
private def separates (x : Tree) (m : ℕ) : Prop :=
  ∃ p : Fin m → Tree, (∀ i, p i ≠ x) ∧ Pairwise fun i j ↦ ¬ JoinedIn {x}ᶜ (p i) (p j)

private theorem separates.map {x : Tree} {m : ℕ} (h : separates x m) (e : Tree ≃ₜ Tree) :
    separates (e x) m := by
  obtain ⟨p, hp, hs⟩ := h
  refine ⟨e ∘ p, fun i ↦ e.injective.ne (hp i), fun i j hij h ↦ hs hij ?_⟩
  have hh := h.map e.symm.continuous.continuousOn
  simp only [Function.comp_apply, Homeomorph.symm_apply_apply] at hh
  refine hh.mono ?_
  rintro _ ⟨a, ha, rfl⟩ he
  exact ha (e.symm_apply_eq.mp he)

private theorem separates_branch (k : ℕ) : separates (branch k) (k + 3) := by
  obtain ⟨U, ho, hn, hd, _, _, hc⟩ := branchPoint_complement_partition k
  choose p hp hm using fun i ↦ dense.inter_open_nonempty _ (ho i)
    ((hn i).mono inter_subset_left)
  let q : Fin (k + 3) → Tree := fun i ↦ ⟨p i, hm i⟩
  refine ⟨q, fun i hi ↦ ?_, fun i j hij h ↦ ?_⟩
  · have hi' : p i ∈ ({branchPoint k}ᶜ : Set RigidDendrite) := hc ▸ mem_iUnion.mpr ⟨i, hp i⟩
    exact hi' (congrArg Subtype.val hi)
  obtain ⟨γ, hγ⟩ := h
  let V := ⋃ l, ⋃ (_ : l ≠ i), U l
  have hv : IsOpen V := isOpen_iUnion fun l ↦ isOpen_iUnion fun _ ↦ ho l
  let f := Subtype.val ∘ γ
  have hs : range f ⊆ U i ∪ V := by
    rintro _ ⟨t, rfl⟩
    have ht : f t ∈ ({branchPoint k}ᶜ : Set RigidDendrite) :=
      fun he ↦ hγ t (Subtype.ext he)
    rw [← hc] at ht
    obtain ⟨l, hl⟩ := mem_iUnion.mp ht
    by_cases hli : l = i
    · exact Or.inl (hli ▸ hl)
    exact Or.inr (mem_iUnion.mpr ⟨l, mem_iUnion.mpr ⟨hli, hl⟩⟩)
  have h0 : p i ∈ range f := ⟨0, congrArg Subtype.val γ.source⟩
  have h1 : p j ∈ range f := ⟨1, congrArg Subtype.val γ.target⟩
  have hj : p j ∈ V := mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨hij.symm, hp j⟩⟩
  obtain ⟨x, _, hx, hx'⟩ := isPreconnected_range (continuous_subtypeVal.comp γ.continuous)
    (U i) V (ho i) hv hs ⟨p i, h0, hp i⟩ ⟨p j, h1, hj⟩
  obtain ⟨l, hl⟩ := mem_iUnion.mp hx'
  obtain ⟨hli, hxl⟩ := mem_iUnion.mp hl
  exact disjoint_left.mp (hd hli) hxl hx

private theorem separates.le {x : Tree} {m n : ℕ} (h : separates x m)
    (V : Fin n → Set RigidDendrite) (hv : ∀ j, IsPreconnected (V j))
    (hc : (⋃ j, V j) = {x.val}ᶜ) : m ≤ n := by
  have := ambient_locallyPathConnected
  obtain ⟨p, hp, hs⟩ := h
  have hm (i) : ∃ j, (p i).val ∈ V j := by
    rw [← mem_iUnion, hc]
    exact fun he ↦ hp i (Subtype.ext he)
  choose f hf using hm
  have hinj : Function.Injective f := by
    intro i j e
    by_contra hij
    apply hs hij
    have ho : IsOpen ({x.val}ᶜ : Set RigidDendrite) := isOpen_compl_singleton
    have hsub : V (f i) ⊆ {x.val}ᶜ := hc ▸ subset_iUnion V (f i)
    have hi := hsub (hf i)
    have hpath := ho.connectedComponentIn.isConnected_iff_isPathConnected.mp
      (isConnected_connectedComponentIn_iff.mpr hi)
    have hj : (p j).val ∈ V (f i) := e.symm ▸ hf j
    have hj' := (hv (f i)).subset_connectedComponentIn (hf i) hsub hj
    have hjoined := (hpath.joinedIn _ (mem_connectedComponentIn hi) _ hj').mono
      (connectedComponentIn_subset _ _)
    exact (joinedIn ho hjoined).mono fun _ h he ↦ h (congrArg Subtype.val he)
  simpa using Fintype.card_le_of_injective f hinj

private theorem branch_fixed (e : Tree ≃ₜ Tree) (k : ℕ) : e (branch k) = branch k := by
  have h := (separates_branch k).map e
  have hx : (e (branch k)).val ∈ range branchPoint := by
    by_contra hn
    obtain ⟨V, hv, hc⟩ := (nonBranchPoint_complement_le_two hn).1
    have := h.le V hv hc
    omega
  obtain ⟨l, hl⟩ := hx
  have he : branch l = e (branch k) := Subtype.ext hl
  rw [← he] at h ⊢
  obtain ⟨U, -, -, -, hu, -, hu'⟩ := branchPoint_complement_partition l
  have hkl := h.le U hu hu'
  have h' := (separates_branch l).map e.symm
  rw [he, Homeomorph.symm_apply_apply] at h'
  obtain ⟨V, -, -, -, hv, -, hv'⟩ := branchPoint_complement_partition k
  have hlk := h'.le V hv hv'
  exact congrArg branch (by omega)

/-- Every homeomorphism of the finite-support tree is the identity. -/
theorem rigid : RigidSpace Tree := by
  refine ⟨fun e ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  exact congrFun (Continuous.ext_on dense_branch e.continuous continuous_id
    (fun _ ⟨k, hk⟩ ↦ hk ▸ branch_fixed e k)) x

end TopologyByExample.IndependentProjection.MeagreTree
