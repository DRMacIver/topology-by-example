/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# From point-discrete layers to a σ-compact-finite cs-network

On a compact set all but finitely many members of a point-discrete
family meet it within some fixed finite subset. We trim the members at
points of infinite incidence. At each such point admitting a convergent
sequence of infinite range, keep the point in a member only when that
member captures infinitely many values of a chosen sequence. Interleaving
this witness with an arbitrary sequence verifies the cs-network property.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Function Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.TrimCs

open SpmAndArxivSurveys

variable {X : Type} [TopologicalSpace X] {P : Set (Set X)}

omit [TopologicalSpace X] in
private theorem choice (P : Set (Set X)) :
    ∃ f : ↥(P \ {∅}) → X, ∀ A, f A ∈ A.val :=
  Classical.axiomOfChoice fun A ↦ ne_empty_iff_nonempty.mp A.property.2

/-- A point belonging to a member of a point-discrete family is closed. -/
private theorem closed_singleton (hp : IsPointDiscreteFamily P) {A : Set X} (ha : A ∈ P)
    {x : X} (hx : x ∈ A) : IsClosed ({x} : Set X) := by
  classical
  obtain ⟨f, hf⟩ := choice P
  let i : ↥(P \ {∅}) := ⟨A, ha, ne_empty_iff_nonempty.mpr ⟨x, hx⟩⟩
  let g := fun j ↦ if j = i then x else f j
  obtain ⟨hc, hd⟩ := hp g (by
    intro j
    by_cases h : j = i
    · subst j
      simpa [g, i] using hx
    · simpa [g, h] using hf j)
  exact isClosed_of_subset_discrete_closed (t := range g)
    (singleton_subset_iff.mpr ⟨i, by simp [g]⟩) hd hc

/-- Every compact set meets the members of a point-discrete family along
finitely many points apart from finitely many exceptional members. -/
public theorem finite_intersections (hp : IsPointDiscreteFamily P) {K : Set X}
    (hk : IsCompact K) :
    ∃ (F : Set (Set X)) (E : Set X), F.Finite ∧ E.Finite ∧
      ∀ A ∈ P, A ∉ F → A ∩ K ⊆ E := by
  classical
  by_contra hn
  obtain ⟨s, hs, hne⟩ := exists_seq_of_forall_finset_exists
    (fun a : Set X × X ↦ a.1 ∈ P ∧ a.2 ∈ a.1 ∩ K)
    (fun a b ↦ a.1 ≠ b.1 ∧ a.2 ≠ b.2) (by
      intro T _
      have h : ¬∀ A ∈ P, A ∉ Prod.fst '' (T : Set (Set X × X)) →
          A ∩ K ⊆ Prod.snd '' (T : Set (Set X × X)) :=
        fun h ↦ hn ⟨_, _, T.finite_toSet.image _, T.finite_toSet.image _, h⟩
      push Not at h
      obtain ⟨A, ha, hA, h⟩ := h
      obtain ⟨x, hx, hX⟩ := not_subset.mp h
      exact ⟨(A, x), ⟨ha, hx⟩, fun a ht ↦
        ⟨fun he ↦ hA ⟨a, ht, he⟩, fun he ↦ hX ⟨a, ht, he⟩⟩⟩)
  let a : ℕ → ↥(P \ {∅}) := fun n ↦
    ⟨(s n).1, (hs n).1, ne_empty_iff_nonempty.mpr ⟨_, (hs n).2.1⟩⟩
  have hi : Injective a := by
    intro n m h
    rcases lt_trichotomy n m with hnm | e | hmn
    · exact ((hne n m hnm).1 (congrArg Subtype.val h)).elim
    · exact e
    · exact ((hne m n hmn).1 (congrArg Subtype.val h.symm)).elim
  let b := fun n ↦ (s n).2
  have hj : Injective b := by
    intro n m h
    rcases lt_trichotomy n m with hnm | e | hmn
    · exact ((hne n m hnm).2 h).elim
    · exact e
    · exact ((hne m n hmn).2 h.symm).elim
  obtain ⟨f, hf⟩ := choice P
  obtain ⟨hc, hd⟩ := hp (extend a b f) (by
    intro A
    by_cases h : ∃ n, a n = A
    · obtain ⟨n, rfl⟩ := h
      rw [hi.extend_apply]
      exact (hs n).2.1
    · rw [extend_apply' _ _ _ h]
      exact hf A)
  apply (infinite_univ : (univ : Set ℕ).Infinite)
  refine ((hk.inter_right hc).finite (hd.mono inter_subset_right)).of_injOn ?_ hj.injOn
  intro n _
  exact ⟨(hs n).2.2, a n, hi.extend_apply b f n⟩

/-- The points belonging to infinitely many members. -/
@[expose] public def heavy (P : Set (Set X)) : Set X :=
  {x | {A ∈ P | x ∈ A}.Infinite}

/-- Only finitely many such points occur in any compact set. -/
public theorem finite_heavy (hp : IsPointDiscreteFamily P) {K : Set X} (hk : IsCompact K) :
    (heavy P ∩ K).Finite := by
  obtain ⟨F, E, hf, he, h⟩ := finite_intersections hp hk
  refine he.subset ?_
  intro x hx
  obtain ⟨A, ha, hn⟩ := Set.Infinite.exists_notMem_finite hx.1 hf
  exact h A ha.1 hn ⟨ha.2, hx.2⟩

private def trim (P : Set (Set X)) (W : X → Set X) (A : Set X) : Set X :=
  {x ∈ A | x ∉ heavy P ∨ (A ∩ W x).Infinite}

private def layer (P : Set (Set X)) (W : X → Set X) : Set (Set X) :=
  trim P W '' P ∪ (fun x ↦ {x}) '' heavy P

private theorem trim_finite (hp : IsPointDiscreteFamily P) {W : X → Set X}
    (hw : ∀ x, IsCompact (W x)) (x : X) :
    {A ∈ P | x ∈ trim P W A}.Finite := by
  by_cases hx : x ∈ heavy P
  · obtain ⟨F, E, hf, he, h⟩ := finite_intersections hp (hw x)
    exact hf.subset fun A ha ↦
      of_not_not fun hn ↦ (ha.2.2.resolve_left (not_not.mpr hx)) (he.subset (h A ha.1 hn))
  · exact (not_infinite.mp hx).subset fun A ha ↦ ⟨ha.1, ha.2.1⟩

private theorem layer_finite (hp : IsPointDiscreteFamily P) {W : X → Set X}
    (hw : ∀ x, IsCompact (W x)) : IsCompactFinite (layer P W) := by
  intro K hk
  obtain ⟨F, E, hf, he, h⟩ := finite_intersections hp hk
  have ht := hf.union (he.biUnion fun x _ ↦ trim_finite hp hw x)
  refine ((ht.image (trim P W)).union
    ((finite_heavy hp hk).image fun x ↦ {x})).subset ?_
  rintro B ⟨(⟨A, ha, rfl⟩ | ⟨x, hx, rfl⟩), y, hy, hk'⟩
  · refine Or.inl ⟨A, or_iff_not_imp_left.mpr fun hn ↦ ?_, rfl⟩
    exact mem_iUnion₂.mpr ⟨y, h A ha hn ⟨hy.1, hk'⟩, ha, hy⟩
  · obtain rfl : y = x := hy
    exact Or.inr ⟨y, ⟨hx, hk'⟩, rfl⟩

private theorem witness (x : X) :
    ∃ a : ℕ → X, Tendsto a atTop (𝓝 x) ∧
      ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → (range s).Infinite → (range a).Infinite := by
  by_cases h : ∃ s : ℕ → X, Tendsto s atTop (𝓝 x) ∧ (range s).Infinite
  · obtain ⟨s, hs, hi⟩ := h
    exact ⟨s, hs, fun _ _ _ ↦ hi⟩
  · exact ⟨fun _ ↦ x, tendsto_const_nhds, fun t ht hti ↦ (h ⟨t, ht, hti⟩).elim⟩

/-- A single member of a cs-network can capture tails of two sequences at once. -/
private theorem simultaneous (hc : IsCsNetworkFamily P) {s a : ℕ → X} {x : X}
    (hs : Tendsto s atTop (𝓝 x)) (ha : Tendsto a atTop (𝓝 x))
    {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ A ∈ P, A ⊆ U ∧ (∀ᶠ n in atTop, s n ∈ A) ∧ (∀ᶠ n in atTop, a n ∈ A) := by
  let r := fun n : ℕ ↦ if n % 2 = 0 then s (n / 2) else a (n / 2)
  have hr : Tendsto r atTop (𝓝 x) := by
    refine tendsto_nhds.mpr ?_
    intro V hv h
    obtain ⟨N, hn⟩ := eventually_atTop.mp
      ((hs.eventually_mem (hv.mem_nhds h)).and (ha.eventually_mem (hv.mem_nhds h)))
    filter_upwards [eventually_ge_atTop (2 * N)] with n hN
    have h := hn (n / 2) (by omega)
    rw [mem_preimage]
    unfold r
    split
    · exact h.1
    · exact h.2
  obtain ⟨m, A, hA, hm, hsub⟩ := hc r x U hr hu hx
  refine ⟨A, hA, hsub, ?_, ?_⟩
  · filter_upwards [eventually_ge_atTop m] with n hn
    simpa [r] using hm (2 * n) (by omega)
  · filter_upwards [eventually_ge_atTop m] with n hn
    simpa [r, show (2 * n + 1) % 2 ≠ 0 by omega, show (2 * n + 1) / 2 = n by omega]
      using hm (2 * n + 1) (by omega)

private theorem upgraded (P : ℕ → Set (Set X)) (hp : ∀ n, IsPointDiscreteFamily (P n))
    (hc : IsCsNetworkFamily (⋃ n, P n)) :
    ∃ Q : ℕ → Set (Set X), (∀ n, IsCompactFinite (Q n)) ∧ IsCsNetworkFamily (⋃ n, Q n) := by
  classical
  have : T1Space X := by
    constructor
    intro x
    obtain ⟨m, A, hA, hm, -⟩ := hc (fun _ ↦ x) x univ tendsto_const_nhds isOpen_univ trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp hA
    exact closed_singleton (hp n) hn (hm m le_rfl)
  choose a ha hmax using witness (X := X)
  let W := fun x ↦ insert x (range (a x))
  have hw : ∀ x, IsCompact (W x) := fun x ↦ (ha x).isCompact_insert_range
  refine ⟨fun n ↦ layer (P n) W, fun n ↦ layer_finite (hp n) hw, ?_⟩
  intro s x U hs hu hx
  by_cases hi : (range s).Infinite
  · obtain ⟨A, hA, hsub, ht, he⟩ := simultaneous hc hs (ha x) hu hx
    obtain ⟨i, hAi⟩ := mem_iUnion.mp hA
    have hinf : (A ∩ W x).Infinite := by
      intro hf
      obtain ⟨N, hN⟩ := eventually_atTop.mp he
      apply hmax x s hs hi
      refine (hf.union ((finite_Iio N).image (a x))).subset ?_
      rintro _ ⟨k, rfl⟩
      by_cases hk : k < N
      · exact Or.inr ⟨k, hk, rfl⟩
      · exact Or.inl ⟨hN k (le_of_not_gt hk), Or.inr (mem_range_self _)⟩
    let E := (heavy (P i) ∩ insert x (range s)) \ {x}
    have hf : E.Finite := (finite_heavy (hp i) hs.isCompact_insert_range).sdiff
    have hxE : x ∉ E := fun h ↦ h.2 rfl
    have hev : ∀ᶠ k in atTop, s k ∈ trim (P i) W A := by
      filter_upwards [ht, hs.eventually_mem (hf.isClosed.isOpen_compl.mem_nhds hxE)]
        with k hk hE
      refine ⟨hk, or_iff_not_imp_left.mpr ?_⟩
      intro hn
      have he : s k = x := of_not_not fun h ↦
        hE ⟨⟨of_not_not hn, Or.inr (mem_range_self _)⟩, h⟩
      rwa [he]
    obtain ⟨m, hm⟩ := eventually_atTop.mp hev
    exact ⟨m, _, mem_iUnion.mpr ⟨i, Or.inl ⟨A, hAi, rfl⟩⟩, hm, fun _ h ↦ hsub h.1⟩
  · have hf : (range s \ {x}).Finite := (not_infinite.mp hi).sdiff
    have he : x ∉ range s \ {x} := fun h ↦ h.2 rfl
    obtain ⟨m, hm⟩ := eventually_atTop.mp
      (hs.eventually_mem (hf.isClosed.isOpen_compl.mem_nhds he))
    have hconst (k : ℕ) (hk : m ≤ k) : s k = x :=
      of_not_not fun h ↦ hm k hk ⟨mem_range_self _, h⟩
    obtain ⟨l, A, hA, hl, hsub⟩ := hc (fun _ ↦ x) x U tendsto_const_nhds hu hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hA
    by_cases h : x ∈ heavy (P i)
    · exact ⟨m, _, mem_iUnion.mpr ⟨i, Or.inr ⟨x, h, rfl⟩⟩,
        fun k hk ↦ hconst k hk, singleton_subset_iff.mpr hx⟩
    · refine ⟨m, _, mem_iUnion.mpr ⟨i, Or.inl ⟨A, hi, rfl⟩⟩, ?_, fun _ h ↦ hsub h.1⟩
      intro k hk
      rw [hconst k hk]
      exact ⟨hl l le_rfl, Or.inl h⟩

/-- TBE-OP-4557. A cs-network with σ-point-discrete layers can be replaced
by a σ-compact-finite cs-network. -/
public theorem op4557 : LinZhangSigmaPointDiscreteCsNetworkHasSigmaCompactFinite := by
  rintro X _ ⟨_, ⟨P, rfl, hp⟩, hc⟩
  obtain ⟨Q, hQ, h⟩ := upgraded P hp hc
  exact ⟨_, ⟨Q, rfl, hQ⟩, Or.inl h⟩

assert_standard_axioms op4557

end TopologyByExample.OpenProblems.Resolved.TrimCs
