/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStep.Family

/-!
# Passing from an intermediate slalom to an old slalom

Finitely many exceptions can be decided by pure refinements in the
tree forcing. The old slalom then works for all letters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureFrame CaptureBorel CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureSucc
open PartitionForcing
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph)

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {X Y H S A B U Z L E D F T m n p q r z t x y a b i j k l s u v w d f : ZFSet.{u}}
  {G K W : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f (insert j j)} {c : ℕ → ℕ}

variable {Q : CaptureFan.System M.carrier}

/-- Refine a tree at the same stem so that every positive answer on the
finite set of questions is already pure at the stem. -/
theorem finite_refine {D : Set ZFSet.{u}} (hd : D.Finite)
    (he : ∀ a ∈ D, Code Q.poset T (apply E a)) (ht : t ∈ M.carrier)
    (hp : p ∈ Q.poset.P) (hs : Q.Stem p s) :
    ∃ q, Q.poset.Le q p ∧ Q.Stem q s ∧ ∀ K, IsGeneric Q.poset K → q ∈ K →
      ∀ a ∈ D, Happens (apply E a) K t → CaptureRank.Value Q (At (apply E a)) s t := by
  have hs' := (Q.mem_poset.mp hp).1.2.1 hs.1
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl hp, hs, fun _ _ _ _ h ↦ h.elim⟩
  | @insert a D _ _ ih =>
    obtain ⟨q, hq, hqs, hh⟩ := ih (fun _ h ↦ he _ (Set.mem_insert_of_mem _ h))
    have ha := he _ (Set.mem_insert _ _)
    obtain ⟨r, hr, hrs, hd⟩ := CaptureRank.value_decide ha ht hs'
    obtain ⟨hu, hus⟩ := hqs.inter hq.mem_left hrs hr
    have h₁ := Q.le_iff.mpr ⟨hu, hq.mem_left, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
    have h₂ := Q.le_iff.mpr ⟨hu, hr, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    refine ⟨_, h₁.trans hq, hus, fun K hK hk x hx he' ↦ ?_⟩
    rcases hx with rfl | hx
    · rcases hd with h | h
      · exact CaptureRank.value_iff.mpr ⟨_, hr, hrs, h⟩
      exact (h.false ha hK.toIsFilter (hK.upward hk hr h₂) he').elim
    exact hh _ hK (hK.upward hk hq.mem_left h₁) _ hx he'

/-- Replace a slalom by any other one omitting only finitely many relevant pairs. -/
theorem replace_list (he : ∀ a ∈ H, Code Q.poset T (apply E a)) (ht : t ∈ M.carrier)
    (hp : p ∈ Q.poset.P) (hs : Q.Stem p s)
    (h : ∀ K, IsGeneric Q.poset K → p ∈ K → ∀ a ∈ H, Happens (apply E a) K t →
      a ∈ L ∨ CaptureRank.Value Q (At (apply E a)) s t)
    (hd : ((L ∩ H) \ D).toSet.Finite) :
    ∃ q ∈ Q.poset.P, Q.Stem q s ∧ ∀ K, IsGeneric Q.poset K → q ∈ K →
      ∀ a ∈ H, a ∉ D → Happens (apply E a) K t → CaptureRank.Value Q (At (apply E a)) s t := by
  obtain ⟨q, hq, hqs, hh⟩ := finite_refine hd
    (fun _ h ↦ he _ (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp h).1).2) ht hp hs
  refine ⟨q, hq.mem_left, hqs, fun K hK hk a ha han hv ↦ ?_⟩
  rcases h _ hK (hK.upward hk hp hq) a ha hv with hl | h'
  · exact hh _ hK hk _ (ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨hl, ha⟩, han⟩) hv
  exact h'

end TopologyByExample.Forcing.CaptureStep
