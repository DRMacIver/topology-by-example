/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.AvoidReplies
public import TopologyByExample.Theorems.ScottGames.ScottGame.Replies

/-!
# A single selector works for all suitable compact carriers

Well-order the compact carriers without a closed Cantor image.
Each closed restriction is assigned to the first carrier in which
it is a closed restriction. These choices stabilize under refinement.
Consequently the point replies stabilize, without recording the history.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame.Replies

open FirstCountableScott

variable {X : Type*} [TopologicalSpace X]

private theorem in_carrier (K : Set X) (hk : K.Nonempty) (hc : IsCompact K)
    (h : ¬HasCantorImage K) :
    ∃ r : Set X → X, (∀ A, Restricts A K → A.Nonempty → r A ∈ A) ∧
      ∀ A : ℕ → Set X, Antitone A → (∀ n, Restricts (A n) K) → (∀ n, (A n).Nonempty) →
        ∃ y, ∀ᶠ n in atTop, r (A n) = y := by
  have := hk.to_subtype
  have := isCompact_iff_compactSpace.mp hc
  obtain ⟨s, hs, he⟩ := selector h
  let D (A : Set X) := (Subtype.val : K → X) ⁻¹' A
  have cl {A} (ha : Restricts A K) : IsClosed (D A) := by
    obtain ⟨C, hc, rfl⟩ := ha
    rw [show D (K ∩ C) = Subtype.val ⁻¹' C by ext; simp [D]]
    exact hc.preimage continuous_subtypeVal
  have ne {A} (ha : Restricts A K) (hn : A.Nonempty) : (D A).Nonempty :=
    ⟨⟨hn.some, ha.subset hn.some_mem⟩, hn.some_mem⟩
  refine ⟨fun A ↦ (s (D A)).val, fun A ha hn ↦ hs _ (cl ha) (ne ha hn), ?_⟩
  intro A ha hr hn
  obtain ⟨y, hy⟩ := he (D ∘ A) (fun _ _ h ↦ preimage_mono (ha h))
    (fun n ↦ cl (hr n)) (fun n ↦ ne (hr n) (hn n))
  exact ⟨y.val, hy.mono fun _ e ↦ congrArg Subtype.val e⟩

/-- No history, reference carrier, target point or given strategy is
needed to choose the reply to a refinement. -/
theorem survivor [Nonempty X] :
    ∃ r : Set X → X, (∀ A, A.Nonempty → r A ∈ A) ∧
      ∀ (K : Set X), IsCompact K → ¬HasCantorImage K →
        ∀ (A : ℕ → Set X), Restricts (A 0) K → (∀ n, (A n).Nonempty) →
          (∀ n, Restricts (A (n + 1)) (A n)) →
          ∃ y, (∀ n, y ∈ A n) ∧ ∀ᶠ n in atTop, r (A n) = y := by
  classical
  let G := {K : Set X | K.Nonempty ∧ IsCompact K ∧ ¬HasCantorImage K}
  choose s hs he using fun K : G ↦ in_carrier K.val K.property.1
    K.property.2.1 K.property.2.2
  let D (A : Set X) := {K : G | Restricts A K.val}
  have wf : WellFounded (@WellOrderingRel G) := IsWellOrder.wf
  choose S hS hm using fun A (ha : (D A).Nonempty) ↦ wf.has_min _ ha
  let r (A : Set X) := if h : (D A).Nonempty then s (S A h) A else
    if ha : A.Nonempty then ha.some else Classical.arbitrary X
  have leg (A : Set X) (ha : A.Nonempty) : r A ∈ A := by
    by_cases h : (D A).Nonempty
    · rw [show r A = s (S A h) A by simp [r, h]]
      exact hs _ _ (hS _ h) ha
    simpa only [r, dite_eq_right h, dite_eq_left ha] using ha.some_mem
  refine ⟨r, leg, ?_⟩
  intro K hk hc A h0 hn hr
  have res {i j : ℕ} (h : i ≤ j) : Restricts (A j) (A i) := by
    induction h with
    | refl => exact Restricts.refl _
    | step _ ih => exact (hr _).trans ih
  have hD (i : ℕ) : (D (A i)).Nonempty :=
    ⟨⟨K, (hn 0).mono h0.subset, hk, hc⟩, (res (Nat.zero_le i)).trans h0⟩
  let T (n : ℕ) := S (A n) (hD n)
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := wf.has_min (range T) (range_nonempty _)
  have tail (n : ℕ) : Restricts (A (n + j)) (T j).val :=
    (res (Nat.le_add_left _ _)).trans (hS _ (hD j))
  have ht (n : ℕ) : T (n + j) = T j :=
    ((trichotomous_of WellOrderingRel _ _).resolve_left
      (hj _ (mem_range_self (n + j)))).resolve_right (hm _ (hD _) _ (tail n))
  obtain ⟨y, hy⟩ := he (T j) (fun n ↦ A (n + j))
    (fun _ _ h ↦ (res (Nat.add_le_add_right h j)).subset) tail (fun _ ↦ hn _)
  have st : ∀ᶠ n in atTop, r (A n) = y := by
    obtain ⟨b, hb⟩ := eventually_atTop.mp hy
    refine eventually_atTop.mpr ⟨b + j, fun n h ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' (le_trans (Nat.le_add_left _ _) h)
    rw [show r (A (m + j)) = s (T (m + j)) (A (m + j)) by
      simp [r, T, hD], ht m]
    exact hb _ (Nat.le_of_add_le_add_right h)
  refine ⟨y, fun n ↦ ?_, st⟩
  obtain ⟨i, heq, hi⟩ := (st.and (eventually_ge_atTop n)).exists
  exact heq ▸ (res hi).subset (leg _ (hn i))

/-- Applying the actual point game to descending restrictions.
The conclusion needs only *one* survivor above the target. -/
theorem play {x : X} {u : Moves X} (hw : ∀ z : ℕ → X,
    (∀ n, z n ∈ u n (fun i ↦ z i)) → Tendsto z atTop (𝓝 x)) :
    ∃ r : Set X → X, (∀ A, A.Nonempty → r A ∈ A) ∧
      ∀ (K : Set X), IsCompact K → ¬HasCantorImage K →
        ∀ (A : ℕ → Set X), Restricts (A 0) K → (∀ n, (A n).Nonempty) →
          (∀ n, Restricts (A (n + 1)) (A n)) →
          (∀ n, A n ⊆ u n (fun i ↦ r (A i))) →
          ∃ y, (∀ n, y ∈ A n) ∧ SpecLE x y := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨r, hr, he⟩ := survivor (X := X)
  refine ⟨r, hr, fun K hk hc A h0 hn hl hu ↦ ?_⟩
  obtain ⟨y, hy, h⟩ := he K hk hc A h0 hn hl
  have ht := hw (fun n ↦ r (A n)) fun n ↦ hu n (hr _ (hn n))
  refine ⟨y, hy, specLE_iff_forall_isOpen.mpr fun U ho hx ↦ ?_⟩
  obtain ⟨i, e, hi⟩ := (h.and (ht.eventually (ho.mem_nhds hx))).exists
  exact e ▸ hi

end TopologyByExample.ScottGame.Replies
