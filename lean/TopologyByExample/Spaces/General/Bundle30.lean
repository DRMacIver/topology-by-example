/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.SetTheory.Cardinal.Pigeonhole
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.MarkedBalogh
import all TopologyByExample.Spaces.MarkedBalogh
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle10
public import TopologyByExample.Theorems.Connectedness.Bundle11
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheory.Bundle06
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle12
import all TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.General.Bundle22
public import TopologyByExample.Theorems.General.Bundle23
public import TopologyByExample.Theorems.General.Bundle25
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle08
import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle04

/-!
# `TopologyByExample.Spaces.General.Bundle30`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.EvaluationGlue
section _Consolidated_001

/-!
# A weak Hausdorff space with noncompact intersections of compact sets

In a large power of the one-point compactification of the rationals,
the evaluation points form an infinite discrete set meeting every image
of a compact Hausdorff space in a finite set. Glue two copies along
those points. The result is weak Hausdorff but not coherent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.EvaluationGlue

/-- A weak Hausdorff target has closed coincidence sets on compact Hausdorff sources. -/
theorem k_two {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    CompactTests.KTwoHausdorff X := by
  constructor
  intro K _ _ _ f g hf hg
  let p : K ⊕ K → X := Sum.elim f g
  have hp : Continuous p := continuous_sum_dom.mpr ⟨hf, hg⟩
  have := CompactTests.hausdorff_image hp
  let a : K → range p := rangeFactorization p ∘ Sum.inl
  let b : K → range p := rangeFactorization p ∘ Sum.inr
  have he : {k | f k = g k} = {k | a k = b k} := by
    ext k
    exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  rw [he]
  exact isClosed_eq (hp.rangeFactorization.comp continuous_inl)
    (hp.rangeFactorization.comp continuous_inr)

/-- Arbitrary powers of a weak Hausdorff space are weak Hausdorff. -/
theorem power {X I : Type*} [TopologicalSpace X] [WeakHausdorffSpace X] :
    WeakHausdorffSpace (I → X) := by
  constructor
  intro K _ _ _ f hf
  let g (i : I) (k : K) := f k i
  have hg (i) : Continuous (g i) := (continuous_apply i).comp hf
  have : ∀ i, T2Space (range (g i)) := fun i ↦ CompactTests.hausdorff_image (hg i)
  let h (k : K) (i : I) : range (g i) := rangeFactorization (g i) k
  have hc : Continuous h := continuous_pi fun i ↦ (hg i).rangeFactorization
  let q (u : ∀ i, range (g i)) (i : I) := (u i).val
  have hq : IsClosedEmbedding q := IsClosedEmbedding.piMap fun i ↦
    (WeakHausdorffSpace.isClosed_range (hg i)).isClosedEmbedding_subtypeVal
  rw [show range f = q '' range h from range_comp q h]
  exact hq.isClosedMap _ (isCompact_range hc).isClosed

/-- The ambient power, indexed by all sequences in the given space. -/
abbrev Power (V : Type) := (ℕ → V) → V

/-- The point recording the nth term of every sequence. -/
def ev {V : Type} (n : ℕ) : Power V := fun g ↦ g n

variable {V : Type} [TopologicalSpace V]

/-- Every compact Hausdorff image meets only finitely many evaluations. -/
theorem meets [WeakHausdorffSpace V] [Countable V] (h : ¬ T2Space V)
    {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → Power V} (hf : Continuous f) :
    (range f ∩ range ev).Finite := by
  classical
  have : Nonempty V := by
    by_contra hn
    rw [not_nonempty_iff] at hn
    exact h inferInstance
  let A := ev ⁻¹' range f
  suffices A.Finite by
    rw [← image_preimage_eq_inter_range]
    exact this.image _
  by_contra ha
  have : Infinite A := infinite_coe_iff.mpr ha
  obtain ⟨a, hsur⟩ := exists_surjective_nat V
  let b : ℕ → ℕ := Subtype.val ∘ Infinite.natEmbedding A
  have hb : Injective b := Subtype.val_injective.comp (Infinite.natEmbedding A).injective
  let g := a ∘ invFun b
  have hs : Surjective (fun k ↦ f k g) := by
    intro v
    obtain ⟨n, rfl⟩ := hsur v
    obtain ⟨k, hk⟩ := (show ev (b n) ∈ range f from (Infinite.natEmbedding A n).property)
    exact ⟨k, by change f k g = _; rw [hk]; exact congrArg a (leftInverse_invFun hb n)⟩
  have hc : Continuous (fun k ↦ f k g) := (continuous_apply _).comp hf
  have ht := CompactTests.hausdorff_image hc
  rw [hs.range_eq] at ht
  exact h (_root_.Homeomorph.Set.univ V).t2Space

/-- The evaluation points form a noncompact subspace. -/
theorem ev_not_compact [T1Space V] [Nontrivial V] :
    ¬ IsCompact (range (ev (V := V))) := by
  classical
  obtain ⟨a,b,hab⟩ := exists_pair_ne V
  let g (n i : ℕ) := if i = n then a else b
  have hi : Injective (ev (V := V)) := by
    intro i j h
    by_contra hn
    exact hab (by simpa [ev, g, Ne.symm hn] using congrFun h (g i))
  have hd : IsDiscrete (range (ev (V := V))) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{x : Power V | x (g i) ≠ b},
      (isClosed_singleton.preimage (continuous_apply _)).isOpen_compl, ?_⟩
    ext x
    constructor
    · rintro ⟨hx, j, rfl⟩
      by_cases he : j = i
      · exact congrArg ev he
      exact False.elim (hx (ite_eq_right he))
    rintro rfl
    exact ⟨by change g i i ≠ b; simpa [g] using hab, mem_range_self _⟩
  exact fun hk ↦ infinite_range_of_injective hi (hk.finite hd)

variable {B : Type} [TopologicalSpace B]

/-- Two copies of a space identified over a given subset. -/
@[ext] structure Double (S : Set B) where
  /-- The projection to the original space. -/
  base : B
  /-- The choice of copy, normalized on the intersection. -/
  side : Bool
  /-- A point on the intersection has a unique representative. -/
  common : base ∈ S → side = false

variable (S : Set B)

/-- The inclusion of either copy into the glued space. -/
def copy (i : Bool) (x : B) : Double S := by
  classical
  exact ⟨x, if x ∈ S then false else i, fun h ↦ ite_eq_left h⟩

instance : TopologicalSpace (Double S) where
  IsOpen U := ∀ i, IsOpen (copy S i ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h g i := (h i).inter (g i)
  isOpen_sUnion U h i := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun u hu ↦ h u hu i

private theorem closed_iff {U : Set (Double S)} :
    IsClosed U ↔ ∀ i, IsClosed (copy S i ⁻¹' U) := by
  simp_rw [← isOpen_compl_iff]
  rfl

private theorem copy_cont (i : Bool) : Continuous (copy S i) :=
  continuous_def.mpr fun _ h ↦ h i

private theorem base_cont : Continuous (Double.base (S := S)) :=
  continuous_def.mpr fun _ h _ ↦ h

omit [TopologicalSpace B] in
private theorem copied {x : B} (i j : Bool) :
    copy S i x ∈ range (copy S j) ↔ i = j ∨ x ∈ S := by
  classical
  constructor
  · rintro ⟨y, hy⟩
    obtain rfl : y = x := congrArg Double.base hy
    by_cases h : y ∈ S
    · exact Or.inr h
    exact Or.inl (by simpa [copy,h] using congrArg Double.side hy.symm)
  rintro (rfl | h)
  · exact mem_range_self _
  exact ⟨x, Double.ext rfl (by simp [copy,h])⟩

/-- A gluing locus meeting every compact Hausdorff image finitely
preserves weak Hausdorffness on doubling. -/
theorem glued_weak [WeakHausdorffSpace B]
    (hS : ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
      (g : K → B), Continuous g → (range g ∩ S).Finite) :
    WeakHausdorffSpace (Double S) := by
  constructor
  intro K _ _ _ f hf
  let g := Double.base ∘ f
  have hg : Continuous g := (base_cont S).comp hf
  have : T1Space B := t1_of_weakHausdorff
  have hc : IsClosed (range g) := WeakHausdorffSpace.isClosed_range hg
  have hd : IsClosed (range g ∩ S) := (hS K g hg).isClosed
  apply (closed_iff S).mpr
  intro i
  let D := Double.base ⁻¹' range g ∩ range (copy S i)
  have hD : IsClosed D := by
    apply (closed_iff S).mpr
    intro j
    have eq : copy S j ⁻¹' D = if j = i then range g else range g ∩ S := by
      ext x
      change x ∈ range g ∧ copy S j x ∈ range (copy S i) ↔ _
      rw [copied]
      split <;> simp_all only [true_or, and_true, false_or, Set.mem_inter_iff]
    rw [eq]
    split <;> assumption
  have he : copy S i ⁻¹' range f = g '' (f ⁻¹' D) := by
    ext x
    constructor
    · rintro ⟨k,hk⟩
      have h : g k = x := congrArg Double.base hk
      exact ⟨k,⟨mem_range_self k, ⟨x,hk.symm⟩⟩,h⟩
    rintro ⟨k,⟨_,x,hx⟩, rfl⟩
    have h : x = g k := congrArg Double.base hx
    exact ⟨k, hx.symm.trans (congrArg (copy S i) h)⟩
  rw [he]
  exact WeakHausdorffSpace.isClosedMap hg _ (hD.preimage hf)

/-- Noncompact identification destroys coherence if the two copies are compact
and the double is weak Hausdorff. -/
theorem not_coherent [CompactSpace B] [WeakHausdorffSpace (Double S)]
    (hS : ¬ IsCompact S) : ¬ CoherentSpace (Double S) := by
  intro _
  have : T1Space (Double S) := t1_of_weakHausdorff
  have sat : ∀ A : Set (Double S), IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hc := CoherentSpace.isCompact_inter _ _
    (isCompact_range (copy_cont S true)) (sat _) (isCompact_range (copy_cont S false)) (sat _)
  have he : Double.base '' (range (copy S true) ∩ range (copy S false)) = S := by
    ext x
    constructor
    · rintro ⟨_, ⟨⟨y,rfl⟩, hy⟩,rfl⟩
      exact ((copied S _ _).mp hy).resolve_left (by decide)
    intro hx
    exact ⟨copy S true x, ⟨mem_range_self _, (copied S _ _).mpr (Or.inr hx)⟩,rfl⟩
  exact hS (he ▸ hc.image (base_cont S))

/-- The power of the one-point compactification of the rationals indexed by all its sequences. -/
abbrev Ambient := Power (OnePoint ℚ)

/-- The ambient power is weak Hausdorff. -/
theorem ambient_weak : WeakHausdorffSpace Ambient := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  exact power

/-- The evaluation double for the one-point compactification of the rationals. -/
abbrev Space := Double (range (ev (V := OnePoint ℚ)))

instance : Nontrivial Space := by
  have h : Surjective (Double.base (S := range (ev (V := OnePoint ℚ)))) :=
    fun b ↦ ⟨copy _ true b,rfl⟩
  exact h.nontrivial

/-- The doubled power is weak Hausdorff. -/
theorem weak : WeakHausdorffSpace Space := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have : WeakHausdorffSpace Ambient := ambient_weak
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  exact glued_weak _ fun _ _ _ _ _ hg ↦ meets hn hg

/-- The two compact copies have noncompact intersection. -/
theorem fails : ¬ CoherentSpace Space := by
  have : WeakHausdorffSpace Space := weak
  exact not_coherent _ ev_not_compact

/-- Two compact copies cover the glued space. -/
theorem compact [CompactSpace B] : CompactSpace (Double S) := by
  classical
  have he : univ = range (copy S false) ∪ range (copy S true) := by
    refine Set.eq_univ_of_forall (fun x ↦ ?_) |>.symm
    have h : copy S x.side x.base = x := by
      refine Double.ext ?_ ?_
      · rfl
      by_cases hx : x.base ∈ S
      · simpa [copy,hx] using (x.common hx).symm
      simp [copy,hx]
    cases e : x.side
    · exact Or.inl ⟨x.base, e ▸ h⟩
    exact Or.inr ⟨x.base, e ▸ h⟩
  constructor
  rw [he]
  exact (isCompact_range (copy_cont S false)).union (isCompact_range (copy_cont S true))

/-- The evaluation double is compact. -/
theorem compactSpace : CompactSpace Space := compact _

end TopologyByExample.EvaluationGlue

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.EvaluationLevels
section _Consolidated_002

/-!
# Evaluation levels

A compact weak Hausdorff space failing well-filteredness. Each countable
ordinal carries a copy of the evaluation power. At a limit ordinal,
successive blocks of earlier levels map to successive evaluations.
Compact Hausdorff test images can meet only finitely many levels.
Requiring every nonempty open set to contain a tail of levels makes
the tails themselves compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.EvaluationLevels

open OrdinalCombinatorics

/-- Indices of levels. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- The compact weak Hausdorff space used at each level. -/
abbrev Fibre := EvaluationGlue.Ambient

/-- The evaluation points in each level. -/
def eval (n : ℕ) : Fibre := EvaluationGlue.ev n

/-- Fix a cofinal ladder below each countable limit ordinal. -/
def ladder (a : LimitStage) : Ladder a.val := (exists_ladder a).some

/-- The ladder blocks cover every lower ordinal. -/
theorem idx_exists (a : LimitStage) (b : Iio a.val) :
    ∃ n, b.val ≤ (ladder a).point n := by
  obtain ⟨n, hn⟩ := (ladder a).cofinal _ b.property
  exact ⟨n,hn.le⟩

/-- The block containing a given lower ordinal. -/
def idx (a : LimitStage) (b : Iio a.val) := Nat.find (idx_exists a b)

/-- Each block containing a nonzero limit ordinal contains a left neighbourhood of it. -/
private theorem left_block (a b : LimitStage) (h : b.val < a.val) :
    ∃ d < b.val, ∀ c (hc : c < b.val), d < c →
      idx a ⟨c,hc.trans h⟩ = idx a ⟨b.val,h⟩ := by
  let n := idx a ⟨b.val,h⟩
  have hn : b.val ≤ (ladder a).point n := Nat.find_spec (idx_exists a ⟨b.val,h⟩)
  cases he : n with
  | zero =>
    refine ⟨⊥, b.property.bot_lt, fun c hc _ ↦ ?_⟩
    change idx _ _ = n
    rw [he]
    rw [he] at hn
    exact Nat.eq_zero_of_le_zero (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn))
  | succ k =>
    have hkb : (ladder a).point k < b.val := by
      refine lt_of_not_ge fun hle ↦ ?_
      have hh : n ≤ k := Nat.find_min' (idx_exists a ⟨b.val,h⟩) hle
      omega
    refine ⟨_,hkb,fun c hc hkc ↦ ?_⟩
    change idx _ _ = n
    refine le_antisymm (Nat.find_min' (idx_exists a ⟨c,hc.trans h⟩) (hc.le.trans hn)) ?_
    have hcl : c ≤ (ladder a).point (idx a ⟨c,hc.trans h⟩) :=
      Nat.find_spec (idx_exists a ⟨c,hc.trans h⟩)
    rw [he]
    exact (ladder a).strictMono.lt_iff_lt.mp (hkc.trans_le hcl)

/-- A fibre over each countable ordinal. -/
structure Space where
  /-- The ordinal level. -/
  rank : Stage
  /-- The point within the level. -/
  val : Fibre

instance : Nontrivial Space := by
  obtain ⟨a,ha⟩ := exists_gt (⊥ : Stage)
  exact ⟨⟨⊥,eval 0⟩, ⟨a,eval 0⟩, fun h ↦ ha.ne (congrArg Space.rank h)⟩

/-- All levels at and above the specified ordinal. -/
def tail (a : Stage) : Set Space := {x | a ≤ x.rank}

/-- The set of evaluations whose nearby lower levels are admitted to an open set. -/
def allowed (U : Set Space) (a : LimitStage) (b : Iio a.val) : Set Fibre :=
  {z | ∀ c : Iio a.val, b.val < c.val → eval (idx a c) = z → ∀ y, Space.mk c.val y ∈ U}

private theorem allowed_mono {U : Set Space} {a : LimitStage} {b d : Iio a.val} (h : b ≤ d) :
    allowed U a b ⊆ allowed U a d :=
  fun _ hz c hc ↦ hz c (lt_of_le_of_lt h hc)

instance : TopologicalSpace Space where
  IsOpen U := (∀ a, IsOpen (Space.mk a ⁻¹' U)) ∧
    (∀ (a : LimitStage) (y : Fibre), Space.mk a.val y ∈ U →
      ∃ b, allowed U a b ∈ 𝓝 y) ∧
    (U.Nonempty → ∃ b, tail b ⊆ U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,fun a _ _ ↦
    ⟨⟨⊥,a.property.bot_lt⟩,Eventually.of_forall fun _ _ _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨⊥,subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun a ↦ (hu.1 a).inter (hv.1 a), ?_, ?_⟩
    · intro a y hy
      obtain ⟨b,hb⟩ := hu.2.1 a y hy.1
      obtain ⟨c,hc⟩ := hv.2.1 a y hy.2
      refine ⟨max b c, mem_of_superset (inter_mem hb hc) ?_⟩
      exact fun _ hz d hd he v ↦
        ⟨allowed_mono (le_max_left b c) hz.1 d hd he v,
          allowed_mono (le_max_right b c) hz.2 d hd he v⟩
    rintro ⟨x,hx⟩
    obtain ⟨b,hb⟩ := hu.2.2 ⟨x,hx.1⟩
    obtain ⟨c,hc⟩ := hv.2.2 ⟨x,hx.2⟩
    exact ⟨max b c,fun x h ↦ ⟨hb ((le_max_left b c).trans (show max b c ≤ x.rank from h)),
      hc ((le_max_right b c).trans (show max b c ≤ x.rank from h))⟩⟩
  isOpen_sUnion U hu := by
    refine ⟨fun a ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun V hv ↦ (hu V hv).1 a
    · rintro a y ⟨V,hv,hy⟩
      obtain ⟨b,hb⟩ := (hu _ hv).2.1 a y hy
      exact ⟨b,mem_of_superset hb fun _ hz c h e t ↦ mem_sUnion_of_mem (hz c h e t) hv⟩
    rintro ⟨x,V,hv,hx⟩
    obtain ⟨b,hb⟩ := (hu _ hv).2.2 ⟨x,hx⟩
    exact ⟨b,hb.trans (subset_sUnion_of_mem hv)⟩

private theorem fibre_cont (a : Stage) : Continuous (Space.mk a) :=
  continuous_def.mpr fun _ hu ↦ hu.1 a

private theorem closed_initial (a : Stage) : IsClosed {x : Space | x.rank ≤ a} := by
  apply isOpen_compl_iff.mp
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b ≤ a
    · simp [Set.preimage,h]
    simp [Set.preimage,h]
  · intro b y hy
    have h : a < b.val := lt_of_not_ge hy
    exact ⟨⟨a,h⟩, Eventually.of_forall fun _ _ hc _ _ ↦ hc.not_ge⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b, fun _ h ↦ (hb.trans_le h).not_ge⟩

private theorem fibre_closed (a : Stage) : IsClosedMap (Space.mk a) := by
  intro S hs
  apply isOpen_compl_iff.mp
  have hne (b : Stage) (h : b ≠ a) (z : Fibre) : Space.mk b z ∉ Space.mk a '' S :=
    by rintro ⟨_, _, he⟩; exact h (congrArg Space.rank he.symm)
  refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
  · by_cases h : b = a
    · subst b
      have hi : Function.Injective (Space.mk a) := fun _ _ h ↦ congrArg Space.val h
      rw [preimage_compl, hi.preimage_image]
      exact hs.isOpen_compl
    have he : Space.mk b ⁻¹' (Space.mk a '' S)ᶜ = univ :=
      Set.eq_univ_of_forall (hne b h)
    rw [he]
    exact isOpen_univ
  · intro b _ _
    by_cases h : a < b.val
    · exact ⟨⟨a,h⟩, Eventually.of_forall fun _ c hc _ t ↦ hne c.val hc.ne' t⟩
    exact ⟨⟨⊥,b.property.bot_lt⟩, Eventually.of_forall fun _ c _ _ t ↦
      hne c.val (c.property.trans_le (le_of_not_gt h)).ne t⟩
  obtain ⟨b,hb⟩ := exists_gt a
  exact ⟨b,fun x h ↦ hne x.rank (hb.trans_le h).ne' x.val⟩

/-- Projection on the closed initial segment through a limit level. -/
def project (a : LimitStage) (x : {x : Space // x.rank ≤ a.val}) : Fibre :=
  if h : x.val.rank < a.val then eval (idx a ⟨x.val.rank,h⟩) else x.val.val

/-- Projection to the fibre of a limit level is continuous on its initial segment. -/
theorem project_cont (a : LimitStage) : Continuous (project a) := by
  classical
  apply continuous_def.mpr
  intro W hw
  let U : Set Space := {x | if h : x.rank < a.val then eval (idx a ⟨x.rank,h⟩) ∈ W
    else x.rank = a.val → x.val ∈ W}
  have hu : IsOpen U := by
    refine ⟨fun b ↦ ?_, ?_, fun _ ↦ ?_⟩
    · rcases lt_trichotomy b a.val with h|rfl|h
      · by_cases he : eval (idx a ⟨b,h⟩) ∈ W
        · have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
            change Space.mk b x ∈ U
            simpa [U,h] using he
          rw [this]
          exact isOpen_univ
        have : Space.mk b ⁻¹' U = ∅ := Set.eq_empty_of_forall_notMem fun x ↦ by
          change Space.mk b x ∉ U
          simpa [U,h] using he
        rw [this]
        exact isOpen_empty
      · simpa [Set.preimage, U] using hw
      have : Space.mk b ⁻¹' U = univ := Set.eq_univ_of_forall fun x ↦ by
        change Space.mk b x ∈ U
        simp [U,h.not_gt,h.ne']
      rw [this]
      exact isOpen_univ
    · intro b y hy
      rcases lt_trichotomy b.val a.val with h|he|h
      · obtain ⟨d,hd,he⟩ := left_block a b h
        have hi : eval (idx a ⟨b.val,h⟩) ∈ W := by simpa [U,h] using hy
        refine ⟨⟨d,hd⟩, Eventually.of_forall fun _ c hc _ t ↦ ?_⟩
        simp [U,c.property.trans h,he c.val c.property hc,hi]
      · obtain rfl : b = a := Subtype.ext he
        have hw' : y ∈ W := by simpa [U] using hy
        refine ⟨⟨⊥,b.property.bot_lt⟩, mem_of_superset (hw.mem_nhds hw') ?_⟩
        rintro _ hv c _ rfl t
        simpa [U,show c.val < b.val from c.property] using hv
      exact ⟨⟨a.val,h⟩, Eventually.of_forall fun _ c hc _ _ ↦ by
        simp [U,hc.not_gt,hc.ne']⟩
    obtain ⟨b,hb⟩ := exists_gt a.val
    refine ⟨b,fun x hx ↦ ?_⟩
    have h : a.val < x.rank := hb.trans_le hx
    simp [U,h.not_gt,h.ne']
  apply isOpen_induced_iff.mpr
  refine ⟨U,hu,?_⟩
  ext x
  rcases lt_or_eq_of_le x.property with h|h <;> simp [U,project,h]

private theorem below {a b : Stage} (h : b < a) {U : Set Space} (ho : IsOpen U)
    (ha : ∀ y, Space.mk a y ∈ U) :
    ∃ d < a, ∀ x : Space, d < x.rank → x.rank < a → x ∈ U := by
  by_cases hl : IsSuccLimit a
  · let c : LimitStage := ⟨a,hl⟩
    let V (d : Iio a) := interior (allowed U c d)
    have : Nonempty (Iio a) := ⟨b,h⟩
    have hu : univ ⊆ ⋃ d, V d := by
      intro y _
      obtain ⟨d,hd⟩ := ho.2.1 c y (ha y)
      exact mem_iUnion.mpr ⟨d,mem_interior_iff_mem_nhds.mpr hd⟩
    have hd : Directed (· ⊆ ·) V := fun i j ↦ ⟨max i j,
      interior_mono (allowed_mono (le_max_left _ _)),
      interior_mono (allowed_mono (le_max_right _ _))⟩
    obtain ⟨d,hd⟩ := isCompact_univ.elim_directed_cover V (fun _ ↦ isOpen_interior) hu hd
    refine ⟨d.val,d.property,fun x hx hx' ↦ ?_⟩
    have he : eval (idx c ⟨x.rank,hx'⟩) ∈ allowed U c d := interior_subset (hd trivial)
    exact he ⟨x.rank,hx'⟩ hx rfl x.val
  rcases not_isSuccLimit_iff.mp hl with hm | hn
  · exact (h.not_ge (hm h.le)).elim
  obtain ⟨d,hd⟩ := not_isSuccPrelimit_iff.mp hn
  exact ⟨d,hd.lt,fun x hx hy ↦ (hd.2 hx hy).elim⟩

/-- Every bounded closed interval of levels is compact. -/
theorem interval (b a : Stage) : IsCompact {x : Space | b ≤ x.rank ∧ x.rank ≤ a} := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    by_cases h : b < a
    · apply isCompact_iff_finite_subcover.mpr
      intro ι U ho hu
      have hh : range (Space.mk a) ⊆ ⋃ i, U i := by
        rintro _ ⟨y,rfl⟩
        exact hu ⟨h.le,le_rfl⟩
      obtain ⟨t,ht⟩ := (isCompact_range (fibre_cont a)).elim_finite_subcover U ho hh
      obtain ⟨d,hd,he⟩ := below h (isOpen_biUnion fun i _ ↦ ho i)
        (fun y ↦ ht (mem_range_self y))
      obtain ⟨s,hs⟩ := (ih d hd).elim_finite_subcover U ho
        (fun _ hx ↦ hu ⟨hx.1,hx.2.trans hd.le⟩)
      refine ⟨s ∪ t,fun x hx ↦ ?_⟩
      by_cases hc : x.rank ≤ d
      · obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp (hs ⟨hx.1,hc⟩)
        exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_left _ hi,hi'⟩
      have hx' : x ∈ ⋃ i ∈ t, U i := by
        rcases hx.2.eq_or_lt with h|h
        · exact ht ⟨x.val,by rw [← h]⟩
        exact he x (lt_of_not_ge hc) h
      obtain ⟨i,hi,hi'⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion₂.mpr ⟨i,Finset.mem_union_right _ hi,hi'⟩
    rcases (le_of_not_gt h).eq_or_lt with rfl|hh
    · have he : {x : Space | a ≤ x.rank ∧ x.rank ≤ a} = range (Space.mk a) := by
        ext x
        constructor
        · intro hx
          exact ⟨x.val, by rw [le_antisymm hx.1 hx.2]⟩
        rintro ⟨y,rfl⟩
        exact ⟨le_rfl,le_rfl⟩
      rw [he]
      exact isCompact_range (fibre_cont a)
    have he : {x : Space | b ≤ x.rank ∧ x.rank ≤ a} = ∅ :=
      Set.eq_empty_of_forall_notMem fun _ hx ↦ hh.not_ge (hx.1.trans hx.2)
    rw [he]
    exact isCompact_empty

/-- Every final segment of levels is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (show Space.mk b (eval 0) ∈ tail b from (le_refl b)))
  obtain ⟨a,ha⟩ := (ho i).2.2 ⟨_,hi⟩
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho (fun _ hx ↦ hu hx.1)
  refine ⟨insert i t,fun x hx ↦ ?_⟩
  rcases le_total a x.rank with h|h
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,ha h⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht ⟨hx,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The whole space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa [tail] using compact_tail ⊥

private theorem eval_inj : Function.Injective eval := by
  obtain ⟨x,y,h⟩ := exists_pair_ne (OnePoint ℚ)
  intro i j e
  by_contra hn
  apply h
  simpa [eval,EvaluationGlue.ev,Ne.symm hn] using congrFun e (fun n ↦ if n = i then x else y)

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  {f : K → Space}

/-- A compact Hausdorff image misses some final interval immediately below
each nonzero limit level. -/
theorem gap (hf : Continuous f) (a : LimitStage) :
    ∃ b < a.val, ∀ k, (f k).rank < a.val → (f k).rank ≤ b := by
  let D := {k | (f k).rank ≤ a.val}
  have hD : IsClosed D := (closed_initial a.val).preimage hf
  have : CompactSpace D := isCompact_iff_compactSpace.mp hD.isCompact
  let g (k : D) : {x : Space // x.rank ≤ a.val} := ⟨f k,k.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
  have hn : ¬ T2Space (OnePoint ℚ) := fun _ ↦
    Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint
  have hm := EvaluationGlue.meets hn ((project_cont a).comp hg)
  obtain ⟨m,hb⟩ := (hm.preimage eval_inj.injOn).bddAbove
  refine ⟨(ladder a).point m, (ladder a).below m, fun k hk ↦ ?_⟩
  let c : Iio a.val := ⟨(f k).rank,hk⟩
  have hl : idx a c ≤ m := by
    apply hb
    refine ⟨⟨⟨k,hk.le⟩, ?_⟩, mem_range_self _⟩
    simp [g,project,hk,c]
  exact (Nat.find_spec (idx_exists a c)).trans ((ladder a).strictMono.monotone hl)

private theorem finite_below (hf : Continuous f) (a : Stage) :
    (range (Space.rank ∘ f) ∩ Iic a).Finite := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    have below : a = ⊥ ∨ ∃ b < a, ∀ k, (f k).rank < a → (f k).rank ≤ b := by
      by_cases h : IsSuccLimit a
      · exact Or.inr (gap hf ⟨a,h⟩)
      rcases not_isSuccLimit_iff.mp h with hm|hn
      · exact Or.inl (le_bot_iff.mp (hm bot_le))
      obtain ⟨b,hb⟩ := not_isSuccPrelimit_iff.mp hn
      exact Or.inr ⟨b,hb.lt,fun _ hk ↦ le_of_not_gt fun h ↦ hb.2 h hk⟩
    rcases below with rfl|⟨b,hb,he⟩
    · exact (Set.finite_singleton ⊥).subset (fun _ hx ↦ le_bot_iff.mp hx.2)
    apply ((ih b hb).insert a).subset
    rintro _ ⟨⟨k,rfl⟩, hk⟩
    rcases (show (f k).rank ≤ a from hk).eq_or_lt with h|h
    · exact Or.inl h
    exact Or.inr ⟨mem_range_self _,he k h⟩

/-- Every compact Hausdorff test image meets only finitely many levels. -/
theorem finite_ranks (hf : Continuous f) : (range (Space.rank ∘ f)).Finite := by
  by_contra hn
  let I := range (Space.rank ∘ f)
  have : Infinite I := infinite_coe_iff.mpr hn
  let e : ℕ → Stage := Subtype.val ∘ Infinite.natEmbedding I
  have hi : Function.Injective e :=
    Subtype.val_injective.comp (Infinite.natEmbedding I).injective
  obtain ⟨a,ha⟩ := exists_bound_of_countable (countable_range e)
  apply infinite_range_of_injective hi
  exact (finite_below hf a).subset (by
    rintro _ ⟨n,rfl⟩
    exact ⟨(Infinite.natEmbedding I n).property,(show e n < a from ha (mem_range_self n)).le⟩)

private theorem closed_trace (hf : Continuous f) (a : Stage) :
    IsClosed (range f ∩ range (Space.mk a)) := by
  have hi : IsClosedEmbedding (Space.mk a) :=
    .of_continuous_injective_isClosedMap (fibre_cont _)
      (fun _ _ he ↦ congrArg Space.val he) (fibre_closed _)
  let D := f ⁻¹' range (Space.mk a)
  have : CompactSpace D :=
    isCompact_iff_compactSpace.mp (hi.isClosed_range.preimage hf).isCompact
  let g (k : D) := (f k).val
  have he : Space.mk a ∘ g = f ∘ (Subtype.val : D → K) := by
    funext k
    obtain ⟨y,hy⟩ := k.property
    change Space.mk a (f k).val = f k
    rw [← hy]
  have hg : Continuous g := hi.isInducing.continuous_iff.mpr
    (he.symm ▸ hf.comp continuous_subtypeVal)
  have : WeakHausdorffSpace Fibre := EvaluationGlue.ambient_weak
  have hc := fibre_closed a _ (WeakHausdorffSpace.isClosed_range hg)
  rw [← range_comp,he,range_comp,Subtype.range_coe] at hc
  simpa [D,image_preimage_eq_inter_range,inter_comm] using hc

/-- Compact Hausdorff test images are closed. -/
theorem weak : WeakHausdorffSpace Space := by
  constructor
  intro K _ _ _ f hf
  have he : range f = ⋃ a ∈ range (Space.rank ∘ f), range f ∩ range (Space.mk a) := by
    ext x
    constructor
    · rintro ⟨k,rfl⟩
      exact mem_iUnion₂.mpr ⟨_,mem_range_self k,mem_range_self k,⟨(f k).val,rfl⟩⟩
    intro hx
    obtain ⟨_,_,hi⟩ := mem_iUnion₂.mp hx
    exact hi.1
  rw [he]
  exact (finite_ranks hf).isClosed_biUnion fun a _ ↦ closed_trace hf a

/-- The nonempty compact tails are filtered with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have : WeakHausdorffSpace Space := weak
  have : T1Space Space := t1_of_weakHausdorff
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),fun x hx ↦ (le_max_left a b).trans
      (show max a b ≤ x.rank from hx),fun x hx ↦ (le_max_right a b).trans
      (show max a b ≤ x.rank from hx)⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨b,hb⟩ := exists_gt x.rank
    exact (hb.not_ge (mem_sInter.mp hx _ (mem_range_self b))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (show Space.mk b (eval 0) ∈ tail b from le_refl b)

end TopologyByExample.EvaluationLevels

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.MarkedKernel
section _Consolidated_003

/-!
# Point-countable neighbourhood assignments and the D-property

Close singletons under the countably many indices of neighbourhoods
containing a given point. Well-order the resulting countable pieces
and use the greedy closed discrete kernel argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PointCountableAssignment

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem hull (V : X → Set X) (hc : ∀ x, {y | x ∈ V y}.Countable) (x : X) :
    ∃ C : Set X, C.Countable ∧ x ∈ C ∧ ∀ a ∈ C, ∀ b, a ∈ V b → b ∈ C := by
  let S : ℕ → Set X := Nat.rec {x} (fun _ T ↦ ⋃ a ∈ T, {b | a ∈ V b})
  have hs (n) : (S n).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ k ih => exact ih.biUnion fun a _ ↦ hc a
  refine ⟨⋃ n, S n, countable_iUnion hs, mem_iUnion.mpr ⟨0, rfl⟩, fun a ha b hab ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp ha
  exact mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨a, hk, hab⟩⟩

private theorem ordering [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) :
    ∃ r : X → X → Prop, WellFounded r ∧
      ∀ x, ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ ∀ y ∈ U, y ≠ x → r x y := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  choose C hC hmem hcl using hull V hc
  choose f hf using fun x ↦ countable_iff_exists_injOn.mp (hC x)
  let A (x : X) := {a | x ∈ C a}
  have hA (x : X) : (A x).Nonempty := ⟨x, hmem x⟩
  let b (x : X) := wf.min (A x) (hA x)
  have hb (x) : x ∈ C (b x) := wf.min_mem (A x) (hA x)
  let key (x) := (b x, f (b x) x)
  let r := InvImage (Prod.Lex ((· < ·) : X → X → Prop) (· < ·)) key
  have hwr : WellFounded r := InvImage.wf key (wf.prod_lex wellFounded_lt)
  refine ⟨r, hwr, fun x ↦ ?_⟩
  let B := {y | y ∈ C (b x) ∧ f (b x) y < f (b x) x}
  have hfin : B.Finite := by
    refine Set.Finite.of_finite_image (f := f (b x)) ?_ ((hf (b x)).mono fun _ h ↦ h.1)
    exact (finite_Iio _).subset (image_subset_iff.mpr fun _ h ↦ h.2)
  refine ⟨V x \ B, ⟨(hv x).1, fun h ↦ lt_irrefl _ h.2⟩,
    (hv x).2.sdiff hfin.isClosed, fun y hy hne ↦ ?_⟩
  have hle : b x ≤ b y := le_of_not_gt (wf.not_lt_min (A x)
    (show b y ∈ A x from hcl _ y (hb y) x hy.1))
  change Prod.Lex _ _ (b x, f (b x) x) (b y, f (b y) y)
  rcases hle.eq_or_lt with he | hl
  · have hy' : y ∈ C (b x) := he.symm ▸ hb y
    rw [← he]
    apply Prod.Lex.right
    exact lt_of_le_of_ne (le_of_not_gt fun h ↦ hy.2 ⟨hy', h⟩)
      fun hh ↦ hne (hf _ hy' (hb x) hh.symm)
  exact Prod.Lex.left _ _ hl

/-- A T₁ space with a point-countable neighbourhood assignment is a D-space. -/
theorem vanDouwen [T1Space X] (V : X → Set X) (hv : ∀ x, x ∈ V x ∧ IsOpen (V x))
    (hc : ∀ x, {y | x ∈ V y}.Countable) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨r, wf, ho⟩ := ordering V hv hc
  choose U hu hou hr using ho
  let W (x) := N x ∩ U x
  let D : Set X := {x | wf.fix (C := fun _ ↦ Prop)
    (fun y previous ↦ ∀ z, ∀ h : r z y, previous z h → y ∉ W z) x}
  have hd (x) : x ∈ D ↔ ∀ z, r z x → z ∈ D → x ∉ W z := by
    simp only [D, mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  have cover (x) : ∃ z ∈ D, x ∈ W z := by
    by_cases hx : x ∈ D
    · exact ⟨x, hx, (hn x).1, hu x⟩
    rw [hd] at hx
    push Not at hx
    obtain ⟨z, _, hz, h⟩ := hx
    exact ⟨z, hz, h⟩
  have cd : IsClosed D ∧ IsDiscrete D := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro x hx
    obtain ⟨z, hz, h⟩ := cover x
    have ho' : IsOpen (W z) := (hn z).2.inter (hou z)
    have aux (y) (hy : y ∈ W z) (hdy : y ∈ D) : y = z := by
      by_contra hne
      exact (hd y).mp hdy z (hr z y hy.2 hne) hz hy
    by_cases he : x = z
    · obtain ⟨y, ⟨hy, hdy⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho'.mem_nhds h)
      exact hne ((aux y hy hdy).trans he.symm)
    obtain ⟨y, ⟨⟨hy, hne⟩, hdy⟩, _⟩ := accPt_iff_nhds.mp hx _
      ((ho'.sdiff (isClosed_singleton (x := z))).mem_nhds ⟨h, he⟩)
    exact hne (aux y hy hdy)
  refine ⟨D, cd.1, cd.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨z, hz, h⟩ := cover x
  exact mem_iUnion₂.mpr ⟨z, hz, h.1⟩

end PointCountableAssignment

namespace MarkedBalogh

/-- The neighbourhoods given by the marks form a point-countable assignment. -/
theorem vanDouwen : VanDouwenDSpace Space := by
  apply PointCountableAssignment.vanDouwen (fun x ↦ patch x.index (1 + x.height))
  · exact fun x ↦ ⟨by simp [patch, system.own], op _ _⟩
  intro x
  apply ((system.support x.index).biUnion fun a _ ↦
    countable_range (fun n : ℕ ↦ (⟨a, n⟩ : Space))).mono
  rintro ⟨a, n⟩ h
  exact mem_iUnion₂.mpr ⟨a, h.1.ne', n, rfl⟩

end MarkedBalogh

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.RadialCubes
section _Consolidated_004

/-!
# Pseudoradiality of Sierpiński powers and large Cantor cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open RadialMore

/-- In a weak Hausdorff space an embedded copy of βℕ is closed. -/
theorem not_pseudo_of_beta {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]
    [h : ContainsBetaNat X] : ¬Pseudo X := by
  intro hp
  obtain ⟨f, hf⟩ := h.out
  have := Pseudo.of_closedEmbedding (show IsClosedEmbedding f from
    ⟨hf, WeakHausdorffSpace.isClosed_range hf.continuous⟩)
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have := countableSetsClosed_of_pseudo (X := Ultrafilter ℕ)
  have := anticompact_of_countableSetsClosed (X := Ultrafilter ℕ)
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact infinite_univ (AnticompactSpace.finite_of_isCompact (univ : Set (Ultrafilter ℕ))
    isCompact_univ)

/-- A chain closed family containing every finite part of x contains x. -/
private theorem finite_parts {I : Type*} {A : Set (I → Prop)} (ha : ChainClosed A)
    (x : I → Prop) (hfin : ∀ F : Finset I, (fun i ↦ i ∈ F ∧ x i) ∈ A) : x ∈ A := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := WellOrderingRel)
  let P (s : Set I) := ∀ F : Finset I, (fun i ↦ (i ∈ s ∨ i ∈ F) ∧ x i) ∈ A
  have step (s : Set I) (ih : ∀ i ∈ s, P (Iio i)) : P s := by
    intro F
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simpa using hfin F
    have := hs.to_subtype
    let g (j : s) := fun i ↦ (i < j.val ∨ i ∈ insert j.val F) ∧ x i
    refine ha.mem (f := g) (fun j ↦ ih j.val j.property (insert j.val F)) ?_
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    rcases hi with ⟨hi | hi, hx⟩
    · filter_upwards [eventually_ge_atTop (⟨i, hi⟩ : s)] with j hj
      exact ⟨(show i ≤ j.val from hj).lt_or_eq.imp_right
        (fun he ↦ Finset.mem_insert.mpr (.inl he)), hx⟩
    · exact Eventually.of_forall fun _ ↦ ⟨.inr (Finset.mem_insert_of_mem hi), hx⟩
  have all (i : I) : P (Iio i) :=
    wellFounded_lt.induction i (fun j ih ↦ step _ fun k hk ↦ ih k hk)
  simpa using step univ (fun i _ ↦ all i) ∅

/-- Every power of the Sierpiński space is pseudoradial. -/
theorem pseudo_sierpinski_power (I : Type*) : Pseudo (I → Prop) := by
  classical
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ finite_parts ha x fun F ↦ ?_⟩
  let U := ⋂ i ∈ (↑F : Set I), {z : I → Prop | x i → z i}
  have ho : IsOpen U := by
    refine F.finite_toSet.isOpen_biInter fun i _ ↦ ?_
    by_cases hi : x i
    · simpa [hi] using (continuous_Prop.mp (continuous_apply i : Continuous fun z : I → Prop ↦ z i))
    · simp [hi]
  obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hx U ho (mem_iInter₂.mpr fun _ _ ↦ id)
  refine ha.mem (f := fun _ : ℕ ↦ y) (fun _ ↦ hya) ?_
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
  exact Eventually.of_forall fun _ ↦ mem_iInter₂.mp hy i hi.1 hi.2

/-- The power indexed by subsets of the naturals is pseudoradial. -/
theorem SierpinskiPower.pseudoradial : Pseudo SierpinskiPower.Space :=
  pseudo_sierpinski_power _

namespace LargeCantorCube

/-- A Cantor cube on the double power set of the real line. -/
abbrev Space := Set (Set ℝ) → Bool

/-- The identity witnesses dyadicity. -/
theorem dyadic : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set (Set ℝ), id, continuous_id, Function.surjective_id⟩⟩⟩

/-- The cardinality exceeds the double power of the continuum. -/
theorem size : #Space = 2 ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)) := by
  rw [Space, mk_arrow, lift_id, lift_id, mk_bool, mk_set, mk_set, mk_real]

/-- Pospíšil's bound rules out any dense subset of size at most continuum. -/
theorem large_density : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  have hle := (Cardinals.mk_le_card Space).trans (Cardinals.card_le_two_pow_two_pow_density Space)
  rw [size] at hle
  exact (cantor _).not_ge (hle.trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero h)))

end LargeCantorCube

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.StationaryLimits
section _Consolidated_005

/-!
# Stationary second limits on the countable ordinals

Give every ordinal a stationary set of limit ordinals whose approaching
sequences converge to it as well. Compact Hausdorff subspaces detect
closedness, the only proper retracts are singletons, and final segments
witness failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology Filter

namespace TopologyByExample.StationaryLimits

open OrdinalCombinatorics

/-- Indices are the countable ordinals. -/
abbrev Stage := OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal is the initial stage. -/
local instance : OrderBot Stage := WellFoundedLT.toOrderBot Stage

/-- A labelling of the countable ordinals with stationary fibres. -/
theorem exists_labels : ∃ f : Stage → Stage, ∀ x, IsStationary {a | f a = x} := by
  classical
  have hex (a : Stage) : ∃ n, IsStationary (ulamCell univ a n) := by
    apply (isStationary_iUnion_iff_of_countable omegaOne_cof_ne_aleph0).1
    rw [iUnion_ulamCell]
    exact isStationary_inter_club IsStationary.univ (isClub_Ioi a)
  choose row hrow using hex
  obtain ⟨n, hn⟩ := Cardinal.infinite_pigeonhole row
    (by rw [RudinDowker.cardinal_index]; exact Cardinal.aleph0_le_aleph _)
    (by simp)
  let e := (Cardinal.eq.mp hn.symm).some
  let T (x : Stage) := ulamCell univ (e x).val n
  have hT (x : Stage) : IsStationary (T x) := by
    have h : row (e x).val = n := (e x).property
    simpa only [h] using hrow (e x).val
  let f (a : Stage) := if h : ∃ x, a ∈ T x then h.choose else ⊥
  refine ⟨f, fun x ↦ (hT x).mono fun a ha ↦ ?_⟩
  change f a = x
  dsimp [f]
  split_ifs with h
  · apply e.injective
    apply Subtype.ext
    by_contra he
    exact disjoint_left.mp (ulamCell_disjoint univ n he) h.choose_spec ha
  exact (h ⟨x,ha⟩).elim

/-- Fix stationary labels. -/
def label : Stage → Stage := exists_labels.choose

/-- Countable ordinals with two prescribed limits per ladder. -/
def Space := Stage

/-- The point corresponding to an ordinal. -/
def point : Stage ≃ Space := Equiv.refl Stage

instance : Nontrivial Space := point.symm.surjective.nontrivial

instance : TopologicalSpace Space where
  IsOpen U := ∀ (a : LimitStage) (L : Ladder a.val) (x : Stage),
    (x = a.val ∨ x = label a.val) → point x ∈ U →
      ∀ᶠ n in atTop, point (L.point n) ∈ U
  isOpen_univ _ _ _ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ h g a L x hx hy := (h a L x hx hy.1).and (g a L x hx hy.2)
  isOpen_sUnion _ h a L x hx hy := by
    obtain ⟨U,hU,hxU⟩ := hy
    exact (h U hU a L x hx hxU).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private theorem conv {a : LimitStage} (L : Ladder a.val) {x : Stage}
    (hx : x = a.val ∨ x = label a.val) :
    Tendsto (point ∘ L.point) atTop (𝓝 (point x)) :=
  tendsto_nhds.mpr fun _ ho hu ↦ ho a L x hx hu

private theorem avoid {a : Stage} (L : Ladder a) (x : Stage) :
    ∀ᶠ n in atTop, L.point n ≠ x := by
  by_cases h : x < a
  · obtain ⟨k,hk⟩ := L.cofinal x h
    exact (eventually_ge_atTop k).mono fun _ h ↦ (hk.trans_le (L.strictMono.monotone h)).ne'
  exact Eventually.of_forall fun i hi ↦ h (hi ▸ L.below i)

instance : T1Space Space := by
  constructor
  intro x
  obtain ⟨x,rfl⟩ := point.surjective x
  apply isOpen_compl_iff.mp
  intro a L _ _ _
  exact (avoid L x).mono fun _ h ↦ fun he ↦ h (point.injective he)

private theorem miss {a b : Stage} (L : Ladder a) (M : Ladder b) (h : a ≠ b) :
    ∀ᶠ n in atTop, M.point n ∉ range L.point := by
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨k,hk⟩ := M.cofinal a h
    filter_upwards [eventually_ge_atTop k] with n hn
    rintro ⟨m,hm⟩
    exact (hk.trans_le (M.strictMono.monotone hn)).not_ge (hm ▸ (L.below m).le)
  obtain ⟨k,hk⟩ := L.cofinal b h
  have hi (i : ℕ) : ∀ᶠ n in atTop, ∀ m < i, M.point n ≠ L.point m := by
    induction i with
    | zero => exact Eventually.of_forall fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
    | succ i ih =>
      filter_upwards [ih, avoid M (L.point i)] with n hn hv
      intro m hm
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with h|rfl
      · exact hn m h
      exact hv
  filter_upwards [hi k] with n hn
  rintro ⟨m,hm⟩
  exact hn m (L.strictMono.lt_iff_lt.mp ((hm ▸ M.below n).trans hk)) hm.symm

private theorem hull {a : Stage} (L : Ladder a) (A : Set Stage) (hA : A ⊆ range L.point) :
    IsClosed (point '' (insert a (insert (label a) A))) := by
  apply isOpen_compl_iff.mp
  intro b M x hx hv
  have h : a ≠ b.val := by
    intro he
    apply hv
    refine mem_image_of_mem _ ?_
    rw [he]
    exact hx.imp_right fun h ↦ Or.inl h
  filter_upwards [avoid M a, avoid M (label a), miss L M h] with n hn hn' hs
  intro he
  rcases point.injective.mem_set_image.mp he with h|h|h
  · exact hn h
  · exact hn' h
  exact hs (hA h)

private theorem test {a : LimitStage} (L : Ladder a.val) (x : Stage)
    (hx : x = a.val ∨ x = label a.val) :
    ∃ K : Set Space, IsCompact K ∧ T2Space K ∧ point x ∈ K ∧
      ∀ᶠ n in atTop, point (L.point n) ∈ K := by
  classical
  let S := range L.point \ {a.val, label a.val}
  let K := insert (point x) (point '' S)
  have ht : Tendsto (point ∘ L.point) atTop (𝓝 (point x)) := conv L hx
  have ho (z : K) (hz : z.val ≠ point x) : IsOpen ({z} : Set K) := by
    let H := point '' insert a.val (insert (label a.val) (S \ {point.symm z.val}))
    have hc : IsClosed H := hull L _ (sdiff_subset.trans sdiff_subset)
    have eq : ({z} : Set K) = (Subtype.val ⁻¹' Hᶜ) := by
      ext y
      change y = z ↔ y.val ∉ H
      constructor
      · rintro rfl
        obtain ⟨s,hs,he⟩ := (mem_insert_iff.mp y.property).resolve_left hz
        intro hy
        rw [← he] at hy
        rcases point.injective.mem_set_image.mp hy with h|h|h
        · exact hs.2 (Or.inl h)
        · exact hs.2 (Or.inr h)
        exact h.2 (by simp [← he])
      intro hy
      by_contra h
      apply hy
      rcases y.property with hy | ⟨s,hs,he⟩
      · rw [hy]
        exact mem_image_of_mem _ (hx.imp_right fun h ↦ Or.inl h)
      exact ⟨s,Or.inr (Or.inr ⟨hs,fun h' ↦ h (Subtype.ext
        (he.symm.trans (point.eq_symm_apply.mp h')))⟩),he⟩
    rw [eq]
    exact hc.isOpen_compl.preimage continuous_subtypeVal
  have h2 : T2Space K := by
    constructor
    intro y z h
    by_cases he : y.val = point x
    · have hz : z.val ≠ point x := fun e ↦ h (Subtype.ext (he.trans e.symm))
      exact ⟨{z}ᶜ, {z}, isClosed_singleton.isOpen_compl, ho z hz, h, rfl, disjoint_compl_left⟩
    exact ⟨{y}, {y}ᶜ, ho y he, isClosed_singleton.isOpen_compl, rfl, h.symm,
      disjoint_compl_right⟩
  have hk : IsCompact K := by
    have hsub : K ⊆ insert (point x) (range (point ∘ L.point)) := by
      rintro _ (h|⟨s,⟨⟨n,rfl⟩,_⟩,rfl⟩)
      · exact Or.inl h
      exact Or.inr (mem_range_self n)
    have hg : ∀ᶠ n in atTop, point (L.point n) ∈ K := by
      filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
      exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)
    let f (n : ℕ) := if point (L.point n) ∈ K then point (L.point n) else point x
    have hf : Tendsto f atTop (𝓝 (point x)) :=
      ht.congr' (hg.mono fun _ hn ↦ (ite_eq_left hn).symm)
    have he : K = insert (point x) (range f) := by
      ext z
      constructor
      · intro hz
        rcases hsub hz with h|⟨n,rfl⟩
        · exact Or.inl h
        exact Or.inr ⟨n,ite_eq_left hz⟩
      rintro (rfl|⟨n,rfl⟩)
      · exact mem_insert _ _
      dsimp [f]
      split
      · assumption
      exact mem_insert _ _
    exact he.symm ▸ hf.isCompact_insert_range
  refine ⟨K,hk,h2,mem_insert _ _,?_⟩
  filter_upwards [avoid L a.val, avoid L (label a.val)] with n hn hn'
  exact Or.inr (mem_image_of_mem _ ⟨mem_range_self _,not_or.mpr ⟨hn,hn'⟩⟩)

/-- The two prescribed limits are both witnessed by compact Hausdorff subspaces. -/
theorem three : CompactTests.KThree Space := by
  constructor
  intro A hA
  apply isOpen_compl_iff.mp
  intro a L x hx hu
  obtain ⟨K,hk,h2,hxk,ht⟩ := test L x hx
  have ho := (hA K hk h2).isOpen_compl
  obtain ⟨U,hU,he⟩ := isOpen_induced_iff.mp ho
  have hxU : point x ∈ U := by
    change (⟨point x,hxk⟩ : K) ∈ Subtype.val ⁻¹' U
    rw [he]
    exact hu
  filter_upwards [ht, hU a L x hx hxU] with n hn hv
  have hh : (⟨point (L.point n),hn⟩ : K) ∈ Subtype.val ⁻¹' U := hv
  rw [he] at hh
  exact hh

/-- Any uncountable set contains ladders with prescribed label
above any given bound. -/
theorem ladder {A : Set Space} (hA : ¬ A.Countable) (x b : Stage) :
    ∃ (a : LimitStage) (L : Ladder a.val),
      b < a.val ∧ label a.val = x ∧ range (point ∘ L.point) ⊆ A := by
  have hu : ¬ (point ⁻¹' A).Countable := fun h ↦ hA (by
    simpa [image_preimage_eq_of_subset (show A ⊆ range point by simp)] using h.image point)
  have hex (c : Stage) : ∃ d ∈ point ⁻¹' A, c < d := by
    obtain ⟨c',h⟩ := exists_gt c
    obtain ⟨d,hd,he⟩ := isCofinal_of_uncountable hu c'
    exact ⟨d,hd,h.trans_le he⟩
  choose f hf using hex
  have hc : IsClub {a : Stage | ∀ c < a, f c < a} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun c ↦ isClub_Ioi (f c)
  obtain ⟨a, he, ha, hlt, hb⟩ := exists_labels.choose_spec x
    (hc.inter omegaOne_cof_ne_aleph0 (isClub_limitStages.inter_Ioi b))
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hlt⟩
    (A := Iio a ∩ point ⁻¹' A) inter_subset_left
    (fun c h ↦ ⟨f c,⟨ha c h,(hf c).1⟩,(hf c).2⟩)
  refine ⟨⟨a,hlt⟩,L,hb,he,?_⟩
  rintro _ ⟨n,rfl⟩
  exact (hL (mem_range_self n)).2

/-- Every proper closed subset is countable. -/
theorem closed_countable {A : Set Space} (hA : IsClosed A) (he : A ≠ univ) :
    A.Countable := by
  by_contra h
  apply he
  apply Set.eq_univ_of_forall
  intro z
  obtain ⟨x,rfl⟩ := point.surjective z
  obtain ⟨a,L,_,hl,hL⟩ := ladder h x x
  exact hA.mem_of_tendsto (conv (a := a) L (Or.inr hl.symm))
    (Eventually.of_forall fun i ↦ hL (mem_range_self i))

private theorem below {a b : Stage} (h : b < a) {U : Set Space}
    (ho : IsOpen U) (ha : point a ∈ U) :
    ∃ c < a, ∀ d, c < d → d ≤ a → point d ∈ U := by
  by_contra! hn
  have he (c : Stage) (hc : c < a) : ∃ d ∈ Iio a ∩ point ⁻¹' Uᶜ, c < d := by
    obtain ⟨d,hd,hda,hdU⟩ := hn c hc
    exact ⟨d,⟨hda.lt_of_ne (fun eq ↦ hdU (eq ▸ ha)),hdU⟩,hd⟩
  have hl : IsSuccLimit a := by
    refine ⟨fun hm ↦ h.not_ge (hm h.le), ?_⟩
    apply isSuccPrelimit_iff_forall_lt_nonempty_Ioo.mpr
    intro c hc
    obtain ⟨d,hd,hcd⟩ := he c hc
    exact ⟨d,hcd,hd.1⟩
  obtain ⟨L,hL⟩ := exists_ladder_in ⟨a,hl⟩ inter_subset_left he
  obtain ⟨n,hn⟩ := (ho ⟨a,hl⟩ L _ (Or.inl rfl) ha).exists
  exact (hL (mem_range_self n)).2 hn

private theorem interval (b a : Stage) : IsCompact (point '' Icc b a) := by
  classical
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rcases lt_trichotomy a b with h|rfl|h
    · rw [Icc_eq_empty_of_lt h, image_empty]
      exact isCompact_empty
    · simp
    apply isCompact_iff_finite_subcover.mpr
    intro ι U ho hu
    obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (right_mem_Icc.mpr h.le)))
    obtain ⟨c,hc,he⟩ := below h (ho i) hi
    obtain ⟨t,ht⟩ := (ih c hc).elim_finite_subcover U ho
      ((image_mono (Icc_subset_Icc_right hc.le)).trans hu)
    refine ⟨insert i t,?_⟩
    rintro _ ⟨d,hd,rfl⟩
    by_cases hh : c < d
    · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,he d hh hd.2⟩
    obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd.1,le_of_not_gt hh⟩))
    exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The upper segment starting at a given countable ordinal. -/
def tail (b : Stage) := point '' Ici b

/-- Each final segment is compact. -/
theorem compact_tail (b : Stage) : IsCompact (tail b) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hu
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hu (mem_image_of_mem _ (self_mem_Ici (a := b))))
  have hc := closed_countable (ho i).isClosed_compl (fun he ↦
    (show point b ∈ (U i)ᶜ by rw [he]; exact mem_univ _) hi)
  obtain ⟨a,ha⟩ := exists_bound_of_countable (hc.preimage point.injective)
  obtain ⟨t,ht⟩ := (interval b a).elim_finite_subcover U ho
    ((image_mono Icc_subset_Ici_self).trans hu)
  refine ⟨insert i t,?_⟩
  rintro _ ⟨d,hd,rfl⟩
  by_cases hh : point d ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,hh⟩
  obtain ⟨j,hj,hju⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem _ ⟨hd,(ha hh).le⟩))
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hju⟩

/-- The space is compact. -/
theorem compact : CompactSpace Space := by
  constructor
  simpa [tail] using compact_tail ⊥

/-- The final segments are compact saturated sets with empty intersection. -/
theorem fails : ¬ WellFilteredSpace Space := by
  intro h
  have hd : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a,rfl⟩ _ ⟨b,rfl⟩
    exact ⟨_,mem_range_self (max a b),image_mono (Ici_subset_Ici.mpr (le_max_left _ _)),
      image_mono (Ici_subset_Ici.mpr (le_max_right _ _))⟩
  have hi : ⋂₀ range tail ⊆ ∅ := by
    intro x hx
    obtain ⟨a,rfl⟩ := point.surjective x
    obtain ⟨b,hb⟩ := exists_gt a
    exact (hb.not_ge (point.injective.mem_set_image.mp
      (mem_sInter.mp hx _ (mem_range_self b)))).elim
  have hs : ∀ A : Set Space, IsSaturated A := fun _ ↦
    isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := h.exists_subset_of_sInter_subset _ (range_nonempty _) hd
    (by rintro _ ⟨b,rfl⟩; exact ⟨compact_tail b,hs _⟩) _ isOpen_empty hi
  exact hb (mem_image_of_mem _ (self_mem_Ici (a := b)))

/-- A retraction has singleton image or is the identity. -/
theorem retractions (f : Space → Space) (hf : Continuous f)
    (hi : ∀ z, f (f z) = f z) : (∃ z, ∀ x, f x = z) ∨ f = id := by
  by_cases hc : (range f).Countable
  · left
    by_contra! h
    have hk (z : Space) : (f ⁻¹' {z}).Countable := by
      apply closed_countable (isClosed_singleton.preimage hf)
      obtain ⟨x,hx⟩ := h z
      exact fun he ↦ hx (show x ∈ f ⁻¹' {z} by rw [he]; trivial)
    have hu : (univ : Set Space).Countable := by
      apply (hc.biUnion (fun z _ ↦ hk z)).mono
      exact fun x _ ↦ mem_iUnion₂.mpr ⟨f x, mem_range_self _, rfl⟩
    exact uncountable_of_isStationary IsStationary.univ (by
      simpa using hu.preimage point.injective)
  right
  funext z
  obtain ⟨x,rfl⟩ := point.surjective z
  have hc' : ¬ (range f \ {f (point x)}).Countable := by
    intro h
    exact hc ((h.insert _).mono (fun y hy ↦ (em (y = f (point x))).imp_right fun he ↦
      ⟨hy,he⟩))
  obtain ⟨a,L,ha,he,hL⟩ := ladder hc' x (point.symm (f (point x)))
  have ht := (hf.tendsto _).comp (conv (a := a) L (Or.inr he.symm))
  have hm : f (point x) ∈ point '' insert a.val (insert (label a.val) (range L.point)) := by
    apply (hull L _ Subset.rfl).mem_of_tendsto ht
    refine Eventually.of_forall fun i ↦ ?_
    obtain ⟨y,hy⟩ := (hL (mem_range_self i)).1
    change f ((point ∘ L.point) i) ∈ _
    rw [← hy, hi, hy]
    exact mem_image_of_mem _ (Or.inr (Or.inr (mem_range_self i)))
  obtain ⟨y,hy,h⟩ := hm
  rcases hy with rfl | rfl | ⟨i,rfl⟩
  · exact (ha.ne (point.eq_symm_apply.mpr h).symm).elim
  · exact h.symm.trans (congrArg point he)
  exact ((hL (mem_range_self i)).2 h).elim

/-- All retracts are closed. -/
theorem closed_retracts : ClosedRetracts Space := by
  constructor
  intro A f hf ha h
  rcases retractions f hf (fun x ↦ h (ha x)) with ⟨z,hz⟩ | rfl
  · have he : A = {z} := by
      ext x
      exact ⟨fun hx ↦ (h hx).symm.trans (hz x), fun hx ↦ by
        have : x = z := hx
        exact (hz x).trans this.symm ▸ ha x⟩
    rw [he]
    exact isClosed_singleton
  rw [Set.eq_univ_of_forall ha]
  exact isClosed_univ

end TopologyByExample.StationaryLimits

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.UniversalDendrite
section _Consolidated_006

/-!
# The universal dendrite and its properties

Consolidated module combining the following components:
- `UniversalDendrite`: A scheduled inverse limit of actual dendrite attachments
- `UniversalDendriteFiniteBranches`: No undesignated branch points in a finite attachment stage
- `UniversalDendriteRetainedStages`: Retained finite stages of the universal dendrite
- `UniversalDendriteBranchCuts`: Persistent branch cuts in the constructed dendrite
- `UniversalDendriteSubcontinua`: Continuumwise density of the retained ports
- `UniversalDendriteInfiniteBranches`: Countably infinite branching on a continuumwise-dense set
- `UniversalDendriteBranches`: The exact branch set of the universal dendrite
- `UniversalDendriteOrder`: Neighborhood order of universal-dendrite branch points
- `UniversalDendriteUniversality`: Universality of the scheduled dendrite
- `UniversalDendriteProperties`: Property profile of the universal dendrite

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## A scheduled inverse limit of actual dendrite attachments -/

noncomputable section
open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- One actual compact metric dendrite with a retained rational port sequence. -/
structure Stage where
  /-- The stage's carrier. -/
  carrier : Type
  /-- The compatible metric. -/
  [metric : MetricSpace carrier]
  /-- Compactness of the stage. -/
  [compact : CompactSpace carrier]
  /-- Connectedness and nonemptiness of the stage. -/
  [connected : ConnectedSpace carrier]
  /-- Local connectedness of the stage. -/
  [locallyConnected : LocallyConnectedSpace carrier]
  /-- At least two points remain at every stage. -/
  [nontrivial : Nontrivial carrier]
  /-- The stage contains no simple closed curve. -/
  noCircle : NoSimpleClosedCurve carrier
  /-- The compact linear cover giving continuumwise-dense rational points. -/
  cover : CountableLinearCover carrier
  /-- The retained points available for future attachments. -/
  port : ℕ → carrier
  /-- Every rational cover point occurs in the port sequence. -/
  coversRationals : cover.rationalSet ⊆ range port

attribute [instance] Stage.metric Stage.compact Stage.connected
  Stage.locallyConnected Stage.nontrivial

/-- Each stage satisfies the standard dendrite definition. -/
theorem Stage.dendriteSpace (A : Stage) : DendriteSpace A.carrier :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, A.noCircle⟩

/-- Ports meet every nondegenerate subcontinuum of their stage. -/
theorem Stage.port_meets_subcontinuum (A : Stage) {S : Set A.carrier}
    (hS : IsCompact S) (hSc : IsPreconnected S) (hSn : ¬S.Subsingleton) :
    (S ∩ range A.port).Nonempty := by
  obtain ⟨x, hxS, hx⟩ := A.cover.rationalSet_meets_subcontinuum hS hSc hSn
  exact ⟨x, hxS, A.coversRationals hx⟩

/-- The initial interval, with its rational ports. -/
def initialStage : Stage := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let D := CountableLinearCover.ofRealInjection
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(I, ℝ)) Subtype.val_injective
  have hI : HereditarilyUnicoherentSpace I := fun _ _ _ hS _ hT ↦
    (hS.ordConnected.inter hT.ordConnected).isPreconnected
  exact {
    carrier := I
    noCircle := hI.noSimpleClosedCurve
    cover := D
    port := rationalIntervalPort
    coversRationals := by
      intro x hx
      obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
      rw [range_rationalIntervalPort]
      exact hy }

/-- Construct the next actual stage by attaching an interval at a specified point. -/
def nextStage (A : Stage) (p : A.carrier) : Stage := by
  let : Nontrivial (ArcAttachment.Space p) := (ArcAttachment.surjective_projection p).nontrivial
  exact {
    carrier := ArcAttachment.Space p
    noCircle := (ArcAttachment.dendriteSpace p A.dendriteSpace).2.2.2.2
    cover := ArcAttachment.linearCover A.cover p
    port := ArcAttachment.nextPort p A.port
    coversRationals := ArcAttachment.rationalSet_subset_range_nextPort A.cover p
      A.port A.coversRationals }

/-- The source stage scheduled for a given attachment. -/
def scheduledStage (n : ℕ) : ℕ := (Nat.unpair n).1

/-- The source port scheduled for a given attachment. -/
def scheduledPort (n : ℕ) : ℕ := (Nat.unpair (Nat.unpair n).2).1

/-- Every scheduled source already exists when it is requested. -/
theorem scheduledStage_le (n : ℕ) : scheduledStage n ≤ n := Nat.unpair_left_le n

/-- Convert a retained source port to its index at the current stage. -/
def currentPortIndex (n : ℕ) : ℕ := 2 ^ (n - scheduledStage n) * scheduledPort n

/-- Every source-stage and port pair is scheduled at arbitrarily large times. -/
theorem schedule_unbounded (k i N : ℕ) :
    ∃ n ≥ N, scheduledStage n = k ∧ scheduledPort n = i := by
  refine ⟨Nat.pair k (Nat.pair i N), ?_, ?_, ?_⟩
  · exact (Nat.right_le_pair i N).trans (Nat.right_le_pair k _)
  · simp [scheduledStage]
  · simp [scheduledPort]

/-- The actual recursive sequence of finite arc attachments. -/
def stage : ℕ → Stage
  | 0 => initialStage
  | n + 1 => nextStage (stage n) ((stage n).port (currentPortIndex n))

/-- The point at which the next interval is actually attached. -/
def attachmentPoint (n : ℕ) : (stage n).carrier := (stage n).port (currentPortIndex n)

/-- The retraction forgetting the newest interval. -/
def bonding (n : ℕ) : C((stage (n + 1)).carrier, (stage n).carrier) :=
  ArcAttachment.projection (attachmentPoint n)

/-- The retained inclusion into the next stage. -/
def inclusion (n : ℕ) : C((stage n).carrier, (stage (n + 1)).carrier) :=
  ArcAttachment.base (attachmentPoint n)

/-- The retraction is a left inverse of the retained inclusion. -/
theorem bonding_inclusion (n : ℕ) (x : (stage n).carrier) : bonding n (inclusion n x) = x := rfl

/-- The retained port's next index is exactly twice its old index. -/
theorem inclusion_port (n i : ℕ) : inclusion n ((stage n).port i) = (stage (n + 1)).port (2 * i) :=
  (ArcAttachment.nextPort_even (attachmentPoint n) (stage n).port i).symm

/-- Every actual bonding map is surjective. -/
theorem surjective_bonding (n : ℕ) : Function.Surjective (bonding n) :=
  ArcAttachment.surjective_projection (attachmentPoint n)

/-- Every actual bonding map has connected fibres. -/
theorem hasConnectedFibers_bonding (n : ℕ) : HasConnectedFibers (bonding n) :=
  ArcAttachment.hasConnectedFibers_projection (attachmentPoint n)

/-- The actual inverse-limit carrier of the universal-dendrite construction. -/
abbrev Space := SequentialInverseLimit.Limit (X := fun n ↦ (stage n).carrier) bonding

/-- The constructed inverse limit is a dendrite in the standard sense. -/
theorem dendriteSpace : DendriteSpace Space :=
  SequentialInverseLimit.dendriteSpace (X := fun n ↦ (stage n).carrier) bonding
    (fun n ↦ (stage n).dendriteSpace) hasConnectedFibers_bonding

instance : CompactSpace Space := dendriteSpace.1
instance : MetrizableSpace Space := dendriteSpace.2.1
instance : ConnectedSpace Space := dendriteSpace.2.2.1
instance : LocallyConnectedSpace Space := dendriteSpace.2.2.2.1

instance : Nontrivial Space :=
  (SequentialInverseLimit.surjective_projection (X := fun n ↦ (stage n).carrier)
    bonding surjective_bonding 0).nontrivial

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## No undesignated branch points in a finite attachment stage -/

noncomputable section
open Set Topology

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- A nonport point of a finite stage has a puncture covered by two connected pieces. -/
theorem twoPreconnectedCover_stage_nonport (n : ℕ) (c : (stage n).carrier)
    (hc : c ∉ range (stage n).port) : TwoPreconnectedCover ({c}ᶜ : Set (stage n).carrier) := by
  induction n with
  | zero => exact twoPreconnectedCover_interval_puncture c
  | succ n ih =>
    change c ∉ range (ArcAttachment.nextPort (attachmentPoint n) (stage n).port) at hc
    change TwoPreconnectedCover ({c}ᶜ : Set (ArcAttachment.Space (attachmentPoint n)))
    by_cases ht : ArcAttachment.height (attachmentPoint n) c = 0
    · let q := ArcAttachment.projection (attachmentPoint n) c
      have he : ArcAttachment.base (attachmentPoint n) q = c :=
        Subtype.ext (Prod.ext rfl ht.symm)
      have hq : q ∉ range (stage n).port := by
        rintro ⟨i, hi⟩
        apply hc
        refine ⟨2 * i, ?_⟩
        rw [ArcAttachment.nextPort_even, hi]
        exact he
      have hqp : q ≠ attachmentPoint n := by
        intro h
        exact hq ⟨currentPortIndex n, h.symm⟩
      rw [← he]
      exact ArcAttachment.twoPreconnectedCover_base_puncture (attachmentPoint n) hqp (ih q hq)
    · have hp : ArcAttachment.projection (attachmentPoint n) c = attachmentPoint n :=
        c.property.resolve_left ht
      have he : ArcAttachment.arm (attachmentPoint n)
          (ArcAttachment.height (attachmentPoint n) c) = c :=
        Subtype.ext (Prod.ext hp.symm rfl)
      rw [← he]
      exact ArcAttachment.twoPreconnectedCover_arm_puncture (attachmentPoint n) ht

/-- Three distinct complementary components at a finite stage force a designated port. -/
theorem stage_nonport_atMostTwo (n : ℕ) (c : (stage n).carrier)
    (hc : c ∉ range (stage n).port) : AtMostTwoPunctureComponents c :=
  (twoPreconnectedCover_stage_nonport n c hc).atMostTwo

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Retained finite stages of the universal dendrite -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit

/-- The actual inclusion of a finite attachment stage into the constructed dendrite. -/
def retained (n : ℕ) : C((stage n).carrier, Space) :=
  retainedStage (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n

/-- The retained inclusion is injective. -/
theorem injective_retained (n : ℕ) : Function.Injective (retained n) :=
  injective_retainedStage (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n

/-- Retained copies of successive stages agree under their actual inclusions. -/
theorem retained_inclusion (n : ℕ) (x : (stage n).carrier) :
    retained (n + 1) (inclusion n x) = retained n x :=
  retainedStage_inclusion (X := fun n ↦ (stage n).carrier) bonding inclusion bonding_inclusion n x

/-- A port retains its exact power-of-two index under any finite forward inclusion. -/
theorem forward_port (m n : ℕ) (hmn : m ≤ n) (i : ℕ) :
    forward (X := fun n ↦ (stage n).carrier) inclusion m n hmn ((stage m).port i) =
      (stage n).port (2 ^ (n - m) * i) := by
  induction n, hmn using Nat.le_induction with
  | base => simp only [forward_self, ContinuousMap.id_apply, Nat.sub_self, pow_zero, one_mul]
  | succ n hn ih =>
    rw [forward_succ inclusion m n hn]
    change inclusion n (forward inclusion m n hn ((stage m).port i)) = _
    rw [ih, inclusion_port]
    congr 1
    rw [show n + 1 - m = n - m + 1 by omega, pow_succ]
    ring

/-- Each earlier port is the exact target of arbitrarily late new attachments. -/
theorem attachments_at_retained_port (k i N : ℕ) :
    ∃ (n : ℕ) (hkn : k ≤ n), N ≤ n ∧ attachmentPoint n =
      forward (X := fun n ↦ (stage n).carrier) inclusion k n hkn ((stage k).port i) := by
  obtain ⟨n, hnN, hnk, hni⟩ := schedule_unbounded k i N
  have hkn : k ≤ n := hnk ▸ scheduledStage_le n
  refine ⟨n, hkn, hnN, ?_⟩
  rw [forward_port]
  simp only [attachmentPoint, currentPortIndex, hnk, hni]

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Persistent branch cuts in the constructed dendrite -/

noncomputable section
open Set Topology

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit DendriteTheory

/-- The inverse-limit point at which an arm is attached. -/
def armCenter (n : ℕ) : Space := retained n (attachmentPoint n)

/-- The retained tip of the interval added at a specified step. -/
def armTip (n : ℕ) : Space := retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1)

/-- Pull the new arm region back through all later finite stages. -/
def futureRegion (n m : ℕ) (hnm : n + 1 ≤ m) : Set (stage m).carrier :=
  Nat.leRecOn hnm (fun {k} U ↦ bonding k ⁻¹' U)
    {x : (stage (n + 1)).carrier | ArcAttachment.height (attachmentPoint n) x ≠ 0}

/-- At its first stage the arm region is exactly the nonzero-height part. -/
theorem futureRegion_self (n : ℕ) : futureRegion n (n + 1) le_rfl =
    {x | ArcAttachment.height (attachmentPoint n) x ≠ 0} := Nat.leRecOn_self _

/-- Future arm regions pull back under each actual bonding retraction. -/
theorem futureRegion_succ (n m : ℕ) (hnm : n + 1 ≤ m) :
    futureRegion n (m + 1) (Nat.le_succ_of_le hnm) = bonding m ⁻¹' futureRegion n m hnm :=
  Nat.leRecOn_succ hnm _

/-- Every finite-stage future region has just the retained center as a possible boundary point. -/
theorem pointBoundary_futureRegion (n m : ℕ) (hnm : n + 1 ≤ m) :
    PointBoundary (futureRegion n m hnm)
      (forward (X := fun n ↦ (stage n).carrier) inclusion (n + 1) m hnm
        (inclusion n (attachmentPoint n))) := by
  induction m, hnm using Nat.le_induction with
  | base =>
    rw [futureRegion_self, forward_self]
    exact ArcAttachment.pointBoundary_newArm (attachmentPoint n)
  | succ m hnm ih =>
    rw [futureRegion_succ n m hnm, forward_succ inclusion (n + 1) m hnm]
    exact ArcAttachment.PointBoundary.preimage_projection (attachmentPoint m) ih

/-- The center in a later finite stage is the projection of the actual retained center. -/
theorem projection_armCenter_above (n m : ℕ) (hnm : n + 1 ≤ m) :
    projection (X := fun n ↦ (stage n).carrier) bonding m (armCenter n) =
      forward (X := fun n ↦ (stage n).carrier) inclusion (n + 1) m hnm
        (inclusion n (attachmentPoint n)) := by
  change projection (X := fun n ↦ (stage n).carrier) bonding m (retained n (attachmentPoint n)) = _
  rw [← retained_inclusion n (attachmentPoint n)]
  exact projection_retainedStage (X := fun n ↦ (stage n).carrier)
    bonding inclusion bonding_inclusion (n + 1) m hnm _

/-- The arm's open branch in the full constructed dendrite. -/
def armRegion (n : ℕ) : Set Space :=
  {z | ArcAttachment.height (attachmentPoint n)
    (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) z) ≠ 0}

/-- The full inverse-limit arm region has no boundary point except its retained center. -/
theorem pointBoundary_armRegion (n : ℕ) : PointBoundary (armRegion n) (armCenter n) := by
  let U : ∀ m, Set (stage m).carrier := fun m ↦
    if h : n + 1 ≤ m then futureRegion n m h else ∅
  have hU (m : ℕ) (hnm : n + 1 ≤ m) : PointBoundary (U m) ((armCenter n).val m) := by
    simp only [U, dite_eq_left hnm]
    change PointBoundary _ (projection (X := fun n ↦ (stage n).carrier) bonding m (armCenter n))
    rw [projection_armCenter_above n m hnm]
    exact pointBoundary_futureRegion n m hnm
  have hb (m : ℕ) (hnm : n + 1 ≤ m) : U (m + 1) = bonding m ⁻¹' U m := by
    simp only [U, dite_eq_left hnm, dite_eq_left (Nat.le_succ_of_le hnm)]
    exact futureRegion_succ n m hnm
  have h := pointBoundary_limit (X := fun n ↦ (stage n).carrier)
    bonding (armCenter n) (n + 1) U hU hb
  convert h using 1
  ext z
  simp only [armRegion, U, dite_eq_left le_rfl, futureRegion_self, mem_ofPred_eq]
  rfl

/-- The retained tip belongs to its arm region. -/
theorem armTip_mem_armRegion (n : ℕ) : armTip n ∈ armRegion n := by
  change ArcAttachment.height (attachmentPoint n)
    (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1)
      (retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1))) ≠ 0
  rw [show projection (X := fun n ↦ (stage n).carrier) bonding (n + 1)
      (retained (n + 1) (ArcAttachment.arm (attachmentPoint n) 1)) =
        ArcAttachment.arm (attachmentPoint n) 1 from
    projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion (n + 1) _]
  exact one_ne_zero

/-- Projection of the retained center back to its source stage is its attachment point. -/
theorem projection_armCenter (n : ℕ) :
    projection (X := fun n ↦ (stage n).carrier) bonding n (armCenter n) = attachmentPoint n :=
  projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
    bonding inclusion bonding_inclusion n _

/-- Every point in an arm region projects to its attachment point in the preceding stage. -/
theorem projection_of_mem_armRegion {n : ℕ} {z : Space} (hz : z ∈ armRegion n) :
    projection (X := fun n ↦ (stage n).carrier) bonding n z = attachmentPoint n := by
  rw [← bonding_projection (X := fun n ↦ (stage n).carrier) bonding n z]
  exact (projection (X := fun n ↦ (stage n).carrier) bonding (n + 1) z).property.resolve_left hz

/-- Distinct arms at the same retained center have disjoint open branches. -/
theorem disjoint_armRegion_of_lt {m n : ℕ} (hmn : m < n) (hc : armCenter m = armCenter n) :
    Disjoint (armRegion m) (armRegion n) := by
  apply disjoint_left.mpr
  intro z hzM hzN
  have hn : projection (X := fun n ↦ (stage n).carrier) bonding n z =
      projection (X := fun n ↦ (stage n).carrier) bonding n (armCenter n) :=
    (projection_of_mem_armRegion hzN).trans (projection_armCenter n).symm
  have hm := projection_eq_of_le (X := fun n ↦ (stage n).carrier) bonding
    (show m + 1 ≤ n by omega) hn
  have hcM : armCenter n ∈ armRegion m := by
    change ArcAttachment.height (attachmentPoint m)
      (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1) (armCenter n)) ≠ 0
    rw [← hm]
    exact hzM
  exact (pointBoundary_armRegion m).not_mem (hc ▸ hcM)

/-- Retaining a point after any finite number of inclusions gives the same limit point. -/
theorem retained_forward (m n : ℕ) (hmn : m ≤ n) (x : (stage m).carrier) :
    retained n (forward (X := fun n ↦ (stage n).carrier) inclusion m n hmn x) = retained m x := by
  induction n, hmn using Nat.le_induction with
  | base => rw [forward_self]; rfl
  | succ n hmn ih =>
    rw [forward_succ inclusion m n hmn]
    change retained (n + 1) (inclusion n (forward inclusion m n hmn x)) = _
    rw [retained_inclusion]
    exact ih

/-- Each retained rational port is the center of arbitrarily late distinct new arms. -/
theorem armCenter_at_retained_port (k i N : ℕ) :
    ∃ n ≥ N, armCenter n = retained k ((stage k).port i) := by
  obtain ⟨n, hkn, hnN, hn⟩ := attachments_at_retained_port k i N
  refine ⟨n, hnN, ?_⟩
  change retained n (attachmentPoint n) = _
  rw [hn, retained_forward]

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Continuumwise density of the retained ports -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit

/-- Retaining a nondegenerate coordinate image stays inside every later image of a continuum. -/
theorem forward_mem_projection_image {C : Set Space} (hC : IsPreconnected C)
    {n : ℕ} (hCn : ¬(projection (X := fun n ↦ (stage n).carrier) bonding n '' C).Subsingleton)
    (m : ℕ) (hnm : n ≤ m) {y : (stage n).carrier}
    (hy : y ∈ projection (X := fun n ↦ (stage n).carrier) bonding n '' C) :
    forward (X := fun n ↦ (stage n).carrier) inclusion n m hnm y ∈
      projection (X := fun n ↦ (stage n).carrier) bonding m '' C := by
  induction m, hnm using Nat.le_induction with
  | base => simpa only [forward_self, ContinuousMap.id_apply] using hy
  | succ m hnm ih =>
    obtain ⟨z, hzC, hz⟩ := ih
    rw [forward_succ inclusion n m hnm]
    change inclusion m (forward inclusion n m hnm y) ∈ _
    rw [← hz, ← bonding_projection (X := fun n ↦ (stage n).carrier) bonding m z]
    apply DendriteTheory.ArcAttachment.base_projection_mem
      (attachmentPoint m) (hC.image _
        (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1)).continuous.continuousOn)
      ?_ (mem_image_of_mem _ hzC)
    change ¬(bonding m ''
      (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1) '' C)).Subsingleton
    rw [bonding_projection_image (X := fun n ↦ (stage n).carrier) bonding C m]
    exact not_subsingleton_projection_image_of_le (X := fun n ↦ (stage n).carrier) bonding hnm hCn

/-- A compact subcontinuum contains the retained copy of every nondegenerate projection. -/
theorem retained_mem_subcontinuum {C : Set Space} (hCc : IsCompact C) (hC : IsPreconnected C)
    {n : ℕ} (hCn : ¬(projection (X := fun n ↦ (stage n).carrier) bonding n '' C).Subsingleton)
    {y : (stage n).carrier}
    (hy : y ∈ projection (X := fun n ↦ (stage n).carrier) bonding n '' C) :
    retained n y ∈ C := by
  apply (mem_compact_iff_projections (X := fun n ↦ (stage n).carrier) bonding hCc _).mpr
  intro m
  rcases le_total n m with hnm | hmn
  · rw [show projection (X := fun n ↦ (stage n).carrier) bonding m (retained n y) =
        forward inclusion n m hnm y from
      projection_retainedStage (X := fun n ↦ (stage n).carrier)
        bonding inclusion bonding_inclusion n m hnm y]
    exact forward_mem_projection_image hC hCn m hnm hy
  · obtain ⟨z, hzC, hz⟩ := hy
    refine ⟨z, hzC, ?_⟩
    apply projection_eq_of_le (X := fun n ↦ (stage n).carrier) bonding hmn
    exact hz.trans (projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion n y).symm

/-- The countable set of all rational ports retained from all finite stages. -/
def retainedPorts : Set Space := ⋃ n, range (fun i ↦ retained n ((stage n).port i))

/-- The retained-port set is countable. -/
theorem countable_retainedPorts : retainedPorts.Countable :=
  countable_iUnion fun _ ↦ countable_range _

/-- Every nondegenerate subcontinuum contains a retained rational port. -/
theorem retainedPorts_meets_subcontinuum {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) : (C ∩ retainedPorts).Nonempty := by
  obtain ⟨n, hn⟩ := exists_not_subsingleton_projection_image
    (X := fun n ↦ (stage n).carrier) bonding hCn
  obtain ⟨y, hyC, i, hi⟩ := (stage n).port_meets_subcontinuum
    (hCc.image (projection (X := fun n ↦ (stage n).carrier) bonding n).continuous)
    (hC.image _ (projection (X := fun n ↦ (stage n).carrier) bonding n).continuous.continuousOn) hn
  exact ⟨retained n y, retained_mem_subcontinuum hCc hC hn hyC,
    mem_iUnion.mpr ⟨n, i, congrArg (retained n) hi⟩⟩

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Countably infinite branching on a continuumwise-dense set -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- Times at which an actual new interval is attached at the given limit point. -/
def centerTimes (c : Space) : Set ℕ := {n | armCenter n = c}

/-- A retained rational port is the center of infinitely many actual attachments. -/
theorem infinite_centerTimes (k i : ℕ) :
    (centerTimes (retained k ((stage k).port i))).Infinite := by
  apply infinite_of_not_bddAbove
  rintro ⟨N, hN⟩
  obtain ⟨n, hn, hc⟩ := armCenter_at_retained_port k i (N + 1)
  have hnN := hN hc
  omega

/-- An arm tip differs from the center at which that arm was attached. -/
theorem armTip_ne_center {c : Space} (n : centerTimes c) : armTip n.val ≠ c := by
  intro he
  have hn : armCenter n.val = c := n.property
  have hc := pointBoundary_armRegion n.val
  rw [hn] at hc
  exact hc.not_mem (Eq.mp (congrArg (fun x : Space ↦ x ∈ armRegion n.val) he)
    (armTip_mem_armRegion n.val))

/-- The component of a retained arm tip in the puncture at its common center. -/
def tipComponent (c : Space) (n : centerTimes c) : ConnectedComponents ({c}ᶜ : Set Space) :=
  ConnectedComponents.mk ⟨armTip n.val, armTip_ne_center n⟩

/-- Distinct arms at a common center give distinct components of its puncture. -/
theorem injective_tipComponent (c : Space) : Function.Injective (tipComponent c) := by
  intro m n he
  apply Subtype.ext
  by_contra hmn
  have hn : armCenter n.val = c := n.property
  have hcut := pointBoundary_armRegion n.val
  rw [hn] at hcut
  have hconn : (⟨armTip m.val, armTip_ne_center m⟩ : ({c}ᶜ : Set Space)) ∈
      connectedComponent (⟨armTip n.val, armTip_ne_center n⟩ : ({c}ᶜ : Set Space)) :=
    ConnectedComponents.coe_eq_coe'.mp he
  have hmN : armTip m.val ∈ armRegion n.val :=
    hcut.isClopen_puncture.connectedComponent_subset (armTip_mem_armRegion n.val) hconn
  have hdis : Disjoint (armRegion m.val) (armRegion n.val) := by
    rcases lt_or_gt_of_ne hmn with hlt | hlt
    · exact disjoint_armRegion_of_lt hlt (m.property.trans n.property.symm)
    · exact (disjoint_armRegion_of_lt hlt (n.property.trans m.property.symm)).symm
  exact disjoint_left.mp hdis (armTip_mem_armRegion m.val) hmN

/-- Removing a retained rational port leaves infinitely many connected components. -/
theorem infinite_components_at_port (k i : ℕ) :
    Infinite (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) := by
  let : Infinite (centerTimes (retained k ((stage k).port i))) :=
    infinite_coe_iff.mpr (infinite_centerTimes k i)
  exact Infinite.of_injective (tipComponent _) (injective_tipComponent _)

/-- Every puncture of the constructed dendrite has at most countably many components. -/
theorem countable_components (c : Space) : Countable (ConnectedComponents ({c}ᶜ : Set Space)) :=
  countable_puncture_components c

/-- Retained rational ports have countably infinitely many complementary components. -/
theorem countably_infinite_components_at_port (k i : ℕ) :
    Countable (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({retained k ((stage k).port i)}ᶜ : Set Space)) :=
  ⟨countable_components _, infinite_components_at_port k i⟩

/-- Every nondegenerate subcontinuum contains a point with countably infinite branching. -/
theorem subcontinuum_contains_infinite_order_point {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) :
    ∃ c ∈ C, Countable (ConnectedComponents ({c}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) := by
  obtain ⟨c, hc, hport⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
  obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hport
  exact ⟨_, hc, countably_infinite_components_at_port k i⟩

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## The exact branch set of the universal dendrite -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory SequentialInverseLimit

/-- Every point other than a retained port has at most two complementary components. -/
theorem nonport_atMostTwo {c : Space} (hc : c ∉ retainedPorts) :
    AtMostTwoPunctureComponents c := by
  apply atMostTwo_of_dense_union c (fun n ↦ range (retained n))
    (monotone_retainedStage_range (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion)
    (dense_retainedStage_union (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion)
  intro n
  by_cases hn : c ∈ range (retained n)
  · obtain ⟨q, rfl⟩ := hn
    have hq : q ∉ range (stage n).port := by
      rintro ⟨i, rfl⟩
      exact hc (mem_iUnion.mpr ⟨n, mem_range_self i⟩)
    exact (stage_nonport_atMostTwo n q hq).trace_image (retained n) (injective_retained n)
  · exact traceAtMostTwo_of_preconnected (isPreconnected_range (retained n).continuous) hn

/-- Retained ports are exactly the points with infinitely many complementary components. -/
theorem infinite_components_iff_retainedPort (c : Space) :
    Infinite (ConnectedComponents ({c}ᶜ : Set Space)) ↔ c ∈ retainedPorts := by
  constructor
  · intro hi
    by_contra hc
    exact hi.not_finite (nonport_atMostTwo hc).finite
  · intro hc
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hc
    exact infinite_components_at_port k i

/-- Retained ports are exactly the points with more than two complementary components. -/
theorem branch_iff_retainedPort (c : Space) :
    ¬AtMostTwoPunctureComponents c ↔ c ∈ retainedPorts := by
  constructor
  · intro hc
    by_contra hp
    exact hc (nonport_atMostTwo hp)
  · intro hp htwo
    exact ((infinite_components_iff_retainedPort c).mpr hp).not_finite htwo.finite

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Neighborhood order of universal-dendrite branch points -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- Every neighborhood contains one with finite boundary, at every point of the actual dendrite. -/
theorem finite_boundary_basis (c : Space) {U : Set Space} (hU : IsOpen U) (hc : c ∈ U) :
    ∃ V : Set Space, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ (frontier V).Finite := by
  let := metrizableSpaceMetric Space
  let : LocallyPathConnectedSpace Space := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace Space := Peano.injectivelyPathConnectedSpace
  exact exists_finite_boundary_neighborhood dendriteSpace.2.2.2.2 c hU hc

/-- Every branch point has unbounded finite neighborhood-boundary order. -/
theorem branch_unbounded_boundary_order (c : Space) (hc : ¬AtMostTwoPunctureComponents c)
    (n : ℕ) : ∃ U : Set Space, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set Space, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V) := by
  let : Infinite (ConnectedComponents ({c}ᶜ : Set Space)) :=
    (infinite_components_iff_retainedPort c).mpr ((branch_iff_retainedPort c).mp hc)
  exact infinite_components_unbounded_boundaries c n

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Universality of the scheduled dendrite -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open DendriteTheory

/-- The actual constructed dendrite contains an embedded copy of every dendrite. -/
theorem universal {X : Type*} [TopologicalSpace X] (hX : DendriteSpace X) :
    ∃ e : C(X, Space), IsClosedEmbedding e := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Space
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  let : LocallyPathConnectedSpace Space := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace Space := Peano.injectivelyPathConnectedSpace
  let a : X := Classical.choice inferInstance
  have hP : MeetsSubcontinua retainedPorts := by
    intro C hCc hC hCn
    obtain ⟨c, hc, hp⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
    exact ⟨c, hc, hp⟩
  have hbranch (c : Space) (hc : c ∈ retainedPorts) :
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) := by
    obtain ⟨k, i, rfl⟩ := mem_iUnion.mp hc
    exact infinite_components_at_port k i
  exact exists_embedding_into_branching_target hX.2.2.2.2 a (denseSeq X) retainedPorts
    dendriteSpace.2.2.2.2 hP countable_retainedPorts hbranch (denseRange_denseSeq X)
      ⟨retained 0 ((stage 0).port 0), mem_iUnion.mpr ⟨0, mem_range_self 0⟩⟩

end TopologyByExample.UniversalDendriteConstruction
end

/-! ## Property profile of the universal dendrite -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

/-- The actual universal dendrite has an actual closed plane realization. -/
theorem planar : ∃ e : C(Space, ℝ × ℝ), IsClosedEmbedding e :=
  dendriteSpace.exists_plane_embedding

/-- The constructed dendrite has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology Space := by
  let := metrizableSpaceMetric Space
  infer_instance

/-- Distinct points of the constructed dendrite are joined by an arc. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space
    := Peano.injectivelyPathConnectedSpace

/-- The constructed dendrite is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space
    := Peano.locallyInjectivelyPathConnectedSpace

/-- The constructed dendrite is infinite, since it contains the actual initial interval. -/
theorem infinite : Infinite Space := by
  let : Infinite (stage 0).carrier := by
    change Infinite unitInterval
    exact (Set.Icc_infinite (by norm_num : (0 : ℝ) < 1)).to_subtype
  exact Infinite.of_injective (retained 0) (injective_retained 0)

/-- A nondegenerate compact metrizable continuum is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

/-- Every nondegenerate subcontinuum contains an actual branch point. -/
theorem subcontinuum_contains_branch {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) :
    ∃ c ∈ C, ¬DendriteTheory.AtMostTwoPunctureComponents c := by
  obtain ⟨c, hc, hp⟩ := retainedPorts_meets_subcontinuum hCc hC hCn
  exact ⟨c, hc, (branch_iff_retainedPort c).mpr hp⟩

/-- The actual carrier is a nondegenerate dendrite. -/
theorem nondegenerate_dendrite : DendriteSpace Space ∧ Nontrivial Space :=
  ⟨dendriteSpace, inferInstance⟩

/-- The branch set is exactly the countable retained-port set, with infinite component counts. -/
theorem branch_characterization :
    (∀ c : Space, ¬DendriteTheory.AtMostTwoPunctureComponents c ↔ c ∈ retainedPorts) ∧
    retainedPorts.Countable ∧
    ∀ c ∈ retainedPorts, Countable (ConnectedComponents ({c}ᶜ : Set Space)) ∧
      Infinite (ConnectedComponents ({c}ᶜ : Set Space)) :=
  ⟨branch_iff_retainedPort, countable_retainedPorts, fun c hc ↦
    ⟨countable_components c, (infinite_components_iff_retainedPort c).mpr hc⟩⟩

/-- Each branch point has a finite-boundary neighborhood basis but no uniform finite bound. -/
theorem branch_neighborhood_order (c : Space) (hc : ¬DendriteTheory.AtMostTwoPunctureComponents c) :
    (∀ U : Set Space, IsOpen U → c ∈ U →
      ∃ V : Set Space, IsOpen V ∧ c ∈ V ∧ V ⊆ U ∧ (frontier V).Finite) ∧
    (∀ n : ℕ, ∃ U : Set Space, IsOpen U ∧ c ∈ U ∧
      ∀ V : Set Space, IsOpen V → c ∈ V → V ⊆ U → Nonempty (Fin (n + 1) ↪ frontier V)) :=
  ⟨fun _ hU hcU ↦ finite_boundary_basis c hU hcU, branch_unbounded_boundary_order c hc⟩

end TopologyByExample.UniversalDendriteConstruction
end

end

end _Consolidated_006
