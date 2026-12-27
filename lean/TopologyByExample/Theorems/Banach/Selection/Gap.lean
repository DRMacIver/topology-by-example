/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Semicontinuity.Hemicontinuity
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.DenselyOrdered
import Mathlib.Topology.TietzeExtension
import Mathlib.Tactic.Linarith

/-!
# A gap closing on the bottom edge of a square

At height t allow real values with absolute value at least t.
The resulting closed-valued field is lower hemicontinuous.
A partial selection that changes sign along the bottom edge
does not extend to a neighborhood, since the restrictions at
each positive height must avoid zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Filter Topology
open scoped unitInterval

namespace TopologyByExample.Banach.Gap

universe u

/-- The allowed values at a point of the square. -/
def field (x : I × I) := {y : ℝ | (x.2 : ℝ) ≤ |y|}

/-- The bottom edge. -/
def edge : Set (I × I) := {x | x.2 = 0}

theorem isClosed_edge : IsClosed edge := isClosed_eq continuous_snd continuous_const

theorem nonempty (x : I × I) : (field x).Nonempty :=
  ⟨x.2, le_abs_self (x.2 : ℝ)⟩

theorem isClosed_field (x : I × I) : IsClosed (field x) :=
  isClosed_le continuous_const continuous_id.abs

theorem eq_univ {x : I × I} (hx : x ∈ edge) : field x = univ := by
  have h : x.2 = 0 := hx
  simp [field, h, abs_nonneg]

/-- A point in one fiber can be moved into any other fiber
by at most the difference in heights. -/
theorem exists_near {x : I × I} {z : ℝ} (hz : z ∈ field x) (y : I × I) :
    ∃ w ∈ field y, dist z w ≤ dist x.2 y.2 := by
  have h : (x.2 : ℝ) ≤ |z| := hz
  have hd : dist x.2 y.2 = |(x.2 : ℝ) - (y.2 : ℝ)| := Real.dist_eq _ _
  rcases le_total 0 z with h' | h'
  · rw [abs_of_nonneg h'] at h
    refine ⟨max z (y.2 : ℝ), (le_max_right z (y.2 : ℝ)).trans (le_abs_self _), ?_⟩
    rw [Real.dist_eq, hd, abs_of_nonpos (sub_nonpos.mpr (le_max_left _ _))]
    rcases max_choice z (y.2 : ℝ) with he | he
    · rw [he, sub_self, neg_zero]
      exact abs_nonneg _
    rw [he]
    linarith [neg_le_abs ((x.2 : ℝ) - y.2)]
  rw [abs_of_nonpos h'] at h
  refine ⟨min z (-(y.2 : ℝ)), ?_, ?_⟩
  · change (y.2 : ℝ) ≤ |min z (-(y.2 : ℝ))|
    exact le_trans (by linarith [min_le_right z (-(y.2 : ℝ))]) (neg_le_abs _)
  rw [Real.dist_eq, hd, abs_of_nonneg (sub_nonneg.mpr (min_le_left _ _))]
  rcases min_choice z (-(y.2 : ℝ)) with he | he
  · rw [he, sub_self]
    exact abs_nonneg _
  rw [he]
  linarith [neg_le_abs ((x.2 : ℝ) - y.2)]

theorem lowerHemicontinuous_field : LowerHemicontinuous field := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro V hv
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨z, hz, hV⟩
  obtain ⟨ε, hp, hs⟩ := Metric.isOpen_iff.mp hv z hV
  filter_upwards [continuous_snd.continuousAt.preimage_mem_nhds
    (ball_mem_nhds x.2 hp)] with y hy
  obtain ⟨w, hw, hd⟩ := exists_near hz y
  refine ⟨w, hw, hs (mem_ball.mpr ?_)⟩
  exact (dist_comm _ _).trans_lt (hd.trans_lt ((dist_comm _ _).trans_lt (mem_ball.mp hy)))

/-- At every nonzero point, sufficiently small neighborhoods cut
all fibers in intervals. Hence continuous maps of nonempty closed
sets into those cuts extend over arbitrary normal spaces. -/
theorem exists_interval_extension {y : ℝ} (hy : y ≠ 0)
    {U : Set ℝ} (ho : IsOpen U) (hu : y ∈ U) :
    ∃ V : Set ℝ, IsOpen V ∧ y ∈ V ∧ V ⊆ U ∧
      ∀ x, ∀ (M : Type u) [TopologicalSpace M] [NormalSpace M] (A : Set M),
        A.Nonempty → IsClosed A → ∀ g : A → ℝ, Continuous g → (∀ a, g a ∈ V ∩ field x) →
          ∃ h : M → ℝ, Continuous h ∧ (∀ a, h a ∈ U ∩ field x) ∧
            ∀ a : A, h a.val = g a := by
  obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((ho.sdiff isClosed_singleton).mem_nhds (show y ∈ U \ {0} from ⟨hu, hy⟩))
  refine ⟨Ioo a b, isOpen_Ioo, hab, hs.trans sdiff_subset, ?_⟩
  intro x M _ _ A hn hcl g hg hmem
  have hI : OrdConnected (Ioo a b ∩ field x) := by
    constructor
    rintro u ⟨hu, hu'⟩ v ⟨hv, hv'⟩ z hz
    refine ⟨Icc_subset_Ioo hu.1 hv.2 hz, ?_⟩
    change (x.2 : ℝ) ≤ |z|
    rcases lt_or_ge v 0 with hvz | hvz
    · exact le_trans (show (x.2 : ℝ) ≤ |v| from hv')
        (by rw [abs_of_neg hvz, abs_of_nonpos (hz.2.trans hvz.le)]; exact neg_le_neg hz.2)
    have huz : 0 < u := lt_of_not_ge fun h ↦
      (hs (Icc_subset_Ioo hu.1 hv.2 (show (0 : ℝ) ∈ Icc u v from ⟨h, hvz⟩))).2 rfl
    exact le_trans (show (x.2 : ℝ) ≤ |u| from hu')
      (by rw [abs_of_pos huz, abs_of_pos (huz.trans_le hz.1)]; exact hz.1)
  obtain ⟨a, ha⟩ := hn
  obtain ⟨f, hf, he⟩ := (⟨g, hg⟩ : C(A, ℝ)).exists_extension_forall_mem_of_isClosedEmbedding
    hmem ⟨_, hmem ⟨a, ha⟩⟩ hcl.isClosedEmbedding_subtypeVal
  exact ⟨f, f.continuous, fun z ↦ ⟨(hs (hf z).1).1, (hf z).2⟩, fun z ↦ congrFun he z⟩

/-- Prescribed sign-changing partial selection. -/
def partialValue (x : edge) : ℝ := 2 * (x.val.1 : ℝ) - 1

theorem continuous_partialValue : Continuous partialValue := by
  unfold partialValue
  fun_prop

/-- No neighborhood of the edge supports an extension. -/
theorem no_extension :
    ¬ ∃ (U : Set (I × I)) (f : U → ℝ), IsOpen U ∧ edge ⊆ U ∧ Continuous f ∧
      (∀ x, f x ∈ field x.val) ∧ ∀ a : edge, ∀ h : a.val ∈ U, f ⟨a.val, h⟩ = partialValue a := by
  classical
  rintro ⟨U, f, ho, he, hf, hm, ha⟩
  let g (x : I × I) := if h : x ∈ U then f ⟨x, h⟩ else 0
  have hg_eq (x) (h : x ∈ U) : g x = f ⟨x, h⟩ := dite_eq_left h
  have hg : ContinuousOn g U := continuousOn_iff_continuous_domRestrict.mpr
    (hf.congr (fun x ↦ (hg_eq x.val x.property).symm))
  have hb (s : I) : (s, 0) ∈ U := he rfl
  have ht (s : I) : ContinuousAt (fun t ↦ g (s, t)) 0 :=
    (hg.continuousAt (ho.mem_nhds (hb s))).comp (continuous_const.prodMk continuous_id).continuousAt
  have hzero (s : I) : g (s, 0) = 2 * (s : ℝ) - 1 :=
    (hg_eq _ (hb s)).trans (ha ⟨(s, 0), rfl⟩ (hb s))
  have hneg : ∀ᶠ t in 𝓝 (0 : I), g (0, t) < 0 :=
    (ht 0).eventually (gt_mem_nhds (by norm_num [hzero]))
  have hpos : ∀ᶠ t in 𝓝 (0 : I), 0 < g (1, t) :=
    (ht 1).eventually (lt_mem_nhds (by norm_num [hzero]))
  obtain ⟨V, W, _, hw, hv, hz, hs⟩ := generalized_tube_lemma
    (isCompact_univ (X := I)) (isCompact_singleton (x := (0 : I))) ho
    (by rintro ⟨s, t⟩ ⟨_, (rfl : t = 0)⟩; exact hb s)
  have hn : ∀ᶠ t in 𝓝 (0 : I), t ∈ W ∧ g (0, t) < 0 ∧ 0 < g (1, t) :=
    (hw.eventually_mem (hz (mem_singleton _))).and (hneg.and hpos)
  have : (𝓝[>] (0 : I)).NeBot := nhdsGT_neBot_of_exists_gt ⟨1, zero_lt_one⟩
  obtain ⟨t, ht, hw', h₀, h₁⟩ := ((show ∀ᶠ t in 𝓝[>] (0 : I), 0 < t from
    self_mem_nhdsWithin).and (hn.filter_mono nhdsWithin_le_nhds)).exists
  have hU (s : I) : (s, t) ∈ U := hs ⟨hv (mem_univ s), hw'⟩
  have hc : Continuous (fun s ↦ g (s, t)) :=
    hg.comp_continuous (continuous_id.prodMk continuous_const) hU
  obtain ⟨s, hs⟩ := intermediate_value_univ 0 1 hc (show (0 : ℝ) ∈ _ from ⟨h₀.le, h₁.le⟩)
  have hm' : (t : ℝ) ≤ |f ⟨(s, t), hU s⟩| := hm ⟨(s, t), hU s⟩
  have hf' : f ⟨(s, t), hU s⟩ = 0 := (hg_eq _ (hU s)).symm.trans hs
  rw [hf', abs_zero] at hm'
  exact (show (0 : ℝ) < t from ht).not_ge hm'

end TopologyByExample.Banach.Gap
