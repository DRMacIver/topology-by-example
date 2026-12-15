/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.PSpaces

/-!
# A σ-compact P-space that is not weakly locally compact

The space `TopologyByExample.CocountableBlockSpace`.

The points are a special point `p`, roots `rₙ` (`n : ℕ`) and points `xₙ,ₜ` (`n : ℕ`, `t : ℝ`). A
set `U` is open when it contains the whole block `{xₙ,ₜ : t ∈ ℝ}` of every root `rₙ ∈ U`, and,
if `p ∈ U`, misses only countably many points `xₙ,ₜ`.

* Countable intersections of open sets are open, so this is a P-space.
* Every open set containing `rₙ` contains `{rₙ} ∪ {xₙ,ₜ}`, so that set is compact; together with
  `{p}` these countably many compact sets cover the space.
* `p` has no compact neighbourhood. If `p ∈ O ⊆ K` with `O` open, pick `xₘ,ₜₘ ∈ O` for every `m`
  (`O` misses only countably many points). The open sets
  `W_N = X \ {rₘ, xₘ,ₜₘ : m ≥ N}` increase and cover `X`, but no `W_N` contains `K`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The points of the space: a special point, the roots, and the block points. -/
inductive CocountableBlockSpace : Type
  /-- The special point, whose neighbourhoods are cocountable on block points. -/
  | p : CocountableBlockSpace
  /-- The root of the `n`th block. -/
  | root (n : ℕ) : CocountableBlockSpace
  /-- The `t`th point of the `n`th block. -/
  | pt (n : ℕ) (t : ℝ) : CocountableBlockSpace

namespace CocountableBlockSpace

/-- The block-point indices omitted by a set. -/
def missing (U : Set CocountableBlockSpace) : Set (ℕ × ℝ) := {x | pt x.1 x.2 ∉ U}

/-- Open sets contain the blocks of their roots, and are cocountable on block points if they
contain `p`. -/
instance instTopologicalSpace : TopologicalSpace CocountableBlockSpace where
  IsOpen U := (∀ n, root n ∈ U → ∀ t, pt n t ∈ U) ∧ (p ∈ U → (missing U).Countable)
  isOpen_univ := ⟨fun _ _ _ ↦ mem_univ _, fun _ ↦ by simp [missing]⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n h t ↦ ⟨hU.1 n h.1 t, hV.1 n h.2 t⟩, fun h ↦ ?_⟩
    refine ((hU.2 h.1).union (hV.2 h.2)).mono fun x hx ↦ ?_
    by_contra hc
    simp only [missing, mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hx ⟨hc.1, hc.2⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n h t ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := h
      exact ⟨U, hUS, (hS U hUS).1 n hU t⟩
    · obtain ⟨U, hUS, hU⟩ := h
      refine ((hS U hUS).2 hU).mono fun x hx ↦ ?_
      intro hxU
      exact hx ⟨U, hUS, hxU⟩

theorem isOpen_iff {U : Set CocountableBlockSpace} :
    IsOpen U ↔ (∀ n, root n ∈ U → ∀ t, pt n t ∈ U) ∧ (p ∈ U → (missing U).Countable) :=
  Iff.rfl

theorem pSpace : TopologyByExample.PSpace CocountableBlockSpace := by
  refine ⟨fun s ⟨T, hTo, hTc, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun n h t U hU ↦ (hTo U hU).1 n (h U hU) t, fun h ↦ ?_⟩
  refine (hTc.biUnion fun U hU ↦ (hTo U hU).2 (h U hU)).mono fun x hx ↦ ?_
  simp only [missing, mem_sInter, mem_ofPred_eq, not_forall] at hx
  obtain ⟨U, hU, hxU⟩ := hx
  exact mem_biUnion hU hxU

/-- A set containing a point `a` and contained in every open set containing `a` is compact. -/
theorem isCompact_of_subset_open {K : Set CocountableBlockSpace} {a : CocountableBlockSpace}
    (ha : a ∈ K)
    (h : ∀ U, IsOpen U → a ∈ U → K ⊆ U) : IsCompact K :=
  isCompact_of_finite_subcover fun U hU hcov ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha)
    exact ⟨{i}, by simpa using h _ (hU i) hi⟩

/-- The `n`th block with its root. -/
def block (n : ℕ) : Set CocountableBlockSpace := insert (root n) (range (pt n))

theorem isCompact_block (n : ℕ) : IsCompact (block n) := by
  refine isCompact_of_subset_open (mem_insert _ _) fun U hU hn ↦ ?_
  rintro _ (rfl | ⟨t, rfl⟩)
  · exact hn
  · exact hU.1 n hn t

instance : SigmaCompactSpace CocountableBlockSpace := by
  refine ⟨⟨fun k ↦ Nat.casesOn k {p} block, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩⟩
  · cases k with
    | zero => exact isCompact_singleton
    | succ n => exact isCompact_block n
  · rcases x with _ | n | ⟨n, t⟩
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨n + 1, mem_insert _ _⟩
    · exact mem_iUnion.mpr ⟨n + 1, mem_insert_of_mem _ ⟨t, rfl⟩⟩

theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace CocountableBlockSpace := by
  intro h
  obtain ⟨K, hK, hKp⟩ := h.exists_compact_mem_nhds p
  obtain ⟨O, hOK, hO, hpO⟩ := mem_nhds_iff.mp hKp
  have hC := hO.2 hpO
  have hr : ∀ m : ℕ, ∃ t : ℝ, pt m t ∈ O := by
    intro m
    by_contra hcon
    push Not at hcon
    exact Cardinal.not_countable_real
      ((hC.preimage (Prod.mk_right_injective m)).mono fun t _ ↦ hcon t)
  choose r hr using hr
  let W : ℕ → Set CocountableBlockSpace := fun N ↦ {x | ∀ m ≥ N, x ≠ root m ∧ x ≠ pt m (r m)}
  have hWo : ∀ N, IsOpen (W N) := by
    intro N
    refine ⟨fun n hn t m hm ↦ ⟨by simp, ?_⟩, fun _ ↦ ?_⟩
    · have : n ≠ m := fun h ↦ (hn m hm).1 (by rw [h])
      simp [this]
    · refine (countable_range fun m ↦ (m, r m)).mono fun x hx ↦ ?_
      simp only [missing, W, mem_ofPred_eq, not_forall, not_and_or, not_not] at hx
      obtain ⟨m, -, hm | hm⟩ := hx
      · exact absurd hm (by simp)
      · simp only [pt.injEq] at hm
        exact ⟨m, Prod.ext hm.1.symm hm.2.symm⟩
  have hcov : K ⊆ ⋃ N, W N := by
    intro x _
    refine mem_iUnion.mpr ?_
    rcases x with _ | n | ⟨n, t⟩
    · exact ⟨0, fun m _ ↦ ⟨by simp, by simp⟩⟩
    · exact ⟨n + 1, fun m hm ↦ ⟨by simp; omega, by simp⟩⟩
    · exact ⟨n + 1, fun m hm ↦ ⟨by simp, by simp; omega⟩⟩
  have hdir : Directed (· ⊆ ·) W := Monotone.directed_le fun a b hab x hx m hm ↦ hx m (hab.trans hm)
  obtain ⟨N, hN⟩ := hK.elim_directed_cover W hWo hcov hdir
  exact (hN (hOK (hr N)) N le_rfl).2 rfl

end CocountableBlockSpace

end TopologyByExample
