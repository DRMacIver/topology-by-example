/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Spaces.General.Bundle23`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.NaturalsSupercontinuumPower
section _Consolidated_001

/-!
# The power of the discrete naturals indexed by the power set of the interval

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Cardinal Topology TopologicalSpace
namespace TopologyByExample

/-- The product of two-to-continuum discrete copies of the naturals. -/
abbrev NaturalsSupercontinuumPower := Set unitInterval → ℕ

namespace NaturalsSupercontinuumPower

/-- The singleton map includes the continuum index set in the larger index set. -/
def singletonEmbedding : unitInterval ↪ Set unitInterval :=
  ⟨fun a ↦ {a}, fun _ _ h ↦ Set.singleton_injective h⟩

/-- The smaller natural-number power is a closed subspace. -/
theorem exists_isClosedEmbedding :
    ∃ s : NaturalsContinuumPower → NaturalsSupercontinuumPower, IsClosedEmbedding s :=
  DiscreteNaturalsPower.exists_isClosedEmbedding singletonEmbedding

/-- The larger power is not normal. -/
theorem not_normalSpace : ¬NormalSpace NaturalsSupercontinuumPower := by
  intro h
  obtain ⟨s, hs⟩ := exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_normalSpace hs.normalSpace

/-- The larger power is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology NaturalsSupercontinuumPower := by
  intro h
  obtain ⟨s, hs⟩ := exists_isClosedEmbedding
  exact NaturalsContinuumPower.not_firstCountableTopology hs.isEmbedding.firstCountableTopology

/-- Its cardinality is two to the power two to continuum. -/
theorem cardinality : #NaturalsSupercontinuumPower = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
  change #(Set unitInterval → ℕ) = _
  simp only [mk_arrow, lift_uzero, mk_nat, mk_set, mk_unitInterval]
  apply le_antisymm
  · calc
      ℵ₀ ^ ((2 : Cardinal) ^ 𝔠) ≤ 𝔠 ^ ((2 : Cardinal) ^ 𝔠) :=
        power_le_power_right aleph0_le_continuum
      _ = ((2 : Cardinal) ^ ℵ₀) ^ ((2 : Cardinal) ^ 𝔠) := by rw [two_power_aleph0]
      _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
        rw [← power_mul, mul_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le)
          (aleph0_le_continuum.trans (cantor 𝔠).le) aleph0_ne_zero]
  · exact power_le_power_right (natCast_le_aleph0 (n := 2))

/-- The power exceeds the upper chart cardinal bound. -/
theorem not_cardinalityAtMostTwoToContinuum :
    ¬CardinalityAtMostTwoToContinuum NaturalsSupercontinuumPower := by
  change ¬#NaturalsSupercontinuumPower ≤ (2 : Cardinal) ^ 𝔠
  rw [cardinality]
  exact (cantor ((2 : Cardinal) ^ 𝔠)).not_ge

/-- The index set contains omega one, so countable metacompactness fails. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace NaturalsSupercontinuumPower := by
  have hΩ : #OmegaOne = aleph 1 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
    rw [mk_toType, Ordinal.card_omega]
  have hle : #OmegaOne ≤ #(Set unitInterval) := by
    rw [hΩ, mk_set, mk_unitInterval]
    exact aleph_one_le_continuum.trans (cantor 𝔠).le
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  exact NaturalsPowerMetacompact.not_countablyMetacompactSpace_of_embedding e

/-- The product is Hausdorff. -/
theorem t2Space : T2Space NaturalsSupercontinuumPower := inferInstance

/-- Finite-coordinate cylinders form a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace NaturalsSupercontinuumPower := inferInstance

/-- The product is a Baire space. -/
theorem baireSpace : BaireSpace NaturalsSupercontinuumPower := DiscreteNaturalsPower.baireSpace

/-- The product satisfies the countable chain condition. -/
theorem countableChainCondition : ∀ S : Set (Set NaturalsSupercontinuumPower),
    (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  DiscreteNaturalsPower.countableChainCondition

private theorem index_infinite : Infinite (Set unitInterval) :=
  Cardinal.aleph0_le_mk_iff.mp (by
    rw [mk_set, mk_unitInterval]
    exact aleph0_le_continuum.trans (cantor 𝔠).le)

/-- No point of the product is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint NaturalsSupercontinuumPower := by
  let := index_infinite
  intro h
  exact DiscreteNaturalsPower.no_isolated_point h.exists_isOpen_singleton

/-- The product contains a convergent sequence that is not eventually constant. -/
theorem not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace NaturalsSupercontinuumPower := by
  let := index_infinite
  exact DiscreteNaturalsPower.not_sequentiallyDiscreteSpace

/-- No compact set contains a neighbourhood. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace NaturalsSupercontinuumPower := by
  let := index_infinite
  exact DiscreteNaturalsPower.not_weaklyLocallyCompactSpace

/-- A coordinate projection is an unbounded continuous real-valued function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace NaturalsSupercontinuumPower :=
  DiscreteNaturalsPower.not_pseudocompactSpace

end NaturalsSupercontinuumPower
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.TychonoffCorkscrew
section _Consolidated_002

/-!
# The Tychonoff corkscrew

The double Jones construction glues deleted Tychonoff planks along alternating
top and right edges, and adds two ideal ends.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace OnePoint Cardinal
namespace TopologyByExample.TychonoffCorkscrew
open DoubleJones DeletedTychonoffPlank

/-- The top and right edges of a deleted plank are closed and disjoint. -/
def gluing : DoubleJones.Data DeletedTychonoffPlank where
  H := {y | y.val.2 = ∞}
  K := {y | y.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun y hH hK ↦ y.property (Prod.ext hK hH)

/-- The double-ended Tychonoff corkscrew. -/
abbrev Space := DoubleJones.Space gluing

instance : Nontrivial Space := ⟨⟨.neg, .pos, by intro h; cases h⟩⟩

/-- Each quadrant of one revolution is a closed deleted plank. -/
theorem closedEmbedding_chart (n : ℤ) : IsClosedEmbedding (gluing.chart n) :=
  gluing.closedEmbedding_chart n

/-- The right edge of one quadrant is a closed copy of the discrete naturals. -/
theorem closedEmbedding_rightEdge : IsClosedEmbedding (fun k : ℕ ↦ gluing.chart 0 (mkNat ∞ k)) := by
  let v (k : ℕ) := mkNat ∞ k
  have hv : IsEmbedding v := IsEmbedding.of_comp (continuous_of_discreteTopology (f := v))
    (continuous_snd.comp continuous_subtypeVal) (isOpenEmbedding_coe (X := ℕ)).isEmbedding
  have hr : range v = gluing.K := by
    ext p
    change (∃ k : ℕ, mkNat ∞ k = p) ↔ p.val.1 = ∞
    constructor
    · rintro ⟨k, rfl⟩
      rfl
    · rintro h
      obtain ⟨⟨x, y⟩, hp⟩ := p
      change x = ∞ at h
      subst x
      cases y using OnePoint.rec with
      | infty => exact (hp rfl).elim
      | coe k => exact ⟨k, rfl⟩
  have he : IsClosedEmbedding v := ⟨hv, hr ▸ gluing.closedK⟩
  exact (closedEmbedding_chart 0).comp he

private theorem eq_top (n : ℤ) (hn : n % 2 = 0) (a : OmegaOne) :
    gluing.chart n (mkCoe a ∞) = gluing.chart (n+1) (mkCoe a ∞) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, mkCoe,
    ↓reduceIte,
    DoubleJones.Space.point.injEq, and_true]
  omega

private theorem eq_side (n : ℤ) (hn : n % 2 ≠ 0) (k : ℕ) :
    gluing.chart n (mkNat ∞ k) = gluing.chart (n+1) (mkNat ∞ k) := by
  simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, gluing, mem_ofPred_eq, mkNat,
    coe_ne_infty, ↓reduceIte, DoubleJones.Space.point.injEq, and_true]
  omega

/-- Every continuous map from the corkscrew to a metric space takes the same value at both ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Space → M} (hf : Continuous f) :
    f .neg = f .pos := by
  let F (n : ℤ) := f ∘ gluing.chart n
  have hF n : Continuous (F n) := hf.comp (gluing.continuous_chart n)
  choose a ha using fun n ↦ exists_forall_apply_eq (hF n)
  let c (n : ℤ) := F n (mkCoe (a n) ∞)
  have htop (n : ℤ) {b : OmegaOne} (hb : a n ≤ b) : F n (mkCoe b ∞) = c n := by
    apply ha
    rintro ⟨v, hv, hvb⟩
    exact (hb.trans_lt' hv).ne (coe_injective hvb)
  have hside (n : ℤ) : Tendsto (fun k : ℕ ↦ F n (mkNat ∞ k)) atTop (𝓝 (c n)) := by
    have he (k : ℕ) : F n (mkNat ∞ k) = F n (mkCoe (a n) (k : OnePoint ℕ)) :=
      ha n _ (fun ⟨v, _, hv⟩ ↦ coe_ne_infty v hv)
    simp_rw [he]
    exact (((hF n).comp (continuous_mkCoe_right (a n))).tendsto ∞).comp
        TychonoffPlank.tendsto_coe_nat_infty
  have hstep (n : ℤ) : c n = c (n+1) := by
    by_cases hn : n % 2 = 0
    · let b := max (a n) (a (n+1))
      rw [← htop n (b := b) (le_max_left ..), ← htop (n+1) (b := b) (le_max_right ..)]
      exact congrArg f (eq_top n hn b)
    · have he (k : ℕ) : F n (mkNat ∞ k) = F (n+1) (mkNat ∞ k) :=
        congrArg f (eq_side n hn k)
      exact tendsto_nhds_unique (hside n) (by simpa only [he] using hside (n+1))
  have hconst (n : ℤ) : c n = c 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (hstep _).symm.trans ih
    | pred n ih => exact (hstep _).trans (by simpa using ih)
  have he (n : ℤ) : f (gluing.chart n (mkCoe (a n) ∞)) = c 0 := hconst n
  have hneg := (hf.tendsto _).comp (gluing.tendsto_neg (fun n ↦ mkCoe (a n) ∞))
  have hpos := (hf.tendsto _).comp (gluing.tendsto_pos (fun n ↦ mkCoe (a n) ∞))
  simp only [Function.comp_def, he] at hneg hpos
  exact (tendsto_nhds_unique hneg tendsto_const_nhds).trans
    (tendsto_nhds_unique tendsto_const_nhds hpos)

/-- The two ends cannot be functionally separated. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f.continuous)

/-- The closed deleted plank obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_countablyParacompactSpace
    ((closedEmbedding_chart 0).countablyParacompactSpace)

/-- The closed deleted plank obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := fun _ ↦
  DeletedTychonoffPlank.not_metacompactSpace ((closedEmbedding_chart 0).metacompactSpace)

/-- The closed deleted plank obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro _
  let _ := (closedEmbedding_chart 0).isInducing.firstCountableTopology
  exact DeletedTychonoffPlank.not_sequentialSpace inferInstance

/-- The bottom row of one quadrant, with its right endpoint removed, is an open
copy of the countable ordinals. -/
theorem openEmbedding_ordinals : IsOpenEmbedding (gluing.chart 0 ∘ fun a ↦ mkCoe a (0 : ℕ)) := by
  let v (a : OmegaOne) := mkCoe a (0 : ℕ)
  have he : IsEmbedding (gluing.chart 0 ∘ v) :=
    (closedEmbedding_chart 0).isEmbedding.comp isOpenEmbedding_mkCoe_zero.isEmbedding
  refine ⟨he, ?_⟩
  rw [range_comp]
  apply gluing.isOpen_chart_image isOpenEmbedding_mkCoe_zero.isOpen_range
  · exact disjoint_left.mpr fun _ ⟨_, h⟩ ↦ h ▸ coe_ne_infty 0
  · exact disjoint_left.mpr fun _ ⟨a, h⟩ ↦ h ▸ coe_ne_infty a

/-- The corkscrew fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding openEmbedding_ordinals
    OmegaOne.not_countableChainCondition

/-- The countably many plank pieces and the two ends have cardinality aleph one. -/
theorem cardinality : #Space = aleph 1 := by
  let e : Space ≃ (ℤ × DeletedTychonoffPlank) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .neg => .inr false | .pos => .inr true | .point n y => .inl (n,y)
      invFun := fun x ↦ match x with
        | .inr false => .neg | .inr true => .pos | .inl (n,y) => .point n y
      left_inv := by rintro (_ | _ | ⟨_, _⟩) <;> rfl
      right_inv := by rintro (⟨_, _⟩ | (_ | _)) <;> rfl }
  rw [mk_congr e, mk_sum, mk_prod, mk_int, OrdinalCardinalities.deletedTychonoff, mk_bool]
  simp only [lift_uzero]
  rw [mul_eq_right (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero,
    add_eq_left (aleph0_le_aleph _) (ofNat_le_aleph0.trans (aleph0_le_aleph _))]

/-- Pseudocompactness survives passage from the deleted planks to the corkscrew. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  let _ := DeletedTychonoffPlank.pseudocompactSpace
  exact gluing.pseudocompactSpace

/-- The corkscrew is scattered. -/
theorem scatteredSpace : ScatteredSpace Space := by
  let _ := DeletedTychonoffPlank.scatteredSpace
  exact gluing.scatteredSpace

/-- The finite-height rows form an open σ-compact subspace. Its complement consists
of the top edges and the two ends and is countably compact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let rows := range (fun z : OnePoint OmegaOne × ℕ ↦ mkNat z.1 z.2)
  have hr : IsOpen rows := isOpenEmbedding_rows.isOpen_range
  have hσ : IsSigmaCompact rows := isSigmaCompact_range isOpenEmbedding_rows.continuous
  have hK : IsCountablyCompact rowsᶜ := by
    rw [show rowsᶜ = range (fun a : OmegaOne ↦ mkCoe a ∞) from compl_range_rows, ← image_univ]
    exact CountablyCompactSpace.isCountablyCompact_univ.image (continuous_mkCoe_left ∞)
  let _ := isSigmaCompact_iff_sigmaCompactSpace.mp (gluing.isSigmaCompact_levels hσ)
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl
    (gluing.isOpen_levels hr) (gluing.isCountablyCompact_compl_levels hK)

end TopologyByExample.TychonoffCorkscrew

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FiniteModificationPower
section _Consolidated_003

/-!
# A homogeneous Urysohn space that is not functionally Hausdorff

Let `Y` be a regular `T₁` space with two points `a ≠ b` at which every continuous real function
agrees; the Tychonoff corkscrew is such a space. Index coordinates by `I = Y × ℕ` and let
`p : I → Y` be the first projection. The witness is the subspace of the power `Y ^ I` of all
`x` that differ from `p` at only finitely many coordinates. It is regular and `T₁`, hence
Urysohn. Changing one coordinate embeds `Y`, so the images of `a` and `b` are not separated by a
continuous real function.

For `x` in the witness and `v ∈ Y`, the coordinates where `x` takes the value `v` form a countably
infinite set. Hence for two points `x`, `y` of the witness there is a permutation `σ` of `I` with
`y = x ∘ σ`. Precomposition with `σ` is a homeomorphism of the power that changes any two points
at corresponding finite sets of coordinates, so it preserves the witness and carries `x` to `y`.

The declarations are in the namespace `TopologyByExample.FiniteModificationPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function Cardinal

namespace TopologyByExample.FiniteModificationPower

attribute [local instance] Classical.propDecidable

variable (Y : Type)

/-- The points of `Y ^ (Y × ℕ)` that differ from the first projection at finitely many
coordinates. -/
def FinMod : Set (Y × ℕ → Y) := {x | {i | x i ≠ i.1}.Finite}

variable {Y}

/-- Changing finitely many coordinates of a point of `FinMod Y` stays in `FinMod Y`. -/
theorem mem_finMod_of_finite {x z : Y × ℕ → Y} (hx : x ∈ FinMod Y) (h : {i | z i ≠ x i}.Finite) :
    z ∈ FinMod Y := by
  refine (hx.union h).subset fun i hi ↦ ?_
  by_contra hne
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hne hi
  exact hi (hne.2.trans hne.1)

/-- Every value is taken at countably infinitely many coordinates. -/
theorem mk_fiber {x : Y × ℕ → Y} (hx : x ∈ FinMod Y) (v : Y) : #{i // x i = v} = ℵ₀ := by
  have hinf : ({i | x i = v} : Set (Y × ℕ)).Infinite := by
    intro hfin
    have : ((fun n : ℕ ↦ (v, n)) ⁻¹' ({i | x i = v} ∪ {i | x i ≠ i.1})).Finite :=
      (hfin.union hx).preimage (fun _ _ _ _ h ↦ by simpa using h)
    refine infinite_univ (α := ℕ) (this.subset fun n _ ↦ ?_)
    by_cases h : x (v, n) = v
    · exact Or.inl h
    · exact Or.inr h
  have hcount : ({i | x i = v} : Set (Y × ℕ)).Countable := by
    refine ((countable_range fun n : ℕ ↦ (v, n)).union hx.countable).mono fun i hi ↦ ?_
    by_cases h : x i = i.1
    · exact Or.inl ⟨i.2, by simp only [mem_ofPred_eq] at hi; rw [← hi, h]⟩
    · exact Or.inr h
  have : Countable {i // x i = v} := hcount.to_subtype
  have : Infinite {i // x i = v} := hinf.to_subtype
  exact mk_eq_aleph0 _

variable [TopologicalSpace Y]

/-- Precomposition with a permutation of the coordinates, as a homeomorphism of the witness,
provided it maps one point of the witness into the witness. -/
noncomputable def perm (σ : Y × ℕ ≃ Y × ℕ) {x : Y × ℕ → Y} (hx : x ∈ FinMod Y)
    (hxσ : x ∘ σ ∈ FinMod Y) : FinMod Y ≃ₜ FinMod Y where
  toFun z := ⟨z.val ∘ σ, mem_finMod_of_finite hxσ <| by
    refine ((z.property.union hx).preimage σ.injective.injOn).subset fun i hi ↦ ?_
    by_contra hne
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, comp_apply] at hne hi
    exact hi (hne.1.trans hne.2.symm)⟩
  invFun z := ⟨z.val ∘ σ.symm, mem_finMod_of_finite hx <| by
    refine ((z.property.union hxσ).preimage σ.symm.injective.injOn).subset fun i hi ↦ ?_
    by_contra hne
    simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, comp_apply,
      Equiv.apply_symm_apply] at hne hi
    exact hi (hne.1.trans hne.2.symm)⟩
  left_inv z := Subtype.ext (funext fun i ↦ by simp)
  right_inv z := Subtype.ext (funext fun i ↦ by simp)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ (continuous_apply (σ i)).comp continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_pi fun i ↦ (continuous_apply (σ.symm i)).comp continuous_subtypeVal

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace (FinMod Y) := by
  refine ⟨fun x y ↦ ?_⟩
  have e : ∀ v, {i // y.val i = v} ≃ {i // x.val i = v} := fun v ↦
    (Cardinal.eq.1 ((mk_fiber y.property v).trans (mk_fiber x.property v).symm)).some
  let σ := Equiv.ofFiberEquiv e
  have hσ : x.val ∘ σ = y.val := funext fun i ↦ Equiv.ofFiberEquiv_map e i
  refine ⟨perm σ x.property (hσ ▸ y.property), Subtype.ext ?_⟩
  change x.val ∘ σ = y.val
  exact hσ

/-- Changing the coordinate `(a, 0)` embeds `Y` in the witness. -/
noncomputable def inj (a : Y) (y : Y) : FinMod Y :=
  ⟨update (fun i : Y × ℕ ↦ i.1) (a, 0) y, ((finite_singleton (a, 0)).subset fun i hi ↦ by
    by_contra h
    exact hi (update_of_ne h _ _))⟩

/-- The embedding of `Y` is continuous. -/
theorem continuous_inj (a : Y) : Continuous (inj a) := by
  unfold inj
  apply Continuous.subtype_mk
  exact continuous_const.update (a, 0) continuous_id

/-- If every continuous real function on `Y` agrees at `a ≠ b`, the witness is not functionally
Hausdorff. -/
theorem not_functionallyHausdorffSpace {a b : Y} (hab : a ≠ b)
    (h : ∀ f : Y → unitInterval, Continuous f → f a = f b) :
    ¬ FunctionallyHausdorffSpace (FinMod Y) := by
  intro hfh
  have hne : inj a a ≠ inj a b := fun h' ↦ hab (by
    simpa [inj] using congrFun (congrArg Subtype.val h') (a, 0))
  obtain ⟨f, hf0, hf1⟩ := hfh.exists_continuousMap _ _ hne
  have := h _ (f.continuous.comp (continuous_inj a))
  simp only [comp_apply, hf0, hf1] at this
  exact zero_ne_one this

end TopologyByExample.FiniteModificationPower

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.UniformCorkscrewCone
section _Consolidated_004

/-!
# The uniform cone over the Tychonoff corkscrew

The cone is regular Hausdorff and arc connected. Its closed height-one copy
retains the corkscrew's functional separation and covering obstructions;
pseudocompactness and countable metacompactness pass to the whole cone.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Cardinal
namespace TopologyByExample.UniformConeCorkscrew

/-- The uniform-height cone over the canonical Tychonoff corkscrew. -/
abbrev Space := UniformCone TychonoffCorkscrew.Space

instance : Nontrivial Space :=
  ⟨⟨UniformCone.apex, UniformCone.base (Classical.arbitrary TychonoffCorkscrew.Space),
    (UniformCone.of_ne_apex _).symm⟩⟩

/-- Joining through the apex gives arcs between distinct points. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space
    := UniformCone.injectivelyPathConnectedSpace

/-- The closed height-one copy obstructs functional Hausdorffness. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_functionallyHausdorffSpace
    (FunctionallyHausdorffSpace.of_injective_continuous
      UniformCone.isEmbedding_base.injective UniformCone.continuous_base)

/-- The closed height-one copy obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_countablyParacompactSpace
    UniformCone.isClosedEmbedding_base.countablyParacompactSpace

/-- The closed height-one copy obstructs metacompactness. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_metacompactSpace
    UniformCone.isClosedEmbedding_base.metacompactSpace

/-- The height-one copy obstructs first countability. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro h
  let := h
  exact TychonoffCorkscrew.not_firstCountableTopology
    UniformCone.isEmbedding_base.isInducing.firstCountableTopology

/-- Countable metacompactness passes through compact slabs and their countable closed cover. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let := TychonoffCorkscrew.countablyMetacompactSpace
  exact UniformCone.countablyMetacompactSpace

/-- The cylinder collapse transfers pseudocompactness. -/
theorem pseudocompactSpace : PseudocompactSpace Space := by
  let := TychonoffCorkscrew.pseudocompactSpace
  exact UniformCone.pseudocompactSpace

/-- The positive part maps openly onto the base, so it retains failure of CCC. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  have hp := ccc_of_isOpenEmbedding UniformCone.isOpenEmbedding_of h
  apply TychonoffCorkscrew.not_countableChainCondition
  exact ccc_of_continuous_surjective continuous_fst
    (fun x ↦ ⟨(x, ⟨1, zero_lt_one, le_rfl⟩), rfl⟩) hp

/-- Local connectedness of the cone would force the scattered corkscrew to be discrete. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  let := h
  let : LocallyConnectedSpace (TychonoffCorkscrew.Space × ConeHeight) :=
    UniformCone.isOpenEmbedding_of.locallyConnectedSpace
  let : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
  let : LocallyConnectedSpace TychonoffCorkscrew.Space :=
    (isQuotientMap_fst (X := TychonoffCorkscrew.Space)
      (Y := ConeHeight)).isCoinducing.locallyConnectedSpace
  let := TychonoffCorkscrew.scatteredSpace
  let : DiscreteTopology TychonoffCorkscrew.Space := discreteTopology_of_locallyConnectedSpace
  exact TychonoffCorkscrew.not_firstCountableTopology inferInstance

/-- The continuum-sized spines raise the cardinality to continuum in every model. -/
theorem cardinality : #Space = continuum := by
  change #(Option (TychonoffCorkscrew.Space × ConeHeight)) = continuum
  rw [mk_option, mk_prod, TychonoffCorkscrew.cardinality,
    show #ConeHeight = continuum from mk_Ioc_real zero_lt_one]
  simp only [lift_uzero]
  rw [Cardinal.mul_eq_right aleph0_le_continuum aleph_one_le_continuum (aleph_pos 1).ne',
    Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)]

/-- Height is a nonconstant continuous real function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace Space :=
  UniformCone.not_stronglyConnectedSpace

/-- An isolated corkscrew point supplies an open Baire interval spine. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set Space) := by
  let := TychonoffCorkscrew.scatteredSpace
  have hp : HasIsolatedPoint TychonoffCorkscrew.Space := by
    by_contra hn
    let := isEmpty_of_scatteredSpace_of_not_hasIsolatedPoint hn
    exact isEmptyElim (Classical.arbitrary TychonoffCorkscrew.Space)
  let := hp
  exact UniformCone.not_isMeagre_univ

end TopologyByExample.UniformConeCorkscrew

end

end _Consolidated_004
