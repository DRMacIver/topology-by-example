/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsModel

/-!
# Finite paths through prescribed tower differences

For finitely many cuts below i, choose a strictly increasing sequence of
labels in the corresponding successive differences, missing all exceptions
to the inclusions modulo finite sets. Work inside a transitive model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace Walk

open Filter IntervalOrder

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T W i : ZFSet.{u}}

/-- At the label k the walk crosses the cut x exactly once. -/
@[expose] def Pass (w T W k x y : ZFSet.{u}) : Prop :=
  ∃ b ∈ w, ZFSet.pair k b ∈ W ∧ ∀ n ∈ w, ZFSet.pair k n ∈ W →
    (ZFSet.pair x n ∈ T ↔ n ∈ b) ∧ (ZFSet.pair y n ∈ T ↔ n ∈ b ∨ n = b)

/-- Every label of the walk is on the low side of cut i. -/
@[expose] def Low (w T W k i : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ZFSet.pair k n ∈ W → ZFSet.pair i n ∈ T

/-- A walk avoiding all small labels. -/
@[expose] def High (w W k m : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ZFSet.pair k n ∈ W → m ∈ n

/-- W codes all finite subsets of the natural numbers. -/
structure Lists (W : ZFSet.{u}) : Prop where
  finite : ∀ k ∈ ZFSet.omega.{u}, {n | n ∈ ZFSet.omega.{u} ∧ ZFSet.pair k n ∈ W}.Finite
  onto : ∀ S : Set ZFSet.{u}, S.Finite → (∀ n ∈ S, n ∈ ZFSet.omega.{u}) →
    ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair k n ∈ W ↔ n ∈ S

private theorem incl (h : Strict ZFSet.omega (aleph1In N) T)
    {i j : ZFSet.{u}} (hi : i ∈ aleph1In N) (hj : j ∈ aleph1In N) (hs : i ⊆ j) :
    ∀ᶠ n : ℕ in atTop, ZFSet.pair i (zfNat n) ∈ T → ZFSet.pair j (zfNat n) ∈ T := by
  rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (isOrdinal_aleph1In.mem hj)
    with he | rfl | he
  · obtain ⟨m, hm, hu⟩ := (h.2 _ hi _ hj he).1
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact (eventually_gt_atTop m).mono fun n hn ↦ hu _ (zfNat_mem_omega n) (zfNat_mem_iff.mpr hn)
  · exact Eventually.of_forall fun _ a ↦ a
  exact (ZFSet.mem_irrefl _ (hs he)).elim

private theorem pick (h : Strict ZFSet.omega (aleph1In N) T)
    (S : Set ZFSet.{u}) (hs : S.Finite) (hS : ∀ x ∈ S, x ∈ aleph1In N)
    (β : ZFSet.{u}) (hβ : β ∈ aleph1In N) (m : ℕ) :
    ∃ n > m, ∀ x ∈ S, (ZFSet.pair x (zfNat n) ∈ T ↔ β.rank < x.rank) ∧
      (ZFSet.pair (insert x x) (zfNat n) ∈ T ↔ β.rank ≤ x.rank) := by
  let O := aleph1In N
  have ho := isOrdinal_aleph1In (M := N)
  have succ := (isLimitOrdinal_aleph1In (M := N)).2.2
  let U := S ∪ (fun x ↦ insert x x) '' S
  have hu : U.Finite := hs.union (hs.image _)
  have hall : ∀ᶠ n : ℕ in atTop, ∀ x ∈ U,
      (ZFSet.pair (insert β β) (zfNat n) ∈ T → ZFSet.pair β (zfNat n) ∉ T →
        (ZFSet.pair x (zfNat n) ∈ T ↔ β ∈ x)) := by
    apply (eventually_all_finite hu).mpr
    intro x hx
    have hx' : x ∈ O := hx.elim (hS _) fun ⟨a, ha, he⟩ ↦ he ▸ succ _ (hS a ha)
    by_cases hlt : β ∈ x
    · have hs : insert β β ⊆ x := by
        intro a ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
        exacts [hlt, (ho.mem hx').isTransitive _ hlt ha]
      exact (incl h (succ _ hβ) hx' hs).mono fun _ hh h₁ _ ↦ iff_of_true (hh h₁) hlt
    have hs : x ⊆ β := by
      rcases (ho.mem hx').mem_trichotomous (ho.mem hβ) with hl | rfl | hl
      exacts [(ho.mem hβ).isTransitive _ hl, fun _ h ↦ h, (hlt hl).elim]
    exact (incl h hx' hβ hs).mono fun _ hh _ hn ↦ iff_of_false (fun h ↦ hn (hh h)) hlt
  obtain ⟨b, hb⟩ := eventually_atTop.mp hall
  obtain ⟨k, hk, hk', h₁, h₂⟩ :=
    (h.2 _ hβ _ (succ _ hβ) (ZFSet.mem_insert _ _)).2 _ (zfNat_mem_omega (max m b))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨hm, hn⟩ := max_lt_iff.mp (zfNat_mem_iff.mp hk')
  have hh := fun x hx ↦ hb n hn.le x hx h₁ h₂
  refine ⟨n, hm, fun x hx ↦ ⟨(hh x (.inl hx)).trans
    ((ho.mem hβ).rank_lt_iff_mem (ho.mem (hS _ hx))).symm, ?_⟩⟩
  rw [hh _ (.inr (Set.mem_image_of_mem _ hx)), ZFSet.mem_insert_iff]
  constructor
  · rintro (rfl | h)
    exacts [le_rfl, (ZFSet.rank_lt_of_mem h).le]
  intro h
  rcases (ho.mem hβ).mem_trichotomous (ho.mem (hS _ hx)) with hl | he | hl
  exacts [.inr hl, .inl he, (h.not_gt (ZFSet.rank_lt_of_mem hl)).elim]

private theorem increasing_choice (P : Ordinal.{u} → ℕ → Prop)
    (hp : ∀ β m, ∃ n > m, P β n) (m : ℕ) (F : Finset Ordinal.{u}) :
    ∃ f : Ordinal.{u} → ℕ, StrictMonoOn f F ∧ ∀ α ∈ F, m < f α ∧ P α (f α) := by
  classical
  induction F using Finset.induction_on_max with
  | empty => exact ⟨fun _ ↦ 0, by simp [StrictMonoOn], by simp⟩
  | insert a s ha ih =>
    obtain ⟨f, hf, hfp⟩ := ih
    obtain ⟨n, hn, hnp⟩ := hp a (max m (s.sup f))
    let g := Function.update f a n
    have he (i) (hi : i ∈ s) : g i = f i := Function.update_of_ne (ha i hi).ne _ _
    have hg : g a = n := Function.update_self _ _ _
    refine ⟨g, ?_, ?_⟩
    · intro i hi j hj hij
      rcases Finset.mem_insert.mp hi with rfl | hi₁
      · rcases Finset.mem_insert.mp hj with rfl | hj
        · exact (lt_irrefl _ hij).elim
        exact (hij.asymm (ha _ hj)).elim
      rw [he i hi₁]
      rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [hg]
        exact (Finset.le_sup hi₁).trans_lt ((le_max_right _ _).trans_lt hn)
      rw [he j hj]
      exact hf hi₁ hj hij
    intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi₁
    · rw [hg]
      exact ⟨(le_max_left _ _).trans_lt hn, hnp⟩
    rw [he i hi₁]
    exact hfp i hi₁

/-- An externally finite family of natural numbers has a finite strict upper bound. -/
theorem bound {S : Set ZFSet.{u}} (hs : S.Finite) (hw : ∀ n ∈ S, n ∈ ZFSet.omega.{u}) :
    ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ S, n ∈ m := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert a S _ _ ih =>
    obtain ⟨b, hb, hh⟩ := ih fun n hn ↦ hw n (Set.mem_insert_of_mem _ hn)
    refine ⟨_, union_mem_omega (ZFSet.omega_succ (hw a (Set.mem_insert _ _))) hb, ?_⟩
    intro n hn
    rcases Set.mem_insert_iff.mp hn with rfl | hn
    exacts [ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), ZFSet.mem_union.mpr (.inr (hh _ hn))]

/-- A code arbitrarily far out for a walk ending at cut i and crossing a finite
list of earlier cuts. -/
theorem finite_walk (h : Strict ZFSet.omega (aleph1In N) T) (hl : Lists W)
    (hi : i ∈ aleph1In N) (S : Set ZFSet.{u}) (hs : S.Finite)
    (hS : ∀ x ∈ S, x ∈ insert i i) (hsi : i ∈ S)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
    ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧ High ZFSet.omega W k m ∧
      Low ZFSet.omega T W k (insert i i) ∧ ¬ Low ZFSet.omega T W k i ∧
      ∀ x ∈ S, Pass ZFSet.omega T W k x (insert x x) := by
  classical
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hO (x) (hx : x ∈ S) : x ∈ aleph1In N :=
    isOrdinal_aleph1In.isTransitive _ (isLimitOrdinal_aleph1In.2.2 i hi) (hS x hx)
  let E := (zfNat.{u} (m + 1)).toSet
  have he : E.Finite := (isFiniteIn_zfNat (M := N) (m + 1)).finite
  have hew (k) (hk : k ∈ E) := isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hk
  obtain ⟨b, hb, hbound⟩ := bound (he.biUnion fun k hk ↦ hl.finite k (hew k hk))
    (fun n hn ↦ (Set.mem_iUnion₂.mp hn).choose_spec.choose_spec.1)
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  let P (a : Ordinal.{u}) (n : ℕ) := ∀ x ∈ S, (ZFSet.pair x (zfNat n) ∈ T ↔ a < x.rank) ∧
    (ZFSet.pair (insert x x) (zfNat n) ∈ T ↔ a ≤ x.rank)
  let Q a n := a ∈ ZFSet.rank '' S → P a n
  have hh (a : Ordinal.{u}) (r : ℕ) : ∃ n > r, Q a n := by
    by_cases ha : a ∈ ZFSet.rank '' S
    · obtain ⟨x, hx, rfl⟩ := ha
      obtain ⟨n, hn, hp⟩ := pick h S hs hO x (hO _ hx) r
      exact ⟨n, hn, fun _ ↦ hp⟩
    exact ⟨r + 1, Nat.lt_succ_self _, fun h ↦ (ha h).elim⟩
  let J := (hs.image ZFSet.rank).toFinset
  obtain ⟨f, hf, hp⟩ := increasing_choice Q hh (max m b) J
  let w (x : ZFSet.{u}) := zfNat.{u} (f x.rank)
  have hj (x) (hx : x ∈ S) : x.rank ∈ J :=
    (hs.image ZFSet.rank).mem_toFinset.mpr (Set.mem_image_of_mem _ hx)
  have hit x hx := (hp _ (hj x hx)).2 (Set.mem_image_of_mem _ hx)
  obtain ⟨k, hk, hkw⟩ := hl.onto _ (hs.image w) fun _ ⟨x, _, he⟩ ↦ he ▸ zfNat_mem_omega _
  have wm (x) (hx : x ∈ S) := (hkw _ (zfNat_mem_omega _)).mpr (Set.mem_image_of_mem w hx)
  refine ⟨k, hk, ?_, ?_, ?_, fun h ↦
    (lt_irrefl _ ((hit i hsi i hsi).1.mp (h _ (zfNat_mem_omega _) (wm i hsi)))), ?_⟩
  · by_contra hn
    have hke : k ∈ E := by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
      exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (le_of_not_gt (mt zfNat_mem_iff.mpr hn)))
    have hbt := hbound (w i) (Set.mem_iUnion₂.mpr ⟨k, hke, zfNat_mem_omega _, wm i hsi⟩)
    exact (zfNat_mem_iff.mp hbt).not_ge
      (le_trans (le_max_right _ _) (hp _ (hj i hsi)).1.le)
  · intro n hn hn'
    obtain ⟨x, hx, rfl⟩ := (hkw n hn).mp hn'
    exact zfNat_mem_iff.mpr ((le_max_left _ _).trans_lt (hp _ (hj x hx)).1)
  · intro n hn hn'
    obtain ⟨x, hx, rfl⟩ := (hkw n hn).mp hn'
    apply (hit x hx i hsi).2.mpr
    rcases ZFSet.mem_insert_iff.mp (hS x hx) with rfl | h
    exacts [le_rfl, (ZFSet.rank_lt_of_mem h).le]
  intro x hx
  refine ⟨w x, zfNat_mem_omega _, wm x hx, fun n hn hn' ↦ ?_⟩
  obtain ⟨y, hy, rfl⟩ := (hkw n hn).mp hn'
  have hh := hf.lt_iff_lt (hj y hy) (hj x hx)
  refine ⟨(hit y hy x hx).1.trans (hh.symm.trans zfNat_mem_iff.symm),
    (hit y hy x hx).2.trans ?_⟩
  rw [← hf.le_iff_le (hj y hy) (hj x hx), le_iff_lt_or_eq]
  exact or_congr zfNat_mem_iff.symm (iff_of_eq (by
    unfold w
    simp only [zfNat_injective.eq_iff]))


end Walk

end TopologyByExample.Forcing.Dow
