/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties

/-!
# A chain with uncountably many leaves above each later point

The points are a chain `c 0, c 1, c 2, …` and leaves `l n r` (`n ∈ ℕ`, `r ∈ ℝ`), the leaves
`l n r` hanging above the chain point `c (n + 1)`. A set `U` is open when

* its chain points form an initial segment,
* if `c (n + 1) ∈ U` then every leaf `l n r` lies in `U`, and
* if `U` meets the chain, then only countably many leaves lie outside `U`.

* Each `c n` specializes to `c (n + 1)` and each leaf `l n r` to `c (n + 1)`, so every continuous
  real function is constant.
* Two separated sets cannot both meet the chain, since a chain point lies in the closure of every
  earlier one. A set of leaves is open, so if `t` consists of leaves, then `t` and the complement
  of its closure separate `s` from `t`.
* A compact neighbourhood `K` of `c 0` lies, by compactness, below some chain point `c N` and
  contains uncountably many leaves above `c (N + 1)`. Removing countably many of them from a
  neighbourhood of the chain part gives an open cover of `K` with no finite subcover.

The space is completely normal and strongly connected but not weakly locally compact. The
declarations are in the namespace `TopologyByExample.LeafChain`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.LeafChain

/-- The points: a chain and leaves above its points. -/
inductive Pt : Type
  /-- The `n`-th point of the chain. -/
  | c (n : ℕ)
  /-- The leaf with label `r` above the chain point `c (n + 1)`. -/
  | l (n : ℕ) (r : ℝ)

open Pt

/-- The leaves outside a set, as a set of indices. -/
def missing (U : Set Pt) : Set (ℕ × ℝ) := {p | l p.1 p.2 ∉ U}

/-- The open sets. -/
def Good (U : Set Pt) : Prop :=
  (∀ m n, c n ∈ U → m ≤ n → c m ∈ U) ∧ (∀ n r, c (n + 1) ∈ U → l n r ∈ U) ∧
    ((∃ n, c n ∈ U) → (missing U).Countable)

/-- The topology whose open sets are the `Good` sets. -/
instance : TopologicalSpace Pt where
  IsOpen := Good
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _, fun _ ↦ by
    simp [missing]⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m n h hmn ↦ ⟨hU.1 m n h.1 hmn, hV.1 m n h.2 hmn⟩,
      fun n r h ↦ ⟨hU.2.1 n r h.1, hV.2.1 n r h.2⟩, fun ⟨n, hn⟩ ↦ ?_⟩
    refine ((hU.2.2 ⟨n, hn.1⟩).union (hV.2.2 ⟨n, hn.2⟩)).mono fun p hp ↦ ?_
    by_cases h : l p.1 p.2 ∈ U
    · exact Or.inr fun h' ↦ hp ⟨h, h'⟩
    · exact Or.inl h
  isOpen_sUnion S hS := by
    refine ⟨fun m n h hmn ↦ ?_, fun n r h ↦ ?_, fun ⟨n, hn⟩ ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).1 m n hU hmn⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.1 n r hU⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
      exact ((hS U hUS).2.2 ⟨n, hU⟩).mono fun p hp ↦
        show l p.1 p.2 ∉ U from fun hpU ↦ hp (mem_sUnion.2 ⟨U, hUS, hpU⟩)

theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ Good U := Iff.rfl

theorem isOpen_of_leaves {U : Set Pt} (hU : ∀ x ∈ U, ∃ n r, x = l n r) : IsOpen U := by
  refine ⟨fun m n h _ ↦ ?_, fun n r h ↦ ?_, fun ⟨n, h⟩ ↦ ?_⟩ <;>
  · obtain ⟨_, _, he⟩ := hU _ h
    cases he

theorem c_specializes {m n : ℕ} (h : m ≤ n) : c m ⤳ c n :=
  specializes_iff_forall_open.2 fun _ hs hn ↦ hs.1 m n hn h

theorem l_specializes (n : ℕ) (r : ℝ) : l n r ⤳ c (n + 1) :=
  specializes_iff_forall_open.2 fun _ hs hn ↦ hs.2.1 n r hn

theorem stronglyConnectedSpace : StronglyConnectedSpace Pt := by
  refine ⟨fun f x y ↦ ?_⟩
  have hc (n : ℕ) : f (c n) = f (c 0) :=
    (((c_specializes (Nat.zero_le n)).map f.continuous).eq).symm
  have hx (x : Pt) : f x = f (c 0) := by
    cases x with
    | c n => exact hc n
    | l n r => exact (((l_specializes n r).map f.continuous).eq).trans (hc _)
  rw [hx x, hx y]

theorem completelyNormalSpace : CompletelyNormalSpace Pt := by
  refine ⟨fun s t h1 h2 ↦ ?_⟩
  have key (s t : Set Pt) (h2 : Disjoint s (closure t)) (ht : ∀ x ∈ t, ∃ n r, x = l n r) :
      Disjoint (𝓝ˢ s) (𝓝ˢ t) := by
    have hto : IsOpen t := isOpen_of_leaves ht
    refine disjoint_of_disjoint_of_mem (disjoint_compl_left.mono_right subset_closure)
      (isClosed_closure.isOpen_compl.mem_nhdsSet.2 fun x hx hxt ↦ h2.le_bot ⟨hx, hxt⟩)
      (hto.mem_nhdsSet.2 subset_rfl)
  by_cases ht : ∀ x ∈ t, ∃ n r, x = l n r
  · exact key s t h2 ht
  by_cases hs : ∀ x ∈ s, ∃ n r, x = l n r
  · exact (key t s h1.symm hs).symm
  exfalso
  push Not at hs ht
  obtain ⟨x, hxs, hx⟩ := hs
  obtain ⟨y, hyt, hy⟩ := ht
  cases x with
  | l n r => exact hx n r rfl
  | c a =>
    cases y with
    | l n r => exact hy n r rfl
    | c b =>
      rcases le_total a b with hab | hab
      · exact h1.le_bot ⟨specializes_iff_mem_closure.1 (c_specializes hab) |>
          closure_mono (singleton_subset_iff.2 hxs), hyt⟩
      · exact h2.le_bot ⟨hxs, specializes_iff_mem_closure.1 (c_specializes hab) |>
          closure_mono (singleton_subset_iff.2 hyt)⟩

/-- The chain points up to `N`, with all leaves. -/
def below (N : ℕ) : Set Pt := {x | ∀ n, x = c n → n ≤ N}

theorem isOpen_below (N : ℕ) : IsOpen (below N) := by
  refine ⟨fun m n h hmn m' he ↦ ?_, fun n r _ m' he ↦ ?_, fun _ ↦ ?_⟩
  · cases he
    exact hmn.trans (h n rfl)
  · cases he
  · refine countable_empty.mono fun p hp ↦ hp fun m' he ↦ ?_
    cases he

theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Pt := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (c 0)
  obtain ⟨U, hUK, hU, h0U⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN⟩ := hK.elim_directed_cover below isOpen_below
    (fun x _ ↦ by
      cases x with
      | c n => exact mem_iUnion.2 ⟨n, fun m he ↦ by cases he; exact le_rfl⟩
      | l n r => exact mem_iUnion.2 ⟨0, fun m he ↦ by cases he⟩)
    (Monotone.directed_le fun a b hab x hx n he ↦ (hx n he).trans hab)
  have hcount : (missing U).Countable := hU.2.2 ⟨0, h0U⟩
  set E : Set ℝ := {r | l N r ∈ U}
  have hE : E.Infinite := by
    intro hfin
    have h1 : (univ : Set ℝ) ⊆ E ∪ (fun p : ℕ × ℝ ↦ p.2) '' missing U := by
      intro r _
      by_cases hr : r ∈ E
      · exact Or.inl hr
      · exact Or.inr ⟨(N, r), hr, rfl⟩
    exact not_countable_univ ((hfin.countable.union (hcount.image _)).mono h1)
  let e := hE.natEmbedding E
  set S : Set ℝ := range fun k ↦ (e k : ℝ)
  have he : Function.Injective fun k ↦ (e k : ℝ) := fun a b h ↦ e.injective (Subtype.ext h)
  set V : Set Pt := {x | (∀ n, x = c n → n ≤ N) ∧ ∀ r ∈ S, x ≠ l N r}
  have hV : IsOpen V := by
    refine ⟨fun m n h hmn ↦ ⟨fun m' he ↦ ?_, fun r _ he ↦ ?_⟩, fun n r h ↦ ⟨fun m' he ↦ ?_,
      fun r' _ he ↦ ?_⟩, fun _ ↦ ?_⟩
    · cases he
      exact hmn.trans (h.1 n rfl)
    · cases he
    · cases he
    · cases he
      have := h.1 (N + 1) rfl
      omega
    · refine ((countable_range fun k ↦ (e k : ℝ)).image fun r ↦ (N, r)).mono fun p hp ↦ ?_
      obtain ⟨n, r⟩ := p
      have h1 : ∀ m, l n r = c m → m ≤ N := fun m he ↦ by cases he
      have h2 : ¬ ∀ r' ∈ S, l n r ≠ l N r' := fun h ↦ hp ⟨h1, h⟩
      push Not at h2
      obtain ⟨r', hr', he⟩ := h2
      obtain ⟨h3, h4⟩ := Pt.l.inj he
      exact ⟨r', hr', Prod.ext h3.symm h4.symm⟩
  let W : Option ℕ → Set Pt := fun o ↦ o.elim V fun k ↦ {l N (e k)}
  have hWo (o : Option ℕ) : IsOpen (W o) := by
    cases o with
    | none => exact hV
    | some k => exact isOpen_of_leaves fun x hx ↦ ⟨N, e k, hx⟩
  have hKW : K ⊆ ⋃ o, W o := by
    intro x hx
    by_cases hxV : x ∈ V
    · exact mem_iUnion.2 ⟨none, hxV⟩
    · cases x with
      | c m =>
        refine (hxV ⟨fun m' he ↦ ?_, fun r _ he ↦ ?_⟩).elim
        · cases he
          exact hN hx m rfl
        · cases he
      | l n r =>
        by_cases hS : n = N ∧ r ∈ S
        · obtain ⟨rfl, k, rfl⟩ := hS
          exact mem_iUnion.2 ⟨some k, rfl⟩
        · refine (hxV ⟨fun m he ↦ ?_, fun r' hr' he ↦ ?_⟩).elim
          · cases he
          · obtain ⟨h3, h4⟩ := Pt.l.inj he
            exact hS ⟨h3, h4 ▸ hr'⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hKW
  set k := t.sup (fun o ↦ o.elim 0 id) + 1
  have hk : l N (e k) ∈ K := hUK (e k).property
  obtain ⟨o, hot, ho⟩ := mem_iUnion₂.1 (ht hk)
  cases o with
  | none => exact ho.2 _ ⟨k, rfl⟩ rfl
  | some j =>
    have hjk : k = j := he (Pt.l.inj ho).2
    have : j ≤ t.sup (fun o ↦ o.elim 0 id) := Finset.le_sup (f := fun o ↦ o.elim 0 id) hot
    omega

end TopologyByExample.LeafChain
