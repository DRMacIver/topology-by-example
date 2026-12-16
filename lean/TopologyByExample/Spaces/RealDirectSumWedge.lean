/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.CWComplex.Classical.Subcomplex
public import Mathlib.Topology.GDelta.Basic
public import TopologyByExample.Spaces.RealDirectSum
import all TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CWComplexOfClosed

/-!
# The wedge of two copies of `ℝ^∞`

Inside `ℝ^∞`, the countable direct sum of real lines with its CW topology, take the union `W` of
the points supported on the even coordinates and the points supported on the odd coordinates.
These two copies of `ℝ^∞` meet only at the origin, and `W` is a subcomplex of the cubical cell
structure of `ℝ^∞`, so it is a CW-complex.

Removing the origin disconnects `W`. Removing any other point `x` does not: every remaining point
`y` is joined to the origin by two segments through a point `z` on a fresh axis of the copy
containing `y`, and these segments avoid `x`. So every autohomeomorphism fixes the origin, and a
countable dense set avoiding the origin cannot be carried onto the same set with the origin added.

Finally `W` is the union of its traces on the finite-dimensional subspaces `ℝⁿ`; each is closed
with empty interior, as one can move off it along a fresh axis. So `W` is meagre in itself.

The declarations are in the namespace `TopologyByExample.RealDirectSumWedge`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample.RealDirectSumWedge

open RealDirectSum

/-! ### The cubical cell structure and the wedge -/

/-- The cubical cell structure of `ℝ^∞`. -/
@[instance_reducible]
private noncomputable def cubicalCW : Topology.CWComplex (univ : Set RealDirectSum) where
  cell := CubicalCell
  map := cubicalMapCell
  source_eq _ _ := rfl
  continuousOn d c := (continuous_cubicalToPt d c).continuousOn
  continuousOn_symm d c := by
    refine (continuous_pi fun i ↦ ?_).continuousOn
    exact (continuous_const.mul ((continuous_eval _).sub continuous_const)).sub continuous_const
  pairwiseDisjoint' := by
    rintro ⟨d₁, c₁⟩ _ ⟨d₂, c₂⟩ _ hne
    dsimp only [Function.onFun]
    rw [Set.disjoint_left]
    rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
    have hx1 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₁ c₁ :=
      (cubicalMapCell d₁ c₁).map_source hv₁
    have hx2 : cubicalToPt d₁ c₁ v₁ ∈ cubicalOpenTgt d₂ c₂ := by
      have hEq : cubicalToPt d₂ c₂ v₂ = cubicalToPt d₁ c₁ v₁ := hx₂
      rw [← hEq]; exact (cubicalMapCell d₂ c₂).map_source hv₂
    have hc_eq : c₁.val = c₂.val := by
      ext k
      have h1 := hx1 k
      have h2 := hx2 k
      cases hc1 : c₁.val k <;> cases hc2 : c₂.val k <;> rw [hc1] at h1 <;> rw [hc2] at h2
      · rename_i z₁ z₂
        have : (z₁ : ℝ) = (z₂ : ℝ) := h1.symm.trans h2
        exact congrArg Sum.inl (Int.cast_injective this)
      · rename_i z₁ z₂
        rw [h1] at h2
        have hlt1 : z₂ < z₁ := by exact_mod_cast h2.1
        have hlt2 : z₁ < z₂ + 1 := by exact_mod_cast h2.2
        omega
      · rename_i z₁ z₂
        rw [h2] at h1
        have hlt1 : z₁ < z₂ := by exact_mod_cast h1.1
        have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast h1.2
        omega
      · rename_i z₁ z₂
        have hlt1 : z₁ < z₂ + 1 := by exact_mod_cast lt_trans h1.1 h2.2
        have hlt2 : z₂ < z₁ + 1 := by exact_mod_cast lt_trans h2.1 h1.2
        exact congrArg Sum.inr (by omega)
    apply hne
    have hd : d₁ = d₂ := by rw [← c₁.property, ← c₂.property, hc_eq]
    subst hd
    have : c₁ = c₂ := Subtype.ext hc_eq
    subst this; rfl
  mapsTo' := cubical_mapsTo
  closed' A _ hA := cubical_closed A hA
  union' := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_univ, iff_true]
    let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
    refine ⟨(activeDims (cubicalCodeOf x)).card, c, cubicalInvPt _ c x, ?_, ?_⟩
    · exact Metric.ball_subset_closedBall ((cubicalMapCell _ c).map_target (cubicalCodeOf_mem x))
    · exact (cubicalMapCell _ c).right_inv (cubicalCodeOf_mem x)

/-- The points vanishing at every coordinate satisfying `Q`. -/
def suppSet (Q : ℕ → Prop) : Set RealDirectSum := {x | ∀ k, Q k → x k = 0}

/-- The union of the copies of `ℝ^∞` on the even and on the odd coordinates. -/
def wedgeSet : Set RealDirectSum := suppSet Odd ∪ suppSet Even

/-- The wedge of two copies of `ℝ^∞`, as a subspace of `ℝ^∞`. -/
abbrev W : Type := wedgeSet

/-- Each of the two copies is closed. -/
theorem isClosedSuppSet (Q : ℕ → Prop) : IsClosed (suppSet Q) := by
  have : suppSet Q = ⋂ k, ⋂ (_ : Q k), {x : RealDirectSum | x k = 0} := by
    ext x; simp [suppSet]
  rw [this]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_eval k) continuous_const

/-- The wedge is closed. -/
theorem isClosedWedgeSet : IsClosed wedgeSet :=
  (isClosedSuppSet _).union (isClosedSuppSet _)

/-- The two copies meet only at the origin. -/
theorem eqZeroOfMem {x : RealDirectSum} (h1 : x ∈ suppSet Odd) (h2 : x ∈ suppSet Even) :
    x = 0 :=
  ext fun k ↦ (Nat.even_or_odd k).elim (fun h ↦ (h2 k h).trans (zero_apply k).symm)
    fun h ↦ (h1 k h).trans (zero_apply k).symm

/-- The cell of a point has the point's integer coordinates as vertex coordinates. -/
private theorem codeOfInt {x : RealDirectSum} {k : ℕ} (h : ∃ z : ℤ, x k = z) :
    ∃ z : ℤ, cubicalCodeOf x k = Sum.inl z ∧ x k = z := by
  classical
  refine ⟨h.choose, ?_, h.choose_spec⟩
  simp only [cubicalCodeOf, Finsupp.onFinset_apply]
  exact dite_eq_left h

/-- The closed cell of a point of `suppSet Q` lies in `suppSet Q`. -/
private theorem closedCellSubset {Q : ℕ → Prop} {x : RealDirectSum} (hx : x ∈ suppSet Q)
    {d : ℕ} (c : CubicalCell d) (hc : c.val = cubicalCodeOf x) :
    cubicalMapCell d c '' closedBall 0 1 ⊆ suppSet Q := by
  intro y hy k hk
  rw [cubicalClosed_eq] at hy
  have hyk := hy k
  obtain ⟨z, hz, hxz⟩ := codeOfInt ⟨0, by rw [hx k hk]; simp⟩
  rw [hc, hz] at hyk
  rw [hyk, ← hxz, hx k hk]

/-- The wedge is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace W := by
  let _ := cubicalCW
  let I (n : ℕ) : Set (CubicalCell n) := {j | cubicalMapCell n j '' closedBall 0 1 ⊆ wedgeSet}
  have hcov : (⋃ (n : ℕ) (j : I n),
      Topology.RelCWComplex.openCell (C := (univ : Set RealDirectSum)) n j.val) = wedgeSet := by
    apply Subset.antisymm
    · exact iUnion₂_subset fun n j ↦
        (Topology.RelCWComplex.openCell_subset_closedCell (C := (univ : Set RealDirectSum))
          n j.val).trans j.property
    · intro x hx
      let c : CubicalCell (activeDims (cubicalCodeOf x)).card := ⟨cubicalCodeOf x, rfl⟩
      have hc : c ∈ I _ := by
        rcases hx with hx | hx
        · exact (closedCellSubset hx c rfl).trans subset_union_left
        · exact (closedCellSubset hx c rfl).trans subset_union_right
      refine mem_iUnion₂.mpr ⟨_, ⟨c, hc⟩, ?_⟩
      change x ∈ cubicalMapCell _ c '' ball 0 1
      rw [show ball (0 : Fin _ → ℝ) 1 = (cubicalMapCell _ c).source from rfl,
        (cubicalMapCell _ c).image_source_eq_target]
      exact cubicalCodeOf_mem x
  let E := Topology.CWComplex.Subcomplex.mk' univ wedgeSet I (fun _ j ↦ j.property) hcov
  have : Topology.CWComplex wedgeSet := inferInstanceAs (Topology.CWComplex (E : Set RealDirectSum))
  exact cwComplexSpaceOfClosed isClosedWedgeSet 0 (Or.inl fun k _ ↦ zero_apply k)

/-! ### Segments -/

/-- The affine segment from `a` to `b`. -/
noncomputable def seg (a b : RealDirectSum) (t : ℝ) : RealDirectSum := a + t • (b - a)

/-- Segments are continuous. -/
theorem continuousSeg (a b : RealDirectSum) : Continuous (seg a b) :=
  RealDirectSum.continuous_add.comp (continuous_const.prodMk
    (RealDirectSum.continuous_smul.comp (continuous_id.prodMk continuous_const)))

/-- Coordinates of a segment. -/
theorem segApply (a b : RealDirectSum) (t : ℝ) (k : ℕ) :
    seg a b t k = a k + t * (b k - a k) := by
  rw [seg, RealDirectSum.add_apply, smul_apply, sub_apply]

/-- A segment between points of `suppSet Q` stays in `suppSet Q`. -/
theorem segMem {Q : ℕ → Prop} {a b : RealDirectSum} (ha : a ∈ suppSet Q) (hb : b ∈ suppSet Q)
    (t : ℝ) : seg a b t ∈ suppSet Q := fun k hk ↦ by
  rw [segApply, ha k hk, hb k hk]; ring

/-- A point vanishes at all large coordinates. -/
theorem eventuallyZero (x : RealDirectSum) : ∃ n, ∀ k, n ≤ k → x k = 0 := by
  obtain ⟨n, v, rfl⟩ := exists_embedN x
  exact ⟨n, mem_range_embedN_iff.1 ⟨v, rfl⟩⟩

/-- The unit vector on axis `m`. -/
noncomputable def axis (m : ℕ) : RealDirectSum := single m 1

/-- The unit vector on an axis outside `Q` lies in `suppSet Q`. -/
theorem axisMem {Q : ℕ → Prop} {m : ℕ} (hm : ¬Q m) : axis m ∈ suppSet Q := fun k hk ↦ by
  have : m ≠ k := fun h ↦ hm (h ▸ hk)
  simp [axis, single_apply, this]

/-- The origin lies in every `suppSet Q`. -/
theorem zeroMem (Q : ℕ → Prop) : (0 : RealDirectSum) ∈ suppSet Q := fun k _ ↦ zero_apply k

/-- Two segments through a fresh axis join `y` to the origin while avoiding `x`. -/
theorem chain {Q : ℕ → Prop} (hQ : ∀ n, ∃ m, n ≤ m ∧ ¬Q m) {x y : RealDirectSum}
    (hy : y ∈ suppSet Q) (hx0 : x ≠ 0) (hxy : y ≠ x) :
    ∃ t ⊆ suppSet Q \ {x}, 0 ∈ t ∧ y ∈ t ∧ IsPreconnected t := by
  obtain ⟨n₁, h₁⟩ := eventuallyZero x
  obtain ⟨n₂, h₂⟩ := eventuallyZero y
  obtain ⟨m, hm, hQm⟩ := hQ (n₁ + n₂)
  have hxm : x m = 0 := h₁ m (by omega)
  have hym : y m = 0 := h₂ m (by omega)
  have hz := axisMem hQm
  have hzm : axis m m = 1 := by simp [axis, single_apply]
  let t := seg 0 (axis m) '' Icc 0 1 ∪ seg (axis m) y '' Icc 0 1
  have hz1 : axis m ∈ seg 0 (axis m) '' Icc 0 1 :=
    ⟨1, right_mem_Icc.2 zero_le_one, by simp [seg]⟩
  have hz2 : axis m ∈ seg (axis m) y '' Icc 0 1 :=
    ⟨0, left_mem_Icc.2 zero_le_one, by simp [seg]⟩
  refine ⟨t, ?_, Or.inl ⟨0, left_mem_Icc.2 zero_le_one, by simp [seg]⟩,
    Or.inr ⟨1, right_mem_Icc.2 zero_le_one, by simp [seg]⟩,
    (isPreconnected_Icc.image _ (continuousSeg _ _).continuousOn).union (axis m) hz1 hz2
      (isPreconnected_Icc.image _ (continuousSeg _ _).continuousOn)⟩
  rintro _ (⟨s, -, rfl⟩ | ⟨s, -, rfl⟩)
  · refine ⟨segMem (zeroMem Q) hz s, fun he ↦ hx0 ?_⟩
    have hs : s = 0 := by
      have := congrArg (fun w : RealDirectSum ↦ w m) he
      simp only [segApply, zero_apply, hzm, hxm] at this
      linarith
    rw [← mem_singleton_iff.1 he, hs]
    simp [seg]
  · refine ⟨segMem hz hy s, fun he ↦ hxy ?_⟩
    have hs : s = 1 := by
      have := congrArg (fun w : RealDirectSum ↦ w m) he
      simp only [segApply, hzm, hym, hxm] at this
      linarith
    rw [← mem_singleton_iff.1 he, hs]
    simp [seg]

/-- Every natural number is exceeded by an even one. -/
theorem existsEven (n : ℕ) : ∃ m, n ≤ m ∧ ¬Odd m :=
  ⟨2 * n, by omega, by simp⟩

/-- Every natural number is exceeded by an odd one. -/
theorem existsOdd (n : ℕ) : ∃ m, n ≤ m ∧ ¬Even m :=
  ⟨2 * n + 1, by omega, by simp⟩

/-! ### The origin is the only cut point -/

/-- The origin of the wedge. -/
noncomputable def o : W := ⟨0, Or.inl (zeroMem _)⟩

/-- Removing a point other than the origin leaves the wedge preconnected. -/
theorem isPreconnectedCompl {x : W} (hx : x ≠ o) : IsPreconnected ({x}ᶜ : Set W) := by
  have hx0 : (x : RealDirectSum) ≠ 0 := fun h ↦ hx (Subtype.ext h)
  refine isPreconnected_of_forall o fun y hy ↦ ?_
  have hyx : (y : RealDirectSum) ≠ x := fun h ↦ hy (Subtype.ext h)
  obtain ⟨t, hts, h0, hyt, ht⟩ : ∃ t ⊆ wedgeSet \ {(x : RealDirectSum)}, (0 : RealDirectSum) ∈ t ∧
      (y : RealDirectSum) ∈ t ∧ IsPreconnected t := by
    rcases y.property with h | h
    · obtain ⟨t, hts, h0, hyt, ht⟩ := chain existsEven h hx0 hyx
      exact ⟨t, fun z hz ↦ ⟨Or.inl (hts hz).1, (hts hz).2⟩, h0, hyt, ht⟩
    · obtain ⟨t, hts, h0, hyt, ht⟩ := chain existsOdd h hx0 hyx
      exact ⟨t, fun z hz ↦ ⟨Or.inr (hts hz).1, (hts hz).2⟩, h0, hyt, ht⟩
  refine ⟨Subtype.val ⁻¹' t, fun z hz hzx ↦ (hts hz).2 (by rw [mem_singleton_iff.1 hzx]; rfl),
    h0, hyt, ?_⟩
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
    inter_eq_self_of_subset_right fun z hz ↦ (hts hz).1]
  exact ht

/-- Removing the origin disconnects the wedge. -/
theorem notIsPreconnectedCompl : ¬IsPreconnected ({o}ᶜ : Set W) := by
  intro h
  have hu : IsOpen (Subtype.val ⁻¹' (suppSet Even)ᶜ : Set W) :=
    (isClosedSuppSet _).isOpen_compl.preimage continuous_subtypeVal
  have hv : IsOpen (Subtype.val ⁻¹' (suppSet Odd)ᶜ : Set W) :=
    (isClosedSuppSet _).isOpen_compl.preimage continuous_subtypeVal
  have he : axis 0 ∈ suppSet Odd := axisMem (by simp)
  have hd : axis 1 ∈ suppSet Even := axisMem (by simp)
  have he0 : axis 0 0 = 1 := by simp [axis, single_apply]
  have hd1 : axis 1 1 = 1 := by simp [axis, single_apply]
  obtain ⟨z, -, hzu, hzv⟩ := h _ _ hu hv (fun z hz ↦ by
      rcases z.property with h1 | h2
      · refine Or.inl fun h2 ↦ hz ?_
        exact Subtype.ext (eqZeroOfMem h1 h2)
      · refine Or.inr fun h1 ↦ hz ?_
        exact Subtype.ext (eqZeroOfMem h1 h2))
    ⟨⟨axis 0, Or.inl he⟩, fun h ↦ by
      have := congrArg (fun w : W ↦ (w : RealDirectSum) 0) h
      simp [o, he0] at this, fun h ↦ by
      have := h 0 (by simp)
      rw [he0] at this
      exact one_ne_zero this⟩
    ⟨⟨axis 1, Or.inr hd⟩, fun h ↦ by
      have := congrArg (fun w : W ↦ (w : RealDirectSum) 1) h
      simp [o, hd1] at this, fun h ↦ by
      have := h 1 (by simp)
      rw [hd1] at this
      exact one_ne_zero this⟩
  rcases z.property with h1 | h2
  · exact hzv h1
  · exact hzu h2

/-- Every autohomeomorphism of the wedge fixes the origin. -/
theorem homeomorphFix (h : W ≃ₜ W) : h o = o := by
  by_contra hne
  apply notIsPreconnectedCompl
  have hc := (isPreconnectedCompl hne).image h.symm h.symm.continuous.continuousOn
  rwa [Homeomorph.image_compl, image_singleton, h.symm_apply_apply] at hc

/-- The origin is not isolated in the wedge. -/
instance neBotO : NeBot (𝓝[≠] o) := by
  rw [← mem_closure_iff_nhdsWithin_neBot]
  let g : ℝ → W := fun t ↦ ⟨seg 0 (axis 0) t, Or.inl (segMem (zeroMem _) (axisMem (by simp)) t)⟩
  have hg : Continuous g := (continuousSeg _ _).subtype_mk _
  have hg0 : g 0 = o := Subtype.ext (by simp [g, seg, o])
  rw [← hg0]
  refine map_mem_closure hg (by rw [closure_compl_singleton (0 : ℝ)]; exact mem_univ _)
    fun t ht hgt ↦ ?_
  have := congrArg (fun w : W ↦ (w : RealDirectSum) 0) (mem_singleton_iff.1 hgt)
  simp only [g, segApply, RealDirectSum.zero_apply, axis, single_apply, ite_true] at this
  exact ht (by simpa using this)

/-- The wedge is not countable dense homogeneous. -/
theorem notCountableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace W := by
  intro hcdh
  have : SeparableSpace W := hereditarilySeparableSpace.out wedgeSet
  obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense W
  let D := D₀ \ {o}
  have hDd : Dense D := hD₀d.sdiff_singleton o
  have hDc : D.Countable := hD₀c.mono sdiff_subset
  obtain ⟨h, hh⟩ := hcdh.out D (insert o D) hDc hDd (hDc.insert o)
    (hDd.mono (subset_insert _ _))
  have : o ∈ h '' D := hh ▸ mem_insert o D
  obtain ⟨d, hd, hdo⟩ := this
  apply hd.2
  apply h.injective
  rw [hdo, homeomorphFix]

/-! ### The wedge is meagre in itself -/

/-- The trace of the wedge on `ℝⁿ` has empty interior. -/
theorem interiorTrace (n : ℕ) :
    interior (Subtype.val ⁻¹' range (embedN n) : Set W) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
  obtain ⟨Q, hxQ, hm', m, hm, hQm⟩ : ∃ Q : ℕ → Prop, (x : RealDirectSum) ∈ suppSet Q ∧
      (suppSet Q ⊆ wedgeSet) ∧ ∃ m, n ≤ m ∧ ¬Q m := by
    rcases x.property with h | h
    · exact ⟨Odd, h, subset_union_left, existsEven n⟩
    · exact ⟨Even, h, subset_union_right, existsOdd n⟩
  have hxm : (x : RealDirectSum) m = 0 :=
    mem_range_embedN_iff.1
      (interior_subset (s := (Subtype.val ⁻¹' range (embedN n) : Set W)) hx) m hm
  have hmemQ (t : ℝ) : (x : RealDirectSum) + t • axis m ∈ suppSet Q := fun k hk ↦ by
    rw [RealDirectSum.add_apply, smul_apply, hxQ k hk, axisMem hQm k hk]; ring
  let g : ℝ → W := fun t ↦ ⟨x + t • axis m, hm' (hmemQ t)⟩
  have hg : Continuous g :=
    (RealDirectSum.continuous_add.comp (continuous_const.prodMk
      (RealDirectSum.continuous_smul.comp (continuous_id.prodMk continuous_const)))).subtype_mk _
  have hg0 : g 0 = x := Subtype.ext (by simp [g])
  have hnhds : g ⁻¹' interior (Subtype.val ⁻¹' range (embedN n) : Set W) ∈ 𝓝 (0 : ℝ) :=
    hg.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds (hg0 ▸ hx))
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hnhds
  have ht : ε / 2 ∈ g ⁻¹' interior (Subtype.val ⁻¹' range (embedN n) : Set W) :=
    hball (by simpa [abs_of_pos hε] using half_lt_self hε)
  have hmem := mem_range_embedN_iff.1
    (interior_subset (s := (Subtype.val ⁻¹' range (embedN n) : Set W)) ht) m hm
  have hzm : axis m m = 1 := by simp [axis, single_apply]
  simp only [g, RealDirectSum.add_apply, smul_apply, hxm, hzm] at hmem
  linarith

/-- The wedge is meagre in itself. -/
theorem isMeagreUniv : IsMeagre (univ : Set W) := by
  have hcov : (univ : Set W) ⊆ ⋃ n, (Subtype.val ⁻¹' range (embedN n) : Set W) := fun x _ ↦ by
    obtain ⟨n, v, hv⟩ := exists_embedN (x : RealDirectSum)
    exact mem_iUnion.2 ⟨n, v, hv⟩
  refine IsMeagre.mono hcov ?_
  exact isMeagre_iUnion fun n ↦ (((isClosed_range_embedN n).preimage
    continuous_subtypeVal).isNowhereDense_iff.2 (interiorTrace n)).isMeagre

end TopologyByExample.RealDirectSumWedge
