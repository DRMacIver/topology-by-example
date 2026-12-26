/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SmallCompact
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A small countably compact, nearly metacompact space which is not compact

Let `Z` be a compact Hausdorff space of size `ℵ₁` with a point `z`, a dense set `E` and a family of
`ℵ₁` neighbourhoods of `z` that is point-finite on `E`. In the product of `ω₁ + 1` and `Z` we
declare the set `ω₁ × {z}` to be closed. The result is a countably compact Hausdorff space of size
`ℵ₁` which is not compact, and every open cover has an open refinement that is point-finite on the
dense set `(ω₁ + 1) × E`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.NearlyMetacompact

variable {Z : Type} [TopologicalSpace Z]

/-- The product of `ω₁ + 1` and `Z`, with a finer topology that depends on a point `z`. -/
@[expose, nolint unusedArguments] def Space (_ : Z) : Type := OnePoint OmegaOne × Z

/-- The set that is declared closed. -/
@[expose] def edge (z : Z) : Set (OnePoint OmegaOne × Z) := {x | x.1 ≠ OnePoint.infty ∧ x.2 = z}

/-- The topology: the points outside the edge have neighbourhoods that miss the edge. -/
@[expose, reducible] def topo (z : Z) : TopologicalSpace (OnePoint OmegaOne × Z) where
  IsOpen U := ∀ x ∈ U, (x ∈ edge z → U ∈ 𝓝 x) ∧ (U ∪ edge z ∈ 𝓝 x)
  isOpen_univ _ _ := ⟨fun _ => univ_mem, by simp⟩
  isOpen_inter U V hU hV x hx := by
    refine ⟨fun h => inter_mem ((hU x hx.1).1 h) ((hV x hx.2).1 h), ?_⟩
    rw [inter_union_distrib_right]
    exact inter_mem (hU x hx.1).2 (hV x hx.2).2
  isOpen_sUnion 𝒰 h𝒰 x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    have hsub : U ⊆ ⋃₀ 𝒰 := subset_sUnion_of_mem hU
    exact ⟨fun h => mem_of_superset ((h𝒰 U hU x hxU).1 h) hsub,
      mem_of_superset (h𝒰 U hU x hxU).2 (union_subset_union_left _ hsub)⟩

instance (z : Z) : TopologicalSpace (Space z) := topo z

/-- The identity map to the product. -/
@[expose] def toProd (z : Z) : Space z → OnePoint OmegaOne × Z := id

theorem isOpen_iff {z : Z} {U : Set (Space z)} : IsOpen U ↔ ∀ x : OnePoint OmegaOne × Z,
    x ∈ (U : Set (OnePoint OmegaOne × Z)) →
      (x ∈ edge z → (U : Set (OnePoint OmegaOne × Z)) ∈ 𝓝 x) ∧
        ((U : Set (OnePoint OmegaOne × Z)) ∪ edge z ∈ 𝓝 x) := Iff.rfl

theorem isOpen_of_isOpen {z : Z} {U : Set (OnePoint OmegaOne × Z)} (hU : IsOpen U) :
    IsOpen (toProd z ⁻¹' U) := fun _ hx =>
  ⟨fun _ => hU.mem_nhds hx, mem_of_superset (hU.mem_nhds hx) subset_union_left⟩

theorem isOpen_sdiff {z : Z} {U : Set (OnePoint OmegaOne × Z)} (hU : IsOpen U) :
    IsOpen (toProd z ⁻¹' (U \ edge z)) := fun x hx =>
  ⟨fun h => absurd h hx.2, by
    change (U \ edge z) ∪ edge z ∈ 𝓝 x
    rw [sdiff_union_self]
    exact mem_of_superset (hU.mem_nhds hx.1) subset_union_left⟩

theorem continuous_toProd (z : Z) : Continuous (toProd z) :=
  ⟨fun _ hU => isOpen_of_isOpen hU⟩

instance (z : Z) [T2Space Z] : T2Space (Space z) :=
  T2Space.of_injective_continuous (f := toProd z) (fun _ _ h => h) (continuous_toProd z)

theorem mem_nhds_edge {z : Z} {x : Space z} (hx : toProd z x ∈ edge z) {U : Set (Space z)}
    (hU : U ∈ 𝓝 x) : ∃ V ∈ 𝓝 (toProd z x), toProd z ⁻¹' V ⊆ U := by
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.1 hU
  exact ⟨O, (hO _ hxO).1 hx, hOU⟩

theorem mem_nhds_sdiff {z : Z} {x : Space z} {U : Set (Space z)}
    (hU : U ∈ 𝓝 x) : ∃ V ∈ 𝓝 (toProd z x), toProd z ⁻¹' (V \ edge z) ⊆ U := by
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.1 hU
  exact ⟨_, (hO _ hxO).2, fun y hy => hOU (hy.1.resolve_right hy.2)⟩

theorem not_compactSpace (z : Z) : ¬ CompactSpace (Space z) := by
  intro hc
  have hcl : IsClosed (toProd z ⁻¹' edge z) := by
    rw [← isOpen_compl_iff, ← preimage_compl, compl_eq_univ_sdiff]
    exact isOpen_sdiff isOpen_univ
  have h1 : IsCompact (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
    have := hcl.isCompact.image (continuous_fst.comp (continuous_toProd z))
    convert this using 1
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨((a : OnePoint OmegaOne), z), ⟨OnePoint.coe_ne_infty a, rfl⟩, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.1 hy.1
      exact ⟨a, ha⟩
  have h2 : OnePoint.infty ∈ range ((↑) : OmegaOne → OnePoint OmegaOne) :=
    h1.isClosed.closure_eq.subset (OnePoint.denseRange_coe OnePoint.infty)
  obtain ⟨a, ha⟩ := h2
  exact OnePoint.coe_ne_infty a ha

theorem countablyCompactSpace (z : Z) [CompactSpace Z] :
    CountablyCompactSpace (Space z) := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun u _ => ?_⟩
  by_cases hf : ∃ᶠ n in atTop, toProd z (u n) ∈ edge z
  · obtain ⟨φ, hφ, hu⟩ := extraction_of_frequently_atTop hf
    have hu' : ∀ n, ∃ a : OmegaOne, (a : OnePoint OmegaOne) = (toProd z (u (φ n))).1 := fun n =>
      OnePoint.ne_infty_iff_exists.1 (hu n).1
    choose a ha using hu'
    obtain ⟨b, -, hb⟩ := isCountablyCompact_iff_seq_clusterPt.1
      (CountablyCompactSpace.isCountablyCompact_univ (E := OmegaOne)) a
      (Eventually.of_forall fun _ => mem_univ _)
    let p : OmegaOne → Space z := fun a => ((a : OnePoint OmegaOne), z)
    have hp : Continuous p := by
      rw [continuous_iff_continuousAt]
      intro c U hU
      obtain ⟨V, hV, hVU⟩ := mem_nhds_edge (x := p c) ⟨OnePoint.coe_ne_infty c, rfl⟩ hU
      have h1 : Continuous fun a : OmegaOne => ((a : OnePoint OmegaOne), z) :=
        OnePoint.continuous_coe.prodMk continuous_const
      exact mem_of_superset (h1.continuousAt hV) fun a ha => hVU ha
    refine ⟨p b, mem_univ _, MapClusterPt.of_comp (φ := φ) hφ.tendsto_atTop ?_⟩
    have h2 : u ∘ φ = p ∘ a := funext fun n => Prod.ext (ha n).symm (hu n).2
    rw [h2]
    exact hb.continuousAt_comp hp.continuousAt
  · obtain ⟨x, -, hx⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
      (u := fun n => toProd z (u n)) (by simp)
    refine ⟨x, mem_univ _, mapClusterPt_iff_frequently.2 fun U hU => ?_⟩
    obtain ⟨V, hV, hVU⟩ := mem_nhds_sdiff hU
    exact ((hx.frequently hV).and_eventually (not_frequently.1 hf)).mono fun n hn => hVU hn

theorem dense {z : Z} {E : Set Z} (hE : Dense E) (hz : z ∉ E) :
    Dense (toProd z ⁻¹' (Set.univ ×ˢ E)) := by
  have hd : Dense ((Set.univ : Set (OnePoint OmegaOne)) ×ˢ E) := dense_univ.prod hE
  intro x
  rw [mem_closure_iff_nhds]
  intro U hU
  obtain ⟨V, hV, hVU⟩ := mem_nhds_sdiff hU
  obtain ⟨y, hyV, hy⟩ := mem_closure_iff_nhds.1 (hd (toProd z x)) V hV
  exact ⟨y, hVU ⟨hyV, fun h => hz (h.2 ▸ hy.2)⟩, hy⟩

theorem exists_refinement {z : Z} [CompactSpace Z] {E : Set Z} {N : OmegaOne → Set Z}
    (hN : ∀ ξ, IsOpen (N ξ) ∧ z ∈ N ξ) (hE : ∀ e ∈ E, {ξ | e ∈ N ξ}.Finite)
    {𝒰 : Set (Set (Space z))} (hO : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = Set.univ) :
    ∃ 𝒱 : Set (Set (Space z)), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = Set.univ ∧
      ∀ x ∈ toProd z ⁻¹' (Set.univ ×ˢ E), {V ∈ 𝒱 | x ∈ V}.Finite := by
  have h1 : ∀ x : Space z, ∃ U ∈ 𝒰, ∃ G : Set (OnePoint OmegaOne × Z), IsOpen G ∧
      toProd z x ∈ G ∧ toProd z ⁻¹' (G \ edge z) ⊆ U ∧
      (toProd z x ∈ edge z → toProd z ⁻¹' G ⊆ U) := by
    intro x
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 (hc.ge (mem_univ x))
    have hUn := (hO U hU).mem_nhds hxU
    by_cases hx : toProd z x ∈ edge z
    · obtain ⟨V, hV, hVU⟩ := mem_nhds_edge hx hUn
      obtain ⟨G, hGV, hG, hxG⟩ := mem_nhds_iff.1 hV
      have : toProd z ⁻¹' G ⊆ U := (preimage_mono hGV).trans hVU
      exact ⟨U, hU, G, hG, hxG, (preimage_mono sdiff_subset).trans this, fun _ => this⟩
    · obtain ⟨V, hV, hVU⟩ := mem_nhds_sdiff hUn
      obtain ⟨G, hGV, hG, hxG⟩ := mem_nhds_iff.1 hV
      exact ⟨U, hU, G, hG, hxG, (preimage_mono (sdiff_subset_sdiff_left hGV)).trans hVU,
        fun h => absurd h hx⟩
  choose U hU G hG hxG hGU hGe using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover G hG fun x _ => mem_iUnion.2 ⟨x, hxG x⟩
  let p : OmegaOne → Space z := fun a => ((a : OnePoint OmegaOne), z)
  have hp : ∀ a, toProd z (p a) ∈ edge z := fun a => ⟨OnePoint.coe_ne_infty a, rfl⟩
  let W : OmegaOne → Set (Space z) := fun a =>
    toProd z ⁻¹' (G (p a) ∩ Set.univ ×ˢ N a)
  let V : Space z → Set (Space z) := fun x => toProd z ⁻¹' (G x \ edge z)
  refine ⟨V '' t ∪ range W, ?_, ?_, ?_⟩
  · rintro _ (⟨x, -, rfl⟩ | ⟨a, rfl⟩)
    · exact ⟨isOpen_sdiff (hG x), U x, hU x, hGU x⟩
    · exact ⟨isOpen_of_isOpen ((hG _).inter (isOpen_univ.prod (hN a).1)), U (p a), hU _,
        fun y hy => hGe _ (hp a) hy.1⟩
  · refine eq_univ_of_forall fun x => ?_
    by_cases hx : toProd z x ∈ edge z
    · obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.1 hx.1
      have hxp : x = p a := Prod.ext ha.symm hx.2
      refine ⟨W a, Or.inr (mem_range_self a), ?_⟩
      rw [hxp]
      exact ⟨hxG _, mem_univ _, (hN a).2⟩
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ (toProd z x)))
      exact ⟨V y, Or.inl ⟨y, hy, rfl⟩, hxy, hx⟩
  · intro x hx
    refine ((t.finite_toSet.image V).union ((hE _ hx.2).image W)).subset ?_
    rintro _ ⟨h | ⟨a, rfl⟩, hxV⟩
    · exact Or.inl h
    · exact Or.inr ⟨a, hxV.2.2, rfl⟩

/-- The example with all its properties. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ CountablyCompactSpace X ∧
    (∃ D : Set X, QagtPartQ2.IsNearlyMetacompactOn X D) ∧ #X ≤ ℵ₁ ∧ ¬ CompactSpace X := by
  obtain ⟨Z, _, z, E, N, _, _, hcard, hE, hz, hN, hfin⟩ := SmallCompact.exists_space
  have hΩ : #OmegaOne = ℵ₁ := by simp [OmegaOne]
  obtain ⟨g⟩ : Nonempty (OmegaOne ↪ OrdinalCombinatorics.OmegaOne) := by
    rw [← Cardinal.le_def, hΩ]
    simp
  refine ⟨Space z, inferInstance, inferInstance, countablyCompactSpace z,
    ⟨_, dense hE hz, fun 𝒰 hO hc => exists_refinement (fun ξ => hN (g ξ))
      (fun e he => (hfin e he).preimage g.injective.injOn) hO hc⟩, ?_, not_compactSpace z⟩
  have h0 : ℵ₀ ≤ (ℵ₁ : Cardinal.{0}) := aleph0_le_aleph 1
  change #(OnePoint OmegaOne × Z) ≤ ℵ₁
  rw [mk_prod, lift_id, lift_id]
  refine mul_le_of_le h0 ?_ hcard
  change #(Option OmegaOne) ≤ ℵ₁
  rw [mk_option, hΩ]
  exact add_le_of_le h0 le_rfl (one_le_aleph0.trans h0)

/-- A small nearly metacompact, countably compact Hausdorff space need not be compact. -/
theorem op3728 : ¬ QagtPartQ2.TartirNearlyMetacompactCountablyCompactAlephOneCompact := by
  intro h
  obtain ⟨X, _, h1, h2, ⟨D, hD, h3⟩, h4, h5⟩ := exists_space
  refine h5 (h X h1 h2 (fun 𝒰 hO hc => ?_) h4)
  obtain ⟨𝒱, h𝒱⟩ := h3 𝒰 hO hc
  exact ⟨D, 𝒱, hD, h𝒱⟩

/-- The same with one dense set for all covers. -/
theorem op4269 : ¬ QagtPartQ2.TartirNearlyMetacompactOnDenseAlephOneCompact := by
  intro h
  obtain ⟨X, _, h1, h2, h3, h4, h5⟩ := exists_space
  exact h5 (h X h1 h2 h3 h4)

end TopologyByExample.OpenProblems.Resolved.NearlyMetacompact
