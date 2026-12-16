/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle08
import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SpaceProperties.Bundle01

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle07`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.OpenLongRayUpper
section _Consolidated_001

/-!
# The upper set topology on the open long ray

For the upper set topology, homeomorphisms are exactly the order automorphisms.
On the open long ray these also coincide with the homeomorphisms for the usual
order topology, so the two spaces share homogeneity and the homeomorphism fixed-point
property. Only the upper set topology fails to be T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Topology Set SpaceProperties.OpenLongRayHomeo

/-- The open long ray with the Alexandrov topology of all upper sets. -/
abbrev OpenLongRayUpper := WithUpperSet OpenLongRay

namespace OpenLongRayUpper

/-- There are two distinct points in the open long ray with its upper set topology. -/
theorem nontrivial : Nontrivial OpenLongRayUpper := inferInstanceAs (Nontrivial OpenLongRay)

/-- The original order on the open long ray is antisymmetric. -/
theorem t0 : T0Space OpenLongRayUpper := by
  constructor
  intro a b hab
  apply WithUpperSet.ofUpperSet.injective
  apply le_antisymm
  · change a ≤ b
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes
  · change b ≤ a
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.specializes

/-- Every point above a given point specializes to it. -/
theorem not_t1 : ¬ T1Space OpenLongRayUpper := by
  intro ht
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  have h : WithUpperSet.toUpperSet b ⤳ WithUpperSet.toUpperSet a :=
    Topology.IsUpperSet.specializes_iff_le.mpr hab.le
  exact hab.ne (WithUpperSet.toUpperSet.injective h.eq.symm)

private def toOrderIso (h : OpenLongRayUpper ≃ₜ OpenLongRayUpper) :
    OpenLongRay ≃o OpenLongRay where
  toEquiv := (WithUpperSet.toUpperSet.trans h.toEquiv).trans WithUpperSet.ofUpperSet
  map_rel_iff' := by
    intro a b
    change h (WithUpperSet.toUpperSet a) ≤ h (WithUpperSet.toUpperSet b) ↔
      WithUpperSet.toUpperSet a ≤ WithUpperSet.toUpperSet b
    rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
    exact h.isInducing.specializes_iff

/-- Each homeomorphism fixes a point, since it also acts on the usual open long ray. -/
theorem hfpp : HomeomorphismFixedPointProperty OpenLongRayUpper := by
  constructor
  intro h
  obtain ⟨a, ha⟩ := hfpp_openLongRay.out (toOrderIso h).toHomeomorph
  exact ⟨WithUpperSet.toUpperSet a, ha⟩

/-- Interchanging two distinct points would reverse their order. -/
theorem not_bihomogeneous : ¬ BihomogeneousSpace OpenLongRayUpper := by
  intro hb
  apply not_bihomogeneous_openLongRay
  constructor
  intro a b
  obtain ⟨h, ha, hb⟩ := hb.out (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b)
  exact ⟨(toOrderIso h).toHomeomorph, ha, hb⟩

/-- The homeomorphisms moving points in the usual open long ray preserve all upper sets
under preimage, giving homogeneity for the upper set topology. -/
theorem homogeneous : HomogeneousSpace OpenLongRayUpper := by
  constructor
  intro a b
  obtain ⟨h, hab⟩ := homogeneous_openLongRay.out
    (WithUpperSet.ofUpperSet a) (WithUpperSet.ofUpperSet b)
  have hm : StrictMono h := by
    rcases h.continuous.strictMono_of_inj h.injective with hm | hr
    · exact hm
    exfalso
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm u)
    exact ((h.apply_symm_apply u) ▸ hr hn : u < h (OpenLongRay.r n)).not_ge
      (hu (mem_range_self n))
  let e : OpenLongRay ≃o OpenLongRay := ⟨h.toEquiv, hm.le_iff_le⟩
  let g := (WithUpperSet.ofUpperSetOrderIso.trans e).trans WithUpperSet.toUpperSetOrderIso
  exact ⟨⟨g.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp g.monotone,
    Topology.IsUpperSet.monotone_iff_continuous.mp g.symm.monotone⟩, hab⟩

end OpenLongRayUpper

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SuslinProperties
section _Consolidated_002

/-!
# Topological and cardinal properties of the selected Suslin line

The selected interval is connected and locally connected, but every path is
constant. Its countable compact covering and first countability bound its
cardinality by the continuum; connectedness and separation give the reverse
bound. Nonseparability rules out a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.SuslinLine.StandardLine

variable (L : StandardLine)

instance : Nontrivial L.Reduced := by
  obtain ⟨y, hy⟩ := exists_gt (default : L.Reduced)
  exact ⟨⟨default, y, ne_of_lt hy⟩⟩

instance : ConnectedSpace L.Reduced :=
  isConnected_iff_connectedSpace.mp (isConnected_Ioo L.left_lt_right)

instance : WeaklyLocallyCompactSpace L.Reduced :=
  weaklyLocallyCompactSpace_of_compactIccSpace

/-- The selected line has no countable base. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology L.Reduced := by
  intro h
  let := h
  exact L.reduced_nonseparable inferInstance

/-- The selected line has no sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase L.Reduced := by
  intro h
  let := h
  exact L.not_secondCountableTopology
    (secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc L.reduced_ccc)

/-- The selected line is not compact, since its order has no greatest point. -/
theorem not_compactSpace : ¬CompactSpace L.Reduced := not_compactSpace_of_noMaxOrder

/-- The selected topology is given by its inherited linear order. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder L.Reduced, @OrderTopology L.Reduced inferInstance o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- Two nondegenerate connected order pieces partition the selected line. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace L.Reduced :=
  DispersionExamples.not_biconnected_of_dense_complete_order

/-- The selected line has exactly continuum many points. -/
theorem cardinality_continuum : CardinalityContinuum L.Reduced := by
  apply le_antisymm CardinalFunctions.cardinal_le_continuum_of_firstCountable_lindelof
  apply le_of_not_gt
  intro h
  let : StronglyConnectedSpace L.Reduced :=
    stronglyConnectedSpace_of_preconnectedSpace_of_cardinalityLessThanContinuum h
  let : Subsingleton L.Reduced :=
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace
  exact not_subsingleton L.Reduced inferInstance

end TopologyByExample.SuslinLine.StandardLine

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SuslinLine
section _Consolidated_003

/-!
# The conditional Suslin-line example

From a normal binary Souslin tree, construct a complete dense endpoint-free
line and then its proved nowhere-separable interval. All properties below
concern this actual selected ordered subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SuslinLine

/-- The complete line constructed from a chosen normal binary Souslin tree. -/
def chosenLine (h : ExistsBinarySouslinTree) : StandardLine :=
  (Classical.choice h).standardLine

/-- The selected nowhere-separable interval of the chosen standard line. -/
abbrev Space (h : ExistsBinarySouslinTree) := (chosenLine h).Reduced

variable (h : ExistsBinarySouslinTree)

/-- The selected line is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (Space h) := inferInstance

/-- The selected line is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace (Space h) := inferInstance

/-- The selected line satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set (Space h)),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  (chosenLine h).reduced_ccc

/-- The selected line is nonseparable. -/
theorem not_separableSpace : ¬SeparableSpace (Space h) := (chosenLine h).reduced_nonseparable

/-- The selected line is not compact. -/
theorem not_compactSpace : ¬CompactSpace (Space h) := (chosenLine h).not_compactSpace

/-- The inherited linear order induces the selected topology. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder (Space h), @OrderTopology (Space h) inferInstance o.toPreorder :=
  (chosenLine h).exists_linearOrder_orderTopology

/-- The selected line has cardinality continuum. -/
theorem cardinality_continuum : CardinalityContinuum (Space h) :=
  (chosenLine h).cardinality_continuum

/-- The selected line is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (Space h) :=
  (chosenLine h).not_biconnectedSpace

/-- The selected line has no sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase (Space h) :=
  (chosenLine h).not_sigmaLocallyFiniteBase

end TopologyByExample.SuslinLine

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.TychonoffPlank
section _Consolidated_004

/-!
# The Tychonoff plank

The Tychonoff plank is the product `[0, ω₁] × [0, ω]` of two compact ordinal spaces. We take the
first factor to be the one-point compactification `OnePoint OmegaOne` of the countable ordinals,
and the second to be the ordinal space `Set.Iio (ω + 1)` of ordinals `< ω + 1`, with the order
topology. So the plank is `OnePoint OmegaOne × Set.Iio (ω + 1)`, and its *corner* is the point
`(∞, ω)`.

The plank is compact and Hausdorff, hence normal. Its complement of the corner, the *deleted
plank*, is not normal: the right edge `{∞} × [0, ω)` and the top edge `ω₁ × {ω}` are disjoint
closed sets in it, and an open set around the right edge contains, in each row `n`, all points
beyond some countable ordinal `b n`; above every `b n` sits a countable ordinal `a`, and the points
`(a, n)` of that open set converge to the point `(a, ω)` of the top edge. Since the deleted plank
is an open subspace of the plank, the plank is not completely normal.

Internally the argument is carried out with the second factor taken to be the one-point
compactification `OnePoint ℕ` of the discrete space `ℕ` (the countable Fort space), which is
homeomorphic to `Set.Iio (ω + 1)` by `natHomeomorphIio`, and the results are transported along
that homeomorphism.

## Main statements

* `TopologyByExample.TychonoffPlank.not_normalSpace_deleted`: the deleted plank is not normal.
* `TopologyByExample.TychonoffPlank.isOpen_deleted_and_not_normalSpace`: it is an open subspace
  of the plank that is not normal.
* `TopologyByExample.TychonoffPlank.not_completelyNormalSpace`: the plank is not completely
  normal.
* `TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal`: the plank is homeomorphic to the
  product of the ordinal spaces `Set.Iic ω₁` and `Set.Iio (ω + 1)`, with their order topologies.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Examples 86 and 87.
* R. Engelking, *General Topology*, Problem 3.12.20(a) (where the deleted plank is called the
  Tychonoff plank).

## Tags

Tychonoff plank, deleted Tychonoff plank, completely normal, normal, first uncountable ordinal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint
open scoped Ordinal

namespace TopologyByExample

namespace TychonoffPlank

/-- Every neighbourhood of the point `ω₁` (that is, `∞`) in `[0, ω₁]` contains every countable
ordinal above some countable ordinal `b`. -/
theorem exists_forall_lt_mem_of_mem_nhds_infty {N : Set (OnePoint OmegaOne)} (hN : N ∈ 𝓝 ∞) :
    ∃ b : OmegaOne, ∀ j : OmegaOne, b < j → (j : OnePoint OmegaOne) ∈ N := by
  set e := onePointHomeomorphWithTop OmegaOne
  have he : e.symm ⊤ = ∞ := e.symm_apply_eq.2 (onePointHomeomorphWithTop_infty).symm
  have hN' : e.symm ⁻¹' N ∈ 𝓝 (⊤ : WithTop OmegaOne) :=
    e.symm.continuous.continuousAt.preimage_mem_nhds (he ▸ hN)
  obtain ⟨b, hb⟩ := exists_forall_lt_coe_mem_of_mem_nhds_top hN'
  refine ⟨b, fun j hj ↦ ?_⟩
  have hj' : e.symm (j : WithTop OmegaOne) = j :=
    e.symm_apply_eq.2 (onePointHomeomorphWithTop_coe j).symm
  simpa [hj'] using hb j hj

/-- The natural numbers converge to the point at infinity in `[0, ω] = OnePoint ℕ`. -/
theorem tendsto_coe_nat_infty : Tendsto (fun n : ℕ ↦ (n : OnePoint ℕ)) atTop (𝓝 ∞) :=
  FortSpaces.tendsto_infty_of_injective OnePoint.coe_injective

/-- The deleted Tychonoff plank, modelled with second factor `OnePoint ℕ`, is not normal. In the
plank minus its corner `(∞, ∞)`, the right edge `{∞} × ℕ` and the top edge `ω₁ × {∞}` are disjoint
closed sets that cannot be separated by disjoint open sets. -/
theorem not_normalSpace_deleted_onePoint :
    ¬NormalSpace ({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ)) := by
  intro _
  set D : Set (OnePoint OmegaOne × OnePoint ℕ) := {(∞, ∞)}ᶜ
  let f (n : ℕ) : OnePoint OmegaOne → D := fun x ↦ ⟨(x, n), by simp [D]⟩
  let g (a : OmegaOne) : OnePoint ℕ → D := fun k ↦ ⟨(a, k), by simp [D]⟩
  have hf (n : ℕ) : Continuous (f n) := (continuous_id.prodMk continuous_const).subtype_mk _
  have hg (a : OmegaOne) : Continuous (g a) :=
    (continuous_const.prodMk continuous_id).subtype_mk _
  have hA : IsClosed {d : D | d.val.1 = ∞} :=
    isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hB : IsClosed {d : D | d.val.2 = ∞} :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hAB : Disjoint {d : D | d.val.1 = ∞} {d : D | d.val.2 = ∞} :=
    disjoint_left.2 fun d h₁ h₂ ↦ d.property (Prod.ext h₁ h₂)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  have hUn (n : ℕ) : f n ⁻¹' U ∈ 𝓝 ∞ := (hU.preimage (hf n)).mem_nhds (hAU rfl)
  choose b hb using fun n ↦ exists_forall_lt_mem_of_mem_nhds_infty (hUn n)
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  have hVa : g a ⁻¹' V ∈ 𝓝 ∞ := (hV.preimage (hg a)).mem_nhds (hBV rfl)
  obtain ⟨n, hn⟩ := (tendsto_coe_nat_infty.eventually hVa).exists
  exact disjoint_left.1 hUV (hb n a (ha n)) hn

/-- The homeomorphism from `[0, ω] = OnePoint ℕ` to the ordinals `< ω + 1`. -/
noncomputable def natHomeomorphIio : OnePoint ℕ ≃ₜ Set.Iio (ω + 1 : Ordinal.{0}) :=
  (onePointHomeomorphWithTop ℕ).trans FortSpaces.withTopNatOrderIsoIio.toHomeomorph

/-- `natHomeomorphIio` fixes every natural number. -/
theorem natHomeomorphIio_coe (n : ℕ) : (natHomeomorphIio n : Ordinal.{0}) = n := by
  simp only [natHomeomorphIio, Homeomorph.trans_apply, onePointHomeomorphWithTop_coe,
    OrderIso.coe_toHomeomorph, FortSpaces.withTopNatOrderIsoIio,
    StrictMono.coe_orderIsoOfSurjective]
  rfl

/-- `natHomeomorphIio` sends the point at infinity to `ω`. -/
theorem natHomeomorphIio_infty : (natHomeomorphIio ∞ : Ordinal.{0}) = ω := by
  simp only [natHomeomorphIio, Homeomorph.trans_apply, onePointHomeomorphWithTop_infty,
    OrderIso.coe_toHomeomorph, FortSpaces.withTopNatOrderIsoIio,
    StrictMono.coe_orderIsoOfSurjective]
  rfl

/-- The Tychonoff plank modelled with second factor `OnePoint ℕ` is not completely normal: its
subspace the deleted plank is not normal. -/
theorem not_completelyNormalSpace_onePoint :
    ¬CompletelyNormalSpace (OnePoint OmegaOne × OnePoint ℕ) :=
  fun _ ↦
    have : CompletelyNormalSpace ({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ)) :=
      Topology.IsInducing.subtypeVal.completelyNormalSpace
    not_normalSpace_deleted_onePoint inferInstance

/-- The Tychonoff plank modelled with second factor `OnePoint ℕ` is not completely normal, by
Katětov's theorem: `[0, ω₁]` is not perfectly normal and `ω + 1` has a nontrivial convergent
sequence. -/
theorem not_completelyNormalSpace_onePoint' :
    ¬CompletelyNormalSpace (OnePoint OmegaOne × OnePoint ℕ) :=
  not_completelyNormalSpace_prod
    (fun _ ↦ OmegaOne.not_perfectlyNormalSpace perfectlyNormalSpace_of_onePoint)
    tendsto_coe_nat_infty fun n ↦ coe_ne_infty n

/-- The homeomorphism from the plank modelled with second factor `OnePoint ℕ` to the plank
`OnePoint OmegaOne × Set.Iio (ω + 1)`. -/
noncomputable def onePointHomeomorph :
    OnePoint OmegaOne × OnePoint ℕ ≃ₜ OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}) :=
  (Homeomorph.refl _).prodCongr natHomeomorphIio

/-- `onePointHomeomorph` sends the corner `(∞, ∞)` to the corner `(∞, ω)`. -/
theorem onePointHomeomorph_corner :
    onePointHomeomorph (∞, ∞) = (∞, ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩) := by
  refine Prod.ext rfl (Subtype.ext ?_)
  exact natHomeomorphIio_infty

/-- **The deleted Tychonoff plank is not normal.** In the plank minus its corner `(∞, ω)`, the
right edge `{∞} × [0, ω)` and the top edge `ω₁ × {ω}` are disjoint closed sets that cannot be
separated by disjoint open sets. -/
theorem not_normalSpace_deleted :
    ¬NormalSpace ({(∞, ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩)}ᶜ :
      Set (OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}))) := fun _ ↦ by
  let e := onePointHomeomorph.subtype
    (p := fun x ↦ x ∈ ({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ)))
    (q := fun y ↦ y ∈ ({(∞, ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩)}ᶜ :
      Set (OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}))))
    fun x ↦ by
      simp only [mem_compl_iff, mem_singleton_iff, ← onePointHomeomorph_corner,
        onePointHomeomorph.injective.eq_iff]
  exact not_normalSpace_deleted_onePoint e.symm.normalSpace

/-- **A compact Hausdorff space with an open subspace that is not normal.** The deleted Tychonoff
plank is open in the plank (the complement of a point of a T₁ space) and is not normal. -/
theorem isOpen_deleted_and_not_normalSpace :
    IsOpen ({(∞, ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩)}ᶜ :
        Set (OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}))) ∧
      ¬NormalSpace ({(∞, ⟨ω, OrdinalSpace.omega0_lt_omega0_add_one⟩)}ᶜ :
        Set (OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}))) :=
  ⟨isClosed_singleton.isOpen_compl, not_normalSpace_deleted⟩

/-- **The Tychonoff plank is not completely normal**: its subspace the deleted plank is not
normal. -/
theorem not_completelyNormalSpace :
    ¬CompletelyNormalSpace (OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0})) := fun _ ↦
  not_completelyNormalSpace_onePoint onePointHomeomorph.isInducing.completelyNormalSpace

/-- **The plank is the product of the ordinal spaces `ω₁ + 1` and `ω + 1`.** The Tychonoff plank
is homeomorphic to the product of the set of ordinals `≤ ω₁` and the set of ordinals `< ω + 1`,
each with its order topology, by the map that fixes every countable ordinal in the first
coordinate, sends the point at infinity of the first factor to `ω₁`, and is the identity on the
second coordinate. -/
theorem exists_homeomorph_ordinal :
    ∃ e : OnePoint OmegaOne × Set.Iio (ω + 1 : Ordinal.{0}) ≃ₜ
        Set.Iic (ω₁ : Ordinal.{0}) × Set.Iio (ω + 1 : Ordinal.{0}),
      (∀ (x : OmegaOne) (k : Set.Iio (ω + 1 : Ordinal.{0})),
        ((e (x, k)).1 : Ordinal.{0}) = OmegaOne.toOrd x) ∧
      (∀ k : Set.Iio (ω + 1 : Ordinal.{0}), ((e (∞, k)).1 : Ordinal.{0}) = ω₁) ∧
      (∀ (x : OnePoint OmegaOne) (k : Set.Iio (ω + 1 : Ordinal.{0})), (e (x, k)).2 = k) := by
  obtain ⟨e₁, h₁, h₁'⟩ := OmegaOnePlusOne.exists_homeomorph_Iic
  exact ⟨e₁.prodCongr (Homeomorph.refl _), fun x _ ↦ h₁ x, fun _ ↦ h₁', fun _ _ ↦ rfl⟩

end TychonoffPlank

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.DeletedTychonoffPlank
section _Consolidated_005

/-!
# The deleted Tychonoff plank

The *deleted Tychonoff plank* is the Tychonoff plank `[0, ω₁] × [0, ω]` with its corner
`(ω₁, ω)` removed. We take the first factor to be the one-point compactification
`OnePoint OmegaOne` of the countable ordinals and the second the one-point compactification
`OnePoint ℕ` of the discrete natural numbers (homeomorphic to the ordinal space `ω + 1`, see
`TopologyByExample.TychonoffPlank.natHomeomorphIio`), so the corner is `(∞, ∞)` and the deleted
plank is the subtype `DeletedTychonoffPlank` of the complement of that point.

It is an open subspace of a compact Hausdorff space, hence locally compact, and it inherits total
separatedness and scatteredness from the plank. It is the classical example of a pseudocompact
space that is not countably compact: the key fact is that every continuous map into a metric space
is, beyond some countable ordinal `c`, constant along every row (`exists_forall_apply_eq`), because
continuous functions on `ω₁` are eventually constant. Hence every continuous real function on it is
bounded and extends continuously to the whole plank. On the other hand the right edge is an infinite
closed discrete set, and the deleted plank is not countably paracompact: the tails
`{(ω₁, m) : m ≥ n}` of the right edge are decreasing closed sets with empty intersection that have
no decreasing open neighbourhoods with closures of empty intersection.

## Main statements

* `TopologyByExample.DeletedTychonoffPlank.totallySeparatedSpace`,
  `TopologyByExample.DeletedTychonoffPlank.weaklyLocallyCompactSpace`,
  `TopologyByExample.DeletedTychonoffPlank.scatteredSpace`: inherited from the plank.
* `TopologyByExample.DeletedTychonoffPlank.exists_forall_apply_eq`: a continuous map into a metric
  space is constant along every row beyond some countable ordinal.
* `TopologyByExample.DeletedTychonoffPlank.pseudocompactSpace`: the deleted plank is
  pseudocompact.
* `TopologyByExample.DeletedTychonoffPlank.exists_continuous_extension`: every continuous map into
  a metric space extends continuously to the plank.
* `TopologyByExample.DeletedTychonoffPlank.not_countablyParacompactSpace`: it is not countably
  paracompact.
* `TopologyByExample.DeletedTychonoffPlank.not_countableChainCondition`: it does not satisfy the
  countable chain condition.
* `TopologyByExample.DeletedTychonoffPlank.not_sequentialSpace`,
  `TopologyByExample.DeletedTychonoffPlank.not_sequentiallyDiscreteSpace`: it is not sequential
  and not sequentially discrete.
* `TopologyByExample.DeletedTychonoffPlank.isOpen_and_not_normalSpace`: it is an open subspace of
  the plank that is not normal.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 87.
* R. Engelking, *General Topology*, Problem 3.12.20.

## Tags

deleted Tychonoff plank, pseudocompact, countably paracompact, first uncountable ordinal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology OnePoint

namespace TopologyByExample

/-- The **deleted Tychonoff plank**: the Tychonoff plank `[0, ω₁] × [0, ω]`, modelled as
`OnePoint OmegaOne × OnePoint ℕ`, with its corner `(∞, ∞)` removed, as a subspace. -/
abbrev DeletedTychonoffPlank : Type :=
  ↥({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ))

namespace DeletedTychonoffPlank

/-- The point `(x, k)` of the deleted plank, for a countable ordinal `x` and `k ∈ [0, ω]`. -/
def mkCoe (x : OmegaOne) (k : OnePoint ℕ) : DeletedTychonoffPlank :=
  ⟨((x : OnePoint OmegaOne), k), by simp⟩

/-- The point `(x, n)` of the deleted plank, for `x ∈ [0, ω₁]` and a natural number `n`. -/
def mkNat (x : OnePoint OmegaOne) (n : ℕ) : DeletedTychonoffPlank :=
  ⟨(x, (n : OnePoint ℕ)), by simp⟩

/-- The map `(x, k) ↦ (x, k)` from `ω₁ × [0, ω]` to the deleted plank is continuous. -/
theorem continuous_mkCoe : Continuous fun p : OmegaOne × OnePoint ℕ ↦ mkCoe p.1 p.2 :=
  ((continuous_coe.comp continuous_fst).prodMk continuous_snd).subtype_mk _

/-- Each row `x ↦ (x, n)` of the deleted plank is continuous. -/
theorem continuous_mkNat (n : ℕ) : Continuous fun x : OnePoint OmegaOne ↦ mkNat x n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- Each column `k ↦ (x, k)`, for a countable ordinal `x`, is continuous. -/
theorem continuous_mkCoe_right (x : OmegaOne) : Continuous fun k : OnePoint ℕ ↦ mkCoe x k :=
  continuous_mkCoe.comp (continuous_const.prodMk continuous_id)

/-- Each row `x ↦ (x, k)` over the countable ordinals is continuous. -/
theorem continuous_mkCoe_left (k : OnePoint ℕ) : Continuous fun x : OmegaOne ↦ mkCoe x k :=
  continuous_mkCoe.comp (continuous_id.prodMk continuous_const)

/-- The deleted plank is nonempty. -/
instance : Nonempty DeletedTychonoffPlank := ⟨mkCoe ⊥ ∞⟩

/-- The deleted plank has two distinct points. -/
instance : Nontrivial DeletedTychonoffPlank :=
  ⟨⟨mkCoe ⊥ ∞, mkNat ∞ 0, fun h ↦ coe_ne_infty _ (congrArg (fun p ↦ p.val.1) h)⟩⟩

/-! ### Values inherited from the plank -/

/-- The deleted plank is totally separated, as a subspace of the totally separated plank. -/
instance totallySeparatedSpace : TotallySeparatedSpace DeletedTychonoffPlank :=
  have : TotallySeparatedSpace (WithTop OmegaOne) := totallySeparatedSpace_of_wellFoundedLT
  have : TotallySeparatedSpace (WithTop ℕ) := totallySeparatedSpace_of_wellFoundedLT
  have : TotallySeparatedSpace (OnePoint OmegaOne) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop OmegaOne).continuous
      (onePointHomeomorphWithTop OmegaOne).injective
  have : TotallySeparatedSpace (OnePoint ℕ) :=
    totallySeparatedSpace_of_injective (onePointHomeomorphWithTop ℕ).continuous
      (onePointHomeomorphWithTop ℕ).injective
  totallySeparatedSpace_of_injective continuous_subtypeVal Subtype.val_injective

/-- The deleted plank is weakly locally compact: it is an open subspace of the compact Hausdorff
plank, hence locally compact. -/
instance weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace DeletedTychonoffPlank :=
  have := (isClosed_singleton (x := ((∞, ∞) : OnePoint OmegaOne × OnePoint ℕ))).isOpen_compl
    |>.locallyCompactSpace
  inferInstance

/-- The deleted plank is scattered, as a subspace of the scattered plank. -/
theorem scatteredSpace : ScatteredSpace DeletedTychonoffPlank :=
  have : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  .of_injective Subtype.val_injective continuous_subtypeVal

/-! ### Continuous functions: pseudocompactness -/

/-- **Continuous maps on the deleted plank are eventually constant along the rows.** For every
continuous map `f` from the deleted plank to a metric space there is a countable ordinal `c` such
that `f (x, k) = f (c, k)` for every point `(x, k)` with `x ≥ c` (including `x = ω₁`). -/
theorem exists_forall_apply_eq {Y : Type*} [MetricSpace Y] {f : DeletedTychonoffPlank → Y}
    (hf : Continuous f) :
    ∃ c : OmegaOne, ∀ p : DeletedTychonoffPlank,
      p.val.1 ∉ ((↑) '' Iio c : Set (OnePoint OmegaOne)) → f p = f (mkCoe c p.val.2) := by
  -- each row over the countable ordinals is eventually constant
  choose a ha using fun n : ℕ ↦
    OmegaOnePlusOne.exists_forall_ge_apply_eq (hf.comp (continuous_mkCoe_left n))
  obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ a
  have h1 (b : OmegaOne) (hb : c ≤ b) (n : ℕ) : f (mkCoe b n) = f (mkCoe c n) :=
    (ha n b ((hc n).le.trans hb)).trans (ha n c (hc n).le).symm
  -- in each column the top point is the limit of the points below it
  have hcol (b : OmegaOne) :
      Tendsto (fun n : ℕ ↦ f (mkCoe b n)) atTop (𝓝 (f (mkCoe b ∞))) :=
    ((hf.comp (continuous_mkCoe_right b)).tendsto ∞).comp TychonoffPlank.tendsto_coe_nat_infty
  have h2 (b : OmegaOne) (hb : c ≤ b) : f (mkCoe b ∞) = f (mkCoe c ∞) :=
    tendsto_nhds_unique (hcol b) (by simpa only [h1 b hb] using hcol c)
  -- on the right edge, each point is the limit of its row
  have h3 (n : ℕ) : f (mkNat ∞ n) = f (mkCoe c n) := by
    by_contra hne
    have hN : (fun x ↦ f (mkNat x n)) ⁻¹' {f (mkCoe c n)}ᶜ ∈ 𝓝 (∞ : OnePoint OmegaOne) :=
      (isOpen_compl_singleton.preimage (hf.comp (continuous_mkNat n))).mem_nhds hne
    obtain ⟨b, hb⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty hN
    exact hb (Order.succ (max b c)) ((le_max_left b c).trans_lt (Order.lt_succ _))
      (h1 _ ((le_max_right b c).trans (Order.le_succ _)) n)
  refine ⟨c, fun ⟨⟨x, k⟩, hp⟩ hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty =>
    induction k using OnePoint.rec with
    | infty => exact absurd rfl hp
    | coe n => exact h3 n
  | coe y =>
    have hy : c ≤ y := not_lt.1 fun h ↦ hx ⟨y, h, rfl⟩
    induction k using OnePoint.rec with
    | infty => exact h2 y hy
    | coe n => exact h1 y hy n

/-- **The deleted Tychonoff plank is pseudocompact**: every continuous real function on it takes,
beyond some countable ordinal `c`, the values it takes on the column of `c`, so its range is the
image of the compact set `[0, c] × [0, ω]`. -/
theorem pseudocompactSpace : PseudocompactSpace DeletedTychonoffPlank := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨c, hc⟩ := exists_forall_apply_eq f.continuous
  have hK : IsCompact ((fun p : OmegaOne × OnePoint ℕ ↦ f (mkCoe p.1 p.2)) ''
      (Iic c ×ˢ univ)) :=
    ((OmegaOne.isCompact_Iic c).prod isCompact_univ).image (f.continuous.comp continuous_mkCoe)
  have hsub : range f ⊆ (fun p : OmegaOne × OnePoint ℕ ↦ f (mkCoe p.1 p.2)) ''
      (Iic c ×ˢ univ) := by
    rintro _ ⟨p, rfl⟩
    by_cases hp : p.val.1 ∈ ((↑) '' Iio c : Set (OnePoint OmegaOne))
    · obtain ⟨y, hy, hyp⟩ := hp
      exact ⟨(y, p.val.2), ⟨mem_Iic.2 (mem_Iio.1 hy).le, trivial⟩,
        congrArg f (Subtype.ext (Prod.ext hyp rfl))⟩
    · exact ⟨(c, p.val.2), ⟨mem_Iic.2 le_rfl, trivial⟩, (hc p hp).symm⟩
  exact ⟨hK.bddAbove.mono hsub, hK.bddBelow.mono hsub⟩

/-- **Every continuous map from the deleted plank to a metric space extends continuously to the
plank**: give the corner the common value `f (c, ω)` of the points `(x, ω)` with `x ≥ c`. -/
theorem exists_continuous_extension {Y : Type*} [MetricSpace Y]
    {f : DeletedTychonoffPlank → Y} (hf : Continuous f) :
    ∃ g : OnePoint OmegaOne × OnePoint ℕ → Y, Continuous g ∧
      ∀ p : DeletedTychonoffPlank, g p = f p := by
  classical
  obtain ⟨c, hc⟩ := exists_forall_apply_eq hf
  let g : OnePoint OmegaOne × OnePoint ℕ → Y := fun p ↦
    if h : p = (∞, ∞) then f (mkCoe c ∞) else f ⟨p, h⟩
  have hg (p : DeletedTychonoffPlank) : g p = f p := dite_eq_right p.property
  refine ⟨g, continuous_iff_continuousAt.2 fun p ↦ ?_, hg⟩
  by_cases hp : p = (∞, ∞)
  · -- near the corner, `g` depends on the second coordinate only
    subst hp
    have hN : ((↑) '' Iic c : Set (OnePoint OmegaOne))ᶜ ×ˢ (univ : Set (OnePoint ℕ)) ∈
        𝓝 ((∞, ∞) : OnePoint OmegaOne × OnePoint ℕ) :=
      prod_mem_nhds (((OmegaOne.isCompact_Iic c).image continuous_coe).isClosed.isOpen_compl
        |>.mem_nhds fun ⟨_, _, h⟩ ↦ coe_ne_infty _ h) univ_mem
    have hcont : Continuous fun q : OnePoint OmegaOne × OnePoint ℕ ↦ f (mkCoe c q.2) :=
      (hf.comp (continuous_mkCoe_right c)).comp continuous_snd
    refine hcont.continuousAt.congr (Filter.mem_of_superset hN fun q hq ↦ ?_)
    by_cases hq' : q = (∞, ∞)
    · simp [g, hq']
    · exact ((dite_eq_right hq').trans (hc ⟨q, hq'⟩ fun ⟨y, hy, hyq⟩ ↦
        hq.1 ⟨y, mem_Iic.2 (mem_Iio.1 hy).le, hyq⟩)).symm
  · -- away from the corner, `g` agrees with `f` on the open deleted plank
    have hO : IsOpen ({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ)) :=
      isClosed_singleton.isOpen_compl
    have : ContinuousOn g {(∞, ∞)}ᶜ := by
      rw [continuousOn_iff_continuous_domRestrict]
      exact hf.congr fun q ↦ (hg q).symm
    exact this.continuousAt (hO.mem_nhds hp)

/-! ### Values that fail -/

/-- **The deleted plank is not countably paracompact.** The tails `Fₙ = {(ω₁, m) : m ≥ n}` of the
right edge are decreasing closed sets with empty intersection. If open sets `Gₙ ⊇ Fₙ` decrease,
then `(x, m) ∈ Gₘ` for all `x` beyond some countable ordinal `bₘ`; for `β` above every `bₘ`, the
points `(β, m)`, `m ≥ n`, lie in `Gₙ` and converge to `(β, ω)`, which therefore lies in the closure
of every `Gₙ`. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace DeletedTychonoffPlank := by
  intro hX
  let F : ℕ → Set DeletedTychonoffPlank := fun n ↦
    {p | p.val.1 = ∞ ∧ p.val.2 ∈ ((↑) '' Iio n : Set (OnePoint ℕ))ᶜ}
  have hFc (n : ℕ) : IsClosed (F n) :=
    (isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
      ((isOpen_image_coe.2 (isOpen_discrete _)).isClosed_compl.preimage
        (continuous_snd.comp continuous_subtypeVal))
  have hFa : Antitone F := fun n m hnm p hp ↦
    ⟨hp.1, fun h ↦ hp.2 (image_mono (Iio_subset_Iio hnm) h)⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun ⟨⟨x, k⟩, hp⟩ hmem ↦ ?_
    rw [mem_iInter] at hmem
    have hx : x = ∞ := (hmem 0).1
    induction k using OnePoint.rec with
    | infty => exact hp (by rw [hx]; rfl)
    | coe m => exact (hmem (m + 1)).2 ⟨m, Nat.lt_succ_self m, rfl⟩
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := hX.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hmem (m : ℕ) : mkNat ∞ m ∈ G m :=
    hFG m ⟨rfl, fun ⟨j, hj, hjm⟩ ↦ (coe_injective hjm ▸ hj : m < m).false⟩
  choose b hb using fun m ↦ TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
    ((hGo m).preimage (continuous_mkNat m) |>.mem_nhds (hmem m))
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ b
  have hT : Tendsto (fun m : ℕ ↦ mkCoe β m) atTop (𝓝 (mkCoe β ∞)) :=
    ((continuous_mkCoe_right β).tendsto ∞).comp TychonoffPlank.tendsto_coe_nat_infty
  have hcl (n : ℕ) : mkCoe β ∞ ∈ closure (G n) :=
    mem_closure_of_tendsto hT (eventually_atTop.2 ⟨n, fun m hm ↦ hGa hm (hb m β (hβ m))⟩)
  have : mkCoe β ∞ ∈ ⋂ n, closure (G n) := mem_iInter.2 hcl
  rwa [hG] at this

/-- The map `x ↦ (x, 0)` from `ω₁` onto the bottom row without its right end is an open embedding
into the deleted plank. -/
theorem isOpenEmbedding_mkCoe_zero : IsOpenEmbedding fun x : OmegaOne ↦ mkCoe x (0 : ℕ) := by
  refine ⟨IsEmbedding.of_comp (continuous_mkCoe_left _)
    (continuous_fst.comp continuous_subtypeVal) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have : range (fun x : OmegaOne ↦ mkCoe x (0 : ℕ)) =
      Subtype.val ⁻¹' (range ((↑) : OmegaOne → OnePoint OmegaOne) ×ˢ
        ((↑) '' {0} : Set (OnePoint ℕ))) := by
    ext ⟨⟨x, k⟩, hp⟩
    simp only [mem_range, mem_preimage, mem_prod, image_singleton, mem_singleton_iff]
    constructor
    · rintro ⟨y, hy⟩
      cases hy
      exact ⟨⟨y, rfl⟩, rfl⟩
    · rintro ⟨⟨y, rfl⟩, rfl⟩
      exact ⟨y, rfl⟩
  rw [this]
  exact (isOpen_range_coe.prod (isOpen_image_coe.2 (isOpen_discrete _))).preimage
    continuous_subtypeVal

/-- **The deleted plank does not satisfy the countable chain condition**: it contains `ω₁` as an
open subspace, which has uncountably many isolated points. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set DeletedTychonoffPlank), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := fun h ↦
  OmegaOne.not_countableChainCondition (ccc_of_isOpenEmbedding isOpenEmbedding_mkCoe_zero h)

/-- **The deleted plank is not sequentially discrete**: the points `(0, n)` converge to `(0, ω)`
without ever reaching it. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace DeletedTychonoffPlank := by
  intro h
  have hT : Tendsto (fun n : ℕ ↦ mkCoe ⊥ n) atTop (𝓝 (mkCoe ⊥ ∞)) :=
    ((continuous_mkCoe_right ⊥).tendsto ∞).comp TychonoffPlank.tendsto_coe_nat_infty
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ hT).exists
  exact coe_ne_infty n (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.2) hn)

/-- **The deleted plank is not sequential.** The bottom row without its right end, `ω₁ × {0}`, is
sequentially closed, since a sequence of countable ordinals is bounded by a countable ordinal; but
it is not closed, since `(ω₁, 0)` is in its closure. -/
theorem not_sequentialSpace : ¬SequentialSpace DeletedTychonoffPlank := by
  intro _
  set S := range fun x : OmegaOne ↦ mkCoe x (0 : ℕ)
  have hS : IsSeqClosed S := by
    intro u p hu hp
    choose y hy using hu
    have h2 : p.val.2 = ((0 : ℕ) : OnePoint ℕ) :=
      (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const).mem_of_tendsto
        hp (Eventually.of_forall fun n ↦ by rw [← hy n]; rfl)
    have h1 : p.val.1 ∈ range ((↑) : OmegaOne → OnePoint OmegaOne) :=
      OmegaOnePlusOne.isSeqClosed_range_coe
        (fun n ↦ ⟨y n, by rw [Function.comp_apply, Function.comp_apply, ← hy n]; rfl⟩)
        (((continuous_fst.comp continuous_subtypeVal).tendsto p).comp hp)
    obtain ⟨x, hx⟩ := h1
    exact ⟨x, Subtype.ext (Prod.ext hx h2.symm)⟩
  have hcl : mkNat ∞ 0 ∈ closure S := by
    have : (∞ : OnePoint OmegaOne) ∈ closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
      rw [denseRange_coe.closure_range]; trivial
    exact map_mem_closure (f := fun x ↦ mkNat x 0) (t := S) (continuous_mkNat 0) this
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, rfl⟩)
  rw [hS.isClosed.closure_eq] at hcl
  obtain ⟨x, hx⟩ := hcl
  exact coe_ne_infty x (congrArg (fun p : DeletedTychonoffPlank ↦ p.val.1) hx)

/-! ### Normality -/

/-- **The deleted plank is not normal**: the right edge and the top edge are disjoint closed sets
without disjoint neighbourhoods. -/
theorem not_normalSpace : ¬NormalSpace DeletedTychonoffPlank :=
  TychonoffPlank.not_normalSpace_deleted_onePoint

/-- **An open subspace of a compact Hausdorff space that is not normal.** The deleted plank is
open in the plank, which is compact and Hausdorff, and it is not normal. -/
theorem isOpen_and_not_normalSpace :
    IsOpen ({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint ℕ)) ∧
      ¬NormalSpace DeletedTychonoffPlank :=
  ⟨isClosed_singleton.isOpen_compl, not_normalSpace⟩

end DeletedTychonoffPlank

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OpenNatTychonoffPlank
section _Consolidated_006

/-!
# The open-natural extension of the Tychonoff plank

Applying `OpenNatExtension` to `OnePoint OmegaOne × OnePoint ℕ` yields a ZFC example of a T₀,
non-T₁, normal, non-completely-normal, ultraconnected (hence strongly connected and path
connected), scattered space that is not arc connected, not locally connected, not biconnected,
and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Tychonoff plank `OnePoint OmegaOne × OnePoint ℕ`. -/
abbrev OpenNatTychonoffPlank : Type := OpenNatExtension (OnePoint OmegaOne × OnePoint ℕ)

namespace OpenNatTychonoffPlank

/-- `OpenNatTychonoffPlank` is nonempty. -/
theorem nonempty : Nonempty OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatTychonoffPlank := fun h ↦ by
  let _ : CompletelyNormalSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    OpenNatExtension.completelyNormalSpace_iff.1 h
  exact TychonoffPlank.not_normalSpace_deleted_onePoint inferInstance

/-- `OpenNatTychonoffPlank` is scattered. -/
theorem scatteredSpace : ScatteredSpace OpenNatTychonoffPlank := by
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let _ : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  exact inferInstance

/-- `OpenNatTychonoffPlank` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace OpenNatTychonoffPlank := fun h ↦ by
  let _ : LocallyConnectedSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    OpenNatExtension.locallyConnectedSpace_iff.1 h
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let _ : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  let _ : DiscreteTopology (OnePoint OmegaOne × OnePoint ℕ) :=
    discreteTopology_of_locallyConnectedSpace
  have hfin : (Set.univ : Set (OnePoint OmegaOne × OnePoint ℕ)).Finite :=
    isCompact_univ.finite_of_discrete
  have hinf : Infinite (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  exact hinf.not_finite (Set.finite_univ_iff.1 hfin)

/-- `OpenNatTychonoffPlank` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatTychonoffPlank :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatTychonoffPlank` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatTychonoffPlank :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatTychonoffPlank

end TopologyByExample

end

end _Consolidated_006
