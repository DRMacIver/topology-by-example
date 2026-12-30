/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.Main
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The generic composant dichotomy fails

Main result: `disproved`, a refutation of TBE-OP-1243 (Solecki, Question 4.8). The dichotomy
would imply that every Borel union of composants of a metrizable indecomposable continuum is
meagre or comeagre, since both model equivalence relations satisfy such a zero-one law. That
contradicts the counterexample in `KuratowskiComposants`.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1243

/-- A zero-one law on a generalised Cantor space: a Borel set closed under finite changes of
coordinates is meagre or comeagre. -/
lemma isMeagre_or_compl_of_finite_change {κ : Type*} [Countable κ] (S : Set (κ → Bool))
    (hS : @MeasurableSet _ (borel (κ → Bool)) S)
    (hinv : ∀ a b : κ → Bool, {i | a i ≠ b i}.Finite → a ∈ S → b ∈ S) :
    IsMeagre S ∨ IsMeagre Sᶜ := by
  classical
  let : MeasurableSpace (κ → Bool) := borel (κ → Bool)
  have : BorelSpace (κ → Bool) := ⟨rfl⟩
  refine or_iff_not_imp_left.2 fun hnm => ?_
  obtain ⟨V, hVo, hSV⟩ := hS.residualEq_isOpen
  have hVS : IsMeagre (V \ S) := by
    refine Filter.mem_of_superset hSV fun x hx => ?_
    have hx' : x ∈ S ↔ x ∈ V := hx
    exact fun h => h.2 (hx'.2 h.1)
  have hVne : V.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    refine hnm (Filter.mem_of_superset hSV fun x hx => ?_)
    have hx' : x ∈ S ↔ x ∈ (∅ : Set (κ → Bool)) := hx
    exact fun h => hx'.1 h
  let flip : Finset κ → (κ → Bool) ≃ₜ (κ → Bool) := fun F =>
    Homeomorph.piCongrRight fun i =>
      (Equiv.toHomeomorphOfDiscrete
        (if i ∈ F then Equiv.swap false true else Equiv.refl Bool))
  have hflip : ∀ F x i, flip F x i = if i ∈ F then !x i else x i := by
    intro F x i
    change (if i ∈ F then Equiv.swap false true else Equiv.refl Bool) (x i) = _
    split_ifs
    · cases x i <;> simp
    · rfl
  have hdense : Dense (⋃ F, flip F '' V) := by
    rw [dense_iff_inter_open]
    rintro W hW ⟨w, hw⟩
    obtain ⟨v, hv⟩ := hVne
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hW w hw
    let F := I.filter fun i => v i ≠ w i
    refine ⟨flip F v, hsub fun i hi => ?_, mem_iUnion.2 ⟨F, mem_image_of_mem _ hv⟩⟩
    have : flip F v i = w i := by
      have hi' : i ∈ I := hi
      rw [hflip]
      by_cases h : v i = w i
      · simp [F, h]
      · have hF : i ∈ F := Finset.mem_filter.2 ⟨hi', h⟩
        simp only [hF, ↓reduceIte]
        revert h
        cases v i <;> cases w i <;> simp
    rw [this]
    exact (hu i hi).2
  have hopen : IsOpen (⋃ F, flip F '' V) :=
    isOpen_iUnion fun F => (flip F).isOpenMap _ hVo
  have h1 : IsMeagre (⋃ F, flip F '' V)ᶜ := by
    change (⋃ F, flip F '' V)ᶜᶜ ∈ residual _
    rw [compl_compl]
    exact residual_of_dense_open hopen hdense
  have h2 : IsMeagre (⋃ F, flip F '' (V \ S)) := by
    refine isMeagre_iUnion fun F => ?_
    rw [(flip F).image_eq_preimage_symm]
    exact hVS.preimage_of_isOpenMap (flip F).symm.continuous (flip F).symm.isOpenMap
  refine (h1.union h2).mono fun x hx => ?_
  by_cases hxV : x ∈ ⋃ F, flip F '' V
  · obtain ⟨F, y, hy, rfl⟩ := mem_iUnion.1 hxV
    refine Or.inr (mem_iUnion.2 ⟨F, mem_image_of_mem _ ⟨hy, fun hyS => hx ?_⟩⟩)
    refine hinv y _ (F.finite_toSet.subset fun i hi => ?_) hyS
    by_contra h
    exact hi (by simp [hflip, show i ∉ F from h])
  · exact Or.inl hxV

/-- The zero-one law for any space homeomorphic to a generalised Cantor space, for sets closed
under a relation which contains all finite changes of coordinates. -/
lemma isMeagre_or_compl_of_homeomorph {κ Y : Type*} [Countable κ] [TopologicalSpace Y]
    (e : (κ → Bool) ≃ₜ Y) (E : Y → Y → Prop)
    (hE : ∀ a b : κ → Bool, {i | a i ≠ b i}.Finite → E (e a) (e b))
    (B : Set Y) (hB : @MeasurableSet _ (borel Y) B) (hinv : ∀ a b, E a b → a ∈ B → b ∈ B) :
    IsMeagre B ∨ IsMeagre Bᶜ := by
  have hm : @MeasurableSet _ (borel (κ → Bool)) (e ⁻¹' B) := by
    let : MeasurableSpace (κ → Bool) := borel (κ → Bool)
    have : BorelSpace (κ → Bool) := ⟨rfl⟩
    let : MeasurableSpace Y := borel Y
    have : BorelSpace Y := ⟨rfl⟩
    exact e.continuous.measurable hB
  have back : ∀ T : Set Y, IsMeagre (e ⁻¹' T) → IsMeagre T := by
    intro T hT
    have := hT.preimage_of_isOpenMap e.symm.continuous e.symm.isOpenMap
    rwa [← preimage_comp, e.self_comp_symm, preimage_id] at this
  rcases isMeagre_or_compl_of_finite_change (e ⁻¹' B) hm
    (fun a b hab ha => hinv _ _ (hE a b hab) ha) with h | h
  · exact Or.inl (back _ h)
  · exact Or.inr (back _ h)

/-- A set which is Borel in the catalogue's sense is measurable for the Borel `σ`-algebra. -/
lemma measurableSet_of_isBorelSet {X : Type*} [TopologicalSpace X] {S : Set X}
    (h : RecentProgress2.IsBorelSet S) : @MeasurableSet X (borel X) S :=
  h {T | @MeasurableSet X (borel X) T}
    (fun _ hU => MeasurableSpace.measurableSet_generateFrom hU)
    (fun _ hA => MeasurableSet.compl (m := borel X) hA)
    (fun _ hf => MeasurableSet.iUnion (m := borel X) hf)

/-- The reduction step: a Borel composant-invariant set is meagre or comeagre as soon as the
composant relation on a comeagre invariant set has a category-preserving Borel model satisfying
the zero-one law. -/
lemma isMeagre_or_compl_of_model {C Y : Type*} [TopologicalSpace C] [TopologicalSpace Y]
    {U A : Set C} (hU : IsMeagre Uᶜ) (hA : RecentProgress2.IsBorelSet A)
    (hsat : ∀ x ∈ A, ∀ y : C, SameComposant x y → y ∈ A)
    (Φ : U ≃ Y) (hΦ : IsBorelMap Φ.symm) (hmg : ∀ S : Set U, IsMeagre S ↔ IsMeagre (Φ '' S))
    (E : Y → Y → Prop) (hrel : ∀ x y : U, SameComposant x.val y.val ↔ E (Φ x) (Φ y))
    (zeroOne : ∀ B : Set Y, @MeasurableSet _ (borel Y) B → (∀ a b, E a b → a ∈ B → b ∈ B) →
      IsMeagre B ∨ IsMeagre Bᶜ) :
    IsMeagre A ∨ IsMeagre Aᶜ := by
  set S : Set U := Subtype.val ⁻¹' A with hSdef
  have hmeas : @MeasurableSet _ (borel Y) (Φ '' S) := by
    rw [Φ.image_eq_preimage_symm]
    let : MeasurableSpace U := borel U
    have : BorelSpace U := ⟨rfl⟩
    let : MeasurableSpace C := borel C
    have : BorelSpace C := ⟨rfl⟩
    let : MeasurableSpace Y := borel Y
    have : BorelSpace Y := ⟨rfl⟩
    have hΦm : Measurable Φ.symm :=
      measurable_of_isOpen fun V hV => measurableSet_of_isBorelSet (hΦ V hV)
    exact hΦm (continuous_subtypeVal.measurable (measurableSet_of_isBorelSet hA))
  have hinv : ∀ a b, E a b → a ∈ Φ '' S → b ∈ Φ '' S := by
    rintro a b hab ⟨x, hx, rfl⟩
    refine ⟨Φ.symm b, ?_, Φ.apply_symm_apply b⟩
    exact hsat _ hx _ ((hrel x (Φ.symm b)).2 (by rwa [Φ.apply_symm_apply]))
  have key : ∀ T : Set C, IsMeagre (Subtype.val ⁻¹' T : Set U) → IsMeagre T := by
    intro T hT
    refine (hT.image_val.union hU).mono fun x hx => ?_
    by_cases hxU : x ∈ U
    · exact Or.inl ⟨⟨x, hxU⟩, hx, rfl⟩
    · exact Or.inr hxU
  rcases zeroOne _ hmeas hinv with h | h
  · exact Or.inl (key _ ((hmg S).2 h))
  · refine Or.inr (key _ ((hmg _).2 ?_))
    rwa [preimage_compl, image_compl_eq Φ.bijective]

/-- **TBE-OP-1243.** The generic composant equivalence relation of a metrizable indecomposable
continuum need not be `E₁` or `E₀ × I_{2^ℕ}`. -/
theorem disproved : ¬ SoleckiIndecomposableContinuumGenericComposantDichotomy := by
  intro h
  apply TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.disproved
  intro C _ A hmet hind hA hsat
  obtain ⟨U, -, hU, -, ⟨Φ, -, hΦ, hmg, hrel⟩ | ⟨Φ, -, hΦ, hmg, hrel⟩⟩ := h C hmet hind
  · refine isMeagre_or_compl_of_model hU hA hsat Φ hΦ hmg equivE1 hrel fun B hB hinv => ?_
    let e : (ℕ × ℕ → Bool) ≃ₜ (ℕ → ℕ → Bool) :=
      { toFun := curry
        invFun := uncurry
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := by
          exact continuous_pi fun n => continuous_pi fun m => continuous_apply (n, m)
        continuous_invFun := by
          exact continuous_pi fun p => (continuous_apply p.2).comp (continuous_apply p.1) }
    refine isMeagre_or_compl_of_homeomorph e equivE1 (fun a b hab => ?_) B hB hinv
    obtain ⟨N, hN⟩ := (hab.image Prod.fst).bddAbove
    refine ⟨N + 1, fun n hn => funext fun m => ?_⟩
    by_contra hne
    have : n ≤ N := hN ⟨(n, m), hne, rfl⟩
    lia
  · refine isMeagre_or_compl_of_model hU hA hsat Φ hΦ hmg (fun a b => equivE0 a.1 b.1) hrel
      fun B hB hinv => ?_
    refine isMeagre_or_compl_of_homeomorph
      (Homeomorph.sumArrowHomeomorphProdArrow (ι := ℕ) (ι' := ℕ) (X := Bool))
      (fun a b => equivE0 a.1 b.1) (fun a b hab => ?_) B hB hinv
    obtain ⟨N, hN⟩ := (hab.preimage (f := Sum.inl) Sum.inl_injective.injOn).bddAbove
    refine ⟨N + 1, fun n hn => ?_⟩
    change a (Sum.inl n) = b (Sum.inl n)
    by_contra hne
    have : n ≤ N := hN hne
    lia

end TopologyByExample.OpenProblems.Resolved.TbeOp1243
