/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Covering.AddCircle
import Mathlib.Topology.Covering.Quotient
import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPGroup
import TopologyByExample.Spaces.RealsContinuumPower
import TopologyByExample.Theorems.ChainBases
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.TinyBundle007
import TopologyByExample.Theorems.DomainTheoryMainClosures
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin016
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.SpecializationContractions

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer053`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HofmannLawsonCovers.lean
section _Consolidated_001

/-!
# Compact sets in the Hofmann–Lawson space

The diagonal argument of `HofmannLawsonSpace.not_locallyCompactSpace` only
uses the presence of a compact set over every point of some real interval.
Thus each compact set projects to a nowhere dense set. The Baire theorem
rules out σ-compactness. The projection is open, ruling out even a single
compact neighbourhood.

For rigidity, mark each point by finite chains encoding its membership
in a countable basis. The finite fork supports give common lower bounds.

The diagonal argument comes from David R. MacIver's
`Spaces/DomainTheoryFrontierSpaces.lean` (Antigravity).
Codex (OpenAI GPT-6) adapted this proof and wrote the new arguments under
the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers

open FrontierMined HofmannLawsonSpace

private abbrev X := HofmannLawsonSpace
private abbrev I := Set.Icc (0 : ℝ) 1
private def π (p : X) : I := p.val.1

private theorem onto : Function.Surjective π := by
  intro x
  obtain ⟨y,_,_,hy⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  exact ⟨⟨(x,y),hy⟩,rfl⟩

private theorem projection_open : IsOpenMap π := by
  intro U hu
  apply isOpen_iff_forall_mem_open.mpr
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨W,hw,rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨V,O,hv,ho,hxv,hxo,hsub⟩ := isOpen_prod_iff.mp hw x.val.1 x.val.2 hx
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho
  refine ⟨V,?_,hv,hxv⟩
  intro b hb
  obtain ⟨y,_,hy,hy'⟩ := exists_matching_lowerOpenUnit b.val le_rfl
    (x.val.2.val.property.1.trans hxo) ha.2
  exact ⟨⟨(b,y),hy'⟩,hsub ⟨hb,hy⟩,rfl⟩

private theorem small_projection {K : Set X} (hKcomp : IsCompact K) :
    ¬(interior (π '' K)).Nonempty := by
  rintro ⟨x₀,hx⟩
  let V := interior (π '' K)
  have hVopen : IsOpen V := isOpen_interior
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hVopen x₀ hx
  let lo : ℝ := max 0 (x₀.val - ε / 2)
  let hi : ℝ := min 1 (x₀.val + ε / 2)
  have hlohi : lo < hi := by
    have h0 := x₀.property.1
    have h1 := x₀.property.2
    dsimp only [lo, hi]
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
  have hcd_sub : ∀ x : ℝ, (c : ℝ) ≤ x → x ≤ (d : ℝ) →
      ∃ hx : x ∈ Set.Icc (0 : ℝ) 1, (⟨x, hx⟩ : Set.Icc (0 : ℝ) 1) ∈ V := fun x hcx hxd ↦ by
    have h0x : 0 ≤ x := le_trans (le_trans (le_max_left _ _) (le_of_lt hloc)) hcx
    have hx1 : x ≤ 1 := le_trans hxd (le_trans (le_of_lt hdhi) (min_le_left _ _))
    refine ⟨⟨h0x, hx1⟩, hεsub ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hlo2 : x₀.val - ε / 2 < x :=
      lt_of_le_of_lt (le_max_right _ _) (lt_of_lt_of_le hloc hcx)
    have hhi2 : x < x₀.val + ε / 2 :=
      lt_of_le_of_lt hxd (lt_of_lt_of_le hdhi (min_le_right _ _))
    constructor <;> linarith
  let F : ℚ → Closeds ℝ := fun q ↦
    ⟨Subtype.val '' ((fun p : HofmannLawsonSpace ↦ p.val.1) ''
        (K ∩ {p | (q : ℝ) ≤ p.val.2.val.val})),
      ((isClosed_proj_ge hKcomp q).isCompact.image continuous_subtypeVal).isClosed⟩
  let param₀ : HLParam := (⟨(c, d), Rat.cast_lt.1 hcd, hc0, hd1⟩, F)
  obtain ⟨a, ha⟩ := hlParam_surjective param₀
  let x : ℝ := hlDiagPt a
  have hx_mem : x ∈ Set.Icc (c : ℝ) (d : ℝ) := by
    have hmem := hlDiagPt_mem_interval a
    simp only [hlInterval, ha, param₀] at hmem
    exact hmem
  obtain ⟨hx01, hxV⟩ := hcd_sub x hx_mem.1 hx_mem.2
  let x' : Set.Icc (0 : ℝ) 1 := ⟨x, hx01⟩
  have hfib_ne : ∃ p ∈ K, p.val.1 = x' := interior_subset hxV
  obtain ⟨p, hpK, hpx, hpmax⟩ := exists_max_fibre_of_isCompact hKcomp hfib_ne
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

private theorem not_sigma : ¬SigmaCompactSpace X := by
  intro _
  have hc : Continuous π := continuous_fst.comp isEmbedding_val.continuous
  have ho (n : ℕ) : IsClosed (π '' compactCovering X n) :=
    ((isCompact_compactCovering X n).image hc).isClosed
  have he : (⋃ n, π '' compactCovering X n) = univ := by
    rw [← image_iUnion, iUnion_compactCovering, image_univ, onto.range_eq]
  obtain ⟨n,hn⟩ := nonempty_interior_of_iUnion_of_closed ho he
  exact small_projection (isCompact_compactCovering X n) hn

private theorem not_weak : ¬WeaklyLocallyCompactSpace X := by
  intro _
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds x
  obtain ⟨U,hs,ho,hx⟩ := mem_nhds_iff.mp hn
  exact small_projection hk ⟨π x,(projection_open _ ho).subset_interior_iff.mpr
    (image_mono hs) (mem_image_of_mem _ hx)⟩

private abbrev F := WithTopology ℝ ⊤
private abbrev Arcs := ClosedExtension X × F

private theorem large : ¬CardinalityLessThanContinuum F := by
  unfold CardinalityLessThanContinuum
  rw [Cardinal.mk_congr (WithTopology.equiv ℝ ⊤),Cardinal.mk_real]
  exact lt_irrefl _

local instance : HasGenericPoint (ClosedExtension X) := ClosedExtension.hasGenericPoint
local instance : LocallyPathConnectedSpace (ClosedExtension X) :=
  HasGenericPoint.locally_path_connected
local instance : ContractibleSpace (ClosedExtension X) := HasGenericPoint.contractible

local instance : CoreCompactSpace F := by
  have : BSpace F := bSpace_of_alexandrovDiscrete
  have : CSpace F := cSpace_of_bSpace
  have : LocallyCompactSpace F := locallyCompactSpace_of_cSpace
  exact coreCompactSpace_of_locallyCompactSpace

local instance : InjectivelyPathConnectedSpace Arcs :=
  injectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

local instance : LocallyInjectivelyPathConnectedSpace Arcs :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete_of_not_small large

private theorem arcs_bad : ¬WeaklyLocallyCompactSpace Arcs :=
  fun h ↦ not_weak (ClosedExtension.weaklyLocallyCompactSpace_iff.mp
    (weaklyLocallyCompactSpace_prod_iff.mp h).1)

/-- TBE-OP-10745. Lindelöf and core compact without σ-compactness. -/
public theorem op10745 : Curated100Frontier10745 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10746. The same example is second countable. -/
public theorem op10746 : Curated100Frontier10746 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10837. The same example is hereditarily Lindelöf. -/
public theorem op10837 : Curated100Frontier10837 :=
  ⟨X,inferInstance,inferInstance,inferInstance,not_sigma⟩

/-- TBE-OP-10931. The extra indiscrete coordinate allows injective paths. -/
public theorem op10931 : Curated100Frontier10931 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩

/-- TBE-OP-10970. Local arc connectedness without local compactness. -/
public theorem op10970 : Curated100Frontier10970 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,fun _ ↦ arcs_bad inferInstance⟩

/-- TBE-OP-10971. The same space fails even weak local compactness. -/
public theorem op10971 : Curated100Frontier10971 :=
  ⟨Arcs,inferInstance,inferInstance,inferInstance,arcs_bad⟩


/-! ### Directed systems of finite markers -/

noncomputable section

/-- The nth bit of the basis code of x is the parity of length. -/
private abbrev Label := X × ℕ
private theorem basis_exists : ∃ B : ℕ → Set X, IsTopologicalBasis (range B) := by
  let B := countableBasis X
  have h : B.Nonempty := by
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨U,hu,-⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open (mem_univ x)
      isOpen_univ
    exact ⟨U,hu⟩
  obtain ⟨f,hf⟩ := (countable_countableBasis X).exists_eq_range h
  exact ⟨f,hf ▸ isBasis_countableBasis X⟩

private def basis := basis_exists.choose

private theorem basis_good : IsTopologicalBasis (range basis) := basis_exists.choose_spec

open scoped Classical in
private def height (b : Label) : ℕ := 2 * b.2 + if b.1 ∈ basis b.2 then 1 else 0

private inductive Mark where
  | stem (b : Label) (k : Fin (height b + 1))
  | fork (s : Set Label) (hf : s.Finite) (hm : ¬s.Subsingleton)

namespace Mark

private def supp : Mark → Set Label
  | stem b _ => {b}
  | fork s _ _ => s

private def level : Mark → ℕ
  | stem _ k => k.val
  | fork _ _ _ => 0

private theorem finite (m : Mark) : m.supp.Finite := by
  cases m with
  | stem => exact finite_singleton _
  | fork _ h _ => exact h

private theorem nonempty (m : Mark) : m.supp.Nonempty := by
  cases m with
  | stem => exact singleton_nonempty _
  | fork s _ h => exact Set.not_subsingleton_iff.mp h |>.nonempty

private def below (m n : Mark) := n.supp ⊆ m.supp ∧ (m.supp.Subsingleton → n.level ≤ m.level)

private theorem refl (m : Mark) : m.below m := ⟨subset_rfl,fun _ ↦ le_rfl⟩

private theorem trans {m n r : Mark} (h : m.below n) (k : n.below r) : m.below r :=
  ⟨k.1.trans h.1, fun hs ↦ (k.2 (hs.anti h.1)).trans (h.2 hs)⟩

private theorem antisymm {m n : Mark} (h : m.below n) (k : n.below m) : m = n := by
  have he := Subset.antisymm k.1 h.1
  cases m with
  | stem b i =>
    cases n with
    | stem c j =>
      obtain rfl := singleton_eq_singleton_iff.mp he
      exact congrArg _ (Fin.ext (le_antisymm (k.2 (subsingleton_singleton))
        (h.2 subsingleton_singleton)))
    | fork s _ hs => exact (hs (subsingleton_singleton.anti h.1)).elim
  | fork s _ hs =>
    cases n with
    | stem => exact (hs (subsingleton_singleton.anti k.1)).elim
    | fork t _ _ =>
      change s = t at he
      subst t
      rfl

private def tip (b : Label) : Mark := stem b 0

private theorem tip_iff {m : Mark} {b : Label} : m.below (tip b) ↔ b ∈ m.supp :=
  ⟨fun h ↦ h.1 (mem_singleton _),fun h ↦ ⟨singleton_subset_iff.mpr h,fun _ ↦ Nat.zero_le _⟩⟩

private theorem lower (m n : Mark) : ∃ r : Mark, r.below m ∧ r.below n := by
  by_cases h : (m.supp ∪ n.supp).Subsingleton
  · obtain ⟨b,hb⟩ := m.nonempty
    have all (r : Mark) (hr : r.supp ⊆ m.supp ∪ n.supp) :
        (stem b (Fin.last _)).below r := by
      have he : r.supp ⊆ {b} := fun _ hx ↦ h (hr hx) (Or.inl hb)
      refine ⟨he,fun _ ↦ ?_⟩
      cases r with
      | stem c j =>
        obtain rfl : c = b := he (mem_singleton _)
        exact Nat.le_of_lt_succ j.isLt
      | fork => exact Nat.zero_le _
    exact ⟨_,all _ subset_union_left,all _ subset_union_right⟩
  · exact ⟨fork _ (m.finite.union n.finite) h,⟨subset_union_left,fun he ↦ (h he).elim⟩,
      ⟨subset_union_right,fun he ↦ (h he).elim⟩⟩

end Mark

private inductive Space where
  | old (x : X)
  | mark (m : Mark)

open Space

private def traceSet : Space → Set X
  | old x => {x}
  | mark m => Prod.fst '' m.supp

private theorem finite_trace (p : Space) : (traceSet p).Finite := by
  cases p with
  | old => exact finite_singleton _
  | mark m => exact m.finite.image _

private instance : TopologicalSpace Space where
  IsOpen S := IsOpen (old ⁻¹' S) ∧ ∀ m, mark m ∈ S →
    traceSet (mark m) ⊆ old ⁻¹' S ∧ ∀ n, m.below n → mark n ∈ S
  isOpen_univ := ⟨isOpen_univ,fun _ _ ↦ ⟨subset_univ _,fun _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ ha hb := ⟨ha.1.inter hb.1,fun m hm ↦
    ⟨subset_inter (ha.2 m hm.1).1 (hb.2 m hm.2).1,
      fun n hn ↦ ⟨(ha.2 m hm.1).2 n hn,(hb.2 m hm.2).2 n hn⟩⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro m hm
    obtain ⟨U,hu,hm'⟩ := mem_sUnion.mp hm
    obtain ⟨hs,hk⟩ := (h U hu).2 m hm'
    exact ⟨fun _ hx ↦ subset_sUnion_of_mem hu (hs hx),
      fun n hn ↦ subset_sUnion_of_mem hu (hk n hn)⟩


private def rises : Space → Mark → Prop
  | old _, _ => False
  | mark m, n => m.below n

private def patch (p : Space) (U : Set X) : Set Space :=
  {q | match q with
       | old x => x ∈ U
       | mark n => rises p n}

private theorem open_patch (p : Space) {U : Set X} (ho : IsOpen U) (h : traceSet p ⊆ U) :
    IsOpen (patch p U) := by
  refine ⟨ho,fun m hm ↦ ?_⟩
  cases p with
  | old => exact False.elim hm
  | mark b =>
    change b.below m at hm
    exact ⟨Subset.trans (image_mono hm.1) h, fun _ hk ↦ Mark.trans hm hk⟩

private theorem mem_patch (p : Space) {U : Set X} (h : traceSet p ⊆ U) :
    p ∈ patch p U := by
  cases p with
  | old => exact h (mem_singleton _)
  | mark m => exact m.refl

private theorem above {p : Space} {S : Set Space} (ho : IsOpen S) (hp : p ∈ S) :
    traceSet p ⊆ old ⁻¹' S ∧ ∀ n, rises p n → mark n ∈ S := by
  cases p with
  | old => exact ⟨singleton_subset_iff.mpr hp,fun _ h ↦ False.elim h⟩
  | mark m => exact ho.2 m hp

private instance : CoreCompactSpace Space where
  exists_wayBelowOpen S ho p hp := by
    classical
    let U := old ⁻¹' S
    have hu : IsOpen U := ho.1
    have hs := (above ho hp).1
    have pick (x : X) : ∃ B : Set X, IsOpen B ∧
        (x ∈ traceSet p → x ∈ B ∧ WayBelowOpen B U) := by
      by_cases h : x ∈ traceSet p
      · obtain ⟨B,hb,hx,hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x (hs h)
        exact ⟨B,hb,fun _ ↦ ⟨hx,hw⟩⟩
      exact ⟨∅,isOpen_empty,fun hx ↦ (h hx).elim⟩
    choose B hb hw using pick
    let F := (finite_trace p).toFinset
    let V := ⋃ x ∈ F, B x
    have hV : IsOpen V := isOpen_biUnion fun x _ ↦ hb x
    have htr : traceSet p ⊆ V := fun x hx ↦
      mem_iUnion₂.mpr ⟨x,(finite_trace p).mem_toFinset.mpr hx,(hw x hx).1⟩
    have hv : WayBelowOpen V U :=
      WayBelowOpen.mono subset_rfl
        (wayBelowOpen_biUnion (s := F) (U := fun _ ↦ U)
          fun x h ↦ (hw x ((finite_trace p).mem_toFinset.mp h)).2)
        (iUnion₂_subset fun _ _ ↦ subset_rfl)
    refine ⟨patch p V,open_patch p hV htr,mem_patch p htr,?_,?_⟩
    · rintro (x|n) hx
      · exact hv.1 hx
      · exact (above ho hp).2 n hx
    intro C hc hcov
    obtain ⟨A,ha,hpa⟩ := mem_sUnion.mp (hcov hp)
    have hcov' : U ⊆ ⋃₀ (preimage old '' C) := by
      intro x hx
      obtain ⟨W,hW,hx'⟩ := mem_sUnion.mp (hcov hx)
      exact mem_sUnion.mpr ⟨_,⟨W,hW,rfl⟩,hx'⟩
    obtain ⟨D,hd,hf,hs'⟩ := hv.2 _ (by rintro _ ⟨W,hW,rfl⟩; exact (hc W hW).1) hcov'
    obtain ⟨E,he,hfe,rfl⟩ := hf.exists_subset_finite_image_eq hd
    refine ⟨insert A E,insert_subset ha he,hfe.insert _,?_⟩
    rintro (x|m) hx
    · obtain ⟨_,⟨W,hW,rfl⟩,hx'⟩ := mem_sUnion.mp (hs' hx)
      exact mem_sUnion.mpr ⟨W,mem_insert_of_mem _ hW,hx'⟩
    · exact mem_sUnion.mpr ⟨A,mem_insert _ _,(above (hc A ha) hpa).2 _ hx⟩

private theorem mark_le {m n : Mark} : SpecLE (mark m) (mark n) ↔ m.below n := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ h _ (open_patch (mark m) isOpen_univ (subset_univ _)) m.refl,
    fun h _ ho hm ↦ (ho.2 _ hm).2 _ h⟩

private theorem old_le {x y : X} : SpecLE (old x) (old y) ↔ SpecLE x y := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  exact ⟨fun h U ho hx ↦ h _ (open_patch (old x) ho (singleton_subset_iff.mpr hx)) hx,
    fun h _ ho hx ↦ h _ ho.1 hx⟩

private theorem tip_le {b : Label} {x : X} :
    SpecLE (mark (Mark.tip b)) (old x) ↔ SpecLE b.1 x := by
  rw [specLE_iff_forall_isOpen,specLE_iff_forall_isOpen]
  constructor
  · intro h U ho hb
    exact h _ (open_patch (mark (Mark.tip b)) ho
      (by simpa [traceSet, Mark.tip, Mark.supp] using hb)) (Mark.refl _)
  · intro h U ho hb
    exact h _ ho.1 ((ho.2 _ hb).1 (mem_image_of_mem _ (mem_singleton b)))

private instance : UltraconnectedSpace Space where
  closure_inter_closure_nonempty x y := by
    have below (z : Space) : ∃ m : Mark, SpecLE (mark m) z := by
      cases z with
      | old x => exact ⟨Mark.tip (x,0),tip_le.mpr (specLE_refl _)⟩
      | mark m => exact ⟨m,specLE_refl _⟩
    obtain ⟨m,hm⟩ := below x
    obtain ⟨n,hn⟩ := below y
    obtain ⟨r,hr,hr'⟩ := Mark.lower m n
    exact ⟨mark r,(mark_le.mpr hr).trans hm,(mark_le.mpr hr').trans hn⟩


private instance : NormalSpace Space where
  normal S T hs ht hd := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨x,hx⟩
    · exact ⟨∅,univ,isOpen_empty,isOpen_univ,subset_rfl,subset_univ _,(disjoint_empty _).symm⟩
    rcases T.eq_empty_or_nonempty with rfl | ⟨y,hy⟩
    · exact ⟨univ,∅,isOpen_univ,isOpen_empty,subset_univ _,subset_rfl,disjoint_empty _⟩
    obtain ⟨z,hz,hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    exact (disjoint_left.mp hd (closure_minimal (singleton_subset_iff.mpr hx) hs hz)
      (closure_minimal (singleton_subset_iff.mpr hy) ht hz')).elim

private theorem open_box {U : Set X} (hu : IsOpen U) :
    IsOpen {p : Space | traceSet p ⊆ U} := by
  constructor
  · simpa only [preimage, traceSet, mem_ofPred_eq, singleton_subset_iff, ofPred_mem_eq] using hu
  intro m hm
  refine ⟨fun x hx ↦ singleton_subset_iff.mpr (hm hx),fun n hn ↦ ?_⟩
  exact Subset.trans (image_mono hn.1) hm

private theorem compact_trace {K : Set Space} (hk : IsCompact K) :
    IsCompact (⋃ p ∈ K, traceSet p) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  let B := fun s : Finset ι ↦ {p : Space | traceSet p ⊆ ⋃ i ∈ s, U i}
  have hb : K ⊆ ⋃ s, B s := by
    intro p hp
    obtain ⟨s,hs⟩ := (finite_trace p).isCompact.elim_finite_subcover U ho
      ((subset_biUnion_of_mem hp).trans hcov)
    exact mem_iUnion.mpr ⟨s,hs⟩
  obtain ⟨F,hf⟩ := hk.elim_finite_subcover B
    (fun _ ↦ open_box (isOpen_biUnion fun i _ ↦ ho i)) hb
  refine ⟨F.biUnion id,fun x hx ↦ ?_⟩
  obtain ⟨p,hp,hx'⟩ := mem_iUnion₂.mp hx
  obtain ⟨s,hs,hps⟩ := mem_iUnion₂.mp (hf hp)
  obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp (hps hx')
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_biUnion.mpr ⟨s,hs,hi⟩,hxi⟩

private theorem space_bad : ¬WeaklyLocallyCompactSpace Space := by
  intro _
  apply not_weak
  constructor
  intro x
  obtain ⟨K,hc,hn⟩ := exists_compact_mem_nhds (old x)
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  exact ⟨_,compact_trace hc, Filter.mem_of_superset (ho.1.mem_nhds hx)
    (fun y hy ↦ mem_iUnion₂.mpr ⟨old y,hu hy,mem_singleton y⟩)⟩

/-- TBE-OP-10575. The finite markers make all nonempty closed sets intersect. -/
public theorem op10575 : Curated100Frontier10575 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10748. Every pair of points has a common specialization. -/
public theorem op10748 : Curated100Frontier10748 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩


/-! ### Rigidity -/

private def marked (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ q ∈ U, SpecLE q p → q = p

private theorem marked_mark (m : Mark) : marked (mark m) := by
  refine ⟨_,open_patch (mark m) isOpen_univ (subset_univ _),m.refl,?_⟩
  rintro (x|n) hn h
  · have h' := specLE_iff_forall_isOpen.mp h _
      (open_patch (old x) isOpen_univ (subset_univ _)) trivial
    exact False.elim h'
  exact congrArg mark (Mark.antisymm (mark_le.mp h) hn)

private theorem unmarked (x : X) : ¬marked (old x) := by
  rintro ⟨U,ho,hx,h⟩
  obtain ⟨W,hw,he⟩ := isOpen_induced_iff.mp ho.1
  have hx' : x.val ∈ W := show x ∈ HofmannLawsonSpace.val ⁻¹' W from he.symm ▸ hx
  obtain ⟨V,O,-,ho',hxv,hxo,hs⟩ := isOpen_prod_iff.mp hw _ _ hx'
  obtain ⟨a,ha,rfl⟩ := LowerOpenUnit.isOpen_iff.mp ho'
  obtain ⟨y,hy,hy',hp⟩ := exists_matching_lowerOpenUnit x.val.1.val
    x.val.2.val.property.1.le hxo ha.2
  let z : X := ⟨(x.val.1,y),hp⟩
  have hz : z ∈ old ⁻¹' U := he ▸ (show z ∈ HofmannLawsonSpace.val ⁻¹' W from hs ⟨hxv,hy'⟩)
  have hz' : SpecLE z x := specLE_iff.mpr ⟨rfl,hy.le⟩
  have heq : z = x := old.inj (h _ hz (old_le.mpr hz'))
  exact hy.ne (congrArg (fun w : X ↦ w.val.2.val.val) heq.symm)

private theorem move_marked (e : Space ≃ₜ Space) {p : Space} (hp : marked p) :
    marked (e p) := by
  obtain ⟨U,hu,hp,h⟩ := hp
  refine ⟨_,hu.preimage e.symm.continuous,by simpa using hp,fun q hq h' ↦ ?_⟩
  have hl := h'.map e.symm.continuous
  rw [e.symm_apply_apply] at hl
  exact e.symm.injective (by simpa using h _ hq hl)

private theorem move_old (e : Space ≃ₜ Space) (x : X) : ∃ y : X, e (old x) = old y := by
  cases h : e (old x) with
  | old y => exact ⟨y,rfl⟩
  | mark m =>
    have hm := move_marked e.symm (marked_mark m)
    rw [← h,e.symm_apply_apply] at hm
    exact (unmarked x hm).elim

private theorem move_mark (e : Space ≃ₜ Space) (m : Mark) :
    ∃ n : Mark, e (mark m) = mark n := by
  have hm := move_marked e (marked_mark m)
  cases h : e (mark m) with
  | mark n => exact ⟨n,rfl⟩
  | old y => exact (unmarked y (h ▸ hm)).elim

private theorem action (e : Space ≃ₜ Space) :
    ∃ g : Mark ≃ Mark, (∀ m, e (mark m) = mark (g m)) ∧
      ∀ m n, (g m).below (g n) ↔ m.below n := by
  choose f hf using move_mark e
  choose r hr using move_mark e.symm
  have hl : Function.LeftInverse r f := fun m ↦ mark.inj <| by rw [← hr,← hf,e.symm_apply_apply]
  have hri : Function.RightInverse r f := fun m ↦ mark.inj <| by rw [← hf,← hr,e.apply_symm_apply]
  refine ⟨⟨f,r,hl,hri⟩,hf,fun m n ↦ ?_⟩
  change (f m).below (f n) ↔ _
  rw [← mark_le,← mark_le,← hf,← hf]
  exact ⟨fun h ↦ by simpa using h.map e.symm.continuous,fun h ↦ h.map e.continuous⟩

namespace Mark

private theorem tip_character (m : Mark) :
    (∀ q, m.below q → q = m) ↔ ∃ b, m = tip b := by
  constructor
  · intro h
    obtain ⟨b,hb⟩ := m.nonempty
    exact ⟨b,(h _ (tip_iff.mpr hb)).symm⟩
  rintro ⟨b,rfl⟩ q h
  apply antisymm _ h
  obtain ⟨c,hc⟩ := q.nonempty
  obtain rfl : c = b := h.1 hc
  exact tip_iff.mpr hc

private theorem iso_tip {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (b : Label) :
    ∃ c : Label, g (tip b) = tip c := by
  apply (tip_character _).mp
  intro q hq
  obtain ⟨m,rfl⟩ := g.surjective q
  exact congrArg g ((tip_character _).mpr ⟨b,rfl⟩ m ((hg _ _).mp hq))

private theorem same_branch {m : Mark} {b : Label} :
    m.supp = {b} ↔ ∃ j, m = stem b j := by
  constructor
  · intro h
    cases m with
    | stem c j =>
      obtain rfl : c = b := singleton_eq_singleton_iff.mp h
      exact ⟨j,rfl⟩
    | fork s hf hs =>
      change s = {b} at h
      exact (hs (h.symm ▸ subsingleton_singleton)).elim
  rintro ⟨j,rfl⟩
  rfl

private theorem stem_inj {b : Label} : Function.Injective (stem b) := by
  intro i j h
  exact Fin.ext (congrArg level h)

private theorem carry_axis {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) (i : Fin (height b + 1)) :
    ∃ j, g (stem b i) = stem c j := by
  apply same_branch.mp
  ext d
  rw [← tip_iff]
  obtain ⟨m,hm⟩ := g.surjective (tip d)
  obtain ⟨a,rfl⟩ := (tip_character m).mp (by
    intro q hq
    apply g.injective
    apply (tip_character _).mpr ⟨d,hm⟩
    exact (hg _ _).mpr hq)
  rw [← hm,hg,tip_iff]
  change a ∈ ({b} : Set Label) ↔ d ∈ ({c} : Set Label)
  constructor
  · rintro (rfl : a = b)
    exact singleton_eq_singleton_iff.mp (congrArg supp (hm.symm.trans h))
  intro hd
  have he := g.injective (hm.trans ((congrArg tip (show d = c from hd)).trans h.symm))
  exact singleton_eq_singleton_iff.mp (congrArg supp he)


private theorem inverse_order {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (m n) :
    (g.symm m).below (g.symm n) ↔ m.below n := by
  rw [← hg]
  simp only [Equiv.apply_symm_apply]

private theorem same_height {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b c : Label}
    (h : g (tip b) = tip c) : height b = height c := by
  choose f hf using carry_axis hg h
  choose r hr using carry_axis (inverse_order hg) (g.symm_apply_eq.mpr h.symm)
  have hi : Function.Injective f := fun i j e ↦ stem_inj (g.injective
    ((hf i).trans ((congrArg _ e).trans (hf j).symm)))
  have hj : Function.Injective r := fun i j e ↦ stem_inj (g.symm.injective
    ((hr i).trans ((congrArg _ e).trans (hr j).symm)))
  simpa using le_antisymm (Fintype.card_le_of_injective f hi) (Fintype.card_le_of_injective r hj)

private theorem stem_increases {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) {b : Label}
    (h : g (tip b) = tip b) (i : Fin (height b + 1)) :
    (g (stem b i)).below (stem b i) := by
  choose f hf using carry_axis hg h
  have hm : StrictMono f := by
    intro a c hlt
    have hle : (g (stem b c)).below (g (stem b a)) :=
      (hg _ _).mpr ⟨subset_rfl,fun _ ↦ hlt.le⟩
    rw [hf,hf] at hle
    refine lt_of_le_of_ne (hle.2 subsingleton_singleton) fun he ↦ hlt.ne ?_
    exact stem_inj (g.injective ((hf a).trans ((congrArg _ he).trans (hf c).symm)))
  rw [hf]
  exact ⟨subset_rfl,fun _ ↦ hm.le_apply⟩

private theorem rigid {g : Mark ≃ Mark}
    (hg : ∀ m n, (g m).below (g n) ↔ m.below n) (ht : ∀ b, g (tip b) = tip b)
    (m : Mark) : g m = m := by
  have hs : (g m).supp = m.supp := by
    ext b
    rw [← tip_iff, ← tip_iff, ← ht b, hg, ht]
  cases m with
  | stem b j =>
    apply antisymm (stem_increases hg (ht b) j)
    rw [← inverse_order hg, g.symm_apply_apply]
    exact stem_increases (inverse_order hg) (g.symm_apply_eq.mpr (ht b).symm) j
  | fork s hf h =>
    exact antisymm ⟨hs.ge,fun hh ↦ (h (hh.anti hs.ge)).elim⟩ ⟨hs.le,fun hh ↦ (h hh).elim⟩

end Mark

private theorem code_eq {b c : Label} (h : height b = height c) :
    b.2 = c.2 ∧ (b.1 ∈ basis b.2 ↔ c.1 ∈ basis c.2) := by
  unfold height at h
  split_ifs at h <;> constructor <;> first | omega | tauto

private theorem xeq {x y : X} (h : SpecLE x y) (k : SpecLE y x) : x = y := by
  apply HofmannLawsonSpace.ext
  apply Prod.ext (specLE_iff.mp h).1
  exact LowerOpenUnit.ext (Subtype.ext (le_antisymm (specLE_iff.mp k).2 (specLE_iff.mp h).2))

private theorem tip_image (e : Space ≃ₜ Space) {b c : Label} {y : X}
    (ht : e (mark (Mark.tip b)) = mark (Mark.tip c)) (hy : e (old b.1) = old y) : c.1 = y := by
  have h := (tip_le.mpr (specLE_refl b.1)).map e.continuous
  rw [ht,hy] at h
  obtain ⟨x,hx⟩ := move_old e.symm c.1
  have k := (tip_le.mpr (specLE_refl c.1)).map e.symm.continuous
  rw [← ht,e.symm_apply_apply,hx] at k
  have hl := (old_le.mpr (tip_le.mp k)).map e.continuous
  rw [hy,← hx,e.apply_symm_apply] at hl
  exact xeq (tip_le.mp h) (old_le.mp hl)

private theorem by_basis {x y : X} (h : ∀ n, x ∈ basis n → y ∈ basis n) :
    SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hu hx
  obtain ⟨_,⟨n,rfl⟩,hn,hs⟩ := basis_good.exists_subset_of_mem_open hx hu
  exact hs (h n hn)

private instance : RigidSpace Space where
  out e := by
    obtain ⟨g,hg,ho⟩ := action e
    have old_fixed (x : X) : e (old x) = old x := by
      obtain ⟨y,hy⟩ := move_old e x
      have coded (n : ℕ) : x ∈ basis n ↔ y ∈ basis n := by
        obtain ⟨c,hc⟩ := Mark.iso_tip ho (x,n)
        have hy' := tip_image e ((hg _).trans (congrArg mark hc)) hy
        obtain ⟨he,hh⟩ := code_eq (Mark.same_height ho hc)
        rw [hy',← he] at hh
        exact hh
      exact hy.trans (congrArg old (xeq (by_basis fun n ↦ (coded n).mpr)
        (by_basis fun n ↦ (coded n).mp)))
    have tip_fixed (b : Label) : g (Mark.tip b) = Mark.tip b := by
      obtain ⟨c,hc⟩ := Mark.iso_tip ho b
      have h := tip_image e ((hg _).trans (congrArg mark hc)) (old_fixed b.1)
      exact hc.trans (congrArg _ (Prod.ext h (code_eq (Mark.same_height ho hc)).1.symm))
    ext p
    cases p with
    | old x => exact old_fixed x
    | mark m => exact (hg m).trans (congrArg mark (Mark.rigid ho tip_fixed m))

/-- TBE-OP-10972. The marker chains force rigidity. -/
public theorem op10972 : Curated100Frontier10972 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

/-- TBE-OP-10974. The rigid space is not locally compact. -/
public theorem op10974 : Curated100Frontier10974 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,fun _ ↦ space_bad inferInstance⟩

/-- TBE-OP-11016. The same example is ultraconnected. -/
public theorem op11016 : Curated100Frontier11016 :=
  ⟨Space,inferInstance,inferInstance,inferInstance,space_bad⟩

end

end TopologyByExample.OpenProblems.Solutions.HofmannLawsonCovers

end _Consolidated_001

-- Source: JoinCover.lean
section _Consolidated_002

/-!
# A finite space with torsion and nonabelian fundamental group

Use the nonempty face poset of the join of three copies of the symmetric
group on three letters. A face contains at most one vertex of each colour.
Translation of all labels by a group element gives a covering over the
orbit space. Indeed no nonidentity translate of a face can have a common
extension with the original face.

Join a fixed vertex to each translate by a path using only two colours.
The projected loops realize every group element under monodromy. For a
transposition, concatenating the path with its translate gives a closed
lift of the square. It contracts in the cone obtained by allowing one
fixed vertex of the third colour. Thus the projected loop has order two.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.JoinCover

open FrontierMined Topology.IsUpperSet

private abbrev G := Equiv.Perm (Fin 3)

@[ext] private structure Face where
  pts : Set (Fin 3 × G)
  ne : pts.Nonempty
  single : ∀ i g h, (i, g) ∈ pts → (i, h) ∈ pts → g = h

private instance : Finite Face := Finite.of_injective Face.pts (fun _ _ h ↦ Face.ext h)
private instance : PartialOrder Face := PartialOrder.lift Face.pts fun _ _ h ↦ Face.ext h
private instance : TopologicalSpace Face := Topology.upperSet _
private instance : Topology.IsUpperSet Face := ⟨rfl⟩

private def shift (g : G) (x : Face) : Face where
  pts := {p | (p.1, g⁻¹ * p.2) ∈ x.pts}
  ne := by
    obtain ⟨⟨i, a⟩, ha⟩ := x.ne
    exact ⟨(i, g * a), by simp [ha]⟩
  single i a b ha hb := mul_left_cancel (x.single i (g⁻¹ * a) (g⁻¹ * b) ha hb)

private instance : MulAction G Face where
  smul := shift
  one_smul x := by
    apply Face.ext
    ext ⟨i, g⟩
    change (i, (1 : G)⁻¹ * g) ∈ x.pts ↔ _
    simp only [inv_one, one_mul]
  mul_smul g h x := by
    apply Face.ext
    ext ⟨i, a⟩
    change (i, (g * h)⁻¹ * a) ∈ x.pts ↔ (i, h⁻¹ * (g⁻¹ * a)) ∈ x.pts
    simp only [mul_inv_rev, mul_assoc]

private theorem monotone_shift (g : G) : Monotone (fun x : Face ↦ g • x) :=
  fun _ _ h _ ha ↦ h ha

private instance : ContinuousConstSMul G Face where
  continuous_const_smul g := continuous_def.mpr fun _ hu ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp hu (monotone_shift g h) hx

private abbrev X := Quotient (MulAction.orbitRel G Face)
private def q : Face → X := Quotient.mk _

private theorem free (g : G) (x y : Face) (h : x ≤ y) (k : g • x ≤ y) : g = 1 := by
  obtain ⟨⟨i, a⟩, ha⟩ := x.ne
  have hg : (i, g * a) ∈ (g • x).pts := by
    change (i, g⁻¹ * (g * a)) ∈ x.pts
    simpa only [inv_mul_cancel_left] using ha
  exact mul_right_cancel ((y.single i _ _ (k hg) (h ha)).trans (one_mul _).symm)

private theorem cover : IsQuotientCoveringMap q G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  toContinuousConstSMul := inferInstance
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    have ho : IsOpen (Ici x) := isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)
    refine ⟨_, ho.mem_nhds self_mem_Ici, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hx⟩
    exact free g x (g • y) hx (monotone_shift g hy)

private def vertex (i : Fin 3) (g : G) : Face where
  pts := {(i, g)}
  ne := singleton_nonempty _
  single _ _ _ ha hb := congrArg Prod.snd ((mem_singleton_iff.mp ha).trans
    (mem_singleton_iff.mp hb).symm)

private def addVertex (x : Face) (i : Fin 3) (g : G)
    (h : ∀ a, (i, a) ∈ x.pts → a = g) : Face where
  pts := insert (i, g) x.pts
  ne := ⟨_, mem_insert _ _⟩
  single := by
    intro k a b ha hb
    rcases ha with ha | ha
    · cases ha
      rcases hb with hb | hb
      · cases hb; rfl
      · exact (h _ hb).symm
    · rcases hb with hb | hb
      · cases hb; exact h _ ha
      · exact x.single _ _ _ ha hb


private def base : Set Face := {x | ∀ g : G, (2, g) ∉ x.pts}
private def cone : Set Face := {x | ∀ g : G, (2, g) ∈ x.pts → g = 1}

private def apex : cone :=
  ⟨vertex 2 1, fun _ h ↦ congrArg Prod.snd (mem_singleton_iff.mp h)⟩

private def raise (x : cone) : cone :=
  ⟨addVertex x.val 2 1 x.property, fun _ h ↦ h.elim
    (fun e ↦ congrArg Prod.snd e) (x.property _)⟩

private theorem spec {s : Set Face} {x y : s} : x ⤳ y ↔ y.val ≤ x.val :=
  (subtype_specializes_iff _ _).trans specializes_iff_le

private instance : ContractibleSpace cone := by
  have hc : Continuous raise := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_specializes.mpr ?_
    intro x y h hy
    refine (spec.mpr (show (raise y).val ≤ (raise x).val from ?_)).mem_open hu hy
    exact insert_subset_insert (spec.mp h)
  let f : C(cone, cone) := ⟨raise, hc⟩
  refine (contractible_iff_id_nullhomotopic cone).mpr ⟨apex, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (subset_insert _ _)
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))

private def v (g : G) : base :=
  ⟨vertex 0 g, by simp [base, vertex]⟩

private def w : base := ⟨vertex 1 1, by simp [base, vertex]⟩

private theorem joined (g : G) : Joined (v g) w := by
  let e : base := ⟨addVertex w.val 0 g (by simp [w, vertex]), by
    simp [base, addVertex, w, vertex]⟩
  have ha : e ⤳ v g := spec.mpr (singleton_subset_iff.mpr (mem_insert _ _))
  have hb : e ⤳ w := spec.mpr (subset_insert _ _)
  exact (ha.joinedIn (F := univ) trivial trivial).joined.symm.trans
    (hb.joinedIn (F := univ) trivial trivial).joined

private def up (g : G) (x : base) : cone :=
  ⟨g • x.val, fun a h ↦ (x.property (g⁻¹ * a) h).elim⟩

private theorem up_cont (g : G) : Continuous (up g) :=
  ((continuous_const_smul g).comp continuous_subtypeVal).subtype_mk _

private def π : C(cone, X) := ⟨fun x ↦ q x.val,
  cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private def b := q (v 1).val

private theorem up_vertex (g h : G) : up g (v h) = up (g*h) (v 1) := by
  apply Subtype.ext
  change g • (vertex 0 h) = (g*h) • (vertex 0 1)
  rw [mul_smul]
  congr 1
  apply Face.ext
  ext ⟨i, a⟩
  change (i, a) ∈ (vertex 0 h).pts ↔ (i, h⁻¹ * a) ∈ (vertex 0 1).pts
  simp only [vertex, Fin.isValue, mem_singleton_iff, Prod.mk.injEq, eq_comm, inv_mul_eq_one]

private theorem up_base (g : G) : b = π (up g (v 1)) := (cover.map_smul g).symm


private noncomputable def walk (g : G) : Path (v 1) (v g) :=
  ((joined 1).trans (joined g).symm).somePath

private def out : C(base, X) :=
  ⟨fun x ↦ q x.val, cover.isCoveringMap.continuous.comp continuous_subtypeVal⟩

private theorem out_vertex (g : G) : b = out (v g) := by
  have he := congrArg π (up_vertex 1 g)
  rw [one_mul] at he
  exact ((up_base g).trans he.symm).trans (cover.map_smul 1)

private noncomputable def loop (g : G) : Path b b :=
  ((walk g).map out.continuous).cast rfl (out_vertex g)

private noncomputable def lift (g : G) : FundamentalGroup X b :=
  FundamentalGroup.fromPath (.mk (loop g))

private noncomputable def φ : FundamentalGroup X b →* Gᵐᵒᵖ :=
  cover.fundamentalGroupToMulOpposite ⟨(v 1).val, rfl⟩

private theorem image (g : G) : φ (lift g) = MulOpposite.op g := by
  let γ : C(unitInterval, Face) :=
    ⟨fun t ↦ (walk g t).val, continuous_subtypeVal.comp (walk g).continuous⟩
  refine cover.fundamentalGroupToMulOpposite_apply_mk_eq (Γ := γ) (γ := loop g)
    (e := ⟨(v 1).val, rfl⟩) rfl (congrArg Subtype.val (walk g).source) ?_
  have h := congrArg Subtype.val (up_vertex 1 g)
  change (1 : G) • (v g).val = (1*g) • (v 1).val at h
  rw [one_mul, one_smul] at h
  exact (congrArg Subtype.val (walk g).target).trans h

private theorem square (g : G) (h : g * g = 1) : lift g ^ 2 = 1 := by
  let a := up 1 (v 1)
  let d := up g (v 1)
  have e : d = up 1 (v g) := by simpa only [one_mul] using (up_vertex 1 g).symm
  have e' : a = up g (v g) := by rw [up_vertex, h]
  let p : Path a d := ((walk g).map (up_cont 1)).cast rfl e
  let r : Path d a := ((walk g).map (up_cont g)).cast rfl e'
  have hp : (p.map π.continuous).cast (up_base 1) (up_base g) = loop g := by
    ext t
    exact cover.map_smul 1
  have hr : (r.map π.continuous).cast (up_base g) (up_base 1) = loop g := by
    ext t
    exact cover.map_smul g
  have hh : Path.Homotopic (p.trans r) (Path.refl a) :=
    SimplyConnectedSpace.paths_homotopic _ _
  have hm : Path.Homotopic (((p.trans r).map π.continuous).cast (up_base 1) (up_base 1))
      (((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1)) := hh.map π
  rw [Path.map_trans, Path.cast_trans _ _ (up_base 1) (up_base g) (up_base 1), hp, hr] at hm
  have hrfl : ((Path.refl a).map π.continuous).cast (up_base 1) (up_base 1) = Path.refl b := by
    ext t
    exact (up_base 1).symm
  rw [hrfl] at hm
  rw [pow_two]
  exact congrArg FundamentalGroup.fromPath (Path.Homotopic.Quotient.eq.mpr hm)

private def s : G := Equiv.swap 0 1
private def t : G := Equiv.swap 1 2

private theorem torsion : ¬TorsionFreeFundamentalGroupSpace X := by
  intro h
  have he := h.out b (lift s) 2 (by decide) (square s (by decide))
  have hh := image s
  rw [he, map_one] at hh
  exact (show (1 : G) ≠ s by decide) (congrArg MulOpposite.unop hh)

private theorem nonabelian : ¬AbelianFundamentalGroupSpace X := by
  intro h
  have he := congrArg φ (h.out b (lift s) (lift t))
  rw [map_mul, map_mul, image, image] at he
  exact (show t * s ≠ s * t by decide) (congrArg MulOpposite.unop he)


private instance : PSpace X where
  isOpen_of_isGδ S hs := by
    obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iInter hu

private instance : ScatteredSpace X where
  eq_empty_of_preperfect S h := by
    by_contra hs
    obtain ⟨a, ha⟩ := ne_empty_iff_nonempty.mp hs
    obtain ⟨b, rfl⟩ := cover.surjective a
    obtain ⟨x, hx, hm⟩ := (Set.toFinite (q ⁻¹' S)).exists_maximal ⟨b, ha⟩
    have ho : IsOpen (q '' Ici x) := cover.isOpenQuotientMap.isOpenMap _
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    obtain ⟨_, ⟨⟨y, hy, rfl⟩, hys⟩, ne⟩ := accPt_iff_nhds.mp (h (q x) hx) _
      (ho.mem_nhds (mem_image_of_mem q self_mem_Ici))
    exact ne (congrArg q (le_antisymm (hm hys hy) hy))

private theorem small : #X < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8642. Finite, with torsion in the fundamental group. -/
theorem op8642 : Curated100Frontier8642 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-8899. Finite, with nonabelian fundamental group. -/
theorem op8899 : Curated100Frontier8899 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-9461. A countable dispersion set and torsion in the fundamental group. -/
theorem op9461 : Curated100Frontier9461 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-9738. Countable, with torsion in the fundamental group. -/
theorem op9738 : Curated100Frontier9738 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10145. Size below the continuum, with torsion in the fundamental group. -/
theorem op10145 : Curated100Frontier10145 :=
  ⟨X, inferInstance, small, torsion⟩

/-- TBE-OP-10147. A $P$-space, with torsion in the fundamental group. -/
theorem op10147 : Curated100Frontier10147 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10149. Size below the continuum, with nonabelian fundamental group. -/
theorem op10149 : Curated100Frontier10149 :=
  ⟨X, inferInstance, small, nonabelian⟩

/-- TBE-OP-10151. A $P$-space, with nonabelian fundamental group. -/
theorem op10151 : Curated100Frontier10151 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10153. Nonabelian fundamental group, not admitting a nontrivial convergent sequence. -/
theorem op10153 : Curated100Frontier10153 :=
  ⟨X, inferInstance, nonabelian, CompactHausdorff.finite_not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10159. No nontrivial convergent sequence, with torsion in the fundamental group. -/
theorem op10159 : Curated100Frontier10159 :=
  ⟨X, inferInstance, CompactHausdorff.finite_not_hasNontrivialConvergentSequence, torsion⟩

/-- TBE-OP-10181. Alexandrov, with torsion in the fundamental group. -/
theorem op10181 : Curated100Frontier10181 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10183. Anticompact, with torsion in the fundamental group. -/
theorem op10183 : Curated100Frontier10183 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10184. Alexandrov, with nonabelian fundamental group. -/
theorem op10184 : Curated100Frontier10184 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10185. Anticompact, with nonabelian fundamental group. -/
theorem op10185 : Curated100Frontier10185 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10187. Countable, with nonabelian fundamental group. -/
theorem op10187 : Curated100Frontier10187 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10507. Noetherian, with torsion in the fundamental group. -/
theorem op10507 : Curated100Frontier10507 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10509. Noetherian, with nonabelian fundamental group. -/
theorem op10509 : Curated100Frontier10509 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

/-- TBE-OP-10900. Scattered, with torsion in the fundamental group. -/
theorem op10900 : Curated100Frontier10900 :=
  ⟨X, inferInstance, inferInstance, torsion⟩

/-- TBE-OP-10904. Scattered, with nonabelian fundamental group. -/
theorem op10904 : Curated100Frontier10904 :=
  ⟨X, inferInstance, inferInstance, nonabelian⟩

end

end TopologyByExample.OpenProblems.Solutions.JoinCover

end _Consolidated_002

-- Source: NoetherianSemiregularNotNormal.lean
section _Consolidated_003

/-!
# A Noetherian semiregular space that is not normal

Let `P` be the five-point poset with minimal elements `a`, `b` and maximal elements `c₁`, `c₂`,
`c₃`, ordered by `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`, with the topology whose open sets
are the upper sets. The space is finite, hence Noetherian. The smallest neighbourhood `Ici x` of
each point `x` is regular open, so the regular open sets form a base and the space is
semiregular. The points `a` and `b` are closed, but every open set containing `a` and every open
set containing `b` contain `c₂`, so the space is not normal, and in particular not completely
normal. This answers TBE-OP-9426 and TBE-OP-9885 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal

open FrontierMined

/-- The five-point poset with `a < c₁`, `a < c₂`, `b < c₂` and `b < c₃`. -/
inductive FivePoint : Type
  /-- The minimal point below `c₁` and `c₂`. -/
  | a
  /-- The minimal point below `c₂` and `c₃`. -/
  | b
  /-- The maximal point above `a` only. -/
  | c₁
  /-- The maximal point above both `a` and `b`. -/
  | c₂
  /-- The maximal point above `b` only. -/
  | c₃
  deriving DecidableEq, Fintype

namespace FivePoint

/-- The order relation of `FivePoint`, as a Boolean function. -/
def leB : FivePoint → FivePoint → Bool
  | a, a | b, b | c₁, c₁ | c₂, c₂ | c₃, c₃ => true
  | a, c₁ | a, c₂ | b, c₂ | b, c₃ => true
  | _, _ => false

instance : PartialOrder FivePoint where
  le x y := leB x y = true
  le_refl x := by cases x <;> rfl
  le_trans x y z := by cases x <;> cases y <;> cases z <;> decide
  le_antisymm x y := by cases x <;> cases y <;> decide

instance : DecidableRel (α := FivePoint) (· ≤ ·) := fun x y ↦
  inferInstanceAs (Decidable (leB x y = true))

/-- `FivePoint` carries the upper set topology. -/
instance : TopologicalSpace FivePoint := Topology.upperSet FivePoint

instance : Topology.IsUpperSet FivePoint := ⟨rfl⟩

/-- In the upper set topology, a point lies in the interior of the closure of `s` if and only
if every point above it lies below some point of `s`. -/
theorem mem_interior_closure_iff {s : Set FivePoint} {x : FivePoint} :
    x ∈ interior (closure s) ↔ ∀ y, x ≤ y → ∃ z ∈ s, y ≤ z := by
  rw [← compl_compl (interior _), ← closure_compl, mem_compl_iff,
    Topology.IsUpperSet.closure_eq_lowerClosure, Topology.IsUpperSet.closure_eq_lowerClosure]
  simp only [SetLike.mem_coe, mem_lowerClosure, mem_compl_iff, not_exists, not_and]
  refine forall_congr' fun y ↦ ⟨fun h hxy ↦ ?_, fun h hs hxy ↦ ?_⟩
  · by_contra hne
    exact h (fun z hz hyz ↦ hne ⟨z, hz, hyz⟩) hxy
  · obtain ⟨z, hz, hyz⟩ := h hxy
    exact hs z hz hyz

/-- The smallest neighbourhood of each point is regular open. -/
theorem interior_closure_Ici (x : FivePoint) : interior (closure (Ici x)) = Ici x := by
  ext y
  rw [mem_interior_closure_iff, mem_Ici]
  simp only [mem_Ici]
  revert x y
  decide

instance : SemiregularSpace FivePoint := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun u hu ↦ ?_) fun x u hx hu ↦ ?_⟩
  · rw [← show interior (closure u) = u from hu]
    exact isOpen_interior
  · refine ⟨Ici x, interior_closure_Ici x, self_mem_Ici, fun y hy ↦ ?_⟩
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu) hy hx

/-- `FivePoint` is not normal: the closed points `a` and `b` have no disjoint neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace FivePoint := by
  intro h
  have hclosed (x : FivePoint) (hx : ∀ y, y ≤ x → y = x) : IsClosed ({x} : Set FivePoint) :=
    Topology.IsUpperSet.isClosed_iff_isLower.2 fun y z hzy hy ↦ by
      rw [mem_singleton_iff] at hy ⊢
      subst hy
      exact hx z hzy
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    normal_separation (hclosed a (by decide)) (hclosed b (by decide))
      (disjoint_singleton.2 (by decide))
  have hU' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU
  have hV' := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV
  have h₁ : c₂ ∈ U := hU' (show a ≤ c₂ by decide) (haU rfl)
  have h₂ : c₂ ∈ V := hV' (show b ≤ c₂ by decide) (hbV rfl)
  exact hUV.notMem_of_mem_left h₁ h₂

end FivePoint

open FivePoint

/-- TBE-OP-9426. There is a Noetherian semiregular space that is not normal. -/
theorem op9426 : Curated100Frontier9426 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance, not_normalSpace⟩

/-- TBE-OP-9885. There is a Noetherian semiregular space that is not completely normal. -/
theorem op9885 : Curated100Frontier9885 :=
  ⟨FivePoint, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_normalSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.NoetherianSemiregularNotNormal

end

end _Consolidated_003

-- Source: PerfectNormalSequences.lean
section _Consolidated_004

/-!
# Sequences in perfectly normal spaces: two catalogue statements

Both statements below ask for a perfectly normal space, with no T₁ assumption, in which sequences
fail to do what they do when points are Gδ. Neither exists, because in a perfectly normal space the
closure of every point is a Gδ set, which is all the classical arguments need
(`TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace` and
`TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace`).

* `op10489`: there is no perfectly normal radial space that is not sequential.
* `op10679`: there is no perfectly normal space with an infinite compact subset and no nontrivial
  convergent sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

open FrontierMined

/-- TBE-OP-10489 is false: a perfectly normal radial space is Fréchet–Urysohn, hence
sequential. -/
theorem op10489 : ¬Curated100Frontier10489 := by
  rintro ⟨X, _, _, _, hseq⟩
  have := RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace (X := X)
  exact hseq inferInstance

/-- TBE-OP-10679 is false: a perfectly normal space with an infinite compact subset has a
nontrivial convergent sequence. -/
theorem op10679 : ¬Curated100Frontier10679 := by
  rintro ⟨X, _, _, hac, hseq⟩
  exact hseq (hasNontrivialConvergentSequence_of_not_anticompactSpace hac)

end TopologyByExample.OpenProblems.Solutions.PerfectNormalSequences

end

end _Consolidated_004

-- Source: RadialChains.lean
section _Consolidated_005

/-!
# Radiality from linearly ordered open sets

In a hereditarily connected space all open sets are comparable. Each point
therefore has a well-ordered decreasing neighbourhood base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RadialChains

open FrontierMined

/-- The Scott space of ω₁ + 1 is Noetherian and radial but lacks countable tightness. -/
theorem op10488 : Curated100Frontier10488 :=
  (by
    have := OmegaOneSuccScottSpace.hereditarilyConnected
    have := HereditarilyConnectedSpace.wellBased_chain (X := OmegaOneSuccScottSpace)
    exact ⟨OmegaOneSuccScottSpace, inferInstance, inferInstance, RadialMore.radial,
      fun _ ↦ omegaOneSuccScottSpace_not_countablyTightSpace
        CompactHausdorff.sequential_countablyTight⟩)

/-- Every completely normal hyperconnected space is hereditarily connected, hence radial. -/
theorem op11105 : ¬Curated100Frontier11105 := by
  rintro ⟨X, _, _, _, hn⟩
  have := hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace (X := X)
  have := HereditarilyConnectedSpace.wellBased_chain (X := X)
  exact hn RadialMore.radial

end TopologyByExample.OpenProblems.Solutions.RadialChains

end

end _Consolidated_005

-- Source: RealPowers.lean
section _Consolidated_006

/-!
# Real powers as contractible groups

The continuum power contains a closed copy of the corresponding power
of the discrete natural numbers. The latter already fails countable
metacompactness. For a copy of βℕ take the power indexed by all
continuous real functions on βℕ and use the evaluation embedding.
Both products admit coordinatewise addition and scalar contraction,
and products of open intervals give arc-connected neighbourhoods.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.RealPowers

open FrontierMined

private abbrev X := RealsContinuumPower
private abbrev Y := C(Ultrafilter ℕ, ℝ) → ℝ

private instance (ι : Type) : AdmitsTopologicalGroupStructure (ι → ℝ) :=
  ⟨inferInstanceAs (Group (Multiplicative (ι → ℝ))),
    inferInstanceAs (IsTopologicalGroup (Multiplicative (ι → ℝ)))⟩

private instance (ι : Type) : InjectivelyPathConnectedSpace (ι → ℝ) :=
  injectivelyPathConnectedSpace_of_real_vector_space

private instance (ι : Type) : LocallyInjectivelyPathConnectedSpace (ι → ℝ) := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  have : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  exact locallyInjectivelyPathConnectedSpace_pi

private instance : ContainsBetaNat Y :=
  ⟨realEvaluation, RealcompactSpace.isClosedEmbedding_realEvaluation.isEmbedding⟩

private theorem bad : ¬CountablyMetacompactSpace X :=
  RealsContinuumPower.not_countablyMetacompactSpace

private theorem not_para : ¬CountablyParacompactSpace X := fun _ ↦ bad inferInstance

private theorem not_meta : ¬MetacompactSpace X := fun _ ↦ bad inferInstance

private theorem not_full : ¬FullyT4Space X :=
  fun _ ↦ RealsContinuumPower.not_normalSpace inferInstance

private theorem not_hered : ¬HereditarilyParacompactSpace X := by
  intro _
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact not_meta inferInstance

private theorem not_tight : ¬CountablyTightSpace Y :=
  CompactHausdorff.containsBetaNat_not_countablyTight

public section

/-- TBE-OP-8502. Topological group, contractible, not countably metacompact. -/
theorem op8502 : Curated100Frontier8502 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-8560. Topological group, contractible, not countably paracompact. -/
theorem op8560 : Curated100Frontier8560 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-8782. Topological group, simply connected, not fully T₄. -/
theorem op8782 : Curated100Frontier8782 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-8970. Topological group, simply connected, not hereditarily paracompact. -/
theorem op8970 : Curated100Frontier8970 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_hered⟩

/-- TBE-OP-9050. Topological group, contractible, not metacompact. -/
theorem op9050 : Curated100Frontier9050 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-9052. Topological group, simply connected, not countably metacompact. -/
theorem op9052 : Curated100Frontier9052 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9144. Topological group, contractible, not fully T₄. -/
theorem op9144 : Curated100Frontier9144 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-9200. Topological group, contains βℕ, contractible. -/
theorem op9200 : Curated100Frontier9200 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9318. Topological group, simply connected, not countably paracompact. -/
theorem op9318 : Curated100Frontier9318 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9543. Topological group, contains βℕ, simply connected. -/
theorem op9543 : Curated100Frontier9543 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9544. Topological group, contractible, not hereditarily paracompact. -/
theorem op9544 : Curated100Frontier9544 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_hered⟩

/-- TBE-OP-9789. Connected, realcompact, not countably metacompact. -/
theorem op9789 : Curated100Frontier9789 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10051. Topological group, arc connected, contains βℕ. -/
theorem op10051 : Curated100Frontier10051 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10054. Topological group, simply connected, not metacompact. -/
theorem op10054 : Curated100Frontier10054 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10063. Arc connected, realcompact, not countably metacompact. -/
theorem op10063 : Curated100Frontier10063 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10189. Topological group, connected, contains βℕ. -/
theorem op10189 : Curated100Frontier10189 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10384. Realcompact, simply connected, not countably metacompact. -/
theorem op10384 : Curated100Frontier10384 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10430. Contractible, realcompact, not countably metacompact. -/
theorem op10430 : Curated100Frontier10430 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10538. Topological group, simply connected, not countably tight. -/
theorem op10538 : Curated100Frontier10538 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10643. Topological group, contains βℕ, locally arc connected. -/
theorem op10643 : Curated100Frontier10643 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10706. Locally arc connected, realcompact, not countably metacompact. -/
theorem op10706 : Curated100Frontier10706 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10720. Topological group, contains βℕ, locally connected. -/
theorem op10720 : Curated100Frontier10720 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10796. Locally connected, realcompact, not countably metacompact. -/
theorem op10796 : Curated100Frontier10796 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10810. Topological group, contractible, not countably tight. -/
theorem op10810 : Curated100Frontier10810 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

end

end TopologyByExample.OpenProblems.Solutions.RealPowers

end _Consolidated_006

-- Source: RealcompactDowkerExample.lean
section _Consolidated_007

/-!
# A realcompact completely normal Dowker space

The marked Balogh space has a continuous countable-to-one map to Cantor space,
which gives hereditary realcompactness. Its initial segments of levels obstruct
countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample

open FrontierMined

/-- The space is completely normal. -/
theorem op10012 : Curated100Frontier10012 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

/-- In particular, the space is normal. -/
theorem op10383 : Curated100Frontier10383 :=
  (by
    have := MarkedBalogh.hereditaryRealcompact
    exact ⟨MarkedBalogh.Space, inferInstance, inferInstance, realcompact_of_hereditary,
      MarkedBalogh.not_countablyMetacompact⟩)

end TopologyByExample.OpenProblems.Solutions.RealcompactDowkerExample

end

end _Consolidated_007

-- Source: TbeOpOmegaOneOmegaTwoPGroup.lean
section _Consolidated_008

/-!
# Solutions to `TBE-OP-10190`, `10911`, `10999`, and witnesses for `10419`, `10814`

`TopologyByExample.OmegaOneOmegaTwoPGroup` is a Hausdorff abelian topological group (hence
homogeneous) whose underlying topology is a P-space (hence sequentially discrete, anticompact, and
without nontrivial convergent sequences) that is not radial. This resolves `TBE-OP-10190`,
`10911` and `10999` positively in ZFC. It also gives alternative ZFC witnesses for `TBE-OP-10419`
and `10814`, whose credited solutions are in `CuratedWitnesses.FragaRodriguesGroup`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPGroup
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

/-- Resolution of `TBE-OP-10190`: `OmegaOneOmegaTwoPGroup` is a non-radial topological P-group. -/
theorem curated100Frontier10190 : Curated100Frontier10190 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure, pSpace, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10419`: `OmegaOneOmegaTwoPGroup` is a non-radial topological
group with no nontrivial convergent sequences. -/
theorem curated100Frontier10419 : Curated100Frontier10419 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    not_hasNontrivialConvergentSequence, not_radialSpace⟩

/-- Alternative witness for `TBE-OP-10814`: `OmegaOneOmegaTwoPGroup` is a non-radial sequentially
discrete topological group. -/
theorem curated100Frontier10814 : Curated100Frontier10814 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    sequentiallyDiscreteSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10911`: `OmegaOneOmegaTwoPGroup` is a non-radial anticompact
topological group. -/
theorem curated100Frontier10911 : Curated100Frontier10911 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, admitsTopologicalGroupStructure,
    anticompactSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10999`: `OmegaOneOmegaTwoPGroup` is a homogeneous non-radial
P-space. -/
theorem curated100Frontier10999 : Curated100Frontier10999 :=
  ⟨OmegaOneOmegaTwoPGroup, inferInstance, homogeneousSpace, pSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPGroup

end

end _Consolidated_008

-- Source: WindingGroup.lean
section _Consolidated_009

/-!
# Local connectedness of contractible and simply connected groups

A contractible topological group is locally path connected. To see why simple
connectedness is insufficient, wind the real line into a countable product of
circles. The periods 1, 2, 3, ... make the map injective. Paths still lift
continuously to the real line, but the inverse map is discontinuous even at
the identity since the factorials converge there.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace Set Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.WindingGroup

open FrontierMined

noncomputable section

private abbrev T := AddCircle (1 : ℝ)

private def wind : ℝ →+ (ℕ → T) where
  toFun x n := ((x / ((n : ℝ) + 1) : ℝ) : T)
  map_zero' := by ext n; simp only [zero_div, QuotientAddGroup.mk_zero, Pi.zero_apply]
  map_add' x y := by ext n; simp only [add_div, QuotientAddGroup.mk_add, Pi.add_apply]

private abbrev G := Multiplicative wind.range

private instance : T2Space G := inferInstanceAs (T2Space wind.range)

private def j (x : ℝ) : G := Multiplicative.ofAdd (wind.rangeRestrict x)

private def coord (n : ℕ) (y : G) : T := y.toAdd.val n

private theorem continuous_coord (n : ℕ) : Continuous (coord n) := by
  exact (continuous_apply n).comp (continuous_subtypeVal.comp continuous_toAdd)

private theorem continuous_j : Continuous j := by
  have h : Continuous wind := continuous_pi fun n ↦
    (AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const ((n : ℝ) + 1))
  exact continuous_ofAdd.comp (h.subtype_mk fun x ↦ ⟨x, rfl⟩)

private theorem coord_zero (x : ℝ) : coord 0 (j x) = (x : T) := by
  change (((x / ((0 : ℕ) + 1 : ℝ)) : ℝ) : T) = _
  simp only [CharP.cast_eq_zero, zero_add, div_one]

private theorem bijective_j : Function.Bijective j := by
  constructor
  · intro x y h
    obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
    have hevent (u : ℝ) : ∀ᶠ n : ℕ in atTop, u / ((n : ℝ) + 1) ∈ e.source := by
      have ht : Tendsto (fun n : ℕ ↦ u / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop (tendsto_atTop_mono
          (f := fun n : ℕ ↦ (n : ℝ)) (fun _ ↦ le_add_of_nonneg_right zero_le_one)
          tendsto_natCast_atTop_atTop)
      exact ht.eventually (e.open_source.eventually_mem h0)
    obtain ⟨n, hx, hy⟩ := ((hevent x).and (hevent y)).exists
    apply (div_left_inj₀ (show (n : ℝ) + 1 ≠ 0 by positivity)).mp
    apply e.injOn hx hy
    rw [← he]
    exact congrArg (coord n) h
  · intro y
    obtain ⟨x, hx⟩ := y.toAdd.property
    exact ⟨x, congrArg Multiplicative.ofAdd (Subtype.ext hx)⟩

private theorem coord_smul (n : ℕ) (y : G) : (n + 1) • coord n y = coord 0 y := by
  obtain ⟨x, rfl⟩ := bijective_j.surjective y
  rw [coord_zero]
  change (n + 1) • (((x / ((n : ℝ) + 1)) : ℝ) : T) = _
  rw [← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_add, Nat.cast_one,
    mul_div_cancel₀ _ (by positivity)]

/-- The zeroth coordinate determines a continuous map from a connected space once its
value at a single point is given. Each other coordinate lifts the zeroth coordinate
through a finite covering of the circle. -/
private theorem unique_lift {X : Type} [TopologicalSpace X] [PreconnectedSpace X]
    {f g : X → G} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x, coord 0 (f x) = coord 0 (g x)) (x₀ : X) (h₀ : f x₀ = g x₀) :
    f = g := by
  have eq (n : ℕ) : coord n ∘ f = coord n ∘ g := by
    apply (AddCircle.isAddQuotientCoveringMap_nsmul_of_ne_zero
      (1 : ℝ) (n + 1)).isCoveringMap.eq_of_comp_eq
      ((continuous_coord n).comp hf) ((continuous_coord n).comp hg) _ x₀
    · exact congrArg (coord n) h₀
    · funext x
      simp only [Function.comp_apply, coord_smul, he]
  funext x
  exact congrArg Multiplicative.ofAdd (Subtype.ext (funext fun n ↦ congrFun (eq n) x))

private theorem path_lift {x y : ℝ} (p : Path (j x) (j y)) :
    ∃ q : Path x y, q.map continuous_j = p := by
  let u : C(I, T) := ⟨coord 0 ∘ p, (continuous_coord 0).comp p.continuous⟩
  have h₀ : u 0 = (x : T) := by change coord 0 (p 0) = _; rw [p.source, coord_zero]
  obtain ⟨v, hv, h⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).exists_path_lifts u x h₀
  have he : j ∘ v = p := by
    apply unique_lift (continuous_j.comp v.continuous) p.continuous _ 0
    · simp only [Function.comp_apply, h, Path.source]
    · intro t
      rw [Function.comp_apply, coord_zero]
      exact congrFun hv t
  have h₁ : v 1 = y := bijective_j.injective ((congrFun he 1).trans p.target)
  exact ⟨⟨v, h, h₁⟩, Path.ext he⟩

private theorem simply : SimplyConnectedSpace G := by
  rw [simply_connected_iff_paths_homotopic']
  refine ⟨bijective_j.surjective.pathConnectedSpace continuous_j, ?_⟩
  intro x y
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  intro p q
  obtain ⟨u, rfl⟩ := path_lift p
  obtain ⟨v, rfl⟩ := path_lift q
  exact (SimplyConnectedSpace.paths_homotopic u v).map ⟨j, continuous_j⟩

private theorem factorial_tendsto :
    Tendsto (fun n : ℕ ↦ j n.factorial) atTop (𝓝 (j 0)) := by
  have ht : Tendsto (fun n : ℕ ↦ wind n.factorial) atTop (𝓝 (wind 0)) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    obtain ⟨k, hk⟩ := Nat.dvd_factorial (Nat.succ_pos i) hn
    rw [map_zero, Pi.zero_apply]
    change (0 : T) = (((n.factorial : ℝ) / ((i : ℝ) + 1) : ℝ) : T)
    rw [hk, Nat.cast_mul, Nat.cast_succ, mul_div_cancel_left₀ _ (by positivity)]
    exact (AddCircle.coe_eq_zero_iff (1 : ℝ)).mpr ⟨k, by simp⟩ |>.symm
  have ht' : Tendsto (fun n : ℕ ↦ wind.rangeRestrict n.factorial) atTop
      (𝓝 (wind.rangeRestrict 0)) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr ht
  exact (continuous_ofAdd.tendsto _).comp ht'

private theorem not_local : ¬ LocallyConnectedSpace G := by
  intro h
  obtain ⟨e, h0, he⟩ := AddCircle.isLocalHomeomorph_coe (1 : ℝ) 0
  let V := e '' (e.source ∩ Iio 1)
  have hV : IsOpen V := e.isOpen_image_of_subset_source (e.open_source.inter isOpen_Iio)
    inter_subset_left
  have hmem : coord 0 (j 0) ∈ V := ⟨0, ⟨h0, zero_lt_one⟩,
    (congrFun he 0).symm.trans (coord_zero 0).symm⟩
  obtain ⟨U, hUV, hU, hU0, hUc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    h (j 0) _ ((hV.preimage (continuous_coord 0)).mem_nhds hmem)
  have : ConnectedSpace U := isConnected_iff_connectedSpace.mp hUc
  let f : U → G := fun u ↦ j (e.symm (coord 0 u))
  have ht (u : U) : coord 0 u ∈ e.target := by
    obtain ⟨x, hx, heq⟩ := hUV u.property
    rw [← heq]
    exact e.map_source hx.1
  have hf : Continuous f := continuous_j.comp <|
    e.continuousOn_symm.comp_continuous ((continuous_coord 0).comp continuous_subtypeVal) ht
  have eq : f = Subtype.val := by
    apply unique_lift hf continuous_subtypeVal _ ⟨j 0, hU0⟩
    · change j (e.symm (coord 0 (j 0))) = j 0
      rw [coord_zero, congrFun he 0, e.left_inv h0]
    · intro u
      change coord 0 (j _) = coord 0 u
      rw [coord_zero, he, e.right_inv (ht u)]
  obtain ⟨n, hn⟩ := (factorial_tendsto.eventually (hU.eventually_mem hU0)).exists
  obtain ⟨x, hx, heq⟩ := hUV hn
  have hh := congrFun eq ⟨j n.factorial, hn⟩
  change j (e.symm (coord 0 (j n.factorial))) = j n.factorial at hh
  rw [← heq, e.left_inv hx.1] at hh
  exact (not_lt.mpr (show (1 : ℝ) ≤ n.factorial by exact_mod_cast Nat.factorial_pos n))
    ((bijective_j.injective hh) ▸ (show x < 1 from hx.2))

private theorem grp : AdmitsTopologicalGroupStructure G := ⟨inferInstance, inferInstance⟩

private theorem homogeneous : HomogeneousSpace G :=
  ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y / x), div_mul_cancel y x⟩⟩

private theorem arc : InjectivelyPathConnectedSpace G := by
  constructor
  intro x y hxy
  obtain ⟨x, rfl⟩ := bijective_j.surjective x
  obtain ⟨y, rfl⟩ := bijective_j.surjective y
  obtain ⟨p, hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := ℝ)).exists_injective_path
    x y (fun h ↦ hxy (congrArg j h))
  exact ⟨p.map continuous_j, bijective_j.injective.comp hp⟩

/-- Adjust a contraction by translation so that the chosen point stays fixed. Compactness
of the time interval keeps all sufficiently nearby trajectories in the prescribed open set. -/
private theorem contractible_group {X : Type} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [ContractibleSpace X] : LocallyPathConnectedSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨a, ⟨H⟩⟩ := id_nullhomotopic X
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hU hx
  let F : I × X → X := fun z ↦ H z / H (z.1, x) * x
  have hf : Continuous F := by unfold F; fun_prop
  have hx' : (univ : Set I) ×ˢ {x} ⊆ F ⁻¹' U := by
    rintro ⟨t,y⟩ ⟨-, rfl : y = x⟩
    simpa [F] using hx
  obtain ⟨s,V,-,hv,hs,hxv,hsub⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hU.preimage hf) hx'
  filter_upwards [hv.mem_nhds (hxv rfl)] with y hy
  let p : Path y x :=
    { toFun t := F (t, y)
      continuous_toFun := hf.comp (continuous_id.prodMk continuous_const)
      source' := by simp only [ContinuousMap.Homotopy.apply_zero, ContinuousMap.id_apply,
          div_mul_cancel, F]
      target' := by simp [F] }
  exact (show JoinedIn U y x from ⟨p, fun t ↦ hsub ⟨hs trivial,hy⟩⟩).symm

/-- TBE-OP-8707. A contractible group is locally path connected. -/
public theorem op8707 : ¬ Curated100Frontier8707 := by
  rintro ⟨X, t, g, h, hn⟩
  have : LocallyPathConnectedSpace X := contractible_group
  exact hn inferInstance

/-- TBE-OP-8736. The winding group is simply connected but fails local connectedness. -/
public theorem op8736 : Curated100Frontier8736 :=
  ⟨G, inferInstance, grp, simply, not_local⟩

/-- TBE-OP-8851. The winding group contains an arc joining each pair of distinct points. -/
public theorem op8851 : Curated100Frontier8851 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), not_local⟩

/-- TBE-OP-8900. Local path connectedness would imply local connectedness. -/
public theorem op8900 : Curated100Frontier8900 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9049. Translation turns a contraction into one fixing a prescribed point. -/
public theorem op9049 : ¬ Curated100Frontier9049 := by
  rintro ⟨X, t, g, h, hn⟩
  exact hn contractible_group

/-- TBE-OP-9113. Local path connectedness fails even with simple connectedness. -/
public theorem op9113 : Curated100Frontier9113 :=
  ⟨G, inferInstance, grp, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9129. Translations give the homogeneous version. -/
public theorem op9129 : Curated100Frontier9129 :=
  ⟨G, inferInstance, homogeneous, simply, fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9264. Local arc connectedness would imply local connectedness. -/
public theorem op9264 : Curated100Frontier9264 :=
  ⟨G, inferInstance, grp, (@TopologyByExample.ArcConnectedSpace.of_injectivelyPathConnectedSpace _ _
      (arc) _), fun _ ↦ not_local inferInstance⟩

/-- TBE-OP-9336. The winding group is homogeneous and simply connected. -/
public theorem op9336 : Curated100Frontier9336 :=
  ⟨G, inferInstance, homogeneous, simply, not_local⟩

end

end TopologyByExample.OpenProblems.Solutions.WindingGroup

end _Consolidated_009
