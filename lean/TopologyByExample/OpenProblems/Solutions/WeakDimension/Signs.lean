/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2421
public import TopologyByExample.OpenProblems.Solutions.WeakDimension.Residual
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import Mathlib.Topology.UrysohnsLemma

/-!
# A single map for the zero-dimensional fiber question

Every light map of compact metrizable spaces embeds into coordinatewise absolute value
on real sequences. A clopen partition of one fiber gives a signed coordinate. Its
absolute value comes from a continuous function on the base that vanishes wherever
the sign can change. Countably many coordinates separate points in both spaces.

Thus TBE-OP-0699 is equivalent to preservation of weak infinite-dimensionality under
taking all possible coordinatewise signs of a compact subset of the Hilbert cube.
The absolute-value map from this signed space onto the original compact set admits
a continuous section through each prescribed domain point. Multiplying the domain by
Cantor space makes each fiber homeomorphic to Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Coordinatewise absolute value on real sequences. -/
noncomputable def coordAbs (x : ℕ → ℝ) : ℕ → ℝ := fun n ↦ |x n|

/-- Coordinatewise absolute value is continuous for the product topology. -/
theorem continuous_coordAbs : Continuous coordAbs :=
  continuous_pi fun n ↦ (continuous_apply n).abs

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def signPairs (f : X → Y) : Set (C(X, ℝ) × C(Y, ℝ)) :=
  {p | (∀ x, |p.1 x| = p.2 (f x)) ∧ ∀ y, p.2 y ∈ Icc (0 : ℝ) 1}

variable [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y] {f : X → Y}

omit [CompactSpace X] [MetrizableSpace X] in
private theorem base_coordinate (hf : Continuous f) {a b : Y} (hab : a ≠ b) :
    ∃ p : signPairs f, p.val.2 a ≠ p.val.2 b := by
  obtain ⟨w, ha, hb, hw⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hab)
  refine ⟨⟨(⟨w ∘ f, w.continuous.comp hf⟩, w), fun x ↦ abs_of_nonneg (hw (f x)).1, hw⟩, ?_⟩
  change w a ≠ w b
  rw [show w a = 0 from ha (mem_singleton _), show w b = 1 from hb (mem_singleton _)]
  exact zero_ne_one

private theorem fiber_coordinate (hf : Continuous f) {a b : X} (hab : a ≠ b)
    (he : f a = f b) (hd : CoveringDimLe 0 ↥(f ⁻¹' {f a})) :
    ∃ p : signPairs f, p.val.1 a ≠ p.val.1 b := by
  classical
  let S := f ⁻¹' {f a}
  let x : S := ⟨a, rfl⟩
  let y : S := ⟨b, he.symm⟩
  have hxy : x ≠ y := fun e ↦ hab (congrArg Subtype.val e)
  obtain ⟨F, hF, hx, hy⟩ := Solutions.TbeOp2421.exists_isClopen_of_coveringDimLe_zero hd
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hxy)
  have hs : IsClosed S := isClosed_singleton.preimage hf
  have hc := hs.isClosedEmbedding_subtypeVal.isClosedMap
  have hdis : Disjoint (Subtype.val '' F) (Subtype.val '' Fᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, V, hU, hV, hFU, hFV, hUV⟩ := normal_separation
    (hc _ hF.isClosed) (hc _ hF.compl.isClosed) hdis
  have ha : a ∈ U := hFU (mem_image_of_mem _ (hx (mem_singleton x)))
  have hb : b ∈ V := hFV ⟨y, disjoint_singleton_right.mp hy, rfl⟩
  have hmiss : f a ∉ f '' (U ∪ V)ᶜ := by
    rintro ⟨z, hz, hez⟩
    let q : S := ⟨z, hez⟩
    by_cases hq : q ∈ F
    · exact hz (Or.inl (hFU (mem_image_of_mem _ hq)))
    · exact hz (Or.inr (hFV (mem_image_of_mem _ (show q ∈ Fᶜ from hq))))
  obtain ⟨w, hw₀, hw₁, hw⟩ := exists_continuous_zero_one_of_isClosed
    (hf.isClosedMap _ (hU.union hV).isClosed_compl) isClosed_singleton
    (disjoint_singleton_right.mpr hmiss)
  let u (z : X) := if z ∈ U then w (f z) else -w (f z)
  have hu : Continuous u := by
    refine Continuous.if ?_ (w.continuous.comp hf) (w.continuous.comp hf).neg
    intro z hz
    change z ∈ frontier U at hz
    have hzc : z ∈ (U ∪ V)ᶜ := by
      rintro (h | h)
      · exact hz.2 (hU.interior_eq.symm ▸ h)
      · obtain ⟨t, htv, htu⟩ := mem_closure_iff.mp hz.1 V hV h
        exact disjoint_left.mp hUV htu htv
    have hz0 : w (f z) = 0 := hw₀ (mem_image_of_mem _ hzc)
    change w (f z) = -w (f z)
    rw [hz0, neg_zero]
  refine ⟨⟨(⟨u, hu⟩, w), fun z ↦ ?_, hw⟩, ?_⟩
  · change |u z| = w (f z)
    simp only [u]
    split <;> simp [abs_of_nonneg (hw (f z)).1]
  · change u a ≠ u b
    have hbu : b ∉ U := disjoint_left.mp hUV.symm hb
    have hw1 : w (f a) = 1 := hw₁ (mem_singleton _)
    norm_num [u, ha, hbu, ← he, hw1]


/-- A continuous map with zero-dimensional fibers between compact metrizable spaces
is the restriction of coordinatewise absolute value after embedding both spaces. -/
theorem exists_sign_embeddings [CompactSpace Y] (hf : Continuous f)
    (hd : ∀ y, CoveringDimLe 0 ↥(f ⁻¹' {y})) :
    ∃ (u : X → ℕ → ℝ) (w : Y → ℕ → ℝ), IsClosedEmbedding u ∧ IsClosedEmbedding w ∧
      (∀ y n, w y n ∈ Icc (0 : ℝ) 1) ∧ ∀ x, coordAbs (u x) = w (f x) := by
  have : Nonempty ↥(signPairs f) :=
    ⟨⟨(0, 0), fun _ ↦ abs_zero, fun _ ↦ ⟨le_rfl, zero_le_one⟩⟩⟩
  let P := (X × X) ⊕ (Y × Y)
  let S : Set P := {q | Sum.elim (fun r : X × X ↦ r.1 ≠ r.2)
    (fun r : Y × Y ↦ r.1 ≠ r.2) q}
  let O (p : signPairs f) : Set P := {q | Sum.elim
    (fun r : X × X ↦ p.val.1 r.1 ≠ p.val.1 r.2)
    (fun r : Y × Y ↦ p.val.2 r.1 ≠ p.val.2 r.2) q}
  have ho (p : signPairs f) : IsOpen (O p) := by
    refine isOpen_sum_iff.mpr ⟨?_, ?_⟩
    · exact (isClosed_eq (p.val.1.continuous.comp continuous_fst)
        (p.val.1.continuous.comp continuous_snd)).isOpen_compl
    · exact (isClosed_eq (p.val.2.continuous.comp continuous_fst)
        (p.val.2.continuous.comp continuous_snd)).isOpen_compl
  have hcover : S ⊆ ⋃ p, O p := by
    rintro (⟨a, b⟩ | ⟨a, b⟩) hab
    · by_cases he : f a = f b
      · exact mem_iUnion.mpr (fiber_coordinate hf hab he (hd _))
      obtain ⟨p, hp⟩ := base_coordinate hf he
      refine mem_iUnion.mpr ⟨p, fun e ↦ hp ?_⟩
      rw [← p.property.1 a, ← p.property.1 b, e]
    · exact mem_iUnion.mpr (base_coordinate hf hab)
  obtain ⟨p, hp⟩ := (HereditarilyLindelofSpace.isLindelof S).indexed_countable_subcover
    O ho hcover
  let u (x : X) (n : ℕ) := (p n).val.1 x
  let w (y : Y) (n : ℕ) := (p n).val.2 y
  have hu : Continuous u := continuous_pi fun n ↦ (p n).val.1.continuous
  have hw : Continuous w := continuous_pi fun n ↦ (p n).val.2.continuous
  refine ⟨u, w, hu.isClosedEmbedding ?_, hw.isClosedEmbedding ?_,
    fun y n ↦ (p n).property.2 y, fun x ↦ funext fun n ↦ (p n).property.1 x⟩
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inl (a, b) ∈ S from hne))
    exact hn (congrFun e n)
  · intro a b e
    by_contra hne
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hp (show Sum.inr (a, b) ∈ S from hne))
    exact hn (congrFun e n)

/-- Every fiber is totally disconnected since each coordinate has at most two values. -/
theorem coordAbs_fiber_totallyDisconnected (y : ℕ → ℝ) :
    IsTotallyDisconnected (coordAbs ⁻¹' {y}) := by
  intro C hc hconn x hx z hz
  funext n
  have he (a : ℕ → ℝ) (ha : a ∈ C) : |a n| = y n :=
    congrFun (mem_singleton_iff.mp (hc ha)) n
  rcases abs_eq_abs.mp ((he x hx).trans (he z hz).symm) with e | e
  · exact e
  have hzero : ∃ a ∈ C, a n = 0 := by
    rcases le_total (x n) 0 with h | h
    · exact hconn.intermediate_value hx hz (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (x n) (z n) from ⟨h, by linarith⟩)
    · exact hconn.intermediate_value hz hx (continuous_apply n).continuousOn
        (show (0 : ℝ) ∈ Icc (z n) (x n) from ⟨by linarith, h⟩)
  obtain ⟨a, ha, h⟩ := hzero
  have ey := he a ha
  rw [h, abs_zero] at ey
  exact (abs_eq_zero.mp ((he x hx).trans ey.symm)).trans
    (abs_eq_zero.mp ((he z hz).trans ey.symm)).symm

/-- Taking all coordinatewise signs of a compact subset of the Hilbert cube
gives a compact subset of the symmetric cube. -/
theorem isCompact_coordAbs_preimage {K : Set (ℕ → ℝ)} (hk : IsCompact K)
    (hbound : ∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) : IsCompact (coordAbs ⁻¹' K) := by
  have hc : IsCompact (univ.pi fun _ : ℕ ↦ Icc (-1 : ℝ) 1) :=
    isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine hc.of_isClosed_subset (hk.isClosed.preimage continuous_coordAbs) ?_
  intro x hx n _
  exact abs_le.mp (hbound (coordAbs x) hx n).2

/-- The sign question for compact subsets of the Hilbert cube. -/
def SignsPreserveWeak : Prop :=
  ∀ K : Set (ℕ → ℝ), IsCompact K → (∀ y ∈ K, ∀ n, y n ∈ Icc (0 : ℝ) 1) →
    IsWeaklyInfiniteDimensional K → IsWeaklyInfiniteDimensional ↥(coordAbs ⁻¹' K)

/-- Restrict the light-map question to open surjections with Cantor fibers and a
continuous section through every point of the domain. -/
def OpenCantorPreservesWeak : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X]
    [MetrizableSpace X] [CompactSpace Y] [MetrizableSpace Y] (g : X → Y),
    Continuous g → Function.Surjective g → IsOpenMap g →
    (∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x) →
    (∀ y, Nonempty (↥(g ⁻¹' {y}) ≃ₜ (ℕ → Bool))) →
    IsWeaklyInfiniteDimensional Y → IsWeaklyInfiniteDimensional X

private theorem openCantor_of_0699
    (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    OpenCantorPreservesWeak := by
  intro X Y _ _ _ _ _ _ g hg hs _ _ hc hw
  refine weak_iff_partitions.mpr (h X Y inferInstance inferInstance inferInstance inferInstance
    g hg hs ?_ (weak_iff_partitions.mp hw))
  intro y
  obtain ⟨e⟩ := hc y
  have : TotallyDisconnectedSpace ↥(g ⁻¹' {y}) := e.symm.totallyDisconnectedSpace
  have : CompactSpace ↥(g ⁻¹' {y}) :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥(g ⁻¹' {y})))

private theorem cantor_product_fiber {g : X → Y} (hg : Continuous g) (hs : Function.Surjective g)
    (y : Y) [TotallyDisconnectedSpace ↥(g ⁻¹' {y})] :
    Nonempty (↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ (ℕ → Bool)) := by
  let T := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  obtain ⟨x, hx⟩ := hs y
  have : Nonempty T := ⟨⟨x, hx⟩⟩
  let e : ↥((g ∘ Prod.fst : X × (ℕ → Bool) → Y) ⁻¹' {y}) ≃ₜ T × (ℕ → Bool) :=
    { toFun := fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
      invFun := fun p ↦ ⟨(p.1.val, p.2), p.1.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun :=
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _ }
  have hn : ¬HasIsolatedPoint (T × (ℕ → Bool)) :=
    fun hp ↦ PolishSpaces.piNat_not_hasIsolatedPoint
      (PolishSpaces.prod_hasIsolatedPoint_iff.mp hp).2
  obtain ⟨d⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint hn
  exact ⟨e.trans d⟩

private theorem weak_of_sections [CompactSpace Y] (h : OpenCantorPreservesWeak)
    (hf : Continuous f) (hs : Function.Surjective f)
    (hsec : ∀ x, ∃ s : Y → X, Continuous s ∧ Function.RightInverse s f ∧ s (f x) = x)
    (ht : ∀ y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})) (hw : IsWeaklyInfiniteDimensional Y) :
    IsWeaklyInfiniteDimensional X := by
  have ho : IsOpenMap f := by
    intro U hu
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨s, hsc, he, hx'⟩ := hsec x
    exact ⟨s ⁻¹' U, fun y hy ↦ ⟨s y, hy, he y⟩, hu.preimage hsc, by
      change s (f x) ∈ U
      rwa [hx']⟩
  let g := (f ∘ Prod.fst : X × (ℕ → Bool) → Y)
  have hgs : Function.Surjective g := hs.comp Prod.fst_surjective
  have hsec' (x : X × (ℕ → Bool)) :
      ∃ s : Y → X × (ℕ → Bool), Continuous s ∧ Function.RightInverse s g ∧ s (g x) = x := by
    obtain ⟨s, hsc, he, hx⟩ := hsec x.1
    exact ⟨fun y ↦ (s y, x.2), hsc.prodMk continuous_const, he,
      Prod.ext hx rfl⟩
  have hp := h _ Y g (hf.comp continuous_fst) hgs (ho.comp isOpenMap_fst) hsec'
    (fun y ↦ @cantor_product_fiber X Y _ _ _ _ _ f hf hs y (ht y)) hw
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hp
  have hi : Continuous (fun x : X ↦ (x, fun _ : ℕ ↦ false)) := continuous_id.prodMk continuous_const
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      (hi.isClosedEmbedding fun _ _ e ↦ congrArg Prod.fst e))

private theorem signs_of_openCantor (h : OpenCantorPreservesWeak) : SignsPreserveWeak := by
  intro K hk hbound hw
  let S := coordAbs ⁻¹' K
  have : CompactSpace S := isCompact_iff_compactSpace.mp (isCompact_coordAbs_preimage hk hbound)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let g : S → K := fun x ↦ ⟨coordAbs x.val, x.property⟩
  have hg : Continuous g := (continuous_coordAbs.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Function.Surjective g := by
    intro y
    have he : coordAbs y.val = y.val := funext fun n ↦ abs_of_nonneg (hbound _ y.property n).1
    have hy : y.val ∈ S := show coordAbs y.val ∈ K by
      rw [he]
      exact y.property
    exact ⟨⟨y.val, hy⟩, Subtype.ext he⟩
  refine weak_of_sections h hg hsurj ?_ ?_ hw
  · intro x
    let v (y : K) (n : ℕ) := if 0 ≤ x.val n then y.val n else -y.val n
    have hv : Continuous v := by
      refine continuous_pi fun n ↦ ?_
      have hc : Continuous (fun y : K ↦ y.val n) :=
        (continuous_apply n).comp continuous_subtypeVal
      by_cases hn : 0 ≤ x.val n
      · simpa only [v, hn, ↓reduceIte] using hc
      · simpa only [v, hn, ↓reduceIte, Pi.neg_def] using hc.neg
    have he (y : K) : coordAbs (v y) = y.val := by
      funext n
      change |v y n| = y.val n
      unfold v
      split <;> simp [abs_of_nonneg (hbound _ y.property n).1]
    have hm (y : K) : v y ∈ S := by
      change coordAbs (v y) ∈ K
      rw [he]
      exact y.property
    refine ⟨fun y ↦ ⟨v y, hm y⟩, hv.subtype_mk _, fun y ↦ Subtype.ext (he y), Subtype.ext ?_⟩
    funext n
    change (if 0 ≤ x.val n then |x.val n| else -|x.val n|) = x.val n
    split
    · exact abs_of_nonneg ‹_›
    · rw [abs_of_neg (lt_of_not_ge ‹_›), neg_neg]
  intro y
  let T := g ⁻¹' {y}
  have hsub : Subtype.val '' T ⊆ coordAbs ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact congrArg Subtype.val (mem_singleton_iff.mp hx)
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hc ↦ coordAbs_fiber_totallyDisconnected y.val C (hc.trans hsub)
  exact totallyDisconnectedSpace_subtype_iff.mpr
    (IsEmbedding.subtypeVal.isTotallyDisconnected htd)

/-- TBE-OP-0699 implies the sign question by restricting the absolute-value map. -/
theorem signsPreserveWeak_of_0699 (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim) :
    SignsPreserveWeak :=
  signs_of_openCantor (openCantor_of_0699 h)

/-- TBE-OP-0699 is equivalent to testing just the sign choices over compact subsets
of the Hilbert cube. -/
theorem tbe_op_0699_iff_signs :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ SignsPreserveWeak := by
  refine ⟨signsPreserveWeak_of_0699, ?_⟩
  intro h X Y _ _ _ _ _ _ f hf _ hd hw
  obtain ⟨u, w, hu, hw', hb, he⟩ := exists_sign_embeddings hf hd
  have hK := (weak_iff_of_homeomorph hw'.isEmbedding.toHomeomorph).mp (weak_iff_partitions.mpr hw)
  have hS := h (range w) (isCompact_range hw'.continuous)
    (by rintro _ ⟨y, rfl⟩; exact hb y) hK
  let g : X → ↥(coordAbs ⁻¹' range w) := fun x ↦ ⟨u x, f x, (he x).symm⟩
  have hg : Continuous g := hu.continuous.subtype_mk _
  have hi : Function.Injective g := fun _ _ e ↦ hu.injective (congrArg Subtype.val e)
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hS
  exact weak_iff_partitions.mp (weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding (hg.isClosedEmbedding hi)))

/-- It suffices in TBE-OP-0699 to test open maps with Cantor fibers and a global
continuous section through every point. -/
theorem tbe_op_0699_iff_openCantor :
    ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim ↔ OpenCantorPreservesWeak :=
  ⟨openCantor_of_0699, fun h ↦ tbe_op_0699_iff_signs.mpr (signs_of_openCantor h)⟩

end TopologyByExample.OpenProblems.CoverTests
