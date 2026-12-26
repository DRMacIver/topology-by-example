/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Level
public import TopologyByExample.Theorems.HausdorffKMenger.Words
import Mathlib.Tactic.TypeStar

/-!
# A binary tree of compact sets with labelled levels

At each level use a bound exceeding all previous labels. An earlier
node can be tested using any of its descendants on the current level.
Intersecting the finite unions of descendant pieces gives compact sets
whose labels can be tested on every later level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff.Tests

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] {f : ℕ × Z → X}
  (T : Tests f)

/-- A parameter piece and integer label at each binary word. The test
at a level takes account of all labels already assigned. -/
structure Scheme where
  /-- A bound on the labels seen at all earlier levels. -/
  bound : ℕ → ℕ
  /-- The integer assigned to each word. -/
  label : Word → ℕ
  /-- Earlier labels stay below the given bound. -/
  below : ∀ t d, t.1 < d → label t < bound d
  /-- Parameter pieces. -/
  piece : Word → Set Z
  /-- Each piece is closed. -/
  closed : ∀ t, IsClosed (piece t)
  /-- Each piece is nonempty. -/
  nonempty : ∀ t, (piece t).Nonempty
  /-- The pieces are nested along any branch. -/
  nested : ∀ b d, piece (word b (d + 1)) ⊆ piece (word b d)
  /-- The decrease forced at this level. -/
  decrease : ∀ d (t : Fin d → Bool) (a : (Fin d → Bool) → Z),
    (∀ j, a j ∈ piece ⟨d, j⟩) → T.AtPosition d (bound d) t (label ⟨d, t⟩) a

private structure Stage (d : ℕ) where
  bound : ℕ
  label : (Fin d → Bool) → ℕ
  region : (Fin d → Bool) → Set Z
  valid : ∀ s, IsOpen (region s) ∧ (region s).Nonempty
  decrease : ∀ t a, (∀ s, a s ∈ closure (region s)) → T.AtPosition d bound t (label t) a

/-- Iterating the simultaneous restriction at each level constructs a scheme. -/
theorem scheme [T2Space X] [T2Space Z] [CompactSpace Z] [CountablePiWeight Z] [Nonempty Z]
    (hf : Continuous f) (ht : T.Pruned) (hvar : Varies f) : Nonempty T.Scheme := by
  classical
  have build (d b : ℕ) (A : (Fin d → Bool) → Set Z)
      (ha : ∀ s, IsOpen (A s) ∧ (A s).Nonempty) :
      ∃ L : T.Stage d, L.bound = b ∧ ∀ s, closure (L.region s) ⊆ A s := by
    obtain ⟨m, O, ho, hm⟩ := T.level hf ht hvar d b A ha
    exact ⟨⟨b, m, O, fun s ↦ ⟨(ho s).1, (ho s).2.1⟩, hm⟩, rfl, fun s ↦ (ho s).2.2⟩
  obtain ⟨L₀, -⟩ := build 0 0 (fun _ ↦ univ) fun _ ↦ ⟨isOpen_univ, univ_nonempty⟩
  have advance (d : ℕ) (L : T.Stage d) : ∃ M : T.Stage (d + 1),
      L.bound ≤ M.bound ∧ (∀ t, L.label t < M.bound) ∧
      ∀ s, closure (M.region s) ⊆ closure (L.region (s ∘ Fin.castSucc)) := by
    obtain ⟨k, hk⟩ := (finite_range L.label).bddAbove
    obtain ⟨M, hm, hs⟩ := build (d + 1) (max L.bound (k + 1))
      (fun s ↦ L.region (s ∘ Fin.castSucc)) fun _ ↦ L.valid _
    refine ⟨M, ?_, ?_, fun s ↦ (hs s).trans subset_closure⟩
    · rw [hm]
      exact le_max_left _ _
    intro t
    rw [hm]
    exact (Nat.lt_succ_of_le (hk (mem_range_self t))).trans_le (le_max_right _ _)
  choose next hle hlt hsub using advance
  let L : (d : ℕ) → T.Stage d := Nat.rec (motive := T.Stage) L₀ next
  have mono : Monotone fun d ↦ (L d).bound :=
    monotone_nat_of_le_succ fun d ↦ hle d (L d)
  refine ⟨⟨fun d ↦ (L d).bound, fun t ↦ (L t.1).label t.2,
    fun t _ h ↦ (hlt t.1 (L t.1) t.2).trans_le (mono h),
    fun t ↦ closure ((L t.1).region t.2), fun _ ↦ isClosed_closure,
    fun t ↦ ((L t.1).valid t.2).2.mono subset_closure, ?_, fun d ↦ (L d).decrease⟩⟩
  exact fun b d ↦ hsub d (L d) (fun i ↦ b i)

namespace Scheme

variable {T} (S : T.Scheme)

/-- Points which continue to belong to a descendant piece at every level. -/
@[expose] def core (t : Word) : Set Z :=
  ⋂ d, ⋃ s ∈ {s : Fin d → Bool | ∃ b ∈ cylinder t, word b d = ⟨d, s⟩}, S.piece ⟨d, s⟩

/-- The core is an intersection of finite unions of closed pieces. -/
theorem compact_core [CompactSpace Z] (t : Word) : IsCompact (S.core t) := by
  apply IsClosed.isCompact
  exact isClosed_iInter fun _ ↦ (toFinite _).isClosed_biUnion fun _ _ ↦ S.closed _

/-- At its original level the core lies in the assigned piece. -/
theorem core_subset (t : Word) : S.core t ⊆ S.piece t := by
  intro z hz
  obtain ⟨s, ⟨b, hb, he⟩, hs⟩ := mem_iUnion₂.mp (mem_iInter.mp hz t.1)
  exact (he.symm.trans (word_eq_of_mem hb)) ▸ hs

/-- Along each branch, all the cores contain a common parameter. -/
theorem branch [CompactSpace Z] (b : ℕ → Bool) : ∃ z : Z, ∀ d, z ∈ S.core (word b d) := by
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun d ↦ S.piece (word b d)) (S.nested b) (fun _ ↦ S.nonempty _)
      (S.closed _).isCompact (fun _ ↦ S.closed _)
  exact ⟨z, fun _ ↦ mem_iInter.mpr fun n ↦
    mem_iUnion₂.mpr ⟨_, ⟨b, mem_cylinder_word _ _, rfl⟩, mem_iInter.mp hz n⟩⟩

end Scheme

end TopologyByExample.CoverGames.Hausdorff.Tests

/-!
## Compact-finiteness on binary antichains

Along an antichain, read all earlier labels at the level of each new
node. Incomparability gives distinct positions at that level. A compact
set meeting the labelled images would give one common test for all
prefixes. The corresponding ordinals would decrease forever.
-/

namespace TopologyByExample.CoverGames.Hausdorff.Tests.Scheme

private theorem fill {J A : Type*} {n : ℕ} {e : Fin n → J} (he : Function.Injective e)
    {t : J} (ht : ∀ i, e i ≠ t) {O : J → Set A} (ho : ∀ j, (O j).Nonempty)
    (v : Fin n → A) (hv : ∀ i, v i ∈ O (e i)) {z : A} (hz : z ∈ O t) :
    ∃ a : J → A, (∀ j, a j ∈ O j) ∧ (∀ i, a (e i) = v i) ∧ a t = z := by
  classical
  choose b hb using ho
  let a (j : J) := if h : ∃ i, e i = j then v h.choose else if j = t then z else b j
  refine ⟨a, fun j ↦ ?_, fun i ↦ ?_, ?_⟩
  · by_cases h : ∃ i, e i = j
    · rw [show a j = v h.choose from dite_eq_left h]
      exact (congrArg O h.choose_spec) ▸ hv h.choose
    by_cases hj : j = t
    · subst j
      simpa only [a, dite_eq_right h, ite_true] using hz
    simpa only [a, dite_eq_right h, ite_eq_right hj] using hb j
  · have h : ∃ k, e k = e i := ⟨i, rfl⟩
    simp only [a, dite_eq_left h, he h.choose_spec]
  have h : ¬ ∃ i, e i = t := fun ⟨i, hi⟩ ↦ ht i hi
  simp only [a, dite_eq_right h, ite_true]

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z] {f : ℕ × Z → X}
  {T : Tests f} (S : T.Scheme)

-- A point of a core can be read at any depth on a branch through that node.
private theorem through {t : Word} {z : Z} (hz : z ∈ S.core t) (d : ℕ) :
    ∃ b ∈ cylinder t, z ∈ S.piece (word b d) := by
  obtain ⟨s, ⟨b, hb, he⟩, hs⟩ := mem_iUnion₂.mp (mem_iInter.mp hz d)
  exact ⟨b, hb, he.symm ▸ hs⟩

private theorem prefix_drop (t : ℕ → Word) (ht : StrictMono fun i ↦ (t i).1)
    (hd : ∀ i j, i < j → Disjoint (cylinder (t i)) (cylinder (t j)))
    (z : ℕ → Z) (hz : ∀ i, z i ∈ S.core (t i)) (n h : ℕ) (hh : h ≤ n) :
    T.Drops h (fun i : Fin n ↦ (S.label (t i), z i)) (S.label (t n), z n) := by
  let d := (t n).1
  choose b hb hs using fun i : Fin n ↦ S.through (hz i) d
  let e (i : Fin n) (j : Fin d) := b i j
  have he : Function.Injective e := by
    have hne (i j : Fin n) (hij : i < j) : e i ≠ e j := by
      intro heq
      refine disjoint_left.mp (hd _ _ hij) (hb i) ?_
      intro k
      let l : Fin d := ⟨k, k.isLt.trans (ht j.isLt)⟩
      exact (congrFun heq l).trans (hb j k)
    exact fun i j h ↦ (lt_trichotomy i j).elim (fun h' ↦ (hne _ _ h' h).elim)
      (fun h' ↦ h'.resolve_right fun hji ↦ hne _ _ hji h.symm)
  have hn (i : Fin n) : e i ≠ (t n).2 := fun heq ↦
    disjoint_left.mp (hd _ _ i.isLt) (hb i) fun j ↦ congrFun heq j
  let O (u : Fin d → Bool) := S.piece ⟨d, u⟩
  obtain ⟨a, ha, heq, haz⟩ := fill he hn (O := O) (fun u ↦ S.nonempty _)
    (fun i ↦ z i) hs (S.core_subset _ (hz n))
  have hnd : n ≤ d := ht.id_le n
  let k (i : Fin n) := S.label (t i)
  have hv := S.decrease d (t n).2 a ha n hnd h (hh.trans hnd) k
    (fun i ↦ S.below _ _ (ht i.isLt)) e he hn
  have heq' : coords e k a = fun i : Fin n ↦ (S.label (t i), z i) :=
    funext fun i ↦ Prod.ext rfl (heq i)
  rw [heq', haz] at hv
  exact hv

private theorem no_descent (v : ℕ → ℕ × Z) (h : ℕ)
    (hd : ∀ n, h ≤ n → T.Drops h (fun i : Fin n ↦ v i) (v n))
    (hg : ∀ n, (fun i : Fin n ↦ v i) ∈ T.check h n) : False := by
  choose α ha hm using fun j ↦ hd (h + j) (Nat.le_add_right _ _) (hg _)
  have hlt (j : ℕ) : α (j + 1) < α j := by
    by_contra! hn
    apply hm j
    have he : extendTuple (fun i : Fin (h + j) ↦ v i) (v (h + j)) =
        (fun i : Fin (h + j + 1) ↦ v i) := by
      funext i
      cases i using Fin.lastCases with
      | last => rw [extendTuple, Fin.snoc_last]; rfl
      | cast i => rw [extendTuple, Fin.snoc_castSucc]; rfl
    rw [he]
    exact T.layer_anti h hn _ (ha (j + 1))
  obtain ⟨_, ⟨j, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range α) (range_nonempty _)
  exact hmin _ (mem_range_self (j + 1)) (hlt j)

/-- The image of the core under the label assigned to this node. -/
@[expose] def imageAt (t : Word) : Set X := (fun z ↦ f (S.label t, z)) '' S.core t

/-- A compact set cannot hit the labelled images along an infinite
antichain of strictly increasing depths. -/
theorem antichain (K : Set X) (hk : IsCompact K)
    (t : ℕ → Word) (ht : StrictMono fun i ↦ (t i).1)
    (hd : ∀ i j, i < j → Disjoint (cylinder (t i)) (cylinder (t j)))
    (hh : ∀ i, (S.imageAt (t i) ∩ K).Nonempty) : False := by
  have hit (i) : ∃ z ∈ S.core (t i), f (S.label (t i), z) ∈ K := by
    obtain ⟨_, ⟨z, hz, rfl⟩, hK⟩ := hh i
    exact ⟨z, hz, hK⟩
  choose z hz hK using hit
  obtain ⟨h, htest⟩ := T.hit K hk
  exact no_descent (T := T) (fun i ↦ (S.label (t i), z i)) h
    (fun n ↦ S.prefix_drop t ht hd z hz n h) (fun n ↦ htest n _ fun i ↦ hK i)

end TopologyByExample.CoverGames.Hausdorff.Tests.Scheme
