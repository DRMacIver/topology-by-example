/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.List.GetD
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Countable approximations of a colouring of pairs

Let `K` and `Ω` be linear orders. A side condition is a countable set `A ⊆ K` with a colouring
`ρ` of the pairs from `A`, whose values lie below a bound `top` in `Ω`. For `x < y < z` in `A` the
value `ρ x z` is at most one of `ρ x y`, `ρ y z`, and the value `ρ x y` is at most one of `ρ x z`,
`ρ y z`. These are the inequalities of Todorčević's canonical colouring of pairs from `ω₂`.

An extension keeps the old values. It gives large values to the pairs with a new smaller and an old
larger element, and the set of old elements below a new element with a small value is controlled by
finitely many old elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

variable {K Ω : Type*} [LinearOrder K] [LinearOrder Ω]

/-- The two inequalities of a colouring of pairs from `A` with values below `top`. -/
structure Law (A : Set K) (top : Ω) (ρ : K → K → Ω) : Prop where
  /-- The values lie below the bound. -/
  lt_top : ∀ x ∈ A, ∀ y ∈ A, x < y → ρ x y < top
  /-- The value of the outer pair. -/
  outer : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x < y → y < z → ρ x z ≤ ρ x y ∨ ρ x z ≤ ρ y z
  /-- The value of the lower pair. -/
  lower : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x < y → y < z → ρ x y ≤ ρ x z ∨ ρ x y ≤ ρ y z

/-- A colouring of the pairs from a countable set. -/
structure Side (K Ω : Type*) [LinearOrder K] [LinearOrder Ω] [OrderBot Ω] where
  /-- The countable set. -/
  A : Set K
  /-- The bound for the values. -/
  top : Ω
  /-- The colouring. -/
  ρ : K → K → Ω
  /-- The set is countable. -/
  countable : A.Countable
  /-- The inequalities. -/
  law : Law A top ρ
  /-- The colouring has a fixed value outside of its domain. -/
  junk : ∀ x y, ¬(x ∈ A ∧ y ∈ A ∧ x < y) → ρ x y = ⊥

variable [OrderBot Ω]

open Classical in
/-- The side condition of a colouring that satisfies the inequalities. -/
noncomputable def Side.of (A : Set K) (top : Ω) (ρ : K → K → Ω) (hA : A.Countable)
    (h : Law A top ρ) : Side K Ω where
  A := A
  top := top
  ρ x y := if x ∈ A ∧ y ∈ A ∧ x < y then ρ x y else ⊥
  countable := hA
  law := by
    refine ⟨fun x hx y hy hxy ↦ ?_, fun x hx y hy z hz hxy hyz ↦ ?_,
      fun x hx y hy z hz hxy hyz ↦ ?_⟩
    · simpa [hx, hy, hxy] using h.lt_top x hx y hy hxy
    · simpa [hx, hy, hz, hxy, hyz, hxy.trans hyz] using h.outer x hx y hy z hz hxy hyz
    · simpa [hx, hy, hz, hxy, hyz, hxy.trans hyz] using h.lower x hx y hy z hz hxy hyz
  junk _ _ h := ite_eq_right_iff.mpr fun h' ↦ (h h').elim

theorem Side.of_ρ {A : Set K} {top : Ω} {ρ : K → K → Ω} (hA : A.Countable)
    (h : Law A top ρ) {x y : K} (hx : x ∈ A) (hy : y ∈ A) (hxy : x < y) :
    (Side.of A top ρ hA h).ρ x y = ρ x y := by
  simp [Side.of, hx, hy, hxy]

/-- The side condition `t` extends the side condition `s`. -/
structure Side.Ext (s t : Side K Ω) : Prop where
  /-- The set grows. -/
  sub : s.A ⊆ t.A
  /-- The bound grows. -/
  top : s.top ≤ t.top
  /-- The old values are kept. -/
  agree : ∀ x ∈ s.A, ∀ y ∈ s.A, x < y → t.ρ x y = s.ρ x y
  /-- A new element below an old one gives a large value. -/
  new : ∀ x ∈ t.A, x ∉ s.A → ∀ y ∈ s.A, x < y → s.top ≤ t.ρ x y
  /-- The small values below a new element are controlled by finitely many old elements. -/
  trace : ∀ g ∈ t.A, g ∉ s.A → ∃ F : Set K, F.Finite ∧ F ⊆ s.A ∧ ∀ z ∈ s.A, z < g →
    z ∈ F ∨ s.top ≤ t.ρ z g ∨ ∃ b ∈ F, z < b ∧ t.ρ z b ≤ t.ρ z g

variable {s t u : Side K Ω}

theorem Side.Ext.refl (s : Side K Ω) : s.Ext s :=
  ⟨subset_rfl, le_rfl, fun _ _ _ _ _ ↦ rfl, fun _ h h' ↦ (h' h).elim, fun _ h h' ↦ (h' h).elim⟩

theorem Side.Ext.trans (h : s.Ext t) (h' : t.Ext u) : s.Ext u := by
  refine ⟨h.sub.trans h'.sub, h.top.trans h'.top, fun x hx y hy hxy ↦ ?_,
    fun x hx hxs y hy hxy ↦ ?_, fun g hg hgs ↦ ?_⟩
  · rw [h'.agree x (h.sub hx) y (h.sub hy) hxy, h.agree x hx y hy hxy]
  · by_cases hxt : x ∈ t.A
    · rw [h'.agree x hxt y (h.sub hy) hxy]
      exact h.new x hxt hxs y hy hxy
    · exact h.top.trans (h'.new x hx hxt y (h.sub hy) hxy)
  · by_cases hgt : g ∈ t.A
    · obtain ⟨F, hF, hFs, hz⟩ := h.trace g hgt hgs
      refine ⟨F, hF, hFs, fun z hz₁ hzg ↦ ?_⟩
      rw [h'.agree z (h.sub hz₁) g hgt hzg]
      refine (hz z hz₁ hzg).imp_right (Or.imp_right ?_)
      rintro ⟨b, hb, hzb, hle⟩
      exact ⟨b, hb, hzb, by rwa [h'.agree z (h.sub hz₁) b (h.sub (hFs hb)) hzb]⟩
    · obtain ⟨F, hF, hFt, hz⟩ := h'.trace g hg hgt
      choose! E hE hEs hEz using h.trace
      refine ⟨(F ∩ s.A) ∪ ⋃ b ∈ F ∩ {b | b ∉ s.A}, E b,
        (hF.subset Set.inter_subset_left).union ((hF.subset Set.inter_subset_left).biUnion
          fun b hb ↦ hE b (hFt hb.1) hb.2), ?_, fun z hz₁ hzg ↦ ?_⟩
      · rintro z (hz | hz)
        · exact hz.2
        · obtain ⟨b, hb, hzb⟩ := Set.mem_iUnion₂.mp hz
          exact hEs b (hFt hb.1) hb.2 hzb
      · rcases hz z (h.sub hz₁) hzg with h₁ | h₁ | ⟨b, hb, hzb, hle⟩
        · exact .inl (.inl ⟨h₁, hz₁⟩)
        · exact .inr (.inl (h.top.trans h₁))
        · by_cases hbs : b ∈ s.A
          · exact .inr (.inr ⟨b, .inl ⟨hb, hbs⟩, hzb, hle⟩)
          · have hE' : E b ⊆ (F ∩ s.A) ∪ ⋃ b ∈ F ∩ {b | b ∉ s.A}, E b := fun x hx ↦
              .inr (Set.mem_iUnion₂.mpr ⟨b, ⟨hb, hbs⟩, hx⟩)
            rcases hEz b (hFt hb) hbs z hz₁ hzb with h₂ | h₂ | ⟨c, hc, hzc, h₂⟩
            · exact .inl (hE' h₂)
            · rw [h'.agree z (h.sub hz₁) b (hFt hb) hzb] at hle
              exact .inr (.inl (h₂.trans hle))
            · refine .inr (.inr ⟨c, hE' hc, hzc, le_trans ?_ hle⟩)
              rw [h'.agree z (h.sub hz₁) b (hFt hb) hzb,
                h'.agree z (h.sub hz₁) c (h.sub (hEs b (hFt hb) hbs hc)) hzc]
              exact h₂

theorem Side.Ext.lt_top (h : s.Ext t) {x y : K} (hx : x ∈ s.A) (hy : y ∈ s.A) (hxy : x < y) :
    t.ρ x y < s.top := by
  rw [h.agree x hx y hy hxy]
  exact s.law.lt_top x hx y hy hxy

/-- An old element below an old element has a small value only at old elements. -/
theorem Side.Ext.mem_of_le (h : s.Ext t) {x y z : K} (hz : z ∈ t.A) (hx : x ∈ s.A) (hy : y ∈ s.A)
    (hzx : z < x) (hxy : x < y) (hle : t.ρ z y ≤ t.ρ x y) : z ∈ s.A :=
  by_contra fun hzs ↦ ((h.lt_top hx hy hxy).trans_le
    ((h.new z hz hzs y hy (hzx.trans hxy)).trans hle)).false

/-- An increasing sequence of side conditions has an upper bound, whose set is the union. -/
theorem Side.exists_limit (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c ≤ ν)
    (s : ℕ → Side K Ω) (hs : ∀ n, (s n).Ext (s (n + 1))) :
    ∃ t : Side K Ω, (∀ n, (s n).Ext t) ∧ t.A = ⋃ n, (s n).A := by
  have hmono : ∀ m n, m ≤ n → (s m).Ext (s n) := fun m n h ↦ by
    induction h with
    | refl => exact .refl _
    | step _ ih => exact ih.trans (hs _)
  obtain ⟨ν, hν⟩ := hΩ _ (Set.countable_range fun n ↦ (s n).top)
  have hν (n : ℕ) : (s n).top ≤ ν := hν _ ⟨n, rfl⟩
  let A := ⋃ n, (s n).A
  classical
  let N (x : K) : ℕ := if h : ∃ n, x ∈ (s n).A then Nat.find h else 0
  have hN {x : K} (hx : x ∈ A) : x ∈ (s (N x)).A := by
    have h := Set.mem_iUnion.mp hx
    simp only [N, h, dite_true]
    exact Nat.find_spec h
  let ρ (x y : K) : Ω := (s (max (N x) (N y))).ρ x y
  have key {x y : K} (hxy : x < y) {n : ℕ} (hx : x ∈ (s n).A) (hy : y ∈ (s n).A) :
      ρ x y = (s n).ρ x y := by
    have hx' := hN (Set.mem_iUnion.mpr ⟨n, hx⟩)
    have hy' := hN (Set.mem_iUnion.mpr ⟨n, hy⟩)
    have hx₁ := (hmono _ _ (le_max_left (N x) (N y))).sub hx'
    have hy₁ := (hmono _ _ (le_max_right (N x) (N y))).sub hy'
    rcases le_total n (max (N x) (N y)) with h | h
    · exact (hmono _ _ h).agree x hx y hy hxy
    · exact ((hmono _ _ h).agree x hx₁ y hy₁ hxy).symm
  have hlaw : Law A ν ρ := by
    have hex {x y z : K} (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A) :
        ∃ n, x ∈ (s n).A ∧ y ∈ (s n).A ∧ z ∈ (s n).A :=
      ⟨max (N x) (max (N y) (N z)), (hmono _ _ (le_max_left _ _)).sub (hN hx),
        (hmono _ _ (by simp)).sub (hN hy), (hmono _ _ (by simp)).sub (hN hz)⟩
    refine ⟨fun x hx y hy hxy ↦ ?_, fun x hx y hy z hz hxy hyz ↦ ?_,
      fun x hx y hy z hz hxy hyz ↦ ?_⟩
    · obtain ⟨n, h₁, h₂, -⟩ := hex hx hy hy
      rw [key hxy h₁ h₂]
      exact ((s n).law.lt_top x h₁ y h₂ hxy).trans_le (hν n)
    · obtain ⟨n, h₁, h₂, h₃⟩ := hex hx hy hz
      rw [key hxy h₁ h₂, key hyz h₂ h₃, key (hxy.trans hyz) h₁ h₃]
      exact (s n).law.outer x h₁ y h₂ z h₃ hxy hyz
    · obtain ⟨n, h₁, h₂, h₃⟩ := hex hx hy hz
      rw [key hxy h₁ h₂, key hyz h₂ h₃, key (hxy.trans hyz) h₁ h₃]
      exact (s n).law.lower x h₁ y h₂ z h₃ hxy hyz
  have hA : A.Countable := Set.countable_iUnion fun n ↦ (s n).countable
  have hsub (n : ℕ) : (s n).A ⊆ A := Set.subset_iUnion (fun n ↦ (s n).A) n
  refine ⟨.of A ν ρ hA hlaw, fun n ↦ ?_, rfl⟩
  have hval {x y : K} (hxy : x < y) {m : ℕ} (hx : x ∈ (s m).A) (hy : y ∈ (s m).A) :
      (Side.of A ν ρ hA hlaw).ρ x y = (s m).ρ x y := by
    rw [Side.of_ρ hA hlaw (hsub m hx) (hsub m hy) hxy, key hxy hx hy]
  refine ⟨hsub n, hν n, fun x hx y hy hxy ↦ hval hxy hx hy, fun x hx hxs y hy hxy ↦ ?_,
    fun g hg hgs ↦ ?_⟩
  · have hm := le_max_left n (N x)
    have hx' := (hmono _ _ (le_max_right n (N x))).sub (hN hx)
    rw [hval hxy hx' ((hmono _ _ hm).sub hy)]
    exact (hmono _ _ hm).new x hx' hxs y hy hxy
  · have hm := hmono _ _ (le_max_left n (N g))
    have hg' := (hmono _ _ (le_max_right n (N g))).sub (hN hg)
    obtain ⟨F, hF, hFs, h⟩ := hm.trace g hg' hgs
    refine ⟨F, hF, hFs, fun z hz hzg ↦ ?_⟩
    rw [hval hzg (hm.sub hz) hg']
    refine (h z hz hzg).imp_right (Or.imp_right ?_)
    rintro ⟨b, hb, hzb, hle⟩
    exact ⟨b, hb, hzb, by rwa [hval hzb (hm.sub hz) (hm.sub (hFs hb))]⟩

/-- Countably many elements can be added to a side condition. -/
theorem Side.exists_add (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (s : Side K Ω) {C : Set K} (hC : C.Countable) :
    ∃ t : Side K Ω, s.Ext t ∧ t.A = s.A ∪ C := by
  classical
  obtain ⟨μ, hμ⟩ := hΩ s.top
  let ρ (x y : K) : Ω := if x ∈ s.A ∧ y ∈ s.A then s.ρ x y else s.top
  have h₁ {x y : K} (hx : x ∈ s.A) (hy : y ∈ s.A) : ρ x y = s.ρ x y := by simp [ρ, hx, hy]
  have h₂ {x y : K} (h : x ∉ s.A ∨ y ∉ s.A) : ρ x y = s.top := by
    simp only [ρ]
    exact ite_eq_right_iff.mpr fun h' ↦ (h.elim (· h'.1) (· h'.2)).elim
  have hle {x y : K} (h : x < y) : ρ x y ≤ s.top := by
    by_cases hx : x ∈ s.A
    · by_cases hy : y ∈ s.A
      · rw [h₁ hx hy]
        exact (s.law.lt_top x hx y hy h).le
      · exact (h₂ (.inr hy)).le
    · exact (h₂ (.inl hx)).le
  have hlaw : Law (s.A ∪ C) μ ρ := by
    refine ⟨fun x _ y _ hxy ↦ (hle hxy).trans_lt hμ, fun x _ y _ z _ hxy hyz ↦ ?_,
      fun x _ y _ z _ hxy hyz ↦ ?_⟩
    · by_cases hx : x ∈ s.A
      · by_cases hz : z ∈ s.A
        · by_cases hy : y ∈ s.A
          · rw [h₁ hx hy, h₁ hy hz, h₁ hx hz]
            exact s.law.outer x hx y hy z hz hxy hyz
          · exact .inl ((hle (hxy.trans hyz)).trans (h₂ (.inr hy)).ge)
        · exact .inr ((hle (hxy.trans hyz)).trans (h₂ (.inr hz)).ge)
      · exact .inl ((hle (hxy.trans hyz)).trans (h₂ (.inl hx)).ge)
    · by_cases hx : x ∈ s.A
      · by_cases hz : z ∈ s.A
        · by_cases hy : y ∈ s.A
          · rw [h₁ hx hy, h₁ hy hz, h₁ hx hz]
            exact s.law.lower x hx y hy z hz hxy hyz
          · exact .inr ((hle hxy).trans (h₂ (.inl hy)).ge)
        · exact .inr ((hle hxy).trans (h₂ (.inr hz)).ge)
      · exact .inl ((hle hxy).trans (h₂ (.inl hx)).ge)
  have hA : (s.A ∪ C).Countable := s.countable.union hC
  refine ⟨.of (s.A ∪ C) μ ρ hA hlaw, ⟨Set.subset_union_left, hμ.le, fun x hx y hy hxy ↦ ?_,
    fun x hx hxs y hy hxy ↦ ?_, fun g hg hgs ↦ ⟨∅, Set.finite_empty, Set.empty_subset _,
      fun z hz hzg ↦ .inr (.inl ?_)⟩⟩, rfl⟩
  · rw [Side.of_ρ hA hlaw (.inl hx) (.inl hy) hxy, h₁ hx hy]
  · rw [Side.of_ρ hA hlaw hx (.inl hy) hxy, h₂ (.inl hxs)]
  · rw [Side.of_ρ hA hlaw (.inl hz) hg hzg, h₂ (.inr hgs)]

end TopologyByExample.OpenProblems.Resolved.GenericSpace
