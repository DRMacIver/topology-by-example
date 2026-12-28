/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelNetwork

/-!
# Cardinal bounds on the requests and the selected blocks

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X J : Type} {κ : Cardinal.{0}}

theorem table (X J : Type) :
    ∃ T : Set (Set X) → J → Set X, ∀ R : Set (Set X), #R ≤ #J → R ⊆ range (T R) := by
  classical
  have h (R : Set (Set X)) : ∃ f : J → Set X, #R ≤ #J → R ⊆ range f := by
    by_cases hr : #R ≤ #J
    · obtain ⟨e⟩ := hr
      let f := Function.extend e (Subtype.val : R → Set X) (fun _ ↦ ∅)
      exact ⟨f, fun _ P hp ↦ ⟨e ⟨P, hp⟩, e.injective.extend_apply _ _ _⟩⟩
    exact ⟨fun _ ↦ ∅, fun h ↦ (hr h).elim⟩
  exact Classical.axiomOfChoice h

theorem total (hk : ℵ₀ ≤ κ) (hj : #J ≤ κ) {D : J → Set X} (hd : ∀ i, #(D i) ≤ κ) :
    #(⋃ i, D i) ≤ κ :=
  (mk_iUnion_le D).trans (mul_le_of_le hk hj (ciSup_le' hd))

variable [TopologicalSpace X] {U : X → Set X}

theorem request_bound (M : Network U) (hk : ℵ₀ ≤ κ)
    {R : Set (Set X)} (hr : #R ≤ κ) {A : Set X} (ha : #A ≤ κ) :
    #(R ∪ collect M.net A : Set (Set X)) ≤ κ :=
  (mk_union_le _ _).trans (add_le_of_le hk hr
    ((collect_bound M.net M.small A).trans (mul_le_of_le hk ha hk)))

theorem lower_nat (S : Set ℕ) (hl : IsLowerSet S) (he : S.Nonempty)
    (hm : ∀ i ∈ S, ∃ j ∈ S, i < j) : S = univ := by
  refine eq_univ_of_forall fun i ↦ ?_
  induction i with
  | zero =>
    obtain ⟨j, hj⟩ := he
    exact hl (Nat.zero_le _) hj
  | succ i ih =>
    obtain ⟨j, hj, h⟩ := hm _ ih
    exact hl h hj

end Kernel

end TopologyByExample.WeakProduct
