/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Boolean
public import TopologyByExample.Forcing.Capture.Localize.Borel.Operator
public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Arrays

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

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces
open CohenSymmetry (Internal)

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i} {e : ZFSet.{u} → ZFSet.{u}}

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
def step (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (he : Internal M.carrier e)
    (ht : T ∈ M.carrier) (hd : D ∈ M.carrier) : Step M.carrier where
  out := fun A n ↦ start K e T D (apply x n) ∪ back K h T A n
  mem := fun _ ha _ hn ↦ union_mem (start_mem K he ht hd _ (apply_mem h.mem hn))
    (back_mem K h ht _ ha _ hn)
  defn := by
    have hx := h.mem
    refine CaptureVertices.definable_op₂ _ (fun _ ha _ hn ↦
      union_mem (start_mem K he ht hd _ (apply_mem h.mem hn)) (back_mem K h ht _ ha _ hn)) ?_
    have hh : Definable3 M.carrier fun z A n ↦ z ∈ start K e T D (apply x n) ∨
        z ∈ back K h T A n := by
      zfdef [def_start K he ht hd, start_mem K he ht hd, def_back K h ht, back_mem K h ht,
        apply_def (V := M.carrier), apply_internal (V := M.carrier)]
    exact hh.of_iff fun _ _ ↦ ZFSet.mem_union.symm

/-- Semantics of one step at a tuple. -/
theorem happens_step {h : Cuts M.carrier i δ x} {he : Internal M.carrier e}
    {ht : T ∈ M.carrier} {hd : D ∈ M.carrier} :
    Happens ((step K h he ht hd).out A n) G t ↔
      (∃ F ∈ D, Happens (C.rho f (apply x n) δ T (e F)) G t) ∨
      Happens (back K h T A n) G t :=
  happens_or.trans (or_congr happens_start Iff.rfl)

/-- Projection is monotone for implications at a single parameter. -/
theorem rho_mono (I : C.Iter f i) (K : C.Iter f δ) (hi : i ⊆ δ)
    (hT : T ∈ M.carrier) (ht : t ∈ T)
    (he : Code K.augmented T E) (hf : Code K.augmented T F)
    (h : ∀ H, IsGeneric K.augmented H → Happens E H t → Happens F H t)
    (hg : IsGeneric I.augmented G) :
    Happens (C.rho f i δ T E) G t → Happens (C.rho f i δ T F) G t :=
  I.rho_imp K hi hg hT ht he hT ht hf h

/-- A segment preserves the Borel names on one finite power. -/
def Projects (I : C.Iter f i) (K : C.Iter f δ) (X m : ZFSet.{u}) :=
  ∀ E, Borel K.augmented X m E →
    Borel I.augmented X m (C.rho f i δ (tuples M.carrier X m) E)

/-- Hypotheses on the proper initial segments suffice to preserve Borel arrays. -/
theorem preserves (K : C.Iter f δ) (h : Cuts M.carrier i δ x) (hi : Internal M.carrier e)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M.carrier) (hcnt : IsCountableIn M.carrier D)
    (hp : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (he : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (C.rho f j δ (tuples M.carrier X m) (e F))) :
    Preserves (orders K h) X m (step K h hi (tuples_mem _ hx _ (trans omega_mem hm)) hd) := by
  intro A _ ha n hn
  have hk := h.inside n hn
  have hj := h.inside _ (next_nat hn)
  exact Borel.or (start_borel K (K.stage _ hk) hi hx hm hd hcnt fun _ hf ↦ he _ hf _ hk)
    (hp _ hj _ hk (h.step _ hn) _ (ha _ (next_nat hn))) hx hm

/-- For patterns on the natural numbers, where the augmented orders have the countable
chain condition, the recurrence satisfies all the laws. -/
theorem laws {C : Plan M.carrier} (K : C.Iter f δ) (h : Cuts M.carrier i δ x)
    (hi : Internal M.carrier e)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ M.carrier) (hcnt : IsCountableIn M.carrier D)
    (ht : ∀ j, ∀ hj : j ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage _ hj).augmented G,
      TraceCCC (M.extend _ hg).carrier X)
    (hp : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, k ⊆ j →
      Projects (K.stage _ hk) (K.stage _ hj) X m)
    (he : ∀ F ∈ D, ∀ j, ∀ hj : j ∈ δ,
      Borel (K.stage _ hj).augmented X m (C.rho f j δ (tuples M.carrier X m) (e F))) :
    Laws (orders K h) X m (step K h hi (tuples_mem _ hx _ (trans omega_mem hm)) hd) := by
  refine ⟨hx, hm, fun _ hn ↦ (K.stage _ (h.inside _ hn)).prod_tail_ccc hc,
    fun _ hn ↦ ht _ (h.inside _ hn), preserves K h hi hx hm hd hcnt hp he, ?_⟩
  intro A _ ha B _ hb t hT hle n hn G hg hh
  refine happens_step.mpr ((happens_step.mp hh).imp_right ?_)
  exact rho_mono (K.stage _ (h.inside _ hn)) (K.stage _ (h.inside _ (next_nat hn)))
    (h.step _ hn) (tuples_mem _ hx _ (trans omega_mem hm)) hT (ha _ (next_nat hn)).toCode
    (hb _ (next_nat hn)).toCode (hle _ (next_nat hn)) hg

end TopologyByExample.Forcing.CaptureBorel
