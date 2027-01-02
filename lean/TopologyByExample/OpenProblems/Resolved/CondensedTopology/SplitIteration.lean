/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitLabels
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Definability.Choice

/-!
# Knaster tails of finite support iterations with ground colours

A presentation of each iterand by a fixed set of labels can record the
centred class of a condition as part of its label. This suffices to read
a finite assignment of colours from each iteration condition.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book C : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}

/-- A colouring of the labels at each stage, already available in the ground,
such that any two labels of the same colour give compatible conditions. -/
structure GroundColours (I : FSFrame M.carrier) {book : ZFSet.{u}}
    (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (C : ZFSet.{u}) : Prop where
  /-- The colours are given by one ground array. -/
  mem : C ∈ M.carrier
  /-- The colours are natural numbers. -/
  nat : ∀ β ∈ I.L, ∀ ξ ∈ I.W, apply C (ZFSet.pair β ξ) ∈ ZFSet.omega
  /-- In each prefix extension, same-colour labels have a common lower bound. -/
  linked : ∀ β (hβ : β ∈ I.L) (hg : I.Good β (I.le book β) (apply book β))
    (K : Set ZFSet.{u}) (hK : IsGeneric (I.before hb hbf hβ) K),
    ∀ ξ ∈ I.W, ∀ η ∈ I.W, apply C (ZFSet.pair β ξ) = apply C (ZFSet.pair β η) →
      (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
        (apply_mem_codomain hbf hβ) hg hK).Compat ξ η

private theorem value {α p β : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hp : p ∈ I.conds α) (hβ : β ∈ dom p) : apply p β ∈ I.W := by
  obtain ⟨-, hs, hf, -⟩ := (I.mem_conds (I.stage_mem hα)).1 hp
  exact (ZFSet.pair_mem_prod.1 (hs (pair_apply_mem hf hβ))).2

private def matchAt (C p q : ZFSet.{u}) : Prop :=
  ∀ β ∈ dom p, β ∈ dom q →
    apply C (ZFSet.pair β (apply p β)) = apply C (ZFSet.pair β (apply q β))

private theorem matchAt.restrict_left {p q β : ZFSet.{u}} (h : matchAt C p q)
    (hp : IsFunction p) (hq : IsFunction q) : matchAt C (restrict p β) (restrict q β) := by
  intro i hip hiq
  rw [dom_restrict, ZFSet.mem_inter] at hip hiq
  rw [apply_restrict hp hip.1 hip.2, apply_restrict hq hiq.1 hiq.2]
  exact h i hip.1 hiq.1

private theorem GroundColours.compat (H : GroundColours I hb hbf C)
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {p q : ZFSet.{u}}
    (hp : p ∈ I.conds α) (hq : q ∈ I.conds α) (hm : matchAt C p q) :
    (I.poset book hb hbf α hα).Compat p q := by
  induction α using ZFSet.inductionOn generalizing p q with
  | _ α ih =>
  have ha := I.stage_mem hα
  have ho := I.ordinal hα
  have hps := ((I.mem_conds_iff ha I.L_mem (I.stage_subset hα)).1 hp).2
  have hqs := ((I.mem_conds_iff ha I.L_mem (I.stage_subset hα)).1 hq).2
  have hpf := ((I.mem_conds ha).1 hp).2.2.1
  have hqf := ((I.mem_conds ha).1 hq).2.2.1
  have prev (β) (hb' : β ∈ α) :
      (I.poset book hb hbf β (I.stage_of_mem hα hb')).Compat (restrict p β) (restrict q β) :=
    ih β hb' _ (I.restrict_mem_conds ha (trans ha hb') (ho.isTransitive _ hb') hp)
      (I.restrict_mem_conds ha (trans ha hb') (ho.isTransitive _ hb') hq)
      (hm.restrict_left hpf hqf)
  have glue (β) (hb' : β ∈ α) (hs : dom p ∩ dom q ⊆ β) :
      (I.poset book hb hbf α hα).Compat p q := by
    obtain ⟨u, hu, hup, huq⟩ := prev β hb'
    exact I.compat_limit hb hbf hα hb' hp hq hs hu _ hup huq
  by_cases h0 : α = ∅
  · subst α
    have hem {r} (hr : r ∈ I.conds ∅) : r = ∅ := by
      apply (ZFSet.eq_empty _).2
      intro z hz
      obtain ⟨i, hi, -⟩ := ZFSet.mem_prod.1 (((I.mem_conds ha).1 hr).2.1 hz)
      exact ZFSet.notMem_empty _ hi
    rw [hem hp, hem hq]
    exact .refl (I.empty_mem_conds ha)
  by_cases hlim : ∀ β ∈ α, insert β β ∈ α
  · obtain ⟨β, hb', hsub⟩ :=
      exists_bound_finite_subset_limit ho h0 hlim hps ((I.mem_conds ha).1 hp).2.2.2
    exact glue β hb' fun _ h ↦ hsub (ZFSet.mem_inter.1 h).1
  push Not at hlim
  obtain ⟨β, hba, hnb⟩ := hlim
  have he := eq_succ_of_notMem ho hba hnb
  by_cases hboth : β ∈ dom p ∧ β ∈ dom q
  case neg =>
    apply glue β hba
    intro x hx
    have hx' := hps (ZFSet.mem_inter.1 hx).1
    rw [← he] at hx'
    exact (ZFSet.mem_insert_iff.1 hx').resolve_left fun h ↦
      hboth (h ▸ ZFSet.mem_inter.1 hx)
  have hβ := I.stage_subset hα hba
  obtain ⟨u, hu, hup, huq⟩ := prev β hba
  obtain ⟨K, hK, huK⟩ := exists_generic M (I.before hb hbf hβ) hu
  have hpK := hK.upward huK hup.mem_right hup
  have hqK := hK.upward huK huq.mem_right huq
  subst α
  by_cases hg : I.Good β (I.le book β) (apply book β)
  · obtain ⟨ζ, hz, hz1, hz2⟩ := H.linked β hβ hg K hK _ (value hα hp hboth.1) _
      (value hα hq hboth.2) (hm β hboth.1 hboth.2)
    refine I.compat_of_generic hb hbf hβ hα hK hp hq hpK hqK hz fun _ ↦ ⟨fun _ ↦ ?_, fun _ ↦ ?_⟩
    · obtain ⟨-, -, t, ht, htK⟩ := I.mem_eval.1 hz1
      exact ⟨t, ht, (mem_genericSet hK.subset).1 htK⟩
    · obtain ⟨-, -, t, ht, htK⟩ := I.mem_eval.1 hz2
      exact ⟨t, ht, (mem_genericSet hK.subset).1 htK⟩
  exact I.compat_of_generic hb hbf hβ hα hK hp hq hpK hqK I.zero fun h ↦ (hg h).elim

/-- Reading the colour on each coordinate gives a ground-model assignment
of finite labels to conditions of the iteration. -/
theorem GroundColours.finiteLabels (H : GroundColours I hb hbf C)
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    ∃ F, FiniteLabels (I.poset book hb hbf α hα) F := by
  have := M.model
  have ha := I.stage_mem hα
  have hc := H.mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hprod := prod_mem ha hw
  let R (p f : ZFSet.{u}) := dom f = dom p ∧
    ∀ β ∈ dom p, apply f β = apply C (ZFSet.pair β (apply p β))
  have ht (p) (hp : p ∈ I.conds α) :
      ∃ f ∈ powersetIn M.carrier (ZFSet.prod α ZFSet.omega), R p f := by
    have hpm := trans (I.conds_mem ha) hp
    have hps := ((I.mem_conds_iff ha I.L_mem (I.stage_subset hα)).1 hp).2
    obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable (dom_mem hpm) hw
      (P := fun β n ↦ n = apply C (ZFSet.pair β (apply p β))) (by zfdef)
      fun β hβ ↦ ⟨_, H.nat β (I.stage_subset hα (hps hβ)) _ (value hα hp hβ), rfl⟩
    refine ⟨f, (mem_powersetIn hprod).2 ⟨hf, fun z hz ↦ ?_⟩, dom_eq_of_isFunc hff, hfe⟩
    obtain ⟨β, hβ, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hff.1 hz)
    exact ZFSet.pair_mem_prod.2 ⟨hps hβ, hn⟩
  obtain ⟨F, hF, _, he⟩ := exists_selector_of_definable
    (I.conds_mem ha) (powersetIn_mem hprod) (P := R) (by unfold R; zfdef) ht
  refine ⟨F, hF, fun p hp ↦ ?_, fun p hp ↦ ?_, fun p hp q hq h ↦ ?_⟩
  · rw [(he p hp).1]
    exact ((I.mem_conds ha).1 hp).2.2.2
  · rw [(he p hp).1]
    intro β hβ
    rw [(he p hp).2 β hβ]
    have hps := ((I.mem_conds_iff ha I.L_mem (I.stage_subset hα)).1 hp).2
    exact H.nat β (I.stage_subset hα (hps hβ)) _ (value hα hp hβ)
  · rw [(he p hp).1, (he q hq).1] at h
    exact H.compat hα hp hq fun β hβ hβ' ↦
      ((he p hp).2 β hβ).symm.trans ((h β hβ hβ').trans ((he q hq).2 β hβ'))

/-- The finite support iteration has the Knaster property at any regular
uncountable cardinal of the ground. -/
theorem GroundColours.knaster (H : GroundColours I hb hbf C)
    {α κ : ZFSet.{u}} (hα : α ∈ insert I.L I.L) (hκ : κ ∈ M.carrier)
    (hr : IsRegularUncountableIn M.carrier κ) : CofinalKnaster (I.poset book hb hbf α hα) κ := by
  obtain ⟨F, hF⟩ := H.finiteLabels hα
  exact hF.knaster hκ hr

/-- A cut with a cofinal sequence of regular uncountable length retains the
separation restriction in an extension by such an iteration. -/
theorem GroundColours.no_separation (H : GroundColours I hb hbf C)
    {α κ δ d T A : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hκ : κ ∈ M.carrier) (hr : IsRegularUncountableIn M.carrier κ)
    (hδ : δ ∈ M.carrier) (ho : ZFSet.IsOrdinal δ)
    (hd : d ∈ M.carrier) (hdf : ZFSet.IsFunc κ δ d)
    (hm : ∀ i ∈ κ, ∀ j ∈ κ, i ∈ j → apply d i ∈ apply d j)
    (hu : ∀ i ∈ δ, ∃ j ∈ κ, i ∈ apply d j)
    (hT : T ∈ M.carrier) (ht : DecidesAt M.carrier δ T)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hA : A ∈ (M.extend _ hG).carrier) (hl : CofinalOld M.carrier δ T A) :
    ¬ CofinalOld M.carrier δ T (ZFSet.omega \ A) :=
  OpenSplit.no_separation hδ ho hT ht
    ((H.knaster hα hκ hr).reindex hκ hδ ho hd hdf hm hu) hG hA hl

end TopologyByExample.Forcing.OpenSplit
