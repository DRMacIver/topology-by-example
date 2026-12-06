/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch7
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch2.Part2
import Engelking.Ch4.Part1
import Engelking.Ch5.Part1
import Engelking.Ch6.Part1
import Engelking.Ch7.Part1

/-!
# `Engelking.Ch7.Part2` (part 2 of 4)

This module consolidates 24 items of the library, each in its own section, in dependency order:

* `Engelking.Ch7.S7_1.I7_1_4`
* `Engelking.Ch7.S7_1.I7_1_5`
* `Engelking.Ch7.S7_1.I7_1_6`
* `Engelking.Ch7.S7_1.I7_1_7`
* `Engelking.Ch7.S7_1.I7_1_8`
* `Engelking.Ch7.S7_1.I7_1_9`
* `Engelking.Ch7.S7_1.I7_1_D_Ind0_strongly_zero_dim`
* `Engelking.Ch7.S7_1.I7_1_D_dim_zero`
* `Engelking.Ch7.S7_1.I7_1_D_generalizations_remark`
* `Engelking.Ch7.S7_1.I7_1_D_shrinking_normal_remark`
* `Engelking.Ch7.S7_2.I7_2_1`
* `Engelking.Ch7.S7_2.I7_2_6`
* `Engelking.Ch7.S7_2.I7_2_7`
* `Engelking.Ch7.S7_2.I7_2_8`
* `Engelking.Ch7.S7_2.I7_2_12`
* `Engelking.Ch7.S7_2.I7_2_14`
* `Engelking.Ch7.S7_2.I7_2_3`
* `Engelking.Ch7.S7_2.I7_2_4`
* `Engelking.Ch7.S7_2.I7_2_D_paracompact_variants`
* `Engelking.Ch7.S7_2.I7_2_D_sigma_locally_finite_sum`
* `Engelking.Ch7.S7_3.I7_3_14`
* `Engelking.Ch7.S7_3.I7_3_15`
* `Engelking.Ch7.S7_3.I7_3_App_thm3`
* `Engelking.Ch7.S7_3.I7_3_App_sperner`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I7_1_4

open Set Topology
namespace Engelking

universe u

/-! Helpers. The book's argument is written once for an abstract class `𝒞` of sets (functionally
closed sets, or closed sets in a normal space). The class needs closure under finite unions and
intersections, and a separation property giving a real function equal to `0` on one set and `1`
on a disjoint one. -/

/-- The closure properties of a class of sets used in the swelling argument. -/
private structure SwellClass {X : Type u} [TopologicalSpace X] (𝒞 : Set X → Prop) : Prop where
  empty : 𝒞 ∅
  univ : 𝒞 Set.univ
  inter : ∀ A B : Set X, 𝒞 A → 𝒞 B → 𝒞 (A ∩ B)
  union : ∀ A B : Set X, 𝒞 A → 𝒞 B → 𝒞 (A ∪ B)
  le_half : ∀ g : X → ℝ, Continuous g → 𝒞 {x | g x ≤ 1 / 2}
  ge_half : ∀ g : X → ℝ, Continuous g → 𝒞 {x | 1 / 2 ≤ g x}
  sep : ∀ A B : Set X, 𝒞 A → 𝒞 B → Disjoint A B →
    ∃ g : X → ℝ, Continuous g ∧ (∀ x ∈ A, g x = 0) ∧ ∀ x ∈ B, g x = 1

private theorem biInter_mono {X : Type u} {ι : Type*} (M N : ι → Set X) (hMN : ∀ i, M i ⊆ N i)
    (T : Finset ι) : ⋂ i ∈ T, M i ⊆ ⋂ i ∈ T, N i :=
  fun _ hx => Set.mem_iInter₂.2 fun i hi => hMN i (Set.mem_iInter₂.1 hx i hi)

private theorem fc_of_real {X : Type u} [TopologicalSpace X] {A : Set X} {g : X → ℝ}
    (hg : Continuous g) (hA : A = g ⁻¹' {0}) : IsFunctionallyClosed A :=
  isFunctionallyClosed_iff_exists_real.2 ⟨g, hg, hA⟩

/-- The set `{g < 1/2}` is functionally open for continuous real `g`. -/
private theorem isFunctionallyOpen_lt_half {X : Type u} [TopologicalSpace X] {g : X → ℝ}
    (hg : Continuous g) : IsFunctionallyOpen {x | g x < 1 / 2} := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨fun x => max (1 / 2 - g x) 0, by fun_prop, ?_⟩
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
  constructor
  · intro h hz
    rw [max_eq_left (by linarith : (0 : ℝ) ≤ 1 / 2 - g x)] at hz
    linarith
  · intro h
    by_contra hc
    push Not at hc
    apply h
    rw [max_eq_right (by linarith : 1 / 2 - g x ≤ 0)]

/-- Functionally closed sets form a `SwellClass`. -/
private theorem swellClass_fc {X : Type u} [TopologicalSpace X] :
    SwellClass (fun A : Set X => IsFunctionallyClosed A) where
  empty := fc_of_real (g := fun _ => 1) continuous_const (by ext x; simp)
  univ := fc_of_real (g := fun _ => 0) continuous_const (by ext x; simp)
  inter := by
    intro A B hA hB
    obtain ⟨g1, hg1, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    obtain ⟨g2, hg2, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
    refine fc_of_real (g := fun x => g1 x ^ 2 + g2 x ^ 2) (by fun_prop) ?_
    ext x
    simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · rintro ⟨h1, h2⟩
      simp [h1, h2]
    · intro h
      have h1 : g1 x ^ 2 = 0 := by nlinarith [sq_nonneg (g1 x), sq_nonneg (g2 x)]
      have h2 : g2 x ^ 2 = 0 := by nlinarith [sq_nonneg (g1 x), sq_nonneg (g2 x)]
      exact ⟨(pow_eq_zero_iff two_ne_zero).1 h1, (pow_eq_zero_iff two_ne_zero).1 h2⟩
  union := by
    intro A B hA hB
    obtain ⟨g1, hg1, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hA
    obtain ⟨g2, hg2, rfl⟩ := isFunctionallyClosed_iff_exists_real.1 hB
    refine fc_of_real (g := fun x => g1 x * g2 x) (by fun_prop) ?_
    ext x
    simp [mul_eq_zero]
  le_half := fun g hg => fc_of_real (g := fun x => max (g x - 1 / 2) 0) (by fun_prop) (by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      rw [max_eq_right (by linarith : g x - 1 / 2 ≤ 0)]
    · intro h
      by_contra hc
      push Not at hc
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ g x - 1 / 2)] at h
      linarith)
  ge_half := fun g hg => fc_of_real (g := fun x => max (1 / 2 - g x) 0) (by fun_prop) (by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro h
      rw [max_eq_right (by linarith : 1 / 2 - g x ≤ 0)]
    · intro h
      by_contra hc
      push Not at hc
      rw [max_eq_left (by linarith : (0 : ℝ) ≤ 1 / 2 - g x)] at h
      linarith)
  sep := by
    intro A B hA hB hd
    obtain ⟨f, hf, hA', hB'⟩ :=
      exists_continuous_zero_set_eq_A_one_set_eq_B hA hB (Set.disjoint_iff_inter_eq_empty.1 hd)
    refine ⟨fun x => (f x : ℝ), continuous_subtypeVal.comp hf, ?_, ?_⟩
    · intro x hx
      rw [hA'] at hx
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
      simp [hx]
    · intro x hx
      rw [hB'] at hx
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx
      simp [hx]

/-- Closed sets of a normal space form a `SwellClass`. -/
private theorem swellClass_closed {X : Type u} [TopologicalSpace X] [NormalSpace X] :
    SwellClass (fun A : Set X => IsClosed A) where
  empty := isClosed_empty
  univ := isClosed_univ
  inter := fun _ _ hA hB => hA.inter hB
  union := fun _ _ hA hB => hA.union hB
  le_half := fun g hg => isClosed_le hg continuous_const
  ge_half := fun g hg => isClosed_le continuous_const hg
  sep := fun A B hA hB hd => by
    obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
    exact ⟨f, f.continuous, fun x hx => h0 hx, fun x hx => h1 hx⟩

/-- The first half of 7.1.4 for an abstract class: a swelling by sets `{g < 1/2}`. -/
private theorem swelling_core {X : Type u} [TopologicalSpace X] {𝒞 : Set X → Prop}
    (h : SwellClass 𝒞) {k : ℕ} (F : Fin k → Set X) (hF : ∀ i, 𝒞 (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧
      ∀ i, ∃ g : X → ℝ, Continuous g ∧ U i = {x | g x < 1 / 2} := by
  classical
  have hfin_inter : ∀ (K : Fin k → Set X), (∀ i, 𝒞 (K i)) →
      ∀ T : Finset (Fin k), 𝒞 (⋂ i ∈ T, K i) := by
    intro K hK T
    induction T using Finset.induction_on with
    | empty => simpa using h.univ
    | @insert a T _ ih =>
      rw [Finset.set_biInter_insert]
      exact h.inter _ _ (hK a) ih
  have hfin_union : ∀ (s : Finset (Finset (Fin k))) (A : Finset (Fin k) → Set X),
      (∀ T, 𝒞 (A T)) → 𝒞 (⋃ T ∈ s, A T) := by
    intro s A hA
    induction s using Finset.induction_on with
    | empty => simpa using h.empty
    | @insert a s _ ih =>
      rw [Finset.set_biUnion_insert]
      exact h.union _ _ (hA a) ih
  -- Invariant: after processing the indices in `P`, the sets `K i` form a swelling of `F`,
  -- processed sets are `{g ≤ 1/2}` with `g = 0` on `F i`, and unprocessed sets are `F i`.
  have key : ∀ P : Finset (Fin k), ∃ K : Fin k → Set X, (∀ i, 𝒞 (K i)) ∧
      (∀ i, i ∉ P → K i = F i) ∧
      (∀ i ∈ P, ∃ g : X → ℝ, Continuous g ∧ K i = {x | g x ≤ 1 / 2} ∧ ∀ x ∈ F i, g x = 0) ∧
      IsSwelling F K := by
    intro P
    induction P using Finset.induction_on with
    | empty =>
      refine ⟨F, hF, fun _ _ => rfl, fun i hi => absurd hi (Finset.notMem_empty i), ?_⟩
      unfold IsSwelling
      exact ⟨fun _ => subset_rfl, fun T => Iff.rfl⟩
    | @insert p P hp ih =>
      obtain ⟨K, hK, hKF, hKg, hKs⟩ := ih
      unfold IsSwelling at hKs
      -- the union of the intersections of `K` that miss `F p`
      obtain ⟨S, hSc, hSsub, hSdisj⟩ : ∃ S : Set X, 𝒞 S ∧
          (∀ T : Finset (Fin k), (⋂ i ∈ T, K i) ∩ F p = ∅ → ⋂ i ∈ T, K i ⊆ S) ∧
          ∀ x ∈ S, x ∉ F p := by
        refine ⟨⋃ T ∈ Finset.univ.filter (fun T : Finset (Fin k) => (⋂ i ∈ T, K i) ∩ F p = ∅),
          (⋂ i ∈ T, K i), hfin_union _ _ (fun T => hfin_inter K hK T), ?_, ?_⟩
        · intro T hT x hx
          exact Set.mem_iUnion₂.2 ⟨T, Finset.mem_filter.2 ⟨Finset.mem_univ T, hT⟩, hx⟩
        · intro x hx hxF
          obtain ⟨T, hT, hxT⟩ := Set.mem_iUnion₂.1 hx
          have hT' := (Finset.mem_filter.1 hT).2
          have hmem : x ∈ (⋂ i ∈ T, K i) ∩ F p := ⟨hxT, hxF⟩
          rw [hT'] at hmem
          exact Set.notMem_empty x hmem
      -- Urysohn function: `0` on `F p`, `1` on `S`
      obtain ⟨g, hgc, hg0, hg1⟩ := h.sep (F p) S (hF p) hSc
        (Set.disjoint_left.2 fun x hxF hxS => hSdisj x hxS hxF)
      set Kp : Set X := {x | g x ≤ 1 / 2} with hKp_def
      have hKp_mem : 𝒞 Kp := h.le_half g hgc
      have hFKp : ∀ x ∈ F p, x ∈ Kp := fun x hx => by
        show g x ≤ 1 / 2
        rw [hg0 x hx]
        norm_num
      have hcongr : ∀ T' : Finset (Fin k), (∀ i ∈ T', i ≠ p) →
          ⋂ i ∈ T', Function.update K p Kp i = ⋂ i ∈ T', K i := by
        intro T' hT'
        ext x
        simp only [Set.mem_iInter₂]
        exact ⟨fun H i hi => by
            have := H i hi
            rwa [Function.update_of_ne (hT' i hi)] at this,
          fun H i hi => by
            rw [Function.update_of_ne (hT' i hi)]
            exact H i hi⟩
      have hsplit : ∀ (T : Finset (Fin k)) (p : Fin k), p ∈ T →
          ∀ M : Fin k → Set X, ⋂ i ∈ T, M i = M p ∩ ⋂ i ∈ T.erase p, M i := by
        intro T p hpT M
        conv_lhs => rw [← Finset.insert_erase hpT]
        rw [Finset.set_biInter_insert]
      refine ⟨Function.update K p Kp, ?_, ?_, ?_, ?_⟩
      · intro i
        rcases eq_or_ne i p with rfl | hi
        · rw [Function.update_self]
          exact hKp_mem
        · rw [Function.update_of_ne hi]
          exact hK i
      · intro i hi
        have hip : i ≠ p := fun h' => hi (by rw [h']; exact Finset.mem_insert_self p P)
        rw [Function.update_of_ne hip]
        exact hKF i (fun h' => hi (Finset.mem_insert_of_mem h'))
      · intro i hi
        rcases Finset.mem_insert.1 hi with rfl | hiP
        · rw [Function.update_self]
          exact ⟨g, hgc, rfl, hg0⟩
        · have hip : i ≠ p := fun h' => hp (by rw [← h']; exact hiP)
          rw [Function.update_of_ne hip]
          exact hKg i hiP
      · unfold IsSwelling
        refine ⟨fun i => ?_, fun T => ?_⟩
        · by_cases hi : i = p
          · rw [hi, Function.update_self]
            exact fun x hx => hFKp x hx
          · rw [Function.update_of_ne hi]
            exact hKs.1 i
        · by_cases hpT : p ∈ T
          · have hA := hKs.2 T
            rw [hsplit T p hpT F, hsplit T p hpT K, hKF p hp] at hA
            rw [hsplit T p hpT F, hsplit T p hpT (Function.update K p Kp), Function.update_self,
              hcongr (T.erase p) (fun i hi => Finset.ne_of_mem_erase hi), hA]
            constructor
            · intro hFA
              refine Set.subset_empty_iff.1 (fun x hx => ?_)
              have hxS : x ∈ S := hSsub (T.erase p) (by rw [Set.inter_comm]; exact hFA) hx.2
              have h1 : g x = 1 := hg1 x hxS
              have h2 : g x ≤ 1 / 2 := hx.1
              exact False.elim (by linarith)
            · intro hKA
              exact Set.subset_empty_iff.1 (fun x hx => hKA.subset ⟨hFKp x hx.1, hx.2⟩)
          · rw [hcongr T (fun i hi h' => hpT (by rw [← h']; exact hi))]
            exact hKs.2 T
  obtain ⟨K, -, hKF, hKg, hKs⟩ := key Finset.univ
  unfold IsSwelling at hKs
  choose g hgc hgK hg0 using fun i => hKg i (Finset.mem_univ i)
  have hUK : ∀ i, {x | g i x < 1 / 2} ⊆ K i := fun i x (hx : g i x < 1 / 2) => by
    rw [hgK i]
    show g i x ≤ 1 / 2
    exact le_of_lt hx
  have hFU : ∀ i, F i ⊆ {x | g i x < 1 / 2} := fun i x hx => by
    show g i x < 1 / 2
    rw [hg0 i x hx]
    norm_num
  refine ⟨fun i => {x | g i x < 1 / 2}, ⟨hFU, fun T => ⟨fun h1 => ?_, fun h2 => ?_⟩⟩,
    fun i => ⟨g i, hgc i, rfl⟩⟩
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hUK T).trans ((hKs.2 T).1 h1).subset)
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hFU T).trans h2.subset)

/-- The second half of 7.1.4 for an abstract class: shrink the swelling inside the given open sets. -/
private theorem swelling_closure {X : Type u} [TopologicalSpace X] {𝒞 : Set X → Prop}
    (h : SwellClass 𝒞) {k : ℕ} (F V : Fin k → Set X) (hF : ∀ i, 𝒞 (F i))
    (hV : ∀ i, 𝒞 (V i)ᶜ) (hFV : ∀ i, F i ⊆ V i) (U : Fin k → Set X) (hU : IsSwelling F U)
    (hUg : ∀ i, ∃ g : X → ℝ, Continuous g ∧ U i = {x | g x < 1 / 2}) :
    ∃ U' : Fin k → Set X, IsSwelling F U' ∧
      (∀ i, ∃ g : X → ℝ, Continuous g ∧ U' i = {x | g x < 1 / 2}) ∧
      ∀ i, closure (U' i) ⊆ V i := by
  unfold IsSwelling at hU
  choose gU hgUc hgUe using hUg
  have hB : ∀ i, 𝒞 (U i ∩ V i)ᶜ := by
    intro i
    rw [compl_inter]
    refine h.union _ _ ?_ (hV i)
    have hc : (U i)ᶜ = {x | 1 / 2 ≤ gU i x} := by
      rw [hgUe i]
      ext x
      simp
    rw [hc]
    exact h.ge_half _ (hgUc i)
  have hsep : ∀ i, ∃ g : X → ℝ, Continuous g ∧ (∀ x ∈ F i, g x = 0) ∧
      ∀ x ∈ (U i ∩ V i)ᶜ, g x = 1 :=
    fun i => h.sep (F i) _ (hF i) (hB i)
      (Set.disjoint_left.2 fun x hxF hxB => hxB ⟨hU.1 i hxF, hFV i hxF⟩)
  choose g hgc hg0 hg1 using hsep
  have hsub : ∀ i, {x | g i x < 1 / 2} ⊆ U i := by
    intro i x hx
    by_contra hc
    have hxB : x ∈ (U i ∩ V i)ᶜ := fun hUV => hc hUV.1
    have h1 : g i x = 1 := hg1 i x hxB
    have h2 : g i x < 1 / 2 := hx
    linarith
  have hFnew : ∀ i, F i ⊆ {x | g i x < 1 / 2} := fun i x hx => by
    show g i x < 1 / 2
    rw [hg0 i x hx]
    norm_num
  refine ⟨fun i => {x | g i x < 1 / 2}, ⟨hFnew, fun T => ⟨fun h1 => ?_, fun h2 => ?_⟩⟩,
    fun i => ⟨g i, hgc i, rfl⟩, fun i => ?_⟩
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hsub T).trans ((hU.2 T).1 h1).subset)
  · exact Set.subset_empty_iff.1 ((biInter_mono _ _ hFnew T).trans h2.subset)
  · have hcl : closure {x | g i x < 1 / 2} ⊆ {x | g i x ≤ 1 / 2} :=
      closure_minimal (fun x hx => by
        show g i x ≤ 1 / 2
        have h' : g i x < 1 / 2 := hx
        exact le_of_lt h') (isClosed_le (hgc i) continuous_const)
    refine hcl.trans ?_
    intro x hx
    by_contra hc
    have hxB : x ∈ (U i ∩ V i)ᶜ := fun hUV => hc hUV.2
    have h1 : g i x = 1 := hg1 i x hxB
    have h2 : g i x ≤ 1 / 2 := hx
    linarith

/-- Engelking 7.1.4. In a topological space, every finite family of functionally closed sets has a
swelling consisting of functionally open sets. -/
theorem exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed {X : Type u} [TopologicalSpace X]
    {k : ℕ} (F : Fin k → Set X) (hF : ∀ i, IsFunctionallyClosed (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ ∀ i, IsFunctionallyOpen (U i) := by
  obtain ⟨U, hU, hUg⟩ := swelling_core swellClass_fc F hF
  refine ⟨U, hU, fun i => ?_⟩
  obtain ⟨g, hg, hUi⟩ := hUg i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a normal space, every finite family of closed sets has a swelling consisting
of functionally open sets. -/
theorem exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace {X : Type u}
    [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ} (F : Fin k → Set X)
    (hF : ∀ i, IsClosed (F i)) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ ∀ i, IsFunctionallyOpen (U i) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hUg⟩ := swelling_core (swellClass_closed (X := X)) F hF
  refine ⟨U, hU, fun i => ?_⟩
  obtain ⟨g, hg, hUi⟩ := hUg i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a topological space, given a finite family of functionally closed sets and a
finite family of functionally open sets each containing the corresponding closed set, some swelling
of the first family consists of functionally open sets whose closures lie in the second family. -/
theorem exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed {X : Type u}
    [TopologicalSpace X] {k : ℕ} (F V : Fin k → Set X) (hF : ∀ i, IsFunctionallyClosed (F i))
    (hV : ∀ i, IsFunctionallyOpen (V i)) (hFV : ∀ i, F i ⊆ V i) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ (∀ i, IsFunctionallyOpen (U i)) ∧
      ∀ i, closure (U i) ⊆ V i := by
  obtain ⟨U, hU, hUg⟩ := swelling_core swellClass_fc F hF
  obtain ⟨U', hU', hUg', hcl⟩ :=
    swelling_closure swellClass_fc F V hF hV hFV U hU hUg
  refine ⟨U', hU', fun i => ?_, hcl⟩
  obtain ⟨g, hg, hUi⟩ := hUg' i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

/-- Engelking 7.1.4. In a normal space, given a finite family of closed sets and a finite family of
open sets each containing the corresponding closed set, some swelling of the first family consists
of functionally open sets whose closures lie in the second family. -/
theorem exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace {X : Type u}
    [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ} (F V : Fin k → Set X)
    (hF : ∀ i, IsClosed (F i)) (hV : ∀ i, IsOpen (V i)) (hFV : ∀ i, F i ⊆ V i) :
    ∃ U : Fin k → Set X, IsSwelling F U ∧ (∀ i, IsFunctionallyOpen (U i)) ∧
      ∀ i, closure (U i) ⊆ V i := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hUg⟩ := swelling_core (swellClass_closed (X := X)) F hF
  have hVc : ∀ i, IsClosed (V i)ᶜ := fun i => (hV i).isClosed_compl
  obtain ⟨U', hU', hUg', hcl⟩ :=
    swelling_closure (swellClass_closed (X := X)) F V hF hVc hFV U hU hUg
  refine ⟨U', hU', fun i => ?_, hcl⟩
  obtain ⟨g, hg, hUi⟩ := hUg' i
  rw [hUi]
  exact isFunctionallyOpen_lt_half hg

end Engelking

end I7_1_4

section I7_1_5

open Set Topology
namespace Engelking

universe u

/-! Helpers. A swelling `V` of the complements `(U i)ᶜ` of a cover gives the closed shrinking
`F i = (V i)ᶜ`; the rest is bookkeeping with covers. -/

/-- A functionally closed set is closed. -/
private theorem shrink75_isClosed {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- Enlarging the members of a cover keeps it a cover. -/
private theorem shrink75_isCover_of_subset {S : Type*} {X : Type u} (A B : S → Set X)
    (hA : IsCover A) (hAB : ∀ s, A s ⊆ B s) : IsCover B := by
  unfold IsCover at hA ⊢
  refine Set.eq_univ_of_forall fun x => ?_
  have hx : x ∈ ⋃ s, A s := by
    rw [hA]
    exact Set.mem_univ x
  obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
  exact Set.mem_iUnion.2 ⟨s, hAB s hs⟩

/-- If `V` is a swelling of the complements of a cover `U`, then the complements of `V` form a
cover shrinking `U`. -/
private theorem shrink75_compl_of_swelling {X : Type u} [TopologicalSpace X] {k : ℕ}
    (U : Fin k → Set X) (hcov : IsCover U) (V : Fin k → Set X)
    (hV : IsSwelling (fun i => (U i)ᶜ) V) :
    IsCover (fun i => (V i)ᶜ) ∧ ∀ i, (V i)ᶜ ⊆ U i := by
  have hsub : ∀ i, (V i)ᶜ ⊆ U i := fun i x hx => by
    by_contra hu
    exact hx (hV.1 i hu)
  refine ⟨?_, hsub⟩
  have h0 : ⋂ i ∈ (Finset.univ : Finset (Fin k)), (fun i => (U i)ᶜ) i = ∅ := by
    unfold IsCover at hcov
    simp only [Finset.mem_univ, Set.iInter_true]
    rw [← Set.compl_iUnion, hcov, compl_univ]
  have h1 : ⋂ i ∈ (Finset.univ : Finset (Fin k)), V i = ∅ := (hV.2 Finset.univ).1 h0
  have h2 : ⋂ i, V i = ∅ := by simpa using h1
  unfold IsCover
  show ⋃ i, (V i)ᶜ = univ
  rw [← Set.compl_iInter, h2, compl_empty]

/-- Engelking 7.1.5. A finite functionally open cover of a topological space has a functionally closed
shrinking and a functionally open shrinking, nested so that each functionally closed member lies in the
corresponding functionally open member, whose closure lies in the original cover member. -/
theorem exists_shrinkings_of_isFunctionallyOpenCover {X : Type u} [TopologicalSpace X]
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ (∀ i, IsFunctionallyClosed (F i)) ∧
      IsShrinking U W ∧ (∀ i, IsFunctionallyOpen (W i)) ∧
      ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  obtain ⟨V, hV, hVo⟩ := exists_swelling_isFunctionallyOpen_of_isFunctionallyClosed
    (fun i => (U i)ᶜ) (fun i => hU.2 i)
  obtain ⟨hFc, hFU⟩ := shrink75_compl_of_swelling U hU.1 V hV
  obtain ⟨W, hW, hWo, hWcl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed
      (fun i => (V i)ᶜ) U (fun i => hVo i) hU.2 hFU
  exact ⟨fun i => (V i)ᶜ, W, ⟨hFc, hFU⟩, fun i => hVo i,
    ⟨shrink75_isCover_of_subset _ _ hFc hW.1, fun i => subset_closure.trans (hWcl i)⟩, hWo,
    fun i => ⟨hW.1 i, subset_closure, hWcl i⟩⟩

/-- Engelking 7.1.5. The same conclusion holds for a finite open cover of a normal space: it has a
functionally closed shrinking and a functionally open shrinking, nested as above. -/
theorem exists_shrinkings_of_isOpenCover_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (k : ℕ) (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ (∀ i, IsFunctionallyClosed (F i)) ∧
      IsShrinking U W ∧ (∀ i, IsFunctionallyOpen (W i)) ∧
      ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  obtain ⟨V, hV, hVo⟩ := exists_swelling_isFunctionallyOpen_of_isClosed_of_isNormalSpace hX
    (fun i => (U i)ᶜ) (fun i => (hU.2 i).isClosed_compl)
  obtain ⟨hFc, hFU⟩ := shrink75_compl_of_swelling U hU.1 V hV
  obtain ⟨W, hW, hWo, hWcl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX
      (fun i => (V i)ᶜ) U (fun i => shrink75_isClosed (A := (V i)ᶜ) (hVo i)) hU.2 hFU
  exact ⟨fun i => (V i)ᶜ, W, ⟨hFc, hFU⟩, fun i => hVo i,
    ⟨shrink75_isCover_of_subset _ _ hFc hW.1, fun i => subset_closure.trans (hWcl i)⟩, hWo,
    fun i => ⟨hW.1 i, subset_closure, hWcl i⟩⟩

end Engelking

end I7_1_5

section I7_1_6

open Set Topology
namespace Engelking

universe u

/-! Helpers. Functional openness is closed under finite unions and contains `∅`; an order bound
passes to a family dominated by the original one, and to a swelling of it. -/

/-- The empty set is functionally open (it is the preimage of `{0}ᶜ` under the zero function). -/
private theorem fo_empty' {X : Type u} [TopologicalSpace X] : IsFunctionallyOpen (∅ : Set X) :=
  isFunctionallyOpen_iff_exists_real.2 ⟨fun _ => 0, continuous_const, by ext x; simp⟩

/-- A set which is either a functionally open set or `∅` is functionally open. -/
private theorem fo_ite' {X : Type u} [TopologicalSpace X] (p : Prop) [Decidable p] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsFunctionallyOpen (if p then A else ∅) := by
  split_ifs
  · exact hA
  · exact fo_empty'

/-- A finite union of functionally open sets is functionally open: the sum of squares of
the defining functions vanishes exactly where all of them vanish. -/
private theorem fo_iUnion' {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (hA : ∀ i, IsFunctionallyOpen (A i)) : IsFunctionallyOpen (⋃ i, A i) := by
  choose g hg hAg using fun i => isFunctionallyOpen_iff_exists_real.1 (hA i)
  refine isFunctionallyOpen_iff_exists_real.2 ⟨fun x => ∑ i, (g i x) ^ 2,
    by fun_prop, ?_⟩
  ext x
  simp only [hAg, mem_iUnion, mem_preimage, mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨i, hi⟩ hsum
    have hall := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (g j x)).1 hsum
    exact hi (by simpa using hall i (Finset.mem_univ i))
  · intro hsum
    by_contra hall
    push Not at hall
    apply hsum
    refine (Finset.sum_eq_zero_iff_of_nonneg fun j _ => sq_nonneg (g j x)).2 fun j _ => ?_
    rw [hall j]
    norm_num

/-- An order bound passes to a family whose members are contained in the original ones. -/
private theorem orderLE_of_subsets' {X S : Type*} {A B : S → Set X} {n : ℤ} (h : OrderLE A n)
    (hBA : ∀ s, B s ⊆ A s) : OrderLE B n := by
  intro F hF
  exact Set.eq_empty_of_subset_empty ((Set.iInter₂_mono fun s _ => hBA s).trans (h F hF).subset)

/-- A swelling preserves an order bound. -/
private theorem orderLE_of_swelling' {X S : Type*} {A B : S → Set X} {n : ℤ} (h : OrderLE A n)
    (hB : IsSwelling A B) : OrderLE B n :=
  fun F hF => (hB.2 F).1 (h F hF)

/-- Engelking 7.1.6. For a Tychonoff space `X` and a natural number `n`, the following are
equivalent: (i) `dim X ≤ n`; (ii) every finite functionally open cover of `X` has a functionally
open shrinking of order at most `n`; (iii) every finite functionally open cover of `X` has a
functionally closed shrinking of order at most `n`; (iv) every finite functionally open cover of
`X` has a finite functionally closed refinement of order at most `n`. -/
theorem dim_le_tfae_of_isTychonoff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℕ) :
    [dim X ≤ ((n : ℤ) : WithTop ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
         OrderLE V (n : ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyClosed (V i)) ∧
         OrderLE V (n : ℤ),
     ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
       ∃ (m : ℕ) (V : Fin m → Set X), IsFunctionallyClosedCover V ∧ IsRefinement V U ∧
         OrderLE V (n : ℤ)].TFAE := by
  -- the equivalences use no Tychonoff property, so the hypothesis is not needed
  have _hTychonoff : IsTychonoff X := hX
  tfae_have 1 → 2 := by
    intro hdim k U hU
    rw [dim_le_iff] at hdim
    obtain ⟨m, V, hV, href, hord⟩ := hdim k U hU
    have href' : ∀ j, ∃ i, V j ⊆ U i := href
    choose c hc using href'
    -- the shrinking takes the union of the refining sets assigned to each index
    refine ⟨fun i => ⋃ j, if c j = i then V j else ∅, ⟨?_, fun i => ?_⟩,
      fun i => fo_iUnion' _ fun j => fo_ite' _ (hV.2 j), ?_⟩
    · unfold IsCover
      refine Set.eq_univ_of_forall fun x => ?_
      have hVc : ⋃ j, V j = univ := hV.1
      have hx : x ∈ ⋃ j, V j := by rw [hVc]; exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨c j, mem_iUnion.2 ⟨j, by simpa using hj⟩⟩
    · show ⋃ j, (if c j = i then V j else ∅) ⊆ U i
      refine iUnion_subset fun j => ?_
      split_ifs with h
      · rw [← h]
        exact hc j
      · exact empty_subset _
    · intro S hS
      refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have hx' : ∀ i ∈ S, ∃ j, c j = i ∧ x ∈ V j := by
        intro i hi
        obtain ⟨j, hj⟩ := mem_iUnion.1 (mem_iInter₂.1 hx i hi)
        by_cases h : c j = i
        · exact ⟨j, h, by simpa [h] using hj⟩
        · simp [h] at hj
      obtain ⟨i0, hi0⟩ : S.Nonempty := Finset.card_pos.1 (by omega)
      obtain ⟨j0, -⟩ := hx' i0 hi0
      have : Nonempty (Fin m) := ⟨j0⟩
      choose! f hf using hx'
      have hinj : Set.InjOn f S := fun a ha b hb hab =>
        (hf a ha).1.symm.trans ((congrArg c hab).trans (hf b hb).1)
      have hcard : (n : ℤ) + 2 ≤ ((S.image f).card : ℤ) := by
        rw [Finset.card_image_of_injOn hinj]
        exact hS
      have hxV : x ∈ ⋂ j ∈ S.image f, V j := mem_iInter₂.2 fun j hj => by
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
        exact (hf i hi).2
      rw [hord _ hcard] at hxV
      exact notMem_empty x hxV
  tfae_have 2 → 3 := by
    intro hii k U hU
    obtain ⟨V, hVsh, hVo, hVord⟩ := hii k U hU
    obtain ⟨F, -, hFs, hFc, -⟩ :=
      exists_shrinkings_of_isFunctionallyOpenCover k V ⟨hVsh.1, hVo⟩
    exact ⟨F, ⟨hFs.1, fun i => (hFs.2 i).trans (hVsh.2 i)⟩, hFc,
      orderLE_of_subsets' hVord hFs.2⟩
  tfae_have 3 → 4 := by
    intro hiii k U hU
    obtain ⟨F, hFs, hFc, hFord⟩ := hiii k U hU
    exact ⟨k, F, ⟨hFs.1, hFc⟩, fun j => ⟨j, hFs.2 j⟩, hFord⟩
  tfae_have 4 → 1 := by
    intro hiv
    rw [dim_le_iff]
    intro k U hU
    obtain ⟨m, F, hFc, hFref, hFord⟩ := hiv k U hU
    have hFref' : ∀ j, ∃ i, F j ⊆ U i := hFref
    choose c hc using hFref'
    -- a functionally open swelling of the closed refinement, with closures inside the members
    obtain ⟨G, hGs, hGo, hGcl⟩ :=
      exists_swelling_isFunctionallyOpen_closure_subset_of_isFunctionallyClosed F
        (fun j => U (c j)) hFc.2 (fun j => hU.2 (c j)) hc
    refine ⟨m, G, ⟨?_, hGo⟩, fun j => ⟨c j, subset_closure.trans (hGcl j)⟩,
      orderLE_of_swelling' hFord hGs⟩
    show ⋃ j, G j = univ
    have hFu : ⋃ j, F j = univ := hFc.1
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ j, F j := by rw [hFu]; exact mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨j, hGs.1 j hj⟩
  tfae_finish

end Engelking

end I7_1_6

section I7_1_7

open Set Topology
namespace Engelking

universe u

/-- Functionally closed sets are closed. -/
private theorem fc_isClosed_7_1_7 {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- Functionally open sets are open. -/
private theorem fo_isOpen_7_1_7 {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A :=
  by
    have h' := isOpen_compl_iff.2 (fc_isClosed_7_1_7 (A := Aᶜ) h)
    rwa [compl_compl] at h'

/-- `dim X` is always at least `-1`. -/
private theorem neg_one_le_dim_7_1_7 (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- `dim X ≤ -1` says `DimLE (-1) X`. -/
private theorem dim_le_neg_one_7_1_7 (X : Type u) [TopologicalSpace X] :
    dim X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ DimLE (-1) X :=
  ⟨fun h => (dim_eq_neg_one_iff X).1 (le_antisymm h (neg_one_le_dim_7_1_7 X)),
    fun h => ((dim_eq_neg_one_iff X).2 h).le⟩

/-- For `n ≥ -1`, `dim X ≤ n` says `DimLE n X`. -/
private theorem dim_le_iff_7_1_7 (X : Type u) [TopologicalSpace X] (n : ℤ) (hn : -1 ≤ n) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔ DimLE n X := by
  rcases (show n = -1 ∨ 0 ≤ n by omega) with rfl | h0
  · exact dim_le_neg_one_7_1_7 X
  · lift n to ℕ using h0
    exact dim_le_iff X n

/-- Engelking 7.1.7. For a normal space `X` and an integer `n ≥ -1`, the following are equivalent:
(i) `dim X ≤ n`; (ii) every finite open cover has a finite open refinement of order `≤ n`;
(iii) every finite open cover has an open shrinking of order `≤ n`; (iv) every finite open cover has a
closed shrinking of order `≤ n`; (v) every finite open cover has a finite closed refinement of order `≤ n`.
Finite covers are indexed by `Fin k`, and order is counted by index (decision D1). -/
theorem tfae_dim_le_of_isNormalSpace {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℤ) (hn : -1 ≤ n) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsOpen (V i)) ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsClosed (V i)) ∧ OrderLE V n,
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsClosedCover V ∧ IsRefinement V U ∧ OrderLE V n
    ].TFAE := by
  tfae_have 1 → 2 := by
    intro h k U hU
    have hD : DimLE n X := (dim_le_iff_7_1_7 X n hn).1 h
    obtain ⟨F, W, -, -, hWs, hWo, hWsub⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k U hU
    obtain ⟨m, V, hV, href, hord⟩ := hD k W ⟨hWs.1, hWo⟩
    refine ⟨m, V, ⟨hV.1, fun j => fo_isOpen_7_1_7 (hV.2 j)⟩, ?_, hord⟩
    intro t
    obtain ⟨s, hs⟩ := href t
    exact ⟨s, (hs.trans (hWsub s).2.1).trans (hWsub s).2.2⟩
  tfae_have 2 → 3 := by
    intro h k U hU
    obtain ⟨m, V, hV, href, hord⟩ := h k U hU
    choose φ hφ using href
    have hcov : ⋃ j, V j = univ := hV.1
    have hxV : ∀ x : X, x ∈ ⋃ j, V j := fun x => by
      rw [hcov]
      exact Set.mem_univ x
    refine ⟨fun i => ⋃ (j : Fin m) (_ : φ j = i), V j, ⟨?_, fun i => ?_⟩, fun i => ?_, ?_⟩
    · refine Set.eq_univ_of_forall fun x => ?_
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (hxV x)
      exact Set.mem_iUnion.2 ⟨φ j, Set.mem_iUnion₂.2 ⟨j, rfl, hj⟩⟩
    · intro x hx
      obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 hx
      subst hj
      exact hφ j hxj
    · exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hV.2 j
    · intro G hG
      refine Set.eq_empty_of_forall_notMem fun x hx => ?_
      have : Nonempty (Fin m) := ⟨(Set.mem_iUnion.1 (hxV x)).choose⟩
      have hx' : ∀ i ∈ G, ∃ j, φ j = i ∧ x ∈ V j := fun i hi => by
        obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.1 (Set.mem_iInter₂.1 hx i hi)
        exact ⟨j, hj, hxj⟩
      choose! f hfφ hfV using hx'
      have hinj : Set.InjOn f G := fun i hi i' hi' h => by
        rw [← hfφ i hi, ← hfφ i' hi', h]
      have hcard : (G.image f).card = G.card := Finset.card_image_of_injOn hinj
      have hmem : x ∈ ⋂ j ∈ G.image f, V j := Set.mem_iInter₂.2 fun j hj => by
        obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hj
        exact hfV i hi
      have hG' : n + 2 ≤ ((G.image f).card : ℤ) := by
        rw [hcard]
        exact hG
      rw [hord _ hG'] at hmem
      exact Set.notMem_empty x hmem
  tfae_have 3 → 4 := by
    intro h k U hU
    obtain ⟨W, hWs, hWo, hWord⟩ := h k U hU
    obtain ⟨F, -, hFs, hFc, -, -, -⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k W ⟨hWs.1, hWo⟩
    refine ⟨F, ⟨hFs.1, fun i => (hFs.2 i).trans (hWs.2 i)⟩, fun i => fc_isClosed_7_1_7 (hFc i), ?_⟩
    intro G hG
    refine Set.eq_empty_of_subset_empty fun x hx => ?_
    have hxW : x ∈ ⋂ s ∈ G, W s :=
      Set.mem_iInter₂.2 fun s hs => hFs.2 s (Set.mem_iInter₂.1 hx s hs)
    rw [hWord G hG] at hxW
    exact hxW
  tfae_have 4 → 5 := by
    intro h k U hU
    obtain ⟨F, hFs, hFc, hord⟩ := h k U hU
    refine ⟨k, F, ⟨hFs.1, hFc⟩, ?_, hord⟩
    intro t
    exact ⟨t, hFs.2 t⟩
  tfae_have 5 → 1 := by
    intro h
    rw [dim_le_iff_7_1_7 X n hn]
    unfold DimLE
    intro k U hU
    have hUo : IsOpenCover U := ⟨hU.1, fun i => fo_isOpen_7_1_7 (hU.2 i)⟩
    obtain ⟨m, F, hFc, href, hord⟩ := h k U hUo
    choose φ hφ using href
    obtain ⟨W, hWsw, hWo, hWcl⟩ :=
      exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX F
        (fun j => U (φ j)) hFc.2 (fun j => fo_isOpen_7_1_7 (hU.2 (φ j))) hφ
    have hFcov : ⋃ j, F j = univ := hFc.1
    have hWcov : ⋃ j, W j = univ := by
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact Set.mem_univ x
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨j, hWsw.1 j hj⟩
    refine ⟨m, W, ⟨hWcov, hWo⟩, ?_, ?_⟩
    · intro t
      exact ⟨φ t, subset_closure.trans (hWcl t)⟩
    · intro G hG
      exact (hWsw.2 G).1 (hord G hG)
  tfae_finish

end Engelking

end I7_1_7

section I7_1_8

open Set Topology
namespace Engelking

universe u

/-! Helpers. The dimension `dim` is the least level `k - 1` whose predicate holds; monotonicity of the
level predicates therefore gives an inequality of values. The rest of the argument follows the
book: shrink, separate by functions, extend, cover `X` by functionally open sets, refine, restrict. -/

/-- If every level that holds for `Q` also holds for `P`, then the value of `P` is at most that of `Q`. -/
private theorem levelValue_le_of_imp (P Q : ℕ → Prop) (h : ∀ k, Q k → P k) :
    levelValue P ≤ levelValue Q := by
  classical
  by_cases hQ : ∃ k, Q k
  · have hP : ∃ k, P k := by
      obtain ⟨k, hk⟩ := hQ
      exact ⟨k, h k hk⟩
    unfold levelValue
    rw [dite_eq_left hP, dite_eq_left hQ]
    apply WithTop.coe_le_coe.2
    have := Nat.find_min' hP (h _ (Nat.find_spec hQ))
    omega
  · unfold levelValue
    rw [dite_eq_right hQ]
    exact le_top

/-- For a real number `a`, `max a 0` is nonzero exactly when `a` is positive. -/
private theorem max_zero_ne_zero_iff' (a : ℝ) : ¬ (max a 0 = 0) ↔ 0 < a := by
  constructor
  · intro h
    by_contra hc
    rw [not_lt] at hc
    exact h (max_eq_right hc)
  · intro ha h0
    have := le_max_left a 0
    rw [h0] at this
    linarith

/-- A continuous preimage of a functionally open set is functionally open. -/
private theorem isFunctionallyOpen_preimage_of_continuous_I7_1_8 {Y Z : Type u} [TopologicalSpace Y]
    [TopologicalSpace Z] {f : Y → Z} (hf : Continuous f) {B : Set Z} (hB : IsFunctionallyOpen B) :
    IsFunctionallyOpen (f ⁻¹' B) := by
  rw [isFunctionallyOpen_iff_exists_real] at hB ⊢
  obtain ⟨g, hg, rfl⟩ := hB
  exact ⟨g ∘ f, hg.comp hf, by ext; simp⟩

/-- Engelking 7.1.8. Let `M` be a subspace of a Tychonoff space `X` such that every continuous map
from `M` to the unit interval extends to a continuous map on `X`. Then `dim M ≤ dim X`. -/
theorem dim_subspace_le_dim_of_forall_exists_extension {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (M : Set X)
    (hM : ∀ f : C(↥M, unitInterval), ∃ g : C(X, unitInterval), ∀ x : ↥M, g x.1 = f x) :
    dim ↥M ≤ dim X := by
  -- The argument below does not use the Tychonoff property of `X`.
  have _hTychonoff := hX
  -- Main claim: a bound `dim X ≤ n` (for any integer `n`) gives `dim M ≤ n`.
  have key : ∀ n : ℤ, DimLE n X → DimLE n ↥M := by
    intro n hn k U hU
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · -- An empty cover forces `M` to be empty, and then the empty refinement works.
      have hU1 : ⋃ i, U i = univ := hU.1
      have hempty : IsEmpty ↥M := ⟨fun x => by
        have hx : x ∈ ⋃ i, U i := by rw [hU1]; exact mem_univ x
        obtain ⟨i, _⟩ := mem_iUnion.1 hx
        exact i.elim0⟩
      exact ⟨0, fun t => t.elim0, ⟨Set.eq_univ_of_forall fun x => isEmptyElim x, fun t => t.elim0⟩,
        fun t => t.elim0, fun _ _ => Set.eq_empty_of_subset_empty (fun x _ => isEmptyElim x)⟩
    · have hU1 : ⋃ i, U i = univ := hU.1
      -- Step 1: a functionally closed shrinking `F` of `U` (Theorem 7.1.5).
      obtain ⟨F, -, hFU, hFc, -⟩ := exists_shrinkings_of_isFunctionallyOpenCover k U hU
      have hF1 : ⋃ i, F i = univ := hFU.1
      -- Step 2: functions `f i : M → I` with `f i = 0` on `M \ U i` and `f i = 1` on `F i` (1.5.14).
      have hf : ∀ i : Fin k, ∃ f : ↥M → unitInterval, Continuous f ∧
          (U i)ᶜ = f ⁻¹' {0} ∧ F i = f ⁻¹' {1} := by
        intro i
        have hdisj : (U i)ᶜ ∩ F i = ∅ :=
          Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.1 (hFU.2 i hx.2)
        obtain ⟨f, hfc, h0, h1⟩ :=
          exists_continuous_zero_set_eq_A_one_set_eq_B (hU.2 i) (hFc i) hdisj
        exact ⟨f, hfc, h0, h1⟩
      choose f hfc hf0 hf1 using hf
      -- Step 3: extend each `f i` over `X`.
      have hext : ∀ i : Fin k, ∃ g : C(X, unitInterval), ∀ x : ↥M, g x.1 = f i x := fun i =>
        hM ⟨f i, hfc i⟩
      choose g hg using hext
      -- Step 4: the functionally open cover `A` of `X`: the sets `g i⁻¹((1/2, 1])` and
      -- the intersection of the sets `g i⁻¹([0, 1))`, as the last member.
      obtain ⟨A, hAcast, hAlast⟩ : ∃ A : Fin (k + 1) → Set X,
          (∀ i : Fin k, A i.castSucc = {x : X | (1 / 2 : ℝ) < (g i x : ℝ)}) ∧
          A (Fin.last k) = {x : X | ∀ i, (g i x : ℝ) < 1} :=
        ⟨Fin.snoc (α := fun _ => Set X) (fun i => {x : X | (1 / 2 : ℝ) < (g i x : ℝ)})
          {x : X | ∀ i, (g i x : ℝ) < 1}, fun i => by simp, by simp⟩
      have hPopen : ∀ i : Fin k, IsFunctionallyOpen {x : X | (1 / 2 : ℝ) < (g i x : ℝ)} := by
        intro i
        rw [isFunctionallyOpen_iff_exists_real]
        refine ⟨fun x => max ((g i x : ℝ) - 1 / 2) 0, ?_, ?_⟩
        · exact ((continuous_subtypeVal.comp (g i).continuous).sub continuous_const).max
            continuous_const
        · ext x
          simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_singleton_iff]
          rw [max_zero_ne_zero_iff']
          exact ⟨fun h => by linarith, fun h => by linarith⟩
      have hQopen : IsFunctionallyOpen {x : X | ∀ i, (g i x : ℝ) < 1} := by
        rw [isFunctionallyOpen_iff_exists_real]
        refine ⟨fun x => ∏ i, max (1 - (g i x : ℝ)) 0, ?_, ?_⟩
        · exact continuous_finsetProd _ fun i _ =>
            (continuous_const.sub (continuous_subtypeVal.comp (g i).continuous)).max continuous_const
        · ext x
          simp only [mem_ofPred_eq, mem_preimage, mem_compl_iff, mem_singleton_iff]
          rw [← ne_eq, Finset.prod_ne_zero_iff]
          simp only [Finset.mem_univ, true_implies, ne_eq, max_zero_ne_zero_iff', sub_pos]
      have hAopen : ∀ j, IsFunctionallyOpen (A j) := by
        intro j
        rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
        · rw [hAcast i]
          exact hPopen i
        · rw [hAlast]
          exact hQopen
      have hAcov : IsCover A := by
        unfold IsCover
        refine Set.eq_univ_of_forall fun x => ?_
        by_cases hx : ∃ i : Fin k, (1 / 2 : ℝ) < (g i x : ℝ)
        · obtain ⟨i, hi⟩ := hx
          exact mem_iUnion.2 ⟨i.castSucc, by rw [hAcast i]; exact hi⟩
        · simp only [not_exists, not_lt] at hx
          exact mem_iUnion.2 ⟨Fin.last k, by
            rw [hAlast]
            exact fun i => lt_of_le_of_lt (hx i) (by norm_num)⟩
      have hAfo : IsFunctionallyOpenCover A := ⟨hAcov, hAopen⟩
      -- Step 5: refine `A` in `X` with order at most `n`, then restrict to `M`.
      obtain ⟨m, V, hV, href, hord⟩ := hn (k + 1) A hAfo
      have hV1 : ⋃ t, V t = univ := hV.1
      refine ⟨m, fun t => Subtype.val ⁻¹' V t,
        ⟨?_, fun t => isFunctionallyOpen_preimage_of_continuous_I7_1_8 continuous_subtypeVal (hV.2 t)⟩,
        ?_, ?_⟩
      · show ⋃ t, Subtype.val ⁻¹' V t = univ
        rw [← Set.preimage_iUnion, hV1, Set.preimage_univ]
      · intro t
        obtain ⟨j, hj⟩ := href t
        rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
        · refine ⟨i, fun x hx => ?_⟩
          by_contra hxU
          have h0 : f i x = 0 := by
            have hc : x ∈ (U i)ᶜ := hxU
            rw [hf0 i] at hc
            exact hc
          have hA' := hj (show x.1 ∈ V t from hx)
          rw [hAcast i] at hA'
          have hgx : g i x.1 = 0 := (hg i x).trans h0
          rw [Set.mem_ofPred_eq, hgx] at hA'
          norm_num at hA'
        · refine ⟨⟨0, hk⟩, fun x hx => ?_⟩
          exfalso
          have hQx := hj (show x.1 ∈ V t from hx)
          rw [hAlast, Set.mem_ofPred_eq] at hQx
          have hxF : x ∈ ⋃ i, F i := by rw [hF1]; exact mem_univ x
          obtain ⟨i, hi⟩ := mem_iUnion.1 hxF
          rw [hf1 i] at hi
          have h1 : f i x = 1 := hi
          have h2 : g i x.1 = 1 := (hg i x).trans h1
          have h3 := hQx i
          rw [h2] at h3
          norm_num at h3
      · intro S hS
        show ⋂ t ∈ S, (Subtype.val : ↥M → X) ⁻¹' V t = ∅
        have hI : ⋂ t ∈ S, (Subtype.val : ↥M → X) ⁻¹' V t = (Subtype.val : ↥M → X) ⁻¹' (⋂ t ∈ S, V t) := by
          ext x
          simp
        rw [hI, hord S hS, Set.preimage_empty]
  -- Conclusion, by comparing the level predicates of `dim M` and `dim X`.
  unfold dim
  exact levelValue_le_of_imp _ _ fun k hk => key _ hk

/-- Engelking 7.1.8 (the particular case). For a closed subspace `M` of a normal space `X`,
`dim M ≤ dim X`. This is the main statement applied to closed subspaces, whose extension property
comes from the Tietze extension theorem. -/
theorem dim_closedSubspace_le_dim_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (M : Set X) (hM : IsClosed M) :
    dim ↥M ≤ dim X := by
  obtain ⟨hT1, hN⟩ := (isNormalSpace_iff (X := X)).1 hX
  have hT35 : T35Space X := by
    have : T1Space X := hT1
    have : NormalSpace X := hN
    infer_instance
  have hTych : IsTychonoff X := (isTychonoff_iff_t35Space (X := X)).2 hT35
  refine dim_subspace_le_dim_of_forall_exists_extension hTych M ?_
  intro f
  -- Tietze: extend the real-valued map `f` on `M`, then keep its values in `[0, 1]`.
  obtain ⟨g, hg, hgf⟩ := ContinuousMap.exists_restrict_eq_forall_mem_of_closed
    (⟨fun x => (f x : ℝ), continuous_subtypeVal.comp f.continuous⟩ : C(↥M, ℝ))
    (t := Set.Icc (0 : ℝ) 1)
    (fun x => Set.mem_Icc.2 ⟨unitInterval.nonneg (f x), unitInterval.le_one (f x)⟩)
    (Set.nonempty_Icc.2 zero_le_one) hM
  have hgx : ∀ x : ↥M, g x.1 = (f x : ℝ) := fun x => by
    have := congrArg (fun φ : C(↥M, ℝ) => φ x) hgf
    exact this
  refine ⟨⟨fun y => ⟨g y, Set.mem_Icc.1 (hg y)⟩, Continuous.subtype_mk g.continuous _⟩, fun x => ?_⟩
  exact Subtype.ext (hgx x)

end Engelking

end I7_1_8

section I7_1_9

open Set Topology
namespace Engelking

universe u

/-! ### Values at the level `-1` -/

/-- Helper: every level value is at least `-1`. -/
private theorem sum79_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: `ind X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_ind_le_neg_one (X : Type u) [TopologicalSpace X] :
    ind X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold ind; exact sum79_levelValue_ge _)
    exact (ind_eq_neg_one_iff X).1 h1
  · intro h
    exact ((ind_eq_neg_one_iff X).2 h).le

/-- Helper: `Ind X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_Ind_le_neg_one (X : Type u) [TopologicalSpace X] :
    Ind X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : Ind X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold Ind; exact sum79_levelValue_ge _)
    exact (Ind_eq_neg_one_iff X).1 h1
  · intro h
    exact ((Ind_eq_neg_one_iff X).2 h).le

/-- Helper: `dim X ≤ -1` exactly when `X` is empty. -/
private theorem sum79_dim_le_neg_one (X : Type u) [TopologicalSpace X] :
    dim X ≤ ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  constructor
  · intro h
    have h1 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm h (by unfold dim; exact sum79_levelValue_ge _)
    exact (dimLE_neg_one_iff X).1 ((dim_eq_neg_one_iff X).1 h1)
  · intro h
    exact ((dim_eq_neg_one_iff X).2 ((dimLE_neg_one_iff X).2 h)).le

/-- Helper: the empty sum. -/
private theorem sum79_isEmpty_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    IsEmpty (Σ s, X s) ↔ ∀ s, IsEmpty (X s) := by
  constructor
  · intro h s
    exact ⟨fun a => h.false ⟨s, a⟩⟩
  · intro h
    exact ⟨fun p => (h p.1).false p.2⟩

/-! ### Closed embeddings and the level conditions (7.1.1 and 7.1.3 style transfer) -/

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem sum79_codRestrict_isClosedEmbedding {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtypeVal

/-- Level form of the closed-subspace transfer for `ind`: a closed embedding `f : Y → X` carries the
level condition `IndLEShift k` from `X` down to `Y`. -/
private theorem sum79_indLEShift_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLEShift k X → IndLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h y V hV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV.1
    have hyO : y ∈ f ⁻¹' O := by
      rw [hOV]
      exact hV.2
    obtain ⟨U, hU, hUO, hk⟩ := h (f y) O ⟨hO, hyO⟩
    have hU' : IsNbhd y (f ⁻¹' U) := ⟨hU.1.preimage hf.continuous, hU.2⟩
    refine ⟨f ⁻¹' U, hU', ?_, ?_⟩
    · intro z hz
      have hzO : z ∈ f ⁻¹' O := hUO hz
      rw [← hOV]
      exact hzO
    · have hmaps : ∀ z ∈ frontier (f ⁻¹' U), f z ∈ frontier U := by
        intro z hz
        rw [hU'.1.frontier_eq] at hz
        rw [hU.1.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hz.1 (fun _ hx => hx), fun hfz => hz.2 hfz⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal isClosed_frontier)
      have hg := sum79_codRestrict_isClosedEmbedding hcl (frontier U) (fun z => hmaps z.1 z.2)
      exact ih _ _ _ hg hk

/-- Level form of the closed-subspace transfer for `Ind`. -/
private theorem sum79_indLargeLEShift_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := sum79_codRestrict_isClosedEmbedding hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-! ### Sums of `ind` and `Ind` -/

/-- The frontier of the image of an open set under the inclusion of a summand. -/
private theorem sum79_frontier_image_sigmaMk {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) {U : Set (X s)} (hU : IsOpen U) :
    frontier (Sigma.mk s '' U : Set (Σ t, X t)) = Sigma.mk s '' frontier U := by
  have hcl : closure (Sigma.mk s '' U : Set (Σ t, X t)) = Sigma.mk s '' closure U :=
    (IsClosedEmbedding.sigmaMk (i := s)).closure_image_eq U
  have hop : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
    (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hU
  rw [hop.frontier_eq, hU.frontier_eq, hcl]
  exact (Set.image_sdiff (IsEmbedding.sigmaMk (i := s)).injective _ _).symm

/-- Level `k + 1` of the small inductive dimension of a sum is built from the summands. -/
private theorem sum79_indLEShift_sigma_succ {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (k : ℕ) (h : ∀ s, IndLEShift (k + 1) (X s)) :
    IndLEShift (k + 1) (Σ s, X s) := by
  rintro ⟨s, a⟩ V hV
  have hVs : IsNbhd a (Sigma.mk s ⁻¹' V) := ⟨hV.1.preimage continuous_sigmaMk, hV.2⟩
  obtain ⟨U, hU, hUV, hfr⟩ := h s a (Sigma.mk s ⁻¹' V) hVs
  have hopen : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
    (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hU.1
  refine ⟨Sigma.mk s '' U, ⟨hopen, ⟨a, hU.2, rfl⟩⟩, ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact hUV hb
  · have e : ↥(frontier U) ≃ₜ ↥(frontier (Sigma.mk s '' U : Set (Σ t, X t))) :=
      ((IsEmbedding.sigmaMk (i := s)).homeomorphImage (frontier U)).trans
        (Homeomorph.setCongr (sum79_frontier_image_sigmaMk s hU.1).symm)
    exact sum79_indLEShift_of_closedEmbedding k _ _ e.symm e.symm.isClosedEmbedding hfr

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of regular spaces, the small inductive
dimension `ind` of the sum is at most `n` exactly when `ind X_s ≤ n` for every summand. -/
theorem ind_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsRegularSpace (X s)) (n : ℤ) (hn : -1 ≤ n) :
    ind (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, ind (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  have _ := hX
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_ind_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    simp only [ind_le_iff]
    constructor
    · intro h s
      exact sum79_indLEShift_of_closedEmbedding (m + 1) _ (X s) (Sigma.mk s)
        IsClosedEmbedding.sigmaMk h
    · intro h
      exact sum79_indLEShift_sigma_succ m h

/-! ### Sums of `Ind` -/

/-- The frontier of a sum-set: a point of the summand `s` lies in the frontier of `{p | p.2 ∈ U p.1}`
exactly when its coordinate lies in the frontier of `U s`. -/
private theorem sum79_mem_frontier_sigma_iff {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {U : ∀ s, Set (X s)} (hU : ∀ s, IsOpen (U s)) (s : S) (b : X s) :
    (⟨s, b⟩ : Σ t, X t) ∈ frontier {p : Σ t, X t | p.2 ∈ U p.1} ↔ b ∈ frontier (U s) := by
  have hW : IsOpen {p : Σ t, X t | p.2 ∈ U p.1} :=
    isOpen_sigma_iff.2 fun t => hU t
  rw [hW.frontier_eq, (hU s).frontier_eq]
  constructor
  · rintro ⟨hcl, hnot⟩
    refine ⟨?_, hnot⟩
    by_contra hb
    obtain ⟨N, hN, hbN, hNdisj⟩ : ∃ N : Set (X s), IsOpen N ∧ b ∈ N ∧ N ∩ U s = ∅ := by
      rw [mem_closure_iff] at hb
      push Not at hb
      obtain ⟨N, hN, hbN, hne⟩ := hb
      exact ⟨N, hN, hbN, hne⟩
    have hO : IsOpen (Sigma.mk s '' N : Set (Σ t, X t)) :=
      (IsOpenEmbedding.sigmaMk (i := s)).isOpenMap N hN
    obtain ⟨p, hpO, hpW⟩ := mem_closure_iff.1 hcl _ hO ⟨b, hbN, rfl⟩
    obtain ⟨c, hcN, rfl⟩ := hpO
    have hcU : c ∈ U s := hpW
    have hmem : c ∈ N ∩ U s := ⟨hcN, hcU⟩
    rw [hNdisj] at hmem
    exact hmem
  · rintro ⟨hb, hnot⟩
    refine ⟨?_, hnot⟩
    exact map_mem_closure (continuous_sigmaMk (i := s)) hb (fun c hc => hc)

/-- The map from the sum of the frontiers of the pieces to the frontier of the sum-set. -/
private def sum79_frontierMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {U : ∀ s, Set (X s)} (hU : ∀ s, IsOpen (U s)) :
    (Σ s, ↥(frontier (U s))) → ↥(frontier {p : Σ t, X t | p.2 ∈ U p.1}) :=
  fun p => ⟨⟨p.1, p.2.1⟩, (sum79_mem_frontier_sigma_iff hU p.1 p.2.1).2 p.2.2⟩

/-- Level form of 7.1.9 for `Ind`: the level `k` of a sum of spaces. -/
private theorem sum79_indLargeLEShift_sigma (k : ℕ) :
    ∀ (S : Type u) (X : S → Type u) [∀ s, TopologicalSpace (X s)],
      (∀ s, IndLargeLEShift k (X s)) → IndLargeLEShift k (Σ s, X s) := by
  induction k with
  | zero =>
    intro S X _ h
    have h0 : ∀ s, IsEmpty (X s) := h
    show IsEmpty (Σ s, X s)
    exact sum79_isEmpty_sigma.2 h0
  | succ k ih =>
    intro S X _ h A V hA hV hAV
    have hU : ∀ s, ∃ U : Set (X s), IsOpen U ∧ Sigma.mk s ⁻¹' A ⊆ U ∧ U ⊆ Sigma.mk s ⁻¹' V ∧
        IndLargeLEShift k ↥(frontier U) := fun s =>
      h s (Sigma.mk s ⁻¹' A) (Sigma.mk s ⁻¹' V) (hA.preimage continuous_sigmaMk)
        (hV.preimage continuous_sigmaMk) (fun b hb => hAV hb)
    choose U hUo hAU hUV hfr using hU
    refine ⟨{p : Σ s, X s | p.2 ∈ U p.1}, isOpen_sigma_iff.2 fun s => hUo s,
      fun p hp => hAU p.1 hp, fun p hp => hUV p.1 hp, ?_⟩
    -- The frontier of the new open set is the sum of the frontiers of the pieces.
    have hτc : Continuous (sum79_frontierMap hUo) := by
      refine Continuous.subtype_mk ?_ _
      exact continuous_sigma_iff.2 fun s => continuous_sigmaMk.comp continuous_subtypeVal
    have hτi : Function.Injective (sum79_frontierMap hUo) := by
      rintro ⟨s, a⟩ ⟨t, b⟩ hab
      have h1 : (⟨s, a.1⟩ : Σ t, X t) = ⟨t, b.1⟩ := congrArg Subtype.val hab
      obtain ⟨rfl, hh⟩ := Sigma.mk.inj_iff.1 h1
      have hab' : a.1 = b.1 := eq_of_heq hh
      rw [Subtype.ext hab']
    have hτs : Function.Surjective (sum79_frontierMap hUo) := by
      rintro ⟨⟨t, c⟩, hq⟩
      have hc : c ∈ frontier (U t) := (sum79_mem_frontier_sigma_iff hUo t c).1 hq
      exact ⟨⟨t, ⟨c, hc⟩⟩, rfl⟩
    have hτo : IsOpenMap (sum79_frontierMap hUo) := by
      intro O hO
      have hNex : ∀ s, ∃ N : Set (X s), IsOpen N ∧
          Subtype.val ⁻¹' N = {a : ↥(frontier (U s)) | (⟨s, a⟩ : Σ t, ↥(frontier (U t))) ∈ O} :=
        fun s => isOpen_induced_iff.1 (hO.preimage continuous_sigmaMk)
      choose N hNo hNeq using hNex
      have hEq : sum79_frontierMap hUo '' O =
          Subtype.val ⁻¹' {p : Σ s, X s | p.2 ∈ N p.1} := by
        ext q
        constructor
        · rintro ⟨p, hpO, rfl⟩
          obtain ⟨s, a⟩ := p
          have ha : a ∈ Subtype.val ⁻¹' N s := by
            rw [hNeq s]
            exact hpO
          exact ha
        · intro hq
          obtain ⟨⟨t, c⟩, hqW⟩ := q
          have hc : c ∈ N t := hq
          have hcF : c ∈ frontier (U t) := (sum79_mem_frontier_sigma_iff hUo t c).1 hqW
          refine ⟨⟨t, ⟨c, hcF⟩⟩, ?_, rfl⟩
          have hm : (⟨c, hcF⟩ : ↥(frontier (U t))) ∈ Subtype.val ⁻¹' N t := hc
          rw [hNeq t] at hm
          exact hm
      have hVo : IsOpen {p : Σ s, X s | p.2 ∈ N p.1} := isOpen_sigma_iff.2 fun s => hNo s
      rw [hEq]
      exact hVo.preimage continuous_subtypeVal
    have hopen := IsOpenEmbedding.of_continuous_injective_isOpenMap hτc hτi hτo
    let H := hopen.isEmbedding.toHomeomorphOfSurjective hτs
    have hsum : IndLargeLEShift k (Σ s, ↥(frontier (U s))) :=
      ih _ (fun s => ↥(frontier (U s))) (fun s => hfr s)
    exact sum79_indLargeLEShift_of_closedEmbedding k _ _ H.symm H.symm.isClosedEmbedding hsum

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of normal spaces, the large inductive
dimension `Ind` of the sum is at most `n` exactly when `Ind X_s ≤ n` for every summand. -/
theorem Ind_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsNormalSpace (X s)) (n : ℤ) (hn : -1 ≤ n) :
    Ind (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, Ind (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  have _ := hX
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_Ind_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    simp only [Ind_le_iff]
    constructor
    · intro h s
      exact sum79_indLargeLEShift_of_closedEmbedding (m + 1) _ (X s) (Sigma.mk s)
        IsClosedEmbedding.sigmaMk h
    · intro h
      exact sum79_indLargeLEShift_sigma (m + 1) S X h


/-! ### Gluing functions on the summands -/

open scoped Classical in
/-- A function on the sum that is `F` on the summand `s` and constant `c` on the other summands. -/
private noncomputable def sum79_sigmaGlue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) : (Σ t, X t) → unitInterval :=
  fun p => if h : p.1 = s then F (cast (congrArg X h) p.2) else c

private theorem sum79_sigmaGlue_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)]
    (s : S) {F : X s → unitInterval} (hF : Continuous F) (c : unitInterval) :
    Continuous (sum79_sigmaGlue s F c) := by
  refine continuous_sigma fun t => ?_
  by_cases h : t = s
  · subst h
    convert hF using 1
    funext y
    simp [sum79_sigmaGlue]
  · have hfun : (fun y : X t => sum79_sigmaGlue s F c ⟨t, y⟩) = fun _ => c := by
      funext y
      simp [sum79_sigmaGlue, h]
    rw [hfun]
    exact continuous_const

private theorem sum79_sigmaGlue_mk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) (y : X s) :
    sum79_sigmaGlue s F c ⟨s, y⟩ = F y := by
  simp [sum79_sigmaGlue]

private theorem sum79_sigmaGlue_ne {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s t : S} (h : t ≠ s) (F : X s → unitInterval) (c : unitInterval) (y : X t) :
    sum79_sigmaGlue s F c ⟨t, y⟩ = c := by
  simp [sum79_sigmaGlue, h]

/-! ### Sums of `dim` -/

/-- Helper: a sum of Tychonoff spaces is Tychonoff. -/
private theorem sum79_isTychonoff_sigma {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) : IsTychonoff (Σ s, X s) := by
  have hT1 : ∀ t, T1Space (X t) := fun t => (isTychonoff_iff.1 (hXT t)).1
  have hCR : ∀ t, CompletelyRegularSpace (X t) := fun t => (isTychonoff_iff.1 (hXT t)).2
  have hT1' : T1Space (Σ t, X t) := by
    have : ∀ t, T1Space (X t) := hT1
    infer_instance
  refine isTychonoff_iff.2 ⟨hT1', ⟨fun p K hK hpK => ?_⟩⟩
  obtain ⟨s, y⟩ := p
  have hKs : IsClosed (Sigma.mk s ⁻¹' K : Set (X s)) := hK.preimage continuous_sigmaMk
  obtain ⟨g, hg, hgy, hgK⟩ := (hCR s).completely_regular y _ hKs hpK
  refine ⟨sum79_sigmaGlue s g 1, sum79_sigmaGlue_continuous s hg 1, ?_, ?_⟩
  · rw [sum79_sigmaGlue_mk]
    exact hgy
  · rintro ⟨t, z⟩ hq
    show sum79_sigmaGlue s g 1 ⟨t, z⟩ = 1
    by_cases h' : t = s
    · subst h'
      rw [sum79_sigmaGlue_mk]
      exact hgK hq
    · exact sum79_sigmaGlue_ne h' g 1 z

/-- Helper: `dim X_s ≤ dim ⊕ X_t` for every summand, by the extension property of the clopen
summand (7.1.8). -/
private theorem sum79_dim_component_le {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) (s : S) : dim (X s) ≤ dim (Σ t, X t) := by
  have hT : IsTychonoff (Σ t, X t) := sum79_isTychonoff_sigma hXT
  have hsub : dim ↥(Set.range (Sigma.mk s : X s → Σ t, X t)) ≤ dim (Σ t, X t) := by
    apply dim_subspace_le_dim_of_forall_exists_extension hT (Set.range (Sigma.mk s : X s → Σ t, X t))
    intro f
    let F : X s → unitInterval := fun a =>
      f ⟨Sigma.mk s a, ⟨a, rfl⟩⟩
    have hF : Continuous F :=
      f.continuous.comp (Continuous.subtype_mk continuous_sigmaMk _)
    refine ⟨⟨sum79_sigmaGlue s F 0, sum79_sigmaGlue_continuous s hF 0⟩, ?_⟩
    rintro ⟨_, a, rfl⟩
    show sum79_sigmaGlue s F 0 (Sigma.mk s a) = f ⟨Sigma.mk s a, ⟨a, rfl⟩⟩
    exact sum79_sigmaGlue_mk s F 0 a
  have heq : dim (X s) = dim ↥(Set.range (Sigma.mk s : X s → Σ t, X t)) :=
    dim_eq_of_homeomorphic (hXT s)
      (isTychonoff_subspace_of_isTychonoff hT (Set.range (Sigma.mk s : X s → Σ t, X t)))
      (homeomorphic_iff_nonempty.2 ⟨(IsEmbedding.sigmaMk (i := s)).toHomeomorph⟩)
  rw [heq]
  exact hsub

/-- Helper: the shrinking form (7.1.6 (ii)) of `dim X ≤ m` for a Tychonoff space. -/
private theorem sum79_dim_le_iff_shrink {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (m : ℕ) : dim X ≤ ((m : ℤ) : WithTop ℤ) ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsFunctionallyOpenCover U →
        ∃ V : Fin k → Set X, IsShrinking U V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
          OrderLE V (m : ℤ) :=
  (dim_le_tfae_of_isTychonoff hX m).out 1 2

/-- Helper: if every summand has `dim ≤ m`, then the sum has `dim ≤ m`. The proof uses the
shrinking form of 7.1.6 on each summand and glues the shrinkings into one family on the sum. -/
private theorem sum79_dim_sigma_le {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hXT : ∀ s, IsTychonoff (X s)) (m : ℕ)
    (hdim : ∀ s, dim (X s) ≤ ((m : ℤ) : WithTop ℤ)) :
    dim (Σ t, X t) ≤ ((m : ℤ) : WithTop ℤ) := by
  have hT : IsTychonoff (Σ t, X t) := sum79_isTychonoff_sigma hXT
  refine (sum79_dim_le_iff_shrink hT m).2 ?_
  intro k U hU
  have hcomp : ∀ s, ∃ V : Fin k → Set (X s),
      IsShrinking (fun i => Sigma.mk s ⁻¹' U i) V ∧ (∀ i, IsFunctionallyOpen (V i)) ∧
        OrderLE V (m : ℤ) := by
    intro s
    apply (sum79_dim_le_iff_shrink (hXT s) m).1 (hdim s) k (fun i => Sigma.mk s ⁻¹' U i)
    refine ⟨?_, fun i => ?_⟩
    · refine Set.eq_univ_of_forall fun a => ?_
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (Set.eq_univ_iff_forall.1 hU.1 (Sigma.mk s a))
      exact Set.mem_iUnion.2 ⟨i, hi⟩
    · obtain ⟨f, hf, hfeq⟩ := hU.2 i
      refine ⟨fun a => f (Sigma.mk s a), hf.comp continuous_sigmaMk, ?_⟩
      rw [← Set.preimage_compl, hfeq]
      rfl
  choose V hVsh hVo hVord using hcomp
  have hwit : ∀ s i, ∃ g : X s → unitInterval, Continuous g ∧ (V s i)ᶜ = g ⁻¹' {0} :=
    fun s i => hVo s i
  choose g hg hgeq using hwit
  have key1 : ∀ s i a, a ∈ V s i → g s i a ≠ 0 := by
    intro s i a ha h0
    have : a ∈ (V s i)ᶜ := by
      rw [hgeq s i]
      exact h0
    exact this ha
  have key2 : ∀ s i a, g s i a ≠ 0 → a ∈ V s i := by
    intro s i a h
    by_contra hV
    have : a ∈ (V s i)ᶜ := hV
    rw [hgeq s i] at this
    exact h this
  refine ⟨fun i => (fun p : Σ s, X s => g p.1 i p.2) ⁻¹' {0}ᶜ, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun p => ?_
    obtain ⟨s, a⟩ := p
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (Set.eq_univ_iff_forall.1 (hVsh s).1 a)
    exact Set.mem_iUnion.2 ⟨i, key1 s i a hi⟩
  · intro i p hp
    obtain ⟨s, a⟩ := p
    have ha : a ∈ V s i := key2 s i a hp
    exact (hVsh s).2 i ha
  · intro i
    refine ⟨fun p : Σ s, X s => g p.1 i p.2, ?_, ?_⟩
    · exact continuous_sigma fun s => hg s i
    · ext p
      simp
  · intro F hF
    refine eq_empty_iff_forall_notMem.2 ?_
    rintro ⟨s, a⟩ hall
    have hmem : a ∈ ⋂ i ∈ F, V s i := Set.mem_iInter₂.2 fun i hi =>
      key2 s i a (Set.mem_iInter₂.1 hall i hi)
    rw [hVord s F hF] at hmem
    exact hmem

/-- Engelking 7.1.9. For the topological sum `⊕_{s∈S} X_s` of Tychonoff spaces, the covering
dimension `dim` of the sum is at most `n` exactly when `dim X_s ≤ n` for every summand. -/
theorem dim_sigma_le_iff_forall {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, IsTychonoff (X s)) (n : ℤ) (hn : -1 ≤ n) :
    dim (Σ s, X s) ≤ ((n : ℤ) : WithTop ℤ) ↔ ∀ s, dim (X s) ≤ ((n : ℤ) : WithTop ℤ) := by
  rcases eq_or_ne n (-1) with rfl | hn1
  · simp only [sum79_dim_le_neg_one, sum79_isEmpty_sigma]
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ n by omega)
    constructor
    · intro h s
      exact le_trans (sum79_dim_component_le hX s) h
    · intro h
      exact sum79_dim_sigma_le hX m h

end Engelking

end I7_1_9

section I7_1_D_Ind0_strongly_zero_dim

open Set Topology
namespace Engelking

universe u

/-- The levels of `Ind` start at `-1`, so `Ind X` is never below `-1`. -/
private lemma neg_one_le_Ind' {X : Type u} [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- `Ind X ≤ 0` says that every closed set is separated from the complement of any open set
containing it by a clopen set: the level-`0` condition on the frontiers is emptiness. -/
private lemma Ind_le_zero_iff' {X : Type u} [TopologicalSpace X] :
    Ind X ≤ ((0 : ℤ) : WithTop ℤ) ↔ ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
  have h : Ind X ≤ ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift (0 + 1) X := by
    simpa using Ind_le_iff X 0
  rw [h]
  constructor
  · intro H A V hA hV hAV
    obtain ⟨U, _, hAU, hUV, hE⟩ := H A V hA hV hAV
    have hE' : IsEmpty (frontier U) := hE
    exact ⟨U, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE'), hAU, hUV⟩
  · intro H A V hA hV hAV
    obtain ⟨U, hU, hAU, hUV⟩ := H A V hA hV hAV
    exact ⟨U, hU.isOpen, hAU, hUV, Set.isEmpty_coe_sort.2 (_root_.isClopen_iff_frontier_eq_empty.1 hU)⟩

/-- A value of `WithTop ℤ` that is at least `-1`, different from `-1` and at most `0` is `0`. -/
private lemma eq_zero_of_bounds (I : WithTop ℤ) (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ I)
    (h2 : I ≠ ((-1 : ℤ) : WithTop ℤ)) (h3 : I ≤ ((0 : ℤ) : WithTop ℤ)) :
    I = ((0 : ℤ) : WithTop ℤ) := by
  induction I using WithTop.recTopCoe with
  | top => exact absurd h3 (WithTop.not_top_le_coe _)
  | coe m =>
    rw [WithTop.coe_le_coe] at h1 h3
    have hm1 : m ≠ -1 := fun h => h2 (by rw [h])
    have hm0 : m = 0 := by omega
    rw [hm0]

theorem Ind_eq_zero_iff_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  have hT4 : T4Space X := isNormalSpace_iff_t4Space.1 hX
  have : NormalSpace X := hT4.toNormalSpace
  have hTych : IsTychonoff X := isTychonoff_iff_t35Space.2 inferInstance
  constructor
  · intro hInd
    have hsep := Ind_le_zero_iff'.1 hInd.le
    have hne : Nonempty X := by
      by_contra hc
      have hE : IsEmpty X := not_nonempty_iff.1 hc
      have h := (Ind_eq_neg_one_iff X).2 hE
      rw [hInd] at h
      norm_num at h
    refine (isStronglyZeroDimensional_iff_clopen_between hne hTych).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hA0, hB1⟩ := hAB
    have hFc : IsClosed {x | f x = 0} := isClosed_eq hfc continuous_const
    have hVo : IsOpen (f ⁻¹' {1}ᶜ) := hfc.isOpen_preimage _ isOpen_compl_singleton
    have h01 : (0 : unitInterval) ≠ 1 := by
      intro h
      have := congrArg Subtype.val h
      norm_num at this
    have hsub : {x | f x = 0} ⊆ f ⁻¹' {1}ᶜ := fun x hx => by
      show f x ≠ 1
      intro h1
      exact h01 (hx.symm.trans h1)
    obtain ⟨U, hUc, hFU, hUV⟩ := hsep {x | f x = 0} (f ⁻¹' {1}ᶜ) hFc hVo hsub
    refine ⟨U, hUc, fun x hx => hFU (hA0 x hx), fun x hxU hxB => ?_⟩
    have hx1 : f x ∈ ({1}ᶜ : Set unitInterval) := hUV hxU
    exact hx1 (hB1 x hxB)
  · intro hSZD
    have hne : Nonempty X := hSZD.1
    have hsep : ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ V := by
      intro A V hA hV hAV
      have hVc : IsClosed Vᶜ := hV.isClosed_compl
      have hdisj : Disjoint A Vᶜ := by
        rw [Set.disjoint_compl_right_iff_subset]
        exact hAV
      obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed hA hVc hdisj
      have hcont : Continuous (fun x => (⟨g x, hgI x⟩ : unitInterval)) :=
        Continuous.subtype_mk g.continuous _
      have hCS : CompletelySeparated A Vᶜ := by
        refine ⟨fun x => ⟨g x, hgI x⟩, hcont, fun x hx => ?_, fun x hx => ?_⟩
        · apply Subtype.ext
          show g x = 0
          exact hg0 hx
        · apply Subtype.ext
          show g x = 1
          exact hg1 hx
      obtain ⟨U, hUc, hAU, hUB⟩ :=
        (isStronglyZeroDimensional_iff_clopen_between hne hTych).1 hSZD A Vᶜ hCS
      refine ⟨U, hUc, hAU, fun x hx => ?_⟩
      have := hUB hx
      simpa using this
    have hle : Ind X ≤ ((0 : ℤ) : WithTop ℤ) := Ind_le_zero_iff'.2 hsep
    have h2 : Ind X ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h
      obtain ⟨x⟩ := hne
      have hE := (Ind_eq_neg_one_iff X).1 h
      exact isEmptyElim x
    exact eq_zero_of_bounds (Ind X) neg_one_le_Ind' h2 hle

end Engelking

end I7_1_D_Ind0_strongly_zero_dim

section I7_1_D_dim_zero

open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: it is the preimage of the open set `{0}ᶜ` under a continuous map. -/
private lemma dimzero_isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at h
  obtain ⟨f, hf, hA⟩ := h
  have hset : A = f ⁻¹' {0}ᶜ := by
    rw [Set.preimage_compl, ← hA, compl_compl]
  rw [hset]
  exact hf.isOpen_preimage _ isOpen_compl_singleton

/-- The book's level `-1` is a lower bound for every dimension value. -/
private lemma dimzero_neg_one_le (X : Type u) [TopologicalSpace X] :
    ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
  unfold dim levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- In `WithTop ℤ`, a value between `-1` and `0` that is not `-1` equals `0`. -/
private lemma dimzero_eq_zero_of_bounds {x : WithTop ℤ} (h1 : ((-1 : ℤ) : WithTop ℤ) ≤ x)
    (h2 : x ≤ ((0 : ℤ) : WithTop ℤ)) (h3 : x ≠ ((-1 : ℤ) : WithTop ℤ)) :
    x = ((0 : ℤ) : WithTop ℤ) := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h2 (by simp)
  | coe m =>
    have hm1 : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 h1
    have hm2 : m ≤ 0 := WithTop.coe_le_coe.1 h2
    have hm3 : m ≠ -1 := fun h => h3 (by rw [h])
    have hm : m = 0 := by omega
    rw [hm]

/-- Engelking 7.1.D.dim-zero. For a Tychonoff space `X`, the covering dimension `dim X` equals `-1`
exactly when `X` is empty. -/
theorem dim_eq_neg_one_iff_isEmpty {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    dim X = ((-1 : ℤ) : WithTop ℤ) ↔ IsEmpty X := by
  have _ := hX
  exact (dim_eq_neg_one_iff X).trans (dimLE_neg_one_iff X)

/-- Engelking 7.1.D.dim-zero. For a Tychonoff space `X`, the covering dimension `dim X` equals `0`
exactly when `X` is strongly zero-dimensional. -/
theorem dim_eq_zero_iff_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  constructor
  · intro h
    -- `dim X = 0` gives `DimLE 0 X`: every finite functionally open cover has a functionally open
    -- refinement of order `≤ 0`, i.e. with pairwise disjoint members.
    have hle : dim X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by simpa using le_of_eq h
    have hdle := (dim_le_iff X 0).1 hle
    have hne : Nonempty X := by
      by_contra hne
      rw [not_nonempty_iff] at hne
      have h1 : dim X = ((-1 : ℤ) : WithTop ℤ) :=
        (dim_eq_neg_one_iff_isEmpty hX).2 hne
      have h2 : ((-1 : ℤ) : WithTop ℤ) = ((0 : ℤ) : WithTop ℤ) := h1.symm.trans h
      have h3 : (-1 : ℤ) = 0 := WithTop.coe_eq_coe.1 h2
      norm_num at h3
    refine ⟨hne, hX, fun k U hU => ?_⟩
    obtain ⟨m, V, hV, hVU, hord⟩ := hdle k U hU
    refine ⟨m, V, ⟨hV.1, fun i => dimzero_isOpen_of_isFunctionallyOpen (hV.2 i)⟩, hVU, ?_⟩
    intro i j hij
    have := hord {i, j} (by
      rw [Finset.card_pair hij]
      norm_num)
    simpa using this
  · intro hS
    have hne : Nonempty X := hS.1
    have hdle : DimLE (((0 : ℕ) : ℤ)) X := by
      unfold DimLE
      intro k U hU
      obtain ⟨m, V, hV, hVU, hdisj⟩ := hS.2.2 k U hU
      refine ⟨m, V, isFunctionallyOpenCover_refinement_of_isStronglyZeroDimensional hS U hU V hV hVU
        hdisj, hVU, ?_⟩
      intro F hF
      have hcard : 1 < F.card := by
        have : (0 : ℤ) + 2 ≤ (F.card : ℤ) := by simpa using hF
        omega
      obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 hcard
      apply Set.eq_empty_of_subset_empty
      intro x hx
      have hxab : x ∈ V a ∩ V b :=
        ⟨mem_iInter₂.1 hx a ha, mem_iInter₂.1 hx b hb⟩
      rw [hdisj a b hab] at hxab
      exact hxab
    have hle : dim X ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := (dim_le_iff X 0).2 hdle
    have hne1 : dim X ≠ ((-1 : ℤ) : WithTop ℤ) := by
      intro h1
      have hE : IsEmpty X := (dim_eq_neg_one_iff_isEmpty hX).1 h1
      exact (not_isEmpty_iff.2 hne) hE
    exact dimzero_eq_zero_of_bounds (dimzero_neg_one_le X) (by simpa using hle) hne1

end Engelking

end I7_1_D_dim_zero

section I7_1_D_generalizations_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.1: if a regular space `X`
has small inductive dimension at most `0`, then so does every subspace `M` of `X`. This is the
dimension-function form of the hereditary part of Theorem 6.2.11. -/
theorem ind_subspace_le_zero_of_ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsRegularSpace X)
    (hXind : ind X ≤ ((0 : ℤ) : WithTop ℤ)) (M : Set X) :
    ind ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (ind_subspace_le_ind hX M).trans hXind

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.2: for a normal space `X`,
`ind X ≤ 0` holds whenever `Ind X ≤ 0`. This is the dimension-function form of the comparison in
Theorem 6.2.6 (strongly zero-dimensional implies zero-dimensional). -/
theorem ind_le_zero_of_Ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (hXInd : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) :
    ind X ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (ind_le_Ind_of_isNormalSpace hX).trans hXInd

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.3: for a closed subspace `M`
of a normal space `X`, `Ind X ≤ 0` implies `Ind M ≤ 0`. -/
theorem Ind_closed_subspace_le_zero_of_Ind_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) (hXInd : Ind X ≤ ((0 : ℤ) : WithTop ℤ)) :
    Ind ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  exact (Ind_closed_subspace_le hX M hM).trans hXInd

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.7 (conditions (i) and (ii)):
for a normal space `X`, `dim X ≤ 0` holds exactly when every open cover of `X` indexed by `Fin k` has an
open refinement indexed by `Fin m` of order at most `0`. -/
theorem dim_le_zero_iff_open_refinement_order_le_zero {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    dim X ≤ ((0 : ℤ) : WithTop ℤ) ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V 0 := by
  exact (tfae_dim_le_of_isNormalSpace hX 0 (by norm_num)).out 1 2

/-- Engelking 7.1.D.generalizations-remark. The form of Theorem 6.2.5 obtained from the zero-level case of
Theorem 7.1.7: a non-empty normal space `X` is strongly zero-dimensional exactly when every finite open cover
has a finite open refinement whose distinct members are disjoint. -/
theorem isStronglyZeroDimensional_iff_open_refinement_disjoint {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (hne : Nonempty X) :
    IsStronglyZeroDimensional X ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧
          ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅ := by
  exact isStronglyZeroDimensional_iff_finite_open_cover_refinement_disjoint hne hX

/-- Engelking 7.1.D.generalizations-remark. The zero-level case of Theorem 7.1.8 (the extension form):
if every continuous `f : M → I` extends continuously over a Tychonoff space `X`, then `dim X ≤ 0`
implies `dim M ≤ 0`. -/
theorem dim_subspace_le_zero_of_extendable {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (M : Set X)
    (hext : ∀ f : ↥M → unitInterval, Continuous f →
      ∃ g : X → unitInterval, Continuous g ∧ ∀ x : ↥M, g (x : X) = f x)
    (hXdim : dim X ≤ ((0 : ℤ) : WithTop ℤ)) :
    dim ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  refine le_trans (dim_subspace_le_dim_of_forall_exists_extension hX M ?_) hXdim
  intro f
  obtain ⟨g, hg, hgf⟩ := hext f f.2
  exact ⟨⟨g, hg⟩, fun x => hgf x⟩

/-- A closed subspace of a normal space is normal (a closed embedding preserves normality). -/
private theorem isNormalSpace_closed_subtype_remark {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (F : Set X) (hF : IsClosed F) : IsNormalSpace ↥F := by
  obtain ⟨hT1, hN⟩ := isNormalSpace_iff.1 hX
  have := hT1
  have := hN
  exact isNormalSpace_iff.2 ⟨inferInstance, hF.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Engelking 7.1.D.generalizations-remark. The closed-subspace case of Theorem 7.1.8 at level zero: for a
closed subspace `M` of a normal space `X`, `dim X ≤ 0` implies `dim M ≤ 0`. This is the form of Theorem 6.2.11
that concerns closed subspaces of normal spaces. -/
theorem dim_closed_subspace_le_zero_of_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) (hXdim : dim X ≤ ((0 : ℤ) : WithTop ℤ)) :
    dim ↥M ≤ ((0 : ℤ) : WithTop ℤ) := by
  have hXcov := ((tfae_dim_le_of_isNormalSpace hX 0 (by norm_num)).out 1 2).mp hXdim
  have hMn : IsNormalSpace ↥M := isNormalSpace_closed_subtype_remark hX M hM
  refine ((tfae_dim_le_of_isNormalSpace hMn 0 (by norm_num)).out 1 2).mpr ?_
  intro k V hV
  have hc : ⋃ i, V i = univ := hV.1
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · -- an empty index set covers only the empty space, so `M` is empty
    have hE : IsEmpty ↥M := by
      constructor
      intro y
      have hy : (y : ↥M) ∈ ⋃ i : Fin 0, V i := by rw [hc]; exact mem_univ y
      simp at hy
    refine ⟨0, fun t => Fin.elim0 t, ⟨?_, fun t => Fin.elim0 t⟩, fun t => Fin.elim0 t, ?_⟩
    · ext y
      exact isEmptyElim y
    · intro F _
      ext y
      exact isEmptyElim y
  · -- transfer the cover of `M` to open sets of `X`, using a cover of `X` by these sets and `X \ M`
    choose O hO hOV using fun i : Fin k => isOpen_induced_iff.1 (hV.2 i)
    let U' : Fin (k + 1) → Set X := Fin.cons (Mᶜ : Set X) (fun i : Fin k => O i)
    have hU'0 : U' 0 = Mᶜ := rfl
    have hU'S : ∀ i : Fin k, U' i.succ = O i := fun i => rfl
    have hUcov : IsOpenCover U' := by
      refine ⟨?_, fun l => ?_⟩
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hx : x ∈ M
        · have hxM : (⟨x, hx⟩ : ↥M) ∈ ⋃ i, V i := by rw [hc]; exact mem_univ _
          obtain ⟨i, hi⟩ := mem_iUnion.1 hxM
          refine ⟨i.succ, ?_⟩
          rw [hU'S i]
          rw [← hOV i] at hi
          exact hi
        · exact ⟨0, by rw [hU'0]; exact hx⟩
      · rcases Fin.eq_zero_or_eq_succ l with rfl | ⟨i, rfl⟩
        · rw [hU'0]; exact hM.isOpen_compl
        · rw [hU'S i]; exact hO i
    obtain ⟨m, Z, hZ, hZref, hZord⟩ := hXcov (k + 1) U' hUcov
    refine ⟨m, fun j => Subtype.val ⁻¹' Z j, ⟨?_, fun j => (hZ.2 j).preimage continuous_subtypeVal⟩, ?_, ?_⟩
    · have hZc : ⋃ j, Z j = univ := hZ.1
      ext y
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      have hy : (y : X) ∈ ⋃ j, Z j := by rw [hZc]; exact mem_univ _
      exact mem_iUnion.1 hy
    · intro j
      obtain ⟨l, hl⟩ := hZref j
      rcases Fin.eq_zero_or_eq_succ l with rfl | ⟨i, rfl⟩
      · refine ⟨⟨0, hk⟩, fun y hy => ?_⟩
        have h1 : (y : X) ∉ M := by
          have := hl hy
          rw [hU'0] at this
          exact this
        exact absurd y.2 h1
      · refine ⟨i, fun y hy => ?_⟩
        rw [← hOV i]
        rw [hU'S i] at hl
        exact hl hy
    · intro F hF
      ext y
      simp only [mem_iInter, mem_preimage, mem_empty_iff_false, iff_false]
      intro hy
      have hyX : (y : X) ∈ ⋂ s ∈ F, Z s := by
        simp only [mem_iInter]
        intro s hs
        exact hy s hs
      rw [hZord F hF] at hyX
      simp at hyX

end Engelking

end I7_1_D_generalizations_remark

section I7_1_D_shrinking_normal_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 7.1.D.shrinking-normal-remark. The normal-space version of Theorem 7.1.5: for a finite open
cover `U = {U_i}_{i=1}^k` of a normal space `X` there are a closed shrinking `F` and an open shrinking `W`
of `U` such that `F_i ⊆ W_i ⊆ closure (W_i) ⊆ U_i` for every `i`. -/
theorem normal_finite_openCover_closed_open_shrinkings {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ F W : Fin k → Set X,
      IsShrinking U F ∧ IsShrinking U W ∧
        (∀ i, IsClosed (F i)) ∧ (∀ i, IsOpen (W i)) ∧
        ∀ i, F i ⊆ W i ∧ W i ⊆ closure (W i) ∧ closure (W i) ⊆ U i := by
  -- A finite family is point-finite, so Theorem 1.5.18 applies to it.
  have hpf : ∀ V : Fin k → Set X, PointFinite V := fun V x => Set.toFinite _
  -- First shrinking: an open cover `W` whose closures lie in `U`.
  obtain ⟨W, hWc, hWcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX U hU (hpf U)
  -- Second shrinking of `W`: an open cover `V` whose closures lie in `W`.
  obtain ⟨V, hVc, hVcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX W hWc (hpf W)
  have hWU : ∀ i, W i ⊆ U i := fun i => (subset_closure).trans (hWcl i)
  refine ⟨fun i => closure (V i), W, ?_, ?_, fun i => isClosed_closure, fun i => hWc.2 i,
    fun i => ⟨hVcl i, subset_closure, hWcl i⟩⟩
  · refine ⟨?_, fun i => (hVcl i).trans (hWU i)⟩
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ i, V i := by
      rw [hVc.1]
      exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, subset_closure hi⟩
  · exact ⟨hWc.1, hWU⟩

end Engelking

end I7_1_D_shrinking_normal_remark

section I7_2_1

open Set Topology
namespace Engelking

universe u

/-- A functionally closed set is closed. -/
private theorem cs721_isClosed {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- A functionally open set is open. -/
private theorem cs721_isOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  have h' : IsClosed Aᶜ := cs721_isClosed (A := Aᶜ) h
  have h2 : IsOpen Aᶜᶜ := isOpen_compl_iff.2 h'
  rwa [compl_compl] at h2

/-- One stage of the construction: given an open cover `V` of `X` and the closed set `F`
with `dim F ≤ n`, there is an open cover `W` with `closure (W i) ⊆ V i` whose order on `F`
is at most `n`. The book's argument: shrink `V ∩ F` inside the subspace `F`, extend the
shrinking to an open set `W` of `X`, then shrink `W` again. -/
private theorem cs721_step {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (n : ℕ)
    (F : Set X) (hFc : IsClosed F) (hdim : dim ↥F ≤ ((n : ℤ) : WithTop ℤ))
    (k : ℕ) (V : Fin k → Set X) (hV : IsOpenCover V) :
    ∃ W : Fin k → Set X, IsOpenCover W ∧ (∀ i, closure (W i) ⊆ V i) ∧
      OrderLE (fun i => closure (W i) ∩ F) (n : ℤ) := by
  obtain ⟨hT1, hXn⟩ := isNormalSpace_iff.1 hX
  have hFn : IsNormalSpace ↥F :=
    isNormalSpace_iff.2 ⟨inferInstance, hFc.isClosedEmbedding_subtypeVal.normalSpace⟩
  have hFT := (tfae_dim_le_of_isNormalSpace hFn (n : ℤ) (by omega)).out 1 3
  have hgood := hFT.1 hdim
  -- the cover of `F` by the traces of `V`
  let Vs : Fin k → Set ↥F := fun i => Subtype.val ⁻¹' V i
  have hVs : IsOpenCover Vs := by
    have hcov : ⋃ i, V i = univ := hV.1
    refine ⟨?_, fun i => (hV.2 i).preimage continuous_subtypeVal⟩
    refine isCover_iff_forall_exists.2 fun x => ?_
    have hx : (x : X) ∈ ⋃ i, V i := by
      rw [hcov]
      exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, hi⟩
  -- an open shrinking of `Vs` inside the subspace `F`
  obtain ⟨V', hV'sh, hV'o, hV'ord⟩ := hgood k Vs hVs
  have hV'sub : ∀ i, V' i ⊆ Vs i := hV'sh.2
  -- lift each relatively open set to an open set of `X`
  obtain ⟨O, hOo, hOe⟩ : ∃ O : Fin k → Set X, (∀ i, IsOpen (O i)) ∧
      ∀ i, Subtype.val ⁻¹' O i = V' i := by
    choose O hO hOe using fun i => isOpen_induced_iff.1 (hV'o i)
    exact ⟨O, hO, hOe⟩
  have hVO : ∀ i (x : X) (hx : x ∈ F), (⟨x, hx⟩ : ↥F) ∈ V' i ↔ x ∈ O i := by
    intro i x hx
    rw [← hOe i]
    exact Iff.rfl
  have hOV : ∀ i (x : X) (hx : x ∈ F), x ∈ O i → x ∈ V i := fun i x hx hO =>
    hV'sub i ((hVO i x hx).2 hO)
  -- the enlarged cover `W = (V \ F) ∪ (O ∩ V)`
  let W : Fin k → Set X := fun i => (V i ∩ Fᶜ) ∪ (O i ∩ V i)
  have hWopen : ∀ i, IsOpen (W i) := fun i =>
    ((hV.2 i).inter hFc.isOpen_compl).union ((hOo i).inter (hV.2 i))
  have hWV : ∀ i, W i ⊆ V i := by
    intro i x hx
    rcases hx with ⟨hxV, _⟩ | ⟨_, hxV⟩
    · exact hxV
    · exact hxV
  have hWF : ∀ i (x : X) (hx : x ∈ F), x ∈ W i ↔ x ∈ O i := by
    intro i x hx
    constructor
    · rintro (⟨_, hnF⟩ | ⟨hO, _⟩)
      · exact absurd hx hnF
      · exact hO
    · intro hO
      exact Or.inr ⟨hO, hOV i x hx hO⟩
  have hWcov : IsOpenCover W := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, hWopen⟩
    by_cases hx : x ∈ F
    · obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV'sh.1 ⟨x, hx⟩
      exact ⟨i, (hWF i x hx).2 ((hVO i x hx).1 hi)⟩
    · obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
      exact ⟨i, Or.inl ⟨hi, hx⟩⟩
  -- shrink `W` (normality of `X`), then take the open members
  obtain ⟨_, W', _, _, hW'sh, hW'fo, hW'⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k W hWcov
  have hW'open : ∀ i, IsOpen (W' i) := fun i => cs721_isOpen (hW'fo i)
  have hW'sub : ∀ i, closure (W' i) ⊆ V i := fun i => (hW' i).2.2.trans (hWV i)
  -- the order condition on `F`
  have hord : OrderLE (fun i => closure (W' i) ∩ F) (n : ℤ) := by
    intro S hS
    rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨i0, hi0⟩ : S.Nonempty := Finset.card_pos.1 (by omega)
    have hxF : x ∈ F := (Set.mem_iInter₂.1 hx i0 hi0).2
    have hmem : (⟨x, hxF⟩ : ↥F) ∈ ⋂ s ∈ S, V' s := by
      refine Set.mem_iInter₂.2 fun i hi => ?_
      have hcl : x ∈ closure (W' i) := (Set.mem_iInter₂.1 hx i hi).1
      exact (hVO i x hxF).2 ((hWF i x hxF).1 ((hW' i).2.2 hcl))
    have hE := hV'ord S hS
    rw [hE] at hmem
    simp at hmem
  exact ⟨W', ⟨hW'sh.1, hW'open⟩, hW'sub, hord⟩

/-- Engelking 7.2.1 (countable sum theorem): if a normal space `X` is covered by countably many closed
sets `F j`, each of covering dimension at most `n`, then `X` itself has covering dimension at most `n`. -/
theorem dim_le_of_countable_closed_cover_of_normal {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) (F : ℕ → Set X) (hF : IsClosedCover F)
    (hdim : ∀ j, dim ↥(F j) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hT := tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)
  refine (hT.out 1 4).mpr ?_
  intro k U hU
  -- one stage for each `m`, as a function of the previous cover
  have hstep : ∀ m (V : Fin k → Set X), ∃ W : Fin k → Set X, IsOpenCover V →
      (IsOpenCover W ∧ (∀ i, closure (W i) ⊆ V i) ∧
        OrderLE (fun i => closure (W i) ∩ F m) (n : ℤ)) := by
    intro m V
    by_cases hV : IsOpenCover V
    · obtain ⟨W, h⟩ := cs721_step hX n (F m) (hF.2 m) (hdim m) k V hV
      exact ⟨W, fun _ => h⟩
    · exact ⟨V, fun h => absurd h hV⟩
  choose step hstepP using hstep
  -- the sequence of covers `U_0, U_1, ...`, with `U_{-1} = U`
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → (Fin k → Set X), seq 0 = step 0 U ∧
      ∀ m, seq (m + 1) = step (m + 1) (seq m) :=
    ⟨fun m => Nat.rec (motive := fun _ => Fin k → Set X) (step 0 U)
      (fun m V => step (m + 1) V) m, rfl, fun m => rfl⟩
  have hopen : ∀ m, IsOpenCover (seq m) := by
    intro m
    induction m with
    | zero => rw [hseq0]; exact (hstepP 0 U hU).1
    | succ m ih => rw [hseqS]; exact (hstepP (m + 1) (seq m) ih).1
  have hcl0 : ∀ i, closure (seq 0 i) ⊆ U i := by
    intro i
    rw [hseq0]
    exact (hstepP 0 U hU).2.1 i
  have hclS : ∀ m i, closure (seq (m + 1) i) ⊆ seq m i := by
    intro m i
    rw [hseqS]
    exact (hstepP (m + 1) (seq m) (hopen m)).2.1 i
  have hsubS : ∀ m i, seq (m + 1) i ⊆ seq m i := fun m i y hy =>
    hclS m i (subset_closure hy)
  have hanti : ∀ i, Antitone (fun m => seq m i) := fun i =>
    antitone_nat_of_succ_le fun m => hsubS m i
  have hord : ∀ m, OrderLE (fun i => closure (seq m i) ∩ F m) (n : ℤ) := by
    intro m
    cases m with
    | zero => rw [hseq0]; exact (hstepP 0 U hU).2.2
    | succ m => rw [hseqS]; exact (hstepP (m + 1) (seq m) (hopen m)).2.2
  refine ⟨fun i => ⋂ m, closure (seq m i),
    ⟨?_, fun i x hx => hcl0 i (Set.mem_iInter.1 hx 0)⟩,
    fun i => isClosed_iInter fun m => isClosed_closure, ?_⟩
  · -- the closed sets cover `X`
    refine isCover_iff_forall_exists.2 fun x => ?_
    by_contra hne
    have h : ∀ i, ∃ m, x ∉ closure (seq m i) := by
      intro i
      by_contra h'
      exact hne ⟨i, Set.mem_iInter.2 fun m => Classical.byContradiction fun hm => h' ⟨m, hm⟩⟩
    choose j hj using h
    have key : ∃ J, ∀ i, x ∉ seq J i := by
      refine ⟨Finset.univ.sup j, fun i hmem => ?_⟩
      have hle : seq (Finset.univ.sup j) i ⊆ seq (j i) i :=
        hanti i (Finset.le_sup (f := j) (Finset.mem_univ i))
      exact hj i (subset_closure (hle hmem))
    obtain ⟨J, hJ⟩ := key
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 (hopen J).1 x
    exact hJ i hi
  · -- the order is at most `n`, since each point lies in some `F j`
    intro S hS
    rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨j, hjF⟩ := isCover_iff_forall_exists.1 hF.1 x
    have hxF : ∀ i ∈ S, x ∈ closure (seq j i) ∩ F j := fun i hi =>
      ⟨Set.mem_iInter.1 (Set.mem_iInter₂.1 hx i hi) j, hjF⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hord j S hS) x) (Set.mem_iInter₂.2 hxF)

end Engelking

end I7_2_1

section I7_2_6

open Set Topology
namespace Engelking

universe u

/-- A functionally closed set is closed. -/
private theorem i726_isClosed_of_fc {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- A functionally open set is open. -/
private theorem i726_isOpen_of_fo {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  have h' : IsClosed Aᶜ := i726_isClosed_of_fc h
  have h2 : IsOpen Aᶜᶜ := isOpen_compl_iff.2 h'
  rwa [compl_compl] at h2

/-- A closed subspace of a normal space is normal. -/
private theorem i726_normal_closed_sub {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {A : Set X} (hA : IsClosed A) : IsNormalSpace ↥A := by
  obtain ⟨_, _⟩ := isNormalSpace_iff.1 hX
  exact isNormalSpace_iff.2 ⟨inferInstance, hA.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- A normal space is Tychonoff. -/
private theorem i726_tychonoff_of_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  obtain ⟨hT1, _⟩ := isNormalSpace_iff.1 hX
  exact isTychonoff_iff.2 ⟨hT1, inferInstance⟩

/-- A normal space of covering dimension at most `-1` is empty. -/
private theorem i726_isEmpty_of_dim_le_neg_one {Y : Type u} [TopologicalSpace Y] (hY : IsNormalSpace Y)
    (h : dim Y ≤ ((-1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  have hT := tfae_dim_le_of_isNormalSpace hY (-1) le_rfl
  have hcov : IsOpenCover (fun _ : Fin 1 => (univ : Set Y)) :=
    ⟨by unfold IsCover; exact Set.iUnion_const _, fun _ => isOpen_univ⟩
  have hiff := hT.out 1 2
  obtain ⟨m, V, hV, -, hord⟩ := hiff.1 h 1 _ hcov
  refine ⟨fun y => ?_⟩
  have hy : y ∈ ⋃ j, V j := by rw [hV.1]; exact Set.mem_univ y
  obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hy
  have h0 : V j = ∅ := by
    have := hord {j} (by simp)
    simpa using this
  rw [h0] at hj
  simp at hj

/-- The order bound `-1 ≤ m` is satisfied by the constant empty family. -/
private theorem i726_orderLE_empty {X : Type u} [TopologicalSpace X] {S : Type*} (m : ℤ) (hm : -1 ≤ m) :
    OrderLE (fun _ : S => (∅ : Set X)) m := by
  intro T hT
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hne : T.Nonempty := Finset.card_pos.1 (by omega)
  obtain ⟨s, hs⟩ := hne
  simpa using Set.mem_iInter₂.1 hx s hs

open scoped Classical in
/-- Under an order bound `≤ m` the number of members containing a point is at most `m + 1`. -/
private theorem i726_card_le_of_orderLE {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (m : ℤ) (hm : -1 ≤ m) (hA : OrderLE A m) (x : X) :
    ((Finset.univ.filter (fun s => x ∈ A s)).card : ℤ) ≤ m + 1 := by
  classical
  by_contra hc
  rw [not_le] at hc
  obtain ⟨N, hN⟩ : ∃ N : ℕ, (N : ℤ) = m + 2 := ⟨(m + 2).toNat, Int.toNat_of_nonneg (by omega)⟩
  obtain ⟨T, hTsub, hTc⟩ := Finset.exists_subset_card_eq (s := Finset.univ.filter (fun s => x ∈ A s))
    (n := N) (by omega)
  have hx : x ∈ ⋂ s ∈ T, A s := Set.mem_iInter₂.2 fun s hs => (Finset.mem_filter.1 (hTsub hs)).2
  have hTe := hA T (by omega)
  rw [hTe] at hx
  simp at hx

open scoped Classical in
/-- Counting criterion: if every point lies in at most `m + 1` members, the order is at most `m`. -/
private theorem i726_orderLE_of_count {X : Type u} [TopologicalSpace X] {ι : Type*} [Fintype ι]
    (A : ι → Set X) (m : ℤ) (h : ∀ x : X, ((Finset.univ.filter (fun s => x ∈ A s)).card : ℤ) ≤ m + 1) :
    OrderLE A m := by
  classical
  intro T hT
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hsub : T ⊆ Finset.univ.filter (fun s => x ∈ A s) := fun s hs =>
    Finset.mem_filter.2 ⟨Finset.mem_univ _, Set.mem_iInter₂.1 hx s hs⟩
  have h1 := Finset.card_le_card hsub
  have h2 := h x
  omega

/-- Swelling with closures inside `U`: closed sets `K` inside open `U` with order `≤ m` admit
open `V` with `K ⊆ V`, `cl V ⊆ U` and order of the closures `≤ m`. -/
private theorem i726_swell_order {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ}
    (U K : Fin k → Set X) (hUo : ∀ i, IsOpen (U i)) (hKc : ∀ i, IsClosed (K i))
    (hKU : ∀ i, K i ⊆ U i) {m : ℤ} (hord : OrderLE K m) :
    ∃ V : Fin k → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, K i ⊆ V i) ∧ (∀ i, closure (V i) ⊆ U i) ∧
      OrderLE (fun i => closure (V i)) m := by
  obtain ⟨V', hV'sw, hV'fo, hV'cl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX K U hKc hUo hKU
  have hV'o : ∀ i, IsOpen (V' i) := fun i => i726_isOpen_of_fo (hV'fo i)
  have hKV' : ∀ i, K i ⊆ V' i := hV'sw.1
  obtain ⟨V'', hV''sw, hV''fo, hV''cl⟩ :=
    exists_swelling_isFunctionallyOpen_closure_subset_of_isClosed_of_isNormalSpace hX K V' hKc hV'o hKV'
  refine ⟨V'', fun i => i726_isOpen_of_fo (hV''fo i), hV''sw.1, fun i => ?_, ?_⟩
  · exact (hV''cl i).trans (subset_closure.trans (hV'cl i))
  · intro S hS
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hx' : x ∈ ⋂ s ∈ S, V' s :=
      Set.mem_iInter₂.2 fun s hs => hV''cl s (Set.mem_iInter₂.1 hx s hs)
    have hV'e : ⋂ s ∈ S, V' s = ∅ := (hV'sw.2 S).1 (hord S hS)
    rw [hV'e] at hx'
    simp at hx'

/-- Closed cover of a closed set `F` of small dimension by closed sets `K i ⊆ U i` of order `≤ m`. -/
private theorem i726_closed_cover_of_dim {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) (F : Set X) (hFc : IsClosed F) (m : ℕ)
    (hdim : dim ↥F ≤ ((m : ℤ) : WithTop ℤ)) :
    ∃ K : Fin k → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ U i) ∧ F ⊆ ⋃ i, K i ∧
      OrderLE K (m : ℤ) := by
  have hFn := i726_normal_closed_sub hX hFc
  have hT := tfae_dim_le_of_isNormalSpace hFn (m : ℤ) (by omega)
  have hUc : IsOpenCover (fun i => Subtype.val ⁻¹' U i : Fin k → Set ↥F) := by
    refine ⟨?_, fun i => (hU.2 i).preimage continuous_subtypeVal⟩
    refine Set.eq_univ_of_forall fun y => ?_
    have hy : (y : X) ∈ ⋃ i, U i := by rw [hU.1]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hy
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  have hiff := hT.out 1 4
  obtain ⟨K', hK'sh, hK'c, hK'ord⟩ := hiff.1 hdim k _ hUc
  refine ⟨fun i => Subtype.val '' K' i, fun i => hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hK'c i),
    ?_, ?_, ?_⟩
  · intro i x hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hK'sh.2 i hy
  · intro x hx
    have hyc : (⟨x, hx⟩ : ↥F) ∈ ⋃ i, K' i := by rw [hK'sh.1]; exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hyc
    exact Set.mem_iUnion.2 ⟨i, ⟨_, hi, rfl⟩⟩
  · intro S hS
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hSne : 0 < S.card := by omega
    obtain ⟨i0, hi0⟩ := Finset.card_pos.1 hSne
    obtain ⟨y, -, rfl⟩ := Set.mem_iInter₂.1 hx i0 hi0
    have hyall : y ∈ ⋂ s ∈ S, K' s := Set.mem_iInter₂.2 fun s hs => by
      obtain ⟨z, hz, hzy⟩ := Set.mem_iInter₂.1 hx s hs
      have : z = y := Subtype.ext hzy
      exact this ▸ hz
    rw [hK'ord S hS] at hyall
    simp at hyall

/-- Sum of closed frontiers: a finite union of closed sets of dimension `≤ m` has dimension `≤ m`. -/
private theorem i726_dim_le_of_frontier_union {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {k : ℕ} (hk : 0 < k) (W : Fin k → Set X) (m : ℕ)
    (hWdim : ∀ i, dim ↥(frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ)) :
    dim ↥(⋃ i, frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ) := by
  have hFc : IsClosed (⋃ i, frontier (W i)) := isClosed_iUnion_of_finite fun i => isClosed_frontier
  have hFn := i726_normal_closed_sub hX hFc
  obtain ⟨idx, hidx_def⟩ : ∃ idx : ℕ → Fin k, ∀ j, ((idx j : Fin k) : ℕ) = j % k :=
    ⟨fun j => ⟨j % k, Nat.mod_lt _ hk⟩, fun _ => rfl⟩
  have hidx : ∀ i : Fin k, idx i = i := fun i => Fin.ext (by rw [hidx_def, Nat.mod_eq_of_lt i.2])
  let G : ℕ → Set ↥(⋃ i, frontier (W i)) := fun j => Subtype.val ⁻¹' frontier (W (idx j))
  have hGc : ∀ j, IsClosed (G j) := fun j => isClosed_frontier.preimage continuous_subtypeVal
  have hGcov : IsClosedCover G := by
    refine ⟨?_, hGc⟩
    refine Set.eq_univ_of_forall fun y => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 y.2
    refine Set.mem_iUnion.2 ⟨(i : ℕ), ?_⟩
    show y.1 ∈ frontier (W (idx (i : ℕ)))
    rw [hidx i]
    exact hi
  have hGdim : ∀ j, dim ↥(G j) ≤ ((m : ℤ) : WithTop ℤ) := by
    intro j
    have hS : frontier (W (idx j)) ⊆ ⋃ i, frontier (W i) := fun x hx => Set.mem_iUnion.2 ⟨idx j, hx⟩
    let e : ↥(G j) ≃ₜ ↥(frontier (W (idx j))) :=
      { toFun := fun p => ⟨p.1.1, p.2⟩
        invFun := fun q => ⟨⟨q.1, hS q.2⟩, q.2⟩
        left_inv := fun p => rfl
        right_inv := fun q => rfl
        continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _ }
    have heq : dim ↥(G j) = dim ↥(frontier (W (idx j))) :=
      dim_eq_of_homeomorphic (i726_tychonoff_of_normal (i726_normal_closed_sub hFn (hGc j)))
        (i726_tychonoff_of_normal (i726_normal_closed_sub hX isClosed_frontier))
        (homeomorphic_iff_nonempty.2 ⟨e⟩)
    rw [heq]
    exact hWdim _
  exact dim_le_of_countable_closed_cover_of_normal hFn m G ⟨hGcov.1, hGcov.2⟩ hGdim

/-- The closed sets `K i` of the induction step: an order-`(n-1)` closed cover of the union of
the frontiers, inside `U`. -/
private theorem i726_cover_K {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {k : ℕ}
    (U : Fin k → Set X) (hU : IsOpenCover U) (W : Fin k → Set X) (n : ℕ)
    (hWdim : ∀ i, dim ↥(frontier (W i)) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    ∃ K : Fin k → Set X, (∀ i, IsClosed (K i)) ∧ (∀ i, K i ⊆ U i) ∧
      (⋃ i, frontier (W i)) ⊆ ⋃ i, K i ∧ OrderLE K ((n : ℤ) - 1) := by
  have hFc : IsClosed (⋃ i, frontier (W i)) := isClosed_iUnion_of_finite fun i => isClosed_frontier
  by_cases hFe : (⋃ i, frontier (W i)) = ∅
  · exact ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => Set.empty_subset _,
      by rw [hFe]; exact Set.empty_subset _, i726_orderLE_empty _ (by omega)⟩
  rcases Nat.eq_zero_or_pos n with hn | hn
  · exfalso
    apply hFe
    subst hn
    have hd : ∀ i, dim ↥(frontier (W i)) ≤ ((-1 : ℤ) : WithTop ℤ) := fun i => by
      simpa using hWdim i
    exact Set.iUnion_eq_empty.2 fun i =>
      Set.isEmpty_coe_sort.1 (i726_isEmpty_of_dim_le_neg_one (i726_normal_closed_sub hX isClosed_frontier)
        (hd i))
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h0 | h0
    · subst h0
      exact absurd (by simp) hFe
    · exact h0
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hdimF : dim ↥(⋃ i, frontier (W i)) ≤ ((m : ℤ) : WithTop ℤ) :=
    i726_dim_le_of_frontier_union hX hk W m (fun i => by simpa using hWdim i)
  obtain ⟨K, hKc, hKU, hFK, hKord⟩ :=
    i726_closed_cover_of_dim hX U hU (⋃ i, frontier (W i)) hFc m hdimF
  refine ⟨K, hKc, hKU, hFK, ?_⟩
  have e : ((m + 1 : ℕ) : ℤ) - 1 = (m : ℤ) := by push_cast; ring
  rw [e]
  exact hKord

/-- Assembling the closed refinement: the closures `cl V i` together with the pieces
`cl W i \ (V ∪ ⋃_{j<i} W j)` form a closed refinement of order at most `n`. -/
private theorem i726_assemble {X : Type u} [TopologicalSpace X] {k n : ℕ} (U V W : Fin k → Set X)
    (hWo : ∀ i, IsOpen (W i)) (hWU : ∀ i, closure (W i) ⊆ U i) (hWcov : ∀ x : X, ∃ i, x ∈ closure (W i))
    (hVo : ∀ i, IsOpen (V i)) (hVU : ∀ i, closure (V i) ⊆ U i)
    (hFV : (⋃ i, frontier (W i)) ⊆ ⋃ j, V j)
    (hord : OrderLE (fun i => closure (V i)) ((n : ℤ) - 1)) :
    ∃ (m : ℕ) (G : Fin m → Set X), IsClosedCover G ∧ IsRefinement G U ∧ OrderLE G (n : ℤ) := by
  classical
  obtain ⟨Fi, hFi⟩ : ∃ Fi : Fin k → Set X, ∀ i, Fi i = closure (W i) \
      ((⋃ j, V j) ∪ ⋃ j, ⋃ (_ : j < i), W j) := ⟨_, fun _ => rfl⟩
  obtain ⟨G, hGl, hGr⟩ : ∃ G : Fin (k + k) → Set X, (∀ i : Fin k, G (Fin.castAdd k i) = closure (V i)) ∧
      (∀ i : Fin k, G (Fin.natAdd k i) = Fi i) :=
    ⟨Fin.append (fun i => closure (V i)) Fi, fun i => Fin.append_left _ _ i,
      fun i => Fin.append_right _ _ i⟩
  have hunion : ∀ i : Fin k, IsOpen (⋃ j, ⋃ (_ : j < i), W j) := fun i =>
    isOpen_iUnion fun j => isOpen_iUnion fun _ => hWo j
  have hVallo : IsOpen (⋃ j, V j) := isOpen_iUnion hVo
  -- the cover
  have hcov : (⋃ j, G j) = univ := by
    refine Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ?_
    by_cases hxV : x ∈ ⋃ j, V j
    · obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hxV
      exact ⟨Fin.castAdd k i, by rw [hGl]; exact subset_closure hi⟩
    · have hSne : (Finset.univ.filter (fun i => x ∈ closure (W i))).Nonempty := by
        obtain ⟨i, hi⟩ := hWcov x
        exact ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩⟩
      have hi0 : x ∈ closure (W ((Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne)) :=
        (Finset.mem_filter.1 (Finset.min'_mem _ hSne)).2
      have hmin : ∀ j, x ∈ closure (W j) →
          (Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne ≤ j := fun j hj =>
        Finset.min'_le _ j (Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩)
      refine ⟨Fin.natAdd k ((Finset.univ.filter (fun i => x ∈ closure (W i))).min' hSne), ?_⟩
      rw [hGr, hFi]
      refine ⟨hi0, fun hx => ?_⟩
      rcases hx with hxV' | hxU
      · exact hxV hxV'
      · obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxU
        obtain ⟨hjlt, hxj⟩ := Set.mem_iUnion.1 hj
        exact (not_lt.2 (hmin j (subset_closure hxj))) hjlt
  have hclosed : ∀ j, IsClosed (G j) := by
    intro j
    refine Fin.addCases (fun i => ?_) (fun i => ?_) j
    · rw [hGl]; exact isClosed_closure
    · rw [hGr, hFi]; exact isClosed_closure.sdiff (hVallo.union (hunion i))
  -- the pairwise disjointness of the pieces
  have hdisj : ∀ a b : Fin k, a < b → ∀ x, x ∈ Fi a → x ∈ Fi b → False := by
    intro a b hab x hxa hxb
    rw [hFi] at hxa hxb
    have hxWa : x ∉ W a := fun h =>
      hxb.2 (Or.inr (Set.mem_iUnion.2 ⟨a, Set.mem_iUnion.2 ⟨hab, h⟩⟩))
    have hfr : x ∈ frontier (W a) := by
      rw [(hWo a).frontier_eq]
      exact ⟨hxa.1, hxWa⟩
    have hxF : x ∈ ⋃ i, frontier (W i) := Set.mem_iUnion.2 ⟨a, hfr⟩
    exact hxa.2 (Or.inl (hFV hxF))
  have hRcard : ∀ x : X, (Finset.univ.filter (fun i : Fin k => x ∈ Fi i)).card ≤ 1 := by
    intro x
    refine Finset.card_le_one.2 fun a ha b hb => ?_
    have ha' := (Finset.mem_filter.1 ha).2
    have hb' := (Finset.mem_filter.1 hb).2
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj a b h x ha' hb'
    · exact hdisj b a h x hb' ha'
  refine ⟨k + k, G, ⟨hcov, hclosed⟩, ?_, ?_⟩
  · -- refinement
    intro j
    refine Fin.addCases (fun i => ⟨i, ?_⟩) (fun i => ⟨i, ?_⟩) j
    · rw [hGl]; exact hVU i
    · rw [hGr, hFi]; exact fun x hx => hWU i hx.1
  · -- order
    refine i726_orderLE_of_count G (n : ℤ) fun x => ?_
    have e1 : (Finset.univ.filter (fun s : Fin (k + k) => x ∈ G s)).card =
        (Finset.univ.filter (fun i : Fin k => x ∈ closure (V i))).card +
          (Finset.univ.filter (fun i : Fin k => x ∈ Fi i)).card := by
      rw [Finset.card_filter, Finset.card_filter, Finset.card_filter, Fin.sum_univ_add]
      simp only [hGl, hGr]
    have hL := i726_card_le_of_orderLE (fun i => closure (V i)) ((n : ℤ) - 1) (by omega) hord x
    have hR := hRcard x
    omega

/-- Engelking 7.2.6. A criterion for covering dimension in a normal space. Let `X` be normal and `n` a natural
number. Suppose that for every pair of disjoint closed sets `A`, `B` in `X` there is an open set `W` with `A ⊆ W`,
`closure W ⊆ X \ B`, and whose frontier has covering dimension at most `n - 1`. Then `dim X ≤ n`. -/
theorem dim_le_of_separating_open_with_small_frontier {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ W : Set X, IsOpen W ∧ A ⊆ W ∧ closure W ⊆ Bᶜ ∧
        dim ↥(frontier W) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hT := tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)
  refine (hT.out 1 5).mpr ?_
  intro k U hU
  obtain ⟨A, -, hAsh, hAfc, -⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k U hU
  have hAc : ∀ i, IsClosed (A i) := fun i => i726_isClosed_of_fc (hAfc i)
  have hAU : ∀ i, A i ⊆ U i := hAsh.2
  choose W hWo hAW hWcl hWdim using fun i =>
    h (A i) (U i)ᶜ (hAc i) (hU.2 i).isClosed_compl
      (Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAU i hx.1))
  have hWU : ∀ i, closure (W i) ⊆ U i := fun i x hx => by
    have := hWcl i hx
    rwa [compl_compl] at this
  have hWcov : ∀ x : X, ∃ i, x ∈ closure (W i) := fun x => by
    have hx : x ∈ ⋃ i, A i := by rw [hAsh.1]; exact Set.mem_univ x
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, subset_closure (hAW i hi)⟩
  obtain ⟨K, hKc, hKU, hFK, hKord⟩ := i726_cover_K hX U hU W n hWdim
  obtain ⟨V, hVo, hKV, hVU, hVord⟩ :=
    i726_swell_order hX U K (fun i => hU.2 i) hKc hKU hKord
  exact i726_assemble U V W hWo hWU hWcov hVo hVU (hFK.trans (Set.iUnion_mono hKV)) hVord

end Engelking

end I7_2_6

section I7_2_7

open Set Topology
namespace Engelking

universe u

/-- A closed subspace of a Lindelöf space is Lindelöf. -/
private lemma c727_lind_closed {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y)
    {F : Set Y} (hF : IsClosed F) : IsLindelofSpace ↥F := by
  obtain ⟨_, _⟩ := isLindelofSpace_iff_mathlib.1 hY
  exact isLindelofSpace_iff_mathlib.2 ⟨inferInstance, isLindelof_iff_lindelofSpace.1 hF.isLindelof⟩

/-- A Lindelöf space is normal. -/
private lemma c727_normal {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    IsNormalSpace Y := by
  obtain ⟨_, _⟩ := isLindelofSpace_iff_mathlib.1 hY
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- A Lindelöf space is regular. -/
private lemma c727_regular {Y : Type u} [TopologicalSpace Y] (hY : IsLindelofSpace Y) :
    IsRegularSpace Y :=
  isRegularSpace_iff_t3Space.2 (isLindelofSpace_iff_mathlib.1 hY).1

/-- `ind ≤ -1` forces the space to be empty. -/
private lemma c727_empty_of_ind_le {Y : Type u} [TopologicalSpace Y]
    (h : ind Y ≤ ((-1 : ℤ) : WithTop ℤ)) : IsEmpty Y := by
  classical
  unfold ind levelValue at h
  split_ifs at h with hk
  · rw [WithTop.coe_le_coe] at h
    have h0 : Nat.find hk = 0 := by omega
    have := Nat.find_spec hk
    rw [h0] at this
    exact this
  · exact absurd h (by simp)

/-- An empty space has `dim ≤ m` for every `m ≥ -1`. -/
private lemma c727_dim_empty {Y : Type u} [TopologicalSpace Y] (hE : IsEmpty Y) (m : ℤ)
    (hm : -1 ≤ m) : dim Y ≤ (m : WithTop ℤ) :=
  ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hE)).le.trans (WithTop.coe_le_coe.2 hm)

/-- Nested subspaces `F ∩ G` viewed in either order are homeomorphic. -/
private def c727_homeo {Y : Type u} [TopologicalSpace Y] (S T : Set Y) :
    ↥{y : ↥S | y.1 ∈ T} ≃ₜ ↥{z : ↥T | z.1 ∈ S} where
  toFun x := ⟨⟨x.1.1, x.2⟩, x.1.2⟩
  invFun z := ⟨⟨z.1.1, z.2⟩, z.1.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_subtypeVal.comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_subtypeVal.comp continuous_subtypeVal

/-- The induction behind 7.2.7: on the level `n` of `ind`. -/
private lemma c727_main : ∀ n : ℕ, ∀ (Y : Type u) [TopologicalSpace Y], IsLindelofSpace Y →
    IndLEShift n Y → dim Y ≤ ((((n : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  intro n
  induction n with
  | zero =>
    intro Y _ _ hE
    exact c727_dim_empty hE _ (by omega)
  | succ n ih =>
    intro Y _ hY hInd
    by_cases hne : Nonempty Y
    swap
    · exact c727_dim_empty (not_nonempty_iff.1 hne) _ (by omega)
    have hreg := c727_regular hY
    have hind : ind Y ≤ ((n : ℤ) : WithTop ℤ) := (ind_le_iff Y n).2 hInd
    obtain ⟨B, hB, hBfr⟩ := (ind_le_iff_exists_base_frontier hreg n).1 hind
    have hcast : (((n + 1 : ℕ) : ℤ) - 1 : ℤ) = (n : ℤ) := by push_cast; ring
    rw [hcast]
    refine dim_le_of_separating_open_with_small_frontier (c727_normal hY) n ?_
    intro A C hA hC hAC
    obtain ⟨W, hWo, U, hUB, hAW, -, hWC, hfr⟩ :=
      exists_isOpen_sandwich_frontier_subset_iUnion_frontier_base hY hB hA hC
        (Set.disjoint_iff_inter_eq_empty.2 hAC)
    refine ⟨W, hWo, hAW, hWC, ?_⟩
    have hFrW : IsLindelofSpace ↥(frontier W) := c727_lind_closed hY isClosed_frontier
    cases n with
    | zero =>
      -- every `Fr U_i` is empty, hence so is `Fr W`
      have hE : IsEmpty ↥(frontier W) := by
        refine ⟨fun x => ?_⟩
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr x.2)
        have h1 := hBfr (U i) (hUB i)
        have : IsEmpty ↥(frontier (U i)) := c727_empty_of_ind_le (by simpa using h1)
        exact this.elim ⟨x.1, hi⟩
      exact c727_dim_empty hE _ (by omega)
    | succ m =>
      have hcast2 : (((m + 1 : ℕ) : ℤ) - 1 : ℤ) = (m : ℤ) := by push_cast; ring
      rw [hcast2]
      let F : ℕ → Set ↥(frontier W) := fun j => {y | y.1 ∈ frontier (U j)}
      have hFc : ∀ j, IsClosed (F j) := fun j =>
        isClosed_frontier.preimage continuous_subtypeVal
      refine dim_le_of_countable_closed_cover_of_normal (c727_normal hFrW) m F
        ⟨?_, hFc⟩ ?_
      · refine eq_univ_of_forall fun x => ?_
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hfr x.2)
        exact mem_iUnion.2 ⟨i, hi⟩
      · intro j
        have hLj : IsLindelofSpace ↥(F j) := c727_lind_closed hFrW (hFc j)
        have hregU : IsRegularSpace ↥(frontier (U j)) :=
          c727_regular (c727_lind_closed hY isClosed_frontier)
        have hindF : ind ↥(F j) ≤ ((m : ℤ) : WithTop ℤ) := by
          rw [ind_eq_of_homeomorphic (c727_regular hLj)
            (homeomorphic_iff_nonempty.2 ⟨c727_homeo (frontier W) (frontier (U j))⟩)]
          refine (ind_subspace_le_ind hregU _).trans ?_
          have h1 := hBfr (U j) (hUB j)
          rwa [hcast2] at h1
        have := ih ↥(F j) hLj ((ind_le_iff _ m).1 hindF)
        rwa [hcast2] at this

/-- Engelking 7.2.7. For every Lindelöf space `X`, the covering dimension `dim X` is at most the
Menger-Urysohn dimension `ind X`. -/
theorem dim_le_ind_of_isLindelofSpace {X : Type u} [TopologicalSpace X] (hX : IsLindelofSpace X) :
    dim X ≤ ind X := by
  classical
  by_cases hk : ∃ k : ℕ, IndLEShift k X
  · have hval : ind X = ((((Nat.find hk : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
      unfold ind levelValue
      split_ifs with h
      · rfl
      · exact absurd hk h
    rw [hval]
    exact c727_main _ X hX (Nat.find_spec hk)
  · have hval : ind X = ⊤ := by
      unfold ind levelValue
      split_ifs with h
      · exact absurd h hk
      · rfl
    rw [hval]
    exact le_top

end Engelking

end I7_2_7

section I7_2_8

open Set Topology
namespace Engelking

universe u

/-- The frontier of a set in a normal space is a closed subspace, hence normal. -/
private theorem i728_frontier_normal {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (U : Set X) : IsNormalSpace ↥(frontier U) := by
  obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 hX
  have : T1Space X := h1
  have : NormalSpace X := h2
  rw [isNormalSpace_iff]
  exact ⟨inferInstance, isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace⟩

/-- Separation in a normal space: a closed set inside an open set has an open neighbourhood
whose closure stays inside the open set. -/
private theorem i728_sep {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {A V : Set X}
    (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  exact normal_exists_closure_subset hA hV hAV

/-- A space with `Ind`-level `0` is empty, hence has `dim X = -1`. -/
private theorem i728_dim_neg_one {Y : Type u} [TopologicalSpace Y] (hY : IsEmpty Y) :
    dim Y ≤ ((-1 : ℤ) : WithTop ℤ) :=
  ((dim_eq_neg_one_iff Y).2 ((dimLE_neg_one_iff Y).2 hY)).le

/-- Induction on the level: a normal space with `IndLargeLEShift k` has `dim ≤ k - 1`. -/
private theorem i728_main (k : ℕ) :
    ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → IndLargeLEShift k X →
      dim X ≤ (((k : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  induction k with
  | zero =>
    intro X _ _ h
    have hE : IsEmpty X := h
    simpa using i728_dim_neg_one hE
  | succ k ih =>
    intro X _ hX h
    have key := dim_le_of_separating_open_with_small_frontier hX k ?_
    · simpa using key
    · intro A B hA hB hAB
      have hAB' : Disjoint A B := disjoint_iff_inter_eq_empty.2 hAB
      have hst : A ⊆ Bᶜ := fun x hx hxB => Set.disjoint_left.1 hAB' hx hxB
      obtain ⟨V2, hV2o, hAV2, hcl⟩ := i728_sep hX hA hB.isOpen_compl hst
      obtain ⟨U, hUo, hAU, hUV2, hfr⟩ := h A V2 hA hV2o hAV2
      refine ⟨U, hUo, hAU, (closure_mono hUV2).trans hcl, ?_⟩
      exact ih _ (i728_frontier_normal hX U) hfr

/-- Engelking 7.2.8: for every normal space `X`, the covering dimension `dim X` is at most the
Brouwer-Čech dimension `Ind X`. -/
theorem dim_le_Ind_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) :
    dim X ≤ Ind X := by
  by_cases htop : Ind X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  rw [← hm]
  have hlow : ((-1 : ℤ) : WithTop ℤ) ≤ Ind X := by
    unfold Ind levelValue
    split_ifs with h
    · exact WithTop.coe_le_coe.2 (by omega)
    · exact le_top
  rw [← hm] at hlow
  have hm1 : (-1 : ℤ) ≤ m := WithTop.coe_le_coe.1 hlow
  by_cases hneg : m = -1
  · subst hneg
    have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 hm.symm
    exact i728_dim_neg_one hE
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, m = (n : ℤ) := ⟨m.toNat, (Int.toNat_of_nonneg (by omega)).symm⟩
    have hI : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hm.symm.le
    have h2 := i728_main (n + 1) X hX hI
    simpa using h2

end Engelking

end I7_2_8

section I7_2_12

open Set Topology
namespace Engelking

universe u

/-- One half of the argument: if `f` is a continuous function with zero set `L`, and `U`, `V` are
disjoint open sets with complement `Lᶜ = U ∪ V`, then `U` is functionally open. The function used
is `f` on `U ∪ L` and `0` on `V ∪ L`; it is continuous by pasting along the two closed sets
`Uᶜ` and `Vᶜ`, which cover the space because `U ∩ V = ∅`. -/
private theorem isFunctionallyOpen_aux {X : Type u} [TopologicalSpace X] {L U V : Set X}
    {f : X → unitInterval} (hf : Continuous f) (hfL : L = f ⁻¹' {0}) (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∩ V = ∅) (hLc : Lᶜ = U ∪ V) : IsFunctionallyOpen U := by
  classical
  let g : X → unitInterval := fun x => if x ∈ Uᶜ then 0 else f x
  -- `g` is `0` on the closed set `Uᶜ`.
  have hg1 : ContinuousOn g Uᶜ := by
    have hc : ContinuousOn (fun _ : X => (0 : unitInterval)) Uᶜ := continuousOn_const
    refine hc.congr ?_
    intro x hx
    simp only [g, hx, ↓reduceIte]
  -- `g` agrees with `f` on the closed set `Vᶜ`.
  have hg2 : ContinuousOn g Vᶜ := by
    refine hf.continuousOn.congr ?_
    intro x hx
    by_cases hxU : x ∈ U
    · have hxU' : x ∉ Uᶜ := fun h => h hxU
      simp only [g, hxU', ↓reduceIte]
    · have hxU' : x ∈ Uᶜ := hxU
      have hxL : x ∈ L := by
        by_contra hxL
        have : x ∈ Lᶜ := hxL
        rw [hLc] at this
        rcases this with h | h
        · exact hxU h
        · exact hx h
      have hfx : f x = 0 := by
        rw [hfL] at hxL
        exact hxL
      simp only [g, hxU', hfx, ↓reduceIte]
  have hcov : Uᶜ ∪ Vᶜ = univ := by
    rw [← compl_inter, hUV, compl_empty]
  have hcont : Continuous g := by
    rw [← continuousOn_univ, ← hcov]
    exact hg1.union_of_isClosed hg2 hU.isClosed_compl hV.isClosed_compl
  refine ⟨g, hcont, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff]
  constructor
  · intro hx
    simp only [g, hx, ↓reduceIte]
  · intro hx
    by_contra hxU
    have hgx : f x = 0 := by
      simp only [g, hxU, ↓reduceIte] at hx
      exact hx
    have hxL : x ∈ L := by
      rw [hfL, mem_preimage, mem_singleton_iff]
      exact hgx
    have hxU2 : x ∈ U := by simpa using hxU
    have : x ∈ Lᶜ := by
      rw [hLc]
      exact Or.inl hxU2
    exact this hxL

/-- Engelking 7.2.12. If a partition `L` between subsets `A` and `B` of a topological space `X` is functionally
closed, then the open sets `U` and `V` witnessing the partition (equation (9)) are functionally open. -/
theorem isFunctionallyOpen_of_functionallyClosed_partition {X : Type u} [TopologicalSpace X]
    {A B L : Set X} (hL : IsFunctionallyClosed L) (hpart : IsPartition L A B) :
    ∀ U V : Set X, IsOpen U → IsOpen V → A ⊆ U → B ⊆ V → U ∩ V = ∅ → Lᶜ = U ∪ V →
      IsFunctionallyOpen U ∧ IsFunctionallyOpen V := by
  intro U V hU hV _hAU _hBV hUV hLc
  have _hpart_unused := hpart
  obtain ⟨f, hf, hfL⟩ := hL
  -- The argument is symmetric in `U` and `V`.
  refine ⟨isFunctionallyOpen_aux hf hfL hU hV hUV hLc,
    isFunctionallyOpen_aux hf hfL hV hU ?_ ?_⟩
  · rw [inter_comm]
    exact hUV
  · rw [union_comm]
    exact hLc

end Engelking

end I7_2_12

section I7_2_14

open Set Topology
namespace Engelking

universe u

/-- An order bound `≤ n` on a family of `n + 2` sets makes their total intersection empty. -/
private theorem iInter_eq_empty_of_orderLE {X : Type u} {n : ℕ} {V : Fin (n + 2) → Set X}
    (h : OrderLE V (n : ℤ)) : ⋂ i, V i = ∅ := by
  have := h Finset.univ (by simp)
  simpa using this

/-- Complementation exchanges the two conditions: a `P`-shrinking of a `P`-cover with empty total
intersection is the same as a `Q`-cover of complements with empty total intersection, and conversely. -/
private theorem compl_equiv {X : Type u} [TopologicalSpace X] (P Q : Set X → Prop)
    (hPQ : ∀ A, P A → Q Aᶜ) (hQP : ∀ A, Q A → P Aᶜ) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, (IsCover U ∧ ∀ i, P (U i)) →
        ∃ W : Fin (n + 2) → Set X, (IsCover W ∧ ∀ i, P (W i)) ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, Q (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, (IsCover F ∧ ∀ i, Q (F i)) ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  constructor
  · intro h B hB hBe
    obtain ⟨W, ⟨hWc, hWP⟩, hWs, hWe⟩ := h (fun i => (B i)ᶜ)
      ⟨by show ⋃ i, (B i)ᶜ = univ; rw [← compl_iInter, hBe, compl_empty], fun i => hQP (B i) (hB i)⟩
    have hWc' : ⋃ i, W i = univ := hWc
    refine ⟨fun i => (W i)ᶜ, ⟨?_, fun i => hPQ (W i) (hWP i)⟩, ?_, fun i => ?_⟩
    · show ⋃ i, (W i)ᶜ = univ
      rw [← compl_iInter, hWe, compl_empty]
    · show ⋂ i, (W i)ᶜ = ∅
      rw [← compl_iUnion, hWc', compl_univ]
    · intro x hx hxW
      exact (hWs.2 i hxW) hx
  · intro h U hU
    obtain ⟨hUc, hUP⟩ := hU
    have hUc' : ⋃ i, U i = univ := hUc
    obtain ⟨F, ⟨hFc, hFQ⟩, hFe, hBF⟩ := h (fun i => (U i)ᶜ) (fun i => hPQ (U i) (hUP i))
      (by show ⋂ i, (U i)ᶜ = ∅; rw [← compl_iUnion, hUc', compl_univ])
    have hFc' : ⋃ i, F i = univ := hFc
    have hWcov : IsCover (fun i => (F i)ᶜ) := by
      show ⋃ i, (F i)ᶜ = univ
      rw [← compl_iInter, hFe, compl_empty]
    have hWe : ⋂ i, (fun i => (F i)ᶜ) i = ∅ := by
      show ⋂ i, (F i)ᶜ = ∅
      rw [← compl_iUnion, hFc', compl_univ]
    refine ⟨fun i => (F i)ᶜ, ⟨hWcov, fun i => hQP (F i) (hFQ i)⟩, ⟨hWcov, ?_⟩, hWe⟩
    intro i x hxW
    by_contra hxU
    exact hxW (hBF i hxU)

/-- The normal-case complementation: open shrinkings of open covers correspond to closed covers of closed
families. -/
private theorem normal_compl {X : Type u} [TopologicalSpace X] (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have key := compl_equiv (X := X) IsOpen IsClosed (fun _ h => h.isClosed_compl) (fun _ h => h.isOpen_compl) n
  constructor
  · intro h
    exact key.1 (fun U hU => by
      obtain ⟨W, hWs, hWc, he⟩ := h U hU
      exact ⟨W, hWc, hWs, he⟩)
  · intro h U hU
    obtain ⟨W, hWc, hWs, he⟩ := key.2 h U hU
    exact ⟨W, hWs, hWc, he⟩

/-- Engelking 7.2.14 (Tychonoff case, functionally open covers and shrinkings). For a Tychonoff space `X` and a
natural number `n`, `dim X ≤ n` holds iff every functionally open cover indexed by `n + 2` elements has a functionally
open shrinking whose members have empty common intersection. -/
theorem dim_le_iff_forall_functionallyOpen_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅ := by
  constructor
  · intro hdim U hU
    have key := (dim_le_tfae_of_isTychonoff hX n).out 1 2
    obtain ⟨V, hVs, hVo, hVord⟩ := key.1 hdim (n + 2) U hU
    exact ⟨V, ⟨hVs.1, hVo⟩, hVs, iInter_eq_empty_of_orderLE hVord⟩
  · exact dim_le_of_forall_functionallyOpen_shrinking_iInter_eq_empty hX n

/-- Engelking 7.2.14 (Tychonoff case, functionally closed form). For a Tychonoff space `X` and a natural number `n`,
`dim X ≤ n` holds iff for every family of `n + 2` functionally closed sets with empty common intersection there is a
functionally closed cover with empty common intersection whose members contain the given sets respectively. -/
theorem dim_le_iff_forall_functionallyClosed_cover_of_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsFunctionallyClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsFunctionallyClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i :=
  (dim_le_iff_forall_functionallyOpen_shrinking_iInter_eq_empty hX n).trans
    (compl_equiv (X := X) IsFunctionallyOpen IsFunctionallyClosed (fun _ h => h)
      (fun A h => by show IsFunctionallyClosed Aᶜᶜ; rwa [compl_compl]) n)

/-- Engelking 7.2.14 (Tychonoff case, the two conditions are equivalent). For a Tychonoff space `X` and a natural
number `n`, the functionally open shrinking condition with `n + 2` members is equivalent to the functionally closed
cover condition with `n + 2` members. -/
theorem forall_functionallyOpen_shrinking_iff_forall_functionallyClosed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsFunctionallyOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsFunctionallyOpenCover W ∧ IsShrinking U W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsFunctionallyClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsFunctionallyClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have _unused := hX
  exact compl_equiv (X := X) IsFunctionallyOpen IsFunctionallyClosed (fun _ h => h)
    (fun A h => by show IsFunctionallyClosed Aᶜᶜ; rwa [compl_compl]) n

/-- Engelking 7.2.14 (normal case, open covers and shrinkings). For a normal space `X` and a natural number `n`,
`dim X ≤ n` holds iff every open cover indexed by `n + 2` elements has an open shrinking whose members have empty
common intersection. -/
theorem dim_le_iff_forall_open_shrinking_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅ := by
  constructor
  · intro hdim U hU
    have key := (tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)).out 1 3
    obtain ⟨V, hVs, hVo, hVord⟩ := key.1 hdim (n + 2) U hU
    exact ⟨V, hVs, ⟨hVs.1, hVo⟩, iInter_eq_empty_of_orderLE hVord⟩
  · intro h
    exact dim_le_of_forall_open_shrinking_iInter_eq_empty hX n
      (fun U hU => by
        obtain ⟨W, hWs, hWc, he⟩ := h U hU
        exact ⟨W, hWc, hWs, he⟩)

/-- Engelking 7.2.14 (normal case, closed form). For a normal space `X` and a natural number `n`, `dim X ≤ n` holds
iff for every family of `n + 2` closed sets with empty common intersection there is a closed cover with empty common
intersection whose members contain the given sets respectively. -/
theorem dim_le_iff_forall_closed_cover_of_iInter_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i :=
  (dim_le_iff_forall_open_shrinking_iInter_eq_empty hX n).trans (normal_compl n)

/-- Engelking 7.2.14 (normal case, the two conditions are equivalent). For a normal space `X` and a natural number
`n`, the open shrinking condition with `n + 2` members is equivalent to the closed cover condition with `n + 2`
members. -/
theorem forall_open_shrinking_iff_forall_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    (∀ U : Fin (n + 2) → Set X, IsOpenCover U →
        ∃ W : Fin (n + 2) → Set X, IsShrinking U W ∧ IsOpenCover W ∧ ⋂ i, W i = ∅) ↔
      ∀ B : Fin (n + 2) → Set X, (∀ i, IsClosed (B i)) → ⋂ i, B i = ∅ →
        ∃ F : Fin (n + 2) → Set X, IsClosedCover F ∧ ⋂ i, F i = ∅ ∧ ∀ i, B i ⊆ F i := by
  have _unused := hX
  exact normal_compl n

end Engelking

end I7_2_14

section I7_2_3

open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A functionally open set is open. -/
private theorem isOpen_of_fo_7_2_3 {Y : Type*} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- A space with no points has covering dimension at most `n`. -/
private theorem dimLE_of_isEmpty_7_2_3 {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] (n : ℤ) :
    DimLE n Y := by
  intro k U _
  refine ⟨0, fun j => j.elim0, ⟨?_, fun j => j.elim0⟩, fun t => t.elim0, ?_⟩
  · unfold IsCover
    exact Set.eq_univ_of_forall fun y => isEmptyElim y
  · intro F _
    ext y
    constructor <;> intro _ <;> exact isEmptyElim y

/-- A cover indexed by `ULift (Fin k)` is a cover iff its reindexing by `Fin k` is. -/
private theorem isCover_ulift_iff_7_2_3 {Y : Type u} {k : ℕ} (A : ULift.{u} (Fin k) → Set Y) :
    IsCover A ↔ IsCover (fun i : Fin k => A ⟨i⟩) := by
  rw [isCover_iff_forall_exists, isCover_iff_forall_exists]
  constructor
  · intro h x
    obtain ⟨j, hj⟩ := h x
    exact ⟨j.down, hj⟩
  · intro h x
    obtain ⟨i, hi⟩ := h x
    exact ⟨⟨i⟩, hi⟩

/-- Shrinking the sets of an order bound keeps the order bound. -/
private theorem orderLE_mono_7_2_3 {Y S : Type*} {A B : S → Set Y} {n : ℤ} (h : OrderLE A n)
    (hBA : ∀ s, B s ⊆ A s) : OrderLE B n := by
  intro F hF
  exact Set.eq_empty_of_subset_empty ((Set.iInter₂_mono fun s _ => hBA s).trans (h F hF).subset)

/-- Reindexing an order bound from `ULift (Fin k)` to `Fin k`. -/
private theorem orderLE_ulift_7_2_3 {Y : Type u} {k : ℕ} {V : ULift.{u} (Fin k) → Set Y} {n : ℤ}
    (h : OrderLE V n) : OrderLE (fun i : Fin k => V ⟨i⟩) n := by
  intro F hF
  have hF' := h (F.map ⟨ULift.up, ULift.up_injective⟩) (by rwa [Finset.card_map])
  have e : (⋂ s ∈ F.map ⟨ULift.up, ULift.up_injective⟩, V s) = ⋂ s ∈ F, V ⟨s⟩ := by
    ext x
    simp
  rw [e] at hF'
  exact hF'

/-- Engelking 7.2.3. The locally finite sum theorem for covering dimension. If `X` is a normal space
and `F = {F_s}_{s ∈ S}` is a locally finite closed cover of `X` such that every member `F_s` has
covering dimension `≤ n`, then `dim X ≤ n`. The dimension of each member is taken with its subspace
topology. -/
theorem dimLE_of_isNormalSpace_locallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    {S : Type*} (hX : IsNormalSpace X) (F : S → Set X) (hcov : IsClosedCover F)
    (hlf : LocallyFiniteFamily F) (n : ℤ) (hF : ∀ s, DimLE n ↥(F s)) :
    DimLE n X := by
  classical
  by_cases hn : 0 ≤ n
  · lift n to ℕ using hn
    intro k U hU
    have hUc : IsCover (fun i : ULift.{u} (Fin k) => U i.down) :=
      (isCover_ulift_iff_7_2_3 _).2 hU.1
    have hUo : IsOpenCover (fun i : ULift.{u} (Fin k) => U i.down) :=
      ⟨hUc, fun i => isOpen_of_fo_7_2_3 (hU.2 i.down)⟩
    have hcov' : ⋃ s, F s = univ := hcov.1
    let Fi : ↥(Set.range F) → Set X := fun t => t.1
    have hFc : IsClosedCover Fi := by
      refine ⟨?_, fun t => ?_⟩
      · refine Set.eq_univ_of_forall fun x => ?_
        have hx : x ∈ ⋃ s, F s := by
          rw [hcov']
          exact mem_univ x
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨⟨F s, mem_range_self s⟩, hs⟩
      · obtain ⟨s, hs⟩ := t.2
        show IsClosed t.1
        rw [← hs]
        exact hcov.2 s
    have hFlf : LocallyFiniteFamily Fi := by
      intro x
      obtain ⟨V, hVn, hfin⟩ := hlf x
      refine ⟨V, hVn, (hfin.image (fun s => (⟨F s, mem_range_self s⟩ : ↥(Set.range F)))).subset ?_⟩
      rintro ⟨_, s, rfl⟩ hne
      exact ⟨s, hne, rfl⟩
    have hdim : ∀ t : ↥(Set.range F), dim ↥(Fi t) ≤ ((n : ℤ) : WithTop ℤ) := by
      intro t
      obtain ⟨s, hs⟩ := t.2
      show dim ↥(t.1) ≤ _
      rw [← hs]
      exact (dim_le_iff _ n).2 (hF s)
    have hmeet : ∀ t : ↥(Set.range F),
        {i : ULift.{u} (Fin k) | (Fi t ∩ (fun j : ULift.{u} (Fin k) => U j.down) i).Nonempty}.Finite :=
      fun t => Set.toFinite _
    obtain ⟨V, hVsh, hVord⟩ :=
      exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX
        (fun j : ULift.{u} (Fin k) => U j.down) hUo Fi hFc hFlf n hdim hmeet
    obtain ⟨hVo, hVsub⟩ := isOpenShrinking_iff.1 hVsh
    have hVf : IsOpenCover (fun i : Fin k => V ⟨i⟩) :=
      ⟨(isCover_ulift_iff_7_2_3 V).1 hVo.1, fun i => hVo.2 ⟨i⟩⟩
    obtain ⟨_, W, _, _, hWsh, hWfo, _⟩ :=
      exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k (fun i : Fin k => V ⟨i⟩) hVf
    refine ⟨k, W, ⟨hWsh.1, hWfo⟩, fun i => ⟨i, (hWsh.2 i).trans (hVsub ⟨i⟩)⟩, ?_⟩
    exact orderLE_mono_7_2_3 (orderLE_ulift_7_2_3 hVord) (fun i => hWsh.2 i)
  · have hemp : ∀ s, IsEmpty ↥(F s) := fun s =>
      (dimLE_neg_one_iff _).1 (dimLE_of_le (m := -1) (hF s) (by omega))
    have hcov' : ⋃ s, F s = univ := hcov.1
    have : IsEmpty X := ⟨fun x => by
      have hx : x ∈ ⋃ s, F s := by
        rw [hcov']
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      exact (hemp s).false ⟨x, hs⟩⟩
    exact dimLE_of_isEmpty_7_2_3 n

end Engelking

end I7_2_3

section I7_2_4

open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A functionally open set is open. -/
private theorem isOpen_of_isFunctionallyOpen_7_2_4 {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- Regrouping: if `σ` sends indices to `I`, the unions over fibres of `σ` have order at most that
of the original family. -/
private theorem orderLE_fiber_7_2_4 {X : Type u} [TopologicalSpace X] {I T : Type u} (σ : T → I)
    (V : T → Set X) (n : ℤ) (hV : OrderLE V n) :
    OrderLE (fun i => ⋃ t, ⋃ (_ : σ t = i), V t) n := by
  classical
  intro J hJ
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  rcases J.eq_empty_or_nonempty with hJe | ⟨i0, hi0⟩
  · -- the empty index set: the order hypothesis on `∅` forces the intersection to be empty
    subst hJe
    have h0 := hV ∅ (by simpa using hJ)
    have hx' : x ∈ ⋂ s ∈ (∅ : Finset T), V s := Set.mem_iInter₂.2 fun s hs => absurd hs (Finset.notMem_empty s)
    rw [h0] at hx'
    exact Set.notMem_empty x hx'
  have hex : ∀ i ∈ J, ∃ t, σ t = i ∧ x ∈ V t := by
    intro i hi
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx i hi)
    obtain ⟨hσ, hxt⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, hσ, hxt⟩
  obtain ⟨t0, -, -⟩ := hex i0 hi0
  have : Nonempty T := ⟨t0⟩
  choose! g hgσ hgV using hex
  have hinj : Set.InjOn g J := fun i hi j hj hij => by
    rw [← hgσ i hi, ← hgσ j hj, hij]
  have hcard : (J.image g).card = J.card := Finset.card_image_of_injOn hinj
  have hmem : x ∈ ⋂ t ∈ J.image g, V t := Set.mem_iInter₂.2 fun t ht => by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ht
    exact hgV i hi
  have hcard' : n + 2 ≤ ((J.image g).card : ℤ) := by rw [hcard]; exact hJ
  rw [hV (J.image g) hcard'] at hmem
  exact Set.notMem_empty x hmem

/-- A family indexed by a finite type is locally finite. -/
private theorem locallyFinite_of_finite_7_2_4 {X : Type u} [TopologicalSpace X] {ι : Type u}
    [Finite ι] (U : ι → Set X) : LocallyFiniteFamily U :=
  fun x => ⟨univ, ⟨isOpen_univ, mem_univ x⟩, Set.toFinite _⟩

/-- The regrouping step of 7.2.4 (iii) to (i): from open refinements of order at most `n` of locally
finite open covers, we get a functionally open refinement of order at most `n` of a finite functionally
open cover, by regrouping, shrinking and applying Urysohn's lemma (as in the argument of 7.1.6). -/
private theorem exists_functionallyOpen_refinement_7_2_4 {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ)
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ))
    {ι : Type u} [Finite ι] (U : ι → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ G : ι → Set X, IsFunctionallyOpenCover G ∧ IsRefinement G U ∧ OrderLE G (n : ℤ) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨hUcov, hUfo⟩ := hU
  have hUo : IsOpenCover U := ⟨hUcov, fun s => isOpen_of_isFunctionallyOpen_7_2_4 (hUfo s)⟩
  obtain ⟨T, V, hVo, hVref, hVord⟩ := h ι U (locallyFinite_of_finite_7_2_4 U) hUo
  have hVcov : ⋃ t, V t = univ := hVo.1
  choose σ hσ using hVref
  -- regroup the refinement by the index of a member of `U` containing it
  have hWo : ∀ i, IsOpen (⋃ t, ⋃ (_ : σ t = i), V t) := fun i =>
    isOpen_iUnion fun t => isOpen_iUnion fun _ => hVo.2 t
  have hWcov : ⋃ i, (⋃ t, ⋃ (_ : σ t = i), V t) = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by rw [hVcov]; exact mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨σ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  have hWU : ∀ i, (⋃ t, ⋃ (_ : σ t = i), V t) ⊆ U i := by
    intro i x hx
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    obtain ⟨hσt, hxt⟩ := Set.mem_iUnion.1 ht
    subst hσt
    exact hσ t hxt
  have hWord := orderLE_fiber_7_2_4 σ V (n : ℤ) hVord
  -- an open shrinking of the regrouped family, with closures inside the members
  have hfinW : ∀ x ∈ (univ : Set X), {i | x ∈ ⋃ t, ⋃ (_ : σ t = i), V t}.Finite :=
    fun x _ => Set.toFinite _
  obtain ⟨v, hvcov, -, hvW⟩ := exists_subset_iUnion_closure_subset isClosed_univ hWo hfinW
    (Set.univ_subset_iff.2 hWcov)
  -- Urysohn functions
  have hfun : ∀ i, ∃ f : C(X, ℝ), EqOn f 0 (⋃ t, ⋃ (_ : σ t = i), V t)ᶜ ∧
      EqOn f 1 (closure (v i)) ∧ ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := fun i =>
    exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvW i hx'))
  choose f hf0 hf1 _ using hfun
  obtain ⟨G, hG⟩ : ∃ G : ι → Set X, ∀ i, G i = (f i : X → ℝ) ⁻¹' ({0}ᶜ : Set ℝ) :=
    ⟨_, fun _ => rfl⟩
  have hGfo : ∀ i, IsFunctionallyOpen (G i) := fun i =>
    isFunctionallyOpen_iff_exists_real.2 ⟨f i, (f i).continuous, hG i⟩
  have hGW : ∀ i, G i ⊆ ⋃ t, ⋃ (_ : σ t = i), V t := by
    intro i x hx
    rw [hG i] at hx
    by_contra hxW
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    exact hx (hf0 i hxW)
  have hGcov : ⋃ i, G i = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hvcov (mem_univ x))
    refine Set.mem_iUnion.2 ⟨i, ?_⟩
    rw [hG i]
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
    rw [hf1 i (subset_closure hi)]
    norm_num
  refine ⟨G, ⟨hGcov, hGfo⟩, fun i => ⟨i, (hGW i).trans (hWU i)⟩, ?_⟩
  intro J hJ
  exact Set.eq_empty_of_subset_empty (((Set.iInter₂_mono fun i _ => hGW i)).trans (hWord J hJ).le)

/-- Engelking 7.2.4 (iii) to (i), in the form used by the glossary: every finite functionally open cover
has a finite functionally open refinement of order at most `n`. -/
private theorem dimLE_of_openRefinement_7_2_4 {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ)
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ))
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ (m : ℕ) (V : Fin m → Set X), IsFunctionallyOpenCover V ∧ IsRefinement V U ∧
      OrderLE V (n : ℤ) := by
  have hUcov : ⋃ i : ULift.{u} (Fin k), U i.down = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ j, U j by rw [hU.1]; exact mem_univ x)
    exact Set.mem_iUnion.2 ⟨ULift.up j, by simpa using hj⟩
  obtain ⟨G, hGfo, hGref, hGord⟩ := exists_functionallyOpen_refinement_7_2_4 hX n h
    (ι := ULift.{u} (Fin k)) (fun i => U i.down) ⟨hUcov, fun i => hU.2 i.down⟩
  refine ⟨k, fun j => G (ULift.up j), ⟨?_, fun j => hGfo.2 (ULift.up j)⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ i, G i by rw [hGfo.1]; exact mem_univ x)
    exact Set.mem_iUnion.2 ⟨i.down, by simpa using hi⟩
  · intro j
    obtain ⟨s, hs⟩ := hGref (ULift.up j)
    exact ⟨s.down, hs⟩
  · intro J hJ
    have hJ' : n + 2 ≤ ((J.map Equiv.ulift.symm.toEmbedding).card : ℤ) := by
      rw [Finset.card_map]; exact hJ
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hmem : x ∈ ⋂ i ∈ J.map Equiv.ulift.symm.toEmbedding, G i :=
      Set.mem_iInter₂.2 fun i hi => by
        obtain ⟨j, hj, rfl⟩ := Finset.mem_map.1 hi
        exact Set.mem_iInter₂.1 hx j hj
    rw [hGord _ hJ'] at hmem
    exact Set.notMem_empty x hmem

/-! ### The main statement -/

/-- Engelking 7.2.4 (Dowker's characterization of covering dimension for normal spaces). For a normal space `X`
and a natural number `n`, the following three conditions are equivalent: (i) `dim X ≤ n`; (ii) every locally finite
open cover of `X` has an open shrinking of order at most `n`; (iii) every locally finite open cover of `X` has an
open refinement of order at most `n`. Covers are indexed by `S : Type u`, and the refinement is indexed by some
`T : Type u`, as in the glossary conventions (decision D1). -/
theorem dowker_tfae {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (n : ℕ) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ),
      ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ) ].TFAE := by
  tfae_have 1 → 2 := by
    intro h S U hlf hU
    have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    -- the sets `F_T` for nonempty finite `T ⊆ S`
    obtain ⟨F, hF⟩ : ∃ F : {T : Finset S // T.Nonempty} → Set X, ∀ T, F T =
        (⋂ s ∈ (T.1 : Set S), closure (U s)) ∩ ⋂ s ∈ (T.1 : Set S)ᶜ, (U s)ᶜ :=
      ⟨_, fun _ => rfl⟩
    have hmemF : ∀ T x, x ∈ F T ↔ (∀ s ∈ T.1, x ∈ closure (U s)) ∧ ∀ s, s ∉ T.1 → x ∉ U s := by
      intro T x
      rw [hF]
      simp only [Set.mem_inter_iff, Set.mem_iInter₂, Set.mem_compl_iff, Finset.mem_coe]
    have hFc : ∀ T, IsClosed (F T) := fun T => by
      rw [hF]
      exact (isClosed_biInter fun s _ => isClosed_closure).inter
        (isClosed_biInter fun s _ => (hU.2 s).isClosed_compl)
    have hFcov : ⋃ T, F T = univ := by
      refine Set.eq_univ_of_forall fun x => ?_
      obtain ⟨N, hN, hfinN⟩ := hlf x
      have hxfin : {s | x ∈ U s}.Finite := hfinN.subset fun s hs => ⟨x, hN.2, hs⟩
      obtain ⟨s0, hs0⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hU.1]; exact mem_univ x)
      have hne : hxfin.toFinset.Nonempty := ⟨s0, hxfin.mem_toFinset.2 hs0⟩
      refine Set.mem_iUnion.2 ⟨⟨hxfin.toFinset, hne⟩, ?_⟩
      rw [hmemF]
      exact ⟨fun s hs => subset_closure (hxfin.mem_toFinset.1 hs),
        fun s hs hxs => hs (hxfin.mem_toFinset.2 hxs)⟩
    have hFlf : LocallyFiniteFamily F := by
      intro x
      obtain ⟨N, hN, hfinN⟩ := hlf x
      refine ⟨N, hN, ?_⟩
      have hfinA : {A : Finset S | (A : Set S) ⊆ {s | (N ∩ U s).Nonempty}}.Finite := by
        refine (Finset.finite_toSet hfinN.toFinset.powerset).subset fun A hA => ?_
        rw [Finset.mem_coe, Finset.mem_powerset]
        intro s hs
        exact hfinN.mem_toFinset.2 (hA (Finset.mem_coe.2 hs))
      refine (hfinA.preimage (f := Subtype.val) (fun a _ b _ hab => Subtype.ext hab)).subset ?_
      rintro T ⟨y, hyN, hyF⟩
      show (T.1 : Set S) ⊆ {s | (N ∩ U s).Nonempty}
      intro s hs
      obtain ⟨z, hzN, hzU⟩ :=
        mem_closure_iff.1 (((hmemF T y).1 hyF).1 s (Finset.mem_coe.1 hs)) N hN.1 hyN
      exact ⟨z, hzN, hzU⟩
    have hmeet : ∀ T, {s | (F T ∩ U s).Nonempty}.Finite := by
      intro T
      refine (Finset.finite_toSet T.1).subset ?_
      rintro s ⟨y, hyF, hyU⟩
      exact by_contra fun hs => ((hmemF T y).1 hyF).2 s (fun h' => hs (Finset.mem_coe.2 h')) hyU
    have hdim : ∀ T, dim ↥(F T) ≤ ((n : ℤ) : WithTop ℤ) := fun T =>
      (dim_closedSubspace_le_dim_of_isNormalSpace hX (F T) (hFc T)).trans h
    exact exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX U hU F ⟨hFcov, hFc⟩ hFlf n
      hdim hmeet
  tfae_have 2 → 3 := by
    intro h S U hlf hU
    obtain ⟨V, hV, hord⟩ := h S U hlf hU
    exact ⟨S, V, hV.isOpenCover, fun t => ⟨t, hV.1.2 t⟩, hord⟩
  tfae_have 3 → 1 := by
    intro h
    exact (dim_le_iff X n).2 fun k U hU => dimLE_of_openRefinement_7_2_4 hX n h k U hU
  tfae_finish

end Engelking

end I7_2_4

section I7_2_D_paracompact_variants

open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A paracompact space is normal (the Hausdorff property is part of the glossary's `IsParacompact`). -/
private theorem isNormalSpace_7_2_D {X : Type u} [TopologicalSpace X] (hX : IsParacompact X) :
    IsNormalSpace X := by
  have hp := isParacompact_iff.1 hX
  have := hp.1
  have := hp.2
  exact isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Order is monotone under pointwise inclusion of families. -/
private theorem orderLE_of_subset_7_2_D {X S : Type u} [TopologicalSpace X] {A B : S → Set X} {n : ℤ}
    (hsub : ∀ s, B s ⊆ A s) (hA : OrderLE A n) : OrderLE B n := by
  intro F hF
  exact Set.subset_empty_iff.1 ((Set.iInter₂_mono fun s _ => hsub s).trans (hA F hF).subset)

/-- For a paracompact space of dimension at most `n`, every open cover `U` has an open shrinking
which is also locally finite and of order at most `n`. This is the Dowker argument applied to a
locally finite open refinement, followed by fibrewise union over the refinement map. -/
private theorem exists_locallyFinite_open_shrinking_7_2_D {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hdim : dim X ≤ ((n : ℤ) : WithTop ℤ))
    {S : Type u} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) ∧ LocallyFiniteFamily V := by
  have hN : IsNormalSpace X := isNormalSpace_7_2_D hX
  obtain ⟨T, B, hBc, hR, hlf⟩ := hX.2 S U hU
  have hii : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := (dowker_tfae hN n).out 1 2 |>.1 hdim
  obtain ⟨W, hW, hWord⟩ := hii T B hlf hBc
  choose φ hφ using hR
  refine ⟨fun s => ⋃ (t : T) (_ : φ t = s), W t, ?_, ?_, ?_⟩
  · -- open cover and open sets
    rw [isOpenShrinking_iff]
    refine ⟨⟨?_, fun s => isOpen_iUnion fun t => isOpen_iUnion fun _ => hW.2 t⟩, ?_⟩
    · have hcov : ⋃ t, W t = univ := hW.1.1
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ t, W t := by rw [hcov]; exact Set.mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨φ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
    · intro s
      refine Set.iUnion_subset fun t => Set.iUnion_subset fun h => ?_
      subst h
      exact (hW.1.2 t).trans (hφ t)
  · -- order
    classical
    intro F hF
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hg : ∀ s ∈ F, ∃ t : T, φ t = s ∧ x ∈ W t := by
      intro s hs
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx s hs)
      obtain ⟨h1, h2⟩ := Set.mem_iUnion.1 ht
      exact ⟨t, h1, h2⟩
    obtain ⟨s0, hs0⟩ := Finset.card_pos.1 (show 0 < F.card by omega)
    obtain ⟨t0, -, -⟩ := hg s0 hs0
    have : Nonempty T := ⟨t0⟩
    choose! g hg1 hg2 using hg
    have hinj : Set.InjOn g F := fun a ha b hb hab =>
      (hg1 a ha).symm.trans ((congrArg φ hab).trans (hg1 b hb))
    have hcard : (F.image g).card = F.card := Finset.card_image_of_injOn hinj
    have hmem : x ∈ ⋂ t ∈ F.image g, W t := Set.mem_iInter₂.2 fun t ht => by
      obtain ⟨s, hs, rfl⟩ := Finset.mem_image.1 ht
      exact hg2 s hs
    have hle : (n : ℤ) + 2 ≤ ((F.image g).card : ℤ) := by
      rw [hcard]; exact hF
    exact (Set.eq_empty_iff_forall_notMem.1 (hWord (F.image g) hle)) x hmem
  · -- locally finite
    intro x
    obtain ⟨N, hNx, hfin⟩ := hlf x
    refine ⟨N, hNx, ?_⟩
    refine (hfin.image φ).subset ?_
    rintro s ⟨y, hyN, hy⟩
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hy
    obtain ⟨h1, hyW⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, ⟨y, hyN, (hW.1.2 t) hyW⟩, h1⟩

/-- Engelking Exercise 7.1.G(a) (Morita), cited and not proved here (D2). If a family `{F_s}` of closed subsets of
a normal space `X` admits a locally finite family `{V_s}` of open sets with `F_s ⊆ V_s`, then `{F_s}` has a swelling
`{U_s}` consisting of open sets with `closure U_s ⊆ V_s`. The book uses it for the closed variants below. -/
def Cited.morita_open_swelling : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsNormalSpace X → ∀ (S : Type u) (F V : S → Set X),
    (∀ s, IsClosed (F s)) → (∀ s, IsOpen (V s)) → LocallyFiniteFamily V → (∀ s, F s ⊆ V s) →
    ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ IsSwelling F U ∧ ∀ s, closure (U s) ⊆ V s

/-- Regrouping: if `σ` sends indices to `I`, the unions over fibres of `σ` have order at most that of the
original family. -/
private theorem orderLE_fiber_7_2_D {X : Type u} [TopologicalSpace X] {I T : Type u} (σ : T → I)
    (V : T → Set X) (n : ℤ) (hV : OrderLE V n) :
    OrderLE (fun i => ⋃ t, ⋃ (_ : σ t = i), V t) n := by
  classical
  intro J hJ
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  rcases J.eq_empty_or_nonempty with hJe | ⟨i0, hi0⟩
  · subst hJe
    have h0 := hV ∅ (by simpa using hJ)
    have hx' : x ∈ ⋂ s ∈ (∅ : Finset T), V s :=
      Set.mem_iInter₂.2 fun s hs => absurd hs (Finset.notMem_empty s)
    rw [h0] at hx'
    exact Set.notMem_empty x hx'
  have hex : ∀ i ∈ J, ∃ t, σ t = i ∧ x ∈ V t := by
    intro i hi
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx i hi)
    obtain ⟨hσ, hxt⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, hσ, hxt⟩
  obtain ⟨t0, -, -⟩ := hex i0 hi0
  have : Nonempty T := ⟨t0⟩
  choose! g hgσ hgV using hex
  have hinj : Set.InjOn g J := fun i hi j hj hij => by
    rw [← hgσ i hi, ← hgσ j hj, hij]
  have hcard : (J.image g).card = J.card := Finset.card_image_of_injOn hinj
  have hmem : x ∈ ⋂ t ∈ J.image g, V t := Set.mem_iInter₂.2 fun t ht => by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ht
    exact hgV i hi
  have hcard' : n + 2 ≤ ((J.image g).card : ℤ) := by rw [hcard]; exact hJ
  rw [hV (J.image g) hcard'] at hmem
  exact Set.notMem_empty x hmem

/-- A closed shrinking of order at most `n` of each locally finite open cover gives an open shrinking of order
at most `n`: the Morita swelling preserves which finite intersections are empty, so it preserves the order. -/
private theorem dim_le_of_closed_shrinking_7_2_D {X : Type u} [TopologicalSpace X] (hX : IsParacompact X)
    (n : ℕ) (hsw : Cited.morita_open_swelling.{u})
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsClosedShrinking U V ∧ OrderLE V (n : ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have key : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
      ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
    intro S U hlf hU
    obtain ⟨A, ⟨hAsh, hAcl⟩, hord⟩ := h S U hlf hU
    obtain ⟨W, hWo, hWsw, hWcl⟩ :=
      hsw X (isNormalSpace_7_2_D hX) S A U hAcl hU.2 hlf (fun s => hAsh.2 s)
    have hAcov : ⋃ s, A s = univ := hAsh.1
    refine ⟨W, ?_, ?_⟩
    · rw [isOpenShrinking_iff]
      refine ⟨⟨?_, hWo⟩, fun s => subset_closure.trans (hWcl s)⟩
      refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ s, A s := by rw [hAcov]; exact mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨s, hWsw.1 s hs⟩
    · intro F hF
      exact (hWsw.2 F).1 (hord F hF)
  exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 2 1).1 key

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has an open shrinking of order at most `n`
(the condition (ii) of Dowker's theorem with "locally finite" dropped). -/
theorem dim_le_iff_open_cover_has_open_shrinking_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, -⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    exact ⟨V, hV, hord⟩
  · intro H
    exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 2 1).1 fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has an open refinement of order at most `n`
(the condition (iii) of Dowker's theorem with "locally finite" dropped). -/
theorem dim_le_iff_open_cover_has_open_refinement_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, -⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    exact ⟨S, V, ⟨hV.1.1, hV.2⟩, fun t => ⟨t, hV.1.2 t⟩, hord⟩
  · intro H
    exact ((dowker_tfae (isNormalSpace_7_2_D hX) n).out 3 1).1 fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has a closed shrinking of order at most `n`
(open shrinkings replaced by closed shrinkings). -/
theorem dim_le_iff_open_cover_has_closed_shrinking_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hsw : Cited.morita_open_swelling.{u}) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ V : S → Set X, IsClosedShrinking U V ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, hlf⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    have : NormalSpace X := (isNormalSpace_iff.1 (isNormalSpace_7_2_D hX)).2
    have hpf : ∀ x, {s | x ∈ V s}.Finite := (locallyFiniteFamily_iff.1 hlf).point_finite
    obtain ⟨v, hvcov, hvcl, hvV⟩ := exists_iUnion_eq_closed_subset hV.2 hpf hV.1.1
    refine ⟨v, ⟨⟨hvcov, fun s => (hvV s).trans (hV.1.2 s)⟩, hvcl⟩, ?_⟩
    exact orderLE_of_subset_7_2_D hvV hord
  · intro H
    exact dim_le_of_closed_shrinking_7_2_D hX n hsw fun S U _ hU => H S U hU

/-- Engelking 7.2.D.paracompact-variants. For a paracompact space `X` and a natural number `n`, the condition
`dim X ≤ n` is equivalent to the condition that every open cover has a locally finite closed refinement of order
at most `n` (open refinements replaced by locally finite closed refinements). -/
theorem dim_le_iff_open_cover_has_locallyFinite_closed_refinement_orderLE {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) (n : ℕ) (hsw : Cited.morita_open_swelling.{u}) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ (S : Type u) (U : S → Set X), IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsClosedCover V ∧ LocallyFiniteFamily V ∧
          IsRefinement V U ∧ OrderLE V (n : ℤ) := by
  constructor
  · intro hdim S U hU
    obtain ⟨V, hV, hord, hlf⟩ := exists_locallyFinite_open_shrinking_7_2_D hX n hdim U hU
    have : NormalSpace X := (isNormalSpace_iff.1 (isNormalSpace_7_2_D hX)).2
    have hpf : ∀ x, {s | x ∈ V s}.Finite := (locallyFiniteFamily_iff.1 hlf).point_finite
    obtain ⟨v, hvcov, hvcl, hvV⟩ := exists_iUnion_eq_closed_subset hV.2 hpf hV.1.1
    refine ⟨S, v, ⟨hvcov, hvcl⟩, locallyFiniteFamily_iff.2 ((locallyFiniteFamily_iff.1 hlf).subset hvV),
      fun t => ⟨t, (hvV t).trans (hV.1.2 t)⟩, orderLE_of_subset_7_2_D hvV hord⟩
  · intro H
    refine dim_le_of_closed_shrinking_7_2_D hX n hsw fun S U _ hU => ?_
    obtain ⟨T, V, hVcl, hVlf, hVref, hVord⟩ := H S U hU
    have hVc : ⋃ t, V t = univ := hVcl.1
    choose φ hφ using hVref
    refine ⟨fun s => ⋃ (t : T) (_ : φ t = s), V t, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
    · refine Set.eq_univ_of_forall fun x => ?_
      have hx : x ∈ ⋃ t, V t := by rw [hVc]; exact mem_univ x
      obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
      exact Set.mem_iUnion.2 ⟨φ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
    · intro s
      refine Set.iUnion_subset fun t => Set.iUnion_subset fun h => ?_
      subst h
      exact hφ t
    · intro s
      have hc : ∀ t, IsClosed (⋃ (_ : φ t = s), V t) := fun t => by
        by_cases h : φ t = s <;> simp [h, hVcl.2 t]
      have hlfg : LocallyFinite (fun t => ⋃ (_ : φ t = s), V t) :=
        (locallyFiniteFamily_iff.1 hVlf).subset fun t => Set.iUnion_subset fun _ => subset_rfl
      exact hlfg.isClosed_iUnion hc
    · exact orderLE_fiber_7_2_D φ V (n : ℤ) hVord

end Engelking

end I7_2_D_paracompact_variants

section I7_2_D_sigma_locally_finite_sum

open Set Topology
namespace Engelking

universe u

/-- A normal space is Tychonoff. -/
private theorem sigma_normal_isTychonoff {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) :
    IsTychonoff X := by
  obtain ⟨h1, _⟩ := isNormalSpace_iff.1 hX
  exact isTychonoff_iff.2 ⟨h1, inferInstance⟩

/-- A homeomorphism between `A` viewed as a subspace of the subspace `M`, and `A` itself, for `A ⊆ M`. -/
private def sigma_subtypeSubtypeEquiv {X : Type u} [TopologicalSpace X] (M A : Set X) (hA : A ⊆ M) :
    ↥(Subtype.val ⁻¹' A : Set ↥M) ≃ₜ ↥A where
  toFun y := ⟨y.1.1, y.2⟩
  invFun x := ⟨⟨x.1, hA x.2⟩, x.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun :=
    (Continuous.subtype_mk continuous_subtypeVal fun x => hA x.2).subtype_mk fun x => x.2

private theorem sigma_subtypeSubtype_homeomorphic {X : Type u} [TopologicalSpace X] (M A : Set X)
    (hA : A ⊆ M) : Homeomorphic ↥(Subtype.val ⁻¹' A : Set ↥M) ↥A :=
  ⟨⇑(sigma_subtypeSubtypeEquiv M A hA), isHomeomorphism_iff_exists_homeomorph.2 ⟨_, rfl⟩⟩

/-- Restricting a locally finite family to a subspace keeps it locally finite. -/
private theorem sigma_locallyFinite_subtype {X : Type u} [TopologicalSpace X] {S : Type u}
    (M : Set X) (A : S → Set X) (h : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => Subtype.val ⁻¹' A s : S → Set ↥M) := by
  rw [locallyFiniteFamily_iff] at h ⊢
  exact h.preimage_continuous continuous_subtypeVal

/-- The common core of the two versions of the σ-locally finite sum theorem. Writing
`S = ⋃ₖ C k` with each `{F s}_{s ∈ C k}` locally finite, the sets `Y k = ⋃_{s ∈ C k} F s` are closed,
cover `X`, and each has dimension `≤ n` by the locally finite sum theorem applied to the subspace `Y k`.
The countable sum theorem then gives `dim X ≤ n`. -/
private theorem sigma_core {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type u} (F : S → Set X) (hF : IsClosedCover F)
    (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ))
    (h721 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (G : ℕ → Set Y), IsClosedCover G → ∀ m : ℕ,
        (∀ j, dim ↥(G j) ≤ ((m : ℤ) : WithTop ℤ)) → dim Y ≤ ((m : ℤ) : WithTop ℤ))
    (h723 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (T : Type u) (G : T → Set Y), IsClosedCover G → LocallyFiniteFamily G → ∀ m : ℕ,
        (∀ t, dim ↥(G t) ≤ ((m : ℤ) : WithTop ℤ)) → dim Y ≤ ((m : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  obtain ⟨C, hCloc, hCcov⟩ := hsig
  have hTX : IsTychonoff X := sigma_normal_isTychonoff hX
  have hYcl : ∀ k : ℕ, IsClosed (⋃ s : C k, F s) := fun k =>
    (locallyFiniteFamily_iff.1 (hCloc k)).isClosed_iUnion fun s => hF.2 s
  have hYcov : IsClosedCover (fun k : ℕ => ⋃ s : C k, F s) := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, hYcl⟩
    obtain ⟨s, hs⟩ := isCover_iff_forall_exists.1 hF.1 x
    obtain ⟨k, hk⟩ := hCcov s
    exact ⟨k, mem_iUnion.2 ⟨⟨s, hk⟩, hs⟩⟩
  have hYdim : ∀ k : ℕ, dim ↥(⋃ s : C k, F s) ≤ ((n : ℤ) : WithTop ℤ) := by
    intro k
    have hnY : IsNormalSpace ↥(⋃ s : C k, F s) := by
      obtain ⟨h1, h2⟩ := isNormalSpace_iff.1 hX
      exact isNormalSpace_iff.2
        ⟨inferInstance, (IsClosed.isClosedEmbedding_subtypeVal (hYcl k)).normalSpace⟩
    have hTY : IsTychonoff ↥(⋃ s : C k, F s) :=
      isTychonoff_subspace_of_isTychonoff hTX _
    have hcovG : IsClosedCover (fun s : C k => (Subtype.val ⁻¹' F s : Set ↥(⋃ t : C k, F t))) := by
      refine ⟨isCover_iff_forall_exists.2 fun y => ?_, fun s => (hF.2 s).preimage continuous_subtypeVal⟩
      obtain ⟨s, hs⟩ := mem_iUnion.1 y.2
      exact ⟨s, hs⟩
    have hlfG := sigma_locallyFinite_subtype (⋃ s : C k, F s) (fun s : C k => F s) (hCloc k)
    refine h723 _ hnY (C k) _ hcovG hlfG n fun s => ?_
    have hsub : F s.1 ⊆ ⋃ t : C k, F t := Set.subset_iUnion (fun t : C k => F t) s
    exact (dim_eq_of_homeomorphic (isTychonoff_subspace_of_isTychonoff hTY (Subtype.val ⁻¹' F s.1))
      (isTychonoff_subspace_of_isTychonoff hTX (F s.1))
      (sigma_subtypeSubtype_homeomorphic _ _ hsub)).trans_le (hdim s.1)
  exact h721 X hX _ hYcov n hYdim

/-- Engelking 7.2.D.sigma-locally-finite-sum. The σ-locally finite sum theorem: if a normal space `X` has a
σ-locally finite closed cover `(F s)_{s ∈ S}` whose members all have covering dimension at most `n`, then `X` has
covering dimension at most `n`. -/
theorem dim_le_of_sigmaLocallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) {S : Type u} (F : S → Set X) (hF : IsClosedCover F)
    (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  refine sigma_core hX F hF hsig n hdim ?_ ?_
  · intro Y _ hY G hG m hm
    exact dim_le_of_countable_closed_cover_of_normal hY m G hG hm
  · intro Y _ hY T G hG hlf m hm
    exact (dim_le_iff Y m).2
      (dimLE_of_isNormalSpace_locallyFinite_closed_cover hY G hG hlf (m : ℤ)
        fun t => (dim_le_iff _ m).1 (hm t))

/-- Engelking 7.2.D.sigma-locally-finite-sum (the implication stated in the book). Theorems 7.2.1 (countable sum
theorem for closed covers of normal spaces) and 7.2.3 (locally finite sum theorem for normal spaces), taken as
hypotheses for all normal spaces, imply the σ-locally finite sum theorem. -/
theorem dim_le_of_sigmaLocallyFinite_closed_cover_of_sum_theorems
    (h721 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (F : ℕ → Set Y), IsClosedCover F → ∀ n : ℕ,
        (∀ j, dim ↥(F j) ≤ ((n : ℤ) : WithTop ℤ)) → dim Y ≤ ((n : ℤ) : WithTop ℤ))
    (h723 : ∀ (Y : Type u) [TopologicalSpace Y], IsNormalSpace Y →
      ∀ (T : Type u) (F : T → Set Y), IsClosedCover F → LocallyFiniteFamily F → ∀ n : ℕ,
        (∀ t, dim ↥(F t) ≤ ((n : ℤ) : WithTop ℤ)) → dim Y ≤ ((n : ℤ) : WithTop ℤ))
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {S : Type u} (F : S → Set X)
    (hF : IsClosedCover F) (hsig : IsSigmaLocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ s, dim ↥(F s) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) :=
  sigma_core hX F hF hsig n hdim h721 h723

end Engelking

end I7_2_D_sigma_locally_finite_sum

section I7_3_14

open Set Topology
namespace Engelking

universe u

/-- The cylinder of length `n` through `s`: the points agreeing with `s` in the first `n` coordinates. -/
private def cylinder_14 {M : Type u} (n : ℕ) (s : ℕ → M) : Set (ℕ → M) :=
  {x | ∀ i < n, x i = s i}

/-- A cylinder is open and closed in the product of discrete spaces. -/
private lemma isClopen_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M] (n : ℕ)
    (s : ℕ → M) : IsClopen (cylinder_14 n s) := by
  have heq : cylinder_14 n s = ⋂ i ∈ Finset.range n, (fun x : ℕ → M => x i) ⁻¹' {s i} := by
    ext x
    simp [cylinder_14]
  rw [heq]
  refine ⟨isClosed_biInter fun i _ => (isClosed_discrete _).preimage (continuous_apply i),
    isOpen_biInter_finset fun i _ => (isOpen_discrete _).preimage (continuous_apply i)⟩

/-- Two cylinders that share a point are equal, when they have the same length. -/
private lemma cylinder_eq_of_mem_inter_14 {M : Type u} {n : ℕ} {s t : ℕ → M} {y : ℕ → M}
    (hs : y ∈ cylinder_14 n s) (ht : y ∈ cylinder_14 n t) : cylinder_14 n s = cylinder_14 n t := by
  have hs' : ∀ j < n, y j = s j := hs
  have ht' : ∀ j < n, y j = t j := ht
  ext z
  constructor
  · intro h j hj
    exact (h j hj).trans ((hs' j hj).symm.trans (ht' j hj))
  · intro h j hj
    exact (h j hj).trans ((ht' j hj).symm.trans (hs' j hj))

/-- The cylinders of a fixed length form a locally finite family (in fact a partition). -/
private lemma locallyFiniteSet_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M]
    (n : ℕ) : LocallyFiniteSet (Set.range (cylinder_14 (M := M) n)) := by
  intro x
  refine ⟨cylinder_14 n x, ⟨(isClopen_cylinder_14 n x).isOpen, fun i _ => rfl⟩, ?_⟩
  refine Set.Finite.subset (Set.finite_singleton (⟨cylinder_14 n x, x, rfl⟩ :
    ↥(Set.range (cylinder_14 (M := M) n)))) ?_
  rintro ⟨_, s, rfl⟩ ⟨y, hy1, hy2⟩
  have h1 : y ∈ cylinder_14 n x := hy1
  have h2 : y ∈ cylinder_14 n s := hy2
  exact Set.mem_singleton_iff.2 (Subtype.ext (cylinder_eq_of_mem_inter_14 h2 h1))

/-- The cylinders of all lengths form a base of the product topology on `M^ℕ`. -/
private lemma isBase_cylinder_14 {M : Type u} [TopologicalSpace M] [DiscreteTopology M] :
    IsBase (⋃ n : ℕ, Set.range (cylinder_14 (M := M) n)) := by
  refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hn
    exact (isClopen_cylinder_14 n s).isOpen
  · refine ⟨{U | U ∈ ⋃ n : ℕ, Set.range (cylinder_14 (M := M) n) ∧ U ⊆ V}, fun U hU => hU.1, ?_⟩
    ext x
    constructor
    · intro hx
      obtain ⟨I, u, hu, hsub⟩ := (isOpen_pi_iff).1 hV x hx
      have hcyl : cylinder_14 (I.sup id + 1) x ⊆ (I : Set ℕ).pi u := by
        intro y hy a ha
        have hlt : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
        have hy' : y a = x a := hy a hlt
        rw [hy']
        exact (hu a ha).2
      refine ⟨cylinder_14 (I.sup id + 1) x, ⟨mem_iUnion.2 ⟨I.sup id + 1, x, rfl⟩, hcyl.trans hsub⟩,
        fun i _ => rfl⟩
    · rintro ⟨U, hU, hxU⟩
      exact hU.2 hxU

/-- Engelking 7.3.14. For every infinite cardinal `𝔪` (`ℵ₀ ≤ 𝔪`), the Baire space `B(𝔪)` has
Brouwer-Čech dimension `Ind B(𝔪) = 0`. -/
theorem Ind_baireSpaceOfWeight_eq_zero (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Ind (BaireSpaceOfWeight m) = ((0 : ℤ) : WithTop ℤ) := by
  have hX := isMetrizable_nat_pi_discreteSpace m hm
  have hle : Ind (BaireSpaceOfWeight m) ≤ ((0 : ℤ) : WithTop ℤ) := by
    refine Ind_le_zero_of_isMetrizable_isSigmaLocallyFinite_clopen_base hX isBase_cylinder_14
      ⟨fun n => Set.range (cylinder_14 (M := DiscreteSpace m) n), fun n =>
        locallyFiniteSet_cylinder_14 n, rfl⟩ ?_
    intro U hU
    obtain ⟨n, hn⟩ := mem_iUnion.1 hU
    obtain ⟨s, rfl⟩ := hn
    exact isClopen_cylinder_14 n s
  have hne : Nonempty (DiscreteSpace m) := by
    refine Cardinal.mk_ne_zero_iff.1 ?_
    rw [mk_discreteSpace]
    exact ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_pos hm)
  have hge : ((0 : ℤ) : WithTop ℤ) ≤ Ind (BaireSpaceOfWeight m) := by
    classical
    unfold Ind levelValue
    split_ifs with h
    · rw [WithTop.coe_le_coe]
      have h0 : Nat.find h ≠ 0 := by
        intro h0
        have hs : IndLargeLEShift (Nat.find h) (BaireSpaceOfWeight m) := Nat.find_spec h
        rw [h0] at hs
        exact (not_isEmpty_iff.2 (inferInstance : Nonempty (ℕ → DiscreteSpace m))) hs
      omega
    · exact le_top
  exact le_antisymm hle hge

end Engelking

end I7_3_14

section I7_3_15

open Set Topology
namespace Engelking

universe u

/-! Helper facts. A clopen set between a closed set and an open superset, from `Ind = 0`. -/

/-- Helper: in a space with `Ind = 0`, a closed set inside an open set is enclosed by a clopen set
lying inside that open set. -/
private lemma i7315_clopen_between {Y : Type u} [TopologicalSpace Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) (A V : Set Y) (hA : IsClosed A) (hV : IsOpen V)
    (hAV : A ⊆ V) : ∃ C : Set Y, IsClopen C ∧ A ⊆ C ∧ C ⊆ V := by
  have h0 : Ind Y ≤ (((0 : ℕ) : ℤ) : WithTop ℤ) := by
    rw [hI]
    simp
  have h1 : IndLargeLEShift (0 + 1) Y := (Ind_le_iff Y 0).1 h0
  have h' : ∀ (A V : Set Y), IsClosed A → IsOpen V → A ⊆ V → ∃ U : Set Y, IsOpen U ∧
      A ⊆ U ∧ U ⊆ V ∧ IndLargeLEShift 0 ↥(frontier U) := h1
  obtain ⟨U, _, hAU, hUV, hfr⟩ := h' A V hA hV hAV
  have hE : IsEmpty ↥(frontier U) := hfr
  exact ⟨U, _root_.isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hE), hAU, hUV⟩

/-- Helper: open balls of a metric inducing the topology are open. -/
private lemma i7315_isOpen_openBall {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (x : Y) (r : ℝ) : IsOpen (openBall ρ x r) := by
  have key : @IsOpen Y (metricTopology ρ) (openBall ρ x r) := by
    rw [isOpen_metricTopology_iff]
    intro y hy
    have hy' : ρ x y < r := hy
    refine ⟨r - ρ x y, by linarith, fun z hz => ?_⟩
    show ρ x z < r
    have htri := hρ.1.1.2.2.2 x y z
    linarith
  rw [hρ.2] at key
  exact key

/-- Helper: every point has arbitrarily small clopen neighbourhoods (of `ρ`-diameter below `δ`). -/
private lemma i7315_small_clopen {Y : Type u} [TopologicalSpace Y] [T1Space Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {δ : ℝ}
    (hδ : 0 < δ) (x : Y) :
    ∃ W : Set Y, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ z ∈ W, ρ y z < δ := by
  obtain ⟨W, hW, hxW, hWsub⟩ := i7315_clopen_between hI {x} (openBall ρ x (δ / 3))
    isClosed_singleton (i7315_isOpen_openBall hρ x (δ / 3)) (by
      intro y hy
      rw [Set.mem_singleton_iff.1 hy]
      show ρ x x < δ / 3
      rw [hρ.1.1.1 x]
      linarith)
  refine ⟨W, hW, hxW (Set.mem_singleton x), fun y hy z hz => ?_⟩
  have hy' : ρ x y < δ / 3 := hWsub hy
  have hz' : ρ x z < δ / 3 := hWsub hz
  have htri := hρ.1.1.2.2.2 y x z
  have hsym := hρ.1.1.2.2.1 y x
  linarith

/-- Helper: a space with `Ind = 0` and a metric `ρ` has, for every `δ > 0`, a cover by pairwise disjoint
nonempty clopen sets of `ρ`-diameter below `δ`. -/
private lemma i7315_partition {Y : Type u} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y]
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {δ : ℝ}
    (hδ : 0 < δ) :
    ∃ 𝓥 : Set (Set Y), (∀ V ∈ 𝓥, IsOpen V) ∧ (∀ x, ∃ V ∈ 𝓥, x ∈ V) ∧
      𝓥.PairwiseDisjoint id ∧ (∀ V ∈ 𝓥, V.Nonempty) ∧
      (∀ V ∈ 𝓥, ∀ x ∈ V, ∀ z ∈ V, ρ x z < δ) := by
  have : ParacompactSpace Y := by
    let _ := TopologicalSpace.metrizableSpaceMetric Y
    exact inferInstance
  have hloc : ∀ x : Y, ∃ W : Set Y, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, ∀ z ∈ W, ρ y z < δ :=
    fun x => i7315_small_clopen hI hρ hδ x
  choose W hWc hxW hWdiam using hloc
  have hWcov : (⋃ x, W x) = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, hxW y⟩
  obtain ⟨v, hvo, hvcov, hvlf, hvW⟩ :=
    precise_refinement W (fun x => (hWc x).isOpen) hWcov
  obtain ⟨F, hFcov, hFcl, hFsub⟩ :=
    exists_iUnion_eq_closed_subset (u := v) hvo (fun x => hvlf.point_finite x) hvcov
  have hCex : ∀ j : Y, ∃ C : Set Y, IsClopen C ∧ F j ⊆ C ∧ C ⊆ v j :=
    fun j => i7315_clopen_between hI (F j) (v j) (hFcl j) (hvo j) (hFsub j)
  choose C hCc hFC hCv using hCex
  have hClf : LocallyFinite C := hvlf.subset hCv
  have hwf : WellFounded (@WellOrderingRel Y) := (@WellOrderingRel.isWellOrder Y).wf
  -- `D j` is the union of the clopen sets `C k` with `k` before `j` in a well-order.
  obtain ⟨D, hD⟩ : ∃ D : Y → Set Y,
      ∀ j, D j = ⋃ k : {k // WellOrderingRel k j}, C k.1 := ⟨_, fun j => rfl⟩
  have hDcl : ∀ j, IsClosed (D j) := fun j => by
    rw [hD j]
    exact LocallyFinite.isClosed_iUnion (hClf.comp_injective Subtype.val_injective)
      (fun k => (hCc k.1).isClosed)
  have hDop : ∀ j, IsOpen (D j) := fun j => by
    rw [hD j]
    exact isOpen_iUnion fun k => (hCc k.1).isOpen
  obtain ⟨V, hV⟩ : ∃ V : Y → Set Y, ∀ j, V j = C j ∩ (D j)ᶜ := ⟨_, fun j => rfl⟩
  have hVcl : ∀ j, IsClopen (V j) := fun j => by
    rw [hV j]
    exact (hCc j).inter (IsClopen.compl (⟨hDcl j, hDop j⟩ : IsClopen (D j)))
  have hVsub : ∀ j, V j ⊆ W j := fun j y hy => by
    have hy' := hy
    rw [hV j] at hy'
    exact hvW j (hCv j hy'.1)
  have hdisjkey : ∀ j k, WellOrderingRel k j → Disjoint (V j) (V k) := by
    intro j k hkj
    rw [Set.disjoint_left]
    intro x hxj hxk
    have hxk' : x ∈ C k := by
      have := hxk
      rw [hV k] at this
      exact this.1
    have hxj' : x ∈ C j ∩ (D j)ᶜ := by
      have := hxj
      rw [hV j] at this
      exact this
    exact hxj'.2 (by
      rw [hD j]
      exact mem_iUnion.2 ⟨⟨k, hkj⟩, hxk'⟩)
  have hcovV : ∀ x, ∃ j, x ∈ V j := by
    intro x
    obtain ⟨j0, hj0⟩ : ∃ j, x ∈ C j := by
      have hx : x ∈ ⋃ j, F j := by
        rw [hFcov]
        exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hx
      exact ⟨j, hFC j hj⟩
    obtain ⟨j, hjS, hmin⟩ := hwf.has_min {j | x ∈ C j} ⟨j0, hj0⟩
    refine ⟨j, ?_⟩
    rw [hV j]
    refine ⟨hjS, fun hxD => ?_⟩
    rw [hD j] at hxD
    obtain ⟨k, hk⟩ := mem_iUnion.1 hxD
    exact hmin k.1 hk k.2
  refine ⟨{A | ∃ j, A = V j ∧ (V j).Nonempty}, ?_, ?_, ?_, ?_, ?_⟩
  · rintro A ⟨j, rfl, -⟩
    exact (hVcl j).isOpen
  · intro x
    obtain ⟨j, hj⟩ := hcovV x
    exact ⟨V j, ⟨j, rfl, ⟨x, hj⟩⟩, hj⟩
  · intro A hA B hB hAB
    obtain ⟨j, rfl, -⟩ := hA
    obtain ⟨k, rfl, -⟩ := hB
    show Disjoint (V j) (V k)
    rcases trichotomous_of WellOrderingRel j k with h | h | h
    · exact (hdisjkey k j h).symm
    · subst h
      exact absurd rfl hAB
    · exact hdisjkey j k h
  · rintro A ⟨j, rfl, hne⟩
    exact hne
  · rintro A ⟨j, rfl, -⟩ x hx z hz
    exact hWdiam j x (hVsub j hx) z (hVsub j hz)

/-- Helper: a family of pairwise disjoint nonempty open sets has cardinality at most the weight. -/
private lemma i7315_card_le_weight {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hw : weight Y ≤ m) (𝓥 : Set (Set Y)) (hopen : ∀ V ∈ 𝓥, IsOpen V)
    (hne : ∀ V ∈ 𝓥, V.Nonempty) (hdisj : 𝓥.PairwiseDisjoint id) : Cardinal.mk 𝓥 ≤ m := by
  obtain ⟨B, hB, hBm⟩ := weight_le_iff.1 hw
  have hex : ∀ V : ↥𝓥, ∃ W : Set Y, W ∈ B ∧ W ⊆ V.1 ∧ W.Nonempty := by
    intro V
    obtain ⟨p, hp⟩ := hne V.1 V.2
    obtain ⟨W, hWB, hpW, hWV⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 p V.1 ⟨hopen V.1 V.2, hp⟩
    exact ⟨W, hWB, hWV, ⟨p, hpW⟩⟩
  choose b hbB hbV hbne using hex
  let g : ↥𝓥 → ↥B := fun V => ⟨b V, hbB V⟩
  have hinj : Function.Injective g := by
    intro V W h
    have hbeq : b V = b W := congrArg Subtype.val h
    by_contra hVW
    have hVW' : V.1 ≠ W.1 := fun h' => hVW (Subtype.ext h')
    have hd : Disjoint V.1 W.1 := hdisj V.2 W.2 hVW'
    obtain ⟨p, hp⟩ := hbne V
    have hpW : p ∈ W.1 := hbV W (hbeq ▸ hp)
    exact Set.disjoint_left.1 hd (hbV V hp) hpW
  calc Cardinal.mk 𝓥 ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj
    _ ≤ m := hBm

/-- Helper: a pairwise disjoint family of clopen-like open pieces of cardinality at most the weight,
covering `Y`, with pieces of small `ρ`-diameter, labels `Y` by a continuous map to `D(m)` whose
fibres are contained in pieces. -/
private lemma i7315_labeling {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hw : weight Y ≤ m) (ρ : Y → Y → ℝ) (δ : ℝ) (𝓥 : Set (Set Y))
    (hopen : ∀ V ∈ 𝓥, IsOpen V) (hcov : ∀ x, ∃ V ∈ 𝓥, x ∈ V)
    (hdisj : 𝓥.PairwiseDisjoint id) (hne : ∀ V ∈ 𝓥, V.Nonempty)
    (hdiam : ∀ V ∈ 𝓥, ∀ x ∈ V, ∀ z ∈ V, ρ x z < δ) :
    ∃ G : Y → DiscreteSpace m, Continuous G ∧ ∀ x z, G x = G z → ρ x z < δ := by
  have hcard : Cardinal.mk 𝓥 ≤ m := i7315_card_le_weight hw 𝓥 hopen hne hdisj
  have hle : Cardinal.mk 𝓥 ≤ Cardinal.mk (DiscreteSpace m) := by
    rw [mk_discreteSpace]
    exact hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  choose P hPmem hxP using hcov
  let G : Y → DiscreteSpace m := fun x => e ⟨P x, hPmem x⟩
  have key : ∀ x z, G x = G z ↔ ∃ V ∈ 𝓥, x ∈ V ∧ z ∈ V := by
    intro x z
    constructor
    · intro h
      have h2 : (⟨P x, hPmem x⟩ : ↥𝓥) = ⟨P z, hPmem z⟩ := e.injective h
      have h3 : P x = P z := congrArg Subtype.val h2
      exact ⟨P x, hPmem x, hxP x, h3 ▸ hxP z⟩
    · rintro ⟨V, hV, hxV, hzV⟩
      have hPx : P x = V := by
        by_contra hne'
        have hd : Disjoint (P x) V := hdisj (hPmem x) hV hne'
        exact Set.disjoint_left.1 hd (hxP x) hxV
      have hPz : P z = V := by
        by_contra hne'
        have hd : Disjoint (P z) V := hdisj (hPmem z) hV hne'
        exact Set.disjoint_left.1 hd (hxP z) hzV
      show e ⟨P x, hPmem x⟩ = e ⟨P z, hPmem z⟩
      congr 1
      exact Subtype.ext (hPx.trans hPz.symm)
  refine ⟨G, ?_, fun x z h => ?_⟩
  · apply IsLocallyConstant.continuous
    rw [IsLocallyConstant.iff_exists_open]
    intro x
    exact ⟨P x, hopen _ (hPmem x), hxP x, fun z hz => (key z x).2 ⟨P x, hPmem x, hz, hxP x⟩⟩
  · obtain ⟨V, hV, hxV, hzV⟩ := (key x z).1 h
    exact hdiam V hV x hxV z hzV

/-- Helper: for every `δ > 0`, a space with `Ind = 0`, weight `≤ m` and a metric `ρ` admits a
continuous map to `D(m)` whose fibres have `ρ`-diameter below `δ`. -/
private lemma i7315_fine_labeling {Y : Type u} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y] {m : Cardinal.{u}}
    (hI : Ind Y = ((0 : ℤ) : WithTop ℤ)) (hw : weight Y ≤ m) {ρ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ G : Y → DiscreteSpace m, Continuous G ∧ ∀ x z, G x = G z → ρ x z < δ := by
  obtain ⟨𝓥, h1, h2, h3, h4, h5⟩ := i7315_partition hI hρ hδ
  exact i7315_labeling hw ρ δ 𝓥 h1 h2 h3 h4 h5

/-- Engelking 7.3.15. For every infinite cardinal `m`, the Baire space `B(m)` is universal, in the
sense of 2.3.D, for the metrizable spaces `X` with `Ind X = 0` and weight `w(X) = m`: it has these
properties itself, and every such space embeds in it. -/
theorem baireSpaceOfWeight_isUniversalFor_metrizable_Ind_zero_weight (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) :
    IsUniversalFor
      (fun (Y : Type u) [TopologicalSpace Y] =>
        IsMetrizable Y ∧ Ind Y = ((0 : ℤ) : WithTop ℤ) ∧ weight Y = m)
      (BaireSpaceOfWeight m) := by
  unfold IsUniversalFor
  refine ⟨⟨isMetrizable_nat_pi_discreteSpace m hm, Ind_baireSpaceOfWeight_eq_zero m hm, ?_⟩, ?_⟩
  · exact weight_baireSpace_eq hm (mk_discreteSpace m)
  · intro Y _ hP
    obtain ⟨hY, hI, hw⟩ := hP
    have : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
    obtain ⟨ρ, hρ⟩ := hY
    have hF : ∀ i : ℕ, ∃ G : Y → DiscreteSpace m, Continuous G ∧
        ∀ x z, G x = G z → ρ x z < 1 / ((i : ℝ) + 1) :=
      fun i => i7315_fine_labeling hI hw.le hρ (by positivity)
    choose F hFc hFd using hF
    have hpos : ∀ x y, x ≠ y → 0 < ρ x y := by
      intro x y hxy
      rcases (hρ.1.1.2.1 x y).lt_or_eq with h | h
      · exact h
      · exact absurd (hρ.1.2 x y h.symm) hxy
    have hsep : FamilySeparatesPoints (Y := fun _ : ℕ => DiscreteSpace m) F := by
      intro x y hxy
      obtain ⟨i, hi⟩ := exists_nat_one_div_lt (hpos x y hxy)
      exact ⟨i, fun h => lt_asymm (hFd i x y h) hi⟩
    have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : ℕ => DiscreteSpace m) F := by
      intro x S hS hxS
      have hopen : @IsOpen Y (metricTopology ρ) Sᶜ := by
        rw [hρ.2]
        exact hS.isOpen_compl
      obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hopen x hxS
      obtain ⟨i, hi⟩ := exists_nat_one_div_lt hr
      refine ⟨i, fun hmem => ?_⟩
      obtain ⟨b, hbmem, hbS⟩ :=
        mem_closure_iff.1 hmem {F i x} (isOpen_discrete _) (Set.mem_singleton _)
      obtain ⟨z, hz, hzb⟩ := hbS
      have hbx : b = F i x := Set.mem_singleton_iff.1 hbmem
      have hFzx : F i z = F i x := hzb.trans hbx
      have hd : ρ z x < 1 / ((i : ℝ) + 1) := hFd i z x hFzx
      have hd' : ρ x z < 1 / ((i : ℝ) + 1) := by
        rw [hρ.1.1.2.2.1 x z]
        exact hd
      exact hball z (lt_trans hd' hi) hz
    exact ⟨diagonalMap F, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
      (Y := fun _ : ℕ => DiscreteSpace m) F hFc hsep hsepc⟩

end Engelking

end I7_3_15

section I7_3_App_thm3

open Set Topology
namespace Engelking

/-- A face of a simplex is a subset of it. -/
private lemma thm3_isFaceOf_subset {n : ℕ} {F R : Set (Fin n → ℝ)} (h : IsFaceOf F R) : F ⊆ R := by
  obtain ⟨m, a, _, hR, k, e, _, hF⟩ := h
  rw [hF, hR, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨e i, rfl⟩

/-- The barycentre of a simplex lies in that simplex. -/
private lemma thm3_barycenter_mem {n : ℕ} {F : Set (Fin n → ℝ)} {p : Fin n → ℝ}
    (h : IsBarycenterOfSimplex F p) : p ∈ F := by
  obtain ⟨m, a, _, hF, hp⟩ := h
  rw [hF, hp, mem_simplexSpan_iff_exists_barycentricCoordsOf]
  refine ⟨fun _ => ((m : ℝ) + 1)⁻¹, ?_⟩
  unfold IsBarycentricCoordsOf
  refine ⟨?_, fun j => inv_nonneg.2 (by positivity), rfl⟩
  simp [Finset.sum_const, Finset.card_univ]
  field_simp

/-- Every member of the barycentric subdivision of a simplex `R` lies in `R`. -/
private lemma thm3_subset_of_isBarycentricSubdivisionSimplex {n : ℕ} {R T : Set (Fin n → ℝ)}
    (hR : IsSimplex R) (h : IsBarycentricSubdivisionSimplex R T) : T ⊆ R := by
  obtain ⟨m, a, _, hRa⟩ := hR
  obtain ⟨k, F, b, hF, _, hb, hT⟩ := h
  have hconv : Convex ℝ R := by
    rw [hRa, simplexSpan_eq_convexHull]
    exact convex_convexHull ℝ _
  have hrange : Set.range b ⊆ R := by
    rintro _ ⟨i, rfl⟩
    exact thm3_isFaceOf_subset (hF i) (thm3_barycenter_mem (hb i))
  rw [hT, simplexSpan_eq_convexHull]
  exact convexHull_min hrange hconv

/-- A simplex is bounded in the Euclidean metric. -/
private lemma thm3_exists_bound {n : ℕ} {S : Set (Fin n → ℝ)} (hS : IsSimplex S) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ x ∈ S, ∀ y ∈ S, euclideanDist x y ≤ K := by
  obtain ⟨m, a, _, rfl⟩ := hS
  rw [simplexSpan_eq_convexHull]
  have hb := ((Set.finite_range a).isCompact_convexHull ℝ).isBounded
  obtain ⟨C, hC⟩ := Metric.isBounded_iff.1 hb
  refine ⟨Real.sqrt (∑ _i : Fin n, C ^ 2), Real.sqrt_nonneg _, fun x hx y hy => ?_⟩
  unfold euclideanDist
  apply Real.sqrt_le_sqrt
  apply Finset.sum_le_sum
  intro i _
  have h1 : dist x y ≤ C := hC hx hy
  have h2 : dist (x i) (y i) ≤ C := (dist_le_pi_dist x y i).trans h1
  rw [Real.dist_eq] at h2
  have h3 := abs_le.1 h2
  exact sq_le_sq' h3.1 h3.2

private lemma thm3_diam_nonneg {n : ℕ} (A : Set (Fin n → ℝ)) : 0 ≤ diamWith euclideanDist A := by
  unfold diamWith
  apply Real.sSup_nonneg
  rintro _ ⟨p, _, rfl⟩
  exact Real.sqrt_nonneg _

private lemma thm3_diam_le {n : ℕ} {A : Set (Fin n → ℝ)} {K : ℝ} (hK : 0 ≤ K)
    (h : ∀ x ∈ A, ∀ y ∈ A, euclideanDist x y ≤ K) : diamWith euclideanDist A ≤ K := by
  unfold diamWith
  apply Real.sSup_le
  · rintro _ ⟨p, hp, rfl⟩
    exact h _ hp.1 _ hp.2
  · exact hK

private lemma thm3_mem_barycentricIterate_one {n : ℕ} (S T : Set (Fin n → ℝ)) :
    T ∈ barycentricIterate S 1 ↔ IsBarycentricSubdivisionSimplex S T := by
  simp [barycentricIterate]

/-- Linearly independent points of `ℝⁿ` number at most `n + 1`. -/
private lemma thm3_le_of_isLinIndepPoints {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) : m ≤ n := by
  have h := ((isLinIndepPoints_iff_affineIndependent a).1 ha).card_le_finrank_succ
  have h2 := Submodule.finrank_le (vectorSpan ℝ (Set.range a))
  rw [Module.finrank_fin_fun ℝ] at h2
  rw [Fintype.card_fin] at h
  omega

/-- Engelking 7.3.App.thm3. For every simplex `S` of some `ℝⁿ` and every `ε > 0`, some iterated
barycentric subdivision of `S` has mesh less than `ε`. The mesh is `simplicialMesh` of the `l`-th
barycentric subdivision `barycentricIterate S l`, computed with the Euclidean metric. -/
theorem exists_simplicialMesh_barycentricIterate_lt {n : ℕ} (S : Set (Fin n → ℝ)) (hS : IsSimplex S)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ l : ℕ, simplicialMesh (barycentricIterate S l) < ε := by
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = (n : ℝ) / ((n : ℝ) + 1) := ⟨_, rfl⟩
  obtain ⟨δ0, hδ0⟩ : ∃ d : ℝ, d = diamWith euclideanDist S := ⟨_, rfl⟩
  obtain ⟨K, hK0, hK⟩ := thm3_exists_bound hS
  have hc0 : 0 ≤ c := by rw [hc]; positivity
  have hc1 : c < 1 := by
    rw [hc, div_lt_one (by positivity)]
    linarith
  have hδ0nn : 0 ≤ δ0 := by rw [hδ0]; exact thm3_diam_nonneg S
  -- Every member of the `l`-th subdivision is a simplex inside `S`, with diameter at most `cˡ δ₀`.
  have key : ∀ l : ℕ, ∀ R ∈ barycentricIterate S l,
      IsSimplex R ∧ R ⊆ S ∧ diamWith euclideanDist R ≤ c ^ l * δ0 := by
    intro l
    induction l with
    | zero =>
      intro R hR
      have hRS : R = S := hR
      rw [hRS, pow_zero, one_mul, hδ0]
      exact ⟨hS, subset_rfl, le_rfl⟩
    | succ l ih =>
      intro T hT
      obtain ⟨R, hR, hRT⟩ : ∃ R ∈ barycentricIterate S l, IsBarycentricSubdivisionSimplex R T := hT
      obtain ⟨hRsimp, hRS, hδR⟩ := ih R hR
      obtain ⟨m, a, ha, hRa⟩ := hRsimp
      have hRsimp' : IsSimplex R := by unfold IsSimplex; exact ⟨m, a, ha, hRa⟩
      have hTR : T ⊆ R := thm3_subset_of_isBarycentricSubdivisionSimplex hRsimp' hRT
      have hTmem : T ∈ barycentricIterate R 1 := (thm3_mem_barycentricIterate_one R T).2 hRT
      obtain ⟨k, F, b, hF, hchain, hb, hTb⟩ := hRT
      have hF' : ∀ i, IsFaceOf (F i) (simplexSpan a) := by rw [← hRa]; exact hF
      have hTsimp : IsSimplex T := by
        unfold IsSimplex
        exact ⟨k, b, linIndep_barycenters_of_strictChain_faces a ha k F hF' hchain b hb, hTb⟩
      -- Lemma 2 for `R`, with the bound `m / (m + 1) ≤ n / (n + 1)`.
      have hmn : m ≤ n := thm3_le_of_isLinIndepPoints a ha
      have hL2 := simplicialMesh_barycentricIterate_one_le_of_isLinIndepPoints a ha
      rw [← hRa] at hL2
      have hfrac : (m : ℝ) / ((m : ℝ) + 1) ≤ c := by
        rw [hc, div_le_div_iff₀ (by positivity) (by positivity)]
        have : (m : ℝ) ≤ n := by exact_mod_cast hmn
        nlinarith
      have hδRnn : 0 ≤ diamWith euclideanDist R := thm3_diam_nonneg R
      have hbdd : BddAbove ((fun U : Set (Fin n → ℝ) => diamWith euclideanDist U) ''
          barycentricIterate R 1) := by
        refine ⟨K, ?_⟩
        rintro _ ⟨U, hU, rfl⟩
        have hUR : U ⊆ R := thm3_subset_of_isBarycentricSubdivisionSimplex hRsimp'
          ((thm3_mem_barycentricIterate_one R U).1 hU)
        exact thm3_diam_le hK0 (fun x hx y hy => hK x (hRS (hUR hx)) y (hRS (hUR hy)))
      have hTle : diamWith euclideanDist T ≤ simplicialMesh (barycentricIterate R 1) := by
        unfold simplicialMesh
        exact le_csSup hbdd (Set.mem_image_of_mem _ hTmem)
      have hδT : diamWith euclideanDist T ≤ c * (c ^ l * δ0) := by
        calc diamWith euclideanDist T ≤ simplicialMesh (barycentricIterate R 1) := hTle
          _ ≤ ((m : ℝ) / ((m : ℝ) + 1)) * diamWith euclideanDist R := hL2
          _ ≤ c * diamWith euclideanDist R := mul_le_mul_of_nonneg_right hfrac hδRnn
          _ ≤ c * (c ^ l * δ0) := mul_le_mul_of_nonneg_left hδR hc0
      have hpow : c ^ (l + 1) * δ0 = c * (c ^ l * δ0) := by ring
      refine ⟨hTsimp, hTR.trans hRS, ?_⟩
      rw [hpow]
      exact hδT
  obtain ⟨l, hl⟩ := exists_pow_lt_of_lt_one (show 0 < ε / (δ0 + 1) by positivity) hc1
  refine ⟨l, ?_⟩
  have hmesh : simplicialMesh (barycentricIterate S l) ≤ c ^ l * δ0 := by
    unfold simplicialMesh
    apply Real.sSup_le
    · rintro _ ⟨U, hU, rfl⟩
      exact (key l U hU).2.2
    · exact mul_nonneg (pow_nonneg hc0 l) hδ0nn
  have h1 : c ^ l * (δ0 + 1) < ε := (lt_div_iff₀ (by positivity)).1 hl
  have h2 : c ^ l * δ0 ≤ c ^ l * (δ0 + 1) :=
    mul_le_mul_of_nonneg_left (by linarith) (pow_nonneg hc0 l)
  linarith

end Engelking

end I7_3_App_thm3

section I7_3_App_sperner

open Set Topology
namespace Engelking

universe u

/-! ### Combinatorial model of the iterated barycentric subdivision

A top-dimensional simplex of the barycentric subdivision of the simplex with vertices `a 0, …, a (k-1)` is
described by a full chain `T 0 ⊋ T 1 ⊋ … ⊋ T (k-1)` of index sets (`T i` has `k - i` elements); its vertices
are the barycentres `cen a (T i)`. Iterating gives `TopL l a`, the vertex sets of the top-dimensional simplexes
of the `l`-th subdivision. -/

/-- Barycentre of the vertices `a u`, `u ∈ t`. -/
private noncomputable def cen {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (t : Finset (Fin k)) : Fin n → ℝ :=
  ((t.card : ℝ)⁻¹) • ∑ u ∈ t, a u

/-- Full decreasing chains of subsets of `Fin k`. -/
private def FC (k : ℕ) : Finset (Fin k → Finset (Fin k)) :=
  Finset.univ.filter (fun T => (∀ i, (T i).card = k - i) ∧ ∀ i j, i ≤ j → T j ⊆ T i)

/-- Vertex sets of the top-dimensional simplexes of the `l`-th barycentric subdivision. -/
private noncomputable def TopL {n : ℕ} : ℕ → {k : ℕ} → (Fin k → (Fin n → ℝ)) → Finset (Finset (Fin n → ℝ))
  | 0, _, a => {Finset.univ.image a}
  | l + 1, k, a => (FC k).biUnion (fun T => TopL l (fun i => cen a (T i)))

private lemma mem_FC {k : ℕ} {T : Fin k → Finset (Fin k)} :
    T ∈ FC k ↔ (∀ i, (T i).card = k - i) ∧ ∀ i j, i ≤ j → T j ⊆ T i := by
  simp [FC]

/-! ### Affine independence in coefficient form -/

private lemma lin_of_aff {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    (t : Fin k → ℝ) (h1 : ∑ i, t i • a i = 0) (h2 : ∑ i, t i = 0) : ∀ i, t i = 0 := by
  rw [affineIndependent_iff_of_fintype] at ha
  intro i
  refine ha t h2 ?_ i
  rw [Finset.weightedVSub_eq_linear_combination _ h2]
  exact h1

private lemma aff_of_lin {n k : ℕ} {a : Fin k → (Fin n → ℝ)}
    (h : ∀ t : Fin k → ℝ, ∑ i, t i • a i = 0 → ∑ i, t i = 0 → ∀ i, t i = 0) : AffineIndependent ℝ a := by
  rw [affineIndependent_iff_of_fintype]
  intro w hw1 hw2 i
  have hw2' := hw2
  rw [Finset.weightedVSub_eq_linear_combination _ hw1] at hw2'
  exact h w hw2' hw1 i

private lemma coeff_unique {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {c d : Fin k → ℝ} (hcd : ∑ j, c j • a j = ∑ j, d j • a j) (hs : ∑ j, c j = ∑ j, d j) : c = d := by
  funext j
  have h1 : ∑ i, (c i - d i) • a i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib, hcd, sub_self]
  have h2 : ∑ i, (c i - d i) = 0 := by
    rw [Finset.sum_sub_distrib, hs, sub_self]
  have h3 : c j - d j = 0 := lin_of_aff ha (fun i => c i - d i) h1 h2 j
  linarith

/-! ### Convex combinations -/

/-- `x` is a convex combination of the points `a u`. -/
private def InH {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (x : Fin n → ℝ) : Prop :=
  ∃ t : Fin k → ℝ, (∀ u, 0 ≤ t u) ∧ ∑ u, t u = 1 ∧ x = ∑ u, t u • a u

private lemma InH_trans {n k k' : ℕ} {a : Fin k → (Fin n → ℝ)} {b : Fin k' → (Fin n → ℝ)}
    (hb : ∀ j, InH a (b j)) {x : Fin n → ℝ} (hx : InH b x) : InH a x := by
  choose s hs0 hs1 hs using hb
  obtain ⟨t, ht0, ht1, rfl⟩ := hx
  refine ⟨fun u => ∑ j, t j * s j u, fun u => Finset.sum_nonneg fun j _ => mul_nonneg (ht0 j) (hs0 j u),
    ?_, ?_⟩
  · rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, hs1, mul_one, ht1]
  · simp only [hs, Finset.smul_sum, Finset.sum_smul, smul_smul]
    exact Finset.sum_comm

private lemma InH_vertex {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (u : Fin k) : InH a (a u) :=
  ⟨fun j => if j = u then 1 else 0, fun j => by by_cases h : j = u <;> simp [h], by simp, by simp⟩

private lemma InH_iff_simplexSpan {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (x : Fin n → ℝ) :
    InH a x ↔ x ∈ simplexSpan a := by
  constructor
  · rintro ⟨t, h0, h1, h⟩; exact ⟨t, h1, h0, h⟩
  · rintro ⟨t, h1, h0, h⟩; exact ⟨t, h0, h1, h⟩

private lemma cen_eq {n k : ℕ} (a : Fin k → (Fin n → ℝ)) (t : Finset (Fin k)) :
    cen a t = ∑ u, (if u ∈ t then ((t.card : ℝ))⁻¹ else 0) • a u := by
  unfold cen
  simp only [ite_smul, zero_smul]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.smul_sum]

private lemma cw_sum_I7_3_App_sperner {k : ℕ} {t : Finset (Fin k)} (ht : t.Nonempty) :
    ∑ u, (if u ∈ t then ((t.card : ℝ))⁻¹ else 0) = 1 := by
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  exact mul_inv_cancel₀ (by exact_mod_cast ht.card_pos.ne')

private lemma sum_cen {n k : ℕ} {ι : Type*} (s : Finset ι) (a : Fin k → (Fin n → ℝ))
    (T : ι → Finset (Fin k)) (w : ι → ℝ) :
    ∑ i ∈ s, w i • cen a (T i) =
      ∑ u, (∑ i ∈ s, w i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0)) • a u := by
  simp only [cen_eq, Finset.smul_sum, Finset.sum_smul, smul_smul]
  exact Finset.sum_comm

private lemma cen_InH {n k : ℕ} (a : Fin k → (Fin n → ℝ)) {t : Finset (Fin k)} (ht : t.Nonempty) :
    InH a (cen a t) :=
  ⟨_, fun u => by split_ifs <;> positivity, cw_sum_I7_3_App_sperner ht, cen_eq a t⟩

/-! ### Basic facts about full chains -/

private lemma FC_nonempty {k : ℕ} {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (i : Fin k) :
    (T i).Nonempty := by
  rw [mem_FC] at hT
  apply Finset.card_pos.1
  rw [hT.1 i]
  omega

/-- Each `T i` has an element lying in no later `T j`. -/
private lemma FC_exists_last {k : ℕ} {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (i : Fin k) :
    ∃ x ∈ T i, ∀ j, i < j → x ∉ T j := by
  have hT' := hT
  rw [mem_FC] at hT'
  by_cases hi : i.val + 1 < k
  · let i' : Fin k := ⟨i.val + 1, hi⟩
    have hc : (T i').card < (T i).card := by rw [hT'.1, hT'.1]; simp only [i']; omega
    obtain ⟨x, hx, hx'⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
    refine ⟨x, hx, fun j hj hxj => hx' (hT'.2 i' j ?_ hxj)⟩
    rw [Fin.le_def]; simp only [i']; rw [Fin.lt_def] at hj; omega
  · obtain ⟨x, hx⟩ := FC_nonempty hT i
    refine ⟨x, hx, fun j hj => ?_⟩
    rw [Fin.lt_def] at hj; omega

/-- The barycentres of a full chain are affinely independent. -/
private lemma aff_fq {n k : ℕ} {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) : AffineIndependent ℝ (fun i => cen a (T i)) := by
  apply aff_of_lin
  intro w h1 h2
  rw [sum_cen Finset.univ a T w] at h1
  have hsum : ∑ u, ∑ i, w i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0) = 0 := by
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, cw_sum_I7_3_App_sperner (FC_nonempty hT _), mul_one, h2]
  have hc := lin_of_aff ha _ h1 hsum
  suffices H : ∀ N : ℕ, ∀ i : Fin k, i.val < N → w i = 0 from fun i => H (i.val + 1) i (by omega)
  intro N
  induction N with
  | zero => intro i hi; omega
  | succ N ih =>
    intro i hi
    obtain ⟨x, hx, hxj⟩ := FC_exists_last hT i
    have hcx := hc x
    rw [Finset.sum_eq_single i] at hcx
    · rw [ite_eq_left hx] at hcx
      have hne : (((T i).card : ℝ))⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast (FC_nonempty hT i).card_pos.ne')
      exact (mul_eq_zero.1 hcx).resolve_right hne
    · intro j _ hji
      rcases lt_or_gt_of_ne hji with h | h
      · rw [ih j (by rw [Fin.lt_def] at h; omega), zero_mul]
      · rw [ite_eq_right (hxj j h), mul_zero]
    · intro h; exact absurd (Finset.mem_univ i) h

/-! ### Cells lie in the simplex; disjointness of the pieces -/

private lemma TopL_cells {n : ℕ} : ∀ (l : ℕ) {k : ℕ} (a : Fin k → (Fin n → ℝ)), AffineIndependent ℝ a →
    ∀ c ∈ TopL l a, ∃ b : Fin k → (Fin n → ℝ), AffineIndependent ℝ b ∧ c = Finset.univ.image b ∧
      ∀ j, InH a (b j)
  | 0, k, a, ha, c, hc => by
    simp only [TopL, Finset.mem_singleton] at hc
    exact ⟨a, ha, hc, InH_vertex a⟩
  | l + 1, k, a, ha, c, hc => by
    simp only [TopL, Finset.mem_biUnion] at hc
    obtain ⟨T, hT, hcT⟩ := hc
    obtain ⟨b, hb, rfl, hbin⟩ := TopL_cells l _ (aff_fq ha hT) c hcT
    exact ⟨b, hb, rfl, fun j => InH_trans (fun i => cen_InH a (FC_nonempty hT i)) (hbin j)⟩

/-- Barycentric coordinates of a point of the simplex spanned by the barycentres of a chain: a vertex that
belongs to more members of the chain gets a larger coordinate. -/
private lemma coords_fq {n k : ℕ} (a : Fin k → (Fin n → ℝ)) {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k)
    {p : Fin n → ℝ} (hp : InH (fun i => cen a (T i)) p) :
    ∃ μ : Fin k → ℝ, ∑ u, μ u = 1 ∧ p = ∑ u, μ u • a u ∧
      ∀ x y, (∀ j, y ∈ T j → x ∈ T j) → μ y ≤ μ x := by
  obtain ⟨ν, hν0, hν1, rfl⟩ := hp
  refine ⟨fun u => ∑ i, ν i * (if u ∈ T i then (((T i).card : ℝ))⁻¹ else 0), ?_,
    sum_cen Finset.univ a T ν, ?_⟩
  · rw [Finset.sum_comm]; simp only [← Finset.mul_sum, cw_sum_I7_3_App_sperner (FC_nonempty hT _), mul_one, hν1]
  · intro x y hxy
    apply Finset.sum_le_sum
    intro i _
    apply mul_le_mul_of_nonneg_left _ (hν0 i)
    by_cases hy : y ∈ T i
    · rw [ite_eq_left hy, ite_eq_left (hxy i hy)]
    · rw [ite_eq_right hy]; split_ifs <;> positivity

private lemma FC_sep {k : ℕ} {T T' : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (hT' : T' ∈ FC k)
    (hne : T ≠ T') :
    ∃ x y, x ≠ y ∧ (∀ j, y ∈ T j → x ∈ T j) ∧ (∀ j, x ∈ T' j → y ∈ T' j) := by
  rw [mem_FC] at hT hT'
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hne
  have hc : (T i).card = (T' i).card := by rw [hT.1, hT'.1]
  obtain ⟨x, hx, hx'⟩ := Finset.not_subset.1 (fun h => hi (Finset.eq_of_subset_of_card_le h hc.ge))
  obtain ⟨y, hy, hy'⟩ := Finset.not_subset.1 (fun h => hi (Finset.eq_of_subset_of_card_le h hc.le).symm)
  refine ⟨x, y, fun h => hy' (h ▸ hx), fun j hyj => ?_, fun j hxj => ?_⟩
  · rcases le_or_gt j i with h | h
    · exact hT.2 j i h hx
    · exact absurd (hT.2 i j h.le hyj) hy'
  · rcases le_or_gt j i with h | h
    · exact hT'.2 j i h hy
    · exact absurd (hT'.2 i j h.le hxj) hx'

/-- Affinely independent points cannot all have two equal barycentric coordinates. -/
private lemma no_flat {n k : ℕ} {a b : Fin k → (Fin n → ℝ)} (hb : AffineIndependent ℝ b)
    (Λ : Fin k → Fin k → ℝ) (h1 : ∀ j, ∑ u, Λ j u = 1) (h2 : ∀ j, b j = ∑ u, Λ j u • a u)
    {x y : Fin k} (hxy : x ≠ y) (h3 : ∀ j, Λ j x = Λ j y) : False := by
  have hdet : (Matrix.of Λ).det = 0 := Matrix.det_zero_of_column_eq hxy (fun j => h3 j)
  obtain ⟨w, hw0, hw⟩ := (Matrix.exists_vecMul_eq_zero_iff).2 hdet
  have hw' : ∀ u, ∑ j, w j * Λ j u = 0 := fun u => by
    have := congrFun hw u
    simpa [Matrix.vecMul, dotProduct] using this
  apply hw0
  funext j
  refine lin_of_aff hb w ?_ ?_ j
  · simp only [h2, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_smul, hw', zero_smul, Finset.sum_const_zero]
  · calc ∑ j, w j = ∑ j, w j * ∑ u, Λ j u := by simp [h1]
      _ = ∑ u, ∑ j, w j * Λ j u := by simp only [Finset.mul_sum]; exact Finset.sum_comm
      _ = 0 := by simp [hw']

private lemma TopL_disj {n k : ℕ} (l : ℕ) {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    {T T' : Fin k → Finset (Fin k)} (hT : T ∈ FC k) (hT' : T' ∈ FC k) (hne : T ≠ T') :
    Disjoint (TopL l (fun i => cen a (T i))) (TopL l (fun i => cen a (T' i))) := by
  rw [Finset.disjoint_left]
  intro c hc hc'
  obtain ⟨b, hb, rfl, hbin⟩ := TopL_cells l _ (aff_fq ha hT) c hc
  obtain ⟨b', _, hbb, hbin'⟩ := TopL_cells l _ (aff_fq ha hT') _ hc'
  have hin' : ∀ j, InH (fun i => cen a (T' i)) (b j) := by
    intro j
    have : b j ∈ Finset.univ.image b' := hbb ▸ Finset.mem_image_of_mem b (Finset.mem_univ j)
    obtain ⟨j', _, hj'⟩ := Finset.mem_image.1 this
    rw [← hj']; exact hbin' j'
  obtain ⟨x, y, hxy, h1, h2⟩ := FC_sep hT hT' hne
  choose μ hμ1 hμ hμle using fun j => coords_fq a hT (hbin j)
  choose μ' hμ1' hμ' hμle' using fun j => coords_fq a hT' (hin' j)
  have heq : ∀ j, μ j = μ' j := fun j =>
    coeff_unique ha ((hμ j).symm.trans (hμ' j)) ((hμ1 j).trans (hμ1' j).symm)
  refine no_flat hb μ hμ1 hμ hxy (fun j => le_antisymm ?_ (hμle j x y h1))
  rw [heq j]; exact hμle' j y x h2

private lemma card_TopL_succ {n k : ℕ} (l : ℕ) {a : Fin k → (Fin n → ℝ)} (ha : AffineIndependent ℝ a)
    (P : Finset (Fin n → ℝ) → Prop) [DecidablePred P] :
    ((TopL (l + 1) a).filter P).card = ∑ T ∈ FC k, ((TopL l (fun i => cen a (T i))).filter P).card := by
  simp only [TopL]
  rw [Finset.filter_biUnion, Finset.card_biUnion]
  intro T hT T' hT' hne
  exact Finset.disjoint_filter_filter (TopL_disj l ha hT hT' hne)

/-! ### Interior facets come in pairs -/

private def nxtT {m : ℕ} (T : Fin (m + 1) → Finset (Fin (m + 1))) (j : Fin m) : Finset (Fin (m + 1)) :=
  if h : j.val + 2 < m + 1 then T ⟨j.val + 2, h⟩ else ∅

/-- The other full chain sharing all members but the `(j+1)`-st one with `T`. -/
private def swapT {m : ℕ} (j : Fin m) (T : Fin (m + 1) → Finset (Fin (m + 1))) :
    Fin (m + 1) → Finset (Fin (m + 1)) :=
  Function.update T j.succ (nxtT T j ∪ (T j.castSucc \ T j.succ))

private lemma nxtT_sub {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    nxtT T j ⊆ T j.succ := by
  rw [mem_FC] at hT
  unfold nxtT
  split_ifs with h
  · exact hT.2 _ _ (by rw [Fin.le_def]; simp)
  · exact Finset.empty_subset _

private lemma sub_nxtT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m)
    (q : Fin (m + 1)) (hq : j.succ < q) : T q ⊆ nxtT T j := by
  rw [mem_FC] at hT
  rw [Fin.lt_def, Fin.val_succ] at hq
  unfold nxtT
  split_ifs with h
  · exact hT.2 _ _ (by rw [Fin.le_def]; simp only; omega)
  · omega

private lemma card_nxtT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    (nxtT T j).card = m + 1 - (j.val + 2) := by
  rw [mem_FC] at hT
  unfold nxtT
  split_ifs with h
  · rw [hT.1]
  · simp only [Finset.card_empty]; omega

private lemma swapT_mem {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j T ∈ FC (m + 1) := by
  have hN := nxtT_sub hT j
  have hN2 := sub_nxtT hT j
  have hcN := card_nxtT hT j
  rw [mem_FC] at hT ⊢
  have hSC : T j.succ ⊆ T j.castSucc := hT.2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have hcD : (T j.castSucc \ T j.succ).card = 1 := by
    rw [Finset.card_sdiff_of_subset hSC, hT.1, hT.1]
    simp only [Fin.val_castSucc, Fin.val_succ]
    omega
  have hdisj : Disjoint (nxtT T j) (T j.castSucc \ T j.succ) :=
    Finset.disjoint_left.2 fun x hx hx' => (Finset.mem_sdiff.1 hx').2 (hN hx)
  refine ⟨fun i => ?_, fun p q hpq => ?_⟩
  · by_cases hi : i = j.succ
    · subst hi
      rw [swapT, Function.update_self, Finset.card_union_of_disjoint hdisj, hcN, hcD]
      simp only [Fin.val_succ]
      have := j.isLt
      omega
    · rw [swapT, Function.update_of_ne hi]; exact hT.1 i
  · unfold swapT
    by_cases hp : p = j.succ
    · by_cases hq : q = j.succ
      · subst hp; subst hq; exact le_rfl
      · subst hp
        rw [Function.update_of_ne hq, Function.update_self]
        exact (hN2 q (lt_of_le_of_ne hpq (Ne.symm hq))).trans Finset.subset_union_left
    · by_cases hq : q = j.succ
      · subst hq
        rw [Function.update_self, Function.update_of_ne hp]
        have hpc : p ≤ j.castSucc := by
          have h1 := lt_of_le_of_ne hpq hp
          rw [Fin.lt_def, Fin.val_succ] at h1
          rw [Fin.le_def, Fin.val_castSucc]; omega
        refine Finset.union_subset (hN.trans ?_) (Finset.sdiff_subset.trans (hT.2 _ _ hpc))
        exact hT.2 _ _ (hpc.trans (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le)
      · rw [Function.update_of_ne hp, Function.update_of_ne hq]
        exact hT.2 p q hpq

private lemma swapT_swapT {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j (swapT j T) = T := by
  have hN := nxtT_sub hT j
  have hSC : T j.succ ⊆ T j.castSucc := (mem_FC.1 hT).2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have h1 : nxtT (swapT j T) j = nxtT T j := by
    unfold nxtT
    split_ifs with h
    · rw [swapT, Function.update_of_ne]
      intro he
      have := congrArg Fin.val he
      simp at this
    · rfl
  have h2 : swapT j T j.castSucc = T j.castSucc := by
    rw [swapT, Function.update_of_ne (show j.castSucc < j.succ from Fin.castSucc_lt_succ).ne]
  funext i
  by_cases hi : i = j.succ
  · subst hi
    conv_lhs => rw [swapT, Function.update_self, h1, h2]
    rw [swapT, Function.update_self]
    ext x
    have a1 := @hN x
    have a2 := @hSC x
    simp only [Finset.mem_union, Finset.mem_sdiff]
    constructor
    · rintro (h | ⟨_, hn⟩)
      · exact a1 h
      · by_contra hS
        exact hn (Or.inr ⟨a2 (by_contra fun h => hS (absurd h (by simp_all))), hS⟩)
    · intro hS
      by_cases hN : x ∈ nxtT T j
      · exact Or.inl hN
      · exact Or.inr ⟨a2 hS, fun h => h.elim hN (fun h' => h'.2 hS)⟩
  · rw [swapT, Function.update_of_ne hi, swapT, Function.update_of_ne hi]

private lemma swapT_ne {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) (j : Fin m) :
    swapT j T ≠ T := by
  have hT' := mem_FC.1 hT
  have hSC : T j.succ ⊆ T j.castSucc := hT'.2 _ _ (show j.castSucc < j.succ from Fin.castSucc_lt_succ).le
  have hcD : (T j.castSucc \ T j.succ).card = 1 := by
    rw [Finset.card_sdiff_of_subset hSC, hT'.1, hT'.1]
    simp only [Fin.val_castSucc, Fin.val_succ]
    omega
  obtain ⟨x, hx⟩ := Finset.card_pos.1 (by rw [hcD]; norm_num : 0 < (T j.castSucc \ T j.succ).card)
  intro h
  have h3 := congrFun h j.succ
  rw [swapT, Function.update_self] at h3
  have : x ∈ T j.succ := h3 ▸ Finset.mem_union_right _ hx
  exact (Finset.mem_sdiff.1 hx).2 this

private lemma interior_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (φ : (Fin m → (Fin n → ℝ)) → ZMod 2)
    (j : Fin m) : ∑ T ∈ FC (m + 1), φ ((fun i => cen a (T i)) ∘ j.succ.succAbove) = 0 := by
  refine Finset.sum_involution (fun T _ => swapT j T) (fun T hT => ?_) (fun T hT _ => swapT_ne hT j)
    (fun T hT => swapT_mem hT j) (fun T hT => swapT_swapT hT j)
  have : ((fun i => cen a (swapT j T i)) ∘ j.succ.succAbove) = ((fun i => cen a (T i)) ∘ j.succ.succAbove) := by
    funext t
    simp only [Function.comp, swapT, Function.update_of_ne (Fin.succAbove_ne j.succ t)]
  rw [this]
  exact CharTwo.add_self_eq_zero _

/-! ### Boundary facets: the chains of the facets of the simplex -/

/-- The full chain of `Fin (m+1)` starting with `univ` and continuing with the chain `T'` of the facet
opposite to `x`. -/
private def extT {m : ℕ} (x : Fin (m + 1)) (T' : Fin m → Finset (Fin m)) : Fin (m + 1) → Finset (Fin (m + 1)) :=
  Fin.cons Finset.univ (fun t => (T' t).map x.succAboveEmb)

private lemma extT_mem {m : ℕ} (x : Fin (m + 1)) {T' : Fin m → Finset (Fin m)} (hT' : T' ∈ FC m) :
    extT x T' ∈ FC (m + 1) := by
  rw [mem_FC] at hT' ⊢
  refine ⟨fun i => ?_, fun p q hpq => ?_⟩
  · induction i using Fin.cases with
    | zero => simp [extT]
    | succ t => simp only [extT, Fin.cons_succ, Finset.card_map, hT'.1, Fin.val_succ]; omega
  · induction p using Fin.cases with
    | zero => simp [extT]
    | succ t =>
      induction q using Fin.cases with
      | zero => exact absurd hpq (by simp)
      | succ s =>
        simp only [extT, Fin.cons_succ]
        exact Finset.map_subset_map.2 (hT'.2 t s (Fin.succ_le_succ_iff.1 hpq))

private lemma cen_extT {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (x : Fin (m + 1))
    (T' : Fin m → Finset (Fin m)) (t : Fin m) :
    cen a (extT x T' t.succ) = cen (a ∘ x.succAbove) (T' t) := by
  simp only [extT, Fin.cons_succ, cen, Finset.card_map, Finset.sum_map, Fin.succAboveEmb_apply,
    Function.comp]

private lemma extT_inj {m : ℕ} {x y : Fin (m + 1)} {T' S' : Fin m → Finset (Fin m)} (hT' : T' ∈ FC m)
    (hS' : S' ∈ FC m) (h : extT x T' = extT y S') : x = y ∧ T' = S' := by
  have hxy : x = y := by
    rcases Nat.eq_zero_or_pos m with hm | hm
    · subst hm; exact Fin.ext (by have := x.isLt; have := y.isLt; omega)
    · obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
      have h0 := congrFun h (0 : Fin (m' + 1)).succ
      simp only [extT, Fin.cons_succ] at h0
      have e1 : T' 0 = Finset.univ := Finset.eq_univ_of_card _ (by rw [(mem_FC.1 hT').1]; simp)
      have e2 : S' 0 = Finset.univ := Finset.eq_univ_of_card _ (by rw [(mem_FC.1 hS').1]; simp)
      rw [e1, e2] at h0
      by_contra hne
      obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq (Ne.symm hne)
      have hy : y ∈ (Finset.univ : Finset (Fin (m' + 1))).map x.succAboveEmb :=
        Finset.mem_map.2 ⟨z, Finset.mem_univ _, hz⟩
      rw [h0] at hy
      obtain ⟨z', _, hz'⟩ := Finset.mem_map.1 hy
      exact Fin.succAbove_ne y z' hz'
  subst hxy
  refine ⟨rfl, funext fun t => ?_⟩
  have := congrFun h t.succ
  simp only [extT, Fin.cons_succ] at this
  exact Finset.map_inj.1 this

private lemma extT_surj {m : ℕ} {T : Fin (m + 1) → Finset (Fin (m + 1))} (hT : T ∈ FC (m + 1)) :
    ∃ x T', T' ∈ FC m ∧ extT x T' = T := by
  have hT1 := mem_FC.1 hT
  obtain ⟨x, hx⟩ : ∃ x : Fin (m + 1), ∀ t : Fin m, x ∉ T t.succ := by
    rcases Nat.eq_zero_or_pos m with hm | hm
    · subst hm; exact ⟨0, fun t => t.elim0⟩
    · have hc : (T ⟨1, by omega⟩).card < (Finset.univ : Finset (Fin (m + 1))).card := by
        rw [hT1.1, Finset.card_univ, Fintype.card_fin]; simp only; omega
      obtain ⟨x, -, hx⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
      refine ⟨x, fun t ht => hx (hT1.2 _ _ ?_ ht)⟩
      rw [Fin.le_def, Fin.val_succ]; simp only; omega
  let T' : Fin m → Finset (Fin m) := fun t => Finset.univ.filter (fun z => x.succAbove z ∈ T t.succ)
  have hmap : ∀ t, (T' t).map x.succAboveEmb = T t.succ := by
    intro t; ext w
    simp only [T', Finset.mem_map, Finset.mem_filter, Finset.mem_univ, true_and, Fin.succAboveEmb_apply]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hw
      have hne : w ≠ x := fun he => hx t (he ▸ hw)
      obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hne
      exact ⟨z, hz ▸ hw, hz⟩
  refine ⟨x, T', ?_, ?_⟩
  · rw [mem_FC]
    refine ⟨fun t => ?_, fun p q hpq => ?_⟩
    · rw [← Finset.card_map x.succAboveEmb, hmap, hT1.1, Fin.val_succ]; omega
    · intro z hz
      simp only [T', Finset.mem_filter, Finset.mem_univ, true_and] at hz ⊢
      exact hT1.2 _ _ (Fin.succ_le_succ_iff.2 hpq) hz
  · funext i
    induction i using Fin.cases with
    | zero =>
      simp only [extT, Fin.cons_zero]
      exact (Finset.eq_univ_of_card _ (by rw [hT1.1]; simp)).symm
    | succ t => simp only [extT, Fin.cons_succ]; exact hmap t

private lemma boundary_sum {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (φ : (Fin m → (Fin n → ℝ)) → ZMod 2) :
    ∑ T ∈ FC (m + 1), φ (fun t => cen a (T t.succ)) =
      ∑ x : Fin (m + 1), ∑ T' ∈ FC m, φ (fun t => cen (a ∘ x.succAbove) (T' t)) := by
  rw [← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun p _ => extT p.1 p.2) (fun p hp => extT_mem p.1 (Finset.mem_product.1 hp).2)
    (fun p hp q hq h => ?_) (fun T hT => ?_) (fun p hp => ?_)
  · obtain ⟨h1, h2⟩ := extT_inj (Finset.mem_product.1 hp).2 (Finset.mem_product.1 hq).2 h
    exact Prod.ext h1 h2
  · obtain ⟨x, T', hT', rfl⟩ := extT_surj hT
    exact ⟨(x, T'), Finset.mem_product.2 ⟨Finset.mem_univ _, hT'⟩, rfl⟩
  · congr 1; funext t; exact (cen_extT a p.1 p.2 t).symm

/-! ### The door lemma for a single simplex -/

private lemma door_of_pair {m : ℕ} (φ : Fin (m + 1) → Fin (m + 1)) (hA : ∀ j : Fin m, ∃ i, φ i = j.castSucc)
    {x y : Fin (m + 1)} (hne : x ≠ y) (heq : φ x = φ y) : ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc := by
  intro j
  obtain ⟨i, hi⟩ := hA j
  by_cases hix : i = x
  · subst hix
    obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq (Ne.symm hne)
    exact ⟨z, by rw [hz, ← heq, hi]⟩
  · obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hix
    exact ⟨z, by rw [hz, hi]⟩

private lemma base_comb {m : ℕ} (φ : Fin (m + 1) → Fin (m + 1)) :
    (if ∀ j, ∃ i, φ i = j then (1 : ZMod 2) else 0) =
      ∑ x : Fin (m + 1), if ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc then (1 : ZMod 2) else 0 := by
  classical
  rw [Finset.sum_boole]
  by_cases hA : ∀ j : Fin m, ∃ i, φ i = j.castSucc
  · by_cases hB : ∃ i0, φ i0 = Fin.last m
    · obtain ⟨i0, hi0⟩ := hB
      have hsurj : ∀ j, ∃ i, φ i = j := fun j => by
        induction j using Fin.lastCases with
        | last => exact ⟨i0, hi0⟩
        | cast j => exact hA j
      have hinj : Function.Injective φ := Finite.injective_iff_surjective.2 hsurj
      have hfil : Finset.univ.filter
          (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = {i0} := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton]
        constructor
        · intro hx
          by_contra hne
          have hlast : φ x ≠ Fin.last m := fun h => hne (hinj (h.trans hi0.symm))
          obtain ⟨z, hz⟩ := hx ((φ x).castPred hlast)
          rw [Fin.castSucc_castPred] at hz
          exact Fin.succAbove_ne x z (hinj hz)
        · rintro rfl j
          obtain ⟨i, hi⟩ := hA j
          have hne : i ≠ x := fun h => by
            rw [h, hi0] at hi; exact (Fin.castSucc_lt_last j).ne hi.symm
          obtain ⟨z, hz⟩ := Fin.exists_succAbove_eq hne
          exact ⟨z, by rw [hz]; exact hi⟩
      rw [ite_eq_left hsurj, hfil, Finset.card_singleton, Nat.cast_one]
    · have hB' : ∀ i, φ i ≠ Fin.last m := fun i h => hB ⟨i, h⟩
      have hnsurj : ¬ ∀ j, ∃ i, φ i = j := fun h => by
        obtain ⟨i, hi⟩ := h (Fin.last m); exact hB' i hi
      obtain ⟨x1, x2, hne, heq⟩ : ∃ x1 x2, x1 ≠ x2 ∧ φ x1 = φ x2 := by
        obtain ⟨x1, x2, hne, h⟩ :=
          Fintype.exists_ne_map_eq_of_card_lt (fun i => (φ i).castPred (hB' i)) (by simp)
        exact ⟨x1, x2, hne, by simpa using congrArg Fin.castSucc h⟩
      have hfil : Finset.univ.filter
          (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = {x1, x2} := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · intro hx
          by_contra hcon
          simp only [not_or] at hcon
          let ψ : Fin m → Fin (m + 1) := fun z => φ (x.succAbove z)
          have hsub : Finset.univ.image Fin.castSucc ⊆ Finset.univ.image ψ := by
            intro w hw
            obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hw
            obtain ⟨z, hz⟩ := hx j
            exact Finset.mem_image.2 ⟨z, Finset.mem_univ _, hz⟩
          have hc1 : (Finset.univ.image (Fin.castSucc : Fin m → Fin (m + 1))).card = m := by
            rw [Finset.card_image_of_injective _ (Fin.castSucc_injective m)]; simp
          have hc2 : (Finset.univ.image ψ).card = (Finset.univ : Finset (Fin m)).card := by
            apply le_antisymm Finset.card_image_le
            have := Finset.card_le_card hsub
            rw [hc1] at this
            simpa using this
          have hinj := Finset.card_image_iff.1 hc2
          obtain ⟨z1, hz1⟩ := Fin.exists_succAbove_eq (Ne.symm hcon.1)
          obtain ⟨z2, hz2⟩ := Fin.exists_succAbove_eq (Ne.symm hcon.2)
          have hz : z1 = z2 := hinj (Finset.mem_coe.2 (Finset.mem_univ _))
            (Finset.mem_coe.2 (Finset.mem_univ _)) (by simp only [ψ]; rw [hz1, hz2, heq])
          exact hne (by rw [← hz1, ← hz2, hz])
        · rintro (rfl | rfl)
          · exact door_of_pair φ hA hne heq
          · exact door_of_pair φ hA (Ne.symm hne) heq.symm
      rw [ite_eq_right hnsurj, hfil, Finset.card_pair hne]
      rfl
  · have hnsurj : ¬ ∀ j, ∃ i, φ i = j := fun h => hA fun j => h j.castSucc
    have hfil : Finset.univ.filter
        (fun x : Fin (m + 1) => ∀ j : Fin m, ∃ z, φ (x.succAbove z) = j.castSucc) = ∅ := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.notMem_empty, iff_false]
      intro hx
      exact hA fun j => by obtain ⟨z, hz⟩ := hx j; exact ⟨_, hz⟩
    rw [ite_eq_right hnsurj, hfil, Finset.card_empty, Nat.cast_zero]

/-- The door lemma: modulo `2`, the number of fully labelled top simplexes of the `l`-th subdivision equals
the number of simplexes on the boundary facets carrying exactly the labels `0, …, m-1`. -/
private lemma door_lemma {n m : ℕ} (g : (Fin n → ℝ) → Fin (m + 1)) : ∀ (l : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)),
    AffineIndependent ℝ a →
    ((((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, g v = j)).card : ℕ) : ZMod 2) =
      ∑ x : Fin (m + 1), ((((TopL l (a ∘ x.succAbove)).filter
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2)
  | 0, a, _ => by
    have e1 : ∀ (c : Finset (Fin n → ℝ)) (P : Finset (Fin n → ℝ) → Prop) [DecidablePred P],
        (((({c} : Finset _).filter P).card : ℕ) : ZMod 2) = if P c then 1 else 0 := by
      intro c P _; rw [Finset.filter_singleton]; split_ifs <;> simp
    simp only [TopL, e1]
    convert base_comb (g ∘ a) using 1
    · simp [Finset.mem_image]
    · refine Finset.sum_congr rfl fun x _ => ?_
      simp [Finset.mem_image]
  | l + 1, a, ha => by
    set D : (Fin m → (Fin n → ℝ)) → ZMod 2 := fun b =>
      ((((TopL l b).filter (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2) with hD
    rw [card_TopL_succ l ha, Nat.cast_sum,
      Finset.sum_congr rfl (fun T hT => door_lemma g l _ (aff_fq ha hT))]
    have hR : ∀ x : Fin (m + 1), ((((TopL (l + 1) (a ∘ x.succAbove)).filter
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)).card : ℕ) : ZMod 2) =
          ∑ T' ∈ FC m, D (fun t => cen (a ∘ x.succAbove) (T' t)) := by
      intro x
      have := card_TopL_succ l (ha.comp_embedding x.succAboveEmb)
        (fun c => ∀ j : Fin m, ∃ v ∈ c, g v = j.castSucc)
      exact (congrArg (fun N : ℕ => (N : ZMod 2)) this).trans (Nat.cast_sum _ _)
    rw [Finset.sum_congr rfl (fun x _ => hR x), ← boundary_sum a D]
    show ∑ T ∈ FC (m + 1), ∑ x : Fin (m + 1), D ((fun i => cen a (T i)) ∘ x.succAbove) = _
    calc ∑ T ∈ FC (m + 1), ∑ x : Fin (m + 1), D ((fun i => cen a (T i)) ∘ x.succAbove)
        = ∑ T ∈ FC (m + 1), (D ((fun i => cen a (T i)) ∘ Fin.succ) +
            ∑ j : Fin m, D ((fun i => cen a (T i)) ∘ j.succ.succAbove)) := by
          simp only [Fin.sum_univ_succ, Fin.succAbove_zero]
      _ = ∑ T ∈ FC (m + 1), D ((fun i => cen a (T i)) ∘ Fin.succ) +
            ∑ j : Fin m, ∑ T ∈ FC (m + 1), D ((fun i => cen a (T i)) ∘ j.succ.succAbove) := by
          rw [Finset.sum_add_distrib, Finset.sum_comm]
      _ = ∑ T ∈ FC (m + 1), D (fun t => cen a (T t.succ)) := by
          rw [Finset.sum_eq_zero (fun j _ => interior_sum a D j), add_zero]
          rfl

private lemma TopL_fin0 {n : ℕ} : ∀ (l : ℕ) (b : Fin 0 → (Fin n → ℝ)), TopL l b = {∅}
  | 0, b => by simp [TopL]
  | l + 1, b => by
    have hT : (fun i => i.elim0 : Fin 0 → Finset (Fin 0)) ∈ FC 0 := mem_FC.2 ⟨fun i => i.elim0, fun i => i.elim0⟩
    ext c
    simp only [TopL, Finset.mem_biUnion, TopL_fin0 l, Finset.mem_singleton]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨_, hT, h⟩⟩

/-- Sperner's lemma for the combinatorial model. -/
private lemma sperner_comb {n : ℕ} : ∀ (m l : ℕ) (a : Fin (m + 1) → (Fin n → ℝ)) (h : (Fin n → ℝ) → Fin (m + 1)),
    AffineIndependent ℝ a →
    (∀ (k : ℕ) (e : Fin k → Fin (m + 1)), Function.Injective e →
      ∀ c ∈ TopL l (a ∘ e), ∀ v ∈ c, h v ∈ Set.range e) →
    Odd ((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)).card
  | 0, l, a, h, ha, _ => by
    rw [← ZMod.natCast_eq_one_iff_odd, door_lemma h l a ha]
    simp [TopL_fin0]
  | m + 1, l, a, h, ha, hS => by
    rw [← ZMod.natCast_eq_one_iff_odd, door_lemma h l a ha, Fin.sum_univ_castSucc]
    have h0 : ∀ i : Fin (m + 1), ((TopL l (a ∘ i.castSucc.succAbove)).filter
        (fun c => ∀ j : Fin (m + 1), ∃ v ∈ c, h v = j.castSucc)) = ∅ := by
      intro i
      refine Finset.filter_false_of_mem fun c hc hdoor => ?_
      obtain ⟨v, hv, hvi⟩ := hdoor i
      obtain ⟨z, hz⟩ := hS _ _ Fin.succAbove_right_injective c hc v hv
      exact Fin.succAbove_ne i.castSucc z (hz.trans hvi)
    simp only [h0, Finset.card_empty, Nat.cast_zero, Finset.sum_const_zero, zero_add]
    have hnl : ∀ c ∈ TopL l (a ∘ Fin.castSucc), ∀ v ∈ c, h v ≠ Fin.last (m + 1) := by
      intro c hc v hv hl
      obtain ⟨z, hz⟩ := hS _ _ (Fin.castSucc_injective _) c hc v hv
      exact (Fin.castSucc_lt_last z).ne (hz.trans hl)
    let h' : (Fin n → ℝ) → Fin (m + 1) := fun v =>
      if hv : h v = Fin.last (m + 1) then 0 else (h v).castPred hv
    have hh' : ∀ v, h v ≠ Fin.last (m + 1) → h v = (h' v).castSucc := by
      intro v hv
      simp [h', hv]
    have hfil : (TopL l (a ∘ (Fin.last (m + 1)).succAbove)).filter
        (fun c => ∀ j : Fin (m + 1), ∃ v ∈ c, h v = j.castSucc) =
        (TopL l (a ∘ Fin.castSucc)).filter (fun c => ∀ j, ∃ v ∈ c, h' v = j) := by
      rw [Fin.succAbove_last]
      refine Finset.filter_congr fun c hc => forall_congr' fun j => exists_congr fun v => ?_
      constructor
      · rintro ⟨hv, hvj⟩
        refine ⟨hv, Fin.castSucc_injective _ ?_⟩
        rw [← hh' v (hnl c hc v hv), hvj]
      · rintro ⟨hv, hvj⟩
        exact ⟨hv, by rw [hh' v (hnl c hc v hv), hvj]⟩
    rw [hfil, ZMod.natCast_eq_one_iff_odd]
    refine sperner_comb m l (a ∘ Fin.castSucc) h' (ha.comp_embedding (Fin.castSuccEmb)) ?_
    intro k e he c hc v hv
    obtain ⟨z, hz⟩ := hS k (Fin.castSucc ∘ e) ((Fin.castSucc_injective _).comp he) c hc v hv
    have hvl : h v ≠ Fin.last (m + 1) := by rw [← hz]; exact (Fin.castSucc_lt_last _).ne
    refine ⟨z, Fin.castSucc_injective _ ?_⟩
    rw [← hh' v hvl]; exact hz

/-! ### Simplexes, faces, vertices and barycentres (as in the book's definitions) -/

private lemma sp_mem_span_vertex {n k : ℕ} (a : Fin (k + 1) → (Fin n → ℝ)) (i : Fin (k + 1)) :
    a i ∈ simplexSpan a :=
  (InH_iff_simplexSpan a _).1 (InH_vertex a i)

private lemma sp_vertex_mem {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {a' : Fin (m' + 1) → (Fin n → ℝ)}
    (ha' : IsLinIndepPoints a') (hS : simplexSpan a = simplexSpan a') (i : Fin (m' + 1)) :
    ∃ j, a' i = a j := by
  obtain ⟨t, ht1, ht0, ht⟩ : ∃ t : Fin (m + 1) → ℝ, (∑ j, t j = 1) ∧ (∀ j, 0 ≤ t j) ∧
      a' i = ∑ j, t j • a j := by
    have : a' i ∈ simplexSpan a := by rw [hS]; exact sp_mem_span_vertex a' i
    exact this
  have hj : ∀ j, ∃ s : Fin (m' + 1) → ℝ, (∑ l, s l = 1) ∧ (∀ l, 0 ≤ s l) ∧
      a j = ∑ l, s l • a' l := by
    intro j
    have : a j ∈ simplexSpan a' := by rw [← hS]; exact sp_mem_span_vertex a j
    exact this
  choose s hs1 hs0 hs using hj
  have h1 : ∑ l, (∑ j, t j * s j l) • a' l = ∑ j, t j • a j := by
    calc ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, ∑ j, t j • (s j l • a' l) := by
          refine Finset.sum_congr rfl fun l _ => ?_
          rw [Finset.sum_smul]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [mul_smul]
      _ = ∑ j, ∑ l, t j • (s j l • a' l) := Finset.sum_comm
      _ = ∑ j, t j • a j := by
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [hs j, Finset.smul_sum]
  have key : ∑ l, (∑ j, t j * s j l) • a' l = ∑ l, (if l = i then (1 : ℝ) else 0) • a' l := by
    rw [h1, ← ht]
    simp
  have hsumc : ∑ l, ∑ j, t j * s j l = 1 := by
    rw [Finset.sum_comm]
    have : ∀ j, ∑ l, t j * s j l = t j := fun j => by rw [← Finset.mul_sum, hs1 j, mul_one]
    simp only [this]
    exact ht1
  have hc := coeff_unique ((isLinIndepPoints_iff_affineIndependent a').1 ha') key (by rw [hsumc]; simp)
  have hci : ∑ j, t j * s j i = 1 := by
    have := congrFun hc i
    simpa using this
  have hsle : ∀ j, s j i ≤ 1 := fun j => by
    have : s j i ≤ ∑ l, s j l :=
      Finset.single_le_sum (f := fun l => s j l) (fun l _ => hs0 j l) (Finset.mem_univ i)
    linarith [hs1 j]
  have hzero : ∑ j, t j * (1 - s j i) = 0 := by
    have : ∑ j, t j * (1 - s j i) = ∑ j, t j - ∑ j, t j * s j i := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [this, ht1, hci, sub_self]
  have hnonneg : ∀ j ∈ Finset.univ, 0 ≤ t j * (1 - s j i) := fun j _ =>
    mul_nonneg (ht0 j) (by linarith [hsle j])
  have hterm := (Finset.sum_eq_zero_iff_of_nonneg hnonneg).1 hzero
  obtain ⟨j0, _, hj0⟩ := Finset.exists_ne_zero_of_sum_ne_zero (show ∑ j, t j ≠ 0 by rw [ht1]; norm_num)
  have hsi : s j0 i = 1 := by
    have := hterm j0 (Finset.mem_univ j0)
    have h2 : 1 - s j0 i = 0 := (mul_eq_zero.1 this).resolve_left hj0
    linarith
  have hrest : ∑ l ∈ Finset.univ.erase i, s j0 l = 0 := by
    have := Finset.add_sum_erase Finset.univ (s j0) (Finset.mem_univ i)
    linarith [hs1 j0]
  have hz : ∀ l ∈ Finset.univ.erase i, s j0 l = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun l _ => hs0 j0 l)).1 hrest
  have hfin : ∑ l, s j0 l • a' l = a' i := by
    rw [Finset.sum_eq_single i]
    · rw [hsi, one_smul]
    · intro l _ hl
      rw [hz l (Finset.mem_erase.2 ⟨hl, Finset.mem_univ l⟩), zero_smul]
    · intro h; exact absurd (Finset.mem_univ i) h
  exact ⟨j0, hfin.symm.trans (hs j0).symm⟩

private lemma sp_range_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : Set.range a = Set.range a' := by
  apply Set.Subset.antisymm
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := sp_vertex_mem ha hS.symm i
    exact ⟨j, hj.symm⟩
  · rintro _ ⟨i, rfl⟩
    obtain ⟨j, hj⟩ := sp_vertex_mem ha' hS i
    exact ⟨j, hj.symm⟩

private lemma sp_inj {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) :
    Function.Injective a :=
  ((isLinIndepPoints_iff_affineIndependent a).1 ha).injective

private lemma sp_dim_eq {n m m' : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)}
    {a' : Fin (m' + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a) (ha' : IsLinIndepPoints a')
    (hS : simplexSpan a = simplexSpan a') : m = m' := by
  have h := sp_range_eq ha ha' hS
  have c1 := Nat.card_range_of_injective (sp_inj ha)
  have c2 := Nat.card_range_of_injective (sp_inj ha')
  rw [h] at c1
  rw [c1] at c2
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin] at c2
  omega

private lemma sp_bary_range {n m : ℕ} {a a' : Fin (m + 1) → (Fin n → ℝ)}
    (ha' : Function.Injective a') (hr : Set.range a = Set.range a') :
    barycenterOf a = barycenterOf a' := by
  have hmem : ∀ j, ∃ σ : Fin (m + 1), a σ = a' j := fun j => by
    have hj : a' j ∈ Set.range a := by rw [hr]; exact ⟨j, rfl⟩
    obtain ⟨σ, hσ⟩ := hj
    exact ⟨σ, hσ⟩
  choose σ hσ using hmem
  have hσinj : Function.Injective σ := fun i j hij => ha' (by rw [← hσ i, ← hσ j, hij])
  have hσbij : Function.Bijective σ := Finite.injective_iff_bijective.1 hσinj
  unfold barycenterOf
  simp only [← hσ]
  exact (Function.Bijective.sum_comp hσbij (fun j => ((m : ℝ) + 1)⁻¹ • a j)).symm

private lemma sp_bary_eq {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {p : Fin n → ℝ} (hp : IsBarycenterOfSimplex (simplexSpan a) p) : p = barycenterOf a := by
  obtain ⟨mm, a', ha', hS, hpa⟩ := hp
  obtain rfl := sp_dim_eq ha ha' hS
  rw [hpa]
  exact sp_bary_range (sp_inj ha) (sp_range_eq ha' ha hS.symm)

private lemma sp_bary_unique {n : ℕ} {S : Set (Fin n → ℝ)} {p q : Fin n → ℝ}
    (hp : IsBarycenterOfSimplex S p) (hq : IsBarycenterOfSimplex S q) : p = q := by
  obtain ⟨m1, a1, ha1, rfl, rfl⟩ := hp
  exact (sp_bary_eq ha1 hq).symm

private lemma sp_isVertexOf_iff {n k : ℕ} {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r)
    (v : Fin n → ℝ) : IsVertexOf v (simplexSpan r) ↔ v ∈ Set.range r := by
  constructor
  · rintro ⟨m', a', ha', hS, k', e, _, hv⟩
    have h0 : a' (e 0) ∈ ({v} : Set (Fin n → ℝ)) := by rw [hv]; exact sp_mem_span_vertex (a' ∘ e) 0
    rw [Set.mem_singleton_iff] at h0
    rw [sp_range_eq hr ha' hS]
    exact ⟨e 0, h0⟩
  · rintro ⟨u, rfl⟩
    refine ⟨k, r, hr, rfl, 0, fun _ => u, fun x y _ => Fin.ext (by have := x.isLt; have := y.isLt; omega), ?_⟩
    ext x
    constructor
    · intro hx
      rw [Set.mem_singleton_iff] at hx
      subst hx
      exact sp_mem_span_vertex (r ∘ fun _ : Fin (0 + 1) => u) 0
    · rintro ⟨t, h1, _, rfl⟩
      simp only [Function.comp, Set.mem_singleton_iff]
      rw [← Finset.sum_smul, h1, one_smul]

private lemma sp_linIndep_comp {n m k : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) : IsLinIndepPoints (a ∘ e) := by
  rw [isLinIndepPoints_iff_affineIndependent] at *
  exact ha.comp_embedding ⟨e, he⟩

private lemma sp_vertex_mem_hull_iff {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    (V : Set (Fin (m + 1))) (j : Fin (m + 1)) : a j ∈ convexHull ℝ (a '' V) ↔ j ∈ V := by
  constructor
  · intro h
    rw [isLinIndepPoints_iff_affineIndependent] at ha
    exact (ha.mem_affineSpan_iff j V).1 (convexHull_subset_affineSpan _ h)
  · intro h
    exact subset_convexHull ℝ _ ⟨j, h, rfl⟩

/-- The face spanned by a nonempty set of vertices, and its barycentre. -/
private lemma sp_face_bary {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} (ha : IsLinIndepPoints a)
    {V : Finset (Fin (m + 1))} (hV : V.Nonempty) :
    IsFaceOf (convexHull ℝ (a '' ↑V)) (simplexSpan a) ∧
      IsBarycenterOfSimplex (convexHull ℝ (a '' ↑V)) (cen a V) := by
  obtain ⟨k, hk⟩ : ∃ k, V.card = k + 1 := ⟨V.card - 1, by have := hV.card_pos; omega⟩
  have hlin : IsLinIndepPoints (a ∘ (V.orderEmbOfFin hk)) :=
    sp_linIndep_comp ha (V.orderEmbOfFin hk).injective
  have hS : convexHull ℝ (a '' ↑V) = simplexSpan (a ∘ (V.orderEmbOfFin hk)) := by
    rw [simplexSpan_eq_convexHull, Set.range_comp, Finset.range_orderEmbOfFin]
  refine ⟨⟨m, a, ha, rfl, k, V.orderEmbOfFin hk, (V.orderEmbOfFin hk).injective, hS⟩, k, _, hlin, hS, ?_⟩
  have hsum := Finset.sum_map Finset.univ (V.orderEmbOfFin hk).toEmbedding a
  rw [Finset.map_orderEmbOfFin_univ] at hsum
  rw [cen, barycenterOf, hsum, Finset.smul_sum, hk]
  push_cast
  rfl

private lemma sp_face_form {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    ∃ (kk : ℕ) (h : Fin (kk + 1) → Fin (m + 1)), F = simplexSpan (a ∘ h) := by
  obtain ⟨m', a', ha', hS, kk, e, _, hT⟩ := hF
  choose g hg using sp_vertex_mem ha' hS
  exact ⟨kk, g ∘ e, by rw [hT]; congr 1; funext k; exact hg (e k)⟩

private lemma sp_face_eq_hull {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) :
    F = convexHull ℝ (a '' {j | a j ∈ F}) := by
  obtain ⟨kk, h, hFh⟩ := sp_face_form hF
  have hv : ∀ k, a (h k) ∈ F := fun k => by
    rw [hFh]; exact sp_mem_span_vertex (a ∘ h) k
  have e1 : simplexSpan (a ∘ h) ⊆ convexHull ℝ (a '' {j | a j ∈ F}) := by
    rw [simplexSpan_eq_convexHull]
    refine convexHull_min ?_ (convex_convexHull ℝ _)
    rintro _ ⟨k, rfl⟩
    exact subset_convexHull ℝ _ ⟨h k, hv k, rfl⟩
  have hconv : Convex ℝ F := by rw [hFh, simplexSpan_eq_convexHull]; exact convex_convexHull ℝ _
  refine Set.Subset.antisymm (hFh.subset.trans e1) (convexHull_min ?_ hconv)
  rintro _ ⟨j, hj, rfl⟩
  exact hj

private lemma sp_face_nonempty {n m : ℕ} {a : Fin (m + 1) → (Fin n → ℝ)} {F : Set (Fin n → ℝ)}
    (hF : IsFaceOf F (simplexSpan a)) : ∃ j, a j ∈ F := by
  obtain ⟨kk, h, hFh⟩ := sp_face_form hF
  exact ⟨h 0, by rw [hFh]; exact sp_mem_span_vertex (a ∘ h) 0⟩

/-! ### The model describes the `l`-th barycentric subdivision -/

/-- A strictly decreasing chain of `k+1` nonempty subsets of `Fin N` has `k + 1 ≤ N`, and if `k + 1 = N` it is
a full chain. -/
private lemma chain_card {N k : ℕ} (W : Fin (k + 1) → Finset (Fin N)) (hne : ∀ i, (W i).Nonempty)
    (hlt : ∀ i j, i < j → W j ⊂ W i) :
    k + 1 ≤ N ∧ (k + 1 = N → ∀ i : Fin (k + 1), (W i).card = N - i) := by
  have hdown : ∀ d : ℕ, ∀ i : Fin (k + 1), i.val + d = k → d + 1 ≤ (W i).card := by
    intro d
    induction d with
    | zero =>
      intro i _
      have := (hne i).card_pos
      omega
    | succ d ih =>
      intro i hi
      have hlt' : i.val + 1 < k + 1 := by omega
      have h1 := ih ⟨i.val + 1, hlt'⟩ (by simp only; omega)
      have h2 := Finset.card_lt_card (hlt i ⟨i.val + 1, hlt'⟩ (by rw [Fin.lt_def]; simp))
      omega
  have hup : ∀ t : ℕ, ∀ ht : t < k + 1, (W ⟨t, ht⟩).card + t ≤ (W 0).card := by
    intro t
    induction t with
    | zero => intro _; simp
    | succ t ih =>
      intro ht
      have h1 := ih (by omega)
      have h2 := Finset.card_lt_card (hlt ⟨t, by omega⟩ ⟨t + 1, ht⟩ (by rw [Fin.lt_def]; simp))
      omega
  have hW0 : (W 0).card ≤ N := by
    have := Finset.card_le_univ (W 0)
    simpa using this
  have h0 := hdown k 0 (by simp)
  refine ⟨by omega, fun hN i => ?_⟩
  have e1 := hdown (k - i.val) i (by have := i.isLt; omega)
  have e2 := hup i.val i.isLt
  simp only [Fin.eta] at e2
  omega

/-- Changing the enumeration of the vertices does not change the family of barycentric chains. -/
private lemma relabel {n k : ℕ} {a r : Fin k → (Fin n → ℝ)} (hr : Function.Injective r)
    (h : Finset.univ.image r = Finset.univ.image a) {T : Fin k → Finset (Fin k)} (hT : T ∈ FC k) :
    ∃ T' ∈ FC k, (fun i => cen r (T i)) = (fun i => cen a (T' i)) := by
  have hσ : ∀ u, ∃ v, a v = r u := fun u => by
    have : r u ∈ Finset.univ.image a := h ▸ Finset.mem_image_of_mem r (Finset.mem_univ u)
    obtain ⟨v, _, hv⟩ := Finset.mem_image.1 this
    exact ⟨v, hv⟩
  choose σ hσ using hσ
  have hσi : Function.Injective σ := fun u u' h => hr (by rw [← hσ u, ← hσ u', h])
  refine ⟨fun i => (T i).image σ, ?_, ?_⟩
  · rw [mem_FC] at hT ⊢
    exact ⟨fun i => by rw [Finset.card_image_of_injective _ hσi, hT.1],
      fun i j hij => Finset.image_subset_image (hT.2 i j hij)⟩
  · funext i
    simp only [cen, Finset.card_image_of_injective _ hσi, Finset.sum_image (fun x _ y _ h => hσi h), hσ]

private lemma TopL_succ_eq {n k : ℕ} (l : ℕ) (a : Fin k → (Fin n → ℝ)) :
    TopL (l + 1) a = (FC k).biUnion (fun T => TopL l (fun i => cen a (T i))) := rfl

/-- The `(l+1)`-st stage is obtained by subdividing each simplex of the `l`-th stage. -/
private lemma TopL_succ_iff {n : ℕ} : ∀ (l : ℕ) {k : ℕ} (a : Fin k → (Fin n → ℝ)), AffineIndependent ℝ a →
    ∀ d, d ∈ TopL (l + 1) a ↔ ∃ c ∈ TopL l a, ∃ r : Fin k → (Fin n → ℝ), AffineIndependent ℝ r ∧
      c = Finset.univ.image r ∧ ∃ T ∈ FC k, d = Finset.univ.image (fun i => cen r (T i))
  | 0, k, a, ha, d => by
    rw [TopL_succ_eq, Finset.mem_biUnion]
    simp only [TopL, Finset.mem_singleton]
    constructor
    · rintro ⟨T, hT, rfl⟩; exact ⟨_, rfl, a, ha, rfl, T, hT, rfl⟩
    · rintro ⟨c, rfl, r, hr, hcr, T, hT, rfl⟩
      obtain ⟨T', hT', heq⟩ := relabel hr.injective hcr.symm hT
      exact ⟨T', hT', by rw [heq]⟩
  | l + 1, k, a, ha, d => by
    rw [TopL_succ_eq, Finset.mem_biUnion]
    constructor
    · rintro ⟨T, hT, hdT⟩
      obtain ⟨c, hc, r, hr, hcr, T', hT', hd⟩ := (TopL_succ_iff l _ (aff_fq ha hT) d).1 hdT
      exact ⟨c, by rw [TopL_succ_eq, Finset.mem_biUnion]; exact ⟨T, hT, hc⟩, r, hr, hcr, T', hT', hd⟩
    · rintro ⟨c, hc, r, hr, hcr, T', hT', hd⟩
      rw [TopL_succ_eq, Finset.mem_biUnion] at hc
      obtain ⟨T, hT, hcT⟩ := hc
      exact ⟨T, hT, (TopL_succ_iff l _ (aff_fq ha hT) d).2 ⟨c, hcT, r, hr, hcr, T', hT', hd⟩⟩

/-- The barycentres of a full chain of faces of a face of `simplexSpan aR` span a simplex of the barycentric
subdivision of `simplexSpan aR`. -/
private lemma bs_of_chain {n m' k : ℕ} {aR : Fin (m' + 1) → (Fin n → ℝ)} (haR : IsLinIndepPoints aR)
    {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r) (hsub : Set.range r ⊆ Set.range aR)
    {T : Fin (k + 1) → Finset (Fin (k + 1))} (hT : T ∈ FC (k + 1)) :
    IsBarycentricSubdivisionSimplex (simplexSpan aR) (simplexSpan (fun i => cen r (T i))) := by
  have hT' := mem_FC.1 hT
  refine ⟨k, fun i => convexHull ℝ (r '' ↑(T i)), fun i => cen r (T i), fun i => ?_, fun i j hij => ?_,
    fun i => (sp_face_bary hr (FC_nonempty hT i)).2, rfl⟩
  · classical
    let W : Finset (Fin (m' + 1)) := Finset.univ.filter (fun w => aR w ∈ r '' ↑(T i))
    have hWeq : aR '' ↑W = r '' ↑(T i) := by
      ext x
      simp only [W, Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_image]
      constructor
      · rintro ⟨w, hw, rfl⟩; exact hw
      · rintro ⟨u, hu, rfl⟩
        obtain ⟨w, hw⟩ := hsub ⟨u, rfl⟩
        exact ⟨w, ⟨u, hu, hw.symm⟩, hw⟩
    have hWne : W.Nonempty := by
      obtain ⟨u, hu⟩ := FC_nonempty hT i
      obtain ⟨w, hw⟩ := hsub ⟨u, rfl⟩
      exact ⟨w, Finset.mem_filter.2 ⟨Finset.mem_univ _, u, hu, hw.symm⟩⟩
    show IsFaceOf (convexHull ℝ (r '' ↑(T i))) _
    rw [← hWeq]
    exact (sp_face_bary haR hWne).1
  · have hsubT : T j ⊆ T i := hT'.2 i j hij.le
    refine ⟨convexHull_mono (Set.image_mono (Finset.coe_subset.2 hsubT)), fun hsup => ?_⟩
    have hc : (T j).card < (T i).card := by
      rw [hT'.1, hT'.1]; rw [Fin.lt_def] at hij; have := j.isLt; omega
    obtain ⟨u, hu, hu'⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
    have : r u ∈ convexHull ℝ (r '' ↑(T j)) := hsup (subset_convexHull ℝ _ ⟨u, hu, rfl⟩)
    exact hu' ((sp_vertex_mem_hull_iff hr _ u).1 this)

private lemma lin_fq {n k : ℕ} {r : Fin (k + 1) → (Fin n → ℝ)} (hr : IsLinIndepPoints r)
    {T : Fin (k + 1) → Finset (Fin (k + 1))} (hT : T ∈ FC (k + 1)) :
    IsLinIndepPoints (fun i => cen r (T i)) :=
  (isLinIndepPoints_iff_affineIndependent _).2 (aff_fq ((isLinIndepPoints_iff_affineIndependent r).1 hr) hT)

private lemma hull_image {n k : ℕ} (b : Fin (k + 1) → (Fin n → ℝ)) :
    convexHull ℝ (↑(Finset.univ.image b) : Set (Fin n → ℝ)) = simplexSpan b := by
  rw [simplexSpan_eq_convexHull, Finset.coe_image, Finset.coe_univ, Set.image_univ]

/-- Every simplex of the model (for a face `a ∘ e`) has its vertices among the vertices of a simplex of the
`l`-th subdivision; for the whole simplex it is itself a simplex of the subdivision. -/
private lemma bridge_fwd {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ∀ (l k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
    ∀ c ∈ TopL l (a ∘ e), ∃ R ∈ barycentricIterate (simplexSpan a) l, ∃ (k' : ℕ) (aR : Fin (k' + 1) → (Fin n → ℝ)),
      IsLinIndepPoints aR ∧ R = simplexSpan aR ∧ (↑c : Set (Fin n → ℝ)) ⊆ Set.range aR ∧
        (Function.Surjective e → R = convexHull ℝ ↑c)
  | 0, k, e, he, c, hc => by
    simp only [TopL, Finset.mem_singleton] at hc
    subst hc
    refine ⟨simplexSpan a, rfl, m, a, ha, rfl, ?_, fun hs => ?_⟩
    · intro v hv
      simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ] at hv
      obtain ⟨i, rfl⟩ := hv
      exact ⟨e i, rfl⟩
    · rw [hull_image, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull, Set.range_comp, hs.range_eq,
        Set.image_univ]
  | l + 1, k, e, he, c, hc => by
    have hae : IsLinIndepPoints (a ∘ e) := sp_linIndep_comp ha he
    obtain ⟨c0, hc0, r, hr, rfl, T, hT, rfl⟩ :=
      (TopL_succ_iff l _ ((isLinIndepPoints_iff_affineIndependent _).1 hae) c).1 hc
    obtain ⟨R0, hR0, k0, aR0, haR0, rfl, hsub, -⟩ := bridge_fwd a ha l k e he _ hc0
    have hr' : IsLinIndepPoints r := (isLinIndepPoints_iff_affineIndependent _).2 hr
    have hrsub : Set.range r ⊆ Set.range aR0 := by
      rw [← Set.image_univ, ← Finset.coe_univ, ← Finset.coe_image]; exact hsub
    refine ⟨simplexSpan (fun i => cen r (T i)), ⟨simplexSpan aR0, hR0, bs_of_chain haR0 hr' hrsub hT⟩,
      k, _, lin_fq hr' hT, rfl, ?_, fun _ => (hull_image _).symm⟩
    rw [Finset.coe_image, Finset.coe_univ, Set.image_univ]

/-- Every simplex of the `l`-th subdivision is spanned by at most `m+1` points, and the `m`-dimensional ones
come from the model. -/
private lemma bridge_back {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a) :
    ∀ (l : ℕ), ∀ R ∈ barycentricIterate (simplexSpan a) l, ∃ k, k ≤ m ∧ ∃ r : Fin (k + 1) → (Fin n → ℝ),
      IsLinIndepPoints r ∧ R = simplexSpan r ∧ (k = m → Finset.univ.image r ∈ TopL l a)
  | 0, R, hR => by
    rw [barycentricIterate, Set.mem_singleton_iff] at hR
    subst hR
    exact ⟨m, le_rfl, a, ha, rfl, fun _ => by simp [TopL]⟩
  | l + 1, R, hR => by
    obtain ⟨R0, hR0, k, F, b, hF, hchain, hb, rfl⟩ := hR
    obtain ⟨k0, hk0, r0, hr0, rfl, htop⟩ := bridge_back a ha l R0 hR0
    classical
    let W : Fin (k + 1) → Finset (Fin (k0 + 1)) := fun i => Finset.univ.filter (fun u => r0 u ∈ F i)
    have hFW : ∀ i, F i = convexHull ℝ (r0 '' ↑(W i)) := fun i => by
      rw [sp_face_eq_hull (hF i)]; simp [W]
    have hWne : ∀ i, (W i).Nonempty := fun i => by
      obtain ⟨j, hj⟩ := sp_face_nonempty (hF i)
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩⟩
    have hWlt : ∀ i j, i < j → W j ⊂ W i := by
      intro i j hij
      rw [Finset.ssubset_iff_subset_ne]
      refine ⟨fun u hu => ?_, fun heq => (hchain i j hij).ne ?_⟩
      · simp only [W, Finset.mem_filter, Finset.mem_univ, true_and] at hu ⊢
        exact (hchain i j hij).1 hu
      · rw [hFW i, hFW j, heq]
    have hbW : ∀ i, b i = cen r0 (W i) := fun i => by
      have h1 := hb i
      rw [hFW i] at h1
      exact sp_bary_unique h1 (sp_face_bary hr0 (hWne i)).2
    have hblin : IsLinIndepPoints b := linIndep_barycenters_of_strictChain_faces r0 hr0 k F hF hchain b hb
    obtain ⟨hkk, hfull⟩ := chain_card W hWne hWlt
    refine ⟨k, by omega, b, hblin, rfl, fun hkm => ?_⟩
    have hk0m : k0 = m := by omega
    subst hkm
    subst hk0m
    have hWFC : W ∈ FC _ := by
      rw [mem_FC]
      refine ⟨hfull rfl, fun i j hij => ?_⟩
      rcases hij.lt_or_eq with h | h
      · exact (hWlt i j h).1
      · rw [h]
    have hbeq : b = fun i => cen r0 (W i) := funext hbW
    rw [TopL_succ_iff l a ((isLinIndepPoints_iff_affineIndependent a).1 ha)]
    exact ⟨_, htop rfl, r0, (isLinIndepPoints_iff_affineIndependent _).1 hr0, rfl, W, hWFC, by rw [hbeq]⟩

/-- Engelking 7.3.App.sperner (Sperner's lemma). Let `P` be the `l`-th barycentric subdivision of an `m`-simplex
`a₀ … a_m` in `ℝⁿ`, and let `V` be the set of vertices of the simplexes of `P`. If `h : V → {0, …, m}` satisfies
`h v ∈ {i₀, …, i_k}` whenever `v` lies in the face `a_{i₀} … a_{i_k}`, then the number of simplexes of `P` on whose
vertices `h` takes every value in `{0, …, m}` is odd. -/
theorem sperner_card_fullyLabelled_odd {n m l : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (P : Set (Set (Fin n → ℝ)))
    (hP : P = barycentricIterate (simplexSpan a) l)
    (V : Set (Fin n → ℝ)) (hV : V = {v | ∃ S ∈ P, IsVertexOf v S})
    (h : (Fin n → ℝ) → Fin (m + 1))
    (hh : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
      ∀ v ∈ V, v ∈ simplexSpan (a ∘ e) → h v ∈ Set.range e) :
    Odd {S : Set (Fin n → ℝ) | S ∈ P ∧ ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S ∧ h v = j}.ncard := by
  subst hP
  subst hV
  have ha' : AffineIndependent ℝ a := (isLinIndepPoints_iff_affineIndependent a).1 ha
  -- the labelling condition for the vertices of the model
  have hSH : ∀ (k : ℕ) (e : Fin k → Fin (m + 1)), Function.Injective e →
      ∀ c ∈ TopL l (a ∘ e), ∀ v ∈ c, h v ∈ Set.range e := by
    intro k e he c hc v hv
    cases k with
    | zero =>
      rw [TopL_fin0, Finset.mem_singleton] at hc
      subst hc
      simp at hv
    | succ k =>
      obtain ⟨R, hR, k', aR, haR, rfl, hsub, -⟩ := bridge_fwd a ha l k e he c hc
      have hvV : v ∈ {v | ∃ S ∈ barycentricIterate (simplexSpan a) l, IsVertexOf v S} :=
        ⟨_, hR, (sp_isVertexOf_iff haR v).2 (hsub (Finset.mem_coe.2 hv))⟩
      obtain ⟨b, _, rfl, hbin⟩ := TopL_cells l _ (ha'.comp_embedding ⟨e, he⟩) c hc
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hv
      exact hh k e he _ hvV ((InH_iff_simplexSpan _ _).1 (hbin j))
  have hodd := sperner_comb m l a h ha' hSH
  -- the fully labelled simplexes of the subdivision are the fully labelled simplexes of the model
  have hset : {S : Set (Fin n → ℝ) | S ∈ barycentricIterate (simplexSpan a) l ∧
      ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S ∧ h v = j} =
      (fun c : Finset (Fin n → ℝ) => convexHull ℝ (↑c : Set (Fin n → ℝ))) ''
        ↑((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)) := by
    ext S
    constructor
    · rintro ⟨hS, hfull⟩
      obtain ⟨k, hk, r, hr, rfl, htop⟩ := bridge_back a ha l S hS
      have hkm : k = m := by
        have hsurj : Function.Surjective (h ∘ r) := fun j => by
          obtain ⟨v, hv, hvj⟩ := hfull j
          obtain ⟨u, rfl⟩ := (sp_isVertexOf_iff hr v).1 hv
          exact ⟨u, hvj⟩
        have := Fintype.card_le_of_surjective _ hsurj
        simp only [Fintype.card_fin] at this
        omega
      subst hkm
      refine ⟨Finset.univ.image r, Finset.mem_filter.2 ⟨htop rfl, fun j => ?_⟩, hull_image r⟩
      obtain ⟨v, hv, hvj⟩ := hfull j
      obtain ⟨u, rfl⟩ := (sp_isVertexOf_iff hr v).1 hv
      exact ⟨r u, Finset.mem_image_of_mem _ (Finset.mem_univ _), hvj⟩
    · rintro ⟨c, hc, rfl⟩
      rw [Finset.mem_coe, Finset.mem_filter] at hc
      obtain ⟨R, hR, -, -, -, -, -, hsurj⟩ :=
        bridge_fwd a ha l m id Function.injective_id c (by simpa using hc.1)
      have hRc : R = convexHull ℝ (↑c : Set (Fin n → ℝ)) := hsurj Function.surjective_id
      refine ⟨by show convexHull ℝ (↑c : Set (Fin n → ℝ)) ∈ _; rw [← hRc]; exact hR, fun j => ?_⟩
      obtain ⟨v, hv, hvj⟩ := hc.2 j
      obtain ⟨b, hb, rfl, -⟩ := TopL_cells l a ha' _ hc.1
      refine ⟨v, ?_, hvj⟩
      show IsVertexOf v (convexHull ℝ ↑(Finset.univ.image b))
      rw [hull_image, sp_isVertexOf_iff ((isLinIndepPoints_iff_affineIndependent b).2 hb)]
      obtain ⟨u, _, rfl⟩ := Finset.mem_image.1 hv
      exact ⟨u, rfl⟩
  have hinj : Set.InjOn (fun c : Finset (Fin n → ℝ) => convexHull ℝ (↑c : Set (Fin n → ℝ)))
      ↑((TopL l a).filter (fun c => ∀ j, ∃ v ∈ c, h v = j)) := by
    intro c hc c' hc' heq
    obtain ⟨b, hb, rfl, -⟩ := TopL_cells l a ha' c (Finset.mem_filter.1 hc).1
    obtain ⟨b', hb', rfl, -⟩ := TopL_cells l a ha' c' (Finset.mem_filter.1 hc').1
    have hS : simplexSpan b = simplexSpan b' := by
      have := heq
      simp only at this
      rwa [hull_image, hull_image] at this
    have hr := sp_range_eq ((isLinIndepPoints_iff_affineIndependent b).2 hb)
      ((isLinIndepPoints_iff_affineIndependent b').2 hb') hS
    apply Finset.coe_injective
    simp only [Finset.coe_image, Finset.coe_univ, Set.image_univ]
    exact hr
  rw [hset, hinj.ncard_image, Set.ncard_coe_finset]
  exact hodd

end Engelking

end I7_3_App_sperner
