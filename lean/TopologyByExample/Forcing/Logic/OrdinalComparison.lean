/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.WellFoundedSets

/-!
# Comparing ordinals without Foundation

Two strict ordinals compare by looking at the first element of each
difference. The test used in the legacy ZFC sentence is recovered on
an internally well-founded transitive set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable {A B x y : M.Domain}

theorem Ordinal.least (h : M.Ordinal A) (hs : B ⊆ A) (hn : ∃ x, x ∈ B) :
    ∃ x ∈ B, ∀ y ∈ B, x = y ∨ x ∈ y := by
  obtain ⟨x, hx, he⟩ := h.2.2.2 B hs hn
  exact ⟨x, hx, fun y hy => (h.2.2.1 y (hs _ hy) x (hs _ hx)).resolve_left (he y hy)
    |>.imp_left Eq.symm⟩

theorem Ordinal.asymm (h : M.Ordinal A) (e : x ∈ A) : A ∉ x :=
  fun k => h.not_self (h.1 _ e _ k)

theorem Ordinal.induction [M.Has .separation] (h : M.Ordinal A) {P : M.Domain → Prop}
    (step : ∀ x ∈ A, (∀ y ∈ x, P y) → P x)
    (hd : M.ClassDef P := by set_definable) : ∀ x ∈ A, P x :=
  h.2.2.2.induction (fun x hx ih => step x hx fun _ hy => ih _ hy (h.1 _ hx _ hy)) hd

variable [M.Has .separation]

/-- The least point outside a transitive subset is the common initial segment. -/
theorem Ordinal.first_outside (h : M.Ordinal A) (k : M.TransitiveSet B) (hn : ¬ A ⊆ B) :
    ∃ x ∈ A, ∀ y, y ∈ x ↔ y ∈ A ∧ y ∈ B := by
  have ne : ∃ x, x ∈ M.diff A B := by
    apply Classical.byContradiction
    intro n
    exact hn fun x hx => Classical.byContradiction fun hy => n ⟨x, mem_diff.mpr ⟨hx, hy⟩⟩
  obtain ⟨x, hx, he⟩ := h.2.2.2 _ (fun _ ht => (mem_diff.mp ht).1) ne
  obtain ⟨ha, hb⟩ := mem_diff.mp hx
  refine ⟨x, ha, fun y => ⟨fun hy => ?_, ?_⟩⟩
  · have hy' := h.1 _ ha _ hy
    exact ⟨hy', Classical.byContradiction fun n => he y (mem_diff.mpr ⟨hy', n⟩) hy⟩
  · rintro ⟨hy, ht⟩
    rcases h.2.2.1 y hy x ha with e | rfl | e
    · exact e
    · exact (hb ht).elim
    · exact (hb (k y ht _ e)).elim

variable [M.Has .extensionality]

theorem Ordinal.subset_or_subset (h : M.Ordinal A) (k : M.Ordinal B) : A ⊆ B ∨ B ⊆ A := by
  by_cases hs : A ⊆ B
  · exact .inl hs
  right
  apply Classical.byContradiction
  intro ht
  obtain ⟨x, hx, e⟩ := h.first_outside k.1 hs
  obtain ⟨y, hy, f⟩ := k.first_outside h.1 ht
  have he : x = y := ext fun z => (e z).trans (and_comm.trans (f z).symm)
  exact (h.mem hx).not_self ((e x).mpr ⟨hx, he.symm ▸ hy⟩)

theorem Ordinal.le_of_subset (h : M.Ordinal A) (k : M.Ordinal B) (hs : A ⊆ B) :
    A = B ∨ A ∈ B := by
  by_cases e : B ⊆ A
  · exact .inl (eq_of_subsets hs e)
  obtain ⟨x, hx, h⟩ := k.first_outside h.1 e
  have eq : x = A := ext fun y => (h y).trans ⟨And.right, fun t => ⟨hs _ t, t⟩⟩
  exact .inr (eq ▸ hx)

theorem Ordinal.compare (h : M.Ordinal A) (k : M.Ordinal B) : A ∈ B ∨ A = B ∨ B ∈ A := by
  rcases h.subset_or_subset k with hs | ht
  · exact (h.le_of_subset k hs).elim (fun e => .inr (.inl e)) Or.inl
  exact .inr ((k.le_of_subset h ht).imp_left Eq.symm)

theorem ordinal_of_transitive (ht : M.TransitiveSet A) (h : ∀ x ∈ A, M.Ordinal x) :
    M.Ordinal A := by
  refine ⟨ht, fun _ hx => ⟨(h _ hx).1, (h _ hx).not_self⟩,
    fun _ hx _ hy => (h _ hx).compare (h _ hy), ?_⟩
  rintro B hs ⟨x, hx⟩
  have ho := h x (hs _ hx)
  by_cases he : ∃ y, y ∈ M.meet B x
  · obtain ⟨y, hy, e⟩ := ho.2.2.2 _ (fun _ k => (mem_meet.mp k).2) he
    obtain ⟨a, b⟩ := mem_meet.mp hy
    exact ⟨y, a, fun z hz k => e z (mem_meet.mpr ⟨hz, ho.1 y b z k⟩) k⟩
  exact ⟨x, hx, fun y hy k => he ⟨y, mem_meet.mpr ⟨hy, k⟩⟩⟩

theorem ordinal_of_wellFounded (ht : M.TransitiveSet A) (hw : M.WellFoundedOn A)
    (h : ∀ x ∈ A, M.TransitiveSet x) : M.Ordinal A := by
  apply ordinal_of_transitive ht
  exact hw.induction (P := M.Ordinal) fun x hx ih =>
    ordinal_of_transitive (h x hx) fun _ hy => ih _ hy (ht _ hx _ hy)

theorem ordinal_of_foundation [M.Has .foundation] (ht : M.TransitiveSet A)
    (h : ∀ x ∈ A, M.TransitiveSet x) : M.Ordinal A :=
  ordinal_of_wellFounded ht (wellFoundedOn_of_foundation A) h

end TopologyByExample.Forcing.MembershipModel
