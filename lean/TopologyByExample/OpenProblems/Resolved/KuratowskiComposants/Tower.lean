/-
Copyright (c) 2026 Conrad Conrad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Conrad Conrad
-/
module

public import TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.Step
public import Mathlib.Data.Rat.Denumerable


/-!
# The tower of bonding maps

We iterate the extension lemma to build bonding maps `f (n+1) : [0,1] → [0,1]`
(as functions `ℝ → ℝ`) together with the separation property at every level and
a density property for the points to which the marked sets are collapsed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Conrad Conrad.
-/

@[expose] public section


open Set Function

namespace TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

/-- The unit interval. -/
noncomputable abbrev I01 : Set ℝ := Icc 0 1

/-- The unmarked middle half. -/
noncomputable abbrev Lmid : Set ℝ := Icc (1 / 4) (3 / 4)

lemma Lmid_subset : Lmid ⊆ I01 := Icc_subset_Icc (by norm_num) (by norm_num)

/-- `pr f j n` is the composite `f (j+1) ∘ ⋯ ∘ f n` from level `n` down to level `j`. -/
def pr (f : ℕ → ℝ → ℝ) (j : ℕ) : ℕ → ℝ → ℝ
  | 0 => id
  | n + 1 => if j ≤ n then pr f j n ∘ f (n + 1) else id

variable {f g : ℕ → ℝ → ℝ} {j k n : ℕ}

lemma pr_succ' (f : ℕ → ℝ → ℝ) (j n : ℕ) :
    pr f j (n + 1) = if j ≤ n then pr f j n ∘ f (n + 1) else id := rfl

lemma pr_succ (h : j ≤ n) : pr f j (n + 1) = pr f j n ∘ f (n + 1) := by
  rw [pr_succ', ite_eq_left h]

lemma pr_succ_apply (h : j ≤ n) (s : ℝ) : pr f j (n + 1) s = pr f j n (f (n + 1) s) := by
  rw [pr_succ h]; rfl

lemma pr_self (f : ℕ → ℝ → ℝ) (j : ℕ) : pr f j j = id := by
  cases j with
  | zero => rfl
  | succ j => rw [pr_succ', ite_eq_right (by omega)]

lemma pr_congr (h : ∀ i, i ≤ n → f i = g i) (j : ℕ) : pr f j n = pr g j n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pr_succ', pr_succ', ih (fun i hi => h i (by omega)), h (n + 1) le_rfl]

lemma pr_continuous (h : ∀ i, 1 ≤ i → i ≤ n → Continuous (f i)) (j : ℕ) :
    Continuous (pr f j n) := by
  induction n with
  | zero => exact continuous_id
  | succ n ih =>
    rw [pr_succ']
    split_ifs
    · exact (ih (fun i h1 h2 => h i h1 (by omega))).comp (h (n + 1) (by omega) le_rfl)
    · exact continuous_id

lemma pr_mem (h : ∀ i, 1 ≤ i → i ≤ n → ∀ s, f i s ∈ I01) (j : ℕ) {s : ℝ} (hs : s ∈ I01) :
    pr f j n s ∈ I01 := by
  induction n generalizing s with
  | zero => exact hs
  | succ n ih =>
    rw [pr_succ']
    split_ifs
    · exact ih (fun i h1 h2 => h i h1 (by omega)) (h (n + 1) (by omega) le_rfl s)
    · exact hs

lemma pr_surjOn (h : ∀ i, 1 ≤ i → i ≤ n → SurjOn (f i) Lmid I01) (j : ℕ) :
    SurjOn (pr f j n) I01 I01 := by
  induction n with
  | zero => exact fun y hy => ⟨y, hy, rfl⟩
  | succ n ih =>
    rw [pr_succ']
    split_ifs
    · intro y hy
      obtain ⟨z, hz, rfl⟩ := ih (fun i h1 h2 => h i h1 (by omega)) hy
      obtain ⟨s, hs, rfl⟩ := h (n + 1) (by omega) le_rfl hz
      exact ⟨s, Lmid_subset hs, rfl⟩
    · exact fun y hy => ⟨y, hy, rfl⟩

/-- `Fset f j n`: points of level `n` whose images at levels `j < i ≤ n` are all unmarked. -/
def Fset (f : ℕ → ℝ → ℝ) (j n : ℕ) : Set ℝ :=
  {s | s ∈ I01 ∧ ∀ i, j < i → i ≤ n → pr f i n s ∈ Lmid}

lemma Fset_self (f : ℕ → ℝ → ℝ) (n : ℕ) : Fset f n n = I01 := by
  ext s
  exact ⟨fun h => h.1, fun h => ⟨h, fun i h1 h2 => absurd h1 (by omega)⟩⟩

lemma Fset_mono (f : ℕ → ℝ → ℝ) (n : ℕ) (h : j ≤ k) : Fset f j n ⊆ Fset f k n :=
  fun _ hs => ⟨hs.1, fun i h1 h2 => hs.2 i (by omega) h2⟩

lemma Fset_succ (hj : j ≤ n) (hmem : ∀ s, f (n + 1) s ∈ I01) :
    Fset f j (n + 1) = Lmid ∩ f (n + 1) ⁻¹' Fset f j n := by
  ext s
  constructor
  · rintro ⟨-, h⟩
    refine ⟨?_, hmem s, fun i hji hin => ?_⟩
    · have := h (n + 1) (by omega) le_rfl
      rwa [pr_self] at this
    · have := h i hji (by omega)
      rwa [pr_succ_apply hin] at this
  · rintro ⟨hsL, -, h⟩
    refine ⟨Lmid_subset hsL, fun i hji hin => ?_⟩
    rcases Nat.lt_or_ge n i with hi | hi
    · obtain rfl : i = n + 1 := by omega
      rw [pr_self]; exact hsL
    · rw [pr_succ_apply hi]; exact h i hji hi

lemma Fset_congr (h : ∀ i, i ≤ n → f i = g i) (j : ℕ) : Fset f j n = Fset g j n := by
  ext s
  simp only [Fset, mem_ofPred_eq, pr_congr h]

lemma Fset_closed (h : ∀ i, 1 ≤ i → i ≤ n → Continuous (f i)) (j : ℕ) :
    IsClosed (Fset f j n) := by
  have : Fset f j n = I01 ∩ ⋂ i, ⋂ (_ : j < i), ⋂ (_ : i ≤ n), pr f i n ⁻¹' Lmid := by
    ext s
    simp only [Fset, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_preimage]
  rw [this]
  refine isClosed_Icc.inter (isClosed_iInter fun i => isClosed_iInter fun _ =>
    isClosed_iInter fun _ => isClosed_Icc.preimage (pr_continuous h i))

/-- The inductive invariant at level `n`. -/
structure Valid (n : ℕ) (f : ℕ → ℝ → ℝ) : Prop where
  cont : ∀ i, 1 ≤ i → i ≤ n → Continuous (f i)
  mem : ∀ i, 1 ≤ i → i ≤ n → ∀ s, f i s ∈ I01
  surj : ∀ i, 1 ≤ i → i ≤ n → SurjOn (f i) Lmid I01
  const : ∀ i, 1 ≤ i → i ≤ n → ∀ s, s ≤ 1 / 4 ∨ 3 / 4 ≤ s → f i s = f i 0
  inv : ∀ j, j ≤ n → ∀ y ∈ Fset f j n, ∃ a b, a ≤ y ∧ y ≤ b ∧ Icc a b ⊆ Fset f j n ∧
    SurjOn (pr f j n) (Icc a b) I01
  sep : ∀ j, j ≤ n → ∀ u v, u ∈ I01 → v ∈ I01 → u ∉ Fset f j n → v ∉ Fset f j n →
    pr f j n u ≠ pr f j n v → SurjOn (pr f j n) (uIcc u v) I01

lemma Valid.congr (hv : Valid n f) (h : ∀ i, i ≤ n → f i = g i) : Valid n g := by
  refine ⟨fun i h1 h2 => h i h2 ▸ hv.cont i h1 h2, fun i h1 h2 => h i h2 ▸ hv.mem i h1 h2,
    fun i h1 h2 => h i h2 ▸ hv.surj i h1 h2, fun i h1 h2 => h i h2 ▸ hv.const i h1 h2,
    fun j hj => ?_, fun j hj => ?_⟩
  · rw [← Fset_congr h, ← pr_congr h]; exact hv.inv j hj
  · rw [← Fset_congr h, ← pr_congr h]; exact hv.sep j hj

lemma valid_zero (f : ℕ → ℝ → ℝ) : Valid 0 f := by
  refine ⟨fun i h1 h2 => absurd h1 (by omega), fun i h1 h2 => absurd h1 (by omega),
    fun i h1 h2 => absurd h1 (by omega), fun i h1 h2 => absurd h1 (by omega), ?_, ?_⟩
  · intro j hj y hy
    obtain rfl : j = 0 := by omega
    rw [Fset_self] at hy ⊢
    exact ⟨0, 1, hy.1, hy.2, subset_rfl, fun z hz => ⟨z, hz, rfl⟩⟩
  · intro j hj u v hu _ huF
    obtain rfl : j = 0 := by omega
    rw [Fset_self] at huF
    exact absurd hu huF

lemma valid_step (hv : Valid n g) {x : ℝ} (hx : x ∈ I01) :
    ∃ h : ℝ → ℝ, h 0 = x ∧ Valid (n + 1) (update g (n + 1) h) := by
  obtain ⟨h, hcont, hmem, hsurj, hl, hr, hinv, hsep⟩ :=
    step n (fun j => Fset g j n) (fun j => pr g j n)
      (fun j k hjk _ => Fset_mono g n hjk) (Fset_self g n)
      (fun j _ => Fset_closed hv.cont j) hv.inv hv.sep x hx
  have hh0 : h 0 = x := hl 0 (by norm_num)
  refine ⟨h, hh0, ?_⟩
  set f' := update g (n + 1) h with hf'
  have hagree : ∀ i, i ≤ n → f' i = g i := fun i hi => update_of_ne (by omega) _ _
  have hnew : f' (n + 1) = h := update_self _ _ _
  have hprn : ∀ j, pr f' j n = pr g j n := pr_congr hagree
  have hFn : ∀ j, Fset f' j n = Fset g j n := Fset_congr hagree
  have hFsucc : ∀ j, j ≤ n → Fset f' j (n + 1) = Lmid ∩ h ⁻¹' Fset g j n := by
    intro j hj
    rw [Fset_succ hj (by rw [hnew]; exact hmem), hnew, hFn]
  have hprsucc : ∀ j, j ≤ n → pr f' j (n + 1) = pr g j n ∘ h := by
    intro j hj
    rw [pr_succ hj, hnew, hprn]
  have hcase : ∀ i, 1 ≤ i → i ≤ n + 1 → (i ≤ n ∧ f' i = g i) ∨ (i = n + 1 ∧ f' i = h) := by
    intro i _ hi
    rcases Nat.lt_or_ge n i with h' | h'
    · obtain rfl : i = n + 1 := by omega
      exact Or.inr ⟨rfl, hnew⟩
    · exact Or.inl ⟨h', hagree i h'⟩
  refine ⟨fun i h1 h2 => ?_, fun i h1 h2 => ?_, fun i h1 h2 => ?_, fun i h1 h2 => ?_,
    fun j hj => ?_, fun j hj => ?_⟩
  · rcases hcase i h1 h2 with ⟨h3, h4⟩ | ⟨-, h4⟩ <;> rw [h4]
    · exact hv.cont i h1 h3
    · exact hcont
  · rcases hcase i h1 h2 with ⟨h3, h4⟩ | ⟨-, h4⟩ <;> rw [h4]
    · exact hv.mem i h1 h3
    · exact hmem
  · rcases hcase i h1 h2 with ⟨h3, h4⟩ | ⟨-, h4⟩ <;> rw [h4]
    · exact hv.surj i h1 h3
    · exact hsurj
  · rcases hcase i h1 h2 with ⟨h3, h4⟩ | ⟨-, h4⟩ <;> rw [h4]
    · exact hv.const i h1 h3
    · intro s hs
      rw [hh0]
      rcases hs with hs | hs
      · exact hl s hs
      · exact hr s hs
  · rcases Nat.lt_or_ge n j with h' | h'
    · obtain rfl : j = n + 1 := by omega
      intro y hy
      rw [Fset_self] at hy ⊢
      rw [pr_self]
      exact ⟨0, 1, hy.1, hy.2, subset_rfl, fun z hz => ⟨z, hz, rfl⟩⟩
    · rw [hFsucc j h', hprsucc j h']
      intro y hy
      exact hinv j h' y hy.1 hy.2
  · rcases Nat.lt_or_ge n j with h' | h'
    · obtain rfl : j = n + 1 := by omega
      intro u v hu _ huF
      rw [Fset_self] at huF
      exact absurd hu huF
    · rw [hFsucc j h', hprsucc j h']
      intro u v _ _ hu hv' hne
      exact hsep j h' u v hu hv' hne

/-- The task handled at stage `n`: a level, a rational centre and a precision.
Every task is handled at infinitely many stages. -/
def task (n : ℕ) : ℕ × ℚ × ℕ := Denumerable.ofNat _ (Nat.unpair n).1

open Classical in
/-- Auxiliary: a point of `[0,1]` whose `q`-image is close to the centre of task `n`. -/
noncomputable def target' (q : ℝ → ℝ) (n : ℕ) : ℝ :=
  if h : ∃ x ∈ I01, |q x - (task n).2.1| < 1 / ((task n).2.2 + 1 : ℝ) then h.choose else 0

/-- The point to which the marked set of level `n + 1` is collapsed. -/
noncomputable def target (g : ℕ → ℝ → ℝ) (n : ℕ) : ℝ := target' (pr g (task n).1 n) n

lemma target_mem (g : ℕ → ℝ → ℝ) (n : ℕ) : target g n ∈ I01 := by
  unfold target target'
  split_ifs with h
  · exact h.choose_spec.1
  · exact ⟨le_rfl, zero_le_one⟩

lemma target_spec (g : ℕ → ℝ → ℝ) (n : ℕ)
    (h : ∃ x ∈ I01, |pr g (task n).1 n x - (task n).2.1| < 1 / ((task n).2.2 + 1 : ℝ)) :
    |pr g (task n).1 n (target g n) - (task n).2.1| < 1 / ((task n).2.2 + 1 : ℝ) := by
  unfold target target'
  rw [dite_eq_left h]
  exact h.choose_spec.2

lemma target_congr (h : ∀ i, i ≤ n → f i = g i) : target f n = target g n := by
  unfold target
  rw [pr_congr h]

/-- The sequence of partial towers. -/
noncomputable def seq : (n : ℕ) → {g : ℕ → ℝ → ℝ // Valid n g}
  | 0 => ⟨fun _ => id, valid_zero _⟩
  | n + 1 =>
    ⟨update (seq n).val (n + 1) (valid_step (seq n).property (target_mem (seq n).val n)).choose,
      (valid_step (seq n).property (target_mem (seq n).val n)).choose_spec.2⟩

/-- The bonding maps. -/
noncomputable def bond (i : ℕ) : ℝ → ℝ := (seq i).val i

lemma seq_succ_val (n : ℕ) : (seq (n + 1)).val =
    update (seq n).val (n + 1)
      (valid_step (seq n).property (target_mem (seq n).val n)).choose := rfl

lemma seq_stable (n i : ℕ) (hi : i ≤ n) : (seq n).val i = bond i := by
  induction n with
  | zero =>
    obtain rfl : i = 0 := by omega
    rfl
  | succ n ih =>
    rcases Nat.lt_or_ge n i with h | h
    · obtain rfl : i = n + 1 := by omega
      rfl
    · rw [seq_succ_val, update_of_ne (by omega), ih h]

lemma bond_valid (n : ℕ) : Valid n bond := (seq n).property.congr (seq_stable n)

lemma bond_zero (n : ℕ) : bond (n + 1) 0 = target bond n := by
  have h1 : bond (n + 1) = (valid_step (seq n).property (target_mem (seq n).val n)).choose := by
    unfold bond
    rw [seq_succ_val, update_self]
  rw [h1, (valid_step (seq n).property (target_mem (seq n).val n)).choose_spec.1]
  exact target_congr (seq_stable n)

/-- The properties of the tower used in the topological part. -/
structure Tower (f : ℕ → ℝ → ℝ) : Prop where
  cont : ∀ n, Continuous (f (n + 1))
  mem : ∀ n s, f (n + 1) s ∈ I01
  surj : ∀ n, SurjOn (f (n + 1)) Lmid I01
  const : ∀ n s, s ≤ 1 / 4 ∨ 3 / 4 ≤ s → f (n + 1) s = f (n + 1) 0
  sep : ∀ n j, j ≤ n → ∀ u v, u ∈ I01 → v ∈ I01 → u ∉ Fset f j n → v ∉ Fset f j n →
    pr f j n u ≠ pr f j n v → SurjOn (pr f j n) (uIcc u v) I01
  dense : ∀ (k m : ℕ) (z ε : ℝ), z ∈ I01 → 0 < ε →
    ∃ n, m ≤ n ∧ k ≤ n ∧ |pr f k n (f (n + 1) 0) - z| < ε

theorem tower_exists : ∃ f : ℕ → ℝ → ℝ, Tower f := by
  refine ⟨bond, fun n => (bond_valid (n + 1)).cont (n + 1) (by omega) le_rfl,
    fun n => (bond_valid (n + 1)).mem (n + 1) (by omega) le_rfl,
    fun n => (bond_valid (n + 1)).surj (n + 1) (by omega) le_rfl,
    fun n => (bond_valid (n + 1)).const (n + 1) (by omega) le_rfl,
    fun n => (bond_valid n).sep, ?_⟩
  intro k m z ε hz hε
  obtain ⟨M, hM⟩ := exists_nat_one_div_lt (half_pos hε)
  have hMpos : (0 : ℝ) < 1 / ((M : ℝ) + 1) := by positivity
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (sub_lt_self z hMpos)
  obtain ⟨τ, hτ⟩ : ∃ τ, Denumerable.ofNat (ℕ × ℚ × ℕ) τ = (k, r, M) :=
    ⟨_, Denumerable.ofNat_encode _⟩
  set n := Nat.pair τ (max m k) with hn
  have htask : task n = (k, r, M) := by
    unfold task
    rw [hn, Nat.unpair_pair]
    exact hτ
  have hle : max m k ≤ n := Nat.right_le_pair _ _
  have hkn : k ≤ n := (le_max_right m k).trans hle
  have hex : ∃ x ∈ I01, |pr bond (task n).1 n x - (task n).2.1| <
      1 / ((task n).2.2 + 1 : ℝ) := by
    obtain ⟨x, hx, hxz⟩ := pr_surjOn (bond_valid n).surj k hz
    refine ⟨x, hx, ?_⟩
    rw [htask]
    simp only
    rw [hxz, abs_lt]
    constructor <;> linarith
  have hspec := target_spec bond n hex
  rw [htask] at hspec
  simp only at hspec
  refine ⟨n, (le_max_left m k).trans hle, hkn, ?_⟩
  rw [bond_zero]
  rw [abs_lt] at hspec ⊢
  constructor <;> linarith [hspec.1, hspec.2]

end TopologyByExample.OpenProblems.Resolved.KuratowskiComposants
