/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Katowice
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.MapConsequences
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.QuotientImplications
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Round 4 Frontier Theorems (Harvested from `pilot_k45`)

General ZFC theorems harvested from the Wave 2 `pilot_k45` evaluation audit:
1. Locally path-connected topological group that is not locally injectively path-connected has a
   discrete Kolmogorov quotient, and therefore is paracompact, extremally disconnected,
   pseudometrizable, Alexandrov discrete, and ultranormal.
2. Locally finite, paracompact, pseudocompact ⇒ countable.
3. GO-space, locally simply connected, torsion homeomorphism group ⇒ finite.
4. GO-space, σ-connected, locally pseudometrizable ⇒ density at most `𝔠`.
5. Countable GO-space without isolated points ⇒ strongly locally homogeneous.
6. σ-compact, extremally disconnected, countable π-character ⇒ countable chain condition;
   with Hausdorff separation ⇒ cardinality at most `2 ^ 𝔠`.
7. Finite Cantor–Bendixson rank, hereditarily paracompact, locally compact, Hausdorff ⇒ proximal.
8. Normal, finite Cantor–Bendixson rank ⇒ ultranormal; with open path components and the
   countable chain condition ⇒ `k`-Rothberger.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

universe u

/-! ### 1. Locally path-connected topological groups without local injective paths -/

private theorem discrete_separationQuotient_of_exists_open_singleton
    {X : Type u} [TopologicalSpace X] [hG : AdmitsTopologicalGroupStructure X]
    {z : SeparationQuotient X} (hz : IsOpen ({z} : Set (SeparationQuotient X))) :
    DiscreteTopology (SeparationQuotient X) := by
  obtain ⟨_, _⟩ := hG.out
  obtain ⟨a, rfl⟩ := SeparationQuotient.surjective_mk z
  refine discreteTopology_iff_isOpen_singleton.mpr fun y ↦ ?_
  obtain ⟨b, rfl⟩ := SeparationQuotient.surjective_mk y
  let e : X ≃ₜ X := Homeomorph.mulLeft (a * b⁻¹)
  have heb : e b = a := inv_mul_cancel_right a b
  have hpre : IsOpen (SeparationQuotient.mk ⁻¹'
      ({SeparationQuotient.mk b} : Set (SeparationQuotient X))) := by
    have heq : SeparationQuotient.mk ⁻¹'
        ({SeparationQuotient.mk b} : Set (SeparationQuotient X)) =
        e ⁻¹' (SeparationQuotient.mk ⁻¹'
          ({SeparationQuotient.mk a} : Set (SeparationQuotient X))) := by
      ext w
      simp only [mem_preimage, mem_singleton_iff, SeparationQuotient.mk_eq_mk]
      rw [← heb]
      exact e.isInducing.inseparable_iff.symm
    rw [heq]
    exact (hz.preimage SeparationQuotient.continuous_mk).preimage e.continuous
  have himg : SeparationQuotient.mk ''
      (SeparationQuotient.mk ⁻¹'
        ({SeparationQuotient.mk b} : Set (SeparationQuotient X))) =
      {SeparationQuotient.mk b} :=
    image_preimage_eq _ SeparationQuotient.surjective_mk
  rw [← himg]
  exact SeparationQuotient.isOpenMap_mk _ hpre

/-- A locally path-connected topological group that is not locally injectively path-connected
has a discrete Kolmogorov quotient. -/
theorem discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [hG : AdmitsTopologicalGroupStructure X] [hLPC : LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    DiscreteTopology (SeparationQuotient X) := by
  classical
  obtain ⟨_, _⟩ := hG.out
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have : LocallyPathConnectedSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyPathConnectedSpace_iff.2 hLPC
  have hK_LIPC : LocallyInjectivelyPathConnectedSpace (SeparationQuotient X) :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  have hIso : ∃ z : SeparationQuotient X, IsOpen ({z} : Set (SeparationQuotient X)) := by
    by_contra hNoIso
    push Not at hNoIso
    apply hNL
    refine ⟨fun x U hU hx ↦ ?_⟩
    obtain ⟨W, hWo, hxW, hWU, hWipc⟩ := hK_LIPC.exists_open (SeparationQuotient.mk x)
      (SeparationQuotient.mk '' U) (SeparationQuotient.isOpenMap_mk U hU)
      (mem_image_of_mem _ hx)
    refine ⟨SeparationQuotient.mk ⁻¹' W, hWo.preimage SeparationQuotient.continuous_mk, hxW,
      ?_, ?_⟩
    · rw [← SeparationQuotient.preimage_image_mk_open hU]
      exact preimage_mono hWU
    · refine ⟨fun a b hab ↦ ?_⟩
      by_cases hmk : SeparationQuotient.mk a.val = SeparationQuotient.mk b.val
      · let a' : W := ⟨SeparationQuotient.mk a.val, a.property⟩
        have hneW : ∃ c' : W, c' ≠ a' := by
          by_contra hnone
          have hWeq : W = {SeparationQuotient.mk a.val} := by
            ext z
            simp only [mem_singleton_iff]
            constructor
            · intro hz
              by_contra hza
              exact hnone ⟨⟨z, hz⟩, fun h ↦ hza (congrArg Subtype.val h)⟩
            · rintro rfl
              exact a.property
          exact hNoIso (SeparationQuotient.mk a.val) (hWeq ▸ hWo)
        obtain ⟨c', hc'⟩ := hneW
        obtain ⟨γ, hγinj⟩ := hWipc.exists_injective_path a' c' hc'.symm
        let g : X := a.val⁻¹ * b.val
        have hg_ne : g ≠ 1 := by
          intro hg1
          apply hab
          apply Subtype.ext
          have hba : a.val * g = b.val := mul_inv_cancel_left a.val b.val
          rw [hg1, mul_one] at hba
          exact hba
        have hg_insep : Inseparable (1 : X) g := by
          have hab_insep : Inseparable a.val b.val := SeparationQuotient.mk_eq_mk.mp hmk
          have h1 : Inseparable (a.val⁻¹ * a.val) (a.val⁻¹ * b.val) :=
            hab_insep.map (Homeomorph.mulLeft a.val⁻¹).continuous
          rwa [inv_mul_cancel] at h1
        have hmk_mul : ∀ z : X, SeparationQuotient.mk (z * g) = SeparationQuotient.mk z := by
          intro z
          have h1 : Inseparable (z * 1) (z * g) :=
            hg_insep.map (Homeomorph.mulLeft z).continuous
          rw [mul_one] at h1
          exact (SeparationQuotient.mk_eq_mk.mpr h1).symm
        let sec : W → X := fun w ↦
          if w = a' then a.val else KolmogorovQuotient.mkSection w.val
        have hsec_mk : ∀ w : W, SeparationQuotient.mk (sec w) = w.val := by
          intro w
          dsimp only [sec]
          split_ifs with hw
          · subst hw
            rfl
          · exact KolmogorovQuotient.mk_mkSection w.val
        let q : Path a' a' := γ.trans γ.symm
        let f : unitInterval → X := fun t ↦
          if (t : ℝ) ≤ 1 / 2 then sec (q t) else sec (q t) * g
        have hf_mk : ∀ t : unitInterval, SeparationQuotient.mk (f t) = (q t).val := by
          intro t
          dsimp only [f]
          split_ifs
          · exact hsec_mk (q t)
          · exact (hmk_mul _).trans (hsec_mk (q t))
        have hf_mem : ∀ t : unitInterval, f t ∈ SeparationQuotient.mk ⁻¹' W := fun t ↦ by
          change SeparationQuotient.mk (f t) ∈ W
          rw [hf_mk t]
          exact (q t).property
        have hf_cont : Continuous f := by
          rw [SeparationQuotient.isInducing_mk.continuous_iff]
          have hcomp : SeparationQuotient.mk ∘ f = fun t ↦ (q t).val := funext hf_mk
          rw [hcomp]
          exact continuous_subtypeVal.comp q.continuous
        have h0le : ((0 : unitInterval) : ℝ) ≤ 1 / 2 := by
          rw [Set.Icc.coe_zero]
          exact le_of_lt one_half_pos
        have h1nle : ¬ ((1 : unitInterval) : ℝ) ≤ 1 / 2 := by
          rw [Set.Icc.coe_one]
          exact not_le.mpr one_half_lt_one
        have hf0 : f 0 = a.val := by
          dsimp only [f]
          rw [ite_eq_left h0le, q.source]
          dsimp only [sec]
          rw [ite_eq_left (rfl : a' = a')]
        have hf1 : f 1 = b.val := by
          dsimp only [f]
          rw [ite_eq_right h1nle, q.target]
          dsimp only [sec]
          rw [ite_eq_left (rfl : a' = a')]
          exact mul_inv_cancel_left a.val b.val
        have htwo : (2 : ℝ) ≠ 0 := ne_of_gt zero_lt_two
        refine ⟨⟨⟨fun t ↦ ⟨f t, hf_mem t⟩, hf_cont.subtype_mk hf_mem⟩,
          Subtype.ext hf0, Subtype.ext hf1⟩, ?_⟩
        intro s t hst
        have hfst : f s = f t := congrArg Subtype.val hst
        have hqst : q s = q t := by
          apply Subtype.ext
          rw [← hf_mk s, ← hf_mk t, hfst]
        by_cases hs : (s : ℝ) ≤ 1 / 2 <;> by_cases ht : (t : ℝ) ≤ 1 / 2
        · have hqs : q s = γ ⟨2 * (s : ℝ),
              (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨s.property.1, hs⟩⟩ := by
            dsimp only [q]
            rw [Path.trans_apply, dite_eq_left hs]
          have hqt : q t = γ ⟨2 * (t : ℝ),
              (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, ht⟩⟩ := by
            dsimp only [q]
            rw [Path.trans_apply, dite_eq_left ht]
          have harg := hγinj (hqs.symm.trans (hqst.trans hqt))
          have hval : 2 * (s : ℝ) = 2 * (t : ℝ) := congrArg Subtype.val harg
          exact Subtype.ext (mul_left_cancel₀ htwo hval)
        · dsimp only [f] at hfst
          rw [ite_eq_left hs, ite_eq_right ht, hqst] at hfst
          have h1g : (1 : X) = g :=
            mul_left_cancel ((mul_one (sec (q t))).trans hfst)
          exact False.elim (hg_ne h1g.symm)
        · dsimp only [f] at hfst
          rw [ite_eq_right hs, ite_eq_left ht, hqst] at hfst
          have hg1 : g = (1 : X) :=
            mul_left_cancel (hfst.trans (mul_one (sec (q t))).symm)
          exact False.elim (hg_ne hg1)
        · have hqs : q s = γ (unitInterval.symm ⟨2 * (s : ℝ) - 1,
              unitInterval.two_mul_sub_one_mem_iff.2 ⟨(not_le.1 hs).le, s.property.2⟩⟩) := by
            dsimp only [q]
            rw [Path.trans_apply, dite_eq_right hs]
            exact Path.symm_apply γ _
          have hqt : q t = γ (unitInterval.symm ⟨2 * (t : ℝ) - 1,
              unitInterval.two_mul_sub_one_mem_iff.2 ⟨(not_le.1 ht).le, t.property.2⟩⟩) := by
            dsimp only [q]
            rw [Path.trans_apply, dite_eq_right ht]
            exact Path.symm_apply γ _
          have harg := hγinj (hqs.symm.trans (hqst.trans hqt))
          have harg' := congrArg unitInterval.symm harg
          rw [unitInterval.symm_symm, unitInterval.symm_symm] at harg'
          have hval : 2 * (s : ℝ) - 1 = 2 * (t : ℝ) - 1 := congrArg Subtype.val harg'
          exact Subtype.ext (mul_left_cancel₀ htwo (sub_left_inj.mp hval))
      · let a' : W := ⟨SeparationQuotient.mk a.val, a.property⟩
        let b' : W := ⟨SeparationQuotient.mk b.val, b.property⟩
        have ha'b' : a' ≠ b' := fun h ↦ hmk (congrArg Subtype.val h)
        obtain ⟨γ, hγinj⟩ := hWipc.exists_injective_path a' b' ha'b'
        let f : unitInterval → X := fun t ↦
          if t = 0 then a.val else if t = 1 then b.val else
            KolmogorovQuotient.mkSection (γ t).val
        have hf_mk : ∀ t : unitInterval, SeparationQuotient.mk (f t) = (γ t).val := by
          intro t
          dsimp only [f]
          split_ifs with h0 h1
          · subst h0
            exact (congrArg Subtype.val γ.source).symm
          · subst h1
            exact (congrArg Subtype.val γ.target).symm
          · exact KolmogorovQuotient.mk_mkSection (γ t).val
        have hf_mem : ∀ t : unitInterval, f t ∈ SeparationQuotient.mk ⁻¹' W := fun t ↦ by
          change SeparationQuotient.mk (f t) ∈ W
          rw [hf_mk t]
          exact (γ t).property
        have hf_cont : Continuous f := by
          rw [SeparationQuotient.isInducing_mk.continuous_iff]
          have hcomp : SeparationQuotient.mk ∘ f = fun t ↦ (γ t).val := funext hf_mk
          rw [hcomp]
          exact continuous_subtypeVal.comp γ.continuous
        have h10 : (1 : unitInterval) ≠ (0 : unitInterval) := by
          intro h
          have h' : ((1 : unitInterval) : ℝ) = ((0 : unitInterval) : ℝ) := congrArg Subtype.val h
          rw [Set.Icc.coe_one, Set.Icc.coe_zero] at h'
          exact one_ne_zero h'
        have hf0 : f 0 = a.val := by
          dsimp only [f]
          rw [ite_eq_left (rfl : (0 : unitInterval) = 0)]
        have hf1 : f 1 = b.val := by
          dsimp only [f]
          rw [ite_eq_right h10, ite_eq_left (rfl : (1 : unitInterval) = 1)]
        refine ⟨⟨⟨fun t ↦ ⟨f t, hf_mem t⟩, hf_cont.subtype_mk hf_mem⟩,
          Subtype.ext hf0, Subtype.ext hf1⟩, ?_⟩
        intro s t hst
        have hfst : f s = f t := congrArg Subtype.val hst
        apply hγinj
        apply Subtype.ext
        rw [← hf_mk s, ← hf_mk t, hfst]
  obtain ⟨_, hz⟩ := hIso
  exact discrete_separationQuotient_of_exists_open_singleton hz

/-- Every locally path-connected topological group that is not locally injectively path-connected
is paracompact. -/
theorem paracompactSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    ParacompactSpace X := by
  have : DiscreteTopology (SeparationQuotient X) :=
    discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc hNL
  have hParaK : ParacompactSpace (SeparationQuotient X) :=
    ⟨fun _ _ _ hcov ↦
      ⟨SeparationQuotient X, fun q ↦ {q}, fun _ ↦ isOpen_discrete _,
        eq_univ_of_forall fun q ↦ mem_iUnion.mpr ⟨q, rfl⟩,
        fun q ↦ ⟨{q}, (isOpen_discrete {q}).mem_nhds (mem_singleton q),
          (Set.finite_singleton q).subset fun r ⟨_, hrw, hqw⟩ ↦
            mem_singleton_iff.mpr
              ((mem_singleton_iff.mp hrw).symm.trans (mem_singleton_iff.mp hqw))⟩,
        fun q ↦
          let ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ q)
          ⟨i, singleton_subset_iff.mpr hi⟩⟩⟩
  exact KolmogorovQuotient.paracompactSpace_iff.1 hParaK

/-- Every locally path-connected topological group that is not locally injectively path-connected
is extremally disconnected. -/
theorem extremallyDisconnected_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    ExtremallyDisconnected X := by
  have : DiscreteTopology (SeparationQuotient X) :=
    discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc hNL
  refine ⟨fun U hU ↦ ?_⟩
  have hUcl : IsClosed U := by
    rw [← SeparationQuotient.preimage_image_mk_open hU]
    exact (isClosed_discrete _).preimage SeparationQuotient.continuous_mk
  rw [hUcl.closure_eq]
  exact hU

/-- Every locally path-connected topological group that is not locally injectively path-connected
is pseudometrizable. -/
theorem pseudoMetrizableSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    TopologicalSpace.PseudoMetrizableSpace X := by
  have : DiscreteTopology (SeparationQuotient X) :=
    discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc hNL
  have : TopologicalSpace.MetrizableSpace (SeparationQuotient X) := inferInstance
  exact SeparationQuotient.isInducing_mk.pseudoMetrizableSpace

/-- Every locally path-connected topological group that is not locally injectively path-connected
is Alexandrov discrete. -/
theorem alexandrovDiscrete_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    AlexandrovDiscrete X := by
  have : DiscreteTopology (SeparationQuotient X) :=
    discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc hNL
  refine ⟨fun S hS ↦ ?_⟩
  have heq : ⋂₀ S = SeparationQuotient.mk ⁻¹' (⋂ U ∈ S, SeparationQuotient.mk '' U) := by
    ext x
    simp only [mem_sInter, mem_preimage, mem_iInter]
    constructor
    · intro hx U hU
      exact ⟨x, hx U hU, rfl⟩
    · intro hx U hU
      have hmem : x ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' U) := hx U hU
      rwa [SeparationQuotient.preimage_image_mk_open (hS U hU)] at hmem
  rw [heq]
  exact (isOpen_discrete _).preimage SeparationQuotient.continuous_mk

/-- Every locally path-connected topological group that is not locally injectively path-connected
is ultranormal. -/
theorem ultranormalSpace_of_admitsGroup_of_locallyPathConnected_of_not_lipc
    {X : Type u} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [LocallyPathConnectedSpace X]
    (hNL : ¬ LocallyInjectivelyPathConnectedSpace X) :
    UltranormalSpace X := by
  have : DiscreteTopology (SeparationQuotient X) :=
    discrete_separationQuotient_of_admitsGroup_of_locallyPathConnected_of_not_lipc hNL
  refine ⟨fun A B hA _ hAB ↦ ?_⟩
  have hAo : IsOpen A := by
    have heq : A = SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' A) := by
      have hcomp := SeparationQuotient.preimage_image_mk_open hA.isOpen_compl
      ext x
      constructor
      · intro hx
        exact ⟨x, hx, rfl⟩
      · rintro ⟨y, hyA, hxy⟩
        by_contra hxA
        have : y ∈ SeparationQuotient.mk ⁻¹' (SeparationQuotient.mk '' Aᶜ) := ⟨x, hxA, hxy.symm⟩
        rw [hcomp] at this
        exact this hyA
    rw [heq]
    exact (isOpen_discrete _).preimage SeparationQuotient.continuous_mk
  exact ⟨A, ⟨hA, hAo⟩, Subset.rfl, hAB.subset_compl_left⟩

/-! ### 2. Locally finite, paracompact, pseudocompact ⇒ countable -/

private def adjStep {X : Type*} (Adj : X → X → Prop) : ℕ → X → X → Prop
  | 0, x, y => y = x
  | n + 1, x, y => ∃ w, adjStep Adj n x w ∧ Adj w y

private theorem adjStep_add {X : Type*} {Adj : X → X → Prop} {n m : ℕ} {x y z : X}
    (h1 : adjStep Adj n x y) (h2 : adjStep Adj m y z) : adjStep Adj (n + m) x z := by
  induction m generalizing z with
  | zero =>
    change z = y at h2
    rw [Nat.add_zero, h2]
    exact h1
  | succ m ih =>
    rcases h2 with ⟨w, hmw, hwz⟩
    exact ⟨w, ih hmw, hwz⟩

private theorem adjStep_symm {X : Type*} {Adj : X → X → Prop}
    (hsymm : ∀ {a b}, Adj a b → Adj b a) {n : ℕ} {x y : X}
    (h : adjStep Adj n x y) : adjStep Adj n y x := by
  induction n generalizing y with
  | zero =>
    change y = x at h
    exact h.symm
  | succ n ih =>
    rcases h with ⟨w, hnw, hwy⟩
    have h1 : adjStep Adj 1 y w := ⟨y, rfl, hsymm hwy⟩
    have h2 : adjStep Adj (1 + n) y x := adjStep_add h1 (ih hnw)
    rwa [Nat.add_comm] at h2

private theorem adjStep_finite {X : Type*} {Adj : X → X → Prop}
    (hfin : ∀ a, {b | Adj a b}.Finite) (n : ℕ) (x : X) :
    {y | adjStep Adj n x y}.Finite := by
  induction n with
  | zero => exact (Set.finite_singleton x).subset fun _ hy ↦ hy
  | succ n ih =>
    refine (ih.biUnion fun w _ ↦ hfin w).subset ?_
    rintro y ⟨w, hnw, hwy⟩
    exact Set.mem_biUnion hnw hwy

/-- Every locally finite, paracompact, pseudocompact space is countable. -/
theorem countable_of_locallyFinite_of_paracompact_of_pseudocompact
    {X : Type u} [TopologicalSpace X]
    [hLF : LocallyFiniteSpace X] [hPara : ParacompactSpace X] [PseudocompactSpace X] :
    Countable X := by
  have hU_exists : ∀ x : X, ∃ u : Set X, IsOpen u ∧ x ∈ u ∧ u.Finite := fun x ↦ by
    obtain ⟨s, hs, hfin⟩ := hLF.out x
    obtain ⟨u, hus, huo, hxu⟩ := mem_nhds_iff.mp hs
    exact ⟨u, huo, hxu, hfin.subset hus⟩
  choose U hUo hxU hUfin using hU_exists
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    paracompactSpace_iff_sets.mp hPara (Set.range U)
      (Set.forall_mem_range.2 hUo)
      (Set.eq_univ_of_forall fun x ↦ Set.mem_sUnion.2 ⟨U x, Set.mem_range_self x, hxU x⟩)
  have hVfin : ∀ v ∈ V, v.Finite := fun v hv ↦ by
    obtain ⟨_, ⟨x, rfl⟩, hvu⟩ := hVref v hv
    exact (hUfin x).subset hvu
  have hVpt : ∀ x : X, {v ∈ V | x ∈ v}.Finite := fun x ↦ by
    obtain ⟨t, ht, htf⟩ := locallyFinite_subtype_iff.mp hVlf x
    exact htf.subset fun v ⟨hvV, hxv⟩ ↦ ⟨hvV, x, hxv, mem_of_mem_nhds ht⟩
  let Adj : X → X → Prop := fun x y ↦ ∃ v ∈ V, x ∈ v ∧ y ∈ v
  have hAdj_symm : ∀ {x y}, Adj x y → Adj y x := by
    rintro x y ⟨v, hv, hxv, hyv⟩
    exact ⟨v, hv, hyv, hxv⟩
  have hAdj_fin : ∀ x, {y | Adj x y}.Finite := fun x ↦ by
    have hsub : {y | Adj x y} ⊆ ⋃ v ∈ {v ∈ V | x ∈ v}, v := by
      rintro y ⟨v, hvV, hxv, hyv⟩
      exact Set.mem_biUnion ⟨hvV, hxv⟩ hyv
    exact ((hVpt x).biUnion fun v hv ↦ hVfin v hv.1).subset hsub
  let Comp : X → Set X := fun x ↦ {y | ∃ n, adjStep Adj n x y}
  have hComp_self : ∀ x, x ∈ Comp x := fun x ↦ ⟨0, rfl⟩
  have hComp_symm : ∀ {x y}, y ∈ Comp x → x ∈ Comp y := by
    rintro x y ⟨n, hn⟩
    exact ⟨n, adjStep_symm hAdj_symm hn⟩
  have hComp_trans : ∀ {x y z}, y ∈ Comp x → z ∈ Comp y → z ∈ Comp x := by
    rintro x y z ⟨n, hn⟩ ⟨m, hm⟩
    exact ⟨n + m, adjStep_add hn hm⟩
  have hComp_eq : ∀ {x y}, y ∈ Comp x → Comp y = Comp x := fun hxy ↦
    Set.ext fun _ ↦ ⟨fun hzy ↦ hComp_trans hxy hzy, fun hzx ↦ hComp_trans (hComp_symm hxy) hzx⟩
  have hComp_open : ∀ x, IsOpen (Comp x) := fun x ↦ by
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
    obtain ⟨n, hn⟩ := hy
    obtain ⟨v, hvV, hyv⟩ := Set.mem_sUnion.mp (hVcov.symm ▸ Set.mem_univ y : y ∈ ⋃₀ V)
    exact ⟨v, fun z hzv ↦ ⟨n + 1, y, hn, ⟨v, hvV, hyv, hzv⟩⟩, hVo v hvV, hyv⟩
  have hComp_cnt : ∀ x, (Comp x).Countable := fun x ↦ by
    have hsub : Comp x ⊆ ⋃ n : ℕ, {y | adjStep Adj n x y} := by
      rintro y ⟨n, hn⟩
      exact Set.mem_iUnion.mpr ⟨n, hn⟩
    exact (Set.countable_iUnion fun n ↦ (adjStep_finite hAdj_fin n x).countable).mono hsub
  have hRange_fin : (Set.range Comp).Finite := by
    by_contra hInf
    classical
    let e := Set.Infinite.natEmbedding (Set.range Comp) hInf
    let u : ℕ → Set X := Subtype.val ∘ e
    have hu : Function.Injective u := Subtype.val_injective.comp e.injective
    let φ : Set X → ℝ := fun s ↦ if s ∈ Set.range u then ((Function.invFun u s : ℕ) : ℝ) else 0
    let f : X → ℝ := fun x ↦ φ (Comp x)
    have hf : Continuous f := continuous_iff_continuousAt.mpr fun x ↦ by
      have hev : (fun _ : X ↦ f x) =ᶠ[𝓝 x] f :=
        Filter.eventuallyEq_of_mem ((hComp_open x).mem_nhds (hComp_self x)) fun y hy ↦ by
          change φ (Comp x) = φ (Comp y)
          rw [hComp_eq hy]
      exact continuousAt_const.congr hev
    let F : C(X, ℝ) := ⟨f, hf⟩
    refine not_bddAbove_range_of_forall_exists_eq_natCast
      (f := F) (fun n ↦ ?_) (PseudocompactSpace.bddAbove_range F)
    obtain ⟨x, hx⟩ := (e n).property
    have hxu : Comp x = u n := hx
    refine ⟨x, ?_⟩
    change φ (Comp x) = (n : ℝ)
    rw [hxu]
    dsimp only [φ]
    rw [ite_eq_left (Set.mem_range_self n), Function.leftInverse_invFun hu n]
  have huniv_cnt : (Set.univ : Set X).Countable := by
    have hsub : (Set.univ : Set X) ⊆ ⋃₀ Set.range Comp := fun x _ ↦
      Set.mem_sUnion.mpr ⟨Comp x, Set.mem_range_self x, hComp_self x⟩
    refine (hRange_fin.countable.sUnion ?_).mono hsub
    rintro _ ⟨x, rfl⟩
    exact hComp_cnt x
  exact Set.countable_univ_iff.mp huniv_cnt

/-! ### 3. Locally simply connected GO-space with torsion homeomorphism group ⇒ finite -/

private noncomputable def sqHomeo : unitInterval ≃ₜ unitInterval where
  toFun t := ⟨(t : ℝ) ^ 2, pow_nonneg t.property.1 2, pow_le_one₀ t.property.1 t.property.2⟩
  invFun t := ⟨√(t : ℝ), Real.sqrt_nonneg _, Real.sqrt_le_one.mpr t.property.2⟩
  left_inv t := Subtype.ext (Real.sqrt_sq t.property.1)
  right_inv t := Subtype.ext (Real.sq_sqrt t.property.1)
  continuous_toFun := Continuous.subtype_mk (continuous_subtypeVal.pow 2) _
  continuous_invFun := Continuous.subtype_mk (Real.continuous_sqrt.comp continuous_subtypeVal) _

private noncomputable def halfUnit : unitInterval :=
  ⟨1 / 2, by norm_num, by norm_num⟩

private theorem sqHomeo_le (t : unitInterval) : sqHomeo t ≤ t := by
  change (t : ℝ) ^ 2 ≤ (t : ℝ)
  rw [sq]
  exact mul_le_of_le_one_right t.property.1 t.property.2

private theorem sqHomeo_iter_le (k : ℕ) (t : unitInterval) :
    (sqHomeo : unitInterval → unitInterval)^[k] t ≤ t := by
  induction k with
  | zero => exact le_rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    exact (sqHomeo_le _).trans ih

private theorem sqHomeo_iter_half_ne {n : ℕ} (hn : 0 < n) :
    (sqHomeo : unitInterval → unitInterval)^[n] halfUnit ≠ halfUnit := by
  cases n with
  | zero => exact (lt_irrefl 0 hn).elim
  | succ k =>
    intro h
    have hlt : sqHomeo halfUnit < halfUnit := by
      change ((1 : ℝ) / 2) ^ 2 < 1 / 2
      norm_num
    have hle : (sqHomeo : unitInterval → unitInterval)^[k + 1] halfUnit < halfUnit := by
      rw [Function.iterate_succ_apply]
      exact (sqHomeo_iter_le k _).trans_lt hlt
    exact hle.ne h

private theorem continuous_extend_Icc {X : Type*} [TopologicalSpace X] [LinearOrder X]
    (hIic : ∀ z : X, IsClosed (Iic z)) (hIci : ∀ z : X, IsClosed (Ici z))
    {a b : X} (hab : a ≤ b) (φ : Icc a b → X) (ψ : X → X)
    (hφ : Continuous φ)
    (hout : ∀ z : X, z ∉ Icc a b → ψ z = z)
    (hin : ∀ (z : X) (hz : z ∈ Icc a b), ψ z = φ ⟨z, hz⟩)
    (ha : φ ⟨a, left_mem_Icc.mpr hab⟩ = a)
    (hb : φ ⟨b, right_mem_Icc.mpr hab⟩ = b) : Continuous ψ := by
  have hIcc : IsClosed (Icc a b) := (hIci a).inter (hIic b)
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  have h1 : ψ ⁻¹' F ∩ Iic a = F ∩ Iic a := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage] at hzF
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.1] at hzF
      · rw [hz_eq] at hzF ⊢
        rwa [hin a (left_mem_Icc.mpr hab), ha] at hzF
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage]
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.1]
      · rw [hz_eq] at hzF ⊢
        rwa [hin a (left_mem_Icc.mpr hab), ha]
  have h2 : ψ ⁻¹' F ∩ Ici b = F ∩ Ici b := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage] at hzF
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.2] at hzF
      · rw [← hz_eq] at hzF ⊢
        rwa [hin b (right_mem_Icc.mpr hab), hb] at hzF
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage]
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.2]
      · rw [← hz_eq] at hzF ⊢
        rwa [hin b (right_mem_Icc.mpr hab), hb]
  have h3 : ψ ⁻¹' F ∩ Icc a b = Subtype.val '' (φ ⁻¹' F) := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      exact ⟨⟨z, hz⟩, by rwa [mem_preimage, ← hin z hz], rfl⟩
    · rintro ⟨⟨z, hz⟩, hzF, rfl⟩
      exact ⟨by rwa [mem_preimage, hin z hz], hz⟩
  have hcov : ψ ⁻¹' F =
      (ψ ⁻¹' F ∩ Iic a) ∪ (ψ ⁻¹' F ∩ Icc a b) ∪ (ψ ⁻¹' F ∩ Ici b) := by
    ext z
    constructor
    · intro hzF
      rcases le_total z a with hza | haz
      · exact Or.inl (Or.inl ⟨hzF, hza⟩)
      · rcases le_total z b with hzb | hbz
        · exact Or.inl (Or.inr ⟨hzF, haz, hzb⟩)
        · exact Or.inr ⟨hzF, hbz⟩
    · rintro ((⟨hzF, _⟩ | ⟨hzF, _⟩) | ⟨hzF, _⟩) <;> exact hzF
  rw [hcov, h1, h2, h3]
  exact ((hF.inter (hIic a)).union (hIcc.isClosedMap_subtypeVal _ (hF.preimage hφ))).union
    (hF.inter (hIci b))

private theorem exists_non_torsion_homeo_of_closed_rays {X : Type*} [TopologicalSpace X]
    [LinearOrder X] [T2Space X] (hIic : ∀ z : X, IsClosed (Iic z))
    (hIci : ∀ z : X, IsClosed (Ici z)) {g : unitInterval → X}
    (hg_cont : Continuous g) (hg_inj : Function.Injective g)
    (hg01 : g 0 < g 1) (hrange : range g = Icc (g 0) (g 1)) :
    ∃ h : X ≃ₜ X, ∀ n : ℕ, 0 < n → (h : X → X)^[n] ≠ id := by
  let eEquiv : unitInterval ≃ Icc (g 0) (g 1) :=
    Equiv.ofBijective (fun t ↦ ⟨g t, hrange ▸ mem_range_self t⟩)
      ⟨fun _ _ h ↦ hg_inj (congrArg Subtype.val h), fun ⟨z, hz⟩ ↦ by
        obtain ⟨t, ht⟩ := hrange.symm ▸ hz
        exact ⟨t, Subtype.ext ht⟩⟩
  let e : unitInterval ≃ₜ Icc (g 0) (g 1) :=
    Continuous.homeoOfEquivCompactToT2 (f := eEquiv) (hg_cont.subtype_mk _)
  have he_zero : e.symm ⟨g 0, left_mem_Icc.mpr hg01.le⟩ = 0 := e.symm_apply_eq.mpr rfl
  have he_one : e.symm ⟨g 1, right_mem_Icc.mpr hg01.le⟩ = 1 := e.symm_apply_eq.mpr rfl
  classical
  let fwd : X → X := fun z ↦
    if hz : z ∈ Icc (g 0) (g 1) then (e (sqHomeo (e.symm ⟨z, hz⟩))).val else z
  let bwd : X → X := fun z ↦
    if hz : z ∈ Icc (g 0) (g 1) then (e (sqHomeo.symm (e.symm ⟨z, hz⟩))).val else z
  have hleft : Function.LeftInverse bwd fwd := fun z ↦ by
    by_cases hz : z ∈ Icc (g 0) (g 1)
    · have hmem : fwd z ∈ Icc (g 0) (g 1) := by
        change (if h : z ∈ Icc (g 0) (g 1) then
          (e (sqHomeo (e.symm ⟨z, h⟩))).val else z) ∈ Icc (g 0) (g 1)
        rw [dite_eq_left hz]
        exact (e (sqHomeo (e.symm ⟨z, hz⟩))).property
      change (if h : fwd z ∈ Icc (g 0) (g 1) then
        (e (sqHomeo.symm (e.symm ⟨fwd z, h⟩))).val else fwd z) = z
      rw [dite_eq_left hmem]
      have hsub : (⟨fwd z, hmem⟩ : Icc (g 0) (g 1)) = e (sqHomeo (e.symm ⟨z, hz⟩)) :=
        Subtype.ext (dite_eq_left hz)
      rw [hsub, e.symm_apply_apply, sqHomeo.symm_apply_apply, e.apply_symm_apply]
    · simp only [fwd, bwd, dite_eq_right hz]
  have hright : Function.RightInverse bwd fwd := fun z ↦ by
    by_cases hz : z ∈ Icc (g 0) (g 1)
    · have hmem : bwd z ∈ Icc (g 0) (g 1) := by
        change (if h : z ∈ Icc (g 0) (g 1) then
          (e (sqHomeo.symm (e.symm ⟨z, h⟩))).val else z) ∈ Icc (g 0) (g 1)
        rw [dite_eq_left hz]
        exact (e (sqHomeo.symm (e.symm ⟨z, hz⟩))).property
      change (if h : bwd z ∈ Icc (g 0) (g 1) then
        (e (sqHomeo (e.symm ⟨bwd z, h⟩))).val else bwd z) = z
      rw [dite_eq_left hmem]
      have hsub : (⟨bwd z, hmem⟩ : Icc (g 0) (g 1)) = e (sqHomeo.symm (e.symm ⟨z, hz⟩)) :=
        Subtype.ext (dite_eq_left hz)
      rw [hsub, e.symm_apply_apply, sqHomeo.apply_symm_apply, e.apply_symm_apply]
    · simp only [fwd, bwd, dite_eq_right hz]
  have hcont_fwd : Continuous fwd :=
    continuous_extend_Icc hIic hIci hg01.le (fun y ↦ (e (sqHomeo (e.symm y))).val) fwd
      (continuous_subtypeVal.comp (e.continuous.comp (sqHomeo.continuous.comp e.symm.continuous)))
      (fun z hz ↦ dite_eq_right hz) (fun z hz ↦ dite_eq_left hz)
      (by
        rw [he_zero]
        have hsq0 : sqHomeo 0 = 0 :=
          Subtype.ext (by change ((0 : unitInterval) : ℝ) ^ 2 = 0; norm_num)
        rw [hsq0]; rfl)
      (by
        rw [he_one]
        have hsq1 : sqHomeo 1 = 1 :=
          Subtype.ext (by change ((1 : unitInterval) : ℝ) ^ 2 = 1; norm_num)
        rw [hsq1]; rfl)
  have hcont_bwd : Continuous bwd :=
    continuous_extend_Icc hIic hIci hg01.le (fun y ↦ (e (sqHomeo.symm (e.symm y))).val) bwd
      (continuous_subtypeVal.comp
        (e.continuous.comp (sqHomeo.symm.continuous.comp e.symm.continuous)))
      (fun z hz ↦ dite_eq_right hz) (fun z hz ↦ dite_eq_left hz)
      (by rw [he_zero, show sqHomeo.symm 0 = 0 from Subtype.ext Real.sqrt_zero]; rfl)
      (by rw [he_one, show sqHomeo.symm 1 = 1 from Subtype.ext Real.sqrt_one]; rfl)
  let h : X ≃ₜ X :=
    { toFun := fwd
      invFun := bwd
      left_inv := hleft
      right_inv := hright
      continuous_toFun := hcont_fwd
      continuous_invFun := hcont_bwd }
  have hstep : ∀ t : unitInterval, h (g t) = g (sqHomeo t) := fun t ↦ by
    have ht_mem : g t ∈ Icc (g 0) (g 1) := hrange ▸ mem_range_self t
    change fwd (g t) = _
    rw [show fwd (g t) = (e (sqHomeo (e.symm ⟨g t, ht_mem⟩))).val from dite_eq_left ht_mem]
    have hst : e.symm ⟨g t, ht_mem⟩ = t := e.symm_apply_eq.mpr rfl
    rw [hst]; rfl
  have hiter : ∀ (n : ℕ) (t : unitInterval),
      (h : X → X)^[n] (g t) = g ((sqHomeo : unitInterval → unitInterval)^[n] t) := by
    intro n
    induction n with
    | zero => intro t; rfl
    | succ n ih =>
      intro t
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih t, hstep]
  refine ⟨h, fun n hn hid ↦ ?_⟩
  have h1 : (h : X → X)^[n] (g halfUnit) = g halfUnit := congrFun hid (g halfUnit)
  have h2 : g ((sqHomeo : unitInterval → unitInterval)^[n] halfUnit) = g halfUnit :=
    (hiter n halfUnit).symm.trans h1
  exact sqHomeo_iter_half_ne hn (hg_inj h2)

/-- Every GO-space with a torsion homeomorphism group is totally path-disconnected. -/
theorem totallyPathDisconnected_of_goSpace_of_torsionHomeo
    {X : Type u} [TopologicalSpace X] [hgo : GeneralizedOrderedSpace X]
    [TorsionHomeomorphismGroup X] :
    TotallyPathDisconnectedSpace X := by
  by_contra hn
  obtain ⟨o, ho⟩ := hgo.out
  let : LinearOrder X := o
  have hIio : ∀ z : X, IsOpen (Iio z) := fun z ↦
    isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain ⟨V, hV, hc, hsub⟩ := ho x {z}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
      refine Filter.mem_of_superset hV fun y hy ↦
        lt_of_not_ge fun hzy ↦
          hsub (hc.out (mem_of_mem_nhds hV) hy ⟨hx.le, hzy⟩) (mem_singleton z)
  have hIoi : ∀ z : X, IsOpen (Ioi z) := fun z ↦
    isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain ⟨V, hV, hc, hsub⟩ := ho x {z}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
      refine Filter.mem_of_superset hV fun y hy ↦
        lt_of_not_ge fun hyz ↦
          hsub (hc.out hy (mem_of_mem_nhds hV) ⟨hyz, hx.le⟩) (mem_singleton z)
  have hIic : ∀ z : X, IsClosed (Iic z) := fun z ↦ by
    rw [← isOpen_compl_iff, compl_Iic]; exact hIoi z
  have hIci : ∀ z : X, IsClosed (Ici z) := fun z ↦ by
    rw [← isOpen_compl_iff, compl_Ici]; exact hIio z
  have : T2Space X := t2_of_go
  obtain ⟨f, hf⟩ := MapConsequences.closedArc hn
  have hne01 : f 0 ≠ f 1 := hf.injective.ne fun h ↦
    (by norm_num : (0 : ℝ) ≠ 1) (congrArg Subtype.val h)
  have hex_g : ∃ g : unitInterval → X, Continuous g ∧ Function.Injective g ∧ g 0 < g 1 := by
    rcases lt_or_gt_of_ne hne01 with h01 | h10
    · exact ⟨f, hf.continuous, hf.injective, h01⟩
    · refine ⟨f ∘ unitInterval.symm, hf.continuous.comp unitInterval.continuous_symm,
        hf.injective.comp unitInterval.symm_bijective.injective, ?_⟩
      change f (unitInterval.symm 0) < f (unitInterval.symm 1)
      rw [unitInterval.symm_zero, unitInterval.symm_one]
      exact h10
  obtain ⟨g, hg_cont, hg_inj, hg01⟩ := hex_g
  have hivt : ∀ {a b : unitInterval} {z : X},
      a ≤ b → g a ≤ z → z ≤ g b → ∃ u ∈ Icc a b, g u = z := by
    intro a b z hab haz hzb
    by_contra hno
    have hne : ∀ u ∈ Icc a b, g u ≠ z := fun u hu hgu ↦ hno ⟨u, hu, hgu⟩
    have hconn : IsPreconnected (g '' Icc a b) :=
      isPreconnected_Icc.image g hg_cont.continuousOn
    have hsub : g '' Icc a b ⊆ Iio z ∪ Ioi z := by
      rintro _ ⟨u, hu, rfl⟩
      exact lt_or_gt_of_ne (hne u hu)
    have ha_lt : g a < z := lt_of_le_of_ne haz (hne a (left_mem_Icc.mpr hab))
    have hb_gt : z < g b := lt_of_le_of_ne hzb (hne b (right_mem_Icc.mpr hab)).symm
    obtain ⟨_, -, hw1, hw2⟩ := hconn (Iio z) (Ioi z) (hIio z) (hIoi z) hsub
      ⟨g a, ⟨a, left_mem_Icc.mpr hab, rfl⟩, ha_lt⟩
      ⟨g b, ⟨b, right_mem_Icc.mpr hab, rfl⟩, hb_gt⟩
    exact lt_asymm hw1 hw2
  have hg_pos : ∀ a : unitInterval, 0 < a → g 0 < g a := fun a ha ↦ by
    rcases lt_or_gt_of_ne (hg_inj.ne ha.ne') with hlt | hgt
    · obtain ⟨u, hu, hgu⟩ := hivt unitInterval.le_one' hlt.le hg01.le
      exact absurd (hg_inj hgu ▸ hu.1) (not_le_of_gt ha)
    · exact hgt
  have hg_mono : StrictMono g := fun a b hab ↦ by
    by_cases ha0 : a = 0
    · subst ha0; exact hg_pos b hab
    · have ha_pos : 0 < a := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm ha0)
      have h0b : g 0 < g b := hg_pos b (ha_pos.trans hab)
      rcases lt_or_gt_of_ne (hg_inj.ne hab.ne) with hlt | hgt
      · exact hlt
      · obtain ⟨u, hu, hgu⟩ := hivt unitInterval.nonneg' h0b.le hgt.le
        exact absurd (hg_inj hgu ▸ hu.2) (not_le_of_gt hab)
  have hrange : range g = Icc (g 0) (g 1) := by
    refine Subset.antisymm ?_ fun z hz ↦ ?_
    · rintro _ ⟨t, rfl⟩
      exact ⟨hg_mono.monotone unitInterval.nonneg', hg_mono.monotone unitInterval.le_one'⟩
    · obtain ⟨u, -, rfl⟩ := hivt unitInterval.nonneg' hz.1 hz.2
      exact mem_range_self u
  obtain ⟨h, hh⟩ := exists_non_torsion_homeo_of_closed_rays hIic hIci hg_cont hg_inj hg01 hrange
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  exact hh n hn hiter

/-- Every locally simply connected GO-space with a torsion homeomorphism group is finite. -/
theorem finite_of_goSpace_of_locallySimplyConnected_of_torsionHomeo
    {X : Type u} [TopologicalSpace X] [GeneralizedOrderedSpace X]
    [TorsionHomeomorphismGroup X] (hloc : LocalHomotopy.LocalSimple X) :
    Finite X := by
  have : TotallyPathDisconnectedSpace X :=
    totallyPathDisconnected_of_goSpace_of_torsionHomeo
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    obtain ⟨s, hs_nhds, hs_open, -, hs_sc⟩ := hloc x univ Filter.univ_mem
    have : SimplyConnectedSpace s := hs_sc
    have : PathConnectedSpace s := inferInstance
    have hx : x ∈ s := mem_of_mem_nhds hs_nhds
    have hseq : s = {x} := Subset.antisymm (fun y hy ↦ by
      have hj : Joined (⟨x, hx⟩ : s) ⟨y, hy⟩ := PathConnectedSpace.joined _ _
      exact mem_singleton_iff.mpr (TotallyPathDisconnectedSpace.eq_of_joined y x
        (hj.map continuous_subtypeVal).symm))
      (singleton_subset_iff.mpr hx)
    exact hseq ▸ hs_open
  exact HomeoGroups.discrete_torsionHomeo_finite

/-! ### 4. σ-connected, locally pseudometrizable GO-space ⇒ density ≤ 𝔠 -/

private theorem isCompact_Icc_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (BookOrderTopology.exists_isLUB_of_preconnected h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (BookOrderTopology.exists_isGLB_of_preconnected h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (BookOrderTopology.exists_isLUB_of_preconnected h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (BookOrderTopology.exists_isGLB_of_preconnected h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp only [h', ↓reduceDIte, Set.not_nonempty_empty, bddAbove_empty, and_true]
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp only [h', ↓reduceDIte, Set.not_nonempty_empty, bddBelow_empty, and_true]
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

private theorem exists_countable_closure_of_isCompact {X : Type*} [TopologicalSpace X]
    [LocallyCompactSpace X] [LocallyPseudoMetrizableSpace X]
    {C : Set X} (hC : IsCompact C) :
    ∃ D : Set X, D.Countable ∧ C ⊆ closure D := by
  have hloc : ∀ x : X, ∃ K E : Set X, K ∈ 𝓝 x ∧ E.Countable ∧ K ⊆ closure E := by
    intro x
    obtain ⟨S, hS, hSpm⟩ := LocallyPseudoMetrizableSpace.out x
    have : PseudoMetrizableSpace S := hSpm
    obtain ⟨K, hKnhds, hKS, hKcomp⟩ := LocallyCompactSpace.local_compact_nhds x S hS
    have : PseudoMetrizableSpace K :=
      (IsEmbedding.inclusion hKS).isInducing.pseudoMetrizableSpace
    have : CompactSpace K := isCompact_iff_compactSpace.mp hKcomp
    have : SecondCountableTopology K :=
      secondCountableTopology_of_pseudoMetrizableSpace_of_sigmaCompactSpace K
    obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense K
    refine ⟨K, Subtype.val '' D, hKnhds, hDcnt.image _, fun y hy ↦ ?_⟩
    rw [mem_closure_iff]
    intro U hUo hyU
    obtain ⟨z, hzU, hzD⟩ := hDdense.inter_open_nonempty (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨y, hy⟩, hyU⟩
    exact ⟨z.val, hzU, z, hzD, rfl⟩
  choose K E hKnhds hEcnt hKsub using hloc
  obtain ⟨t, ht⟩ := hC.elim_finite_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hKnhds x)⟩)
  refine ⟨⋃ x : t, E x.val, countable_iUnion fun x ↦ hEcnt x.val, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (ht hy)
  exact closure_mono (subset_iUnion (fun z : t ↦ E z.val) ⟨x, hx⟩) (hKsub x (interior_subset hyx))

private theorem exists_cofinal_mk_le_aleph_one {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [FirstCountableTopology X] :
    ∃ R : Set X, #R ≤ Cardinal.aleph 1 ∧ ∀ x : X, ∃ r ∈ R, x ≤ r := by
  obtain ⟨W, -, hWwf, hWcof⟩ := PerfectOrder.exists_isWF_cofinal (univ : Set X)
  by_cases hcard : #W ≤ Cardinal.aleph 1
  · exact ⟨W, hcard, fun x ↦ hWcof x (mem_univ x)⟩
  exfalso
  have hlt_card : Cardinal.aleph 1 < #W := lt_of_not_ge hcard
  have : WellFoundedLT W := hWwf
  let r : W → W → Prop := (· < ·)
  have : IsWellOrder W r := inferInstanceAs (IsWellOrder W (· < ·))
  have hΩ_lt : (Ordinal.omega 1 : Ordinal) < Ordinal.type r := by
    by_contra! hle
    have hcard_le : (Ordinal.type r).card ≤ Cardinal.aleph 1 := by
      calc (Ordinal.type r).card ≤ (Ordinal.omega 1 : Ordinal).card := Ordinal.card_le_card hle
        _ = Cardinal.aleph 1 := Ordinal.card_omega 1
    rw [Ordinal.card_type r] at hcard_le
    exact hlt_card.not_ge hcard_le
  let f : Iio (Ordinal.omega 1 : Ordinal) → X :=
    fun α ↦ (Ordinal.enum r ⟨α.val, α.property.trans hΩ_lt⟩).val
  let b : X := (Ordinal.enum r ⟨Ordinal.omega 1, hΩ_lt⟩).val
  have hf_strict : StrictMono f := fun α β hαβ ↦
    (Ordinal.enum_lt_enum (r := r) (o₁ := ⟨α.val, α.property.trans hΩ_lt⟩)
      (o₂ := ⟨β.val, β.property.trans hΩ_lt⟩)).mpr hαβ
  have hf_lt_b : ∀ α : Iio (Ordinal.omega 1 : Ordinal), f α < b := fun α ↦
    (Ordinal.enum_lt_enum (r := r) (o₁ := ⟨α.val, α.property.trans hΩ_lt⟩)
      (o₂ := ⟨Ordinal.omega 1, hΩ_lt⟩)).mpr α.property
  have h0_lt : (0 : Ordinal) < Ordinal.omega 1 := by
    rw [Cardinal.lt_omega_iff_card_lt, Ordinal.card_zero]
    exact Cardinal.aleph_pos 1
  have hSne : (range f).Nonempty := ⟨f ⟨0, h0_lt⟩, mem_range_self _⟩
  have hSbdd : BddAbove (range f) := ⟨b, by rintro _ ⟨α, rfl⟩; exact (hf_lt_b α).le⟩
  obtain ⟨s, hs⟩ := BookOrderTopology.exists_isLUB_of_preconnected hSne hSbdd
  have hf_lt_s : ∀ α : Iio (Ordinal.omega 1 : Ordinal), f α < s := by
    intro α
    have hsucc : Order.succ α.val < Ordinal.omega 1 :=
      (Cardinal.isSuccLimit_omega 1).succ_lt α.property
    have hlt : f α < f ⟨Order.succ α.val, hsucc⟩ :=
      hf_strict (show α < ⟨Order.succ α.val, hsucc⟩ from Order.lt_succ α.val)
    exact hlt.trans_le (hs.1 (mem_range_self _))
  obtain ⟨U, hU⟩ := (𝓝 s).exists_antitone_basis
  have hstep : ∀ n : ℕ, ∃ (l : X) (α : Iio (Ordinal.omega 1 : Ordinal)),
      Ioc l s ⊆ U n ∧ l < f α := by
    intro n
    obtain ⟨l, hls, hlU⟩ :=
      exists_Ioc_subset_of_mem_nhds (hU.mem n) ⟨f ⟨0, h0_lt⟩, hf_lt_s ⟨0, h0_lt⟩⟩
    obtain ⟨_, ⟨α, rfl⟩, hlα, -⟩ := hs.exists_between hls
    exact ⟨l, α, hlU, hlα⟩
  choose l α hlU hlα using hstep
  let β : Ordinal := ⨆ n : ℕ, (α n).val
  have hβ_lt : β < Ordinal.omega 1 := Ordinal.iSup_lt_omega_one fun n ↦ (α n).property
  have hmem : ∀ n : ℕ, f ⟨β, hβ_lt⟩ ∈ U n := by
    intro n
    have hle : α n ≤ ⟨β, hβ_lt⟩ := Ordinal.le_iSup (fun m : ℕ ↦ (α m).val) n
    have hfle : f (α n) ≤ f ⟨β, hβ_lt⟩ := hf_strict.monotone hle
    exact hlU n ⟨(hlα n).trans_le hfle, (hf_lt_s ⟨β, hβ_lt⟩).le⟩
  obtain ⟨n, hn⟩ := hU.mem_iff.mp (isOpen_Ioi.mem_nhds (hf_lt_s ⟨β, hβ_lt⟩))
  exact lt_irrefl _ (hn (hmem n))

private theorem exists_coinitial_mk_le_aleph_one {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [PreconnectedSpace X] [FirstCountableTopology X] :
    ∃ L : Set X, #L ≤ Cardinal.aleph 1 ∧ ∀ x : X, ∃ l ∈ L, l ≤ x := by
  have : PreconnectedSpace Xᵒᵈ := ‹PreconnectedSpace X›
  obtain ⟨R, hRcard, hRcof⟩ := exists_cofinal_mk_le_aleph_one (X := Xᵒᵈ)
  refine ⟨OrderDual.ofDual '' R, Cardinal.mk_image_le.trans hRcard, fun x ↦ ?_⟩
  obtain ⟨r, hr, hxr⟩ := hRcof (OrderDual.toDual x)
  exact ⟨OrderDual.ofDual r, mem_image_of_mem _ hr, hxr⟩

/-- Every σ-connected, locally pseudometrizable GO-space has density at most `𝔠`. -/
theorem density_le_continuum_of_goSpace_of_sigmaConnected_of_locallyPseudoMetrizable
    {X : Type u} [TopologicalSpace X] [GeneralizedOrderedSpace X]
    [LocallyPseudoMetrizableSpace X] [RadialMore.SigmaConnected X] :
    Cardinals.density X ≤ Cardinal.continuum := by
  have : PreconnectedSpace X := RadialMore.connected
  obtain ⟨o, hOrd⟩ := GeneralizedOrderedSpace.orderable_of_connected (X := X)
  let : LinearOrder X := o
  have : OrderTopology X := hOrd
  have : FirstCountableTopology X := LocallyPseudoMetrizableSpace.firstCountable
  have : LocallyCompactSpace X := locallyCompactSpace_of_preconnectedSpace_orderTopology
  by_cases hne : Nonempty X
  · have : Nonempty X := hne
    obtain ⟨L, hLcard, hLcoinit⟩ := exists_coinitial_mk_le_aleph_one (X := X)
    obtain ⟨R, hRcard, hRcof⟩ := exists_cofinal_mk_le_aleph_one (X := X)
    have hD_ex : ∀ p : L × R, ∃ D : Set X, D.Countable ∧ Icc p.1.val p.2.val ⊆ closure D :=
      fun p ↦ exists_countable_closure_of_isCompact (isCompact_Icc_of_preconnected p.1.val p.2.val)
    choose D hDcnt hDcov using hD_ex
    refine (Cardinals.density_le_iff Cardinal.aleph0_le_continuum).mpr
      ⟨⋃ p : L × R, D p, ?_, ?_⟩
    · intro x
      obtain ⟨l, hl, hlx⟩ := hLcoinit x
      obtain ⟨r, hr, hxr⟩ := hRcof x
      exact closure_mono (subset_iUnion D (⟨l, hl⟩, ⟨r, hr⟩))
        (hDcov (⟨l, hl⟩, ⟨r, hr⟩) ⟨hlx, hxr⟩)
    · calc #(⋃ p : L × R, D p)
          ≤ Cardinal.sum (fun p : L × R ↦ #(D p)) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : L × R ↦ Cardinal.aleph0) :=
            Cardinal.sum_le_sum _ _ fun p ↦ (hDcnt p).le_aleph0
        _ = #(L × R) * Cardinal.aleph0 := Cardinal.sum_const' (L × R) Cardinal.aleph0
        _ = (#L * #R) * Cardinal.aleph0 := by
            rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ (Cardinal.aleph 1 * Cardinal.aleph 1) * Cardinal.aleph 1 :=
            mul_le_mul' (mul_le_mul' hLcard hRcard) (Cardinal.aleph0_le_aleph 1)
        _ = Cardinal.aleph 1 := by
            rw [Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1),
              Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)]
        _ ≤ Cardinal.continuum := Cardinal.aleph_one_le_continuum
  · refine (Cardinals.density_le_iff Cardinal.aleph0_le_continuum).mpr
      ⟨∅, fun x ↦ (hne ⟨x⟩).elim, Set.countable_empty.le_aleph0.trans Cardinal.aleph0_le_continuum⟩

/-! ### 5. Countable GO-space without isolated points ⇒ strongly locally homogeneous -/

private theorem secondCountable_of_countable_go {X : Type*} [TopologicalSpace X]
    [Countable X] [hgo : GeneralizedOrderedSpace X] :
    SecondCountableTopology X := by
  obtain ⟨o, ho⟩ := hgo.out
  have hIio : ∀ a : X, IsOpen (Iio a) := fun a ↦
    isOpen_iff_mem_nhds.mpr fun x hxa ↦ by
      have hxa' : x < a := hxa
      obtain ⟨V, hv, hc, hs⟩ := ho x {a}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxa'.ne)
      exact mem_of_superset hv fun z hz ↦ lt_of_not_ge fun haz ↦
        hs (hc.out (mem_of_mem_nhds hv) hz ⟨hxa'.le, haz⟩) rfl
  have hIoi : ∀ a : X, IsOpen (Ioi a) := fun a ↦
    isOpen_iff_mem_nhds.mpr fun x hax ↦ by
      have hax' : a < x := hax
      obtain ⟨V, hv, hc, hs⟩ := ho x {a}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hax'.ne')
      exact mem_of_superset hv fun z hz ↦ lt_of_not_ge fun hza ↦
        hs (hc.out hz (mem_of_mem_nhds hv) ⟨hza, hax'.le⟩) rfl
  let L : Set (Set X) := range Ioi ∪ {U : Set X | IsOpen U ∧ U ∈ range Ici}
  let R : Set (Set X) := range Iio ∪ {U : Set X | IsOpen U ∧ U ∈ range Iic}
  let B : Set (Set X) := image2 (fun U V ↦ U ∩ V) L R
  have hL_cnt : L.Countable :=
    (countable_range Ioi).union ((countable_range Ici).mono fun _ h ↦ h.2)
  have hR_cnt : R.Countable :=
    (countable_range Iio).union ((countable_range Iic).mono fun _ h ↦ h.2)
  have hB_cnt : B.Countable := hL_cnt.image2 hR_cnt _
  have hL_open : ∀ U ∈ L, IsOpen U := by
    rintro U (⟨a, rfl⟩ | ⟨hU, -⟩)
    · exact hIoi a
    · exact hU
  have hR_open : ∀ U ∈ R, IsOpen U := by
    rintro U (⟨a, rfl⟩ | ⟨hU, -⟩)
    · exact hIio a
    · exact hU
  have hB_open : ∀ U ∈ B, IsOpen U := by
    rintro _ ⟨U, hU, V, hV, rfl⟩
    exact (hL_open U hU).inter (hR_open V hV)
  have hB_basis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds hB_open fun x u hxu hu ↦ ?_
    obtain ⟨V, hv, hVconn, hVu⟩ := ho x u (hu.mem_nhds hxu)
    have hxV : x ∈ V := mem_of_mem_nhds hv
    have hleft : ∃ A ∈ L, x ∈ A ∧ ∀ z ∈ A, ∃ l ∈ V, l ≤ z := by
      by_cases h : ∃ a ∈ V, a < x
      · obtain ⟨a, haV, hax⟩ := h
        exact ⟨Ioi a, Or.inl ⟨a, rfl⟩, hax, fun z hz ↦ ⟨a, haV, le_of_lt hz⟩⟩
      · have hIci_open : IsOpen (Ici x) := isOpen_iff_mem_nhds.mpr fun y hxy ↦ by
          rcases (show x ≤ y from hxy).eq_or_lt with rfl | hlt
          · exact mem_of_superset hv fun z hz ↦ le_of_not_gt fun hzx ↦ h ⟨z, hz, hzx⟩
          · exact mem_of_superset ((hIoi x).mem_nhds hlt) fun _ hlt' ↦ le_of_lt hlt'
        exact ⟨Ici x, Or.inr ⟨hIci_open, ⟨x, rfl⟩⟩, le_rfl, fun z hz ↦ ⟨x, hxV, hz⟩⟩
    have hright : ∃ C ∈ R, x ∈ C ∧ ∀ z ∈ C, ∃ r ∈ V, z ≤ r := by
      by_cases h : ∃ b ∈ V, x < b
      · obtain ⟨b, hbV, hxb⟩ := h
        exact ⟨Iio b, Or.inl ⟨b, rfl⟩, hxb, fun z hz ↦ ⟨b, hbV, le_of_lt hz⟩⟩
      · have hIic_open : IsOpen (Iic x) := isOpen_iff_mem_nhds.mpr fun y hyx ↦ by
          rcases (show y ≤ x from hyx).eq_or_lt with rfl | hlt
          · exact mem_of_superset hv fun z hz ↦ le_of_not_gt fun hxz ↦ h ⟨z, hz, hxz⟩
          · exact mem_of_superset ((hIio x).mem_nhds hlt) fun _ hlt' ↦ le_of_lt hlt'
        exact ⟨Iic x, Or.inr ⟨hIic_open, ⟨x, rfl⟩⟩, le_rfl, fun z hz ↦ ⟨x, hxV, hz⟩⟩
    obtain ⟨A, hAL, hxA, hA⟩ := hleft
    obtain ⟨C, hCR, hxC, hC⟩ := hright
    refine ⟨A ∩ C, ⟨A, hAL, C, hCR, rfl⟩, ⟨hxA, hxC⟩, ?_⟩
    rintro z ⟨hzA, hzC⟩
    obtain ⟨l, hlV, hlz⟩ := hA z hzA
    obtain ⟨r, hrV, hzr⟩ := hC z hzC
    exact hVu (hVconn.out hlV hrV ⟨hlz, hzr⟩)
  exact ⟨⟨B, hB_cnt, hB_basis.eq_generateFrom⟩⟩

/-- Every countable GO-space without isolated points is strongly locally homogeneous. -/
theorem stronglyLocallyHomogeneous_of_countable_of_goSpace_of_not_hasIsolatedPoint
    {X : Type u} [TopologicalSpace X] [Countable X] [GeneralizedOrderedSpace X]
    (hnoiso : ¬ HasIsolatedPoint X) :
    StronglyLocallyHomogeneousSpace X := by
  by_cases hne : IsEmpty X
  · exact ⟨fun x ↦ isEmptyElim x⟩
  · have : SecondCountableTopology X := secondCountable_of_countable_go
    have : EmbeddableInRealLine X := GeneralizedOrderedSpace.embedsReal
    obtain ⟨_, hf⟩ := EmbeddableInRealLine.out (X := X)
    have : MetrizableSpace X := hf.metrizableSpace
    obtain ⟨e⟩ := Characterisations.sierpinski_rationals hnoiso hne
    exact (Homeomorph.stronglyLocallyHomogeneousSpace_iff e).mpr HomeoGroups.rat_slh

/-! ### 6. σ-compact, extremally disconnected, countable π-character ⇒ ccc and |X| ≤ 2 ^ 𝔠 -/

private def optSet {X : Type*} {Pset : Set (Set X)} : Option Pset → Set X
  | none => ∅
  | some P => P.val

private lemma exists_seq_option_union_eq {X : Type*} {Pset 𝒜 : Set (Set X)}
    (hsub : 𝒜 ⊆ Pset) (hcnt : 𝒜.Countable) :
    ∃ f : ℕ → Option Pset, (⋃ n, optSet (f n)) = ⋃₀ 𝒜 := by
  rcases 𝒜.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ none, by simp [optSet]⟩
  · obtain ⟨g, hg⟩ := hcnt.exists_eq_range hne
    refine ⟨fun n ↦ some ⟨g n, hsub (by rw [hg]; exact mem_range_self n)⟩, ?_⟩
    ext x
    simp only [optSet, mem_iUnion, mem_sUnion]
    constructor
    · rintro ⟨n, hxn⟩
      exact ⟨g n, by rw [hg]; exact mem_range_self n, hxn⟩
    · rintro ⟨U, hU, hxU⟩
      rw [hg] at hU
      obtain ⟨n, rfl⟩ := hU
      exact ⟨n, hxU⟩

private lemma card_arrow_option_le_continuum {α : Type u}
    (hα : #α ≤ Cardinal.continuum.{u}) :
    #(ℕ → Option α) ≤ Cardinal.continuum.{u} := by
  have heq : (ℕ → Option α) ≃ (ULift.{u} ℕ → Option α) :=
    Equiv.arrowCongr Equiv.ulift.symm (Equiv.refl _)
  have hmk : #(ℕ → Option α) = #(ULift.{u} ℕ → Option α) := Cardinal.mk_congr heq
  rw [hmk, ← Cardinal.power_def (Option α) (ULift.{u} ℕ), Cardinal.mk_option,
    Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  calc
    (#α + 1) ^ (ℵ₀ : Cardinal.{u})
        ≤ (Cardinal.continuum.{u} + 1) ^ (ℵ₀ : Cardinal.{u}) :=
      Cardinal.power_le_power_right (add_le_add hα le_rfl)
    _ = Cardinal.continuum.{u} ^ (ℵ₀ : Cardinal.{u}) := by
      rw [Cardinal.add_one_eq Cardinal.aleph0_le_continuum]
    _ = Cardinal.continuum.{u} := Cardinal.continuum_power_aleph0

private lemma exists_maximal_pairwiseDisjoint {X : Type*} (ℱ : Set (Set X)) :
    ∃ 𝒜 : Set (Set X), 𝒜 ⊆ ℱ ∧ 𝒜.PairwiseDisjoint id ∧
      ∀ Q ∈ ℱ, Q.Nonempty → (∀ P ∈ 𝒜, Disjoint Q P) → False := by
  let S : Set (Set (Set X)) := {𝒜 | 𝒜 ⊆ ℱ ∧ 𝒜.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset S (by
    intro c hcS hchain
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ hs ↦ subset_sUnion_of_mem hs⟩
    · rintro P ⟨ℬ, hℬ, hP⟩
      exact (hcS hℬ).1 hP
    · rintro P ⟨ℬ₁, hℬ₁, hP⟩ Q ⟨ℬ₂, hℬ₂, hQ⟩ hPQ
      rcases eq_or_ne ℬ₁ ℬ₂ with rfl | hne
      · exact (hcS hℬ₁).2 hP hQ hPQ
      · rcases hchain hℬ₁ hℬ₂ hne with h12 | h21
        · exact (hcS hℬ₂).2 (h12 hP) hQ hPQ
        · exact (hcS hℬ₁).2 hP (h21 hQ) hPQ)
  refine ⟨𝒜, h𝒜.prop.1, h𝒜.prop.2, fun Q hQℱ hQne hQdisj ↦ ?_⟩
  have hins : insert Q 𝒜 ∈ S :=
    ⟨insert_subset hQℱ h𝒜.prop.1, h𝒜.prop.2.insert fun P hP _ ↦ hQdisj P hP⟩
  have hQmem : Q ∈ 𝒜 := h𝒜.mem_of_prop_insert hins
  obtain ⟨x, hx⟩ := hQne
  exact Set.disjoint_left.mp (hQdisj Q hQmem) hx hx

/-- Every σ-compact, extremally disconnected space with countable π-character satisfies the
countable chain condition. -/
theorem ccc_of_sigmaCompact_of_extremallyDisconnected_of_countablePiCharacter
    {X : Type u} [TopologicalSpace X]
    [hpi : CountablePiCharacter X] [ExtremallyDisconnected X] [SigmaCompactSpace X]
    {𝒰 : Set (Set X)} (hopen : ∀ U ∈ 𝒰, IsOpen U) (hne : ∀ U ∈ 𝒰, U.Nonempty)
    (hdisj : 𝒰.PairwiseDisjoint id) : 𝒰.Countable := by
  by_contra hunc
  obtain ⟨K, hKcomp, hKcov⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  have h𝒰_eq : 𝒰 = ⋃ n : ℕ, {U ∈ 𝒰 | (U ∩ K n).Nonempty} := by
    ext U
    simp only [mem_iUnion, mem_ofPred_eq]
    constructor
    · intro hU
      obtain ⟨x, hxU⟩ := hne U hU
      have hxK : x ∈ ⋃ n, K n := by rw [hKcov]; exact mem_univ x
      obtain ⟨n, hxn⟩ := mem_iUnion.mp hxK
      exact ⟨n, hU, x, hxU, hxn⟩
    · rintro ⟨_, hU, _⟩
      exact hU
  have hex : ∃ n : ℕ, ¬ ({U ∈ 𝒰 | (U ∩ K n).Nonempty}).Countable := by
    by_contra hall
    apply hunc
    rw [h𝒰_eq]
    exact countable_iUnion fun n ↦ not_not.mp fun h ↦ hall ⟨n, h⟩
  obtain ⟨n₀, hn₀⟩ := hex
  let 𝒜 : Set (Set X) := {U ∈ 𝒰 | (U ∩ K n₀).Nonempty}
  have h𝒜_sub : 𝒜 ⊆ 𝒰 := fun _ hU ↦ hU.1
  have h𝒜_open : ∀ U ∈ 𝒜, IsOpen U := fun U hU ↦ hopen U (h𝒜_sub hU)
  have h𝒜_disj : 𝒜.PairwiseDisjoint id := hdisj.subset h𝒜_sub
  let S : Set X := closure (⋃₀ 𝒜)
  have hS_closed : IsClosed S := isClosed_closure
  have hS_open : IsOpen S := ExtremallyDisconnected.open_closure _ (isOpen_sUnion h𝒜_open)
  let ι := {C : Set (Set X) // C ⊆ 𝒜 ∧ C.Countable}
  let F : ι → Set X := fun C ↦ S ∩ (closure (⋃₀ C.val))ᶜ
  have hF_closed : ∀ C : ι, IsClosed (F C) := fun C ↦
    hS_closed.inter (ExtremallyDisconnected.open_closure _
      (isOpen_sUnion fun U hU ↦ h𝒜_open U (C.property.1 hU))).isClosed_compl
  have hF_open : ∀ C : ι, IsOpen (F C) := fun C ↦
    hS_open.inter isClosed_closure.isOpen_compl
  have hfip : ∀ t : Finset ι, (K n₀ ∩ ⋂ C ∈ t, F C).Nonempty := by
    intro t
    let 𝒟 : Set (Set X) := ⋃ C ∈ (t : Set ι), C.val
    have h𝒟_cnt : 𝒟.Countable := t.finite_toSet.countable.biUnion fun C _ ↦ C.property.2
    have hnot : ¬ 𝒜 ⊆ 𝒟 := fun hsub ↦ hn₀ (h𝒟_cnt.mono hsub)
    obtain ⟨U₀, hU₀𝒜, hU₀not⟩ := Set.not_subset.mp hnot
    obtain ⟨y, hyU₀, hyK⟩ := hU₀𝒜.2
    refine ⟨y, hyK, mem_iInter.mpr fun C ↦ mem_iInter.mpr fun hCt ↦ ?_⟩
    refine ⟨subset_closure (mem_sUnion.mpr ⟨U₀, hU₀𝒜, hyU₀⟩), ?_⟩
    intro hycl
    obtain ⟨z, hzU₀, hzC⟩ := (mem_closure_iff.mp hycl) U₀ (h𝒜_open U₀ hU₀𝒜) hyU₀
    obtain ⟨V, hVC, hzV⟩ := mem_sUnion.mp hzC
    have hV𝒜 : V ∈ 𝒜 := C.property.1 hVC
    have hUV : U₀ = V := by
      by_contra hne'
      exact Set.disjoint_left.mp (h𝒜_disj hU₀𝒜 hV𝒜 hne') hzU₀ hzV
    exact hU₀not (mem_biUnion (show C ∈ (t : Set ι) from hCt) (by rw [hUV]; exact hVC))
  obtain ⟨x, -, hxF⟩ := (hKcomp n₀).inter_iInter_nonempty F hF_closed hfip
  obtain ⟨ℬ, ⟨hℬ_open_ne, hℬ_base⟩, hℬ_cnt⟩ := hpi.out x
  let ℬ' : Set (Set X) := {W ∈ ℬ | W ⊆ S}
  have hℬ'_cnt : ℬ'.Countable := hℬ_cnt.mono fun _ h ↦ h.1
  have hmeet : ∀ W : ℬ', ∃ U ∈ 𝒜, (W.val ∩ U).Nonempty := by
    intro W
    obtain ⟨hWopen, w, hwW⟩ := hℬ_open_ne W.val W.property.1
    have hwS : w ∈ S := W.property.2 hwW
    obtain ⟨z, hzW, hz𝒜⟩ := (mem_closure_iff.mp hwS) W.val hWopen hwW
    obtain ⟨U, hU𝒜, hzU⟩ := mem_sUnion.mp hz𝒜
    exact ⟨U, hU𝒜, z, hzW, hzU⟩
  choose pick hpick𝒜 hpick_inter using hmeet
  let 𝒞₀ : Set (Set X) := range pick
  have h𝒞₀_sub : 𝒞₀ ⊆ 𝒜 := by rintro _ ⟨W, rfl⟩; exact hpick𝒜 W
  have h𝒞₀_cnt : 𝒞₀.Countable := by
    have := hℬ'_cnt.to_subtype
    exact countable_range pick
  let C₀ : ι := ⟨𝒞₀, h𝒞₀_sub, h𝒞₀_cnt⟩
  have hxC₀ : x ∈ F C₀ := mem_iInter.mp hxF C₀
  obtain ⟨W, hWℬ, hWsub⟩ := hℬ_base (F C₀) (hF_open C₀) hxC₀
  have hWS : W ⊆ S := hWsub.trans inter_subset_left
  let W' : ℬ' := ⟨W, hWℬ, hWS⟩
  obtain ⟨z, hzW, hzpick⟩ := hpick_inter W'
  have hzcl : z ∈ closure (⋃₀ 𝒞₀) :=
    subset_closure (mem_sUnion.mpr ⟨pick W', mem_range_self W', hzpick⟩)
  exact (hWsub hzW).2 hzcl

private lemma omegaOne_card_le_continuum :
    #(ULift.{u} OmegaOne) ≤ Cardinal.continuum.{u} := by
  have h0 : #(OmegaOne) ≤ Cardinal.continuum.{0} := by
    have hmk : #(OmegaOne) = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hmk]
    exact Cardinal.aleph_one_le_continuum
  rw [Cardinal.mk_uLift]
  exact (Cardinal.lift_le.mpr h0).trans_eq (Cardinal.lift_continuum.{u, 0})

/-- Every σ-compact, extremally disconnected, Hausdorff space with countable π-character has
cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum_of_sigmaCompact_of_extremallyDisconnected_of_t2_of_piChar
    {X : Type u} [TopologicalSpace X]
    [hpi : CountablePiCharacter X] [ExtremallyDisconnected X] [SigmaCompactSpace X] [T2Space X] :
    #X ≤ 2 ^ Cardinal.continuum.{u} := by
  choose ℬ hℬ_base hℬ_cnt using fun x : X ↦ hpi.out x
  let Pof : Set X → Set (Set X) := fun E ↦ ⋃ x ∈ E, ℬ x
  let newPts : Set X → Set X := fun E ↦
    {x : X | ∃ (f : ℕ → Option (Pof E)) (h : (closure (⋃ n, optSet (f n)))ᶜ.Nonempty),
      x = h.some}
  let step : Set X → Set X := fun E ↦ E ∪ newPts E
  have hPof_card : ∀ E : Set X,
      #E ≤ Cardinal.continuum.{u} → #(Pof E) ≤ Cardinal.continuum.{u} := by
    intro E hE
    change #(⋃ x ∈ E, ℬ x) ≤ Cardinal.continuum.{u}
    rw [biUnion_eq_iUnion]
    calc
      #(⋃ x : E, ℬ x.val) ≤ Cardinal.sum (fun x : E ↦ #(ℬ x.val)) :=
        Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : E ↦ (ℵ₀ : Cardinal.{u})) :=
        Cardinal.sum_le_sum _ _ fun x ↦ Cardinal.le_aleph0_iff_set_countable.mpr (hℬ_cnt x.val)
      _ = #E * ℵ₀ := Cardinal.sum_const' E ℵ₀
      _ ≤ Cardinal.continuum.{u} * ℵ₀ := mul_le_mul' hE le_rfl
      _ = Cardinal.continuum.{u} := Cardinal.continuum_mul_aleph0
  have hstep_card : ∀ E : Set X,
      #E ≤ Cardinal.continuum.{u} → #(step E) ≤ Cardinal.continuum.{u} := by
    intro E hE
    have hP : #(Pof E) ≤ Cardinal.continuum.{u} := hPof_card E hE
    have hnew : #(newPts E) ≤ Cardinal.continuum.{u} := by
      let Dom := {f : ℕ → Option (Pof E) // (closure (⋃ n, optSet (f n)))ᶜ.Nonempty}
      let φ : Dom → X := fun f ↦ f.property.some
      have hsub : newPts E ⊆ range φ := by
        rintro x ⟨f, hf, rfl⟩
        exact ⟨⟨f, hf⟩, rfl⟩
      calc
        #(newPts E) ≤ #(range φ) := Cardinal.mk_le_mk_of_subset hsub
        _ ≤ #Dom := Cardinal.mk_range_le
        _ ≤ #(ℕ → Option (Pof E)) := Cardinal.mk_subtype_le _
        _ ≤ Cardinal.continuum.{u} := card_arrow_option_le_continuum hP
    calc
      #(step E) ≤ #E + #(newPts E) := Cardinal.mk_union_le E (newPts E)
      _ ≤ Cardinal.continuum.{u} + Cardinal.continuum.{u} := add_le_add hE hnew
      _ = Cardinal.continuum.{u} := Cardinal.continuum_add_self
  have hIio_le : ∀ α : OmegaOne, #(ULift.{u} (Iio α)) ≤ ℵ₀ := fun α ↦ by
    rw [Cardinal.mk_uLift]
    exact (Cardinal.lift_le.mpr
      (Cardinal.le_aleph0_iff_set_countable.mpr (OmegaOne.countable_Iio α))).trans_eq
      Cardinal.lift_aleph0
  let D : OmegaOne → Set X :=
    wellFounded_lt.fix fun α rec ↦ step (⋃ β : Iio α, rec β.val β.property)
  have hD_card : ∀ α : OmegaOne, #(D α) ≤ Cardinal.continuum.{u} := fun α ↦ by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [show D α = step (⋃ β : Iio α, D β.val) by dsimp only [D]; rw [WellFounded.fix_eq]]
      refine hstep_card _ ?_
      rw [show (⋃ β : Iio α, D β.val) = ⋃ β : ULift.{u} (Iio α), D β.down.val by
        ext x; simp only [mem_iUnion]
        exact ⟨fun ⟨β, h⟩ ↦ ⟨⟨β⟩, h⟩, fun ⟨⟨β⟩, h⟩ ↦ ⟨β, h⟩⟩]
      exact (Cardinal.mk_iUnion_le_sum_mk.trans
        (Cardinal.sum_le_sum _ _ fun β ↦ ih β.down.val β.down.property)).trans
        ((Cardinal.sum_const' _ _).trans_le
          ((mul_le_mul' (hIio_le α) le_rfl).trans_eq Cardinal.aleph0_mul_continuum))
  let Dlim : Set X := ⋃ α : OmegaOne, D α
  have hDlim_card : #Dlim ≤ Cardinal.continuum.{u} := by
    rw [show Dlim = ⋃ α : ULift.{u} OmegaOne, D α.down by
      ext x; simp only [Dlim, mem_iUnion]
      exact ⟨fun ⟨α, h⟩ ↦ ⟨⟨α⟩, h⟩, fun ⟨⟨α⟩, h⟩ ↦ ⟨α, h⟩⟩]
    exact (Cardinal.mk_iUnion_le_sum_mk.trans
      (Cardinal.sum_le_sum _ _ fun α ↦ hD_card α.down)).trans
      ((Cardinal.sum_const' _ _).trans_le
        ((mul_le_mul' omegaOne_card_le_continuum le_rfl).trans_eq Cardinal.continuum_mul_self))
  let Plim : Set (Set X) := Pof Dlim
  have hPlim_card : #Plim ≤ Cardinal.continuum := hPof_card Dlim hDlim_card
  have hPlim_open_ne : ∀ P ∈ Plim, IsOpen P ∧ P.Nonempty := by
    intro P hP
    obtain ⟨x, -, hPx⟩ := mem_iUnion₂.mp hP
    exact (hℬ_base x).1 P hPx
  have hclopen_meets : ∀ C : Set X, IsClosed C → IsOpen C → C.Nonempty → (C ∩ Dlim).Nonempty := by
    intro C hCclosed hCopen hCne
    by_contra hdisjCD
    have hCD : ∀ x ∈ Dlim, x ∉ C := fun x hxD hxC ↦ hdisjCD ⟨x, hxC, hxD⟩
    let ℱ : Set (Set X) := {P ∈ Plim | Disjoint P C}
    obtain ⟨𝒜, h𝒜sub, h𝒜disj, h𝒜max⟩ := exists_maximal_pairwiseDisjoint ℱ
    have h𝒜_cnt : 𝒜.Countable :=
      ccc_of_sigmaCompact_of_extremallyDisconnected_of_countablePiCharacter
        (fun P hP ↦ (hPlim_open_ne P (h𝒜sub hP).1).1)
        (fun P hP ↦ (hPlim_open_ne P (h𝒜sub hP).1).2)
        h𝒜disj
    have hstage : ∀ P : 𝒜, ∃ α : OmegaOne, ∃ x : X, x ∈ D α ∧ P.val ∈ ℬ x := by
      intro P
      have hPmem : P.val ∈ Plim := (h𝒜sub P.property).1
      obtain ⟨x, hxDlim, hPx⟩ := mem_iUnion₂.mp hPmem
      obtain ⟨α, hxα⟩ := mem_iUnion.mp hxDlim
      exact ⟨α, x, hxα, hPx⟩
    choose αOf xOf hspec using hstage
    have hcnt_range : (range αOf).Countable := by
      have := h𝒜_cnt.to_subtype
      exact countable_range αOf
    obtain ⟨m, hm⟩ := OmegaOne.bddAbove_of_countable hcnt_range
    obtain ⟨α, hα⟩ := exists_gt m
    let Eα : Set X := ⋃ β : Iio α, D β.val
    have h𝒜_sub_Pα : 𝒜 ⊆ Pof Eα := by
      intro P hP
      let P' : 𝒜 := ⟨P, hP⟩
      have hmem : αOf P' ∈ range αOf := ⟨P', rfl⟩
      have hlt : αOf P' < α := lt_of_le_of_lt (hm hmem) hα
      have hxE : xOf P' ∈ Eα := mem_iUnion.mpr ⟨⟨αOf P', hlt⟩, (hspec P').1⟩
      exact mem_iUnion₂.mpr ⟨xOf P', hxE, (hspec P').2⟩
    obtain ⟨f, hf⟩ := exists_seq_option_union_eq h𝒜_sub_Pα h𝒜_cnt
    have hcompl_ne : (closure (⋃ n, optSet (f n)))ᶜ.Nonempty := by
      obtain ⟨c, hcC⟩ := hCne
      refine ⟨c, ?_⟩
      rw [hf]
      intro hccl
      obtain ⟨z, hzC, hz𝒜⟩ := (mem_closure_iff.mp hccl) C hCopen hcC
      obtain ⟨P, hP𝒜, hzP⟩ := mem_sUnion.mp hz𝒜
      exact Set.disjoint_left.mp (h𝒜sub hP𝒜).2 hzP hzC
    let x : X := hcompl_ne.some
    have hx_notcl : x ∉ closure (⋃₀ 𝒜) := by
      rw [← hf]
      exact hcompl_ne.some_mem
    have hxDlim : x ∈ Dlim := by
      refine mem_iUnion.mpr ⟨α, ?_⟩
      rw [show D α = step (⋃ β : Iio α, D β.val) by dsimp only [D]; rw [WellFounded.fix_eq]]
      exact Or.inr ⟨f, hcompl_ne, rfl⟩
    have hxnotC : x ∉ C := hCD x hxDlim
    let O : Set X := (closure (⋃₀ 𝒜))ᶜ ∩ Cᶜ
    have hO_open : IsOpen O := isClosed_closure.isOpen_compl.inter hCclosed.isOpen_compl
    have hxO : x ∈ O := ⟨hx_notcl, hxnotC⟩
    obtain ⟨Q, hQℬ, hQO⟩ := (hℬ_base x).2 O hO_open hxO
    have hQPlim : Q ∈ Plim := mem_iUnion₂.mpr ⟨x, hxDlim, hQℬ⟩
    have hQdisjC : Disjoint Q C := Set.disjoint_left.mpr fun z hzQ hzC ↦ (hQO hzQ).2 hzC
    have hQdisj𝒜 : ∀ P ∈ 𝒜, Disjoint Q P := fun P hP𝒜 ↦
      Set.disjoint_left.mpr fun z hzQ hzP ↦
        (hQO hzQ).1 (subset_closure (mem_sUnion.mpr ⟨P, hP𝒜, hzP⟩))
    exact h𝒜max Q ⟨hQPlim, hQdisjC⟩ ((hℬ_base x).1 Q hQℬ).2 hQdisj𝒜
  let Clopen : Set (Set X) := {C : Set X | IsClosed C ∧ IsOpen C}
  let Φ : (ℕ → Option Plim) → Set X := fun f ↦ closure (⋃ n, optSet (f n))
  have hClopen_sub : Clopen ⊆ range Φ := by
    rintro C ⟨hCclosed, hCopen⟩
    let ℱC : Set (Set X) := {P ∈ Plim | P ⊆ C}
    obtain ⟨𝒜, h𝒜sub, h𝒜disj, h𝒜max⟩ := exists_maximal_pairwiseDisjoint ℱC
    have h𝒜_cnt : 𝒜.Countable :=
      ccc_of_sigmaCompact_of_extremallyDisconnected_of_countablePiCharacter
        (fun P hP ↦ (hPlim_open_ne P (h𝒜sub hP).1).1)
        (fun P hP ↦ (hPlim_open_ne P (h𝒜sub hP).1).2)
        h𝒜disj
    have h𝒜_sub_Plim : 𝒜 ⊆ Plim := fun P hP ↦ (h𝒜sub hP).1
    obtain ⟨f, hf⟩ := exists_seq_option_union_eq h𝒜_sub_Plim h𝒜_cnt
    refine ⟨f, ?_⟩
    change closure (⋃ n, optSet (f n)) = C
    rw [hf]
    apply Subset.antisymm
    · refine closure_minimal ?_ hCclosed
      rintro z ⟨P, hP𝒜, hzP⟩
      exact (h𝒜sub hP𝒜).2 hzP
    · intro c hcC
      by_contra hc_notcl
      let U : Set X := C ∩ (closure (⋃₀ 𝒜))ᶜ
      have hU_open_cl : IsOpen (closure (⋃₀ 𝒜)) :=
        ExtremallyDisconnected.open_closure _
          (isOpen_sUnion fun P hP ↦ (hPlim_open_ne P (h𝒜sub hP).1).1)
      have hU_closed : IsClosed U := hCclosed.inter hU_open_cl.isClosed_compl
      have hU_open : IsOpen U := hCopen.inter isClosed_closure.isOpen_compl
      obtain ⟨d, hdU, hdDlim⟩ := hclopen_meets U hU_closed hU_open ⟨c, hcC, hc_notcl⟩
      obtain ⟨Q, hQℬ, hQU⟩ := (hℬ_base d).2 U hU_open hdU
      have hQPlim : Q ∈ Plim := mem_iUnion₂.mpr ⟨d, hdDlim, hQℬ⟩
      have hQC : Q ⊆ C := hQU.trans inter_subset_left
      have hQdisj : ∀ P ∈ 𝒜, Disjoint Q P := fun P hP𝒜 ↦
        Set.disjoint_left.mpr fun z hzQ hzP ↦
          (hQU hzQ).2 (subset_closure (mem_sUnion.mpr ⟨P, hP𝒜, hzP⟩))
      exact h𝒜max Q ⟨hQPlim, hQC⟩ ((hℬ_base d).1 Q hQℬ).2 hQdisj
  have hClopen_card : #Clopen ≤ Cardinal.continuum := by
    calc
      #Clopen ≤ #(range Φ) := Cardinal.mk_le_mk_of_subset hClopen_sub
      _ ≤ #(ℕ → Option Plim) := Cardinal.mk_range_le
      _ ≤ Cardinal.continuum := card_arrow_option_le_continuum hPlim_card
  let Ψ : X → Set Clopen := fun x ↦ {C : Clopen | x ∈ C.val}
  have hΨ_inj : Function.Injective Ψ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hUopen, hVopen, hxU, hyV, hUV⟩ := t2_separation hne
    have hclU_mem : closure U ∈ Clopen :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure U hUopen⟩
    let C : Clopen := ⟨closure U, hclU_mem⟩
    have hxC : C ∈ Ψ x := subset_closure hxU
    have hyC : y ∈ closure U := by
      change C ∈ Ψ y
      rw [← hxy]
      exact hxC
    obtain ⟨z, hzV, hzU⟩ := (mem_closure_iff.mp hyC) V hVopen hyV
    exact Set.disjoint_left.mp hUV hzU hzV
  calc
    #X ≤ #(Set Clopen) := Cardinal.mk_le_of_injective hΨ_inj
    _ = 2 ^ #Clopen := Cardinal.mk_set
    _ ≤ 2 ^ Cardinal.continuum := Cardinal.power_le_power_left two_ne_zero hClopen_card

/-! ### 7. Finite CB-rank, hereditarily paracompact, locally compact, Hausdorff ⇒ proximal -/

private structure DiscIdx (α : Type*) where
  val : α

private instance (α : Type*) : TopologicalSpace (DiscIdx α) := ⊥

private theorem proximalSpace_discIdx (α : Type*) : ProximalSpace (DiscIdx α) :=
  ProximalSpace.mk
    ⟨⊥, rfl, fun _ _ ↦ SetRel.id, fun _ _ ↦ Filter.mem_principal_self _,
      fun _ _ z hz ↦ ⟨z, tendsto_const_nhds.congr fun n ↦ (SetRel.mem_id.mp (hz n)).symm⟩⟩

private theorem hereditarilyParacompactSpace_subtype {X : Type*} [TopologicalSpace X]
    [hX : HereditarilyParacompactSpace X] (S : Set X) :
    HereditarilyParacompactSpace S := ⟨fun T ↦ by
  have hemb : Topology.IsEmbedding (fun x : T ↦ x.val.val) :=
    Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal
  have hEq : range (fun x : T ↦ x.val.val) = Subtype.val '' T := by
    ext b
    exact ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, x.property, hx⟩, fun ⟨a, ha, h⟩ ↦ ⟨⟨a, ha⟩, h⟩⟩
  have hhomeo : T ≃ₜ (Subtype.val '' T : Set X) :=
    hemb.toHomeomorph.trans (Homeomorph.setCongr hEq)
  have : ParacompactSpace (Subtype.val '' T : Set X) := hX.out (Subtype.val '' T)
  exact hhomeo.paracompactSpace_iff.2 inferInstance⟩

private theorem cbDerivedSet_mono' {X : Type*} [TopologicalSpace X] {s t : Set X} (h : s ⊆ t) :
    cbDerivedSet s ⊆ cbDerivedSet t := by
  rintro x ⟨hxs, hxcl⟩
  exact ⟨h hxs, closure_mono (sdiff_subset_sdiff_left h) hxcl⟩

private theorem cbDerivedSetIter_mono' {X : Type*} [TopologicalSpace X] {s t : Set X} (h : s ⊆ t) :
    ∀ k : ℕ, cbDerivedSetIter k s ⊆ cbDerivedSetIter k t
  | 0 => h
  | k + 1 => cbDerivedSet_mono' (cbDerivedSetIter_mono' h k)

private theorem cbDerivedSetIter_subset' {X : Type*} [TopologicalSpace X] :
    ∀ (k : ℕ) (s : Set X), cbDerivedSetIter k s ⊆ s
  | 0, _ => subset_rfl
  | k + 1, s => fun _ ⟨h1, _⟩ ↦ cbDerivedSetIter_subset' k s h1

private theorem isClosed_cbDerivedSet' {X : Type*} [TopologicalSpace X] {s : Set X}
    (hs : IsClosed s) : IsClosed (cbDerivedSet s) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  by_cases hxs : x ∈ s
  · have hxcl : x ∉ closure (s \ {x}) := fun h ↦ hx ⟨hxs, h⟩
    refine ⟨(closure (s \ {x}))ᶜ, ?_, isClosed_closure.isOpen_compl, hxcl⟩
    intro y hy hycb
    have ⟨hys, _⟩ := hycb
    have hy_not_diff : y ∉ s \ {x} := fun h ↦ hy (subset_closure h)
    have hyx : y = x := by
      by_contra hne
      exact hy_not_diff ⟨hys, hne⟩
    exact hx (hyx ▸ hycb)
  · refine ⟨sᶜ, fun _ hy ⟨hys, _⟩ ↦ hy hys, hs.isOpen_compl, hxs⟩

private theorem isClosed_cbDerivedSetIter_univ' {X : Type*} [TopologicalSpace X] :
    ∀ k : ℕ, IsClosed (cbDerivedSetIter k (univ : Set X))
  | 0 => isClosed_univ
  | k + 1 => isClosed_cbDerivedSet' (isClosed_cbDerivedSetIter_univ' k)

private theorem image_cbDerivedSet_subtype_subset' {X : Type*} [TopologicalSpace X] {D : Set X}
    (s : Set D) :
    Subtype.val '' cbDerivedSet s ⊆ cbDerivedSet (Subtype.val '' s) := by
  rintro _ ⟨x, ⟨hxs, hxcl⟩, rfl⟩
  refine ⟨⟨x, hxs, rfl⟩, ?_⟩
  have h1 : x.val ∈ closure (Subtype.val '' (s \ {x})) :=
    image_closure_subset_closure_image continuous_subtypeVal ⟨x, hxcl, rfl⟩
  have h2 : Subtype.val '' (s \ {x}) ⊆ (Subtype.val '' s) \ {x.val} := by
    rintro _ ⟨y, ⟨hys, hyx⟩, rfl⟩
    exact ⟨⟨y, hys, rfl⟩, fun h ↦ hyx (Subtype.ext (mem_singleton_iff.mp h))⟩
  exact closure_mono h2 h1

private theorem image_cbDerivedSetIter_subtype_subset' {X : Type*} [TopologicalSpace X]
    {D : Set X} :
    ∀ (k : ℕ) (s : Set D),
      Subtype.val '' cbDerivedSetIter k s ⊆ cbDerivedSetIter k (Subtype.val '' s)
  | 0, _ => subset_rfl
  | k + 1, s =>
    (image_cbDerivedSet_subtype_subset' _).trans
      (cbDerivedSet_mono' (image_cbDerivedSetIter_subtype_subset' k s))

private theorem exists_compact_open_partition :
    ∀ (n : ℕ) (X : Type u) [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X]
      [HereditarilyParacompactSpace X],
      cbDerivedSetIter n (univ : Set X) = ∅ →
      ∃ 𝒜 : Set (Set X), (∀ K ∈ 𝒜, IsCompact K ∧ IsOpen K) ∧
        𝒜.PairwiseDisjoint id ∧ ⋃₀ 𝒜 = univ
  | 0, X, _, _, _, _, h0 => by
    refine ⟨∅, fun _ h ↦ False.elim h, by simp, ?_⟩
    rw [sUnion_empty]
    exact h0.symm
  | n + 1, X, _, _, _, _, hn1 => by
    classical
    have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
    have : NormalSpace X := inferInstance
    have : RegularSpace X := inferInstance
    have : CollectionwiseNormalSpace X := collectionwiseNormalSpace_of_paracompactSpace
    have : FiniteCantorBendixsonRankSpace X := ⟨⟨n + 1, hn1⟩⟩
    have hzd : ZeroDimensionalSpace X :=
      zeroDimensionalSpace_of_regularSpace_of_normalSpace_of_finiteCBRank
    let L : Set X := cbDerivedSetIter n (univ : Set X)
    have hL_closed : IsClosed L := isClosed_cbDerivedSetIter_univ' n
    have hL_iso : ∀ p ∈ L, p ∉ closure (L \ {p}) := fun p hp hcl ↦ by
      have hmem : p ∈ cbDerivedSetIter (n + 1) (univ : Set X) := ⟨hp, hcl⟩
      rw [hn1] at hmem
      exact hmem
    let H : L → Set X := fun p ↦ {p.val}
    have hH_closed : ∀ p : L, IsClosed (H p) := fun _ ↦ isClosed_singleton
    have hH_disc : IsDiscreteFamily H := by
      intro x
      by_cases hxL : x ∈ L
      · refine ⟨(closure (L \ {x}))ᶜ, isClosed_closure.isOpen_compl, hL_iso x hxL, ?_⟩
        rintro p q ⟨a, haU, hap⟩ ⟨b, hbU, hbq⟩
        have hap' : a = p.val := mem_singleton_iff.mp hap
        have hbq' : b = q.val := mem_singleton_iff.mp hbq
        subst hap'; subst hbq'
        have hpx : p.val = x := by
          by_contra hne
          exact haU (subset_closure ⟨p.property, hne⟩)
        have hqx : q.val = x := by
          by_contra hne
          exact hbU (subset_closure ⟨q.property, hne⟩)
        exact Subtype.ext (hpx.trans hqx.symm)
      · refine ⟨Lᶜ, hL_closed.isOpen_compl, hxL, ?_⟩
        rintro p _ ⟨a, haU, hap⟩
        have hap' : a = p.val := mem_singleton_iff.mp hap
        exact False.elim (haU (hap' ▸ p.property))
    obtain ⟨U, hUo, hHU, hUdisj⟩ :=
      CollectionwiseNormalSpace.disjoint_open_expansion H hH_closed hH_disc
    have hUall_open : IsOpen (⋃ p : L, U p) := isOpen_iUnion hUo
    have hLU_disj : Disjoint L (⋃ p : L, U p)ᶜ :=
      Set.disjoint_left.mpr fun p hp hnot ↦
        hnot (mem_iUnion.mpr ⟨⟨p, hp⟩, hHU ⟨p, hp⟩ (mem_singleton p)⟩)
    obtain ⟨G, H_sep, hGo, hH_sepo, hLG, hUcH, hGH⟩ :=
      normal_separation hL_closed hUall_open.isClosed_compl hLU_disj
    have hK_exists : ∀ p : L, ∃ C : Set X, IsCompact C ∧ IsOpen C ∧ p.val ∈ C ∧ C ⊆ U p ∩ G := by
      intro p
      have hnhds : U p ∩ G ∈ 𝓝 p.val :=
        ((hUo p).inter hGo).mem_nhds ⟨hHU p (mem_singleton p.val), hLG p.property⟩
      obtain ⟨M, hMnhds, hMsub, hMcomp⟩ := LocallyCompactSpace.local_compact_nhds p.val _ hnhds
      obtain ⟨C, ⟨hCclop, hpC⟩, hCM⟩ :=
        (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hzd p.val).mem_iff.mp hMnhds
      exact ⟨C, hMcomp.of_isClosed_subset hCclop.isClosed hCM, hCclop.isOpen, hpC, hCM.trans hMsub⟩
    choose K hKcomp hKopen hpK hKsub using hK_exists
    let R : Set X := (⋃ p : L, K p)ᶜ
    have hR_open : IsOpen R := by
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      by_cases hxH : x ∈ H_sep
      · refine ⟨H_sep, ?_, hH_sepo, hxH⟩
        intro y hy hyU
        obtain ⟨p, hyp⟩ := mem_iUnion.mp hyU
        exact Set.disjoint_left.mp hGH (hKsub p hyp).2 hy
      · have hxU : x ∈ ⋃ p : L, U p := by
          by_contra hnot
          exact hxH (hUcH hnot)
        obtain ⟨p₀, hxp₀⟩ := mem_iUnion.mp hxU
        have hxnotKp₀ : x ∉ K p₀ := fun h ↦ hx (mem_iUnion.mpr ⟨p₀, h⟩)
        refine ⟨U p₀ ∩ (K p₀)ᶜ, ?_,
          (hUo p₀).inter (hKcomp p₀).isClosed.isOpen_compl, ⟨hxp₀, hxnotKp₀⟩⟩
        intro y ⟨hyp₀, hynotKp₀⟩ hyU
        obtain ⟨q, hyq⟩ := mem_iUnion.mp hyU
        by_cases hqp : q = p₀
        · exact hynotKp₀ (hqp ▸ hyq)
        · exact Set.disjoint_left.mp (hUdisj hqp) (hKsub q hyq).1 hyp₀
    have : LocallyCompactSpace R := hR_open.locallyCompactSpace
    have : HereditarilyParacompactSpace R := hereditarilyParacompactSpace_subtype R
    have hR_cb : cbDerivedSetIter n (univ : Set R) = ∅ := by
      have hsub : Subtype.val '' cbDerivedSetIter n (univ : Set R) ⊆ ∅ := by
        intro x hx
        have hx1 : x ∈ cbDerivedSetIter n R := by
          have := image_cbDerivedSetIter_subtype_subset' n (univ : Set R) hx
          simpa only [Subtype.coe_image_univ] using this
        have hxL : x ∈ L := cbDerivedSetIter_mono' (subset_univ R) n hx1
        have hxR : x ∈ R := cbDerivedSetIter_subset' n R hx1
        exact hxR (mem_iUnion.mpr ⟨⟨x, hxL⟩, hpK ⟨x, hxL⟩⟩)
      exact Set.image_eq_empty.mp (Set.subset_empty_iff.mp hsub)
    obtain ⟨𝒜_R, h𝒜_R_co, h𝒜_R_disj, h𝒜_R_cov⟩ := exists_compact_open_partition n R hR_cb
    refine ⟨(fun A : Set R ↦ Subtype.val '' A) '' 𝒜_R ∪ range K, ?_, ?_, ?_⟩
    · rintro _ (⟨A, hA, rfl⟩ | ⟨p, rfl⟩)
      · exact ⟨(h𝒜_R_co A hA).1.image continuous_subtypeVal,
          hR_open.isOpenMap_subtypeVal A (h𝒜_R_co A hA).2⟩
      · exact ⟨hKcomp p, hKopen p⟩
    · intro A hA B hB hne
      change Disjoint A B
      rcases hA with ⟨A₀, hA₀, rfl⟩ | ⟨p, rfl⟩ <;> rcases hB with ⟨B₀, hB₀, rfl⟩ | ⟨q, rfl⟩
      · exact Set.disjoint_image_of_injective Subtype.val_injective
          (h𝒜_R_disj hA₀ hB₀ fun h ↦ hne (congrArg _ h))
      · rw [Set.disjoint_left]
        rintro _ ⟨a, _, rfl⟩ haK
        exact a.property (mem_iUnion.mpr ⟨q, haK⟩)
      · rw [Set.disjoint_left]
        rintro _ haK ⟨b, _, rfl⟩
        exact b.property (mem_iUnion.mpr ⟨p, haK⟩)
      · exact (hUdisj fun h ↦ hne (congrArg K h)).mono
          ((hKsub p).trans inter_subset_left) ((hKsub q).trans inter_subset_left)
    · refine eq_univ_of_forall fun x ↦ ?_
      by_cases hxR : x ∈ R
      · obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp (h𝒜_R_cov.symm ▸ mem_univ (⟨x, hxR⟩ : R))
        exact mem_sUnion.mpr ⟨Subtype.val '' A, Or.inl ⟨A, hA, rfl⟩, ⟨⟨x, hxR⟩, hxA, rfl⟩⟩
      · have hxU : x ∈ ⋃ p : L, K p := by
          by_contra hnot
          exact hxR hnot
        obtain ⟨p, hxp⟩ := mem_iUnion.mp hxU
        exact mem_sUnion.mpr ⟨K p, Or.inr ⟨p, rfl⟩, hxp⟩

/-- Every locally compact, Hausdorff, hereditarily paracompact space of finite Cantor–Bendixson
rank is proximal. -/
theorem proximalSpace_of_finiteCBRank_of_hereditarilyParacompact_of_locallyCompact_of_t2
    {X : Type u} [TopologicalSpace X] [hcb : FiniteCantorBendixsonRankSpace X]
    [HereditarilyParacompactSpace X] [LocallyCompactSpace X] [T2Space X] :
    ProximalSpace X := by
  classical
  obtain ⟨n, hn⟩ := hcb.exists_cbDerivedSetIter_eq_empty
  have : ScatteredSpace X := scatteredSpace_of_finiteCantorBendixsonRankSpace
  obtain ⟨𝒜, h𝒜, hdisj, hcov⟩ := exists_compact_open_partition n X hn
  have hcorson : ∀ K : 𝒜, ∃ (Γ : Type u) (e : K.val → Γ → ℝ),
      Topology.IsEmbedding e ∧ ∀ x : K.val, {γ : Γ | e x γ ≠ 0}.Countable := by
    intro K
    have : CompactSpace K.val := isCompact_iff_compactSpace.mp (h𝒜 K.val K.property).1
    have : HereditarilyParacompactSpace K.val := hereditarilyParacompactSpace_subtype K.val
    have : ScatteredSpace K.val :=
      ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have : EberleinCompactSpace K.val :=
      CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein
    have hc : CorsonCompactSpace K.val := CompactHausdorff.eberleinCompact_corsonCompact
    exact hc.out.2.2
  choose Γ e he hsupp using hcorson
  have hpick_ex : ∀ x : X, ∃ K ∈ 𝒜, x ∈ K := fun x ↦ mem_sUnion.mp (hcov.symm ▸ mem_univ x)
  let pick : X → 𝒜 :=
    fun x ↦ ⟨Classical.choose (hpick_ex x), (Classical.choose_spec (hpick_ex x)).1⟩
  have hmem_pick : ∀ x : X, x ∈ (pick x).val := fun x ↦ (Classical.choose_spec (hpick_ex x)).2
  have hpick_eq : ∀ {x : X} {K : 𝒜}, x ∈ K.val → pick x = K := by
    intro x K hxK
    by_contra hne
    have hne' : (pick x).val ≠ K.val := fun h ↦ hne (Subtype.ext h)
    exact Set.disjoint_left.mp (hdisj (pick x).property K.property hne') (hmem_pick x) hxK
  let Γ_total : Type u := 𝒜 ⊕ Σ K : 𝒜, Γ K
  let g_raw : X → Γ_total → ℝ := fun x α ↦
    match α with
    | Sum.inl K => if x ∈ K.val then 1 else 0
    | Sum.inr ⟨K, γ⟩ => if h : x ∈ K.val then e K ⟨x, h⟩ γ else 0
  have hg_raw_cont : Continuous g_raw := by
    refine continuous_pi fun α ↦ ?_
    rcases α with K | ⟨K, γ⟩
    · rw [continuous_iff_continuousAt]
      intro x
      by_cases hx : x ∈ K.val
      · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
        filter_upwards [(h𝒜 K.val K.property).2.mem_nhds hx] with z hz
        exact (ite_eq_left hz).symm
      · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(h𝒜 K.val K.property).1.isClosed.isOpen_compl.mem_nhds hx] with z hz
        have hz' : z ∉ K.val := hz
        change (0 : ℝ) = if z ∈ K.val then 1 else 0
        rw [ite_eq_right hz']
    · rw [continuous_iff_continuousAt]
      intro x
      by_cases hx : x ∈ K.val
      · have hOn : ContinuousOn (fun z : X ↦ g_raw z (Sum.inr ⟨K, γ⟩)) K.val := by
          rw [continuousOn_iff_continuous_domRestrict]
          have hEq : K.val.domRestrict (fun z : X ↦ g_raw z (Sum.inr ⟨K, γ⟩)) =
              fun z : K.val ↦ e K z γ := by
            funext z
            exact dite_eq_left z.property
          rw [hEq]
          exact (continuous_apply γ).comp (he K).continuous
        exact hOn.continuousAt ((h𝒜 K.val K.property).2.mem_nhds hx)
      · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(h𝒜 K.val K.property).1.isClosed.isOpen_compl.mem_nhds hx] with z hz
        have hz' : z ∉ K.val := hz
        change (0 : ℝ) = if h : z ∈ K.val then e K ⟨z, h⟩ γ else 0
        rw [dite_eq_right hz']
  have hg_raw_inj : Function.Injective g_raw := by
    intro x y hxy
    have h1 := congrFun hxy (Sum.inl (pick x) : Γ_total)
    have hl1 : g_raw x (Sum.inl (pick x) : Γ_total) = 1 := ite_eq_left (hmem_pick x)
    have hyK : y ∈ (pick x).val := by
      by_contra hnot
      have hr1 : g_raw y (Sum.inl (pick x) : Γ_total) = 0 := ite_eq_right hnot
      rw [hl1, hr1] at h1
      exact one_ne_zero h1
    have heeq : e (pick x) ⟨x, hmem_pick x⟩ = e (pick x) ⟨y, hyK⟩ := by
      funext γ
      have hγ := congrFun hxy (Sum.inr ⟨pick x, γ⟩ : Γ_total)
      have hl : g_raw x (Sum.inr ⟨pick x, γ⟩ : Γ_total) = e (pick x) ⟨x, hmem_pick x⟩ γ :=
        dite_eq_left (hmem_pick x)
      have hr : g_raw y (Sum.inr ⟨pick x, γ⟩ : Γ_total) = e (pick x) ⟨y, hyK⟩ γ :=
        dite_eq_left hyK
      rw [hl, hr] at hγ
      exact hγ
    exact congrArg Subtype.val ((he (pick x)).injective heeq)
  have hg_raw_ind : Topology.IsInducing g_raw := by
    refine ⟨hg_raw_cont.le_induced.antisymm fun U hUo ↦ ?_⟩
    have hV : ∀ K : 𝒜, ∃ V : Set (Γ K → ℝ), IsOpen V ∧ e K ⁻¹' V = Subtype.val ⁻¹' U :=
      fun K ↦ (he K).isInducing.isOpen_iff.mp (hUo.preimage continuous_subtypeVal)
    choose V hVo hVpre using hV
    let W : 𝒜 → Set (Γ_total → ℝ) := fun K ↦
      (fun h : Γ_total → ℝ ↦ h (Sum.inl K : Γ_total)) ⁻¹' Ioi (0 : ℝ) ∩
      (fun h : Γ_total → ℝ ↦ fun γ : Γ K ↦ h (Sum.inr ⟨K, γ⟩ : Γ_total)) ⁻¹' V K
    refine ⟨⋃ K : 𝒜, W K, isOpen_iUnion fun K ↦ ?_, ?_⟩
    · exact (isOpen_Ioi.preimage (continuous_apply (Sum.inl K : Γ_total))).inter
        ((hVo K).preimage (continuous_pi fun γ ↦ continuous_apply (Sum.inr ⟨K, γ⟩ : Γ_total)))
    · ext x
      simp only [mem_preimage, mem_iUnion]
      constructor
      · rintro ⟨K, hx1, hx2⟩
        have hxK : x ∈ K.val := by
          by_contra hnot
          have h0 : g_raw x (Sum.inl K : Γ_total) = 0 := ite_eq_right hnot
          have hpos : (0 : ℝ) < g_raw x (Sum.inl K : Γ_total) := hx1
          rw [h0] at hpos
          exact lt_irrefl (0 : ℝ) hpos
        have heq : (fun γ ↦ g_raw x (Sum.inr ⟨K, γ⟩ : Γ_total)) = e K ⟨x, hxK⟩ := by
          funext γ
          exact dite_eq_left hxK
        have hx2' : (fun γ ↦ g_raw x (Sum.inr ⟨K, γ⟩ : Γ_total)) ∈ V K := hx2
        rw [heq] at hx2'
        have hmem : (⟨x, hxK⟩ : K.val) ∈ e K ⁻¹' V K := hx2'
        rw [hVpre K] at hmem
        exact hmem
      · intro hxU
        refine ⟨pick x, ?_, ?_⟩
        · change (0 : ℝ) < g_raw x (Sum.inl (pick x) : Γ_total)
          have h1 : g_raw x (Sum.inl (pick x) : Γ_total) = 1 := ite_eq_left (hmem_pick x)
          rw [h1]
          exact zero_lt_one
        · change (fun γ ↦ g_raw x (Sum.inr ⟨pick x, γ⟩ : Γ_total)) ∈ V (pick x)
          have heq : (fun γ ↦ g_raw x (Sum.inr ⟨pick x, γ⟩ : Γ_total)) =
              e (pick x) ⟨x, hmem_pick x⟩ := by
            funext γ
            exact dite_eq_left (hmem_pick x)
          rw [heq]
          have hmem : (⟨x, hmem_pick x⟩ : (pick x).val) ∈ e (pick x) ⁻¹' V (pick x) := by
            rw [hVpre (pick x)]
            exact hxU
          exact hmem
  have hg_supp : ∀ x : X, {α : Γ_total | g_raw x α ≠ 0}.Countable := by
    intro x
    refine ((Set.countable_singleton (Sum.inl (pick x) : Γ_total)).union
      ((hsupp (pick x) ⟨x, hmem_pick x⟩).image
        (fun γ ↦ (Sum.inr ⟨pick x, γ⟩ : Γ_total)))).mono ?_
    rintro (K | ⟨K, γ⟩) hmem
    · change g_raw x (Sum.inl K) ≠ 0 at hmem
      have hxK : x ∈ K.val := by
        by_contra hnot
        have h0 : g_raw x (Sum.inl K) = 0 := ite_eq_right hnot
        exact hmem h0
      exact Or.inl (congrArg (Sum.inl : 𝒜 → Γ_total) (hpick_eq hxK).symm)
    · change g_raw x (Sum.inr ⟨K, γ⟩) ≠ 0 at hmem
      have hxK : x ∈ K.val := by
        by_contra hnot
        have h0 : g_raw x (Sum.inr ⟨K, γ⟩) = 0 := by
          change (if h : x ∈ K.val then e K ⟨x, h⟩ γ else 0) = 0
          rw [dite_eq_right hnot]
        exact hmem h0
      have hKp : K = pick x := (hpick_eq hxK).symm
      subst hKp
      have hval : g_raw x (Sum.inr ⟨pick x, γ⟩) = e (pick x) ⟨x, hmem_pick x⟩ γ := by
        change (if h : x ∈ (pick x).val then e (pick x) ⟨x, h⟩ γ else 0) = _
        rw [dite_eq_left (hmem_pick x)]
      rw [hval] at hmem
      exact Or.inr ⟨γ, hmem, rfl⟩
  have hg_raw_emb : Topology.IsEmbedding g_raw := ⟨hg_raw_ind, hg_raw_inj⟩
  obtain ⟨g, hg_emb⟩ := PointGames.lift_sigma hg_raw_emb hg_supp
  let Φ : X → DiscIdx 𝒜 × PointGames.sigmaGroup Γ_total := fun x ↦ (⟨pick x⟩, g x)
  have hpick_cont : Continuous (fun x : X ↦ (⟨pick x⟩ : DiscIdx 𝒜)) := by
    rw [continuous_iff_continuousAt]
    intro x
    refine (continuousAt_const (y := (⟨pick x⟩ : DiscIdx 𝒜))).congr ?_
    filter_upwards [(h𝒜 (pick x).val (pick x).property).2.mem_nhds (hmem_pick x)] with z hz
    exact congrArg DiscIdx.mk (hpick_eq hz).symm
  have hΦ_cont : Continuous Φ := hpick_cont.prodMk hg_emb.continuous
  have hΦ_inj : Function.Injective Φ := fun _ _ h ↦ hg_emb.injective (congrArg Prod.snd h)
  have hΦ_closed : IsClosedMap Φ := by
    intro C hC
    have : DiscreteTopology (DiscIdx 𝒜) := ⟨rfl⟩
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    rintro ⟨⟨K⟩, y⟩ hp
    let S_K : Set (PointGames.sigmaGroup Γ_total) := g '' (C ∩ K.val)
    have hSK_closed : IsClosed S_K :=
      (((h𝒜 K.val K.property).1.inter_left hC).image hg_emb.continuous).isClosed
    refine ⟨({DiscIdx.mk K} : Set (DiscIdx 𝒜)) ×ˢ S_Kᶜ, ?_,
      (isOpen_discrete {DiscIdx.mk K}).prod hSK_closed.isOpen_compl, ⟨mem_singleton _, ?_⟩⟩
    · rintro q ⟨hq1, hq2⟩ ⟨x, hxC, rfl⟩
      have hpx : pick x = K := congrArg DiscIdx.val (mem_singleton_iff.mp hq1)
      have hxK : x ∈ K.val := hpx ▸ hmem_pick x
      exact hq2 ⟨x, ⟨hxC, hxK⟩, rfl⟩
    · rintro ⟨x, ⟨hxC, hxK⟩, hgx⟩
      exact hp ⟨x, hxC, Prod.ext (congrArg DiscIdx.mk (hpick_eq hxK)) hgx⟩
  have hEmb : Topology.IsClosedEmbedding Φ :=
    Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap hΦ_cont hΦ_inj hΦ_closed
  have : ProximalSpace (DiscIdx 𝒜 × PointGames.sigmaGroup Γ_total) :=
    ProximalSpace.prod (proximalSpace_discIdx 𝒜) PointGames.sigma_proximal
  exact ProximalSpace.of_closedEmbedding hEmb

/-! ### 8. Normal + finite CB-rank ⇒ ultranormal; with open path components + ccc ⇒ k-Rothberger -/

private theorem cbDerivedSetIter_succ_eq {X : Type*} [TopologicalSpace X] (k : ℕ) (s : Set X) :
    cbDerivedSetIter (k + 1) s = cbDerivedSetIter k (cbDerivedSet s) := by
  induction k with
  | zero => rfl
  | succ m hm =>
    change cbDerivedSet (cbDerivedSetIter (m + 1) s) =
      cbDerivedSet (cbDerivedSetIter m (cbDerivedSet s))
    rw [hm]

private theorem not_mem_cbDerivedSet_univ_iff_isOpen_singleton {X : Type*} [TopologicalSpace X]
    {x : X} :
    x ∉ cbDerivedSet (univ : Set X) ↔ IsOpen ({x} : Set X) := by
  simp only [cbDerivedSet, mem_ofPred_eq, mem_univ, true_and, mem_closure_iff_nhds]
  constructor
  · intro h
    push Not at h
    obtain ⟨U, hU, hdisj⟩ := h
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    have heq : V = {x} := by
      refine subset_antisymm (fun y hyV ↦ ?_) (singleton_subset_iff.mpr hxV)
      by_contra hyx
      exact (Set.eq_empty_iff_forall_notMem.mp hdisj) y ⟨hVU hyV, mem_univ y, hyx⟩
    exact heq ▸ hVo
  · intro hopen h
    obtain ⟨y, hyx, -, hyne⟩ := h {x} (hopen.mem_nhds rfl)
    exact hyne (mem_singleton_iff.mp hyx)

private theorem isClosed_cbDerivedSet_univ' {X : Type*} [TopologicalSpace X] :
    IsClosed (cbDerivedSet (univ : Set X)) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  exact ⟨{x}, singleton_subset_iff.mpr hx,
    not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx, rfl⟩

private theorem cbDerivedSet_subtype_val_eq {X : Type*} [TopologicalSpace X] {D : Set X}
    (s : Set D) :
    Subtype.val '' cbDerivedSet s = cbDerivedSet (Subtype.val '' s) := by
  ext x
  constructor
  · rintro ⟨⟨x, hxD⟩, ⟨hxs, hxcl⟩, rfl⟩
    refine ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.mp hxcl _ (hUo.preimage continuous_subtypeVal) hxU
    exact ⟨y.val, hyU, ⟨y, hys, rfl⟩, fun h ↦ hyx (Subtype.ext h)⟩
  · rintro ⟨⟨⟨x, hxD⟩, hxs, rfl⟩, hxcl⟩
    refine ⟨⟨x, hxD⟩, ⟨hxs, ?_⟩, rfl⟩
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨y, hyW, ⟨z, hzs, rfl⟩, hzx⟩ := mem_closure_iff.mp hxcl W hWo hxU
    exact ⟨z, hyW, hzs, fun h ↦ hzx (congrArg Subtype.val h)⟩

private theorem cbDerivedSetIter_subtype_val_eq {X : Type*} [TopologicalSpace X] {D : Set X}
    (n : ℕ) (s : Set D) :
    Subtype.val '' cbDerivedSetIter n s = cbDerivedSetIter n (Subtype.val '' s) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Subtype.val '' cbDerivedSet (cbDerivedSetIter n s) =
      cbDerivedSet (cbDerivedSetIter n (Subtype.val '' s))
    rw [cbDerivedSet_subtype_val_eq, ih]

private theorem normalSpace_of_isClosed' {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {D : Set X} (hD : IsClosed D) : NormalSpace D := by
  refine ⟨fun s t hs ht hst ↦ ?_⟩
  have hs' : IsClosed (Subtype.val '' s) := hD.isClosedEmbedding_subtypeVal.isClosedMap _ hs
  have ht' : IsClosed (Subtype.val '' t) := hD.isClosedEmbedding_subtypeVal.isClosedMap _ ht
  have hdisj : Disjoint (Subtype.val '' s) (Subtype.val '' t) :=
    Set.disjoint_image_of_injective Subtype.val_injective hst
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation hs' ht' hdisj
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hUo.preimage continuous_subtypeVal,
    hVo.preimage continuous_subtypeVal, fun a ha ↦ hsU ⟨a, ha, rfl⟩,
    fun b hb ↦ htV ⟨b, hb, rfl⟩, hUV.preimage Subtype.val⟩

private theorem ultranormal_of_cbRank :
    ∀ (n : ℕ) (Y : Type u) [TopologicalSpace Y] [NormalSpace Y],
      cbDerivedSetIter n (univ : Set Y) = ∅ →
      ∀ {A B : Set Y}, IsClosed A → IsClosed B → Disjoint A B →
        ∃ G : Set Y, IsClopen G ∧ A ⊆ G ∧ Disjoint G B := by
  intro n
  induction n with
  | zero =>
    intro Y _ _ h0 A B _ _ _
    refine ⟨∅, ⟨isClosed_empty, isOpen_empty⟩, fun y _ ↦ ?_,
      Set.disjoint_left.mpr fun _ h ↦ h.elim⟩
    have : y ∈ (∅ : Set Y) := h0 ▸ mem_univ y
    exact this
  | succ n ih =>
    intro Y _ _ hn1 A B hA hB hAB
    let D : Set Y := cbDerivedSet (univ : Set Y)
    have hD_closed : IsClosed D := isClosed_cbDerivedSet_univ'
    have : NormalSpace D := normalSpace_of_isClosed' hD_closed
    have hDn : cbDerivedSetIter n (univ : Set D) = ∅ := by
      have himg : Subtype.val '' cbDerivedSetIter n (univ : Set D) = ∅ := by
        rw [cbDerivedSetIter_subtype_val_eq, Subtype.coe_image_univ,
          ← cbDerivedSetIter_succ_eq, hn1]
      exact image_eq_empty.mp himg
    obtain ⟨K, hKclop, hAK, hKB⟩ := ih D hDn
      (hA.preimage continuous_subtypeVal) (hB.preimage continuous_subtypeVal)
      (hAB.preimage Subtype.val)
    let K₁ : Set Y := Subtype.val '' K
    let K₂ : Set Y := Subtype.val '' Kᶜ
    have hK₁_closed : IsClosed K₁ :=
      hD_closed.isClosedEmbedding_subtypeVal.isClosedMap _ hKclop.isClosed
    have hK₂_closed : IsClosed K₂ :=
      hD_closed.isClosedEmbedding_subtypeVal.isClosedMap _ hKclop.isOpen.isClosed_compl
    have hdisj : Disjoint (A ∪ K₁) (B ∪ K₂) := by
      rw [Set.disjoint_left]
      rintro z (hzA | ⟨w, hwK, rfl⟩) (hzB | ⟨w', hw'K, heq⟩)
      · exact Set.disjoint_left.mp hAB hzA hzB
      · rw [← heq] at hzA
        exact hw'K (hAK hzA)
      · exact Set.disjoint_left.mp hKB hwK hzB
      · rw [Subtype.ext heq] at hw'K
        exact hw'K hwK
    obtain ⟨G, H, hGo, hHo, hAKG, hBKH, hGH⟩ :=
      normal_separation (hA.union hK₁_closed) (hB.union hK₂_closed) hdisj
    have hG_closed : IsClosed G := by
      rw [← closure_eq_iff_isClosed]
      refine subset_antisymm (fun z hzcl ↦ ?_) subset_closure
      by_cases hzD : z ∈ D
      · have hz_notH : z ∉ H := fun hzH ↦ by
          obtain ⟨w, hwH, hwG⟩ := mem_closure_iff.mp hzcl H hHo hzH
          exact Set.disjoint_left.mp hGH hwG hwH
        have hzK : (⟨z, hzD⟩ : D) ∈ K := by_contra fun hzKc ↦
          hz_notH (hBKH (Or.inr ⟨⟨z, hzD⟩, hzKc, rfl⟩))
        exact hAKG (Or.inr ⟨⟨z, hzD⟩, hzK, rfl⟩)
      · have hz_open : IsOpen ({z} : Set Y) :=
          not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hzD
        obtain ⟨w, hwz, hwG⟩ := mem_closure_iff.mp hzcl {z} hz_open rfl
        exact (mem_singleton_iff.mp hwz) ▸ hwG
    refine ⟨G, ⟨hG_closed, hGo⟩, subset_union_left.trans hAKG, ?_⟩
    exact Set.disjoint_left.mpr fun z hzG hzB ↦ Set.disjoint_left.mp hGH hzG (hBKH (Or.inl hzB))

/-- Every normal space of finite Cantor–Bendixson rank is ultranormal (without `T₁`). -/
theorem ultranormalSpace_of_normalSpace_of_finiteCBRank
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [hCB : FiniteCantorBendixsonRankSpace X] :
    UltranormalSpace X := by
  obtain ⟨n, hn⟩ := hCB.exists_cbDerivedSetIter_eq_empty
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  obtain ⟨G, hGclop, hAG, hGB⟩ := ultranormal_of_cbRank n X hn hA hB hAB
  exact ⟨G, hGclop, hAG, hGB.subset_compl_left⟩

private theorem isCompact_pathComponent_of_normal_finiteCB_openPaths {X : Type u}
    [TopologicalSpace X] [NormalSpace X]
    (hCB : FiniteCantorBendixsonRankSpace X)
    (hOPC : LocalHomotopy.OpenPathComponents X) (x : X) :
    IsCompact (pathComponent x) := by
  classical
  have ho : ∀ y : X, IsOpen (pathComponent y) := LocalHomotopy.paths_iff.mp hOPC
  let P : Set X := pathComponent x
  have hP_closed : IsClosed P := by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.mpr fun z hz ↦ Filter.mem_of_superset
      ((ho z).mem_nhds (mem_pathComponent_self z)) fun w hw hxw ↦ ?_
    exact hz (Joined.trans hxw (Joined.symm hw))
  have : NormalSpace P := normalSpace_of_isClosed' hP_closed
  have : PathConnectedSpace P :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  obtain ⟨N, hN⟩ := hCB.exists_cbDerivedSetIter_eq_empty
  have hP_cb : ∃ n : ℕ, cbDerivedSetIter n (univ : Set P) = ∅ := by
    have himg : (Subtype.val : P → X) '' cbDerivedSetIter N (univ : Set P) = ∅ := by
      rw [cbDerivedSetIter_subtype_val_eq, Subtype.coe_image_univ]
      exact subset_empty_iff.mp (hN ▸ cbDerivedSetIter_mono' (subset_univ P) N)
    exact ⟨N, Set.image_eq_empty.mp himg⟩
  let m : ℕ := Nat.find hP_cb
  have hm : cbDerivedSetIter m (univ : Set P) = ∅ := Nat.find_spec hP_cb
  have hm_ne : m ≠ 0 := by
    intro h0
    have hm0 : (univ : Set P) = ∅ := by rw [h0] at hm; exact hm
    have hmem : (⟨x, mem_pathComponent_self x⟩ : P) ∈ (∅ : Set P) := by
      rw [← hm0]; exact mem_univ _
    exact hmem
  obtain ⟨k, hk⟩ : ∃ k : ℕ, m = k + 1 := by
    cases hm' : m with
    | zero => exact (hm_ne hm').elim
    | succ k => exact ⟨k, rfl⟩
  let M : Set P := cbDerivedSetIter k (univ : Set P)
  have hM_ne : M.Nonempty := Set.ne_empty_iff_nonempty.mp (Nat.find_min hP_cb (show k < m by omega))
  have hM_der : cbDerivedSet M = ∅ := by
    change cbDerivedSetIter (k + 1) (univ : Set P) = ∅
    rw [← hk]; exact hm
  have hM_closed : IsClosed M := isClosed_cbDerivedSetIter_univ' k
  obtain ⟨p, hpM⟩ := hM_ne
  have hp_closed : IsClosed ({p} : Set P) := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    have hzM : z ∈ M := by
      rw [← hM_closed.closure_eq]
      exact closure_mono (singleton_subset_iff.mpr hpM) hz
    by_contra hzp
    have hsub : ({p} : Set P) ⊆ M \ {z} := singleton_subset_iff.mpr
      ⟨hpM, fun h ↦ hzp (mem_singleton_iff.mpr (mem_singleton_iff.mp h).symm)⟩
    have hzder : z ∈ cbDerivedSet M := ⟨hzM, closure_mono hsub hz⟩
    rw [hM_der] at hzder
    exact hzder
  have hp_univ : ∀ U : Set P, IsOpen U → p ∈ U → U = univ := by
    intro U hUo hpU
    have hdisj : Disjoint ({p} : Set P) Uᶜ :=
      Set.disjoint_left.mpr fun y hyp hyUc ↦ hyUc (by rw [mem_singleton_iff.mp hyp]; exact hpU)
    obtain ⟨G, hGclop, hpG, hGUc⟩ :=
      ultranormal_of_cbRank m P hm hp_closed hUo.isClosed_compl hdisj
    have hG_univ : G = univ := hGclop.eq_univ ⟨p, hpG (mem_singleton p)⟩
    apply eq_univ_of_forall
    intro y
    by_contra hyU
    exact Set.disjoint_left.mp hGUc (by rw [hG_univ]; exact mem_univ y) hyU
  refine isCompact_of_finite_subcover fun U hUo hUcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov p.property)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  have hpre_univ : (Subtype.val ⁻¹' U i : Set P) = univ :=
    hp_univ _ ((hUo i).preimage continuous_subtypeVal) hi
  change (⟨y, hy⟩ : P) ∈ Subtype.val ⁻¹' U i
  rw [hpre_univ]
  exact mem_univ _

/-- Every normal space of finite Cantor–Bendixson rank with open path components and the
countable chain condition is `k`-Rothberger. -/
theorem kRothberger_of_normalSpace_of_finiteCBRank_of_openPathComponents_of_ccc
    {X : Type u} [TopologicalSpace X] [NormalSpace X]
    [hCB : FiniteCantorBendixsonRankSpace X] (hOPC : LocalHomotopy.OpenPathComponents X)
    (hCCC : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    CoverGames.Wins .compact .one .sequence X := by
  classical
  rcases isEmpty_or_nonempty X with _ | hne
  · refine ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hU ↦ ?_⟩
    exfalso
    obtain ⟨u, huU⟩ := (hU 0).1
    have hu_univ : u = univ := eq_univ_of_forall fun x ↦ isEmptyElim x
    exact (hU 0).2.2.1 (by intro h; cases h) (by rw [← hu_univ]; exact huU)
  · obtain ⟨x₀⟩ := hne
    have ho : ∀ x : X, IsOpen (pathComponent x) := LocalHomotopy.paths_iff.mp hOPC
    let S : Set (Set X) := range (pathComponent : X → Set X)
    have hS_open_ne : ∀ s ∈ S, IsOpen s ∧ s.Nonempty := by
      rintro _ ⟨x, rfl⟩
      exact ⟨ho x, ⟨x, mem_pathComponent_self x⟩⟩
    have hS_disj : S.PairwiseDisjoint id := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
      refine Set.disjoint_left.mpr fun z hxz hyz ↦ hne ?_
      ext w
      exact ⟨fun hxw ↦ Joined.trans hyz (Joined.trans (Joined.symm hxz) hxw),
        fun hyw ↦ Joined.trans hxz (Joined.trans (Joined.symm hyz) hyw)⟩
    have hS_count : S.Countable := hCCC S hS_open_ne hS_disj
    have hS_ne : S.Nonempty := ⟨pathComponent x₀, x₀, rfl⟩
    obtain ⟨g, hg⟩ := hS_count.exists_eq_range hS_ne
    have hg_mem : ∀ i, g i ∈ S := fun i ↦ by rw [hg]; exact mem_range_self i
    have hg_open : ∀ i, IsOpen (g i) := fun i ↦ (hS_open_ne (g i) (hg_mem i)).1
    have hg_comp : ∀ i, IsCompact (g i) := fun i ↦ by
      obtain ⟨x, hx⟩ := hg_mem i
      rw [← hx]
      exact isCompact_pathComponent_of_normal_finiteCB_openPaths hCB hOPC x
    let K : ℕ → Set X := Nat.rec (g 0) (fun n acc ↦ acc ∪ g (n + 1))
    have hK_mono : ∀ {a b : ℕ}, a ≤ b → K a ⊆ K b := by
      intro a b hab
      induction hab with
      | refl => exact Subset.rfl
      | step _ ih => exact ih.trans subset_union_left
    have hg_sub_K : ∀ i, g i ⊆ K i := by
      intro i
      cases i with
      | zero => exact Subset.rfl
      | succ n => exact subset_union_right
    have hK_comp : ∀ n, IsCompact (K n) := by
      intro n
      induction n with
      | zero => exact hg_comp 0
      | succ n ih => exact ih.union (hg_comp (n + 1))
    have hK_cov : ∀ C : Set X, IsCompact C → ∃ n : ℕ, C ⊆ K n := by
      intro C hC
      have huniv : C ⊆ ⋃ i, g i := fun x _ ↦ by
        have hxS : pathComponent x ∈ range g := by rw [← hg]; exact ⟨x, rfl⟩
        obtain ⟨i, hi⟩ := hxS
        exact mem_iUnion.mpr ⟨i, by rw [hi]; exact mem_pathComponent_self x⟩
      obtain ⟨t, ht⟩ := hC.elim_finite_subcover g hg_open huniv
      have hfin : ∀ s : Finset ℕ, ∃ n : ℕ, ∀ i ∈ s, g i ⊆ K n := by
        intro s
        induction s using Finset.induction_on with
        | empty => exact ⟨0, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
        | insert a s _ ih =>
          obtain ⟨n, hn⟩ := ih
          refine ⟨max a n, fun i hi ↦ ?_⟩
          rcases Finset.mem_insert.mp hi with rfl | his
          · exact (hg_sub_K i).trans (hK_mono (le_max_left i n))
          · exact (hn i his).trans (hK_mono (le_max_right a n))
      obtain ⟨n, hn⟩ := hfin t
      refine ⟨n, ht.trans fun x hx ↦ ?_⟩
      obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp hx
      exact hn i hit hxi
    let pick (n : ℕ) (U : Set (Set X)) : Set (Set X) :=
      if h : CoverGames.Legal .compact U then
        {Classical.choose (h.2.2.2 (K n) (hK_comp n))}
      else ∅
    refine ⟨fun U n ↦ pick n (U n), ?_, ?_⟩
    · intro U V n he
      exact congrArg (pick n) (he n trivial)
    · intro U hU
      have hpick (n : ℕ) :
          pick n (U n) = {Classical.choose ((hU n).2.2.2 (K n) (hK_comp n))} :=
        dite_eq_left (hU n)
      refine ⟨fun n ↦ ?_, fun C hC ↦ ?_⟩
      · have hspec := Classical.choose_spec ((hU n).2.2.2 (K n) (hK_comp n))
        change pick n (U n) ⊆ U n ∧ CoverGames.Size.one.allows (pick n (U n))
        rw [hpick n]
        exact ⟨singleton_subset_iff.mpr hspec.1, _, rfl⟩
      · obtain ⟨n, hn⟩ := hK_cov C hC
        have hspec := Classical.choose_spec ((hU n).2.2.2 (K n) (hK_comp n))
        refine ⟨Classical.choose ((hU n).2.2.2 (K n) (hK_comp n)), ?_, hn.trans hspec.2⟩
        refine mem_iUnion.mpr ⟨n, ?_⟩
        change Classical.choose ((hU n).2.2.2 (K n) (hK_comp n)) ∈ pick n (U n)
        rw [hpick n]
        exact mem_singleton _

end TopologyByExample
