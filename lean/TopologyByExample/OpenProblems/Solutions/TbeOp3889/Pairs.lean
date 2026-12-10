/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3889.Retractions

/-!
# A transfinite family of pairs

Support for TBE-OP-3889.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3889

variable {X : Type}

/-- The coordinates of pairs with index below a given ordinal. -/
def endpoints {α : OmegaOne} (f : Iio α → X × X) : Set X :=
  range (fun i => (f i).1) ∪ range (fun i => (f i).2)

/-- An initial collection of endpoints is countable. -/
theorem endpoints_count {α : OmegaOne} (f : Iio α → X × X) : (endpoints f).Countable := by
  let := (OmegaOne.countable_Iio α).to_subtype
  exact (countable_range _).union (countable_range _)

/-- The initial collection associated with a full sequence. -/
def before (p : OmegaOne → X × X) (α : OmegaOne) := endpoints (fun i : Iio α => p i.val)

/-- Initial collections are increasing. -/
theorem before_mono (p : OmegaOne → X × X) : Monotone (before p) := by
  intro a b hab x hx
  rcases hx with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact Or.inl ⟨⟨i.val, i.property.trans_le hab⟩, rfl⟩
  · exact Or.inr ⟨⟨i.val, i.property.trans_le hab⟩, rfl⟩

/-- Both endpoints of an earlier pair belong to the initial collection. -/
theorem mem_before (p : OmegaOne → X × X) {β α} (h : β < α) :
    (p β).1 ∈ before p α ∧ (p β).2 ∈ before p α :=
  ⟨Or.inl ⟨⟨β, h⟩, rfl⟩, Or.inr ⟨⟨β, h⟩, rfl⟩⟩

/-- All retractions belonging to earlier initial collections identify the new pair. -/
structure PairFamily [TopologicalSpace X] (s : Scheme X) where
  /-- Pairs indexed by countable ordinals. -/
  p : OmegaOne → X × X
  /-- The pairs lie off the diagonal. -/
  ne : ∀ α, (p α).1 ≠ (p α).2
  /-- Initial retractions identify all subsequent pairs. -/
  collapse : ∀ α β, β ≤ α → s.r (before p β) (p α).1 = s.r (before p β) (p α).2

variable [TopologicalSpace X] {s : Scheme X}

/-- A space without a countable network supplies a family of length ω₁. -/
theorem family_exists [T2Space X] (hn : ¬ HasCountableNetwork X) : Nonempty (PairFamily s) := by
  classical
  let sets (α : OmegaOne) (f : Iio α → X × X) (β : Iic α) :=
    endpoints (fun i : Iio β.val =>
      f ⟨i.val, lt_of_lt_of_le (mem_Iio.mp i.property) (mem_Iic.mp β.property)⟩)
  have pick (α : OmegaOne) (f : Iio α → X × X) :
      ∃ q : X × X, q.1 ≠ q.2 ∧
        ∀ β : Iic α, s.r (sets α f β) q.1 = s.r (sets α f β) q.2 := by
    let := (OmegaOne.countable_Iic α).to_subtype
    exact exists_pair s hn _ fun _ => endpoints_count _
  let step (α : OmegaOne) (f : ∀ β, β < α → X × X) := (pick α (fun i => f i.val i.property)).choose
  let p : OmegaOne → X × X := wellFounded_lt.fix step
  have eqn (α) : p α = (pick α (fun i => p i.val)).choose := wellFounded_lt.fix_eq step α
  refine ⟨⟨p, fun α => ?_, fun α β h => ?_⟩⟩
  · rw [eqn α]
    exact (pick α (fun i => p i.val)).choose_spec.1
  · have he := (pick α (fun i => p i.val)).choose_spec.2 ⟨β, h⟩
    change s.r (before p β) _ = s.r (before p β) _ at he
    rwa [← eqn α] at he

/-- Each pair occurs just once, since a later retraction fixes both earlier endpoints. -/
theorem PairFamily.injective (F : PairFamily s) : Injective F.p := by
  have hne {α β} (h : α < β) : F.p α ≠ F.p β := by
    intro he
    obtain ⟨hx, hy⟩ := mem_before F.p h
    have hh := F.collapse β β le_rfl
    have hc : (before F.p β).Countable := endpoints_count _
    rw [← he, s.fixes _ hc _ hx, s.fixes _ hc _ hy] at hh
    exact F.ne α hh
  intro α β h
  exact le_antisymm (le_of_not_gt fun e => hne e h.symm) (le_of_not_gt fun e => hne e h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3889
