/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.StarClosedSets
import Mathlib.Tactic.TypeStar

/-!
# Locally finite open families in Katětov extensions

If a sequence of nonempty open sets is locally finite in the original
space, it acquires a cluster point in the extension. Disjointness gives
obstructions to sequential pseudocompactness and to strong star selections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.KatetovExtension

variable {X ι : Type*} [TopologicalSpace X]

private theorem disjoint_trace (p : KatetovTrace X) {U V : Set X}
    (hd : Disjoint U V) : Disjoint (insert (added p) (base '' U)) (base '' V) := by
  refine disjoint_left.mpr ?_
  rintro _ he ⟨x, hx, rfl⟩
  exact disjoint_left.mp hd (by simpa using he) hx

private theorem not_sequentialLimit (V : ℕ → Set X) (ho : ∀ n, IsOpen (V n))
    (hd : ∀ n m, n ≠ m → Disjoint (V n) (V m)) (p : KatetovTrace X)
    (h : ∀ W ∈ 𝓝 (added p), ∀ᶠ n in atTop, (W ∩ base '' V n).Nonempty) : False := by
  let E := ⋃ n : ℕ, V (2 * n)
  have he : IsOpen E := isOpen_iUnion fun _ ↦ ho _
  by_cases hm : E ∈ p.sets
  · obtain ⟨N, hn⟩ := eventually_atTop.mp
      (h _ ((open_insert hm).mem_nhds (mem_insert _ _)))
    have dis : Disjoint E (V (2 * N + 1)) :=
      disjoint_iUnion_left.mpr fun n ↦ hd _ _ (by omega)
    exact (hn (2 * N + 1) (by omega)).ne_empty (disjoint_iff_inter_eq_empty.mp
      (disjoint_trace p dis))
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    (h _ ((open_insert (p.exterior he hm)).mem_nhds (mem_insert _ _)))
  have dis : Disjoint (closure E)ᶜ (V (2 * N)) :=
    disjoint_left.mpr fun _ hc hv ↦ hc (subset_closure (mem_iUnion.mpr ⟨N, hv⟩))
  exact (hn (2 * N) (by omega)).ne_empty (disjoint_iff_inter_eq_empty.mp
    (disjoint_trace p dis))

/-- A locally finite sequence can be shrunk along a subsequence to disjoint open sets. -/
private theorem shrink {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n))
    (hn : ∀ n, (U n).Nonempty) (hl : LocallyFinite U) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n)) ∧ (∀ n, (V n).Nonempty) ∧ LocallyFinite V ∧
      ∀ n m, n ≠ m → Disjoint (V n) (V m) := by
  have step (n : ℕ) : ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ W ⊆ U n ∧
      ∃ N > n, ∀ k ≥ N, Disjoint W (U k) := by
    obtain ⟨x, hx⟩ := hn n
    obtain ⟨D, hd, hf⟩ := hl x
    obtain ⟨W, hw, hwo, hx'⟩ := mem_nhds_iff.mp (inter_mem hd ((ho n).mem_nhds hx))
    obtain ⟨b, hb⟩ := hf.bddAbove
    refine ⟨W, hwo, ⟨x, hx'⟩, hw.trans inter_subset_right, max b n + 1, by omega, ?_⟩
    intro k hk
    exact disjoint_left.mpr fun y hy hm ↦ (show b < k by omega).not_ge
      (hb (show (U k ∩ D).Nonempty from ⟨y, hm, (hw hy).1⟩))
  choose W hw he hs N hn hd using step
  let φ : ℕ → ℕ := Nat.rec 0 fun _ k ↦ N k
  have hp : StrictMono φ := strictMono_nat_of_lt_succ fun _ ↦ hn _
  have hlt {n m : ℕ} (h : n < m) : Disjoint (W (φ n)) (W (φ m)) :=
    (hd _ _ (hp.monotone (show n + 1 ≤ m from h))).mono_right (hs _)
  refine ⟨W ∘ φ, fun _ ↦ hw _, fun _ ↦ he _, ?_, fun n m h ↦ ?_⟩
  · exact (hl.comp_injective hp.injective).subset fun n ↦ hs _
  exact (lt_or_gt_of_ne h).elim (fun e ↦ hlt e) fun e ↦ (hlt e).symm

/-- Sequential pseudocompactness of the extension requires feeble compactness of the base. -/
theorem feeblyCompact_of_sequentiallyPseudocompact
    (h : SequentiallyPseudocompactSpace (KatetovExtension X)) : FeeblyCompactSpace X := by
  refine FeeblyCompactSpace.iff_locallyFinite.mpr fun U hl ho ↦ ?_
  by_contra hn
  let e := Set.Infinite.natEmbedding _ hn
  obtain ⟨V, hv, he, hd, hp⟩ := shrink (fun n ↦ ho (e n)) (fun n ↦ (e n).property)
    (hl.comp_injective (Subtype.val_injective.comp e.injective))
  obtain ⟨x | p, φ, hφ, hx⟩ := h (fun n ↦ base '' V n)
    (fun n ↦ embedding.isOpenMap _ (hv n)) (fun n ↦ (he n).image _)
  · obtain ⟨W, hw, hf⟩ := (hd.comp_injective hφ.injective) x
    refine (hf.not_infinite (Nat.frequently_atTop_iff_infinite.mp ?_)).elim
    refine (hx _ (embedding.isOpenMap.image_mem_nhds hw)).frequently.mono ?_
    rintro n ⟨_, hy, y, hm, rfl⟩
    exact ⟨y, hm, embedding.injective.mem_set_image.mp hy⟩
  exact (not_sequentialLimit (V ∘ φ) (fun _ ↦ hv _)
    (fun _ _ hne ↦ hp _ _ (hφ.injective.ne hne)) p hx).elim

private theorem trace_of_family {W : Set X} (ho : IsOpen W)
    (h : ∃ U : ℕ → Set X, LocallyFinite U ∧ ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ W) :
    ∃ p : KatetovTrace X, W ∈ p.sets := by
  obtain ⟨U, hl, hu⟩ := h
  obtain ⟨x | p, hx⟩ := (FeeblyCompactSpace.of_quasiHClosed quasiHClosed)
    (fun n ↦ base '' U n) (fun n ↦ embedding.isOpenMap _ (hu n).1)
    (fun n ↦ (hu n).2.1.image _)
  · obtain ⟨V, hv, hf⟩ := hl x
    refine (hf.not_infinite (Nat.frequently_atTop_iff_infinite.mp ?_)).elim
    refine (hx _ (embedding.isOpenMap.image_mem_nhds hv)).mono ?_
    rintro n ⟨_, hy, y, hm, rfl⟩
    exact ⟨y, hm, embedding.injective.mem_set_image.mp hy⟩
  refine ⟨p, ?_⟩
  by_contra hn
  have he := p.exterior ho hn
  obtain ⟨n, hm⟩ := (hx _ ((open_insert he).mem_nhds (mem_insert _ _))).exists
  have hd : Disjoint (closure W)ᶜ (U n) :=
    disjoint_left.mpr fun _ hc hu' ↦ hc (subset_closure ((hu n).2.2 hu'))
  exact hm.ne_empty (disjoint_iff_inter_eq_empty.mp (disjoint_trace p hd))

/-- A strongly star-Lindelöf extension has at most countably many disjoint open
sets supporting locally finite sequences of nonempty open sets in the base. -/
theorem countable_of_stronglyStarLindelof (h : StarCover.StronglyStarLindelof (KatetovExtension X))
    (W : ι → Set X) (ho : ∀ i, IsOpen (W i))
    (hd : ∀ i j, i ≠ j → Disjoint (W i) (W j))
    (hl : ∀ i, ∃ U : ℕ → Set X, LocallyFinite U ∧
      ∀ n, IsOpen (U n) ∧ (U n).Nonempty ∧ U n ⊆ W i) : Countable ι := by
  choose p hp using fun i ↦ trace_of_family (ho i) (hl i)
  let f (i : ι) := added (p i)
  have hi : Function.Injective f := by
    intro i j he
    have he' : p i = p j := added.inj he
    have hm : W i ∈ (p j).sets := he' ▸ hp i
    by_contra hn
    obtain ⟨x, hx, hy⟩ := Filter.nonempty_of_mem
      (inter_mem ((p j).mem_iff.mp hm).2 ((p j).mem_iff.mp (hp j)).2)
    exact disjoint_left.mp (hd i j hn) hx hy
  let V (i : ι) := insert (f i) (base '' W i)
  obtain ⟨A, ha, hh⟩ := StarCover.PointStar.hit_discrete (b := .countable) h
    embedding.isOpen_range.isClosed_compl discrete_remainder hi (fun i ↦ by simp [f])
    V (fun i ↦ open_insert (hp i)) (fun _ ↦ mem_insert _ _)
  choose g hg hm using hh
  have hg' : Function.Injective g := by
    intro i j he
    by_contra hn
    have hv : g i ∈ V j := he.symm ▸ hm j
    rcases hv with hfj | hx
    · apply hn
      apply hi
      have hf : f j ∈ V i := hfj ▸ hm i
      symm
      simpa [V, f] using hf
    exact disjoint_left.mp (disjoint_trace (p i) (hd i j hn)) (hm i) hx
  exact countable_univ_iff.mp (((show A.Countable from ha).preimage hg').mono fun i _ ↦ hg i)

end TopologyByExample.KatetovExtension
