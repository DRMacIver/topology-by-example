/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BladeFans
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.ProductFactors
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.TinyBundle009
import TopologyByExample.Theorems.TinyBundle039
import TopologyByExample.Theorems.UniformConeCovering
import TopologyByExample.Theorems.UniformConeMetric
import TopologyByExample.Theorems.UniformConeReflections
import TopologyByExample.Theorems.LocallyCompactCategory
import TopologyByExample.Theorems.TriageBatch10Theorems
import Mathlib.Analysis.Real.Cardinality

/-!
# Blade fans over a space

For a space `X` we refine the uniform cone over the product of `X` with the Cantor set. The
members of the ideal are contained in finitely many blades and away from the apex, or in
countably many blades, or in countably many blades and finitely many levels of blades. We prove
which properties of `X` and of the refinement correspond.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open UniformCone

/-- The level function on the product of `X` with the Cantor set. -/
noncomputable def BladeFan.lvl (X : Type*) (y : X × (ℕ → Bool)) : ℕ := LayeredFactor.level y.2

/-- The three ideals used for blade fans. -/
noncomputable def BladeFan.ideal (X : Type*) :
    Option Bool → Order.Ideal (Set (UniformCone (X × (ℕ → Bool))))
  | none => finiteBlades _
  | some b => traceIdeal blade (bladeLevel (BladeFan.lvl X)) b

/-- The refinement of the uniform cone over the product of `X` and the Cantor set by the sets
that are contained in finitely many blades and away from the apex (`none`), in countably many
blades (`some false`), or in countably many blades and finitely many levels (`some true`). -/
abbrev BladeFan (X : Type*) (k : Option Bool) : Type _ :=
  IdealRefinement (BladeFan.ideal X k)

namespace BladeFan

variable {X : Type*} [TopologicalSpace X] {k : Option Bool}

/-- Nonempty open sets contain uncountably many points of each level. -/
theorem uncountable_lvl (V : Set (X × (ℕ → Bool))) (hV : IsOpen V) (hne : V.Nonempty) (n : ℕ) :
    ¬{y ∈ V | n ≤ lvl X y}.Countable := by
  obtain ⟨⟨x, c⟩, hc⟩ := hne
  refine fun h ↦ LayeredFactor.uncountable_level (Prod.mk x ⁻¹' V)
    (hV.preimage (Continuous.prodMk_right x)) ⟨c, hc⟩ n ((h.image Prod.snd).mono fun d hd ↦ ?_)
  exact ⟨(x, d), ⟨hd.1, (show LayeredFactor.level d = n from hd.2).ge⟩, rfl⟩

omit [TopologicalSpace X] in
/-- The ideals of all three fans are contained in the layered one. -/
theorem ideal_le {E : Set (UniformCone (X × (ℕ → Bool)))} (hE : E ∈ ideal X k) :
    E ∈ traceIdeal blade (bladeLevel (lvl X)) true := by
  rcases k with _ | _ | _
  · exact finiteBlades_le hE
  · exact trace_true_of_false hE
  · exact hE

omit [TopologicalSpace X] in
/-- The part of a blade above a positive height is in the ideal of each fan. -/
theorem blade_mem (y : X × (ℕ → Bool)) (ε : ℝ) (hε : ε > 0) : bladeAbove y ε ∈ ideal X k := by
  rcases k with _ | _
  · exact bladeAbove_mem y hε
  · exact finiteBlades_le (bladeAbove_mem y hε)

section

variable [Nonempty X]

/-- The ideals of the three fans are codense. -/
theorem codense_ideal : IdealRefinement.Codense (ideal X k) :=
  codense uncountable_lvl fun _ ↦ ideal_le

/-! ### Properties of all blade fans -/

omit [TopologicalSpace X] [Nonempty X] in
/-- Blade fans are nonempty. -/
instance : Nonempty (BladeFan X k) :=
  (IdealRefinement.toBase (J := ideal X k)).nonempty

/-- If `X` is totally disconnected, then the apex of a fan is a dispersion point. -/
theorem dispersion [TotallyDisconnectedSpace X] : HasDispersionPoint (BladeFan X k) :=
  hasDispersionPoint codense_ideal blade_mem

/-- A blade fan is not strongly connected. -/
theorem not_stronglyConnected : ¬StronglyConnectedSpace (BladeFan X k) := by
  rw [codense_ideal.stronglyConnectedSpace_iff]
  exact UniformCone.not_stronglyConnectedSpace

/-- A blade fan is not semiregular. -/
theorem not_semiregular : ¬SemiregularSpace (BladeFan X k) :=
  not_semiregularSpace codense_ideal blade_mem

/-- A blade fan is not countably paracompact. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace (BladeFan X k) :=
  not_countablyParacompactSpace codense_ideal blade_mem

/-- A blade fan is not Lindelöf. -/
theorem not_lindelof : ¬LindelofSpace (BladeFan X k) := not_lindelofSpace blade_mem

omit [Nonempty X] in
/-- The points of height one over a point of the Cantor set form a copy of `X`. -/
theorem isEmbedding_copy (c : ℕ → Bool) :
    IsEmbedding fun x : X ↦ (base (x, c) : UniformCone (X × (ℕ → Bool))) :=
  isEmbedding_base.comp (isEmbedding_prodMkLeft c)

/-- A blade fan over `X` is Hausdorff if and only if `X` is. -/
theorem t2Space_iff : T2Space (BladeFan X k) ↔ T2Space X := by
  rw [codense_ideal.t2Space_iff]
  exact ⟨fun _ ↦ (isEmbedding_copy fun _ ↦ false).t2Space, fun _ ↦ inferInstance⟩

/-- A blade fan over `X` is Urysohn if and only if `X` is. -/
theorem t25Space_iff : T25Space (BladeFan X k) ↔ T25Space X := by
  rw [codense_ideal.t25Space_iff]
  exact ⟨fun _ ↦ (isEmbedding_copy fun _ ↦ false).t25Space, fun _ ↦ UniformCone.t25Space⟩

/-- A blade fan over `X` is functionally Hausdorff if and only if `X` is. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (BladeFan X k) ↔ FunctionallyHausdorffSpace X := by
  rw [codense_ideal.functionallyHausdorffSpace_iff]
  refine ⟨fun _ ↦ .of_injective_continuous (isEmbedding_copy fun _ ↦ false).injective
    (isEmbedding_copy fun _ ↦ false).continuous, fun _ ↦ ?_⟩
  have := functionallyHausdorffSpace_prod_iff (X := X) (Y := ℕ → Bool) |>.2 ⟨‹_›, inferInstance⟩
  exact UniformCone.functionallyHausdorffSpace

/-- A blade fan over `X` is pseudocompact if and only if `X` is. -/
theorem pseudocompactSpace_iff : PseudocompactSpace (BladeFan X k) ↔ PseudocompactSpace X := by
  rw [codense_ideal.pseudocompactSpace_iff]
  refine ⟨fun _ ↦ ?_, fun _ ↦ uniformCone_pseudocompactSpace .prod_of_compactSpace⟩
  have := UniformCone.pseudocompactSpace_of (X := X × (ℕ → Bool))
  exact pseudocompactSpace_of_prod_left (Y := ℕ → Bool)

/-- A blade fan over `X` satisfies the countable chain condition if and only if `X` does. -/
theorem ccc_iff :
    (∀ S : Set (Set (BladeFan X k)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  codense_ideal.ccc_iff.trans (CompactHausdorff.uniformCone_ccc_iff.trans
    ⟨fun h ↦ ccc_of_ccc_prod_left (Y := ℕ → Bool) h, fun h ↦ ccc_prod_of_separable_right h⟩)

/-! ### Category -/

/-- The finite and countable fans are of the second category if and only if `X` is. -/
theorem secondCategory_iff [T1Space X] (hk : k ≠ some true) :
    ¬IsMeagre (univ : Set (BladeFan X k)) ↔ ¬IsMeagre (univ : Set X) := by
  have h1 : IsMeagre (univ : Set (BladeFan X k)) ↔ IsMeagre (univ : Set (X × (ℕ → Bool))) := by
    refine isMeagre_iff (ℓ := lvl X) uncountable_lvl fun E hE ↦ ?_
    rcases k with _ | _ | _
    · exact finiteBlades_le hE
    · exact hE
    · exact (hk rfl).elim
  rw [h1]
  exact ⟨fun h ↦ not_isMeagre_univ_of_prod_left (Y := ℕ → Bool) h,
    fun h ↦ not_isMeagre_univ_prod_of_locallyCompact_right h⟩

/-- The layered blade fan is meagre in itself. -/
theorem isMeagre_layered : IsMeagre (univ : Set (BladeFan X (some true))) :=
  IdealRefinement.Codense.isMeagre_traceIdeal
    (codense_ideal (X := X) (k := some true) : IdealRefinement.Codense (traceIdeal _ _ _))

omit [Nonempty X] in
/-- The layered blade fan is countably metacompact. -/
theorem countablyMetacompactSpace_layered : CountablyMetacompactSpace (BladeFan X (some true)) :=
  IdealRefinement.countablyMetacompactSpace_traceIdeal

/-! ### The ideals with countable members -/

omit [TopologicalSpace X] [Nonempty X] in
/-- Countable sets are in the ideals of the countable and layered fans. -/
theorem mem_of_countable {b : Bool} {E : Set (UniformCone (X × (ℕ → Bool)))} (h : E.Countable) :
    E ∈ ideal X (some b) := mem_traceIdeal_of_countable (h.image _)

omit [Nonempty X] in
/-- Compact subsets of the countable and layered fans are finite. -/
theorem anticompactSpace {b : Bool} : AnticompactSpace (BladeFan X (some b)) :=
  IdealRefinement.anticompactSpace fun _ ↦ mem_of_countable

/-- The countable and layered fans are not separable. -/
theorem not_separableSpace {b : Bool} : ¬SeparableSpace (BladeFan X (some b)) :=
  codense_ideal.not_separableSpace fun _ ↦ mem_of_countable

/-- The countable and layered fans are not countably tight. -/
theorem not_countablyTightSpace {b : Bool} : ¬CountablyTightSpace (BladeFan X (some b)) :=
  codense_ideal.not_countablyTightSpace fun _ ↦ mem_of_countable

omit [Nonempty X] in
/-- The points of height one form a closed copy of a refined product. -/
theorem isClosedEmbedding_sheet {b : Bool} :
    IsClosedEmbedding fun y : Sheet X (ℕ → Bool) b ↦ (IdealRefinement.toBase.symm
      (base (IdealRefinement.toBase y)) : BladeFan X (some b)) := by
  refine IdealRefinement.isClosedEmbedding_map isClosedEmbedding_base ?_ ?_
  · rintro E ⟨n, hn, h⟩
    refine ⟨n, hn, (h.preimage (Option.some_injective _)).mono ?_⟩
    rintro _ ⟨y, ⟨hy, hl⟩, rfl⟩
    exact ⟨base y, ⟨hy, hl⟩, rfl⟩
  · rintro E ⟨n, hn, h⟩
    refine ⟨n, hn, (h.image some).mono ?_⟩
    rintro _ ⟨_, ⟨⟨y, hy, rfl⟩, hl⟩, rfl⟩
    exact ⟨y, ⟨y, ⟨hy, hl⟩, rfl⟩, rfl⟩

/-- The countable blade fan is not countably metacompact. -/
theorem not_countablyMetacompactSpace [T1Space X] :
    ¬CountablyMetacompactSpace (BladeFan X (some false)) := fun _ ↦
  Sheet.not_countablyMetacompactSpace (X := X) isClosedEmbedding_sheet.countablyMetacompactSpace

/-- The layered blade fan is not metacompact. -/
theorem not_metacompactSpace_layered [T1Space X] :
    ¬MetacompactSpace (BladeFan X (some true)) := fun _ ↦
  Sheet.not_metacompactSpace (X := X) isClosedEmbedding_sheet.metacompactSpace

/-! ### Cardinality -/

end

section

open Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] {k : Option Bool}

/-- A blade fan has at least continuum many points. -/
theorem continuum_le_mk [Nonempty X] : 𝔠 ≤ #(BladeFan X k) := by
  have h := mk_le_of_injective (isEmbedding_base (X := X × (ℕ → Bool))).injective
  rw [Sheet.mk_prod_continuum Sheet.mk_cantor] at h
  exact ((le_mul_left (mk_ne_zero X)).trans h).trans (mk_congr IdealRefinement.toBase.symm).le

/-- Above the continuum, a blade fan has the same cardinality bounds as `X`. -/
theorem mk_le_iff {κ : Cardinal} (hκ : 𝔠 ≤ κ) : #(BladeFan X k) ≤ κ ↔ #X ≤ κ := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · exact (mk_le_of_injective (f := fun x : X ↦ (IdealRefinement.toBase.symm
      (base (x, fun _ ↦ false)) : BladeFan X k)) fun x y hxy ↦ congrArg Prod.fst
        (isEmbedding_base.injective (IdealRefinement.toBase.symm.injective hxy))).trans h
  · have hκ' : ℵ₀ ≤ κ := aleph0_le_continuum.trans hκ
    have hH : #ConeHeight = 𝔠 := mk_Ioc_real one_pos
    refine (mk_congr IdealRefinement.toBase).trans_le ?_
    change #(Option ((X × (ℕ → Bool)) × ConeHeight)) ≤ κ
    rw [mk_option, Sheet.mk_prod_continuum hH, Sheet.mk_prod_continuum Sheet.mk_cantor]
    refine add_le_of_le hκ' ?_ (one_le_aleph0.trans hκ')
    exact mul_le_of_le hκ' (mul_le_of_le hκ' h hκ) hκ

/-- A fan has cardinality continuum if and only if `X` has at most that many points. -/
theorem mk_eq_continuum_iff [Nonempty X] : #(BladeFan X k) = 𝔠 ↔ #X ≤ 𝔠 :=
  ⟨fun h ↦ (mk_le_iff le_rfl).1 h.le, fun h ↦ ((mk_le_iff le_rfl).2 h).antisymm continuum_le_mk⟩

end

end BladeFan

end TopologyByExample
