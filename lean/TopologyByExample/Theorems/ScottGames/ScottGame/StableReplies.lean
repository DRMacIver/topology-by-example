/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Blockers
import all TopologyByExample.Theorems.CompactBlockers
import all TopologyByExample.Theorems.ScottGames.ScottGame.Blockers

/-!
# A choice on closed sets which stabilizes along decreasing plays

Use the ordinal ranks and finite blockers from CompactBlockers.
To avoid recording any history, take a superset of least rank, breaking
ties by a fixed well-order of subsets. Along a play these supersets
eventually stabilize. Their finite blocker then supplies the replies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Replies

open CompactBlockers

universe u

/-- A closed subspace admitting a continuous surjection onto Cantor space. -/
@[expose] def HasCantorImage (Y : Type u) [TopologicalSpace Y] :=
  ∃ D : Set Y, IsClosed D ∧ ∃ f : D → ℕ → Bool, Continuous f ∧ Function.Surjective f

/-- A selector on nonempty closed subsets using only the current set.
On any decreasing play the chosen points are eventually constant. -/
@[expose] def Stabilizes {Y : Type u} [TopologicalSpace Y] (r : Set Y → Y) :=
  (∀ D : Set Y, IsClosed D → D.Nonempty → r D ∈ D) ∧
  ∀ D : ℕ → Set Y, Antitone D → (∀ n, IsClosed (D n)) → (∀ n, (D n).Nonempty) →
    ∃ y, ∀ᶠ n in atTop, r (D n) = y

variable {Y : Type u} [TopologicalSpace Y]

private noncomputable def key (A : Set Y) : Ordinal.{u} ×ₗ Ordinal.{u} :=
  toLex (rank A, Ordinal.typein WellOrderingRel A)

private theorem key_inj : Function.Injective (key (Y := Y)) := by
  intro A B h
  exact Ordinal.typein_injective WellOrderingRel
    (Prod.mk.inj (congrArg ofLex h)).2

private theorem lower_rank (A B : Set Y) (h : rank A < rank B) : key A < key B :=
  Prod.Lex.left _ _ h

/-- Choose a superset minimizing an arbitrary well-ordered key. -/
private theorem support :
    ∃ S : Set Y → Set Y, (∀ A, A ⊆ S A) ∧ (∀ A B, A ⊆ B → key (S A) ≤ key B) ∧
      ∀ D : ℕ → Set Y, Antitone D → ∃ T, ∀ᶠ n in atTop, S (D n) = T := by
  have h (A : Set Y) : ∃ B, A ⊆ B ∧ ∀ C, A ⊆ C → key B ≤ key C := by
    obtain ⟨_, ⟨B, hb, rfl⟩, hm⟩ := wellFounded_lt.has_min (key '' Ici A)
      ⟨_, mem_image_of_mem _ self_mem_Ici⟩
    exact ⟨B, hb, fun C hc ↦ le_of_not_gt (hm _ (mem_image_of_mem _ hc))⟩
  choose S hS hm using h
  refine ⟨S, hS, hm, fun D hd ↦ ?_⟩
  obtain ⟨_, ⟨j, rfl⟩, hmin⟩ :=
    wellFounded_lt.has_min (range fun n ↦ key (S (D n))) (range_nonempty _)
  refine ⟨S (D j), (eventually_ge_atTop j).mono fun n hn ↦ key_inj (le_antisymm
    (hm _ _ ((hd hn).trans (hS _))) (le_of_not_gt (hmin _ (mem_range_self n))))⟩

omit [TopologicalSpace Y] in
private theorem finite_tail {F : Set Y} (hf : F.Finite)
    {D : ℕ → Set Y} (hd : Antitone D) :
    ∀ᶠ n in atTop, F ∩ D n = F ∩ ⋂ i, D i := by
  have h : ∀ᶠ n in atTop, ∀ x ∈ F, x ∈ D n → ∀ i, x ∈ D i := by
    refine (eventually_all_finite hf).mpr fun x _ ↦ ?_
    by_cases h : ∀ i, x ∈ D i
    · exact Eventually.of_forall fun _ _ ↦ h
    push Not at h
    obtain ⟨i, hi⟩ := h
    exact (eventually_ge_atTop i).mono fun n hn hx ↦ (hi (hd hn hx)).elim
  exact h.mono fun n hn ↦ Set.ext fun x ↦ ⟨fun hx ↦ ⟨hx.1, mem_iInter.mpr (hn _ hx.1 hx.2)⟩,
    fun hx ↦ ⟨hx.1, mem_iInter.mp hx.2 _⟩⟩

theorem selector [Nonempty Y] [CompactSpace Y] (h : ¬HasCantorImage Y) :
    ∃ r : Set Y → Y, Stabilizes r := by
  classical
  have hR (A : Set Y) : Ranked A := by
    by_contra hn
    obtain ⟨T, ht, _, _, _, hT⟩ := avoid_finite hn finite_empty
    exact h (closed_cantor_of_unranked ⟨T, ht, hT⟩)
  choose F hf he using fun A ↦ exists_blocker (hR A)
  obtain ⟨S, hs, hb, hm⟩ := support (Y := Y)
  let pick (A : Set Y) := if ha : A.Nonempty then ha.some else Classical.arbitrary _
  let r (A : Set Y) := pick (F (S A) ∩ A)
  refine ⟨r, fun A ha hn ↦ ?_, fun D hd _ _ ↦ ?_⟩
  · have hh : (F (S A) ∩ A).Nonempty := by
      by_contra h'
      have hdis := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h')
      exact (hb A A Subset.rfl).not_gt
        (lower_rank _ _ (he _ A ha hn (hs A) hdis.symm).2)
    have hx : pick (F (S A) ∩ A) ∈ F (S A) ∩ A := by
      simpa only [pick, dite_eq_left hh] using hh.some_mem
    exact hx.2
  obtain ⟨T, ht⟩ := hm D hd
  refine ⟨pick (F T ∩ ⋂ i, D i), ?_⟩
  filter_upwards [ht, finite_tail (hf T) hd] with n h₁ h₂
  unfold r
  rw [h₁, h₂]

end TopologyByExample.ScottGame.Replies
