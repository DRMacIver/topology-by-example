/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Codes
public import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countably many colours for the factors

Label the factors injectively by the members of an almost disjoint family.
Given finitely many factors, choose in each label a number absent from all
other labels in the list. This number can be used as a tag in a finite
colour.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Hechler FSFrame

variable {V : Set ZFSet.{u}} [TransitiveModel V] {O C R X L A x i E p s g h k : ZFSet.{u}}

/-- An infinite set has arbitrarily late points off a finite family of sets
each of which it meets finitely. -/
theorem avoid_finite {α : Type*} {f : ZFSet.{u} → Prop} (hf : Often f)
    {Z : Set α} (hz : Z.Finite) {r : α → ZFSet.{u} → Prop}
    (hr : ∀ a ∈ Z, ¬ Often fun k ↦ f k ∧ r a k) :
    Often fun k ↦ f k ∧ ∀ a ∈ Z, ¬ r a k := by
  induction Z, hz using Set.Finite.induction_on with
  | empty => simpa
  | @insert a Z ha hf' ih =>
    obtain ⟨n, hn, hb⟩ := not_often (hr a (.inl rfl))
    intro m hm
    obtain ⟨k, hk, hmk, hfk, h⟩ := ih (fun a h ↦ hr a (.inr h)) _ (union_mem_omega hm hn)
    refine ⟨k, hk, mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk,
      hfk, fun b hb' e ↦ ?_⟩
    rcases hb' with rfl | h'
    · exact ZFSet.mem_asymm
        (mem_of_subset_of_mem hn hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk)
        (hb k hk ⟨hfk, e⟩)
    exact h b h' e

/-- An ordinal for each factor. -/
structure Labels (O C R L : ZFSet.{u}) : Prop where
  mem : ∀ g ∈ C, apply L g ∈ O
  eq : ∀ g ∈ C, ∀ h ∈ C, apply L g = apply L h ↔ Together O C R g h

theorem definable_together (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) :
    Definable2 V (Together O C R) := by
  unfold Together Agree Same Sign
  zfdef

theorem exists_labels (ho : O ∈ V) (hc : C ∈ V) (hr : R ∈ V) (hi : HasInjectionIn V C O)
    (hb : Blocks O C) : ∃ L ∈ V, Labels O C R L := by
  have hd := definable_together ho hc hr
  obtain ⟨Y, hY, hy, he⟩ := exists_selector_of_definable hc (powersetIn_mem hc)
    (P := fun g y ↦ ∀ h ∈ C, h ∈ y ↔ Together O C R g h) (by zfdef [hd]) fun g hg ↦
      ⟨ZFSet.sep (Together O C R g) C,
        (mem_powersetIn hc).mpr ⟨sep_mem_of_definable
          (by have h := trans hc hg; zfdef [hd]) hc, ZFSet.sep_subset⟩,
        fun _ h ↦ by rw [ZFSet.mem_sep, and_iff_right h]⟩
  obtain ⟨e, he', hif, hii⟩ := hasInjectionIn_trans (ran_mem hY) hc ho
    (hasInjectionIn_ran_of_func hc hY hy) hi
  have hm {g} (hg : g ∈ C) : apply Y g ∈ ran Y := apply_mem_ran_of_isFunc hy hg
  obtain ⟨L, hL, _, hl⟩ := exists_selector_of_definable hc ho
    (P := fun g n ↦ n = apply e (apply Y g)) (by zfdef)
    fun _ hg ↦ ⟨_, apply_mem_codomain hif (hm hg), rfl⟩
  refine ⟨L, hL, fun g hg ↦ (hl g hg).symm ▸ apply_mem_codomain hif (hm hg),
    fun g hg h hh ↦ ?_⟩
  rw [hl g hg, hl h hh]
  constructor
  · intro h'
    have heq : apply Y g = apply Y h := hii _ (hm hg) _ (hm hh) _
      (apply_mem_codomain hif (hm hg)) (pair_apply_mem_of_isFunc hif (hm hg))
      (h'.symm ▸ pair_apply_mem_of_isFunc hif (hm hh))
    exact (he g hg h hh).mp (heq.symm ▸ (he h hh h hh).mpr (hb.together _ _))
  intro h'
  have dir {a b} (ha : a ∈ C) (hb' : b ∈ C) (h : Together O C R a b) :
      apply Y a ⊆ apply Y b := by
    intro c hc'
    have hu := ((mem_powersetIn hc).mp (apply_mem_codomain hy ha)).2 hc'
    exact (he b hb' _ hu).mpr (hb.chain h.symm ((he a ha _ hu).mp hc'))
  rw [(dir hg hh h').antisymm (dir hh hg h'.symm)]

/-- The colour makes a choice using a tag in the label of the factor. -/
def Selects (L A s g k : ZFSet.{u}) :=
  ∃ m ∈ ZFSet.omega, ZFSet.pair (apply L g) m ∈ A ∧ ZFSet.pair m k ∈ s

/-- A colour prescribes all the positive choices and respects the prohibitions.
It may select any other number. -/
def Paint (O C R X L A s a b : ZFSet.{u}) :=
  ∀ g ∈ C, ∀ k ∈ ZFSet.omega,
    (Picks O C R a g k → Selects L A s g k) ∧
    (Selects L A s g k → Bans O C R X b g k → Picks O C R a g k)

theorem Paint.union {a b c d : ZFSet.{u}}
    (ha : Paint O C R X L A s a b) (hc : Paint O C R X L A s c d) :
    Paint O C R X L A s (a ∪ c) (b ∪ d) ∧
      Le O C R X (a ∪ c) (b ∪ d) a b ∧ Le O C R X (a ∪ c) (b ∪ d) c d := by
  refine ⟨?_, Le.join (fun g hg k hk h ↦ (ha g hg k hk).2 ((hc g hg k hk).1 h))
    (fun g hg k hk h ↦ (hc g hg k hk).2 ((ha g hg k hk).1 h))⟩
  intro g hg k hk
  exact ⟨fun h ↦ (picks_union.mp h).elim (ha g hg k hk).1 (hc g hg k hk).1, fun h b ↦
    picks_union.mpr ((bans_union.mp b).imp ((ha g hg k hk).2 h) ((hc g hg k hk).2 h))⟩

/-- A finite set of positive choices and promises has a colour. -/
theorem exists_paint {a b : ZFSet.{u}} (ha : Part C ZFSet.omega a) (hb : Part C O b)
    (hl : Labels O C R L) (ho : O = aleph1In V) (hd : Avoid.Codes V x i A) (X : ZFSet.{u}) :
    ∃ s ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega ZFSet.omega), Paint O C R X L A s a b := by
  subst O
  let F := pairFst '' {p | p ∈ a} ∪ pairFst '' {p | p ∈ b}
  have hF : F.Finite := (ha.2.image _).union (hb.2.image _)
  have hf {g k} (h : ZFSet.pair g k ∈ a) : g ∈ F :=
    .inl ⟨_, h, pairFst_pair _ _⟩
  have hf' {g k} (h : ZFSet.pair g k ∈ b) : g ∈ F :=
    .inr ⟨_, h, pairFst_pair _ _⟩
  have hsub : ∀ g ∈ F, g ∈ C := by
    rintro _ (⟨p, hp, rfl⟩ | ⟨p, hp, rfl⟩)
    · obtain ⟨g, hg, _, _, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hp)
      rwa [pairFst_pair]
    obtain ⟨g, hg, _, _, rfl⟩ := ZFSet.mem_prod.mp (hb.1 hp)
    rwa [pairFst_pair]
  have tags (g) (hg : g ∈ F) : ∃ n ∈ ZFSet.omega, ZFSet.pair (apply L g) n ∈ A ∧
      ∀ h ∈ F, ZFSet.pair (apply L h) n ∈ A → apply L h = apply L g := by
    have hi := hl.mem _ (hsub _ hg)
    obtain ⟨k, hk, -, hs, hn⟩ := avoid_finite (hd.often hi)
      (hF.sep fun h ↦ apply L h ≠ apply L g)
      (r := fun h k ↦ ZFSet.pair (apply L h) k ∈ A)
      (fun _ h ↦ hd.almost_disjoint hi (hl.mem _ (hsub _ h.1)) (Ne.symm h.2)) ∅ ZFSet.omega_zero
    exact ⟨_, hk, hs, fun h hh ha ↦ by_contra fun e ↦ hn h ⟨hh, e⟩ ha⟩
  choose! label hmem hin htag using tags
  let colour (z : ZFSet.{u}) := ZFSet.pair (label (pairFst z)) (pairSnd z)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨s, hs, he⟩ := exists_mem_finSubsetsIn (prod_mem hω hω) (ha.2.image colour) (by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨g, hg, k, hk, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hp)
    simp only [colour, pairFst_pair, pairSnd_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨hmem g (hf hp), hk⟩)
  refine ⟨_, hs, fun g hg k hk ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨h, hh, ht, hp⟩
    rw [Selects, (hl.eq g hg h hh).mpr ht]
    exact ⟨_, hmem h (hf hp), hin h (hf hp), (he _).mpr
      ⟨_, hp, by simp only [colour, pairFst_pair, pairSnd_pair]⟩⟩
  rintro ⟨m, _, hm, hm'⟩ ⟨h, hh, ht, j, _, hp, -⟩
  obtain ⟨p, hpa, hcol⟩ := (he _).mp hm'
  obtain ⟨v, hv, l, _, rfl⟩ := ZFSet.mem_prod.mp (ha.1 hpa)
  simp only [colour, pairFst_pair, pairSnd_pair] at hcol
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcol
  have hgh := (hl.eq g hg h hh).mpr ht
  rw [hgh] at hm
  exact ⟨v, hv, (hl.eq g hg v hv).mp (hgh.trans (htag _ (hf hpa) _ (hf' hp) hm)), hpa⟩

end TopologyByExample.Forcing.MixedTower.Orbit
