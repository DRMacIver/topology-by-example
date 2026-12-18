/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle029
public import TopologyByExample.Theorems.TinyBundle031
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# Iterated hairy compactum direct limit

Given a compact Hausdorff space `Y` and a compact Hausdorff pointed space `(F, f₀)`, the hairy
extension `Hairy Y F f₀` equips `Y × F` with the topology where every punctured fibre
`{y} × (F \ {f₀})` is open with its subspace topology from `F`, while a basic neighbourhood of
`(y, f₀)` takes a neighbourhood `O ∋ f₀` in `{y} × F` together with all full fibres `{z} × F` for
`z` in a punctured neighbourhood `W \ {y}` in `Y`.

`Hairy Y F f₀` is compact Hausdorff and preserves complete normality (`T₅`), connectedness, local
connectedness, arc connectedness, total path disconnectedness, and sequential discreteness, while
embedding `Y` as a closed nowhere-dense retract whenever `f₀` is not isolated in `F`.

Iterating `Hairy` `ω` times and taking the direct limit `Space Y F f₀` yields a σ-compact,
non-compact, meagre, Hausdorff space that preserves complete normality (`T₅`), connectedness, local
connectedness, arc connectedness, total path disconnectedness, and sequential discreteness, fails
the countable chain condition whenever `Y` is uncountable, and retracts continuously onto `Y`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.HairyColimit

/-- Underlying type of one hairy extension step `Hairy Y F f₀`. -/
@[ext]
structure Hairy (Y F : Type*) (_f₀ : F) where
  /-- Base coordinate in `Y`. -/
  fst : Y
  /-- Fibre coordinate in `F`. -/
  snd : F

/-- Projection of `Hairy Y F f₀` back onto `Y`. -/
def hairyProj {Y F : Type*} {f₀ : F} (p : Hairy Y F f₀) : Y := p.fst

/-- Inclusion of `Y` as the base `Y × {f₀}` of `Hairy Y F f₀`. -/
def hairyBase {Y F : Type*} (f₀ : F) (y : Y) : Hairy Y F f₀ := ⟨y, f₀⟩

/-- Inclusion of the fibre over `y : Y` into `Hairy Y F f₀`. -/
def hairyFiber {Y F : Type*} (f₀ : F) (y : Y) (t : F) : Hairy Y F f₀ := ⟨y, t⟩

/-- The hairy topology on `Hairy Y F f₀`. -/
instance instTopologicalSpaceHairy {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    (f₀ : F) : TopologicalSpace (Hairy Y F f₀) where
  IsOpen U :=
    (∀ y : Y, IsOpen {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ U}) ∧
    (∀ y : Y, (⟨y, f₀⟩ : Hairy Y F f₀) ∈ U →
      ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ ∀ z ∈ W, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∈ U)
  isOpen_univ :=
    ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun y ↦ (hU.1 y).inter (hV.1 y), fun y ⟨hyU, hyV⟩ ↦ ?_⟩
    obtain ⟨W₁, hW₁o, hyW₁, hW₁⟩ := hU.2 y hyU
    obtain ⟨W₂, hW₂o, hyW₂, hW₂⟩ := hV.2 y hyV
    exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hyW₁, hyW₂⟩,
      fun z ⟨hz1, hz2⟩ hzy t ↦ ⟨hW₁ z hz1 hzy t, hW₂ z hz2 hzy t⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun y ↦ ?_, fun y ⟨U, hUS, hyU⟩ ↦ ?_⟩
    · have heq : {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ ⋃₀ S} =
          ⋃ U ∈ S, {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ U} := by
        ext t; simp only [mem_ofPred_eq, mem_sUnion, mem_iUnion, exists_prop]
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 y
    · obtain ⟨W, hWo, hyW, hW⟩ := (hS U hUS).2 y hyU
      exact ⟨W, hWo, hyW, fun z hz hzy t ↦ ⟨U, hUS, hW z hz hzy t⟩⟩

theorem isOpen_hairy_iff {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] {f₀ : F}
    {U : Set (Hairy Y F f₀)} :
    IsOpen U ↔ (∀ y : Y, IsOpen {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ U}) ∧
      (∀ y : Y, (⟨y, f₀⟩ : Hairy Y F f₀) ∈ U →
        ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ ∀ z ∈ W, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∈ U) :=
  Iff.rfl

/-- Basic open neighbourhood around `⟨y, f₀⟩` determined by `W ∋ y` and `O ∋ f₀`. -/
def hairyBasic {Y F : Type*} (f₀ : F) (y : Y) (W : Set Y) (O : Set F) : Set (Hairy Y F f₀) :=
  {p | (p.fst = y ∧ p.snd ∈ O) ∨ (p.fst ∈ W ∧ p.fst ≠ y)}

theorem isOpen_hairyBasic {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] [T1Space Y]
    {f₀ : F} {y : Y} {W : Set Y} {O : Set F} (hWo : IsOpen W) (hyW : y ∈ W) (hOo : IsOpen O) :
    IsOpen (hairyBasic f₀ y W O) := by
  rw [isOpen_hairy_iff]
  refine ⟨fun z ↦ ?_, fun z hz ↦ ?_⟩
  · by_cases hzy : z = y
    · subst hzy
      have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ hairyBasic f₀ z W O} = O := by
        ext t; simp only [hairyBasic, mem_ofPred_eq, true_and, ne_eq, not_true_eq_false, and_false,
          or_false]
      rw [heq]; exact hOo
    · by_cases hzW : z ∈ W
      · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ hairyBasic f₀ y W O} = Set.univ := by
          ext t; simp only [hairyBasic, ne_eq, mem_ofPred_eq, hzy, false_and, hzW,
              not_false_eq_true, and_self, or_true, ofPred_true, mem_univ]
        rw [heq]; exact isOpen_univ
      · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ hairyBasic f₀ y W O} = ∅ := by
          ext t; simp only [hairyBasic, ne_eq, mem_ofPred_eq, hzy, false_and, hzW,
              not_false_eq_true, and_true, or_self, ofPred_false, mem_empty_iff_false]
        rw [heq]; exact isOpen_empty
  · rcases hz with ⟨rfl, _⟩ | ⟨hzW, hzy⟩
    · exact ⟨W, hWo, hyW, fun u hu huy t ↦ Or.inr ⟨hu, huy⟩⟩
    · exact ⟨W \ {y}, hWo.sdiff isClosed_singleton, ⟨hzW, hzy⟩,
        fun u ⟨huW, huy⟩ _ t ↦ Or.inr ⟨huW, huy⟩⟩

/-- Open subset lying in a single punctured fibre `{y} × O` with `f₀ ∉ O`. -/
def hairySlice {Y F : Type*} (f₀ : F) (y : Y) (O : Set F) : Set (Hairy Y F f₀) :=
  {p | p.fst = y ∧ p.snd ∈ O}

theorem isOpen_hairySlice {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    {f₀ : F} {y : Y} {O : Set F} (hOo : IsOpen O) (hf₀ : f₀ ∉ O) :
    IsOpen (hairySlice f₀ y O) := by
  rw [isOpen_hairy_iff]
  refine ⟨fun z ↦ ?_, fun z ⟨_, hzO⟩ ↦ (hf₀ hzO).elim⟩
  by_cases hzy : z = y
  · subst hzy
    have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ hairySlice f₀ z O} = O := by
      ext t; simp only [hairySlice, mem_ofPred_eq, true_and]
    rw [heq]; exact hOo
  · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ hairySlice f₀ y O} = ∅ := by
      ext t; simp only [hairySlice, mem_ofPred_eq, hzy, false_and, ofPred_false,
          mem_empty_iff_false]
    rw [heq]; exact isOpen_empty

theorem continuous_hairyProj {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] (f₀ : F) :
    Continuous (hairyProj (Y := Y) (F := F) (f₀ := f₀)) := by
  rw [continuous_def]
  intro W hWo
  rw [isOpen_hairy_iff]
  refine ⟨fun y ↦ ?_, fun y hyW ↦ ⟨W, hWo, hyW, fun z hzW _ _ ↦ hzW⟩⟩
  by_cases hyW : y ∈ W
  · have heq : {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ hairyProj ⁻¹' W} = Set.univ := by
      ext t; simp only [mem_preimage, hairyProj, hyW, ofPred_true, mem_univ]
    rw [heq]; exact isOpen_univ
  · have heq : {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ hairyProj ⁻¹' W} = ∅ := by
      ext t; simp only [mem_preimage, hairyProj, hyW, ofPred_false, mem_empty_iff_false]
    rw [heq]; exact isOpen_empty

theorem isEmbedding_hairyFiber {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] [T1Space Y]
    (f₀ : F) (y : Y) : IsEmbedding (hairyFiber (Y := Y) f₀ y) := by
  refine ⟨⟨?_⟩, fun t₁ t₂ h ↦ congrArg Hairy.snd h⟩
  ext O
  constructor
  · intro hOo
    refine ⟨hairyBasic f₀ y Set.univ O, isOpen_hairyBasic isOpen_univ trivial hOo, ?_⟩
    ext t; simp only [hairyBasic, mem_univ, ne_eq, true_and, preimage_ofPred_eq, hairyFiber,
        not_true_eq_false, or_false, ofPred_mem_eq]
  · rintro ⟨U, hUo, rfl⟩
    exact (isOpen_hairy_iff.mp hUo).1 y

theorem isEmbedding_hairyBase {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    (f₀ : F) : IsEmbedding (hairyBase (Y := Y) f₀) := by
  refine ⟨⟨?_⟩, fun y₁ y₂ h ↦ congrArg Hairy.fst h⟩
  ext W
  constructor
  · intro hWo
    exact ⟨hairyProj ⁻¹' W, hWo.preimage (continuous_hairyProj f₀), rfl⟩
  · rintro ⟨U, hUo, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro y hyU
    obtain ⟨W, hWo, hyW, hW⟩ := (isOpen_hairy_iff.mp hUo).2 y hyU
    refine Filter.mem_of_superset (hWo.mem_nhds hyW) fun z hzW ↦ ?_
    by_cases hzy : z = y
    · exact hzy ▸ hyU
    · exact hW z hzW hzy f₀

instance instT2SpaceHairy {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [T2Space Y] [T2Space F] (f₀ : F) : T2Space (Hairy Y F f₀) := by
  constructor
  intro ⟨y₁, t₁⟩ ⟨y₂, t₂⟩ hne
  by_cases hy : y₁ = y₂
  · subst hy
    have ht : t₁ ≠ t₂ := fun h ↦ hne (Hairy.ext rfl h)
    obtain ⟨O₁, O₂, hO₁o, hO₂o, ht₁, ht₂, hdisj⟩ := t2_separation ht
    by_cases h1 : t₁ = f₀
    · have hf0O2 : f₀ ∉ O₂ := fun h ↦ disjoint_left.mp hdisj (h1 ▸ ht₁) h
      refine ⟨hairyBasic f₀ y₁ Set.univ O₁, hairySlice f₀ y₁ O₂,
        isOpen_hairyBasic isOpen_univ trivial hO₁o, isOpen_hairySlice hO₂o hf0O2,
        Or.inl ⟨rfl, ht₁⟩, ⟨rfl, ht₂⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro ⟨z, t⟩ (⟨_, htO1⟩ | ⟨_, hzy⟩) ⟨hz, htO2⟩
      · exact disjoint_left.mp hdisj htO1 htO2
      · exact hzy hz
    · have hO₁' : IsOpen (O₁ \ {f₀}) := hO₁o.sdiff isClosed_singleton
      have ht₁' : t₁ ∈ O₁ \ {f₀} := ⟨ht₁, h1⟩
      refine ⟨hairySlice f₀ y₁ (O₁ \ {f₀}), hairyBasic f₀ y₁ Set.univ O₂,
        isOpen_hairySlice hO₁' (fun h ↦ h.2 rfl), isOpen_hairyBasic isOpen_univ trivial hO₂o,
        ⟨rfl, ht₁'⟩, Or.inl ⟨rfl, ht₂⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro ⟨z, t⟩ ⟨hz, htO1, _⟩ (⟨_, htO2⟩ | ⟨_, hzy⟩)
      · exact disjoint_left.mp hdisj htO1 htO2
      · exact hzy hz
  · obtain ⟨W₁, W₂, hW₁o, hW₂o, hy₁, hy₂, hdisj⟩ := t2_separation hy
    refine ⟨hairyProj ⁻¹' W₁, hairyProj ⁻¹' W₂,
      hW₁o.preimage (continuous_hairyProj f₀), hW₂o.preimage (continuous_hairyProj f₀),
      hy₁, hy₂, hdisj.preimage _⟩

instance instCompactSpaceHairy {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] (f₀ : F) : CompactSpace (Hairy Y F f₀) := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  have hbase : ∀ y : Y, ∃ (i : ι) (W : Set Y), IsOpen W ∧ y ∈ W ∧
      (∀ z ∈ W, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∈ U i) := by
    intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ ⟨y, f₀⟩))
    obtain ⟨W, hWo, hyW, hW⟩ := (isOpen_hairy_iff.mp (hUo i)).2 y hi
    exact ⟨i, W, hWo, hyW, hW⟩
  choose i_of W hWo hyW hW using hbase
  have hYcov : (Set.univ : Set Y) ⊆ ⋃ y : Y, W y := fun y _ ↦ mem_iUnion.mpr ⟨y, hyW y⟩
  obtain ⟨S, hScov⟩ := isCompact_univ.elim_finite_subcover W hWo hYcov
  have hfib : ∀ y : Y, ∃ t : Finset ι, ∀ x : F, (⟨y, x⟩ : Hairy Y F f₀) ∈ ⋃ i ∈ t, U i := by
    intro y
    have hfcov : (Set.univ : Set F) ⊆ ⋃ i : ι, hairyFiber f₀ y ⁻¹' U i := fun x _ ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ ⟨y, x⟩))
      exact mem_iUnion.mpr ⟨i, hi⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun i ↦ hairyFiber f₀ y ⁻¹' U i)
      (fun i ↦ (isOpen_hairy_iff.mp (hUo i)).1 y) hfcov
    exact ⟨t, fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (ht (mem_univ x))
      obtain ⟨hit, hmem⟩ := mem_iUnion.mp hi
      exact mem_biUnion hit hmem⟩
  choose tf htf using hfib
  classical
  refine ⟨S.image i_of ∪ S.biUnion tf, fun ⟨z, x⟩ _ ↦ ?_⟩
  by_cases hzS : z ∈ S
  · obtain ⟨i, hit, hmem⟩ := mem_iUnion₂.mp (htf z x)
    exact mem_biUnion (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨z, hzS, hit⟩)) hmem
  · obtain ⟨y, hyS, hzWy⟩ := mem_iUnion₂.mp (hScov (mem_univ z))
    have hzy : z ≠ y := fun h ↦ hzS (h ▸ hyS)
    exact mem_biUnion (Finset.mem_union_left _ (Finset.mem_image_of_mem i_of hyS))
      (hW y z hzWy hzy x)

theorem isClosedEmbedding_hairyBase {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [T2Space Y] [T2Space F] (f₀ : F) :
    IsClosedEmbedding (hairyBase (Y := Y) f₀) :=
  (isEmbedding_hairyBase f₀).continuous.isClosedEmbedding (isEmbedding_hairyBase f₀).injective

theorem isClosedEmbedding_hairyFiber {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) (y : Y) :
    IsClosedEmbedding (hairyFiber (Y := Y) f₀ y) :=
  (isEmbedding_hairyFiber f₀ y).continuous.isClosedEmbedding
    (isEmbedding_hairyFiber f₀ y).injective

private theorem hairy_base_nhds_avoid {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace F] [T2Space F] {f₀ : F}
    {A B : Set (Hairy Y F f₀)} (hBA : Disjoint A (closure B))
    {U₀ : Set Y} (hU₀o : IsOpen U₀) {y : Y} (hyA : (⟨y, f₀⟩ : Hairy Y F f₀) ∈ A) (hyU : y ∈ U₀) :
    ∃ (W : Set Y) (O : Set F),
      IsOpen W ∧ y ∈ W ∧ W ⊆ U₀ ∧ IsOpen O ∧ f₀ ∈ O ∧
      Disjoint (closure O) {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ B} ∧
      (∀ z ∈ W, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∉ B) := by
  have hnot : (⟨y, f₀⟩ : Hairy Y F f₀) ∉ closure B := disjoint_left.mp hBA hyA
  have hGo : IsOpen (closure B)ᶜ := isClosed_closure.isOpen_compl
  have hGB : Disjoint (closure B)ᶜ B := disjoint_compl_left.mono_right subset_closure
  obtain ⟨W, hWo, hyW, hW⟩ := (isOpen_hairy_iff.mp hGo).2 y hnot
  have hO0 : IsOpen {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ (closure B)ᶜ} :=
    (isOpen_hairy_iff.mp hGo).1 y
  obtain ⟨K, ⟨hKn, hKc⟩, hKsub⟩ := (closed_nhds_basis f₀).mem_iff.mp (hO0.mem_nhds hnot)
  obtain ⟨O, hOK, hOo, hf0O⟩ := mem_nhds_iff.mp hKn
  refine ⟨W ∩ U₀, O, hWo.inter hU₀o, ⟨hyW, hyU⟩, inter_subset_right, hOo, hf0O, ?_, ?_⟩
  · rw [Set.disjoint_left]
    intro t htO htB
    exact disjoint_left.mp hGB (hKsub (closure_minimal hOK hKc htO)) htB
  · intro z ⟨hzW, _⟩ hzy t htB
    exact disjoint_left.mp hGB (hW z hzW hzy t) htB

private theorem hairy_base_closure_miss {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [T1Space F] {f₀ : F}
    {A₀ : Set Y} {B : Set (Hairy Y F f₀)}
    {WA : ∀ y ∈ A₀, Set Y} {OA : ∀ y ∈ A₀, Set F}
    (hOAdisj : ∀ y (hy : y ∈ A₀),
      Disjoint (closure (OA y hy)) {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ B})
    (hWAdisj : ∀ y (hy : y ∈ A₀), ∀ z ∈ WA y hy, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∉ B)
    {w : Y} {t : F} (htf0 : t ≠ f₀) (hwtB : (⟨w, t⟩ : Hairy Y F f₀) ∈ B) :
    (⟨w, t⟩ : Hairy Y F f₀) ∉
      closure (⋃ (y : Y) (hy : y ∈ A₀), hairyBasic f₀ y (WA y hy) (OA y hy)) := by
  intro hcl
  have hslice_o : IsOpen (hairySlice f₀ w ({f₀}ᶜ)) :=
    isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
  by_cases hwA0 : w ∈ A₀
  · have hnot : t ∉ closure (OA w hwA0) := fun h ↦ disjoint_left.mp (hOAdisj w hwA0) h hwtB
    let O' : Set F := (closure (OA w hwA0))ᶜ ∩ ({f₀}ᶜ)
    have hO'o : IsOpen O' := isClosed_closure.isOpen_compl.inter isClosed_singleton.isOpen_compl
    obtain ⟨p, ⟨hpf, hpO'⟩, hpU⟩ :=
      mem_closure_iff.mp hcl (hairySlice f₀ w O') (isOpen_hairySlice hO'o (fun h ↦ h.2 rfl))
        ⟨rfl, hnot, htf0⟩
    obtain ⟨y, hy, hpBy⟩ := mem_iUnion₂.mp hpU
    rcases hpBy with ⟨hpy, hpOA⟩ | ⟨hpWA, hpy⟩
    · have hyw : y = w := hpy.symm.trans hpf
      subst hyw
      exact hpO'.1 (subset_closure hpOA)
    · exact hWAdisj y hy w (hpf ▸ hpWA) (hpf ▸ hpy) t hwtB
  · obtain ⟨p, ⟨hpf, _⟩, hpU⟩ := mem_closure_iff.mp hcl _ hslice_o ⟨rfl, htf0⟩
    obtain ⟨y, hy, hpBy⟩ := mem_iUnion₂.mp hpU
    rcases hpBy with ⟨hpy, _⟩ | ⟨hpWA, hpy⟩
    · exact hwA0 ((hpy.symm.trans hpf) ▸ hy)
    · exact hWAdisj y hy w (hpf ▸ hpWA) (hpf ▸ hpy) t hwtB

private theorem hairy_fiber_sep {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace F] [T2Space Y] [T2Space F] [CompletelyNormalSpace F] {f₀ : F}
    {A B : Set (Hairy Y F f₀)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B)) (w : Y) :
    ∃ (Uw Vw : Set F), IsOpen Uw ∧ IsOpen Vw ∧ f₀ ∉ Uw ∧ f₀ ∉ Vw ∧
      {t : F | t ≠ f₀ ∧ (⟨w, t⟩ : Hairy Y F f₀) ∈ A} ⊆ Uw ∧
      {t : F | t ≠ f₀ ∧ (⟨w, t⟩ : Hairy Y F f₀) ∈ B} ⊆ Vw ∧
      Disjoint Uw Vw := by
  let Aw : Set F := {t : F | t ≠ f₀ ∧ (⟨w, t⟩ : Hairy Y F f₀) ∈ A}
  let Bw : Set F := {t : F | t ≠ f₀ ∧ (⟨w, t⟩ : Hairy Y F f₀) ∈ B}
  have hAwBw : Disjoint (closure Aw) Bw := by
    rw [Set.disjoint_left]
    intro t htcl htBw
    have hmem : hairyFiber f₀ w t ∈ closure A := by
      have h1 : hairyFiber f₀ w t ∈ closure (hairyFiber f₀ w '' Aw) := by
        rw [(isClosedEmbedding_hairyFiber f₀ w).closure_image_eq Aw]
        exact mem_image_of_mem _ htcl
      exact closure_mono (by rintro _ ⟨s, hs, rfl⟩; exact hs.2) h1
    exact disjoint_left.mp hAB hmem htBw.2
  have hBwAw : Disjoint Aw (closure Bw) := by
    rw [Set.disjoint_left]
    intro t htAw htcl
    have hmem : hairyFiber f₀ w t ∈ closure B := by
      have h1 : hairyFiber f₀ w t ∈ closure (hairyFiber f₀ w '' Bw) := by
        rw [(isClosedEmbedding_hairyFiber f₀ w).closure_image_eq Bw]
        exact mem_image_of_mem _ htcl
      exact closure_mono (by rintro _ ⟨s, hs, rfl⟩; exact hs.2) h1
    exact disjoint_left.mp hBA htAw.2 hmem
  obtain ⟨Uw, Vw, hUwo, hVwo, hAwUw, hBwVw, hdisj⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hAwBw hBwAw)
  exact ⟨Uw \ {f₀}, Vw \ {f₀}, hUwo.sdiff isClosed_singleton, hVwo.sdiff isClosed_singleton,
    fun h ↦ h.2 rfl, fun h ↦ h.2 rfl, fun t ht ↦ ⟨hAwUw ht, ht.1⟩, fun t ht ↦ ⟨hBwVw ht, ht.1⟩,
    hdisj.mono sdiff_subset sdiff_subset⟩

/-- `Hairy Y F f₀` is completely normal whenever `Y` and `F` are compact Hausdorff and completely
normal. -/
theorem hairy_completelyNormal {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [T2Space Y] [CompletelyNormalSpace Y]
    [CompactSpace F] [T2Space F] [CompletelyNormalSpace F] (f₀ : F) :
    CompletelyNormalSpace (Hairy Y F f₀) := by
  refine ⟨fun {A B} hAB hBA ↦ separatedNhds_iff_disjoint.mp ?_⟩
  let A₀ : Set Y := {y | (⟨y, f₀⟩ : Hairy Y F f₀) ∈ A}
  let B₀ : Set Y := {y | (⟨y, f₀⟩ : Hairy Y F f₀) ∈ B}
  have hA0B0 : Disjoint (closure A₀) B₀ := by
    rw [Set.disjoint_left]
    intro y hycl hyB0
    have hmem : (⟨y, f₀⟩ : Hairy Y F f₀) ∈ closure A := by
      have h1 : hairyBase f₀ y ∈ closure (hairyBase f₀ '' A₀) := by
        rw [(isClosedEmbedding_hairyBase f₀).closure_image_eq A₀]
        exact mem_image_of_mem _ hycl
      exact closure_mono (by rintro _ ⟨z, hz, rfl⟩; exact hz) h1
    exact disjoint_left.mp hAB hmem hyB0
  have hB0A0 : Disjoint A₀ (closure B₀) := by
    rw [Set.disjoint_left]
    intro y hyA0 hycl
    have hmem : (⟨y, f₀⟩ : Hairy Y F f₀) ∈ closure B := by
      have h1 : hairyBase f₀ y ∈ closure (hairyBase f₀ '' B₀) := by
        rw [(isClosedEmbedding_hairyBase f₀).closure_image_eq B₀]
        exact mem_image_of_mem _ hycl
      exact closure_mono (by rintro _ ⟨z, hz, rfl⟩; exact hz) h1
    exact disjoint_left.mp hBA hyA0 hmem
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hA0U0, hB0V0, hU0V0⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hA0B0 hB0A0)
  have hA0_nhd : ∀ y ∈ A₀, ∃ (W : Set Y) (O : Set F),
      IsOpen W ∧ y ∈ W ∧ W ⊆ U₀ ∧ IsOpen O ∧ f₀ ∈ O ∧
      Disjoint (closure O) {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ B} ∧
      (∀ z ∈ W, z ≠ y → ∀ t : F, (⟨z, t⟩ : Hairy Y F f₀) ∉ B) :=
    fun y hyA0 ↦ hairy_base_nhds_avoid hBA hU₀o hyA0 (hA0U0 hyA0)
  have hB0_nhd : ∀ z ∈ B₀, ∃ (W : Set Y) (O : Set F),
      IsOpen W ∧ z ∈ W ∧ W ⊆ V₀ ∧ IsOpen O ∧ f₀ ∈ O ∧
      Disjoint (closure O) {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ A} ∧
      (∀ w ∈ W, w ≠ z → ∀ t : F, (⟨w, t⟩ : Hairy Y F f₀) ∉ A) :=
    fun z hzB0 ↦ hairy_base_nhds_avoid hAB.symm hV₀o hzB0 (hB0V0 hzB0)
  choose WA OA hWAo hyWA hWAU0 hOAo hf0OA hOAdisj hWAdisj using hA0_nhd
  choose WB OB hWBo hzWB hWBV0 hOBo hf0OB hOBdisj hWBdisj using hB0_nhd
  let U_base : Set (Hairy Y F f₀) :=
    ⋃ (y : Y) (hy : y ∈ A₀), hairyBasic f₀ y (WA y hy) (OA y hy)
  let V_base : Set (Hairy Y F f₀) :=
    ⋃ (z : Y) (hz : z ∈ B₀), hairyBasic f₀ z (WB z hz) (OB z hz)
  have hUb_o : IsOpen U_base := isOpen_iUnion fun y ↦ isOpen_iUnion fun hy ↦
    isOpen_hairyBasic (hWAo y hy) (hyWA y hy) (hOAo y hy)
  have hVb_o : IsOpen V_base := isOpen_iUnion fun z ↦ isOpen_iUnion fun hz ↦
    isOpen_hairyBasic (hWBo z hz) (hzWB z hz) (hOBo z hz)
  have hUVb_disj : Disjoint U_base V_base := by
    rw [Set.disjoint_left]
    intro ⟨w, t⟩ hwU hwV
    obtain ⟨y, hy, hmemU⟩ := mem_iUnion₂.mp hwU
    obtain ⟨z, hz, hmemV⟩ := mem_iUnion₂.mp hwV
    have hwU0 : w ∈ U₀ := by
      rcases hmemU with ⟨rfl, _⟩ | ⟨hwWA, _⟩
      · exact hA0U0 hy
      · exact hWAU0 y hy hwWA
    have hwV0 : w ∈ V₀ := by
      rcases hmemV with ⟨rfl, _⟩ | ⟨hwWB, _⟩
      · exact hB0V0 hz
      · exact hWBV0 z hz hwWB
    exact disjoint_left.mp hU0V0 hwU0 hwV0
  choose Uw Vw hUwo hVwo hf0Uw hf0Vw hAwUw hBwVw hUVw_disj using hairy_fiber_sep hAB hBA
  let U : Set (Hairy Y F f₀) :=
    U_base ∪ ((⋃ w : Y, hairySlice f₀ w (Uw w)) \ closure V_base)
  let V : Set (Hairy Y F f₀) :=
    V_base ∪ ((⋃ w : Y, hairySlice f₀ w (Vw w)) \ closure U_base)
  refine ⟨U, V,
    hUb_o.union
      ((isOpen_iUnion fun w ↦ isOpen_hairySlice (hUwo w) (hf0Uw w)).sdiff isClosed_closure),
    hVb_o.union
      ((isOpen_iUnion fun w ↦ isOpen_hairySlice (hVwo w) (hf0Vw w)).sdiff isClosed_closure),
    ?_, ?_, ?_⟩
  · intro ⟨w, t⟩ hwtA
    by_cases htf0 : t = f₀
    · subst t
      exact Or.inl (mem_iUnion₂.mpr ⟨w, hwtA, Or.inl ⟨rfl, hf0OA w hwtA⟩⟩)
    · exact Or.inr ⟨mem_iUnion.mpr ⟨w, rfl, hAwUw w ⟨htf0, hwtA⟩⟩,
        hairy_base_closure_miss hOBdisj hWBdisj htf0 hwtA⟩
  · intro ⟨w, t⟩ hwtB
    by_cases htf0 : t = f₀
    · subst t
      exact Or.inl (mem_iUnion₂.mpr ⟨w, hwtB, Or.inl ⟨rfl, hf0OB w hwtB⟩⟩)
    · exact Or.inr ⟨mem_iUnion.mpr ⟨w, rfl, hBwVw w ⟨htf0, hwtB⟩⟩,
        hairy_base_closure_miss hOAdisj hWAdisj htf0 hwtB⟩
  · rw [Set.disjoint_left]
    rintro ⟨w, t⟩ (hU1 | ⟨hU2, hnotV⟩) (hV1 | ⟨hV2, hnotU⟩)
    · exact disjoint_left.mp hUVb_disj hU1 hV1
    · exact hnotU (subset_closure hU1)
    · exact hnotV (subset_closure hV1)
    · obtain ⟨w₁, hw1, htU⟩ := mem_iUnion.mp hU2
      obtain ⟨w₂, hw2, htV⟩ := mem_iUnion.mp hV2
      dsimp only at hw1 hw2
      subst hw1; subst hw2
      exact disjoint_left.mp (hUVw_disj w) htU htV

theorem hairy_connected {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [ConnectedSpace Y] [ConnectedSpace F] [T1Space Y] (f₀ : F) :
    ConnectedSpace (Hairy Y F f₀) := by
  let y₀ : Y := Classical.arbitrary Y
  have hbase_conn : IsPreconnected (range (hairyBase (Y := Y) f₀)) := by
    rw [← image_univ]
    exact isPreconnected_univ.image _ (isEmbedding_hairyBase f₀).continuous.continuousOn
  have huniv : (Set.univ : Set (Hairy Y F f₀)) =
      ⋃ y : Y, (range (hairyBase f₀) ∪ range (hairyFiber f₀ y)) := by
    ext ⟨y, t⟩
    simp only [mem_univ, mem_iUnion, mem_union, mem_range, true_iff]
    exact ⟨y, Or.inr ⟨t, rfl⟩⟩
  have hpre : PreconnectedSpace (Hairy Y F f₀) := ⟨by
    rw [huniv]
    refine isPreconnected_iUnion ⟨⟨y₀, f₀⟩, mem_iInter.mpr fun _ ↦ Or.inl ⟨y₀, rfl⟩⟩ fun y ↦ ?_
    have hfib : IsPreconnected (range (hairyFiber (Y := Y) f₀ y)) := by
      rw [← image_univ]
      exact isPreconnected_univ.image _ (isEmbedding_hairyFiber f₀ y).continuous.continuousOn
    exact hbase_conn.union ⟨y, f₀⟩ ⟨y, rfl⟩ ⟨f₀, rfl⟩ hfib⟩
  exact { toPreconnectedSpace := hpre, toNonempty := ⟨⟨y₀, f₀⟩⟩ }

private theorem open_connected_nhd {Z : Type*} [TopologicalSpace Z] [LocallyConnectedSpace Z]
    {z : Z} {U : Set Z} (hUo : IsOpen U) (hzU : z ∈ U) :
    ∃ W : Set Z, IsOpen W ∧ z ∈ W ∧ IsConnected W ∧ W ⊆ U :=
  ⟨connectedComponentIn U z, hUo.connectedComponentIn, mem_connectedComponentIn hzU,
    ⟨⟨z, mem_connectedComponentIn hzU⟩, isPreconnected_connectedComponentIn⟩,
    connectedComponentIn_subset U z⟩

theorem hairy_locallyConnected {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [LocallyConnectedSpace Y] [LocallyConnectedSpace F] [ConnectedSpace F]
    [T1Space Y] [T1Space F] (f₀ : F) :
    LocallyConnectedSpace (Hairy Y F f₀) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro ⟨y, t⟩ U hU
  obtain ⟨U₀, hU₀U, hU₀o, hytU₀⟩ := mem_nhds_iff.mp hU
  by_cases htf0 : t = f₀
  · subst t
    obtain ⟨W₀, hW₀o, hyW₀, hW₀⟩ := (isOpen_hairy_iff.mp hU₀o).2 y hytU₀
    have hO₀o : IsOpen {s : F | (⟨y, s⟩ : Hairy Y F f₀) ∈ U₀} := (isOpen_hairy_iff.mp hU₀o).1 y
    obtain ⟨W, hWo, hyW, hWconn, hWW₀⟩ := open_connected_nhd hW₀o hyW₀
    obtain ⟨O, hOo, hf0O, hOconn, hOO₀⟩ := open_connected_nhd hO₀o hytU₀
    refine ⟨hairyBasic f₀ y W O,
      (isOpen_hairyBasic hWo hyW hOo).mem_nhds (Or.inl ⟨rfl, hf0O⟩), ?_, ?_⟩
    · have hbase_c : IsPreconnected (hairyBase f₀ '' W) :=
        hWconn.isPreconnected.image _ (isEmbedding_hairyBase f₀).continuous.continuousOn
      have hfirst : IsPreconnected (hairyBase f₀ '' W ∪ hairyFiber f₀ y '' O) :=
        hbase_c.union ⟨y, f₀⟩ ⟨y, hyW, rfl⟩ ⟨f₀, hf0O, rfl⟩
          (hOconn.isPreconnected.image _ (isEmbedding_hairyFiber f₀ y).continuous.continuousOn)
      have heq : hairyBasic f₀ y W O =
          (hairyBase f₀ '' W ∪ hairyFiber f₀ y '' O) ∪
            ⋃ z : {z : Y // z ∈ W ∧ z ≠ y},
              (hairyBase f₀ '' W ∪ range (hairyFiber f₀ z.val)) := by
        ext ⟨z, s⟩
        simp only [hairyBasic, mem_ofPred_eq, mem_union, mem_image, mem_iUnion, mem_range]
        constructor
        · rintro (⟨rfl, hsO⟩ | ⟨hzW, hzy⟩)
          · exact Or.inl (Or.inr ⟨s, hsO, rfl⟩)
          · exact Or.inr ⟨⟨z, hzW, hzy⟩, Or.inr ⟨s, rfl⟩⟩
        · rintro ((⟨w, hwW, h⟩ | ⟨s', hs'O, h⟩) | ⟨⟨w, hwW, hwy⟩, (⟨u, huW, h⟩ | ⟨s', h⟩)⟩)
          · rcases Hairy.mk.inj h with ⟨rfl, rfl⟩
            by_cases hwy : w = y
            · subst hwy; exact Or.inl ⟨rfl, hf0O⟩
            · exact Or.inr ⟨hwW, hwy⟩
          · rcases Hairy.mk.inj h with ⟨rfl, rfl⟩
            exact Or.inl ⟨rfl, hs'O⟩
          · rcases Hairy.mk.inj h with ⟨rfl, rfl⟩
            by_cases huy : u = y
            · subst huy; exact Or.inl ⟨rfl, hf0O⟩
            · exact Or.inr ⟨huW, huy⟩
          · rcases Hairy.mk.inj h with ⟨rfl, rfl⟩
            exact Or.inr ⟨hwW, hwy⟩
      rw [heq]
      by_cases hne : Nonempty {z : Y // z ∈ W ∧ z ≠ y}
      · refine hfirst.union ⟨y, f₀⟩ (Or.inl ⟨y, hyW, rfl⟩)
          (mem_iUnion.mpr ⟨Classical.arbitrary _, Or.inl ⟨y, hyW, rfl⟩⟩) ?_
        refine isPreconnected_iUnion
          ⟨⟨y, f₀⟩, mem_iInter.mpr fun _ ↦ Or.inl ⟨y, hyW, rfl⟩⟩ fun z ↦ ?_
        have hfib : IsPreconnected (range (hairyFiber (Y := Y) f₀ z.val)) := by
          rw [← image_univ]
          exact isPreconnected_univ.image _
            (isEmbedding_hairyFiber f₀ z.val).continuous.continuousOn
        exact hbase_c.union ⟨z.val, f₀⟩ ⟨z.val, z.property.1, rfl⟩ ⟨f₀, rfl⟩ hfib
      · have hemp : (⋃ z : {z : Y // z ∈ W ∧ z ≠ y},
            (hairyBase f₀ '' W ∪ range (hairyFiber f₀ z.val))) = ∅ := by
          rw [eq_empty_iff_forall_notMem]
          intro p hp
          obtain ⟨z, _⟩ := mem_iUnion.mp hp
          exact hne ⟨z⟩
        simpa only [ne_eq, hemp, empty_subset, sup_of_le_left] using hfirst
    · rintro ⟨z, s⟩ (⟨rfl, hsO⟩ | ⟨hzW, hzy⟩)
      · exact hU₀U (hOO₀ hsO)
      · exact hU₀U (hW₀ z (hWW₀ hzW) hzy s)
  · have hO₀o : IsOpen ({s : F | (⟨y, s⟩ : Hairy Y F f₀) ∈ U₀} \ {f₀}) :=
      ((isOpen_hairy_iff.mp hU₀o).1 y).sdiff isClosed_singleton
    obtain ⟨O, hOo, htO, hOconn, hOO₀⟩ := open_connected_nhd hO₀o ⟨hytU₀, htf0⟩
    have hf0O : f₀ ∉ O := fun h ↦ (hOO₀ h).2 rfl
    refine ⟨hairySlice f₀ y O, (isOpen_hairySlice hOo hf0O).mem_nhds ⟨rfl, htO⟩, ?_, ?_⟩
    · have heq : hairySlice f₀ y O = hairyFiber f₀ y '' O := by
        ext ⟨z, s⟩
        simp only [hairySlice, hairyFiber, mem_ofPred_eq, mem_image]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨s, h2, Hairy.ext h1.symm rfl⟩,
          fun ⟨s', hs', h⟩ ↦ ⟨(congrArg Hairy.fst h).symm, (Hairy.mk.inj h).2 ▸ hs'⟩⟩
      rw [heq]
      exact hOconn.isPreconnected.image _ (isEmbedding_hairyFiber f₀ y).continuous.continuousOn
    · rintro ⟨z, s⟩ ⟨rfl, hsO⟩
      exact hU₀U (hOO₀ hsO).1

theorem hairy_arcConnected {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [InjectivelyPathConnectedSpace Y] [InjectivelyPathConnectedSpace F]
    [T2Space Y] [T2Space F] (f₀ : F) :
    InjectivelyPathConnectedSpace (Hairy Y F f₀) := by
  constructor
  intro ⟨y₁, t₁⟩ ⟨y₂, t₂⟩ hne
  have h1 : ArcJoined (⟨y₁, t₁⟩ : Hairy Y F f₀) ⟨y₁, f₀⟩ :=
    ArcJoined.map (InjectivelyPathConnectedSpace.exists_injective_path t₁ f₀)
      (isEmbedding_hairyFiber f₀ y₁).continuous (isEmbedding_hairyFiber f₀ y₁).injective
  have h2 : ArcJoined (⟨y₁, f₀⟩ : Hairy Y F f₀) ⟨y₂, f₀⟩ :=
    ArcJoined.map (InjectivelyPathConnectedSpace.exists_injective_path y₁ y₂)
      (isEmbedding_hairyBase f₀).continuous (isEmbedding_hairyBase f₀).injective
  have h3 : ArcJoined (⟨y₂, f₀⟩ : Hairy Y F f₀) ⟨y₂, t₂⟩ :=
    ArcJoined.map (InjectivelyPathConnectedSpace.exists_injective_path f₀ t₂)
      (isEmbedding_hairyFiber f₀ y₂).continuous (isEmbedding_hairyFiber f₀ y₂).injective
  exact ((h1.trans h2).trans h3) hne

theorem hairy_totallyPathDisconnected {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [TotallyPathDisconnectedSpace Y] [TotallyPathDisconnectedSpace F] [T1Space Y] (f₀ : F) :
    TotallyPathDisconnectedSpace (Hairy Y F f₀) := by
  constructor
  intro ⟨y₁, t₁⟩ ⟨y₂, t₂⟩ hjoined
  obtain ⟨γ⟩ := hjoined
  have hy : y₁ = y₂ := TotallyPathDisconnectedSpace.eq_of_joined y₁ y₂
    ⟨γ.map (continuous_hairyProj f₀)⟩
  subst hy
  have hconst : ∀ s : unitInterval, (γ s).fst = y₁ := fun s ↦ by
    have hγ' := (γ.subpath 0 s).map (continuous_hairyProj f₀)
    have heq := TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨hγ'⟩
    simpa only [hairyProj, γ.source] using heq.symm
  let γF : Path t₁ t₂ :=
    { toFun := fun s ↦ (γ s).snd
      continuous_toFun := by
        rw [(isEmbedding_hairyFiber f₀ y₁).continuous_iff]
        have heq : hairyFiber f₀ y₁ ∘ (fun s ↦ (γ s).snd) = γ := by
          funext s
          exact Hairy.ext (hconst s).symm rfl
        rw [heq]
        exact γ.continuous
      source' := by simp only [Path.source]
      target' := by simp only [Path.target] }
  have ht : t₁ = t₂ := TotallyPathDisconnectedSpace.eq_of_joined t₁ t₂ ⟨γF⟩
  exact Hairy.ext rfl ht

theorem hairy_sequentiallyDiscrete {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [SequentiallyDiscreteSpace Y] [SequentiallyDiscreteSpace F] [T1Space Y] (f₀ : F) :
    SequentiallyDiscreteSpace (Hairy Y F f₀) := by
  constructor
  intro u ⟨y, t⟩ hu
  have hy : ∀ᶠ k in atTop, (u k).fst = y :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (hairyProj ∘ u) y
      ((continuous_hairyProj f₀).continuousAt.tendsto.comp hu)
  have ht : Tendsto (fun k ↦ (u k).snd) atTop (𝓝 t) := by
    rw [(isEmbedding_hairyFiber f₀ y).tendsto_nhds_iff]
    refine hu.congr' ?_
    filter_upwards [hy] with k hk
    exact Hairy.ext hk rfl
  have hte : ∀ᶠ k in atTop, (u k).snd = t :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun k ↦ (u k).snd) t ht
  filter_upwards [hy, hte] with k h1 h2
  exact Hairy.ext h1 h2

theorem hairy_interior_base_eq_empty {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    {f₀ : F} (hni : ¬IsOpen ({f₀} : Set F)) :
    interior (range (hairyBase (Y := Y) f₀)) = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro p hp
  obtain ⟨U, hUs, hUo, hpU⟩ := mem_interior.mp hp
  obtain ⟨y, rfl⟩ := hUs hpU
  have hOo : IsOpen {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ U} := (isOpen_hairy_iff.mp hUo).1 y
  have heq : {t : F | (⟨y, t⟩ : Hairy Y F f₀) ∈ U} = {f₀} := by
    ext t
    simp only [mem_ofPred_eq, mem_singleton_iff]
    constructor
    · intro htU
      obtain ⟨z, hz⟩ := hUs htU
      exact (congrArg Hairy.snd hz).symm
    · rintro rfl
      exact hpU
  exact hni (heq ▸ hOo)

/-- Stage type for the `N`-th iterated hairy extension. -/
@[ext]
structure Stage (Y F : Type*) (_f₀ : F) (N : ℕ) where
  /-- Base coordinate in `Y`. -/
  base : Y
  /-- First `N` hair coordinates in `F`. -/
  coords : Fin N → F

/-- Bijection `Stage Y F f₀ (N + 1) ≃ Hairy (Stage Y F f₀ N) F f₀`. -/
def splitStage {Y F : Type*} (f₀ : F) (N : ℕ) :
    Stage Y F f₀ (N + 1) ≃ Hairy (Stage Y F f₀ N) F f₀ where
  toFun p := ⟨⟨p.base, fun i ↦ p.coords i.castSucc⟩, p.coords (Fin.last N)⟩
  invFun q := ⟨q.fst.base, fun i ↦ Fin.lastCases q.snd q.fst.coords i⟩
  left_inv p := Stage.ext rfl (funext fun i ↦ by refine Fin.lastCases ?_ ?_ i <;> simp)
  right_inv q := by
    rcases q with ⟨⟨y, g⟩, t⟩
    exact Hairy.ext (Stage.ext rfl (funext fun i ↦ by simp)) (by simp)

/-- Inductively defined iterated hairy topology on `Stage Y F f₀ N`. -/
@[instance_reducible]
def stageTop (Y F : Type*) [TopologicalSpace Y] [TopologicalSpace F] (f₀ : F) :
    ∀ N : ℕ, TopologicalSpace (Stage Y F f₀ N)
  | 0 => TopologicalSpace.induced Stage.base inferInstance
  | N + 1 =>
    letI : TopologicalSpace (Stage Y F f₀ N) := stageTop Y F f₀ N
    TopologicalSpace.induced (splitStage f₀ N) (instTopologicalSpaceHairy f₀)

instance instTopologicalSpaceStage {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    (f₀ : F) (N : ℕ) : TopologicalSpace (Stage Y F f₀ N) :=
  stageTop Y F f₀ N

/-- `Stage Y F f₀ 0` is homeomorphic to `Y`. -/
def stageZeroHomeomorph {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] (f₀ : F) :
    Stage Y F f₀ 0 ≃ₜ Y where
  toFun p := p.base
  invFun y := ⟨y, Fin.elim0⟩
  left_inv _ := Stage.ext rfl (funext fun i ↦ i.elim0)
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr continuous_id

/-- `Stage Y F f₀ (N + 1)` is homeomorphic to `Hairy (Stage Y F f₀ N) F f₀`. -/
def stageSuccHomeomorph {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F] (f₀ : F) (N : ℕ) :
    Stage Y F f₀ (N + 1) ≃ₜ Hairy (Stage Y F f₀ N) F f₀ where
  toFun := splitStage f₀ N
  invFun := (splitStage f₀ N).symm
  left_inv := (splitStage f₀ N).left_inv
  right_inv := (splitStage f₀ N).right_inv
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.mpr (by
    change Continuous (splitStage f₀ N ∘ (splitStage f₀ N).symm)
    simpa only [Equiv.self_comp_symm] using continuous_id)

instance instStageT2 {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) : T2Space (Stage Y F f₀ N) := by
  induction N with
  | zero => exact (stageZeroHomeomorph f₀).symm.t2Space
  | succ N ih => exact (stageSuccHomeomorph f₀ N).symm.t2Space

instance instStageCompact {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] (f₀ : F) (N : ℕ) :
    CompactSpace (Stage Y F f₀ N) := by
  induction N with
  | zero => exact (stageZeroHomeomorph f₀).symm.compactSpace
  | succ N ih => exact (stageSuccHomeomorph f₀ N).symm.compactSpace

theorem stage_completelyNormal {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [CompletelyNormalSpace Y] [CompletelyNormalSpace F] (f₀ : F) (N : ℕ) :
    CompletelyNormalSpace (Stage Y F f₀ N) := by
  induction N with
  | zero => exact (stageZeroHomeomorph f₀).isEmbedding.completelyNormalSpace
  | succ N ih =>
    have : CompletelyNormalSpace (Hairy (Stage Y F f₀ N) F f₀) := hairy_completelyNormal f₀
    exact (stageSuccHomeomorph f₀ N).isEmbedding.completelyNormalSpace

theorem stage_connected {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [ConnectedSpace Y] [ConnectedSpace F] [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    ConnectedSpace (Stage Y F f₀ N) := by
  induction N with
  | zero =>
    let e := (stageZeroHomeomorph (Y := Y) f₀).symm
    have hpre : PreconnectedSpace (Stage Y F f₀ 0) := ⟨by
      rw [← e.surjective.range_eq, ← image_univ]
      exact isPreconnected_univ.image _ e.continuous.continuousOn⟩
    exact { toPreconnectedSpace := hpre, toNonempty := ⟨e (Classical.arbitrary Y)⟩ }
  | succ N ih =>
    have : ConnectedSpace (Hairy (Stage Y F f₀ N) F f₀) := hairy_connected f₀
    let e := (stageSuccHomeomorph (Y := Y) f₀ N).symm
    have hpre : PreconnectedSpace (Stage Y F f₀ (N + 1)) := ⟨by
      rw [← e.surjective.range_eq, ← image_univ]
      exact isPreconnected_univ.image _ e.continuous.continuousOn⟩
    exact { toPreconnectedSpace := hpre, toNonempty := ⟨e (Classical.arbitrary _)⟩ }

theorem stage_locallyConnected {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [LocallyConnectedSpace Y] [LocallyConnectedSpace F] [ConnectedSpace F]
    [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    LocallyConnectedSpace (Stage Y F f₀ N) := by
  induction N with
  | zero => exact (stageZeroHomeomorph f₀).locallyConnectedSpace
  | succ N ih =>
    have : LocallyConnectedSpace (Hairy (Stage Y F f₀ N) F f₀) := hairy_locallyConnected f₀
    exact (stageSuccHomeomorph f₀ N).locallyConnectedSpace

theorem stage_arcConnected {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [InjectivelyPathConnectedSpace Y] [InjectivelyPathConnectedSpace F]
    [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    InjectivelyPathConnectedSpace (Stage Y F f₀ N) := by
  induction N with
  | zero =>
    exact injectivelyPathConnectedSpace_of_homeomorph (stageZeroHomeomorph f₀).symm inferInstance
  | succ N ih =>
    have : InjectivelyPathConnectedSpace (Hairy (Stage Y F f₀ N) F f₀) := hairy_arcConnected f₀
    exact injectivelyPathConnectedSpace_of_homeomorph (stageSuccHomeomorph f₀ N).symm inferInstance

theorem stage_totallyPathDisconnected {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [TotallyPathDisconnectedSpace Y] [TotallyPathDisconnectedSpace F]
    (f₀ : F) (N : ℕ) :
    TotallyPathDisconnectedSpace (Stage Y F f₀ N) := by
  induction N with
  | zero =>
    exact ⟨fun a b h ↦ (stageZeroHomeomorph f₀).injective
      (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map (stageZeroHomeomorph f₀).continuous))⟩
  | succ N ih =>
    have : TotallyPathDisconnectedSpace (Hairy (Stage Y F f₀ N) F f₀) :=
      hairy_totallyPathDisconnected f₀
    exact ⟨fun a b h ↦ (stageSuccHomeomorph f₀ N).injective
      (TotallyPathDisconnectedSpace.eq_of_joined _ _
        (h.map (stageSuccHomeomorph f₀ N).continuous))⟩

theorem stage_sequentiallyDiscrete {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [SequentiallyDiscreteSpace Y] [SequentiallyDiscreteSpace F]
    (f₀ : F) (N : ℕ) :
    SequentiallyDiscreteSpace (Stage Y F f₀ N) := by
  induction N with
  | zero =>
    exact ⟨fun u a hu ↦ by
      have h := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
        (stageZeroHomeomorph f₀ ∘ u) (stageZeroHomeomorph f₀ a)
        ((stageZeroHomeomorph f₀).continuous.continuousAt.tendsto.comp hu)
      exact h.mono fun _ hk ↦ (stageZeroHomeomorph f₀).injective hk⟩
  | succ N ih =>
    have : SequentiallyDiscreteSpace (Hairy (Stage Y F f₀ N) F f₀) :=
      hairy_sequentiallyDiscrete f₀
    exact ⟨fun u a hu ↦ by
      have h := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
        (stageSuccHomeomorph f₀ N ∘ u) (stageSuccHomeomorph f₀ N a)
        ((stageSuccHomeomorph f₀ N).continuous.continuousAt.tendsto.comp hu)
      exact h.mono fun _ hk ↦ (stageSuccHomeomorph f₀ N).injective hk⟩

/-- Points of the iterated hairy colimit: a base point `y : Y` and an eventually-`f₀` sequence. -/
@[ext]
structure Space (Y F : Type) (f₀ : F) where
  /-- Base point in `Y`. -/
  base : Y
  /-- Eventually-`f₀` hair coordinates. -/
  tail : ℕ → F
  /-- Eventually equal to `f₀`. -/
  eventually_eq : ∃ N : ℕ, ∀ n ≥ N, tail n = f₀

/-- Embed `Stage Y F f₀ N` into `Space Y F f₀` by padding with `f₀`. -/
def embed {Y F : Type} (f₀ : F) (N : ℕ) (p : Stage Y F f₀ N) : Space Y F f₀ :=
  ⟨p.base, fun n ↦ if h : n < N then p.coords ⟨n, h⟩ else f₀,
    ⟨N, fun _ hn ↦ dite_eq_right (not_lt.mpr hn)⟩⟩

instance instNonempty {Y F : Type} [Nonempty Y] (f₀ : F) : Nonempty (Space Y F f₀) :=
  ⟨embed f₀ 0 ⟨Classical.arbitrary Y, Fin.elim0⟩⟩

/-- Pad a stage point from `M` to `N` (`M ≤ N`) with `f₀`. -/
def pad {Y F : Type} (f₀ : F) {M N : ℕ} (_h : M ≤ N) (p : Stage Y F f₀ M) : Stage Y F f₀ N :=
  ⟨p.base, fun i ↦ if hi : i.val < M then p.coords ⟨i.val, hi⟩ else f₀⟩

/-- Project a stage point from `N` to `M` (`M ≤ N`). -/
def trunc {Y F : Type} {f₀ : F} {M N : ℕ} (h : M ≤ N) (p : Stage Y F f₀ N) : Stage Y F f₀ M :=
  ⟨p.base, fun i ↦ p.coords ⟨i.val, lt_of_lt_of_le i.isLt h⟩⟩

/-- Project `Space Y F f₀` to `Stage Y F f₀ M`. -/
def retract {Y F : Type} {f₀ : F} (M : ℕ) (x : Space Y F f₀) : Stage Y F f₀ M :=
  ⟨x.base, fun i ↦ x.tail i.val⟩

/-- The `N`-th stage subspace of `Space Y F f₀`. -/
def stageSet {Y F : Type} (f₀ : F) (N : ℕ) : Set (Space Y F f₀) :=
  range (embed f₀ N)

/-- Direct limit topology on `Space Y F f₀`. -/
instance instTopologicalSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F] (f₀ : F) :
    TopologicalSpace (Space Y F f₀) where
  IsOpen U := ∀ N : ℕ, IsOpen (embed f₀ N ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hU hV N := (hU N).inter (hV N)
  isOpen_sUnion S hS N := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hUS ↦ hS U hUS N

theorem isOpen_iff {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F] {f₀ : F}
    {U : Set (Space Y F f₀)} :
    IsOpen U ↔ ∀ N : ℕ, IsOpen (embed f₀ N ⁻¹' U) :=
  Iff.rfl

theorem isClosed_iff {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F] {f₀ : F}
    {C : Set (Space Y F f₀)} :
    IsClosed C ↔ ∀ N : ℕ, IsClosed (embed f₀ N ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem embed_injective {Y F : Type} (f₀ : F) (N : ℕ) :
    Function.Injective (embed (Y := Y) f₀ N) := by
  intro ⟨y1, g1⟩ ⟨y2, g2⟩ h
  have hb : y1 = y2 := congrArg Space.base h
  subst hb
  refine Stage.ext rfl (funext fun i ↦ ?_)
  have := congrFun (congrArg Space.tail h) i.val
  simpa only [embed, i.isLt, ↓reduceDIte, Fin.eta] using this

theorem mem_stageSet_iff {Y F : Type} {f₀ : F} {N : ℕ} {x : Space Y F f₀} :
    x ∈ stageSet f₀ N ↔ ∀ n ≥ N, x.tail n = f₀ := by
  constructor
  · rintro ⟨p, rfl⟩ n hn
    simp only [embed, not_lt.mpr hn, ↓reduceDIte]
  · intro h
    refine ⟨retract N x, Space.ext rfl (funext fun n ↦ ?_)⟩
    by_cases hn : n < N
    · simp only [embed, retract, dite_eq_ite, hn, ↓reduceIte]
    · simp only [embed, hn, ↓reduceDIte, h n (not_lt.mp hn)]

theorem stageSet_mono {Y F : Type} (f₀ : F) {M N : ℕ} (h : M ≤ N) :
    stageSet (Y := Y) f₀ M ⊆ stageSet f₀ N := fun _ hx ↦
  mem_stageSet_iff.mpr fun n hn ↦ mem_stageSet_iff.mp hx n (h.trans hn)

theorem embed_pad {Y F : Type} (f₀ : F) {M N : ℕ} (h : M ≤ N) (p : Stage Y F f₀ M) :
    embed f₀ N (pad f₀ h p) = embed f₀ M p := by
  refine Space.ext rfl (funext fun n ↦ ?_)
  by_cases hnM : n < M
  · have hnN : n < N := lt_of_lt_of_le hnM h
    simp only [embed, pad, hnN, ↓reduceDIte, hnM]
  · by_cases hnN : n < N <;> simp [embed, pad, hnM, hnN]

theorem embed_stageSuccSymm_base {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    (f₀ : F) (n : ℕ) (p : Stage Y F f₀ n) :
    embed f₀ (n + 1) ((stageSuccHomeomorph f₀ n).symm ⟨p, f₀⟩) = embed f₀ n p := by
  refine Space.ext rfl (funext fun k ↦ ?_)
  by_cases h1 : k < n
  · have h2 : k < n + 1 := Nat.lt_succ_of_lt h1
    have hcast : (⟨k, h2⟩ : Fin (n + 1)) = (⟨k, h1⟩ : Fin n).castSucc := rfl
    simp only [embed, h1, h2, ↓reduceDIte]
    change Fin.lastCases f₀ p.coords ⟨k, h2⟩ = p.coords ⟨k, h1⟩
    rw [hcast, Fin.lastCases_castSucc]
  · by_cases h2 : k < n + 1
    · have hkn : k = n := by omega
      have hlast : (⟨k, h2⟩ : Fin (n + 1)) = Fin.last n := Fin.ext hkn
      simp only [embed, h1, h2, ↓reduceDIte]
      change Fin.lastCases f₀ p.coords ⟨k, h2⟩ = f₀
      rw [hlast, Fin.lastCases_last]
    · simp only [embed, h1, h2, ↓reduceDIte]

theorem continuous_trunc {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    (f₀ : F) {M N : ℕ} (h : M ≤ N) :
    Continuous (trunc (Y := Y) (F := F) (f₀ := f₀) h) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  induction d with
  | zero => exact continuous_id
  | succ d ih =>
    have hstep : Continuous (trunc (Y := Y) (F := F) (f₀ := f₀) (Nat.le_succ (M + d))) := by
      have hcomp : trunc (Y := Y) (F := F) (f₀ := f₀) (Nat.le_succ (M + d)) =
          hairyProj ∘ stageSuccHomeomorph f₀ (M + d) := by
        funext _; exact Stage.ext rfl (funext fun _ ↦ rfl)
      rw [hcomp]
      exact (continuous_hairyProj f₀).comp (stageSuccHomeomorph f₀ (M + d)).continuous
    have hcomp2 : trunc (Y := Y) (F := F) (f₀ := f₀) (by omega : M ≤ M + (d + 1)) =
        trunc (by omega : M ≤ M + d) ∘ trunc (Nat.le_succ (M + d)) := by
      funext _; exact Stage.ext rfl (funext fun _ ↦ rfl)
    rw [hcomp2]
    exact (ih (by omega)).comp hstep

theorem isClosedEmbedding_pad {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    (f₀ : F) {M N : ℕ} (h : M ≤ N) :
    IsClosedEmbedding (pad (Y := Y) f₀ h) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  induction d with
  | zero =>
    have heq : pad (Y := Y) f₀ (le_rfl : M ≤ M) = id := by
      funext p; exact Stage.ext rfl (funext fun i ↦ by simp [pad])
    rw [heq]
    exact IsClosedEmbedding.id
  | succ d ih =>
    have hstep : IsClosedEmbedding (pad (Y := Y) f₀ (Nat.le_succ (M + d))) := by
      have hcomp : pad (Y := Y) f₀ (Nat.le_succ (M + d)) =
          (stageSuccHomeomorph f₀ (M + d)).symm ∘ hairyBase f₀ := by
        funext p
        refine Stage.ext rfl (funext fun i ↦ ?_)
        refine Fin.lastCases ?_ ?_ i
        · simp only [pad, Function.comp_apply, hairyBase, Fin.val_last, lt_self_iff_false,
            ↓reduceDIte]
          change f₀ = Fin.lastCases f₀ p.coords (Fin.last (M + d))
          rw [Fin.lastCases_last]
        · intro j
          simp only [pad, Function.comp_apply, hairyBase, Fin.val_castSucc, Fin.is_lt, ↓reduceDIte]
          change p.coords j = Fin.lastCases f₀ p.coords j.castSucc
          rw [Fin.lastCases_castSucc]
      rw [hcomp]
      exact (stageSuccHomeomorph f₀ (M + d)).symm.isClosedEmbedding.comp
        (isClosedEmbedding_hairyBase f₀)
    have hcomp2 : pad (Y := Y) f₀ (by omega : M ≤ M + (d + 1)) =
        pad f₀ (Nat.le_succ (M + d)) ∘ pad f₀ (by omega : M ≤ M + d) := by
      funext p
      refine Stage.ext rfl (funext fun i ↦ ?_)
      by_cases h1 : i.val < M
      · have h2 : i.val < M + d := by omega
        simp only [pad, h1, ↓reduceDIte, Nat.succ_eq_add_one, Function.comp_apply, h2]
      · by_cases h2 : i.val < M + d <;> simp [pad, h1, h2]
    rw [hcomp2]
    exact hstep.comp (ih (by omega))

theorem continuous_retract {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) (M : ℕ) :
    Continuous (retract (Y := Y) (f₀ := f₀) M) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff]
  intro N
  by_cases hMN : M ≤ N
  · have hcomp : retract (Y := Y) (f₀ := f₀) M ∘ embed f₀ N = trunc hMN := by
      funext p
      refine Stage.ext rfl (funext fun i ↦ ?_)
      simp only [Function.comp_apply, retract, embed, lt_of_lt_of_le i.isLt hMN, ↓reduceDIte, trunc]
    change IsOpen ((retract M ∘ embed f₀ N) ⁻¹' U)
    rw [hcomp]
    exact hUo.preimage (continuous_trunc f₀ hMN)
  · have hNM : N ≤ M := le_of_not_ge hMN
    have hcomp : retract (Y := Y) (f₀ := f₀) M ∘ embed f₀ N = pad f₀ hNM := by
      funext p
      refine Stage.ext rfl (funext fun i ↦ ?_)
      by_cases hi : i.val < N <;> simp [retract, embed, pad, hi]
    change IsOpen ((retract M ∘ embed f₀ N) ⁻¹' U)
    rw [hcomp]
    exact hUo.preimage (isClosedEmbedding_pad f₀ hNM).continuous

theorem isClosedEmbedding_embed {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    IsClosedEmbedding (embed (Y := Y) f₀ N) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_def.mpr fun _ hU ↦ isOpen_iff.mp hU N) (embed_injective f₀ N) fun C hCc ↦ ?_
  rw [isClosed_iff]
  intro M
  by_cases hMN : M ≤ N
  · have heq : embed f₀ M ⁻¹' (embed f₀ N '' C) = pad f₀ hMN ⁻¹' C := by
      ext p
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨q, hqC, heq⟩
        exact (embed_injective f₀ N (heq.trans (embed_pad f₀ hMN p).symm)) ▸ hqC
      · intro hp; exact ⟨pad f₀ hMN p, hp, embed_pad f₀ hMN p⟩
    rw [heq]
    exact hCc.preimage (isClosedEmbedding_pad f₀ hMN).continuous
  · have hNM : N ≤ M := le_of_not_ge hMN
    have heq : embed f₀ M ⁻¹' (embed f₀ N '' C) = pad f₀ hNM '' C := by
      ext p
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨q, hqC, heq⟩
        exact ⟨q, hqC, embed_injective f₀ M ((embed_pad f₀ hNM q).trans heq)⟩
      · rintro ⟨q, hqC, rfl⟩
        exact ⟨q, hqC, (embed_pad f₀ hNM q).symm⟩
    rw [heq]
    exact (isClosedEmbedding_pad f₀ hNM).isClosedMap C hCc

theorem isClosed_stageSet {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    IsClosed (stageSet (Y := Y) f₀ N) :=
  (isClosedEmbedding_embed f₀ N).isClosed_range

theorem isCompact_stageSet {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) (N : ℕ) :
    IsCompact (stageSet (Y := Y) f₀ N) := by
  rw [stageSet, ← image_univ]
  exact isCompact_univ.image (isClosedEmbedding_embed f₀ N).continuous

instance instT2Space {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) :
    T2Space (Space Y F f₀) := by
  constructor
  intro x y hne
  obtain ⟨Nx, hNx⟩ := x.eventually_eq
  obtain ⟨Ny, hNy⟩ := y.eventually_eq
  let M := max Nx Ny
  have hrm : retract M x ≠ retract M y := fun heq ↦ hne (by
    refine Space.ext (congrArg Stage.base heq) (funext fun n ↦ ?_)
    by_cases hn : n < M
    · exact congrFun (congrArg Stage.coords heq) ⟨n, hn⟩
    · rw [hNx n (le_trans (le_max_left _ _) (not_lt.mp hn)),
        hNy n (le_trans (le_max_right _ _) (not_lt.mp hn))])
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hrm
  exact ⟨retract M ⁻¹' U, retract M ⁻¹' V,
    hUo.preimage (continuous_retract f₀ M), hVo.preimage (continuous_retract f₀ M),
    hxU, hyV, hdisj.preimage _⟩

instance instSigmaCompactSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) :
    SigmaCompactSpace (Space Y F f₀) := by
  refine ⟨⟨stageSet f₀, isCompact_stageSet f₀, ?_⟩⟩
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨N, hN⟩ := x.eventually_eq
  exact ⟨N, mem_stageSet_iff.mpr hN⟩

private theorem normal_step {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] {f₀ : F}
    {A B : Set (Space Y F f₀)} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B)
    (k : ℕ) (U V : Set (Space Y F f₀)) (hUs : U ⊆ stageSet f₀ k) (hVs : V ⊆ stageSet f₀ k)
    (hUV : Disjoint (closure U) (closure V))
    (hUB : Disjoint (closure U) B) (hVA : Disjoint (closure V) A) :
    ∃ U' V' : Set (Space Y F f₀),
      U' ⊆ stageSet f₀ k ∧ V' ⊆ stageSet f₀ k ∧
      IsOpen (embed f₀ k ⁻¹' U') ∧ IsOpen (embed f₀ k ⁻¹' V') ∧
      U ⊆ U' ∧ V ⊆ V' ∧
      A ∩ stageSet f₀ k ⊆ U' ∧ B ∩ stageSet f₀ k ⊆ V' ∧
      Disjoint (closure U') (closure V') ∧
      Disjoint (closure U') B ∧ Disjoint (closure V') A := by
  let E1 : Set (Stage Y F f₀ k) := embed f₀ k ⁻¹' ((A ∩ stageSet f₀ k) ∪ closure U)
  let E2 : Set (Stage Y F f₀ k) := embed f₀ k ⁻¹' ((B ∩ stageSet f₀ k) ∪ closure V)
  have hE1c : IsClosed E1 :=
    ((hAc.inter (isClosed_stageSet f₀ k)).union isClosed_closure).preimage
      (isClosedEmbedding_embed f₀ k).continuous
  have hE2c : IsClosed E2 :=
    ((hBc.inter (isClosed_stageSet f₀ k)).union isClosed_closure).preimage
      (isClosedEmbedding_embed f₀ k).continuous
  have hE12 : Disjoint E1 E2 := by
    rw [Set.disjoint_left]
    intro p hp1 hp2
    rcases hp1 with ⟨hA, _⟩ | hU <;> rcases hp2 with ⟨hB, _⟩ | hV
    · exact disjoint_left.mp hAB hA hB
    · exact disjoint_left.mp hVA hV hA
    · exact disjoint_left.mp hUB hU hB
    · exact disjoint_left.mp hUV hU hV
  obtain ⟨W1, W2, hW1o, hW2o, hE1W1, hE2W2, hW12⟩ := normal_separation hE1c hE2c hE12
  obtain ⟨O1, hO1o, hE1O1, hclO1⟩ := normal_exists_closure_subset hE1c hW1o hE1W1
  obtain ⟨O2, hO2o, hE2O2, hclO2⟩ := normal_exists_closure_subset hE2c hW2o hE2W2
  let U' : Set (Space Y F f₀) := embed f₀ k '' O1
  let V' : Set (Space Y F f₀) := embed f₀ k '' O2
  have hclU' : closure U' = embed f₀ k '' closure O1 :=
    (isClosedEmbedding_embed f₀ k).closure_image_eq O1
  have hclV' : closure V' = embed f₀ k '' closure O2 :=
    (isClosedEmbedding_embed f₀ k).closure_image_eq O2
  refine ⟨U', V', image_subset_range _ _, image_subset_range _ _,
    (preimage_image_eq O1 (embed_injective f₀ k)).symm ▸ hO1o,
    (preimage_image_eq O2 (embed_injective f₀ k)).symm ▸ hO2o, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨p, rfl⟩ := hUs hx
    exact ⟨p, hE1O1 (Or.inr (subset_closure hx)), rfl⟩
  · intro x hx
    obtain ⟨p, rfl⟩ := hVs hx
    exact ⟨p, hE2O2 (Or.inr (subset_closure hx)), rfl⟩
  · rintro _ ⟨hxA, ⟨p, rfl⟩⟩
    exact ⟨p, hE1O1 (Or.inl ⟨hxA, mem_range_self p⟩), rfl⟩
  · rintro _ ⟨hxB, ⟨p, rfl⟩⟩
    exact ⟨p, hE2O2 (Or.inl ⟨hxB, mem_range_self p⟩), rfl⟩
  · rw [hclU', hclV', Set.disjoint_left]
    rintro _ ⟨p1, hp1, rfl⟩ ⟨p2, hp2, heq⟩
    have hpe : p1 = p2 := embed_injective f₀ k heq.symm
    subst hpe
    exact disjoint_left.mp hW12 (hclO1 hp1) (hclO2 hp2)
  · rw [hclU', Set.disjoint_left]
    rintro _ ⟨p, hp, rfl⟩ hB
    exact disjoint_left.mp hW12 (hclO1 hp) (hE2W2 (Or.inl ⟨hB, mem_range_self p⟩))
  · rw [hclV', Set.disjoint_left]
    rintro _ ⟨p, hp, rfl⟩ hA
    exact disjoint_left.mp hW12 (hE1W1 (Or.inl ⟨hA, mem_range_self p⟩)) (hclO2 hp)

/-- `Space Y F f₀` is normal whenever `Y` and `F` are compact Hausdorff. -/
theorem normalSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) :
    NormalSpace (Space Y F f₀) := by
  refine ⟨fun A B hAc hBc hAB ↦ ?_⟩
  let State (n : ℕ) :=
    {p : Set (Space Y F f₀) × Set (Space Y F f₀) //
      p.1 ⊆ stageSet f₀ n ∧ p.2 ⊆ stageSet f₀ n ∧
      IsOpen (embed f₀ n ⁻¹' p.1) ∧ IsOpen (embed f₀ n ⁻¹' p.2) ∧
      A ∩ stageSet f₀ n ⊆ p.1 ∧ B ∩ stageSet f₀ n ⊆ p.2 ∧
      Disjoint (closure p.1) (closure p.2) ∧
      Disjoint (closure p.1) B ∧ Disjoint (closure p.2) A}
  have hbase := normal_step (f₀ := f₀) hAc hBc hAB 0 ∅ ∅ (empty_subset _) (empty_subset _)
    (by simp) (by simp) (by simp)
  let s0 : State 0 := ⟨(hbase.choose, hbase.choose_spec.choose),
    hbase.choose_spec.choose_spec.1, hbase.choose_spec.choose_spec.2.1,
    hbase.choose_spec.choose_spec.2.2.1, hbase.choose_spec.choose_spec.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.1, hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.2⟩
  let next (n : ℕ) (s : State n) :
      {t : State (n + 1) // s.val.1 ⊆ t.val.1 ∧ s.val.2 ⊆ t.val.2} := by
    have h := normal_step (f₀ := f₀) hAc hBc hAB (n + 1) s.val.1 s.val.2
      (s.property.1.trans (stageSet_mono f₀ (Nat.le_succ n)))
      (s.property.2.1.trans (stageSet_mono f₀ (Nat.le_succ n)))
      s.property.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.2
    refine ⟨⟨(h.choose, h.choose_spec.choose),
      h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.1, h.choose_spec.choose_spec.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.2⟩,
      h.choose_spec.choose_spec.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let seq : ∀ n : ℕ, State n := Nat.rec s0 fun n prev ↦ (next n prev).val
  have hmono1 : Monotone (fun n ↦ (seq n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.1
  have hmono2 : Monotone (fun n ↦ (seq n).val.2) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.2
  have hopen : ∀ (f : ℕ → Set (Space Y F f₀)), Monotone f →
      (∀ n, IsOpen (embed f₀ n ⁻¹' f n)) → IsOpen (⋃ n, f n) := by
    intro f hfm hfo
    rw [isOpen_iff]
    intro M
    have heq : embed f₀ M ⁻¹' (⋃ n, f n) = ⋃ (n : ℕ) (_ : M ≤ n), embed f₀ M ⁻¹' f n := by
      ext g; simp only [preimage_iUnion, mem_iUnion]
      exact ⟨fun ⟨n, hn⟩ ↦ ⟨max M n, le_max_left _ _, hfm (le_max_right M n) hn⟩,
        fun ⟨n, _, hn⟩ ↦ ⟨n, hn⟩⟩
    rw [heq]
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun hMn ↦ ?_
    have heq' : embed f₀ M ⁻¹' f n = pad f₀ hMn ⁻¹' (embed f₀ n ⁻¹' f n) := by
      ext g; simp only [mem_preimage, embed_pad]
    rw [heq']
    exact (hfo n).preimage (isClosedEmbedding_pad f₀ hMn).continuous
  refine ⟨⋃ n, (seq n).val.1, ⋃ n, (seq n).val.2,
    hopen _ hmono1 (fun n ↦ (seq n).property.2.2.1),
    hopen _ hmono2 (fun n ↦ (seq n).property.2.2.2.1), ?_, ?_, ?_⟩
  · intro x hxA
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N, (seq N).property.2.2.2.2.1 ⟨hxA, mem_stageSet_iff.mpr hN⟩⟩
  · intro x hxB
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N, (seq N).property.2.2.2.2.2.1 ⟨hxB, mem_stageSet_iff.mpr hN⟩⟩
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact disjoint_left.mp (seq (max n m)).property.2.2.2.2.2.2.1
      (subset_closure (hmono1 (le_max_left n m) hn))
      (subset_closure (hmono2 (le_max_right n m) hm))

private theorem t5_stage_separate {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [CompletelyNormalSpace Y] [CompletelyNormalSpace F] {f₀ : F}
    {A B : Set (Space Y F f₀)}
    (k : ℕ) (U V : Set (Space Y F f₀))
    (hUs : U ⊆ stageSet f₀ k ∩ (closure A ∩ closure B)ᶜ)
    (hVs : V ⊆ stageSet f₀ k ∩ (closure A ∩ closure B)ᶜ)
    (hUV : Disjoint (closure U ∩ (closure A ∩ closure B)ᶜ) (closure V ∩ (closure A ∩ closure B)ᶜ))
    (hUB : Disjoint (closure U ∩ (closure A ∩ closure B)ᶜ) (closure B ∩ (closure A ∩ closure B)ᶜ))
    (hVA : Disjoint (closure V ∩ (closure A ∩ closure B)ᶜ) (closure A ∩ (closure A ∩ closure B)ᶜ)) :
    let W : Set (Space Y F f₀) := (closure A ∩ closure B)ᶜ
    ∃ U' V' : Set (Space Y F f₀),
      U' ⊆ stageSet f₀ k ∩ W ∧ V' ⊆ stageSet f₀ k ∩ W ∧
      IsOpen (embed f₀ k ⁻¹' U') ∧ IsOpen (embed f₀ k ⁻¹' V') ∧
      U ⊆ U' ∧ V ⊆ V' ∧
      (closure A ∩ W) ∩ stageSet f₀ k ⊆ U' ∧
      (closure B ∩ W) ∩ stageSet f₀ k ⊆ V' ∧
      Disjoint (closure U' ∩ W) (closure V' ∩ W) ∧
      Disjoint (closure U' ∩ W) (closure B ∩ W) ∧
      Disjoint (closure V' ∩ W) (closure A ∩ W) := by
  intro W
  have : CompletelyNormalSpace (Stage Y F f₀ k) := stage_completelyNormal f₀ k
  let Wk : Set (Stage Y F f₀ k) := embed f₀ k ⁻¹' W
  have hWko : IsOpen Wk :=
    (isClosed_closure.inter isClosed_closure).isOpen_compl.preimage
      (isClosedEmbedding_embed f₀ k).continuous
  let E1 : Set Wk := Subtype.val ⁻¹' (embed f₀ k ⁻¹' ((closure A ∩ W) ∪ closure U))
  let E2 : Set Wk := Subtype.val ⁻¹' (embed f₀ k ⁻¹' ((closure B ∩ W) ∪ closure V))
  have hE1c : IsClosed E1 := by
    have heq : E1 = Subtype.val ⁻¹' (embed f₀ k ⁻¹' (closure A ∪ closure U)) := by
      ext ⟨p, hp⟩
      simp only [E1, mem_preimage, mem_union, mem_inter_iff]
      exact ⟨fun h ↦ h.elim (fun h1 ↦ Or.inl h1.1) Or.inr,
        fun h ↦ h.elim (fun h1 ↦ Or.inl ⟨h1, hp⟩) Or.inr⟩
    rw [heq]
    exact ((isClosed_closure.union isClosed_closure).preimage
      (isClosedEmbedding_embed f₀ k).continuous).preimage continuous_subtypeVal
  have hE2c : IsClosed E2 := by
    have heq : E2 = Subtype.val ⁻¹' (embed f₀ k ⁻¹' (closure B ∪ closure V)) := by
      ext ⟨p, hp⟩
      simp only [E2, mem_preimage, mem_union, mem_inter_iff]
      exact ⟨fun h ↦ h.elim (fun h1 ↦ Or.inl h1.1) Or.inr,
        fun h ↦ h.elim (fun h1 ↦ Or.inl ⟨h1, hp⟩) Or.inr⟩
    rw [heq]
    exact ((isClosed_closure.union isClosed_closure).preimage
      (isClosedEmbedding_embed f₀ k).continuous).preimage continuous_subtypeVal
  have hE12 : Disjoint E1 E2 := by
    rw [Set.disjoint_left]
    rintro ⟨p, hpW⟩ h1 h2
    rcases h1 with hA | hU <;> rcases h2 with hB | hV
    · exact hpW ⟨hA.1, hB.1⟩
    · exact disjoint_left.mp hVA ⟨hV, hpW⟩ hA
    · exact disjoint_left.mp hUB ⟨hU, hpW⟩ hB
    · exact disjoint_left.mp hUV ⟨hU, hpW⟩ ⟨hV, hpW⟩
  obtain ⟨W1, W2, hW1o, hW2o, hE1W1, hE2W2, hW12⟩ := normal_separation hE1c hE2c hE12
  obtain ⟨O1, hO1o, hE1O1, hclO1⟩ := normal_exists_closure_subset hE1c hW1o hE1W1
  obtain ⟨O2, hO2o, hE2O2, hclO2⟩ := normal_exists_closure_subset hE2c hW2o hE2W2
  let O1' : Set (Stage Y F f₀ k) := Subtype.val '' O1
  let O2' : Set (Stage Y F f₀ k) := Subtype.val '' O2
  have hO1'o : IsOpen O1' := hWko.isOpenMap_subtypeVal O1 hO1o
  have hO2'o : IsOpen O2' := hWko.isOpenMap_subtypeVal O2 hO2o
  let U' : Set (Space Y F f₀) := embed f₀ k '' O1'
  let V' : Set (Space Y F f₀) := embed f₀ k '' O2'
  have hclU' : closure U' = embed f₀ k '' closure O1' :=
    (isClosedEmbedding_embed f₀ k).closure_image_eq O1'
  have hclV' : closure V' = embed f₀ k '' closure O2' :=
    (isClosedEmbedding_embed f₀ k).closure_image_eq O2'
  have hclO1'_in : ∀ p : Wk, p.val ∈ closure O1' → p ∈ closure O1 := fun p hp ↦ by
    have : p ∈ Subtype.val ⁻¹' closure (Subtype.val '' O1) := hp
    rwa [← IsInducing.subtypeVal.closure_eq_preimage_closure_image] at this
  have hclO2'_in : ∀ p : Wk, p.val ∈ closure O2' → p ∈ closure O2 := fun p hp ↦ by
    have : p ∈ Subtype.val ⁻¹' closure (Subtype.val '' O2) := hp
    rwa [← IsInducing.subtypeVal.closure_eq_preimage_closure_image] at this
  refine ⟨U', V', ?_, ?_,
    (preimage_image_eq O1' (embed_injective f₀ k)).symm ▸ hO1'o,
    (preimage_image_eq O2' (embed_injective f₀ k)).symm ▸ hO2'o,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, ⟨q, _, rfl⟩, rfl⟩; exact ⟨mem_range_self _, q.property⟩
  · rintro _ ⟨p, ⟨q, _, rfl⟩, rfl⟩; exact ⟨mem_range_self _, q.property⟩
  · intro x hx
    obtain ⟨p, rfl⟩ := (hUs hx).1
    exact ⟨p, ⟨⟨p, (hUs hx).2⟩, hE1O1 (Or.inr (subset_closure hx)), rfl⟩, rfl⟩
  · intro x hx
    obtain ⟨p, rfl⟩ := (hVs hx).1
    exact ⟨p, ⟨⟨p, (hVs hx).2⟩, hE2O2 (Or.inr (subset_closure hx)), rfl⟩, rfl⟩
  · rintro _ ⟨⟨hxA, hxW⟩, ⟨p, rfl⟩⟩
    exact ⟨p, ⟨⟨p, hxW⟩, hE1O1 (Or.inl ⟨hxA, hxW⟩), rfl⟩, rfl⟩
  · rintro _ ⟨⟨hxB, hxW⟩, ⟨p, rfl⟩⟩
    exact ⟨p, ⟨⟨p, hxW⟩, hE2O2 (Or.inl ⟨hxB, hxW⟩), rfl⟩, rfl⟩
  · rw [hclU', hclV', Set.disjoint_left]
    rintro _ ⟨⟨p1, hp1, rfl⟩, hpW⟩ ⟨⟨p2, hp2, heq⟩, _⟩
    have hpe : p1 = p2 := embed_injective f₀ k heq.symm
    subst hpe
    exact disjoint_left.mp hW12 (hclO1 (hclO1'_in ⟨p1, hpW⟩ hp1)) (hclO2 (hclO2'_in ⟨p1, hpW⟩ hp2))
  · rw [hclU', Set.disjoint_left]
    rintro _ ⟨⟨p, hp, rfl⟩, hpW⟩ ⟨hB, _⟩
    exact disjoint_left.mp hW12 (hclO1 (hclO1'_in ⟨p, hpW⟩ hp)) (hE2W2 (Or.inl ⟨hB, hpW⟩))
  · rw [hclV', Set.disjoint_left]
    rintro _ ⟨⟨p, hp, rfl⟩, hpW⟩ ⟨hA, _⟩
    exact disjoint_left.mp hW12 (hE1W1 (Or.inl ⟨hA, hpW⟩)) (hclO2 (hclO2'_in ⟨p, hpW⟩ hp))

/-- `Space Y F f₀` is completely normal (`T₅`) whenever `Y` and `F` are compact Hausdorff `T₅`. -/
theorem completelyNormalSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [CompletelyNormalSpace Y] [CompletelyNormalSpace F] (f₀ : F) :
    CompletelyNormalSpace (Space Y F f₀) := by
  refine ⟨fun {A B} hAB hBA ↦ separatedNhds_iff_disjoint.mp ?_⟩
  let W : Set (Space Y F f₀) := (closure A ∩ closure B)ᶜ
  have hAW : A ⊆ W := fun x hxA ⟨_, hxB⟩ ↦ disjoint_left.mp hBA hxA hxB
  have hBW : B ⊆ W := fun x hxB ⟨hxA, _⟩ ↦ disjoint_left.mp hAB hxA hxB
  let State (n : ℕ) :=
    {p : Set (Space Y F f₀) × Set (Space Y F f₀) //
      p.1 ⊆ stageSet f₀ n ∩ W ∧ p.2 ⊆ stageSet f₀ n ∩ W ∧
      IsOpen (embed f₀ n ⁻¹' p.1) ∧ IsOpen (embed f₀ n ⁻¹' p.2) ∧
      (closure A ∩ W) ∩ stageSet f₀ n ⊆ p.1 ∧
      (closure B ∩ W) ∩ stageSet f₀ n ⊆ p.2 ∧
      Disjoint (closure p.1 ∩ W) (closure p.2 ∩ W) ∧
      Disjoint (closure p.1 ∩ W) (closure B ∩ W) ∧
      Disjoint (closure p.2 ∩ W) (closure A ∩ W)}
  have hbase := t5_stage_separate (f₀ := f₀) (A := A) (B := B) 0 ∅ ∅
    (empty_subset _) (empty_subset _) (by simp) (by simp) (by simp)
  let s0 : State 0 := ⟨(hbase.choose, hbase.choose_spec.choose),
    hbase.choose_spec.choose_spec.1, hbase.choose_spec.choose_spec.2.1,
    hbase.choose_spec.choose_spec.2.2.1, hbase.choose_spec.choose_spec.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.1, hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.1,
    hbase.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.2⟩
  let next (n : ℕ) (s : State n) :
      {t : State (n + 1) // s.val.1 ⊆ t.val.1 ∧ s.val.2 ⊆ t.val.2} := by
    have h := t5_stage_separate (f₀ := f₀) (A := A) (B := B) (n + 1) s.val.1 s.val.2
      (s.property.1.trans (inter_subset_inter_left W (stageSet_mono f₀ (Nat.le_succ n))))
      (s.property.2.1.trans (inter_subset_inter_left W (stageSet_mono f₀ (Nat.le_succ n))))
      s.property.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.1 s.property.2.2.2.2.2.2.2.2
    refine ⟨⟨(h.choose, h.choose_spec.choose),
      h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.1,
      h.choose_spec.choose_spec.2.2.1, h.choose_spec.choose_spec.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.2.2.2.2.2.2⟩,
      h.choose_spec.choose_spec.2.2.2.2.1, h.choose_spec.choose_spec.2.2.2.2.2.1⟩
  let seq : ∀ n : ℕ, State n := Nat.rec s0 fun n prev ↦ (next n prev).val
  have hmono1 : Monotone (fun n ↦ (seq n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.1
  have hmono2 : Monotone (fun n ↦ (seq n).val.2) :=
    monotone_nat_of_le_succ fun n ↦ (next n (seq n)).property.2
  have hopen : ∀ (f : ℕ → Set (Space Y F f₀)), Monotone f →
      (∀ n, IsOpen (embed f₀ n ⁻¹' f n)) → IsOpen (⋃ n, f n) := by
    intro f hfm hfo
    rw [isOpen_iff]
    intro M
    have heq : embed f₀ M ⁻¹' (⋃ n, f n) = ⋃ (n : ℕ) (_ : M ≤ n), embed f₀ M ⁻¹' f n := by
      ext g; simp only [preimage_iUnion, mem_iUnion]
      exact ⟨fun ⟨n, hn⟩ ↦ ⟨max M n, le_max_left _ _, hfm (le_max_right M n) hn⟩,
        fun ⟨n, _, hn⟩ ↦ ⟨n, hn⟩⟩
    rw [heq]
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun hMn ↦ ?_
    have heq' : embed f₀ M ⁻¹' f n = pad f₀ hMn ⁻¹' (embed f₀ n ⁻¹' f n) := by
      ext g; simp only [mem_preimage, embed_pad]
    rw [heq']
    exact (hfo n).preimage (isClosedEmbedding_pad f₀ hMn).continuous
  refine ⟨⋃ n, (seq n).val.1, ⋃ n, (seq n).val.2,
    hopen _ hmono1 (fun n ↦ (seq n).property.2.2.1),
    hopen _ hmono2 (fun n ↦ (seq n).property.2.2.2.1), ?_, ?_, ?_⟩
  · intro x hxA
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N,
      (seq N).property.2.2.2.2.1 ⟨⟨subset_closure hxA, hAW hxA⟩, mem_stageSet_iff.mpr hN⟩⟩
  · intro x hxB
    obtain ⟨N, hN⟩ := x.eventually_eq
    exact mem_iUnion.mpr ⟨N,
      (seq N).property.2.2.2.2.2.1 ⟨⟨subset_closure hxB, hBW hxB⟩, mem_stageSet_iff.mpr hN⟩⟩
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    have hxW : x ∈ W := ((seq n).property.1 hn).2
    exact disjoint_left.mp (seq (max n m)).property.2.2.2.2.2.2.1
      ⟨subset_closure (hmono1 (le_max_left n m) hn), hxW⟩
      ⟨subset_closure (hmono2 (le_max_right n m) hm), hxW⟩

/-- `Space Y F f₀` is meagre whenever `f₀` is not isolated in `F`. -/
theorem isMeagre {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] {f₀ : F}
    (hni : ¬IsOpen ({f₀} : Set F)) : IsMeagre (Set.univ : Set (Space Y F f₀)) := by
  have huniv : (Set.univ : Set (Space Y F f₀)) = ⋃ N : ℕ, stageSet f₀ N := by
    ext x; simp only [mem_univ, mem_iUnion, true_iff]
    obtain ⟨N, hN⟩ := x.eventually_eq; exact ⟨N, mem_stageSet_iff.mpr hN⟩
  rw [huniv]
  refine isMeagre_iUnion fun N ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, (isClosed_stageSet f₀ N).closure_eq, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_interior.mp hx
  obtain ⟨p, rfl⟩ := hUs hxU
  let V : Set (Hairy (Stage Y F f₀ N) F f₀) :=
    (stageSuccHomeomorph f₀ N).symm ⁻¹' (embed f₀ (N + 1) ⁻¹' U)
  have hVo : IsOpen V :=
    (isOpen_iff.mp hUo (N + 1)).preimage (stageSuccHomeomorph f₀ N).symm.continuous
  have hVsub : V ⊆ range (hairyBase f₀) := by
    rintro ⟨q, t⟩ hqt
    have hmem : embed f₀ (N + 1) ((stageSuccHomeomorph f₀ N).symm ⟨q, t⟩) ∈ stageSet f₀ N :=
      hUs hqt
    have hN0 := mem_stageSet_iff.mp hmem N le_rfl
    have ht : t = f₀ := by
      have hlt : N < N + 1 := Nat.lt_succ_self N
      have hlast : (⟨N, hlt⟩ : Fin (N + 1)) = Fin.last N := rfl
      simp only [embed, hlt, ↓reduceDIte] at hN0
      change Fin.lastCases t q.coords ⟨N, hlt⟩ = f₀ at hN0
      rwa [hlast, Fin.lastCases_last] at hN0
    exact ⟨q, Hairy.ext rfl ht.symm⟩
  have hpV : (⟨p, f₀⟩ : Hairy (Stage Y F f₀ N) F f₀) ∈ V := by
    change embed f₀ (N + 1) ((stageSuccHomeomorph f₀ N).symm ⟨p, f₀⟩) ∈ U
    rw [embed_stageSuccSymm_base]
    exact hxU
  have hmem_int : (⟨p, f₀⟩ : Hairy (Stage Y F f₀ N) F f₀) ∈
      interior (range (hairyBase (Y := Stage Y F f₀ N) f₀)) :=
    mem_interior.mpr ⟨V, hVsub, hVo, hpV⟩
  rw [hairy_interior_base_eq_empty hni] at hmem_int
  exact hmem_int

theorem not_compactSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] [Nonempty Y] {f₀ : F}
    (hni : ¬IsOpen ({f₀} : Set F)) : ¬CompactSpace (Space Y F f₀) := by
  intro _
  have : Nonempty (Space Y F f₀) := ⟨embed f₀ 0 ⟨Classical.arbitrary Y, Fin.elim0⟩⟩
  exact not_isMeagre_of_isOpen (X := Space Y F f₀) isOpen_univ univ_nonempty (isMeagre hni)

/-- `Space Y F f₀` fails the countable chain condition whenever `Y` is uncountable and `F` is
nontrivial. -/
theorem not_ccc {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] [Nontrivial F] {f₀ : F}
    (hunc : ¬Countable Y) :
    ¬(∀ S : Set (Set (Space Y F f₀)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  obtain ⟨f₁, hf₁⟩ := exists_ne f₀
  let fam (y : Y) : Set (Space Y F f₀) :=
    retract 1 ⁻¹' ((stageSuccHomeomorph f₀ 0) ⁻¹' hairySlice f₀ ⟨y, Fin.elim0⟩ ({f₀}ᶜ))
  have hfam_open : ∀ y : Y, IsOpen (fam y) := fun y ↦
    ((isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)).preimage
      (stageSuccHomeomorph f₀ 0).continuous).preimage (continuous_retract f₀ 1)
  have hfam_ne : ∀ y : Y, (fam y).Nonempty := fun y ↦
    ⟨embed f₀ 1 ⟨y, fun _ ↦ f₁⟩, by
      change (stageSuccHomeomorph f₀ 0 (retract 1 (embed f₀ 1 ⟨y, fun _ ↦ f₁⟩))) ∈
        hairySlice f₀ ⟨y, Fin.elim0⟩ ({f₀}ᶜ)
      refine ⟨Stage.ext rfl (funext fun i ↦ i.elim0), ?_⟩
      simpa [stageSuccHomeomorph, splitStage, retract, embed] using hf₁⟩
  have hfam_disj : ∀ y₁ y₂ : Y, y₁ ≠ y₂ → Disjoint (fam y₁) (fam y₂) := by
    intro y₁ y₂ hne
    rw [Set.disjoint_left]
    intro x h1 h2
    exact hne ((congrArg Stage.base h1.1).symm.trans (congrArg Stage.base h2.1))
  have hfam_inj : Function.Injective fam := fun y₁ y₂ h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hfam_ne y₁
    exact disjoint_left.mp (hfam_disj y₁ y₂ hne) hx (h ▸ hx)
  have hcnt : (range fam).Countable := hccc (range fam)
    (by rintro _ ⟨y, rfl⟩; exact ⟨hfam_open y, hfam_ne y⟩)
    (by rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne; exact hfam_disj y₁ y₂ fun h ↦ hne (congrArg fam h))
  exact hunc (Set.countable_univ_iff.mp (by
    have hpre : (fam ⁻¹' range fam).Countable := hcnt.preimage hfam_inj
    simpa only [preimage_range] using hpre))

theorem connectedSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [ConnectedSpace Y] [ConnectedSpace F] (f₀ : F) :
    ConnectedSpace (Space Y F f₀) := by
  let y₀ : Y := Classical.arbitrary Y
  let base0 : Space Y F f₀ := embed f₀ 0 ⟨y₀, Fin.elim0⟩
  have huniv : (Set.univ : Set (Space Y F f₀)) = ⋃ N : ℕ, stageSet f₀ N := by
    ext x; simp only [mem_univ, mem_iUnion, true_iff]
    obtain ⟨N, hN⟩ := x.eventually_eq; exact ⟨N, mem_stageSet_iff.mpr hN⟩
  have hpre : PreconnectedSpace (Space Y F f₀) := ⟨by
    rw [huniv]
    refine isPreconnected_iUnion ⟨base0, mem_iInter.mpr fun N ↦
      mem_stageSet_iff.mpr fun n _ ↦ by simp [base0, embed]⟩ fun N ↦ ?_
    have : ConnectedSpace (Stage Y F f₀ N) := stage_connected f₀ N
    rw [stageSet, ← image_univ]
    exact isPreconnected_univ.image (embed f₀ N)
      (isClosedEmbedding_embed f₀ N).continuous.continuousOn⟩
  exact { toPreconnectedSpace := hpre, toNonempty := ⟨base0⟩ }

theorem arcConnectedSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [InjectivelyPathConnectedSpace Y] [InjectivelyPathConnectedSpace F] (f₀ : F) :
    InjectivelyPathConnectedSpace (Space Y F f₀) := by
  constructor
  intro x y hne
  obtain ⟨Nx, hNx⟩ := x.eventually_eq
  obtain ⟨Ny, hNy⟩ := y.eventually_eq
  let M := max Nx Ny
  have hxm : x ∈ stageSet f₀ M :=
    mem_stageSet_iff.mpr fun n hn ↦ hNx n ((le_max_left _ _).trans hn)
  have hym : y ∈ stageSet f₀ M :=
    mem_stageSet_iff.mpr fun n hn ↦ hNy n ((le_max_right _ _).trans hn)
  obtain ⟨px, hpx⟩ := hxm
  obtain ⟨py, hpy⟩ := hym
  have : InjectivelyPathConnectedSpace (Stage Y F f₀ M) := stage_arcConnected f₀ M
  rw [← hpx, ← hpy] at hne ⊢
  exact (ArcJoined.map (InjectivelyPathConnectedSpace.exists_injective_path px py)
    (isClosedEmbedding_embed f₀ M).continuous (embed_injective f₀ M)) hne

/-- Every compact subset of `Space Y F f₀` is contained in a finite stage. -/
theorem compact_subset_stageSet {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [T2Space Y] [T2Space F] {f₀ : F}
    {K : Set (Space Y F f₀)} (hK : IsCompact K) : ∃ N : ℕ, K ⊆ stageSet f₀ N := by
  by_contra h
  push Not at h
  have hstep : ∀ n : ℕ, ∃ x ∈ K, x ∉ stageSet f₀ n := fun n ↦ by
    obtain ⟨x, hxK, hxS⟩ := not_subset.mp (h n)
    exact ⟨x, hxK, hxS⟩
  let seq : ℕ → {p : Space Y F f₀ × ℕ // p.1 ∈ K ∧ p.1 ∉ stageSet f₀ p.2} :=
    Nat.rec
      ⟨((hstep 0).choose, 0), (hstep 0).choose_spec.1, (hstep 0).choose_spec.2⟩
      fun _ prev ↦
        let M := max (prev.val.2 + 1) prev.val.1.eventually_eq.choose
        ⟨((hstep M).choose, M), (hstep M).choose_spec.1, (hstep M).choose_spec.2⟩
  let y : ℕ → Space Y F f₀ := fun k ↦ (seq k).val.1
  have hyK : ∀ k, y k ∈ K := fun k ↦ (seq k).property.1
  have hy_bound : ∀ k, y k ∈ stageSet f₀ (seq (k + 1)).val.2 := fun k ↦
    stageSet_mono f₀ (le_max_right _ _)
      (mem_stageSet_iff.mpr (seq k).val.1.eventually_eq.choose_spec)
  have hy_not : ∀ k, y k ∉ stageSet f₀ (seq k).val.2 := fun k ↦ (seq k).property.2
  have hM_mono : StrictMono (fun k ↦ (seq k).val.2) :=
    strictMono_nat_of_lt_succ fun k ↦ lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hy_inj : Function.Injective y := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle := hM_mono.monotone (Nat.succ_le_of_lt hlt)
      exact hy_not b (hab ▸ stageSet_mono f₀ hle (hy_bound a))
    · have hle := hM_mono.monotone (Nat.succ_le_of_lt hgt)
      exact hy_not a (hab.symm ▸ stageSet_mono f₀ hle (hy_bound b))
  have hclosed : ∀ S : Set ℕ, IsClosed (y '' S) := by
    intro S
    rw [isClosed_iff]
    intro N
    have hfin : (embed f₀ N ⁻¹' (y '' S)).Finite := by
      refine ((Finset.range (N + 1)).finite_toSet.image y).preimage (embed_injective f₀ N).injOn
        |>.subset fun g hg ↦ ?_
      obtain ⟨k, _, hkeq⟩ := hg
      refine ⟨k, ?_, hkeq⟩
      rw [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      have hNk : N ≤ (seq k).val.2 := le_trans (show N ≤ k by omega) (hM_mono.id_le k)
      exact hy_not k (stageSet_mono f₀ hNk (hkeq ▸ mem_range_self g))
    exact hfin.isClosed
  let U : ℕ → Set (Space Y F f₀) := fun n ↦ (y '' {k | n ≤ k})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ (hclosed _).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    by_cases hx : ∃ k, y k = x
    · obtain ⟨k, rfl⟩ := hx
      refine mem_iUnion.mpr ⟨k + 1, fun ⟨j, hj, hjeq⟩ ↦ ?_⟩
      have hjk : j = k := hy_inj hjeq
      have hj' : k + 1 ≤ j := hj
      omega
    · refine mem_iUnion.mpr ⟨0, fun ⟨j, _, hjeq⟩ ↦ hx ⟨j, hjeq⟩⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  let m := t.sup id + 1
  obtain ⟨n, hnt, hmn⟩ := mem_iUnion₂.mp (ht (hyK m))
  exact hmn ⟨m, le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _), rfl⟩

theorem totallyPathDisconnectedSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [TotallyPathDisconnectedSpace Y] [TotallyPathDisconnectedSpace F] (f₀ : F) :
    TotallyPathDisconnectedSpace (Space Y F f₀) := by
  constructor
  intro x y hjoined
  obtain ⟨γ⟩ := hjoined
  obtain ⟨N, hN⟩ := compact_subset_stageSet (isCompact_range γ.continuous)
  have : TotallyPathDisconnectedSpace (Stage Y F f₀ N) := stage_totallyPathDisconnected f₀ N
  have hsub : ∀ s : unitInterval, ∃ p : Stage Y F f₀ N, embed f₀ N p = γ s := fun s ↦
    hN (mem_range_self s)
  choose p hp using hsub
  have hp_cont : Continuous p := by
    rw [(isClosedEmbedding_embed f₀ N).isEmbedding.continuous_iff]
    have heq : embed f₀ N ∘ p = γ := funext hp
    rw [heq]; exact γ.continuous
  let γN : Path (p 0) (p 1) :=
    { toFun := p, continuous_toFun := hp_cont, source' := rfl, target' := rfl }
  have hpeq : p 0 = p 1 := TotallyPathDisconnectedSpace.eq_of_joined (p 0) (p 1) ⟨γN⟩
  calc x = γ 0 := γ.source.symm
    _ = embed f₀ N (p 0) := (hp 0).symm
    _ = embed f₀ N (p 1) := congrArg (embed f₀ N) hpeq
    _ = γ 1 := hp 1
    _ = y := γ.target

theorem sequentiallyDiscreteSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [SequentiallyDiscreteSpace Y] [SequentiallyDiscreteSpace F] (f₀ : F) :
    SequentiallyDiscreteSpace (Space Y F f₀) := by
  constructor
  intro u a hu
  obtain ⟨N, hN⟩ := compact_subset_stageSet hu.isCompact_insert_range
  have : SequentiallyDiscreteSpace (Stage Y F f₀ N) := stage_sequentiallyDiscrete f₀ N
  have ha_mem : a ∈ stageSet f₀ N := hN (mem_insert a _)
  obtain ⟨pa, rfl⟩ := ha_mem
  have hu_mem : ∀ k, ∃ p, embed f₀ N p = u k := fun k ↦ hN (mem_insert_of_mem _ (mem_range_self k))
  choose pu hpu using hu_mem
  have hpu_lim : Tendsto pu atTop (𝓝 pa) := by
    rw [(isClosedEmbedding_embed f₀ N).isInducing.tendsto_nhds_iff]
    simpa only [Function.comp_def, hpu] using hu
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto pu pa hpu_lim
  filter_upwards [hev] with k hk
  rw [← hpu k, hk]

private theorem locallyConnected_step {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [T2Space Y] [T2Space F]
    [LocallyConnectedSpace Y] [LocallyConnectedSpace F] [ConnectedSpace F] {f₀ : F}
    {U₀ : Set (Space Y F f₀)} (hU₀o : IsOpen U₀)
    (n : ℕ) (W : Set (Stage Y F f₀ n)) (hWo : IsOpen W) (hWconn : IsConnected W)
    (hWU : W ⊆ embed f₀ n ⁻¹' U₀) :
    ∃ W' : Set (Stage Y F f₀ (n + 1)),
      IsOpen W' ∧ IsConnected W' ∧ W' ⊆ embed f₀ (n + 1) ⁻¹' U₀ ∧
      pad f₀ (Nat.le_succ n) ⁻¹' W' = W := by
  have : LocallyConnectedSpace (Stage Y F f₀ n) := stage_locallyConnected f₀ n
  let G : Set (Hairy (Stage Y F f₀ n) F f₀) :=
    (stageSuccHomeomorph f₀ n).symm ⁻¹' (embed f₀ (n + 1) ⁻¹' U₀)
  have hGo : IsOpen G :=
    (isOpen_iff.mp hU₀o (n + 1)).preimage (stageSuccHomeomorph f₀ n).symm.continuous
  have hpt : ∀ q ∈ W, ∃ (Vq : Set (Stage Y F f₀ n)) (Oq : Set F),
      IsOpen Vq ∧ q ∈ Vq ∧ Vq ⊆ W ∧ IsOpen Oq ∧ f₀ ∈ Oq ∧ IsConnected Oq ∧
      hairyBasic f₀ q Vq Oq ⊆ G := by
    intro q hqW
    have hqG : (⟨q, f₀⟩ : Hairy (Stage Y F f₀ n) F f₀) ∈ G := by
      change embed f₀ (n + 1) ((stageSuccHomeomorph f₀ n).symm ⟨q, f₀⟩) ∈ U₀
      rw [embed_stageSuccSymm_base]
      exact hWU hqW
    obtain ⟨Vq₀, hVq₀o, hqVq₀, hVq₀⟩ := (isOpen_hairy_iff.mp hGo).2 q hqG
    have hOq₀ : IsOpen {t : F | (⟨q, t⟩ : Hairy (Stage Y F f₀ n) F f₀) ∈ G} :=
      (isOpen_hairy_iff.mp hGo).1 q
    obtain ⟨Oq, hOqo, hf0Oq, hOqconn, hOqsub⟩ := open_connected_nhd hOq₀ hqG
    refine ⟨Vq₀ ∩ W, Oq, hVq₀o.inter hWo, ⟨hqVq₀, hqW⟩, inter_subset_right,
      hOqo, hf0Oq, hOqconn, ?_⟩
    rintro ⟨z, t⟩ (⟨rfl, htO⟩ | ⟨⟨hzV, _⟩, hzq⟩)
    · exact hOqsub htO
    · exact hVq₀ z hzV hzq t
  choose Vq Oq hVqo hqVq hVqW hOqo hf0Oq hOqconn hBsub using hpt
  let Hset : Set (Hairy (Stage Y F f₀ n) F f₀) :=
    ⋃ (q : Stage Y F f₀ n) (hq : q ∈ W), hairyBasic f₀ q (Vq q hq) (Oq q hq)
  have hHo : IsOpen Hset := isOpen_iUnion fun q ↦ isOpen_iUnion fun hq ↦
    isOpen_hairyBasic (hVqo q hq) (hqVq q hq) (hOqo q hq)
  have hHG : Hset ⊆ G := iUnion₂_subset hBsub
  have hHbase : hairyBase f₀ ⁻¹' Hset = W := by
    ext q
    simp only [Hset, mem_preimage, mem_iUnion]
    constructor
    · rintro ⟨z, hz, hzB⟩
      rcases hzB with ⟨rfl, _⟩ | ⟨hqVz, _⟩
      · exact hz
      · exact hVqW z hz hqVz
    · intro hqW
      exact ⟨q, hqW, Or.inl ⟨rfl, hf0Oq q hqW⟩⟩
  have hHconn : IsConnected Hset := by
    classical
    obtain ⟨q₀, hq₀W⟩ := hWconn.nonempty
    have hbase_c : IsPreconnected (hairyBase f₀ '' W) :=
      hWconn.isPreconnected.image _ (isEmbedding_hairyBase f₀).continuous.continuousOn
    let piece (p : Hset) : Set (Hairy (Stage Y F f₀ n) F f₀) :=
      hairyBase f₀ '' W ∪
        if h : ∃ z, ∃ hz : z ∈ W, p.val.fst ∈ Vq z hz ∧ p.val.fst ≠ z
        then range (hairyFiber f₀ p.val.fst)
        else hairyFiber f₀ p.val.fst '' (Oq p.val.fst (by
          obtain ⟨z, hz, hzB⟩ := mem_iUnion₂.mp p.property
          rcases hzB with ⟨h1, _⟩ | ⟨hpV, hpz⟩
          · exact h1.symm ▸ hz
          · exact (h ⟨z, hz, hpV, hpz⟩).elim))
    have heq : Hset = ⋃ p : Hset, piece p := by
      ext r
      simp only [mem_iUnion]
      constructor
      · intro hr
        refine ⟨⟨r, hr⟩, Or.inr ?_⟩
        dsimp only [piece]
        split_ifs with h
        · exact ⟨r.snd, rfl⟩
        · obtain ⟨z, hz, hzB⟩ := mem_iUnion₂.mp hr
          rcases hzB with ⟨h1, h2⟩ | ⟨hrV, hrz⟩
          · cases r with | mk rz rt =>
            subst h1
            exact ⟨rt, h2, rfl⟩
          · exact (h ⟨z, hz, hrV, hrz⟩).elim
      · rintro ⟨p, hr⟩
        rcases hr with ⟨w, hwW, rfl⟩ | hr2
        · change w ∈ hairyBase f₀ ⁻¹' Hset; rw [hHbase]; exact hwW
        · split_ifs at hr2 with h
          · obtain ⟨z, hz, hpV, hpz⟩ := h
            obtain ⟨t, rfl⟩ := hr2
            exact mem_iUnion₂.mpr ⟨z, hz, Or.inr ⟨hpV, hpz⟩⟩
          · obtain ⟨t, htO, rfl⟩ := hr2
            exact mem_iUnion₂.mpr ⟨p.val.fst, _, Or.inl ⟨rfl, htO⟩⟩
    refine ⟨⟨⟨q₀, f₀⟩, by change q₀ ∈ hairyBase f₀ ⁻¹' Hset; rw [hHbase]; exact hq₀W⟩, ?_⟩
    rw [heq]
    refine isPreconnected_iUnion ⟨⟨q₀, f₀⟩, mem_iInter.mpr fun _ ↦ Or.inl ⟨q₀, hq₀W, rfl⟩⟩
      fun p ↦ ?_
    dsimp only [piece]
    split_ifs with h
    · obtain ⟨z, hz, hpV, _⟩ := h
      have hfib : IsPreconnected (range (hairyFiber (Y := Stage Y F f₀ n) f₀ p.val.fst)) := by
        rw [← image_univ]
        exact isPreconnected_univ.image _
          (isEmbedding_hairyFiber f₀ p.val.fst).continuous.continuousOn
      exact hbase_c.union ⟨p.val.fst, f₀⟩ ⟨p.val.fst, hVqW z hz hpV, rfl⟩ ⟨f₀, rfl⟩ hfib
    · have hpW : p.val.fst ∈ W := by
        obtain ⟨z, hz, hzB⟩ := mem_iUnion₂.mp p.property
        rcases hzB with ⟨h1, _⟩ | ⟨hpV, hpz⟩
        · exact h1.symm ▸ hz
        · exact (h ⟨z, hz, hpV, hpz⟩).elim
      exact hbase_c.union ⟨p.val.fst, f₀⟩ ⟨p.val.fst, hpW, rfl⟩ ⟨f₀, hf0Oq p.val.fst hpW, rfl⟩
        ((hOqconn p.val.fst hpW).isPreconnected.image _
          (isEmbedding_hairyFiber f₀ p.val.fst).continuous.continuousOn)
  let W' : Set (Stage Y F f₀ (n + 1)) := stageSuccHomeomorph f₀ n ⁻¹' Hset
  refine ⟨W', hHo.preimage (stageSuccHomeomorph f₀ n).continuous, ?_, ?_, ?_⟩
  · have : W' = (stageSuccHomeomorph f₀ n).symm '' Hset := by
      ext q
      exact ⟨fun hq ↦ ⟨stageSuccHomeomorph f₀ n q, hq, (stageSuccHomeomorph f₀ n).left_inv q⟩,
        fun ⟨p, hp, hpe⟩ ↦ hpe ▸ by simpa [W'] using hp⟩
    rw [this]
    exact hHconn.image _ (stageSuccHomeomorph f₀ n).symm.continuous.continuousOn
  · intro q hq
    have hqG : stageSuccHomeomorph f₀ n q ∈ G := hHG hq
    simpa [G] using hqG
  · ext q
    have hcomp : stageSuccHomeomorph f₀ n (pad f₀ (Nat.le_succ n) q) = hairyBase f₀ q := by
      refine Hairy.ext (Stage.ext rfl (funext fun i ↦ ?_)) ?_
      · simp only [stageSuccHomeomorph, splitStage, Equiv.coe_fn_mk, Equiv.symm_mk, pad,
          Homeomorph.homeomorph_mk_coe, Fin.val_castSucc, Fin.is_lt, ↓reduceDIte, Fin.eta,
          Fin.val_last, lt_self_iff_false, hairyBase]
      · simp only [stageSuccHomeomorph, splitStage, Equiv.coe_fn_mk, Equiv.symm_mk, pad,
          Homeomorph.homeomorph_mk_coe, Fin.val_castSucc, Fin.is_lt, ↓reduceDIte, Fin.eta,
          Fin.val_last, lt_self_iff_false, hairyBase]
    change stageSuccHomeomorph f₀ n (pad f₀ (Nat.le_succ n) q) ∈ Hset ↔ q ∈ W
    rw [hcomp, ← mem_preimage (f := hairyBase f₀), hHbase]

theorem locallyConnectedSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [LocallyConnectedSpace Y] [LocallyConnectedSpace F] [ConnectedSpace F] (f₀ : F) :
    LocallyConnectedSpace (Space Y F f₀) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨m, hm⟩ := x.eventually_eq
  obtain ⟨p₀, rfl⟩ := mem_stageSet_iff.mpr hm
  have : LocallyConnectedSpace (Stage Y F f₀ m) := stage_locallyConnected f₀ m
  obtain ⟨W₀, hW₀o, hp₀W₀, hW₀conn, hW₀sub⟩ :=
    open_connected_nhd (isOpen_iff.mp hU₀o m) hxU₀
  let StageRec (k : ℕ) :=
    {W : Set (Stage Y F f₀ (m + k)) //
      IsOpen W ∧ IsConnected W ∧ W ⊆ embed f₀ (m + k) ⁻¹' U₀}
  let s0 : StageRec 0 := ⟨W₀, hW₀o, hW₀conn, hW₀sub⟩
  let next (k : ℕ) (s : StageRec k) :
      {t : StageRec (k + 1) // pad f₀ (Nat.le_succ (m + k)) ⁻¹' t.val = s.val} := by
    have h := locallyConnected_step hU₀o (m + k) s.val s.property.1 s.property.2.1 s.property.2.2
    exact ⟨⟨h.choose, h.choose_spec.1, h.choose_spec.2.1, h.choose_spec.2.2.1⟩,
      h.choose_spec.2.2.2⟩
  let seq : ∀ k : ℕ, StageRec k := Nat.rec s0 fun k prev ↦ (next k prev).val
  have hstep_img : ∀ k,
      embed f₀ (m + k) '' (seq k).val ⊆ embed f₀ (m + (k + 1)) '' (seq (k + 1)).val := by
    rintro k _ ⟨p, hp, rfl⟩
    have hmem : pad f₀ (Nat.le_succ (m + k)) p ∈ (seq (k + 1)).val := by
      change p ∈ pad f₀ (Nat.le_succ (m + k)) ⁻¹' (seq (k + 1)).val
      rw [(next k (seq k)).property]; exact hp
    exact ⟨pad f₀ (Nat.le_succ (m + k)) p, hmem, embed_pad f₀ (Nat.le_succ (m + k)) p⟩
  have hmono_img : Monotone (fun k ↦ embed f₀ (m + k) '' (seq k).val) :=
    monotone_nat_of_le_succ hstep_img
  have hpre_eq : ∀ k,
      embed f₀ (m + k) ⁻¹' (⋃ j, embed f₀ (m + j) '' (seq j).val) = (seq k).val := by
    intro k
    ext p
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨j, q, hq, heq⟩
      by_cases hkj : k ≤ j
      · have hle : ∀ d : ℕ, pad f₀ (by omega : m + k ≤ m + (k + d)) ⁻¹' (seq (k + d)).val =
            (seq k).val := by
          intro d
          induction d with
          | zero =>
            ext u
            have hpad : pad f₀ (by omega : m + k ≤ m + (k + 0)) u = u :=
              Stage.ext rfl (funext fun i ↦ by simp [pad])
            simp only [Nat.add_zero, mem_preimage, hpad]
          | succ d ih =>
            ext u
            have hcomp : pad f₀ (by omega : m + k ≤ m + (k + d + 1)) u =
                pad f₀ (Nat.le_succ (m + (k + d)))
                  (pad f₀ (by omega : m + k ≤ m + (k + d)) u) := by
              refine Stage.ext rfl (funext fun i ↦ ?_)
              by_cases h1 : i.val < m + k
              · have h2 : i.val < m + (k + d) := by omega
                simp only [pad, h1, ↓reduceDIte, Nat.succ_eq_add_one, h2]
              · by_cases h2 : i.val < m + (k + d) <;> simp [pad, h1, h2]
            change pad f₀ (by omega : m + k ≤ m + (k + d + 1)) u ∈ (seq (k + d + 1)).val ↔ _
            rw [hcomp, ← mem_preimage (f := pad f₀ (Nat.le_succ (m + (k + d)))),
              (next (k + d) (seq (k + d))).property]
            exact Set.ext_iff.mp ih u
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
        have hEq : q = pad f₀ (by omega : m + k ≤ m + (k + d)) p :=
          embed_injective f₀ (m + (k + d))
            (heq.trans (embed_pad f₀ (by omega : m + k ≤ m + (k + d)) p).symm)
        have : pad f₀ (by omega : m + k ≤ m + (k + d)) p ∈ (seq (k + d)).val := hEq ▸ hq
        exact (hle d) ▸ this
      · have hjk : j ≤ k := le_of_not_ge hkj
        obtain ⟨p', hp', heq'⟩ := hmono_img hjk ⟨q, hq, heq⟩
        exact embed_injective f₀ (m + k) heq' ▸ hp'
    · intro hp; exact ⟨k, p, hp, rfl⟩
  let V : Set (Space Y F f₀) := ⋃ j, embed f₀ (m + j) '' (seq j).val
  have hVo : IsOpen V := by
    rw [isOpen_iff]
    intro N
    by_cases hNm : m ≤ N
    · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm
      rw [hpre_eq k]; exact (seq k).property.1
    · have hle : N ≤ m := le_of_not_ge hNm
      have heq : embed f₀ N ⁻¹' V = pad f₀ hle ⁻¹' (embed f₀ m ⁻¹' V) := by
        ext p; simp only [mem_preimage, embed_pad]
      have h0 : embed f₀ m ⁻¹' V = (seq 0).val := hpre_eq 0
      rw [heq, h0]
      exact (seq 0).property.1.preimage (isClosedEmbedding_pad f₀ hle).continuous
  have hxV : embed f₀ m p₀ ∈ V := mem_iUnion.mpr ⟨0, p₀, hp₀W₀, rfl⟩
  have hVU : V ⊆ U₀ := by
    rintro _ ⟨_, ⟨j, rfl⟩, p, hp, rfl⟩
    exact (seq j).property.2.2 hp
  have hVconn : IsPreconnected V :=
    isPreconnected_iUnion ⟨embed f₀ m p₀, mem_iInter.mpr fun j ↦
      hmono_img (Nat.zero_le j) ⟨p₀, hp₀W₀, rfl⟩⟩ fun j ↦
        (seq j).property.2.1.isPreconnected.image _
          (isClosedEmbedding_embed f₀ (m + j)).continuous.continuousOn
  exact ⟨V, hVo.mem_nhds hxV, hVconn, hVU.trans hU₀U⟩

/-- Continuous retraction `Space Y F f₀ → Y`. -/
def retractBase {Y F : Type} {f₀ : F} (x : Space Y F f₀) : Y := x.base

theorem continuous_retractBase {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) :
    Continuous (retractBase (Y := Y) (F := F) (f₀ := f₀)) := by
  have hcomp : retractBase (Y := Y) (F := F) (f₀ := f₀) = stageZeroHomeomorph f₀ ∘ retract 0 := by
    funext x; rfl
  rw [hcomp]
  exact (stageZeroHomeomorph f₀).continuous.comp (continuous_retract f₀ 0)

/-- Closed embedding `Y → Space Y F f₀`. -/
def embedBase {Y F : Type} (f₀ : F) (y : Y) : Space Y F f₀ :=
  embed f₀ 0 ⟨y, Fin.elim0⟩

theorem isClosedEmbedding_embedBase {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F] (f₀ : F) :
    IsClosedEmbedding (embedBase (Y := Y) f₀) := by
  have hcomp : embedBase (Y := Y) f₀ = embed f₀ 0 ∘ (stageZeroHomeomorph f₀).symm := by
    funext y; rfl
  rw [hcomp]
  exact (isClosedEmbedding_embed f₀ 0).comp (stageZeroHomeomorph f₀).symm.isClosedEmbedding

theorem card_eq_left {Y F : Type} [Infinite Y] (f₀ : F) (hFY : #F ≤ #Y) :
    #(Space Y F f₀) = #Y := by
  apply le_antisymm
  · let surj : (Σ N : ℕ, Stage Y F f₀ N) → Space Y F f₀ := fun p ↦ embed f₀ p.1 p.2
    have hsurj : Function.Surjective surj := fun x ↦ by
      obtain ⟨N, hN⟩ := x.eventually_eq
      obtain ⟨p, hp⟩ := mem_stageSet_iff.mpr hN
      exact ⟨⟨N, p⟩, hp⟩
    refine (mk_le_of_surjective hsurj).trans ?_
    rw [mk_sigma]
    have hle : ∀ N : ℕ, #(Stage Y F f₀ N) ≤ #Y := fun N ↦ by
      have heq : #(Stage Y F f₀ N) = #(Y × (Fin N → F)) :=
        Cardinal.mk_congr
          { toFun := fun p ↦ (p.base, p.coords)
            invFun := fun p ↦ ⟨p.1, p.2⟩
            left_inv := fun _ ↦ rfl
            right_inv := fun _ ↦ rfl }
      rw [heq, mk_prod, mk_pi, Cardinal.prod_const, mk_fin]
      simp only [lift_id]
      have hpow : #F ^ (N : Cardinal) ≤ #Y := by
        by_cases hN : N = 0
        · subst hN; simp only [CharP.cast_eq_zero, power_zero, one_le_aleph0.trans (aleph0_le_mk Y)]
        · exact (power_le_power_right hFY).trans (power_nat_le (aleph0_le_mk Y))
      exact mul_le_of_le (aleph0_le_mk Y) le_rfl hpow
    exact (Cardinal.sum_le_sum _ _ hle).trans (by
      rw [Cardinal.sum_const, mk_nat]
      simp only [lift_id]
      exact mul_le_of_le (aleph0_le_mk Y) (aleph0_le_mk Y) le_rfl)
  · exact mk_le_of_injective (f := embedBase f₀) fun y₁ y₂ h ↦ congrArg Space.base h

theorem card_eq_right {Y F : Type} [Nonempty Y] [Infinite F] (f₀ : F) (hYF : #Y ≤ #F) :
    #(Space Y F f₀) = #F := by
  apply le_antisymm
  · let surj : (Σ N : ℕ, Stage Y F f₀ N) → Space Y F f₀ := fun p ↦ embed f₀ p.1 p.2
    have hsurj : Function.Surjective surj := fun x ↦ by
      obtain ⟨N, hN⟩ := x.eventually_eq
      obtain ⟨p, hp⟩ := mem_stageSet_iff.mpr hN
      exact ⟨⟨N, p⟩, hp⟩
    refine (mk_le_of_surjective hsurj).trans ?_
    rw [mk_sigma]
    have hle : ∀ N : ℕ, #(Stage Y F f₀ N) ≤ #F := fun N ↦ by
      have heq : #(Stage Y F f₀ N) = #(Y × (Fin N → F)) :=
        Cardinal.mk_congr
          { toFun := fun p ↦ (p.base, p.coords)
            invFun := fun p ↦ ⟨p.1, p.2⟩
            left_inv := fun _ ↦ rfl
            right_inv := fun _ ↦ rfl }
      rw [heq, mk_prod, mk_pi, Cardinal.prod_const, mk_fin]
      simp only [lift_id]
      have hpow : #F ^ (N : Cardinal) ≤ #F := by
        by_cases hN : N = 0
        · subst hN; simp only [CharP.cast_eq_zero, power_zero, one_le_aleph0.trans (aleph0_le_mk F)]
        · exact power_nat_le (aleph0_le_mk F)
      exact mul_le_of_le (aleph0_le_mk F) hYF hpow
    exact (Cardinal.sum_le_sum _ _ hle).trans (by
      rw [Cardinal.sum_const, mk_nat]
      simp only [lift_id]
      exact mul_le_of_le (aleph0_le_mk F) (aleph0_le_mk F) le_rfl)
  · obtain ⟨y₀⟩ := ‹Nonempty Y›
    let inj : F → Space Y F f₀ := fun t ↦ embed f₀ 1 ⟨y₀, fun _ ↦ t⟩
    exact mk_le_of_injective (f := inj) fun t₁ t₂ h ↦ by
      have h1 := embed_injective f₀ 1 h
      exact congrFun (congrArg Stage.coords h1) ⟨0, Nat.zero_lt_one⟩

/-! ### Zero-dimensionality -/

private theorem hairy_zeroDimensional {Y F : Type*} [TopologicalSpace Y] [TopologicalSpace F]
    [T1Space Y] [T1Space F] [ZeroDimensionalSpace Y] [ZeroDimensionalSpace F] (f₀ : F) :
    ZeroDimensionalSpace (Hairy Y F f₀) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun ⟨py, pt⟩ U hpU hUo ↦ ?_
  have hbasY := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := Y)).mp inferInstance
  have hbasF := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen (X := F)).mp inferInstance
  by_cases hpf : pt = f₀
  · subst pt
    obtain ⟨O, hOcl, hf₀O, hOU⟩ :=
      hbasF.exists_subset_of_mem_open hpU ((isOpen_hairy_iff.mp hUo).1 py)
    obtain ⟨W, hWo, hpW, hWU⟩ := (isOpen_hairy_iff.mp hUo).2 py hpU
    obtain ⟨W', hW'cl, hpW', hW'W⟩ := hbasY.exists_subset_of_mem_open hpW hWo
    refine ⟨hairyBasic f₀ py W' O, ⟨?_, isOpen_hairyBasic hW'cl.isOpen hpW' hOcl.isOpen⟩, ?_, ?_⟩
    · rw [← isOpen_compl_iff, isOpen_hairy_iff]
      refine ⟨fun z ↦ ?_, fun z hz ↦ ?_⟩
      · by_cases hzp : z = py
        · subst z
          have heq : {t : F | (⟨py, t⟩ : Hairy Y F f₀) ∈ (hairyBasic f₀ py W' O)ᶜ} = Oᶜ := by
            ext t; simp only [hairyBasic, ne_eq, mem_compl_iff, mem_ofPred_eq, true_and,
                not_true_eq_false, and_false, or_false]
          rw [heq]; exact hOcl.isClosed.isOpen_compl
        · by_cases hzW : z ∈ W'
          · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ (hairyBasic f₀ py W' O)ᶜ} = ∅ := by
              ext t; simp only [hairyBasic, ne_eq, mem_compl_iff, mem_ofPred_eq, hzp, false_and,
                  hzW, not_false_eq_true, and_self, or_true, not_true_eq_false, ofPred_false,
                  mem_empty_iff_false]
            rw [heq]; exact isOpen_empty
          · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ (hairyBasic f₀ py W' O)ᶜ} = Set.univ := by
              ext t; simp only [hairyBasic, ne_eq, mem_compl_iff, mem_ofPred_eq, hzp, false_and,
                  hzW, not_false_eq_true, and_true, or_self, ofPred_true, mem_univ]
            rw [heq]; exact isOpen_univ
      · have hzW' : z ∉ W' := by
          intro hzW'
          by_cases hzp : z = py
          · subst z; exact hz (Or.inl ⟨rfl, hf₀O⟩)
          · exact hz (Or.inr ⟨hzW', hzp⟩)
        refine ⟨W'ᶜ, hW'cl.isClosed.isOpen_compl, hzW', fun u hu _ t hmem ↦ ?_⟩
        rcases hmem with ⟨rfl, _⟩ | ⟨huW', _⟩
        · exact hu hpW'
        · exact hu huW'
    · exact Or.inl ⟨rfl, hf₀O⟩
    · rintro ⟨q1, q2⟩ (⟨hq1, hq2⟩ | ⟨hqW', hqne⟩)
      · dsimp only at hq1 hq2; subst q1; exact hOU hq2
      · exact hWU q1 (hW'W hqW') hqne q2
  · have hopenF : IsOpen ({t : F | (⟨py, t⟩ : Hairy Y F f₀) ∈ U} \ {f₀}) :=
      ((isOpen_hairy_iff.mp hUo).1 py).sdiff isClosed_singleton
    have hmemF : pt ∈ {t : F | (⟨py, t⟩ : Hairy Y F f₀) ∈ U} \ {f₀} := ⟨hpU, hpf⟩
    obtain ⟨O, hOcl, hpO, hOU⟩ := hbasF.exists_subset_of_mem_open hmemF hopenF
    let V : Set (Hairy Y F f₀) := {q | q.fst = py ∧ q.snd ∈ O}
    have hf₀nO : f₀ ∉ O := fun h ↦ (hOU h).2 rfl
    have hVo : IsOpen V := by
      rw [isOpen_hairy_iff]
      refine ⟨fun z ↦ ?_, fun z hz ↦ (hf₀nO hz.2).elim⟩
      by_cases hzp : z = py
      · subst z
        have heq : {t : F | (⟨py, t⟩ : Hairy Y F f₀) ∈ V} = O := by ext t; simp only [
            mem_ofPred_eq, true_and, ofPred_mem_eq, V]
        rw [heq]; exact hOcl.isOpen
      · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ V} = ∅ := by ext t; simp only [mem_ofPred_eq,
          hzp, false_and, ofPred_false, mem_empty_iff_false, V]
        rw [heq]; exact isOpen_empty
    have hVco : IsOpen Vᶜ := by
      rw [isOpen_hairy_iff]
      refine ⟨fun z ↦ ?_, fun z _ ↦ ?_⟩
      · by_cases hzp : z = py
        · subst z
          have heq : {t : F | (⟨py, t⟩ : Hairy Y F f₀) ∈ Vᶜ} = Oᶜ := by ext t; simp only [
              mem_compl_iff, mem_ofPred_eq, true_and, V]
          rw [heq]; exact hOcl.isClosed.isOpen_compl
        · have heq : {t : F | (⟨z, t⟩ : Hairy Y F f₀) ∈ Vᶜ} = Set.univ := by ext t; simp only [
            mem_compl_iff, mem_ofPred_eq, hzp, false_and, not_false_eq_true, ofPred_true, mem_univ,
            V]
          rw [heq]; exact isOpen_univ
      · by_cases hzp : z = py
        · subst z
          exact ⟨Set.univ, isOpen_univ, trivial, fun u _ hup t ⟨h1, _⟩ ↦ hup h1⟩
        · exact ⟨{py}ᶜ, isClosed_singleton.isOpen_compl, hzp,
            fun u hu _ t ⟨h1, _⟩ ↦ hu h1⟩
    refine ⟨V, ⟨isOpen_compl_iff.mp hVco, hVo⟩, ⟨rfl, hpO⟩, fun ⟨q1, q2⟩ ⟨hq1, hq2⟩ ↦ ?_⟩
    dsimp only at hq1 hq2; subst q1; exact (hOU hq2).1

private theorem stage_zeroDimensional {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [ZeroDimensionalSpace Y] [ZeroDimensionalSpace F] (f₀ : F) :
    ∀ n : ℕ, ZeroDimensionalSpace (Stage Y F f₀ n)
  | 0 => (Homeomorph.zeroDimensionalSpace_iff (stageZeroHomeomorph f₀)).mpr inferInstance
  | n + 1 => by
    have : ZeroDimensionalSpace (Stage Y F f₀ n) := stage_zeroDimensional f₀ n
    have : ZeroDimensionalSpace (Hairy (Stage Y F f₀ n) F f₀) := hairy_zeroDimensional f₀
    exact (Homeomorph.zeroDimensionalSpace_iff (stageSuccHomeomorph f₀ n)).mpr inferInstance

private theorem zeroDimensional_step {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [ZeroDimensionalSpace Y] [ZeroDimensionalSpace F] {f₀ : F}
    {U : Set (Space Y F f₀)} (hUo : IsOpen U) (n : ℕ) (C : Set (Stage Y F f₀ n))
    (hCcl : IsClopen C) (hCU : C ⊆ embed f₀ n ⁻¹' U) :
    ∃ C' : Set (Stage Y F f₀ (n + 1)),
      IsClopen C' ∧ C' ⊆ embed f₀ (n + 1) ⁻¹' U ∧ pad f₀ (Nat.le_succ n) ⁻¹' C' = C := by
  have : ZeroDimensionalSpace (Stage Y F f₀ (n + 1)) := stage_zeroDimensional f₀ (n + 1)
  have hbas := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen
    (X := Stage Y F f₀ (n + 1))).mp inferInstance
  let K : Set (Stage Y F f₀ (n + 1)) := pad f₀ (Nat.le_succ n) '' C
  have hKc : IsCompact K := hCcl.isClosed.isCompact.image (isClosedEmbedding_pad f₀ _).continuous
  have hVo : IsOpen (embed f₀ (n + 1) ⁻¹' U) := isOpen_iff.mp hUo (n + 1)
  have hKV : K ⊆ embed f₀ (n + 1) ⁻¹' U := by
    rintro _ ⟨p, hp, rfl⟩
    change embed f₀ (n + 1) (pad f₀ (Nat.le_succ n) p) ∈ U
    rw [embed_pad]
    exact hCU hp
  have hex : ∀ q : K, ∃ B : Set (Stage Y F f₀ (n + 1)),
      IsClopen B ∧ q.val ∈ B ∧ B ⊆ embed f₀ (n + 1) ⁻¹' U :=
    fun q ↦ hbas.exists_subset_of_mem_open (hKV q.property) hVo
  choose B hBcl hqB hBV using hex
  obtain ⟨Ffin, hFcov⟩ := hKc.elim_finite_subcover B (fun q ↦ (hBcl q).isOpen)
    fun q hq ↦ mem_iUnion.mpr ⟨⟨q, hq⟩, hqB ⟨q, hq⟩⟩
  let D : Set (Stage Y F f₀ (n + 1)) := ⋃ q ∈ Ffin, B q
  have hDcl : IsClopen D := isClopen_biUnion_finset fun q _ ↦ hBcl q
  have hDV : D ⊆ embed f₀ (n + 1) ⁻¹' U := iUnion₂_subset fun q _ ↦ hBV q
  let proj : Stage Y F f₀ (n + 1) → Stage Y F f₀ n := hairyProj ∘ stageSuccHomeomorph f₀ n
  have hprojc : Continuous proj :=
    (continuous_hairyProj f₀).comp (stageSuccHomeomorph f₀ n).continuous
  have hproj_pad : ∀ p : Stage Y F f₀ n, proj (pad f₀ (Nat.le_succ n) p) = p := fun p ↦ by
    refine Stage.ext rfl (funext fun i ↦ ?_)
    simp only [stageSuccHomeomorph, splitStage, Equiv.coe_fn_mk, Equiv.symm_mk,
        Homeomorph.homeomorph_mk_coe, pad, Function.comp_apply, hairyProj, Fin.val_castSucc,
        Fin.is_lt, ↓reduceDIte, Fin.eta, proj]
  refine ⟨D ∩ proj ⁻¹' C, hDcl.inter (hCcl.preimage hprojc), inter_subset_left.trans hDV, ?_⟩
  ext p
  simp only [mem_preimage, mem_inter_iff, hproj_pad]
  exact ⟨fun h ↦ h.2, fun hp ↦ ⟨hFcov ⟨p, hp, rfl⟩, hp⟩⟩

theorem zeroDimensionalSpace {Y F : Type} [TopologicalSpace Y] [TopologicalSpace F]
    [CompactSpace Y] [CompactSpace F] [T2Space Y] [T2Space F]
    [ZeroDimensionalSpace Y] [ZeroDimensionalSpace F] (f₀ : F) :
    ZeroDimensionalSpace (Space Y F f₀) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hxU hUo ↦ ?_
  obtain ⟨m, hm⟩ := x.eventually_eq
  obtain ⟨p₀, rfl⟩ := mem_stageSet_iff.mpr hm
  have : ZeroDimensionalSpace (Stage Y F f₀ m) := stage_zeroDimensional f₀ m
  have hbasm := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen
    (X := Stage Y F f₀ m)).mp inferInstance
  obtain ⟨C₀, hC₀cl, hp₀C₀, hC₀U⟩ := hbasm.exists_subset_of_mem_open hxU (isOpen_iff.mp hUo m)
  let StageRec (k : ℕ) :=
    {C : Set (Stage Y F f₀ (m + k)) // IsClopen C ∧ C ⊆ embed f₀ (m + k) ⁻¹' U}
  let s0 : StageRec 0 := ⟨C₀, hC₀cl, hC₀U⟩
  let next (k : ℕ) (s : StageRec k) :
      {t : StageRec (k + 1) // pad f₀ (Nat.le_succ (m + k)) ⁻¹' t.val = s.val} := by
    have h := zeroDimensional_step hUo (m + k) s.val s.property.1 s.property.2
    exact ⟨⟨h.choose, h.choose_spec.1, h.choose_spec.2.1⟩, h.choose_spec.2.2⟩
  let seq : ∀ k : ℕ, StageRec k := Nat.rec s0 fun k prev ↦ (next k prev).val
  have hstep_img : ∀ k,
      embed f₀ (m + k) '' (seq k).val ⊆ embed f₀ (m + (k + 1)) '' (seq (k + 1)).val := by
    rintro k _ ⟨p, hp, rfl⟩
    have hmem : pad f₀ (Nat.le_succ (m + k)) p ∈ (seq (k + 1)).val := by
      change p ∈ pad f₀ (Nat.le_succ (m + k)) ⁻¹' (seq (k + 1)).val
      rw [(next k (seq k)).property]; exact hp
    exact ⟨pad f₀ (Nat.le_succ (m + k)) p, hmem, embed_pad f₀ (Nat.le_succ (m + k)) p⟩
  have hmono_img : Monotone (fun k ↦ embed f₀ (m + k) '' (seq k).val) :=
    monotone_nat_of_le_succ hstep_img
  have hpre_eq : ∀ k,
      embed f₀ (m + k) ⁻¹' (⋃ j, embed f₀ (m + j) '' (seq j).val) = (seq k).val := by
    intro k
    ext p
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨j, q, hq, heq⟩
      by_cases hkj : k ≤ j
      · have hle : ∀ d : ℕ, pad f₀ (by omega : m + k ≤ m + (k + d)) ⁻¹' (seq (k + d)).val =
            (seq k).val := by
          intro d
          induction d with
          | zero =>
            ext u
            have hpad : pad f₀ (by omega : m + k ≤ m + (k + 0)) u = u :=
              Stage.ext rfl (funext fun i ↦ by simp [pad])
            simp only [Nat.add_zero, mem_preimage, hpad]
          | succ d ih =>
            ext u
            have hcomp : pad f₀ (by omega : m + k ≤ m + (k + d + 1)) u =
                pad f₀ (Nat.le_succ (m + (k + d)))
                  (pad f₀ (by omega : m + k ≤ m + (k + d)) u) := by
              refine Stage.ext rfl (funext fun i ↦ ?_)
              by_cases h1 : i.val < m + k
              · have h2 : i.val < m + (k + d) := by omega
                simp only [pad, h1, ↓reduceDIte, Nat.succ_eq_add_one, h2]
              · by_cases h2 : i.val < m + (k + d) <;> simp [pad, h1, h2]
            change pad f₀ (by omega : m + k ≤ m + (k + d + 1)) u ∈ (seq (k + d + 1)).val ↔ _
            rw [hcomp, ← mem_preimage (f := pad f₀ (Nat.le_succ (m + (k + d)))),
              (next (k + d) (seq (k + d))).property]
            exact Set.ext_iff.mp ih u
        obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
        have hEq : q = pad f₀ (by omega : m + k ≤ m + (k + d)) p :=
          embed_injective f₀ (m + (k + d))
            (heq.trans (embed_pad f₀ (by omega : m + k ≤ m + (k + d)) p).symm)
        have : pad f₀ (by omega : m + k ≤ m + (k + d)) p ∈ (seq (k + d)).val := hEq ▸ hq
        exact (hle d) ▸ this
      · have hjk : j ≤ k := le_of_not_ge hkj
        obtain ⟨p', hp', heq'⟩ := hmono_img hjk ⟨q, hq, heq⟩
        exact embed_injective f₀ (m + k) heq' ▸ hp'
    · intro hp; exact ⟨k, p, hp, rfl⟩
  let V : Set (Space Y F f₀) := ⋃ j, embed f₀ (m + j) '' (seq j).val
  have hVcl : IsClopen V := by
    refine ⟨?_, ?_⟩
    · rw [← isOpen_compl_iff, isOpen_iff]
      intro N
      rw [preimage_compl]
      by_cases hNm : m ≤ N
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm
        rw [hpre_eq k]; exact (seq k).property.1.isClosed.isOpen_compl
      · have hle : N ≤ m := le_of_not_ge hNm
        have heq : embed f₀ N ⁻¹' V = pad f₀ hle ⁻¹' (embed f₀ m ⁻¹' V) := by
          ext p; simp only [mem_preimage, embed_pad]
        have h0 : embed f₀ m ⁻¹' V = (seq 0).val := hpre_eq 0
        rw [heq, h0, ← preimage_compl]
        exact (seq 0).property.1.isClosed.isOpen_compl.preimage
          (isClosedEmbedding_pad f₀ hle).continuous
    · rw [isOpen_iff]
      intro N
      by_cases hNm : m ≤ N
      · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hNm
        rw [hpre_eq k]; exact (seq k).property.1.isOpen
      · have hle : N ≤ m := le_of_not_ge hNm
        have heq : embed f₀ N ⁻¹' V = pad f₀ hle ⁻¹' (embed f₀ m ⁻¹' V) := by
          ext p; simp only [mem_preimage, embed_pad]
        have h0 : embed f₀ m ⁻¹' V = (seq 0).val := hpre_eq 0
        rw [heq, h0]
        exact (seq 0).property.1.isOpen.preimage (isClosedEmbedding_pad f₀ hle).continuous
  refine ⟨V, hVcl, mem_iUnion.mpr ⟨0, p₀, hp₀C₀, rfl⟩, ?_⟩
  rintro _ ⟨_, ⟨j, rfl⟩, p, hp, rfl⟩
  exact (seq j).property.2 hp

end TopologyByExample.HairyColimit
