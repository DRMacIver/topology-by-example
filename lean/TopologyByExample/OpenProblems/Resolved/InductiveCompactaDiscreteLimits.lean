/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InductiveCompactaIncomparablePoints

/-!
# Limits of discrete sequences along incomparable ultrafilters

For a free ultrafilter `p` on the natural numbers let `B p` be the set of the limits along `p` of
the sequences in `βℕ` whose terms have pairwise disjoint clopen neighbourhoods. If `p` is a weak
P-point and `p` is not an image of `q`, then a sequence of points different from a point of `B p`
does not converge to this point along `q`. In particular `B p` and `B q` are disjoint for free
`q`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IncomparablePoints

/-- The limits along `p` of sequences with pairwise disjoint clopen neighbourhoods. -/
@[expose] def discreteLimits (p : Ultrafilter ℕ) : Set (Ultrafilter ℕ) :=
  {x | ∃ (s : ℕ → Ultrafilter ℕ) (O : ℕ → Set ℕ), Tendsto s p (𝓝 x) ∧ (∀ n, O n ∈ s n) ∧
    Pairwise fun m n ↦ Disjoint (O m) (O n)}

/-- Membership in a limit along an ultrafilter. -/
theorem mem_iff_of_tendsto {q x : Ultrafilter ℕ} {t : ℕ → Ultrafilter ℕ}
    (ht : Tendsto t q (𝓝 x)) (Z : Set ℕ) : Z ∈ x ↔ {m | Z ∈ t m} ∈ q := by
  have key {Z : Set ℕ} (hZ : Z ∈ x) : {m | Z ∈ t m} ∈ q :=
    ht ((ultrafilter_isOpen_basic Z).mem_nhds hZ)
  refine ⟨key, fun h ↦ by_contra fun hZ ↦ ?_⟩
  have h1 := key (Ultrafilter.compl_mem_iff_notMem.2 hZ)
  obtain ⟨m, hm, hm'⟩ := q.nonempty_of_mem (inter_mem h h1)
  exact Ultrafilter.compl_mem_iff_notMem.1 hm' hm

theorem notMem_of_disjoint {y : Ultrafilter ℕ} {S T : Set ℕ} (hS : S ∈ y) (h : Disjoint S T) :
    T ∉ y := fun hT ↦ y.empty_notMem (h.inter_eq ▸ inter_mem hS hT)

/-- A point of `discreteLimits p` is not a limit of other points along `q` if `p` is a weak P-point
which is not an image of `q`. -/
theorem not_eventually_ne {p q : Ultrafilter ℕ} (hp : WeakP p) (hpq : ∀ f : ℕ → ℕ, q.map f ≠ p)
    {x : Ultrafilter ℕ} (hx : x ∈ discreteLimits p) {t : ℕ → Ultrafilter ℕ}
    (ht : Tendsto t q (𝓝 x)) : ¬ ∀ᶠ m in (q : Filter ℕ), t m ≠ x := by
  classical
  intro hne
  obtain ⟨s, O, hs, hO, hdis⟩ := hx
  have hxp := mem_iff_of_tendsto hs
  have hxq := mem_iff_of_tendsto ht
  -- unions of the neighbourhoods
  have hV {N : Set ℕ} (hN : N ∈ p) : {m | ⋃ n ∈ N, O n ∈ t m} ∈ q := by
    rw [← hxq, hxp]
    exact mem_of_superset hN fun n hn ↦ mem_of_superset (hO n) (subset_biUnion_of_mem hn)
  by_cases ha : {m | ∃ n, O n ∈ t m} ∈ q
  · -- the sequence `t` picks terms of the sequence `s`
    let f (m : ℕ) : ℕ := if h : ∃ n, O n ∈ t m then h.choose else 0
    refine hpq f (Ultrafilter.eq_of_le fun N hN ↦ ?_)
    refine mem_map.2 (mem_of_superset (inter_mem ha (hV hN)) ?_)
    rintro m ⟨hm, hmN⟩
    have h1 : O (f m) ∈ t m := by
      have h2 : f m = hm.choose := dite_eq_left hm
      rw [h2]
      exact hm.choose_spec
    by_contra h2
    refine notMem_of_disjoint h1 (disjoint_iUnion₂_right.2 fun n hn ↦ hdis ?_) hmN
    rintro rfl
    exact h2 hn
  have ha' : {m | ∀ n, O n ∉ t m} ∈ q := by
    convert Ultrafilter.compl_mem_iff_notMem.2 ha using 1
    ext m
    simp
  -- almost all terms of `t` are in the closure of the sequence `s`
  have hcl : {m | ∀ Z ∈ t m, ∃ n, Z ∈ s n} ∈ q := by
    have h1 (m : ℕ) : ∃ Z ∈ t m, (∃ Z ∈ t m, ∀ n, Z ∉ s n) → ∀ n, Z ∉ s n := by
      by_cases h : ∃ Z ∈ t m, ∀ n, Z ∉ s n
      · obtain ⟨Z, hZ, h2⟩ := h
        exact ⟨Z, hZ, fun _ ↦ h2⟩
      · exact ⟨univ, univ_mem, fun h' ↦ (h h').elim⟩
    choose Z hZ hZs using h1
    let Y (m : ℕ) : Set ℕ := if ∀ n, Z m ∉ s n then Z m else ∅
    have hYs (m n : ℕ) : Y m ∉ s n := by
      by_cases h : ∀ n, Z m ∉ s n
      · simp [Y, h]
      · simp [Y, h]
    let W : Set ℕ := ⋃ n, (O n ∩ ⋂ k ∈ Finset.range (n + 1), (Y k)ᶜ)
    have hW : W ∈ x := by
      rw [hxp]
      refine mem_of_superset univ_mem fun n _ ↦ ?_
      have h2 : O n ∩ ⋂ k ∈ Finset.range (n + 1), (Y k)ᶜ ∈ (s n : Filter ℕ) :=
        inter_mem (hO n) ((biInter_finset_mem _).2 fun k _ ↦
          Ultrafilter.compl_mem_iff_notMem.2 (hYs k n))
      exact mem_of_superset h2
        (subset_iUnion (fun n ↦ O n ∩ ⋂ k ∈ Finset.range (n + 1), (Y k)ᶜ) n)
    refine mem_of_superset (inter_mem ha' ((hxq W).1 hW)) ?_
    rintro m ⟨hm, hmW⟩
    by_contra hcon'
    have hcon : ∃ Z ∈ t m, ∀ n, Z ∉ s n := by simpa using hcon'
    have h1 : Y m = Z m := ite_eq_left (hZs m hcon)
    have h2 : W ∩ Z m ⊆ ⋃ n ∈ Finset.range m, O n := by
      rintro a ⟨haW, haZ⟩
      obtain ⟨n, han, hak⟩ := mem_iUnion.1 haW
      refine mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (by_contra fun hnm ↦ ?_), han⟩
      exact mem_iInter₂.1 hak m (Finset.mem_range.2 (by omega)) (h1 ▸ haZ)
    obtain ⟨n, -, hn⟩ := (Ultrafilter.finite_biUnion_mem_iff
      (Finset.finite_toSet (Finset.range m))).1 (mem_of_superset (inter_mem hmW (hZ m)) h2)
    exact hm n hn
  -- pull back along the sequence `s`
  let g (a : ℕ) : ℕ := if h : ∃ n, a ∈ O n then h.choose else 0
  have hg {a n : ℕ} (ha : a ∈ O n) : g a = n := by
    have h : ∃ n, a ∈ O n := ⟨n, ha⟩
    have h1 : g a = h.choose := dite_eq_left h
    rw [h1]
    by_contra h2
    exact (disjoint_left.1 (hdis h2) h.choose_spec) ha
  have hU : {m | ⋃ n ∈ (univ : Set ℕ), O n ∈ t m} ∈ q := hV univ_mem
  have hgood := inter_mem (inter_mem (inter_mem ha' hcl) hU) hne
  have hr {m : ℕ} (hm : m ∈ ({m | ∀ n, O n ∉ t m} ∩ {m | ∀ Z ∈ t m, ∃ n, Z ∈ s n} ∩
      {m | ⋃ n ∈ (univ : Set ℕ), O n ∈ t m}) ∩ {m | t m ≠ x}) :
      ((t m).map g : Filter ℕ) ≤ cofinite ∧ (t m).map g ≠ p := by
    obtain ⟨⟨⟨hm1, hm2⟩, hm3⟩, hm4⟩ := hm
    constructor
    · refine (Ultrafilter.le_cofinite_or_eq_pure _).resolve_right ?_
      rintro ⟨n, hn⟩
      have h1 : {n} ∈ (t m).map g := hn ▸ Ultrafilter.mem_pure.2 rfl
      refine hm1 n (mem_of_superset (inter_mem (Ultrafilter.mem_map.1 h1) hm3) ?_)
      rintro a ⟨ha, haU⟩
      obtain ⟨k, -, hk⟩ := mem_iUnion₂.1 haU
      have h2 : g a = n := ha
      rwa [← h2, hg hk]
    · intro h
      refine hm4 (Ultrafilter.eq_of_le fun Z hZ ↦ by_contra fun hZt ↦ ?_)
      have h1 : g ⁻¹' {n | Z ∈ s n} ∈ t m := by
        rw [← Ultrafilter.mem_map, h, ← hxp]
        exact hZ
      obtain ⟨n, hn⟩ := hm2 _ (inter_mem h1 (Ultrafilter.compl_mem_iff_notMem.2 hZt))
      obtain ⟨a, ⟨ha, -⟩, haO⟩ := (s n).nonempty_of_mem (inter_mem hn (hO n))
      rw [mem_preimage, hg haO] at ha
      exact notMem_of_disjoint ha disjoint_compl_right (mem_of_superset hn inter_subset_right)
  obtain ⟨m₀, hm₀⟩ := q.nonempty_of_mem hgood
  let h (m : ℕ) : Ultrafilter ℕ := if m ∈ ({m | ∀ n, O n ∉ t m} ∩ {m | ∀ Z ∈ t m, ∃ n, Z ∈ s n} ∩
      {m | ⋃ n ∈ (univ : Set ℕ), O n ∈ t m}) ∩ {m | t m ≠ x} then (t m).map g else (t m₀).map g
  obtain ⟨S, hS, hSh⟩ := hp h fun m ↦ by
    by_cases hm : m ∈ ({m | ∀ n, O n ∉ t m} ∩ {m | ∀ Z ∈ t m, ∃ n, Z ∈ s n} ∩
      {m | ⋃ n ∈ (univ : Set ℕ), O n ∈ t m}) ∩ {m | t m ≠ x}
    · have h1 : h m = (t m).map g := ite_eq_left hm
      rw [h1]
      exact hr hm
    · have h1 : h m = (t m₀).map g := ite_eq_right hm
      rw [h1]
      exact hr hm₀
  obtain ⟨m, hm, hmV⟩ := q.nonempty_of_mem (inter_mem hgood (hV hS))
  refine hSh m ?_
  have h1 : h m = (t m).map g := ite_eq_left hm
  rw [h1]
  refine Ultrafilter.mem_map.2 (mem_of_superset hmV fun a ha ↦ ?_)
  obtain ⟨n, hn, han⟩ := mem_iUnion₂.1 ha
  rwa [mem_preimage, hg han]

/-- The points of the sets of limits are not principal. -/
theorem pure_notMem_discreteLimits {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite) (a : ℕ) :
    pure a ∉ discreteLimits p := by
  rintro ⟨s, O, hs, hO, hdis⟩
  have h1 := (mem_iff_of_tendsto hs {a}).1 (Ultrafilter.mem_pure.2 rfl)
  have h2 : {n | {a} ∈ s n}.Subsingleton := by
    intro m hm n hn
    by_contra hmn
    have key {k : ℕ} (hk : {a} ∈ s k) : a ∈ O k := by
      obtain ⟨b, hb, hbO⟩ := (s k).nonempty_of_mem (inter_mem hk (hO k))
      exact mem_singleton_iff.1 hb ▸ hbO
    exact disjoint_left.1 (hdis hmn) (key hm) (key hn)
  exact Ultrafilter.compl_mem_iff_notMem.1 (hp h2.finite.compl_mem_cofinite) h1

/-- The sets of limits along two incomparable weak P-points are disjoint. -/
theorem disjoint_discreteLimits {p q : Ultrafilter ℕ} (hp : WeakP p)
    (hq : (q : Filter ℕ) ≤ cofinite) (hpq : ∀ f : ℕ → ℕ, q.map f ≠ p) :
    Disjoint (discreteLimits p) (discreteLimits q) := by
  refine disjoint_left.2 fun x hx hx' ↦ ?_
  obtain ⟨t, O, ht, hO, hdis⟩ := hx'
  refine not_eventually_ne hp hpq hx ht (hq ?_)
  have h1 : {m | t m = x}.Subsingleton := by
    intro m hm n hn
    by_contra hmn
    have h2 : O m ∈ x := (show t m = x from hm) ▸ hO m
    have h3 : O n ∈ x := (show t n = x from hn) ▸ hO n
    exact notMem_of_disjoint h2 (hdis hmn) h3
  exact h1.finite.compl_mem_cofinite

end TopologyByExample.OpenProblems.Resolved.IncomparablePoints

end
