/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Logic.Equiv.List
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LeafBundle018
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SierpinskiRationals
public import TopologyByExample.Theorems.SigmaPowers
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.TinyBundle071
public import TopologyByExample.Theorems.TriageBatch10Theorems
public import TopologyByExample.Theorems.UniformConeCovering
public import TopologyByExample.Theorems.UniformConeTransfers

/-!
# Round 5 Frontier Spaces (Harvested from Waves 3 and 4)

Eight verified witness spaces harvested from the Wave 3 (`pilot_hard_v3`) and Wave 4
(`pilot_hardcore_k5`) evaluation audits:
1. `TopologyByExample.DoubleArrowProdDiscReal.Space`: `DoubleArrow × WithDiscreteTopology ℝ`
   (`closed-discrete-continuum`, `~embeds-in-w-group`, `gdelta-space`, `homogeneous`,
   `locally-compact`, `~proximal`, `t2`).
2. `TopologyByExample.SigmaPseudoArc.Space`: the Σ-power of the pseudo-arc over `ℝ`
   (`connected`, `~locally-compact`, `normal`, `omega-bounded`, `t2`, `totally-path-disconnected`).
3. `TopologyByExample.PuncturedSigmaCube.Space`: the punctured Σ-product of `[0, 1] ^ 𝔠`
   (`countable-strong-fan-tightness`, `~countably-paracompact`, `locally-path-connected`,
   `pseudocompact`, `tychonoff-space`).
4. `TopologyByExample.RudinArcPlusIsolated.Space`: `RudinArcSpace ⊕ Unit`
   (`~countably-metacompact`, `has-isolated-point`, `locally-injectively-path-connected`, `normal`,
   `t2`).
5. `TopologyByExample.UniformConeLargePsi.Space`: the uniform-height cone over a generalised
   Mrówka Ψ-space of size `2 ^ 𝔠` (`~cardinality-less-than-2-to-c`, `contractible`,
   `first-countable`, `pseudocompact`, `tychonoff-space`, `unique-path-class`, `well-based`).
6. `TopologyByExample.PathlessConeVaughan.Space`: `PathlessCone VaughanSpace`
   (`~collectionwise-normal`, `connected`, `first-countable`, `omega-bounded`,
   `totally-path-disconnected`, `tychonoff-space`).
7. `TopologyByExample.SigmaLexHilbertCube.Space`: the Σ-product of `LexicographicHilbertCube`
   over `ℝ` (`connected`, `~countable-pi-character`, `frechet-urysohn`, `pseudocompact`,
   `sequential`, `sequentially-compact`, `totally-path-disconnected`, `tychonoff-space`).
8. `TopologyByExample.MADPsiProdRat.Space`: `MADPsiSpace × ℚ`
   (`countable-pi-weight`, `homogeneous`, `locally-countable`, `~perfectly-normal`,
   `tychonoff-space`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-! ### 1. Double arrow space times the discrete reals -/

namespace DoubleArrowProdDiscReal

/-- The product of Alexandroff's double arrow space and the discrete real line. -/
abbrev Space : Type := DoubleArrow × WithDiscreteTopology ℝ

/-- A horizontal slice `{p₀} × ℝ_disc` is closed, discrete, and of cardinality continuum. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  let p₀ : DoubleArrow := DoubleArrow.upper 0 zero_lt_one
  refine ⟨({p₀} : Set DoubleArrow) ×ˢ (Set.univ : Set (WithDiscreteTopology ℝ)),
    isClosed_singleton.prod isClosed_univ, ?_, ?_⟩
  · rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro ⟨p, r⟩ hpr
    obtain ⟨hp, -⟩ := mem_prod.mp hpr
    rw [mem_singleton_iff] at hp
    subst hp
    refine ⟨(Set.univ : Set DoubleArrow) ×ˢ ({r} : Set (WithDiscreteTopology ℝ)),
      isOpen_univ.prod (isOpen_discrete _), ?_⟩
    ext ⟨q, r'⟩
    constructor
    · rintro ⟨⟨-, hr'⟩, ⟨hq, -⟩⟩
      exact mem_singleton_iff.mpr
        (Prod.ext (mem_singleton_iff.mp hq) (mem_singleton_iff.mp hr'))
    · intro h
      obtain ⟨hq, hr'⟩ := Prod.mk.inj (mem_singleton_iff.mp h)
      exact ⟨⟨trivial, mem_singleton_iff.mpr hr'⟩, ⟨mem_singleton_iff.mpr hq, trivial⟩⟩
  · let s : Set Space :=
      ({p₀} : Set DoubleArrow) ×ˢ (Set.univ : Set (WithDiscreteTopology ℝ))
    let f : ℝ → s := fun r ↦ ⟨(p₀, WithTopology.toTopology ⊥ r), ⟨rfl, trivial⟩⟩
    have hf : Function.Injective f := fun _ _ h ↦
      congrArg (fun z : s ↦ WithTopology.ofTopology z.val.2) h
    exact (le_of_eq Cardinal.mk_real.symm).trans (Cardinal.mk_le_of_injective hf)

/-- The space does not embed in a `W`-group because the non-metrizable separable double arrow
embeds in it. -/
theorem not_embedsInWGroup : ¬ EmbedsInWGroup Space := by
  intro hW
  have hDA : EmbedsInWGroup DoubleArrow :=
    EmbedsInWGroup.of_embedding (h := hW)
      (isEmbedding_prodMkLeft (X := DoubleArrow) (WithTopology.toTopology ⊥ (0 : ℝ)))
  have hpm : PseudoMetrizableSpace DoubleArrow :=
    @SatD.embedsInWGroup_separable_pseudoMetrizable DoubleArrow _ hDA inferInstance
  exact DoubleArrow.not_metrizableSpace
    (PseudoMetrizableSpace.toMetrizableSpace (X := DoubleArrow) (h := hpm))

/-- Every closed subset is a `G_δ`-set, obtained by taking countable open intersections slice by
slice over the discrete second factor. -/
theorem gDeltaSpace : GDeltaSpace Space := by
  refine ⟨fun s hs ↦ ?_⟩
  have hslice : ∀ r : WithDiscreteTopology ℝ,
      ∃ U : ℕ → Set DoubleArrow,
        (∀ n, IsOpen (U n)) ∧ (fun p ↦ (p, r)) ⁻¹' s = ⋂ n, U n := by
    intro r
    have hcl : IsClosed ((fun p : DoubleArrow ↦ (p, r)) ⁻¹' s) :=
      hs.preimage (Continuous.prodMk_left r)
    exact isGδ_iff_eq_iInter_nat.mp hcl.isGδ
  choose U hUo hUe using hslice
  refine isGδ_iff_eq_iInter_nat.mpr ⟨fun n ↦ ⋃ r, U r n ×ˢ {r}, ?_, ?_⟩
  · intro n
    exact isOpen_iUnion fun r ↦ (hUo r n).prod (isOpen_discrete _)
  · ext ⟨p, r⟩
    have hmem : (p, r) ∈ s ↔ p ∈ ⋂ n, U r n := by
      rw [← hUe r]
      rfl
    rw [hmem]
    simp only [mem_iInter, mem_iUnion, mem_prod, mem_singleton_iff]
    constructor
    · intro hp n
      exact ⟨r, hp n, rfl⟩
    · intro hp n
      obtain ⟨r', hpr', hrr'⟩ := hp n
      rwa [hrr']

/-- The product is homogeneous, combining homogeneity of the double arrow with transpositions of
the discrete real line. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  constructor
  classical
  rintro ⟨p₁, r₁⟩ ⟨p₂, r₂⟩
  obtain ⟨h₁, hh₁⟩ := DoubleArrow.homogeneous.out p₁ p₂
  let h₂ : WithDiscreteTopology ℝ ≃ₜ WithDiscreteTopology ℝ :=
    { toEquiv := Equiv.swap r₁ r₂
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  exact ⟨h₁.prodCongr h₂, Prod.ext hh₁ (Equiv.swap_apply_left r₁ r₂)⟩

/-- The product is locally compact, as both factors are locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := by
  have hLCD : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
    ⟨fun x _ hn ↦ ⟨{x}, (isOpen_discrete {x}).mem_nhds (mem_singleton x),
      singleton_subset_iff.mpr (mem_of_mem_nhds hn), isCompact_singleton⟩⟩
  exact @Prod.locallyCompactSpace DoubleArrow (WithDiscreteTopology ℝ) _ _ inferInstance hLCD

/-- The space is not proximal because a closed copy of the separable non-second-countable double
arrow embeds in it. -/
theorem not_proximalSpace : ¬ ProximalSpace Space := by
  intro hprox
  let r₀ : WithDiscreteTopology ℝ := WithTopology.toTopology ⊥ (0 : ℝ)
  have hce : IsClosedEmbedding (fun p : DoubleArrow ↦ (p, r₀)) :=
    (Continuous.prodMk_left r₀).isClosedEmbedding fun _ _ h ↦ congrArg Prod.fst h
  have : ProximalSpace DoubleArrow := ProximalSpace.of_closedEmbedding (h := hprox) hce
  exact DoubleArrow.not_secondCountableTopology ProximalSpace.second_countable

end DoubleArrowProdDiscReal

/-! ### 2. Σ-power of the pseudo-arc over `ℝ` -/

namespace SigmaPseudoArc

/-- A wrapper around the pseudo-arc carrying an auxiliary algebraic group structure used only
to form the Σ-product. -/
structure Carrier : Type where
  /-- The underlying point of the pseudo-arc. -/
  val : PseudoArcConstruction.Space

/-- The topology on `Carrier` pulled back from the pseudo-arc. -/
instance instTopologicalSpaceCarrier : TopologicalSpace Carrier :=
  TopologicalSpace.induced Carrier.val inferInstance

/-- The canonical homeomorphism between `Carrier` and the pseudo-arc. -/
def carrierHomeo : Carrier ≃ₜ PseudoArcConstruction.Space where
  toFun := Carrier.val
  invFun := Carrier.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- `Carrier` is compact, being homeomorphic to the pseudo-arc. -/
instance instCompactSpaceCarrier : CompactSpace Carrier :=
  carrierHomeo.symm.compactSpace

/-- `Carrier` is Hausdorff, being homeomorphic to the pseudo-arc. -/
instance instT2SpaceCarrier : T2Space Carrier :=
  carrierHomeo.isEmbedding.t2Space

/-- `Carrier` is metrizable, being homeomorphic to the pseudo-arc. -/
instance instMetrizableSpaceCarrier : MetrizableSpace Carrier :=
  carrierHomeo.isEmbedding.metrizableSpace

/-- `Carrier` is preconnected, being homeomorphic to the pseudo-arc. -/
instance instPreconnectedSpaceCarrier : PreconnectedSpace Carrier :=
  ⟨by
    rw [← carrierHomeo.symm.surjective.range_eq]
    exact isPreconnected_range carrierHomeo.symm.continuous⟩

/-- `Carrier` is nontrivial, being homeomorphic to the pseudo-arc. -/
instance instNontrivialCarrier : Nontrivial Carrier :=
  carrierHomeo.symm.injective.nontrivial

/-- `Carrier` has cardinality continuum, matching `ℝ`. -/
theorem carrierCard : #Carrier = #ℝ := by
  have heq : #Carrier = #PseudoArcConstruction.Space :=
    Cardinal.mk_congr ⟨Carrier.val, Carrier.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq]
  refine le_antisymm ?_ ?_
  · calc #PseudoArcConstruction.Space
        ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective
            (Subtype.val_injective :
              Function.Injective (Subtype.val : PseudoArcConstruction.Space → ℝ × ℝ))
      _ = #ℝ * #ℝ := by rw [Cardinal.mk_prod, Cardinal.lift_id]
      _ = #ℝ := by rw [Cardinal.mk_real, Cardinal.continuum_mul_self]
  · calc #ℝ = #unitInterval := by rw [Cardinal.mk_real, Cardinal.mk_unitInterval]
      _ ≤ #PseudoArcConstruction.Space :=
          Cardinal.mk_le_of_surjective
            (PseudoArcConstruction.ChartChain.surjective_intervalMap
              PseudoArcConstruction.initial)

/-- An algebraic group structure on `Carrier` transported from `Multiplicative ℝ`, used purely
to choose a basepoint for the Σ-product. -/
instance instGroupCarrier : Group Carrier :=
  Equiv.group
    ((Classical.choice (Cardinal.eq.mp carrierCard)).trans
      (Multiplicative.ofAdd : ℝ ≃ Multiplicative ℝ))

/-- The Σ-power of the pseudo-arc over `ℝ`. -/
abbrev Space : Type := ↥(sigmaProduct ℝ Carrier)

/-- The Σ-power of the pseudo-arc is nontrivial. -/
instance instNontrivialSpace : Nontrivial Space := by
  obtain ⟨m, hm⟩ := exists_ne (1 : Carrier)
  exact ⟨⟨1, SigmaProduct.single 0 m, fun h ↦ by
    have h0 := congrArg (fun x : Space ↦ x.val 0) h
    rw [SigmaProduct.single_apply_same] at h0
    exact hm h0.symm⟩⟩

/-- The Σ-power of the pseudo-arc is connected: the finite-support faces form a dense union of
connected subspaces meeting at the basepoint. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  let K (F : Finset ℝ) : Set Space :=
    range (SigmaProduct.pad (M := Carrier) (F : Set ℝ) F.countable_toSet)
  have hK_pre : ∀ F : Finset ℝ, IsPreconnected (K F) := fun F ↦
    isPreconnected_range (SigmaProduct.continuous_pad (M := Carrier) (F : Set ℝ) F.countable_toSet)
  have h1_mem : (1 : Space) ∈ ⋂ F : Finset ℝ, K F := by
    rw [mem_iInter]
    intro F
    exact ⟨fun i ↦ (1 : Space).val i,
      SigmaProduct.pad_restrict (F : Set ℝ) F.countable_toSet 1
        (fun _ hi ↦ (Function.mem_mulSupport.mp hi rfl).elim)⟩
  have hU_pre : IsPreconnected (⋃ F : Finset ℝ, K F) :=
    isPreconnected_iUnion ⟨1, h1_mem⟩ hK_pre
  have hcl : closure (⋃ F : Finset ℝ, K F) = univ := by
    rw [eq_univ_iff_forall]
    intro x
    let q : Finset ℝ → Space := fun F ↦
      SigmaProduct.pad (M := Carrier) (F : Set ℝ) F.countable_toSet fun i ↦ x.val i
    refine mem_closure_of_tendsto (f := q) (b := atTop) ?_ ?_
    · rw [tendsto_subtype_rng, tendsto_pi_nhds]
      intro i
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop ({i} : Finset ℝ)] with F hF
      exact (SigmaProduct.padFun_of_mem
        (fun j : (F : Set ℝ) ↦ x.val j) (hF (Finset.mem_singleton_self i))).symm
    · exact Eventually.of_forall fun F ↦ mem_iUnion.mpr ⟨F, ⟨fun i ↦ x.val i, rfl⟩⟩
  exact ⟨hcl ▸ hU_pre.closure⟩

/-- The Σ-power of the pseudo-arc over `ℝ` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace Space :=
  SigmaPowers.not_locallyCompact

/-- The Σ-power of the pseudo-arc over `ℝ` is normal. -/
theorem normalSpace : NormalSpace Space :=
  SigmaPowers.normalSpace

/-- Every countable subset has compact closure, lying inside a compact countable-support face. -/
theorem omegaBounded : ∀ s : Set Space, s.Countable → IsCompact (closure s) := by
  intro s hs
  obtain ⟨J, hJ, hJs⟩ := SigmaProduct.common_support hs
  have hK : IsCompact (range (SigmaProduct.pad (M := Carrier) J hJ)) :=
    isCompact_range (SigmaProduct.continuous_pad (M := Carrier) J hJ)
  have hsK : s ⊆ range (SigmaProduct.pad (M := Carrier) J hJ) := fun x hx ↦
    ⟨fun i ↦ x.val i, SigmaProduct.pad_restrict J hJ x (hJs x hx)⟩
  exact hK.of_isClosed_subset isClosed_closure (closure_minimal hsK hK.isClosed)

/-- Every path in the Σ-power of the pseudo-arc is constant, since every coordinate projection
lands in the totally path-disconnected pseudo-arc. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  have hM : TotallyPathDisconnectedSpace Carrier :=
    ⟨fun x y h ↦ carrierHomeo.injective
      (PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined _ _
        (h.map carrierHomeo.continuous))⟩
  exact ⟨fun x y h ↦ Subtype.ext (funext fun i ↦
    hM.eq_of_joined _ _
      (h.map ((continuous_apply (A := fun _ : ℝ ↦ Carrier) i).comp continuous_subtypeVal)))⟩

end SigmaPseudoArc

/-! ### 3. Punctured Σ-product of `[0, 1]^𝔠` -/

namespace PuncturedSigmaCube

/-- Uncountable index type of cardinality continuum. -/
abbrev Idx : Type := ℕ → Bool

private def natIdx (k : ℕ) : Idx := fun m ↦ decide (k = m)

private lemma natIdx_injective : Function.Injective natIdx := by
  intro k l h
  have hk : natIdx k k = natIdx l k := congrFun h k
  exact (by simpa [natIdx] using hk : l = k).symm

private lemma exists_notMem_of_countable {S : Set Idx} (hS : S.Countable) : ∃ j : Idx, j ∉ S := by
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hS
  refine ⟨fun n ↦ !(f n n), fun hmem ↦ ?_⟩
  obtain ⟨n, hn⟩ := hf hmem
  have hnn := congrFun hn n
  cases hfn : f n n <;> simp [hfn] at hnn

/-- The Tychonoff cube `[0, 1] ^ Idx`. -/
abbrev Cube : Type := Idx → unitInterval

/-- The support of a point in the cube. -/
def supp (x : Cube) : Set Idx := {i : Idx | x i ≠ 0}

/-- The punctured Σ-product of `[0, 1] ^ Idx`: countably supported nonzero points. -/
abbrev Space : Type := {x : Cube // (supp x).Countable ∧ ∃ i : Idx, x i ≠ 0}

open Classical in
private def basisPt (k : ℕ) : Space :=
  ⟨Function.update (fun _ ↦ (0 : unitInterval)) (natIdx k) 1,
    (countable_singleton (natIdx k)).mono fun i hi ↦ by
      by_contra hne
      exact hi (Function.update_of_ne hne _ _),
    ⟨natIdx k, by rw [Function.update_self]; exact one_ne_zero⟩⟩

/-- The punctured Σ-cube is nonempty. -/
instance instNonemptySpace : Nonempty Space := ⟨basisPt 0⟩

open Classical in
/-- The punctured Σ-cube is nontrivial. -/
instance instNontrivialSpace : Nontrivial Space :=
  ⟨⟨basisPt 0, basisPt 1, fun h ↦ by
    have h0 : (basisPt 0).val (natIdx 0) = (basisPt 1).val (natIdx 0) :=
      congrArg (fun x : Space ↦ x.val (natIdx 0)) h
    have hne : natIdx 0 ≠ natIdx 1 := fun heq ↦ zero_ne_one (natIdx_injective heq)
    simp only [basisPt, Function.update_self, Function.update_of_ne hne] at h0
    exact one_ne_zero h0⟩⟩

private lemma exists_finset_open {U : Set Space} (hU : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ F : Finset Idx, ∀ y : Space, (∀ i ∈ F, y.val i = x.val i) → y ∈ U := by
  obtain ⟨V, hVo, hVU⟩ := isOpen_induced_iff.mp hU
  have hxV : x.val ∈ V := by rwa [← hVU] at hx
  obtain ⟨F, W, hW, hFV⟩ := isOpen_pi_iff.mp hVo x.val hxV
  refine ⟨F, fun y hy ↦ ?_⟩
  rw [← hVU]
  exact hFV fun i hi ↦ by rw [hy i hi]; exact (hW i hi).2

private lemma exists_approx {x : Space} {A : Set Space} (hx : x ∈ closure A)
    (F : Finset Idx) (n : ℕ) :
    ∃ a ∈ A, ∀ i ∈ F, |((a.val i : unitInterval) : ℝ) - ((x.val i : unitInterval) : ℝ)| <
      1 / ((n : ℝ) + 1) := by
  let U : Set Space :=
    ⋂ i ∈ F, {y : Space |
      |((y.val i : unitInterval) : ℝ) - ((x.val i : unitInterval) : ℝ)| < 1 / ((n : ℝ) + 1)}
  have hUo : IsOpen U := isOpen_biInter_finset fun i _ ↦
    isOpen_lt
      (((continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)).sub
        continuous_const).abs)
      continuous_const
  have hxU : x ∈ U := mem_iInter₂.mpr fun i _ ↦ by
    simp only [mem_ofPred_eq, sub_self, abs_zero]
    positivity
  obtain ⟨a, haU, haA⟩ := mem_closure_iff.mp hx U hUo hxU
  exact ⟨a, haA, fun i hi ↦ mem_iInter₂.mp haU i hi⟩

/-- The punctured Σ-cube has countable strong fan tightness. -/
theorem fanTightness : FanTightness .one Space := by
  classical
  refine ⟨fun x S hx ↦ ?_⟩
  choose enum henum using fun y : Space ↦ countable_iff_exists_subset_range.mp y.property.1
  choose pick hpick_mem hpick_close using fun n F ↦ exists_approx (hx n) F n
  let coordSet : ℕ → (ℕ → Space) → Finset Idx := fun n f ↦
    (Finset.range (n + 1) ×ˢ Finset.range (n + 1)).image (fun km ↦ enum (f km.1) km.2)
  let state : ℕ → ℕ → Space :=
    Nat.rec (motive := fun _ ↦ ℕ → Space) (fun _ ↦ x) fun n f ↦
      Function.update f (n + 1) (pick n (coordSet n f))
  have hstate_succ : ∀ n,
      state (n + 1) = Function.update (state n) (n + 1) (pick n (coordSet n (state n))) :=
    fun _ ↦ rfl
  have hstate_stable : ∀ {m n k : ℕ}, k ≤ m → m ≤ n → state n k = state m k := by
    intro m n k hkm hmn
    induction n, hmn using Nat.le_induction with
    | base => rfl
    | succ n hmn ih =>
      rw [hstate_succ, Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le (hkm.trans hmn)))]
      exact ih
  let a : ℕ → Space := fun n ↦ state (n + 1) (n + 1)
  have ha_eq : ∀ n, a n = pick n (coordSet n (state n)) := fun n ↦ by
    simp only [a, hstate_succ, Function.update_self]
  refine ⟨fun n ↦ {a n}, fun n ↦ singleton_subset_iff.mpr (by rw [ha_eq n]; exact hpick_mem n _),
    fun n ↦ CoverGames.Size.allows_singleton _ _, ?_⟩
  refine mem_closure_of_tendsto (f := a) (b := atTop) ?_
    (.of_forall fun n ↦ mem_iUnion.mpr ⟨n, rfl⟩)
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ tendsto_subtype_rng.mpr ?_)
  by_cases hi : ∃ k m : ℕ, enum (state k k) m = i
  · obtain ⟨k, m, hkm⟩ := hi
    refine Metric.tendsto_atTop.mpr fun ε hε ↦ ?_
    obtain ⟨M, hM⟩ := exists_nat_gt (1 / ε)
    refine ⟨max (max k m) M, fun n hn ↦ ?_⟩
    have hk : k ≤ n := (le_max_left k m).trans ((le_max_left _ M).trans hn)
    have hm : m ≤ n := (le_max_right k m).trans ((le_max_left _ M).trans hn)
    have hMn : M ≤ n := (le_max_right _ M).trans hn
    have hi_mem : i ∈ coordSet n (state n) := by
      refine Finset.mem_image.mpr ⟨(k, m),
        Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hk),
          Finset.mem_range.mpr (Nat.lt_succ_of_le hm)⟩, ?_⟩
      rw [hstate_stable le_rfl hk, hkm]
    have hclose := hpick_close n (coordSet n (state n)) i hi_mem
    rw [Real.dist_eq, ha_eq n]
    refine hclose.trans ?_
    have hMpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have h1 : 1 / ε < (n : ℝ) + 1 := by
      have hMn' : (M : ℝ) ≤ (n : ℝ) := by exact_mod_cast hMn
      linarith
    rw [div_lt_iff₀ hMpos, mul_comm]
    exact (div_lt_iff₀ hε).mp h1
  · have hx0 : x.val i = 0 := by
      by_contra hne
      obtain ⟨m, hm⟩ := henum x hne
      exact hi ⟨0, m, hm⟩
    have ha0 : ∀ n, (a n).val i = 0 := fun n ↦ by
      by_contra hne
      obtain ⟨m, hm⟩ := henum (a n) hne
      exact hi ⟨n + 1, m, hm⟩
    have hconst : (fun n ↦ (((a n).val i : unitInterval) : ℝ)) =
        fun _ ↦ ((x.val i : unitInterval) : ℝ) := by
      funext n
      rw [ha0 n, hx0]
    rw [hconst]
    exact tendsto_const_nhds

/-- The punctured Σ-cube is locally path connected, using straight-line convex paths inside small
basic boxes that keep a nonzero coordinate strictly positive. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := by
  classical
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun x U hU hx ↦ ?_
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨F, W, hW, hFV⟩ := isOpen_pi_iff.mp hVo x.val hx
  obtain ⟨i₀, hi₀⟩ := x.property.2
  have hi₀_pos : (0 : ℝ) < (x.val i₀ : ℝ) :=
    lt_of_le_of_ne (x.val i₀).property.1 (fun h ↦ hi₀ (Subtype.ext h.symm))
  let F' : Finset Idx := insert i₀ F
  let T : Idx → Set unitInterval := fun i ↦
    (if i ∈ F then W i else univ) ∩
      (if i = i₀ then {t : unitInterval | (0 : ℝ) < (t : ℝ)} else univ)
  have hTo : ∀ i ∈ F', IsOpen (T i) := fun i _ ↦ by
    refine IsOpen.inter ?_ ?_
    · split_ifs with h
      · exact (hW i h).1
      · exact isOpen_univ
    · split_ifs
      · exact isOpen_lt continuous_const continuous_subtypeVal
      · exact isOpen_univ
  have hxT : ∀ i ∈ F', x.val i ∈ T i := fun i _ ↦ by
    refine ⟨?_, ?_⟩
    · split_ifs with h
      · exact (hW i h).2
      · trivial
    · split_ifs with h
      · rw [h]; exact hi₀_pos
      · trivial
  have hball : ∀ i : Idx, ∃ r : ℝ, 0 < r ∧ (i ∈ F' → Metric.ball (x.val i) r ⊆ T i) := fun i ↦ by
    by_cases hi : i ∈ F'
    · obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp (hTo i hi) (x.val i) (hxT i hi)
      exact ⟨r, hr, fun _ ↦ hsub⟩
    · exact ⟨1, zero_lt_one, fun h ↦ (hi h).elim⟩
  choose r hr_pos hr_sub using hball
  let N : Set Space := ⋂ i ∈ F', {y : Space | y.val i ∈ Metric.ball (x.val i) (r i)}
  have hNo : IsOpen N := isOpen_biInter_finset fun i _ ↦
    Metric.isOpen_ball.preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hxN : x ∈ N := mem_iInter₂.mpr fun i _ ↦ by
    change x.val i ∈ Metric.ball (x.val i) (r i)
    exact Metric.mem_ball_self (hr_pos i)
  refine mem_of_superset (hNo.mem_nhds hxN) fun y hy ↦ ?_
  have hyi₀_pos : (0 : ℝ) < (y.val i₀ : ℝ) := by
    have hmem : y.val i₀ ∈ T i₀ :=
      hr_sub i₀ (Finset.mem_insert_self i₀ F) (mem_iInter₂.mp hy i₀ (Finset.mem_insert_self i₀ F))
    simpa [T] using hmem.2
  let segCube : unitInterval → Cube := fun t i ↦
    ⟨(1 - (t : ℝ)) * (x.val i : ℝ) + (t : ℝ) * (y.val i : ℝ),
      add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (x.val i).property.1)
        (mul_nonneg t.property.1 (y.val i).property.1),
      by
        have h1 : (1 - (t : ℝ)) * (x.val i : ℝ) ≤ (1 - (t : ℝ)) * 1 :=
          mul_le_mul_of_nonneg_left (x.val i).property.2 (sub_nonneg.mpr t.property.2)
        have h2 : (t : ℝ) * (y.val i : ℝ) ≤ (t : ℝ) * 1 :=
          mul_le_mul_of_nonneg_left (y.val i).property.2 t.property.1
        linarith⟩
  have hseg_mem :
      ∀ t : unitInterval, (supp (segCube t)).Countable ∧ ∃ i : Idx, segCube t i ≠ 0 := by
    intro t
    refine ⟨(x.property.1.union y.property.1).mono fun i hi ↦ ?_, ⟨i₀, ?_⟩⟩
    · by_contra hni
      have hxi : x.val i = 0 := by
        by_contra hne; exact hni (Or.inl hne)
      have hyi : y.val i = 0 := by
        by_contra hne; exact hni (Or.inr hne)
      apply hi
      apply Subtype.ext
      change (1 - (t : ℝ)) * (x.val i : ℝ) + (t : ℝ) * (y.val i : ℝ) = 0
      rw [hxi, hyi, Set.Icc.coe_zero]
      ring
    · intro h0
      have h0' : (1 - (t : ℝ)) * (x.val i₀ : ℝ) + (t : ℝ) * (y.val i₀ : ℝ) = 0 :=
        congrArg Subtype.val h0
      have h1 : 0 ≤ (1 - (t : ℝ)) * (x.val i₀ : ℝ) :=
        mul_nonneg (sub_nonneg.mpr t.property.2) hi₀_pos.le
      rcases eq_or_lt_of_le t.property.1 with ht0 | htpos
      · rw [← ht0] at h0'
        linarith
      · have h2 : 0 < (t : ℝ) * (y.val i₀ : ℝ) := mul_pos htpos hyi₀_pos
        linarith
  let p : Path x y :=
    { toFun := fun t ↦ ⟨segCube t, hseg_mem t⟩
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun i ↦ Continuous.subtype_mk ?_ _) _
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      source' := by
        apply Subtype.ext
        funext i
        apply Subtype.ext
        dsimp only [segCube]
        simp only [Set.Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
      target' := by
        apply Subtype.ext
        funext i
        apply Subtype.ext
        dsimp only [segCube]
        simp only [Set.Icc.coe_one, sub_self, zero_mul, one_mul, zero_add] }
  refine ⟨p, fun t ↦ hFV fun i hiF ↦ ?_⟩
  have hiF' : i ∈ F' := Finset.mem_insert_of_mem hiF
  have hyi : dist (y.val i) (x.val i) < r i := Metric.mem_ball.mp (mem_iInter₂.mp hy i hiF')
  have hdist : dist (segCube t i) (x.val i) < r i := by
    rw [Subtype.dist_eq, Real.dist_eq] at hyi ⊢
    have heq : ((segCube t i : unitInterval) : ℝ) - (x.val i : ℝ) =
        (t : ℝ) * ((y.val i : ℝ) - (x.val i : ℝ)) := by
      change (1 - (t : ℝ)) * (x.val i : ℝ) + (t : ℝ) * (y.val i : ℝ) - (x.val i : ℝ) = _
      ring
    rw [heq, abs_mul, abs_of_nonneg t.property.1]
    have hle : (t : ℝ) * |(y.val i : ℝ) - (x.val i : ℝ)| ≤ |(y.val i : ℝ) - (x.val i : ℝ)| :=
      mul_le_of_le_one_left (abs_nonneg _) t.property.2
    exact hle.trans_lt hyi
  have hmemT : segCube t i ∈ T i := hr_sub i hiF' (Metric.mem_ball.mpr hdist)
  have h1 : segCube t i ∈ if i ∈ F then W i else univ := hmemT.1
  rw [ite_eq_left (Finset.mem_coe.mp hiF)] at h1
  exact h1

private lemma compact_transversal (U : ℕ → Set Space) (ho : ∀ n, IsOpen (U n))
    (hne : ∀ n, (U n).Nonempty) :
    ∃ K : Set Space, IsCompact K ∧ ∀ n, (K ∩ U n).Nonempty := by
  classical
  choose x hx using hne
  choose F hF using fun n ↦ exists_finset_open (ho n) (hx n)
  let C : Set Idx := ⋃ n, (supp (x n).val ∪ (F n : Set Idx))
  have hC : C.Countable := countable_iUnion fun n ↦ (x n).property.1.union (F n).countable_toSet
  obtain ⟨j, hj⟩ := exists_notMem_of_countable hC
  let K₀ : Set Cube := {y : Cube | y j = 1 ∧ ∀ i, i ∉ insert j C → y i = 0}
  have hK₀_closed : IsClosed K₀ := by
    have heq : K₀ = {y : Cube | y j = 1} ∩ ⋂ i ∈ (insert j C)ᶜ, {y : Cube | y i = 0} := by
      ext y
      simp only [K₀, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff]
    rw [heq]
    exact (isClosed_eq (continuous_apply j) continuous_const).inter
      (isClosed_biInter fun i _ ↦ isClosed_eq (continuous_apply i) continuous_const)
  have hK₀_mem : ∀ y ∈ K₀, (supp y).Countable ∧ ∃ i : Idx, y i ≠ 0 := by
    intro y hy
    refine ⟨(hC.insert j).mono fun i hi ↦ ?_, ⟨j, by rw [hy.1]; exact one_ne_zero⟩⟩
    by_contra hni
    exact hi (hy.2 i hni)
  let K : Set Space := {z : Space | z.val ∈ K₀}
  refine ⟨K, ?_, fun n ↦ ?_⟩
  · rw [IsEmbedding.subtypeVal.isCompact_iff]
    have he : Subtype.val '' K = K₀ := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact hz
      · intro hy
        exact ⟨⟨y, hK₀_mem y hy⟩, hy, rfl⟩
    rw [he]
    exact hK₀_closed.isCompact
  · let y : Cube := Function.update (x n).val j 1
    have hyK₀ : y ∈ K₀ := by
      refine ⟨Function.update_self .., fun i hi ↦ ?_⟩
      have hij : i ≠ j := fun h ↦ hi (by rw [h]; exact mem_insert j C)
      have hiC : i ∉ C := fun h ↦ hi (mem_insert_of_mem j h)
      have hisupp : i ∉ supp (x n).val := fun h ↦ hiC (mem_iUnion.mpr ⟨n, Or.inl h⟩)
      dsimp only [y]
      rw [Function.update_of_ne hij]
      by_contra hne0
      exact hisupp hne0
    let z : Space := ⟨y, hK₀_mem y hyK₀⟩
    refine ⟨z, hyK₀, hF n z fun i hi ↦ ?_⟩
    have hij : i ≠ j := fun h ↦ hj (by rw [← h]; exact mem_iUnion.mpr ⟨n, Or.inr hi⟩)
    dsimp only [z, y]
    exact Function.update_of_ne hij _ _

/-- The punctured Σ-cube is pseudocompact, since every sequence of nonempty open sets meets a
common compact face. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  suffices ∃ M : ℝ, ∀ x : Space, |f x| ≤ M by
    obtain ⟨M, hM⟩ := this
    exact ⟨⟨M, forall_mem_range.mpr fun x ↦ (abs_le.mp (hM x)).2⟩,
      ⟨-M, forall_mem_range.mpr fun x ↦ (abs_le.mp (hM x)).1⟩⟩
  by_contra! h
  obtain ⟨K, hc, hu⟩ := compact_transversal (fun n ↦ {x : Space | (n : ℝ) < |f x|})
    (fun _ ↦ isOpen_lt continuous_const f.continuous.abs) (fun n ↦ h n)
  obtain ⟨M, hM⟩ := (hc.image f.continuous.abs).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨x, hx, hnx⟩ := hu n
  have hlt : (n : ℝ) < |f x| := hnx
  exact hn.not_ge (hlt.le.trans (hM (mem_image_of_mem _ hx)))

/-- The punctured Σ-cube is not countably paracompact: the decreasing closed sets
`F n = {x | ∀ i, x i ≤ 1 / (n + 1)}` have empty intersection, yet the closures of any open
enlargements meet at a standard basis point `e_γ`. -/
theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace Space := by
  classical
  intro hX
  let F : ℕ → Set Space := fun n ↦
    {x : Space | ∀ i : Idx, ((x.val i : unitInterval) : ℝ) ≤ 1 / ((n : ℝ) + 1)}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ by
    have heq : F n =
        ⋂ i : Idx, {x : Space | ((x.val i : unitInterval) : ℝ) ≤ 1 / ((n : ℝ) + 1)} := by
      ext x; simp only [F, mem_ofPred_eq, mem_iInter]
    rw [heq]
    exact isClosed_iInter fun i ↦
      isClosed_le (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))
        continuous_const
  have hFa : Antitone F := fun m n hmn x hx i ↦
    (hx i).trans (one_div_le_one_div_of_le (by positivity)
      (by have : (m : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hmn; linarith))
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := x.property.2
    have hpos : (0 : ℝ) < (x.val i : ℝ) :=
      lt_of_le_of_ne (x.val i).property.1 (fun h ↦ hi (Subtype.ext h.symm))
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / (x.val i : ℝ))
    have hle : (x.val i : ℝ) ≤ 1 / ((n : ℝ) + 1) := (mem_iInter.mp hx n) i
    have h1 : 1 < (n : ℝ) * (x.val i : ℝ) := (div_lt_iff₀ hpos).mp hn
    have h2 : (x.val i : ℝ) * ((n : ℝ) + 1) ≤ 1 := (le_div_iff₀ (by positivity)).mp hle
    rw [mul_add, mul_one, mul_comm (x.val i : ℝ) (n : ℝ)] at h2
    linarith
  obtain ⟨G, hGo, hFG, -, hGe⟩ := hX.exists_open_iInter_closure_eq_empty hFc hFa hF
  let valN : ℕ → unitInterval := fun n ↦
    ⟨1 / ((n : ℝ) + 1), by positivity,
      div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity)⟩
  have hval_ne : ∀ n, valN n ≠ 0 := fun n h ↦ by
    have h0 : (1 : ℝ) / ((n : ℝ) + 1) = 0 := congrArg Subtype.val h
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    linarith
  let eCube : ℕ → ℕ → Cube := fun n k ↦
    Function.update (fun _ ↦ (0 : unitInterval)) (natIdx k) (valN n)
  have he_mem : ∀ n k, (supp (eCube n k)).Countable ∧ ∃ i : Idx, eCube n k i ≠ 0 := fun n k ↦ by
    refine ⟨(countable_singleton (natIdx k)).mono fun i hi ↦ ?_, ⟨natIdx k, ?_⟩⟩
    · by_contra hne
      exact hi (Function.update_of_ne hne _ _)
    · dsimp only [eCube]
      rw [Function.update_self]
      exact hval_ne n
  let e : ℕ → ℕ → Space := fun n k ↦ ⟨eCube n k, he_mem n k⟩
  have heG : ∀ n k, e n k ∈ G n := fun n k ↦ hFG n fun i ↦ by
    by_cases h : i = natIdx k
    · subst h
      change ((eCube n k (natIdx k) : unitInterval) : ℝ) ≤ 1 / ((n : ℝ) + 1)
      dsimp only [eCube]
      rw [Function.update_self]
    · change ((eCube n k i : unitInterval) : ℝ) ≤ 1 / ((n : ℝ) + 1)
      have h0 : eCube n k i = 0 := Function.update_of_ne h _ _
      rw [h0, Set.Icc.coe_zero]
      positivity
  choose S hS using fun n k ↦ exists_finset_open (hGo n) (heG n k)
  let C : Set Idx := range natIdx ∪ ⋃ n, ⋃ k, (S n k : Set Idx)
  have hC : C.Countable := (countable_range natIdx).union
    (countable_iUnion fun n ↦ countable_iUnion fun k ↦ (S n k).countable_toSet)
  obtain ⟨γ, hγ⟩ := exists_notMem_of_countable hC
  let pCube : Cube := Function.update (fun _ ↦ (0 : unitInterval)) γ 1
  have hp_mem : (supp pCube).Countable ∧ ∃ i : Idx, pCube i ≠ 0 := by
    refine ⟨(countable_singleton γ).mono fun i hi ↦ ?_, ⟨γ, ?_⟩⟩
    · by_contra hne
      exact hi (Function.update_of_ne hne _ _)
    · dsimp only [pCube]
      rw [Function.update_self]
      exact one_ne_zero
  let p : Space := ⟨pCube, hp_mem⟩
  have hp_cl : ∀ n, p ∈ closure (G n) := fun n ↦ by
    refine mem_closure_iff.mpr fun W hWo hpW ↦ ?_
    obtain ⟨T, hT⟩ := exists_finset_open hWo hpW
    have hfin : (natIdx ⁻¹' (T : Set Idx)).Finite :=
      T.finite_toSet.preimage natIdx_injective.injOn
    obtain ⟨k, -, hk⟩ := (Set.infinite_univ.sdiff hfin).nonempty
    let zCube : Cube := Function.update (e n k).val γ 1
    have hz_mem : (supp zCube).Countable ∧ ∃ i : Idx, zCube i ≠ 0 := by
      refine ⟨((e n k).property.1.insert γ).mono fun i hi ↦ ?_, ⟨γ, ?_⟩⟩
      · by_contra hni
        have hiγ : i ≠ γ := fun h ↦ hni (by rw [h]; exact mem_insert γ _)
        have hie : i ∉ supp (e n k).val := fun h ↦ hni (mem_insert_of_mem γ h)
        apply hi
        dsimp only [zCube]
        rw [Function.update_of_ne hiγ]
        by_contra hne0
        exact hie hne0
      · dsimp only [zCube]
        rw [Function.update_self]
        exact one_ne_zero
    let z : Space := ⟨zCube, hz_mem⟩
    refine ⟨z, hT z fun i hiT ↦ ?_, hS n k z fun i hiS ↦ ?_⟩
    · by_cases hiγ : i = γ
      · subst hiγ
        dsimp only [z, zCube, p, pCube]
        rw [Function.update_self, Function.update_self]
      · have hik : i ≠ natIdx k := fun h ↦ hk (by rw [mem_preimage, Finset.mem_coe, ← h]; exact hiT)
        dsimp only [z, zCube, p, pCube]
        rw [Function.update_of_ne hiγ, Function.update_of_ne hiγ]
        change eCube n k i = 0
        exact Function.update_of_ne hik _ _
    · have hiγ : i ≠ γ := fun h ↦
        hγ (by rw [← h]; exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨k, hiS⟩⟩))
      dsimp only [z, zCube]
      exact Function.update_of_ne hiγ _ _
  exact (eq_empty_iff_forall_notMem.mp hGe) p (mem_iInter.mpr hp_cl)

/-- The punctured Σ-cube is Tychonoff, as a subspace of the compact Hausdorff cube `[0, 1]^Idx`. -/
theorem tychonoffSpace : CompletelyRegularSpace Space ∧ T2Space Space := by
  have : CompactSpace Cube := inferInstance
  have : T2Space Cube := inferInstance
  exact ⟨inferInstance, inferInstance⟩

end PuncturedSigmaCube

/-! ### 4. Complete arc space over Rudin's Dowker space plus an isolated point -/

namespace RudinArcPlusIsolated

/-- The disjoint sum of `RudinArcSpace` and a single isolated point. -/
abbrev Space : Type := RudinArcSpace ⊕ Unit

/-- The space is not countably metacompact because `RudinArcSpace` embeds as a closed subspace. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace Space := by
  intro h
  have : CountablyMetacompactSpace Space := h
  exact RudinArcSpace.not_countablyMetacompactSpace
    (IsClosedEmbedding.inl (X := RudinArcSpace) (Y := Unit)).countablyMetacompactSpace

/-- The adjoined `Unit` summand is an isolated point. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨⟨Sum.inr (), ?_⟩⟩
  have hopen : IsOpen ((Sum.inr : Unit → Space) '' {()}) :=
    (IsOpenEmbedding.inr (X := RudinArcSpace) (Y := Unit)).isOpenMap {()} (isOpen_discrete _)
  rwa [image_singleton] at hopen

/-- The space is locally injectively path connected, being Hausdorff and locally path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end RudinArcPlusIsolated

/-! ### 5. Uniform-height cone over a generalised Mrówka Ψ-space of size `2 ^ 𝔠` -/

namespace UniformConeLargePsi

/-- A ground set of cardinality `2 ^ 𝔠` in `Type 0`. -/
abbrev D : Type := Set (Set ℕ)

/-- The ground set `D` has cardinality `2 ^ 𝔠`. -/
theorem mk_D : Cardinal.mk D = 2 ^ Cardinal.continuum := by
  change #(Set (Set ℕ)) = 2 ^ 𝔠
  rw [Cardinal.mk_set, Cardinal.mk_set_nat]

/-- An almost-disjoint family of countably infinite subsets of `D`. -/
structure IsCountableAD (𝒜 : Set (Set D)) : Prop where
  /-- Every member of the family is countable. -/
  countable_members : ∀ A ∈ 𝒜, A.Countable
  /-- Every member of the family is infinite. -/
  infinite_members : ∀ A ∈ 𝒜, A.Infinite
  /-- Distinct members have finite intersection. -/
  finite_inter : 𝒜.Pairwise fun A B ↦ (A ∩ B).Finite

/-- A maximal almost-disjoint family of countably infinite subsets of `D`. -/
structure IsCountableMAD (𝒜 : Set (Set D)) : Prop extends IsCountableAD 𝒜 where
  /-- Every countably infinite subset of `D` has infinite intersection with some member. -/
  meets_countable_infinite : ∀ B : Set D, B.Countable → B.Infinite → ∃ A ∈ 𝒜, (A ∩ B).Infinite

/-- Zorn's lemma yields a maximal almost-disjoint family of countably infinite subsets of `D`. -/
theorem exists_countableMAD : ∃ 𝒜 : Set (Set D), IsCountableMAD 𝒜 := by
  classical
  have hempty : IsCountableAD (∅ : Set (Set D)) :=
    ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  have hbound : ∀ c ⊆ {𝒜 : Set (Set D) | IsCountableAD 𝒜},
      IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 : Set (Set D) | IsCountableAD 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
    constructor
    · intro A hA
      obtain ⟨s, hs, hAs⟩ := hA
      exact (hc hs).countable_members A hAs
    · intro A hA
      obtain ⟨s, hs, hAs⟩ := hA
      exact (hc hs).infinite_members A hAs
    · intro A hA B hB hAB
      obtain ⟨s, hs, hAs⟩ := hA
      obtain ⟨t, ht, hBt⟩ := hB
      rcases hchain.total hs ht with hst | hts
      · exact (hc ht).finite_inter (hst hAs) hBt hAB
      · exact (hc hs).finite_inter hAs (hts hBt) hAB
  obtain ⟨𝒜, _, hmax⟩ := zorn_subset_nonempty
    {𝒜 : Set (Set D) | IsCountableAD 𝒜} hbound ∅ hempty
  refine ⟨𝒜, ⟨hmax.prop, ?_⟩⟩
  intro B hBc hBi
  by_contra hn
  have hfin : ∀ A ∈ 𝒜, (A ∩ B).Finite := by
    intro A hA
    exact Set.not_infinite.mp fun hi ↦ hn ⟨A, hA, hi⟩
  have hins : IsCountableAD (insert B 𝒜) := by
    constructor
    · intro A hA
      rcases hA with rfl | hA
      · exact hBc
      · exact hmax.prop.countable_members A hA
    · intro A hA
      rcases hA with rfl | hA
      · exact hBi
      · exact hmax.prop.infinite_members A hA
    · intro C hC E hE hCE
      rcases hC with rfl | hC <;> rcases hE with rfl | hE
      · exact (hCE rfl).elim
      · simpa only [inter_comm] using hfin E hE
      · exact hfin C hC
      · exact hmax.prop.finite_inter hC hE hCE
  have hBA : B ∈ 𝒜 := hmax.le_of_ge hins (subset_insert B 𝒜) (mem_insert B 𝒜)
  exact hBi (by simpa using hfin B hBA)

/-- A fixed maximal almost-disjoint family of countably infinite subsets of `D`. -/
def madFamily : Set (Set D) :=
  Classical.choose exists_countableMAD

/-- The chosen family `madFamily` is maximal almost-disjoint. -/
theorem madFamily_spec : IsCountableMAD madFamily :=
  Classical.choose_spec exists_countableMAD

/-- The generalised Mrówka Ψ-space over `D` with limit points indexed by `madFamily`. -/
inductive GenPsi : Type
  /-- An isolated ground point indexed by `d : D`. -/
  | pt (d : D)
  /-- A limit point indexed by a member of `madFamily`. -/
  | point (A : madFamily)

/-- The Mrówka Ψ-topology on `GenPsi`. -/
instance instTopologicalSpaceGenPsi : TopologicalSpace GenPsi where
  IsOpen U := ∀ A : madFamily, GenPsi.point A ∈ U → (A.val \ GenPsi.pt ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hU hV := by
    intro A hA
    simpa only [preimage_inter, sdiff_inter] using (hU A hA.1).union (hV A hA.2)
  isOpen_sUnion S hS := by
    intro A hA
    obtain ⟨U, hUS, hAU⟩ := hA
    apply (hS U hUS A hAU).subset
    intro d hd
    exact ⟨hd.1, fun h ↦ hd.2 ⟨U, hUS, h⟩⟩

/-- `GenPsi` is nonempty. -/
instance instNonemptyGenPsi : Nonempty GenPsi := ⟨.pt ∅⟩

private def basic (A : madFamily) (F : Finset A.val) : Set GenPsi :=
  {GenPsi.point A} ∪ (fun d : A.val ↦ GenPsi.pt d.val) '' ((F : Set A.val)ᶜ)

private theorem mem_basic (A : madFamily) (F : Finset A.val) :
    GenPsi.point A ∈ basic A F :=
  Or.inl rfl

private theorem point_mem_basic_iff {A B : madFamily} {F : Finset A.val} :
    GenPsi.point B ∈ basic A F ↔ B = A := by
  constructor
  · rintro (h | ⟨_, _, hd⟩)
    · exact GenPsi.point.inj (mem_singleton_iff.mp h)
    · cases hd
  · rintro rfl
    exact Or.inl rfl

private theorem pt_mem_basic_iff {A : madFamily} {F : Finset A.val} {d : D} :
    GenPsi.pt d ∈ basic A F ↔ ∃ h : d ∈ A.val, (⟨d, h⟩ : A.val) ∉ F := by
  constructor
  · rintro (h | ⟨⟨x, hxA⟩, hxF, hxd⟩)
    · cases mem_singleton_iff.mp h
    · have heq : x = d := GenPsi.pt.inj hxd
      subst x
      exact ⟨hxA, fun hmem ↦ hxF (Finset.mem_coe.mpr hmem)⟩
  · rintro ⟨hd, hnd⟩
    exact Or.inr ⟨⟨d, hd⟩, fun hmem ↦ hnd (Finset.mem_coe.mp hmem), rfl⟩

private theorem isOpen_singleton_pt (d : D) : IsOpen ({GenPsi.pt d} : Set GenPsi) := by
  intro A hA
  cases mem_singleton_iff.mp hA

private theorem isClosed_singleton_pt (d : D) : IsClosed ({GenPsi.pt d} : Set GenPsi) := by
  rw [← isOpen_compl_iff]
  intro A _
  apply (finite_singleton d).subset
  intro x hx
  have h1 : GenPsi.pt x ∈ ({GenPsi.pt d} : Set GenPsi) := not_not.mp hx.2
  exact mem_singleton_iff.mpr (GenPsi.pt.inj (mem_singleton_iff.mp h1))

private theorem isOpen_basic (A : madFamily) (F : Finset A.val) : IsOpen (basic A F) := by
  intro B hB
  have hBA : B = A := point_mem_basic_iff.mp hB
  subst B
  apply (F.finite_toSet.image Subtype.val).subset
  intro d hd
  by_contra hnot
  apply hd.2
  change GenPsi.pt d ∈ basic A F
  rw [pt_mem_basic_iff]
  exact ⟨hd.1, fun hmem ↦ hnot ⟨⟨d, hd.1⟩, Finset.mem_coe.mpr hmem, rfl⟩⟩

private theorem isClosed_basic (A : madFamily) (F : Finset A.val) : IsClosed (basic A F) := by
  rw [← isOpen_compl_iff]
  intro B hB
  have hBA : B ≠ A := fun h ↦ hB (by rw [h]; exact mem_basic A F)
  have hfin : (B.val ∩ A.val).Finite :=
    madFamily_spec.finite_inter B.property A.property (fun h ↦ hBA (Subtype.ext h))
  apply hfin.subset
  intro d hd
  have hmem : GenPsi.pt d ∈ basic A F := not_not.mp hd.2
  obtain ⟨hdA, _⟩ := pt_mem_basic_iff.mp hmem
  exact ⟨hd.1, hdA⟩

private theorem exists_basic_subset {A : madFamily} {U : Set GenPsi}
    (hU : IsOpen U) (hA : GenPsi.point A ∈ U) : ∃ F : Finset A.val, basic A F ⊆ U := by
  have hfin : (Subtype.val ⁻¹' (A.val \ GenPsi.pt ⁻¹' U) : Set A.val).Finite :=
    (hU A hA).preimage Subtype.val_injective.injOn
  refine ⟨hfin.toFinset, ?_⟩
  intro x hx
  rcases hx with hx | ⟨d, hd, rfl⟩
  · rw [mem_singleton_iff.mp hx]
    exact hA
  · by_contra hnu
    have hmem : d ∈ (hfin.toFinset : Set A.val) := by
      rw [hfin.coe_toFinset]
      exact ⟨d.property, hnu⟩
    exact hd hmem

/-- `GenPsi` is Hausdorff. -/
instance instT2SpaceGenPsi : T2Space GenPsi := by
  constructor
  intro x y hxy
  cases x with
  | pt d₁ =>
    cases y with
    | pt d₂ =>
      exact ⟨{GenPsi.pt d₁}, {GenPsi.pt d₂}, isOpen_singleton_pt d₁, isOpen_singleton_pt d₂,
        rfl, rfl, disjoint_singleton.mpr hxy⟩
    | point A =>
      refine ⟨{GenPsi.pt d₁}, {GenPsi.pt d₁}ᶜ, isOpen_singleton_pt d₁,
        (isClosed_singleton_pt d₁).isOpen_compl, rfl, ?_, disjoint_compl_right⟩
      intro h
      cases mem_singleton_iff.mp h
  | point A =>
    cases y with
    | pt d₂ =>
      refine ⟨{GenPsi.pt d₂}ᶜ, {GenPsi.pt d₂}, (isClosed_singleton_pt d₂).isOpen_compl,
        isOpen_singleton_pt d₂, ?_, rfl, disjoint_compl_left⟩
      intro h
      cases mem_singleton_iff.mp h
    | point B =>
      have hAB : A ≠ B := fun h ↦ hxy (congrArg GenPsi.point h)
      refine ⟨basic A ∅, (basic A ∅)ᶜ, isOpen_basic A ∅,
        (isClosed_basic A ∅).isOpen_compl, mem_basic A ∅, ?_, disjoint_compl_right⟩
      intro h
      exact hAB (point_mem_basic_iff.mp h).symm

/-- `GenPsi` is completely regular, admitting a basis of clopen neighbourhoods. -/
instance instCompletelyRegularSpaceGenPsi : CompletelyRegularSpace GenPsi := by
  classical
  refine ⟨fun x K hK hxK ↦ ?_⟩
  have hclopen : ∃ W : Set GenPsi, IsOpen W ∧ IsClosed W ∧ x ∈ W ∧ W ⊆ Kᶜ := by
    cases x with
    | pt d =>
      refine ⟨{GenPsi.pt d}, isOpen_singleton_pt d, isClosed_singleton_pt d, rfl, ?_⟩
      intro z hz
      rw [mem_singleton_iff.mp hz]
      exact hxK
    | point A =>
      obtain ⟨F, hF⟩ := exists_basic_subset hK.isOpen_compl hxK
      exact ⟨basic A F, isOpen_basic A F, isClosed_basic A F, mem_basic A F, hF⟩
  obtain ⟨W, hWo, hWc, hxW, hWK⟩ := hclopen
  let f : GenPsi → unitInterval := fun z ↦ if z ∈ W then 0 else 1
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U _
    have hpre : f ⁻¹' U =
        (if (0 : unitInterval) ∈ U then W else ∅) ∪
        (if (1 : unitInterval) ∈ U then Wᶜ else ∅) := by
      ext z
      by_cases hz : z ∈ W <;> by_cases h0 : (0 : unitInterval) ∈ U <;>
        by_cases h1 : (1 : unitInterval) ∈ U <;>
        simp [f, hz, h0, h1]
    rw [hpre]
    apply IsOpen.union
    · by_cases h0 : (0 : unitInterval) ∈ U
      · rw [ite_eq_left h0]; exact hWo
      · rw [ite_eq_right h0]; exact isOpen_empty
    · by_cases h1 : (1 : unitInterval) ∈ U
      · rw [ite_eq_left h1]; exact hWc.isOpen_compl
      · rw [ite_eq_right h1]; exact isOpen_empty
  refine ⟨f, hf_cont, ?_, ?_⟩
  · change (if x ∈ W then (0 : unitInterval) else 1) = 0
    exact ite_eq_left hxW
  · intro z hz
    change (if z ∈ W then (0 : unitInterval) else 1) = 1
    exact ite_eq_right fun hzw ↦ hWK hzw hz

private theorem mem_nhds_point_iff {A : madFamily} {U : Set GenPsi} :
    U ∈ 𝓝 (GenPsi.point A) ↔ ∃ F : Finset A.val, basic A F ⊆ U := by
  constructor
  · intro hU
    obtain ⟨V, hVU, hV, hAV⟩ := mem_nhds_iff.mp hU
    obtain ⟨F, hF⟩ := exists_basic_subset hV hAV
    exact ⟨F, hF.trans hVU⟩
  · rintro ⟨F, hF⟩
    exact mem_of_superset ((isOpen_basic A F).mem_nhds (mem_basic A F)) hF

private theorem nhds_point_hasBasis (A : madFamily) :
    (𝓝 (GenPsi.point A)).HasBasis (fun _ : Finset A.val ↦ True) (basic A) := by
  constructor
  intro U
  simp only [mem_nhds_point_iff, true_and]

/-- `GenPsi` is first countable, since every member of `madFamily` is countable. -/
instance instFirstCountableTopologyGenPsi : FirstCountableTopology GenPsi where
  nhds_generated_countable x := by
    cases x with
    | pt d =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_singleton_pt d)]
      infer_instance
    | point A =>
      have : Countable A.val := (madFamily_spec.countable_members A.val A.property).to_subtype
      exact (nhds_point_hasBasis A).isCountablyGenerated

private theorem denseRange_pt : DenseRange (GenPsi.pt : D → GenPsi) := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  cases x with
  | pt d => exact ⟨GenPsi.pt d, hx, ⟨d, rfl⟩⟩
  | point A =>
    obtain ⟨d, hdA, hd⟩ :=
      (madFamily_spec.infinite_members A.val A.property).exists_notMem_finite (hU A hx)
    have hdu : GenPsi.pt d ∈ U := by
      by_contra h
      exact hd ⟨hdA, h⟩
    exact ⟨GenPsi.pt d, hdu, ⟨d, rfl⟩⟩

private theorem bddAbove_range_pt (f : C(GenPsi, ℝ)) :
    BddAbove (range fun d : D ↦ f (GenPsi.pt d)) := by
  classical
  by_contra hn
  have hex (n : ℕ) : ∃ d : D, (n : ℝ) < f (GenPsi.pt d) := by
    obtain ⟨r, ⟨d, rfl⟩, hr⟩ := not_bddAbove_iff.mp hn (n : ℝ)
    exact ⟨d, hr⟩
  choose u hu using hex
  have hcount : (range u).Countable := countable_range u
  have hinf : (range u).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := (hfin.image (fun d ↦ f (GenPsi.pt d))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hle := hM (mem_image_of_mem (fun d ↦ f (GenPsi.pt d)) (mem_range_self n))
    exact (not_lt_of_ge hle) (hn.trans (hu n))
  obtain ⟨A, hA, hAi⟩ := madFamily_spec.meets_countable_infinite (range u) hcount hinf
  let a : madFamily := ⟨A, hA⟩
  let U : Set GenPsi := {x | f x < f (GenPsi.point a) + 1}
  have hU : IsOpen U := isOpen_lt f.continuous continuous_const
  have hpa : GenPsi.point a ∈ U := lt_add_one (f (GenPsi.point a))
  have hF : (A \ GenPsi.pt ⁻¹' U).Finite := hU a hpa
  obtain ⟨N, hN⟩ := exists_nat_gt (f (GenPsi.point a) + 1)
  obtain ⟨v, hv, hvnot⟩ := hAi.exists_notMem_finite (hF.union ((finite_Iic N).image u))
  have hfv : f (GenPsi.pt v) < f (GenPsi.point a) + 1 := by
    by_contra h
    exact hvnot (Or.inl ⟨hv.1, h⟩)
  obtain ⟨n, rfl⟩ := hv.2
  have hNn : N < n := by
    by_contra h
    exact hvnot (Or.inr ⟨n, Nat.le_of_not_gt h, rfl⟩)
  have hNn' : (N : ℝ) < (n : ℝ) := Nat.cast_lt.mpr hNn
  exact lt_asymm (hN.trans (hNn'.trans (hu n))) hfv

private theorem bddAbove_range (f : C(GenPsi, ℝ)) : BddAbove (range f) := by
  obtain ⟨M, hM⟩ := bddAbove_range_pt f
  refine ⟨M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have hsub : range (GenPsi.pt : D → GenPsi) ⊆ {y | f y ≤ M} := by
    rintro _ ⟨d, rfl⟩
    exact hM (mem_range_self d)
  exact closure_minimal hsub (isClosed_le f.continuous continuous_const) (denseRange_pt x)

/-- `GenPsi` is pseudocompact by maximality of `madFamily`. -/
instance instPseudocompactSpaceGenPsi : PseudocompactSpace GenPsi := by
  constructor
  intro f
  refine ⟨bddAbove_range f, ?_⟩
  obtain ⟨M, hM⟩ := bddAbove_range (-f)
  refine ⟨-M, ?_⟩
  rintro _ ⟨x, rfl⟩
  have h : -f x ≤ M := hM (mem_range_self x)
  exact (neg_le_neg h).trans_eq (neg_neg (f x))

/-- The uniform-height cone over the generalised Mrówka Ψ-space of size `2 ^ 𝔠`. -/
abbrev Space : Type := UniformCone GenPsi

/-- The uniform-height cone over `GenPsi` is nontrivial. -/
instance instNontrivialSpace : Nontrivial Space :=
  ⟨⟨UniformCone.apex, UniformCone.of (.pt ∅, ⟨1, zero_lt_one, le_rfl⟩),
    (UniformCone.of_ne_apex _).symm⟩⟩

/-- The uniform-height cone over `GenPsi` is contractible. -/
instance instContractibleSpace : ContractibleSpace Space :=
  GapTransfers.contractibleSpace_uniformCone

/-- The uniform-height cone over `GenPsi` is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology Space :=
  UniformCone.firstCountableTopology_iff.mpr instFirstCountableTopologyGenPsi

/-- The space has cardinality at least `2 ^ 𝔠`. -/
theorem not_cardLtTwoPowContinuum : ¬ (Cardinal.mk Space < 2 ^ Cardinal.continuum) := by
  have hinj : Function.Injective (fun d : D ↦ UniformCone.base (GenPsi.pt d)) := by
    intro d₁ d₂ h
    exact GenPsi.pt.inj (UniformCone.isEmbedding_base.injective h)
  have hle : 2 ^ Cardinal.continuum ≤ Cardinal.mk Space := by
    rw [← mk_D]
    exact Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge hle

/-- The uniform-height cone over `GenPsi` is pseudocompact. -/
theorem pseudocompactSpace : PseudocompactSpace Space :=
  uniformCone_pseudocompactSpace instPseudocompactSpaceGenPsi

/-- The uniform-height cone over `GenPsi` is Tychonoff. -/
theorem tychonoffSpace : CompletelyRegularSpace Space ∧ T2Space Space :=
  ⟨UniformCone.completelyRegularSpace, inferInstance⟩

/-- The uniform-height cone over `GenPsi` is simply connected, hence has unique path classes. -/
theorem uniquePathClass : IsEmpty Space ∨ SimplyConnectedSpace Space :=
  Or.inr (SimplyConnectedSpace.ofContractible Space)

/-- The uniform-height cone over `GenPsi` is well-based, being first countable. -/
theorem wellBased : RadialMore.WellBased Space :=
  RadialMore.first

end UniformConeLargePsi

/-! ### 6. Uniform cone with lexicographic height over Vaughan's space -/

namespace PathlessConeVaughan

/-- The uniform cone with lexicographic height over Vaughan's space. -/
abbrev Space : Type := PathlessCone VaughanSpace

private def coinitialSeq (n : ℕ) : LexicographicHilbertCube :=
  toLex fun k : ℕ ↦ if k = n then (1 : unitInterval) else 0

private theorem ofLex_bot_apply (k : ℕ) :
    (ofLex (⊥ : LexicographicHilbertCube)) k = 0 := rfl

private theorem bot_lt_coinitialSeq (n : ℕ) :
    (⊥ : LexicographicHilbertCube) < coinitialSeq n := by
  refine ⟨n, fun j hj ↦ ?_, ?_⟩
  · change (ofLex (⊥ : LexicographicHilbertCube)) j = (ofLex (coinitialSeq n)) j
    simp [ofLex_bot_apply, coinitialSeq, ne_of_lt hj]
  · change (ofLex (⊥ : LexicographicHilbertCube)) n < (ofLex (coinitialSeq n)) n
    simp only [ofLex_bot_apply, coinitialSeq, ofLex_toLex, ↓reduceIte]
    exact zero_lt_one

private theorem exists_coinitialSeq_lt {t : LexicographicHilbertCube} (ht : ⊥ < t) :
    ∃ n : ℕ, coinitialSeq n < t := by
  obtain ⟨k, hlt, hk⟩ := ht
  refine ⟨k + 1, k, fun j hj ↦ ?_, ?_⟩
  · change (ofLex (coinitialSeq (k + 1))) j = (ofLex t) j
    have h1 : (ofLex (⊥ : LexicographicHilbertCube)) j = (ofLex t) j := hlt j hj
    have h2 : j ≠ k + 1 := by omega
    simpa [coinitialSeq, ofLex_bot_apply, h2] using h1
  · change (ofLex (coinitialSeq (k + 1))) k < (ofLex t) k
    have hval : (ofLex (coinitialSeq (k + 1))) k = (ofLex (⊥ : LexicographicHilbertCube)) k := by
      simp [coinitialSeq, ofLex_bot_apply]
    rw [hval]
    exact hk

private def collapse {X : Type*} (p : X × LexicographicHilbertCube) : PathlessCone X :=
  PathlessCone.radial p.1 p.2

private theorem continuous_collapse {X : Type*} [TopologicalSpace X] :
    Continuous (collapse (X := X)) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x, t⟩
  by_cases ht : (⊥ : LexicographicHilbertCube) < t
  · rw [ContinuousAt, tendsto_nhds]
    intro U hU hmem
    have hrad : collapse (x, t) = PathlessCone.of (x, ⟨t, ht⟩) := by
      unfold collapse PathlessCone.radial
      exact dite_eq_left ht
    rw [hrad] at hmem
    have hopen : IsOpen ((PathlessCone.of : X × PathlessConeHeight → PathlessCone X) ⁻¹' U) :=
      ((PathlessCone.isOpen_iff U).mp hU).1
    obtain ⟨V, W, hVo, hWo, hxV, htW, hVW⟩ := isOpen_prod_iff.mp hopen x ⟨t, ht⟩ hmem
    have hW' : IsOpen ((Subtype.val : PathlessConeHeight → LexicographicHilbertCube) '' W) :=
      (isOpen_Ioi (a := (⊥ : LexicographicHilbertCube))).isOpenEmbedding_subtypeVal.isOpenMap W hWo
    have htW' : t ∈ (Subtype.val : PathlessConeHeight → LexicographicHilbertCube) '' W :=
      ⟨⟨t, ht⟩, htW, rfl⟩
    refine Filter.mem_of_superset ((hVo.prod hW').mem_nhds ⟨hxV, htW'⟩) ?_
    rintro ⟨y, s⟩ ⟨hyV, ⟨s', hs'W, rfl⟩⟩
    change collapse (y, s'.val) ∈ U
    have hs' : collapse (y, s'.val) = PathlessCone.of (y, s') := by
      unfold collapse PathlessCone.radial
      exact dite_eq_left s'.property
    rw [hs']
    exact hVW ⟨hyV, hs'W⟩
  · have ht0 : t = ⊥ := le_antisymm (not_lt.mp ht) bot_le
    subst ht0
    rw [continuousAt_def]
    intro U hU
    change U ∈ 𝓝 (PathlessCone.radial x ⊥) at hU
    rw [PathlessCone.radial_bot] at hU
    obtain ⟨ε, hε, hstrip⟩ := PathlessCone.exists_strip_subset hU
    have hnhds : (Set.univ : Set X) ×ˢ Iio ε ∈ 𝓝 (x, (⊥ : LexicographicHilbertCube)) :=
      (isOpen_univ.prod isOpen_Iio).mem_nhds ⟨trivial, hε⟩
    refine Filter.mem_of_superset hnhds ?_
    rintro ⟨y, s⟩ ⟨_, hs⟩
    change collapse (y, s) ∈ U
    apply hstrip
    change PathlessCone.height (PathlessCone.radial y s) < ε
    rw [PathlessCone.height_radial]
    exact hs

/-- The cone is not collectionwise normal because it is not even normal, containing a closed copy
of Vaughan's non-normal space. -/
theorem not_collectionwiseNormalSpace : ¬ CollectionwiseNormalSpace Space := by
  intro h
  have : NormalSpace Space := @CollectionwiseNormalSpace.normalSpace _ _ h
  exact VaughanSpace.not_normalSpace PathlessCone.isClosedEmbedding_base.normalSpace

/-- The cone over Vaughan's space is first countable, using a countable coinitial sequence above
`⊥` in the lexicographic Hilbert cube at the apex. -/
theorem firstCountableTopology : FirstCountableTopology Space := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | none =>
    change (𝓝 (PathlessCone.apex : Space)).IsCountablyGenerated
    have hbasis : (𝓝 (PathlessCone.apex : Space)).HasBasis (fun _ : ℕ ↦ True)
        (fun n : ℕ ↦ {w : Space | PathlessCone.height w < coinitialSeq n}) := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
      · obtain ⟨ε, hε, hstrip⟩ := PathlessCone.exists_strip_subset hU
        obtain ⟨n, hn⟩ := exists_coinitialSeq_lt hε
        exact ⟨n, trivial, fun w hw ↦ hstrip (lt_trans hw hn)⟩
      · exact Filter.mem_of_superset (PathlessCone.strip_mem_nhds (bot_lt_coinitialSeq n)) hn
    exact hbasis.isCountablyGenerated
  | some p =>
    change (𝓝 (PathlessCone.of p)).IsCountablyGenerated
    rw [← PathlessCone.isOpenEmbedding_of.map_nhds_eq p]
    infer_instance

/-- The cone over Vaughan's space is ω-bounded, as every countable subset is covered by the
continuous image of `closure A × LexicographicHilbertCube` for a countable subset `A` of
Vaughan's space. -/
theorem omegaBounded : ∀ s : Set Space, s.Countable → IsCompact (closure s) := by
  intro s hs
  obtain ⟨x₀⟩ := (inferInstance : Nonempty VaughanSpace)
  let projX : Space → VaughanSpace := fun z ↦
    match (z : Option (VaughanSpace × PathlessConeHeight)) with
    | none => x₀
    | some p => p.1
  let A : Set VaughanSpace := insert x₀ (projX '' s)
  have hAc : A.Countable := (hs.image projX).insert x₀
  have hKc : IsCompact (closure A) := VaughanSpace.isCompact_closure_of_countable hAc
  have hC : IsCompact (collapse ''
      (closure A ×ˢ (Set.univ : Set LexicographicHilbertCube))) :=
    (hKc.prod isCompact_univ).image continuous_collapse
  have hsC : s ⊆ collapse ''
      (closure A ×ˢ (Set.univ : Set LexicographicHilbertCube)) := by
    intro z hz
    cases z with
    | none =>
      refine ⟨(x₀, ⊥), ⟨subset_closure (mem_insert x₀ _), trivial⟩, ?_⟩
      exact PathlessCone.radial_bot x₀
    | some p =>
      refine ⟨(p.1, p.2.val),
        ⟨subset_closure (mem_insert_of_mem x₀ ⟨PathlessCone.of p, hz, rfl⟩), trivial⟩, ?_⟩
      unfold collapse PathlessCone.radial
      exact dite_eq_left p.2.property
  exact hC.of_isClosed_subset isClosed_closure (closure_minimal hsC hC.isClosed)

/-- The cone over Vaughan's space is Tychonoff. -/
theorem tychonoffSpace : CompletelyRegularSpace Space ∧ T2Space Space :=
  ⟨inferInstance, inferInstance⟩

end PathlessConeVaughan

/-! ### 7. Σ-product of the lexicographically ordered Hilbert cube over `ℝ` -/

namespace SigmaLexHilbertCube

/-- The Σ-product of `LexicographicHilbertCube` indexed by `ℝ` with basepoint `⊥`. -/
abbrev Space : Type :=
  {f : ℝ → LexicographicHilbertCube // {r : ℝ | f r ≠ (⊥ : LexicographicHilbertCube)}.Countable}

private abbrev basePt : LexicographicHilbertCube := ⊥

private def constBase : Space :=
  ⟨fun _ ↦ basePt, countable_empty.mono fun _ h ↦ (h rfl).elim⟩

/-- The Σ-product of the lexicographic Hilbert cube is nonempty. -/
instance instNonemptySpace : Nonempty Space := ⟨constBase⟩

/-- The Σ-product of the lexicographic Hilbert cube is nontrivial. -/
instance instNontrivialSpace : Nontrivial Space := by
  classical
  obtain ⟨q, hq⟩ := exists_ne basePt
  let f : Space := ⟨fun r ↦ if r = 0 then q else basePt,
    (countable_singleton (0 : ℝ)).mono fun r hr ↦ by
      by_contra hne
      exact hr (ite_eq_right hne)⟩
  exact ⟨⟨constBase, f, fun h ↦ by
    have h0 : basePt = if (0 : ℝ) = 0 then q else basePt :=
      congrArg (fun x : Space ↦ x.val 0) h
    rw [ite_eq_left rfl] at h0
    exact hq h0.symm⟩⟩

open Classical in
private def pad (S : Set ℝ) (hS : S.Countable) (g : S → LexicographicHilbertCube) : Space :=
  ⟨fun r ↦ if h : r ∈ S then g ⟨r, h⟩ else basePt,
    hS.mono fun _r hr ↦ Classical.byContradiction fun hnr ↦ hr (dite_eq_right hnr)⟩

private theorem pad_val_of_mem {S : Set ℝ} (hS : S.Countable)
    (g : S → LexicographicHilbertCube) {r : ℝ} (hr : r ∈ S) :
    (pad S hS g).val r = g ⟨r, hr⟩ :=
  dite_eq_left hr

private theorem pad_val_of_notMem {S : Set ℝ} (hS : S.Countable)
    (g : S → LexicographicHilbertCube) {r : ℝ} (hr : r ∉ S) :
    (pad S hS g).val r = basePt :=
  dite_eq_right hr

private theorem continuous_pad (S : Set ℝ) (hS : S.Countable) :
    Continuous (pad S hS) := by
  refine continuous_induced_rng.2 (continuous_pi fun r ↦ ?_)
  by_cases h : r ∈ S
  · exact (continuous_apply (⟨r, h⟩ : S)).congr fun g ↦ (pad_val_of_mem hS g h).symm
  · exact (continuous_const : Continuous fun _ : S → LexicographicHilbertCube ↦ basePt).congr
      fun g ↦ (pad_val_of_notMem hS g h).symm

private def restrict (S : Set ℝ) (x : Space) : S → LexicographicHilbertCube :=
  fun s ↦ x.val s.val

private theorem continuous_restrict (S : Set ℝ) : Continuous (restrict S) :=
  continuous_pi fun s ↦ (continuous_apply s.val).comp continuous_subtypeVal

private theorem pad_restrict (S : Set ℝ) (hS : S.Countable) (x : Space)
    (hx : {r : ℝ | x.val r ≠ basePt} ⊆ S) :
    pad S hS (restrict S x) = x := by
  apply Subtype.ext
  funext r
  by_cases h : r ∈ S
  · exact pad_val_of_mem hS (restrict S x) h
  · rw [pad_val_of_notMem hS (restrict S x) h]
    by_contra hne
    exact h (hx (Ne.symm hne))

/-- The Σ-product of the lexicographic Hilbert cube is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := by
  have hS_pre : IsPreconnected (⋃ F : Finset ℝ, range (pad (F : Set ℝ) F.countable_toSet)) := by
    refine isPreconnected_iUnion ⟨constBase, mem_iInter.2 fun F ↦ ?_⟩ fun F ↦ ?_
    · refine ⟨fun _ ↦ basePt, Subtype.ext (funext fun r ↦ ?_)⟩
      by_cases h : r ∈ (F : Set ℝ)
      · exact pad_val_of_mem F.countable_toSet _ h
      · exact pad_val_of_notMem F.countable_toSet _ h
    · exact isPreconnected_range (continuous_pad (F : Set ℝ) F.countable_toSet)
  have hS_dense : Dense (⋃ F : Finset ℝ, range (pad (F : Set ℝ) F.countable_toSet)) := by
    rw [dense_iff_inter_open]
    intro U hU ⟨x, hxU⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hW x.val hxU
    refine ⟨pad (F : Set ℝ) F.countable_toSet (restrict (F : Set ℝ) x), ?_,
      mem_iUnion.2 ⟨F, mem_range_self _⟩⟩
    refine hsub fun r hr ↦ ?_
    have hrF : r ∈ F := Finset.mem_coe.1 hr
    rw [pad_val_of_mem F.countable_toSet (restrict (F : Set ℝ) x) hr]
    exact (hu r hrF).2
  constructor
  rw [← hS_dense.closure_eq]
  exact hS_pre.closure

/-- The Σ-product does not have countable π-character, as any countable family of basic open sets
constrains only countably many coordinates. -/
theorem not_countablePiCharacter : ¬ CountablePiCharacter Space := by
  classical
  rintro ⟨h⟩
  obtain ⟨B, ⟨hB_open_ne, hB_ref⟩, hB_cnt⟩ := h constBase
  have hwitness : ∀ V : B, ∃ p : Space × Finset ℝ,
      ∀ z : Space, (∀ r ∈ p.2, z.val r = p.1.val r) → z ∈ V.val := by
    intro V
    obtain ⟨hVo, ⟨y, hyV⟩⟩ := hB_open_ne V.val V.property
    obtain ⟨W, hW, hVW⟩ := isOpen_induced_iff.1 hVo
    have hyW : y.val ∈ W := by
      rw [← hVW] at hyV
      exact hyV
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hW y.val hyW
    refine ⟨(y, F), fun z hz ↦ ?_⟩
    rw [← hVW]
    refine hsub fun r hr ↦ ?_
    have hrF : r ∈ F := Finset.mem_coe.1 hr
    rw [hz r hrF]
    exact (hu r hrF).2
  choose w hw using hwitness
  have : Countable B := hB_cnt.to_subtype
  have hS_cnt : (⋃ V : B, ((w V).2 : Set ℝ)).Countable :=
    countable_iUnion fun V ↦ (w V).2.countable_toSet
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, r₀ ∉ ⋃ V : B, ((w V).2 : Set ℝ) := by
    by_contra hne
    exact Set.not_countable_univ (α := ℝ) (hS_cnt.mono fun r _ ↦
      Classical.byContradiction fun hr ↦ hne ⟨r, hr⟩)
  obtain ⟨q, hq⟩ := exists_ne basePt
  let U : Set Space := {f : Space | f.val r₀ ≠ q}
  have hU_open : IsOpen U :=
    isOpen_compl_singleton.preimage ((continuous_apply r₀).comp continuous_subtypeVal)
  have hconst_U : constBase ∈ U := hq.symm
  obtain ⟨V, hVB, hVU⟩ := hB_ref U hU_open hconst_U
  let V' : B := ⟨V, hVB⟩
  let z : Space := ⟨fun r ↦ if r = r₀ then q else (w V').1.val r, by
    refine ((countable_singleton r₀).union (w V').1.property).mono fun r hr ↦ ?_
    by_cases hrr : r = r₀
    · exact Or.inl hrr
    · exact Or.inr fun heq ↦ hr ((ite_eq_right hrr).trans heq)⟩
  have hzV : z ∈ V := by
    refine hw V' z fun r hr ↦ ?_
    have hne : r ≠ r₀ := by
      rintro rfl
      exact hr₀ (mem_iUnion.2 ⟨V', Finset.mem_coe.2 hr⟩)
    exact ite_eq_right hne
  have hzU : z ∈ U := hVU hzV
  exact hzU (ite_eq_left rfl)

/-- Every sequence is supported on countably many coordinates, yielding sequential compactness. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  constructor
  intro x _
  let S : Set ℝ := ⋃ n : ℕ, {r : ℝ | (x n).val r ≠ basePt}
  have hSc : S.Countable := countable_iUnion fun n ↦ (x n).property
  have : Countable S := hSc.to_subtype
  have hseq : IsSeqCompact (univ : Set (S → LexicographicHilbertCube)) :=
    SeqCompactSpace.isSeqCompact_univ
  obtain ⟨a, -, φ, hφ_mono, hφ_lim⟩ :=
    hseq (x := fun n ↦ restrict S (x n)) (fun _ ↦ mem_univ _)
  refine ⟨pad S hSc a, mem_univ _, φ, hφ_mono, ?_⟩
  have hlim := ((continuous_pad S hSc).tendsto a).comp hφ_lim
  refine hlim.congr fun n ↦ ?_
  exact pad_restrict S hSc (x (φ n)) fun r hr ↦ mem_iUnion.2 ⟨φ n, hr⟩

/-- The Σ-product is pseudocompact, being sequentially compact. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  have : SeqCompactSpace Space := seqCompactSpace
  exact inferInstance

private theorem exists_seq_restrict {A : Set Space} {x : Space} (hx : x ∈ closure A)
    (S : Set ℝ) (hS : S.Countable) :
    ∃ b : ℕ → Space, (∀ k, b k ∈ A) ∧
      Tendsto (fun k ↦ restrict S (b k)) atTop (𝓝 (restrict S x)) := by
  have : Countable S := hS.to_subtype
  have h1 : restrict S x ∈ closure (restrict S '' A) :=
    image_closure_subset_closure_image (continuous_restrict S) (mem_image_of_mem _ hx)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 h1
  choose b hb hbu using hu
  exact ⟨b, hb, hlim.congr fun k ↦ (hbu k).symm⟩

private def nextSeq {A : Set Space} {x : Space} (hx : x ∈ closure A)
    (P : {S : Set ℝ // S.Countable}) : ℕ → Space :=
  (exists_seq_restrict hx P.val P.property).choose

private theorem nextSeq_mem {A : Set Space} {x : Space} (hx : x ∈ closure A)
    (P : {S : Set ℝ // S.Countable}) (k : ℕ) :
    nextSeq hx P k ∈ A :=
  (exists_seq_restrict hx P.val P.property).choose_spec.1 k

private theorem nextSeq_tendsto {A : Set Space} {x : Space} (hx : x ∈ closure A)
    (P : {S : Set ℝ // S.Countable}) :
    Tendsto (fun k ↦ restrict P.val (nextSeq hx P k)) atTop (𝓝 (restrict P.val x)) :=
  (exists_seq_restrict hx P.val P.property).choose_spec.2

private def stage {A : Set Space} {x : Space} (hx : x ∈ closure A) :
    ℕ → {S : Set ℝ // S.Countable}
  | 0 => ⟨{r : ℝ | x.val r ≠ basePt}, x.property⟩
  | n + 1 =>
    let prev := stage hx n
    ⟨prev.val ∪ ⋃ k : ℕ, {r : ℝ | (nextSeq hx prev k).val r ≠ basePt},
      prev.property.union (countable_iUnion fun k ↦ (nextSeq hx prev k).property)⟩

private theorem stage_subset_of_le {A : Set Space} {x : Space} (hx : x ∈ closure A)
    {m n : ℕ} (hmn : m ≤ n) : (stage hx m).val ⊆ (stage hx n).val := by
  induction hmn with
  | refl => exact Subset.rfl
  | step _ ih => exact ih.trans subset_union_left

/-- The Σ-product of the first-countable lexicographic Hilbert cube is Fréchet–Urysohn via a
countable closure-of-supports argument. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace Space := by
  refine ⟨fun A x hx ↦ ?_⟩
  let S : Set ℝ := ⋃ n : ℕ, (stage hx n).val
  have hSc : S.Countable := countable_iUnion fun n ↦ (stage hx n).property
  let B : Set Space := {y : Space | ∃ n k : ℕ, y = nextSeq hx (stage hx n) k}
  have hBA : B ⊆ A := by
    rintro y ⟨n, k, rfl⟩
    exact nextSeq_mem hx (stage hx n) k
  have hB_supp : ∀ y ∈ B, {r : ℝ | y.val r ≠ basePt} ⊆ S := by
    rintro y ⟨n, k, rfl⟩ r hr
    exact mem_iUnion.2 ⟨n + 1, Or.inr (mem_iUnion.2 ⟨k, hr⟩)⟩
  have hx_supp : {r : ℝ | x.val r ≠ basePt} ⊆ S :=
    fun r hr ↦ mem_iUnion.2 ⟨0, hr⟩
  have hcl : restrict S x ∈ closure (restrict S '' B) := by
    rw [mem_closure_iff]
    intro U hU hxU
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hU (restrict S x) hxU
    have hmem : ∀ s : S, ∃ n : ℕ, s.val ∈ (stage hx n).val := fun s ↦ mem_iUnion.1 s.property
    choose idx hidx using hmem
    let N : ℕ := F.sup idx
    have hFN : ∀ s ∈ F, s.val ∈ (stage hx N).val := fun s hs ↦
      stage_subset_of_le hx (Finset.le_sup (f := idx) hs) (hidx s)
    let W : Set ((stage hx N).val → LexicographicHilbertCube) :=
      ⋂ s : F,
        (fun h : (stage hx N).val → LexicographicHilbertCube ↦
          h ⟨s.val.val, hFN s.val s.property⟩) ⁻¹' u s.val
    have hW_open : IsOpen W :=
      isOpen_iInter_of_finite fun s ↦
        (hu s.val s.property).1.preimage
          (continuous_apply (⟨s.val.val, hFN s.val s.property⟩ : (stage hx N).val))
    have hW_mem : restrict (stage hx N).val x ∈ W :=
      mem_iInter.2 fun s ↦ (hu s.val s.property).2
    have hev : ∀ᶠ k in atTop, restrict (stage hx N).val (nextSeq hx (stage hx N) k) ∈ W :=
      (nextSeq_tendsto hx (stage hx N)).eventually (hW_open.mem_nhds hW_mem)
    obtain ⟨k, hk⟩ := hev.exists
    refine ⟨restrict S (nextSeq hx (stage hx N) k), hsub fun s hs ↦ ?_,
      mem_image_of_mem _ ⟨N, k, rfl⟩⟩
    have hsF : s ∈ F := Finset.mem_coe.1 hs
    exact mem_iInter.1 hk ⟨s, hsF⟩
  have : Countable S := hSc.to_subtype
  obtain ⟨v, hv, hlim⟩ := mem_closure_iff_seq_limit.1 hcl
  choose a haB hav using hv
  refine ⟨a, fun m ↦ hBA (haB m), ?_⟩
  have hlim' := ((continuous_pad S hSc).tendsto (restrict S x)).comp hlim
  rw [pad_restrict S hSc x hx_supp] at hlim'
  refine hlim'.congr fun m ↦ ?_
  change pad S hSc (v m) = a m
  rw [← hav m]
  exact pad_restrict S hSc (a m) (hB_supp (a m) (haB m))

/-- The Σ-product is sequential, being Fréchet–Urysohn. -/
theorem sequentialSpace : SequentialSpace Space := by
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  exact inferInstance

/-- Every path in the Σ-product is constant, since every coordinate projection lands in the
totally path-disconnected lexicographic Hilbert cube. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  constructor
  intro x y h
  apply Subtype.ext
  funext r
  exact TotallyPathDisconnectedSpace.eq_of_joined (x.val r) (y.val r)
    (h.map ((continuous_apply r).comp continuous_subtypeVal))

/-- The Σ-product is Tychonoff, as a subspace of the compact Hausdorff product
`ℝ → LexicographicHilbertCube`. -/
theorem tychonoffSpace : CompletelyRegularSpace Space ∧ T2Space Space := by
  have : CompactSpace (ℝ → LexicographicHilbertCube) := inferInstance
  have : T2Space (ℝ → LexicographicHilbertCube) := inferInstance
  exact ⟨inferInstance, inferInstance⟩

end SigmaLexHilbertCube

/-! ### 8. MAD Ψ-space times the rationals -/

namespace MADPsiProdRat

/-- The product of the MAD Ψ-space with the rational numbers. -/
abbrev Space : Type := MADPsiSpace × ℚ

private theorem rat_not_isOpen_singleton (q : ℚ) : ¬ IsOpen ({q} : Set ℚ) := by
  intro h
  obtain ⟨a, b, ⟨haq, hqb⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (h.mem_nhds rfl)
  obtain ⟨r, har, hrq⟩ := exists_between haq
  exact hrq.ne (hsub ⟨har, hrq.trans hqb⟩)

private theorem madPsi_locallyCountable : LocallyCountableSpace MADPsiSpace := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n =>
    exact ⟨{PsiSpace.nat n}, (PsiSpace.isOpen_singleton_nat n).mem_nhds rfl, countable_singleton _⟩
  | point A =>
    refine ⟨PsiSpace.basic A ∅, (PsiSpace.isOpen_basic A ∅).mem_nhds (PsiSpace.mem_basic A ∅), ?_⟩
    unfold PsiSpace.basic
    exact (countable_singleton _).union ((Set.to_countable _).image _)

private theorem madPsi_regular : RegularSpace MADPsiSpace := by
  refine RegularSpace.of_hasBasis (fun x ↦
    zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x) ?_
  intro _ _ hs
  exact hs.1.isClosed

private theorem exists_swapClopen {Y : Type*} [TopologicalSpace Y]
    {C₁ C₂ : Set Y} (hC₁ : IsClopen C₁) (hC₂ : IsClopen C₂) (hd : Disjoint C₁ C₂)
    (g : C₁ ≃ₜ C₂) (y₁ : Y) (hy₁ : y₁ ∈ C₁) :
    ∃ h : Y ≃ₜ Y, h y₁ = (g ⟨y₁, hy₁⟩).val := by
  classical
  let f : Y → Y := fun y ↦
    if h1 : y ∈ C₁ then (g ⟨y, h1⟩).val
    else if h2 : y ∈ C₂ then (g.symm ⟨y, h2⟩).val
    else y
  have hf_invol : Function.Involutive f := fun y ↦ by
    by_cases h1 : y ∈ C₁
    · have hfy : f y = (g ⟨y, h1⟩).val := dite_eq_left h1
      have hmem2 : (g ⟨y, h1⟩).val ∈ C₂ := (g ⟨y, h1⟩).property
      have hnot1 : (g ⟨y, h1⟩).val ∉ C₁ := Set.disjoint_right.mp hd hmem2
      rw [hfy]
      simp [f, hnot1, hmem2]
    · by_cases h2 : y ∈ C₂
      · have hfy : f y = (g.symm ⟨y, h2⟩).val := by simp [f, h1, h2]
        have hmem1 : (g.symm ⟨y, h2⟩).val ∈ C₁ := (g.symm ⟨y, h2⟩).property
        rw [hfy]
        simp [f, hmem1]
      · have hfy : f y = y := by simp [f, h1, h2]
        rw [hfy, hfy]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro y
    by_cases h1 : y ∈ C₁
    · have hcon : ContinuousOn f C₁ := by
        rw [continuousOn_iff_continuous_domRestrict]
        have heq : C₁.domRestrict f = Subtype.val ∘ g := by
          funext ⟨z, hz⟩
          exact dite_eq_left hz
        rw [heq]
        exact continuous_subtypeVal.comp g.continuous
      exact hcon.continuousAt (hC₁.isOpen.mem_nhds h1)
    · by_cases h2 : y ∈ C₂
      · have hcon : ContinuousOn f C₂ := by
          rw [continuousOn_iff_continuous_domRestrict]
          have heq : C₂.domRestrict f = Subtype.val ∘ g.symm := by
            funext ⟨z, hz⟩
            have hz1 : z ∉ C₁ := Set.disjoint_right.mp hd hz
            simp [f, hz1, hz]
          rw [heq]
          exact continuous_subtypeVal.comp g.symm.continuous
        exact hcon.continuousAt (hC₂.isOpen.mem_nhds h2)
      · have hcon : ContinuousOn f (C₁ ∪ C₂)ᶜ := by
          refine continuousOn_id.congr fun z hz ↦ ?_
          have hz1 : z ∉ C₁ := fun h ↦ hz (Or.inl h)
          have hz2 : z ∉ C₂ := fun h ↦ hz (Or.inr h)
          simp [f, hz1, hz2]
        have hopen : IsOpen (C₁ ∪ C₂)ᶜ := (hC₁.isClosed.union hC₂.isClosed).isOpen_compl
        have hmem : y ∈ (C₁ ∪ C₂)ᶜ := fun h ↦ h.elim h1 h2
        exact hcon.continuousAt (hopen.mem_nhds hmem)
  refine ⟨{
    toFun := f
    invFun := f
    left_inv := hf_invol
    right_inv := hf_invol
    continuous_toFun := hf_cont
    continuous_invFun := hf_cont }, ?_⟩
  exact dite_eq_left hy₁

/-- `MADPsiSpace × ℚ` has countable π-weight, as both factors have countable π-weight. -/
theorem countablePiWeight : CountablePiWeight Space :=
  CountablePiWeight.prod CountablePiWeight.of_scattered CountablePiWeight.of_second

/-- `MADPsiSpace × ℚ` is homogeneous: distinct points have disjoint countable clopen
neighbourhoods of the form `U × ℚ`, each homeomorphic to `ℚ` by Sierpiński's theorem. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  have : RegularSpace MADPsiSpace := madPsi_regular
  have : T3Space MADPsiSpace := inferInstance
  have : T3Space Space := inferInstance
  have : FirstCountableTopology Space := inferInstance
  have : LocallyCountableSpace MADPsiSpace := madPsi_locallyCountable
  refine ⟨fun ⟨x₁, r₁⟩ ⟨x₂, r₂⟩ ↦ ?_⟩
  by_cases hx : x₁ = x₂
  · subst hx
    refine ⟨Homeomorph.prodCongr (Homeomorph.refl _) (Homeomorph.addRight (r₂ - r₁)), ?_⟩
    simp
  · obtain ⟨V₁, V₂, hV₁, hV₂, hx₁V, hx₂V, hVdisj⟩ := t2_separation hx
    obtain ⟨N₁, hN₁, hN₁c⟩ := LocallyCountableSpace.out x₁
    obtain ⟨N₂, hN₂, hN₂c⟩ := LocallyCountableSpace.out x₂
    obtain ⟨U₁, ⟨hU₁cl, hx₁U⟩, hU₁sub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x₁).mem_iff.mp
        (inter_mem (hV₁.mem_nhds hx₁V) hN₁)
    obtain ⟨U₂, ⟨hU₂cl, hx₂U⟩, hU₂sub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x₂).mem_iff.mp
        (inter_mem (hV₂.mem_nhds hx₂V) hN₂)
    have hUdisj : Disjoint U₁ U₂ :=
      hVdisj.mono (hU₁sub.trans inter_subset_left) (hU₂sub.trans inter_subset_left)
    have hU₁c : U₁.Countable := hN₁c.mono (hU₁sub.trans inter_subset_right)
    have hU₂c : U₂.Countable := hN₂c.mono (hU₂sub.trans inter_subset_right)
    let C₁ : Set Space := U₁ ×ˢ univ
    let C₂ : Set Space := U₂ ×ˢ univ
    have hC₁cl : IsClopen C₁ := hU₁cl.prod isClopen_univ
    have hC₂cl : IsClopen C₂ := hU₂cl.prod isClopen_univ
    have hCdisj : Disjoint C₁ C₂ := by
      rw [Set.disjoint_left]
      rintro ⟨u, _⟩ ⟨hu₁, _⟩ ⟨hu₂, _⟩
      exact Set.disjoint_left.mp hUdisj hu₁ hu₂
    have mkRatHomeo : ∀ (U : Set MADPsiSpace),
        U.Countable → U.Nonempty → Nonempty ((U ×ˢ (univ : Set ℚ)) ≃ₜ ℚ) := by
      intro U hUc ⟨u₀, hu₀⟩
      let C : Set Space := U ×ˢ univ
      change Nonempty (C ≃ₜ ℚ)
      have : Countable C := (hUc.prod countable_univ).to_subtype
      have : Nonempty C := ⟨⟨(u₀, 0), hu₀, mem_univ _⟩⟩
      have : FirstCountableTopology C := inferInstance
      have : SecondCountableTopology C := inferInstance
      have : T3Space C := inferInstance
      have : MetrizableSpace C := TopologicalSpace.metrizableSpace_of_t3_secondCountable C
      refine SierpinskiRationals.nonempty_homeomorph_rat fun z hz ↦ ?_
      let ι : ℚ → C := fun r ↦ ⟨(z.val.1, r), z.property.1, mem_univ r⟩
      have hι_cont : Continuous ι := (continuous_const.prodMk continuous_id).subtype_mk _
      have hpre : ι ⁻¹' ({z} : Set C) = {z.val.2} := by
        ext r
        simp [ι, Subtype.ext_iff, Prod.ext_iff]
      exact rat_not_isOpen_singleton z.val.2 (hpre ▸ hz.preimage hι_cont)
    obtain ⟨e₁⟩ := mkRatHomeo U₁ hU₁c ⟨x₁, hx₁U⟩
    obtain ⟨e₂⟩ := mkRatHomeo U₂ hU₂c ⟨x₂, hx₂U⟩
    let p₁ : C₁ := ⟨(x₁, r₁), hx₁U, mem_univ _⟩
    let p₂ : C₂ := ⟨(x₂, r₂), hx₂U, mem_univ _⟩
    let g : C₁ ≃ₜ C₂ :=
      (e₁.trans (Homeomorph.addRight (e₂ p₂ - e₁ p₁))).trans e₂.symm
    obtain ⟨h, hh⟩ := exists_swapClopen hC₁cl hC₂cl hCdisj g (x₁, r₁) ⟨hx₁U, mem_univ _⟩
    refine ⟨h, ?_⟩
    rw [hh]
    have hgp : g p₁ = p₂ := by
      dsimp only [g]
      simp only [Homeomorph.trans_apply, Homeomorph.coe_addRight, add_sub_cancel,
        Homeomorph.symm_apply_apply]
    exact congrArg Subtype.val hgp

/-- `MADPsiSpace × ℚ` is locally countable, as both factors are locally countable. -/
theorem locallyCountableSpace : LocallyCountableSpace Space := by
  have : LocallyCountableSpace MADPsiSpace := madPsi_locallyCountable
  have : LocallyCountableSpace ℚ := LocallyCountableSpace.of_countable
  exact LocallyCountableSpace.prod

/-- `MADPsiSpace × ℚ` is not perfectly normal, since `MADPsiSpace` is not normal. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace Space := by
  intro hpn
  have : NormalSpace Space := hpn.toNormalSpace
  exact MADPsiSpace.not_normalSpace (normalSpace_of_normalSpace_prod_left (Y := ℚ))

/-- `MADPsiSpace × ℚ` is Tychonoff, as both factors are Tychonoff. -/
theorem tychonoffSpace : CompletelyRegularSpace Space ∧ T2Space Space := by
  have : RegularSpace MADPsiSpace := madPsi_regular
  have : CompletelyRegularSpace MADPsiSpace :=
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  exact ⟨inferInstance, inferInstance⟩

end MADPsiProdRat

end TopologyByExample
