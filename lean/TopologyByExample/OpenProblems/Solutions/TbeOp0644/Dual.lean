/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0644.Blocks

/-!
# Testing compact sets in the weak dual

One point may be chosen arbitrarily in each block. Arbitrary real sequences supported
on this selection give continuous functions. A Baire category argument shows that a
compact set of functionals vanishes on all singletons from sufficiently late blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0644

open Filter Set Topology OpenProblems OpenProblems.TkachukCpVol4

open Pt

variable {X : Type} [TopologicalSpace X]

/-- Evaluation of a dual element. -/
abbrev ev (L : LpSpace X) (f : CpSpace X) : ℝ := L.val.val f

theorem continuous_ev (f : CpSpace X) : Continuous (fun L : LpSpace X => ev L f) :=
  (continuous_apply f).comp (continuous_subtypeVal.comp continuous_subtypeVal)

theorem continuous_at_point (x : X) : Continuous (fun f : CpSpace X => f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

theorem continuous_into_dual {Y : Type} [TopologicalSpace Y] {u : Y → LpSpace X}
    (hu : ∀ f, Continuous (fun y => ev (u y) f)) : Continuous u :=
  continuous_induced_rng.mpr (continuous_induced_rng.mpr (continuous_pi hu))

theorem tendsto_into_dual {u : ℕ → LpSpace X} {L : LpSpace X}
    (hu : ∀ f, Tendsto (fun n => ev (u n) f) atTop (𝓝 (ev L f))) :
    Tendsto u atTop (𝓝 L) :=
  tendsto_subtype_rng.mpr (tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr hu))

theorem dual_ext {L M : LpSpace X} (h : ∀ f, ev L f = ev M f) : L = M :=
  Subtype.ext (Subtype.ext (funext h))

/-- A constant in the pointwise function space. -/
def const (r : ℝ) : CpSpace X := ⟨fun _ => r, continuous_const⟩

/-- Addition and scalar multiplication in a single operation. -/
def step (f : CpSpace X) (r : ℝ) (g : CpSpace X) : CpSpace X :=
  ⟨fun x => f.val x + r * g.val x, f.property.add (continuous_const.mul g.property)⟩

theorem ev_step (L : LpSpace X) (f : CpSpace X) (r : ℝ) (g : CpSpace X) :
    ev L (step f r g) = ev L f + r * ev L g :=
  (L.property.1 f ⟨_, continuous_const.mul g.property⟩).trans
    (congrArg (ev L f + ·) (L.property.2 r g))

variable {B : Type}

open Classical in
/-- The indicator of a single isolated point, or zero for the distinguished point. -/
def spike (x : Pt B) : CpSpace (Pt B) :=
  if hx : x = tip then const 0 else
    ⟨({x} : Set (Pt B)).indicator (fun _ => 1), (show IsClopen {x} from
      ⟨isClosed_singleton, isolated hx⟩).continuous_indicator continuous_const⟩

@[simp] theorem spike_tip : spike (tip : Pt B) = const 0 := by simp [spike]

theorem spike_self {x : Pt B} (h : x ≠ tip) : (spike x).val x = 1 := by
  simp [spike, h]

theorem spike_other {x y : Pt B} (h : x ≠ y) : (spike x).val y = 0 := by
  by_cases hx : x = tip
  · simp [hx, const]
  · simp [spike, hx, h.symm]

/-- Prescribing arbitrary values on a transversal is continuous. -/
def onSelection (s : ∀ n, Grid n) (a : ℕ → ℝ) : CpSpace (Pt Empty) := by
  let f : Pt Empty → ℝ
    | tip => 0
    | cell n q => if q = s n then a n else 0
    | extra b => b.elim
  refine ⟨f, continuous_def.mpr fun U _ => pt_open.mpr fun h =>
    ⟨⟨1, Eventually.of_forall fun n => ⟨{s n}, by simp, ?_⟩⟩, ?_⟩⟩
  · intro q hq
    change (if q = s n then a n else 0) ∈ U
    rw [ite_eq_right (show q ≠ s n by simpa using hq)]
    exact h
  · exact Eventually.of_forall fun b => b.elim

private theorem continuous_onSelection (s : ∀ n, Grid n) : Continuous (onSelection s) := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro x
  cases x with
  | tip => exact continuous_const
  | extra b => exact b.elim
  | cell n q =>
    change Continuous (fun a : ℕ → ℝ => if q = s n then a n else 0)
    split_ifs
    · exact continuous_apply _
    · exact continuous_const

/-- A compact family is bounded at each function. -/
theorem eventually_bounded {H : Set (LpSpace X)} (hH : IsCompact H) (f : CpSpace X) :
    ∀ᶠ k : ℕ in atTop, ∀ L ∈ H, |ev L f| ≤ (k : ℝ) := by
  obtain ⟨r, hr⟩ := hH.bddAbove_image (continuous_ev f).abs.continuousOn
  obtain ⟨n, hn⟩ := exists_nat_gt r
  filter_upwards [eventually_ge_atTop n] with k hk L hL
  exact (hr (mem_image_of_mem _ hL)).trans (hn.le.trans (by exact_mod_cast hk))

private theorem selection_vanishes {H : Set (LpSpace (Pt Empty))} (hH : IsCompact H)
    (s : ∀ n, Grid n) :
    ∀ᶠ n in atTop, ∀ L ∈ H, ev L (spike (cell n (s n))) = 0 := by
  let A (k : ℕ) := ⋂ L ∈ H, {a | ev L (onSelection s a) ≤ (k : ℝ)}
  have hclosed (k : ℕ) : IsClosed (A k) :=
    isClosed_biInter fun L _ =>
      isClosed_le (L.val.property.comp (continuous_onSelection s)) continuous_const
  have hcover : ⋃ k, A k = univ := by
    apply eq_univ_of_forall
    intro a
    obtain ⟨k, hk⟩ := (eventually_bounded hH (onSelection s a)).exists
    exact mem_iUnion.mpr ⟨k, mem_iInter₂.mpr fun L hL => (le_abs_self _).trans (hk L hL)⟩
  obtain ⟨k, a, ha⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  let b (n : ℕ) (r : ℝ) (j : ℕ) := if j = n then a j + r else a j
  have hb : ∀ᶠ n in atTop, ∀ r, b n r ∈ A k := by
    by_contra h
    have hx (n : ℕ) : ∃ r, (∀ t, b n t ∈ A k) ∨ b n r ∉ A k := by
      by_cases ht : ∀ t, b n t ∈ A k
      · exact ⟨0, Or.inl ht⟩
      push Not at ht
      obtain ⟨t, ht⟩ := ht
      exact ⟨t, Or.inr ht⟩
    choose r hr using hx
    have ht : Tendsto (fun n => b n (r n)) atTop (𝓝 a) := by
      apply tendsto_pi_nhds.mpr
      intro j
      apply tendsto_nhds_of_eventually_eq
      filter_upwards [eventually_gt_atTop j] with n hn
      exact ite_eq_right hn.ne
    apply h
    filter_upwards [ht (mem_interior_iff_mem_nhds.mp ha)] with n hn
    exact (hr n).resolve_right (not_not.mpr hn)
  have hstep (n : ℕ) (r : ℝ) :
      onSelection s (b n r) = step (onSelection s a) r (spike (cell n (s n))) := by
    apply Subtype.ext
    funext x
    change (onSelection s (b n r)).val x =
      (onSelection s a).val x + r * (spike (cell n (s n))).val x
    cases x with
    | tip => simp [spike_other, onSelection]
    | extra i => exact i.elim
    | cell j q =>
      by_cases h : j = n
      · subst j
        by_cases hq : q = s n
        · subst q
          simp [spike_self, onSelection, b]
        · simp [spike_other, onSelection, b, hq, Ne.symm hq]
      · simp [spike_other, onSelection, b, h, Ne.symm h]
  filter_upwards [hb] with n hn L hL
  by_contra hz
  let r := ((k : ℝ) + 1 - ev L (onSelection s a)) / ev L (spike (cell n (s n)))
  have hle : ev L (onSelection s (b n r)) ≤ (k : ℝ) := mem_iInter₂.mp (hn r) L hL
  rw [hstep, ev_step, show r * ev L (spike (cell n (s n))) =
    (k : ℝ) + 1 - ev L (onSelection s a) from div_mul_cancel₀ _ hz] at hle
  linarith

/-- The supports of all members of a compact family use only finitely many blocks. -/
theorem block_vanishes {H : Set (LpSpace (Pt Empty))} (hH : IsCompact H) :
    ∀ᶠ n in atTop, ∀ q, ∀ L ∈ H, ev L (spike (cell n q)) = 0 := by
  classical
  let P (n : ℕ) (q : Grid n) := ∀ L ∈ H, ev L (spike (cell n q)) = 0
  have h (n : ℕ) : ∃ q, P n q → ∀ p, P n p := by
    by_cases hp : ∀ p, P n p
    · exact ⟨default, fun _ => hp⟩
    push Not at hp
    obtain ⟨p, hp⟩ := hp
    exact ⟨p, fun h => False.elim (hp h)⟩
  choose s hs using h
  exact (selection_vanishes hH s).mono fun n hn => hs n hn

end TopologyByExample.OpenProblems.Solutions.TbeOp0644
