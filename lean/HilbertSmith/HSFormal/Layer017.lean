/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer002
public import HSFormal.Layer009
public import HSFormal.Layer010
public import HSFormal.Layer011
public import Mathlib.Analysis.Convex.Topology

/-!
# `HSFormal.Layer017`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.BalmerSchlichting
section _Consolidated_001

@[expose] public section

/-!
# `K^b(P)` is idempotent complete ([BS01, Thm 2.8], split exact case)

Let `e` be an idempotent of `K^b(P)`, represented by a chain map with `h : e ≫ e ≃ e` whose
components `h_i : X_i ⟶ X_{i+1}` vanish outside `[a, a + m)`. We kill the top component of `h`:
first replace `(e, h)` by `(2e² - e, e²h + 2ehe + he² - h)` (`Improve.lean`), so that the commutator
of `e` and `h` in the top degree factors through the differential, then dilate `e` to an
endomorphism `ε` of `X ⊞ splitCone X` (`Dilation.lean`). Then `ε` corresponds to `e` under the
homotopy equivalence `X ⊞ splitCone X ≃ X`, and its homotopy vanishes outside `[a, a + m - 1)`.
After `m` steps the idempotent is strict, and it splits degreewise
(`BoundedHomotopyCategory.strictIdempotent_splits`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open CategoryTheory Category Limits Idempotents

universe v u

namespace HomotopyIdempotent

variable {P : Type u} [Category.{v} P] [Preadditive P] [HasBinaryBiproducts P]

/-- `e` is conjugate in `K(P)` to a strict idempotent of a complex which is bounded if the source
of `e` is. -/
def Strictifiable {X : ChainComplex P ℤ} (e : X ⟶ X) : Prop :=
  ∃ (X' : ChainComplex P ℤ) (ε : X' ⟶ X'), ε ≫ ε = ε ∧
    (IsBoundedComplex X → IsBoundedComplex X') ∧
    ∃ φ : (HomotopyCategory.quotient P _).obj X' ≅ (HomotopyCategory.quotient P _).obj X,
      (HomotopyCategory.quotient P _).map ε ≫ φ.hom = φ.hom ≫ (HomotopyCategory.quotient P _).map e

lemma isBoundedComplex_biprod_splitCone {X : ChainComplex P ℤ} (hX : IsBoundedComplex X) :
    IsBoundedComplex (X ⊞ splitCone X) := by
  obtain ⟨n, hn⟩ := hX
  refine ⟨n + 1, fun i hi ↦ ?_⟩
  rw [lt_abs] at hi
  refine IsZero.of_iso ?_ (HomologicalComplex.biprodXIso _ _ i)
  rw [biprod_isZero_iff]
  exact ⟨hn i (by rw [lt_abs]; omega), (biprod_isZero_iff _ _).2
    ⟨hn i (by rw [lt_abs]; omega), hn (i + 1) (by rw [lt_abs]; omega)⟩⟩

theorem strictifiable_of_support (m : ℕ) : ∀ (X : ChainComplex P ℤ) (e : X ⟶ X)
    (h : Homotopy (e ≫ e) e) (a : ℤ), (∀ i j, (i < a ∨ a + m ≤ i) → h.hom i j = 0) →
      Strictifiable e := by
  induction m with
  | zero =>
    intro X e h a ha
    refine ⟨X, e, ?_, id, Iso.refl _, by simp⟩
    ext n
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    rw [HomologicalComplex.comp_f, ← HomologicalComplex.comp_f, comm_succ h k,
      ha _ _ (by omega), ha _ _ (by omega)]
    simp
  | succ m ih =>
    intro X e h a ha
    set l := a + m - 1 with hl
    have hh : h.hom (l + 1 + 1) (l + 1 + 1 + 1) = 0 := ha _ _ (by omega)
    have hh' : ∀ i j, l + 1 < i → (improveHomotopy h).hom i j = 0 :=
      fun i j hi ↦ improveHomotopy_hom_eq_zero h i j (ha i j (by omega))
    let H := dilHomotopy (improveY h l) (improveY_eq_zero h l) (improve_comm h l hh) hh'
    have hH : ∀ i j, (i < a ∨ a + m ≤ i) → H.hom i j = 0 := by
      intro i j hij
      apply dilHomotopy_hom_eq_zero
      · simp only [dilH₁]
        split_ifs with hi
        · rfl
        · exact improveHomotopy_hom_eq_zero h i j (ha i j (by omega))
      · rcases hij with hi | hi
        · exact improveY_eq_zero_of_hom h l i j (ha _ _ (Or.inl hi))
        · exact improveY_eq_zero h l i j (Or.inl (by omega))
    obtain ⟨X', ε, hε, hb, φ, hφ⟩ := ih _ _ H a hH
    refine ⟨X', ε, hε, fun hX ↦ hb (isBoundedComplex_biprod_splitCone hX),
      φ ≪≫ HomotopyCategory.isoOfHomotopyEquiv (splitConeEquiv X), ?_⟩
    simp only [Iso.trans_hom, HomotopyCategory.isoOfHomotopyEquiv_hom, splitConeEquiv]
    rw [reassoc_of% hφ, ← Functor.map_comp,
      HomotopyCategory.eq_of_homotopy _ _ (dilεFstHomotopy (improveHomotopy h) l),
      Functor.map_comp, quotient_map_improve h, assoc]

end HomotopyIdempotent

open HomotopyIdempotent in
/-- [BS01, Theorem 2.8] for the split exact structure: the bounded homotopy category of an
idempotent complete additive category is idempotent complete. -/
theorem balmerSchlichting : BalmerSchlichting.{v, u} := by
  intro P _ _ _ _
  have : HasBinaryBiproducts P := hasBinaryBiproducts_of_finite_biproducts P
  refine ⟨fun X p hp ↦ ?_⟩
  obtain ⟨n, hn⟩ := X.property
  let e : X.obj.as ⟶ X.obj.as := Quot.out p.hom
  have he : (HomotopyCategory.quotient P _).map e = p.hom := HomotopyCategory.quotient_map_out _
  let h := HomotopyCategory.homotopyOfEq (e ≫ e) e (by
    rw [Functor.map_comp, he]
    exact congrArg InducedCategory.Hom.hom hp)
  have supp : ∀ i j, (i < -(n : ℤ) ∨ -(n : ℤ) + ((2 * n : ℕ) : ℤ) ≤ i) → h.hom i j = 0 := by
    intro i j hij
    rcases hij with hi | hi
    · exact (hn i (by rw [lt_abs]; omega)).eq_of_src _ _
    · by_cases hj : j = i + 1
      · subst hj
        exact (hn (i + 1) (by rw [lt_abs]; omega)).eq_of_tgt _ _
      · exact h.zero i j (by simp; omega)
  obtain ⟨X', ε, hε, hb, φ, hφ⟩ := strictifiable_of_support (2 * n) _ e h (-n) supp
  have hbX : boundedProperty P ((HomotopyCategory.quotient P _).obj X') := hb ⟨n, hn⟩
  obtain ⟨Y, i, q, hiq, hqi⟩ := BoundedHomotopyCategory.strictIdempotent_splits
    ⟨(HomotopyCategory.quotient P _).obj X', hbX⟩ ε hε
  let ψ : (⟨(HomotopyCategory.quotient P _).obj X', hbX⟩ : BoundedHomotopyCategory P) ≅ X :=
    ObjectProperty.isoMk _ φ
  refine ⟨Y, i ≫ ψ.hom, ψ.inv ≫ q, by simp [hiq], ?_⟩
  rw [assoc, reassoc_of% hqi]
  ext
  change φ.inv ≫ (HomotopyCategory.quotient P _).map ε ≫ φ.hom = p.hom
  rw [hφ, Iso.inv_hom_id_assoc, he]

end HSFormal

end

end _Consolidated_001

-- Source: HSFormal.BoundaryReduction
section _Consolidated_002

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

end _Consolidated_002

-- Source: HSFormal.Cubical.Carrier
section _Consolidated_003

@[expose] public section

/-!
# Acyclic carriers: chain maps and homotopies by residual filling (module C1)

Given contractible carriers `car σ` in a target complex `D`, one for each source cell `σ` and
nested along faces, `fillMat` builds a matrix column by column in order of degree: on
`fixed` cells it is prescribed, otherwise column `σ` is `s_σ (R σ + c · u(∂σ))`, the filling of
the residual in the carrier of `σ` (manuscript (8.5), §2.4 of the design).  Every entry is
supported in the carriers.  Two instances:

* `carrierHom`: a chain map extending a prescribed one on a face-closed set containing all
  vertices (`a_h` with `a_1 = 1`);
* `carrierHtpy`: an exact homotopy `F - G = d h + h d` between carried chain maps agreeing on
  vertex augmentations (`B_{g,h}`, `U_g`); it vanishes wherever `F = G` on a face-closed set.

Residuals in the top degree of a box vanish automatically (`SubContraction.s_eq_zero`).
`Geometry` records cell centres and closed carriers in a space `E`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix

namespace BasedComplex

variable {C D Y : BasedComplex}

section Fill

variable {car : C.X → D.X → Prop} (S : ∀ σ, SubContraction D (car σ))
  (fixed : C.X → Prop) [DecidablePred fixed] (pre R : Matrix D.X C.X ℚ) (c : ℚ)

/-- One column of the acyclic-carrier recursion. -/
def fillCol (σ : C.X) : D.X → ℚ :=
  if fixed σ then fun ρ ↦ pre ρ σ else
    (S σ).s *ᵥ fun κ ↦ R κ σ + c * ∑ τ, if h : C.d τ σ = 0 then 0 else fillCol τ κ * C.d τ σ
termination_by C.deg σ
decreasing_by have := C.d_deg τ σ h; omega

/-- The matrix produced by the acyclic-carrier recursion. -/
def fillMat : Matrix D.X C.X ℚ := Matrix.of fun ρ σ ↦ fillCol S fixed pre R c σ ρ

/-- The residual of column `σ`: `R σ + c · u(∂σ)`. -/
def fillRes (σ : C.X) : D.X → ℚ := fun κ ↦ (R + c • (fillMat S fixed pre R c * C.d)) κ σ

theorem fillMat_apply (ρ : D.X) (σ : C.X) :
    fillMat S fixed pre R c ρ σ =
      if fixed σ then pre ρ σ else ((S σ).s *ᵥ fillRes S fixed pre R c σ) ρ := by
  simp only [fillMat, of_apply]
  rw [fillCol]
  split_ifs with hf
  · rfl
  · congr 2
    ext κ
    simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, fillMat, of_apply]
    congr 2
    refine Finset.sum_congr rfl fun τ _ ↦ ?_
    split_ifs with h <;> simp [h]

variable {S fixed pre R c}

theorem fillMat_supp (hpre : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ) {ρ : D.X} {σ : C.X}
    (h : fillMat S fixed pre R c ρ σ ≠ 0) : car σ ρ := by
  rw [fillMat_apply] at h
  split_ifs at h with hf
  · exact hpre ρ σ hf h
  · exact (S σ).mulVec_supp h

theorem fillMat_hasDeg {k : ℤ} (hpre : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → (D.deg ρ : ℤ) = C.deg σ + k)
    (hR : ∀ ρ σ, ¬fixed σ → R ρ σ ≠ 0 → (D.deg ρ : ℤ) = C.deg σ + k - 1) :
    HasDeg C D k (fillMat S fixed pre R c) := by
  suffices ∀ n σ, C.deg σ = n → ∀ ρ, fillMat S fixed pre R c ρ σ ≠ 0 →
      (D.deg ρ : ℤ) = C.deg σ + k from fun ρ σ ↦ this _ σ rfl ρ
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl ρ h
    rw [fillMat_apply] at h
    split_ifs at h with hf
    · exact hpre ρ σ hf h
    obtain ⟨κ, h₁, h₂⟩ := exists_mulVec_ne_zero h
    have e₁ := (S σ).deg1 ρ κ h₁
    have e₂ : (D.deg κ : ℤ) = C.deg σ + k - 1 := by
      simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h₂
      by_cases hR0 : R κ σ = 0
      · rw [hR0, zero_add] at h₂
        obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h₂)
        have := C.d_deg τ σ h₄
        rw [ih (C.deg τ) (by omega) τ rfl κ h₃, this]; push_cast; ring
      · exact hR κ σ hf hR0
    rw [e₁, e₂]; ring

/-- **Acyclic-carrier construction.** The recursion solves `d u = R + c · u d`, provided the
prescribed columns do, everything is carried by the nested carriers, `d R + c · R d = 0`, and
the residuals of the filled columns have augmentation zero. -/
theorem d_mul_fillMat (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hfix : ∀ τ σ, C.d τ σ ≠ 0 → fixed σ → fixed τ)
    (hpre_supp : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ)
    (hpre : ∀ ρ σ, fixed σ → (D.d * pre) ρ σ = R ρ σ + c * (pre * C.d) ρ σ)
    (hR_supp : ∀ ρ σ, ¬fixed σ → R ρ σ ≠ 0 → car σ ρ) (hR : D.d * R + c • (R * C.d) = 0)
    (haug : ∀ σ, ¬fixed σ → ∑ ρ, D.aug ρ * fillRes S fixed pre R c σ ρ = 0) :
    D.d * fillMat S fixed pre R c = R + c • (fillMat S fixed pre R c * C.d) := by
  set u := fillMat S fixed pre R c with hu
  suffices ∀ n σ, C.deg σ = n → ∀ ρ, (D.d * u) ρ σ = (R + c • (u * C.d)) ρ σ by
    ext ρ σ; exact this _ σ rfl ρ
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl ρ
    have face : ∀ τ, C.d τ σ ≠ 0 → ∀ ρ, (D.d * u) ρ τ = (R + c • (u * C.d)) ρ τ :=
      fun τ h ↦ ih _ (by have := C.d_deg τ σ h; omega) τ rfl
    by_cases hf : fixed σ
    · have hcol : ∀ κ, u κ σ = pre κ σ := fun κ ↦ by rw [hu, fillMat_apply, ite_eq_left hf]
      have hud : ∀ κ, (u * C.d) κ σ = (pre * C.d) κ σ := fun κ ↦ by
        simp only [Matrix.mul_apply]
        refine Finset.sum_congr rfl fun τ _ ↦ ?_
        by_cases h : C.d τ σ = 0
        · simp [h]
        · rw [hu, fillMat_apply, ite_eq_left (hfix τ σ h hf)]
      rw [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hud, ← hpre ρ σ hf]
      simp only [Matrix.mul_apply, hcol]
    · have hcol : (fun κ ↦ u κ σ) = (S σ).s *ᵥ fillRes S fixed pre R c σ := by
        ext κ; rw [hu, fillMat_apply, ite_eq_right hf]
      have hsupp : ∀ κ, fillRes S fixed pre R c σ κ ≠ 0 → car σ κ := fun κ h ↦ by
        simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h
        by_cases hR0 : R κ σ = 0
        · rw [hR0, zero_add] at h
          obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h)
          exact hnest τ σ h₄ κ (fillMat_supp hpre_supp h₃)
        · exact hR_supp κ σ hf hR0
      have hcyc : D.d *ᵥ fillRes S fixed pre R c σ = 0 := by
        ext ρ'
        have h₁ : ((D.d * u) * C.d) ρ' σ = ((R + c • (u * C.d)) * C.d) ρ' σ := by
          simp only [Matrix.mul_apply (M := D.d * u), Matrix.mul_apply (M := R + c • (u * C.d))]
          refine Finset.sum_congr rfl fun τ _ ↦ ?_
          by_cases h : C.d τ σ = 0
          · simp [h]
          · rw [face τ h ρ']
        have h₂ : (R + c • (u * C.d)) * C.d = R * C.d := by
          rw [Matrix.add_mul, Matrix.smul_mul, Matrix.mul_assoc, C.d_d, Matrix.mul_zero,
            smul_zero, add_zero]
        have h₃ := congr_fun (congr_fun hR ρ') σ
        change (D.d * (R + c • (u * C.d))) ρ' σ = 0
        rw [Matrix.mul_add, Matrix.mul_smul, ← Matrix.mul_assoc, Matrix.add_apply, Matrix.smul_apply, h₁, h₂]
        simpa using h₃
      change (D.d *ᵥ fun κ ↦ u κ σ) ρ = _
      rw [hcol, (S σ).fill hsupp hcyc (haug σ hf)]
      rfl

/-- Columns vanish on a face-closed set of unprescribed cells where `R` vanishes. -/
theorem fillMat_eq_zero {Z : C.X → Prop} (hZ : ∀ τ σ, C.d τ σ ≠ 0 → Z σ → Z τ)
    (hZf : ∀ σ, Z σ → ¬fixed σ) (hZR : ∀ ρ σ, Z σ → R ρ σ = 0) :
    ∀ σ, Z σ → ∀ ρ, fillMat S fixed pre R c ρ σ = 0 := by
  suffices ∀ n σ, C.deg σ = n → Z σ → ∀ ρ, fillMat S fixed pre R c ρ σ = 0 from
    fun σ ↦ this _ σ rfl
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rintro σ rfl hσ ρ
    have hres : fillRes S fixed pre R c σ = 0 := by
      ext κ
      simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hZR κ σ hσ, zero_add, Matrix.mul_apply,
        Pi.zero_apply]
      refine mul_eq_zero_of_right _ (Finset.sum_eq_zero fun τ _ ↦ ?_)
      by_cases h : C.d τ σ = 0
      · simp [h]
      · rw [ih _ (by have := C.d_deg τ σ h; omega) τ rfl (hZ τ σ h hσ), zero_mul]
    rw [fillMat_apply, ite_eq_right (hZf σ hσ), hres, mulVec_zero, Pi.zero_apply]

end Fill

section Builders

variable {car : C.X → D.X → Prop} (S : ∀ σ, SubContraction D (car σ))

/-- **Carrier homotopy** (manuscript (8.5), (8.6)): chain maps carried by nested contractible
carriers, with equal vertex augmentations, are homotopic by a carried homotopy. -/
def carrierHtpy (F G : Hom C D) (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hF : ∀ ρ σ, F.f ρ σ ≠ 0 → car σ ρ) (hG : ∀ ρ σ, G.f ρ σ ≠ 0 → car σ ρ)
    (haug : ∀ σ, C.deg σ = 0 → ∑ ρ, D.aug ρ * F.f ρ σ = ∑ ρ, D.aug ρ * G.f ρ σ) :
    Htpy F G :=
  have hdeg : HasDeg C D 1 (fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1)) :=
    fillMat_hasDeg (fun _ _ h ↦ h.elim) fun ρ σ _ h ↦ by
      simpa using (F.deg0.sub G.deg0) ρ σ h
  { h := fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1)
    deg1 := hdeg
    eq := by
      have := d_mul_fillMat (S := S) (fixed := fun _ ↦ False) (pre := 0) (R := F.f - G.f)
        (c := -1) hnest (fun _ _ _ h ↦ h) (fun _ _ h ↦ h.elim) (fun _ _ h ↦ h.elim)
        (fun ρ σ _ h ↦ by
          rw [Matrix.sub_apply] at h
          by_cases hF0 : F.f ρ σ = 0
          · exact hG ρ σ (by simpa [hF0] using h)
          · exact hF ρ σ hF0)
        (by rw [Matrix.sub_mul, Matrix.mul_sub, F.comm, G.comm]; simp)
        (fun σ _ ↦ by
          rcases Nat.eq_zero_or_pos (C.deg σ) with h0 | hpos
          · have : ∀ κ, (fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1) * C.d) κ σ = 0 :=
              fun κ ↦ Finset.sum_eq_zero fun τ _ ↦ by
                by_cases h : C.d τ σ = 0
                · simp [h]
                · have := C.d_deg τ σ h; omega
            simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, this, smul_zero, add_zero, Matrix.sub_apply,
              mul_sub, Finset.sum_sub_distrib, haug σ h0, sub_self]
          · refine sum_aug_mul_eq_zero fun ρ h ↦ ?_
            simp only [fillRes, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h
            by_cases hR0 : (F.f - G.f) ρ σ = 0
            · rw [hR0, zero_add] at h
              obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero (right_ne_zero_of_mul h)
              have := hdeg ρ τ h₃
              omega
            · have := (F.deg0.sub G.deg0) ρ σ hR0
              omega)
      rw [this]; simp only [neg_smul, one_smul]; abel }

theorem carrierHtpy_h (F G : Hom C D) (hnest) (hF) (hG) (haug) :
    (carrierHtpy S F G hnest hF hG haug).h = fillMat S (fun _ ↦ False) 0 (F.f - G.f) (-1) :=
  rfl

theorem carrierHtpy_supp (F G : Hom C D) (hnest) (hF) (hG) (haug) {ρ : D.X} {σ : C.X}
    (h : (carrierHtpy S F G hnest hF hG haug).h ρ σ ≠ 0) : car σ ρ :=
  fillMat_supp (fun _ _ h ↦ h.elim) h

/-- The carrier homotopy vanishes on a face-closed set where `F = G`. -/
theorem carrierHtpy_eq_zero (F G : Hom C D) (hnest) (hF) (hG) (haug) {Z : C.X → Prop}
    (hZ : ∀ τ σ, C.d τ σ ≠ 0 → Z σ → Z τ) (hFG : ∀ ρ σ, Z σ → F.f ρ σ = G.f ρ σ) {σ : C.X}
    (hσ : Z σ) (ρ : D.X) : (carrierHtpy S F G hnest hF hG haug).h ρ σ = 0 :=
  fillMat_eq_zero hZ (fun _ _ h ↦ h) (fun ρ σ h ↦ by simp [hFG ρ σ h]) σ hσ ρ

/-- **Carrier chain map** (`a_h`, design §2.4): extend a chain map prescribed on a face-closed
set `fixed` containing every vertex by filling the other cells in their carriers. -/
def carrierHom (fixed : C.X → Prop) [DecidablePred fixed] (pre : Matrix D.X C.X ℚ)
    (hnest : ∀ τ σ, C.d τ σ ≠ 0 → ∀ ρ, car τ ρ → car σ ρ)
    (hfix : ∀ τ σ, C.d τ σ ≠ 0 → fixed σ → fixed τ) (hvert : ∀ σ, C.deg σ = 0 → fixed σ)
    (hpre_deg : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → D.deg ρ = C.deg σ)
    (hpre_supp : ∀ ρ σ, fixed σ → pre ρ σ ≠ 0 → car σ ρ)
    (hpre_comm : ∀ ρ σ, fixed σ → (D.d * pre) ρ σ = (pre * C.d) ρ σ)
    (hpre_aug : ∀ σ, C.deg σ = 0 → ∑ ρ, D.aug ρ * pre ρ σ = 1) (hC : C.IsAugmented) :
    Hom C D :=
  have hdeg : HasDeg C D 0 (fillMat S fixed pre 0 1) :=
    fillMat_hasDeg (fun ρ σ hf h ↦ by simp [hpre_deg ρ σ hf h]) fun _ _ _ h ↦ (h rfl).elim
  { f := fillMat S fixed pre 0 1
    deg0 := hdeg
    comm := by
      have := d_mul_fillMat (S := S) (R := 0) (c := 1) hnest hfix hpre_supp
        (fun ρ σ hf ↦ by simp [hpre_comm ρ σ hf]) (fun _ _ _ h ↦ (h rfl).elim) (by simp)
        (fun σ hf ↦ by
          have hres : fillRes S fixed pre 0 1 σ =
              fun ρ ↦ (fillMat S fixed pre 0 1 * C.d) ρ σ := by
            ext ρ; simp [fillRes]
          rw [hres]
          by_cases h1 : C.deg σ = 1
          · simp only [Matrix.mul_apply, Finset.mul_sum]
            rw [Finset.sum_comm, ← hC σ]
            refine Finset.sum_congr rfl fun τ _ ↦ ?_
            by_cases h : C.d τ σ = 0
            · simp [h]
            have hτ : C.deg τ = 0 := by have := C.d_deg τ σ h; omega
            have e : ∑ ρ, D.aug ρ * fillMat S fixed pre 0 1 ρ τ = 1 := by
              simp only [fillMat_apply, ite_eq_left (hvert τ hτ)]; exact hpre_aug τ hτ
            calc ∑ ρ, D.aug ρ * (fillMat S fixed pre 0 1 ρ τ * C.d τ σ)
                = (∑ ρ, D.aug ρ * fillMat S fixed pre 0 1 ρ τ) * C.d τ σ := by
                  rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun _ _ ↦ by ring
              _ = C.aug τ * C.d τ σ := by rw [e]; simp [aug, hτ]
          · have hpos : C.deg σ ≠ 0 := fun h ↦ hf (hvert σ h)
            refine sum_aug_mul_eq_zero fun ρ h ↦ ?_
            obtain ⟨τ, h₃, h₄⟩ := exists_mul_apply_ne_zero h
            have := hdeg ρ τ h₃
            have := C.d_deg τ σ h₄
            omega)
      simpa using this }

theorem carrierHom_f (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix) (hvert)
    (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) :
    (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f =
      fillMat S fixed pre 0 1 := rfl

theorem carrierHom_f_of_fixed (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix)
    (hvert) (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) {σ : C.X} (hσ : fixed σ)
    (ρ : D.X) :
    (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f ρ σ =
      pre ρ σ := by
  rw [carrierHom_f, fillMat_apply, ite_eq_left hσ]

theorem carrierHom_supp (fixed : C.X → Prop) [DecidablePred fixed] (pre) (hnest) (hfix) (hvert)
    (hpre_deg) (hpre_supp) (hpre_comm) (hpre_aug) (hC) {ρ : D.X} {σ : C.X}
    (h : (carrierHom S fixed pre hnest hfix hvert hpre_deg hpre_supp hpre_comm hpre_aug hC).f
      ρ σ ≠ 0) : car σ ρ :=
  fillMat_supp hpre_supp h

end Builders

/-! ### Centres and carriers -/

/-- Cell centres and closed carriers in `E`, nested along faces.  For the torus take `E` a
product of circles (or carriers that are unions of lifts), so that nesting holds at the seam;
propagation is measured through labels `λ ∘ center`. -/
structure Geometry (C : BasedComplex) (E : Type*) where
  center : C.X → E
  carrier : C.X → Set E
  center_mem : ∀ σ, center σ ∈ carrier σ
  face_sub : ∀ σ τ, C.d σ τ ≠ 0 → carrier σ ⊆ carrier τ

namespace Geometry

variable {E F : Type*}

/-- Product geometry of a tensor product. -/
def tensor (g : Geometry C E) (g' : Geometry D F) : Geometry (C.tensor D) (E × F) where
  center p := (g.center p.1, g'.center p.2)
  carrier p := g.carrier p.1 ×ˢ g'.carrier p.2
  center_mem p := ⟨g.center_mem p.1, g'.center_mem p.2⟩
  face_sub := by
    rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h
    rcases tensor_d_ne_zero h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
    · simp only [h₂]; exact Set.prod_mono (g.face_sub _ _ h₁) le_rfl
    · simp only [h₁]; exact Set.prod_mono le_rfl (g'.face_sub _ _ h₂)

/-- Product geometry of an iterated tensor product, in `Fin n → E`. -/
def pi : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, Geometry (C i) E) →
    Geometry (prodComplex n C) (Fin n → E)
  | 0, _, _ => ⟨fun _ ↦ Fin.elim0, fun _ ↦ Set.univ, fun _ ↦ trivial, fun _ _ _ ↦ le_rfl⟩
  | n + 1, _, g =>
    let g' := pi n fun i ↦ g i.succ
    { center := fun p ↦ Fin.cons ((g 0).center p.1) (g'.center p.2)
      carrier := fun p ↦ {x | x 0 ∈ (g 0).carrier p.1 ∧ Fin.tail x ∈ g'.carrier p.2}
      center_mem := fun p ↦ ⟨by simpa using (g 0).center_mem p.1,
        by simpa [Fin.tail] using g'.center_mem p.2⟩
      face_sub := by
        rintro ⟨σ, σ'⟩ ⟨τ, τ'⟩ h x ⟨hx₁, hx₂⟩
        rcases tensor_d_ne_zero h with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩
        · exact ⟨(g 0).face_sub _ _ h₁ hx₁, h₂ ▸ hx₂⟩
        · exact ⟨h₁ ▸ hx₁, g'.face_sub _ _ h₂ hx₂⟩ }

/-- Restriction along a cellular embedding. -/
def comap (g : Geometry C E) (e : CellEmbedding Y C) : Geometry Y E where
  center := g.center ∘ e.toFun
  carrier := g.carrier ∘ e.toFun
  center_mem _ := g.center_mem _
  face_sub σ τ h := g.face_sub _ _ (by rwa [e.d_eq])

/-- The union of the carriers of a set of cells, e.g. of a box. -/
def hull (g : Geometry C E) (P : C.X → Prop) : Set E := ⋃ (σ) (_ : P σ), g.carrier σ

theorem carrier_subset_hull (g : Geometry C E) {P : C.X → Prop} {σ : C.X} (h : P σ) :
    g.carrier σ ⊆ g.hull P :=
  Set.subset_biUnion_of_mem (u := g.carrier) h

theorem hull_mono (g : Geometry C E) {P Q : C.X → Prop} (h : ∀ σ, P σ → Q σ) :
    g.hull P ⊆ g.hull Q :=
  Set.biUnion_subset_biUnion_left h

end Geometry

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_003
