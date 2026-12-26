/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Limit
import all TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# An increasing tower from a free sequence and a dense sequence

Use the diagonal choice in each successor block and the countable joining lemma
at limit stages. The cluster sets of the tower terms and of their differences
remain on the correct sides of all cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

variable {X : Type*} [TopologicalSpace X] (B : Blocks X) (d : ℕ → X)

private structure Stage (α : OmegaOne) (A : ∀ β < α, Set ℕ) (S : Set ℕ) : Prop where
  infinite : S.Infinite
  clusters : clusterSet d S ⊆ B.initial α
  extendsEarlier : ∀ β (h : β < α), Extends B d β (A β h) S

/-- A tower coordinated with the cuts of a sequence of blocks. -/
structure Tower (A : OmegaOne → Set ℕ) : Prop where
  /-- Each index set is infinite. -/
  infinite : ∀ α, (A α).Infinite
  /-- Each index set accumulates inside its initial closure. -/
  initial : ∀ α, clusterSet d (A α) ⊆ B.initial α
  /-- Each pair has an infinite increment accumulating in the corresponding tail. -/
  growth : ∀ α β, α < β → Extends B d α (A α) (A β)

/-- The coordinated tower is an increasing tower modulo finite. -/
theorem Tower.increasing {B : Blocks X} {d : ℕ → X} {A : OmegaOne → Set ℕ}
    (h : Tower B d A) : OrdinalCombinatorics.IsIncreasingOmega1Tower A :=
  ⟨h.infinite, fun α β hαβ ↦ ⟨(h.growth α β hαβ).finite, (h.growth α β hαβ).infinite⟩⟩

variable [T2Space X] [CountablyCompactSpace X] [CompletelyNormalSpace X]

omit [CountablyCompactSpace X] in
private theorem select_block (hd : Dense (range d)) (α : OmegaOne) :
    ∃ S, S.Infinite ∧ clusterSet d S ⊆ B.layer α := by
  obtain ⟨j, hj, h⟩ := diagonal (B.point α) d (B.separated α) fun _ ↦ hd _
  refine ⟨range j, infinite_range_of_injective hj, h.trans (sdiff_subset.trans ?_)⟩
  exact closure_minimal (B.range_subset_layer α)
    (isClosed_closure.inter (isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure))

private theorem next_stage (hd : Dense (range d)) (β : OmegaOne)
    (A : ∀ γ < Order.succ β, Set ℕ)
    (h : Stage B d β (fun γ h ↦ A γ (h.trans (Order.lt_succ β))) (A β (Order.lt_succ β))) :
    ∃ S, Stage B d (Order.succ β) A S := by
  let V := A β (Order.lt_succ β)
  obtain ⟨W, hw, hc⟩ := select_block B d hd (Order.succ β)
  have htail : clusterSet d W ⊆ B.tail β := fun _ hy ↦
    mem_iInter₂.mp (hc hy).2 β (Order.lt_succ β)
  have hstep : Extends B d β V (V ∪ W) := by
    refine ⟨by rw [sdiff_eq_empty.mpr subset_union_left]; exact finite_empty, ?_,
       (clusterSet_mono d (show (V ∪ W) \ V ⊆ W from
      fun _ h ↦ h.1.resolve_left h.2)).trans htail⟩
    intro hf
    have hfin : (W \ V).Finite := hf.subset fun _ h ↦ ⟨Or.inr h.1, h.2⟩
    obtain ⟨y, hy⟩ := clusterSet_nonempty d hw
    exact disjoint_left.mp (B.disjoint β) (h.clusters (clusterSet_mono_mod d hfin hy))
      (htail hy)
  refine ⟨V ∪ W, h.infinite.mono subset_union_left, ?_, fun γ hg ↦ ?_⟩
  · rw [clusterSet_union]
    exact union_subset (h.clusters.trans (B.mono (Order.le_succ _))) (hc.trans inter_subset_left)
  · rcases (Order.lt_succ_iff.mp hg).eq_or_lt with rfl | he
    · exact hstep
    exact (h.extendsEarlier γ he).trans hstep he.le

omit [T2Space X] in
private theorem limit_stage {α : OmegaOne} (ha : α ≠ ⊥)
    (hl : ∀ β, Order.succ β ≠ α) (A : ∀ β < α, Set ℕ)
    (h : ∀ β (hβ : β < α), Stage B d β (fun γ hg ↦ A γ (hg.trans hβ)) (A β hβ)) :
    ∃ S, Stage B d α A S := by
  obtain ⟨b, hb, hlt, hcof⟩ := exists_cofinal_seq_of_limit ha hl
  obtain ⟨S, hs, hinit, he⟩ := upper (B := B) (d := d) b hb hlt
    (fun i ↦ A (b i) (hlt i)) (fun i ↦ (h _ (hlt i)).clusters)
    (fun i j hij ↦ (h _ (hlt j)).extendsEarlier (b i) (hb hij))
  refine ⟨S, hs, hinit, fun β hβ ↦ ?_⟩
  obtain ⟨i, hi⟩ := hcof β hβ
  rcases hi.eq_or_lt with rfl | hbi
  · exact he i
  exact ((h _ (hlt i)).extendsEarlier β hbi).trans (he i) hi

/-- Existence of an increasing tower controlled by the free sequence cuts. -/
theorem exists_tower (hd : Dense (range d)) : ∃ A, Tower B d A := by
  classical
  let step (α : OmegaOne) (f : ∀ β < α, Set ℕ) :=
    if h : ∃ S, Stage B d α f S then h.choose else ∅
  let A : OmegaOne → Set ℕ := wellFounded_lt.fix step
  have hs (α : OmegaOne) : Stage B d α (fun β _ ↦ A β) (A α) := by
    refine wellFounded_lt.induction (C := fun α ↦ Stage B d α (fun β _ ↦ A β) (A α)) α
      fun α ih ↦ ?_
    have hex : ∃ S, Stage B d α (fun β _ ↦ A β) S := by
      by_cases ha : α = ⊥
      · subst α
        obtain ⟨S, hs, hc⟩ := select_block B d hd ⊥
        exact ⟨S, hs, hc.trans inter_subset_left, fun _ h ↦ (not_lt_bot h).elim⟩
      by_cases h : ∃ β, Order.succ β = α
      · obtain ⟨β, rfl⟩ := h
        exact next_stage B d hd β _ (ih β (Order.lt_succ β))
      exact limit_stage B d ha (not_exists.mp h) _ ih
    have he : A α = step α (fun β _ ↦ A β) := wellFounded_lt.fix_eq _ _
    rw [he, show step α (fun β _ ↦ A β) = hex.choose from dite_eq_left hex]
    exact hex.choose_spec
  exact ⟨A, fun α ↦ (hs α).infinite, fun α ↦ (hs α).clusters,
    fun α β h ↦ (hs β).extendsEarlier α h⟩

end TopologyByExample.CompactHausdorff.FreeTower
