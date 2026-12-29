/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.PointKept.Widths
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Widths for avoidance in extensions

A primitive recursive bound, chosen in the ground model, suffices for two applications of
diagonal avoidance. One is for the usual trees of creatures. The other is for the fixed points
of cuts made using strings at earlier places. For measured creatures a narrow bound suffices
for both.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing CreatureQSet MeasuredQSet PointKept Filter

/-- The largest width of any given rate is primitive recursive. -/
theorem PointKept.primrec_maxWidth (e : ℕ) : Primrec (maxWidth e) :=
  Num.primrec_two_pow (Primrec.nat_findGreatest
    (p := fun i L ↦ L ^ (e + 1) ≤ Num.k i ^ e) Num.primrec_k'
    (Primrec.nat_le.comp (Num.primrec_pow.comp .snd (.const (e + 1)))
      (Num.primrec_pow.comp (Num.primrec_k'.comp .fst) (.const e))))

/-- Bound a width up to the original cap. The bound can be chosen narrow whenever the requested
width is narrow, even if the latter is not given by a function of the model. -/
theorem MeasuredQSet.exists_primrec_bound (b : ℕ → ℕ) :
    ∃ f, Primrec f ∧ (∀ i, min (b i) (Num.s' i) ≤ f i) ∧ (∀ i, f i ≤ Num.s' i) ∧
      (Narrow b → Narrow f) := by
  have hs := Primrec.nat_iff.mpr Num.primrec_s'
  by_cases h : Narrow b
  · obtain ⟨e, he⟩ := h
    obtain ⟨m, hm⟩ := eventually_atTop.mp he
    let f (i : ℕ) := if m ≤ i then maxWidth e i else Num.s' i
    refine ⟨fun i ↦ min (f i) (Num.s' i), Primrec.nat_min.comp
      (Primrec.ite (Primrec.nat_le.comp (.const m) .id) (primrec_maxWidth e) hs) hs,
      fun i ↦ ?_, fun i ↦ min_le_right _ _, fun _ ↦ (narrow_maxWidth e).mono ?_⟩
    · by_cases hi : m ≤ i
      · exact min_le_min ((le_maxWidth (hm i hi)).trans_eq (ite_eq_left hi).symm) le_rfl
      · simp only [f, ite_eq_right hi, min_self, min_le_right]
    · filter_upwards [eventually_ge_atTop m] with i hi
      exact (min_le_left _ _).trans_eq (ite_eq_left hi)
  · exact ⟨Num.s', hs, fun _ ↦ min_le_right _ _, fun _ ↦ le_rfl, fun hb ↦ (h hb).elim⟩

namespace CreatureQSet.Params

variable {M : Set ZFSet.{u}} [TransitiveModel M] (D : Params M)

/-- A width for the first `i+1` slaloms either from trees or from cuts at the earlier places. -/
def budget (i : ℕ) : ℕ := (i + 1) * (D.W i + fixedWidth nodes D.sys.fix i)

/-- The size of the slaloms to avoid in extensions. -/
def guardWidth : ℕ → ℕ := (exists_primrec_bound D.budget).choose

/-- The graph of the bound can be formed in the ground model. -/
theorem primrec_guardWidth : Primrec D.guardWidth :=
  (exists_primrec_bound D.budget).choose_spec.1

/-- A code for the bound in the ground model. -/
theorem exists_guardWidth : ∃ s, Width M D.guardWidth s :=
  exists_width_of_primrec (Primrec.nat_iff.mp D.primrec_guardWidth)

/-- Avoidance at the original width suffices at every place. -/
theorem guardWidth_le (i : ℕ) : D.guardWidth i ≤ Num.s' i :=
  (exists_primrec_bound D.budget).choose_spec.2.2.1 i

private theorem le_guardWidth (i : ℕ) : min (D.budget i) (Num.s' i) ≤ D.guardWidth i :=
  (exists_primrec_bound D.budget).choose_spec.2.1 i

/-- The tree diagonalisation fits in the bound at every place. -/
theorem mul_W_le_guardWidth (i : ℕ) : (i + 1) * D.W i ≤ D.guardWidth i :=
  le_trans (le_min (Nat.mul_le_mul_left _ (Nat.le_add_right _ _)) (D.mul_W_le i))
    (D.le_guardWidth i)

/-- The bound includes singleton slaloms at every place. -/
theorem one_le_guardWidth (i : ℕ) : 1 ≤ D.guardWidth i :=
  (Finset.prod_pos (fun j _ ↦ D.N_pos j)).trans_le
    ((D.prod_le_W i).trans ((Nat.le_mul_of_pos_left _ i.succ_pos).trans (D.mul_W_le_guardWidth i)))

/-- A single narrow rate suffices to test validity for measured creatures. -/
theorem narrow_guardWidth (hl : D.N = labels) (hf : Narrow D.sys.fix) : Narrow D.guardWidth := by
  refine (exists_primrec_bound D.budget).choose_spec.2.2.2
    (narrow_succ.mul (Narrow.add ?_ (narrow_fixedWidth narrow_nodes hf)))
  have hN : Narrow fun i ↦ ∏ j ∈ Finset.range (i + 1), D.N j := by
    rw [hl]
    exact narrow_nodes.mono (.of_forall prod_le_nodes)
  exact (hN.mul hf).mul narrow_succ

/-- The same width works for the fixed points of cuts for all read widths. -/
theorem eventually_fixed_le_guardWidth (hf : Narrow D.sys.fix) :
    ∀ᶠ i in atTop, fixedWidth nodes D.sys.fix i ≤ D.guardWidth i / (i + 1) := by
  filter_upwards [(narrow_succ.mul (narrow_fixedWidth narrow_nodes hf)).eventually_pow_le 0]
    with i hi
  rw [Nat.le_div_iff_mul_le (Nat.succ_pos _), mul_comm]
  exact le_trans (le_min (Nat.mul_le_mul_left _ (Nat.le_add_left _ _))
    (by simpa only [pow_zero, pow_one] using hi))
    (D.le_guardWidth i)

/-! ### Validity in an extension -/

/-- The family avoids slaloms in a model with the same first uncountable ordinal. The default
width suffices for the tree forcing. Other applications may require wider slaloms. -/
structure Valid (V : Set ZFSet.{u}) [TransitiveModel V] (s : ℕ → ℕ := D.guardWidth) : Prop where
  aleph1 : aleph1In V = aleph1In M
  avoiding : Avoiding V s D.x

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Localization preserves avoidance at the original width. -/
theorem valid_of_localizes (hMV : M ⊆ V) (h₁ : aleph1In V = aleph1In M)
    (hl : LocalizesIn (widths M) (Bound M) M V) : D.Valid V Num.s' := by
  obtain ⟨π, hπ⟩ := (bound_P (M := M)).1
  obtain ⟨σ, hσ⟩ := exists_width_of_primrec (V := M) Num.primrec_s'
  exact ⟨h₁, D.avoiding.extend D.family hπ (fun _ h ↦ h) hMV h₁ hl (fun _ h ↦ h.pow)
    bound_P hσ grows_s' (fun n ↦ (Nat.le_add_left 1 n).trans (Num.lt_s' n))
    wide_s' hσ fun n ↦ (Num.s'_mul n).le⟩

variable {D}

/-- The original avoidance hypothesis suffices. -/
theorem Valid.of_avoiding (h₁ : aleph1In V = aleph1In M) (h : Avoiding V Num.s' D.x) :
    D.Valid V :=
  ⟨h₁, h.mono D.guardWidth_le⟩

/-- The original width suffices for tree forcing. -/
theorem Valid.for_trees (h : D.Valid V Num.s') : D.Valid V :=
  .of_avoiding h.aleph1 h.avoiding

/-- For measured creatures it suffices to preserve avoidance of narrow slaloms. -/
theorem Valid.of_narrow (h₁ : aleph1In V = aleph1In M) (hl : D.N = labels)
    (hf : Narrow D.sys.fix) (h : ∀ w, Narrow w → Avoiding V w D.x) : D.Valid V :=
  ⟨h₁, h _ (D.narrow_guardWidth hl hf)⟩

end CreatureQSet.Params

end TopologyByExample.Forcing
