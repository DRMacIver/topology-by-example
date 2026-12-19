/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreWeak
import all TopologyByExample.Theorems.ProjectionMeagreWeak
import all TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Spaces.RigidDendrite
import all TopologyByExample.Theorems.ProjectionMeagreTree
import TopologyByExample.Theorems.ProjectionMeagreEdges

/-!
# Truncation and density in the weak trees

The finite truncations converge to each point in either topology. A
nontrivial truncation ends at the attachment point of the first omitted
edge. Consequently every open set contains a branch point, and every open
set reaches beyond any prescribed finite initial subtree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction

/-- The branch point of order `k + 3`. -/
def branch (b : Bool) (k : ℕ) : Tree b := finitePoint b (branchPoint k) (initial_edge _ _ _)

instance (b : Bool) : Nontrivial (Tree b) :=
  ⟨branch b 0, root b, fun h ↦ branchPoint_ne_root 0 (congrArg Tree.val h)⟩

theorem cut_converges {b : Bool} (x : Tree b) :
    Tendsto (fun n ↦ cut b n x.val) atTop (𝓝 x) := by
  cases b with
  | false =>
    obtain ⟨m, hm⟩ := x.mem
    exact tendsto_const_nhds.congr' ((eventually_ge_atTop m).mono
      fun _ hn ↦ Tree.ext (trunc_eq (initial_mono hn hm)).symm)
  | true =>
    obtain ⟨m, hm⟩ := x.mem
    have hs (n) : cut true n x.val ∈ piece true m := by
      rcases hm with h | h
      · exact Or.inl (by
          intro e he
          change coord (trunc (n + 1) x.val) e = 0
          rcases lt_or_ge e (n + 1) with he' | he'
          · rw [coord_trunc_lt he', h e he]
          exact coord_trunc_ge he' _)
      exact Or.inr ((show cutoff m ≤ coord x.val 0 from h).trans_eq
        (coord_trunc_lt (Nat.zero_lt_succ n) x.val).symm)
    let f (n) : piece true m := ⟨cut true n x.val, hs n⟩
    have ht : Tendsto f atTop (𝓝 ⟨x, hm⟩) := by
      apply (pieceEmbedding true m).tendsto_nhds_iff.mpr
      refine tendsto_nhds.mpr fun U hu hx ↦ ?_
      obtain ⟨F, ε, hε, hsub⟩ := exists_coord_box_subset hu hx
      filter_upwards [eventually_ge_atTop (F.sup id)] with n hn
      apply hsub
      intro e he
      have he' : e ≤ n := (Finset.le_sup (f := id) he).trans hn
      change |coord (trunc (n + 1) x.val) e - coord x.val e| < ε
      rw [coord_trunc_lt (Nat.lt_succ_of_le he'), sub_self, abs_zero]
      exact hε
    exact (continuous_subtypeVal.tendsto _).comp ht

private theorem omitted {x : RigidDendrite} {n : ℕ} (hn : x ∉ initial n) :
    ∃ e, n < e ∧ 0 < coord x e ∧ trunc (n + 1) x = edgePoint e 0 le_rfl (edgeLen_pos e).le := by
  classical
  have hh : ∃ e, n < e ∧ 0 < coord x e := by
    by_contra! h
    exact hn (fun e he ↦ le_antisymm (h e he) (coord_nonneg _ _))
  let e := Nat.find hh
  obtain ⟨he, hp⟩ := Nat.find_spec hh
  change n < e at he
  change 0 < coord x e at hp
  refine ⟨e, he, hp, ?_⟩
  have he0 : e ≠ 0 := by omega
  have heq : trunc (e + 1) x = edgePoint e (coord x e) (coord_nonneg _ _) (coord_le_len _ _) := by
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero he0
    rw [hk] at hp ⊢
    have hk' := coord_trunc_lt (Nat.lt_succ_self (k + 1)) x
    have h := treeN_eq_edgePoint (N := k) ⟨trunc (k + 2) x, trunc_mem (k + 1) x⟩
      (hk'.symm ▸ hp)
    apply ext_coord
    intro d
    have h' := congrArg (fun z ↦ coord z d) h
    change coord (trunc (k + 2) x) d = edgeCoord (k + 1) (coord (trunc (k + 2) x) (k + 1)) d at h'
    rw [hk'] at h'
    exact h'
  apply ext_coord
  intro d
  rcases lt_trichotomy d e with h | rfl | h
  · have ha : coord (trunc (n + 1) x) d = coord x d := by
      rcases lt_or_ge d (n + 1) with hdn | hdn
      · exact coord_trunc_lt hdn x
      rw [coord_trunc_ge hdn]
      exact le_antisymm (coord_nonneg _ _) (not_lt.mp fun hd ↦
        (Nat.find_min hh h) ⟨hdn, hd⟩)
    rw [ha, ← coord_trunc_lt (Nat.lt_succ_of_lt h) x, heq]
    change edgeCoord e (coord x e) d = edgeCoord e 0 d
    rw [edgeCoord_of_ne he0 _ h.ne, edgeCoord_of_ne he0 _ h.ne]
  · rw [coord_trunc_ge he, coord_edgePoint_self]
  rw [coord_trunc_ge (show n + 1 ≤ d by omega), coord_edgePoint_notMem _ _ _ _
    (fun h' ↦ h.not_ge (le_of_mem_ancestors h'))]

private theorem zero_is_branch {e : ℕ} (he : e ≠ 0) :
    edgePoint e 0 le_rfl (edgeLen_pos e).le = branchPoint (branchOf e) := by
  rw [edgePoint_zero he]
  apply ext_coord
  intro d
  change edgeCoord (parent e) (attach e) d = edgeCoord (branchParent (branchOf e)) _ d
  simp [parent, he, attach]

theorem dense_branch (b : Bool) : Dense (range (branch b)) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨x, hx⟩
  obtain ⟨n, hn⟩ := ((cut_converges x).eventually (hu.mem_nhds hx)).exists
  obtain ⟨_, hy, k, rfl⟩ := dense_range_branchPoint.inter_open_nonempty _
    (hu.preimage (continuous_cut b n)) ⟨x.val, hn⟩
  refine ⟨_, hy, ?_⟩
  by_cases hk : branchPoint k ∈ initial n
  · exact ⟨k, Tree.ext (trunc_eq hk).symm⟩
  obtain ⟨e, he, _, h⟩ := omitted hk
  exact ⟨branchOf e, Tree.ext (h.trans (zero_is_branch (by omega))).symm⟩

private theorem outside (n : ℕ) : Dense (initial n)ᶜ := by
  have := RigidDendrite.compactSpace
  apply dense_iff_inter_open.mpr
  intro V hv hn
  by_contra h
  have hs : V ⊆ Subtype.val '' (univ : Set MeagreTree.Tree) := by
    intro x hx
    have hm : x ∈ initial n := by_contra fun he ↦ h ⟨x, hx, he⟩
    exact ⟨⟨x, n + 1, fun _ he ↦ hm _ he⟩, trivial, rfl⟩
  exact not_isMeagre_of_isOpen hv hn
    ((IsInducing.subtypeVal.isMeagre_image MeagreTree.meagre).mono hs)

/-- Each nonempty open set reaches beyond every finite initial tree. -/
theorem escape {b : Bool} (n : ℕ) {U : Set (Tree b)} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, x.val ∉ initial n := by
  obtain ⟨x, hx⟩ := hne
  by_cases h : x.val ∈ initial n
  · have hm : x.val ∈ cut b n ⁻¹' U := by
      have heq : cut b n x.val = x := Tree.ext (trunc_eq h)
      rwa [mem_preimage, heq]
    obtain ⟨y, hy, hy'⟩ := (outside n).inter_open_nonempty _
      (hu.preimage (continuous_cut b n)) ⟨x.val, hm⟩
    obtain ⟨e, he, _, h0⟩ := omitted hy'
    let f (t : I) := cut b e (edgeParam e t)
    have hf : Continuous f := (continuous_cut b e).comp (continuous_edgeParam e)
    have heq (t : I) : (f t).val = edgeParam e t := trunc_eq (initial_edge e _ _)
    have hzero : f 0 = cut b n y := by
      apply Tree.ext
      rw [heq]
      change edgeParam e 0 = trunc (n + 1) y
      rw [h0]
      apply ext_coord
      intro d
      change edgeCoord e ((0 : I) * edgeLen e) d = edgeCoord e 0 d
      rw [Icc.coe_zero, zero_mul]
    have hm0 : (0 : I) ∈ f ⁻¹' U := by rw [mem_preimage, hzero]; exact hy
    obtain ⟨t, ht, ht0⟩ := (dense_compl_singleton (0 : I)).inter_open_nonempty _
      (hu.preimage hf) ⟨0, hm0⟩
    refine ⟨f t, ht, fun ht' ↦ ?_⟩
    have he' := ht' e he
    rw [heq, edgeParam, coord_edgePoint_self] at he'
    exact ht0 (Subtype.ext ((mul_eq_zero.mp he').resolve_right (edgeLen_pos e).ne'))
  exact ⟨x, hx, h⟩

end TopologyByExample.IndependentProjection.WeakTree
