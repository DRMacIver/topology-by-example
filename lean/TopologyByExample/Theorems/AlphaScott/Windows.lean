/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.Ladder

/-!
# Sparse transitive approximations to the countable ordinals

Each countable ordinal has increasing finite sets of predecessors, together
with the ordinal itself, eventually including any given predecessor.
Membership at a given level carries the entire approximation of the member
at that level. The size of each approximation is sublinear in the level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter

namespace TopologyByExample.Alpha.SpectralModel

/-- The cardinality grows sublinearly in the index. -/
@[expose] def Sparse (S : ℕ → Set OmegaOne) : Prop :=
  ∀ k : ℕ, ∀ᶠ n in atTop, k * (S n).ncard ≤ n

/-- Sublinear growth is preserved by binary unions. -/
theorem Sparse.union {S T : ℕ → Set OmegaOne} (hs : Sparse S) (ht : Sparse T) :
    Sparse (fun n ↦ S n ∪ T n) := by
  intro k
  filter_upwards [hs (2 * k), ht (2 * k)] with n h₁ h₂
  rw [Nat.mul_assoc] at h₁ h₂
  calc
    _ ≤ k * ((S n).ncard + (T n).ncard) := Nat.mul_le_mul_left _ (ncard_union_le _ _)
    _ ≤ n := by rw [Nat.mul_add]; omega

/-- Sublinear growth is preserved by finite unions. -/
theorem Sparse.biUnion {I : Type*} {S : I → ℕ → Set OmegaOne} {F : Set I}
    (hf : F.Finite) (hs : ∀ i ∈ F, Sparse (S i)) :
    Sparse (fun n ↦ ⋃ i ∈ F, S i n) := by
  induction F, hf using Set.Finite.induction_on with
  | empty => simp [Sparse]
  | @insert i F _ _ ih =>
    simp only [biUnion_insert]
    exact (hs i (mem_insert _ _)).union (ih fun j hj ↦ hs j (mem_insert_of_mem _ hj))

namespace Window

private def ready (S : ℕ → ℕ → Set OmegaOne) (n k : ℕ) : Prop :=
  ∀ m ≥ n, k * (S k m).ncard ≤ m

open scoped Classical in
private def pace (S : ℕ → ℕ → Set OmegaOne) (n : ℕ) : ℕ :=
  Nat.findGreatest (ready S n) n

private theorem monotone_pace (S : ℕ → ℕ → Set OmegaOne) : Monotone (pace S) := by
  classical
  intro n m h
  exact Nat.findGreatest_mono (fun _ hk r hr ↦ hk _ (h.trans hr)) h

private theorem pace_eventually {S : ℕ → ℕ → Set OmegaOne} (hs : ∀ k, Sparse (S k)) (k : ℕ) :
    ∀ᶠ n in atTop, k ≤ pace S n := by
  classical
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hs k k)
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop N] with n hk hN
  exact Nat.le_findGreatest hk (show ready S n k from fun m hm ↦ hn m (hN.trans hm))

private theorem sparse_diagonal {S : ℕ → ℕ → Set OmegaOne} (hs : ∀ k, Sparse (S k)) :
    Sparse (fun n ↦ S (pace S n) n) := by
  classical
  intro k
  filter_upwards [pace_eventually hs k] with n hk
  have h : ready S n (pace S n) := Nat.findGreatest_spec (Nat.zero_le n)
    (show ready S n 0 from fun _ _ ↦ by simp)
  exact (Nat.mul_le_mul_right _ hk).trans (h n le_rfl)

private def initial (a : OmegaOne) (k : ℕ) : Set (Iio a) :=
  {i | ScottLadder.Stage.code a i.val < k}

private theorem finite_initial (a : OmegaOne) (k : ℕ) : (initial a k).Finite := by
  refine (finite_Iio k).of_injOn (f := fun i : Iio a ↦ ScottLadder.Stage.code a i)
    (fun _ hi ↦ hi) ?_
  exact fun i _ j _ h ↦ Subtype.ext (ScottLadder.Stage.code_inj a i.property j.property h)

private def sample (a : OmegaOne) (old : Iio a → ℕ → Set OmegaOne) (k n : ℕ) :
    Set OmegaOne :=
  {a} ∪ ⋃ i ∈ initial a k, old i n

private def next (a : OmegaOne) (old : Iio a → ℕ → Set OmegaOne) (n : ℕ) : Set OmegaOne :=
  sample a old (pace (sample a old) n) n

/-- The finite approximations, built in increasing order of the ordinal. -/
def window : OmegaOne → ℕ → Set OmegaOne :=
  wellFounded_lt.fix fun a old ↦ next a (fun i ↦ old i.val i.property)

private theorem window_eq (a : OmegaOne) :
    window a = next a (fun i ↦ window i.val) := by
  rw [window, WellFounded.fix_eq]

/-- All simultaneous requirements on the approximation of one ordinal. -/
structure Good (a : OmegaOne) : Prop where
  /-- Each level is finite. -/
  finite : ∀ n, (window a n).Finite
  /-- The ordinal is visible at every level. -/
  self : ∀ n, a ∈ window a n
  /-- The levels grow by inclusion. -/
  mono : Monotone (window a)
  /-- Each predecessor is eventually visible. -/
  covers : ∀ b < a, ∃ n, b ∈ window a n
  /-- A visible ordinal brings its whole approximation at the same level. -/
  closed : ∀ n, ∀ b ∈ window a n, window b n ⊆ window a n
  /-- The sizes of the levels grow sublinearly. -/
  sparse : Sparse (window a)

/-- The diagonal step preserves all the requirements. -/
theorem good (a : OmegaOne) : Good a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let S := sample a (fun i ↦ window i.val)
    have he (n : ℕ) : window a n = S (pace S n) n := congrFun (window_eq a) n
    have hs (k) : Sparse (S k) := by
      have h₀ : Sparse (fun _ ↦ {a}) := by
        intro j
        simpa using (eventually_ge_atTop j)
      exact h₀.union (Sparse.biUnion (finite_initial a k) fun i _ ↦
        (ih i.val i.property).sparse)
    constructor
    · intro n
      rw [he]
      exact (finite_singleton a).union ((finite_initial a _).biUnion fun i _ ↦
        (ih i.val i.property).finite n)
    · intro n
      rw [he]
      exact Or.inl rfl
    · intro n m h
      rw [he, he]
      refine union_subset_union Subset.rfl (biUnion_mono ?_ fun i _ ↦
        (ih i.val i.property).mono h)
      exact fun _ hi ↦ lt_of_lt_of_le hi (monotone_pace S h)
    · intro b hb
      let i : Iio a := ⟨b, hb⟩
      obtain ⟨n, hn⟩ := (pace_eventually hs (ScottLadder.Stage.code a b + 1)).exists
      refine ⟨n, ?_⟩
      rw [he]
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hn, (ih b hb).self n⟩)
    · intro n b hb
      rw [he] at hb ⊢
      rcases hb with rfl | hb
      · exact (he n).le
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hb
      exact fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨i, hi,
        (ih i.val i.property).closed n b hi' h⟩)
    · rw [window_eq a]
      exact sparse_diagonal hs

end Window

end TopologyByExample.Alpha.SpectralModel
