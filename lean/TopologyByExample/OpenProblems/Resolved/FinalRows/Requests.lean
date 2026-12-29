/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Recursion

/-!
# Dense requirements for adjoining one row

A requirement consists of an old assignment, a list for the new row and
a time bound. Whenever the old assignment has unboundedly many hits,
the new row must pass its test at one of them beyond the bound. Every
finite pattern can be extended to do this, by accessibility of the list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B a n d L r q t : ZFSet.{u}} {hy : Y ∈ V}

/-- The tasks for a new row, allowing every finite set of old row and list pairs. -/
def requests (V : Set ZFSet.{u}) [TransitiveModel V] (F B : ZFSet.{u}) :=
  ZFSet.prod (finSubsetsIn V (ZFSet.prod (dom (dom F)) (ZFSet.sUnion (ran B))))
    (ZFSet.prod (ZFSet.sUnion (ran B)) ZFSet.omega)

/-- The old assignment has arbitrarily late hits. -/
def Often (F a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ Hit F a n

/-- A partial specification of the new row already settles the requirement. -/
def Settles (F d q : ZFSet.{u}) : Prop :=
  Often F (fst d) → ∃ n ∈ ZFSet.omega, snd (snd d) ∈ n ∧ Hit F (fst d) n ∧
    ∃ v ∈ fst (snd d), fst v = n ∧ snd v ⊆ q

theorem Settles.mono (h : Settles F d q) (hs : q ⊆ t) : Settles F d t := by
  intro ha
  obtain ⟨i, hi, hik, hh, v, hv, he, hvq⟩ := h ha
  exact ⟨i, hi, hik, hh, v, hv, he, fun _ hx ↦ hs (hvq hx)⟩

theorem definable_settles (hm : F ∈ V) : Definable2 V (Settles F) := by
  have hw := omega_mem (M := V)
  unfold Settles Often Hit Contains
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

theorem Good.requests_countable (h : Good V Y F B) (hy : Y ∈ V) :
    requests V F B ∈ V ∧ IsCountableIn V (requests V F B) := by
  obtain ⟨hr, -, hrc⟩ := (mem_cntSubsetsIn aleph1In_mem).mp h.rows
  obtain ⟨hl, -, hlc⟩ := (mem_cntSubsetsIn (lists_mem (patterns_mem hy))).mp (h.family hy)
  have ht := finSubsetsIn_mem (prod_mem hr hl)
  have hw := prod_mem hl omega_mem
  exact ⟨prod_mem ht hw, isCountableIn_prod ht hw
    (isCountableIn_finSubsetsIn (prod_mem hr hl) (isCountableIn_prod hr hl hrc hlc))
    (isCountableIn_prod hl omega_mem hlc isCountableIn_omega)⟩

theorem Good.settle (h : Good V Y F B) (hy : Y ∈ V)
    (hd : d ∈ requests V F B) (hq : q ∈ patterns V Y) :
    ∃ t ∈ patterns V Y, q ⊆ t ∧ Settles F d t := by
  obtain ⟨a, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hd
  obtain ⟨L, hl, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
  simp only [Settles, fst_pair, snd_pair]
  by_cases ho : Often F a
  · have hL := ((mem_cntSubsetsIn (lists_mem (patterns_mem hy))).mp (h.family hy)).2.1 hl
    obtain ⟨j, hj, hqj⟩ := ((mem_lists (patterns_mem hy)).mp hL).2.2.2 q hq
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, hn, hmn, hh⟩ := ho _ (zfNat_mem_omega (max i l))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hi, hl⟩ := max_lt_iff.mp (zfNat_mem_iff.mp hmn)
    obtain ⟨v, hv, he, t, ht, hqt, hvt⟩ := hqj _ (zfNat_mem_omega m) (zfNat_mem_iff.mpr hi)
    exact ⟨t, ht, hqt, fun _ ↦ ⟨_, zfNat_mem_omega m, zfNat_mem_iff.mpr hl, hh, v, hv, he, hvt⟩⟩
  exact ⟨q, hq, subset_rfl, fun hh ↦ (ho hh).elim⟩

/-- The countable partial row obtained by meeting all requirements. -/
theorem Good.solve (h : Good V Y F B) (hy : Y ∈ V) (hq : q ∈ patterns V Y) :
    ∃ t ∈ V, t ⊆ ZFSet.prod Y (zfNat 2) ∧ IsFunction t ∧ IsCountableIn V t ∧
      q ⊆ t ∧ ∀ d ∈ requests V F B, Settles F d t := by
  let C := ForcingPoset.ofExtension (patterns_mem hy)
    (empty_mem_finPartialFunsIn hy two_mem)
  have he {x y : ZFSet.{u}} : C.Le x y ↔
      x ∈ patterns V Y ∧ y ∈ patterns V Y ∧ y ⊆ x := ForcingPoset.ofExtension_le
  obtain ⟨hd, hc⟩ := h.requests_countable hy
  obtain ⟨f, hm, hf, h0, hlo, ht⟩ := meet C hq hd hc (definable_settles h.fm)
    fun _ hD _ hx ↦ by
      obtain ⟨y, hy', hxy, he'⟩ := h.settle hy hD hx
      exact ⟨y, he.mpr ⟨hy', hx, hxy⟩, he'⟩
  have hp (p) (hpr : p ∈ ran f) : p ∈ patterns V Y := ran_subset_of_isFunc hf hpr
  have hu (p) (hpr : p ∈ ran f) : p ⊆ ZFSet.sUnion (ran f) :=
    fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨p, hpr, hx⟩
  refine ⟨_, sUnion_mem (ran_mem hm), ?_, isFunction_sUnion
    (fun _ hhr ↦ ((mem_patterns hy).mp (hp _ hhr)).2.2.1) ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hm)
      (hasInjectionIn_ran_of_func omega_mem hm hf) (fun _ hr ↦ pattern_countable hy (hp _ hr)),
    hu _ ((ran_omega hf).mpr ⟨0, h0⟩), fun d hd ↦ ?_⟩
  · intro z hz
    obtain ⟨p, hr, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_patterns hy).mp (hp _ hr)).2.1 hzp
  · intro p hr p' hr'
    obtain ⟨i, rfl⟩ := (ran_omega hf).mp hr
    obtain ⟨j, rfl⟩ := (ran_omega hf).mp hr'
    exact (le_total i j).imp (fun h ↦ (he.mp (hlo i j h)).2.2)
      (fun h ↦ (he.mp (hlo j i h)).2.2)
  obtain ⟨p, hr, hh⟩ := ht d hd
  exact hh.mono (hu p hr)

end TopologyByExample.Forcing.FinalRows
