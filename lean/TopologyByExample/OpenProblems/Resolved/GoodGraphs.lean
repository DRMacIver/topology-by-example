/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Set.Card
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Finset.Sort
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.GroupWithZero.Action.Defs
import Mathlib.Algebra.BigOperators.GroupWithZero.Action
import Mathlib.Combinatorics.Enumerative.DoubleCounting
import TopologyByExample.OpenProblems.Resolved.SparseLines

/-!
# Graphs of bounded degree which are hard to destroy

A set `W` of vertices of a graph is `(0, c)`-good if it contains an edge. It is `(r + 1, c)`-good if
for every set `P` and every colouring of the vertices for which `W` has at most `c` points of each
colour there is an `(r, c)`-good subset of `W` which lies in `P` or in its complement and whose
points have different colours. We show that for all `r` and `D` there is a number `d` such that for
every `c` there is a finite graph with degrees at most `d` in which all sets with at least the
`D`-th part of the vertices are `(r, c)`-good.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Finset

namespace TopologyByExample.OpenProblems.Resolved.GoodGraphs

open Classical in
/-- The `(r, c)`-good sets of vertices of a graph with adjacency relation `A`. -/
@[expose] def Good {V : Type} (A : V → V → Prop) (c : ℕ) : ℕ → Finset V → Prop
  | 0, W => ∃ x ∈ W, ∃ y ∈ W, A x y
  | r + 1, W => ∀ (P : Set V) (f : V → ℕ), (∀ n, #{x ∈ W | f x = n} ≤ c) →
      ∃ T ⊆ W, ((∀ x ∈ T, x ∈ P) ∨ ∀ x ∈ T, x ∉ P) ∧ Set.InjOn f T ∧ Good A c r T

section Basic

variable {V U : Type} {A : V → V → Prop} {c r : ℕ} {W W' : Finset V}

theorem Good.mono (h : Good A c r W) (hW : W ⊆ W') : Good A c r W' := by
  cases r with
  | zero =>
    obtain ⟨x, hx, y, hy, hxy⟩ := h
    exact ⟨x, hW hx, y, hW hy, hxy⟩
  | succ r =>
    intro P f hf
    obtain ⟨T, hT, h⟩ := h P f fun n ↦ (card_le_card (filter_subset_filter _ hW)).trans (hf n)
    exact ⟨T, hT.trans hW, h⟩

theorem Good.anti {c' : ℕ} (h : Good A c r W) (hc : c' ≤ c) : Good A c' r W := by
  induction r generalizing W with
  | zero => exact h
  | succ r ih =>
    intro P f hf
    obtain ⟨T, hT, h1, h2, h3⟩ := h P f fun n ↦ (hf n).trans hc
    exact ⟨T, hT, h1, h2, ih h3⟩

private theorem exists_colouring (W : Finset V) (hc : 1 ≤ c) :
    ∃ f : V → ℕ, ∀ n, #{x ∈ W | f x = n} ≤ c := by
  classical
  refine ⟨fun x ↦ if h : x ∈ W then (W.equivFin ⟨x, h⟩).val else 0, fun n ↦ ?_⟩
  refine (card_le_one.2 fun x hx y hy ↦ ?_).trans hc
  obtain ⟨hx, hxn⟩ := mem_filter.1 hx
  obtain ⟨hy, hyn⟩ := mem_filter.1 hy
  have h1 := (dite_eq_left hx).symm.trans hxn
  have h2 := (dite_eq_left hy).symm.trans hyn
  exact congrArg Subtype.val (W.equivFin.injective (Fin.ext (h1.trans h2.symm)))

theorem Good.of_union [DecidableEq V] (hc : 1 ≤ c) (h : Good A c (r + 1) (W ∪ W')) :
    Good A c r W ∨ Good A c r W' := by
  obtain ⟨f, hf⟩ := exists_colouring (W ∪ W') hc
  obtain ⟨T, hT, h1, -, h2⟩ := h {x | x ∈ W} f fun n ↦ by convert hf n
  rcases h1 with h1 | h1
  · exact Or.inl (h2.mono h1)
  · exact Or.inr (h2.mono fun x hx ↦ (mem_union.1 (hT hx)).resolve_left (h1 x hx))

theorem Good.of_succ (hc : 1 ≤ c) (h : Good A c (r + 1) W) : Good A c r W := by
  classical
  have h1 : Good A c (r + 1) (W ∪ W) := by rwa [union_self]
  exact (h1.of_union hc).elim id id

theorem Good.of_le {s : ℕ} (hc : 1 ≤ c) (h : Good A c s W) (hr : r ≤ s) : Good A c r W := by
  induction s, hr using Nat.le_induction with
  | base => exact h
  | succ s _ ih => exact ih (h.of_succ hc)

theorem Good.image [DecidableEq U] {B : U → U → Prop} {φ : V → U} (hφ : Function.Injective φ)
    (hAB : ∀ x y, A x y → B (φ x) (φ y)) (h : Good A c r W) : Good B c r (W.image φ) := by
  induction r generalizing W with
  | zero =>
    obtain ⟨x, hx, y, hy, hxy⟩ := h
    exact ⟨φ x, mem_image_of_mem _ hx, φ y, mem_image_of_mem _ hy, hAB x y hxy⟩
  | succ r ih =>
    classical
    intro P f hf
    obtain ⟨T, hT, h1, h2, h3⟩ := h (φ ⁻¹' P) (f ∘ φ) fun n ↦ by
      refine le_trans ?_ (hf n)
      rw [filter_image, card_image_of_injective _ hφ]
      exact card_le_card fun x hx ↦ by simpa using hx
    refine ⟨T.image φ, image_subset_image hT, ?_, ?_, ih h3⟩
    · exact h1.imp (fun h x hx ↦ by obtain ⟨y, hy, rfl⟩ := mem_image.1 hx; exact h y hy)
        fun h x hx ↦ by obtain ⟨y, hy, rfl⟩ := mem_image.1 hx; exact h y hy
    · rw [coe_image]
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hxy
      exact congrArg φ (h2 hx hy hxy)

end Basic

open SparseLines

section Count

variable {V : Type} [DecidableEq V]

/-- The points of `W` on the line `e` whose colour occurs only once on this line. -/
private def clean (W : Finset V) (f : V → ℕ) (e : Finset V) : Finset V :=
  {x ∈ e ∩ W | ∀ y ∈ e ∩ W, f y = f x → y = x}

private theorem mem_clean {W : Finset V} {f : V → ℕ} {e : Finset V} {x : V} :
    x ∈ clean W f e ↔ x ∈ e ∩ W ∧ ∀ y ∈ e ∩ W, f y = f x → y = x := mem_filter

private theorem sum_through (L : Finset (Finset V)) (W : Finset V) :
    ∑ x ∈ W, #(through L x) = ∑ e ∈ L, #(e ∩ W) := by
  have h := sum_card_bipartiteAbove_eq_sum_card_bipartiteBelow (s := W) (t := L)
    (fun x e ↦ x ∈ e)
  refine h.trans (sum_congr rfl fun e _ ↦ congrArg card ?_)
  ext x
  simp [bipartiteBelow, and_comm]

private theorem card_dirty (W : Finset V) (f : V → ℕ) (e : Finset V) :
    #(e ∩ W) ≤ #(clean W f e) + ∑ n ∈ W.image f, 2 * (#(e ∩ {x ∈ W | f x = n}) - 1) := by
  let R (n : ℕ) : Finset V := e ∩ {x ∈ W | f x = n}
  let S (n : ℕ) : Finset V := if 2 ≤ #(R n) then R n else ∅
  have h1 : e ∩ W ⊆ clean W f e ∪ (W.image f).biUnion S := by
    intro x hx
    by_cases h : ∀ y ∈ e ∩ W, f y = f x → y = x
    · exact mem_union_left _ (mem_filter.2 ⟨hx, h⟩)
    · push Not at h
      obtain ⟨y, hy, hyx, hne⟩ := h
      obtain ⟨hxe, hxW⟩ := mem_inter.1 hx
      obtain ⟨hye, hyW⟩ := mem_inter.1 hy
      have hxR : x ∈ R (f x) := mem_inter.2 ⟨hxe, mem_filter.2 ⟨hxW, rfl⟩⟩
      have hyR : y ∈ R (f x) := mem_inter.2 ⟨hye, mem_filter.2 ⟨hyW, hyx⟩⟩
      have h2 : 2 ≤ #(R (f x)) := one_lt_card.2 ⟨x, hxR, y, hyR, hne.symm⟩
      refine mem_union_right _ (mem_biUnion.2 ⟨f x, mem_image_of_mem f hxW, ?_⟩)
      dsimp only [S]
      rwa [ite_eq_left h2]
  refine (card_le_card h1).trans ((card_union_le _ _).trans (Nat.add_le_add_left
    (card_biUnion_le.trans (sum_le_sum fun n _ ↦ ?_)) _))
  dsimp only [S]
  split_ifs with h
  · change #(R n) ≤ 2 * (#(R n) - 1)
    omega
  · simp

private theorem sum_dirty {L : Finset (Finset V)} {c : ℕ} (hL : Sparse c L) {W : Finset V}
    {f : V → ℕ} (hf : ∀ n, #{x ∈ W | f x = n} ≤ c) :
    ∑ e ∈ L, #(e ∩ W) ≤ ∑ e ∈ L, #(clean W f e) + 2 * #W := by
  refine (sum_le_sum fun e _ ↦ card_dirty W f e).trans ?_
  rw [sum_add_distrib, sum_comm]
  refine Nat.add_le_add_left ?_ _
  rw [card_eq_sum_card_image f W, mul_sum]
  refine sum_le_sum fun n hn ↦ ?_
  rw [← mul_sum]
  refine Nat.mul_le_mul_left 2 ?_
  obtain ⟨x, hx, rfl⟩ := mem_image.1 hn
  exact (Nat.le_succ _).trans (hL _ ⟨x, mem_filter.2 ⟨hx, rfl⟩⟩ (hf _))

/-- Some line has many points of `W` with different colours. -/
private theorem exists_clean [Fintype V] [Nonempty V] {L : Finset (Finset V)} {c h D : ℕ}
    (hL : Sparse c L) (hh : ∀ e ∈ L, #e = h) (hk : ∀ x, #(through L x) ≤ 8 * D)
    (hdef : 8 * D * #{x | #(through L x) < 8 * D} ≤ Fintype.card V) {W : Finset V}
    (hW : Fintype.card V ≤ 2 * D * #W) {f : V → ℕ} (hf : ∀ n, #{x ∈ W | f x = n} ≤ c) :
    ∃ e ∈ L, h ≤ 8 * D * #(clean W f e) := by
  by_contra hcon
  push Not at hcon
  have hV : 0 < Fintype.card V := Fintype.card_pos
  have hWV : #W ≤ Fintype.card V := card_le_univ W
  have h1 : 8 * D * #W ≤ ∑ x ∈ W, #(through L x) + 8 * D * #{x | #(through L x) < 8 * D} := by
    have h2 (x : V) : 8 * D ≤ #(through L x) + if #(through L x) < 8 * D then 8 * D else 0 := by
      split_ifs <;> omega
    calc 8 * D * #W = ∑ _x ∈ W, 8 * D := by rw [sum_const, smul_eq_mul, mul_comm]
      _ ≤ ∑ x ∈ W, (#(through L x) + if #(through L x) < 8 * D then 8 * D else 0) :=
          sum_le_sum fun x _ ↦ h2 x
      _ ≤ _ := by
          rw [sum_add_distrib, ← sum_filter, sum_const, smul_eq_mul, mul_comm (#_)]
          exact Nat.add_le_add_left (Nat.mul_le_mul_left _
            (card_le_card (filter_subset_filter _ (subset_univ W)))) _
  rw [sum_through] at h1
  have h3 := sum_dirty hL hf
  have h4 : Fintype.card V ≤ ∑ e ∈ L, #(clean W f e) := by
    have : 4 * Fintype.card V ≤ 8 * D * #W := by nlinarith
    omega
  have h5 : #L * h ≤ 8 * D * Fintype.card V := by
    have h6 : ∑ e ∈ L, #(e ∩ univ) = #L * h := by
      rw [sum_congr rfl fun e he ↦ (by rw [inter_univ, hh e he] : #(e ∩ univ) = h), sum_const,
        smul_eq_mul]
    rw [← h6, ← sum_through]
    refine (sum_le_sum fun x _ ↦ hk x).trans ?_
    rw [sum_const, smul_eq_mul, card_univ, mul_comm]
  have h7 : L.Nonempty := by
    by_contra h7
    obtain rfl := not_nonempty_iff_eq_empty.1 h7
    rw [sum_empty] at h4
    omega
  have h8 : 8 * D * ∑ e ∈ L, #(clean W f e) < #L * h := by
    rw [mul_sum]
    refine (sum_lt_sum_of_nonempty h7 hcon).trans_le ?_
    rw [sum_const, smul_eq_mul]
  have h9 := Nat.mul_le_mul_left (8 * D) h4
  omega

end Count

/-- Graphs of bounded degree in which all sets of positive density are good. -/
theorem exists_graph (r D : ℕ) (hD : 1 ≤ D) : ∃ d, ∀ c, ∃ (N : ℕ) (A : Fin N → Fin N → Prop),
    0 < N ∧ (∀ x y, A x y → A y x) ∧ (∀ x, ¬ A x x) ∧ (∀ x, {y | A x y}.ncard ≤ d) ∧
      ∀ W : Finset (Fin N), N ≤ D * #W → Good A c r W := by
  classical
  induction r generalizing D with
  | zero =>
    refine ⟨D + 1, fun c ↦ ⟨D + 1, fun x y ↦ x ≠ y, D.succ_pos, fun x y h ↦ h.symm,
      fun x h ↦ h rfl, fun x ↦ ?_, fun W hW ↦ ?_⟩⟩
    · exact (Set.ncard_le_card _).trans (by simp)
    · have h1 : 1 < #W := by
        by_contra h
        have := Nat.mul_le_mul_left D (not_lt.1 h)
        omega
      obtain ⟨x, hx, y, hy, hxy⟩ := one_lt_card.1 h1
      exact ⟨x, hx, y, hy, hxy⟩
  | succ r ih =>
    obtain ⟨d, hd⟩ := ih (8 * D) (by omega)
    refine ⟨8 * D * d, fun c₀ ↦ ?_⟩
    obtain ⟨c, hc, hc₀⟩ : ∃ c, 1 ≤ c ∧ c₀ ≤ c := ⟨max c₀ 1, le_max_right _ _, le_max_left _ _⟩
    obtain ⟨h, A, hh0, hAs, hAi, hAd, hA⟩ := hd c
    have hh : 2 ≤ h := by
      have h1 : Good A c r univ := hA _ (by
        rw [card_univ, Fintype.card_fin]
        exact Nat.le_mul_of_pos_left h (by omega))
      obtain ⟨x, -, y, -, hxy⟩ := h1.of_le hc r.zero_le
      have h2 : x ≠ y := fun h ↦ hAi y (h ▸ hxy)
      have := Fin.val_ne_of_ne h2
      omega
    let N := 8 * D * (h * (1 + 8 * D * h) ^ c)
    have hN : 0 < N := by positivity
    have : Nonempty (Fin N) := ⟨⟨0, hN⟩⟩
    obtain ⟨L, hLh, hLk, hLs, hLd⟩ := exists_lines (V := Fin N) (8 * D) c hh hc
    have hψ (e : Finset (Fin N)) : ∃ ψ : Fin h → Fin N,
        #e = h → Function.Injective ψ ∧ univ.image ψ = e := by
      by_cases he : #e = h
      · exact ⟨e.orderEmbOfFin he, fun _ ↦ ⟨(e.orderEmbOfFin he).injective, by simp⟩⟩
      · exact ⟨fun _ ↦ ⟨0, hN⟩, fun h ↦ (he h).elim⟩
    choose ψ hψ using hψ
    let B : Fin N → Fin N → Prop := fun x y ↦ ∃ e ∈ L, ∃ a b, A a b ∧ ψ e a = x ∧ ψ e b = y
    refine ⟨N, B, hN, ?_, ?_, fun x ↦ ?_, fun W hW ↦ ?_⟩
    · rintro x y ⟨e, he, a, b, hab, ha, hb⟩
      exact ⟨e, he, b, a, hAs a b hab, hb, ha⟩
    · rintro x ⟨e, he, a, b, hab, ha, hb⟩
      have h1 : a = b := (hψ e (hLh e he)).1 (ha.trans hb.symm)
      exact hAi b (h1 ▸ hab)
    · let S (e : Finset (Fin N)) : Finset (Fin N) := {y | ∃ a b, A a b ∧ ψ e a = x ∧ ψ e b = y}
      have h1 : {y | B x y} ⊆ ((through L x).biUnion S : Finset (Fin N)) := by
        rintro y ⟨e, he, a, b, hab, ha, hb⟩
        have h2 : x ∈ e := by
          rw [← (hψ e (hLh e he)).2]
          exact mem_image.2 ⟨a, mem_univ a, ha⟩
        exact mem_biUnion.2 ⟨e, mem_filter.2 ⟨he, h2⟩, mem_filter.2 ⟨mem_univ y, a, b, hab, ha, hb⟩⟩
      refine (Set.ncard_le_ncard h1).trans ?_
      rw [Set.ncard_coe_finset]
      refine (card_biUnion_le_card_mul _ _ d fun e he ↦ ?_).trans (Nat.mul_le_mul_right d (hLk x))
      obtain ⟨heL, hxe⟩ := mem_filter.1 he
      have hψe := hψ e (hLh e heL)
      have h2 : x ∈ univ.image (ψ e) := by rwa [hψe.2]
      obtain ⟨a, -, ha⟩ := mem_image.1 h2
      have h3 : (S e : Set (Fin N)) ⊆ ψ e '' {b | A a b} := by
        intro y hy
        obtain ⟨-, a', b, hab, ha', hb⟩ := mem_filter.1 (mem_coe.1 hy)
        have h4 : a' = a := hψe.1 (ha'.trans ha.symm)
        exact ⟨b, h4 ▸ hab, hb⟩
      rw [← Set.ncard_coe_finset]
      exact (Set.ncard_le_ncard h3).trans ((Set.ncard_image_le).trans (hAd a))
    · refine Good.anti (c := c) (fun P f hf ↦ ?_) hc₀
      have h1 : ∃ W' ⊆ W, N ≤ 2 * D * #W' ∧ ((∀ x ∈ W', x ∈ P) ∨ ∀ x ∈ W', x ∉ P) := by
        have h2 : #{x ∈ W | x ∈ P} + #{x ∈ W | x ∉ P} = #W := card_filter_add_card_filter_not _
        rcases le_total #{x ∈ W | x ∈ P} #{x ∈ W | x ∉ P} with h3 | h3
        · refine ⟨{x ∈ W | x ∉ P}, filter_subset _ _, ?_, Or.inr fun x hx ↦ (mem_filter.1 hx).2⟩
          nlinarith
        · refine ⟨{x ∈ W | x ∈ P}, filter_subset _ _, ?_, Or.inl fun x hx ↦ (mem_filter.1 hx).2⟩
          nlinarith
      obtain ⟨W', hW'W, hW'N, hW'P⟩ := h1
      obtain ⟨e, he, hclean⟩ := exists_clean (D := D) (W := W') (f := f) hLs hLh hLk
        (by rw [Fintype.card_fin]; exact Nat.mul_le_mul_left _ hLd)
        (by rwa [Fintype.card_fin])
        fun n ↦ (card_le_card (filter_subset_filter _ hW'W)).trans (hf n)
      have hψe := hψ e (hLh e he)
      have hsub : clean W' f e ⊆ W' := fun x hx ↦ (mem_inter.1 (mem_clean.1 hx).1).2
      refine ⟨clean W' f e, hsub.trans hW'W, hW'P.imp (fun h x hx ↦ h x (hsub hx))
        fun h x hx ↦ h x (hsub hx), fun x hx y hy hxy ↦ ?_, ?_⟩
      · exact (mem_clean.1 (mem_coe.1 hy)).2 x (mem_clean.1 (mem_coe.1 hx)).1 hxy
      · let T : Finset (Fin h) := {a | ψ e a ∈ clean W' f e}
        have h2 : T.image (ψ e) = clean W' f e := by
          ext x
          refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
          · obtain ⟨a, ha, rfl⟩ := mem_image.1 hx
            exact (mem_filter.1 ha).2
          · have h3 : x ∈ univ.image (ψ e) := by
              rw [hψe.2]
              exact (mem_inter.1 (mem_clean.1 hx).1).1
            obtain ⟨a, -, rfl⟩ := mem_image.1 h3
            exact mem_image_of_mem _ (mem_filter.2 ⟨mem_univ a, hx⟩)
        have h3 : Good A c r T := hA T (by
          rwa [← card_image_of_injective T hψe.1, h2])
        rw [← h2]
        exact h3.image hψe.1 fun a b hab ↦ ⟨e, he, a, b, hab, rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.GoodGraphs
