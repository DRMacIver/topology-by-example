/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.Set.Countable

/-!
# Fast growing branches and intervals

Finite sequences of natural numbers are lists with the last entry first. For a function `γ` on
finite sequences a sequence grows faster than `γ` above `s` if it extends `s` and each later entry
`m` after an initial segment `t` satisfies `γ t ≤ m`.

Let `C k` be sets of finite sequences, and suppose that for all `γ` and `s` there is a branch which
grows faster than `γ` above `s` and passes through infinitely many of the sets `C k`. We show that
there is a partition of the natural numbers into finite intervals `I i` such that for all `γ` and
`s`, for almost all `i`, some finite sequence growing faster than `γ` above `s` passes through a set
`C k` with `k ∈ I i`. The intervals can be chosen such that they also meet given infinite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.FastBranches

open PiNat (res)

/-- The sequence `t` extends `s` and its later entries are at least the values of `γ`. -/
@[expose] def Above (γ : List ℕ → ℕ) (s t : List ℕ) : Prop :=
  Relation.ReflTransGen (fun t t' ↦ ∃ m, γ t ≤ m ∧ t' = m :: t) s t

/-- Some initial segment of the sequence is in `C`. -/
@[expose] def Hit (C : Set (List ℕ)) (t : List ℕ) : Prop := ∃ p ∈ C, p <:+ t

/-- The branch `z` extends `s` and its later entries are at least the values of `γ`. -/
@[expose] def Branch (γ : List ℕ → ℕ) (s : List ℕ) (z : ℕ → ℕ) : Prop :=
  res z s.length = s ∧ ∀ n ≥ s.length, γ (res z n) ≤ z n

/-- The branch passes through `C`. -/
@[expose] def Through (C : Set (List ℕ)) (z : ℕ → ℕ) : Prop := ∃ n, res z n ∈ C

variable {γ : List ℕ → ℕ} {s t : List ℕ} {z : ℕ → ℕ}

theorem Above.mono {δ : List ℕ → ℕ} (h : Above δ s t) (hγ : ∀ p, γ p ≤ δ p) : Above γ s t :=
  Relation.ReflTransGen.mono (fun p _ ⟨m, hm, h⟩ ↦ ⟨m, (hγ p).trans hm, h⟩) _ _ h

theorem Above.suffix (h : Above γ s t) : s <:+ t := by
  induction h with
  | refl => exact List.suffix_refl s
  | tail _ h ih =>
    obtain ⟨m, -, rfl⟩ := h
    exact ih.trans (List.suffix_cons _ _)

theorem res_suffix {m n : ℕ} (h : m ≤ n) : res z m <:+ res z n := by
  induction n, h using Nat.le_induction with
  | base => exact List.suffix_refl _
  | succ n _ ih => exact ih.trans (List.suffix_cons _ _)

theorem eq_res_of_suffix {p : List ℕ} {n : ℕ} (h : p <:+ res z n) : p = res z p.length := by
  have h1 : p.length ≤ n := h.length_le.trans_eq (PiNat.res_length z n)
  refine (List.suffix_of_suffix_length_le h (res_suffix h1) ?_).eq_of_length ?_ <;>
    rw [PiNat.res_length]

theorem through_iff {C : Set (List ℕ)} : Through C z ↔ ∃ n, Hit C (res z n) := by
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨n, _, hn, List.suffix_refl _⟩
  · rintro ⟨n, p, hp, hpn⟩
    exact ⟨p.length, eq_res_of_suffix hpn ▸ hp⟩

theorem Branch.above (h : Branch γ s z) {n : ℕ} (hn : s.length ≤ n) : Above γ s (res z n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [h.1]
    exact Relation.ReflTransGen.refl
  | succ n hn ih => exact ih.tail ⟨z n, h.2 n hn, rfl⟩

private theorem le_of_above (h : Above γ s t) {N : ℕ} (ht : t = res z N) {n : ℕ}
    (hn : s.length ≤ n) (hnN : n < N) : γ (res z n) ≤ z n := by
  induction h generalizing N with
  | refl =>
    rw [ht, PiNat.res_length] at hn
    omega
  | @tail p _ _ h ih =>
    obtain ⟨m, hm, rfl⟩ := h
    cases N with
    | zero => cases ht
    | succ N =>
      rw [PiNat.res_succ, List.cons.injEq] at ht
      obtain ⟨rfl, hp⟩ := ht
      rcases (Nat.lt_succ_iff_lt_or_eq.1 hnN) with h1 | rfl
      · exact ih hp h1
      · exact hp ▸ hm

/-! ### Construction of branches -/

private theorem getD_append {l r : List ℕ} {n : ℕ} (h : n < l.length) :
    (l ++ r).getD n 0 = l.getD n 0 := by
  simp [List.getD, List.getElem?_append_left h]

private theorem res_getD (l : List ℕ) : res (fun i ↦ l.reverse.getD i 0) l.length = l := by
  induction l with
  | nil => rfl
  | cons m l ih =>
    rw [List.length_cons, PiNat.res_succ]
    congr 1
    · simp
    · rw [← ih, PiNat.res_length]
      refine PiNat.res_eq_res.2 fun i hi ↦ ?_
      rw [ih]
      simp only [List.reverse_cons]
      exact getD_append (by simpa using hi)

/-- An increasing sequence of finite sequences has a limit. -/
private theorem exists_limit {s : ℕ → List ℕ} (hs : ∀ j, s j <:+ s (j + 1))
    (hl : ∀ j, j ≤ (s j).length) : ∃ z, ∀ j, res z (s j).length = s j := by
  have hmono : ∀ i j, i ≤ j → s i <:+ s j := fun i j h ↦ by
    induction j, h using Nat.le_induction with
    | base => exact List.suffix_refl _
    | succ j _ ih => exact ih.trans (hs j)
  have key : ∀ i j, i ≤ j → ∀ n < (s i).length,
      (s i).reverse.getD n 0 = (s j).reverse.getD n 0 := fun i j h n hn ↦ by
    obtain ⟨r, hr⟩ := List.reverse_prefix.2 (hmono i j h)
    rw [← hr]
    exact (getD_append (by simpa using hn)).symm
  refine ⟨fun n ↦ (s (n + 1)).reverse.getD n 0, fun j ↦ ?_⟩
  conv_rhs => rw [← res_getD (s j)]
  refine PiNat.res_eq_res.2 fun n hn ↦ ?_
  rcases le_total (n + 1) j with h | h
  · exact key _ _ h n (hl (n + 1))
  · exact (key _ _ h n hn).symm

/-- There is a branch which meets countably many dense sets of finite sequences. -/
theorem exists_branch {D : ℕ → Set (List ℕ)}
    (hD : ∀ j t, Above γ s t → ∃ t' ∈ D j, Above γ t t') :
    ∃ z, Branch γ s z ∧ ∀ j, ∃ n, res z n ∈ D j := by
  choose! f hfD hf using hD
  let u : ℕ → List ℕ := fun n ↦ Nat.rec s (fun j t ↦ γ (f j t) :: f j t) n
  have hu0 : ∀ j, Above γ s (u j) ∧ j ≤ (u j).length := fun j ↦ by
    induction j with
    | zero => exact ⟨Relation.ReflTransGen.refl, Nat.zero_le _⟩
    | succ j ih =>
      refine ⟨(ih.1.trans (hf j _ ih.1)).tail ⟨_, le_rfl, rfl⟩, ?_⟩
      exact Nat.succ_le_succ (ih.2.trans (hf j _ ih.1).suffix.length_le)
  have hu1 (j) : u j <:+ f j (u j) := (hf j _ (hu0 j).1).suffix
  obtain ⟨z, hz⟩ := exists_limit (s := u) (fun j ↦ (hu1 j).trans (List.suffix_cons _ _))
    fun j ↦ (hu0 j).2
  refine ⟨z, ⟨hz 0, fun n hn ↦ ?_⟩, fun j ↦ ?_⟩
  · exact le_of_above (hu0 (n + 1)).1 (hz (n + 1)).symm hn (Nat.lt_of_succ_le (hu0 (n + 1)).2)
  · refine ⟨(f j (u j)).length, ?_⟩
    have h1 : f j (u j) <:+ res z (u (j + 1)).length := by
      rw [hz (j + 1)]
      exact List.suffix_cons _ _
    exact eq_res_of_suffix h1 ▸ hfD j _ (hu0 j).1

/-! ### Intervals -/

/-- Countably many infinite sets meet almost all intervals of some partition. -/
theorem exists_intervals {A : ℕ → Set ℕ} (hA : ∀ j, (A j).Infinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = 0 ∧ ∀ j, ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), k ∈ A j := by
  have h1 : ∀ i n, ∃ N > n, ∀ j ≤ i, ∃ k ∈ Ico n N, k ∈ A j := by
    intro i n
    choose k hk hnk using fun j ↦ (hA j).exists_gt n
    refine ⟨(Finset.range (i + 1)).sup k + n + 1, by omega,
      fun j hj ↦ ⟨k j, ⟨(hnk j).le, ?_⟩, hk j⟩⟩
    have h1 : k j ≤ (Finset.range (i + 1)).sup k :=
      Finset.le_sup (f := k) (Finset.mem_range.2 (Nat.lt_succ_of_le hj))
    omega
  choose N hN hNA using h1
  let a : ℕ → ℕ := fun n ↦ Nat.rec 0 (fun i n ↦ N i n) n
  exact ⟨a, strictMono_nat_of_lt_succ fun i ↦ hN i (a i), rfl, fun j i hij ↦ hNA i (a i) j hij⟩

/-- The indices `k` for which sequences growing arbitrarily fast above `t` pass through `C k`. -/
@[expose] def Kernel (C : ℕ → Set (List ℕ)) (t : List ℕ) : Set ℕ :=
  {k | ∀ γ, ∃ t', Above γ t t' ∧ Hit (C k) t'}

private theorem exists_node {C : ℕ → Set (List ℕ)}
    (hC : ∀ γ s, ∃ z, Branch γ s z ∧ {k | Through (C k) z}.Infinite) (γ : List ℕ → ℕ)
    (s : List ℕ) : ∃ t, Above γ s t ∧ ∀ N, (⋃ m ∈ Ici N, Kernel C (m :: t)).Infinite := by
  by_contra! h
  have h1 : ∀ t, ∃ δ, γ t ≤ δ ∧ (Above γ s t →
      (⋃ m ∈ Ici δ, Kernel C (m :: t)).Finite ∧ ∀ m ≥ δ, Kernel C (m :: t) ⊆ Kernel C t) := by
    intro t
    by_cases ht : Above γ s t
    · obtain ⟨N, hN⟩ := h t ht
      have h2 : ∀ k, ∃ b, k ∉ Kernel C t → ∀ m ≥ b, k ∉ Kernel C (m :: t) := by
        intro k
        by_cases hk : k ∈ Kernel C t
        · exact ⟨0, fun h ↦ (h hk).elim⟩
        · simp only [Kernel, mem_ofPred_eq, not_forall, not_exists, not_and] at hk
          obtain ⟨γ', hγ'⟩ := hk
          refine ⟨γ' t, fun _ m hm hkm ↦ ?_⟩
          obtain ⟨t', ht', hit⟩ := hkm γ'
          exact hγ' t' (Relation.ReflTransGen.head ⟨m, hm, rfl⟩ ht') hit
      choose b hb using h2
      obtain ⟨M, hM⟩ := (hN.image b).bddAbove
      refine ⟨max (γ t) (max N M), le_max_left _ _, fun _ ↦ ⟨hN.subset ?_, fun m hm k hk ↦ ?_⟩⟩
      · exact biUnion_subset_biUnion_left fun m hm ↦
          ((le_max_left _ _).trans (le_max_right _ _)).trans (mem_Ici.1 hm)
      · by_contra hkt
        have h3 : k ∈ ⋃ m ∈ Ici N, Kernel C (m :: t) :=
          mem_iUnion₂.2 ⟨m, ((le_max_left _ _).trans (le_max_right _ _)).trans hm, hk⟩
        exact hb k hkt m (((hM (mem_image_of_mem b h3)).trans (le_max_right _ _)).trans
          ((le_max_right _ _).trans hm)) hk
    · exact ⟨γ t, le_rfl, fun h ↦ (ht h).elim⟩
  choose δ hδ hδ' using h1
  obtain ⟨z, hz, hinf⟩ := hC δ s
  have hab {n : ℕ} (hn : s.length ≤ n) : Above γ s (res z n) := (hz.above hn).mono hδ
  have h2 : ∀ n ≥ s.length + 1, Kernel C (res z n) ⊆ Kernel C (res z (s.length + 1)) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n hn ih =>
      have hn' : s.length ≤ n := (Nat.le_succ _).trans hn
      exact ((hδ' _ (hab hn')).2 _ (hz.2 n hn')).trans ih
  refine hinf ((hδ' _ (hab le_rfl)).1.subset fun k hk ↦ ?_)
  obtain ⟨n, hn⟩ := hk
  refine mem_iUnion₂.2 ⟨z s.length, hz.2 _ le_rfl, ?_⟩
  refine h2 (max n (s.length + 1)) (le_max_right _ _) fun γ' ↦ ?_
  exact ⟨_, Relation.ReflTransGen.refl, _, hn, res_suffix (le_max_left _ _)⟩

/-- The partition into intervals. -/
theorem exists_partition {C : ℕ → Set (List ℕ)}
    (hC : ∀ γ s, ∃ z, Branch γ s z ∧ {k | Through (C k) z}.Infinite) {𝒜 : Set (Set ℕ)}
    (h𝒜 : 𝒜.Countable) (h𝒜' : ∀ A ∈ 𝒜, A.Infinite) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = 0 ∧
      (∀ A ∈ 𝒜, ∃ j, ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), k ∈ A) ∧
      ∀ γ s, ∃ j, ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), ∃ t, Above γ s t ∧ Hit (C k) t := by
  let ℬ : Set (Set ℕ) := insert univ (𝒜 ∪
    {B | B.Infinite ∧ ∃ p : List ℕ × ℕ, B = ⋃ m ∈ Ici p.2, Kernel C (m :: p.1)})
  have hℬ : ℬ.Countable := by
    refine (h𝒜.union ((countable_range fun p : List ℕ × ℕ ↦
      ⋃ m ∈ Ici p.2, Kernel C (m :: p.1)).mono ?_)).insert _
    rintro _ ⟨-, p, rfl⟩
    exact ⟨p, rfl⟩
  have hinf : ∀ B ∈ ℬ, B.Infinite := by
    rintro B (rfl | hB | hB)
    · exact infinite_univ
    · exact h𝒜' B hB
    · exact hB.1
  obtain ⟨e, he⟩ := hℬ.exists_eq_range (insert_nonempty _ _)
  obtain ⟨a, ha, ha0, h⟩ := exists_intervals fun j ↦ hinf (e j) (he ▸ mem_range_self j)
  have h' : ∀ B ∈ ℬ, ∃ j, ∀ i ≥ j, ∃ k ∈ Ico (a i) (a (i + 1)), k ∈ B := by
    intro B hB
    obtain ⟨j, rfl⟩ := he ▸ hB
    exact ⟨j, h j⟩
  refine ⟨a, ha, ha0, fun A hA ↦ h' A (Or.inr (Or.inl hA)), fun γ s ↦ ?_⟩
  obtain ⟨t, ht, htN⟩ := exists_node hC γ s
  obtain ⟨j, hj⟩ := h' _ (Or.inr (Or.inr ⟨htN (γ t), (t, γ t), rfl⟩))
  refine ⟨j, fun i hi ↦ ?_⟩
  obtain ⟨k, hk, hkt⟩ := hj i hi
  obtain ⟨m, hm, hkm⟩ := mem_iUnion₂.1 hkt
  obtain ⟨t', ht', hit⟩ := hkm γ
  exact ⟨k, hk, t', (ht.tail ⟨m, hm, rfl⟩).trans ht', hit⟩

end TopologyByExample.OpenProblems.Resolved.FastBranches
