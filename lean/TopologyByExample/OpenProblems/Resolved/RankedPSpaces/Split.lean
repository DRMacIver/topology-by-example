/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Diagonal

/-!
# Almost disjoint refinements of a ranked set

Enumerate all possible target sets. If countably many earlier children do not
cover the part of the target in the current node, modulo countably many points,
add a child contained in the target. The assumption `2 ^ ℵ₁ = ℵ₂` keeps the
family of earlier children small enough for the diagonal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

open DowkerAlephTwo (Omega2 mk_omega1 mk_omega2 mk_Iio_le)

/-- Each target contains a child or is countably covered inside the node. -/
structure Splits (p : Node) (F : Set Node) : Prop where
  below : ∀ q ∈ F, Below q p
  apart : ∀ q ∈ F, ∀ r ∈ F, q ≠ r → Apart q r
  decide : ∀ A : Set I, (∃ q ∈ F, range q ⊆ A) ∨ Covered (A ∩ range p) F

theorem split (h : (2 : Cardinal.{0}) ^ ℵ₁ = Order.succ ℵ₁) (p : Node) :
    ∃ F : Set Node, Splits p F := by
  classical
  obtain ⟨e⟩ : Nonempty (Omega2 ≃ Set I) := Cardinal.eq.mp (by
    rw [mk_omega2, mk_set, show #I = ℵ₁ from mk_omega1, h])
  let prior (a : Omega2) (s : ∀ b < a, Node) :=
    (range fun b : Iio a ↦ s b b.property) \ {p}
  let target (a : Omega2) := e a ∩ range p
  have step (a : Omega2) (s : ∀ b < a, Node) :
      ∃ q : Node, (q = p ∧ Covered (target a) (prior a s)) ∨
        (Below q p ∧ range q ⊆ e a ∧ ∀ r ∈ prior a s, Apart q r) := by
    by_cases ha : Covered (target a) (prior a s)
    · exact ⟨p, Or.inl ⟨rfl, ha⟩⟩
    have hc : #(prior a s) ≤ ℵ₁ :=
      (mk_le_mk_of_subset sdiff_subset).trans (mk_range_le.trans (mk_Iio_le a))
    obtain ⟨q, hq, hq', hap⟩ := diagonal (show target a ⊆ range p from inter_subset_right)
      hc ha
    exact ⟨q, Or.inr ⟨hq, hq'.trans inter_subset_left, hap⟩⟩
  let next (a) (s : ∀ b < a, Node) := (step a s).choose
  let f : Omega2 → Node := wellFounded_lt.fix next
  let F := range f \ {p}
  have spec (a) :
      (f a = p ∧ Covered (target a) (prior a (fun b _ ↦ f b))) ∨
      (Below (f a) p ∧ range (f a) ⊆ e a ∧
        ∀ r ∈ prior a (fun b _ ↦ f b), Apart (f a) r) := by
    have he : f a = next a (fun b _ ↦ f b) := wellFounded_lt.fix_eq next a
    rw [he]
    exact (step a (fun b _ ↦ f b)).choose_spec
  have sep (a b) (ha : f a ≠ p) (hb : f b ≠ p) (hab : b < a) : Apart (f a) (f b) :=
    ((spec a).resolve_left (fun hh ↦ ha hh.1)).2.2 _ ⟨⟨⟨b, hab⟩, rfl⟩, hb⟩
  refine ⟨F, ⟨?_, ?_, ?_⟩⟩
  · rintro _ ⟨⟨a, rfl⟩, ha⟩
    exact ((spec a).resolve_left (fun hh ↦ ha hh.1)).1
  · rintro _ ⟨⟨a, rfl⟩, ha⟩ _ ⟨⟨b, rfl⟩, hb⟩ hne
    rcases lt_or_ge a b with hlt | hge
    · exact (sep b a hb ha hlt).symm
    · exact sep a b ha hb (hge.lt_of_ne fun h ↦ hne (congrArg f h.symm))
  · intro A
    obtain ⟨a, rfl⟩ := e.surjective A
    rcases spec a with ⟨-, S, hs, hc, he⟩ | ⟨hb, hsub, -⟩
    · refine Or.inr ⟨S, hs.trans ?_, hc, he⟩
      rintro _ ⟨⟨b, rfl⟩, hne⟩
      exact ⟨mem_range_self b.val, hne⟩
    · exact Or.inl ⟨f a, ⟨mem_range_self _, fun h ↦ hb.not_sub (h ▸ subset_rfl)⟩, hsub⟩

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
