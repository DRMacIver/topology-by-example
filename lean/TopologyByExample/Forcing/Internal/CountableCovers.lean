/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Map
public import TopologyByExample.Forcing.Internal.Sequences
public import TopologyByExample.Forcing.Internal.Compacta.Cluster
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Countable compactness tested by internal sequences

With countable choice, a bad countable cover gives a sequence outside its initial segments.
Conversely, if a sequence has no cluster point, the open sets of points
with a neighbourhood missing each successive tail form a countable cover.
This latter construction works in ZF. Neither direction uses a separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}

/-- Every sequence of the model has a cluster point. -/
def Space.HasClusters (S : Space M) : Prop :=
  ∀ f : S.Sequence, ∃ x ∈ S.carrier, ClusterAlong S.opens f.graph ZFSet.omega x

/-- The first (n) members of an indexed family, allowing gaps in the indexing. -/
theorem finite_initial {I e n : ZFSet.{u}} (hm : I ∈ M) (he : e ∈ M)
    (hi : IsInjection I ZFSet.omega e) (hn : n ∈ ZFSet.omega) :
    ZFSet.sep (fun i ↦ apply e i ∈ n) I ∈ finSubsetsIn M I := by
  have hw : ZFSet.omega ∈ M := omega_mem
  have hf : ZFSet.sep (fun i ↦ apply e i ∈ n) I ∈ M := by in_model
  refine (mem_finSubsetsIn hm).mpr ⟨hf, ZFSet.sep_subset, isFiniteIn_of_finite hf ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hp {i : ZFSet.{u}} (h : i ∈ I) : ZFSet.pair i (apply e i) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ h)
  refine Set.Finite.of_injOn (f := apply e) (fun _ hi ↦ (ZFSet.mem_sep.mp hi).2) ?_
    (isFiniteIn_zfNat (M := M) k).finite
  intro x hx y hy h
  have hx' := (ZFSet.mem_sep.mp hx).1
  have hy' := (ZFSet.mem_sep.mp hy).1
  exact hi.2 _ hx' _ hy' _ (apply_mem_codomain hi.1 hx') (hp hx') (h ▸ hp hy')

/-- Select a point outside each finite initial segment of a cover. -/
theorem Space.HasClusters.countablyCompact {M : Set ZFSet.{u}} [ModelOf CountableChoiceIn M]
    {S : Space M} (h : S.HasClusters) :
    CountablyCompact M S.carrier S.opens := by
  rintro 𝒰 hu ⟨e, he, hi⟩ hcov
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hu
  by_contra hn
  have hw : ZFSet.omega ∈ M := omega_mem
  have pick : ∀ n ∈ ZFSet.omega, ∃ x ∈ S.carrier, ∀ U ∈ 𝒰, apply e U ∈ n → x ∉ U := by
    intro n hnw
    let F := ZFSet.sep (fun U ↦ apply e U ∈ n) 𝒰
    have hf' : F ∈ finSubsetsIn M 𝒰 := finite_initial hm he hi hnw
    by_contra! hall
    refine hn ⟨F, hf', fun x hx ↦ ?_⟩
    obtain ⟨U, hu, hU, hxu⟩ := hall x hx
    exact ⟨U, ZFSet.mem_sep.mpr ⟨hu, hU⟩, hxu⟩
  obtain ⟨f, hf⟩ := Map.selectCountable hw isCountableIn_omega S.carrier_mem pick
  obtain ⟨x, hx, hcl⟩ := h ⟨f.graph, f.mem, f.func⟩
  obtain ⟨U, hu, hxu⟩ := hcov _ hx
  obtain ⟨n, hn, heU, hfn⟩ := hcl U (hs hu) hxu _ (apply_mem_codomain hi.1 hu)
  exact hf n hn U hu heU hfn

/-- A countable family of open sets suffices to detect the lack of a cluster point. -/
theorem CountablyCompact.hasClusters (hc : CountablyCompact M S.carrier S.opens) :
    S.HasClusters := by
  intro f
  by_contra hn
  have hw : ZFSet.omega ∈ M := omega_mem
  let U (k : ZFSet.{u}) := ZFSet.sep (fun x ↦
    ∃ V ∈ S.opens, x ∈ V ∧ ∀ n ∈ ZFSet.omega, k ∈ n → apply f.graph n ∉ V) S.carrier
  have ho : ∀ k ∈ ZFSet.omega, U k ∈ S.opens := by
    intro k hk
    refine S.open_of_nhds (by in_model) fun x hx ↦ ?_
    obtain ⟨V, hv, hxv, ha⟩ := (ZFSet.mem_sep.mp hx).2
    exact ⟨V, hv, hxv, fun _ hy ↦
      ZFSet.mem_sep.mpr ⟨S.topology.subset hv hy, V, hv, hy, ha⟩⟩
  obtain ⟨𝒰, hu, huc, he⟩ := Map.countable_image hw isCountableIn_omega S.opens_mem U ho
  have hcov : Covers S.carrier 𝒰 := by
    intro x hx
    by_contra h
    apply hn
    refine ⟨x, hx, fun V hv hxv k hk ↦ ?_⟩
    by_contra! ha
    exact h ⟨_, (he _).mpr ⟨k, hk, rfl⟩, ZFSet.mem_sep.mpr ⟨hx, V, hv, hxv, ha⟩⟩
  obtain ⟨F, hf, hcov'⟩ := hc _ hu huc hcov
  have hm := ((mem_powersetIn S.opens_mem).mp hu).1
  have ht : ∀ V ∈ F, OnTail ZFSet.omega fun n ↦ apply f.graph n ∉ V := by
    intro V hv
    obtain ⟨k, hk, rfl⟩ := (he V).mp (subset_of_mem_finSubsetsIn hm hf hv)
    refine ⟨k, hk, fun n hn hkn hbad ↦ ?_⟩
    obtain ⟨W, _, hw, ha⟩ := (ZFSet.mem_sep.mp hbad).2
    exact ha n hn hkn hw
  have hall := onTail_finite (a := ZFSet.omega) (fun _ h ↦ h)
    (finite_of_mem_finSubsetsIn hm hf) ht
  obtain ⟨n, hn, ha⟩ := hall.exists isInfinite_omega
  obtain ⟨V, hv, hV⟩ := hcov' _ (apply_mem_codomain f.func hn)
  exact ha V hv hV

/-- The two internal definitions agree on all spaces, including the empty space. -/
theorem Space.countablyCompact_iff {M : Set ZFSet.{u}} [ModelOf CountableChoiceIn M]
    {S : Space M} :
    CountablyCompact M S.carrier S.opens ↔ S.HasClusters :=
  ⟨CountablyCompact.hasClusters, Space.HasClusters.countablyCompact⟩

end TopologyByExample.Forcing.Internal
