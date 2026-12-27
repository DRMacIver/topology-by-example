/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Complement
public import TopologyByExample.Forcing.Capture.Localize.Borel.Step
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Solution

/-!
# The projection of the join is an invariant

Projection commutes with composition. In particular the actual
projection of the union is an upper bound for every approximation,
regardless of whether it has yet been shown to be Borel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}
variable {h : Cuts M.carrier i δ x}

/-- The actual answer bounds the Borel solution at every cut. -/
theorem sound (B : C.Built R Z d f δ)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    {ht : tuples M.carrier X m ∈ M.carrier} {hd : D ∈ M.carrier}
    (he : ∀ F ∈ D, Code B.iter.augmented (tuples M.carrier X m) F)
    (ha : Solution (orders B.iter h) X m (step B.iter h internal_id ht hd) A) :
    Holds (orders B.iter h) (tuples M.carrier X m) ((orders B.iter h).layer
      (tuples M.carrier X m) A)
      (fun n G ↦ Happens (C.rho f (apply x n) δ (tuples M.carrier X m) (ZFSet.sUnion D)) G) := by
  refine ha.ind _ ?_
  intro Y _ hy ih n hn G hg t ht' hh
  have I := B.iter.stage _ (h.inside n hn)
  have hu := Code.union hd he
  rcases happens_step.mp hh with ⟨F, hf, hv⟩ | hv
  · exact rho_mono I B.iter (B.iter.ord.isTransitive _ (h.inside n hn)) ht ht' (he _ hf) hu
      (fun _ _ h ↦ happens_union.mpr ⟨_, hf, h⟩) hg hv
  have hj := h.inside _ (next_nat hn)
  have J := B.iter.stage _ hj
  refine (B.rho_compose I J (h.step n hn) (B.iter.ord.isTransitive _ hj) hc ht ht' hu hg).mp ?_
  exact rho_mono I J (h.step n hn) ht ht' (hy _ (next_nat hn)).toCode (J.rho_code B.iter ht hu.mem)
    (fun H hH ↦ ih _ (next_nat hn) _ hH t ht') hg hv

/-- Failure of the approximation at one cut. -/
def fails (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (T A n : ZFSet.{u}) :=
  C.neg f (apply x n) T ((orders K h).layer T A n)

/-- Failure can be read by taking a complement. -/
theorem fails_eq (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (hn : n ∈ ZFSet.omega) :
    fails K h T A n =
      opposite (K.stage _ (h.inside _ hn)).augmented T ((orders K h).layer T A n) :=
  (K.stage _ (h.inside _ hn)).neg_eq

/-- Failure is a sequence of codes to which fusion applies. -/
theorem failures (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (ha : A ∈ M.carrier) : Thread K i x T (fails K h T A) where
  cuts := h
  event_mem := fun _ hn ↦ C.neg_mem K.book (apply_mem h.mem hn) ht
    ((orders K h).layer_mem ht _ ha _ hn)
  event_def := by
    have hx := h.mem
    unfold Definable2 fails
    refine Def4.app (C.neg_def K.book) (.var 0) ?_ ?_ ?_ <;>
      zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier),
        (orders K h).def_layer ht, (orders K h).layer_mem ht]
  code := by
    intro n hn
    rw [fails_eq _ _ hn]
    exact opposite_code _ ht ((orders K h).layer_mem ht _ ha _ (trans omega_mem hn))

/-- A failure projects forward to failure at the next cut because
the solution includes the projection of the next layer. -/
theorem propagate (B : C.Built R Z d f δ)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    {ht : tuples M.carrier X m ∈ M.carrier} {hd : D ∈ M.carrier}
    (ha : Solution (orders B.iter h) X m (step B.iter h internal_id ht hd) A)
    (ht' : t ∈ tuples M.carrier X m) :
    (failures B.iter h ht ha.mem).Propagates s t := by
  refine Thread.propagates _ ht ht' ?_
  intro n hn G hg hh
  have I := B.iter.stage _ (h.inside _ hn)
  have J := B.stage _ (h.inside _ (next_nat hn))
  rw [fails_eq _ _ hn] at hh
  have hn' := (happens_opposite ht (ha.good _ hn).toCode hg ht').mp hh
  rw [fails_eq _ _ (next_nat hn)]
  refine (J.rho_opposite I (h.step n hn) hc ht ht' (ha.good _ (next_nat hn)).toCode hg).mpr ?_
  exact fun h' ↦ hn' (ha.stable _ ht' _ hn _ hg (happens_step.mpr (.inr h')))

end TopologyByExample.Forcing.CaptureBorel
