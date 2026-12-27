/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Sigma
public import Mathlib.Data.List.Count
public import TopologyByExample.Theorems.PresentationHomology.Derivative

/-!
# Shifted leading occurrences for group presentations

To show independence of lifted relators, order them in blocks and choose
integer heights on the generators for each block. A numerical test looks
for unique highest occurrences of certain generators in the block after
shifting the heights of each word by an appropriate constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Peaks

/-! ## A leading-term criterion for independence over a group ring

Relations are ordered in blocks. Within a block we can use an integral
character of the group to shift each relation to a chosen height. If each
has a distinguished generator with a unique leading term and unused by
later blocks, the lifted boundary is injective.
-/

section

open Set Function MonoidAlgebra

variable {I J G : Type*} [Group G] {k : Type*} [CommRing k]

/-- A table over the group ring has a leading term in each row of a block,
at a column where later blocks vanish. The shifts are added to the heights
of the terms of each row in the block. -/
def Leads (d : J → I → k[G]) (block : J → ℕ) (shift : J → ℤ) : Prop :=
  ∀ t : J, ∃ w : G → ℤ, (∀ a b, w (a * b) = w a + w b) ∧
    ∀ j, block j = block t → ∃ (i : I) (p : G), IsUnit ((d j i).coeff p) ∧
      ∀ l, block j ≤ block l → ∀ g ∈ (d l i).coeff.support, block l = block t ∧
        ((l = j ∧ g = p) ∨ w g + shift l < w p + shift j)

private theorem max_term (x : J →₀ k[G]) (block : J → ℕ) (shift : J → ℤ) (t : J)
    (ht : t ∈ x.support) (w : G → ℤ) :
    ∃ (j : J) (q : G), j ∈ x.support ∧ block j = block t ∧ q ∈ (x j).coeff.support ∧
      ∀ l ∈ x.support, block l = block t → ∀ u ∈ (x l).coeff.support,
        w u - shift l ≤ w q - shift j := by
  classical
  let S : Finset (Σ _ : J, G) :=
    (x.support.filter fun j ↦ block j = block t).sigma fun j ↦ (x j).coeff.support
  have hs : S.Nonempty := by
    have h : (x t).coeff.support.Nonempty := Finsupp.support_nonempty_iff.mpr fun e ↦
      Finsupp.mem_support_iff.mp ht (MonoidAlgebra.coeff_inj.mp e)
    obtain ⟨u, hu⟩ := h
    exact ⟨⟨t, u⟩, Finset.mem_sigma.mpr ⟨Finset.mem_filter.mpr ⟨ht, rfl⟩, hu⟩⟩
  obtain ⟨⟨j, q⟩, hj, hm⟩ := Finset.exists_max_image S (fun p ↦ w p.2 - shift p.1) hs
  obtain ⟨ha, hq⟩ := Finset.mem_sigma.mp hj
  obtain ⟨hj, hb⟩ := Finset.mem_filter.mp ha
  refine ⟨j, q, hj, hb, hq, fun l hl hb' u hu ↦ hm ⟨l, u⟩ ?_⟩
  exact Finset.mem_sigma.mpr ⟨Finset.mem_filter.mpr ⟨hl, hb'⟩, hu⟩

/-- The shifted leading terms detect a nonzero coefficient in every nonzero
finite combination of the rows. -/
theorem Leads.independent {d : J → I → k[G]} {block : J → ℕ} {shift : J → ℤ}
    (h : Leads d block shift) {x : J →₀ k[G]}
    (hx : ∀ i : I, ∑ j ∈ x.support, x j * d j i = 0) : x = 0 := by
  classical
  by_contra hn
  obtain ⟨t, ht, htmin⟩ := Finset.exists_min_image x.support block
    (Finsupp.support_nonempty_iff.mpr hn)
  obtain ⟨w, hw, hw'⟩ := h t
  obtain ⟨j, q, hj, hb, hq, hm⟩ := max_term x block shift t ht w
  obtain ⟨i, p, hp, hpeak⟩ := hw' j hb
  have vanish (l : J) (hl : l ∈ x.support) (u : G) (hu : u ∈ (x l).coeff.support)
      (hne : ¬ (l = j ∧ u = q)) : (d l i).coeff (u⁻¹ * (q * p)) = 0 := by
    by_contra h₀
    obtain ⟨hb', hd⟩ := hpeak l (hb.trans_le (htmin l hl)) _
      (Finsupp.mem_support_iff.mpr h₀)
    rcases hd with ⟨he, he'⟩ | hlt
    · rw [inv_mul_eq_iff_eq_mul] at he'
      exact hne ⟨he, (mul_right_cancel he').symm⟩
    · have ha := hm l hl hb' u hu
      have ha' := hw u (u⁻¹ * (q * p))
      rw [mul_inv_cancel_left, hw] at ha'
      omega
  have he : (∑ l ∈ x.support, x l * d l i).coeff (q * p) =
      (x j).coeff q * (d j i).coeff p := by
    rw [coeff_sum, Finsupp.finsetSum_apply, Finset.sum_eq_single_of_mem j hj]
    · rw [coeff_mul_apply_left, Finsupp.sum, Finset.sum_eq_single_of_mem q hq,
        inv_mul_cancel_left]
      exact fun u hu huq ↦ by rw [vanish j hj u hu (fun h ↦ huq h.2), mul_zero]
    · intro l hl hlj
      rw [coeff_mul_apply_left, Finsupp.sum]
      exact Finset.sum_eq_zero fun u hu ↦ by rw [vanish l hl u hu (fun h ↦ hlj h.1), mul_zero]
  rw [hx i, coeff_zero, Finsupp.zero_apply] at he
  exact Finsupp.mem_support_iff.mp hq (hp.mul_left_eq_zero.mp he.symm)

/-- Group-ring table of a presentation. -/
def table (k : Type*) [CommRing k] (a : I → G) (r : J → FreeGroup I)
    (j : J) (i : I) : k[G] := deriv k a (r j) i

/-- A leading-term test for a presentation. -/
theorem Leads.boundary_injective {a : I → G} {r : J → FreeGroup I}
    {block : J → ℕ} {shift : J → ℤ} (h : Leads (table k a r) block shift) :
    Injective (boundary k a r) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  refine h.independent fun i ↦ ?_
  have he := congrArg (fun v : I →₀ k[G] ↦ v i) hx
  rw [boundary, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finsetSum_apply] at he
  exact he

end

/-! ## Tracking heights of occurrences in Fox derivatives

A list can count every contributing monomial before cancellation. If exactly
one contribution has a given height, its coefficient stays a unit at that
height. We apply this observation to the signed occurrences of a generator.
-/

section

open Set Function MonoidAlgebra

variable {G : Type*} [Group G] {k : Type*} [CommRing k]

/-- The list bounds the heights of all terms. At a height with exactly one
occurrence it also identifies a unique support point with unit coefficient. -/
structure Tracks (w : G → ℤ) (x : k[G]) (L : List ℤ) : Prop where
  support : ∀ g, x.coeff g ≠ 0 → w g ∈ L
  unique : ∀ z, L.count z = 1 → ∃ p : G, w p = z ∧ IsUnit (x.coeff p) ∧
    ∀ q, w q = z → x.coeff q ≠ 0 → q = p

namespace Tracks

variable {w : G → ℤ} {x y : k[G]} {L M : List ℤ}

theorem zero : Tracks w (0 : k[G]) [] :=
  ⟨fun _ h ↦ (h rfl).elim, fun _ h ↦ by simp at h⟩

omit [Group G] in
theorem mono (p : G) {a : k} (ha : IsUnit a) : Tracks w (single p a) [w p] := by
  have h (q : G) (hq : (single p a).coeff q ≠ 0) : q = p := by
    by_contra he
    exact hq (Finsupp.single_eq_of_ne he)
  refine ⟨fun q hq ↦ List.mem_singleton.mpr (congrArg w (h q hq)), ?_⟩
  intro z hz
  have he := List.mem_singleton.mp (List.count_pos_iff.mp (by omega : 0 < [w p].count z))
  exact ⟨p, he.symm, by rwa [coeff_single, Finsupp.single_eq_same], fun q _ ↦ h q⟩

omit [Group G] in
theorem outside (h : Tracks w x L) {z : ℤ} (hz : L.count z = 0) {g : G} (hg : w g = z) :
    x.coeff g = 0 := by
  by_contra hn
  exact List.count_eq_zero.mp hz (hg ▸ h.support g hn)

private theorem unique_add (hx : Tracks w x L) (hy : Tracks w y M) {z : ℤ}
    (hl : L.count z = 1) (hm : M.count z = 0) :
    ∃ p : G, w p = z ∧ IsUnit ((x + y).coeff p) ∧
      ∀ q, w q = z → (x + y).coeff q ≠ 0 → q = p := by
  obtain ⟨p, hp, hu, h⟩ := hx.unique z hl
  refine ⟨p, hp, ?_, fun q hq hn ↦ h q hq ?_⟩
  · rwa [coeff_add, Finsupp.add_apply, hy.outside hm hp, add_zero]
  · rwa [coeff_add, Finsupp.add_apply, hy.outside hm hq, add_zero] at hn

theorem add (hx : Tracks w x L) (hy : Tracks w y M) :
    Tracks w (x + y) (L ++ M) := by
  constructor
  · intro g hg
    apply List.mem_append.mpr
    by_cases h : x.coeff g = 0
    · rw [coeff_add, Finsupp.add_apply, h, zero_add] at hg
      exact Or.inr (hy.support g hg)
    · exact Or.inl (hx.support g h)
  · intro z hz
    rw [List.count_append] at hz
    rcases (show L.count z = 1 ∧ M.count z = 0 ∨ M.count z = 1 ∧ L.count z = 0 by omega) with
      ⟨hl, hm⟩ | ⟨hm, hl⟩
    · exact unique_add hx hy hl hm
    · rw [add_comm x]
      exact unique_add hy hx hm hl

theorem shift (hx : Tracks w x L) (hw : ∀ a b, w (a * b) = w a + w b) (g : G) :
    Tracks w (of k G g * x) (L.map (w g + ·)) := by
  have he (p : G) : (of k G g * x).coeff p = x.coeff (g⁻¹ * p) := by
    rw [of_apply, coeff_single_mul_apply, one_mul]
  constructor
  · intro p hp
    rw [he] at hp
    exact List.mem_map.mpr ⟨_, hx.support _ hp, by rw [← hw, mul_inv_cancel_left]⟩
  · intro z hz
    have hm := List.count_pos_iff.mp (by omega : 0 < (L.map (w g + ·)).count z)
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hm
    rw [List.count_map_of_injective L (w g + ·) (fun _ _ ↦ add_left_cancel)] at hz
    obtain ⟨p, hp, hu, h⟩ := hx.unique m hz
    refine ⟨g * p, by rw [hw, hp], ?_, fun q hq hn ↦ ?_⟩
    · rwa [he, inv_mul_cancel_left]
    · rw [he] at hn
      apply (inv_mul_eq_iff_eq_mul).mp
      apply h _ _ hn
      exact add_left_cancel ((hw g (g⁻¹ * q)).symm.trans (by rw [mul_inv_cancel_left, hq]))

end Tracks

variable {I : Type*}

/-- Signed displacement of a letter. -/
def step (v : I → ℤ) (u : I × Bool) : ℤ := if u.2 then v u.1 else -v u.1

/-- Algebraic weight of a whole relation. -/
def total (v : I → ℤ) (L : List (I × Bool)) : ℤ := (L.map (step v)).sum

/-- Position of a positive occurrence is measured before taking its step.
A negative occurrence is measured just after taking the step. -/
def mark [DecidableEq I] (v : I → ℤ) (i : I) (u : I × Bool) : List ℤ :=
  if u.1 = i then [if u.2 then 0 else -v i] else []

/-- List of heights of all occurrences of a chosen generator. -/
def visits [DecidableEq I] (v : I → ℤ) (i : I) : List (I × Bool) → List ℤ
  | [] => []
  | u :: L => mark v i u ++ (visits v i L).map (step v u + ·)

section

variable (k : Type*) [CommRing k] (a : I → G)
  (f : G →* Multiplicative ℤ) (v : I → ℤ) (hf : ∀ i, (f (a i)).toAdd = v i)

include hf

theorem step_value (u : I × Bool) :
    (f (FreeGroup.lift a (FreeGroup.mk [u]))).toAdd = step v u := by
  rcases u with ⟨i, _ | _⟩
  · rw [FreeGroup.mk_eq_inv_of, map_inv, FreeGroup.lift_apply_of, map_inv,
      toAdd_inv, hf]
    rfl
  · rw [FreeGroup.mk_eq_of, FreeGroup.lift_apply_of, hf]
    rfl

theorem total_value (L : List (I × Bool)) :
    (f (FreeGroup.lift a (FreeGroup.mk L))).toAdd = total v L := by
  induction L with
  | nil =>
    change (f (FreeGroup.lift a 1)).toAdd = 0
    rw [map_one, map_one]
    rfl
  | cons u L ih =>
    rw [show FreeGroup.mk (u :: L) = FreeGroup.mk [u] * FreeGroup.mk L from rfl,
      map_mul, map_mul, toAdd_mul, ih, step_value a f v hf]
    simp only [total, List.map_cons, List.sum_cons]

variable [DecidableEq I]

theorem tracks_mark (i : I) (u : I × Bool) :
    Tracks (fun g ↦ (f g).toAdd) (deriv k a (FreeGroup.mk [u]) i) (mark v i u) := by
  rcases u with ⟨j, _ | _⟩
  · rw [FreeGroup.mk_eq_inv_of, deriv_inv, FreeGroup.lift_apply_of, deriv_of,
      Finsupp.neg_apply, Finsupp.smul_apply, smul_eq_mul]
    by_cases hj : i = j
    · subst j
      rw [Finsupp.single_eq_same, mul_one, of_apply, ← single_neg]
      have hm := Tracks.mono (w := fun g ↦ (f g).toAdd) (a i)⁻¹ (isUnit_one.neg (α := k))
      rw [map_inv, toAdd_inv, hf] at hm
      simpa only [mark, ↓reduceIte, Bool.false_eq_true] using hm
    · rw [Finsupp.single_eq_of_ne hj, mul_zero, neg_zero]
      simpa only [mark, ite_eq_right (Ne.symm hj)] using
        (Tracks.zero (k := k) (w := fun g ↦ (f g).toAdd))
  · rw [FreeGroup.mk_eq_of, deriv_of]
    by_cases hj : i = j
    · subst j
      rw [Finsupp.single_eq_same, one_def]
      have hm := Tracks.mono (w := fun g ↦ (f g).toAdd) (1 : G) (isUnit_one : IsUnit (1 : k))
      rw [map_one, toAdd_one] at hm
      simpa only [mark, ↓reduceIte] using hm
    · rw [Finsupp.single_eq_of_ne hj]
      simpa only [mark, ite_eq_right (Ne.symm hj)] using
        (Tracks.zero (k := k) (w := fun g ↦ (f g).toAdd))

theorem tracks_visits (i : I) (L : List (I × Bool)) :
    Tracks (fun g ↦ (f g).toAdd) (deriv k a (FreeGroup.mk L) i) (visits v i L) := by
  induction L with
  | nil =>
    change Tracks _ (deriv k a 1 i) []
    rw [deriv_one, Finsupp.zero_apply]
    exact Tracks.zero
  | cons u L ih =>
    rw [show FreeGroup.mk (u :: L) = FreeGroup.mk [u] * FreeGroup.mk L from rfl,
      deriv_mul, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul, visits,
      ← step_value a f v hf]
    exact (tracks_mark k a f v hf i u).add
      (ih.shift (fun x y ↦ by rw [map_mul]; rfl) _)

end

theorem character {J : Type*} {a : I → G} {r : J → FreeGroup I}
    (p : Presents a r) {L : J → List (I × Bool)} (h : ∀ j, r j = FreeGroup.mk (L j))
    {v : I → ℤ} (hv : ∀ j, total v (L j) = 0) :
    ∃ f : G →* Multiplicative ℤ, ∀ i, (f (a i)).toAdd = v i := by
  let b := fun i ↦ Multiplicative.ofAdd (v i)
  have hk : (FreeGroup.lift a).ker ≤ (FreeGroup.lift b).ker := by
    have he : (FreeGroup.lift a).ker = Subgroup.normalClosure (range r) := by
      ext x
      exact p.exact x
    rw [he]
    apply Subgroup.normalClosure_le_normal
    rintro _ ⟨j, rfl⟩
    change FreeGroup.lift b (r j) = 1
    rw [h j]
    exact (total_value b (MonoidHom.id _) v (fun _ ↦ rfl) _).trans (hv j)
  let F := (FreeGroup.lift a).liftOfSurjective p.onto ⟨FreeGroup.lift b, hk⟩
  refine ⟨F, fun i ↦ ?_⟩
  have he : F (FreeGroup.lift a (FreeGroup.of i)) = FreeGroup.lift b (FreeGroup.of i) :=
    MonoidHom.liftOfRightInverse_comp_apply _ _ _ _ _
  rw [FreeGroup.lift_apply_of, FreeGroup.lift_apply_of] at he
  rw [he]
  rfl

variable {J : Type*}

/-- For each block choose a character on the generators. For each relator
choose its block, its shift, its distinguished generator and the height
of the leading occurrence before adding the shift. -/
structure Choice (I J : Type*) where
  /-- Generator heights for the character of each block. -/
  weight : ℕ → I → ℤ
  /-- The block in which the relator is tested. -/
  block : J → ℕ
  /-- Translation of the heights used to compare relators within a block. -/
  shift : J → ℤ
  /-- Generator whose occurrences detect the relator. -/
  pivot : J → I
  /-- Height of its distinguished occurrence before translation. -/
  peak : J → ℤ

variable [DecidableEq I] (C : Choice I J) (L : J → List (I × Bool))

/-- Finite numerical conditions on the words sufficing for the leading term test. -/
def Choice.Valid : Prop :=
  ∀ j, (∀ l, total (C.weight (C.block j)) (L l) = 0) ∧
    (visits (C.weight (C.block j)) (C.pivot j) (L j)).count (C.peak j) = 1 ∧
    ∀ l, C.block j ≤ C.block l →
      ∀ z ∈ visits (C.weight (C.block j)) (C.pivot j) (L l), C.block l = C.block j ∧
        (l = j ∧ z = C.peak j ∨ z + C.shift l < C.peak j + C.shift j)

variable {C L} {a : I → G} {r : J → FreeGroup I}

/-- Passing the height test supplies leading terms in the lifted boundary. -/
theorem Choice.Valid.leads (k : Type*) [CommRing k] (hc : C.Valid L)
    (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (L j)) :
    Leads (table k a r) C.block C.shift := by
  intro t
  obtain ⟨f, hf⟩ := character p h (hc t).1
  refine ⟨fun g ↦ (f g).toAdd, fun g g' ↦ by dsimp only; rw [map_mul]; rfl, fun j hj ↦ ?_⟩
  rw [← hj] at hf
  have ht (l : J) : Tracks (fun g ↦ (f g).toAdd) (table k a r l (C.pivot j))
      (visits (C.weight (C.block j)) (C.pivot j) (L l)) := by
    rw [table, h l]
    exact tracks_visits k a f _ hf _ _
  obtain ⟨g, hg, hu, huniq⟩ := (ht j).unique _ (hc j).2.1
  refine ⟨C.pivot j, g, hu, fun l hl q hq ↦ ?_⟩
  have hq' := Finsupp.mem_support_iff.mp hq
  obtain ⟨he, hm⟩ := (hc j).2.2 l hl _ ((ht l).support q hq')
  refine ⟨he.trans hj, ?_⟩
  rcases hm with ⟨rfl, hz⟩ | hlt
  · exact Or.inl ⟨rfl, huniq q hz hq'⟩
  · exact Or.inr (by dsimp only; rw [hg]; exact hlt)

/-- The numerical test proves independence over every commutative coefficient ring. -/
theorem Choice.Valid.injective (k : Type*) [CommRing k] (hc : C.Valid L)
    (p : Presents a r) (h : ∀ j, r j = FreeGroup.mk (L j)) :
    Injective (boundary k a r) :=
  (hc.leads k p h).boundary_injective

end

end TopologyByExample.PresentationHomology.Peaks
