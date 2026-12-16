/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
import Mathlib.Topology.Spectral.ConstructibleTopology
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.ScottRanks
import all TopologyByExample.Theorems.ScottRanks
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin051

/-!
# `TopologyByExample.Theorems.LeafBundle011`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HofmannLawsonCovering
section _Consolidated_001

/-!
# The Hofmann–Lawson space is not σ-compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatV1

/-- No compact subset of the Hofmann–Lawson space meets every fibre over a nondegenerate
rational interval of `[0, 1]`. -/
theorem hofmannLawson_not_forall_mem_fibre {K : Set HofmannLawsonSpace} (hK : IsCompact K)
    {c d : ℚ} (hcd : c < d) (hc0 : 0 ≤ c) (hd1 : d ≤ 1) :
    ¬ ∀ x : Set.Icc (0 : ℝ) 1, (c : ℝ) ≤ x → (x : ℝ) ≤ d → ∃ p ∈ K, p.val.1 = x := by
  intro hfib
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((HofmannLawsonSpace.isClosed_proj_ge hK q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  have hc0' : (0 : ℝ) ≤ c := by exact_mod_cast hc0
  have hd1' : (d : ℝ) ≤ 1 := by exact_mod_cast hd1
  have hx01 : x ∈ Set.Icc (0 : ℝ) 1 := ⟨hc0'.trans hx_mem.1, hx_mem.2.trans hd1'⟩
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := hfib x' hx_mem.1 hx_mem.2
  obtain ⟨p, hpK, hpx, hpmax⟩ := HofmannLawsonSpace.exists_max_fibre_of_isCompact hK hfib_ne
  have hF_iff : ∀ q : ℚ, x ∈ (F q).carrier ↔ (q : ℝ) ≤ p.val.2.val.val := fun q ↦ by
    constructor
    · rintro ⟨_, ⟨p₁, ⟨hp₁K, hqle⟩, rfl⟩, hp₁x⟩
      have hEq : p₁.val.1 = x' := Subtype.ext hp₁x
      exact le_trans hqle (hpmax p₁ hp₁K hEq)
    · intro hle
      exact ⟨x', ⟨p, ⟨hpK, hle⟩, hpx⟩, rfl⟩
  have hrat_iff : (∃ q : ℚ, (q : ℝ) = p.val.2.val.val) ↔ IsRatVal F x := by
    constructor
    · rintro ⟨q, hq⟩
      refine ⟨q, (hF_iff q).2 (le_of_eq hq), fun r hqr hmem ↦ ?_⟩
      have hle : (r : ℝ) ≤ p.val.2.val.val := (hF_iff r).1 hmem
      rw [← hq] at hle
      exact not_lt_of_ge hle (Rat.cast_lt.2 hqr)
    · rintro ⟨q, hqF, hqmax⟩
      refine ⟨q, le_antisymm ((hF_iff q).1 hqF) ?_⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨r, hqr, hrp⟩ := exists_rat_btwn hlt
      exact hqmax r (Rat.cast_lt.1 hqr) ((hF_iff r).2 (le_of_lt hrp))
  have hdiag : x ∈ hofmannLawsonDiagSet ↔ ¬ IsRatVal F x := by
    have := hlDiagPt_mem_hlDiagA_iff a
    simpa only [x, ha, param₀] using this
  have hprop : x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = p.val.2.val.val := by
    have := p.prop
    rwa [hpx] at this
  exact iff_not_self (hrat_iff.symm.trans (hprop.symm.trans hdiag))

/-- The Hofmann–Lawson space is not σ-compact: the projections to `[0, 1]` of countably many
compact sets that cover it would cover `[0, 1]` by closed sets, so one of them would contain a
rational interval, contradicting the previous lemma. -/
theorem hofmannLawson_not_sigmaCompactSpace : ¬SigmaCompactSpace HofmannLawsonSpace := by
  intro hσ
  let π : HofmannLawsonSpace → Set.Icc (0 : ℝ) 1 := fun p ↦ p.val.1
  have hπ : Continuous π := continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous
  let T : ℕ → Set (Set.Icc (0 : ℝ) 1) := fun n ↦ π '' compactCovering HofmannLawsonSpace n
  have hTcl : ∀ n, IsClosed (T n) := fun n ↦
    ((isCompact_compactCovering HofmannLawsonSpace n).image hπ).isClosed
  have hTcov : ⋃ n, T n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, -, -, hy⟩ := exists_matching_lowerOpenUnit (x : ℝ) le_rfl zero_lt_one le_rfl
    let p : HofmannLawsonSpace := ⟨(x, y), hy⟩
    have hp : p ∈ ⋃ n, compactCovering HofmannLawsonSpace n := by
      rw [iUnion_compactCovering]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact mem_iUnion.2 ⟨n, p, hn, rfl⟩
  obtain ⟨n, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hTcl hTcov
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 isOpen_interior z hz
  let lo : ℝ := max 0 ((z : ℝ) - ε / 2)
  let hi : ℝ := min 1 ((z : ℝ) + ε / 2)
  have hlohi : lo < hi := by
    have h0 := z.property.1
    have h1 := z.property.2
    dsimp [lo, hi]
    simp only [max_lt_iff, lt_min_iff]
    exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨c, hloc, hchi⟩ := exists_rat_btwn hlohi
  obtain ⟨d, hcd, hdhi⟩ := exists_rat_btwn hchi
  have hc0 : (0 : ℚ) ≤ c := by
    have : (0 : ℝ) ≤ c := le_trans (le_max_left _ _) (le_of_lt hloc)
    exact_mod_cast this
  have hd1 : d ≤ (1 : ℚ) := by
    have : (d : ℝ) ≤ 1 := le_trans (le_of_lt hdhi) (min_le_left _ _)
    exact_mod_cast this
  refine hofmannLawson_not_forall_mem_fibre (isCompact_compactCovering _ n)
    (Rat.cast_lt.1 hcd) hc0 hd1 fun x hcx hxd ↦ ?_
  have hxball : x ∈ Metric.ball z ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : (z : ℝ) - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : (x : ℝ) < z + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  obtain ⟨p, hp, hpx⟩ := interior_subset (hεsub hxball)
  exact ⟨p, hp, hpx⟩

end TopologyByExample.SatV1

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NoetherianScott
section _Consolidated_002

/-!
# Sobriety of Scott spaces with a compact open basis and directed suprema

In a compact Scott-open set the minimal points are finite in number by
the subsequence lower bound of He and Zhang (arXiv:2610.17759, Lemma 4.1).
They generate the set as an upper set. This gives finite approximations
when compact opens form a basis, in particular in Noetherian spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.SecondScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

/-- A compact open subset of a T₀ Scott space is generated by finitely many points. -/
theorem compact_open_finitely_generated [T0Space X] {U : Set X} (ho : IsOpen U)
    (hk : IsCompact U) : ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ U = saturation F := by
  let F := {x ∈ U | ∀ y ∈ U, SpecLE y x → y = x}
  have hf : F.Finite := by
    by_contra h
    let a : ℕ ↪ F := Set.Infinite.natEmbedding F h
    obtain ⟨d, hd, hda⟩ := lower_bound hk ho Subset.rfl (fun n ↦ (a n).val)
      (fun n ↦ (a n).property.1)
    obtain ⟨i, -, hi⟩ := hda 0
    obtain ⟨j, hj, hj'⟩ := hda (i + 1)
    have he : i = j := a.injective (Subtype.ext
      (((a i).property.2 d hd hi).symm.trans ((a j).property.2 d hd hj')))
    omega
  have hs : F ⊆ U := fun _ h ↦ h.1
  refine ⟨F, hf, hs, Subset.antisymm ?_ (fun _ hx ↦ hx U ⟨ho, hs⟩)⟩
  intro x hx
  obtain ⟨y, hy, hyx, hmin⟩ := exists_minimal_below hk hx
  exact mem_saturation_iff.mpr ⟨y, ⟨hy, hmin⟩, hyx⟩

/-- A dcpo with a basis of compact Scott opens in its Scott topology is sober. -/
theorem soberSpace_of_compactOpenBasis [DSpace X] [PrespectralSpace X] : SoberSpace X := by
  have : T0Space X := DSpace.t0
  apply CountableScott.soberSpace_of_approx
  intro U ho x hx
  obtain ⟨K, ⟨hko, hk⟩, hxk, hku⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx ho
  obtain ⟨F, hf, hs, he⟩ := compact_open_finitely_generated hko hk
  exact ⟨F, hf, hs.trans hku, he ▸ hko.interior_eq.symm ▸ hxk⟩

/-- A Noetherian dcpo in its Scott topology is sober. -/
theorem soberSpace_of_noetherian [DSpace X] [NoetherianSpace X] : SoberSpace X :=
  soberSpace_of_compactOpenBasis

end TopologyByExample.SecondScott

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderScott
section _Consolidated_003

/-!
# Scott topology on chains and the Baire property of hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- Every nonmeagre hyperconnected space is Baire. -/
theorem baireSpace_of_preirreducible_not_meagre {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (h : ¬ IsMeagre (univ : Set X)) : BaireSpace X where
  baire_property f ho hd := by
    rw [dense_iff_inter_open]
    intro U hu hne
    have hh := inter_mem (residual_of_dense_open hu (hu.dense hne))
      (countable_iInter_mem.mpr fun n ↦ residual_of_dense_open (ho n) (hd n))
    by_contra! he
    apply h
    simpa [IsMeagre, he] using hh

/-- The upper topology of a linear order is its Scott topology. -/
theorem RightOrderTopologies.scottTopologySpace {X : Type*} [LinearOrder X] :
    ScottTopologySpace (WithUpper X) where
  isOpen_iff_isScottOpenSpec U := by
    have spec {x y : WithUpper X} : SpecLE x y ↔ x ≤ y := by
      rw [specLE_iff_specializes, Topology.IsUpper.specializes_iff]
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn _ x hx hxu ↦ ?_⟩
      rcases IsUpper.exists_Ioi_subset_of_mem_nhds (ho.mem_nhds hxu) with ⟨a, ha, hs⟩ | rfl
      · by_contra h
        exact ha.not_ge (spec.mp (hx.2 a fun d hd ↦
          spec.mpr (le_of_not_gt fun had ↦ h ⟨d, hd, hs had⟩)))
      · simpa using hn
    · rintro ⟨hs, hl⟩
      by_cases he : U = univ
      · exact he.symm ▸ isOpen_univ
      have hn := nonempty_compl.mpr he
      have dir : DirectedOn SpecLE Uᶜ := by
        intro a ha b hb
        rcases le_total a b with h | h
        · exact ⟨b, hb, spec.mpr h, specLE_refl _⟩
        · exact ⟨a, ha, specLE_refl _, spec.mpr h⟩
      refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
      by_contra h
      have lub : IsSpecLUB Uᶜ x := by
        refine ⟨fun y hy ↦ spec.mpr (le_of_not_gt fun hxy ↦
          hy (isSaturated_iff_forall_specLE.mp hs x hx y (spec.mpr hxy.le))), ?_⟩
        intro a ha
        apply spec.mpr
        by_contra! hax
        exact h (mem_of_superset (isOpen_Ioi.mem_nhds hax) fun y hy ↦
          by_contra fun hn' ↦ hy.not_ge (spec.mp (ha y hn')))
      obtain ⟨d, hd, hd'⟩ := hl _ hn dir x lub hx
      exact hd hd'

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.SpectralPairs
section _Consolidated_004

/-!
# Connected quasicomponents and compact generation

A basis of compact opens makes it possible to separate quasicomponents by
finite choices. The constructible topology gives compact Hausdorff tests
for the topology of a spectral space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private def quasi (x : X) : Set X := {y | ∀ K : Set X, IsClopen K → x ∈ K → y ∈ K}

private theorem quasi_closed (x : X) : IsClosed (quasi x) := by
  have he : quasi x = ⋂ K : {K : Set X // IsClopen K ∧ x ∈ K}, K.val := by
    ext y
    exact ⟨fun h ↦ mem_iInter.mpr fun K ↦ h K.val K.property.1 K.property.2,
      fun h K hc hx ↦ mem_iInter.mp h ⟨K, hc, hx⟩⟩
  rw [he]
  exact isClosed_iInter fun K ↦ K.property.1.isClosed

private theorem quasi_avoid {x : X} {D : Set X} (hd : IsCompact D)
    (hn : ∀ y ∈ D, y ∉ quasi x) :
    ∃ K : Set X, IsClopen K ∧ x ∈ K ∧ D ⊆ Kᶜ := by
  refine hd.induction_on ⟨univ, isClopen_univ, trivial, empty_subset _⟩
    (fun _ _ hs ⟨K, hc, hx, ht⟩ ↦ ⟨K, hc, hx, hs.trans ht⟩) ?_ ?_
  · rintro _ _ ⟨K, hc, hx, ht⟩ ⟨L, hl, hx', ht'⟩
    exact ⟨_, hc.inter hl, ⟨hx, hx'⟩, fun _ hy hh ↦
      hy.elim (fun h ↦ ht h hh.1) (fun h ↦ ht' h hh.2)⟩
  intro y hy
  have h := hn y hy
  unfold quasi at h
  simp only [mem_ofPred_eq] at h
  push Not at h
  obtain ⟨K, hc, hx, hy'⟩ := h
  exact ⟨_, mem_nhdsWithin_of_mem_nhds (hc.isClosed.isOpen_compl.mem_nhds hy'),
    K, hc, hx, Subset.rfl⟩

/-- Compactness removes the points where a tentative separation of the
quasicomponent overlaps or fails to cover. -/
theorem ConnectedQuasicomponents.of_coherent [CompactSpace X] [CoherentSpace X]
    [PrespectralSpace X] : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hx : x ∈ quasi x := fun _ _ h ↦ h
  by_contra! hn
  apply hy
  refine IsPreconnected.subset_connectedComponent (s := quasi x) ?_ hx hn
  intro U V hu hv hcover hqu hqv
  by_contra h
  obtain ⟨P, hpc, hp, hqp, hpu⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hv.isClosed_compl).isCompact hu
    (fun _ hz ↦ (hcover hz.1).resolve_right hz.2)
  obtain ⟨Q, hqc, hq, hqq, hqv'⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hu.isClosed_compl).isCompact hv
    (fun _ hz ↦ (hcover hz.1).resolve_left hz.2)
  have hc : quasi x ⊆ P ∪ Q := by
    intro z hz
    by_cases hz' : z ∈ V
    · exact .inr (hqq ⟨hz, fun h' ↦ h ⟨z, hz, h', hz'⟩⟩)
    exact .inl (hqp ⟨hz, hz'⟩)
  have hd := ((hp.union hq).isClosed_compl.isCompact).union
    (CoherentSpace.isCompact_inter P Q hpc (IsOpen.isSaturated hp) hqc (IsOpen.isSaturated hq))
  obtain ⟨K, hk, hxk, hs⟩ := quasi_avoid (x := x) hd fun z hz hz' ↦ hz.elim
    (fun h ↦ h (hc hz')) (fun h' ↦ h ⟨z, hz', hpu h'.1, hqv' h'.2⟩)
  have hk' : IsClopen (K ∩ P) := by
    have he : (K ∩ P)ᶜ = Kᶜ ∪ Q := by
      ext z
      constructor
      · intro hz
        by_cases h' : z ∈ K
        · exact .inr ((show z ∈ P ∪ Q from by_contra fun h ↦ hs (.inl h) h').resolve_left
            fun hp ↦ hz ⟨h', hp⟩)
        exact .inl h'
      exact fun hz h ↦ hz.elim (fun h' ↦ h' h.1) (fun h' ↦ hs (.inr ⟨h.2, h'⟩) h.1)
    exact ⟨isOpen_compl_iff.mp (he ▸ (hk.isClosed.isOpen_compl.union hq)), hk.isOpen.inter hp⟩
  rcases hqu with ⟨a, ha, hau⟩
  rcases hqv with ⟨b, hb, hbv⟩
  by_cases hxp : x ∈ K ∩ P
  · exact h ⟨b, hb, hpu (hb _ hk' hxp).2, hbv⟩
  exact ha _ hk'.compl hxp ⟨ha _ hk hxk, hqp ⟨ha, fun hav ↦ h ⟨a, ha, hau, hav⟩⟩⟩

namespace Spectral

private abbrev forget (X : Type*) [TopologicalSpace X] : WithConstructibleTopology X → X :=
  WithTopology.ofTopology

private theorem patch_clopen {U : Set X} (hu : IsOpen U) (hc : IsCompact U) :
    IsClopen (forget X ⁻¹' U) :=
  ⟨WithConstructibleTopology.isClosed_iff.mpr (hc.isClosed_constructibleTopology_of_isOpen hu),
   WithConstructibleTopology.isOpen_iff.mpr (hc.isOpen_constructibleTopology_of_isOpen hu)⟩

private theorem patch_t2 [T0Space X] [PrespectralSpace X] :
    T2Space (WithConstructibleTopology X) := by
  suffices h : TotallySeparatedSpace (WithConstructibleTopology X) from inferInstance
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hu, (⟨hx, hy⟩ | ⟨hy, hx⟩)⟩ :=
    exists_isOpen_xor_mem ((WithTopology.ofTopology_injective (constructibleTopology X)).ne hxy)
  · obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨_, patch_clopen hv hc, hx', fun h ↦ hy (hs h)⟩
  obtain ⟨V, ⟨hv, hc⟩, hy', hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy hu
  exact ⟨_, (patch_clopen hv hc).compl, fun h ↦ hx (hs h), fun h ↦ h hy'⟩

private theorem patch_continuous [PrespectralSpace X] : Continuous (forget X) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show forget X x ∈ U from hx) hu
  exact mem_of_superset ((patch_clopen hv hc).isOpen.mem_nhds hx') (preimage_mono hs)

private theorem test_specializes {s : Set X} {x y : X} (hy : y ⤳ x) (hx : x ∈ s)
    (h : ∀ f : ULift.{u} unitInterval → X, Continuous f → IsOpen (f ⁻¹' s)) : y ∈ s := by
  classical
  by_contra hn
  let f : ULift.{u} unitInterval → X := fun t ↦ if t.down = 0 then x else y
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    by_cases hxu : x ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun t ↦ by
        simp only [mem_preimage, f]
        split
        · exact hxu
        exact hy.mem_open hu hxu
      rw [he]
      exact isOpen_univ
    by_cases hyu : y ∈ U
    · have he : f ⁻¹' U = ULift.down ⁻¹' ({0}ᶜ : Set unitInterval) := by
        ext t
        by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
      rw [he]
      exact isOpen_compl_singleton.preimage continuous_uliftDown
    have he : f ⁻¹' U = ∅ := by
      ext t
      by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
    rw [he]
    exact isOpen_empty
  have ht : IsOpen ({0} : Set unitInterval) := by
    have he : ULift.up ⁻¹' (f ⁻¹' s) = ({0} : Set unitInterval) := by
      ext t
      by_cases he : t = 0 <;> simp [f, he, hx, hn]
    rw [← he]
    exact (h f hf).preimage continuous_uliftUp
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    (IsClopen.eq_univ ⟨isClosed_singleton, ht⟩ (singleton_nonempty 0)).symm ▸ trivial)

/-- The constructible topology and single specialization pairs give enough
compact Hausdorff tests to detect every open subset of a spectral space. -/
theorem k2 [SpectralSpace X] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro s h
  have : T2Space (WithConstructibleTopology X) := patch_t2
  have hc := (h _ _ patch_continuous).isClosed_compl.isCompact
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  suffices ∃ U ∈ 𝓝 x, ∀ y ∈ (forget X ⁻¹' s)ᶜ, forget X y ∉ U by
    obtain ⟨U, hu, hh⟩ := this
    exact mem_of_superset hu fun y hy ↦ by_contra fun hn ↦
      hh (WithTopology.toTopology _ y) hn hy
  refine hc.induction_on ⟨univ, univ_mem, fun _ h ↦ h.elim⟩
    (fun _ _ hs ⟨U, hu, he⟩ ↦ ⟨U, hu, fun _ h ↦ he _ (hs h)⟩) ?_ ?_
  · rintro _ _ ⟨U, hu, he⟩ ⟨V, hv, he'⟩
    exact ⟨_, inter_mem hu hv, fun _ h hm ↦
      h.elim (fun h' ↦ he _ h' hm.1) (fun h' ↦ he' _ h' hm.2)⟩
  intro y hy
  have hn : ¬ forget X y ⤳ x :=
    fun h' ↦ hy (test_specializes (s := s) (y := forget X y) h' hx (h _))
  rw [specializes_iff_forall_open] at hn
  push Not at hn
  obtain ⟨U, hu, hxu, hyu⟩ := hn
  obtain ⟨V, ⟨hv, hc⟩, hxv, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxu hu
  exact ⟨(forget X ⁻¹' V)ᶜ, mem_nhdsWithin_of_mem_nhds
    ((patch_clopen hv hc).isClosed.isOpen_compl.mem_nhds (fun h ↦ hyu (hs h))),
    V, hv.mem_nhds hxv, fun _ h ↦ h⟩

end Spectral

end TopologyByExample

end
end _Consolidated_004
