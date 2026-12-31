/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Tests
public import Mathlib.Topology.Baire.Lemmas

/-!
# Obstructions to the open tests

If a family fails a test, finitely many ultrafilters suffice to hit all
its labels. Whenever a countable list of ultrafilters hits every nonempty
open set, the failure of a test gives countably many open sets refining
the closures of the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

open Filter TopologicalSpace

/-- An ultrafilter containing every dense open set. -/
abbrev Probe (X : Type u) [TopologicalSpace X] :=
  {p : Ultrafilter X // ∀ a : Label X, a.val ∈ p ∨ ext a ∈ p}

theorem exists_probe [BaireSpace X] (W : Label X) : ∃ p : Probe X, W.val ∈ p.val := by
  let L := residual X ⊓ 𝓟 W.val
  have : NeBot L := by
    apply frequently_mem_iff_neBot.mp
    refine frequently_iff.mpr ?_
    intro U hu
    obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (dense_of_mem_residual hu)
      W.val W.property.1 W.property.2
    exact ⟨x, hy, hx⟩
  refine ⟨⟨Ultrafilter.of L, ?_⟩, Ultrafilter.of_le L (mem_inf_of_right (mem_principal_self _))⟩
  intro a
  rcases (Ultrafilter.of L).mem_or_compl_mem (closure a.val) with h | h
  · left
    have hd : Dense (frontier a.val)ᶜ := interior_eq_empty_iff_dense_compl.mp (by
      rw [← frontier_compl]
      exact interior_frontier a.property.1.isClosed_compl)
    have hm : (frontier a.val)ᶜ ∈ Ultrafilter.of L := Ultrafilter.of_le L
      (mem_inf_of_left (residual_of_dense_open isClosed_frontier.isOpen_compl hd))
    exact mem_of_superset (inter_mem h hm) fun _ ht ↦ by_contra fun hn ↦
      ht.2 ⟨ht.1, fun hi ↦ hn (interior_subset hi)⟩
  exact Or.inr h

/-- Labels whose exteriors belong to an ultrafilter. -/
def trace (F : Set (Label X)) (p : Probe X) := {u ∈ F | ext u ∈ p.val}

namespace Classes

variable (C : Classes X) [CountableSpread X] [Nonempty X]

/-- A missed open set at a nonempty word shortens the test for each
ultrafilter containing that open set. -/
theorem descend (hp : SetTheory.PFA) {F : Set (Label X)} {n : ℕ} {w : List ℕ}
    {W : Label X} (h : ¬ (W.val ∩ C.test F (n :: w)).Nonempty)
    (p : Probe X) (hw : W.val ∈ p.val) : ¬ Dense (C.test (trace F p) w) := by
  intro hd
  obtain ⟨H, hh, hf, he⟩ := C.finite_hits hp hd n
  have hi : (⋂ u ∈ H, ext u) ∈ p.val := (Filter.biInter_mem hf).mpr fun _ hu ↦ (hh hu).2
  obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem hw hi)
  exact h ⟨x, hx, H, fun u hu ↦ ⟨(hh hu).1, mem_iInter₂.mp hy u hu⟩, hf, he⟩

omit [CountableSpread X] [Nonempty X] in
theorem missed {S : Set X} (h : ¬ Dense S) :
    ∃ W : Label X, ¬ (W.val ∩ S).Nonempty := by
  by_contra hn
  exact h (dense_iff_inter_open.mpr fun U ho hu ↦ by_contra fun he ↦ hn ⟨⟨U, ho, hu⟩, he⟩)

variable [BaireSpace X]

/-- Finitely many ultrafilters hit every label in a family failing a test. -/
theorem finite_probes (hp : SetTheory.PFA) {F : Set (Label X)} {w : List ℕ}
    (h : ¬ Dense (C.test F w)) : ∃ P : Set (Probe X), P.Finite ∧
      ∀ a ∈ F, ∃ p ∈ P, a.val ∈ p.val := by
  induction w generalizing F with
  | nil =>
    obtain ⟨W, hw⟩ := missed h
    obtain ⟨p, hp'⟩ := exists_probe W
    refine ⟨{p}, finite_singleton _, fun a ha ↦ ⟨p, rfl, ?_⟩⟩
    refine (p.property a).resolve_right fun he ↦ ?_
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem (inter_mem hp' he)
    exact hw ⟨x, hx, mem_iUnion₂.mpr ⟨a, ha, hy⟩⟩
  | cons n w ih =>
    obtain ⟨W, hw⟩ := missed h
    obtain ⟨p, hp'⟩ := exists_probe W
    obtain ⟨P, hf, he⟩ := ih (C.descend hp hw p hp')
    refine ⟨insert p P, hf.insert _, fun a ha ↦ ?_⟩
    rcases p.property a with h | h
    · exact ⟨p, mem_insert _ _, h⟩
    obtain ⟨q, hq, he'⟩ := he a ⟨ha, h⟩
    exact ⟨q, mem_insert_of_mem _ hq, he'⟩

/-- Countably many ultrafilters suffice if failures cover all labels. -/
theorem many_probes (hp : SetTheory.PFA) (h : Covered fun F ↦ ¬ C.Good F) :
    ∃ P : Set (Probe X), P.Countable ∧ ∀ a : Label X, ∃ p ∈ P, a.val ∈ p.val := by
  obtain ⟨T, ht, he, ha⟩ := h
  have : Countable T := ht.to_subtype
  have hF (F : T) : ∃ w, ¬ Dense (C.test F.val w) := not_forall.mp (he _ F.property)
  choose w hw using hF
  choose P hf hu using fun F ↦ C.finite_probes hp (hw F)
  refine ⟨⋃ F, P F, countable_iUnion (fun F ↦ (hf F).countable), ?_⟩
  intro a
  obtain ⟨F, hF', haf⟩ := ha a
  obtain ⟨p, hp', hp''⟩ := hu ⟨F, hF'⟩ a haf
  exact ⟨p, mem_iUnion.mpr ⟨_, hp'⟩, hp''⟩

end Classes

end TopologyByExample.BaireSpread
