/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Cylinders
public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.Capture.Frame.Base.SelectLists
public import TopologyByExample.Forcing.Capture.Steps.Fan.Basic

/-!
# An ultrafilter for predicting the nested family

Include every lower bound on letters and every vertex request for a block
of guesses. In each finite intersection one sufficiently long block can
meet all requests. The same ultrafilter can be used at every stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}
variable {C f : ZFSet.{u}}

/-- The first entry of a configuration names a vertex, the second a lower bound. -/
def Ask (X C e f z l : ZFSet.{u}) : Prop :=
  ((unpack z).2 ∈ ZFSet.omega → (unpack z).2 ∈ l) ∧
    ((unpack z).1 ∈ X → (unpack z).2 ∈ ZFSet.omega → Hit C e f (unpack z).1 (unpack z).2 l)

/-- Requiring lower bounds on letters gives a free filter. -/
theorem ask_escapes (h : Domain S) : Escapes S (Ask X C e f) := by
  intro n hn
  refine ⟨_, h.pair h.empty (h.nat hn), fun _ _ hh ↦ ?_⟩
  simpa only [unpack_pair] using hh.1 (by simpa only [unpack_pair] using hn)

private theorem upper (K : Set ZFSet.{u}) (hk : K.Finite) :
    ∃ m ∈ ZFSet.omega, ∀ z ∈ K, (unpack z).2 ∈ ZFSet.omega → (unpack z).2 ⊆ m := by
  induction K, hk using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, by simp⟩
  | @insert z K _ _ ih =>
    obtain ⟨m, hm, hh⟩ := ih
    by_cases hz : (unpack z).2 ∈ ZFSet.omega
    · refine ⟨_, Hechler.omega_union hz hm, ?_⟩
      rintro _ (rfl | ha) hr _ hy
      · exact ZFSet.mem_union.mpr (.inl hy)
      · exact ZFSet.mem_union.mpr (.inr (hh _ ha hr hy))
    · refine ⟨m, hm, ?_⟩
      rintro _ (rfl | ha) hr
      · exact (hz hr).elim
      · exact hh _ ha hr

/-- The family of requests has positive finite intersections. -/
theorem ask_scheme (F : Frame V S X B) (hs : Stored V S B) (hc : Recoding V X C)
    (he : e ∈ V) (hi : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e)
    (hf : f ∈ omegaFunsIn V) : Scheme S B inhabited (Ask X C e f) := by
  obtain ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
  have h := F.alg
  have hω := F.naturals
  constructor
  · unfold Ask
    refine Read.and h ?_ ((hit_test F hs hc he hf).app (.left (.var 0)) (.right (.var 0)) (.var 1))
    trace_def h
  intro t ht
  obtain ⟨m, hm, hh⟩ := upper _ ht.1
  let K := (fun z ↦ apply C (unpack z).1) '' {z | z ∈ t ∧ (unpack z).1 ∈ X}
  have hK : K.Finite := (ht.1.subset (show {z | z ∈ t ∧ (unpack z).1 ∈ X} ⊆
    {z | z ∈ t} from fun _ h ↦ h.1)).image _
  have hfunc : ∀ x ∈ K, ZFSet.IsFunc ZFSet.omega ZFSet.omega x := by
    rintro _ ⟨z, ⟨-, hz⟩, rfl⟩
    exact (mem_omegaFunsIn.mp (apply_mem_codomain hc.func hz)).2
  obtain ⟨l, hl, hml, hr⟩ := common_request hK hfunc hi hff hm m hm
  refine ⟨l, hl, fun z hz ↦ ⟨?_, ?_⟩⟩
  · intro hk
    obtain ⟨n, hn⟩ := mem_omega_iff.mp hm
    obtain ⟨p, hp⟩ := mem_omega_iff.mp hl
    obtain ⟨q, hq⟩ := mem_omega_iff.mp hk
    have hkm := hh z hz hk
    rw [hn, hp, zfNat_mem_iff] at hml
    rw [hq, hn, zfNat_subset_iff] at hkm
    rw [hq, hp, zfNat_mem_iff]
    exact hkm.trans_lt hml
  · intro hx hk
    obtain ⟨-, w, hw, he, hle, hh'⟩ := mem_request.mp (hr _ ⟨z, ⟨hz, hx⟩, rfl⟩)
    exact mem_request.mpr ⟨hl, w, hw, he, (hh z hz hk).trans hle, hh'⟩

/-- The prescribed large sets for all members of the nested family. -/
def Predicting (U e f Y : ZFSet.{u}) : Prop :=
  ∀ y ∈ Y, ∀ k ∈ ZFSet.omega, request e f y k ∈ U

/-- The initial requests imply all the prediction requirements. -/
theorem Guide.predicting (h : Guide V S B P (Ask X C e f) U) (F : Frame V S X B)
    (hc : Recoding V X C) (he : e ∈ V) (hf : f ∈ omegaFunsIn V) :
    Predicting U e f (ran C) := by
  intro y hy k hk
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  have hx' := (ZFSet.pair_mem_prod.mp (hc.func.1 hx)).1
  have hyV := (mem_omegaFunsIn.mp (hc.candidate.reals hy)).1
  obtain ⟨A, ha, hh⟩ := h.initial _ (F.alg.pair (F.vertex hx') (F.alg.nat hk))
  refine CaptureFan.upward h.ultra ha (request_mem he (mem_omegaFunsIn.mp hf).1 hyV
    (trans omega_mem hk)) ZFSet.sep_subset fun l hl ↦ ?_
  have hl' := (hh l hl).2
  simp only [unpack_pair, Hit, apply_eq_of_mem (isFunction_of_isFunc hc.func) hx] at hl'
  exact hl' hx' hk

/-- A prediction guide with uniform limits and lists, allowing additional tasks. -/
theorem prediction_guide (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hc : Recoding V X C) (he : e ∈ V)
    (hi : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e) (hf : f ∈ omegaFunsIn V)
    (hΔ : Tasks V J Δ) :
    ∃ U ∈ V, Narrow.IsUltra V U ∧ Measurable S B U ∧ Lists M V S B U ∧
      Predicting U e f (ran C) ∧ Meets S B inhabited (realized S B U) J Δ := by
  obtain ⟨I, hI⟩ := presents_inhabited V
  obtain ⟨U, hu, hl, hh⟩ := guide_lists hmv F hs (positive_inhabited F) hI
    (ordinary_lists hmv F hl) (ask_scheme F hs hc he hi hf) (ask_escapes F.alg.toDomain) hΔ
  exact ⟨U, hu.mem, hu.ultra, hu.limits, hl, hu.predicting F hc he hf, hh⟩

end Trace

end TopologyByExample.Forcing.Capture
