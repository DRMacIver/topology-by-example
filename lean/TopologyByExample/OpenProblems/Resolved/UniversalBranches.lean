/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalSentence
import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Subsets of ω₁ as branches of a tree of size ℵ₁

Let CH hold in a transitive model. There are only ℵ₁ many bounded subsets of ω₁, so the pairs of
a level and a subset of this level can be coded by the elements of ω₁. Each subset of ω₁ gives the
branch of its initial segments. A one-to-one family of subsets of ω₁ therefore gives a family of
distinct branches of one tree on ω₁.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Under CH there is a one-to-one code in ω₁ for the pairs of a level and a subset of it. -/
theorem exists_node_code (hCH : CHIn M) :
    ∃ U ∈ M, (∀ β ∈ aleph1In M, ∀ x ∈ M, x ⊆ β → x ∈ U) ∧
      HasInjectionIn M (ZFSet.prod (aleph1In M) U) (aleph1In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := M)
  have hP := powersetIn_mem h1
  have hPP := powersetIn_mem hP
  have hω := omega_subset_aleph1In (M := M)
  let F := ZFSet.sep (fun z ↦ ∃ β ∈ aleph1In M, ∃ y ∈ powersetIn M (powersetIn M (aleph1In M)),
    z = ZFSet.pair β y ∧ ∀ x ∈ powersetIn M (aleph1In M), x ∈ y ↔ x ⊆ β)
    (ZFSet.prod (aleph1In M) (powersetIn M (powersetIn M (aleph1In M))))
  have hF : F ∈ M := sep_mem_of_definable (by zfdef) (prod_mem h1 hPP)
  have hFm {β y : ZFSet.{u}} : ZFSet.pair β y ∈ F ↔ β ∈ aleph1In M ∧ y = powersetIn M β := by
    constructor
    · intro h
      obtain ⟨-, β', hβ, y', hy, he, h'⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hβ, ZFSet.ext fun x ↦ ?_⟩
      rw [mem_powersetIn (trans h1 hβ)]
      constructor
      · intro hx
        have hx' := ((mem_powersetIn hP).mp hy).2 hx
        exact ⟨((mem_powersetIn h1).mp hx').1, (h' x hx').mp hx⟩
      · rintro ⟨hxM, hx⟩
        exact (h' x ((mem_powersetIn h1).mpr
          ⟨hxM, fun _ hi ↦ hc.1.isTransitive _ hβ (hx hi)⟩)).mpr hx
    · rintro ⟨hβ, rfl⟩
      have hy : powersetIn M β ∈ powersetIn M (powersetIn M (aleph1In M)) := by
        refine (mem_powersetIn hP).mpr ⟨powersetIn_mem (trans h1 hβ), fun x hx ↦ ?_⟩
        obtain ⟨hxM, hx'⟩ := (mem_powersetIn (trans h1 hβ)).mp hx
        exact (mem_powersetIn h1).mpr ⟨hxM, fun _ hi ↦ hc.1.isTransitive _ hβ (hx' hi)⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hy⟩, β, hβ, _, hy, rfl,
        fun x hx ↦ ?_⟩
      rw [mem_powersetIn (trans h1 hβ)]
      exact and_iff_right ((mem_powersetIn h1).mp hx).1
  have hfun : IsFunction F := by
    refine ⟨fun z hz ↦ ?_, fun β y y' h h' ↦ (hFm.mp h).2.trans (hFm.mp h').2.symm⟩
    obtain ⟨-, β, -, y, -, he, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨β, y, he⟩
  have hdom : dom F = aleph1In M := ZFSet.ext fun β ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ (hFm.mp h).1, fun h ↦ ⟨_, hFm.mpr ⟨h, rfl⟩⟩⟩
  have hU : HasInjectionIn M (ZFSet.sUnion (ran F)) (aleph1In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1 hc hω h1 (hasInjectionIn_refl h1) hF hfun hdom
      fun β hβ ↦ ?_
    rw [apply_eq_of_mem hfun (hFm.mpr ⟨hβ, rfl⟩)]
    have hβM := trans h1 hβ
    exact hasInjectionIn_trans (powersetIn_mem hβM) (powersetIn_mem omega_mem) h1
      (hasInjectionIn_powersetIn_of_hasInjectionIn hβM omega_mem (isCountableIn_of_mem_aleph1In hβ))
      hCH
  have hUM := sUnion_mem (ran_mem hF)
  refine ⟨ZFSet.sUnion (ran F), hUM, fun β hβ x hx hxβ ↦ ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨β, hFm.mpr ⟨hβ, rfl⟩⟩, (mem_powersetIn (trans h1 hβ)).mpr ⟨hx, hxβ⟩⟩,
    hasInjectionIn_prod_of_bounds h1 hc hω h1 hUM (hasInjectionIn_refl h1) hU⟩

/-- Under CH every set that embeds into the power set of ω₁ indexes distinct branches of a tree
on ω₁. -/
theorem exists_tree (hCH : CHIn M) {A : ZFSet.{u}} (hA : A ∈ M)
    (hinj : HasInjectionIn M A (powersetIn M (aleph1In M))) :
    ∃ b ∈ M, Tree (aleph1In M) A b := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hc := isCardinalIn_aleph1In (M := M)
  have hP := powersetIn_mem h1
  obtain ⟨U, hU, hUm, e, he, hei⟩ := exists_node_code hCH
  obtain ⟨f, hf, hfi⟩ := hinj
  let b := ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ β ∈ aleph1In M, ∃ n ∈ aleph1In M,
    z = ZFSet.pair (ZFSet.pair a β) n ∧ ∃ y ∈ powersetIn M (aleph1In M), ZFSet.pair a y ∈ f ∧
      ∃ x ∈ U, ZFSet.pair (ZFSet.pair β x) n ∈ e ∧ x ⊆ β ∧ ∀ i ∈ β, i ∈ x ↔ i ∈ y)
    (ZFSet.prod (ZFSet.prod A (aleph1In M)) (aleph1In M))
  have hb : b ∈ M := sep_mem_of_definable (by zfdef) (prod_mem (prod_mem hA h1) h1)
  let y (a : ZFSet.{u}) : ZFSet.{u} := apply f a
  let x (a β : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun i ↦ i ∈ y a) β
  have hy {a : ZFSet.{u}} (ha : a ∈ A) : ZFSet.pair a (y a) ∈ f ∧ y a ⊆ aleph1In M ∧ y a ∈ M := by
    have h := pair_apply_mem (isFunction_of_isFunc hfi.1) ((dom_eq_of_isFunc hfi.1).symm ▸ ha)
    have h' := (mem_powersetIn h1).mp (ZFSet.pair_mem_prod.mp (hfi.1.1 h)).2
    exact ⟨h, h'.2, h'.1⟩
  have hx {a β : ZFSet.{u}} (ha : a ∈ A) (hβ : β ∈ aleph1In M) : x a β ∈ U := by
    have hyM := (hy ha).2.2
    exact hUm β hβ _ (sep_mem_of_definable (by zfdef) (trans h1 hβ)) ZFSet.sep_subset
  have hbm {a β n : ZFSet.{u}} (ha : a ∈ A) (hβ : β ∈ aleph1In M) :
      ZFSet.pair (ZFSet.pair a β) n ∈ b ↔ ZFSet.pair (ZFSet.pair β (x a β)) n ∈ e := by
    constructor
    · intro h
      obtain ⟨-, a', -, β', -, n', -, h2, y', -, hfy, x', -, hex, hxβ, hxy⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
      have hy' : y' = y a := (hfi.1.2 a ha).unique hfy (hy ha).1
      have hx' : x' = x a β := ZFSet.ext fun i ↦ by
        refine ⟨fun hi ↦ ZFSet.mem_sep.mpr ⟨hxβ hi, hy' ▸ (hxy i (hxβ hi)).mp hi⟩, fun hi ↦ ?_⟩
        obtain ⟨h4, h5⟩ := ZFSet.mem_sep.mp hi
        exact (hxy i h4).mpr (hy' ▸ h5)
      exact hx' ▸ hex
    · intro h
      have hn := (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hβ⟩, hn⟩,
        a, ha, β, hβ, n, hn, rfl, y a, (ZFSet.pair_mem_prod.mp (hfi.1.1 (hy ha).1)).2, (hy ha).1,
        x a β, hx ha hβ, h, ZFSet.sep_subset, fun i hi ↦
          ⟨fun h' ↦ (ZFSet.mem_sep.mp h').2, fun h' ↦ ZFSet.mem_sep.mpr ⟨hi, h'⟩⟩⟩
  have hnode {a β : ZFSet.{u}} (ha : a ∈ A) (hβ : β ∈ aleph1In M) :
      ZFSet.pair β (x a β) ∈ ZFSet.prod (aleph1In M) U :=
    ZFSet.pair_mem_prod.mpr ⟨hβ, hx ha hβ⟩
  refine ⟨b, hb, fun a ha β hβ ↦ ?_, fun a ha a' ha' β hβ β' hβ' n hn h h' ↦ ?_,
    fun a ha a' ha' h ↦ ?_⟩
  · obtain ⟨n, hn, hu⟩ := hei.1.2 _ (hnode ha hβ)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2, (hbm ha hβ).mpr hn,
      fun m _ hm ↦ hu m ((hbm ha hβ).mp hm)⟩
  · have h2 := hei.2 _ (hnode ha hβ) _ (hnode ha' hβ') n hn ((hbm ha hβ).mp h)
      ((hbm ha' hβ').mp h')
    obtain ⟨rfl, h3⟩ := ZFSet.pair_inj.mp h2
    refine ⟨rfl, fun γ hγ m _ hm ↦ ?_⟩
    have hγ1 := hc.1.isTransitive _ hβ hγ
    have h4 : x a γ = x a' γ := ZFSet.ext fun i ↦ by
      have h5 := ZFSet.ext_iff.mp h3 i
      simp only [x, ZFSet.mem_sep] at h5 ⊢
      refine and_congr_right fun hi ↦ ?_
      have hiβ := (hc.1.mem hβ).isTransitive _ hγ hi
      simpa only [hiβ, true_and] using h5
    rw [hbm ha hγ1] at hm
    rw [hbm ha' hγ1, ← h4]
    exact hm
  · have h2 {β : ZFSet.{u}} (hβ : β ∈ aleph1In M) : x a β = x a' β := by
      obtain ⟨n, hn, -⟩ := hei.1.2 _ (hnode ha hβ)
      have hn1 := (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2
      have h3 := (hbm ha' hβ).mp (h β hβ n hn1 ((hbm ha hβ).mpr hn))
      exact (ZFSet.pair_inj.mp (hei.2 _ (hnode ha hβ) _ (hnode ha' hβ) n hn1 hn h3)).2
    have hlim := isLimitOrdinal_of_isCardinalIn h1 hc omega_subset_aleph1In
    have h3 : y a = y a' := ZFSet.ext fun i ↦ by
      by_cases hi : i ∈ aleph1In M
      · have h4 := ZFSet.ext_iff.mp (h2 (hlim.2.2 i hi)) i
        simpa only [x, ZFSet.mem_sep, ZFSet.mem_insert_iff, true_or, true_and] using h4
      · exact ⟨fun h' ↦ (hi ((hy ha).2.1 h')).elim, fun h' ↦ (hi ((hy ha').2.1 h')).elim⟩
    exact hfi.2 a ha a' ha' (y a) (ZFSet.pair_mem_prod.mp (hfi.1.1 (hy ha).1)).2 (hy ha).1
      (h3 ▸ (hy ha').1)

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
