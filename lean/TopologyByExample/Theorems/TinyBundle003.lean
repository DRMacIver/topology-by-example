/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SparseTwin003

/-!
# `TopologyByExample.Theorems.TinyBundle003`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SparseTwin065
section _Consolidated_001

/-!
# `TopologyByExample.Theorems.SparseTwin065`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FirstCountableGroup
section _Consolidated_001

/-!
# Birkhoff–Kakutani pseudometrizability of first-countable topological groups

We prove that every first-countable topological group is pseudometrizable
(`pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`) via its right uniformity
`IsTopologicalGroup.rightUniformSpace`, and that every pseudometrizable space admits a
`σ`-locally finite base (`sigmaLocallyFiniteBase_of_pseudoMetrizableSpace`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample

/-- Birkhoff–Kakutani theorem: every first-countable topological group is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable
    {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [FirstCountableTopology G] : PseudoMetrizableSpace G := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : (𝓤 G).IsCountablyGenerated := by
    have heq : 𝓤 G = comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) := rfl
    rw [heq]
    infer_instance
  let : PseudoMetricSpace G := UniformSpace.pseudoMetricSpace G
  infer_instance

/-- Every pseudometrizable space admits a `σ`-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_pseudoMetrizableSpace
    {X : Type*} [TopologicalSpace X] [PseudoMetrizableSpace X] :
    SigmaLocallyFiniteBase X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  have href : ∀ n : ℕ, ∃ (V : X → Set X),
      (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧ LocallyFinite V ∧
      ∀ i, V i ⊆ Metric.ball i (1 / ((n : ℝ) + 1)) := by
    intro n
    have hcov : ⋃ x : X, Metric.ball x (1 / ((n : ℝ) + 1)) = univ := by
      rw [eq_univ_iff_forall]
      intro x
      exact mem_iUnion.mpr ⟨x, Metric.mem_ball_self (by positivity)⟩
    exact precise_refinement
      (fun x : X ↦ Metric.ball x (1 / ((n : ℝ) + 1))) (fun _ ↦ Metric.isOpen_ball) hcov
  let B : ℕ → Set (Set X) := fun n ↦ range (href n).choose
  refine ⟨B, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s hs
      rcases mem_iUnion.mp hs with ⟨n, ⟨i, rfl⟩⟩
      exact (href n).choose_spec.1 i
    · intro x U hxU hUopen
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUopen x hxU
      obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
      have hn' : 2 / ((n : ℝ) + 1) < ε := by
        have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hpos]
        have h1 : 2 < (n : ℝ) * ε := (div_lt_iff₀ hε).mp hn
        nlinarith
      have hx_cov : x ∈ ⋃ i, (href n).choose i := by
        rw [(href n).choose_spec.2.1]
        trivial
      rcases mem_iUnion.mp hx_cov with ⟨i, hxi⟩
      have hy := (href n).choose_spec.2.2.2 i
      refine ⟨(href n).choose i, mem_iUnion.mpr ⟨n, ⟨i, rfl⟩⟩, hxi, fun z hz ↦ ?_⟩
      apply hball
      rw [Metric.mem_ball]
      have h1 : dist z i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hz)
      have h2 : dist x i < 1 / ((n : ℝ) + 1) := Metric.mem_ball.mp (hy hxi)
      calc dist z x ≤ dist z i + dist i x := dist_triangle z i x
        _ = dist z i + dist x i := by rw [dist_comm i x]
        _ < 1 / ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1) := add_lt_add h1 h2
        _ = 2 / ((n : ℝ) + 1) := by ring
        _ < ε := hn'
  · intro n x
    obtain ⟨U, hU, hfin⟩ := (href n).choose_spec.2.2.1 x
    refine ⟨U, hU, ?_⟩
    let V := (href n).choose
    have hsub : {b : B n | (b.val ∩ U).Nonempty} ⊆
        (fun i : X ↦ (⟨V i, ⟨i, rfl⟩⟩ : B n)) '' {i | (V i ∩ U).Nonempty} := by
      rintro ⟨s, ⟨i, rfl⟩⟩ hs
      exact ⟨i, hs, rfl⟩
    exact (hfin.image _).subset hsub

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SigmaBasisProduct
section _Consolidated_002

/-!
# Sigma-locally finite bases of binary products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Products of spaces with sigma-locally finite bases have sigma-locally finite bases. -/
theorem sigmaLocallyFiniteBase_prod [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase Y] :
    SigmaLocallyFiniteBase (X × Y) := by
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  obtain ⟨C, hC, hcf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let R (i j : ℕ) (p : B i × C j) := (p.1 : Set X) ×ˢ (p.2 : Set Y)
  refine ⟨⟨fun n ↦ range (R n.unpair.1 n.unpair.2), ?_, ?_⟩⟩
  · convert hB.prod hC using 1
    ext w
    constructor
    · intro hw
      obtain ⟨n, p, rfl⟩ := mem_iUnion.1 hw
      exact ⟨_, mem_iUnion.2 ⟨_, p.1.property⟩, _, mem_iUnion.2 ⟨_, p.2.property⟩, rfl⟩
    · rintro ⟨b, hb, c, hc, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.1 hb
      obtain ⟨j, hj⟩ := mem_iUnion.1 hc
      refine mem_iUnion.2 ⟨Nat.pair i j, ?_⟩
      rw [Nat.unpair_pair]
      exact ⟨(⟨b, hi⟩, ⟨c, hj⟩), rfl⟩
  · intro n
    apply LocallyFinite.on_range
    rintro ⟨x, y⟩
    obtain ⟨u, hu, huf⟩ := hbf n.unpair.1 x
    obtain ⟨v, hv, hvf⟩ := hcf n.unpair.2 y
    refine ⟨u ×ˢ v, prod_mem_nhds hu hv, (huf.prod hvf).subset ?_⟩
    rintro p ⟨z, hz, hzw⟩
    exact ⟨⟨z.1, hz.1, hzw.1⟩, ⟨z.2, hz.2, hzw.2⟩⟩

/-- A product of nonempty spaces has a sigma-locally finite base iff both factors do. -/
theorem sigmaLocallyFiniteBase_prod_iff [Nonempty X] [Nonempty Y] :
    SigmaLocallyFiniteBase (X × Y) ↔ SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  constructor
  · intro h
    exact ⟨sigmaLocallyFiniteBase_of_isInducing
      (isEmbedding_prodMkLeft (Classical.arbitrary Y)).isInducing,
      sigmaLocallyFiniteBase_of_isInducing
        (isEmbedding_prodMkRight (Classical.arbitrary X)).isInducing⟩
  · rintro ⟨hX, hY⟩
    exact sigmaLocallyFiniteBase_prod

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.SigmaLocallyFiniteNormal
section _Consolidated_003

/-!
# Closed cores of sigma-locally finite bases

Taking the union of one layer's basis members whose closures lie in a given
open set produces an open set with closure still in that set. Regularity makes
these countably many sets cover the open set. The resulting separating covers
prove normality, without a Hausdorff assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SigmaLocallyFiniteBase

variable (B : ℕ → Set (Set X))

/-- The union of one basis layer's members whose closures lie in a given set. -/
def innerUnion (n : ℕ) (U : Set X) : Set X :=
  ⋃ b : {b : B n // closure b.val ⊆ U}, b.val.val

/-- The union's closure remains inside the given set. -/
theorem closure_innerUnion_subset (hBf : ∀ n, LocallyFinite (fun b : B n ↦ b.val))
    (n : ℕ) (U : Set X) : closure (innerUnion B n U) ⊆ U := by
  have hf : LocallyFinite (fun b : {b : B n // closure b.val ⊆ U} ↦ b.val.val) :=
    (hBf n).comp_injective
    (Subtype.val_injective (p := fun b : B n ↦ closure b.val ⊆ U))
  rw [innerUnion, hf.closure_iUnion]
  exact iUnion_subset fun b ↦ b.property

/-- The inner unions are open when the original basis members are open. -/
theorem isOpen_innerUnion (hB : IsTopologicalBasis (⋃ n, B n)) (n : ℕ) (U : Set X) :
    IsOpen (innerUnion B n U) :=
  isOpen_iUnion fun b ↦ hB.isOpen (mem_iUnion.2 ⟨n, b.val.property⟩)

/-- Regularity ensures that the inner unions exhaust each open set. -/
theorem subset_iUnion_innerUnion [RegularSpace X] (hB : IsTopologicalBasis (⋃ n, B n))
    {U : Set X} (hU : IsOpen U) : U ⊆ ⋃ n, innerUnion B n U := by
  intro x hx
  obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_closure_subset (hU.mem_nhds hx)
  obtain ⟨n, hn⟩ := mem_iUnion.1 hV
  exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨⟨⟨V, hn⟩, hVU⟩, hxV⟩⟩

end SigmaLocallyFiniteBase

/-- A regular space with a sigma-locally finite basis is normal. -/
theorem normalSpace_of_sigmaLocallyFiniteBase [RegularSpace X] [SigmaLocallyFiniteBase X] :
    NormalSpace X := by
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hc {s t : Set X} (ht : IsClosed t) (hst : Disjoint s t) :
      HasSeparatingCover s t := by
    refine ⟨fun n ↦ SigmaLocallyFiniteBase.innerUnion B n tᶜ, ?_, fun n ↦ ⟨?_, ?_⟩⟩
    · intro x hx
      exact SigmaLocallyFiniteBase.subset_iUnion_innerUnion B hB ht.isOpen_compl
        (disjoint_left.1 hst hx)
    · exact SigmaLocallyFiniteBase.isOpen_innerUnion B hB n tᶜ
    · exact disjoint_left.2 fun _ hx ↦
        SigmaLocallyFiniteBase.closure_innerUnion_subset B hBf n tᶜ hx
  exact ⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.1
    ⟨hc ht hd, hc hs hd.symm⟩⟩

end TopologyByExample

end
end _Consolidated_003

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SpecialPoints
section _Consolidated_002

/-!
# P-points, weak P-points and punctured compact spaces

A P-point has a neighbourhood filter closed under countable intersections.
A weak P-point is outside the closure of every countable set avoiding it.
Removing a weak P-point from a compact Hausdorff space gives an ω-bounded
space; removing a point which is not a P-point prevents strong ω-boundedness.
The point-existence theorem is a separate obligation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- A P-point has a neighbourhood filter closed under countable intersections. -/
def IsPPoint (p : X) : Prop := CountableInterFilter (𝓝 p)

/-- A weak P-point is not a limit of any countable subset avoiding that point. -/
def IsWeakPPoint (p : X) : Prop :=
  ∀ s : Set X, s.Countable → p ∉ s → p ∉ closure s

/-- The subspace obtained by removing a specified point. -/
abbrev Punctured (p : X) := ↥({p}ᶜ : Set X)

/-- Every P-point of a T₁ space is a weak P-point. -/
theorem IsPPoint.isWeakPPoint [T1Space X] {p : X} (hp : IsPPoint p) : IsWeakPPoint p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro s hs hps hcl
  have : Countable s := hs.to_subtype
  have hn : (⋂ x : s, ({x.val}ᶜ : Set X)) ∈ 𝓝 p :=
    countable_iInter_mem.mpr fun x ↦ isOpen_compl_singleton.mem_nhds
      (show p ≠ x.val from fun he ↦ hps (he ▸ x.property))
  have hsc : sᶜ ∈ 𝓝 p := mem_of_superset hn (by
    intro x hx hxs
    exact (mem_iInter.mp hx ⟨x, hxs⟩) rfl)
  obtain ⟨x, hxc, hxs⟩ := mem_closure_iff_nhds.mp hcl _ hsc
  exact hxc hxs

/-- Removing a weak P-point from a compact Hausdorff space preserves compact closures
of countable subsets. -/
theorem IsWeakPPoint.omegaBounded_punctured [CompactSpace X] {p : X}
    (hp : IsWeakPPoint p) (s : Set (Punctured p)) (hs : s.Countable) :
    IsCompact (closure s) := by
  have hpc : p ∉ closure (Subtype.val '' s) := hp _ (hs.image _) (by
    rintro ⟨x, -, hx⟩
    exact x.property hx)
  have hr : closure (Subtype.val '' s) ⊆ range (Subtype.val : Punctured p → X) := by
    intro x hx
    exact ⟨⟨x, fun he ↦ hpc (he ▸ hx)⟩, rfl⟩
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
  exact IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact hr

/-- A punctured compact Hausdorff space is locally compact. -/
theorem locallyCompactSpace_punctured [CompactSpace X] [T2Space X] (p : X) :
    LocallyCompactSpace (Punctured p) := isOpen_compl_singleton.locallyCompactSpace

/-- If every sigma-compact subset of a punctured compact Hausdorff space has compact
closure, then the removed point is a P-point. -/
theorem isPPoint_of_stronglyOmegaBounded_punctured [CompactSpace X] [T2Space X] (p : X)
    (h : ∀ s : Set (Punctured p), IsSigmaCompact s → IsCompact (closure s)) : IsPPoint p := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have : Countable S := hS.to_subtype
  choose V hVU hVo hpV using fun U : S ↦ mem_nhds_iff.mp (hSn U.val U.property)
  let K (U : S) : Set (Punctured p) := Subtype.val ⁻¹' (V U)ᶜ
  have hK (U : S) : IsCompact (K U) := by
    apply IsInducing.subtypeVal.isCompact_preimage' (hVo U).isClosed_compl.isCompact
    intro x hx
    exact ⟨⟨x, fun he ↦ hx (he ▸ hpV U)⟩, rfl⟩
  have hcomp := h (⋃ U : S, K U) (isSigmaCompact_iUnion_of_isCompact K hK)
  have hclosed : IsClosed (Subtype.val '' closure (⋃ U : S, K U)) :=
    (hcomp.image continuous_subtypeVal).isClosed
  have hpnot : p ∉ Subtype.val '' closure (⋃ U : S, K U) := by
    rintro ⟨x, -, hx⟩
    exact x.property hx
  apply mem_of_superset (hclosed.isOpen_compl.mem_nhds hpnot)
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  by_contra hxu
  have hxV : x ∉ V ⟨U, hU⟩ := fun hv ↦ hxu (hVU ⟨U, hU⟩ hv)
  have hxp : x ≠ p := fun he ↦ hxV (he ▸ hpV ⟨U, hU⟩)
  exact hx ⟨⟨x, hxp⟩, subset_closure (mem_iUnion.mpr ⟨⟨U, hU⟩, hxV⟩), rfl⟩

/-- Removing a point that is not a P-point produces a sigma-compact subset without
compact closure. -/
theorem exists_isSigmaCompact_not_isCompact_closure [CompactSpace X] [T2Space X]
    {p : X} (hp : ¬IsPPoint p) :
    ∃ s : Set (Punctured p), IsSigmaCompact s ∧ ¬IsCompact (closure s) := by
  by_contra! h
  exact hp (isPPoint_of_stronglyOmegaBounded_punctured p h)

end TopologyByExample.SpecialPoints
end

end _Consolidated_002
