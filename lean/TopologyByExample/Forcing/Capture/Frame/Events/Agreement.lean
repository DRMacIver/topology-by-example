/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Represent

/-!
# Local equality of interpretations

Inclusion of two open-coded sets in a generic extension is witnessed
on one cone of the filter. This permits making a fixed choice of code
on each piece of a ground antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}
variable {P : ForcingPoset V} {G : Set ZFSet.{u}}

/-- Below the given condition, the first code implies the second. -/
def Implies (P : ForcingPoset V) (T E F p : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ∀ t ∈ T, At E q t → Forces P F q t

/-- Equality of the two codes throughout a cone. -/
def Same (P : ForcingPoset V) (T E F p : ZFSet.{u}) : Prop :=
  Implies P T E F p ∧ Implies P T F E p

/-- Equality throughout a cone is first-order. -/
theorem def_same (P : ForcingPoset V) (ht : T ∈ V) : Definable3 V (Same P T) := by
  have hp := P.P_mem
  unfold Same Implies
  zfdef [definable_le P, def_at, def_forces P]

/-- Implication persists at stronger conditions. -/
theorem Implies.mono (h : Implies P T E F p) (hle : P.Le q p) : Implies P T E F q :=
  fun _ hr hrq ↦ h _ hr (hrq.trans hle)

/-- Equality persists at stronger conditions. -/
theorem Same.mono (h : Same P T E F p) (hle : P.Le q p) : Same P T E F q :=
  ⟨Implies.mono h.1 hle, Implies.mono h.2 hle⟩

/-- The implication yields inclusion in every extension through the cone. -/
theorem Implies.subset (h : Implies P T E F p) (ht : T ∈ V) (he : Code P T E)
    (hf : F ∈ V) (hg : IsGeneric P G) (hp : p ∈ G) : eval T E G ⊆ eval T F G := by
  intro t hte
  obtain ⟨ht', hh⟩ := ZFSet.mem_sep.mp hte
  obtain ⟨q, hq, hqp, ha⟩ := he.meet hg.toIsFilter hp hh
  exact ZFSet.mem_sep.mpr ⟨ht', (h _ (hg.subset hq) hqp _ ht' ha).truth hf (trans ht ht') hg hq⟩

/-- On the cone the interpretations agree. -/
theorem Same.eq (h : Same P T E F p) (ht : T ∈ V) (he : Code P T E)
    (hf : Code P T F) (hg : IsGeneric P G) (hp : p ∈ G) : eval T E G = eval T F G :=
  ZFSet.ext fun _ ↦ ⟨fun ha ↦ Implies.subset h.1 ht he hf.mem hg hp ha,
    fun ha ↦ Implies.subset h.2 ht hf he.mem hg hp ha⟩

/-- Inclusion in a generic extension is forced throughout a cone. -/
theorem implies_of_subset (ht : T ∈ V) (he : Code P T E) (hf : Code P T F)
    (hg : IsGeneric P G) (hs : eval T E G ⊆ eval T F G) : ∃ p ∈ G, Implies P T E F p := by
  have hp := P.P_mem
  have hev := he.mem
  have hfv := hf.mem
  have hd : Definable1 V fun p ↦ Implies P T E F p ∨ ∃ t ∈ T, At E p t ∧ Refutes P F p t := by
    unfold Implies
    zfdef [definable_le P, def_at, def_forces P, def_refutes P]
  obtain ⟨p, hp, h | ⟨t, _, ha, hr⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
    fun q hq _ ↦ by
      by_cases h : Implies P T E F q
      · exact ⟨_, hq, .refl hq, .inl h⟩
      unfold Implies at h
      push Not at h
      obtain ⟨r, _, hrq, t, ht, ha, hn⟩ := h
      obtain ⟨u, hu, hur, h⟩ := refute_of_not hn
      exact ⟨_, hu, hur.trans hrq, .inr ⟨_, ht, he.down hur ha, h⟩⟩
  · exact ⟨_, hp, h⟩
  exact (hr.false hf hg.toIsFilter hp (hf.eval_iff.mp (hs (he.eval_iff.mpr ⟨_, hp, ha⟩)))).elim

/-- Equality in the extension is witnessed locally. -/
theorem same_of_eq (ht : T ∈ V) (he : Code P T E) (hf : Code P T F)
    (hg : IsGeneric P G) (hs : eval T E G = eval T F G) : ∃ p ∈ G, Same P T E F p := by
  obtain ⟨p, hp, h⟩ := implies_of_subset ht he hf hg (by rw [hs])
  obtain ⟨q, hq, h'⟩ := implies_of_subset ht hf he hg (by rw [hs])
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  exact ⟨_, hr, h.mono hrp, h'.mono hrq⟩

/-- A condition forcing the event is independent of the chosen representative. -/
theorem Same.forces (h : Same P T E F p) (ht : t ∈ T) :
    Forces P E p t ↔ Forces P F p t := by
  suffices hl : ∀ {E F}, Implies P T E F p → Forces P E p t → Forces P F p t from
    ⟨hl h.1, hl h.2⟩
  intro E F he hf q hq hqp
  obtain ⟨r, hr, hrq, ha⟩ := hf _ hq hqp
  obtain ⟨u, hu, hur, hh⟩ := he _ hr (hrq.trans hqp) _ ht ha _ hr (.refl hr)
  exact ⟨_, hu, hur.trans hrq, hh⟩

end TopologyByExample.Forcing.CaptureEvents
