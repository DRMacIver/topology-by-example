/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.BlockPartition
public import TopologyByExample.Forcing.Principles.Miller
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Combinatorics.Scales
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# A small directed base from a small reaping family

If the reaping family has size below the dominating number, partition ω into
intervals so that any three members simultaneously meet arbitrarily late
intervals. Replace each member by the set of indices of intervals that it
meets. The new family still reaps, by pulling sets back to unions of intervals.
The intersection of any two members must contain a member, since otherwise
some third member misses that intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open TransitiveModel Mp

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {B L a b c : ZFSet.{u}}

/-- A small base of infinite sets which decides all sets in the model. -/
structure Base (M : Set ZFSet.{u}) [TransitiveModel M] (D : ZFSet.{u}) : Prop where
  /-- The whole base belongs to the model. -/
  mem : D ∈ M
  /-- The size of the base is below the dominating number. -/
  below : ¬ DominatingLe M D
  /-- All members are infinite sets of integers. -/
  infinite : ∀ d ∈ D, IsInfiniteSubOmega d
  /-- The intersection of two members contains a member. -/
  directed : ∀ a ∈ D, ∀ b ∈ D, ∃ c ∈ D, c ⊆ a ∧ c ⊆ b
  /-- Some member lies inside or outside any given set of the model. -/
  decides : ∀ X ∈ M, ∃ d ∈ D, d ⊆ X ∨ ∀ i ∈ d, i ∉ X

private def Reaches (b n k : ZFSet.{u}) : Prop :=
  ∃ m ∈ b, n ⊆ m ∧ m ∈ k

private def Meets (L b i : ZFSet.{u}) : Prop :=
  Reaches b (apply L i) (apply L (insert i i))

private theorem bound_three (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M)
    (hia : IsInfiniteSubOmega a) (hib : IsInfiniteSubOmega b) (hic : IsInfiniteSubOmega c) :
    ∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, Reaches a n (apply f n) ∧
      Reaches b n (apply f n) ∧ Reaches c n (apply f n) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hw hw
    (P := fun n k ↦ Reaches a n k ∧ Reaches b n k ∧ Reaches c n k)
    (by unfold Reaches; in_model) fun n hn ↦ by
      obtain ⟨i, hi, hni⟩ := hia.2 n hn
      obtain ⟨j, hj, hnj⟩ := hib.2 n hn
      obtain ⟨l, hl, hnl⟩ := hic.2 n hn
      obtain ⟨k, hk, h⟩ := exists_omega_bound_finite (((Set.finite_singleton l).insert j).insert i)
        (by simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
            rintro _ (rfl | rfl | rfl)
            exacts [hia.1 hi, hib.1 hj, hic.1 hl])
      exact ⟨k, hk, ⟨i, hi, (isOrdinal_omega.mem (hia.1 hi)).isTransitive _ hni, h i (by simp)⟩,
        ⟨j, hj, (isOrdinal_omega.mem (hib.1 hj)).isTransitive _ hnj, h j (by simp)⟩,
        l, hl, (isOrdinal_omega.mem (hic.1 hl)).isTransitive _ hnl, h l (by simp)⟩
  exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, h⟩

private theorem meets_of_fits {f i : ZFSet.{u}} (hf : Fits L f i)
    (h : Reaches b (apply L i) (apply f (apply L i))) : Meets L b i := by
  obtain ⟨m, hm, hmi, hmf⟩ := h
  exact ⟨m, hm, hmi, hf hmf⟩

private theorem exists_quotient (hd : ¬ DominatingLe M B) (hB : B ∈ M)
    (hs : HasInjectionIn M ZFSet.omega B) (hi : ∀ b ∈ B, IsInfiniteSubOmega b) :
    ∃ L ∈ omegaFunsIn M, (∃ h, IsBlockPartition L h) ∧
      ∀ a ∈ B, ∀ b ∈ B, ∀ c ∈ B, ∀ k ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, k ∈ i ∧
        Meets L a i ∧ Meets L b i ∧ Meets L c i := by
  have hI := prod_mem hB (prod_mem hB hB)
  have hid := hasInjectionIn_refl hB
  have hsmall := hasInjectionIn_prod_of_infinite hB hs hB (prod_mem hB hB) hid
    (hasInjectionIn_prod_of_infinite hB hs hB hB hid hid)
  obtain ⟨T, hT, hTf, hT'⟩ := exists_selector_of_definable hI omegaFunsIn_mem
    (P := fun p f ↦ ∃ a ∈ B, ∃ b ∈ B, ∃ c ∈ B, p = ZFSet.pair a (ZFSet.pair b c) ∧
      ∀ n ∈ ZFSet.omega, Reaches a n (apply f n) ∧ Reaches b n (apply f n) ∧
        Reaches c n (apply f n))
    (by unfold Reaches; in_model) fun p hp ↦ by
      obtain ⟨a, ha, q, hq, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, c, hc, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨f, hf, h⟩ := bound_three (trans hB ha) (trans hB hb) (trans hB hc)
        (hi _ ha) (hi _ hb) (hi _ hc)
      exact ⟨f, hf, a, ha, b, hb, c, hc, rfl, h⟩
  obtain ⟨h, hh⟩ := Scale.exists_mem_omegaFunsIn (N := M)
  obtain ⟨L, hL, hp, hfit⟩ := exists_partition (fun h ↦ hd (h.mono hI hB hsmall)) hI hT hTf hh
  refine ⟨L, hL, ⟨h, hp⟩, fun a ha b hb c hc k hk ↦ ?_⟩
  have htr := ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hb, hc⟩⟩
  obtain ⟨i, hi, hki, hf⟩ := hfit _ htr _ (ZFSet.omega_succ hk)
  obtain ⟨a', -, b', -, c', -, he, h⟩ := hT' _ htr
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨h1, h2, h3⟩ := h _ (apply_mem_codomain (mem_omegaFunsIn.mp hL).2 hi)
  exact ⟨i, hi, hki (ZFSet.mem_insert _ _), meets_of_fits hf h1, meets_of_fits hf h2,
    meets_of_fits hf h3⟩

/-- A reaping family of size below the dominating number gives a directed
ultrafilter base of at most the same size. -/
theorem exists_base_of_reaps (hB : B ∈ M) (hr : Reaps M B) (hd : ¬ DominatingLe M B) :
    ∃ D, Base M D ∧ HasInjectionIn M D B := by
  have hω := hasInjectionIn_trans omega_mem aleph1In_mem hB
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hB omega_mem fun hc ↦
      not_reapingLe_omega ⟨B, hB, hc, hr⟩)
  obtain ⟨hi, hr⟩ := hr
  obtain ⟨L, hL, ⟨h, hp⟩, hm⟩ := exists_quotient hd hB hω hi
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨S, hS, hSf, hS'⟩ := exists_selector_of_definable hB (powersetIn_mem hw)
    (P := fun b d ↦ ∀ i ∈ ZFSet.omega, i ∈ d ↔ Meets L b i)
    (by unfold Meets Reaches; in_model) fun b hb ↦ by
      let d := ZFSet.sep (Meets L b) ZFSet.omega
      have hdm : d ∈ M := by unfold d Meets Reaches; in_model
      exact ⟨d, (mem_powersetIn hw).mpr ⟨hdm, ZFSet.sep_subset⟩,
        fun i hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)⟩
  have hsub {d} (hd : d ∈ ran S) := ((mem_powersetIn hw).mp (ran_subset_of_isFunc hSf hd)).2
  have hindex {d} (hd : d ∈ ran S) : ∃ b ∈ B, apply S b = d := by
    obtain ⟨b, hb⟩ := mem_ran.mp hd
    exact ⟨b, (ZFSet.pair_mem_prod.mp (hSf.1 hb)).1,
      apply_eq_of_mem (isFunction_of_isFunc hSf) hb⟩
  have hdec (X) (hX : X ∈ M) : ∃ d ∈ ran S, d ⊆ X ∨ ∀ i ∈ d, i ∉ X := by
    let Y := ZFSet.sep (fun n ↦ ∃ i ∈ ZFSet.omega, i ∈ X ∧ apply L i ⊆ n ∧
      n ∈ apply L (insert i i)) ZFSet.omega
    have hY : Y ∈ M := by in_model
    obtain ⟨b, hb, hb'⟩ := hr Y ((mem_powersetIn hw).mpr ⟨hY, ZFSet.sep_subset⟩)
    have hd := apply_mem_ran_of_isFunc hSf hb
    refine ⟨_, hd, ?_⟩
    rcases hb' with h | h
    · left
      intro i hdi
      obtain ⟨n, hn, hin, hni⟩ := (hS' b hb i (hsub hd hdi)).mp hdi
      obtain ⟨hnw, j, hj, hjX, hjn, hnj⟩ := ZFSet.mem_sep.mp (h hn)
      exact (hp.unique hL (hsub hd hdi) hj hnw hin hni hjn hnj).symm ▸ hjX
    · right
      intro i hdi hiX
      obtain ⟨n, hn, hin, hni⟩ := (hS' b hb i (hsub hd hdi)).mp hdi
      exact ZFSet.notMem_empty n (h ▸ ZFSet.mem_inter.mpr
        ⟨hn, ZFSet.mem_sep.mpr ⟨(hi b hb).1 hn, i, hsub hd hdi, hiX, hin, hni⟩⟩)
  have hsize := hasInjectionIn_ran_of_func hB hS hSf
  refine ⟨ran S, ⟨ran_mem hS, fun h ↦ hd (h.mono (ran_mem hS) hB hsize),
    fun d hd ↦ ⟨hsub hd, ?_⟩, fun a ha b hb ↦ ?_, hdec⟩, hsize⟩
  · obtain ⟨b, hb, rfl⟩ := hindex hd
    intro k hk
    obtain ⟨i, hi, hki, h, -⟩ := hm _ hb _ hb _ hb _ hk
    exact ⟨i, (hS' _ hb i hi).mpr h, hki⟩
  · obtain ⟨c, hc, hc'⟩ := hdec _ (inter_mem (trans (ran_mem hS) ha) (trans (ran_mem hS) hb))
    refine ⟨c, hc, ?_⟩
    rcases hc' with h | h
    · exact ⟨fun _ hi ↦ (ZFSet.mem_inter.mp (h hi)).1,
        fun _ hi ↦ (ZFSet.mem_inter.mp (h hi)).2⟩
    obtain ⟨a, ha', rfl⟩ := hindex ha
    obtain ⟨b, hb', rfl⟩ := hindex hb
    obtain ⟨c, hc', rfl⟩ := hindex hc
    obtain ⟨i, hi, -, h1, h2, h3⟩ := hm _ ha' _ hb' _ hc' _ ZFSet.omega_zero
    exact (h i ((hS' _ hc' i hi).mpr h3) (ZFSet.mem_inter.mpr
      ⟨(hS' _ ha' i hi).mpr h1, (hS' _ hb' i hi).mpr h2⟩)).elim

/-- Miller reaping and a large dominating number give a base of size at most ℵ₁. -/
theorem exists_base (hr : MillerReapingIn M) (hd : ¬ DominatingNumberEqAleph1In M) :
    ∃ D, Base M D ∧ SmallIn M D := by
  obtain ⟨B, hB, hs, hb⟩ := hr
  obtain ⟨D, h, hi⟩ := exists_base_of_reaps hB hb (not_dominatingLe_of_small hd hB hs)
  exact ⟨D, h, hasInjectionIn_trans h.mem hB aleph1In_mem hi hs⟩

end TopologyByExample.Forcing.Internal.Tr
