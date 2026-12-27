/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Step
public import TopologyByExample.Forcing.Boolean.RegularOpen
public import TopologyByExample.Forcing.Cichon.Preparation.Layout

/-!
# Recursion for a system of Boolean-valued orders

An instruction at i receives the preorder on the dependencies of i. Recursing on
preorders rather than raw relations lets each instruction use the full Boolean
completion at once. Each restriction has the same conditions up to equivalence
as the corresponding subiteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation

variable {I : Type u} {L : Type v} [Zero L] {d : Layout I}

/-- A Boolean order on the labels, parameterised by the preceding forcing. -/
abbrev Instruction (I : Type u) (L : Type v) [Zero L] :=
  ∀ [Preorder (Assignment I L)], Step L (RO (Assignment I L))

/-- One instruction per stage with a prescribed dependency relation. -/
structure Engine (d : Layout I) (L : Type v) [Zero L] where
  /-- At each stage use the completion of the order on preceding coordinates. -/
  program : I → Instruction I L

namespace Engine

variable (E : Engine d L)

/-- Compare first on all predecessors, then at a stage. -/
@[instance_reducible] def combine (s : Window d)
    (ord : ∀ i ∈ s, Preorder (Assignment I L)) : Preorder (Assignment I L) where
  le p q := ∀ i, ∀ h : i ∈ s, by
    letI := ord i h
    exact p ≤ q ∧ p ∈ (E.program i).rel (p i) (q i)
  le_refl p i h := by
    let := ord i h
    refine ⟨le_rfl, ?_⟩
    change p ∈ (E.program i).rel (p i) (p i)
    rw [Step.refl]
    exact RO.mem_top _
  le_trans p q r hp hq i h := by
    let := ord i h
    obtain ⟨hp₁, hp₂⟩ := hp i h
    obtain ⟨hq₁, hq₂⟩ := hq i h
    exact ⟨le_trans hp₁ hq₁, RO.le_iff.mp ((E.program i).trans (p i) (q i) (r i))
      (RO.mem_inf.mpr ⟨hp₂, RO.mem_of_le hp₁ hq₂⟩)⟩

/-- The preorder recursively built at the predecessors of a stage. -/
@[instance_reducible] def history (i : I) : Preorder (Assignment I L) :=
  d.wf.fix (C := fun _ => Preorder (Assignment I L))
    (fun j earlier => E.combine (d.before j) earlier) i

/-- The preorder using the instructions at the given dependency-closed set. -/
@[instance_reducible] def order (s : Window d) : Preorder (Assignment I L) :=
  E.combine s fun i _ => E.history i

private theorem history_eq (i : I) : E.history i = E.order (d.before i) := by
  unfold history
  rw [WellFounded.fix_eq]
  rfl

/-- The condition type at a window. Its order ignores labels outside that window. -/
def Pos (_E : Engine d L) (_s : Window d) := Assignment I L

instance (s : Window d) : Preorder (E.Pos s) := E.order s
instance (s : Window d) : Inhabited (E.Pos s) := ⟨(0 : Assignment I L)⟩

/-- The same finite assignment viewed as a condition on a window. -/
def asPos (s : Window d) (p : Assignment I L) : E.Pos s := p

/-- The extension relation restricted to a window. -/
def Le (s : Window d) (p q : Assignment I L) : Prop := E.asPos s p ≤ E.asPos s q

/-- The Boolean order actually used at a coordinate. -/
def atStep (i : I) : Step L (RO (E.Pos (d.before i))) :=
  @E.program i (E.order (d.before i))

variable {E} {s t : Window d} {p q r : Assignment I L}

theorem Le.refl (s : Window d) (p : Assignment I L) : E.Le s p p := le_rfl

theorem Le.trans (hp : E.Le s p q) (hq : E.Le s q r) : E.Le s p r := le_trans hp hq

theorem Le.mono (hp : E.Le t p q) (h : s ≤ t) : E.Le s p q :=
  fun i hi => hp i (h hi)

theorem Le.test (hp : E.Le s p q) {i : I} (hi : i ∈ s) :
    E.asPos (d.before i) p ∈ (E.atStep i).rel (p i) (q i) := by
  have h : letI := E.history i
           p ∈ (E.program i).rel (p i) (q i) := (hp i hi).2
  rw [E.history_eq] at h
  exact h

theorem le_of_test
    (h : ∀ i ∈ s, E.asPos (d.before i) p ∈ (E.atStep i).rel (p i) (q i)) : E.Le s p q := by
  have aux (i : I) (hi : i ∈ s) :
      letI := E.history i; p ≤ q ∧ p ∈ (E.program i).rel (p i) (q i) := by
    induction i using d.wf.induction with
    | h i ih =>
      rw [E.history_eq]
      exact ⟨fun j hj => ih j hj (s.down hi hj), h i hi⟩
  exact fun i hi => aux i hi

theorem le_of_eqOn (h : Set.EqOn p.val q.val s) : E.Le s p q := by
  refine le_of_test fun i hi => ?_
  rw [h hi, Step.refl]
  exact RO.mem_top _

theorem le_of_part (h : ∀ i ∈ s, q i ≠ 0 → p i = q i) : E.Le s p q := by
  refine le_of_test fun i hi => ?_
  by_cases hq : q i = 0
  · rw [hq, Step.weakest]
    exact RO.mem_top _
  · rw [h i hi hq, Step.refl]
    exact RO.mem_top _

theorem le_zero : E.Le s p 0 :=
  le_of_part fun _ _ h => False.elim (h rfl)

theorem le_sup : E.Le (s ⊔ t) p q ↔ E.Le s p q ∧ E.Le t p q := by
  refine ⟨fun hp => ⟨hp.mono le_sup_left, hp.mono le_sup_right⟩, fun h => le_of_test ?_⟩
  rintro i (hi | hi)
  · exact h.1.test hi
  · exact h.2.test hi

end Engine

end TopologyByExample.Forcing.Preparation
