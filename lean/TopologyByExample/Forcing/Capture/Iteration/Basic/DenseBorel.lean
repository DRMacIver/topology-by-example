/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.DensePull
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Pulling Borel events across a quotient presentation

The inverse image of the last generic gives a generic on the whole
iteration, with the same extension as the two successive extensions.
Thus pulling a Borel event along a dense presentation of an interval
yields a Borel event over the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CaptureTraces

variable {M N : CTM.{u}} {X m E F : ZFSet.{u}}

/-- A Borel test remains a test in a larger transitive model. -/
theorem CaptureTraces.Test.up {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {P : ZFSet.{u} → Prop} (hp : Test V X m P) (h : V ⊆ W) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) : Test W X m P := by
  rw [CaptureTraces.Test, tuples_ext h hx hm]
  exact borel_ext h hx hm hp

/-- Transport a Borel event through a correspondence of generic filters. -/
theorem CaptureEvents.Borel.of_assembly {P : ForcingPoset M.carrier} {Q : ForcingPoset N.carrier}
    (h : M.carrier ⊆ N.carrier) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel P X m E) (hf : Code Q (tuples M.carrier X m) F)
    (hh : ∀ H, ∀ hH : IsGeneric Q H, ∃ G, ∃ hG : IsGeneric P G,
      (M.extend _ hG).carrier ⊆ (N.extend _ hH).carrier ∧
      ∀ t ∈ tuples M.carrier X m, Happens F H t ↔ Happens E G t) :
    Borel Q X m F := by
  apply Borel.of_happens _ (h hx) hm
  · intro H hg
    obtain ⟨G, hg', hv, hh⟩ := hh H hg
    have hs : M.carrier ⊆ (M.extend _ hg').carrier := subset_genericExtension _ hg'.one_mem
    refine ((he.happens hx hm hg').up hv (hs hx) hm).of_iff fun t ht ↦ ?_
    rw [tuples_ext (hs.trans hv) hx hm] at ht
    exact (hh _ ht).symm
  rw [tuples_ext h hx hm]
  exact hf

namespace CaptureIteration.DenseMap

variable {wide : Bool} {C : Plan M.carrier wide} {i j f : ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {G H : Set ZFSet.{u}} {hg : IsGeneric I.poset G}
  {π : ZFSet.{u} → ZFSet.{u}} {Q : ForcingPoset (M.extend _ hg).carrier}
  (D : DenseMap (J.quotient I hg) Q π)

/-- The whole iteration and the two successive forcings give the same extension. -/
theorem assemble_extension (hi : i ⊆ j) (hh : IsGeneric Q H) :
    (M.extend _ (J.from_quotient I hi hg (D.inverse_generic hh))).carrier =
      ((M.extend _ hg).extend _ hh).carrier :=
  (J.from_quotient_extension I hi hg (D.inverse_generic hh)).trans (D.inverse_extension hh)

/-- Pull a Borel name to a presentation of the quotient over a given generic prefix. -/
theorem pull_borel (hi : i ⊆ j) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel J.poset X m E) : Borel Q X m (D.pull (tuples M.carrier X m) E) := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine Borel.of_assembly hv hx hm he
    (D.pull_code (hv (tuples_mem _ hx _ (trans omega_mem hm))) (hv he.mem)) ?_
  intro K hK
  exact ⟨_, J.from_quotient I hi hg (D.inverse_generic hK), (D.assemble_extension hi hK).subset,
    fun _ ht ↦ D.happens_pull hK ht⟩

end CaptureIteration.DenseMap

end TopologyByExample.Forcing
