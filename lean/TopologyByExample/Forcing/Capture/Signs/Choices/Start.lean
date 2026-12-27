/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Finite
public import TopologyByExample.Forcing.Capture.Frame.Base.Ultrafilter
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Inspect
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Specify
public import TopologyByExample.Forcing.Model.Elements
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.Capture.Signs.Certificates.InitialRows

/-!
# Starting the guide construction

Every tail of the unrestricted alphabet is positive. The initial requests
make both the letters and their places tend to infinity. An ultrafilter of
positive sets must supply the requested answer at every column sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter CreatureQSet

variable {L x Y z U : ZFSet.{u}} {R : ZFSet.{u} → Prop}

omit [TransitiveModel V] in
/-- A letter eventually escapes any finite initial segment of the natural numbers. -/
theorem Letters.high (h : Letters V L) (hz : z ∈ ZFSet.omega) :
    ∀ᶠ j in atTop, ∀ A : Finset (Col j), z ∈ letter L j A := by
  have hf : {y | y ∈ insert z z}.Finite := (finite_of_mem_omega hz).insert z |>.subset
    fun _ hy ↦ ZFSet.mem_insert_iff.mp hy
  have he : ∀ᶠ j in atTop, ∀ y ∈ insert z z, ∀ A : Finset (Col j), letter L j A ≠ y := by
    refine hf.eventually_all.mpr fun y _ ↦ ?_
    by_cases hh : ∃ k, ∃ A : Finset (Col k), letter L k A = y
    · obtain ⟨k, B, rfl⟩ := hh
      exact (eventually_gt_atTop k).mono fun _ hj A he ↦ hj.ne' (h.inj_letter A he)
    exact .of_forall fun j A he ↦ hh ⟨j, A, he⟩
  filter_upwards [he] with j hj A
  rcases (isOrdinal_omega.mem hz).mem_trichotomous (isOrdinal_omega.mem (h.nat A)) with
    h | h | h
  · exact h
  · exact (hj _ (ZFSet.mem_insert _ _) A h.symm).elim
  · exact (hj _ (ZFSet.mem_insert_iff.mpr (.inr h)) A rfl).elim

/-- Both the place and the natural number coding the letter exceed the given cutoff. -/
def Later (L z l : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, ∃ A ∈ pool ZFSet.omega, ZFSet.pair (ZFSet.pair j A) l ∈ L ∧
    (z ∈ ZFSet.omega → z ∈ j ∧ z ∈ l)

theorem escapes (L : ZFSet.{u}) (h : Domain S) : Escapes S (Later L) :=
  fun z hz ↦ ⟨z, h.nat hz, fun _ _ ⟨_, _, _, _, _, he⟩ ↦ (he hz).2⟩

namespace Data

variable (h : Data V L x Y)

include h in
theorem positive_tail (hr : ∀ᶠ j in atTop, ∀ A : Finset (Col j), R (letter L j A)) :
    PositiveFor V L x Y R := by
  intro b hb
  apply h.impose_ready (mem_pool.mp hb)
  refine (eventually_ge_atTop 2).frequently.mono fun q hq ↦ ⟨q + 6, ?_⟩
  refine ((initial q hq).and hr).frequently.mono ?_
  rintro j ⟨⟨u, hu, hreg⟩, hh⟩
  exact ⟨⟨u, ∅⟩, ⟨hu, Nat.zero_le _, hreg⟩, fun i _ ↦ hh _, fun _ _ ↦ Finset.notMem_empty _⟩

include h in
theorem scheme (F : Frame V S X B) (hs : Stored V S B) :
    Scheme S B (PositiveFor V L x Y) (Later L) where
  test := by
    have ht := F.alg
    have hp := pool_test hs ht omega_mem isCountableIn_omega ht.nat
    have hL := h.letters.test F hs
    have hω := F.naturals
    unfold Later
    trace_def ht
  joint t ht := by
    have he (z : ZFSet.{u}) :
        ∀ᶠ j in atTop, ∀ A : Finset (Col j), Later L z (letter L j A) := by
      have hi : ∀ᶠ j in atTop, ∀ A : Finset (Col j), z ∈ ZFSet.omega →
          z ∈ zfNat j ∧ z ∈ letter L j A := by
        by_cases hz : z ∈ ZFSet.omega
        · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
          exact ((h.letters.high hz).and (eventually_gt_atTop n)).mono fun j hj A _ ↦
            ⟨zfNat_mem_iff.mpr hj.2, hj.1 A⟩
        exact .of_forall fun _ _ h ↦ (hz h).elim
      exact hi.mono fun j hj A ↦
        ⟨_, zfNat_mem_omega j, _, pack_pool A, h.letters.pair A, hj A⟩
    have hh : ∀ᶠ j in atTop, ∀ z ∈ t, ∀ A : Finset (Col j), Later L z (letter L j A) :=
      ht.1.eventually_all.mpr fun z _ ↦ he z
    exact h.positive_tail (hh.mono fun _ hh A z hz ↦ hh z hz A)

include h in
theorem guide_right {α : ZFSet.{u}} (hα : α ∈ aleph1In V)
    (hu : Guide V S B (PositiveFor V L x Y) (Later L) U) : Large U (Right L x Y α) := by
  let A := ZFSet.sep (Right L x Y α) ZFSet.omega
  have hω := omega_mem (M := V)
  have hA : A ∈ V := by
    have hL := h.letters.mem
    have hx := h.family.mem
    have hY := h.target
    have ha := trans aleph1In_mem hα
    have hp := pool_mem hω
    exact sep_mem_of_definable (by unfold Right; zfdef) hω
  rcases hu.ultra.ultra A ((mem_powersetIn hω).mpr ⟨hA, ZFSet.sep_subset⟩) with ha | ha
  · exact ⟨A, ha, fun _ hh ↦ (ZFSet.mem_sep.mp hh).2⟩
  have he := hu.positive _ ha _ (mem_pool.mpr (Small.empty.insert hα))
  obtain ⟨l, hl, hh, hm⟩ := he.witness h.letters
  exact ((ZFSet.mem_sdiff.mp hh).2 (ZFSet.mem_sep.mpr ⟨hl, hm _ (ZFSet.mem_insert _ _)⟩)).elim

end Data

end TopologyByExample.Forcing.CaptureSmall
