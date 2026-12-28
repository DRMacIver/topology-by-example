/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

import Mathlib.Topology.ContinuousMap.Bounded.Basic
import TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire
import TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.OpenProblems.Resolved.LargeFamilies

/-!
# Baire Wijsman hyperspaces and the Vietoris hyperspace

If the Vietoris hyperspace of a metrizable space `X` is not a Baire space, then for some
compatible metric the Wijsman hyperspace is not a Baire space. The space `X` is not compact. Let
`𝒲` be a nonempty open set of the first category in the Vietoris hyperspace. After shrinking `𝒲` we
obtain a family of finite unions `V F` of open sets, indexed by the finite subsets `F` of a set
`J`, and a locally finite family of disjoint nonempty open sets `N F`, disjoint from all `V F`,
such that the sets of all closed subsets of `V F` that meet the members of `F` form a `π`-base of
`𝒲`. There is a compatible metric with points `p F ∈ N F` such that the distance of `p F` and `y` is
greater than `2` if and only if `y ∈ V F`. It is induced by the functions `2 * h F - g F`, where
`h F` is a function with `h F (p F) = 1` that vanishes off `N F`, and `g F` is the bounded distance
to the complement of `V F`. So the members of the `π`-base contain nonempty sets that are open in
the Wijsman topology, and the first category of `𝒲` is transferred to the Wijsman topology. This
settles TBE-OP-2702, a question of J. Cao.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.VietorisBaire

open LargeFamilies

/-- A compatible metric in which the points at distance greater than `2` from given points are the
points of given open sets. -/
private theorem exists_metric {X I : Type} [ρ : MetricSpace X] {V N : I → Set X} {p : I → X}
    (hV : ∀ i, IsOpen (V i)) (hN : ∀ i, IsOpen (N i)) (hp : ∀ i, p i ∈ N i)
    (hd : Pairwise (Disjoint on N)) (hl : LocallyFinite N) (hVN : ∀ i j, Disjoint (V i) (N j)) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace =
      ρ.toUniformSpace.toTopologicalSpace ∧ ∀ i y, 2 < @dist X m.toDist (p i) y ↔ y ∈ V i := by
  have h1 (i : I) : ∃ h : C(X, ℝ), EqOn h 0 (N i)ᶜ ∧ EqOn h 1 {p i} ∧ ∀ x, h x ∈ Icc (0 : ℝ) 1 :=
    exists_continuous_zero_one_of_isClosed (hN i).isClosed_compl isClosed_singleton
      (disjoint_singleton_right.mpr fun h => h (hp i))
  choose h h0 h1 h01 using h1
  let g (i : I) (x : X) : ℝ := min (Metric.infDist x (V i)ᶜ) 1
  have hg0 (i : I) (x : X) : 0 ≤ g i x := le_min Metric.infDist_nonneg zero_le_one
  have hg1 (i : I) (x : X) : g i x ≤ 1 := min_le_right _ _
  have hgV (i : I) {x : X} (hx : x ∉ V i) : g i x = 0 := by
    have h2 : Metric.infDist x (V i)ᶜ = 0 := Metric.infDist_zero_of_mem hx
    simp [g, h2]
  have hpV (i j : I) : p j ∉ V i := fun h => disjoint_left.mp (hVN i j) h (hp j)
  have hgV' (i : I) {x : X} (hx : x ∈ V i) : 0 < g i x := by
    refine lt_min ?_ one_pos
    exact ((hV i).isClosed_compl.notMem_iff_infDist_pos ⟨p i, hpV i i⟩).mp (not_not.mpr hx)
  let φ (x : X) : I ⊕ X → ℝ
    | .inl i => 2 * h i x - g i x
    | .inr z => min (dist x z) 1
  have hφ (x : X) (k : I ⊕ X) : ‖φ x k‖ ≤ 2 := by
    rw [Real.norm_eq_abs, abs_le]
    rcases k with i | z
    · have h2 := h01 i x
      have h3 := hg0 i x
      have h4 := hg1 i x
      constructor
      · change -2 ≤ 2 * h i x - g i x
        linarith [h2.1]
      · change 2 * h i x - g i x ≤ 2
        linarith [h2.2]
    · have h2 : 0 ≤ min (dist x z) 1 := le_min dist_nonneg zero_le_one
      constructor
      · change -2 ≤ min (dist x z) 1
        linarith
      · change min (dist x z) 1 ≤ 2
        linarith [min_le_right (dist x z) 1]
  let : TopologicalSpace (I ⊕ X) := ⊥
  have : DiscreteTopology (I ⊕ X) := ⟨rfl⟩
  let Φ (x : X) : (I ⊕ X) →ᵇ ℝ := .ofNormedAddCommGroupDiscrete (φ x) 2 (hφ x)
  have hΦ (x : X) (k : I ⊕ X) : Φ x k = φ x k := rfl
  have hnear {x y : X} {ε : ℝ} (hε : ε ≤ 1) (hxy : dist (Φ x) (Φ y) < ε) : dist x y < ε := by
    have h2 := (BoundedContinuousFunction.dist_coe_le_dist (.inr y)).trans_lt hxy
    rw [hΦ, hΦ, Real.dist_eq] at h2
    have h3 : |min (dist x y) 1 - min (dist y y) 1| < ε := h2
    rw [dist_self, min_eq_left zero_le_one, sub_zero,
      abs_of_nonneg (le_min dist_nonneg zero_le_one)] at h3
    exact (min_lt_iff.mp h3).resolve_right hε.not_gt
  have hinj : Injective Φ := fun x y hxy => by
    by_contra hne
    have h2 := hnear (x := x) (y := y) (min_le_right (dist x y) 1) (by
      rw [hxy, dist_self]
      exact lt_min (dist_pos.mpr hne) one_pos)
    exact (h2.trans_le (min_le_left _ _)).false
  have hcont : Continuous Φ := by
    refine continuous_iff_continuousAt.mpr fun x => Metric.tendsto_nhds.mpr fun ε hε => ?_
    obtain ⟨U, hU, hUf⟩ := hl x
    have h2 : ∀ᶠ y in 𝓝 x, ∀ i ∈ hUf.toFinset, dist (h i y) (h i x) < ε / 8 :=
      (Finset.eventually_all _).mpr fun i _ =>
        Metric.tendsto_nhds.mp ((h i).continuous.tendsto x) _ (by positivity)
    filter_upwards [hU, h2, Metric.ball_mem_nhds x (half_pos (half_pos hε))] with y hyU hy hyx
    refine lt_of_le_of_lt ((BoundedContinuousFunction.dist_le (half_pos hε).le).mpr ?_)
      (half_lt_self hε)
    have h3 : dist y x < ε / 2 / 2 := hyx
    rintro (i | z)
    · have h4 : |h i y - h i x| ≤ ε / 8 := by
        by_cases hi : i ∈ hUf.toFinset
        · exact (hy i hi).le
        · have h5 {w : X} (hw : w ∈ U) : h i w = 0 := h0 i fun h6 =>
            hi (hUf.mem_toFinset.mpr ⟨w, h6, hw⟩)
          rw [h5 hyU, h5 (mem_of_mem_nhds hU), sub_self, abs_zero]
          positivity
      have h5 : |g i y - g i x| ≤ dist y x := by
        refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
        rw [sub_self, abs_zero]
        refine max_le ?_ dist_nonneg
        have h6 := (Metric.lipschitz_infDist_pt (V i)ᶜ).dist_le_mul y x
        simpa [Real.dist_eq] using h6
      rw [hΦ, hΦ, Real.dist_eq]
      change |2 * h i y - g i y - (2 * h i x - g i x)| ≤ ε / 2
      rw [abs_le] at h4 h5 ⊢
      constructor <;> linarith [h4.1, h4.2, h5.1, h5.2]
    · rw [hΦ, hΦ, Real.dist_eq]
      refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
      rw [sub_self, abs_zero]
      refine max_le ((abs_dist_sub_le y x z).trans ?_) (half_pos hε).le
      linarith
  have hind : IsInducing Φ := by
    refine isInducing_iff_nhds.mpr fun x => le_antisymm (hcont.tendsto x).le_comap ?_
    refine ((Metric.nhds_basis_ball.comap Φ).le_basis_iff Metric.nhds_basis_ball).mpr
      fun ε hε => ⟨min ε 1, lt_min hε one_pos, fun y hy => ?_⟩
    exact (hnear (min_le_right _ _) hy).trans_le (min_le_left _ _)
  refine ⟨MetricSpace.induced Φ hinj inferInstance, hind.eq_induced.symm, fun i y => ?_⟩
  change 2 < dist (Φ (p i)) (Φ y) ↔ _
  have hself (j : I) : φ (p i) (.inl j) = 2 * h j (p i) := by
    change 2 * h j (p i) - g j (p i) = _
    rw [hgV j (hpV j i), sub_zero]
  constructor
  · intro h2
    by_contra hy
    refine h2.not_ge ((BoundedContinuousFunction.dist_le zero_le_two).mpr ?_)
    rintro (j | z)
    · rw [hΦ, hΦ, Real.dist_eq, hself]
      by_cases hij : i = j
      · subst hij
        have h3 : h i (p i) = 1 := h1 i rfl
        change |2 * h i (p i) - (2 * h i y - g i y)| ≤ 2
        rw [h3, hgV i hy, abs_le]
        have h4 := h01 i y
        constructor <;> linarith [h4.1, h4.2]
      · have h3 : h j (p i) = 0 := h0 j fun h4 => disjoint_left.mp (hd hij) (hp i) h4
        rw [h3, mul_zero, zero_sub, abs_neg]
        exact (Real.norm_eq_abs _).symm.trans_le (hφ y (.inl j))
    · rw [hΦ, hΦ, Real.dist_eq]
      change |min (dist (p i) z) 1 - min (dist y z) 1| ≤ 2
      have h3 : 0 ≤ min (dist (p i) z) 1 := le_min dist_nonneg zero_le_one
      have h4 : 0 ≤ min (dist y z) 1 := le_min dist_nonneg zero_le_one
      have h5 := min_le_right (dist (p i) z) 1
      have h6 := min_le_right (dist y z) 1
      rw [abs_le]
      constructor <;> linarith
  · intro hy
    refine lt_of_lt_of_le ?_ (BoundedContinuousFunction.dist_coe_le_dist (.inl i))
    rw [hΦ, hΦ, Real.dist_eq, hself]
    have h3 : h i (p i) = 1 := h1 i rfl
    have h4 : h i y = 0 := h0 i fun h4 => disjoint_left.mp (hVN i i) hy h4
    change 2 < |2 * h i (p i) - (2 * h i y - g i y)|
    rw [h3, h4]
    refine lt_of_lt_of_le ?_ (le_abs_self _)
    linarith [hgV' i hy]

open Solutions.WijsmanBaire in
/-- If the Vietoris hyperspace is not a Baire space, then some Wijsman hyperspace is not a Baire
space. -/
private theorem exists_not_baire {X : Type} [t : TopologicalSpace X] [MetrizableSpace X]
    (h : ¬ BaireSpace (VietorisHyperspace X)) :
    ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧
      ¬ @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@QagtPartQ2.wijsmanTopology X m) := by
  classical
  have hX : ¬ CompactSpace X := fun _ => h inferInstance
  obtain ⟨f, hfo, hfd, 𝒲, h𝒲, h𝒲n, h𝒲f⟩ : ∃ f : ℕ → Set (VietorisHyperspace X),
      (∀ n, IsOpen (f n)) ∧ (∀ n, Dense (f n)) ∧ ∃ 𝒲 : Set (VietorisHyperspace X),
        IsOpen 𝒲 ∧ 𝒲.Nonempty ∧ ¬ (𝒲 ∩ ⋂ n, f n).Nonempty := by
    by_contra! h1
    exact h ⟨fun f hfo hfd => dense_iff_inter_open.mpr fun U hU hUn => h1 f hfo hfd U hU hUn⟩
  obtain ⟨A₀, hA₀⟩ := h𝒲n
  have : Nonempty X := A₀.property.2.to_type
  obtain ⟨U₀, 𝒱, hU₀, hA₀U, h𝒱, hV, hB⟩ := exists_basic_nhd h𝒲 hA₀
  have : Finite 𝒱 := h𝒱
  let W : Option 𝒱 → Set X
    | none => U₀
    | some V => V.val ∩ U₀
  have hW (i : Option 𝒱) : IsOpen (W i) ∧ (W i).Nonempty := by
    rcases i with _ | ⟨V, hV'⟩
    · exact ⟨hU₀, A₀.property.2.mono hA₀U⟩
    · obtain ⟨x, hx, hx'⟩ := (hV V hV').2
      exact ⟨(hV V hV').1.inter hU₀, x, hx', hA₀U hx⟩
  have hWU (i : Option 𝒱) : W i ⊆ U₀ := by
    rcases i with _ | V
    · exact subset_rfl
    · exact inter_subset_right
  obtain ⟨J, N, B, H, hJ, hN, hBo, hH, hHN, hBH⟩ : ∃ (J : Type) (N B : J → Set X)
      (V : Option 𝒱 → Set X), Infinite J ∧ IsNice N ∧
      (∀ j, IsOpen (B j) ∧ (B j).Nonempty) ∧
      (∀ i, V i ⊆ W i ∧ IsOpen (V i) ∧ (V i).Nonempty) ∧ (∀ i j, Disjoint (V i) (N j)) ∧
      ∀ i, ∀ G ⊆ V i, IsOpen G → G.Nonempty → ∃ j, B j ⊆ G := by
    let := TopologicalSpace.metrizableSpaceMetric X
    exact exists_families hX hW
  let O : Set X := ⋃ i, H i
  have hO : IsOpen O := isOpen_iUnion fun i => (hH i).2.1
  have hON (j : J) : Disjoint O (N j) := disjoint_iUnion_left.mpr fun i => hHN i j
  obtain ⟨e⟩ := Cardinal.eq.mp (Cardinal.mk_finset_of_infinite J)
  let V (F : Finset J) : Set X := ⋃ j ∈ F, B j ∩ O
  have hVo (F : Finset J) : IsOpen (V F) :=
    isOpen_biUnion fun j _ => (hBo j).1.inter hO
  have hVO (F : Finset J) : V F ⊆ O := iUnion₂_subset fun j _ => inter_subset_right
  choose p hp using hN.nonempty
  obtain ⟨m, rfl, hm⟩ : ∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧
      ∀ F y, 2 < @dist X m.toDist (p (e F)) y ↔ y ∈ V F := by
    let := TopologicalSpace.metrizableSpaceMetric X
    exact exists_metric hVo (fun F => hN.isOpen (e F)) (fun F => hp (e F))
      (fun F G hFG => hN.disjoint (e.injective.ne hFG))
      (hN.locallyFinite.comp_injective e.injective)
      fun F G => (hON (e G)).mono_left (hVO F)
  refine ⟨m, rfl, fun hbaire => ?_⟩
  let w (_ : Unit) : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  have hw (x : X) : @Continuous _ _ (w ()) _ fun A : VietorisHyperspace X =>
      sInf ((fun a => dist x a) '' A.val) := by
    have h1 : @Continuous _ _ (w ()) _ fun (A : VietorisHyperspace X) (x : X) =>
      sInf ((fun a => dist x a) '' A.val) := continuous_induced_dom
    exact (@continuous_pi_iff _ _ _ (w ()) _ _).mp h1 x
  have hwV {S : Set (VietorisHyperspace X)} (hS : IsOpen[w ()] S) : IsOpen S := by
    have h1 : instTopologicalSpaceVietoris X ≤ (w ()) := continuous_iff_le_induced.mp
      (continuous_pi fun x => continuous_sInf_image (continuous_const.dist continuous_id)
        fun _ => dist_nonneg)
    exact h1 S hS
  have hlow {U : Set X} (hU : IsOpen U) :
      IsOpen[w ()] {A : VietorisHyperspace X | (A.val ∩ U).Nonempty} := by
    refine (@isOpen_iff_forall_mem_open _ (w ()) _).mpr ?_
    rintro A ⟨x, hx, hxU⟩
    obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp hU x hxU
    refine ⟨_, ?_, @IsOpen.preimage _ _ (w ()) _ _ (hw x) _ (isOpen_Iio (a := r)), ?_⟩
    · intro A' hA'
      obtain ⟨y, hy, hyr⟩ := exists_lt_of_sInf_image_lt A'.property.2 hA'
      exact ⟨y, hy, hrU (by rwa [Metric.mem_ball, dist_comm])⟩
    · refine (sInf_image_le (fun _ => dist_nonneg) hx).trans_lt ?_
      rwa [dist_self]
  let 𝒪 (F : Finset J) : Set (VietorisHyperspace X) :=
    {A | 2 < sInf ((fun a => dist (p (e F)) a) '' A.val)} ∩
      ⋂ j ∈ F, {A | (A.val ∩ (B j ∩ O)).Nonempty}
  have h𝒪 (F : Finset J) : IsOpen[w ()] (𝒪 F) :=
    @IsOpen.inter _ (w ()) _ _
      (@IsOpen.preimage _ _ (w ()) _ _ (hw _) _ (isOpen_Ioi (a := (2 : ℝ))))
      (@isOpen_biInter_finset _ _ (w ()) _ _ fun j _ => hlow ((hBo j).1.inter hO))
  have h𝒪V {F : Finset J} {A : VietorisHyperspace X} (hA : A ∈ 𝒪 F) : A.val ⊆ V F := fun x hx =>
    (hm F x).mp (lt_of_lt_sInf_image (fun _ => dist_nonneg) hA.1 hx)
  -- the sets `𝒪 F` form a `π`-base
  have hbase {𝒬 : Set (VietorisHyperspace X)} (h𝒬 : IsOpen 𝒬) (hne : 𝒬.Nonempty)
      (hsub : ∀ A ∈ 𝒬, A.val ⊆ O) : ∃ F, (𝒪 F).Nonempty ∧ 𝒪 F ⊆ 𝒬 := by
    obtain ⟨A, hA⟩ := hne
    obtain ⟨U, 𝒰, hU, hAU, h𝒰, hUo, hU𝒬⟩ := exists_basic_nhd h𝒬 hA
    have h1 (T : Set X) (hT : T ∈ insert univ 𝒰) : ∃ j, (B j ∩ O).Nonempty ∧ B j ⊆ T ∩ U := by
      have h2 : IsOpen T ∧ (A.val ∩ T).Nonempty := by
        rcases hT with rfl | hT
        · exact ⟨isOpen_univ, by simpa using A.property.2⟩
        · exact hUo T hT
      obtain ⟨x, hx, hxT⟩ := h2.2
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub A hA hx)
      obtain ⟨j, hj⟩ := hBH i (H i ∩ (T ∩ U)) inter_subset_left
        ((hH i).2.1.inter (h2.1.inter hU)) ⟨x, hi, hxT, hAU hx⟩
      obtain ⟨y, hy⟩ := (hBo j).2
      exact ⟨j, ⟨y, hy, mem_iUnion.mpr ⟨i, (hj hy).1⟩⟩, hj.trans inter_subset_right⟩
    choose! k hk hk' using h1
    have hfin : (insert univ 𝒰).Finite := h𝒰.insert _
    let F : Finset J := hfin.toFinset.image k
    have hF {j : J} (hj : j ∈ F) : ∃ T ∈ insert univ 𝒰, k T = j := by
      obtain ⟨T, hT, h2⟩ := Finset.mem_image.mp hj
      exact ⟨T, hfin.mem_toFinset.mp hT, h2⟩
    have hF' {T : Set X} (hT : T ∈ insert univ 𝒰) : k T ∈ F :=
      Finset.mem_image_of_mem k (hfin.mem_toFinset.mpr hT)
    refine ⟨F, ?_, fun A' hA' => hU𝒬 A' ?_ fun T hT => ?_⟩
    · have h2 (j : J) (hj : j ∈ F) : (B j ∩ O).Nonempty := by
        obtain ⟨T, hT, rfl⟩ := hF hj
        exact hk T hT
      choose! y hy using h2
      have h3 : (y '' F).Finite := F.finite_toSet.image y
      have h4 : (y '' F).Nonempty := ⟨_, _, hF' (mem_insert _ _), rfl⟩
      refine ⟨⟨y '' F, h3.isClosed, h4⟩, ?_, mem_iInter₂.mpr fun j hj =>
        ⟨y j, ⟨j, hj, rfl⟩, hy j hj⟩⟩
      have h5 := (h4.image fun a => dist (p (e F)) a).csInf_mem (h3.image _)
      obtain ⟨_, ⟨j, hj, rfl⟩, h6⟩ := h5
      change 2 < sInf _
      rw [← h6]
      exact (hm F _).mpr (mem_iUnion₂.mpr ⟨j, hj, hy j hj⟩)
    · refine (h𝒪V hA').trans (iUnion₂_subset fun j hj => ?_)
      obtain ⟨T, hT, rfl⟩ := hF hj
      exact inter_subset_left.trans ((hk' T hT).trans inter_subset_right)
    · refine (mem_iInter₂.mp hA'.2 _ (hF' (mem_insert_of_mem _ hT))).mono ?_
      exact inter_subset_inter_right _ (inter_subset_left.trans
        ((hk' T (mem_insert_of_mem _ hT)).trans inter_subset_left))
  -- a smaller open set
  let 𝒲' : Set (VietorisHyperspace X) := {A | A.val ⊆ O} ∩ ⋂ i, {A | (A.val ∩ H i).Nonempty}
  have h𝒲'o : IsOpen 𝒲' :=
    (isOpen_upper hO).inter (isOpen_iInter_of_finite fun i => isOpen_lower (hH i).2.1)
  have h𝒲'W : 𝒲' ⊆ 𝒲 := fun A hA => hB A
    (hA.1.trans (iUnion_subset fun i => (hH i).1.trans (hWU i))) fun V hV' =>
      (mem_iInter.mp hA.2 (some ⟨V, hV'⟩)).mono
        (inter_subset_inter_right _ ((hH _).1.trans inter_subset_left))
  have h𝒲'n : 𝒲'.Nonempty := by
    choose y hy using fun i => (hH i).2.2
    exact ⟨⟨range y, (finite_range y).isClosed, range_nonempty y⟩,
      range_subset_iff.mpr fun i => mem_iUnion.mpr ⟨i, hy i⟩,
      mem_iInter.mpr fun i => ⟨y i, mem_range_self i, hy i⟩⟩
  let 𝒟 : Set (VietorisHyperspace X) := ⋃ F ∈ {F | 𝒪 F ⊆ 𝒲'}, 𝒪 F
  have h𝒟 : IsOpen[w ()] 𝒟 := @isOpen_biUnion _ _ (w ()) _ _ fun F _ => h𝒪 F
  let g (n : ℕ) : Set (VietorisHyperspace X) :=
    (⋃ F ∈ {F | 𝒪 F ⊆ f n ∩ 𝒲'}, 𝒪 F) ∪ @interior _ (w ()) 𝒟ᶜ
  have hgo (n : ℕ) : IsOpen[w ()] (g n) :=
    @IsOpen.union _ _ _ (w ()) (@isOpen_biUnion _ _ (w ()) _ _ fun F _ => h𝒪 F)
      (@isOpen_interior _ (w ()) _)
  have hgd (n : ℕ) : @Dense _ (w ()) (g n) := by
    refine (@dense_iff_inter_open _ (w ()) _).mpr fun 𝒬 h𝒬 h𝒬n => ?_
    by_cases h1 : (𝒬 ∩ 𝒟).Nonempty
    · have h2 : IsOpen (𝒬 ∩ 𝒟) := hwV (@IsOpen.inter _ (w ()) _ _ h𝒬 h𝒟)
      have h3 : 𝒟 ⊆ 𝒲' := iUnion₂_subset fun F hF => hF
      obtain ⟨F, ⟨A, hA⟩, hF⟩ := hbase (h2.inter (hfo n)) ((hfd n).inter_open_nonempty _ h2 h1)
        fun A hA => (h3 hA.1.2).1
      exact ⟨A, (hF hA).1.1, Or.inl (mem_iUnion₂.mpr
        ⟨F, fun A' hA' => ⟨(hF hA').2, h3 (hF hA').1.2⟩, hA⟩)⟩
    · obtain ⟨A, hA⟩ := h𝒬n
      exact ⟨A, hA, Or.inr ((@mem_interior _ (w ()) _ _).mpr
        ⟨𝒬, fun A' hA' hA'' => h1 ⟨A', hA', hA''⟩, h𝒬, hA⟩)⟩
  obtain ⟨F, hFn, hF⟩ := hbase h𝒲'o h𝒲'n fun A hA => hA.1
  obtain ⟨A, hA, hAg⟩ := (@dense_iff_inter_open _ (w ()) _).mp
    (@BaireSpace.baire_property _ (w ()) hbaire g hgo hgd) (𝒪 F) (h𝒪 F) hFn
  refine h𝒲f ⟨A, h𝒲'W (hF hA), mem_iInter.mpr fun n => ?_⟩
  rcases mem_iInter.mp hAg n with h1 | h1
  · obtain ⟨G, hG, hAG⟩ := mem_iUnion₂.mp h1
    exact (hG hAG).1
  · exact absurd (mem_iUnion₂.mpr ⟨F, hF, hA⟩) (@interior_subset _ (w ()) _ _ h1)

/-- **TBE-OP-2702.** If the hyperspace of nonempty closed sets with the Wijsman topology is a Baire
space for every compatible metric of a metrizable space, then the hyperspace with the Vietoris
topology is a Baire space. -/
theorem op2702 : QagtPartQ2.CaoZsilinszkyAllWijsmanBaireImpliesVietorisBaire := by
  intro X t hX h
  by_contra h1
  obtain ⟨m, hm, h2⟩ := exists_not_baire h1
  exact h2 (h m hm)

end TopologyByExample.OpenProblems.Resolved.VietorisBaire
