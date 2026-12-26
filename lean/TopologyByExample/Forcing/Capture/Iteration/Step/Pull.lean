/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Step.Family
public import TopologyByExample.Forcing.Capture.Localize.Lists.Names
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseBorel

/-!
# Word names on a presentation of the quotient

Pull a family of Borel events to any dense presentation over a prefix.
Assembly of the two generic filters preserves the unique letter
read at each position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep

open TransitiveModel CaptureTraces CaptureLists
open CaptureIteration CaptureIteration.Plan CaptureEvents
open CaptureVertices (def_app app_mem)

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X H E T m i j f : ZFSet.{u}} {G : Set ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {π : ZFSet.{u} → ZFSet.{u}}
  (hG : IsGeneric I.poset G) {Q : ForcingPoset (M.extend _ hG).carrier}
  (D : DenseMap (J.quotient I hG) Q π)

/-- Uniform definability of the pulled columns. -/
theorem def_pull (ht : T ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 (M.extend _ hG).carrier fun a q t ↦ At (D.pull T (apply E a)) q t := by
  let V := (M.extend _ hG).carrier
  have hv : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have he' := hv he
  have ht' := hv ht
  have hq := Q.P_mem
  have hd : Definable3 V fun a q t ↦ q ∈ Q.P ∧ t ∈ T ∧ D.PullAt (apply E a) q t := by
    zfdef [def_app, app_mem, D.pullAt_def]
  exact hd.of_iff fun _ _ ↦ D.at_pull.symm

/-- The pulled family is a Borel name for words and has a single code in the prefix model. -/
theorem pull_names (hi : i ⊆ j) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hh : H ∈ M.carrier) (he : Names J.poset X m H E) :
    ∃ F, Names Q X m H F ∧ ∀ a ∈ H,
      apply F a = D.pull (tuples M.carrier X m) (apply E a) := by
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  obtain ⟨F, hf, hh'⟩ := pack (hv hh) (hv ht)
    (fun _ ha ↦ D.pull_code (hv ht) (hv (he.borel _ ha).mem)) (def_pull hG D ht he.mem)
  refine ⟨F, ⟨hf, fun a ha ↦ ?_, fun K hK t ht' i hi' ↦ ?_⟩, hh'⟩
  · rw [hh' a ha]
    exact D.pull_borel hi hx hm (he.borel _ ha)
  rw [tuples_ext hv hx hm] at ht'
  have h (y) (hy : ZFSet.pair i y ∈ H) :
      Happens (apply F (ZFSet.pair i y)) K t ↔
        Happens (apply E (ZFSet.pair i y)) (D.inverse K) t := by
    rw [hh' _ hy]
    exact D.happens_pull hK ht'
  obtain ⟨y, ⟨hy, ha⟩, hu⟩ :=
    he.reads _ (J.from_quotient I hi hG (D.inverse_generic hK)) _ ht' _ hi'
  exact ⟨y, ⟨hy, (h y hy).mpr ha⟩, fun z hz ↦ hu z ⟨hz.1, (h z hz.1).mp hz.2⟩⟩

end TopologyByExample.Forcing.CaptureStep
