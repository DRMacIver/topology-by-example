/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle04`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.StoneCechButterflyRecursion
section _Consolidated_001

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.StoneCechButterflyCH
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.StoneCechRemainderCopies
section _Consolidated_003

/-!
# Clopen copies of the remainder avoiding a point

An injective map of the naturals induces a clopen embedding of their remainder.
Choosing one of two disjoint infinite supports gives such a copy avoiding any
prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechRemainder

/-- Injective maps of the naturals send free ultrafilters to free ultrafilters. -/
def mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) (u : StoneCechRemainder) :
    StoneCechRemainder := ⟨u.val.map q, by
  rintro ⟨n, hn⟩
  have hmem : q ⁻¹' {n} ∈ u.val := by
    apply Ultrafilter.mem_map.mp
    rw [← hn]
    simp
  exact notMem_of_finite u ((finite_singleton n).preimage hq.injOn) hmem⟩

/-- The induced map on the remainder is continuous. -/
theorem continuous_mapInjection (q : ℕ → ℕ) (hq : Function.Injective q) :
    Continuous (mapInjection q hq) :=
  ((StoneCechNaturals.continuous_map_nat q).comp continuous_subtypeVal).subtype_mk _

/-- A left inverse of a map of naturals induces a left inverse on ultrafilters. -/
theorem map_leftInverse (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) (u : Ultrafilter ℕ) :
    (u.map q).map r = u := by
  rw [Ultrafilter.map_map, hr.comp_eq_id, Ultrafilter.map_id]

/-- The induced map identifies the remainder with the basic set of its support. -/
theorem range_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    range (mapInjection q hr.injective) = basicSet (range q) := by
  ext v
  constructor
  · rintro ⟨u, rfl⟩
    change q ⁻¹' range q ∈ u.val
    exact univ_mem' fun n ↦ mem_range_self n
  · intro hv
    have hmap : (v.val.map r).map q = v.val := by
      apply Ultrafilter.coe_injective
      change Filter.map q (Filter.map r (v.val : Filter ℕ)) = (v.val : Filter ℕ)
      rw [Filter.map_map]
      have he : (q ∘ r) =ᶠ[(v.val : Filter ℕ)] id := mem_of_superset hv (by
        rintro n ⟨k, rfl⟩
        exact congrArg q (hr k))
      exact (Filter.map_congr he).trans Filter.map_id
    have hfree : v.val.map r ∉ range (pure : ℕ → Ultrafilter ℕ) := by
      rintro ⟨n, hn⟩
      have he := congrArg (Ultrafilter.map q) hn
      rw [Ultrafilter.map_pure, hmap] at he
      exact v.property ⟨q n, he⟩
    exact ⟨⟨v.val.map r, hfree⟩, Subtype.ext hmap⟩

/-- An injective map of naturals induces a clopen embedding of the remainder. -/
theorem isOpenEmbedding_mapInjection (q r : ℕ → ℕ) (hr : Function.LeftInverse r q) :
    IsOpenEmbedding (mapInjection q hr.injective) := by
  have hi : Function.Injective (mapInjection q hr.injective) := by
    intro u v h
    have he := congrArg (fun z : StoneCechRemainder ↦ z.val.map r) h
    exact Subtype.ext ((map_leftInverse q r hr u.val).symm.trans
      (he.trans (map_leftInverse q r hr v.val)))
  exact ⟨(continuous_mapInjection q hr.injective).isClosedEmbedding hi |>.isEmbedding,
    by rw [range_mapInjection q r hr]; exact (isClopen_basicSet _).isOpen⟩

/-- Every punctured remainder contains a clopen copy of the whole remainder. -/
theorem exists_isOpenEmbedding_punctured (p : StoneCechRemainder) :
    ∃ f : StoneCechRemainder → SpecialPoints.Punctured p, IsOpenEmbedding f := by
  classical
  have hc : ∃ k : ℕ, natPairColumn k ∉ p.val := by
    by_cases h0 : natPairColumn 0 ∈ p.val
    · refine ⟨1, fun h1 ↦ ?_⟩
      have hn := Ultrafilter.nonempty_of_mem (inter_mem h0 h1)
      rw [(disjoint_natPairColumn (by decide : 0 ≠ 1)).inter_eq] at hn
      exact not_nonempty_empty hn
    · exact ⟨0, h0⟩
  obtain ⟨k, hk⟩ := hc
  let q := Nat.pair k
  let r : ℕ → ℕ := fun n ↦ (Nat.unpair n).2
  have hr : Function.LeftInverse r q := fun n ↦ by simp [r, q]
  have hp (u : StoneCechRemainder) : mapInjection q hr.injective u ≠ p := by
    intro he
    have hm : natPairColumn k ∈ (mapInjection q hr.injective u).val := by
      change q ⁻¹' natPairColumn k ∈ u.val
      exact univ_mem' fun n ↦ by simp [q, natPairColumn]
    exact hk (he ▸ hm)
  let f : StoneCechRemainder → SpecialPoints.Punctured p :=
    fun u ↦ ⟨mapInjection q hr.injective u, hp u⟩
  refine ⟨f, (isOpen_compl_singleton.isOpenEmbedding_subtypeVal).of_comp f ?_⟩
  exact isOpenEmbedding_mapInjection q r hr

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StoneCechRemainderInterface
section _Consolidated_004

/-!
# Identification of the two free-ultrafilter interfaces

The nonprincipal and cofinite-filter descriptions of the remainder are
homeomorphic by the identity on their underlying ultrafilters. Existing clients
can retain either interface without introducing another model of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechRemainder

/-- An ultrafilter is nonprincipal exactly when it contains the cofinite filter. -/
theorem not_mem_range_pure_iff_le_cofinite (p : Ultrafilter ℕ) :
    p ∉ range (pure : ℕ → Ultrafilter ℕ) ↔ (p : Filter ℕ) ≤ cofinite := by
  constructor
  · intro hp
    rcases p.le_cofinite_or_eq_pure with h | ⟨n, rfl⟩
    · exact h
    · exact False.elim (hp (mem_range_self n))
  · rintro hp ⟨n, rfl⟩
    have hn := hp (finite_singleton n).compl_mem_cofinite
    simp at hn

/-- The two public remainder carriers agree by the identity on ultrafilters. -/
def cofiniteHomeomorph : StoneCechRemainder ≃ₜ Carrier where
  toFun p := ⟨p.val, (not_mem_range_pure_iff_le_cofinite p.val).mp p.property⟩
  invFun p := ⟨p.val, (not_mem_range_pure_iff_le_cofinite p.val).mpr p.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal.subtype_mk _
  continuous_invFun := continuous_subtypeVal.subtype_mk _

/-- The comparison preserves the ambient ultrafilter. -/
@[simp] theorem cofiniteHomeomorph_val (p : StoneCechRemainder) :
    (cofiniteHomeomorph p).val = p.val := rfl

/-- The comparison preserves each basic clopen set. -/
@[simp] theorem preimage_cofiniteHomeomorph_basic (A : Set ℕ) :
    cofiniteHomeomorph ⁻¹' basic A = basicSet A := rfl

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.RemainderParovicenko
section _Consolidated_005

/-!
# Parovičenko's conditions for the Stone–Čech remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.StoneCechRemainder
open ClopenPatterns

/-- The canonical remainder has no isolated points. -/
instance : PerfectSpace StoneCechRemainder where
  univ_preperfect := by
    apply preperfect_iff_nhds.mpr
    intro u _ V hV
    obtain ⟨_, ⟨A, rfl⟩, hu, hAV⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hV
    obtain ⟨v, hv, hne⟩ := exists_ne_mem_basic u hu
    exact ⟨v, ⟨hAV hv, mem_univ _⟩, hne⟩

/-- Disjoint countable unions of clopens in the canonical remainder admit a clopen separator. -/
theorem countableSeparation : CountableSeparation StoneCechRemainder := by
  intro U V hd
  choose A hA using fun n ↦ exists_basic_eq_of_isClopen (U n).isClopen
  choose B hB using fun n ↦ exists_basic_eq_of_isClopen (V n).isClopen
  have hc (n m) : (A n ∩ B m).Finite := by
    by_contra hn
    obtain ⟨p, hp⟩ := basic_nonempty_of_infinite hn
    have hpA : p ∈ (U n : Set StoneCechRemainder) :=
      hA n ▸ mem_of_superset hp inter_subset_left
    have hpB : p ∈ (V m : Set StoneCechRemainder) :=
      hB m ▸ mem_of_superset hp inter_subset_right
    exact disjoint_left.mp hd (mem_iUnion.mpr ⟨n, hpA⟩) (mem_iUnion.mpr ⟨m, hpB⟩)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hc
  refine ⟨⟨basicSet C, isClopen_basicSet C⟩, ?_, ?_⟩
  · apply iUnion_subset
    intro n
    rw [← hA n]
    exact (basic_subset_iff _ _).mpr (hAC n)
  · apply iUnion_subset
    intro n p hp
    have hpB : B n ∈ p.val := by
      change p ∈ basicSet (B n)
      rwa [hB n]
    have hpC : Cᶜ ∈ p.val := mem_of_almostSubset
      ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpB (hBC n)
    exact Ultrafilter.compl_mem_iff_notMem.mp hpC

/-- Nonempty G-deltas in the remainder contain nonempty basic open sets. -/
theorem nonemptyGdeltaInterior : NonemptyGdeltaInterior StoneCechRemainder := by
  intro s hs hn
  obtain ⟨U, hU, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hs
  obtain ⟨p, hp⟩ := hn
  have hpU n : p ∈ U n := mem_iInter.mp hp n
  have ha n : ∃ A : Set ℕ, p ∈ basicSet A ∧ basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      isTopologicalBasis_basic.mem_nhds_iff.mp ((hU n).mem_nhds (hpU n))
    exact ⟨A, hpA, hAU⟩
  choose A hpA hAU using ha
  obtain ⟨B, hB, hBA⟩ := exists_infinite_common_support
    ((not_mem_range_pure_iff_le_cofinite p.val).mp p.property) hpA
  have hBs : basicSet B ⊆ ⋂ n, U n := by
    intro q hq
    apply mem_iInter.mpr
    intro n
    exact hAU n (hBA q.val
      ((not_mem_range_pure_iff_le_cofinite q.val).mp q.property) hq n)
  exact (basic_nonempty_of_infinite hB).mono
    ((isClopen_basicSet B).isOpen.subset_interior_iff.mpr hBs)

/-- Nonempty G-deltas in the remainder have infinite interior. -/
theorem infiniteGdeltaInterior : InfiniteGdeltaInterior StoneCechRemainder :=
  nonemptyGdeltaInterior.infinite

/-- The canonical remainder satisfies the open-F-sigma formulation of the F-space condition. -/
theorem disjointOpenFsigmaClosures : DisjointOpenFsigmaClosures StoneCechRemainder :=
  countableSeparation.disjointOpenFsigmaClosures

/-- The remainder has a base of size at most continuum. -/
theorem weightAtMost_continuum : WeightAtMost StoneCechRemainder continuum := by
  refine ⟨range basicSet, isTopologicalBasis_basic, ?_⟩
  calc
    #(range basicSet) ≤ #(Set ℕ) := mk_range_le
    _ = continuum := by rw [mk_set, mk_nat, two_power_aleph0]

/-- Every base for the remainder has at least continuum many members. -/
theorem continuum_le_cardinal_basis {B : Set (Set StoneCechRemainder)}
    (hB : IsTopologicalBasis B) : continuum ≤ #B := by
  classical
  let U (f : ℕ → Bool) := basicSet (range (StoneCechNaturals.branchCode f))
  have hp (f : ℕ → Bool) : branchPoint f ∈ U f := StoneCechNaturals.range_branchCode_mem f
  choose V hVB hpV hVU using fun f : ℕ → Bool ↦ hB.mem_nhds_iff.mp
    ((isClopen_basicSet _).isOpen.mem_nhds (hp f))
  let v : (ℕ → Bool) → B := fun f ↦ ⟨V f, hVB f⟩
  have hi : Function.Injective v := by
    intro f g he
    by_contra hfg
    have hv : V f = V g := congrArg Subtype.val he
    have hp' : branchPoint f ∈ U g := hVU g (hv ▸ hpV f)
    exact disjoint_left.mp (pairwise_disjoint_branch_basic hfg) (hp f) hp'
  calc
    continuum = #(ℕ → Bool) := by simp [two_power_aleph0]
    _ ≤ #B := mk_le_of_injective hi

/-- The canonical remainder has weight exactly continuum. -/
theorem hasWeight_continuum : HasWeight StoneCechRemainder continuum :=
  ⟨weightAtMost_continuum, fun _ ↦ continuum_le_cardinal_basis⟩

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ParovicenkoCH
section _Consolidated_006

/-!
# Parovičenko's characterization under the continuum hypothesis

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Under CH, a compact space of weight at most continuum has an omega-one enumeration
of all its clopen sets. -/
theorem exists_clopen_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) :
    ∃ A : OmegaOne → Clopens X, Function.Surjective A := by
  have hc : #(Clopens X) ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact cardinal_clopens_le aleph0_le_continuum hw
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- CH turns the countable extension properties into uniqueness for compact spaces
of weight at most continuum. -/
theorem nonempty_homeomorph_of_ch [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hCH : continuum.{0} = aleph 1)
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (hwX : WeightAtMost X continuum) (hwY : WeightAtMost Y continuum) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hwX
  obtain ⟨B, hB⟩ := exists_clopen_enumeration_of_ch hCH hwY
  exact nonempty_homeomorph_of_enumerations hSX hGX hSY hGY A B hA hB

/-- Countable clopen separation is invariant under homeomorphism. -/
theorem CountableSeparation.of_homeomorph (e : X ≃ₜ Y) (h : CountableSeparation Y) :
    CountableSeparation X := by
  intro A B hd
  let A' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (A n : Set X),
    (A n).isClopen.preimage e.symm.continuous⟩
  let B' (n : ℕ) : Clopens Y := ⟨e.symm ⁻¹' (B n : Set X),
    (B n).isClopen.preimage e.symm.continuous⟩
  have hd' : Disjoint (⋃ n, (A' n : Set Y)) (⋃ n, (B' n : Set Y)) := by
    simpa only [A', B', Clopens.coe_mk, ← preimage_iUnion] using hd.preimage e.symm
  obtain ⟨C, hAC, hBC⟩ := h A' B' hd'
  refine ⟨⟨e ⁻¹' (C : Set Y), C.isClopen.preimage e.continuous⟩, ?_, ?_⟩
  · intro x hx
    apply hAC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩
  · intro x hx
    apply hBC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage,
      Homeomorph.symm_apply_apply] using hn⟩

/-- Nonempty G-delta interior is invariant under homeomorphism. -/
theorem NonemptyGdeltaInterior.of_homeomorph (e : X ≃ₜ Y)
    (h : NonemptyGdeltaInterior Y) : NonemptyGdeltaInterior X := by
  intro s hs hn
  have hn' : (e.symm ⁻¹' s).Nonempty := by
    obtain ⟨x, hx⟩ := hn
    exact ⟨e x, by simpa using hx⟩
  obtain ⟨y, hy⟩ := h _ (IsGδ.preimage e.symm.continuous hs) hn'
  rw [← e.symm.preimage_interior] at hy
  exact ⟨e.symm y, hy⟩

/-- Weight bounds are invariant under homeomorphism. -/
theorem WeightAtMost.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : WeightAtMost Y κ) :
    WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := h
  exact ⟨(preimage e) '' B, e.isInducing.isTopologicalBasis hB, mk_image_le.trans hc⟩

/-- Exact weight is invariant under homeomorphism. -/
theorem HasWeight.of_homeomorph {κ : Cardinal} (e : X ≃ₜ Y) (h : HasWeight Y κ) :
    HasWeight X κ := by
  refine ⟨h.1.of_homeomorph e, ?_⟩
  intro B hB
  exact (h.2 _ (e.symm.isInducing.isTopologicalBasis hB)).trans mk_image_le

/-- A space of nonzero weight is nonempty. -/
theorem HasWeight.nonempty {κ : Cardinal} (hκ : 0 < κ) (h : HasWeight X κ) : Nonempty X := by
  classical
  by_contra hn
  have : IsEmpty X := not_nonempty_iff.mp hn
  have hc := h.2 ∅ (isTopologicalBasis_empty.mpr this)
  exact hκ.not_ge (by simpa using hc)

/-- Parovičenko's full CH characterization. In the class of compact Hausdorff
zero-dimensional spaces without isolated points, the Stone–Čech remainder is
characterized by weight continuum, the F-space condition, and nonempty interior
of every nonempty G-delta. -/
theorem parovicenko_iff [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X] [PerfectSpace X]
    (hCH : continuum.{0} = aleph 1) :
    Nonempty (X ≃ₜ StoneCechRemainder) ↔
      HasWeight X continuum ∧ DisjointOpenFsigmaClosures X ∧ NonemptyGdeltaInterior X := by
  constructor
  · rintro ⟨e⟩
    exact ⟨StoneCechRemainder.hasWeight_continuum.of_homeomorph e,
      (StoneCechRemainder.countableSeparation.of_homeomorph e).disjointOpenFsigmaClosures,
      StoneCechRemainder.nonemptyGdeltaInterior.of_homeomorph e⟩
  · rintro ⟨hw, hF, hG⟩
    let := hw.nonempty continuum_pos
    exact nonempty_homeomorph_of_ch hCH hF.countableSeparation hG.infinite
      StoneCechRemainder.countableSeparation StoneCechRemainder.infiniteGdeltaInterior
      hw.1 StoneCechRemainder.weightAtMost_continuum

end TopologyByExample.ClopenPatterns

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalParovicenko
section _Consolidated_007

/-!
# Local forms of the Parovičenko interior condition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A G-delta through a P-point is a neighborhood of that point. -/
theorem IsPPoint.mem_nhds_of_isGδ {p : X} (hp : IsPPoint p) {S : Set X}
    (hS : IsGδ S) (hpS : p ∈ S) : S ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  rw [he] at hpS ⊢
  exact countable_iInter_mem.mpr fun n ↦ (hU n).mem_nhds (mem_iInter.mp hpS n)

/-- The P-point property passes to any subspace containing the point. -/
theorem IsPPoint.of_isInducing {f : X → Y} (hf : IsInducing f) {p : X}
    (hp : IsPPoint (f p)) : IsPPoint p := by
  let : CountableInterFilter (𝓝 (f p)) := hp
  change CountableInterFilter (𝓝 p)
  rw [hf.nhds_eq_comap]
  infer_instance

end TopologyByExample.SpecialPoints
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings carry G-delta sets to G-delta sets. -/
theorem isGδ_image_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set X} (hS : IsGδ S) : IsGδ (f '' S) := by
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  have hei : f '' S = ⋂ n, f '' U n := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_image_of_mem f (mem_iInter.mp (he ▸ hx) n)
    · intro hy
      obtain ⟨x, _, hxy⟩ := mem_iInter.mp hy 0
      refine ⟨x, ?_, hxy⟩
      rw [he]
      apply mem_iInter.mpr
      intro n
      obtain ⟨z, hz, hzy⟩ := mem_iInter.mp hy n
      have hzx : z = x := hf.injective (hzy.trans hxy.symm)
      exact hzx ▸ hz
  rw [hei]
  exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hU n)

/-- The infinite-interior G-delta condition passes to open subspaces. -/
theorem InfiniteGdeltaInterior.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (hY : InfiniteGdeltaInterior Y) : InfiniteGdeltaInterior X := by
  intro S hS hn
  have hi := hY (f '' S) (isGδ_image_of_isOpenEmbedding hf hS) (hn.image f)
  have hs : interior (f '' S) ⊆ f '' interior S := by
    intro y hy
    obtain ⟨x, _, rfl⟩ := interior_subset hy
    refine ⟨x, ?_, rfl⟩
    have hm := preimage_interior_subset_interior_preimage hf.continuous hy
    simpa only [preimage_image_eq _ hf.injective] using hm
  exact (hi.mono hs).of_image

/-- An open embedding transfers an infinite interior into the ambient interior. -/
theorem InfiniteGdeltaInterior.interior_of_openEmbedding {f : X → Y}
    (hf : IsOpenEmbedding f) (hX : InfiniteGdeltaInterior X) {S : Set Y}
    (hS : IsGδ S) (hn : (f ⁻¹' S).Nonempty) : (interior S).Infinite := by
  have hi := hX (f ⁻¹' S) (hS.preimage hf.continuous) hn
  apply (hi.image hf.injective.injOn).mono
  exact (hf.isOpenMap.image_interior_subset _).trans (interior_mono (image_preimage_subset f S))

/-- A space with local Parovičenko neighborhoods away from a P-point has the
infinite-interior property when that point has infinite neighborhoods. -/
theorem infiniteGdeltaInterior_of_local {p : X} (hp : SpecialPoints.IsPPoint p)
    (hinf : ∀ O : Set X, O ∈ 𝓝 p → O.Infinite)
    (hloc : ∀ x : X, x ≠ p → ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
      IsOpenEmbedding f ∧ InfiniteGdeltaInterior Y ∧ x ∈ range f) : InfiniteGdeltaInterior X := by
  intro S hS hn
  obtain ⟨x, hx⟩ := hn
  by_cases hxp : x = p
  · subst x
    exact hinf (interior S) (interior_mem_nhds.mpr (hp.mem_nhds_of_isGδ hS hx))
  · obtain ⟨Y, _, f, hf, hY, y, hy⟩ := hloc x hxp
    apply hY.interior_of_openEmbedding hf hS
    exact ⟨y, by change f y ∈ S; rw [hy]; exact hx⟩

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The weight upper bound passes to any induced subspace. -/
theorem WeightAtMost.of_isInducing {κ : Cardinal} {f : X → Y}
    (hf : IsInducing f) (hY : WeightAtMost Y κ) : WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := hY
  exact ⟨(preimage f) '' B, hf.isTopologicalBasis hB, mk_image_le.trans hc⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.StoneCechUniversal
section _Consolidated_008

/-!
# Uniqueness of the Stone–Čech compactification

A compact Hausdorff space with a dense continuous map from `X` is its
Stone–Čech compactification as soon as the Stone–Čech unit extends back to it.
The usual universal extension property supplies this particular extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.StoneCechConstruction

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
  [CompactSpace K] [T2Space K]

/-- The continuous extensions in both directions are inverse if they agree on the dense image. -/
theorem extension_inverse {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) :
    Function.LeftInverse r (stoneCechExtend hi) ∧
      Function.RightInverse r (stoneCechExtend hi) := by
  have hleft : r ∘ stoneCechExtend hi = id := by
    apply stoneCech_hom_ext (hr.comp (continuous_stoneCechExtend hi)) continuous_id
    ext x
    simpa only [Function.comp_apply, stoneCechExtend_stoneCechUnit, id_eq] using congrFun hri x
  have hright : stoneCechExtend hi ∘ r = id := by
    apply hd.equalizer ((continuous_stoneCechExtend hi).comp hr) continuous_id
    ext x
    simp only [Function.comp_apply, id_eq]
    rw [show r (i x) = stoneCechUnit x from congrFun hri x,
      stoneCechExtend_stoneCechUnit]
  exact ⟨congrFun hleft, congrFun hright⟩

/-- A compact Hausdorff extension with the universal property is uniquely homeomorphic to βX. -/
def homeomorphOfExtension {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) :
    StoneCech X ≃ₜ K where
  toFun := stoneCechExtend hi
  invFun := r
  left_inv := (extension_inverse hi hd hr hri).1
  right_inv := (extension_inverse hi hd hr hri).2
  continuous_toFun := continuous_stoneCechExtend hi
  continuous_invFun := hr

/-- The comparison homeomorphism preserves the specified inclusion of the original space. -/
@[simp] theorem homeomorphOfExtension_unit {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    {r : K → StoneCech X} (hr : Continuous r) (hri : r ∘ i = stoneCechUnit) (x : X) :
    homeomorphOfExtension hi hd hr hri (stoneCechUnit x) = i x :=
  stoneCechExtend_stoneCechUnit hi x

/-- At most one continuous comparison from βX to a compact Hausdorff extension preserves X. -/
theorem comparison_unique {i : X → K} (hi : Continuous i) {g : StoneCech X → K}
    (hg : Continuous g) (he : g ∘ stoneCechUnit = i) : g = stoneCechExtend hi :=
  stoneCech_hom_ext hg (continuous_stoneCechExtend hi)
    (he.trans (stoneCechExtend_extends hi).symm)

/-- The homeomorphism between compactifications preserving the original space is unique. -/
theorem existsUnique_homeomorph {i : X → K} (hi : Continuous i) (hd : DenseRange i)
    (he : ∃ r : K → StoneCech X, Continuous r ∧ r ∘ i = stoneCechUnit) :
    ∃! h : StoneCech X ≃ₜ K, h ∘ stoneCechUnit = i := by
  obtain ⟨r, hr, hri⟩ := he
  refine ⟨homeomorphOfExtension hi hd hr hri, stoneCechExtend_extends hi, ?_⟩
  intro h hh
  apply Homeomorph.ext
  intro p
  exact congrFun (comparison_unique hi h.continuous hh) p

end TopologyByExample.StoneCechConstruction

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.StoneCechZeroSetCounterexample
section _Consolidated_009

/-!
# Zero-set inverse images need not be membership closed sets

The final inverse-image equality in Steen–Seebach, second edition, Example 110,
item 6, fails even for a discrete countable domain and a singleton zero-set in
the unit interval. The reciprocal sequence supplies a concrete counterexample.
This does not contradict the continuous-extension theorem itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.StoneCechConstruction

/-- Every subset of the discrete naturals is a zero-set. -/
theorem nat_every_set_is_zeroSet (A : Set ℕ) :
    ∃ f : ℕ → ℝ, Continuous f ∧ f ⁻¹' {0} = A := by
  classical
  refine ⟨fun n ↦ if n ∈ A then 0 else 1, continuous_of_discreteTopology, ?_⟩
  ext n
  simp only [mem_preimage, mem_singleton_iff]
  split_ifs <;> simp_all

/-- A continuous map to the unit interval can have a zero-set inverse image
whose membership closed set differs from the inverse image under its extension. -/
theorem exists_zeroSet_inverseImage_failure :
    ∃ f : ℕ → unitInterval,
      Continuous f ∧ Continuous (Ultrafilter.extend f) ∧
      (Ultrafilter.extend f ∘ pure = f) ∧
      (∃ g : unitInterval → ℝ, Continuous g ∧ g ⁻¹' {0} = {0}) ∧
      f ⁻¹' {0} = ∅ ∧
      (Ultrafilter.extend f) ⁻¹' {0} ≠
        {u : Ultrafilter ℕ | f ⁻¹' {0} ∈ u} := by
  let f : ℕ → unitInterval := fun n ↦ ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)).mpr
      exact le_add_of_nonneg_left (Nat.cast_nonneg n)⟩
  have hf (n) : f n ≠ 0 := by
    intro hn
    have he := congrArg Subtype.val hn
    have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    exact hp.ne' he
  have hz : f ⁻¹' {0} = ∅ := by
    ext n
    simp only [mem_preimage, mem_singleton_iff, mem_empty_iff_false, iff_false]
    exact hf n
  have ht : Tendsto f atTop (𝓝 0) :=
    tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat
  have he : Ultrafilter.extend f (hyperfilter ℕ) = 0 :=
    ultrafilter_extend_eq_iff.mpr (ht.mono_left Nat.hyperfilter_le_atTop)
  refine ⟨f, continuous_of_discreteTopology, continuous_ultrafilter_extend f,
    ultrafilter_extend_extends f, ?_, hz, ?_⟩
  · refine ⟨Subtype.val, continuous_subtypeVal, ?_⟩
    ext x
    simp only [mem_preimage, mem_singleton_iff]
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  · intro h
    have hm : hyperfilter ℕ ∈ (Ultrafilter.extend f) ⁻¹' {0} := he
    rw [h] at hm
    change f ⁻¹' {0} ∈ hyperfilter ℕ at hm
    rw [hz] at hm
    exact (hyperfilter ℕ).empty_notMem hm

end TopologyByExample.StoneCechConstruction

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.StoneFiniteCode
section _Consolidated_010

/-!
# Finite injective coordinate codes for Stone's theorem

A finite code assigns distinct natural values at least two to finitely many
coordinates. It extends over any further finite set while preserving all
previous assignments. Increasing sequences therefore have coherent limits on
the union of their supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.StoneProduct

/-- A finite injective assignment avoiding the two distinguished values. -/
structure Code (ι : Type*) where
  /-- The assigned coordinates. -/
  support : Finset ι
  /-- Values at all coordinates; only those on the support are used. -/
  value : ι → ℕ
  /-- Assigned values distinguish coordinates. -/
  injective : Set.InjOn value support
  /-- Assigned values avoid zero and one. -/
  high : ∀ i ∈ support, 2 ≤ value i

namespace Code

variable {ι : Type*}

/-- The code with no assigned coordinates. -/
def empty : Code ι := ⟨∅, fun _ ↦ 2, by simp, by simp⟩

/-- One code extends another if it preserves its support and all assigned values. -/
def Extends (p q : Code ι) : Prop :=
  p.support ⊆ q.support ∧ ∀ i ∈ p.support, q.value i = p.value i

instance : Preorder (Code ι) where
  le := Extends
  le_refl _ := ⟨subset_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ hpq hqr := ⟨hpq.1.trans hqr.1,
    fun i hi ↦ (hqr.2 i (hpq.1 hi)).trans (hpq.2 i hi)⟩

/-- Every finite code extends over an additional finite set. -/
theorem exists_extension (p : Code ι) (G : Finset ι) :
    ∃ q : Code ι, Extends p q ∧ G ⊆ q.support := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat (G : Set ι)
  let K := p.support.sup p.value + 2
  let v (i : ι) := if i ∈ p.support then p.value i else
    if hi : i ∈ G then K + e ⟨i, hi⟩ else 0
  have hold (i : ι) (hi : i ∈ p.support) : v i = p.value i := by simp [v, hi]
  have hnew (i : ι) (hi : i ∉ p.support) (hiG : i ∈ G) :
      v i = K + e ⟨i, hiG⟩ := by simp [v, hi, hiG]
  have hbound (i : ι) (hi : i ∈ p.support) : p.value i < K := by
    have hh := Finset.le_sup (f := p.value) hi
    dsimp [K]
    omega
  have hinj : Set.InjOn v (p.support ∪ G : Finset ι) := by
    intro i hi j hj hij
    have hi' := Finset.mem_union.1 hi
    have hj' := Finset.mem_union.1 hj
    by_cases hip : i ∈ p.support <;> by_cases hjp : j ∈ p.support
    · rw [hold i hip, hold j hjp] at hij
      exact p.injective hip hjp hij
    · have hjG := hj'.resolve_left hjp
      rw [hold i hip, hnew j hjp hjG] at hij
      have hb := hbound i hip
      omega
    · have hiG := hi'.resolve_left hip
      rw [hnew i hip hiG, hold j hjp] at hij
      have hb := hbound j hjp
      omega
    · have hiG := hi'.resolve_left hip
      have hjG := hj'.resolve_left hjp
      rw [hnew i hip hiG, hnew j hjp hjG] at hij
      exact congrArg Subtype.val (he (Nat.add_left_cancel hij))
  have hhigh : ∀ i ∈ p.support ∪ G, 2 ≤ v i := by
    intro i hi
    by_cases hip : i ∈ p.support
    · rw [hold i hip]
      exact p.high i hip
    · have hiG := (Finset.mem_union.1 hi).resolve_left hip
      rw [hnew i hip hiG]
      dsimp [K]
      omega
  exact ⟨⟨p.support ∪ G, v, hinj, hhigh⟩,
    ⟨Finset.subset_union_left, hold⟩, Finset.subset_union_right⟩

/-- The full point obtained by using a distinguished value off the finite support. -/
def point (p : Code ι) (k : ℕ) : ι → ℕ := by
  classical
  exact fun i ↦ if i ∈ p.support then p.value i else k

/-- On an assigned coordinate the point takes its assigned value. -/
theorem point_of_mem (p : Code ι) (k : ℕ) {i : ι} (hi : i ∈ p.support) :
    p.point k i = p.value i := by simp [point, hi]

/-- Outside the finite support the point takes the distinguished value. -/
theorem point_of_notMem (p : Code ι) (k : ℕ) {i : ι} (hi : i ∉ p.support) :
    p.point k i = k := by simp [point, hi]

end Code
end TopologyByExample.StoneProduct

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.StoneCodeLimits
section _Consolidated_011

/-!
# Coherent limits of finite coordinate codes

The assigned values of an increasing sequence of finite codes agree wherever
both are defined. A finite set of coordinates meets their union in an initial
support of the sequence. These facts permit the two distinguished default
values in Stone's separation argument to be compared inside finite cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- Functions for which only one distinguished value may have a repeated fibre. -/
def exceptional (k : ℕ) : Set (ι → ℕ) :=
  {x | ∀ i j, x i = x j → x i ≠ k → i = j}

/-- A finite injective code with constant default lies in its exceptional-fibre set. -/
theorem Code.point_mem_exceptional (p : Code ι) (k : ℕ) : p.point k ∈ exceptional k := by
  intro i j hij hik
  have hi : i ∈ p.support := by
    by_contra hn
    exact hik (p.point_of_notMem k hn)
  have hj : j ∈ p.support := by
    by_contra hn
    exact hik (hij.trans (p.point_of_notMem k hn))
  rw [p.point_of_mem k hi, p.point_of_mem k hj] at hij
  exact p.injective hi hj hij

namespace Code

/-- Use the coherent assigned value when present, and a default elsewhere. -/
def limit (c : ℕ → Code ι) (k : ℕ) : ι → ℕ := by
  classical
  exact fun i ↦ if h : ∃ n, i ∈ (c n).support then (c h.choose).value i else k

/-- The limit agrees with every earlier assignment. -/
theorem limit_of_mem (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ)
    {n : ℕ} {i : ι} (hi : i ∈ (c n).support) : limit c k i = (c n).value i := by
  classical
  have hex : ∃ m, i ∈ (c m).support := ⟨n, hi⟩
  simp only [limit, dite_eq_left hex]
  have h₁ := hc (le_max_left n hex.choose)
  have h₂ := hc (le_max_right n hex.choose)
  exact (h₂.2 i hex.choose_spec).symm.trans (h₁.2 i hi)

/-- The limit takes its default at unassigned coordinates. -/
theorem limit_of_notMem (c : ℕ → Code ι) (k : ℕ) {i : ι}
    (hi : ¬∃ n, i ∈ (c n).support) : limit c k i = k := by
  simp [limit, hi]

/-- The limit retains injectivity away from its distinguished default value. -/
theorem limit_mem_exceptional (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ) :
    limit c k ∈ exceptional k := by
  intro i j hij hik
  have hi : ∃ n, i ∈ (c n).support := by
    by_contra hn
    exact hik (limit_of_notMem c k hn)
  have hj : ∃ n, j ∈ (c n).support := by
    by_contra hn
    exact hik (hij.trans (limit_of_notMem c k hn))
  obtain ⟨n, hn⟩ := hi
  obtain ⟨m, hm⟩ := hj
  have hi' := (hc (le_max_left n m)).1 hn
  have hj' := (hc (le_max_right n m)).1 hm
  rw [limit_of_mem c hc k hi', limit_of_mem c hc k hj'] at hij
  exact (c (max n m)).injective hi' hj' hij

/-- A finite set meets the union of increasing supports already in one support. -/
theorem exists_support_bound (c : ℕ → Code ι) (hc : Monotone c) (G : Finset ι) :
    ∃ n, ∀ i ∈ G, (∃ m, i ∈ (c m).support) → i ∈ (c n).support := by
  classical
  let N (i : ι) := if h : ∃ m, i ∈ (c m).support then h.choose else 0
  refine ⟨G.sup N, ?_⟩
  intro i hi hex
  have hmem : i ∈ (c (N i)).support := by
    simpa only [N, dite_eq_left hex] using hex.choose_spec
  exact (hc (Finset.le_sup (f := N) hi)).1 hmem

end Code
end TopologyByExample.StoneProduct

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.StonePower
section _Consolidated_012

/-!
# Stone's nonnormality theorem for arbitrary uncountable powers

The functions with repeated fibres allowed only at zero and those with repeated
fibres allowed only at one are disjoint closed sets. A recursive finite-code
construction shows that any open neighbourhoods of these sets intersect.
No lower bound beyond uncountability is imposed on the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- The repeated-fibre restriction defines a closed set. -/
theorem isClosed_exceptional (k : ℕ) : IsClosed (exceptional (ι := ι) k) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  change ¬∀ i j, x i = x j → x i ≠ k → i = j at hx
  push Not at hx
  obtain ⟨i, j, hij, hik, hne⟩ := hx
  apply Filter.mem_of_superset
    ((DiscreteNaturalsPower.isOpen_cylinder x {i, j}).mem_nhds
      (DiscreteNaturalsPower.mem_cylinder x {i, j}))
  intro y hy hyA
  rw [DiscreteNaturalsPower.mem_cylinder_iff] at hy
  have hiy := hy i (by simp)
  have hjy := hy j (by simp)
  exact hne (hyA i j (hiy.trans (hij.trans hjy.symm)) (hiy ▸ hik))

/-- On an uncountable index set the two exceptional-fibre sets are disjoint. -/
theorem disjoint_exceptional (hι : ¬Countable ι) :
    Disjoint (exceptional (ι := ι) 0) (exceptional 1) := by
  apply disjoint_left.2
  intro x hx hy
  have hinj : Function.Injective x := by
    intro i j hij
    by_cases hi : x i = 0
    · exact hy i j hij (by omega)
    · exact hx i j hij hi
  exact hι (Function.Injective.countable hinj)

/-- Every two open neighbourhoods of the exceptional-fibre sets intersect. -/
theorem exceptional_neighbourhoods_intersect {U V : Set (ι → ℕ)}
    (hU : IsOpen U) (hV : IsOpen V) (hAU : exceptional 0 ⊆ U)
    (hAV : exceptional 1 ⊆ V) : (U ∩ V).Nonempty := by
  classical
  have hex (p : Code ι) := DiscreteNaturalsPower.exists_cylinder hU
    (hAU (p.point_mem_exceptional 0))
  choose F hF using hex
  let next (p : Code ι) := (p.exists_extension (F p)).choose
  have hnext (p : Code ι) : p ≤ next p ∧ F p ⊆ (next p).support :=
    (p.exists_extension (F p)).choose_spec
  let c : ℕ → Code ι := Nat.rec Code.empty (fun _ p ↦ next p)
  have hc : Monotone c := monotone_nat_of_le_succ fun n ↦ (hnext (c n)).1
  have hFc (n : ℕ) : F (c n) ⊆ (c (n + 1)).support := (hnext (c n)).2
  let y := Code.limit c 1
  have hyV : y ∈ V := hAV (Code.limit_mem_exceptional c hc 1)
  obtain ⟨G, hG⟩ := DiscreteNaturalsPower.exists_cylinder hV hyV
  obtain ⟨n, hn⟩ := Code.exists_support_bound c hc G
  let z : ι → ℕ := fun i ↦ if i ∈ F (c n) then (c n).point 0 i else y i
  refine ⟨z, hF (c n) ?_, hG ?_⟩
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    simp only [z, ite_eq_left hi]
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    by_cases hiF : i ∈ F (c n)
    · have hic : i ∈ (c n).support := hn i hi ⟨n + 1, hFc n hiF⟩
      simp only [z, ite_eq_left hiF, Code.point_of_mem _ _ hic]
      exact (Code.limit_of_mem c hc 1 hic).symm
    · simp only [z, ite_eq_right hiF]

/-- **Stone's theorem:** every uncountable power of the discrete naturals is nonnormal. -/
theorem not_normalSpace (hι : ¬Countable ι) : ¬NormalSpace (ι → ℕ) := by
  intro h
  let := h
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation
    (isClosed_exceptional (ι := ι) 0) (isClosed_exceptional 1) (disjoint_exceptional hι)
  obtain ⟨x, hxU, hxV⟩ := exceptional_neighbourhoods_intersect hU hV hAU hAV
  exact disjoint_left.1 hUV hxU hxV

end TopologyByExample.StoneProduct

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.StoneFactors
section _Consolidated_013

/-!
# The factor obstruction for normal products

A normal product of nonempty T1 spaces has at most countably many factors
which fail countable compactness. Closed copies of the discrete naturals in
the exceptional factors would otherwise embed an uncountable nonnormal power
as a closed subspace of the product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Stone's factor obstruction for arbitrary normal products of nonempty T1 spaces. -/
theorem countable_non_countablyCompact_factors_of_normal_pi
    {ι : Type*} (X : ι → Type*) [∀ i, TopologicalSpace (X i)]
    [∀ i, T1Space (X i)] [∀ i, Nonempty (X i)] [NormalSpace (∀ i, X i)] :
    {i | ¬CountablyCompactSpace (X i)}.Countable := by
  classical
  let B : Set ι := {i | ¬CountablyCompactSpace (X i)}
  by_contra hcount
  have hB : ¬Countable B := fun h ↦ hcount (countable_coe_iff.1 h)
  have hex (i : B) := exists_isClosedEmbedding_nat_of_not_countablyCompact i.property
  choose f hf using hex
  have hprod : IsClosedEmbedding (Pi.map f) := IsClosedEmbedding.piMap hf
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ B) X
  let q : ∀ i : {i // i ∉ B}, X i := fun _ ↦ Classical.choice inferInstance
  have hslice : IsClosedEmbedding (fun a : (∀ i : B, X i) ↦ (a, q)) :=
    .of_continuous_injective_isClosedMap (continuous_id.prodMk continuous_const)
      (fun _ _ h ↦ congrArg Prod.fst h) (isClosedMap_prodMk_right q)
  have he := e.symm.isClosedEmbedding.comp (hslice.comp hprod)
  exact StoneProduct.not_normalSpace hB he.normalSpace

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.StoneMetricProducts
section _Consolidated_014

/-!
# Stone's criterion for arbitrary products of metrizable spaces

A product of nonempty metrizable spaces is normal exactly when only countably
many factors are noncompact. Under this condition the product is paracompact
and fully T4: split off the compact factors and use the metrizable countable
product for the remaining factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {ι : Type*} (X : ι → Type*) [∀ i, TopologicalSpace (X i)]
  [∀ i, MetrizableSpace (X i)]

/-- Countably many noncompact metrizable factors suffice for paracompactness of the product. -/
theorem paracompactSpace_pi_of_countable_noncompact
    (hc : {i | ¬CompactSpace (X i)}.Countable) : ParacompactSpace (∀ i, X i) := by
  classical
  let B : Set ι := {i | ¬CompactSpace (X i)}
  let : Countable B := hc.to_subtype
  let (i : {i // i ∉ B}) : CompactSpace (X i) := by
    have hi : ¬¬CompactSpace (X i) := i.property
    exact not_not.1 hi
  let := TopologicalSpace.metrizableSpaceMetric (∀ i : B, X i)
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ i ∈ B) X
  exact e.paracompactSpace_iff.2 inferInstance

/-- In the metrizable case, the factor obstruction is countability of the noncompact factors. -/
theorem countable_noncompact_factors_of_normal_pi
    [∀ i, Nonempty (X i)] [NormalSpace (∀ i, X i)] :
    {i | ¬CompactSpace (X i)}.Countable := by
  apply (countable_non_countablyCompact_factors_of_normal_pi X).mono
  intro i hi hcc
  let := hcc
  let := TopologicalSpace.metrizableSpaceMetric (X i)
  exact hi compactSpace_of_paracompactSpace_of_countablyCompactSpace

/-- Stone's normality criterion for products of nonempty metrizable spaces. -/
theorem normalSpace_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    NormalSpace (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · intro h
    let := paracompactSpace_pi_of_countable_noncompact X h
    infer_instance

/-- Stone's paracompactness criterion for products of nonempty metrizable spaces. -/
theorem paracompactSpace_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    ParacompactSpace (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · exact paracompactSpace_pi_of_countable_noncompact X

/-- The same factor criterion characterizes the full T4 covering property. -/
theorem fullyT4Space_pi_iff_countable_noncompact [∀ i, Nonempty (X i)] :
    FullyT4Space (∀ i, X i) ↔ {i | ¬CompactSpace (X i)}.Countable := by
  constructor
  · intro h
    exact countable_noncompact_factors_of_normal_pi X
  · intro h
    let := paracompactSpace_pi_of_countable_noncompact X h
    exact fullyT4Space_of_normalSpace_of_paracompactSpace

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.VanMillEberleinGlue
section _Consolidated_015

/-!
# Gluing homeomorphisms

General tools used for van Mill's homogeneous compactum.

* `nonempty_homeomorph_union`: if `Z ⊕ Z ≃ₜ Z`, `Z` is compact, and two disjoint subsets of a
  Hausdorff space are each homeomorphic to `Z`, so is their union.
* `nonempty_homeomorph_biUnion`: the same for a nonempty finite pairwise disjoint family.
* `nonempty_homeomorph_of_range`: a continuous injection from a compact space into a Hausdorff
  space is a homeomorphism onto its range.
* `exists_homeomorph_of_annuli`: in a compact Hausdorff space, if `x` and `y` have decreasing
  clopen neighbourhood bases starting at the whole space whose successive differences
  ("annuli") are pairwise homeomorphic, then some autohomeomorphism maps `x` to `y`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.VanMillEberlein

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- A continuous injection from a compact space into a Hausdorff space is a homeomorphism onto
any set equal to its range. -/
theorem nonempty_homeomorph_of_range [CompactSpace Z] [T2Space X] {f : Z → X}
    (hf : Continuous f) (hinj : Function.Injective f) {A : Set X} (hA : range f = A) :
    Nonempty (Z ≃ₜ A) :=
  ⟨(hf.isClosedEmbedding hinj).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hA)⟩

/-- Two disjoint subsets, each homeomorphic to a compact `Z` with `Z ⊕ Z ≃ₜ Z`, have union
homeomorphic to `Z`. -/
theorem nonempty_homeomorph_union [CompactSpace Z] [T2Space X] (hZ : Nonempty (Z ⊕ Z ≃ₜ Z))
    {A B : Set X} (hAB : Disjoint A B) (eA : Nonempty (A ≃ₜ Z)) (eB : Nonempty (B ≃ₜ Z)) :
    Nonempty (↥(A ∪ B) ≃ₜ Z) := by
  obtain ⟨eA⟩ := eA
  obtain ⟨eB⟩ := eB
  obtain ⟨hZ⟩ := hZ
  let F : Z ⊕ Z → X := Sum.elim (fun z => (eA.symm z : X)) (fun z => (eB.symm z : X))
  have hF : Continuous F :=
    (continuous_subtypeVal.comp eA.symm.continuous).sumElim
      (continuous_subtypeVal.comp eB.symm.continuous)
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h
    · exact congrArg Sum.inl (eA.symm.injective (Subtype.ext h))
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eB.symm b).property
      rw [← h] at hb
      exact absurd hb (Set.disjoint_left.1 hAB (eA.symm a).property)
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eA.symm b).property
      rw [← h] at hb
      exact absurd (eB.symm a).property (Set.disjoint_left.1 hAB hb)
    · exact congrArg Sum.inr (eB.symm.injective (Subtype.ext h))
  have hrange : range F = A ∪ B := by
    ext w
    constructor
    · rintro ⟨a | a, rfl⟩
      · exact Or.inl (eA.symm a).property
      · exact Or.inr (eB.symm a).property
    · rintro (hw | hw)
      · exact ⟨Sum.inl (eA ⟨w, hw⟩), by simp [F]⟩
      · exact ⟨Sum.inr (eB ⟨w, hw⟩), by simp [F]⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.symm.trans hZ⟩

/-- A nonempty finite pairwise disjoint union of sets homeomorphic to a compact `Z` with
`Z ⊕ Z ≃ₜ Z` is homeomorphic to `Z`. -/
theorem nonempty_homeomorph_biUnion {ι : Type*} [CompactSpace Z] [T2Space X]
    (hZ : Nonempty (Z ⊕ Z ≃ₜ Z)) {A : ι → Set X} {I : Finset ι} (hI : I.Nonempty)
    (hd : (I : Set ι).PairwiseDisjoint A) (he : ∀ i ∈ I, Nonempty (A i ≃ₜ Z)) :
    Nonempty (↥(⋃ i ∈ I, A i) ≃ₜ Z) := by
  classical
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a =>
    obtain ⟨e⟩ := he a (Finset.mem_singleton_self a)
    exact ⟨(Homeomorph.setCongr (by simp)).trans e⟩
  | cons a s ha hs ih =>
    have hd' : (s : Set ι).PairwiseDisjoint A :=
      hd.subset (by simp)
    have ih' := ih hd' fun i hi => he i (Finset.mem_cons_of_mem hi)
    have hdisj : Disjoint (A a) (⋃ i ∈ s, A i) := by
      refine Set.disjoint_iUnion₂_right.2 fun i hi => ?_
      exact hd (by simp) (by simp [hi]) (fun h => ha (h ▸ hi))
    obtain ⟨e⟩ := nonempty_homeomorph_union hZ hdisj (he a (Finset.mem_cons_self a s)) ih'
    exact ⟨(Homeomorph.setCongr (by simp [Finset.cons_eq_insert])).trans e⟩

/-- A function continuous on a clopen set and on its complement is continuous. -/
theorem continuous_of_continuousOn_isClopen {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    {s : Set X} (hs : IsClopen s) (h₁ : ContinuousOn f s) (h₂ : ContinuousOn f sᶜ) :
    Continuous f :=
  continuous_iff_continuousAt.2 fun x => by
    by_cases hx : x ∈ s
    · exact h₁.continuousAt (hs.isOpen.mem_nhds hx)
    · exact h₂.continuousAt (hs.isClosed.isOpen_compl.mem_nhds hx)

/-! ### Gluing along annuli -/

section Annuli

/-- The index of the annulus `V k \ V (k + 1)` containing `z`. -/
noncomputable def annulusIndex (V : ℕ → Set X) (z : X) : ℕ := by
  classical
  exact if h : ∃ k, z ∉ V (k + 1) then Nat.find h else 0

omit [TopologicalSpace X] in
theorem annulusIndex_eq {V : ℕ → Set X} (hV : Antitone V) {z : X} {k : ℕ} (hz : z ∈ V k)
    (hz' : z ∉ V (k + 1)) : annulusIndex V z = k := by
  classical
  have h : ∃ k, z ∉ V (k + 1) := ⟨k, hz'⟩
  unfold annulusIndex
  rw [dite_eq_left h, Nat.find_eq_iff]
  refine ⟨hz', fun m hm hzm => hzm (hV (by omega : m + 1 ≤ k) hz)⟩

omit [TopologicalSpace X] in
theorem exists_mem_annulus {V : ℕ → Set X} (hV0 : V 0 = univ) {z : X} (h : ∃ m, z ∉ V m) :
    ∃ k, z ∈ V k ∧ z ∉ V (k + 1) := by
  classical
  have hpos : Nat.find h ≠ 0 := fun h0 => (Nat.find_spec h) (h0 ▸ hV0 ▸ mem_univ z)
  refine ⟨Nat.find h - 1, ?_, ?_⟩
  · by_contra hz
    exact Nat.find_min h (by omega) hz
  · rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero hpos)]
    exact Nat.find_spec h

/-- Gluing homeomorphisms between corresponding annuli of two clopen neighbourhood bases. -/
theorem exists_homeomorph_of_annuli [CompactSpace X] [T2Space X] {x y : X} {V W : ℕ → Set X}
    (hV0 : V 0 = univ) (hW0 : W 0 = univ) (hV : Antitone V) (hW : Antitone W)
    (hVc : ∀ k, IsClopen (V k))
    (hxV : ∀ k, x ∈ V k) (hyW : ∀ k, y ∈ W k)
    (hVb : ∀ U ∈ 𝓝 x, ∃ k, V k ⊆ U) (hWb : ∀ U ∈ 𝓝 y, ∃ k, W k ⊆ U)
    (f : ∀ k, ↥(V k \ V (k + 1)) ≃ₜ ↥(W k \ W (k + 1))) : ∃ h : X ≃ₜ X, h x = y := by
  classical
  -- every point other than `x` lies in a unique annulus
  have hVann : ∀ z, z ≠ x → z ∈ V (annulusIndex V z) ∧ z ∉ V (annulusIndex V z + 1) := by
    intro z hz
    obtain ⟨m, hm⟩ := hVb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hz))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hV0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hV hk hk']
    exact ⟨hk, hk'⟩
  have hWann : ∀ w, w ≠ y → w ∈ W (annulusIndex W w) ∧ w ∉ W (annulusIndex W w + 1) := by
    intro w hw
    obtain ⟨m, hm⟩ := hWb {w}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hw))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hW0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hW hk hk']
    exact ⟨hk, hk'⟩
  let F : ℕ → X → X := fun k z =>
    if hz : z ∈ V k \ V (k + 1) then (f k ⟨z, hz⟩ : X) else z
  let G : ℕ → X → X := fun k w =>
    if hw : w ∈ W k \ W (k + 1) then ((f k).symm ⟨w, hw⟩ : X) else w
  let H : X → X := fun z => if z = x then y else F (annulusIndex V z) z
  let K : X → X := fun w => if w = y then x else G (annulusIndex W w) w
  -- `H` on an annulus
  have hH : ∀ k z (hz : z ∈ V k \ V (k + 1)), H z = (f k ⟨z, hz⟩ : X) := by
    intro k z hz
    have hzx : z ≠ x := fun h => hz.2 (h ▸ hxV (k + 1))
    have hk : annulusIndex V z = k := annulusIndex_eq hV hz.1 hz.2
    subst hk
    simp only [H, ite_eq_right hzx, F, dite_eq_left hz]
  have hK : ∀ k w (hw : w ∈ W k \ W (k + 1)), K w = ((f k).symm ⟨w, hw⟩ : X) := by
    intro k w hw
    have hwy : w ≠ y := fun h => hw.2 (h ▸ hyW (k + 1))
    have hk : annulusIndex W w = k := annulusIndex_eq hW hw.1 hw.2
    subst hk
    simp only [K, ite_eq_right hwy, G, dite_eq_left hw]
  have hKH : ∀ z, K (H z) = z := by
    intro z
    by_cases hzx : z = x
    · subst hzx
      simp [H, K]
    · have hz := hVann z hzx
      rw [hH _ z hz]
      rw [hK _ _ (f _ ⟨z, hz⟩).property]
      simp
  have hHK : ∀ w, H (K w) = w := by
    intro w
    by_cases hwy : w = y
    · subst hwy
      simp [H, K]
    · have hw := hWann w hwy
      rw [hK _ w hw]
      rw [hH _ _ ((f _).symm ⟨w, hw⟩).property]
      simp
  have hcont : Continuous H := by
    refine continuous_iff_continuousAt.2 fun z => ?_
    by_cases hzx : z = x
    · rw [hzx]
      refine tendsto_def.2 fun U hU => ?_
      have hU' : U ∈ 𝓝 y := by simpa [H] using hU
      obtain ⟨k, hk⟩ := hWb U hU'
      refine mem_of_superset ((hVc k).isOpen.mem_nhds (hxV k)) fun w hw => hk ?_
      by_cases hw' : w = x
      · rw [hw']
        simpa [H] using hyW k
      · obtain ⟨hw1, hw2⟩ := hVann w hw'
        set j := annulusIndex V w
        have hjk : k ≤ j := by
          by_contra hjk
          exact hw2 (hV (by omega : j + 1 ≤ k) hw)
        rw [hH j w ⟨hw1, hw2⟩]
        exact hW hjk (f j ⟨w, hw1, hw2⟩).property.1
    · obtain ⟨hz1, hz2⟩ := hVann z hzx
      set k := annulusIndex V z
      have hopen : IsOpen (V k \ V (k + 1)) := (hVc k).isOpen.sdiff (hVc (k + 1)).isClosed
      have hon : ContinuousOn H (V k \ V (k + 1)) := by
        rw [continuousOn_iff_continuous_domRestrict]
        have : (V k \ V (k + 1)).domRestrict H = fun w => (f k w : X) := by
          funext w
          exact hH k w w.property
        rw [this]
        exact continuous_subtypeVal.comp (f k).continuous
      exact hon.continuousAt (hopen.mem_nhds ⟨hz1, hz2⟩)
  let e : X ≃ X := ⟨H, K, hKH, hHK⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) hcont, show H x = y by simp [H]⟩

end Annuli

end TopologyByExample.VanMillEberlein

end

end _Consolidated_015
