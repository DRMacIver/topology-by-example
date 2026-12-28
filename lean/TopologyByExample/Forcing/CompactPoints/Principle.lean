/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelation
import Mathlib.Data.W.Cardinal
import Mathlib.Topology.Sequences
import Mathlib.Topology.UrysohnsLemma

/-!
# Sequentially compact families of points of a compactification

A relation `R` of being far between sets of natural numbers describes a compact space whose points
are given by ultrafilters: two ultrafilters give different points if they contain a pair of far
sets. A family of ultrafilters which gives all natural numbers, and in which every sequence has a
convergent subsequence, describes a sequentially compact dense set of points.

* `SeqCompactPointsFull`: if a family of this kind, indexed by the sets of natural numbers, does not
  give all points, then the relation has a free sequence of length `ω₁`.
* `sequentialSpace_of_seqCompactPointsFull`: under this statement a countably tight compact
  Hausdorff space which is sequentially compact is sequential.

For the proof let `z` be in the closure of a sequentially closed set, hence in the closure of the
range of a sequence `u` of its points. The points which are obtained from `u` by countable
iterations of limits of sequences are described by well-founded trees, and there are at most `𝔠`
such trees. So these points can be indexed by the sets of natural numbers. As there is no free
sequence, `z` is one of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

/-- The ultrafilters `v` and `w` give the same point: no pair of far sets separates them. -/
@[expose] def SamePoint (R : Set ℕ → Set ℕ → Prop) (v w : Ultrafilter ℕ) : Prop :=
  ∀ A B, R A B → A ∈ v → B ∉ w

/-- The ultrafilters `y x` give all natural numbers, and for every sequence of indices some
subsequence of the points converges to a point of the family. -/
structure IsSeqCompactFamily (R : Set ℕ → Set ℕ → Prop) (y : Set ℕ → Ultrafilter ℕ) : Prop where
  /-- Every natural number is a point of the family. -/
  dense : ∀ n, ∃ x, ∀ A B, R A B → n ∈ A → B ∉ y x
  /-- Every sequence of points of the family has a convergent subsequence. -/
  sequences : ∀ s : ℕ → Set ℕ, ∃ b : Set ℕ, b.Infinite ∧ ∃ x, ∀ A B, R A B → A ∈ y x →
    ∃ k, ∀ n ∈ b, k < n → B ∉ y (s n)

/-- If a sequentially compact family of ultrafilters does not give all points, then the relation has
a free sequence of length `ω₁`. -/
@[expose] def SeqCompactPointsFull : Prop :=
  ∀ R : Set ℕ → Set ℕ → Prop, IsFar R → ∀ y : Set ℕ → Ultrafilter ℕ, IsSeqCompactFamily R y →
    ∀ z : Ultrafilter ℕ, (∃ x, SamePoint R z (y x)) ∨ ∃ A B, IsFreeSequenceOfPairs R A B

variable {X : Type*} [TopologicalSpace X]

/-! ### Countable iterations of limits -/

/-- The numbers of the successors of a node: a node is either an end, given by a natural number, or
has countably many successors. -/
private abbrev Succ : Option ℕ → Type
  | none => ℕ
  | some _ => PEmpty

private theorem card_trees : #(WType Succ) ≤ 𝔠 := by
  refine WType.cardinalMk_le_of_le ?_
  have h (a : Option ℕ) : 𝔠 ^ #(Succ a) ≤ 𝔠 := by
    cases a with
    | none => simp [Succ]
    | some n => simpa [Succ] using one_le_two.trans (nat_lt_continuum 2).le
  refine (Cardinal.sum_le_sum _ _ h).trans ?_
  rw [Cardinal.sum_const']
  exact (mul_le_mul_left (mk_le_aleph0.trans aleph0_le_continuum) _).trans_eq continuum_mul_self

open Classical in
/-- The point given by a tree: at each node we take the limit of the points of the successors, if
it exists. -/
private noncomputable def treePoint (u : ℕ → X) : WType Succ → X
  | ⟨some n, _⟩ => u n
  | ⟨none, f⟩ => if h : ∃ x, Tendsto (fun n ↦ treePoint u (f n)) atTop (𝓝 x) then h.choose else u 0

/-- The points obtained from a sequence by countable iterations of limits. -/
private theorem exists_points [T2Space X] (u : ℕ → X) {Y : Set X} (hY : IsSeqClosed Y)
    (hu : ∀ n, u n ∈ Y) : ∃ g : Set ℕ → X, (∀ x, g x ∈ Y ∩ closure (range u)) ∧
      (∀ n, ∃ x, g x = u n) ∧ ∀ s : ℕ → Set ℕ, ∀ p, Tendsto (g ∘ s) atTop (𝓝 p) → ∃ x, g x = p := by
  have hmem (t : WType Succ) : treePoint u t ∈ Y ∩ closure (range u) := by
    have h0 (n : ℕ) : u n ∈ Y ∩ closure (range u) := ⟨hu n, subset_closure (mem_range_self n)⟩
    induction t with
    | mk a f ih =>
      cases a with
      | some n => simpa only [treePoint] using h0 n
      | none =>
        rw [treePoint]
        split_ifs with h
        · exact ⟨hY (fun n ↦ (ih n).1) h.choose_spec, isClosed_closure.isSeqClosed
            (fun n ↦ (ih n).2) h.choose_spec⟩
        · exact h0 0
  have : Nonempty (WType Succ) := ⟨⟨some 0, PEmpty.elim⟩⟩
  obtain ⟨e, he⟩ : ∃ e : Set ℕ → WType Succ, Function.Surjective e := by
    obtain ⟨i⟩ := (Cardinal.le_def _ _).mp
      (card_trees.trans_eq (show 𝔠 = #(Set ℕ) by rw [mk_set, mk_nat, two_power_aleph0]))
    exact ⟨Function.invFun i, Function.invFun_surjective i.injective⟩
  refine ⟨treePoint u ∘ e, fun x ↦ hmem _, fun n ↦ ?_, fun s p hp ↦ ?_⟩
  · obtain ⟨x, hx⟩ := he ⟨some n, PEmpty.elim⟩
    exact ⟨x, by rw [Function.comp_apply, hx, treePoint]⟩
  · obtain ⟨x, hx⟩ := he ⟨none, fun n ↦ e (s n)⟩
    refine ⟨x, ?_⟩
    have h : ∃ x, Tendsto (fun n ↦ treePoint u (e (s n))) atTop (𝓝 x) := ⟨p, hp⟩
    rw [Function.comp_apply, hx, treePoint, dite_eq_left h]
    exact tendsto_nhds_unique h.choose_spec hp

/-! ### Ultrafilters and points -/

/-- Two ultrafilters which converge to the same point along `u` are not separated by a pair of sets
of indices with disjoint closures. -/
private theorem samePoint_of_tendsto {u : ℕ → X} {v w : Ultrafilter ℕ} {p : X}
    (hv : Tendsto u v (𝓝 p)) (hw : Tendsto u w (𝓝 p)) : SamePoint (closureFar u) v w := by
  intro A B h hA hB
  have hc {v : Ultrafilter ℕ} {A : Set ℕ} (hv : Tendsto u v (𝓝 p)) (hA : A ∈ v) :
      p ∈ closure (u '' A) :=
    mem_closure_of_tendsto hv (mem_of_superset hA fun _ h ↦ mem_image_of_mem u h)
  exact disjoint_left.mp h (hc hv hA) (hc hw hB)

/-- Points of compact Hausdorff spaces are determined by the ultrafilters which converge to
them. -/
private theorem eq_of_samePoint [CompactSpace X] [T2Space X] {u : ℕ → X} {v w : Ultrafilter ℕ}
    {p q : X} (hv : Tendsto u v (𝓝 p)) (hw : Tendsto u w (𝓝 q))
    (h : SamePoint (closureFar u) v w) : p = q := by
  by_contra hne
  obtain ⟨O, hpO, hO, O', hqO, hO', hd⟩ := exists_open_nhds_disjoint_closure hne
  exact h (u ⁻¹' O) (u ⁻¹' O') (hd.mono (closure_mono (image_preimage_subset u O))
    (closure_mono (image_preimage_subset u O'))) (hv (hO.mem_nhds hpO)) (hw (hO'.mem_nhds hqO))

/-- **Sequential compacta.** If sequentially compact families of ultrafilters give all points unless
there is a free sequence, then every countably tight compact Hausdorff space which is sequentially
compact is sequential. -/
theorem sequentialSpace_of_seqCompactPointsFull (h : SeqCompactPointsFull) [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] [SeqCompactSpace X] : SequentialSpace X := by
  refine ⟨fun Y hY ↦ isClosed_of_closure_subset fun p hp ↦ ?_⟩
  obtain ⟨D, hDY, hD, hpD⟩ := CountablyTightSpace.out Y p hp
  obtain ⟨u, rfl⟩ := hD.exists_eq_range (closure_nonempty_iff.mp ⟨p, hpD⟩)
  obtain ⟨g, hg, hgu, hgl⟩ := exists_points u hY fun n ↦ hDY (mem_range_self n)
  -- Each point in the closure of the range is the limit of an ultrafilter.
  have hult (q : X) (hq : q ∈ closure (range u)) : ∃ v : Ultrafilter ℕ, Tendsto u v (𝓝 q) := by
    have : NeBot (comap u (𝓝 q)) :=
      comap_neBot_iff_frequently.mpr (mem_closure_iff_frequently.mp hq)
    exact ⟨Ultrafilter.of _, tendsto_comap.mono_left (Ultrafilter.of_le _)⟩
  choose y hy using fun x ↦ hult (g x) (hg x).2
  obtain ⟨z, hz⟩ := hult p hpD
  have hfam : IsSeqCompactFamily (closureFar u) y := by
    refine ⟨fun n ↦ ?_, fun s ↦ ?_⟩
    · obtain ⟨x, hx⟩ := hgu n
      refine ⟨x, fun A B hAB hn ↦ samePoint_of_tendsto (v := pure n) (p := u n) ?_ (hx ▸ hy x) A B
        hAB hn⟩
      exact tendsto_pure_nhds u n
    · obtain ⟨q, f, hf, hq⟩ := SeqCompactSpace.tendsto_subseq (g ∘ s)
      obtain ⟨x, rfl⟩ := hgl (s ∘ f) q hq
      refine ⟨range f, infinite_range_of_injective hf.injective, x, fun A B hAB hA ↦ ?_⟩
      by_contra! hno
      -- Otherwise the limit belongs to the closures of both sets.
      have hB : g x ∈ closure (u '' B) := by
        rw [← closure_closure]
        refine mem_closure_of_frequently_of_tendsto ?_ hq
        refine frequently_atTop.mpr fun k ↦ ?_
        obtain ⟨_, ⟨m, rfl⟩, hm, hB⟩ := hno (f k)
        exact ⟨m, (hf.lt_iff_lt.mp hm).le, mem_closure_of_tendsto (hy (s (f m)))
          (mem_of_superset hB fun _ h ↦ mem_image_of_mem u h)⟩
      exact disjoint_left.mp hAB (mem_closure_of_tendsto (hy x)
        (mem_of_superset hA fun _ h ↦ mem_image_of_mem u h)) hB
  rcases h _ (isFar_closureFar u) y hfam z with ⟨x, hx⟩ | ⟨A, B, hAB⟩
  · exact eq_of_samePoint hz (hy x) hx ▸ (hg x).1
  · exact (not_isFreeSequenceOfPairs u A B hAB).elim

/-- If every splitting relation has a free sequence and sequentially compact families of
ultrafilters give all points unless there is a free sequence, then every countably tight compact
Hausdorff space is sequential. -/
theorem sequentialSpace_of_freeSequences (h : SplittingFarHasFreeSequence)
    (h' : SeqCompactPointsFull) [CompactSpace X] [T2Space X] [CountablyTightSpace X] :
    SequentialSpace X :=
  have := seqCompactSpace_of_splittingFarHasFreeSequence h (X := X)
  sequentialSpace_of_seqCompactPointsFull h'

end TopologyByExample
