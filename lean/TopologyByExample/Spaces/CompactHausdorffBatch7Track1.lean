/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Order.CompleteLatticeIntervals
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.Basic
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.UniformCone

/-!
# Batch 7 Track 1: Dyadic closed-Gδ reflection, non-orderable products, and Fedorchuk cones

This file establishes three results for the Compact Hausdorff spaces study:

1. **Dyadic reflection along closed `G_δ` subsets and uniform-height cones** (ZFC):
   * `TopologyByExample.CompactHausdorff.dyadicSpace_of_isClosed_isGδ`: every closed `G_δ`
     subspace of a dyadic compactum is dyadic.
   * `TopologyByExample.CompactHausdorff.dyadic_of_uniformCone_dyadic`: if `UniformCone X` is
     dyadic, then `X` is dyadic. Together with `MeasureAlgebraTwoToC.Space`, this gives
     `UniformCone MeasureAlgebraTwoToC.Space` as a ZFC witness for
     `ccc ∧ Conv ∧ βℕ ∧ C ∧ ¬w≤c ∧ ¬Sep`.
2. **Non-orderability of products with countable infinite compacta** (ZFC):
   * `TopologyByExample.CompactHausdorff.product_not_linearlyOrderable_left` and `..._right`:
     if `X` is compact, Hausdorff, separable, and non-metrizable, and `Y` is compact, Hausdorff,
     countable, and infinite, then `X × Y` is not linearly orderable. Applied to
     `DoubleArrow × (ω + 1)`, this resolves the final remaining profile of both `T₆*` (25/25)
     and `hPar` (57/57) in ZFC.
3. **Pointed cones and Fedorchuk cones** (ZFC construction + `◇` instantiations):
   * `TopologyByExample.PointedCone X Y y₀`: the quotient `(X × Y) / (X × {y₀})` realized as
     `Option (X × {y : Y // y ≠ y₀})`. When `Y` is compact, Hausdorff, connected, separable,
     and admits no nontrivial convergent sequence (such as `ConnectedFedorchuk.Space h` under `◇`),
     `PointedCone X Y y₀` turns any compact Hausdorff `ccc` non-`Conv` space `X` containing `βℕ`
     into a connected compact Hausdorff `ccc` non-`Conv` space containing `βℕ` with the same
     separability and weight regime as `X`.
   * Instantiated on `StoneCechNaturals`, `MeasureAlgebraStoneSpace.Space`, and
     `MeasureAlgebraTwoToC.Space`, this resolves all three remaining conditional `βℕ` profiles,
     completing the entire `βℕ` layer (47/47).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample

universe u v

/-! ## Part 1: Closed `G_δ` subsets of dyadic spaces and `UniformCone` reflection -/

namespace CompactHausdorff

section DyadicReflection

/-- Every closed `G_δ` subset of a Cantor cube `ι → Bool` is either empty or a continuous image
of a Cantor cube indexed by a type in the same universe `u`. -/
private theorem exists_cantor_surjection_of_closed_isGδ_cantorCube {ι : Type u}
    {A : Set (ι → Bool)} (hAc : IsClosed A) (hAg : IsGδ A) (hAne : A.Nonempty) :
    ∃ (κ : Type u) (g : (κ → Bool) → A), Continuous g ∧ Surjective g := by
  classical
  obtain ⟨U, hUo, hUcnt, rfl⟩ := hAg
  have hcover : ∀ V : Set (ι → Bool), IsOpen V → (⋂₀ U) ⊆ V →
      ∃ (F : Finset ι) (W : Set (ι → Bool)),
        (∀ a b : ι → Bool, (∀ i ∈ F, a i = b i) → (a ∈ W ↔ b ∈ W)) ∧
        (⋂₀ U) ⊆ W ∧ W ⊆ V := by
    intro V hVo hsub
    have hcyl : ∀ a ∈ ⋂₀ U, ∃ F : Finset ι,
        {b : ι → Bool | ∀ i ∈ F, b i = a i} ⊆ V := by
      intro a ha
      have hnhd : V ∈ 𝓝 a := hVo.mem_nhds (hsub ha)
      rw [nhds_pi, Filter.mem_pi'] at hnhd
      rcases hnhd with ⟨F, t, ht, hFt⟩
      refine ⟨F, fun b hb ↦ hFt fun i hi ↦ ?_⟩
      rw [hb i hi]
      exact mem_of_mem_nhds (ht i)
    choose F hF using hcyl
    let C : (a : ⋂₀ U) → Set (ι → Bool) := fun a ↦
      {b : ι → Bool | ∀ i ∈ F a.val a.property, b i = a.val i}
    have hCopen : ∀ a : ⋂₀ U, IsOpen (C a) := by
      intro a
      have hEq : C a = ⋂ i ∈ F a.val a.property, (fun b : ι → Bool ↦ b i) ⁻¹' {a.val i} := by
        ext b; simp [C]
      rw [hEq]
      exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
    have hcov : (⋂₀ U) ⊆ ⋃ a : ⋂₀ U, C a := fun a ha ↦
      mem_iUnion.2 ⟨⟨a, ha⟩, fun _ _ ↦ rfl⟩
    obtain ⟨t, ht⟩ := hAc.isCompact.elim_finite_subcover C hCopen hcov
    refine ⟨t.biUnion fun a ↦ F a.val a.property, ⋃ a ∈ t, C a, ?_, ht, ?_⟩
    · intro a b hab
      simp only [mem_iUnion, C, mem_ofPred_eq]
      constructor
      · rintro ⟨c, hc, hac⟩
        exact ⟨c, hc, fun i hi ↦ by rw [← hab i (Finset.mem_biUnion.2 ⟨c, hc, hi⟩)]; exact hac i hi⟩
      · rintro ⟨c, hc, hbc⟩
        exact ⟨c, hc, fun i hi ↦ by rw [hab i (Finset.mem_biUnion.2 ⟨c, hc, hi⟩)]; exact hbc i hi⟩
    · exact iUnion₂_subset fun c _ ↦ hF c.val c.property
  have hpick : ∀ V : U, ∃ (F : Finset ι) (W : Set (ι → Bool)),
      (∀ a b : ι → Bool, (∀ i ∈ F, a i = b i) → (a ∈ W ↔ b ∈ W)) ∧
      (⋂₀ U) ⊆ W ∧ W ⊆ V.val :=
    fun V ↦ hcover V.val (hUo V.val V.property) (sInter_subset_of_mem V.property)
  choose F W hWdep hAW hWV using hpick
  let C : Set ι := ⋃ V : U, (F V : Set ι)
  have hCcnt : C.Countable := by
    have : Countable U := hUcnt.to_subtype
    exact countable_iUnion fun V ↦ (F V).countable_toSet
  have hAdep : ∀ a b : ι → Bool, (∀ i ∈ C, a i = b i) → (a ∈ ⋂₀ U ↔ b ∈ ⋂₀ U) := by
    intro a b hab
    constructor
    · intro ha
      refine mem_sInter.2 fun V hVU ↦ hWV ⟨V, hVU⟩ ?_
      refine (hWdep ⟨V, hVU⟩ a b fun i hi ↦ hab i (mem_iUnion.2 ⟨⟨V, hVU⟩, hi⟩)).1 ?_
      exact hAW ⟨V, hVU⟩ ha
    · intro hb
      refine mem_sInter.2 fun V hVU ↦ hWV ⟨V, hVU⟩ ?_
      refine (hWdep ⟨V, hVU⟩ a b fun i hi ↦ hab i (mem_iUnion.2 ⟨⟨V, hVU⟩, hi⟩)).2 ?_
      exact hAW ⟨V, hVU⟩ hb
  let projC : (ι → Bool) → (C → Bool) := fun a i ↦ a i.val
  have hprojC_cont : Continuous projC := continuous_pi fun i ↦ continuous_apply i.val
  let K : Set (C → Bool) := projC '' (⋂₀ U)
  have hKc : IsClosed K := (hAc.isCompact.image hprojC_cont).isClosed
  have hKne : Nonempty K := by
    obtain ⟨a, ha⟩ := hAne
    exact ⟨⟨projC a, a, ha, rfl⟩⟩
  have : Countable C := hCcnt.to_subtype
  have : SecondCountableTopology (C → Bool) := inferInstance
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  have : SecondCountableTopology K := inferInstance
  have : T2Space K := inferInstance
  have : RegularSpace K := inferInstance
  have : MetrizableSpace K := TopologicalSpace.metrizableSpace_of_t3_secondCountable K
  have hKdy : DyadicSpace K := compact_metrizable_dyadic
  rcases hKdy.out.2.2 with hKemp | ⟨μ, gK, hgK_cont, hgK_surj⟩
  · exact False.elim (hKemp.false (Classical.arbitrary K))
  let κ : Type u := μ ⊕ {i : ι // i ∉ C}
  let g : (κ → Bool) → (⋂₀ U) := fun z ↦
    ⟨fun i ↦ if hi : i ∈ C then (gK (fun m ↦ z (Sum.inl m))).val ⟨i, hi⟩
             else z (Sum.inr ⟨i, hi⟩), by
      obtain ⟨a, haA, haEq⟩ := (gK (fun m ↦ z (Sum.inl m))).property
      refine (hAdep a _ fun i hi ↦ ?_).1 haA
      simp only [hi, ↓reduceDIte, ← haEq]
      rfl⟩
  refine ⟨κ, g, ?_, ?_⟩
  · refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases hi : i ∈ C
    · simp only [hi, ↓reduceDIte]
      have h1 : Continuous (fun z : κ → Bool ↦ fun m : μ ↦ z (Sum.inl m)) :=
        continuous_pi fun m : μ ↦ continuous_apply (Sum.inl m : κ)
      exact (continuous_apply ⟨i, hi⟩).comp (continuous_subtypeVal.comp (hgK_cont.comp h1))
    · simp only [hi, ↓reduceDIte]
      exact continuous_apply (Sum.inr (⟨i, hi⟩ : {i : ι // i ∉ C}) : κ)
  · rintro ⟨a, haA⟩
    obtain ⟨w, hw⟩ := hgK_surj ⟨projC a, a, haA, rfl⟩
    refine ⟨fun s ↦ match s with | Sum.inl m => w m | Sum.inr j => a j.val, Subtype.ext ?_⟩
    funext i
    dsimp only [g]
    by_cases hi : i ∈ C
    · simp only [hi, ↓reduceDIte, hw]
      rfl
    · simp only [hi, ↓reduceDIte]

/-- Every closed `G_δ` subspace of a dyadic compactum is dyadic. -/
theorem dyadicSpace_of_isClosed_isGδ {X : Type u} [TopologicalSpace X] [hX : DyadicSpace X]
    {S : Set X} (hSc : IsClosed S) (hSg : IsGδ S) : DyadicSpace S := by
  have : CompactSpace X := hX.out.1
  have : T2Space X := hX.out.2.1
  have hSK : CompactSpace S := isCompact_iff_compactSpace.1 hSc.isCompact
  have hST2 : T2Space S := inferInstance
  by_cases hSne : S.Nonempty
  · rcases hX.out.2.2 with hXemp | ⟨ι, f, hf_cont, hf_surj⟩
    · obtain ⟨x, _⟩ := hSne
      exact False.elim (hXemp.false x)
    · have hAc : IsClosed (f ⁻¹' S) := hSc.preimage hf_cont
      have hAg : IsGδ (f ⁻¹' S) := hSg.preimage hf_cont
      have hAne : (f ⁻¹' S).Nonempty := by
        obtain ⟨x, hxS⟩ := hSne
        obtain ⟨a, rfl⟩ := hf_surj x
        exact ⟨a, hxS⟩
      obtain ⟨κ, g, hg_cont, hg_surj⟩ :=
        exists_cantor_surjection_of_closed_isGδ_cantorCube hAc hAg hAne
      let h : (κ → Bool) → S := fun z ↦ ⟨f (g z).val, (g z).property⟩
      refine ⟨hSK, hST2, Or.inr ⟨κ, h, ?_, ?_⟩⟩
      · exact Continuous.subtype_mk (hf_cont.comp (continuous_subtypeVal.comp hg_cont)) _
      · rintro ⟨x, hxS⟩
        obtain ⟨a, rfl⟩ := hf_surj x
        obtain ⟨z, hz⟩ := hg_surj ⟨a, hxS⟩
        refine ⟨z, Subtype.ext ?_⟩
        exact congrArg (fun p : f ⁻¹' S ↦ f p.val) hz
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨hSK, hST2, Or.inl ?_⟩
    exact ⟨fun s ↦ by subst hSne; exact s.property⟩

/-- Reflection of dyadicity from the uniform-height cone: if `UniformCone X` is dyadic, then `X`
is dyadic. -/
theorem dyadic_of_uniformCone_dyadic {X : Type u} [TopologicalSpace X]
    [hC : DyadicSpace (UniformCone X)] : DyadicSpace X := by
  have hS_eq : range (UniformCone.base : X → UniformCone X) =
      UniformCone.height ⁻¹' {(1 : ℝ)} := UniformCone.range_base
  have hSc : IsClosed (range (UniformCone.base : X → UniformCone X)) :=
    UniformCone.isClosedEmbedding_base.isClosed_range
  have hSg : IsGδ (range (UniformCone.base : X → UniformCone X)) := by
    rw [hS_eq]
    have h1 : ({(1 : ℝ)} : Set ℝ) =
        ⋂ n : ℕ, Ioo (1 - 1 / ((n : ℝ) + 1)) (1 + 1 / ((n : ℝ) + 1)) := by
      ext r
      simp only [mem_singleton_iff, mem_iInter, mem_Ioo]
      constructor
      · rintro rfl n
        have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact ⟨by linarith, by linarith⟩
      · intro hr
        by_contra hne
        have hpos : 0 < |r - 1| := abs_pos.2 (sub_ne_zero.2 hne)
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        have hnr := hr n
        have habs : |r - 1| < 1 / ((n : ℝ) + 1) :=
          abs_lt.2 ⟨by linarith [hnr.1], by linarith [hnr.2]⟩
        exact hn.not_gt habs
    rw [h1, preimage_iInter]
    exact IsGδ.iInter fun n ↦ (isOpen_Ioo.preimage UniformCone.continuous_height).isGδ
  have hSdy : DyadicSpace (range (UniformCone.base : X → UniformCone X)) :=
    dyadicSpace_of_isClosed_isGδ hSc hSg
  exact (Homeomorph.dyadicSpace_iff
    UniformCone.isClosedEmbedding_base.isEmbedding.toHomeomorph).2 hSdy

end DyadicReflection

/-! ## Part 2: Non-orderability of products with countable infinite compacta -/

section ProductNotLinearlyOrderable

/-- In a linearly ordered topological space, every open neighborhood of a point contains an open
order-convex neighborhood that is a finite intersection of open rays. -/
private theorem exists_open_ordConnected_subset {K : Type*} [tK : TopologicalSpace K]
    [LinearOrder K] [OrderTopology K] {U : Set K} (hU : IsOpen U) {y : K} (hy : y ∈ U) :
    ∃ (A B : Finset K),
      (∀ a ∈ A, a < y) ∧ (∀ b ∈ B, y < b) ∧
      ((⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)) ⊆ U := by
  classical
  have hgen : TopologicalSpace.GenerateOpen
      {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} U := by
    have ht : tK = TopologicalSpace.generateFrom {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} :=
      OrderTopology.topology_eq_generate_intervals
    rw [ht] at hU
    exact hU
  have hmain : ∀ V : Set K,
      TopologicalSpace.GenerateOpen {s : Set K | ∃ a, s = Ioi a ∨ s = Iio a} V →
      ∀ z ∈ V, ∃ (A B : Finset K),
        (∀ a ∈ A, a < z) ∧ (∀ b ∈ B, z < b) ∧
        ((⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)) ⊆ V := by
    intro V hV
    induction hV with
    | basic s hs =>
      intro z hz
      rcases hs with ⟨a, rfl | rfl⟩
      · refine ⟨{a}, ∅, ?_, ?_, ?_⟩
        · intro a' ha'; simpa [Finset.mem_singleton.1 ha'] using hz
        · intro b hb; exact False.elim (Finset.notMem_empty b hb)
        · intro w hw; exact (mem_iInter₂.1 hw.1) a (Finset.mem_singleton_self a)
      · refine ⟨∅, {a}, ?_, ?_, ?_⟩
        · intro a' ha'; exact False.elim (Finset.notMem_empty a' ha')
        · intro b hb; simpa [Finset.mem_singleton.1 hb] using hz
        · intro w hw; exact (mem_iInter₂.1 hw.2) a (Finset.mem_singleton_self a)
    | univ =>
      intro z _
      exact ⟨∅, ∅, fun _ h ↦ False.elim (Finset.notMem_empty _ h),
        fun _ h ↦ False.elim (Finset.notMem_empty _ h), fun _ _ ↦ trivial⟩
    | inter s t _ _ ihs iht =>
      intro z hz
      obtain ⟨A₁, B₁, hA₁, hB₁, hsub₁⟩ := ihs z hz.1
      obtain ⟨A₂, B₂, hA₂, hB₂, hsub₂⟩ := iht z hz.2
      refine ⟨A₁ ∪ A₂, B₁ ∪ B₂, ?_, ?_, ?_⟩
      · intro a ha
        rcases Finset.mem_union.1 ha with h | h
        · exact hA₁ a h
        · exact hA₂ a h
      · intro b hb
        rcases Finset.mem_union.1 hb with h | h
        · exact hB₁ b h
        · exact hB₂ b h
      · intro w hw
        refine ⟨hsub₁ ⟨mem_iInter₂.2 fun a ha ↦
            (mem_iInter₂.1 hw.1) a (Finset.mem_union_left _ ha),
          mem_iInter₂.2 fun b hb ↦ (mem_iInter₂.1 hw.2) b (Finset.mem_union_left _ hb)⟩,
          hsub₂ ⟨mem_iInter₂.2 fun a ha ↦ (mem_iInter₂.1 hw.1) a (Finset.mem_union_right _ ha),
          mem_iInter₂.2 fun b hb ↦ (mem_iInter₂.1 hw.2) b (Finset.mem_union_right _ hb)⟩⟩
    | sUnion S _ ih =>
      intro z hz
      rcases mem_sUnion.1 hz with ⟨s, hsS, hzs⟩
      obtain ⟨A, B, hA, hB, hsub⟩ := ih s hsS z hzs
      exact ⟨A, B, hA, hB, hsub.trans (subset_sUnion_of_mem hsS)⟩
  exact hmain U hgen y hy

/-- In a compact linearly ordered topological space, every clopen set is a finite union of
pairwise disjoint order-convex clopen sets. -/
private theorem exists_finite_ordConnected_clopen_partition {K : Type*} [TopologicalSpace K]
    [LinearOrder K] [OrderTopology K] [CompactSpace K] {U : Set K} (hU : IsClopen U) :
    ∃ (n : ℕ) (I : Fin n → Set K),
      (∀ j, IsClopen (I j)) ∧
      (∀ j, (I j).OrdConnected) ∧
      (∀ j₁ j₂, j₁ ≠ j₂ → Disjoint (I j₁) (I j₂)) ∧
      U = ⋃ j, I j := by
  classical
  let Rel : K → K → Prop := fun x y ↦ Icc (min x y) (max x y) ⊆ U
  have hRel_refl : ∀ x ∈ U, Rel x x := fun x hx y hy ↦ by
    have : y = x := le_antisymm (by simpa using hy.2) (by simpa using hy.1)
    exact this ▸ hx
  have hRel_symm : ∀ {x y : K}, Rel x y → Rel y x := fun h ↦ by
    simpa only [Rel, min_comm, max_comm] using h
  have hRel_trans : ∀ {x y z : K}, Rel x y → Rel y z → Rel x z := by
    intro x y z hxy hyz w hw
    rcases le_total w y with hwy | hyw
    · rcases min_le_iff.1 hw.1 with hxw | hzw
      · exact hxy ⟨le_trans (min_le_left x y) hxw, le_trans hwy (le_max_right x y)⟩
      · exact hyz ⟨le_trans (min_le_right y z) hzw, le_trans hwy (le_max_left y z)⟩
    · rcases le_max_iff.1 hw.2 with hwx | hwz
      · exact hxy ⟨le_trans (min_le_right x y) hyw, le_trans hwx (le_max_left x y)⟩
      · exact hyz ⟨le_trans (min_le_left y z) hyw, le_trans hwz (le_max_right y z)⟩
  let cls : K → Set K := fun x ↦ {y : K | Rel x y}
  have hcls_sub : ∀ x ∈ U, cls x ⊆ U := fun x hx y hy ↦
    hy ⟨min_le_right x y, le_max_right x y⟩
  have hcls_open : ∀ x ∈ U, IsOpen (cls x) := by
    intro x hx
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyU : y ∈ U := hcls_sub x hx hy
    obtain ⟨A, B, hA, hB, hABU⟩ := exists_open_ordConnected_subset hU.2 hyU
    let V : Set K := (⋂ a ∈ A, Ioi a) ∩ (⋂ b ∈ B, Iio b)
    have hVo : IsOpen V :=
      (isOpen_biInter_finset fun a _ ↦ isOpen_Ioi).inter
        (isOpen_biInter_finset fun b _ ↦ isOpen_Iio)
    have hyV : y ∈ V := ⟨mem_iInter₂.2 hA, mem_iInter₂.2 hB⟩
    have hVconv : V.OrdConnected :=
      (ordConnected_biInter fun _ _ ↦ ordConnected_Ioi).inter
        (ordConnected_biInter fun _ _ ↦ ordConnected_Iio)
    refine Filter.mem_of_superset (hVo.mem_nhds hyV) fun z hz ↦ ?_
    refine hRel_trans hy fun w hw ↦ hABU ?_
    rcases le_total y z with hyz | hzy
    · rw [min_eq_left hyz, max_eq_right hyz] at hw
      exact hVconv.out hyV hz hw
    · rw [min_eq_right hzy, max_eq_left hzy] at hw
      exact hVconv.out hz hyV hw
  have hcls_conv : ∀ x, (cls x).OrdConnected := fun x ↦ ⟨fun y hy z hz w hw ↦ by
    have hyz : Rel y z := hRel_trans (hRel_symm hy) hz
    have hwy : Rel y w := fun u hu ↦ by
      have hmin : min y z ≤ min y w := le_min (min_le_left y z) (le_trans (min_le_left y z) hw.1)
      have hmax : max y w ≤ max y z := max_le (le_max_left y z) (le_trans hw.2 (le_max_right y z))
      exact hyz ⟨le_trans hmin hu.1, le_trans hu.2 hmax⟩
    exact hRel_trans hy hwy⟩
  have hcov : U ⊆ ⋃ x : U, cls x.val := fun x hx ↦
    mem_iUnion.2 ⟨⟨x, hx⟩, hRel_refl x hx⟩
  obtain ⟨t, ht⟩ := hU.1.isCompact.elim_finite_subcover (fun x : U ↦ cls x.val)
    (fun x ↦ hcls_open x.val x.property) hcov
  -- Deduplicate the finite set of distinct equivalence classes `{cls x.val | x ∈ t}`.
  let S : Finset (Set K) := t.image (fun x : U ↦ cls x.val)
  let e : Fin S.card ≃ S := S.equivFin.symm
  refine ⟨S.card, fun j ↦ (e j).val, ?_, ?_, ?_, ?_⟩
  · intro j
    obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
    have hej : (e j).val = cls x.val := hxEq.symm
    have hOpen : IsOpen (e j).val := hej ▸ hcls_open x.val x.property
    have hClosed : IsClosed (e j).val := by
      have hCompl : (e j).val = U \ ⋃ k ∈ (Finset.univ.erase j), (e k).val := by
        ext z
        simp only [Set.mem_sdiff, mem_iUnion, Finset.mem_erase, Finset.mem_univ, and_true,
          not_exists]
        constructor
        · intro hz
          have hxz : Rel x.val z := by rw [hej] at hz; exact hz
          refine ⟨hcls_sub x.val x.property hxz, fun k hkj hzk ↦ ?_⟩
          obtain ⟨y, _, hyEq⟩ := Finset.mem_image.1 (e k).property
          have hek : (e k).val = cls y.val := hyEq.symm
          have hyz : Rel y.val z := by rw [hek] at hzk; exact hzk
          have hEq : cls x.val = cls y.val := by
            ext w
            exact ⟨fun hxw ↦ hRel_trans hyz (hRel_trans (hRel_symm hxz) hxw),
              fun hyw ↦ hRel_trans hxz (hRel_trans (hRel_symm hyz) hyw)⟩
          exact hkj (e.injective (Subtype.ext (by rw [hek, hej, hEq])))
        · rintro ⟨hzU, hnot⟩
          obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
          have hmemS : cls y.val ∈ S := Finset.mem_image.2 ⟨y, hyt, rfl⟩
          let k : Fin S.card := e.symm ⟨cls y.val, hmemS⟩
          have hkEq : (e k).val = cls y.val := congrArg Subtype.val (e.apply_symm_apply _)
          by_cases hkj : k = j
          · rw [← hkj, hkEq]; exact hzy
          · exact False.elim (hnot k hkj (by rw [hkEq]; exact hzy))
      rw [hCompl]
      refine hU.1.sdiff (isOpen_biUnion fun k _ ↦ ?_)
      obtain ⟨y, _, hyEq⟩ := Finset.mem_image.1 (e k).property
      have hek : (e k).val = cls y.val := hyEq.symm
      rw [hek]
      exact hcls_open y.val y.property
    exact ⟨hClosed, hOpen⟩
  · intro j
    obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
    have hej : (e j : Set K) = cls x.val := hxEq.symm
    change (e j : Set K).OrdConnected
    rw [hej]
    exact hcls_conv x.val
  · intro j₁ j₂ hne
    rw [disjoint_left]
    intro z hz₁ hz₂
    obtain ⟨x₁, _, hx₁⟩ := Finset.mem_image.1 (e j₁).property
    obtain ⟨x₂, _, hx₂⟩ := Finset.mem_image.1 (e j₂).property
    have he1 : (e j₁ : Set K) = cls x₁.val := hx₁.symm
    have he2 : (e j₂ : Set K) = cls x₂.val := hx₂.symm
    have h1 : Rel x₁.val z := by change z ∈ (e j₁ : Set K) at hz₁; rw [he1] at hz₁; exact hz₁
    have h2 : Rel x₂.val z := by change z ∈ (e j₂ : Set K) at hz₂; rw [he2] at hz₂; exact hz₂
    have hEq : cls x₁.val = cls x₂.val := by
      ext w
      exact ⟨fun hw ↦ hRel_trans h2 (hRel_trans (hRel_symm h1) hw),
        fun hw ↦ hRel_trans h1 (hRel_trans (hRel_symm h2) hw)⟩
    exact hne (e.injective (Subtype.ext (by rw [he1, he2, hEq])))
  · apply Subset.antisymm
    · intro z hzU
      obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
      have hmemS : cls y.val ∈ S := Finset.mem_image.2 ⟨y, hyt, rfl⟩
      refine mem_iUnion.2 ⟨e.symm ⟨cls y.val, hmemS⟩, ?_⟩
      simpa only [Equiv.apply_symm_apply] using hzy
    · refine iUnion_subset fun j ↦ ?_
      obtain ⟨x, _, hxEq⟩ := Finset.mem_image.1 (e j).property
      have hej : (e j).val = cls x.val := hxEq.symm
      rw [hej]
      exact hcls_sub x.val x.property

/-- A clopen subset of a compact LOTS separates only finitely many jump pairs `a ⋖ b`. -/
private theorem finite_jumps_separated_by_clopen {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [CompactSpace X] {C : Set X} (hC : IsClopen C) :
    ({p : X × X | p.1 ⋖ p.2 ∧ ((p.1 ∈ C ∧ p.2 ∉ C) ∨ (p.1 ∉ C ∧ p.2 ∈ C))}).Finite := by
  obtain ⟨n, I, hIclop, hIconv, _, hCeq⟩ := exists_finite_ordConnected_clopen_partition hC
  have hleft : ({p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ C ∧ p.2 ∉ C}).Finite := by
    have hsub : {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ C ∧ p.2 ∉ C} ⊆
        ⋃ j : Fin n, {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∈ I j ∧ p.2 ∉ I j} := by
      rintro ⟨a, b⟩ ⟨hab, haC, hbC⟩
      rw [hCeq] at haC hbC
      obtain ⟨j, haj⟩ := mem_iUnion.1 haC
      exact mem_iUnion.2 ⟨j, hab, haj, fun hbj ↦ hbC (mem_iUnion.2 ⟨j, hbj⟩)⟩
    refine (Set.finite_iUnion fun j : Fin n ↦ ?_).subset hsub
    refine Set.Subsingleton.finite fun p₁ hp₁ p₂ hp₂ ↦ ?_
    have hmax : ∀ {p : X × X}, p.1 ⋖ p.2 → p.1 ∈ I j → p.2 ∉ I j → ∀ x ∈ I j, x ≤ p.1 := by
      intro p hcov hp1 hp2 x hx
      by_contra hlt
      push Not at hlt
      have hle : p.2 ≤ x := by
        rcases le_or_gt p.2 x with h | h
        · exact h
        · exact False.elim (hcov.2 hlt h)
      exact hp2 ((hIconv j).out hp1 hx ⟨hcov.1.le, hle⟩)
    have h1 : p₁.1 = p₂.1 :=
      le_antisymm (hmax hp₂.1 hp₂.2.1 hp₂.2.2 p₁.1 hp₁.2.1)
        (hmax hp₁.1 hp₁.2.1 hp₁.2.2 p₂.1 hp₂.2.1)
    have h2 : p₁.2 = p₂.2 := by
      have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
      have hcov₂ : p₁.1 ⋖ p₂.2 := h1 ▸ hp₂.1
      rcases lt_trichotomy p₁.2 p₂.2 with hlt | heq | hgt
      · exact False.elim (hcov₂.2 hcov₁.1 hlt)
      · exact heq
      · exact False.elim (hcov₁.2 hcov₂.1 hgt)
    exact Prod.ext h1 h2
  have hright : ({p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ C ∧ p.2 ∈ C}).Finite := by
    have hsub : {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ C ∧ p.2 ∈ C} ⊆
        ⋃ j : Fin n, {p : X × X | p.1 ⋖ p.2 ∧ p.1 ∉ I j ∧ p.2 ∈ I j} := by
      rintro ⟨a, b⟩ ⟨hab, haC, hbC⟩
      rw [hCeq] at haC hbC
      obtain ⟨j, hbj⟩ := mem_iUnion.1 hbC
      exact mem_iUnion.2 ⟨j, hab, fun haj ↦ haC (mem_iUnion.2 ⟨j, haj⟩), hbj⟩
    refine (Set.finite_iUnion fun j : Fin n ↦ ?_).subset hsub
    refine Set.Subsingleton.finite fun p₁ hp₁ p₂ hp₂ ↦ ?_
    have hmin : ∀ {p : X × X}, p.1 ⋖ p.2 → p.1 ∉ I j → p.2 ∈ I j → ∀ x ∈ I j, p.2 ≤ x := by
      intro p hcov hp1 hp2 x hx
      by_contra hlt
      push Not at hlt
      have hle : x ≤ p.1 := by
        rcases le_or_gt x p.1 with h | h
        · exact h
        · exact False.elim (hcov.2 h hlt)
      exact hp1 ((hIconv j).out hx hp2 ⟨hle, hcov.1.le⟩)
    have h2 : p₁.2 = p₂.2 :=
      le_antisymm (hmin hp₁.1 hp₁.2.1 hp₁.2.2 p₂.2 hp₂.2.2)
        (hmin hp₂.1 hp₂.2.1 hp₂.2.2 p₁.2 hp₁.2.2)
    have h1 : p₁.1 = p₂.1 := by
      have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
      have hcov₂ : p₂.1 ⋖ p₁.2 := h2 ▸ hp₂.1
      rcases lt_trichotomy p₁.1 p₂.1 with hlt | heq | hgt
      · exact False.elim (hcov₁.2 hlt hcov₂.1)
      · exact heq
      · exact False.elim (hcov₂.2 hgt hcov₁.1)
    exact Prod.ext h1 h2
  refine (hleft.union hright).subset ?_
  rintro p ⟨hcov, h1 | h2⟩
  · exact Or.inl ⟨hcov, h1⟩
  · exact Or.inr ⟨hcov, h2⟩

/-- Every compact Hausdorff separable non-metrizable linearly orderable space has uncountably
many adjacent jump pairs `a ⋖ b` with neither `a` nor `b` isolated. -/
private theorem uncountable_nonisolated_jumps_of_separable_not_metrizable {X : Type u}
    [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [CompactSpace X]
    [SeparableSpace X] (hnm : ¬MetrizableSpace X) :
    ¬({p : X × X | p.1 ⋖ p.2 ∧ ¬IsOpen ({p.1} : Set X) ∧ ¬IsOpen ({p.2} : Set X)}).Countable := by
  classical
  -- Step 1: Isolated points of a separable space form a countable set.
  have hiso_cnt : ({x : X | IsOpen ({x} : Set X)}).Countable := by
    have hccc := countableChainCondition_of_separableSpace (X := X)
    let S : Set (Set X) := (fun x ↦ ({x} : Set X)) '' {x : X | IsOpen ({x} : Set X)}
    have hScnt : S.Countable := by
      refine hccc S ?_ ?_
      · rintro _ ⟨x, hx, rfl⟩
        exact ⟨hx, singleton_nonempty x⟩
      · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.2 fun hxy ↦ hne (congrArg singleton hxy)
    have : Countable S := hScnt.to_subtype
    have hinj : Injective (fun x : {x : X | IsOpen ({x} : Set X)} ↦
        (⟨{x.val}, ⟨x.val, x.property, rfl⟩⟩ : S)) := fun a b h ↦
      Subtype.ext (singleton_injective (congrArg Subtype.val h))
    exact Set.countable_coe_iff.1 hinj.countable
  -- Step 2: All jump pairs `a ⋖ b` form an uncountable set (else `X` is second countable).
  have hjumps_unc : ¬({p : X × X | p.1 ⋖ p.2}).Countable := by
    intro hJcnt
    obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense X
    let J : Set (X × X) := {p : X × X | p.1 ⋖ p.2}
    let E : Set X := D ∪ (Prod.fst '' J) ∪ (Prod.snd '' J)
    have hEcnt : E.Countable := (hDcnt.union (hJcnt.image Prod.fst)).union (hJcnt.image Prod.snd)
    let B : Set (Set X) :=
      ((fun p : X × X ↦ Ioo p.1 p.2) '' (E ×ˢ E)) ∪
      ((fun a : X ↦ Ioi a) '' E) ∪
      ((fun b : X ↦ Iio b) '' E) ∪
      {Set.univ}
    have hBcnt : B.Countable :=
      (((hEcnt.prod hEcnt).image _).union (hEcnt.image _)).union (hEcnt.image _)
        |>.union (countable_singleton _)
    have hBbasis : IsTopologicalBasis B := by
      refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
      · intro s hs
        rcases hs with ((⟨_, _, rfl⟩ | ⟨_, _, rfl⟩) | ⟨_, _, rfl⟩) | rfl
        · exact isOpen_Ioo
        · exact isOpen_Ioi
        · exact isOpen_Iio
        · exact isOpen_univ
      · intro x U hxU hUo
        obtain ⟨A, Bfin, hA, hBfin, hABU⟩ := exists_open_ordConnected_subset hUo hxU
        have hleft : A.Nonempty → ∃ u ∈ E, u < x ∧ ∀ a ∈ A, a ≤ u := by
          intro hAne
          let a₀ := A.max' hAne
          have ha₀A : a₀ ∈ A := Finset.max'_mem A hAne
          have ha₀x : a₀ < x := hA a₀ ha₀A
          by_cases hgap : (Ioo a₀ x).Nonempty
          · obtain ⟨u, huIoo, huD⟩ := hDdense.inter_open_nonempty _ isOpen_Ioo hgap
            exact ⟨u, Or.inl (Or.inl huD), huIoo.2,
              fun a ha ↦ le_trans (Finset.le_max' A a ha) huIoo.1.le⟩
          · rw [not_nonempty_iff_eq_empty] at hgap
            have hcov : a₀ ⋖ x := ⟨ha₀x, fun c hac hcx ↦ by
              have : c ∈ Ioo a₀ x := ⟨hac, hcx⟩
              rw [hgap] at this
              exact this⟩
            exact ⟨a₀, Or.inl (Or.inr ⟨(a₀, x), hcov, rfl⟩), ha₀x,
              fun a ha ↦ Finset.le_max' A a ha⟩
        have hright : Bfin.Nonempty → ∃ v ∈ E, x < v ∧ ∀ b ∈ Bfin, v ≤ b := by
          intro hBne
          let b₀ := Bfin.min' hBne
          have hb₀B : b₀ ∈ Bfin := Finset.min'_mem Bfin hBne
          have hxb₀ : x < b₀ := hBfin b₀ hb₀B
          by_cases hgap : (Ioo x b₀).Nonempty
          · obtain ⟨v, hvIoo, hvD⟩ := hDdense.inter_open_nonempty _ isOpen_Ioo hgap
            exact ⟨v, Or.inl (Or.inl hvD), hvIoo.1,
              fun b hb ↦ le_trans hvIoo.2.le (Finset.min'_le Bfin b hb)⟩
          · rw [not_nonempty_iff_eq_empty] at hgap
            have hcov : x ⋖ b₀ := ⟨hxb₀, fun c hxc hcb ↦ by
              have : c ∈ Ioo x b₀ := ⟨hxc, hcb⟩
              rw [hgap] at this
              exact this⟩
            exact ⟨b₀, Or.inr ⟨(x, b₀), hcov, rfl⟩, hxb₀,
              fun b hb ↦ Finset.min'_le Bfin b hb⟩
        by_cases hAne : A.Nonempty <;> by_cases hBne : Bfin.Nonempty
        · obtain ⟨u, huE, hux, huA⟩ := hleft hAne
          obtain ⟨v, hvE, hxv, hvB⟩ := hright hBne
          refine ⟨Ioo u v, Or.inl (Or.inl (Or.inl ⟨(u, v), ⟨huE, hvE⟩, rfl⟩)), ⟨hux, hxv⟩, ?_⟩
          intro z hz
          exact hABU ⟨mem_iInter₂.2 fun a ha ↦ lt_of_le_of_lt (huA a ha) hz.1,
            mem_iInter₂.2 fun b hb ↦ lt_of_lt_of_le hz.2 (hvB b hb)⟩
        · obtain ⟨u, huE, hux, huA⟩ := hleft hAne
          rw [Finset.not_nonempty_iff_eq_empty] at hBne
          refine ⟨Ioi u, Or.inl (Or.inl (Or.inr ⟨u, huE, rfl⟩)), hux, ?_⟩
          intro z hz
          refine hABU ⟨mem_iInter₂.2 fun a ha ↦ lt_of_le_of_lt (huA a ha) hz, ?_⟩
          simp [hBne]
        · rw [Finset.not_nonempty_iff_eq_empty] at hAne
          obtain ⟨v, hvE, hxv, hvB⟩ := hright hBne
          refine ⟨Iio v, Or.inl (Or.inr ⟨v, hvE, rfl⟩), hxv, ?_⟩
          intro z hz
          refine hABU ⟨?_, mem_iInter₂.2 fun b hb ↦ lt_of_lt_of_le hz (hvB b hb)⟩
          simp [hAne]
        · rw [Finset.not_nonempty_iff_eq_empty] at hAne hBne
          refine ⟨Set.univ, Or.inr rfl, trivial, fun z _ ↦ hABU ?_⟩
          simp [hAne, hBne]
    have : SecondCountableTopology X := ⟨⟨B, hBcnt, hBbasis.eq_generateFrom⟩⟩
    exact hnm (TopologicalSpace.metrizableSpace_of_t3_secondCountable X)
  -- Step 3: Removing jumps with an isolated endpoint removes only countably many jumps.
  intro hgood_cnt
  have hbad1 : ({p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.1} : Set X)}).Countable := by
    have : Countable {x : X | IsOpen ({x} : Set X)} := hiso_cnt.to_subtype
    have hinj : Injective (fun p : {p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.1} : Set X)} ↦
        (⟨p.val.1, p.property.2⟩ : {x : X | IsOpen ({x} : Set X)})) := by
      intro p₁ p₂ h1'
      have h1 : p₁.val.1 = p₂.val.1 := congrArg Subtype.val h1'
      have hcov₁ : p₁.val.1 ⋖ p₁.val.2 := p₁.property.1
      have hcov₂ : p₁.val.1 ⋖ p₂.val.2 := h1 ▸ p₂.property.1
      have h2 : p₁.val.2 = p₂.val.2 := by
        rcases lt_trichotomy p₁.val.2 p₂.val.2 with hlt | heq | hgt
        · exact False.elim (hcov₂.2 hcov₁.1 hlt)
        · exact heq
        · exact False.elim (hcov₁.2 hcov₂.1 hgt)
      exact Subtype.ext (Prod.ext h1 h2)
    exact Set.countable_coe_iff.1 hinj.countable
  have hbad2 : ({p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.2} : Set X)}).Countable := by
    have : Countable {x : X | IsOpen ({x} : Set X)} := hiso_cnt.to_subtype
    have hinj : Injective (fun p : {p : X × X | p.1 ⋖ p.2 ∧ IsOpen ({p.2} : Set X)} ↦
        (⟨p.val.2, p.property.2⟩ : {x : X | IsOpen ({x} : Set X)})) := by
      intro p₁ p₂ h2'
      have h2 : p₁.val.2 = p₂.val.2 := congrArg Subtype.val h2'
      have hcov₁ : p₁.val.1 ⋖ p₁.val.2 := p₁.property.1
      have hcov₂ : p₂.val.1 ⋖ p₁.val.2 := h2 ▸ p₂.property.1
      have h1 : p₁.val.1 = p₂.val.1 := by
        rcases lt_trichotomy p₁.val.1 p₂.val.1 with hlt | heq | hgt
        · exact False.elim (hcov₁.2 hlt hcov₂.1)
        · exact heq
        · exact False.elim (hcov₂.2 hgt hcov₁.1)
      exact Subtype.ext (Prod.ext h1 h2)
    exact Set.countable_coe_iff.1 hinj.countable
  apply hjumps_unc
  refine ((hgood_cnt.union hbad1).union hbad2).mono ?_
  intro p hp
  by_cases h1 : IsOpen ({p.1} : Set X)
  · exact Or.inl (Or.inr ⟨hp, h1⟩)
  · by_cases h2 : IsOpen ({p.2} : Set X)
    · exact Or.inr ⟨hp, h2⟩
    · exact Or.inl (Or.inl ⟨hp, h1, h2⟩)

/-- Every compact Hausdorff countable space has a decreasing countable open neighborhood base
inside any given open neighborhood of a point. -/
private theorem exists_countable_nhds_basis_of_compact_t2_countable {Y : Type v}
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Countable Y]
    {y₀ : Y} {W : Set Y} (hWo : IsOpen W) (hy₀W : y₀ ∈ W) :
    ∃ U : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, y₀ ∈ U n) ∧
      (∀ n, U n ⊆ W) ∧ (∀ n, U (n + 1) ⊆ U n) ∧ (∀ V ∈ 𝓝 y₀, ∃ n, U n ⊆ V) := by
  classical
  have : Nonempty Y := ⟨y₀⟩
  obtain ⟨e, he⟩ := exists_surjective_nat Y
  have hsep : ∀ n : ℕ, ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧ (e n ≠ y₀ → e n ∉ closure V) := by
    intro n
    by_cases hne : e n = y₀
    · exact ⟨W, hWo, hy₀W, fun h ↦ False.elim (h hne)⟩
    · obtain ⟨U₁, U₂, hU₁o, hU₂o, hy₀U₁, heU₂, hdisj⟩ := t2_separation (Ne.symm hne)
      refine ⟨U₁, hU₁o, hy₀U₁, fun _ hcl ↦ ?_⟩
      obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.1 hcl U₂ hU₂o heU₂
      exact (disjoint_left.1 hdisj) hz2 hz1
  choose V hVo hy₀V hVsep using hsep
  let U : ℕ → Set Y := fun n ↦ W ∩ ⋂ k ≤ n, V k
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
    have hEq : (⋂ k ≤ n, V k) = ⋂ k ∈ Finset.range (n + 1), V k := by ext z; simp
    exact hWo.inter (hEq ▸ isOpen_biInter_finset fun k _ ↦ hVo k)
  have hy₀U : ∀ n, y₀ ∈ U n := fun n ↦ ⟨hy₀W, mem_iInter₂.2 fun k _ ↦ hy₀V k⟩
  have hUanti : ∀ n, U (n + 1) ⊆ U n := fun n z hz ↦
    ⟨hz.1, mem_iInter₂.2 fun k hk ↦ (mem_iInter₂.1 hz.2) k (Nat.le_succ_of_le hk)⟩
  have hmono : ∀ a b, a ≤ b → U b ⊆ U a := fun a b hab ↦ by
    induction hab with
    | refl => exact Subset.rfl
    | step _ ih => exact (hUanti _).trans ih
  have hinter : (⋂ n : ℕ, closure (U n)) = {y₀} := by
    apply Subset.antisymm
    · intro z hz
      rw [mem_singleton_iff]
      by_contra hne
      obtain ⟨n, rfl⟩ := he z
      have hzn : e n ∈ closure (U n) := mem_iInter.1 hz n
      have hsub : U n ⊆ V n := fun x hx ↦ (mem_iInter₂.1 hx.2) n le_rfl
      exact hVsep n hne (closure_mono hsub hzn)
    · exact singleton_subset_iff.2 (mem_iInter.2 fun n ↦ subset_closure (hy₀U n))
  refine ⟨U, hUo, hy₀U, fun n ↦ inter_subset_left, hUanti, fun N hN ↦ ?_⟩
  obtain ⟨O, hON, hOo, hy₀O⟩ := mem_nhds_iff.1 hN
  have hcov : (⋂ n : ℕ, closure (U n)) ⊆ O := by rw [hinter]; exact singleton_subset_iff.2 hy₀O
  have hKsub : ∀ n : ℕ, IsClosed (closure (U n) \ O) := fun n ↦ isClosed_closure.sdiff hOo
  have hemp : (⋂ n : ℕ, closure (U n) \ O) = ∅ := by
    ext z
    simp only [mem_iInter, Set.mem_sdiff, mem_empty_iff_false, iff_false]
    intro hz
    exact (hz 0).2 (hcov (mem_iInter.2 fun n ↦ (hz n).1))
  by_contra hnone
  push Not at hnone
  have hfip : ∀ F : Finset ℕ, (⋂ n ∈ F, closure (U n) \ O).Nonempty := by
    intro F
    let m := F.sup id
    have hnot : ¬U m ⊆ N := hnone m
    rw [not_subset] at hnot
    obtain ⟨z, hzUm, hzN⟩ := hnot
    refine ⟨z, mem_iInter₂.2 fun n hnF ↦ ⟨subset_closure ?_, fun hzO ↦ hzN (hON hzO)⟩⟩
    exact hmono n m (Finset.le_sup (f := id) hnF) hzUm
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun n ↦ closure (U n) \ O)
    (fun n₁ n₂ ↦ ⟨max n₁ n₂,
      fun z hz ↦ ⟨closure_mono (hmono n₁ (max n₁ n₂) (le_max_left _ _)) hz.1, hz.2⟩,
      fun z hz ↦ ⟨closure_mono (hmono n₂ (max n₁ n₂) (le_max_right _ _)) hz.1, hz.2⟩⟩)
    (fun n ↦ by simpa using hfip {n}) (fun n ↦ (hKsub n).isCompact) hKsub
  rw [hemp] at hz
  exact hz

/-- Every compact Hausdorff countable infinite space contains a sequence of distinct isolated
points converging to a non-isolated limit point. -/
private theorem exists_isolated_seq_tendsto_of_compact_t2_countable_infinite {Y : Type v}
    [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Countable Y] (hinf : ¬Finite Y) :
    ∃ (y : ℕ → Y) (y₀ : Y),
      Injective y ∧ (∀ n, IsOpen ({y n} : Set Y)) ∧ (∀ n, y n ≠ y₀) ∧
      Tendsto y atTop (𝓝 y₀) := by
  classical
  let S : Set Y := {z : Y | ¬IsOpen ({z} : Set Y)}
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff]
    have hEq : Sᶜ = ⋃ z ∈ Sᶜ, ({z} : Set Y) := by ext y; simp
    rw [hEq]
    exact isOpen_biUnion fun z hz ↦ not_not.1 hz
  have hSne : S.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have : DiscreteTopology Y := discreteTopology_iff_forall_isOpen.2 fun s ↦ by
      have : s = ⋃ z ∈ s, ({z} : Set Y) := by ext y; simp
      rw [this]
      refine isOpen_biUnion fun z _ ↦ ?_
      by_contra hnot
      have hzS : z ∈ S := hnot
      rw [hemp] at hzS
      exact hzS
    exact hinf (Set.finite_univ_iff.1 isCompact_univ.finite_of_discrete)
  have : CompactSpace S := isCompact_iff_compactSpace.1 hSclosed.isCompact
  have : Nonempty S := hSne.to_subtype
  have : BaireSpace S := inferInstance
  have hSiso : ∃ y₀ : S, IsOpen ({y₀} : Set S) := by
    by_contra hno
    push Not at hno
    have hdense : ∀ s : S, Dense ({s}ᶜ : Set S) := fun s ↦ by
      rw [dense_iff_closure_eq, closure_compl]
      have hint : interior ({s} : Set S) = ∅ := by
        refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
        have hxs : x = s := interior_subset hx
        have hEq : ({s} : Set S) = interior ({s} : Set S) :=
          Subset.antisymm (singleton_subset_iff.2 (hxs ▸ hx)) interior_subset
        exact hno s (hEq ▸ isOpen_interior)
      rw [hint, compl_empty]
    have hnonempty : (⋂ s : S, ({s}ᶜ : Set S)).Nonempty :=
      (dense_iInter_of_isOpen (fun s ↦ isClosed_singleton.isOpen_compl) hdense).nonempty
    obtain ⟨s, hs⟩ := hnonempty
    exact (mem_iInter.1 hs s) rfl
  obtain ⟨⟨y₀, hy₀S⟩, hy₀iso⟩ := hSiso
  rw [isOpen_induced_iff] at hy₀iso
  obtain ⟨W, hWo, hWS⟩ := hy₀iso
  have hy₀W : y₀ ∈ W := by
    have : (⟨y₀, hy₀S⟩ : S) ∈ Subtype.val ⁻¹' W := by rw [hWS]; rfl
    exact this
  have hW_iso : ∀ z ∈ W, z ≠ y₀ → IsOpen ({z} : Set Y) := by
    intro z hzW hzne
    by_contra hnot
    have hzS : (⟨z, hnot⟩ : S) ∈ Subtype.val ⁻¹' W := hzW
    rw [hWS] at hzS
    exact hzne (congrArg Subtype.val hzS)
  obtain ⟨U, hUo, hy₀U, hUW, hUanti, hUbase⟩ :=
    exists_countable_nhds_basis_of_compact_t2_countable hWo hy₀W
  -- Recursively choose distinct points `y n ∈ U n \ {y₀}` (all isolated since `U n ⊆ W`).
  have hexist : ∀ (n : ℕ) (avoid : Finset Y), ∃ z ∈ U n, z ≠ y₀ ∧ z ∉ avoid := by
    intro n avoid
    by_contra hno
    push Not at hno
    have hsub : U n ⊆ insert y₀ (avoid : Set Y) := by
      intro z hz
      by_cases hzy : z = y₀
      · rw [hzy]; exact mem_insert y₀ _
      · exact mem_insert_of_mem y₀ (hno z hz hzy)
    have hopen_sing : IsOpen ({y₀} : Set Y) := by
      have hEq : ({y₀} : Set Y) = U n \ (avoid.erase y₀ : Set Y) := by
        ext z
        simp only [mem_singleton_iff, Set.mem_sdiff, Finset.mem_coe, Finset.mem_erase, not_and]
        constructor
        · rintro rfl; exact ⟨hy₀U n, fun h ↦ False.elim (h rfl)⟩
        · rintro ⟨hzU, hnot⟩
          rcases hsub hzU with rfl | hza
          · rfl
          · by_contra hne; exact hnot hne hza
      rw [hEq]
      exact (hUo n).sdiff (Finset.finite_toSet _).isClosed
    exact hy₀S hopen_sing
  let build : (n : ℕ) → {f : Fin n → Y // (∀ i, f i ∈ U i.val ∧ f i ≠ y₀) ∧ Injective f} :=
    Nat.rec ⟨Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩ fun n prev ↦
      let avoid : Finset Y := Finset.univ.image prev.val
      let z := Classical.choose (hexist n avoid)
      let hz := Classical.choose_spec (hexist n avoid)
      ⟨Fin.snoc (α := fun _ ↦ Y) prev.val z, by
        constructor
        · intro i
          refine Fin.lastCases ?_ (fun j ↦ ?_) i
          · simp only [Fin.snoc_last, Fin.val_last]
            exact ⟨hz.1, hz.2.1⟩
          · simp only [Fin.snoc_castSucc, Fin.val_castSucc]
            exact prev.property.1 j
        · intro i₁ i₂ heq
          revert heq
          refine Fin.lastCases ?_ (fun j₁ ↦ ?_) i₁ <;> refine Fin.lastCases ?_ (fun j₂ ↦ ?_) i₂
          · intro _; rfl
          · intro h
            simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
            exact False.elim (hz.2.2 (Finset.mem_image.2 ⟨j₂, Finset.mem_univ _, h.symm⟩))
          · intro h
            simp only [Fin.snoc_last, Fin.snoc_castSucc] at h
            exact False.elim (hz.2.2 (Finset.mem_image.2 ⟨j₁, Finset.mem_univ _, h⟩))
          · intro h
            simp only [Fin.snoc_castSucc] at h
            exact congrArg Fin.castSucc (prev.property.2 h)⟩
  let y : ℕ → Y := fun n ↦ (build (n + 1)).val (Fin.last n)
  have hbuild_step : ∀ (k : ℕ) (j : Fin k),
      (build (k + 1)).val (Fin.castSucc j) = (build k).val j := fun k j ↦
    Fin.snoc_castSucc (α := fun _ ↦ Y) _ (build k).val j
  have hbuild_agree : ∀ (m n : ℕ) (h : m ≤ n) (i : Fin m),
      (build n).val (Fin.castLE h i) = (build m).val i := by
    intro m n h
    induction h with
    | refl => intro i; rfl
    | @step k hk ih =>
      intro i
      exact (hbuild_step k (Fin.castLE hk i)).trans (ih i)
  refine ⟨y, y₀, ?_, ?_, ?_, ?_⟩
  · intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : (build (n + 1)).val ⟨m, by omega⟩ = y m :=
        hbuild_agree (m + 1) (n + 1) (by omega) (Fin.last m)
      have h2 : (build (n + 1)).val ⟨m, by omega⟩ = (build (n + 1)).val (Fin.last n) :=
        h1.trans hmn
      have heq := (build (n + 1)).property.2 h2
      have : m = n := congrArg Fin.val heq
      omega
    · have h1 : (build (m + 1)).val ⟨n, by omega⟩ = y n :=
        hbuild_agree (n + 1) (m + 1) (by omega) (Fin.last n)
      have h2 : (build (m + 1)).val ⟨n, by omega⟩ = (build (m + 1)).val (Fin.last m) :=
        h1.trans hmn.symm
      have heq := (build (m + 1)).property.2 h2
      have : n = m := congrArg Fin.val heq
      omega
  · intro n
    have hprop := (build (n + 1)).property.1 (Fin.last n)
    exact hW_iso (y n) (hUW n hprop.1) hprop.2
  · intro n
    exact ((build (n + 1)).property.1 (Fin.last n)).2
  · rw [tendsto_nhds]
    intro V hVo hy₀V
    obtain ⟨N, hUN⟩ := hUbase V (hVo.mem_nhds hy₀V)
    refine Filter.eventually_atTop.2 ⟨N, fun n hn ↦ hUN ?_⟩
    have hmono : ∀ a b, a ≤ b → U b ⊆ U a := fun a b hab ↦ by
      induction hab with
      | refl => exact Subset.rfl
      | step _ ih => exact (hUanti _).trans ih
    exact hmono N n hn ((build (n + 1)).property.1 (Fin.last n)).1

/-- Distinct non-isolated jump pairs in a linearly ordered topological space have pairwise
disjoint endpoint pairs. -/
private theorem nonisolated_jumps_disjoint_endpoints {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] {p₁ p₂ : X × X}
    (hp₁ : p₁.1 ⋖ p₁.2 ∧ ¬IsOpen ({p₁.1} : Set X) ∧ ¬IsOpen ({p₁.2} : Set X))
    (hp₂ : p₂.1 ⋖ p₂.2 ∧ ¬IsOpen ({p₂.1} : Set X) ∧ ¬IsOpen ({p₂.2} : Set X))
    (hne : p₁ ≠ p₂) :
    p₁.1 ≠ p₂.1 ∧ p₁.1 ≠ p₂.2 ∧ p₁.2 ≠ p₂.1 ∧ p₁.2 ≠ p₂.2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h1
    have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
    have hcov₂ : p₁.1 ⋖ p₂.2 := h1 ▸ hp₂.1
    have h2 : p₁.2 = p₂.2 := by
      rcases lt_trichotomy p₁.2 p₂.2 with hlt | heq | hgt
      · exact False.elim (hcov₂.2 hcov₁.1 hlt)
      · exact heq
      · exact False.elim (hcov₁.2 hcov₂.1 hgt)
    exact hne (Prod.ext h1 h2)
  · intro h12
    have hopen : IsOpen ({p₁.1} : Set X) := by
      have hEq : ({p₁.1} : Set X) = Ioo p₂.1 p₁.2 := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨h12 ▸ hp₂.1.1, hp₁.1.1⟩
        · rintro ⟨h1, h2⟩
          rcases lt_trichotomy z p₁.1 with hlt | heq | hgt
          · exact False.elim (hp₂.1.2 h1 (h12 ▸ hlt))
          · exact heq
          · exact False.elim (hp₁.1.2 hgt h2)
      rw [hEq]; exact isOpen_Ioo
    exact hp₁.2.1 hopen
  · intro h21
    have hopen : IsOpen ({p₁.2} : Set X) := by
      have hEq : ({p₁.2} : Set X) = Ioo p₁.1 p₂.2 := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨hp₁.1.1, h21 ▸ hp₂.1.1⟩
        · rintro ⟨h1, h2⟩
          rcases lt_trichotomy z p₁.2 with hlt | heq | hgt
          · exact False.elim (hp₁.1.2 h1 hlt)
          · exact heq
          · exact False.elim (hp₂.1.2 (h21 ▸ hgt) h2)
      rw [hEq]; exact isOpen_Ioo
    exact hp₁.2.2 hopen
  · intro h2
    have hcov₁ : p₁.1 ⋖ p₁.2 := hp₁.1
    have hcov₂ : p₂.1 ⋖ p₁.2 := h2 ▸ hp₂.1
    have h1 : p₁.1 = p₂.1 := by
      rcases lt_trichotomy p₁.1 p₂.1 with hlt | heq | hgt
      · exact False.elim (hcov₁.2 hlt hcov₂.1)
      · exact heq
      · exact False.elim (hcov₂.2 hgt hcov₁.1)
    exact hne (Prod.ext h1 h2)

/-- If `X` is compact, Hausdorff, separable, and non-metrizable, and `Y` is compact, Hausdorff,
countable, and infinite, then `X × Y` is not linearly orderable. -/
theorem product_not_linearlyOrderable_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [SeparableSpace X] (hXnm : ¬MetrizableSpace X)
    [CompactSpace Y] [T2Space Y] [Countable Y] (hYinf : ¬Finite Y) :
    ¬∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder := by
  classical
  rintro ⟨oK, hoK⟩
  have hYne : Nonempty Y := by
    by_contra hemp
    have : IsEmpty Y := not_nonempty_iff.1 hemp
    exact hYinf inferInstance
  have hXlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    product_linearlyOrderable_left ⟨oK, hoK⟩
  rcases hXlo with ⟨oX, hoX⟩
  let _ : LinearOrder X := oX
  have _ : OrderTopology X := hoX
  let _ : LinearOrder (X × Y) := oK
  have _ : OrderTopology (X × Y) := hoK
  obtain ⟨y, y₀, hy_inj, hy_iso, hy_ne, hy_tend⟩ :=
    exists_isolated_seq_tendsto_of_compact_t2_countable_infinite (Y := Y) hYinf
  have hslice_part : ∀ n : ℕ, ∃ (r : ℕ) (I : Fin r → Set (X × Y)),
      (∀ j, IsClopen (I j)) ∧ (∀ j, (I j).OrdConnected) ∧
      (∀ j₁ j₂, j₁ ≠ j₂ → Disjoint (I j₁) (I j₂)) ∧
      (Set.univ ×ˢ ({y n} : Set Y)) = ⋃ j, I j := by
    intro n
    have hclop : IsClopen (Set.univ ×ˢ ({y n} : Set Y) : Set (X × Y)) :=
      ⟨isClosed_univ.prod isClosed_singleton, isOpen_univ.prod (hy_iso n)⟩
    exact exists_finite_ordConnected_clopen_partition hclop
  choose r I hIclop hIconv hIdisj hIeq using hslice_part
  let Bad : Set (X × X) :=
    ⋃ (n : ℕ) (j : Fin (r n)),
      {p : X × X | p.1 ⋖ p.2 ∧
        (((p.1, y n) ∈ I n j ∧ (p.2, y n) ∉ I n j) ∨
         ((p.1, y n) ∉ I n j ∧ (p.2, y n) ∈ I n j))}
  have hBad_cnt : Bad.Countable := by
    refine countable_iUnion fun n ↦ countable_iUnion fun j ↦ ?_
    let f : X → X × Y := fun x ↦ (x, y n)
    have hf : Continuous f := continuous_id.prodMk continuous_const
    have hCclop : IsClopen (f ⁻¹' I n j) :=
      ⟨(hIclop n j).1.preimage hf, (hIclop n j).2.preimage hf⟩
    exact (finite_jumps_separated_by_clopen hCclop).countable
  let Good : Set (X × X) :=
    {p : X × X | p.1 ⋖ p.2 ∧ ¬IsOpen ({p.1} : Set X) ∧ ¬IsOpen ({p.2} : Set X)} \ Bad
  have hGood_unc : ¬Good.Countable := by
    intro hGcnt
    apply uncountable_nonisolated_jumps_of_separable_not_metrizable (X := X) hXnm
    refine (hGcnt.union hBad_cnt).mono fun p hp ↦ ?_
    by_cases hB : p ∈ Bad
    · exact Or.inr hB
    · exact Or.inl ⟨hp, hB⟩
  let A : Set (X × Y) := Set.univ ×ˢ ({y₀} : Set Y)
  let lo : X × X → X × Y := fun p ↦ min (p.1, y₀) (p.2, y₀)
  let hi : X × X → X × Y := fun p ↦ max (p.1, y₀) (p.2, y₀)
  have hlo_lt_hi : ∀ p ∈ Good, lo p < hi p := by
    intro p hp
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · simpa only [lo, hi, min_eq_left hlt.le, max_eq_right hlt.le] using hlt
    · simpa only [lo, hi, min_eq_right hgt.le, max_eq_left hgt.le] using hgt
  have hsame_comp : ∀ p ∈ Good, ∀ n : ℕ,
      ∃ j : Fin (r n), (p.1, y n) ∈ I n j ∧ (p.2, y n) ∈ I n j := by
    intro p hp n
    have hmem : (p.1, y n) ∈ ⋃ j, I n j := by rw [← hIeq n]; exact ⟨trivial, rfl⟩
    obtain ⟨j, hj1⟩ := mem_iUnion.1 hmem
    refine ⟨j, hj1, ?_⟩
    by_contra hj2
    exact hp.2 (mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨j, hp.1.1, Or.inl ⟨hj1, hj2⟩⟩⟩)
  have hI_disj_A : ∀ (n : ℕ) (j : Fin (r n)), Disjoint (I n j) A := by
    intro n j
    rw [disjoint_left]
    intro z hzI hzA
    have hzn : z ∈ Set.univ ×ˢ ({y n} : Set Y) := by rw [hIeq n]; exact mem_iUnion.2 ⟨j, hzI⟩
    exact hy_ne n (hzn.2.symm.trans hzA.2)
  have hdisj_A : ∀ p ∈ Good, Disjoint (Ioo (lo p) (hi p)) A := by
    intro p hp
    rw [disjoint_left]
    intro z hzIoo hzA
    have ht1 : Tendsto (fun n ↦ (p.1, y n)) atTop (𝓝 (p.1, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have ht2 : Tendsto (fun n ↦ (p.2, y n)) atTop (𝓝 (p.2, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hlo' : lo p = (p.1, y₀) := min_eq_left hlt.le
      have hhi' : hi p = (p.2, y₀) := max_eq_right hlt.le
      rw [hlo', hhi'] at hzIoo
      have hev1 : ∀ᶠ n in atTop, (p.1, y n) < z :=
        (tendsto_nhds.1 ht1) (Iio z) isOpen_Iio hzIoo.1
      have hev2 : ∀ᶠ n in atTop, z < (p.2, y n) :=
        (tendsto_nhds.1 ht2) (Ioi z) isOpen_Ioi hzIoo.2
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj1 hj2 ⟨hn1.le, hn2.le⟩) hzA
    · have hlo' : lo p = (p.2, y₀) := min_eq_right hgt.le
      have hhi' : hi p = (p.1, y₀) := max_eq_left hgt.le
      rw [hlo', hhi'] at hzIoo
      have hev1 : ∀ᶠ n in atTop, z < (p.1, y n) :=
        (tendsto_nhds.1 ht1) (Ioi z) isOpen_Ioi hzIoo.2
      have hev2 : ∀ᶠ n in atTop, (p.2, y n) < z :=
        (tendsto_nhds.1 ht2) (Iio z) isOpen_Iio hzIoo.1
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj2 hj1 ⟨hn2.le, hn1.le⟩) hzA
  have hnonempty_Ioo : ∀ p ∈ Good, (Ioo (lo p) (hi p)).Nonempty := by
    intro p hp
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hlt := hlo_lt_hi p hp
    have ht1 : Tendsto (fun n ↦ (p.1, y n)) atTop (𝓝 (p.1, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have ht2 : Tendsto (fun n ↦ (p.2, y n)) atTop (𝓝 (p.2, y₀)) :=
      tendsto_const_nhds.prodMk_nhds hy_tend
    have hlo_A : lo p ∈ A := by
      dsimp only [lo]; rcases le_total (p.1, y₀) (p.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    have hne : (p.1, y₀) ≠ (p.2, y₀) := fun h ↦ hp.1.1.1.ne (congrArg Prod.fst h)
    rcases lt_or_gt_of_ne hne with h12 | h21
    · have hlo' : lo p = (p.1, y₀) := min_eq_left h12.le
      have hhi' : hi p = (p.2, y₀) := max_eq_right h12.le
      have hev1 : ∀ᶠ n in atTop, (p.1, y n) < hi p :=
        (tendsto_nhds.1 ht1) (Iio (hi p)) isOpen_Iio (hlo' ▸ hlt)
      have hev2 : ∀ᶠ n in atTop, lo p < (p.2, y n) :=
        (tendsto_nhds.1 ht2) (Ioi (lo p)) isOpen_Ioi (hhi' ▸ hlt)
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      have hn1_le : (p.1, y n) ≤ lo p := by
        by_contra hgt
        push Not at hgt
        have : (p.1, y n) ∈ Ioo (lo p) (hi p) := ⟨hgt, hn1⟩
        rw [hemp] at this; exact this
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj1 hj2 ⟨hn1_le, hn2.le⟩) hlo_A
    · have hlo' : lo p = (p.2, y₀) := min_eq_right h21.le
      have hhi' : hi p = (p.1, y₀) := max_eq_left h21.le
      have hev1 : ∀ᶠ n in atTop, lo p < (p.1, y n) :=
        (tendsto_nhds.1 ht1) (Ioi (lo p)) isOpen_Ioi (hhi' ▸ hlt)
      have hev2 : ∀ᶠ n in atTop, (p.2, y n) < hi p :=
        (tendsto_nhds.1 ht2) (Iio (hi p)) isOpen_Iio (hlo' ▸ hlt)
      obtain ⟨n, hn1, hn2⟩ := (hev1.and hev2).exists
      have hn2_le : (p.2, y n) ≤ lo p := by
        by_contra hgt
        push Not at hgt
        have : (p.2, y n) ∈ Ioo (lo p) (hi p) := ⟨hgt, hn2⟩
        rw [hemp] at this; exact this
      obtain ⟨j, hj1, hj2⟩ := hsame_comp p hp n
      exact (disjoint_left.1 (hI_disj_A n j)) ((hIconv n j).out hj2 hj1 ⟨hn2_le, hn1.le⟩) hlo_A
  have hIoo_disj : ∀ p₁ ∈ Good, ∀ p₂ ∈ Good, p₁ ≠ p₂ →
      Disjoint (Ioo (lo p₁) (hi p₁)) (Ioo (lo p₂) (hi p₂)) := by
    intro p₁ hp₁ p₂ hp₂ hne
    rw [disjoint_left]
    intro z hz₁ hz₂
    have hdisj_ends := nonisolated_jumps_disjoint_endpoints hp₁.1 hp₂.1 hne
    have hlo_ne : lo p₁ ≠ lo p₂ := by
      dsimp only [lo]
      rcases le_total (p₁.1, y₀) (p₁.2, y₀) with h1 | h1 <;>
        rcases le_total (p₂.1, y₀) (p₂.2, y₀) with h2 | h2
      · rw [min_eq_left h1, min_eq_left h2]
        exact fun h ↦ hdisj_ends.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_left h1, min_eq_right h2]
        exact fun h ↦ hdisj_ends.2.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_right h1, min_eq_left h2]
        exact fun h ↦ hdisj_ends.2.2.1 (congrArg (Prod.fst : X × Y → X) h)
      · rw [min_eq_right h1, min_eq_right h2]
        exact fun h ↦ hdisj_ends.2.2.2 (congrArg (Prod.fst : X × Y → X) h)
    have hlo1_A : lo p₁ ∈ A := by
      dsimp only [lo]; rcases le_total (p₁.1, y₀) (p₁.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    have hlo2_A : lo p₂ ∈ A := by
      dsimp only [lo]; rcases le_total (p₂.1, y₀) (p₂.2, y₀) with h | h
      · rw [min_eq_left h]; exact ⟨trivial, rfl⟩
      · rw [min_eq_right h]; exact ⟨trivial, rfl⟩
    rcases lt_or_gt_of_ne hlo_ne with hlt | hgt
    · exact (disjoint_left.1 (hdisj_A p₁ hp₁)) ⟨hlt, lt_trans hz₂.1 hz₁.2⟩ hlo2_A
    · exact (disjoint_left.1 (hdisj_A p₂ hp₂)) ⟨hgt, lt_trans hz₁.1 hz₂.2⟩ hlo1_A
  have : SeparableSpace Y := inferInstance
  have : SeparableSpace (X × Y) := inferInstance
  have hccc := countableChainCondition_of_separableSpace (X := X × Y)
  let ℱ : Set (Set (X × Y)) := (fun p ↦ Ioo (lo p) (hi p)) '' Good
  have hℱcnt : ℱ.Countable := by
    refine hccc ℱ ?_ ?_
    · rintro _ ⟨p, hp, rfl⟩
      exact ⟨isOpen_Ioo, hnonempty_Ioo p hp⟩
    · rintro _ ⟨p₁, hp₁, rfl⟩ _ ⟨p₂, hp₂, rfl⟩ hne
      exact hIoo_disj p₁ hp₁ p₂ hp₂ fun heq ↦ hne (congrArg (fun p ↦ Ioo (lo p) (hi p)) heq)
  have hinj : Injective (fun p : Good ↦
      (⟨Ioo (lo p.val) (hi p.val), ⟨p.val, p.property, rfl⟩⟩ : ℱ)) := by
    intro p₁ p₂ heq
    by_contra hne
    have hne' : p₁.val ≠ p₂.val := fun h ↦ hne (Subtype.ext h)
    obtain ⟨z, hz⟩ := hnonempty_Ioo p₁.val p₁.property
    have heq' : Ioo (lo p₁.val) (hi p₁.val) = Ioo (lo p₂.val) (hi p₂.val) :=
      congrArg Subtype.val heq
    exact (disjoint_left.1 (hIoo_disj p₁.val p₁.property p₂.val p₂.property hne')) hz (heq' ▸ hz)
  have : Countable ℱ := hℱcnt.to_subtype
  exact hGood_unc (Set.countable_coe_iff.1 hinj.countable)

/-- Symmetric form of `product_not_linearlyOrderable_left`. -/
theorem product_not_linearlyOrderable_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [Countable X] (hXinf : ¬Finite X)
    [CompactSpace Y] [SeparableSpace Y] (hYnm : ¬MetrizableSpace Y) :
    ¬∃ o : LinearOrder (X × Y), @OrderTopology (X × Y) _ o.toPreorder := by
  intro hlo
  have hlo' : ∃ o : LinearOrder (Y × X), @OrderTopology (Y × X) _ o.toPreorder :=
    (Homeomorph.linearlyOrderable_iff (Homeomorph.prodComm X Y)).1 hlo
  exact product_not_linearlyOrderable_left hYnm hXinf hlo'

end ProductNotLinearlyOrderable

end CompactHausdorff

/-! ## Part 3: Pointed cones `(X × Y) / (X × {y₀})` and Fedorchuk cones -/

/-- The pointed cone `(X × Y) / (X × {y₀})` over `X` with fiber `Y` collapsed at `y₀`,
realized directly as `Option (X × {y : Y // y ≠ y₀})`. -/
def PointedCone (X : Type u) (Y : Type v) (y₀ : Y) : Type (max u v) :=
  Option (X × {y : Y // y ≠ y₀})

namespace PointedCone

variable {X : Type u} {Y : Type v} {y₀ : Y}

/-- The collapsed apex point representing `X × {y₀}`. -/
def apex : PointedCone X Y y₀ := none

/-- A non-apex point `(x, y)` with `y ≠ y₀`. -/
def of (p : X × {y : Y // y ≠ y₀}) : PointedCone X Y y₀ := some p

/-- Projection onto the fiber `Y`, sending the apex to `y₀`. -/
def projY : PointedCone X Y y₀ → Y
  | none => y₀
  | some p => p.2.val

/-- Quotient map `X × Y → PointedCone X Y y₀` collapsing `X × {y₀}` to `apex`. -/
noncomputable def quot (p : X × Y) : PointedCone X Y y₀ := by
  classical
  exact if h : p.2 = y₀ then apex else of (p.1, ⟨p.2, h⟩)

/-- Horizontal slice embedding `X → PointedCone X Y y₀` at a fixed height `y₁ ≠ y₀`. -/
def slice (y₁ : Y) (hy₁ : y₁ ≠ y₀) (x : X) : PointedCone X Y y₀ :=
  of (x, ⟨y₁, hy₁⟩)

theorem of_injective : Injective (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  Option.some_injective _

theorem of_ne_apex (p : X × {y : Y // y ≠ y₀}) : of p ≠ apex := Option.some_ne_none p

@[simp] theorem projY_apex : projY (apex : PointedCone X Y y₀) = y₀ := rfl
@[simp] theorem projY_of (p : X × {y : Y // y ≠ y₀}) : projY (of p) = p.2.val := rfl

theorem projY_eq_iff (z : PointedCone X Y y₀) : projY z = y₀ ↔ z = apex := by
  cases z with
  | none => exact ⟨fun _ ↦ rfl, fun _ ↦ rfl⟩
  | some p =>
    constructor
    · intro h; exact False.elim (p.2.property h)
    · intro h; exact False.elim (Option.some_ne_none p h)

theorem quot_surjective [Nonempty X] : Surjective (quot : X × Y → PointedCone X Y y₀) := by
  classical
  intro z
  cases z with
  | none =>
    refine ⟨(Classical.arbitrary X, y₀), ?_⟩
    change (if h : y₀ = y₀ then apex else of _) = apex
    simp
  | some p =>
    refine ⟨(p.1, p.2.val), ?_⟩
    unfold quot
    simp only [p.2.property, ↓reduceDIte]
    rfl

theorem nonempty : Nonempty (PointedCone X Y y₀) := ⟨apex⟩

theorem nontrivial [Nonempty X] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    Nontrivial (PointedCone X Y y₀) :=
  ⟨⟨apex, slice y₁ hy₁ (Classical.arbitrary X), (of_ne_apex _).symm⟩⟩

section Topology

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (PointedCone X Y y₀) where
  IsOpen U := IsOpen (of ⁻¹' U) ∧
    (apex ∈ U → ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧
      ∀ p : X × {y : Y // y ≠ y₀}, p.2.val ∈ V → of p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter := by
    rintro U₁ U₂ ⟨h1o, h1a⟩ ⟨h2o, h2a⟩
    refine ⟨h1o.inter h2o, fun ha ↦ ?_⟩
    obtain ⟨V₁, hV₁o, hyV₁, h1⟩ := h1a ha.1
    obtain ⟨V₂, hV₂o, hyV₂, h2⟩ := h2a ha.2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hyV₁, hyV₂⟩,
      fun p hp ↦ ⟨h1 p hp.1, h2 p hp.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨U, hUS, haU⟩
      obtain ⟨V, hVo, hyV, hV⟩ := (hS U hUS).2 haU
      exact ⟨V, hVo, hyV, fun p hp ↦ mem_sUnion_of_mem (hV p hp) hUS⟩

theorem isOpen_iff (U : Set (PointedCone X Y y₀)) :
    IsOpen U ↔ IsOpen (of ⁻¹' U) ∧
      (apex ∈ U → ∃ V : Set Y, IsOpen V ∧ y₀ ∈ V ∧
        ∀ p : X × {y : Y // y ≠ y₀}, p.2.val ∈ V → of p ∈ U) := Iff.rfl

theorem continuous_of : Continuous (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  continuous_def.2 fun _ hU ↦ hU.1

theorem isOpen_image_of {W : Set (X × {y : Y // y ≠ y₀})} (hW : IsOpen W) :
    IsOpen (of '' W) := by
  refine (isOpen_iff _).2 ⟨?_, ?_⟩
  · simpa only [of_injective.preimage_image] using hW
  · rintro ⟨p, _, hp⟩
    exact False.elim (of_ne_apex p hp)

theorem isOpenEmbedding_of :
    IsOpenEmbedding (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀) :=
  .of_continuous_injective_isOpenMap continuous_of of_injective (fun _ ↦ isOpen_image_of)

theorem continuous_projY : Continuous (projY : PointedCone X Y y₀ → Y) := by
  rw [continuous_def]
  intro V hVo
  refine (isOpen_iff _).2 ⟨?_, ?_⟩
  · exact hVo.preimage (continuous_subtypeVal.comp continuous_snd)
  · intro ha
    exact ⟨V, hVo, ha, fun _ hp ↦ hp⟩

theorem continuous_quot [T1Space Y] : Continuous (quot : X × Y → PointedCone X Y y₀) := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, y⟩ hxy
  by_cases hy : y = y₀
  · subst hy
    have haU : apex ∈ U := by simpa [quot] using hxy
    obtain ⟨V, hVo, hy₀V, hVU⟩ := hUo.2 haU
    refine Filter.mem_of_superset ((isOpen_univ.prod hVo).mem_nhds ⟨trivial, hy₀V⟩) ?_
    rintro ⟨x', y'⟩ ⟨_, hy'V⟩
    change quot (x', y') ∈ U
    dsimp only [quot]
    split_ifs with h'
    · exact haU
    · exact hVU (x', ⟨y', h'⟩) hy'V
  · have hmem : (x, (⟨y, hy⟩ : {y : Y // y ≠ y₀})) ∈ of ⁻¹' U := by
      simpa [quot, hy] using hxy
    have hpre : IsOpen (of ⁻¹' U) := hUo.1
    obtain ⟨A, Bsub, hAo, hBo, hxA, hyB, hAB⟩ := isOpen_prod_iff.1 hpre x ⟨y, hy⟩ hmem
    rw [isOpen_induced_iff] at hBo
    obtain ⟨B, hBo', hBeq⟩ := hBo
    have hyB' : y ∈ B \ {y₀} := ⟨by simpa [← hBeq] using hyB, hy⟩
    have hBo'' : IsOpen (B \ {y₀}) := hBo'.sdiff isClosed_singleton
    refine Filter.mem_of_superset ((hAo.prod hBo'').mem_nhds ⟨hxA, hyB'⟩) ?_
    rintro ⟨x', y'⟩ ⟨hx'A, hy'B, hy'ne⟩
    change quot (x', y') ∈ U
    have hne : y' ≠ y₀ := hy'ne
    simp only [quot, hne, ↓reduceDIte]
    exact hAB ⟨hx'A, by simpa [← hBeq] using hy'B⟩

theorem compactSpace [CompactSpace X] [CompactSpace Y] [Nonempty X] [T1Space Y] :
    CompactSpace (PointedCone X Y y₀) := by
  rw [← isCompact_univ_iff, ← (quot_surjective (X := X) (Y := Y) (y₀ := y₀)).range_eq, ← image_univ]
  exact (isCompact_univ : IsCompact (Set.univ : Set (X × Y))).image continuous_quot

theorem t2Space [T2Space X] [T2Space Y] : T2Space (PointedCone X Y y₀) where
  t2 z₁ z₂ hne := by
    cases z₁ with
    | none =>
      cases z₂ with
      | none => exact False.elim (hne rfl)
      | some p =>
        obtain ⟨V₁, V₂, hV₁o, hV₂o, hy₀V₁, hpV₂, hdisj⟩ := t2_separation p.2.property.symm
        refine ⟨projY ⁻¹' V₁, projY ⁻¹' V₂, hV₁o.preimage continuous_projY,
          hV₂o.preimage continuous_projY, hy₀V₁, hpV₂, hdisj.preimage projY⟩
    | some p =>
      cases z₂ with
      | none =>
        obtain ⟨V₁, V₂, hV₁o, hV₂o, hpV₁, hy₀V₂, hdisj⟩ := t2_separation p.2.property
        refine ⟨projY ⁻¹' V₁, projY ⁻¹' V₂, hV₁o.preimage continuous_projY,
          hV₂o.preimage continuous_projY, hpV₁, hy₀V₂, hdisj.preimage projY⟩
      | some q =>
        have hpq : p ≠ q := fun h ↦ hne (congrArg of h)
        obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hqU₂, hdisj⟩ := t2_separation hpq
        refine ⟨of '' U₁, of '' U₂, isOpen_image_of hU₁o, isOpen_image_of hU₂o,
          mem_image_of_mem of hpU₁, mem_image_of_mem of hqU₂,
          hdisj.image of_injective.injOn (subset_univ _) (subset_univ _)⟩

theorem preconnectedSpace [PreconnectedSpace Y] [T1Space Y] :
    PreconnectedSpace (PointedCone X Y y₀) := by
  refine ⟨?_⟩
  let ℱ : Set (Set (PointedCone X Y y₀)) :=
    { {apex} } ∪ range (fun x : X ↦ range (fun y : Y ↦ quot (x, y)))
  have hcov : (Set.univ : Set (PointedCone X Y y₀)) = ⋃₀ ℱ := by
    classical
    ext z
    simp only [mem_univ, mem_sUnion, ℱ, mem_union, mem_singleton_iff, mem_range, true_iff]
    cases z with
    | none => exact ⟨{apex}, Or.inl rfl, rfl⟩
    | some p =>
      refine ⟨range (fun y : Y ↦ quot (p.1, y)), Or.inr ⟨p.1, rfl⟩, p.2.val, ?_⟩
      unfold quot
      simp only [p.2.property, ↓reduceDIte]
      rfl
  rw [hcov]
  refine isPreconnected_sUnion (apex : PointedCone X Y y₀) ℱ ?_ ?_
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact rfl
    · refine ⟨y₀, ?_⟩
      unfold quot
      simp only [↓reduceDIte]
  · rintro S (rfl | ⟨x, rfl⟩)
    · exact isPreconnected_singleton
    · have hcont : Continuous (fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) :=
        (continuous_quot (X := X) (Y := Y) (y₀ := y₀)).comp (continuous_const.prodMk continuous_id)
      have h1 : IsPreconnected ((fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) '' Set.univ) :=
        IsPreconnected.image (isPreconnected_univ (α := Y))
          (fun y : Y ↦ quot (X := X) (y₀ := y₀) (x, y)) hcont.continuousOn
      rwa [image_univ] at h1

theorem isEmbedding_slice (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    IsEmbedding (slice y₁ hy₁ : X → PointedCone X Y y₀) :=
  isOpenEmbedding_of.isEmbedding.comp
    ⟨.of_comp (continuous_id.prodMk continuous_const) continuous_fst .id,
      fun _ _ h ↦ (Prod.mk.inj h).1⟩

theorem isClosedEmbedding_slice [T1Space Y] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    IsClosedEmbedding (slice y₁ hy₁ : X → PointedCone X Y y₀) := by
  refine ⟨isEmbedding_slice y₁ hy₁, ?_⟩
  have hEq : range (slice y₁ hy₁ : X → PointedCone X Y y₀) = projY ⁻¹' {y₁} := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩; rfl
    · intro hz
      cases z with
      | none => exact False.elim (hy₁ hz.symm)
      | some p =>
        rcases p with ⟨x, y⟩
        have hp : y = ⟨y₁, hy₁⟩ := Subtype.ext hz
        subst hp
        exact ⟨x, rfl⟩
  rw [hEq]
  exact isClosed_singleton.preimage continuous_projY

theorem separableSpace [SeparableSpace X] [SeparableSpace Y] [Nonempty X] [T1Space Y] :
    SeparableSpace (PointedCone X Y y₀) :=
  let _ : SeparableSpace (X × Y) := inferInstance
  (quot_surjective (X := X) (Y := Y) (y₀ := y₀)).denseRange.separableSpace continuous_quot

theorem not_separableSpace (hns : ¬SeparableSpace X) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬SeparableSpace (PointedCone X Y y₀) := by
  intro hsep
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (PointedCone X Y y₀)
  let D₀ : Set (X × {y : Y // y ≠ y₀}) := of ⁻¹' D
  have hD₀cnt : D₀.Countable := hDcnt.preimage of_injective
  have hD₀dense : Dense D₀ := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨z, hzU, hzD⟩ := hDdense.inter_open_nonempty (of '' U) (isOpen_image_of hUo)
      (hUne.image of)
    obtain ⟨p, hpU, rfl⟩ := hzU
    exact ⟨p, hpU, hzD⟩
  have hXsep : SeparableSpace X :=
    ⟨⟨Prod.fst '' D₀, hD₀cnt.image Prod.fst,
      (dense_iff_inter_open.2 fun U hUo hUne ↦ by
        obtain ⟨x, hxU⟩ := hUne
        have hVne : (U ×ˢ (Set.univ : Set {y : Y // y ≠ y₀})).Nonempty :=
          ⟨(x, ⟨y₁, hy₁⟩), hxU, trivial⟩
        obtain ⟨p, hpV, hpD⟩ := hD₀dense.inter_open_nonempty _ (hUo.prod isOpen_univ) hVne
        exact ⟨p.1, hpV.1, p, hpD, rfl⟩)⟩⟩
  exact hns hXsep

theorem ccc [Nonempty X] [T1Space Y] [SeparableSpace Y]
    (hXccc : ∀ S : Set (Set X),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set (PointedCone X Y y₀)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have hprod : ∀ S : Set (Set (X × Y)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
    classical
    intro S hSo hSdisj
    obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense Y
    have hpick : ∀ s : S, ∃ (U : Set X) (V : Set Y),
        IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ U ×ˢ V ⊆ s.val := by
      intro s
      obtain ⟨⟨x, y⟩, hxy⟩ := (hSo s.val s.property).2
      obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ :=
        isOpen_prod_iff.1 (hSo s.val s.property).1 x y hxy
      exact ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩
    choose U V hUo hVo hUne hVne hUV using hpick
    have hd_ex : ∀ s : S, ∃ d ∈ D, d ∈ V s := fun s ↦ by
      obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (V s) (hVo s) (hVne s)
      exact ⟨d, hdD, hdV⟩
    choose d hdD hdV using hd_ex
    have : Countable D := hDcnt.to_subtype
    have hfiber : ∀ y : D, ({s : S | d s = y.val}).Countable := by
      intro y
      let T : Set (Set X) := (fun s : S ↦ U s) '' {s : S | d s = y.val}
      have hTcnt : T.Countable := by
        refine hXccc T ?_ ?_
        · rintro _ ⟨s, _, rfl⟩
          exact ⟨hUo s, hUne s⟩
        · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
          change Disjoint (U s₁) (U s₂)
          rw [disjoint_left]
          intro x hx₁ hx₂
          have hy1 : y.val ∈ V s₁ := by
            have h := hdV s₁
            rwa [hs₁] at h
          have hy2 : y.val ∈ V s₂ := by
            have h := hdV s₂
            rwa [hs₂] at h
          have h1 : (x, y.val) ∈ s₁.val := hUV s₁ ⟨hx₁, hy1⟩
          have h2 : (x, y.val) ∈ s₂.val := hUV s₂ ⟨hx₂, hy2⟩
          exact disjoint_left.1 (hSdisj s₁.property s₂.property
            (fun heq ↦ hne (congrArg (fun s ↦ U s) (Subtype.ext heq)))) h1 h2
      have : Countable T := hTcnt.to_subtype
      have hinj : Injective (fun s : {s : S | d s = y.val} ↦
          (⟨U s.val, ⟨s.val, s.property, rfl⟩⟩ : T)) := by
        intro s₁ s₂ heq
        by_contra hne
        obtain ⟨x, hx⟩ := hUne s₁.val
        have heq' : U s₁.val = U s₂.val := congrArg Subtype.val heq
        have hy1 : y.val ∈ V s₁.val := by
          have h := hdV s₁.val
          have hEq : d s₁.val = y.val := s₁.property
          rwa [hEq] at h
        have hy2 : y.val ∈ V s₂.val := by
          have h := hdV s₂.val
          have hEq : d s₂.val = y.val := s₂.property
          rwa [hEq] at h
        have h1 : (x, y.val) ∈ s₁.val.val := hUV s₁.val ⟨hx, hy1⟩
        have h2 : (x, y.val) ∈ s₂.val.val :=
          hUV s₂.val ⟨by rw [← heq']; exact hx, hy2⟩
        exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
          (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) h1 h2
      exact Set.countable_coe_iff.1 hinj.countable
    have hScov : (Set.univ : Set S) = ⋃ y : D, {s : S | d s = y.val} := by
      ext s; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨⟨d s, hdD s⟩, rfl⟩
    have : Countable S := Set.countable_univ_iff.1 (hScov ▸ countable_iUnion hfiber)
    exact Set.to_countable S
  exact ccc_of_continuous_surjective continuous_quot quot_surjective hprod

theorem weightAtMostContinuum [hX : WeightAtMostContinuum X] [hY : WeightAtMostContinuum Y] :
    WeightAtMostContinuum (PointedCone X Y y₀) := by
  classical
  obtain ⟨BX, hBX, hBXc⟩ := hX.out
  obtain ⟨BY, hBY, hBYc⟩ := hY.out
  let B₁ : Set (Set (PointedCone X Y y₀)) :=
    (fun p : Set X × Set Y ↦ of '' (p.1 ×ˢ (Subtype.val ⁻¹' p.2))) '' (BX ×ˢ BY)
  let B₂ : Set (Set (PointedCone X Y y₀)) :=
    (fun V : Set Y ↦ projY ⁻¹' V) '' BY
  refine ⟨⟨B₁ ∪ B₂, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨⟨U₁, U₂⟩, ⟨hU₁, hU₂⟩, rfl⟩ | ⟨V, hV, rfl⟩)
      · exact isOpen_image_of
          ((hBX.isOpen hU₁).prod ((hBY.isOpen hU₂).preimage continuous_subtypeVal))
      · exact (hBY.isOpen hV).preimage continuous_projY
    · intro z U hzU hUo
      cases z with
      | none =>
        obtain ⟨V, hVo, hy₀V, hVU⟩ := hUo.2 hzU
        obtain ⟨W, hWBY, hy₀W, hWV⟩ := hBY.isOpen_iff.1 hVo y₀ hy₀V
        refine ⟨projY ⁻¹' W, Or.inr ⟨W, hWBY, rfl⟩, hy₀W, ?_⟩
        intro z' hz'
        cases z' with
        | none => exact hzU
        | some p => exact hVU p (hWV hz')
      | some p =>
        have hp : p ∈ of ⁻¹' U := hzU
        obtain ⟨A, Bsub, hAo, hBo, hp1A, hp2B, hAB⟩ := isOpen_prod_iff.1 hUo.1 p.1 p.2 hp
        obtain ⟨U₁, hU₁BX, hp1U₁, hU₁A⟩ := hBX.isOpen_iff.1 hAo p.1 hp1A
        rw [isOpen_induced_iff] at hBo
        obtain ⟨B, hBo', hBeq⟩ := hBo
        have hp2B' : p.2.val ∈ B := by simpa [← hBeq] using hp2B
        obtain ⟨U₂, hU₂BY, hp2U₂, hU₂B⟩ := hBY.isOpen_iff.1 hBo' p.2.val hp2B'
        refine ⟨of '' (U₁ ×ˢ (Subtype.val ⁻¹' U₂)),
          Or.inl ⟨(U₁, U₂), ⟨hU₁BX, hU₂BY⟩, rfl⟩,
          ⟨p, ⟨hp1U₁, hp2U₂⟩, rfl⟩, ?_⟩
        rintro _ ⟨q, ⟨hq1, hq2⟩, rfl⟩
        exact hAB ⟨hU₁A hq1, by simpa [← hBeq] using hU₂B hq2⟩
  · have hB₁ : #B₁ ≤ 𝔠 := by
      have h1 : #B₁ ≤ #(↥BX × ↥BY) := by
        have hsurj : Surjective (fun p : ↥BX × ↥BY ↦
            (⟨of '' (p.1.val ×ˢ (Subtype.val ⁻¹' p.2.val)),
              ⟨(p.1.val, p.2.val), ⟨p.1.property, p.2.property⟩, rfl⟩⟩ : B₁)) := by
          rintro ⟨_, ⟨U₁, U₂⟩, ⟨h1, h2⟩, rfl⟩
          exact ⟨(⟨U₁, h1⟩, ⟨U₂, h2⟩), rfl⟩
        exact Cardinal.mk_le_of_surjective hsurj
      have hBX' : Cardinal.lift.{v, u} #BX ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{v, u}.2 hBXc
      have hBY' : Cardinal.lift.{u, v} #BY ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, v}.2 hBYc
      calc #B₁ ≤ #(↥BX × ↥BY) := h1
        _ = Cardinal.lift.{v, u} #BX * Cardinal.lift.{u, v} #BY := Cardinal.mk_prod _ _
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hBX' hBY'
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
    have hB₂ : #B₂ ≤ 𝔠 := by
      have hsurj : Surjective (fun V : ULift.{u} BY ↦
          (⟨projY ⁻¹' V.down.val, ⟨V.down.val, V.down.property, rfl⟩⟩ : B₂)) := by
        rintro ⟨_, V, hV, rfl⟩; exact ⟨ULift.up ⟨V, hV⟩, rfl⟩
      have h1 : #B₂ ≤ Cardinal.lift.{u, v} #BY := by
        simpa only [Cardinal.mk_uLift] using Cardinal.mk_le_of_surjective hsurj
      have hBY' : Cardinal.lift.{u, v} #BY ≤ (𝔠 : Cardinal.{max u v}) := by
        simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, v}.2 hBYc
      exact h1.trans hBY'
    calc #((B₁ ∪ B₂ : Set (Set (PointedCone X Y y₀)))) ≤ #B₁ + #B₂ := Cardinal.mk_union_le B₁ B₂
      _ ≤ 𝔠 + 𝔠 := add_le_add hB₁ hB₂
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le

theorem not_weightAtMostContinuum (hX : ¬WeightAtMostContinuum X) (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ¬WeightAtMostContinuum (PointedCone X Y y₀) := by
  intro hC
  obtain ⟨B, hB, hBc⟩ := hC.out
  have hemb := isEmbedding_slice (X := X) (Y := Y) (y₀ := y₀) y₁ hy₁
  have hB' : IsTopologicalBasis ((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hUB, rfl⟩
      exact (hB.isOpen hUB).preimage hemb.continuous
    · intro x W hxW hWo
      rw [hemb.isInducing.isOpen_iff] at hWo
      obtain ⟨V, hVo, rfl⟩ := hWo
      obtain ⟨U, hUB, hxU, hUV⟩ := hB.isOpen_iff.1 hVo (slice y₁ hy₁ x) hxW
      exact ⟨slice y₁ hy₁ ⁻¹' U, ⟨U, hUB, rfl⟩, hxU, preimage_mono hUV⟩
  have hcard : #((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) ≤ 𝔠 := by
    have h1 : Cardinal.lift.{max u v, u} #((fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B) ≤
        Cardinal.lift.{u, max u v} #B := by
      have hsurj : Surjective (fun U : B ↦
          (⟨slice y₁ hy₁ ⁻¹' U.val, ⟨U.val, U.property, rfl⟩⟩ :
            (fun U ↦ slice y₁ hy₁ ⁻¹' U) '' B)) := by
        rintro ⟨_, U, hU, rfl⟩
        exact ⟨⟨U, hU⟩, rfl⟩
      exact Cardinal.lift_mk_le'.2 ⟨⟨Function.surjInv hsurj, Function.injective_surjInv hsurj⟩⟩
    have h2 : Cardinal.lift.{u, max u v} #B ≤ (𝔠 : Cardinal.{max u v}) := by
      simpa only [Cardinal.lift_continuum] using Cardinal.lift_le.{u, max u v}.2 hBc
    have h3 := h1.trans h2
    rw [← Cardinal.lift_continuum.{max u v, u}] at h3
    exact Cardinal.lift_le.{max u v, u}.1 h3
  exact hX ⟨⟨_, hB', hcard⟩⟩

theorem containsBetaNat [hX : ContainsBetaNat X] (y₁ : Y) (hy₁ : y₁ ≠ y₀) :
    ContainsBetaNat (PointedCone X Y y₀) := by
  obtain ⟨f, hf⟩ := hX.out
  exact ⟨⟨slice y₁ hy₁ ∘ f, (isEmbedding_slice y₁ hy₁).comp hf⟩⟩

/-- In a `T₁` space with no nontrivial convergent sequence, every convergent sequence is
eventually constant. -/
private theorem eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence
    {Z : Type*} [TopologicalSpace Z] [T1Space Z] (hZ : ¬HasNontrivialConvergentSequence Z)
    {g : ℕ → Z} {a : Z} (hg : Tendsto g atTop (𝓝 a)) : ∀ᶠ n in atTop, g n = a := by
  classical
  by_cases hinf : (range g).Infinite
  · have hnext : ∀ (k : ℕ) (S : Finset Z), ∃ m > k, g m ∉ S := by
      intro k S
      by_contra hno
      push Not at hno
      have hsub : range g ⊆ (S : Set Z) ∪ g '' (Finset.range (k + 1) : Set ℕ) := by
        rintro _ ⟨n, rfl⟩
        by_cases hnk : k < n
        · exact Or.inl (hno n hnk)
        · exact Or.inr ⟨n, Finset.mem_range.2 (by omega), rfl⟩
      exact hinf ((S.finite_toSet.union ((Finset.range (k + 1)).finite_toSet.image _)).subset hsub)
    let buildSub : (k : ℕ) → {f : Fin (k + 1) → ℕ // StrictMono f ∧ Injective (g ∘ f)} :=
      Nat.rec ⟨fun _ ↦ 0,
        fun i j h ↦ False.elim (lt_irrefl i ((Subsingleton.elim (α := Fin 1) i j) ▸ h)),
        fun i j _ ↦ Subsingleton.elim (α := Fin 1) i j⟩
        fun k prev ↦
        let avoid : Finset Z := Finset.univ.image (fun i ↦ g (prev.val i))
        let m := Classical.choose (hnext (prev.val (Fin.last k)) avoid)
        let hm := Classical.choose_spec (hnext (prev.val (Fin.last k)) avoid)
        ⟨Fin.snoc (α := fun _ ↦ ℕ) prev.val m, by
          constructor
          · intro i j hij
            revert hij
            refine Fin.lastCases ?_ (fun i' ↦ ?_) i <;> refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · intro h; exact False.elim (lt_irrefl _ h)
            · intro h; exact False.elim (not_lt.2 (Fin.le_last _) h)
            · intro _
              simp only [Fin.snoc_castSucc, Fin.snoc_last]
              have hle : prev.val i' ≤ prev.val (Fin.last k) :=
                prev.property.1.monotone (Fin.le_last i')
              exact lt_of_le_of_lt hle hm.1
            · intro h
              simp only [Fin.snoc_castSucc]
              exact prev.property.1 (Fin.castSucc_lt_castSucc_iff.1 h)
          · intro i j heq
            revert heq
            refine Fin.lastCases ?_ (fun i' ↦ ?_) i <;> refine Fin.lastCases ?_ (fun j' ↦ ?_) j
            · intro _; rfl
            · intro h
              simp only [Function.comp_apply, Fin.snoc_last, Fin.snoc_castSucc] at h
              exact False.elim (hm.2 (Finset.mem_image.2 ⟨j', Finset.mem_univ _, h.symm⟩))
            · intro h
              simp only [Function.comp_apply, Fin.snoc_last, Fin.snoc_castSucc] at h
              exact False.elim (hm.2 (Finset.mem_image.2 ⟨i', Finset.mem_univ _, h⟩))
            · intro h
              simp only [Function.comp_apply, Fin.snoc_castSucc] at h
              exact congrArg Fin.castSucc (prev.property.2 h)⟩
    let sub : ℕ → ℕ := fun k ↦ (buildSub k).val (Fin.last k)
    have hbuild_step : ∀ (k : ℕ) (j : Fin (k + 1)),
        (buildSub (k + 1)).val (Fin.castSucc j) = (buildSub k).val j := fun k j ↦
      Fin.snoc_castSucc (α := fun _ ↦ ℕ) _ (buildSub k).val j
    have hbuild_agree : ∀ (m n : ℕ) (h : m ≤ n) (i : Fin (m + 1)),
        (buildSub n).val (Fin.castLE (Nat.succ_le_succ h) i) = (buildSub m).val i := by
      intro m n h
      induction h with
      | refl => intro i; rfl
      | @step k hk ih =>
        intro i
        exact (hbuild_step k (Fin.castLE (Nat.succ_le_succ hk) i)).trans (ih i)
    have hsub_mono : StrictMono sub := strictMono_nat_of_lt_succ fun k ↦ by
      have h1 : (buildSub (k + 1)).val (Fin.castSucc (Fin.last k)) = sub k :=
        hbuild_agree k (k + 1) (Nat.le_succ k) (Fin.last k)
      rw [← h1]
      exact (buildSub (k + 1)).property.1 (Fin.castSucc_lt_last _)
    have hsub_inj : Injective (fun k ↦ g (sub k)) := by
      intro i j hij
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : (buildSub j).val ⟨i, by omega⟩ = sub i :=
          hbuild_agree i j hlt.le (Fin.last i)
        have h2 : g ((buildSub j).val ⟨i, by omega⟩) = g ((buildSub j).val (Fin.last j)) :=
          (congrArg g h1).trans hij
        have hval := congrArg Fin.val ((buildSub j).property.2 h2)
        simp only [Fin.val_last] at hval
        omega
      · have h1 : (buildSub i).val ⟨j, by omega⟩ = sub j :=
          hbuild_agree j i hgt.le (Fin.last j)
        have h2 : g ((buildSub i).val ⟨j, by omega⟩) = g ((buildSub i).val (Fin.last i)) :=
          (congrArg g h1).trans hij.symm
        have hval := congrArg Fin.val ((buildSub i).property.2 h2)
        simp only [Fin.val_last] at hval
        omega
    exact False.elim (hZ ⟨⟨fun k ↦ g (sub k), a, hsub_inj, hg.comp hsub_mono.tendsto_atTop⟩⟩)
  · rw [Set.not_infinite] at hinf
    let F : Set Z := range g \ {a}
    have hFfin : F.Finite := hinf.subset sdiff_subset
    have hFo : IsOpen Fᶜ := hFfin.isClosed.isOpen_compl
    have haF : a ∈ Fᶜ := fun h ↦ h.2 rfl
    filter_upwards [(tendsto_nhds.1 hg) Fᶜ hFo haF] with n hn
    by_contra hne
    exact hn ⟨⟨n, rfl⟩, hne⟩

/-- If neither `X` nor `Y` has a nontrivial convergent sequence (and both are `T₁`), then neither
does `PointedCone X Y y₀`. -/
theorem not_hasNontrivialConvergentSequence [T1Space X] [T1Space Y]
    (hX : ¬HasNontrivialConvergentSequence X) (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (PointedCone X Y y₀) := by
  rintro ⟨f, z, hfinj, hftend⟩
  cases z with
  | none =>
    have hy_tend : Tendsto (fun n ↦ projY (f n)) atTop (𝓝 y₀) :=
      (continuous_projY.tendsto apex).comp hftend
    have hev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hY hy_tend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
    have h1 : f N = apex := (projY_eq_iff (f N)).1 (hN N le_rfl)
    have h2 : f (N + 1) = apex := (projY_eq_iff (f (N + 1))).1 (hN (N + 1) (Nat.le_succ N))
    exact Nat.ne_of_lt (Nat.lt_succ_self N) (hfinj (h1.trans h2.symm))
  | some p =>
    have hWo : IsOpen (range (of : X × {y : Y // y ≠ y₀} → PointedCone X Y y₀)) := by
      simpa only [image_univ] using isOpen_image_of (X := X) (Y := Y) (y₀ := y₀) isOpen_univ
    obtain ⟨N₀, hN₀⟩ := Filter.eventually_atTop.1
      ((tendsto_nhds.1 hftend) _ hWo ⟨p, rfl⟩)
    let g : ℕ → X × {y : Y // y ≠ y₀} := fun n ↦
      Classical.choose (hN₀ (N₀ + n) (Nat.le_add_right N₀ n))
    have hgf : ∀ n, of (g n) = f (N₀ + n) := fun n ↦
      Classical.choose_spec (hN₀ (N₀ + n) (Nat.le_add_right N₀ n))
    have hg_tend : Tendsto g atTop (𝓝 p) := by
      rw [isOpenEmbedding_of.isEmbedding.tendsto_nhds_iff]
      have hEq : (of ∘ g) = (fun n ↦ f (N₀ + n)) := funext hgf
      rw [hEq]
      have hshift : Tendsto (fun n ↦ N₀ + n) atTop atTop := by
        simpa only [add_comm] using tendsto_add_atTop_nat N₀
      exact hftend.comp hshift
    have hx_ev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hX
      ((continuous_fst.tendsto p).comp hg_tend)
    have hy_ev := eventually_eq_of_tendsto_of_not_hasNontrivialConvergentSequence hY
      (((continuous_subtypeVal.comp continuous_snd).tendsto p).comp hg_tend)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.1 (hx_ev.and hy_ev)
    have h1 : g M = p := Prod.ext (hM M le_rfl).1 (Subtype.ext (hM M le_rfl).2)
    have h2 : g (M + 1) = p := Prod.ext (hM (M + 1) (Nat.le_succ M)).1
      (Subtype.ext (hM (M + 1) (Nat.le_succ M)).2)
    have hfEq : f (N₀ + M) = f (N₀ + (M + 1)) := by
      rw [← hgf M, ← hgf (M + 1), h1, h2]
    have := hfinj hfEq
    omega

/-- If `PointedCone X Y y₀` is an F-space (with `X` nonempty and `Y` `T₁`), then so is `Y`,
since `Y` is a retract of `PointedCone X Y y₀` via `y ↦ quot (x₀, y)` and `projY`. -/
theorem fSpace_right [Nonempty X] [T1Space Y] [hF : FSpace (PointedCone X Y y₀)] : FSpace Y := by
  classical
  obtain ⟨x₀⟩ := ‹Nonempty X›
  let i : Y → PointedCone X Y y₀ := fun y ↦ quot (x₀, y)
  have hi : Continuous i := continuous_quot.comp (continuous_const.prodMk continuous_id)
  have hri : ∀ y : Y, projY (i y) = y := fun y ↦ by
    dsimp only [i, quot]
    split_ifs with h
    · exact h.symm
    · rfl
  refine ⟨fun f g hdisj ↦ ?_⟩
  let f' : C(PointedCone X Y y₀, ℝ) := ⟨fun z ↦ f (projY z), f.continuous.comp continuous_projY⟩
  let g' : C(PointedCone X Y y₀, ℝ) := ⟨fun z ↦ g (projY z), g.continuous.comp continuous_projY⟩
  have hdisj' : Disjoint {z | f' z ≠ 0} {z | g' z ≠ 0} :=
    Set.disjoint_left.2 fun z hfz hgz ↦ (Set.disjoint_left.1 hdisj) (a := projY z) hfz hgz
  have hcl := hF.out f' g' hdisj'
  refine Set.disjoint_left.2 fun y hfy hgy ↦ (Set.disjoint_left.1 hcl) (a := i y) ?_ ?_
  · have h1 : i y ∈ closure (i '' {w | f w ≠ 0}) :=
      image_closure_subset_closure_image hi ⟨y, hfy, rfl⟩
    exact closure_mono (by rintro _ ⟨w, hw, rfl⟩; simpa [f', hri] using hw) h1
  · have h2 : i y ∈ closure (i '' {w | g w ≠ 0}) :=
      image_closure_subset_closure_image hi ⟨y, hgy, rfl⟩
    exact closure_mono (by rintro _ ⟨w, hw, rfl⟩; simpa [g', hri] using hw) h2

end Topology

end PointedCone

/-! ## Part 4: Three Fedorchuk cones under `◇` closing the `βℕ` layer (47/47) -/

section FedorchukCones

open OrdinalCombinatorics

/-- Fixed base point of `ConnectedFedorchuk.Space h`. -/
def fedBasePt (h : Diamond) : ConnectedFedorchuk.Space h :=
  Classical.arbitrary (ConnectedFedorchuk.Space h)

/-- Existence of a second distinct point of `ConnectedFedorchuk.Space h`. -/
private theorem exists_ne_fedBasePt (h : Diamond) :
    ∃ y₁ : ConnectedFedorchuk.Space h, y₁ ≠ fedBasePt h := by
  have := ConnectedFedorchuk.instNontrivial h
  exact exists_ne (fedBasePt h)

private theorem connectedFedorchuk_not_fSpace (h : Diamond) :
    ¬FSpace (ConnectedFedorchuk.Space h) := fun hF ↦ by
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have hinf : ¬Finite (ConnectedFedorchuk.Space h) := fun hfin ↦ by
    have := ConnectedFedorchuk.instPreconnectedSpace h
    have := ConnectedFedorchuk.instNontrivial h
    have : DiscreteTopology (ConnectedFedorchuk.Space h) := Finite.instDiscreteTopology
    obtain ⟨x, y, hxy⟩ := exists_pair_ne (ConnectedFedorchuk.Space h)
    have hclop : IsClopen ({x} : Set (ConnectedFedorchuk.Space h)) :=
      ⟨isClosed_singleton, isOpen_discrete _⟩
    rcases isClopen_iff.1 hclop with hemp | hall
    · exact (Set.singleton_nonempty x).ne_empty hemp
    · exact hxy.symm (Set.mem_singleton_iff.1 (hall ▸ Set.mem_univ y))
  exact ConnectedFedorchuk.not_containsBetaNat (h := h)
    (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat hinf)

/-! ### Fedorchuk cone over `βℕ` under `◇` -/

namespace FedorchukConeBetaNat

/-- Underlying type of the Fedorchuk cone over `βℕ`. -/
def Space (h : Diamond) : Type :=
  PointedCone (Ultrafilter ℕ) (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem separableSpace {h : Diamond} : SeparableSpace (Space h) :=
  have := StoneCechNaturals.separableSpace
  have := ConnectedFedorchuk.separableSpace (h := h)
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.separableSpace

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := separableSpace (h := h)
  CompactHausdorff.separable_regular_weightAtMostContinuum

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace (h := h)
  countableChainCondition_of_separableSpace

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨⟨id, IsEmbedding.id⟩⟩
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := ConnectedFedorchuk.instT2Space h
  have := StoneCechNaturals.extremallyDisconnected
  PointedCone.not_hasNontrivialConvergentSequence
    (CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
      (X := Ultrafilter ℕ) (hF := CompactHausdorff.extremallyDisconnected_fSpace))
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeBetaNat

/-! ### Fedorchuk cone over `MeasureAlgebraStoneSpace.Space` under `◇` -/

namespace FedorchukConeMeasureAlgebra

/-- Underlying type of the Fedorchuk cone over the Stone space of the Lebesgue measure algebra. -/
def Space (h : Diamond) : Type :=
  PointedCone MeasureAlgebraStoneSpace.Space (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := MeasureAlgebraStoneSpace.compactSpace
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := MeasureAlgebraStoneSpace.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := MeasureAlgebraStoneSpace.nonempty
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_separableSpace MeasureAlgebraStoneSpace.not_separableSpace y₁ hy₁

theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := MeasureAlgebraStoneSpace.weightAtMostContinuum
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  PointedCone.weightAtMostContinuum

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.separableSpace (h := h)
  PointedCone.ccc MeasureAlgebraStoneSpace.countableChainCondition

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have := MeasureAlgebraStoneSpace.containsBetaNat
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := MeasureAlgebraStoneSpace.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    MeasureAlgebraStoneSpace.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := MeasureAlgebraStoneSpace.nonempty
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeMeasureAlgebra

/-! ### Fedorchuk cone over `MeasureAlgebraTwoToC.Space` under `◇` -/

namespace FedorchukConeMeasureAlgebraTwoToC

/-- Underlying type of the Fedorchuk cone over the Stone space of the measure algebra on
`{0, 1}^{2^𝔠}`. -/
def Space (h : Diamond) : Type :=
  PointedCone MeasureAlgebraTwoToC.Space (ConnectedFedorchuk.Space h) (fedBasePt h)

/-- Topology on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PointedCone _ _ _))

theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  have := MeasureAlgebraTwoToC.compactSpace
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.compactSpace

instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

theorem t2Space {h : Diamond} : T2Space (Space h) :=
  have := MeasureAlgebraTwoToC.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.t2Space

instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

theorem nonempty {h : Diamond} : Nonempty (Space h) := PointedCone.nonempty

theorem nontrivial {h : Diamond} : Nontrivial (Space h) :=
  have := MeasureAlgebraTwoToC.nonempty
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.nontrivial y₁ hy₁

theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.preconnectedSpace

theorem not_separableSpace {h : Diamond} : ¬SeparableSpace (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_separableSpace MeasureAlgebraTwoToC.not_separableSpace y₁ hy₁

theorem not_weightAtMostContinuum {h : Diamond} : ¬WeightAtMostContinuum (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  PointedCone.not_weightAtMostContinuum MeasureAlgebraTwoToC.not_weightAtMostContinuum y₁ hy₁

theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.separableSpace (h := h)
  PointedCone.ccc MeasureAlgebraTwoToC.countableChainCondition

theorem containsBetaNat {h : Diamond} : ContainsBetaNat (Space h) :=
  let ⟨y₁, hy₁⟩ := exists_ne_fedBasePt h
  have := MeasureAlgebraTwoToC.containsBetaNat
  PointedCone.containsBetaNat y₁ hy₁

theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬HasNontrivialConvergentSequence (Space h) :=
  have := MeasureAlgebraTwoToC.t2Space
  have := ConnectedFedorchuk.instT2Space h
  PointedCone.not_hasNontrivialConvergentSequence
    MeasureAlgebraTwoToC.not_hasNontrivialConvergentSequence
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

theorem not_fSpace {h : Diamond} : ¬FSpace (Space h) := fun hF ↦
  have := MeasureAlgebraTwoToC.nonempty
  have := ConnectedFedorchuk.instT2Space h
  connectedFedorchuk_not_fSpace h (PointedCone.fSpace_right (hF := hF))

end FedorchukConeMeasureAlgebraTwoToC

end FedorchukCones

end TopologyByExample
