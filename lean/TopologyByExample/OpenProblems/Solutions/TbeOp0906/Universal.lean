/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0906.Selection
public import Mathlib.Data.Nat.BitIndices
public import Mathlib.Combinatorics.Colex

/-!
# The universal tournament on `ℕ` and linear orders

A tournament `T` on `ℕ` is *universal on* `M ⊆ ℕ` (`Univ T M`) if for any two disjoint finite
subsets `F`, `G` of `M` there is a further element `n` of `M` chosen over by every element of
`F` and choosing every element of `G`. The tournament `tau` (for `j < k`, `k` is chosen from
`{j, k}` exactly when bit `j` of `k` is set) is universal on `ℕ`.

The main result, `exists_pair`, says that for a tournament universal on `ℕ` and any strict
linear order `r` on `ℕ`, there are disjoint infinite sets `K₀`, `K₁` with every element of `K₁`
chosen over every element of `K₀`, each almost aligned with every point, and such that every
element of `K₀ ∪ K₁` has only finitely many `r`-predecessors (or only finitely many
`r`-successors) in `K₀ ∪ K₁`. This is a version of Proposition 2.4 and Lemma 2.6 of Hrušák and
Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203, 2009).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems.Solutions.TbeOp0906.PsiSpace

/-- The universal tournament: for `j < k`, `k` is chosen from `{j, k}` iff bit `j` of `k` is
set. -/
def tau (j k : ℕ) : Prop :=
  (j < k ∧ j ∈ k.bitIndices) ∨ (k < j ∧ k ∉ j.bitIndices)

theorem isTournament_tau : IsTournament tau := by
  intro j k hjk
  rcases lt_or_gt_of_ne hjk with h | h
  · simp [tau, h, h.not_gt]
  · simp [tau, h, h.not_gt]

/-- `T` is universal on `M`: the extension property of the random tournament, inside `M`. -/
def Univ (T : ℕ → ℕ → Prop) (M : Set ℕ) : Prop :=
  ∀ F G : Finset ℕ, (F : Set ℕ) ⊆ M → (G : Set ℕ) ⊆ M → Disjoint F G →
    ∃ n ∈ M, n ∉ F ∧ n ∉ G ∧ (∀ a ∈ F, T a n) ∧ ∀ b ∈ G, T n b

theorem univ_tau : Univ tau univ := by
  classical
  intro F G _ _ hFG
  set N := (F ∪ G).sup id + 1 with hN
  have hlt : ∀ x ∈ F ∪ G, x < N := fun x hx =>
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)
  set s : Finset ℕ := insert N F
  set n := ∑ i ∈ s, 2 ^ i
  have hmem : ∀ i, i ∈ n.bitIndices ↔ i ∈ s := fun i => by
    rw [← List.mem_toFinset, Finset.toFinset_bitIndices_sum_two_pow]
  have hNn : N < n := lt_of_lt_of_le (Nat.lt_two_pow_self)
    (Nat.two_pow_le_of_mem_bitIndices ((hmem N).mpr (Finset.mem_insert_self _ _)))
  have hxn : ∀ x ∈ F ∪ G, x < n := fun x hx => (hlt x hx).trans hNn
  refine ⟨n, mem_univ _, fun h => ?_, fun h => ?_, fun a ha => ?_, fun b hb => ?_⟩
  · exact (hxn n (Finset.mem_union_left _ h)).false
  · exact (hxn n (Finset.mem_union_right _ h)).false
  · exact Or.inl ⟨hxn a (Finset.mem_union_left _ ha),
      (hmem a).mpr (Finset.mem_insert_of_mem ha)⟩
  · refine Or.inr ⟨hxn b (Finset.mem_union_right _ hb), fun h => ?_⟩
    rcases Finset.mem_insert.mp ((hmem b).mp h) with h' | h'
    · exact (hlt b (Finset.mem_union_right _ hb)).ne h'
    · exact Finset.disjoint_left.mp hFG h' hb

variable {T : ℕ → ℕ → Prop}

/-- One of the two pieces of a partition of a universal set is universal. -/
theorem Univ.split {M : Set ℕ} (hM : Univ T M) (p : ℕ → Prop) :
    ∃ M₁ ⊆ M, Univ T M₁ ∧ ((∀ m ∈ M₁, p m) ∨ (∀ m ∈ M₁, ¬ p m)) := by
  classical
  by_cases hP : Univ T {m ∈ M | p m}
  · exact ⟨_, sep_subset _ _, hP, Or.inl fun m hm => hm.2⟩
  refine ⟨{m ∈ M | ¬ p m}, sep_subset _ _, ?_, Or.inr fun m hm => hm.2⟩
  intro F₁ G₁ hF₁ hG₁ hFG₁
  by_contra hno₁
  apply hP
  intro F₀ G₀ hF₀ hG₀ hFG₀
  by_contra hno₀
  have hdisj : Disjoint (F₀ ∪ F₁) (G₀ ∪ G₁) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb
    · exact Finset.disjoint_left.mp hFG₀ ha hb
    · exact (hG₁ hb).2 (hF₀ ha).2
    · exact (hF₁ ha).2 (hG₀ hb).2
    · exact Finset.disjoint_left.mp hFG₁ ha hb
  have hsub : ∀ {A B : Finset ℕ}, (A : Set ℕ) ⊆ {m ∈ M | p m} →
      (B : Set ℕ) ⊆ {m ∈ M | ¬ p m} → ((A ∪ B : Finset ℕ) : Set ℕ) ⊆ M := by
    intro A B hA hB x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact (hA hx).1
    · exact (hB hx).1
  obtain ⟨n, hnM, hnF, hnG, hFn, hnGb⟩ :=
    hM (F₀ ∪ F₁) (G₀ ∪ G₁) (hsub hF₀ hF₁) (hsub hG₀ hG₁) hdisj
  simp only [Finset.mem_union, not_or] at hnF hnG
  by_cases hpn : p n
  · exact hno₀ ⟨n, ⟨hnM, hpn⟩, hnF.1, hnG.1, fun a ha => hFn a (Finset.mem_union_left _ ha),
      fun b hb => hnGb b (Finset.mem_union_left _ hb)⟩
  · exact hno₁ ⟨n, ⟨hnM, hpn⟩, hnF.2, hnG.2, fun a ha => hFn a (Finset.mem_union_right _ ha),
      fun b hb => hnGb b (Finset.mem_union_right _ hb)⟩

/-- The elements of a universal set lying between `x` and `y` form a universal set. -/
theorem Univ.between {M : Set ℕ} (hM : Univ T M) {x y : ℕ} (hx : x ∈ M) (hy : y ∈ M)
    (hxy : x ≠ y) : Univ T {m ∈ M | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y} := by
  classical
  intro F G hF hG hFG
  have hdisj : Disjoint (insert x F) (insert y G) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_insert.mp ha with rfl | ha <;> rcases Finset.mem_insert.mp hb with hb | hb
    · exact hxy hb
    · exact (hG hb).2.1 rfl
    · exact (hF ha).2.2.1 hb
    · exact Finset.disjoint_left.mp hFG ha hb
  have hsub : ∀ {z : ℕ} {A : Finset ℕ}, z ∈ M →
      (A : Set ℕ) ⊆ {m ∈ M | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y} → ((insert z A : Finset ℕ) :
        Set ℕ) ⊆ M := by
    intro z A hz hA w hw
    rcases Finset.mem_insert.mp hw with rfl | hw
    · exact hz
    · exact (hA hw).1
  obtain ⟨n, hnM, hnF, hnG, hFn, hnGb⟩ := hM _ _ (hsub hx hF) (hsub hy hG) hdisj
  simp only [Finset.mem_insert, not_or] at hnF hnG
  exact ⟨n, ⟨hnM, hnF.1, hnG.1, hFn x (Finset.mem_insert_self _ _),
      hnGb y (Finset.mem_insert_self _ _)⟩, hnF.2, hnG.2,
    fun a ha => hFn a (Finset.mem_insert_of_mem ha),
    fun b hb => hnGb b (Finset.mem_insert_of_mem hb)⟩

/-- A universal set contains a chosen pair in increasing position for any strict linear order
(from a 3-cycle). -/
theorem Univ.exists_up {M : Set ℕ} (hM : Univ T M) {r : ℕ → ℕ → Prop}
    (hr : IsStrictLinear r) : ∃ x ∈ M, ∃ y ∈ M, x ≠ y ∧ T x y ∧ r x y := by
  classical
  obtain ⟨a, ha, -, -, -, -⟩ := hM ∅ ∅ (by simp) (by simp) (by simp)
  obtain ⟨b, hb, hba, -, hab, -⟩ := hM {a} ∅ (by simpa using ha) (by simp) (by simp)
  simp only [Finset.mem_singleton, forall_eq] at hba hab
  obtain ⟨c, hc, hcb, hca, hbc, hca'⟩ := hM {b} {a} (by simpa using hb) (by simpa using ha)
    (by simpa using hba)
  simp only [Finset.mem_singleton, forall_eq] at hcb hca hbc hca'
  by_contra hno
  have h1 : ¬ r a b := fun h => hno ⟨a, ha, b, hb, Ne.symm hba, hab, h⟩
  have h2 : ¬ r b c := fun h => hno ⟨b, hb, c, hc, Ne.symm hcb, hbc, h⟩
  have h3 : ¬ r c a := fun h => hno ⟨c, hc, a, ha, hca, hca', h⟩
  have h1' := (hr.total b a hba).resolve_right h1
  have h2' := (hr.total c b hcb).resolve_right h2
  have h3' := (hr.total a c (Ne.symm hca)).resolve_right h3
  exact hr.irrefl _ (hr.trans _ _ _ (hr.trans _ _ _ h3' h2') h1')

/-- What one step of the recursion produces. -/
structure StepSpec (T r : ℕ → ℕ → Prop) (n : ℕ) (M : Set ℕ) (x y : ℕ) (M' : Set ℕ) : Prop where
  /-- The new set is universal. -/
  univ : Univ T M'
  /-- The first chosen point lies in the old set. -/
  x_mem : x ∈ M
  /-- The second chosen point lies in the old set. -/
  y_mem : y ∈ M
  /-- The new set is contained in the old one. -/
  sub : M' ⊆ M
  /-- The chosen points are distinct. -/
  ne : x ≠ y
  /-- The first chosen point is not in the new set. -/
  x_nmem : x ∉ M'
  /-- The second chosen point is not in the new set. -/
  y_nmem : y ∉ M'
  /-- The second point is chosen over the first. -/
  xy : T x y
  /-- At even steps the points are in increasing `r`-order. -/
  even : Even n → r x y
  /-- At odd steps the points are in decreasing `r`-order. -/
  odd : ¬ Even n → r y x
  /-- Every point of the new set lies between the chosen points. -/
  between : ∀ m ∈ M', T x m ∧ T m y
  /-- The chosen points and the new set lie on one `r`-side of `n`. -/
  sideR : (∀ m ∈ insert x (insert y M'), r m n) ∨ (∀ m ∈ insert x (insert y M'), ¬ r m n)
  /-- The chosen points and the new set lie on one `T`-side of `n`. -/
  sideT : (∀ m ∈ insert x (insert y M'), T n m) ∨ (∀ m ∈ insert x (insert y M'), ¬ T n m)

theorem step {r : ℕ → ℕ → Prop} (hr : IsStrictLinear r) {M : Set ℕ} (hM : Univ T M) (n : ℕ) :
    ∃ p : ℕ × ℕ × Set ℕ, StepSpec T r n M p.1 p.2.1 p.2.2 := by
  classical
  obtain ⟨M₁, hM₁M, hM₁, hs₁⟩ := hM.split (fun m => r m n)
  obtain ⟨M₂, hM₂M₁, hM₂, hs₂⟩ := hM₁.split (fun m => T n m)
  have hpair : ∃ x ∈ M₂, ∃ y ∈ M₂, x ≠ y ∧ T x y ∧ (Even n → r x y) ∧ (¬ Even n → r y x) := by
    by_cases he : Even n
    · obtain ⟨x, hx, y, hy, hne, hT, hrxy⟩ := hM₂.exists_up hr
      exact ⟨x, hx, y, hy, hne, hT, fun _ => hrxy, fun h => absurd he h⟩
    · have hr' : IsStrictLinear fun a b => r b a :=
        ⟨hr.irrefl, fun a b c h1 h2 => hr.trans _ _ _ h2 h1,
          fun a b hab => (hr.total a b hab).symm⟩
      obtain ⟨x, hx, y, hy, hne, hT, hrxy⟩ := hM₂.exists_up hr'
      exact ⟨x, hx, y, hy, hne, hT, fun h => absurd h he, fun _ => hrxy⟩
  obtain ⟨x, hx, y, hy, hne, hTxy, hev, hod⟩ := hpair
  let M' := {m ∈ M₂ | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y}
  have hins : insert x (insert y M') ⊆ M₂ := by
    intro m hm
    rcases hm with rfl | rfl | hm
    · exact hx
    · exact hy
    · exact hm.1
  refine ⟨(x, y, M'), hM₂.between hx hy hne, hM₁M (hM₂M₁ hx), hM₁M (hM₂M₁ hy),
    fun m hm => hM₁M (hM₂M₁ hm.1), hne, fun h => h.2.1 rfl, fun h => h.2.2.1 rfl, hTxy, hev,
    hod, fun m hm => ⟨hm.2.2.2.1, hm.2.2.2.2⟩, ?_, ?_⟩
  · rcases hs₁ with h | h
    · exact Or.inl fun m hm => h m (hM₂M₁ (hins hm))
    · exact Or.inr fun m hm => h m (hM₂M₁ (hins hm))
  · rcases hs₂ with h | h
    · exact Or.inl fun m hm => h m (hins hm)
    · exact Or.inr fun m hm => h m (hins hm)

/-- The recursion: a nested sequence of universal sets with chosen pairs. -/
theorem exists_seq {r : ℕ → ℕ → Prop} (hr : IsStrictLinear r) (hU : Univ T univ) :
    ∃ (M : ℕ → Set ℕ) (x y : ℕ → ℕ), ∀ n, StepSpec T r n (M n) (x n) (y n) (M (n + 1)) := by
  have h : ∀ (n : ℕ) (M : {M : Set ℕ // Univ T M}),
      ∃ p : ℕ × ℕ × {M : Set ℕ // Univ T M}, StepSpec T r n M.val p.1 p.2.1 p.2.2.val := by
    intro n M
    obtain ⟨⟨x, y, M'⟩, hs⟩ := step hr M.property n
    exact ⟨(x, y, ⟨M', hs.univ⟩), hs⟩
  choose g hg using h
  let seq : ℕ → {M : Set ℕ // Univ T M} := fun n =>
    Nat.rec ⟨univ, hU⟩ (fun n M => (g n M).2.2) n
  exact ⟨fun n => (seq n).val, fun n => (g n (seq n)).1, fun n => (g n (seq n)).2.1,
    fun n => hg n (seq n)⟩

/-- Every point is almost aligned with `K`. -/
def Aligned (T : ℕ → ℕ → Prop) (K : Set ℕ) : Prop :=
  ∀ j, {k ∈ K | ¬ T j k}.Finite ∨ {k ∈ K | ¬ T k j}.Finite

theorem Aligned.mono {K K' : Set ℕ} (h : Aligned T K) (hK : K' ⊆ K) : Aligned T K' := by
  intro j
  rcases h j with h | h
  · exact Or.inl (h.subset fun k hk => ⟨hK hk.1, hk.2⟩)
  · exact Or.inr (h.subset fun k hk => ⟨hK hk.1, hk.2⟩)

section Seq

variable {r : ℕ → ℕ → Prop} {M : ℕ → Set ℕ} {x y : ℕ → ℕ}
  (hs : ∀ n, StepSpec T r n (M n) (x n) (y n) (M (n + 1)))
include hs

theorem seq_antitone : Antitone M :=
  antitone_nat_of_succ_le fun n => (hs n).sub

theorem seq_mem_of_lt {n k : ℕ} (h : n < k) : x k ∈ M (n + 1) ∧ y k ∈ M (n + 1) :=
  ⟨seq_antitone hs (Nat.succ_le_of_lt h) (hs k).x_mem,
    seq_antitone hs (Nat.succ_le_of_lt h) (hs k).y_mem⟩

theorem seq_x_ne_y (i j : ℕ) : x i ≠ y j := by
  rcases lt_trichotomy i j with h | rfl | h
  · intro he
    exact (hs i).x_nmem (he ▸ (seq_mem_of_lt hs h).2)
  · exact (hs i).ne
  · intro he
    exact (hs j).y_nmem (he ▸ (seq_mem_of_lt hs h).1)

theorem seq_x_injective : Function.Injective x := by
  intro i j he
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hs i).x_nmem (he ▸ (seq_mem_of_lt hs h).1)
  · exact (hs j).x_nmem (he.symm ▸ (seq_mem_of_lt hs h).1)

theorem seq_y_injective : Function.Injective y := by
  intro i j he
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hs i).y_nmem (he ▸ (seq_mem_of_lt hs h).2)
  · exact (hs j).y_nmem (he.symm ▸ (seq_mem_of_lt hs h).2)

theorem seq_dom (i j : ℕ) : T (x i) (y j) := by
  rcases lt_trichotomy i j with h | rfl | h
  · exact ((hs i).between _ (seq_mem_of_lt hs h).2).1
  · exact (hs i).xy
  · exact ((hs j).between _ (seq_mem_of_lt hs h).1).2

theorem seq_mem_ins {n k : ℕ} (h : n ≤ k) :
    x k ∈ insert (x n) (insert (y n) (M (n + 1))) ∧
      y k ∈ insert (x n) (insert (y n) (M (n + 1))) := by
  rcases h.eq_or_lt with rfl | h
  · exact ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩
  · exact ⟨Or.inr (Or.inr (seq_mem_of_lt hs h).1), Or.inr (Or.inr (seq_mem_of_lt hs h).2)⟩

theorem seq_sideR (n : ℕ) : (∀ k ≥ n, r (x k) n ∧ r (y k) n) ∨
    (∀ k ≥ n, ¬ r (x k) n ∧ ¬ r (y k) n) := by
  rcases (hs n).sideR with h | h
  · exact Or.inl fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩
  · exact Or.inr fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩

theorem seq_sideT (n : ℕ) : (∀ k ≥ n, T n (x k) ∧ T n (y k)) ∨
    (∀ k ≥ n, ¬ T n (x k) ∧ ¬ T n (y k)) := by
  rcases (hs n).sideT with h | h
  · exact Or.inl fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩
  · exact Or.inr fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩

theorem seq_aligned (hT : IsTournament T) : Aligned T (range x) ∧ Aligned T (range y) := by
  have key : ∀ z : ℕ → ℕ, (∀ j, (∀ k ≥ j, T j (z k)) ∨ (∀ k ≥ j, ¬ T j (z k))) →
      Aligned T (range z) := by
    intro z hz j
    rcases hz j with h | h
    · refine Or.inl (((finite_Iio j).image z).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hkj
      exact hk (h k (not_lt.mp hkj))
    · refine Or.inr ((((finite_Iio j).image z).insert j).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      by_cases hzj : z k = j
      · exact Or.inl hzj
      · refine Or.inr ⟨k, ?_, rfl⟩
        by_contra hkj
        exact hk ((hT (z k) j hzj).mpr (h k (not_lt.mp hkj)))
  refine ⟨key x fun j => ?_, key y fun j => ?_⟩
  · rcases seq_sideT hs j with h | h
    · exact Or.inl fun k hk => (h k hk).1
    · exact Or.inr fun k hk => (h k hk).1
  · rcases seq_sideT hs j with h | h
    · exact Or.inl fun k hk => (h k hk).2
    · exact Or.inr fun k hk => (h k hk).2

end Seq

/-- Elements eventually below finitely many: the finite-predecessor bound from an eventual
bound. -/
theorem finite_of_eventually {x y : ℕ → ℕ} {p : ℕ → Prop} {W : Set ℕ}
    (hW : W ⊆ range x ∪ range y) (N : ℕ) (hp : ∀ k ≥ N, ¬ p (x k) ∧ ¬ p (y k)) :
    {u ∈ W | p u}.Finite := by
  apply (((finite_Iio N).image x).union ((finite_Iio N).image y)).subset
  rintro u ⟨huW, hpu⟩
  rcases hW huW with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · refine Or.inl ⟨k, ?_, rfl⟩
    by_contra hk
    exact (hp k (not_lt.mp hk)).1 hpu
  · refine Or.inr ⟨k, ?_, rfl⟩
    by_contra hk
    exact (hp k (not_lt.mp hk)).2 hpu

theorem infinite_of_forall_gt {s : Set ℕ} (h : ∀ a, ∃ b ∈ s, a < b) : s.Infinite :=
  Set.infinite_of_forall_exists_gt h

/-- **Two monotone almost-dominating sets.** For a tournament universal on `ℕ` and a strict
linear order `r` on `ℕ`. -/
theorem exists_pair (hT : IsTournament T) (hU : Univ T univ) {r : ℕ → ℕ → Prop}
    (hr : IsStrictLinear r) :
    ∃ K₀ K₁ : Set ℕ, K₀.Infinite ∧ K₁.Infinite ∧ Disjoint K₀ K₁ ∧
      (∀ a ∈ K₀, ∀ b ∈ K₁, T a b) ∧ Aligned T K₀ ∧ Aligned T K₁ ∧
      (FinPred r (K₀ ∪ K₁) ∨ FinPred (fun a b => r b a) (K₀ ∪ K₁)) := by
  classical
  obtain ⟨M, x, y, hs⟩ := exists_seq hr hU
  have hxi := seq_x_injective hs
  have hyi := seq_y_injective hs
  obtain ⟨halx, haly⟩ := seq_aligned hs hT
  let S : Set ℕ := {s | ∃ N, ∀ k ≥ N, r s (x k) ∧ r s (y k)}
  have hSdown : ∀ a b, r a b → b ∈ S → a ∈ S := by
    rintro a b hab ⟨N, hN⟩
    exact ⟨N, fun k hk => ⟨hr.trans _ _ _ hab (hN k hk).1, hr.trans _ _ _ hab (hN k hk).2⟩⟩
  have hnS : ∀ s, s ∉ S → ∃ N, ∀ k ≥ N, r (x k) s ∧ r (y k) s := by
    intro s hsS
    rcases seq_sideR hs s with h | h
    · exact ⟨s, h⟩
    · exfalso
      apply hsS
      have hfx : {k | x k = s}.Finite := (finite_singleton s).preimage hxi.injOn
      have hfy : {k | y k = s}.Finite := (finite_singleton s).preimage hyi.injOn
      obtain ⟨B, hB⟩ := (hfx.union hfy).bddAbove
      refine ⟨max s (B + 1), fun k hk => ?_⟩
      have hks : s ≤ k := le_of_max_le_left hk
      have hkB : B < k := Nat.lt_of_succ_le (le_of_max_le_right hk)
      have hxk : x k ≠ s := fun he => (hB (Or.inl he)).not_gt hkB
      have hyk : y k ≠ s := fun he => (hB (Or.inr he)).not_gt hkB
      exact ⟨(hr.total _ _ hxk).resolve_left (h k hks).1,
        (hr.total _ _ hyk).resolve_left (h k hks).2⟩
  have hsub : ∀ A B : Set ℕ, x '' A ∪ y '' B ⊆ range x ∪ range y := by
    rintro A B u (⟨k, -, rfl⟩ | ⟨k, -, rfl⟩)
    · exact Or.inl ⟨k, rfl⟩
    · exact Or.inr ⟨k, rfl⟩
  have hdisj : ∀ A B : Set ℕ, Disjoint (x '' A) (y '' B) := by
    intro A B
    rw [Set.disjoint_left]
    rintro _ ⟨i, -, rfl⟩ ⟨j, -, hj⟩
    exact seq_x_ne_y hs i j hj.symm
  have hdom : ∀ A B : Set ℕ, ∀ a ∈ x '' A, ∀ b ∈ y '' B, T a b := by
    rintro A B _ ⟨i, -, rfl⟩ _ ⟨j, -, rfl⟩
    exact seq_dom hs i j
  by_cases hI : {k | x k ∈ S}.Infinite ∧ {k | y k ∈ S}.Infinite
  · refine ⟨x '' {k | x k ∈ S}, y '' {k | y k ∈ S}, hI.1.image hxi.injOn,
      hI.2.image hyi.injOn, hdisj _ _, hdom _ _, halx.mono (image_subset_range _ _),
      haly.mono (image_subset_range _ _), Or.inl ?_⟩
    intro v hv
    have hvS : v ∈ S := by
      rcases hv with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
      · exact hk
      · exact hk
    obtain ⟨N, hN⟩ := hvS
    exact finite_of_eventually (hsub _ _) N fun k hk =>
      ⟨fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).1),
        fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).2)⟩
  · let J := {k | x k ∉ S ∧ y k ∉ S}
    have hJ : J.Infinite := by
      intro hJf
      apply hI
      obtain ⟨B, hB⟩ := hJf.bddAbove
      have hbig : ∀ k, B < k → x k ∈ S ∨ y k ∈ S := by
        intro k hk
        by_contra hc
        push Not at hc
        exact (hB hc).not_gt hk
      constructor
      · apply infinite_of_forall_gt
        intro a
        refine ⟨2 * (a + B + 1), ?_, by omega⟩
        have he : Even (2 * (a + B + 1)) := even_two_mul _
        rcases hbig (2 * (a + B + 1)) (by omega) with h | h
        · exact h
        · exact hSdown _ _ ((hs _).even he) h
      · apply infinite_of_forall_gt
        intro a
        refine ⟨2 * (a + B + 1) + 1, ?_, by omega⟩
        have ho : ¬ Even (2 * (a + B + 1) + 1) := by
          rw [Nat.not_even_iff_odd]; exact odd_two_mul_add_one _
        rcases hbig (2 * (a + B + 1) + 1) (by omega) with h | h
        · exact hSdown _ _ ((hs _).odd ho) h
        · exact h
    refine ⟨x '' J, y '' J, hJ.image hxi.injOn, hJ.image hyi.injOn, hdisj _ _, hdom _ _,
      halx.mono (image_subset_range _ _), haly.mono (image_subset_range _ _), Or.inr ?_⟩
    intro v hv
    have hvS : v ∉ S := by
      rcases hv with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
      · exact hk.1
      · exact hk.2
    obtain ⟨N, hN⟩ := hnS v hvS
    exact finite_of_eventually (hsub _ _) N fun k hk =>
      ⟨fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).1),
        fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).2)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0906
