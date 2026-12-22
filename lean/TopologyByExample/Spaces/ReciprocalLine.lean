/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A translation line with a cut at every point

Delete the sequence of positive reciprocal steps at each point of the line.
Homeomorphisms must respect the tails of the deleted sequences. Comparing
the sizes of their steps forces every homeomorphism to be a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- The real line with the translates of the reciprocal sequence made closed. -/
def ReciprocalLine : Type := ℝ

namespace ReciprocalLine

/-- The real coordinate of a point. -/
def toReal : ReciprocalLine ≃ ℝ := Equiv.refl ℝ

/-- The deleted sequence based at `x`. -/
def holes (x : ℝ) : Set ℝ := range fun n : ℕ ↦ x + ((n : ℝ) + 1)⁻¹

instance : TopologicalSpace ReciprocalLine where
  IsOpen s := ∀ x : ℝ, toReal.symm x ∈ s →
    ∀ᶠ y in 𝓝 x, y ∉ holes x → toReal.symm y ∈ s
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ _ ↦ trivial
  isOpen_inter _ _ hs ht x hx :=
    ((hs x hx.1).and (ht x hx.2)).mono fun _ h h' ↦ ⟨h.1 h', h.2 h'⟩
  isOpen_sUnion _ hs x hx := by
    obtain ⟨u, hu, hx⟩ := hx
    exact (hs u hu x hx).mono fun _ h h' ↦ mem_sUnion_of_mem (h h') hu

/-- The ordinary neighbourhoods with the sequence at the centre deleted
form a local base. -/
theorem isOpen_iff {s : Set ReciprocalLine} :
    IsOpen s ↔ ∀ x : ℝ, toReal.symm x ∈ s →
      ∀ᶠ y in 𝓝 x, y ∉ holes x → toReal.symm y ∈ s := Iff.rfl

/-- The topology refines the Euclidean one. -/
theorem continuous_toReal : Continuous toReal := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun x hx ↦ ?_
  exact (hu.eventually_mem (show x ∈ U from hx)).mono fun _ h _ ↦ h

instance : T2Space ReciprocalLine := T2Space.of_injective_continuous
  toReal.injective continuous_toReal

private theorem converges (x : ℝ) :
    Tendsto (fun n : ℕ ↦ x + ((n : ℝ) + 1)⁻¹) atTop (𝓝 x) := by
  simpa only [one_div, add_zero] using
    (tendsto_const_nhds (x := x)).add tendsto_one_div_add_atTop_nhds_zero_nat

private theorem not_hole (x : ℝ) : x ∉ holes x := by
  rintro ⟨n, he⟩
  exact (lt_add_of_pos_right x (inv_pos.mpr n.cast_add_one_pos)).ne he.symm

/-- The only ordinary accumulation point of the sequence can avoid it. -/
theorem closed_holes (x : ℝ) : IsClosed (toReal ⁻¹' holes x) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun y hy ↦ ?_)
  rcases eq_or_ne y x with rfl | hn
  · exact Eventually.of_forall fun _ h ↦ h
  have ho : IsOpen (insert x (holes x))ᶜ :=
    (converges x).isCompact_insert_range.isClosed.isOpen_compl
  exact (ho.eventually_mem (show y ∉ insert x (holes x) from fun h ↦ hy (h.resolve_left hn))).mono
    fun z hz _ hm ↦ hz (mem_insert_of_mem x hm)

-- Every neighbourhood has closure containing an ordinary neighbourhood.
private theorem ordinary_nhds {s : Set ReciprocalLine} {x : ℝ} (hs : s ∈ 𝓝 (toReal.symm x)) :
    toReal.symm ⁻¹' closure s ∈ 𝓝 x := by
  obtain ⟨U, hU, hu, hx⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, hv, hV, hxv⟩ := mem_nhds_iff.mp (isOpen_iff.mp hu x hx)
  refine mem_of_superset (hV.mem_nhds hxv) fun y hy ↦ ?_
  change toReal.symm y ∈ closure s
  apply mem_closure_iff.mpr
  intro W hw hyw
  have hd : Dense (holes x ∪ holes y)ᶜ :=
    ((countable_range _).union (countable_range _)).dense_compl ℝ
  obtain ⟨z, hz, hzv, hzw⟩ := hd.inter_nhds_nonempty
    (inter_mem (hV.mem_nhds hy) (isOpen_iff.mp hw y hyw))
  exact ⟨toReal.symm z, hzw (fun h ↦ hz (Or.inr h)), hU (hv hzv (fun h ↦ hz (Or.inl h)))⟩

/-- Maps into regular spaces that are continuous on the reciprocal line
are continuous in the ordinary topology. -/
theorem continuous_ordinary {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : ReciprocalLine → Y} (hf : Continuous f) : Continuous (f ∘ toReal.symm) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  intro U hu
  obtain ⟨V, hv, hc, h⟩ := exists_mem_nhds_isClosed_subset hu
  have hm : f ⁻¹' V ∈ 𝓝 (toReal.symm x) := hf.continuousAt hv
  refine mem_map.mpr (mem_of_superset (ordinary_nhds hm) ?_)
  exact fun _ hy ↦ h (closure_minimal Subset.rfl (hc.preimage hf) hy)

instance : PreconnectedSpace ReciprocalLine := by
  refine preconnectedSpace_of_forall_constant fun f hf x y ↦ ?_
  have hl := (IsLocallyConstant.iff_continuous _).mpr (continuous_ordinary hf)
  exact hl.apply_eq_of_preconnectedSpace (toReal x) (toReal y)

instance : CutPointSpace ReciprocalLine where
  toConnectedSpace := { toPreconnectedSpace := inferInstance, toNonempty := ⟨toReal.symm 0⟩ }
  cut p hp := by
    have hx : toReal.symm (toReal p - 1) ≠ p :=
      fun e ↦ (sub_lt_self (toReal p) zero_lt_one).ne (congrArg toReal e)
    have hy : toReal.symm (toReal p + 1) ≠ p :=
      fun e ↦ (lt_add_one (toReal p)).ne' (congrArg toReal e)
    have hsub : ({p} : Set ReciprocalLine)ᶜ ⊆
        (toReal ⁻¹' Iio (toReal p)) ∪ (toReal ⁻¹' Ioi (toReal p)) :=
      fun _ h ↦ lt_or_gt_of_ne (fun e ↦ h (toReal.injective e))
    obtain ⟨_, -, hl, hr⟩ := hp _ _ (isOpen_Iio.preimage continuous_toReal)
      (isOpen_Ioi.preimage continuous_toReal) hsub
      ⟨_, hx, sub_lt_self _ zero_lt_one⟩ ⟨_, hy, lt_add_one _⟩
    exact lt_asymm hl hr

/-- Removing any point splits the space into two open rays. -/
theorem hasCutPoint : HasCutPoint ReciprocalLine := CutPointSpace.hasCutPoint

/-- The reciprocal line has no isolated point. -/
theorem no_isolated : ¬ HasIsolatedPoint ReciprocalLine := by
  rintro ⟨x, hx⟩
  have hn := ordinary_nhds (x := toReal x) (hx.mem_nhds (mem_singleton x))
  rw [isClosed_singleton.closure_eq] at hn
  have h : ({toReal x} : Set ℝ) ∈ 𝓝 (toReal x) := hn
  exact not_isOpen_singleton _ (isOpen_iff_mem_nhds.mpr (by rintro y rfl; exact h))

/-- Each translation preserves the neighbourhood condition. -/
theorem continuous_shift (a : ℝ) :
    Continuous (fun x : ReciprocalLine ↦ toReal.symm (toReal x + a)) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun x hx ↦ ?_
  have ht : Tendsto (fun y : ℝ ↦ y + a) (𝓝 x) (𝓝 (x + a)) :=
    continuousAt_id.add continuousAt_const
  refine (ht.eventually (isOpen_iff.mp hu (x + a) hx)).mono fun y hy he ↦ hy ?_
  rintro ⟨n, hn⟩
  exact he ⟨n, add_right_cancel ((add_right_comm x _ a).trans hn)⟩

/-- Translation by `a` on the reciprocal line. -/
def shift (a : ℝ) : ReciprocalLine ≃ₜ ReciprocalLine where
  toFun x := toReal.symm (toReal x + a)
  invFun x := toReal.symm (toReal x + -a)
  left_inv x := by simp only [Equiv.apply_symm_apply, add_neg_cancel_right, Equiv.symm_apply_apply]
  right_inv x := by simp only [Equiv.apply_symm_apply, neg_add_cancel_right, Equiv.symm_apply_apply]
  continuous_toFun := continuous_shift a
  continuous_invFun := continuous_shift (-a)

instance : HomogeneousSpace ReciprocalLine where
  out x y := ⟨shift (toReal y - toReal x), toReal.injective (add_sub_cancel ..)⟩

instance : FinitelyManyOrbitsSpace ReciprocalLine := HomeoGroups.homogeneous_finitelyManyOrbits

/-- Translation by one has no fixed point. -/
theorem not_fixedPoint : ¬ HomeomorphismFixedPointProperty ReciprocalLine := by
  intro h
  obtain ⟨x, hx⟩ := h.out (shift 1)
  exact (lt_add_one (toReal x)).ne' (congrArg toReal hx)

private def act (h : ReciprocalLine ≃ₜ ReciprocalLine) : ℝ → ℝ :=
  toReal ∘ h ∘ toReal.symm

private theorem continuous_act (h : ReciprocalLine ≃ₜ ReciprocalLine) :
    Continuous (act h) :=
  continuous_ordinary (continuous_toReal.comp h.continuous)

-- Since the image of a deleted sequence is closed and misses the centre,
-- its tail lies in the sequence deleted at the image point.
private theorem steps (h : ReciprocalLine ≃ₜ ReciprocalLine) (x : ℝ) :
    ∀ᶠ n : ℕ in atTop, act h (x + ((n : ℝ) + 1)⁻¹) ∈ holes (act h x) := by
  have ho := ((closed_holes x).preimage h.symm.continuous).isOpen_compl
  have hx : toReal.symm (act h x) ∈ (h.symm ⁻¹' (toReal ⁻¹' holes x))ᶜ := by
    change toReal (h.symm (h (toReal.symm x))) ∉ holes x
    rw [h.symm_apply_apply, Equiv.apply_symm_apply]
    exact not_hole x
  have ht := (continuous_act h).continuousAt.tendsto.comp (converges x)
  refine (ht.eventually (isOpen_iff.mp ho _ hx)).mono fun n hn ↦ ?_
  by_contra he
  have hn' : toReal (h.symm (h (toReal.symm (x + ((n : ℝ) + 1)⁻¹)))) ∉ holes x := hn he
  rw [h.symm_apply_apply, Equiv.apply_symm_apply] at hn'
  exact hn' ⟨n, rfl⟩

private theorem increasing (h : ReciprocalLine ≃ₜ ReciprocalLine) : StrictMono (act h) := by
  have hinj : Function.Injective (act h) :=
    toReal.injective.comp (h.injective.comp toReal.symm.injective)
  refine ((continuous_act h).strictMono_of_inj hinj).resolve_right fun hd ↦ ?_
  obtain ⟨n, m, he⟩ := (steps h 0).exists
  have lt := hd (lt_add_of_pos_right (0 : ℝ) (inv_pos.mpr n.cast_add_one_pos))
  rw [← he] at lt
  exact lt_asymm lt (lt_add_of_pos_right _ (inv_pos.mpr m.cast_add_one_pos))

private theorem indices (h : ReciprocalLine ≃ₜ ReciprocalLine) (x : ℝ) :
    ∃ N : ℕ, ∀ j : ℕ,
      act h (x + (((N + j : ℕ) : ℝ) + 1)⁻¹) ≤ act h x + ((j : ℝ) + 1)⁻¹ := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (steps h x)
  choose m hm using fun j ↦ hN (N + j) (Nat.le_add_right _ _)
  have inc : StrictMono m := by
    intro i j hij
    have hlt := (increasing h) (add_lt_add_right
      (inv_strictAnti₀ (Nat.cast_add_one_pos (N + i) (α := ℝ))
        (add_lt_add_left (Nat.cast_lt.mpr (Nat.add_lt_add_left hij N)) 1)) x)
    rw [← hm i, ← hm j] at hlt
    have := (inv_lt_inv₀ (m j).cast_add_one_pos (m i).cast_add_one_pos).mp
      (lt_of_add_lt_add_left hlt)
    exact Nat.cast_lt.mp (lt_of_add_lt_add_right this)
  refine ⟨N, fun j ↦ ?_⟩
  rw [← hm j]
  exact add_le_add le_rfl (inv_anti₀ j.cast_add_one_pos
    (add_le_add (Nat.cast_le.mpr (inc.id_le j)) le_rfl))

-- Minimize the difference from a line of slope strictly between one and
-- a purportedly larger secant slope. The reciprocal steps contradict minimality.
private theorem nonexpanding (h : ReciprocalLine ≃ₜ ReciprocalLine)
    {a b : ℝ} (hab : a < b) : act h b - act h a ≤ b - a := by
  by_contra! he
  have hd := sub_pos.mpr hab
  obtain ⟨s, hs, hs'⟩ := exists_between ((one_lt_div hd).mpr he)
  have hc : Continuous (fun z ↦ act h z - s * z) :=
    (continuous_act h).sub (continuous_const.mul continuous_id)
  obtain ⟨x, hx, hmin⟩ := isCompact_Icc.exists_isMinOn (nonempty_Icc.mpr hab.le) hc.continuousOn
  have hxb : x < b := hx.2.lt_of_ne fun hxb ↦ by
    have h₀ : act h x - s * x ≤ act h a - s * a := hmin (left_mem_Icc.mpr hab.le)
    rw [hxb] at h₀
    linarith [(lt_div_iff₀ hd).mp hs']
  obtain ⟨N, hN⟩ := indices h x
  have ht := eventually_atTop.1 ((converges x).eventually (gt_mem_nhds hxb))
  obtain ⟨M, hM⟩ := ht
  obtain ⟨K, hK⟩ := exists_nat_gt ((N : ℝ) / (s - 1))
  let j := max M K
  have hy : x + (((N + j : ℕ) : ℝ) + 1)⁻¹ ∈ Icc a b :=
    ⟨hx.1.trans (le_add_of_nonneg_right (inv_pos.mpr (N + j).cast_add_one_pos).le),
      (hM (N + j) ((le_max_left M K).trans (Nat.le_add_left j N))).le⟩
  have hl : s * (((N + j : ℕ) : ℝ) + 1)⁻¹ ≤ ((j : ℝ) + 1)⁻¹ := by
    have h' := hmin hy
    change act h x - s * x ≤ act h _ - s * _ at h'
    linarith [hN j]
  rw [← div_eq_mul_inv, ← one_div,
    div_le_div_iff₀ (N + j).cast_add_one_pos j.cast_add_one_pos, Nat.cast_add] at hl
  have hk : (N : ℝ) / (s - 1) < (j : ℝ) := hK.trans_le (Nat.cast_le.mpr (le_max_right M K))
  linarith [(div_lt_iff₀ (sub_pos.mpr hs)).mp hk]

private theorem difference (h : ReciprocalLine ≃ₜ ReciprocalLine) (a b : ℝ) :
    act h b - act h a = b - a := by
  have aux {x y : ℝ} (hxy : x < y) : act h y - act h x = y - x := by
    refine (nonexpanding h hxy).antisymm ?_
    have e := nonexpanding h.symm (increasing h hxy)
    simpa only [act, Function.comp_apply, Equiv.symm_apply_apply, h.symm_apply_apply,
      Equiv.apply_symm_apply] using e
  rcases lt_trichotomy a b with ha | rfl | hb
  · exact aux ha
  · rw [sub_self, sub_self]
  linarith [aux hb]

/-- Every homeomorphism of the reciprocal line is a translation. -/
theorem exists_shift (h : ReciprocalLine ≃ₜ ReciprocalLine) : ∃ a : ℝ, h = shift a := by
  refine ⟨act h 0, ?_⟩
  ext x
  apply toReal.injective
  change act h (toReal x) = toReal x + act h 0
  rw [← sub_eq_iff_eq_add, difference, sub_zero]

instance : UniquelyHomogeneousSpace ReciprocalLine where
  out x y := by
    obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
    refine ⟨f, hf, fun g hg ↦ ?_⟩
    obtain ⟨a, rfl⟩ := exists_shift f
    obtain ⟨b, rfl⟩ := exists_shift g
    have he : toReal x + b = toReal x + a := congrArg toReal (hg.trans hf.symm)
    exact congrArg shift (add_left_cancel he)

instance : AbelianHomeomorphismGroup ReciprocalLine where
  out f g := by
    obtain ⟨a, rfl⟩ := exists_shift f
    obtain ⟨b, rfl⟩ := exists_shift g
    ext x
    exact toReal.injective (add_right_comm (toReal x) a b)

/-- Only the identity fixes a point. -/
theorem eq_refl_of_fixed (h : ReciprocalLine ≃ₜ ReciprocalLine) {x : ReciprocalLine}
    (hx : h x = x) : h = Homeomorph.refl _ := by
  obtain ⟨a, rfl⟩ := exists_shift h
  have ha : toReal x + a = toReal x := congrArg toReal hx
  rw [add_eq_left.mp ha]
  ext y
  exact toReal.injective (add_zero (toReal y))

/-- The nontrivial point stabilizer condition fails. -/
theorem not_stabilizers :
    ¬ ∀ x : ReciprocalLine, ∃ e : ReciprocalLine ≃ₜ ReciprocalLine,
      e x = x ∧ e ≠ Homeomorph.refl _ := by
  intro H
  obtain ⟨e, he, hn⟩ := H (toReal.symm 0)
  exact hn (eq_refl_of_fixed e he)

end ReciprocalLine
end TopologyByExample
