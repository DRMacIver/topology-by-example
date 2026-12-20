/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PredictCode

/-!
# Enumerating finite families on the slots of a node

For each finite sequence choose an enumeration of its nonempty finite family.
Interlace these enumerations according to the coding of pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPredict

variable {B E : ZFSet.{u}}

/-- Each node has an internal enumeration of its row, chosen uniformly. -/
theorem enumerate_rows (hb : B ∈ M) (hB : ZFSet.IsFunc (finSeqs ZFSet.omega)
    (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s)) :
    ∃ F ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega)
      (funsIn M ZFSet.omega (powersetIn M ZFSet.omega)) F ∧
      ∀ s ∈ finSeqs ZFSet.omega, IsSurjection ZFSet.omega (apply B s) (apply F s) := by
  have hw : ZFSet.omega ∈ M := omega_mem
  have hx := powersetIn_mem hw
  let S (s g) := ∃ Y ∈ powersetIn M (powersetIn M ZFSet.omega),
    ZFSet.pair s Y ∈ B ∧ IsSurjection ZFSet.omega Y g
  have hs : Definable2 M S := DefinablePred.bex_const trans (powersetIn_mem hx)
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      ((Delta0Pred.isSurjection trans nonempty 0 1 3).spec hw).toDefinable)
  have hex : ∀ s ∈ finSeqs ZFSet.omega,
      ∃ g ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega), S s g := by
    intro s hsf
    have hy := apply_mem_codomain hB hsf
    obtain ⟨hym, hys⟩ := (mem_powersetIn hx).mp hy
    obtain ⟨hne, hsmall⟩ := hfin s hsf
    obtain ⟨y, hyy⟩ := (ZFSet.eq_empty_or_nonempty (apply B s)).resolve_left hne
    obtain ⟨g, hg, hsur⟩ := hasSurjectionIn_of_hasInjectionIn hym hw hyy
      (isCountableIn_of_isFiniteIn hym hsmall)
    refine ⟨g, (mem_funsIn hw hx).mpr ⟨hg, ?_, hsur.1.2⟩, _, hy,
      pair_apply_mem (isFunction_of_isFunc hB) ((dom_eq_of_isFunc hB).symm ▸ hsf), hsur⟩
    intro p hp
    obtain ⟨i, hi, x, hxx, rfl⟩ := ZFSet.mem_prod.mp (hsur.1.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hys hxx⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable (finSeqs_mem_of_mem hw)
    (funsIn_mem hw hx) hs hex
  refine ⟨F, hf, hF, fun s hsf ↦ ?_⟩
  obtain ⟨Y, -, hp, hsur⟩ := hsel _ hsf
  rwa [apply_eq_of_mem (isFunction_of_isFunc hB) hp]

/-- One function a lists every member of each row on the slots of
that row. -/
theorem interlace (he : E ∈ M) (hE : Coding E) (hb : B ∈ M)
    (hB : ZFSet.IsFunc (finSeqs ZFSet.omega) (powersetIn M (powersetIn M ZFSet.omega)) B)
    (hfin : ∀ s ∈ finSeqs ZFSet.omega, apply B s ≠ ∅ ∧ IsFiniteIn M (apply B s)) :
    ∃ a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega),
      ∀ s ∈ finSeqs ZFSet.omega, ∀ y ∈ apply B s, ∃ n ∈ ZFSet.omega,
        Slot E n s ∧ ZFSet.pair n y ∈ a := by
  obtain ⟨F, hf, hF, hsur⟩ := enumerate_rows hb hB hfin
  have hw : ZFSet.omega ∈ M := omega_mem
  have hx := powersetIn_mem hw
  let Q (n y) := ∃ s ∈ finSeqs ZFSet.omega, ∃ l ∈ ZFSet.omega, Code E n s l ∧
    ∃ g ∈ ran F, ZFSet.pair s g ∈ F ∧ ZFSet.pair l y ∈ g
  have hq : Definable2 M Q := DefinablePred.bex_const trans (finSeqs_mem_of_mem hw)
    (DefinablePred.bex_const trans hw
      (((definable_code he).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
        (DefinablePred.bex_const trans (ran_mem hf)
          ((Delta0Pred.pair_mem_const trans nonempty hf 2 0).toDefinable.and
            (Delta0Pred.pair_mem trans nonempty 1 4 0).toDefinable))))
  have hex : ∀ n ∈ ZFSet.omega, ∃ y ∈ powersetIn M ZFSet.omega, Q n y := by
    intro n hn
    obtain ⟨s, hs, l, hl, hc⟩ := decode hE hn
    obtain ⟨-, hg⟩ := (mem_funsIn hw hx).mp (apply_mem_codomain hF hs)
    obtain ⟨y, hy, -⟩ := hg.2 _ hl
    have hp := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hs)
    exact ⟨y, (ZFSet.pair_mem_prod.mp (hg.1 hy)).2, s, hs, l, hl, hc,
      _, mem_ran.mpr ⟨s, hp⟩, hp, hy⟩
  obtain ⟨a, ha, hA, hsel⟩ := exists_selector_of_definable hw hx hq hex
  refine ⟨a, (mem_funsIn hw hx).mpr ⟨ha, hA⟩, fun s hs y hy ↦ ?_⟩
  obtain ⟨l, hl, hly⟩ := (hsur s hs).2 y hy
  obtain ⟨n, hn, hc⟩ := hE.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hl⟩)
  have hc' : Code E n s l := hc
  refine ⟨n, hn, ⟨l, hl, hc'⟩, ?_⟩
  obtain ⟨t, -, j, -, hc'', g, -, hp, hg⟩ := hsel n hn
  obtain ⟨rfl, rfl⟩ := hc'.unique hE hc''
  rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hg
  have hval := (isFunction_of_isFunc (hsur _ hs).1).2 _ _ _ hly hg
  rw [hval]
  exact pair_apply_mem (isFunction_of_isFunc hA) ((dom_eq_of_isFunc hA).symm ▸ hn)

end MillerPredict

end TopologyByExample.Forcing
