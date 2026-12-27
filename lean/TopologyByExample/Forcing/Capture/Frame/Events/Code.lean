/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Extension
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names for subsets of a fixed domain

Use relations between conditions and points of the domain. Each column
is downward closed, so a witness remains a witness when strengthened.
This representation makes unions literal unions and avoids any choice
of antichains when forming complements or projecting to other posets.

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

/-- One condition witnesses the event at one point. -/
def At (E p t : ZFSet.{u}) : Prop := ZFSet.pair p t ∈ E

/-- Witnessing an event is definable. -/
theorem def_at : Definable3 V At := by unfold At; zfdef

/-- A name in open-set form. -/
structure Code (P : ForcingPoset V) (T E : ZFSet.{u}) : Prop where
  /-- The relation belongs to the model. -/
  mem : E ∈ V
  /-- It is on the product of the forcing and the parameter domain. -/
  sub : E ⊆ ZFSet.prod P.P T
  /-- Witnesses persist under strengthening. -/
  down : ∀ ⦃p q t⦄, P.Le q p → At E p t → At E q t

/-- The generic filter meets the specified column. -/
def Happens (E : ZFSet.{u}) (G : Set ZFSet.{u}) (t : ZFSet.{u}) : Prop :=
  ∃ p ∈ G, At E p t

/-- The interpretation. -/
def eval (T E : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Happens E G) T

/-- The interpretation of a relation belongs to the extension. -/
theorem eval_mem {P : ForcingPoset M.carrier} (hg : IsGeneric P G)
    (ht : T ∈ M.carrier) (he : E ∈ M.carrier) : eval T E G ∈ (M.extend P hg).carrier := by
  let W := M.extend P hg
  have hmw : M.carrier ⊆ W.carrier := subset_genericExtension P hg.one_mem
  have he' := hmw he
  have hv : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension P hg.toIsFilter
  have hd : Definable1 W.carrier (Happens E G) := by
    have h : Definable1 W.carrier fun t ↦ ∃ p ∈ genericSet P G, At E p t := by
      zfdef [def_at]
    exact h.of_iff fun _ _ ↦ by simp only [mem_genericSet hg.subset, Happens]
  exact sep_mem_of_definable hd (hmw ht)

/-- Interpretations can be defined uniformly in their codes. -/
theorem def_eval (ht : T ∈ W) (hg : IsFilter P G) (hv : genericSet P G ∈ W) :
    Definable2 W fun Y E ↦ Y = eval T E G := by
  have h : Definable2 W fun Y E ↦ Y ⊆ T ∧ ∀ t ∈ T, t ∈ Y ↔ ∃ p ∈ genericSet P G, At E p t := by
    zfdef [def_at]
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [mem_genericSet hg.subset]
  constructor
  · rintro ⟨hs, he⟩
    ext t
    rw [eval, ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨hs h, (he _ (hs h)).mp h⟩, fun h ↦ (he _ h.1).mpr h.2⟩
  · intro e
    rw [e]
    exact ⟨ZFSet.sep_subset, fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩

namespace Code

/-- Both arguments of a positive instance are in the specified sets. -/
theorem parts (h : Code P T E) (ha : At E p t) : p ∈ P.P ∧ t ∈ T :=
  ZFSet.pair_mem_prod.mp (h.sub ha)

/-- The domain condition is automatic. -/
theorem eval_iff (h : Code P T E) : t ∈ eval T E G ↔ Happens E G t :=
  ZFSet.mem_sep.trans ⟨And.right, fun he ↦ ⟨by
    obtain ⟨_, _, ha⟩ := he
    exact (h.parts ha).2, he⟩⟩

/-- Combine witnesses in the same generic filter. -/
theorem meet (h : Code P T E) (hg : IsFilter P G) (hp : p ∈ G) (he : Happens E G t) :
    ∃ q ∈ G, P.Le q p ∧ At E q t := by
  obtain ⟨r, hr, ha⟩ := he
  obtain ⟨q, hq, hqp, hqr⟩ := hg.directed hp hr
  exact ⟨_, hq, hqp, h.down hqr ha⟩

/-- A definable open predicate gives a code. -/
theorem of_pred {R : ZFSet.{u} → ZFSet.{u} → Prop} (ht : T ∈ V) (hd : Definable2 V R)
    (ho : ∀ p ∈ P.P, ∀ q ∈ P.P, P.Le q p → ∀ t ∈ T, R p t → R q t) :
    Code P T (ZFSet.pairSep R P.P T) := by
  refine ⟨pairSep_mem hd P.P_mem ht, Filling.pairSep_subset, fun p q t h he ↦ ?_⟩
  obtain ⟨hp, ht, hr⟩ := pair_mem_pairSep.mp he
  exact pair_mem_pairSep.mpr ⟨h.mem_left, ht, ho _ hp _ h.mem_left h _ ht hr⟩

/-- The union of an internal family of open codes is open. -/
theorem union (hd : D ∈ V) (hc : ∀ E ∈ D, Code P T E) : Code P T (ZFSet.sUnion D) := by
  refine ⟨sUnion_mem hd, fun z hz ↦ ?_, fun p q t h he ↦ ?_⟩
  · obtain ⟨E, hE, he⟩ := ZFSet.mem_sUnion.mp hz
    exact (hc _ hE).sub he
  obtain ⟨E, hE, he⟩ := ZFSet.mem_sUnion.mp he
  exact ZFSet.mem_sUnion.mpr ⟨E, hE, (hc _ hE).down h he⟩

end Code

/-- A union holds exactly when a member holds. -/
theorem happens_union : Happens (ZFSet.sUnion D) G t ↔ ∃ E ∈ D, Happens E G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨E, he, ha⟩ := ZFSet.mem_sUnion.mp h
    exact ⟨_, he, _, hp, ha⟩
  · rintro ⟨E, he, p, hp, ha⟩
    exact ⟨_, hp, ZFSet.mem_sUnion.mpr ⟨E, he, ha⟩⟩

end TopologyByExample.Forcing.CaptureEvents
