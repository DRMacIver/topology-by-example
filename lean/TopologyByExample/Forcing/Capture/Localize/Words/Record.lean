/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator
public import TopologyByExample.Forcing.Capture.Localize.Words.Cylinder
public import TopologyByExample.Forcing.ProperIteration.ReflectReals

/-!
# Ground records for a fixed pattern

For each cut and each coordinate of a word, record the pairs
forcing the projected event. In a larger model the same table
can be read using a pattern which need not belong to the ground
model. The resulting relation on conditions and tuples is old,
by Borel preservation and the characterization of supported truth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- A single entry of the ground table for the projections. -/
def Record (J : C.Iter f j) (T E i a z : ZFSet.{u}) :=
  ∃ p ∈ C.pool i, ∃ b ∈ C.tails i, ∃ t ∈ T, z = ZFSet.pair (ZFSet.pair p b) t ∧
    C.AugForces f i (C.rho f i j T (cylinder J T (apply E a))) (ZFSet.pair p b) t

/-- A projection with both its lower index and its letter variable. -/
def event (J : C.Iter f j) (T E i a : ZFSet.{u}) :=
  CaptureProjection.projected J i T (apply E a)

/-- The projected events belong to the ground model. -/
theorem event_mem (J : C.Iter f j) (ht : T ∈ M.carrier) (he : E ∈ M.carrier) :
    ∀ i ∈ M.carrier, ∀ a ∈ M.carrier, event J T E i a ∈ M.carrier :=
  fun _ hi _ ha ↦ CaptureProjection.projected_mem J ht _ hi _ (apply_mem he ha)

/-- Uniform definition of the projected event. -/
theorem def_event (J : C.Iter f j) (ht : T ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 M.carrier fun A i a ↦ A = event J T E i a := by
  unfold event
  zfdef [CaptureProjection.def_lower J ht, def_app, app_mem]

/-- The records are first-order over the ground model. -/
theorem def_record (J : C.Iter f j) (ht : T ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 M.carrier (Record J T E) := by
  change Definable3 M.carrier fun i a z ↦ ∃ p ∈ C.pool i, ∃ b ∈ C.tails i, ∃ t ∈ T,
    z = ZFSet.pair (ZFSet.pair p b) t ∧ C.AugForces f i (event J T E i a) (ZFSet.pair p b) t
  bookdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal, C.augForces_def J.book,
    def_event J ht he, event_mem J ht he]

/-- Read one record using the given pattern. -/
def Read (J : C.Iter f j) (s T H E i a z : ZFSet.{u}) :=
  ∃ p ∈ C.reservoir, ∃ t ∈ T, z = ZFSet.pair p t ∧ ∃ b ∈ patterns M.carrier C.κ C.B wide,
    b ⊆ s ∧ i ∈ insert j j ∧ a ∈ H ∧ ZFSet.pair (ZFSet.pair p b) t ∈ ZFSet.prod C.pairs T ∧
    Record J T E i a (ZFSet.pair (ZFSet.pair p b) t)

/-- A record at a letter gives exactly the supported pairs. -/
theorem read_iff (I : C.Iter f i) (J : C.Iter f j) (hi : i ⊆ j) (ha : a ∈ H) :
    Read J s T H E i a z ↔ ∃ p ∈ I.poset.P, ∃ t ∈ T,
      z = ZFSet.pair p t ∧ I.Supported s (event J T E i a) p t := by
  constructor
  · rintro ⟨p, -, t, ht, rfl, b, -, hbs, -, -, -, q, hq, w, hw, u, -, e, hf⟩
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨_, hq, _, ht, rfl, _, hw, hbs, I.augForces_iff.mp hf⟩
  rintro ⟨p, hp, t, ht, rfl, b, hb, hbs, hf⟩
  have hp' := I.sub_pairs (ZFSet.pair_mem_prod.mpr ⟨hp, hb⟩)
  have hi' := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset J.ord hi)
  exact ⟨_, (ZFSet.pair_mem_prod.mp hp').1, _, ht, rfl, _, (System.mem_poset.mp hb).1, hbs, hi', ha,
    ZFSet.pair_mem_prod.mpr ⟨hp', ht⟩, p, hp, b, hb, t, ht, rfl, I.augForces_iff.mpr hf⟩

/-- The read relation is first-order in any larger model containing the pattern. -/
theorem def_read (J : C.Iter f j) (hn : M.carrier ⊆ N) (hs : s ∈ N)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) :
    Definable3 N (Read J s T H E) := by
  have hv := MillerReflect.lift_def hn (insert_mem J.mem J.mem) hh
    (prod_mem C.pairs_mem ht) (def_record J ht he)
  have hu := hn (patterns_mem C.sys.coords C.sys.mem wide)
  have hr := hn C.reservoir_mem
  have ht' := hn ht
  unfold Read
  zfdef [hv]

end TopologyByExample.Forcing.CaptureWords
