/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Sequence

/-!
# Schedules of dense duties

A definable, countably indexed family of dense requirements gives an
internal schedule for the fusion lemma. Schedules may be combined.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {Q N : ZFSet.{u}}

/-- An internal countable family of dense sets of pairs. -/
structure Schedule (V : Set ZFSet.{u}) [TransitiveModel V] (N X D : ZFSet.{u}) : Prop where
  mem : D ∈ V
  count : IsCountableIn V D
  dense : ∀ d ∈ D, Dense V N X d

/-- Schedules can be combined. -/
theorem Schedule.union (h : Schedule V N X D) (h' : Schedule V N X E) :
    Schedule V N X (D ∪ E) :=
  ⟨union_mem h.mem h'.mem, isCountableIn_union h.mem h'.mem h.count h'.count,
    fun d hd ↦ (ZFSet.mem_union.mp hd).elim (h.dense d) (h'.dense d)⟩

/-- A run satisfies the duties of every subschedule. -/
theorem Run.restrict (h : Run V N X D p B Q) (hs : E ⊆ D) : Run V N X E p B Q :=
  ⟨h.mem, h.sub, h.start, h.directed, h.protects, fun _ he ↦ h.visits _ (hs he)⟩

/-- Every schedule admits a run, even when empty. -/
theorem Schedule.run (h : Schedule V N X D) (hn : N ∈ V) (hx : X ∈ V)
    (hp : p ∈ N) (hb : B ∈ b3FinSubsetsIn V X) (hc : Clear p B) :
    ∃ Q, Run V N X D p B Q := by
  have hs := stages_mem hn hx
  have hd : ∀ d ∈ insert (stages V N X) D, Dense V N X d := by
    intro d hd
    rcases ZFSet.mem_insert_iff.mp hd with rfl | hd
    · exact fun p hp B hb hc ↦ ⟨_, hp, hc.refl, _, hb, fun _ h ↦ h, hc,
        pair_mem_sep.mpr ⟨hp, hb, hc⟩⟩
    exact h.dense _ hd
  obtain ⟨Q, hQ⟩ := CaptureMarks.run hn hx (insert_mem hs h.mem)
    (isCountableIn_insert hs h.mem h.count) (ZFSet.mem_insert _ _) hp hb hc hd
  exact ⟨_, hQ.restrict fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩

/-- A duty is met cofinally while its finite protection holds globally. -/
def Visited (V : Set ZFSet.{u}) [TransitiveModel V] (X Q : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ a ∈ Q, ∃ q ∈ Q, Further q a ∧
    ∃ C ∈ b3FinSubsetsIn V X, R q C ∧ ∀ r ∈ Q, Clear r C

/-- Construct a schedule from a countably indexed family of requirements. -/
theorem schedule (hn : N ∈ V) (hx : X ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable3 V R)
    (ht : ∀ i ∈ I, ∀ p ∈ N, ∀ B ∈ b3FinSubsetsIn V X, Clear p B →
      ∃ q ∈ N, Further q p ∧ ∃ C ∈ b3FinSubsetsIn V X, B ⊆ C ∧ Clear q C ∧ R i q C) :
    ∃ D, Schedule V N X D ∧
      ∀ ⦃p B Q⦄, Run V N X D p B Q → ∀ i ∈ I, Visited V X Q (R i) := by
  have hf := b3FinSubsetsIn_mem hx
  let T (i d : ZFSet.{u}) := ∀ p ∈ N, ∀ B ∈ b3FinSubsetsIn V X,
    ZFSet.pair p B ∈ d ↔ R i p B
  have hd : Definable2 V T := by unfold T; zfdef [hr]
  obtain ⟨f, hfv, hff, hf'⟩ := exists_selector_of_definable hi
    (powersetIn_mem (prod_mem hn hf)) hd fun i hi' ↦ by
      have hiv := trans hi hi'
      have hr' : Definable2 V (R i) := by zfdef [hr]
      exact ⟨_, (mem_powersetIn (prod_mem hn hf)).mpr
        ⟨pairSep_mem hr' hn hf, Filling.pairSep_subset⟩,
        fun p hp B hb ↦ ⟨fun h ↦ (pair_mem_sep.mp h).2.2, fun h ↦
          pair_mem_sep.mpr ⟨hp, hb, h⟩⟩⟩
  refine ⟨_, ⟨ran_mem hfv, CaptureVertices.countable_range hi hc hfv hff, ?_⟩, ?_⟩
  · intro d hd
    obtain ⟨i, h⟩ := mem_ran.mp hd
    have hi' := (ZFSet.pair_mem_prod.mp (hff.1 h)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hff) h]
    intro p hp B hb hh
    obtain ⟨q, hq, hqp, C, hC, hs, hq', h⟩ := ht _ hi' p hp B hb hh
    exact ⟨_, hq, hqp, _, hC, hs, hq', (hf' i hi' q hq C hC).mpr h⟩
  intro p B Q hQ i hi' a ha
  obtain ⟨q, hq, hqa, C, hC, hd, hh⟩ :=
    hQ.visits _ (mem_ran.mpr ⟨_, CaptureVertices.graph hff hi'⟩) a ha
  exact ⟨_, hq, hqa, _, hC, (hf' i hi' q (hQ.sub hq) C hC).mp hd, hh⟩

end TopologyByExample.Forcing.CaptureMarks
