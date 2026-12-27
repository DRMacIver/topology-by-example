/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer008
public import TopologyByExample.Forcing.Layer009
import TopologyByExample.Forcing.Internal.Selector

/-!
# Finite families and thresholds read from relations

Finite families of sets and functions with natural numbers as values can be read from arbitrary
relations of the model, so a single choice in the model gives a family and a threshold function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U V B l m : ZFSet.{u}}

/-! ### Reading finite families and thresholds from arbitrary relations -/

/-- The first l sections of U on the natural numbers are represented in B. -/
def Rows (U l B : ZFSet.{u}) : Prop :=
  ∀ a ∈ l, ∃ y ∈ B, ∀ j ∈ ZFSet.omega, (ZFSet.pair a j ∈ U ↔ j ∈ y)

/-- One threshold from each nonempty section of V. There is no constraint
on the value of the function at an empty section. -/
def Thresholds (V m : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega, ZFSet.pair k b ∈ m →
    ZFSet.pair k b ∈ V ∨ ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∉ V

/-- Collect rows by induction, allowing repeated rows. -/
theorem exists_rows (hu : U ∈ N) (hl : l ∈ ZFSet.omega) :
    ∃ B ∈ powersetIn N (powersetIn N ZFSet.omega), IsFiniteIn N B ∧ Rows U l B := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := powersetIn_mem hw
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  clear hl
  induction n with
  | zero =>
    exact ⟨∅, (mem_powersetIn hp).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
      isFiniteIn_empty, fun a h ↦ (ZFSet.notMem_empty a h).elim⟩
  | succ n ih =>
    obtain ⟨B, hB, hf, hr⟩ := ih
    obtain ⟨hb, hs⟩ := (mem_powersetIn hp).mp hB
    let y := ZFSet.sep (fun j ↦ ZFSet.pair (zfNat n) j ∈ U) ZFSet.omega
    have hd : Definable1 N (fun j ↦ ZFSet.pair (zfNat n) j ∈ U) :=
      ((Delta0Pred.pair_mem_const trans nonempty hu 0 1).spec
        (trans hw (zfNat_mem_omega n))).toDefinable
    have hy : y ∈ N := sep_mem_of_definable hd hw
    have hyp := (mem_powersetIn hw).mpr ⟨hy, ZFSet.sep_subset⟩
    refine ⟨insert y B, (mem_powersetIn hp).mpr ⟨insert_mem hy hb, ?_⟩,
      isFiniteIn_insert hy hb hf, fun a ha ↦ ?_⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | h
      · exact hyp
      exact hs h
    rcases ZFSet.mem_insert_iff.mp ha with rfl | h
    · exact ⟨y, ZFSet.mem_insert _ _, fun j hj ↦
        ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hj, h⟩, fun h ↦ (ZFSet.mem_sep.mp h).2⟩⟩
    obtain ⟨x, hx, he⟩ := hr _ h
    exact ⟨x, ZFSet.mem_insert_of_mem _ hx, he⟩

/-- A threshold function can be selected inside the model. -/
theorem exists_thresholds (hv : V ∈ N) : ∃ m ∈ omegaFunsIn N, Thresholds V m := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  let P (k b) := ZFSet.pair k b ∈ V ∨ ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∉ V
  have hp : Definable2 N P :=
    ((Delta0Pred.pair_mem_const trans nonempty hv 0 1).or (Delta0Pred.ball_const trans hw
      (Delta0Pred.pair_mem_const trans nonempty hv 1 0).not)).toDefinable
  have hex : ∀ k ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, P k b := by
    intro k _
    by_cases h : ∃ b ∈ ZFSet.omega, ZFSet.pair k b ∈ V
    · obtain ⟨b, hb, he⟩ := h
      exact ⟨b, hb, .inl he⟩
    exact ⟨_, ZFSet.omega_zero, .inr fun b hb he ↦ h ⟨b, hb, he⟩⟩
  obtain ⟨m, hm, hf, hh⟩ := exists_selector_of_definable hw hw hp hex
  refine ⟨m, mem_omegaFunsIn.mpr ⟨hm, hf⟩, fun k hk b _ h ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact hh k hk

/-! ### Internal choice of families and threshold functions -/

section

theorem definable_rows : Definable3 N Rows := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact (Delta0Pred.ball trans 1 (Delta0Pred.bex trans 3 (Delta0Pred.ball_const trans hw
    ((Delta0Pred.pair_mem trans nonempty 2 0 3).iff (Delta0Pred.mem nonempty 0 1))))).toDefinable

theorem definable_thresholds : Definable2 N Thresholds := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  exact (Delta0Pred.ball_const trans hw (Delta0Pred.ball_const trans hw
    ((Delta0Pred.pair_mem trans nonempty 1 0 3).imp
      ((Delta0Pred.pair_mem trans nonempty 1 0 2).or (Delta0Pred.ball_const trans hw
        (Delta0Pred.pair_mem trans nonempty 2 0 3).not))))).toDefinable

variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A pair of outputs can be read from a suitable code for the parameter s. -/
def Reads (N : Set ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (s B m : ZFSet.{u}) : Prop :=
  IsFiniteIn N B ∧ ∃ U ∈ N, ∃ V ∈ N, ∃ l ∈ ZFSet.omega,
    l ≠ ∅ ∧ R s U V l ∧ Rows U l B ∧ Thresholds V m

theorem definable_reads (hr : DefinablePred N (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3))) :
    Definable3 N (Reads N R) := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hne : Definable1 N (fun x ↦ x ≠ ∅) :=
    ((Delta0Pred.eq nonempty 1 0).spec (empty_mem N)).not.toDefinable
  have hf := (definable1_isFiniteIn (M := N)).reindex (fun _ ↦ 1)
  have hR := hr.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)
  have hb := (definable_rows (N := N)).reindex (fun | 0 => 2 | 1 => 0 | _ => 4)
  have hm := (definable_thresholds (N := N)).reindex (fun | 0 => 1 | _ => 5)
  exact hf.and (DefinablePred.ex (DefinablePred.ex (DefinablePred.bex_const trans hw
    (hne.and (hR.and (hb.and hm))))))

/-- Choose the two outputs in succession, constraining the second selection
to use the already chosen first value. -/
theorem select_two {X Y Z : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ N) (hy : Y ∈ N) (hz : Z ∈ N) (hp : Definable3 N P)
    (he : ∀ x ∈ X, ∃ y ∈ Y, ∃ z ∈ Z, P x y z) :
    ∃ f ∈ N, ZFSet.IsFunc X Y f ∧ ∃ g ∈ N, ZFSet.IsFunc X Z g ∧
      ∀ x ∈ X, P x (apply f x) (apply g x) := by
  have h : Definable2 N (fun x y ↦ ∃ z ∈ Z, P x y z) :=
    DefinablePred.bex_const trans hz (hp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))
  obtain ⟨f, hf, hF, hall⟩ := exists_selector_of_definable hx hy h he
  let Q (x z) := ∃ y ∈ Y, ZFSet.pair x y ∈ f ∧ P x y z
  have hQ : Definable2 N Q := DefinablePred.bex_const trans hy
    ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).toDefinable.and
      (hp.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)))
  have hex : ∀ x ∈ X, ∃ z ∈ Z, Q x z := by
    intro x h
    obtain ⟨z, hz, he⟩ := hall x h
    exact ⟨z, hz, _, apply_mem_codomain hF h, pair_apply_mem (isFunction_of_isFunc hF)
      ((dom_eq_of_isFunc hF).symm ▸ h), he⟩
  obtain ⟨g, hg, hG, hh⟩ := exists_selector_of_definable hx hz hQ hex
  refine ⟨f, hf, hF, g, hg, hG, fun x h ↦ ?_⟩
  obtain ⟨y, -, hxy, he⟩ := hh x h
  rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hxy]

end

end TopologyByExample.Forcing.MillerApprox
