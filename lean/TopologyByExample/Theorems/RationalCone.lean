/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Data.Rat.Encodable

/-!
# Rational cones over spaces with a dispersion point

Let `F` be a metric space with a dispersion point `p` that is not isolated. The *rational cone*
over `(F, p)` is the subspace of `F × ℝ` of the points `(y, q · d(y, p))` with `q` rational. It is
the union of the copies `{(y, q · d(y, p))}` of `F`, one for each rational `q`, all passing through
`(p, 0)`, so it is connected. Off `(p, 0)` the point `(y, s)` is determined by `y ≠ p` and the
rational `s / d(y, p)`, and both depend continuously on the point, so `(p, 0)` is a dispersion
point. Each copy is closed and has empty interior, since `(y, r · d(y, p))` with `y ≠ p` and `r`
a rational near `q` other than `q` lies nearby and off the copy; hence the space is meagre. It is
metrizable, hence perfectly normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.RationalCone

/-- A preconnected set of reals consisting of rationals has at most one point. -/
theorem subsingleton_of_subset_range_ratCast {s : Set ℝ} (hs : IsPreconnected s)
    (hq : s ⊆ range ((↑) : ℚ → ℝ)) : s.Subsingleton := by
  intro a ha b hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨x, hx, hax, hxb⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset ha hb ⟨hax.le, hxb.le⟩))
  · obtain ⟨x, hx, hbx, hxa⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset hb ha ⟨hbx.le, hxa.le⟩))

variable {F : Type*} [MetricSpace F] (p : F)

/-- The points `(y, q · d(y, p))` of `F × ℝ`, `q` rational. -/
def coneSet : Set (F × ℝ) := {z | ∃ q : ℚ, z.2 = q * dist z.1 p}

/-- The rational cone over `(F, p)`. -/
abbrev Cone : Type _ := coneSet p

/-- The point `(y, q · d(y, p))` of the cone. -/
def incl (w : F × ℚ) : Cone p := ⟨(w.1, w.2 * dist w.1 p), w.2, rfl⟩

/-- The parametrisation of the cone is continuous. -/
theorem continuous_incl : Continuous (incl p) :=
  (continuous_fst.prodMk ((Rat.continuous_coe_real.comp continuous_snd).mul
    (continuous_fst.dist continuous_const))).subtype_mk _

/-- The vertex `(p, 0)` of the cone. -/
def vertex : Cone p := ⟨(p, 0), 0, by simp⟩

/-- Every copy of `F` passes through the vertex. -/
theorem incl_center (q : ℚ) : incl p (p, q) = vertex p :=
  Subtype.ext (by simp [incl, vertex])

/-- The cone is preconnected when `F` is. -/
theorem preconnectedSpace [PreconnectedSpace F] : PreconnectedSpace (Cone p) := by
  refine ⟨?_⟩
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, range fun y : F => incl p (y, q) := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, z.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  rw [h]
  refine isPreconnected_iUnion ⟨vertex p, mem_iInter.2 fun q => ⟨p, incl_center p q⟩⟩
    fun q => isPreconnected_range ((continuous_incl p).comp (continuous_id.prodMk
      continuous_const))

/-- A point of the cone over `p` is the vertex. -/
theorem eq_vertex {z : Cone p} (h : z.val.1 = p) : z = vertex p := by
  obtain ⟨q, hq⟩ := z.property
  exact Subtype.ext (Prod.ext h (by simp [vertex, hq, h]))

/-- The vertex is a dispersion point of the cone when `p` is one of `F`. -/
theorem isTotallyDisconnected_compl_vertex (hF : IsTotallyDisconnected ({p}ᶜ : Set F)) :
    IsTotallyDisconnected ({vertex p}ᶜ : Set (Cone p)) := by
  intro t ht htc
  have h1 : (fun z : Cone p => z.val.1) '' t ⊆ {p}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hzp
    exact ht hz (eq_vertex p hzp)
  have hs1 := hF _ h1 (htc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  have hd : ∀ z ∈ t, dist (z : F × ℝ).1 p ≠ 0 := fun z hz =>
    dist_ne_zero.2 (h1 ⟨z, hz, rfl⟩)
  let r : Cone p → ℝ := fun z => z.val.2 / dist z.val.1 p
  have hcont : ContinuousOn r t :=
    (continuous_snd.comp continuous_subtypeVal).continuousOn.div
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn hd
  have hs2 : (r '' t).Subsingleton := by
    refine subsingleton_of_subset_range_ratCast (htc.image r hcont) ?_
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨q, hq⟩ := z.property
    exact ⟨q, by simp only [r, hq]; field_simp [hd z hz]⟩
  intro z hz w hw
  have e1 : z.val.1 = w.val.1 := hs1 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have e2 : r z = r w := hs2 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  simp only [r, e1] at e2
  exact Subtype.ext (Prod.ext e1 ((div_left_inj₀ (e1 ▸ hd z hz)).1 e2))

/-- The copy of `F` of slope `q` in the cone. -/
def slice (q : ℚ) : Set (Cone p) := {z | z.val.2 = q * dist z.val.1 p}

/-- Each copy is nowhere dense when `p` is not isolated. -/
theorem isNowhereDense_slice [(𝓝[≠] p).NeBot] (q : ℚ) : IsNowhereDense (slice p q) := by
  have hcl : IsClosed (slice p q) :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (continuous_const.mul ((continuous_fst.comp continuous_subtypeVal).dist continuous_const))
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨q₀, hq₀⟩ := z.property
  have hz' : incl p (z.val.1, q₀) = z := Subtype.ext (Prod.ext rfl hq₀.symm)
  have hU : incl p ⁻¹' interior (slice p q) ∈ 𝓝 (z.val.1, q₀) :=
    (continuous_incl p).continuousAt.preimage_mem_nhds
      (by rw [hz']; exact isOpen_interior.mem_nhds hz)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 hU
  obtain ⟨y, hyA, hyp⟩ : ∃ y ∈ A, y ≠ p := by
    by_cases h : z.val.1 = p
    · rw [h] at hA
      obtain ⟨y, hyp, hyA⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ hA)
      exact ⟨y, hyA, hyp⟩
    · exact ⟨_, mem_of_mem_nhds hA, h⟩
  have hq : ({q}ᶜ : Set ℚ) ∈ 𝓝[≠] q₀ := by
    by_cases h : q₀ = q
    · exact h ▸ self_mem_nhdsWithin
    · exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds h)
  obtain ⟨r, hrB, hrq⟩ := Filter.nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds hB) hq)
  have hmem := interior_subset (hAB (show (y, r) ∈ A ×ˢ B from ⟨hyA, hrB⟩))
  simp only [slice, incl, mem_ofPred_eq] at hmem
  exact hrq (Rat.cast_injective (mul_right_cancel₀ (dist_ne_zero.2 hyp) hmem))

/-- The cone is meagre in itself when `p` is not isolated. -/
theorem isMeagre_univ [(𝓝[≠] p).NeBot] : IsMeagre (univ : Set (Cone p)) := by
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, slice p q := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, hq⟩
  rw [h]
  exact isMeagre_iUnion fun q => (isNowhereDense_slice p q).isMeagre

end TopologyByExample.RationalCone
