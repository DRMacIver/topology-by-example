/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL
public import TopologyByExample.Theorems.ParameterizedHL.Diagonal
import Mathlib.Order.Filter.Prod
import Mathlib.Data.Nat.Nth

/-!
# Parametrised Halpern–Läuchli with prescribed largeness of the levels

For each free ultrafilter a decreasing sequence of its members suffices to
specify which level sets work. Any infinite diagonal gives a fusion. This
works for every ideal admitting a positive diagonal of each decreasing
sequence of positive sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.ParameterizedHL

open Set Filter

variable {d : ℕ} {D : Type}

variable {U : Ultrafilter ℕ}

/-- We can require the common level of a grid refinement to lie in any
specified member of a fixed free ultrafilter. -/
theorem large_limit [Finite D] [Nonempty D] (hu : (U : Filter ℕ) ≤ cofinite) :
    ∃ L : Limit d D, ∀ V ∈ U, ∀ (a : Index) (s : Finset ((Index → Decision d D) × Box d)),
      ∃ i ≥ a, i.1 ∈ V ∧ ∃ φ : Refinement d, ∀ p ∈ s, ∀ e, (L.lim p.1).holds p.2 e →
        (p.1 i).holds (φ.run p.2) e := by
  let Y := (α : Rank) → Iio (if α = 0 then 1 else α)
  have : Nonempty Y := ⟨(bound 0 0).2⟩
  let F : Filter Index := (U : Filter ℕ) ×ˢ (atTop : Filter Y)
  let E := Ultrafilter.of F
  have hE : (E : Filter Index) ≤ F := Ultrafilter.of_le F
  have he (V : Set ℕ) (hv : V ∈ U) (a : Index) :
      ∀ᶠ i : Index in E, a ≤ i ∧ i.1 ∈ V := by
    have h₁ : Ici a.1 ∈ U := hu (by rw [mem_cofinite, compl_Ici]; exact finite_Iio _)
    apply hE
    exact mem_of_superset (prod_mem_prod (inter_mem h₁ hv) (mem_atTop a.2))
      fun _ hi ↦ ⟨⟨hi.1.1, hi.2⟩, hi.1.2⟩
  obtain ⟨L, hL⟩ := ultrafilter_jointLimit d D E
  let l : Limit d D := ⟨L, fun a s ↦ by
    obtain ⟨i, ⟨hi, _⟩, h⟩ := ((he univ univ_mem a).and (hL s)).exists
    exact ⟨i, hi, h⟩⟩
  refine ⟨l, fun V hv a s ↦ ?_⟩
  obtain ⟨i, ⟨hi, hv'⟩, h⟩ := ((he V hv a).and (hL s)).exists
  exact ⟨i, hi, hv', h⟩

/-- For a system with ultrafilter-many legal moves from each state, finitely
many reachable states at each bound suffice to prescribe a diagonal. -/
theorem prepare {Y : Type*} (p : Y) (T : ℕ → ℕ → Y → Y → Prop)
    (ht : ∀ n q, ∀ᶠ b in U, ∃ q', T n b q q') :
    ∃ R : ℕ → Set ℕ, Antitone R ∧ (∀ i, R i ∈ U) ∧
      ∀ a : ℕ → ℕ, StrictMono a → Diagonal R (range a) →
        ∃ q : ℕ → Y, q 0 = p ∧ ∀ n, T n (a n) (q n) (q (n + 1)) := by
  classical
  have : Nonempty Y := ⟨p⟩
  choose! next hnext using fun (n : ℕ) (q : Y) (b : ℕ) (h : ∃ q', T n b q q') ↦ h
  let move (b : ℕ) (t : ℕ × Y) := (t.1 + 1, next t.1 t.2 b)
  let states : ℕ → Finset (ℕ × Y) :=
    Nat.rec {(0, p)} fun b s ↦ s ∪ s.image (move b)
  have hm : Monotone states :=
    monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  let good (t : ℕ × Y) := {b | ∃ r, T t.1 b t.2 r}
  let R (i : ℕ) := ⋂ t ∈ states i, good t
  refine ⟨R, ?_, fun i ↦ (biInter_finset_mem (states i)).mpr fun t _ ↦ ht t.1 t.2,
    fun a ha h ↦ ?_⟩
  · exact fun _ _ hij _ hx ↦ mem_iInter₂.mpr fun t ht' ↦ mem_iInter₂.mp hx t (hm hij ht')
  let q : ℕ → Y := Nat.rec p fun n s ↦ next n s (a n)
  have reach (n : ℕ) : (n + 1, q (n + 1)) ∈ states (a n + 1) := by
    induction n with
    | zero =>
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem (move (a 0))
        (hm (Nat.zero_le (a 0)) (Finset.mem_singleton_self (0, p))))
    | succ n ih =>
      exact Finset.mem_union_right _ (Finset.mem_image_of_mem (move (a (n + 1)))
        (hm (ha (Nat.lt_succ_self n)) ih))
  refine ⟨q, rfl, fun n ↦ hnext n (q n) (a n) ?_⟩
  cases n with
  | zero => exact mem_iInter₂.mp (h.1 (mem_range_self 0)) (0, p) (Finset.mem_singleton_self _)
  | succ n =>
    exact mem_iInter₂.mp (h.2 _ (mem_range_self n) _ (mem_range_self (n + 1))
      (ha (Nat.lt_succ_self n))) _ (reach n)

/-- The same colour works for every infinite diagonal. The resulting perfect
sets may depend on that diagonal. -/
theorem diagonal_levels [Finite D] [Nonempty D] (G : Levels d D)
    (hu : (U : Filter ℕ) ≤ cofinite) :
    ∃ (R : ℕ → Set ℕ) (e : D), Antitone R ∧ (∀ i, R i ∈ U) ∧
      ∀ A : Set ℕ, A.Infinite → Diagonal R A →
      ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
        ∀ B ⊆ A, B.Infinite →
        {k ∈ B | ∀ x : Fin d → Path, (∀ j, x j ∈ P j) →
          ∃ u, (∀ j, x j ∈ cone (u j)) ∧ (G k (cut B k)).holds u e}.Infinite := by
  classical
  obtain ⟨L, hL⟩ := large_limit (d := d) (D := D) hu
  obtain ⟨η, σ, hlt, heq⟩ := repeat_row L G
  obtain ⟨u, _, e, he⟩ := (row L G σ ∅).dense default
  let p₀ : Stage L G e := ⟨fun j ↦ {u j}, {(σ, ∅)}, 0, by
    intro a ha v hv
    obtain rfl := Finset.mem_singleton.mp ha
    have h : v = u := funext fun j ↦ Finset.mem_singleton.mp (mem_boxes.mp hv j)
    exact h.symm ▸ he⟩
  have legal (n : ℕ) (p : Stage L G e) : ∀ᶠ b in U, ∃ q, Advances η n b p q := by
    apply Ultrafilter.frequently_iff_eventually.mp
    apply Filter.frequently_iff.mpr
    intro V hV
    let Z := boxes (split n p.front)
    have hsplit (a) (ha : a ∈ p.tasks) (v) (hv : v ∈ Z) :
        (row L G a.1 a.2).holds v e := by
      obtain ⟨w, hw, hvw⟩ := boxes_split hv
      exact (row L G a.1 a.2).mono (p.valid a ha w hw) hvw
    let f := fun a : Request × Box d ↦ (inputs L G a.1.1 a.1.2, a.2)
    obtain ⟨i, hi, hiv, φ, hφ⟩ := hL V hV (bound p.floor η) ((p.tasks ×ˢ Z).image f)
    let F := refineFront (split n p.front) φ
    let P (a : Request) := ∀ w ∈ boxes F, (row L G a.1 a.2).holds w e
    have kept (a) (ha : a ∈ p.tasks) : P a := by
      intro v hv
      obtain ⟨w, hw, rfl⟩ := boxes_refineFront hv
      exact (row L G a.1 a.2).mono (hsplit a ha w hw) (φ.run_le w)
    have fresh (a) (ha : a ∈ p.tasks) (v) (hv : v ∈ boxes F) :
        (inputs L G a.1 a.2 i).holds v e := by
      obtain ⟨w, hw, rfl⟩ := boxes_refineFront hv
      have h := hsplit a ha w hw
      rw [row_eq] at h
      exact hφ (f (a, w)) (Finset.mem_image_of_mem _ (Finset.mem_product.mpr ⟨ha, hw⟩)) e h
    have down (a) (ha : a ∈ p.tasks) (hne : a.1 ≠ 0) : P (lower i a.1, insert i.1 a.2) := by
      intro v hv
      simpa only [inputs, hne, ↓reduceIte] using fresh a ha v hv
    have reset (t) (ht : P (η, t)) : P (σ, t) := by
      intro v hv
      change (row L G σ t).holds v e
      rw [← heq]
      exact ht v hv
    obtain ⟨S, hS, hP⟩ := exists_follows hlt hi p.tasks P kept down reset
    let q : Stage L G e := ⟨F, S, i.1 + 1, hP⟩
    refine ⟨i.1, hiv, q, hi.1, rfl, splits_refine n p.front φ, hS, ?_⟩
    intro t ht v hv
    simpa only [inputs, ↓reduceIte] using fresh (0, t) ht v hv
  obtain ⟨R, hm, hR, run⟩ := prepare p₀ (Advances η) legal
  refine ⟨R, e, hm, hR, fun A hi hA ↦ ?_⟩
  let a := Nat.nth (· ∈ A)
  have ha : StrictMono a := Nat.nth_strictMono hi
  have hr : range a = A := Nat.range_nth_of_infinite hi
  obtain ⟨p, hp, step⟩ := run a ha (hr.symm ▸ hA)
  let P (j : Fin d) := branches (fun n ↦ (p n).front j)
  refine ⟨P, ?_, fun B hB hinf ↦ ?_⟩
  · intro j
    apply branches_perfect _ (fun n ↦ (step n).splits j)
    rw [hp]
    exact Finset.singleton_nonempty _
  rw [← hr] at hB
  apply infinite_iff_exists_gt.mpr
  intro N
  have hz : (σ, ∅) ∈ (p 0).tasks := by rw [hp]; exact Finset.mem_singleton_self _
  obtain ⟨m, hN, hb, ht⟩ := rank_zero_hits ha hB hinf
    (S := fun n ↦ (p n).tasks) (η := η) ⟨σ, hlt, hz⟩ (fun n ↦ (step n).follows) N
  refine ⟨a m, ⟨hb, ?_⟩, hN⟩
  intro x hx
  obtain ⟨v, hv, hxv⟩ := exists_box_for_paths (p (m + 1)).front x
    (fun j ↦ mem_iInter.mp (hx j) (m + 1))
  exact ⟨v, hxv, (step m).hit _ ht v hv⟩

/-- The specific finite-colouring conclusion on an infinite level set. -/
def Homogeneous (g : Colouring d D) (A : Set ℕ) (e : D) : Prop :=
  ∃ P : Fin d → Set Path, (∀ j, (P j).Nonempty ∧ Perfect (P j)) ∧
    ∀ B ⊆ A, B.Infinite →
      {k ∈ B | ∀ u : Fin d → Fin k → Bool, (∀ j, u j ∈ initial k '' P j) →
        g k {i | i.val ∈ B} u = e}.Infinite

/-- A countable sequence of large sets describes sufficient conditions
on the levels, without making the colour depend on the diagonal. -/
theorem diagonal_colour [Finite D] [Nonempty D] (g : Colouring d D)
    (hu : (U : Filter ℕ) ≤ cofinite) :
    ∃ (R : ℕ → Set ℕ) (e : D), Antitone R ∧ (∀ i, R i ∈ U) ∧
      ∀ A : Set ℕ, A.Infinite → Diagonal R A → Homogeneous g A e := by
  obtain ⟨R, e, hm, hR, h⟩ := diagonal_levels (levelDecisions g) hu
  refine ⟨R, e, hm, hR, fun A hi hd ↦ ?_⟩
  obtain ⟨P, hp, hh⟩ := h A hi hd
  refine ⟨P, hp, fun B hB hinf ↦ (hh B hB hinf).mono ?_⟩
  rintro k ⟨hb, hk⟩
  refine ⟨hb, fun u hu' ↦ ?_⟩
  choose x hx he using hu'
  obtain ⟨v, hxv, hg⟩ := hk x hx
  have hcut : {i : Fin k | i.val ∈ cut B k} = {i : Fin k | i.val ∈ B} := by
    ext i
    simp only [mem_ofPred_eq, mem_cut, i.isLt, true_and]
  rw [← funext he, ← hcut]
  exact hg x hxv

/-- Every diagonal ideal permits positive level selection inside any positive set. -/
theorem DiagonalIdeal.positive_levels {I : Set (Set ℕ)} (h : DiagonalIdeal I)
    {S : Set ℕ} (hs : S ∉ I) [Finite D] [Nonempty D] (g : Colouring d D) :
    ∃ A ⊆ S, A ∉ I ∧ ∃ e, Homogeneous g A e := by
  obtain ⟨U, hu, hS, hp⟩ := h.support hs
  obtain ⟨R, e, hr, hR, hh⟩ := diagonal_colour g hu
  obtain ⟨A, ha, hd, ht⟩ := h.diagonal (fun n ↦ S ∩ R n)
    (fun _ _ hij ↦ inter_subset_inter_right _ (hr hij)) (fun n ↦ hp _ (inter_mem hS (hR n)))
  exact ⟨A, hd.trans inter_subset_left, ha, e, hh A (fun hf ↦ ha (h.finite _ hf))
    ⟨hd.trans inter_subset_right, fun x hx y hy he ↦ (ht x hx y hy he).2⟩⟩

end TopologyByExample.ParameterizedHL
