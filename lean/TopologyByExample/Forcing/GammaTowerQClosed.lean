/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.CantorTreeCoding

/-!
# Closed sets as bodies of binary trees

The finite prefix tests used in the forcing language code exactly
the closed subsets of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CantorTree

open Set PiNat UniverseCode TransitiveModel

private theorem graph_func (x : ℕ → Bool) :
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (cantor.enc x) :=
  (mem_cantorRealsIn.mp (cantor.mem x)).2

private theorem graph_pair (x : ℕ → Bool) (i : ℕ) (b : ZFSet.{0}) :
    ZFSet.pair (zfNat i) b ∈ cantor.enc x ↔ alphabet.enc (x i) = b := by
  have hf := graph_func x
  have he : apply (cantor.enc x) (zfNat i) = alphabet.enc (x i) := nat.apply_graph alphabet x i
  rw [← he]
  exact ⟨apply_eq_of_mem (isFunction_of_isFunc hf), fun h ↦ h ▸
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega i)⟩

private theorem prefix_iff (x y : ℕ → Bool) (n : ℕ) :
    restrict (cantor.enc x) (zfNat n) ⊆ cantor.enc y ↔ y ∈ cylinder x n := by
  rw [mem_cylinder_iff]
  refine ⟨fun h i hi ↦ alphabet.inj ((graph_pair y i _).mp
    (h (pair_mem_restrict.mpr ⟨(graph_pair x i _).mpr rfl, zfNat_mem_iff.mpr hi⟩))), ?_⟩
  intro h p hp
  obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
  rw [graph_pair, h i (zfNat_mem_iff.mp ha)]
  exact (graph_pair x i _).mp hx

theorem isClosed_body (T : ZFSet.{0}) : IsClosed (body T) := by
  apply isClosed_of_closure_subset
  intro x hx
  refine (inTreeBody_iff_restrict (graph_func x)).mpr fun n ↦ ?_
  obtain ⟨y, hy, hz⟩ := mem_closure_iff.mp hx _ (isOpen_cylinder (fun _ ↦ Bool) x n)
    (self_mem_cylinder x n)
  exact hz _ (restrict_mem_rndBinSeqs_of_cantor (graph_func x) n) ((prefix_iff x y n).mpr hy)

theorem body_tree_of_closed {K : Set (ℕ → Bool)} (hk : IsClosed K) : body (tree K) = K := by
  refine (subset_body_tree K).antisymm' ?_
  intro x hx
  rw [← hk.closure_eq, mem_closure_iff]
  intro U hu h
  obtain ⟨_, ⟨y, n, rfl⟩, hy, hs⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open h hu
  obtain ⟨z, hz, he⟩ := (ZFSet.mem_sep.mp
    ((inTreeBody_iff_restrict (graph_func x)).mp hx n)).2
  rw [← mem_cylinder_iff_eq.mp hy] at hs
  exact ⟨z, hs ((prefix_iff x z n).mp he), hz⟩

end TopologyByExample.Forcing.CantorTree
