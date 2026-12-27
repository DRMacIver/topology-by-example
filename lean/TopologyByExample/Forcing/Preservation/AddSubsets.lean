/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Extension.Model
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Adding many subsets of a set

Let the conditions of a poset be partial functions from `κ × ν` to `2`, ordered by reverse
inclusion, such that a condition can be extended by a value at any new argument, and such that for
any two members of `κ` some `α ∈ ν` is new for both. Then the generic function gives a different
subset of `ν` for each member of `κ` (`hasInjectionIn_powersetIn_of_partial_functions`). This holds
if the conditions are the partial functions whose domain has size at most `μ`, for an infinite
cardinal `μ` smaller than the size of `ν`
(`hasInjectionIn_powersetIn_of_small_partial_functions`).

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Split

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {κ ν p ξ ξ' : ZFSet.{u}}

/-- If a condition can be extended by a value at any new argument, and some `α ∈ ν` is new for both
`ξ` and `ξ'`, then the condition has an extension with value `1` at `(ξ, α)` and value `0` at
`(ξ', α)`. -/
theorem exists_split_of_insert (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p)
    (hi : ∀ p ∈ P.P, ∀ x ∈ ZFSet.prod κ ν, x ∉ dom p → ∀ b ∈ zfNat 2,
      insert (ZFSet.pair x b) p ∈ P.P)
    (hn : ∃ α ∈ ν, ZFSet.pair ξ α ∉ dom p ∧ ZFSet.pair ξ' α ∉ dom p) (hp : p ∈ P.P)
    (hξ : ξ ∈ κ) (hξ' : ξ' ∈ κ) (hne : ξ ≠ ξ') :
    ∃ q, P.Le q p ∧ ∃ α ∈ ν, ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈ q ∧
      ZFSet.pair (ZFSet.pair ξ' α) (zfNat 0) ∈ q := by
  obtain ⟨α, hα, h1, h2⟩ := hn
  have hq := hi p hp _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩) h1 (zfNat 1)
    (zfNat_mem_iff.mpr (by omega))
  have hr := hi _ hq _ (ZFSet.pair_mem_prod.mpr ⟨hξ', hα⟩) (fun h ↦ ?_) (zfNat 0)
    (zfNat_mem_iff.mpr (by omega))
  · exact ⟨_, hle.mpr ⟨hr, hp, fun z hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩,
      α, hα, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), ZFSet.mem_insert _ _⟩
  · rw [dom_insert_pair, ZFSet.mem_insert_iff] at h
    exact h.elim (fun h ↦ hne (ZFSet.pair_inj.mp h).1.symm) h2

end Split

variable (N : CTM.{u}) {P : ForcingPoset N.carrier} {κ ν : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Let the conditions of a poset be partial functions, ordered by reverse inclusion, and suppose
that for all different `ξ`, `ξ'` in `κ` every condition has an extension with value `1` at `(ξ, α)`
and value `0` at `(ξ', α)` for some `α ∈ ν`. Then the poset adds `κ` subsets of `ν`. -/
theorem hasInjectionIn_powersetIn_of_split (hκ : κ ∈ N.carrier) (hν : ν ∈ N.carrier)
    (hf : ∀ p ∈ P.P, IsFunction p) (hle : ∀ {p q}, P.Le p q → q ⊆ p)
    (h : ∀ p ∈ P.P, ∀ ξ ∈ κ, ∀ ξ' ∈ κ, ξ ≠ ξ' → ∃ q, P.Le q p ∧ ∃ α ∈ ν,
      ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈ q ∧ ZFSet.pair (ZFSet.pair ξ' α) (zfNat 0) ∈ q)
    (hG : IsGeneric P G) :
    HasInjectionIn (N.extend P hG).carrier κ (powersetIn (N.extend P hG).carrier ν) := by
  have hs : N.carrier ⊆ (N.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hF := sUnion_mem (M := (N.extend P hG).carrier)
    (genericSet_mem_genericExtension P hG.toIsFilter)
  have he {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (genericSet P G) ↔ ∃ p ∈ G, z ∈ p := by
    rw [ZFSet.mem_sUnion]
    exact exists_congr fun _ ↦ and_congr_left fun _ ↦ mem_genericSet hG.subset
  have h1 := zfNat_mem (M := (N.extend P hG).carrier) 1
  have hν' := hs hν
  refine hasInjectionIn_of_selector (hs hκ) (powersetIn_mem hν') (P := fun ξ s ↦ ∀ α ∈ ν,
    α ∈ s ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈ ZFSet.sUnion (genericSet P G)) (by zfdef)
    (fun ξ hξ ↦ ?_) fun ξ hξ ξ' hξ' s _ hs1 hs2 ↦ ?_
  · have hξM := hs (trans hκ hξ)
    exact ⟨ZFSet.sep (fun α ↦ ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈
        ZFSet.sUnion (genericSet P G)) ν, (mem_powersetIn hν').mpr
      ⟨sep_mem_of_definable (by zfdef) hν', ZFSet.sep_subset⟩, fun α hα ↦
        ZFSet.mem_sep.trans (and_iff_right hα)⟩
  · by_contra hne
    have hξM := trans hκ hξ
    have hξM' := trans hκ hξ'
    have h0N := zfNat_mem (M := N.carrier) 0
    have h1N := zfNat_mem (M := N.carrier) 1
    obtain ⟨p, hp, ⟨α, hα, hp1, hp0⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun p ↦ ∃ α ∈ ν, ZFSet.pair (ZFSet.pair ξ α) (zfNat 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ' α) (zfNat 0) ∈ p) (by zfdef) fun p hp _ ↦
        let ⟨q, hq, hα⟩ := h p hp ξ hξ ξ' hξ' hne; ⟨q, hq.mem_left, hq, hα⟩
    obtain ⟨q, hq, hq1⟩ := he.mp ((hs2 α hα).mp ((hs1 α hα).mpr (he.mpr ⟨p, hp, hp1⟩)))
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact absurd (zfNat_injective ((hf r (hG.subset hr)).2 _ _ _ (hle hrp hp0) (hle hrq hq1)))
      (by omega)

/-- Let the conditions of a poset be partial functions from `κ × ν` to `2`, ordered by reverse
inclusion, such that a condition can be extended by a value at any new argument, and such that for
any two members of `κ` some `α ∈ ν` is new for both. Then the poset adds `κ` subsets of `ν`. -/
theorem hasInjectionIn_powersetIn_of_partial_functions (hκ : κ ∈ N.carrier) (hν : ν ∈ N.carrier)
    (hf : ∀ p ∈ P.P, IsFunction p) (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p)
    (hi : ∀ p ∈ P.P, ∀ x ∈ ZFSet.prod κ ν, x ∉ dom p → ∀ b ∈ zfNat 2,
      insert (ZFSet.pair x b) p ∈ P.P)
    (hn : ∀ p ∈ P.P, ∀ ξ ∈ κ, ∀ ξ' ∈ κ, ∃ α ∈ ν,
      ZFSet.pair ξ α ∉ dom p ∧ ZFSet.pair ξ' α ∉ dom p)
    (hG : IsGeneric P G) :
    HasInjectionIn (N.extend P hG).carrier κ (powersetIn (N.extend P hG).carrier ν) :=
  hasInjectionIn_powersetIn_of_split N hκ hν hf (fun h ↦ (hle.mp h).2.2)
    (fun p hp ξ hξ ξ' hξ' hne ↦
      exists_split_of_insert hle hi (hn p hp ξ hξ ξ' hξ') hp hξ hξ' hne) hG

/-- Let the conditions of a poset be the partial functions from `κ × ν` to `2` whose domain has size
at most the infinite cardinal `μ`, ordered by reverse inclusion. If `ν` does not have size at most
`μ`, then the poset adds `κ` subsets of `ν`. -/
theorem hasInjectionIn_powersetIn_of_small_partial_functions {μ : ZFSet.{u}} (hκ : κ ∈ N.carrier)
    (hν : ν ∈ N.carrier) (hμ : μ ∈ N.carrier) (hc : IsCardinalIn N.carrier μ)
    (hω : ZFSet.omega ⊆ μ) (hνμ : ¬ HasInjectionIn N.carrier ν μ)
    (hP : ∀ {p}, p ∈ P.P ↔ p ∈ N.carrier ∧ p ⊆ ZFSet.prod (ZFSet.prod κ ν) (zfNat 2) ∧
      IsFunction p ∧ HasInjectionIn N.carrier (dom p) μ)
    (hle : ∀ {p q}, P.Le p q ↔ p ∈ P.P ∧ q ∈ P.P ∧ q ⊆ p) (hG : IsGeneric P G) :
    HasInjectionIn (N.extend P hG).carrier κ (powersetIn (N.extend P hG).carrier ν) := by
  refine hasInjectionIn_powersetIn_of_partial_functions N hκ hν (fun p hp ↦ (hP.mp hp).2.2.1) hle
    (fun p hp x hx hxp b hb ↦ ?_) (fun p hp ξ hξ ξ' hξ' ↦ ?_) hG
  · obtain ⟨hpN, hps, hpf, hpc⟩ := hP.mp hp
    have hxN := trans (prod_mem hκ hν) hx
    refine hP.mpr ⟨insert_mem (pair_mem hxN (trans (zfNat_mem 2) hb)) hpN, fun z hz ↦ ?_,
      isFunction_insert_pair hpf hxp, ?_⟩
    · obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
      exacts [ZFSet.pair_mem_prod.mpr ⟨hx, hb⟩, hps hz]
    · rw [dom_insert_pair]
      exact hasInjectionIn_insert_of_infinite hμ (hasInjectionIn_of_subset omega_mem hω)
        (dom_mem hpN) hxN hpc
  · obtain ⟨hpN, -, -, hpc⟩ := hP.mp hp
    by_contra! hno
    have hd := dom_mem hpN
    have h (ζ) (hζ : ζ ∈ κ) : ZFSet.sep (fun α ↦ ZFSet.pair ζ α ∈ dom p) ν ∈ N.carrier ∧
        HasInjectionIn N.carrier (ZFSet.sep (fun α ↦ ZFSet.pair ζ α ∈ dom p) ν) μ := by
      have hζN := trans hκ hζ
      have hA := sep_mem_of_definable (P := fun α ↦ ZFSet.pair ζ α ∈ dom p) (by zfdef) hν
      exact ⟨hA, hasInjectionIn_trans hA hd hμ (hasInjectionIn_of_selector hA hd
        (P := fun α x ↦ x = ZFSet.pair ζ α) (by zfdef)
        (fun α hα ↦ ⟨_, (ZFSet.mem_sep.mp hα).2, rfl⟩)
        fun α _ β _ _ _ h h' ↦ (ZFSet.pair_inj.mp (h.symm.trans h')).2) hpc⟩
    refine hνμ (hasInjectionIn_trans hν (union_mem (h ξ hξ).1 (h ξ' hξ').1) hμ
      (hasInjectionIn_of_subset hν fun α hα ↦ ZFSet.mem_union.mpr ?_)
      (hasInjectionIn_union_of_card hμ hc hω (h ξ hξ).1 (h ξ' hξ').1 (h ξ hξ).2 (h ξ' hξ').2))
    by_cases h1 : ZFSet.pair ξ α ∈ dom p
    exacts [.inl (ZFSet.mem_sep.mpr ⟨hα, h1⟩), .inr (ZFSet.mem_sep.mpr ⟨hα, hno α hα h1⟩)]

end TopologyByExample.Forcing
