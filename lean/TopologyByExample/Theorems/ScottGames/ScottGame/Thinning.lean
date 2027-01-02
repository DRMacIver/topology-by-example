/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Supports

/-!
# Meeting countably many thinning requirements

Each task has a finite starting time. At stage n we thin the infinite
reservoir for the finitely many tasks with starting time n. Their
conclusions persist on subsets. Applied to every slot of every column,
this leaves a bounded number of initial exceptions per column.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.CoverFamilies

open SequentialScott.Tokens He

variable {H : CoverFamilies} {s t : ℚ} {J : Type}

private theorem many (h : s < t) (g : J → ℕ → Set OmegaOne)
    (hg : ∀ j n, H.allow t (g j n)) (F : Set J) (hf : F.Finite)
    (A : Set ℕ) (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ j ∈ F, H.allow s (⋃ i ∈ B, g j i) := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨A, Subset.rfl, ha, fun _ h ↦ h.elim⟩
  | @insert a F _ _ ih =>
    obtain ⟨B, hba, hb, he⟩ := ih
    obtain ⟨C, hcb, hc, he'⟩ := H.thin h (g a) (hg a) B hb
    refine ⟨C, hcb.trans hba, hc, ?_⟩
    rintro j (rfl | hj)
    · exact he'
    exact H.restrict le_rfl (iUnion₂_mono' fun i hi ↦ ⟨i, hcb hi, Subset.rfl⟩) (he j hj)

/-- Thin the task j from term b(j) on. -/
theorem simultaneous (h : s < t) (g : J → ℕ → Set OmegaOne)
    (hg : ∀ j n, H.allow t (g j n)) (b : J → ℕ) (hb : ∀ n, {j | b j ≤ n}.Finite) :
    ∃ r : ℕ → ℕ, (∀ i, i ≤ r i) ∧ ∀ j, H.allow s (⋃ i ≥ b j, g j (r i)) := by
  let T := {A : Set ℕ // A.Infinite}
  have step (n : ℕ) (A : T) :
      ∃ B : T, B.val ⊆ A.val ∧ ∀ j, b j ≤ n → H.allow s (⋃ i ∈ B.val, g j i) := by
    obtain ⟨B, hba, he, h'⟩ := many h g hg _ (hb n) A.val A.property
    exact ⟨⟨B, he⟩, hba, h'⟩
  choose f hs he using step
  let S : ℕ → T := Nat.rec ⟨univ, infinite_univ⟩ f
  have hm : Antitone fun i ↦ (S i).val := antitone_nat_of_succ_le fun i ↦ hs i _
  choose r hr hr' using fun i ↦ (S (i + 1)).property.exists_gt i
  refine ⟨r, fun i ↦ (hr' i).le, fun j ↦ H.restrict le_rfl ?_ (he (b j) (S (b j)) j le_rfl)⟩
  intro a ha
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp ha
  exact mem_iUnion₂.mpr ⟨r i, hm (Nat.succ_le_succ hi) (hr i), hi'⟩

/-- Slots for the narrow masks at a fixed height. -/
abbrev Slots (s : ℚ) :=
  Σ q : Cell × ℕ, Fin (quota (p s) q.1 q.2)

/-- We can afford this many exceptions before the tail uses one common cover. -/
def budget (s : ℚ) (c : Cell) (j : ℕ) := PacketScott.cost s (loc c j)

theorem finite_slots (s : ℚ) (n : ℕ) :
    {k : Slots s | budget s k.1.1 k.1.2 ≤ n}.Finite := by
  have hi : Function.Injective (fun q : Cell × ℕ ↦ loc q.1 q.2) := by
    rintro ⟨⟨c, i⟩, j⟩ ⟨⟨d, m⟩, k⟩ h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  have hf : {q : Cell × ℕ | budget s q.1 q.2 ≤ n}.Finite :=
    (PacketScott.finite_cost s n).preimage hi.injOn
  let A (q : Cell × ℕ) := (univ : Set (Fin (quota (p s) q.1 q.2)))
  exact (hf.sigma (t := A) (fun _ _ ↦ finite_univ)).subset fun _ h ↦ ⟨h, trivial⟩

/-- Combining N initial covers and one cover of the tail costs at most
(N + 1) m slots where m is the original width. -/
private theorem pack {N m : ℕ} (hm : 0 < m) (g : ℕ → ℕ → Set OmegaOne)
    (hg : ∀ i k, H.allow t (g i k)) (ht : s ≤ t)
    (hu : ∀ k < m, H.allow s (⋃ i ≥ N, g i k)) :
    ∃ G : ℕ → Set OmegaOne, (∀ k, H.allow s (G k)) ∧
      ∀ i k, k < m → ∃ a < (N + 1) * m, g i k ⊆ G a := by
  let B i k := if i < N then g i k else ⋃ l ≥ N, g l k
  let G a := B (a / m) (a % m)
  have hG (a) : H.allow s (G a) := by
    unfold G B
    split
    · exact H.restrict ht Subset.rfl (hg _ _)
    · exact hu _ (Nat.mod_lt _ hm)
  refine ⟨G, hG, fun i k hk ↦ ?_⟩
  let j := min i N
  have top : k + j * m < (N + 1) * m := by
    rw [Nat.succ_mul, Nat.add_comm k]
    exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_right m (min_le_right _ _)) hk
  refine ⟨_, top, ?_⟩
  rw [show G (k + j * m) = B j k by
    unfold G
    rw [Nat.add_mul_div_right _ _ hm, Nat.div_eq_of_lt hk, zero_add,
      Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hk]]
  rcases lt_or_ge i N with h | h
  · simp [B, j, min_eq_left h.le, h]
  simpa only [B, j, min_eq_right h, lt_self_iff_false, ↓reduceIte] using
    subset_iUnion₂ (s := fun l (_ : l ≥ N) ↦ g l k) i h

/-- Select a common subsequence of the length-n approximations. In every
cell the union of all its terms now fits the wide bound. -/
theorem widen_sequence (E : ℕ → Board OmegaOne)
    (h : ∀ i c, H.fits (high s) (p s) c (row (E i) c)) :
    ∃ r : ℕ → ℕ, (∀ i, i ≤ r i) ∧
      ∀ c, H.fits (low s) (u s) c (row (⋃ i, E (r i)) c) := by
  choose g hg he using fun c j i ↦ h i c j
  obtain ⟨r, hr, hu⟩ := simultaneous (lt_high s)
    (fun (k : Slots s) i ↦ g k.1.1 k.1.2 i k.2) (fun _ _ ↦ hg _ _ _ _)
    (fun k ↦ budget s k.1.1 k.1.2) (finite_slots s)
  refine ⟨r, hr, fun c j ↦ ?_⟩
  obtain ⟨G, hG, hcov⟩ := pack (N := budget s c j)
    (show 0 < quota (p s) c j from Nat.one_le_two_pow)
    (fun i k ↦ g c j (r i) k) (fun _ _ ↦ hg _ _ _ _) (lt_high s).le
    (fun k hk ↦ hu ⟨(c, j), ⟨k, hk⟩⟩)
  refine ⟨G, hG, fun a ha ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show (c, a) ∈ ⋃ i, E (r i) from ha)
  obtain ⟨k, hk, he'⟩ := he c j (r i) a hi
  obtain ⟨b, hb, hsub⟩ := hcov i k hk
  exact ⟨b, hb.trans_le (PacketScott.enough s (loc c j)), hsub he'⟩

end TopologyByExample.ScottGame.CoverFamilies
