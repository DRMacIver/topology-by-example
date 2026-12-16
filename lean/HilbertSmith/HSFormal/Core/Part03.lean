/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part02
public import Mathlib.Algebra.Group.Pi.Units
public import Mathlib.Analysis.Convex.Topology

/-!
# `HSFormal.Core.Part03`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.BoundaryReduction
section _Consolidated_001

@[expose] public section

/-!
# Section 12, last paragraph: manifolds with boundary

This file formalizes the boundary step of Section 12 of `fullHS_final.md` (L1134). For a
connected manifold `M` modelled on the half-space `EuclideanHalfSpace d` (`d ≥ 1`), the
*topological interior* `topInterior d M` (points with an open neighbourhood homeomorphic to an
open subset of `ℝ^d`) is open, dense, connected, a boundaryless `d`-manifold, and preserved by
every homeomorphism, so an effective action of a group on `M` restricts to an effective action
on it. Using the topological interior (instead of local homology, as in the manuscript) makes
homeomorphism invariance immediate; the connectedness argument is the closure sandwich
`Q ⊆ N ∩ Int M ⊆ closure Q` for the open half-ball `Q` of a boundary chart.

Main results: `HSFormal.hilbertSmithWithBoundary_of_hilbertSmith`,
`HSFormal.padicExclusionWithBoundary_of_padicExclusion`, and the assembled top-level reduction
`HSFormal.hilbertSmith_all_of_padicExclusion`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter Function
open Topology

namespace HSFormal

section TopInterior

variable (d : ℕ) (M : Type*) [TopologicalSpace M]

/-- The topological interior of a space of dimension `d`: points lying in the source of some
open partial homeomorphism to `ℝ^d`, i.e. having an open neighbourhood homeomorphic to an open
subset of `ℝ^d`. -/
def topInterior : Set M :=
  {x | ∃ e : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin d)), x ∈ e.source}

variable {d M}

theorem isOpen_topInterior : IsOpen (topInterior d M) :=
  isOpen_iff_forall_mem_open.2 fun _ ⟨e, hx⟩ => ⟨e.source, fun _ hy => ⟨e, hy⟩, e.open_source, hx⟩

/-- Homeomorphisms preserve the topological interior. -/
theorem homeomorph_mem_topInterior (h : M ≃ₜ M) {x : M} (hx : x ∈ topInterior d M) :
    h x ∈ topInterior d M := by
  obtain ⟨e, he⟩ := hx
  exact ⟨h.symm.toOpenPartialHomeomorph.trans e, by simpa using he⟩

variable (d M)

/-- The topological interior is a boundaryless topological `d`-manifold. -/
@[instance_reducible] noncomputable def topInteriorChartedSpace :
    ChartedSpace (EuclideanSpace ℝ (Fin d)) (topInterior d M) where
  atlas := range fun x : topInterior d M =>
    (x.2.choose).subtypeRestr (s := ⟨topInterior d M, isOpen_topInterior⟩) ⟨x⟩
  chartAt x := (x.2.choose).subtypeRestr (s := ⟨topInterior d M, isOpen_topInterior⟩) ⟨x⟩
  mem_chart_source x := by
    rw [OpenPartialHomeomorph.subtypeRestr_source]
    exact x.2.choose_spec
  chart_mem_atlas x := mem_range_self x

end TopInterior

section Action

variable {d : ℕ} {M : Type*} [TopologicalSpace M] {G : Type*} [Group G] [MulAction G M]
  [ContinuousConstSMul G M]

@[to_additive]
theorem smul_mem_topInterior (g : G) {x : M} (hx : x ∈ topInterior d M) :
    g • x ∈ topInterior d M :=
  homeomorph_mem_topInterior (Homeomorph.smul g) hx

variable (d M G) in
/-- The restriction of an action by homeomorphisms to the topological interior. -/
@[to_additive (attr := instance_reducible) /-- The restriction of an additive action by homeomorphisms to the topological
interior. -/]
def topInteriorMulAction : MulAction G (topInterior d M) where
  smul g x := ⟨g • x.1, smul_mem_topInterior g x.2⟩
  one_smul x := Subtype.ext (one_smul G x.1)
  mul_smul g h x := Subtype.ext (mul_smul g h x.1)

@[to_additive]
theorem topInterior_continuousSMul [TopologicalSpace G] [ContinuousSMul G M] :
    letI := topInteriorMulAction d M G
    ContinuousSMul G (topInterior d M) :=
  letI := topInteriorMulAction d M G
  ⟨((continuous_fst.smul (continuous_subtypeVal.comp continuous_snd)).subtype_mk _)⟩

@[to_additive]
theorem topInterior_faithfulSMul [T2Space M] [FaithfulSMul G M]
    (hdense : Dense (topInterior d M)) :
    letI := topInteriorMulAction d M G
    FaithfulSMul G (topInterior d M) := by
  let := topInteriorMulAction d M G
  refine ⟨fun {g₁ g₂} h => eq_of_smul_eq_smul (α := M) fun y => ?_⟩
  have := (continuous_const_smul g₁).ext_on hdense (continuous_const_smul g₂)
    fun x hx => congrArg Subtype.val (h ⟨x, hx⟩)
  exact congrFun this y

end Action

section HalfSpace

variable {d : ℕ} [NeZero d]

/-- The open half-space `{0 < x₀}` inside the half-space model. -/
def posHalf (d : ℕ) [NeZero d] : Set (EuclideanHalfSpace d) := {z | 0 < z.1 0}

theorem isOpen_posHalf : IsOpen (posHalf d) :=
  isOpen_lt continuous_const (by fun_prop)

theorem posHalf_isOpenEmbedding :
    IsOpenEmbedding (fun z : posHalf d => (z.1.1 : EuclideanSpace ℝ (Fin d))) := by
  refine ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, ?_⟩
  have : range (fun z : posHalf d => (z.1.1 : EuclideanSpace ℝ (Fin d))) =
      {v | 0 < v 0} := by
    ext v
    refine ⟨?_, fun hv => ⟨⟨⟨v, hv.le⟩, hv⟩, rfl⟩⟩
    rintro ⟨z, rfl⟩
    exact z.2
  rw [this]
  exact isOpen_lt continuous_const (by fun_prop)

instance : Nonempty (posHalf d) :=
  ⟨⟨⟨EuclideanSpace.single 0 1, by simp⟩, by simp [posHalf]⟩⟩

/-- The open half-space of the model, as an open partial homeomorphism to `ℝ^d`. -/
noncomputable def posHalfChart (d : ℕ) [NeZero d] :
    OpenPartialHomeomorph (EuclideanHalfSpace d) (EuclideanSpace ℝ (Fin d)) :=
  (posHalf_isOpenEmbedding.toOpenPartialHomeomorph _).lift_openEmbedding
    isOpen_posHalf.isOpenEmbedding_subtypeVal

theorem posHalf_subset_source : posHalf d ⊆ (posHalfChart d).source :=
  fun z hz => ⟨⟨z, hz⟩, mem_univ _, rfl⟩

/-- Every point of the half-space is a limit of points of the open half-space, along a
continuous path. -/
theorem exists_path_posHalf (z : EuclideanHalfSpace d) :
    ∃ f : ℝ → EuclideanHalfSpace d, Continuous f ∧ f 0 = z ∧ ∀ t, 0 < t → f t ∈ posHalf d := by
  refine ⟨fun t => ⟨z.1 + max t 0 • EuclideanSpace.single 0 1, ?_⟩, ?_, ?_, ?_⟩
  · have := z.2
    simp only [PiLp.add_apply, PiLp.smul_apply, PiLp.single_apply, ite_true,
      smul_eq_mul, mul_one]
    positivity
  · exact (continuous_const.add ((continuous_id.max continuous_const).smul
      continuous_const)).subtype_mk _
  · ext1; simp
  · intro t ht
    have := z.2
    simp only [posHalf, mem_ofPred_eq, PiLp.add_apply, PiLp.smul_apply,
      PiLp.single_apply, ite_true, smul_eq_mul, mul_one, max_eq_left ht.le]
    linarith

/-- For an open set `B` of the target of a chart `c` of a half-space manifold, the image of `B`
lies in the closure of the image of `B ∩ {0 < x₀}`. -/
theorem symm_image_subset_closure {M : Type*} [TopologicalSpace M]
    (c : OpenPartialHomeomorph M (EuclideanHalfSpace d)) {B : Set (EuclideanHalfSpace d)}
    (hB : IsOpen B) (hBt : B ⊆ c.target) :
    c.symm '' B ⊆ closure (c.symm '' (B ∩ posHalf d)) := by
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨f, hf, hf0, hpos⟩ := exists_path_posHalf z
  have hlim : Tendsto f (𝓝[>] 0) (𝓝 z) := hf0 ▸ hf.continuousAt.continuousWithinAt.tendsto
  refine mem_closure_of_tendsto ((c.continuousAt_symm (hBt hz)).tendsto.comp hlim) ?_
  filter_upwards [hlim (hB.mem_nhds hz), self_mem_nhdsWithin] with t hB' ht
  exact ⟨f t, ⟨hB', hpos t ht⟩, rfl⟩

/-- Chart points with positive first coordinate are interior points. -/
theorem symm_image_posHalf_subset_topInterior {M : Type*} [TopologicalSpace M]
    (c : OpenPartialHomeomorph M (EuclideanHalfSpace d)) :
    c.symm '' (c.target ∩ posHalf d) ⊆ topInterior d M := by
  rintro _ ⟨z, ⟨hzt, hzp⟩, rfl⟩
  refine ⟨c.trans (posHalfChart d), ?_⟩
  simp only [OpenPartialHomeomorph.trans_source, mem_inter_iff, mem_preimage]
  exact ⟨c.map_target hzt, by rw [c.right_inv hzt]; exact posHalf_subset_source hzp⟩

variable {M : Type*} [TopologicalSpace M] [ChartedSpace (EuclideanHalfSpace d) M]

/-- The topological interior of a half-space manifold is dense. -/
theorem dense_topInterior : Dense (topInterior d M) := by
  intro x
  set c := chartAt (EuclideanHalfSpace d) x
  have hx : x ∈ c.symm '' c.target := ⟨c x, c.map_source (mem_chart_source _ x), c.left_inv
    (mem_chart_source _ x)⟩
  exact closure_mono (symm_image_posHalf_subset_topInterior c)
    (symm_image_subset_closure c c.open_target subset_rfl hx)

/-- Every point has an open neighbourhood whose intersection with the interior is preconnected:
for a convex chart ball `B`, `Q = c⁻¹(B ∩ {0 < x₀}) ⊆ c⁻¹(B) ∩ Int M ⊆ closure Q`. -/
theorem exists_isPreconnected_inter_topInterior (x : M) :
    ∃ N : Set M, IsOpen N ∧ x ∈ N ∧ IsPreconnected (N ∩ topInterior d M) := by
  set c := chartAt (EuclideanHalfSpace d) x
  have hxs : x ∈ c.source := mem_chart_source _ x
  obtain ⟨t, ht, htt⟩ : ∃ t ∈ 𝓝 (c x).1, Subtype.val ⁻¹' t ⊆ c.target := by
    have := c.open_target.mem_nhds (c.map_source hxs)
    have he : IsInducing (fun z : EuclideanHalfSpace d => z.1) := ⟨rfl⟩
    have eq := he.nhds_eq_comap (c x)
    rw [eq, mem_comap] at this; exact this
  obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.1 ht
  set B : Set (EuclideanHalfSpace d) := Subtype.val ⁻¹' Metric.ball (c x).1 r
  have hB : IsOpen B := Metric.isOpen_ball.preimage continuous_subtypeVal
  have hBt : B ⊆ c.target := (preimage_mono hrt).trans htt
  have hpc : IsPreconnected (B ∩ posHalf d) := by
    have he : IsInducing (fun z : EuclideanHalfSpace d => z.1) := ⟨rfl⟩
    apply he.isPreconnected_image.mp
    have : Subtype.val '' (B ∩ posHalf d) = Metric.ball (c x).1 r ∩ {v | 0 < v 0} := by
      ext v
      refine ⟨?_, fun hv => ⟨⟨v, hv.2.le⟩, ⟨hv.1, hv.2⟩, rfl⟩⟩
      rintro ⟨z, ⟨hzB, hzp⟩, rfl⟩
      exact ⟨hzB, hzp⟩
    have hconv : Convex ℝ {v : EuclideanSpace ℝ (Fin d) | 0 < v 0} :=
      convex_halfSpace_gt (f := fun v : EuclideanSpace ℝ (Fin d) => v 0)
        ⟨fun _ _ => rfl, fun _ _ => rfl⟩ 0
    have h2 : IsPreconnected
        (Metric.ball (c x).1 r ∩ {v : EuclideanSpace ℝ (Fin d) | 0 < v 0}) :=
      ((convex_ball _ _).inter hconv).isPreconnected
    convert h2 using 1
  refine ⟨c.source ∩ c ⁻¹' B, c.isOpen_inter_preimage hB, ⟨hxs, ?_⟩, ?_⟩
  · simp [B, hr]
  rw [← c.symm_image_eq_source_inter_preimage hBt]
  refine (hpc.image _ (c.continuousOn_symm.mono (inter_subset_left.trans hBt))).subset_closure
    (subset_inter (image_mono inter_subset_left) ?_)
    (inter_subset_left.trans (symm_image_subset_closure c hB hBt))
  exact (image_mono (inter_subset_inter_left _ hBt)).trans
    (symm_image_posHalf_subset_topInterior c)

end HalfSpace

/-- A dense subset of a preconnected space is preconnected as soon as every point has an open
neighbourhood meeting it in a preconnected set. -/
theorem isPreconnected_of_dense_of_local {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]
    {I : Set X} (hI : Dense I) (hloc : ∀ x, ∃ N, IsOpen N ∧ x ∈ N ∧ IsPreconnected (N ∩ I)) :
    IsPreconnected I := by
  rw [isPreconnected_iff_subset_of_disjoint]
  intro u v hu hv hIuv hIuv'
  by_contra hcon
  rw [not_or, not_subset, not_subset] at hcon
  obtain ⟨⟨b, hbI, hbu⟩, ⟨a, haI, hav⟩⟩ := hcon
  let A := {x | ∃ N, IsOpen N ∧ x ∈ N ∧ N ∩ I ⊆ u}
  let B := {x | ∃ N, IsOpen N ∧ x ∈ N ∧ N ∩ I ⊆ v}
  have hA : IsOpen A := isOpen_iff_forall_mem_open.2 fun x ⟨N, hN, hxN, hNu⟩ =>
    ⟨N, fun y hy => ⟨N, hN, hy, hNu⟩, hN, hxN⟩
  have hB : IsOpen B := isOpen_iff_forall_mem_open.2 fun x ⟨N, hN, hxN, hNv⟩ =>
    ⟨N, fun y hy => ⟨N, hN, hy, hNv⟩, hN, hxN⟩
  have hcover : univ ⊆ A ∪ B := by
    intro x _
    obtain ⟨N, hN, hxN, hpc⟩ := hloc x
    rcases isPreconnected_iff_subset_of_disjoint.1 hpc u v hu hv
        (fun y hy => hIuv hy.2)
        (eq_empty_of_subset_empty fun y ⟨⟨_, hyI⟩, hyuv⟩ =>
          hIuv' ▸ (⟨hyI, hyuv⟩ : y ∈ I ∩ (u ∩ v))) with h | h
    · exact Or.inl ⟨N, hN, hxN, h⟩
    · exact Or.inr ⟨N, hN, hxN, h⟩
  have huA : (univ ∩ A).Nonempty := by
    have hau : a ∈ u := ((hIuv haI).resolve_right hav)
    exact ⟨a, mem_univ _, u, hu, hau, inter_subset_left⟩
  have hvB : (univ ∩ B).Nonempty := by
    have hbv : b ∈ v := ((hIuv hbI).resolve_left hbu)
    exact ⟨b, mem_univ _, v, hv, hbv, inter_subset_left⟩
  obtain ⟨x, -, ⟨N₁, hN₁, hx₁, h₁⟩, ⟨N₂, hN₂, hx₂, h₂⟩⟩ :=
    isPreconnected_univ A B hA hB hcover huA hvB
  obtain ⟨y, ⟨hy₁, hy₂⟩, hyI⟩ := hI.inter_open_nonempty (N₁ ∩ N₂) (hN₁.inter hN₂) ⟨x, hx₁, hx₂⟩
  have : y ∈ I ∩ (u ∩ v) := ⟨hyI, h₁ ⟨hy₁, hyI⟩, h₂ ⟨hy₂, hyI⟩⟩
  rw [hIuv'] at this
  exact this

section Assembly

variable {d : ℕ} [NeZero d] {M : Type} [TopologicalSpace M]
  [ChartedSpace (EuclideanHalfSpace d) M] [ConnectedSpace M]

/-- The topological interior of a connected half-space manifold is connected. -/
theorem connectedSpace_topInterior : ConnectedSpace (topInterior d M) := by
  obtain ⟨x₀⟩ : Nonempty M := inferInstance
  have hd := dense_topInterior (d := d) (M := M)
  obtain ⟨x, hx⟩ := hd.nonempty
  exact isConnected_iff_connectedSpace.mp
    ⟨⟨x, hx⟩, isPreconnected_of_dense_of_local hd exists_isPreconnected_inter_topInterior⟩

end Assembly

/-- **Section 12, boundary case** (L1134): the Hilbert–Smith statement for manifolds with
boundary follows from the boundaryless one, applied to the topological interior. -/
theorem hilbertSmithWithBoundary_of_hilbertSmith (h : HilbertSmith) :
    HilbertSmithWithBoundary := by
  intro n M _ _ _ _ _ G _ _ _ _ _ _ _ _ _
  let := topInteriorChartedSpace (n + 1) M
  have := connectedSpace_topInterior (d := n + 1) (M := M)
  let := topInteriorMulAction (n + 1) M G
  have := topInterior_continuousSMul (d := n + 1) (M := M) (G := G)
  have := topInterior_faithfulSMul (d := n + 1) (M := M) (G := G) dense_topInterior
  exact h (n + 1) (topInterior (n + 1) M) G

/-- **Section 12, boundary case** (L1134) for the p-adic exclusion. -/
theorem padicExclusionWithBoundary_of_padicExclusion (h : PadicExclusion) :
    PadicExclusionWithBoundary := by
  intro p _ n M _ _ _ _ _ _ _ hfaith
  let := topInteriorChartedSpace (n + 1) M
  have := connectedSpace_topInterior (d := n + 1) (M := M)
  let := topInteriorAddAction (n + 1) M ℤ_[p]
  have := topInterior_continuousVAdd (d := n + 1) (M := M) (G := ℤ_[p])
  have := topInterior_faithfulVAdd (d := n + 1) (M := M) (G := ℤ_[p]) dense_topInterior
  exact h p (n + 1) (topInterior (n + 1) M) inferInstance

/-- **Top-level reduction** (Section 1, L21, and Section 12): the p-adic exclusion and the
published inputs [Gol10, §8], [Lee97, Thm 3.1], [Pa18, Theorem (Newman)] give the
Hilbert–Smith statement and the p-adic exclusion for connected manifolds with or without
boundary. -/
theorem hilbertSmith_all_of_padicExclusion (hNSS : NSSIsLie) (hLee : CompactNonLieContainsPadic)
    (hNewman : UniformNewman) (hP : PadicExclusion) :
    HilbertSmith ∧ HilbertSmithWithBoundary ∧ PadicExclusionWithBoundary :=
  have hHS := hilbertSmith_of_padicExclusion hNSS hLee hNewman hP
  ⟨hHS, hilbertSmithWithBoundary_of_hilbertSmith hHS,
    padicExclusionWithBoundary_of_padicExclusion hP⟩

end HSFormal

end

end _Consolidated_001

-- Source: HSFormal.TailGroups
section _Consolidated_002

@[expose] public section

/-!
# Section 7: the finite groups `G_i = H/K_i`

The sequence of finite groups of (7.9) (`fullHS_final.md` L531–535), as multiplicative groups for
the asymptotic categories of §§2–6, from `d : FixedData p n M`. The depths are
`ℓ_i = j + (i + 1)`, so `K_i = H_{ℓ_i} ⊆ H'` and `G_i = H/K_i ≅ C_{p^{i+1}}`.

* `PadicTail.subgroup`: an additive subgroup `A ≤ ℤ_[p]` as a subgroup of the tail `H_j`.
* `FixedData.K`, `FixedData.G`, `FixedData.toG : H →* G_i`.
* `FixedData.π i : G_i →* C_p` induced by `χ`; `FixedData.P i = ker π_i = H'/K_i` (`P_eq_map`).
* `FixedData.gen i`, the class of `p^j`: it generates `G_i` and lies outside `P_i` (§6, L450).
* `FixedData.card_G : Fintype.card (G i) = p ^ (i + 1)`; `FixedData.q i = |G_i|` (10.2).
* `FixedData.rep`: representatives `h_g ∈ H` with `h_1 = 1`, `h_g h_h = h_{gh} k_{g,h}`,
  `k_{g,h} ∈ K_i` (L610) and `χ(h_g) = π_i(g)`.
* `FixedData.eventually_K_displacement_lt`: the displacement of `K_i` on `Q` tends to zero
  (L536, L612).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Filter

namespace HSFormal

variable {p : ℕ} [Fact p.Prime]

theorem pow_mem_padicPowerSubgroup_iff {l m : ℕ} :
    (p : ℤ_[p]) ^ m ∈ padicPowerSubgroup p l ↔ l ≤ m := by
  rw [← padicPowerSubgroup_le_iff (p := p)]
  exact ((Submodule.toAddSubgroup_le _ _).trans (Ideal.span_singleton_le_iff_mem _)).symm

namespace PadicTail

variable {j : ℕ}

@[simp]
theorem val_inv (g : PadicTail p j) : (g⁻¹).val = -g.val := rfl

@[simp]
theorem val_pow (g : PadicTail p j) (m : ℕ) : (g ^ m).val = m • g.val := by
  induction m with
  | zero => simp
  | succ m ih => rw [pow_succ, val_mul, ih, succ_nsmul]

/-- An additive subgroup `A ≤ ℤ_[p]` as a subgroup of the multiplicative tail (it is `A ∩ H_j`). -/
def subgroup (A : AddSubgroup ℤ_[p]) : Subgroup (PadicTail p j) where
  carrier := {g | g.val ∈ A}
  one_mem' := A.zero_mem
  mul_mem' ha hb := A.add_mem ha hb
  inv_mem' ha := A.neg_mem ha

@[simp]
theorem mem_subgroup {A : AddSubgroup ℤ_[p]} {g : PadicTail p j} : g ∈ subgroup A ↔ g.val ∈ A :=
  Iff.rfl

theorem subgroup_mono {A B : AddSubgroup ℤ_[p]} (h : A ≤ B) :
    subgroup (j := j) A ≤ subgroup B := fun _ hg => h hg

/-- The generator `p^j` of `H_j`. -/
def gen (p : ℕ) [Fact p.Prime] (j : ℕ) : PadicTail p j :=
  mk ((p : ℤ_[p]) ^ j) (Ideal.mem_span_singleton_self _)

@[simp]
theorem val_gen : (gen p j).val = (p : ℤ_[p]) ^ j := rfl

theorem val_gen_pow (m : ℕ) : (gen p j ^ m).val = (m : ℤ_[p]) * (p : ℤ_[p]) ^ j := by
  rw [val_pow, val_gen, nsmul_eq_mul]

theorem gen_pow_pow_mem_iff {l k : ℕ} :
    gen p j ^ (p ^ k) ∈ subgroup (padicPowerSubgroup p l) ↔ l ≤ j + k := by
  rw [mem_subgroup, val_gen_pow, Nat.cast_pow, ← pow_add, add_comm k,
    pow_mem_padicPowerSubgroup_iff]

/-- Every `h ∈ H_j` is `m p^j` modulo `H_{j+a}`, with `m < p^a`. -/
theorem exists_gen_pow (a : ℕ) (g : PadicTail p j) :
    ∃ m < p ^ a, (g⁻¹ * gen p j ^ m) ∈ subgroup (padicPowerSubgroup p (j + a)) := by
  obtain ⟨c, hc⟩ := Ideal.mem_span_singleton'.1 g.val_mem
  obtain ⟨e, he⟩ := Ideal.mem_span_singleton'.1 (PadicInt.appr_spec a c)
  refine ⟨c.appr a, PadicInt.appr_lt c a, ?_⟩
  rw [mem_subgroup, val_mul, val_inv, val_gen_pow, ← hc]
  refine Ideal.mem_span_singleton'.2 ⟨-e, ?_⟩
  rw [pow_add, show -(c * (p : ℤ_[p]) ^ j) + (c.appr a : ℤ_[p]) * (p : ℤ_[p]) ^ j =
    -((c - c.appr a) * (p : ℤ_[p]) ^ j) by ring, ← he]
  ring

end PadicTail

namespace FixedData

variable {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M] (d : FixedData p n M)

/-! ### `K_i`, `G_i = H/K_i`, `π_i` and `P_i` (7.9) -/

/-- The depth `ℓ_i = j + (i + 1)` of `K_i = H_{ℓ_i}` (7.9). -/
def depth (i : ℕ) : ℕ := d.j + (i + 1)

theorem tendsto_depth : Tendsto d.depth atTop atTop :=
  tendsto_atTop_atTop.2 fun b => ⟨b, fun i hi => by simp only [depth]; omega⟩

/-- `K_i = H_{ℓ_i}`, a subgroup of `H = H_j` (7.9). -/
def K (i : ℕ) : Subgroup (PadicTail p d.j) := PadicTail.subgroup (padicPowerSubgroup p (d.depth i))

theorem mem_K {i : ℕ} {g : PadicTail p d.j} :
    g ∈ d.K i ↔ g.val ∈ padicPowerSubgroup p (d.depth i) :=
  Iff.rfl

/-- `K_i ⊆ H'` (7.9). -/
theorem K_le_H' (i : ℕ) : d.K i ≤ PadicTail.subgroup d.H' :=
  PadicTail.subgroup_mono (d.tail_le_H' (by simp [depth]))

theorem ker_χ : d.χ.ker = PadicTail.subgroup d.H' := by
  ext g
  exact d.χ_eq_one_iff

theorem K_le_ker_χ (i : ℕ) : d.K i ≤ d.χ.ker := d.ker_χ ▸ d.K_le_H' i

/-- `G_i = H/K_i` (7.9). -/
def G (i : ℕ) : Type := PadicTail p d.j ⧸ d.K i

instance (i : ℕ) : CommGroup (d.G i) := inferInstanceAs (CommGroup (PadicTail p d.j ⧸ d.K i))

/-- The quotient map `H → G_i = H/K_i`. -/
def toG (i : ℕ) : PadicTail p d.j →* d.G i := QuotientGroup.mk' (d.K i)

theorem toG_surjective (i : ℕ) : Function.Surjective (d.toG i) := QuotientGroup.mk'_surjective _

theorem toG_eq_one_iff {i : ℕ} {g : PadicTail p d.j} : d.toG i g = 1 ↔ g ∈ d.K i :=
  QuotientGroup.eq_one_iff g

theorem toG_eq_toG_iff {i : ℕ} {g h : PadicTail p d.j} :
    d.toG i g = d.toG i h ↔ g⁻¹ * h ∈ d.K i :=
  QuotientGroup.eq

/-- `π_i : G_i → C_p`, induced by the quotient character `χ` (L45, L531–535). -/
def π (i : ℕ) : d.G i →* d.Cp := QuotientGroup.lift (d.K i) d.χ (d.K_le_ker_χ i)

@[simp]
theorem π_toG (i : ℕ) (g : PadicTail p d.j) : d.π i (d.toG i g) = d.χ g := rfl

theorem π_comp_toG (i : ℕ) : (d.π i).comp (d.toG i) = d.χ := rfl

theorem π_surjective (i : ℕ) : Function.Surjective (d.π i) := fun c => by
  obtain ⟨g, rfl⟩ := d.χ_surjective c
  exact ⟨d.toG i g, rfl⟩

/-- `P_i = ker π_i` (L45, L531–535); it is `H'/K_i` by `P_eq_map`. -/
def P (i : ℕ) : Subgroup (d.G i) := (d.π i).ker

instance (i : ℕ) : (d.P i).Normal := MonoidHom.normal_ker _

theorem mem_P {i : ℕ} {g : d.G i} : g ∈ d.P i ↔ d.π i g = 1 := Iff.rfl

theorem toG_mem_P {i : ℕ} {g : PadicTail p d.j} : d.toG i g ∈ d.P i ↔ g.val ∈ d.H' :=
  d.χ_eq_one_iff

/-- `P_i = H'/K_i` (7.9). -/
theorem P_eq_map (i : ℕ) : d.P i = (PadicTail.subgroup d.H').map (d.toG i) := by
  have := QuotientGroup.ker_lift (d.K i) d.χ (d.K_le_ker_χ i)
  rw [ker_χ] at this
  exact this

/-! ### `G_i` is cyclic of order `p^(i+1)` -/

/-- The generator of `G_i`: the class of `p^j`. -/
def gen (i : ℕ) : d.G i := d.toG i (PadicTail.gen p d.j)

theorem exists_gen_pow (i : ℕ) (g : d.G i) : ∃ m < p ^ (i + 1), d.gen i ^ m = g := by
  obtain ⟨g, rfl⟩ := d.toG_surjective i g
  obtain ⟨m, hm, hK⟩ := PadicTail.exists_gen_pow (i + 1) g
  exact ⟨m, hm, (map_pow _ _ m).symm.trans (d.toG_eq_toG_iff.2 hK).symm⟩

theorem mem_zpowers_gen {i : ℕ} (g : d.G i) : g ∈ Subgroup.zpowers (d.gen i) := by
  obtain ⟨m, -, rfl⟩ := d.exists_gen_pow i g
  exact Subgroup.npow_mem_zpowers _ m

theorem zpowers_gen (i : ℕ) : Subgroup.zpowers (d.gen i) = ⊤ :=
  eq_top_iff.2 fun g _ => d.mem_zpowers_gen g

instance (i : ℕ) : IsCyclic (d.G i) := ⟨⟨d.gen i, fun g => d.mem_zpowers_gen g⟩⟩

theorem gen_pow_pow_eq_one_iff {i k : ℕ} : d.gen i ^ (p ^ k) = 1 ↔ i + 1 ≤ k := by
  rw [gen, ← map_pow, toG_eq_one_iff, K, PadicTail.gen_pow_pow_mem_iff, depth]
  omega

theorem orderOf_gen (i : ℕ) : orderOf (d.gen i) = p ^ (i + 1) :=
  orderOf_eq_prime_pow (by rw [gen_pow_pow_eq_one_iff]; omega) (by rw [gen_pow_pow_eq_one_iff])

theorem natCard_G (i : ℕ) : Nat.card (d.G i) = p ^ (i + 1) :=
  (orderOf_eq_card_of_forall_mem_zpowers d.mem_zpowers_gen).symm.trans (d.orderOf_gen i)

instance (i : ℕ) : Finite (d.G i) :=
  Nat.finite_of_card_ne_zero (by rw [natCard_G]; exact pow_ne_zero _ (Fact.out : p.Prime).ne_zero)

instance (i : ℕ) : Fintype (d.G i) := Fintype.ofFinite _

instance (i : ℕ) : DecidableEq (d.G i) := Classical.decEq _

instance (i : ℕ) : Fintype (d.G i ⧸ d.P i) := Fintype.ofFinite _

/-- `|G_i| = p^(i+1)`, the form used in Theorem 6.3 (`prime_dvd_ratSignature_of_annihilation`). -/
theorem card_G (i : ℕ) : Fintype.card (d.G i) = p ^ (i + 1) := by
  rw [← Nat.card_eq_fintype_card, natCard_G]

/-- `G_i = C_{p^{a_i}}` with `a_i = i + 1` (L45). -/
def mulEquivZMod (i : ℕ) : d.G i ≃* Multiplicative (ZMod (p ^ (i + 1))) :=
  mulEquivOfCyclicCardEq (by rw [natCard_G, Nat.card_eq_fintype_card, Fintype.card_multiplicative,
    ZMod.card])

/-- The generator lies outside `P_i` (§6, L444–450). -/
theorem gen_notMem_P (i : ℕ) : d.gen i ∉ d.P i := by
  rw [gen, toG_mem_P, PadicTail.val_gen, pow_mem_padicPowerSubgroup_iff]
  omega

theorem π_gen_ne_one (i : ℕ) : d.π i (d.gen i) ≠ 1 := d.gen_notMem_P i

/-- `[G_i : P_i] = p` (L45). -/
theorem index_P (i : ℕ) : (d.P i).index = p := by
  rw [P, Subgroup.index_ker, MonoidHom.range_eq_top.2 (d.π_surjective i), Subgroup.card_top,
    card_Cp]

/-- `G_i/P_i ≅ C_p` (L45). -/
def quotientPEquiv (i : ℕ) : d.G i ⧸ d.P i ≃* d.Cp :=
  QuotientGroup.quotientKerEquivOfSurjective _ (d.π_surjective i)

/-! ### The central sequence `q_i = |G_i|` (10.2) -/

/-- `q_i = |G_i|` (10.2), as a rational sequence. -/
def q (i : ℕ) : ℚ := Fintype.card (d.G i)

theorem q_eq (i : ℕ) : d.q i = (p : ℚ) ^ (i + 1) := by
  rw [q, card_G, Nat.cast_pow]

theorem q_pos (i : ℕ) : 0 < d.q i := by
  rw [q_eq]
  exact pow_pos (Nat.cast_pos.2 (Fact.out : p.Prime).pos) _

theorem q_ne_zero (i : ℕ) : d.q i ≠ 0 := (d.q_pos i).ne'

theorem isUnit_q : IsUnit d.q := Pi.isUnit_iff.2 fun i => (d.q_ne_zero i).isUnit

/-! ### Coset representatives `h_g ∈ H` (L610) -/

open Classical in
/-- Representatives `h_g ∈ H` of `g ∈ G_i`, with `h_1 = 1` (L610). -/
def rep (i : ℕ) (g : d.G i) : PadicTail p d.j :=
  if g = 1 then 1 else Function.surjInv (d.toG_surjective i) g

@[simp]
theorem toG_rep (i : ℕ) (g : d.G i) : d.toG i (d.rep i g) = g := by
  unfold rep
  split_ifs with h
  · rw [h, map_one]
  · exact Function.surjInv_eq _ g

@[simp]
theorem rep_one (i : ℕ) : d.rep i 1 = 1 := ite_eq_left rfl

/-- `χ(h_g) = π_i(g)`. -/
@[simp]
theorem χ_rep (i : ℕ) (g : d.G i) : d.χ (d.rep i g) = d.π i g := by
  rw [← π_toG, toG_rep]

/-- `k_{g,h} = h_{gh}⁻¹ h_g h_h` (L610). -/
def cocycle (i : ℕ) (g h : d.G i) : PadicTail p d.j := (d.rep i (g * h))⁻¹ * (d.rep i g * d.rep i h)

/-- `k_{g,h} ∈ K_i` (L610). -/
theorem cocycle_mem_K (i : ℕ) (g h : d.G i) : d.cocycle i g h ∈ d.K i := by
  rw [cocycle, ← toG_eq_toG_iff, map_mul, toG_rep, toG_rep, toG_rep]

/-- `h_g h_h = h_{gh} k_{g,h}` (L610). -/
theorem rep_mul_rep (i : ℕ) (g h : d.G i) :
    d.rep i g * d.rep i h = d.rep i (g * h) * d.cocycle i g h := by
  rw [cocycle, mul_inv_cancel_left]

theorem val_rep_add_val_rep (i : ℕ) (g h : d.G i) :
    (d.rep i g).val + (d.rep i h).val = (d.rep i (g * h)).val + (d.cocycle i g h).val := by
  rw [← PadicTail.val_mul, ← PadicTail.val_mul, rep_mul_rep]

theorem rep_smul_rep_smul (i : ℕ) (g h : d.G i) (x : M) :
    d.rep i g • d.rep i h • x = d.rep i (g * h) • d.cocycle i g h • x := by
  rw [← mul_smul, ← mul_smul, rep_mul_rep]

theorem rep_eq_of_toG (i : ℕ) {g : d.G i} {h : PadicTail p d.j} (hg : d.toG i h = g) :
    (d.rep i g)⁻¹ * h ∈ d.K i := by
  rw [← toG_eq_toG_iff, toG_rep, hg]

theorem fS_rep_smul (i : ℕ) (g : d.G i) (x : M) : d.fS (d.rep i g • x) = d.fS x :=
  d.fS_smul _ x

/-- The labels `(ρ̃, f)` move by `π_i(g)` under `h_g` (L547, L735, (10.1)). -/
theorem labelMap_rep_smul (i : ℕ) (g : d.G i) (x : d.ZplusAction) :
    d.labelMap (d.rep i g • x) = d.π i g • d.labelMap x := by
  rw [labelMap_smul, χ_rep]

/-! ### Displacement of `K_i` (L536, L612) -/

section Displacement

variable [ContinuousVAdd ℤ_[p] M]

/-- `d_i = sup_{k ∈ K_i, x ∈ Q} |kx - x| → 0` on the fixed compact chart saturation `Q`
(L536, L612). -/
theorem eventually_K_displacement_lt {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in atTop, ∀ k ∈ d.K i, ∀ x ∈ d.Q,
      k • x ∈ d.φ.source ∧ ‖d.φ (k • x) - d.φ x‖ < ε :=
  (d.eventually_displacement_lt d.tendsto_depth hε).mono fun _ hi k hk x hx => hi k.val hk x hx

/-- The cocycles `k_{g,h}` have uniformly small displacement on `Q` (L612). -/
theorem eventually_cocycle_displacement_lt {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in atTop, ∀ g h : d.G i, ∀ x ∈ d.Q,
      d.cocycle i g h • x ∈ d.φ.source ∧ ‖d.φ (d.cocycle i g h • x) - d.φ x‖ < ε :=
  (d.eventually_K_displacement_lt hε).mono fun i hi g h => hi _ (d.cocycle_mem_K i g h)

end Displacement

end FixedData

end HSFormal

end
end

end _Consolidated_002

-- Source: HSFormal.WeakInputs
section _Consolidated_003

@[expose] public section

/-!
# Weakened published inputs: no Lee theorem, Newman only for prime order

This file replaces two of the published inputs of `HSFormal/Statement.lean` by weaker ones
(blueprint/inputs-assessment.md, §§2e, 3e):

* `HSFormal.CompactTorsionFreeContainsPadic` ([Tao11, Lemma 7]), a statement about compact
  groups only, replaces `HSFormal.CompactNonLieContainsPadic` ([Lee97, Thm 3.1]);
* `HSFormal.NewmanPrimeOrder` (Newman's theorem for cyclic groups of prime order, the case to
  which [Pa18, Theorem (Newman)] and [Tao11, Thms 5–6] are reduced) replaces
  `HSFormal.UniformNewman`; `HSFormal.newmanPrimeOrder_of_uniformNewman` shows it is weaker.

* `HSFormal.noSmallSubgroups_of_metric'`: no small subgroups. In `T = closure S ⊆ W` an element of
  finite order `> 1` has a power `h` of prime order `q`; all powers of `h` lie in `T ⊆ W`, so
  `h` moves `U` by less than `ε` along whole orbits, and `NewmanPrimeOrder` plus faithfulness give
  `h = 1`. Hence the compact group `T` is torsion-free, and if nontrivial it contains `ℤ_[p]`,
  contradicting `PadicExclusion`. No Lie theory is used.
* `HSFormal.hilbertSmith_all_of_padicExclusion'`: the top-level reduction from `NSSIsLie`,
  `CompactTorsionFreeContainsPadic`, `NewmanPrimeOrder` and `PadicExclusion`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter
open scoped Topology

namespace HSFormal

/-- **[Tao11, Lemma 7]**: T. Tao, *The Hilbert–Smith conjecture*, blog post, 13 Aug 2011,
https://terrytao.wordpress.com/2011/08/13/the-hilbert-smith-conjecture/ , Lemma 7: "Let `G` be a
compact first-countable group which does not contain any non-trivial periodic elements or a
continuously embedded copy of `ℤ_p` for any `p`. Then `G` is trivial." (Proof: pass to the compact
monothetic `cl ⟨g⟩` and write it, by Peter–Weyl, as a sequential inverse limit of compact abelian
Lie groups; alternatively by Pontryagin duality [HR, §§24–25]: a compact abelian group is
torsion-free iff its discrete dual is divisible, and a nonzero divisible group surjects onto
`ℚ` or some `ℤ(p^∞)`, whose duals, the solenoid `𝔸/ℚ` ⊇ `∏ₚ ℤ_p` (the profinite completion of `ℤ`) ⊇ `ℤ_p` and `ℤ_p`, then embed.)

Contrapositive form, stated conservatively: `C` is a compact Hausdorff second-countable (hence
first-countable) topological group, nontrivial and without nontrivial elements of finite order;
then some `ℤ_[p]` embeds. Since `ℤ_[p]` is compact and `C` Hausdorff, a continuous injective
homomorphism is a closed topological embedding ("continuously embedded copy"). -/
def CompactTorsionFreeContainsPadic : Prop :=
  ∀ (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C] [CompactSpace C]
    [T2Space C] [SecondCountableTopology C], Nontrivial C →
    (∀ g : C, IsOfFinOrder g → g = 1) →
    ∃ (p : ℕ) (_ : Fact p.Prime) (ι : Multiplicative ℤ_[p] →* C),
      Continuous ι ∧ Function.Injective ι

/-- **Newman's theorem for prime order** ([Pa18, Theorem (Newman)] for `G = ℤ/q`, which is the
case its proof reduces to, "the ε > 0 we produce must be independent of p"; [Tao11, Thms 5–6];
M. H. A. Newman, Quart. J. Math. 2 (1931) 1–8; A. Dress, Topology 8 (1969) 203–207). For a
nonempty open subset `U` of a connected (Hausdorff, second-countable, boundaryless, topological)
manifold `M` with a compatible metric there is `ε > 0` such that, for every prime `q`, every
homeomorphism `f` of `M` with `f^[q] = id` moving every point of `U` by less than `ε` along its
whole orbit (`dist (f^[k] x) x < ε` for all `k`, i.e. `d(x, gx) < ε` for all `g ∈ ⟨f⟩`) is the
identity. Pardon assumes only `≤ ε`; `ε` depends on `(M, d, U)`, not on `q` or `f`. (Displacement
of one step only would be false: rotations of `S¹` by `2π/q`.) A special case of
`HSFormal.UniformNewman`, see `HSFormal.newmanPrimeOrder_of_uniformNewman`. -/
def NewmanPrimeOrder : Prop :=
  ∀ (n : ℕ) (M : Type) [MetricSpace M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] (U : Set M),
    IsOpen U → U.Nonempty →
    ∃ ε > 0, ∀ q : ℕ, q.Prime → ∀ f : M ≃ₜ M, (∀ x, f^[q] x = x) →
      (∀ k : ℕ, ∀ x ∈ U, dist (f^[k] x) x < ε) → ∀ x, f x = x

/-- Sanity link: the uniform Newman theorem for compact Lie groups implies the prime-order case
(apply it to the finite discrete group generated by `f`). -/
theorem newmanPrimeOrder_of_uniformNewman (hN : UniformNewman) : NewmanPrimeOrder := by
  intro n M _ _ _ _ U hU hUne
  obtain ⟨ε, hε, hC⟩ := hN n M U hU hUne
  refine ⟨ε, hε, fun q hq f hper hdisp => ?_⟩
  set σ : Equiv.Perm M := f.toEquiv
  have hσpow : ∀ k : ℕ, ⇑(σ ^ k) = (⇑f)^[k] := fun k => Equiv.Perm.coe_pow σ k
  have hσfin : IsOfFinOrder σ := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨q, hq.pos, Equiv.ext fun x => by rw [hσpow]; exact hper x⟩
  let C := Subgroup.zpowers σ
  let : TopologicalSpace C := ⊥
  have : DiscreteTopology C := ⟨rfl⟩
  have : Finite C := finite_zpowers.2 hσfin
  have hpow : ∀ c : C, ∃ k : ℕ, (fun x : M => c • x) = (⇑f)^[k] := by
    intro c
    obtain ⟨k, hk⟩ := (hσfin.mem_powers_iff_mem_zpowers).2 c.2
    exact ⟨k, funext fun x => by rw [Subgroup.smul_def, ← hk, Equiv.Perm.smul_def, hσpow]⟩
  have : ContinuousSMul C M := ⟨continuous_prod_of_discrete_left.2 fun c => by
    obtain ⟨k, hk⟩ := hpow c
    rw [hk]
    exact f.continuous.iterate k⟩
  have htriv := hC C (isLieGroup_of_discreteTopology C) fun c x hx => by
    obtain ⟨k, hk⟩ := hpow c
    rw [show c • x = (⇑f)^[k] x from congrFun hk x]
    exact hdisp k x hx
  intro x
  exact htriv ⟨σ, Subgroup.mem_zpowers σ⟩ x

section Reduction

variable {n : ℕ} {M : Type} {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G]

/-- An element of finite order `≠ 1` has a power of prime order. -/
theorem exists_prime_pow_ne_one {H : Type*} [Monoid H] {g : H} (hg : IsOfFinOrder g)
    (hne : g ≠ 1) : ∃ (q : ℕ) (j : ℕ), q.Prime ∧ (g ^ j) ^ q = 1 ∧ g ^ j ≠ 1 := by
  have h1 : orderOf g ≠ 1 := fun h => hne (orderOf_eq_one_iff.1 h)
  obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd h1
  have hm : 0 < orderOf g := hg.orderOf_pos
  refine ⟨q, orderOf g / q, hq, ?_, ?_⟩
  · rw [← pow_mul, Nat.div_mul_cancel hqd, pow_orderOf_eq_one]
  · exact pow_ne_one_of_lt_orderOf (Nat.div_pos (Nat.le_of_dvd hm hqd) hq.pos).ne'
      (Nat.div_lt_self hm hq.one_lt)

/-- **Step 12.R2 without Lie theory** (cf. [Tao11, §3]), for a compatible metric on `M`: the
group has no small subgroups. Take a compact neighbourhood `K` of a point, `U = interior K`, the
prime-order Newman threshold `ε` on `U`, an identity neighbourhood `V` moving `K` by less than
`ε`, and a compact identity neighbourhood `W ⊆ V`. For a subgroup `S ⊆ W`, `T = closure S ⊆ W`
is compact; every power of an element of `T` lies in `W`, so an element of prime order acts with
small displacement along whole orbits and is trivial. Thus `T` is torsion-free, and
`CompactTorsionFreeContainsPadic` with the p-adic exclusion forces `T = 1`. -/
theorem noSmallSubgroups_of_metric' (hT : CompactTorsionFreeContainsPadic)
    (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) [LocallyCompactSpace G]
    [MetricSpace M] [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] [MulAction G M] [ContinuousSMul G M] [FaithfulSMul G M] :
    NoSmallSubgroups G := by
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨x₀⟩ : Nonempty M := inferInstance
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x₀
  obtain ⟨ε, hε, hN⟩ := hNewman n M (interior K) isOpen_interior
    ⟨x₀, mem_interior_iff_mem_nhds.2 hKx⟩
  obtain ⟨V, hV, hmove⟩ := exists_mem_nhds_uniform_displacement (G := G) hK hε
  obtain ⟨W, hW, hWV, hWc⟩ := local_compact_nhds hV
  refine ⟨W, hW, fun S hS => ?_⟩
  set T := S.topologicalClosure
  have hTW : (T : Set G) ⊆ W := by
    rw [Subgroup.topologicalClosure_coe]
    exact closure_minimal hS hWc.isClosed
  have hTc : IsCompact (T : Set G) := hWc.of_isClosed_subset S.isClosed_topologicalClosure hTW
  -- an element of `T` of prime order acts trivially (Newman), hence is trivial (faithfulness)
  have hprime : ∀ h ∈ T, ∀ q : ℕ, q.Prime → h ^ q = 1 → h = 1 := by
    intro h hh q hq hpow
    have hit : ∀ (k : ℕ) (x : M), (⇑(Homeomorph.smul h))^[k] x = h ^ k • x := by
      intro k x
      have : ⇑(Homeomorph.smul (α := M) h) = fun y => h • y := funext (Homeomorph.smul_apply h)
      rw [this, smul_iterate]
    have hfix := hN q hq (Homeomorph.smul h)
      (fun x => by rw [hit, hpow, one_smul])
      (fun k x hx => by
        rw [hit]
        exact hmove _ (hWV (hTW (T.pow_mem hh k))) x (interior_subset hx))
    exact eq_of_smul_eq_smul (α := M) fun x => by
      rw [one_smul]; exact (Homeomorph.smul_apply h x).symm.trans (hfix x)
  -- hence `T` is torsion-free
  have htf : ∀ g : T, IsOfFinOrder g → g = 1 := by
    intro g hg
    by_contra hne
    obtain ⟨q, j, hq, hpow, hne'⟩ := exists_prime_pow_ne_one hg hne
    refine hne' (Subtype.ext ?_)
    refine hprime _ (g ^ j).2 q hq ?_
    rw [← Subgroup.coe_pow, hpow, Subgroup.coe_one]
  have : CompactSpace T := isCompact_iff_compactSpace.mp hTc
  have : SecondCountableTopology T := inferInstanceAs (SecondCountableTopology (T : Set G))
  refine (Subgroup.eq_bot_iff_forall S).2 fun g hg => ?_
  by_contra hg1
  have hnt : Nontrivial T :=
    ⟨⟨⟨g, S.le_topologicalClosure hg⟩, 1, fun h => hg1 (congrArg Subtype.val h)⟩⟩
  obtain ⟨p, _, ι, hcont, hinj⟩ := hT T hnt htf
  exact false_of_padic_hom hP (n := n) (M := M) (T.subtype.comp ι)
    (continuous_subtypeVal.comp hcont) (Subtype.val_injective.comp hinj)

end Reduction

/-- **Section 12 with the weakened inputs**: the boundaryless Hilbert–Smith statement follows from
the p-adic exclusion, [Gol10, §8] (`NSSIsLie`), [Tao11, Lemma 7]
(`CompactTorsionFreeContainsPadic`) and Newman's theorem for prime order (`NewmanPrimeOrder`). -/
theorem hilbertSmith_of_padicExclusion' (hNSS : NSSIsLie) (hT : CompactTorsionFreeContainsPadic)
    (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) : HilbertSmith := by
  intro n M _ _ _ _ _ G _ _ _ _ _ _ _ _ _
  refine hNSS G ?_
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  exact noSmallSubgroups_of_metric' (n := n) (M := M) hT hNewman hP

/-- **Top-level reduction with the weakened inputs**: the p-adic exclusion, `NSSIsLie`,
`CompactTorsionFreeContainsPadic` and `NewmanPrimeOrder` give the Hilbert–Smith statement and the
p-adic exclusion for connected manifolds with or without boundary. -/
theorem hilbertSmith_all_of_padicExclusion' (hNSS : NSSIsLie)
    (hT : CompactTorsionFreeContainsPadic) (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) :
    HilbertSmith ∧ HilbertSmithWithBoundary ∧ PadicExclusionWithBoundary :=
  have hHS := hilbertSmith_of_padicExclusion' hNSS hT hNewman hP
  ⟨hHS, hilbertSmithWithBoundary_of_hilbertSmith hHS,
    padicExclusionWithBoundary_of_padicExclusion hP⟩

end HSFormal

end

end _Consolidated_003

-- Source: HSFormal.MontgomeryPrime
section _Consolidated_004

@[expose] public section

/-!
# Montgomery's theorem from Newman's theorem for prime order

This file proves `HSFormal.pointwisePeriodicIsPeriodic_of_newmanPrimeOrder`: the published input
`HSFormal.PointwisePeriodicIsPeriodic` ([Mon37]) follows from `HSFormal.NewmanPrimeOrder`, used
only with *zero* displacement (Newman's second theorem, [Tao11, Thm 6]). The argument of
`HSFormal/Montgomery.lean` is repeated verbatim with `HSFormal.newman_rigidity'` in place of
`HSFormal.newman_rigidity`.

* `HSFormal.eq_of_iterate_eq_of_eqOn_open`: on a connected manifold, a continuous `H` with
  `H^[N] = id` (`N > 0`) that is the identity on a nonempty open set is the identity. Strong
  induction on `N`: for a prime `q ∣ N`, `H^[N/q]` is a homeomorphism of order dividing `q`
  fixing the open set, hence the identity by `NewmanPrimeOrder`, and `N/q < N`.
* `HSFormal.newman_rigidity'`: the same for a map restricting to a periodic map of a connected
  open subset `D` of a manifold.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter Topology

namespace HSFormal

/-- A continuous self-map `g` with `g^[k+1] = id`, as a homeomorphism (inverse `g^[k]`). -/
def homeomorphOfIterateEqId {X : Type*} [TopologicalSpace X] (g : X → X) (hg : Continuous g)
    (k : ℕ) (hper : ∀ x, g^[k + 1] x = x) : X ≃ₜ X where
  toFun := g
  invFun := g^[k]
  left_inv x := by rw [← Function.iterate_succ_apply g k x]; exact hper x
  right_inv x := by rw [← Function.iterate_succ_apply' g k x]; exact hper x
  continuous_toFun := hg
  continuous_invFun := hg.iterate k

/-- **Newman's second theorem for periodic maps** (from `NewmanPrimeOrder`, zero displacement):
on a connected manifold, a continuous `H` with `H^[N] = id` for some `N > 0` which is the
identity on a nonempty open set is the identity. -/
theorem eq_of_iterate_eq_of_eqOn_open (hN : NewmanPrimeOrder) {n : ℕ} {X : Type} [MetricSpace X]
    [SecondCountableTopology X] [ChartedSpace (EuclideanSpace ℝ (Fin n)) X] [ConnectedSpace X]
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) {H : X → X} (hH : Continuous H)
    (hfix : ∀ x ∈ U, H x = x) : ∀ N : ℕ, 0 < N → (∀ x, H^[N] x = x) → ∀ x, H x = x := by
  obtain ⟨ε, hε, hNε⟩ := hN n X U hU hUne
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro hNpos hper
    by_cases h1 : N = 1
    · subst h1; exact hper
    obtain ⟨q, hq, r, rfl⟩ := Nat.exists_prime_and_dvd h1
    have hr : 0 < r := Nat.pos_of_mul_pos_left hNpos
    have hK : ∀ x, (H^[r])^[q] x = x := fun x => by
      rw [← Function.iterate_mul, mul_comm]; exact hper x
    obtain ⟨q', rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, (Nat.succ_pred_eq_of_pos hq.pos).symm⟩
    have hKfix : ∀ x ∈ U, H^[r] x = x := fun x hx => Function.iterate_fixed (hfix x hx) r
    have hΦ := hNε (q' + 1) hq (homeomorphOfIterateEqId (H^[r]) (hH.iterate r) q' hK) hK
      (fun k x hx => by
        change dist ((H^[r])^[k] x) x < ε
        rw [Function.iterate_fixed (hKfix x hx) k, dist_self]
        exact hε)
    refine ih r ?_ hr hΦ
    have := hq.one_lt
    nlinarith

/-- **Newman's rigidity** (from `HSFormal.NewmanPrimeOrder`): a map `h` which restricts to a
periodic homeomorphism of a connected open set `D` and is the identity on a nonempty open subset
of `D` is the identity on `D`. Same statement as `HSFormal.newman_rigidity`. -/
theorem newman_rigidity' (hN : NewmanPrimeOrder) {n : ℕ} {M : Type} [TopologicalSpace M]
    [T2Space M] [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {D U : Set M} (hD : IsOpen D) (hDc : IsConnected D) (hU : IsOpen U)
    (hUD : (U ∩ D).Nonempty) {h : M → M} (hmaps : MapsTo h D D) (hcont : ContinuousOn h D)
    {m : ℕ} (hper : ∀ x ∈ D, h^[m + 1] x = x) (hfix : ∀ x ∈ U ∩ D, h x = x) :
    ∀ x ∈ D, h x = x := by
  set D' : TopologicalSpace.Opens M := ⟨D, hD⟩
  have : ConnectedSpace D' := isConnected_iff_connectedSpace.mp hDc
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace D' := TopologicalSpace.metrizableSpaceMetric D'
  let H : D' → D' := fun x => ⟨h x, hmaps x.2⟩
  have hHit : ∀ (k : ℕ) (x : D'), ((H^[k] x : D') : M) = h^[k] x := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih => intro x; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
  have hHper : ∀ x : D', H^[m + 1] x = x := fun x => Subtype.ext ((hHit _ x).trans (hper x x.2))
  have hHc : Continuous H := (hcont.domRestrict).subtype_mk _
  set U' : Set D' := Subtype.val ⁻¹' U
  have hU' : IsOpen U' := hU.preimage continuous_subtypeVal
  have hU'ne : U'.Nonempty := by
    obtain ⟨x, hxU, hxD⟩ := hUD
    exact ⟨⟨x, hxD⟩, hxU⟩
  have hid := eq_of_iterate_eq_of_eqOn_open hN (n := n) (X := D') hU' hU'ne hHc
    (fun x hx => Subtype.ext (hfix x ⟨hx, x.2⟩)) (m + 1) m.succ_pos hHper
  intro x hx
  exact congrArg Subtype.val (hid ⟨x, hx⟩)

section Montgomery

variable {M : Type} [TopologicalSpace M]

/-- **Local closedness** (Newman). If `f^[K+1] = id` near `y` and `y` is a limit of points near
which `f^[N+1] = id`, then `f^[N+1] = id` near `y`. -/
theorem mem_interior_perSet_of_mem_closure' (hN : NewmanPrimeOrder) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) {K N : ℕ} {y : M}
    (hyK : y ∈ interior (perSet f (K + 1)))
    (hyN : y ∈ closure (interior (perSet f (N + 1)))) :
    y ∈ interior (perSet f (N + 1)) := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  set C := connectedComponentIn (interior (perSet f (K + 1))) y
  have hCo : IsOpen C := isOpen_interior.connectedComponentIn
  have hCc : IsConnected C := isConnected_connectedComponentIn_iff.2 hyK
  have hyC : y ∈ C := mem_connectedComponentIn hyK
  have hCsub : C ⊆ interior (perSet f (K + 1)) := connectedComponentIn_subset _ _
  set g := f^[N + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y :=
    (closure_minimal interior_subset (isClosed_perSet f (N + 1))) hyN
  have hgC : MapsTo g C C := by
    intro x hx
    have hsub : g '' C ⊆ C := by
      refine (hCc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyC, hgy⟩ ?_
      rintro _ ⟨z, hz, rfl⟩
      exact iterate_mapsTo_interior_perSet f (K + 1) (N + 1) (hCsub hz)
    exact hsub (mem_image_of_mem g hx)
  have hfix := newman_rigidity' hN (n := n) hCo hCc isOpen_interior
      (by
        obtain ⟨z, hz⟩ := mem_closure_iff.1 hyN C hCo hyC
        exact ⟨z, hz.2, hz.1⟩)
      hgC hgc.continuousOn (m := K)
      (fun x hx => iterate_iterate_eq_of_mem_perSet f (N + 1) (interior_subset (hCsub hx)))
      (fun x hx => by have := interior_subset hx.1; exact this)
  have hCN : C ⊆ interior (perSet f (N + 1)) := interior_maximal (fun x hx => hfix x hx) hCo
  exact hCN hyC


/-- **Baire + Newman**: for a pointwise periodic homeomorphism, the period is bounded near every
point. -/
theorem boundedSet_eq_univ' (hN : NewmanPrimeOrder) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) (hf : ∀ x, ∃ k, 0 < k ∧ f^[k] x = x) : boundedSet f = univ := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  set O := boundedSet f
  by_contra hne
  obtain ⟨y₀, hy₀⟩ : (Oᶜ).Nonempty := by
    rw [nonempty_compl]; exact hne
  -- Baire on the closed set `Z = Oᶜ`.
  have hOo : IsOpen O := isOpen_iUnion fun _ => isOpen_interior
  set Z := Oᶜ
  have hZc : IsClosed Z := hOo.isClosed_compl
  have : LocallyCompactSpace Z := hZc.isClosedEmbedding_subtypeVal.locallyCompactSpace
  have : Nonempty Z := ⟨⟨y₀, hy₀⟩⟩
  obtain ⟨k, hk⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun k : ℕ => (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
    (fun k => (isClosed_perSet f (k + 1)).preimage continuous_subtypeVal)
    (by
      refine eq_univ_of_forall fun z => mem_iUnion.2 ?_
      obtain ⟨j, hj, hjz⟩ := hf z.1
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hj
      exact ⟨k, by simpa [perSet] using hjz⟩)
  obtain ⟨z, hz⟩ := hk
  obtain ⟨V, hVo, hV⟩ := isOpen_induced_iff.1 (isOpen_interior (s := (Subtype.val ⁻¹'
    perSet f (k + 1) : Set Z)))
  have hzV : z.1 ∈ V := by
    have : z ∈ Subtype.val ⁻¹' V := hV.symm ▸ hz
    exact this
  have hVZ : ∀ x ∈ V, x ∉ O → x ∈ perSet f (k + 1) := by
    intro x hxV hxO
    have : (⟨x, hxO⟩ : Z) ∈ interior (Subtype.val ⁻¹' perSet f (k + 1) : Set Z) := by
      rw [← hV]; exact hxV
    exact (interior_subset this : (⟨x, hxO⟩ : Z) ∈ (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
  -- the connected component `D` of `y` in `V' = int (O ∪ F_{k+1})`
  set y := z.1
  have hyO : y ∉ O := z.2
  set P := perSet f (k + 1)
  set V' := interior (O ∪ P)
  have hVV' : V ⊆ V' := interior_maximal (fun x hx => by
    by_cases hxO : x ∈ O
    · exact Or.inl hxO
    · exact Or.inr (hVZ x hx hxO)) hVo
  have hyV' : y ∈ V' := hVV' hzV
  set g := f^[k + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y := hVZ y hzV hyO
  have hgV' : MapsTo g V' V' :=
    (mapsTo_interior_of_mapsTo f ((mapsTo_boundedSet f).union_union (mapsTo_perSet f _))).iterate _
  have hV'Z : ∀ x ∈ V', x ∉ O → g x = x := by
    intro x hx hxO
    rcases interior_subset hx with h | h
    · exact absurd h hxO
    · exact h
  set D := connectedComponentIn V' y
  have hDo : IsOpen D := isOpen_interior.connectedComponentIn
  have hDc : IsConnected D := isConnected_connectedComponentIn_iff.2 hyV'
  have hyD : y ∈ D := mem_connectedComponentIn hyV'
  have hDsub : D ⊆ V' := connectedComponentIn_subset _ _
  have hgD : MapsTo g D D := by
    intro x hx
    have hsub : g '' D ⊆ D :=
      (hDc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyD, hgy⟩ (by rintro _ ⟨w, hw, rfl⟩; exact hgV' (hDsub hw))
    exact hsub (mem_image_of_mem g hx)
  -- some point of `D ∩ O` is moved by `g`
  obtain ⟨w, hwD, hwO, hgw⟩ : ∃ w ∈ D, w ∈ O ∧ g w ≠ w := by
    by_contra hcon
    push Not at hcon
    have hDP : D ⊆ interior P := interior_maximal (fun x hx => by
      by_cases hxO : x ∈ O
      · exact hcon x hx hxO
      · exact hV'Z x (hDsub hx) hxO) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.succ_pos k) (hDP hyD))
  obtain ⟨m, hwm⟩ := mem_iUnion.1 hwO
  set Ω := D ∩ interior (perSet f (m + 1))
  have hΩo : IsOpen Ω := hDo.inter isOpen_interior
  have hwΩ : w ∈ Ω := ⟨hwD, hwm⟩
  have hgΩ : MapsTo g Ω Ω := fun x hx =>
    ⟨hgD hx.1, iterate_mapsTo_interior_perSet f (m + 1) (k + 1) hx.2⟩
  have hΩper : ∀ x ∈ Ω, g^[m + 1] x = x := fun x hx =>
    iterate_iterate_eq_of_mem_perSet f (k + 1) (interior_subset hx.2)
  -- on the frontier of `Ω` inside `D`, `g` is the identity (local closedness)
  have hfront : ∀ x ∈ D, x ∈ closure Ω → x ∉ Ω → g x = x := by
    intro x hxD hxcl hxΩ
    by_cases hxO : x ∈ O
    · obtain ⟨K, hK⟩ := mem_iUnion.1 hxO
      have := mem_interior_perSet_of_mem_closure' hN (n := n) f hK
        (closure_mono inter_subset_right hxcl)
      exact absurd ⟨hxD, this⟩ hxΩ
    · exact hV'Z x (hDsub hxD) hxO
  -- the periodic homeomorphism `h` of `D`: `g` on `Ω`, the identity elsewhere
  classical
  set h : M → M := Ω.piecewise g id
  have hhΩ : ∀ x ∈ Ω, h x = g x := fun x hx => Set.piecewise_eq_of_mem _ _ _ hx
  have hhnΩ : ∀ x ∉ Ω, h x = x := fun x hx => Set.piecewise_eq_of_notMem _ _ _ hx
  have hhc : ContinuousOn h D := by
    refine ContinuousOn.piecewise (fun x hx => ?_) hgc.continuousOn continuousOn_id
    rw [hΩo.frontier_eq] at hx
    exact hfront x hx.1 hx.2.1 hx.2.2
  have hhD : MapsTo h D D := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhΩ x hxΩ]; exact hgD hx
    · rw [hhnΩ x hxΩ]; exact hx
  have hhit : ∀ j : ℕ, ∀ x ∈ Ω, h^[j] x = g^[j] x := by
    intro j
    induction j with
    | zero => intro x _; rfl
    | succ j ih =>
      intro x hx
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih x hx,
        hhΩ _ (hgΩ.iterate j hx)]
  have hhper : ∀ x ∈ D, h^[m + 1] x = x := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhit _ x hxΩ]; exact hΩper x hxΩ
    · exact Function.iterate_fixed (hhnΩ x hxΩ) _
  by_cases hdense : D ⊆ closure Ω
  · -- then `g^[m+1] = id` on `D`, so `y ∈ O`
    have hDP : D ⊆ interior (perSet f ((k + 1) * (m + 1))) := interior_maximal (fun x hx => by
      change f^[(k + 1) * (m + 1)] x = x
      rw [Function.iterate_mul]
      by_cases hxΩ : x ∈ Ω
      · exact hΩper x hxΩ
      · exact Function.iterate_fixed (hfront x hx (hdense hx) hxΩ) _) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.mul_pos (Nat.succ_pos k)
      (Nat.succ_pos m)) (hDP hyD))
  · -- otherwise `h` is the identity on the open set `D \ closure Ω`: Newman's rigidity
    obtain ⟨x, hxD, hxcl⟩ := not_subset.1 hdense
    have hid := newman_rigidity' hN (n := n) hDo hDc isClosed_closure.isOpen_compl
      ⟨x, hxcl, hxD⟩ hhD hhc hhper
      (fun x hx => hhnΩ x fun hxΩ => hx.1 (subset_closure hxΩ))
    exact hgw ((hhΩ w hwΩ).symm.trans (hid w hwD))

end Montgomery

/-- **Montgomery's theorem from Newman's theorem for prime order.** `NewmanPrimeOrder` (used only
with zero displacement on an open set) implies that a pointwise periodic homeomorphism of a
connected manifold without boundary is periodic. -/
theorem pointwisePeriodicIsPeriodic_of_newmanPrimeOrder (h : NewmanPrimeOrder) :
    PointwisePeriodicIsPeriodic := by
  intro n M _ _ _ _ _ f hf
  have hO := boundedSet_eq_univ' h (n := n) f hf
  rcases isEmpty_or_nonempty M with hM | ⟨⟨x₀⟩⟩
  · exact ⟨1, one_pos, fun x => (IsEmpty.false x).elim⟩
  obtain ⟨N, hN⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ x₀ : x₀ ∈ boundedSet f)
  have hcl : IsClopen (interior (perSet f (N + 1))) := by
    refine ⟨closure_subset_iff_isClosed.1 fun y hy => ?_, isOpen_interior⟩
    obtain ⟨K, hK⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ y : y ∈ boundedSet f)
    exact mem_interior_perSet_of_mem_closure' h (n := n) f hK hy
  have huniv := hcl.eq_univ ⟨x₀, hN⟩
  refine ⟨N + 1, Nat.succ_pos N, fun x => ?_⟩
  have hx : x ∈ interior (perSet f (N + 1)) := huniv.symm ▸ mem_univ x
  exact (interior_subset hx : x ∈ perSet f (N + 1))

end HSFormal

end

end _Consolidated_004
