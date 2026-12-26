/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.Theorems.SurfaceMinimal.Local
public import TopologyByExample.Theorems.SurfaceMinimal.Moves
import Mathlib.Tactic.Linarith

/-!
# Thin crossings from failure of continuity

A Hausdorff group topology rules out small motions displacing an open
rectangle. Together with failure of continuity of evaluation this would
provide controlled crossings of arbitrarily narrow strips.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Overlap forced by noncommuting local motions

Choose two motions in a rectangle that do not commute. If its image
missed it, then conjugating the first motion would make it commute
with the second. This cannot happen near the identity in a Hausdorff
group topology.
-/

section

variable {s t d u : ℝ}

private theorem local_pair (hst : s < t) (hdu : d < u) :
    ∃ f g : Motion, Supported f (box s t d u) ∧ Supported g (box s t d u) ∧
      ∃ p, f (g p) ≠ g (f p) := by
  obtain ⟨a, ha, ha'⟩ := exists_between hst
  obtain ⟨b, hb, hb'⟩ := exists_between ha'
  obtain ⟨c, hc, hc'⟩ := exists_between hb'
  obtain ⟨y, hy, hy'⟩ := exists_between hdu
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min (sub_pos.mpr hy) (sub_pos.mpr hy'))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hr'
  let f := slide s a t y 0 r (b-a) ha (sub_nonneg.mpr hb.le) (by linarith)
  let g := slide a b t y 0 r (c-b) hb (sub_nonneg.mpr hc.le) (by linarith)
  have hf : Supported f.horizontal (box s t (y-r) (y+r)) := slide_supported _ _ _ hr
  have hg : Supported g.horizontal (box a t (y-r) (y+r)) := slide_supported _ _ _ hr
  have he : Ioo (y-r) (y+r) ⊆ Ioo d u := Ioo_subset_Ioo (by linarith) (by linarith)
  refine ⟨_, _, hf.mono (prod_mono Subset.rfl he),
    hg.mono (prod_mono (Ioo_subset_Ioo ha.le le_rfl) he), (a, y), ?_⟩
  have hfa : f.horizontal (a, y) = (a+(b-a), y) := slide_center _ _ _ hr (by simp)
  have hgb : g.horizontal (b, y) = (b+(c-b), y) := slide_center _ _ _ hr (by simp)
  rw [hg (a,y) (fun h ↦ (lt_irrefl a h.1.1)), hfa, add_sub_cancel, hgb, add_sub_cancel]
  exact fun he' ↦ hc.ne (congrArg Prod.fst he')

variable {X G : Type*} [TopologicalSpace X] [T2Space X] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [T2Space G]

theorem overlap (e : G ≃* (X ≃ₜ X)) (j : Chart X)
    (hst : s < t) (hdu : d < u) (hs : box s t d u ⊆ canvas) :
    ∀ᶠ g in 𝓝 (1 : G), ∃ x ∈ j '' box s t d u, e g x ∈ j '' box s t d u := by
  obtain ⟨f, q, hf, hq, p, hp⟩ := local_pair hst hdu
  obtain ⟨F, hF⟩ := j.extend (hf.mono hs)
  obtain ⟨Q, hQ⟩ := j.extend (hq.mono hs)
  obtain ⟨a, rfl⟩ := e.surjective F
  obtain ⟨b, rfl⟩ := e.surjective Q
  have hne : a * b ≠ b * a := by
    intro he
    apply hp
    apply j.embedding.injective
    have h := congrArg (fun g ↦ e g (j p)) he
    simpa only [map_mul, Homeomorph.mul_apply, hF.apply, hQ.apply] using h
  have h₁ : Continuous (fun g ↦ g * a * g⁻¹ * b) := by fun_prop
  have h₂ : Continuous (fun g ↦ b * (g * a * g⁻¹)) := by fun_prop
  have h₀ := (isClosed_eq h₁ h₂).isOpen_compl.mem_nhds
    (x := (1 : G)) (by simpa using hne)
  filter_upwards [h₀] with g hg
  by_contra! h
  have hd : Disjoint (e g '' (j '' box s t d u)) (j '' box s t d u) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩
    exact h x hx
  have he := ((hF.supported hf).conj (e g)).commute (hQ.supported hq) hd
  apply hg
  apply e.injective
  simpa only [map_mul, map_inv] using he.eq

end

/-!
## Crossings arising from a failed evaluation bound

Near the identity there are still points of a small square that
remain inside it. Join such a point to one leaving the whole chart.
The first exit construction gives a crossing, in one of four choices
of coordinates.
-/

section

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- The image of a small disk contains a path that starts near the
origin and exits the unit square across its right edge. -/
def Visits (j : Chart X) (F : X ≃ₜ X) (ρ : ℝ) : Prop :=
  ∃ b : ℝ, 0 ≤ b ∧ ∃ γ : ℝ → Plane, ContinuousOn γ (Icc 0 b) ∧
    MapsTo γ (Icc 0 b) square ∧ (γ 0).1 ≤ 1 / 4 ∧ 1 ≤ (γ b).1 ∧
    MapsTo (j ∘ γ) (Icc 0 b) (F '' (j '' disk ρ))

omit [T2Space X] in
theorem Visits.mono {j : Chart X} {F : X ≃ₜ X} {ρ r : ℝ}
    (h : Visits j F ρ) (hr : ρ ≤ r) : Visits j F r := by
  obtain ⟨b, hb, γ, hc, hs, h₀, h₁, hm⟩ := h
  exact ⟨b, hb, γ, hc, hs, h₀, h₁, hm.mono_right (image_mono (image_mono (disk_mono hr)))⟩

theorem visit_of_exit (j : Chart X) (F : X ≃ₜ X) {ρ : ℝ} (hr : ρ ≤ 1 / 4)
    (h₀ : ∃ x ∈ j '' disk ρ, F x ∈ j '' disk ρ)
    (h₁ : ∃ x ∈ j '' disk ρ, F x ∉ range j) :
    ∃ i, Visits (j.face i) F ρ := by
  obtain ⟨_, ⟨p, hp, rfl⟩, hp'⟩ := h₀
  obtain ⟨_, ⟨q, hq, rfl⟩, hq'⟩ := h₁
  let f := fun s ↦ F (j (mix p q s))
  have hf : Continuous f := F.continuous.comp (j.embedding.continuous.comp (continuous_mix _ _))
  have he : f 0 ∈ j '' disk ρ := by simpa [f] using hp'
  obtain ⟨b, hb, γ, hc, hs, hγ, hh⟩ := j.exit hf
    (image_mono (disk_mono (show ρ ≤ 1 by linarith)) he) (by simpa [f] using hq')
  obtain ⟨i, hi⟩ := direction_right hγ
  refine ⟨i, b, hb.1, direction i ∘ γ, (direction i).continuous.comp_continuousOn hc,
    (direction_square i).comp hs, ?_, hi, ?_⟩
  · have hp₀ : γ 0 ∈ disk ρ := Chart.mem (j := j) (by rw [hh _ (left_mem_Icc.mpr hb.1)]; exact he)
    exact (direction_disk i ρ hp₀).1.2.le.trans hr
  intro z hz
  simp only [Function.comp_apply, j.face_apply, hh z hz]
  have hz' : z ∈ Icc (0 : ℝ) 1 := ⟨hz.1, hz.2.trans hb.2⟩
  exact mem_image_of_mem F (j.face_image i (mem_image_of_mem j (mix_box hp hq hz')))

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

theorem visits_near (e : G ≃* (X ≃ₜ X)) (j : Chart X)
    (h : ¬∀ᶠ p : G × X in 𝓝 (1, j 0), e p.1 p.2 ∈ range j)
    {ρ : ℝ} (hr : 0 < ρ) (hr' : ρ ≤ 1 / 4) {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ g ∈ V, ∃ i, Visits (j.face i) (e g) ρ := by
  have ho := overlap e j (show -ρ < ρ by linarith) (show -ρ < ρ by linarith)
    (disk_mono (show ρ ≤ 4 by linarith))
  have hd := (j.embedding.isOpenMap (disk ρ) open_box).mem_nhds
    (mem_image_of_mem j (mem_of_mem_nhds (disk_nhds hr)))
  by_contra he
  apply h
  filter_upwards [prod_mem_nhds (inter_mem hV ho) hd] with p hp
  by_contra hp'
  exact he ⟨p.1, hp.1.1, visit_of_exit j _ hr' hp.1.2 ⟨p.2, hp.2, hp'⟩⟩

end

/-!
## One exit direction persists at every scale

There are only four candidate directions. If each failed for some
identity neighbourhood and some positive radius, taking a common
smaller radius and a common smaller neighbourhood would rule out
all crossings.
-/

section

variable {X G : Type*} [TopologicalSpace X] [T2Space X]
  [Group G] [TopologicalSpace G] {e : G ≃* (X ≃ₜ X)}

/-- A single chart admits crossings in every neighbourhood, at every scale. -/
def Frequent (e : G ≃* (X ≃ₜ X)) (j : Chart X) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∀ r : ℝ, 0 < r → ∃ g ∈ V, Visits j (e g) r

theorem frequent_of_exit [IsTopologicalGroup G] [T2Space G] (j : Chart X)
    (h : ¬∀ᶠ p : G × X in 𝓝 (1, j 0), e p.1 p.2 ∈ range j) :
    ∃ i, Frequent e (j.face i) := by
  by_contra! he
  unfold Frequent at he
  push Not at he
  choose V hV r hr hv using he
  have hw : (⋂ i, V i) ∈ 𝓝 (1 : G) := iInter_mem.mpr hV
  have hh : ∀ᶠ a in 𝓝[>] (0 : ℝ), ∀ i, a < r i :=
    eventually_all.mpr fun i ↦ (gt_mem_nhds (hr i)).filter_mono nhdsWithin_le_nhds
  obtain ⟨a, ha, ha'⟩ := (hh.and (Ioo_mem_nhdsGT
    (show (0 : ℝ) < 1 / 4 by norm_num))).exists
  obtain ⟨g, hg, i, hi⟩ := visits_near e j h ha'.1 ha'.2.le hw
  exact hv i g (mem_iInter.mp hg i) (hi.mono (ha i).le)

theorem Coarser.small_disk (h : Coarser e) (j : Chart X) {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ r : ℝ, 0 < r ∧ ∀ g : G, Supported (e g) (j '' disk r) → g ∈ V := by
  obtain ⟨ε, hε, he⟩ := h.uniform hV j
  obtain ⟨r, hr, hr'⟩ := exists_between (lt_min (half_pos hε)
    (show (0 : ℝ) < 4 by norm_num))
  obtain ⟨hr₁, hr₂⟩ := lt_min_iff.mp hr'
  refine ⟨r, hr, ?_⟩
  intro g hg
  apply he g (hg.mono (image_mono (disk_mono hr₂.le)))
  intro p _
  by_cases hp : j p ∈ j '' SurfaceMinimal.disk r
  · obtain ⟨q, hq, hq'⟩ := hg.mapsTo hp
    have hp' := Chart.mem hp
    refine ⟨q, ?_, hq'.symm⟩
    rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    exact max_lt (abs_lt.mpr ⟨by linarith [hp'.1.2, hq.1.1], by linarith [hp'.1.1, hq.1.2]⟩)
      (abs_lt.mpr ⟨by linarith [hp'.2.2, hq.2.1], by linarith [hp'.2.1, hq.2.2]⟩)
  exact ⟨p, by simpa using hε, hg _ hp⟩

end

/-!
## Making a crossing arbitrarily thin

Compress the unit square vertically before asking how small a group
motion needs to be. Conjugating the motions of a small disk by a
crossing motion and then by this fixed compression gives the required
control on the open crossing.
-/

section

variable {X G : Type*} [TopologicalSpace X] [T2Space X]
  [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {e : G ≃* (X ≃ₜ X)} {j : Chart X}

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem cost_image {V : Set G} (j : Chart X) (a : G) {r : ℝ}
    (h : ∀ g : G, Supported (e g) (j '' disk r) → a * g * a⁻¹ ∈ V) :
    Controls (cost e j V) (canvas ∩ j ⁻¹' (e a '' (j '' disk r))) := by
  intro f hf
  have hfc := hf.mono inter_subset_left
  obtain ⟨F, hF⟩ := j.extend hfc
  obtain ⟨b, rfl⟩ := e.surjective F
  have hb : Supported (e b) (e a '' (j '' disk r)) :=
    (hF.supported hf).mono (image_subset_iff.mpr inter_subset_right)
  have hk := hb.conj_inv (e a)
  rw [preimage_image_eq _ (e a).injective] at hk
  have hk' : Supported (e (a⁻¹ * b * a)) (j '' disk r) := by
    rw [map_mul, map_mul, map_inv]
    exact hk
  exact ⟨hfc, b, by simpa [mul_assoc] using h _ hk', hF⟩

theorem Coarser.through (h : Coarser e) (k : Frequent e j) : Through (tests e j) := by
  rintro _ ⟨V, hV, rfl⟩ η hη
  obtain ⟨F, hv, hf, hm⟩ := squeeze (a := 1) (b := 2) zero_lt_one (by norm_num) hη 0
  have hfc : Supported F canvas :=
    hf.mono (prod_mono (Ioo_subset_Ioo (by norm_num) (by norm_num))
      (Ioo_subset_Ioo (by norm_num) (by norm_num)))
  obtain ⟨A, hA⟩ := j.extend hfc
  obtain ⟨a, rfl⟩ := e.surjective A
  obtain ⟨W, hW, hi, hw⟩ := symmetric_third (conjugation_mem hV a)
  obtain ⟨r, hr, h'⟩ := h.small_disk j hW
  obtain ⟨g, hg, b, hb, γ, hc, hs, h₀, h₁, ht⟩ := k W hW r hr
  have he : ∀ q, Supported (e q) (j '' disk r) → (a*g) * q * (a*g)⁻¹ ∈ V := by
    intro q hq
    have hq' : a * (g * q * g⁻¹) * a⁻¹ ∈ V := hw g hg q (h' _ hq) _ (hi _ hg)
    simpa [mul_assoc] using hq'
  refine ⟨_, open_box.inter ((e (a*g) |>.isOpenMap _ (j.embedding.isOpenMap _ open_box)).preimage
    j.embedding.continuous), cost_image j _ he, 0, b, hb, F ∘ γ,
    F.continuous.comp_continuousOn hc, ?_, ?_, ?_, ?_⟩
  · exact (hv _).le.trans h₀
  · exact (show (3 : ℝ)/4 ≤ 1 by norm_num).trans (h₁.trans (hv _).ge)
  · intro z hz
    obtain ⟨hx, hy⟩ := square_abs.mp (hs hz)
    exact abs_lt.mp (by simpa using hm _ hx (by simpa using hy))
  intro z hz
  constructor
  · apply hfc.mapsTo
    exact (show square ⊆ canvas from prod_mono
      (Icc_subset_Ioo (by norm_num) (by norm_num))
      (Icc_subset_Ioo (by norm_num) (by norm_num))) (hs hz)
  obtain ⟨x, hx, hx'⟩ := ht hz
  refine ⟨x, hx, ?_⟩
  rw [map_mul, Homeomorph.mul_apply, hx', Function.comp_apply, hA.apply]
  rfl

end

end
end TopologyByExample.SurfaceMinimal
