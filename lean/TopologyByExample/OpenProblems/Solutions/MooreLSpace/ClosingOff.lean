/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface

/-!
# Closing off, reflection, and oscillation along concatenated lists

This file replaces the countable elementary submodels of Moore's proof of the oscillation
theorem by an abstract closing-off argument. A countable ordinal `δ` is closed under a
countable-valued operation `F : Ω → Set Ω` if `F ν` lies below `δ` for every `ν < δ`. Such `δ`
are unbounded, and can be taken to be limits of closed limits. Given parameters with countably
many values of each rank, a closed `δ` above the rank of a parameter reflects unboundedness of
a set and the existence of a witness.

## Main results

* `exists_closedUnder`: unboundedly many limits closed under `F` that are limits of closed limits.
* `reflect_unbounded`, `reflect_witness`: reflection of unboundedness and of witnesses.
* `countable_range_restr`: for a coherent sequence `e`, only countably many restrictions
  `e β ↾ γ` occur.
* `oscList_append`, `sort_union_of_lt`: oscillation along a concatenation, and sorting a union of
  two separated finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- `δ` is closed under the countable-valued operation `F`. -/
def ClosedUnder (F : Ω → Set Ω) (δ : Ω) : Prop := ∀ ν < δ, ∀ x ∈ F ν, x < δ

/-- Closure under a union of operations. -/
theorem closedUnder_union {F G : Ω → Set Ω} {δ : Ω} :
    ClosedUnder (F ⊔ G) δ ↔ ClosedUnder F δ ∧ ClosedUnder G δ :=
  ⟨fun h ↦ ⟨fun ν hν x hx ↦ h ν hν x (Or.inl hx), fun ν hν x hx ↦ h ν hν x (Or.inr hx)⟩,
    fun h ν hν x hx ↦ hx.elim (h.1 ν hν x) (h.2 ν hν x)⟩

/-- The supremum of the iterates of an inflationary map: a limit `δ > γ` such that every
`β < δ` lies below some `x` with `g x < δ`. -/
private theorem exists_iterate_sup (g : Ω → Ω) (hg : ∀ x, x < g x) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ∀ β < δ, ∃ x, β ≤ x ∧ g x < δ := by
  set s : ℕ → Ω := fun n ↦ g^[n] γ
  have hs : ∀ n, s (n + 1) = g (s n) := fun n ↦ Function.iterate_succ_apply' g n γ
  have hbdd : BddAbove (range s) := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlt : ∀ n, s n < ⨆ m, s m := fun n ↦
    (hs n ▸ hg (s n)).trans_le (le_ciSup hbdd (n + 1))
  have key : ∀ β < ⨆ m, s m, ∃ x, β ≤ x ∧ g x < ⨆ m, s m := fun β hβ ↦ by
    obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hβ
    exact ⟨s n, hn.le, hs n ▸ hlt (n + 1)⟩
  refine ⟨⨆ m, s m, hlt 0, ?_, key⟩
  refine ⟨fun hmin ↦ (hlt 0).not_ge (hmin.eq_bot ▸ bot_le), isSuccPrelimit_of_succ_lt ?_⟩
  intro β hβ
  obtain ⟨x, hβx, hx⟩ := key β hβ
  exact (succ_le_of_lt (hβx.trans_lt (hg x))).trans_lt hx

/-- Closing off: unboundedly many limits `δ` closed under `F` that are themselves limits of
closed limits. -/
theorem exists_closedUnder (F : Ω → Set Ω) (hF : ∀ ν, (F ν).Countable) (γ : Ω) :
    ∃ δ, γ < δ ∧ IsSuccLimit δ ∧ ClosedUnder F δ ∧
      ∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ' := by
  -- a strict upper bound of `x` and of every `F ν` with `ν ≤ x`
  have hG : ∀ x, ∃ y, x < y ∧ ∀ ν ≤ x, ∀ z ∈ F ν, z < y := fun x ↦ by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iic x).biUnion fun ν _ ↦ hF ν)
    obtain ⟨y, hy⟩ := exists_gt (max x b)
    exact ⟨y, (le_max_left _ _).trans_lt hy, fun ν hν z hz ↦
      (hb (mem_biUnion (x := ν) (mem_Iic.2 hν) hz)).trans_lt ((le_max_right _ _).trans_lt hy)⟩
  choose G hGx hGF using hG
  -- closed limits are unbounded
  have hC : ∀ x, ∃ y, x < y ∧ IsSuccLimit y ∧ ClosedUnder F y := fun x ↦ by
    obtain ⟨δ, hxδ, hδ, hcl⟩ := exists_iterate_sup G hGx x
    refine ⟨δ, hxδ, hδ, fun ν hν z hz ↦ ?_⟩
    obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hGF y ν hνy z hz).trans hy
  choose H hxH hHlim hHcl using hC
  obtain ⟨δ, hγδ, hδ, hcl⟩ := exists_iterate_sup H hxH γ
  refine ⟨δ, hγδ, hδ, fun ν hν z hz ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨y, hνy, hy⟩ := hcl ν hν
    exact (hHcl y ν (hνy.trans_lt (hxH y)) z hz).trans hy
  · obtain ⟨y, hβy, hy⟩ := hcl β hβ
    exact ⟨H y, hβy.trans_lt (hxH y), hy, hHlim y, hHcl y⟩

/-- Reflection of unboundedness: a closed `δ` above the rank of `p` that lies in `D p` forces
`D p` to be unbounded. -/
theorem reflect_unbounded {P : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (D : P → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → δ ∈ D p → ¬BddAbove (D p) := by
  classical
  let ub : P → Ω := fun p ↦ if h : BddAbove (D p) then h.some else ⊥
  refine ⟨fun ν ↦ ub '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image ub, ?_⟩
  intro δ hδ p hp hδp hbdd
  have hub : ub p < δ := hδ (rk p) hp (ub p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  have : δ ≤ ub p := by
    simp only [ub, hbdd, ↓reduceDIte]
    exact hbdd.some_mem hδp
  exact hub.not_ge this

/-- Reflection of witnesses: a closed `δ` above the rank of `p` sees a witness of rank `< δ`
whenever a witness exists. -/
theorem reflect_witness {P W : Type*} (rk : P → Ω) (hP : ∀ ν, {p | rk p ≤ ν}.Countable)
    (wr : W → Ω) (S : P → Set W) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, rk p < δ → (S p).Nonempty → ∃ w ∈ S p, wr w < δ := by
  classical
  let wp : P → Ω := fun p ↦ if h : (S p).Nonempty then wr h.some else ⊥
  refine ⟨fun ν ↦ wp '' {p | rk p ≤ ν}, fun ν ↦ (hP ν).image wp, ?_⟩
  intro δ hδ p hp hne
  have hw : wp p < δ := hδ (rk p) hp (wp p) ⟨p, show rk p ≤ rk p from le_rfl, rfl⟩
  simp only [wp, hne, ↓reduceDIte] at hw
  exact ⟨hne.some, hne.some_mem, hw⟩

/-- Restriction of `e β` to `Iio γ` (zero elsewhere): the parameters `e β ↾ γ`. -/
noncomputable def restr (e : Ω → Ω → ℕ) (γ β : Ω) : Ω → ℕ := fun α ↦ if α < γ then e β α else 0

/-- Only countably many restrictions `e β ↾ γ` occur. -/
theorem countable_range_restr {e : Ω → Ω → ℕ} (he : CoherentFTO e) (γ : Ω) :
    (range (restr e γ)).Countable := by
  set g := restr e γ γ
  -- the functions differing from `g` only on a given finite set `t` form a countable set
  have hT : ∀ t : Set Ω, t.Finite → {f : Ω → ℕ | ∀ α, f α ≠ g α → α ∈ t}.Countable := by
    intro t ht
    have := ht.to_subtype
    refine (mapsTo_univ (fun f (x : t) ↦ f x) _).countable_of_injOn ?_ countable_univ
    intro f hf f' hf' hff'
    funext α
    by_cases hα : α ∈ t
    · exact congrFun hff' ⟨α, hα⟩
    · rw [not_imp_comm.1 (hf α) hα, not_imp_comm.1 (hf' α) hα]
  refine (((OmegaOne.countable_Iio γ).image (restr e γ)).union
    ((countable_ofPred_finite_subset (OmegaOne.countable_Iio γ)).biUnion
      fun t ht ↦ hT t ht.1)).mono ?_
  rintro _ ⟨β, rfl⟩
  rcases lt_or_ge β γ with hβ | hβ
  · exact Or.inl ⟨β, hβ, rfl⟩
  refine Or.inr (mem_biUnion (x := {α | α < γ ∧ e β α ≠ e γ α}) ⟨?_, fun α hα ↦ hα.1⟩ ?_)
  · rcases hβ.eq_or_lt with rfl | hβ
    · simp
    · exact he.finite_ne β γ hβ
  · intro α hα
    simp only [g, restr] at hα
    split_ifs at hα with h
    · exact ⟨h, hα⟩
    · exact absurd rfl hα

/-- `oscList` across a concatenation: the counts of the two pieces plus the junction term. -/
theorem oscList_append (s t : Ω → ℕ) (l₁ l₂ : List Ω) (y : Ω) :
    oscList s t (l₁ ++ y :: l₂) = oscList s t l₁ + oscList s t (y :: l₂) +
      (match l₁.getLast? with
        | some x => if s x ≤ t x ∧ t y < s y then 1 else 0
        | none => 0) := by
  induction l₁ with
  | nil => simp [oscList]
  | cons x r ih =>
    cases r with
    | nil => simp [oscList, add_comm]
    | cons x' r =>
      rw [List.cons_append, List.cons_append, oscList, ← List.cons_append, ih,
        List.getLast?_cons_cons, oscList]
      ring

/-- Sorting a union of two separated finite sets. -/
theorem sort_union_of_lt (A B : Finset Ω) (h : ∀ x ∈ A, ∀ y ∈ B, x < y) :
    (A ∪ B).sort (· ≤ ·) = A.sort (· ≤ ·) ++ B.sort (· ≤ ·) := by
  refine List.Perm.eq_of_pairwise' (Finset.pairwise_sort _ _) ?_ ?_
  · refine List.pairwise_append.2 ⟨Finset.pairwise_sort _ _, Finset.pairwise_sort _ _, ?_⟩
    intro x hx y hy
    exact (h x (by simpa using hx) y (by simpa using hy)).le
  · rw [List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _)]
    · simp
    · refine List.nodup_append.2 ⟨Finset.sort_nodup _ _, Finset.sort_nodup _ _, ?_⟩
      intro x hx y hy hxy
      subst hxy
      exact (h x (by simpa using hx) x (by simpa using hy)).false

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
