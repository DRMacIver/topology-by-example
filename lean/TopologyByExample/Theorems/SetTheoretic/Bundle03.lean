/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.Order.T5
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle03`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ScatteredStudyObstructions
section _Consolidated_001

/-!
# Study obstructions for scattered spaces

This file proves three ZFC obstructions for scattered spaces:

* `locallyPathConnectedSpace_of_completelyNormal_locallyConnected_scattered`:
  every completely normal, locally connected, scattered space is locally path connected.
* `stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace`:
  every biconnected, scattered space is strongly connected.
* `finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace` and
  `locallyConnectedSpace_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace`:
  every biconnected, scattered space without a dispersion point has at most three points and is
  therefore finite and locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every completely normal, locally connected, scattered space is locally path connected. -/
theorem locallyPathConnectedSpace_of_completelyNormal_locallyConnected_scattered
    [CompletelyNormalSpace X] [LocallyConnectedSpace X] [ScatteredSpace X] :
    LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ⟨fun s ↦ ?_⟩⟩
  constructor
  · intro hs
    obtain ⟨V, hVsub, hVo, hxV⟩ := mem_nhds_iff.mp hs
    let U : Set X := connectedComponentIn V x
    have hUo : IsOpen U := hVo.connectedComponentIn
    have hxU : x ∈ U := mem_connectedComponentIn hxV
    have hUsub : U ⊆ V := connectedComponentIn_subset V x
    have hUconn : IsPreconnected U := isPreconnected_connectedComponentIn
    have : PreconnectedSpace U := Subtype.preconnectedSpace hUconn
    have : LocallyConnectedSpace U := hUo.locallyConnectedSpace
    have : ScatteredSpace U := scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ by
      obtain ⟨p, ⟨⟨q, hqU⟩, hqs, rfl⟩, W, hW, hWs⟩ :=
        scatteredSpace_iff_exists_isolated.mp ‹_› (Subtype.val '' s) (hs.image Subtype.val)
      refine ⟨⟨q, hqU⟩, hqs, Subtype.val ⁻¹' W,
        continuous_subtypeVal.continuousAt.preimage_mem_nhds hW, fun z ⟨hzW, hzs⟩ ↦ ?_⟩
      exact Subtype.ext (mem_singleton_iff.mp (hWs ⟨hzW, ⟨z, hzs, rfl⟩⟩))
    have : NormalSpace U := Topology.IsInducing.subtypeVal.completelyNormalSpace.toNormalSpace
    have : StronglyConnectedSpace U :=
      stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
    have : UltraconnectedSpace U := ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
    have : PathPreconnectedSpace U := inferInstance
    refine ⟨U, ⟨hUo.mem_nhds hxU, x, hxU, fun y hy ↦ ?_⟩, hUsub.trans hVsub⟩
    obtain ⟨γ⟩ := PathPreconnectedSpace.joined (X := U) ⟨x, hxU⟩ ⟨y, hy⟩
    exact ⟨γ.map continuous_subtypeVal, fun t ↦ (γ t).property⟩
  · rintro ⟨U, ⟨hU, -⟩, hUs⟩
    exact Filter.mem_of_superset hU hUs

/-- If `y ∈ closure {x}`, then the pair `{x, y}` is preconnected. -/
private theorem isPreconnected_pair_of_mem_closure {x y : X} (hy : y ∈ closure ({x} : Set X)) :
    IsPreconnected ({x, y} : Set X) := by
  refine (isPreconnected_singleton (x := x)).subset_closure (by simp) ?_
  exact insert_subset (subset_closure (mem_singleton x)) (singleton_subset_iff.mpr hy)

/-- If `{x}` is open and `X` is nontrivial and preconnected, then `{x}` is not closed, so there is
a point `y ≠ x` in `closure {x}`. -/
private theorem exists_ne_mem_closure_of_isOpen_singleton [PreconnectedSpace X] [Nontrivial X]
    {x : X} (hx : IsOpen ({x} : Set X)) : ∃ y : X, y ≠ x ∧ y ∈ closure ({x} : Set X) := by
  by_contra h
  push Not at h
  have hcl : IsClosed ({x} : Set X) := by
    rw [← closure_eq_iff_isClosed]
    exact subset_antisymm (fun y hy ↦ by_contra fun hyx ↦ h y hyx hy) subset_closure
  have hclop : IsClopen ({x} : Set X) := ⟨hcl, hx⟩
  rcases isClopen_iff.mp hclop with hemp | huniv
  · exact (singleton_nonempty x).ne_empty hemp
  · obtain ⟨y, hy⟩ := exists_ne x
    exact hy (mem_singleton_iff.mp (huniv.symm ▸ mem_univ y))

/-- Every biconnected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_biconnectedSpace_of_scatteredSpace
    [BiconnectedSpace X] [ScatteredSpace X] : StronglyConnectedSpace X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  refine ⟨fun f ↦ ?_⟩
  by_contra hnc
  obtain ⟨a, b, hab⟩ : ∃ a b : X, f a ≠ f b := by
    by_contra hall
    push Not at hall
    exact hnc fun x y ↦ hall x y
  wlog hlt : f a < f b generalizing a b
  · exact this b a (Ne.symm hab) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hab))
  have : Nontrivial X := ⟨⟨a, b, fun h ↦ hab (congrArg f h)⟩⟩
  let c₁ : ℝ := (2 * f a + f b) / 3
  let c₂ : ℝ := (f a + 2 * f b) / 3
  have hc₁a : f a < c₁ := by dsimp [c₁]; linarith
  have hc₁₂ : c₁ < c₂ := by dsimp [c₁, c₂]; linarith
  have hc₂b : c₂ < f b := by dsimp [c₂]; linarith
  let U₁ : Set X := f ⁻¹' Iio c₁
  let U₂ : Set X := f ⁻¹' Ioi c₂
  have hU₁_open : IsOpen U₁ := isOpen_Iio.preimage f.continuous
  have hU₂_open : IsOpen U₂ := isOpen_Ioi.preimage f.continuous
  have hU₁_ne : U₁.Nonempty := ⟨a, hc₁a⟩
  have hU₂_ne : U₂.Nonempty := ⟨b, hc₂b⟩
  obtain ⟨x₁, hx₁U₁, V₁, hV₁, hV₁U₁⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› U₁ hU₁_ne
  obtain ⟨W₁, hW₁sub, hW₁o, hx₁W₁⟩ := mem_nhds_iff.mp hV₁
  have hx₁_open : IsOpen ({x₁} : Set X) := by
    have heq : W₁ ∩ U₁ = {x₁} :=
      subset_antisymm (fun z ⟨hzW, hzU⟩ ↦ hV₁U₁ ⟨hW₁sub hzW, hzU⟩)
        (singleton_subset_iff.mpr ⟨hx₁W₁, hx₁U₁⟩)
    exact heq ▸ hW₁o.inter hU₁_open
  obtain ⟨x₂, hx₂U₂, V₂, hV₂, hV₂U₂⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› U₂ hU₂_ne
  obtain ⟨W₂, hW₂sub, hW₂o, hx₂W₂⟩ := mem_nhds_iff.mp hV₂
  have hx₂_open : IsOpen ({x₂} : Set X) := by
    have heq : W₂ ∩ U₂ = {x₂} :=
      subset_antisymm (fun z ⟨hzW, hzU⟩ ↦ hV₂U₂ ⟨hW₂sub hzW, hzU⟩)
        (singleton_subset_iff.mpr ⟨hx₂W₂, hx₂U₂⟩)
    exact heq ▸ hW₂o.inter hU₂_open
  obtain ⟨y₁, hy₁ne, hy₁cl⟩ := exists_ne_mem_closure_of_isOpen_singleton hx₁_open
  obtain ⟨y₂, hy₂ne, hy₂cl⟩ := exists_ne_mem_closure_of_isOpen_singleton hx₂_open
  have hcl₁_sub : closure ({x₁} : Set X) ⊆ f ⁻¹' Iic c₁ :=
    closure_minimal (singleton_subset_iff.mpr (le_of_lt hx₁U₁)) (isClosed_Iic.preimage f.continuous)
  have hcl₂_sub : closure ({x₂} : Set X) ⊆ f ⁻¹' Ici c₂ :=
    closure_minimal (singleton_subset_iff.mpr (le_of_lt hx₂U₂)) (isClosed_Ici.preimage f.continuous)
  have hdisj : Disjoint ({x₁, y₁} : Set X) ({x₂, y₂} : Set X) := by
    rw [Set.disjoint_left]
    intro z hz₁ hz₂
    have hle : f z ≤ c₁ := by
      rcases hz₁ with rfl | rfl
      · exact le_of_lt hx₁U₁
      · exact hcl₁_sub hy₁cl
    have hge : c₂ ≤ f z := by
      rcases hz₂ with rfl | rfl
      · exact le_of_lt hx₂U₂
      · exact hcl₂_sub hy₂cl
    linarith
  have hns₁ : ¬({x₁, y₁} : Set X).Subsingleton := fun hs ↦
    hy₁ne (hs (Or.inr (mem_singleton y₁)) (mem_insert x₁ {y₁}))
  have hns₂ : ¬({x₂, y₂} : Set X).Subsingleton := fun hs ↦
    hy₂ne (hs (Or.inr (mem_singleton y₂)) (mem_insert x₂ {y₂}))
  rcases BiconnectedSpace.subsingleton_or_subsingleton
      (isPreconnected_pair_of_mem_closure hy₁cl)
      (isPreconnected_pair_of_mem_closure hy₂cl) hdisj with hs₁ | hs₂
  · exact hns₁ hs₁
  · exact hns₂ hs₂

/-- If `X` is biconnected and `{x}` is open with `closure {x} = {x, p}` (`p ≠ x`), then `p` is a
dispersion point of `X`. -/
private theorem hasDispersionPoint_of_closure_eq_pair [BiconnectedSpace X]
    {x p : X} (hx : IsOpen ({x} : Set X)) (hpx : p ≠ x)
    (hcl : closure ({x} : Set X) = {x, p}) : HasDispersionPoint X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hpx_cl : p ∈ closure ({x} : Set X) := hcl.symm ▸ Or.inr (mem_singleton p)
  have hpair_conn : IsPreconnected ({x, p} : Set X) := isPreconnected_pair_of_mem_closure hpx_cl
  have hpair_ns : ¬({x, p} : Set X).Subsingleton := fun hs ↦
    hpx (hs (Or.inr (mem_singleton p)) (mem_insert x {p}))
  refine ⟨p, fun s hs_sub hs_conn ↦ ?_⟩
  by_contra hns
  have hp_not_s : p ∉ s := fun hps ↦ hs_sub hps rfl
  by_cases hxs : x ∈ s
  · have hcov : s ⊆ {x} ∪ (closure ({x} : Set X))ᶜ := by
      intro z hz
      by_cases hzx : z = x
      · exact Or.inl hzx
      · right
        rw [hcl]
        rintro (rfl | rfl)
        · exact hzx rfl
        · exact hp_not_s hz
    have hne₂ : (s ∩ (closure ({x} : Set X))ᶜ).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty] at hemp
      apply hns
      intro u hu v hv
      have hu_eq : u = x := by
        rcases hcov hu with rfl | hu'
        · rfl
        · exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hemp) u ⟨hu, hu'⟩)
      have hv_eq : v = x := by
        rcases hcov hv with rfl | hv'
        · rfl
        · exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hemp) v ⟨hv, hv'⟩)
      exact hu_eq.trans hv_eq.symm
    obtain ⟨w, -, hwx, hwncl⟩ := hs_conn {x} (closure ({x} : Set X))ᶜ hx
      isClosed_closure.isOpen_compl hcov ⟨x, hxs, rfl⟩ hne₂
    exact hwncl (subset_closure hwx)
  · have hdisj : Disjoint s ({x, p} : Set X) := by
      rw [Set.disjoint_left]
      rintro z hz (rfl | rfl)
      · exact hxs hz
      · exact hp_not_s hz
    rcases BiconnectedSpace.subsingleton_or_subsingleton hs_conn hpair_conn hdisj with hs | hp
    · exact hns hs
    · exact hpair_ns hp

/-- Every biconnected, scattered space without a dispersion point has at most three points and is
therefore finite. -/
theorem finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace
    [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) [ScatteredSpace X] : Finite X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  by_cases hsub : Subsingleton X
  · exact Finite.of_subsingleton
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hsub
  obtain ⟨x₀, -, V₀, hV₀, hV₀u⟩ :=
    scatteredSpace_iff_exists_isolated.mp ‹_› (univ : Set X) univ_nonempty
  obtain ⟨W₀, hW₀sub, hW₀o, hx₀W₀⟩ := mem_nhds_iff.mp hV₀
  have hx₀_open : IsOpen ({x₀} : Set X) := by
    have heq : W₀ = {x₀} :=
      subset_antisymm (fun z hz ↦ hV₀u ⟨hW₀sub hz, mem_univ z⟩) (singleton_subset_iff.mpr hx₀W₀)
    exact heq ▸ hW₀o
  obtain ⟨p₁, hp₁ne, hp₁cl⟩ := exists_ne_mem_closure_of_isOpen_singleton hx₀_open
  have hp₂_ex : ∃ p₂ : X, p₂ ≠ x₀ ∧ p₂ ≠ p₁ ∧ p₂ ∈ closure ({x₀} : Set X) := by
    by_contra hall
    push Not at hall
    have hcl_eq : closure ({x₀} : Set X) = {x₀, p₁} := by
      refine subset_antisymm (fun z hz ↦ ?_)
        (insert_subset (subset_closure (mem_singleton x₀)) (singleton_subset_iff.mpr hp₁cl))
      by_cases hzx : z = x₀
      · exact Or.inl hzx
      · by_cases hzp : z = p₁
        · exact Or.inr hzp
        · exact False.elim (hall z hzx hzp hz)
    exact hnd (hasDispersionPoint_of_closure_eq_pair hx₀_open hp₁ne hcl_eq)
  obtain ⟨p₂, hp₂ne, hp₂p₁, hp₂cl⟩ := hp₂_ex
  have hx₀_unique : ∀ y : X, IsOpen ({y} : Set X) → y = x₀ := by
    intro y hy_open
    by_contra hyx
    obtain ⟨q, hqne, hqcl⟩ := exists_ne_mem_closure_of_isOpen_singleton hy_open
    have hqx₀ : q ≠ x₀ := by
      intro h
      rw [h] at hqcl
      obtain ⟨z, hzx, hzy⟩ := mem_closure_iff.mp hqcl ({x₀} : Set X) hx₀_open (mem_singleton x₀)
      exact hyx ((mem_singleton_iff.mp hzy).symm.trans (mem_singleton_iff.mp hzx))
    have hp₁y : p₁ ≠ y := by
      intro h
      rw [h] at hp₁cl
      obtain ⟨z, hzy, hzx⟩ := mem_closure_iff.mp hp₁cl ({y} : Set X) hy_open (mem_singleton y)
      exact hyx ((mem_singleton_iff.mp hzy).symm.trans (mem_singleton_iff.mp hzx))
    have hp₂y : p₂ ≠ y := by
      intro h
      rw [h] at hp₂cl
      obtain ⟨z, hzy, hzx⟩ := mem_closure_iff.mp hp₂cl ({y} : Set X) hy_open (mem_singleton y)
      exact hyx ((mem_singleton_iff.mp hzy).symm.trans (mem_singleton_iff.mp hzx))
    have hpick : ∃ p : X, p ∈ closure ({x₀} : Set X) ∧ p ≠ x₀ ∧ p ≠ y ∧ p ≠ q := by
      by_cases hp₁q : p₁ = q
      · exact ⟨p₂, hp₂cl, hp₂ne, hp₂y, fun h ↦ hp₂p₁ (h.trans hp₁q.symm)⟩
      · exact ⟨p₁, hp₁cl, hp₁ne, hp₁y, hp₁q⟩
    obtain ⟨p, hpcl, hpx, hpy, hpq⟩ := hpick
    have hdisj : Disjoint ({x₀, p} : Set X) ({y, q} : Set X) := by
      rw [Set.disjoint_left]
      rintro z (rfl | rfl) (rfl | rfl)
      · exact hyx rfl
      · exact hqx₀ rfl
      · exact hpy rfl
      · exact hpq rfl
    have hns₁ : ¬({x₀, p} : Set X).Subsingleton := fun hs ↦
      hpx (hs (Or.inr (mem_singleton p)) (mem_insert x₀ {p}))
    have hns₂ : ¬({y, q} : Set X).Subsingleton := fun hs ↦
      hqne (hs (Or.inr (mem_singleton q)) (mem_insert y {q}))
    rcases BiconnectedSpace.subsingleton_or_subsingleton
        (isPreconnected_pair_of_mem_closure hpcl)
        (isPreconnected_pair_of_mem_closure hqcl) hdisj with hs₁ | hs₂
    · exact hns₁ hs₁
    · exact hns₂ hs₂
  have hnot_td : ¬IsTotallyDisconnected ({x₀}ᶜ : Set X) := fun htd ↦ hnd ⟨x₀, htd⟩
  obtain ⟨A, hA_sub, hA_conn, hA_ns⟩ :
      ∃ A : Set X, A ⊆ {x₀}ᶜ ∧ IsPreconnected A ∧ ¬A.Subsingleton := by
    by_contra hall
    push Not at hall
    exact hnot_td fun A hAs hAc ↦ hall A hAs hAc
  have hx₀_not_A : x₀ ∉ A := fun hxA ↦ hA_sub hxA rfl
  have hA_ne : A.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    exact hA_ns (hemp ▸ subsingleton_empty)
  obtain ⟨a₀, ha₀A, Va, hVa, hVaA⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› A hA_ne
  obtain ⟨Wa, hWasub, hWao, ha₀Wa⟩ := mem_nhds_iff.mp hVa
  have ha₁_ex : ∃ a₁ ∈ A, a₁ ≠ a₀ ∧ a₁ ∈ closure ({a₀} : Set X) := by
    by_contra hall
    push Not at hall
    have hcov : A ⊆ Wa ∪ (closure ({a₀} : Set X))ᶜ := by
      intro z hzA
      by_cases hza : z = a₀
      · exact Or.inl (hza ▸ ha₀Wa)
      · exact Or.inr (hall z hzA hza)
    have hne₂ : (A ∩ (closure ({a₀} : Set X))ᶜ).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty] at hemp
      apply hA_ns
      intro u hu v hv
      have hu_eq : u = a₀ := by
        rcases hcov hu with huW | hu'
        · exact mem_singleton_iff.mp (hVaA ⟨hWasub huW, hu⟩)
        · exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hemp) u ⟨hu, hu'⟩)
      have hv_eq : v = a₀ := by
        rcases hcov hv with hvW | hv'
        · exact mem_singleton_iff.mp (hVaA ⟨hWasub hvW, hv⟩)
        · exact False.elim ((Set.eq_empty_iff_forall_notMem.mp hemp) v ⟨hv, hv'⟩)
      exact hu_eq.trans hv_eq.symm
    obtain ⟨w, hwA, hwWa, hwncl⟩ := hA_conn Wa (closure ({a₀} : Set X))ᶜ hWao
      isClosed_closure.isOpen_compl hcov ⟨a₀, ha₀A, ha₀Wa⟩ hne₂
    have hwa₀ : w = a₀ := mem_singleton_iff.mp (hVaA ⟨hWasub hwWa, hwA⟩)
    rw [hwa₀] at hwncl
    exact hwncl (subset_closure (mem_singleton a₀))
  obtain ⟨a₁, ha₁A, ha₁ne, ha₁cl⟩ := ha₁_ex
  have hA_pair_conn : IsPreconnected ({a₀, a₁} : Set X) :=
    isPreconnected_pair_of_mem_closure ha₁cl
  have hA_pair_ns : ¬({a₀, a₁} : Set X).Subsingleton := fun hs ↦
    ha₁ne (hs (Or.inr (mem_singleton a₁)) (mem_insert a₀ {a₁}))
  have hcl_sub : closure ({x₀} : Set X) ⊆ ({x₀, a₀, a₁} : Set X) := by
    intro p hpcl
    by_cases hpx : p = x₀
    · exact Or.inl hpx
    · right
      by_contra hp_not
      have hdisj : Disjoint ({x₀, p} : Set X) ({a₀, a₁} : Set X) := by
        rw [Set.disjoint_left]
        rintro z (rfl | rfl) (rfl | rfl)
        · exact hx₀_not_A ha₀A
        · exact hx₀_not_A ha₁A
        · exact hp_not (Or.inl rfl)
        · exact hp_not (Or.inr rfl)
      have hns : ¬({x₀, p} : Set X).Subsingleton := fun hs ↦
        hpx (hs (Or.inr (mem_singleton p)) (mem_insert x₀ {p}))
      rcases BiconnectedSpace.subsingleton_or_subsingleton
          (isPreconnected_pair_of_mem_closure hpcl) hA_pair_conn hdisj with hs₁ | hs₂
      · exact hns hs₁
      · exact hA_pair_ns hs₂
  have hcl_univ : closure ({x₀} : Set X) = univ := by
    by_contra hne
    have hcomp_ne : (closure ({x₀} : Set X))ᶜ.Nonempty := nonempty_compl.mpr hne
    obtain ⟨z, hzcomp, Vz, hVz, hVzcomp⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› (closure ({x₀} : Set X))ᶜ hcomp_ne
    obtain ⟨Wz, hWzsub, hWzo, hzWz⟩ := mem_nhds_iff.mp hVz
    have hz_open : IsOpen ({z} : Set X) := by
      have heq : Wz ∩ (closure ({x₀} : Set X))ᶜ = {z} :=
        subset_antisymm (fun w ⟨hwW, hwC⟩ ↦ hVzcomp ⟨hWzsub hwW, hwC⟩)
          (singleton_subset_iff.mpr ⟨hzWz, hzcomp⟩)
      exact heq ▸ hWzo.inter isClosed_closure.isOpen_compl
    have hzx₀ : z = x₀ := hx₀_unique z hz_open
    rw [hzx₀] at hzcomp
    exact hzcomp (subset_closure (mem_singleton x₀))
  have huniv_fin : (univ : Set X).Finite := by
    rw [← hcl_univ]
    exact (({x₀, a₀, a₁} : Set X).toFinite).subset hcl_sub
  exact Set.finite_univ_iff.mp huniv_fin

/-- Every biconnected, scattered space without a dispersion point is locally connected (since it
is finite). -/
theorem locallyConnectedSpace_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace
    [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) [ScatteredSpace X] :
    LocallyConnectedSpace X := by
  have : Finite X :=
    finite_of_biconnectedSpace_of_not_hasDispersionPoint_of_scatteredSpace hnd
  refine ⟨fun x ↦ ⟨fun s ↦ ?_⟩⟩
  constructor
  · intro hs
    obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
    let U : Set X := ⋂₀ {V : Set X | IsOpen V ∧ x ∈ V}
    have hUo : IsOpen U := (Set.toFinite _).isOpen_sInter fun _ hV ↦ hV.1
    have hxU : x ∈ U := mem_sInter.mpr fun _ hV ↦ hV.2
    have hUsub : U ⊆ W := sInter_subset_of_mem ⟨hWo, hxW⟩
    have hUc : IsPreconnected U := by
      intro A B hAo hBo hcov ⟨a, haU, haA⟩ ⟨b, hbU, hbB⟩
      rcases hcov hxU with hxA | hxB
      · have hUA : U ⊆ A := sInter_subset_of_mem ⟨hAo, hxA⟩
        exact ⟨b, hbU, hUA hbU, hbB⟩
      · have hUB : U ⊆ B := sInter_subset_of_mem ⟨hBo, hxB⟩
        exact ⟨a, haU, haA, hUB haU⟩
    exact ⟨U, ⟨hUo, hxU, ⟨x, hxU⟩, hUc⟩, hUsub.trans hWs⟩
  · rintro ⟨U, ⟨hUo, hxU, -⟩, hUs⟩
    exact mem_nhds_iff.mpr ⟨U, hUs, hUo, hxU⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SequentiallyDiscretePSpace
section _Consolidated_002

/-!
# Sequentially discrete radial and linearly ordered spaces are P-spaces

A space is *sequentially discrete* if every convergent sequence is eventually equal to its limit.
In a radial space, and in a linearly ordered space, closure points are reached along well-ordered
or monotone families, and a family of countable cofinality yields a sequence. So in a
sequentially discrete space of either kind, countably many neighbourhoods of a point have a
common neighbourhood inside them.

## Main results

* `SequentiallyDiscreteSpace.pSpace_of_radialSpace`: a radial sequentially discrete space is a
  P-space.
* `SequentiallyDiscreteSpace.pSpace_of_orderTopology`: a sequentially discrete linearly ordered
  space is a P-space.
* `SequentiallyDiscreteSpace.zeroDimensionalSpace_of_orderTopology`,
  `SequentiallyDiscreteSpace.totallySeparatedSpace_of_orderTopology`: such a linearly ordered
  space is zero-dimensional and totally separated.

Conversely a `T₁` P-space is sequentially discrete (`PSpace.sequentiallyDiscreteSpace`), so for
radial spaces and for linearly ordered spaces the two properties coincide.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SequentiallyDiscreteSpace

/-! ### Radial spaces -/

/-- A radial sequentially discrete space is a P-space.

Let `x` lie in a countable intersection `s` of open sets and in the closure of the complement of
`s`. A well-ordered subset `S` of the complement converges to `x`, so each of the open sets
contains a final segment of `S`. If these final segments have a common point, it lies in `s`.
Otherwise their starting points are cofinal in `S`, and a sequence of them converges to `x`. -/
theorem pSpace_of_radialSpace [SequentiallyDiscreteSpace X] [RadialSpace X] : PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxs
    rw [mem_compl_iff, not_not] at hxs
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out _ x hx
    have h1 : ∀ U ∈ T, ∃ a : S, ∀ b ≥ a, (b : X) ∈ U := fun U hU ↦
      eventually_atTop.1 (hS.eventually ((hTo U hU).mem_nhds (hxs U hU)))
    choose! a ha using h1
    by_cases hb : ∃ b : S, ∀ U ∈ T, a U ≤ b
    · obtain ⟨b, hb⟩ := hb
      exact hSA b.property fun U hU ↦ ha U hU b (hb U hU)
    · push Not at hb
      let C : Set S := a '' T
      have : Countable C := (hTc.image a).to_subtype
      have : Nonempty C := by
        obtain ⟨U, hU, -⟩ := hb (Classical.arbitrary S)
        exact ⟨⟨a U, mem_image_of_mem a hU⟩⟩
      have hincl : Tendsto (Subtype.val : C → S) atTop atTop :=
        tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ h) fun b ↦ by
          obtain ⟨U, hU, hbU⟩ := hb b
          exact ⟨⟨a U, mem_image_of_mem a hU⟩, hbU.le⟩
      obtain ⟨u, hu⟩ := (atTop : Filter C).exists_seq_tendsto
      obtain ⟨n, hn⟩ :=
        (eventually_eq_of_tendsto _ x (hS.comp (hincl.comp hu))).exists
      have hn' : ((u n : S) : X) = x := hn
      exact hSA (u n).val.property (hn' ▸ hxs)

/-! ### Linearly ordered spaces -/

/-- In a sequentially discrete linearly ordered space, a countable intersection of left
neighbourhoods of a point is a left neighbourhood. Otherwise the left endpoints of intervals
inside them would give a monotone sequence converging to the point from below. -/
private theorem iInter_mem_nhdsLE [LinearOrder X] [OrderTopology X] [SequentiallyDiscreteSpace X]
    {f : ℕ → Set X} {x : X} (hf : ∀ n, f n ∈ 𝓝[≤] x) : ⋂ n, f n ∈ 𝓝[≤] x := by
  by_cases hx : ∃ l, l < x
  · obtain ⟨l₀, hl₀⟩ := hx
    have h1 : ∀ n, ∃ l, l < x ∧ Ioc l x ⊆ f n := fun n ↦ by
      obtain ⟨l, hl, h⟩ := (mem_nhdsLE_iff_exists_Ioc_subset' hl₀).1 (hf n)
      exact ⟨l, hl, h⟩
    choose l hlx hl using h1
    let m : ℕ → X := fun n ↦ Nat.rec (l 0) (fun k y ↦ max y (l (k + 1))) n
    have hmx : ∀ n, m n < x := fun n ↦ by
      induction n with
      | zero => exact hlx 0
      | succ k ih => exact max_lt ih (hlx (k + 1))
    have hlm : ∀ n, l n ≤ m n := fun n ↦ by
      cases n with
      | zero => exact le_rfl
      | succ k => exact le_max_right _ _
    have hmono : Monotone m := monotone_nat_of_le_succ fun n ↦ le_max_left _ _
    obtain ⟨a, hax, ha⟩ : ∃ a < x, ∀ n, l n ≤ a := by
      by_contra! hcon
      have hlub : IsLUB (range m) x := by
        refine ⟨?_, fun b hb ↦ ?_⟩
        · rintro _ ⟨n, rfl⟩
          exact (hmx n).le
        · by_contra hbx
          obtain ⟨n, hn⟩ := hcon b (not_le.1 hbx)
          exact (hn.trans_le (hlm n)).not_ge (hb ⟨n, rfl⟩)
      obtain ⟨n, hn⟩ :=
        (eventually_eq_of_tendsto _ x (tendsto_atTop_isLUB hmono hlub)).exists
      exact (hmx n).ne hn
    exact mem_of_superset (Ioc_mem_nhdsLE hax) fun y hy ↦
      mem_iInter.2 fun n ↦ hl n ⟨(ha n).trans_lt hy.1, hy.2⟩
  · refine mem_of_superset self_mem_nhdsWithin fun y hy ↦ mem_iInter.2 fun n ↦ ?_
    have hyx : y = x := le_antisymm hy (not_lt.1 fun h ↦ hx ⟨y, h⟩)
    exact hyx ▸ mem_of_mem_nhdsWithin (le_refl x) (hf n)

/-- A sequentially discrete linearly ordered space is a P-space: no point is the limit of a
strictly monotone sequence, so countably many neighbourhoods of a point contain a common
interval around it. -/
theorem pSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨f, hfo, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hs
    refine isOpen_iff_mem_nhds.2 fun x hx ↦ ?_
    have h : ∀ n, f n ∈ 𝓝 x := fun n ↦ (hfo n).mem_nhds (mem_iInter.1 hx n)
    have : SequentiallyDiscreteSpace Xᵒᵈ := inferInstanceAs (SequentiallyDiscreteSpace X)
    rw [← nhdsLE_sup_nhdsGE x]
    exact ⟨iInter_mem_nhdsLE fun n ↦ nhdsWithin_le_nhds (h n),
      iInter_mem_nhdsLE (X := Xᵒᵈ) (x := OrderDual.toDual x) fun n ↦ nhdsWithin_le_nhds (h n)⟩

/-- A sequentially discrete linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : ZeroDimensionalSpace X :=
  have := pSpace_of_orderTopology (X := X)
  PSpace.zeroDimensionalSpace

/-- A sequentially discrete linearly ordered space is totally separated. -/
theorem totallySeparatedSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : TotallySeparatedSpace X :=
  have := pSpace_of_orderTopology (X := X)
  PSpace.totallySeparatedSpace

end SequentiallyDiscreteSpace

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.UltrafilterCardinalities
section _Consolidated_003

/-!
# Cardinalities of ultrafilter spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set Filter
namespace TopologyByExample.UltrafilterCardinalities

/-- The ultrafilters on the natural numbers have cardinality two to the continuum. -/
theorem stoneCech : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

/-- The strong ultrafilter carrier lists precisely the principal and free ultrafilters. -/
theorem strong : #StrongUltrafilter = 2 ^ 𝔠 := by
  let f : StrongUltrafilter → Ultrafilter ℕ := Sum.elim pure Subtype.val
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      cases x with
      | inl n =>
        cases y with
        | inl m => exact congrArg Sum.inl (Ultrafilter.pure_injective h)
        | inr u =>
          have hu := u.property ((finite_singleton n).compl_mem_cofinite)
          change pure n = u.val at h
          rw [← h] at hu
          simp at hu
      | inr u =>
        cases y with
        | inl n =>
          have hu := u.property ((finite_singleton n).compl_mem_cofinite)
          change u.val = pure n at h
          rw [h] at hu
          simp at hu
        | inr v => exact congrArg Sum.inr (Subtype.ext h)
    · intro u
      rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
      · exact ⟨Sum.inr ⟨u, hu⟩, rfl⟩
      · exact ⟨Sum.inl n, rfl⟩
  exact (mk_congr (Equiv.ofBijective f hf)).trans stoneCech

/-- The Stone–Čech compactification of the naturals is larger than continuum. -/
theorem stoneCech_not_continuum : ¬ CardinalityContinuum (Ultrafilter ℕ) := by
  unfold CardinalityContinuum
  rw [stoneCech]
  exact (cantor 𝔠).ne'

/-- The strong ultrafilter space is larger than continuum. -/
theorem strong_not_continuum : ¬ CardinalityContinuum StrongUltrafilter := by
  unfold CardinalityContinuum
  rw [strong]
  exact (cantor 𝔠).ne'

/-- The Stone–Čech compactification of the naturals is not smaller than continuum. -/
theorem stoneCech_not_less : ¬ CardinalityLessThanContinuum (Ultrafilter ℕ) := by
  unfold CardinalityLessThanContinuum
  rw [stoneCech]
  exact (cantor 𝔠).le.not_gt

/-- The strong ultrafilter space is not smaller than continuum. -/
theorem strong_not_less : ¬ CardinalityLessThanContinuum StrongUltrafilter := by
  unfold CardinalityLessThanContinuum
  rw [strong]
  exact (cantor 𝔠).le.not_gt

/-- Katětov's specified subspace has continuum cardinality. -/
theorem katetov (v : Ultrafilter ℕ) (hv : (v : Filter ℕ) ≤ cofinite) :
    CardinalityContinuum (KatetovSubspace v) := by
  unfold CardinalityContinuum
  apply le_antisymm
  · let f : ℕ ⊕ {r : ℝ // Irrational r} → KatetovSubspace v :=
      Sum.elim (KatetovSubspace.nat v)
        (fun r => ⟨KatetovSubspace.point v r, Or.inr ⟨r, r.property, rfl⟩⟩)
    have hf : Function.Surjective f := by
      intro x
      rcases KatetovSubspace.mem_katetovSet.1 x.property with ⟨n, hn⟩ | ⟨r, hr, hx⟩
      · exact ⟨Sum.inl n, Subtype.ext hn.symm⟩
      · exact ⟨Sum.inr ⟨r, hr⟩, Subtype.ext hx⟩
    calc
      #(KatetovSubspace v) ≤ #(ℕ ⊕ {r : ℝ // Irrational r}) := mk_le_of_surjective hf
      _ = 𝔠 := by
        rw [mk_sum, lift_id, lift_id, mk_nat]
        change ℵ₀ + #{r : ℝ | Irrational r} = 𝔠
        rw [KatetovSubspace.mk_irrational, add_comm]
        exact add_eq_left aleph0_le_continuum aleph0_le_continuum
  · obtain ⟨s, _, _, hs⟩ := KatetovSubspace.exists_closed_discrete_continuum_le hv
    exact hs.trans (mk_set_le s)

end TopologyByExample.UltrafilterCardinalities

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableSupportCoarse
section _Consolidated_004

/-!
# A countably compact irreducible space with finite compact sets

Let `D` be a set of cardinality `𝔠`. Choose a cluster point of every sequence in `βD`, and close
the principal ultrafilters under this choice: the result `S` is a countably compact subspace of
`βD` of cardinality `𝔠`. An infinite compact subset of `βD` has at least `2 ^ 𝔠` points, so
every compact subset of `S` is finite. Each point of `S` contains a countable subset of `D`.

Now coarsen the topology of `S`: the closed sets are `S` and the old closed sets all of whose
points contain one fixed countable subset of `D`. The new space is `T₁` and countably compact.
Every countable set lies in such a closed slice, on which the two topologies agree, so compact
sets are still finite; hence compact subsets of the square are finite and closed. Any two
nonempty open sets meet, because two slices do not cover the principal ultrafilters, so the
whole space is irreducible without a generic point and the space is not sober.

The cardinality argument for compact subsets of `βD` follows the one for `βℕ` in
`TopologyByExample.BetaNatClusterClosure`.

This settles TBE-OP-10479 positively.

The declarations are in the namespace `TopologyByExample.CountableSupportCoarse`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Cardinal

namespace TopologyByExample.CountableSupportCoarse

/-- An infinite compact subset of `βD` has at least as many points as `βℕ`. -/
theorem mk_ultrafilter_le_of_isCompact {D : Type} {K : Set (Ultrafilter D)} (hK : IsCompact K)
    (hinf : K.Infinite) : #(Ultrafilter ℕ) ≤ #K := by
  classical
  have : Infinite K := hinf.to_subtype
  obtain ⟨U, hUinf, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose W hWo hWU using fun n ↦ isOpen_induced_iff.1 (hUo n)
  choose x hx using fun n ↦ (hUinf n).nonempty
  have hxW : ∀ m n, m ≠ n → (x n : Ultrafilter D) ∉ W m := by
    intro m n hmn hm
    have h1 : x n ∈ U m := by rw [← hWU m]; exact hm
    exact (hUd hmn).ne_of_mem h1 (hx n) rfl
  choose s hs hsW using fun n ↦ ultrafilterBasis_is_basis.exists_subset_of_mem_open
    (show (x n : Ultrafilter D) ∈ W n by
      have := hx n; rw [← hWU n] at this; exact this) (hWo n)
  have hsn : ∀ n, ∃ a : Set D, s n = {u | a ∈ u} := fun n ↦ by
    obtain ⟨a, ha⟩ := hs n; exact ⟨a, ha.symm⟩
  choose a ha using hsn
  have hax : ∀ n, a n ∈ (x n : Ultrafilter D) := fun n ↦ by
    have := (hsW n).1; rw [ha n] at this; exact this
  have hnax : ∀ m n, m ≠ n → a m ∉ (x n : Ultrafilter D) := fun m n hmn h ↦
    hxW m n hmn ((hsW m).2 (by rw [ha m]; exact h))
  let t : ℕ → Set D := fun n ↦ a n \ ⋃ m ∈ Iio n, a m
  have htx : ∀ n, t n ∈ (x n : Ultrafilter D) := by
    intro n
    refine inter_mem (hax n) (Ultrafilter.compl_mem_iff_notMem.2 ?_)
    rw [Ultrafilter.finite_biUnion_mem_iff (finite_Iio n)]
    rintro ⟨m, hm, hmx⟩
    exact hnax m n (ne_of_lt hm) hmx
  have htd : ∀ m n, m ≠ n → Disjoint (t m) (t n) := by
    intro m n hmn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact disjoint_left.2 fun k hkm hkn ↦ hkn.2 (mem_biUnion h hkm.1)
    · exact disjoint_left.2 fun k hkm hkn ↦ hkm.2 (mem_biUnion h hkn.1)
  let T : Set ℕ → Set D := fun S ↦ ⋃ n ∈ S, t n
  have hT : ∀ S n, T S ∈ (x n : Ultrafilter D) ↔ n ∈ S := by
    intro S n
    refine ⟨fun h ↦ ?_, fun h ↦ mem_of_superset (htx n) (subset_biUnion_of_mem h)⟩
    by_contra hn
    have hdisj : Disjoint (T S) (t n) := by
      refine disjoint_iUnion₂_left.2 fun m hm ↦ htd m n ?_
      rintro rfl; exact hn hm
    exact (x n : Ultrafilter D).neBot.ne (empty_mem_iff_bot.1 (by
      simpa [hdisj.inter_eq] using inter_mem h (htx n)))
  have hlim : ∀ v : Ultrafilter ℕ, ∃ y ∈ K,
      ((v.map fun n ↦ (x n : Ultrafilter D) : Ultrafilter (Ultrafilter D)) :
        Filter (Ultrafilter D)) ≤ 𝓝 y := fun v ↦
    hK.ultrafilter_le_nhds _ (by
      rw [Ultrafilter.coe_map, le_principal_iff]
      exact mem_map.2 (univ_mem' fun n ↦ (x n).property))
  choose L hLK hL using hlim
  have hLmem : ∀ v S, S ∈ v → T S ∈ L v := by
    intro v S hS
    exact (ultrafilter_isClosed_basic (T S)).mem_of_tendsto (hL v)
      (mem_of_superset hS fun n hn ↦ (hT S n).2 hn)
  refine mk_le_of_injective (f := fun v ↦ (⟨L v, hLK v⟩ : K)) fun v w hvw ↦ ?_
  have hvw' : L v = L w := congrArg Subtype.val hvw
  by_contra hne
  obtain ⟨S, hSv, hSw⟩ : ∃ S, S ∈ v ∧ Sᶜ ∈ w := by
    by_contra hcon
    push Not at hcon
    exact hne (Ultrafilter.ext fun S ↦ ⟨fun h ↦ by
      by_contra h'; exact hcon S h (Ultrafilter.compl_mem_iff_notMem.2 h'), fun h ↦ by
      by_contra h'
      exact hcon Sᶜ (Ultrafilter.compl_mem_iff_notMem.2 h') (by simpa using h)⟩)
  have h1 := hLmem v S hSv
  have h2 := hLmem w Sᶜ hSw
  rw [hvw'] at h1
  have hdisj : Disjoint (T S) (T Sᶜ) := by
    refine disjoint_iUnion₂_left.2 fun m hm ↦ disjoint_iUnion₂_right.2 fun n hn ↦ htd m n ?_
    rintro rfl; exact hn hm
  exact (L w).neBot.ne (empty_mem_iff_bot.1 (by simpa [hdisj.inter_eq] using inter_mem h1 h2))

/-- The index set, of cardinality `𝔠`. -/
abbrev Base : Type := ℕ → Bool

/-- A chosen cluster point of every sequence in `βD`. -/
noncomputable def clu (s : ℕ → Ultrafilter Base) : Ultrafilter Base :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose

/-- The chosen point is a cluster point of the sequence. -/
theorem mapClusterPt_clu (s : ℕ → Ultrafilter Base) : MapClusterPt (clu s) atTop s :=
  (isCompact_univ (f := map s atTop) (le_principal_iff.2 univ_mem)).choose_spec.2

/-- Well-founded terms built from points of `D` by the countable operation `clu`. -/
inductive Term : Type
  /-- A principal ultrafilter. -/
  | base (d : Base) : Term
  /-- The chosen cluster point of a sequence of terms. -/
  | lim (s : ℕ → Term) : Term

/-- The value of a term in `βD`. -/
noncomputable def eval : Term → Ultrafilter Base
  | .base d => pure d
  | .lim s => clu fun n ↦ eval (s n)

/-- The labelled tree of a term. -/
def code : Term → List ℕ → Option (Option Base)
  | .base d, [] => some (some d)
  | .base _, _ :: _ => none
  | .lim _, [] => some none
  | .lim s, n :: l => code (s n) l

/-- A term is determined by its labelled tree. -/
theorem code_injective : Injective code := by
  intro t
  induction t with
  | base b =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp_all [code]
    | lim s' => have := congrFun h []; simp [code] at this
  | lim s ih =>
    intro t' h
    cases t' with
    | base b' => have := congrFun h []; simp [code] at this
    | lim s' =>
      congr 1
      funext n
      exact ih n (funext fun l ↦ congrFun h (n :: l))

/-- There are at most `𝔠` terms. -/
theorem mk_term_le : #Term ≤ 𝔠 := by
  refine (mk_le_of_injective code_injective).trans_eq ?_
  rw [← power_def, mk_list_eq_aleph0, mk_option, mk_option]
  have h2 : #Base = 𝔠 := by simp
  rw [h2, add_one_of_aleph0_le aleph0_le_continuum, add_one_of_aleph0_le aleph0_le_continuum,
    continuum_power_aleph0]

/-- Every term contains a countable subset of `D`. -/
theorem exists_support (t : Term) : ∃ A : Set Base, A.Countable ∧ A ∈ eval t := by
  induction t with
  | base d => exact ⟨{d}, countable_singleton d, Ultrafilter.mem_pure.mpr rfl⟩
  | lim s ih =>
    choose A hA hAs using ih
    refine ⟨⋃ n, A n, countable_iUnion hA, ?_⟩
    have hcl : IsClosed {u : Ultrafilter Base | (⋃ n, A n) ∈ u} := ultrafilter_isClosed_basic _
    have hmem := (mapClusterPt_clu fun n ↦ eval (s n)).mem_closure_of_mem _
      (range_mem_map : range (fun n ↦ eval (s n)) ∈ map (fun n ↦ eval (s n)) atTop)
    refine hcl.closure_subset_iff.mpr ?_ hmem
    rintro _ ⟨n, rfl⟩
    exact mem_of_superset (hAs n) (subset_iUnion A n)

/-- The cluster closure of the principal ultrafilters. -/
abbrev Space : Type := range eval

/-- The cluster closure is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Space := by
  refine isCountablyCompact_univ_iff.1 (isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_)
  choose τ hτ using fun n ↦ (x n).property
  refine ⟨⟨eval (.lim τ), mem_range_self _⟩, mem_univ _, ?_⟩
  refine Topology.IsInducing.subtypeVal.mapClusterPt_iff.1 ?_
  have : (Subtype.val ∘ x) = fun n ↦ eval (τ n) := funext fun n ↦ (hτ n).symm
  change MapClusterPt (clu fun n ↦ eval (τ n)) atTop (Subtype.val ∘ x)
  rw [this]
  exact mapClusterPt_clu _

/-- The cluster closure has at most `𝔠` points. -/
theorem mk_space_le : #Space ≤ 𝔠 := (mk_range_le).trans mk_term_le

/-- Every compact subset of the cluster closure is finite. -/
theorem finite_of_isCompact {s : Set Space} (hs : IsCompact s) : s.Finite := by
  by_contra hinf
  have hK : IsCompact (Subtype.val '' s : Set (Ultrafilter Base)) :=
    hs.image continuous_subtypeVal
  have hKinf : (Subtype.val '' s : Set (Ultrafilter Base)).Infinite :=
    Set.Infinite.image Subtype.val_injective.injOn hinf
  have h1 := mk_ultrafilter_le_of_isCompact hK hKinf
  have h2 : #(Subtype.val '' s : Set (Ultrafilter Base)) ≤ 𝔠 :=
    (mk_image_le.trans (mk_set_le s)).trans mk_space_le
  have h3 := h1.trans h2
  rw [UltrafilterCardinalities.stoneCech] at h3
  exact (cantor 𝔠).not_ge h3

/-- The principal ultrafilter at a point of `D`, as a point of the cluster closure. -/
noncomputable def pt (d : Base) : Space := ⟨eval (.base d), mem_range_self _⟩

/-- Every point of the cluster closure contains a countable subset of `D`. -/
theorem exists_support' (p : Space) : ∃ A : Set Base, A.Countable ∧ A ∈ p.val := by
  obtain ⟨t, ht⟩ := p.property
  rw [← ht]
  exact exists_support t

/-- A set is small when all its points contain one countable subset of `D`. -/
def Small (F : Set Space) : Prop :=
  ∃ A : Set Base, A.Countable ∧ ∀ p ∈ F, A ∈ p.val

/-- Subsets of small sets are small. -/
theorem Small.mono {F G : Set Space} (hG : Small G) (h : F ⊆ G) : Small F := by
  obtain ⟨A, hA, hAG⟩ := hG
  exact ⟨A, hA, fun p hp ↦ hAG p (h hp)⟩

/-- Unions of two small sets are small. -/
theorem Small.union {F G : Set Space} (hF : Small F) (hG : Small G) : Small (F ∪ G) := by
  obtain ⟨A, hA, hAF⟩ := hF
  obtain ⟨B, hB, hBG⟩ := hG
  refine ⟨A ∪ B, hA.union hB, fun p hp ↦ ?_⟩
  rcases hp with hp | hp
  · exact mem_of_superset (hAF p hp) subset_union_left
  · exact mem_of_superset (hBG p hp) subset_union_right

/-- The whole space is not small. -/
theorem not_small_univ : ¬ Small (Set.univ : Set Space) := by
  rintro ⟨A, hA, hAu⟩
  have : Uncountable Base :=
    aleph0_lt_mk_iff.mp (by rw [show #Base = 𝔠 by simp]; exact aleph0_lt_continuum)
  obtain ⟨d, hd⟩ : ∃ d, d ∉ A := by
    by_contra h
    push Not at h
    exact not_countable_univ (hA.mono fun d _ ↦ h d)
  exact hd (Ultrafilter.mem_pure.mp (hAu (pt d) (mem_univ _)))

/-- The closed sets of the coarse topology. -/
def CoarseClosed (F : Set Space) : Prop := F = Set.univ ∨ (IsClosed F ∧ Small F)

/-- The coarse topology: closed sets are the whole space and the small closed sets. -/
noncomputable abbrev coarse : TopologicalSpace Space :=
  TopologicalSpace.ofClosed {F | CoarseClosed F} (Or.inr ⟨isClosed_empty, ∅, countable_empty,
    fun _ h ↦ h.elim⟩)
    (fun A hA ↦ by
      by_cases h : ∀ F ∈ A, F = Set.univ
      · left
        exact sInter_eq_univ.mpr h
      · push Not at h
        obtain ⟨F, hFA, hF⟩ := h
        have hFs : Small F := ((hA hFA).resolve_left hF).right
        exact Or.inr ⟨isClosed_sInter fun G hG ↦ by
          rcases hA hG with h | h
          · rw [h]; exact isClosed_univ
          · exact h.left, hFs.mono (sInter_subset_of_mem hFA)⟩)
    (fun F hF G hG ↦ by
      rcases hF with rfl | hF
      · exact Or.inl (univ_union G)
      rcases hG with rfl | hG
      · exact Or.inl (union_univ _)
      exact Or.inr ⟨hF.left.union hG.left, hF.right.union hG.right⟩)

/-- Closed sets of the coarse topology. -/
theorem isClosed_coarse_iff {F : Set Space} : IsClosed[coarse] F ↔ CoarseClosed F := by
  rw [← @isOpen_compl_iff Space F coarse]
  change Fᶜᶜ ∈ {F | CoarseClosed F} ↔ _
  rw [compl_compl]
  rfl

/-- The coarse topology is coarser than the subspace topology. -/
theorem le_coarse : (inferInstance : TopologicalSpace Space) ≤ coarse := by
  rw [TopologicalSpace.le_def]
  intro U hU
  rw [← isClosed_compl_iff]
  rw [← @isClosed_compl_iff Space coarse U, isClosed_coarse_iff] at hU
  rcases hU with h | h
  · rw [h]; exact isClosed_univ
  · exact h.left

/-- The coarse topology is `T₁`. -/
theorem t1Space_coarse : @T1Space Space coarse := by
  refine @T1Space.mk Space coarse fun p ↦ isClosed_coarse_iff.mpr (Or.inr ⟨isClosed_singleton, ?_⟩)
  obtain ⟨A, hA, hAp⟩ := exists_support' p
  exact ⟨A, hA, fun q hq ↦ (mem_singleton_iff.mp hq) ▸ hAp⟩

/-- The coarse topology is countably compact. -/
theorem countablyCompactSpace_coarse : @CountablyCompactSpace Space coarse := by
  have := countablyCompactSpace
  have h := @IsCountablyCompact.image Space Space _ coarse _
    (CountablyCompactSpace.isCountablyCompact_univ (E := Space)) id (continuous_id_of_le le_coarse)
  rw [image_id] at h
  exact @CountablyCompactSpace.mk Space coarse h

/-- A countable set lies in a small closed set. -/
theorem exists_slice {E : Set Space} (hE : E.Countable) :
    ∃ F : Set Space, E ⊆ F ∧ IsClosed F ∧ Small F := by
  choose A hA hAp using exists_support'
  let B : Set Base := ⋃ p ∈ E, A p
  have hB : B.Countable := hE.biUnion fun p _ ↦ hA p
  refine ⟨{p | B ∈ p.val}, fun p hp ↦ mem_of_superset (hAp p) (subset_biUnion_of_mem hp),
    (ultrafilter_isClosed_basic B).preimage continuous_subtypeVal, B, hB, fun p hp ↦ hp⟩

/-- Every compact subset of the coarse topology is finite. -/
theorem finite_of_isCompact_coarse {K : Set Space} (hK : @IsCompact Space coarse K) : K.Finite := by
  by_contra hinf
  obtain ⟨E, hEK, hEinf, hEc⟩ : ∃ E ⊆ K, E.Infinite ∧ E.Countable := by
    let e := Set.Infinite.natEmbedding K hinf
    obtain ⟨f, hf⟩ : ∃ f : ℕ → K, Injective f := ⟨e, e.injective⟩
    refine ⟨range (Subtype.val ∘ f), range_subset_iff.mpr fun n ↦ (f n).property,
      infinite_range_of_injective (Subtype.val_injective.comp hf), countable_range _⟩
  obtain ⟨F, hEF, hFc, hFs⟩ := exists_slice hEc
  have hFc' : IsClosed[coarse] F := isClosed_coarse_iff.mpr (Or.inr ⟨hFc, hFs⟩)
  have hKF : @IsCompact Space coarse (K ∩ F) := @IsCompact.inter_right Space coarse _ _ hK hFc'
  have hKF' : IsCompact (K ∩ F) := by
    rw [@isCompact_iff_ultrafilter_le_nhds Space coarse] at hKF
    rw [isCompact_iff_ultrafilter_le_nhds]
    intro 𝓤 h𝓤
    obtain ⟨x, hx, hx𝓤⟩ := hKF 𝓤 h𝓤
    refine ⟨x, hx, fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hVo, hxV⟩ := _root_.mem_nhds_iff.mp hU
    have hcl : IsClosed[coarse] (F \ V) :=
      isClosed_coarse_iff.mpr (Or.inr ⟨hFc.sdiff hVo, hFs.mono sdiff_subset⟩)
    have hmem : (F \ V)ᶜ ∈ @nhds Space coarse x :=
      @IsOpen.mem_nhds Space coarse _ _ (@IsClosed.isOpen_compl Space coarse _ hcl)
        fun h ↦ h.right hxV
    have h1 : (F \ V)ᶜ ∈ 𝓤 := hx𝓤 hmem
    have h2 : F ∈ 𝓤 := mem_of_superset (le_principal_iff.mp h𝓤) inter_subset_right
    refine mem_of_superset (inter_mem h1 h2) fun y ⟨hy1, hy2⟩ ↦ hVU ?_
    by_contra hyV
    exact hy1 ⟨hy2, hyV⟩
  exact hEinf ((finite_of_isCompact hKF').subset fun y hy ↦ ⟨hEK hy, hEF hy⟩)

/-- The square of the coarse topology has closed compact sets. -/
theorem kcSquare_coarse : @KCSquare Space coarse := by
  let _ : TopologicalSpace Space := coarse
  have : T1Space Space := t1Space_coarse
  refine ⟨⟨fun C hC ↦ ?_⟩⟩
  have h1 := finite_of_isCompact_coarse (hC.image continuous_fst)
  have h2 := finite_of_isCompact_coarse (hC.image continuous_snd)
  exact ((h1.prod h2).subset fun z hz ↦ ⟨mem_image_of_mem _ hz, mem_image_of_mem _ hz⟩).isClosed

/-- The coarse topology is not sober. -/
theorem not_soberSpace_coarse : ¬ @SoberSpace Space coarse := by
  let _ : TopologicalSpace Space := coarse
  have : T1Space Space := t1Space_coarse
  intro h
  have hirr : IsIrreducible (Set.univ : Set Space) := by
    refine ⟨⟨pt (fun _ ↦ true), mem_univ _⟩, fun U V hU hV ⟨u, _, hu⟩ ⟨v, _, hv⟩ ↦ ?_⟩
    have hU' := isClosed_coarse_iff.mp hU.isClosed_compl
    have hV' := isClosed_coarse_iff.mp hV.isClosed_compl
    have hUs : Small Uᶜ := (hU'.resolve_left fun h ↦ (h ▸ mem_univ u : u ∈ Uᶜ) hu).right
    have hVs : Small Vᶜ := (hV'.resolve_left fun h ↦ (h ▸ mem_univ v : v ∈ Vᶜ) hv).right
    by_contra hne
    apply not_small_univ
    refine (hUs.union hVs).mono fun w _ ↦ ?_
    by_contra hw
    simp only [mem_union, mem_compl_iff, not_or, not_not] at hw
    exact hne ⟨w, mem_univ w, hw.left, hw.right⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  have hcl : closure ({x} : Set Space) = {x} := isClosed_singleton.closure_eq
  rw [isGenericPoint_def, hcl] at hx
  have h1 : pt (fun _ ↦ true) = x := by rw [← mem_singleton_iff, hx]; exact mem_univ _
  have h2 : pt (fun _ ↦ false) = x := by rw [← mem_singleton_iff, hx]; exact mem_univ _
  have h3 := congrArg Subtype.val (h1.trans h2.symm)
  have h4 : ({fun _ ↦ true} : Set Base) ∈ (pt fun _ ↦ false).val := by
    rw [← h3]
    exact Ultrafilter.mem_pure.mpr rfl
  have h5 := Ultrafilter.mem_pure.mp h4
  exact Bool.noConfusion (congrFun (mem_singleton_iff.mp h5) 0)

end TopologyByExample.CountableSupportCoarse

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.UltrafilterIncidenceConvergence
section _Consolidated_005

/-!
# Failure of the compact-open group condition for incidence extensions

Take the filter of nonempty open sets, restricted to the core. For any
nonempty open set U and any fixed group element x, a typical parameter a
satisfies ax ∈ U. Indeed, ax is a left translate of a by a conjugate of x,
and there are only finitely many such conjugates.

Since the compact sets are finite, this proves that the left translations
converge to every translation in the compact-open topology. Continuity of
composition and inversion would make the constant identity map converge
to a nonidentity homeomorphism, contradicting the T₁ property.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

private abbrev onCore (a : M.G) := M.coreW I (M.pt a)

private noncomputable def translation (a : M.G) : M.W I ≃ₜ M.W I :=
  M.liftW I (M.leftY a) (Equiv.refl I)

private theorem translation_core (a x : M.G) :
    M.translation I a (M.onCore I x) = M.onCore I (a * x) :=
  M.liftW_core I _ _ _

private def coreFilter : Filter M.G where
  sets := {s | ∃ U : Set (M.W I), IsOpen U ∧ U.Nonempty ∧ M.onCore I ⁻¹' U ⊆ s}
  univ_sets := ⟨univ, isOpen_univ, ⟨M.onCore I 1, trivial⟩, subset_univ _⟩
  sets_of_superset := by
    rintro _ _ ⟨U, hU, hne, hs⟩ hst
    exact ⟨U, hU, hne, hs.trans hst⟩
  inter_sets := by
    rintro _ _ ⟨U, hU, ⟨x, hx⟩, hs⟩ ⟨V, hV, ⟨y, hy⟩, ht⟩
    obtain ⟨z, _, hz⟩ := (M.hyperconnectedW I).isPreirreducible_univ U V hU hV
      ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
    exact ⟨U ∩ V, hU.inter hV, ⟨z, hz⟩, inter_subset_inter hs ht⟩

private theorem coreFilter_neBot : (M.coreFilter I).NeBot := by
  rw [neBot_iff, Ne, ← empty_mem_iff_bot]
  rintro ⟨U, hu, ⟨x, hx⟩, hs⟩
  obtain ⟨_, _, h, y, rfl⟩ := (M.hyperconnectedW I).isPreirreducible_univ
    U _ hu (M.coreW_open I) ⟨x, trivial, hx⟩
    ⟨_, trivial, mem_range_self (M.pt 1)⟩
  exact hs (a := (M.old y).val) h

private theorem eventually_core {U : Set (M.W I)} (hu : IsOpen U) (hne : U.Nonempty) (x : M.G) :
    ∀ᶠ a in M.coreFilter I, M.onCore I (a * x) ∈ U := by
  let C := range (fun g : M.G ↦ g⁻¹ * x * g)
  have h : ∀ᶠ a in M.coreFilter I, ∀ c ∈ C, M.translation I c (M.onCore I a) ∈ U := by
    apply (eventually_all_finite (M.fc x)).mpr
    intro c _
    exact ⟨M.translation I c ⁻¹' U, hu.preimage (M.translation I c).continuous,
      hne.preimage (M.translation I c).surjective, Subset.rfl⟩
  filter_upwards [h] with a ha
  have hc : a * x * a⁻¹ ∈ C := ⟨a⁻¹, by simp⟩
  simpa [M.translation_core] using ha _ hc


private theorem translation_tendsto (b : M.G) :
    let : TopologicalSpace (M.W I ≃ₜ M.W I) := compactOpenHomeoTopology (M.W I)
    Tendsto (M.translation I) (M.coreFilter I) (𝓝 (M.translation I b)) := by
  rw [nhds_induced, tendsto_comap_iff]
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hu hmap
  change ∀ᶠ a in M.coreFilter I, ∀ z ∈ K, M.translation I a z ∈ U
  apply (eventually_all_finite (M.compactW I hK)).mpr
  intro z hz
  rcases M.casesW I z with ⟨x, rfl⟩ | ⟨i, rfl⟩
  · have hm : M.translation I b (M.coreW I x) ∈ U := hmap hz
    change ∀ᶠ a in M.coreFilter I, M.translation I a (M.onCore I (M.old x).val) ∈ U
    simp_rw [M.translation_core]
    exact M.eventually_core I hu ⟨_, hm⟩ _
  · have hm : M.translation I b (M.extraW I i) ∈ U := hmap hz
    exact Eventually.of_forall fun _ ↦ by simpa [translation] using hm

/-- The translations alone obstruct continuity of the compact-open group operations. -/
public theorem notCogW : ¬ CompactOpenHomeoGroup (M.W I) := by
  intro h
  let : TopologicalSpace (M.W I ≃ₜ M.W I) := compactOpenHomeoTopology (M.W I)
  have : T1Space (M.W I ≃ₜ M.W I) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  have := M.coreFilter_neBot I
  obtain ⟨b, hb⟩ := exists_ne (1 : M.G)
  have ht := (h.continuous_comp.tendsto _).comp ((M.translation_tendsto I b).prodMk_nhds
    ((h.continuous_symm.tendsto _).comp (M.translation_tendsto I 1)))
  have he : Homeomorph.refl _ = (M.translation I b).trans (M.translation I 1).symm := by
    apply (tendsto_const_nhds_iff (l := M.coreFilter I)).mp
    simpa [Function.comp_def] using ht
  have he' : M.translation I 1 (M.onCore I 1) = M.translation I b (M.onCore I 1) := by
    apply (M.translation I 1).eq_symm_apply.mp
    exact congrArg (fun e : M.W I ≃ₜ M.W I ↦ e (M.onCore I 1)) he
  rw [M.translation_core, M.translation_core, mul_one, mul_one] at he'
  exact hb (congrArg (fun y ↦ (M.old y).val) (M.coreW_inj I he'.symm))

end TopologyByExample.Spaces.Incidence.Model

end _Consolidated_005
