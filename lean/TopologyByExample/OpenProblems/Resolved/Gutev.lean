/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Normed.Lp.lpSpace
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OrderedShrinking
import TopologyByExample.Theorems.Paracompactness

/-!
# Selections on collectionwise normal spaces built from the countable ordinals

A continuous selection of a decreasing closed-valued map on `ω₁` has compact range, so some point
lies in all the values. We use decreasing maps whose values are closed convex hulls in spaces
`ℓ¹(I)` and have empty, or small, intersection.

* On `ω₁` there is such a map which has constant `ε`-selections for every `ε > 0`, and no
  selection.
* On a sequence of copies of `ω₁` converging to a point `∞` there are maps whose values away from
  `∞` contain `0` and approach the segment from `0` to a vector `e`, while no selection takes the
  value `e` at `∞`.

This answers in the negative Questions 1–5 and 10 of V. Gutev's survey in Q&A Gen. Topology 38
(2020), as recorded in the catalogue.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology
open scoped lp

namespace TopologyByExample.OpenProblems.Resolved.GutevOmegaOne

open QagtPartQ2

local notation "W" => OmegaOne

/-! ### Decreasing maps on the countable ordinals -/

private theorem common_point {E : Type} [MetricSpace E] {Φ : W → Set E} (hm : Antitone Φ)
    (hc : ∀ x, IsClosed (Φ x)) {f : W → E} (hf : Continuous f) (hs : ∀ x, f x ∈ Φ x) :
    ∃ g ∈ range f, ∀ x, g ∈ Φ x := by
  have hk : IsCompact (range f) := by
    have : CountablyCompactSpace (range f) := isCountablyCompact_iff_countablyCompactSpace.mp
      (by rw [← image_univ]; exact CountablyCompactSpace.isCountablyCompact_univ.image hf)
    exact isCompact_iff_compactSpace.mpr
      compactSpace_of_paracompactSpace_of_countablyCompactSpace
  obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun x ↦ range f ∩ Φ x)
    (fun i j ↦ ⟨max i j, inter_subset_inter_right _ (hm (le_max_left _ _)),
      inter_subset_inter_right _ (hm (le_max_right _ _))⟩)
    (fun i ↦ ⟨f i, mem_range_self i, hs i⟩)
    (fun i ↦ hk.inter_right (hc i)) (fun i ↦ hk.isClosed.inter (hc i))
  exact ⟨g, (mem_iInter.mp hg (Classical.arbitrary W)).1, fun x ↦ (mem_iInter.mp hg x).2⟩

private theorem isOpen_hits {E : Type} {Φ : W → Set E} (hm : Antitone Φ) (V : Set E) :
    IsOpen {x | (Φ x ∩ V).Nonempty} :=
  isOpen_iff_forall_mem_open.mpr fun x ⟨g, hg, hV⟩ ↦
    ⟨Iic x, fun _ hy ↦ ⟨g, hm hy hg, hV⟩, OmegaOne.isOpen_Iic x, mem_Iic.mpr le_rfl⟩

private theorem omegaOne_cwn : IsCollectionwiseNormal W := by
  have : GeneralizedOrderedSpace W := generalizedOrdered_of_orderable
    OmegaOne.exists_linearOrder_orderTopology
  have : MonotonicallyNormalSpace W := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace W := collectionwise_of_monotoneNormal
  intro ι F hcl hd
  obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hcl hd
  exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, hp⟩

/-! ### Closed convex hulls -/

section Hull

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

private theorem hull_eq (L : F →L[ℝ] ℝ) {S : Set F} {c : ℝ} (h : ∀ s ∈ S, L s = c) {g : F}
    (hg : g ∈ closedConvexHull ℝ S) : L g = c :=
  closedConvexHull_min (t := {g | L g = c}) h (convex_hyperplane L.toLinearMap.isLinear c)
    (isClosed_eq L.continuous continuous_const) hg

private theorem hull_nonneg (L : F →L[ℝ] ℝ) {S : Set F} (h : ∀ s ∈ S, 0 ≤ L s) {g : F}
    (hg : g ∈ closedConvexHull ℝ S) : 0 ≤ L g :=
  closedConvexHull_min (t := {g | 0 ≤ L g}) h (convex_halfSpace_ge L.toLinearMap.isLinear 0)
    (isClosed_le continuous_const L.continuous) hg

private theorem hull_value {S : Set F} (h : S.Nonempty) :
    (closedConvexHull ℝ S).Nonempty ∧ IsClosed (closedConvexHull ℝ S) ∧
      IsRealConvex (closedConvexHull ℝ S) :=
  ⟨h.mono subset_closedConvexHull, isClosed_closedConvexHull, fun _ hx _ hy _ h0 h1 ↦
    convex_closedConvexHull hx hy h0 (sub_nonneg.mpr h1) (by ring)⟩

end Hull

/-- The unit vectors of `ℓ¹(I)`. -/
private noncomputable def δ {I : Type} (i : I) : ℓ¹(I, ℝ) :=
  open scoped Classical in lp.single 1 i 1

private noncomputable def coord {I : Type} (i : I) : ℓ¹(I, ℝ) →L[ℝ] ℝ :=
  lp.evalCLM ℝ (fun _ : I ↦ ℝ) 1 i

private noncomputable def total (I : Type) : ℓ¹(I, ℝ) →L[ℝ] ℝ := lp.tsumCLM (α := I) ℝ ℝ

private theorem coord_apply {I : Type} (i : I) (f : ℓ¹(I, ℝ)) : coord i f = f i := rfl

private theorem total_apply {I : Type} (f : ℓ¹(I, ℝ)) : total I f = ∑' i, f i := rfl

private theorem coord_self {I : Type} (i : I) : coord i (δ i) = 1 := by
  classical
  simp [coord_apply, δ]

private theorem coord_ne {I : Type} {i j : I} (h : j ≠ i) : coord j (δ i) = 0 := by
  classical
  simp [coord_apply, δ, h]

private theorem total_δ {I : Type} (i : I) : total I (δ i) = 1 := by
  exact (tsum_eq_single i fun j hj ↦ coord_ne hj).trans (coord_self i)

private theorem norm_δ {I : Type} (i : I) : ‖δ i‖ = 1 := by
  classical
  simp [δ, lp.norm_single]

/-! ### Approximate selections without selections -/

section Approximate

local notation "E₁" => ℓ¹(ℕ, ℝ) × ℓ¹(W, ℝ)

private noncomputable def gen (j : ℕ) (y : W) : E₁ := (δ j, (2⁻¹ : ℝ) ^ j • δ y)

private noncomputable def Φ₁ (x : W) : Set E₁ :=
  closedConvexHull ℝ {g | ∃ j, ∃ y ≥ x, g = gen j y}

private theorem Φ₁_anti : Antitone Φ₁ := fun _ _ h ↦ closedConvexHull_min
  (fun _ ⟨j, y, hy, he⟩ ↦ subset_closedConvexHull ⟨j, y, h.trans hy, he⟩)
  convex_closedConvexHull isClosed_closedConvexHull

private theorem Φ₁_inter (g : E₁) (hg : ∀ x, g ∈ Φ₁ x) : False := by
  let p := ContinuousLinearMap.fst ℝ ℓ¹(ℕ, ℝ) ℓ¹(W, ℝ)
  let q := ContinuousLinearMap.snd ℝ ℓ¹(ℕ, ℝ) ℓ¹(W, ℝ)
  have h1 : total ℕ g.1 = 1 := hull_eq ((total ℕ).comp p)
    (by rintro _ ⟨j, y, -, rfl⟩; exact total_δ j) (hg (Classical.arbitrary W))
  have h2 (z : W) : g.2 z = 0 := by
    obtain ⟨x, hx⟩ := exists_gt z
    refine hull_eq ((coord z).comp q) ?_ (hg x)
    rintro _ ⟨j, y, hy, rfl⟩
    change coord z ((2⁻¹ : ℝ) ^ j • δ y) = 0
    rw [map_smul, coord_ne (hx.trans_le hy).ne, smul_zero]
  have h3 : total W g.2 = 0 := by simp [total_apply, h2]
  have h4 (i : ℕ) : g.1 i ≤ 0 := by
    have h : 0 ≤ total W g.2 - (2⁻¹ : ℝ) ^ i * g.1 i := by
      refine hull_nonneg ((total W).comp q - (2⁻¹ : ℝ) ^ i • (coord i).comp p) ?_
        (hg (Classical.arbitrary W))
      rintro _ ⟨j, y, -, rfl⟩
      change 0 ≤ total W ((2⁻¹ : ℝ) ^ j • δ y) - (2⁻¹ : ℝ) ^ i * coord i (δ j)
      rw [map_smul, total_δ, smul_eq_mul, mul_one]
      by_cases hij : i = j
      · subst hij
        rw [coord_self, mul_one, sub_self]
      · rw [coord_ne hij, mul_zero, sub_zero]
        positivity
    rw [h3, zero_sub, Left.nonneg_neg_iff] at h
    exact nonpos_of_mul_nonpos_right h (by positivity)
  exact absurd (h1.symm.trans_le (tsum_nonpos h4)) (by norm_num)

/-- TBE-OP-1836: continuous `ε`-selections for every `ε > 0` do not give a selection. -/
public theorem op1836 : ¬ GutevCwnBanachLscApproxSelectionsImplySelection := by
  intro h
  have happ (ε : ℝ) (hε : 0 < ε) :
      ∃ g : W → E₁, Continuous g ∧ ∀ x, ∃ y ∈ Φ₁ x, dist (g x) y < ε := by
    obtain ⟨j, hj⟩ := exists_pow_lt_of_lt_one hε (show (2⁻¹ : ℝ) < 1 by norm_num)
    refine ⟨fun _ ↦ (δ j, 0), continuous_const, fun x ↦
      ⟨gen j x, subset_closedConvexHull ⟨j, x, le_rfl, rfl⟩, ?_⟩⟩
    rw [dist_eq_norm, gen, Prod.mk_sub_mk, sub_self, zero_sub, Prod.norm_mk, norm_zero, norm_neg,
      norm_smul, norm_δ, mul_one, norm_pow, max_eq_right (by positivity)]
    simpa using hj
  obtain ⟨f, hf, hs⟩ := h W E₁ inferInstance omegaOne_cwn inferInstance Φ₁
    (fun V _ ↦ isOpen_hits Φ₁_anti V) (fun x ↦ hull_value ⟨gen 0 x, 0, x, le_rfl, rfl⟩) happ
  obtain ⟨g, -, hg⟩ := common_point Φ₁_anti (fun _ ↦ isClosed_closedConvexHull) hf hs
  exact Φ₁_inter g hg

end Approximate

/-! ### A sequence of copies of the countable ordinals -/

/-- Copies of `ω₁` converging to a point. -/
private inductive X
  | limPt
  | pt (n : ℕ) (x : W)

open X

private instance : TopologicalSpace X where
  IsOpen U := (∀ n, IsOpen (pt n ⁻¹' U)) ∧ (limPt ∈ U → ∃ m, ∀ n ≥ m, ∀ x, pt n x ∈ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hU.2 h.1
    obtain ⟨k, hk⟩ := hV.2 h.2
    exact ⟨max m k, fun n hn x ↦ ⟨hm n (le_of_max_le_left hn) x, hk n (le_of_max_le_right hn) x⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 n
    · obtain ⟨m, hm⟩ := (hS U hU).2 h
      exact ⟨m, fun n hn x ↦ ⟨U, hU, hm n hn x⟩⟩

private theorem isOpen_iff {U : Set X} : IsOpen U ↔
    (∀ n, IsOpen (pt n ⁻¹' U)) ∧ (limPt ∈ U → ∃ m, ∀ n ≥ m, ∀ x, pt n x ∈ U) := Iff.rfl

private theorem continuous_pt (n : ℕ) : Continuous (pt n) := continuous_def.mpr fun _ hU ↦ hU.1 n

private theorem isOpen_image (n : ℕ) {U : Set W} (hU : IsOpen U) : IsOpen (pt n '' U) := by
  refine isOpen_iff.mpr ⟨fun k ↦ ?_, by rintro ⟨_, _, h⟩; cases h⟩
  by_cases h : k = n
  · subst h
    rwa [preimage_image_eq _ fun _ _ h ↦ by cases h; rfl]
  · have he : pt k ⁻¹' (pt n '' U) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false]
      rintro ⟨_, _, he⟩
      cases he
      exact h rfl
    rw [he]
    exact isOpen_empty

private theorem isOpen_compl_copy (n : ℕ) : IsOpen (range (pt n))ᶜ := by
  refine isOpen_iff.mpr ⟨fun k ↦ ?_, fun _ ↦ ⟨n + 1, fun k hk x ⟨_, h⟩ ↦ ?_⟩⟩
  · by_cases h : k = n
    · subst h
      convert isOpen_empty
      ext x
      simp
    · convert isOpen_univ
      ext x
      simp only [mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨_, he⟩
      cases he
      exact h rfl
  · cases h
    omega

private instance : T2Space X := by
  have hl (n : ℕ) (x : W) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ limPt ∈ U ∧ pt n x ∈ V ∧
      Disjoint U V :=
    ⟨_, _, isOpen_compl_copy n, image_univ ▸ isOpen_image n isOpen_univ,
      (by rintro ⟨_, h⟩; cases h), mem_range_self x, disjoint_compl_left⟩
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | limPt =>
    cases b with
    | limPt => exact (hab rfl).elim
    | pt n x => exact hl n x
  | pt n x =>
    cases b with
    | limPt =>
      obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := hl n x
      exact ⟨V, U, hV, hU, h2, h1, hd.symm⟩
    | pt k y =>
      by_cases h : k = n
      · subst h
        obtain ⟨U, V, hU, hV, h1, h2, hd⟩ := t2_separation
          (show x ≠ y from fun h ↦ hab (h ▸ rfl))
        exact ⟨_, _, isOpen_image k hU, isOpen_image k hV, mem_image_of_mem _ h1,
          mem_image_of_mem _ h2, (disjoint_image_iff fun _ _ h ↦ by cases h; rfl).mpr hd⟩
      · refine ⟨_, _, isOpen_image n isOpen_univ, isOpen_image k isOpen_univ,
          mem_image_of_mem _ trivial, mem_image_of_mem _ trivial, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨_, -, rfl⟩ ⟨_, -, he⟩
        cases he
        exact h rfl

private theorem cwn : IsCollectionwiseNormal X := by
  intro ι F hc hd
  obtain ⟨O, hO, hlO, hOF⟩ := hd limPt
  obtain ⟨m, hm⟩ := (isOpen_iff.mp hO).2 hlO
  have hslice (n : ℕ) : ∃ U : ι → Set W, (∀ i, IsOpen (U i) ∧ pt n ⁻¹' F i ⊆ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j) := by
    refine omegaOne_cwn ι _ (fun i ↦ (hc i).preimage (continuous_pt n)) fun x ↦ ?_
    obtain ⟨U, hU, hx, he⟩ := hd (pt n x)
    exact ⟨_, hU.preimage (continuous_pt n), hx, fun i j ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩ ↦
      he i j ⟨_, ha, ha'⟩ ⟨_, hb, hb'⟩⟩
  choose U hU hdis using hslice
  let Q (i : ι) : Prop := (O ∩ F i).Nonempty
  let V (i : ι) : Set X := {p | match p with
    | limPt => Q i
    | pt n x => if n < m then x ∈ U n i else Q i}
  have hpt (i : ι) (n : ℕ) (x : W) : pt n x ∈ V i ↔ if n < m then x ∈ U n i else Q i := Iff.rfl
  refine ⟨V, fun i ↦ ⟨isOpen_iff.mpr ⟨fun n ↦ ?_, fun h ↦ ⟨m, fun n hn x ↦ ?_⟩⟩, ?_⟩, ?_⟩
  · by_cases hn : n < m
    · convert (hU n i).1 using 1
      ext x
      simp [hpt, hn]
    · convert (isOpen_const : IsOpen {_x : W | Q i}) using 1
      ext x
      simp [hpt, hn]
  · rw [hpt, ite_eq_right (not_lt.mpr hn)]
    exact h
  · rintro (_ | ⟨n, x⟩) hx
    · exact ⟨_, hlO, hx⟩
    · rw [hpt]
      split_ifs with hn
      · exact (hU n i).2 hx
      · exact ⟨_, hm n (not_lt.mp hn) x, hx⟩
  · intro i j hij
    refine Set.disjoint_left.mpr ?_
    rintro (_ | ⟨n, x⟩) hi hj
    · exact hij (hOF i j hi hj)
    · rw [hpt] at hi hj
      split_ifs at hi hj with hn
      · exact Set.disjoint_left.mp (hdis n hij) hi hj
      · exact hij (hOF i j hi hj)

private theorem pfNormal : IsPfNormal X := by
  refine ⟨inferInstance, fun 𝒰 ho hc hf ↦ ?_⟩
  obtain ⟨O, hO, hlO⟩ := mem_sUnion.mp (hc.ge (mem_univ limPt))
  obtain ⟨m, hm⟩ := (isOpen_iff.mp (ho O hO)).2 hlO
  have hslice (n : ℕ) : ∃ s : Finset 𝒰, ⋃ U ∈ s, pt n ⁻¹' U.val = univ := by
    refine finite_subcover_of_pointFinite (fun U : 𝒰 ↦ pt n ⁻¹' U.val)
      (fun U ↦ (ho U U.property).preimage (continuous_pt n)) (eq_univ_of_forall fun x ↦ ?_)
      fun x ↦ ?_
    · obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hc.ge (mem_univ (pt n x)))
      exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩
    · refine Finite.of_finite_image (f := Subtype.val) ((hf (pt n x)).subset ?_)
        Subtype.val_injective.injOn
      rintro _ ⟨U, hU, rfl⟩
      exact ⟨U.property, hU⟩
  choose s hs using hslice
  let V : Option (Σ n : Fin m, s n) → Set X
    | none => O
    | some p => p.2.val.val
  refine ⟨_, V, locallyFinite_of_finite V, ?_, eq_univ_of_forall ?_⟩
  · rintro (_ | p)
    · exact ⟨ho O hO, O, hO, Subset.rfl⟩
    · exact ⟨ho _ p.2.val.property, _, p.2.val.property, Subset.rfl⟩
  · rintro (_ | ⟨n, x⟩)
    · exact mem_iUnion.mpr ⟨none, hlO⟩
    · by_cases hn : n < m
      · obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp ((hs n).ge (mem_univ x))
        exact mem_iUnion.mpr ⟨some ⟨⟨n, hn⟩, U, hU⟩, hx⟩
      · exact mem_iUnion.mpr ⟨none, hm n (not_lt.mp hn) x⟩

/-! ### Maps on the sequence of copies -/

local notation "E₂" => ℓ¹(Option W, ℝ)

/-- The vector approached by the values. -/
private noncomputable def e : E₂ := δ none

private noncomputable def r (n : ℕ) : ℝ := ((n : ℝ) + 1)⁻¹

private theorem r_pos (n : ℕ) : 0 < r n := by unfold r; positivity

private noncomputable def K (n : ℕ) (x : W) : Set E₂ :=
  closedConvexHull ℝ (insert 0 {g | ∃ y ≥ x, g = e + r n • δ (some y)})

private theorem K_anti (n : ℕ) : Antitone (K n) := fun _ _ h ↦ closedConvexHull_min
  (insert_subset (subset_closedConvexHull (mem_insert _ _)) fun _ ⟨y, hy, he⟩ ↦
    subset_closedConvexHull (Or.inr ⟨y, h.trans hy, he⟩))
  convex_closedConvexHull isClosed_closedConvexHull

private theorem zero_mem_K (n : ℕ) (x : W) : (0 : E₂) ∈ K n x :=
  subset_closedConvexHull (mem_insert _ _)

/-- Only vectors with vanishing `e`-coordinate lie in all the values on one copy. -/
private theorem K_inter {n : ℕ} {g : E₂} (hg : ∀ x, g ∈ K n x) : coord none g = 0 := by
  have h1 (z : W) : g (some z) = 0 := by
    obtain ⟨x, hx⟩ := exists_gt z
    refine hull_eq (coord (some z)) ?_ (hg x)
    rintro _ (rfl | ⟨y, hy, rfl⟩)
    · exact map_zero _
    · rw [map_add, map_smul, e, coord_ne (Option.some_ne_none z),
        coord_ne fun h ↦ (hx.trans_le hy).ne (Option.some.inj h), smul_zero, add_zero]
  have h2 : total _ g - (1 + r n) * coord none g = 0 := by
    refine hull_eq (total _ - (1 + r n) • coord none) ?_ (hg (Classical.arbitrary W))
    rintro _ (rfl | ⟨y, -, rfl⟩)
    · exact map_zero _
    · change total _ (e + r n • δ (some y)) - (1 + r n) * coord none (e + r n • δ (some y)) = 0
      rw [map_add, map_smul, map_add, map_smul, e, total_δ, total_δ, coord_self,
        coord_ne (Option.some_ne_none y).symm, smul_eq_mul, smul_eq_mul]
      ring
  have h3 : total _ g = coord none g := by
    rw [total_apply, tsum_eq_single none]
    · rfl
    · rintro (_ | z) hz
      exacts [(hz rfl).elim, h1 z]
  rw [h3] at h2
  have h4 : r n * coord none g = 0 := by linarith
  exact (mul_eq_zero.mp h4).resolve_left (r_pos n).ne'

private noncomputable def Φ (P : Set E₂) : X → Set E₂
  | limPt => P
  | pt n x => K n x

private theorem Φ_lsc {P : Set E₂} (hP : ∀ g ∈ P, ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ g = t • e) :
    IsLowerSemicontinuousMulti (Φ P) := by
  intro V hV
  refine isOpen_iff.mpr ⟨fun n ↦ isOpen_hits (K_anti n) V, fun ⟨g, hg, hgV⟩ ↦ ?_⟩
  obtain ⟨t, h0, h1, rfl⟩ := hP g hg
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hV _ hgV
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine ⟨m, fun n hn x ↦ ⟨t • (e + r n • δ (some x)), ?_, hball ?_⟩⟩
  · have hx : e + r n • δ (some x) ∈ K n x :=
      subset_closedConvexHull (Or.inr ⟨x, le_rfl, rfl⟩)
    have h := convex_closedConvexHull hx (zero_mem_K n x) h0 (sub_nonneg.mpr h1)
      (add_sub_cancel t 1)
    rwa [smul_zero, add_zero] at h
  · rw [Metric.mem_ball, dist_eq_norm, smul_add, add_sub_cancel_left, norm_smul, norm_smul,
      norm_δ, mul_one, Real.norm_of_nonneg h0, Real.norm_of_nonneg (r_pos n).le]
    have h2 : r n ≤ 1 / ((m : ℝ) + 1) := by
      rw [r, ← one_div]
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    calc
      t * r n ≤ 1 * r n := mul_le_mul_of_nonneg_right h1 (r_pos n).le
      _ < ε := by linarith

private theorem Φ_value {P : Set E₂} (hP : P.Nonempty ∧ IsClosed P ∧ IsRealConvex P) (p : X) :
    (Φ P p).Nonempty ∧ IsClosed (Φ P p) ∧ IsRealConvex (Φ P p) := by
  cases p with
  | limPt => exact hP
  | pt n x => exact hull_value (insert_nonempty _ _)

private theorem no_selection {P : Set E₂} {f : X → E₂} (hf : Continuous f)
    (hs : ∀ p, f p ∈ Φ P p) (he : f limPt = e) : False := by
  have ho : IsOpen (f ⁻¹' Metric.ball e 2⁻¹) := Metric.isOpen_ball.preimage hf
  obtain ⟨n, hn⟩ := (isOpen_iff.mp ho).2 (by
    rw [mem_preimage, he]
    exact Metric.mem_ball_self (by norm_num))
  obtain ⟨_, ⟨x, rfl⟩, hg⟩ := common_point (K_anti n) (fun _ ↦ isClosed_closedConvexHull)
    (hf.comp (continuous_pt n)) fun x ↦ hs (pt n x)
  have h0 := K_inter hg
  have h1 : ‖f (pt n x) - e‖ < 2⁻¹ := by
    rw [← dist_eq_norm]
    exact hn n le_rfl x
  have h2 : ‖coord none (f (pt n x) - e)‖ ≤ ‖f (pt n x) - e‖ :=
    lp.norm_apply_le_norm (p := 1) one_ne_zero (f (pt n x) - e) none
  rw [map_sub, show coord none (f (pt n x)) = 0 from h0, e, coord_self] at h2
  norm_num at h2
  exact absurd (h2.trans_lt h1) (by norm_num)

private theorem single_value : ({e} : Set E₂).Nonempty ∧ IsClosed {e} ∧ IsRealConvex {e} := by
  refine ⟨singleton_nonempty _, isClosed_singleton, ?_⟩
  rintro _ rfl _ rfl t _ _
  rw [mem_singleton_iff, ← add_smul, add_sub_cancel, one_smul]

private theorem single_lsc : IsLowerSemicontinuousMulti (Φ {e}) :=
  Φ_lsc fun _ hg ↦ ⟨1, zero_le_one, le_rfl, by rw [one_smul]; exact hg⟩

private theorem eq_lim {p : X} (h : (0 : E₂) ∉ Φ {e} p) : p = limPt := by
  cases p with
  | limPt => rfl
  | pt n x => exact (h (zero_mem_K n x)).elim

/-- TBE-OP-1837: compactness of the values which omit `0` does not suffice. -/
public theorem op1837 : ¬ GutevCwnBanachLscCompactOffContinuousMapSelection := by
  intro h
  obtain ⟨f, hf, hs⟩ := h X E₂ inferInstance cwn inferInstance (Φ {e}) single_lsc
    (Φ_value single_value) fun p hp ↦ by rw [eq_lim hp]; exact isCompact_singleton
  exact no_selection hf hs (hs limPt)

/-- TBE-OP-2705: a selection on the set where the values omit `0` need not extend. -/
public theorem op2705 : ¬ GutevCwnBanachLscPartialSelectionOffZeroExtends := by
  intro h
  obtain ⟨f, hf, hs⟩ := h X E₂ inferInstance cwn inferInstance (Φ {e}) single_lsc
    (Φ_value single_value) ⟨fun _ ↦ e, continuous_const, fun p ↦ by
      rw [eq_lim p.property]; exact mem_singleton e⟩
  exact no_selection hf hs (hs limPt)

/-- TBE-OP-3850: a continuous map which selects where the values omit `0` does not suffice on
PF-normal spaces. -/
public theorem op3850 : ¬ GutevPfNormalBanachLscGlobalMapOffZeroSelection := by
  intro h
  obtain ⟨f, hf, hs⟩ := h X E₂ pfNormal inferInstance (Φ {e}) (fun _ ↦ e) single_lsc
    (Φ_value single_value) continuous_const fun p hp ↦ by
      rw [eq_lim hp]; exact mem_singleton e
  exact no_selection hf hs (hs limPt)

/-- TBE-OP-2250: a selection on a closed set need not extend, even if the map has a selection. -/
public theorem op2250 : ¬ GutevCwnBanachLscSelectionExtensionFromClosed := by
  intro h
  let P : Set E₂ := (fun t : ℝ ↦ t • e) '' Icc 0 1
  have hP : P.Nonempty ∧ IsClosed P ∧ IsRealConvex P := by
    refine ⟨⟨_, 0, ⟨le_rfl, zero_le_one⟩, rfl⟩,
      (isCompact_Icc.image (continuous_id.smul continuous_const)).isClosed, ?_⟩
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ t h0 h1
    refine ⟨t * a + (1 - t) * b, convex_Icc (0 : ℝ) 1 ha hb h0 (sub_nonneg.mpr h1) (by ring), ?_⟩
    simp only [add_smul, mul_smul]
  have h0 (p : X) : (0 : E₂) ∈ Φ P p := by
    cases p with
    | limPt => exact ⟨0, ⟨le_rfl, zero_le_one⟩, zero_smul ℝ e⟩
    | pt n x => exact zero_mem_K n x
  obtain ⟨f, hf, hs, he⟩ := h X E₂ inferInstance cwn inferInstance (Φ P)
    (Φ_lsc fun _ ⟨t, ht, he⟩ ↦ ⟨t, ht.1, ht.2, he.symm⟩) (Φ_value hP)
    ⟨fun _ ↦ 0, continuous_const, h0⟩ {limPt} (fun _ ↦ e) isClosed_singleton continuous_const
    (by
      rintro ⟨_, rfl⟩
      exact ⟨1, ⟨zero_le_one, le_rfl⟩, one_smul ℝ e⟩)
  exact no_selection hf hs (he ⟨limPt, rfl⟩)

end TopologyByExample.OpenProblems.Resolved.GutevOmegaOne
