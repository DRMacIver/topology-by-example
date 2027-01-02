/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Subbase

/-!
# Combining strategies and transporting plays

A finite union of targets can be handled by playing their strategies
together. On a turn assigned elsewhere use a fixed point in the target.
Taking all finitely many ways of replacing earlier replies by that point
lets the player do this without retaining the assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.ScottGame.WinsAround

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
variable {K L : Set X}

private def padded (x : X) (u : Moves X) : Moves X :=
  fun n h ↦ ⋂ b : Fin n → Bool, u n (fun i ↦ if b i then h i else x)

private theorem pad (h : WinsAround K) (x : X) (hx : x ∈ K) :
    ∃ u : Moves X, (∀ n a, IsOpen (u n a) ∧ K ⊆ u n a) ∧
      ∀ z : ℕ → X, ∀ V, IsOpen V → K ⊆ V →
      ∀ᶠ n in atTop, z n ∈ u n (fun i ↦ z i) → z n ∈ V := by
  classical
  obtain ⟨u, hu, hw⟩ := h
  refine ⟨padded x u, fun n a ↦ ⟨isOpen_iInter_of_finite fun _ ↦ (hu n _).1,
    fun _ hy ↦ mem_iInter.mpr fun _ ↦ (hu n _).2 hy⟩, fun z V ho hv ↦ ?_⟩
  let b (i : ℕ) := decide (z i ∈ padded x u i (fun j ↦ z j))
  let y (i : ℕ) := if b i then z i else x
  have hy (n) : y n ∈ u n (fun i ↦ y i) := by
    unfold y
    split
    next h =>
      have hm : z n ∈ padded x u n (fun i ↦ z i) := of_decide_eq_true h
      exact mem_iInter.mp hm (fun i ↦ b i)
    exact (hu n _).2 hx
  filter_upwards [hw y hy V ho hv] with n hn hm
  simpa only [y, b, decide_eq_true_eq, ite_eq_left hm] using hn

theorem union (hk : WinsAround K) (hl : WinsAround L) : WinsAround (K ∪ L) := by
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simpa using hl
  rcases L.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · simpa using hk
  obtain ⟨u, hu, hw⟩ := pad hk x hx
  obtain ⟨v, hv, hv'⟩ := pad hl y hy
  refine ⟨fun n a ↦ u n a ∪ v n a, fun n a ↦
    ⟨(hu n a).1.union (hv n a).1, union_subset_union (hu n a).2 (hv n a).2⟩,
    fun z hz V ho hs ↦ ?_⟩
  filter_upwards [hw z V ho (union_subset_iff.mp hs).1,
    hv' z V ho (union_subset_iff.mp hs).2] with n h₁ h₂
  exact (hz n).elim h₁ h₂

theorem finite [WSpace X] (hk : K.Finite) : WinsAround K := by
  classical
  induction K, hk using Set.Finite.induction_on with
  | empty => exact of_open isOpen_empty
  | @insert x s _ _ ih =>
    rw [← singleton_union]
    exact (wSpace_iff.mp inferInstance x).union ih

/-- Translate replies by r and lift the open moves by T. The final
hypothesis only has to hold on legal replies. -/
theorem transfer (hk : WinsAround K) {A : Set Y} (r : Y → X) (T : Set X → Set Y)
    (ht : ∀ U, IsOpen U → K ⊆ U → IsOpen (T U) ∧ A ⊆ T U ∧ T U ⊆ r ⁻¹' U)
    (hv : ∀ V, IsOpen V → A ⊆ V → ∃ O, IsOpen O ∧ K ⊆ O ∧
      ∀ U, T U ∩ r ⁻¹' O ⊆ V) : WinsAround A := by
  obtain ⟨u, hu, hw⟩ := hk
  have h (n a) := ht _ (hu n a).1 (hu n a).2
  refine ⟨fun n b ↦ T (u n (r ∘ b)), fun n _ ↦ ⟨(h n _).1, (h n _).2.1⟩,
    fun z hz V ho ha ↦ ?_⟩
  obtain ⟨O, ho', hk', hm⟩ := hv V ho ha
  filter_upwards [hw (r ∘ z) (fun n ↦ (h n _).2.2 (hz n)) O ho' hk'] with n hn
  exact hm _ ⟨hz n, hn⟩

theorem image [Nonempty X] (hk : WinsAround K) {f : X → Y}
    (hc : Continuous f) (hf : Function.Injective f) (ho : IsOpenMap f) :
    WinsAround (f '' K) := by
  have hr := Function.leftInverse_invFun hf
  apply hk.transfer (Function.invFun f) (fun U ↦ f '' U)
  · intro U hu hs
    refine ⟨ho _ hu, image_mono hs, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact show Function.invFun f (f x) ∈ U by rwa [hr x]
  intro V hv hs
  refine ⟨_, hv.preimage hc, Set.image_subset_iff.mp hs, fun _ ↦ ?_⟩
  rintro _ ⟨⟨x, _, rfl⟩, hx⟩
  change f (Function.invFun f (f x)) ∈ V at hx
  rwa [hr x] at hx

end TopologyByExample.ScottGame.WinsAround
