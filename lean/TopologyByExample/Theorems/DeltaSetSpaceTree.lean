/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpace
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# The binary tree obstruction for countably compact Δ-spaces

Take the branches whose last right turn occurs arbitrarily far out.
Their intersections cannot have open expansions with empty intersection
because each such expansion contains a descendant of every node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace
variable {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X]

private theorem shrink (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n)) (hm : Antitone F)
    {U : Set X} (ho : IsOpen U) (hs : (⋂ n, F n) ⊆ U) : ∃ n, F n ⊆ U := by
  have hcov : (univ : Set X) ⊆ ⋃ n, (U ∪ (F n)ᶜ) := by
    intro x _
    by_cases h : x ∈ U
    · exact mem_iUnion.mpr ⟨0, Or.inl h⟩
    have hn : ¬ ∀ n, x ∈ F n := fun hx ↦ h (hs (mem_iInter.mpr hx))
    obtain ⟨n, hn⟩ := not_forall.mp hn
    exact mem_iUnion.mpr ⟨n, Or.inr hn⟩
  have hmon : Monotone (fun n ↦ U ∪ (F n)ᶜ) :=
    fun _ _ hn ↦ union_subset_union_right U (compl_subset_compl.mpr (hm hn))
  obtain ⟨n, hn⟩ := isClosed_univ.isCountablyCompact.elim_directed_cover _
    (fun n ↦ ho.union (hc n).isOpen_compl) hcov hmon.directed_le
  exact ⟨n, fun x hx ↦ (hn (mem_univ x)).resolve_right (fun h ↦ h hx)⟩

private def late (u : ℕ → Bool) (n : ℕ) : Prop :=
  ∃ k ≥ n, u k = true ∧ ∀ i > k, u i = false

private theorem extend (u : ℕ → Bool) (m n : ℕ) :
    ∃ v : ℕ → Bool, (∀ i < m, u i = v i) ∧ late v n := by
  let k := max m n
  let v (i : ℕ) := if i < k then u i else decide (i = k)
  refine ⟨v, fun i hi ↦ by simp [v, show i < k from hi.trans_le (le_max_left m n)],
    k, le_max_right _ _, by simp [v], fun i hi ↦ ?_⟩
  simp [v, hi.ne', not_lt_of_ge hi.le]

/-- Nested closed sets indexed by the finite initial segments of binary sequences
cannot split all the way to disjoint branches. -/
theorem no_binary_tree (h : DeltaSetSpace X) (F : (ℕ → Bool) → ℕ → Set X)
    (hc : ∀ u n, IsClosed (F u n)) (hn : ∀ u n, (F u n).Nonempty)
    (hm : ∀ u, Antitone (F u))
    (hp : ∀ u v n, (∀ i < n, u i = v i) → F u n = F v n)
    (he : ∀ x u v, x ∈ (⋂ n, F u n) → x ∈ (⋂ n, F v n) → u = v) : False := by
  let H (n : ℕ) := {x | ∃ u, late u n ∧ x ∈ ⋂ j, F u j}
  have ha : Antitone H := by
    rintro i j hij x ⟨u, ⟨k, hk, hl⟩, hx⟩
    exact ⟨u, ⟨k, hij.trans hk, hl⟩, hx⟩
  have hem : (⋂ n, H n) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨u, ⟨k, _, _, hk⟩, hxu⟩ := mem_iInter.mp hx 0
    obtain ⟨v, ⟨l, hl, hl', _⟩, hxv⟩ := mem_iInter.mp hx (k + 1)
    rw [← he x u v hxu hxv, hk l hl] at hl'
    contradiction
  obtain ⟨V, hv, hi⟩ := h H ha hem
  let node (p : (ℕ → Bool) × ℕ) := F p.1 p.2
  have step (n : ℕ) (p : (ℕ → Bool) × ℕ) :
      ∃ q, node q ⊆ node p ∧ node q ⊆ V n := by
    obtain ⟨v, heq, hl⟩ := extend p.1 p.2 n
    have hs : (⋂ i, F v i) ⊆ V n := fun x hx ↦ (hv n).2 ⟨v, hl, hx⟩
    obtain ⟨k, hk⟩ := shrink (F v) (hc v) (hm v) (hv n).1 hs
    exact ⟨(v, max p.2 k), ((hm v) (le_max_left _ _)).trans
      (hp p.1 v p.2 heq).symm.subset, ((hm v) (le_max_right _ _)).trans hk⟩
  let p : ℕ → (ℕ → Bool) × ℕ :=
    Nat.rec (fun _ ↦ false, 0) fun n p ↦ (step n p).choose
  let G (n : ℕ) := node (p n)
  have hs (n : ℕ) : G (n + 1) ⊆ G n ∧ G (n + 1) ⊆ V n := (step n (p n)).choose_spec
  have hsub : (⋂ n, G n) ⊆ ∅ := fun x hx ↦ hi.subset
    (mem_iInter.mpr fun n ↦ (hs n).2 (mem_iInter.mp hx (n + 1)))
  obtain ⟨n, hn'⟩ := shrink G (fun _ ↦ hc _ _)
    (antitone_nat_of_succ_le fun n ↦ (hs n).1) isOpen_empty hsub
  exact (hn _ _).ne_empty (subset_empty_iff.mp hn')

end TopologyByExample.DeltaSetSpace
