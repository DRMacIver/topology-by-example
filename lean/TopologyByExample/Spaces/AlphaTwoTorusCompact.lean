/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTorusExamples
public import TopologyByExample.Theorems.CountableCompactSubsets
import TopologyByExample.Theorems.Compactness
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Data.Finsupp.Encodable
import all TopologyByExample.Theorems.AlphaTwoTorusTests

/-!
# Compact subsets of the circle matrix extensions

For a countable input every countable set has countable
closure. It follows that compact subsets are sequentially compact.
Since convergent sequences eventually lie in one fibre, a compact
subset meets only finitely many fibres and is itself countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter Finsupp Cardinal

namespace TopologyByExample.Alpha.Torus.Input

variable (b : Input)

private theorem exists_pair (p : b.Carrier) :
    ∃ q : b.S × Vector, b.a.copy b.S q.2 q.1 = p := by
  obtain ⟨g, hg, w, hw⟩ := p.property
  exact ⟨(⟨g, hg⟩, w), Subtype.ext hw⟩

private def pair (p : b.Carrier) := (b.exists_pair p).choose

private theorem pair_spec (p : b.Carrier) :
    b.a.copy b.S (b.pair p).2 (b.pair p).1 = p := (b.exists_pair p).choose_spec

private def coeff (p : b.Carrier) := (b.pair p).2

private theorem snd (p : b.Carrier) : (b.a.combine (b.coeff p)).2 = p.val.2 := by
  have h := congrArg (fun z : b.Carrier ↦ z.val.2) (b.pair_spec p)
  exact (zero_add _).symm.trans h

open Classical in
private theorem read_single (p : b.Carrier) {i j : I} {t : T}
    (he : EqOn (b.a.row j).2 (Pi.single i t) (b.coeff p).support) :
    p.val.2 j = b.coeff p i • t := by
  rw [← b.snd p, b.a.column, value,
    ← linearCombination_single_index (R := ℤ) (α := I) (M := T) t i (b.coeff p)]
  simp only [linearCombination_apply, Finsupp.sum]
  exact Finset.sum_congr rfl fun k hk ↦ congrArg (b.coeff p k • ·) (he hk)

private theorem support {D : Set b.Carrier} (hd : D.Countable)
    {p : b.Carrier} (hp : p ∈ closure D) :
    ↑(b.coeff p).support ⊆ ⋃ u : D, ((b.coeff u.val).support : Set I) := by
  classical
  have := hd.to_subtype
  let J := ⋃ u : D, ((b.coeff u.val).support : Set I)
  have hc : J.Countable := countable_iUnion fun _ ↦ Finset.countable_toSet _
  intro i hi
  by_contra h
  have hz : single i (b.coeff p i) = 0 := by
    apply detect
    intro x
    obtain ⟨_, ⟨j, rfl⟩, -, he⟩ := b.a.full _
      (hc.union (b.coeff p).support.countable_toSet) (0, Pi.single i (x i))
    have hzero : p.val.2 j = 0 := by
      have ho : IsClosed {q : b.Carrier | q.val.2 j = 0} :=
        isClosed_eq ((continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal))
          continuous_const
      refine closure_minimal (fun q hq ↦ ?_) ho hp
      let u : D := ⟨q, hq⟩
      change q.val.2 j = 0
      rw [b.read_single q (i := i) (t := x i) (fun _ hk ↦
        he (.inl (mem_iUnion.mpr ⟨u, hk⟩)))]
      have hiq : i ∉ (b.coeff q).support := fun e ↦ h (mem_iUnion.mpr ⟨u, e⟩)
      rw [notMem_support_iff.mp hiq, zero_smul]
    rw [value, linearCombination_single, ← b.read_single p (i := i) (t := x i)
      (fun _ hk ↦ he (.inr hk)), hzero, norm_zero]
    norm_num
  exact mem_support_iff.mp hi (single_eq_zero.mp hz)

private theorem countable_of_coeff (hc : Countable b.S) {D : Set b.Carrier}
    (h : (b.coeff '' D).Countable) : D.Countable := by
  apply (h.biUnion fun w _ ↦ countable_range (b.a.copy b.S w)).mono
  exact fun p hp ↦ mem_biUnion (mem_image_of_mem b.coeff hp) ⟨_, b.pair_spec p⟩

/-- Countable sets have countable closure when the input is countable. -/
theorem countable_closure (hc : Countable b.S) (D : Set b.Carrier) (hd : D.Countable) :
    (closure D).Countable := by
  have := hd.to_subtype
  let J := ⋃ u : D, ((b.coeff u.val).support : Set I)
  have hj : J.Countable := countable_iUnion fun _ ↦ Finset.countable_toSet _
  have := hj.to_subtype
  let e : J ↪ I := Embedding.subtype _
  apply b.countable_of_coeff hc
  apply (countable_range (embDomain e : (J →₀ ℤ) → Vector)).mono
  rintro _ ⟨p, hp, rfl⟩
  exact (mem_range_embDomain_iff _ _).mpr fun i hi ↦ ⟨⟨i, b.support hd hp hi⟩, rfl⟩

/-- For countable inputs a compact set meets only finitely many fibres. -/
theorem compact_sets_countable (hc : Countable b.S) : CompactSetsCountable b.Carrier := by
  intro C hC
  apply b.countable_of_coeff hc
  suffices (b.coeff '' C).Finite from this.countable
  by_contra h
  let f := Set.Infinite.natEmbedding _ h
  choose u hu he using fun n ↦ (f n).property
  let A := closure (range u)
  have ha : IsCompact A :=
    hC.of_isClosed_subset isClosed_closure (closure_minimal (range_subset_iff.mpr hu) hC.isClosed)
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha
  have : Countable A := (b.countable_closure hc _ (countable_range u)).to_subtype
  have := seqCompactSpace_of_compactSpace_of_countable (X := A)
  let v (n : ℕ) : A := ⟨u n, subset_closure (mem_range_self _)⟩
  obtain ⟨p, φ, hm, ht⟩ := SeqCompactSpace.tendsto_subseq v
  have hl : Tendsto (fun n ↦ (b.a.combine (b.coeff (u (φ n)))).2) atTop
      (𝓝 (b.a.combine (b.coeff p.val)).2) := by
    simp only [b.snd]
    exact ((continuous_snd.comp
      (continuous_subtypeVal.comp continuous_subtypeVal)).tendsto _).comp ht
  have hd : Tendsto (fun n ↦ (b.a.combine (b.coeff (u (φ n)) - b.coeff p.val)).2) atTop
      (𝓝 0) := by
    simpa only [map_sub, Prod.snd_sub, sub_self] using hl.sub
      (tendsto_const_nhds (x := (b.a.combine (b.coeff p.val)).2))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (b.a.eventually_zero _ hd)
  have hh (n) (hn : N ≤ n) : (f (φ n)).val = b.coeff p.val :=
    (he _).symm.trans (sub_eq_zero.mp (hN n hn))
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hm.injective (f.injective
    (Subtype.ext ((hh N le_rfl).trans (hh _ (Nat.le_succ N)).symm))))

/-- For countable inputs the cardinality is at most continuum. -/
theorem small (hc : Countable b.S) : #b.Carrier ≤ 𝔠 := by
  have hi : Injective b.pair := by
    intro x y h
    exact (b.pair_spec x).symm.trans (by rw [h]; exact b.pair_spec y)
  apply (mk_le_of_injective hi).trans
  rw [mk_prod, Vector, mk_finsupp_of_infinite, card, mk_int, max_eq_left aleph0_le_continuum]
  simp only [lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans_eq
    continuum_mul_self

end TopologyByExample.Alpha.Torus.Input
