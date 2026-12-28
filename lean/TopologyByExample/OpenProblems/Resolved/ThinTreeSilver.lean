/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinTreeBig
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# There are no large sides

If the continuum is larger than `ℵ₁` and `A` is an antichain, then no side is large. Otherwise build
a binary tree of large sides of height `ω` such that the sides on each level have extensions, above
members of `A`, by pairwise incomparable nodes. Every branch of this tree has an upper bound, which
is big; so it has an extension by `k` nodes above a new member of `A`. That member is incompatible
with all members chosen along the branch, and therefore one of the `k` nodes is above one of the
nodes chosen on each level of the binary tree. There are `2 ^ ℵ₀` branches but only `ℵ₁` nodes on
the relevant levels of the given tree, so `k + 1` branches have the same `k` nodes; this contradicts
the pairwise incomparability.

This is an argument of J. Silver on trees and countably closed partial orders.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

variable {I κ T : Type} [LinearOrder I] [LinearOrder κ] [PartialOrder T] {ht : T → κ}
  {A : Set (Cond I ht)} {σ : Side I ht} {K : Set (T × ℕ)} {k : ℕ}

/-- Two extensions of the same set `K` on the same side above different members of an antichain
contain comparable nodes. -/
theorem exists_comparable (hA : SetTheory.IsForcingAntichain A) (hK : K.Finite) {ρ ρ' : Side I ht}
    (hρ : ρ ≤ ρ') {L L' : Fin k → T × ℕ} {a a' : Cond I ht} (ha : a ∈ A) (ha' : a' ∈ A)
    (hne : a ≠ a') (h1 : ρ.Fits (K ∪ range L)) (h2 : ρ'.Fits (K ∪ range L')) (hs : a.side ≤ ρ)
    (hs' : a'.side ≤ ρ') (hc : a.colours ⊆ K ∪ range L) (hc' : a'.colours ⊆ K ∪ range L') :
    ∃ i j, (L i).1 < (L' j).1 ∨ (L' j).1 < (L i).1 := by
  by_contra hcon
  push Not at hcon
  have h1' := h1.mono hρ
  have hfit : ρ'.Fits (K ∪ range L ∪ (K ∪ range L')) := by
    refine ⟨?_, ?_, ?_⟩
    · rintro x (hx | hx)
      exacts [h1'.level x hx, h2.level x hx]
    · rintro x (hx | hx)
      exacts [h1'.free x hx, h2.free x hx]
    · rintro x (hx | hx) y (hy | hy) hxy hlt
      · exact h1.not_lt x hx y hy hxy hlt
      · rcases hx with hx | ⟨i, rfl⟩
        · exact h2.not_lt x (.inl hx) y hy hxy hlt
        · rcases hy with hy | ⟨j, rfl⟩
          · exact h1.not_lt _ (.inr (mem_range_self i)) y (.inl hy) hxy hlt
          · exact (hcon i j).1 hlt
      · rcases hx with hx | ⟨i, rfl⟩
        · exact h1.not_lt x (.inl hx) y hy hxy hlt
        · rcases hy with hy | ⟨j, rfl⟩
          · exact h2.not_lt _ (.inr (mem_range_self i)) y (.inl hy) hxy hlt
          · exact (hcon j i).2 hlt
      · exact h2.not_lt x hx y hy hxy hlt
  exact hA a ha a' ha' hne ⟨⟨ρ', _, (hK.union (finite_range L)).union
    (hK.union (finite_range L')), hfit⟩, ⟨hs.trans hρ, hc.trans subset_union_left⟩,
    hs', hc'.trans subset_union_right⟩

/-- The binary tree of large sides. -/
theorem Large.exists_scheme (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    (h : Large A σ K k) : ∃ (S : (n : ℕ) → (Fin n → Bool) → Side I ht)
      (L : (n : ℕ) → (Fin n → Bool) → Fin k → T × ℕ) (a : (n : ℕ) → (Fin n → Bool) → Cond I ht),
      (∀ n s, σ ≤ S n s) ∧ (∀ n (s : Fin (n + 1) → Bool), S n (Fin.init s) ≤ S (n + 1) s) ∧
      (∀ n (s : Fin (n + 1) → Bool), a n (Fin.init s) ∈ A ∧
        (S (n + 1) s).Fits (K ∪ range (L n (Fin.init s))) ∧
        (a n (Fin.init s)).side ≤ S (n + 1) s ∧
        (a n (Fin.init s)).colours ⊆ K ∪ range (L n (Fin.init s))) ∧
      ∀ n s s', s ≠ s' → ∀ i j, ¬ (L n s i).1 ≤ (L n s' j).1 := by
  have key (n : ℕ) (S : (Fin n → Bool) → {τ // σ ≤ τ}) :
      ∃ (ρ : (Fin n → Bool) → {τ // σ ≤ τ}) (L : (Fin n → Bool) → Fin k → T × ℕ)
        (a : (Fin n → Bool) → Cond I ht), (∀ s, (S s).val ≤ (ρ s).val ∧ a s ∈ A ∧
          (ρ s).val.Fits (K ∪ range (L s)) ∧ (a s).side ≤ (ρ s).val ∧
          (a s).colours ⊆ K ∪ range (L s)) ∧
        ∀ s s', s ≠ s' → ∀ i j, ¬ (L s i).1 ≤ (L s' j).1 := by
    obtain ⟨L, h1, h2⟩ := exists_incomparable hT hI (fun s ↦ (S s).val)
      fun s ↦ h.mono (S s).property
    choose a ha ρ hρ h3 h4 h5 using h1
    exact ⟨fun s ↦ ⟨ρ s, (S s).property.trans (hρ s)⟩, L, a,
      fun s ↦ ⟨hρ s, ha s, h3 s, h4 s, h5 s⟩, h2⟩
  choose ρ L a h1 h2 using key
  let S (n : ℕ) : (Fin n → Bool) → {τ // σ ≤ τ} :=
    Nat.rec (motive := fun n ↦ (Fin n → Bool) → {τ // σ ≤ τ}) (fun _ ↦ ⟨σ, le_rfl⟩)
      (fun n Sn s ↦ ρ n Sn (Fin.init s)) n
  exact ⟨fun n s ↦ (S n s).val, fun n ↦ L n (S n), fun n ↦ a n (S n), fun n s ↦ (S n s).property,
    fun n s ↦ (h1 n (S n) (Fin.init s)).1, fun n s ↦ (h1 n (S n) (Fin.init s)).2,
    fun n ↦ h2 n (S n)⟩

/-- Countably many levels have at most `ℵ₁` nodes. -/
theorem IsThinTree.card_levels_le (hT : IsThinTree ht) {Λ : Set κ} (hΛ : Λ.Countable) :
    #{t | ht t ∈ Λ} ≤ ℵ₁ := by
  have h1 : {t | ht t ∈ Λ} = ⋃ x : Λ, ht ⁻¹' {x.val} := by
    ext t
    simp
  rw [h1]
  calc #(⋃ x : Λ, ht ⁻¹' {x.val}) ≤ #Λ * ⨆ x : Λ, #(ht ⁻¹' {x.val}) := mk_iUnion_le _
    _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' (hΛ.le_aleph0.trans (aleph0_le_aleph 1))
        (ciSup_le' fun x ↦ hT.card_le x.val)
    _ = ℵ₁ := mul_eq_self (aleph0_le_aleph 1)

omit [PartialOrder T] in
/-- Among functions from a set of size `2 ^ ℵ₀` to finite sequences of members of a set of size
`ℵ₁`, one value is taken `k + 1` times. -/
theorem exists_same_value (hc : ℵ₁ < (𝔠 : Cardinal.{0})) {Θ : Set T} (hΘ : #Θ ≤ ℵ₁)
    (Φ : (ℕ → Bool) → Fin k → Θ) : ∃ x : Fin (k + 1) → ℕ → Bool, Function.Injective x ∧
      ∀ m m', Φ (x m) = Φ (x m') := by
  have h1 : #(Fin k → Θ) ≤ ℵ₁ := by
    rw [mk_arrow]
    simp only [lift_id, mk_fin]
    exact (power_le_power_right hΘ).trans (by
      rw [← Nat.cast_id k]
      exact power_nat_le (aleph0_le_aleph 1))
  have h2 : #((Fin k → Θ) ⊕ ℕ) < #(ℕ → Bool) := by
    have h3 : #(ℕ → Bool) = 𝔠 := by simp
    rw [h3, mk_sum]
    simp only [lift_id, mk_nat]
    exact (add_le_add h1 (aleph0_le_aleph 1)).trans_lt
      ((add_eq_self (aleph0_le_aleph 1)).trans_lt hc)
  obtain ⟨φ, hφ⟩ := exists_infinite_fiber (fun x ↦ (Sum.inl (Φ x) : (Fin k → Θ) ⊕ ℕ)) h2
  let e := Infinite.natEmbedding ↥((fun x ↦ (Sum.inl (Φ x) : (Fin k → Θ) ⊕ ℕ)) ⁻¹' {φ})
  refine ⟨fun m ↦ (e m).val, fun m m' h ↦ Fin.ext (e.injective (Subtype.ext h)), fun m m' ↦ ?_⟩
  have h3 : (Sum.inl (Φ (e m).val) : (Fin k → Θ) ⊕ ℕ) = φ := (e m).property
  have h4 : (Sum.inl (Φ (e m').val) : (Fin k → Θ) ⊕ ℕ) = φ := (e m').property
  exact Sum.inl_injective (h3.trans h4.symm)

/-- Along one branch of the binary tree: there are `k` nodes on countably many levels such that one
of them is above one of the nodes chosen at each step. -/
theorem Large.exists_trace (hT : IsThinTree ht) (hI : CountablyBounded I) [Nonempty I]
    (hA : SetTheory.IsForcingAntichain A) (hK : K.Finite) (h : Large A σ K k)
    {f : ℕ → Side I ht} (hf : Monotone f) (hσ : σ ≤ f 0) {Λ : Set κ}
    (hfΛ : ∀ n, (f n).heights ⊆ Λ) {δ : κ} (hδ : ∀ y ∈ Λ, y < δ) {L : ℕ → Fin k → T × ℕ}
    {a : ℕ → Cond I ht} (ha : ∀ n, a n ∈ A ∧ (f (n + 1)).Fits (K ∪ range (L n)) ∧
      (a n).side ≤ f (n + 1) ∧ (a n).colours ⊆ K ∪ range (L n)) :
    ∃ θ : Fin k → {t | ht t ∈ insert δ Λ}, ∀ n, ∃ i j, (L n j).1 ≤ (θ i).val := by
  classical
  have hLΛ (n j) : ht (L n j).1 ∈ Λ :=
    hfΛ (n + 1) ((ha n).2.1.level _ (.inr (mem_range_self j)))
  obtain ⟨τ, hτ, hτl⟩ := Side.exists_iSup f hf
  have hτΛ : τ.heights ⊆ Λ := by
    rintro _ ⟨u, hu, rfl⟩
    rw [hτl] at hu
    obtain ⟨n, hn⟩ := mem_iUnion.1 hu
    exact hfΛ n ⟨u, hn, rfl⟩
  obtain ⟨υ, hυ, i₀, -, hυl⟩ := Side.exists_level hI τ (fun y hy ↦ hδ y (hτΛ hy))
    (Classical.arbitrary I)
  have hυΛ : υ.heights ⊆ insert δ Λ := by
    rintro _ ⟨u, hu, rfl⟩
    rw [hυl] at hu
    rcases hu with rfl | hu
    exacts [mem_insert _ _, mem_insert_of_mem _ (hτΛ ⟨u, hu, rfl⟩)]
  have hδυ : δ ∈ υ.heights := ⟨(i₀, δ), hυl ▸ mem_insert _ _, rfl⟩
  have hfυ (n : ℕ) : f n ≤ υ := (hτ n).trans hυ
  obtain ⟨M, b, ⟨hb, ρ, hρ, hfit, hbs, hbc⟩, hbA, hbE⟩ := h υ (hσ.trans (hfυ 0))
    (⋃ n, ⋃ j, {t ∈ Iic (L n j).1 | ht t ∈ υ.heights})
    (countable_iUnion fun n ↦ countable_iUnion fun j ↦
      hT.countable_chain (fun s hs s' hs' _ ↦ hT.total hs hs') υ.countable_heights)
    (range a) (countable_range a)
  have hnew (i : Fin k) (hm : ht (M i).1 ∉ υ.heights) : δ < ht (M i).1 :=
    (Side.mem_heights_or hρ (hfit.level _ (.inr (mem_range_self i)))).resolve_left hm δ hδυ
  -- replace high nodes by their restrictions to the level `δ`
  have hθ (i : Fin k) : ∃ t : {t | ht t ∈ insert δ Λ}, t.val ≤ (M i).1 ∧
      (ht (M i).1 ∈ υ.heights → t.val = (M i).1) ∧ (ht (M i).1 ∉ υ.heights → ht t.val = δ) := by
    by_cases hm : ht (M i).1 ∈ υ.heights
    · exact ⟨⟨(M i).1, hυΛ hm⟩, le_rfl, fun _ ↦ rfl, fun h ↦ (h hm).elim⟩
    · obtain ⟨t, ht1, ht2⟩ := hT.exists_le (M i).1 δ (hnew i hm).le
      exact ⟨⟨t, .inl ht2⟩, ht1, fun h ↦ (hm h).elim, fun _ ↦ ht2⟩
  choose θ h1 h2 h3 using hθ
  refine ⟨θ, fun n ↦ ?_⟩
  obtain ⟨haA, hafit, has, hac⟩ := ha n
  obtain ⟨j, i, hij | hij⟩ := exists_comparable hA hK ((hfυ (n + 1)).trans hρ) haA hb
    (fun he ↦ hbA (he ▸ mem_range_self n)) hafit hfit has hbs hac hbc
  · refine ⟨i, j, ?_⟩
    by_cases hm : ht (M i).1 ∈ υ.heights
    · exact h2 i hm ▸ hij.le
    · exact hT.le_of_ht_le hij.le (h1 i) ((hδ _ (hLΛ n j)).le.trans (h3 i hm).ge)
  · refine (hbE i (mem_iUnion₂.2 ⟨n, j, hij.le, ?_⟩)).elim
    by_contra hm
    exact absurd ((hnew i hm).trans (hT.lt hij)) (hδ _ (hLΛ n j)).not_gt

/-- If the continuum is larger than `ℵ₁`, then no side is large for an antichain. -/
theorem not_large (hc : ℵ₁ < (𝔠 : Cardinal.{0})) (hT : IsThinTree ht) (hI : CountablyBounded I)
    [Nonempty I] (hA : SetTheory.IsForcingAntichain A) (hK : K.Finite) : ¬ Large A σ K k := by
  classical
  intro h
  obtain ⟨S, L, a, hσ, hS, ha, hL⟩ := h.exists_scheme hT hI
  let res (x : ℕ → Bool) (n : ℕ) : Fin n → Bool := fun i ↦ x i
  -- the relevant levels
  let Λ : Set κ := ⋃ n, ⋃ s, (S n s).heights
  have hΛ : Λ.Countable := countable_iUnion fun n ↦ countable_iUnion fun s ↦
    (S n s).countable_heights
  obtain ⟨δ, hδ⟩ := hT.bounded Λ hΛ
  have hx (x : ℕ → Bool) : ∃ θ : Fin k → {t | ht t ∈ insert δ Λ}, ∀ n, ∃ i j,
      (L n (res x n) j).1 ≤ (θ i).val :=
    h.exists_trace hT hI hA hK (f := fun n ↦ S n (res x n)) (a := fun n ↦ a n (res x n))
      (monotone_nat_of_le_succ fun n ↦ hS n (res x (n + 1))) (hσ 0 _)
      (fun n ↦ subset_iUnion₂ (s := fun n s ↦ (S n s).heights) n (res x n)) hδ
      fun n ↦ ha n (res x (n + 1))
  choose θ hθ using hx
  have hΘ := hT.card_levels_le (hΛ.insert δ)
  obtain ⟨x, hxi, hxe⟩ := exists_same_value hc hΘ θ
  have hsep (m m' : Fin (k + 1)) : ∃ n, m ≠ m' → x m n ≠ x m' n := by
    by_cases hm : m = m'
    · exact ⟨0, fun h ↦ (h hm).elim⟩
    · obtain ⟨n, hn⟩ := Function.ne_iff.1 (hxi.ne hm)
      exact ⟨n, fun _ ↦ hn⟩
  choose f hf using hsep
  let N := (Finset.univ.sup fun p : Fin (k + 1) × Fin (k + 1) ↦ f p.1 p.2) + 1
  have hN (m m') (hm : m ≠ m') : res (x m) N ≠ res (x m') N := by
    intro he
    refine hf m m' hm (congrFun he ⟨f m m', Nat.lt_succ_of_le ?_⟩)
    exact Finset.le_sup (f := fun p : Fin (k + 1) × Fin (k + 1) ↦ f p.1 p.2)
      (Finset.mem_univ (m, m'))
  choose i j hij using fun m ↦ hθ (x m) N
  obtain ⟨m, m', hm, him⟩ := Fintype.exists_ne_map_eq_of_card_lt i (by simp)
  have h1 := hij m
  have h2 := hij m'
  rw [him, hxe m m'] at h1
  rcases hT.total h1 h2 with h3 | h3
  · exact hL N _ _ (hN m m' hm) _ _ h3
  · exact hL N _ _ (hN m' m hm.symm) _ _ h3

end TopologyByExample.OpenProblems.Resolved.ThinTrees
