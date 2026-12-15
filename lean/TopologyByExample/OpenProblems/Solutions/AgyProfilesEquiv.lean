/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.WellFoundedSet
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.BingMetrization
public import TopologyByExample.Theorems.NonRealcompactMeasurable
public import TopologyByExample.Theorems.Submetrizable

/-!
# Open-problem equivalences: measurable-cardinal chain and exact duplicates

This file establishes 17 equivalences between open catalogue problems:

1. **Measurable-cardinal equivalence chain (12 problems merged into `TBE-OP-4886`):**
   Every discrete space is realcompact (`TBE-OP-4886`, `DiscreteSpacesRealcompact`) iff every
   set in `Type` lies below every measurable cardinal (`∀ A : Type, BelowMeasurable A`).
   Consequently, each of the 12 existence problems `TBE-OP-6657`, `6721`, `6722`, `6774`, `6911`,
   `7074`, `7083`, `7085`, `7172`, `7181`, `7186`, and `7190` is equivalent to
   `¬ DiscreteSpacesRealcompact`.
   For the three linearly orderable problems (`6911`, `7172`, `7186`), given a set `A` with
   `¬ BelowMeasurable A`, equipping `A` with a well-order and forming the lexicographic product
   `A ×ₗ ℤ` yields a discrete linearly orderable space of cardinality at least `#A`, which is
   therefore not realcompact.

2. **Six exact duplicate open-problem equivalences:**
   * `TBE-OP-2325` ↔ `TBE-OP-1082`
   * `TBE-OP-1455` ↔ `TBE-OP-1432`
   * `TBE-OP-2735` ↔ `TBE-OP-1480`
   * `TBE-OP-4189` ↔ `TBE-OP-1527`
   * `TBE-OP-2861` ↔ `TBE-OP-1948`
   * `TBE-OP-3123` ↔ `TBE-OP-2324`

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Helper lemmas for the measurable-cardinal chain -/

private theorem discreteSpacesRealcompact_iff_forall_belowMeasurable :
    DiscreteSpacesRealcompact ↔ ∀ A : Type, BelowMeasurable A := by
  constructor
  · intro h A
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h A inferInstance)
  · intro h X _ _
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr (h X)

private theorem not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable :
    ¬ DiscreteSpacesRealcompact ↔ ∃ A : Type, ¬ BelowMeasurable A := by
  rw [discreteSpacesRealcompact_iff_forall_belowMeasurable]
  push Not
  rfl

private theorem paracompactSpace_of_hereditarilyParacompactSpace {X : Type*} [TopologicalSpace X]
    [h : HereditarilyParacompactSpace X] : ParacompactSpace X := by
  have : ParacompactSpace (univ : Set X) := h.out univ
  let e : (univ : Set X) ≃ₜ X := Homeomorph.Set.univ X
  exact ⟨fun α s ho hcov ↦ by
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
        (fun a ↦ (ho a).preimage e.continuous)
        (by rw [← preimage_iUnion, hcov, preimage_univ])
    refine ⟨β, fun b ↦ e '' t b, fun b ↦ e.isOpenMap _ (hto b),
      by rw [← image_iUnion, htcov, image_univ, e.surjective.range_eq], ?_, fun b ↦ ?_⟩
    · intro x
      obtain ⟨U, hU, hfin⟩ := htlf (e.symm x)
      have hmem : e '' U ∈ 𝓝 x := by
        simpa using e.isOpenMap.image_mem_nhds hU
      refine ⟨e '' U, hmem, ?_⟩
      refine hfin.subset fun b hb ↦ ?_
      obtain ⟨y, hy1, hy2⟩ := hb
      obtain ⟨u, hu, rfl⟩ := hy1
      obtain ⟨v, hv, hev⟩ := hy2
      have huv : u = v := e.injective hev.symm
      exact ⟨u, hu, huv ▸ hv⟩
    · obtain ⟨a, ha⟩ := htref b
      exact ⟨a, by
        rintro _ ⟨y, hy, rfl⟩
        exact ha hy⟩⟩

private theorem hereditarilyParacompactSpace_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : HereditarilyParacompactSpace X := by
  refine ⟨fun s ↦ ⟨fun α u _ hcov ↦ ?_⟩⟩
  refine ⟨s, fun x ↦ {x}, fun _ ↦ isOpen_discrete _, ?_, ?_, fun x ↦ ?_⟩
  · ext x
    simp
  · intro x
    refine ⟨{x}, (isOpen_discrete ({x} : Set s)).mem_nhds rfl,
      (finite_singleton x).subset fun y hy ↦ ?_⟩
    obtain ⟨z, hz1, hz2⟩ := hy
    exact mem_singleton_iff.mpr ((mem_singleton_iff.mp hz1).symm.trans (mem_singleton_iff.mp hz2))
  · obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov ▸ mem_univ x)
    exact ⟨a, singleton_subset_iff.mpr ha⟩

private theorem t2Space_of_functionallyHausdorff {X : Type*} [TopologicalSpace X]
    [h : FunctionallyHausdorffSpace X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨f, hx, hy⟩ := h.exists_continuousMap x y hxy
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdis⟩ := t2_separation h01
  exact ⟨f ⁻¹' U, f ⁻¹' V, hUo.preimage f.continuous, hVo.preimage f.continuous,
    by simpa [hx] using h0U, by simpa [hy] using h1V, hdis.preimage f⟩

private theorem discrete_orderTopology_lex_int (A : Type) [LinearOrder A] :
    @DiscreteTopology (A ×ₗ ℤ) (Preorder.topology (A ×ₗ ℤ)) := by
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  rw [discreteTopology_iff_isOpen_singleton]
  intro p
  obtain ⟨⟨a, k⟩, rfl⟩ : ∃ x : A × ℤ, toLex x = p := ⟨ofLex p, rfl⟩
  have hEq : ({toLex (a, k)} : Set (A ×ₗ ℤ)) = Ioo (toLex (a, k - 1)) (toLex (a, k + 1)) := by
    ext q
    obtain ⟨⟨b, m⟩, rfl⟩ : ∃ y : A × ℤ, toLex y = q := ⟨ofLex q, rfl⟩
    simp only [mem_singleton_iff, mem_Ioo, Prod.Lex.lt_iff, ofLex_toLex]
    constructor
    · intro hEq
      have hba : b = a := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).1) hEq
      have hmk : m = k := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).2) hEq
      subst hba hmk
      exact ⟨Or.inr ⟨rfl, by omega⟩, Or.inr ⟨rfl, by omega⟩⟩
    · rintro ⟨h1, h2⟩
      have hab : a = b := by
        rcases h1 with hlt | ⟨rfl, _⟩
        · rcases h2 with hlt2 | ⟨rfl, _⟩
          · exact (lt_asymm hlt hlt2).elim
          · exact (lt_irrefl b hlt).elim
        · rfl
      subst hab
      have hkm : m = k := by
        rcases h1 with hlt | ⟨_, hm1⟩
        · exact (lt_irrefl a hlt).elim
        · rcases h2 with hlt2 | ⟨_, hm2⟩
          · exact (lt_irrefl a hlt2).elim
          · omega
      subst hkm
      rfl
  rw [hEq]
  exact isOpen_Ioo

private theorem exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable
    (hA : ∃ A : Type, ¬ BelowMeasurable A) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      DiscreteTopology X ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      ¬ RealcompactSpace X := by
  classical
  obtain ⟨A, hA⟩ := hA
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have hdisc : DiscreteTopology (A ×ₗ ℤ) := discrete_orderTopology_lex_int A
  have hord : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  refine ⟨A ×ₗ ℤ, inferInstance, hdisc, ⟨inferInstance, hord⟩, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable (A ×ₗ ℤ) :=
    realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc
  exact BelowMeasurable.of_injective
    (f := fun a : A ↦ toLex (a, (0 : ℤ)))
    (fun a₁ a₂ h ↦ congrArg (fun p : A ×ₗ ℤ ↦ (ofLex p).1) h) hbm

/-! ### Cluster P1A: 12 measurable-cardinal equivalences into `TBE-OP-4886` -/

/-- `TBE-OP-6657` ↔ `¬ TBE-OP-4886`. -/
theorem op6657_iff_not_op4886 :
    Curated100Frontier6657 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_fullyNormalSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6721` ↔ `¬ TBE-OP-4886`. -/
theorem op6721_iff_not_op4886 :
    Curated100Frontier6721 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6722` ↔ `¬ TBE-OP-4886`. -/
theorem op6722_iff_not_op4886 :
    Curated100Frontier6722 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_metrizableSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6774` ↔ `¬ TBE-OP-4886`. -/
theorem op6774_iff_not_op4886 :
    Curated100Frontier6774 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_cwComplexSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6911` ↔ `¬ TBE-OP-4886`. -/
theorem op6911_iff_not_op4886 :
    Curated100Frontier6911 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, ⟨o, ho⟩, hslf, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : MetrizableSpace X := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hslf
    let := metrizableSpaceMetric X
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    have : SigmaLocallyFiniteBase X :=
      metrizableSpace_iff_sigmaLocallyFiniteBase.mp inferInstance
    exact ⟨X, inferInstance, hord, this, hnrc⟩

/-- `TBE-OP-7074` ↔ `¬ TBE-OP-4886`. -/
theorem op7074_iff_not_op4886 :
    Curated100Frontier7074 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7074, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FunctionallyHausdorffSpace X ∧ HereditarilyParacompactSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, hereditarilyParacompactSpace_of_discrete⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨t2Space_of_functionallyHausdorff,
        paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-- `TBE-OP-7083` ↔ `¬ TBE-OP-4886`. -/
theorem op7083_iff_not_op4886 :
    Curated100Frontier7083 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7083, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FullyT4Space X ∧ SubmetrizableSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩)
      (fun X _ ⟨_, _⟩ ↦ by
        have : T2Space X := t2Space_of_functionallyHausdorff
        exact ⟨this, FullyT4Space.paracompactSpace⟩)

/-- `TBE-OP-7085` ↔ `¬ TBE-OP-4886`. -/
theorem op7085_iff_not_op4886 :
    Curated100Frontier7085 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7085, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ HereditarilyParacompactSpace X ∧ SubmetrizableSpace X)
      (fun _ _ _ ↦ ⟨hereditarilyParacompactSpace_of_discrete, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨t2Space_of_functionallyHausdorff,
        paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-- `TBE-OP-7172` ↔ `¬ TBE-OP-4886`. -/
theorem op7172_iff_not_op4886 :
    Curated100Frontier7172 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, hft4, ⟨o, ho⟩, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : ParacompactSpace X := FullyT4Space.paracompactSpace
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    exact ⟨X, inferInstance, inferInstance, hord, hnrc⟩

/-- `TBE-OP-7181` ↔ `¬ TBE-OP-4886`. -/
theorem op7181_iff_not_op4886 :
    Curated100Frontier7181 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7181, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FullyT4Space X ∧ TotallySeparatedSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨inferInstance, FullyT4Space.paracompactSpace⟩)

/-- `TBE-OP-7186` ↔ `¬ TBE-OP-4886`. -/
theorem op7186_iff_not_op4886 :
    Curated100Frontier7186 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, hhp, ⟨o, ho⟩, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : ParacompactSpace X := paracompactSpace_of_hereditarilyParacompactSpace
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    exact ⟨X, inferInstance, hereditarilyParacompactSpace_of_discrete, hord, hnrc⟩

/-- `TBE-OP-7190` ↔ `¬ TBE-OP-4886`. -/
theorem op7190_iff_not_op4886 :
    Curated100Frontier7190 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7190, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ HereditarilyParacompactSpace X ∧ TotallySeparatedSpace X)
      (fun _ _ _ ↦ ⟨hereditarilyParacompactSpace_of_discrete, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨inferInstance, paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-! ### Cluster P1B: 5 exact duplicate open-problem equivalences -/

/-- `TBE-OP-2325` ↔ `TBE-OP-1082`. -/
theorem op2325_iff_op1082 :
    TkachukCpVol4.DiscretelyRealcompactCpImpliesCpRealcompact ↔
      QagtPartQ3.TkachukCpDiscretelyRealcompactImpliesRealcompact :=
  Iff.rfl

/-- `TBE-OP-1455` ↔ `TBE-OP-1432`. -/
theorem op1455_iff_op1432 :
    TkachukCpOpenProblems.CpDiscreteClosuresLindelofImpliesLindelof ↔
      QagtPartQ2.TkachukDiscretelyLindelofCpIsLindelof :=
  Iff.rfl

/-- `TBE-OP-2735` ↔ `TBE-OP-1480`. -/
theorem op2735_iff_op1480 :
    QagtPartQ2.TkachukDiscretelyFrechetCpIsFrechet ↔
      TkachukCpVol4.DiscretelyFrechetCpImpliesCpFrechet :=
  Iff.rfl

/-- `TBE-OP-2861` ↔ `TBE-OP-1948`. -/
theorem op2861_iff_op1948 :
    RecentProgress2.YashchenkoMoscowGroupCountableOTightness ↔
      ArhangelskiiTkachenkoGroups2.MoscowGroupCountableGTightness := by
  constructor
  · intro h G _ _ hTG hT2 hM U x hU hx
    obtain ⟨A, P, hxA, hP, h1P, hAP⟩ := h G hTG hT2 hM U hU x hx
    exact ⟨A, ⟨P, hP, h1P, hAP⟩, hxA⟩
  · intro h G _ _ hTG hT2 hM U hU x hx
    obtain ⟨A, ⟨P, hP, h1P, hAP⟩, hxA⟩ := h G hTG hT2 hM U x hU hx
    exact ⟨A, P, hxA, hP, h1P, hAP⟩

/-- `TBE-OP-3123` ↔ `TBE-OP-2324`. -/
theorem op3123_iff_op2324 :
    QagtPartQ2.TkachukDiscretelyCountablePseudocharCpSeparable ↔
      TkachukCpVol4.DiscretelyCountablePseudocharacterCpImpliesSeparable :=
  Iff.rfl

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv
