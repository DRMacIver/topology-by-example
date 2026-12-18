/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Generic indiscrete products, single-point cardinal blow-ups, and Kolmogorov separation transfers

This file extends `TopologyByExample.Operators.KolmogorovQuotient` with:

1. Separation and cardinality transfers for `SeparationQuotient`:
   * `T1Space (SeparationQuotient X) ↔ R0Space X` and
     `T2Space (SeparationQuotient X) ↔ R1Space X`.
   * If `X` is uncountable and has a countable dispersion set, then
     `#(SeparationQuotient X) = #X`.
2. Generic indiscrete products `X × I` for any nonempty indiscrete space `I`, with all 40
   Kolmogorov-invariant `iff` transfers, plus non-`T₀`, non-anticompactness, limit-point
   compactness, non-biconnectedness, dispersion sets, arc connectedness (`↔ path-connected` when
   `continuum ≤ #I`), and local arc connectedness (`↔ locally-path-connected` when
   `continuum ≤ #I`), instantiated at cardinalities `ℵ₀`, `𝔠`, `2^𝔠`, and `2^(2^𝔠)`.
3. Generic single-point blow-ups `SinglePointBlowUpBy X I` replacing a single point of a nonempty
   space `X` by an indiscrete fibre `I` (empty when `X` is empty), instantiated at the same four
   cardinalities.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

universe u

namespace TopologyByExample

/-! ### Additional Kolmogorov quotient separation and cardinality theorems -/

namespace KolmogorovQuotient

variable {X : Type u} [TopologicalSpace X]

/-- `SeparationQuotient X` is `T₁` iff `X` is `R₀`. -/
theorem t1Space_iff_r0Space : T1Space (SeparationQuotient X) ↔ R0Space X := by
  constructor
  · intro _
    refine ⟨⟨fun x y h ↦ ?_⟩⟩
    have hspec : SeparationQuotient.mk x ⤳ SeparationQuotient.mk y :=
      h.map SeparationQuotient.continuous_mk
    have heq : SeparationQuotient.mk x = SeparationQuotient.mk y := specializes_iff_eq.1 hspec
    exact (SeparationQuotient.mk_eq_mk.1 heq).symm.specializes
  · intro _
    refine ⟨fun z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    rw [← SeparationQuotient.isQuotientMap_mk.isClosed_preimage]
    have hpre : SeparationQuotient.mk ⁻¹' ({SeparationQuotient.mk x} : Set (SeparationQuotient X)) =
        closure ({x} : Set X) := by
      ext y
      simp only [mem_preimage, mem_singleton_iff, SeparationQuotient.mk_eq_mk,
        ← specializes_iff_mem_closure]
      exact ⟨fun h ↦ h.symm.specializes,
        fun h ↦ (R0Space.specializes_symm.symm _ _ h).antisymm h⟩
    rw [hpre]
    exact isClosed_closure

/-- `SeparationQuotient X` is Hausdorff (`T₂`) iff `X` is `R₁`. -/
theorem t2Space_iff_r1Space : T2Space (SeparationQuotient X) ↔ R1Space X := by
  constructor
  · intro _
    refine ⟨fun x y ↦ ?_⟩
    by_cases h : Inseparable x y
    · exact Or.inl h.specializes
    · right
      have hne : SeparationQuotient.mk x ≠ SeparationQuotient.mk y :=
        fun heq ↦ h (SeparationQuotient.mk_eq_mk.1 heq)
      obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne
      exact Filter.disjoint_iff.2
        ⟨SeparationQuotient.mk ⁻¹' U,
          (hUo.preimage SeparationQuotient.continuous_mk).mem_nhds hxU,
          SeparationQuotient.mk ⁻¹' V,
          (hVo.preimage SeparationQuotient.continuous_mk).mem_nhds hyV,
          hUV.preimage _⟩
  · intro _
    refine ⟨fun z₁ z₂ hne ↦ ?_⟩
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z₁
    obtain ⟨y, rfl⟩ := SeparationQuotient.surjective_mk z₂
    have hnin : ¬ Inseparable x y := fun h ↦ hne (SeparationQuotient.mk_eq_mk.2 h)
    have hsep : Disjoint (𝓝 x) (𝓝 y) :=
      (specializes_or_disjoint_nhds x y).resolve_left fun hs ↦
        hnin (hs.antisymm (R0Space.specializes_symm.symm _ _ hs))
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.disjoint_iff.1 hsep
    obtain ⟨O₁, hO₁U, hO₁o, hxO₁⟩ := mem_nhds_iff.1 hU
    obtain ⟨O₂, hO₂V, hO₂o, hyO₂⟩ := mem_nhds_iff.1 hV
    refine ⟨SeparationQuotient.mk '' O₁, SeparationQuotient.mk '' O₂,
      SeparationQuotient.isOpenMap_mk O₁ hO₁o, SeparationQuotient.isOpenMap_mk O₂ hO₂o,
      ⟨x, hxO₁, rfl⟩, ⟨y, hyO₂, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro _ ⟨a, haO₁, rfl⟩ ⟨b, hbO₂, hba⟩
    have hbO₁ : b ∈ O₁ := ((SeparationQuotient.mk_eq_mk.1 hba).mem_open_iff hO₁o).2 haO₁
    exact Set.disjoint_left.1 hUV (hO₁U hbO₁) (hO₂V hbO₂)

/-- If `X` is uncountable and has a countable dispersion set, then `SeparationQuotient X` has the
exact same cardinality as `X`. -/
theorem mk_eq_of_hasCountableDispersionSet [HasCountableDispersionSet X] (hX : ¬ Countable X) :
    #(SeparationQuotient X) = #X := by
  refine le_antisymm (Cardinal.mk_le_of_surjective SeparationQuotient.surjective_mk) ?_
  obtain ⟨D, hDc, hDt⟩ := HasCountableDispersionSet.exists_set (X := X)
  have hinj : Set.InjOn (SeparationQuotient.mk : X → SeparationQuotient X) Dᶜ := by
    intro a ha b hb hab
    have hinsep : Inseparable a b := SeparationQuotient.mk_eq_mk.1 hab
    have hpair_sub : ({a, b} : Set X) ⊆ Dᶜ := by
      rintro x (rfl | rfl) <;> assumption
    have hpair_conn : IsPreconnected ({a, b} : Set X) := by
      intro U V hUo hVo _ hneU hneV
      obtain ⟨p, hp, hpU⟩ := hneU
      obtain ⟨q, hq, hqV⟩ := hneV
      have haU : a ∈ U := by
        rcases hp with rfl | rfl
        · exact hpU
        · exact (hinsep.mem_open_iff hUo).2 hpU
      have haV : a ∈ V := by
        rcases hq with rfl | rfl
        · exact hqV
        · exact (hinsep.mem_open_iff hVo).2 hqV
      exact ⟨a, mem_insert _ _, haU, haV⟩
    exact hDt {a, b} hpair_sub hpair_conn (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have hle_compl : #(Dᶜ : Set X) ≤ #(SeparationQuotient X) :=
    Cardinal.mk_le_of_injective (f := fun x : (Dᶜ : Set X) ↦ SeparationQuotient.mk x.val)
      fun a b hab ↦ Subtype.ext (hinj a.property b.property hab)
  have hX_unc : ℵ₀ < #X := by
    rw [← not_le]
    intro hle
    exact hX (Cardinal.le_aleph0_iff_set_countable.1 (by simpa using hle) |>
      Set.countable_univ_iff.1)
  have hD_le : #(D : Set X) ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hDc
  have hsum : #(D : Set X) + #(Dᶜ : Set X) = #X := by
    classical
    have e : (D : Set X) ⊕ (Dᶜ : Set X) ≃ X := Equiv.Set.sumCompl D
    simpa only [mk_sum, lift_eq_id, id_eq] using Cardinal.mk_congr e
  have hcompl_eq : #(Dᶜ : Set X) = #X := by
    by_cases hinf : ℵ₀ ≤ #(Dᶜ : Set X)
    · have hD_lt : #(D : Set X) ≤ #(Dᶜ : Set X) := hD_le.trans hinf
      rw [← hsum, Cardinal.add_eq_right hinf hD_lt]
    · exfalso
      have hlt : #(D : Set X) + #(Dᶜ : Set X) ≤ ℵ₀ := by
        have hlt2 : #(Dᶜ : Set X) ≤ ℵ₀ := (lt_of_not_ge hinf).le
        exact (add_le_add hD_le hlt2).trans (Cardinal.add_eq_left le_rfl le_rfl).le
      rw [hsum] at hlt
      exact not_lt_of_ge hlt hX_unc
  rwa [← hcompl_eq]

/-- If `X` is uncountable with a countable dispersion set, `SeparationQuotient X` is uncountable. -/
theorem not_countable_of_hasCountableDispersionSet [HasCountableDispersionSet X]
    (hX : ¬ Countable X) : ¬ Countable (SeparationQuotient X) := by
  intro hc
  have hle : #(SeparationQuotient X) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_eq_of_hasCountableDispersionSet hX] at hle
  exact hX (Cardinal.mk_le_aleph0_iff.1 hle)

/-- If `X` is uncountable with a countable dispersion set,
`|SeparationQuotient X| < 𝔠 ↔ |X| < 𝔠`. -/
theorem card_lt_continuum_iff_of_hasCountableDispersionSet [HasCountableDispersionSet X]
    (hX : ¬ Countable X) : #(SeparationQuotient X) < continuum ↔ #X < continuum := by
  rw [mk_eq_of_hasCountableDispersionSet hX]

/-- If `X` is uncountable with a countable dispersion set,
`|SeparationQuotient X| = 𝔠 ↔ |X| = 𝔠`. -/
theorem card_eq_continuum_iff_of_hasCountableDispersionSet [HasCountableDispersionSet X]
    (hX : ¬ Countable X) : #(SeparationQuotient X) = continuum ↔ #X = continuum := by
  rw [mk_eq_of_hasCountableDispersionSet hX]

/-- If `X` is uncountable with a countable dispersion set,
`|SeparationQuotient X| ≤ 2^𝔠 ↔ |X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff_of_hasCountableDispersionSet [HasCountableDispersionSet X]
    (hX : ¬ Countable X) :
    #(SeparationQuotient X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  rw [mk_eq_of_hasCountableDispersionSet hX]

end KolmogorovQuotient

/-! ### Universe-polymorphic indiscrete factors at cardinalities `ℵ₀`, `𝔠`, `2^𝔠`, `2^(2^𝔠)` -/

/-- Universe-polymorphic countably infinite indiscrete space (`# = ℵ₀`). -/
structure IndiscreteNat : Type u where
  /-- The underlying natural number. -/
  val : ℕ

instance : TopologicalSpace IndiscreteNat.{u} := ⊤
instance : IndiscreteTopology IndiscreteNat.{u} := ⟨rfl⟩
instance : Nonempty IndiscreteNat.{u} := ⟨⟨0⟩⟩
instance : Infinite IndiscreteNat.{u} :=
  Infinite.of_injective (fun n : ℕ ↦ (⟨n⟩ : IndiscreteNat.{u})) fun _ _ h ↦
    congrArg IndiscreteNat.val h
instance : Countable IndiscreteNat.{u} :=
  Function.Injective.countable (f := IndiscreteNat.val) fun ⟨_⟩ ⟨_⟩ h ↦
    congrArg IndiscreteNat.mk h

theorem mk_indiscreteNat : #(IndiscreteNat.{u}) = ℵ₀ := by
  let e : IndiscreteNat.{u} ≃ ULift.{u} ℕ :=
    { toFun := fun x ↦ ULift.up x.val
      invFun := fun x ↦ ⟨x.down⟩
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun ⟨_⟩ ↦ rfl }
  have h := Cardinal.mk_congr e
  rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0] at h
  exact h

/-- Universe-polymorphic continuum-sized indiscrete space (`# = 𝔠`). -/
structure IndiscreteReal : Type u where
  /-- The underlying real number. -/
  val : ℝ

instance : TopologicalSpace IndiscreteReal.{u} := ⊤
instance : IndiscreteTopology IndiscreteReal.{u} := ⟨rfl⟩
instance : Nonempty IndiscreteReal.{u} := ⟨⟨0⟩⟩
instance : Infinite IndiscreteReal.{u} :=
  Infinite.of_injective (fun r : ℝ ↦ (⟨r⟩ : IndiscreteReal.{u})) fun _ _ h ↦
    congrArg IndiscreteReal.val h

theorem mk_indiscreteReal : #(IndiscreteReal.{u}) = continuum := by
  let e : IndiscreteReal.{u} ≃ ULift.{u} ℝ :=
    { toFun := fun x ↦ ULift.up x.val
      invFun := fun x ↦ ⟨x.down⟩
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun ⟨_⟩ ↦ rfl }
  have h := Cardinal.mk_congr e
  rw [Cardinal.mk_uLift, Cardinal.mk_real] at h
  simpa only [lift_continuum] using h

theorem not_countable_indiscreteReal : ¬ Countable IndiscreteReal.{u} := by
  intro hc
  have hle : #(IndiscreteReal.{u}) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_indiscreteReal] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

/-- Universe-polymorphic indiscrete space of cardinality `2^𝔠`. -/
structure IndiscretePowerReal : Type u where
  /-- The underlying subset of `ℝ`. -/
  val : Set ℝ

instance : TopologicalSpace IndiscretePowerReal.{u} := ⊤
instance : IndiscreteTopology IndiscretePowerReal.{u} := ⟨rfl⟩
instance : Nonempty IndiscretePowerReal.{u} := ⟨⟨∅⟩⟩
instance : Infinite IndiscretePowerReal.{u} :=
  Infinite.of_injective (fun n : ℕ ↦ (⟨{(n : ℝ)}⟩ : IndiscretePowerReal.{u})) fun a b h ↦ by
    have h1 : ({(a : ℝ)} : Set ℝ) = {(b : ℝ)} := congrArg IndiscretePowerReal.val h
    have h2 : (a : ℝ) = (b : ℝ) := by
      have : (a : ℝ) ∈ ({(b : ℝ)} : Set ℝ) := h1 ▸ mem_singleton _
      exact mem_singleton_iff.1 this
    exact_mod_cast h2

theorem mk_indiscretePowerReal : #(IndiscretePowerReal.{u}) = 2 ^ continuum := by
  let e : IndiscretePowerReal.{u} ≃ ULift.{u} (Set ℝ) :=
    { toFun := fun x ↦ ULift.up x.val
      invFun := fun x ↦ ⟨x.down⟩
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun ⟨_⟩ ↦ rfl }
  have h := Cardinal.mk_congr e
  rw [Cardinal.mk_uLift, Cardinal.mk_set, Cardinal.mk_real] at h
  simpa only [lift_power, lift_ofNat, lift_continuum] using h

theorem not_countable_indiscretePowerReal : ¬ Countable IndiscretePowerReal.{u} := by
  intro hc
  have hle : #(IndiscretePowerReal.{u}) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_indiscretePowerReal] at hle
  exact not_lt_of_ge hle (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor continuum))

/-- Universe-polymorphic indiscrete space of cardinality `2^(2^𝔠)`. -/
structure IndiscreteSuperReal : Type u where
  /-- The underlying family of subsets of `ℝ`. -/
  val : Set (Set ℝ)

instance : TopologicalSpace IndiscreteSuperReal.{u} := ⊤
instance : IndiscreteTopology IndiscreteSuperReal.{u} := ⟨rfl⟩
instance : Nonempty IndiscreteSuperReal.{u} := ⟨⟨∅⟩⟩
instance : Infinite IndiscreteSuperReal.{u} :=
  Infinite.of_injective (fun n : ℕ ↦ (⟨{{(n : ℝ)}}⟩ : IndiscreteSuperReal.{u})) fun a b h ↦ by
    have h1 : ({{(a : ℝ)}} : Set (Set ℝ)) = {{(b : ℝ)}} := congrArg IndiscreteSuperReal.val h
    have h2 : ({(a : ℝ)} : Set ℝ) = {(b : ℝ)} := by
      have : ({(a : ℝ)} : Set ℝ) ∈ ({{(b : ℝ)}} : Set (Set ℝ)) := h1 ▸ mem_singleton _
      exact mem_singleton_iff.1 this
    have h3 : (a : ℝ) = (b : ℝ) := by
      have : (a : ℝ) ∈ ({(b : ℝ)} : Set ℝ) := h2 ▸ mem_singleton _
      exact mem_singleton_iff.1 this
    exact_mod_cast h3

theorem mk_indiscreteSuperReal :
    #(IndiscreteSuperReal.{u}) = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ continuum) := by
  let e : IndiscreteSuperReal.{u} ≃ ULift.{u} (Set (Set ℝ)) :=
    { toFun := fun x ↦ ULift.up x.val
      invFun := fun x ↦ ⟨x.down⟩
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun ⟨_⟩ ↦ rfl }
  have h := Cardinal.mk_congr e
  rw [Cardinal.mk_uLift, Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at h
  simpa only [lift_power, lift_ofNat, lift_continuum] using h

theorem not_countable_indiscreteSuperReal : ¬ Countable IndiscreteSuperReal.{u} := by
  intro hc
  have hle : #(IndiscreteSuperReal.{u}) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [mk_indiscreteSuperReal] at hle
  exact not_lt_of_ge hle
    ((Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor continuum)).trans (Cardinal.cantor _))

/-! ### Generic indiscrete product `X × I` -/

namespace IndiscreteProd

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I]
  [Nonempty I]

-- All 40 Kolmogorov-invariant properties via `separationQuotientProdIndiscreteEquiv`.

/-- `X × I` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff : CoherentSpace (X × I) ↔ CoherentSpace X :=
  (KolmogorovQuotient.coherentSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.coherentSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.coherentSpace_iff)

/-- `X × I` is compact iff `X` is compact. -/
theorem compactSpace_iff : CompactSpace (X × I) ↔ CompactSpace X :=
  (KolmogorovQuotient.compactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.compactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.compactSpace_iff)

/-- `X × I` is completely normal iff `X` is completely normal. -/
theorem completelyNormalSpace_iff : CompletelyNormalSpace (X × I) ↔ CompletelyNormalSpace X :=
  (KolmogorovQuotient.completelyNormalSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.completelyNormalSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.completelyNormalSpace_iff)

/-- `X × I` is completely regular iff `X` is completely regular. -/
theorem completelyRegularSpace_iff : CompletelyRegularSpace (X × I) ↔ CompletelyRegularSpace X :=
  (KolmogorovQuotient.completelyRegularSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.completelyRegularSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.completelyRegularSpace_iff)

/-- `X × I` is preconnected iff `X` is preconnected. -/
theorem preconnectedSpace_iff : PreconnectedSpace (X × I) ↔ PreconnectedSpace X :=
  (KolmogorovQuotient.preconnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.preconnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.preconnectedSpace_iff)

/-- `X × I` satisfies the countable chain condition iff `X` does. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (X × I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  (KolmogorovQuotient.countableChainCondition_iff (X := X × I)).symm.trans
    ((Homeomorph.countableChainCondition_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countableChainCondition_iff)

/-- `X × I` has countable tightness iff `X` does. -/
theorem countablyTightSpace_iff : CountablyTightSpace (X × I) ↔ CountablyTightSpace X :=
  (KolmogorovQuotient.countablyTightSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.countablyTightSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countablyTightSpace_iff)

/-- `X × I` is countably compact iff `X` is countably compact. -/
theorem countablyCompactSpace_iff : CountablyCompactSpace (X × I) ↔ CountablyCompactSpace X :=
  (KolmogorovQuotient.countablyCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.countablyCompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countablyCompactSpace_iff)

/-- `X × I` is countably metacompact iff `X` is countably metacompact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (X × I) ↔ CountablyMetacompactSpace X :=
  (KolmogorovQuotient.countablyMetacompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.countablyMetacompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countablyMetacompactSpace_iff)

/-- `X × I` is countably paracompact iff `X` is countably paracompact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (X × I) ↔ CountablyParacompactSpace X :=
  (KolmogorovQuotient.countablyParacompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.countablyParacompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.countablyParacompactSpace_iff)

/-- `X × I` is extremally disconnected iff `X` is extremally disconnected. -/
theorem extremallyDisconnected_iff : ExtremallyDisconnected (X × I) ↔ ExtremallyDisconnected X :=
  (KolmogorovQuotient.extremallyDisconnected_iff (X := X × I)).symm.trans
    ((Homeomorph.extremallyDisconnected_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.extremallyDisconnected_iff)

/-- `X × I` is first countable iff `X` is first countable. -/
theorem firstCountableTopology_iff : FirstCountableTopology (X × I) ↔ FirstCountableTopology X :=
  (KolmogorovQuotient.firstCountableTopology_iff (X := X × I)).symm.trans
    ((Homeomorph.firstCountableTopology_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.firstCountableTopology_iff)

/-- `X × I` is Fréchet–Urysohn iff `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff : FrechetUrysohnSpace (X × I) ↔ FrechetUrysohnSpace X :=
  (KolmogorovQuotient.frechetUrysohnSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.frechetUrysohnSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.frechetUrysohnSpace_iff)

/-- `X × I` is fully T₄ iff `X` is fully T₄. -/
theorem fullyT4Space_iff : FullyT4Space (X × I) ↔ FullyT4Space X :=
  (KolmogorovQuotient.fullyT4Space_iff (X := X × I)).symm.trans
    ((Homeomorph.fullyT4Space_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.fullyT4Space_iff)

/-- `X × I` is hyperconnected iff `X` is hyperconnected. -/
theorem preirreducibleSpace_iff : PreirreducibleSpace (X × I) ↔ PreirreducibleSpace X :=
  (KolmogorovQuotient.preirreducibleSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.preirreducibleSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.preirreducibleSpace_iff)

/-- `X × I` is Lindelöf iff `X` is Lindelöf. -/
theorem lindelofSpace_iff : LindelofSpace (X × I) ↔ LindelofSpace X :=
  (KolmogorovQuotient.lindelofSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.lindelofSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.lindelofSpace_iff)

/-- `X × I` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff : LocallyCompactSpace (X × I) ↔ LocallyCompactSpace X :=
  (KolmogorovQuotient.locallyCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.locallyCompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.locallyCompactSpace_iff)

/-- `X × I` is locally connected iff `X` is locally connected. -/
theorem locallyConnectedSpace_iff : LocallyConnectedSpace (X × I) ↔ LocallyConnectedSpace X :=
  (KolmogorovQuotient.locallyConnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.locallyConnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.locallyConnectedSpace_iff)

/-- `X × I` is locally path connected iff `X` is locally path connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (X × I) ↔ LocallyPathConnectedSpace X :=
  (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.locallyPathConnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.locallyPathConnectedSpace_iff)

/-- `X × I` is locally relatively compact iff `X` is. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (X × I) ↔ LocallyRelativelyCompactSpace X :=
  (KolmogorovQuotient.locallyRelativelyCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.locallyRelativelyCompactSpace_iff
      (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.locallyRelativelyCompactSpace_iff)

/-- `X × I` is metacompact iff `X` is metacompact. -/
theorem metacompactSpace_iff : MetacompactSpace (X × I) ↔ MetacompactSpace X :=
  (KolmogorovQuotient.metacompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.metacompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.metacompactSpace_iff)

/-- `X × I` is normal iff `X` is normal. -/
theorem normalSpace_iff : NormalSpace (X × I) ↔ NormalSpace X :=
  (KolmogorovQuotient.normalSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.normalSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.normalSpace_iff)

/-- `X × I` is paracompact iff `X` is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (X × I) ↔ ParacompactSpace X :=
  (KolmogorovQuotient.paracompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.paracompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.paracompactSpace_iff)

/-- `X × I` is path preconnected iff `X` is path preconnected. -/
theorem pathPreconnectedSpace_iff : PathPreconnectedSpace (X × I) ↔ PathPreconnectedSpace X :=
  (KolmogorovQuotient.pathPreconnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.pathPreconnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.pathPreconnectedSpace_iff)

/-- `X × I` is perfectly normal iff `X` is perfectly normal. -/
theorem perfectlyNormalSpace_iff : PerfectlyNormalSpace (X × I) ↔ PerfectlyNormalSpace X :=
  (KolmogorovQuotient.perfectlyNormalSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.perfectlyNormalSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.perfectlyNormalSpace_iff)

/-- `X × I` is pseudocompact iff `X` is pseudocompact. -/
theorem pseudocompactSpace_iff : PseudocompactSpace (X × I) ↔ PseudocompactSpace X :=
  (KolmogorovQuotient.pseudocompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.pseudocompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.pseudocompactSpace_iff)

/-- `X × I` is regular iff `X` is regular. -/
theorem regularSpace_iff : RegularSpace (X × I) ↔ RegularSpace X :=
  (KolmogorovQuotient.regularSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.regularSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.regularSpace_iff)

/-- `X × I` is second category iff `X` is second category. -/
theorem not_isMeagre_univ_iff :
    ¬ IsMeagre (Set.univ : Set (X × I)) ↔ ¬ IsMeagre (Set.univ : Set X) :=
  (KolmogorovQuotient.not_isMeagre_univ_iff (X := X × I)).symm.trans
    ((Homeomorph.secondCategory_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.not_isMeagre_univ_iff)

/-- `X × I` is second countable iff `X` is second countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (X × I) ↔ SecondCountableTopology X :=
  (KolmogorovQuotient.secondCountableTopology_iff (X := X × I)).symm.trans
    ((Homeomorph.secondCountableTopology_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.secondCountableTopology_iff)

/-- `X × I` is semiregular iff `X` is semiregular. -/
theorem semiregularSpace_iff : SemiregularSpace (X × I) ↔ SemiregularSpace X :=
  (KolmogorovQuotient.semiregularSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.semiregularSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.semiregularSpace_iff)

/-- `X × I` is separable iff `X` is separable. -/
theorem separableSpace_iff : SeparableSpace (X × I) ↔ SeparableSpace X :=
  (KolmogorovQuotient.separableSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.separableSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.separableSpace_iff)

/-- `X × I` is sequential iff `X` is sequential. -/
theorem sequentialSpace_iff : SequentialSpace (X × I) ↔ SequentialSpace X :=
  (KolmogorovQuotient.sequentialSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.sequentialSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.sequentialSpace_iff)

/-- `X × I` is sequentially compact iff `X` is sequentially compact. -/
theorem seqCompactSpace_iff : SeqCompactSpace (X × I) ↔ SeqCompactSpace X :=
  (KolmogorovQuotient.seqCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.seqCompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.seqCompactSpace_iff)

/-- `X × I` is σ-compact iff `X` is σ-compact. -/
theorem sigmaCompactSpace_iff : SigmaCompactSpace (X × I) ↔ SigmaCompactSpace X :=
  (KolmogorovQuotient.sigmaCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.sigmaCompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.sigmaCompactSpace_iff)

/-- `X × I` has a σ-locally finite base iff `X` does. -/
theorem sigmaLocallyFiniteBase_iff : SigmaLocallyFiniteBase (X × I) ↔ SigmaLocallyFiniteBase X :=
  (KolmogorovQuotient.sigmaLocallyFiniteBase_iff (X := X × I)).symm.trans
    ((Homeomorph.sigmaLocallyFiniteBase_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.sigmaLocallyFiniteBase_iff)

/-- `X × I` is strongly connected iff `X` is strongly connected. -/
theorem stronglyConnectedSpace_iff : StronglyConnectedSpace (X × I) ↔ StronglyConnectedSpace X :=
  (KolmogorovQuotient.stronglyConnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.stronglyConnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.stronglyConnectedSpace_iff)

/-- `X × I` is ultraconnected iff `X` is ultraconnected. -/
theorem ultraconnectedSpace_iff : UltraconnectedSpace (X × I) ↔ UltraconnectedSpace X :=
  (KolmogorovQuotient.ultraconnectedSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.ultraconnectedSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.ultraconnectedSpace_iff)

/-- `X × I` is weakly locally compact iff `X` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (X × I) ↔ WeaklyLocallyCompactSpace X :=
  (KolmogorovQuotient.weaklyLocallyCompactSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.weaklyLocallyCompactSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.weaklyLocallyCompactSpace_iff)

/-- `X × I` is σ-locally compact iff `X` is. -/
theorem sigmaLocallyCompactSpace_iff :
    (SigmaCompactSpace (X × I) ∧ WeaklyLocallyCompactSpace (X × I)) ↔
      (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  and_congr sigmaCompactSpace_iff weaklyLocallyCompactSpace_iff

/-- `X × I` is zero-dimensional iff `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_iff : ZeroDimensionalSpace (X × I) ↔ ZeroDimensionalSpace X :=
  (KolmogorovQuotient.zeroDimensionalSpace_iff (X := X × I)).symm.trans
    ((Homeomorph.zeroDimensionalSpace_iff (separationQuotientProdIndiscreteEquiv X I)).trans
      KolmogorovQuotient.zeroDimensionalSpace_iff)

omit [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I] in
/-- `X × I` is empty iff `X` is empty. -/
theorem isEmpty_iff : IsEmpty (X × I) ↔ IsEmpty X :=
  ⟨fun h ↦ ⟨fun x ↦ h.false (x, Classical.arbitrary I)⟩, fun h ↦ ⟨fun p ↦ h.false p.1⟩⟩

omit [Nonempty I] in
/-- If `X` is nonempty and `I` is nontrivial, `X × I` is not `T₀`. -/
theorem not_t0Space [Nonempty X] [Nontrivial I] : ¬ T0Space (X × I) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i₁, i₂, hi⟩ := ‹Nontrivial I›
  have h1 : Inseparable (x, i₁) (x, i₂) :=
    (Inseparable.refl x).prod
      (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i₁ i₂)
  exact hi (congrArg Prod.snd h1.eq)

omit [Nonempty I] in
/-- If `X` is nonempty and `I` is nontrivial, `X × I` is not a subsingleton. -/
theorem not_subsingleton [Nonempty X] [Nontrivial I] : ¬ Subsingleton (X × I) :=
  fun _ ↦ not_t0Space (X := X) (I := I) inferInstance

omit [Nonempty I] in
/-- If `X` is nonempty and `I` is infinite, `X × I` is not anticompact. -/
theorem not_anticompactSpace [Nonempty X] [Infinite I] : ¬ AnticompactSpace (X × I) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  have hKc : IsCompact (({x} : Set X) ×ˢ (Set.univ : Set I)) :=
    isCompact_singleton.prod isCompact_univ
  have hfin := h.finite_of_isCompact _ hKc
  have hinf : (({x} : Set X) ×ˢ (Set.univ : Set I)).Infinite := by
    refine Set.infinite_of_injective_forall_mem
      (f := fun i : I ↦ (x, i)) (fun _ _ heq ↦ congrArg Prod.snd heq) (fun _ ↦ ⟨rfl, trivial⟩)
  exact hinf hfin

omit [Nonempty I] in
/-- If `I` is nontrivial, `X × I` is always limit-point compact. -/
theorem limitPointCompact [Nontrivial I] :
    ∀ s : Set (X × I), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  intro s hs
  obtain ⟨⟨x, i⟩, hxi⟩ := hs.nonempty
  obtain ⟨i', hi'⟩ := exists_ne i
  refine ⟨(x, i'), ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨O, hOU, hOo, hmem⟩ := mem_nhds_iff.1 hU
  have hinsep : Inseparable (x, i') (x, i) :=
    (Inseparable.refl x).prod
      (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i' i)
  exact ⟨(x, i), ⟨hOU ((hinsep.mem_open_iff hOo).1 hmem), hxi⟩,
    fun heq ↦ hi' (congrArg Prod.snd heq).symm⟩

/-- If `X` is nonempty and `I` is infinite, `X × I` is not biconnected. -/
theorem not_biconnectedSpace [Nonempty X] [Infinite I] : ¬ BiconnectedSpace (X × I) := by
  intro h
  have : PreconnectedSpace (X × I) := h.toPreconnectedSpace
  have : PreconnectedSpace X := preconnectedSpace_iff (I := I).1 inferInstance
  -- Partition infinite `I` into two sets each having at least two points
  obtain ⟨i₀, i₁, hi01⟩ := exists_pair_ne I
  let A : Set I := {i₀, i₁}
  have hAc : Aᶜ.Infinite := (Set.toFinite A).infinite_compl
  obtain ⟨j₀, hj0⟩ := hAc.nonempty
  obtain ⟨j₁, hj1, hj10⟩ := (hAc.sdiff (finite_singleton j₀)).nonempty
  let s : Set (X × I) := Set.univ ×ˢ A
  let t : Set (X × I) := Set.univ ×ˢ Aᶜ
  have hpre_prod : ∀ S : Set I, IsPreconnected (Set.univ ×ˢ S : Set (X × I)) := by
    intro S U V hUo hVo hcov hneU hneV
    obtain ⟨⟨xu, iu⟩, ⟨_, hiuS⟩, hU⟩ := hneU
    obtain ⟨⟨xv, iv⟩, ⟨_, hivS⟩, hV⟩ := hneV
    -- Every open set in `X × I` is a cylinder `O × univ`
    have hsat : ∀ (O : Set (X × I)), IsOpen O → ∀ a b c, (a, b) ∈ O → (a, c) ∈ O := by
      intro O hO a b c hab
      have hinsep : Inseparable (a, b) (a, c) :=
        (Inseparable.refl a).prod
          (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b c)
      exact (hinsep.mem_open_iff hO).1 hab
    let U' : Set X := (fun x ↦ (x, iu)) ⁻¹' U
    let V' : Set X := (fun x ↦ (x, iu)) ⁻¹' V
    have hU'o : IsOpen U' := hUo.preimage (continuous_id.prodMk continuous_const)
    have hV'o : IsOpen V' := hVo.preimage (continuous_id.prodMk continuous_const)
    have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := fun x _ ↦ hcov ⟨trivial, hiuS⟩
    obtain ⟨x, _, hxU', hxV'⟩ := PreconnectedSpace.isPreconnected_univ U' V' hU'o hV'o hcov'
      ⟨xu, trivial, hU⟩ ⟨xv, trivial, hsat V hVo xv iv iu hV⟩
    exact ⟨(x, iu), ⟨trivial, hiuS⟩, hxU', hxV'⟩
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    rintro ⟨_, i⟩ ⟨_, hiA⟩ ⟨_, hiAc⟩
    exact hiAc hiA
  have hcov : s ∪ t = Set.univ := by
    ext ⟨x, i⟩
    simp only [mem_union, mem_univ, iff_true, s, t, mem_prod, true_and, mem_compl_iff]
    exact em (i ∈ A)
  obtain ⟨x⟩ := ‹Nonempty X›
  rcases h.partition_subsingleton s t (hpre_prod A) (hpre_prod Aᶜ) hdisj hcov with hss | hss
  · have hm0 : (x, i₀) ∈ s := ⟨trivial, mem_insert i₀ {i₁}⟩
    have hm1 : (x, i₁) ∈ s := ⟨trivial, mem_insert_of_mem i₀ (mem_singleton i₁)⟩
    exact hi01 (congrArg Prod.snd (hss hm0 hm1))
  · have hm1 : (x, j₁) ∈ t := ⟨trivial, hj1⟩
    have hm0 : (x, j₀) ∈ t := ⟨trivial, hj0⟩
    exact hj10 (mem_singleton_iff.2 (congrArg Prod.snd (hss hm1 hm0)))

omit [Nonempty I] in
/-- If `X` is nonempty and `I` is uncountable, `X × I` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] (hI : ¬ Countable I) :
    ¬ HasCountableDispersionSet (X × I) := by
  intro ⟨D, hDc, hDt⟩
  obtain ⟨x⟩ := ‹Nonempty X›
  let S : Set I := (fun i ↦ (x, i)) ⁻¹' D
  have hSc : S.Countable := hDc.preimage fun _ _ h ↦ congrArg Prod.snd h
  have hScompl_unc : ¬ Sᶜ.Countable := by
    intro hc
    have huc : (Set.univ : Set I).Countable := by
      have : (Set.univ : Set I) = S ∪ Sᶜ := (union_compl_self S).symm
      rw [this]
      exact hSc.union hc
    exact hI (Set.countable_univ_iff.1 huc)
  have hScompl_inf : Sᶜ.Infinite := fun hfin ↦ hScompl_unc hfin.countable
  obtain ⟨i₁, hi₁⟩ := hScompl_inf.nonempty
  obtain ⟨i₂, hi₂, hi₂₁⟩ := (hScompl_inf.sdiff (finite_singleton i₁)).nonempty
  let pair : Set (X × I) := {(x, i₁), (x, i₂)}
  have hpair_sub : pair ⊆ Dᶜ := by
    rintro p (rfl | rfl) hpD
    · exact hi₁ hpD
    · exact hi₂ hpD
  have hpair_conn : IsPreconnected pair := by
    intro U V hUo hVo _ hneU hneV
    have hinsep : Inseparable (x, i₁) (x, i₂) :=
      (Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i₁ i₂)
    obtain ⟨p, hp, hpU⟩ := hneU
    obtain ⟨q, hq, hqV⟩ := hneV
    have hp0 : (x, i₁) ∈ U := by
      rcases hp with rfl | rfl
      · exact hpU
      · exact (hinsep.mem_open_iff hUo).2 hpU
    have hq0 : (x, i₁) ∈ V := by
      rcases hq with rfl | rfl
      · exact hqV
      · exact (hinsep.mem_open_iff hVo).2 hqV
    exact ⟨(x, i₁), mem_insert _ _, hp0, hq0⟩
  have heq := hDt pair hpair_sub hpair_conn (mem_insert _ _) (mem_insert_of_mem _ rfl)
  exact hi₂₁ (mem_singleton_iff.2 (congrArg Prod.snd heq).symm)

omit [Nonempty I] in
/-- If `I` is countable and nontrivial, `X × I` has a countable dispersion set iff
`X` is countable. -/
theorem hasCountableDispersionSet_iff_countable [Countable I] [Nontrivial I] :
    HasCountableDispersionSet (X × I) ↔ Countable X := by
  constructor
  · intro ⟨D, hDc, hDt⟩
    obtain ⟨i₁, i₂, hi⟩ := ‹Nontrivial I›
    have hsub : (Set.univ : Set X) ⊆ Prod.fst '' D := by
      intro x _
      by_contra hx
      let pair : Set (X × I) := {(x, i₁), (x, i₂)}
      have hpair_sub : pair ⊆ Dᶜ := by
        rintro p (rfl | rfl) hpD <;> exact hx ⟨_, hpD, rfl⟩
      have hpair_conn : IsPreconnected pair := by
        intro U V hUo hVo _ hneU hneV
        have hinsep : Inseparable (x, i₁) (x, i₂) :=
          (Inseparable.refl x).prod
            (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i₁ i₂)
        obtain ⟨p, hp, hpU⟩ := hneU
        obtain ⟨q, hq, hqV⟩ := hneV
        have hp0 : (x, i₁) ∈ U := by
          rcases hp with rfl | rfl
          · exact hpU
          · exact (hinsep.mem_open_iff hUo).2 hpU
        have hq0 : (x, i₁) ∈ V := by
          rcases hq with rfl | rfl
          · exact hqV
          · exact (hinsep.mem_open_iff hVo).2 hqV
        exact ⟨(x, i₁), mem_insert _ _, hp0, hq0⟩
      have heq := hDt pair hpair_sub hpair_conn (mem_insert _ _) (mem_insert_of_mem _ rfl)
      exact hi (congrArg Prod.snd heq)
    exact Set.countable_univ_iff.1 ((hDc.image Prod.fst).mono hsub)
  · intro _
    have : Countable (X × I) := inferInstance
    infer_instance

/-- If `continuum ≤ #I`, then `X × I` is arc connected iff `X` is path connected. -/
theorem injectivelyPathConnectedSpace_iff_pathPreconnectedSpace
    (hI : continuum ≤ #I) :
    InjectivelyPathConnectedSpace (X × I) ↔ PathPreconnectedSpace X := by
  constructor
  · intro _
    exact pathPreconnectedSpace_iff (I := I).1 inferInstance
  · intro hP
    refine ⟨fun p q hpq ↦ ?_⟩
    rcases p with ⟨x₁, i₁⟩
    rcases q with ⟨x₂, i₂⟩
    obtain ⟨γ⟩ := hP.joined x₁ x₂
    -- Find an injection `unitInterval ↪ {i : I // i ≠ i₁ ∧ i ≠ i₂}`
    let T : Set I := ({i₁, i₂} : Set I)ᶜ
    have hI_inf : ℵ₀ ≤ #I := Cardinal.aleph0_le_continuum.trans hI
    have hF_le : #({i₁, i₂} : Set I) ≤ ℵ₀ :=
      Cardinal.le_aleph0_iff_set_countable.2 (Set.toFinite _).countable
    have hsum : #({i₁, i₂} : Set I) + #(T : Set I) = #I := by
      classical
      have e : ({i₁, i₂} : Set I) ⊕ (T : Set I) ≃ I := Equiv.Set.sumCompl _
      simpa only [mk_fintype, Fintype.card_ofFinset, toFinset_singleton, mk_sum, lift_eq_id,
          id_eq] using Cardinal.mk_congr e
    have hT_eq : #(T : Set I) = #I := by
      by_cases hinf : ℵ₀ ≤ #(T : Set I)
      · rw [← hsum, Cardinal.add_eq_right hinf (hF_le.trans hinf)]
      · exfalso
        have hlt : #({i₁, i₂} : Set I) + #(T : Set I) ≤ ℵ₀ :=
          (add_le_add hF_le (lt_of_not_ge hinf).le).trans (Cardinal.add_eq_left le_rfl le_rfl).le
        rw [hsum] at hlt
        exact not_lt_of_ge hlt (Cardinal.aleph0_lt_continuum.trans_le hI)
    have hU_le : #(ULift.{u} unitInterval) ≤ #(T : Set I) := by
      rw [hT_eq, Cardinal.mk_uLift]
      have hunit : #(unitInterval) ≤ continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_le_of_injective Subtype.val_injective
      have hlift : Cardinal.lift.{u} #(unitInterval) ≤ continuum := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.2 hunit
      exact hlift.trans hI
    obtain ⟨emb⟩ := (Cardinal.le_def _ _).1 hU_le
    classical
    let g : unitInterval → I := fun t ↦
      if t = 0 then i₁ else if t = 1 then i₂ else (emb (ULift.up t)).val
    have hg_cont : Continuous g := by
      rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := I), induced_top]
      exact le_top
    refine ⟨⟨⟨fun t ↦ (γ t, g t), γ.continuous.prodMk hg_cont⟩, ?_, ?_⟩, ?_⟩
    · ext
      · exact γ.source
      · simp only [↓reduceIte, g]
    · ext
      · exact γ.target
      · simp only [zero_ne_one.symm, ↓reduceIte, g]
    · intro s t hst
      have h1 : γ s = γ t := congrArg Prod.fst hst
      have h2 : g s = g t := congrArg Prod.snd hst
      by_cases hs0 : s = 0
      · subst hs0
        by_cases ht0 : t = 0
        · exact ht0.symm
        · by_cases ht1 : t = 1
          · subst ht1
            simp only [γ.source, γ.target] at h1
            simp only [g, ↓reduceIte, zero_ne_one.symm] at h2
            exact False.elim (hpq (Prod.ext h1 h2))
          · simp only [g, ↓reduceIte, ht0, ht1] at h2
            exact False.elim ((emb (ULift.up t)).property (Or.inl h2.symm))
      · by_cases hs1 : s = 1
        · subst hs1
          by_cases ht0 : t = 0
          · subst ht0
            simp only [γ.source, γ.target] at h1
            simp only [g, ↓reduceIte, zero_ne_one.symm] at h2
            exact False.elim (hpq (Prod.ext h1.symm h2.symm))
          · by_cases ht1 : t = 1
            · exact ht1.symm
            · simp only [g, ↓reduceIte, zero_ne_one.symm, ht0, ht1] at h2
              exact False.elim ((emb (ULift.up t)).property (Or.inr h2.symm))
        · by_cases ht0 : t = 0
          · subst ht0
            simp only [g, ↓reduceIte, hs0, hs1] at h2
            exact False.elim ((emb (ULift.up s)).property (Or.inl h2))
          · by_cases ht1 : t = 1
            · subst ht1
              simp only [g, ↓reduceIte, hs0, hs1, zero_ne_one.symm] at h2
              exact False.elim ((emb (ULift.up s)).property (Or.inr h2))
            · simp only [g, ↓reduceIte, hs0, hs1, ht0, ht1] at h2
              exact congrArg ULift.down (emb.injective (Subtype.ext h2))

/-- If `continuum ≤ #I`, then `X × I` is locally arc connected iff `X` is locally path connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace
    (hI : continuum ≤ #I) :
    LocallyInjectivelyPathConnectedSpace (X × I) ↔ LocallyPathConnectedSpace X := by
  constructor
  · intro _
    exact locallyPathConnectedSpace_iff (I := I).1 inferInstance
  · intro _
    refine ⟨fun ⟨x, i⟩ U hUo hxi ↦ ?_⟩
    let U₀ : Set X := (fun y ↦ (y, i)) ⁻¹' U
    have hU₀o : IsOpen U₀ := hUo.preimage (continuous_id.prodMk continuous_const)
    have hU₀nhd : U₀ ∈ 𝓝 x := hU₀o.mem_nhds hxi
    obtain ⟨W, ⟨hWnhd, hWpc⟩, hWU₀⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.1 hU₀nhd
    -- Take the path component of `x` in `U₀`, which is open and path-connected
    let V : Set X := pathComponentIn U₀ x
    have hVo : IsOpen V :=
      locallyPathConnectedSpace_iff_isOpen_pathComponentIn.1 inferInstance x U₀ hU₀o
    have hxV : x ∈ V := mem_pathComponentIn_self hxi
    have hVU₀ : V ⊆ U₀ := pathComponentIn_subset
    have hVpc : PathPreconnectedSpace V := by
      refine ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_⟩
      have hab : JoinedIn U₀ a b := ha.symm.trans hb
      obtain ⟨γ, hγ⟩ := hab
      have hγV : ∀ t, γ t ∈ V := fun t ↦ by
        have hja : JoinedIn U₀ a (γ t) :=
          ⟨{ toFun := fun s ↦ γ ⟨s.val * t.val,
                mul_nonneg s.property.1 t.property.1,
                (mul_le_mul_of_nonneg_right s.property.2 t.property.1).trans
                  (by simpa using t.property.2)⟩
             continuous_toFun := γ.continuous.comp
               ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
             source' := by
               convert γ.source using 2
               apply Subtype.ext
               simp only [Icc.coe_zero, zero_mul]
             target' := by
               congr 1
               apply Subtype.ext
               simp }, fun s ↦ hγ _⟩
        exact ha.trans hja
      exact ⟨⟨⟨fun t ↦ ⟨γ t, hγV t⟩, γ.continuous.subtype_mk _⟩,
        Subtype.ext γ.source, Subtype.ext γ.target⟩⟩
    have hVU : (V ×ˢ (Set.univ : Set I)) ⊆ U := by
      rintro ⟨y, j⟩ ⟨hyV, _⟩
      have hinsep : Inseparable (y, i) (y, j) :=
        (Inseparable.refl y).prod
          (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i j)
      exact (hinsep.mem_open_iff hUo).1 (hVU₀ hyV)
    let e : (V ×ˢ (Set.univ : Set I) : Set (X × I)) ≃ₜ V × I :=
      { toFun := fun p ↦ (⟨p.val.1, p.property.1⟩, p.val.2)
        invFun := fun p ↦ ⟨(p.1.val, p.2), p.1.property, trivial⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun :=
          ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
            (continuous_snd.comp continuous_subtypeVal)
        continuous_invFun :=
          ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _ }
    have hArcProd : InjectivelyPathConnectedSpace (V × I) :=
      (injectivelyPathConnectedSpace_iff_pathPreconnectedSpace (X := V) (I := I) hI).2 hVpc
    exact ⟨V ×ˢ Set.univ, hVo.prod isOpen_univ, ⟨hxV, trivial⟩, hVU,
      (Homeomorph.injectivelyPathConnectedSpace_iff e).2 hArcProd⟩

end IndiscreteProd

/-! ### Four concrete indiscrete product operators -/

/-- Countably infinite indiscrete product `X × I_{ℵ₀}`. -/
abbrev IndiscreteCountableProd (X : Type u) : Type u := X × IndiscreteNat.{u}

/-- Continuum indiscrete product `X × I_𝔠`. -/
abbrev IndiscreteContinuumProd (X : Type u) : Type u := X × IndiscreteReal.{u}

/-- Power-of-continuum indiscrete product `X × I_{2^𝔠}`. -/
abbrev IndiscretePowerProd (X : Type u) : Type u := X × IndiscretePowerReal.{u}

/-- Double-power-of-continuum indiscrete product `X × I_{2^(2^𝔠)}`. -/
abbrev IndiscreteSuperProd (X : Type u) : Type u := X × IndiscreteSuperReal.{u}

namespace IndiscreteCountableProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem mk_eq : #(IndiscreteCountableProd X) = #X * ℵ₀ := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_indiscreteNat]

omit [TopologicalSpace X] in
/-- `IndiscreteCountableProd X` is countable iff `X` is countable. -/
theorem countable_iff : Countable (IndiscreteCountableProd X) ↔ Countable X :=
  ⟨fun _ ↦ Function.Injective.countable (f := fun x : X ↦ (x, (⟨0⟩ : IndiscreteNat.{u})))
      (fun _ _ h ↦ congrArg Prod.fst h),
    fun _ ↦ inferInstance⟩

omit [TopologicalSpace X] in
/-- `|IndiscreteCountableProd X| < 𝔠` iff `|X| < 𝔠`. -/
theorem card_lt_continuum_iff : #(IndiscreteCountableProd X) < continuum ↔ #X < continuum := by
  rw [mk_eq]
  constructor
  · intro h
    exact lt_of_le_of_lt (Cardinal.le_mul_right (Cardinal.aleph0_ne_zero)) h
  · intro h
    exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum h Cardinal.aleph0_lt_continuum

omit [TopologicalSpace X] in
/-- `|IndiscreteCountableProd X| = 𝔠` iff `|X| = 𝔠`. -/
theorem card_eq_continuum_iff : #(IndiscreteCountableProd X) = continuum ↔ #X = continuum := by
  rw [mk_eq]
  constructor
  · intro h
    by_cases hinf : ℵ₀ ≤ #X
    · rwa [Cardinal.mul_eq_left hinf hinf Cardinal.aleph0_ne_zero] at h
    · exfalso
      have hlt : #X * ℵ₀ < continuum :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum
          ((lt_of_not_ge hinf).trans Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum
      exact hlt.ne h
  · intro h
    rw [h]
    exact Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero

omit [TopologicalSpace X] in
/-- `|IndiscreteCountableProd X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(IndiscreteCountableProd X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  rw [mk_eq]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
  constructor
  · intro h; exact (Cardinal.le_mul_right Cardinal.aleph0_ne_zero).trans h
  · intro h
    exact (mul_le_mul_of_nonneg_right h (bot_le : (0 : Cardinal.{u}) ≤ ℵ₀)).trans
      (Cardinal.mul_eq_left hinf hinf Cardinal.aleph0_ne_zero).le

end IndiscreteCountableProd

namespace IndiscreteContinuumProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem mk_eq : #(IndiscreteContinuumProd X) = #X * continuum := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_indiscreteReal]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `IndiscreteContinuumProd X` is not countable. -/
theorem not_countable [Nonempty X] : ¬ Countable (IndiscreteContinuumProd X) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  exact not_countable_indiscreteReal (Function.Injective.countable
    (f := fun r : IndiscreteReal.{u} ↦ (x, r)) fun _ _ h ↦ congrArg Prod.snd h)

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|IndiscreteContinuumProd X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(IndiscreteContinuumProd X) < continuum) := by
  rw [mk_eq, not_lt]
  exact Cardinal.le_mul_left (Cardinal.mk_ne_zero X)

omit [TopologicalSpace X] in
/-- If `X` is nonempty and `|X| ≤ 𝔠`, then `|IndiscreteContinuumProd X| = 𝔠`. -/
theorem card_eq_continuum_of_le [Nonempty X] (h : #X ≤ continuum) :
    #(IndiscreteContinuumProd X) = continuum := by
  rw [mk_eq]
  exact Cardinal.mul_eq_right Cardinal.aleph0_le_continuum h (Cardinal.mk_ne_zero X)

omit [TopologicalSpace X] in
/-- If `|X| < 𝔠` and `X` is nonempty, `|IndiscreteContinuumProd X| = 𝔠`. -/
theorem card_eq_continuum_of_lt [Nonempty X] (h : #X < continuum) :
    #(IndiscreteContinuumProd X) = continuum :=
  card_eq_continuum_of_le h.le

omit [TopologicalSpace X] in
/-- If `|X| = 𝔠` and `X` is nonempty, `|IndiscreteContinuumProd X| = 𝔠`. -/
theorem card_eq_continuum_of_eq [Nonempty X] (h : #X = continuum) :
    #(IndiscreteContinuumProd X) = continuum :=
  card_eq_continuum_of_le h.le

omit [TopologicalSpace X] in
/-- `|IndiscreteContinuumProd X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(IndiscreteContinuumProd X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  rw [mk_eq]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
  have hcle : continuum ≤ (2 : Cardinal.{u}) ^ continuum := (Cardinal.cantor continuum).le
  have hcne : (continuum : Cardinal.{u}) ≠ 0 :=
    (Cardinal.aleph0_pos.trans_le Cardinal.aleph0_le_continuum).ne'
  constructor
  · intro h; exact (Cardinal.le_mul_right hcne).trans h
  · intro h
    exact (mul_le_mul_of_nonneg_right h (bot_le : (0 : Cardinal.{u}) ≤ continuum)).trans
      (Cardinal.mul_eq_left hinf hcle hcne).le

/-- If `X` is nonempty, `IndiscreteContinuumProd X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (IndiscreteContinuumProd X) :=
  IndiscreteProd.not_hasCountableDispersionSet not_countable_indiscreteReal

/-- `IndiscreteContinuumProd X` is arc connected iff `X` is path connected. -/
theorem injectivelyPathConnectedSpace_iff_pathPreconnectedSpace :
    InjectivelyPathConnectedSpace (IndiscreteContinuumProd X) ↔ PathPreconnectedSpace X :=
  IndiscreteProd.injectivelyPathConnectedSpace_iff_pathPreconnectedSpace
    (by rw [mk_indiscreteReal])

/-- `IndiscreteContinuumProd X` is locally arc connected iff `X` is locally path connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace (IndiscreteContinuumProd X) ↔
      LocallyPathConnectedSpace X :=
  IndiscreteProd.locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace
    (by rw [mk_indiscreteReal])

end IndiscreteContinuumProd

namespace IndiscretePowerProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem mk_eq : #(IndiscretePowerProd X) = #X * 2 ^ continuum := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_indiscretePowerReal]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `IndiscretePowerProd X` is not countable. -/
theorem not_countable [Nonempty X] : ¬ Countable (IndiscretePowerProd X) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  exact not_countable_indiscretePowerReal (Function.Injective.countable
    (f := fun r : IndiscretePowerReal.{u} ↦ (x, r)) fun _ _ h ↦ congrArg Prod.snd h)

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|IndiscretePowerProd X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(IndiscretePowerProd X) < continuum) := by
  rw [mk_eq, not_lt]
  exact (Cardinal.cantor continuum).le.trans (Cardinal.le_mul_left (Cardinal.mk_ne_zero X))

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `|IndiscretePowerProd X| ≠ 𝔠`. -/
theorem not_card_eq_continuum [Nonempty X] : #(IndiscretePowerProd X) ≠ continuum := by
  rw [mk_eq]
  have hlt : continuum < #X * 2 ^ continuum :=
    (Cardinal.cantor continuum).trans_le (Cardinal.le_mul_left (Cardinal.mk_ne_zero X))
  exact hlt.ne'

omit [TopologicalSpace X] in
/-- `|IndiscretePowerProd X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(IndiscretePowerProd X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  rw [mk_eq]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
  have hne : (2 : Cardinal.{u}) ^ continuum ≠ 0 := (Cardinal.aleph0_pos.trans_le hinf).ne'
  constructor
  · intro h; exact (Cardinal.le_mul_right hne).trans h
  · intro h
    exact (mul_le_mul_of_nonneg_right h (bot_le : (0 : Cardinal.{u}) ≤ 2 ^ continuum)).trans
      (Cardinal.mul_eq_left hinf le_rfl hne).le

/-- If `X` is nonempty, `IndiscretePowerProd X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (IndiscretePowerProd X) :=
  IndiscreteProd.not_hasCountableDispersionSet not_countable_indiscretePowerReal

/-- `IndiscretePowerProd X` is arc connected iff `X` is path connected. -/
theorem injectivelyPathConnectedSpace_iff_pathPreconnectedSpace :
    InjectivelyPathConnectedSpace (IndiscretePowerProd X) ↔ PathPreconnectedSpace X :=
  IndiscreteProd.injectivelyPathConnectedSpace_iff_pathPreconnectedSpace
    (by rw [mk_indiscretePowerReal]; exact (Cardinal.cantor continuum).le)

/-- `IndiscretePowerProd X` is locally arc connected iff `X` is locally path connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace (IndiscretePowerProd X) ↔
      LocallyPathConnectedSpace X :=
  IndiscreteProd.locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace
    (by rw [mk_indiscretePowerReal]; exact (Cardinal.cantor continuum).le)

end IndiscretePowerProd

namespace IndiscreteSuperProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem mk_eq :
    #(IndiscreteSuperProd X) = #X * (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ continuum) := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_indiscreteSuperReal]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `IndiscreteSuperProd X` is not countable. -/
theorem not_countable [Nonempty X] : ¬ Countable (IndiscreteSuperProd X) := by
  intro hc
  obtain ⟨x⟩ := ‹Nonempty X›
  exact not_countable_indiscreteSuperReal (Function.Injective.countable
    (f := fun r : IndiscreteSuperReal.{u} ↦ (x, r)) fun _ _ h ↦ congrArg Prod.snd h)

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|IndiscreteSuperProd X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(IndiscreteSuperProd X) < continuum) := by
  rw [mk_eq, not_lt]
  have hle : continuum ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ continuum) :=
    (Cardinal.cantor continuum).le.trans (Cardinal.cantor ((2 : Cardinal.{u}) ^ continuum)).le
  exact hle.trans (Cardinal.le_mul_left (Cardinal.mk_ne_zero X))

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `|IndiscreteSuperProd X| ≠ 𝔠`. -/
theorem not_card_eq_continuum [Nonempty X] : #(IndiscreteSuperProd X) ≠ continuum := by
  rw [mk_eq]
  have hlt : continuum < #X * (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ continuum) :=
    ((Cardinal.cantor continuum).trans (Cardinal.cantor ((2 : Cardinal.{u}) ^ continuum))).trans_le
      (Cardinal.le_mul_left (Cardinal.mk_ne_zero X))
  exact hlt.ne'

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|IndiscreteSuperProd X| ≤ 2^𝔠)`. -/
theorem not_card_le_two_pow_continuum [Nonempty X] :
    ¬ (#(IndiscreteSuperProd X) ≤ 2 ^ continuum) := by
  rw [mk_eq, not_le]
  exact (Cardinal.cantor (2 ^ continuum)).trans_le (Cardinal.le_mul_left (Cardinal.mk_ne_zero X))

/-- If `X` is nonempty, `IndiscreteSuperProd X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (IndiscreteSuperProd X) :=
  IndiscreteProd.not_hasCountableDispersionSet not_countable_indiscreteSuperReal

/-- `IndiscreteSuperProd X` is arc connected iff `X` is path connected. -/
theorem injectivelyPathConnectedSpace_iff_pathPreconnectedSpace :
    InjectivelyPathConnectedSpace (IndiscreteSuperProd X) ↔ PathPreconnectedSpace X :=
  IndiscreteProd.injectivelyPathConnectedSpace_iff_pathPreconnectedSpace
    (by
      rw [mk_indiscreteSuperReal]
      exact (Cardinal.cantor continuum).le.trans (Cardinal.cantor _).le)

/-- `IndiscreteSuperProd X` is locally arc connected iff `X` is locally path connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace (IndiscreteSuperProd X) ↔
      LocallyPathConnectedSpace X :=
  IndiscreteProd.locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace
    (by
      rw [mk_indiscreteSuperReal]
      exact (Cardinal.cantor continuum).le.trans (Cardinal.cantor _).le)

end IndiscreteSuperProd

/-! ### Generic single-point cardinal blow-up `SinglePointBlowUpBy X I` -/

/-- Replaces a single point of a nonempty space `X` by an indiscrete fibre `I`
(empty if `X` is empty). -/
inductive SinglePointBlowUpBy (X I : Type u) : Type u
  | dup (h : Nonempty X) (i : I) : SinglePointBlowUpBy X I
  | of (x : X) : SinglePointBlowUpBy X I

namespace SinglePointBlowUpBy

variable {X I : Type u}

/-- Retraction collapsing the blown-up fibre back to `Classical.choice h`. -/
noncomputable def retract : SinglePointBlowUpBy X I → X
  | dup h _ => Classical.choice h
  | of x => x

@[simp] theorem retract_of (x : X) : retract (I := I) (of x) = x := rfl
@[simp] theorem retract_dup (h : Nonempty X) (i : I) : retract (dup h i) = Classical.choice h := rfl

theorem of_injective : Function.Injective (of (X := X) (I := I)) := fun _ _ h ↦ of.inj h

theorem retract_surjective : Function.Surjective (retract (X := X) (I := I)) := fun x ↦ ⟨of x, rfl⟩

/-- The topology on `SinglePointBlowUpBy X I` is induced by `retract`. -/
noncomputable instance [TopologicalSpace X] : TopologicalSpace (SinglePointBlowUpBy X I) :=
  TopologicalSpace.induced retract inferInstance

section Topological

variable [TopologicalSpace X]

theorem isInducing_retract : IsInducing (retract (X := X) (I := I)) := ⟨rfl⟩
theorem continuous_retract : Continuous (retract (X := X) (I := I)) := isInducing_retract.continuous

theorem isEmbedding_of : IsEmbedding (of (X := X) (I := I)) where
  eq_induced := by
    change _ = TopologicalSpace.induced of (TopologicalSpace.induced retract _)
    rw [induced_compose]
    exact induced_id.symm
  injective := of_injective

theorem continuous_of : Continuous (of (X := X) (I := I)) := isEmbedding_of.continuous

/-- The Kolmogorov quotient of `SinglePointBlowUpBy X I` is homeomorphic to
`SeparationQuotient X`. -/
noncomputable def separationQuotientEquiv (X I : Type u) [TopologicalSpace X] :
    SeparationQuotient (SinglePointBlowUpBy X I) ≃ₜ SeparationQuotient X where
  toFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ retract) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map continuous_retract)
  invFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ of) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map continuous_of)
  left_inv z := by
    obtain ⟨w, rfl⟩ := SeparationQuotient.surjective_mk z
    cases w with
    | of x => rfl
    | dup h i =>
      exact SeparationQuotient.mk_eq_mk.2
        (isInducing_retract.inseparable_iff.1 (Inseparable.refl _))
  right_inv z := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk z
    rfl
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp continuous_retract)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp continuous_of)

-- All 40 Kolmogorov-invariant properties transfer in one line each.

/-- `SinglePointBlowUpBy X I` is coherent iff `X` is coherent. -/
theorem coherentSpace_iff : CoherentSpace (SinglePointBlowUpBy X I) ↔ CoherentSpace X :=
  (KolmogorovQuotient.coherentSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.coherentSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.coherentSpace_iff)

/-- `SinglePointBlowUpBy X I` is compact iff `X` is compact. -/
theorem compactSpace_iff : CompactSpace (SinglePointBlowUpBy X I) ↔ CompactSpace X :=
  (KolmogorovQuotient.compactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.compactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.compactSpace_iff)

/-- `SinglePointBlowUpBy X I` is completely normal iff `X` is completely normal. -/
theorem completelyNormalSpace_iff :
    CompletelyNormalSpace (SinglePointBlowUpBy X I) ↔ CompletelyNormalSpace X :=
  (KolmogorovQuotient.completelyNormalSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.completelyNormalSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.completelyNormalSpace_iff)

/-- `SinglePointBlowUpBy X I` is completely regular iff `X` is completely regular. -/
theorem completelyRegularSpace_iff :
    CompletelyRegularSpace (SinglePointBlowUpBy X I) ↔ CompletelyRegularSpace X :=
  (KolmogorovQuotient.completelyRegularSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.completelyRegularSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.completelyRegularSpace_iff)

/-- `SinglePointBlowUpBy X I` is preconnected iff `X` is preconnected. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (SinglePointBlowUpBy X I) ↔ PreconnectedSpace X :=
  (KolmogorovQuotient.preconnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.preconnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.preconnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` satisfies the countable chain condition iff `X` does. -/
theorem countableChainCondition_iff :
    (∀ S : Set (Set (SinglePointBlowUpBy X I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  (KolmogorovQuotient.countableChainCondition_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.countableChainCondition_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.countableChainCondition_iff)

/-- `SinglePointBlowUpBy X I` has countable tightness iff `X` does. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (SinglePointBlowUpBy X I) ↔ CountablyTightSpace X :=
  (KolmogorovQuotient.countablyTightSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.countablyTightSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.countablyTightSpace_iff)

/-- `SinglePointBlowUpBy X I` is countably compact iff `X` is countably compact. -/
theorem countablyCompactSpace_iff :
    CountablyCompactSpace (SinglePointBlowUpBy X I) ↔ CountablyCompactSpace X :=
  (KolmogorovQuotient.countablyCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.countablyCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.countablyCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is countably metacompact iff `X` is countably metacompact. -/
theorem countablyMetacompactSpace_iff :
    CountablyMetacompactSpace (SinglePointBlowUpBy X I) ↔ CountablyMetacompactSpace X :=
  (KolmogorovQuotient.countablyMetacompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.countablyMetacompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.countablyMetacompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is countably paracompact iff `X` is countably paracompact. -/
theorem countablyParacompactSpace_iff :
    CountablyParacompactSpace (SinglePointBlowUpBy X I) ↔ CountablyParacompactSpace X :=
  (KolmogorovQuotient.countablyParacompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.countablyParacompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.countablyParacompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is extremally disconnected iff `X` is extremally disconnected. -/
theorem extremallyDisconnected_iff :
    ExtremallyDisconnected (SinglePointBlowUpBy X I) ↔ ExtremallyDisconnected X :=
  (KolmogorovQuotient.extremallyDisconnected_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.extremallyDisconnected_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.extremallyDisconnected_iff)

/-- `SinglePointBlowUpBy X I` is first countable iff `X` is first countable. -/
theorem firstCountableTopology_iff :
    FirstCountableTopology (SinglePointBlowUpBy X I) ↔ FirstCountableTopology X :=
  (KolmogorovQuotient.firstCountableTopology_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.firstCountableTopology_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.firstCountableTopology_iff)

/-- `SinglePointBlowUpBy X I` is Fréchet–Urysohn iff `X` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (SinglePointBlowUpBy X I) ↔ FrechetUrysohnSpace X :=
  (KolmogorovQuotient.frechetUrysohnSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.frechetUrysohnSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.frechetUrysohnSpace_iff)

/-- `SinglePointBlowUpBy X I` is fully T₄ iff `X` is fully T₄. -/
theorem fullyT4Space_iff : FullyT4Space (SinglePointBlowUpBy X I) ↔ FullyT4Space X :=
  (KolmogorovQuotient.fullyT4Space_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.fullyT4Space_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.fullyT4Space_iff)

/-- `SinglePointBlowUpBy X I` is hyperconnected iff `X` is hyperconnected. -/
theorem preirreducibleSpace_iff :
    PreirreducibleSpace (SinglePointBlowUpBy X I) ↔ PreirreducibleSpace X :=
  (KolmogorovQuotient.preirreducibleSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.preirreducibleSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.preirreducibleSpace_iff)

/-- `SinglePointBlowUpBy X I` is Lindelöf iff `X` is Lindelöf. -/
theorem lindelofSpace_iff : LindelofSpace (SinglePointBlowUpBy X I) ↔ LindelofSpace X :=
  (KolmogorovQuotient.lindelofSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.lindelofSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.lindelofSpace_iff)

/-- `SinglePointBlowUpBy X I` is locally compact iff `X` is locally compact. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (SinglePointBlowUpBy X I) ↔ LocallyCompactSpace X :=
  (KolmogorovQuotient.locallyCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.locallyCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.locallyCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is locally connected iff `X` is locally connected. -/
theorem locallyConnectedSpace_iff :
    LocallyConnectedSpace (SinglePointBlowUpBy X I) ↔ LocallyConnectedSpace X :=
  (KolmogorovQuotient.locallyConnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.locallyConnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.locallyConnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` is locally path connected iff `X` is locally path connected. -/
theorem locallyPathConnectedSpace_iff :
    LocallyPathConnectedSpace (SinglePointBlowUpBy X I) ↔ LocallyPathConnectedSpace X :=
  (KolmogorovQuotient.locallyPathConnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.locallyPathConnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.locallyPathConnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` is locally relatively compact iff `X` is. -/
theorem locallyRelativelyCompactSpace_iff :
    LocallyRelativelyCompactSpace (SinglePointBlowUpBy X I) ↔ LocallyRelativelyCompactSpace X :=
  (KolmogorovQuotient.locallyRelativelyCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.locallyRelativelyCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.locallyRelativelyCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is metacompact iff `X` is metacompact. -/
theorem metacompactSpace_iff : MetacompactSpace (SinglePointBlowUpBy X I) ↔ MetacompactSpace X :=
  (KolmogorovQuotient.metacompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.metacompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.metacompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is normal iff `X` is normal. -/
theorem normalSpace_iff : NormalSpace (SinglePointBlowUpBy X I) ↔ NormalSpace X :=
  (KolmogorovQuotient.normalSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.normalSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.normalSpace_iff)

/-- `SinglePointBlowUpBy X I` is paracompact iff `X` is paracompact. -/
theorem paracompactSpace_iff : ParacompactSpace (SinglePointBlowUpBy X I) ↔ ParacompactSpace X :=
  (KolmogorovQuotient.paracompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.paracompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.paracompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is path preconnected iff `X` is path preconnected. -/
theorem pathPreconnectedSpace_iff :
    PathPreconnectedSpace (SinglePointBlowUpBy X I) ↔ PathPreconnectedSpace X :=
  (KolmogorovQuotient.pathPreconnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.pathPreconnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.pathPreconnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` is perfectly normal iff `X` is perfectly normal. -/
theorem perfectlyNormalSpace_iff :
    PerfectlyNormalSpace (SinglePointBlowUpBy X I) ↔ PerfectlyNormalSpace X :=
  (KolmogorovQuotient.perfectlyNormalSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.perfectlyNormalSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.perfectlyNormalSpace_iff)

/-- `SinglePointBlowUpBy X I` is pseudocompact iff `X` is pseudocompact. -/
theorem pseudocompactSpace_iff :
    PseudocompactSpace (SinglePointBlowUpBy X I) ↔ PseudocompactSpace X :=
  (KolmogorovQuotient.pseudocompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.pseudocompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.pseudocompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is regular iff `X` is regular. -/
theorem regularSpace_iff : RegularSpace (SinglePointBlowUpBy X I) ↔ RegularSpace X :=
  (KolmogorovQuotient.regularSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.regularSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.regularSpace_iff)

/-- `SinglePointBlowUpBy X I` is second category iff `X` is second category. -/
theorem not_isMeagre_univ_iff :
    ¬ IsMeagre (Set.univ : Set (SinglePointBlowUpBy X I)) ↔ ¬ IsMeagre (Set.univ : Set X) :=
  (KolmogorovQuotient.not_isMeagre_univ_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.secondCategory_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.not_isMeagre_univ_iff)

/-- `SinglePointBlowUpBy X I` is second countable iff `X` is second countable. -/
theorem secondCountableTopology_iff :
    SecondCountableTopology (SinglePointBlowUpBy X I) ↔ SecondCountableTopology X :=
  (KolmogorovQuotient.secondCountableTopology_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.secondCountableTopology_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.secondCountableTopology_iff)

/-- `SinglePointBlowUpBy X I` is semiregular iff `X` is semiregular. -/
theorem semiregularSpace_iff : SemiregularSpace (SinglePointBlowUpBy X I) ↔ SemiregularSpace X :=
  (KolmogorovQuotient.semiregularSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.semiregularSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.semiregularSpace_iff)

/-- `SinglePointBlowUpBy X I` is separable iff `X` is separable. -/
theorem separableSpace_iff : SeparableSpace (SinglePointBlowUpBy X I) ↔ SeparableSpace X :=
  (KolmogorovQuotient.separableSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.separableSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.separableSpace_iff)

/-- `SinglePointBlowUpBy X I` is sequential iff `X` is sequential. -/
theorem sequentialSpace_iff : SequentialSpace (SinglePointBlowUpBy X I) ↔ SequentialSpace X :=
  (KolmogorovQuotient.sequentialSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.sequentialSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.sequentialSpace_iff)

/-- `SinglePointBlowUpBy X I` is sequentially compact iff `X` is sequentially compact. -/
theorem seqCompactSpace_iff : SeqCompactSpace (SinglePointBlowUpBy X I) ↔ SeqCompactSpace X :=
  (KolmogorovQuotient.seqCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.seqCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.seqCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is σ-compact iff `X` is σ-compact. -/
theorem sigmaCompactSpace_iff :
    SigmaCompactSpace (SinglePointBlowUpBy X I) ↔ SigmaCompactSpace X :=
  (KolmogorovQuotient.sigmaCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.sigmaCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.sigmaCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` has a σ-locally finite base iff `X` does. -/
theorem sigmaLocallyFiniteBase_iff :
    SigmaLocallyFiniteBase (SinglePointBlowUpBy X I) ↔ SigmaLocallyFiniteBase X :=
  (KolmogorovQuotient.sigmaLocallyFiniteBase_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.sigmaLocallyFiniteBase_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.sigmaLocallyFiniteBase_iff)

/-- `SinglePointBlowUpBy X I` is strongly connected iff `X` is strongly connected. -/
theorem stronglyConnectedSpace_iff :
    StronglyConnectedSpace (SinglePointBlowUpBy X I) ↔ StronglyConnectedSpace X :=
  (KolmogorovQuotient.stronglyConnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.stronglyConnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.stronglyConnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` is ultraconnected iff `X` is ultraconnected. -/
theorem ultraconnectedSpace_iff :
    UltraconnectedSpace (SinglePointBlowUpBy X I) ↔ UltraconnectedSpace X :=
  (KolmogorovQuotient.ultraconnectedSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.ultraconnectedSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.ultraconnectedSpace_iff)

/-- `SinglePointBlowUpBy X I` is weakly locally compact iff `X` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (SinglePointBlowUpBy X I) ↔ WeaklyLocallyCompactSpace X :=
  (KolmogorovQuotient.weaklyLocallyCompactSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.weaklyLocallyCompactSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.weaklyLocallyCompactSpace_iff)

/-- `SinglePointBlowUpBy X I` is σ-locally compact iff `X` is. -/
theorem sigmaLocallyCompactSpace_iff :
    (SigmaCompactSpace (SinglePointBlowUpBy X I) ∧
        WeaklyLocallyCompactSpace (SinglePointBlowUpBy X I)) ↔
      (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) :=
  and_congr sigmaCompactSpace_iff weaklyLocallyCompactSpace_iff

/-- `SinglePointBlowUpBy X I` is zero-dimensional iff `X` is zero-dimensional. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (SinglePointBlowUpBy X I) ↔ ZeroDimensionalSpace X :=
  (KolmogorovQuotient.zeroDimensionalSpace_iff (X := SinglePointBlowUpBy X I)).symm.trans
    ((Homeomorph.zeroDimensionalSpace_iff (separationQuotientEquiv X I)).trans
      KolmogorovQuotient.zeroDimensionalSpace_iff)

omit [TopologicalSpace X] in
/-- `SinglePointBlowUpBy X I` is empty iff `X` is empty. -/
theorem isEmpty_iff : IsEmpty (SinglePointBlowUpBy X I) ↔ IsEmpty X :=
  ⟨fun h ↦ ⟨fun x ↦ h.false (of x)⟩,
    fun h ↦ ⟨fun w ↦ match w with
      | of x => h.false x
      | dup hne _ => h.false (Classical.choice hne)⟩⟩

/-- If `X` and `I` are nonempty, `SinglePointBlowUpBy X I` is not `T₀`. -/
theorem not_t0Space [h : Nonempty X] [Nonempty I] : ¬ T0Space (SinglePointBlowUpBy X I) := by
  intro _
  have hinsep : Inseparable (dup h (Classical.arbitrary I)) (of (Classical.choice h)) :=
    isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
  cases hinsep.eq

/-- If `X` and `I` are nonempty, `SinglePointBlowUpBy X I` is not a subsingleton. -/
theorem not_subsingleton [Nonempty X] [Nonempty I] : ¬ Subsingleton (SinglePointBlowUpBy X I) :=
  fun _ ↦ not_t0Space (X := X) (I := I) inferInstance

/-- If `X` is nonempty and `I` is infinite, `SinglePointBlowUpBy X I` is not anticompact. -/
theorem not_anticompactSpace [h : Nonempty X] [Infinite I] :
    ¬ AnticompactSpace (SinglePointBlowUpBy X I) := by
  intro ha
  let F : Set (SinglePointBlowUpBy X I) := range (dup h)
  have hFc : IsCompact F := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hFU
    obtain ⟨i₀⟩ := ‹Infinite I›.nonempty
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hFU ⟨i₀, rfl⟩)
    refine ⟨{k}, fun w hw ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hw
    have hinsep : Inseparable (dup h i₀) (dup h i) :=
      isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
    exact mem_iUnion₂.2 ⟨k, Finset.mem_singleton_self k, (hinsep.mem_open_iff (hUo k)).1 hk⟩
  have hFfin := ha.finite_of_isCompact F hFc
  have hFinf : F.Infinite :=
    Set.infinite_range_of_injective fun _ _ heq ↦ dup.inj heq
  exact hFinf hFfin

/-- `SinglePointBlowUpBy X I` is limit-point compact iff `X` is limit-point compact. -/
theorem limitPointCompact_iff :
    (∀ s : Set (SinglePointBlowUpBy X I), s.Infinite → ∃ w, AccPt w (𝓟 s)) ↔
    (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  constructor
  · intro h s hs
    have hne : Nonempty X := ⟨hs.nonempty.some⟩
    let p₀ := Classical.choice hne
    let s' := s \ {p₀}
    have hs' : s'.Infinite := hs.sdiff (finite_singleton p₀)
    obtain ⟨w, hw⟩ := h (of '' s') (hs'.image of_injective.injOn)
    refine ⟨retract w, ?_⟩
    rw [accPt_iff_nhds] at hw ⊢
    intro U hU
    obtain ⟨z, ⟨hzU, ⟨y, hys', rfl⟩⟩, hzw⟩ :=
      hw (retract ⁻¹' U) (continuous_retract.continuousAt hU)
    refine ⟨y, ⟨hzU, hys'.1⟩, ?_⟩
    intro hyw
    cases w with
    | of x => exact hzw (congrArg of hyw)
    | dup _ _ =>
      have : y = p₀ := hyw
      exact hys'.2 (mem_singleton_iff.2 this)
  · intro h s hs
    by_cases hof : (of ⁻¹' s).Infinite
    · obtain ⟨x, hx⟩ := h (of ⁻¹' s) hof
      refine ⟨of x, ?_⟩
      rw [accPt_iff_nhds] at hx ⊢
      intro U hU
      obtain ⟨y, ⟨hyU, hys⟩, hyx⟩ := hx (of ⁻¹' U) (continuous_of.continuousAt hU)
      exact ⟨of y, ⟨hyU, hys⟩, fun heq ↦ hyx (of_injective heq)⟩
    · -- `of ⁻¹' s` is finite, so `s` has infinitely many `dup` points inseparable from `of p₀`
      have hs_range_fin : (s ∩ range of).Finite :=
        ((Set.not_infinite.1 hof).image of).subset fun w ⟨hws, x, hx⟩ ↦
          ⟨x, by rwa [mem_preimage, hx], hx⟩
      have hdup_inf : (s \ (s ∩ range of)).Infinite := hs.sdiff hs_range_fin
      obtain ⟨w₀, hw₀s, hw₀n⟩ := hdup_inf.nonempty
      cases w₀ with
      | of x => exact False.elim (hw₀n ⟨hw₀s, x, rfl⟩)
      | dup hne i =>
        refine ⟨of (Classical.choice hne), ?_⟩
        rw [accPt_iff_nhds]
        intro U hU
        obtain ⟨O, hOU, hOo, hmem⟩ := mem_nhds_iff.1 hU
        have hinsep :
            Inseparable (of (Classical.choice hne) : SinglePointBlowUpBy X I) (dup hne i) :=
          isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
        exact ⟨dup hne i, ⟨hOU ((hinsep.mem_open_iff hOo).1 hmem), hw₀s⟩, by rintro ⟨⟩⟩

/-- If `X` is nonempty and `I` is infinite, `SinglePointBlowUpBy X I` is not biconnected. -/
theorem not_biconnectedSpace [h : Nonempty X] [Infinite I] :
    ¬ BiconnectedSpace (SinglePointBlowUpBy X I) := by
  intro hb
  have : PreconnectedSpace (SinglePointBlowUpBy X I) := hb.toPreconnectedSpace
  have : PreconnectedSpace X := preconnectedSpace_iff (I := I).1 inferInstance
  obtain ⟨i₀, i₁, hi01⟩ := exists_pair_ne I
  let s : Set (SinglePointBlowUpBy X I) := {dup h i₀, dup h i₁}
  let t : Set (SinglePointBlowUpBy X I) := sᶜ
  have hs_conn : IsPreconnected s := by
    intro U V hUo hVo _ hneU hneV
    have hinsep : Inseparable (dup h i₀) (dup h i₁) :=
      isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
    obtain ⟨p, hp, hpU⟩ := hneU
    obtain ⟨q, hq, hqV⟩ := hneV
    have hp0 : dup h i₀ ∈ U := by
      rcases hp with rfl | rfl
      · exact hpU
      · exact (hinsep.mem_open_iff hUo).2 hpU
    have hq0 : dup h i₀ ∈ V := by
      rcases hq with rfl | rfl
      · exact hqV
      · exact (hinsep.mem_open_iff hVo).2 hqV
    exact ⟨dup h i₀, mem_insert _ _, hp0, hq0⟩
  have ht_conn : IsPreconnected t := by
    -- `t` contains `of '' univ` and every open set in `t` is saturated wrt `retract`
    intro U V hUo hVo hcov hneU hneV
    obtain ⟨U', hU'o, rfl⟩ := isInducing_retract.isOpen_iff.1 hUo
    obtain ⟨V', hV'o, rfl⟩ := isInducing_retract.isOpen_iff.1 hVo
    obtain ⟨a, _, haU⟩ := hneU
    obtain ⟨b, _, hbV⟩ := hneV
    have hof_mem_t : ∀ x : X, of x ∈ t := fun x hx ↦ by
      rcases hx with h1 | h2
      · cases h1
      · rw [mem_singleton_iff] at h2; cases h2
    have hcov' : (Set.univ : Set X) ⊆ U' ∪ V' := fun x _ ↦ hcov (hof_mem_t x)
    obtain ⟨x, _, hxU, hxV⟩ := PreconnectedSpace.isPreconnected_univ U' V' hU'o hV'o hcov'
      ⟨retract a, trivial, haU⟩ ⟨retract b, trivial, hbV⟩
    exact ⟨of x, hof_mem_t x, hxU, hxV⟩
  have hdisj : Disjoint s t := disjoint_compl_right
  have hcov : s ∪ t = Set.univ := union_compl_self s
  have hAc : ({i₀, i₁} : Set I)ᶜ.Infinite := (Set.toFinite _).infinite_compl
  obtain ⟨j₀, hj₀⟩ := hAc.nonempty
  rcases hb.partition_subsingleton s t hs_conn ht_conn hdisj hcov with hss | hss
  · exact hi01 (dup.inj (hss (mem_insert _ _) (mem_insert_of_mem _ rfl)))
  · have hmem1 : of (Classical.choice h) ∈ t := fun hx ↦ by
      rcases hx with h1 | h2
      · cases h1
      · rw [mem_singleton_iff] at h2; cases h2
    have hmem2 : dup h j₀ ∈ t := by
      rintro (h1 | h2)
      · exact hj₀ (Or.inl (dup.inj h1))
      · exact hj₀ (Or.inr (dup.inj h2))
    have heq := hss hmem1 hmem2
    cases heq

/-- If `I` is countable, `SinglePointBlowUpBy X I` has a countable dispersion set iff `X` does. -/
theorem hasCountableDispersionSet_iff [Countable I] :
    HasCountableDispersionSet (SinglePointBlowUpBy X I) ↔ HasCountableDispersionSet X := by
  constructor
  · intro ⟨D, hDc, hDt⟩
    refine ⟨of ⁻¹' D, hDc.preimage of_injective, ?_⟩
    intro s hs hsc
    have hsub : of '' s ⊆ Dᶜ := by
      rintro _ ⟨x, hx, rfl⟩ hxD; exact hs hx hxD
    have hss := hDt (of '' s) hsub (hsc.image _ continuous_of.continuousOn)
    intro a ha b hb
    exact of_injective (hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  · intro ⟨D, hDc, hDt⟩
    by_cases hne : Nonempty X
    · have hdups : (range (dup hne : I → SinglePointBlowUpBy X I)).Countable :=
        Set.countable_range _
      refine ⟨of '' D ∪ range (dup hne), (hDc.image _).union hdups, ?_⟩
      intro s hs hsc
      have hsub : retract '' s ⊆ Dᶜ := by
        rintro _ ⟨w, hw, rfl⟩ hwD
        cases w with
        | of x => exact hs hw (Or.inl ⟨x, hwD, rfl⟩)
        | dup _ i => exact hs hw (Or.inr ⟨i, rfl⟩)
      have hss := hDt (retract '' s) hsub (hsc.image _ continuous_retract.continuousOn)
      intro a ha b hb
      have hreq : retract a = retract b := hss ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      cases a with
      | dup _ i => exact False.elim (hs ha (Or.inr ⟨i, rfl⟩))
      | of xa =>
        cases b with
        | dup _ i => exact False.elim (hs hb (Or.inr ⟨i, rfl⟩))
        | of xb => exact congrArg of hreq
    · have : IsEmpty X := not_nonempty_iff.1 hne
      have : IsEmpty (SinglePointBlowUpBy X I) := isEmpty_iff.2 inferInstance
      infer_instance

/-- If `X` is nonempty and `I` is uncountable, `SinglePointBlowUpBy X I` has no countable
dispersion set. -/
theorem not_hasCountableDispersionSet [h : Nonempty X] (hI : ¬ Countable I) :
    ¬ HasCountableDispersionSet (SinglePointBlowUpBy X I) := by
  intro ⟨D, hDc, hDt⟩
  let S : Set I := (dup h) ⁻¹' D
  have hSc : S.Countable := hDc.preimage fun _ _ heq ↦ dup.inj heq
  have hScompl_inf : Sᶜ.Infinite := fun hfin ↦
    hI (Set.countable_univ_iff.1 (by rw [← union_compl_self S]; exact hSc.union hfin.countable))
  obtain ⟨i₁, hi₁⟩ := hScompl_inf.nonempty
  obtain ⟨i₂, hi₂, hi₂₁⟩ := (hScompl_inf.sdiff (finite_singleton i₁)).nonempty
  let pair : Set (SinglePointBlowUpBy X I) := {dup h i₁, dup h i₂}
  have hpair_sub : pair ⊆ Dᶜ := by
    rintro w (rfl | rfl) hwD
    · exact hi₁ hwD
    · exact hi₂ hwD
  have hpair_conn : IsPreconnected pair := by
    intro U V hUo hVo _ hneU hneV
    have hinsep : Inseparable (dup h i₁) (dup h i₂) :=
      isInducing_retract.inseparable_iff.1 (Inseparable.refl _)
    obtain ⟨p, hp, hpU⟩ := hneU
    obtain ⟨q, hq, hqV⟩ := hneV
    have hp0 : dup h i₁ ∈ U := by
      rcases hp with rfl | rfl
      · exact hpU
      · exact (hinsep.mem_open_iff hUo).2 hpU
    have hq0 : dup h i₁ ∈ V := by
      rcases hq with rfl | rfl
      · exact hqV
      · exact (hinsep.mem_open_iff hVo).2 hqV
    exact ⟨dup h i₁, mem_insert _ _, hp0, hq0⟩
  have heq := hDt pair hpair_sub hpair_conn (mem_insert _ _) (mem_insert_of_mem _ rfl)
  exact hi₂₁ (mem_singleton_iff.2 (dup.inj heq).symm)

omit [TopologicalSpace X] in
/-- Cardinality of `SinglePointBlowUpBy X I` when `X` is nonempty: `#X + #I`. -/
theorem mk_eq_add [h : Nonempty X] : #(SinglePointBlowUpBy X I) = #X + #I := by
  let e : SinglePointBlowUpBy X I ≃ X ⊕ I :=
    { toFun := fun w ↦ match w with | of x => Sum.inl x | dup _ i => Sum.inr i
      invFun := fun s ↦ match s with | Sum.inl x => of x | Sum.inr i => dup h i
      left_inv := fun w ↦ by cases w <;> rfl
      right_inv := fun s ↦ by cases s <;> rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id]

end Topological

end SinglePointBlowUpBy

/-! ### Four concrete single-point cardinal blow-up operators -/

/-- Single-point blow-up by `I_{ℵ₀}`. -/
abbrev SinglePointCountableBlowUp (X : Type u) : Type u := SinglePointBlowUpBy X IndiscreteNat.{u}

/-- Single-point blow-up by `I_𝔠`. -/
abbrev SinglePointContinuumBlowUp (X : Type u) : Type u := SinglePointBlowUpBy X IndiscreteReal.{u}

/-- Single-point blow-up by `I_{2^𝔠}`. -/
abbrev SinglePointPowerBlowUp (X : Type u) : Type u := SinglePointBlowUpBy X IndiscretePowerReal.{u}

/-- Single-point blow-up by `I_{2^(2^𝔠)}`. -/
abbrev SinglePointSuperBlowUp (X : Type u) : Type u := SinglePointBlowUpBy X IndiscreteSuperReal.{u}

namespace SinglePointCountableBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- `SinglePointCountableBlowUp X` is countable iff `X` is countable. -/
theorem countable_iff : Countable (SinglePointCountableBlowUp X) ↔ Countable X := by
  constructor
  · intro _; exact (SinglePointBlowUpBy.of_injective (I := IndiscreteNat)).countable
  · intro _
    by_cases h : Nonempty X
    · have hle : #(SinglePointCountableBlowUp X) ≤ ℵ₀ := by
        rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteNat]
        exact (add_le_add Cardinal.mk_le_aleph0 le_rfl).trans
          (Cardinal.add_eq_left le_rfl le_rfl).le
      exact Cardinal.mk_le_aleph0_iff.1 hle
    · have : IsEmpty X := not_nonempty_iff.1 h
      have : IsEmpty (SinglePointCountableBlowUp X) :=
        SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
      infer_instance

omit [TopologicalSpace X] in
/-- `|SinglePointCountableBlowUp X| < 𝔠` iff `|X| < 𝔠`. -/
theorem card_lt_continuum_iff : #(SinglePointCountableBlowUp X) < continuum ↔ #X < continuum := by
  by_cases h : Nonempty X
  · rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteNat]
    constructor
    · intro hlt; exact lt_of_le_of_lt le_self_add hlt
    · intro hlt
      exact Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointCountableBlowUp X) := SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero]

omit [TopologicalSpace X] in
/-- `|SinglePointCountableBlowUp X| = 𝔠` iff `|X| = 𝔠`. -/
theorem card_eq_continuum_iff : #(SinglePointCountableBlowUp X) = continuum ↔ #X = continuum := by
  by_cases h : Nonempty X
  · rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteNat]
    constructor
    · intro heq
      by_cases hinf : ℵ₀ ≤ #X
      · rwa [Cardinal.add_eq_left hinf hinf] at heq
      · exfalso
        have hlt : #X + ℵ₀ < continuum :=
          Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
            ((lt_of_not_ge hinf).trans Cardinal.aleph0_lt_continuum) Cardinal.aleph0_lt_continuum
        exact hlt.ne heq
    · intro heq
      rw [heq]
      exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointCountableBlowUp X) := SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero]

omit [TopologicalSpace X] in
/-- `|SinglePointCountableBlowUp X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(SinglePointCountableBlowUp X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  by_cases h : Nonempty X
  · rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteNat]
    have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
      Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
    constructor
    · intro hle; exact le_self_add.trans hle
    · intro hle
      exact (add_le_add hle le_rfl).trans (Cardinal.add_eq_left hinf hinf).le
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointCountableBlowUp X) := SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero, zero_le]

end SinglePointCountableBlowUp

namespace SinglePointContinuumBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `SinglePointContinuumBlowUp X` is not countable. -/
theorem not_countable [h : Nonempty X] : ¬ Countable (SinglePointContinuumBlowUp X) := by
  intro hc
  have hle : #(SinglePointContinuumBlowUp X) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteReal] at hle
  exact not_lt_of_ge (le_add_self.trans hle |> fun _ ↦ (le_add_left le_rfl).trans hle)
    Cardinal.aleph0_lt_continuum

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|SinglePointContinuumBlowUp X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(SinglePointContinuumBlowUp X) < continuum) := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteReal, not_lt]
  exact le_add_left le_rfl

omit [TopologicalSpace X] in
/-- If `X` is nonempty and `|X| < 𝔠`, `|SinglePointContinuumBlowUp X| = 𝔠`. -/
theorem card_eq_continuum_of_lt [Nonempty X] (h : #X < continuum) :
    #(SinglePointContinuumBlowUp X) = continuum := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteReal]
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum h.le

omit [TopologicalSpace X] in
/-- If `X` is nonempty and `|X| = 𝔠`, `|SinglePointContinuumBlowUp X| = 𝔠`. -/
theorem card_eq_continuum_of_eq [Nonempty X] (h : #X = continuum) :
    #(SinglePointContinuumBlowUp X) = continuum := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteReal, h]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum le_rfl

omit [TopologicalSpace X] in
/-- `|SinglePointContinuumBlowUp X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(SinglePointContinuumBlowUp X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  by_cases h : Nonempty X
  · rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteReal]
    have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
      Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
    have hcle : continuum ≤ (2 : Cardinal.{u}) ^ continuum := (Cardinal.cantor continuum).le
    constructor
    · intro hle; exact le_self_add.trans hle
    · intro hle; exact (add_le_add hle le_rfl).trans (Cardinal.add_eq_left hinf hcle).le
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointContinuumBlowUp X) :=
      SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero, zero_le]

/-- If `X` is nonempty, `SinglePointContinuumBlowUp X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (SinglePointContinuumBlowUp X) :=
  SinglePointBlowUpBy.not_hasCountableDispersionSet not_countable_indiscreteReal

end SinglePointContinuumBlowUp

namespace SinglePointPowerBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `SinglePointPowerBlowUp X` is not countable. -/
theorem not_countable [Nonempty X] : ¬ Countable (SinglePointPowerBlowUp X) := by
  intro hc
  have hle : #(SinglePointPowerBlowUp X) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscretePowerReal] at hle
  exact not_lt_of_ge ((le_add_left le_rfl).trans hle)
    (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor continuum))

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|SinglePointPowerBlowUp X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(SinglePointPowerBlowUp X) < continuum) := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscretePowerReal, not_lt]
  exact (Cardinal.cantor continuum).le.trans (le_add_left le_rfl)

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `|SinglePointPowerBlowUp X| ≠ 𝔠`. -/
theorem not_card_eq_continuum [Nonempty X] : #(SinglePointPowerBlowUp X) ≠ continuum := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscretePowerReal]
  exact ((Cardinal.cantor continuum).trans_le (le_add_left le_rfl)).ne'

omit [TopologicalSpace X] in
/-- `|SinglePointPowerBlowUp X| ≤ 2^𝔠` iff `|X| ≤ 2^𝔠`. -/
theorem card_le_two_pow_continuum_iff :
    #(SinglePointPowerBlowUp X) ≤ 2 ^ continuum ↔ #X ≤ 2 ^ continuum := by
  by_cases h : Nonempty X
  · rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscretePowerReal]
    have hinf : ℵ₀ ≤ (2 : Cardinal.{u}) ^ continuum :=
      Cardinal.aleph0_le_continuum.trans (Cardinal.cantor continuum).le
    constructor
    · intro hle; exact le_self_add.trans hle
    · intro hle; exact (add_le_add hle le_rfl).trans (Cardinal.add_eq_left hinf le_rfl).le
  · have : IsEmpty X := not_nonempty_iff.1 h
    have : IsEmpty (SinglePointPowerBlowUp X) := SinglePointBlowUpBy.isEmpty_iff.2 inferInstance
    simp only [mk_eq_zero, zero_le]

/-- If `X` is nonempty, `SinglePointPowerBlowUp X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (SinglePointPowerBlowUp X) :=
  SinglePointBlowUpBy.not_hasCountableDispersionSet not_countable_indiscretePowerReal

end SinglePointPowerBlowUp

namespace SinglePointSuperBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `SinglePointSuperBlowUp X` is not countable. -/
theorem not_countable [Nonempty X] : ¬ Countable (SinglePointSuperBlowUp X) := by
  intro hc
  have hle : #(SinglePointSuperBlowUp X) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteSuperReal] at hle
  exact not_lt_of_ge ((le_add_left le_rfl).trans hle)
    ((Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor continuum)).trans (Cardinal.cantor _))

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|SinglePointSuperBlowUp X| < 𝔠)`. -/
theorem not_card_lt_continuum [Nonempty X] : ¬ (#(SinglePointSuperBlowUp X) < continuum) := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteSuperReal, not_lt]
  exact ((Cardinal.cantor continuum).le.trans (Cardinal.cantor _).le).trans (le_add_left le_rfl)

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `|SinglePointSuperBlowUp X| ≠ 𝔠`. -/
theorem not_card_eq_continuum [Nonempty X] : #(SinglePointSuperBlowUp X) ≠ continuum := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteSuperReal]
  exact (((Cardinal.cantor continuum).trans (Cardinal.cantor _)).trans_le (le_add_left le_rfl)).ne'

omit [TopologicalSpace X] in
/-- If `X` is nonempty, `¬ (|SinglePointSuperBlowUp X| ≤ 2^𝔠)`. -/
theorem not_card_le_two_pow_continuum [Nonempty X] :
    ¬ (#(SinglePointSuperBlowUp X) ≤ 2 ^ continuum) := by
  rw [SinglePointBlowUpBy.mk_eq_add, mk_indiscreteSuperReal, not_le]
  exact (Cardinal.cantor (2 ^ continuum)).trans_le (le_add_left le_rfl)

/-- If `X` is nonempty, `SinglePointSuperBlowUp X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet [Nonempty X] :
    ¬ HasCountableDispersionSet (SinglePointSuperBlowUp X) :=
  SinglePointBlowUpBy.not_hasCountableDispersionSet not_countable_indiscreteSuperReal

end SinglePointSuperBlowUp

/-! ### Clause-form corollaries for transfer rules -/

namespace KolmogorovQuotient

variable {X : Type u} [TopologicalSpace X]

/-- Clause form of `t1Space_iff_r0Space`. -/
theorem t1Space_iff_r0Space_clause :
    (R0Space X → T1Space (SeparationQuotient X)) ∧
    (T1Space (SeparationQuotient X) → R0Space X) :=
  ⟨t1Space_iff_r0Space.2, t1Space_iff_r0Space.1⟩

/-- Clause form of `t2Space_iff_r1Space`. -/
theorem t2Space_iff_r1Space_clause :
    (R1Space X → T2Space (SeparationQuotient X)) ∧
    (T2Space (SeparationQuotient X) → R1Space X) :=
  ⟨t2Space_iff_r1Space.2, t2Space_iff_r1Space.1⟩

/-- Clause form of `not_countable_of_hasCountableDispersionSet`. -/
theorem not_countable_of_hasCountableDispersionSet_clause :
    HasCountableDispersionSet X → Countable (SeparationQuotient X) → Countable X :=
  fun _ hq ↦ by_contra fun hnc ↦ not_countable_of_hasCountableDispersionSet hnc hq

/-- Clause form of `card_lt_continuum_iff_of_hasCountableDispersionSet`. -/
theorem card_lt_continuum_iff_of_hasCountableDispersionSet_clause :
    (HasCountableDispersionSet X → #X < continuum →
      Countable X ∨ #(SeparationQuotient X) < continuum) ∧
    (HasCountableDispersionSet X → #(SeparationQuotient X) < continuum →
      Countable X ∨ #X < continuum) :=
  ⟨fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_lt_continuum_iff_of_hasCountableDispersionSet hnc).2 h,
   fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_lt_continuum_iff_of_hasCountableDispersionSet hnc).1 h⟩

/-- Clause form of `card_eq_continuum_iff_of_hasCountableDispersionSet`. -/
theorem card_eq_continuum_iff_of_hasCountableDispersionSet_clause :
    (HasCountableDispersionSet X → #X = continuum →
      Countable X ∨ #(SeparationQuotient X) = continuum) ∧
    (HasCountableDispersionSet X → #(SeparationQuotient X) = continuum →
      Countable X ∨ #X = continuum) :=
  ⟨fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_eq_continuum_iff_of_hasCountableDispersionSet hnc).2 h,
   fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_eq_continuum_iff_of_hasCountableDispersionSet hnc).1 h⟩

/-- Clause form of `card_le_two_pow_continuum_iff_of_hasCountableDispersionSet`. -/
theorem card_le_two_pow_continuum_iff_of_hasCountableDispersionSet_clause :
    (HasCountableDispersionSet X → #X ≤ 2 ^ continuum →
      Countable X ∨ #(SeparationQuotient X) ≤ 2 ^ continuum) ∧
    (HasCountableDispersionSet X → #(SeparationQuotient X) ≤ 2 ^ continuum →
      Countable X ∨ #X ≤ 2 ^ continuum) :=
  ⟨fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_le_two_pow_continuum_iff_of_hasCountableDispersionSet hnc).2 h,
   fun _ h ↦ (em (Countable X)).imp_right fun hnc ↦
      (card_le_two_pow_continuum_iff_of_hasCountableDispersionSet hnc).1 h⟩

/-- If `|X| = 𝔠`, then `|SeparationQuotient X| < 𝔠` or `|SeparationQuotient X| = 𝔠`. -/
theorem card_le_continuum_of_eq_clause :
    #X = continuum →
      #(SeparationQuotient X) < continuum ∨ #(SeparationQuotient X) = continuum := by
  intro h
  have hle : #(SeparationQuotient X) ≤ continuum :=
    (Cardinal.mk_le_of_surjective SeparationQuotient.surjective_mk).trans h.le
  exact lt_or_eq_of_le hle

end KolmogorovQuotient

namespace IndiscreteProd

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I]

/-- Clause form of `not_t0Space`. -/
theorem not_t0Space_clause [Nontrivial I] : T0Space (X × I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_t0Space (X := X) (I := I) h

/-- Clause form of `not_anticompactSpace`. -/
theorem not_anticompactSpace_clause [Infinite I] : AnticompactSpace (X × I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_anticompactSpace (X := X) (I := I) h

/-- Clause form of `not_biconnectedSpace`. -/
theorem not_biconnectedSpace_clause [Nonempty I] [Infinite I] :
    BiconnectedSpace (X × I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_biconnectedSpace (X := X) (I := I) h

/-- Clause form of `hasCountableDispersionSet_iff_countable`. -/
theorem hasCountableDispersionSet_iff_countable_clause [Countable I] [Nontrivial I] :
    (Countable X → HasCountableDispersionSet (X × I)) ∧
    (HasCountableDispersionSet (X × I) → Countable X) :=
  ⟨(hasCountableDispersionSet_iff_countable (X := X) (I := I)).2,
   (hasCountableDispersionSet_iff_countable (X := X) (I := I)).1⟩

end IndiscreteProd

namespace IndiscreteContinuumProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (IndiscreteContinuumProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(IndiscreteContinuumProd X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `card_eq_continuum_of_lt`. -/
theorem card_eq_continuum_of_lt_clause :
    #X < continuum → IsEmpty X ∨ #(IndiscreteContinuumProd X) = continuum :=
  fun h ↦ (em (IsEmpty X)).imp_right fun hne ↦ by
    have : Nonempty X := not_isEmpty_iff.1 hne
    exact card_eq_continuum_of_lt h

omit [TopologicalSpace X] in
/-- Clause form of `card_eq_continuum_of_eq`. -/
theorem card_eq_continuum_of_eq_clause :
    #X = continuum → IsEmpty X ∨ #(IndiscreteContinuumProd X) = continuum :=
  fun h ↦ (em (IsEmpty X)).imp_right fun hne ↦ by
    have : Nonempty X := not_isEmpty_iff.1 hne
    exact card_eq_continuum_of_eq h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (IndiscreteContinuumProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

/-- Clause form of `injectivelyPathConnectedSpace_iff_pathPreconnectedSpace`. -/
theorem arc_iff_path_clause :
    (PathPreconnectedSpace X → InjectivelyPathConnectedSpace (IndiscreteContinuumProd X)) ∧
    (InjectivelyPathConnectedSpace (IndiscreteContinuumProd X) → PathPreconnectedSpace X) :=
  ⟨injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.2,
   injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.1⟩

/-- Clause form of `locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace`. -/
theorem locallyArc_iff_locallyPath_clause :
    (LocallyPathConnectedSpace X →
      LocallyInjectivelyPathConnectedSpace (IndiscreteContinuumProd X)) ∧
    (LocallyInjectivelyPathConnectedSpace (IndiscreteContinuumProd X) →
      LocallyPathConnectedSpace X) :=
  ⟨locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.2,
   locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.1⟩

end IndiscreteContinuumProd

namespace IndiscretePowerProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (IndiscretePowerProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(IndiscretePowerProd X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_eq_continuum`. -/
theorem not_card_eq_continuum_clause : #(IndiscretePowerProd X) = continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_eq_continuum h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (IndiscretePowerProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

/-- Clause form of `injectivelyPathConnectedSpace_iff_pathPreconnectedSpace`. -/
theorem arc_iff_path_clause :
    (PathPreconnectedSpace X → InjectivelyPathConnectedSpace (IndiscretePowerProd X)) ∧
    (InjectivelyPathConnectedSpace (IndiscretePowerProd X) → PathPreconnectedSpace X) :=
  ⟨injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.2,
   injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.1⟩

/-- Clause form of `locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace`. -/
theorem locallyArc_iff_locallyPath_clause :
    (LocallyPathConnectedSpace X →
      LocallyInjectivelyPathConnectedSpace (IndiscretePowerProd X)) ∧
    (LocallyInjectivelyPathConnectedSpace (IndiscretePowerProd X) →
      LocallyPathConnectedSpace X) :=
  ⟨locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.2,
   locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.1⟩

end IndiscretePowerProd

namespace IndiscreteSuperProd

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (IndiscreteSuperProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(IndiscreteSuperProd X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_eq_continuum`. -/
theorem not_card_eq_continuum_clause : #(IndiscreteSuperProd X) = continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_eq_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_le_two_pow_continuum`. -/
theorem not_card_le_two_pow_continuum_clause :
    #(IndiscreteSuperProd X) ≤ 2 ^ continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_le_two_pow_continuum h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (IndiscreteSuperProd X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

/-- Clause form of `injectivelyPathConnectedSpace_iff_pathPreconnectedSpace`. -/
theorem arc_iff_path_clause :
    (PathPreconnectedSpace X → InjectivelyPathConnectedSpace (IndiscreteSuperProd X)) ∧
    (InjectivelyPathConnectedSpace (IndiscreteSuperProd X) → PathPreconnectedSpace X) :=
  ⟨injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.2,
   injectivelyPathConnectedSpace_iff_pathPreconnectedSpace.1⟩

/-- Clause form of `locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace`. -/
theorem locallyArc_iff_locallyPath_clause :
    (LocallyPathConnectedSpace X →
      LocallyInjectivelyPathConnectedSpace (IndiscreteSuperProd X)) ∧
    (LocallyInjectivelyPathConnectedSpace (IndiscreteSuperProd X) →
      LocallyPathConnectedSpace X) :=
  ⟨locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.2,
   locallyInjectivelyPathConnectedSpace_iff_locallyPathConnectedSpace.1⟩

end IndiscreteSuperProd

namespace SinglePointBlowUpBy

variable {X I : Type u} [TopologicalSpace X]

/-- Clause form of `not_t0Space`. -/
theorem not_t0Space_clause [Nonempty I] : T0Space (SinglePointBlowUpBy X I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_t0Space (X := X) (I := I) h

/-- Clause form of `not_anticompactSpace`. -/
theorem not_anticompactSpace_clause [Infinite I] :
    AnticompactSpace (SinglePointBlowUpBy X I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_anticompactSpace (X := X) (I := I) h

/-- Clause form of `not_biconnectedSpace`. -/
theorem not_biconnectedSpace_clause [Infinite I] :
    BiconnectedSpace (SinglePointBlowUpBy X I) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_biconnectedSpace (X := X) (I := I) h

end SinglePointBlowUpBy

namespace SinglePointContinuumBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (SinglePointContinuumBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(SinglePointContinuumBlowUp X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `card_eq_continuum_of_lt`. -/
theorem card_eq_continuum_of_lt_clause :
    #X < continuum → IsEmpty X ∨ #(SinglePointContinuumBlowUp X) = continuum :=
  fun h ↦ (em (IsEmpty X)).imp_right fun hne ↦ by
    have : Nonempty X := not_isEmpty_iff.1 hne
    exact card_eq_continuum_of_lt h

omit [TopologicalSpace X] in
/-- Clause form of `card_eq_continuum_of_eq`. -/
theorem card_eq_continuum_of_eq_clause :
    #X = continuum → IsEmpty X ∨ #(SinglePointContinuumBlowUp X) = continuum :=
  fun h ↦ (em (IsEmpty X)).imp_right fun hne ↦ by
    have : Nonempty X := not_isEmpty_iff.1 hne
    exact card_eq_continuum_of_eq h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (SinglePointContinuumBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

end SinglePointContinuumBlowUp

namespace SinglePointPowerBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (SinglePointPowerBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(SinglePointPowerBlowUp X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_eq_continuum`. -/
theorem not_card_eq_continuum_clause : #(SinglePointPowerBlowUp X) = continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_eq_continuum h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (SinglePointPowerBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

end SinglePointPowerBlowUp

namespace SinglePointSuperBlowUp

variable {X : Type u} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Clause form of `not_countable`. -/
theorem not_countable_clause : Countable (SinglePointSuperBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_countable h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_lt_continuum`. -/
theorem not_card_lt_continuum_clause : #(SinglePointSuperBlowUp X) < continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_lt_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_eq_continuum`. -/
theorem not_card_eq_continuum_clause : #(SinglePointSuperBlowUp X) = continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_eq_continuum h

omit [TopologicalSpace X] in
/-- Clause form of `not_card_le_two_pow_continuum`. -/
theorem not_card_le_two_pow_continuum_clause :
    #(SinglePointSuperBlowUp X) ≤ 2 ^ continuum → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_card_le_two_pow_continuum h

/-- Clause form of `not_hasCountableDispersionSet`. -/
theorem not_hasCountableDispersionSet_clause :
    HasCountableDispersionSet (SinglePointSuperBlowUp X) → IsEmpty X :=
  fun h ↦ not_nonempty_iff.1 fun _ ↦ not_hasCountableDispersionSet h

end SinglePointSuperBlowUp

end TopologyByExample
