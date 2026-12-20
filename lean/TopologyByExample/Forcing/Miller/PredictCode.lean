/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Real
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Coding countably many slots at every finite sequence

Fix a surjection from ω onto the pairs of a finite sequence and a natural
number. A slot of s decodes to s and an arbitrary second coordinate. At
every such slot we read the same entry, indexed by the length of s.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPredict

variable {E z n s l t j : ZFSet.{u}}

/-- A surjection enumerating every pair of a finite sequence and a natural. -/
abbrev Coding (E : ZFSet.{u}) : Prop :=
  IsSurjection ZFSet.omega (ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega) E

theorem exists_coding (M : Set ZFSet.{u}) [TransitiveModel M] : ∃ E ∈ M, Coding E := by
  have hw : ZFSet.omega ∈ M := omega_mem
  have hf := finSeqs_mem_of_mem hw
  exact hasSurjectionIn_of_hasInjectionIn (prod_mem hf hw) hw
    (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, ZFSet.omega_zero⟩)
    (isCountableIn_prod hf hw isCountableIn_finSeqs_omega isCountableIn_omega)

/-- The number n decodes to s and l. -/
def Code (E n s l : ZFSet.{u}) : Prop :=
  ZFSet.pair n (ZFSet.pair s l) ∈ E

/-- A slot of s is any index decoding to s in the first coordinate. -/
def Slot (E n s : ZFSet.{u}) : Prop :=
  ∃ l ∈ ZFSet.omega, Code E n s l

theorem definable_code (he : E ∈ M) : Definable3 M (Code E) := by
  refine (DefinablePred.bex_const trans (ran_mem he)
    ((Delta0Pred.isPair trans nonempty 2 3 0).toDefinable.and
      (Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩

theorem definable_slot (he : E ∈ M) : Definable2 M (Slot E) :=
  DefinablePred.bex_const trans omega_mem
    ((definable_code he).reindex (fun | 0 => 1 | 1 => 2 | _ => 0))

theorem decode (hE : Coding E) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ finSeqs ZFSet.omega, ∃ l ∈ ZFSet.omega, Code E n s l := by
  obtain ⟨p, hp, -⟩ := hE.1.2 n hn
  obtain ⟨s, hs, l, hl, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hE.1.1 hp)).2
  exact ⟨s, hs, l, hl, hp⟩

theorem Code.unique (h : Code E n s l) (hE : Coding E) (h' : Code E n t j) :
    s = t ∧ l = j :=
  ZFSet.pair_inj.mp ((isFunction_of_isFunc hE.1).2 n _ _ h h')

/-- Repeat an arbitrary real at each slot according to the length of
the decoded sequence. This also works in an extension with the same coding. -/
theorem read_lengths (he : E ∈ M) (hE : Coding E) (hz : z ∈ omegaFunsIn M) :
    ∃ d ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, ∀ s, Slot E n s → apply d n = apply z (dom s) := by
  obtain ⟨hzm, hz'⟩ := mem_omegaFunsIn.mp hz
  have hw : ZFSet.omega ∈ M := omega_mem
  let Q (n i) := ∃ s ∈ finSeqs ZFSet.omega, Slot E n s ∧
    ∃ k ∈ ZFSet.omega, k = dom s ∧ ZFSet.pair k i ∈ z
  have hq : Definable2 M Q := DefinablePred.bex_const trans (finSeqs_mem_of_mem hw)
    (((definable_slot he).reindex (fun | 0 => 1 | _ => 0)).and
      (DefinablePred.bex_const trans hw ((Delta0Pred.isDom trans nonempty 1 0).toDefinable.and
        (Delta0Pred.pair_mem_const trans nonempty hzm 0 3).toDefinable)))
  have ht : ∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, Q n i := by
    intro n hn
    obtain ⟨s, hs, hslot⟩ := decode hE hn
    have hk := finSeqs_dom_mem_omega hs
    obtain ⟨i, hi, -⟩ := hz'.2 _ hk
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hz'.1 hi)).2, s, hs, hslot, _, hk, rfl, hi⟩
  obtain ⟨d, hd, hD, hsel⟩ := exists_selector_of_definable hw hw hq ht
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hd, hD⟩, fun n hn s hslot ↦ ?_⟩
  obtain ⟨l, -, hc⟩ := hslot
  obtain ⟨t, -, ⟨j, -, hc'⟩, _, -, rfl, hi⟩ := hsel n hn
  rw [(hc.unique hE hc').1, apply_eq_of_mem (isFunction_of_isFunc hz') hi]

end MillerPredict

end TopologyByExample.Forcing
