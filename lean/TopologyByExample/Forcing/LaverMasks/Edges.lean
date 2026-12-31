/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverMasks.Rows
public import TopologyByExample.Forcing.LaverBlocks.Prune
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite lists of limit points above a Laver node

After deciding the slalom on edges above a node, retain an infinite
set of successors along which the decoded lists converge to a finite
family of sets of natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing
namespace LaverMasks

open TransitiveModel

open Hechler LaverBlocks

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {T S s Z C w t R U k m : ZFSet.{u}}

/-- The decision above an edge has every entry close to some member of U. -/
def Near (M : Set ZFSet.{u}) [TransitiveModel M] (C Z w S t k U m : ZFSet.{u}) : Prop :=
  ∃ a ∈ powersetIn M ZFSet.omega, Label M Z w S t k a ∧
    ∀ i ∈ a, ∃ u ∈ U, Close C i u m

/-- Restricting the tree preserves the decision. -/
theorem Near.mono (h : Near M C Z w S t k U m) (ht : T ⊆ S) (hk : snoc t k ∈ T) :
    Near M C Z w T t k U m := by
  obtain ⟨a, ha, ⟨-, V, hv, hl, he⟩, hp⟩ := h
  exact ⟨a, ha, ⟨hk, V, hv, fun v h ↦ hl v (ht h), he⟩, hp⟩

/-- The retained successors R and their finite list U of possible limits. -/
def Retains (M : Set ZFSet.{u}) [TransitiveModel M] (C Z w S t R U : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega R ∧ (∀ k ∈ R, snoc t k ∈ S) ∧
    ∀ m ∈ ZFSet.omega, ∃ N ∈ ZFSet.omega, ∀ k ∈ R, N ⊆ k → Near M C Z w S t k U m

theorem def_retains (hC : C ∈ M) (hZ : Z ∈ M) (hw : w ∈ M) (hs : S ∈ M) :
    Definable3 M (Retains M C Z w S) := by
  have hp : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  unfold Retains IsInfiniteSubOmega Near Close Bit snoc
  zfdef [def_label hZ hw hs]

/-- Read every successor at a fixed node, then pass to a convergent subsequence. -/
theorem retain (hS : IsLaverTree M S) (hs : IsLaverStem S s) (hC : C ∈ M)
    (hw : w ∈ omegaFunsIn M) (hZ : Z ∈ M) (hr : ReadsLists M Z w S s)
    (ht : t ∈ S) (hst : s ⊆ t) :
    ∃ R ∈ powersetIn M ZFSet.omega, ∃ U ∈ finSubsetsIn M (powersetIn M ZFSet.omega),
      Retains M C Z w S t R U := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  let P := ZFSet.sep (fun k ↦ snoc t k ∈ S) ZFSet.omega
  have htM := trans hS.1 ht
  have hSM := hS.1
  have hP : P ∈ M := sep_mem_of_definable (by unfold snoc; zfdef) hω
  have hi : IsInfiniteSubOmega P := by
    refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨k, hk, he, hk'⟩ := hs.2.2 _ ht hst n hn
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hk'⟩, he⟩
  have hh (k) (hk : k ∈ P) : snoc t k ∈ S := (ZFSet.mem_sep.mp hk).2
  have hwm := (mem_omegaFunsIn.mp hw).1
  have hd : Definable2 M (Label M Z w S t) := (def_label hZ hwm hSM).spec htM
  obtain ⟨A, hA, hf, hl⟩ := exists_selector_of_definable hP (powersetIn_mem hω) hd
    fun k hk ↦ hr t ht hst k (hi.1 hk) (hh k hk)
  have hb := apply_mem_codomain (mem_omegaFunsIn.mp hw).2 (finSeqs_dom_mem_omega (hS.2.1 ht))
  obtain ⟨R, hR, hsub, hir, U, hU, hu⟩ := convergent_lists hC hP hi hA hf hb fun k hk ↦ by
    obtain ⟨-, _, -, -, h, -⟩ := hl k hk
    exact h
  refine ⟨R, (mem_powersetIn hω).mpr ⟨hR, hir.1⟩, U, hU, hir,
    fun _ h ↦ hh _ (hsub h), fun m hm ↦ ?_⟩
  obtain ⟨N, hN, he⟩ := hu m hm
  exact ⟨N, hN, fun k hk hNk ↦ ⟨_, apply_mem_codomain hf (hsub hk), hl k (hsub hk),
    he k hk hNk⟩⟩

private theorem snoc_injective {r j : ZFSet.{u}}
    (ht : t ∈ finSeqs ZFSet.omega) (hr : r ∈ finSeqs ZFSet.omega)
    (hk : k ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega)
    (he : snoc t k = snoc r j) : t = r ∧ k = j := by
  obtain ⟨hd, hkj⟩ := dom_eq_and_eq_of_snoc_eq he
  refine ⟨?_, hkj⟩
  rw [← restrict_snoc_dom ht hk, he, hd, restrict_snoc_dom hr hj]

/-- Simultaneous pruning for a definable relation on edges. -/
theorem prune (hS : IsLaverTree M S) (hs : IsLaverStem S s)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P)
    (ho : ∀ t ∈ S, s ⊆ t → Often (fun k ↦ snoc t k ∈ S ∧ P t k)) :
    ∃ T, (laverPoset M).Le T S ∧ IsLaverStem T s ∧
      ∀ t ∈ T, s ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k ∈ T → P t k := by
  let Q (v : ZFSet.{u}) := ∀ t ∈ S, s ⊆ t → ∀ k ∈ ZFSet.omega, snoc t k = v → P t k
  have hsM := trans hS.1 hs.1
  have hSM := hS.1
  have hd : Definable1 M Q := by unfold Q snoc; zfdef [hp]
  have hq : Q s := by
    intro t _ hst k _ he
    have hk : ZFSet.pair (dom t) k ∈ s := he ▸ mem_snoc.mpr (.inl rfl)
    exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, hst hk⟩)).elim
  obtain ⟨T, ht, hsT, hT⟩ := laver_prune hS hs hd hq fun t ht hst _ m hm ↦ by
    obtain ⟨k, hk, hmk, hk', he⟩ := ho t ht hst m hm
    refine ⟨k, hk, hmk, hk', fun r hr _ j hj he' ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := snoc_injective (hS.2.1 hr) (hS.2.1 ht) hj hk he'
    exact he
  exact ⟨T, ht, hsT, fun t htt hst k hk hkt ↦
    hT _ hkt (fun _ hx ↦ subset_snoc t k (hst hx))
      t ((laverPoset_le_iff.mp ht).2.2 htt) hst k hk rfl⟩

end LaverMasks

end TopologyByExample.Forcing
