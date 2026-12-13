/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeSupport
public import TopologyByExample.Wip.Conj5BridgeThin

/-!
# From countable supports to pairwise intersection on one countable set

If countably many disjoint dispersion sets cannot be obtained, each
candidate has a subcandidate protected by a countable set T. Suppose no
further subcandidate has the property that every two of its subcandidates
meet on T. Splitting repeatedly, we get a sequence of subcandidates with
pairwise disjoint traces on T.

Choose a countable support in each of them. Delete the parts of all
these supports off T from the original protected subcandidate, which
remains a candidate. The traces of the supports on T are disjoint. Each
has small complement in this single space, since otherwise there would
be a disjoint support. Thinning now gives the required family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5Restoration

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]
  {Y T : Set X}

/-- Without an infinite family, a countable set meets every countable
deletion leaving a small space. A subcandidate then has a support. -/
theorem protected_of_no_infinite (hno : ¬InfiniteDiscrete) (hy : Good Y) :
    ∃ W U : Set X, W ⊆ Y ∧ Protects W U := by
  have hex : ∃ T : Set X, T.Countable ∧
      ∀ S : Set X, S.Countable → Disjoint S T → ¬Small (Y \ S) := by
    by_contra hn
    push Not at hn
    let P (s : Set X) := s.Countable ∧ Small (Y \ s)
    have step (s : Finset (Set X)) (hs : ∀ t ∈ s, P t) :
        ∃ t, P t ∧ ∀ a ∈ s, Disjoint a t := by
      have hc : (⋃ a ∈ (s : Set (Set X)), a).Countable :=
        s.finite_toSet.countable.biUnion fun a ha ↦ (hs a ha).1
      obtain ⟨t, ht, hd, hsmall⟩ := hn _ hc
      exact ⟨t, ⟨ht, hsmall⟩, fun a ha ↦ hd.symm.mono_left
        (fun x hx ↦ mem_iUnion₂.mpr ⟨a, ha, hx⟩)⟩
    obtain ⟨d, hd, hp⟩ := exists_seq_of_forall_finset_exists' P Disjoint step
    exact hno (infinite_of_small_complements hy d (fun i ↦ (hd i).1) hp fun i ↦ (hd i).2)
  obtain ⟨T, ht, h⟩ := hex
  obtain ⟨W, hw, hpr⟩ := exists_protected hy ht h
  exact ⟨W, _, hw, hpr⟩

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem disjoint_traces (hy : Good Y)
    (h : ∀ W : Set X, W ⊆ Y → Good W → ∃ A B : Set X, A ⊆ W ∧ B ⊆ W ∧
      Good A ∧ Good B ∧ ¬(A ∩ B ∩ T).Nonempty) :
    ∃ B : ℕ → Set X, (∀ i, B i ⊆ Y ∧ Good (B i)) ∧
      Pairwise fun i j ↦ Disjoint (B i ∩ T) (B j ∩ T) := by
  let I := {W : Set X // W ⊆ Y ∧ Good W}
  choose A B ha hb hga hgb hd using fun W : I ↦ h W W.property.1 W.property.2
  let next (W : I) : I := ⟨A W, (ha W).trans W.property.1, hga W⟩
  let f (n : ℕ) := next^[n] (⟨Y, subset_rfl, hy⟩ : I)
  have step (n : ℕ) : (f (n + 1)).val = A (f n) := by
    simp only [f, Function.iterate_succ_apply', next]
  have anti : Antitone (fun i ↦ (f i).val) :=
    antitone_nat_of_succ_le fun i ↦ (step i).subset.trans (ha _)
  have pair (i j : ℕ) (hij : i < j) : Disjoint (B (f i) ∩ T) (B (f j) ∩ T) := by
    have sub : B (f j) ⊆ A (f i) := (hb _).trans ((anti hij).trans (step i).subset)
    exact disjoint_left.mpr fun x hx hy ↦ hd (f i) ⟨x, ⟨sub hy.1, hx.1⟩, hx.2⟩
  refine ⟨fun i ↦ B (f i), fun i ↦ ⟨(hb _).trans (f i).property.1, hgb _⟩, ?_⟩
  intro i j hij
  exact (lt_or_gt_of_ne hij).elim (pair i j) fun h ↦ (pair j i h).symm

/-- In the absence of a countably infinite family one can pass to a
candidate on which a countable set meets every pair of subcandidates. -/
theorem linked_of_no_infinite (hno : ¬InfiniteDiscrete) (hy : Good Y) :
    ∃ W T : Set X, W ⊆ Y ∧ Good W ∧ T.Countable ∧
      ∀ A B : Set X, A ⊆ W → B ⊆ W → Good A → Good B → (A ∩ B ∩ T).Nonempty := by
  obtain ⟨Z, T, hzy, ht⟩ := protected_of_no_infinite hno hy
  by_contra hn
  have split (W : Set X) (hw : W ⊆ Z) (hg : Good W) :
      ∃ A B : Set X, A ⊆ W ∧ B ⊆ W ∧ Good A ∧ Good B ∧ ¬(A ∩ B ∩ T).Nonempty := by
    by_contra h
    apply hn
    refine ⟨W, T, hw.trans hzy, hg, ht.2.2.1, ?_⟩
    exact fun A B ha hb hga hgb ↦ by_contra fun hn' ↦ h ⟨A, B, ha, hb, hga, hgb, hn'⟩
  obtain ⟨B, hb, hpair⟩ := disjoint_traces ht.1 split
  choose C U hsub hu using fun i ↦ protected_of_no_infinite hno (hb i).2
  let D := ⋃ i, U i \ T
  have hc : D.Countable := countable_iUnion fun i ↦ (hu i).2.2.1.mono sdiff_subset
  have hz : Good (Z \ D) := ht.2.2.2 D hc (disjoint_iUnion_left.mpr fun i ↦
    disjoint_left.mpr fun _ hx ↦ hx.2)
  have sub (i) : U i ∩ T ⊆ B i ∩ T := fun _ hx ↦ ⟨hsub i ((hu i).2.1 hx.1), hx.2⟩
  refine hno (infinite_of_small_complements hz (fun i ↦ U i ∩ T)
    (fun i ↦ (hu i).2.2.1.mono inter_subset_left)
    (fun i j h ↦ (hpair h).mono (sub i) (sub j)) ?_)
  intro i
  by_contra hlarge
  obtain ⟨E, he, hge⟩ :=
    exists_good_component (hz.1.inter ((hu i).2.2.1.mono
      (inter_subset_left (t := T))).isGδ_compl) hlarge
  obtain ⟨V, S, hv, hs⟩ := protected_of_no_infinite hno hge
  obtain ⟨x, hxu, hxs⟩ := (hu i).meet hs
  have hx := he (hv (hs.2.1 hxs))
  exact hx.1.2 (mem_iUnion.mpr ⟨i, hxu, fun hxt ↦ hx.2 ⟨hxu, hxt⟩⟩)

end TopologyByExample.Conj5Bridge
