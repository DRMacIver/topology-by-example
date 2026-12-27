/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Pieces

/-!
# Building an od from compact connected extensions

An od has a connected core and finitely many compact connected arms meeting
one another only in the core. Its complement of the core has at least as
many components as arms. We allow a prescribed set to be kept within the core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {X : Type*} [TopologicalSpace X] {L A P D : Set X}
  {n : ℕ} {B : Fin n → Set X}

/-- A compact connected set meeting the core and extending outside it. -/
structure Branch (L A D : Set X) : Prop where
  /-- The branch is compact. -/
  compact : IsCompact D
  /-- The branch is connected. -/
  connected : IsConnected D
  /-- The branch lies within the prescribed bounds. -/
  subset : D ⊆ L
  /-- The branch meets the core. -/
  meets : (A ∩ D).Nonempty
  /-- Some part of the branch sticks out. -/
  outside : (D \ A).Nonempty

/-- A family of branches with no coincidences outside the core. -/
structure Arms (L A : Set X) (B : Fin n → Set X) : Prop where
  /-- Each member is a branch. -/
  branch : ∀ i, Branch L A (B i)
  /-- Two distinct branches intersect only in the core. -/
  independent : Pairwise fun i j ↦ B i ∩ B j ⊆ A

/-- Existence of an od inside L whose core contains P. -/
def HasOd (L P : Set X) (n : ℕ) : Prop :=
  ∃ A, IsCompact A ∧ IsConnected A ∧ P ⊆ A ∧ A ⊆ L ∧
    ∃ B : Fin n → Set X, Arms L A B

/-- A continuum can be used as a core with no arms. -/
theorem hasOd_zero (hc : IsCompact P) (hp : IsConnected P) (h : P ⊆ L) :
    HasOd L P 0 :=
  ⟨P, hc, hp, subset_rfl, h, fun i ↦ i.elim0, fun i ↦ i.elim0, fun i ↦ i.elim0⟩

/-- The closed set containing all the arms and their core. -/
def body (A : Set X) (B : Fin n → Set X) := A ∪ ⋃ i, B i

omit [TopologicalSpace X] in
/-- The core lies in the union. -/
theorem core_subset : A ⊆ body A B := subset_union_left

omit [TopologicalSpace X] in
/-- Every arm lies in the union. -/
theorem branch_subset (i : Fin n) : B i ⊆ body A B :=
  (subset_iUnion B i).trans subset_union_right

namespace Arms

variable (h : Arms L A B)
include h

/-- A further branch meeting the old ones only in the core may be added. -/
theorem cons (hd : Branch L A D) (hi : ∀ i, D ∩ B i ⊆ A) :
    Arms L A (Fin.cons D B : Fin (n + 1) → Set X) := by
  constructor
  · intro i
    cases i using Fin.cases with
    | zero => exact hd
    | succ j => simpa only [Fin.cons_succ] using h.branch j
  · intro i j hij
    cases i using Fin.cases <;> cases j using Fin.cases
    · exact (hij rfl).elim
    · rw [Fin.cons_zero, Fin.cons_succ]
      exact hi _
    · rw [Fin.cons_succ, Fin.cons_zero, inter_comm]
      exact hi _
    · rw [Fin.cons_succ, Fin.cons_succ]
      exact h.independent (fun e ↦ hij (congrArg Fin.succ e))

/-- The union is compact. -/
theorem compact (hc : IsCompact A) : IsCompact (body A B) :=
  hc.union (isCompact_iUnion fun i ↦ (h.branch i).compact)

/-- The union is connected. -/
theorem connected (hp : IsConnected A) : IsConnected (body A B) := by
  obtain ⟨x, hx⟩ := hp.nonempty
  refine ⟨⟨x, core_subset hx⟩, isPreconnected_of_forall x ?_⟩
  rintro y (hy | hy)
  · exact ⟨A, core_subset, hx, hy, hp.isPreconnected⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact ⟨A ∪ B i, union_subset core_subset (branch_subset i), Or.inl hx, Or.inr hi,
      (hp.union (h.branch i).meets (h.branch i).connected).isPreconnected⟩

/-- The union stays within the prescribed bounds. -/
theorem subset (ha : A ⊆ L) : body A B ⊆ L :=
  union_subset ha (iUnion_subset fun i ↦ (h.branch i).subset)

/-- A preconnected set outside the core stays in whichever arm it meets. -/
theorem component [T2Space X] {i : Fin n} {x : X} (hx : x ∈ B i \ A) :
    connectedComponentIn (body A B \ A) x ⊆ B i := by
  have hs := connectedComponentIn_subset (body A B \ A) x
  have hm : x ∈ body A B \ A := ⟨branch_subset i hx.1, hx.2⟩
  refine subset_of_finite_cover (fun j ↦ (h.branch j).compact.isClosed)
    isPreconnected_connectedComponentIn ?_ ?_ ⟨x, mem_connectedComponentIn hm, hx.1⟩
  · exact fun _ hy ↦ mem_iUnion.mp ((hs hy).1.resolve_left (hs hy).2)
  · intro y hy j k hj hk
    by_contra hne
    exact (hs hy).2 (h.independent hne ⟨hj, hk⟩)

end Arms

/-- Translate the family of arms into distinguished points of distinct components. -/
theorem HasOd.witness [T2Space X] (h : HasOd L P n) :
    ∃ M ⊆ L, IsCompact M ∧ IsConnected M ∧ ∃ (A : Set X) (c : Fin n → X),
      IsCompact A ∧ IsConnected A ∧ A ⊆ M ∧ (∀ j, c j ∈ M \ A) ∧
        Pairwise fun i j ↦
          connectedComponentIn (M \ A) (c i) ≠ connectedComponentIn (M \ A) (c j) := by
  obtain ⟨A, hc, hp, -, hs, B, hb⟩ := h
  choose c h₁ h₂ using fun i ↦ (hb.branch i).outside
  have hm (j) : c j ∈ body A B \ A := ⟨branch_subset j (h₁ j), h₂ j⟩
  refine ⟨body A B, hb.subset hs, hb.compact hc, hb.connected hp,
    A, c, hc, hp, core_subset, hm, ?_⟩
  intro i j hij he
  have hi := mem_connectedComponentIn (hm i)
  rw [he] at hi
  exact h₂ i (hb.independent hij ⟨h₁ i, hb.component ⟨h₁ j, h₂ j⟩ hi⟩)

end TopologyByExample.NFoldCells
