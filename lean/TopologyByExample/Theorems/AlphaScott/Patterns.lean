/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Membership in countably many closed sets

If every discrete subspace is finite, every family of membership patterns
in countably many closed sets has a countable coinitial subfamily. Otherwise
one can repeatedly split a family on two coordinates, obtaining an infinite
discrete subspace. In a C-space the closures of the individual points of a
countable set give the required neighbourhood traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample

variable {X I : Type*}

namespace ClosedPatterns

/-- A family `A` has a countable set of representatives whose traces are coinitial. -/
@[expose] def Coinitial (T : X → Set I) (A : Set X) : Prop :=
  ∃ B ⊆ A, B.Countable ∧ ∀ p ∈ A, ∃ q ∈ B, T q ⊆ T p

variable {T : X → Set I} {A : Set X} [Countable I]

/-- In a chain it suffices to witness the omission of each coordinate. -/
theorem of_chain (h : ∀ p ∈ A, ∀ q ∈ A, T p ⊆ T q ∨ T q ⊆ T p) : Coinitial T A := by
  by_cases hm : ∃ p ∈ A, ∀ q ∈ A, T p ⊆ T q
  · obtain ⟨p, hp, ht⟩ := hm
    exact ⟨{p}, singleton_subset_iff.mpr hp, countable_singleton _,
      fun q hq ↦ ⟨p, rfl, ht q hq⟩⟩
  let D := {i | ∃ q ∈ A, i ∉ T q}
  choose q hq hn using fun i : D ↦ i.property
  refine ⟨range q, range_subset_iff.mpr hq, countable_range _, fun p hp ↦ ?_⟩
  have hh : ¬∀ r ∈ A, T p ⊆ T r := fun hh ↦ hm ⟨p, hp, hh⟩
  push Not at hh
  obtain ⟨r, hr, hpr⟩ := hh
  obtain ⟨i, hi, hi'⟩ := not_subset.mp hpr
  let j : D := ⟨i, r, hr, hi'⟩
  exact ⟨q j, mem_range_self j, (h _ (hq j) _ hp).resolve_right fun e ↦ hn j (e hi)⟩

/-- The members of a family whose traces contain `i` and omit `j`. -/
def side (T : X → Set I) (A : Set X) (i j : I) : Set X :=
  {p ∈ A | i ∈ T p ∧ j ∉ T p}

/-- If no countable family suffices, two opposite patterns each retain the obstruction. -/
theorem split (h : ¬Coinitial T A) :
    ∃ i j : I, ¬Coinitial T (side T A i j) ∧ ¬Coinitial T (side T A j i) := by
  by_contra hn
  have ex (i j : I) : ∃ B ⊆ A, B.Countable ∧ (Coinitial T (side T A i j) →
      ∀ p ∈ side T A i j, ∃ q ∈ B, T q ⊆ T p) := by
    by_cases hc : Coinitial T (side T A i j)
    · obtain ⟨B, hb, hB, ht⟩ := hc
      exact ⟨B, fun _ hq ↦ (hb hq).1, hB, fun _ ↦ ht⟩
    exact ⟨∅, empty_subset _, countable_empty, fun e ↦ (hc e).elim⟩
  choose B hb hc ht using ex
  let U := ⋃ i, ⋃ j, B i j
  let R := {p ∈ A | ¬∃ q ∈ U, T q ⊆ T p}
  have hr (p) (hp : p ∈ R) (i j : I) (hi : i ∈ T p) (hj : j ∉ T p) :
      ¬Coinitial T (side T A i j) := by
    intro he
    obtain ⟨r, hr, hr'⟩ := ht i j he p ⟨hp.1, hi, hj⟩
    exact hp.2 ⟨r, mem_iUnion₂.mpr ⟨i, j, hr⟩, hr'⟩
  have hlin : ∀ p ∈ R, ∀ q ∈ R, T p ⊆ T q ∨ T q ⊆ T p := by
    intro p hp q hq
    by_contra! he
    obtain ⟨i, hi, hi'⟩ := not_subset.mp he.1
    obtain ⟨j, hj, hj'⟩ := not_subset.mp he.2
    exact hn ⟨i, j, hr p hp i j hi hj', hr q hq j i hj hi'⟩
  obtain ⟨W, hw, hwc, hwt⟩ := of_chain hlin
  have huc : U.Countable := countable_iUnion fun i ↦ countable_iUnion (hc i)
  apply h
  refine ⟨U ∪ W, union_subset (iUnion_subset fun i ↦ iUnion_subset (hb i))
    (fun _ hp ↦ (hw hp).1), huc.union hwc, fun p hp ↦ ?_⟩
  by_cases he : ∃ q ∈ U, T q ⊆ T p
  · obtain ⟨q, hq, hq'⟩ := he
    exact ⟨q, Or.inl hq, hq'⟩
  obtain ⟨q, hq, hq'⟩ := hwt p ⟨hp, he⟩
  exact ⟨q, Or.inr hq, hq'⟩

/-- Successive splits put each new point on the opposite side of all earlier choices. -/
theorem separate (h : ¬Coinitial T A) :
    ∃ (p : ℕ → X) (d e : ℕ → I), (∀ n, p n ∈ A ∧ d n ∈ T (p n) ∧ e n ∉ T (p n)) ∧
      ∀ n m, n < m → e n ∈ T (p m) ∧ d n ∉ T (p m) := by
  let L := {B : Set X // ¬Coinitial T B}
  have ex (b : L) : ∃ (c : L) (p : X) (i j : I), c.val ⊆ b.val ∧
      p ∈ side T b.val i j ∧ c.val ⊆ side T b.val j i := by
    obtain ⟨i, j, hi, hj⟩ := split b.property
    obtain ⟨p, hp⟩ : (side T b.val i j).Nonempty := by
      by_contra hn
      exact hi ⟨∅, empty_subset _, countable_empty, fun q hq ↦ (hn ⟨q, hq⟩).elim⟩
    exact ⟨⟨_, hj⟩, p, i, j, fun _ hq ↦ hq.1, hp, Subset.rfl⟩
  choose step point left right hs hm ht using ex
  let b : ℕ → L := Nat.rec ⟨A, h⟩ fun _ ↦ step
  have ha : Antitone fun n ↦ (b n).val := antitone_nat_of_succ_le fun n ↦ hs (b n)
  refine ⟨point ∘ b, left ∘ b, right ∘ b, fun n ↦ ?_, fun n m hnm ↦ ?_⟩
  · exact ⟨ha (Nat.zero_le n) (hm (b n)).1, (hm (b n)).2⟩
  exact (ht (b n) (ha (show n + 1 ≤ m from hnm) (hm (b m)).1)).2

variable [TopologicalSpace X]

/-- In the absence of an infinite discrete subspace, the sets of indices of closed
sets containing points of an arbitrary family have a countable coinitial subfamily. -/
theorem of_closed (hd : ∀ S : Set X, IsDiscrete S → S.Finite)
    (hc : ∀ i, IsClosed {p | i ∈ T p}) (A : Set X) : Coinitial T A := by
  by_contra hn
  obtain ⟨p, d, e, hp, ht⟩ := separate hn
  have ne (n m : ℕ) (hnm : n < m) : p n ≠ p m := by
    intro he
    exact (ht n m hnm).2 (he ▸ (hp n).2.1)
  have hi : Injective p := by
    intro n m he
    exact le_antisymm (le_of_not_gt fun hg ↦ ne m n hg he.symm)
      (le_of_not_gt fun hg ↦ ne n m hg he)
  apply infinite_range_of_injective hi
  apply hd
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  let F := {q | e n ∈ T q} ∪ ⋃ i ∈ Iio n, {q | d i ∈ T q}
  have hf : IsClosed F :=
    (hc _).union ((finite_Iio n).isClosed_biUnion fun i _ ↦ hc _)
  have hout : p n ∉ F := by
    rintro (h | h)
    · exact (hp n).2.2 h
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp h
    exact (ht i n hi).2 hi'
  refine ⟨Fᶜ, hf.isOpen_compl, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨hout, mem_range_self n⟩)⟩
  rintro _ ⟨hh, m, rfl⟩
  rcases lt_trichotomy m n with h | rfl | h
  · exact (hh (Or.inr (mem_iUnion₂.mpr ⟨m, h, (hp m).2.1⟩))).elim
  · rfl
  exact (hh (Or.inl (ht n m h).1)).elim

end ClosedPatterns

variable [TopologicalSpace X]

/-- Coinitiality for the traces of principal upper neighbourhoods gives
a countable base of neighbourhoods on the trace. -/
theorem CSpace.countable_traces_of_coinitial [CSpace X]
    (x : X) (D : Set X) (h : ClosedPatterns.Coinitial
      (fun p : X ↦ {i : D | SpecLE p i.val}) {p | saturation {p} ∈ 𝓝 x}) :
    (𝓝[D] x).IsCountablyGenerated := by
  let T (p : X) := {i : D | SpecLE p i.val}
  obtain ⟨B, hb, hc, ht⟩ := h
  have : Countable B := hc.to_subtype
  have hbasis : (𝓝[D] x).HasBasis (fun _ : B ↦ True) (fun q ↦ saturation {q.val} ∩ D) := by
    refine ⟨fun {U} ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hw, he⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨p, hp, hpx⟩ := CSpace.exists_mem_interior_saturation V ho x hx
      obtain ⟨q, hq, hqt⟩ := ht p (mem_interior_iff_mem_nhds.mp hpx)
      refine ⟨⟨q, hq⟩, trivial, fun y hy ↦ he ⟨hv ?_, hy.2⟩⟩
      have hqy : SpecLE q y := by
        have hm : y ∈ saturation {q} := hy.1
        rw [saturation_singleton_eq] at hm
        exact hm
      exact specLE_iff_forall_isOpen.mp (hqt (show (⟨y, hy.2⟩ : D) ∈ T q from hqy)) _ ho hp
    rintro ⟨q, -, hq⟩
    exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, hb q.property, hq⟩
  exact hbasis.isCountablyGenerated

/-- In a C-space with only finite discrete subspaces, the neighbourhoods
of any point have a countable base of traces on each countable set. -/
theorem CSpace.countable_traces [CSpace X] (hd : ∀ S : Set X, IsDiscrete S → S.Finite)
    (x : X) (D : Set X) (hD : D.Countable) : (𝓝[D] x).IsCountablyGenerated := by
  have : Countable D := hD.to_subtype
  apply CSpace.countable_traces_of_coinitial
  exact ClosedPatterns.of_closed hd (fun i ↦ isClosed_closure (s := {i.val})) _

end TopologyByExample
