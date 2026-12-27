/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Projection
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.CountableDecision

/-!
# Counting the possible answers to one event

If every interpretation of an event belongs to a fixed ground family,
there is a dense set of conditions deciding the entire interpretation.
The countable chain condition leaves only countably many answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X m A B C T F q u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- An answer is decided exactly when it agrees locally with the constant event. -/
def Decides (Q : ForcingPoset V) (T F q A : ZFSet.{u}) : Prop :=
  CaptureEvents.Same Q T F (ZFSet.prod Q.P A) q

/-- Deciding an answer is first-order. -/
theorem def_decides {Q : ForcingPoset V} (ht : T ∈ V) (hf : F ∈ V) :
    Definable2 V (Decides Q T F) := by
  have hq := Q.P_mem
  unfold Decides
  zfdef [CaptureEvents.def_same Q ht]

/-- The decision holds in every generic filter through the condition. -/
theorem Decides.value (h : Decides Q T F q A) (ht : T ∈ M.carrier) (hf : Code Q T F)
    (ha : A ∈ M.carrier) (hs : A ⊆ T) (hG : IsGeneric Q G) (hq : q ∈ G) :
    eval T F G = A := by
  have hc := const_code Q ha hs
  exact (CaptureEvents.Same.eq h ht hf hc hG hq).trans
    (ZFSet.ext fun _ ↦ hc.eval_iff.trans (happens_const hG.toIsFilter))

/-- Each actual ground answer is decided somewhere on the generic filter. -/
theorem decides_of_eval (ht : T ∈ M.carrier) (hf : Code Q T F) (hG : IsGeneric Q G)
    (ha : eval T F G ∈ M.carrier) : ∃ q ∈ G, Decides Q T F q (eval T F G) := by
  have hc := const_code Q ha (show eval T F G ⊆ T from ZFSet.sep_subset)
  exact same_of_eq ht hf hc hG (ZFSet.ext fun _ ↦
    (hc.eval_iff.trans (happens_const hG.toIsFilter)).symm)

/-- A countable family of possible interpretations, each with a deciding condition. -/
theorem answers (hq : HasCCC M.carrier Q) (ht : T ∈ M.carrier)
    (hf : Code Q T F) (hb : B ∈ M.carrier) (hs : ∀ A ∈ B, A ⊆ T)
    (hh : ∀ G, IsGeneric Q G → eval T F G ∈ B) :
    ∃ C ∈ M.carrier, C ⊆ B ∧ IsCountableIn M.carrier C ∧
      (∀ A ∈ C, ∃ q ∈ Q.P, Decides Q T F q A) ∧
      ∀ G, IsGeneric Q G → eval T F G ∈ C := by
  have hd := def_decides (Q := Q) ht hf.mem
  have hr : Definable1 M.carrier fun q ↦ ∃ A ∈ B, Decides Q T F q A := by zfdef [hd]
  obtain ⟨I, hi, hiq, hic, hh', hdense⟩ := HasCCC.exists_countable_deciding hq hr
      (fun _ _ he ⟨_, ha, h⟩ ↦ ⟨_, ha, CaptureEvents.Same.mono h he⟩) fun G hG ↦ by
    have ha := hh _ hG
    obtain ⟨q, hq, he⟩ := decides_of_eval ht hf hG (trans hb ha)
    exact ⟨_, hq, _, ha, he⟩
  obtain ⟨g, hg, hgf, he⟩ := exists_selector_of_definable hi hb hd hh'
  have hr : ran g ⊆ B := by
    intro A ha
    obtain ⟨_, hh⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hgf.1 hh)).2
  refine ⟨_, ran_mem hg, hr, isCountableIn_ran hi hic hg hgf, fun A ha ↦ ?_, fun G hG ↦ ?_⟩
  · obtain ⟨q, hq, rfl⟩ := (CohenSymmetry.range_iff hgf).mp ha
    exact ⟨_, hiq hq, he _ hq⟩
  obtain ⟨q, hq, hg⟩ := hdense _ hG
  have ha := apply_mem_codomain hgf hq
  rw [(he _ hq).value ht hf (trans hb ha) (hs _ ha) hG hg]
  exact mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hgf hq⟩

/-- The possible interpretations of a Borel pattern event form a countable
family of ground Borel sets. -/
theorem Projection.answers (h : Projection P Q X D) (hm : m ∈ ZFSet.omega)
    (hf : Borel Q X m F) :
    ∃ C ∈ M.carrier, C ⊆ borel M.carrier X m ∧ IsCountableIn M.carrier C ∧
      (∀ A ∈ C, ∃ q ∈ Q.P, Decides Q (tuples M.carrier X m) F q A) ∧
      ∀ G, IsGeneric Q G → eval (tuples M.carrier X m) F G ∈ C := by
  have hv := trans (omega_mem (M := M.carrier)) hm
  exact CaptureTransport.answers h.qccc (tuples_mem _ h.mem _ hv) hf.toCode
    (borel_mem _ h.mem _ hv) (fun _ ↦ borel_sub h.mem hv) fun _ ↦ h.old hm hf

end TopologyByExample.Forcing.CaptureTransport
