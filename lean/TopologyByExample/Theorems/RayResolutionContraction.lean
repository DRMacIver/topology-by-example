/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Analysis.Convex.Basic

/-!
# Contractions in a ray space

Linearly contract one ray towards a chosen point on it. On each higher
ray shrink heights to zero, landing at the same point at the final time.
These motions fit together continuously and contract each basic region
whose central heights form an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*}

private theorem interpolate {V : Set ℝ} (hv : Convex ℝ V) {a b : ℝ}
    (ha : a ∈ V) (hb : b ∈ V) (t : I) : (1 - t.val) * a + t.val * b ∈ V :=
  hv ha hb (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)

/-- Contract the ray at `x` and all higher rays towards `x`. -/
noncomputable def slide (x : Space P) (t : I) (y : Space P) : Space P := by
  classical
  exact if y.label = x.label then
    ray x.label ⟨(1 - t.val) * y.height + t.val * x.height,
      convex_Ioi 0 y.pos x.pos (sub_nonneg.mpr t.property.2) t.property.1 (sub_add_cancel _ _)⟩
    else rise x y.label ((1 - t.val) * y.height)

@[simp] theorem slide_zero (x y : Space P) : slide x 0 y = y := by
  unfold slide
  split
  · rename_i h
    exact Space.ext h.symm (by simp [ray])
  simp [rise, y.pos]

@[simp] theorem slide_one (x y : Space P) : slide x 1 y = x := by
  unfold slide
  split
  · exact Space.ext rfl (by simp [ray])
  simp [rise]

variable [PartialOrder P]

private theorem slide_above {x y : Space P} {t : I} (h : x.label < y.label)
    (ht : t < 1) : (slide x t y).label = y.label ∧ (slide x t y).height ≤ y.height := by
  have hp : 0 < (1 - t.val) * y.height := mul_pos (sub_pos.mpr ht) y.pos
  rw [slide, ite_eq_right h.ne', rise, dite_eq_left hp]
  exact ⟨rfl, mul_le_of_le_one_left y.pos.le (sub_le_self _ t.property.1)⟩

private theorem slide_label_le {x y : Space P} (t : I) (h : x.label ≤ y.label) :
    (slide x t y).label ≤ y.label := by
  rcases h.eq_or_lt with he | hl
  · rw [slide, ite_eq_left he.symm]
    exact h
  rcases (show t ≤ 1 from t.property.2).eq_or_lt with rfl | ht
  · simpa
  exact (slide_above hl ht).1.le

private theorem continuous_slide_ray {x : Space P} {p : P} (hp : x.label ≤ p) :
    Continuous (fun z : I × Ioi (0 : ℝ) ↦ slide x z.1 (ray p z.2)) := by
  rcases hp.eq_or_lt with rfl | hp
  · simp only [slide, ray, ite_true]
    let F := fun z : I × Ioi (0 : ℝ) ↦ (1 - z.1.val) * z.2.val + z.1.val * x.height
    have hf : Continuous F := by unfold F; fun_prop
    exact (isEmbedding_ray _).continuous.comp
      (hf.subtype_mk (fun z ↦ interpolate (convex_Ioi 0) z.2.property x.pos z.1))
  simp only [slide, ray, hp.ne', ite_false]
  have hf : Continuous (fun z : I × Ioi (0 : ℝ) ↦ (1 - z.1.val) * z.2.val) := by fun_prop
  exact (continuous_rise hp).comp hf

/-- The contraction is continuous at every point on or above its central ray. -/
theorem continuousAt_slide {x y : Space P} (t : I) (h : x.label ≤ y.label) :
    ContinuousAt (fun z : I × Space P ↦ slide x z.1 z.2) (t, y) := by
  rw [ContinuousAt, tendsto_nhds]
  intro U ho hu
  obtain ⟨V, d, -, -, hd, hs⟩ := isOpen_iff.mp ho _ hu
  obtain ⟨A, ha, B, hb, hab⟩ := mem_nhds_prod_iff.mp
    ((ho.preimage (continuous_slide_ray h)).mem_nhds
      (x := (t, (⟨y.height, y.pos⟩ : Ioi (0 : ℝ)))) hu)
  rw [nhds_subtype_eq_comap, mem_comap] at hb
  obtain ⟨C, hc, hcb⟩ := hb
  obtain ⟨W, hw, hwo, hwm⟩ := mem_nhds_iff.mp hc
  have ht : ∀ᶠ s in 𝓝 t, s = 1 → x ∈ U := by
    by_cases he : t = 1
    · subst t
      exact Eventually.of_forall fun _ _ ↦ by simpa using hu
    filter_upwards [isClosed_singleton.isOpen_compl.mem_nhds (x := t) he] with s hs he
    exact (hs he).elim
  rw [nhds_prod_eq]
  filter_upwards [prod_mem_prod (inter_mem ha ht)
    ((isOpen_region hwo hd).mem_nhds (x := y) (.inl ⟨rfl, hwm⟩))] with z hz
  rcases hz with ⟨⟨ha', ht'⟩, (⟨he, hr⟩ | ⟨hq, hr⟩)⟩
  · have heq : z.2 = ray y.label ⟨z.2.height, z.2.pos⟩ := Space.ext he rfl
    change slide x z.1 z.2 ∈ U
    rw [heq]
    exact hab (a := (z.1, ⟨z.2.height, z.2.pos⟩)) ⟨ha', hcb (hw hr)⟩
  change slide x z.1 z.2 ∈ U
  rcases (show z.1 ≤ 1 from z.1.property.2).eq_or_lt with he | ht
  · rw [he, slide_one]
    exact ht' he
  obtain ⟨hl, hh⟩ := slide_above (h.trans_lt hq) ht
  exact hs (.inr ⟨hl.symm ▸ (slide_label_le t h).trans_lt hq, hh.trans_lt hr⟩)

/-- Any set on or above the central ray, closed under sliding towards
one of its points, contracts to that point. -/
theorem contractible_of_slide {S : Set (Space P)} {x : Space P} (hx : x ∈ S)
    (hl : ∀ y ∈ S, x.label ≤ y.label) (hs : ∀ t, MapsTo (slide x t) S S) :
    ContractibleSpace S := by
  let f (z : I × S) : Space P := slide x z.1 z.2.val
  have hf : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro z
    exact (continuousAt_slide z.1 (hl _ z.2.property)).comp
      (f := fun b : I × S ↦ (b.1, b.2.val))
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)).continuousAt
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨x, hx⟩, ⟨{
    toContinuousMap := ⟨_, hf.codRestrict (s := S) (fun z ↦ hs z.1 z.2.property)⟩
    map_zero_left := fun y ↦ Subtype.ext (slide_zero x y.val)
    map_one_left := fun y ↦ Subtype.ext (slide_one x y.val)
  }⟩⟩

/-- A least label makes the entire ray space contractible. -/
theorem contractible_of_least {p : P} (hp : ∀ q, p ≤ q) : ContractibleSpace (Space P) :=
  (Homeomorph.Set.univ _).contractibleSpace_iff.mp
    (contractible_of_slide (x := ⟨p, 1, zero_lt_one⟩) (mem_univ _)
      (fun y _ ↦ hp y.label) (fun _ _ _ ↦ mem_univ _))

/-- A basic region contracts to any of its points on the central ray
provided its central heights form an interval. -/
theorem contractible_region {x : Space P} {V : Set ℝ} {d : ℝ} (hv : Convex ℝ V)
    (hx : x.height ∈ V) : ContractibleSpace (region x.label V d) := by
  refine contractible_of_slide (x := x) (.inl ⟨rfl, hx⟩) ?_ ?_
  · rintro y (⟨he, -⟩ | ⟨hl, -⟩)
    · exact he.ge
    exact hl.le
  rintro t y (⟨he, hy⟩ | ⟨hl, hy⟩)
  · rw [slide, ite_eq_left he]
    exact .inl ⟨rfl, interpolate hv hy hx t⟩
  rcases (show t ≤ 1 from t.property.2).eq_or_lt with rfl | ht
  · rw [slide_one]
    exact .inl ⟨rfl, hx⟩
  obtain ⟨he, hh⟩ := slide_above hl ht
  exact .inr ⟨hl.trans_eq he.symm, hh.trans_lt hy⟩

/-- Every ray space has a basis of contractible open neighbourhoods. -/
theorem localContractible : LocalHomotopy.LocalContractible (Space P) := by
  intro x N hn
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, d, hv, hm, hd, hs⟩ := isOpen_iff.mp ho x hx
  obtain ⟨a, b, ht, hi⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hm)
  refine ⟨region x.label (Ioo a b) d, (isOpen_region isOpen_Ioo hd).mem_nhds
    (.inl ⟨rfl, ht⟩), isOpen_region isOpen_Ioo hd, ?_, contractible_region (convex_Ioo a b) ht⟩
  rintro y (⟨hy, h⟩ | h)
  · exact hu (hs (.inl ⟨hy, hi h⟩))
  exact hu (hs (.inr h))

end TopologyByExample.RayResolution
