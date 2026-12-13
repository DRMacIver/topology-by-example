/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Analysis.Real.Cardinality

/-!
# Rudin’s manifold and the choice of abscissae

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold

open Cardinal BernsteinRecursion

/-- Horizontal and vertical coordinate interval. -/
abbrev I := Ioo (0 : ℝ) 1

/-- The parameter square for each chart. -/
abbrev D := I × I

/-- The standard vertical parameter for the prescribed limit points. -/
def mid : I := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The axis of the collapsed square. -/
def axis (x : I) : I × ℝ := (x, 0)

/-- Collapse the second square vertically onto the axis of the first. -/
def place (b : Bool) (d : D) : I × ℝ := (d.1, if b then 0 else d.2.val)

/-- The part of the axis approached by a given subset. -/
def trace (b : Bool) (s : Set D) : Set I := axis ⁻¹' closure (place b '' s)

/-- Traces are closed. -/
theorem trace_closed (b : Bool) (s : Set D) : IsClosed (trace b s) :=
  isClosed_closure.preimage (continuous_id.prodMk continuous_const)

/-- A requirement to approach a common point from two sequences. For upper points
the two sequences coincide. -/
def Req := {r : Bool × (ℕ → D) × (ℕ → D) //
  (r.1 = false → r.2.1 = r.2.2) ∧
  ¬ (trace r.1 (range r.2.1) ∩ trace r.1 (range r.2.2)).Countable}

namespace Req

/-- True for a pair from the lower square. -/
def kind (r : Req) := r.val.1

/-- First sequence. -/
def left (r : Req) := r.val.2.1

/-- Second sequence. -/
def right (r : Req) := r.val.2.2

/-- Possible abscissae for a common limit. -/
def target (r : Req) := trace r.kind (range r.left) ∩ trace r.kind (range r.right)

/-- All abscissae used by a requirement. -/
def used (r : Req) := range (Prod.fst ∘ r.left) ∪ range (Prod.fst ∘ r.right)

private theorem mk_I : #I = 𝔠 := mk_Ioo_real zero_lt_one

/-- The enumerated family has size at most continuum. -/
theorem card_req : #Req ≤ #Index := by
  rw [cardinal_index]
  refine (mk_subtype_le _).trans ?_
  simp only [D, mk_prod, mk_arrow, lift_id, mk_I, mk_nat, mk_bool,
    continuum_mul_self, continuum_power_aleph0, ofNat_mul_continuum, le_refl]

/-- Position in a well-order with small initial segments. -/
def serial : Req ↪ Index := ((Cardinal.le_def _ _).mp card_req).some

instance : LinearOrder Req := LinearOrder.lift' serial serial.injective

instance : WellFoundedLT Req := InvImage.wf serial wellFounded_lt

private theorem small (r : Req) : #(Iio r) < 𝔠 := by
  let f : Iio r → Iio (serial r) := fun s ↦ ⟨serial s.val, s.property⟩
  exact (mk_le_of_injective (f := f) fun _ _ h ↦ Subtype.ext <|
    serial.injective (congrArg Subtype.val h)).trans_lt (cardinal_initial _)

private theorem card_target (r : Req) : #r.target = 𝔠 := by
  have : PolishSpace I := isOpen_Ioo.polishSpace
  have h : IsClosed r.target := (trace_closed _ _).inter (trace_closed _ _)
  obtain ⟨f, hf, -, hi⟩ := h.exists_nat_bool_injection_of_not_countable r.property.2
  refine le_antisymm ((mk_set_le _).trans_eq mk_I) ?_
  let g : (ℕ → Bool) → r.target := fun n ↦ ⟨f n, hf (mem_range_self _)⟩
  simpa using mk_le_of_injective (f := g) fun _ _ h ↦ hi (congrArg Subtype.val h)

/-- Left isolated points, rationals and used abscissae. -/
def exceptions (r : Req) :=
  {x | x ∈ r.target ∧ 𝓝[r.target ∩ Iio x] x = ⊥} ∪
    (Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ)) : Set I) ∪ r.used

private theorem exceptions_countable (r : Req) : r.exceptions.Countable :=
  (countable_setOfPred_isolated_left_within.union
    ((countable_range _).preimage Subtype.val_injective)).union
      ((countable_range _).union (countable_range _))

/-- A fresh choice is available after every proper initial segment. -/
theorem available (r : Req) (old : ∀ s, s < r → I) :
    ∃ x ∈ r.target, x ∉ r.exceptions ∧ ∀ s (hs : s < r), x ∉ s.used ∧ x ≠ old s hs := by
  let M := r.exceptions ∪ ⋃ s : Iio r, insert (old s s.property) s.val.used
  have h : #M < 𝔠 := by
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
      ((le_aleph0_iff_set_countable.mpr r.exceptions_countable).trans_lt aleph0_lt_continuum)
      ((mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_lt_continuum.le r.small ?_)))
    refine lt_of_le_of_lt (ciSup_le' fun s ↦ le_aleph0_iff_set_countable.mpr ?_)
      aleph0_lt_continuum
    exact ((countable_range _).union (countable_range _)).insert _
  obtain ⟨x, hx, hn⟩ := exists_outside r.card_target h
  refine ⟨x, hx, fun h ↦ hn (.inl h), fun s hs ↦ ⟨?_, ?_⟩⟩
  · exact fun h ↦ hn (.inr (mem_iUnion.mpr ⟨⟨s, hs⟩, .inr h⟩))
  · exact fun h ↦ hn (.inr (mem_iUnion.mpr ⟨⟨s, hs⟩, .inl h⟩))

/-- The new abscissa at a stage of the recursion. -/
def tag : Req → I := wellFounded_lt.fix fun r old ↦ (available r old).choose

private theorem tag_spec (r : Req) :
    r.tag ∈ r.target ∧ r.tag ∉ r.exceptions ∧ ∀ s < r, r.tag ∉ s.used ∧ r.tag ≠ s.tag := by
  rw [tag, WellFounded.fix_eq]
  exact (available r fun s _ ↦ s.tag).choose_spec

/-- No two stages choose the same abscissa. -/
theorem tag_inj : Function.Injective tag := by
  intro r s h
  rcases lt_trichotomy r s with h' | h' | h'
  · exact ((s.tag_spec.2.2 r h').2 h.symm).elim
  · exact h'
  · exact ((r.tag_spec.2.2 s h').2 h).elim

/-- The dependencies of a chart all lie at earlier stages. -/
def Prior (x a : I) : Prop := ∃ r : Req, r.tag = a ∧ x ∈ r.used

/-- Well-foundedness allows charts to call all the charts they depend on. -/
theorem prior_wf : WellFounded Prior := by
  classical
  let rank : I → WithBot Req := fun x ↦ if h : ∃ r, tag r = x then ↑h.choose else ⊥
  have hr (r : Req) : rank r.tag = r := by
    have h : ∃ s, tag s = r.tag := ⟨r, rfl⟩
    simp only [rank, dite_eq_left h, tag_inj h.choose_spec]
  refine (InvImage.wf rank wellFounded_lt).mono ?_
  rintro x _ ⟨r, rfl, hx⟩
  change rank x < rank r.tag
  rw [hr]
  by_cases h : ∃ s, tag s = x
  · obtain ⟨s, rfl⟩ := h
    rw [hr, WithBot.coe_lt_coe]
    rcases lt_trichotomy s r with H | H | H
    · exact H
    · subst s
      exact (r.tag_spec.2.1 (.inr hx)).elim
    · exact ((s.tag_spec.2.2 r H).1 hx).elim
  · simp [rank, h]

/-- The sequences alternate in the construction. -/
def side (r : Req) (n : ℕ) : ℕ → D := if n % 2 = 0 then r.left else r.right

/-- Geometric bounds on panel heights. -/
def bound (n : ℕ) : ℝ := (1 / 2 : ℝ) ^ n

/-- The panel bounds are positive. -/
theorem bound_pos (n : ℕ) : 0 < bound n := by unfold bound; positivity

/-- No panel needs heights above one. -/
theorem bound_le (n : ℕ) : bound n ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

/-- The panel bounds converge to zero. -/
theorem bound_zero : Tendsto bound atTop (𝓝 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

private theorem approach (r : Req) (n : ℕ) (x : I) (hx : x < r.tag) :
    ∃ d ∈ range (r.side n), x < d.1 ∧ d.1 < r.tag ∧ (place r.kind d).2 < bound (n + 1) := by
  have hn : (𝓝[r.target ∩ Iio r.tag] r.tag).NeBot :=
    ⟨fun h ↦ r.tag_spec.2.1 (.inl (.inl ⟨r.tag_spec.1, h⟩))⟩
  obtain ⟨y, ⟨hy, hyt⟩, hxy⟩ := Filter.nonempty_of_mem (f := 𝓝[r.target ∩ Iio r.tag] r.tag)
    (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds hx)))
  have hy' : y ∈ trace r.kind (range (r.side n)) := by
    unfold side
    split
    · exact hy.1
    · exact hy.2
  obtain ⟨_, ⟨hl, hh⟩, d, hd, rfl⟩ := mem_closure_iff.mp hy'
    (Ioo x r.tag ×ˢ Iio (bound (n + 1))) (isOpen_Ioo.prod isOpen_Iio)
      ⟨⟨hxy, hyt⟩, bound_pos _⟩
  exact ⟨d, hd, hl.1, hl.2, hh⟩

/-- A sequence of interpolation data approaching the tag strictly from the left. -/
structure Witness (r : Req) where
  /-- Points of interpolation. -/
  d : ℕ → D
  /-- Membership in the prescribed sequence. -/
  mem : ∀ n, d n ∈ range (r.side n)
  /-- Increasing abscissae. -/
  inc : StrictMono (fun n ↦ (d n).1)
  /-- Every abscissa lies below the tag. -/
  lt : ∀ n, (d n).1 < r.tag
  /-- Abscissae approach the tag. -/
  lim : Tendsto (fun n ↦ (d n).1) atTop (𝓝 r.tag)
  /-- Upper points approach the axis quickly. -/
  height : ∀ n, (place r.kind (d n)).2 < bound (n + 1)

/-- The sequences can be thinned to satisfy the interpolation bounds. -/
theorem witness_exists (r : Req) : Nonempty (Witness r) := by
  obtain ⟨u, -, hu, ht⟩ := exists_seq_strictMono_tendsto r.tag
  choose f hf h using r.approach
  let g : ℕ → {d : D // d.1 < r.tag} := Nat.rec
    ⟨f 0 _ (hu 0), (h 0 _ (hu 0)).2.1⟩
    (fun n p ↦ ⟨f (n + 1) _ (max_lt (hu (n + 1)) p.property),
      (h (n + 1) _ (max_lt (hu (n + 1)) p.property)).2.1⟩)
  have hg (n) : u n < (g n).val.1 ∧ (g n).val ∈ range (r.side n) ∧
      (place r.kind (g n).val).2 < bound (n + 1) := by
    cases n with
    | zero => exact ⟨(h _ _ (hu 0)).1, hf _ _ (hu 0), (h _ _ (hu 0)).2.2⟩
    | succ n =>
      have hh := h (n + 1) _ (max_lt (hu (n + 1)) (g n).property)
      exact ⟨(le_max_left _ _).trans_lt hh.1, hf _ _ _, hh.2.2⟩
  refine ⟨fun n ↦ (g n).val, fun n ↦ (hg n).2.1, strictMono_nat_of_lt_succ ?_,
    fun n ↦ (g n).property, tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds
      (fun n ↦ (hg n).1.le) (fun n ↦ (g n).property.le), fun n ↦ (hg n).2.2⟩
  exact fun n ↦ (le_max_right _ _).trans_lt (h (n + 1) _
    (max_lt (hu (n + 1)) (g n).property)).1

/-- Each chosen point depends on an earlier chart. -/
theorem Witness.prior {r : Req} (w : Witness r) (n : ℕ) : Prior (w.d n).1 r.tag := by
  refine ⟨r, rfl, ?_⟩
  obtain ⟨m, hm⟩ := w.mem n
  unfold side at hm
  rw [← hm]
  split
  · exact .inl ⟨m, rfl⟩
  · exact .inr ⟨m, rfl⟩

end Req

end TopologyByExample.RudinManifold
