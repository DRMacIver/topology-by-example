/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CoherentFinite
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Resolved.Towers

/-!
# Chains of length `ω₁` of sets of dyadic blocks

The blocks of level `k` are the sets `{x | x / 2 ^ k = m}`. We consider sets of natural numbers
which contain blocks of all levels and which for each `k` are, up to a finite set, unions of blocks
of level `k`. Under the continuum hypothesis there is a sequence of length `ω₁` of such sets,
decreasing modulo finite sets, such that for each set `B` of natural numbers some term of the
sequence is disjoint from `B`, or for some `k` it lies in the union of the blocks of level `k` which
meet `B`, up to a finite set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DyadicTower

/-- A relation in which decreasing sequences have lower bounds has decreasing sequences of length
`ω₁` which meet given dense sets. -/
theorem exists_chain {T : Type} [Nonempty T] {r : T → T → Prop} (hrefl : ∀ a, r a a)
    (htrans : ∀ a b c, r a b → r b c → r a c) {N : OmegaOne → T → Prop}
    (hseq : ∀ a : ℕ → T, (∀ m n, m ≤ n → r (a n) (a m)) → ∃ b, ∀ n, r b (a n))
    (hstep : ∀ α a, ∃ b, r b a ∧ N α b) :
    ∃ B : OmegaOne → T, (∀ α, N α (B α)) ∧ ∀ α γ, γ ≤ α → r (B α) (B γ) := by
  obtain ⟨F, hF⟩ := CoherentFinite.exists_rec (I := OmegaOne) (T := T)
    (fun a F ↦ N a (F a) ∧ ∀ γ < a, r (F a) (F γ))
    (fun a f g hfg h ↦ by
      rw [← hfg a le_rfl]
      exact ⟨h.1, fun γ hγ ↦ hfg γ hγ.le ▸ h.2 γ hγ⟩)
    fun a f hf ↦ by
      obtain ⟨b, hb⟩ : ∃ b, ∀ γ < a, r b (f γ) := by
        rcases isEmpty_or_nonempty (Iio a) with h | h
        · exact ⟨Classical.arbitrary T, fun γ hγ ↦ h.elim ⟨γ, hγ⟩⟩
        have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
        obtain ⟨e, he⟩ := exists_surjective_nat (Iio a)
        have hf' {γ δ : OmegaOne} (hγ : γ < a) (h : δ ≤ γ) : r (f γ) (f δ) := by
          rcases h.eq_or_lt with rfl | h
          · exact hrefl _
          · exact (hf γ hγ).2 δ h
        obtain ⟨b, hb⟩ := hseq (fun n ↦ f (partialSups e n)) fun m n hmn ↦
          hf' (partialSups e n).property ((partialSups e).monotone hmn)
        refine ⟨b, fun γ hγ ↦ ?_⟩
        obtain ⟨n, hn⟩ := he ⟨γ, hγ⟩
        refine htrans _ _ _ (hb n) (hf' (partialSups e n).property ?_)
        have h1 : e n ≤ partialSups e n := le_partialSups e n
        rw [hn] at h1
        exact h1
      obtain ⟨c, hcb, hc⟩ := hstep a b
      refine ⟨c, ?_, fun γ hγ ↦ ?_⟩
      · rwa [Function.update_self]
      · rw [Function.update_self, Function.update_of_ne hγ.ne]
        exact htrans _ _ _ hcb (hb γ hγ)
  refine ⟨F, fun α ↦ (hF α).1, fun α γ h ↦ ?_⟩
  rcases h.eq_or_lt with rfl | h
  · exact hrefl _
  · exact (hF α).2 γ h

/-! ### Dyadic blocks -/

/-- The block of level `k` with number `m`. -/
@[expose] def block (k m : ℕ) : Set ℕ := {x | x / 2 ^ k = m}

theorem div_eq_of_le {k n x y : ℕ} (hkn : k ≤ n) (h : x / 2 ^ k = y / 2 ^ k) :
    x / 2 ^ n = y / 2 ^ n := by
  rw [← Nat.sub_add_cancel hkn, Nat.add_comm, pow_add, ← Nat.div_div_eq_div_mul, h,
    Nat.div_div_eq_div_mul]

theorem finite_block (k m : ℕ) : (block k m).Finite := by
  refine (finite_lt_nat ((m + 1) * 2 ^ k)).subset fun x hx ↦ ?_
  exact (Nat.div_lt_iff_lt_mul (Nat.two_pow_pos k)).1 (Nat.lt_succ_of_le (le_of_eq hx))

/-- The set contains blocks of all levels. -/
@[expose] def Fat (A : Set ℕ) : Prop := ∀ k, ∃ m, block k m ⊆ A

/-- For each `k` the set is a union of blocks of level `k`, up to a finite set. -/
@[expose] def Inv (A : Set ℕ) : Prop :=
  ∀ k, {x | ∃ y, x / 2 ^ k = y / 2 ^ k ∧ ¬ (x ∈ A ↔ y ∈ A)}.Finite

theorem Fat.exists_ge {A : Set ℕ} (hA : Fat A) (k N : ℕ) : ∃ m ≥ N, block k m ⊆ A := by
  obtain ⟨m, hm⟩ := hA (k + N)
  refine ⟨m * 2 ^ N + (2 ^ N - 1), ?_, fun x hx ↦ hm ?_⟩
  · have := Nat.lt_two_pow_self (n := N)
    omega
  · change x / 2 ^ (k + N) = m
    rw [pow_add, ← Nat.div_div_eq_div_mul, show x / 2 ^ k = _ from hx, mul_comm,
      Nat.mul_add_div (Nat.two_pow_pos N), Nat.div_eq_of_lt, add_zero]
    exact Nat.sub_lt (Nat.two_pow_pos N) Nat.one_pos

theorem Fat.of_finite_sdiff {A B : Set ℕ} (hA : Fat A) (h : (A \ B).Finite) : Fat B := by
  intro k
  obtain ⟨N, hN⟩ := h.bddAbove
  obtain ⟨m, hm, hmA⟩ := hA.exists_ge k (N + 1)
  refine ⟨m, fun x hx ↦ by_contra fun hxB ↦ ?_⟩
  have h1 : x ≤ N := hN ⟨hmA hx, hxB⟩
  have h2 : m ≤ x := (show x / 2 ^ k = m from hx) ▸ Nat.div_le_self _ _
  omega

theorem Fat.infinite {A : Set ℕ} (hA : Fat A) : A.Infinite := by
  intro h
  obtain ⟨m, hm⟩ := hA.of_finite_sdiff (B := ∅) (by simpa using h) 0
  exact hm (show m / 2 ^ 0 = m by simp)

/-- A union of blocks, one of each level. -/
theorem good_iUnion (m : ℕ → ℕ) : Fat (⋃ k, block k (m k)) ∧ Inv (⋃ k, block k (m k)) := by
  refine ⟨fun k ↦ ⟨m k, subset_iUnion (fun k ↦ block k (m k)) k⟩, fun n ↦ ?_⟩
  have h1 : ∀ x y, x / 2 ^ n = y / 2 ^ n → ∀ k, n ≤ k → x ∈ block k (m k) → y ∈ block k (m k) :=
    fun x y hxy k hk hx ↦ (div_eq_of_le hk hxy).symm.trans hx
  let F : Set ℕ := ⋃ k ∈ Iio n, ⋃ z ∈ block k (m k), block n (z / 2 ^ n)
  have hF : F.Finite := (finite_Iio n).biUnion fun k _ ↦
    (finite_block k (m k)).biUnion fun z _ ↦ finite_block _ _
  refine hF.subset ?_
  rintro x ⟨y, hxy, h⟩
  have key {u v : ℕ} (huv : u / 2 ^ n = v / 2 ^ n) (hu : u ∈ ⋃ k, block k (m k))
      (hv : v ∉ ⋃ k, block k (m k)) : u ∈ F ∧ v ∈ F := by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hu
    have hkn : k < n := not_le.1 fun h2 ↦ hv (mem_iUnion.2 ⟨k, h1 u v huv k h2 hk⟩)
    exact ⟨mem_iUnion₂.2 ⟨k, hkn, mem_iUnion₂.2 ⟨u, hk, rfl⟩⟩,
      mem_iUnion₂.2 ⟨k, hkn, mem_iUnion₂.2 ⟨u, hk, huv.symm⟩⟩⟩
  by_cases hx : x ∈ ⋃ k, block k (m k)
  · exact (key hxy hx fun hy ↦ h (iff_of_true hx hy)).1
  · exact (key hxy.symm (by_contra fun hy ↦ h (iff_of_false hx hy)) hx).2

/-- Fat sets contain good sets. -/
theorem Fat.exists_good {A : Set ℕ} (hA : Fat A) : ∃ B ⊆ A, Fat B ∧ Inv B := by
  choose m hm using hA
  exact ⟨_, iUnion_subset hm, good_iUnion m⟩

theorem exists_lower {A : ℕ → Set ℕ} (hA : ∀ n, Fat (A n))
    (h : ∀ m n, m ≤ n → (A n \ A m).Finite) :
    ∃ B, (Fat B ∧ Inv B) ∧ ∀ n, (B \ A n).Finite := by
  have h1 (n : ℕ) : Fat (⋂ i ∈ Iic n, A i) := by
    refine (hA n).of_finite_sdiff (((finite_Iic n).biUnion fun i hi ↦ h i n hi).subset ?_)
    rintro x ⟨hx, hx'⟩
    simp only [mem_iInter, not_forall] at hx'
    obtain ⟨i, hi, hxi⟩ := hx'
    exact mem_iUnion₂.2 ⟨i, hi, hx, hxi⟩
  choose m hm using fun n ↦ h1 n n
  refine ⟨_, good_iUnion m, fun n ↦ ((finite_Iio n).biUnion fun k _ ↦
    finite_block k (m k)).subset ?_⟩
  rintro x ⟨hx, hxn⟩
  obtain ⟨k, hk⟩ := mem_iUnion.1 hx
  exact mem_iUnion₂.2 ⟨k, mem_Iio.2 (not_le.1 fun hnk ↦
    hxn (mem_iInter₂.1 (hm k hk) n (mem_Iic.2 hnk))), hk⟩

/-- Every good set can be shrunk to decide a given set. -/
theorem exists_decide {A : Set ℕ} (hA : Fat A ∧ Inv A) (B : Set ℕ) :
    ∃ C, (Fat C ∧ Inv C) ∧ (C \ A).Finite ∧
      (C ∩ B = ∅ ∨ ∃ k, {x ∈ C | ∀ y ∈ B, x / 2 ^ k ≠ y / 2 ^ k}.Finite) := by
  by_cases h : Fat (A \ B)
  · obtain ⟨C, hC, hC'⟩ := h.exists_good
    refine ⟨C, hC', ?_, Or.inl ?_⟩
    · rw [sdiff_eq_empty.2 (hC.trans sdiff_subset)]
      exact finite_empty
    · exact eq_empty_of_forall_notMem fun x hx ↦ (hC hx.1).2 hx.2
  · simp only [Fat, not_forall, not_exists] at h
    obtain ⟨k, hk⟩ := h
    refine ⟨A, hA, by simp, Or.inr ⟨k, (hA.2 k).subset ?_⟩⟩
    rintro x ⟨hx, hxB⟩
    obtain ⟨y, hy, hyA⟩ := not_subset.1 (hk (x / 2 ^ k))
    exact ⟨y, hy.symm, fun h1 ↦ hyA ⟨h1.1 hx, fun hyB ↦ hxB y hyB hy.symm⟩⟩

/-- The tower. -/
theorem exists_tower (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ A : OmegaOne → Set ℕ,
    (∀ ξ, Fat (A ξ) ∧ Inv (A ξ)) ∧ (∀ η ξ, ξ ≤ η → (A η \ A ξ).Finite) ∧
    ∀ B : Set ℕ, ∃ ξ, A ξ ∩ B = ∅ ∨ ∃ k, {x ∈ A ξ | ∀ y ∈ B, x / 2 ^ k ≠ y / 2 ^ k}.Finite := by
  obtain ⟨e, he⟩ := Towers.exists_enumeration hCH (T := Set ℕ) (by simp)
  let T : Type := {A : Set ℕ // Fat A ∧ Inv A}
  have : Nonempty T := ⟨⟨_, good_iUnion id⟩⟩
  obtain ⟨A, hA, hdec⟩ := exists_chain (T := T) (r := fun A B ↦ (A.val \ B.val).Finite)
    (N := fun ξ A ↦ A.val ∩ e ξ = ∅ ∨ ∃ k, {x ∈ A.val | ∀ y ∈ e ξ, x / 2 ^ k ≠ y / 2 ^ k}.Finite)
    (fun A ↦ by simp) (fun A B C h1 h2 ↦ (h1.union h2).subset fun x hx ↦ by
      by_cases hB : x ∈ B.val
      · exact Or.inr ⟨hB, hx.2⟩
      · exact Or.inl ⟨hx.1, hB⟩)
    (fun a ha ↦ by
      obtain ⟨B, hB, hBa⟩ := exists_lower (fun n ↦ (a n).property.1) ha
      exact ⟨⟨B, hB⟩, hBa⟩)
    fun ξ A ↦ by
      obtain ⟨C, hC, hCA, h⟩ := exists_decide A.property (e ξ)
      exact ⟨⟨C, hC⟩, hCA, h⟩
  refine ⟨fun ξ ↦ (A ξ).val, fun ξ ↦ (A ξ).property, hdec, fun B ↦ ?_⟩
  obtain ⟨ξ, rfl⟩ := he B
  exact ⟨ξ, hA ξ⟩

end TopologyByExample.OpenProblems.Resolved.DyadicTower
