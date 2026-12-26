/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
import TopologyByExample.OpenProblems.Resolved.TreeCollapse
import TopologyByExample.Theorems.ClopenDispersionTreeCuts
import Mathlib.Topology.Piecewise

/-!
# TBE-OP-5556. The clopen dispersion tree is not rigid

Choose a clopen patch in a seed containing child port zero and avoiding
the root. In the two sibling seeds numbered zero and one, exchange the
patches, carrying their entire descendant branches with them. The gluing
at the sibling roots is unchanged. The resulting involution descends to
the collapsed space and moves the node with address [0,0] to [0,1].

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open TopologyByExample.ClopenDispersionTree
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.TreeSwap

open Conj5ThinSeed Conj5CantorCenters in
private theorem patch : ∃ V : Set Seed, IsClopen V ∧ seedChild 0 ∈ V ∧ seedRoot ∉ V := by
    have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
    have : TotallyDisconnectedSpace Horizontal :=
      totallyDisconnectedSpace_subtype_iff.mpr
        BernsteinMeagreReservoir.totallyDisconnected_cantorSet
    obtain ⟨V, hV, hc, hr⟩ := exists_isClopen_of_totally_separated
      (ClopenTransversalSeed.projection_root_ne_childPort 0).symm
    let p := ClopenTransversalSeed.projection ∘ ClopenTransversalSeed.normalizedHomeomorph
    have hp : Continuous p := ClopenTransversalSeed.continuous_projection.comp
      ClopenTransversalSeed.normalizedHomeomorph.continuous
    refine ⟨p ⁻¹' V, hV.preimage hp, ?_, ?_⟩
    · simpa only [mem_preimage, p, Function.comp_apply, seedChild,
        Homeomorph.apply_symm_apply] using hc
    · simpa only [mem_compl_iff, mem_preimage, p, Function.comp_apply, seedRoot,
        Homeomorph.apply_symm_apply] using hr

open Classical in
private noncomputable def addr (V : Set Seed) : Node → Seed → Node
  | [], _ => []
  | [i], x => if x ∈ V then [Equiv.swap 0 1 i] else [i]
  | j :: i :: s, _ => j :: addr V (i :: s) (seedChild j)

private theorem addr_cons (V : Set Seed) (j : ℕ) {s : Node} (hs : s ≠ []) (x : Seed) :
    addr V (j :: s) x = j :: addr V s (seedChild j) := by
  cases s with
  | nil => exact (hs rfl).elim
  | cons i t => rw [addr]

private theorem addr_nonempty (V : Set Seed) {s : Node} (hs : s ≠ []) (x : Seed) :
    addr V s x ≠ [] := by
  cases s with
  | nil => exact (hs rfl).elim
  | cons j t =>
    by_cases ht : t = []
    · subst t
      rw [addr]
      split <;> simp
    · rw [addr_cons V j ht]
      simp

private theorem addr_twice (V : Set Seed) (s : Node) (x : Seed) :
    addr V (addr V s x) x = s := by
  induction s generalizing x with
  | nil => simp [addr]
  | cons j t ih =>
    by_cases ht : t = []
    · subst t
      by_cases hx : x ∈ V <;> simp [addr, hx]
    · rw [addr_cons V j ht, addr_cons V j (addr_nonempty V ht _), ih]

private theorem node_rule {V : Set Seed} (hr : seedRoot ∉ V) {s k : Node} {x : Seed}
    (he : ofSeed s x = node k) :
    ofSeed (addr V s x) x = node (addr V k seedRoot) := by
  have hk : k ∈ labels s := by
    by_contra hn
    have h := dist_node_ofSeed_of_notMem k s x hn
    rw [he, dist_self] at h
    exact zero_ne_one h
  rcases hk with hk | ⟨j, rfl⟩
  · have hk : k = s := hk
    subst k
    rw [node_eq_ofSeed_root] at he
    obtain rfl := (isometry_ofSeed s).injective he
    exact (node_eq_ofSeed_root _).symm
  · rw [node_cons] at he
    obtain rfl := (isometry_ofSeed s).injective he
    have eq : addr V (j :: s) seedRoot = j :: addr V s (seedChild j) := by
      by_cases hs : s = []
      · subst s
        simp [addr, hr]
      · exact addr_cons V j hs _
    rw [eq, node_cons]

private theorem compatible {V : Set Seed} (hr : seedRoot ∉ V)
    {s t : Node} {x y : Seed} (he : ofSeed s x = ofSeed t y) :
    ofSeed (addr V s x) x = ofSeed (addr V t y) y := by
  by_cases h : s = t
  · subst t
    rw [(isometry_ofSeed s).injective he]
  obtain ⟨k, hk⟩ := MetricAmalgam.ofPiece_eq_of_ne_mem_core port isometry_port h he
  have hnode : ofSeed s x = node k.val := hk.symm
  exact (node_rule hr hnode).trans (node_rule hr (he.symm.trans hnode)).symm

private theorem sheet_continuous {V : Set Seed} (hv : IsClopen V) (s : Node) :
    Continuous (fun x ↦ ofSeed (addr V s x) x) := by
  cases s with
  | nil => exact (isometry_ofSeed []).continuous
  | cons j t =>
    by_cases ht : t = []
    · subst t
      classical
      have eq : (fun x ↦ ofSeed (addr V [j] x) x) =
          fun x ↦ if x ∈ V then ofSeed [Equiv.swap 0 1 j] x else ofSeed [j] x := by
        funext x
        by_cases h : x ∈ V <;> simp [addr, h]
      rw [eq]
      refine continuous_if ?_ (isometry_ofSeed _).continuous.continuousOn
        (isometry_ofSeed _).continuous.continuousOn
      intro x hx
      change x ∈ frontier V at hx
      rw [hv.frontier_eq] at hx
      exact hx.elim
    · simp only [addr_cons V j ht]
      exact (isometry_ofSeed _).continuous

private theorem on_tree {V : Set Seed} (hv : IsClopen V) (hr : seedRoot ∉ V) :
    ∃ f : Tree → Tree, Continuous f ∧
      ∀ s x, f (ofSeed s x) = ofSeed (addr V s x) x := by
  choose t y he using exists_ofSeed
  let f (z : Tree) := ofSeed (addr V (t z) (y z)) (y z)
  have hu (s x) : f (ofSeed s x) = ofSeed (addr V s x) x := compatible hr (he _)
  refine ⟨f, ?_, hu⟩
  apply locallyFinite_ofSeed.continuous iUnion_range_ofSeed isClosed_range_ofSeed
  intro s
  refine ((sheet_continuous hv s).comp (lipschitz_retract s).continuous).continuousOn.congr ?_
  rintro _ ⟨x, rfl⟩
  rw [Function.comp_apply, retract_ofSeed_self, hu]

/-- A homeomorphism interchanges matching patches in two sibling seeds. -/
public theorem op5556 : ¬ PartialMatchClopenDispersionTreeHasRigid := by
  obtain ⟨V, hv, hc, hr⟩ := patch
  obtain ⟨f, hf, he⟩ := on_tree hv hr
  obtain ⟨F, hF, hq⟩ := descend f hf (fun s y ↦ ⟨_, he s y⟩)
  have hi : Function.Involutive F := by
    intro z
    obtain ⟨x, rfl⟩ := ClosedSetMetricCollapse.surjective_mk collapseSet z
    obtain ⟨s, y, rfl⟩ := exists_ofSeed x
    rw [hq, hq, he, he, addr_twice]
  let e : Space ≃ₜ Space := ⟨⟨F, F, hi, hi⟩, hF, hF⟩
  intro h
  have hh := congrArg (fun u : Space ≃ₜ Space ↦ u
    (ClosedSetMetricCollapse.mk collapseSet (node [0, 0]))) (h.out e)
  change F (ClosedSetMetricCollapse.mk collapseSet (node [0, 0])) =
    ClosedSetMetricCollapse.mk collapseSet (node [0, 0]) at hh
  have hm : f (node [0, 0]) = node [0, 1] := by
    rw [node_cons, he]
    simpa only [addr, ite_eq_left hc, Equiv.swap_apply_left] using (node_cons [1] 0).symm
  rw [hq, hm] at hh
  have hne := ClosedSetMetricCollapse.mk_injective_on_compl collapseSet isClosed_collapseSet
    collapseSet_nonempty (node_notMem_collapseSet [0, 1]) (node_notMem_collapseSet [0, 0]) hh
  have hd := congrArg (retract [0]) hne
  rw [retract_node, retract_node] at hd
  have hbad := seedPort_injective hd
  simp [route] at hbad

end TopologyByExample.OpenProblems.Resolved.TreeSwap
