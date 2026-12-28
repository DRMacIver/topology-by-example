/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Below.Basic
public import TopologyByExample.Forcing.Boolean.Point
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Ground events in the Boolean completion

`P.event hD` is the value of meeting a ground set of conditions. No openness
or antichain hypothesis is required. A definable predicate on conditions
gives the same kind of value via `P.test`. Conversely every value is the
event of meeting one antichain, countable in the ground model for ccc orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {D p : ZFSet.{u}} {G : Set ZFSet.{u}} {R : ZFSet.{u} → Prop}

namespace ForcingPoset

/-- Boolean value of the event that a generic filter meets `D`. -/
def event (P : ForcingPoset V) (hD : D ∈ V) : P.completion :=
  ⟨P.generatedValue D, P.generatedValue_mem hD⟩

/-- Boolean value of the event that some condition in the filter satisfies `R`. -/
def test (P : ForcingPoset V) (hr : Definable1 V R) : P.completion :=
  P.event (sep_mem_of_definable hr P.P_mem)

theorem event_le_iff (hD : D ∈ V) (hs : D ⊆ P.P) (a : P.completion) :
    P.event hD ≤ a ↔ ∀ p ∈ D, ∀ hp : p ∈ P.P, P.atCondition hp ≤ a := by
  simp only [atCondition_le_iff]
  exact (generatedValue_le_iff (a := a.val) hs).trans
    ⟨fun h _ hd _ ↦ h hd, fun h p hd ↦ h p hd (hs hd)⟩

theorem atCondition_le_event_iff (hp : p ∈ P.P) (hD : D ∈ V) :
    P.atCondition hp ≤ P.event hD ↔
      ∀ q ∈ P.P, P.Le q p → ∃ r ∈ D, P.Compat q r := by
  rw [atCondition_le_iff, event, openCode_generatedValue, mem_hull, and_iff_right hp]

theorem atCondition_le_test_iff (hp : p ∈ P.P) (hr : Definable1 V R)
    (down : ∀ {p q}, P.Le q p → R p → R q) :
    P.atCondition hp ≤ P.test hr ↔ ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ R r := by
  rw [test, atCondition_le_event_iff]
  refine forall_congr' fun q ↦ forall_congr' fun hq ↦ forall_congr' fun hqp ↦ ?_
  constructor
  · rintro ⟨s, hs, r, h, hrq, hrs⟩
    exact ⟨r, h, hrq, down hrs (ZFSet.mem_sep.mp hs).2⟩
  · rintro ⟨r, h, hrq, hr⟩
    exact ⟨r, ZFSet.mem_sep.mpr ⟨h, hr⟩, r, h, hrq, .refl h⟩

theorem exists_event_antichain (a : P.completion) :
    ∃ A, ∃ ha : A ∈ V, P.IsAntichain A ∧ P.event ha = a := by
  obtain ⟨A, hA, hs, hd⟩ :=
    exists_max_antichain_in_subset P (mem_completion.mp a.property) (openCode_subset _)
  obtain ⟨ha, hanti⟩ := (mem_antichainsIn P).mp hA
  refine ⟨_, ha, hanti, le_antisymm ((generatedValue_le_iff hanti.1).mpr hs) ?_⟩
  refine openCode_subset_iff.mp fun p hp ↦ ?_
  exact (atCondition_le_iff (openCode_subset _ hp) _).mp
    ((atCondition_le_event_iff _ ha).mpr fun q _ h ↦ hd q (openCode_down hp h))

theorem exists_countable_event (hc : HasCCC V P) (a : P.completion) :
    ∃ A, ∃ ha : A ∈ V, P.IsAntichain A ∧ IsCountableIn V A ∧ P.event ha = a := by
  obtain ⟨A, ha, hs, he⟩ := exists_event_antichain a
  exact ⟨A, ha, hs, hc A ha hs, he⟩

/-- Test equality just on the canonical dense set of principal values. -/
theorem eq_iff_atCondition {a b : P.completion} :
    a = b ↔ ∀ p, ∀ hp : p ∈ P.P, P.atCondition hp ≤ a ↔ P.atCondition hp ≤ b := by
  refine ⟨by rintro rfl _ _; rfl, fun h ↦ ?_⟩
  refine Subtype.ext (P.openCode_injective (ZFSet.ext fun p ↦ ?_))
  by_cases hp : p ∈ P.P
  · simpa only [atCondition_le_iff] using h p hp
  exact iff_of_false (fun he ↦ hp (openCode_subset _ he)) (fun he ↦ hp (openCode_subset _ he))

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {ι : Type*}
  {f : ι → Q.completion} {b : Q.completion}

/-- A value evaluated by existential quantification is a join. This does
not assume external completeness of the ground algebra. -/
theorem isLUB_of_point (h : ∀ G (hg : IsGeneric Q G), hg.point b ↔ ∃ i, hg.point (f i)) :
    IsLUB (Set.range f) b := by
  constructor
  · rintro _ ⟨i, rfl⟩
    exact le_iff_point.mpr fun G hg he ↦ (h G hg).mpr ⟨i, he⟩
  intro c hc
  refine le_iff_point.mpr fun G hg he ↦ ?_
  obtain ⟨i, hi⟩ := (h G hg).mp he
  exact le_iff_point.mp (hc (Set.mem_range_self i)) G hg hi

/-- The universal counterpart of `isLUB_of_point`. -/
theorem isGLB_of_point (h : ∀ G (hg : IsGeneric Q G), hg.point b ↔ ∀ i, hg.point (f i)) :
    IsGLB (Set.range f) b := by
  constructor
  · rintro _ ⟨i, rfl⟩
    exact le_iff_point.mpr fun G hg he ↦ (h G hg).mp he i
  intro c hc
  exact le_iff_point.mpr fun G hg he ↦
    (h G hg).mpr fun i ↦ le_iff_point.mp (hc (Set.mem_range_self i)) G hg he

end ForcingPoset

@[forcing_simps]
theorem IsGeneric.point_event (hg : IsGeneric P G) (hD : D ∈ V) :
    hg.point (P.event hD) ↔ ∃ p ∈ G, p ∈ D :=
  hg.hits_generated hD

@[forcing_simps]
theorem IsGeneric.point_test (hg : IsGeneric P G) (hr : Definable1 V R) :
    hg.point (P.test hr) ↔ ∃ p ∈ G, R p := by
  rw [ForcingPoset.test, hg.point_event]
  exact exists_congr fun p ↦ and_congr_right fun hp ↦
    ZFSet.mem_sep.trans (and_iff_right (hg.subset hp))

theorem HasCCC.below (hc : HasCCC V P) (hp : p ∈ P.P) : HasCCC V (P.below hp) := by
  intro A ha hs
  have h := fun {q} (hq : q ∈ A) ↦ (ForcingPoset.mem_below hp).mp (hs.1 hq)
  exact hc _ ha ⟨fun _ hq ↦ (h hq).mem_left, fun q hq r hr hne he ↦
    hs.2 q hq r hr hne ((ForcingPoset.below_compat hp (h hq) (h hr)).mpr he)⟩

end TopologyByExample.Forcing
