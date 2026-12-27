/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Neighborhood
public import TopologyByExample.Theorems.SurfaceMinimal.Chart
import Mathlib.Tactic.Linarith

/-!
# Identity neighbourhoods and chart exits

Coarser group topologies control uniformly small chart motions. To
study the converse, we prepare to detect first exits from a square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.SurfaceMinimal

noncomputable section

/-!
## Compact-open neighbourhoods in chart coordinates

Uniformly small chart motions eventually preserve every fixed
compact-open constraint. The proof works without choosing any
global metric on the surface.
-/

section

variable {X G : Type*} [TopologicalSpace X] [Group G] [TopologicalSpace G]

/-- Each identity neighbourhood contains a finite intersection of
compact-open constraints. -/
def Coarser (e : G ≃* (X ≃ₜ X)) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∃ S : Set (Set X × Set X), S.Finite ∧
    (∀ K U, (K,U) ∈ S → IsCompact K ∧ IsOpen U ∧ K ⊆ U) ∧
    ∀ g : G, (∀ K U, (K,U) ∈ S → MapsTo (e g) K U) → g ∈ V

/-- Plane motions extending to members of the given set. -/
def cost (e : G ≃* (X ≃ₜ X)) (j : Chart X) (V : Set G) : Set Motion :=
  {f | Supported f canvas ∧ ∃ g ∈ V, Extends j f (e g)}

/-- The family of local controls induced by the group topology. -/
def tests (e : G ≃* (X ≃ₜ X)) (j : Chart X) : Set (Set Motion) :=
  {U | ∃ V ∈ 𝓝 (1 : G), U = cost e j V}

variable [T2Space X] {e : G ≃* (X ≃ₜ X)} {V : Set G}

private theorem stable (j : Chart X) {K U : Set X}
    (hK : IsCompact K) (hU : IsOpen U) (h : K ⊆ U) :
    ∀ᶠ v in 𝓝 (0 : Plane), ∀ p ∈ canvas, j p ∈ K → j (p + v) ∈ U := by
  let A := (Icc (-4 : ℝ) 4 ×ˢ Icc (-4 : ℝ) 4) ∩ j ⁻¹' K
  have hA : IsCompact A := (isCompact_Icc.prod isCompact_Icc).inter_right
    (hK.isClosed.preimage j.embedding.continuous)
  let W : Set (Plane × Plane) := {q | j (q.2 + q.1) ∈ U}
  have hw : IsOpen W := hU.preimage
    (j.embedding.continuous.comp (continuous_snd.add continuous_fst))
  have h₀ : ∀ p ∈ A, ((0 : Plane), p) ∈ W := by
    intro p hp
    simpa [W] using h hp.2
  filter_upwards [compact_tube hA hw h₀] with v hv p hp hx
  exact hv p ⟨⟨Ioo_subset_Icc_self hp.1, Ioo_subset_Icc_self hp.2⟩, hx⟩

theorem Coarser.uniform (h : Coarser e) (hV : V ∈ 𝓝 (1 : G)) (j : Chart X) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ g : G, Supported (e g) (j '' canvas) →
      (∀ p ∈ canvas, ∃ q, dist q p < ε ∧ e g (j p) = j q) → g ∈ V := by
  obtain ⟨S, hS, hs, hm⟩ := h V hV
  have he : ∀ᶠ v in 𝓝 (0 : Plane), ∀ c ∈ S, ∀ p ∈ canvas,
      j p ∈ c.1 → j (p + v) ∈ c.2 := by
    apply hS.eventually_all.mpr
    rintro ⟨K,U⟩ h'
    obtain ⟨h₁, h₂, h₃⟩ := hs _ _ h'
    exact stable j h₁ h₂ h₃
  obtain ⟨ε, hε, he'⟩ := Metric.mem_nhds_iff.mp he
  refine ⟨ε, hε, ?_⟩
  intro g hg hd
  apply hm g
  intro K U h' x hx
  by_cases he : x ∈ j '' canvas
  · obtain ⟨p, hp, rfl⟩ := he
    obtain ⟨q, hq, hg'⟩ := hd p hp
    have hb : q - p ∈ Metric.ball (0 : Plane) ε := by
      simpa [Metric.mem_ball, Prod.dist_eq, Real.dist_eq] using hq
    rw [hg']
    simpa only [add_sub_cancel] using he' hb (K, U) h' p hp hx
  rw [hg _ he]
  exact (hs _ _ h').2.2 hx

theorem Coarser.tiny (h : Coarser e) (hV : V ∈ 𝓝 (1 : G)) (j : Chart X) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ f, Supported f canvas → Short f ε → f ∈ cost e j V := by
  obtain ⟨ε, hε, he⟩ := h.uniform hV j
  refine ⟨ε, hε, ?_⟩
  intro f hf hs
  obtain ⟨F, hF⟩ := j.extend hf
  obtain ⟨g, rfl⟩ := e.surjective F
  exact ⟨hf, g, he _ (hF.supported hf) (fun p _ ↦ ⟨_, hs p, hF.apply p⟩), hF⟩

end

/-!
## The neighbourhood basis induced on a chart

Uniform control, shrinking and conjugation for the extended motions give
exactly the hypotheses used by the planar displacement argument.
-/

section

variable {G X : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace X] [T2Space X]

theorem symmetric_third {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ U ∈ 𝓝 (1 : G), (∀ x ∈ U, x⁻¹ ∈ U) ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, x * y * z ∈ V := by
  obtain ⟨W, hW, hw⟩ := exists_nhds_split_inv hV
  obtain ⟨U, hU, hu⟩ := exists_nhds_split_inv hW
  refine ⟨U ∩ Inv.inv ⁻¹' U,
    inter_mem hU (continuousAt_inv (by simpa using hU)), ?_, ?_⟩
  · intro x hx
    exact ⟨hx.2, by simpa using hx.1⟩
  intro x hx y hy z hz
  have hh : x * y ∈ W := by simpa [div_eq_mul_inv] using hu x hx.1 _ hy.2
  have hh' : z⁻¹ ∈ W := by simpa using hu _ hz.2 1 (mem_of_mem_nhds hU)
  simpa [div_eq_mul_inv] using hw _ hh _ hh'

theorem conjugation_mem {V : Set G} (hV : V ∈ 𝓝 (1 : G)) (g : G) :
    {a | g * a * g⁻¹ ∈ V} ∈ 𝓝 (1 : G) := by
  have hc : Continuous fun a ↦ g * a * g⁻¹ := by fun_prop
  exact hc.continuousAt (by simpa using hV)

theorem Coarser.scale {e : G ≃* (X ≃ₜ X)} (h : Coarser e) (j : Chart X) :
    Scale (tests e j) := by
  constructor
  · rintro _ ⟨V, hV, rfl⟩
    obtain ⟨U, hU, hi, hm⟩ := symmetric_third hV
    refine ⟨_, ⟨U, hU, rfl⟩, ?_, ?_⟩
    · rintro f ⟨hf, g, hg, he⟩
      exact ⟨hf.inv, g⁻¹, hi g hg, by rw [map_inv]; exact he.inv⟩
    rintro _ _ _ ⟨hf, a, ha, he⟩ ⟨hg, b, hb, he'⟩ ⟨hk, c, hc, he''⟩
    exact ⟨(hf.mul hg).mul hk, _, hm a ha b hb c hc, by
      rw [map_mul, map_mul]
      exact (he.mul he').mul he''⟩
  · rintro _ ⟨V, hV, rfl⟩ f hf
    obtain ⟨F, hF⟩ := j.extend hf
    obtain ⟨a, rfl⟩ := e.surjective F
    refine ⟨_, ⟨_, conjugation_mem hV a, rfl⟩, ?_⟩
    rintro g ⟨hg, b, hb, he⟩
    refine ⟨(hf.mul hg).mul hf.inv, a * b * a⁻¹, hb, ?_⟩
    rw [map_mul, map_mul, map_inv]
    exact (hF.mul he).mul hF.inv
  rintro _ ⟨V, hV, rfl⟩
  exact h.tiny hV j

end

/-!
## A first exit from a chart square

The first exit from the open unit square is in its closed boundary.
Coordinates along the initial part of the path are therefore defined
and continuous all the way to its endpoint.
-/

section

/-- Open square centred at the origin. -/
def disk (r : ℝ) : Set Plane := box (-r) r (-r) r

/-- Closed unit square. -/
def square : Set Plane := Icc (-1) 1 ×ˢ Icc (-1) 1

theorem disk_mono {r R : ℝ} (h : r ≤ R) : disk r ⊆ disk R :=
  prod_mono (Ioo_subset_Ioo (neg_le_neg h) h) (Ioo_subset_Ioo (neg_le_neg h) h)

theorem disk_nhds {r : ℝ} (h : 0 < r) : disk r ∈ 𝓝 (0 : Plane) :=
  open_box.mem_nhds ⟨⟨neg_lt_zero.mpr h, h⟩, neg_lt_zero.mpr h, h⟩

theorem disk_abs {p : Plane} {r : ℝ} : p ∈ disk r ↔ |p.1| < r ∧ |p.2| < r := by
  simp [disk, box, abs_lt]

theorem square_abs {p : Plane} : p ∈ square ↔ |p.1| ≤ 1 ∧ |p.2| ≤ 1 := by
  simp only [square, mem_prod, mem_Icc, abs_le]

variable {X : Type*} [TopologicalSpace X] [T2Space X]

theorem Chart.exit (j : Chart X) {f : ℝ → X} (hf : Continuous f)
    (h₀ : f 0 ∈ j '' disk 1) (h₁ : f 1 ∉ range j) :
    ∃ b ∈ Icc (0 : ℝ) 1, ∃ γ : ℝ → Plane, ContinuousOn γ (Icc 0 b) ∧
      MapsTo γ (Icc 0 b) square ∧ γ b ∉ disk 1 ∧ ∀ z ∈ Icc 0 b, j (γ z) = f z := by
  have ho : IsOpen (j '' disk 1) := j.embedding.isOpenMap _ open_box
  have he : IsCompact (Icc (0 : ℝ) 1 ∩ f ⁻¹' (j '' disk 1)ᶜ) :=
    isCompact_Icc.inter_right (ho.isClosed_compl.preimage hf)
  obtain ⟨b, ⟨hb, h⟩, hm⟩ := he.exists_isLeast
    ⟨1, right_mem_Icc.mpr zero_le_one, fun e ↦ h₁ (image_subset_range _ _ e)⟩
  change f b ∉ j '' disk 1 at h
  have hn : 0 ≠ b := by rintro rfl; exact h h₀
  have hsub : MapsTo f (Ico 0 b) (j '' disk 1) := by
    intro z hz
    by_contra e
    exact hz.2.not_ge (hm ⟨⟨hz.1, hz.2.le.trans hb.2⟩, e⟩)
  have hs : MapsTo f (Icc 0 b) (j '' square) := by
    have hK : IsCompact square := isCompact_Icc.prod isCompact_Icc
    have hd : disk 1 ⊆ square := prod_mono Ioo_subset_Icc_self Ioo_subset_Icc_self
    rw [← closure_Ico hn]
    exact closure_minimal (hsub.mono_right (image_mono hd))
      ((hK.image j.embedding.continuous).isClosed.preimage hf)
  let γ := Function.invFun j ∘ f
  have hj : ∀ z ∈ Icc 0 b, j (γ z) = f z := fun z hz ↦
    Function.invFun_eq (image_subset_range _ _ (hs hz))
  refine ⟨b, hb, γ, ?_, ?_, ?_, hj⟩
  · intro z hz
    apply j.embedding.tendsto_nhds_iff.mpr
    rw [hj z hz]
    apply Tendsto.congr' _ (show Tendsto f (𝓝[Icc 0 b] z) (𝓝 (f z)) from hf.continuousWithinAt)
    exact eventuallyEq_of_mem self_mem_nhdsWithin (fun _ hw ↦ (hj _ hw).symm)
  · intro z hz
    obtain ⟨p, hp, he'⟩ := hs hz
    rw [j.embedding.injective ((hj z hz).trans he'.symm)]
    exact hp
  intro he'
  exact h ⟨_, he', hj _ (right_mem_Icc.mpr hb.1)⟩

end

/-!
## Choosing an exit direction

Interchanging the coordinates and negating both coordinates give
four changes of chart. Any point of the square boundary becomes a
point of the right edge in one of them.
-/

section

/-- Swap the coordinates and, independently, negate them. -/
def direction (i : Bool × Bool) : Motion :=
  (if i.1 then Homeomorph.prodComm ℝ ℝ else Homeomorph.refl Plane).trans
    (if i.2 then Homeomorph.neg Plane else Homeomorph.refl Plane)

theorem direction_disk (i : Bool × Bool) (r : ℝ) : MapsTo (direction i) (disk r) (disk r) := by
  intro p hp
  rw [disk_abs] at hp ⊢
  rcases i with ⟨(_|_), (_|_)⟩ <;> simp [direction] <;> tauto

theorem direction_square (i : Bool × Bool) : MapsTo (direction i) square square := by
  intro p hp
  rw [square_abs] at hp ⊢
  rcases i with ⟨(_|_), (_|_)⟩ <;> simp [direction] <;> tauto

theorem direction_right {p : Plane} (h : p ∉ disk 1) :
    ∃ i : Bool × Bool, 1 ≤ (direction i p).1 := by
  rw [disk_abs, abs_lt, abs_lt] at h
  by_cases h₁ : 1 ≤ p.1
  · exact ⟨(false, false), h₁⟩
  by_cases h₂ : p.1 ≤ -1
  · exact ⟨(false, true), show 1 ≤ -p.1 by linarith⟩
  by_cases h₃ : 1 ≤ p.2
  · exact ⟨(true, false), h₃⟩
  have h₄ : p.2 ≤ -1 := le_of_not_gt fun he ↦
    h ⟨⟨not_le.mp h₂, not_le.mp h₁⟩, he, not_le.mp h₃⟩
  exact ⟨(true, true), show 1 ≤ -p.2 by linarith⟩

variable {X : Type*} [TopologicalSpace X]

/-- Precompose by a change of direction. -/
def Chart.face (j : Chart X) (i : Bool × Bool) : Chart X :=
  ⟨j ∘ (direction i).symm, j.embedding.comp (direction i).symm.isOpenEmbedding⟩

theorem Chart.face_apply (j : Chart X) (i : Bool × Bool) (p : Plane) :
    j.face i (direction i p) = j p := congrArg j ((direction i).symm_apply_apply p)

theorem Chart.face_image {r : ℝ} (j : Chart X) (i : Bool × Bool) :
    j '' disk r ⊆ j.face i '' disk r := by
  rintro _ ⟨p, hp, rfl⟩
  exact ⟨_, direction_disk i r hp, j.face_apply i p⟩

theorem Chart.mem {j : Chart X} {p : Plane} {U : Set Plane} (h : j p ∈ j '' U) : p ∈ U := by
  obtain ⟨q, hq, hq'⟩ := h
  exact (j.embedding.injective hq') ▸ hq

end

end
end TopologyByExample.SurfaceMinimal
