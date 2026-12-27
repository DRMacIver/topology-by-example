/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Rare
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Syntax
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Combinatorics.DeltaSystem

/-!
# Δ-systems of deviations of finite conditions from the branch

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable {K : Set Z} [TransitiveModel K] {A Y : Z}

private theorem pull_delta (ha : A ∈ K) (hu : ¬ IsCountableIn K A)
    (hy : Y ∈ K) {d : Z → Z} (hd : ∀ p ∈ A, d p ∈ K ∧ d p ⊆ Y ∧ IsFiniteIn K (d p))
    {R : Z → Z → Prop} (hr : Definable2 K R) (he : ∀ p ∈ A, ∀ z, R p z ↔ d p = z) :
    ∃ C ∈ K, C ⊆ A ∧ ¬ IsCountableIn K C ∧
      ∃ v ∈ K, ∀ p ∈ C, ∀ q ∈ C, p ≠ q → d p ∩ d q = v := by
  let B := ZFSet.sep (fun z ↦ ∃ p ∈ A, R p z) (powersetIn K Y)
  have hb : B ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans ha hr).of_iff
    fun _ _ ↦ Iff.rfl) (powersetIn_mem hy)
  have hi (p) (hp : p ∈ A) : d p ∈ B := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hy).mpr ⟨(hd p hp).1, (hd p hp).2.1⟩, p, hp, (he p hp _).mpr rfl⟩
  have hh (D) (hd : D ∈ K) : ZFSet.sep (fun p ↦ ∃ z ∈ D, R p z) A ∈ K :=
    sep_mem_of_definable ((DefinablePred.bex_const trans hd
      (hr.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) ha
  by_cases hc : IsCountableIn K B
  · obtain ⟨v, hv, hv'⟩ := exists_uncountable_class ha hb hc hu hr
      fun p hp ↦ ⟨_, hi p hp, (he p hp _).mpr rfl⟩
    have hvK := trans hb hv
    have hD : ZFSet.sep (fun p ↦ R p v) A ∈ K := sep_mem_of_definable
      (((hr.reindex (fun | 0 => 1 | _ => 0)).spec hvK).of_iff
      fun _ _ ↦ Iff.rfl) ha
    refine ⟨_, hD, ZFSet.sep_subset, hv', v, hvK, fun p hp q hq _ ↦ ?_⟩
    obtain ⟨hp, ep⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hq, eq⟩ := ZFSet.mem_sep.mp hq
    rw [(he p hp _).mp ep, (he q hq _).mp eq]
    ext
    simp
  obtain ⟨D, hD, hDB, hDu, v, hv, hdelta⟩ := delta_system_lemma hb hc (fun z hz ↦ by
    obtain ⟨-, p, hp, hpz⟩ := ZFSet.mem_sep.mp hz
    exact (he p hp z).mp hpz ▸ (hd p hp).2.2)
  let C := ZFSet.sep (fun p ↦ ∃ z ∈ D, R p z) A
  have hC : C ∈ K := hh D hD
  have hmem (p) (hp : p ∈ C) : d p ∈ D := by
    obtain ⟨hp, z, hz, hpz⟩ := ZFSet.mem_sep.mp hp
    exact ((he p hp z).mp hpz).symm ▸ hz
  -- Choose one representative of each distinct value.
  obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hD hC (R := fun z p ↦ R p z)
    ((hr.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl) (fun z hz ↦ by
      obtain ⟨-, p, hp, hpz⟩ := ZFSet.mem_sep.mp (hDB hz)
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, z, hz, hpz⟩, hpz⟩)
  have hgc : ran g ⊆ C := by
    intro p hp
    obtain ⟨z, hz⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hz)).2
  have hr' (p) (hp : p ∈ ran g) : ZFSet.pair (d p) p ∈ g := by
    obtain ⟨z, hz⟩ := mem_ran.mp hp
    exact ((he _ (ZFSet.sep_subset (hgc (mem_ran.mpr ⟨_, hz⟩))) _).mp
      (hgs z p hz)).symm ▸ hz
  refine ⟨_, ran_mem hg, fun _ h ↦ ZFSet.sep_subset (hgc h), ?_, v, hv,
    fun p hp q hq hne ↦ hdelta _ (hmem p (hgc hp)) _ (hmem q (hgc hq)) (fun h ↦
      hne ((isFunction_of_isFunc hgf).2 _ _ _ (hr' p hp) (h.symm ▸ hr' q hq)))⟩
  intro h
  apply hDu
  refine SouslinPair.countable_of_relation hD (ran_mem hg) h
    (R := fun z p ↦ ZFSet.pair z p ∈ g)
    ((Delta0Pred.pair_mem_const trans nonempty hg 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    (fun z hz ↦ ?_) (fun z _ z' _ p hp h h' ↦ ?_)
  · obtain ⟨p, hp, -⟩ := hgf.2 _ hz
    exact ⟨p, mem_ran.mpr ⟨z, hp⟩, hp⟩
  exact ((he p (ZFSet.sep_subset (hgc hp)) _).mp (hgs _ _ h)).symm.trans
    ((he p (ZFSet.sep_subset (hgc hp)) _).mp (hgs _ _ h'))

/-- A bit of some node of a condition which differs from the generic graph. -/
def Deviation (B p z : Z) : Prop :=
  z ∉ B ∧ ∃ t ∈ p, ∃ x n, t = ZFSet.pair x n ∧
    ∃ s a, x = ZFSet.pair s a ∧ z ∈ s

/-- The deviations in an uncountable family can be arranged in a Δ-system. -/
theorem delta_deviations {B : Z} (ha : A ∈ K) (hu : ¬ IsCountableIn K A)
    (hb : B ∈ K) (hy : Y ∈ K)
    (hs : ∀ p ∈ A, ∀ z, Deviation B p z → z ∈ Y)
    (hf : ∀ p ∈ A, {z | Deviation B p z}.Finite) :
    ∃ C ∈ K, C ⊆ A ∧ ¬ IsCountableIn K C ∧ ∃ v ∈ K,
      ∀ p ∈ C, ∀ q ∈ C, p ≠ q → (∀ z, Deviation B p z → Deviation B q z → z ∈ v) ∧
        ∀ y ∈ v, Deviation B p y := by
  let R (p z : Z) := Deviation B p z
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦ Deviation (ρ 2) (ρ 0) (ρ 1)) :=
    (mem 1 2).not.and (bex 0 (bex_pair 0 (bex_pair 1 (mem 6 1))))
  have hr : Definable2 K R := (hd.toDefinable2 [B] (by simp [hb])).of_iff fun _ _ ↦ Iff.rfl
  let d p := ZFSet.sep (R p) Y
  have hm (p) (hp : p ∈ A) : d p ∈ K := sep_mem_of_definable
    ((hr.spec (trans ha hp)).of_iff fun _ _ ↦ Iff.rfl) hy
  let E (p t : Z) := (∀ z ∈ t, z ∈ Y ∧ R p z) ∧ ∀ z ∈ Y, R p z → z ∈ t
  have he : Definable2 K E := by
    have h := hr.reindex (fun | 0 => 1 | _ => 0)
    exact ((DefinablePred.ball trans 1 ((DefinablePred.mem_const hy 0).and h)).and
      (DefinablePred.ball_const trans hy (h.imp (DefinablePred.mem nonempty 0 2)))).of_iff
        fun _ _ ↦ Iff.rfl
  have heq (p) (_ : p ∈ A) (t) : E p t ↔ d p = t := by
    constructor
    · exact fun h ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).elim (h.2 z),
        fun hz ↦ ZFSet.mem_sep.mpr (h.1 _ hz)⟩
    rintro rfl
    exact ⟨fun z hz ↦ ZFSet.mem_sep.mp hz, fun z hz h ↦ ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
  obtain ⟨C, hc, hca, hu', v, hv, hΔ⟩ := pull_delta ha hu hy (fun p hp ↦
    ⟨hm p hp, ZFSet.sep_subset, isFiniteIn_of_finite (hm p hp)
      ((hf p hp).subset fun _ h ↦ (ZFSet.mem_sep.mp h).2)⟩) he heq
  refine ⟨C, hc, hca, hu', v, hv, fun p hp q hq hne ↦ ?_⟩
  rw [← hΔ p hp q hq hne]
  exact ⟨fun z h h' ↦ ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sep.mpr ⟨hs p (hca hp) z h, h⟩, ZFSet.mem_sep.mpr ⟨hs q (hca hq) z h', h'⟩⟩,
    fun _ h ↦ (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp h).1).2⟩

end TopologyByExample.Forcing.Incidence
