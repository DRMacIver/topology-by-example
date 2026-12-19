/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreCuts
import all TopologyByExample.Theorems.ProjectionMeagreWeak
import all TopologyByExample.Theorems.ProjectionMeagreCuts
import all TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Spaces.RigidDendrite
import all TopologyByExample.Theorems.ProjectionMeagreTree
import all TopologyByExample.Theorems.ProjectionMeagreRigid

/-!
# Point orders in the weak trees

A path in the compact dendrite that avoids a point can be truncated while
still avoiding that point. The truncated endpoints eventually lie in the
open path components of the original endpoints. Thus the path components
after deleting a point can be read off in the compact dendrite, and the
branch points still have distinct orders in the weak topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction

variable {b : Bool}

private theorem joined {x y z : Tree b} (h : JoinedIn {x.val}ᶜ y.val z.val) :
    JoinedIn {x}ᶜ y z := by
  have hy : y ∈ ({x}ᶜ : Set (Tree b)) := fun he ↦ h.source_mem (congrArg Tree.val he)
  have hz : z ∈ ({x}ᶜ : Set (Tree b)) := fun he ↦ h.target_mem (congrArg Tree.val he)
  obtain ⟨γ, hγ⟩ := h
  have hm := MeagreTree.eventually_mapsTo isOpen_compl_singleton
    (isCompact_range γ.continuous) (range_subset_iff.mpr hγ)
  have ht : ∀ᶠ n : ℕ in atTop,
      MapsTo (trunc (n + 1)) (range γ) {x.val}ᶜ := (tendsto_add_atTop_nat 1).eventually hm
  obtain ⟨n, hn, h₁, h₂⟩ := (ht.and
    (((cut_converges y).eventually (pathComponentIn_mem_nhds
      (isOpen_compl_singleton.mem_nhds hy))).and ((cut_converges z).eventually
        (pathComponentIn_mem_nhds (isOpen_compl_singleton.mem_nhds hz))))).exists
  have hj : JoinedIn {x}ᶜ (cut b n y.val) (cut b n z.val) := by
    refine ⟨γ.map (continuous_cut b n), fun t he ↦ ?_⟩
    exact hn (mem_range_self t) (congrArg Tree.val he)
  exact JoinedIn.trans (JoinedIn.trans h₁ hj) (JoinedIn.symm h₂)

private def separates (x : Tree b) (m : ℕ) : Prop :=
  ∃ p : Fin m → Tree b, (∀ i, p i ≠ x) ∧ Pairwise fun i j ↦ ¬ JoinedIn {x}ᶜ (p i) (p j)

private theorem separates.map {x : Tree b} {m : ℕ} (h : separates x m) (e : Tree b ≃ₜ Tree b) :
    separates (e x) m := by
  obtain ⟨p, hp, hs⟩ := h
  refine ⟨e ∘ p, fun i ↦ e.injective.ne (hp i), fun i j hij h ↦ hs hij ?_⟩
  have hh := h.map e.symm.continuous.continuousOn
  simp only [Function.comp_apply, Homeomorph.symm_apply_apply] at hh
  refine hh.mono ?_
  rintro _ ⟨a, ha, rfl⟩ he
  exact ha (e.symm_apply_eq.mp he)

private theorem separates_branch (b : Bool) (k : ℕ) : separates (branch b k) (k + 3) := by
  obtain ⟨p, hp, hs⟩ := MeagreTree.separates_branch k
  have hm (i) : ∃ n, (p i).val ∈ stage b n := by
    obtain ⟨m, hn⟩ := (p i).property
    exact (initial_sub b m).imp fun _ h ↦ h (fun e he ↦ hn e he.le)
  let r (i) : Tree b := ⟨(p i).val, hm i⟩
  refine ⟨r, fun i h ↦ hp i (Subtype.ext (congrArg Tree.val h)), fun i j hij h ↦ hs hij ?_⟩
  have hj : JoinedIn {branchPoint k}ᶜ (p i).val (p j).val := by
    refine (h.map continuous_val.continuousOn).mono ?_
    rintro _ ⟨y, hy, rfl⟩ he
    exact hy (Tree.ext he)
  exact (MeagreTree.joinedIn isOpen_compl_singleton hj).mono
    fun _ h' he ↦ h' (congrArg Subtype.val he)

private theorem separates.le {x : Tree b} {m n : ℕ} (h : separates x m)
    (V : Fin n → Set RigidDendrite) (hv : ∀ j, IsPreconnected (V j))
    (hc : (⋃ j, V j) = {x.val}ᶜ) : m ≤ n := by
  have := MeagreTree.ambient_locallyPathConnected
  obtain ⟨p, hp, hs⟩ := h
  have hm (i) : ∃ j, (p i).val ∈ V j := by
    rw [← mem_iUnion, hc]
    exact fun he ↦ hp i (Tree.ext he)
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
    exact joined ((hpath.joinedIn _ (mem_connectedComponentIn hi) _ hj').mono
      (connectedComponentIn_subset _ _))
  simpa using Fintype.card_le_of_injective f hinj

private theorem branch_fixed (e : Tree b ≃ₜ Tree b) (k : ℕ) : e (branch b k) = branch b k := by
  have h := (separates_branch b k).map e
  have hx : (e (branch b k)).val ∈ range branchPoint := by
    by_contra hn
    obtain ⟨V, hv, hc⟩ := (nonBranchPoint_complement_le_two hn).1
    have := h.le V hv hc
    omega
  obtain ⟨l, hl⟩ := hx
  have he : branch b l = e (branch b k) := Tree.ext hl
  rw [← he] at h ⊢
  obtain ⟨U, -, -, -, hu, -, hu'⟩ := branchPoint_complement_partition l
  have hkl := h.le U hu hu'
  have h' := (separates_branch b l).map e.symm
  rw [he, Homeomorph.symm_apply_apply] at h'
  obtain ⟨V, -, -, -, hv, -, hv'⟩ := branchPoint_complement_partition k
  have hlk := h'.le V hv hv'
  exact congrArg (branch b) (by omega)

/-- Both weak trees have trivial homeomorphism group. -/
theorem rigid (b : Bool) : RigidSpace (Tree b) := by
  refine ⟨fun e ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  exact congrFun (Continuous.ext_on (dense_branch b) e.continuous continuous_id
    (fun _ ⟨k, hk⟩ ↦ hk ▸ branch_fixed e k)) x

end TopologyByExample.IndependentProjection.WeakTree
