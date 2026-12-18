/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableCompactHausdorff
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.ScatteredZeroDimensional
public import TopologyByExample.Theorems.SmallPropertySets

/-!
# Zero-dimensional and scattered space characterisations

This file proves three classical topological characterisations and structural theorems:

* **Alexandroff–Urysohn (1928) characterisation of `(ℕ → Bool) × ℚ`**:
  `nonempty_homeomorph_cantorSet_prod_rat_of_nowhereCountable` and
  `alexandroff_urysohn_cantorSet_prod_rat` show that every nonempty `σ`-compact, nowhere locally
  compact, zero-dimensional, second-countable `T₁` space whose nonempty open sets are uncountable
  (in particular, every uncountable homogeneous such space) is homeomorphic to `(ℕ → Bool) × ℚ`.
* **Scattered locally compact second-countable Hausdorff spaces**:
  `ordinalTopologySpace_of_scattered_locallyCompact_secondCountable_t2` shows that every scattered,
  locally compact, second-countable Hausdorff space admits a compatible well-order topology
  (`OrdinalTopologySpace`).
* **Scattered locally compact metrizable spaces**:
  `locallyCountableSpace_of_scattered_locallyCompact_metrizable` shows that every scattered,
  locally compact, metrizable space is locally countable, alongside ultranormality, strong
  zero-dimensionality, and zero covering dimension for all scattered metrizable spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Metric Function

namespace TopologyByExample.Characterisations

universe u v

/-! ### Scattered locally compact metrizable spaces -/

section ScatteredMetrizable

variable {X : Type u} [TopologicalSpace X]

/-- Every scattered, locally compact, metrizable space is locally countable: each compact
neighbourhood is compact and metrizable, hence second-countable, and scattered, hence countable. -/
theorem locallyCountableSpace_of_scattered_locallyCompact_metrizable
    [ScatteredSpace X] [LocallyCompactSpace X] [MetrizableSpace X] :
    LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨K, hKcmp, hKnhds⟩ := exists_compact_mem_nhds x
  have _ : CompactSpace K := isCompact_iff_compactSpace.mp hKcmp
  have _ : SecondCountableTopology K := by
    let _ := TopologicalSpace.metrizableSpaceMetric K
    exact inferInstance
  have _ : ScatteredSpace K :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  have _ : Countable K := PolishSpaces.scattered_secondCountable_countable
  exact ⟨K, hKnhds, countable_coe_iff.mp inferInstance⟩

/-- Every scattered metrizable space is ultranormal. -/
theorem ultranormalSpace_of_scattered_metrizable
    [ScatteredSpace X] [MetrizableSpace X] : UltranormalSpace X := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨D, hD, hcover⟩ := exists_closed_discrete_cover_of_scatteredSpace (X := X)
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  obtain ⟨U, hU, hAU, hUB⟩ :=
    exists_isClopen_separator_of_closed_discrete_cover D hD hcover hA hB hAB
  exact ⟨U, hU, hAU, hUB.subset_compl_left⟩

/-- Every scattered metrizable space is strongly zero-dimensional. -/
theorem stronglyZeroDimensionalSpace_of_scattered_metrizable
    [ScatteredSpace X] [MetrizableSpace X] : StronglyZeroDimensionalSpace X := by
  have _ : UltranormalSpace X := ultranormalSpace_of_scattered_metrizable
  exact strong_of_ultranormal

/-- Every ultranormal space has covering dimension `0`. -/
theorem coveringDimLe_zero_of_ultranormal [UltranormalSpace X] : CoveringDimLe X 0 := by
  classical
  intro m
  induction m with
  | zero =>
    intro U hUo hUcov
    refine ⟨U, hUo, fun _ ↦ Subset.rfl, hUcov, fun x ↦ ?_⟩
    exact (ncard_le_ncard (subset_univ _) (toFinite _)).trans (by simp)
  | succ m ih =>
    intro U hUo hUcov
    rcases m with _ | m
    · refine ⟨U, hUo, fun _ ↦ Subset.rfl, hUcov, fun x ↦ ?_⟩
      exact (ncard_le_ncard (subset_univ _) (toFinite _)).trans (by simp)
    · let A : Set X := (⋃ i : Fin (m + 1), U i.succ)ᶜ
      have hAc : IsClosed A := (isOpen_iUnion fun i : Fin (m + 1) ↦ hUo i.succ).isClosed_compl
      have hBc : IsClosed (U 0)ᶜ := (hUo 0).isClosed_compl
      have hAB : Disjoint A (U 0)ᶜ := by
        refine Set.disjoint_left.2 fun x hxA hx0 ↦ ?_
        have hxu : x ∈ ⋃ j : Fin (m + 2), U j := hUcov.symm ▸ mem_univ x
        obtain ⟨j, hj⟩ := mem_iUnion.1 hxu
        refine Fin.cases (fun h0 ↦ hx0 h0) (fun i hi ↦ hxA (mem_iUnion.2 ⟨i, hi⟩)) j hj
      obtain ⟨C, hCcl, hAC, hBC⟩ := UltranormalSpace.out A (U 0)ᶜ hAc hBc hAB
      have hCU0 : C ⊆ U 0 := fun x hxC ↦ by_contra fun hx0 ↦ hBC hx0 hxC
      let U' : Fin (m + 1) → Set X := fun i ↦ U i.succ ∪ C
      have hU'o : ∀ i, IsOpen (U' i) := fun i ↦ (hUo i.succ).union hCcl.isOpen
      have hU'cov : (⋃ i, U' i) = univ := by
        ext x
        simp only [mem_iUnion, mem_univ, iff_true, U', mem_union]
        by_cases hxC : x ∈ C
        · exact ⟨0, Or.inr hxC⟩
        · have hxnotA : x ∉ A := fun h ↦ hxC (hAC h)
          simp only [A, mem_compl_iff, not_not, mem_iUnion] at hxnotA
          obtain ⟨i, hi⟩ := hxnotA
          exact ⟨i, Or.inl hi⟩
      obtain ⟨V', hV'o, hV'sub, hV'cov, hV'ord⟩ := ih U' hU'o hU'cov
      let V : Fin (m + 2) → Set X := Fin.cons C (fun i ↦ V' i ∩ Cᶜ)
      refine ⟨V, fun j ↦ Fin.cases hCcl.isOpen
          (fun i ↦ (hV'o i).inter hCcl.isClosed.isOpen_compl) j,
        fun j ↦ ?_, ?_, fun x ↦ ?_⟩
      · refine Fin.cases hCU0 (fun i x hx ↦ ?_) j
        rcases hV'sub i hx.1 with hxU | hxC
        · exact hxU
        · exact (hx.2 hxC).elim
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hxC : x ∈ C
        · exact ⟨0, hxC⟩
        · have hx' : x ∈ ⋃ i, V' i := hV'cov.symm ▸ mem_univ x
          obtain ⟨i, hi⟩ := mem_iUnion.1 hx'
          exact ⟨i.succ, hi, hxC⟩
      · by_cases hxC : x ∈ C
        · have hsub : {j : Fin (m + 2) | x ∈ V j} ⊆ {0} := by
            intro j hj
            refine Fin.cases (fun _ ↦ rfl) (fun i hi ↦ (hi.2 hxC).elim) j hj
          exact (ncard_le_ncard hsub (finite_singleton _)).trans (by simp)
        · have hsub : {j : Fin (m + 2) | x ∈ V j} ⊆ Fin.succ '' {i : Fin (m + 1) | x ∈ V' i} := by
            intro j hj
            refine Fin.cases (fun h0 ↦ (hxC h0).elim) (fun i hi ↦ ⟨i, hi.1, rfl⟩) j hj
          exact (ncard_le_ncard hsub (toFinite _)).trans
            ((ncard_image_le (toFinite _)).trans (hV'ord x))

/-- Every ultranormal space has covering dimension at most one. -/
theorem dimAtMostOneSpace_of_ultranormal [UltranormalSpace X] : DimAtMostOneSpace X :=
  ⟨(coveringDimLe_zero_of_ultranormal (X := X)).mono (Nat.zero_le 1)⟩

/-- Every scattered metrizable space has covering dimension at most one. -/
theorem dimAtMostOneSpace_of_scattered_metrizable
    [ScatteredSpace X] [MetrizableSpace X] : DimAtMostOneSpace X := by
  have _ : UltranormalSpace X := ultranormalSpace_of_scattered_metrizable
  exact dimAtMostOneSpace_of_ultranormal

/-- Every scattered metrizable space is finite-dimensional. -/
theorem finiteDimensionalSpace_of_scattered_metrizable
    [ScatteredSpace X] [MetrizableSpace X] : FiniteDimensionalSpace X := by
  have _ : DimAtMostOneSpace X := dimAtMostOneSpace_of_scattered_metrizable
  exact PolishSpaces.dimAtMostOne_finiteDimensional

end ScatteredMetrizable

/-! ### Scattered locally compact second-countable Hausdorff spaces are ordinal spaces -/

section ScatteredLocallyCompactOrdinal

variable {X : Type u} [TopologicalSpace X]

/-- Lexicographic strict order on a sigma type over a linear order with linearly ordered fibres. -/
private def sigmaLexLt {I : Type*} [LinearOrder I] {E : I → Type u}
    [∀ i, LinearOrder (E i)] (a b : Σ i : I, E i) : Prop :=
  a.1 < b.1 ∨ ∃ h : a.1 = b.1, h ▸ a.2 < b.2

/-- Lexicographic linear order on a sigma type. -/
@[instance_reducible]
private noncomputable def sigmaLexLinearOrder {I : Type*} [LinearOrder I] {E : I → Type u}
    [∀ i, LinearOrder (E i)] : LinearOrder (Σ i : I, E i) := by
  classical
  let lt : (Σ i : I, E i) → (Σ i : I, E i) → Prop := sigmaLexLt
  have hlt_irrefl : ∀ a, ¬lt a a := fun a h ↦ by
    rcases h with h1 | ⟨_, h2⟩
    · exact lt_irrefl _ h1
    · exact lt_irrefl _ h2
  have hlt_trans : ∀ a b c, lt a b → lt b c → lt a c := fun ⟨i, x⟩ ⟨j, y⟩ ⟨k, z⟩ h1 h2 ↦ by
    rcases h1 with hij | ⟨hij, hxy⟩
    · rcases h2 with hjk | ⟨hjk, _⟩
      · exact Or.inl (hij.trans hjk)
      · dsimp only at hjk; subst hjk; exact Or.inl hij
    · dsimp only at hij; subst hij
      rcases h2 with hjk | ⟨hjk, hyz⟩
      · exact Or.inl hjk
      · dsimp only at hjk; subst hjk; exact Or.inr ⟨rfl, hxy.trans hyz⟩
  have hlt_tri : ∀ a b, lt a b ∨ a = b ∨ lt b a := fun ⟨i, x⟩ ⟨j, y⟩ ↦ by
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact Or.inl (Or.inl hij)
    · rcases lt_trichotomy x y with hxy | rfl | hyx
      · exact Or.inl (Or.inr ⟨rfl, hxy⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inr ⟨rfl, hyx⟩))
    · exact Or.inr (Or.inr (Or.inl hji))
  exact
    { le := fun a b ↦ a = b ∨ lt a b
      lt := lt
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun a b c hab hbc ↦ by
        rcases hab with rfl | hab
        · exact hbc
        · rcases hbc with rfl | hbc
          · exact Or.inr hab
          · exact Or.inr (hlt_trans a b c hab hbc)
      lt_iff_le_not_ge := fun a b ↦ by
        refine ⟨fun h ↦ ⟨Or.inr h, ?_⟩, fun ⟨h1, h2⟩ ↦ ?_⟩
        · rintro (rfl | hba)
          · exact hlt_irrefl _ h
          · exact hlt_irrefl a (hlt_trans a b a h hba)
        · rcases h1 with rfl | h
          · exact (h2 (Or.inl rfl)).elim
          · exact h
      le_antisymm := fun a b hab hba ↦ by
        rcases hab with rfl | hab
        · rfl
        · rcases hba with rfl | hba
          · rfl
          · exact (hlt_irrefl a (hlt_trans a b a hab hba)).elim
      le_total := fun a b ↦ by
        rcases hlt_tri a b with h | rfl | h
        · exact Or.inl (Or.inr h)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inr (Or.inr h)
      toDecidableLE := Classical.decRel _
      toDecidableEq := Classical.decEq _
      toDecidableLT := Classical.decRel _ }

/-- Well-foundedness of the lexicographic order on a sigma type with well-founded base and
fibres. -/
private theorem sigmaLex_wellFoundedLT {I : Type*} [LinearOrder I] [WellFoundedLT I]
    {E : I → Type u} [∀ i, LinearOrder (E i)] [∀ i, WellFoundedLT (E i)] :
    @WellFoundedLT (Σ i : I, E i) (sigmaLexLinearOrder.toLT) := by
  have hwfI : WellFounded (· < · : I → I → Prop) := wellFounded_lt
  have hwfE : ∀ i : I, WellFounded (· < · : E i → E i → Prop) := fun i ↦ wellFounded_lt
  have hwf : WellFounded (sigmaLexLinearOrder (I := I) (E := E)).toLT.lt := by
    refine WellFounded.intro fun ⟨i, x⟩ ↦ ?_
    induction i using hwfI.induction with
    | h i ihI =>
      induction x using (hwfE i).induction with
      | h x ihE =>
        refine Acc.intro (⟨i, x⟩ : Σ k : I, E k) fun ⟨j, y⟩ hlt ↦ ?_
        rcases hlt with hji | ⟨hji, hyx⟩
        · exact ihI j hji y
        · dsimp only at hji; subst hji; exact ihE y hyx
  exact hwf

/-- If `I ⊆ ℕ` and each `E i` is a nonempty compact well-ordered space (`OrdinalTopologySpace`),
then the disjoint sum `Σ i : I, E i` is an ordinal space. -/
private theorem ordinalTopologySpace_sigma_sub_nat {P : ℕ → Prop}
    {E : {n : ℕ // P n} → Type u} [∀ i, TopologicalSpace (E i)]
    [∀ i, CompactSpace (E i)] [∀ i, Nonempty (E i)] [∀ i, OrdinalTopologySpace (E i)] :
    OrdinalTopologySpace (Σ i : {n : ℕ // P n}, E i) := by
  classical
  let I := {n : ℕ // P n}
  have hord : ∀ i : I, ∃ _ : LinearOrder (E i), WellFoundedLT (E i) ∧ OrderTopology (E i) :=
    fun i ↦ OrdinalTopologySpace.out
  let _ : ∀ i : I, LinearOrder (E i) := fun i ↦ (hord i).choose
  have hwfE : ∀ i : I, WellFoundedLT (E i) := fun i ↦ (hord i).choose_spec.1
  have hotE : ∀ i : I, OrderTopology (E i) := fun i ↦ (hord i).choose_spec.2
  have hminE : ∀ i : I, ∃ b : E i, ∀ x : E i, b ≤ x := fun i ↦ by
    obtain ⟨b, -, hb⟩ := (@wellFounded_lt (E i) _ (hwfE i)).has_min univ univ_nonempty
    exact ⟨b, fun x ↦ not_lt.1 (hb x trivial)⟩
  have hmaxE : ∀ i : I, ∃ t : E i, ∀ x : E i, x ≤ t := fun i ↦ by
    have _ : OrderTopology (E i) := hotE i
    obtain ⟨t, -, ht⟩ :=
      (isCompact_univ : IsCompact (univ : Set (E i))).exists_isMaxOn
        (f := id) univ_nonempty continuousOn_id
    exact ⟨t, fun x ↦ ht trivial⟩
  let botE : ∀ i : I, E i := fun i ↦ (hminE i).choose
  let topE : ∀ i : I, E i := fun i ↦ (hmaxE i).choose
  have hbotE : ∀ i x, botE i ≤ x := fun i ↦ (hminE i).choose_spec
  have htopE : ∀ i x, x ≤ topE i := fun i ↦ (hmaxE i).choose_spec
  let oZ : LinearOrder (Σ i : I, E i) := sigmaLexLinearOrder
  have hwfZ : @WellFoundedLT (Σ i : I, E i) oZ.toLT := sigmaLex_wellFoundedLT
  refine ⟨oZ, hwfZ, @OrderTopology.mk _ _ oZ.toPreorder ?_⟩
  let τord : TopologicalSpace (Σ i : I, E i) := @Preorder.topology (Σ i : I, E i) oZ.toPreorder
  have hord_Iio : ∀ z : Σ i : I, E i, IsOpen[τord] (@Iio _ oZ.toPreorder z) :=
    fun z ↦ TopologicalSpace.isOpen_generateFrom_of_mem ⟨z, Or.inr rfl⟩
  have hord_Ioi : ∀ z : Σ i : I, E i, IsOpen[τord] (@Ioi _ oZ.toPreorder z) :=
    fun z ↦ TopologicalSpace.isOpen_generateFrom_of_mem ⟨z, Or.inl rfl⟩
  refine le_antisymm ?_ ?_
  · refine le_generateFrom fun s hs ↦ ?_
    rw [isOpen_sigma_iff]
    intro i
    rcases hs with ⟨⟨j, y⟩, rfl | rfl⟩
    · rcases lt_trichotomy i j with hij | rfl | hji
      · have heq : Sigma.mk i ⁻¹' (@Ioi _ oZ.toPreorder (⟨j, y⟩ : Σ k : I, E k)) = ∅ := by
          ext x
          simp only [mem_preimage, mem_Ioi, mem_empty_iff_false, iff_false]
          rintro (h | ⟨h, _⟩)
          · exact (lt_asymm hij h).elim
          · exact (ne_of_lt hij h.symm).elim
        rw [heq]; exact isOpen_empty
      · have heq : Sigma.mk i ⁻¹' (@Ioi _ oZ.toPreorder (⟨i, y⟩ : Σ k : I, E k)) = Ioi y := by
          ext x
          simp only [mem_preimage, mem_Ioi]
          refine ⟨?_, fun h ↦ Or.inr ⟨rfl, h⟩⟩
          rintro (h | ⟨_, h⟩)
          · exact (lt_irrefl i h).elim
          · exact h
        rw [heq]
        have _ : OrderTopology (E i) := hotE i
        exact isOpen_Ioi
      · have heq : Sigma.mk i ⁻¹' (@Ioi _ oZ.toPreorder (⟨j, y⟩ : Σ k : I, E k)) = univ := by
          ext x; simp only [mem_preimage, mem_Ioi, mem_univ, iff_true]; exact Or.inl hji
        rw [heq]; exact isOpen_univ
    · rcases lt_trichotomy i j with hij | rfl | hji
      · have heq : Sigma.mk i ⁻¹' (@Iio _ oZ.toPreorder (⟨j, y⟩ : Σ k : I, E k)) = univ := by
          ext x; simp only [mem_preimage, mem_Iio, mem_univ, iff_true]; exact Or.inl hij
        rw [heq]; exact isOpen_univ
      · have heq : Sigma.mk i ⁻¹' (@Iio _ oZ.toPreorder (⟨i, y⟩ : Σ k : I, E k)) = Iio y := by
          ext x
          simp only [mem_preimage, mem_Iio]
          refine ⟨?_, fun h ↦ Or.inr ⟨rfl, h⟩⟩
          rintro (h | ⟨_, h⟩)
          · exact (lt_irrefl i h).elim
          · exact h
        rw [heq]
        have _ : OrderTopology (E i) := hotE i
        exact isOpen_Iio
      · have heq : Sigma.mk i ⁻¹' (@Iio _ oZ.toPreorder (⟨j, y⟩ : Σ k : I, E k)) = ∅ := by
          ext x
          simp only [mem_preimage, mem_Iio, mem_empty_iff_false, iff_false]
          rintro (h | ⟨h, _⟩)
          · exact (lt_asymm hji h).elim
          · exact (ne_of_gt hji h).elim
        rw [heq]; exact isOpen_empty
  · have hslice_open : ∀ i : I, IsOpen[τord] (range (Sigma.mk i : E i → Σ k : I, E k)) := by
      intro i
      have hle_open : IsOpen[τord] {z : Σ k : I, E k | z.1 ≤ i} := by
        by_cases hex : ∃ j : I, i < j
        · obtain ⟨j₀, hj₀, hmin⟩ := wellFounded_lt.has_min {j : I | i < j} hex
          have heq : {z : Σ k : I, E k | z.1 ≤ i} = @Iio _ oZ.toPreorder ⟨j₀, botE j₀⟩ := by
            ext ⟨k, x⟩
            simp only [mem_ofPred_eq, mem_Iio]
            constructor
            · intro hki; exact Or.inl (lt_of_le_of_lt hki hj₀)
            · rintro (hkj | ⟨hkj, hlt⟩)
              · exact not_lt.1 fun hik ↦ hmin k hik hkj
              · dsimp only at hkj; subst hkj; exact (not_lt_of_ge (hbotE k x) hlt).elim
          rw [heq]; exact hord_Iio _
        · have heq : {z : Σ k : I, E k | z.1 ≤ i} = univ := by
            ext ⟨k, x⟩; simp only [mem_ofPred_eq, mem_univ, iff_true]
            exact not_lt.1 fun h ↦ hex ⟨k, h⟩
          rw [heq]; exact @isOpen_univ _ τord
      have hge_open : IsOpen[τord] {z : Σ k : I, E k | i ≤ z.1} := by
        by_cases hex : ∃ j : I, j < i
        · have hfin : ({j : I | j < i}).Finite := by
            refine Finite.of_injective
              (f := fun j : {j : I | j < i} ↦ (⟨j.val.val, j.property⟩ : Fin i.val))
              fun a b hab ↦ ?_
            ext
            exact congrArg Fin.val hab
          obtain ⟨j₁, hj₁, hmax⟩ := Set.exists_max_image _ id hfin hex
          have heq : {z : Σ k : I, E k | i ≤ z.1} = @Ioi _ oZ.toPreorder ⟨j₁, topE j₁⟩ := by
            ext ⟨k, x⟩
            simp only [mem_ofPred_eq, mem_Ioi]
            constructor
            · intro hik; exact Or.inl (lt_of_lt_of_le hj₁ hik)
            · rintro (hjk | ⟨hjk, hlt⟩)
              · exact not_lt.1 fun hki ↦ not_lt_of_ge (hmax k hki) hjk
              · dsimp only at hjk; subst hjk; exact (not_lt_of_ge (htopE j₁ x) hlt).elim
          rw [heq]; exact hord_Ioi _
        · have heq : {z : Σ k : I, E k | i ≤ z.1} = univ := by
            ext ⟨k, x⟩; simp only [mem_ofPred_eq, mem_univ, iff_true]
            exact not_lt.1 fun h ↦ hex ⟨k, h⟩
          rw [heq]; exact @isOpen_univ _ τord
      have heq : range (Sigma.mk i : E i → Σ k : I, E k) =
          {z : Σ k : I, E k | z.1 ≤ i} ∩ {z : Σ k : I, E k | i ≤ z.1} := by
        ext ⟨k, x⟩
        simp only [mem_range, mem_inter_iff, mem_ofPred_eq]
        constructor
        · rintro ⟨y, hy⟩
          cases hy
          exact ⟨le_rfl, le_rfl⟩
        · rintro ⟨h1, h2⟩
          obtain rfl : k = i := le_antisymm h1 h2
          exact ⟨x, rfl⟩
      rw [heq]
      exact @IsOpen.inter _ τord _ _ hle_open hge_open
    have himg_open : ∀ (i : I) (V : Set (E i)), IsOpen V →
        IsOpen[τord] ((Sigma.mk i : E i → Σ k : I, E k) '' V) := by
      intro i V hVo
      have hgen : IsOpen[Preorder.topology (E i)] V := by
        rwa [← (hotE i).topology_eq_generate_intervals]
      clear hVo
      induction hgen with
      | basic s hs =>
        rcases hs with ⟨y, rfl | rfl⟩
        · have heq : (Sigma.mk i : E i → Σ k : I, E k) '' Ioi y =
              range (Sigma.mk i : E i → Σ k : I, E k) ∩ @Ioi _ oZ.toPreorder ⟨i, y⟩ := by
            ext ⟨k, x⟩
            simp only [mem_image, mem_Ioi, mem_inter_iff, mem_range]
            constructor
            · rintro ⟨w, hwy, hw⟩
              cases hw
              exact ⟨⟨w, rfl⟩, Or.inr ⟨rfl, hwy⟩⟩
            · rintro ⟨⟨w, hw⟩, hlt⟩
              cases hw
              rcases hlt with h | ⟨_, h⟩
              · exact (lt_irrefl i h).elim
              · exact ⟨w, h, rfl⟩
          rw [heq]
          exact @IsOpen.inter _ τord _ _ (hslice_open i) (hord_Ioi _)
        · have heq : (Sigma.mk i : E i → Σ k : I, E k) '' Iio y =
              range (Sigma.mk i : E i → Σ k : I, E k) ∩ @Iio _ oZ.toPreorder ⟨i, y⟩ := by
            ext ⟨k, x⟩
            simp only [mem_image, mem_Iio, mem_inter_iff, mem_range]
            constructor
            · rintro ⟨w, hwy, hw⟩
              cases hw
              exact ⟨⟨w, rfl⟩, Or.inr ⟨rfl, hwy⟩⟩
            · rintro ⟨⟨w, hw⟩, hlt⟩
              cases hw
              rcases hlt with h | ⟨_, h⟩
              · exact (lt_irrefl i h).elim
              · exact ⟨w, h, rfl⟩
          rw [heq]
          exact @IsOpen.inter _ τord _ _ (hslice_open i) (hord_Iio _)
      | univ =>
        rw [image_univ]
        exact hslice_open i
      | inter s t _ _ ihs iht =>
        rw [image_inter sigma_mk_injective]
        exact @IsOpen.inter _ τord _ _ ihs iht
      | sUnion S _ ihS =>
        rw [image_sUnion]
        exact @isOpen_sUnion _ τord _ fun t ⟨s, hs, hst⟩ ↦ hst ▸ ihS s hs
    intro U hUo
    rw [isOpen_sigma_iff] at hUo
    have heq : U = ⋃ i : I, (Sigma.mk i : E i → Σ k : I, E k) '' (Sigma.mk i ⁻¹' U) := by
      ext ⟨i, x⟩
      simp only [mem_iUnion, mem_image, mem_preimage]
      exact ⟨fun h ↦ ⟨i, x, h, rfl⟩, fun ⟨_, _, h, heq⟩ ↦ by cases heq; exact h⟩
    rw [heq]
    exact @isOpen_iUnion _ _ τord _ fun i ↦ himg_open i _ (hUo i)

/-- Every scattered, locally compact, second-countable Hausdorff space admits a compatible
well-order topology (`OrdinalTopologySpace`). -/
theorem ordinalTopologySpace_of_scattered_locallyCompact_secondCountable_t2
    [ScatteredSpace X] [LocallyCompactSpace X] [SecondCountableTopology X] [T2Space X] :
    OrdinalTopologySpace X := by
  classical
  have _ : Countable X := PolishSpaces.scattered_secondCountable_countable
  rcases isEmpty_or_nonempty X with _ | _
  · have _ : DiscreteTopology X := inferInstance
    exact SmallPropertySets.ordinalTopologySpace_of_countable_discrete
  · have _ : MetrizableSpace X := TopologicalSpace.metrizableSpace_of_t3_secondCountable X
    have _ : ZeroDimensionalSpace X := zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace
    have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
    have hcomp_clopen : ∀ x : X, ∃ C : Set X, IsClopen C ∧ IsCompact C ∧ x ∈ C := by
      intro x
      obtain ⟨N, hNcmp, hNnhds⟩ := exists_compact_mem_nhds x
      obtain ⟨C, hCcl, hxC, hCN⟩ := hbas.mem_nhds_iff.1 hNnhds
      exact ⟨C, hCcl, hNcmp.of_isClosed_subset hCcl.isClosed hCN, hxC⟩
    choose C hCcl hCcmp hxC using hcomp_clopen
    obtain ⟨g, hg⟩ := exists_surjective_nat X
    let K : ℕ → Set X := fun n ↦ C (g n)
    let D : ℕ → Set X := fun n ↦ K n \ ⋃ j < n, K j
    have hDcl : ∀ n, IsClopen (D n) := fun n ↦ by
      have hfin : IsClopen (⋃ j ∈ Finset.range n, K j) :=
        ⟨isClosed_biUnion_finset fun j _ ↦ (hCcl (g j)).isClosed,
         isOpen_biUnion fun j _ ↦ (hCcl (g j)).isOpen⟩
      have heq : (⋃ j < n, K j) = ⋃ j ∈ Finset.range n, K j := by
        ext x; simp [Finset.mem_range]
      dsimp [D]
      rw [heq]
      exact (hCcl (g n)).diff hfin
    have hDcmp : ∀ n, IsCompact (D n) := fun n ↦
      (hCcmp (g n)).of_isClosed_subset (hDcl n).isClosed Set.sdiff_subset
    have hDdisj : Pairwise (Disjoint on D) := by
      intro n₁ n₂ hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact Set.disjoint_left.2 fun x hx₁ hx₂ ↦
          hx₂.2 (mem_iUnion.2 ⟨n₁, mem_iUnion.2 ⟨hlt, hx₁.1⟩⟩)
      · exact Set.disjoint_left.2 fun x hx₁ hx₂ ↦
          hx₁.2 (mem_iUnion.2 ⟨n₂, mem_iUnion.2 ⟨hgt, hx₂.1⟩⟩)
    have hDcov : ∀ x : X, ∃ n, x ∈ D n := by
      intro x
      have hxK : ∃ n, x ∈ K n := by
        obtain ⟨n, rfl⟩ := hg x
        exact ⟨n, hxC (g n)⟩
      let n := Nat.find hxK
      refine ⟨n, Nat.find_spec hxK, fun hlt ↦ ?_⟩
      obtain ⟨j, hjlt, hxj⟩ := mem_iUnion₂.1 hlt
      exact Nat.find_min hxK hjlt hxj
    let I := {n : ℕ // (D n).Nonempty}
    let E : I → Type u := fun i ↦ D i.val
    have _ : ∀ i : I, CompactSpace (E i) := fun i ↦ isCompact_iff_compactSpace.mp (hDcmp i.val)
    have _ : ∀ i : I, Nonempty (E i) := fun i ↦ i.property.to_subtype
    have _ : ∀ i : I, OrdinalTopologySpace (E i) := fun i ↦
      CountableCompactHausdorff.ordinalTopologySpace_of_compact_t2_countable
    have hordZ : OrdinalTopologySpace (Σ i : I, E i) :=
      ordinalTopologySpace_sigma_sub_nat (P := fun n ↦ (D n).Nonempty) (E := E)
    let idx : X → ℕ := fun x ↦ (hDcov x).choose
    have hidx_mem : ∀ x, x ∈ D (idx x) := fun x ↦ (hDcov x).choose_spec
    have hidx_eq : ∀ {n : ℕ} {x : X}, x ∈ D n → idx x = n := fun {n} {x} hxn ↦ by
      by_contra hne
      exact Set.disjoint_left.1 (hDdisj hne) (hidx_mem x) hxn
    let e : X ≃ₜ Σ i : I, E i :=
      { toFun := fun x ↦ ⟨⟨idx x, ⟨x, hidx_mem x⟩⟩, ⟨x, hidx_mem x⟩⟩
        invFun := fun z ↦ z.2.val
        left_inv := fun _ ↦ rfl
        right_inv := fun ⟨⟨n, hne⟩, ⟨x, hxn⟩⟩ ↦ by
          have heq : idx x = n := hidx_eq hxn
          subst heq
          rfl
        continuous_toFun := by
          rw [continuous_def]
          intro U hUo
          rw [isOpen_sigma_iff] at hUo
          have hpre : (fun x : X ↦ (⟨⟨idx x, ⟨x, hidx_mem x⟩⟩, ⟨x, hidx_mem x⟩⟩ :
              Σ i : I, E i)) ⁻¹' U =
              ⋃ i : I, Subtype.val '' ((Sigma.mk i : E i → Σ k : I, E k) ⁻¹' U) := by
            ext x
            simp only [mem_preimage, mem_iUnion, mem_image]
            constructor
            · intro hx
              exact ⟨⟨idx x, ⟨x, hidx_mem x⟩⟩, ⟨x, hidx_mem x⟩, hx, rfl⟩
            · rintro ⟨⟨n, hne⟩, ⟨y, hyn⟩, hyU, hyx⟩
              dsimp only at hyx
              subst hyx
              have heq : idx y = n := hidx_eq hyn
              subst heq
              exact hyU
          rw [hpre]
          exact isOpen_iUnion fun i ↦
            (hDcl i.val).isOpen.isOpenMap_subtypeVal _ (hUo i)
        continuous_invFun := continuous_sigma_iff.2 fun _ ↦ continuous_subtypeVal }
    exact (Homeomorph.ordinalTopology_iff e).2 hordZ

end ScatteredLocallyCompactOrdinal

/-! ### Properties of `(ℕ → Bool) × ℚ` -/

section CantorProdRatProperties

/-- The product `(ℕ → Bool) × ℚ` is `σ`-compact. -/
theorem sigmaCompactSpace_cantorSet_prod_rat : SigmaCompactSpace ((ℕ → Bool) × ℚ) := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  refine ⟨⟨fun n ↦ (univ : Set (ℕ → Bool)) ×ˢ {e n},
    fun n ↦ isCompact_univ.prod isCompact_singleton, ?_⟩⟩
  ext ⟨α, q⟩
  simp only [mem_iUnion, mem_prod, mem_univ, true_and, mem_singleton_iff, iff_true]
  obtain ⟨n, rfl⟩ := he q
  exact ⟨n, rfl⟩

/-- The product `(ℕ → Bool) × ℚ` is nowhere locally compact. -/
theorem nowhereLocallyCompactSpace_cantorSet_prod_rat :
    NowhereLocallyCompactSpace ((ℕ → Bool) × ℚ) := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_⟩
  have hKnhds : K ∈ 𝓝 p := mem_interior_iff_mem_nhds.1 hp
  have hqnhds : Prod.snd '' K ∈ 𝓝 p.2 := isOpenMap_snd.image_mem_nhds hKnhds
  have hqint : p.2 ∈ interior (Prod.snd '' K) := mem_interior_iff_mem_nhds.2 hqnhds
  rw [Rat.interior_compact_eq_empty (hK.image continuous_snd)] at hqint
  exact hqint

/-- Every nonempty open subset of `(ℕ → Bool) × ℚ` is uncountable. -/
theorem nowhereCountable_cantorSet_prod_rat :
    ∀ U : Set ((ℕ → Bool) × ℚ), IsOpen U → U.Nonempty → ¬U.Countable := by
  intro U hUo ⟨⟨α, q⟩, hmem⟩ hUcnt
  have hUnhds : U ∈ 𝓝 α ×ˢ 𝓝 q := by
    rw [← nhds_prod_eq]
    exact hUo.mem_nhds hmem
  obtain ⟨W₁, hW₁, W₂, hW₂, hsub⟩ := Filter.mem_prod_iff.1 hUnhds
  rw [nhds_pi] at hW₁
  obtain ⟨F, t, ht, hFsub⟩ := Filter.mem_pi'.1 hW₁
  let N : ℕ := F.sup id + 1
  let φ : (ℕ → Bool) → ((ℕ → Bool) × ℚ) :=
    fun γ ↦ (fun n ↦ if n < N then α n else γ (n - N), q)
  have hφ_inj : Injective φ := by
    intro γ₁ γ₂ hEq
    funext k
    have hfun := congrFun (congrArg Prod.fst hEq) (N + k)
    have hnotlt : ¬(N + k < N) := by omega
    simpa [φ, hnotlt] using hfun
  have hφ_mem : ∀ γ, φ γ ∈ U := fun γ ↦ by
    apply hsub
    refine ⟨hFsub ?_, mem_of_mem_nhds hW₂⟩
    intro i hi
    have hilt : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
    have hαi : α i ∈ t i := mem_of_mem_nhds (ht i)
    simpa [φ, hilt] using hαi
  have _ : Countable (ℕ → Bool) := by
    have _ : Countable U := hUcnt.to_subtype
    exact Function.Injective.countable (f := fun γ ↦ (⟨φ γ, hφ_mem γ⟩ : U))
      fun γ₁ γ₂ hEq ↦ hφ_inj (congrArg Subtype.val hEq)
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := he (fun k ↦ !(e k k))
  have h := congrFun hn n
  cases hval : e n n <;> simp [hval] at h

/-- `ℚ` is zero-dimensional. -/
private theorem zeroDimensionalSpace_rat : ZeroDimensionalSpace ℚ := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun q U hqU hUo ↦ ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo q hqU
  have hε2 : (0 : ℝ) < ε / 2 := half_pos hε
  obtain ⟨a, ha_irr, ha1, ha2⟩ := exists_irrational_btwn (show (q : ℝ) - ε / 2 < q by linarith)
  obtain ⟨b, hb_irr, hb1, hb2⟩ :=
    exists_irrational_btwn (show (q : ℝ) < (q : ℝ) + ε / 2 by linarith)
  let V : Set ℚ := ((↑) : ℚ → ℝ) ⁻¹' Ioo a b
  have hVeq : V = ((↑) : ℚ → ℝ) ⁻¹' Icc a b := by
    ext r
    simp only [V, mem_preimage, mem_Ioo, mem_Icc]
    refine ⟨fun ⟨h1, h2⟩ ↦ ⟨h1.le, h2.le⟩, fun ⟨h1, h2⟩ ↦ ⟨?_, ?_⟩⟩
    · exact lt_of_le_of_ne h1 fun hEq ↦ ha_irr ⟨r, hEq.symm⟩
    · exact lt_of_le_of_ne h2 fun hEq ↦ hb_irr ⟨r, hEq⟩
  have hcast_cont : Continuous ((↑) : ℚ → ℝ) :=
    Metric.continuous_iff.2 fun a ε hε ↦ ⟨ε, hε, fun b hb ↦ by simpa [Rat.dist_eq] using hb⟩
  have hVclop : IsClopen V :=
    ⟨hVeq ▸ isClosed_Icc.preimage hcast_cont, isOpen_Ioo.preimage hcast_cont⟩
  refine ⟨V, hVclop, ⟨ha2, hb1⟩, fun r hr ↦ hball ?_⟩
  rw [Metric.mem_ball, Rat.dist_eq, abs_lt]
  constructor <;> linarith [hr.1, hr.2]

/-- The product of two zero-dimensional spaces is zero-dimensional. -/
private theorem zeroDimensionalSpace_prod {A : Type u} {B : Type v}
    [TopologicalSpace A] [TopologicalSpace B] [ZeroDimensionalSpace A] [ZeroDimensionalSpace B] :
    ZeroDimensionalSpace (A × B) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hA := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := A)).1 inferInstance
  have hB := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := B)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun p U hpU hUo ↦ ?_
  have hnhds : U ∈ 𝓝 p.1 ×ˢ 𝓝 p.2 := by
    rw [← nhds_prod_eq]
    exact hUo.mem_nhds hpU
  obtain ⟨W₁, hW₁, W₂, hW₂, hsub⟩ := Filter.mem_prod_iff.1 hnhds
  obtain ⟨C₁, hC₁, hp1, hC₁W⟩ := hA.mem_nhds_iff.1 hW₁
  obtain ⟨C₂, hC₂, hp2, hC₂W⟩ := hB.mem_nhds_iff.1 hW₂
  exact ⟨C₁ ×ˢ C₂, hC₁.prod hC₂, ⟨hp1, hp2⟩, (prod_mono hC₁W hC₂W).trans hsub⟩

/-- The product `(ℕ → Bool) × ℚ` is zero-dimensional. -/
theorem zeroDimensionalSpace_cantorSet_prod_rat : ZeroDimensionalSpace ((ℕ → Bool) × ℚ) := by
  have _ : ZeroDimensionalSpace ℚ := zeroDimensionalSpace_rat
  exact zeroDimensionalSpace_prod

end CantorProdRatProperties

/-! ### Alexandroff–Urysohn (1928) characterisation of `(ℕ → Bool) × ℚ` -/

section AlexandroffUrysohnHelpers

variable {X : Type u} [TopologicalSpace X]

/-- Every zero-dimensional `T₁` space is Hausdorff. -/
private theorem t2Space_of_zeroDimensional_t1 [ZeroDimensionalSpace X] [T1Space X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
  obtain ⟨C, hCcl, hxC, hCsub⟩ :=
    hbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hxy)
      isClosed_singleton.isOpen_compl
  exact ⟨C, Cᶜ, hCcl.isOpen, hCcl.isClosed.isOpen_compl, hxC, fun hyC ↦ hCsub hyC rfl,
    disjoint_compl_right⟩

/-- Every zero-dimensional space is regular. -/
private theorem regularSpace_of_zeroDimensional [ZeroDimensionalSpace X] : RegularSpace X := by
  refine RegularSpace.of_hasBasis (fun x ↦
    zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.1 inferInstance x) ?_
  intro x s hs
  exact hs.1.isClosed

/-- Every subspace of a zero-dimensional space is zero-dimensional. -/
private theorem zeroDimensionalSpace_subtype [ZeroDimensionalSpace X] (S : Set X) :
    ZeroDimensionalSpace S := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := X)).1 inferInstance
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  obtain ⟨C, hCcl, hxC, hCV⟩ := hbas.exists_subset_of_mem_open hxU hVo
  exact ⟨Subtype.val ⁻¹' C, hCcl.preimage continuous_subtypeVal, hxC, preimage_mono hCV⟩

/-- Every nonempty clopen subset of a `σ`-compact, nowhere-countable, second-countable Hausdorff
space contains a nonempty compact subset with no isolated points (via condensation points). -/
private theorem exists_cantor_subset_of_isClopen [SigmaCompactSpace X] [SecondCountableTopology X]
    [T2Space X] (hnc : ∀ U : Set X, IsOpen U → U.Nonempty → ¬U.Countable)
    {U : Set X} (hUcl : IsClopen U) (hUne : U.Nonempty) :
    ∃ C : Set X, C ⊆ U ∧ IsCompact C ∧ C.Nonempty ∧ ¬HasIsolatedPoint C := by
  have hUunc : ¬U.Countable := hnc U hUcl.isOpen hUne
  have hex : ∃ n : ℕ, ¬(compactCovering X n ∩ U).Countable := by
    by_contra hall
    push Not at hall
    have hcov : U = ⋃ n, compactCovering X n ∩ U := by
      rw [← iUnion_inter, iUnion_compactCovering, univ_inter]
    exact hUunc (hcov ▸ countable_iUnion hall)
  obtain ⟨n, hn⟩ := hex
  let K : Set X := compactCovering X n ∩ U
  have hKcmp : IsCompact K := (isCompact_compactCovering X n).inter_right hUcl.isClosed
  have hKcl : IsClosed K := hKcmp.isClosed
  let C : Set X := {x ∈ K | ∀ V ∈ 𝓝 x, ¬(V ∩ K).Countable}
  have hCK : C ⊆ K := fun _ hx ↦ hx.1
  have hCcl : IsClosed C := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hxC
    by_cases hxK : x ∈ K
    · have hnot : ¬∀ V ∈ 𝓝 x, ¬(V ∩ K).Countable := fun hall ↦ hxC ⟨hxK, hall⟩
      push Not at hnot
      obtain ⟨V, hVnhds, hVcnt⟩ := hnot
      obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.1 hVnhds
      refine ⟨W, fun y hyW hyC ↦
          hyC.2 W (hWo.mem_nhds hyW) (hVcnt.mono (inter_subset_inter_left K hWV)),
        hWo, hxW⟩
    · exact ⟨Kᶜ, fun y hyK hyC ↦ hyK hyC.1, hKcl.isOpen_compl, hxK⟩
  have hCcmp : IsCompact C := hKcmp.of_isClosed_subset hCcl hCK
  obtain ⟨B, hBcnt, -, hBbas⟩ := TopologicalSpace.exists_countable_basis X
  let E : Set X := ⋃ b ∈ {b ∈ B | (b ∩ K).Countable}, b
  have hEK_cnt : (E ∩ K).Countable := by
    have heq : E ∩ K = ⋃ b ∈ {b ∈ B | (b ∩ K).Countable}, (b ∩ K) := by
      ext x
      simp only [E, mem_inter_iff, mem_iUnion, exists_prop, mem_ofPred_eq]
      exact ⟨fun ⟨⟨b, hb, hxb⟩, hxK⟩ ↦ ⟨b, hb, hxb, hxK⟩,
        fun ⟨b, hb, hxb, hxK⟩ ↦ ⟨⟨b, hb, hxb⟩, hxK⟩⟩
    rw [heq]
    exact (hBcnt.mono (sep_subset B _)).biUnion fun _ hb ↦ hb.2
  have hdiff_sub : K \ C ⊆ E ∩ K := by
    intro x ⟨hxK, hxC⟩
    have hnot : ¬∀ V ∈ 𝓝 x, ¬(V ∩ K).Countable := fun hall ↦ hxC ⟨hxK, hall⟩
    push Not at hnot
    obtain ⟨V, hVnhds, hVcnt⟩ := hnot
    obtain ⟨b, hbB, hxb, hbV⟩ := hBbas.mem_nhds_iff.1 hVnhds
    exact ⟨mem_biUnion ⟨hbB, hVcnt.mono (inter_subset_inter_left K hbV)⟩ hxb, hxK⟩
  have hdiff_cnt : (K \ C).Countable := hEK_cnt.mono hdiff_sub
  have hCne : C.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    rw [hemp, sdiff_empty] at hdiff_cnt
    exact hn hdiff_cnt
  have hnoiso : ¬HasIsolatedPoint C := by
    rintro ⟨⟨x, hxC⟩, hopen⟩
    rw [isOpen_induced_iff] at hopen
    obtain ⟨W, hWo, hWpre⟩ := hopen
    have hxW : x ∈ W := by
      have hmem : (⟨x, hxC⟩ : C) ∈ Subtype.val ⁻¹' W := by
        rw [hWpre]; exact mem_singleton _
      exact hmem
    have hWsub : W ∩ K ⊆ insert x (K \ C) := by
      intro y ⟨hyW, hyK⟩
      by_cases hyC : y ∈ C
      · have hy_eq : (⟨y, hyC⟩ : C) = ⟨x, hxC⟩ := by
          have hmem : (⟨y, hyC⟩ : C) ∈ ({(⟨x, hxC⟩ : C)} : Set C) := by
            rw [← hWpre]; exact hyW
          exact mem_singleton_iff.1 hmem
        exact Or.inl (congrArg Subtype.val hy_eq)
      · exact Or.inr ⟨hyK, hyC⟩
    exact hxC.2 W (hWo.mem_nhds hxW) ((hdiff_cnt.insert x).mono hWsub)
  exact ⟨C, hCK.trans inter_subset_right, hCcmp, hCne, hnoiso⟩

/-- A compact subset of an open set in a metric space has a positive uniform `ε`-ball buffer. -/
private theorem exists_eps_ball_subset_of_compact_subset_open {Y : Type*} [MetricSpace Y]
    {K O : Set Y} (hK : IsCompact K) (hO : IsOpen O) (hKO : K ⊆ O) :
    ∃ ε > 0, ∀ x ∈ K, ball x ε ⊆ O := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | hKne
  · exact ⟨1, zero_lt_one, fun _ h ↦ h.elim⟩
  · have hpick : ∀ x ∈ K, ∃ r : ℝ, 0 < r ∧ ball x (2 * r) ⊆ O := fun x hxK ↦ by
      obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 hO x (hKO hxK)
      exact ⟨r / 2, half_pos hr, by simpa [show 2 * (r / 2) = r by ring] using hsub⟩
    let r : K → ℝ := fun x ↦ (hpick x.val x.property).choose
    have hr_pos : ∀ x : K, 0 < r x := fun x ↦ (hpick x.val x.property).choose_spec.1
    have hr_sub : ∀ x : K, ball x.val (2 * r x) ⊆ O :=
      fun x ↦ (hpick x.val x.property).choose_spec.2
    have hcov : K ⊆ ⋃ x : K, ball x.val (r x) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, mem_ball_self (hr_pos ⟨x, hx⟩)⟩
    obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover (fun x : K ↦ ball x.val (r x))
      (fun _ ↦ isOpen_ball) hcov
    have hFne : F.Nonempty := by
      obtain ⟨x₀, hx₀⟩ := hKne
      obtain ⟨a, haF, _⟩ := mem_iUnion₂.1 (hFcov hx₀)
      exact ⟨a, haF⟩
    refine ⟨F.inf' hFne r, (Finset.lt_inf'_iff hFne).2 fun a _ ↦ hr_pos a, fun x hxK y hy ↦ ?_⟩
    obtain ⟨a, haF, hxa⟩ := mem_iUnion₂.1 (hFcov hxK)
    apply hr_sub a
    rw [mem_ball] at hy hxa ⊢
    have hle : F.inf' hFne r ≤ r a := Finset.inf'_le r haF
    linarith [dist_triangle y x a.val]

/-- Every compact subset `K` of a clopen set `U` disjoint from a closed set `F` can be covered by a
finite pairwise-disjoint list of clopen subsets of `U \ F`, each meeting `K` at a chosen point and
lying inside the `δ`-ball around that point. -/
private theorem exists_fin_clopen_cover_compact {Y : Type*} [MetricSpace Y] [ZeroDimensionalSpace Y]
    {U K F : Set Y} (hUcl : IsClopen U) (hKcmp : IsCompact K) (hKU : K ⊆ U)
    (hFcl : IsClosed F) (hKF : Disjoint K F) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : List (Set Y × K),
      (∀ e ∈ L, IsClopen e.1 ∧ e.1 ⊆ U ∧ Disjoint e.1 F ∧
        e.2.val ∈ e.1 ∧ e.1 ⊆ ball e.2.val δ) ∧
      L.Pairwise (fun a b ↦ Disjoint a.1 b.1) ∧
      K ⊆ ⋃ e ∈ L, e.1 := by
  classical
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).1 inferInstance
  have hpick : ∀ x : K, ∃ C : Set Y, IsClopen C ∧ x.val ∈ C ∧ C ⊆ U ∩ Fᶜ ∩ ball x.val (δ / 2) := by
    intro x
    have hopen : IsOpen (U ∩ Fᶜ ∩ ball x.val (δ / 2)) :=
      (hUcl.isOpen.inter hFcl.isOpen_compl).inter isOpen_ball
    have hxmem : x.val ∈ U ∩ Fᶜ ∩ ball x.val (δ / 2) :=
      ⟨⟨hKU x.property, Set.disjoint_left.1 hKF x.property⟩, mem_ball_self (half_pos hδ)⟩
    exact hbas.exists_subset_of_mem_open hxmem hopen
  choose C hCcl hxC hCsub using hpick
  obtain ⟨S, hScov⟩ := hKcmp.elim_finite_subcover C (fun x ↦ (hCcl x).isOpen)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxC ⟨x, hx⟩⟩)
  let xs : List K := S.toList
  let H : ℕ → Set Y := fun j ↦
    if hj : j < xs.length then
      C (xs[j]) \ ⋃ l ∈ Finset.range j, if hl : l < xs.length then C (xs[l]) else ∅
    else ∅
  have hHcl : ∀ j, IsClopen (H j) := fun j ↦ by
    dsimp [H]
    split_ifs with hj
    · refine (hCcl _).diff ⟨isClosed_biUnion_finset fun l _ ↦ ?_, isOpen_biUnion fun l _ ↦ ?_⟩
      · split_ifs
        · exact (hCcl _).isClosed
        · exact isClosed_empty
      · split_ifs
        · exact (hCcl _).isOpen
        · exact isOpen_empty
    · exact isClopen_empty
  have hHdisj : Pairwise (Disjoint on H) := by
    intro i j hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · refine Set.disjoint_left.2 fun y hyi hyj ↦ ?_
      dsimp [H] at hyi hyj
      split_ifs at hyi with hi
      · split_ifs at hyj with hj
        · exact hyj.2 (mem_biUnion (Finset.mem_range.2 hlt) (by simp [hi, hyi.1]))
        · exact hyj
      · exact hyi
    · refine Set.disjoint_left.2 fun y hyi hyj ↦ ?_
      dsimp [H] at hyi hyj
      split_ifs at hyj with hj
      · split_ifs at hyi with hi
        · exact hyi.2 (mem_biUnion (Finset.mem_range.2 hgt) (by simp [hj, hyj.1]))
        · exact hyi
      · exact hyj
  have hHcov : K ⊆ ⋃ j ∈ Finset.range xs.length, H j := by
    intro y hyK
    have hex : ∃ j, ∃ hj : j < xs.length, y ∈ C (xs[j]) := by
      obtain ⟨a, haS, hya⟩ := mem_iUnion₂.1 (hScov hyK)
      have haL : a ∈ xs := Finset.mem_toList.2 haS
      obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem haL
      exact ⟨j, hj, hya⟩
    let j := Nat.find hex
    obtain ⟨hj, hyj⟩ := Nat.find_spec hex
    refine mem_biUnion (Finset.mem_range.2 hj) ?_
    dsimp [H]
    rw [dite_eq_left hj]
    refine ⟨hyj, fun hmem ↦ ?_⟩
    obtain ⟨l, hl, hyl⟩ := mem_iUnion₂.1 hmem
    have hlj : l < j := Finset.mem_range.1 hl
    have hllen : l < xs.length := hlj.trans hj
    rw [dite_eq_left hllen] at hyl
    exact Nat.find_min hex hlj ⟨hllen, hyl⟩
  let goodIdx : List ℕ := (List.range xs.length).filter (fun j ↦ (H j ∩ K).Nonempty)
  let L : List (Set Y × K) := goodIdx.attach.map fun (j : {x // x ∈ goodIdx}) ↦
    have hne : (H j.val ∩ K).Nonempty := by
      have hj := j.property
      simp only [goodIdx, List.mem_filter, decide_eq_true_eq] at hj
      exact hj.2
    (H j.val, ⟨hne.choose, hne.choose_spec.2⟩)
  refine ⟨L, ?_, ?_, ?_⟩
  · intro e he
    simp only [L, List.mem_map, List.mem_attach, true_and, Subtype.exists] at he
    obtain ⟨j, hjmem, rfl⟩ := he
    have hjf : j < xs.length ∧ (H j ∩ K).Nonempty := by
      simpa [goodIdx, List.mem_filter, List.mem_range] using hjmem
    have hp_mem : hjf.2.choose ∈ H j := hjf.2.choose_spec.1
    have hHsub : H j ⊆ C (xs[j]'hjf.1) := by
      intro z hz; dsimp [H] at hz; rw [dite_eq_left hjf.1] at hz; exact hz.1
    have hCsub' := hCsub (xs[j]'hjf.1)
    refine ⟨hHcl j, (hHsub.trans hCsub').trans (inter_subset_left.trans inter_subset_left),
      Set.disjoint_left.2 fun z hzH hzF ↦ (hCsub' (hHsub hzH)).1.2 hzF, hp_mem, fun z hzH ↦ ?_⟩
    have hz1 : dist z (xs[j]'hjf.1).val < δ / 2 := (hCsub' (hHsub hzH)).2
    have hp1 : dist hjf.2.choose (xs[j]'hjf.1).val < δ / 2 := (hCsub' (hHsub hp_mem)).2
    rw [mem_ball]
    change dist z hjf.2.choose < δ
    linarith [dist_triangle_right z hjf.2.choose (xs[j]'hjf.1).val]
  · have hnodup : goodIdx.Nodup := (List.nodup_range).filter _
    have hpair : goodIdx.Pairwise (· ≠ ·) := hnodup
    have hattach : goodIdx.attach.Pairwise (fun a b ↦ a.val ≠ b.val) :=
      List.pairwise_iff_getElem.2 fun i j hi hj hij ↦ by
        have h := (List.pairwise_iff_getElem.1 hpair) i j
          (by simpa using hi) (by simpa using hj) hij
        simpa using h
    exact hattach.map _ fun a b hab ↦ hHdisj hab
  · intro y hyK
    obtain ⟨j, hjr, hyH⟩ := mem_iUnion₂.1 (hHcov hyK)
    have hjg : j ∈ goodIdx := by
      simp only [goodIdx, List.mem_filter, List.mem_range, decide_eq_true_eq]
      exact ⟨Finset.mem_range.1 hjr, ⟨y, hyH, hyK⟩⟩
    refine mem_iUnion₂.2 ⟨_, List.mem_map.2 ⟨⟨j, hjg⟩, List.mem_attach _ _, rfl⟩, hyH⟩

/-- Indexing bijection flattening an `ℕ`-indexed sequence of positive lengths. -/
private def cumLen (len : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | n + 1 => cumLen len n + len n

private theorem cumLen_strictMono {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) :
    StrictMono (cumLen len) :=
  strictMono_nat_of_lt_succ fun n ↦ Nat.lt_add_of_pos_right (hlen n)

private theorem le_cumLen {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) (n : ℕ) : n ≤ cumLen len n :=
  (cumLen_strictMono hlen).id_le n

private theorem cumLvl_ex (len : ℕ → ℕ) (hlen : ∀ n, 0 < len n) (i : ℕ) :
    ∃ m, i < cumLen len (m + 1) :=
  ⟨i, lt_of_le_of_lt (le_cumLen hlen i) (cumLen_strictMono hlen (Nat.lt_succ_self i))⟩

/-- Level index `m` such that `cumLen len m ≤ i < cumLen len (m + 1)`. -/
private noncomputable def cumLvl (len : ℕ → ℕ) (hlen : ∀ n, 0 < len n) (i : ℕ) : ℕ :=
  Nat.find (cumLvl_ex len hlen i)

private theorem lt_cumLen_cumLvl_succ {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) (i : ℕ) :
    i < cumLen len (cumLvl len hlen i + 1) :=
  Nat.find_spec (cumLvl_ex len hlen i)

private theorem cumLen_cumLvl_le {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) (i : ℕ) :
    cumLen len (cumLvl len hlen i) ≤ i := by
  cases h : cumLvl len hlen i with
  | zero => exact Nat.zero_le i
  | succ m =>
    have hlt : m < Nat.find (cumLvl_ex len hlen i) := by
      change m < cumLvl len hlen i; omega
    exact not_lt.1 (Nat.find_min (cumLvl_ex len hlen i) hlt)

private theorem sub_cumLen_lt {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) (i : ℕ) :
    i - cumLen len (cumLvl len hlen i) < len (cumLvl len hlen i) := by
  have h1 := cumLen_cumLvl_le hlen i
  have h2 := lt_cumLen_cumLvl_succ hlen i
  dsimp [cumLen] at h2
  omega

private theorem cumLvl_eq_of_bounds {len : ℕ → ℕ} (hlen : ∀ n, 0 < len n) {m i : ℕ}
    (h1 : cumLen len m ≤ i) (h2 : i < cumLen len (m + 1)) : cumLvl len hlen i = m := by
  have hle : cumLvl len hlen i ≤ m := Nat.find_min' _ h2
  have hge : m ≤ cumLvl len hlen i := by
    by_contra hlt
    have hmono : cumLen len (cumLvl len hlen i + 1) ≤ cumLen len m :=
      (cumLen_strictMono hlen).monotone (by omega)
    have hlti := lt_cumLen_cumLvl_succ hlen i
    omega
  omega

/-- Union of the clopen sets in a finite layer covering `K`. -/
private def layerUnion {Y : Type*} {K : Set Y} (L : List (Set Y × K)) : Set Y :=
  ⋃ e ∈ L, e.1

/-- Decreasing sequence of finite pairwise-disjoint clopen layers shrinking onto a nonempty compact
subset `K ⊆ U`, with nonempty shell pieces between consecutive layers. -/
private theorem exists_shell_layers {Y : Type*} [MetricSpace Y] [NowhereLocallyCompactSpace Y]
    [ZeroDimensionalSpace Y] {U K : Set Y} (hUcl : IsClopen U) (hKcmp : IsCompact K)
    (hKne : K.Nonempty) (hKU : K ⊆ U) :
    ∃ seq : ℕ → List (Set Y × K),
      (U \ layerUnion (seq 0)).Nonempty ∧
      (∀ n, IsClopen (layerUnion (seq n))) ∧
      (∀ n, ∀ e ∈ seq n, IsClopen e.1 ∧ e.1 ⊆ U ∧ e.2.val ∈ e.1 ∧
        e.1 ⊆ ball e.2.val (1 / (n + 1 : ℝ))) ∧
      (∀ n, (seq n).Pairwise (fun a b ↦ Disjoint a.1 b.1)) ∧
      (∀ n, K ⊆ layerUnion (seq n)) ∧
      Antitone (fun n ↦ layerUnion (seq n)) ∧
      (∀ n, ∀ e ∈ seq n, (e.1 \ layerUnion (seq (n + 1))).Nonempty) := by
  classical
  have hdiff_ne : ∀ {W : Set Y}, IsOpen W → W.Nonempty → (W \ K).Nonempty := fun {W} hWo hWne ↦ by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    obtain ⟨w, hw⟩ := hWne
    have hwin : w ∈ interior K := mem_interior.2 ⟨W, hemp, hWo, hw⟩
    rw [NowhereLocallyCompactSpace.out K hKcmp] at hwin
    exact hwin
  obtain ⟨u₀, hu₀U, hu₀K⟩ := hdiff_ne hUcl.isOpen (hKne.mono hKU)
  have hL0 := exists_fin_clopen_cover_compact hUcl hKcmp hKU isClosed_singleton
    (Set.disjoint_singleton_right.2 hu₀K) zero_lt_one
  let Layer := {L : List (Set Y × K) //
    (∀ e ∈ L, IsClopen e.1 ∧ e.1 ⊆ U ∧ e.2.val ∈ e.1) ∧
    L.Pairwise (fun a b ↦ Disjoint a.1 b.1) ∧
    K ⊆ layerUnion L}
  let L0 : Layer := ⟨hL0.choose,
    fun e he ↦ ⟨(hL0.choose_spec.1 e he).1, (hL0.choose_spec.1 e he).2.1,
      (hL0.choose_spec.1 e he).2.2.2.1⟩,
    hL0.choose_spec.2.1, hL0.choose_spec.2.2⟩
  have hlayerUnion_cl : ∀ L : Layer, IsClopen (layerUnion L.val) := fun L ↦ by
    have heq : layerUnion L.val = ⋃ e ∈ L.val.toFinset, e.1 := by
      ext y; simp [layerUnion]
    rw [heq]
    exact ⟨isClosed_biUnion_finset fun e he ↦ (L.property.1 e (List.mem_toFinset.1 he)).1.isClosed,
      isOpen_biUnion fun e he ↦ (L.property.1 e (List.mem_toFinset.1 he)).1.isOpen⟩
  have hstep : ∀ (n : ℕ) (L : Layer),
      ∃ L' : Layer,
        (∀ e ∈ L'.val, e.1 ⊆ layerUnion L.val ∧ e.1 ⊆ ball e.2.val (1 / (n + 2 : ℝ))) ∧
        (∀ e ∈ L.val, (e.1 \ layerUnion L'.val).Nonempty) := by
    intro n L
    have hpick : ∀ e ∈ L.val, ∃ w, w ∈ e.1 \ K := fun e he ↦
      hdiff_ne (L.property.1 e he).1.isOpen ⟨e.2.val, (L.property.1 e he).2.2⟩
    let Fset : Set Y := ⋃ e ∈ L.val, {w | ∃ h : e ∈ L.val, w = (hpick e h).choose}
    have hFfin : Fset.Finite := by
      have hsub : Fset ⊆ (L.val.attach.map fun e ↦ (hpick e.val e.property).choose).toFinset := by
        intro y hy
        obtain ⟨e, heL, h, rfl⟩ := mem_iUnion₂.1 hy
        simp only [Finset.mem_coe, List.mem_toFinset, List.mem_map, List.mem_attach, true_and,
          Subtype.exists]
        exact ⟨e, heL, rfl⟩
      exact (Finset.finite_toSet _).subset hsub
    have hKF : Disjoint K Fset := by
      refine Set.disjoint_left.2 fun y hyK hyF ↦ ?_
      obtain ⟨e, heL, h, rfl⟩ := mem_iUnion₂.1 hyF
      exact (hpick e h).choose_spec.2 hyK
    have hNsubU : layerUnion L.val ⊆ U := by
      intro y hy
      obtain ⟨e, heL, hye⟩ := mem_iUnion₂.1 hy
      exact (L.property.1 e heL).2.1 hye
    obtain ⟨L', hL'1, hL'pair, hL'cov⟩ := exists_fin_clopen_cover_compact (hlayerUnion_cl L) hKcmp
      L.property.2.2 hFfin.isClosed hKF (by positivity : (0 : ℝ) < 1 / (n + 2 : ℝ))
    refine ⟨⟨L', fun e he ↦ ⟨(hL'1 e he).1, (hL'1 e he).2.1.trans hNsubU, (hL'1 e he).2.2.2.1⟩,
      hL'pair, hL'cov⟩, fun e he ↦ ⟨(hL'1 e he).2.1, (hL'1 e he).2.2.2.2⟩, fun e he ↦ ?_⟩
    refine ⟨(hpick e he).choose, (hpick e he).choose_spec.1, fun hmem ↦ ?_⟩
    obtain ⟨e', he'L, hye'⟩ := mem_iUnion₂.1 hmem
    exact Set.disjoint_left.1 (hL'1 e' he'L).2.2.1 hye' (mem_iUnion₂.2 ⟨e, he, he, rfl⟩)
  let seq : ℕ → Layer := Nat.rec L0 (fun n L ↦ (hstep n L).choose)
  have hseq_sub : ∀ n, ∀ e ∈ (seq (n + 1)).val,
      e.1 ⊆ layerUnion (seq n).val ∧ e.1 ⊆ ball e.2.val (1 / (n + 2 : ℝ)) :=
    fun n ↦ (hstep n (seq n)).choose_spec.1
  refine ⟨fun n ↦ (seq n).val, ⟨u₀, hu₀U, fun h0 ↦ ?_⟩, fun n ↦ hlayerUnion_cl (seq n),
    fun n e he ↦ ?_, fun n ↦ (seq n).property.2.1, fun n ↦ (seq n).property.2.2,
    antitone_nat_of_succ_le fun n y hy ↦ ?_, fun n ↦ (hstep n (seq n)).choose_spec.2⟩
  · obtain ⟨e, he, hu0e⟩ := mem_iUnion₂.1 h0
    exact Set.disjoint_left.1 (hL0.choose_spec.1 e he).2.2.1 hu0e rfl
  · refine ⟨((seq n).property.1 e he).1, ((seq n).property.1 e he).2.1,
      ((seq n).property.1 e he).2.2, ?_⟩
    cases n with
    | zero => simpa using (hL0.choose_spec.1 e he).2.2.2.2
    | succ m =>
      have h := (hseq_sub m e he).2
      have hcast : ((m + 1 : ℕ) + 1 : ℝ) = (m + 2 : ℝ) := by push_cast; ring
      rwa [hcast]
  · obtain ⟨e, he, hye⟩ := mem_iUnion₂.1 hy
    exact (hseq_sub n e he).1 hye

/-- Shell partition of `U \ K` into a countably infinite disjoint family of nonempty clopen sets
`V i` with attachment points `p i ∈ K` such that `V i` shrinks onto `p i` as `i → ∞` and `{p i}`
visits every open ball of `K` infinitely often. -/
private theorem exists_shell_partition {Y : Type*} [MetricSpace Y] [NowhereLocallyCompactSpace Y]
    [ZeroDimensionalSpace Y] {U K : Set Y} (hUcl : IsClopen U) (hKcmp : IsCompact K)
    (hKne : K.Nonempty) (hKU : K ⊆ U) :
    ∃ (V : ℕ → Set Y) (p : ℕ → K),
      (∀ i, IsClopen (V i) ∧ (V i).Nonempty) ∧
      Pairwise (Disjoint on V) ∧
      (⋃ i, V i) = U \ K ∧
      (∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ u ∈ V i, dist u (p i).val < ε) ∧
      (∀ x : K, ∀ ε > 0, {i : ℕ | dist (p i).val x.val < ε}.Infinite) := by
  classical
  obtain ⟨seq, hU0ne, hNcl, hseq_ok, hseq_pair, hseq_cov, hN_antitone, hseq_ne⟩ :=
    exists_shell_layers hUcl hKcmp hKne hKU
  let p₀ : K := ⟨hKne.choose, hKne.choose_spec⟩
  let lvlList : ℕ → List (Set Y × K)
    | 0 => [(U \ layerUnion (seq 0), p₀)]
    | n + 1 => (seq n).map (fun e ↦ (e.1 \ layerUnion (seq (n + 1)), e.2))
  have hlvl_pos : ∀ m, 0 < (lvlList m).length := by
    intro m
    cases m with
    | zero => simp [lvlList]
    | succ n =>
      simp only [lvlList, List.length_map, List.length_pos_iff_ne_nil]
      intro hemp
      obtain ⟨k, hk⟩ := hKne
      have hkN : k ∈ layerUnion (seq n) := hseq_cov n hk
      simp [layerUnion, hemp] at hkN
  let len : ℕ → ℕ := fun m ↦ (lvlList m).length
  have hlen_pos : ∀ m, 0 < len m := hlvl_pos
  let lvl : ℕ → ℕ := cumLvl len hlen_pos
  have hlvl_lt : ∀ i, i < cumLen len (lvl i + 1) := lt_cumLen_cumLvl_succ hlen_pos
  have hlvl_le : ∀ i, cumLen len (lvl i) ≤ i := cumLen_cumLvl_le hlen_pos
  have hoff_lt : ∀ i, i - cumLen len (lvl i) < len (lvl i) := sub_cumLen_lt hlen_pos
  have hlvl_eq : ∀ {m i : ℕ}, cumLen len m ≤ i → i < cumLen len (m + 1) → lvl i = m :=
    fun h1 h2 ↦ cumLvl_eq_of_bounds hlen_pos h1 h2
  let pair : ℕ → Set Y × K := fun i ↦ (lvlList (lvl i))[i - cumLen len (lvl i)]'(hoff_lt i)
  let V : ℕ → Set Y := fun i ↦ (pair i).1
  let p : ℕ → K := fun i ↦ (pair i).2
  have hpair_mem : ∀ i, pair i ∈ lvlList (lvl i) := fun i ↦ List.getElem_mem _
  refine ⟨V, p, ?_, ?_, ?_, ?_, ?_⟩
  · intro i
    have hmem := hpair_mem i
    cases hm : lvl i with
    | zero =>
      rw [hm] at hmem; simp only [lvlList, List.mem_singleton] at hmem
      have hVeq : V i = U \ layerUnion (seq 0) := congrArg Prod.fst hmem
      rw [hVeq]; exact ⟨hUcl.diff (hNcl 0), hU0ne⟩
    | succ n =>
      rw [hm] at hmem; simp only [lvlList, List.mem_map] at hmem
      obtain ⟨e, he, heq⟩ := hmem
      have hVeq : V i = e.1 \ layerUnion (seq (n + 1)) := congrArg Prod.fst heq.symm
      rw [hVeq]; exact ⟨(hseq_ok n e he).1.diff (hNcl (n + 1)), hseq_ne n e he⟩
  · intro i j hij
    by_cases hlv : lvl i = lvl j
    · cases hm : lvl i with
      | zero =>
        have h1 : i - cumLen len 0 < 1 := by simpa [len, lvlList, hm] using hoff_lt i
        have h2 : j - cumLen len 0 < 1 := by simpa [len, lvlList, ← hlv, hm] using hoff_lt j
        have hi0 : i = 0 := by
          have := hlvl_le i; rw [hm] at this; simp [cumLen] at h1 this; omega
        have hj0 : j = 0 := by
          have := hlvl_le j; rw [← hlv, hm] at this; simp [cumLen] at h2 this; omega
        exact (hij (hi0.trans hj0.symm)).elim
      | succ n =>
        have h1 : lvl i = n + 1 := hm
        have h2 : lvl j = n + 1 := hlv.symm.trans hm
        let ai := i - cumLen len (n + 1)
        let aj := j - cumLen len (n + 1)
        have hai : ai < (seq n).length := by simpa [len, lvlList, h1] using hoff_lt i
        have haj : aj < (seq n).length := by simpa [len, lvlList, h2] using hoff_lt j
        have hne_a : ai ≠ aj := by
          have hi1 := hlvl_le i; rw [h1] at hi1; have hj1 := hlvl_le j; rw [h2] at hj1; omega
        have hVi : V i = ((seq n)[ai]'hai).1 \ layerUnion (seq (n + 1)) := by
          simp [V, pair, h1, lvlList, ai]
        have hVj : V j = ((seq n)[aj]'haj).1 \ layerUnion (seq (n + 1)) := by
          simp [V, pair, h2, lvlList, aj]
        change Disjoint (V i) (V j)
        rw [hVi, hVj]
        have hdisj := List.pairwise_iff_getElem.1 (hseq_pair n)
        rcases lt_or_gt_of_ne hne_a with hlt | hgt
        · exact (hdisj ai aj hai haj hlt).mono Set.sdiff_subset Set.sdiff_subset
        · exact (hdisj aj ai haj hai hgt).symm.mono Set.sdiff_subset Set.sdiff_subset
    · have hsub_shell : ∀ m a, a ∈ lvlList m →
          (m = 0 ∧ a.1 ⊆ U \ layerUnion (seq 0)) ∨
          (∃ n, m = n + 1 ∧ a.1 ⊆ layerUnion (seq n) \ layerUnion (seq (n + 1))) := by
        intro m a ha
        cases m with
        | zero => simp only [lvlList, List.mem_singleton] at ha; exact Or.inl ⟨rfl, ha ▸ Subset.rfl⟩
        | succ n =>
          simp only [lvlList, List.mem_map] at ha
          obtain ⟨e, he, rfl⟩ := ha
          exact Or.inr ⟨n, rfl, sdiff_subset_sdiff_left fun y hy ↦ mem_iUnion₂.2 ⟨e, he, hy⟩⟩
      have hdisj_lt : ∀ {a b : ℕ}, lvl a < lvl b → Disjoint (V a) (V b) := fun {a b} hlt ↦ by
        rcases hsub_shell _ _ (hpair_mem a) with ⟨ha0, hVa⟩ | ⟨na, hna, hVa⟩
        · rcases hsub_shell _ _ (hpair_mem b) with ⟨hb0, _⟩ | ⟨nb, hnb, hVb⟩
          · omega
          · exact Set.disjoint_left.2 fun y hya hyb ↦
              (hVa hya).2 (hN_antitone (Nat.zero_le nb) (hVb hyb).1)
        · rcases hsub_shell _ _ (hpair_mem b) with ⟨hb0, _⟩ | ⟨nb, hnb, hVb⟩
          · omega
          · exact Set.disjoint_left.2 fun y hya hyb ↦
              (hVa hya).2 (hN_antitone (show na + 1 ≤ nb by omega) (hVb hyb).1)
      rcases lt_or_gt_of_ne hlv with hlt | hgt
      · exact hdisj_lt hlt
      · exact (hdisj_lt hgt).symm
  · ext u
    simp only [mem_iUnion, Set.mem_sdiff]
    constructor
    · rintro ⟨i, hui⟩
      have hmem := hpair_mem i
      cases hm : lvl i with
      | zero =>
        rw [hm] at hmem; simp only [lvlList, List.mem_singleton] at hmem
        have hVeq : V i = U \ layerUnion (seq 0) := congrArg Prod.fst hmem
        rw [hVeq] at hui; exact ⟨hui.1, fun huK ↦ hui.2 (hseq_cov 0 huK)⟩
      | succ n =>
        rw [hm] at hmem; simp only [lvlList, List.mem_map] at hmem
        obtain ⟨e, he, heq⟩ := hmem
        have hVeq : V i = e.1 \ layerUnion (seq (n + 1)) := congrArg Prod.fst heq.symm
        rw [hVeq] at hui
        exact ⟨(hseq_ok n e he).2.1 hui.1, fun huK ↦ hui.2 (hseq_cov (n + 1) huK)⟩
    · rintro ⟨huU, huK⟩
      by_cases hu0 : u ∈ layerUnion (seq 0)
      · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hKcmp.isClosed.isOpen_compl u huK
        obtain ⟨m₀, hm₀⟩ := exists_nat_one_div_lt hδ
        have hex_out : ∃ m, u ∉ layerUnion (seq m) := by
          refine ⟨m₀, fun hum ↦ ?_⟩
          obtain ⟨e, he, hue⟩ := mem_iUnion₂.1 hum
          have hdist : dist u e.2.val < 1 / (m₀ + 1 : ℝ) := (hseq_ok m₀ e he).2.2.2 hue
          exact hball (by rw [mem_ball, dist_comm]; exact hdist.trans hm₀) e.2.property
        let m := Nat.find hex_out
        have hm_out : u ∉ layerUnion (seq m) := Nat.find_spec hex_out
        cases hm : m with
        | zero => exact (hm_out (hm ▸ hu0)).elim
        | succ n =>
          have hu_in : u ∈ layerUnion (seq n) :=
            not_not.1 (Nat.find_min hex_out (show n < m by omega))
          obtain ⟨e, he, hue⟩ := mem_iUnion₂.1 hu_in
          obtain ⟨a, ha, rfl⟩ := List.getElem_of_mem he
          let i := cumLen len (n + 1) + a
          have hi_lvl : lvl i = n + 1 := hlvl_eq (Nat.le_add_right _ _) (by
            have hstep' : cumLen len (n + 1 + 1) = cumLen len (n + 1) + (seq n).length := by
              change cumLen len (n + 1) + (lvlList (n + 1)).length = _; simp [lvlList]
            omega)
          have hVi : V i = ((seq n)[a]'ha).1 \ layerUnion (seq (n + 1)) := by
            have hoff : i - cumLen len (n + 1) = a := Nat.add_sub_cancel_left _ _
            simp [V, pair, hi_lvl, hoff, lvlList]
          exact ⟨i, hVi.symm ▸ ⟨hue, hm ▸ hm_out⟩⟩
      · have h0_lvl : lvl 0 = 0 := hlvl_eq (le_refl 0) (by simpa [cumLen] using hlen_pos 0)
        have hV0 : V 0 = U \ layerUnion (seq 0) := by simp [V, pair, h0_lvl, cumLen, lvlList]
        exact ⟨0, hV0.symm ▸ ⟨huU, hu0⟩⟩
  · intro ε hε
    obtain ⟨n₀, hn₀⟩ := exists_nat_one_div_lt hε
    refine ⟨cumLen len (n₀ + 1), fun i hi u hu ↦ ?_⟩
    have hlv_ge : n₀ + 1 ≤ lvl i := by
      by_contra hlt
      have h2 : cumLen len (lvl i + 1) ≤ cumLen len (n₀ + 1) :=
        (cumLen_strictMono hlen_pos).monotone (by omega)
      have h3 := hlvl_lt i; omega
    obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le hlv_ge
    have hlv_eq : lvl i = (n₀ + n) + 1 := by omega
    have hmem := hpair_mem i; rw [hlv_eq] at hmem; simp only [lvlList, List.mem_map] at hmem
    obtain ⟨e, he, heq⟩ := hmem
    have hVeq : V i = e.1 \ layerUnion (seq (n₀ + n + 1)) := by change (pair i).1 = _; rw [← heq]
    have hpeq : p i = e.2 := by change (pair i).2 = _; rw [← heq]
    rw [hVeq] at hu; rw [hpeq]
    have hdist : dist u e.2.val < 1 / ((n₀ + n : ℕ) + 1 : ℝ) := (hseq_ok (n₀ + n) e he).2.2.2 hu.1
    have hle : (1 : ℝ) / ((n₀ + n : ℕ) + 1 : ℝ) ≤ 1 / (n₀ + 1 : ℝ) :=
      one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
    exact (hdist.trans_le hle).trans hn₀
  · intro x ε hε
    obtain ⟨n₀, hn₀⟩ := exists_nat_one_div_lt hε
    have hpick : ∀ n : ℕ, n₀ ≤ n → ∃ i : ℕ, lvl i = n + 1 ∧ dist (p i).val x.val < ε := by
      intro n hn
      obtain ⟨e, he, hxe⟩ := mem_iUnion₂.1 (hseq_cov n x.property)
      obtain ⟨a, ha, rfl⟩ := List.getElem_of_mem he
      let i := cumLen len (n + 1) + a
      have hi_lvl : lvl i = n + 1 := hlvl_eq (Nat.le_add_right _ _) (by
        have hstep' : cumLen len (n + 1 + 1) = cumLen len (n + 1) + (seq n).length := by
          change cumLen len (n + 1) + (lvlList (n + 1)).length = _; simp [lvlList]
        omega)
      have hpi : p i = ((seq n)[a]'ha).2 := by
        have hoff : i - cumLen len (n + 1) = a := Nat.add_sub_cancel_left _ _
        simp [p, pair, hi_lvl, hoff, lvlList]
      refine ⟨i, hi_lvl, ?_⟩
      rw [hpi, dist_comm]
      have hdist : dist x.val ((seq n)[a]'ha).2.val < 1 / (n + 1 : ℝ) :=
        (hseq_ok n _ he).2.2.2 hxe
      have hle : (1 : ℝ) / (n + 1 : ℝ) ≤ 1 / (n₀ + 1 : ℝ) :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
      exact (hdist.trans_le hle).trans hn₀
    let f : ℕ → ℕ := fun k ↦ (hpick (n₀ + k) (Nat.le_add_right n₀ k)).choose
    have hf_inj : Injective f := fun k₁ k₂ hEq ↦ by
      have h1 := (hpick (n₀ + k₁) (Nat.le_add_right n₀ k₁)).choose_spec.1
      have h2 := (hpick (n₀ + k₂) (Nat.le_add_right n₀ k₂)).choose_spec.1
      change lvl (f k₁) = n₀ + k₁ + 1 at h1; change lvl (f k₂) = n₀ + k₂ + 1 at h2
      rw [hEq] at h1; omega
    refine (infinite_range_of_injective hf_inj).mono fun i hi ↦ ?_
    obtain ⟨k, rfl⟩ := hi
    exact (hpick (n₀ + k) (Nat.le_add_right n₀ k)).choose_spec.2

/-- Every compact subset `K` of a nonempty clopen set `U` enlarges to a nonempty compact subset
`C ⊆ U` with no isolated points. -/
private theorem exists_cantor_superset_of_compact {Y : Type*} [MetricSpace Y]
    [SigmaCompactSpace Y] [NowhereLocallyCompactSpace Y] [ZeroDimensionalSpace Y]
    [SecondCountableTopology Y] (hnc : ∀ U : Set Y, IsOpen U → U.Nonempty → ¬U.Countable)
    {U K : Set Y} (hUcl : IsClopen U) (hUne : U.Nonempty) (hKcmp : IsCompact K) (hKU : K ⊆ U) :
    ∃ C : Set Y, K ⊆ C ∧ C ⊆ U ∧ IsCompact C ∧ C.Nonempty ∧ ¬HasIsolatedPoint C := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | hKne
  · obtain ⟨C, hCU, hCcmp, hCne, hnoiso⟩ := exists_cantor_subset_of_isClopen hnc hUcl hUne
    exact ⟨C, empty_subset C, hCU, hCcmp, hCne, hnoiso⟩
  · obtain ⟨V, p, hVok, -, hVcov, hVtail, hp_inf⟩ :=
      exists_shell_partition hUcl hKcmp hKne hKU
    have hexC : ∀ i, ∃ C : Set Y, C ⊆ V i ∧ IsCompact C ∧ C.Nonempty ∧ ¬HasIsolatedPoint C :=
      fun i ↦ exists_cantor_subset_of_isClopen hnc (hVok i).1 (hVok i).2
    choose Cs hCs_sub hCs_cmp hCs_ne hCs_noiso using hexC
    let C : Set Y := K ∪ ⋃ i, Cs i
    have hCU : C ⊆ U := by
      refine union_subset hKU (iUnion_subset fun i ↦ (hCs_sub i).trans ?_)
      have : V i ⊆ U \ K := hVcov ▸ subset_iUnion V i
      exact this.trans Set.sdiff_subset
    have hCcmp : IsCompact C := by
      rw [isCompact_iff_finite_subcover]
      intro ι O hOo hOcov
      obtain ⟨F₀, hF₀⟩ := hKcmp.elim_finite_subcover O hOo (subset_union_left.trans hOcov)
      let O₀ : Set Y := ⋃ a ∈ F₀, O a
      have hO₀o : IsOpen O₀ := isOpen_biUnion fun a _ ↦ hOo a
      obtain ⟨ε, hε, hball⟩ := exists_eps_ball_subset_of_compact_subset_open hKcmp hO₀o hF₀
      obtain ⟨N, hN⟩ := hVtail ε hε
      have hfin : ∀ i < N, ∃ F : Finset ι, Cs i ⊆ ⋃ a ∈ F, O a := fun i _ ↦
        (hCs_cmp i).elim_finite_subcover O hOo
          ((subset_iUnion Cs i).trans (subset_union_right.trans hOcov))
      let F : Finset ι := F₀ ∪ (Finset.range N).biUnion fun i ↦
        if hi : i < N then (hfin i hi).choose else ∅
      refine ⟨F, fun y hyC ↦ ?_⟩
      rcases hyC with hyK | hyU
      · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 (hF₀ hyK)
        exact mem_iUnion₂.2 ⟨a, Finset.mem_union_left _ ha, hya⟩
      · obtain ⟨i, hyi⟩ := mem_iUnion.1 hyU
        by_cases hi : i < N
        · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 ((hfin i hi).choose_spec hyi)
          refine mem_iUnion₂.2 ⟨a, Finset.mem_union_right _ ?_, hya⟩
          exact Finset.mem_biUnion.2 ⟨i, Finset.mem_range.2 hi, by simpa [hi] using ha⟩
        · have hyO₀ : y ∈ O₀ :=
            hball (p i).val (p i).property (hN i (not_lt.1 hi) y (hCs_sub i hyi))
          obtain ⟨a, ha, hya⟩ := mem_iUnion₂.1 hyO₀
          exact mem_iUnion₂.2 ⟨a, Finset.mem_union_left _ ha, hya⟩
    have hCnoiso : ¬HasIsolatedPoint C := by
      rintro ⟨⟨x, hxC⟩, hopen⟩
      rw [isOpen_induced_iff] at hopen
      obtain ⟨W, hWo, hWpre⟩ := hopen
      have hxW : x ∈ W := by
        have h : (⟨x, hxC⟩ : C) ∈ Subtype.val ⁻¹' W := by rw [hWpre]; exact mem_singleton _
        exact h
      rcases hxC with hxK | hxU
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x hxW
        obtain ⟨N, hN⟩ := hVtail (ε / 2) (half_pos hε)
        have hinf := hp_inf ⟨x, hxK⟩ (ε / 2) (half_pos hε)
        obtain ⟨i, hi_dist, hi_ge⟩ := (hinf.sdiff (Set.finite_lt_nat N)).nonempty
        have hige : N ≤ i := not_lt.1 hi_ge
        obtain ⟨y, hyCi⟩ := hCs_ne i
        have hyVi : y ∈ V i := hCs_sub i hyCi
        have hyC : y ∈ C := Or.inr (mem_iUnion.2 ⟨i, hyCi⟩)
        have hyW : y ∈ W := by
          apply hball
          rw [mem_ball]
          have h1 : dist y (p i).val < ε / 2 := hN i hige y hyVi
          have h2 : dist (p i).val x < ε / 2 := hi_dist
          linarith [dist_triangle y (p i).val x]
        have hy_eq : (⟨y, hyC⟩ : C) = ⟨x, Or.inl hxK⟩ := by
          have h : (⟨y, hyC⟩ : C) ∈ ({(⟨x, Or.inl hxK⟩ : C)} : Set C) := by
            rw [← hWpre]; exact hyW
          exact mem_singleton_iff.1 h
        have hyx : y = x := congrArg Subtype.val hy_eq
        have hy_notK : y ∉ K := ((hVcov ▸ subset_iUnion V i) hyVi).2
        exact hy_notK (hyx ▸ hxK)
      · obtain ⟨i, hxi⟩ := mem_iUnion.1 hxU
        apply hCs_noiso i
        refine ⟨⟨x, hxi⟩, ?_⟩
        rw [isOpen_induced_iff]
        refine ⟨W, hWo, ?_⟩
        ext ⟨y, hyi⟩
        simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
        constructor
        · intro hyW
          have hyC : y ∈ C := Or.inr (mem_iUnion.2 ⟨i, hyi⟩)
          have h : (⟨y, hyC⟩ : C) ∈ ({(⟨x, Or.inr hxU⟩ : C)} : Set C) := by
            rw [← hWpre]; exact hyW
          exact congrArg Subtype.val (mem_singleton_iff.1 h)
        · intro hyx
          exact hyx ▸ hxW
    exact ⟨C, subset_union_left, hCU, hCcmp, hKne.mono subset_union_left, hCnoiso⟩

/-- Back-and-forth permutation matching two dense-with-multiplicity attachment sequences `p : ℕ → K`
and `q : ℕ → L` across a homeomorphism `h : K ≃ₜ L` so that both `dist (q (π i)) (h (p i)) → 0`
and `dist (p i) (h.symm (q (π i))) → 0`. -/
private theorem exists_nat_equiv_matching {K : Type u} {L : Type v}
    [MetricSpace K] [MetricSpace L] (h : K ≃ₜ L) (p : ℕ → K) (q : ℕ → L)
    (hp : ∀ x : K, ∀ ε > 0, {i : ℕ | dist (p i) x < ε}.Infinite)
    (hq : ∀ y : L, ∀ ε > 0, {j : ℕ | dist (q j) y < ε}.Infinite) :
    ∃ π : ℕ ≃ ℕ,
      (∀ ε > 0, ∃ N, ∀ i ≥ N, dist (q (π i)) (h (p i)) < ε) ∧
      (∀ ε > 0, ∃ N, ∀ i ≥ N, dist (p i) (h.symm (q (π i))) < ε) := by
  classical
  have hnotMem_fst : ∀ S : List (ℕ × ℕ), ∃ i : ℕ, i ∉ S.map Prod.fst := fun S ↦
    ((infinite_univ.sdiff (S.map Prod.fst).toFinset.finite_toSet).nonempty).imp fun i hi ↦
      by simpa using hi.2
  have hnotMem_snd : ∀ S : List (ℕ × ℕ), ∃ j : ℕ, j ∉ S.map Prod.snd := fun S ↦
    ((infinite_univ.sdiff (S.map Prod.snd).toFinset.finite_toSet).nonempty).imp fun j hj ↦
      by simpa using hj.2
  have hpick_j : ∀ (n : ℕ) (S : List (ℕ × ℕ)) (i : ℕ),
      ∃ j : ℕ, j ∉ S.map Prod.snd ∧
        dist (q j) (h (p i)) < 1 / (n / 2 + 1 : ℝ) ∧
        dist (p i) (h.symm (q j)) < 1 / (n / 2 + 1 : ℝ) := by
    intro n S i
    have hε : (0 : ℝ) < 1 / (n / 2 + 1 : ℝ) := by positivity
    obtain ⟨δ, hδ, hcont⟩ := Metric.continuousAt_iff.1 h.symm.continuous.continuousAt _ hε
    have hδ' : 0 < min δ (1 / (n / 2 + 1 : ℝ)) := lt_min hδ hε
    have hinf := hq (h (p i)) (min δ (1 / (n / 2 + 1 : ℝ))) hδ'
    obtain ⟨j, hj_dist, hj_not⟩ := (hinf.sdiff (S.map Prod.snd).toFinset.finite_toSet).nonempty
    refine ⟨j, by simpa using hj_not, lt_of_lt_of_le hj_dist (min_le_right _ _), ?_⟩
    rw [dist_comm]
    have h1 := hcont (lt_of_lt_of_le hj_dist (min_le_left _ _))
    simpa using h1
  have hpick_i : ∀ (n : ℕ) (S : List (ℕ × ℕ)) (j : ℕ),
      ∃ i : ℕ, i ∉ S.map Prod.fst ∧
        dist (q j) (h (p i)) < 1 / (n / 2 + 1 : ℝ) ∧
        dist (p i) (h.symm (q j)) < 1 / (n / 2 + 1 : ℝ) := by
    intro n S j
    have hε : (0 : ℝ) < 1 / (n / 2 + 1 : ℝ) := by positivity
    obtain ⟨δ, hδ, hcont⟩ := Metric.continuousAt_iff.1 h.continuous.continuousAt _ hε
    have hδ' : 0 < min δ (1 / (n / 2 + 1 : ℝ)) := lt_min hδ hε
    have hinf := hp (h.symm (q j)) (min δ (1 / (n / 2 + 1 : ℝ))) hδ'
    obtain ⟨i, hi_dist, hi_not⟩ := (hinf.sdiff (S.map Prod.fst).toFinset.finite_toSet).nonempty
    refine ⟨i, by simpa using hi_not, ?_, lt_of_lt_of_le hi_dist (min_le_right _ _)⟩
    rw [dist_comm]
    have h1 := hcont (lt_of_lt_of_le hi_dist (min_le_left _ _))
    simpa using h1
  let step : ℕ → List (ℕ × ℕ) → List (ℕ × ℕ) := fun n S ↦
    if n % 2 = 0 then
      let i := Nat.find (hnotMem_fst S)
      (i, (hpick_j n S i).choose) :: S
    else
      let j := Nat.find (hnotMem_snd S)
      ((hpick_i n S j).choose, j) :: S
  let S : ℕ → List (ℕ × ℕ) := Nat.rec [] step
  have hS_mono : ∀ {m n : ℕ}, m ≤ n → ∀ x ∈ S m, x ∈ S n := by
    intro m n hmn
    induction hmn with
    | refl => exact fun _ h ↦ h
    | step _ ih =>
      intro x hx
      have h1 := ih x hx
      change x ∈ step _ (S _)
      dsimp [step]
      split_ifs <;> exact List.mem_cons_of_mem _ h1
  have hS_inj : ∀ n, ∀ a ∈ S n, ∀ b ∈ S n, (a.1 = b.1 → a = b) ∧ (a.2 = b.2 → a = b) := by
    intro n
    induction n with
    | zero => intro a ha; cases ha
    | succ n ih =>
      have hnew : ∀ {i j}, i ∉ (S n).map Prod.fst → j ∉ (S n).map Prod.snd →
          ∀ a ∈ (i, j) :: S n, ∀ b ∈ (i, j) :: S n, (a.1 = b.1 → a = b) ∧ (a.2 = b.2 → a = b) := by
        intro i j hi hj a ha b hb
        rcases List.mem_cons.1 ha with rfl | ha' <;> rcases List.mem_cons.1 hb with rfl | hb'
        · exact ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩
        · exact ⟨fun h1 ↦ (hi (List.mem_map.2 ⟨b, hb', h1.symm⟩)).elim,
            fun h2 ↦ (hj (List.mem_map.2 ⟨b, hb', h2.symm⟩)).elim⟩
        · exact ⟨fun h1 ↦ (hi (List.mem_map.2 ⟨a, ha', h1⟩)).elim,
            fun h2 ↦ (hj (List.mem_map.2 ⟨a, ha', h2⟩)).elim⟩
        · exact ih a ha' b hb'
      change ∀ a ∈ step n (S n), ∀ b ∈ step n (S n), _
      dsimp [step]
      split_ifs with hev
      · exact hnew (Nat.find_spec (hnotMem_fst (S n))) (hpick_j n (S n) _).choose_spec.1
      · exact hnew (hpick_i n (S n) _).choose_spec.1 (Nat.find_spec (hnotMem_snd (S n)))
  have hS_step_dist : ∀ n a, a ∈ S (n + 1) → a ∉ S n →
      dist (q a.2) (h (p a.1)) < 1 / (n / 2 + 1 : ℝ) ∧
      dist (p a.1) (h.symm (q a.2)) < 1 / (n / 2 + 1 : ℝ) := by
    intro n a ha han
    change a ∈ step n (S n) at ha
    dsimp [step] at ha
    split_ifs at ha with hev
    · rcases List.mem_cons.1 ha with rfl | ha'
      · exact (hpick_j n (S n) _).choose_spec.2
      · exact (han ha').elim
    · rcases List.mem_cons.1 ha with rfl | ha'
      · exact (hpick_i n (S n) _).choose_spec.2
      · exact (han ha').elim
  have hdom : ∀ i : ℕ, ∃ j, (i, j) ∈ S (2 * i + 1) := by
    intro i
    induction i using Nat.strong_induction_on with
    | ind i ih =>
      by_cases hi : i ∈ (S (2 * i)).map Prod.fst
      · obtain ⟨⟨i', j⟩, hmem, hi'⟩ := List.mem_map.1 hi
        dsimp only at hi'
        subst hi'
        exact ⟨j, hS_mono (Nat.le_succ _) _ hmem⟩
      · have hfind : Nat.find (hnotMem_fst (S (2 * i))) = i := by
          refine le_antisymm (Nat.find_min' _ hi) ?_
          by_contra hlt
          have hk : Nat.find (hnotMem_fst (S (2 * i))) < i := not_le.1 hlt
          obtain ⟨j', hj'⟩ := ih _ hk
          have hmem' : (Nat.find (hnotMem_fst (S (2 * i))), j') ∈ S (2 * i) :=
            hS_mono (show 2 * Nat.find (hnotMem_fst (S (2 * i))) + 1 ≤ 2 * i by omega) _ hj'
          exact Nat.find_spec (hnotMem_fst (S (2 * i))) (List.mem_map.2 ⟨_, hmem', rfl⟩)
        refine ⟨(hpick_j (2 * i) (S (2 * i)) i).choose, ?_⟩
        change (i, _) ∈ step (2 * i) (S (2 * i))
        have hev : (2 * i) % 2 = 0 := by omega
        simp only [step, hev, ↓reduceIte, hfind]
        exact List.mem_cons_self
  have hcod : ∀ j : ℕ, ∃ i, (i, j) ∈ S (2 * j + 2) := by
    intro j
    induction j using Nat.strong_induction_on with
    | ind j ih =>
      by_cases hj : j ∈ (S (2 * j + 1)).map Prod.snd
      · obtain ⟨⟨i, j'⟩, hmem, hj'⟩ := List.mem_map.1 hj
        dsimp only at hj'
        subst hj'
        exact ⟨i, hS_mono (Nat.le_succ _) _ hmem⟩
      · have hfind : Nat.find (hnotMem_snd (S (2 * j + 1))) = j := by
          refine le_antisymm (Nat.find_min' _ hj) ?_
          by_contra hlt
          have hk : Nat.find (hnotMem_snd (S (2 * j + 1))) < j := not_le.1 hlt
          obtain ⟨i', hi'⟩ := ih _ hk
          have hmem' : (i', Nat.find (hnotMem_snd (S (2 * j + 1)))) ∈ S (2 * j + 1) :=
            hS_mono (show 2 * Nat.find (hnotMem_snd (S (2 * j + 1))) + 2 ≤ 2 * j + 1 by omega)
              _ hi'
          exact Nat.find_spec (hnotMem_snd (S (2 * j + 1))) (List.mem_map.2 ⟨_, hmem', rfl⟩)
        refine ⟨(hpick_i (2 * j + 1) (S (2 * j + 1)) j).choose, ?_⟩
        change (_, j) ∈ step (2 * j + 1) (S (2 * j + 1))
        have hodd : (2 * j + 1) % 2 ≠ 0 := by omega
        simp only [step, hodd, ↓reduceIte, hfind]
        exact List.mem_cons_self
  let toFun : ℕ → ℕ := fun i ↦ (hdom i).choose
  let invFun : ℕ → ℕ := fun j ↦ (hcod j).choose
  have hto_mem : ∀ i, (i, toFun i) ∈ S (2 * i + 1) := fun i ↦ (hdom i).choose_spec
  have hinv_mem : ∀ j, (invFun j, j) ∈ S (2 * j + 2) := fun j ↦ (hcod j).choose_spec
  have hleft : LeftInverse invFun toFun := fun i ↦ by
    let n := max (2 * i + 1) (2 * toFun i + 2)
    have h1 := hS_mono (le_max_left (2 * i + 1) (2 * toFun i + 2)) _ (hto_mem i)
    have h2 := hS_mono (le_max_right (2 * i + 1) (2 * toFun i + 2)) _ (hinv_mem (toFun i))
    exact congrArg Prod.fst ((hS_inj n _ h2 _ h1).2 rfl)
  have hright : RightInverse invFun toFun := fun j ↦ by
    let n := max (2 * invFun j + 1) (2 * j + 2)
    have h1 := hS_mono (le_max_left (2 * invFun j + 1) (2 * j + 2)) _ (hto_mem (invFun j))
    have h2 := hS_mono (le_max_right (2 * invFun j + 1) (2 * j + 2)) _ (hinv_mem j)
    exact congrArg Prod.snd ((hS_inj n _ h1 _ h2).1 rfl)
  let π : ℕ ≃ ℕ := ⟨toFun, invFun, hleft, hright⟩
  have htail : ∀ ε > 0, ∃ N, ∀ i ≥ N,
      dist (q (π i)) (h (p i)) < ε ∧ dist (p i) (h.symm (q (π i))) < ε := by
    intro ε hε
    obtain ⟨M, hM⟩ := exists_nat_one_div_lt hε
    let N : ℕ := ((S (2 * M)).map Prod.fst).foldr max 0 + 1
    have hlt_N : ∀ a ∈ S (2 * M), a.1 < N := by
      have hfold : ∀ (L : List ℕ) (x : ℕ), x ∈ L → x ≤ L.foldr max 0 := by
        intro L
        induction L with
        | nil => intro _ hx; cases hx
        | cons y ys ih =>
          intro x hx
          rcases List.mem_cons.1 hx with rfl | hx'
          · exact le_max_left _ _
          · exact (ih x hx').trans (le_max_right _ _)
      intro a ha
      exact Nat.lt_succ_of_le (hfold _ a.1 (List.mem_map.2 ⟨a, ha, rfl⟩))
    refine ⟨N, fun i hi ↦ ?_⟩
    have hnotM : (i, π i) ∉ S (2 * M) := fun hmem ↦ (not_lt_of_ge hi) (hlt_N _ hmem)
    have hex_t : ({n : ℕ | (i, π i) ∈ S n}).Nonempty := ⟨2 * i + 1, hto_mem i⟩
    obtain ⟨t, ht_mem, ht_min⟩ := wellFounded_lt.has_min {n : ℕ | (i, π i) ∈ S n} hex_t
    have ht_gt : 2 * M < t := by
      by_contra hle
      exact hnotM (hS_mono (not_lt.1 hle) _ ht_mem)
    obtain ⟨r, rfl⟩ : ∃ r, t = r + 1 := ⟨t - 1, by omega⟩
    have hr_not : (i, π i) ∉ S r := fun hmem ↦ ht_min r hmem (Nat.lt_succ_self r)
    have hd := hS_step_dist r (i, π i) ht_mem hr_not
    have hle : (1 : ℝ) / (r / 2 + 1 : ℝ) ≤ 1 / (M + 1 : ℝ) := by
      refine one_div_le_one_div_of_le (by positivity) ?_
      have hMr : (2 * M : ℝ) ≤ (r : ℝ) := by exact_mod_cast (show 2 * M ≤ r by omega)
      linarith
    exact ⟨(hd.1.trans_le hle).trans hM, (hd.2.trans_le hle).trans hM⟩
  exact ⟨π, fun ε hε ↦ (htail ε hε).imp fun N hN i hi ↦ (hN i hi).1,
    fun ε hε ↦ (htail ε hε).imp fun N hN i hi ↦ (hN i hi).2⟩

/-- A node in the back-and-forth tree: a pair of nonempty clopen subsets `U ⊆ X` and `W ⊆ Y`. -/
private structure TreeNode (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y] where
  U : Set X
  W : Set Y
  hU : IsClopen U
  hUne : U.Nonempty
  hW : IsClopen W
  hWne : W.Nonempty

/-- One step of the back-and-forth decomposition at a node `(U, W)` at depth `d`. -/
private structure StepData {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y]
    (d : ℕ) (nd : TreeNode X Y) where
  K : Set X
  L : Set Y
  hKsub : K ⊆ nd.U
  hLsub : L ⊆ nd.W
  h : K ≃ₜ L
  child : ℕ → TreeNode X Y
  hUdisj : Pairwise (Disjoint on fun i ↦ (child i).U)
  hWdisj : Pairwise (Disjoint on fun i ↦ (child i).W)
  hUcov : (⋃ i, (child i).U) = nd.U \ K
  hWcov : (⋃ i, (child i).W) = nd.W \ L
  p : ℕ → K
  q : ℕ → L
  hptail : ∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ u ∈ (child i).U, dist u (p i).val < ε
  hqtail : ∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ w ∈ (child i).W, dist w (q i).val < ε
  hmatchY : ∀ ε > 0, ∃ N, ∀ i ≥ N, dist (q i).val (h (p i)).val < ε
  hmatchX : ∀ ε > 0, ∃ N, ∀ i ≥ N, dist (p i).val (h.symm (q i)).val < ε
  hA : ∀ [SigmaCompactSpace X], d % 2 = 0 → compactCovering X (d / 2) ∩ nd.U ⊆ K
  hB : ∀ [SigmaCompactSpace Y], d % 2 = 1 → compactCovering Y (d / 2) ∩ nd.W ⊆ L

/-- Existence of a back-and-forth step at any tree node `(U, W)` and depth `d`. -/
private theorem exists_stepData {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y]
    [SigmaCompactSpace X] [NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X]
    [SigmaCompactSpace Y] [NowhereLocallyCompactSpace Y] [ZeroDimensionalSpace Y]
    [SecondCountableTopology Y]
    (hncX : ∀ U : Set X, IsOpen U → U.Nonempty → ¬U.Countable)
    (hncY : ∀ W : Set Y, IsOpen W → W.Nonempty → ¬W.Countable)
    (d : ℕ) (nd : TreeNode X Y) : Nonempty (StepData d nd) := by
  have hKL : ∃ (K : Set X) (L : Set Y),
      K ⊆ nd.U ∧ IsCompact K ∧ K.Nonempty ∧ ¬HasIsolatedPoint K ∧
      L ⊆ nd.W ∧ IsCompact L ∧ L.Nonempty ∧ ¬HasIsolatedPoint L ∧
      (d % 2 = 0 → compactCovering X (d / 2) ∩ nd.U ⊆ K) ∧
      (d % 2 = 1 → compactCovering Y (d / 2) ∩ nd.W ⊆ L) := by
    by_cases hev : d % 2 = 0
    · obtain ⟨K, hAK, hKU, hKcmp, hKne, hKnoiso⟩ := exists_cantor_superset_of_compact hncX
        nd.hU nd.hUne ((isCompact_compactCovering X (d / 2)).inter_right nd.hU.isClosed)
        inter_subset_right
      obtain ⟨L, hLW, hLcmp, hLne, hLnoiso⟩ := exists_cantor_subset_of_isClopen hncY nd.hW nd.hWne
      exact ⟨K, L, hKU, hKcmp, hKne, hKnoiso, hLW, hLcmp, hLne, hLnoiso,
        fun _ ↦ hAK, fun hodd ↦ by omega⟩
    · obtain ⟨L, hBL, hLW, hLcmp, hLne, hLnoiso⟩ := exists_cantor_superset_of_compact hncY
        nd.hW nd.hWne ((isCompact_compactCovering Y (d / 2)).inter_right nd.hW.isClosed)
        inter_subset_right
      obtain ⟨K, hKU, hKcmp, hKne, hKnoiso⟩ := exists_cantor_subset_of_isClopen hncX nd.hU nd.hUne
      exact ⟨K, L, hKU, hKcmp, hKne, hKnoiso, hLW, hLcmp, hLne, hLnoiso,
        fun h0 ↦ (hev h0).elim, fun _ ↦ hBL⟩
  obtain ⟨K, L, hKU, hKcmp, hKne, hKnoiso, hLW, hLcmp, hLne, hLnoiso, hA, hB⟩ := hKL
  have _ : CompactSpace K := isCompact_iff_compactSpace.mp hKcmp
  have _ : ZeroDimensionalSpace K := zeroDimensionalSpace_subtype K
  have _ : Nonempty K := hKne.to_subtype
  have _ : CompactSpace L := isCompact_iff_compactSpace.mp hLcmp
  have _ : ZeroDimensionalSpace L := zeroDimensionalSpace_subtype L
  have _ : Nonempty L := hLne.to_subtype
  obtain ⟨eK⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
      (X := K) hKnoiso
  obtain ⟨eL⟩ :=
    PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
      (X := L) hLnoiso
  let h : K ≃ₜ L := eK.trans eL.symm
  obtain ⟨V, p, hVok, hVdisj, hVcov, hVtail, hp_inf⟩ :=
    exists_shell_partition nd.hU hKcmp hKne hKU
  obtain ⟨Z, q₀, hZok, hZdisj, hZcov, hZtail, hq_inf⟩ :=
    exists_shell_partition nd.hW hLcmp hLne hLW
  obtain ⟨π, hmatchY, hmatchX⟩ := exists_nat_equiv_matching h p q₀ hp_inf hq_inf
  have hZtail' : ∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ w ∈ Z (π i), dist w (q₀ (π i)).val < ε := by
    intro ε hε
    obtain ⟨M, hM⟩ := hZtail ε hε
    let N := ((Finset.range M).image π.symm).sup id + 1
    refine ⟨N, fun i hi ↦ hM (π i) ?_⟩
    by_contra hlt
    have hmem : i ∈ (Finset.range M).image π.symm :=
      Finset.mem_image.2 ⟨π i, Finset.mem_range.2 (not_le.1 hlt), π.symm_apply_apply i⟩
    have hle : i ≤ ((Finset.range M).image π.symm).sup id := Finset.le_sup (f := id) hmem
    omega
  refine ⟨{
    K := K
    L := L
    hKsub := hKU
    hLsub := hLW
    h := h
    child := fun i ↦ ⟨V i, Z (π i), (hVok i).1, (hVok i).2, (hZok (π i)).1, (hZok (π i)).2⟩
    hUdisj := hVdisj
    hWdisj := fun i j hij ↦ hZdisj (π.injective.ne hij)
    hUcov := hVcov
    hWcov := by
      rw [← hZcov]
      ext w
      simp only [mem_iUnion]
      exact ⟨fun ⟨i, hi⟩ ↦ ⟨π i, hi⟩, fun ⟨j, hj⟩ ↦ ⟨π.symm j, by simpa using hj⟩⟩
    p := p
    q := fun i ↦ q₀ (π i)
    hptail := hVtail
    hqtail := hZtail'
    hmatchY := hmatchY
    hmatchX := hmatchX
    hA := fun h0 ↦ hA h0
    hB := fun h1 ↦ hB h1
  }⟩

/-- Tree-suffix and depth-cover invariants for one side of the back-and-forth decomposition. -/
private theorem tree_side_invariants {Z : Type*} (U K : List ℕ → Set Z)
    (hKsub : ∀ s, K s ⊆ U s)
    (hdisj : ∀ s, Pairwise (Disjoint on fun i ↦ U (i :: s)))
    (hcov : ∀ s, (⋃ i, U (i :: s)) = U s \ K s) :
    (∀ (t : List ℕ) (k : ℕ), U t ⊆ U (t.drop k)) ∧
    (∀ {z : Z} {s t : List ℕ}, z ∈ U s → z ∈ K t →
      s.length ≤ t.length ∧ t.drop (t.length - s.length) = s) ∧
    (∀ {z : Z} {s t : List ℕ}, z ∈ K s → z ∈ K t → s = t) ∧
    (∀ (z : Z) (d : ℕ), z ∈ U [] →
      (∃ s : List ℕ, s.length < d ∧ z ∈ K s) ∨ (∃ s : List ℕ, s.length = d ∧ z ∈ U s)) := by
  have hchild : ∀ (s : List ℕ) (i : ℕ), U (i :: s) ⊆ U s \ K s :=
    fun s i ↦ hcov s ▸ subset_iUnion (fun j ↦ U (j :: s)) i
  have hdrop : ∀ (t : List ℕ) (k : ℕ), U t ⊆ U (t.drop k) := by
    intro t
    induction t with
    | nil => intro k; simp
    | cons i r ih =>
      intro k
      cases k with
      | zero => exact Subset.rfl
      | succ k => simpa using (hchild r i).trans (Set.sdiff_subset.trans (ih k))
  have hdrop_diff : ∀ (t : List ℕ) (k : ℕ), 0 < k → k ≤ t.length →
      U t ⊆ U (t.drop k) \ K (t.drop k) := by
    intro t k hk hlen
    obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
    have hdrop_ne : t.drop m ≠ [] := by simp [List.drop_eq_nil_iff]; omega
    obtain ⟨i, r, hcons⟩ := List.exists_cons_of_ne_nil hdrop_ne
    have hr : t.drop (m + 1) = r := by rw [← List.drop_drop, hcons]; rfl
    rw [hr]
    exact (hdrop t m).trans (hcons ▸ hchild r i)
  have hsameLen : ∀ {s t : List ℕ}, s.length = t.length → s ≠ t → Disjoint (U s) (U t) := by
    intro s
    induction s with
    | nil =>
      intro t hlen hne
      cases t with
      | nil => exact (hne rfl).elim
      | cons _ _ => simp at hlen
    | cons i s ih =>
      intro t hlen hne
      cases t with
      | nil => simp at hlen
      | cons j t =>
        by_cases hst : s = t
        · subst hst; exact hdisj s (fun h ↦ hne (by rw [h]))
        · exact (ih (by simpa using hlen) hst).mono
            ((hchild s i).trans Set.sdiff_subset) ((hchild t j).trans Set.sdiff_subset)
  have hsuffix : ∀ {z : Z} {s t : List ℕ}, z ∈ U s → z ∈ K t →
      s.length ≤ t.length ∧ t.drop (t.length - s.length) = s := by
    intro z s t hzs hzt
    by_cases hle : s.length ≤ t.length
    · refine ⟨hle, ?_⟩
      by_contra hne
      have hlen : (t.drop (t.length - s.length)).length = s.length := by simp; omega
      exact Set.disjoint_left.1 (hsameLen hlen hne)
        (hdrop t (t.length - s.length) (hKsub t hzt)) hzs
    · exfalso
      have hmem := hdrop_diff s (s.length - t.length) (by omega) (Nat.sub_le _ _) hzs
      have hlen : (s.drop (s.length - t.length)).length = t.length := by simp; omega
      by_cases heq : s.drop (s.length - t.length) = t
      · have hnot := hmem.2; rw [heq] at hnot; exact hnot hzt
      · exact Set.disjoint_left.1 (hsameLen hlen heq) hmem.1 (hKsub t hzt)
  have huniq : ∀ {z : Z} {s t : List ℕ}, z ∈ K s → z ∈ K t → s = t := fun {z s t} hzs hzt ↦ by
    have h1 := hsuffix (hKsub s hzs) hzt
    have h2 := hsuffix (hKsub t hzt) hzs
    have hlen : t.length - s.length = 0 := by omega
    simpa [hlen] using h1.2.symm
  have hdepth : ∀ (z : Z) (d : ℕ), z ∈ U [] →
      (∃ s : List ℕ, s.length < d ∧ z ∈ K s) ∨ (∃ s : List ℕ, s.length = d ∧ z ∈ U s) := by
    intro z d hz0
    induction d with
    | zero => exact Or.inr ⟨[], rfl, hz0⟩
    | succ d ih =>
      rcases ih with ⟨s, hs, hz⟩ | ⟨s, hs, hz⟩
      · exact Or.inl ⟨s, Nat.lt_succ_of_lt hs, hz⟩
      · by_cases hzK : z ∈ K s
        · exact Or.inl ⟨s, by omega, hzK⟩
        · have hz' : z ∈ ⋃ i, U (i :: s) := (hcov s).symm ▸ ⟨hz, hzK⟩
          obtain ⟨i, hi⟩ := mem_iUnion.1 hz'
          exact Or.inr ⟨i :: s, by simp [hs], hi⟩
  exact ⟨hdrop, hsuffix, huniq, hdepth⟩

/-- Continuity of a map glued from homeomorphisms `h s : K s ≃ₜ L s` along a matched shell tree. -/
private theorem continuous_of_shell_match {X : Type u} {Y : Type v}
    [MetricSpace X] [MetricSpace Y]
    (U : List ℕ → Set X) (W : List ℕ → Set Y) (K : List ℕ → Set X) (L : List ℕ → Set Y)
    (h : ∀ s, K s ≃ₜ L s) (p : ∀ s, ℕ → K s) (q : ∀ s, ℕ → L s)
    (f : X → Y) (idx : X → List ℕ)
    (hUcl : ∀ s, IsClopen (U s)) (hKsub : ∀ s, K s ⊆ U s)
    (hUcov : ∀ s, (⋃ i, U (i :: s)) = U s \ K s)
    (hidx : ∀ x, x ∈ K (idx x))
    (hfeq : ∀ {s : List ℕ} {x : X} (hx : x ∈ K s), f x = (h s ⟨x, hx⟩).val)
    (hfmaps : ∀ {s : List ℕ} {x : X}, x ∈ U s → f x ∈ W s)
    (hptail : ∀ s, ∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ u ∈ U (i :: s), dist u (p s i).val < ε)
    (hqtail : ∀ s, ∀ ε > 0, ∃ N, ∀ i ≥ N, ∀ w ∈ W (i :: s), dist w (q s i).val < ε)
    (hmatch : ∀ s, ∀ ε > 0, ∃ N, ∀ i ≥ N, dist (q s i).val (h s (p s i)).val < ε) :
    Continuous f := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [Metric.continuousAt_iff]
  intro δ hδ
  let s := idx x
  have hxK : x ∈ K s := hidx x
  obtain ⟨η, hη, hhcont⟩ := Metric.continuousAt_iff.1
    ((h s).continuous.continuousAt (x := ⟨x, hxK⟩)) (δ / 3) (by positivity)
  obtain ⟨N₁, hN₁⟩ := hptail s (η / 2) (half_pos hη)
  obtain ⟨N₂, hN₂⟩ := hqtail s (δ / 3) (by positivity)
  obtain ⟨N₃, hN₃⟩ := hmatch s (δ / 3) (by positivity)
  let N₀ := max N₁ (max N₂ N₃)
  let M : Set X := (U s ∩ ball x (η / 2)) \ ⋃ i ∈ Finset.range N₀, U (i :: s)
  have hMo : IsOpen M :=
    ((hUcl s).isOpen.inter isOpen_ball).sdiff
      (isClosed_biUnion_finset fun i _ ↦ (hUcl (i :: s)).isClosed)
  have hxM : x ∈ M := by
    refine ⟨⟨hKsub s hxK, mem_ball_self (half_pos hη)⟩, fun hmem ↦ ?_⟩
    obtain ⟨i, -, hxi⟩ := mem_iUnion₂.1 hmem
    exact ((hUcov s ▸ subset_iUnion (fun j ↦ U (j :: s)) i) hxi).2 hxK
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hMo x hxM
  refine ⟨r, hr, fun u hu ↦ ?_⟩
  have huM : u ∈ M := hball hu
  by_cases huK : u ∈ K s
  · have h1 : dist (⟨u, huK⟩ : K s) ⟨x, hxK⟩ < η := lt_trans huM.1.2 (half_lt_self hη)
    rw [hfeq huK, hfeq hxK]
    exact lt_trans (hhcont h1) (by linarith)
  · have hu' : u ∈ ⋃ i, U (i :: s) := (hUcov s).symm ▸ ⟨huM.1.1, huK⟩
    obtain ⟨i, hui⟩ := mem_iUnion.1 hu'
    have hi_ge : N₀ ≤ i := by
      by_contra hlt
      exact huM.2 (mem_iUnion₂.2 ⟨i, Finset.mem_range.2 (not_le.1 hlt), hui⟩)
    have h1 : dist u (p s i).val < η / 2 := hN₁ i (le_trans (le_max_left _ _) hi_ge) u hui
    have hpx : dist (p s i) ⟨x, hxK⟩ < η := by
      change dist (p s i).val x < η
      have hux : dist u x < η / 2 := huM.1.2
      linarith [dist_triangle_left (p s i).val x u]
    have hd1 : dist (h s (p s i)).val (f x) < δ / 3 := by rw [hfeq hxK]; exact hhcont hpx
    have hd2 : dist (q s i).val (h s (p s i)).val < δ / 3 :=
      hN₃ i (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hi_ge)
    have hd3 : dist (f u) (q s i).val < δ / 3 :=
      hN₂ i (le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hi_ge)
        (f u) (hfmaps hui)
    linarith [dist_triangle (f u) (q s i).val (f x),
      dist_triangle (q s i).val (h s (p s i)).val (f x)]

/-- Any two nonempty, `σ`-compact, nowhere locally compact, nowhere countable, zero-dimensional,
second-countable metric spaces are homeomorphic. -/
private theorem nonempty_homeomorph_of_metric_sigmaCompact_nowhereLocallyCompact_nowhereCountable
    {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y]
    [SigmaCompactSpace X] [NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X] [Nonempty X]
    [SigmaCompactSpace Y] [NowhereLocallyCompactSpace Y] [ZeroDimensionalSpace Y]
    [SecondCountableTopology Y] [Nonempty Y]
    (hncX : ∀ U : Set X, IsOpen U → U.Nonempty → ¬U.Countable)
    (hncY : ∀ W : Set Y, IsOpen W → W.Nonempty → ¬W.Countable) :
    Nonempty (X ≃ₜ Y) := by
  classical
  let root : TreeNode X Y :=
    ⟨univ, univ, isClopen_univ, univ_nonempty, isClopen_univ, univ_nonempty⟩
  let pickStep : (d : ℕ) → (nd : TreeNode X Y) → StepData d nd :=
    fun d nd ↦ Classical.choice (exists_stepData hncX hncY d nd)
  let node : List ℕ → TreeNode X Y :=
    List.rec root (fun i s nd ↦ (pickStep s.length nd).child i)
  let sd : ∀ s : List ℕ, StepData s.length (node s) := fun s ↦ pickStep s.length (node s)
  obtain ⟨hU_drop, hK_suffix, hK_uniq, hX_depth⟩ := tree_side_invariants
    (fun s ↦ (node s).U) (fun s ↦ (sd s).K) (fun s ↦ (sd s).hKsub)
    (fun s ↦ (sd s).hUdisj) (fun s ↦ (sd s).hUcov)
  obtain ⟨hW_drop, hL_suffix, hL_uniq, hY_depth⟩ := tree_side_invariants
    (fun s ↦ (node s).W) (fun s ↦ (sd s).L) (fun s ↦ (sd s).hLsub)
    (fun s ↦ (sd s).hWdisj) (fun s ↦ (sd s).hWcov)
  have hX_cov : ∀ x : X, ∃ s : List ℕ, x ∈ (sd s).K := fun x ↦ by
    have hx : x ∈ ⋃ n, compactCovering X n := (iUnion_compactCovering X).symm ▸ mem_univ x
    obtain ⟨n, hxn⟩ := mem_iUnion.1 hx
    rcases hX_depth x (2 * n) trivial with ⟨s, -, hxs⟩ | ⟨s, hs, hxs⟩
    · exact ⟨s, hxs⟩
    · refine ⟨s, (sd s).hA (by omega) ⟨?_, hxs⟩⟩
      have hdiv : s.length / 2 = n := by omega
      rwa [hdiv]
  have hY_cov : ∀ y : Y, ∃ s : List ℕ, y ∈ (sd s).L := fun y ↦ by
    have hy : y ∈ ⋃ n, compactCovering Y n := (iUnion_compactCovering Y).symm ▸ mem_univ y
    obtain ⟨n, hyn⟩ := mem_iUnion.1 hy
    rcases hY_depth y (2 * n + 1) trivial with ⟨s, -, hys⟩ | ⟨s, hs, hys⟩
    · exact ⟨s, hys⟩
    · refine ⟨s, (sd s).hB (by omega) ⟨?_, hys⟩⟩
      have hdiv : s.length / 2 = n := by omega
      rwa [hdiv]
  let idxX : X → List ℕ := fun x ↦ (hX_cov x).choose
  let idxY : Y → List ℕ := fun y ↦ (hY_cov y).choose
  have hidxX : ∀ x, x ∈ (sd (idxX x)).K := fun x ↦ (hX_cov x).choose_spec
  have hidxY : ∀ y, y ∈ (sd (idxY y)).L := fun y ↦ (hY_cov y).choose_spec
  let f : X → Y := fun x ↦ ((sd (idxX x)).h ⟨x, hidxX x⟩).val
  let g : Y → X := fun y ↦ ((sd (idxY y)).h.symm ⟨y, hidxY y⟩).val
  have hf_eq : ∀ {s : List ℕ} {x : X} (hx : x ∈ (sd s).K), f x = ((sd s).h ⟨x, hx⟩).val :=
    fun {s x} hx ↦ by
      have heq : idxX x = s := hK_uniq (hidxX x) hx
      dsimp only [f]; revert hx; rw [← heq]; intro _; rfl
  have hg_eq : ∀ {s : List ℕ} {y : Y} (hy : y ∈ (sd s).L), g y = ((sd s).h.symm ⟨y, hy⟩).val :=
    fun {s y} hy ↦ by
      have heq : idxY y = s := hL_uniq (hidxY y) hy
      dsimp only [g]; revert hy; rw [← heq]; intro _; rfl
  have hfg_left : LeftInverse g f := fun x ↦ by
    have hfx : f x ∈ (sd (idxX x)).L := ((sd (idxX x)).h ⟨x, hidxX x⟩).property
    rw [hg_eq hfx]
    exact congrArg Subtype.val ((sd (idxX x)).h.symm_apply_apply ⟨x, hidxX x⟩)
  have hfg_right : RightInverse g f := fun y ↦ by
    have hgy : g y ∈ (sd (idxY y)).K := ((sd (idxY y)).h.symm ⟨y, hidxY y⟩).property
    rw [hf_eq hgy]
    exact congrArg Subtype.val ((sd (idxY y)).h.apply_symm_apply ⟨y, hidxY y⟩)
  have hf_maps : ∀ {s : List ℕ} {x : X}, x ∈ (node s).U → f x ∈ (node s).W := fun {s x} hxs ↦ by
    have hsuf := hK_suffix hxs (hidxX x)
    have hfx : f x ∈ (node (idxX x)).W :=
      (sd (idxX x)).hLsub ((sd (idxX x)).h ⟨x, hidxX x⟩).property
    exact hsuf.2 ▸ hW_drop (idxX x) ((idxX x).length - s.length) hfx
  have hg_maps : ∀ {s : List ℕ} {y : Y}, y ∈ (node s).W → g y ∈ (node s).U := fun {s y} hys ↦ by
    have hsuf := hL_suffix hys (hidxY y)
    have hgy : g y ∈ (node (idxY y)).U :=
      (sd (idxY y)).hKsub ((sd (idxY y)).h.symm ⟨y, hidxY y⟩).property
    exact hsuf.2 ▸ hU_drop (idxY y) ((idxY y).length - s.length) hgy
  have hf_cont : Continuous f := continuous_of_shell_match
    (fun s ↦ (node s).U) (fun s ↦ (node s).W) (fun s ↦ (sd s).K) (fun s ↦ (sd s).L)
    (fun s ↦ (sd s).h) (fun s ↦ (sd s).p) (fun s ↦ (sd s).q) f idxX
    (fun s ↦ (node s).hU) (fun s ↦ (sd s).hKsub) (fun s ↦ (sd s).hUcov)
    hidxX hf_eq hf_maps (fun s ↦ (sd s).hptail) (fun s ↦ (sd s).hqtail) (fun s ↦ (sd s).hmatchY)
  have hg_cont : Continuous g := continuous_of_shell_match
    (fun s ↦ (node s).W) (fun s ↦ (node s).U) (fun s ↦ (sd s).L) (fun s ↦ (sd s).K)
    (fun s ↦ (sd s).h.symm) (fun s ↦ (sd s).q) (fun s ↦ (sd s).p) g idxY
    (fun s ↦ (node s).hW) (fun s ↦ (sd s).hLsub) (fun s ↦ (sd s).hWcov)
    hidxY hg_eq hg_maps (fun s ↦ (sd s).hqtail) (fun s ↦ (sd s).hptail) (fun s ↦ (sd s).hmatchX)
  exact ⟨⟨⟨f, g, hfg_left, hfg_right⟩, hf_cont, hg_cont⟩⟩

end AlexandroffUrysohnHelpers

/-! ### Main Alexandroff–Urysohn characterisation theorems -/

section AlexandroffUrysohn

variable {X : Type u} [TopologicalSpace X]

/-- **Alexandroff–Urysohn (1928) characterisation of `(ℕ → Bool) × ℚ`**: every nonempty `σ`-compact,
nowhere locally compact, zero-dimensional, second-countable `T₁` space whose nonempty open subsets
are uncountable is homeomorphic to `(ℕ → Bool) × ℚ`. -/
theorem nonempty_homeomorph_cantorSet_prod_rat_of_nowhereCountable
    [SigmaCompactSpace X] [NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X] [T1Space X] [Nonempty X]
    (hnc : ∀ U : Set X, IsOpen U → U.Nonempty → ¬U.Countable) :
    Nonempty (X ≃ₜ ((ℕ → Bool) × ℚ)) := by
  have _ : T2Space X := t2Space_of_zeroDimensional_t1
  have _ : RegularSpace X := regularSpace_of_zeroDimensional
  have _ : MetrizableSpace X := TopologicalSpace.metrizableSpace_of_t3_secondCountable X
  let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have _ : SigmaCompactSpace ((ℕ → Bool) × ℚ) := sigmaCompactSpace_cantorSet_prod_rat
  have _ : NowhereLocallyCompactSpace ((ℕ → Bool) × ℚ) :=
    nowhereLocallyCompactSpace_cantorSet_prod_rat
  have _ : ZeroDimensionalSpace ((ℕ → Bool) × ℚ) := zeroDimensionalSpace_cantorSet_prod_rat
  have _ : RegularSpace ((ℕ → Bool) × ℚ) := regularSpace_of_zeroDimensional
  have _ : MetrizableSpace ((ℕ → Bool) × ℚ) :=
    TopologicalSpace.metrizableSpace_of_t3_secondCountable ((ℕ → Bool) × ℚ)
  let _ : MetricSpace ((ℕ → Bool) × ℚ) := TopologicalSpace.metrizableSpaceMetric ((ℕ → Bool) × ℚ)
  exact nonempty_homeomorph_of_metric_sigmaCompact_nowhereLocallyCompact_nowhereCountable
    hnc nowhereCountable_cantorSet_prod_rat

/-- **Alexandroff–Urysohn (1928) characterisation of `(ℕ → Bool) × ℚ`** (homogeneous form): every
uncountable, `σ`-compact, nowhere locally compact, zero-dimensional, second-countable, homogeneous
`T₁` space is homeomorphic to `(ℕ → Bool) × ℚ`. -/
theorem alexandroff_urysohn_cantorSet_prod_rat
    [SigmaCompactSpace X] [NowhereLocallyCompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X] [T1Space X] [HomogeneousSpace X]
    (hunc : ¬Countable X) :
    Nonempty (X ≃ₜ ((ℕ → Bool) × ℚ)) := by
  have _ : Nonempty X := by
    by_contra hne
    rw [not_nonempty_iff] at hne
    exact hunc inferInstance
  have hnc : ∀ U : Set X, IsOpen U → U.Nonempty → ¬U.Countable := by
    intro U hUo ⟨x₀, hx₀⟩ hUcnt
    have hex : ∀ x : X, ∃ h : X ≃ₜ X, h x₀ = x := fun x ↦ HomogeneousSpace.out x₀ x
    choose φ hφ using hex
    let V : X → Set X := fun x ↦ φ x '' U
    have hVo : ∀ x, IsOpen (V x) := fun x ↦ (φ x).isOpenMap U hUo
    have hVcov : univ ⊆ ⋃ x : X, V x := fun x _ ↦
      mem_iUnion.2 ⟨x, x₀, hx₀, hφ x⟩
    obtain ⟨T, hTcnt, hTcov⟩ :=
      LindelofSpace.isLindelof_univ.elim_countable_subcover V hVo hVcov
    have huniv_cnt : (univ : Set X).Countable :=
      (hTcnt.biUnion fun x _ ↦ hUcnt.image (φ x)).mono hTcov
    exact hunc (countable_univ_iff.mp huniv_cnt)
  exact nonempty_homeomorph_cantorSet_prod_rat_of_nowhereCountable hnc

end AlexandroffUrysohn

end TopologyByExample.Characterisations
