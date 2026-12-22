/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Ordinal.Exponential
public import Mathlib.SetTheory.Ordinal.Veblen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Order.SuccPred
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SecondLimitOrdinal
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin010

/-!
# Witnesses for small property-set completions

This file provides small witness spaces and property proofs closing the full 305-property tables
for finite Hausdorff spaces, countable discrete spaces, countable homogeneous metrizable spaces,
and countable compact Hausdorff spaces, together with witnesses for finite regular spaces,
indiscrete spaces, compact Hausdorff door spaces, and topological manifolds.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SmallPropertySetWitnesses

/-! ### 1. Four-point discrete space -/

/-- The discrete four-point space `Fin 4`. -/
abbrev FourPointDiscrete : Type := Fin 4

/-- `FourPointDiscrete` has at least four points. -/
theorem fourPointDiscrete_atLeastFour : (4 : Cardinal) ≤ Cardinal.mk FourPointDiscrete := by
  simp [FourPointDiscrete]

/-- `FourPointDiscrete` is discrete. -/
theorem fourPointDiscrete_discrete : DiscreteTopology FourPointDiscrete := inferInstance

/-- `FourPointDiscrete` is finite. -/
theorem fourPointDiscrete_finite : Finite FourPointDiscrete := inferInstance

/-! ### 2. Cantor–Bendixson helpers on initial ordinal segments `Set.Iio α` -/

private theorem cbDerivedSet_sub {X : Type*} [TopologicalSpace X] {s : Set X} :
    cbDerivedSet s ⊆ s := fun _ hx ↦ hx.1

private theorem cbDerivedSetIter_succ_def {X : Type*} [TopologicalSpace X] (n : ℕ) (s : Set X) :
    cbDerivedSetIter (n + 1) s = cbDerivedSet (cbDerivedSetIter n s) := rfl

private theorem cbDerivedSetIter_one_def {X : Type*} [TopologicalSpace X] (s : Set X) :
    cbDerivedSetIter 1 s = cbDerivedSet s := rfl

private theorem not_isSuccLimit_natCast (n : ℕ) : ¬Order.IsSuccLimit (n : Ordinal.{0}) := by
  cases n with
  | zero =>
    intro h
    exact h.not_isMin (show IsMin (0 : Ordinal.{0}) from isMin_bot)
  | succ k =>
    rw [Nat.cast_succ, ← Order.succ_eq_add_one]
    exact Order.not_isSuccLimit_succ _

private theorem lt_add_one_ord (a : Ordinal.{0}) : a < a + 1 := by
  rw [← Order.succ_eq_add_one]
  exact Order.lt_succ a

private theorem ord_add_lt_add_left {b c : Ordinal.{0}} (h : b < c) (a : Ordinal.{0}) :
    a + b < a + c :=
  (add_lt_add_iff_left a).mpr h

private theorem cbDerivedSetIter_image_homeomorph {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) : ∀ (n : ℕ) (s : Set X),
    h '' cbDerivedSetIter n s = cbDerivedSetIter n (h '' s) := by
  intro n
  induction n with
  | zero => intro s; rfl
  | succ k ih =>
    intro s
    rw [cbDerivedSetIter_succ_def, cbDerivedSetIter_succ_def, ← ih s]
    ext y
    constructor
    · rintro ⟨x, ⟨hx, hxcl⟩, rfl⟩
      refine ⟨⟨x, hx, rfl⟩, ?_⟩
      have hsub : h '' (cbDerivedSetIter k s \ {x}) =
          (h '' cbDerivedSetIter k s) \ {h x} := by
        ext z
        constructor
        · rintro ⟨w, ⟨hw, hwx⟩, rfl⟩
          exact ⟨⟨w, hw, rfl⟩, fun h' ↦ hwx (h.injective h')⟩
        · rintro ⟨⟨w, hw, rfl⟩, hwx⟩
          exact ⟨w, ⟨hw, fun h' ↦ hwx (congrArg h h')⟩, rfl⟩
      rw [← hsub, ← h.image_closure]
      exact ⟨x, hxcl, rfl⟩
    · rintro ⟨⟨x, hx, rfl⟩, hycl⟩
      refine ⟨x, ⟨hx, ?_⟩, rfl⟩
      have hsub : h '' (cbDerivedSetIter k s \ {x}) =
          (h '' cbDerivedSetIter k s) \ {h x} := by
        ext z
        constructor
        · rintro ⟨w, ⟨hw, hwx⟩, rfl⟩
          exact ⟨⟨w, hw, rfl⟩, fun h' ↦ hwx (h.injective h')⟩
        · rintro ⟨⟨w, hw, rfl⟩, hwx⟩
          exact ⟨w, ⟨hw, fun h' ↦ hwx (congrArg h h')⟩, rfl⟩
      rw [← hsub, ← h.image_closure] at hycl
      obtain ⟨w, hw, hwx⟩ := hycl
      exact h.injective hwx ▸ hw

private theorem mem_cbDerivedSet_Iio_set_iff {α : Ordinal.{0}} {s : Set (Set.Iio α)}
    {x : Set.Iio α} :
    x ∈ cbDerivedSet s ↔
      x ∈ s ∧ (0 : Ordinal.{0}) < x.val ∧ ∀ b < x.val, ∃ y ∈ s, b < y.val ∧ y.val < x.val := by
  have hemb : IsOpenEmbedding (Subtype.val : Set.Iio α → Ordinal.{0}) :=
    isOpen_Iio.isOpenEmbedding_subtypeVal
  have hnhds : 𝓝 x = Filter.comap Subtype.val (𝓝 x.val) := hemb.nhds_eq_comap x
  constructor
  · rintro ⟨hxs, hxcl⟩
    refine ⟨hxs, ?_, ?_⟩
    · by_contra hle
      have h0 : x.val = 0 := nonpos_iff_eq_zero.mp (le_of_not_gt hle)
      have hmem : ({x} : Set (Set.Iio α)) ∈ 𝓝 x := by
        rw [hnhds]
        refine ⟨{x.val}, ?_, fun y hy ↦ Subtype.ext hy⟩
        have hmin : IsMin x.val := h0 ▸ (isMin_bot : IsMin (0 : Ordinal.{0}))
        rw [SuccOrder.nhds_of_isMin hmin]
        exact mem_pure.mpr rfl
      obtain ⟨y, hyx, _, hne⟩ := mem_closure_iff_nhds.mp hxcl {x} hmem
      exact hne hyx
    · intro b hb
      have hmem : (Subtype.val ⁻¹' Ioc b x.val : Set (Set.Iio α)) ∈ 𝓝 x := by
        rw [hnhds]
        exact Filter.preimage_mem_comap
          ((SuccOrder.hasBasis_nhds_Ioc_of_exists_lt ⟨b, hb⟩).mem_of_mem hb)
      obtain ⟨y, ⟨hby, hyx⟩, hys, hne⟩ := mem_closure_iff_nhds.mp hxcl _ hmem
      exact ⟨y, hys, hby, lt_of_le_of_ne hyx fun h ↦ hne (Subtype.ext h)⟩
  · rintro ⟨hxs, hpos, hlim⟩
    refine ⟨hxs, ?_⟩
    rw [mem_closure_iff_nhds]
    intro U hU
    rw [hnhds] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨b, hbx, hbV⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt ⟨0, hpos⟩).mem_iff.mp hV
    obtain ⟨y, hys, hby, hyx⟩ := hlim b hbx
    exact ⟨y, hVU (hbV ⟨hby, hyx.le⟩), hys, fun h ↦ (ne_of_lt hyx) (congrArg Subtype.val h)⟩

private theorem mem_cbDerivedSet_Iio_univ_iff {α : Ordinal.{0}} (x : Set.Iio α) :
    x ∈ cbDerivedSet (univ : Set (Set.Iio α)) ↔ Order.IsSuccLimit x.val := by
  rw [mem_cbDerivedSet_Iio_set_iff]
  constructor
  · rintro ⟨-, hpos, hlim⟩
    rw [Order.isSuccLimit_iff]
    refine ⟨not_isMin_iff.mpr ⟨0, hpos⟩, fun b hb ↦ ?_⟩
    obtain ⟨y, -, hby, hyx⟩ := hlim b hb.lt
    exact (hb.2 hby hyx).elim
  · intro hlim
    refine ⟨mem_univ x, pos_iff_ne_zero.mpr (fun h0 ↦
      hlim.not_isMin (h0 ▸ (isMin_bot : IsMin (0 : Ordinal.{0})))), fun b hbx ↦ ?_⟩
    have hsucc : Order.succ b < x.val := hlim.succ_lt hbx
    exact ⟨⟨Order.succ b, hsucc.trans x.property⟩, mem_univ _, Order.lt_succ b, hsucc⟩

private theorem isClosed_cbDerivedSetIter {X : Type*} [TopologicalSpace X] (n : ℕ) :
    IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ j ihj =>
    rw [cbDerivedSetIter_succ_def]
    refine isClosed_iff_clusterPt.mpr fun z hz ↦ ?_
    have hcl : z ∈ closure (cbDerivedSetIter j (univ : Set X)) :=
      closure_mono cbDerivedSet_sub (mem_closure_iff_clusterPt.mpr hz)
    refine ⟨ihj.closure_eq ▸ hcl, ?_⟩
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨w, hwU, hws⟩ := clusterPt_principal_iff.mp hz U hU
    by_cases hwz : w = z
    · subst hwz
      exact mem_closure_iff_nhds.mp hws.2 U hU
    · exact ⟨w, hwU, hws.1, hwz⟩

/-! ### 2a. Second limit ordinal `ω * 2 + 1` -/

/-- `[0, ω * 2]` has finite Cantor–Bendixson rank (its second derived set is empty). -/
theorem secondLimitOrdinal_finiteCBRank :
    FiniteCantorBendixsonRankSpace (Set.Iio OrdinalSpace.secondLimitSuccessor) := by
  refine ⟨2, ?_⟩
  have hlt_2om : Ordinal.omega0 * 2 < OrdinalSpace.secondLimitSuccessor :=
    lt_add_one_ord (Ordinal.omega0 * 2)
  have hsub : cbDerivedSet (univ : Set (Set.Iio OrdinalSpace.secondLimitSuccessor)) ⊆
      ({⟨Ordinal.omega0, OrdinalSpace.omega_lt_secondLimitSuccessor⟩,
        ⟨Ordinal.omega0 * 2, hlt_2om⟩} :
        Set (Set.Iio OrdinalSpace.secondLimitSuccessor)) := by
    intro x hx
    have hlim : Order.IsSuccLimit x.val := (mem_cbDerivedSet_Iio_univ_iff x).mp hx
    have hxle : x.val ≤ Ordinal.omega0 * 2 := Order.lt_succ_iff.mp x.property
    rcases lt_or_eq_of_le hxle with hxlt | hxeq
    · rcases lt_trichotomy x.val Ordinal.omega0 with hlt | heq | hgt
      · exfalso
        obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hlt
        exact (not_isSuccLimit_natCast n) (hn ▸ hlim)
      · exact Or.inl (Subtype.ext heq)
      · exfalso
        rw [Ordinal.mul_two] at hxlt
        have hdiff : x.val - Ordinal.omega0 < Ordinal.omega0 :=
          (Ordinal.sub_lt_of_le hgt.le).mpr hxlt
        obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hdiff
        have hx_eq : x.val = Ordinal.omega0 + n := by
          rw [← hn, Ordinal.add_sub_cancel_of_le hgt.le]
        cases n with
        | zero =>
          simp only [Nat.cast_zero, add_zero] at hx_eq
          exact (ne_of_gt hgt) hx_eq
        | succ m =>
          rw [hx_eq, Nat.cast_succ, ← add_assoc, ← Order.succ_eq_add_one] at hlim
          exact (Order.not_isSuccLimit_succ _) hlim
    · exact Or.inr (Subtype.ext hxeq)
  have hfin : (cbDerivedSet (univ : Set (Set.Iio OrdinalSpace.secondLimitSuccessor))).Finite :=
    ((finite_singleton _).union (finite_singleton _)).subset hsub
  rw [cbDerivedSetIter_succ_def, cbDerivedSetIter_one_def]
  ext x
  simp only [mem_empty_iff_false, iff_false]
  intro hx
  have hcl :
      IsClosed (cbDerivedSet (univ : Set (Set.Iio OrdinalSpace.secondLimitSuccessor)) \ {x}) :=
    (hfin.subset sdiff_subset).isClosed
  have hxcl :
      x ∈ closure (cbDerivedSet (univ : Set (Set.Iio OrdinalSpace.secondLimitSuccessor)) \ {x}) :=
    hx.2
  rw [hcl.closure_eq] at hxcl
  exact hxcl.2 rfl

private theorem secondLimit_spec_mid (x : Set.Iio OrdinalSpace.secondLimitSuccessor)
    (hgt : Ordinal.omega0 < x.val) (hlt : x.val < Ordinal.omega0 * 2) :
    ∃ m : ℕ, x.val = Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) := by
  rw [Ordinal.mul_two] at hlt
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp ((Ordinal.sub_lt_of_le hgt.le).mpr hlt)
  have hx_eq : x.val = Ordinal.omega0 + n := by
    rw [← hn, Ordinal.add_sub_cancel_of_le hgt.le]
  cases n with
  | zero =>
    simp only [Nat.cast_zero, add_zero] at hx_eq
    exact absurd hx_eq (ne_of_gt hgt)
  | succ m => exact ⟨m, hx_eq⟩

private theorem secondLimit_mem_mid (m : ℕ) :
    Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) < OrdinalSpace.secondLimitSuccessor := by
  have hlt2 : Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) < Ordinal.omega0 * 2 := by
    rw [Ordinal.mul_two]
    exact ord_add_lt_add_left (Ordinal.natCast_lt_omega0 (m + 1)) Ordinal.omega0
  exact hlt2.trans (lt_add_one_ord (Ordinal.omega0 * 2))

private noncomputable def secondLimitSwap (x : Set.Iio OrdinalSpace.secondLimitSuccessor) :
    Set.Iio OrdinalSpace.secondLimitSuccessor :=
  if hx : x.val < Ordinal.omega0 then
    let n := (Ordinal.lt_omega0.mp hx).choose
    ⟨Ordinal.omega0 + ((n + 1 : ℕ) : Ordinal.{0}), secondLimit_mem_mid n⟩
  else if hx2 : x.val = Ordinal.omega0 then
    ⟨Ordinal.omega0 * 2, lt_add_one_ord (Ordinal.omega0 * 2)⟩
  else if hx3 : x.val < Ordinal.omega0 * 2 then
    let m := (secondLimit_spec_mid x (lt_of_le_of_ne (le_of_not_gt hx) (Ne.symm hx2)) hx3).choose
    ⟨(m : Ordinal.{0}),
      (Ordinal.natCast_lt_omega0 m).trans OrdinalSpace.omega_lt_secondLimitSuccessor⟩
  else
    ⟨Ordinal.omega0, OrdinalSpace.omega_lt_secondLimitSuccessor⟩

/-- `[0, ω * 2]` does not have the homeomorphism fixed-point property: swapping `[0, ω]` with
`[ω + 1, ω * 2]` is a fixed-point-free autohomeomorphism. -/
theorem secondLimitOrdinal_not_hfpp :
    ¬HomeomorphismFixedPointProperty (Set.Iio OrdinalSpace.secondLimitSuccessor) := by
  classical
  intro hfpp
  let X := Set.Iio OrdinalSpace.secondLimitSuccessor
  have hmem_om : Ordinal.omega0 < OrdinalSpace.secondLimitSuccessor :=
    OrdinalSpace.omega_lt_secondLimitSuccessor
  have hmem_2om : Ordinal.omega0 * 2 < OrdinalSpace.secondLimitSuccessor :=
    lt_add_one_ord (Ordinal.omega0 * 2)
  let hmem_mid := secondLimit_mem_mid
  let hspec_mid := secondLimit_spec_mid
  let f : X → X := secondLimitSwap
  have hf_lt : ∀ (n : ℕ) (h : (n : Ordinal.{0}) < OrdinalSpace.secondLimitSuccessor),
      f ⟨n, h⟩ = ⟨Ordinal.omega0 + ((n + 1 : ℕ) : Ordinal.{0}), hmem_mid n⟩ := fun n h ↦ by
    apply Subtype.ext
    simp only [f, secondLimitSwap, Ordinal.natCast_lt_omega0 n, ↓reduceDIte]
    generalize_proofs hpf
    have hch : hpf.choose = n := Nat.cast_injective hpf.choose_spec.symm
    rw [hch]
  have hf_om : f ⟨Ordinal.omega0, hmem_om⟩ = ⟨Ordinal.omega0 * 2, hmem_2om⟩ := by
    apply Subtype.ext; simp [f, secondLimitSwap]
  have hf_mid : ∀ (m : ℕ), f ⟨Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}), hmem_mid m⟩ =
      ⟨(m : Ordinal.{0}), (Ordinal.natCast_lt_omega0 m).trans hmem_om⟩ := fun m ↦ by
    have hnotlt : ¬(Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) < Ordinal.omega0) :=
      not_lt_of_ge le_self_add
    have hne : Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) ≠ Ordinal.omega0 := fun heq ↦ by
      have h0 : ((m + 1 : ℕ) : Ordinal.{0}) = 0 := by
        simpa using congrArg (fun a ↦ a - Ordinal.omega0) heq
      exact Nat.succ_ne_zero m (Nat.cast_injective h0)
    have hlt2 : Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) < Ordinal.omega0 * 2 := by
      rw [Ordinal.mul_two]
      exact ord_add_lt_add_left (Ordinal.natCast_lt_omega0 (m + 1)) _
    apply Subtype.ext
    simp only [f, secondLimitSwap, hnotlt, hne, hlt2, ↓reduceDIte]
    generalize_proofs hpf
    have hsub := congrArg (fun a ↦ a - Ordinal.omega0) hpf.choose_spec
    simp only [Ordinal.add_sub_cancel] at hsub
    have hnat : m + 1 = hpf.choose + 1 := Nat.cast_injective hsub
    have hmeq : hpf.choose = m := by omega
    rw [hmeq]
  have hf_top : f ⟨Ordinal.omega0 * 2, hmem_2om⟩ = ⟨Ordinal.omega0, hmem_om⟩ := by
    have h1 : ¬(Ordinal.omega0 * 2 < Ordinal.omega0) :=
      not_lt_of_ge OrdinalSpace.omega0_lt_omega0_mul_two.le
    have h2 : Ordinal.omega0 * 2 ≠ Ordinal.omega0 := ne_of_gt OrdinalSpace.omega0_lt_omega0_mul_two
    apply Subtype.ext; simp [f, secondLimitSwap, h1, h2]
  have hf_invol : ∀ x : X, f (f x) = x := by
    intro x
    have hxle : x.val ≤ Ordinal.omega0 * 2 := Order.lt_succ_iff.mp x.property
    rcases lt_trichotomy x.val Ordinal.omega0 with hlt | heq | hgt
    · obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hlt
      have hx_eq : x = ⟨n, hn ▸ x.property⟩ := Subtype.ext hn
      rw [hx_eq, hf_lt n _, hf_mid n]
    · have hx_eq : x = ⟨Ordinal.omega0, hmem_om⟩ := Subtype.ext heq
      rw [hx_eq, hf_om, hf_top]
    · rcases lt_or_eq_of_le hxle with hlt2 | htop
      · obtain ⟨m, hm⟩ := hspec_mid x hgt hlt2
        have hx_eq : x = ⟨Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}), hmem_mid m⟩ :=
          Subtype.ext hm
        rw [hx_eq, hf_mid m, hf_lt m _]
      · have hx_eq : x = ⟨Ordinal.omega0 * 2, hmem_2om⟩ := Subtype.ext htop
        rw [hx_eq, hf_top, hf_om]
  have hf_nofix : ∀ x : X, f x ≠ x := by
    intro x hfx
    have hval := congrArg Subtype.val hfx
    have hxle : x.val ≤ Ordinal.omega0 * 2 := Order.lt_succ_iff.mp x.property
    rcases lt_trichotomy x.val Ordinal.omega0 with hlt | heq | hgt
    · obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hlt
      have hx_eq : x = ⟨n, hn ▸ x.property⟩ := Subtype.ext hn
      rw [hx_eq, hf_lt n _] at hval
      dsimp only at hval
      have hge : Ordinal.omega0 ≤ (n : Ordinal.{0}) := by
        rw [← hval]; exact le_self_add
      exact not_lt_of_ge hge (Ordinal.natCast_lt_omega0 n)
    · have hx_eq : x = ⟨Ordinal.omega0, hmem_om⟩ := Subtype.ext heq
      rw [hx_eq, hf_om] at hval
      exact ne_of_gt OrdinalSpace.omega0_lt_omega0_mul_two hval
    · rcases lt_or_eq_of_le hxle with hlt2 | htop
      · obtain ⟨m, hm⟩ := hspec_mid x hgt hlt2
        have hx_eq : x = ⟨Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}), hmem_mid m⟩ :=
          Subtype.ext hm
        rw [hx_eq, hf_mid m] at hval
        dsimp only at hval
        have hge : Ordinal.omega0 ≤ (m : Ordinal.{0}) := by
          rw [hval]; exact le_self_add
        exact not_lt_of_ge hge (Ordinal.natCast_lt_omega0 m)
      · have hx_eq : x = ⟨Ordinal.omega0 * 2, hmem_2om⟩ := Subtype.ext htop
        rw [hx_eq, hf_top] at hval
        exact ne_of_lt OrdinalSpace.omega0_lt_omega0_mul_two hval
  have hemb : IsOpenEmbedding (Subtype.val : X → Ordinal.{0}) :=
    isOpen_Iio.isOpenEmbedding_subtypeVal
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro x
    have hxle : x.val ≤ Ordinal.omega0 * 2 := Order.lt_succ_iff.mp x.property
    rcases eq_or_ne x.val Ordinal.omega0 with heq | hne1
    · have hx_eq : x = ⟨Ordinal.omega0, hmem_om⟩ := Subtype.ext heq
      subst hx_eq
      rw [ContinuousAt, Filter.tendsto_def]
      intro U hU
      rw [hf_om, hemb.nhds_eq_comap] at hU
      obtain ⟨V, hV, hVU⟩ := hU
      obtain ⟨b, hb, hbV⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt
        ⟨0, Ordinal.omega0_pos.trans OrdinalSpace.omega0_lt_omega0_mul_two⟩).mem_iff.mp hV
      have hN : ∃ N : ℕ, b < Ordinal.omega0 + ((N + 1 : ℕ) : Ordinal.{0}) := by
        rcases lt_or_ge b Ordinal.omega0 with hblt | hbge
        · exact ⟨0, hblt.trans (lt_add_of_pos_right Ordinal.omega0 (by simp))⟩
        · rw [Ordinal.mul_two] at hb
          obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp ((Ordinal.sub_lt_of_le hbge).mpr hb)
          refine ⟨k, ?_⟩
          have hbeq : b = Ordinal.omega0 + k := by rw [← hk, Ordinal.add_sub_cancel_of_le hbge]
          rw [hbeq]
          exact ord_add_lt_add_left (Nat.cast_lt.mpr (Nat.lt_succ_self k)) _
      obtain ⟨N, hNb⟩ := hN
      rw [hemb.nhds_eq_comap]
      refine ⟨Ioc (N : Ordinal.{0}) Ordinal.omega0,
        (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt ⟨0, Ordinal.omega0_pos⟩).mem_of_mem
          (Ordinal.natCast_lt_omega0 N), ?_⟩
      intro y ⟨hy1, hy2⟩
      change f y ∈ U
      rcases lt_or_eq_of_le hy2 with hylt | hyeq
      · obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hylt
        have hNm : N < m := Nat.cast_lt.mp (hm ▸ hy1)
        have hy_eq : y = ⟨m, hm ▸ y.property⟩ := Subtype.ext hm
        rw [hy_eq, hf_lt m _]
        apply hVU
        apply hbV
        refine ⟨hNb.trans (ord_add_lt_add_left (Nat.cast_lt.mpr (by omega)) _), ?_⟩
        rw [Ordinal.mul_two]
        exact (ord_add_lt_add_left (Ordinal.natCast_lt_omega0 (m + 1)) _).le
      · have hy_eq : y = ⟨Ordinal.omega0, hmem_om⟩ := Subtype.ext hyeq
        rw [hy_eq, hf_om]
        exact hVU (hbV ⟨hb, le_rfl⟩)
    · rcases eq_or_ne x.val (Ordinal.omega0 * 2) with heq2 | hne2
      · have hx_eq : x = ⟨Ordinal.omega0 * 2, hmem_2om⟩ := Subtype.ext heq2
        subst hx_eq
        rw [ContinuousAt, Filter.tendsto_def]
        intro U hU
        rw [hf_top, hemb.nhds_eq_comap] at hU
        obtain ⟨V, hV, hVU⟩ := hU
        obtain ⟨b, hb, hbV⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt
          ⟨0, Ordinal.omega0_pos⟩).mem_iff.mp hV
        obtain ⟨N, hN⟩ := Ordinal.lt_omega0.mp hb
        rw [hemb.nhds_eq_comap]
        refine ⟨Ioc (Ordinal.omega0 + ((N + 1 : ℕ) : Ordinal.{0})) (Ordinal.omega0 * 2),
          (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt
            ⟨0, Ordinal.omega0_pos.trans OrdinalSpace.omega0_lt_omega0_mul_two⟩).mem_of_mem
            (by rw [Ordinal.mul_two]
                exact ord_add_lt_add_left (Ordinal.natCast_lt_omega0 (N + 1)) _),
          ?_⟩
        intro y ⟨hy1, hy2⟩
        change f y ∈ U
        rcases lt_or_eq_of_le hy2 with hylt | hyeq
        · have hygt : Ordinal.omega0 < y.val :=
            (lt_add_of_pos_right Ordinal.omega0
              (show (0 : Ordinal.{0}) < ((N + 1 : ℕ) : Ordinal.{0}) by
                exact Nat.cast_lt.mpr (Nat.succ_pos N))).trans hy1
          obtain ⟨m, hm⟩ := hspec_mid y hygt hylt
          have hy_eq : y = ⟨Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}), hmem_mid m⟩ :=
            Subtype.ext hm
          have hNm : N < m := by
            have h1 : Ordinal.omega0 + ((N + 1 : ℕ) : Ordinal.{0}) <
                Ordinal.omega0 + ((m + 1 : ℕ) : Ordinal.{0}) := hm ▸ hy1
            have h2 : ((N + 1 : ℕ) : Ordinal.{0}) < ((m + 1 : ℕ) : Ordinal.{0}) :=
              lt_of_add_lt_add_left h1
            have h3 : N + 1 < m + 1 := Nat.cast_lt.mp h2
            omega
          rw [hy_eq, hf_mid m]
          exact hVU (hbV ⟨hN ▸ Nat.cast_lt.mpr hNm, (Ordinal.natCast_lt_omega0 m).le⟩)
        · have hy_eq : y = ⟨Ordinal.omega0 * 2, hmem_2om⟩ := Subtype.ext hyeq
          rw [hy_eq, hf_top]
          exact hVU (hbV ⟨hb, le_rfl⟩)
      · have hnotlim : ¬Order.IsSuccLimit x.val := by
          intro hlim
          rcases lt_or_eq_of_le hxle with hxlt | htop
          · rcases lt_trichotomy x.val Ordinal.omega0 with hlt | heq | hgt
            · obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp hlt
              exact not_isSuccLimit_natCast n (hn ▸ hlim)
            · exact hne1 heq
            · obtain ⟨m, hm⟩ := hspec_mid x hgt hxlt
              rw [hm, Nat.cast_succ, ← add_assoc, ← Order.succ_eq_add_one] at hlim
              exact Order.not_isSuccLimit_succ _ hlim
          · exact hne2 htop
        have hnhds_pure : 𝓝 x = pure x := by
          rw [hemb.nhds_eq_comap, SuccOrder.nhds_eq_pure.mpr hnotlim, Filter.comap_pure]
          have hpre : (Subtype.val : X → Ordinal.{0}) ⁻¹' {x.val} = {x} := by
            ext z; simp [Subtype.ext_iff]
          rw [hpre, Filter.principal_singleton]
        rw [ContinuousAt, hnhds_pure, Filter.tendsto_pure_left]
        exact fun s hs ↦ mem_of_mem_nhds hs
  let h : X ≃ₜ X :=
    { toFun := f
      invFun := f
      left_inv := hf_invol
      right_inv := hf_invol
      continuous_toFun := hf_cont
      continuous_invFun := hf_cont }
  obtain ⟨x, hx⟩ := hfpp.out h
  exact hf_nofix x hx

/-! ### 2b. Ordinal space `ω^2 + 1` -/

/-- The countable successor ordinal `ω ^ 2 + 1`. -/
abbrev omegaSquaredSuccessor : Ordinal.{0} := Ordinal.omega0 ^ (2 : Ordinal.{0}) + 1

private theorem omega0_opow_two :
    Ordinal.omega0 ^ (2 : Ordinal.{0}) = Ordinal.omega0 * Ordinal.omega0 := by
  rw [show (2 : Ordinal.{0}) = ((2 : ℕ) : Ordinal.{0}) by norm_num, Ordinal.opow_natCast, sq]

theorem omegaSquared_countable : Countable (Set.Iio omegaSquaredSuccessor) := by
  refine (Cardinal.countable_Iio_of_lt_omega_one ?_).to_subtype
  have hlt : Ordinal.omega0 ^ (2 : Ordinal.{0}) < Ordinal.omega 1 := by
    rw [omega0_opow_two]
    exact Ordinal.isPrincipal_mul_omega 1 Ordinal.omega0_lt_omega_one Ordinal.omega0_lt_omega_one
  exact Ordinal.isPrincipal_add_omega 1 hlt
    (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one)

theorem omega_lt_omegaSquared : Ordinal.omega0 < omegaSquaredSuccessor := by
  have h1 : Ordinal.omega0 < Ordinal.omega0 ^ (2 : Ordinal.{0}) := by
    rw [omega0_opow_two]
    exact lt_mul_of_one_lt_right Ordinal.omega0_pos Ordinal.one_lt_omega0
  exact h1.trans (lt_add_one_ord _)

theorem omegaSquared_not_limit : ¬Order.IsSuccLimit omegaSquaredSuccessor := by
  rw [omegaSquaredSuccessor, ← Order.succ_eq_add_one]
  exact Order.not_isSuccLimit_succ _

/-- `[0, ω^2]` is not almost discrete, since both `ω` and `ω * 2` are non-isolated. -/
theorem omegaSquared_not_almostDiscrete :
    ¬AlmostDiscreteSpace (Set.Iio omegaSquaredSuccessor) := by
  rintro ⟨p, _, hiso⟩
  have hlt1 : Ordinal.omega0 < omegaSquaredSuccessor := omega_lt_omegaSquared
  have hlt2 : Ordinal.omega0 * 2 < omegaSquaredSuccessor := by
    have h2 : Ordinal.omega0 * 2 < Ordinal.omega0 ^ (2 : Ordinal.{0}) := by
      rw [omega0_opow_two]
      exact mul_lt_mul_of_pos_left (by exact Ordinal.natCast_lt_omega0 2) Ordinal.omega0_pos
    exact h2.trans (lt_add_one_ord _)
  have hnot_iso : ∀ (q : Set.Iio omegaSquaredSuccessor), Order.IsSuccLimit q.val →
      ¬IsOpen ({q} : Set (Set.Iio omegaSquaredSuccessor)) := by
    intro q hlim hopen
    have hmem : q ∈ cbDerivedSet (univ : Set (Set.Iio omegaSquaredSuccessor)) :=
      (mem_cbDerivedSet_Iio_univ_iff q).mpr hlim
    obtain ⟨y, hyq, -, hne⟩ := mem_closure_iff_nhds.mp hmem.2 {q} (hopen.mem_nhds rfl)
    exact hne hyq
  by_cases hp : p = ⟨Ordinal.omega0, hlt1⟩
  · have hne : (⟨Ordinal.omega0 * 2, hlt2⟩ : Set.Iio omegaSquaredSuccessor) ≠ p := by
      rw [hp]; intro h
      exact ne_of_gt OrdinalSpace.omega0_lt_omega0_mul_two (congrArg Subtype.val h)
    have hlim2 : Order.IsSuccLimit (Ordinal.omega0 * 2) := by
      rw [Ordinal.mul_two]; exact Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0
    exact hnot_iso _ hlim2 (hiso _ hne)
  · exact hnot_iso _ Ordinal.isSuccLimit_omega0 (hiso _ (Ne.symm hp))

private theorem omegaSquared_cb2_eq_singleton :
    cbDerivedSetIter 2 (univ : Set (Set.Iio omegaSquaredSuccessor)) =
      {⟨Ordinal.omega0 ^ (2 : Ordinal.{0}), lt_add_one_ord _⟩} := by
  let top : Set.Iio omegaSquaredSuccessor :=
    ⟨Ordinal.omega0 ^ (2 : Ordinal.{0}), lt_add_one_ord _⟩
  rw [cbDerivedSetIter_succ_def, cbDerivedSetIter_one_def]
  ext x
  simp only [mem_singleton_iff]
  constructor
  · intro hx
    rw [mem_cbDerivedSet_Iio_set_iff] at hx
    rcases hx with ⟨hx1, -, hlim2⟩
    have hxle : x.val ≤ Ordinal.omega0 ^ (2 : Ordinal.{0}) := Order.lt_succ_iff.mp x.property
    rcases lt_or_eq_of_le hxle with hxlt | hxeq
    · exfalso
      rw [omega0_opow_two] at hxlt
      have hdiv : x.val / Ordinal.omega0 < Ordinal.omega0 :=
        (Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero).mp hxlt
      obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp hdiv
      have hlt_next : x.val < Ordinal.omega0 * ((k + 1 : ℕ) : Ordinal.{0}) := by
        have h1 := Ordinal.lt_mul_succ_div x.val Ordinal.omega0_ne_zero
        simpa [hk, Nat.cast_succ, Order.succ_eq_add_one] using h1
      have hle_prev : Ordinal.omega0 * (k : Ordinal.{0}) ≤ x.val := by
        rw [← hk]; exact Ordinal.mul_div_le x.val Ordinal.omega0
      rcases lt_or_eq_of_le hle_prev with hgt | heq
      · have hlim1 : Order.IsSuccLimit x.val := (mem_cbDerivedSet_Iio_univ_iff x).mp hx1
        have hdiff : x.val - Ordinal.omega0 * (k : Ordinal.{0}) < Ordinal.omega0 := by
          rw [Ordinal.sub_lt_of_le hle_prev]
          simpa [Nat.cast_succ, mul_add] using hlt_next
        obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hdiff
        have hxeq' : x.val = Ordinal.omega0 * (k : Ordinal.{0}) + m := by
          rw [← hm, Ordinal.add_sub_cancel_of_le hle_prev]
        cases m with
        | zero => simp only [Nat.cast_zero, add_zero] at hxeq'; exact ne_of_gt hgt hxeq'
        | succ r =>
          rw [hxeq', Nat.cast_succ, ← add_assoc, ← Order.succ_eq_add_one] at hlim1
          exact (Order.not_isSuccLimit_succ _) hlim1
      · cases k with
        | zero =>
          simp only [Nat.cast_zero, mul_zero] at heq
          have hlim1 : Order.IsSuccLimit x.val := (mem_cbDerivedSet_Iio_univ_iff x).mp hx1
          exact hlim1.not_isMin (heq ▸ (isMin_bot : IsMin (0 : Ordinal.{0})))
        | succ j =>
          have hblt : Ordinal.omega0 * (j : Ordinal.{0}) < x.val := by
            rw [← heq]
            exact mul_lt_mul_of_pos_left (Nat.cast_lt.mpr (Nat.lt_succ_self j)) Ordinal.omega0_pos
          obtain ⟨y, hy1, hby, hyx⟩ := hlim2 (Ordinal.omega0 * (j : Ordinal.{0})) hblt
          have hylim : Order.IsSuccLimit y.val := (mem_cbDerivedSet_Iio_univ_iff y).mp hy1
          have hdiff : y.val - Ordinal.omega0 * (j : Ordinal.{0}) < Ordinal.omega0 := by
            rw [Ordinal.sub_lt_of_le hby.le]
            simpa [← heq, Nat.cast_succ, mul_add] using hyx
          obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hdiff
          have hyeq : y.val = Ordinal.omega0 * (j : Ordinal.{0}) + m := by
            rw [← hm, Ordinal.add_sub_cancel_of_le hby.le]
          cases m with
          | zero => simp only [Nat.cast_zero, add_zero] at hyeq; exact ne_of_gt hby hyeq
          | succ r =>
            rw [hyeq, Nat.cast_succ, ← add_assoc, ← Order.succ_eq_add_one] at hylim
            exact (Order.not_isSuccLimit_succ _) hylim
    · exact Subtype.ext hxeq
  · rintro rfl
    rw [mem_cbDerivedSet_Iio_set_iff]
    have htop_lim : Order.IsSuccLimit top.val := by
      change Order.IsSuccLimit (Ordinal.omega0 ^ (2 : Ordinal.{0}))
      rw [omega0_opow_two]
      exact Ordinal.isSuccLimit_mul_right Ordinal.omega0_pos Ordinal.isSuccLimit_omega0
    refine ⟨(mem_cbDerivedSet_Iio_univ_iff top).mpr htop_lim,
      pos_iff_ne_zero.mpr (fun h0 ↦
        htop_lim.not_isMin (h0 ▸ (isMin_bot : IsMin (0 : Ordinal.{0})))), fun b hb ↦ ?_⟩
    change b < Ordinal.omega0 ^ (2 : Ordinal.{0}) at hb
    rw [omega0_opow_two] at hb
    have hdiv : b / Ordinal.omega0 < Ordinal.omega0 :=
      (Ordinal.lt_mul_iff_div_lt Ordinal.omega0_ne_zero).mp hb
    obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp hdiv
    have hlt_next : b < Ordinal.omega0 * ((k + 1 : ℕ) : Ordinal.{0}) := by
      have h1 := Ordinal.lt_mul_succ_div b Ordinal.omega0_ne_zero
      simpa [hk, Nat.cast_succ, Order.succ_eq_add_one] using h1
    have hnext_lt :
        Ordinal.omega0 * ((k + 1 : ℕ) : Ordinal.{0}) < Ordinal.omega0 ^ (2 : Ordinal.{0}) := by
      rw [omega0_opow_two]
      exact mul_lt_mul_of_pos_left (Ordinal.natCast_lt_omega0 _) Ordinal.omega0_pos
    refine ⟨⟨Ordinal.omega0 * ((k + 1 : ℕ) : Ordinal.{0}),
      hnext_lt.trans (lt_add_one_ord _)⟩, ?_, hlt_next, hnext_lt⟩
    rw [mem_cbDerivedSet_Iio_univ_iff]
    exact Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
      (show (0 : Ordinal.{0}) < ((k + 1 : ℕ) : Ordinal.{0}) from Nat.cast_lt.mpr (Nat.succ_pos k))

/-- `[0, ω^2]` has finite Cantor–Bendixson rank (its third derived set is empty). -/
theorem omegaSquared_finiteCBRank :
    FiniteCantorBendixsonRankSpace (Set.Iio omegaSquaredSuccessor) := by
  refine ⟨3, ?_⟩
  rw [cbDerivedSetIter_succ_def, omegaSquared_cb2_eq_singleton]
  ext x
  simp only [mem_empty_iff_false, iff_false]
  rintro ⟨hx1, hxcl⟩
  have heq : ({⟨Ordinal.omega0 ^ (2 : Ordinal.{0}), lt_add_one_ord _⟩} :
      Set (Set.Iio omegaSquaredSuccessor)) \ {x} = ∅ := by
    rw [mem_singleton_iff.mp hx1, sdiff_self]
  rw [heq, closure_empty] at hxcl
  exact hxcl

/-- `[0, ω^2]` has the homeomorphism fixed-point property: every autohomeomorphism fixes `ω^2`. -/
theorem omegaSquared_hfpp :
    HomeomorphismFixedPointProperty (Set.Iio omegaSquaredSuccessor) := by
  refine ⟨fun h ↦ ?_⟩
  let top : Set.Iio omegaSquaredSuccessor :=
    ⟨Ordinal.omega0 ^ (2 : Ordinal.{0}), lt_add_one_ord _⟩
  have himg := cbDerivedSetIter_image_homeomorph h 2 univ
  rw [image_univ_of_surjective h.surjective, omegaSquared_cb2_eq_singleton, image_singleton] at himg
  have hmem : h top ∈ ({top} : Set (Set.Iio omegaSquaredSuccessor)) := by
    rw [← himg]; exact mem_singleton _
  exact ⟨top, mem_singleton_iff.mp hmem⟩

/-! ### 2c. Ordinal space `ω^ω + 1` -/

/-- The countable successor ordinal `ω ^ ω + 1`. -/
abbrev omegaToOmegaSuccessor : Ordinal.{0} := Ordinal.omega0 ^ Ordinal.omega0 + 1

theorem omegaToOmega_countable : Countable (Set.Iio omegaToOmegaSuccessor) := by
  refine (Cardinal.countable_Iio_of_lt_omega_one ?_).to_subtype
  have hlt_eps : Ordinal.omega0 ^ Ordinal.omega0 < Ordinal.epsilon 0 :=
    Ordinal.isPrincipal_opow_epsilon 0 (Ordinal.omega0_lt_epsilon 0) (Ordinal.omega0_lt_epsilon 0)
  have hlt : Ordinal.omega0 ^ Ordinal.omega0 < Ordinal.omega 1 :=
    hlt_eps.trans Ordinal.epsilon_zero_lt_omega_one
  exact Ordinal.isPrincipal_add_omega 1 hlt
    (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one)

theorem omega_lt_omegaToOmega : Ordinal.omega0 < omegaToOmegaSuccessor := by
  have h1 : Ordinal.omega0 < Ordinal.omega0 ^ Ordinal.omega0 := by
    simpa [Ordinal.opow_one] using
      (Ordinal.opow_lt_opow_iff_right Ordinal.one_lt_omega0).mpr Ordinal.one_lt_omega0
  exact h1.trans (lt_add_one_ord _)

theorem omegaToOmega_not_limit : ¬Order.IsSuccLimit omegaToOmegaSuccessor := by
  rw [omegaToOmegaSuccessor, ← Order.succ_eq_add_one]
  exact Order.not_isSuccLimit_succ _

/-- `[0, ω^ω]` is not almost discrete, since both `ω` and `ω * 2` are non-isolated. -/
theorem omegaToOmega_not_almostDiscrete :
    ¬AlmostDiscreteSpace (Set.Iio omegaToOmegaSuccessor) := by
  rintro ⟨p, _, hiso⟩
  have hlt1 : Ordinal.omega0 < omegaToOmegaSuccessor := omega_lt_omegaToOmega
  have hlt2 : Ordinal.omega0 * 2 < omegaToOmegaSuccessor := by
    have h2 : Ordinal.omega0 * 2 < Ordinal.omega0 ^ (2 : Ordinal.{0}) := by
      rw [omega0_opow_two]
      exact mul_lt_mul_of_pos_left (Ordinal.natCast_lt_omega0 2) Ordinal.omega0_pos
    have h3 : Ordinal.omega0 ^ (2 : Ordinal.{0}) < Ordinal.omega0 ^ Ordinal.omega0 :=
      (Ordinal.opow_lt_opow_iff_right Ordinal.one_lt_omega0).mpr (Ordinal.natCast_lt_omega0 2)
    exact (h2.trans h3).trans (lt_add_one_ord _)
  have hnot_iso : ∀ (q : Set.Iio omegaToOmegaSuccessor), Order.IsSuccLimit q.val →
      ¬IsOpen ({q} : Set (Set.Iio omegaToOmegaSuccessor)) := by
    intro q hlim hopen
    have hmem : q ∈ cbDerivedSet (univ : Set (Set.Iio omegaToOmegaSuccessor)) :=
      (mem_cbDerivedSet_Iio_univ_iff q).mpr hlim
    obtain ⟨y, hyq, -, hne⟩ := mem_closure_iff_nhds.mp hmem.2 {q} (hopen.mem_nhds rfl)
    exact hne hyq
  by_cases hp : p = ⟨Ordinal.omega0, hlt1⟩
  · have hne : (⟨Ordinal.omega0 * 2, hlt2⟩ : Set.Iio omegaToOmegaSuccessor) ≠ p := by
      rw [hp]; intro h
      exact ne_of_gt OrdinalSpace.omega0_lt_omega0_mul_two (congrArg Subtype.val h)
    have hlim2 : Order.IsSuccLimit (Ordinal.omega0 * 2) := by
      rw [Ordinal.mul_two]; exact Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0
    exact hnot_iso _ hlim2 (hiso _ hne)
  · exact hnot_iso _ Ordinal.isSuccLimit_omega0 (hiso _ (Ne.symm hp))

private theorem opow_nat_lt_omegaToOmega (n : ℕ) :
    Ordinal.omega0 ^ (n : Ordinal.{0}) < Ordinal.omega0 ^ Ordinal.omega0 :=
  (Ordinal.opow_lt_opow_iff_right Ordinal.one_lt_omega0).mpr (Ordinal.natCast_lt_omega0 n)

private theorem mem_cbDerivedSetIter_add_opow (n : ℕ) :
    ∀ (β : Ordinal.{0}) (h : β + Ordinal.omega0 ^ (n : Ordinal.{0}) < omegaToOmegaSuccessor),
      (⟨β + Ordinal.omega0 ^ (n : Ordinal.{0}), h⟩ : Set.Iio omegaToOmegaSuccessor) ∈
        cbDerivedSetIter n univ := by
  induction n with
  | zero =>
    intro β h
    exact mem_univ _
  | succ k ih =>
    intro β h
    rw [cbDerivedSetIter_succ_def, mem_cbDerivedSet_Iio_set_iff]
    have hpow_succ : Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}) =
        Ordinal.omega0 ^ (k : Ordinal.{0}) * Ordinal.omega0 := by
      rw [Nat.cast_succ, Ordinal.opow_add, Ordinal.opow_one]
    have hpow_pos : (0 : Ordinal.{0}) < Ordinal.omega0 ^ (k : Ordinal.{0}) :=
      Ordinal.opow_pos _ Ordinal.omega0_pos
    have hlim : ∀ b < β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}),
        ∃ y ∈ cbDerivedSetIter k (univ : Set (Set.Iio omegaToOmegaSuccessor)),
          b < y.val ∧ y.val < β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}) := by
      intro b hb
      rcases lt_or_ge b β with hbβ | hβb
      · have h1 : β + Ordinal.omega0 ^ (k : Ordinal.{0}) <
            β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}) := by
          rw [hpow_succ]
          exact ord_add_lt_add_left (lt_mul_of_one_lt_right hpow_pos Ordinal.one_lt_omega0) β
        exact ⟨⟨β + Ordinal.omega0 ^ (k : Ordinal.{0}), h1.trans h⟩, ih β (h1.trans h),
          hbβ.trans (lt_add_of_pos_right β hpow_pos), h1⟩
      · have hdiff : b - β < Ordinal.omega0 ^ (k : Ordinal.{0}) * Ordinal.omega0 := by
          rw [← hpow_succ, Ordinal.sub_lt_of_le hβb]; exact hb
        have hdiv : (b - β) / Ordinal.omega0 ^ (k : Ordinal.{0}) < Ordinal.omega0 :=
          (Ordinal.lt_mul_iff_div_lt (ne_of_gt hpow_pos)).mp hdiff
        obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hdiv
        have hlt_m : b - β < Ordinal.omega0 ^ (k : Ordinal.{0}) * ((m + 1 : ℕ) : Ordinal.{0}) := by
          have h1 := Ordinal.lt_mul_succ_div (b - β) (ne_of_gt hpow_pos)
          rw [hm, Order.succ_eq_add_one, ← Nat.cast_succ] at h1
          exact h1
        let yval := β + Ordinal.omega0 ^ (k : Ordinal.{0}) * (m : Ordinal.{0}) +
            Ordinal.omega0 ^ (k : Ordinal.{0})
        have hy_eq : yval =
            β + Ordinal.omega0 ^ (k : Ordinal.{0}) * ((m + 1 : ℕ) : Ordinal.{0}) := by
          simp only [yval, Nat.cast_succ, mul_add_one, add_assoc]
        have hby : b < yval := by
          rw [hy_eq, ← Ordinal.sub_lt_of_le hβb]; exact hlt_m
        have hylt : yval < β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}) := by
          rw [hy_eq, hpow_succ]
          exact ord_add_lt_add_left
            (mul_lt_mul_of_pos_left (Ordinal.natCast_lt_omega0 _) hpow_pos) β
        exact ⟨⟨yval, hylt.trans h⟩,
          ih (β + Ordinal.omega0 ^ (k : Ordinal.{0}) * (m : Ordinal.{0})) (hylt.trans h),
          hby, hylt⟩
    have hpos : (0 : Ordinal.{0}) < β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}) :=
      (Ordinal.opow_pos _ Ordinal.omega0_pos).trans_le le_add_self
    have hmem_k : (⟨β + Ordinal.omega0 ^ ((k + 1 : ℕ) : Ordinal.{0}), h⟩ :
        Set.Iio omegaToOmegaSuccessor) ∈ cbDerivedSetIter k univ := by
      rw [← (isClosed_cbDerivedSetIter k).closure_eq, mem_closure_iff_nhds]
      intro U hU
      have hemb : IsOpenEmbedding (Subtype.val : Set.Iio omegaToOmegaSuccessor → Ordinal.{0}) :=
        isOpen_Iio.isOpenEmbedding_subtypeVal
      rw [hemb.nhds_eq_comap] at hU
      obtain ⟨V, hV, hVU⟩ := hU
      obtain ⟨b, hb, hbV⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt ⟨0, hpos⟩).mem_iff.mp hV
      obtain ⟨y, hyk, hby, hylt⟩ := hlim b hb
      exact ⟨y, hVU (hbV ⟨hby, hylt.le⟩), hyk⟩
    exact ⟨hmem_k, hpos, hlim⟩

private theorem not_mem_cbDerivedSetIter_of_lt_add_opow (m : ℕ) :
    ∀ (β : Ordinal.{0}) (x : Set.Iio omegaToOmegaSuccessor),
      ((β = 0 ∧ x.val = 0) ∨ β < x.val) →
      x.val < β + Ordinal.omega0 ^ ((m + 1 : ℕ) : Ordinal.{0}) →
      x ∉ cbDerivedSetIter (m + 1) univ := by
  induction m with
  | zero =>
    intro β x hlow hhi hx
    rw [cbDerivedSetIter_one_def, mem_cbDerivedSet_Iio_univ_iff] at hx
    simp only [zero_add, Nat.cast_one, Ordinal.opow_one] at hhi
    rcases hlow with ⟨-, hx0⟩ | hβx
    · exact hx.not_isMin (hx0 ▸ (isMin_bot : IsMin (0 : Ordinal.{0})))
    · have hdiff : x.val - β < Ordinal.omega0 := (Ordinal.sub_lt_of_le hβx.le).mpr hhi
      obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp hdiff
      have hxeq : x.val = β + k := by rw [← hk, Ordinal.add_sub_cancel_of_le hβx.le]
      cases k with
      | zero => simp only [Nat.cast_zero, add_zero] at hxeq; exact ne_of_gt hβx hxeq
      | succ r =>
        rw [hxeq, Nat.cast_succ, ← add_assoc, ← Order.succ_eq_add_one] at hx
        exact (Order.not_isSuccLimit_succ _) hx
  | succ r ihr =>
    intro β x hlow hhi hx
    have hpow_pos : (0 : Ordinal.{0}) < Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) :=
      Ordinal.opow_pos _ Ordinal.omega0_pos
    have hpow_succ : Ordinal.omega0 ^ ((r + 2 : ℕ) : Ordinal.{0}) =
        Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * Ordinal.omega0 := by
      rw [Nat.cast_succ, Ordinal.opow_add, Ordinal.opow_one]
    rcases hlow with ⟨-, hx0⟩ | hβx
    · have hx1 : x ∈ cbDerivedSet (univ : Set (Set.Iio omegaToOmegaSuccessor)) := by
        have hmono : ∀ n, cbDerivedSetIter (n + 1) (univ : Set (Set.Iio omegaToOmegaSuccessor)) ⊆
            cbDerivedSet univ := by
          intro n
          induction n with
          | zero => rw [cbDerivedSetIter_one_def]
          | succ q ihq => exact cbDerivedSet_sub.trans ihq
        exact hmono (r + 1) hx
      exact ((mem_cbDerivedSet_Iio_univ_iff x).mp hx1).not_isMin
        (hx0 ▸ (isMin_bot : IsMin (0 : Ordinal.{0})))
    · have hdiff : x.val - β < Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * Ordinal.omega0 := by
        rw [← hpow_succ, Ordinal.sub_lt_of_le hβx.le]; exact hhi
      have hdiv : (x.val - β) / Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) < Ordinal.omega0 :=
        (Ordinal.lt_mul_iff_div_lt (ne_of_gt hpow_pos)).mp hdiff
      obtain ⟨k, hk⟩ := Ordinal.lt_omega0.mp hdiv
      have hle_k :
          β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (k : Ordinal.{0}) ≤ x.val := by
        have h1 : Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (k : Ordinal.{0}) ≤ x.val - β := by
          rw [← hk]; exact Ordinal.mul_div_le (x.val - β) _
        have h2 := add_le_add_right h1 β
        rw [Ordinal.add_sub_cancel_of_le hβx.le] at h2
        exact h2
      have hlt_k1 : x.val < β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (k : Ordinal.{0}) +
          Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) := by
        have h1 := Ordinal.lt_mul_succ_div (x.val - β) (ne_of_gt hpow_pos)
        rw [hk, Order.succ_eq_add_one, mul_add_one] at h1
        have h2 := ord_add_lt_add_left h1 β
        rw [Ordinal.add_sub_cancel_of_le hβx.le, ← add_assoc] at h2
        exact h2
      rcases lt_or_eq_of_le hle_k with hgt_k | heq_k
      · exact ihr (β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (k : Ordinal.{0})) x
          (Or.inr hgt_k) hlt_k1 (cbDerivedSet_sub hx)
      · cases k with
        | zero =>
          simp only [Nat.cast_zero, mul_zero, add_zero] at heq_k
          exact ne_of_gt hβx heq_k.symm
        | succ j =>
          rw [cbDerivedSetIter_succ_def, mem_cbDerivedSet_Iio_set_iff] at hx
          have hb_lt : β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (j : Ordinal.{0}) <
              x.val := by
            rw [← heq_k]
            exact ord_add_lt_add_left
              (mul_lt_mul_of_pos_left (Nat.cast_lt.mpr (Nat.lt_succ_self j)) hpow_pos) β
          obtain ⟨y, hy, hby, hyx⟩ := hx.2.2 _ hb_lt
          have hylt : y.val < β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (j : Ordinal.{0}) +
              Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) := by
            simpa [← heq_k, Nat.cast_succ, mul_add_one, add_assoc] using hyx
          exact ihr (β + Ordinal.omega0 ^ ((r + 1 : ℕ) : Ordinal.{0}) * (j : Ordinal.{0})) y
            (Or.inr hby) hylt hy

/-- `[0, ω^ω]` does not have finite Cantor–Bendixson rank. -/
theorem omegaToOmega_not_finiteCBRank :
    ¬FiniteCantorBendixsonRankSpace (Set.Iio omegaToOmegaSuccessor) := by
  rintro ⟨n, hn⟩
  have hmem : (⟨Ordinal.omega0 ^ (n : Ordinal.{0}),
      (opow_nat_lt_omegaToOmega n).trans (lt_add_one_ord _)⟩ :
      Set.Iio omegaToOmegaSuccessor) ∈ cbDerivedSetIter n univ := by
    simpa [zero_add] using mem_cbDerivedSetIter_add_opow n 0
      (by simpa using (opow_nat_lt_omegaToOmega n).trans (lt_add_one_ord _))
  rw [hn] at hmem
  exact hmem

/-- The point `ω^ω` is the only point of `[0, ω^ω]` in every finite Cantor–Bendixson derived set. -/
private theorem omegaToOmega_iInter :
    (⋂ n : ℕ, cbDerivedSetIter n (univ : Set (Set.Iio omegaToOmegaSuccessor))) =
      {⟨Ordinal.omega0 ^ Ordinal.omega0, lt_add_one_ord _⟩} := by
  let top : Set.Iio omegaToOmegaSuccessor :=
    ⟨Ordinal.omega0 ^ Ordinal.omega0, lt_add_one_ord _⟩
  have htop_mem : ∀ n : ℕ, top ∈ cbDerivedSetIter n univ := by
    intro n
    induction n with
    | zero => exact mem_univ _
    | succ k ih =>
      rw [cbDerivedSetIter_succ_def, mem_cbDerivedSet_Iio_set_iff]
      refine ⟨ih, Ordinal.opow_pos _ Ordinal.omega0_pos, fun b hb ↦ ?_⟩
      change b < Ordinal.omega0 ^ Ordinal.omega0 at hb
      have hlog : Ordinal.log Ordinal.omega0 b < Ordinal.omega0 := by
        rcases eq_or_ne b 0 with rfl | hb0
        · simp [Ordinal.omega0_pos]
        · exact (Ordinal.lt_opow_iff_log_lt Ordinal.one_lt_omega0 hb0).mp hb
      obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hlog
      let r := max (m + 1) k
      have hbr : b < Ordinal.omega0 ^ (r : Ordinal.{0}) := by
        rcases eq_or_ne b 0 with rfl | hb0
        · exact Ordinal.opow_pos _ Ordinal.omega0_pos
        · rw [Ordinal.lt_opow_iff_log_lt Ordinal.one_lt_omega0 hb0, hm]
          exact Nat.cast_lt.mpr (by omega)
      have hrlt : Ordinal.omega0 ^ (r : Ordinal.{0}) < Ordinal.omega0 ^ Ordinal.omega0 :=
        opow_nat_lt_omegaToOmega r
      have hmem_r : (⟨Ordinal.omega0 ^ (r : Ordinal.{0}),
          hrlt.trans (lt_add_one_ord _)⟩ : Set.Iio omegaToOmegaSuccessor) ∈
          cbDerivedSetIter r univ := by
        simpa [zero_add] using mem_cbDerivedSetIter_add_opow r 0
          (by simpa using hrlt.trans (lt_add_one_ord _))
      have hmono : ∀ {a b : ℕ}, a ≤ b →
          cbDerivedSetIter b (univ : Set (Set.Iio omegaToOmegaSuccessor)) ⊆
            cbDerivedSetIter a univ := by
        intro a b hab
        induction hab with
        | refl => exact Subset.rfl
        | @step c _ ihc => exact cbDerivedSet_sub.trans ihc
      exact ⟨⟨Ordinal.omega0 ^ (r : Ordinal.{0}), hrlt.trans (lt_add_one_ord _)⟩,
        hmono (le_max_right _ _) hmem_r, hbr, hrlt⟩
  ext x
  simp only [mem_iInter, mem_singleton_iff]
  constructor
  · intro hx
    have hxle : x.val ≤ Ordinal.omega0 ^ Ordinal.omega0 := Order.lt_succ_iff.mp x.property
    rcases lt_or_eq_of_le hxle with hxlt | hxeq
    · exfalso
      rcases eq_or_ne x.val 0 with hx0 | hxne0
      · exact not_mem_cbDerivedSetIter_of_lt_add_opow 0 0 x (Or.inl ⟨rfl, hx0⟩)
          (by simp [hx0, Ordinal.omega0_pos]) (hx 1)
      · have hlog : Ordinal.log Ordinal.omega0 x.val < Ordinal.omega0 :=
          (Ordinal.lt_opow_iff_log_lt Ordinal.one_lt_omega0 hxne0).mp hxlt
        obtain ⟨m, hm⟩ := Ordinal.lt_omega0.mp hlog
        have hxlt_m : x.val < 0 + Ordinal.omega0 ^ ((m + 1 : ℕ) : Ordinal.{0}) := by
          rw [zero_add, Ordinal.lt_opow_iff_log_lt Ordinal.one_lt_omega0 hxne0, hm]
          exact Nat.cast_lt.mpr (Nat.lt_succ_self m)
        exact not_mem_cbDerivedSetIter_of_lt_add_opow m 0 x
          (Or.inr (pos_iff_ne_zero.mpr hxne0)) hxlt_m (hx (m + 1))
    · exact Subtype.ext hxeq
  · rintro rfl
    exact htop_mem

/-- `[0, ω^ω]` has the homeomorphism fixed-point property: `ω^ω` is the unique point in the
intersection of all finite Cantor–Bendixson derived sets. -/
theorem omegaToOmega_hfpp :
    HomeomorphismFixedPointProperty (Set.Iio omegaToOmegaSuccessor) := by
  refine ⟨fun h ↦ ⟨⟨Ordinal.omega0 ^ Ordinal.omega0, lt_add_one_ord _⟩, ?_⟩⟩
  have hfix : h ⟨Ordinal.omega0 ^ Ordinal.omega0, lt_add_one_ord _⟩ ∈
      ⋂ n : ℕ, cbDerivedSetIter n (univ : Set (Set.Iio omegaToOmegaSuccessor)) := by
    rw [mem_iInter]
    intro n
    have himg := cbDerivedSetIter_image_homeomorph h n univ
    rw [image_univ_of_surjective h.surjective] at himg
    rw [← himg]
    exact ⟨_, mem_iInter.mp (omegaToOmega_iInter ▸ mem_singleton _) n, rfl⟩
  rwa [omegaToOmega_iInter, mem_singleton_iff] at hfix

/-- The disjoint sum of two copies of `[0, ω^ω]` does not have the homeomorphism fixed-point
property (swapping the two summands has no fixed points). -/
theorem twoOmegaToOmega_not_hfpp :
    ¬HomeomorphismFixedPointProperty
      (Set.Iio omegaToOmegaSuccessor ⊕ Set.Iio omegaToOmegaSuccessor) := by
  intro hfpp
  obtain ⟨x, hx⟩ := hfpp.out
    (Homeomorph.sumComm (Set.Iio omegaToOmegaSuccessor) (Set.Iio omegaToOmegaSuccessor))
  cases x <;> simp at hx

/-! ### 3. Indiscrete spaces of size 4 and size `2^𝔠` -/

/-- The four-point indiscrete space is nontrivial. -/
theorem indiscreteFour_nontrivial : Nontrivial (WithTopology (Fin 4) ⊤) :=
  (WithTopology.equiv (Fin 4) ⊤).nontrivial

/-- The four-point indiscrete space is countable. -/
theorem indiscreteFour_countable : Countable (WithTopology (Fin 4) ⊤) :=
  (WithTopology.equiv (Fin 4) ⊤).countable_iff.mpr inferInstance

/-- The four-point indiscrete space is finite. -/
theorem indiscreteFour_finite : Finite (WithTopology (Fin 4) ⊤) :=
  (WithTopology.equiv (Fin 4) ⊤).finite_iff.mpr inferInstance

/-- The four-point indiscrete space has at least four points. -/
theorem indiscreteFour_atLeastFour : (4 : Cardinal) ≤ Cardinal.mk (WithTopology (Fin 4) ⊤) := by
  rw [Cardinal.mk_congr (WithTopology.equiv (Fin 4) ⊤)]
  simp

/-- The four-point indiscrete space is not biconnected (it splits into two pairs). -/
theorem indiscreteFour_not_biconnected : ¬BiconnectedSpace (WithTopology (Fin 4) ⊤) := by
  intro hbi
  let e := WithTopology.equiv (Fin 4) ⊤
  let s : Set (WithTopology (Fin 4) ⊤) := {e.symm 0, e.symm 1}
  let t : Set (WithTopology (Fin 4) ⊤) := {e.symm 2, e.symm 3}
  have hpre : ∀ u : Set (WithTopology (Fin 4) ⊤), IsPreconnected u := fun u ↦ by
    intro U V hUo hVo huv hU hV
    rw [IndiscreteTopology.isOpen_iff] at hUo hVo
    rcases hUo with rfl | rfl
    · simp at hU
    · rcases hVo with rfl | rfl
      · simp at hV
      · simpa using hU
  have hdisj : Disjoint s t := by
    rw [disjoint_left]
    intro x hxs hxt
    rcases hxs with rfl | rfl <;> rcases hxt with h | h <;>
      exact absurd (e.symm.injective h) (by decide)
  have hcov : s ∪ t = univ := by
    ext x
    simp only [mem_union, mem_univ, iff_true, s, t, mem_insert_iff, mem_singleton_iff]
    have hx : x = e.symm (e x) := (e.symm_apply_apply x).symm
    rcases Fin.eq_zero_or_eq_succ (e x) with h0 | ⟨j, hj⟩
    · exact Or.inl (Or.inl (hx.trans (congrArg e.symm h0)))
    · rcases Fin.eq_zero_or_eq_succ j with h1 | ⟨k, hk⟩
      · exact Or.inl (Or.inr (hx.trans (congrArg e.symm (hj.trans (congrArg Fin.succ h1)))))
      · rcases Fin.eq_zero_or_eq_succ k with h2 | ⟨l, hl⟩
        · exact Or.inr (Or.inl (hx.trans (congrArg e.symm
            (hj.trans (congrArg Fin.succ (hk.trans (congrArg Fin.succ h2)))))))
        · have hl0 : l = 0 := Fin.eq_zero l
          exact Or.inr (Or.inr (hx.trans (congrArg e.symm
            (hj.trans (congrArg Fin.succ (hk.trans (congrArg Fin.succ
              (hl.trans (congrArg Fin.succ hl0)))))))))
  rcases hbi.partition_subsingleton s t (hpre s) (hpre t) hdisj hcov with hs | ht
  · exact absurd (e.symm.injective (hs (x := e.symm 0) (y := e.symm 1)
      (by simp [s]) (by simp [s]))) (by decide)
  · exact absurd (e.symm.injective (ht (x := e.symm 2) (y := e.symm 3)
      (by simp [t]) (by simp [t]))) (by decide)

/-- The indiscrete space on `Set ℝ` (cardinality `2^𝔠`) is nontrivial. -/
theorem indiscretePowerSetReals_nontrivial : Nontrivial (WithTopology (Set ℝ) ⊤) :=
  (WithTopology.equiv (Set ℝ) ⊤).nontrivial

/-- The indiscrete space on `Set ℝ` has cardinality at most `2^𝔠`. -/
theorem indiscretePowerSetReals_card_le_2_to_c :
    Cardinal.mk (WithTopology (Set ℝ) ⊤) ≤ 2 ^ Cardinal.continuum := by
  rw [Cardinal.mk_congr (WithTopology.equiv (Set ℝ) ⊤), Cardinal.mk_set, Cardinal.mk_real]

/-- The indiscrete space on `Set ℝ` does not have cardinality `𝔠`. -/
theorem indiscretePowerSetReals_not_card_c :
    Cardinal.mk (WithTopology (Set ℝ) ⊤) ≠ Cardinal.continuum := by
  rw [Cardinal.mk_congr (WithTopology.equiv (Set ℝ) ⊤), Cardinal.mk_set, Cardinal.mk_real]
  exact ne_of_gt (Cardinal.cantor Cardinal.continuum)

/-- The indiscrete space on `Set ℝ` does not have cardinality less than `𝔠`. -/
theorem indiscretePowerSetReals_not_card_lt_c :
    ¬(Cardinal.mk (WithTopology (Set ℝ) ⊤) < Cardinal.continuum) := by
  rw [Cardinal.mk_congr (WithTopology.equiv (Set ℝ) ⊤), Cardinal.mk_set, Cardinal.mk_real]
  exact not_lt_of_gt (Cardinal.cantor Cardinal.continuum)

/-- The indiscrete space on `Set ℝ` is not biconnected. -/
theorem indiscretePowerSetReals_not_biconnected : ¬BiconnectedSpace (WithTopology (Set ℝ) ⊤) := by
  intro hbi
  let e := WithTopology.equiv (Set ℝ) ⊤
  let s : Set (WithTopology (Set ℝ) ⊤) := {x | (0 : ℝ) ∈ e x}
  let t : Set (WithTopology (Set ℝ) ⊤) := {x | (0 : ℝ) ∉ e x}
  have hpre : ∀ u : Set (WithTopology (Set ℝ) ⊤), IsPreconnected u := fun u ↦ by
    intro U V hUo hVo huv hU hV
    rw [IndiscreteTopology.isOpen_iff] at hUo hVo
    rcases hUo with rfl | rfl
    · simp at hU
    · rcases hVo with rfl | rfl
      · simp at hV
      · simpa using hU
  have hdisj : Disjoint s t := disjoint_left.mpr fun x h1 h2 ↦ h2 h1
  have hcov : s ∪ t = univ := by ext x; simp [s, t, em]
  rcases hbi.partition_subsingleton s t (hpre s) (hpre t) hdisj hcov with hs | ht
  · have h1 : e.symm ({0} : Set ℝ) ∈ s := by simp [s]
    have h2 : e.symm ({0, 1} : Set ℝ) ∈ s := by simp [s]
    have heq : ({0} : Set ℝ) = {0, 1} := e.symm.injective (hs h1 h2)
    have : (1 : ℝ) ∈ ({0} : Set ℝ) := heq ▸ by simp
    norm_num at this
  · have h1 : e.symm (∅ : Set ℝ) ∈ t := by simp [t]
    have h2 : e.symm ({1} : Set ℝ) ∈ t := by simp [t]
    have heq : (∅ : Set ℝ) = {1} := e.symm.injective (ht h1 h2)
    have : (1 : ℝ) ∈ (∅ : Set ℝ) := heq ▸ by simp
    exact this

/-! ### 4. Fort space of cardinality `2^(2^𝔠)` -/

/-- The Fort space on `Set (Set ℝ)` (cardinality `2^(2^𝔠) > 2^𝔠`). -/
abbrev FortSupercontinuum : Type := OnePoint (WithDiscreteTopology (Set (Set ℝ)))

theorem fortSupercontinuum_nonempty : Nonempty FortSupercontinuum := ⟨OnePoint.infty⟩

theorem fortSupercontinuum_nontrivial : Nontrivial FortSupercontinuum :=
  ⟨⟨OnePoint.infty, OnePoint.some ((WithTopology.equiv (Set (Set ℝ)) ⊥).symm ∅),
    OnePoint.infty_ne_coe _⟩⟩

theorem fortSupercontinuum_compact : CompactSpace FortSupercontinuum := inferInstance

theorem fortSupercontinuum_t2 : T2Space FortSupercontinuum := FortSpaces.t2Space

theorem fortSupercontinuum_almostDiscrete : AlmostDiscreteSpace FortSupercontinuum := by
  refine ⟨OnePoint.infty, ?_, fun x hx ↦ ?_⟩
  · intro hopen
    have hfin : (univ : Set (WithDiscreteTopology (Set (Set ℝ)))).Finite := by
      have hcomp := (OnePoint.isOpen_iff_of_mem (s := {OnePoint.infty}) rfl).mp hopen
      have hc : (OnePoint.some ⁻¹' ({OnePoint.infty} : Set FortSupercontinuum))ᶜ = univ := by
        ext a; simp
      rw [hc] at hcomp
      exact hcomp.2.finite_of_discrete
    have hinf : Infinite (Set (Set ℝ)) := by
      rw [← Cardinal.aleph0_le_mk_iff]
      have h1 : Cardinal.aleph0 < Cardinal.continuum := Cardinal.aleph0_lt_continuum
      have h2 : Cardinal.continuum < Cardinal.mk (Set ℝ) := by
        rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _
      have h3 : Cardinal.mk (Set ℝ) < Cardinal.mk (Set (Set ℝ)) :=
        @Cardinal.mk_set (Set ℝ) ▸ Cardinal.cantor (Cardinal.mk (Set ℝ))
      exact (h1.trans (h2.trans h3)).le
    have : Infinite (WithDiscreteTopology (Set (Set ℝ))) :=
      Infinite.of_injective _ (WithTopology.equiv (Set (Set ℝ)) ⊥).symm.injective
    exact Set.infinite_univ hfin
  · rcases x with _ | a
    · exact (hx rfl).elim
    · exact FortSpaces.isOpen_singleton_coe a

theorem fortSupercontinuum_not_card_le_2_to_c :
    ¬(Cardinal.mk FortSupercontinuum ≤ 2 ^ Cardinal.continuum) := by
  intro hle
  let emb : Set (Set ℝ) → FortSupercontinuum :=
    fun s ↦ OnePoint.some ((WithTopology.equiv (Set (Set ℝ)) ⊥).symm s)
  have hemb : Injective emb :=
    OnePoint.coe_injective.comp (WithTopology.equiv (Set (Set ℝ)) ⊥).symm.injective
  have h1 : Cardinal.mk (Set (Set ℝ)) ≤ 2 ^ Cardinal.continuum :=
    (Cardinal.mk_le_of_injective hemb).trans hle
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at h1
  exact not_lt_of_ge h1 (Cardinal.cantor (2 ^ Cardinal.continuum))

/-! ### 5. Disconnected topological manifold witnesses -/

/-- The punctured open interval `ℝ ⊕ ℝ` is a `1`-dimensional topological manifold. -/
theorem puncturedOpenInterval_manifold : LocalModels.Manifold false (ℝ ⊕ ℝ) :=
  LocalModels.sum_self_manifold (LocalModels.manifold (LocalModels.real_fixed LocalModels.line))

/-- The disjoint union of two circles is a `1`-dimensional topological manifold. -/
theorem twoCircles_manifold : LocalModels.Manifold false (Circle ⊕ Circle) :=
  LocalModels.sum_self_manifold (LocalModels.manifold (LocalModels.real_fixed LocalModels.circle))

/-- The disjoint union of two tori is a `2`-dimensional topological manifold. -/
theorem twoTori_manifold :
    LocalModels.Manifold false ((Circle × Circle) ⊕ (Circle × Circle)) :=
  LocalModels.sum_self_manifold
    (LocalModels.manifold (LocalModels.prod_line LocalModels.circle LocalModels.circle))

/-- The disjoint union of two Euclidean planes is a `2`-dimensional topological manifold. -/
theorem twoPlanes_manifold : LocalModels.Manifold false ((ℝ × ℝ) ⊕ (ℝ × ℝ)) :=
  LocalModels.sum_self_manifold (LocalModels.manifold LocalModels.plane)

end TopologyByExample.SmallPropertySetWitnesses
