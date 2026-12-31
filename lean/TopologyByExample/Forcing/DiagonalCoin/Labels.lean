/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Local
public import TopologyByExample.Forcing.OrbitTree.Permutation
public import TopologyByExample.Forcing.Sequence.Binary

/-!
# Cohen conditions labelled by the first uncountable ordinal

Use the same code as for the tree order. Here the domain of every node
is finite, so each stabilizer contains all changes above a finite bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Coin

open TransitiveModel OrbitTree Hechler

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {c e π H i n : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V ZFSet.omega

/-- Code all finite binary sequences, with every unused label reading the
empty sequence. -/
theorem codes (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ c e, Labels V rndBinSeqs c e := by
  refine exists_labels rndBinSeqs_mem empty_mem_rndBinSeqs ?_ ?_
    (hasInjectionIn_trans rndBinSeqs_mem omega_mem aleph1In_mem
      isCountableIn_rndBinSeqs (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  · intro s hs
    obtain ⟨l, -, h⟩ := mem_finSeqs.mp hs
    rwa [dom_eq_of_isFunc h]
  intro t g ht _
  obtain ⟨l, hl, h⟩ := mem_finSeqs.mp ht
  exact mem_finSeqs.mpr ⟨_, dom_eq_of_isFunc h ▸ hl, bin_flip g t⟩

theorem widen {g : ZFSet.{u}} (hg : g ∈ Γ) : g ∈ finSubsetsIn V W :=
  mem_finSubsetsIn_of_finite aleph1In_mem (finite_of_mem_finSubsetsIn omega_mem hg)
    ((subset_of_mem_finSubsetsIn omega_mem hg).trans omega_subset_aleph1In)

theorem perm (a : LabelAction V rndBinSeqs c e π) : Perm W Γ π := by
  refine ⟨fun g hg ↦ a.func_action g (widen hg), fun _ hi ↦ a.identity hi,
    fun _ hg _ hh _ hi ↦ a.mul (widen hg) (widen hh) hi, fun i hi ↦ ?_⟩
  by_cases hx : ∃ t ∈ rndBinSeqs, i = code c t
  · obtain ⟨t, ht, rfl⟩ := hx
    obtain ⟨l, hl, h⟩ := mem_finSeqs.mp ht
    refine ⟨l, hl, fun g hg hgl ↦ ?_⟩
    rw [a.at_code g (widen hg) t ht, flip_fixed h (g := g) ?_]
    exact fun j hj hjg ↦ ZFSet.notMem_empty j (hgl ▸ ZFSet.mem_inter.mpr ⟨hjg, hj⟩)
  exact ⟨∅, ZFSet.omega_zero, fun g hg _ ↦
    a.off g (widen hg) i hi fun t ht he ↦ hx ⟨t, ht, he⟩⟩

theorem pre (h : Labels V rndBinSeqs c e) : IsPre W (order W e) := by
  have hz : ∅ ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun z h' ↦ ?_, hz, fun i hi ↦ pair_order.mpr ⟨hi, hi, fun _ h ↦ h⟩,
    fun i hi ↦ pair_order.mpr ⟨hi, hz, ?_⟩, fun _ _ _ ha hb ↦ ?_⟩
  · obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp h'
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  · rw [h.top]
    exact ZFSet.empty_subset _
  obtain ⟨hi, -, h1⟩ := pair_order.mp ha
  obtain ⟨-, hk, h2⟩ := pair_order.mp hb
  exact pair_order.mpr ⟨hi, hk, h2.trans h1⟩

end TopologyByExample.Forcing.DiagonalQ.Coin
