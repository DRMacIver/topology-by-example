/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.TwoSheets
public import TopologyByExample.Spaces.Octagon.Triangle
public import TopologyByExample.Spaces.Octagon.BridgeSheets

/-!
# Joining two collars

Where an attaching map consists of two sheets, the two half intervals
in the cylinder fit together to give a real coordinate transverse to
the end.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon.TwoSheets

open Bridge Triangle

/-- The two directions away from the common face. -/
def signed (b : Bool) (t : I) : ℝ := if b then -t.val else t.val

@[simp] theorem signed_zero (b : Bool) : signed b 0 = 0 := by simp [signed]

theorem abs_signed (b : Bool) (t : I) : |signed b t| = t.val := by
  cases b <;> simp [signed, abs_of_nonneg t.property.1]

theorem signed_inj {b c : Bool} {t : I} (ht : t ≠ 0) (h : signed b t = signed c t) :
    b = c := by
  have hp : (0 : ℝ) < t.val := lt_of_le_of_ne t.property.1 fun e ↦ ht (Subtype.ext e.symm)
  cases b <;> cases c <;> first | rfl | simp only [signed, Bool.false_eq_true, ↓reduceIte] at h
  all_goals linarith

theorem signed_onto (x : ℝ) (hx : x ∈ Ioo (-1) 1) : ∃ b t, signed b t = x := by
  rcases le_total 0 x with h | h
  · exact ⟨false, ⟨x, h, hx.2.le⟩, rfl⟩
  exact ⟨true, ⟨-x, neg_nonneg.mpr h, by linarith [hx.1]⟩, neg_neg _⟩

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  {f : C(A, X)} (g : C(A, Y)) {E : Set X} (S : TwoSheets f E)

/-- Collar at an end of a cylinder. -/
def collar (b : Bool) (t : I) (x : E) : Bridge f g :=
  line f g (radius t) (S.lift b x)

@[simp]
theorem collar_zero (b : Bool) (x : E) : S.collar g b 0 x = left x.val := by
  rw [collar, radius_zero, line_zero, S.proj]

theorem collar_fibres (b c : Bool) (t u : I) (x y : E) :
    (signed b t, x.val) = (signed c u, y.val) ↔ S.collar g b t x = S.collar g c u y := by
  rw [Prod.mk.injEq]
  constructor
  · rintro ⟨h, hxy⟩
    have ht : t = u := Subtype.ext (by rw [← abs_signed b, h, abs_signed])
    subst u
    obtain rfl := Subtype.ext hxy
    by_cases he : t = 0
    · subst t; rw [collar_zero, collar_zero]
    rw [signed_inj he h]
  intro he
  have ht : t = u := radius_inj (by
    simpa only [collar, height_line] using congrArg height he)
  subst u
  by_cases hz : t = 0
  · subst t
    rw [collar_zero, collar_zero] at he
    exact ⟨by simp, left.inj he⟩
  have hr : radius t ≠ 0 := fun e ↦ hz (radius_inj (e.trans radius_zero.symm))
  obtain ⟨rfl, rfl⟩ := S.unique (line_injective (f := f) (g := g) hr (radius_lt t).ne he)
  exact ⟨rfl, rfl⟩

theorem collar_nhds (x : E) (hx : E ∈ 𝓝 x.val) :
    {z | ∃ b t y, S.collar g b t y = z} ∈ 𝓝 (left x.val) := by
  have hm : left x.val ∈ strip f g (interior E) :=
    (left_strip _ _).mpr (mem_interior_iff_mem_nhds.mpr hx)
  have ho : IsOpen {z : Bridge f g | (height z).val < 3 / 4} :=
    isOpen_lt height.continuous.subtypeVal continuous_const
  have h : left x.val ∈ {z : Bridge f g | (height z).val < 3 / 4} := by
    change (0 : ℝ) < 3 / 4
    norm_num
  filter_upwards [(strip_open isOpen_interior).mem_nhds hm, ho.mem_nhds h] with z hz ht
  cases z with
  | left y =>
    exact ⟨false, 0, ⟨y, interior_subset ((left_strip _ _).mp hz)⟩, S.collar_zero _ _ _⟩
  | right y => exact False.elim (right_strip y _ hz)
  | mid t a =>
    have hy : f a ∈ E := interior_subset ((mid_strip _ _ _).mp hz)
    obtain ⟨b, hb⟩ := S.full ⟨f a, hy⟩ a rfl
    obtain ⟨s, _, hs⟩ := radius_surj t.val ht
    exact ⟨b, s, ⟨f a, hy⟩, by rw [collar, hb, hs, line_mid]⟩

include S

theorem compact_collar_chart [T2Space X] [T2Space (Bridge f g)] [CompactSpace E]
    {n : ℕ} (x : E) (hx : E ∈ 𝓝 x.val) (h : Chart n x.val) :
    Chart (1 + n) (left (f := f) (g := g) x.val) := by
  let K := Bool × I × E
  let u : C(K, ℝ × X) := ⟨fun a ↦ (signed a.1 a.2.1, a.2.2.val),
    continuous_prod_of_discrete_left.mpr fun b ↦ by
      cases b
      · exact continuous_fst.subtypeVal.prodMk continuous_snd.subtypeVal
      exact continuous_fst.subtypeVal.neg.prodMk continuous_snd.subtypeVal⟩
  let v : C(K, Bridge f g) := ⟨fun a ↦ S.collar g a.1 a.2.1 a.2.2,
    continuous_prod_of_discrete_left.mpr fun b ↦ (tube f g).continuous.comp
      ((radius.continuous.comp continuous_fst).prodMk ((S.lift b).continuous.comp continuous_snd))⟩
  have hu : range u ∈ 𝓝 ((0 : ℝ), x.val) := by
    refine mem_of_superset (prod_mem_nhds
      (Ioo_mem_nhds (by norm_num : (-1 : ℝ) < 0) zero_lt_one) hx) ?_
    rintro ⟨a, y⟩ ⟨ha, hy⟩
    obtain ⟨b, t, he⟩ := signed_onto a ha
    exact ⟨(b, t, ⟨y, hy⟩), Prod.ext he rfl⟩
  have hv : range v ∈ 𝓝 (left x.val) := by
    apply mem_of_superset (S.collar_nhds g x hx)
    rintro _ ⟨b, t, y, rfl⟩
    exact ⟨(b, t, y), rfl⟩
  have hv₀ : v (false, 0, x) = left x.val := S.collar_zero g false x
  rw [← hv₀] at hv ⊢
  exact Chart.transport u v (fun a b ↦ S.collar_fibres g _ _ _ _ _ _)
    (false, 0, x) hu hv (Chart.product (Chart.real _) h)

theorem collar_chart [T2Space X] [LocallyCompactSpace X] [T2Space (Bridge f g)] {n : ℕ}
    (x : E) (hx : E ∈ 𝓝 x.val) (h : Chart n x.val) :
    Chart (1 + n) (left (f := f) (g := g) x.val) := by
  obtain ⟨K, hK, hKE, hc⟩ := LocallyCompactSpace.local_compact_nhds x.val E hx
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  exact (S.restrict hKE).compact_collar_chart g ⟨_, mem_of_mem_nhds hK⟩ hK h

end TopologyByExample.CWOctagon.TwoSheets
