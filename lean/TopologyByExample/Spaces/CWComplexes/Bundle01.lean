/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.Algebra.Projectivization
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.LeftRightNhds
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Polish.Bundle01

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.RudinManifoldBooking
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RudinManifoldPanel
section _Consolidated_002

/-!
# Rudin’s manifold and interpolation between vertical strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


/-- A vertical parametrisation at each abscissa. True indicates a lower fibre. -/
abbrev Panel := I → Bool × (I → I)

namespace Panel

/-- Height after collapsing lower fibres to the axis. -/
def level (p : Panel) (x y : I) : ℝ := if (p x).1 then 0 else ((p x).2 y).val

/-- The lower support. -/
def supp (p : Panel) : Set I := {x | (p x).1 = true}

/-- Regularity required of all intermediate parametrisations. -/
structure Good (p : Panel) : Prop where
  /-- No vertical folding. -/
  mono : ∀ x, StrictMono (p x).2
  /-- Only countably many fibres are lower. -/
  small : (supp p).Countable
  /-- The collapsed height is jointly continuous. -/
  cont : Continuous (fun d : D ↦ level p d.1 d.2)
  /-- Entire fibres shrink towards every lower abscissa. -/
  thin : ∀ x ∈ supp p, ∀ ε : ℝ, 0 < ε → ∀ᶠ t in 𝓝 x, ∀ y, level p t y < ε

/-- Collapsed heights are nonnegative. -/
theorem level_nonneg (p : Panel) (x y : I) : 0 ≤ level p x y := by
  unfold level
  split
  · exact le_rfl
  · exact ((p x).2 y).property.1.le

/-- Collapsed heights are strictly below one. -/
theorem level_lt (p : Panel) (x y : I) : level p x y < 1 := by
  unfold level
  split
  · exact zero_lt_one
  · exact ((p x).2 y).property.2

/-- Upper fibres have strictly positive height. -/
theorem level_pos {p : Panel} {x : I} (h : (p x).1 = false) (y : I) :
    0 < level p x y := by
  simpa [level, h] using ((p x).2 y).property.1

variable {p q : Panel} {a b : I}

/-- Affine interpolation of two heights. -/
def mix (a b x : I) (u v : ℝ) : ℝ :=
  ((b.val - x.val) * u + (x.val - a.val) * v) / (b.val - a.val)

/-- Interpolation preserves strict bounds. -/
theorem mix_between {x : I} {u v l r : ℝ} (hx : a < x) (hy : x < b)
    (hu : l < u ∧ u < r) (hv : l < v ∧ v < r) :
    l < mix a b x u v ∧ mix a b x u v < r := by
  have h₁ : 0 < b.val - x.val := sub_pos.mpr hy
  have h₂ : 0 < x.val - a.val := sub_pos.mpr hx
  have h₃ : 0 < b.val - a.val := sub_pos.mpr (hx.trans hy)
  unfold mix
  constructor
  · rw [lt_div_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.1 h₁, mul_lt_mul_of_pos_left hv.1 h₂]
  · rw [div_lt_iff₀ h₃]
    nlinarith [mul_lt_mul_of_pos_left hu.2 h₁, mul_lt_mul_of_pos_left hv.2 h₂]

/-- Keep the left parametrisation through the first cut and the right one
from the second cut, filling the intervening gap by linear interpolation. -/
def splice (p q : Panel) (a b : I) : Panel := fun x ↦
  if hx : x ≤ a then p x else if hy : b ≤ x then q x else
    (false, fun y ↦ ⟨mix a b x ((p a).2 y).val ((q b).2 y).val,
      mix_between (lt_of_not_ge hx) (lt_of_not_ge hy) ((p a).2 y).property
        ((q b).2 y).property⟩)

/-- The left panel remains unchanged up to the first cut. -/
theorem splice_left {x : I} (h : x ≤ a) : splice p q a b x = p x := by
  simp [splice, h]

/-- The right panel remains unchanged from the second cut onwards. -/
theorem splice_right (hab : a < b) {x : I} (h : b ≤ x) : splice p q a b x = q x := by
  simp [splice, (hab.trans_le h).not_ge, h]

/-- The only lower points after splicing occur strictly inside the retained parts. -/
theorem splice_lower (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x : I} (hx : x ∈ supp (splice p q a b)) :
    x < a ∧ x ∈ supp p ∨ b < x ∧ x ∈ supp q := by
  change (splice p q a b x).1 = true at hx
  unfold splice at hx
  split at hx
  · rename_i h
    exact .inl ⟨h.lt_of_ne (by rintro rfl; simp [ha] at hx), hx⟩
  split at hx
  · rename_i h
    exact .inr ⟨h.lt_of_ne (by rintro rfl; simp [hb] at hx), hx⟩
  · contradiction

private theorem splice_formula (ha : (p a).1 = false) (hb : (q b).1 = false) (x y : I) :
    level (splice p q a b) x y =
      if x ≤ a then level p x y else if b ≤ x then level q x y else
        mix a b x (level p a y) (level q b y) := by
  unfold level splice
  split
  · rfl
  split
  · rfl
  · simp [ha, hb]

/-- A common strict upper bound at the cuts holds throughout the gap. -/
theorem splice_bound (ha : (p a).1 = false) (hb : (q b).1 = false)
    {x y : I} {ε : ℝ} (hx : a ≤ x) (hy : x ≤ b)
    (hu : level p a y < ε) (hv : level q b y < ε) :
    level (splice p q a b) x y < ε := by
  rw [splice_formula ha hb]
  split
  · rename_i h
    rwa [h.antisymm hx]
  split
  · rename_i h
    rwa [hy.antisymm h]
  · rename_i h₁ h₂
    exact (mix_between (lt_of_not_ge h₁) (lt_of_not_ge h₂)
      ⟨level_pos ha _, hu⟩ ⟨level_pos hb _, hv⟩).2

/-- Splicing at upper fibres preserves regularity. -/
theorem Good.splice_good (hp : Good p) (hq : Good q) (hab : a < b)
    (ha : (p a).1 = false) (hb : (q b).1 = false) : Good (splice p q a b) where
  mono x := by
    unfold splice
    split
    · exact hp.mono x
    split
    · exact hq.mono x
    rename_i h₁ h₂
    intro y z hy
    have h₃ : 0 < b.val - a.val := sub_pos.mpr hab
    exact div_lt_div_of_pos_right (add_lt_add
      (mul_lt_mul_of_pos_left (show ((p a).2 y).val < ((p a).2 z).val from hp.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₂)))
      (mul_lt_mul_of_pos_left (show ((q b).2 y).val < ((q b).2 z).val from hq.mono _ hy)
        (sub_pos.mpr (lt_of_not_ge h₁)))) h₃
  small := (hp.small.union hq.small).mono fun _ hx ↦
    (splice_lower ha hb hx).imp And.right And.right
  cont := by
    have hn : b.val - a.val ≠ 0 := (sub_pos.mpr (show a.val < b.val from hab)).ne'
    have hc : Continuous (fun d : D ↦ mix a b d.1 (level p a d.2) (level q b d.2)) := by
      have hl : Continuous (fun d : D ↦ level p a d.2) :=
        hp.cont.comp (continuous_const.prodMk continuous_snd)
      have hr : Continuous (fun d : D ↦ level q b d.2) :=
        hq.cont.comp (continuous_const.prodMk continuous_snd)
      unfold mix
      fun_prop
    simp_rw [splice_formula ha hb]
    refine hp.cont.if_le (hq.cont.if_le hc continuous_const continuous_fst ?_)
      continuous_fst continuous_const ?_
    · intro d hd
      simp [mix, ← hd, hn, mul_div_cancel_left₀]
    · intro d hd
      simp [hd, hab.not_ge, mix, hn, mul_div_cancel_left₀]
  thin x hx ε hε := by
    rcases splice_lower ha hb hx with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · filter_upwards [gt_mem_nhds hl, hp.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_left (le_of_lt ht)] using hh'
    · filter_upwards [lt_mem_nhds hr, hq.thin x hh ε hε] with t ht hh'
      simpa only [level, splice_right hab (le_of_lt ht)] using hh'

/-- Every nonempty horizontal interval admits an upper fibre. -/
theorem Good.gap (hp : Good p) (hab : a < b) :
    ∃ x ∈ Ioo a b, (p x).1 = false := by
  by_contra! h
  have hc : (Ioo a.val b.val).Countable := by
    refine (hp.small.image Subtype.val).mono ?_
    intro t ht
    let x : I := ⟨t, a.property.1.trans ht.1, ht.2.trans b.property.2⟩
    exact ⟨x, Bool.eq_true_of_not_eq_false (h x ⟨ht.1, ht.2⟩), rfl⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Ioo_real hab] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- The default chart, also used to the right of every new abscissa. -/
def basic (a : I) : Panel := fun x ↦
  if h : x = a then (true, id) else
    (false, fun y ↦ ⟨|x.val - a.val| * ((y.val + 1) / 2), by
      have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
        (fun he ↦ h (Subtype.ext he)))
      have hl : |x.val - a.val| < 1 := abs_lt.mpr (by
        constructor <;> linarith [x.property.1, x.property.2, a.property.1, a.property.2])
      have h₀ := y.property.1
      constructor
      · positivity
      · exact (mul_lt_of_lt_one_right hn (by linarith [y.property.2])).trans hl⟩)

/-- The default chart has the required central fibre. -/
theorem basic_at (a : I) : basic a a = (true, id) := by simp [basic]

/-- The same formula for collapsed height works across the central fibre. -/
theorem basic_level (a x y : I) : level (basic a) x y = |x.val - a.val| * ((y.val + 1) / 2) := by
  by_cases h : x = a
  · simp [h, level, basic_at]
  · simp [level, basic, h]

/-- The default chart is regular. -/
theorem basic_good (a : I) : Good (basic a) where
  mono x := by
    unfold basic
    split
    · exact strictMono_id
    rename_i h
    intro y z hy
    have hn : 0 < |x.val - a.val| := abs_pos.mpr (sub_ne_zero.mpr
      (fun he ↦ h (Subtype.ext he)))
    exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right
      (add_lt_add_left (show y.val < z.val from hy) _) (by norm_num)) hn
  small := (countable_singleton a).mono fun x hx ↦ by
    by_contra hn
    simp [supp, basic, show x ≠ a from hn] at hx
  cont := by
    simp_rw [basic_level]
    fun_prop
  thin x hx ε hε := by
    have he : x = a := by
      by_contra hn
      simp [supp, basic, hn] at hx
    subst x
    filter_upwards [Metric.ball_mem_nhds a hε] with t ht
    intro y
    rw [basic_level]
    exact (mul_le_of_le_one_right (abs_nonneg _) (by linarith [y.property.2])).trans_lt
      (by simpa [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] using ht)

/-- Linear rescaling on each half of the interval. -/
def tilt (v y : I) : I :=
  if h : y.val ≤ 1 / 2 then ⟨2 * y.val * v.val, by
    have H := v.property.1
    have K := y.property.1
    exact ⟨by positivity, by nlinarith [v.property.2]⟩⟩
  else ⟨1 - 2 * (1 - y.val) * (1 - v.val), by
    have H := v.property.1
    have K := v.property.2
    have L := y.property.2
    constructor <;> nlinarith⟩

/-- Both linear pieces increase strictly and meet at the midpoint. -/
theorem tilt_strict (v : I) : StrictMono (tilt v) := by
  intro y z h
  change y.val < z.val at h
  change (tilt v y).val < (tilt v z).val
  have H := v.property.1
  have K := v.property.2
  unfold tilt
  split_ifs <;> dsimp <;> nlinarith

/-- The two linear pieces cover the entire interval. -/
theorem tilt_surj (v : I) : Function.Surjective (tilt v) := by
  intro z
  have H := v.property.1
  have K := v.property.2
  have H' := z.property.1
  have K' := z.property.2
  by_cases h : z.val ≤ v.val
  · have hp : 0 < 2 * v.val := by positivity
    have hl : z.val / (2 * v.val) ≤ 1 / 2 := (div_le_iff₀ hp).mpr (by linarith)
    refine ⟨⟨_, div_pos H' hp, hl.trans_lt (by norm_num)⟩, Subtype.ext ?_⟩
    simp only [tilt, dite_eq_left hl]
    field_simp
  · have hp : 0 < 2 * (1 - v.val) := by linarith
    have hl : (1 - z.val) / (2 * (1 - v.val)) < 1 / 2 :=
      (div_lt_iff₀ hp).mpr (by linarith)
    have h₁ : 0 < (1 - z.val) / (2 * (1 - v.val)) := div_pos (by linarith) hp
    have h₂ : ¬ 1 - (1 - z.val) / (2 * (1 - v.val)) ≤ 1 / 2 := by linarith
    refine ⟨⟨1 - (1 - z.val) / (2 * (1 - v.val)), by constructor <;> linarith⟩,
      Subtype.ext ?_⟩
    simp only [tilt, dite_eq_right h₂]
    have hh : 0 < 1 - v.val := by linarith
    field_simp
    ring

/-- A piecewise linear change of parameter sending the midpoint to a given height. -/
def changeHeight (v : I) : I ≃o I :=
  StrictMono.orderIsoOfSurjective _ (tilt_strict v) (tilt_surj v)

/-- The indicated height is attained at the midpoint. -/
theorem changeHeight_mid (v : I) : changeHeight v mid = v := by
  change tilt v mid = v
  exact Subtype.ext (by simp [tilt, mid])

/-- Reparametrisation along the fibres. -/
def reparam (p : Panel) (e : I ≃o I) : Panel := fun x ↦ ((p x).1, (p x).2 ∘ e)

/-- A fixed vertical coordinate change preserves regularity. -/
theorem Good.reparam_good (hp : Good p) (e : I ≃o I) : Good (reparam p e) where
  mono x := (hp.mono x).comp e.strictMono
  small := hp.small
  cont := hp.cont.comp (continuous_fst.prodMk (e.continuous.comp continuous_snd))
  thin x hx ε he := (hp.thin x hx ε he).mono fun _ h y ↦ h (e y)

end Panel

end TopologyByExample.RudinManifold

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RudinManifoldStrips
section _Consolidated_003

/-!
# Rudin’s manifold and accumulation of strips

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- Strips converge to the distinguished abscissa from below. Their horizontal
gaps have upper fibres at both ends. -/
structure Strips (a : I) where
  /-- Parametrisations on successive strips. -/
  p : ℕ → Panel
  /-- Left cuts. The first strip extends indefinitely to the left. -/
  l : ℕ → I
  /-- Right cuts. -/
  r : ℕ → I
  /-- Each panel is regular. -/
  good : ∀ n, Good (p n)
  /-- Strips may be single fibres. -/
  width : ∀ n, l n ≤ r n
  /-- Consecutive strips are separated. -/
  gap : ∀ n, r n < l (n + 1)
  /-- Each strip lies below the limit. -/
  lt : ∀ n, r n < a
  /-- Accumulation at the distinguished abscissa. -/
  lim : Tendsto r atTop (𝓝 a)
  /-- The left endpoint is an upper fibre. -/
  left : ∀ n, (p n (l n)).1 = false
  /-- The right endpoint is an upper fibre. -/
  right : ∀ n, (p n (r n)).1 = false
  /-- All heights on a strip obey a geometric upper bound. -/
  size : ∀ n, ∀ x ∈ Icc (l n) (r n), ∀ y, level (p n) x y < bound n

namespace Strips

variable {a : I} (s : Strips a)

/-- The first strips glued by interpolating on each gap. -/
def stage : ℕ → Panel
  | 0 => s.p 0
  | n + 1 => splice (stage n) (s.p (n + 1)) (s.r n) (s.l (n + 1))

/-- Every finite gluing ends with the last specified panel. -/
theorem stage_last (n : ℕ) {x : I} (hx : s.l n ≤ x) : s.stage n x = s.p n x := by
  cases n with
  | zero => rfl
  | succ n => exact splice_right (s.gap n) hx

/-- The last cut of a finite gluing lies in the upper square. -/
theorem stage_upper (n : ℕ) : (s.stage n (s.r n)).1 = false := by
  rw [s.stage_last n (s.width n)]
  exact s.right n

/-- Regularity holds at every finite stage. -/
theorem stage_good (n : ℕ) : Good (s.stage n) := by
  induction n with
  | zero => exact s.good 0
  | succ n ih =>
    exact ih.splice_good (s.good (n + 1)) (s.gap n) (s.stage_upper n) (s.left _)

/-- Every lower fibre has a neighbourhood inherited from a single panel. -/
theorem stage_lower (n : ℕ) {x : I} (h : x ∈ supp (s.stage n)) :
    ∃ i, x ∈ supp (s.p i) ∧ s.stage n =ᶠ[𝓝 x] s.p i := by
  induction n with
  | zero => exact ⟨0, h, EventuallyEq.rfl⟩
  | succ n ih =>
    rcases splice_lower (s.stage_upper n) (s.left (n + 1)) h with ⟨hl, hh⟩ | ⟨hr, hh⟩
    · obtain ⟨i, hi, he⟩ := ih hh
      refine ⟨i, hi, EventuallyEq.trans ?_ he⟩
      filter_upwards [gt_mem_nhds hl] with t ht
      exact splice_left (le_of_lt ht)
    · refine ⟨n + 1, hh, ?_⟩
      filter_upwards [lt_mem_nhds hr] with t ht
      exact splice_right (s.gap n) (le_of_lt ht)

/-- The right cuts are strictly increasing. -/
theorem inc : StrictMono s.r := strictMono_nat_of_lt_succ fun n ↦
  (s.gap n).trans_le (s.width _)

/-- Adding strips leaves the region up to the last cut unchanged. -/
theorem stable {x : I} {m n : ℕ} (h : m ≤ n) (hx : x ≤ s.r m) :
    s.stage n x = s.stage m x := by
  induction n, h using Nat.le_induction with
  | base => rfl
  | succ n h ih =>
    rw [stage, splice_left (hx.trans (s.inc.monotone h)), ih]

/-- Every point below the limit is eventually passed by the cuts. -/
theorem reaches {x : I} (hx : x < a) : ∃ n, x < s.r n :=
  (s.lim.eventually (lt_mem_nhds hx)).exists

/-- The resulting chart, extended by the default formula at and above the limit. -/
def assemble : Panel := fun x ↦
  if h : x < a then s.stage (s.reaches h).choose x else basic a x

/-- The limit fibre is mapped onto the entire lower fibre. -/
theorem anchor : s.assemble a = (true, id) := by simp [assemble, basic_at]

/-- Below a right cut the final parametrisation equals that finite gluing. -/
theorem assemble_stage {x : I} {n : ℕ} (hx : x ≤ s.r n) :
    s.assemble x = s.stage n x := by
  have h := hx.trans_lt (s.lt n)
  rw [assemble, dite_eq_left h]
  have h' := (s.reaches h).choose_spec
  rcases le_total n (s.reaches h).choose with hn | hn
  · exact s.stable hn hx
  · exact (s.stable hn h'.le).symm

/-- The parametrisation on each strip is the prescribed panel. -/
theorem assemble_strip {x : I} {n : ℕ} (hx : x ∈ Icc (s.l n) (s.r n)) :
    s.assemble x = s.p n x :=
  (s.assemble_stage hx.2).trans (s.stage_last n hx.1)

/-- Strictly below the limit only finitely many stages matter locally. -/
theorem assemble_below {x : I} (hx : x < a) :
    ∃ n, s.assemble =ᶠ[𝓝 x] s.stage n := by
  obtain ⟨n, hn⟩ := s.reaches hx
  refine ⟨n, ?_⟩
  filter_upwards [gt_mem_nhds hn] with t ht
  exact s.assemble_stage (le_of_lt ht)

/-- Above the limit the default formula holds locally. -/
theorem assemble_above {x : I} (hx : a < x) :
    s.assemble =ᶠ[𝓝 x] basic a := by
  filter_upwards [lt_mem_nhds hx] with t ht
  simp [assemble, (show a < t from ht).not_gt]

/-- Each noncentral lower fibre locally comes from one of the panels. -/
theorem lower {x : I} (hx : x ∈ supp s.assemble) (hne : x ≠ a) :
    ∃ n, x ∈ supp (s.p n) ∧ s.assemble =ᶠ[𝓝 x] s.p n := by
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨n, hn⟩ := s.assemble_below h
    change (s.assemble x).1 = true at hx
    rw [hn.eq_of_nhds] at hx
    obtain ⟨i, hi, he⟩ := s.stage_lower n hx
    exact ⟨i, hi, hn.trans he⟩
  · simp [supp, (s.assemble_above h).eq_of_nhds, basic, hne] at hx

private theorem stage_bound {ε : ℝ} {N : ℕ} (h : ∀ n ≥ N, bound n < ε)
    {x : I} (hx : s.r N < x) (n : ℕ) (hn : x ≤ s.r n) (y : I) :
    level (s.stage n) x y < ε := by
  induction n with
  | zero => exact (hx.not_ge (hn.trans (s.inc.monotone (Nat.zero_le _)))).elim
  | succ n ih =>
    have hi : N ≤ n := Nat.le_of_lt_succ (s.inc.lt_iff_lt.mp (hx.trans_le hn))
    rcases le_total x (s.r n) with hl | hl
    · simpa only [level, stage, splice_left hl] using ih hl
    rcases le_total (s.l (n + 1)) x with hr | hr
    · unfold level
      rw [s.stage_last _ hr]
      exact (s.size _ _ ⟨hr, hn⟩ y).trans (h _ (Nat.le.step hi))
    apply splice_bound (s.stage_upper n) (s.left (n + 1)) hl hr
    · unfold level
      rw [s.stage_last _ (s.width n)]
      exact (s.size _ _ ⟨s.width n, le_rfl⟩ y).trans (h _ hi)
    · exact (s.size _ _ ⟨le_rfl, s.width _⟩ y).trans (h _ (Nat.le.step hi))

/-- All collapsed heights tend uniformly to zero at the limit. -/
theorem small_near (ε : ℝ) (he : 0 < ε) :
    ∀ᶠ x in 𝓝 a, ∀ y, level s.assemble x y < ε := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (bound_zero.eventually (gt_mem_nhds he))
  filter_upwards [lt_mem_nhds (s.lt N), (basic_good a).thin a
    (show (basic a a).1 = true by rw [basic_at]) ε he] with x hx hb
  intro y
  by_cases h : x < a
  · obtain ⟨n, hn⟩ := s.reaches h
    unfold level
    rw [s.assemble_stage hn.le]
    exact s.stage_bound hN hx n hn.le y
  · simpa only [level, assemble, dite_eq_right h] using hb y

/-- The infinite gluing preserves regularity. -/
theorem assemble_good : Good s.assemble where
  mono x := by
    unfold assemble
    split
    · exact (s.stage_good _).mono x
    · exact (basic_good a).mono x
  small := by
    refine ((countable_iUnion fun n ↦ (s.good n).small).insert a).mono ?_
    intro x hx
    by_cases h : x = a
    · exact .inl h
    obtain ⟨n, hn, -⟩ := s.lower hx h
    exact .inr (mem_iUnion.mpr ⟨n, hn⟩)
  cont := by
    rw [continuous_iff_continuousAt]
    intro d
    by_cases h : d.1 = a
    · rw [ContinuousAt, show level s.assemble d.1 d.2 = 0 by simp [level, h, s.anchor]]
      refine tendsto_order.2 ⟨fun b hb ↦ Eventually.of_forall fun x ↦
        hb.trans_le (level_nonneg _ _ _), fun b hb ↦ ?_⟩
      have ht : Tendsto Prod.fst (𝓝 d) (𝓝 a) := h ▸ continuous_fst.continuousAt
      exact (ht.eventually (s.small_near b hb)).mono fun x hx ↦ hx x.2
    have hg : ∃ p, Good p ∧ s.assemble =ᶠ[𝓝 d.1] p := by
      rcases lt_or_gt_of_ne h with hl | hr
      · obtain ⟨n, hn⟩ := s.assemble_below hl
        exact ⟨_, s.stage_good n, hn⟩
      · exact ⟨_, basic_good a, s.assemble_above hr⟩
    obtain ⟨p, hp, he⟩ := hg
    apply hp.cont.continuousAt.congr
    filter_upwards [(continuous_fst.tendsto d).eventually he] with x hx
    simp only [level, hx]
  thin x hx ε he := by
    by_cases h : x = a
    · subst x
      exact s.small_near ε he
    obtain ⟨n, hn, hh⟩ := s.lower hx h
    filter_upwards [(s.good n).thin x hn ε he, hh] with t ht heq
    simpa only [level, heq] using ht

end Strips

end TopologyByExample.RudinManifold

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.RudinManifoldCharts
section _Consolidated_004

/-!
# The recursive charts of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- The inductively available data at a single abscissa. -/
structure Chart (a : I) where
  /-- The family of vertical parametrisations. -/
  p : Panel
  /-- Regularity in the collapsed coordinates. -/
  good : Good p
  /-- At the centre, use the entire lower fibre with unchanged coordinate. -/
  anchor : p a = (true, id)

/-- A chart honours a requirement if the prescribed points are hit at the midpoint. -/
def Hits (p : Panel) (r : Req) : Prop :=
  ∃ w : Witness r, ∀ n, (p (w.d n).1).1 = r.kind ∧ (p (w.d n).1).2 mid = (w.d n).2

/-- The local parametrisation is inherited through a vertical order isomorphism. -/
def Inherits (p q : Panel) (x : I) : Prop :=
  ∃ e : I ≃o I, p =ᶠ[𝓝 x] reparam q e

/-- Changes of vertical coordinate compose on a common neighbourhood. -/
theorem Inherits.trans {p q s : Panel} {x : I} (h : Inherits p q x) (h' : Inherits q s x) :
    Inherits p s x := by
  obtain ⟨e, he⟩ := h
  obtain ⟨f, hf⟩ := h'
  refine ⟨e.trans f, ?_⟩
  filter_upwards [he, hf] with t ht ht'
  rw [ht]
  unfold reparam
  rw [ht']
  rfl

private theorem upper_panel (v : I) (n : ℕ) (h : v.val < bound (n + 1)) :
    ∃ p : Panel, Good p ∧ (∀ x, (p x).1 = false ∧ (p x).2 mid = v) ∧
      ∀ x y, level p x y < bound n := by
  have hh : bound (n + 1) = bound n * (1 / 2) := pow_succ _ _
  have hv := v.property.1
  have hm (y : I) : 0 < v.val * (y.val + 1 / 2) ∧ v.val * (y.val + 1 / 2) < bound n := by
    have hy := y.property.1
    exact ⟨by positivity, by nlinarith [y.property.2]⟩
  let g : I → I := fun y ↦ ⟨_, (hm y).1, (hm y).2.trans_le (bound_le n)⟩
  let p : Panel := fun _ ↦ (false, g)
  refine ⟨p, ?_, fun _ ↦ ⟨rfl, Subtype.ext (by norm_num [p, g, mid])⟩, fun _ y ↦ (hm y).2⟩
  refine ⟨fun _ y z hy ↦ mul_lt_mul_of_pos_left
    (add_lt_add_left (show y.val < z.val from hy) _) hv, ?_, ?_, ?_⟩
  · simp [supp, p]
  · simp only [level, p, g, Bool.false_eq_true, ↓reduceIte]
    fun_prop
  · simp [supp, p]


private theorem lower_strips {r : Req} (w : Witness r) (c : ∀ n, Chart (w.d n).1) :
    ∃ s : Strips r.tag, ∀ n, (w.d n).1 ∈ Icc (s.l n) (s.r n) ∧
      s.p n = reparam (c n).p (changeHeight (w.d n).2) := by
  let z (n : ℕ) := (w.d n).1
  let p (n : ℕ) := reparam (c n).p (changeHeight (w.d n).2)
  have good (n) : Good (p n) := (c n).good.reparam_good _
  have small (n) : {t | ∀ y, level (p n) t y < bound n} ∈ 𝓝 (z n) := by
    apply (good n).thin _ _ _ (bound_pos n)
    simp [supp, p, z, reparam, (c n).anchor]
  choose u v hu hv using fun n ↦ mem_nhds_iff_exists_Ioo_subset.mp (small n)
  have hz (n : ℕ) : z n < z (n + 1) := w.inc (Nat.lt_succ_self n)
  choose b hb hb' using fun n ↦ (good n).gap (lt_min (hu n).2 (hz n))
  have hb₁ (n) : z n < b n := (hb n).1
  have hb₂ (n) : b n < z (n + 1) := (hb n).2.trans_le (min_le_right _ _)
  have ex (n : ℕ) :
      ∃ a ∈ Ioo (u n) (z n), (p n a).1 = false ∧ ∀ m, n = m + 1 → b m < a := by
    cases n with
    | zero =>
      obtain ⟨a, ha, ha'⟩ := (good 0).gap (hu 0).1
      exact ⟨a, ha, ha', by simp⟩
    | succ n =>
      obtain ⟨a, ha, ha'⟩ := (good (n + 1)).gap (max_lt (hu (n + 1)).1 (hb₂ n))
      refine ⟨a, ⟨(le_max_left _ _).trans_lt ha.1, ha.2⟩, ha', fun m hm ↦ ?_⟩
      cases Nat.succ.inj hm
      exact (le_max_right _ _).trans_lt ha.1
  choose a ha ha' hg using ex
  have hlim : Tendsto b atTop (𝓝 r.tag) := tendsto_of_tendsto_of_tendsto_of_le_of_le
    w.lim tendsto_const_nhds (fun n ↦ (hb₁ n).le) (fun n ↦ ((hb₂ n).trans (w.lt _)).le)
  have hs (n) (x) (hx : x ∈ Icc (a n) (b n)) (y) : level (p n) x y < bound n :=
    hv n ⟨(ha n).1.trans_le hx.1,
      hx.2.trans_lt ((hb n).2.trans_le (min_le_left _ _))⟩ y
  exact ⟨⟨p, a, b, good, fun n ↦ ((ha n).2.trans (hb₁ n)).le,
    fun n ↦ hg _ n rfl, fun n ↦ (hb₂ n).trans (w.lt _), hlim, ha', hb', hs⟩,
    fun n ↦ ⟨⟨(ha n).2.le, (hb₁ n).le⟩, rfl⟩⟩

/-- The successor step of the chart construction. -/
theorem next_chart (a : I) (old : ∀ b, Prior b a → Chart b) :
    ∃ c : Chart a, (∀ r : Req, r.tag = a → Hits c.p r) ∧
      ∀ x ∈ supp c.p, x ≠ a → ∃ b, ∃ h : Prior b a, Inherits c.p (old b h).p x := by
  by_cases h : ∃ r, tag r = a
  · obtain ⟨r, rfl⟩ := h
    obtain ⟨w⟩ := witness_exists r
    suffices ∃ c : Chart r.tag, Hits c.p r ∧ ∀ x ∈ supp c.p, x ≠ r.tag →
        ∃ b, ∃ h : Prior b r.tag, Inherits c.p (old b h).p x by
      obtain ⟨c, hc, ht⟩ := this
      exact ⟨c, fun s hs ↦ (tag_inj hs).symm ▸ hc, ht⟩
    cases hk : r.kind with
    | false =>
      have h₁ (n) : (w.d n).2.val < bound (n + 1) := by
        simpa [place, hk] using w.height n
      choose p hp he hh using fun n ↦ upper_panel _ n (h₁ n)
      let z (n : ℕ) := (w.d n).1
      let s : Strips r.tag := ⟨p, z, z, hp, fun _ ↦ le_rfl, fun n ↦ w.inc (Nat.lt_succ_self n),
        w.lt, w.lim, fun _ ↦ (he _ _).1, fun _ ↦ (he _ _).1, fun n x _ ↦ hh n x⟩
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · have hz : s.assemble (w.d n).1 = p n (w.d n).1 :=
          s.assemble_strip (n := n) ⟨le_rfl, le_rfl⟩
        simp only [hz, hk]
        exact he _ _
      · intro x hx hn
        obtain ⟨n, hn, -⟩ := s.lower hx hn
        exact (Bool.false_ne_true ((he n x).1.symm.trans hn)).elim
    | true =>
      let c (n) := old _ (w.prior n)
      obtain ⟨s, hs⟩ := lower_strips w c
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · change (s.assemble _).1 = _ ∧ (s.assemble _).2 _ = _
        rw [s.assemble_strip (hs n).1, (hs n).2]
        simp [reparam, hk, (c n).anchor, changeHeight_mid]
      · intro x hx hn
        obtain ⟨n, -, he⟩ := s.lower hx hn
        rw [(hs n).2] at he
        exact ⟨_, w.prior n, _, he⟩
  · refine ⟨⟨basic a, basic_good a, basic_at a⟩, fun r hr ↦ (h ⟨r, hr⟩).elim, ?_⟩
    intro x hx hn
    change x ∈ supp (basic a) at hx
    simp [supp, basic, hn] at hx

/-- The charts of the manifold. -/
def chart : ∀ a, Chart a :=
  prior_wf.fix fun a old ↦ (next_chart a old).choose

private theorem chart_spec (a : I) :
    (∀ r : Req, r.tag = a → Hits (chart a).p r) ∧
    ∀ x ∈ supp (chart a).p, x ≠ a →
      ∃ b, ∃ _ : Prior b a, Inherits (chart a).p (chart b).p x := by
  have he : chart a = (next_chart a fun b _ ↦ chart b).choose := by
    rw [chart, WellFounded.fix_eq]
  rw [he]
  exact (next_chart a fun b _ ↦ chart b).choose_spec

/-- The stage tagged by a requirement fulfils it. -/
theorem hits (r : Req) : Hits (chart r.tag).p r := (chart_spec _).1 _ rfl

/-- At every lower fibre, the parametrisation agrees locally with the chart
centred there, up to a fixed vertical change of coordinate. -/
theorem inherits (a x : I) (h : x ∈ supp (chart a).p) :
    Inherits (chart a).p (chart x).p x := by
  induction a using prior_wf.induction with
  | h a ih =>
    by_cases he : x = a
    · subst x
      exact ⟨OrderIso.refl _, EventuallyEq.rfl⟩
    obtain ⟨b, hb, e⟩ := (chart_spec a).2 x h he
    apply e.trans
    apply ih b hb
    obtain ⟨f, hf⟩ := e
    change ((chart a).p x).1 = true at h
    rw [hf.eq_of_nhds] at h
    exact h

end TopologyByExample.RudinManifold

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.Sphere
section _Consolidated_005

/-!
# The sphere

The two-dimensional sphere `S² = {x ∈ ℝ³ : ‖x‖ = 1}`, as Mathlib's
`Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1`, with the subspace topology. It is a compact
metric space and a two-dimensional manifold, path connected and locally path connected, and
infinite.

Beyond its values on the grid, this file proves that the sphere is homeomorphic to the one-point
compactification of the plane `ℝ × ℝ`, that removing any two points from it leaves a connected
space (through stereographic projection), and hence that it is not homeomorphic to the circle.

## Main statements

* `TopologyByExample.Sphere.metrizableSpace`, `TopologyByExample.Sphere.compactSpace`,
  `TopologyByExample.Sphere.pathPreconnectedSpace`,
  `TopologyByExample.Sphere.locallyPathConnectedSpace`, `TopologyByExample.Sphere.not_finite`:
  the values.
* `TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph`: `OnePoint (ℝ × ℝ) ≃ₜ S²`.
* `TopologyByExample.Sphere.isPreconnected_compl_pair`: `S² ∖ {x, y}` is connected.
* `TopologyByExample.Sphere.isEmpty_homeomorph_circle`: `S²` is not homeomorphic to `S¹`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Sphere

/-- The two-dimensional sphere, the unit sphere of Euclidean `ℝ³`. -/
local notation "S²" => sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

/-! ### Values -/

/-- The sphere is metrizable. -/
theorem metrizableSpace : MetrizableSpace S² := inferInstance

/-- The sphere is compact. -/
theorem compactSpace : CompactSpace S² := inferInstance

/-- Euclidean `ℝ³` has rank greater than one. -/
theorem one_lt_rank : 1 < Module.rank ℝ (EuclideanSpace ℝ (Fin 3)) := by
  rw [← Module.finrank_eq_rank, finrank_euclideanSpace_fin]
  norm_num

/-- The sphere is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace S² :=
  isPathConnected_iff_pathConnectedSpace.1 (isPathConnected_sphere one_lt_rank 0 zero_le_one)

/-- Any two points of the sphere are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace S² :=
  haveI := pathConnectedSpace
  inferInstance

/-- The sphere is locally path connected: it is a manifold modelled on `ℝ²`. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace S² :=
  ChartedSpace.locallyPathConnectedSpace (EuclideanSpace ℝ (Fin 2)) S²

/-- The sphere is homeomorphic to the one-point compactification of the plane. -/
theorem nonempty_onePoint_plane_homeomorph : Nonempty (OnePoint (ℝ × ℝ) ≃ₜ S²) :=
  ⟨onePointEquivSphereOfFinrankEq (V := ℝ × ℝ) (ι := Fin 3) (by simp)⟩

/-- The sphere is infinite. -/
theorem infinite : Infinite S² := by
  obtain ⟨e⟩ := nonempty_onePoint_plane_homeomorph
  exact Infinite.of_injective (e ∘ OnePoint.some) (e.injective.comp OnePoint.coe_injective)

/-- The sphere is not finite. -/
theorem not_finite : ¬Finite S² := @Infinite.not_finite _ infinite

/-- The sphere has at least two points. -/
theorem nontrivial : Nontrivial S² :=
  haveI := infinite
  inferInstance

/-- The sphere is nonempty. -/
theorem nonempty : Nonempty S² :=
  haveI := infinite
  inferInstance

/-! ### Removing two points -/

/-- Removing any two points (or one) from the sphere leaves a connected space. -/
theorem isPreconnected_compl_pair (x y : S²) : IsPreconnected ({x, y}ᶜ : Set S²) := by
  have hv : ‖(x : EuclideanSpace ℝ (Fin 3))‖ = 1 := norm_eq_of_mem_sphere x
  set f := (stereographic hv).symm with hf_def
  have hfc : Continuous f := (isOpenEmbedding_stereographic_symm hv).continuous
  have hfi : Function.Injective f := (isOpenEmbedding_stereographic_symm hv).injective
  have hrange : range f = {x}ᶜ := range_stereographic_symm hv x.property
  have : Fact (Module.finrank ℝ (EuclideanSpace ℝ (Fin 3)) = 2 + 1) := ⟨by simp⟩
  have hrank : 1 < Module.rank ℝ (ℝ ∙ (x : EuclideanSpace ℝ (Fin 3)))ᗮ := by
    rw [← Module.finrank_eq_rank,
      Submodule.finrank_orthogonal_span_singleton (n := 2) (ne_zero_of_mem_unit_sphere x)]
    norm_num
  by_cases hy : y ∈ range f
  · obtain ⟨w, rfl⟩ := hy
    have : ({x, f w}ᶜ : Set S²) = f '' {w}ᶜ := by
      rw [image_compl_eq_range_sdiff_image hfi, image_singleton, hrange]
      ext z
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_sdiff]
      tauto
    rw [this]
    exact ((isPathConnected_compl_singleton_of_one_lt_rank hrank w).image hfc).isConnected
      |>.isPreconnected
  · have hyx : y = x := by simpa only [hrange, mem_compl_iff, mem_singleton_iff, not_not] using hy
    have : ({x, y}ᶜ : Set S²) = range f := by rw [hrange, hyx, pair_eq_singleton]
    rw [this, ← image_univ]
    exact (isPreconnected_univ.image f hfc.continuousOn)

/-- The sphere is not homeomorphic to the circle: removing two points disconnects the circle but
not the sphere. -/
theorem isEmpty_homeomorph_circle : IsEmpty (S² ≃ₜ Circle) := by
  refine ⟨fun h ↦ Circle.not_isPreconnected_compl_pair ?_⟩
  have : h '' ({h.symm 1, h.symm (-1)}ᶜ : Set S²) = {1, -1}ᶜ := by
    rw [h.image_compl, image_pair, h.apply_symm_apply, h.apply_symm_apply]
  rw [← this]
  exact (isPreconnected_compl_pair _ _).image h h.continuous.continuousOn

end TopologyByExample.Sphere

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.RealProjectivePlane
section _Consolidated_006

/-!
# The real projective plane

The real projective plane `ℝP²` is the space of lines through the origin of `ℝ³`: Mathlib's
projectivization `ℙ ℝ (EuclideanSpace ℝ (Fin 3))`, the quotient of the nonzero vectors by the
relation `v ~ a • v` (`a ≠ 0`), with the quotient topology.

## The embedding into matrices

The work is Hausdorffness. The map sending the line through `v` to the matrix `v vᵀ / ‖v‖²` of
orthogonal projection onto it is well defined, continuous and injective
(`TopologyByExample.RealProjectivePlane.injective_proj`). Since `ℝP²` is compact (a continuous
image of the sphere), this map is a closed embedding into the metrizable space of `3 × 3` real
matrices, so `ℝP²` is Hausdorff and metrizable.

## Main statements

* `TopologyByExample.RealProjectivePlane.compactSpace`, `.metrizableSpace`,
  `.pathPreconnectedSpace`, `.locallyPathConnectedSpace`, `.not_finite`: the values.
* `TopologyByExample.RealProjectivePlane.exists_isQuotientMap_sphere`: `ℝP²` is the quotient of the
  sphere `S²` by the antipodal identification `x ~ -x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample

/-- The real projective plane: the lines through the origin of Euclidean `ℝ³`, with the quotient
topology of the nonzero vectors. -/
abbrev RealProjectivePlane : Type := ℙ ℝ (EuclideanSpace ℝ (Fin 3))

namespace RealProjectivePlane

/-- Euclidean `ℝ³`. -/
local notation "E" => EuclideanSpace ℝ (Fin 3)

/-- The two-dimensional sphere, the unit sphere of Euclidean `ℝ³`. -/
local notation "S²" => sphere (0 : EuclideanSpace ℝ (Fin 3)) 1

/-! ### The projection matrix of a line -/

/-- The matrix `v vᵀ / ‖v‖²` of orthogonal projection onto the line through `v`, as a function
of two indices. -/
noncomputable def projMatrix (v : E) : Fin 3 → Fin 3 → ℝ := fun i j ↦ v i * v j / ‖v‖ ^ 2

/-- The projection matrix is continuous away from `0`. -/
theorem continuous_projMatrix : Continuous fun v : {v : E // v ≠ 0} ↦ projMatrix v.val := by
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  refine Continuous.div (by fun_prop) (by fun_prop) fun v ↦ ?_
  exact pow_ne_zero _ (norm_ne_zero_iff.2 v.property)

/-- The projection matrix of a nonzero multiple of `v` is that of `v`. -/
theorem projMatrix_smul (v : E) {a : ℝ} (ha : a ≠ 0) : projMatrix (a • v) = projMatrix v := by
  ext i j
  have h : ‖a • v‖ ^ 2 = a ^ 2 * ‖v‖ ^ 2 := by rw [norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
  by_cases hv : ‖v‖ = 0
  · simp [projMatrix, h, hv]
  · simp only [projMatrix, h, PiLp.smul_apply, smul_eq_mul]
    field_simp

/-- Nonzero vectors with the same projection matrix span the same line. -/
theorem exists_smul_eq_of_projMatrix_eq {v w : E} (hv : v ≠ 0) (hw : w ≠ 0)
    (h : projMatrix v = projMatrix w) : ∃ a : ℝ, a • w = v := by
  have hnv : ‖v‖ ^ 2 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.2 hv)
  have hnw : ‖w‖ ^ 2 ≠ 0 := pow_ne_zero _ (norm_ne_zero_iff.2 hw)
  have hij (i j : Fin 3) : v i * v j * ‖w‖ ^ 2 = w i * w j * ‖v‖ ^ 2 := by
    have := congrFun (congrFun h i) j
    simp only [projMatrix] at this
    field_simp at this
    linarith
  obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
    by_contra! H
    exact hv (PiLp.ext H)
  have hwi : w i ≠ 0 := by
    intro hwi
    have := hij i i
    rw [hwi] at this
    simp only [mul_zero, zero_mul] at this
    exact hi (by simpa [hnw] using this)
  refine ⟨v i / w i, PiLp.ext fun j ↦ ?_⟩
  simp only [PiLp.smul_apply, smul_eq_mul]
  have hne : v i * ‖w‖ ^ 2 ≠ 0 := mul_ne_zero hi hnw
  rw [div_mul_eq_mul_div, div_eq_iff hwi]
  refine mul_right_cancel₀ hne ?_
  linear_combination w j * hij i i - w i * hij i j

/-- The projection matrix of a line: `ℝP²` to `3 × 3` real matrices. -/
noncomputable def proj (p : RealProjectivePlane) : Fin 3 → Fin 3 → ℝ := projMatrix p.rep

/-- The projection matrix of the line through `v` is `v vᵀ / ‖v‖²`. -/
theorem proj_mk (v : E) (hv : v ≠ 0) : proj (Projectivization.mk ℝ v hv) = projMatrix v := by
  obtain ⟨a, ha⟩ := Projectivization.exists_smul_eq_mk_rep ℝ v hv
  rw [proj, ← ha, Units.smul_def, projMatrix_smul _ a.ne_zero]

/-- The projection matrix map is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine Projectivization.continuous_iff.2 ?_
  convert continuous_projMatrix using 1
  ext v : 1
  exact proj_mk v.val v.property

/-- The projection matrix map is injective: a line is determined by its projection matrix. -/
theorem injective_proj : Function.Injective proj := by
  intro p q h
  induction p using Projectivization.ind with | h v hv =>
  induction q using Projectivization.ind with | h w hw =>
  rw [proj_mk, proj_mk] at h
  exact (Projectivization.mk_eq_mk_iff' ℝ v w hv hw).2 (exists_smul_eq_of_projMatrix_eq hv hw h)

/-! ### The map from the sphere -/

/-- A point of the sphere is a nonzero vector. -/
theorem sphere_ne_zero (x : S²) : (x : E) ≠ 0 :=
  ne_zero_of_mem_unit_sphere x

/-- The map sending a point of the sphere to the line through it. -/
noncomputable def ofSphere (x : S²) : RealProjectivePlane :=
  Projectivization.mk ℝ (x : E) (sphere_ne_zero x)

/-- The map from the sphere is continuous. -/
theorem continuous_ofSphere : Continuous ofSphere :=
  Projectivization.continuous_mk continuous_subtypeVal sphere_ne_zero

/-- Every line through the origin meets the sphere. -/
theorem surjective_ofSphere : Function.Surjective ofSphere := by
  intro p
  induction p using Projectivization.ind with | h v hv =>
  have hn : ‖v‖ ≠ 0 := norm_ne_zero_iff.2 hv
  refine ⟨⟨‖v‖⁻¹ • v, ?_⟩, ?_⟩
  · rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]
  · exact (Projectivization.mk_eq_mk_iff' ℝ _ v _ hv).2 ⟨‖v‖⁻¹, rfl⟩

/-- Two points of the sphere span the same line if and only if they are equal or antipodal. -/
theorem ofSphere_eq_iff (x y : S²) : ofSphere x = ofSphere y ↔ x = y ∨ (x : E) = -(y : E) := by
  refine ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨a, ha⟩ := (Projectivization.mk_eq_mk_iff' ℝ _ _ _ _).1 h
    have hnorm : ‖(x : E)‖ = |a| * ‖(y : E)‖ := by rw [← ha, norm_smul, Real.norm_eq_abs]
    rw [norm_eq_of_mem_sphere, norm_eq_of_mem_sphere, mul_one] at hnorm
    rcases abs_eq (zero_le_one' ℝ) |>.1 hnorm.symm with rfl | rfl
    · exact Or.inl (Subtype.ext (by simpa using ha.symm))
    · exact Or.inr (by simpa using ha.symm)
  · rintro (rfl | h)
    · rfl
    · exact (Projectivization.mk_eq_mk_iff' ℝ _ _ _ _).2 ⟨-1, by simp [h]⟩

/-! ### The values -/

/-- The real projective plane is compact: it is a continuous image of the sphere. -/
theorem compactSpace : CompactSpace RealProjectivePlane :=
  surjective_ofSphere.compactSpace continuous_ofSphere

/-- The real projective plane is Hausdorff: the projection matrix map is a continuous injection
into a Hausdorff space. -/
theorem t2Space : T2Space RealProjectivePlane :=
  .of_injective_continuous injective_proj continuous_proj

/-- The projection matrix map is a closed embedding. -/
theorem isClosedEmbedding_proj : IsClosedEmbedding proj :=
  haveI := compactSpace
  continuous_proj.isClosedEmbedding injective_proj

/-- The real projective plane is metrizable: it embeds in the space of `3 × 3` real matrices. -/
theorem metrizableSpace : MetrizableSpace RealProjectivePlane :=
  isClosedEmbedding_proj.isEmbedding.metrizableSpace

/-- Any two points of the real projective plane are joined by a path: it is a continuous image
of the path connected sphere. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace RealProjectivePlane := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_ofSphere p
  obtain ⟨y, rfl⟩ := surjective_ofSphere q
  exact (Sphere.pathPreconnectedSpace.joined x y).map continuous_ofSphere

/-- The nonzero vectors of `ℝ³` form a locally path connected space, as an open subset. -/
instance : LocallyPathConnectedSpace {v : E // v ≠ 0} :=
  (isOpen_ne (x := (0 : E))).locallyPathConnectedSpace

/-- The real projective plane is locally path connected, as a quotient of the locally path
connected space of nonzero vectors. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace RealProjectivePlane :=
  inferInstanceAs <| LocallyPathConnectedSpace <|
    Quotient (projectivizationSetoid ℝ E)

/-- The vector `(1, t, 0)`. -/
noncomputable def line (t : ℝ) : E := !₂[1, t, 0]

/-- The vector `(1, t, 0)` is nonzero. -/
theorem line_ne_zero (t : ℝ) : line t ≠ 0 := fun h ↦ by
  simpa [line] using congrArg (fun v : E ↦ v 0) h

/-- The lines through `(1, t, 0)`, `t ∈ ℝ`, are distinct. -/
theorem injective_mk_line :
    Function.Injective fun t ↦ Projectivization.mk ℝ (line t) (line_ne_zero t) := by
  intro s t h
  obtain ⟨a, ha⟩ := (Projectivization.mk_eq_mk_iff' ℝ _ _ _ _).1 h
  have h0 := congrArg (fun v : E ↦ v 0) ha
  have h1 := congrArg (fun v : E ↦ v 1) ha
  have h0' : a = 1 := by simpa [line] using h0
  subst h0'
  simpa [line] using h1.symm

/-- The real projective plane is infinite. -/
theorem infinite : Infinite RealProjectivePlane := Infinite.of_injective _ injective_mk_line

/-- The real projective plane is not finite. -/
theorem not_finite : ¬Finite RealProjectivePlane := @Infinite.not_finite _ infinite

/-- The real projective plane is nonempty. -/
theorem nonempty : Nonempty RealProjectivePlane :=
  haveI := infinite
  inferInstance

/-- The real projective plane has at least two points. -/
theorem nontrivial : Nontrivial RealProjectivePlane :=
  haveI := infinite
  inferInstance

/-! ### The quotient of the sphere -/

/-- **The real projective plane is the quotient of the sphere by the antipodal identification**:
there is a quotient map from the sphere onto it that identifies exactly the antipodal pairs. -/
theorem exists_isQuotientMap_sphere : ∃ q : S² → RealProjectivePlane,
    IsQuotientMap q ∧ ∀ x y : S², q x = q y ↔ x = y ∨ (x : E) = -(y : E) := by
  have := t2Space
  exact ⟨ofSphere, (continuous_ofSphere.isClosedMap).isQuotientMap continuous_ofSphere
    surjective_ofSphere, ofSphere_eq_iff⟩

end RealProjectivePlane

end TopologyByExample

end

end _Consolidated_006
