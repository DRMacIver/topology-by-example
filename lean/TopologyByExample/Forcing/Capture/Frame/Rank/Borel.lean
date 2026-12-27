/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Fan
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Borel pure truth at a successor

The trace chain condition and measurability of fan limits suffice for
closure of Borel pure values under countable joins. No rank depending on
the individual tuple occurs in the resulting test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m t A α : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureFan
open Capture.Trace (Large)
open CreatureQSet (snoc_mem_model)

variable {G : System V} {H s q p k : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Limits along this fan preserve Borel predicates on the parameter space. -/
def Limits (G : System V) (X m : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSeqs ZFSet.omega, ∀ E : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V E →
    (∀ k ∈ ZFSet.omega, Test V X m (E k)) →
    Test V X m fun t ↦ Large (G.fan s) fun k ↦ E k t

/-- The approximation operator preserves Borel slices. -/
theorem add_slices (hx : X ∈ V) (hm : m ∈ V) (hl : Limits G X m)
    (hb : ∀ s ∈ finSeqs ZFSet.omega, Test V X m (R s))
    (ha : A ∈ V) (h : Slices V X m (finSeqs ZFSet.omega) A)
    (hs : s ∈ finSeqs ZFSet.omega) : Test V X m (Add G R A s) := by
  have hv := trans (finSeqs_mem_of_mem (omega_mem (M := V))) hs
  have hd : Definable2 V fun k t ↦ ZFSet.pair (snoc s k) t ∈ A := by
    zfdef [definable_snoc, snoc_mem_model]
  exact (hb s hs).or (hl s hs _ hd (fun _ hk ↦ h _ (snoc_mem_finSeqs hs hk))) hx hm

/-- An intermediate Borel approximation suffices to make pure truth Borel. -/
theorem borel_value (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hl : Limits G X m) (hd : Definable2 V E) (hr : Definable2 V R)
    (hb : ∀ s ∈ finSeqs ZFSet.omega, Test V X m (R s))
    (h₁ : ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ tuples V X m, R s t → Value G E s t)
    (h₂ : ∀ t ∈ tuples V X m, ∀ p ∈ G.poset.P, ∀ s, G.Stem p s → E p t → R s t)
    (hs : s ∈ finSeqs ZFSet.omega) : Test V X m (Value G E s) := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ hx _ hv
  obtain ⟨H, hh⟩ := chain (finSeqs_mem_of_mem omega_mem) ht (def_add G hr)
  have hb' : ∀ A ∈ V, Slices V X m (finSeqs ZFSet.omega) A →
      ∀ s ∈ finSeqs ZFSet.omega, Test V X m (Add G R A s) :=
    fun _ ha h _ hs ↦ add_slices hx hv hl hb ha h hs
  obtain ⟨α, hα, hp⟩ := hh.stabilizes hx hm hc isCountableIn_finSeqs_omega
    (pointwise_add G _) hb'
  exact (hh.slices hx hv hb' hα s hs).of_iff fun _ ht' ↦
    ⟨sound hh hd h₁ hα hs ht', complete (hh.stage hα) (trans ht ht') (hp _ ht') (h₂ _ ht')⟩

variable {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The measurable-pure-value property is closed under countable joins of open events. -/
theorem value_join (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hc : TraceCCC V X)
    (hl : Limits G X m) (hi : I ∈ V) (hcnt : IsCountableIn V I) (hd : Definable3 V Q)
    (ho : ∀ i ∈ I, ∀ p q, G.poset.Le q p → ∀ t ∈ tuples V X m, Q i p t → Q i q t)
    (hb : ∀ i ∈ I, ∀ s ∈ finSeqs ZFSet.omega, Test V X m (Value G (Q i) s))
    (hs : s ∈ finSeqs ZFSet.omega) :
    Test V X m (Value G (fun p t ↦ ∃ i ∈ I, Q i p t) s) := by
  have hp := G.poset.P_mem
  have hv := trans hp G.poset.one_mem_P
  have he : Definable2 V fun p t ↦ ∃ i ∈ I, Q i p t := by zfdef [hd]
  have hv' : Definable3 V fun i s t ↦ Value G (Q i) s t := by
    unfold Value System.Pure System.Often
    zfdef [hd, G.definable_stem, definable_le G.poset]
  have hr : Definable2 V fun s t ↦ ∃ i ∈ I, Value G (Q i) s t := by zfdef [hv']
  refine borel_value hx hm hc hl he hr ?_ ?_ ?_ hs
  · intro u hu
    have huv := trans (finSeqs_mem_of_mem (omega_mem (M := V))) hu
    have h : Definable2 V fun i t ↦ Value G (Q i) u t := by zfdef [hv']
    exact Test.ex hx (trans omega_mem hm) hi hcnt h (fun _ hi ↦ hb _ hi _ hu)
  · rintro u _ t _ ⟨i, hi, p, hp, hle, hsu, hh⟩
    refine ⟨p, hp, hle, hsu, fun q hq hqp ↦ ?_⟩
    obtain ⟨r, hr, hrq, h⟩ := hh q hq hqp
    exact ⟨r, hr, hrq, i, hi, h⟩
  · rintro t ht p hp u hu ⟨i, hi, h⟩
    exact ⟨i, hi, p, hp, G.poset.le_one _ hp, hu,
      fun q hq hqp ↦ ⟨q, hq, .refl hq, ho _ hi p q hqp _ ht h⟩⟩

end TopologyByExample.Forcing.CaptureRank
