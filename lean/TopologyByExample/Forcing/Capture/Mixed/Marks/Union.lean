/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Label
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Pool
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Sequence

/-!
# Uniting a series of marked conditions

Countability and the antichain requirement survive a directed union.
For validity it remains to protect each acquired promise. This is
precisely the purpose of the reservations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CapturePatterns (dom_countable ran_countable)
variable {N Q : ZFSet.{u}}

/-- All marks in the series. -/
def marks (Q : ZFSet.{u}) := ZFSet.sUnion (dom (ran Q))

/-- All promises in the series. -/
def pledges (Q : ZFSet.{u}) := ZFSet.sUnion (ran (ran Q))

/-- A series of conditions directed by strengthening. -/
structure Series (P : ForcingPoset V) (A Q : ZFSet.{u}) : Prop where
  mem : Q ∈ V
  small : IsCountableIn V Q
  sub : Q ⊆ conditions P A
  directed : ∀ a ∈ Q, ∀ b ∈ Q, ∃ c ∈ Q, Further c a ∧ Further c b

/-- A run over a pool gives a series. -/
theorem Run.series (h : Run V N X D p B Q) (hn : Pool P A K N δ) : Series P A Q :=
  ⟨h.mem, isCountableIn_of_subset h.mem hn.mem h.sub hn.count, fun _ hq ↦ hn.sub (h.sub hq),
    h.directed⟩

/-- Both parts of any condition are included in the union. -/
theorem includes (hp : pack P A a F ∈ Q) : a ⊆ marks Q ∧ F ⊆ pledges Q :=
  ⟨fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨a, mem_dom.mpr ⟨F, mem_ran.mpr ⟨_, hp⟩⟩, h⟩,
    fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨F, mem_ran.mpr ⟨a, mem_ran.mpr ⟨_, hp⟩⟩, h⟩⟩

namespace Series

variable (h : Series P A Q)
include h

/-- The marks in the union come from actual conditions of the series. -/
theorem mark (hc : c ∈ marks Q) : ∃ a F, pack P A a F ∈ Q ∧ c ∈ a := by
  obtain ⟨a, ha, hc⟩ := ZFSet.mem_sUnion.mp hc
  obtain ⟨F, hf⟩ := mem_dom.mp ha
  obtain ⟨z, hz⟩ := mem_ran.mp hf
  obtain ⟨_, _, he⟩ := unpack (h.sub hz)
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ⟨a, F, hz, hc⟩

/-- The promises in the union come from actual conditions of the series. -/
theorem pledge (hz : Z ∈ pledges Q) : ∃ a F, pack P A a F ∈ Q ∧ Z ∈ F := by
  obtain ⟨F, hf, hz⟩ := ZFSet.mem_sUnion.mp hz
  obtain ⟨a, ha⟩ := mem_ran.mp hf
  obtain ⟨z, hz'⟩ := mem_ran.mp ha
  obtain ⟨_, _, he⟩ := unpack (h.sub hz')
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ⟨a, F, hz', hz⟩

/-- A protection for the entire series holds for its union. -/
theorem free (hc : ∀ q ∈ Q, Clear q B) : Free B (marks Q) := by
  intro d hd c he
  obtain ⟨a, F, hp, he⟩ := h.mark he
  exact clear_pack.mp (hc _ hp) d hd c he

/-- The union of the marks is countable. -/
theorem marks_small (ha : A ∈ V) : IsCountableIn V (marks Q) := by
  have hc := ran_countable h.mem h.small
  refine isCountableIn_sUnion_of_isCountableIn (dom_mem (ran_mem h.mem))
    (dom_countable (ran_mem h.mem) hc) ?_
  intro a ha'
  obtain ⟨F, hf⟩ := mem_dom.mp ha'
  obtain ⟨z, hz⟩ := mem_ran.mp hf
  obtain ⟨_, _, he⟩ := unpack (h.sub hz)
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ((pack_mem ha).mp (h.sub hz)).small

/-- The union of the promises is countable. -/
theorem pledges_small (ha : A ∈ V) : IsCountableIn V (pledges Q) := by
  have hc := ran_countable h.mem h.small
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem (ran_mem h.mem))
    (ran_countable (ran_mem h.mem) hc) ?_
  intro F hf
  obtain ⟨a, ha'⟩ := mem_ran.mp hf
  obtain ⟨z, hz⟩ := mem_ran.mp ha'
  obtain ⟨_, _, he⟩ := unpack (h.sub hz)
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
  exact ((pack_mem ha).mp (h.sub hz)).countable

/-- The union of the marks is still an antichain in each tree. -/
theorem apart (ha : A ∈ V) : Apart (marks Q) := by
  intro c hc d hd
  obtain ⟨a, F, hp, hc⟩ := h.mark hc
  obtain ⟨b, H, hq, hd⟩ := h.mark hd
  obtain ⟨r, hr, hrp, hrq⟩ := h.directed _ hp _ hq
  obtain ⟨e, I, rfl⟩ := unpack (h.sub hr)
  exact ((pack_mem ha).mp (h.sub hr)).apart _ ((further_iff.mp hrp).1 hc)
    _ ((further_iff.mp hrq).1 hd)

/-- If the union has room at a common height, it is a condition. -/
theorem combine (ha : A ∈ V) (hδ : δ ∈ aleph1In V)
    (hb : Bound (marks Q) δ) (hr : ∀ Z ∈ pledges Q, Room P Z (marks Q) δ) :
    Condition P A (marks Q) (pledges Q) := by
  refine ⟨⟨?_, h.apart ha, ?_, _, hδ, hb, hr⟩, sUnion_mem (dom_mem (ran_mem h.mem)),
    ?_, h.marks_small ha, sUnion_mem (ran_mem (ran_mem h.mem)), ?_, h.pledges_small ha⟩
  · intro c hc
    obtain ⟨_, _, hp, he⟩ := h.mark hc
    exact ((pack_mem ha).mp (h.sub hp)).within _ he
  · intro c hc
    obtain ⟨_, _, hp, he⟩ := h.mark hc
    obtain ⟨Z, hz, hh⟩ := ((pack_mem ha).mp (h.sub hp)).watches _ he
    exact ⟨_, (includes hp).2 hz, hh⟩
  · intro c hc
    obtain ⟨_, _, hp, he⟩ := h.mark hc
    exact ((pack_mem ha).mp (h.sub hp)).nodes he
  · intro Z hz
    obtain ⟨_, _, hp, he⟩ := h.pledge hz
    exact ((pack_mem ha).mp (h.sub hp)).promises he

/-- The union condition extends each member of the series. -/
theorem le {ha : A ∈ V} (hm : Condition P A (marks Q) (pledges Q)) (hp : p ∈ Q) :
    (poset P ha).Le (pack P A (marks Q) (pledges Q)) p := by
  obtain ⟨a, F, rfl⟩ := unpack (h.sub hp)
  exact pack_le.mpr ⟨hm, (pack_mem ha).mp (h.sub hp), includes hp⟩

end Series

end TopologyByExample.Forcing.CaptureMarks
