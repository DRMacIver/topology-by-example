/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Keep

/-!
# Pruning to force coverage of all discrepancies

On a tree pruned to admit only listed changes, induction along
finite paths shows that every value occurring in a stronger
condition is either listed or equal to the starting value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X Y H S A B U J K L E T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

variable {P : ForcingPoset V.carrier} {F : CaptureFan.System V.carrier} {G : Set ZFSet.{u}}

open CreatureQSet (definable_snoc snoc_mem_model)

/-- Starting at any prescribed stem, prune so that all decisions at every
coordinate either are listed or agree with the starting answer. -/
theorem Names.prune (h : Names F.poset X m H E)
    (hmv : M ⊆ V.carrier) (ha : Alphabet M Y H) (hx : X ∈ V.carrier)
    (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V.carrier X m) (hs : s ∈ finSeqs ZFSet.omega)
    (hl : L ∈ V.carrier)
    (hd : ∀ u ∈ finSeqs ZFSet.omega, ∃ B,
      Changes F (tuples V.carrier X m) H E u B ∧ ∀ᶠ n in atTop, slice B n ⊆ slice L n) :
    ∃ p ∈ F.poset.P, F.Stem p s ∧ ∀ q, F.poset.Le q p → ∀ j ∈ ZFSet.omega, ∀ y,
      ZFSet.pair j y ∈ H → At (apply E (ZFSet.pair j y)) q t →
        ZFSet.pair j y ∈ L ∨ Answer F E s (ZFSet.pair j y) t := by
  have hv := trans (tuples_mem _ hx _ (trans omega_mem hm)) ht
  have hh := hmv ha.mem
  have hsafe : Definable2 V.carrier (Safe F H E L t) := by
    unfold Safe
    zfdef [def_answer (F := F) h.mem, definable_snoc, snoc_mem_model]
  obtain ⟨q, hq, hqs⟩ := CaptureRank.stem F hs
  obtain ⟨p, hp, hps, he⟩ := hqs.prune hq hsafe (by
    intro u hu _
    have hu' := (F.mem_poset.mp hq).1.2.1 hu
    obtain ⟨B, h₁, h₂⟩ := hd _ hu'
    obtain ⟨A, hA, h₃⟩ := h.safe hmv ha hx hm ht hu' h₁ h₂
    exact ⟨A, hA, fun _ hl _ ↦ h₃ _ hl⟩)
  refine ⟨p, hp.mem_left, hps, fun r hr j hj y hy ha' ↦ ?_⟩
  obtain ⟨u, hu⟩ := (F.mem_poset.mp hr.mem_left).2
  have hu' := (F.le_iff.mp hr).2.2 hu.1
  have hy' := trans (hmv ha.values) (ZFSet.pair_mem_prod.mp (ha.sub hy)).2
  have hu'' : Answer F E u (ZFSet.pair j y) t :=
    CaptureRank.value_iff.mpr ⟨r, hr.mem_left, hu, (h.borel _ hy).toCode.forces ha'⟩
  refine hps.induct hp.mem_left
    (P := fun v ↦ Answer F E v (ZFSet.pair j y) t →
      ZFSet.pair j y ∈ L ∨ Answer F E s (ZFSet.pair j y) t)
    Or.inr ?_ hu' (hu.mono hr hps) hu''
  exact fun v hv hsv ih l hl hvl hh ↦
    (he _ hv hsv _ hl hvl _ hj _ hy' hy hh).elim Or.inl ih

end TopologyByExample.Forcing.CaptureLists
