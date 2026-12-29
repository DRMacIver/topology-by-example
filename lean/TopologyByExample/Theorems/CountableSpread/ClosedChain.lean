/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.ConvergentFreeSequence

/-!
# Countable spread and increasing unions of closed subspaces

Suppose a continuous image is covered by an increasing ω₁-sequence of closed,
hereditarily Lindelöf subspaces. Any right-separated sequence of length ω₁
eventually leaves each member of the cover. Thinning the sequence makes it
discrete, and lifting each point contradicts countable spread of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CountableSpread

open Set TopologicalSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A right-separated sequence of length ω₁ eventually leaves any hereditarily
Lindelöf subspace. -/
private theorem escapes {p : OmegaOne → Y} {U : OmegaOne → Set Y} (ho : ∀ i, IsOpen (U i))
    (hp : ∀ i, p i ∈ U i) (hr : ∀ i j, i < j → p j ∉ U i)
    {S : Set Y} (hs : HereditarilyLindelofSpace S) (a : OmegaOne) :
    ∃ j > a, p j ∉ S := by
  let V := fun i ↦ (Subtype.val : S → Y) ⁻¹' U i
  obtain ⟨s, hc, hcov⟩ := (HereditarilyLindelofSpace.isLindelof (⋃ i, V i)).elim_countable_subcover
    V (fun i ↦ (ho i).preimage continuous_subtypeVal) Subset.rfl
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.insert a)
  obtain ⟨j, hj⟩ := exists_gt b
  refine ⟨j, (hb (mem_insert a s)).trans_lt hj, fun h ↦ ?_⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp
    (hcov (show (⟨p j, h⟩ : S) ∈ ⋃ i, V i from mem_iUnion.mpr ⟨j, hp j⟩))
  exact hr i j ((hb (mem_insert_of_mem a hi)).trans_lt hj) hi'

/-- A continuous image of a space of countable spread is hereditarily Lindelöf if
it is an increasing union of ω₁ closed hereditarily Lindelöf subspaces. -/
theorem hereditarilyLindelof_of_closed_chain [CountableSpread X]
    {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (S : OmegaOne → Set Y) (hm : Monotone S) (hc : ∀ i, IsClosed (S i))
    (hl : ∀ i, HereditarilyLindelofSpace (S i)) (hu : ∀ y, ∃ i, y ∈ S i) :
    HereditarilyLindelofSpace Y := by
  by_contra hn
  obtain ⟨p, U, ho, hp, hr⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hn
  choose j hj he using fun a ↦ escapes ho hp hr (hl a) a
  choose b hb using fun a ↦ hu (p (j a))
  obtain ⟨g, hg⟩ := ConvergentFreeSequence.exists_omegaOne_rec_bound fun _ a ↦ max (j a) (b a)
  choose z hz using fun i ↦ hs (p (j (g i)))
  have hcnt : Countable OmegaOne := by
    refine countable_index z (fun i ↦ f ⁻¹' (U (j (g i)) ∩ (S (g i))ᶜ))
      (fun i ↦ ((ho _).inter (hc _).isOpen_compl).preimage hf) fun i k ↦ ?_
    rw [mem_preimage, hz]
    refine ⟨fun h ↦ ?_, fun e ↦ e ▸ ⟨hp _, he _⟩⟩
    rcases lt_trichotomy i k with hlt | rfl | hlt
    · have hle := (le_max_left _ _).trans (hg k i hlt)
      exact (hr _ _ (hle.trans_lt (hj _)) h.1).elim
    · rfl
    · have hle := (le_max_right _ _).trans (hg i k hlt)
      exact (h.2 (hm hle (hb _))).elim
  exact not_countable_univ (α := OmegaOne) (countable_univ)

end TopologyByExample.CountableSpread
