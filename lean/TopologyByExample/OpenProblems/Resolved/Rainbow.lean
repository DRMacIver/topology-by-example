/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import TopologyByExample.Theorems.Consolidated.CantorOrbit
import Mathlib.Tactic

/-!
# Common zeros of equivariant functions on products of spheres

Let `P` be the product of `n` spheres, where the sphere with index `j` has dimension `2 ^ j`. The
sign changes of the factors generate a group. We consider a finite family of continuous real
functions on `P` such that each of them is multiplied by a nontrivial character of this group. If
for each `j` there are at most `2 ^ j` members of the family whose character has the largest index
`j`, then the functions have a common zero.

The case where each nontrivial character occurs once is proved in
`TopologyByExample.Theorems.Consolidated.CantorOrbit`, which was written by Codex (OpenAI's AI
model) working under the direction of Lucas Wiman. We use the chains constructed there. The parity
argument is adapted from that file to families in which characters can occur several times.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OrbitZeros

open Solutions.CantorOrbit

variable {α : Type} {n : ℕ} {ι : Type}

/-- The largest index of a character. -/
@[expose] def peak (s : Supports n) : Fin n := s.val.max' s.property

/-- The number of members of a family with a given largest index. -/
@[expose] def mult (χ : ι → Supports n) (S : Finset ι) (j : Fin n) : ℕ :=
  (S.filter fun i ↦ peak (χ i) = j).card

private theorem peak_mem (s : Supports n) : peak s ∈ s.val := Finset.max'_mem _ _

private theorem twice_zero (a : ZMod 2) : a + a = 0 := by revert a; decide

private theorem pair_scale (c : List (List α)) (a : ZMod 2) (f : List α → ZMod 2) :
    pair c (fun l ↦ a * f l) = a * pair c f := by
  induction c with
  | nil => simp only [pair, List.map_nil, List.sum_nil, mul_zero]
  | cons l c ih =>
    simp only [pair, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, mul_add]

private theorem cob_cob (l : List α) (f : List α → ZMod 2) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => simp only [cob, pair, faces, List.map_nil, List.sum_nil]
  | cons x l ih =>
    rw [cob_head]
    simp_rw [cob_head f x]
    change cob f l + pair (faces l) (fun k ↦ f k + cob (fun a ↦ f (x :: a)) k) = 0
    rw [pair_plus]
    change cob f l + (cob f l + cob (cob (fun a ↦ f (x :: a))) l) = 0
    rw [ih, add_zero, twice_zero]

private def front (a : α → ZMod 2) (g : List α → ZMod 2) : List α → ZMod 2
  | [] => 0
  | x :: l => a x * g (x :: l)

private theorem cob_front (a : α → ZMod 2) (g : List α → ZMod 2)
    (hg : ∀ l, cob g l = 0) (x : α) (l : List α) :
    cob (front a g) (x :: l) = front a g l + a x * g l := by
  have h := hg (x :: l)
  rw [cob_head] at h
  have he : cob (fun k ↦ g (x :: k)) l = g l := by
    simpa only [← add_assoc, twice_zero, zero_add, add_zero] using
      congrArg (fun z ↦ g l + z) h
  rw [cob_head]
  change front a g l + pair (faces l) (fun k ↦ a x * g (x :: k)) = _
  rw [pair_scale]
  change front a g l + a x * cob (fun k ↦ g (x :: k)) l = _
  rw [he]

private def unitCochain (l : List α) : ZMod 2 :=
  cob (fun k ↦ if k.isEmpty then 1 else 0) l

private theorem unitCochain_cons (x : α) (l : List α) :
    unitCochain (x :: l) = if l.isEmpty then 1 else 0 := by
  rw [unitCochain, cob_head]
  simp only [List.isEmpty_iff, cob, pair, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte,
      List.map_const', List.sum_replicate, nsmul_zero, add_zero]

private theorem mult_erase [DecidableEq ι] (χ : ι → Supports n) (S : Finset ι) (s : ι)
    (hs : s ∈ S) :
    mult χ (S.erase s) = dec (mult χ S) (peak (χ s)) := by
  funext j
  unfold mult dec
  rw [Finset.filter_erase]
  by_cases h : j = peak (χ s)
  · rw [ite_eq_left h, Finset.card_erase_of_mem (Finset.mem_filter.mpr ⟨hs, h.symm⟩)]
  · rw [ite_eq_right h, Finset.erase_eq_of_notMem (by simp [Ne.symm h])]

variable (χ : ι → Supports n) (b : ι → Block n → ZMod 2)

/-- An invariant cocycle which vanishes on a simplex if a colour is constant there. -/
private structure ColourCocycle (S : Finset ι) (g : List (Block n) → ZMod 2) : Prop where
  closed : ∀ l, cob g l = 0
  empty : g [] = 0
  fixed : ∀ j l, g (l.map (flip j)) = g l
  vanishes : ∀ s ∈ S, ∀ l, (∀ x ∈ l, ∀ y ∈ l, b s x = b s y) → g l = 0

private theorem unit_colourCocycle : ColourCocycle b ∅ unitCochain := by
  refine ⟨fun l ↦ cob_cob l _, by simp [unitCochain, cob, faces, pair], ?_, by simp⟩
  intro j l
  cases l with
  | nil => rfl
  | cons x l => simp only [List.map_cons, unitCochain_cons, List.isEmpty_map, List.isEmpty_iff]

variable (hb : ∀ s j x, b s (flip j x) = b s x + if j ∈ (χ s).val then 1 else 0)

include hb in
private theorem front_flip {S : Finset ι} {g : List (Block n) → ZMod 2}
    (hg : ColourCocycle b S g) (s : ι) (j : Fin n) (l : List (Block n)) :
    front (b s) g (l.map (flip j)) =
      front (b s) g l + (if j ∈ (χ s).val then 1 else 0) * g l := by
  cases l with
  | nil => simp only [front, List.map_nil, hg.empty, mul_zero, add_zero]
  | cons x l =>
    change b s (flip j x) * g ((x :: l).map (flip j)) =
      b s x * g (x :: l) + _ * g (x :: l)
    rw [hb, hg.fixed, add_mul]

include hb in
private theorem step_colourCocycle [DecidableEq ι] (S : Finset ι) (s : ι)
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    ColourCocycle b S (cob (front (b s) g)) := by
  refine ⟨fun l ↦ cob_cob l _, by simp [cob, faces, pair], ?_, ?_⟩
  · intro j l
    cases l with
    | nil => rfl
    | cons x l =>
      rw [List.map_cons, cob_front _ _ hg.closed, cob_front _ _ hg.closed,
        front_flip χ b hb hg, hb, hg.fixed, add_mul, add_add_add_comm, twice_zero, add_zero]
  · intro t ht l hc
    cases l with
    | nil => simp only [cob, pair, faces, List.map_nil, List.sum_nil]
    | cons x l =>
      rw [cob_front _ _ hg.closed]
      cases l with
      | nil => simp only [front, hg.empty, mul_zero, add_zero]
      | cons y l =>
        rw [front]
        by_cases h : t = s
        · subst t
          rw [hc x (by simp) y (by simp), twice_zero]
        · have hz := hg.vanishes t (Finset.mem_erase.mpr ⟨h, ht⟩) (y :: l)
            (fun a ha c hc' ↦ hc a (List.mem_cons_of_mem x ha) c (List.mem_cons_of_mem x hc'))
          simp only [hz, mul_zero, add_zero]

variable (C : ChainSystem n)

include hb in
private theorem step_evaluation [DecidableEq ι] (S : Finset ι)
    (hS : ∀ j, mult χ S j ≤ 2 ^ j.val) (s : ι) (hs : s ∈ S)
    (hmin : ∀ t ∈ S, peak (χ s) ≤ peak (χ t))
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    pair (C.chain (mult χ S)) (cob (front (b s) g)) =
      pair (C.chain (mult χ (S.erase s))) g := by
  have hm : 0 < mult χ S (peak (χ s)) :=
    Finset.card_pos.mpr ⟨s, Finset.mem_filter.mpr ⟨hs, rfl⟩⟩
  have hn : mult χ S ≠ 0 := fun h ↦ hm.ne' (congrFun h (peak (χ s)))
  rw [C.boundary _ hS hn, Finset.sum_eq_single (peak (χ s))]
  · rw [ite_eq_left hm, mult_erase χ S s hs]
    simp_rw [front_flip χ b hb hg, ite_eq_left (peak_mem (χ s)), one_mul]
    rw [pair_plus, ← add_assoc, twice_zero, zero_add]
  · intro j _ hj
    by_cases hjp : 0 < mult χ S j
    · obtain ⟨t, ht⟩ := Finset.card_pos.mp hjp
      obtain ⟨htS, he⟩ := Finset.mem_filter.mp ht
      have hjn : j ∉ (χ s).val := by
        intro hmem
        exact hj (le_antisymm (Finset.le_max' _ j hmem) ((hmin t htS).trans_eq he))
      rw [ite_eq_left hjp]
      simp_rw [front_flip χ b hb hg, ite_eq_right hjn, zero_mul, add_zero]
      rw [twice_zero]
    · rw [ite_eq_right hjp]
  · simp only [Finset.mem_univ, not_true_eq_false, ite_eq_right_iff, IsEmpty.forall_iff]

include hb in
private theorem exists_colourCocycle (S : Finset ι) (hS : ∀ j, mult χ S j ≤ 2 ^ j.val) :
    ∃ g, ColourCocycle b S g ∧ pair (C.chain (mult χ S)) g = 1 := by
  classical
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with h | h
    · subst S
      obtain ⟨x, hx⟩ := C.base
      have he : mult χ (∅ : Finset ι) = 0 := by
        ext j
        simp only [mult, Finset.filter_empty, Finset.card_empty, Pi.zero_apply]
      exact ⟨unitCochain, unit_colourCocycle b, by simp [he, hx, pair, unitCochain_cons]⟩
    · obtain ⟨s, hs, hmin⟩ := Finset.exists_min_image S (fun s ↦ peak (χ s)) h
      obtain ⟨g, hg, he⟩ := ih (S.erase s) (Finset.erase_ssubset hs) fun j ↦
        (Finset.card_le_card (Finset.filter_subset_filter _ (Finset.erase_subset s S))).trans (hS j)
      exact ⟨_, step_colourCocycle χ b hb S s hg,
        (step_evaluation χ b hb C S hS s hs hmin hg).trans he⟩

include hb in
/-- For each equivariant family of colours with maximal multiplicities there is a top simplex on
which no colour is constant. -/
private theorem exists_rainbow [Fintype ι] (hχ : ∀ j, mult χ Finset.univ j = 2 ^ j.val) :
    ∃ l ∈ C.chain (fun j ↦ 2 ^ j.val), ∀ s, ∃ x ∈ l, ∃ y ∈ l, b s x ≠ b s y := by
  obtain ⟨g, hg, he⟩ := exists_colourCocycle χ b hb C Finset.univ fun j ↦ (hχ j).le
  rw [show mult χ (Finset.univ : Finset ι) = (fun j ↦ 2 ^ j.val) from funext hχ] at he
  by_contra! h
  refine zero_ne_one ((List.sum_eq_zero fun a ha ↦ ?_).symm.trans he)
  obtain ⟨l, hl, rfl⟩ := List.mem_map.mp ha
  obtain ⟨s, hs⟩ := h l hl
  exact hg.vanishes s (Finset.mem_univ _) l hs

/-! ### Signs -/

private theorem antipode_ne {d : ℕ} (x : Sphere d) : antipode x ≠ x := by
  intro h
  have h1 (i : Fin (d + 1)) : x.val i = 0 := by
    have h2 : -x.val i = x.val i := congrFun (congrArg Subtype.val h) i
    linarith
  have h3 := x.property
  simp [h1] at h3

/-- A colouring of the sphere such that antipodal points have different colours. -/
private theorem exists_colour (d : ℕ) :
    ∃ c : Sphere d → ZMod 2, ∀ x, c (antipode x) = c x + 1 := by
  classical
  refine ⟨fun x ↦ if WellOrderingRel x (antipode x) then 0 else 1, fun x ↦ ?_⟩
  change (if WellOrderingRel (antipode x) (antipode (antipode x)) then (0 : ZMod 2) else 1) =
    (if WellOrderingRel x (antipode x) then 0 else 1) + 1
  rw [antipode_antipode]
  rcases trichotomous_of WellOrderingRel x (antipode x) with h | h | h
  · rw [ite_eq_left h, ite_eq_right (asymm_of WellOrderingRel h), zero_add]
  · exact absurd h.symm (antipode_ne x)
  · rw [ite_eq_left h, ite_eq_right (asymm_of WellOrderingRel h)]
    decide

private theorem exists_equivariant (s : Supports n) : ∃ c : Block n → ZMod 2,
    ∀ j x, c (flip j x) = c x + if j ∈ s.val then 1 else 0 := by
  classical
  choose c hc using exists_colour
  refine ⟨fun x ↦ ∑ i ∈ s.val, c _ (x i), fun j x ↦ ?_⟩
  have h (i : Fin n) : c _ (flip j x i) = c _ (x i) + if i = j then 1 else 0 := by
    by_cases hi : i = j
    · subst i
      rw [show flip j x j = antipode (x j) from ite_eq_left rfl, hc, ite_eq_left rfl]
    · rw [show flip j x i = x i from ite_eq_right hi, ite_eq_right hi, add_zero]
  simp only [h, Finset.sum_add_distrib, Finset.sum_ite_eq']

/-- The common zero theorem for families with maximal multiplicities. -/
private theorem exists_zero_of_eq [Fintype ι] (hχ : ∀ j, mult χ Finset.univ j = 2 ^ j.val)
    (g : ι → Block n → ℝ) (hg : ∀ s, Continuous (g s))
    (he : ∀ s j x, g s (flip j x) = if j ∈ (χ s).val then -g s x else g s x) :
    ∃ x, ∀ s, g s x = 0 := by
  classical
  by_contra! hn
  choose c hc using exists_equivariant (n := n)
  let b (s : ι) (x : Block n) : ZMod 2 :=
    if g s x = 0 then c (χ s) x else if 0 < g s x then 0 else 1
  have hb (s : ι) (j : Fin n) (x : Block n) :
      b s (flip j x) = b s x + if j ∈ (χ s).val then 1 else 0 := by
    change (if g s (flip j x) = 0 then _ else if 0 < g s (flip j x) then (0 : ZMod 2) else 1) =
      (if g s x = 0 then _ else if 0 < g s x then (0 : ZMod 2) else 1) + _
    rw [he, hc]
    by_cases hj : j ∈ (χ s).val
    · rcases lt_trichotomy (g s x) 0 with h | h | h
      · simp only [hj, ↓reduceIte, neg_eq_zero, h.ne, neg_pos.2 h, h.not_gt]
        decide
      · simp only [hj, ↓reduceIte, h, neg_zero]
      · simp only [hj, ↓reduceIte, neg_eq_zero, h.ne', (neg_neg_of_pos h).not_gt, h, zero_add]
    · simp only [hj, ↓reduceIte, add_zero]
  let U (p : ι × Bool) : Set (Block n) := if p.2 then {x | 0 < g p.1 x} else {x | g p.1 x < 0}
  have hU (p : ι × Bool) : IsOpen (U p) := by
    unfold U
    split
    · exact isOpen_lt continuous_const (hg p.1)
    · exact isOpen_lt (hg p.1) continuous_const
  have hcov : univ ⊆ ⋃ p, U p := by
    intro x _
    obtain ⟨s, hs⟩ := hn x
    rcases lt_or_gt_of_ne hs with h | h
    · exact mem_iUnion.mpr ⟨(s, false), h⟩
    · exact mem_iUnion.mpr ⟨(s, true), h⟩
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hU hcov
  obtain ⟨C, hdiam⟩ := fine_chains n ε hε
  obtain ⟨l, hl, hr⟩ := exists_rainbow χ b hb C hχ
  obtain ⟨s, -⟩ := hn (default : Block n)
  obtain ⟨v, hv, -⟩ := hr s
  obtain ⟨⟨t, e⟩, hp⟩ := hball v (mem_univ v)
  obtain ⟨x, hx, y, hy, hxy⟩ := hr t
  have hux := hp (Metric.mem_ball.mpr (hdiam l hl x hx v hv))
  have huy := hp (Metric.mem_ball.mpr (hdiam l hl y hy v hv))
  apply hxy
  cases e
  · have h1 : g t x < 0 := by simpa [U] using hux
    have h2 : g t y < 0 := by simpa [U] using huy
    simp [b, h1.ne, h2.ne, h1.not_gt, h2.not_gt]
  · have h1 : 0 < g t x := by simpa [U] using hux
    have h2 : 0 < g t y := by simpa [U] using huy
    simp [b, h1.ne', h2.ne', h1, h2]

/-- Multiplicities of a union of two families. -/
theorem mult_elim {κ : Type} [Fintype ι] [Fintype κ] (χ' : κ → Supports n) (j : Fin n) :
    mult (Sum.elim χ χ') Finset.univ j = mult χ Finset.univ j + mult χ' Finset.univ j := by
  simp only [mult, Finset.card_filter, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]
  rfl

private theorem mult_single (m : Fin n → ℕ) (j : Fin n) :
    mult (fun p : Σ j, Fin (m j) ↦ (⟨{p.1}, Finset.singleton_nonempty _⟩ : Supports n))
      Finset.univ j = m j := by
  simp only [mult, Finset.card_filter, Fintype.sum_sigma]
  rw [Finset.sum_eq_single j]
  · simp [peak]
  · intro k _ hk
    simp [peak, hk]
  · simp

/-- A family of equivariant functions has a common zero if for each `j` at most `2 ^ j` characters
have the largest index `j`. -/
theorem exists_zero [Fintype ι] (hχ : ∀ j, mult χ Finset.univ j ≤ 2 ^ j.val)
    (g : ι → Block n → ℝ) (hg : ∀ s, Continuous (g s))
    (he : ∀ s j x, g s (flip j x) = if j ∈ (χ s).val then -g s x else g s x) :
    ∃ x, ∀ s, g s x = 0 := by
  obtain ⟨x, hx⟩ := exists_zero_of_eq
    (Sum.elim χ fun p : Σ j : Fin n, Fin (2 ^ j.val - mult χ Finset.univ j) ↦
      ⟨{p.1}, Finset.singleton_nonempty _⟩)
    (fun j ↦ by rw [mult_elim, mult_single, Nat.add_sub_cancel' (hχ j)])
    (Sum.elim g fun _ _ ↦ 0)
    (by
      rintro (s | s)
      exacts [hg s, continuous_const])
    (by
      rintro (s | s) j x
      · exact he s j x
      · change (0 : ℝ) = if _ then -0 else 0
        simp)
  exact ⟨x, fun s ↦ hx (Sum.inl s)⟩

end TopologyByExample.OpenProblems.Resolved.OrbitZeros
