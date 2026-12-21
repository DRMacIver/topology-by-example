/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathPieces
public import TopologyByExample.Theorems.BlockTip
public import TopologyByExample.Theorems.PathBlocks
import Mathlib.Topology.Subpath
import Mathlib.Topology.Order.IsLUB
import Mathlib.Topology.Order.Compact

/-!
# Paths in the extension by a block point

At the first visit to the new point, take subpaths with distinct endpoints
approaching the visit from the left, as in the coloured extension. These
subpaths form a single test. Infinitely many of them must meet a particular
block, whereas the closure of that block misses a neighbourhood of the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.BlockTip

variable {X : Type} [TopologicalSpace X]

/-- A path to the new point in a one-point extension contains a sequence of
subpaths in the original space with distinct endpoints tending to the new point
regardless of where one evaluates them. -/
theorem shrinking_paths {Z : Type} [TopologicalSpace Z] [T1Space Z] {i : X → Z}
    (hi : IsEmbedding i) {z : Z} (hz : (range i)ᶜ = {z})
    {a : Z} (ha : a ∈ range i) (p : Path a z) :
    ∃ q : Tests X, ∀ φ : ℕ → ℕ, StrictMono φ → ∀ v : ℕ → I,
      Tendsto (fun n ↦ i ((q (φ n)).val (v n))) atTop (𝓝 z) := by
  have hs : IsClosed (p ⁻¹' {z}) := isClosed_singleton.preimage p.continuous
  obtain ⟨t, ht, hmin⟩ := hs.isCompact.exists_isLeast ⟨1, p.target⟩
  change p t = z at ht
  have hpos : 0 < t := by
    refine lt_of_le_of_ne unitInterval.nonneg' fun he ↦ ?_
    have haz : a = z := p.source.symm.trans ((congrArg p he).trans ht)
    have h : a ∈ (range i)ᶜ := by rw [hz]; exact haz
    exact h ha
  have hmem (s : I) (h : s < t) : p s ∈ range i := by
    by_contra hn
    have hnot : p s ∈ (range i)ᶜ := hn
    rw [hz] at hnot
    exact h.not_ge (hmin (show s ∈ p ⁻¹' {z} from hnot))
  obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictMono_tendsto' hpos
  have hpt : Tendsto p (𝓝 t) (𝓝 z) := by simpa only [ht] using p.continuous.tendsto t
  have hl := hpt.comp hlim
  have step (n : ℕ) : ∃ q : {g : C(I, X) // g 0 ≠ g 1},
      ∀ v, i (q.val v) ∈ p '' Ico (u n) t := by
    have hn : z ∈ ({p (u n)} : Set Z)ᶜ := by
      intro h
      exact (hu n).2.not_ge (hmin (show u n ∈ p ⁻¹' {z} from Eq.symm h))
    obtain ⟨m, hm, hm'⟩ := ((hlim.eventually (lt_mem_nhds (hu n).2)).and
      (hl.eventually (isClosed_singleton.isOpen_compl.eventually_mem hn))).exists
    let q := p.subpath (u n) (u m)
    have hr : range q ⊆ p '' Ico (u n) t := by
      rw [show range q = p '' Icc (u n) (u m) from p.range_subpath_of_le _ _ hm.le]
      exact image_mono fun _ h ↦ ⟨h.1, h.2.trans_lt (hu m).2⟩
    have hq : range q ⊆ range i := hr.trans (image_subset_iff.mpr fun s h ↦ hmem s h.2)
    choose g hg using fun v : I ↦ hq (mem_range_self v)
    have cg : Continuous g := hi.continuous_iff.mpr (by
      rw [show i ∘ g = q from funext hg]
      exact q.continuous)
    have h0 : i (g 0) = p (u n) := (hg _).trans q.source
    have h1 : i (g 1) = p (u m) := (hg _).trans q.target
    have h : g 0 ≠ g 1 := fun he ↦ hm' (h1.symm.trans ((congrArg i he.symm).trans h0))
    exact ⟨⟨⟨g, cg⟩, h⟩, fun v ↦ hr ⟨v, (hg v).symm⟩⟩
  choose q hq using step
  refine ⟨q, fun φ hφ v ↦ ?_⟩
  choose s h he using fun n ↦ hq (φ n) (v n)
  have hst : Tendsto s atTop (𝓝 t) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le (hlim.comp hφ.tendsto_atTop) tendsto_const_nhds
      (fun n ↦ (h n).1) (fun n ↦ (h n).2.le)
  exact (hpt.comp hst).congr he

variable [T1Space X] (c : X → Tests X ⊕ X)
  (hf : ∀ b, (c '' closure (c ⁻¹' {b})).Finite)
  (hc : ∀ q : Tests X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, ∃ t, c ((q (φ n)).val t) = Sum.inl q)

include hf hc

/-- The block corresponding to the sequence of subpaths obstructs a first visit
to the added point. -/
theorem not_joined_tip {a : Space c} (ha : a ∈ range (old c)) : ¬ Joined a (tip c) := by
  rintro ⟨p⟩
  obtain ⟨q, hq⟩ := shrinking_paths (old_embedding c).isEmbedding (compl_range_old c) ha p
  obtain ⟨φ, hφ, hv⟩ := hc q
  choose v he using hv
  have hclosed := isClosed_old c isClosed_closure (hf (Sum.inl q))
  have hn : tip c ∉ old c '' closure (c ⁻¹' {Sum.inl q}) := by
    rintro ⟨x, _, hx⟩
    exact old_ne_tip c x hx
  obtain ⟨n, h⟩ := ((hq φ hφ v).eventually (hclosed.isOpen_compl.eventually_mem hn)).exists
  exact h (mem_image_of_mem _ (subset_closure (he n)))

/-- A path stays in the same piece as its initial point. -/
theorem path_mem {a b : Space c} (h : Joined a b) :
    a ∈ range (old c) ↔ b ∈ range (old c) := by
  have forward {x y : Space c} (hxy : Joined x y) (hx : x ∈ range (old c)) :
      y ∈ range (old c) := by
    by_contra hy
    have he : y ∈ (range (old c))ᶜ := hy
    rw [compl_range_old, mem_singleton_iff] at he
    exact not_joined_tip c hf hc hx (he ▸ hxy)
  exact ⟨forward h, forward h.symm⟩

/-- The new singleton path component preserves asphericity. -/
theorem aspherical [AsphericalSpace X] : AsphericalSpace (Space c) := by
  have := contractible c
  exact PathPieces.aspherical (old_embedding c).isEmbedding (fun _ _ ↦ path_mem c hf hc)

/-- Torsion-freeness passes back to the original space. -/
theorem torsionFree [TorsionFreeFundamentalGroupSpace (Space c)] :
    TorsionFreeFundamentalGroupSpace X :=
  PathPieces.torsionFree (old_embedding c).isEmbedding (fun _ _ ↦ path_mem c hf hc)

end TopologyByExample.BlockTip
