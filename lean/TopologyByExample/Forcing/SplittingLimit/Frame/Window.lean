/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Events

/-!
# Which extensions are available for a search step

For each box the search can move to specified conditions. Availability of a test means
that outside a small set of boxes some such condition passes the test. With a singleton
set of boxes and the trivial ideal, availability means existence of a suitable extension.
In the point forcing, the small sets are instead given by a maximal ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K p q U B C n D g : ZFSet.{u}}

/-- A downward closed test in the submodel. -/
structure Test (P : ForcingPoset V) (K D : ZFSet.{u}) : Prop where
  mem : D ∈ K
  sub : D ⊆ P.P
  down : ∀ p ∈ D, ∀ q, P.Le q p → q ∈ D

theorem Hit.mono (hh : Hit P H J R U p) (hle : P.Le q p) : Hit P H J R U q := by
  obtain ⟨i, hi, hv, hf⟩ := hh
  exact ⟨i, hi, hv.mono hle, hf.mono hle⟩

theorem Large.mono (hh : Large P H J R U n p) (hle : P.Le q p) : Large P H J R U n q := by
  obtain ⟨f, hf, hs⟩ := hh
  refine ⟨f, hf, fun m hm ↦ ?_⟩
  obtain ⟨i, hi, hi', hv, hu, ht, ha⟩ := hs m hm
  exact ⟨i, hi, hi', hv.mono hle, hu.mono hle,
    ht.imp (fun h ↦ h.mono hle) (fun h ↦ h.mono hle),
    fun l hl j hj hn hj' ↦ (ha l hl j hj hn hj').mono hle⟩

theorem Group.mono (hh : Group P H J R C p) (hle : P.Le q p) : Group P H J R C q := by
  obtain ⟨j, hj, k, hk, hr, hm, hh⟩ := hh
  exact ⟨j, hj, k, hk, hr, hm.mono hle, hh⟩

/-- The boxes, small sets of boxes and allowed moves at a given state. -/
structure Window (P : ForcingPoset V) where
  /-- The boxes. -/
  boxes : ZFSet.{u}
  /-- The family of negligible sets. -/
  small : ZFSet.{u}
  /-- The relation between a box and conditions attainable inside the box. -/
  moves : ZFSet.{u}

namespace Window

variable (w : Window P)

/-- The submodel contains the parameters of the allowed moves. -/
structure Internal (K : ZFSet.{u}) : Prop where
  boxes : w.boxes ∈ K
  small : w.small ∈ K
  moves : w.moves ∈ K

/-- A condition passing the test can be attained outside a negligible set of boxes. -/
def Available (E : ZFSet.{u} → Prop) :=
  ∃ O ∈ w.small, ∀ b ∈ w.boxes, b ∉ O → ∃ r ∈ P.P, ZFSet.pair b r ∈ w.moves ∧ E r

/-- The trace meets the test exactly in the case of availability. -/
def Decided (D g : ZFSet.{u}) : Prop :=
  w.Available (· ∈ D) ↔ ∃ p ∈ g, p ∈ D

/-- Every cylinder meeting the plate can be hit by a valid row. -/
def CanHit (H J R j : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V (aleph1In V), ZFSet.pair j U ∈ contacts V H J →
    w.Available (Hit P H J R U)

/-- Every finite family of cylinders meeting the plate can be hit by one selected plate. -/
def CanGroup (H J R j : ZFSet.{u}) : Prop :=
  ∀ C ∈ finSubsetsIn V (basic V (aleph1In V)), (∀ U ∈ C, ZFSet.pair j U ∈ contacts V H J) →
    w.Available (Group P H J R C)

/-- The two availability hypotheses used by the local search. -/
structure Visible (H J R : ZFSet.{u}) : Prop where
  point : ∀ B ∈ basic V (aleph1In V), (∀ n ∈ ZFSet.omega, w.Available (Large P H J R B n)) →
    ∃ j ∈ J, w.CanHit H J R j ∧ Meets V H j B
  plate : ∀ B ∈ basic V (aleph1In V), w.Available (Group P H J R {B}) →
    ∃ j ∈ J, w.CanGroup H J R j ∧ Meets V H j B

theorem available_sep {E : ZFSet.{u} → Prop} :
    w.Available (· ∈ ZFSet.sep E P.P) ↔ w.Available E := by
  constructor
  · rintro ⟨O, ho, h⟩
    refine ⟨O, ho, fun b hb hb' ↦ ?_⟩
    obtain ⟨r, hr, hr', he⟩ := h b hb hb'
    exact ⟨r, hr, hr', (ZFSet.mem_sep.mp he).2⟩
  rintro ⟨O, ho, h⟩
  refine ⟨O, ho, fun b hb hb' ↦ ?_⟩
  obtain ⟨r, hr, hr', he⟩ := h b hb hb'
  exact ⟨r, hr, hr', ZFSet.mem_sep.mpr ⟨hr, he⟩⟩

variable {w} (h : Frame H J P R θ K) (hw : w.Internal K)
include h hw

theorem Internal.hits : ZFSet.sep (w.CanHit H J R) J ∈ K := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have h₃ := BTerm.var h.nonempty 3
  exact sep_mem_model h.model h.plates (.ball (.const h.opens)
    (.imp (.pairMem h₁ h₀ (.const h.contact))
      (.bex (.const hw.small) (.ball (.const hw.boxes) (.imp (.not (.mem h₀ h₁))
        (.bex (.const h.conditions) (.and (.pairMem h₁ h₀ (.const hw.moves)) (h.hit h₃ h₀))))))))

theorem Internal.groups : ZFSet.sep (w.CanGroup H J R) J ∈ K := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have h₂ := BTerm.var h.nonempty 2
  have h₃ := BTerm.var h.nonempty 3
  exact sep_mem_model h.model h.plates (.ball (.const h.lists)
    (.imp (.ball h₀ (.pairMem h₂ h₀ (.const h.contact)))
      (.bex (.const hw.small) (.ball (.const hw.boxes) (.imp (.not (.mem h₀ h₁))
        (.bex (.const h.conditions) (.and (.pairMem h₁ h₀ (.const hw.moves))
          (h.group h₃ h₀))))))))

end Window

end TopologyByExample.Forcing.SplittingLimit.Frame
