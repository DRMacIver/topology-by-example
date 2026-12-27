/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator
public import TopologyByExample.Forcing.Capture.Iteration.Projection.SeenChanges
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Projection recurrences with arbitrary initial events

At every cut take a prescribed event, joined to the pure projection of
the previous approximation at the next cut. The initial events need
only have Borel columns. We separate the form of this equation from the
specific choice of these events.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier true} {G : Set ZFSet.{u}}
  {i δ f X m n H x s α t T A D : ZFSet.{u}} {K : C.Iter f δ} {c : Cuts M.carrier i δ x}
  {R : Step M.carrier} {a : ZFSet.{u} → ZFSet.{u}}

/-- The value of the operator is the union of the initial event and the
backwards projection from the next cut. -/
def Seeded (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (T : ZFSet.{u}) (R : Step M.carrier)
    (a : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ A n, R.out A n = a n ∪ back K c T A n

/-- Make such an operator from any internally given family of initial events. -/
def seededStep (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (a : ZFSet.{u} → ZFSet.{u}) (ha : ∀ n ∈ M.carrier, a n ∈ M.carrier)
    (hd : Definable2 M.carrier fun A n ↦ A = a n) : Step M.carrier where
  out := fun A n ↦ a n ∪ back K c T A n
  mem := fun _ hv _ hn ↦ union_mem (ha _ hn) (back_mem K c ht _ hv _ hn)
  defn := by
    refine definable3_operation _ (fun _ hv _ hn ↦
      union_mem (ha _ hn) (back_mem K c ht _ hv _ hn)) ?_
    have hh : Definable3 M.carrier fun z A n ↦ z ∈ a n ∨ z ∈ back K c T A n := by
      zfdef [hd, ha, def_back K c ht, back_mem K c ht]
    exact hh.of_iff fun _ _ ↦ ZFSet.mem_union.symm

/-- The countable-union operator has this form. -/
theorem seeded_step (K : C.Iter f δ) (c : Cuts M.carrier i δ x) (ht : T ∈ M.carrier)
    (hd : D ∈ M.carrier) :
    Seeded K c T (step K c ht hd) (fun n ↦
      CaptureBorel.start K (plain K.poset (C.sys.tail K.mem) T) T D (apply x n)) :=
  fun _ _ ↦ rfl

/-- The parameter domain is a finite power and all the initial events are Borel. -/
theorem Seeded.preserves (hr : Seeded K c (tuples M.carrier X m) R a)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ha : ∀ n, ∀ hn : n ∈ ZFSet.omega, Borel (K.stage _ (c.inside n hn)).augmented X m (a n))
    (hp : ∀ n, ∀ hn : n ∈ ZFSet.omega, Projects (K.stage _ (c.inside n hn))
      (K.stage _ (c.inside _ (next_nat hn))) X m) : Preserves (orders K c) X m R := by
  intro A _ h n hn
  rw [hr]
  exact (ha _ hn).or (hp _ hn _ (h _ (next_nat hn))) hx hm

/-- At a fixed assignment the next layer is read by matching witnesses. -/
theorem Regular.seen_seeded (h : Regular (orders K c) X m R H)
    (hr : Seeded K c (tuples M.carrier X m) R a) (hc : C.Sound f δ) (hs : C.Pattern i s)
    (hn : n ∈ ZFSet.omega) (hα : α ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (hg : IsGeneric (K.stage _ (c.inside n hn)).poset G) :
    (K.stage _ (c.inside n hn)).Seen s (R.out (apply H α) n) G t ↔
      Happens (a n) (joint G (C.follows (apply x n) s)) t ∨
      (K.stage _ (c.inside _ (next_nat hn))).Witness (apply x n) G s
        ((orders K c).layer (tuples M.carrier X m) (apply H α) (insert n n)) t := by
  have I := K.stage _ (c.inside n hn)
  have J := K.stage _ (c.inside _ (next_nat hn))
  have hp := cut_pattern K c hs hn
  have hc' := hc.cut (K.ord.isTransitive _ (c.inside n hn))
  have ht' := trans h.params ht
  rw [I.seen_joint hg hp hc' ht' (h.output hα hn).toCode, hr, happens_or]
  have he := (h.good hα _ (next_nat hn)).mem
  exact or_congr Iff.rfl ((I.seen_joint hg hp hc' ht' (I.rho_code J h.params he)).symm.trans
    (I.seen_rho J (c.step n hn) hg hp hc' h.params ht he))

end TopologyByExample.Forcing.CaptureProjection
