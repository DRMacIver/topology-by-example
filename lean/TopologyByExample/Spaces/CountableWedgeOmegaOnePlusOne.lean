/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Countable wedge of `[0, ω₁]` at `ω₁`

`TopologyByExample.CountableWedgeOmegaOne` is the countable wedge of copies of `[0, ω₁]` glued at
their top points `ω₁`. Equivalently, it is the quotient of `ℕ × [0, ω₁]` obtained by collapsing
`ℕ × {ω₁}` to a single point `apex`.

A set `s` is open if and only if its trace on each copy of `ω₁` is open and, whenever `apex ∈ s`,
there is a countable ordinal `α < ω₁` such that every copy contains `(α, ω₁)` inside `s`. (Since a
countable family of countable ordinals is bounded above, requiring a single bound `α` across all
copies is equivalent to requiring a bound in each copy.)

## Main results

* `CountableWedgeOmegaOne.t2Space`
* `CountableWedgeOmegaOne.kOmegaThree`
* `CountableWedgeOmegaOne.wellBased`
* `CountableWedgeOmegaOne.zeroDimensionalSpace`
* `CountableWedgeOmegaOne.scatteredSpace`
* `CountableWedgeOmegaOne.not_weaklyLocallyCompactSpace`
* `CountableWedgeOmegaOne.not_stronglyKCSpace`
* `CountableWedgeOmegaOne.not_pseudocompactSpace`
* `CountableWedgeOmegaOne.not_countablyTightSpace`
* `CountableWedgeOmegaOne.not_separableSpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable wedge of copies of `[0, ω₁]` glued at `ω₁`. -/
inductive CountableWedgeOmegaOne : Type
  /-- The ordinal `a < ω₁` in the `n`-th copy. -/
  | pt : ℕ → OmegaOne → CountableWedgeOmegaOne
  /-- The common top point `ω₁`. -/
  | apex : CountableWedgeOmegaOne

namespace CountableWedgeOmegaOne

instance instTopologicalSpace : TopologicalSpace CountableWedgeOmegaOne where
  IsOpen s :=
    (∀ n : ℕ, IsOpen {a : OmegaOne | pt n a ∈ s}) ∧
    (apex ∈ s → ∃ α : OmegaOne, ∀ n : ℕ, ∀ β : OmegaOne, α < β → pt n β ∈ s)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨⊥, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun n ↦ (hs.1 n).inter (ht.1 n), fun h ↦ ?_⟩
    obtain ⟨α₁, h₁⟩ := hs.2 h.1
    obtain ⟨α₂, h₂⟩ := ht.2 h.2
    exact ⟨max α₁ α₂, fun n β hβ ↦
      ⟨h₁ n β ((le_max_left _ _).trans_lt hβ), h₂ n β ((le_max_right _ _).trans_lt hβ)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun h ↦ ?_⟩
    · have : {a : OmegaOne | pt n a ∈ ⋃₀ S} = ⋃ s ∈ S, {a : OmegaOne | pt n a ∈ s} := by
        ext a; simp
      rw [this]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 n
    · obtain ⟨s, hs, hmem⟩ := mem_sUnion.1 h
      obtain ⟨α, hα⟩ := (hS s hs).2 hmem
      exact ⟨α, fun n β hβ ↦ mem_sUnion.2 ⟨s, hs, hα n β hβ⟩⟩

theorem isOpen_iff {s : Set CountableWedgeOmegaOne} :
    IsOpen s ↔ (∀ n : ℕ, IsOpen {a : OmegaOne | pt n a ∈ s}) ∧
      (apex ∈ s → ∃ α : OmegaOne, ∀ n : ℕ, ∀ β : OmegaOne, α < β → pt n β ∈ s) :=
  Iff.rfl

instance : Nonempty CountableWedgeOmegaOne := ⟨apex⟩

instance : Nontrivial CountableWedgeOmegaOne :=
  ⟨⟨apex, pt 0 ⊥, by simp⟩⟩

/-! ### Basic open sets and open embeddings -/

/-- The basic clopen neighbourhood `{apex} ∪ ⋃ n, (α, ω₁)_n` of `apex`. -/
def apexNbhd (α : OmegaOne) : Set CountableWedgeOmegaOne :=
  {x | match x with
    | pt _ β => α < β
    | apex => True}

@[simp]
theorem apex_mem_apexNbhd (α : OmegaOne) : apex ∈ apexNbhd α := trivial

@[simp]
theorem pt_mem_apexNbhd (α : OmegaOne) (n : ℕ) (β : OmegaOne) :
    pt n β ∈ apexNbhd α ↔ α < β := Iff.rfl

theorem apexNbhd_antitone : Antitone apexNbhd := by
  intro α β h x hx
  cases x with
  | apex => trivial
  | pt n γ => exact lt_of_le_of_lt h hx

theorem isOpen_apexNbhd (α : OmegaOne) : IsOpen (apexNbhd α) :=
  ⟨fun _ ↦ isOpen_Ioi, fun _ ↦ ⟨α, fun _ _ h ↦ h⟩⟩

theorem isClosed_apexNbhd (α : OmegaOne) : IsClosed (apexNbhd α) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun n ↦ ?_, fun h ↦ absurd trivial h⟩
  have : {a : OmegaOne | pt n a ∈ (apexNbhd α)ᶜ} = Iic α := by
    ext a; simp [not_lt]
  rw [this]
  exact OmegaOne.isOpen_Iic α

theorem isClopen_apexNbhd (α : OmegaOne) : IsClopen (apexNbhd α) :=
  ⟨isClosed_apexNbhd α, isOpen_apexNbhd α⟩

theorem hasAntitoneBasis_nhds_apex : (𝓝 apex).HasAntitoneBasis apexNbhd where
  antitone := apexNbhd_antitone
  mem_iff' s := by
    constructor
    · intro hs
      obtain ⟨U, hUs, hUo, hapex⟩ := mem_nhds_iff.1 hs
      obtain ⟨α, hα⟩ := hUo.2 hapex
      refine ⟨α, trivial, fun x hx ↦ hUs ?_⟩
      cases x with
      | apex => exact hapex
      | pt n β => exact hα n β hx
    · rintro ⟨α, -, hα⟩
      exact mem_of_superset ((isOpen_apexNbhd α).mem_nhds trivial) hα

theorem continuous_pt (n : ℕ) : Continuous (pt n) :=
  continuous_def.2 fun _ hs ↦ hs.1 n

theorem isOpen_image_pt (n : ℕ) {V : Set OmegaOne} (hV : IsOpen V) : IsOpen (pt n '' V) := by
  refine ⟨fun m ↦ ?_, fun h ↦ by rcases h with ⟨_, -, h⟩; simp at h⟩
  by_cases hmn : m = n
  · subst hmn
    have : {a : OmegaOne | pt m a ∈ pt m '' V} = V := by ext a; simp
    rw [this]; exact hV
  · have : {a : OmegaOne | pt m a ∈ pt n '' V} = ∅ := by ext a; simp [Ne.symm hmn]
    rw [this]; exact isOpen_empty

theorem isOpenEmbedding_pt (n : ℕ) : IsOpenEmbedding (pt n) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap (continuous_pt n)
    (fun _ _ h ↦ by injection h) (fun _ hV ↦ isOpen_image_pt n hV)

theorem isOpen_range_pt (n : ℕ) : IsOpen (range (pt n)) :=
  (isOpenEmbedding_pt n).isOpen_range

theorem isClopen_image_pt_of_subset_Iic (n : ℕ) (a : OmegaOne) {C : Set OmegaOne}
    (hC : IsClopen C) (hCa : C ⊆ Iic a) : IsClopen (pt n '' C) := by
  refine ⟨?_, isOpen_image_pt n hC.isOpen⟩
  rw [← isOpen_compl_iff]
  refine ⟨fun m ↦ ?_, fun _ ↦ ⟨a, fun m β hβ hmem ↦ ?_⟩⟩
  · by_cases hmn : m = n
    · subst hmn
      have : {b : OmegaOne | pt m b ∈ (pt m '' C)ᶜ} = Cᶜ := by ext b; simp
      rw [this]; exact hC.isClosed.isOpen_compl
    · have : {b : OmegaOne | pt m b ∈ (pt n '' C)ᶜ} = univ := by ext b; simp [Ne.symm hmn]
      rw [this]; exact isOpen_univ
  · rcases hmem with ⟨c, hc, hEq⟩
    injection hEq with _ hcb
    subst hcb
    exact not_le.2 hβ (hCa hc)

/-! ### Separation and zero-dimensionality -/

instance t2Space : T2Space CountableWedgeOmegaOne := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | apex =>
    cases y with
    | apex => exact absurd rfl hxy
    | pt n a =>
      refine ⟨apexNbhd a, pt n '' Iic a, isOpen_apexNbhd a,
        isOpen_image_pt n (OmegaOne.isOpen_Iic a), trivial, ⟨a, mem_Iic.2 le_rfl, rfl⟩, ?_⟩
      rw [disjoint_left]
      rintro _ h1 ⟨b, hb, rfl⟩
      exact not_le.2 h1 (mem_Iic.1 hb)
  | pt n a =>
    cases y with
    | apex =>
      refine ⟨pt n '' Iic a, apexNbhd a, isOpen_image_pt n (OmegaOne.isOpen_Iic a),
        isOpen_apexNbhd a, ⟨a, mem_Iic.2 le_rfl, rfl⟩, trivial, ?_⟩
      rw [disjoint_left]
      rintro _ ⟨b, hb, rfl⟩ h2
      exact not_le.2 h2 (mem_Iic.1 hb)
    | pt m b =>
      by_cases hnm : n = m
      · subst hnm
        have hab : a ≠ b := fun h ↦ hxy (congrArg (pt n) h)
        obtain ⟨U, V, hUo, hVo, haU, hbV, hd⟩ := t2_separation hab
        refine ⟨pt n '' U, pt n '' V, isOpen_image_pt n hUo, isOpen_image_pt n hVo,
          ⟨a, haU, rfl⟩, ⟨b, hbV, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨c, hcU, rfl⟩ ⟨d, hdV, hEq⟩
        injection hEq with _ hcd
        subst hcd
        exact disjoint_left.1 hd hcU hdV
      · refine ⟨range (pt n), range (pt m), isOpen_range_pt n, isOpen_range_pt m,
          ⟨a, rfl⟩, ⟨b, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro _ ⟨_, rfl⟩ ⟨_, h⟩
        injection h with hEq
        exact hnm hEq.symm

instance zeroDimensionalSpace : ZeroDimensionalSpace CountableWedgeOmegaOne := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  cases x with
  | apex =>
    obtain ⟨α, hα⟩ := hUo.2 hxU
    refine ⟨apexNbhd α, isClopen_apexNbhd α, trivial, fun y hy ↦ ?_⟩
    cases y with
    | apex => exact hxU
    | pt n β => exact hα n β hy
  | pt n a =>
    have hbasis := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
      OmegaOne.instZeroDimensionalSpace
    have hopen : IsOpen ({b : OmegaOne | pt n b ∈ U} ∩ Iic a) :=
      (hUo.1 n).inter (OmegaOne.isOpen_Iic a)
    obtain ⟨C, hCcl, haC, hCsub⟩ := hbasis.exists_subset_of_mem_open
      (show a ∈ {b : OmegaOne | pt n b ∈ U} ∩ Iic a from ⟨hxU, mem_Iic.2 le_rfl⟩) hopen
    refine ⟨pt n '' C, isClopen_image_pt_of_subset_Iic n a hCcl (hCsub.trans inter_subset_right),
      ⟨a, haC, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    exact (hCsub hb).1

/-! ### `k_{ω,3}`-space -/

/-- The `n`-th compact cone `{apex} ∪ range (pt n)`. -/
def cone (n : ℕ) : Set CountableWedgeOmegaOne :=
  insert apex (range (pt n))

theorem isCompact_cone (n : ℕ) : IsCompact (cone n) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
  have hapex : apex ∈ ⋃ i, U i := hU (mem_insert _ _)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hapex
  obtain ⟨α, hα⟩ := (hUo i₀).2 hi₀
  have hcomp : IsCompact (pt n '' Iic α) :=
    (OmegaOne.isCompact_Iic α).image (continuous_pt n)
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover U hUo fun x hx ↦
    hU (mem_insert_of_mem _ (by rcases hx with ⟨a, -, rfl⟩; exact ⟨a, rfl⟩))
  classical
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨a, rfl⟩
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases ha : a ≤ α
    · have := ht ⟨a, ha, rfl⟩
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 this
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hα n a (not_le.1 ha)⟩

/-- The `N`-th compact stage `{apex} ∪ ⋃ n < N, range (pt n)`. -/
def stage (N : ℕ) : Set CountableWedgeOmegaOne :=
  insert apex (⋃ n ∈ Finset.range N, cone n)

theorem stage_monotone : Monotone stage := by
  intro N M hNM x hx
  rcases hx with rfl | hx
  · exact mem_insert _ _
  · obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.1 hx
    exact mem_insert_of_mem _ (mem_iUnion₂.2 ⟨n, Finset.mem_range.2
      (lt_of_lt_of_le (Finset.mem_range.1 hn) hNM), hxn⟩)

theorem isCompact_stage (N : ℕ) : IsCompact (stage N) :=
  isCompact_singleton.union ((Finset.range N).isCompact_biUnion fun n _ ↦ isCompact_cone n)

theorem iUnion_stage : (⋃ N, stage N) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  cases x with
  | apex => exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
  | pt n a =>
    refine mem_iUnion.2 ⟨n + 1, mem_insert_of_mem _ (mem_iUnion₂.2
      ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨a, rfl⟩⟩)⟩

/-- The space is a `k_{ω,3}`-space. -/
theorem kOmegaThree : CompactTests.KOmega true CountableWedgeOmegaOne := by
  refine ⟨stage, stage_monotone, isCompact_stage, fun _ _ ↦ inferInstance, iUnion_stage, ?_⟩
  intro A hA
  rw [← isOpen_compl_iff]
  refine ⟨fun n ↦ ?_, fun hapex ↦ ?_⟩
  · have hmem : ∀ a : OmegaOne, pt n a ∈ stage (n + 1) := fun a ↦
      mem_insert_of_mem _ (mem_iUnion₂.2
        ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨a, rfl⟩⟩)
    let f : OmegaOne → stage (n + 1) := fun a ↦ ⟨pt n a, hmem a⟩
    have hf : Continuous f := (continuous_pt n).subtype_mk hmem
    have hcl : IsClosed (f ⁻¹' ((Subtype.val : stage (n + 1) → _) ⁻¹' A)) :=
      (hA (n + 1)).preimage hf
    exact hcl.isOpen_compl
  · have hstep : ∀ n : ℕ, ∃ α : OmegaOne, ∀ β : OmegaOne, α < β → pt n β ∉ A := by
      intro n
      have hopen : IsOpen ((Subtype.val : stage (n + 1) → _) ⁻¹' Aᶜ) :=
        (hA (n + 1)).isOpen_compl
      rw [isOpen_induced_iff] at hopen
      obtain ⟨W, hWo, hW⟩ := hopen
      have hapexW : apex ∈ W := by
        have h1 : (⟨apex, mem_insert _ _⟩ : stage (n + 1)) ∈
            (Subtype.val : stage (n + 1) → _) ⁻¹' Aᶜ := hapex
        rw [← hW] at h1
        exact h1
      obtain ⟨α, hα⟩ := hWo.2 hapexW
      refine ⟨α, fun β hβ hmemA ↦ ?_⟩
      have hst : pt n β ∈ stage (n + 1) :=
        mem_insert_of_mem _ (mem_iUnion₂.2
          ⟨n, Finset.mem_range.2 (Nat.lt_succ_self n), mem_insert_of_mem _ ⟨β, rfl⟩⟩)
      have hWmem : (⟨pt n β, hst⟩ : stage (n + 1)) ∈
          (Subtype.val : stage (n + 1) → _) ⁻¹' W := hα n β hβ
      rw [hW] at hWmem
      exact hWmem hmemA
    choose α hα using hstep
    obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    refine ⟨α₀, fun n β hβ ↦ hα n β (lt_of_le_of_lt (hα₀ ⟨n, rfl⟩) hβ)⟩

/-! ### Well-based and scattered -/

/-- Every point has a well-ordered decreasing neighbourhood base. -/
theorem wellBased : RadialMore.WellBased CountableWedgeOmegaOne := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | apex =>
    exact ⟨OmegaOne, inferInstance, inferInstance, inferInstance, apexNbhd,
      hasAntitoneBasis_nhds_apex⟩
  | pt n a =>
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 a)
    refine ⟨ℕ, inferInstance, inferInstance, inferInstance, fun k ↦ pt n '' B k, ?_⟩
    refine ⟨⟨fun s ↦ ?_⟩, fun k l hkl ↦ image_mono (hB.antitone hkl)⟩
    rw [← (isOpenEmbedding_pt n).map_nhds_eq, mem_map]
    constructor
    · intro hs
      obtain ⟨k, hkt⟩ := hB.mem_iff.1 hs
      exact ⟨k, trivial, image_subset_iff.2 hkt⟩
    · rintro ⟨k, -, hks⟩
      exact mem_of_superset (hB.mem k) (image_subset_iff.1 hks)

/-- The space is scattered. -/
theorem scatteredSpace : ScatteredSpace CountableWedgeOmegaOne := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  replace hne : s.Nonempty := Set.ne_empty_iff_nonempty.1 hne
  by_cases hpt : ∃ n a, pt n a ∈ s
  · obtain ⟨n, a, ha⟩ := hpt
    let T : Set OmegaOne := {b | pt n b ∈ s}
    have hTne : T.Nonempty := ⟨a, ha⟩
    let a₀ : OmegaOne := WellFounded.min wellFounded_lt T hTne
    have ha₀_mem : pt n a₀ ∈ s := WellFounded.min_mem wellFounded_lt T hTne
    have hcl := hs (pt n a₀) ha₀_mem
    rw [accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨hyU, hyS⟩, hne_y⟩ := hcl (pt n '' Iic a₀)
      ((isOpen_image_pt n (OmegaOne.isOpen_Iic a₀)).mem_nhds ⟨a₀, mem_Iic.2 le_rfl, rfl⟩)
    rcases hyU with ⟨b, hb, rfl⟩
    have hlt : b < a₀ := lt_of_le_of_ne (mem_Iic.1 hb) fun h ↦ hne_y (congrArg (pt n) h)
    exact WellFounded.not_lt_min wellFounded_lt T hyS hlt
  · push Not at hpt
    have hs_eq : s = {apex} := by
      ext x
      constructor
      · intro hx
        cases x with
        | apex => rfl
        | pt n a => exact absurd hx (hpt n a)
      · rintro rfl
        obtain ⟨y, hy⟩ := hne
        cases y with
        | apex => exact hy
        | pt n a => exact absurd hy (hpt n a)
    have hcl := hs apex (by simp [hs_eq])
    rw [hs_eq, accPt_iff_nhds] at hcl
    obtain ⟨y, ⟨-, hy⟩, hne_y⟩ := hcl univ univ_mem
    exact hne_y hy

/-! ### Negative properties -/

/-- The space is not weakly locally compact: `apex` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace CountableWedgeOmegaOne := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds apex
  obtain ⟨α, hα⟩ := hasAntitoneBasis_nhds_apex.mem_iff.1 hKnhds
  obtain ⟨β, hαβ⟩ := exists_gt α
  let D : Set CountableWedgeOmegaOne := {x | ∃ n : ℕ, x = pt n β}
  have hDclosed : IsClosed D := by
    rw [← isOpen_compl_iff]
    refine ⟨fun n ↦ ?_, fun _ ↦ ⟨β, fun n γ hγ hmem ↦ ?_⟩⟩
    · have : {a : OmegaOne | pt n a ∈ Dᶜ} = ({β} : Set OmegaOne)ᶜ := by
        ext a; simp [D]
      rw [this]; exact isClosed_singleton.isOpen_compl
    · rcases hmem with ⟨m, hEq⟩
      injection hEq with _ hγβ
      exact (ne_of_gt hγ) hγβ
  let U : Option ℕ → Set CountableWedgeOmegaOne
    | none => Dᶜ
    | some n => range (pt n)
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (_ | n)
    · exact hDclosed.isOpen_compl
    · exact isOpen_range_pt n
  have hUcov : K ⊆ ⋃ i, U i := by
    intro x _
    cases x with
    | apex =>
      refine mem_iUnion.2 ⟨none, ?_⟩
      rintro ⟨n, hEq⟩; simp at hEq
    | pt n a =>
      exact mem_iUnion.2 ⟨some n, ⟨a, rfl⟩⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover U hUo hUcov
  let F : Finset ℕ := t.filterMap id (by intro a b c h1 h2; simp_all)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset F
  have hptK : pt m β ∈ K := hα hαβ
  obtain ⟨i, hi, hmem⟩ := mem_iUnion₂.1 (ht hptK)
  cases i with
  | none => exact hmem ⟨m, rfl⟩
  | some n =>
    rcases hmem with ⟨a, hEq⟩
    injection hEq with hnm _
    subst hnm
    exact hm (by rw [Finset.mem_filterMap]; exact ⟨some n, hi, rfl⟩)

/-- The space is not strongly KC: the `0`-th copy of `ω₁` is countably compact but not closed. -/
theorem not_stronglyKCSpace : ¬ StronglyKCSpace CountableWedgeOmegaOne := by
  intro h
  have hcc : IsCountablyCompact (range (pt 0)) := by
    have h0 : IsCountablyCompact (univ : Set OmegaOne) :=
      OmegaOne.instCountablyCompactSpace.isCountablyCompact_univ
    rw [isCountablyCompact_iff_countable_open_cover] at h0 ⊢
    intro U hUo hU
    obtain ⟨t, ht⟩ := h0 (fun n ↦ pt 0 ⁻¹' U n) (fun n ↦ (hUo n).preimage (continuous_pt 0))
      (fun a _ ↦ by
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hU ⟨a, rfl⟩)
        exact mem_iUnion.2 ⟨n, hn⟩)
    refine ⟨t, ?_⟩
    rintro _ ⟨a, rfl⟩
    obtain ⟨n, hn, hna⟩ := mem_iUnion₂.1 (ht (mem_univ a))
    exact mem_iUnion₂.2 ⟨n, hn, hna⟩
  have hcl : IsClosed (range (pt 0)) := h.out _ hcc
  have ho : IsOpen (range (pt 0))ᶜ := hcl.isOpen_compl
  have hapex : apex ∈ (range (pt 0))ᶜ := by rintro ⟨a, hEq⟩; simp at hEq
  obtain ⟨α, hα⟩ := ho.2 hapex
  obtain ⟨β, hαβ⟩ := exists_gt α
  exact hα 0 β hαβ ⟨β, rfl⟩

/-- The space is not pseudocompact: sending the bottom point of copy `n` to `n` and all other
points to `0` defines an unbounded continuous real function. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace CountableWedgeOmegaOne := by
  intro h
  let f : CountableWedgeOmegaOne → ℝ := fun x ↦
    match x with
    | pt n a => if a = ⊥ then (n : ℝ) else 0
    | apex => 0
  have hf : Continuous f := by
    refine continuous_def.2 fun V hV ↦ ⟨fun n ↦ ?_, fun hapex ↦ ⟨⊥, fun n β hβ ↦ ?_⟩⟩
    · change IsOpen {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V}
      have hbot : IsOpen ({⊥} : Set OmegaOne) := by
        have hEq : ({⊥} : Set OmegaOne) = Iic ⊥ := by ext a; simp
        rw [hEq]; exact OmegaOne.isOpen_Iic ⊥
      have hnbot : IsOpen ({⊥}ᶜ : Set OmegaOne) := isClosed_singleton.isOpen_compl
      by_cases h1 : (n : ℝ) ∈ V <;> by_cases h2 : (0 : ℝ) ∈ V
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = univ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact isOpen_univ
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = {⊥} := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact hbot
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = {⊥}ᶜ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact hnbot
      · have : {a : OmegaOne | (if a = ⊥ then (n : ℝ) else 0) ∈ V} = ∅ := by
          ext a; by_cases ha : a = ⊥ <;> simp [ha, h1, h2]
        rw [this]; exact isOpen_empty
    · have hne : β ≠ ⊥ := ne_of_gt hβ
      simpa [f, hne] using hapex
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range ⟨f, hf⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : (n : ℝ) ≤ M := hM ⟨pt n ⊥, by simp [f]⟩
  linarith

/-- The space does not have countable tightness: `apex` lies in the closure of `{apex}ᶜ` but not
in the closure of any countable subset of `{apex}ᶜ`. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableWedgeOmegaOne := by
  intro h
  have hcl : apex ∈ closure ({apex}ᶜ : Set CountableWedgeOmegaOne) := by
    rw [mem_closure_iff]
    intro W hWo hapex
    obtain ⟨α, hα⟩ := hWo.2 hapex
    obtain ⟨β, hαβ⟩ := exists_gt α
    exact ⟨pt 0 β, hα 0 β hαβ, by simp⟩
  obtain ⟨C, hCsub, hCcnt, hapexC⟩ := h.out _ apex hcl
  let proj : CountableWedgeOmegaOne → OmegaOne
    | pt _ a => a
    | apex => ⊥
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hCcnt.image proj)
  rw [mem_closure_iff] at hapexC
  obtain ⟨y, hyU, hyC⟩ := hapexC (apexNbhd α) (isOpen_apexNbhd α) trivial
  cases y with
  | apex => exact hCsub hyC rfl
  | pt n β =>
    have hle : β ≤ α := hα ⟨pt n β, hyC, rfl⟩
    exact not_le.2 hyU hle

/-- The space is not separable: any countable set is bounded in copy `0`. -/
theorem not_separableSpace : ¬ SeparableSpace CountableWedgeOmegaOne := by
  intro h
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense CountableWedgeOmegaOne
  let S : Set OmegaOne := pt 0 ⁻¹' D
  have hScnt : S.Countable := hDcnt.preimage (fun _ _ hEq ↦ by injection hEq)
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable hScnt
  obtain ⟨β, hαβ⟩ := exists_gt α
  obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty (pt 0 '' Ioi α)
    (isOpen_image_pt 0 isOpen_Ioi) ⟨pt 0 β, ⟨β, hαβ, rfl⟩⟩
  rcases hxU with ⟨γ, hαγ, rfl⟩
  exact not_le.2 hαγ (hα hxD)

end CountableWedgeOmegaOne

end TopologyByExample
