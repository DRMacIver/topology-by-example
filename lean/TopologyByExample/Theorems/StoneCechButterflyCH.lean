/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.StoneCechRemainder

/-!
# `TopologyByExample.Theorems.StoneCechButterflyCH`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.StoneCechButterflyStep
section _Consolidated_001

/-!
# The countable extension step for butterfly wings

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.StoneCechRemainder

/-- Basic complements agree with complements of supports. -/
theorem basic_compl (A : Set ℕ) : basic Aᶜ = (basic A)ᶜ := by
  ext p
  exact Ultrafilter.compl_mem_iff_notMem

/-- Basic intersections agree with intersections of supports. -/
theorem basic_inter (A B : Set ℕ) : basic (A ∩ B) = basic A ∩ basic B := by
  ext p
  exact inter_mem_iff

/-- Basic unions agree with unions of supports. -/
theorem basic_union (A B : Set ℕ) : basic (A ∪ B) = basic A ∪ basic B := by
  ext p
  exact Ultrafilter.union_mem_iff

/-- Basic differences agree with differences of supports. -/
theorem basic_sdiff (A B : Set ℕ) : basic (A \ B) = basic A \ basic B := by
  simp only [sdiff_eq_compl_inter, basic_inter, basic_compl]

/-- Countably many basic neighbourhoods have two disjoint nonempty basic subsets,
both avoiding the original point. -/
theorem exists_two_common_basics (p : Carrier) (A : ℕ → Set ℕ)
    (hA : ∀ n, p ∈ basic (A n)) :
    ∃ E F : Set ℕ, (basic E).Nonempty ∧ (basic F).Nonempty ∧
      Disjoint (basic E) (basic F) ∧ p ∉ basic E ∧ p ∉ basic F ∧
      (∀ n, basic E ⊆ basic (A n)) ∧ (∀ n, basic F ⊆ basic (A n)) := by
  obtain ⟨S, hS, hSA⟩ := exists_infinite_common_support p.property hA
  obtain ⟨T, hTS, hT, hTp⟩ := exists_infinite_subset_notMem hS p.val
  let e := hT.natEmbedding
  let E : Set ℕ := range (fun n ↦ (e (2 * n)).val)
  let F : Set ℕ := range (fun n ↦ (e (2 * n + 1)).val)
  have hi (k : ℕ) : Function.Injective (fun n ↦ (e (2 * n + k)).val) := by
    intro m n he
    have := e.injective (Subtype.ext he)
    omega
  have hET : E ⊆ T := by
    rintro _ ⟨n, rfl⟩; exact (e _).property
  have hFT : F ⊆ T := by
    rintro _ ⟨n, rfl⟩; exact (e _).property
  have hEF : Disjoint E F := by
    apply disjoint_left.mpr
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have := e.injective (Subtype.ext hn)
    omega
  have hEI : E.Infinite := by
    simpa only [Nat.add_zero] using infinite_range_of_injective (hi 0)
  refine ⟨E, F, (basic_nonempty_iff E).mpr hEI,
    (basic_nonempty_iff F).mpr (infinite_range_of_injective (hi 1)), ?_, ?_, ?_, ?_, ?_⟩
  · apply (disjoint_basic_iff E F).mpr
    rw [hEF.inter_eq]
    exact finite_empty
  · exact fun hp ↦ hTp (mem_of_superset hp hET)
  · exact fun hp ↦ hTp (mem_of_superset hp hFT)
  · intro n q hq
    exact hSA q.val q.property (mem_of_superset hq (hET.trans hTS)) n
  · intro n q hq
    exact hSA q.val q.property (mem_of_superset hq (hFT.trans hTS)) n

/-- Extend two countable disjoint wings while covering the complement of a prescribed
basic neighbourhood and meeting that neighbourhood on both sides. -/
theorem butterfly_step (p : Carrier) (A B : ℕ → Set ℕ)
    (hA : ∀ n, p ∉ basic (A n)) (hB : ∀ n, p ∉ basic (B n))
    (hd : Disjoint (⋃ n, basic (A n)) (⋃ n, basic (B n)))
    (N : Set ℕ) (hN : p ∈ basic N) :
    ∃ U V : Set ℕ,
      Disjoint ((⋃ n, basic (A n)) ∪ basic U) ((⋃ n, basic (B n)) ∪ basic V) ∧
      p ∉ basic U ∧ p ∉ basic V ∧
      (basic N)ᶜ ⊆ basic U ∪ basic V ∧
      (basic U ∩ basic N).Nonempty ∧ (basic V ∩ basic N).Nonempty := by
  classical
  have hi : ∀ n m, (A n ∩ B m).Finite := by
    intro n m
    apply (disjoint_basic_iff (A n) (B m)).mp
    exact hd.mono (subset_iUnion (fun k ↦ basic (A k)) n)
      (subset_iUnion (fun k ↦ basic (B k)) m)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hi
  have hAK : (⋃ n, basic (A n)) ⊆ basic C := by
    rintro q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact mem_of_almostSubset q.property hn (hAC n)
  have hBK : (⋃ n, basic (B n)) ⊆ (basic C)ᶜ := by
    rintro q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact Ultrafilter.compl_mem_iff_notMem.mp (mem_of_almostSubset q.property hn (hBC n))
  let T : ℕ → Set ℕ := fun n ↦ (N ∩ (A n)ᶜ) ∩ (B n)ᶜ
  have hT : ∀ n, p ∈ basic (T n) := by
    intro n
    exact inter_mem (inter_mem hN (Ultrafilter.compl_mem_iff_notMem.mpr (hA n)))
      (Ultrafilter.compl_mem_iff_notMem.mpr (hB n))
  obtain ⟨E, F, hE, hF, hEF, hpE, hpF, hET, hFT⟩ := exists_two_common_basics p T hT
  have he (q : Carrier) (hq : q ∈ basic E) :
      q ∈ basic N ∧ q ∉ ⋃ n, basic (A n) ∧ q ∉ ⋃ n, basic (B n) := by
    have ht (n) := hET n hq
    simp only [T, basic_inter, basic_compl, mem_inter_iff, mem_compl_iff] at ht
    exact ⟨(ht 0).1.1, fun ha ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact (ht n).1.2 hn, fun hb ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hb
      exact (ht n).2 hn⟩
  have hf (q : Carrier) (hq : q ∈ basic F) :
      q ∈ basic N ∧ q ∉ ⋃ n, basic (A n) ∧ q ∉ ⋃ n, basic (B n) := by
    have ht (n) := hFT n hq
    simp only [T, basic_inter, basic_compl, mem_inter_iff, mem_compl_iff] at ht
    exact ⟨(ht 0).1.1, fun ha ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp ha
      exact (ht n).1.2 hn, fun hb ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hb
      exact (ht n).2 hn⟩
  refine ⟨(C \ N) ∪ E, (Cᶜ \ N) ∪ F, ?_⟩
  simp only [basic_union, basic_sdiff, basic_compl]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro q hqA hqB
    rcases hqA with ha | ha | ha
    · rcases hqB with hb | hb | hb
      · exact hBK hb (hAK ha)
      · exact hb.1 (hAK ha)
      · exact (hf q hb).2.1 ha
    · rcases hqB with hb | hb | hb
      · exact hBK hb ha.1
      · exact hb.1 ha.1
      · exact ha.2 (hf q hb).1
    · rcases hqB with hb | hb | hb
      · exact (he q ha).2.2 hb
      · exact hb.2 (he q ha).1
      · exact disjoint_left.mp hEF ha hb
  · simp only [mem_union, Set.mem_sdiff]
    exact fun h ↦ h.elim (fun h ↦ h.2 hN) hpE
  · simp only [mem_union, Set.mem_sdiff]
    exact fun h ↦ h.elim (fun h ↦ h.2 hN) hpF
  · intro q hq
    by_cases hc : q ∈ basic C
    · exact Or.inl (Or.inl ⟨hc, hq⟩)
    · exact Or.inr (Or.inl ⟨hc, hq⟩)
  · obtain ⟨q, hq⟩ := hE
    exact ⟨q, Or.inr hq, (he q hq).1⟩
  · obtain ⟨q, hq⟩ := hF
    exact ⟨q, Or.inr hq, (hf q hq).1⟩

/-- The butterfly extension step also applies to an arbitrary countable set of
previous stages, including an empty initial segment. -/
theorem butterfly_step_countable {ι : Type*} [Countable ι] (p : Carrier)
    (A B : ι → Set ℕ)
    (hA : ∀ i, p ∉ basic (A i)) (hB : ∀ i, p ∉ basic (B i))
    (hd : Disjoint (⋃ i, basic (A i)) (⋃ i, basic (B i)))
    (N : Set ℕ) (hN : p ∈ basic N) :
    ∃ U V : Set ℕ,
      Disjoint ((⋃ i, basic (A i)) ∪ basic U) ((⋃ i, basic (B i)) ∪ basic V) ∧
      p ∉ basic U ∧ p ∉ basic V ∧
      (basic N)ᶜ ⊆ basic U ∪ basic V ∧
      (basic U ∩ basic N).Nonempty ∧ (basic V ∩ basic N).Nonempty := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ι)
  have heq (D : ι → Set ℕ) :
      (⋃ n, basic ((e n).elim ∅ D)) = ⋃ i, basic (D i) := by
    ext q
    constructor
    · intro hq
      obtain ⟨n, hn⟩ := mem_iUnion.mp hq
      cases hen : e n with
      | none => simp [hen, basic] at hn
      | some i => exact mem_iUnion.mpr ⟨i, by simpa [hen] using hn⟩
    · intro hq
      obtain ⟨i, hi⟩ := mem_iUnion.mp hq
      obtain ⟨n, hn⟩ := he (some i)
      exact mem_iUnion.mpr ⟨n, by simpa [hn] using hi⟩
  have ha : ∀ n, p ∉ basic ((e n).elim ∅ A) := by
    intro n
    cases hen : e n with
    | none => simp [basic]
    | some i => exact hA i
  have hb : ∀ n, p ∉ basic ((e n).elim ∅ B) := by
    intro n
    cases hen : e n with
    | none => simp [basic]
    | some i => exact hB i
  have hd' : Disjoint (⋃ n, basic ((e n).elim ∅ A))
      (⋃ n, basic ((e n).elim ∅ B)) := by
    simpa only [heq] using hd
  simpa only [heq] using butterfly_step p _ _ ha hb hd' N hN

end TopologyByExample.StoneCechRemainder

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.StoneCechButterflyRecursion
section _Consolidated_002

/-!
# Transfinite construction of butterfly wings

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.StoneCechRemainder
/-- Every neighbourhood in the remainder contains a basic neighbourhood. -/
theorem exists_basic_subset (p : Carrier) {U : Set Carrier} (hU : U ∈ 𝓝 p) :
    ∃ A : Set ℕ, p ∈ basic A ∧ basic A ⊆ U := by
  rw [nhds_subtype_eq_comap] at hU
  obtain ⟨V, hV, hVU⟩ := mem_comap.mp hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
  exact ⟨A, hA, fun q hq ↦ hVU (hAV hq)⟩

namespace Butterfly

/-- A pair of supports for the two new pieces at one stage. -/
abbrev Pair := Set ℕ × Set ℕ

/-- The two unions of pieces already constructed are disjoint and omit the point. -/
def Valid (p : Carrier) {ι : Type*} (old : ι → Pair) : Prop :=
  (∀ i, p ∉ basic (old i).1) ∧ (∀ i, p ∉ basic (old i).2) ∧
    Disjoint (⋃ i, basic (old i).1) (⋃ i, basic (old i).2)

/-- One extension preserves the old wings, covers outside its neighbourhood,
and meets that neighbourhood on both sides. -/
def StepSpec (p : Carrier) (N : Set ℕ) {ι : Type*} (old : ι → Pair) (v : Pair) : Prop :=
  Disjoint ((⋃ i, basic (old i).1) ∪ basic v.1)
    ((⋃ i, basic (old i).2) ∪ basic v.2) ∧
    p ∉ basic v.1 ∧ p ∉ basic v.2 ∧ (basic N)ᶜ ⊆ basic v.1 ∪ basic v.2 ∧
    (basic v.1 ∩ basic N).Nonempty ∧ (basic v.2 ∩ basic N).Nonempty

/-- A valid countable family always admits another extension. -/
theorem exists_step {ι : Type*} [Countable ι] (p : Carrier) (N : Set ℕ)
    (hN : p ∈ basic N) (old : ι → Pair) (hv : Valid p old) :
    ∃ v, StepSpec p N old v := by
  obtain ⟨U, V, h⟩ := butterfly_step_countable p (fun i ↦ (old i).1)
    (fun i ↦ (old i).2) hv.1 hv.2.1 hv.2.2 N hN
  exact ⟨(U, V), h⟩

/-- Choose an extension whenever the preceding stages admit one. -/
def next (p : Carrier) (N : Set ℕ) (a : OmegaOne) (old : Iio a → Pair) : Pair := by
  classical
  exact if h : ∃ v, StepSpec p N old v then h.choose else (∅, ∅)

/-- The choice has the required specification for valid preceding stages. -/
theorem next_spec (p : Carrier) (N : Set ℕ) (hN : p ∈ basic N)
    (a : OmegaOne) (old : Iio a → Pair) (hv : Valid p old) :
    StepSpec p N old (next p N a old) := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have he := exists_step p N hN old hv
  simp only [next, dite_eq_left he]
  exact he.choose_spec

/-- The pair of new pieces at every countable ordinal. -/
def pieces (p : Carrier) (N : OmegaOne → Set ℕ) : OmegaOne → Pair :=
  wellFounded_lt.fix fun a old ↦ next p (N a) a (fun b ↦ old b.val b.property)

/-- Every stage satisfies the extension invariant. -/
theorem pieces_spec (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a)) (a : OmegaOne) :
    StepSpec p (N a) (fun b : Iio a ↦ pieces p N b.val) (pieces p N a) := by
  refine (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    (C := fun a : OmegaOne ↦ StepSpec p (N a)
      (fun b : Iio a ↦ pieces p N b.val) (pieces p N a)) a ?_
  intro a ih
  have hv : Valid p (fun b : Iio a ↦ pieces p N b.val) := by
    refine ⟨fun b ↦ (ih b.val (mem_Iio.mp b.property)).2.1,
      fun b ↦ (ih b.val (mem_Iio.mp b.property)).2.2.1, ?_⟩
    apply disjoint_left.mpr
    intro q hqA hqB
    obtain ⟨b, hb⟩ := mem_iUnion.mp hqA
    obtain ⟨c, hc⟩ := mem_iUnion.mp hqB
    rcases lt_trichotomy b.val c.val with hbc | hbc | hcb
    · exact disjoint_left.mp (ih c.val (mem_Iio.mp c.property)).1
        (Or.inl (mem_iUnion.mpr ⟨⟨b.val, hbc⟩, hb⟩)) (Or.inr hc)
    · have he : b = c := Subtype.ext hbc
      subst c
      exact disjoint_left.mp (ih b.val (mem_Iio.mp b.property)).1 (Or.inr hb) (Or.inr hc)
    · exact disjoint_left.mp (ih b.val (mem_Iio.mp b.property)).1
        (Or.inr hb) (Or.inl (mem_iUnion.mpr ⟨⟨c.val, hcb⟩, hc⟩))
  conv_rhs => rw [pieces, WellFounded.fix_eq]
  exact next_spec p (N a) (hN a) a _ hv

/-- The union of the first pieces. -/
def leftWing (p : Carrier) (N : OmegaOne → Set ℕ) : Set Carrier :=
  ⋃ a, basic (pieces p N a).1

/-- The union of the second pieces. -/
def rightWing (p : Carrier) (N : OmegaOne → Set ℕ) : Set Carrier :=
  ⋃ a, basic (pieces p N a).2

/-- Any first piece is disjoint from any second piece. -/
theorem disjoint_pieces (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a)) (a b : OmegaOne) :
    Disjoint (basic (pieces p N a).1) (basic (pieces p N b).2) := by
  apply disjoint_left.mpr
  intro q ha hb
  rcases lt_trichotomy a b with hab | rfl | hba
  · exact disjoint_left.mp (pieces_spec p N hN b).1
      (Or.inl (mem_iUnion.mpr ⟨⟨a, hab⟩, ha⟩)) (Or.inr hb)
  · exact disjoint_left.mp (pieces_spec p N hN a).1 (Or.inr ha) (Or.inr hb)
  · exact disjoint_left.mp (pieces_spec p N hN a).1
      (Or.inr ha) (Or.inl (mem_iUnion.mpr ⟨⟨b, hba⟩, hb⟩))

/-- The two final wings are disjoint. -/
theorem disjoint_wings (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a)) : Disjoint (leftWing p N) (rightWing p N) := by
  apply disjoint_left.mpr
  intro q ha hb
  obtain ⟨a, ha⟩ := mem_iUnion.mp ha
  obtain ⟨b, hb⟩ := mem_iUnion.mp hb
  exact disjoint_left.mp (disjoint_pieces p N hN a b) ha hb

/-- Both final wings omit the point. -/
theorem point_notMem_wings (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a)) : p ∉ leftWing p N ∧ p ∉ rightWing p N := by
  constructor
  · intro hp
    obtain ⟨a, ha⟩ := mem_iUnion.mp hp
    exact (pieces_spec p N hN a).2.1 ha
  · intro hp
    obtain ⟨a, ha⟩ := mem_iUnion.mp hp
    exact (pieces_spec p N hN a).2.2.1 ha

/-- Enumerating all basic neighbourhoods makes the wings cover the punctured remainder. -/
theorem wings_union (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a))
    (hcover : ∀ A, p ∈ basic A → ∃ a, N a = A) :
    leftWing p N ∪ rightWing p N = {p}ᶜ := by
  ext q
  constructor
  · intro hq he
    have heq : q = p := mem_singleton_iff.mp he
    subst q
    exact hq.elim (point_notMem_wings p N hN).1 (point_notMem_wings p N hN).2
  · intro hq
    have hpq : p ∈ ({q}ᶜ : Set Carrier) := by
      simpa only [mem_compl_iff, mem_singleton_iff, ne_eq, eq_comm] using hq
    obtain ⟨A, hpA, hAq⟩ := exists_basic_subset p
      (isClosed_singleton.isOpen_compl.mem_nhds hpq)
    obtain ⟨a, rfl⟩ := hcover A hpA
    have hqa : q ∉ basic (N a) := fun h ↦ hAq h (mem_singleton q)
    rcases (pieces_spec p N hN a).2.2.2.1 hqa with hl | hr
    · exact Or.inl (mem_iUnion.mpr ⟨a, hl⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨a, hr⟩)

/-- Both wings accumulate at the omitted point when every basic neighbourhood occurs. -/
theorem point_mem_closure_wings (p : Carrier) (N : OmegaOne → Set ℕ)
    (hN : ∀ a, p ∈ basic (N a))
    (hcover : ∀ A, p ∈ basic A → ∃ a, N a = A) :
    p ∈ closure (leftWing p N) ∧ p ∈ closure (rightWing p N) := by
  constructor
  · apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨A, hpA, hAU⟩ := exists_basic_subset p hU
    obtain ⟨a, rfl⟩ := hcover A hpA
    obtain ⟨q, hq, hqN⟩ := (pieces_spec p N hN a).2.2.2.2.1
    exact ⟨q, hAU hqN, mem_iUnion.mpr ⟨a, hq⟩⟩
  · apply mem_closure_iff_nhds.mpr
    intro U hU
    obtain ⟨A, hpA, hAU⟩ := exists_basic_subset p hU
    obtain ⟨a, rfl⟩ := hcover A hpA
    obtain ⟨q, hq, hqN⟩ := (pieces_spec p N hN a).2.2.2.2.2
    exact ⟨q, hAU hqN, mem_iUnion.mpr ⟨a, hq⟩⟩

end Butterfly
end TopologyByExample.StoneCechRemainder

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.StoneCechButterflyCH
section _Consolidated_003

/-!
# Butterfly wings under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder

/-- Under CH all basic neighbourhoods of a free ultrafilter can be enumerated by omega one. -/
theorem exists_neighbourhood_enumeration (hCH : continuum.{0} = aleph 1) (p : Carrier) :
    ∃ N : OmegaOne → Set ℕ, (∀ a, p ∈ basic (N a)) ∧
      ∀ A, p ∈ basic A → ∃ a, N a = A := by
  let H := {A : Set ℕ // p ∈ basic A}
  have hn : Nonempty H := ⟨⟨univ, Filter.univ_mem⟩⟩
  let := hn
  have hc : #H ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    calc
      #H ≤ #(Set ℕ) := mk_subtype_le _
      _ = continuum := by rw [mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := hc
  let f : OmegaOne → H := Function.invFun e
  have hf : Function.Surjective f := (Function.leftInverse_invFun e.injective).surjective
  refine ⟨fun a ↦ (f a).val, fun a ↦ (f a).property, ?_⟩
  intro A hA
  obtain ⟨a, ha⟩ := hf ⟨A, hA⟩
  exact ⟨a, congrArg Subtype.val ha⟩

/-- Under CH each point of the remainder has two disjoint open wings covering its
complement, with both wings accumulating at that point. -/
theorem exists_butterfly_of_ch (hCH : continuum.{0} = aleph 1) (p : Carrier) :
    ∃ U V : Set Carrier, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      U ∪ V = {p}ᶜ ∧ p ∈ closure U ∧ p ∈ closure V := by
  obtain ⟨N, hN, hc⟩ := exists_neighbourhood_enumeration hCH p
  refine ⟨Butterfly.leftWing p N, Butterfly.rightWing p N, ?_, ?_,
    Butterfly.disjoint_wings p N hN, Butterfly.wings_union p N hN hc,
    Butterfly.point_mem_closure_wings p N hN hc⟩
  · exact isOpen_iUnion fun a ↦ (isClopen_basic (Butterfly.pieces p N a).1).isOpen
  · exact isOpen_iUnion fun a ↦ (isClopen_basic (Butterfly.pieces p N a).2).isOpen

end TopologyByExample.StoneCechRemainder

end
end _Consolidated_003
