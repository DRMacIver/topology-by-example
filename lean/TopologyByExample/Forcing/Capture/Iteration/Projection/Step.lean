/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator

/-!
# Projection to the preceding cut

The second part of the recurrence projects the next layer back one
step. Monotonicity holds separately at each tuple, and preservation
of Borel names on shorter segments suffices to apply the recurrence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureTraces CaptureLocate

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- Read the next layer and project it back one cut. -/
def back (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (T A n : ZFSet.{u}) :=
  C.rho f (apply x n) (apply x (insert n n)) T ((orders K h).layer T A (insert n n))

/-- Internal projection of a layer. -/
theorem back_mem (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier) :
    ∀ A ∈ M.carrier, ∀ n ∈ M.carrier, back K h T A n ∈ M.carrier :=
  fun _ ha _ hn ↦ C.rho_mem K.book (apply_mem h.mem hn)
    (apply_mem h.mem (insert_mem hn hn)) ht
    ((orders K h).layer_mem ht _ ha _ (insert_mem hn hn))

/-- Uniform definition of the backwards step. -/
theorem def_back (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier) :
    Definable3 M.carrier fun Y A n ↦ Y = back K h T A n := by
  have hx := h.mem
  unfold Definable3 back
  refine Def5.app (C.rho_def K.book) (.var 0) ?_ ?_ ?_ ?_ <;>
    zfdef [apply_def (V := M.carrier), apply_internal (V := M.carrier),
      next_def (V := M.carrier), next_mem (V := M.carrier),
      (orders K h).def_layer ht, (orders K h).layer_mem ht]

/-- The union of the immediate and the transferred events. -/
def step (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (hd : D ∈ M.carrier) : Step M.carrier where
  out := fun A n ↦ start K T D (apply x n) ∪ back K h T A n
  mem := fun _ ha _ hn ↦ union_mem (start_mem K ht hd _ (apply_mem h.mem hn))
    (back_mem K h ht _ ha _ hn)
  defn := by
    have hx := h.mem
    refine CaptureVertices.definable_op₂ _ (fun _ ha _ hn ↦
      union_mem (start_mem K ht hd _ (apply_mem h.mem hn)) (back_mem K h ht _ ha _ hn)) ?_
    have hh : Definable3 M.carrier fun z A n ↦ z ∈ start K T D (apply x n) ∨
        z ∈ back K h T A n := by
      zfdef [def_start K ht hd, start_mem K ht hd, def_back K h ht, back_mem K h ht,
        apply_def (V := M.carrier), apply_internal (V := M.carrier)]
    exact hh.of_iff fun _ _ ↦ ZFSet.mem_union.symm

/-- Semantics of one step at a tuple. -/
theorem happens_step {h : Cuts M.carrier i δ x} {ht : T ∈ M.carrier} {hd : D ∈ M.carrier} :
    Happens ((step K h ht hd).out A n) G t ↔
      (∃ F ∈ D, Happens (projected K (apply x n) T F) G t) ∨
      Happens (back K h T A n) G t :=
  happens_or.trans (or_congr happens_start Iff.rfl)

/-- Hypotheses on the proper initial segments suffice for the recurrence. -/
theorem preserves (K : C.Iter f δ) (h : Cuts M.carrier i δ x)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M.carrier) (hcnt : IsCountableIn M.carrier D)
    (hp : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (he : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (projected K j (tuples M.carrier X m) F)) :
    Preserves (orders K h) X m (step K h (tuples_mem _ hx _ (trans omega_mem hm)) hd) := by
  intro A _ ha n hn
  have hi := h.inside n hn
  have hj := h.inside _ (next_nat hn)
  exact Borel.or (start_borel K (K.stage _ hi) hx hm hd hcnt fun _ hf ↦ he _ hf _ hi)
      (hp _ hj _ hi (h.step _ hn) _ (ha _ (next_nat hn))) hx hm

end TopologyByExample.Forcing.CaptureProjection
