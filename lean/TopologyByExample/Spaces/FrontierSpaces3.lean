/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Exp
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.LeafBundle008
public import TopologyByExample.Spaces.OrbitPairs
public import TopologyByExample.Spaces.PairAlphaSlice
public import TopologyByExample.Spaces.PairAlphaTree
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.MoreCompressions
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Space additions for frontier mining (R3)

This file formalizes space additions from Round 3 and harvested Wave 1 pilot proofs:

1. `TopologyByExample.PlaneTwoOrigins`: the plane `ℝ × ℝ` with two origins
   (`WithOrigins (ℝ × ℝ) 0 Bool`), which is nontrivial, locally 2-Euclidean, T₁, non-Hausdorff,
   not weakly infinite-dimensional, second countable, and path connected.
2. `TopologyByExample.CountableComplementExtension`: cut-point space, strong 2-homogeneity, and
   absence of nontrivial convergent sequences.
3. `TopologyByExample.OrbitArray.Point false`: the homeomorphism fixed-point property, since the
   unique minimal open neighbourhood of size `1` is fixed by every autohomeomorphism.
4. `TopologyByExample.AttachedDispersionFan`: failure of cozero complementation and
   σ-connectedness (lifted from the Knaster–Kuratowski fan).
5. `TopologyByExample.TwoBranchLine`: two copies of `ℝ` glued along `(-∞, 0)`.
6. `TopologyByExample.RealBranchingLine`: `ℝ`-many copies of `ℝ` glued along `(-∞, 0)`.
7. `TopologyByExample.Alpha.Slice.Point`, `Alpha.Tree.Point`, and `TorontoRows.Space`:
   harvested verified properties (`sigma-space`, `separable-compression`, `~weak-hausdorff`,
   `~compact-open-homeo-group`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ### 1. The plane with two origins -/

/-- The *plane with two origins*: `ℝ × ℝ` with the origin `0` replaced by two points. -/
abbrev PlaneTwoOrigins : Type :=
  WithOrigins (ℝ × ℝ) 0 Bool

namespace PlaneTwoOrigins

open WithOrigins

private instance : (𝓝[≠] (0 : ℝ × ℝ)).NeBot := by
  refine mem_closure_iff_nhdsWithin_neBot.1 (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
  refine ⟨(ε / 2, 0), fun h ↦ (half_pos hε).ne' (congrArg Prod.fst h), ?_⟩
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  simp only [Prod.fst_zero, Prod.snd_zero, zero_sub, abs_neg, abs_zero,
    abs_of_pos (half_pos hε), max_eq_left (half_pos hε).le]
  linarith

/-- The plane with two origins is nontrivial. -/
theorem nontrivial : Nontrivial PlaneTwoOrigins :=
  ⟨origin false, origin true, origin_injective.ne Bool.false_ne_true⟩

/-- The plane with two origins is locally 2-Euclidean. -/
theorem locallyNEuclidean : LocalModels.Fixed false PlaneTwoOrigins := by
  refine ⟨2, fun y ↦ ?_⟩
  obtain ⟨x, i, rfl⟩ := exists_mk y
  exact ((LocalModels.self x).change _root_.Homeomorph.finTwoArrow.symm).push
    (isOpenEmbedding_chart i)

/-- The plane with two origins is T₁. -/
theorem t1Space : T1Space PlaneTwoOrigins :=
  inferInstance

/-- The plane with two origins is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space PlaneTwoOrigins :=
  WithOrigins.not_t2Space

/-- The plane with two origins is not weakly infinite-dimensional: it fails normality because the
two origins are disjoint closed singletons with no disjoint open neighbourhoods. -/
theorem not_weaklyInfiniteDimensionalSpace :
    ¬ WeaklyInfiniteDimensionalSpace PlaneTwoOrigins := by
  intro h
  have : NormalSpace PlaneTwoOrigins :=
    PolishSpaces.normalSpace_of_weaklyInfiniteDimensional (h := h)
  have hne : (origin false : PlaneTwoOrigins) ≠ origin true :=
    origin_injective.ne Bool.false_ne_true
  obtain ⟨U, V, hU, hV, h0U, h1V, hUV⟩ :=
    normal_separation isClosed_singleton isClosed_singleton
      (disjoint_left.2 fun _ h1 h2 ↦ hne (h1.symm.trans h2))
  obtain ⟨_, -, hx⟩ := exists_mk_mem_inter (hU.mem_nhds (h0U rfl)) (hV.mem_nhds (h1V rfl))
  exact hUV.ne_of_mem hx.1 hx.2 rfl

/-- The plane with two origins is second countable. -/
theorem secondCountableTopology : SecondCountableTopology PlaneTwoOrigins :=
  WithOrigins.secondCountableTopology

/-- The plane with two origins is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace PlaneTwoOrigins :=
  ⟨inferInstance, WithOrigins.pathPreconnectedSpace.joined⟩

end PlaneTwoOrigins

/-! ### 2. Countable complement extension topology -/

namespace CountableComplementExtension

/-- Every point of the countable complement extension topology is a cut point: removing `p`
splits the space into the open rays `(-∞, p)` and `(p, ∞)`. -/
theorem cutPointSpace : CutPointSpace CountableComplementExtension := by
  refine { toConnectedSpace := { preconnectedSpace with toNonempty := inferInstance }
           cut := fun p hp ↦ ?_ }
  let r := toReal p
  obtain ⟨z, -, hz1, hz2⟩ := hp (toReal ⁻¹' Iio r) (toReal ⁻¹' Ioi r)
    (isOpen_preimage_toReal isOpen_Iio) (isOpen_preimage_toReal isOpen_Ioi)
    (fun x hx ↦ lt_or_gt_of_ne fun h ↦ hx (toReal.injective h))
    ⟨toReal.symm (r - 1), fun h ↦ by
      have : r - 1 = r := by simpa [r] using congrArg toReal h
      linarith, by simp [r]⟩
    ⟨toReal.symm (r + 1), fun h ↦ by
      have : r + 1 = r := by simpa [r] using congrArg toReal h
      linarith, by simp [r]⟩
  exact lt_asymm (show toReal z < r from hz1) hz2

private def liftRealHomeomorph (e : ℝ ≃ₜ ℝ) :
    CountableComplementExtension ≃ₜ CountableComplementExtension where
  toEquiv := toReal.trans (e.toEquiv.trans toReal.symm)
  continuous_toFun := by
    refine continuous_def.2 fun s hs ↦ ?_
    obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.1 hs
    exact isOpen_preimage_diff (hU.preimage e.continuous) (hC.preimage e.injective)
  continuous_invFun := by
    refine continuous_def.2 fun s hs ↦ ?_
    obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.1 hs
    exact isOpen_preimage_diff (hU.preimage e.symm.continuous) (hC.preimage e.symm.injective)

/-- The countable complement extension topology is strongly 2-homogeneous: every invertible
affine map of `ℝ` lifts to an autohomeomorphism. -/
theorem stronglyTwoHomogeneousSpace :
    StronglyTwoHomogeneousSpace CountableComplementExtension := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let a₁ := toReal x₁
  let a₂ := toReal x₂
  let b₁ := toReal y₁
  let b₂ := toReal y₂
  have ha : a₂ - a₁ ≠ 0 := sub_ne_zero.2 fun h ↦ hx (toReal.injective h.symm)
  have hb : b₂ - b₁ ≠ 0 := sub_ne_zero.2 fun h ↦ hy (toReal.injective h.symm)
  let m : ℝ := (b₂ - b₁) / (a₂ - a₁)
  have hm : m ≠ 0 := div_ne_zero hb ha
  let e : ℝ ≃ₜ ℝ :=
    { toFun := fun t ↦ b₁ + m * (t - a₁)
      invFun := fun s ↦ a₁ + m⁻¹ * (s - b₁)
      left_inv := fun t ↦ by
        dsimp only
        have h1 : b₁ + m * (t - a₁) - b₁ = m * (t - a₁) := by linarith
        rw [h1, ← mul_assoc, inv_mul_cancel₀ hm, one_mul]
        linarith
      right_inv := fun s ↦ by
        dsimp only
        have h1 : a₁ + m⁻¹ * (s - b₁) - a₁ = m⁻¹ * (s - b₁) := by linarith
        rw [h1, ← mul_assoc, mul_inv_cancel₀ hm, one_mul]
        linarith
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  refine ⟨liftRealHomeomorph e, ?_, ?_⟩
  · apply toReal.injective
    change b₁ + m * (a₁ - a₁) = b₁
    simp
  · apply toReal.injective
    change b₁ + m * (a₂ - a₁) = b₂
    dsimp only [m]
    rw [div_mul_cancel₀ _ ha]
    linarith

/-- The countable complement extension topology has no nontrivial convergent sequence, since it is
anticompact. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ HasNontrivialConvergentSequence CountableComplementExtension := by
  let : AnticompactSpace CountableComplementExtension := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

end CountableComplementExtension

/-! ### 3. Homeomorphism fixed-point property for `OrbitArray.Point false` -/

namespace OrbitArray

private def orbitKernel (x : Point false) : Set (Point false) :=
  {y | ∀ U : Set (Point false), IsOpen U → x ∈ U → y ∈ U}

private theorem orbitKernel_eq (x : Point false) :
    orbitKernel x = range (Point.mk (s := false) x.row) := by
  ext y
  constructor
  · intro hy
    have hrowOpen : IsOpen {z : Point false | z.row = x.row} :=
      fun _ hz _ _ he ↦ he.trans hz
    have he : y.row = x.row := hy _ hrowOpen rfl
    cases y with
    | mk r i =>
      dsimp only at he
      subst he
      exact ⟨i, rfl⟩
  · rintro ⟨i, rfl⟩ U hU hx
    exact hU x hx (.inl rfl) ⟨x.row, i⟩ rfl

private theorem orbitKernel_ncard (x : Point false) : (orbitKernel x).ncard = x.row + 1 := by
  have hi : Function.Injective (Point.mk (s := false) x.row) := fun i j e ↦
    eq_of_heq (Point.mk.inj e).2
  rw [orbitKernel_eq, ncard_range_of_injective hi, Nat.card_fin]

private theorem orbitKernel_ncard_map (h : Point false ≃ₜ Point false) (x : Point false) :
    (orbitKernel (h x)).ncard = (orbitKernel x).ncard := by
  have hm (f : Point false ≃ₜ Point false) (z : Point false) :
      MapsTo f (orbitKernel z) (orbitKernel (f z)) :=
    fun _ hy _ hU ↦ hy _ (hU.preimage f.continuous)
  have he : h '' orbitKernel x = orbitKernel (h x) := by
    refine Subset.antisymm (hm h x).image_subset ?_
    intro y hy
    exact ⟨h.symm y, by simpa using hm h.symm (h x) hy, h.apply_symm_apply y⟩
  rw [← he, ncard_image_of_injective _ h.injective]

/-- Every autohomeomorphism of `OrbitArray.Point false` fixes `centre 0`, the unique point whose
minimal open neighbourhood has cardinality `1`. -/
theorem Point.homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (Point false) := by
  refine ⟨fun h ↦ ⟨centre 0, ?_⟩⟩
  have hcard : (h (centre 0)).row + 1 = 1 := by
    have := orbitKernel_ncard_map h (centre 0)
    rwa [orbitKernel_ncard, orbitKernel_ncard] at this
  cases hz : h (centre 0) with
  | mk r i =>
    rw [hz] at hcard
    have hr : r = 0 := Nat.succ.inj hcard
    subst hr
    exact congrArg (Point.mk 0) (Fin.eq_zero i)

end OrbitArray

/-! ### 4. Attached dispersion fan: cozero complementation and σ-connectedness -/

private theorem kk_exists_rat {f : KnasterKuratowskiFan → ℕ} {K : ℕ → Set (ℝ × ℝ)}
    (hKmem : ∀ q : KnasterKuratowski.params, q.val ∈ K (f (KnasterKuratowski.toFan q)))
    {c : ℝ} (hc : c ∈ cantorSet) (hcE : c ∉ KnasterKuratowski.endpoints)
    {y : Icc (0 : ℝ) (1 / 2)} (h1 : ¬ ∃ n : ℕ, (c, (y : ℝ)) ∈ K n) (h2 : (y : ℝ) ≠ 1 / 2) :
    (y : ℝ) ∈ range ((↑) : ℚ → ℝ) := by
  by_contra hirr
  let p : KnasterKuratowski.params :=
    ⟨(c, (y : ℝ)), hc, ⟨y.property.1, lt_of_le_of_ne y.property.2 h2⟩, iff_of_false hcE hirr⟩
  exact h1 ⟨f (KnasterKuratowski.toFan p), hKmem p⟩

private theorem kk_dichotomy {f : KnasterKuratowskiFan → ℕ} {K : ℕ → Set (ℝ × ℝ)}
    (hKc : ∀ n, IsClosed (K n))
    (hKmem : ∀ q : KnasterKuratowski.params, q.val ∈ K (f (KnasterKuratowski.toFan q)))
    (hdisj : ∀ n m, n ≠ m → Disjoint (K n ∩ K m) KnasterKuratowski.params)
    (hapex : ∀ n, n ≠ f KnasterKuratowski.apexPt → ∀ c : ℝ, (c, (1 / 2 : ℝ)) ∉ K n)
    {c : ℝ} (hc : c ∈ cantorSet) (hcE : c ∉ KnasterKuratowski.endpoints) :
    (∀ (y : ℝ) (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y),
      f (KnasterKuratowski.toFan ⟨(c, y), hc, hy, iff_of_false hcE hirr⟩) =
        f KnasterKuratowski.apexPt) ∨
    (∃ (n m : ℕ) (q : ℚ), n ≠ m ∧ (q : ℝ) ∈ Ico (0 : ℝ) (1 / 2) ∧
      (c, (q : ℝ)) ∈ K n ∧ (c, (q : ℝ)) ∈ K m) := by
  classical
  by_cases hB : ∃ (n m : ℕ) (q : ℚ), n ≠ m ∧ (q : ℝ) ∈ Ico (0 : ℝ) (1 / 2) ∧
      (c, (q : ℝ)) ∈ K n ∧ (c, (q : ℝ)) ∈ K m
  · exact Or.inr hB
  · left
    let k₀ := f KnasterKuratowski.apexPt
    have huniq : ∀ (y : Icc (0 : ℝ) (1 / 2)) (n m : ℕ),
        (c, (y : ℝ)) ∈ K n → (c, (y : ℝ)) ∈ K m → n = m := by
      intro y n m hn hm
      by_contra hnm
      rcases y.property.2.eq_or_lt with htop | hlt
      · by_cases hnk : n = k₀
        · exact hapex m (fun h ↦ hnm (hnk.trans h.symm)) c (htop ▸ hm)
        · exact hapex n hnk c (htop ▸ hn)
      · have hyIco : (y : ℝ) ∈ Ico (0 : ℝ) (1 / 2) := ⟨y.property.1, hlt⟩
        by_cases hrat : (y : ℝ) ∈ range ((↑) : ℚ → ℝ)
        · obtain ⟨q, hq⟩ := hrat
          exact hB ⟨n, m, q, hnm, hq.symm ▸ hyIco, hq.symm ▸ hn, hq.symm ▸ hm⟩
        · exact disjoint_left.1 (hdisj n m hnm) ⟨hn, hm⟩ ⟨hc, hyIco, iff_of_false hcE hrat⟩
    let g : Icc (0 : ℝ) (1 / 2) → ℕ ⊕ ℚ ⊕ Unit := fun y ↦
      if h1 : ∃ n : ℕ, (c, (y : ℝ)) ∈ K n then Sum.inl h1.choose
      else if h2 : (y : ℝ) = 1 / 2 then Sum.inr (Sum.inr ())
      else Sum.inr (Sum.inl (kk_exists_rat hKmem hc hcE h1 h2).choose)
    have hg_closed : ∀ s : ℕ ⊕ ℚ ⊕ Unit, IsClosed {y : Icc (0 : ℝ) (1 / 2) | g y = s} := by
      rintro (n | q | ⟨⟩)
      · have heq : {y : Icc (0 : ℝ) (1 / 2) | g y = Sum.inl n} =
            (fun y : Icc (0 : ℝ) (1 / 2) ↦ (c, (y : ℝ))) ⁻¹' K n := by
          ext y
          change g y = Sum.inl n ↔ (c, (y : ℝ)) ∈ K n
          dsimp only [g]
          by_cases h1 : ∃ m : ℕ, (c, (y : ℝ)) ∈ K m
          · rw [dite_eq_left h1]
            exact ⟨fun h ↦ (Sum.inl.inj h) ▸ h1.choose_spec,
              fun hn ↦ congrArg Sum.inl (huniq y h1.choose n h1.choose_spec hn)⟩
          · rw [dite_eq_right h1]
            by_cases h2 : (y : ℝ) = 1 / 2
            · rw [dite_eq_left h2]
              exact ⟨fun h ↦ (by cases h), fun hn ↦ absurd ⟨n, hn⟩ h1⟩
            · rw [dite_eq_right h2]
              exact ⟨fun h ↦ (by cases h), fun hn ↦ absurd ⟨n, hn⟩ h1⟩
        rw [heq]
        exact (hKc n).preimage (continuous_const.prodMk continuous_subtypeVal)
      · refine Set.Subsingleton.isClosed fun y₁ hy₁ y₂ hy₂ ↦ ?_
        have hval : ∀ y : Icc (0 : ℝ) (1 / 2),
            g y = Sum.inr (Sum.inl q) → (q : ℝ) = (y : ℝ) := by
          intro y hy
          dsimp only [g] at hy
          by_cases h1 : ∃ n : ℕ, (c, (y : ℝ)) ∈ K n
          · rw [dite_eq_left h1] at hy
            cases hy
          · rw [dite_eq_right h1] at hy
            by_cases h2 : (y : ℝ) = 1 / 2
            · rw [dite_eq_left h2] at hy
              cases hy
            · rw [dite_eq_right h2] at hy
              exact (Sum.inl.inj (Sum.inr.inj hy)) ▸
                (kk_exists_rat hKmem hc hcE h1 h2).choose_spec
        exact Subtype.ext ((hval y₁ hy₁).symm.trans (hval y₂ hy₂))
      · refine Set.Subsingleton.isClosed fun y₁ hy₁ y₂ hy₂ ↦ ?_
        have hval : ∀ y : Icc (0 : ℝ) (1 / 2),
            g y = Sum.inr (Sum.inr ()) → (y : ℝ) = 1 / 2 := by
          intro y hy
          dsimp only [g] at hy
          by_cases h1 : ∃ n : ℕ, (c, (y : ℝ)) ∈ K n
          · rw [dite_eq_left h1] at hy
            cases hy
          · rw [dite_eq_right h1] at hy
            by_cases h2 : (y : ℝ) = 1 / 2
            · exact h2
            · rw [dite_eq_right h2] at hy
              cases hy
        exact Subtype.ext ((hval y₁ hy₁).trans (hval y₂ hy₂).symm)
    have : CompactSpace (Icc (0 : ℝ) (1 / 2)) := isCompact_iff_compactSpace.1 isCompact_Icc
    have : PreconnectedSpace (Icc (0 : ℝ) (1 / 2)) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc
    have : RadialMore.SigmaConnected (Icc (0 : ℝ) (1 / 2)) := RadialMore.compact
    obtain ⟨e, he⟩ := Countable.exists_injective_nat (ℕ ⊕ ℚ ⊕ Unit)
    have he_closed : ∀ m : ℕ, IsClosed {y : Icc (0 : ℝ) (1 / 2) | (e ∘ g) y = m} := fun m ↦ by
      by_cases hm : ∃ s, e s = m
      · obtain ⟨s, rfl⟩ := hm
        have hset : {y : Icc (0 : ℝ) (1 / 2) | (e ∘ g) y = e s} = {y | g y = s} := by
          ext y
          simp [he.eq_iff]
        rw [hset]
        exact hg_closed s
      · have hset : {y : Icc (0 : ℝ) (1 / 2) | (e ∘ g) y = m} = ∅ := by
          ext y
          simp only [mem_ofPred_eq, Function.comp_apply, mem_empty_iff_false, iff_false]
          exact fun h ↦ hm ⟨g y, h⟩
        rw [hset]
        exact isClosed_empty
    have hg_const : ∀ y₁ y₂ : Icc (0 : ℝ) (1 / 2), g y₁ = g y₂ :=
      fun y₁ y₂ ↦ he (RadialMore.SigmaConnected.out (e ∘ g) he_closed y₁ y₂)
    intro y hy hirr
    let p : KnasterKuratowski.params := ⟨(c, y), hc, hy, iff_of_false hcE hirr⟩
    let yp : Icc (0 : ℝ) (1 / 2) := ⟨y, Ico_subset_Icc_self hy⟩
    let yt : Icc (0 : ℝ) (1 / 2) := ⟨1 / 2, by norm_num⟩
    have hgp : g yp = Sum.inl (f (KnasterKuratowski.toFan p)) := by
      have hp : ∃ n : ℕ, (c, (yp : ℝ)) ∈ K n := ⟨f (KnasterKuratowski.toFan p), hKmem p⟩
      dsimp only [g]
      rw [dite_eq_left hp]
      exact congrArg Sum.inl (huniq yp hp.choose _ hp.choose_spec (hKmem p))
    have hgt : g yt = Sum.inl (f (KnasterKuratowski.toFan p)) := (hg_const yt yp).trans hgp
    by_contra hne
    dsimp only [g] at hgt
    by_cases h1 : ∃ n : ℕ, (c, (yt : ℝ)) ∈ K n
    · rw [dite_eq_left h1] at hgt
      exact hapex _ hne c ((Sum.inl.inj hgt) ▸ h1.choose_spec)
    · rw [dite_eq_right h1] at hgt
      by_cases h2 : (yt : ℝ) = 1 / 2
      · rw [dite_eq_left h2] at hgt
        cases hgt
      · rw [dite_eq_right h2] at hgt
        cases hgt

/-- The Knaster–Kuratowski fan is σ-connected: in any countable closed partition, Baire category
on the Cantor set and Sierpiński's theorem on the vertical segments force the apex's piece to
contain a dense set of generic points, hence the whole fan. -/
theorem KnasterKuratowskiFan.sigmaConnected : RadialMore.SigmaConnected KnasterKuratowskiFan := by
  refine ⟨fun f hf ↦ ?_⟩
  let K : ℕ → Set (ℝ × ℝ) := fun n ↦
    closure (((↑) : KnasterKuratowski.params → ℝ × ℝ) ''
      (KnasterKuratowski.toFan ⁻¹' {z | f z = n}))
  have hKc : ∀ n, IsClosed (K n) := fun _ ↦ isClosed_closure
  have hKmem : ∀ q : KnasterKuratowski.params, q.val ∈ K (f (KnasterKuratowski.toFan q)) :=
    fun q ↦ subset_closure ⟨q, rfl, rfl⟩
  have hmem_of_mem_K : ∀ (n : ℕ) (q : KnasterKuratowski.params),
      q.val ∈ K n → f (KnasterKuratowski.toFan q) = n := by
    intro n q hq
    by_contra hne
    have hopen : IsOpen (KnasterKuratowski.toFan ⁻¹' {z | f z = n}ᶜ) :=
      (hf n).isOpen_compl.preimage KnasterKuratowski.continuous_toFan
    obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.1 hopen
    have hqU : q.val ∈ U := by
      have : q ∈ KnasterKuratowski.toFan ⁻¹' {z | f z = n}ᶜ := hne
      rwa [← hUeq] at this
    obtain ⟨w, hwU, ⟨r, hr, rfl⟩⟩ := mem_closure_iff.1 hq U hUo hqU
    have hr' : r ∈ KnasterKuratowski.toFan ⁻¹' {z | f z = n}ᶜ := by
      rw [← hUeq]
      exact hwU
    exact hr' hr
  have hdisj : ∀ n m, n ≠ m → Disjoint (K n ∩ K m) KnasterKuratowski.params := by
    intro n m hnm
    refine disjoint_left.2 fun q ⟨hn, hm⟩ hq ↦ hnm ?_
    exact (hmem_of_mem_K n ⟨q, hq⟩ hn).symm.trans (hmem_of_mem_K m ⟨q, hq⟩ hm)
  have hapex : ∀ n, n ≠ f KnasterKuratowski.apexPt → ∀ c : ℝ, (c, (1 / 2 : ℝ)) ∉ K n := by
    intro n hne c hc
    obtain ⟨ε, hε, hball⟩ :=
      Metric.isOpen_iff.1 (hf n).isOpen_compl KnasterKuratowski.apexPt hne.symm
    have hsub : K n ⊆ {q : ℝ × ℝ | q.2 ≤ 1 / 2 - ε} := by
      refine closure_minimal ?_ (isClosed_le continuous_snd continuous_const)
      rintro _ ⟨q, hq, rfl⟩
      by_contra hlt
      have hgt : 1 / 2 - ε < q.val.2 := not_le.1 hlt
      have hd : dist (KnasterKuratowski.toFan q) KnasterKuratowski.apexPt < ε := by
        rw [Subtype.dist_eq]
        calc dist (KnasterKuratowski.legPoint q.val) KnasterKuratowski.apex
            ≤ 1 / 2 - q.val.2 :=
              KnasterKuratowski.dist_legPoint_apex_le
                (cantorSet_subset_unitInterval q.property.1) q.property.2.1.2.le
          _ < ε := by linarith
      exact hball (Metric.mem_ball.2 hd) hq
    have hle : (1 / 2 : ℝ) ≤ 1 / 2 - ε := hsub hc
    linarith
  have hgood : ∀ W : Set cantorSet, IsOpen W → W.Nonempty →
      ∃ x ∈ W, ∃ hxE : (x : ℝ) ∉ KnasterKuratowski.endpoints,
        ∀ (y : ℝ) (hy : y ∈ Ico (0 : ℝ) (1 / 2)) (hirr : Irrational y),
          f (KnasterKuratowski.toFan ⟨((x : ℝ), y), x.property, hy, iff_of_false hxE hirr⟩) =
            f KnasterKuratowski.apexPt := by
    intro W hW hWne
    by_contra hno
    let ι := {t : ℕ × ℕ × ℚ // t.1 ≠ t.2.1 ∧ (t.2.2 : ℝ) ∈ Ico (0 : ℝ) (1 / 2)}
    let Z : ι → Set cantorSet := fun t ↦
      (fun x : cantorSet ↦ ((x : ℝ), (t.val.2.2 : ℝ))) ⁻¹' (K t.val.1 ∩ K t.val.2.1)
    have hZc : ∀ t, IsClosed (Z t) := fun t ↦
      ((hKc t.val.1).inter (hKc t.val.2.1)).preimage
        (continuous_subtypeVal.prodMk continuous_const)
    have hcov : ∀ x ∈ W, (x : ℝ) ∉ KnasterKuratowski.endpoints → ∃ t : ι, x ∈ Z t := by
      intro x hx hxE
      rcases kk_dichotomy hKc hKmem hdisj hapex x.property hxE with hA | ⟨n, m, q, hnm, hq, hn, hm⟩
      · exact absurd ⟨x, hx, hxE, hA⟩ hno
      · exact ⟨⟨(n, m, q), hnm, hq⟩, hn, hm⟩
    obtain ⟨t, ht⟩ := KnasterKuratowski.exists_inter_interior_nonempty hZc hW hWne hcov
    obtain ⟨x, ⟨-, hxZ⟩, hxE⟩ :=
      KnasterKuratowski.exists_mem_endpoints_of_isOpen (hW.inter isOpen_interior) ht
    have hxZt : x ∈ Z t := interior_subset hxZ
    have hmem : ((x : ℝ), (t.val.2.2 : ℝ)) ∈ K t.val.1 ∩ K t.val.2.1 := hxZt
    have hpar : ((x : ℝ), (t.val.2.2 : ℝ)) ∈ KnasterKuratowski.params :=
      ⟨x.property, t.property.2, iff_of_true hxE ⟨t.val.2.2, rfl⟩⟩
    exact disjoint_left.1 (hdisj t.val.1 t.val.2.1 t.property.1) hmem hpar
  have hdense : Dense (KnasterKuratowski.toFan ⁻¹' {z | f z = f KnasterKuratowski.apexPt}) := by
    refine Metric.dense_iff.2 fun q₀ ε hε ↦ ?_
    let W : Set cantorSet := ((↑) : cantorSet → ℝ) ⁻¹' Metric.ball q₀.val.1 ε
    have hWo : IsOpen W := Metric.isOpen_ball.preimage continuous_subtypeVal
    have hWne : W.Nonempty := ⟨⟨q₀.val.1, q₀.property.1⟩, Metric.mem_ball_self hε⟩
    obtain ⟨x, hxW, hxE, hA⟩ := hgood W hWo hWne
    obtain ⟨y', hirr, h1, h2, h3⟩ := KnasterKuratowski.exists_height_gt False
      (y := max (q₀.val.2 - ε / 2) 0)
      (max_lt (by linarith [q₀.property.2.1.2]) (by norm_num)) (half_pos hε)
    have hy' : y' ∈ Ico (0 : ℝ) (1 / 2) := ⟨(le_max_right _ _).trans h1.le, h2⟩
    have hy'irr : Irrational y' := fun h ↦ (hirr.1 h).elim
    let q' : KnasterKuratowski.params := ⟨((x : ℝ), y'), x.property, hy', iff_of_false hxE hy'irr⟩
    refine ⟨q', ?_, hA y' hy' hy'irr⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    refine max_lt ?_ (abs_lt.2 ⟨?_, ?_⟩)
    · have hx' : dist (x : ℝ) q₀.val.1 < ε := hxW
      rwa [Real.dist_eq] at hx'
    · linarith [le_max_left (q₀.val.2 - ε / 2) 0]
    · rcases le_total (q₀.val.2 - ε / 2) 0 with h | h
      · rw [max_eq_right h] at h3
        linarith [q₀.property.2.1.1]
      · rw [max_eq_left h] at h3
        linarith
  have hall : ∀ z : KnasterKuratowskiFan, f z = f KnasterKuratowski.apexPt := by
    intro z
    by_cases hz : z = KnasterKuratowski.apexPt
    · exact congrArg f hz
    · obtain ⟨q, rfl⟩ : z ∈ range KnasterKuratowski.toFan := by
        rw [KnasterKuratowski.range_toFan]
        exact hz
      have hcl : IsClosed (KnasterKuratowski.toFan ⁻¹' {z | f z = f KnasterKuratowski.apexPt}) :=
        (hf _).preimage KnasterKuratowski.continuous_toFan
      have hmem : q ∈ closure
          (KnasterKuratowski.toFan ⁻¹' {z | f z = f KnasterKuratowski.apexPt}) := hdense q
      rwa [hcl.closure_eq] at hmem
  exact fun x y ↦ (hall x).trans (hall y).symm

namespace AttachedDispersionFan

/-- The attached dispersion fan is not cozero complemented: the complement `U` of the two apex
points is a cozero set, and any disjoint cozero set `V` with `U ∪ V` dense must contain both
attached points, making the apex isolated in the connected Knaster–Kuratowski fan. -/
theorem not_cozeroComplemented : ¬ CozeroComplementedSpace AttachedDispersionFan := by
  intro ⟨h⟩
  let p := KnasterKuratowski.apexPt
  let p₀ := PointAttachment.base p p
  let p₁ := PointAttachment.point p
  let g : AttachedDispersionFan → ℝ := fun z ↦ dist (PointAttachment.retract p z) p
  have hg : Continuous g := (PointAttachment.continuous_retract p).dist continuous_const
  let U : Set AttachedDispersionFan := {z | g z ≠ 0}
  have hU : IsCozero U := ⟨g, hg, by ext z; simp [U]⟩
  obtain ⟨V, hV, hUV, hdense⟩ := h U hU
  have hVo : IsOpen V := hV.isOpen
  obtain ⟨f, hf, hVeq⟩ := hV
  have hp₁V : p₁ ∈ V := by
    obtain ⟨z, hz₁, hzUV⟩ :=
      dense_iff_inter_open.1 hdense {p₁} (PointAttachment.isOpen_point p) (singleton_nonempty _)
    rw [mem_singleton_iff] at hz₁
    subst hz₁
    refine hzUV.resolve_left fun hmem ↦ hmem ?_
    simp [g, p₁, PointAttachment.retract, PointAttachment.point]
  have hfp₁ : f p₁ ≠ 0 := fun h0 ↦ (show p₁ ∈ Vᶜ from hVeq ▸ h0) hp₁V
  have hfeq : f p₁ = f p₀ := ((PointAttachment.point_specializes_base p).map hf).eq
  have hp₀V : p₀ ∈ V := by_contra fun hn ↦
    hfp₁ (hfeq.trans (show p₀ ∈ f ⁻¹' {0} from hVeq.symm ▸ hn))
  have hpre : PointAttachment.base p ⁻¹' V = {p} := by
    ext x
    constructor
    · intro hx
      have hnotU : PointAttachment.base p x ∉ U := disjoint_left.1 hUV.symm hx
      exact dist_eq_zero.mp (not_not.mp hnotU)
    · rintro rfl
      exact hp₀V
  have hopen : IsOpen ({p} : Set KnasterKuratowskiFan) :=
    hpre ▸ hVo.preimage (PointAttachment.continuous_base p)
  have : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have huniv : ({p} : Set KnasterKuratowskiFan) = univ :=
    IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ (singleton_nonempty _)
  have hmem : KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      ({p} : Set KnasterKuratowskiFan) := by
    rw [huniv]
    trivial
  have hne : KnasterKuratowski.toFan KnasterKuratowski.baseParam ≠ p := by
    change KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      ({KnasterKuratowski.apexPt} : Set KnasterKuratowskiFan)ᶜ
    rw [← KnasterKuratowski.range_toFan]
    exact mem_range_self _
  exact hne hmem

/-- The attached dispersion fan is σ-connected: the base copy is σ-connected, and the attached
point lies in the same closed fibre as the apex since it specializes to it. -/
theorem sigmaConnected : RadialMore.SigmaConnected AttachedDispersionFan := by
  refine ⟨fun f hf x y ↦ ?_⟩
  let p := KnasterKuratowski.apexPt
  have hbase : ∀ a b : KnasterKuratowskiFan,
      f (PointAttachment.base p a) = f (PointAttachment.base p b) :=
    KnasterKuratowskiFan.sigmaConnected.out
      (fun a ↦ f (PointAttachment.base p a))
      (fun n ↦ (hf n).preimage (PointAttachment.continuous_base p))
  have hpt : f (PointAttachment.point p) = f (PointAttachment.base p p) :=
    ((PointAttachment.point_specializes_base p).mem_closed (hf _) rfl).symm
  have hall : ∀ z : AttachedDispersionFan, f z = f (PointAttachment.base p p) := fun z ↦ by
    rcases PointAttachment.eq_base_or_point p z with ⟨a, rfl⟩ | rfl
    · exact hbase a p
    · exact hpt
  exact (hall x).trans (hall y).symm

end AttachedDispersionFan

/-! ### 5. The two-branch line -/

/-- Two copies of `ℝ` glued along `(-∞, 0)`. -/
inductive TwoBranchLine : Type
  | neg (x : ℝ) (hx : x < 0)
  | pos (b : Bool) (x : ℝ) (hx : 0 ≤ x)

namespace TwoBranchLine

/-- The `b`-th real-line sheet embedded into `TwoBranchLine`. -/
def sheet (b : Bool) (t : ℝ) : TwoBranchLine :=
  if h : t < 0 then .neg t h else .pos b t (not_lt.mp h)

/-- Projection onto the real coordinate. -/
def coord : TwoBranchLine → ℝ
  | .neg x _ => x
  | .pos _ x _ => x

/-- Branch label on `[0, ∞)` (arbitrarily `false` on `(-∞, 0)`). -/
def branchOf : TwoBranchLine → Bool
  | .neg _ _ => false
  | .pos b _ _ => b

theorem coord_sheet (b : Bool) (t : ℝ) : coord (sheet b t) = t := by
  unfold sheet
  split_ifs <;> rfl

theorem sheet_branchOf_coord (p : TwoBranchLine) : sheet (branchOf p) (coord p) = p := by
  cases p with
  | neg x hx => simp [sheet, coord, hx]
  | pos b x hx => simp [sheet, branchOf, coord, not_lt.mpr hx]

theorem sheet_eq_of_lt {a b : Bool} {t : ℝ} (ht : t < 0) : sheet a t = sheet b t := by
  simp [sheet, ht]

theorem sheet_pos_of_nonneg (b : Bool) {t : ℝ} (ht : 0 ≤ t) :
    sheet b t = .pos b t ht := by
  simp [sheet, not_lt.mpr ht]

theorem sheet_eq_sheet_iff {a b : Bool} {s t : ℝ} :
    sheet a s = sheet b t ↔ s = t ∧ (0 ≤ s → a = b) := by
  constructor
  · intro h
    have hs : s = t := by simpa only [coord_sheet] using congrArg coord h
    subst hs
    refine ⟨rfl, fun h0 ↦ ?_⟩
    rw [sheet_pos_of_nonneg a h0, sheet_pos_of_nonneg b h0] at h
    cases h
    rfl
  · rintro ⟨rfl, h⟩
    by_cases h0 : s < 0
    · exact sheet_eq_of_lt h0
    · rw [h (not_lt.mp h0)]

private theorem eq_not_of_ne {a b : Bool} (h : a ≠ b) : a = !b := by
  cases a <;> cases b <;> first | exact absurd rfl h | rfl

instance instTopologicalSpace : TopologicalSpace TwoBranchLine where
  IsOpen U := ∀ b : Bool, IsOpen (sheet b ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv b := (hu b).inter (hv b)
  isOpen_sUnion S h b := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ h s hs b

instance instNonempty : Nonempty TwoBranchLine := ⟨sheet false 0⟩

instance instNontrivial : Nontrivial TwoBranchLine :=
  ⟨⟨sheet false 0, sheet true 0,
    fun he ↦ Bool.false_ne_true ((sheet_eq_sheet_iff.mp he).2 le_rfl)⟩⟩

theorem continuous_sheet (b : Bool) : Continuous (sheet b) :=
  continuous_def.mpr fun _ h ↦ h b

theorem continuous_coord : Continuous coord :=
  continuous_def.mpr fun U hU b ↦ by
    have heq : sheet b ⁻¹' (coord ⁻¹' U) = U := by
      ext t
      simp only [mem_preimage, coord_sheet]
    rw [heq]
    exact hU

theorem isOpenMap_sheet (b : Bool) : IsOpenMap (sheet b) := by
  intro U hU a
  by_cases hab : a = b
  · subst hab
    have heq : sheet a ⁻¹' (sheet a '' U) = U := by
      ext t
      constructor
      · rintro ⟨s, hs, hst⟩
        have : s = t := by simpa only [coord_sheet] using congrArg coord hst
        exact this ▸ hs
      · intro ht
        exact ⟨t, ht, rfl⟩
    rw [heq]
    exact hU
  · have heq : sheet a ⁻¹' (sheet b '' U) = U ∩ Iio (0 : ℝ) := by
      ext t
      constructor
      · rintro ⟨s, hs, hst⟩
        obtain ⟨hsteq, hba⟩ := sheet_eq_sheet_iff.mp hst
        subst hsteq
        refine ⟨hs, ?_⟩
        by_contra hlt
        exact hab (hba (not_lt.mp hlt)).symm
      · rintro ⟨htU, ht⟩
        exact ⟨t, htU, sheet_eq_of_lt ht⟩
    rw [heq]
    exact hU.inter isOpen_Iio

theorem isOpen_range_sheet (b : Bool) : IsOpen (range (sheet b)) := by
  rw [← image_univ]
  exact isOpenMap_sheet b univ isOpen_univ

theorem isOpenEmbedding_sheet (b : Bool) : IsOpenEmbedding (sheet b) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_sheet b)
    (Function.LeftInverse.injective (coord_sheet b))
    (isOpenMap_sheet b)

/-- Chart mapping the `b`-th sheet onto `ℝ`. -/
def sheetChart (b : Bool) : OpenPartialHomeomorph TwoBranchLine ℝ where
  toFun := coord
  invFun := sheet b
  source := range (sheet b)
  target := univ
  map_source' _ _ := mem_univ _
  map_target' _ _ := mem_range_self _
  left_inv' := by
    rintro _ ⟨t, rfl⟩
    exact congrArg (sheet b) (coord_sheet b t)
  right_inv' t _ := coord_sheet b t
  open_source := isOpen_range_sheet b
  open_target := isOpen_univ
  continuousOn_toFun := continuous_coord.continuousOn
  continuousOn_invFun := (continuous_sheet b).continuousOn

theorem charts_real : LocalModels.Charts TwoBranchLine ℝ :=
  ⟨fun x ↦ ⟨sheetChart (branchOf x), ⟨coord x, sheet_branchOf_coord x⟩⟩⟩

theorem charts_ici : LocalModels.Charts TwoBranchLine (Ici (0 : ℝ)) := by
  refine ⟨fun x ↦ ?_⟩
  let f : ℝ → Ici (0 : ℝ) := fun t ↦ ⟨Real.exp t, (Real.exp_pos t).le⟩
  have hf_open : IsOpenEmbedding f := by
    let g : Ioi (0 : ℝ) → Ici (0 : ℝ) := Set.inclusion Ioi_subset_Ici_self
    have hg : IsOpenEmbedding g := by
      refine ⟨Topology.IsEmbedding.inclusion Ioi_subset_Ici_self, ?_⟩
      have hrng : range g = Subtype.val ⁻¹' Ioi (0 : ℝ) := by
        ext ⟨y, hy⟩
        simp only [mem_range, mem_preimage, mem_Ioi, g, Set.inclusion, Subtype.mk.injEq,
          Subtype.exists, exists_prop, exists_eq_right]
      rw [hrng]
      exact isOpen_Ioi.preimage continuous_subtypeVal
    exact hg.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding
  obtain ⟨e, he⟩ := charts_real.out x
  exact ⟨e.trans (hf_open.toOpenPartialHomeomorph f), by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨he, mem_univ _⟩⟩

theorem t1Space : T1Space TwoBranchLine := by
  refine ⟨fun p ↦ isOpen_compl_iff.mp fun b ↦ ?_⟩
  have hpre : sheet b ⁻¹' ({p}ᶜ : Set TwoBranchLine) =
      if 0 ≤ coord p ∧ branchOf p ≠ b then univ else {coord p}ᶜ := by
    ext t
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    split_ifs with h
    · refine ⟨fun _ ↦ mem_univ _, fun _ he ↦ ?_⟩
      have h1 : sheet b t = sheet (branchOf p) (coord p) := he.trans (sheet_branchOf_coord p).symm
      obtain ⟨ht, hbb⟩ := sheet_eq_sheet_iff.mp h1
      exact h.2 (hbb (ht ▸ h.1)).symm
    · constructor
      · intro hne ht
        apply hne
        have ht' : t = coord p := ht
        rw [ht']
        by_cases hc : 0 ≤ coord p
        · have hb : branchOf p = b := by_contra fun hn ↦ h ⟨hc, hn⟩
          exact (congrArg (fun c ↦ sheet c (coord p)) hb.symm).trans (sheet_branchOf_coord p)
        · exact (sheet_eq_of_lt (not_le.mp hc)).trans (sheet_branchOf_coord p)
      · intro hne he
        exact hne (show t = coord p by simpa only [coord_sheet] using congrArg coord he)
  rw [hpre]
  split_ifs
  · exact isOpen_univ
  · exact isOpen_compl_singleton

theorem secondCountableTopology : SecondCountableTopology TwoBranchLine := by
  obtain ⟨B, hBc, -, hB⟩ := TopologicalSpace.exists_countable_basis ℝ
  let B₂ : Set (Set TwoBranchLine) := (sheet false '' ·) '' B ∪ (sheet true '' ·) '' B
  have hB₂c : B₂.Countable := (hBc.image _).union (hBc.image _)
  have hB₂ : IsTopologicalBasis B₂ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
      · exact isOpenMap_sheet false U (hB.isOpen hU)
      · exact isOpenMap_sheet true U (hB.isOpen hU)
    · intro x V hx hVo
      let b := branchOf x
      have hx' : coord x ∈ sheet b ⁻¹' V := by
        change sheet b (coord x) ∈ V
        rwa [sheet_branchOf_coord]
      obtain ⟨U, hU, hxU, hUV⟩ := hB.mem_nhds_iff.mp ((hVo b).mem_nhds hx')
      refine ⟨sheet b '' U, ?_, ⟨coord x, hxU, sheet_branchOf_coord x⟩, ?_⟩
      · cases b
        · exact Or.inl ⟨U, hU, rfl⟩
        · exact Or.inr ⟨U, hU, rfl⟩
      · rintro _ ⟨t, ht, rfl⟩
        exact hUV ht
  exact hB₂.secondCountableTopology hB₂c

theorem pathConnectedSpace : PathConnectedSpace TwoBranchLine := by
  refine ⟨⟨sheet false 0⟩, fun x y ↦ ?_⟩
  let neg1 : TwoBranchLine := sheet false (-1)
  have hto : ∀ z : TwoBranchLine, Joined z neg1 := fun z ↦ by
    have hj : Joined (coord z) (-1) := PathConnectedSpace.joined (coord z) (-1)
    refine ⟨(hj.somePath.map (continuous_sheet (branchOf z))).cast
      (sheet_branchOf_coord z).symm ?_⟩
    exact sheet_eq_of_lt (by norm_num)
  exact (hto x).trans (hto y).symm

theorem connectedSpace : ConnectedSpace TwoBranchLine :=
  pathConnectedSpace.connectedSpace

theorem cutPointSpace : CutPointSpace TwoBranchLine where
  toConnectedSpace := connectedSpace
  cut p := by
    cases p with
    | neg r hr =>
      let u : Set TwoBranchLine := coord ⁻¹' Iio r
      let v : Set TwoBranchLine := coord ⁻¹' Ioi r
      intro hpre
      have hne_of_eq : ∀ x : TwoBranchLine, coord x = r → x = .neg r hr := by
        intro x hx
        rw [← sheet_branchOf_coord x, hx]
        simp [sheet, hr]
      obtain ⟨x, _, hxu, hxv⟩ := hpre u v
        (isOpen_Iio.preimage continuous_coord)
        (isOpen_Ioi.preimage continuous_coord)
        (fun x hx ↦ by
          rcases lt_trichotomy (coord x) r with hlt | heq | hgt
          · exact Or.inl hlt
          · exact absurd (hne_of_eq x heq) hx
          · exact Or.inr hgt)
        ⟨sheet false (r - 1),
          fun he ↦ by
            have := congrArg coord he
            rw [coord_sheet] at this
            change r - 1 = r at this
            linarith,
          by change coord (sheet false (r - 1)) < r; rw [coord_sheet]; linarith⟩
        ⟨sheet false (r + 1),
          fun he ↦ by
            have := congrArg coord he
            rw [coord_sheet] at this
            change r + 1 = r at this
            linarith,
          by change r < coord (sheet false (r + 1)); rw [coord_sheet]; linarith⟩
      exact lt_asymm (show coord x < r from hxu) (show r < coord x from hxv)
    | pos b r hr =>
      let u : Set TwoBranchLine := range (sheet b) ∩ coord ⁻¹' Ioi r
      let v : Set TwoBranchLine := range (sheet (!b)) ∪ coord ⁻¹' Iio r
      intro hpre
      obtain ⟨x, _, hxu, hxv⟩ := hpre u v
        ((isOpen_range_sheet b).inter (isOpen_Ioi.preimage continuous_coord))
        ((isOpen_range_sheet (!b)).union (isOpen_Iio.preimage continuous_coord))
        (fun x hx ↦ by
          rcases lt_trichotomy (coord x) r with hlt | heq | hgt
          · exact Or.inr (Or.inr hlt)
          · by_cases hb : branchOf x = b
            · exfalso
              apply hx
              exact (sheet_branchOf_coord x).symm.trans
                (by rw [hb, heq, sheet_pos_of_nonneg b hr])
            · exact Or.inr (Or.inl ⟨coord x, by rw [← eq_not_of_ne hb, sheet_branchOf_coord]⟩)
          · by_cases hb : branchOf x = b
            · exact Or.inl ⟨⟨coord x, by rw [← hb, sheet_branchOf_coord]⟩, hgt⟩
            · exact Or.inr (Or.inl ⟨coord x, by rw [← eq_not_of_ne hb, sheet_branchOf_coord]⟩))
        ⟨sheet b (r + 1),
          fun he ↦ by
            have := congrArg coord he
            rw [coord_sheet] at this
            change r + 1 = r at this
            linarith,
          ⟨⟨r + 1, rfl⟩, by change r < coord (sheet b (r + 1)); rw [coord_sheet]; linarith⟩⟩
        ⟨sheet false (-1),
          fun he ↦ by
            have := congrArg coord he
            rw [coord_sheet] at this
            change -1 = r at this
            linarith,
          Or.inr (by change coord (sheet false (-1)) < r; rw [coord_sheet]; linarith)⟩
      rcases hxv with ⟨t, ht⟩ | hlt
      · obtain ⟨s, hs⟩ := hxu.1
        obtain ⟨_, hbe⟩ := sheet_eq_sheet_iff.mp (hs.trans ht.symm)
        have hspos : 0 ≤ s := by
          have : r < coord x := hxu.2
          rw [← hs, coord_sheet] at this
          linarith
        have hbb : b = !b := hbe hspos
        cases b <;> simp at hbb
      · exact lt_asymm (show coord x < r from hlt) (show r < coord x from hxu.2)

private def NonSep (x y : TwoBranchLine) : Prop :=
  x ≠ y ∧ ∀ U V : Set TwoBranchLine, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty

private theorem NonSep.map {x y : TwoBranchLine} (hxy : NonSep x y)
    (f : TwoBranchLine ≃ₜ TwoBranchLine) : NonSep (f x) (f y) := by
  refine ⟨fun he ↦ hxy.1 (f.injective he), fun U V hu hv hx hy ↦ ?_⟩
  obtain ⟨z, hzu, hzv⟩ := hxy.2 (f ⁻¹' U) (f ⁻¹' V) (hu.preimage f.continuous)
    (hv.preimage f.continuous) hx hy
  exact ⟨f z, hzu, hzv⟩

private theorem nonSep_origins : NonSep (sheet false 0) (sheet true 0) := by
  refine ⟨fun he ↦ Bool.false_ne_true ((sheet_eq_sheet_iff.mp he).2 le_rfl), ?_⟩
  intro U V hu hv hU hV
  have hU' : sheet false ⁻¹' U ∈ 𝓝 (0 : ℝ) := (hu false).mem_nhds hU
  have hV' : sheet true ⁻¹' V ∈ 𝓝 (0 : ℝ) := (hv true).mem_nhds hV
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (inter_mem hU' hV')
  have hmem : -(ε / 2) ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_neg, abs_of_pos (half_pos hε)]
    linarith
  obtain ⟨hzU, hzV⟩ := hball hmem
  refine ⟨sheet false (-(ε / 2)), hzU, ?_⟩
  rw [sheet_eq_of_lt (b := true) (by linarith)]
  exact hzV

private theorem NonSep.coord_eq_zero {x y : TwoBranchLine} (h : NonSep x y) :
    coord x = 0 ∧ coord y = 0 := by
  have hc : coord x = coord y := by
    by_contra hne
    obtain ⟨U, V, hu, hv, hx, hy, hdisj⟩ := t2_separation hne
    obtain ⟨z, hzu, hzv⟩ := h.2 (coord ⁻¹' U) (coord ⁻¹' V)
      (hu.preimage continuous_coord) (hv.preimage continuous_coord) hx hy
    exact disjoint_left.mp hdisj hzu hzv
  have hzero : coord x = 0 := by
    by_contra h0
    rcases lt_or_gt_of_ne h0 with hlt | hgt
    · apply h.1
      have hx : sheet false (coord x) = x :=
        (sheet_eq_of_lt hlt).trans (sheet_branchOf_coord x)
      have hy : sheet false (coord y) = y :=
        (sheet_eq_of_lt (hc ▸ hlt)).trans (sheet_branchOf_coord y)
      rw [← hx, ← hy, hc]
    · have hb : branchOf x ≠ branchOf y := by
        intro hb
        apply h.1
        exact (sheet_branchOf_coord x).symm.trans
          (by rw [hb, hc]; exact sheet_branchOf_coord y)
      have hU : IsOpen (range (sheet (branchOf x)) ∩ coord ⁻¹' Ioi (0 : ℝ)) :=
        (isOpen_range_sheet _).inter (isOpen_Ioi.preimage continuous_coord)
      have hV : IsOpen (range (sheet (branchOf y)) ∩ coord ⁻¹' Ioi (0 : ℝ)) :=
        (isOpen_range_sheet _).inter (isOpen_Ioi.preimage continuous_coord)
      obtain ⟨z, ⟨⟨s, hs⟩, hspos⟩, ⟨⟨t, ht⟩, _⟩⟩ := h.2 _ _ hU hV
        ⟨⟨coord x, sheet_branchOf_coord x⟩, hgt⟩
        ⟨⟨coord y, sheet_branchOf_coord y⟩, by change 0 < coord y; rwa [← hc]⟩
      obtain ⟨_, hbe⟩ := sheet_eq_sheet_iff.mp (hs.trans ht.symm)
      have hs0 : 0 < s := by
        change 0 < coord z at hspos
        rw [← hs, coord_sheet] at hspos
        exact hspos
      exact hb (hbe hs0.le)
  exact ⟨hzero, hc.symm.trans hzero⟩

theorem not_t2Space : ¬ T2Space TwoBranchLine := by
  intro _
  obtain ⟨U, V, hU, hV, h0, h1, hdisj⟩ := t2_separation nonSep_origins.1
  obtain ⟨z, hzU, hzV⟩ := nonSep_origins.2 U V hU hV h0 h1
  exact disjoint_left.mp hdisj hzU hzV

private def D1 : Set TwoBranchLine :=
  sheet false '' range ((↑) : ℚ → ℝ) ∪ sheet true '' range ((↑) : ℚ → ℝ)

private def D2 : Set TwoBranchLine :=
  {x ∈ D1 | coord x ≠ 0}

private theorem dense_D2 : Dense D2 := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  let b := branchOf x
  let t := coord x
  have hxt : t ∈ sheet b ⁻¹' U := by
    change sheet b t ∈ U
    rw [sheet_branchOf_coord]
    exact hx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hU b) t hxt
  obtain ⟨q, hq_mem, hq_ne⟩ : ∃ q : ℚ, (q : ℝ) ∈ Metric.ball t ε ∧ (q : ℝ) ≠ 0 := by
    by_cases ht : 0 ≤ t
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show t < t + ε by linarith)
      refine ⟨q, ?_, ne_of_gt (by linarith)⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (by linarith)]
      linarith
    · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show t - ε < t by linarith)
      refine ⟨q, ?_, ne_of_lt (by linarith)⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_of_neg (by linarith)]
      linarith
  have hmemD1 : ∀ c : Bool, sheet c (q : ℝ) ∈ D1 := fun c ↦ by
    cases c
    · exact Or.inl ⟨(q : ℝ), ⟨q, rfl⟩, rfl⟩
    · exact Or.inr ⟨(q : ℝ), ⟨q, rfl⟩, rfl⟩
  exact ⟨sheet b (q : ℝ), hball hq_mem, hmemD1 b, by rw [coord_sheet]; exact hq_ne⟩

theorem not_countableDenseHomogeneousSpace :
    ¬ CountableDenseHomogeneousSpace TwoBranchLine := by
  intro hcdh
  have hD1c : D1.Countable :=
    ((countable_range ((↑) : ℚ → ℝ)).image (sheet false)).union
      ((countable_range ((↑) : ℚ → ℝ)).image (sheet true))
  have hD2c : D2.Countable := hD1c.mono fun _ hx ↦ hx.1
  have hD1d : Dense D1 :=
    Dense.mono (show D2 ⊆ D1 from fun _ hx ↦ And.left hx) dense_D2
  obtain ⟨f, hf⟩ := hcdh.out D1 D2 hD1c hD1d hD2c dense_D2
  have h0f : sheet false 0 ∈ D1 := Or.inl ⟨0, ⟨0, Rat.cast_zero⟩, rfl⟩
  have hf_mem : f (sheet false 0) ∈ D2 := hf ▸ ⟨sheet false 0, h0f, rfl⟩
  exact hf_mem.2 (nonSep_origins.map f).coord_eq_zero.1

theorem not_injectivelyPathConnectedSpace :
    ¬ InjectivelyPathConnectedSpace TwoBranchLine := by
  intro h
  obtain ⟨γ, hγ⟩ := h.exists_injective_path (sheet false 0) (sheet true 0) nonSep_origins.1
  let f : unitInterval → ℝ := fun t ↦ coord (γ t)
  have hf : Continuous f := continuous_coord.comp γ.continuous
  have hf0 : f 0 = 0 := by change coord (γ 0) = 0; rw [γ.source]; exact coord_sheet false 0
  have hf1 : f 1 = 0 := by change coord (γ 1) = 0; rw [γ.target]; exact coord_sheet true 0
  have hneg : ∃ t : unitInterval, f t < 0 := by
    by_contra hno
    have hU : IsOpen (γ ⁻¹' range (sheet false)) :=
      (isOpenEmbedding_sheet false).isOpen_range.preimage γ.continuous
    have hV : IsOpen (γ ⁻¹' range (sheet true)) :=
      (isOpenEmbedding_sheet true).isOpen_range.preimage γ.continuous
    have hcov : (univ : Set unitInterval) ⊆
        γ ⁻¹' range (sheet false) ∪ γ ⁻¹' range (sheet true) := by
      intro t _
      cases htb : branchOf (γ t)
      · exact Or.inl ⟨coord (γ t),
          (congrArg (fun c ↦ sheet c (coord (γ t))) htb.symm).trans (sheet_branchOf_coord _)⟩
      · exact Or.inr ⟨coord (γ t),
          (congrArg (fun c ↦ sheet c (coord (γ t))) htb.symm).trans (sheet_branchOf_coord _)⟩
    have hu : ((univ : Set unitInterval) ∩ γ ⁻¹' range (sheet false)).Nonempty :=
      ⟨0, mem_univ _, ⟨0, by rw [γ.source]⟩⟩
    have hv : ((univ : Set unitInterval) ∩ γ ⁻¹' range (sheet true)).Nonempty :=
      ⟨1, mem_univ _, ⟨0, by rw [γ.target]⟩⟩
    obtain ⟨t, _, ⟨x, hx⟩, ⟨y, hy⟩⟩ :=
      isPreconnected_univ (α := unitInterval) _ _ hU hV hcov hu hv
    obtain ⟨_, hxy⟩ := sheet_eq_sheet_iff.mp (hx.trans hy.symm)
    by_cases hx0 : x < 0
    · exact hno ⟨t, by change coord (γ t) < 0; rw [← hx, coord_sheet]; exact hx0⟩
    · exact Bool.false_ne_true (hxy (not_lt.mp hx0))
  obtain ⟨t, ht⟩ := hneg
  obtain ⟨m, htm, hm0⟩ := exists_between ht
  obtain ⟨s₁, hs₁, hfs₁⟩ := intermediate_value_Icc' (show (0 : unitInterval) ≤ t from bot_le)
    hf.continuousOn (show m ∈ Icc (f t) (f 0) by rw [hf0]; exact ⟨htm.le, hm0.le⟩)
  obtain ⟨s₂, hs₂, hfs₂⟩ := intermediate_value_Icc (show t ≤ (1 : unitInterval) from le_top)
    hf.continuousOn (show m ∈ Icc (f t) (f 1) by rw [hf1]; exact ⟨htm.le, hm0.le⟩)
  have hγeq : γ s₁ = γ s₂ := by
    calc γ s₁ = sheet (branchOf (γ s₁)) (coord (γ s₁)) := (sheet_branchOf_coord _).symm
      _ = sheet (branchOf (γ s₁)) m := congrArg (sheet (branchOf (γ s₁))) hfs₁
      _ = sheet (branchOf (γ s₂)) m := sheet_eq_of_lt hm0
      _ = sheet (branchOf (γ s₂)) (coord (γ s₂)) := congrArg (sheet (branchOf (γ s₂))) hfs₂.symm
      _ = γ s₂ := sheet_branchOf_coord _
  have hs_eq : s₁ = s₂ := hγ hγeq
  have hs₁_eq_t : s₁ = t := le_antisymm hs₁.2 (hs₂.1.trans_eq hs_eq.symm)
  exact htm.ne (by rw [← hs₁_eq_t]; exact hfs₁)

theorem not_arcConnectedSpace : ¬ ArcConnectedSpace TwoBranchLine :=
  fun _ ↦ not_injectivelyPathConnectedSpace inferInstance

end TwoBranchLine

/-! ### 6. The `ℝ`-branching line -/

/-- The real line branched into `ℝ`-many copies over `[0, ∞)`, sharing `(-∞, 0)`. -/
inductive RealBranchingLine : Type
  | neg (t : ℝ) (ht : t < 0)
  | pos (i : ℝ) (t : ℝ) (ht : 0 ≤ t)

namespace RealBranchingLine

/-- The `i`-th real-line branch embedded into `RealBranchingLine`. -/
def chart (i t : ℝ) : RealBranchingLine :=
  if h : t < 0 then .neg t h
  else .pos i t (not_lt.mp h)

/-- Projection onto the real coordinate. -/
def proj : RealBranchingLine → ℝ
  | .neg t _ => t
  | .pos _ t _ => t

/-- Branch label on `[0, ∞)` (arbitrarily `0` on `(-∞, 0)`). -/
def branch : RealBranchingLine → ℝ
  | .neg _ _ => 0
  | .pos i _ _ => i

theorem proj_chart (i t : ℝ) : proj (chart i t) = t := by
  unfold chart
  split_ifs <;> rfl

theorem chart_injective (i : ℝ) : Function.Injective (chart i) :=
  Function.LeftInverse.injective (proj_chart i)

theorem chart_neg_eq (i j : ℝ) {t : ℝ} (ht : t < 0) : chart i t = chart j t := by
  simp [chart, ht]

theorem eq_of_chart_eq_of_not_lt {i j s t : ℝ} (h : chart i s = chart j t) (ht : ¬ t < 0) :
    i = j ∧ s = t := by
  have hst : s = t := by
    have := congrArg proj h
    rwa [proj_chart, proj_chart] at this
  subst hst
  have hij : i = j := by
    have := congrArg branch h
    simpa only [chart, branch, dite_eq_right ht] using this
  exact ⟨hij, rfl⟩

theorem exists_chart (x : RealBranchingLine) : ∃ i t : ℝ, chart i t = x := by
  cases x with
  | neg t ht => exact ⟨0, t, by simp [chart, ht]⟩
  | pos i t ht => exact ⟨i, t, by simp [chart, not_lt.mpr ht]⟩

instance instTopologicalSpace : TopologicalSpace RealBranchingLine where
  IsOpen U := ∀ i : ℝ, IsOpen (chart i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hs ht i := (hs i).inter (ht i)
  isOpen_sUnion S hS i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ hS U hU i

instance instNonempty : Nonempty RealBranchingLine := ⟨chart 0 0⟩

instance instNontrivial : Nontrivial RealBranchingLine :=
  ⟨⟨chart 0 0, chart 1 0, fun h ↦ zero_ne_one (eq_of_chart_eq_of_not_lt h (lt_irrefl 0)).1⟩⟩

theorem continuous_chart (i : ℝ) : Continuous (chart i) :=
  continuous_def.mpr fun _ hU ↦ hU i

theorem continuous_proj : Continuous proj :=
  continuous_def.mpr fun s hU i ↦ by
    have heq : chart i ⁻¹' (proj ⁻¹' s) = s := by
      ext t
      simp [proj_chart]
    rwa [heq]

theorem isOpenMap_chart (i : ℝ) : IsOpenMap (chart i) := by
  intro U hU j
  by_cases hji : j = i
  · rw [hji, (chart_injective i).preimage_image]
    exact hU
  · have heq : chart j ⁻¹' (chart i '' U) = U ∩ Iio 0 := by
      ext t
      constructor
      · rintro ⟨s, hsU, hst⟩
        have hproj : s = t := by
          have := congrArg proj hst
          rwa [proj_chart, proj_chart] at this
        subst hproj
        refine ⟨hsU, ?_⟩
        by_contra ht
        exact hji (eq_of_chart_eq_of_not_lt hst ht).1.symm
      · rintro ⟨htU, ht⟩
        exact ⟨t, htU, chart_neg_eq i j ht⟩
    rw [heq]
    exact hU.inter isOpen_Iio

theorem isOpenEmbedding_chart (i : ℝ) : IsOpenEmbedding (chart i) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_chart i) (chart_injective i) (isOpenMap_chart i)

theorem isOpen_range_chart (i : ℝ) : IsOpen (range (chart i)) := by
  rw [← image_univ]
  exact isOpenMap_chart i univ isOpen_univ

/-- A partial homeomorphism sending `(t - 1, ∞)` onto `(0, ∞) ⊆ [0, ∞)`. -/
def shiftToPos (t : ℝ) : OpenPartialHomeomorph ℝ (Ici (0 : ℝ)) where
  toFun s := ⟨max (s - (t - 1)) 0, Set.mem_Ici.mpr (le_max_right _ _)⟩
  invFun y := y.val + (t - 1)
  source := Ioi (t - 1)
  target := {y : Ici (0 : ℝ) | 0 < y.val}
  map_source' s hs := by
    change 0 < max (s - (t - 1)) 0
    exact lt_max_of_lt_left (sub_pos.mpr hs)
  map_target' y hy := by
    change t - 1 < y.val + (t - 1)
    exact lt_add_of_pos_left (t - 1) hy
  left_inv' s hs := by
    change max (s - (t - 1)) 0 + (t - 1) = s
    rw [max_eq_left (sub_nonneg.mpr hs.le), sub_add_cancel]
  right_inv' y hy := by
    apply Subtype.ext
    change max (y.val + (t - 1) - (t - 1)) 0 = y.val
    rw [add_sub_cancel_right, max_eq_left hy.le]
  open_source := isOpen_Ioi
  open_target := isOpen_lt continuous_const continuous_subtypeVal
  continuousOn_toFun :=
    (((continuous_id.sub continuous_const).max continuous_const).subtype_mk
      (fun _ ↦ Set.mem_Ici.mpr (le_max_right _ _))).continuousOn
  continuousOn_invFun := (continuous_subtypeVal.add continuous_const).continuousOn

theorem charts_ici : LocalModels.Charts RealBranchingLine (Ici (0 : ℝ)) where
  out x := by
    obtain ⟨i, t, rfl⟩ := exists_chart x
    have ht : LocalModels.At t (Ici (0 : ℝ)) :=
      ⟨shiftToPos t, by simp [shiftToPos]⟩
    exact ht.push (isOpenEmbedding_chart i)

theorem t1Space : T1Space RealBranchingLine := by
  refine ⟨fun p ↦ isOpen_compl_iff.mp fun j ↦ ?_⟩
  obtain ⟨i, t, rfl⟩ := exists_chart p
  have hpre : chart j ⁻¹' ({chart i t}ᶜ : Set RealBranchingLine) =
      if ¬ t < 0 ∧ j ≠ i then univ else {t}ᶜ := by
    ext s
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
    split_ifs with h
    · refine ⟨fun _ ↦ mem_univ _, fun _ he ↦ ?_⟩
      exact h.2 (eq_of_chart_eq_of_not_lt he h.1).1
    · constructor
      · intro hne hs
        apply hne
        rw [hs]
        by_cases ht : t < 0
        · exact chart_neg_eq j i ht
        · have hj : j = i := by_contra fun hn ↦ h ⟨ht, hn⟩
          rw [hj]
      · intro hne he
        exact hne (by have := congrArg proj he; rwa [proj_chart, proj_chart] at this)
  rw [hpre]
  split_ifs
  · exact isOpen_univ
  · exact isOpen_compl_singleton

theorem not_t2Space : ¬ T2Space RealBranchingLine := by
  intro _
  have hne : chart 0 0 ≠ chart 1 0 :=
    fun h ↦ zero_ne_one (eq_of_chart_eq_of_not_lt h (lt_irrefl 0)).1
  obtain ⟨U, V, hU, hV, h0, h1, hdisj⟩ := t2_separation hne
  have hU' : chart 0 ⁻¹' U ∈ 𝓝 (0 : ℝ) := (hU 0).mem_nhds h0
  have hV' : chart 1 ⁻¹' V ∈ 𝓝 (0 : ℝ) := (hV 1).mem_nhds h1
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (inter_mem hU' hV')
  have hmem : -(ε / 2) ∈ Metric.ball (0 : ℝ) ε := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_neg, abs_of_pos (half_pos hε)]
    linarith
  obtain ⟨hzU, hzV⟩ := hball hmem
  exact disjoint_left.mp hdisj hzU
    (by rw [chart_neg_eq 0 1 (by linarith)]; exact hzV)

theorem preconnectedSpace : PreconnectedSpace RealBranchingLine where
  isPreconnected_univ := by
    intro U V hU hV hcov hneU hneV
    have hconn : ∀ i : ℝ, IsPreconnected (range (chart i)) := fun i ↦ by
      rw [← image_univ]
      exact isPreconnected_univ.image (chart i) (continuous_chart i).continuousOn
    have hstep : ∀ (A B : Set RealBranchingLine), IsOpen A → IsOpen B → univ ⊆ A ∪ B →
        (univ ∩ B).Nonempty → chart 0 (-1) ∈ A → (univ ∩ (A ∩ B)).Nonempty := by
      intro A B hA hB hAB ⟨y, _, hyB⟩ hxA
      obtain ⟨i, t, rfl⟩ := exists_chart y
      have hxi : chart 0 (-1) ∈ range (chart i) :=
        ⟨-1, chart_neg_eq i 0 neg_one_lt_zero⟩
      obtain ⟨z, _, hzAB⟩ := hconn i A B hA hB (fun z _ ↦ hAB (mem_univ z))
        ⟨chart 0 (-1), hxi, hxA⟩ ⟨chart i t, ⟨t, rfl⟩, hyB⟩
      exact ⟨z, mem_univ z, hzAB⟩
    rcases hcov (mem_univ (chart 0 (-1))) with hxU | hxV
    · exact hstep U V hU hV hcov hneV hxU
    · obtain ⟨z, hz, hzV, hzU⟩ :=
        hstep V U hV hU (fun w hw ↦ (hcov hw).symm) hneU hxV
      exact ⟨z, hz, hzU, hzV⟩

theorem connectedSpace : ConnectedSpace RealBranchingLine :=
  { preconnectedSpace with toNonempty := instNonempty }

theorem cutPointSpace : CutPointSpace RealBranchingLine where
  toConnectedSpace := connectedSpace
  cut p hp := by
    obtain ⟨i, t, rfl⟩ := exists_chart p
    by_cases ht : t < 0
    · have himg : IsPreconnected (proj '' ({chart i t}ᶜ : Set RealBranchingLine)) :=
        hp.image proj continuous_proj.continuousOn
      have heq : proj '' ({chart i t}ᶜ : Set RealBranchingLine) = ({t}ᶜ : Set ℝ) := by
        ext s
        constructor
        · rintro ⟨x, hx, rfl⟩ hs
          apply hx
          have hps : proj x = t := hs
          cases x with
          | neg r hr =>
            have hrt : r = t := hps
            subst hrt
            simp [chart, ht]
          | pos j r hr =>
            have hrt : r = t := hps
            exact (not_lt.mpr hr (hrt ▸ ht)).elim
        · intro hs
          refine ⟨chart 0 s, ?_, proj_chart 0 s⟩
          intro hEq
          apply hs
          have := congrArg proj hEq
          rwa [proj_chart, proj_chart] at this
      rw [heq] at himg
      exact BookOrderTopology.not_isPreconnected_punctured
        (sub_one_lt t) (lt_add_one t) himg
    · let U : Set RealBranchingLine := chart i '' Ioi t
      let V : Set RealBranchingLine :=
        (chart i '' Iio t) ∪ ⋃ (j : ℝ) (_ : j ≠ i), range (chart j)
      have hU : IsOpen U := isOpenMap_chart i (Ioi t) isOpen_Ioi
      have hV : IsOpen V :=
        (isOpenMap_chart i (Iio t) isOpen_Iio).union
          (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ isOpen_range_chart j)
      have hcov : ({chart i t}ᶜ : Set RealBranchingLine) ⊆ U ∪ V := by
        intro x hx
        obtain ⟨j, s, rfl⟩ := exists_chart x
        by_cases hji : j = i
        · subst hji
          have hst : s ≠ t := fun h ↦ hx (congrArg (chart _) h)
          rcases lt_or_gt_of_ne hst with hlt | hgt
          · exact Or.inr (Or.inl ⟨s, hlt, rfl⟩)
          · exact Or.inl ⟨s, hgt, rfl⟩
        · exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨j, hji, s, rfl⟩))
      have hneU : (({chart i t}ᶜ : Set RealBranchingLine) ∩ U).Nonempty := by
        refine ⟨chart i (t + 1), ?_, ⟨t + 1, lt_add_one t, rfl⟩⟩
        intro hEq
        have := congrArg proj hEq
        rw [proj_chart, proj_chart] at this
        exact (lt_add_one t).ne' this
      have hneV : (({chart i t}ᶜ : Set RealBranchingLine) ∩ V).Nonempty := by
        refine ⟨chart i (t - 1), ?_, Or.inl ⟨t - 1, sub_one_lt t, rfl⟩⟩
        intro hEq
        have := congrArg proj hEq
        rw [proj_chart, proj_chart] at this
        exact (sub_one_lt t).ne this
      obtain ⟨x, _, hxU, hxV⟩ := hp U V hU hV hcov hneU hneV
      obtain ⟨s, hs, rfl⟩ := hxU
      have hs_not_lt : ¬ s < 0 := fun hlt ↦ ht (lt_trans hs hlt)
      rcases hxV with ⟨r, hr, hreq⟩ | hxV'
      · have hrs : r = s := by
          have := congrArg proj hreq
          rwa [proj_chart, proj_chart] at this
        exact lt_asymm hs (show s < t from hrs ▸ hr)
      · obtain ⟨j, hji, r, hreq⟩ := mem_iUnion₂.mp hxV'
        exact hji (eq_of_chart_eq_of_not_lt hreq hs_not_lt).1

theorem not_countableExtent :
    ¬(∀ s : Set RealBranchingLine, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  intro hall
  let f : ℝ → RealBranchingLine := fun i ↦ chart i 0
  have hf : Function.Injective f := fun i j h ↦
    (eq_of_chart_eq_of_not_lt h (lt_irrefl 0)).1
  have hunc : ¬ (range f).Countable := by
    intro hc
    have : Countable (range f) := hc.to_subtype
    have hR : Countable ℝ :=
      Function.Injective.countable (f := fun i : ℝ ↦ (⟨f i, i, rfl⟩ : range f))
        (fun i j h ↦ hf (congrArg Subtype.val h))
    exact not_countable_univ (α := ℝ) (countable_univ_iff.mpr hR)
  obtain ⟨x, hx⟩ := hall (range f) hunc
  rw [accPt_iff_nhds] at hx
  obtain ⟨i, t, rfl⟩ := exists_chart x
  by_cases ht : t = 0
  · subst ht
    obtain ⟨y, ⟨hyU, j, hj⟩, hne⟩ :=
      hx (range (chart i)) ((isOpen_range_chart i).mem_nhds ⟨0, rfl⟩)
    rw [← hj] at hyU hne
    obtain ⟨r, hr⟩ := hyU
    change chart i r = chart j 0 at hr
    have hr0 : r = 0 := by
      have := congrArg proj hr
      rwa [proj_chart, proj_chart] at this
    subst hr0
    exact hne hr.symm
  · have hU : IsOpen (proj ⁻¹' ({0}ᶜ : Set ℝ)) :=
      isClosed_singleton.isOpen_compl.preimage continuous_proj
    have hmem : chart i t ∈ proj ⁻¹' ({0}ᶜ : Set ℝ) := by
      change proj (chart i t) ≠ 0
      rwa [proj_chart]
    obtain ⟨y, ⟨hyU, j, hj⟩, _⟩ := hx _ (hU.mem_nhds hmem)
    rw [← hj] at hyU
    have hne0 : proj (chart j 0) ≠ 0 := hyU
    rw [proj_chart] at hne0
    exact hne0 rfl

end RealBranchingLine

/-! ### 7. Harvested verified facts on existing spaces -/

namespace Alpha.Slice

theorem regularSpace : RegularSpace Point := by
  let p0 : Point := (0 : ℕ)
  have hopen_ne : ∀ z : Point, z ≠ p0 → IsOpen ({z} : Set Point) :=
    fun z hz h0 ↦ (hz (Eq.symm (mem_singleton_iff.mp h0))).elim
  have hopen_compl : ∀ z : Point, IsOpen ({z}ᶜ : Set Point) :=
    fun z _ _ _ ↦ (finite_singleton z).subset fun _ hy ↦ not_not.mp hy.2
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  by_cases hp : p0 ∈ s
  · refine ⟨s, hs, isOpen_compl_iff.mp ?_, Subset.rfl⟩
    intro h0
    exact (h0 hp).elim
  · have hx : x ≠ p0 := fun h ↦ hp (h ▸ mem_of_mem_nhds hs)
    exact ⟨{x}, (hopen_ne x hx).mem_nhds (mem_singleton x),
      isOpen_compl_iff.mp (hopen_compl x), singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩

theorem t2Space : T2Space Point := by
  let p0 : Point := (0 : ℕ)
  have hopen_ne : ∀ z : Point, z ≠ p0 → IsOpen ({z} : Set Point) :=
    fun z hz h0 ↦ (hz (Eq.symm (mem_singleton_iff.mp h0))).elim
  have hopen_compl : ∀ z : Point, IsOpen ({z}ᶜ : Set Point) :=
    fun z _ _ _ ↦ (finite_singleton z).subset fun _ hy ↦ not_not.mp hy.2
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hx : x = p0
  · have hy : y ≠ p0 := fun hy ↦ hxy (hx.trans hy.symm)
    exact ⟨{y}ᶜ, {y}, hopen_compl y, hopen_ne y hy,
      fun h ↦ hy ((mem_singleton_iff.mp h).symm.trans hx), mem_singleton y, disjoint_compl_left⟩
  · exact ⟨{x}, {x}ᶜ, hopen_ne x hx, hopen_compl x,
      mem_singleton x, fun h ↦ hxy (mem_singleton_iff.mp h).symm, disjoint_compl_right⟩

theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork Point := by
  have : CountableNetwork Point := CountableNetwork.of_countable
  exact SigmaLocallyFiniteNetwork.of_countable

end Alpha.Slice

namespace Alpha.Tree

theorem separableCompression : SeparableCompression Point := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Finset ℕ)
  let f : Finset ℕ → ℝ := fun d => if d = ∅ then 0 else ((e d : ℝ) + 1)⁻¹
  let _ : TopologicalSpace (Finset ℕ) := tree
  refine SeparableCompression.of_injection (X := Finset ℕ) (f := f) ?_ ?_
  · rw [continuous_def]
    intro U hU
    change (∅ : Finset ℕ) ∈ f ⁻¹' U → ∀ A, Admissible A → (A \ f ⁻¹' U).Finite
    intro h0 A _
    have hf0 : f ∅ = 0 := ite_eq_left rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 (hf0 ▸ (show f ∅ ∈ U from h0))
    obtain ⟨N, hN⟩ := exists_nat_gt ε⁻¹
    have hfin : (f ⁻¹' U)ᶜ.Finite := by
      refine (((finite_Iio N).preimage he.injOn).insert (∅ : Finset ℕ)).subset ?_
      intro d hd
      change d ∉ f ⁻¹' U at hd
      by_cases hde : d = ∅
      · exact Or.inl hde
      · right
        change e d < N
        have hpos : (0 : ℝ) < (e d : ℝ) + 1 := by positivity
        have hfd : f d = ((e d : ℝ) + 1)⁻¹ := ite_eq_right hde
        have hnot : f d ∉ Metric.ball (0 : ℝ) ε := fun hm => hd (hball hm)
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, hfd, abs_of_pos (inv_pos.mpr hpos)] at hnot
        have hge : ε ≤ ((e d : ℝ) + 1)⁻¹ := not_lt.mp hnot
        have hεed : ε * ((e d : ℝ) + 1) ≤ 1 := by
          simpa only [inv_mul_cancel₀ hpos.ne'] using mul_le_mul_of_nonneg_right hge hpos.le
        have hεN : 1 < ε * (N : ℝ) := by
          simpa only [mul_inv_cancel₀ hε.ne'] using mul_lt_mul_of_pos_left hN hε
        by_contra hgeN
        have hleN : (N : ℝ) ≤ (e d : ℝ) := Nat.cast_le.mpr (not_lt.mp hgeN)
        have hmono : ε * (N : ℝ) ≤ ε * ((e d : ℝ) + 1) :=
          mul_le_mul_of_nonneg_left (by linarith) hε.le
        linarith
    exact hfin.subset fun _ hd => hd.2
  · intro d₁ d₂ h
    dsimp only [f] at h
    have hpos : ∀ d : Finset ℕ, (0 : ℝ) < ((e d : ℝ) + 1)⁻¹ := fun d =>
      inv_pos.mpr (by positivity)
    by_cases h₁ : d₁ = ∅ <;> by_cases h₂ : d₂ = ∅
    · rw [h₁, h₂]
    · rw [ite_eq_left h₁, ite_eq_right h₂] at h
      exact ((hpos d₂).ne h).elim
    · rw [ite_eq_right h₁, ite_eq_left h₂] at h
      exact ((hpos d₁).ne' h).elim
    · rw [ite_eq_right h₁, ite_eq_right h₂] at h
      exact he (Nat.cast_injective (add_right_cancel (inv_injective h)))

end Alpha.Tree

namespace TorontoRows

private theorem small_of_isClosed {S : Set Space} (h : IsClosed S) (hne : S ≠ univ) : Small S := by
  have hne' : Sᶜ.Nonempty := by
    by_contra h'
    exact hne (eq_univ_of_forall fun z ↦ by_contra fun hz ↦ h' ⟨z, hz⟩)
  have ht : Small Sᶜᶜ := h.isOpen_compl hne'
  rwa [compl_compl] at ht

private theorem row_infinite (n : ℕ) : {x : Space | row x = n}.Infinite := by
  have : Infinite (SingularToronto.Layer n) := by
    rw [← Cardinal.aleph0_le_mk_iff]
    dsimp only [SingularToronto.Layer]
    rw [Cardinal.mk_ord_toType]
    exact Cardinal.aleph0_le_aleph _
  have hinj : Function.Injective (fun a : SingularToronto.Layer n ↦ (⟨n, a⟩ : Space)) :=
    sigma_mk_injective
  refine (Set.infinite_range_of_injective hinj).mono ?_
  rintro _ ⟨a, rfl⟩
  rfl

theorem not_weakHausdorffSpace : ¬ WeakHausdorffSpace Space := by
  intro _
  let e := (row_infinite 0).natEmbedding
  let f : _root_.OnePoint ℕ → Space := fun p ↦ p.elim (e 0).val fun n ↦ (e n).val
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hUo
    by_cases hUe : U.Nonempty
    · have hsm : Small Uᶜ := hUo hUe
      refine _root_.OnePoint.isOpen_def.mpr ⟨fun _ ↦ ?_, isOpen_discrete _⟩
      have hfin : (((↑) : ℕ → _root_.OnePoint ℕ) ⁻¹' (f ⁻¹' U))ᶜ.Finite := by
        refine ((hsm 0).preimage (Subtype.val_injective.comp e.injective).injOn).subset ?_
        intro n hn
        exact ⟨hn, (e n).property⟩
      exact hfin.isCompact
    · rw [Set.not_nonempty_iff_eq_empty.mp hUe, preimage_empty]
      exact isOpen_empty
  have hcl : IsClosed (range f) := WeakHausdorffSpace.isClosed_range hf
  have hrow0 : ∀ x ∈ range f, row x = 0 := by
    rintro _ ⟨p, rfl⟩
    induction p using _root_.OnePoint.rec with
    | infty => exact (e 0).property
    | coe n => exact (e n).property
  have hne : range f ≠ univ := by
    obtain ⟨w, hw⟩ := (row_infinite 1).nonempty
    intro huniv
    have h0 := hrow0 w (huniv ▸ mem_univ w)
    have h1 : row w = 1 := hw
    omega
  have hsm : Small (range f) := small_of_isClosed hcl hne
  have hfin : (range (fun n : ℕ ↦ (e n).val)).Finite := by
    refine (hsm 0).subset ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨⟨(n : _root_.OnePoint ℕ), rfl⟩, (e n).property⟩
  exact Set.infinite_range_of_injective (Subtype.val_injective.comp e.injective) hfin

private theorem compact_finite_rows {K : Set Space} (hK : IsCompact K) :
    (row '' K).Finite := by
  by_contra hinf
  have hInf : (row '' K).Infinite := hinf
  let emb := hInf.natEmbedding
  choose g hgK hgr using fun n : ℕ ↦ (emb n).property
  let U : ℕ → Set Space := fun n ↦ (Set.range (fun k : ℕ ↦ g (n + k)))ᶜ
  have hUo : ∀ n : ℕ, IsOpen (U n) := by
    intro n _
    rw [compl_compl]
    intro r
    apply Set.Subsingleton.finite
    rintro _ ⟨⟨k₁, rfl⟩, hr₁⟩ _ ⟨⟨k₂, rfl⟩, hr₂⟩
    change row (g (n + k₁)) = r at hr₁
    change row (g (n + k₂)) = r at hr₂
    have heq : (emb (n + k₁)).val = (emb (n + k₂)).val :=
      (hgr (n + k₁)).symm.trans (hr₁.trans (hr₂.symm.trans (hgr (n + k₂))))
    have hk : n + k₁ = n + k₂ := emb.injective (Subtype.ext heq)
    rw [Nat.add_left_cancel hk]
  have hcov : K ⊆ ⋃ n : ℕ, U n := by
    intro x hx
    refine mem_iUnion.mpr ?_
    by_cases hex : ∃ m : ℕ, g m = x
    · obtain ⟨m, hm⟩ := hex
      refine ⟨m + 1, ?_⟩
      rintro ⟨k, hk⟩
      have heq : (emb (m + 1 + k)).val = (emb m).val :=
        (hgr (m + 1 + k)).symm.trans
          ((congrArg row (hk.trans hm.symm)).trans (hgr m))
      have : m + 1 + k = m := emb.injective (Subtype.ext heq)
      omega
    · refine ⟨0, ?_⟩
      rintro ⟨k, hk⟩
      exact hex ⟨0 + k, hk⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  obtain ⟨n, hn, hgn⟩ := mem_iUnion₂.mp (ht (hgK N))
  have hle : n ≤ t.sup id := Finset.le_sup (f := id) hn
  have hlt : n ≤ N := Nat.le_succ_of_le hle
  exact hgn ⟨N - n, congrArg g (Nat.add_sub_cancel' hlt)⟩

private theorem isCompact_row (r : ℕ) : IsCompact {x : Space | row x = r} := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  obtain ⟨x₀, hx₀⟩ := (row_infinite r).nonempty
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hx₀)
  have hfin : ({x : Space | row x = r} \ U i₀).Finite :=
    (hUo i₀ ⟨x₀, hi₀⟩ r).subset fun _ hx ↦ ⟨hx.2, hx.1⟩
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo (fun _ hx ↦ hcov hx.1)
  classical
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hxi⟩
  · obtain ⟨i, hi, hix⟩ := mem_iUnion₂.mp (ht ⟨hx, hxi⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hix⟩

open Classical in
private theorem continuous_swap (a b : Space) : Continuous (Equiv.swap a b : Space → Space) := by
  rw [continuous_def]
  intro U hUo
  by_cases hUe : U.Nonempty
  · intro _ n
    have hsm : Small Uᶜ := hUo hUe
    refine ((hsm n).union ((finite_singleton b).insert a)).subset ?_
    rintro x ⟨hx, hxr⟩
    by_cases hxa : x = a
    · exact Or.inr (Or.inl hxa)
    · by_cases hxb : x = b
      · exact Or.inr (Or.inr hxb)
      · have hfx : Equiv.swap a b x = x := Equiv.swap_apply_of_ne_of_ne hxa hxb
        refine Or.inl ⟨?_, hxr⟩
        change Equiv.swap a b x ∉ U at hx
        rwa [hfx] at hx
  · rw [Set.not_nonempty_iff_eq_empty.mp hUe, preimage_empty]
    exact isOpen_empty

open Classical in
private def swapHomeo (a b : Space) : Space ≃ₜ Space where
  toEquiv := Equiv.swap a b
  continuous_toFun := continuous_swap a b
  continuous_invFun := by
    change Continuous (Equiv.swap a b).symm
    rw [Equiv.symm_swap]
    exact continuous_swap a b

theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup Space := by
  intro hco
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  obtain ⟨p0, hp0⟩ := (row_infinite 0).nonempty
  have hp0' : row p0 = 0 := hp0
  let K0 : Set Space := {x : Space | row x = 1}
  have hK0 : IsCompact K0 := isCompact_row 1
  let U0 : Set Space := {p0}ᶜ
  have hU0o : IsOpen U0 := isOpen_compl_singleton
  let W : Set (Space ≃ₜ Space) :=
    (fun h : Space ≃ₜ Space ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f K0 U0})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hK0 hU0o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl Space ∈ W := by
    intro x hx heq
    have h1 : row x = 1 := hx
    rw [show x = p0 from heq] at h1
    omega
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl Space).toContinuousMap ∈ V := by
    rw [← hVW] at hreflW; exact hreflW
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set Space) (U : Set Space) ↦ {f : C(Space, Space) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set Space,
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(Space, Space) | MapsTo f K U} := fun s ↦ by
    obtain ⟨K, hKc, U, hUo, hse⟩ := hSsub s.property
    exact ⟨K, U, hKc, hUo, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  classical
  have hrows_fin : (⋃ s : S, row '' Kf s).Finite :=
    finite_iUnion fun s ↦ compact_finite_rows (hKf s)
  let B : Set Space := ⋃ s : S, if (Uf s).Nonempty then (Uf s)ᶜ else ∅
  have hBsmall : Small B := by
    intro r
    have hsub : B ∩ {x : Space | row x = r} ⊆
        ⋃ s : S, (if (Uf s).Nonempty then (Uf s)ᶜ else ∅) ∩ {x : Space | row x = r} := by
      rintro x ⟨hxB, hxr⟩
      obtain ⟨s, hxs⟩ := mem_iUnion.mp hxB
      exact mem_iUnion.mpr ⟨s, hxs, hxr⟩
    refine (finite_iUnion fun s : S ↦ ?_).subset hsub
    by_cases hne : (Uf s).Nonempty
    · simp only [hne, ↓reduceIte]
      exact hUf s hne r
    · simp only [hne, ↓reduceIte, empty_inter, finite_empty]
  obtain ⟨y, hy1, hyB⟩ := ((row_infinite 1).sdiff (hBsmall 1)).nonempty
  have hy1' : row y = 1 := hy1
  have hyB' : y ∉ B := fun h ↦ hyB ⟨h, hy1⟩
  let R : Set ℕ := (⋃ s : S, row '' Kf s) ∪ {0, 1}
  have hRfin : R.Finite := hrows_fin.union ((finite_singleton 1).insert 0)
  obtain ⟨N, -, hNR⟩ := ((Set.infinite_univ (α := ℕ)).sdiff hRfin).nonempty
  have hN_not_Kf : ∀ s : S, ∀ x ∈ Kf s, row x ≠ N :=
    fun s x hx hxr ↦ hNR (Or.inl (mem_iUnion.mpr ⟨s, x, hx, hxr⟩))
  have hN0 : N ≠ 0 := fun h ↦ hNR (Or.inr (Or.inl h))
  have hN1 : N ≠ 1 := fun h ↦ hNR (Or.inr (Or.inr h))
  obtain ⟨z, hzN, hzB⟩ := ((row_infinite N).sdiff (hBsmall N)).nonempty
  have hzN' : row z = N := hzN
  have hzB' : z ∉ B := fun h ↦ hzB ⟨h, hzN⟩
  have hp0y : p0 ≠ y := fun h ↦ by rw [h, hy1'] at hp0'; omega
  have hp0z : p0 ≠ z := fun h ↦ hN0 (by rw [← hzN', ← h, hp0'])
  have hyz : y ≠ z := fun h ↦ hN1 (by rw [← hzN', ← h, hy1'])
  let h : Space ≃ₜ Space := (swapHomeo p0 z).trans (swapHomeo y z)
  have hh_p0 : h p0 = y := by
    change Equiv.swap y z (Equiv.swap p0 z p0) = y
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
  have hh_y : h y = z := by
    change Equiv.swap y z (Equiv.swap p0 z y) = z
    rw [Equiv.swap_apply_of_ne_of_ne hp0y.symm hyz, Equiv.swap_apply_left]
  have hh_fix : ∀ x : Space, x ≠ p0 → x ≠ y → x ≠ z → h x = x := fun x hxp hxy hxz ↦ by
    change Equiv.swap y z (Equiv.swap p0 z x) = x
    rw [Equiv.swap_apply_of_ne_of_ne hxp hxz, Equiv.swap_apply_of_ne_of_ne hxy hxz]
  have hhS : h.toContinuousMap ∈ ⋂₀ S := by
    refine mem_sInter.mpr fun t ht ↦ ?_
    let s : S := ⟨t, ht⟩
    change h.toContinuousMap ∈ s.val
    rw [hs_eq s]
    intro x hx
    have hxU : x ∈ Uf s := by
      have hrm : (Homeomorph.refl Space).toContinuousMap ∈ s.val := mem_sInter.mp hreflS t ht
      rw [hs_eq s] at hrm
      exact hrm hx
    have hne : (Uf s).Nonempty := ⟨x, hxU⟩
    have hyU : y ∈ Uf s := by
      by_contra hy_not
      apply hyB'
      refine mem_iUnion.mpr ⟨s, ?_⟩
      simp only [hne, ↓reduceIte]
      exact hy_not
    have hzU : z ∈ Uf s := by
      by_contra hz_not
      apply hzB'
      refine mem_iUnion.mpr ⟨s, ?_⟩
      simp only [hne, ↓reduceIte]
      exact hz_not
    change h x ∈ Uf s
    by_cases hxp : x = p0
    · rwa [hxp, hh_p0]
    · by_cases hxy : x = y
      · rwa [hxy, hh_y]
      · by_cases hxz : x = z
        · exact (hN_not_Kf s x hx (by rw [hxz, hzN'])).elim
        · rwa [hh_fix x hxp hxy hxz]
  have hhV : h.toContinuousMap ∈ V := hSV hhS
  have hhW : h ∈ W := by
    rw [← hVW]
    exact hhV
  have hhbad : h.symm y ∈ U0 := hhW hy1
  have hhsym : h.symm y = p0 := by
    rw [← hh_p0, Homeomorph.symm_apply_apply]
  exact hhbad hhsym

end TorontoRows

end TopologyByExample
