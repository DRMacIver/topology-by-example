/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle09
public import TopologyByExample.Theorems.SetTheoretic.Bundle10

/-!
# `TopologyByExample.Theorems.Polish.Bundle11`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart01
section _Consolidated_001

/-!
# Complete metric biconnected space theorems (part 1)

Consolidated module combining the following components:
- `CompleteBiconnectedCantorCenters`: Actual disjoint dense families of regular Cantor
  coordinates
- `CompleteBiconnectedCantorHomeomorphTools`: Finite clopen splitting for relative Cantor
  homeomorphisms
- `CompleteBiconnectedCantorHomeomorphAtoms`: Splitting matched finite clopen atoms with a
  prescribed compact graph
- `CompleteBiconnectedCantorHomeomorphClopens`: Extending finite clopen correspondences relative
  to a compact matching
- `CompleteBiconnectedCantorHomeomorphState`: Finite relative homeomorphism states and point
  extensions
- `CompleteBiconnectedCantorHomeomorphBackAndForth`: Countable relative back-and-forth for
  Cantor spaces
- `CompleteBiconnectedCantorHomeomorph`: Relative countable-dense homogeneity of Cantor spaces
- `CompleteBiconnectedCantorRelations`: Closed relations and compact countable saturation
- `CompleteBiconnectedCantorFusionTools`: Finite steps for relative Cantor fusion
- `CompleteBiconnectedCantorFusionStep`: A complete finite stage of relative Cantor fusion
- `CompleteBiconnectedCantorFusionLimit`: The limit of relative Cantor fusion

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Actual disjoint dense families of regular Cantor coordinates -/

noncomputable section
open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5CantorCenters

open MillerPlane

/-- A countable forbidden set cannot cover any nonempty open Cantor window. -/
theorem exists_cantor_point_avoiding_countable {F U : Set cantorSet}
    (hF : F.Countable) (hU : IsOpen U) (hUn : U.Nonempty) : ∃ x ∈ U, x ∉ F := by
  by_contra h
  push Not at h
  have hc : U.Countable := hF.mono h
  have hb : #U ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [cardinal_open_cantor hU hUn] at hb
  exact aleph0_lt_continuum.not_ge hb

/-- There are pairwise disjoint dense rows of coordinates with two-sided Cantor accumulation. -/
theorem exists_centerFamily :
    ∃ b : ℕ × ℕ → cantorSet, Function.Injective b ∧
      (∀ row, DenseRange (fun n ↦ b (row, n))) ∧
      ∀ p, b p ∉ exceptionalCoordinates := by
  let : Nonempty cantorSet := ⟨cantorSetHomeomorphNatToBool.symm (fun _ ↦ false)⟩
  obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis cantorSet).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set cantorSet).Nonempty) isOpen_univ
  let : Nonempty (countableBasis cantorSet) := ⟨⟨U, hU⟩⟩
  obtain ⟨basis, hbasis⟩ := exists_surjective_nat (countableBasis cantorSet)
  have step (n : ℕ) (old : ∀ m, m < n → cantorSet) :
      ∃ p ∈ (basis (Nat.unpair n).2).val, p ∉ exceptionalCoordinates ∧
        ∀ m (hm : m < n), p ≠ old m hm := by
    obtain ⟨p, hp, hpF⟩ := exists_cantor_point_avoiding_countable
      (countable_exceptionalCoordinates.union
        (countable_range (fun m : Iio n ↦ old m.val m.property)))
      (isOpen_of_mem_countableBasis (basis (Nat.unpair n).2).property)
      (nonempty_of_mem_countableBasis (basis (Nat.unpair n).2).property)
    refine ⟨p, hp, fun h ↦ hpF (Or.inl h), ?_⟩
    intro m hm he
    exact hpF (Or.inr ⟨⟨m, hm⟩, he.symm⟩)
  let f : ℕ → cantorSet := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have hf (n : ℕ) : f n ∈ (basis (Nat.unpair n).2).val ∧
      f n ∉ exceptionalCoordinates ∧ ∀ m < n, f n ≠ f m := by
    have he : f n = (step n (fun m _ ↦ f m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ f m)).choose_spec
  have hfi : Function.Injective f := by
    intro m n he
    rcases lt_trichotomy m n with hlt | heq | hlt
    · exact ((hf n).2.2 m hlt he.symm).elim
    · exact heq
    · exact ((hf m).2.2 n hlt he).elim
  let b (p : ℕ × ℕ) := f (Nat.pair p.1 p.2)
  refine ⟨b, ?_, ?_, fun p ↦ (hf _).2.1⟩
  · intro p q he
    have hpq := congrArg Nat.unpair (hfi he)
    simpa using hpq
  · intro row
    apply (isBasis_countableBasis cantorSet).dense_iff.mpr
    intro V hV _
    obtain ⟨n, hn⟩ := hbasis ⟨V, hV⟩
    refine ⟨b (row, n), ?_, mem_range_self n⟩
    simpa [b, hn] using (hf (Nat.pair row n)).1

/-- The chosen two-dimensional family of strip coordinates. -/
def centerFamily : ℕ × ℕ → cantorSet := exists_centerFamily.choose

/-- No two entries of the coordinate family coincide. -/
theorem centerFamily_injective : Function.Injective centerFamily :=
  exists_centerFamily.choose_spec.1

/-- Every row of the chosen family is dense in the Cantor set. -/
theorem centerFamily_dense_row (row : ℕ) : DenseRange (fun n ↦ centerFamily (row, n)) :=
  exists_centerFamily.choose_spec.2.1 row

/-- Every chosen coordinate accumulates from both sides within Cantor space. -/
theorem centerFamily_regular (p : ℕ × ℕ) : centerFamily p ∉ exceptionalCoordinates :=
  exists_centerFamily.choose_spec.2.2 p

/-- A bijective enumeration of rational row heights as real numbers. -/
def rowHeight (n : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm n : ℚ)

/-- The rational row heights are distinct. -/
theorem rowHeight_injective : Function.Injective rowHeight :=
  Rat.cast_injective.comp (Denumerable.eqv ℚ).symm.injective

/-- The chosen heights enumerate exactly the rational points of the real line. -/
theorem range_rowHeight : range rowHeight = range ((↑) : ℚ → ℝ) := by
  ext x
  constructor
  · rintro ⟨n, rfl⟩
    exact ⟨(Denumerable.eqv ℚ).symm n, rfl⟩
  · rintro ⟨q, rfl⟩
    exact ⟨Denumerable.eqv ℚ q, by simp [rowHeight]⟩

/-- The row heights are dense in the real line. -/
theorem rowHeight_dense : DenseRange rowHeight := by
  change Dense (range rowHeight)
  rw [range_rowHeight]
  exact Rat.denseRange_cast

end TopologyByExample.Conj5CantorCenters
end

/-! ## Finite clopen splitting for relative Cantor homeomorphisms -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- A compact set can be enclosed in a clopen set avoiding a disjoint closed set. -/
theorem exists_clopen_superset_avoiding {L N : Set X} (hL : IsCompact L)
    (hN : IsClosed N) (hLN : Disjoint L N) :
    ∃ V : Clopens X, L ⊆ V ∧ Disjoint (V : Set X) N := by
  classical
  have hp (x : L) : ∃ V : Clopens X, x.val ∈ V ∧ (V : Set X) ⊆ Nᶜ := by
    obtain ⟨V, hV, hxV, hVN⟩ := exists_isClopen_mem_of_isOpen hN.isOpen_compl
      (disjoint_left.mp hLN x.property)
    exact ⟨⟨V, hV⟩, hxV, hVN⟩
  choose V hxV hVN using hp
  obtain ⟨A, hA⟩ := hL.elim_finite_subcover (fun x : L ↦ (V x : Set X))
    (fun x ↦ (V x).isOpen) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  let W : Set X := ⋃ x ∈ A, (V x : Set X)
  have hW : IsClopen W := isClopen_biUnion_finset fun x _ ↦ (V x).isClopen
  refine ⟨⟨W, hW⟩, hA, disjoint_left.mpr ?_⟩
  intro x hx hxN
  obtain ⟨a, _, hxa⟩ := mem_iUnion₂.mp hx
  exact hVN a hxa hxN

omit [ZeroDimensionalSpace X] in
/-- A nonempty open set in a perfect space has two distinct points. -/
theorem exists_two_points_open [PerfectSpace X] {U : Set X}
    (hU : IsOpen U) (hUn : U.Nonempty) :
    ∃ a ∈ U, ∃ b ∈ U, a ≠ b := by
  obtain ⟨a, ha⟩ := hUn
  obtain ⟨b, hb, hba⟩ := (preperfect_iff_nhds.mp (PerfectSpace.univ_preperfect (α := X)))
    a (mem_univ a) U (hU.mem_nhds ha)
  exact ⟨a, ha, b, hb.1, hba.symm⟩

/-- Prescriptions inside a thin closed set extend to a nontrivial split of a clopen atom. -/
theorem exists_clopen_split [T2Space X] [PerfectSpace X]
    {C : Clopens X} {F L N : Set X} (hCn : (C : Set X).Nonempty)
    (hFc : IsClosed F) (hF : IsNowhereDense F)
    (hLc : IsCompact L) (hNc : IsCompact N) (hLC : L ⊆ C)
    (hLF : L ⊆ F) (hNF : N ⊆ F) (hLN : Disjoint L N) :
    ∃ V : Clopens X, (V : Set X) ⊆ C ∧ L ⊆ V ∧ Disjoint (V : Set X) N ∧
      (V : Set X).Nonempty ∧ ((C : Set X) ∩ (V : Set X)ᶜ).Nonempty := by
  have hd : Dense Fᶜ := (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hF⟩).2
  have hne : ((C : Set X) ∩ Fᶜ).Nonempty := hd.inter_open_nonempty C C.isOpen hCn
  obtain ⟨a, ha, b, hb, hab⟩ := exists_two_points_open (C.isOpen.inter hFc.isOpen_compl) hne
  have hdis : Disjoint (L ∪ {a}) (N ∪ {b}) := by
    refine disjoint_left.mpr ?_
    rintro x (hx | hx) (hy | hy)
    · exact disjoint_left.mp hLN hx hy
    · exact hb.2 (mem_singleton_iff.mp hy ▸ hLF hx)
    · exact ha.2 (mem_singleton_iff.mp hx ▸ hNF hy)
    · exact hab ((mem_singleton_iff.mp hx).symm.trans (mem_singleton_iff.mp hy))
  obtain ⟨V, hLV, hVN⟩ := exists_clopen_superset_avoiding
    (hLc.union isCompact_singleton) (hNc.isClosed.union isClosed_singleton) hdis
  refine ⟨V ⊓ C, inter_subset_right, ?_, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨hLV (Or.inl hx), hLC hx⟩
  · exact hVN.mono inter_subset_left subset_union_left
  · exact ⟨a, hLV (Or.inr rfl), ha.1⟩
  · refine ⟨b, hb.1, ?_⟩
    intro hbV
    exact disjoint_left.mp hVN hbV.1 (Or.inr rfl)

omit [ZeroDimensionalSpace X] in
/-- A signature fibre of a finite clopen family is itself clopen. -/
theorem isClopen_fibre_finite {ι : Type*} [Finite ι] (A : ι → Clopens X) (t : ι → Bool) :
    IsClopen (ClopenPatterns.fibre A t) := by
  rw [ClopenPatterns.fibre_eq_iInter]
  exact isClopen_iInter_of_finite fun i ↦ (ClopenPatterns.literal A (i, t i)).isClopen

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Splitting matched finite clopen atoms with a prescribed compact graph -/

noncomputable section
open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y] [Finite ι]

omit [T2Space Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] [Finite ι] in
/-- Matched compact clopen families have exactly the same inhabited complete atoms. -/
theorem fibre_nonempty_iff {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) (t : ι → Bool) :
    (fibre A t).Nonempty ↔ (fibre B t).Nonempty := by
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy⟩ := h.exists_signature x
    exact ⟨y, hy.trans hx⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, hx⟩ := h.symm.exists_signature y
    exact ⟨x, hx.trans hy⟩

/-- One atom can be split while respecting a compact prescribed partial matching. -/
theorem exists_atom_split {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {K : Set (X × Y)} (hKc : IsCompact K)
    (hKi : Set.InjOn Prod.snd K) (hKn : IsNowhereDense (Prod.snd '' K))
    (hKs : ∀ p ∈ K, signature A p.1 = signature B p.2)
    (U : Clopens X) (t : ι → Bool) :
    ∃ V : Clopens Y, (V : Set Y) ⊆ fibre B t ∧
      ((V : Set Y).Nonempty ↔ (fibre A t ∩ (U : Set X)).Nonempty) ∧
      ((fibre B t ∩ (V : Set Y)ᶜ).Nonempty ↔ (fibre A t ∩ (U : Set X)ᶜ).Nonempty) ∧
      ∀ p ∈ K, signature A p.1 = t → (p.1 ∈ U ↔ p.2 ∈ V) := by
  classical
  have hAC := isClopen_fibre_finite A t
  have hBC := isClopen_fibre_finite B t
  by_cases hp : (fibre A t ∩ (U : Set X)).Nonempty
  swap
  · refine ⟨⊥, empty_subset _, ?_, ?_, ?_⟩
    · simpa using hp
    · constructor
      · intro hn
        obtain ⟨x, hx⟩ := (fibre_nonempty_iff h t).mpr (by simpa using hn)
        exact ⟨x, hx, fun hxU ↦ hp ⟨x, hx, hxU⟩⟩
      · rintro ⟨x, hx, _⟩
        simpa using (fibre_nonempty_iff h t).mp ⟨x, hx⟩
    · intro p hpK hpt
      constructor
      · intro hpU
        exact (hp ⟨p.1, hpt, hpU⟩).elim
      · exact False.elim
  by_cases hn : (fibre A t ∩ (U : Set X)ᶜ).Nonempty
  swap
  · refine ⟨⟨fibre B t, hBC⟩, subset_rfl, ?_, ?_, ?_⟩
    · exact iff_of_true ((fibre_nonempty_iff h t).mp (hp.mono inter_subset_left)) hp
    · simpa using hn
    · intro p hpK hpt
      refine ⟨fun _ ↦ (hKs p hpK).symm.trans hpt, fun _ ↦ ?_⟩
      by_contra hpU
      exact hn ⟨p.1, hpt, hpU⟩
  let L := Prod.snd '' (K ∩ Prod.fst ⁻¹' (fibre A t ∩ (U : Set X)))
  let N := Prod.snd '' (K ∩ Prod.fst ⁻¹' (fibre A t ∩ (U : Set X)ᶜ))
  have hLc : IsCompact L := (hKc.inter_right
    ((hAC.inter U.isClopen).isClosed.preimage continuous_fst)).image continuous_snd
  have hNc : IsCompact N := (hKc.inter_right
    ((hAC.inter U.isClopen.compl).isClosed.preimage continuous_fst)).image continuous_snd
  have hLF : L ⊆ Prod.snd '' K := image_mono inter_subset_left
  have hNF : N ⊆ Prod.snd '' K := image_mono inter_subset_left
  have hLC : L ⊆ fibre B t := by
    rintro y ⟨p, ⟨hpK, hpt, _⟩, rfl⟩
    exact (hKs p hpK).symm.trans hpt
  have hLN : Disjoint L N := by
    refine disjoint_left.mpr ?_
    rintro y ⟨p, ⟨hpK, _, hpU⟩, hpy⟩ ⟨q, ⟨hqK, _, hqU⟩, hqy⟩
    have hpq := hKi hpK hqK (hpy.trans hqy.symm)
    exact hqU (hpq ▸ hpU)
  obtain ⟨V, hVB, hLV, hVN, hVn, hBVn⟩ := exists_clopen_split
    (C := ⟨fibre B t, hBC⟩) ((fibre_nonempty_iff h t).mp (hp.mono inter_subset_left))
    (hKc.image continuous_snd).isClosed hKn hLc hNc hLC hLF hNF hLN
  refine ⟨V, hVB, iff_of_true hVn hp, iff_of_true hBVn hn, ?_⟩
  intro p hpK hpt
  constructor
  · intro hpU
    exact hLV ⟨p, ⟨hpK, hpt, hpU⟩, rfl⟩
  · intro hpV
    by_contra hpU
    exact disjoint_left.mp hVN hpV ⟨p, ⟨hpK, hpt, hpU⟩, rfl⟩

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Extending finite clopen correspondences relative to a compact matching -/

noncomputable section
open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y]

/-- A prescribed clopen cut extends a finite pattern equivalence and its compact partial map. -/
theorem exists_matching_clopen_relative [Finite ι]
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {K : Set (X × Y)} (hKc : IsCompact K) (hKi : Set.InjOn Prod.snd K)
    (hKn : IsNowhereDense (Prod.snd '' K))
    (hKs : ∀ p ∈ K, signature A p.1 = signature B p.2) (U : Clopens X) :
    ∃ V : Clopens Y,
      (∀ s : Finset (ι × Bool),
        ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
        ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)) ∧
      ∀ p ∈ K, p.1 ∈ U ↔ p.2 ∈ V := by
  classical
  choose V hVB hVp hVn hVK using exists_atom_split h hKc hKi hKn hKs U
  let W : Clopens Y := ⟨⋃ t, (V t : Set Y), isClopen_iUnion_of_finite fun t ↦ (V t).isClopen⟩
  have hWV (y : Y) : y ∈ W ↔ y ∈ V (signature B y) := by
    constructor
    · intro hy
      obtain ⟨t, ht⟩ := mem_iUnion.mp hy
      have he : signature B y = t := hVB t ht
      exact he.symm ▸ ht
    · intro hy
      exact mem_iUnion.mpr ⟨signature B y, hy⟩
  refine ⟨W, ?_, ?_⟩
  · intro s
    constructor
    · constructor
      · rintro ⟨x, hx, hxU⟩
        obtain ⟨y, hy⟩ := (hVp (signature A x)).mpr ⟨x, rfl, hxU⟩
        have hsig : signature A x = signature B y := (hVB _ hy).symm
        exact ⟨y, (mem_cell_of_signature_eq hsig s).mp hx,
          mem_iUnion.mpr ⟨signature A x, hy⟩⟩
      · rintro ⟨y, hy, hyW⟩
        obtain ⟨x, hxt, hxU⟩ := (hVp (signature B y)).mp ⟨y, (hWV y).mp hyW⟩
        exact ⟨x, (mem_cell_of_signature_eq hxt s).mpr hy, hxU⟩
    · constructor
      · rintro ⟨x, hx, hxU⟩
        obtain ⟨y, hyt, hyV⟩ := (hVn (signature A x)).mpr ⟨x, rfl, hxU⟩
        refine ⟨y, (mem_cell_of_signature_eq hyt.symm s).mp hx, ?_⟩
        intro hyW
        exact hyV (hyt ▸ (hWV y).mp hyW)
      · rintro ⟨y, hy, hyW⟩
        have hyV : y ∉ V (signature B y) := fun h ↦ hyW ((hWV y).mpr h)
        obtain ⟨x, hxt, hxU⟩ := (hVn (signature B y)).mp ⟨y, rfl, hyV⟩
        exact ⟨x, (mem_cell_of_signature_eq hxt s).mpr hy, hxU⟩
  · intro p hp
    rw [hWV, ← hKs p hp]
    exact hVK (signature A p.1) p hp rfl

/-- Every paired clopen agrees at every pair of a prescribed partial matching. -/
def Respects (R : Set (Clopens X × Clopens Y)) (K : Set (X × Y)) : Prop :=
  ∀ C ∈ R, ∀ p ∈ K, p.1 ∈ C.1 ↔ p.2 ∈ C.2

omit [CompactSpace X] [CompactSpace Y] [T2Space Y]
  [ZeroDimensionalSpace Y] [PerfectSpace Y] in
/-- Agreement on paired clopens gives agreement on their complete signatures. -/
theorem Respects.signature {R : Set (Clopens X × Clopens Y)} {K : Set (X × Y)}
    (h : Respects R K) {p : X × Y} (hp : p ∈ K) :
    signature (fun i : R ↦ i.val.1) p.1 = signature (fun i : R ↦ i.val.2) p.2 := by
  classical
  funext i
  exact decide_eq_decide.mpr (h i.val i.property p hp)

/-- A finite clopen correspondence extends on the left while retaining its compact partial map. -/
theorem extend_left_relative {R : Set (Clopens X × Clopens Y)}
    (hR : Corresponds R) (hRf : R.Finite) {K : Set (X × Y)}
    (hKc : IsCompact K) (hKi : Set.InjOn Prod.snd K)
    (hKn : IsNowhereDense (Prod.snd '' K)) (hRK : Respects R K) (U : Clopens X) :
    ∃ V : Clopens Y, Corresponds (insert (U, V) R) ∧ Respects (insert (U, V) R) K := by
  let : Finite R := hRf.to_subtype
  obtain ⟨V, hV, hVK⟩ := exists_matching_clopen_relative hR.samePatterns hKc hKi hKn
    (fun _ hp ↦ hRK.signature hp) U
  refine ⟨V, hR.insert_of_matching hV, ?_⟩
  intro C hC p hp
  rcases mem_insert_iff.mp hC with rfl | hC
  · exact hVK p hp
  · exact hRK C hC p hp

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Finite relative homeomorphism states and point extensions -/

noncomputable section
open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact partial point matching together with a finite compatible clopen correspondence. -/
structure MatchingState (D : Set X) (E : Set Y) where
  /-- The compact graph of the partial matching. -/
  graph : Set (X × Y)
  /-- The graph is compact. -/
  compact_graph : IsCompact graph
  /-- No source point is assigned two values. -/
  fst_inj : Set.InjOn Prod.fst graph
  /-- No target point is assigned two antecedents. -/
  snd_inj : Set.InjOn Prod.snd graph
  /-- The prescribed source set is nowhere dense. -/
  fst_thin : IsNowhereDense (Prod.fst '' graph)
  /-- The prescribed target set is nowhere dense. -/
  snd_thin : IsNowhereDense (Prod.snd '' graph)
  /-- Membership of the prescribed dense sets agrees on the graph. -/
  dense_agree : ∀ p ∈ graph, p.1 ∈ D ↔ p.2 ∈ E
  /-- The paired clopens. -/
  pairs : Set (Clopens X × Clopens Y)
  /-- Only finitely many pairs have been chosen. -/
  finite_pairs : pairs.Finite
  /-- Every finite Boolean pattern is preserved. -/
  corresponds : Corresponds pairs
  /-- The clopens agree at every prescribed point pair. -/
  respects : Respects pairs graph

namespace MatchingState

variable {D : Set X} {E : Set Y}

/-- Reverse a matching state and its two clopen families. -/
def swap (s : MatchingState D E) : MatchingState E D where
  graph := Prod.swap '' s.graph
  compact_graph := s.compact_graph.image continuous_swap
  fst_inj := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    exact congrArg Prod.swap (s.snd_inj hp hq hpq)
  snd_inj := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    exact congrArg Prod.swap (s.fst_inj hp hq hpq)
  fst_thin := by simpa [image_image, Function.comp_def] using s.snd_thin
  snd_thin := by simpa [image_image, Function.comp_def] using s.fst_thin
  dense_agree := by
    rintro _ ⟨p, hp, rfl⟩
    exact (s.dense_agree p hp).symm
  pairs := Prod.swap '' s.pairs
  finite_pairs := s.finite_pairs.image _
  corresponds := s.corresponds.swap
  respects := by
    rintro _ ⟨C, hC, rfl⟩ _ ⟨p, hp, rfl⟩
    exact (s.respects C hC p hp).symm

variable [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]

omit [T2Space X] [ZeroDimensionalSpace X] [PerfectSpace X] in
/-- Add a prescribed source clopen without changing the point matching. -/
theorem extend_left_clopen (s : MatchingState D E) (U : Clopens X) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ t.graph = s.graph ∧
      ∃ V, (U, V) ∈ t.pairs := by
  obtain ⟨V, hV, hVK⟩ := extend_left_relative s.corresponds s.finite_pairs
    s.compact_graph s.snd_inj s.snd_thin s.respects U
  let t : MatchingState D E := { s with
    pairs := insert (U, V) s.pairs
    finite_pairs := s.finite_pairs.insert _
    corresponds := hV
    respects := hVK }
  exact ⟨t, subset_insert _ _, rfl, V, mem_insert _ _⟩

omit [T2Space Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] in
/-- Add a prescribed target clopen without changing the point matching. -/
theorem extend_right_clopen (s : MatchingState D E) (V : Clopens Y) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ t.graph = s.graph ∧
      ∃ U, (U, V) ∈ t.pairs := by
  obtain ⟨t, ht, hgraph, U, hU⟩ := s.swap.extend_left_clopen V
  refine ⟨t.swap, ?_, ?_, U, ?_⟩
  · intro C hC
    exact ⟨C.swap, ht ⟨C, hC, rfl⟩, Prod.swap_swap C⟩
  · change Prod.swap '' t.graph = s.graph
    rw [hgraph]
    simp [swap, image_image]
  · exact ⟨(V, U), hU, rfl⟩

omit [CompactSpace X] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] in
/-- Add a source dense-set point, choosing its partner in the correct unused target atom. -/
theorem extend_left_point (hE : Dense E) (s : MatchingState D E) {x : X} (hx : x ∈ D) :
    ∃ t : MatchingState D E, t.pairs = s.pairs ∧ s.graph ⊆ t.graph ∧
      x ∈ Prod.fst '' t.graph := by
  classical
  by_cases hxK : x ∈ Prod.fst '' s.graph
  · exact ⟨s, rfl, subset_rfl, hxK⟩
  let : Finite s.pairs := s.finite_pairs.to_subtype
  let A (i : s.pairs) := i.val.1
  let B (i : s.pairs) := i.val.2
  let H := fibre B (signature A x)
  have hHo : IsOpen H := (isClopen_fibre_finite B (signature A x)).isOpen
  have hHn : H.Nonempty := s.corresponds.samePatterns.exists_signature x
  have hFc := (s.compact_graph.image continuous_snd).isClosed
  have hd := (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, s.snd_thin⟩).2
  have hne := hd.inter_open_nonempty H hHo hHn
  obtain ⟨y, hyE, hyH, hyK⟩ := hE.exists_mem_open (hHo.inter hFc.isOpen_compl) hne
  have hnot : (x, y) ∉ s.graph := fun h ↦ hxK ⟨(x, y), h, rfl⟩
  have hxThin : IsNowhereDense ({x} : Set X) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton x⟩).2
  have hyThin : IsNowhereDense ({y} : Set Y) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton y⟩).2
  have hres : Respects s.pairs (insert (x, y) s.graph) := by
    intro C hC p hp
    rcases mem_insert_iff.mp hp with rfl | hp
    · exact decide_eq_decide.mp (congrFun hyH.symm ⟨C, hC⟩)
    · exact s.respects C hC p hp
  let t : MatchingState D E := {
    graph := insert (x, y) s.graph
    compact_graph := s.compact_graph.insert _
    fst_inj := (injOn_insert hnot).mpr ⟨s.fst_inj, hxK⟩
    snd_inj := (injOn_insert hnot).mpr ⟨s.snd_inj, hyK⟩
    fst_thin := by simpa [image_insert_eq, union_singleton] using s.fst_thin.union hxThin
    snd_thin := by simpa [image_insert_eq, union_singleton] using s.snd_thin.union hyThin
    dense_agree := by
      intro p hp
      rcases mem_insert_iff.mp hp with rfl | hp
      · exact iff_of_true hx hyE
      · exact s.dense_agree p hp
    pairs := s.pairs
    finite_pairs := s.finite_pairs
    corresponds := s.corresponds
    respects := hres }
  exact ⟨t, rfl, subset_insert _ _, (x, y), mem_insert _ _, rfl⟩

omit [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] in
/-- Add a target dense-set point using the reversed construction. -/
theorem extend_right_point (hD : Dense D) (s : MatchingState D E) {y : Y} (hy : y ∈ E) :
    ∃ t : MatchingState D E, t.pairs = s.pairs ∧ s.graph ⊆ t.graph ∧
      y ∈ Prod.snd '' t.graph := by
  obtain ⟨t, ht, hgraph, p, hp, hpy⟩ := s.swap.extend_left_point hD hy
  refine ⟨t.swap, ?_, ?_, p.swap, ⟨p, hp, rfl⟩, hpy⟩
  · change Prod.swap '' t.pairs = s.pairs
    rw [ht]
    simp [swap, image_image]
  · intro p hp
    exact ⟨p.swap, hgraph ⟨p, hp, rfl⟩, Prod.swap_swap p⟩

end MatchingState
end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Countable relative back-and-forth for Cantor spaces -/

noncomputable section
open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]

namespace MatchingState

/-- One stage satisfies one clopen and one dense-set-point requirement on each side. -/
theorem exists_extend {D : Set X} {E : Set Y} (hD : Dense D) (hE : Dense E)
    (s : MatchingState D E) (U : Clopens X) (V : Clopens Y)
    {x : X} (hx : x ∈ D) {y : Y} (hy : y ∈ E) :
    ∃ t : MatchingState D E, s.pairs ⊆ t.pairs ∧ s.graph ⊆ t.graph ∧
      (∃ W, (U, W) ∈ t.pairs) ∧ (∃ W, (W, V) ∈ t.pairs) ∧
      x ∈ Prod.fst '' t.graph ∧ y ∈ Prod.snd '' t.graph := by
  obtain ⟨a, hsa, hag, Wa, hWa⟩ := s.extend_left_clopen U
  obtain ⟨b, hab, hbg, Wb, hWb⟩ := a.extend_right_clopen V
  obtain ⟨c, hcp, hbc, hxc⟩ := b.extend_left_point hE hx
  obtain ⟨d, hdp, hcd, hyd⟩ := c.extend_right_point hD hy
  refine ⟨d, ?_, ?_, ?_, ?_, image_mono hcd hxc, hyd⟩
  · rw [hdp, hcp]
    exact hsa.trans hab
  · rw [← hag, ← hbg]
    exact hbc.trans hcd
  · refine ⟨Wa, ?_⟩
    rw [hdp, hcp]
    exact hab hWa
  · exact ⟨Wb, by simpa [hdp, hcp] using hWb⟩

end MatchingState

/-- Extend a compact partial matching to a homeomorphism matching the countable dense sets. -/
theorem exists_homeomorph_of_matchingState [Nonempty X] [Nonempty Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    {D : Set X} {E : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable) (initial : MatchingState D E) :
    ∃ e : X ≃ₜ Y, (∀ p ∈ initial.graph, e p.1 = p.2) ∧ e '' D = E := by
  classical
  let : Countable (Clopens X) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let : Countable (Clopens Y) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let : Countable D := hDc.to_subtype
  let : Countable E := hEc.to_subtype
  let : Nonempty D := hD.nonempty.to_subtype
  let : Nonempty E := hE.nonempty.to_subtype
  obtain ⟨U, hU⟩ := exists_surjective_nat (Clopens X)
  obtain ⟨V, hV⟩ := exists_surjective_nat (Clopens Y)
  obtain ⟨d, hd⟩ := exists_surjective_nat D
  obtain ⟨e, he⟩ := exists_surjective_nat E
  have hex (n : ℕ) (s : MatchingState D E) :=
    s.exists_extend hD hE (U n) (V n) (d n).property (e n).property
  let next (n : ℕ) (s : MatchingState D E) := (hex n s).choose
  let s : ℕ → MatchingState D E := Nat.rec initial next
  have hs (n : ℕ) := (hex n (s n)).choose_spec
  have hpmono : Monotone (fun n ↦ (s n).pairs) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).1
  have hgmono : Monotone (fun n ↦ (s n).graph) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).2.1
  let R : Set (Clopens X × Clopens Y) := ⋃ n, (s n).pairs
  have hR : Corresponds R := Corresponds.iUnion (fun n ↦ (s n).corresponds) hpmono.directed_le
  let A (i : R) := i.val.1
  let B (i : R) := i.val.2
  have hA : Function.Surjective A := by
    intro C
    obtain ⟨n, rfl⟩ := hU C
    obtain ⟨W, hW⟩ := (hs n).2.2.1
    exact ⟨⟨(U n, W), mem_iUnion.mpr ⟨n + 1, hW⟩⟩, rfl⟩
  have hB : Function.Surjective B := by
    intro C
    obtain ⟨n, rfl⟩ := hV C
    obtain ⟨W, hW⟩ := (hs n).2.2.2.1
    exact ⟨⟨(W, V n), mem_iUnion.mpr ⟨n + 1, hW⟩⟩, rfl⟩
  obtain ⟨f, hf⟩ := hR.samePatterns.exists_homeomorph_signature hA hB
  have hpins (n : ℕ) (p : X × Y) (hp : p ∈ (s n).graph) : f p.1 = p.2 := by
    apply signature_injective hB
    rw [hf]
    funext i
    obtain ⟨m, hm⟩ := mem_iUnion.mp i.property
    exact decide_eq_decide.mpr ((s (max n m)).respects i.val
      (hpmono (le_max_right n m) hm) p (hgmono (le_max_left n m) hp))
  refine ⟨f, hpins 0, ?_⟩
  apply Subset.antisymm
  · rintro z ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hd ⟨x, hx⟩
    have hxn := (hs n).2.2.2.2.1
    obtain ⟨p, hp, hpx⟩ := hxn
    have hpx' : p.1 = x := hpx.trans (congrArg Subtype.val hn)
    have hpy : p.2 ∈ E := ((s (n + 1)).dense_agree p hp).mp (hpx' ▸ hx)
    simpa [← hpx', hpins (n + 1) p hp] using hpy
  · intro y hy
    obtain ⟨n, hn⟩ := he ⟨y, hy⟩
    obtain ⟨p, hp, hpy⟩ := (hs n).2.2.2.2.2
    have hpy' : p.2 = y := hpy.trans (congrArg Subtype.val hn)
    have hpx : p.1 ∈ D := ((s (n + 1)).dense_agree p hp).mpr (hpy' ▸ hy)
    exact ⟨p.1, hpx, (hpins (n + 1) p hp).trans hpy'⟩

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Relative countable-dense homogeneity of Cantor spaces -/

noncomputable section
open Set Topology TopologicalSpace
open TopologyByExample.ClopenPatterns

namespace TopologyByExample.Conj5CantorHomeomorph

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
  [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [PerfectSpace X] [PerfectSpace Y]
  [Nonempty X] [Nonempty Y] [SecondCountableTopology X] [SecondCountableTopology Y]

/-- Extend a closed nowhere-dense homeomorphism while matching the two countable dense subsets. -/
theorem exists_relative_homeomorph {D : Set X} {E : Set Y}
    (hD : Dense D) (hDc : D.Countable) (hE : Dense E) (hEc : E.Countable)
    {A : Set X} {B : Set Y} (hAc : IsClosed A)
    (hA : IsNowhereDense A) (hB : IsNowhereDense B)
    (h0 : A ≃ₜ B) (h0D : ∀ a : A, a.val ∈ D ↔ (h0 a).val ∈ E) :
    ∃ e : X ≃ₜ Y, (∀ a : A, e a.val = (h0 a).val) ∧ e '' D = E := by
  let : CompactSpace A := isCompact_iff_compactSpace.mp hAc.isCompact
  let g (a : A) : X × Y := (a.val, (h0 a).val)
  let K := range g
  have hKc : IsCompact K := isCompact_range
    (continuous_subtypeVal.prodMk (continuous_subtypeVal.comp h0.continuous))
  have hfst : Prod.fst '' K = A := by
    ext x
    constructor
    · rintro ⟨p, ⟨a, rfl⟩, rfl⟩
      exact a.property
    · intro hx
      exact ⟨g ⟨x, hx⟩, mem_range_self _, rfl⟩
  have hsnd : Prod.snd '' K = B := by
    ext y
    constructor
    · rintro ⟨p, ⟨a, rfl⟩, rfl⟩
      exact (h0 a).property
    · intro hy
      obtain ⟨a, ha⟩ := h0.surjective ⟨y, hy⟩
      exact ⟨g a, mem_range_self _, congrArg Subtype.val ha⟩
  let initial : MatchingState D E := {
    graph := K
    compact_graph := hKc
    fst_inj := by
      rintro p ⟨a, rfl⟩ q ⟨b, rfl⟩ hab
      exact congrArg g (Subtype.ext hab)
    snd_inj := by
      rintro p ⟨a, rfl⟩ q ⟨b, rfl⟩ hab
      exact congrArg g (h0.injective (Subtype.ext hab))
    fst_thin := hfst.symm ▸ hA
    snd_thin := hsnd.symm ▸ hB
    dense_agree := by
      rintro p ⟨a, rfl⟩
      exact h0D a
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, he, hDE⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, fun a ↦ he (g a) (mem_range_self a), hDE⟩

/-- A homeomorphism between Cantor spaces can match prescribed countable dense sets. -/
theorem exists_homeomorph_dense {D : Set X} {E : Set Y}
    (hD : Dense D) (hDc : D.Countable) (hE : Dense E) (hEc : E.Countable) :
    ∃ e : X ≃ₜ Y, e '' D = E := by
  let initial : MatchingState D E := {
    graph := ∅
    compact_graph := isCompact_empty
    fst_inj := by simp
    snd_inj := by simp
    fst_thin := by simp
    snd_thin := by simp
    dense_agree := fun _ h ↦ h.elim
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, _, h⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, h⟩

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Closed relations and compact countable saturation -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Cantor

variable {X : Type*}

/-- The image of a set under a relation. -/
def relationImage (R : Set (X × X)) (S : Set X) : Set X :=
  {y | ∃ x ∈ S, (x, y) ∈ R}

/-- A relational image is the union of the sections at its points. -/
theorem relationImage_eq_biUnion (R : Set (X × X)) (S : Set X) :
    relationImage R S = ⋃ x ∈ S, {y | (x, y) ∈ R} := by
  ext y
  simp [relationImage]

/-- Relational images are monotone in the input set. -/
theorem relationImage_mono (R : Set (X × X)) {S T : Set X} (hST : S ⊆ T) :
    relationImage R S ⊆ relationImage R T := by
  rintro y ⟨x, hx, hxy⟩
  exact ⟨x, hST hx, hxy⟩

variable [TopologicalSpace X]

/-- The image of a compact set under a closed relation on a compact space is compact. -/
theorem isCompact_relationImage [CompactSpace X] {R : Set (X × X)} (hR : IsClosed R)
    {S : Set X} (hS : IsCompact S) : IsCompact (relationImage R S) := by
  have he : relationImage R S = Prod.snd '' ((S ×ˢ univ) ∩ R) := by
    ext y
    constructor
    · rintro ⟨x, hx, hxy⟩
      exact ⟨(x, y), ⟨⟨hx, trivial⟩, hxy⟩, rfl⟩
    · rintro ⟨⟨x, z⟩, ⟨⟨hx, _⟩, hxz⟩, rfl⟩
      exact ⟨x, hx, hxz⟩
  rw [he]
  exact ((hS.prod isCompact_univ).inter_right hR).image continuous_snd

/-- Countably many nowhere-dense sections have meager relational image. -/
theorem isMeagre_relationImage_of_countable {R : Set (X × X)}
    (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R}) {S : Set X} (hS : S.Countable) :
    IsMeagre (relationImage R S) := by
  rw [relationImage_eq_biUnion]
  exact isMeagre_biUnion hS fun x _ ↦ (hR x).isMeagre

/-- A compact countable set has nowhere-dense image under a closed relation with thin sections. -/
theorem isNowhereDense_relationImage_of_countable [CompactSpace X] [T2Space X]
    {R : Set (X × X)} (hRc : IsClosed R) (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R})
    {S : Set X} (hSc : IsCompact S) (hS : S.Countable) :
    IsNowhereDense (relationImage R S) := by
  apply (isCompact_relationImage hRc hSc).isClosed.isNowhereDense_iff.mpr
  exact interior_eq_empty_iff_dense_compl.mpr
    (dense_of_mem_residual (isMeagre_relationImage_of_countable hR hS))

/-- A closed relation missing the square of a compact set misses a neighborhood square. -/
theorem exists_open_square_avoiding {Q : Set (X × X)} (hQ : IsClosed Q)
    {S : Set X} (hS : IsCompact S) (hSQ : Disjoint (S ×ˢ S) Q) :
    ∃ V : Set X, IsOpen V ∧ S ⊆ V ∧ Disjoint (V ×ˢ V) Q := by
  obtain ⟨U, V, hU, hV, hSU, hSV, hUV⟩ := generalized_tube_lemma hS hS
    hQ.isOpen_compl (disjoint_left.mp hSQ)
  refine ⟨U ∩ V, hU.inter hV, subset_inter hSU hSV, disjoint_left.mpr ?_⟩
  intro p hp hpQ
  exact hUV ⟨hp.1.1, hp.2.2⟩ hpQ

/-- Two points are related when they lie in one component of the specified closed set. -/
def componentRelation (F : Set X) : Set (X × X) :=
  {p | p.2 ∈ connectedComponentIn F p.1}

/-- The component relation of a compact closed set is closed in the ambient square. -/
theorem isClosed_componentRelation [CompactSpace X] [T2Space X]
    {F : Set X} (hF : IsClosed F) : IsClosed (componentRelation F) := by
  let : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let Q : Set (F × F) :=
    {p | ConnectedComponents.mk p.1 = ConnectedComponents.mk p.2}
  have hQ : IsClosed Q := isClosed_eq
    (ConnectedComponents.continuous_coe.comp continuous_fst)
    (ConnectedComponents.continuous_coe.comp continuous_snd)
  have he : componentRelation F = (fun p : F × F ↦ ((p.1 : X), (p.2 : X))) '' Q := by
    ext p
    constructor
    · intro hp
      have hx : p.1 ∈ F := by
        by_contra hx
        simp [componentRelation, connectedComponentIn_eq_empty hx] at hp
      have hy : p.2 ∈ F := connectedComponentIn_subset F p.1 hp
      refine ⟨(⟨p.1, hx⟩, ⟨p.2, hy⟩), ?_, rfl⟩
      apply ConnectedComponents.coe_eq_coe'.mpr
      have hp' : (⟨p.2, hy⟩ : F) ∈ connectedComponent ⟨p.1, hx⟩ := by
        rw [componentRelation, mem_ofPred_eq, connectedComponentIn_eq_image hx] at hp
        obtain ⟨z, hz, he⟩ := hp
        have hz' : z = ⟨p.2, hy⟩ := Subtype.ext he
        exact hz' ▸ hz
      rw [← connectedComponent_eq hp']
      exact mem_connectedComponent
    · rintro ⟨⟨x, y⟩, hp, rfl⟩
      change (y : X) ∈ connectedComponentIn F x
      rw [connectedComponentIn_eq_image x.property]
      refine ⟨y, ?_, rfl⟩
      change y ∈ connectedComponent x
      rw [ConnectedComponents.coe_eq_coe.mp hp]
      exact mem_connectedComponent
  rw [he]
  exact (hQ.isCompact.image (continuous_subtypeVal.comp continuous_fst |>.prodMk
    (continuous_subtypeVal.comp continuous_snd))).isClosed

/-- The closed component relation is symmetric. -/
theorem componentRelation_symm {F : Set X} {x y : X}
    (h : (x, y) ∈ componentRelation F) : (y, x) ∈ componentRelation F := by
  have hy : y ∈ F := connectedComponentIn_subset F x h
  have he : connectedComponentIn F x = connectedComponentIn F y :=
    connectedComponentIn_eq h
  rw [componentRelation, mem_ofPred_eq, ← he]
  have hx : x ∈ F := by
    by_contra hx
    simp [componentRelation, connectedComponentIn_eq_empty hx] at h
  exact mem_connectedComponentIn hx

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]

/-- The composant relation is the union of the closed component relations of basis complements. -/
theorem composantRelation_eq_iUnion :
    {p : X × X | p.2 ∈ composant p.1} =
      ⋃ U : countableBasis X, componentRelation (U.val)ᶜ := by
  ext p
  simp only [mem_ofPred_eq, composant_eq_iUnion, mem_iUnion, componentRelation, composantPiece]

/-- Every section of a basis-complement relation is nowhere dense in an indecomposable continuum. -/
theorem isNowhereDense_componentRelation [PreconnectedSpace X]
    (hX : IndecomposableSpace X) (U : countableBasis X) (x : X) :
    IsNowhereDense {y | (x, y) ∈ componentRelation U.valᶜ} :=
  hX.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
    (composantPiece_ne_univ x U)

/-- Each compact countable set has nowhere-dense saturation at every closed composant stage. -/
theorem isNowhereDense_composantPieceImage [PreconnectedSpace X]
    (hX : IndecomposableSpace X) (U : countableBasis X) {S : Set X}
    (hSc : IsCompact S) (hS : S.Countable) :
    IsNowhereDense (relationImage (componentRelation U.valᶜ) S) :=
  isNowhereDense_relationImage_of_countable
    (isClosed_componentRelation (isOpen_of_mem_countableBasis U.property).isClosed_compl)
    (isNowhereDense_componentRelation hX U) hSc hS

end TopologyByExample.Conj5Cantor
end

/-! ## Finite steps for relative Cantor fusion -/

noncomputable section
open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X]

/-- A compact countable subset of a perfect compact metric space is nowhere dense. -/
theorem isNowhereDense_of_isCompact_countable [CompactSpace X] [PerfectSpace X]
    {S : Set X} (hSc : IsCompact S) (hS : S.Countable) : IsNowhereDense S := by
  have hs (x : X) : IsNowhereDense ({x} : Set X) :=
    (isClosed_isNowhereDense_iff_compl.mpr ⟨isOpen_compl_singleton, dense_compl_singleton x⟩).2
  have hm : IsMeagre S := by
    simpa using isMeagre_biUnion hS (fun x _ ↦ (hs x).isMeagre)
  exact hSc.isClosed.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (dense_of_mem_residual hm))

/-- Removing a closed nowhere-dense set preserves density within any open window. -/
theorem exists_dense_point_avoiding {D F U : Set X} (hD : Dense D)
    (hFc : IsClosed F) (hF : IsNowhereDense F) (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ x ∈ D ∩ U, x ∉ F := by
  have hd : Dense Fᶜ :=
    (isClosed_isNowhereDense_iff_compl.mp ⟨hFc, hF⟩).2
  have hn : (U ∩ Fᶜ).Nonempty := hd.inter_open_nonempty U hU hUne
  obtain ⟨x, hx, hxD⟩ := hD.inter_open_nonempty (U ∩ Fᶜ) (hU.inter hFc.isOpen_compl) hn
  exact ⟨x, ⟨hxD, hx.1⟩, hx.2⟩

/-- A compact set has a finite approximation drawn from a dense set and avoiding a thin set. -/
theorem exists_finite_fresh_approximation [CompactSpace X] [PerfectSpace X]
    {D S U F : Set X} (hD : Dense D) (hSc : IsCompact S) (hS : S.Countable)
    (hU : IsOpen U) (hSU : S ⊆ U) (hFc : IsClosed F) (hF : IsNowhereDense F)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ A : Finset X, (↑A : Set X) ⊆ (D ∩ U) ∩ (S ∪ F)ᶜ ∧
      ∀ x ∈ S, ∃ a ∈ A, dist x a < ε := by
  classical
  let G : Set X := (D ∩ U) ∩ (S ∪ F)ᶜ
  have hc : S ⊆ ⋃ a ∈ G, ball a ε := by
    intro x hx
    obtain ⟨a, ⟨haD, haU⟩, haF⟩ := exists_dense_point_avoiding hD
      (hSc.isClosed.union hFc) ((isNowhereDense_of_isCompact_countable hSc hS).union hF)
      (hU.inter isOpen_ball) ⟨x, hSU hx, mem_ball_self hε⟩
    exact mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨⟨⟨haD, haU.1⟩, haF⟩,
      by simpa [dist_comm] using haU.2⟩⟩
  obtain ⟨A, hAG, hAf, hAc⟩ := hSc.elim_finite_subcover_image
    (fun _ (_ : _ ∈ G) ↦ isOpen_ball) hc
  refine ⟨hAf.toFinset, ?_, ?_⟩
  · intro a ha
    exact hAG (hAf.mem_toFinset.mp ha)
  · intro x hx
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp (hAc hx)
    exact ⟨a, hAf.mem_toFinset.mpr ha, hxa⟩

/-- Localizing an obstacle to an allowed closed set leaves an open neighborhood of the reserve. -/
theorem exists_open_localization {S A B : Set X} (hB : IsClosed B)
    (hSB : S ∩ B ⊆ A) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set X, IsOpen V ∧ S ⊆ V ∧ V ∩ B ⊆ thickening ε A := by
  refine ⟨thickening ε A ∪ Bᶜ, isOpen_thickening.union hB.isOpen_compl, ?_, ?_⟩
  · intro x hx
    by_cases hxB : x ∈ B
    · exact Or.inl (self_subset_thickening hε A (hSB ⟨hx, hxB⟩))
    · exact Or.inr hxB
  · rintro x ⟨hx | hx, hxB⟩
    · exact hx
    · exact (hx hxB).elim

/-- A countable compact reserve admits a permanent open gap for a closed thin relation. -/
theorem exists_relation_gap [CompactSpace X]
    {R : Set (X × X)} (hRc : IsClosed R)
    (hRs : ∀ x y, (x, y) ∈ R → (y, x) ∈ R)
    (hR : ∀ x, IsNowhereDense {y | (x, y) ∈ R})
    {S V : Set X} (hSc : IsCompact S) (hS : S.Countable)
    (hV : IsOpen V) (hVn : V.Nonempty) :
    ∃ W O : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ V ∧ IsOpen O ∧
      S ⊆ O ∧ Disjoint (relationImage R (closure W)) O := by
  have hi := isNowhereDense_relationImage_of_countable hRc hR hSc hS
  have hc := (isCompact_relationImage hRc hSc).isClosed
  have hd := (isClosed_isNowhereDense_iff_compl.mp ⟨hc, hi⟩).2
  obtain ⟨x, hxV, hxS⟩ := hd.inter_open_nonempty V hV hVn
  obtain ⟨W, hW, hxW, hWV⟩ := isCompact_singleton.exists_isOpen_closure_subset
    ((hV.inter hc.isOpen_compl).mem_nhdsSet.mpr (singleton_subset_iff.mpr ⟨hxV, hxS⟩))
  let O := (relationImage R (closure W))ᶜ
  have hOc : IsOpen O :=
    (isCompact_relationImage hRc isClosed_closure.isCompact).isClosed.isOpen_compl
  refine ⟨W, O, hW, ⟨x, hxW (mem_singleton x)⟩,
    hWV.trans inter_subset_left, hOc, ?_, disjoint_compl_right⟩
  intro s hs hso
  obtain ⟨w, hw, hws⟩ := hso
  exact (hWV hw).2 ⟨s, hs, hRs w s hws⟩

end TopologyByExample.Conj5Cantor
end

/-! ## A complete finite stage of relative Cantor fusion -/

noncomputable section
open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X]

/-- The finite information retained after registering the first `n` obstacles. -/
structure FusionState (D T : Set X) (B : ℕ → Set X) (n : ℕ) where
  /-- All markers chosen so far. -/
  marker : Finset X
  /-- The markers frozen when each earlier obstacle was registered. -/
  allowed : Fin n → Finset X
  /-- An open neighborhood containing the reserved set. -/
  region : Set X
  /-- The region is open. -/
  isOpen_region : IsOpen region
  /-- Every marker belongs to the prescribed dense set. -/
  marker_subset : (↑marker : Set X) ⊆ D
  /-- All reserved points belong to the current region. -/
  reserve_subset : T ∪ (↑marker : Set X) ⊆ region
  /-- Later markers avoid every earlier obstacle. -/
  avoids : ∀ i : Fin n, (T ∪ (↑marker : Set X)) ∩ B i ⊆ T ∪ (↑(allowed i) : Set X)

/-- The invariants supplied by one complete fusion extension. -/
structure FusionStep (D T : Set X) (R : ℕ → Set (X × X))
    (obstacle : ℕ → Set X) (target : ℕ → ℕ) (window : ℕ → Set X) (n : ℕ)
    (s : FusionState D T obstacle n) (t : FusionState D T obstacle (n + 1)) : Prop where
  /-- Old markers remain present. -/
  marker_mono : s.marker ⊆ t.marker
  /-- Old frozen exceptions remain unchanged. -/
  allowed_old : ∀ i : Fin n, t.allowed i.castSucc = s.allowed i
  /-- The next obstacle freezes the old marker set. -/
  allowed_new : t.allowed (Fin.last n) = s.marker
  /-- The next closed region remains inside the current open one. -/
  region_subset : closure t.region ⊆ s.region
  /-- Every old reserved point is approximated by a new marker. -/
  approximates : ∀ x ∈ T ∪ (↑s.marker : Set X),
    ∃ a ∈ t.marker, a ∉ T ∪ (↑s.marker : Set X) ∧ dist x a < 1 / (n + 1 : ℝ)
  /-- The first relations are avoided away from the diagonal. -/
  square : ∀ i ≤ n, Disjoint (closure t.region ×ˢ closure t.region)
    (R i ∩ {p | 1 / (n + 1 : ℝ) ≤ dist p.1 p.2})
  /-- Old obstacles remain near their frozen exceptions. -/
  localizes : ∀ i : Fin (n + 1), closure t.region ∩ obstacle i ⊆
    thickening (1 / (n + 1 : ℝ)) (T ∪ (↑(t.allowed i) : Set X))
  /-- The designated relation has a gap in the designated window. -/
  gap : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
    Disjoint (relationImage (R (target n)) (closure W)) (closure t.region)

/-- Every finite fusion state admits the next stage, including all preservation requirements. -/
theorem exists_fusionStep [CompactSpace X] [PerfectSpace X]
    {D T : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y)
    (target : ℕ → ℕ) (window : ℕ → Set X)
    (hWo : ∀ n, IsOpen (window n)) (hWn : ∀ n, (window n).Nonempty)
    (n : ℕ) (s : FusionState D T obstacle n) :
    ∃ t : FusionState D T obstacle (n + 1),
      FusionStep D T relations obstacle target window n s t := by
  classical
  let S := T ∪ (↑s.marker : Set X)
  have hSc : IsCompact S := hTc.union s.marker.finite_toSet.isCompact
  have hS : S.Countable := hT.union s.marker.countable_toSet
  let F := ⋃ i : Fin (n + 1), obstacle i
  have hFc : IsClosed F := isClosed_iUnion_of_finite fun i ↦ hBc i
  have hF : IsNowhereDense F := IsNowhereDense.iUnion fun i ↦ hB i
  have hε : 0 < 1 / (n + 1 : ℝ) := by positivity
  obtain ⟨fresh, hfresh, happrox⟩ := exists_finite_fresh_approximation hD hSc hS
    s.isOpen_region s.reserve_subset hFc hF hε
  let A := s.marker ∪ fresh
  let allowed : Fin (n + 1) → Finset X := Fin.lastCases s.marker s.allowed
  let S' := T ∪ (↑A : Set X)
  have hAD : (↑A : Set X) ⊆ D := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact s.marker_subset hx
    · exact (hfresh hx).1.1
  have hAU : S' ⊆ s.region := by
    rintro x (hx | hx)
    · exact s.reserve_subset (Or.inl hx)
    · rcases Finset.mem_union.mp hx with hx | hx
      · exact s.reserve_subset (Or.inr hx)
      · exact (hfresh hx).1.2
  have hfreshB (i : Fin (n + 1)) {x : X} (hx : x ∈ fresh) : x ∉ obstacle i := by
    intro hxi
    exact (hfresh hx).2 (Or.inr (mem_iUnion.mpr ⟨i, hxi⟩))
  have havoids (i : Fin (n + 1)) : S' ∩ obstacle i ⊆ T ∪ (↑(allowed i) : Set X) := by
    refine Fin.lastCases ?_ (fun i ↦ ?_) i
    · rintro x ⟨hx | hx, hxB⟩
      · exact Or.inl hx
      · rcases Finset.mem_union.mp hx with hx | hx
        · simpa [allowed] using (Or.inr hx : x ∈ T ∪ (↑s.marker : Set X))
        · exact (hfreshB (Fin.last n) hx hxB).elim
    · rintro x ⟨hx | hx, hxB⟩
      · exact Or.inl hx
      · rcases Finset.mem_union.mp hx with hx | hx
        · simpa [allowed] using s.avoids i ⟨Or.inr hx, hxB⟩
        · exact (hfreshB i.castSucc hx hxB).elim
  have hSc' : IsCompact S' := hTc.union A.finite_toSet.isCompact
  have hS' : S'.Countable := hT.union A.countable_toSet
  let Q := ⋃ i : Fin (n + 1), relations i ∩ {p : X × X | 1 / (n + 1 : ℝ) ≤ dist p.1 p.2}
  have hQc : IsClosed Q := isClosed_iUnion_of_finite fun i ↦
    (hRc i).inter (isClosed_le continuous_const (continuous_fst.dist continuous_snd))
  have hSQ : Disjoint (S' ×ˢ S') Q := by
    refine disjoint_left.mpr ?_
    rintro ⟨x, y⟩ ⟨hx, hy⟩ hxy
    obtain ⟨i, hRi, hd⟩ := mem_iUnion.mp hxy
    have hx' : x ∈ D ∪ T := hx.elim Or.inr (fun h ↦ Or.inl (hAD h))
    have hy' : y ∈ D ∪ T := hy.elim Or.inr (fun h ↦ Or.inl (hAD h))
    have he := hInd i x hx' y hy' hRi
    change 1 / (n + 1 : ℝ) ≤ dist x y at hd
    rw [he, dist_self] at hd
    exact (not_le.mpr hε) hd
  obtain ⟨V, hVo, hSV, hVQ⟩ := exists_open_square_avoiding hQc hSc' hSQ
  obtain ⟨W, O, hWo', hWn', hWV, hOo, hSO, hOW⟩ := exists_relation_gap
    (hRc (target n)) (hRs (target n)) (hR (target n)) hSc' hS' (hWo n) (hWn n)
  have hloc (i : Fin (n + 1)) := exists_open_localization (hBc i) (havoids i) hε
  choose L hLo hSL hLB using hloc
  let U := s.region ∩ V ∩ O ∩ ⋂ i, L i
  have hUo : IsOpen U := ((s.isOpen_region.inter hVo).inter hOo).inter
    (isOpen_iInter_of_finite hLo)
  have hSU : S' ⊆ U := by
    intro x hx
    exact ⟨⟨⟨hAU hx, hSV hx⟩, hSO hx⟩, mem_iInter.mpr fun i ↦ hSL i hx⟩
  obtain ⟨N, hNo, hSN, hNU⟩ := hSc'.exists_isOpen_closure_subset (hUo.mem_nhdsSet.mpr hSU)
  let t : FusionState D T obstacle (n + 1) :=
    ⟨A, allowed, N, hNo, hAD, hSN, havoids⟩
  refine ⟨t, ?_⟩
  refine ⟨Finset.subset_union_left, (by simp [t, allowed]), (by simp [t, allowed]),
    fun _ hx ↦ (hNU hx).1.1.1,
    ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨a, ha, hxa⟩ := happrox x hx
    exact ⟨a, Finset.mem_union_right _ ha, fun h ↦ (hfresh ha).2 (Or.inl h), hxa⟩
  · intro i hi
    refine disjoint_left.mpr ?_
    intro p hp hpR
    exact disjoint_left.mp hVQ ⟨(hNU hp.1).1.1.2, (hNU hp.2).1.1.2⟩
      (mem_iUnion.mpr ⟨⟨i, by omega⟩, hpR⟩)
  · intro i x hx
    exact hLB i ⟨mem_iInter.mp (hNU hx.1).2 i, hx.2⟩
  · exact ⟨W, hWo', hWn', hWV,
      hOW.mono_right (fun _ hx ↦ (hNU hx).1.2)⟩

end TopologyByExample.Conj5Cantor
end

/-! ## The limit of relative Cantor fusion -/

noncomputable section
open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- All requirements survive in the closure of the markers of a fusion trajectory. -/
theorem exists_fusionLimit {D T : Set X} {obstacle : ℕ → Set X}
    {relations : ℕ → Set (X × X)} {target : ℕ → ℕ} {window : ℕ → Set X}
    (hTc : IsCompact T) (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (s : ∀ n, FusionState D T obstacle n)
    (hs : ∀ n, FusionStep D T relations obstacle target window n (s n) (s (n + 1))) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ (s 0).region ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ n, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
        Disjoint (relationImage (relations (target n)) (closure W)) P := by
  let Q : Set X := ⋃ n, (↑(s n).marker : Set X)
  let P := closure Q
  have hmono : Monotone (fun n ↦ (s n).marker) :=
    monotone_nat_of_le_succ fun n ↦ (hs n).marker_mono
  have hanti : Antitone (fun n ↦ (s n).region) :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hs n).region_subset
  have hQP (n : ℕ) : (↑(s n).marker : Set X) ⊆ P := by
    intro x hx
    exact subset_closure (mem_iUnion.mpr ⟨n, hx⟩)
  have hQU (n : ℕ) : Q ⊆ (s n).region := by
    intro x hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    rcases le_total m n with hmn | hnm
    · exact (s n).reserve_subset (Or.inr (hmono hmn hm))
    · exact hanti hnm ((s m).reserve_subset (Or.inr hm))
  have hPU (n : ℕ) : P ⊆ closure (s n).region := closure_mono (hQU n)
  have hdecay {n m : ℕ} (h : n ≤ m) :
      1 / (m + 1 : ℝ) ≤ 1 / (n + 1 : ℝ) := by
    apply one_div_le_one_div_of_le (by positivity)
    exact_mod_cast Nat.add_le_add_right h 1
  have hTP : T ⊆ P := by
    intro x hx
    apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨a, ha, _, hxa⟩ := (hs n).approximates x (Or.inl hx)
    exact ⟨a, mem_iUnion.mpr ⟨n + 1, ha⟩, hxa.trans hn⟩
  have hQperfect : Preperfect Q := by
    apply preperfect_iff_nhds.mpr
    intro x hx U hU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hx
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let n := max N k
    have hxn : x ∈ T ∪ (↑(s n).marker : Set X) :=
      Or.inr (hmono (le_max_right N k) hk)
    obtain ⟨a, ha, hafresh, hxa⟩ := (hs n).approximates x hxn
    refine ⟨a, ⟨hball ?_, mem_iUnion.mpr ⟨n + 1, ha⟩⟩, ?_⟩
    · rw [mem_ball, dist_comm]
      exact hxa.trans_le (hdecay (le_max_left N k)) |>.trans hN
    · intro he
      exact hafresh (he ▸ hxn)
  have hPperfect : Perfect P := hQperfect.perfect_closure
  have hPD : P ⊆ closure (D ∩ P) := by
    apply closure_mono
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact ⟨(s n).marker_subset hn, hQP n hn⟩
  have hallowed : ∀ n, ∀ i : Fin n, (s n).allowed i = (s i).marker := by
    intro n
    induction n with
    | zero => exact fun i ↦ Fin.elim0 i
    | succ n ih =>
      intro i
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · exact (hs n).allowed_new
      · exact ((hs n).allowed_old j).trans (ih j)
  refine ⟨P, hPperfect.isClosed.isCompact, hPperfect, hTP,
    (hPU 1).trans (hs 0).region_subset, hPD, ?_, ?_, ?_⟩
  · intro i x hx y hy hxy
    by_contra hne
    have hd : 0 < dist x y := dist_pos.mpr hne
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hd
    let n := max i N
    exact disjoint_left.mp ((hs n).square i (le_max_left i N))
      ⟨hPU (n + 1) hx, hPU (n + 1) hy⟩
      ⟨hxy, ((hdecay (le_max_right i N)).trans_lt hN).le⟩
  · intro i x hx
    have hc : x ∈ closure (T ∪ (↑(s i).marker : Set X)) := by
      apply Metric.mem_closure_iff.mpr
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      let n := max i N
      let j : Fin (n + 1) := ⟨i, by dsimp [n]; omega⟩
      have hm := (hs n).localizes j ⟨hPU (n + 1) hx.1, hx.2⟩
      rw [hallowed] at hm
      obtain ⟨a, ha, hxa⟩ := mem_thickening_iff.mp hm
      exact ⟨a, ha, hxa.trans_le (hdecay (le_max_right i N)) |>.trans hN⟩
    rw [(hTc.isClosed.union (s i).marker.finite_toSet.isClosed).closure_eq] at hc
    exact hc.elim (fun ht ↦ hTB i ⟨ht, hx.2⟩) (fun h ↦ (s i).marker_subset h)
  · intro n
    obtain ⟨W, hWo, hWn, hWV, hWP⟩ := (hs n).gap
    exact ⟨W, hWo, hWn, hWV, hWP.mono_right (hPU (n + 1))⟩

end TopologyByExample.Conj5Cantor
end

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart02
section _Consolidated_002

/-!
# Complete metric biconnected space theorems (part 2)

Consolidated module combining the following components:
- `CompleteBiconnectedCantorFusion`: Relative perfect-set fusion with thin relational images
- `CompleteBiconnectedCantorExtension`: Relative Cantor extension in an indecomposable continuum
- `CompleteBiconnectedCantorHomeomorphSequences`: Prescribing convergent sequences in relative
  Cantor homeomorphisms
- `CompleteBiconnectedCantorCentersSequences`: Orienting a Cantor parametrization at a
  prescribed port
- `CompleteBiconnectedCarrierTransfer`: Transfer from a carrier with a common connected-set core
- `CompleteBiconnectedCompactGraphPerturbations`: Avoiding closed sets with thin vertical
  sections
- `CompleteBiconnectedCompactGraphStages`: Finite stages for avoidance of countably many compact
  obstacles
- `CompleteBiconnectedCompactGraphFusion`: Graph fusion with finite intersections with closed
  obstacles
- `CompleteBiconnectedCompactGraphDense`: Dense-trace graphs with finite obstacle intersections
- `CompleteBiconnectedCompactGraphCurves`: Miller local curves with finite intersections with
  compact obstacles

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Relative perfect-set fusion with thin relational images -/

noncomputable section
open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X] [PerfectSpace X]

/-- Iterating the finite steps gives a relative perfect extension with designated gaps. -/
theorem exists_perfect_extension_with_gaps
    {D T U : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hU : IsOpen U) (hTU : T ⊆ U)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y)
    (target : ℕ → ℕ) (window : ℕ → Set X)
    (hWo : ∀ n, IsOpen (window n)) (hWn : ∀ n, (window n).Nonempty) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ U ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ n, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ window n ∧
        Disjoint (relationImage (relations (target n)) (closure W)) P := by
  classical
  let initial : FusionState D T obstacle 0 :=
    ⟨∅, fun i ↦ Fin.elim0 i, U, hU, by simp,
      by simpa using hTU, fun i ↦ Fin.elim0 i⟩
  have hnext (n : ℕ) (s : FusionState D T obstacle n) :=
    exists_fusionStep hD hTc hT hBc hB hRc hRs hR hInd target window hWo hWn n s
  let next (n : ℕ) (s : FusionState D T obstacle n) := (hnext n s).choose
  let s : ∀ n, FusionState D T obstacle n := Nat.rec initial next
  have hs (n : ℕ) : FusionStep D T relations obstacle target window n (s n) (s (n + 1)) :=
    (hnext n (s n)).choose_spec
  exact exists_fusionLimit hTc hTB s hs

/-- Relative perfect extension with every closed relational image nowhere dense. -/
theorem exists_perfect_relation_extension [Nonempty X]
    {D T U : Set X} {obstacle : ℕ → Set X} {relations : ℕ → Set (X × X)}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable)
    (hU : IsOpen U) (hTU : T ⊆ U)
    (hBc : ∀ i, IsClosed (obstacle i)) (hB : ∀ i, IsNowhereDense (obstacle i))
    (hTB : ∀ i, T ∩ obstacle i ⊆ D)
    (hRc : ∀ i, IsClosed (relations i))
    (hRs : ∀ i x y, (x, y) ∈ relations i → (y, x) ∈ relations i)
    (hR : ∀ i x, IsNowhereDense {y | (x, y) ∈ relations i})
    (hInd : ∀ i, ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y) :
    ∃ P : Set X, IsCompact P ∧ Perfect P ∧ T ⊆ P ∧ P ⊆ U ∧
      P ⊆ closure (D ∩ P) ∧
      (∀ i, ∀ x ∈ P, ∀ y ∈ P, (x, y) ∈ relations i → x = y) ∧
      (∀ i, P ∩ obstacle i ⊆ D) ∧
      ∀ i, IsNowhereDense (relationImage (relations i) P) := by
  obtain ⟨V, hV, _, _⟩ := (isBasis_countableBasis X).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set X).Nonempty) isOpen_univ
  let : Nonempty (countableBasis X) := ⟨⟨V, hV⟩⟩
  obtain ⟨schedule, hschedule⟩ := exists_surjective_nat (ℕ × countableBasis X)
  let target (n : ℕ) := (schedule n).1
  let window (n : ℕ) := ((schedule n).2 : Set X)
  obtain ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, hgap⟩ :=
    exists_perfect_extension_with_gaps hD hTc hT hU hTU hBc hB hTB hRc hRs hR hInd
      target window (fun n ↦ isOpen_of_mem_countableBasis (schedule n).2.property)
      (fun n ↦ nonempty_of_mem_countableBasis (schedule n).2.property)
  refine ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, ?_⟩
  intro i
  apply (isCompact_relationImage (hRc i) hPc).isClosed.isNowhereDense_iff.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨V, hV, hxV, hVI⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    hx isOpen_interior
  obtain ⟨n, hn⟩ := hschedule (i, ⟨V, hV⟩)
  obtain ⟨W, _, hWn, hWV, hWP⟩ := hgap n
  have hWV' : closure W ⊆ V := by simpa [window, hn] using hWV
  have hWP' : Disjoint (relationImage (relations i) (closure W)) P := by
    simpa [target, hn] using hWP
  obtain ⟨w, hw⟩ := hWn
  obtain ⟨p, hp, hpw⟩ := interior_subset (hVI (hWV' (subset_closure hw)))
  exact disjoint_left.mp hWP' ⟨w, subset_closure hw, hRs i p w hpw⟩ hp

end TopologyByExample.Conj5Cantor
end

/-! ## Relative Cantor extension in an indecomposable continuum -/

noncomputable section
open Set Topology TopologicalSpace Metric

namespace TopologyByExample.Conj5Cantor

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- A proper closed composant transversal in a compact metric space is totally disconnected. -/
theorem isTotallyDisconnected_of_composant_independent {P : Set X}
    (hPc : IsClosed P) (hPp : P ≠ univ)
    (hPi : ∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y) : IsTotallyDisconnected P := by
  intro S hSP hS x hx y hy
  apply hPi x (hSP hx) y (hSP hy)
  refine ⟨closure S, isClosed_closure.isCompact, hS.closure, ?_, subset_closure hx,
    subset_closure hy⟩
  intro he
  apply hPp
  exact eq_univ_of_univ_subset (he ▸ closure_minimal hSP hPc)

/-- Saturation by composants is the countable union of closed relational images. -/
theorem composantSaturation_eq_iUnion (P : Set X) :
    (⋃ x ∈ P, composant x) =
      ⋃ U : countableBasis X, relationImage (componentRelation U.valᶜ) P := by
  ext y
  simp only [mem_iUnion, relationImage, mem_ofPred_eq, composant_eq_iUnion]
  constructor
  · rintro ⟨x, hx, U, hy⟩
    exact ⟨U, x, hx, hy⟩
  · rintro ⟨U, x, hx, hy⟩
    exact ⟨x, hx, U, hy⟩

/-- The composant saturation of a compact set has a G-delta complement. -/
theorem isGδ_compl_composantSaturation {P : Set X} (hPc : IsCompact P) :
    IsGδ (⋃ x ∈ P, composant x)ᶜ := by
  rw [composantSaturation_eq_iUnion, compl_iUnion]
  apply IsGδ.iInter
  intro U
  exact (isCompact_relationImage
    (isClosed_componentRelation (isOpen_of_mem_countableBasis U.property).isClosed_compl)
    hPc).isClosed.isOpen_compl.isGδ

/-- Full relative Cantor extension with meager composant saturation and prescribed avoidance. -/
theorem exists_relative_composant_cantor [ConnectedSpace X] [Nontrivial X]
    (hX : IndecomposableSpace X) {D T U B : Set X}
    (hD : Dense D) (hTc : IsCompact T) (hT : T.Countable) (hTn : T.Nonempty)
    (hU : IsOpen U) (hTU : T ⊆ U) (hBσ : IsGδ Bᶜ) (hB : IsMeagre B)
    (hTB : T ∩ B ⊆ D)
    (hInd : ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, y ∈ composant x → x = y) :
    ∃ P : Set X, P.Nonempty ∧ IsCompact P ∧ Perfect P ∧ IsTotallyDisconnected P ∧
      T ⊆ P ∧ P ⊆ U ∧ P ⊆ closure (D ∩ P) ∧
      (∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y) ∧ P ∩ B ⊆ D ∧
      IsMeagre (⋃ x ∈ P, composant x) ∧ IsGδ (⋃ x ∈ P, composant x)ᶜ := by
  obtain ⟨V, hV, _, _⟩ := (isBasis_countableBasis X).exists_nonempty_subset
    (Set.univ_nonempty : (univ : Set X).Nonempty) isOpen_univ
  let : Nonempty (countableBasis X) := ⟨⟨V, hV⟩⟩
  obtain ⟨enumerate, henumerate⟩ := exists_surjective_nat (countableBasis X)
  let relations (i : ℕ) := componentRelation ((enumerate i).val)ᶜ
  obtain ⟨O, hOo, hBO⟩ := hBσ.eq_iInter_nat
  let obstacle (i : ℕ) := (O i)ᶜ
  have hBunion : B = ⋃ i, obstacle i := by
    rw [← compl_compl B, hBO, compl_iInter]
  have hBi (i : ℕ) : obstacle i ⊆ B := by
    rw [hBunion]
    exact subset_iUnion obstacle i
  have hBic (i : ℕ) : IsClosed (obstacle i) := (hOo i).isClosed_compl
  have hBin (i : ℕ) : IsNowhereDense (obstacle i) :=
    (hBic i).isNowhereDense_iff.mpr (interior_eq_empty_iff_dense_compl.mpr
      (dense_of_mem_residual (IsMeagre.mono (hBi i) hB)))
  have hRc (i : ℕ) : IsClosed (relations i) :=
    isClosed_componentRelation (isOpen_of_mem_countableBasis (enumerate i).property).isClosed_compl
  have hRs (i : ℕ) (x y : X) (h : (x, y) ∈ relations i) : (y, x) ∈ relations i :=
    componentRelation_symm h
  have hR (i : ℕ) (x : X) : IsNowhereDense {y | (x, y) ∈ relations i} :=
    isNowhereDense_componentRelation hX (enumerate i) x
  have hRi (i : ℕ) : ∀ x ∈ D ∪ T, ∀ y ∈ D ∪ T, (x, y) ∈ relations i → x = y := by
    intro x hx y hy hxy
    apply hInd x hx y hy
    rw [composant_eq_iUnion]
    exact mem_iUnion.mpr ⟨enumerate i, hxy⟩
  obtain ⟨P, hPc, hPperfect, hTP, hPU, hPD, hPi, hPB, hPs⟩ :=
    exists_perfect_relation_extension hD hTc hT hU hTU hBic hBin
      (fun i x hx ↦ hTB ⟨hx.1, hBi i hx.2⟩) hRc hRs hR hRi
  have hPi' : ∀ x ∈ P, ∀ y ∈ P, y ∈ composant x → x = y := by
    intro x hx y hy hxy
    rw [composant_eq_iUnion] at hxy
    obtain ⟨W, hW⟩ := mem_iUnion.mp hxy
    obtain ⟨i, hi⟩ := henumerate W
    exact hPi i x hx y hy (by simpa [relations, hi, componentRelation, composantPiece] using hW)
  have hPs' : IsMeagre (⋃ x ∈ P, composant x) := by
    rw [composantSaturation_eq_iUnion]
    apply isMeagre_iUnion
    intro W
    obtain ⟨i, hi⟩ := henumerate W
    simpa [relations, hi] using (hPs i).isMeagre
  have hPproper : P ≠ univ := by
    obtain ⟨x, hx⟩ := (dense_of_mem_residual hPs').nonempty
    intro he
    apply hx
    exact mem_iUnion₂.mpr ⟨x, he ▸ mem_univ x, mem_composant_self x⟩
  refine ⟨P, hTn.mono hTP, hPc, hPperfect,
    isTotallyDisconnected_of_composant_independent hPc.isClosed hPproper hPi',
    hTP, hPU, hPD, hPi', ?_, hPs', isGδ_compl_composantSaturation hPc⟩
  intro x hx
  rw [hBunion] at hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx.2
  exact hPB i ⟨hx.1, hi⟩

end TopologyByExample.Conj5Cantor
end

/-! ## Prescribing convergent sequences in relative Cantor homeomorphisms -/

noncomputable section
open Set Topology TopologicalSpace Filter Metric
open TopologyByExample.ClopenPatterns
open scoped OnePoint

namespace TopologyByExample.Conj5CantorHomeomorph

/-- A closure point outside a set is the limit of an injective sequence in that set. -/
theorem exists_injective_sequence_tendsto {X : Type*} [MetricSpace X]
    {A : Set X} {x : X} (hx : x ∈ closure A) (hxA : x ∉ A) :
    ∃ a : ℕ → X, Function.Injective a ∧ (∀ n, a n ∈ A) ∧ Tendsto a atTop (𝓝 x) := by
  have step (n : ℕ) (old : ∀ m, m < n → X) :
      ∃ y ∈ A, dist x y < 1 / (n + 1 : ℝ) ∧ ∀ m (hm : m < n), y ≠ old m hm := by
    let F := (range (fun m : Fin n ↦ old m.val m.isLt)) ∩ ({x} : Set X)ᶜ
    have hF : F.Finite := (finite_range _).subset inter_subset_left
    have hxF : x ∉ F := fun h ↦ h.2 rfl
    have hε : 0 < 1 / (n + 1 : ℝ) := by positivity
    obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx
      (ball x (1 / (n + 1 : ℝ)) ∩ Fᶜ) (isOpen_ball.inter hF.isClosed.isOpen_compl)
      ⟨mem_ball_self hε, hxF⟩
    refine ⟨y, hyA, by simpa [dist_comm] using hyU.1, ?_⟩
    intro m hm he
    apply hyU.2
    refine ⟨⟨⟨m, hm⟩, he.symm⟩, ?_⟩
    intro hyx
    exact hxA (mem_singleton_iff.mp hyx ▸ hyA)
  let a : ℕ → X := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have ha (n : ℕ) : a n ∈ A ∧ dist x (a n) < 1 / (n + 1 : ℝ) ∧
      ∀ m < n, a n ≠ a m := by
    have he : a n = (step n (fun m _ ↦ a m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ a m)).choose_spec
  refine ⟨a, ?_, fun n ↦ (ha n).1, ?_⟩
  · intro m n he
    rcases lt_trichotomy m n with hlt | heq | hlt
    · exact ((ha n).2.2 m hlt he.symm).elim
    · exact heq
    · exact ((ha m).2.2 n hlt he).elim
  · apply Metric.tendsto_atTop.mpr
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ ?_⟩
    rw [dist_comm]
    apply lt_trans (ha n).2.1
    apply lt_of_le_of_lt _ hN
    apply one_div_le_one_div_of_le (by positivity)
    exact_mod_cast Nat.add_le_add_right hn 1

/-- An injective convergent sequence avoiding its limit embeds its one-point compactification. -/
theorem injective_sequenceMap {X : Type*} [TopologicalSpace X]
    {a : ℕ → X} {x : X} (ha : Tendsto a atTop (𝓝 x))
    (hi : Function.Injective a) (hne : ∀ n, a n ≠ x) :
    Function.Injective (OnePoint.continuousMapMkNat a x ha) := by
  intro p q
  refine OnePoint.rec ?_ (fun m ↦ ?_) p <;> clear p
  · refine OnePoint.rec ?_ (fun n ↦ ?_) q
    · exact fun _ ↦ rfl
    · intro h
      exact (hne n h.symm).elim
  · refine OnePoint.rec ?_ (fun n ↦ ?_) q
    · intro h
      exact (hne m h).elim
    · intro h
      exact congrArg (fun n : ℕ ↦ (n : OnePoint ℕ)) (hi h)

/-- A relative Cantor homeomorphism can map two injective convergent sequences term by term. -/
theorem exists_homeomorph_sequences {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [PerfectSpace X] [PerfectSpace Y] [Nonempty X] [Nonempty Y]
    {D : Set X} {E : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable)
    {a : ℕ → X} {b : ℕ → Y} {x : X} {y : Y}
    (ha : Tendsto a atTop (𝓝 x)) (hb : Tendsto b atTop (𝓝 y))
    (hai : Function.Injective a) (hbi : Function.Injective b)
    (hax : ∀ n, a n ≠ x) (hby : ∀ n, b n ≠ y)
    (hxy : x ∈ D ↔ y ∈ E) (hab : ∀ n, a n ∈ D ↔ b n ∈ E) :
    ∃ e : X ≃ₜ Y, e x = y ∧ (∀ n, e (a n) = b n) ∧ e '' D = E := by
  let f := OnePoint.continuousMapMkNat a x ha
  let g := OnePoint.continuousMapMkNat b y hb
  let k (z : OnePoint ℕ) := (f z, g z)
  let K := range k
  have hKc : IsCompact K := isCompact_range (f.continuous.prodMk g.continuous)
  have hf : Function.Injective f := injective_sequenceMap ha hai hax
  have hg : Function.Injective g := injective_sequenceMap hb hbi hby
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hKcount : K.Countable := countable_range k
  let initial : MatchingState D E := {
    graph := K
    compact_graph := hKc
    fst_inj := by
      rintro p ⟨m, rfl⟩ q ⟨n, rfl⟩ hmn
      exact congrArg k (hf hmn)
    snd_inj := by
      rintro p ⟨m, rfl⟩ q ⟨n, rfl⟩ hmn
      exact congrArg k (hg hmn)
    fst_thin := Conj5Cantor.isNowhereDense_of_isCompact_countable
      (hKc.image continuous_fst) (hKcount.image _)
    snd_thin := Conj5Cantor.isNowhereDense_of_isCompact_countable
      (hKc.image continuous_snd) (hKcount.image _)
    dense_agree := by
      rintro p ⟨z, rfl⟩
      exact OnePoint.rec hxy hab z
    pairs := ∅
    finite_pairs := finite_empty
    corresponds := corresponds_empty
    respects := fun _ h ↦ h.elim }
  obtain ⟨e, he, hDE⟩ := exists_homeomorph_of_matchingState hD hDc hE hEc initial
  exact ⟨e, he (k ∞) (mem_range_self _),
    fun n ↦ he (k (n : OnePoint ℕ)) (mem_range_self _), hDE⟩

end TopologyByExample.Conj5CantorHomeomorph
end

/-! ## Orienting a Cantor parametrization at a prescribed port -/

noncomputable section
open Set Topology TopologicalSpace Filter Metric

namespace TopologyByExample.Conj5CantorCenters

open MillerPlane Conj5CantorHomeomorph

/-- Every dense Cantor set accumulates from the left at each regular coordinate. -/
theorem mem_closure_left_dense {D : Set cantorSet} (hD : Dense D)
    {x : cantorSet} (hx : x ∉ exceptionalCoordinates) :
    x ∈ closure (D ∩ {z | (z : ℝ) < (x : ℝ)}) := by
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨z, hz⟩ := exists_cantor_between_left hx (by linarith : (x : ℝ) - ε < x)
  let U : Set cantorSet := (Subtype.val : cantorSet → ℝ) ⁻¹' Ioo ((x : ℝ) - ε) x
  have hU : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
  obtain ⟨y, hyU, hyD⟩ := hD.inter_open_nonempty U hU ⟨z, hz⟩
  refine ⟨y, ⟨hyD, hyU.2⟩, ?_⟩
  change dist (x : ℝ) y < ε
  rw [Real.dist_eq, abs_of_pos (sub_pos.mpr hyU.2)]
  linarith [hyU.1]

/-- A dense set supplies an injective left-approaching sequence at every regular coordinate. -/
theorem exists_left_sequence {D : Set cantorSet} (hD : Dense D)
    {x : cantorSet} (hx : x ∉ exceptionalCoordinates) :
    ∃ a : ℕ → cantorSet, Function.Injective a ∧
      (∀ n, a n ∈ D ∧ (a n : ℝ) < (x : ℝ)) ∧ Tendsto a atTop (𝓝 x) := by
  exact exists_injective_sequence_tendsto (mem_closure_left_dense hD hx)
    (fun h ↦ lt_irrefl (x : ℝ) h.2)

/-- The ternary Cantor set, as a space, has no isolated points. -/
theorem cantor_perfectSpace : PerfectSpace cantorSet := by
  constructor
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := _root_.mem_nhds_iff.mp hU
  obtain ⟨y, hyV, hyx⟩ := exists_cantor_point_avoiding_countable
    (countable_singleton x) hVo ⟨x, hxV⟩
  exact ⟨y, ⟨hVU hyV, mem_univ _⟩, hyx⟩

/-- A prescribed dense-set accumulation can be approached from the left in the source Cantor set. -/
theorem exists_homeomorph_with_left_sequence {Y : Type*} [MetricSpace Y]
    [CompactSpace Y] [ZeroDimensionalSpace Y] [PerfectSpace Y] [Nonempty Y]
    {D : Set cantorSet} {E A : Set Y} (hD : Dense D) (hDc : D.Countable)
    (hE : Dense E) (hEc : E.Countable) {x : cantorSet} {y : Y}
    (hx : x ∉ exceptionalCoordinates) (hxD : x ∈ D) (hyE : y ∈ E)
    (hy : y ∈ closure A) (hyA : y ∉ A) (hAE : A ⊆ E) :
    ∃ (e : cantorSet ≃ₜ Y) (a : ℕ → cantorSet), e x = y ∧ e '' D = E ∧
      Function.Injective a ∧ (∀ n, a n ∈ D ∧ (a n : ℝ) < (x : ℝ) ∧ e (a n) ∈ A) ∧
      Tendsto a atTop (𝓝 x) := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : TotallyDisconnectedSpace cantorSet :=
    totallyDisconnectedSpace_subtype_iff.mpr
      BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  let : PerfectSpace cantorSet := cantor_perfectSpace
  let : Nonempty cantorSet := ⟨x⟩
  obtain ⟨a, hai, haD, ha⟩ := exists_left_sequence hD hx
  obtain ⟨b, hbi, hbA, hb⟩ := exists_injective_sequence_tendsto hy hyA
  have hax (n : ℕ) : a n ≠ x := by
    intro he
    exact lt_irrefl (x : ℝ) (he ▸ (haD n).2)
  have hby (n : ℕ) : b n ≠ y := fun he ↦ hyA (he ▸ hbA n)
  obtain ⟨e, hex, hea, heD⟩ := exists_homeomorph_sequences hD hDc hE hEc
    ha hb hai hbi hax hby ⟨fun _ ↦ hyE, fun _ ↦ hxD⟩
    (fun n ↦ ⟨fun _ ↦ hAE (hbA n), fun _ ↦ (haD n).1⟩)
  refine ⟨e, a, hex, heD, hai, fun n ↦ ⟨(haD n).1, (haD n).2, ?_⟩, ha⟩
  rw [hea n]
  exact hbA n

end TopologyByExample.Conj5CantorCenters
end

/-! ## Transfer from a carrier with a common connected-set core -/

section
open Set Topology Function

namespace TopologyByExample

variable {X M : Type*} [TopologicalSpace X] [TopologicalSpace M]

omit [TopologicalSpace M] in
/-- A nondegenerate connected set has nondegenerate image under a continuous map
whose fibers are totally disconnected. -/
theorem not_subsingleton_image_of_totallyDisconnected_fibers {f : X → M}
    (hf : ∀ m, IsTotallyDisconnected (f ⁻¹' {m})) {A : Set X}
    (hA : IsPreconnected A) (hAn : ¬A.Subsingleton) : ¬(f '' A).Subsingleton := by
  intro h
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hAn
  have hsub : A ⊆ f ⁻¹' {f x} := by
    intro z hz
    exact h (mem_image_of_mem f hz) (mem_image_of_mem f hx)
  exact hxy (hf (f x) A hsub hA hx hy)

/-- A light map transfers pairwise intersection of connected sets when the
intersection occurs over singleton fibers. -/
theorem biconnectedSpace_of_core_intersection [PreconnectedSpace X] {f : X → M}
    (hcont : Continuous f) (hf : ∀ m, IsTotallyDisconnected (f ⁻¹' {m}))
    (D : Set M) (hD : ∀ m ∈ D, (f ⁻¹' {m}).Subsingleton)
    (hinter : ∀ A B : Set M, IsPreconnected A → IsPreconnected B →
      ¬A.Subsingleton → ¬B.Subsingleton → (A ∩ B ∩ D).Nonempty) :
    BiconnectedSpace X where
  partition_subsingleton A B hA hB hdis _ := by
    by_cases hAn : A.Subsingleton
    · exact Or.inl hAn
    by_cases hBn : B.Subsingleton
    · exact Or.inr hBn
    obtain ⟨m, ⟨⟨x, hx, hxm⟩, ⟨y, hy, hym⟩⟩, hmD⟩ :=
      hinter (f '' A) (f '' B) (hA.image f hcont.continuousOn)
        (hB.image f hcont.continuousOn)
        (not_subsingleton_image_of_totallyDisconnected_fibers hf hA hAn)
        (not_subsingleton_image_of_totallyDisconnected_fibers hf hB hBn)
    have hxy : x = y := hD m hmD hxm hym
    exact False.elim (disjoint_left.mp hdis hx (hxy ▸ hy))

/-- An infinite space with preconnected punctures has no dispersion point. -/
theorem not_hasDispersionPoint_of_preconnected_punctures [Infinite X]
    (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X)) : ¬HasDispersionPoint X := by
  intro hd
  obtain ⟨x, hx⟩ := hd.exists_point
  exact (finite_singleton x).infinite_compl (hx _ subset_rfl (h x)).finite

end TopologyByExample
end

/-! ## Avoiding closed sets with thin vertical sections -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- A finite clopen partition turns compatible local constant choices into a continuous map. -/
theorem exists_map_of_local_choices (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (E : Set (X × ℝ)) (hE : IsClosed E) {ε : ℝ} (hε : 0 < ε)
    (hy : ∀ x : X, ∃ y : ℝ, dist y (f x) < ε ∧ (x, y) ∉ E ∧
      ∀ p ∈ F, p.1 = x → y = p.2) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ x, (x, g x) ∉ E) ∧
      ∀ p ∈ F, g p.1 = p.2 := by
  classical
  choose y hyd hyE hyp using hy
  let A (x : X) : Set X :=
    Prod.fst '' {p : X × ℝ | p ∈ F ∧ y x ≠ p.2}
  have hAc (x : X) : IsClosed (A x) :=
    ((show {p : X × ℝ | p ∈ F ∧ y x ≠ p.2}.Finite from
      F.finite_toSet.subset fun _ h ↦ h.1).image Prod.fst).isClosed
  have hxA (x : X) : x ∉ A x := by
    rintro ⟨p, ⟨hp, hpy⟩, hpx⟩
    exact hpy (hyp x p hp hpx)
  let V (x : X) : Set X :=
    {z | (z, y x) ∉ E} ∩ {z | dist (y x) (f z) < ε} ∩ (A x)ᶜ
  have hVo (x : X) : IsOpen (V x) :=
    ((hE.isOpen_compl.preimage (continuous_id.prodMk continuous_const)).inter
      (isOpen_lt (continuous_const.dist f.continuous) continuous_const)).inter
        (hAc x).isOpen_compl
  have hxV (x : X) : x ∈ V x := ⟨⟨hyE x, hyd x⟩, hxA x⟩
  choose U hUc hxU hUV using fun x ↦ exists_isClopen_mem_of_isOpen (hVo x) (hxV x)
  obtain ⟨I, hI⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ (hUc x).isOpen)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  let D : I → Set X := fun i ↦ U i
  obtain ⟨C, hCc, _, hCD, hcover, hdis⟩ := exists_clopen_partition_of_clopen_cover
    (Z := fun _ : I ↦ (∅ : Set X)) (D := D) (fun _ ↦ isClosed_empty)
    (fun i ↦ hUc i) (fun _ ↦ empty_subset _)
    (by intro i hi j hj hij; simp)
  have hcont (i : I) : Continuous ((C i).indicator (fun _ ↦ y i)) :=
    (hCc i).continuous_indicator continuous_const
  let g : C(X, ℝ) := ⟨fun x ↦ ∑ i : I, (C i).indicator (fun _ ↦ y i) x,
    by fun_prop⟩
  have hchoose (x : X) : ∃ i : I, x ∈ C i := by
    have hx : x ∈ ⋃ i : I, D i := by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hI (mem_univ x))
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩
    exact mem_iUnion.mp (hcover hx)
  have hvalue (x : X) (i : I) (hxi : x ∈ C i) : g x = y i := by
    change (∑ j : I, (C j).indicator (fun _ ↦ y j) x) = y i
    rw [Finset.sum_eq_single i]
    · exact indicator_of_mem hxi _
    · intro j _ hji
      apply indicator_of_notMem
      intro hxj
      exact Set.disjoint_left.mp (hdis (mem_univ j) (mem_univ i) hji) hxj hxi
    · simp
  refine ⟨g, (ContinuousMap.dist_lt_iff hε).mpr ?_, ?_, ?_⟩
  · intro x
    obtain ⟨i, hxi⟩ := hchoose x
    rw [hvalue x i hxi]
    exact (hUV i (hCD i hxi)).1.2
  · intro x
    obtain ⟨i, hxi⟩ := hchoose x
    rw [hvalue x i hxi]
    exact (hUV i (hCD i hxi)).1.1
  · intro p hp
    obtain ⟨i, hpi⟩ := hchoose p.1
    rw [hvalue p.1 i hpi]
    by_contra hne
    exact (hUV i (hCD i hpi)).2 ⟨p, ⟨hp, hne⟩, rfl⟩

/-- A thin closed obstacle can be avoided while preserving finitely many safe graph points. -/
theorem exists_pinned_avoid_closed (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (hF : ∀ p ∈ F, f p.1 = p.2) (E : Set (X × ℝ)) (hE : IsClosed E)
    (hthin : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E})
    (hFE : ∀ p ∈ F, p ∉ E) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ x, (x, g x) ∉ E) ∧
      ∀ p ∈ F, g p.1 = p.2 := by
  apply exists_map_of_local_choices f F E hE hε
  intro x
  by_cases hx : ∃ p ∈ F, p.1 = x
  · obtain ⟨p, hp, hpx⟩ := hx
    refine ⟨f x, by simpa using hε, ?_, ?_⟩
    · simpa only [← hpx, hF p hp, Prod.eta] using hFE p hp
    · intro q hq hqx
      simpa only [← hqx] using hF q hq
  · have hc : IsClosed {y : ℝ | (x, y) ∈ E} :=
      hE.preimage (continuous_const.prodMk continuous_id)
    have hd : Dense {y : ℝ | (x, y) ∉ E} :=
      interior_eq_empty_iff_dense_compl.mp (hc.isNowhereDense_iff.mp (hthin x))
    obtain ⟨y, hyb, hyE⟩ := hd.inter_open_nonempty (Metric.ball (f x) ε)
      Metric.isOpen_ball ⟨f x, by simpa using hε⟩
    exact ⟨y, hyb, hyE, fun p hp hpx ↦ False.elim (hx ⟨p, hp, hpx⟩)⟩

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] in
/-- Dense complements of all vertical sections give a dense complement in the product. -/
theorem dense_compl_of_dense_sections (E : Set (X × ℝ))
    (hE : ∀ x : X, Dense {y : ℝ | (x, y) ∉ E}) : Dense Eᶜ := by
  rintro ⟨x, y⟩
  have hc : Continuous (fun z : ℝ ↦ (x, z)) := continuous_const.prodMk continuous_id
  apply closure_mono (show (fun z : ℝ ↦ (x, z)) '' {z | (x, z) ∉ E} ⊆ Eᶜ from ?_)
    (mem_closure_image hc.continuousAt (hE x y))
  rintro _ ⟨z, hz, rfl⟩
  exact hz

omit [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] in
/-- A dense set remains dense after deleting a closed set with nowhere-dense sections. -/
theorem dense_sdiff_of_thin_closed {T E : Set (X × ℝ)} (hT : Dense T) (hE : IsClosed E)
    (hthin : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E}) : Dense (T \ E) := by
  have hd : Dense Eᶜ := dense_compl_of_dense_sections E fun x ↦
    interior_eq_empty_iff_dense_compl.mp
      ((hE.preimage (continuous_const.prodMk continuous_id)).isNowhereDense_iff.mp (hthin x))
  exact hT.inter_of_isOpen_right hd hE.isOpen_compl

omit [ZeroDimensionalSpace X] [T1Space X] in
/-- Avoidance of a closed obstacle by a graph has a positive uniform stability margin. -/
theorem exists_avoidance_radius (f : C(X, ℝ)) (E : Set (X × ℝ))
    (hE : IsClosed E) (hf : ∀ x, (x, f x) ∉ E) :
    ∃ r : ℝ, 0 < r ∧ ∀ g : C(X, ℝ), dist g f ≤ 2 * r → ∀ x, (x, g x) ∉ E := by
  have he : ∀ᶠ g : C(X, ℝ) in 𝓝 f, ∀ x, (x, g x) ∉ E := by
    have h := isCompact_univ.eventually_forall_of_forall_eventually
      (x₀ := f) (P := fun g x ↦ (x, g x) ∉ E) fun x _ ↦ ?_
    · simpa only [mem_univ, forall_true_left] using h
    · have hc : Continuous (fun p : C(X, ℝ) × X ↦ (p.2, p.1 p.2)) :=
        continuous_snd.prodMk continuous_eval
      exact (hE.isOpen_compl.preimage hc).mem_nhds (hf x)
  obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp he
  refine ⟨δ / 4, by positivity, ?_⟩
  intro g hg
  exact hsub (show dist g f < δ by linarith)

/-- A dense-set hit can reuse an old pin, even when the old pins lie outside the new dense set. -/
theorem exists_pinned_hit_or_old (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p, (p ∈ F ∨ p ∈ T) ∧ p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ ∀ q ∈ F, g q.1 = q.2 := by
  classical
  by_cases hp : ∃ p ∈ F, p.1 ∈ U
  · obtain ⟨p, hpF, hpU⟩ := hp
    exact ⟨f, p, Or.inl hpF, hpU, hF p hpF, by simpa using hε, hF⟩
  · let V : Set (X × ℝ) := {p | p.1 ∈ U ∧ dist p.2 (f p.1) < ε}
    have hVo : IsOpen V := (hU.preimage continuous_fst).inter
      (isOpen_lt (continuous_snd.dist (f.continuous.comp continuous_fst)) continuous_const)
    obtain ⟨x, hx⟩ := hUne
    have hVne : V.Nonempty := ⟨(x, f x), hx, by simpa using hε⟩
    obtain ⟨p, hpV, hpT⟩ := hT.inter_open_nonempty V hVo hVne
    have hnew : ∀ q ∈ F, q.1 ≠ p.1 := by
      intro q hq he
      exact hp ⟨q, hq, he ▸ hpV.1⟩
    obtain ⟨g, hgdist, hgp, hgF⟩ := exists_pinned_modification f F hε hnew hpV.2
    exact ⟨g, p, Or.inr hpT, hpV.1, hgp, hgdist,
      fun q hq ↦ (hgF q hq).trans (hF q hq)⟩

end TopologyByExample.MillerGraphs
end

/-! ## Finite stages for avoidance of countably many compact obstacles -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X]

/-- The part of an obstacle separated from the bases of finitely many exceptional pins. -/
def protectedObstacle (E : Set (X × ℝ)) (F : Finset (X × ℝ)) (n : ℕ) : Set (X × ℝ) :=
  E ∩ {p | ∀ q ∈ F, 1 / ((n : ℝ) + 1) ≤ dist p.1 q.1}

/-- Restricted obstacles are closed. -/
theorem isClosed_protectedObstacle {E : Set (X × ℝ)} (hE : IsClosed E)
    (F : Finset (X × ℝ)) (n : ℕ) : IsClosed (protectedObstacle E F n) := by
  unfold protectedObstacle
  simp only [ofPred_forall]
  exact hE.inter (isClosed_iInter fun q ↦ isClosed_iInter fun _ ↦
    isClosed_le continuous_const (continuous_fst.dist continuous_const))

/-- Restriction preserves thin vertical sections. -/
theorem nowhereDense_protectedObstacle {E : Set (X × ℝ)}
    (hE : ∀ x : X, IsNowhereDense {y : ℝ | (x, y) ∈ E})
    (F : Finset (X × ℝ)) (n : ℕ) (x : X) :
    IsNowhereDense {y : ℝ | (x, y) ∈ protectedObstacle E F n} :=
  (hE x).mono fun _ h ↦ h.1

/-- An exceptional pin is absent from its restricted obstacle. -/
theorem notMem_protectedObstacle_of_mem {E : Set (X × ℝ)} {F : Finset (X × ℝ)}
    {p : X × ℝ} (hp : p ∈ F) (n : ℕ) : p ∉ protectedObstacle E F n := by
  intro h
  have hn : 0 < 1 / ((n : ℝ) + 1) := by positivity
  have hh := h.2 p hp
  simp only [dist_self] at hh
  exact (not_le_of_gt hn) hh

/-- A finite prefix of a family of obstacles. -/
def obstacleUnion (E : ℕ → Set (X × ℝ)) (n : ℕ) : Set (X × ℝ) :=
  ⋃ j : Fin (n + 1), E j

/-- Finite unions of closed obstacles are closed. -/
theorem isClosed_obstacleUnion {E : ℕ → Set (X × ℝ)} (hE : ∀ j, IsClosed (E j))
    (n : ℕ) : IsClosed (obstacleUnion E n) :=
  isClosed_iUnion_of_finite fun j ↦ hE j

omit [MetricSpace X] in
/-- Finite unions of obstacles with thin sections still have thin sections. -/
theorem nowhereDense_obstacleUnion {E : ℕ → Set (X × ℝ)}
    (hE : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j}) (n : ℕ) (x : X) :
    IsNowhereDense {y : ℝ | (x, y) ∈ obstacleUnion E n} := by
  simpa only [obstacleUnion, mem_iUnion, ofPred_exists] using
    IsNowhereDense.iUnion (fun j : Fin (n + 1) ↦ hE j x)

variable [CompactSpace X]

/-- A graph stage retains exact pins, finite exception lists, and a stable protected region. -/
structure CompactStage (T : Set (X × ℝ)) (E : ℕ → Set (X × ℝ)) (n : ℕ) where
  /-- The continuous graph function. -/
  map : C(X, ℝ)
  /-- Exact graph points retained forever. -/
  pins : Finset (X × ℝ)
  /-- All pins belong to the dense interpolation set. -/
  pins_mem : ∀ p ∈ pins, p ∈ T
  /-- The graph passes through every pin. -/
  pins_eq : ∀ p ∈ pins, map p.1 = p.2
  /-- Finite lists of pins exempted when an obstacle is registered. -/
  exceptions : ℕ → Finset (X × ℝ)
  /-- Every registered exception is retained as a pin. -/
  exceptions_subset : ∀ j, j ≤ n → exceptions j ⊆ pins
  /-- All pins added after registration avoid the full obstacle. -/
  pins_safe : ∀ j, j ≤ n → ∀ p ∈ pins, p ∈ exceptions j ∨ p ∉ E j
  /-- Retained positive uniform tail radii. -/
  radius : ℕ → ℝ
  /-- Every tail radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- A ball about the current graph avoids the finitely many protected obstacles. -/
  avoids : ∀ g : C(X, ℝ), dist g map ≤ 2 * radius n → ∀ j, j ≤ n →
    ∀ x, (x, g x) ∉ protectedObstacle (E j) (exceptions j) n

variable [ZeroDimensionalSpace X]

/-- An initial stage starts close to a prescribed graph and has no exceptional pins. -/
theorem exists_initial_compactStage (T : Set (X × ℝ)) (E : ℕ → Set (X × ℝ))
    (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ P : CompactStage T E 0, dist P.map f + P.radius 0 < ε := by
  classical
  obtain ⟨g, hgf, hgE, _⟩ := exists_pinned_avoid_closed f ∅ (by simp) (E 0)
    (hE 0) (hthin 0) (by simp) (half_pos hε)
  obtain ⟨δ, hδ, hgδ⟩ := exists_avoidance_radius g (E 0) (hE 0) hgE
  let r := min δ (ε / 4)
  have hr : 0 < r := lt_min hδ (by positivity)
  refine ⟨{ map := g
            pins := ∅
            pins_mem := by simp
            pins_eq := by simp
            exceptions := fun _ ↦ ∅
            exceptions_subset := by simp
            pins_safe := by simp
            radius := fun _ ↦ r
            radius_pos := fun _ ↦ hr
            avoids := ?_ }, ?_⟩
  · intro h hh j hj x hx
    have hj0 : j = 0 := by omega
    subst j
    exact hgδ h (hh.trans (mul_le_mul_of_nonneg_left (min_le_left _ _) (by norm_num))) x hx.1
  · change dist g f + r < ε
    have := min_le_right δ (ε / 4)
    dsimp [r]
    linarith

/-- A stage extension registers one obstacle, inserts one hit, and protects all current annuli. -/
theorem exists_next_compactStage (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (n : ℕ) (P : CompactStage T E n) {U : Set X}
    (hU : IsOpen U) (hUne : U.Nonempty) :
    ∃ Q : CompactStage T E (n + 1),
      (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      (∀ i, i ≤ n → Q.exceptions i = P.exceptions i) ∧ P.pins ⊆ Q.pins ∧
      (∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n) ∧
      ∃ p ∈ Q.pins, p.1 ∈ U := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let η : ℝ := Finset.univ.inf' Finset.univ_nonempty δ
  have hη : 0 < η := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  let T' := T \ obstacleUnion E (n + 1)
  have hT' : Dense T' := dense_sdiff_of_thin_closed hT
    (isClosed_obstacleUnion hE (n + 1)) (nowhereDense_obstacleUnion hthin (n + 1))
  obtain ⟨u, p, hp, hpU, hup, huP, huF⟩ := exists_pinned_hit_or_old T' hT'
    P.map P.pins P.pins_eq hU hUne (half_pos hη)
  let G := insert p P.pins
  let A := Function.update P.exceptions (n + 1) P.pins
  have hGT : ∀ q ∈ G, q ∈ T := by
    intro q hq
    rcases Finset.mem_insert.mp hq with rfl | hq
    · exact hp.elim (P.pins_mem q) (fun h ↦ h.1)
    · exact P.pins_mem q hq
  have huG : ∀ q ∈ G, u q.1 = q.2 := by
    intro q hq
    exact (Finset.mem_insert.mp hq).elim (fun h ↦ h ▸ hup) (huF q)
  have hOldSafe (j : ℕ) (hj : j ≤ n + 1) (q : X × ℝ) (hq : q ∈ P.pins) :
      q ∈ A j ∨ q ∉ E j := by
    by_cases he : j = n + 1
    · left
      simpa only [A, he, Function.update_self] using hq
    · simpa only [A, Function.update_of_ne he] using P.pins_safe j (by omega) q hq
  have hSafe (j : ℕ) (hj : j ≤ n + 1) (q : X × ℝ) (hq : q ∈ G) :
      q ∈ A j ∨ q ∉ E j := by
    rcases Finset.mem_insert.mp hq with rfl | hq
    · rcases hp with hp | hp
      · exact hOldSafe j hj q hp
      · right
        intro hpe
        exact hp.2 (mem_iUnion.mpr ⟨⟨j, by omega⟩, hpe⟩)
    · exact hOldSafe j hj q hq
  let B := obstacleUnion (fun j ↦ protectedObstacle (E j) (A j) (n + 1)) (n + 1)
  have hBc : IsClosed B := isClosed_obstacleUnion
    (fun j ↦ isClosed_protectedObstacle (hE j) (A j) (n + 1)) (n + 1)
  have hBt (x : X) : IsNowhereDense {y : ℝ | (x, y) ∈ B} :=
    nowhereDense_obstacleUnion
      (fun j ↦ nowhereDense_protectedObstacle (hthin j) (A j) (n + 1)) (n + 1) x
  have hGB : ∀ q ∈ G, q ∉ B := by
    intro q hq hqB
    obtain ⟨j, hj⟩ := mem_iUnion.mp hqB
    rcases hSafe j (by omega) q hq with hqA | hqE
    · exact notMem_protectedObstacle_of_mem hqA (n + 1) hj
    · exact hqE hj.1
  obtain ⟨g, hgu, hgB, hgG⟩ := exists_pinned_avoid_closed u G huG B hBc hBt hGB
    (half_pos hη)
  have hgP : dist g P.map < η := (dist_triangle g u P.map).trans_lt (by linarith)
  obtain ⟨r, hr, hrg⟩ := exists_avoidance_radius g B hBc hgB
  let Q : CompactStage T E (n + 1) :=
    { map := g
      pins := G
      pins_mem := hGT
      pins_eq := hgG
      exceptions := A
      exceptions_subset := by
        intro j hj
        by_cases he : j = n + 1
        · simpa only [A, he, Function.update_self] using Finset.subset_insert p P.pins
        · simpa only [A, Function.update_of_ne he] using
            (P.exceptions_subset j (by omega)).trans (Finset.subset_insert p P.pins)
      pins_safe := hSafe
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simpa only [hi, Function.update_self] using hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      avoids := by
        intro h hh j hj x hx
        apply hrg h (by simpa only [Function.update_self] using hh) x
        exact mem_iUnion.mpr ⟨⟨j, by omega⟩, hx⟩ }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _),
    (fun i hi ↦ Function.update_of_ne (by omega) _ _), Finset.subset_insert _ _, ?_, ?_⟩
  · intro i hi
    rw [dist_comm]
    exact hgP.le.trans (Finset.inf'_le δ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))
  · exact ⟨p, Finset.mem_insert_self _ _, hpU⟩

end TopologyByExample.MillerGraphs
end

/-! ## Graph fusion with finite intersections with closed obstacles -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ZeroDimensionalSpace X]

/-- A graph can meet each thin closed obstacle in finitely many exact interpolation points. -/
theorem exists_compact_graph_of_sequences (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (U : ℕ → Set X) (hU : ∀ n, IsOpen (U n)) (hUne : ∀ n, (U n).Nonempty)
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      ∀ n, ∃ x ∈ U n, (x, g x) ∈ T := by
  classical
  obtain ⟨P₀, hP₀⟩ := exists_initial_compactStage T E hE hthin f hε
  choose next hradius hexceptions hpins hstep hhit using fun n (P : CompactStage T E n) ↦
    exists_next_compactStage T hT E hE hthin n P (hU n) (hUne n)
  let P : (n : ℕ) → CompactStage T E n := Nat.rec P₀ next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, ℝ) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have exceptions_eq (i n : ℕ) (hin : i ≤ n) :
      (P n).exceptions i = (P i).exceptions i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hexceptions n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u := cauchySeq_of_le_geometric_two (C := r 0)
    (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) g ≤ r i := by
    let v : ℕ → C(X, ℝ) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 g) := hg.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hretained {i j : ℕ} (hij : i ≤ j) : (P i).pins ⊆ (P j).pins := by
    induction j, hij using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ j hij ih => exact ih.trans (hpins j (P j))
  have hpersistent (i : ℕ) (p : X × ℝ) (hp : p ∈ (P i).pins) : g p.1 = p.2 := by
    have heq : (fun n ↦ u n p.1) =ᶠ[atTop] (fun _ ↦ p.2) := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (P n).pins_eq p (hretained hn hp)
    have hlim : Tendsto (fun n ↦ u n p.1) atTop (𝓝 (g p.1)) :=
      (continuous_eval_const p.1).continuousAt.tendsto.comp hg
    exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr' heq.symm)
  refine ⟨g, ?_, ?_, ?_⟩
  · have he := herror 0
    have ht := dist_triangle g (u 0) f
    rw [dist_comm g (u 0)] at ht
    change dist P₀.map f + r 0 < ε at hP₀
    change dist (u 0) f + r 0 < ε at hP₀
    linarith
  · intro j
    let F := (P j).exceptions j
    have hFp (p : X × ℝ) (hp : p ∈ F) : p ∈ (P j).pins :=
      (P j).exceptions_subset j le_rfl hp
    refine ⟨F, fun p hp ↦ (P j).pins_mem p (hFp p hp), ?_⟩
    intro x hxE
    by_contra hxF
    have hdist (p : X × ℝ) (hp : p ∈ F) : 0 < dist x p.1 := by
      apply dist_pos.mpr
      intro he
      have hgy := hpersistent j p (hFp p hp)
      have hpEq : (x, g x) = p := Prod.ext he (by simpa only [he] using hgy)
      exact hxF (hpEq.symm ▸ hp)
    have hev : ∀ᶠ n : ℕ in atTop, ∀ p ∈ F, 1 / ((n : ℝ) + 1) < dist x p.1 := by
      rw [eventually_all_finset]
      intro p hp
      exact tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (hdist p hp))
    obtain ⟨n, hn, hnp⟩ := (eventually_ge_atTop j |>.and hev).exists
    have hr := rpos n
    have hgr : dist g (P n).map ≤ 2 * (P n).radius n := by
      have hh := herror n
      rw [dist_comm] at hh
      change dist g (P n).map ≤ r n at hh
      change dist g (P n).map ≤ 2 * r n
      linarith
    apply (P n).avoids g hgr j hn x
    refine ⟨hxE, ?_⟩
    intro p hp
    rw [exceptions_eq j n hn] at hp
    exact (hnp p hp).le
  · intro n
    obtain ⟨p, hp, hpU⟩ := hhit n (P n)
    refine ⟨p.1, hpU, ?_⟩
    rw [hpersistent (n + 1) p hp]
    exact (P (n + 1)).pins_mem p hp

end TopologyByExample.MillerGraphs
end

/-! ## Dense-trace graphs with finite obstacle intersections -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [MetricSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
    [SecondCountableTopology X] [Nonempty X]

/-- A continuous graph with dense prescribed trace meets each thin closed obstacle finitely. -/
theorem exists_dense_compact_graph (T : Set (X × ℝ)) (hT : Dense T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨B, hBc, hBempty, hBbasis⟩ := exists_countable_basis X
  have hBne : B.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hVB, _, _⟩ := hBbasis.exists_subset_of_mem_open (mem_univ x) isOpen_univ
    exact ⟨V, hVB⟩
  obtain ⟨U, hU⟩ := hBc.exists_eq_range hBne
  have hUB (n : ℕ) : U n ∈ B := hU ▸ mem_range_self n
  obtain ⟨g, hg, hfinite, hhit⟩ := exists_compact_graph_of_sequences T hT E hE hthin U
    (fun n ↦ hBbasis.isOpen (hUB n))
    (fun n ↦ Set.ne_empty_iff_nonempty.mp (fun he ↦ hBempty (he ▸ hUB n))) f hε
  refine ⟨g, hg, hfinite, hBbasis.dense_iff.mpr ?_⟩
  intro V hVB _
  obtain ⟨n, rfl⟩ := hU ▸ hVB
  obtain ⟨x, hxU, hxT⟩ := hhit n
  exact ⟨x, hxU, hxT⟩

/-- Singleton obstacles add avoidance of a nonempty disjoint countable set. -/
theorem exists_dense_compact_graph_avoiding (T H : Set (X × ℝ)) (hT : Dense T)
    (hH : H.Countable) (hHne : H.Nonempty) (hdis : Disjoint H T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    (f : C(X, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      (∀ j, ∃ F : Finset (X × ℝ), (∀ p ∈ F, p ∈ T) ∧
        ∀ x, (x, g x) ∈ E j → (x, g x) ∈ F) ∧
      Dense {x | (x, g x) ∈ T} := by
  classical
  obtain ⟨q, hq⟩ := hH.exists_eq_range hHne
  let A (n : ℕ) := E (Nat.unpair n).1 ∪ {q (Nat.unpair n).2}
  have hAc (n : ℕ) : IsClosed (A n) := (hE _).union isClosed_singleton
  have hAt (n : ℕ) (x : X) : IsNowhereDense {y : ℝ | (x, y) ∈ A n} := by
    have hs : IsNowhereDense ({(q (Nat.unpair n).2).2} : Set ℝ) := by
      simp [IsNowhereDense]
    have hh : IsNowhereDense {y : ℝ | (x, y) ∈ ({q (Nat.unpair n).2} : Set (X × ℝ))} :=
      hs.mono fun y hy ↦ congrArg Prod.snd hy
    exact (hthin _ x).union hh
  obtain ⟨g, hgf, hfinite, hdense⟩ := exists_dense_compact_graph T hT A hAc hAt f hε
  refine ⟨g, hgf, ?_, ?_, hdense⟩
  · intro p hp he
    obtain ⟨n, rfl⟩ := hq ▸ hp
    obtain ⟨F, hFT, hFG⟩ := hfinite (Nat.pair 0 n)
    have hm : ((q n).1, g (q n).1) ∈ A (Nat.pair 0 n) := by
      simp only [A, Nat.unpair_pair, he, Prod.eta, mem_union, mem_singleton_iff]
      exact Or.inr trivial
    have hqt := hFT _ (hFG _ hm)
    rw [he] at hqt
    exact hdis.notMem_of_mem_left (hq ▸ mem_range_self n) hqt
  · intro j
    obtain ⟨F, hFT, hFG⟩ := hfinite (Nat.pair j 0)
    refine ⟨F, hFT, fun x hx ↦ hFG x ?_⟩
    exact Or.inl (by simpa only [Nat.unpair_pair] using hx)

/-- A graph inside an open strip avoids a countable set and has finite obstacle intersections. -/
theorem exists_compact_graph_in_strip (T H : Set (X × ℝ)) (hTc : T.Countable)
    (hH : H.Countable) (hdis : Disjoint H T)
    (E : ℕ → Set (X × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : X), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    {a b : ℝ} (hab : a < b)
    (hT : {p : X × ℝ | p.2 ∈ Ioo a b} ⊆ closure T) :
    ∃ g : C(X, ℝ), (∀ x, g x ∈ Ioo a b) ∧ (∀ p ∈ H, g p.1 ≠ p.2) ∧
      (∀ j, (E j ∩ range (fun x ↦ (x, g x))).Finite ∧
        E j ∩ range (fun x ↦ (x, g x)) ⊆ T) ∧ Dense {x | (x, g x) ∈ T} := by
  classical
  let S : Set (X × ℝ) := {p | p.2 ∈ Ioo a b}
  let D : Set (X × ℝ) := T ∪ Sᶜ
  have hD : Dense D := by
    intro p
    by_cases hp : p ∈ S
    · exact closure_mono subset_union_left (hT hp)
    · exact subset_closure (Or.inr hp)
  obtain ⟨p, hpS, hpT⟩ := exists_strip_point_notMem hTc hab
  let K : Set (X × ℝ) := insert p (H ∩ S)
  have hKc : K.Countable := (hH.mono inter_subset_left).insert p
  have hKD : Disjoint K D := by
    apply disjoint_left.mpr
    intro z hz hzD
    have hzS : z ∈ S := by
      rcases hz with rfl | hz
      · exact hpS
      · exact hz.2
    have hzT : z ∉ T := by
      rcases hz with rfl | hz
      · exact hpT
      · exact hdis.notMem_of_mem_left hz.1
    exact hzD.elim hzT (fun h ↦ h hzS)
  let f : C(X, ℝ) := ContinuousMap.const X ((a + b) / 2)
  obtain ⟨g, hgf, havoid, hfinite, hdense⟩ := exists_dense_compact_graph_avoiding D K hD
    hKc (insert_nonempty _ _) hKD E hE hthin f (show 0 < (b - a) / 4 by linarith)
  have hgS (x : X) : g x ∈ Ioo a b := by
    have hx := (ContinuousMap.dist_apply_le_dist x).trans_lt hgf
    change dist (g x) ((a + b) / 2) < (b - a) / 4 at hx
    rw [Real.dist_eq, abs_lt] at hx
    constructor <;> linarith [hx.1, hx.2]
  refine ⟨g, hgS, ?_, ?_, ?_⟩
  · intro z hz he
    have hzS : z ∈ S := by change z.2 ∈ Ioo a b; rw [← he]; exact hgS z.1
    exact havoid z (mem_insert_of_mem _ ⟨hz, hzS⟩) he
  · intro j
    obtain ⟨F, hFD, hFG⟩ := hfinite j
    have hsub : E j ∩ range (fun x ↦ (x, g x)) ⊆ (F : Set (X × ℝ)) := by
      rintro _ ⟨hx, x, rfl⟩
      exact hFG x hx
    refine ⟨F.finite_toSet.subset hsub, ?_⟩
    rintro z ⟨hz, x, rfl⟩
    exact (hFD _ (hFG x hz)).resolve_right (fun h ↦ h (hgS x))
  · apply hdense.mono
    intro x hx
    exact hx.resolve_right (fun h ↦ h (hgS x))

end TopologyByExample.MillerGraphs
end

/-! ## Miller local curves with finite intersections with compact obstacles -/

noncomputable section
open Set Topology

namespace TopologyByExample.MillerGraphs

/-- Two separated global graphs retain finite intersections with obstacles on a Cantor window. -/
theorem exists_two_compact_graphs {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H)
    (E : ℕ → Set (C × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : C), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    {c d : ℝ} (hcd : c < d)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), (∀ x, c < F x ∧ F x < G x ∧ G x < d) ∧
      (∀ p ∈ H, F p.1 ≠ p.2 ∧ G p.1 ≠ p.2) ∧
      Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} ∧
      (∀ j, (E j ∩ range (fun x : C ↦ (x, F x))).Finite ∧
        E j ∩ range (fun x : C ↦ (x, F x)) ⊆ T) ∧
      (∀ j, (E j ∩ range (fun x : C ↦ (x, G x))).Finite ∧
        E j ∩ range (fun x : C ↦ (x, G x)) ⊆ T) := by
  let : Nonempty C := hCne.to_subtype
  let K : Set (C × ℝ) := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' H
  have hK : K.Countable := hH.preimage (injective_stripInclusion C)
  have hKT : Disjoint K T := disjoint_left.mpr fun p hpK hpT ↦ hdis p hpT hpK
  let e : ℝ := (d - c) / 10
  have he : 0 < e := by dsimp [e]; linarith
  have hed : d = c + 10 * e := by dsimp [e]; ring
  have hlow : {p : C × ℝ | p.2 ∈ Ioo (c + 2 * e) (c + 3 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  have hhigh : {p : C × ℝ | p.2 ∈ Ioo (c + 7 * e) (c + 8 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  obtain ⟨f, hf, hfa, hfE, hfT⟩ := exists_compact_graph_in_strip T K hTc hK hKT E hE hthin
    (show c + 2 * e < c + 3 * e by linarith) hlow
  obtain ⟨g, hg, hga, hgE, hgT⟩ := exists_compact_graph_in_strip T K hTc hK hKT E hE hthin
    (show c + 7 * e < c + 8 * e by linarith) hhigh
  obtain ⟨F, hFf, hF, hFa⟩ := exists_avoiding_extension hC hCne f
    (show c + 2 * e < c + 3 * e by linarith) hf H hH
    (fun p hp hpx ↦ hfa (⟨p.1, hpx⟩, p.2) hp) he
  obtain ⟨G, hGg, hG, hGa⟩ := exists_avoiding_extension hC hCne g
    (show c + 7 * e < c + 8 * e by linarith) hg H hH
    (fun p hp hpx ↦ hga (⟨p.1, hpx⟩, p.2) hp) he
  refine ⟨F, G, ?_, (fun p hp ↦ ⟨hFa p hp, hGa p hp⟩), ?_, ?_, ?_, ?_⟩
  · intro x
    have hFx := hF x
    have hGx := hG x
    exact ⟨by linarith [hFx.1], by linarith [hFx.2, hGx.1], by linarith [hGx.2]⟩
  · simpa only [hFf] using hfT
  · simpa only [hGg] using hgT
  · simpa only [hFf] using hfE
  · simpa only [hGg] using hgE

end TopologyByExample.MillerGraphs

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- An actual local Miller curve avoids countably many points and meets every thin closed
carrier obstacle in finitely many prescribed points. -/
theorem exists_localCurve_compact {δ : Set carrier} (hδc : δ.Countable)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (K : ℕ → Set (ℝ × ℝ)) (hKc : ∀ j, IsClosed (K j))
    (hKK : ∀ j, K j ⊆ carrier)
    (hthin : ∀ j (x : cantorSet), IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈ K j})
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ),
      Disjoint J.curve H ∧ J.curve ⊆ Ioo l r ×ˢ Ioo c d ∧
      ∀ j, (J.curve ∩ K j).Finite ∧
        J.curve ∩ K j ⊆ (Subtype.val : carrier → ℝ × ℝ) '' δ := by
  obtain ⟨a, b, hla, hax, hxb, hbr, ha, hb, haH, hbH, hxC⟩ :=
    exists_cantorWindow x.property hl hr (hH.image Prod.fst)
  let C := cantorWindow a b
  let Δ := (Subtype.val : carrier → ℝ × ℝ) '' δ
  let incl : C × ℝ → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), p.2)
  let T := incl ⁻¹' Δ
  let E (j : ℕ) := incl ⁻¹' K j
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cantorWindow a b)
  let : ZeroDimensionalSpace C := zeroDimensionalSpace_cantorWindow a b
  have hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T := by
    intro p hp
    exact local_trace_in_window ha hb (fun z hz ↦
      ⟨hla.trans_le hz.2.1, hz.2.2.trans_lt hbr⟩) hc hd hδ hp
  have hE (j : ℕ) : IsClosed (E j) :=
    (hKc j).preimage ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hEt (j : ℕ) (z : C) : IsNowhereDense {y : ℝ | (z, y) ∈ E j} :=
    hthin j ⟨z, z.property.1⟩
  obtain ⟨F, G, hFG, havoid, hFT, hGT, hFE, hGE⟩ :=
    exists_two_compact_graphs (isCompact_cantorWindow a b).isClosed ⟨x, hxC⟩
      T ((hδc.image Subtype.val).preimage (injective_stripInclusion C)) H hH
      (fun p hp ↦ hδH.notMem_of_mem_left hp) E hE hEt hcd hT
  let hfg : ∀ z, F z < G z := fun z ↦ (hFG z).2.1
  have hJsub : graphCurve F G hfg a b ⊆ Icc a b ×ˢ Ioo c d := by
    intro p hp
    obtain ⟨hx, hy⟩ := graphCurve_bounds F G hfg hp
    exact ⟨hx, lt_of_lt_of_le (hFG p.1).1 hy.1, lt_of_le_of_lt hy.2 (hFG p.1).2.2⟩
  let J : LocalCurve Δ := ⟨a, b, F, G, hfg, ha, hb, ⟨x, hxC⟩,
    fun p hp ↦ ⟨lt_of_le_of_lt hc (hJsub hp).2.1,
      lt_of_lt_of_le (hJsub hp).2.2 hd⟩, hFT, hGT⟩
  refine ⟨J, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro p hpJ hpH
    have hpa : p.1 ≠ a := fun he ↦ haH ⟨p, hpH, he⟩
    have hpb : p.1 ≠ b := fun he ↦ hbH ⟨p, hpH, he⟩
    rcases ((mem_graphCurve_iff_of_ne_caps F G hfg hpa hpb).mp hpJ).2 with h | h
    · exact (havoid p hpH).1 h.symm
    · exact (havoid p hpH).2 h.symm
  · intro p hp
    have h := hJsub hp
    exact ⟨⟨hla.trans_le h.1.1, h.1.2.trans_lt hbr⟩, h.2⟩
  · intro j
    let S := (E j ∩ range (fun z : C ↦ (z, F z))) ∪
      (E j ∩ range (fun z : C ↦ (z, G z)))
    have hSf : S.Finite := (hFE j).1.union (hGE j).1
    have hST : S ⊆ T := union_subset (hFE j).2 (hGE j).2
    have hsub : J.curve ∩ K j ⊆ incl '' S := by
      intro p hp
      have hbound := hJsub hp.1
      have hpc : p.1 ∈ cantorSet := fst_mem_cantorSet (hKK j hp.2)
        ⟨hc.trans hbound.2.1.le, hbound.2.2.le.trans hd⟩
      have hpC : p.1 ∈ C := ⟨hpc, hbound.1⟩
      have hpi := cantorWindow_subset_Ioo ha hb hpC
      rcases ((mem_graphCurve_iff_of_ne_caps F G hfg
        (ne_of_gt hpi.1) (ne_of_lt hpi.2)).mp hp.1).2 with hpF | hpG
      · refine ⟨(⟨p.1, hpC⟩, p.2), Or.inl ⟨hp.2, ?_⟩, rfl⟩
        exact ⟨⟨p.1, hpC⟩, Prod.ext rfl hpF.symm⟩
      · refine ⟨(⟨p.1, hpC⟩, p.2), Or.inr ⟨hp.2, ?_⟩, rfl⟩
        exact ⟨⟨p.1, hpC⟩, Prod.ext rfl hpG.symm⟩
    refine ⟨(hSf.image incl).subset hsub, ?_⟩
    intro p hp
    obtain ⟨q, hq, rfl⟩ := hsub hp
    exact hST hq

end TopologyByExample.MillerPlane
end

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompleteBiconnectedPart03
section _Consolidated_003

/-!
# Complete metric biconnected space theorems (part 3)

Consolidated module combining the following components:
- `CompleteBiconnectedFreshResidual`: Fresh separator points outside meager saturated sets
- `CompleteBiconnectedCHCarrierTools`: Dense independent seeds and compact coloring witnesses
- `CompleteBiconnectedCHCarrierGeometry`: Closed obstacles in the carrier recursion
- `CompleteBiconnectedCHCarrierStep`: Cantor witnesses at a carrier construction stage
- `CompleteBiconnectedCHCarrierStage`: The simultaneous Cantor and graph stage
- `CompleteBiconnectedCHCarrierEnumeration`: Enumerating the carrier requirements under CH
- `CompleteBiconnectedCHCarrierRecursion`: The transfinite carrier construction
- `CompleteBiconnectedCHCarrierConnected`: Connectedness and core intersection of the
  constructed carrier
- `CompleteBiconnectedCHCarrier`: The constructed CH carrier with compact coloring witnesses

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Fresh separator points outside meager saturated sets -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.MillerPlane

/-- A carrier subset contains the entire composant of each of its points. -/
def ComposantSaturated (A : Set carrier) : Prop :=
  ∀ ⦃p q : carrier⦄, p ∈ A → q ∈ composant p → q ∈ A

/-- A saturated set contains a whole vertical fiber whenever it contains one point. -/
theorem ComposantSaturated.vertical {A : Set carrier} (hA : ComposantSaturated A)
    {x : cantorSet} {y : VerticalHeight} (hy : verticalPoint x y ∈ A)
    (z : VerticalHeight) : verticalPoint x z ∈ A :=
  hA hy (verticalPoint_mem_composant x y z)

/-- Compact subsets of a meager saturated set have nowhere-dense strip projections. -/
theorem isNowhereDense_stripProjection_of_subset_saturated {A C : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) (hC : IsCompact C) (hCA : C ⊆ A) :
    IsNowhereDense (stripProjection C) := by
  rw [IsNowhereDense, (isCompact_stripProjection hC).isClosed.closure_eq]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  let O : Set carrier := (fun q : cantorSet × VerticalHeight ↦ verticalPoint q.1 q.2) ''
    (interior (stripProjection C) ×ˢ {y : VerticalHeight | (y : ℝ) ∈ Ioo (-1 : ℝ) 1})
  have hOo : IsOpen O := isOpen_verticalStrip isOpen_interior
  have hOne : O.Nonempty := by
    refine ⟨verticalPoint x ⟨0, by norm_num⟩, ?_⟩
    exact ⟨(x, ⟨0, by norm_num⟩), ⟨hx, by norm_num⟩, rfl⟩
  have hOA : O ⊆ A := by
    rintro z ⟨⟨u, v⟩, ⟨hu, _⟩, rfl⟩
    obtain ⟨⟨s, t⟩, hst, hsu⟩ := interior_subset hu
    change s = u at hsu
    subst s
    exact hA.vertical (hCA hst) v
  exact not_isMeagre_of_isOpen hOo hOne (hAm.mono hOA)

/-- A meager sigma-compact saturated set has meager horizontal projection. -/
theorem isMeagre_stripProjection_of_saturated {A : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) (hAc : IsSigmaCompact A) :
    IsMeagre (stripProjection A) := by
  obtain ⟨C, hC, hCA⟩ := hAc
  rw [← hCA, stripProjection_iUnion]
  apply isMeagre_iUnion
  intro n
  exact (isNowhereDense_stripProjection_of_subset_saturated hA hAm (hC n)
    (hCA ▸ subset_iUnion C n)).isMeagre

/-- A separator meets a composant outside any meager saturated set. -/
theorem exists_separator_point_avoiding_saturated {A : Set carrier}
    (hA : ComposantSaturated A) (hAm : IsMeagre A) {B : Set (ℝ × ℝ)}
    (hB : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B)) :
    ∃ p : carrier, p.val ∈ B ∧ p ∉ A := by
  obtain ⟨q, hq⟩ := (dense_of_mem_residual hAm).nonempty
  obtain ⟨p, hpB, hpq⟩ := hB.inter_nonempty (MillerTheory.isPreconnected_composant q)
    (dense_composant q)
  exact ⟨p, hpB, fun hp ↦ hq (hA hp (mem_composant_symm hpq))⟩

/-- A horizontal window supplies a fresh point outside a meager projected set. -/
theorem exists_fresh_point_over_window_saturated {ι : Type*} [Countable ι]
    {B : Set (ℝ × ℝ)} {J : ι → Set (ℝ × ℝ)}
    (hJ : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B})
    {A : Set carrier} (hA : IsMeagre (stripProjection A))
    {R : Set (ℝ × ℝ)} (hRB : R ⊆ B)
    (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {U : Set cantorSet} (hU : IsOpen U) (hUne : U.Nonempty)
    (hUR : ∀ x ∈ U, (x : ℝ) ∈ Prod.fst '' R) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  let : CompactSpace cantorSet := isCompact_iff_compactSpace.mp isCompact_cantorSet
  have hm := (isMeagre_iUnion hJ).union hA
  obtain ⟨x, hx, hxU⟩ := (dense_of_mem_residual hm).exists_mem_open hU hUne
  obtain ⟨p, hpR, hpx⟩ := hUR x hxU
  have hpK : p ∈ carrier := by
    have h := mem_carrier_vertical x ⟨p.2, hRy p hpR⟩
    simpa [← hpx] using h
  refine ⟨⟨p, hpK⟩, hRB hpR, ?_, ?_⟩
  · intro n hpn
    exact hx (Or.inl (mem_iUnion.mpr ⟨n, p.2, by simpa [← hpx] using hpn, by
      simpa [← hpx] using hRB hpR⟩))
  · intro hpA
    apply hx
    right
    refine ⟨(x, ⟨p.2, hRy p hpR⟩), ?_, rfl⟩
    have he : verticalPoint x ⟨p.2, hRy p hpR⟩ = ⟨p, hpK⟩ := by
      apply Subtype.ext
      simp [verticalPoint, ← hpx]
    change verticalPoint x ⟨p.2, hRy p hpR⟩ ∈ A
    exact he.symm ▸ hpA

/-- A nontrivial vertical piece in a fresh composant avoids countably many thin curves. -/
theorem exists_fresh_point_vertical_saturated {ι : Type*} [Countable ι]
    {A : Set carrier} (hA : ComposantSaturated A)
    {x : cantorSet} {y : VerticalHeight} (hyA : verticalPoint x y ∉ A)
    {R : Set (ℝ × ℝ)} (hRc : IsPreconnected R) (hRn : ¬R.Subsingleton)
    (hRx : ∀ p ∈ R, p.1 = (x : ℝ)) (hRy : ∀ p ∈ R, p.2 ∈ Icc (-1 : ℝ) 1)
    {J : ι → Set (ℝ × ℝ)} (hJ : ∀ n, {t : ℝ | ((x : ℝ), t) ∈ J n}.Countable) :
    ∃ p : carrier, p.val ∈ R ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  obtain ⟨p, hpR, hpJ, _⟩ := exists_fresh_point_vertical (D := ∅)
    (x := x) (y := y) (by simp) hRc hRn hRx hRy hJ
  refine ⟨p, hpR, hpJ, ?_⟩
  intro hpA
  have he : p = verticalPoint x ⟨p.val.2, hRy p.val hpR⟩ := by
    apply Subtype.ext
    exact Prod.ext (hRx p.val hpR) rfl
  exact hyA (hA.vertical (he ▸ hpA) y)

/-- The Miller fresh-point argument with a meager sigma-compact saturated occupied set. -/
theorem exists_fresh_point_avoiding_saturated {ι : Type*} [Countable ι]
    {A : Set carrier} (hA : ComposantSaturated A) (hAm : IsMeagre A)
    (hAc : IsSigmaCompact A)
    (hAE : ∀ x ∈ exceptionalCoordinates, verticalPoint x ⟨0, by norm_num⟩ ∈ A)
    {B : Set (ℝ × ℝ)} (hBc : IsClosed B) (hBp : IsPreconnected B)
    (hBs : MillerTheory.SeparatingSet ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' B))
    {J : ι → Set (ℝ × ℝ)}
    (hJy : ∀ n p, p ∈ J n → p.2 ∈ Ioo (-1 : ℝ) 1)
    (hJf : ∀ n (x : cantorSet), {y : ℝ | ((x : ℝ), y) ∈ J n}.Countable)
    (hJb : ∀ n, IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ J n ∩ B}) :
    ∃ p : carrier, p.val ∈ B ∧ (∀ n, p.val ∉ J n) ∧ p ∉ A := by
  obtain ⟨p, hpB, hpA⟩ := exists_separator_point_avoiding_saturated hA hAm hBs
  by_cases hpy : p.val.2 ∈ Ioo (-1 : ℝ) 1
  swap
  · exact ⟨p, hpB, fun n hn ↦ hpy (hJy n p.val hn), hpA⟩
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  let y : VerticalHeight := ⟨p.val.2, hpy.1.le, hpy.2.le⟩
  have hpxy : p = verticalPoint x y := Subtype.ext (Prod.eta p.val).symm
  have hx : x ∉ exceptionalCoordinates := by
    intro hxE
    exact hpA (hpxy.symm ▸ hA.vertical (hAE x hxE) y)
  obtain ⟨R, hpR, hRB, _, hRc, hRn⟩ := MillerTheory.exists_local_subcontinuum hBc hBp
    (not_subsingleton_of_separating_carrier hBs) hpB
    ((isOpen_Ioo.preimage continuous_snd).mem_nhds hpy)
  have hRy : ∀ z ∈ R, z.2 ∈ Icc (-1 : ℝ) 1 :=
    fun z hz ↦ ⟨(hRB hz).2.1.le, (hRB hz).2.2.le⟩
  by_cases hRx : ∀ z ∈ R, z.1 = (x : ℝ)
  · obtain ⟨q, hqR, hqJ, hqA⟩ := exists_fresh_point_vertical_saturated hA
      (x := x) (y := y) (hpxy ▸ hpA) hRc hRn hRx hRy (fun n ↦ hJf n x)
    exact ⟨q, (hRB hqR).1, hqJ, hqA⟩
  push Not at hRx
  obtain ⟨q, hqR, hqx⟩ := hRx
  have hi := (hRc.image Prod.fst continuous_fst.continuousOn).ordConnected
  have hxR : (x : ℝ) ∈ Prod.fst '' R := mem_image_of_mem _ hpR
  have hAp := isMeagre_stripProjection_of_saturated hA hAm hAc
  rcases lt_or_gt_of_ne hqx with hqx | hxq
  · obtain ⟨z, hz⟩ := exists_cantor_between_left hx hqx
    apply exists_fresh_point_over_window_saturated hJb hAp
      (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out (mem_image_of_mem _ hqR) hxR ⟨hz.1.le, hz.2.le⟩
  · obtain ⟨z, hz⟩ := exists_cantor_between_right hx hxq
    apply exists_fresh_point_over_window_saturated hJb hAp
      (fun z hz ↦ (hRB hz).1) hRy
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨z, hz⟩
    intro z hz
    exact hi.out hxR (mem_image_of_mem _ hqR) ⟨hz.1.le, hz.2.le⟩

/-- Exterior-endpoint Cantor windows have no isolated points. -/
theorem perfectSpace_cantorWindow {a b : ℝ} (ha : a ∉ cantorSet) (hb : b ∉ cantorSet) :
    PerfectSpace (cantorWindow a b) := by
  rw [perfectSpace_iff_forall_not_isolated]
  intro x
  refine ⟨fun hx ↦ ?_⟩
  have ho := (isOpen_singleton_iff_punctured_nhds x).mpr hx
  let j : cantorWindow a b → cantorSet := fun y ↦ ⟨y, y.property.1⟩
  have hjo : IsOpen (j '' {x}) := (isOpenEmbedding_cantorWindow ha hb).isOpenMap _ ho
  have hc := cardinal_open_cantor hjo (singleton_nonempty x |>.image j)
  simp only [image_singleton, Cardinal.mk_singleton] at hc
  exact (ne_of_lt (lt_of_lt_of_le Cardinal.one_lt_aleph0 Cardinal.aleph0_le_continuum)) hc

/-- Dense trace on a local graph survives removal of finitely many plane points. -/
theorem LocalCurve.dense_trace_sdiff_finite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    (g : C(ℝ, ℝ)) (hg : Dense {x : cantorWindow J.left J.right | ((x : ℝ), g x) ∈ Δ})
    {P : Set (ℝ × ℝ)} (hP : P.Finite) :
    Dense {x : cantorWindow J.left J.right | ((x : ℝ), g x) ∈ Δ \ P} := by
  let : PerfectSpace (cantorWindow J.left J.right) :=
    perfectSpace_cantorWindow J.leftOutside J.rightOutside
  have hi : Function.Injective
      (fun x : cantorWindow J.left J.right ↦ ((x : ℝ), g x)) := by
    intro x y h
    exact Subtype.ext (congrArg Prod.fst h)
  exact hg.sdiff_finite (hP.preimage hi.injOn)

/-- Reinterpret the same local curve using the trace left after finitely many deletions. -/
def LocalCurve.sdiffFinite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    {P : Set (ℝ × ℝ)} (hP : P.Finite) : LocalCurve (Δ \ P) where
  left := J.left
  right := J.right
  lower := J.lower
  upper := J.upper
  separated := J.separated
  leftOutside := J.leftOutside
  rightOutside := J.rightOutside
  windowNonempty := J.windowNonempty
  height := J.height
  lowerTrace := J.dense_trace_sdiff_finite J.lower J.lowerTrace hP
  upperTrace := J.dense_trace_sdiff_finite J.upper J.upperTrace hP

/-- Removing finitely many trace points does not change the curve itself. -/
@[simp] theorem LocalCurve.curve_sdiffFinite {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ)
    {P : Set (ℝ × ℝ)} (hP : P.Finite) : (J.sdiffFinite hP).curve = J.curve := rfl

/-- Connected residual carrier after deleting finitely many points of its dense core. -/
theorem isPreconnected_residual_of_saturated {ι : Type*} [Countable ι]
    {D A : Set carrier} (hA : ComposantSaturated A) (hAm : IsMeagre A)
    (hAc : IsSigmaCompact A)
    (hAE : ∀ x ∈ exceptionalCoordinates, verticalPoint x ⟨0, by norm_num⟩ ∈ A)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D))
    {P : Set carrier} (hP : P.Finite) :
    IsPreconnected ((D \ P) ∪
      {p : carrier | p ∉ A ∧ ∀ n, p.val ∉ (J n).curve}) := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B ((Subtype.val : carrier → ℝ × ℝ) '' (D \ P))
  · have hfin : ((Subtype.val : carrier → ℝ × ℝ) '' P).Finite := hP.image _
    have he : ((Subtype.val : carrier → ℝ × ℝ) '' D) \
        ((Subtype.val : carrier → ℝ × ℝ) '' P) =
        (Subtype.val : carrier → ℝ × ℝ) '' (D \ P) :=
      (image_sdiff Subtype.val_injective D P).symm
    have hproj (n : ι) :
        IsMeagre {x : cantorSet | ∃ y : ℝ, ((x : ℝ), y) ∈ (J n).curve ∩ B} := by
      have h := ((J n).sdiffFinite hfin).nowhereDense_projection hBc
        (by simpa only [he] using hdis)
      exact h.isMeagre
    obtain ⟨p, hpB, hpJ, hpA⟩ := exists_fresh_point_avoiding_saturated hA hAm hAc hAE
      hBc hBp hBs (fun n ↦ (J n).height) (fun n ↦ (J n).countable_fibre) hproj
    exact ⟨p, Or.inr ⟨hpA, hpJ⟩, hpB⟩
  · obtain ⟨p, hpB, q, hq, rfl⟩ := Set.not_disjoint_iff.mp hdis
    exact ⟨q, Or.inl hq, hpB⟩

end TopologyByExample.MillerPlane
end

/-! ## Dense independent seeds and compact coloring witnesses -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

variable {X : Type*} [TopologicalSpace X]

/-- A set meets each composant in at most one point. -/
def ComposantIndependent (D : Set X) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, y ∈ composant x → x = y

/-- Independence is inherited by subsets. -/
theorem ComposantIndependent.mono {D E : Set X} (hD : ComposantIndependent D)
    (hED : E ⊆ D) : ComposantIndependent E :=
  fun x hx y hy ↦ hD x (hED hx) y (hED hy)

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]
  [PreconnectedSpace X] [Nonempty X]

/-- There is a countable dense transversal avoiding any countable set of composants. -/
theorem exists_countable_dense_independent (hX : IndecomposableSpace X)
    {E : Set X} (hE : E.Countable) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ ComposantIndependent D ∧
      ∀ x ∈ D, ∀ y ∈ E, x ∉ composant y := by
  classical
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hU, _, _⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (mem_univ x) isOpen_univ
  have : Nonempty (countableBasis X) := ⟨⟨U, hU⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat (countableBasis X)
  have step (n : ℕ) (old : ∀ m, m < n → X) :
      ∃ p ∈ (b n).val, (∀ y ∈ E, p ∉ composant y) ∧
        ∀ m (hm : m < n), p ∉ composant (old m hm) := by
    obtain ⟨p, hp, hf⟩ := hX.exists_new_composant
      (hE.union (countable_range (fun m : Iio n ↦ old m.val m.property)))
      (isOpen_of_mem_countableBasis (b n).property)
      (nonempty_of_mem_countableBasis (b n).property)
    exact ⟨p, hp, fun y hy ↦ hf y (Or.inl hy),
      fun m hm ↦ hf _ (Or.inr ⟨⟨m, hm⟩, rfl⟩)⟩
  let f : ℕ → X := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have hf (n : ℕ) : f n ∈ (b n).val ∧ (∀ y ∈ E, f n ∉ composant y) ∧
      ∀ m < n, f n ∉ composant (f m) := by
    have he : f n = (step n (fun m _ ↦ f m)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    exact (step n (fun m _ ↦ f m)).choose_spec
  refine ⟨range f, countable_range f, ?_, ?_, ?_⟩
  · apply (isBasis_countableBasis X).dense_iff.mpr
    intro V hV _
    obtain ⟨n, hn⟩ := hb ⟨V, hV⟩
    exact ⟨f n, by simpa only [hn] using (hf n).1, mem_range_self n⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
    rcases lt_trichotomy m n with hlt | rfl | hlt
    · exact False.elim ((hf n).2.2 m hlt hmn)
    · rfl
    · exact False.elim ((hf m).2.2 n hlt (mem_composant_symm hmn))
  · rintro _ ⟨n, rfl⟩
    exact (hf n).2.1

end Conj5Carrier

namespace Conj5Carrier

variable {X : Type*} [TopologicalSpace X] [FrechetUrysohnSpace X]

/-- Two nonempty colors dense together in a connected subspace have a compact countable witness. -/
theorem exists_compact_color_witness {H D₀ D₁ : Set X} (hH : IsPreconnected H)
    (h₀ : D₀ ⊆ H) (h₁ : D₁ ⊆ H) (h₀n : D₀.Nonempty) (h₁n : D₁.Nonempty)
    (hd : H ⊆ closure (D₀ ∪ D₁)) :
    ∃ (r : X) (a b : ℕ → X), r ∈ H ∧ (∀ n, a n ∈ D₀) ∧
      (∀ n, b n ∈ D₁) ∧ Tendsto a atTop (𝓝 r) ∧ Tendsto b atTop (𝓝 r) ∧
      IsCompact (insert r (range a ∪ range b)) ∧
      (insert r (range a ∪ range b)).Countable ∧
      insert r (range a ∪ range b) ⊆ H := by
  obtain ⟨x, hx⟩ := h₀n
  obtain ⟨y, hy⟩ := h₁n
  rw [closure_union] at hd
  obtain ⟨r, hrH, hr₀, hr₁⟩ := isPreconnected_closed_iff.mp hH
    (closure D₀) (closure D₁) isClosed_closure isClosed_closure hd
    ⟨x, h₀ hx, subset_closure hx⟩ ⟨y, h₁ hy, subset_closure hy⟩
  obtain ⟨a, ha, har⟩ := mem_closure_iff_seq_limit.mp hr₀
  obtain ⟨b, hb, hbr⟩ := mem_closure_iff_seq_limit.mp hr₁
  refine ⟨r, a, b, hrH, ha, hb, har, hbr, ?_,
    ((countable_range a).union (countable_range b)).insert r, ?_⟩
  · simpa only [insert_union, union_insert, insert_idem] using
      har.isCompact_insert_range.union hbr.isCompact_insert_range
  · rintro z (rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact hrH
    · exact h₀ (ha n)
    · exact h₁ (hb n)

end Conj5Carrier

namespace Conj5Carrier

open MillerPlane MillerCH

/-- Any two-colouring of a dense set has at least one colour locally dense in a strip rectangle. -/
theorem exists_locallyDense_of_dense_partition {D : Set carrier} (hD : Dense D)
    (D₁ : Set carrier) (hD₁ : D₁ ⊆ D) :
    IsLocallyDenseInStrip D₁ ∨ IsLocallyDenseInStrip (D \ D₁) := by
  have hunion : closure D₁ ∪ closure (D \ D₁) = Set.univ := by
    rw [← closure_union, union_sdiff_cancel hD₁, hD.closure_eq]
  let W : Set carrier := {p : carrier | p.val.2 ∈ Ioo (-1 : ℝ) 1}
  have hWopen : IsOpen W :=
    isOpen_Ioo.preimage (continuous_snd.comp continuous_subtypeVal)
  by_cases hW : W ⊆ closure D₁
  · left
    refine ⟨⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1, by norm_num, by norm_num, by norm_num,
      by norm_num, by norm_num, fun p hp ↦ hW hp.2⟩
  · right
    obtain ⟨q, hqW, hqnot⟩ := not_subset.mp hW
    have hVopen : IsOpen (W \ closure D₁) := hWopen.sdiff isClosed_closure
    obtain ⟨O, hOopen, hOeq⟩ := isOpen_induced_iff.mp hVopen
    have hqO : q.val ∈ O := by
      have : q ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ ⟨hqW, hqnot⟩
      exact this
    obtain ⟨ε₀, hε₀, hε₀O⟩ := Metric.isOpen_iff.mp hOopen q.val hqO
    set ε : ℝ := min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) / 2
    have hq1 : -1 < q.val.2 := hqW.1
    have hq2 : q.val.2 < 1 := hqW.2
    have hε_pos : 0 < ε := by
      have : 0 < min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) :=
        lt_min hε₀ (lt_min (by linarith) (by linarith))
      dsimp [ε]
      linarith
    have hε_lt : ε < ε₀ := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ ε₀ := min_le_left _ _
      dsimp [ε]
      linarith
    have hε_lo : -1 ≤ q.val.2 - ε := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ q.val.2 - (-1) :=
        (min_le_right _ _).trans (min_le_left _ _)
      dsimp [ε]
      linarith
    have hε_hi : q.val.2 + ε ≤ 1 := by
      have h1 : min ε₀ (min (q.val.2 - (-1)) (1 - q.val.2)) ≤ 1 - q.val.2 :=
        (min_le_right _ _).trans (min_le_right _ _)
      dsimp [ε]
      linarith
    let x : cantorSet := ⟨q.val.1, fst_mem_cantorSet q.property ⟨hq1.le, hq2.le⟩⟩
    refine ⟨x, q.val.1 - ε, q.val.1 + ε, q.val.2 - ε, q.val.2 + ε,
      by dsimp [x]; linarith, by dsimp [x]; linarith, hε_lo, by linarith, hε_hi, ?_⟩
    intro p hp
    have hpball : p.val ∈ Metric.ball q.val ε₀ := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      constructor
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.1.1, hp.1.2]
      · rw [Real.dist_eq, abs_lt]
        constructor <;> linarith [hp.2.1, hp.2.2]
    have hpV : p ∈ W \ closure D₁ := hOeq ▸ hε₀O hpball
    have hmem : p ∈ closure D₁ ∪ closure (D \ D₁) := hunion ▸ mem_univ p
    exact hmem.resolve_left hpV.2

end Conj5Carrier

end TopologyByExample
end

/-! ## Closed obstacles in the carrier recursion -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The union of composants meeting a set. -/
def saturation (S : Set carrier) : Set carrier := ⋃ x ∈ S, composant x

/-- Each set is contained in its composant saturation. -/
theorem subset_saturation (S : Set carrier) : S ⊆ saturation S :=
  fun x hx ↦ mem_iUnion₂.mpr ⟨x, hx, mem_composant_self x⟩

/-- Composant saturations are saturated. -/
theorem saturation_saturated (S : Set carrier) : ComposantSaturated (saturation S) := by
  intro x y hx hy
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨z, hz, indecomposable_carrier.mem_composant_trans hxz hy⟩

/-- Countable sets have meager composant saturations. -/
theorem isMeagre_saturation_countable {S : Set carrier} (hS : S.Countable) :
    IsMeagre (saturation S) :=
  isMeagre_biUnion hS fun x _ ↦ indecomposable_carrier.isMeagre_composant x

/-- Countable sets have sigma-compact composant saturations. -/
theorem isSigmaCompact_saturation_countable {S : Set carrier} (hS : S.Countable) :
    IsSigmaCompact (saturation S) :=
  isSigmaCompact_biUnion hS fun x _ ↦ isSigmaCompact_composant x

/-- Compact sets have sigma-compact composant saturations. -/
theorem isSigmaCompact_saturation_compact {S : Set carrier} (hS : IsCompact S) :
    IsSigmaCompact (saturation S) := by
  rw [saturation, Conj5Cantor.composantSaturation_eq_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ fun U ↦
    Conj5Cantor.isCompact_relationImage
      (Conj5Cantor.isClosed_componentRelation
        (isOpen_of_mem_countableBasis U.property).isClosed_compl) hS

/-- Sigma-compact subsets of the carrier have G-delta complements. -/
theorem isGδ_compl_of_isSigmaCompact {S : Set carrier} (hS : IsSigmaCompact S) :
    IsGδ Sᶜ := by
  obtain ⟨K, hK, rfl⟩ := hS
  rw [compl_iUnion]
  exact IsGδ.iInter fun n ↦ (hK n).isClosed.isOpen_compl.isGδ

/-- In the compact carrier, a set with G-delta complement is sigma compact. -/
theorem isSigmaCompact_of_isGδ_compl {S : Set carrier} (hS : IsGδ Sᶜ) :
    IsSigmaCompact S := by
  obtain ⟨U, hU, he⟩ := hS.eq_iInter_nat
  have hS' : S = ⋃ n, (U n)ᶜ := by
    rw [← compl_compl S, he, compl_iInter]
  rw [hS']
  exact isSigmaCompact_iUnion_of_isCompact _ fun n ↦ (hU n).isClosed_compl.isCompact

/-- Adjoining one point outside all occupied composants preserves independence. -/
theorem ComposantIndependent.insert {D : Set carrier} (hD : ComposantIndependent D)
    {r : carrier} (hr : ∀ x ∈ D, r ∉ composant x) : ComposantIndependent (insert r D) := by
  rintro x (rfl | hx) y (rfl | hy) hxy
  · rfl
  · exact False.elim (hr y hy (mem_composant_symm hxy))
  · exact False.elim (hr x hx hxy)
  · exact hD x hx y hy hxy

/-- Two transversals combine if their shared composants contain only shared points. -/
theorem ComposantIndependent.union_of_saturation {E C : Set carrier}
    (hE : ComposantIndependent E) (hC : ComposantIndependent C)
    (hCE : C ∩ saturation E ⊆ E) : ComposantIndependent (E ∪ C) := by
  intro x hx y hy hxy
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact hE x hx y hy hxy
  · exact hE x hx y (hCE ⟨hy, mem_iUnion₂.mpr ⟨x, hx, hxy⟩⟩) hxy
  · exact hE x (hCE ⟨hx, mem_iUnion₂.mpr ⟨y, hy, mem_composant_symm hxy⟩⟩) y hy hxy
  · exact hC x hx y hy hxy

/-- A local graph curve has a closed trace on the carrier. -/
theorem isClosed_curveTrace {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ) :
    IsClosed ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) :=
  J.isCompact_curve.isClosed.preimage continuous_subtypeVal

/-- The trace of a local graph curve is nowhere dense in the carrier. -/
theorem isNowhereDense_curveTrace {Δ : Set (ℝ × ℝ)} (J : LocalCurve Δ) :
    IsNowhereDense ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) := by
  apply (isClosed_curveTrace J).isNowhereDense_iff.mpr
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro p hp
  have hpJ := interior_subset hp
  have hpy := J.height p.val hpJ
  let x : cantorSet := ⟨p.val.1, fst_mem_cantorSet p.property ⟨hpy.1.le, hpy.2.le⟩⟩
  obtain ⟨O, hO, hOeq⟩ := isOpen_induced_iff.mp
    (isOpen_interior (s := (Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve))
  have hpO : p.val ∈ O := by
    change p ∈ Subtype.val ⁻¹' O
    rw [hOeq]
    exact hp
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.mp hO p.val hpO
  let lo : ℝ := max (-1) (p.val.2 - ε)
  let hi : ℝ := min 1 (p.val.2 + ε)
  have hlo : lo < p.val.2 := max_lt hpy.1 (by linarith)
  have hhi : p.val.2 < hi := lt_min hpy.2 (by linarith)
  obtain ⟨y, hyJ, hy⟩ := ((J.countable_fibre x).dense_compl (𝕜 := ℝ)).exists_mem_open
    isOpen_Ioo (nonempty_Ioo.mpr (hlo.trans hhi))
  have hylo : -1 < y := (le_max_left _ _).trans_lt hy.1
  have hyhi : y < 1 := hy.2.trans_le (min_le_left _ _)
  let q := verticalPoint x ⟨y, hylo.le, hyhi.le⟩
  have hqball : q.val ∈ Metric.ball p.val ε := by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    constructor
    · simpa [q, verticalPoint, x] using hε
    · rw [Real.dist_eq, abs_lt]
      have ha : p.val.2 - ε < y := (le_max_right _ _).trans_lt hy.1
      have hb : y < p.val.2 + ε := hy.2.trans_le (min_le_right _ _)
      change -ε < y - p.val.2 ∧ y - p.val.2 < ε
      constructor <;> linarith
  have hq : q ∈ interior ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve) :=
    hOeq ▸ hεO hqball
  apply hyJ
  have hqJ : q ∈ (Subtype.val : carrier → ℝ × ℝ) ⁻¹' J.curve := interior_subset hq
  exact hqJ

/-- A compact composant transversal has nowhere-dense sections in the retained band. -/
theorem isNowhereDense_verticalSection {S : Set carrier} (hSc : IsCompact S)
    (hSi : ComposantIndependent S) (x : cantorSet) :
    IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈
      ((Subtype.val : carrier → ℝ × ℝ) '' S) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)} := by
  let F := {y : ℝ | ((x : ℝ), y) ∈
    ((Subtype.val : carrier → ℝ × ℝ) '' S) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)}
  have hFc : IsClosed F :=
    ((hSc.image continuous_subtypeVal).isClosed.inter (isClosed_univ.prod isClosed_Icc)).preimage
      (continuous_const.prodMk continuous_id)
  have hFs : F.Subsingleton := by
    intro y hy z hz
    obtain ⟨⟨p, hp, hpe⟩, _, hyband⟩ := hy
    obtain ⟨⟨q, hq, hqe⟩, _, hzband⟩ := hz
    have hpv : p = verticalPoint x ⟨y, hyband⟩ := Subtype.ext hpe
    have hqv : q = verticalPoint x ⟨z, hzband⟩ := Subtype.ext hqe
    have he := hSi p hp q hq (by
      rw [hpv, hqv]
      exact verticalPoint_mem_composant x _ _)
    exact congrArg Prod.snd (hpe.symm.trans ((congrArg Subtype.val he).trans hqe))
  exact hFc.isNowhereDense_iff.mpr
    (interior_eq_empty_iff_dense_compl.mpr (hFs.countable.dense_compl (𝕜 := ℝ)))

end TopologyByExample.Conj5Carrier
end

/-! ## Cantor witnesses at a carrier construction stage -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Base points of the countably many exceptional vertical composants. -/
def exceptionalSeed : Set carrier :=
  (fun x : cantorSet ↦ verticalPoint x ⟨0, by norm_num⟩) '' exceptionalCoordinates

/-- The exceptional seed is countable. -/
theorem countable_exceptionalSeed : exceptionalSeed.Countable :=
  countable_exceptionalCoordinates.image _

/-- The countable dense transversal used throughout the recursion. -/
structure Core where
  /-- The literal set of core points. -/
  points : Set carrier
  /-- The core is countable. -/
  countable : points.Countable
  /-- The core is dense in the continuum. -/
  dense : Dense points
  /-- Distinct core points belong to distinct composants. -/
  independent : ComposantIndependent points
  /-- Core points avoid all exceptional composants. -/
  avoids : ∀ x ∈ points, ∀ y ∈ exceptionalSeed, x ∉ composant y

/-- Such a core is actually obtained by countable choice in the open basis. -/
theorem nonempty_core : Nonempty Core := by
  obtain ⟨D, hDc, hDd, hDi, hDE⟩ :=
    exists_countable_dense_independent indecomposable_carrier countable_exceptionalSeed
  exact ⟨⟨D, hDc, hDd, hDi, hDE⟩⟩

/-- A nonconstant coloring after deleting finitely many core points. -/
structure Coloring (D : Set carrier) where
  /-- The deleted finite set. -/
  deleted : Set carrier
  /-- Deletion is finite. -/
  finite : deleted.Finite
  /-- Only core points are deleted. -/
  deleted_subset : deleted ⊆ D
  /-- The first color. -/
  red : Set carrier
  /-- The first color consists of surviving core points. -/
  red_subset : red ⊆ D \ deleted
  /-- Both colors occur. -/
  red_nonempty : red.Nonempty
  /-- The second color occurs. -/
  blue_nonempty : (D \ (deleted ∪ red)).Nonempty

/-- The second color of a finite-puncture coloring. -/
def Coloring.blue {D : Set carrier} (c : Coloring D) : Set carrier :=
  D \ (c.deleted ∪ c.red)

/-- The two colors together are exactly the surviving core. -/
theorem Coloring.colors_union {D : Set carrier} (c : Coloring D) :
    c.red ∪ c.blue = D \ c.deleted := by
  ext x
  constructor
  · rintro (hx | hx)
    · exact c.red_subset hx
    · exact ⟨hx.1, fun h ↦ hx.2 (Or.inl h)⟩
  · intro hx
    by_cases hr : x ∈ c.red
    · exact Or.inl hr
    · exact Or.inr ⟨hx.1, fun h ↦ h.elim hx.2 hr⟩

/-- A compact perfect transversal retained by the recursion. -/
structure CantorPiece (D : Set carrier) where
  /-- The underlying compact set. -/
  points : Set carrier
  /-- The set is nonempty. -/
  nonempty : points.Nonempty
  /-- The set is compact. -/
  compact : IsCompact points
  /-- The set has no isolated points. -/
  perfect : Perfect points
  /-- The set is totally disconnected. -/
  disconnected : IsTotallyDisconnected points
  /-- Its core trace is dense in it. -/
  dense_trace : points ⊆ closure (D ∩ points)
  /-- Its union with the core remains a composant transversal. -/
  independent : ComposantIndependent (D ∪ points)
  /-- Its composant saturation is meager. -/
  meagre : IsMeagre (saturation points)

/-- Two sequences of opposite colors converge to a point in the witness set. -/
def ColorWitness {D : Set carrier} (c : Coloring D) (C : Set carrier) : Prop :=
  ∃ (r : carrier) (a b : ℕ → carrier), r ∈ C ∧
    (∀ n, a n ∈ c.red ∩ C) ∧ (∀ n, b n ∈ c.blue ∩ C) ∧
    Tendsto a atTop (𝓝 r) ∧ Tendsto b atTop (𝓝 r)

/-- Construct a Cantor coloring witness avoiding the previous obstacles off the core. -/
theorem exists_cantor_witness {ι : Type*} [Countable ι]
    (D : Core) (c : Coloring D.points) {A : Set carrier}
    (hAs : ComposantSaturated A) (hAm : IsMeagre A) (hAc : IsSigmaCompact A)
    (hDA : saturation D.points ⊆ A) (hEA : exceptionalSeed ⊆ A)
    (J : ι → LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D.points)) :
    ∃ C : CantorPiece D.points,
      Disjoint C.points c.deleted ∧ ColorWitness c C.points ∧
      C.points ∩ A ⊆ D.points ∧
      ∀ i, C.points ∩ ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (J i).curve) ⊆ D.points := by
  let H := (D.points \ c.deleted) ∪
    {p : carrier | p ∉ A ∧ ∀ i, p.val ∉ (J i).curve}
  have hH : IsPreconnected H := isPreconnected_residual_of_saturated hAs hAm hAc
    (fun x hx ↦ hEA ⟨x, hx, rfl⟩) J c.finite
  have hDsub : D.points ⊆ A := (subset_saturation D.points).trans hDA
  have hHP : Disjoint H c.deleted := by
    apply disjoint_left.mpr
    intro x hx hxP
    rcases hx with hx | hx
    · exact hx.2 hxP
    · exact hx.1 (hDsub (c.deleted_subset hxP))
  have hred : c.red ⊆ H := c.red_subset.trans subset_union_left
  have hblue : c.blue ⊆ H := by
    intro x hx
    exact Or.inl ⟨hx.1, fun h ↦ hx.2 (Or.inl h)⟩
  have hHd : H ⊆ closure (c.red ∪ c.blue) := by
    rw [c.colors_union, (D.dense.sdiff_finite c.finite).closure_eq]
    exact subset_univ H
  obtain ⟨r, a, b, hr, ha, hb, har, hbr, hTc, hTcnt, hTH⟩ :=
    exists_compact_color_witness hH hred hblue c.red_nonempty c.blue_nonempty hHd
  let T := insert r (range a ∪ range b)
  let B := A ∪ ⋃ i, (Subtype.val : carrier → ℝ × ℝ) ⁻¹' (J i).curve
  have hBσ : IsGδ Bᶜ := by
    rw [compl_union, compl_iUnion]
    exact (isGδ_compl_of_isSigmaCompact hAc).inter
      (IsGδ.iInter fun i ↦ (isClosed_curveTrace (J i)).isOpen_compl.isGδ)
  have hBm : IsMeagre B := hAm.union
    (isMeagre_iUnion fun i ↦ (isNowhereDense_curveTrace (J i)).isMeagre)
  have hTB : T ∩ B ⊆ D.points := by
    rintro x ⟨hx, hxB⟩
    rcases hTH hx with hx | hx
    · exact hx.1
    · rcases hxB with hxA | hxJ
      · exact False.elim (hx.1 hxA)
      · obtain ⟨i, hi⟩ := mem_iUnion.mp hxJ
        exact False.elim (hx.2 i hi)
  have hDT : D.points ∪ T ⊆ insert r D.points := by
    rintro x (hx | rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩)
    · exact Or.inr hx
    · exact mem_insert _ _
    · exact Or.inr (c.red_subset (ha n)).1
    · exact Or.inr (hb n).1
  have hInd : ComposantIndependent (D.points ∪ T) := by
    rcases hr with hr | hr
    · apply D.independent.mono
      intro x hx
      rcases hDT hx with rfl | hx
      · exact hr.1
      · exact hx
    · apply (D.independent.insert ?_).mono hDT
      intro x hx hrx
      exact hr.1 (hDA (mem_iUnion₂.mpr ⟨x, hx, hrx⟩))
  obtain ⟨C, hCn, hCc, hCp, hCt, hTC, hCU, hCD, hCi, hCB, hCm, _⟩ :=
    Conj5Cantor.exists_relative_composant_cantor indecomposable_carrier
      D.dense hTc hTcnt ⟨r, mem_insert r _⟩ c.finite.isClosed.isOpen_compl
      (fun x hx hxP ↦ hHP.notMem_of_mem_left (hTH hx) hxP) hBσ hBm hTB hInd
  have hCind : ComposantIndependent (D.points ∪ C) :=
    D.independent.union_of_saturation hCi
      (fun x hx ↦ hCB ⟨hx.1, Or.inl (hDA hx.2)⟩)
  refine ⟨⟨C, hCn, hCc, hCp, hCt, hCD, hCind, hCm⟩,
    disjoint_left.mpr (fun x hx ↦ hCU hx), ?_, ?_, ?_⟩
  · exact ⟨r, a, b, hTC (mem_insert r _),
      fun n ↦ ⟨ha n, hTC (Or.inr (Or.inl ⟨n, rfl⟩))⟩,
      fun n ↦ ⟨hb n, hTC (Or.inr (Or.inr ⟨n, rfl⟩))⟩, har, hbr⟩
  · exact fun x hx ↦ hCB ⟨hx.1, Or.inl hx.2⟩
  · exact fun i x hx ↦ hCB ⟨hx.1, Or.inr (mem_iUnion.mpr ⟨i, hx.2⟩)⟩

end TopologyByExample.Conj5Carrier
end

/-! ## The simultaneous Cantor and graph stage -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- A core subset locally dense in a retained strip rectangle. -/
def GoodTrace (D : Set carrier) : Type :=
  {δ : Set carrier // δ ⊆ D ∧ MillerCH.IsLocallyDenseInStrip δ}

/-- The constructed data retained at one ordinal stage. -/
structure StagePair (D : Set carrier) where
  /-- The compact coloring witness. -/
  cantor : CantorPiece D
  /-- The separating graph curve. -/
  curve : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' D)

/-- One countable stage simultaneously constructs the coloring witness and the graph curve. -/
theorem exists_stage {ι : Type*} [Countable ι] (D : Core) (c : Coloring D.points)
    (δ : GoodTrace D.points) (old : ι → StagePair D.points) :
    ∃ out : StagePair D.points,
      Disjoint out.cantor.points c.deleted ∧ ColorWitness c out.cantor.points ∧
      (∀ i, out.cantor.points ∩ saturation (old i).cantor.points ⊆ D.points) ∧
      (∀ i, out.cantor.points ∩
        ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (old i).curve.curve) ⊆ D.points) ∧
      (out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' out.cantor.points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val) ∧
      (∀ i, out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (old i).cantor.points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val) ∧
      Disjoint out.curve.curve ((Subtype.val : carrier → ℝ × ℝ) '' (D.points \ δ.val)) := by
  classical
  let base := saturation (D.points ∪ exceptionalSeed)
  let A := base ∪ ⋃ i, saturation (old i).cantor.points
  have hbasec : IsSigmaCompact base :=
    isSigmaCompact_saturation_countable (D.countable.union countable_exceptionalSeed)
  have hAs : ComposantSaturated A := by
    intro x y hx hy
    rcases hx with hx | hx
    · exact Or.inl (saturation_saturated _ hx hy)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact Or.inr (mem_iUnion.mpr ⟨i, saturation_saturated _ hi hy⟩)
  have hAm : IsMeagre A :=
    (isMeagre_saturation_countable (D.countable.union countable_exceptionalSeed)).union
      (isMeagre_iUnion fun i ↦ (old i).cantor.meagre)
  have hAc : IsSigmaCompact A := by
    apply isSigmaCompact_of_isGδ_compl
    rw [compl_union, compl_iUnion]
    exact (isGδ_compl_of_isSigmaCompact hbasec).inter
      (IsGδ.iInter fun i ↦ isGδ_compl_of_isSigmaCompact
        (isSigmaCompact_saturation_compact (old i).cantor.compact))
  have hDA : saturation D.points ⊆ A := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    exact Or.inl (mem_iUnion₂.mpr ⟨y, Or.inl hy, hxy⟩)
  have hEA : exceptionalSeed ⊆ A := fun x hx ↦
    Or.inl (subset_saturation _ (Or.inr hx))
  obtain ⟨C, hCP, hCw, hCA, hCJ⟩ :=
    exists_cantor_witness D c hAs hAm hAc hDA hEA (fun i ↦ (old i).curve)
  let allC : Option ι → CantorPiece D.points := fun i ↦ i.elim C (fun i ↦ (old i).cantor)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  let K : ℕ → Set (ℝ × ℝ) := fun n ↦
    ((Subtype.val : carrier → ℝ × ℝ) '' (allC (e n)).points) ∩ (univ ×ˢ Icc (-1 : ℝ) 1)
  have hKc (n : ℕ) : IsClosed (K n) :=
    ((allC (e n)).compact.image continuous_subtypeVal).isClosed.inter
      (isClosed_univ.prod isClosed_Icc)
  have hKK (n : ℕ) : K n ⊆ carrier := by
    rintro x ⟨⟨y, _, rfl⟩, _⟩
    exact y.property
  have hthin (n : ℕ) (x : cantorSet) :
      IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈ K n} :=
    isNowhereDense_verticalSection (allC (e n)).compact
      ((allC (e n)).independent.mono subset_union_right) x
  let H := (Subtype.val : carrier → ℝ × ℝ) '' (D.points \ δ.val)
  have hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ.val) H := by
    apply disjoint_left.mpr
    rintro x ⟨p, hp, rfl⟩ ⟨q, hq, heq⟩
    exact hq.2 (Subtype.val_injective heq ▸ hp)
  obtain ⟨x, l, r, lo, hi, hl, hr, hlo, hlt, hhi, hdense⟩ := δ.property.2
  obtain ⟨J, hJH, _, hJK⟩ := exists_localCurve_compact
    (D.countable.mono δ.property.1) ((D.countable.mono sdiff_subset).image _)
    hδH K hKc hKK hthin x hl hr hlo hlt hhi hdense
  have hJC (i : Option ι) :
      J.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (allC i).points) ⊆
        (Subtype.val : carrier → ℝ × ℝ) '' δ.val := by
    obtain ⟨n, hn⟩ := he i
    intro p hp
    apply (hJK n).2
    refine ⟨hp.1, ?_⟩
    change p ∈ ((Subtype.val : carrier → ℝ × ℝ) '' (allC (e n)).points) ∩ _
    rw [hn]
    exact ⟨hp.2, trivial, (J.height _ hp.1).1.le, (J.height _ hp.1).2.le⟩
  refine ⟨⟨C, J.mono (image_mono δ.property.1)⟩, hCP, hCw, ?_, hCJ,
    hJC none, (fun i ↦ hJC (some i)), hJH⟩
  intro i p hp
  exact hCA ⟨hp.1, Or.inr (mem_iUnion.mpr ⟨i, hp.2⟩)⟩

end TopologyByExample.Conj5Carrier
end

/-! ## Enumerating the carrier requirements under CH -/

noncomputable section
open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The type of all subsets of the countable core, viewed in the ambient continuum. -/
def Core.Subsets (D : Core) : Type := {S : Set carrier // S ⊆ D.points}

/-- There are at most continuum many core subsets. -/
theorem Core.cardinal_subsets (D : Core) : #D.Subsets ≤ 𝔠 := by
  have : Countable D.points := D.countable.to_subtype
  let code : D.Subsets → Set D.points := fun S ↦ Subtype.val ⁻¹' S.val
  have hi : Function.Injective code := by
    intro S T he
    apply Subtype.ext
    ext x
    constructor
    · intro hx
      have hh : (⟨x, S.property hx⟩ : D.points) ∈ code S := hx
      rw [he] at hh
      exact hh
    · intro hx
      have hh : (⟨x, T.property hx⟩ : D.points) ∈ code T := hx
      rw [← he] at hh
      exact hh
  calc
    #D.Subsets ≤ #(Set D.points) := Cardinal.mk_le_of_injective hi
    _ = 2 ^ #D.points := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- There are at most continuum many finite-puncture coloring requirements. -/
theorem cardinal_coloring (D : Core) : #(Coloring D.points) ≤ 𝔠 := by
  let code : Coloring D.points → D.Subsets × D.Subsets := fun c ↦
    (⟨c.deleted, c.deleted_subset⟩, ⟨c.red, c.red_subset.trans sdiff_subset⟩)
  have hi : Function.Injective code := by
    intro c d he
    have h₁ : c.deleted = d.deleted := congrArg (fun q : D.Subsets × D.Subsets ↦ q.1.val) he
    have h₂ : c.red = d.red := congrArg (fun q : D.Subsets × D.Subsets ↦ q.2.val) he
    cases c
    cases d
    cases h₁
    cases h₂
    rfl
  calc
    #(Coloring D.points) ≤ #(D.Subsets × D.Subsets) := Cardinal.mk_le_of_injective hi
    _ = #D.Subsets * #D.Subsets := by simp only [Cardinal.mk_prod, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' D.cardinal_subsets D.cardinal_subsets
    _ = 𝔠 := continuum_mul_self

/-- There are at most continuum many trace requirements. -/
theorem cardinal_trace (D : Core) : #(GoodTrace D.points) ≤ 𝔠 := by
  let f : GoodTrace D.points → D.Subsets := fun δ ↦ ⟨δ.val, δ.property.1⟩
  have hi : Function.Injective f := by
    intro x y he
    exact Subtype.ext (congrArg (fun S : D.Subsets ↦ S.val) he)
  exact (Cardinal.mk_le_of_injective hi).trans D.cardinal_subsets

/-- Every dense core has a nonconstant coloring. -/
theorem nonempty_coloring (D : Core) : Nonempty (Coloring D.points) := by
  have hn : ¬D.points.Subsingleton := by
    intro hs
    have hu : (univ : Set carrier).Subsingleton := D.dense.closure_eq ▸ hs.closure
    obtain ⟨x, y, hxy⟩ := exists_pair_ne carrier
    exact hxy (hu (mem_univ x) (mem_univ y))
  obtain ⟨x, hx, y, hy, hxy⟩ := not_subsingleton_iff.mp hn
  refine ⟨⟨∅, finite_empty, empty_subset _, {x}, ?_, singleton_nonempty x, ?_⟩⟩
  · rintro z rfl
    exact ⟨hx, notMem_empty _⟩
  · exact ⟨y, hy, fun h ↦ h.elim (notMem_empty y) (fun he ↦ hxy he.symm)⟩

/-- The entire core is locally dense in a retained strip rectangle. -/
theorem nonempty_trace (D : Core) : Nonempty (GoodTrace D.points) := by
  refine ⟨⟨D.points, subset_rfl, ⟨0, zero_mem_cantorSet⟩, -1, 1, -1, 1,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩⟩
  exact fun p _ ↦ D.dense p

/-- Under CH, every nonempty type of cardinal at most continuum has an ordinal enumeration. -/
theorem exists_omegaOne_enumeration {Y : Type} [Nonempty Y] (hY : #Y ≤ 𝔠)
    (hCH : continuum.{0} = aleph 1) : ∃ f : OmegaOne → Y, Function.Surjective f := by
  have hc : #Y ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact hY
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH supplies the coloring enumeration required by the recursion. -/
theorem exists_color_enumeration (D : Core) (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → Coloring D.points, Function.Surjective f := by
  have := nonempty_coloring D
  exact exists_omegaOne_enumeration (cardinal_coloring D) hCH

/-- CH supplies the trace enumeration required by the recursion. -/
theorem exists_trace_enumeration (D : Core) (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → GoodTrace D.points, Function.Surjective f := by
  have := nonempty_trace D
  exact exists_omegaOne_enumeration (cardinal_trace D) hCH

end TopologyByExample.Conj5Carrier
end

/-! ## The transfinite carrier construction -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The compatibility conditions imposed at one stage. -/
structure StageValid {ι : Type*} {D : Set carrier} (c : Coloring D) (δ : GoodTrace D)
    (old : ι → StagePair D) (out : StagePair D) : Prop where
  /-- The new Cantor avoids the deleted core points. -/
  avoids_deleted : Disjoint out.cantor.points c.deleted
  /-- The new Cantor detects the requested coloring. -/
  witness : ColorWitness c out.cantor.points
  /-- New noncore points avoid all previously occupied composants. -/
  avoids_composants : ∀ i, out.cantor.points ∩ saturation (old i).cantor.points ⊆ D
  /-- New noncore points avoid all previous curves. -/
  avoids_curves : ∀ i, out.cantor.points ∩
    ((Subtype.val : carrier → ℝ × ℝ) ⁻¹' (old i).curve.curve) ⊆ D
  /-- The new curve has the required trace on the new Cantor. -/
  trace_self : out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' out.cantor.points) ⊆
    (Subtype.val : carrier → ℝ × ℝ) '' δ.val
  /-- The new curve has the required trace on previous Cantors. -/
  trace_old : ∀ i, out.curve.curve ∩ ((Subtype.val : carrier → ℝ × ℝ) '' (old i).cantor.points) ⊆
    (Subtype.val : carrier → ℝ × ℝ) '' δ.val
  /-- No unwanted core point lies on the curve. -/
  avoids_core : Disjoint out.curve.curve ((Subtype.val : carrier → ℝ × ℝ) '' (D \ δ.val))

/-- The valid next stage exists for any countable history. -/
theorem exists_valid_stage {ι : Type*} [Countable ι] (D : Core) (c : Coloring D.points)
    (δ : GoodTrace D.points) (old : ι → StagePair D.points) :
    ∃ out, StageValid c δ old out := by
  obtain ⟨out, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := exists_stage D c δ old
  exact ⟨out, h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩

/-- A valid stage exists after all predecessors of any countable ordinal. -/
theorem exists_ordinal_stage (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne)
    (old : ∀ b, b < a → StagePair D.points) :
    ∃ out, StageValid (colors a) (traces a) (fun b : Iio a ↦ old b.val b.property) out := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact exists_valid_stage D (colors a) (traces a) _

/-- The actual transfinite sequence of Cantor pieces and curves. -/
def stages (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : OmegaOne → StagePair D.points :=
  wellFounded_lt.fix fun a old ↦ (exists_ordinal_stage D colors traces a old).choose

/-- Every constructed stage satisfies its compatibility conditions. -/
theorem stages_spec (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) :
    StageValid (colors a) (traces a)
      (fun b : Iio a ↦ stages D colors traces b.val) (stages D colors traces a) := by
  rw [stages, WellFounded.fix_eq]
  exact (exists_ordinal_stage D colors traces a (fun b _ ↦ stages D colors traces b)).choose_spec

/-- The planar carrier built by the recursion. -/
def carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : Set carrier :=
  D.points ∪ ⋃ a, (stages D colors traces a).cantor.points

/-- The final carrier is dense in the ambient continuum. -/
theorem dense_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) : Dense (carrierSet D colors traces) :=
  D.dense.mono subset_union_left

/-- Every Cantor piece is contained in the final carrier. -/
theorem stage_subset_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) :
    (stages D colors traces a).cantor.points ⊆ carrierSet D colors traces :=
  fun _ hx ↦ Or.inr (mem_iUnion.mpr ⟨a, hx⟩)

/-- A later and an earlier Cantor remain jointly independent with the core. -/
theorem independent_pair (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) {a b : OmegaOne} (hab : a < b) :
    ComposantIndependent
      ((D.points ∪ (stages D colors traces a).cantor.points) ∪
        (stages D colors traces b).cantor.points) := by
  apply (stages D colors traces a).cantor.independent.union_of_saturation
    ((stages D colors traces b).cantor.independent.mono subset_union_right)
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx.2
  rcases hy with hy | hy
  · left
    have he := (stages D colors traces b).cantor.independent y (Or.inl hy) x
      (Or.inr hx.1) hxy
    exact he ▸ hy
  · left
    exact (stages_spec D colors traces b).avoids_composants ⟨a, hab⟩
      ⟨hx.1, mem_iUnion₂.mpr ⟨y, hy, hxy⟩⟩

/-- The entire final carrier meets each composant at most once. -/
theorem independent_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) :
    ComposantIndependent (carrierSet D colors traces) := by
  intro x hx y hy hxy
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact D.independent x hx y hy hxy
  · obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    exact (stages D colors traces b).cantor.independent x (Or.inl hx) y (Or.inr hb) hxy
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    exact (stages D colors traces a).cantor.independent x (Or.inr ha) y (Or.inl hy) hxy
  · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb⟩ := mem_iUnion.mp hy
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact independent_pair D colors traces hab x (Or.inl (Or.inr ha)) y (Or.inr hb) hxy
    · exact (stages D colors traces a).cantor.independent x (Or.inr ha) y (Or.inr hb) hxy
    · exact independent_pair D colors traces hba x (Or.inr ha) y (Or.inl (Or.inr hb)) hxy

/-- Every constructed curve meets the core only in its prescribed trace subset. -/
theorem core_mem_of_mem_curve (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) {p : carrier}
    (hpD : p ∈ D.points) (hpJ : p.val ∈ (stages D colors traces a).curve.curve) :
    p ∈ (traces a).val := by
  by_contra hp
  exact (stages_spec D colors traces a).avoids_core.notMem_of_mem_left hpJ
    (mem_image_of_mem _ ⟨hpD, hp⟩)

/-- Every constructed curve meets the final carrier only in its prescribed trace subset. -/
theorem carrier_mem_of_mem_curve (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (a : OmegaOne) {p : carrier}
    (hpM : p ∈ carrierSet D colors traces)
    (hpJ : p.val ∈ (stages D colors traces a).curve.curve) : p ∈ (traces a).val := by
  rcases hpM with hpD | hpM
  · exact core_mem_of_mem_curve D colors traces a hpD hpJ
  · obtain ⟨b, hb⟩ := mem_iUnion.mp hpM
    rcases lt_trichotomy b a with hba | rfl | hab
    · obtain ⟨q, hq, he⟩ := (stages_spec D colors traces a).trace_old ⟨b, hba⟩
        ⟨hpJ, mem_image_of_mem _ hb⟩
      exact Subtype.val_injective he ▸ hq
    · obtain ⟨q, hq, he⟩ := (stages_spec D colors traces b).trace_self
        ⟨hpJ, mem_image_of_mem _ hb⟩
      exact Subtype.val_injective he ▸ hq
    · exact core_mem_of_mem_curve D colors traces a
        ((stages_spec D colors traces b).avoids_curves ⟨a, hab⟩ ⟨hb, hpJ⟩) hpJ

end TopologyByExample.Conj5Carrier
end

/-! ## Connectedness and core intersection of the constructed carrier -/

noncomputable section
open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Every coloring requirement has its witness in the final carrier. -/
theorem exists_witness_in_carrier (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors)
    (c : Coloring D.points) :
    ∃ C : CantorPiece D.points, C.points ⊆ carrierSet D colors traces ∧
      Disjoint C.points c.deleted ∧ ColorWitness c C.points := by
  obtain ⟨a, ha⟩ := hcolors c
  refine ⟨(stages D colors traces a).cantor, stage_subset_carrierSet D colors traces a, ?_, ?_⟩
  · simpa only [ha] using (stages_spec D colors traces a).avoids_deleted
  · simpa only [ha] using (stages_spec D colors traces a).witness

/-- Finite deletion from the core leaves the final carrier connected. -/
theorem isPreconnected_carrier_sdiff (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors)
    {P : Set carrier} (hP : P.Finite) (hPD : P ⊆ D.points) :
    IsPreconnected (carrierSet D colors traces \ P) := by
  intro U V hU hV hcover hUne hVne
  by_contra hdis
  have hDP : Dense (D.points \ P) := D.dense.sdiff_finite hP
  obtain ⟨x, hxD, hxU⟩ := hDP.exists_mem_open hU (hUne.mono inter_subset_right)
  obtain ⟨y, hyD, hyV⟩ := hDP.exists_mem_open hV (hVne.mono inter_subset_right)
  let R := (D.points \ P) ∩ U
  have hR : R ⊆ D.points \ P := inter_subset_left
  have hblue : (D.points \ (P ∪ R)).Nonempty := by
    refine ⟨y, hyD.1, ?_⟩
    rintro (hyP | hyR)
    · exact hyD.2 hyP
    · exact hdis ⟨y, ⟨Or.inl hyD.1, hyD.2⟩, hyR.2, hyV⟩
  let c : Coloring D.points := ⟨P, hP, hPD, R, hR, ⟨x, hxD, hxU⟩, hblue⟩
  obtain ⟨C, hCM, hCP, r, a, b, hrC, ha, hb, har, hbr⟩ :=
    exists_witness_in_carrier D colors traces hcolors c
  have hCS : C.points ⊆ carrierSet D colors traces \ P :=
    fun z hz ↦ ⟨hCM hz, hCP.notMem_of_mem_left hz⟩
  have haU (n : ℕ) : a n ∈ U := (ha n).1.2
  have hbV (n : ℕ) : b n ∈ V := by
    apply (hcover (hCS (hb n).2)).resolve_left
    intro hnU
    exact (hb n).1.2 (Or.inr ⟨⟨(hb n).1.1,
      fun hnP ↦ (hb n).1.2 (Or.inl hnP)⟩, hnU⟩)
  rcases hcover (hCS hrC) with hrU | hrV
  · obtain ⟨n, hn⟩ := (hbr.eventually (hU.mem_nhds hrU)).exists
    exact hdis ⟨b n, hCS (hb n).2, hn, hbV n⟩
  · obtain ⟨n, hn⟩ := (har.eventually (hV.mem_nhds hrV)).exists
    exact hdis ⟨a n, hCS (ha n).2, haU n, hn⟩

/-- The final carrier is connected when every coloring is handled. -/
theorem isPreconnected_carrierSet (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (hcolors : Function.Surjective colors) :
    IsPreconnected (carrierSet D colors traces) := by
  simpa only [sdiff_empty] using
    isPreconnected_carrier_sdiff D colors traces hcolors finite_empty (empty_subset _)

/-- Each composant intersection with the carrier is countable. -/
theorem countable_composant_inter (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (q : carrier) :
    (carrierSet D colors traces ∩ composant q).Countable := by
  apply Set.Subsingleton.countable
  intro x hx y hy
  exact independent_carrierSet D colors traces x hx.1 y hy.1
    (indecomposable_carrier.mem_composant_trans (mem_composant_symm hx.2) hy.2)

/-- Every nondegenerate connected carrier subset is dense in the ambient continuum. -/
theorem dense_connected_subset (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) {S : Set carrier}
    (hSM : S ⊆ carrierSet D colors traces) (hS : IsPreconnected S)
    (hSn : ¬S.Subsingleton) : Dense S :=
  dense_of_countable_composant_intersections (countable_composant_inter D colors traces)
    hSM hS hSn

/-- Two nondegenerate connected carrier subsets intersect in the core. -/
theorem connected_sets_intersect_core (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (htraces : Function.Surjective traces)
    {S T : Set carrier} (hSM : S ⊆ carrierSet D colors traces)
    (hTM : T ⊆ carrierSet D colors traces) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) : (S ∩ T ∩ D.points).Nonempty := by
  have hSd := dense_connected_subset D colors traces hSM hS hSn
  have hTd := dense_connected_subset D colors traces hTM hT hTn
  let R := S ∩ D.points
  rcases exists_locallyDense_of_dense_partition D.dense R inter_subset_right with hR | hB
  · obtain ⟨a, ha⟩ := htraces ⟨R, inter_subset_right, hR⟩
    obtain ⟨p, hpJ, hpT⟩ :=
      (stages D colors traces a).curve.separating_carrier.inter_nonempty hT hTd
    have hpR := carrier_mem_of_mem_curve D colors traces a (hTM hpT) hpJ
    change p ∈ (traces a).val at hpR
    rw [ha] at hpR
    exact ⟨p, ⟨hpR.1, hpT⟩, hpR.2⟩
  · obtain ⟨a, ha⟩ := htraces ⟨D.points \ R, sdiff_subset, hB⟩
    obtain ⟨p, hpJ, hpS⟩ :=
      (stages D colors traces a).curve.separating_carrier.inter_nonempty hS hSd
    have hpB := carrier_mem_of_mem_curve D colors traces a (hSM hpS) hpJ
    change p ∈ (traces a).val at hpB
    rw [ha] at hpB
    exact False.elim (hpB.2 ⟨hpS, hpB.1⟩)

/-- The core-intersection property expressed for subsets of the carrier subtype. -/
theorem subtype_connected_sets_intersect_core (D : Core)
    (colors : OmegaOne → Coloring D.points) (traces : OmegaOne → GoodTrace D.points)
    (htraces : Function.Surjective traces)
    (S T : Set (carrierSet D colors traces)) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ ((Subtype.val : carrierSet D colors traces → carrier) ⁻¹' D.points)).Nonempty := by
  have hSm : (Subtype.val '' S : Set carrier) ⊆ carrierSet D colors traces := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hTm : (Subtype.val '' T : Set carrier) ⊆ carrierSet D colors traces := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hSi : ¬(Subtype.val '' S : Set carrier).Subsingleton := by
    intro h
    exact hSn fun x hx y hy ↦ Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  have hTi : ¬(Subtype.val '' T : Set carrier).Subsingleton := by
    intro h
    exact hTn fun x hx y hy ↦ Subtype.ext (h (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  obtain ⟨p, ⟨⟨x, hx, hxp⟩, ⟨y, hy, hyp⟩⟩, hpD⟩ :=
    connected_sets_intersect_core D colors traces htraces hSm hTm
      (hS.image Subtype.val continuous_subtypeVal.continuousOn)
      (hT.image Subtype.val continuous_subtypeVal.continuousOn) hSi hTi
  have hxy : x = y := Subtype.ext (hxp.trans hyp.symm)
  refine ⟨x, ⟨hx, hxy ▸ hy⟩, ?_⟩
  change x.val ∈ D.points
  rw [hxp]
  exact hpD

end TopologyByExample.Conj5Carrier
end

/-! ## The constructed CH carrier with compact coloring witnesses -/

noncomputable section
open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

namespace CantorPiece

variable {D : Set carrier} (C : CantorPiece D)

instance : Nonempty C.points := C.nonempty.to_subtype

instance : CompactSpace C.points := isCompact_iff_compactSpace.mp C.compact

instance : TotallyDisconnectedSpace C.points :=
  totallyDisconnectedSpace_subtype_iff.mpr C.disconnected

instance : PerfectSpace C.points := by
  constructor
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype C.points x U).mp hU
  obtain ⟨y, ⟨hyV, hyC⟩, hyx⟩ :=
    preperfect_iff_nhds.mp C.perfect.preperfect x.val x.property V hV
  exact ⟨⟨y, hyC⟩, ⟨hVU hyV, mem_univ _⟩, fun he ↦ hyx (congrArg Subtype.val he)⟩

/-- The core points within the Cantor piece. -/
def coreTrace : Set C.points := (Subtype.val : C.points → carrier) ⁻¹' D

/-- The core trace is dense in the Cantor piece. -/
theorem dense_coreTrace : Dense C.coreTrace := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  intro x
  have he : (Subtype.val : C.points → carrier) '' C.coreTrace = D ∩ C.points := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨hq, q.property⟩
    · intro hp
      exact ⟨⟨p, hp.2⟩, hp.1, rfl⟩
  rw [he]
  exact C.dense_trace x.property

/-- The core trace is countable whenever the core is countable. -/
theorem countable_coreTrace (hD : D.Countable) : C.coreTrace.Countable :=
  hD.preimage Subtype.val_injective

end CantorPiece

/-- A fixed actual choice of the countable dense independent core. -/
def core : Core := Classical.choice nonempty_core

/-- The coloring enumeration supplied by CH. -/
def colorEnumeration (hCH : continuum.{0} = aleph 1) : OmegaOne → Coloring core.points :=
  (exists_color_enumeration core hCH).choose

/-- The trace enumeration supplied by CH. -/
def traceEnumeration (hCH : continuum.{0} = aleph 1) : OmegaOne → GoodTrace core.points :=
  (exists_trace_enumeration core hCH).choose

/-- The actual planar carrier produced under CH. -/
def constructedSet (hCH : continuum.{0} = aleph 1) : Set carrier :=
  carrierSet core (colorEnumeration hCH) (traceEnumeration hCH)

/-- The fixed core is contained in the constructed carrier. -/
theorem core_subset_constructedSet (hCH : continuum.{0} = aleph 1) :
    core.points ⊆ constructedSet hCH := subset_union_left

/-- The constructed carrier is dense in the ambient continuum. -/
theorem dense_constructedSet (hCH : continuum.{0} = aleph 1) : Dense (constructedSet hCH) :=
  dense_carrierSet core _ _

/-- The constructed carrier meets every composant at most once. -/
theorem independent_constructedSet (hCH : continuum.{0} = aleph 1) :
    ComposantIndependent (constructedSet hCH) := independent_carrierSet core _ _

/-- The constructed carrier is connected. -/
theorem isPreconnected_constructedSet (hCH : continuum.{0} = aleph 1) :
    IsPreconnected (constructedSet hCH) :=
  isPreconnected_carrierSet core _ _ (exists_color_enumeration core hCH).choose_spec

/-- The constructed carrier remains connected after finite core deletion. -/
theorem isPreconnected_constructedSet_sdiff (hCH : continuum.{0} = aleph 1)
    {P : Set carrier} (hP : P.Finite) (hPD : P ⊆ core.points) :
    IsPreconnected (constructedSet hCH \ P) :=
  isPreconnected_carrier_sdiff core _ _ (exists_color_enumeration core hCH).choose_spec hP hPD

/-- Every nonconstant finite-puncture coloring has an actual compact witness in the carrier. -/
theorem exists_constructed_witness (hCH : continuum.{0} = aleph 1)
    (c : Coloring core.points) :
    ∃ C : CantorPiece core.points, C.points ⊆ constructedSet hCH ∧
      Disjoint C.points c.deleted ∧ ColorWitness c C.points :=
  exists_witness_in_carrier core _ _ (exists_color_enumeration core hCH).choose_spec c

/-- Connected nondegenerate subsets of the actual carrier meet in the core. -/
theorem constructed_core_intersection (hCH : continuum.{0} = aleph 1)
    (S T : Set (constructedSet hCH)) (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ ((Subtype.val : constructedSet hCH → carrier) ⁻¹' core.points)).Nonempty :=
  subtype_connected_sets_intersect_core core _ _
    (exists_trace_enumeration core hCH).choose_spec S T hS hT hSn hTn

end TopologyByExample.Conj5Carrier
end

end

end _Consolidated_003
