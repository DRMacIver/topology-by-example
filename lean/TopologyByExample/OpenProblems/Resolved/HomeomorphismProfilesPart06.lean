/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.ZMod.Basic
public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06Engine
import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06InstancesA
import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06InstancesB
import TopologyByExample.Spaces.SparseTwin011
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06`

Group-property transfer, disjoint sums, and the 26 resolved `HomeomorphismProfiles`
open problems built from the contact engine and five concrete `BiHyperData` instances.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov, and refactored for parallel compilation by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

open TopologyByExample.Spaces TopologyByExample.OpenProblems.HomeomorphismProfiles

/-! ### Part 3: Group-property transfer, disjoint sums, and 26 open problems -/

section GroupTransfer

private theorem realizes_abelian_iff {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) :
    @AbelianHomeomorphismGroup H.G τ ↔ ∀ a b : H.G, a * b = b * a := by
  let _ := τ
  constructor
  · intro hab a b
    have h := @AbelianHomeomorphismGroup.out H.G τ hab
      (P.realizesMulLeft hR a) (P.realizesMulLeft hR b)
    have h1 := congrArg (fun f : H.G ≃ₜ H.G ↦ f 1) h
    simpa [BiHyperData.Paint.realizesMulLeft] using h1.symm
  · intro hcomm
    refine ⟨fun f g ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.realizes_homeo_eq_mulLeft hR f
    obtain ⟨b, hb⟩ := P.realizes_homeo_eq_mulLeft hR g
    ext x
    simp only [Homeomorph.trans_apply, ha, hb, ← mul_assoc, hcomm b a]

private theorem realizes_torsion_iff {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) :
    @TorsionHomeomorphismGroup H.G τ ↔ ∀ a : H.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  let _ := τ
  have hiter : ∀ (a : H.G) (n : ℕ) (x : H.G),
      (fun y : H.G ↦ a * y)^[n] x = a ^ n * x := by
    intro a n
    induction n with
    | zero => intro x; simp only [iterate_zero, id_eq, pow_zero, one_mul]
    | succ n ih => intro x; rw [Function.iterate_succ_apply', ih, pow_succ', mul_assoc]
  constructor
  · intro htor a
    obtain ⟨n, hn, hfn⟩ := @TorsionHomeomorphismGroup.out H.G τ htor (P.realizesMulLeft hR a)
    refine ⟨n, hn, ?_⟩
    have h1 := congrFun hfn 1
    change (fun y : H.G ↦ a * y)^[n] 1 = 1 at h1
    rw [hiter, mul_one] at h1
    exact h1
  · intro htor
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨a, ha⟩ := P.realizes_homeo_eq_mulLeft hR f
    obtain ⟨n, hn, han⟩ := htor a
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hfeq : (f : H.G → H.G) = fun y ↦ a * y := funext ha
    rw [hfeq, hiter, han, one_mul]; rfl

private theorem realizes_bihomogeneous_iff {H : BiHyperData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    @BihomogeneousSpace H.G τ ↔ ∀ a : H.G, a * a = 1 := by
  let _ := τ
  constructor
  · intro hbi a
    obtain ⟨f, h1, ha⟩ := @BihomogeneousSpace.out H.G τ hbi 1 a
    obtain ⟨g, hg⟩ := P.realizes_homeo_eq_mulLeft hR f
    have hg1 : g = a := by simpa [hg] using h1
    rw [hg, hg1] at ha
    exact ha
  · intro hsq
    have hcomm : ∀ a b : H.G, a * b = b * a := fun a b ↦ by
      have h1 : a * (a * b * (a * b)) * b = a * 1 * b := by rw [hsq (a * b)]
      have hlhs : a * (a * b * (a * b)) * b = (a * a) * (b * a) * (b * b) := by
        simp only [mul_assoc]
      rw [hlhs, hsq a, hsq b, one_mul, mul_one, mul_one] at h1
      exact h1.symm
    refine ⟨fun x y ↦ ⟨P.realizesMulLeft hR (y * x⁻¹), ?_, ?_⟩⟩
    · change y * x⁻¹ * x = y; simp only [inv_mul_cancel_right]
    · change y * x⁻¹ * y = x
      have hxinv : x⁻¹ = x := by
        have := congrArg (fun z ↦ x⁻¹ * z) (hsq x)
        simpa [← mul_assoc] using this.symm
      rw [hxinv, mul_assoc, hcomm x y, ← mul_assoc, hsq y, one_mul]

private theorem realizes_openOrbits {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) : @OpenOrbitsSpace H.G τ := by
  let _ := τ
  refine ⟨fun x ↦ ?_⟩
  have huniv : {y : H.G | ∃ h : H.G ≃ₜ H.G, h x = y} = Set.univ := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true]
    exact ⟨P.realizesMulLeft hR (y * x⁻¹), by change y * x⁻¹ * x = y; simp⟩
  rw [huniv]; exact isOpen_univ

private theorem realizes_finitelyManyOrbits {H : BiHyperData} {P : H.Paint}
    {τ : TopologicalSpace H.G} (hR : P.Realizes τ) : @FinitelyManyOrbitsSpace H.G τ := by
  let _ := τ
  rw [TopologyByExample.finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{1}, Set.finite_singleton 1, fun x ↦
    ⟨1, rfl, P.realizesMulLeft hR x, by change x * 1 = x; exact mul_one x⟩⟩

private theorem realizes_not_hfpp {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G}
    (hR : P.Realizes τ) : ¬@HomeomorphismFixedPointProperty H.G τ := by
  let _ := τ
  intro hfp
  obtain ⟨g, hg1⟩ := exists_ne (1 : H.G)
  obtain ⟨x, hx⟩ := @HomeomorphismFixedPointProperty.out H.G τ hfp (P.realizesMulLeft hR g)
  change g * x = x at hx
  exact hg1 (mul_right_cancel (hx.trans (one_mul x).symm))

private theorem sum_not_compactOpenHomeoGroup_of_left
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬CompactOpenHomeoGroup X) : ¬CompactOpenHomeoGroup (X ⊕ Y) := by
  intro hXY
  apply hX
  let _ : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let _ : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcont : Continuous (TopologyByExample.HomeoGroups.sumMapLeft (X := X) (Y := Y)) := by
    rw [continuous_induced_rng]
    change Continuous (fun f : X ≃ₜ X ↦
      (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hUo, rfl⟩
    by_cases hY : Set.MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · have heq : (fun f : X ≃ₜ X ↦
            (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap) ⁻¹'
              {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k K U} =
          Homeomorph.toContinuousMap ⁻¹'
            {f : C(X, X) | Set.MapsTo f (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} := by
        ext f
        simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.MapsTo, Homeomorph.coe_toContinuousMap]
        constructor
        · intro hf x hx; exact hf hx
        · intro hf z hz
          cases z with
          | inl x => exact hf hz
          | inr y => exact hY hz
      rw [heq]
      exact (ContinuousMap.isOpen_setOfPred_mapsTo
        (IsClosedEmbedding.inl.isCompact_preimage hK)
        (hUo.preimage continuous_inl)).preimage continuous_induced_dom
    · have heq : (fun f : X ≃ₜ X ↦
            (TopologyByExample.HomeoGroups.sumMapLeft (Y := Y) f).toContinuousMap) ⁻¹'
              {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k K U} = ∅ := by
        ext f
        simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
        intro hf
        exact hY fun y hy ↦ hf hy
      rw [heq]; exact isOpen_empty
  have hind : IsInducing (TopologyByExample.HomeoGroups.sumMapLeft (X := X) (Y := Y)) := by
    refine ⟨le_antisymm hcont.le_induced ?_⟩
    change _ ≤ induced Homeomorph.toContinuousMap _
    rw [ContinuousMap.compactOpen_eq, induced_generateFrom_eq]
    refine le_generateFrom ?_
    rintro _ ⟨_, ⟨K, hK, U, hUo, rfl⟩, rfl⟩
    have hopen : IsOpen (Homeomorph.toContinuousMap ⁻¹'
        {k : C(X ⊕ Y, X ⊕ Y) | Set.MapsTo k (Sum.inl '' K) (Sum.inl '' U)}) :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hK.image continuous_inl)
        (IsOpenEmbedding.inl.isOpenMap U hUo)).preimage continuous_induced_dom
    refine ⟨_, hopen, ?_⟩
    ext f
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, Set.MapsTo, Homeomorph.coe_toContinuousMap]
    constructor
    · intro hf x hx
      obtain ⟨u, hu, huf⟩ := hf ⟨x, hx, rfl⟩
      exact (Sum.inl_injective huf) ▸ hu
    · rintro hf _ ⟨x, hx, rfl⟩
      exact ⟨f x, hf hx, rfl⟩
  refine ⟨?_, ?_⟩
  · rw [hind.continuous_iff]
    have hcomp := (@CompactOpenHomeoGroup.continuous_comp (X ⊕ Y) _ hXY).comp
      ((hcont.comp continuous_fst).prodMk (hcont.comp continuous_snd))
    convert hcomp using 1
    funext ⟨f, g⟩; ext z; cases z <;> rfl
  · rw [hind.continuous_iff]
    have hsymm := (@CompactOpenHomeoGroup.continuous_symm (X ⊕ Y) _ hXY).comp hcont
    convert hsymm using 1
    funext f; ext z; cases z <;> rfl

private theorem sum_not_metrizable_of_left
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TopologicalSpace.MetrizableSpace X) : ¬TopologicalSpace.MetrizableSpace (X ⊕ Y) := by
  intro hXY
  let _ := TopologicalSpace.metrizableSpaceMetric (X ⊕ Y)
  have hmet : TopologicalSpace.MetrizableSpace X :=
    (IsEmbedding.inl (X := X) (Y := Y)).metrizableSpace
  exact hX hmet

private theorem sum_not_preconnected
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y] :
    ¬PreconnectedSpace (X ⊕ Y) := by
  intro hconn
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have hclopen : IsClopen (Set.range (Sum.inl : X → X ⊕ Y)) :=
    ⟨IsClosedEmbedding.inl.isClosed_range, IsOpenEmbedding.inl.isOpen_range⟩
  rcases isClopen_iff.mp hclopen with h | h
  · exact Set.eq_empty_iff_forall_notMem.mp h (Sum.inl x) ⟨x, rfl⟩
  · have : Sum.inr y ∈ Set.range (Sum.inl : X → X ⊕ Y) := h.symm ▸ trivial
    obtain ⟨x', hx'⟩ := this
    exact Sum.inl_ne_inr hx'

private theorem unit_properties :
    T2Space Unit ∧ PreconnectedSpace Unit ∧ CountableHomeomorphismGroup Unit ∧
    AbelianHomeomorphismGroup Unit ∧ TorsionHomeomorphismGroup Unit ∧
    CompactOpenHomeoGroup Unit ∧ OpenOrbitsSpace Unit ∧
    FinitelyManyOrbitsSpace Unit ∧ HomeomorphismFixedPointProperty Unit := by
  have _ : Subsingleton (Unit ≃ₜ Unit) := ⟨fun f g ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩
  refine ⟨inferInstance, inferInstance, ⟨inferInstance⟩,
    ⟨fun f g ↦ Homeomorph.ext fun _ ↦ Subsingleton.elim _ _⟩,
    ⟨fun f ↦ ⟨1, Nat.one_pos, funext fun _ ↦ Subsingleton.elim _ _⟩⟩,
    ?_, ⟨fun _ ↦ isOpen_discrete _⟩, ?_, ⟨fun f ↦ ⟨(), Subsingleton.elim _ _⟩⟩⟩
  · let _ : TopologicalSpace (Unit ≃ₜ Unit) := compactOpenHomeoTopology Unit
    exact ⟨continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  · rw [TopologyByExample.finitelyManyOrbitsSpace_iff_exists_finite_set]
    exact ⟨{()}, Set.finite_singleton (), fun _ ↦ ⟨(), rfl, Homeomorph.refl Unit, rfl⟩⟩

private theorem group_facts_Z :
    (∀ a b : ZData.G, a * b = b * a) ∧ ¬(∀ a : ZData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change (∀ a b : Multiplicative ℤ, a * b = b * a) ∧
    ¬(∀ a : Multiplicative ℤ, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun a b ↦ mul_comm a b, fun h ↦ ?_⟩
  obtain ⟨n, hn, hpow⟩ := h (Multiplicative.ofAdd (1 : ℤ))
  have := congrArg Multiplicative.toAdd hpow
  simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at this
  omega

private theorem group_facts_S3Z :
    ¬(∀ a b : S3ZData.G, a * b = b * a) ∧ ¬(∀ a : S3ZData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change ¬(∀ a b : S3Z, a * b = b * a) ∧ ¬(∀ a : S3Z, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have h1 := congrArg Prod.fst
      (h (Equiv.swap 0 1, Multiplicative.ofAdd 0) (Equiv.swap 1 2, Multiplicative.ofAdd 0))
    change Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 = Equiv.swap 1 2 * Equiv.swap 0 1 at h1
    revert h1; decide
  · obtain ⟨n, hn, hpow⟩ := h (1, Multiplicative.ofAdd (1 : ℤ))
    have h2 : (Multiplicative.ofAdd (1 : ℤ)) ^ n = 1 := congrArg Prod.snd hpow
    have := congrArg Multiplicative.toAdd h2
    simp only [toAdd_pow, toAdd_ofAdd, toAdd_one, nsmul_eq_mul, mul_one] at this
    omega

private theorem group_facts_B2 :
    (∀ a b : BoolSumData.G, a * b = b * a) ∧
    (∀ a : BoolSumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    (∀ a : BoolSumData.G, a * a = 1) := by
  change (∀ a b : Multiplicative B2, a * b = b * a) ∧
    (∀ a : Multiplicative B2, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    (∀ a : Multiplicative B2, a * a = 1)
  have hsq : ∀ a : Multiplicative B2, a * a = 1 := fun a ↦ by
    apply Multiplicative.toAdd.injective
    simpa [toAdd_mul] using b2_add_self (Multiplicative.toAdd a)
  exact ⟨fun a b ↦ mul_comm a b, fun a ↦ ⟨2, by omega, by rw [sq, hsq a]⟩, hsq⟩

private theorem group_facts_B3 :
    (∀ a b : Mod3SumData.G, a * b = b * a) ∧
    (∀ a : Mod3SumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    ¬(∀ a : Mod3SumData.G, a * a = 1) := by
  change (∀ a b : Multiplicative B3, a * b = b * a) ∧
    (∀ a : Multiplicative B3, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) ∧
    ¬(∀ a : Multiplicative B3, a * a = 1)
  refine ⟨fun a b ↦ mul_comm a b, fun a ↦ ⟨3, by omega, ?_⟩, fun h ↦ ?_⟩
  · apply Multiplicative.toAdd.injective
    simp only [toAdd_pow, toAdd_one]
    ext k
    simp only [Finsupp.coe_nsmul, Pi.smul_apply, Finsupp.coe_zero, Pi.zero_apply]
    generalize Multiplicative.toAdd a k = z
    fin_cases z <;> decide
  · have h1 := congrArg (fun x : Multiplicative B3 ↦ Multiplicative.toAdd x 0)
      (h (Multiplicative.ofAdd (e3 0)))
    simp only [toAdd_mul, toAdd_ofAdd, toAdd_one, Finsupp.coe_add, Pi.add_apply, e3,
      Finsupp.single_eq_same, Finsupp.coe_zero, Pi.zero_apply] at h1
    revert h1; decide

private theorem group_facts_S3Sum :
    ¬(∀ a b : S3SumData.G, a * b = b * a) ∧
    (∀ a : S3SumData.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) := by
  change ¬(∀ a b : S3Sum, a * b = b * a) ∧ (∀ a : S3Sum, ∃ n : ℕ, 0 < n ∧ a ^ n = 1)
  refine ⟨fun h ↦ ?_, fun a ↦ ⟨6, by omega, ?_⟩⟩
  · have h1 := congrArg (fun z : S3Sum ↦ z.val 0)
      (h (s3Single 0 (Equiv.swap 0 1)) (s3Single 0 (Equiv.swap 1 2)))
    change Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 = Equiv.swap 1 2 * Equiv.swap 0 1 at h1
    revert h1; decide
  · refine Subtype.ext (funext fun k ↦ ?_)
    have hpow : ∀ (n : ℕ), (a ^ n).val k = (a.val k) ^ n := by
      intro n; induction n with
      | zero => rfl
      | succ n ih =>
        rw [pow_succ, pow_succ]
        change (a ^ n).val k * a.val k = _
        rw [ih]
    rw [hpow]
    change (a.val k) ^ 6 = (1 : S3)
    generalize a.val k = σ
    revert σ; decide

private theorem sum_d3_of_realizes
    {H₁ H₂ : BiHyperData} {P₁ : H₁.Paint} {P₂ : H₂.Paint}
    {τ₁ : TopologicalSpace H₁.G} {τ₂ : TopologicalSpace H₂.G}
    (hR₁ : P₁.Realizes τ₁) (hR₂ : P₂.Realizes τ₂)
    (hnotIso : ¬Nonempty (@Homeomorph H₁.G H₂.G τ₁ τ₂)) :
    let _ := τ₁
    let _ := τ₂
    T2Space (H₁.G ⊕ H₂.G) ∧
    ¬PreconnectedSpace (H₁.G ⊕ H₂.G) ∧
    ¬TopologicalSpace.MetrizableSpace (H₁.G ⊕ H₂.G) ∧
    ¬HomogeneousSpace (H₁.G ⊕ H₂.G) ∧
    OpenOrbitsSpace (H₁.G ⊕ H₂.G) ∧
    FinitelyManyOrbitsSpace (H₁.G ⊕ H₂.G) ∧
    CountableHomeomorphismGroup (H₁.G ⊕ H₂.G) ∧
    ¬HomeomorphismFixedPointProperty (H₁.G ⊕ H₂.G) ∧
    (∀ h : (H₁.G ⊕ H₂.G) ≃ₜ (H₁.G ⊕ H₂.G), h '' Set.range Sum.inl = Set.range Sum.inl) := by
  let _ := τ₁
  let _ := τ₂
  have _ : T2Space H₁.G := P₁.realizes_t2 hR₁
  have _ : T2Space H₂.G := P₂.realizes_t2 hR₂
  have _ : PreconnectedSpace H₁.G := P₁.realizes_connected hR₁
  have _ : PreconnectedSpace H₂.G := P₂.realizes_connected hR₂
  have _ : OpenOrbitsSpace H₁.G := realizes_openOrbits hR₁
  have _ : OpenOrbitsSpace H₂.G := realizes_openOrbits hR₂
  have _ : FinitelyManyOrbitsSpace H₁.G := realizes_finitelyManyOrbits hR₁
  have _ : FinitelyManyOrbitsSpace H₂.G := realizes_finitelyManyOrbits hR₂
  have _ : CountableHomeomorphismGroup H₁.G := P₁.realizes_countableHomeo hR₁
  have _ : CountableHomeomorphismGroup H₂.G := P₂.realizes_countableHomeo hR₂
  have hinv : ∀ h : (H₁.G ⊕ H₂.G) ≃ₜ (H₁.G ⊕ H₂.G),
      h '' Set.range Sum.inl = Set.range Sum.inl :=
    TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_not_homeomorph
      (not_nonempty_iff.mp hnotIso)
  exact ⟨inferInstance, sum_not_preconnected,
    sum_not_metrizable_of_left (P₁.realizes_not_metrizable hR₁),
    TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_openOrbits,
    TopologyByExample.HomeoGroups.sum_finitelyManyOrbits,
    TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_not_hfpp_of_both (realizes_not_hfpp hR₁)
      (realizes_not_hfpp hR₂), hinv⟩

private theorem sum_d3_of_unit
    {H : BiHyperData} {P : H.Paint} {τ : TopologicalSpace H.G} (hR : P.Realizes τ) :
    let _ := τ
    T2Space (H.G ⊕ Unit) ∧
    ¬PreconnectedSpace (H.G ⊕ Unit) ∧
    ¬TopologicalSpace.MetrizableSpace (H.G ⊕ Unit) ∧
    ¬HomogeneousSpace (H.G ⊕ Unit) ∧
    OpenOrbitsSpace (H.G ⊕ Unit) ∧
    FinitelyManyOrbitsSpace (H.G ⊕ Unit) ∧
    CountableHomeomorphismGroup (H.G ⊕ Unit) ∧
    HomeomorphismFixedPointProperty (H.G ⊕ Unit) ∧
    (∀ h : (H.G ⊕ Unit) ≃ₜ (H.G ⊕ Unit), h '' Set.range Sum.inl = Set.range Sum.inl) := by
  let _ := τ
  have _ : T2Space H.G := P.realizes_t2 hR
  have _ : PreconnectedSpace H.G := P.realizes_connected hR
  have _ : OpenOrbitsSpace H.G := realizes_openOrbits hR
  have _ : FinitelyManyOrbitsSpace H.G := realizes_finitelyManyOrbits hR
  have _ : CountableHomeomorphismGroup H.G := P.realizes_countableHomeo hR
  obtain ⟨_, _, hUcnt, _, _, _, hUoo, hUfo, hUfp⟩ := unit_properties
  have hnotIso : ¬Nonempty (H.G ≃ₜ Unit) := fun ⟨e⟩ ↦ by
    obtain ⟨g, hg⟩ := exists_ne (1 : H.G)
    exact hg (e.injective (Subsingleton.elim _ _))
  have hinv : ∀ h : (H.G ⊕ Unit) ≃ₜ (H.G ⊕ Unit),
      h '' Set.range Sum.inl = Set.range Sum.inl :=
    TopologyByExample.HomeoGroups.sum_preserves_inl_of_connected_not_homeomorph
      (not_nonempty_iff.mp hnotIso)
  exact ⟨inferInstance, sum_not_preconnected,
    sum_not_metrizable_of_left (P.realizes_not_metrizable hR),
    TopologyByExample.HomeoGroups.sum_not_homogeneous_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_openOrbits,
    TopologyByExample.HomeoGroups.sum_finitelyManyOrbits,
    TopologyByExample.HomeoGroups.sum_countableHomeo_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_hfpp_of_right_of_inv hinv, hinv⟩

private theorem not_homeo_of_ab {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬AbelianHomeomorphismGroup X) (hY : AbelianHomeomorphismGroup Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun f g ↦ by
    have h := @AbelianHomeomorphismGroup.out Y _ hY
      (e.symm.trans (f.trans e)) (e.symm.trans (g.trans e))
    ext x
    have hx := congrArg (fun k : Y ≃ₜ Y ↦ e.symm (k (e x))) h
    simpa using hx⟩

private theorem not_homeo_of_tor {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬TorsionHomeomorphismGroup X) (hY : TorsionHomeomorphismGroup Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun f ↦ by
    obtain ⟨n, hn, hiter⟩ := @TorsionHomeomorphismGroup.out Y _ hY (e.symm.trans (f.trans e))
    refine ⟨n, hn, funext fun x ↦ ?_⟩
    have hsemi : Function.Semiconj (e : X → Y) (f : X → X) (e.symm.trans (f.trans e)) :=
      fun z ↦ by simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply]
    have hx := congrFun hiter (e x)
    rw [← hsemi.iterate_right n x] at hx
    exact e.injective hx⟩

private theorem not_homeo_of_bi {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬BihomogeneousSpace X) (hY : BihomogeneousSpace Y) : ¬Nonempty (X ≃ₜ Y) :=
  fun ⟨e⟩ ↦ hX ⟨fun x₁ x₂ ↦ by
    obtain ⟨k, hk1, hk2⟩ := @BihomogeneousSpace.out Y _ hY (e x₁) (e x₂)
    exact ⟨e.trans (k.trans e.symm), by simp [hk1], by simp [hk2]⟩⟩

end GroupTransfer

/-! #### The 10 D4 Uniquely Homogeneous Profiles -/

/-- `TBE-OP-6247`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian nontorsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`S₃ × ℤ` thin contact topology). -/
public theorem op6247 : HomeomorphismProfile00100010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨S3ZData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h),
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6248`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian nontorsion homeomorphism group, compact-open topological group, and no CDH
(`S₃ × ℤ` coarse contact topology). -/
public theorem op6248 : HomeomorphismProfile00100110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  have hR := P.coarse_realizes
  exact ⟨S3ZData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h),
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6251`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian torsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`⨁ S₃` thin contact topology). -/
public theorem op6251 : HomeomorphismProfile00101010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨S3SumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h),
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2,
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6253`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
nonabelian torsion homeomorphism group, compact-open topological group, and no CDH
(`⨁ S₃` coarse contact topology). -/
public theorem op6253 : HomeomorphismProfile00101110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  have hR := P.coarse_realizes
  exact ⟨S3SumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h),
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2,
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6255`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian nontorsion homeomorphism group, discontinuous compact-open operations, and no CDH
(`ℤ` thin contact topology). -/
public theorem op6255 : HomeomorphismProfile00110010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨ZData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_Z.1,
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6256`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian nontorsion homeomorphism group, compact-open topological group, and no CDH
(`ℤ` coarse contact topology). -/
public theorem op6256 : HomeomorphismProfile00110110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  have hR := P.coarse_realizes
  exact ⟨ZData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_Z.1,
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6259`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian torsion non-bihomogeneous homeomorphism group, discontinuous compact-open operations, and
no CDH (`⨁ ℤ/3` thin contact topology). -/
public theorem op6259 : HomeomorphismProfile00111010011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨Mod3SumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B3.1,
    (realizes_torsion_iff hR).mpr group_facts_B3.2.1,
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR).mp h),
    hnotCohg, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6262`: Noncompact nonmetrizable Hausdorff uniquely homogeneous bihomogeneous space with
countable abelian torsion homeomorphism group, discontinuous compact-open operations, no CDH, and
no topological group structure (`⨁ ℤ/2` thin contact topology). -/
public theorem op6262 : HomeomorphismProfile00111011011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ, hR, hnotCohg⟩ := P.exists_thin_not_cohg
  exact ⟨BoolSumData.G, τ, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B2.1,
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1,
    (realizes_bihomogeneous_iff hR).mpr group_facts_B2.2.2,
    hnotCohg, P.realizes_not_cdh hR, P.realizes_not_admitsGroup hR⟩

/-- `TBE-OP-6264`: Noncompact nonmetrizable Hausdorff uniquely homogeneous space with countable
abelian torsion non-bihomogeneous homeomorphism group, compact-open topological group, and no CDH
(`⨁ ℤ/3` coarse contact topology). -/
public theorem op6264 : HomeomorphismProfile00111110011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint Mod3SumData
  have hR := P.coarse_realizes
  exact ⟨Mod3SumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B3.1,
    (realizes_torsion_iff hR).mpr group_facts_B3.2.1,
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR).mp h),
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR⟩

/-- `TBE-OP-6266`: Noncompact nonmetrizable Hausdorff uniquely homogeneous bihomogeneous space with
countable abelian torsion homeomorphism group, compact-open topological group, no CDH, and no
topological group structure (`⨁ ℤ/2` coarse contact topology). -/
public theorem op6266 : HomeomorphismProfile00111111011100001101000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  have hR := P.coarse_realizes
  exact ⟨BoolSumData.G, P.coarseTop, P.realizes_uniquelyHomogeneous hR, P.realizes_not_compact hR,
    P.realizes_t2 hR, P.realizes_not_metrizable hR, P.realizes_countableHomeo hR,
    (realizes_abelian_iff hR).mpr group_facts_B2.1,
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1,
    (realizes_bihomogeneous_iff hR).mpr group_facts_B2.2.2,
    P.coarse_compactOpenHomeoGroup, P.realizes_not_cdh hR, P.realizes_not_admitsGroup hR⟩

/-! #### The 16 D3 Disconnected Open-Orbits Profiles -/

/-- `TBE-OP-6373`: `X(S₃ × ℤ, thin) ⊕ X(ℤ, thin)`. -/
public theorem op6373 : HomeomorphismProfile00100000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₂).mpr group_facts_Z.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR₁).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, _⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3ZData.G ⊕ ZData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6374`: `X(S₃ × ℤ, thin) ⊕ Unit`. -/
public theorem op6374 : HomeomorphismProfile00100000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have hnotAb : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h)
  have hnotTor : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, _⟩ := sum_d3_of_unit hR
  exact ⟨S3ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6391`: `X(S₃ × ℤ, coarse) ⊕ X(ℤ, coarse)`. -/
public theorem op6391 : HomeomorphismProfile00100100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3ZData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint ZData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₂).mpr group_facts_Z.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR₁).mp h)
  have _ : CompactOpenHomeoGroup S3ZData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup ZData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3ZData.G ⊕ ZData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6392`: `X(S₃ × ℤ, coarse) ⊕ Unit`. -/
public theorem op6392 : HomeomorphismProfile00100100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3ZData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have hnotAb : ¬AbelianHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.1 ((realizes_abelian_iff hR).mp h)
  have hnotTor : ¬TorsionHomeomorphismGroup S3ZData.G :=
    fun h ↦ group_facts_S3Z.2 ((realizes_torsion_iff hR).mp h)
  have _ : CompactOpenHomeoGroup S3ZData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6409`: `X(⨁ S₃, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6409 : HomeomorphismProfile00101000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6410`: `X(⨁ S₃, thin) ⊕ Unit`. -/
public theorem op6410 : HomeomorphismProfile00101000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have hnotAb : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h)
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3SumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6425`: `X(⨁ S₃, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6425 : HomeomorphismProfile00101100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint S3SumData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have hnotAb₁ : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR₁).mp h)
  have hAb₂ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have _ : CompactOpenHomeoGroup S3SumData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_ab hnotAb₁ hAb₂)
  exact ⟨S3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb₁ (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6426`: `X(⨁ S₃, coarse) ⊕ Unit`. -/
public theorem op6426 : HomeomorphismProfile00101100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint S3SumData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have hnotAb : ¬AbelianHomeomorphismGroup S3SumData.G :=
    fun h ↦ group_facts_S3Sum.1 ((realizes_abelian_iff hR).mp h)
  have _ : TorsionHomeomorphismGroup S3SumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_S3Sum.2
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  have _ : CompactOpenHomeoGroup S3SumData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨S3SumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    fun h ↦ hnotAb (@TopologyByExample.HomeoGroups.sum_abelian_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6441`: `X(ℤ, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6441 : HomeomorphismProfile00110000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₁).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR₁).mp h)
  have hTor₂ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_tor hnotTor₁ hTor₂)
  exact ⟨ZData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6442`: `X(ℤ, thin) ⊕ Unit`. -/
public theorem op6442 : HomeomorphismProfile00110000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have hnotTor : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h)
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6449`: `X(ℤ, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6449 : HomeomorphismProfile00110100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint ZData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR₁).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have hnotTor₁ : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR₁).mp h)
  have hTor₂ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have _ : CompactOpenHomeoGroup ZData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_tor hnotTor₁ hTor₂)
  exact ⟨ZData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor₁ (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6450`: `X(ℤ, coarse) ⊕ Unit`. -/
public theorem op6450 : HomeomorphismProfile00110100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint ZData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have _ : AbelianHomeomorphismGroup ZData.G := (realizes_abelian_iff hR).mpr group_facts_Z.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have hnotTor : ¬TorsionHomeomorphismGroup ZData.G :=
    fun h ↦ group_facts_Z.2 ((realizes_torsion_iff hR).mp h)
  have _ : CompactOpenHomeoGroup ZData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨ZData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    fun h ↦ hnotTor (@TopologyByExample.HomeoGroups.sum_torsion_reflects _ _ _ _ h).1,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6457`: `X(⨁ ℤ/3, thin) ⊕ X(⨁ ℤ/2, thin)`. -/
public theorem op6457 : HomeomorphismProfile00111000001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨τ₁, hR₁, hnotC₁⟩ := P₁.exists_thin_not_cohg
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ₂, hR₂, _⟩ := P₂.exists_thin_not_cohg
  let _ := τ₁; let _ := τ₂
  have _ : AbelianHomeomorphismGroup Mod3SumData.G :=
    (realizes_abelian_iff hR₁).mpr group_facts_B3.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup Mod3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_B3.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have hnotBi₁ : ¬BihomogeneousSpace Mod3SumData.G :=
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR₁).mp h)
  have hBi₂ : BihomogeneousSpace BoolSumData.G :=
    (realizes_bihomogeneous_iff hR₂).mpr group_facts_B2.2.2
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_bi hnotBi₁ hBi₂)
  exact ⟨Mod3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC₁, hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6458`: `X(⨁ ℤ/2, thin) ⊕ Unit`. -/
public theorem op6458 : HomeomorphismProfile00111000001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  obtain ⟨τ, hR, hnotC⟩ := P.exists_thin_not_cohg
  let _ := τ
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR).mpr group_facts_B2.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨BoolSumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    sum_not_compactOpenHomeoGroup_of_left hnotC, hfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6465`: `X(⨁ ℤ/3, coarse) ⊕ X(⨁ ℤ/2, coarse)`. -/
public theorem op6465 : HomeomorphismProfile00111100001100001100000 := by
  obtain ⟨P₁⟩ := BiHyperData.exists_paint Mod3SumData
  obtain ⟨P₂⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P₁.coarseTop; let _ := P₂.coarseTop
  have hR₁ := P₁.coarse_realizes; have hR₂ := P₂.coarse_realizes
  have _ : AbelianHomeomorphismGroup Mod3SumData.G :=
    (realizes_abelian_iff hR₁).mpr group_facts_B3.1
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR₂).mpr group_facts_B2.1
  have _ : TorsionHomeomorphismGroup Mod3SumData.G :=
    (realizes_torsion_iff hR₁).mpr group_facts_B3.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR₂).mpr group_facts_B2.2.1
  have hnotBi₁ : ¬BihomogeneousSpace Mod3SumData.G :=
    fun h ↦ group_facts_B3.2.2 ((realizes_bihomogeneous_iff hR₁).mp h)
  have hBi₂ : BihomogeneousSpace BoolSumData.G :=
    (realizes_bihomogeneous_iff hR₂).mpr group_facts_B2.2.2
  have _ : CompactOpenHomeoGroup Mod3SumData.G := P₁.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup BoolSumData.G := P₂.coarse_compactOpenHomeoGroup
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hnfp, hinv⟩ :=
    sum_d3_of_realizes hR₁ hR₂ (not_homeo_of_bi hnotBi₁ hBi₂)
  exact ⟨Mod3SumData.G ⊕ BoolSumData.G, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hnfp, ht2, hnc, hnm, hnh, hoo⟩

/-- `TBE-OP-6466`: `X(⨁ ℤ/2, coarse) ⊕ Unit`. -/
public theorem op6466 : HomeomorphismProfile00111100001110001100000 := by
  obtain ⟨P⟩ := BiHyperData.exists_paint BoolSumData
  let _ := P.coarseTop
  have hR := P.coarse_realizes
  have _ : AbelianHomeomorphismGroup BoolSumData.G :=
    (realizes_abelian_iff hR).mpr group_facts_B2.1
  have _ : AbelianHomeomorphismGroup Unit := unit_properties.2.2.2.1
  have _ : TorsionHomeomorphismGroup BoolSumData.G :=
    (realizes_torsion_iff hR).mpr group_facts_B2.2.1
  have _ : TorsionHomeomorphismGroup Unit := unit_properties.2.2.2.2.1
  have _ : CompactOpenHomeoGroup BoolSumData.G := P.coarse_compactOpenHomeoGroup
  have _ : CompactOpenHomeoGroup Unit := unit_properties.2.2.2.2.2.1
  obtain ⟨ht2, hnc, hnm, hnh, hoo, hfo, hcnt, hfp, hinv⟩ := sum_d3_of_unit hR
  exact ⟨BoolSumData.G ⊕ Unit, inferInstance, hcnt, hfo,
    TopologyByExample.HomeoGroups.sum_abelian_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_torsion_of_inv hinv,
    TopologyByExample.HomeoGroups.sum_compactOpenHomeoGroup_of_inv hinv,
    hfp, ht2, hnc, hnm, hnh, hoo⟩


end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
