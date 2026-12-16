/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Set.Card
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Sober
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.OrderAndOrdinal.Bundle04`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.OmegaOneBlocks
section _Consolidated_001

/-!
# A rigid sequentially compact space that is not weakly locally compact

For each `n : ℕ` let the block `Bₙ` be the well-order `ω₁ · (n + 1)`, realised as the pairs
`(i, α)` of `ℕ ×ₗ ω₁` with `i ≤ n`, carrying the topology whose open sets are the down-sets. Let
`X` be the disjoint union of the blocks together with one more point `∞` whose neighbourhoods
contain all but finitely many whole blocks. Then:

* `X` is sequentially compact: a sequence either takes the value `∞` infinitely often, or meets
  some block infinitely often (and those terms, being countably many, are bounded in that block,
  hence converge to any upper bound), or meets infinitely many blocks (and then a subsequence
  converges to `∞`).
* `X` is not weakly locally compact: a compact neighbourhood of `∞` would contain a whole block,
  which is closed and not compact.
* `X` is rigid: a homeomorphism preserves the specialisation order. The point `∞` is the only
  point comparable with no other point, so it is fixed; well-founded induction then shows that
  every point keeps its position `(i, α)`, and comparing the tops of the blocks shows that it
  keeps its block.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OmegaOneBlocks

/-- The ordered set `ℕ ×ₗ ω₁` in which the blocks live. -/
abbrev L : Type := ℕ ×ₗ OmegaOne

/-- An element of a block: a block index `n` and a position in `L` whose first coordinate is at
most `n`. -/
def Q : Type := {q : ℕ × L // (ofLex q.2).1 ≤ q.1}

/-- The points of the space: the extra point `inf` and the elements of the blocks. -/
inductive Pt : Type
  | inf
  | pt (q : Q)

namespace Pt

/-- Two elements of the same block, the first below the second. -/
def Below (q q' : Q) : Prop := q.val.1 = q'.val.1 ∧ q.val.2 ≤ q'.val.2

/-- The topology: down-sets within blocks, and neighbourhoods of `inf` contain all but finitely
many blocks. -/
instance : TopologicalSpace Pt where
  IsOpen U := (∀ q q' : Q, Below q' q → pt q ∈ U → pt q' ∈ U) ∧
    (inf ∈ U → ∃ N, ∀ q : Q, N ≤ q.val.1 → pt q ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun q q' hb h ↦ ⟨hs.1 q q' hb h.1, ht.1 q q' hb h.2⟩, fun h ↦ ?_⟩
    obtain ⟨N, hN⟩ := hs.2 h.1
    obtain ⟨M, hM⟩ := ht.2 h.2
    exact ⟨max N M, fun q hq ↦ ⟨hN q (le_of_max_le_left hq), hM q (le_of_max_le_right hq)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun q q' hb ⟨s, hsS, hs⟩ ↦ ⟨s, hsS, (hS s hsS).1 q q' hb hs⟩, fun ⟨s, hsS, hs⟩ ↦ ?_⟩
    obtain ⟨N, hN⟩ := (hS s hsS).2 hs
    exact ⟨N, fun q hq ↦ ⟨s, hsS, hN q hq⟩⟩

/-- The open sets. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ (∀ q q' : Q, Below q' q → pt q ∈ U → pt q' ∈ U) ∧
    (inf ∈ U → ∃ N, ∀ q : Q, N ≤ q.val.1 → pt q ∈ U) := Iff.rfl

/-- The down-set of an element of a block. -/
def down (q : Q) : Set Pt := {z | ∃ q', Below q' q ∧ z = pt q'}

/-- Down-sets of block elements are open. -/
theorem isOpen_down (q : Q) : IsOpen (down q) := by
  refine ⟨fun r r' hb ⟨q', hq', e⟩ ↦ ?_, fun ⟨_, _, e⟩ ↦ Pt.noConfusion e⟩
  cases e
  exact ⟨r', ⟨hb.1.trans hq'.1, hb.2.trans hq'.2⟩, rfl⟩

/-- The point `inf` together with the blocks of index above `N`. -/
def tail (N : ℕ) : Set Pt := {z | z = inf ∨ ∃ q : Q, N < q.val.1 ∧ z = pt q}

/-- The tails are open. -/
theorem isOpen_tail (N : ℕ) : IsOpen (tail N) := by
  refine ⟨fun r r' hb h ↦ ?_, fun _ ↦ ⟨N + 1, fun q hq ↦ Or.inr ⟨q, hq, rfl⟩⟩⟩
  rcases h with e | ⟨q, hq, e⟩
  · exact Pt.noConfusion e
  · cases e
    exact Or.inr ⟨r', hb.1 ▸ hq, rfl⟩

/-- Block elements are determined by their block and position. -/
theorem q_ext {q q' : Q} (h1 : q.val.1 = q'.val.1) (h2 : q.val.2 = q'.val.2) : q = q' :=
  Subtype.ext (Prod.ext h1 h2)

/-- The specialisation order: distinct points are comparable only within a block. -/
theorem specializes_iff {x y : Pt} :
    x ⤳ y ↔ x = y ∨ ∃ q q', Below q q' ∧ x = pt q ∧ y = pt q' := by
  constructor
  · intro h
    rw [specializes_iff_forall_open] at h
    cases y with
    | inf =>
      cases x with
      | inf => exact Or.inl rfl
      | pt q =>
        rcases h (tail q.val.1) (isOpen_tail _) (Or.inl rfl) with e | ⟨r, hr, e⟩
        · exact Pt.noConfusion e
        · cases e
          exact absurd hr (lt_irrefl _)
    | pt q' =>
      obtain ⟨q, hq, e⟩ := h (down q') (isOpen_down q') ⟨q', ⟨rfl, le_rfl⟩, rfl⟩
      exact Or.inr ⟨q, q', hq, e, rfl⟩
  · rintro (rfl | ⟨q, q', hb, rfl, rfl⟩)
    · exact specializes_rfl
    · exact specializes_iff_forall_open.2 fun U hU h ↦ hU.1 q' q hb h

/-- Within a block, the order is linear. -/
theorem below_total {q q' : Q} (h : q.val.1 = q'.val.1) : Below q q' ∨ Below q' q := by
  rcases le_total q.val.2 q'.val.2 with h' | h'
  · exact Or.inl ⟨h, h'⟩
  · exact Or.inr ⟨h.symm, h'⟩

/-- The block index of a point (`0` for `inf`). -/
def blk : Pt → ℕ
  | inf => 0
  | pt q => q.val.1

/-- The position of a point in `L` (an arbitrary value for `inf`). -/
def el : Pt → L
  | inf => toLex (0, ⊥)
  | pt q => q.val.2

/-! ### Rigidity -/

section Rigid

variable (h : Pt ≃ₜ Pt)

/-- Homeomorphisms preserve the specialisation order. -/
theorem map_specializes_iff {x y : Pt} : h x ⤳ h y ↔ x ⤳ y := h.isInducing.specializes_iff

/-- A homeomorphism fixes `inf`. -/
theorem map_inf : h inf = inf := by
  by_contra hne
  obtain ⟨q, hq⟩ : ∃ q, h inf = pt q := by
    cases e : h inf with
    | inf => exact absurd e hne
    | pt q => exact ⟨q, rfl⟩
  have hq' : (ofLex q.val.2).1 ≤ q.val.1 := q.property
  let r : Q := ⟨(q.val.1, toLex ((ofLex q.val.2).1, Order.succ (ofLex q.val.2).2)), hq'⟩
  have hb : Below q r := ⟨rfl, Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, (Order.le_succ _)⟩)⟩
  have hne' : q ≠ r := by
    intro e
    have := congrArg (fun q : Q ↦ (ofLex q.val.2).2) e
    exact (Order.lt_succ (ofLex q.val.2).2).ne this
  have hs : h inf ⤳ h (h.symm (pt r)) := by
    rw [Homeomorph.apply_symm_apply, hq]
    exact specializes_iff.2 (Or.inr ⟨q, r, hb, rfl, rfl⟩)
  rw [map_specializes_iff] at hs
  rcases specializes_iff.1 hs with e | ⟨_, _, _, e, _⟩
  · have : h inf = pt r := by rw [e, Homeomorph.apply_symm_apply]
    rw [hq] at this
    exact hne' (Pt.pt.inj this)
  · exact Pt.noConfusion e

/-- A homeomorphism does not send a block element to `inf`. -/
theorem map_pt_ne_inf (q : Q) : h (pt q) ≠ inf := by
  intro e
  rw [← map_inf h] at e
  exact Pt.noConfusion (h.injective e)

/-- A homeomorphism sends block elements to block elements. -/
theorem exists_map_pt (q : Q) : ∃ r, h (pt q) = pt r := by
  cases e : h (pt q) with
  | inf => exact absurd e (map_pt_ne_inf h q)
  | pt r => exact ⟨r, rfl⟩

/-- Distinct comparable points of a block are strictly ordered. -/
theorem below_lt {q q' : Q} (hb : Below q q') (hne : q ≠ q') : q.val.2 < q'.val.2 :=
  lt_of_le_of_ne hb.2 fun e ↦ hne (q_ext hb.1 e)

/-- A homeomorphism preserves the position of every point. -/
theorem el_map (x : L) : ∀ q : Q, q.val.2 = x → el (h (pt q)) = x := by
  induction x using WellFoundedLT.induction with
  | _ x ih =>
  intro q hqx
  obtain ⟨r, hr⟩ := exists_map_pt h q
  rw [hr]
  change r.val.2 = x
  -- every position below `x` is below `r`
  have hge : ∀ x' < x, x' < r.val.2 := by
    intro x' hx'
    have hx'q : (ofLex x').1 ≤ q.val.1 :=
      (Prod.Lex.le_iff'.1 hx'.le).1.trans (hqx ▸ q.property)
    let q' : Q := ⟨(q.val.1, x'), hx'q⟩
    have hb : Below q' q := ⟨rfl, hqx ▸ hx'.le⟩
    have hs : h (pt q') ⤳ h (pt q) := (map_specializes_iff h).2
      (specializes_iff.2 (Or.inr ⟨q', q, hb, rfl, rfl⟩))
    obtain ⟨r', hr'⟩ := exists_map_pt h q'
    have hel : r'.val.2 = x' := by
      have := ih x' hx' q' rfl
      rwa [hr'] at this
    rw [hr', hr] at hs
    rcases specializes_iff.1 hs with e | ⟨a, b, hab, ea, eb⟩
    · have := h.injective (hr'.trans (e.trans hr.symm))
      have := congrArg (fun z ↦ el z) this
      simp only [el] at this
      exact ((ne_of_lt hx') (this.trans hqx)).elim
    · cases ea
      cases eb
      have hne : r' ≠ r := fun e ↦ by
        have := h.injective (hr'.trans (congrArg pt e |>.trans hr.symm))
        have := congrArg (fun z ↦ el z) this
        simp only [el] at this
        exact (ne_of_lt hx') (this.trans hqx)
      exact hel ▸ below_lt hab hne
  refine le_antisymm ?_ (not_lt.1 fun hlt ↦ lt_irrefl _ (hge _ hlt))
  -- no position strictly between: pull back with the inverse
  refine not_lt.1 fun hlt ↦ ?_
  have hxr : (ofLex x).1 ≤ r.val.1 := (Prod.Lex.le_iff'.1 hlt.le).1.trans r.property
  let r'' : Q := ⟨(r.val.1, x), hxr⟩
  have hb : Below r'' r := ⟨rfl, hlt.le⟩
  have hs : h.symm (pt r'') ⤳ h.symm (pt r) := (map_specializes_iff h.symm).2
    (specializes_iff.2 (Or.inr ⟨r'', r, hb, rfl, rfl⟩))
  have hsymm : h.symm (pt r) = pt q := by rw [← hr, Homeomorph.symm_apply_apply]
  rw [hsymm] at hs
  rcases specializes_iff.1 hs with e | ⟨a, b, hab, ea, eb⟩
  · have : pt r'' = pt r := by
      rw [← Homeomorph.apply_symm_apply h (pt r''), e, hr]
    have := congrArg (fun z ↦ el z) this
    simp only [el, r''] at this
    exact (ne_of_lt hlt) this
  · cases eb
    have hne : a ≠ q := by
      intro e
      rw [e] at ea
      have : pt r'' = pt r := by
        rw [← Homeomorph.apply_symm_apply h (pt r''), ea, hr]
      have := congrArg (fun z ↦ el z) this
      simp only [el, r''] at this
      exact (ne_of_lt hlt) this
    have hlt' : a.val.2 < x := hqx ▸ below_lt hab hne
    have := ih a.val.2 hlt' a rfl
    rw [← ea, Homeomorph.apply_symm_apply] at this
    simp only [el, r''] at this
    exact lt_irrefl _ (this ▸ hlt')

/-- Comparable points of a block are mapped into a common block. -/
theorem blk_map_eq {q q' : Q} (hq : q.val.1 = q'.val.1) : blk (h (pt q)) = blk (h (pt q')) := by
  obtain ⟨r, hr⟩ := exists_map_pt h q
  obtain ⟨r', hr'⟩ := exists_map_pt h q'
  rw [hr, hr']
  rcases below_total hq with hb | hb
  · have hs := (map_specializes_iff h).2 (specializes_iff.2 (Or.inr ⟨q, q', hb, rfl, rfl⟩))
    rw [hr, hr'] at hs
    rcases specializes_iff.1 hs with e | ⟨a, b, hab, ea, eb⟩
    · rw [e]
    · cases ea; cases eb; exact hab.1
  · have hs := (map_specializes_iff h).2 (specializes_iff.2 (Or.inr ⟨q', q, hb, rfl, rfl⟩))
    rw [hr, hr'] at hs
    rcases specializes_iff.1 hs with e | ⟨a, b, hab, ea, eb⟩
    · rw [e]
    · cases ea; cases eb; exact hab.1.symm

/-- The top part of block `n`. -/
def top (n : ℕ) : Q := ⟨(n, toLex (n, ⊥)), le_rfl⟩

/-- The block of the image of block `n` has index at least `n`. -/
theorem le_blk_map (q : Q) : q.val.1 ≤ blk (h (pt q)) := by
  have e1 := blk_map_eq h (q := q) (q' := top q.val.1) rfl
  have e2 := el_map h _ (top q.val.1) rfl
  obtain ⟨r, hr⟩ := exists_map_pt h (top q.val.1)
  rw [e1, hr]
  rw [hr] at e2
  have := r.property
  simp only [el] at e2
  rw [e2] at this
  exact this

end Rigid

/-- The space is rigid. -/
theorem rigidSpace : RigidSpace Pt := by
  refine ⟨fun h ↦ Homeomorph.ext fun z ↦ ?_⟩
  cases z with
  | inf => exact map_inf h
  | pt q =>
    obtain ⟨r, hr⟩ := exists_map_pt h q
    have h1 : q.val.1 ≤ r.val.1 := by have := le_blk_map h q; rwa [hr] at this
    have h2 : r.val.1 ≤ q.val.1 := by
      have := le_blk_map h.symm r
      rwa [← hr, Homeomorph.symm_apply_apply] at this
    have h3 : r.val.2 = q.val.2 := by
      have := el_map h q.val.2 q rfl
      rwa [hr] at this
    change h (pt q) = pt q
    rw [hr, q_ext (le_antisymm h2 h1) h3]

/-! ### Not weakly locally compact -/

/-- A block, as a set of points. -/
def block (n : ℕ) : Set Pt := {z | ∃ q : Q, q.val.1 = n ∧ z = pt q}

/-- Every block is closed. -/
theorem isClosed_block (n : ℕ) : IsClosed (block n) := by
  refine ⟨⟨fun q q' hb h hq' ↦ h ?_, fun hinf ↦ ⟨n + 1, fun q hq hqb ↦ ?_⟩⟩⟩
  · obtain ⟨r, hr, e⟩ := hq'
    cases e
    exact ⟨q, hb.1 ▸ hr, rfl⟩
  · obtain ⟨r, hr, e⟩ := hqb
    cases e
    omega

/-- No block is compact. -/
theorem not_isCompact_block (n : ℕ) : ¬ IsCompact (block n) := by
  intro hK
  let c : OmegaOne → Q := fun α ↦ ⟨(n, toLex (n, α)), le_rfl⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun α ↦ down (c α)) (fun α ↦ isOpen_down _)
    (by
      rintro z ⟨q, rfl, rfl⟩
      refine mem_iUnion.2 ⟨(ofLex q.val.2).2, q, ⟨rfl, ?_⟩, rfl⟩
      refine Prod.Lex.toLex_le_toLex.2 ?_
      rcases lt_or_eq_of_le q.property with h | h
      · exact Or.inl h
      · exact Or.inr ⟨h, le_rfl⟩)
  obtain ⟨β, hβ⟩ := (t.finite_toSet.bddAbove : BddAbove (t : Set OmegaOne))
  let q : Q := c (Order.succ β)
  obtain ⟨α, hα, r, ⟨_, hr⟩, e⟩ := mem_iUnion₂.1 (ht ⟨q, rfl, rfl⟩)
  cases e
  have h1 : Order.succ β ≤ α := by
    rcases Prod.Lex.toLex_le_toLex.1 hr with h | h
    · exact absurd h (lt_irrefl _)
    · exact h.2
  exact (Order.lt_succ β).not_ge (h1.trans (hβ hα))

/-- The space is not weakly locally compact: `inf` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Pt := by
  intro hW
  obtain ⟨K, hK, hKn⟩ := hW.exists_compact_mem_nhds inf
  obtain ⟨U, hUK, hU, hinf⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN⟩ := hU.2 hinf
  have hsub : block N ⊆ K := by
    rintro z ⟨q, hq, rfl⟩
    exact hUK (hN q hq.ge)
  have := hK.of_isClosed_subset (isClosed_block N) hsub
  exact not_isCompact_block N this

/-! ### Sequential compactness -/

/-- A sequence below a block element converges to it. -/
theorem tendsto_pt_of_below {f : ℕ → Pt} (q : Q) (hf : ∀ k, ∃ r, Below r q ∧ f k = pt r) :
    Tendsto f atTop (𝓝 (pt q)) := by
  refine tendsto_nhds.2 fun U hU hq ↦ Eventually.of_forall fun k ↦ ?_
  obtain ⟨r, hr, e⟩ := hf k
  rw [e]
  exact hU.1 q r hr hq

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Pt := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h1 : ∃ᶠ k in atTop, x k = inf
  · obtain ⟨φ, hφ, hx⟩ := extraction_of_frequently_atTop h1
    refine ⟨inf, mem_univ _, φ, hφ, ?_⟩
    simp only [Function.comp_def, hx]
    exact tendsto_const_nhds
  by_cases h2 : ∃ n, ∃ᶠ k in atTop, ∃ q : Q, q.val.1 = n ∧ x k = pt q
  · obtain ⟨n, hn⟩ := h2
    obtain ⟨φ, hφ, hx⟩ := extraction_of_frequently_atTop hn
    choose q hqn hq using hx
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun k ↦ (ofLex (q k).val.2).2)
    let t : Q := ⟨(n, toLex (n, β)), le_rfl⟩
    refine ⟨pt t, mem_univ _, φ, hφ, tendsto_pt_of_below t fun k ↦ ⟨q k, ⟨hqn k, ?_⟩, hq k⟩⟩
    refine Prod.Lex.toLex_le_toLex.2 ?_
    rcases lt_or_eq_of_le ((q k).property.trans (hqn k).le) with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hβ ⟨k, rfl⟩⟩
  push Not at h1 h2
  have h3 : ∀ N, ∃ᶠ k in atTop, ∃ q : Q, N ≤ q.val.1 ∧ x k = pt q := by
    intro N
    refine Eventually.frequently ?_
    have hall : ∀ᶠ k in atTop, ∀ n ∈ Finset.range N, ¬ ∃ q : Q, q.val.1 = n ∧ x k = pt q :=
      (Finset.eventually_all _).2 fun n _ ↦ (h2 n).mono fun k hk ↦ by push Not; exact hk
    filter_upwards [h1, hall] with k hk hk'
    cases e : x k with
    | inf => exact absurd e hk
    | pt q =>
      refine ⟨q, not_lt.1 fun hlt ↦ hk' q.val.1 (Finset.mem_range.2 hlt) ⟨q, rfl, e⟩, rfl⟩
  obtain ⟨φ, hφ, hx⟩ := extraction_forall_of_frequently h3
  refine ⟨inf, mem_univ _, φ, hφ, tendsto_nhds.2 fun U hU hinf ↦ ?_⟩
  obtain ⟨N, hN⟩ := hU.2 hinf
  refine eventually_atTop.2 ⟨N, fun k hk ↦ ?_⟩
  obtain ⟨q, hq, e⟩ := hx k
  change x (φ k) ∈ U
  rw [e]
  exact hN q (hk.trans hq)

end Pt

end TopologyByExample.OmegaOneBlocks

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.OmegaOneEventualSuccessors
section _Consolidated_002

/-!
# The countable ordinals with eventually-successor open sets

The space is the set of countable ordinals; its open sets are the sets open in the order
topology that, when nonempty, contain every successor ordinal above some countable ordinal.

* Any two nonempty open sets meet, and points are closed, so the whole space is an irreducible
  closed set without a generic point: the space is not sober.
* Open sets are open in the order topology, which is countably compact, so countable open covers
  have finite subcovers and the space is countably paracompact.
* A compact set is bounded: its non-successor points are bounded, by the cover by the sets of
  successor ordinals together with an initial segment; and an increasing sequence of successor
  points above that bound has a limit outside the set, which yields an open cover without a
  finite subcover. Each closed initial segment `[0, γ]` carries its order topology and is closed,
  so a compact subset of the square lies in a compact Hausdorff closed subspace `[0, γ]²` and is
  closed.

The declarations are in the namespace `TopologyByExample.OmegaOneEventualSuccessors`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OmegaOneEventualSuccessors

/-- A countable ordinal is a successor point if it is the successor of some ordinal. -/
def IsSuccPt (x : OmegaOne) : Prop := ∃ y, Order.succ y = x

/-- Successor points are isolated in the order topology. -/
theorem isOpenSingletonSucc (y : OmegaOne) : IsOpen ({Order.succ y} : Set OmegaOne) := by
  have : ({Order.succ y} : Set OmegaOne) = Ioi y ∩ Iic (Order.succ y) := by
    ext z
    simp only [mem_singleton_iff, mem_inter_iff, mem_Ioi, mem_Iic]
    constructor
    · rintro rfl; exact ⟨Order.lt_succ y, le_rfl⟩
    · rintro ⟨h1, h2⟩; exact le_antisymm h2 (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic _)

/-- The set of successor points is open in the order topology. -/
theorem isOpenSucc : IsOpen {x : OmegaOne | IsSuccPt x} := by
  have : {x : OmegaOne | IsSuccPt x} = ⋃ y, {Order.succ y} := by
    ext x; simp [IsSuccPt]
  rw [this]
  exact isOpen_iUnion isOpenSingletonSucc

/-- The open sets of the space: order-open sets that, when nonempty, contain every successor
point above some countable ordinal. -/
def Good (U : Set OmegaOne) : Prop :=
  IsOpen U ∧ (U.Nonempty → ∃ α, ∀ x, α < x → IsSuccPt x → x ∈ U)

/-- The countable ordinals with the topology of `Good` sets. -/
def Space : Type := OmegaOne

/-- The point of `Space` given by a countable ordinal. -/
def ofO (x : OmegaOne) : Space := x

/-- The countable ordinal of a point of `Space`. -/
def toO (x : Space) : OmegaOne := x

/-- The topology of `Good` sets. -/
instance : TopologicalSpace Space where
  IsOpen U := Good (ofO ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ => ⟨⊥, fun _ _ _ => mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun ⟨x, hxU, hxV⟩ => ?_⟩
    obtain ⟨α, hα⟩ := hU.2 ⟨x, hxU⟩
    obtain ⟨β, hβ⟩ := hV.2 ⟨x, hxV⟩
    exact ⟨max α β, fun z hz hs => ⟨hα z ((le_max_left _ _).trans_lt hz) hs,
      hβ z ((le_max_right _ _).trans_lt hz) hs⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨x, hx⟩ => ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU => (hS U hU).1
    · rw [preimage_sUnion, mem_iUnion₂] at hx
      obtain ⟨U, hU, hxU⟩ := hx
      obtain ⟨α, hα⟩ := (hS U hU).2 ⟨x, hxU⟩
      refine ⟨α, fun z hz hs => ?_⟩
      rw [preimage_sUnion]
      exact mem_biUnion hU (hα z hz hs)

/-- Open sets of the space. -/
theorem isOpenIff {U : Set Space} : IsOpen U ↔ Good (ofO ⁻¹' U) := Iff.rfl

/-- Unions of an order-open set with a final ray are open. -/
theorem goodUnionIoi {V : Set OmegaOne} (hV : IsOpen V) (γ : OmegaOne) : Good (V ∪ Ioi γ) :=
  ⟨hV.union isOpen_Ioi, fun _ => ⟨γ, fun _ hz _ => Or.inr hz⟩⟩

/-- Every open set is order-open. -/
theorem isOpenOrd {U : Set Space} (hU : IsOpen U) : IsOpen (ofO ⁻¹' U) := hU.1

/-- The space is countably paracompact: countable open covers have finite subcovers. -/
theorem countablyParacompact : CountablyParacompactSpace Space := by
  refine ⟨fun U hUc hUo hcov => ?_⟩
  obtain ⟨t, htU, htf, hcovt⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := OmegaOne)).elim_finite_subcover_image
      hUc (U := fun u => ofO ⁻¹' u) (fun u hu => (hUo u hu).1) (by
        intro x _
        have hx : ofO x ∈ ⋃₀ U := hcov ▸ mem_univ _
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 hx
        exact mem_biUnion hu hxu)
  have := htf.to_subtype
  refine ⟨t, fun v hv => hUo v (htU hv), ?_, locallyFinite_of_finite _,
    fun v hv => ⟨v, htU hv, subset_rfl⟩⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (hcovt (mem_univ (toO x)))
  exact mem_sUnion_of_mem hxu hu

/-- The non-successor points of a compact set are bounded. -/
theorem boundedNonSucc {K : Set Space} (hK : IsCompact K) :
    ∃ β : OmegaOne, ∀ x ∈ K, ¬ IsSuccPt (toO x) → toO x < β := by
  let W : OmegaOne → Set Space := fun γ => toO ⁻¹' ({x | IsSuccPt x} ∪ Iio γ)
  have hW : ∀ γ, IsOpen (W γ) := fun γ =>
    ⟨isOpenSucc.union isOpen_Iio, fun _ => ⟨⊥, fun _ _ hs => Or.inl hs⟩⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK W hW (fun x _ =>
    mem_iUnion.2 ⟨Order.succ (toO x),
      Or.inr (show toO x < Order.succ (toO x) from Order.lt_succ _)⟩)
  refine ⟨t.sup id, fun x hx hns => ?_⟩
  obtain ⟨γ, hγ, hxγ⟩ := mem_iUnion₂.1 (ht hx)
  rcases hxγ with h | h
  · exact absurd h hns
  · exact lt_of_lt_of_le h (Finset.le_sup (f := id) hγ)

/-- Compact sets are bounded. -/
theorem bounded {K : Set Space} (hK : IsCompact K) : ∃ γ : OmegaOne, ∀ x ∈ K, toO x ≤ γ := by
  classical
  obtain ⟨β, hβ⟩ := boundedNonSucc hK
  by_contra hunb
  push Not at hunb
  choose f hfK hf using hunb
  let k : ℕ → OmegaOne := fun n =>
    Nat.rec (motive := fun _ => OmegaOne) (toO (f β)) (fun _ y => toO (f y)) n
  have hkK : ∀ n, ofO (k n) ∈ K := fun n => by cases n <;> exact hfK _
  have hk0 : β < k 0 := hf β
  have hmono : StrictMono k := strictMono_nat_of_lt_succ fun n => hf (k n)
  have hβk : ∀ n, β < k n := fun n => hk0.trans_le (hmono.monotone (Nat.zero_le n))
  have hsucc : ∀ n, IsSuccPt (k n) := fun n => by
    by_contra h
    exact (hβ _ (hkK n) h).not_gt (hβk n)
  have hbdd : BddAbove (range k) := OmegaOne.bddAbove_of_countable (countable_range k)
  set lam := ⨆ n, k n with hlam
  have hklt : ∀ n, k n < lam := fun n =>
    (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have hlamK : ofO lam ∉ K := by
    intro hl
    have hns : IsSuccPt lam := by
      by_contra h
      exact (hβ _ hl h).not_gt (hβk 0 |>.trans (hklt 0))
    obtain ⟨y, hy⟩ := hns
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup (hy ▸ Order.lt_succ y : y < lam)
    exact (Order.succ_le_of_lt hn).not_gt (hy ▸ hklt n)
  let U0 : Set OmegaOne := Iio (k 0) ∪ (⋃ n, Ioo (k n) (k (n + 1))) ∪ Ioi lam
  let U : ℕ → Set Space := fun i => match i with
    | 0 => toO ⁻¹' U0
    | n + 1 => toO ⁻¹' ({k n} ∪ Ioi lam)
  have hUo : ∀ i, IsOpen (U i) := by
    intro i
    cases i with
    | zero =>
      exact goodUnionIoi (isOpen_Iio.union (isOpen_iUnion fun _ => isOpen_Ioo)) lam
    | succ n =>
      obtain ⟨y, hy⟩ := hsucc n
      exact goodUnionIoi (hy ▸ isOpenSingletonSucc y) lam
  have hcov : K ⊆ ⋃ i, U i := by
    intro x hx
    rcases lt_trichotomy (toO x) lam with h | h | h
    · have hex : ∃ n, toO x < k n := exists_lt_of_lt_ciSup h
      rcases hn : Nat.find hex with _ | m
      · exact mem_iUnion.2 ⟨0, Or.inl (Or.inl (hn ▸ Nat.find_spec hex))⟩
      · have h1 : toO x < k (m + 1) := hn ▸ Nat.find_spec hex
        have h2 : k m ≤ toO x := not_lt.1 (Nat.find_min hex (by omega))
        rcases h2.lt_or_eq with h2 | h2
        · exact mem_iUnion.2 ⟨0, Or.inl (Or.inr (mem_iUnion.2 ⟨m, h2, h1⟩))⟩
        · exact mem_iUnion.2 ⟨m + 1, Or.inl h2.symm⟩
    · exact absurd (show ofO lam ∈ K from h ▸ hx) hlamK
    · exact mem_iUnion.2 ⟨0, Or.inr h⟩
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hK U hUo hcov
  set m := t.sup id
  obtain ⟨i, hi, hki⟩ := mem_iUnion₂.1 (ht (hkK m))
  cases i with
  | zero =>
    rcases hki with (h | h) | h
    · exact (hmono.monotone (Nat.zero_le m)).not_gt h
    · obtain ⟨j, hj1, hj2⟩ := mem_iUnion.1 h
      have a1 := (hmono.lt_iff_lt (a := j) (b := m)).1 hj1
      have a2 := (hmono.lt_iff_lt (a := m) (b := j + 1)).1 hj2
      omega
    · exact (hklt m).not_gt h
  | succ j =>
    rcases hki with h | h
    · have hjm : m = j := hmono.injective h
      have := Finset.le_sup (f := id) hi
      simp only [id] at this
      omega
    · exact (hklt m).not_gt h

/-- The inclusion of a closed initial segment, with its order topology. -/
def incl (γ : OmegaOne) : Iic γ → Space := fun x => ofO x.val

/-- The inclusion of a closed initial segment is a closed embedding. -/
theorem inclClosedEmbedding (γ : OmegaOne) : IsClosedEmbedding (incl γ) := by
  refine ⟨⟨⟨?_⟩, fun a b h => Subtype.ext h⟩, ?_⟩
  · ext s
    rw [isOpen_induced_iff, isOpen_induced_iff]
    constructor
    · rintro ⟨t, ht, rfl⟩
      refine ⟨toO ⁻¹' (t ∪ Ioi γ), goodUnionIoi ht γ, ?_⟩
      ext x
      change (x.val ∈ t ∨ γ < x.val) ↔ x.val ∈ t
      exact ⟨fun h => h.resolve_right (not_lt.2 (x.property : x.val ≤ γ)), Or.inl⟩
    · rintro ⟨t, ht, rfl⟩
      exact ⟨ofO ⁻¹' t, ht.1, rfl⟩
  · have : range (incl γ) = toO ⁻¹' Iic γ := by
      ext x
      exact ⟨fun ⟨y, hy⟩ => hy ▸ y.property, fun hx => ⟨⟨toO x, hx⟩, rfl⟩⟩
    rw [this, ← isOpen_compl_iff, ← preimage_compl, compl_Iic]
    exact ⟨isOpen_Ioi, fun _ => ⟨γ, fun _ hz _ => hz⟩⟩

/-- The square of the space is KC. -/
theorem kcSquare : KCSquare Space := by
  refine ⟨⟨fun K hK => ?_⟩⟩
  obtain ⟨γ1, h1⟩ := bounded (hK.image continuous_fst)
  obtain ⟨γ2, h2⟩ := bounded (hK.image continuous_snd)
  have he := (inclClosedEmbedding (max γ1 γ2)).prodMap (inclClosedEmbedding (max γ1 γ2))
  have hcl := he.isClosedMap _ (he.isCompact_preimage hK).isClosed
  rwa [image_preimage_eq_of_subset] at hcl
  rintro ⟨a, b⟩ hab
  exact ⟨(⟨toO a, (h1 _ ⟨_, hab, rfl⟩).trans (le_max_left _ _)⟩,
    ⟨toO b, (h2 _ ⟨_, hab, rfl⟩).trans (le_max_right _ _)⟩), rfl⟩

/-- Points are closed. -/
theorem isClosedSingleton (x : Space) : IsClosed ({x} : Set Space) := by
  rw [← isOpen_compl_iff]
  refine ⟨(isClosed_singleton (x := toO x)).isOpen_compl, fun _ => ⟨toO x, fun z hz _ => ?_⟩⟩
  exact fun h => hz.ne' h

/-- The space is not sober: it is irreducible but has no generic point. -/
theorem notSober : ¬ SoberSpace Space := by
  intro h
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨⟨ofO ⊥, mem_univ _⟩, fun u v hu hv hxu hyv => ?_⟩
    obtain ⟨x, -, hx⟩ := hxu
    obtain ⟨y, -, hy⟩ := hyv
    obtain ⟨α, hα⟩ := hu.2 ⟨x, hx⟩
    obtain ⟨β, hβ⟩ := hv.2 ⟨y, hy⟩
    refine ⟨ofO (Order.succ (max α β)), mem_univ _, ?_, ?_⟩
    · exact hα _ ((le_max_left _ _).trans_lt (Order.lt_succ _)) ⟨_, rfl⟩
    · exact hβ _ ((le_max_right _ _).trans_lt (Order.lt_succ _)) ⟨_, rfl⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_univ
  rw [IsGenericPoint, (isClosedSingleton x).closure_eq] at hx
  have hy : ofO (Order.succ (toO x)) ∈ ({x} : Set Space) := hx ▸ mem_univ _
  exact (Order.lt_succ (toO x)).ne' hy

end TopologyByExample.OmegaOneEventualSuccessors

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
section _Consolidated_003

/-!
# The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` P-space

We construct a zero-dimensional, scattered, hereditarily paracompact, completely normal, fully `T₄`
P-space of cardinality `ℵ₂ ≤ 2 ^ 𝔠` that is not radial.

The underlying set is `Option (A₁ × A₂)` where `|A₁| = ℵ₁` and `|A₂| = ℵ₂`. Every point
`pair a₁ a₂` is isolated, and a set `U` containing `pt` is open iff there exist a countable set
`C₁ ⊆ A₁` and a subset `C₂ ⊆ A₂` of cardinality at most `ℵ₁` such that `pair a₁ a₂ ∈ U` whenever
`a₁ ∉ C₁` and `a₂ ∉ C₂`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- Carrier of size `ℵ₁` in `Type 0`. -/
abbrev AlephOneCarrier : Type := (Cardinal.aleph 1).out

/-- Carrier of size `ℵ₂` in `Type 0`. -/
abbrev AlephTwoCarrier : Type := (Cardinal.aleph 2).out

/-- The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` P-space: one non-isolated point `pt` adjoined to a
discrete product `A₁ × A₂` of sizes `ℵ₁` and `ℵ₂`. -/
inductive OmegaOneOmegaTwoPSpace : Type
  | pt : OmegaOneOmegaTwoPSpace
  | pair : AlephOneCarrier → AlephTwoCarrier → OmegaOneOmegaTwoPSpace

namespace OmegaOneOmegaTwoPSpace

private lemma mk_alephOneCarrier : Cardinal.mk AlephOneCarrier = Cardinal.aleph 1 :=
  Cardinal.mk_out (Cardinal.aleph 1)

private lemma mk_alephTwoCarrier : Cardinal.mk AlephTwoCarrier = Cardinal.aleph 2 :=
  Cardinal.mk_out (Cardinal.aleph 2)

/-- Open sets of `OmegaOneOmegaTwoPSpace`. -/
def IsOpenSet (U : Set OmegaOneOmegaTwoPSpace) : Prop :=
  pt ∈ U →
    ∃ (C₁ : Set AlephOneCarrier) (C₂ : Set AlephTwoCarrier),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ a₁ a₂, a₁ ∉ C₁ → a₂ ∉ C₂ → pair a₁ a₂ ∈ U

instance instTopologicalSpace : TopologicalSpace OmegaOneOmegaTwoPSpace where
  IsOpen := IsOpenSet
  isOpen_univ _ := ⟨∅, ∅, countable_empty, by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV hpt := by
    obtain ⟨C₁, C₂, hC₁, hC₂, hUV₁⟩ := hU hpt.1
    obtain ⟨D₁, D₂, hD₁, hD₂, hUV₂⟩ := hV hpt.2
    refine ⟨C₁ ∪ D₁, C₂ ∪ D₂, hC₁.union hD₁, ?_, fun a₁ a₂ h1 h2 ↦
      ⟨hUV₁ a₁ a₂ (fun h ↦ h1 (Or.inl h)) (fun h ↦ h2 (Or.inl h)),
       hUV₂ a₁ a₂ (fun h ↦ h1 (Or.inr h)) (fun h ↦ h2 (Or.inr h))⟩⟩
    calc Cardinal.mk ↑(C₂ ∪ D₂) ≤ Cardinal.mk C₂ + Cardinal.mk D₂ := Cardinal.mk_union_le C₂ D₂
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add hC₂ hD₂
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS hpt := by
    rcases mem_sUnion.mp hpt with ⟨U, hUS, hptU⟩
    obtain ⟨C₁, C₂, hC₁, hC₂, hU⟩ := hS U hUS hptU
    exact ⟨C₁, C₂, hC₁, hC₂, fun a₁ a₂ h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hU a₁ a₂ h1 h2⟩⟩

lemma isOpen_of_notMem_pt {U : Set OmegaOneOmegaTwoPSpace} (h : pt ∉ U) : IsOpen U :=
  fun hpt ↦ (h hpt).elim

lemma isClosed_of_mem_pt {U : Set OmegaOneOmegaTwoPSpace} (hpt : pt ∈ U) : IsClosed U := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_notMem_pt (fun h ↦ h hpt)

lemma isClopen_of_isOpen_mem_pt {U : Set OmegaOneOmegaTwoPSpace} (hU : IsOpen U) (hpt : pt ∈ U) :
    IsClopen U :=
  ⟨isClosed_of_mem_pt hpt, hU⟩

lemma isClopen_pair_singleton (a₁ : AlephOneCarrier) (a₂ : AlephTwoCarrier) :
    IsClopen ({pair a₁ a₂} : Set OmegaOneOmegaTwoPSpace) := by
  refine ⟨?_, isOpen_of_notMem_pt (fun h ↦ nomatch h)⟩
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun x y hx _ hEq ↦ ?_⟩
  cases hEq
  exact hx rfl

private lemma continuous_clopen_indicator {V : Set OmegaOneOmegaTwoPSpace} (hV : IsClopen V)
    [DecidablePred (· ∈ V)] :
    Continuous (fun y : OmegaOneOmegaTwoPSpace ↦ if y ∈ V then (0 : unitInterval) else 1) := by
  rw [continuous_def]
  intro s _
  by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
  · convert isOpen_univ
    ext y; simp only [mem_preimage, mem_univ, iff_true]; split_ifs <;> assumption
  · convert hV.isOpen
    ext y; simp only [mem_preimage]; split_ifs with hy <;> simp [hy, h0, h1]
  · convert hV.isClosed.isOpen_compl
    ext y; simp only [mem_preimage, mem_compl_iff]; split_ifs with hy <;> simp [hy, h0, h1]
  · convert isOpen_empty
    ext y; simp only [mem_preimage, mem_empty_iff_false, iff_false]; split_ifs <;> assumption

/-- `OmegaOneOmegaTwoPSpace` is `T₁`. -/
instance instT1Space : T1Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | pt => exact isClosed_of_mem_pt rfl
  | pair a₁ a₂ => exact (isClopen_pair_singleton a₁ a₂).isClosed

/-- `OmegaOneOmegaTwoPSpace` is Hausdorff. -/
instance instT2Space : T2Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | pair a₁ a₂ =>
    refine ⟨{pair a₁ a₂}, {pair a₁ a₂}ᶜ,
      (isClopen_pair_singleton a₁ a₂).isOpen, (isClopen_pair_singleton a₁ a₂).isClosed.isOpen_compl,
      rfl, fun h ↦ hxy h.symm, disjoint_compl_right⟩
  | pt =>
    cases y with
    | pt => exact (hxy rfl).elim
    | pair a₁ a₂ =>
      refine ⟨{pair a₁ a₂}ᶜ, {pair a₁ a₂},
        (isClopen_pair_singleton a₁ a₂).isClosed.isOpen_compl,
        (isClopen_pair_singleton a₁ a₂).isOpen,
        (fun h ↦ by cases h), rfl, disjoint_compl_left⟩

/-- `OmegaOneOmegaTwoPSpace` is regular. -/
instance instRegularSpace : RegularSpace OmegaOneOmegaTwoPSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  rw [mem_nhds_iff] at hs
  obtain ⟨U, hUs, hUopen, hxU⟩ := hs
  cases x with
  | pt =>
    exact ⟨U, hUopen.mem_nhds hxU, isClosed_of_mem_pt hxU, hUs⟩
  | pair a₁ a₂ =>
    exact ⟨{pair a₁ a₂}, (isClopen_pair_singleton a₁ a₂).isOpen.mem_nhds rfl,
      (isClopen_pair_singleton a₁ a₂).isClosed, (singleton_subset_iff.mpr hxU).trans hUs⟩

/-- `OmegaOneOmegaTwoPSpace` is `T₂.₅`. -/
theorem t25Space : T25Space OmegaOneOmegaTwoPSpace := inferInstance

/-- `OmegaOneOmegaTwoPSpace` is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun x s hs hxs ↦ ?_⟩
  have hUopen : IsOpen sᶜ := hs.isOpen_compl
  have hcl : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ V ⊆ sᶜ := by
    cases x with
    | pt => exact ⟨sᶜ, isClopen_of_isOpen_mem_pt hUopen hxs, hxs, Subset.rfl⟩
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, singleton_subset_iff.mpr hxs⟩
  obtain ⟨V, hVcl, hxV, hVs⟩ := hcl
  refine ⟨fun y ↦ if y ∈ V then (0 : unitInterval) else 1,
    continuous_clopen_indicator hVcl, by simp [hxV], fun y hy ↦ ?_⟩
  have hyV : y ∉ V := fun h ↦ hVs h hy
  simp [hyV]

/-- `OmegaOneOmegaTwoPSpace` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    cases x with
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, fun h ↦ hxy h.symm⟩
    | pt =>
      cases y with
      | pt => exact (hxy rfl).elim
      | pair a₁ a₂ =>
        exact ⟨{pair a₁ a₂}ᶜ, (isClopen_pair_singleton a₁ a₂).compl,
          (fun h ↦ by cases h), fun h ↦ h rfl⟩
  obtain ⟨V, hVcl, hxV, hyV⟩ := hsep
  exact ⟨⟨fun z ↦ if z ∈ V then (0 : unitInterval) else 1, continuous_clopen_indicator hVcl⟩,
    by simp [hxV], by simp [hyV]⟩

/-- `OmegaOneOmegaTwoPSpace` is semiregular. -/
theorem semiregularSpace : SemiregularSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x U hxU hU
    cases x with
    | pt =>
      have hcl := isClopen_of_isOpen_mem_pt hU hxU
      exact ⟨U, by change interior (closure U) = U; rw [hcl.isClosed.closure_eq, hU.interior_eq],
        hxU, Subset.rfl⟩
    | pair a₁ a₂ =>
      have hcl := isClopen_pair_singleton a₁ a₂
      exact ⟨{pair a₁ a₂}, by
        change interior (closure {pair a₁ a₂}) = {pair a₁ a₂}
        rw [hcl.isClosed.closure_eq, hcl.isOpen.interior_eq],
        rfl, singleton_subset_iff.mpr hxU⟩

/-- `OmegaOneOmegaTwoPSpace` is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  have hsep : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    cases x with
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, fun h ↦ hxy h.symm⟩
    | pt =>
      cases y with
      | pt => exact (hxy rfl).elim
      | pair a₁ a₂ =>
        exact ⟨{pair a₁ a₂}ᶜ, (isClopen_pair_singleton a₁ a₂).compl,
          (fun h ↦ by cases h), fun h ↦ h rfl⟩
  obtain ⟨V, hVcl, hxV, hyV⟩ := hsep
  have hsub : s ⊆ V ∪ Vᶜ := fun z _ ↦ em (z ∈ V)
  obtain ⟨z, _, hzV, hzVc⟩ :=
    hs V Vᶜ hVcl.isOpen hVcl.isClosed.isOpen_compl hsub ⟨x, hx, hxV⟩ ⟨y, hy, hyV⟩
  exact hzVc hzV

/-- `OmegaOneOmegaTwoPSpace` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  rw [Filter.disjoint_iff]
  by_cases hptA : pt ∈ closure A
  · have hptnB : pt ∉ B := fun h ↦ Set.disjoint_left.mp hAB hptA h
    refine ⟨(closure B)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr ?_,
      B, (isOpen_of_notMem_pt hptnB).mem_nhdsSet.mpr Subset.rfl,
      Disjoint.mono_left (compl_subset_compl.mpr subset_closure) disjoint_compl_left⟩
    intro x hxA hxclB
    exact Set.disjoint_left.mp hBA hxA hxclB
  · have hptnA : pt ∉ A := fun h ↦ hptA (subset_closure h)
    refine ⟨A, (isOpen_of_notMem_pt hptnA).mem_nhdsSet.mpr Subset.rfl,
      (closure A)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr ?_,
      Disjoint.mono_right (compl_subset_compl.mpr subset_closure) disjoint_compl_right⟩
    intro x hxB hxclA
    exact Set.disjoint_left.mp hAB hxclA hxB

/-- `OmegaOneOmegaTwoPSpace` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun S ↦ ⟨fun α s hs hcov ↦ ?_⟩⟩
  have hmem : ∀ x : S, ∃ a : α, x ∈ s a := fun x ↦ by
    have : x ∈ ⋃ a, s a := hcov ▸ mem_univ x
    exact mem_iUnion.mp this
  by_cases hptS : pt ∈ S
  · let ptS : S := ⟨pt, hptS⟩
    let a₀ : α := (hmem ptS).choose
    have hpt_mem : ptS ∈ s a₀ := (hmem ptS).choose_spec
    let t : α → Set S := fun a ↦
      if a = a₀ then s a₀ else {x : S | x ∉ s a₀ ∧ (hmem x).choose = a}
    refine ⟨α, t, ?_, ?_, ?_, ?_⟩
    · intro a
      dsimp only [t]
      split_ifs with ha
      · exact hs a₀
      · rw [isOpen_induced_iff]
        refine ⟨Subtype.val '' {x : S | x ∉ s a₀ ∧ (hmem x).choose = a},
          isOpen_of_notMem_pt ?_, ?_⟩
        · rintro ⟨x, ⟨hxnot, _⟩, hxpt⟩
          have : x = ptS := Subtype.ext hxpt
          exact hxnot (this ▸ hpt_mem)
        · ext x
          simp only [mem_preimage, mem_image, Subtype.val_injective.eq_iff, exists_eq_right]
    · rw [eq_univ_iff_forall]
      intro x
      by_cases hx : x ∈ s a₀
      · exact mem_iUnion.mpr ⟨a₀, by simp [t, hx]⟩
      · refine mem_iUnion.mpr ⟨(hmem x).choose, ?_⟩
        dsimp only [t]
        split_ifs with h
        · exfalso; exact hx (h ▸ (hmem x).choose_spec)
        · exact ⟨hx, rfl⟩
    · intro x
      by_cases hx : x ∈ s a₀
      · refine ⟨s a₀, (hs a₀).mem_nhds hx, (Set.finite_singleton a₀).subset ?_⟩
        rintro a ⟨y, hy1, hy2⟩
        rw [mem_singleton_iff]
        by_contra hne
        dsimp only [t] at hy1
        simp only [hne, ↓reduceIte] at hy1
        exact hy1.1 hy2
      · have hopen_x : IsOpen ({x} : Set S) := by
          rw [isOpen_induced_iff]
          refine ⟨{x.val}, isOpen_of_notMem_pt ?_, ?_⟩
          · intro hptx
            have : x = ptS := Subtype.ext (mem_singleton_iff.mp hptx).symm
            exact hx (this ▸ hpt_mem)
          · ext y; simp [Subtype.ext_iff]
        refine ⟨{x}, hopen_x.mem_nhds rfl, (Set.finite_singleton (hmem x).choose).subset ?_⟩
        rintro a ⟨y, hy1, hy2⟩
        rw [mem_singleton_iff] at hy2
        subst hy2
        dsimp only [t] at hy1
        split_ifs at hy1 with h
        · exact (hx hy1).elim
        · exact mem_singleton_iff.mpr hy1.2.symm
    · intro a
      refine ⟨a, fun x hx ↦ ?_⟩
      dsimp only [t] at hx
      split_ifs at hx with h
      · exact h ▸ hx
      · exact hx.2 ▸ (hmem x).choose_spec
  · have hdisc : DiscreteTopology S := by
      rw [discreteTopology_iff_isOpen_singleton]
      intro x
      rw [isOpen_induced_iff]
      refine ⟨{x.val}, isOpen_of_notMem_pt (fun h ↦ hptS (mem_singleton_iff.mp h ▸ x.property)), ?_⟩
      ext y; simp [Subtype.ext_iff]
    let f : S → α := fun x ↦ (hmem x).choose
    refine ⟨α, fun a ↦ {x | f x = a}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
    · rw [eq_univ_iff_forall]; intro x; exact mem_iUnion.mpr ⟨f x, rfl⟩
    · intro x
      refine ⟨{x}, (isOpen_discrete {x}).mem_nhds rfl, (Set.finite_singleton (f x)).subset ?_⟩
      rintro a ⟨y, hy1, hy2⟩
      rw [mem_singleton_iff] at hy2
      subst hy2
      exact mem_singleton_iff.mpr hy1.symm
    · intro a
      exact ⟨a, fun x hx ↦ hx ▸ (hmem x).choose_spec⟩

/-- `OmegaOneOmegaTwoPSpace` is fully `T₄`. -/
theorem fullyT4Space : FullyT4Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun U hU hcov ↦ ?_⟩
  have hpt : pt ∈ ⋃₀ U := hcov ▸ mem_univ pt
  rcases mem_sUnion.mp hpt with ⟨u₀, hu₀U, hptu₀⟩
  let V : Set (Set OmegaOneOmegaTwoPSpace) :=
    insert u₀ ((fun x ↦ ({x} : Set OmegaOneOmegaTwoPSpace)) '' u₀ᶜ)
  refine ⟨V, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨x, hxu₀, rfl⟩)
    · rw [hv]; exact hU u₀ hu₀U
    · exact isOpen_of_notMem_pt (fun h ↦ hxu₀ (mem_singleton_iff.mp h ▸ hptu₀))
  · rw [eq_univ_iff_forall]
    intro x
    by_cases hx : x ∈ u₀
    · exact mem_sUnion.mpr ⟨u₀, mem_insert u₀ _, hx⟩
    · exact mem_sUnion.mpr ⟨{x}, mem_insert_of_mem _ ⟨x, hx, rfl⟩, rfl⟩
  · intro x
    by_cases hx : x ∈ u₀
    · refine ⟨u₀, hu₀U, fun v hv hxv ↦ ?_⟩
      rcases hv with rfl | ⟨y, hyu₀, rfl⟩
      · exact Subset.rfl
      · exact (hyu₀ (mem_singleton_iff.mp hxv ▸ hx)).elim
    · have hxU : x ∈ ⋃₀ U := hcov ▸ mem_univ x
      rcases mem_sUnion.mp hxU with ⟨u, huU, hxu⟩
      refine ⟨u, huU, fun v hv hxv ↦ ?_⟩
      rcases hv with rfl | ⟨y, _, rfl⟩
      · exact (hx hxv).elim
      · exact singleton_subset_iff.mpr (mem_singleton_iff.mp hxv ▸ hxu)

/-- `OmegaOneOmegaTwoPSpace` is scattered. -/
theorem scatteredSpace : ScatteredSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s hs ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hxs ↦ ?_⟩
  by_cases hpair : ∃ a₁ a₂, pair a₁ a₂ ∈ s
  · obtain ⟨a₁, a₂, hmem⟩ := hpair
    have hacc : AccPt (pair a₁ a₂) (𝓟 s) := hs _ hmem
    have h1 : ({pair a₁ a₂} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) :=
      nhdsWithin_le_nhds ((isClopen_pair_singleton a₁ a₂).isOpen.mem_nhds rfl)
    have h2 : ({pair a₁ a₂}ᶜ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) :=
      self_mem_nhdsWithin
    have hempty : (∅ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) ⊓ 𝓟 s := by
      have h3 := inter_mem h1 h2
      rw [inter_compl_self] at h3
      exact mem_inf_of_left h3
    exact @Filter.empty_notMem _ (𝓝[≠] (pair a₁ a₂) ⊓ 𝓟 s) hacc hempty
  · push Not at hpair
    have hs_sub : s ⊆ {pt} := by
      intro y hys
      cases y with
      | pt => rfl
      | pair a₁ a₂ => exact (hpair a₁ a₂ hys).elim
    have hxe : x = pt := hs_sub hxs
    subst hxe
    have hacc : AccPt pt (𝓟 s) := hs pt hxs
    have hempty : (∅ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt ⊓ 𝓟 s := by
      have h1 : ({pt}ᶜ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt := self_mem_nhdsWithin
      have h2 : ({pt} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓟 s := mem_principal.mpr hs_sub
      have h3 : ({pt}ᶜ ∩ {pt} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt ⊓ 𝓟 s :=
        inter_mem_inf h1 h2
      rwa [compl_inter_self] at h3
    exact @Filter.empty_notMem _ (𝓝[≠] pt ⊓ 𝓟 s) hacc hempty

/-- `OmegaOneOmegaTwoPSpace` is a P-space. -/
theorem pSpace : PSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [isGδ_iff_eq_iInter_nat] at hs
  obtain ⟨U, hUopen, rfl⟩ := hs
  intro hpt
  rw [mem_iInter] at hpt
  have hpick : ∀ n : ℕ, ∃ (C₁ : Set AlephOneCarrier) (C₂ : Set AlephTwoCarrier),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ a₁ a₂, a₁ ∉ C₁ → a₂ ∉ C₂ → pair a₁ a₂ ∈ U n :=
    fun n ↦ hUopen n (hpt n)
  let C₁ : ℕ → Set AlephOneCarrier := fun n ↦ (hpick n).choose
  let C₂ : ℕ → Set AlephTwoCarrier := fun n ↦ (hpick n).choose_spec.choose
  refine ⟨⋃ n, C₁ n, ⋃ n, C₂ n, countable_iUnion fun n ↦ (hpick n).choose_spec.choose_spec.1,
    ?_, fun a₁ a₂ h1 h2 ↦ mem_iInter.mpr fun n ↦
      (hpick n).choose_spec.choose_spec.2.2 a₁ a₂
        (fun h ↦ h1 (mem_iUnion.mpr ⟨n, h⟩))
        (fun h ↦ h2 (mem_iUnion.mpr ⟨n, h⟩))⟩
  have hsup : ⨆ n : ℕ, Cardinal.mk (C₂ n) ≤ Cardinal.aleph 1 :=
    ciSup_le fun n ↦ (hpick n).choose_spec.choose_spec.2.1
  calc Cardinal.mk ↑(⋃ n, C₂ n)
      ≤ Cardinal.mk ℕ * ⨆ n : ℕ, Cardinal.mk (C₂ n) := Cardinal.mk_iUnion_le C₂
    _ ≤ Cardinal.aleph0 * Cardinal.aleph 1 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl hsup
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1)
          (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero

/-- `OmegaOneOmegaTwoPSpace` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace OmegaOneOmegaTwoPSpace := by
  intro hRad
  let A : Set OmegaOneOmegaTwoPSpace := {x | x ≠ pt}
  have hpt_cl : pt ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hptU
    obtain ⟨C₁, C₂, hC₁, hC₂, hUsub⟩ := hU hptU
    have h1 : ∃ a₁ : AlephOneCarrier, a₁ ∉ C₁ := by
      by_contra hall
      push Not at hall
      have hle : Cardinal.mk AlephOneCarrier ≤ Cardinal.aleph0 := by
        have heq : C₁ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact Cardinal.le_aleph0_iff_set_countable.mpr hC₁
      rw [mk_alephOneCarrier] at hle
      exact not_lt_of_ge hle (by simp)
    have h2 : ∃ a₂ : AlephTwoCarrier, a₂ ∉ C₂ := by
      by_contra hall
      push Not at hall
      have hle : Cardinal.mk AlephTwoCarrier ≤ Cardinal.aleph 1 := by
        have heq : C₂ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact hC₂
      rw [mk_alephTwoCarrier] at hle
      exact not_lt_of_ge hle (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num))
    obtain ⟨a₁, ha₁⟩ := h1
    obtain ⟨a₂, ha₂⟩ := h2
    exact ⟨pair a₁ a₂, hUsub a₁ a₂ ha₁ ha₂, fun h ↦ nomatch h⟩
  obtain ⟨S, hSne, hSlin, _, hSA, hStend⟩ := hRad.out A pt hpt_cl
  let π₁ : S → AlephOneCarrier := fun s ↦
    match h : s.val with
    | pt => (hSA s.property h).elim
    | pair a₁ _ => a₁
  let π₂ : S → AlephTwoCarrier := fun s ↦
    match h : s.val with
    | pt => (hSA s.property h).elim
    | pair _ a₂ => a₂
  have hpair_eq : ∀ s : S, s.val = pair (π₁ s) (π₂ s) := by
    rintro ⟨x, hx⟩
    cases x with
    | pt => exact (hSA hx rfl).elim
    | pair a₁ a₂ => rfl
  have havoid₁ : ∀ a₁ : AlephOneCarrier, ∃ s : S, ∀ t : S, s ≤ t → π₁ t ≠ a₁ := by
    intro a₁
    let U : Set OmegaOneOmegaTwoPSpace := {x | ∀ a₂, x ≠ pair a₁ a₂}
    have hUopen : IsOpen U := fun _ ↦
      ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun x y hx _ b hEq ↦ by cases hEq; exact hx rfl⟩
    have hptU : pt ∈ U := fun _ h ↦ nomatch h
    have hev : ∀ᶠ t : S in atTop, t.val ∈ U := hStend.eventually (hUopen.mem_nhds hptU)
    rw [Filter.eventually_atTop] at hev
    obtain ⟨s, hs⟩ := hev
    refine ⟨s, fun t hst hEq ↦ ?_⟩
    have htU : t.val ∈ U := hs t hst
    exact htU (π₂ t) (by rw [hpair_eq t, hEq])
  let sfun : AlephOneCarrier → S := fun a₁ ↦ (havoid₁ a₁).choose
  have hsfun_spec : ∀ (a₁ : AlephOneCarrier) (t : S), sfun a₁ ≤ t → π₁ t ≠ a₁ :=
    fun a₁ ↦ (havoid₁ a₁).choose_spec
  have hcof : ∀ u : S, u < sfun (π₁ u) := by
    intro u
    by_contra h
    have hle : sfun (π₁ u) ≤ u := not_lt.mp h
    exact hsfun_spec (π₁ u) u hle rfl
  let C₂ : Set AlephTwoCarrier := range (fun a₁ : AlephOneCarrier ↦ π₂ (sfun a₁))
  have hC₂_card : Cardinal.mk C₂ ≤ Cardinal.aleph 1 := by
    calc Cardinal.mk C₂ ≤ Cardinal.mk AlephOneCarrier := Cardinal.mk_range_le
      _ = Cardinal.aleph 1 := mk_alephOneCarrier
  let V : Set OmegaOneOmegaTwoPSpace := {x | ∀ a₁ a₂, x = pair a₁ a₂ → a₂ ∉ C₂}
  have hVopen : IsOpen V := fun _ ↦
    ⟨∅, C₂, countable_empty, hC₂_card, fun x y _ hy a₁ a₂ hEq ↦ by cases hEq; exact hy⟩
  have hptV : pt ∈ V := fun _ _ h ↦ nomatch h
  have hev : ∀ᶠ t : S in atTop, t.val ∈ V := hStend.eventually (hVopen.mem_nhds hptV)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨u, hu⟩ := hev
  let t : S := sfun (π₁ u)
  have hut : u ≤ t := (hcof u).le
  have htV : t.val ∈ V := hu t hut
  exact htV (π₁ t) (π₂ t) (hpair_eq t) ⟨π₁ u, rfl⟩

/-- `OmegaOneOmegaTwoPSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum :
    Cardinal.mk OmegaOneOmegaTwoPSpace ≤ 2 ^ Cardinal.continuum := by
  let e : OmegaOneOmegaTwoPSpace ≃ Option (AlephOneCarrier × AlephTwoCarrier) := {
    toFun := fun x ↦ match x with | pt => none | pair a₁ a₂ => some (a₁, a₂)
    invFun := fun o ↦ match o with | none => pt | some (a₁, a₂) => pair a₁ a₂
    left_inv := fun x ↦ by cases x <;> rfl
    right_inv := fun o ↦ by rcases o with _ | ⟨_, _⟩ <;> rfl
  }
  have hmk : Cardinal.mk OmegaOneOmegaTwoPSpace = Cardinal.aleph 2 := by
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_prod,
      mk_alephOneCarrier, mk_alephTwoCarrier, Cardinal.lift_id, Cardinal.lift_id]
    have hne1 : Cardinal.aleph 1 ≠ 0 :=
      (lt_of_lt_of_le Cardinal.aleph0_pos (Cardinal.aleph0_le_aleph 1)).ne'
    have hmul : Cardinal.aleph 1 * Cardinal.aleph 2 = Cardinal.aleph 2 :=
      Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 2)
        (Cardinal.aleph_le_aleph.mpr (by norm_num)) hne1
    rw [hmul, Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 2)]
  rw [hmk]
  have h1 : Cardinal.aleph 1 ≤ Cardinal.continuum := by
    rw [Cardinal.aleph_one_le_iff]
    exact Cardinal.aleph0_lt_continuum
  have h2 : Cardinal.aleph 2 ≤ 2 ^ Cardinal.aleph 1 := by
    have : Order.succ (Cardinal.aleph 1) = Cardinal.aleph 2 := by
      rw [Cardinal.succ_aleph]
      norm_num
    rw [← this, Order.succ_le_iff]
    exact Cardinal.cantor (Cardinal.aleph 1)
  exact h2.trans (Cardinal.power_le_power_left (by norm_num) h1)

end OmegaOneOmegaTwoPSpace

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.OmegaOneSuccTailSpace
section _Consolidated_004

/-!
# A Noetherian space with the fixed-point property that is not path connected

The space `TopologyByExample.OmegaOneSuccTailSpace`.

The points are the countable ordinals `ω₁` and an extra point `p`. A set is open when its ordinal
part is an upper set whose least element is `0` or a successor ordinal, and it contains an
ordinal if it contains `p`.

* Every subset is compact, so the space is Noetherian.
* No path leaves `p`: the preimages of the open tails `[α + 1, ω₁)` form a decreasing family of
  open subsets of the unit interval with empty intersection; second countability makes one of
  them empty, so the ordinal values of the path are bounded by some `γ`. Then the preimage of `p`
  equals that of the open set `{p} ∪ [γ + 1, ω₁)`, and `{p}` is closed.
* Every continuous self-map `f` has a fixed point. If some ordinal goes to `p`, all larger
  ordinals go to `p` too, and `f p = p` (otherwise the open preimage of the ordinals would contain
  `p`, hence ordinals). Otherwise `f` restricts to a monotone map `g` of `ω₁`. Iterate `g` from
  `0`; the supremum `λ` of the iterates satisfies `λ ≤ g λ`, and `g λ > λ` would put `λ` into the
  open preimage of `[λ + 1, ω₁)`, whose least element is a successor or `0`, so it would contain
  an iterate below `λ`, which is absurd.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Order

namespace TopologyByExample

/-- The countable ordinals with an extra point. -/
inductive OmegaOneSuccTailSpace : Type
  /-- The extra point. -/
  | p : OmegaOneSuccTailSpace
  /-- A countable ordinal. -/
  | pt (a : OmegaOne) : OmegaOneSuccTailSpace

namespace OmegaOneSuccTailSpace

/-- Open sets have an ordinal part that is an upper set with a least element that is `0` or a
successor, and contain an ordinal if they contain `p`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneSuccTailSpace where
  IsOpen U := (∀ a b, a ≤ b → pt a ∈ U → pt b ∈ U) ∧
    (∀ a, pt a ∈ U → a = ⊥ ∨ ∃ b < a, pt (succ b) ∈ U) ∧ (p ∈ U → ∃ a, pt a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _,
    fun a _ ↦ if h : a = ⊥ then Or.inl h else Or.inr ⟨⊥, bot_lt_iff_ne_bot.mpr h, mem_univ _⟩,
    fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun a ha ↦ ?_, fun h ↦ ?_⟩
    · rcases hU.2.1 a ha.1 with h | ⟨b₁, hb₁, hb₁U⟩
      · exact Or.inl h
      rcases hV.2.1 a ha.2 with h | ⟨b₂, hb₂, hb₂V⟩
      · exact Or.inl h
      exact Or.inr ⟨max b₁ b₂, max_lt hb₁ hb₂,
        hU.1 _ _ (succ_mono (le_max_left b₁ b₂)) hb₁U,
        hV.1 _ _ (succ_mono (le_max_right b₁ b₂)) hb₂V⟩
    · obtain ⟨a, ha⟩ := hU.2.2 h.1
      obtain ⟨b, hb⟩ := hV.2.2 h.2
      exact ⟨max a b, hU.1 a _ (le_max_left a b) ha, hV.1 b _ (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab ⟨U, hUS, hU⟩ ↦ ⟨U, hUS, (hS U hUS).1 a b hab hU⟩,
      fun a ⟨U, hUS, ha⟩ ↦ ?_, fun ⟨U, hUS, hU⟩ ↦ ?_⟩
    · rcases (hS U hUS).2.1 a ha with h | ⟨b, hb, hbU⟩
      · exact Or.inl h
      · exact Or.inr ⟨b, hb, U, hUS, hbU⟩
    · obtain ⟨a, ha⟩ := (hS U hUS).2.2 hU
      exact ⟨a, U, hUS, ha⟩

theorem isCompact (S : Set OmegaOneSuccTailSpace) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have h1 : ∃ t : Finset ι, ∀ a, pt a ∈ S → pt a ∈ ⋃ i ∈ t, U i := by
    by_cases hO : ∃ a, pt a ∈ S
    · let a₀ := WellFoundedLT.min {a | pt a ∈ S} hO
      have ha₀ : pt a₀ ∈ S := wellFounded_lt.min_mem {a | pt a ∈ S} hO
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha₀)
      exact ⟨{i}, fun a ha ↦ mem_biUnion (Finset.mem_singleton_self i)
        ((hU i).1 a₀ a (WellFoundedLT.min_le (s := {a | pt a ∈ S}) ha) hi)⟩
    · exact ⟨∅, fun a ha ↦ (hO ⟨a, ha⟩).elim⟩
  have h2 : ∃ t : Finset ι, p ∈ S → p ∈ ⋃ i ∈ t, U i := by
    by_cases hp : p ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
      exact ⟨{i}, fun _ ↦ mem_biUnion (Finset.mem_singleton_self i) hi⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  obtain ⟨t₁, ht₁⟩ := h1
  obtain ⟨t₂, ht₂⟩ := h2
  refine ⟨t₁ ∪ t₂, fun x hx ↦ ?_⟩
  have hsub : ∀ t : Finset ι, t ⊆ t₁ ∪ t₂ → ⋃ i ∈ t, U i ⊆ ⋃ i ∈ t₁ ∪ t₂, U i :=
    fun t ht ↦ biUnion_subset_biUnion_left fun i hi ↦ ht hi
  rcases x with _ | a
  · exact hsub t₂ Finset.subset_union_right (ht₂ hx)
  · exact hsub t₁ Finset.subset_union_left (ht₁ a hx)

instance : NoetherianSpace OmegaOneSuccTailSpace := noetherianSpace_iff_isCompact.mpr isCompact

/-- The ordinals strictly above `c`. -/
def tail (c : OmegaOne) : Set OmegaOneSuccTailSpace := {x | ∃ e, succ c ≤ e ∧ x = pt e}

theorem isOpen_tail (c : OmegaOne) : IsOpen (tail c) := by
  refine ⟨fun a b hab ⟨e, he, hae⟩ ↦ ⟨b, ?_, rfl⟩, fun a ⟨e, he, hae⟩ ↦ ?_,
    fun ⟨e, _, he⟩ ↦ absurd he (by simp)⟩
  · cases hae
    exact he.trans hab
  · cases hae
    exact Or.inr ⟨c, (lt_succ c).trans_le he, succ c, le_rfl, rfl⟩

theorem isOpen_insert_tail (c : OmegaOne) : IsOpen (insert p (tail c)) := by
  refine ⟨fun a b hab h ↦ ?_, fun a h ↦ ?_, fun _ ↦ ⟨succ c, Or.inr ⟨succ c, le_rfl, rfl⟩⟩⟩
  · rcases h with h | h
    · exact absurd h (by simp)
    · exact Or.inr ((isOpen_tail c).1 a b hab h)
  · rcases h with h | h
    · exact absurd h (by simp)
    · rcases (isOpen_tail c).2.1 a h with h' | ⟨b, hb, hbU⟩
      · exact Or.inl h'
      · exact Or.inr ⟨b, hb, Or.inr hbU⟩

theorem isOpen_compl_p : IsOpen ({p}ᶜ : Set OmegaOneSuccTailSpace) :=
  ⟨fun _ _ _ _ ↦ by simp, fun a _ ↦ if h : a = ⊥ then Or.inl h else
    Or.inr ⟨⊥, bot_lt_iff_ne_bot.mpr h, by simp⟩, fun h ↦ absurd rfl h⟩

/-- In a second countable space, an antitone `ω₁`-indexed family of open sets with empty
intersection has an empty member. -/
theorem exists_eq_empty_of_antitone (V : OmegaOne → Set unitInterval) (hV : ∀ a, IsOpen (V a))
    (hanti : Antitone V) (hempty : ∀ x, ∃ a, x ∉ V a) : ∃ c, V c = ∅ := by
  classical
  have key : ∀ B : countableBasis unitInterval,
      ∃ a, ¬ ((B : Set unitInterval).Nonempty ∧ (B : Set unitInterval) ⊆ V a) := by
    intro B
    by_cases hB : (B : Set unitInterval).Nonempty
    · obtain ⟨x, hx⟩ := hB
      obtain ⟨a, ha⟩ := hempty x
      exact ⟨a, fun h ↦ ha (h.2 hx)⟩
    · exact ⟨⊥, fun h ↦ hB h.1⟩
  choose a ha using key
  have : Countable (countableBasis unitInterval) := (countable_countableBasis _).to_subtype
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  refine ⟨c, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨B, hB, hxB, hBV⟩ :=
    (isBasis_countableBasis unitInterval).exists_subset_of_mem_open hx (hV c)
  exact ha ⟨B, hB⟩ ⟨⟨x, hxB⟩, hBV.trans (hanti (hc ⟨⟨B, hB⟩, rfl⟩))⟩

/-- Every path starting at `p` stays at `p`. -/
theorem eq_p_of_continuous (γ : C(unitInterval, OmegaOneSuccTailSpace)) (h0 : γ 0 = p)
    (t : unitInterval) : γ t = p := by
  obtain ⟨c, hc⟩ := exists_eq_empty_of_antitone (fun a ↦ γ ⁻¹' tail a)
    (fun a ↦ (isOpen_tail a).preimage γ.continuous)
    (fun a b hab x ⟨e, he, hxe⟩ ↦ ⟨e, (succ_mono hab).trans he, hxe⟩)
    (fun s ↦ by
      cases hs : γ s with
      | p => exact ⟨⊥, fun ⟨e, _, he⟩ ↦ by rw [hs] at he; cases he⟩
      | pt e =>
        refine ⟨e, fun ⟨e', he', hee'⟩ ↦ ?_⟩
        rw [hs] at hee'
        cases hee'
        exact absurd he' (not_le.mpr (lt_succ e)))
  have hpre : γ ⁻¹' {p} = γ ⁻¹' insert p (tail c) := by
    ext s
    refine ⟨fun h ↦ Or.inl h, fun h ↦ ?_⟩
    rcases h with h | h
    · exact h
    · exact absurd (show s ∈ γ ⁻¹' tail c from h) (by rw [hc]; exact notMem_empty s)
  have hclosed : IsClosed ({p} : Set OmegaOneSuccTailSpace) := ⟨isOpen_compl_p⟩
  have hclopen : IsClopen (γ ⁻¹' {p}) :=
    ⟨hclosed.preimage γ.continuous, hpre ▸ (isOpen_insert_tail c).preimage γ.continuous⟩
  have := hclopen.eq_univ ⟨0, h0⟩
  exact (this ▸ mem_univ t : t ∈ γ ⁻¹' {p})

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace OmegaOneSuccTailSpace := by
  intro h
  obtain ⟨γ⟩ := h.joined p (pt ⊥)
  have := eq_p_of_continuous γ.toContinuousMap γ.source 1
  rw [Path.coe_toContinuousMap, γ.target] at this
  cases this

theorem fixedPointProperty : FixedPointProperty OmegaOneSuccTailSpace := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h : ∃ a, f (pt a) = p
  · obtain ⟨a, ha⟩ := h
    refine ⟨p, ?_⟩
    have hup : ∀ b, a ≤ b → f (pt b) = p := by
      intro b hab
      cases hfb : f (pt b) with
      | p => rfl
      | pt d =>
        have hO := (isOpen_insert_tail d).preimage hf
        have h1 : pt a ∈ f ⁻¹' insert p (tail d) := by
          rw [mem_preimage, ha]; exact mem_insert _ _
        have h2 := hO.1 a b hab h1
        rw [mem_preimage, hfb] at h2
        rcases h2 with h2 | ⟨e, he, hde⟩
        · cases h2
        · cases hde
          exact absurd he (not_le.mpr (lt_succ d))
    cases hfp : f p with
    | p => rfl
    | pt c =>
      have hO := isOpen_compl_p.preimage hf
      obtain ⟨a', ha'⟩ := hO.2.2 (by rw [mem_preimage, hfp]; simp)
      have := hO.1 a' (max a a') (le_max_right _ _) ha'
      rw [mem_preimage, hup _ (le_max_left _ _)] at this
      exact absurd rfl this
  · push Not at h
    have hex : ∀ a, ∃ c, f (pt a) = pt c := fun a ↦ by
      cases hfa : f (pt a) with
      | p => exact absurd hfa (h a)
      | pt c => exact ⟨c, rfl⟩
    choose g hg using hex
    have hmono : Monotone g := by
      intro a b hab
      by_contra hlt
      push Not at hlt
      have hO := (isOpen_tail (g b)).preimage hf
      have h1 : pt a ∈ f ⁻¹' tail (g b) := by
        rw [mem_preimage, hg]; exact ⟨g a, succ_le_of_lt hlt, rfl⟩
      have h2 := hO.1 a b hab h1
      rw [mem_preimage, hg] at h2
      obtain ⟨e, he, hee⟩ := h2
      cases hee
      exact absurd he (not_le.mpr (lt_succ (g b)))
    let x : ℕ → OmegaOne := fun n ↦ g^[n] ⊥
    have hxs : ∀ n, x (n + 1) = g (x n) := fun n ↦ Function.iterate_succ_apply' g n ⊥
    have hxm : ∀ n, x n ≤ x (n + 1) := by
      intro n
      induction n with
      | zero => exact bot_le
      | succ n ih => rw [hxs n, hxs (n + 1)]; exact hmono ih
    have hbdd : BddAbove (range x) := OmegaOne.bddAbove_of_countable (countable_range x)
    have hle : (⨆ n, x n) ≤ g (⨆ n, x n) :=
      ciSup_le fun n ↦ (hxm n).trans ((hxs n).symm ▸ hmono (le_ciSup hbdd n))
    refine ⟨pt (⨆ n, x n), ?_⟩
    rw [hg]
    congr 1
    refine le_antisymm ?_ hle
    by_contra hgt
    push Not at hgt
    set l := ⨆ n, x n with hl
    have hO := (isOpen_tail l).preimage hf
    have hlP : pt l ∈ f ⁻¹' tail l := by
      rw [mem_preimage, hg]; exact ⟨g l, succ_le_of_lt hgt, rfl⟩
    have hexn : ∃ n, pt (x n) ∈ f ⁻¹' tail l := by
      rcases hO.2.1 l hlP with h0 | ⟨b, hb, hbU⟩
      · refine ⟨0, ?_⟩
        have : x 0 = l := by rw [h0]; rfl
        rw [this]; exact hlP
      · obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).mp hb
        exact ⟨n, hO.1 _ _ (succ_le_of_lt hn) hbU⟩
    obtain ⟨n, hn⟩ := hexn
    rw [mem_preimage, hg] at hn
    obtain ⟨e, he, hee⟩ := hn
    cases hee
    have : g (x n) ≤ l := (hxs n) ▸ le_ciSup hbdd (n + 1)
    exact absurd (he.trans this) (not_le.mpr (lt_succ l))

end OmegaOneSuccTailSpace

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.OmegaOneSuccUpperSets
section _Consolidated_005

/-!
# `ω₁ + 1` with the upper sets containing a countable ordinal open

The space `TopologyByExample.OmegaOneSuccUpperSets`.

Let `X = ω₁ ∪ {⊤}`, ordered with `⊤` on top, and let the open sets be the upper sets that are
empty or contain a countable ordinal. Every open set is an upper set of a well-order, so it
contains everything above any of its points. Consequently:

* every subset is compact, its least element lying in any open set of a cover which then contains
  the whole subset; so `X` is Noetherian;
* a point in the closure of a set `A` is the limit of `A` itself, indexed by its own well-order:
  any open set around the point meets `A`, and then contains every later element of `A`. So `X` is
  radial;
* the set `ω₁` is not closed, since `{⊤}` is not open, yet it is sequentially closed: a sequence of
  countable ordinals is bounded by some countable ordinal `c`, so it never enters the open set
  `[c, ⊤]` around `⊤`. So `X` is not sequential.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The order `ω₁ + 1`: the countable ordinals with a top element added. -/
def OmegaOneSuccUpperSets : Type := WithTop OmegaOne

namespace OmegaOneSuccUpperSets

/-- The order of `ω₁ + 1`. -/
noncomputable instance : LinearOrder OmegaOneSuccUpperSets :=
    inferInstanceAs (LinearOrder (WithTop OmegaOne))

/-- The top element `ω₁` of `ω₁ + 1`. -/
instance : OrderTop OmegaOneSuccUpperSets := inferInstanceAs (OrderTop (WithTop OmegaOne))

/-- `ω₁ + 1` is well-ordered. -/
instance : WellFoundedLT OmegaOneSuccUpperSets := inferInstanceAs (WellFoundedLT (WithTop OmegaOne))

/-- A countable ordinal as a point of `ω₁ + 1`. -/
def embed (b : OmegaOne) : OmegaOneSuccUpperSets := (b : WithTop OmegaOne)

/-- The embedding of the countable ordinals is an order embedding. -/
theorem embed_le_embed {b c : OmegaOne} : embed b ≤ embed c ↔ b ≤ c := WithTop.coe_le_coe

/-- A countable ordinal is not the top point. -/
theorem embed_ne_top (b : OmegaOne) : embed b ≠ ⊤ := WithTop.coe_ne_top

/-- Every point other than the top is a countable ordinal. -/
theorem exists_embed_eq_of_ne_top {x : OmegaOneSuccUpperSets} (hx : x ≠ ⊤) : ∃ b, embed b = x :=
  WithTop.ne_top_iff_exists.mp hx

/-- The topology whose open sets are the upper sets that are empty or contain a countable
ordinal. -/
instance : TopologicalSpace OmegaOneSuccUpperSets where
  IsOpen s := IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun hst ↦ ?_⟩
    obtain ⟨b, hb⟩ := hs.2 (hst.mono inter_subset_left)
    obtain ⟨c, hc⟩ := ht.2 (hst.mono inter_subset_right)
    exact ⟨max b c, hs.1 (embed_le_embed.mpr (le_max_left b c)) hb,
      ht.1 (embed_le_embed.mpr (le_max_right b c)) hc⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion fun s hs ↦ (hS s hs).1, fun hne ↦ ?_⟩
    obtain ⟨x, s, hs, hx⟩ := hne
    obtain ⟨b, hb⟩ := (hS s hs).2 ⟨x, hx⟩
    exact ⟨b, s, hs, hb⟩

/-- The open sets of `ω₁ + 1`. -/
theorem isOpen_iff {s : Set OmegaOneSuccUpperSets} :
    IsOpen s ↔ IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s) :=
  Iff.rfl

/-- Every subset of `ω₁ + 1` is compact. -/
theorem isCompact (s : Set OmegaOneSuccUpperSets) : IsCompact s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsU (WellFounded.min_mem wellFounded_lt s hne))
  refine ⟨{i}, fun y hy ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  exact (isOpen_iff.mp (hUo i)).1 (WellFoundedLT.min_le hy) hi

/-- `ω₁ + 1` is Noetherian. -/
instance : NoetherianSpace OmegaOneSuccUpperSets := noetherianSpace_iff_isCompact.mpr isCompact

/-- `ω₁ + 1` is radial: a point of the closure of `A` is the limit of `A` in its own order. -/
theorem radialSpace : RadialSpace OmegaOneSuccUpperSets := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hA : A.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hx
    exact hx
  have := hA.to_subtype
  refine ⟨A, inferInstance, inferInstance, inferInstance, subset_rfl, ?_⟩
  refine tendsto_nhds.mpr fun U hU hxU ↦ ?_
  obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hU hxU
  exact mem_atTop_sets.mpr ⟨⟨y, hyA⟩, fun z hz ↦ (isOpen_iff.mp hU).1 hz hyU⟩

/-- `ω₁ + 1` is not sequential: the countable ordinals form a sequentially closed set that is
not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOneSuccUpperSets := by
  intro hseq
  have hseqcl : IsSeqClosed (range embed) := by
    intro u p hu hup
    by_contra hp
    choose v hv using hu
    obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ v
    have hN : IsOpen {a : OmegaOneSuccUpperSets | embed c ≤ a} :=
      isOpen_iff.mpr ⟨fun _ _ h h' ↦ h'.trans h, fun _ ↦ ⟨c, show embed c ≤ embed c from le_rfl⟩⟩
    have hpN : embed c ≤ p := by
      by_contra hlt
      obtain ⟨b, rfl⟩ := exists_embed_eq_of_ne_top (ne_top_of_lt (not_le.mp hlt))
      exact hp ⟨b, rfl⟩
    obtain ⟨n, hn⟩ := (hup.eventually (hN.mem_nhds hpN)).exists
    rw [← hv n, embed_le_embed] at hn
    exact (hc n).not_ge hn
  have hcl := hseqcl.isClosed
  have hopen := isOpen_compl_iff.mpr hcl
  obtain ⟨b, hb⟩ := (isOpen_iff.mp hopen).2 ⟨⊤, fun ⟨b, hb⟩ ↦ embed_ne_top b hb⟩
  exact hb ⟨b, rfl⟩

end OmegaOneSuccUpperSets

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OmegaOneTailPoint
section _Consolidated_006

/-!
# A locally compact P-space that is not locally path connected

The witness is `ω₁` with the topology of upper sets, together with one extra point `∞` whose
neighbourhoods are the sets containing `∞` and an upper set containing a tail `[α, ω₁)`. The
principal upper sets `[α, ω₁)` and the sets `{∞} ∪ [α, ω₁)` are compact open neighbourhoods, and
countable intersections of open sets are open since countably many countable ordinals are
bounded. A path starting at `∞` is constant: the ordinals it meets on a countable dense subset of
the open set where it is not `∞` are bounded by some `β`, so the preimage of the open set
`{∞} ∪ (β, ω₁)` is the preimage of `∞`, which is therefore clopen. As `∞` is not isolated, the
space is not locally path connected.

The declarations are in the namespace `TopologyByExample.OmegaOneTailPoint`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OmegaOneTailPoint

/-- The countable ordinals with an extra point `none`. -/
def TailSpace : Type := Option OmegaOne

namespace TailSpace

/-- Open sets: upper sets of ordinals, containing a tail if they contain `none`. -/
instance : TopologicalSpace TailSpace where
  IsOpen U := (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
    (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ ↦ ⟨⊥, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨c, hc⟩ := hV.2 h.2
    exact ⟨max a c, fun b hb ↦ ⟨ha b ((le_max_left _ _).trans hb),
      hc b ((le_max_right _ _).trans hb)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion_of_mem ((hS U hUS).1 a b hab hU) hUS
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      obtain ⟨a, ha⟩ := (hS U hUS).2 hU
      exact ⟨a, fun b hb ↦ mem_sUnion_of_mem (ha b hb) hUS⟩

/-- The defining description of the open sets. -/
theorem isOpenIff {U : Set TailSpace} : IsOpen U ↔
    (∀ a b : OmegaOne, a ≤ b → some a ∈ U → some b ∈ U) ∧
      (none ∈ U → ∃ a : OmegaOne, ∀ b, a ≤ b → some b ∈ U) :=
  Iff.rfl

/-- The tail `[a, ω₁)`, with `none` added when `withNone` holds. -/
def tail (a : OmegaOne) (withNone : Prop) : Set TailSpace :=
  {x | x = none ∧ withNone ∨ ∃ b, a ≤ b ∧ x = some b}

/-- The tails are open. -/
theorem isOpenTail (a : OmegaOne) (p : Prop) : IsOpen (tail a p) := by
  refine ⟨fun c b hcb h ↦ ?_, fun _ ↦ ⟨a, fun b hb ↦ Or.inr ⟨b, hb, rfl⟩⟩⟩
  rcases h with ⟨h, -⟩ | ⟨d, hd, h⟩
  · cases h
  · cases h
    exact Or.inr ⟨b, hd.trans hcb, rfl⟩

/-- A tail is contained in every open set containing its points `none` (if present) and `a`. -/
theorem tailSubset {a : OmegaOne} {p : Prop} {U : Set TailSpace} (hU : IsOpen U)
    (ha : some a ∈ U) (hn : p → none ∈ U) : tail a p ⊆ U := by
  rintro _ (⟨rfl, hp⟩ | ⟨b, hb, rfl⟩)
  · exact hn hp
  · exact hU.1 a b hb ha

/-- The tails are compact. -/
theorem isCompactTail (a : OmegaOne) (p : Prop) : IsCompact (tail a p) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (Or.inr ⟨a, le_rfl, rfl⟩ : some a ∈ tail a p))
  by_cases hp : p
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hcover (Or.inl ⟨rfl, hp⟩ : (none : TailSpace) ∈ tail a p))
    refine ⟨{i, j}, ?_⟩
    rintro _ (⟨rfl, -⟩ | ⟨b, hb, rfl⟩)
    · exact mem_iUnion₂.2 ⟨j, by simp, hj⟩
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩
  · refine ⟨{i}, ?_⟩
    rintro _ (⟨rfl, hp'⟩ | ⟨b, hb, rfl⟩)
    · exact (hp hp').elim
    · exact mem_iUnion₂.2 ⟨i, by simp, (hU i).1 a b hb hi⟩

/-- The tails form compact open neighbourhood bases. -/
instance : LocallyCompactSpace TailSpace := by
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
  cases x with
  | none =>
    obtain ⟨a, ha⟩ := hU.2 hxU
    exact ⟨tail a True, (isOpenTail a True).mem_nhds (Or.inl ⟨rfl, trivial⟩),
      (tailSubset hU (ha a le_rfl) fun _ ↦ hxU).trans hUn, isCompactTail a True⟩
  | some a =>
    exact ⟨tail a False, (isOpenTail a False).mem_nhds (Or.inr ⟨a, le_rfl, rfl⟩),
      (tailSubset hU hxU False.elim).trans hUn, isCompactTail a False⟩

/-- Countably many countable ordinals are bounded, so the space is a P-space. -/
instance : PSpace TailSpace := by
  refine ⟨fun s ⟨T, hTo, hT, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun a b hab h t ht ↦ (hTo t ht).1 a b hab (h t ht), fun h ↦ ?_⟩
  choose! g hg using fun t (ht : t ∈ T) ↦ (hTo t ht).2 (h t ht)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hT.image g)
  exact ⟨β, fun b hb t ht ↦ hg t ht b ((hβ (mem_image_of_mem g ht)).trans hb)⟩

/-- A path starting at `none` stays at `none`. -/
theorem pathConst (γ : C(unitInterval, TailSpace)) (h0 : γ 0 = none) : γ 1 = none := by
  set P : Set unitInterval := γ ⁻¹' {none}
  set O : Set unitInterval := γ ⁻¹' ({none}ᶜ : Set TailSpace)
  have hO : IsOpen O := by
    refine (isOpenIff.2 ⟨fun a b _ _ h ↦ ?_, fun h ↦ (h rfl).elim⟩).preimage γ.continuous
    cases h
  have hPO : P = Oᶜ := by simp only [P, O, preimage_compl, compl_compl]
  obtain ⟨D, hD, hDO, hOD⟩ := exists_countable_dense_subset O
  have hC : {c : OmegaOne | ∃ d ∈ D, γ d = some c}.Countable := by
    refine ((hD.image γ).preimage (Option.some_injective _)).mono ?_
    rintro c ⟨d, hd, hdc⟩
    exact ⟨d, hd, hdc⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hC
  obtain ⟨β', hβ'⟩ := exists_gt β
  have hPeq : P = γ ⁻¹' tail β' True := by
    ext t
    refine ⟨fun ht ↦ Or.inl ⟨ht, trivial⟩, ?_⟩
    rintro (⟨ht, -⟩ | ⟨b, hb, hγt⟩)
    · exact ht
    · exfalso
      have htO : t ∈ O := by
        change γ t ∈ ({none}ᶜ : Set TailSpace)
        rw [hγt]
        intro h
        cases h
      obtain ⟨d, hdV, hdD⟩ := mem_closure_iff.1 (hOD htO) _
        ((isOpenTail β' False).preimage γ.continuous) (Or.inr ⟨b, hb, hγt⟩)
      rcases hdV with ⟨-, hF⟩ | ⟨c, hc, hγd⟩
      · exact hF
      · exact (not_le.2 (hβ'.trans_le hc)) (hβ ⟨d, hdD, hγd⟩)
  have hclopen : IsClopen P :=
    ⟨hPO ▸ hO.isClosed_compl, hPeq ▸ (isOpenTail β' True).preimage γ.continuous⟩
  have h1 : (1 : unitInterval) ∈ P := hclopen.eq_univ ⟨0, h0⟩ ▸ mem_univ _
  exact h1

/-- The space is not locally path connected: the path component of `none` is `{none}`. -/
theorem notLocallyPathConnectedSpace : ¬ LocallyPathConnectedSpace TailSpace := by
  intro _
  obtain ⟨a, ha⟩ := (isOpenIff.1 (IsOpen.pathComponent (X := TailSpace) none)).2
    (mem_pathComponent_self (X := TailSpace) none)
  have hj : @Joined TailSpace _ none (some a) := ha a le_rfl
  have := pathConst hj.somePath.toContinuousMap hj.somePath.source
  have h := hj.somePath.target.symm.trans this
  cases h

end TailSpace

end TopologyByExample.OmegaOneTailPoint

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.OmegaOneTailSpace
section _Consolidated_007

/-!
# A Noetherian P-space that is not locally path connected

The space `TopologyByExample.OmegaOneTailSpace`.

The points are the countable ordinals `ω₁` together with an extra point `p`. A set is open when
its ordinal part is an upper set, and it contains some ordinal if it contains `p`.

* Every subset is compact (one open set containing the least ordinal of the subset contains all
  its ordinals), so the space is Noetherian.
* A countable intersection of open sets is open: if it contains `p`, each set contains an
  ordinal, and a common upper bound of these countably many ordinals lies in all of them.
* No path leaves `p`. The ordinal values of a path are countable: each value `a` is the least
  value on a basic open set of the unit interval mapped into `[a, ω₁)`. If `b` bounds them, then
  the preimage of `{p}` equals the preimage of the open set `{p} ∪ [b, ω₁)`, and `{p}` is closed,
  so the preimage of `p` is clopen and the path is constant. Every neighbourhood of `p` contains
  an ordinal, so no neighbourhood of `p` is path connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The countable ordinals with an extra point. -/
inductive OmegaOneTailSpace : Type
  /-- The extra point. -/
  | p : OmegaOneTailSpace
  /-- A countable ordinal. -/
  | pt (a : OmegaOne) : OmegaOneTailSpace

namespace OmegaOneTailSpace

/-- Open sets have an upward-closed ordinal part, and contain an ordinal if they contain `p`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneTailSpace where
  IsOpen U := (∀ a b, a ≤ b → pt a ∈ U → pt b ∈ U) ∧ (p ∈ U → ∃ a, pt a ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a b hab h ↦ ⟨hU.1 a b hab h.1, hV.1 a b hab h.2⟩, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 a _ (le_max_left a b) ha, hV.1 b _ (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a b hab ⟨U, hUS, hU⟩ ↦ ⟨U, hUS, (hS U hUS).1 a b hab hU⟩, fun ⟨U, hUS, hU⟩ ↦ ?_⟩
    obtain ⟨a, ha⟩ := (hS U hUS).2 hU
    exact ⟨a, U, hUS, ha⟩

theorem pSpace : PSpace OmegaOneTailSpace := by
  refine ⟨fun s ⟨T, hTo, hTc, hsT⟩ ↦ ?_⟩
  subst hsT
  refine ⟨fun a b hab h U hU ↦ (hTo U hU).1 a b hab (h U hU), fun h ↦ ?_⟩
  have hT : ∀ U : T, ∃ a, pt a ∈ (U : Set OmegaOneTailSpace) := fun U ↦
    (hTo U U.property).2 (h U U.property)
  choose f hf using hT
  have : Countable T := hTc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨b, fun U hU ↦ (hTo U hU).1 _ b (hb ⟨⟨U, hU⟩, rfl⟩) (hf ⟨U, hU⟩)⟩

theorem isCompact (S : Set OmegaOneTailSpace) : IsCompact S := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have h1 : ∃ t : Finset ι, ∀ a, pt a ∈ S → pt a ∈ ⋃ i ∈ t, U i := by
    by_cases hO : ∃ a, pt a ∈ S
    · let a₀ := WellFoundedLT.min {a | pt a ∈ S} hO
      have ha₀ : pt a₀ ∈ S := wellFounded_lt.min_mem {a | pt a ∈ S} hO
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ha₀)
      exact ⟨{i}, fun a ha ↦ mem_biUnion (Finset.mem_singleton_self i)
        ((hU i).1 a₀ a (WellFoundedLT.min_le (s := {a | pt a ∈ S}) ha) hi)⟩
    · exact ⟨∅, fun a ha ↦ (hO ⟨a, ha⟩).elim⟩
  have h2 : ∃ t : Finset ι, p ∈ S → p ∈ ⋃ i ∈ t, U i := by
    by_cases hp : p ∈ S
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hp)
      exact ⟨{i}, fun _ ↦ mem_biUnion (Finset.mem_singleton_self i) hi⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  obtain ⟨t₁, ht₁⟩ := h1
  obtain ⟨t₂, ht₂⟩ := h2
  refine ⟨t₁ ∪ t₂, fun x hx ↦ ?_⟩
  have hsub : ∀ t : Finset ι, t ⊆ t₁ ∪ t₂ → ⋃ i ∈ t, U i ⊆ ⋃ i ∈ t₁ ∪ t₂, U i :=
    fun t ht ↦ biUnion_subset_biUnion_left fun i hi ↦ ht hi
  rcases x with _ | a
  · exact hsub t₂ Finset.subset_union_right (ht₂ hx)
  · exact hsub t₁ Finset.subset_union_left (ht₁ a hx)

instance : NoetherianSpace OmegaOneTailSpace := noetherianSpace_iff_isCompact.mpr isCompact

/-- The ordinals at least `a`. -/
def tail (a : OmegaOne) : Set OmegaOneTailSpace := {x | ∃ b, a ≤ b ∧ x = pt b}

theorem isOpen_tail (a : OmegaOne) : IsOpen (tail a) := by
  refine ⟨fun b c hbc ⟨d, had, hd⟩ ↦ ⟨c, ?_, rfl⟩, fun ⟨b, _, hb⟩ ↦ absurd hb (by simp)⟩
  cases hd
  exact had.trans hbc

/-- Every path starting at `p` stays at `p`. -/
theorem eq_p_of_continuous (γ : C(unitInterval, OmegaOneTailSpace)) (h0 : γ 0 = p)
    (t : unitInterval) :
    γ t = p := by
  classical
  let A : Set OmegaOne := {a | ∃ s, γ s = pt a}
  have hA : A.Countable := by
    have key : ∀ a ∈ A, ∃ B ∈ countableBasis unitInterval,
        (∃ s ∈ B, γ s = pt a) ∧ B ⊆ γ ⁻¹' tail a := by
      rintro a ⟨s, hs⟩
      obtain ⟨B, hB, hsB, hBsub⟩ := (isBasis_countableBasis unitInterval).exists_subset_of_mem_open
        (show s ∈ γ ⁻¹' tail a from ⟨a, le_rfl, hs⟩) ((isOpen_tail a).preimage γ.continuous)
      exact ⟨B, hB, ⟨s, hsB, hs⟩, hBsub⟩
    choose! B hB hBa hBsub using key
    refine MapsTo.countable_of_injOn (fun a ha ↦ hB a ha) (fun a ha a' ha' heq ↦ ?_)
      (countable_countableBasis unitInterval)
    obtain ⟨s, hs, hsa⟩ := hBa a ha
    obtain ⟨s', hs', hsa'⟩ := hBa a' ha'
    obtain ⟨c, hc, hc'⟩ := hBsub a' ha' (heq ▸ hs)
    obtain ⟨c', hc2, hc2'⟩ := hBsub a ha (heq ▸ hs')
    rw [hsa] at hc'
    rw [hsa'] at hc2'
    cases hc'
    cases hc2'
    exact le_antisymm hc2 hc
  obtain ⟨b₀, hb₀⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨b, hb⟩ := exists_gt b₀
  let O : Set OmegaOneTailSpace := insert p (tail b)
  have hO : IsOpen O := by
    refine ⟨fun c d hcd hc ↦ ?_, fun _ ↦ ⟨b, Or.inr ⟨b, le_rfl, rfl⟩⟩⟩
    rcases hc with hc | hc
    · exact absurd hc (by simp)
    · exact Or.inr ((isOpen_tail b).1 c d hcd hc)
  have hpre : γ ⁻¹' {p} = γ ⁻¹' O := by
    ext s
    simp only [mem_preimage, mem_singleton_iff]
    refine ⟨fun h ↦ Or.inl h, fun h ↦ ?_⟩
    rcases h with h | ⟨c, hc, hsc⟩
    · exact h
    · exact absurd (hb₀ ⟨s, hsc⟩) (not_le.mpr (hb.trans_le hc))
  have hclosed : IsClosed ({p} : Set OmegaOneTailSpace) := by
    refine ⟨⟨fun a b _ _ ↦ by simp, fun h ↦ absurd h (by simp)⟩⟩
  have hclopen : IsClopen (γ ⁻¹' {p}) :=
    ⟨hclosed.preimage γ.continuous, hpre ▸ hO.preimage γ.continuous⟩
  have := hclopen.eq_univ ⟨0, h0⟩
  exact (this ▸ mem_univ t : t ∈ γ ⁻¹' {p})

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace OmegaOneTailSpace := by
  intro h
  obtain ⟨V, ⟨hV, hVpc⟩, -⟩ := (path_connected_basis p).mem_iff.mp univ_mem
  obtain ⟨O, hOV, hO, hpO⟩ := mem_nhds_iff.mp hV
  obtain ⟨a, ha⟩ := hO.2 hpO
  obtain ⟨γ⟩ := (hVpc.joinedIn p (mem_of_mem_nhds hV) (pt a) (hOV ha)).joined
  have := eq_p_of_continuous γ.toContinuousMap γ.source 1
  rw [Path.coe_toContinuousMap, γ.target] at this
  cases this

end OmegaOneTailSpace

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.OmegaOneUpperPlusPoint
section _Consolidated_008

/-!
# `[0, ω₁)` with upper-set topology and an extra point

The space `TopologyByExample.OmegaOneUpperPlusPoint`.

Add a point `p` to `[0, ω₁)` and call a set open when its ordinal part is an upper set (a final
segment), nonempty if the set contains `p`. Countably many countable ordinals are bounded, so a
countable intersection of open sets is open: the space is a P-space. Every open set is compact (a
member of a cover containing the least ordinal of the set covers its ordinal part), so it is way
below itself and the space is core-compact. Along a path the preimage of `p` is closed, and it is
open because the ordinal values on a convergent sequence are bounded and so stay away from a
neighbourhood of `p`; so no path joins `p` to an ordinal, while every neighbourhood of `p`
contains ordinals. Hence the space is not locally path-connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The ordinals below `ω₁` together with one extra point `none`. -/
def OmegaOneUpperPlusPoint : Type := Option OmegaOne

namespace OmegaOneUpperPlusPoint

/-- The extra point. -/
def extraPoint : OmegaOneUpperPlusPoint := none

/-- The ordinal `a` as a point of the space. -/
def ofOrdinal (a : OmegaOne) : OmegaOneUpperPlusPoint := some a

/-- The ordinal part of a set. -/
def ordinalPart (U : Set OmegaOneUpperPlusPoint) : Set OmegaOne := ofOrdinal ⁻¹' U

/-- A set is open when its ordinal part is an upper set, nonempty if the set
contains `extraPoint`. -/
instance : TopologicalSpace OmegaOneUpperPlusPoint where
  IsOpen U := IsUpperSet (ordinalPart U) ∧ (extraPoint ∈ U → (ordinalPart U).Nonempty)
  isOpen_univ := ⟨isUpperSet_univ, fun _ => ⟨⊥, mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h => ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 (le_max_left a b) ha, hV.1 (le_max_right a b) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h => ?_⟩
    · intro a b hab ha
      obtain ⟨U, hU, haU⟩ := mem_sUnion.1 ha
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).1 hab haU⟩
    · obtain ⟨U, hU, hpU⟩ := mem_sUnion.1 h
      obtain ⟨a, ha⟩ := (hS U hU).2 hpU
      exact ⟨a, mem_sUnion.2 ⟨U, hU, ha⟩⟩

/-- The open sets of the space. -/
theorem isOpen_iff (U : Set OmegaOneUpperPlusPoint) :
    IsOpen U ↔ IsUpperSet (ordinalPart U) ∧ (extraPoint ∈ U → (ordinalPart U).Nonempty) := Iff.rfl

/-- The space is a P-space. -/
instance : PSpace OmegaOneUpperPlusPoint := by
  refine ⟨fun s ⟨T, hT, hTc, hsT⟩ => ?_⟩
  subst hsT
  refine ⟨fun a b hab ha => mem_sInter.2 fun U hU => (hT U hU).1 hab (mem_sInter.1 ha U hU),
    fun hp => ?_⟩
  have h : ∀ U : T, ∃ a, a ∈ ordinalPart U := fun U =>
    (hT U U.property).2 (mem_sInter.1 hp U U.property)
  choose f hf using h
  have : Countable T := hTc.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  exact ⟨b, mem_sInter.2 fun U hU => (hT U hU).1 (hb ⟨⟨U, hU⟩, rfl⟩) (hf ⟨U, hU⟩)⟩

/-- Every open cover of a set has a finite subcover. -/
theorem finite_subcover {U : Set OmegaOneUpperPlusPoint} (𝒰 : Set (Set OmegaOneUpperPlusPoint))
    (h𝒰 : ∀ W ∈ 𝒰, IsOpen W) (hcov : U ⊆ ⋃₀ 𝒰) : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ U ⊆ ⋃₀ ℱ := by
  -- a member covering `extraPoint` if needed
  have hp : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ (extraPoint ∈ U → extraPoint ∈ ⋃₀ ℱ) := by
    by_cases hpU : extraPoint ∈ U
    · obtain ⟨W, hW, hpW⟩ := mem_sUnion.1 (hcov hpU)
      exact ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W, fun _ => mem_sUnion.2
        ⟨W, rfl, hpW⟩⟩
    · exact ⟨∅, empty_subset _, finite_empty, fun h => absurd h hpU⟩
  obtain ⟨ℱ₁, hℱ₁, hℱ₁f, hℱ₁p⟩ := hp
  -- a member covering the ordinal part
  have ho : ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ ∀ a ∈ ordinalPart U, ofOrdinal a ∈ ⋃₀ ℱ := by
    rcases (ordinalPart U).eq_empty_or_nonempty with h | h
    · exact ⟨∅, empty_subset _, finite_empty, fun a ha => by rw [h] at ha; exact absurd ha id⟩
    · obtain ⟨a, ha, hmin⟩ := WellFounded.has_min wellFounded_lt _ h
      obtain ⟨W, hW, haW⟩ := mem_sUnion.1 (hcov ha)
      refine ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W, fun b hb => mem_sUnion.2
        ⟨W, rfl, (h𝒰 W hW).1 (not_lt.1 (hmin b hb)) haW⟩⟩
  obtain ⟨ℱ₂, hℱ₂, hℱ₂f, hℱ₂o⟩ := ho
  refine ⟨ℱ₁ ∪ ℱ₂, union_subset hℱ₁ hℱ₂, hℱ₁f.union hℱ₂f, fun x hx => ?_⟩
  cases x with
  | none => exact sUnion_mono subset_union_left (hℱ₁p hx)
  | some a => exact sUnion_mono subset_union_right (hℱ₂o a hx)

/-- The space is core-compact: every open set is way below itself. -/
instance : CoreCompactSpace OmegaOneUpperPlusPoint :=
  ⟨fun U hU _ hx => ⟨U, hU, hx, subset_rfl, fun 𝒰 h𝒰 hcov => finite_subcover 𝒰 h𝒰 hcov⟩⟩

/-- No path joins `extraPoint` to an ordinal. -/
theorem not_joined (a : OmegaOne) : ¬ Joined extraPoint (ofOrdinal a) := by
  rintro ⟨γ⟩
  let S : Set unitInterval := γ ⁻¹' {extraPoint}
  have hord : IsOpen ({extraPoint}ᶜ : Set OmegaOneUpperPlusPoint) :=
    (isOpen_iff _).2 ⟨fun _ y _ _ => Option.some_ne_none y, fun h => absurd rfl h⟩
  have hclosed : IsClosed S := ⟨hord.preimage γ.continuous⟩
  have hopen : IsOpen S := by
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro t ht
    by_contra htS
    simp only [S, mem_compl_iff, not_not, mem_preimage, mem_singleton_iff] at htS
    obtain ⟨u, hu, hut⟩ := mem_closure_iff_seq_limit.1 ht
    have hval : ∀ n, ∃ α, γ (u n) = ofOrdinal α := fun n => by
      cases h : γ (u n) with
      | none => exact absurd h (hu n)
      | some α => exact ⟨α, rfl⟩
    choose α hα using hval
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    obtain ⟨c, hc⟩ := exists_gt b
    let W : Set OmegaOneUpperPlusPoint := {x | x = extraPoint ∨ ∃ β, x = ofOrdinal β ∧ c ≤ β}
    have hW : IsOpen W := by
      refine (isOpen_iff _).2 ⟨fun β β' hββ' hβ => ?_, fun _ => ⟨c, Or.inr ⟨c, rfl, le_rfl⟩⟩⟩
      rcases hβ with h | ⟨δ, hδ, hcδ⟩
      · cases h
      · cases hδ
        exact Or.inr ⟨β', rfl, hcδ.trans hββ'⟩
    have hev := ((γ.continuous.tendsto t).comp hut).eventually_mem (hW.mem_nhds (Or.inl htS))
    obtain ⟨n, hn⟩ := hev.exists
    rcases hn with h | ⟨δ, hδ, hcδ⟩
    · exact hu n h
    · have hδ' : ofOrdinal (α n) = ofOrdinal δ := (hα n).symm.trans hδ
      cases hδ'
      exact absurd (hc.trans_le hcδ) (not_lt.2 (hb ⟨n, rfl⟩))
  have h0 : (0 : unitInterval) ∈ S := by simp [S, γ.source]
  have := (IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩) ▸ mem_univ (1 : unitInterval)
  have h1 : γ 1 = extraPoint := this
  rw [γ.target] at h1
  exact Option.some_ne_none a h1

/-- The space is not locally path-connected. -/
theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace OmegaOneUpperPlusPoint := by
  intro h
  have hU := IsOpen.pathComponent extraPoint
  obtain ⟨a, ha⟩ := hU.2 (mem_pathComponent_self extraPoint)
  exact not_joined a ha

end OmegaOneUpperPlusPoint

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.OmegaTwoCountablyClosedBounded
section _Consolidated_009

/-!
# A sequentially compact space with KC square that is not sober

Let `W` be the well-ordered set `ω₂`. Declare a subset of `W` closed when it is the whole space, or
when it is bounded above and contains the least upper bound of each of its nonempty countable
subsets.

* Every set of fewer than `ℵ₂` points is bounded, so countable sets have least upper bounds.
* A sequence has a subsequence that is either eventually constant or strictly increasing; a
  strictly increasing sequence converges to its least upper bound, because a closed set not
  containing it contains only finitely many terms. So the space is sequentially compact.
* A compact set `K` is bounded. Otherwise, let `A` be the set of points of `K` with countably many
  predecessors in `K`. Every countable subset of `A` has a strict upper bound in `A`, and `A` has at
  most `ℵ₁` points, so it has a least upper bound `δ`. The sets `{z | a ≤ z < δ}`, `a ∈ A`, are
  closed and form a decreasing family meeting `K`, with empty intersection.
* Bounded initial segments `{z | z ≤ b}` are closed and Hausdorff in the subspace topology, so
  a compact subset of the square lies in a closed Hausdorff subspace and is closed.
* Singletons are closed and two proper closed sets cannot cover the space, so the space is
  irreducible without a generic point: it is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Ordinal hiding univ
open Cardinal hiding univ

namespace TopologyByExample.OmegaTwoCountablyClosedBounded

/-- The underlying set: the ordinal `ω₂` as a well-ordered type. -/
def Space : Type := (ω_ 2 : Ordinal.{0}).ToType

/-- The order of `ω₂`. -/
instance : LinearOrder Space := inferInstanceAs (LinearOrder (ω_ 2 : Ordinal.{0}).ToType)

/-- The order of `ω₂` is a well-order. -/
instance : WellFoundedLT Space := inferInstanceAs (WellFoundedLT (ω_ 2 : Ordinal.{0}).ToType)

/-- The space is nonempty. -/
instance : Nonempty Space := ⟨ToType.mk ⟨0, omega_pos 2⟩⟩

/-- The ordinal corresponding to a point. -/
def toOrd (x : Space) : Ordinal.{0} :=
  ((ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm x : Iio (ω_ 2 : Ordinal.{0}))

/-- The order of the space is the order of the corresponding ordinals. -/
theorem toOrd_lt_toOrd {x y : Space} : toOrd x < toOrd y ↔ x < y := by
  unfold toOrd
  rw [Subtype.coe_lt_coe]
  exact (ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm.lt_iff_lt

/-- The cofinality of `ω₂` is `ℵ₂`. -/
theorem cof_omega_two : (ω_ 2 : Ordinal.{0}).cof = ℵ_ 2 := by
  have := cof_omega_add_one (1 : Ordinal.{0})
  rwa [one_add_one_eq_two] at this

/-- Every set of fewer than `ℵ₂` points has a strict upper bound. -/
theorem exists_gt_of_mk_lt (s : Set Space) (hs : #s < ℵ_ 2) : ∃ b : Space, ∀ x ∈ s, x < b := by
  have ho : ⨆ i : s, toOrd i + 1 < ω_ 2 :=
    iSup_add_one_lt_of_lt_cof (by rwa [cof_omega_two]) fun i ↦
      ((ToType.mk (o := (ω_ 2 : Ordinal.{0}))).symm i.val).property
  refine ⟨ToType.mk ⟨_, ho⟩, fun x hx ↦ toOrd_lt_toOrd.1 ?_⟩
  have : toOrd (ToType.mk ⟨_, ho⟩) = ⨆ i : s, toOrd i + 1 := by simp [toOrd]
  rw [this]
  exact (lt_add_one _).trans_le (Ordinal.le_iSup (fun i : s ↦ toOrd i + 1) ⟨x, hx⟩)

/-- Every countable set of points has a strict upper bound. -/
theorem exists_gt_of_countable {s : Set Space} (hs : s.Countable) : ∃ b : Space, ∀ x ∈ s, x < b :=
  exists_gt_of_mk_lt s ((mk_le_aleph0_iff.2 hs.to_subtype).trans_lt
    (aleph0_lt_aleph_one.trans (aleph_lt_aleph.2 one_lt_two)))

/-- Every set with an upper bound has a least upper bound. -/
theorem exists_isLUB {s : Set Space} (hs : BddAbove s) : ∃ y, IsLUB s y := by
  obtain ⟨y, hy, hmin⟩ := wellFounded_lt.has_min (upperBounds s) hs
  exact ⟨y, hy, fun z hz ↦ not_lt.1 (hmin z hz)⟩

/-- The closed sets: the whole space, and the bounded sets containing the least upper bound of
each of their nonempty countable subsets. -/
def IsClosedSet (S : Set Space) : Prop :=
  S = univ ∨ (BddAbove S ∧
    ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S)

/-- The topology whose closed sets are those of `IsClosedSet`. -/
instance : TopologicalSpace Space := TopologicalSpace.ofClosed {S | IsClosedSet S}
  (Or.inr ⟨bddAbove_empty, fun _ hC _ ⟨c, hc⟩ ↦ absurd (hC hc) (notMem_empty c)⟩)
  (by
    intro F hF
    by_cases h : ∀ S ∈ F, S = univ
    · exact Or.inl (sInter_eq_univ.2 h)
    push Not at h
    obtain ⟨S₀, hS₀, hne⟩ := h
    have hb := ((hF hS₀).resolve_left hne).1
    refine Or.inr ⟨hb.mono (sInter_subset_of_mem hS₀), fun C hC hCc hCn y hy S hS ↦ ?_⟩
    rcases hF hS with rfl | ⟨_, hS'⟩
    · exact mem_univ y
    · exact hS' C (hC.trans (sInter_subset_of_mem hS)) hCc hCn y hy)
  (by
    rintro A (rfl | ⟨hA, hA'⟩) B hB
    · exact Or.inl (univ_union _)
    rcases hB with rfl | ⟨hB, hB'⟩
    · exact Or.inl (union_univ _)
    refine Or.inr ⟨hA.union hB, fun C hC hCc hCn y hy ↦ ?_⟩
    by_cases hCA : (C ∩ A).Nonempty
    · by_cases hCB : (C ∩ B).Nonempty
      · obtain ⟨a, ha⟩ := exists_isLUB (hA.mono inter_subset_right)
        obtain ⟨b, hb⟩ := exists_isLUB (hB.mono inter_subset_right)
        have hCAB : C = (C ∩ A) ∪ (C ∩ B) := by
          rw [← inter_union_distrib_left, inter_eq_left.2 hC]
        have hy' : y = a ⊔ b := hy.unique (hCAB ▸ ha.union hb)
        rw [hy']
        rcases le_total a b with hab | hab
        · rw [sup_eq_right.2 hab]
          exact Or.inr (hB' _ inter_subset_right (hCc.mono inter_subset_left) hCB b hb)
        · rw [sup_eq_left.2 hab]
          exact Or.inl (hA' _ inter_subset_right (hCc.mono inter_subset_left) hCA a ha)
      · have : C ⊆ A := fun c hc ↦
          ((hC hc).resolve_right fun hcB ↦ hCB ⟨c, hc, hcB⟩)
        exact Or.inl (hA' C this hCc hCn y hy)
    · have : C ⊆ B := fun c hc ↦ ((hC hc).resolve_left fun hcA ↦ hCA ⟨c, hc, hcA⟩)
      exact Or.inr (hB' C this hCc hCn y hy))

/-- Closedness in the space. -/
theorem isClosed_iff {S : Set Space} : IsClosed S ↔ IsClosedSet S := by
  rw [← isOpen_compl_iff]
  change IsClosedSet Sᶜᶜ ↔ _
  rw [compl_compl]

/-- A bounded set containing the least upper bounds of its nonempty countable subsets is closed. -/
theorem isClosed_of {S : Set Space} (hS : BddAbove S)
    (h : ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S) : IsClosed S :=
  isClosed_iff.2 (Or.inr ⟨hS, h⟩)

/-- A closed set other than the whole space is bounded and contains the least upper bounds of its
nonempty countable subsets. -/
theorem IsClosedSet.of_ne_univ {S : Set Space} (hS : IsClosed S) (hne : S ≠ univ) :
    BddAbove S ∧ ∀ C ⊆ S, C.Countable → C.Nonempty → ∀ y, IsLUB C y → y ∈ S :=
  (isClosed_iff.1 hS).resolve_left hne

/-- Initial segments `{z | a < z ≤ b}` are closed. -/
theorem isClosed_Ioc (a b : Space) : IsClosed (Ioc a b) :=
  isClosed_of bddAbove_Ioc fun _ hC _ ⟨_, hc⟩ _ hy ↦
    ⟨(hC hc).1.trans_le (hy.1 hc), hy.2 fun _ hz ↦ (hC hz).2⟩

/-- Initial segments `{z | z ≤ b}` are closed. -/
theorem isClosed_Iic (b : Space) : IsClosed (Iic b) :=
  isClosed_of bddAbove_Iic fun _ hC _ _ _ hy ↦ hy.2 fun _ hz ↦ hC hz

/-- Singletons are closed. -/
theorem isClosed_singleton' (x : Space) : IsClosed ({x} : Set Space) :=
  isClosed_of bddAbove_singleton fun C hC _ ⟨c, hc⟩ y hy ↦ by
    have : C = {x} := eq_singleton_iff_unique_mem.2 ⟨hC hc ▸ hc, fun z hz ↦ hC hz⟩
    rw [this] at hy
    exact (isLUB_singleton.unique hy).symm

/-- The space has no largest point. -/
theorem exists_gt (x : Space) : ∃ y, x < y := by
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_singleton x)
  exact ⟨b, hb x rfl⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) x
  · set f : ℕ → Space := fun n ↦ x (g n)
    have hf : StrictMono f := fun m n h ↦ hg m n h
    obtain ⟨s, hs⟩ := exists_isLUB (s := range f)
      (let ⟨b, hb⟩ := exists_gt_of_countable (countable_range f); ⟨b, fun z hz ↦ (hb z hz).le⟩)
    refine ⟨s, mem_univ _, g, g.strictMono, ?_⟩
    rw [tendsto_nhds]
    intro U hU hsU
    by_contra hev
    have hfr : ∃ᶠ n in atTop, f n ∈ Uᶜ := not_eventually.1 hev
    have hF : Uᶜ ≠ univ := fun h ↦ (h ▸ mem_univ s : s ∈ Uᶜ) hsU
    obtain ⟨-, hF'⟩ := IsClosedSet.of_ne_univ hU.isClosed_compl hF
    rw [frequently_atTop] at hfr
    refine hF' (range f ∩ Uᶜ) inter_subset_right ((countable_range f).mono inter_subset_left)
      (let ⟨n, _, hn⟩ := hfr 0; ⟨f n, mem_range_self n, hn⟩) s
      ⟨fun z hz ↦ hs.1 hz.1, fun b hb ↦ hs.2 ?_⟩ hsU
    rintro _ ⟨n, rfl⟩
    obtain ⟨m, hm, hmU⟩ := hfr n
    exact (hf.monotone hm).trans (hb ⟨mem_range_self m, hmU⟩)
  · obtain ⟨_, ⟨m, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range fun n ↦ x (g n)) (range_nonempty _)
    refine ⟨x (g m), mem_univ _, g, g.strictMono, tendsto_const_nhds.congr' ?_⟩
    filter_upwards [eventually_ge_atTop m] with n hn
    rcases hn.eq_or_lt with rfl | hn
    · rfl
    · exact le_antisymm (not_lt.1 (hmin _ (mem_range_self n))) (not_lt.1 (hg m n hn))

/-- Every compact set is bounded above. -/
theorem bddAbove_of_isCompact {K : Set Space} (hK : IsCompact K) : BddAbove K := by
  by_contra hKb
  rw [not_bddAbove_iff] at hKb
  set A : Set Space := {k ∈ K | (K ∩ Iio k).Countable}
  -- every countable subset of `A` has a strict upper bound in `A`
  have hA : ∀ D ⊆ A, D.Countable → ∃ a ∈ A, ∀ d ∈ D, d < a := by
    intro D hDA hD
    obtain ⟨b, hb⟩ := exists_gt_of_countable hD
    obtain ⟨k, hkK, hbk⟩ := hKb b
    obtain ⟨a, ⟨haK, ha⟩, hmin⟩ := wellFounded_lt.has_min {k ∈ K | ∀ d ∈ D, d < k}
      ⟨k, hkK, fun d hd ↦ (hb d hd).trans hbk⟩
    refine ⟨a, ⟨haK, ?_⟩, ha⟩
    refine ((hD.biUnion fun d hd ↦ ((hDA hd).2.insert d)).mono ?_)
    rintro z ⟨hzK, hza⟩
    have : ¬ ∀ d ∈ D, d < z := fun h ↦ hmin z ⟨hzK, h⟩ hza
    push Not at this
    obtain ⟨d, hd, hdz⟩ := this
    refine mem_biUnion hd ?_
    rcases hdz.eq_or_lt with rfl | hdz
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hzK, hdz⟩
  -- `A` has at most `ℵ₁` points
  have hAcard : #A < ℵ_ 2 := by
    refine lt_of_le_of_lt ?_ (aleph_lt_aleph.2 one_lt_two)
    have hlt : ∀ a : A, typein (α := A) (· < ·) a < ω_ 1 := fun a ↦ by
      rw [← ord_aleph, lt_ord, card_typein]
      refine (mk_le_aleph0_iff.2 ?_).trans_lt aleph0_lt_aleph_one
      have : ((K ∩ Iio a.val).Countable) := a.property.2
      have := this.to_subtype
      exact Function.Injective.countable (f := fun y : {y : A // y < a} ↦
        (⟨y.val.val, y.val.property.1, y.property⟩ : (K ∩ Iio a.val : Set Space)))
        fun y z h ↦ by
          have h' := Subtype.ext_iff.1 h
          exact Subtype.ext (Subtype.ext h')
    calc #A ≤ #(ω_ 1 : Ordinal.{0}).ToType :=
          mk_le_of_injective (f := fun a ↦ ToType.mk ⟨_, hlt a⟩) fun a b h ↦
            typein_injective _ (congrArg Subtype.val (ToType.mk.injective h))
      _ = ℵ_ 1 := by rw [mk_toType, card_omega]
  obtain ⟨δ, hδ⟩ := exists_isLUB (let ⟨b, hb⟩ := exists_gt_of_mk_lt A hAcard;
    ⟨b, fun z hz ↦ (hb z hz).le⟩)
  have hAδ : ∀ a ∈ A, a < δ := fun a ha ↦ by
    obtain ⟨a', ha', h⟩ := hA {a} (singleton_subset_iff.2 ha) (countable_singleton a)
    exact (h a rfl).trans_le (hδ.1 ha')
  -- the closed sets `{z | a ≤ z < δ}`
  have hclosed : ∀ a : A, IsClosed (Ico a.val δ) := by
    rintro ⟨a, haA⟩
    refine isClosed_of bddAbove_Ico fun C hC hCc ⟨c, hc⟩ y hy ↦ ⟨(hC hc).1.trans (hy.1 hc), ?_⟩
    have : ∀ c : C, ∃ a ∈ A, c.val < a := fun c ↦ (lt_isLUB_iff hδ).1 (hC c.property).2
    choose f hfA hf using this
    have := hCc.to_subtype
    obtain ⟨a', ha'A, ha'⟩ := hA (range f) (range_subset_iff.2 hfA) (countable_range f)
    exact (hy.2 fun c hc ↦ ((hf ⟨c, hc⟩).trans (ha' _ (mem_range_self _))).le).trans_lt
      (hAδ a' ha'A)
  obtain ⟨z, hzK, hz⟩ := hK.inter_iInter_nonempty (fun a : A ↦ Ico a.val δ) hclosed fun u ↦ by
    obtain ⟨a', ha'A, ha'⟩ := hA (Subtype.val '' (u : Set A)) (fun _ ⟨a, _, h⟩ ↦ h ▸ a.property)
      ((u.countable_toSet).image _)
    refine ⟨a', ha'A.1, mem_iInter₂.2 fun a ha ↦ ⟨(ha' a.val ⟨a, ha, rfl⟩).le, hAδ a' ha'A⟩⟩
  rw [mem_iInter] at hz
  obtain ⟨a₀, ha₀A, -⟩ := hA ∅ (empty_subset _) countable_empty
  exact (hz ⟨a₀, ha₀A⟩).2.not_ge (hδ.2 fun a ha ↦ (hz ⟨a, ha⟩).1)

/-- Initial segments `{z | z ≤ b}` are Hausdorff in the subspace topology. -/
theorem t2Space_Iic (b : Space) : T2Space (Iic b) := by
  have key : ∀ x y : Iic b, x < y → ∃ u v : Set (Iic b), IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧
      Disjoint u v := by
    intro x y hxy
    refine ⟨Subtype.val ⁻¹' (Ioc x.val b)ᶜ, Subtype.val ⁻¹' (Iic x.val)ᶜ,
      (isClosed_Ioc _ _).isOpen_compl.preimage continuous_subtypeVal,
      (isClosed_Iic _).isOpen_compl.preimage continuous_subtypeVal,
      fun h ↦ lt_irrefl _ h.1, fun h ↦ (Subtype.coe_lt_coe.2 hxy).not_ge h, ?_⟩
    rw [Set.disjoint_left]
    intro z hz1 hz2
    exact hz1 ⟨not_le.1 hz2, z.property⟩
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · exact key x y h
  · obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ := key y x h
    exact ⟨v, u, hv, hu, hxv, hyu, huv.symm⟩

/-- The space has KC square. -/
theorem kcSquare : TopologyByExample.KCSquare Space := by
  refine ⟨⟨fun K hK ↦ ?_⟩⟩
  obtain ⟨b₁, hb₁⟩ := bddAbove_of_isCompact (hK.image continuous_fst)
  obtain ⟨b₂, hb₂⟩ := bddAbove_of_isCompact (hK.image continuous_snd)
  set b := max b₁ b₂
  have := t2Space_Iic b
  have he : IsClosedEmbedding
      (Prod.map (Subtype.val : Iic b → Space) (Subtype.val : Iic b → Space)) :=
    (isClosed_Iic b).isClosedEmbedding_subtypeVal.prodMap
      (isClosed_Iic b).isClosedEmbedding_subtypeVal
  have hKr : K ⊆ range (Prod.map (Subtype.val : Iic b → Space) (Subtype.val : Iic b → Space)) := by
    intro p hp
    exact ⟨(⟨p.1, (hb₁ ⟨p, hp, rfl⟩).trans (le_max_left _ _)⟩,
      ⟨p.2, (hb₂ ⟨p, hp, rfl⟩).trans (le_max_right _ _)⟩), rfl⟩
  rw [← image_preimage_eq_of_subset hKr]
  exact he.isClosedMap _ (he.isCompact_preimage hK).isClosed

/-- The space is not sober: it is irreducible without a generic point. -/
theorem not_soberSpace : ¬ TopologyByExample.SoberSpace Space := by
  intro h
  have hirr : IsIrreducible (univ : Set Space) := by
    refine ⟨⟨ToType.mk ⟨0, omega_pos 2⟩, mem_univ _⟩, fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ ?_⟩
    have hb : ∀ {w : Set Space}, IsOpen w → w.Nonempty → BddAbove wᶜ := by
      intro w hw hne
      obtain ⟨z, hz⟩ := hne
      exact (IsClosedSet.of_ne_univ hw.isClosed_compl fun h ↦ (h ▸ mem_univ z : z ∈ wᶜ) hz).1
    obtain ⟨b₁, hb₁⟩ := hb hu ⟨x, hx⟩
    obtain ⟨b₂, hb₂⟩ := hb hv ⟨y, hy⟩
    obtain ⟨z, hz⟩ := exists_gt (max b₁ b₂)
    refine ⟨z, mem_univ _, ?_, ?_⟩
    · by_contra hzu
      exact (hb₁ hzu).not_gt ((le_max_left _ _).trans_lt hz)
    · by_contra hzv
      exact (hb₂ hzv).not_gt ((le_max_right _ _).trans_lt hz)
  obtain ⟨g, hg⟩ := QuasiSober.sober hirr isClosed_univ
  have : ({g} : Set Space) = univ := by
    rw [← hg.def, (isClosed_singleton' g).closure_eq]
  obtain ⟨y, hy⟩ := exists_gt g
  exact hy.ne' (this ▸ mem_univ y : y ∈ ({g} : Set Space))

end TopologyByExample.OmegaTwoCountablyClosedBounded

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.OrdinalFan
section _Consolidated_010

/-!
# A countably compact Fréchet–Urysohn space with KC square which is not Hausdorff

Collapse the two distinguished closed sets in Vaughan's space to two different points.
The resulting map is closed. Every compact subspace of the quotient comes from a bounded
initial part of the original space, so it is Hausdorff. Nevertheless the two new points
have no disjoint neighbourhoods. A proposed pair of neighbourhoods would cover every
sufficiently high row, contradicting the interleaving of the two colours on such a row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The grid of Vaughan's space with one apex for each colour of extra point. -/
inductive OrdinalFan
  /-- A grid point of the given ordinal rank and natural height. -/
  | grid (α : OmegaOne) (i : ℕ)
  /-- The common image of the extra points of colour `c`. -/
  | apex (c : Bool)

namespace OrdinalFan

open VaughanSpace

/-- Collapse each of Vaughan's two closed sets of extra points to its own apex. -/
noncomputable def collapse : VaughanSpace → OrdinalFan
  | pt α i => grid α i
  | tip α _ => apex (tipColour α)
  | top _ _ c => apex c

noncomputable instance : TopologicalSpace OrdinalFan := coinduced collapse inferInstance

/-- The quotient projection is continuous. -/
theorem continuous_collapse : Continuous collapse := continuous_coinduced_rng

/-- Each grid point and each apex has a representative in Vaughan's space. -/
theorem surjective_collapse : Function.Surjective collapse := by
  rintro (⟨α, i⟩ | ⟨c⟩)
  · exact ⟨pt α i, rfl⟩
  obtain ⟨α, _, hα, hc⟩ := exists_gt_tipColour ⊥ c
  exact ⟨tip α hα, congrArg apex hc⟩

private theorem preimage_apex (c : Bool) :
    collapse ⁻¹' {apex c} = {x | IsExtra c x} := by
  ext x
  cases x <;> simp [collapse, IsExtra]

private theorem preimage_grid (α : OmegaOne) (i : ℕ) :
    collapse ⁻¹' {grid α i} = {pt α i} := by
  ext x
  cases x <;> simp [collapse]

instance : T1Space OrdinalFan where
  t1 x := by
    apply isClosed_coinduced.mpr
    cases x with
    | grid α i => rw [preimage_grid]; exact isClosed_singleton
    | apex c => rw [preimage_apex]; exact isClosed_setOf_isExtra c

/-- Saturating a closed set adds at most two closed fibres. -/
theorem isClosedMap_collapse : IsClosedMap collapse := by
  intro s hs
  apply isClosed_coinduced.mpr
  let C := {c | apex c ∈ collapse '' s}
  have he : collapse ⁻¹' (collapse '' s) = s ∪ ⋃ c ∈ C, {x | IsExtra c x} := by
    ext x
    constructor
    · intro hx
      cases x with
      | pt α i =>
        obtain ⟨y, hy, h⟩ := hx
        have he : y ∈ collapse ⁻¹' {grid α i} := h
        rw [preimage_grid] at he
        exact Or.inl ((mem_singleton_iff.mp he) ▸ hy)
      | tip α hα => exact Or.inr (mem_biUnion (x := tipColour α) hx rfl)
      | top μ hμ b => exact Or.inr (mem_biUnion (x := b) hx rfl)
    · rintro (hx | hx)
      · exact mem_image_of_mem collapse hx
      obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp hx
      rw [← preimage_apex] at hx
      change collapse x ∈ collapse '' s
      exact (show collapse x = apex c from hx).symm ▸ (show apex c ∈ collapse '' s from hc)
  rw [he]
  exact hs.union (C.toFinite.isClosed_biUnion fun c _ ↦ isClosed_setOf_isExtra c)

/-- Sequences witnessing closure upstairs descend along the closed quotient map. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace OrdinalFan where
  closure_subset_seqClosure s x hx := by
    have h := isClosedMap_collapse.closure_image_subset (collapse ⁻¹' s)
    rw [image_preimage_eq s surjective_collapse] at h
    obtain ⟨y, hy, rfl⟩ := h hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    exact ⟨collapse ∘ u, hu, (continuous_collapse.tendsto y).comp ht⟩

/-- The quotient is ω-bounded. A countable set lifts to one with compact closure,
whose image is compact and closed. -/
theorem omegaBounded : ∀ s : Set OrdinalFan, s.Countable → IsCompact (closure s) := by
  intro s hs
  choose f hf using surjective_collapse
  have hc := (isCompact_closure_of_countable (hs.image f)).image continuous_collapse
  apply hc.of_isClosed_subset isClosed_closure
  exact closure_minimal (fun x hx ↦ ⟨f x, subset_closure (mem_image_of_mem f hx), hf x⟩)
    (isClosedMap_collapse _ isClosed_closure)

instance instCountablyCompactSpace : CountablyCompactSpace OrdinalFan where
  isCountablyCompact_univ := by
    have h := CountablyCompactSpace.isCountablyCompact_univ.image continuous_collapse
    rwa [image_univ, surjective_collapse.range_eq] at h

private theorem row_closed (i : ℕ) : IsClosed (range fun α ↦ grid α i) := by
  apply isClosed_coinduced.mpr
  refine isClosed_of_forall fun y hy ↦ ?_
  obtain ⟨k, hk, hd⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
    (by rintro δ rfl; exact hy ⟨δ, rfl⟩)
  refine ⟨k, hk, fun z hz h ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := h
  have he : z ∈ collapse ⁻¹' {grid δ i} := hδ.symm
  rw [preimage_grid] at he
  exact hd z hz δ he

private theorem bounded_row {s : Set OrdinalFan} (hs : IsCompact s) (i : ℕ) :
    ∃ β, ∀ α, grid α i ∈ s → α ≤ β := by
  let U (β : OmegaOne) := {z | ∀ α, z = grid α i → α ≤ β}
  have ho (β : OmegaOne) : IsOpen (U β) := by
    apply isOpen_coinduced.mpr
    have he : collapse ⁻¹' U β = (collapse ⁻¹' (range fun α ↦ grid α i))ᶜ ∪
        {x | rank x ≤ β} := by
      ext x
      cases x <;> simp [U, collapse, rank]
      grind
    rw [he]
    exact ((row_closed i).preimage continuous_collapse).isOpen_compl.union
      (isOpen_setOf_rank_le β)
  have hcov : s ⊆ ⋃ β, U β := by
    rintro (⟨α, j⟩ | ⟨b⟩) _
    · exact mem_iUnion.mpr ⟨α, by simp [U]⟩
    · exact mem_iUnion.mpr ⟨⊥, by simp [U]⟩
  obtain ⟨β, hβ⟩ := hs.elim_directed_cover U ho hcov
    (fun a b ↦ ⟨max a b, fun _ hz α h ↦ le_max_of_le_left (hz α h),
      fun _ hz α h ↦ le_max_of_le_right (hz α h)⟩)
  exact ⟨β, fun α ha ↦ hβ ha α rfl⟩

/-- The ranks in a compact set are bounded, since each row has a bound and there are
only countably many rows. Choose representatives of both apices as well. -/
theorem bounded_of_isCompact {s : Set OrdinalFan} (hs : IsCompact s) :
    ∃ β, s ⊆ collapse '' {x | rank x ≤ β} := by
  choose b hb using bounded_row hs
  choose f hf using fun c ↦ surjective_collapse (apex c)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range b).union (countable_range fun c ↦ rank (f c)))
  refine ⟨β, ?_⟩
  rintro (⟨α, i⟩ | ⟨c⟩) h
  · exact ⟨pt α i, (hb i α h).trans (hβ (Or.inl (mem_range_self i))), rfl⟩
  · exact ⟨f c, hβ (Or.inr (mem_range_self c)), hf c⟩

/-- Inside a bounded initial part, fibres of distinct points are disjoint compacta
in a Hausdorff space. Their separation descends to the quotient of this part. -/
theorem t2Space_of_isCompact {s : Set OrdinalFan} (hs : IsCompact s) : T2Space s where
  t2 x y h := by
    obtain ⟨β, hβ⟩ := bounded_of_isCompact hs
    let B := {z : VaughanSpace | rank z ≤ β}
    have hb : IsCompact B := isCompact_setOf_rank_le β
    have hf (z : OrdinalFan) : IsCompact (B ∩ collapse ⁻¹' {z}) :=
      hb.inter_right (isClosed_singleton.preimage continuous_collapse)
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (hf x) (hf y) (disjoint_left.mpr fun _ hx hy ↦ h
        (Subtype.ext ((show _ = x.val from hx.2).symm.trans hy.2)))
    have ho (u : Set VaughanSpace) (hu : IsOpen u) : IsOpen (collapse '' (B \ u))ᶜ :=
      (isClosedMap_collapse _ (hb.isClosed.sdiff hu)).isOpen_compl
    refine ⟨_, _, (ho _ hu).preimage continuous_subtypeVal,
      (ho _ hv).preimage continuous_subtypeVal, ?_, ?_, ?_⟩
    · rintro ⟨z, hz, he⟩
      exact hz.2 (hxu ⟨hz.1, he⟩)
    · rintro ⟨z, hz, he⟩
      exact hz.2 (hyv ⟨hz.1, he⟩)
    · refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
      obtain ⟨w, hw, he⟩ := hβ z.property
      exact disjoint_left.mp hd (show w ∈ u from by_contra fun hn ↦ hz₁ ⟨w, ⟨hw, hn⟩, he⟩)
        (show w ∈ v from by_contra fun hn ↦ hz₂ ⟨w, ⟨hw, hn⟩, he⟩)

/-- All compact subspaces are Hausdorff, hence the square is KC. -/
instance instKCSquare : KCSquare OrdinalFan :=
  kcSquare_iff_compact_subspaces_t2.mpr fun _ ↦ t2Space_of_isCompact

private theorem high_rows {u : Set OrdinalFan} (hu : IsOpen u) (h : ∀ c, apex c ∈ u) :
    ∃ n, ∀ i ≥ n, ∀ α, grid α i ∈ u := by
  let V (n : ℕ) := {z | ∃ α i, z = grid α i ∧ i < n}
  have ho (n : ℕ) : IsOpen (V n) := by
    apply isOpen_coinduced.mpr
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨α, i, he, hi⟩ := hy
    have hy : y ∈ collapse ⁻¹' {grid α i} := he
    rw [preimage_grid] at hy
    obtain rfl : y = pt α i := hy
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) fun z hz ↦ ?_
    obtain ⟨δ, rfl⟩ := exists_pt_of_mem_basic_pt hz
    exact ⟨δ, i, rfl, hi⟩
  have hcov : uᶜ ⊆ ⋃ n, V n := by
    rintro (⟨α, i⟩ | ⟨c⟩) hx
    · exact mem_iUnion.mpr ⟨i + 1, α, i, rfl, Nat.lt_succ_self _⟩
    · exact (hx (h c)).elim
  have hm : Monotone V := by
    rintro m n hmn _ ⟨α, i, rfl, hi⟩
    exact ⟨α, i, rfl, hi.trans_le hmn⟩
  obtain ⟨n, hn⟩ := hu.isClosed_compl.isCountablyCompact.elim_directed_cover V ho hcov
    hm.directed_le
  refine ⟨n, fun i hi α ↦ by_contra fun hx ↦ ?_⟩
  obtain ⟨β, j, he, hj⟩ := hn (show grid α i ∈ uᶜ from hx)
  exact hi.not_gt ((grid.inj he).2.symm ▸ hj)

private theorem closure_on_row {s : Set VaughanSpace} {m i : ℕ} (hi : m ≤ i)
    {μ : OmegaOne} (hμ : Order.IsSuccLimit μ)
    (h : ∀ β < μ, ∃ α ∈ {a | ∀ j, m ≤ j → pt a j ∈ s}, β < α ∧ α < μ) :
    pt μ i ∈ closure s := by
  refine (mem_closure_iff_nhds_basis (hasBasis_nhds _)).mpr fun k hk ↦ ?_
  obtain ⟨α, hα, h₁, h₂⟩ := h k.1 (hk.lt hμ)
  exact ⟨pt α i, hα i hi, ⟨α, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun hn ↦ (hn hμ).elim⟩⟩

/-- Disjoint open neighbourhoods of the apices would cover every sufficiently high row.
Vaughan's two unbounded sets of columns interleave at a limit rank, placing a point of
that row in the closures of both neighbourhoods, although it belongs to one of them. -/
theorem not_t2Space : ¬ T2Space OrdinalFan := by
  intro h
  obtain ⟨u, v, hu, hv, hp, hq, hd⟩ := t2_separation (show apex true ≠ apex false by simp)
  obtain ⟨n, hn⟩ := high_rows (hu.union hv) (by
    rintro (_ | _)
    · exact Or.inr hq
    · exact Or.inl hp)
  have hu' := hu.preimage continuous_collapse
  have hv' := hv.preimage continuous_collapse
  obtain ⟨a, ha⟩ := exists_not_bddAbove_of_isOpen true hu'
    (by rw [← preimage_apex]; exact preimage_mono (singleton_subset_iff.mpr hp))
  obtain ⟨b, hb⟩ := exists_not_bddAbove_of_isOpen false hv'
    (by rw [← preimage_apex]; exact preimage_mono (singleton_subset_iff.mpr hq))
  obtain ⟨μ, hμ, he⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove ha hb
  let i := max n (max a b)
  have h₁ : pt μ i ∈ closure (collapse ⁻¹' u) :=
    closure_on_row (le_max_of_le_right (le_max_left _ _)) hμ fun β hβ ↦ (he β hβ).1
  have h₂ : pt μ i ∈ closure (collapse ⁻¹' v) :=
    closure_on_row (le_max_of_le_right (le_max_right _ _)) hμ fun β hβ ↦ (he β hβ).2
  rcases hn i (le_max_left _ _) μ with hx | hx
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h₂ _ hu' hx
    exact disjoint_left.mp hd hz hz'
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h₁ _ hv' hx
    exact disjoint_left.mp hd hz' hz

end OrdinalFan
end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.PointedCofiniteLeftRayOmegaOne
section _Consolidated_011

/-!
# A biconnected hereditarily separable space that is not Lindelöf

On the countable ordinals declare a set `V` open when every `y ∈ V` has only finitely many
points of `Set.Iic y` outside `V`, and `0 ∈ V` as soon as `V` is nonempty. So the open sets
are those of the join of the cofinite and the initial segment topologies, restricted to the sets
containing `0`, together with the empty set.

* Every nonempty open set contains `0`, so the space is connected and every subspace containing
  `0` has `{0}` as a dense set.
* In a connected set `t` missing `0` with least element `m`, the open sets `Set.Iic m` and
  `{m}ᶜ` cover `t` and meet only in points of `t` below `m`; so `t` is a single point. One of the
  two parts of a partition of the space misses `0`, so the space is biconnected.
* In any subspace `S`, the points of `S` with only finitely many predecessors in `S` form a
  countable dense set.
* The initial segments `Set.Iic a` are countable open sets covering the space, which is
  uncountable, so the space is not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointedCofiniteLeftRayOmegaOne

/-- The countable ordinals, to carry the topology described in the module docstring. -/
def Space : Type := OmegaOne

/-- The order of the countable ordinals. -/
noncomputable instance : LinearOrder Space := inferInstanceAs (LinearOrder OmegaOne)

/-- The order of the countable ordinals is well founded. -/
instance : WellFoundedLT Space := inferInstanceAs (WellFoundedLT OmegaOne)

/-- The least countable ordinal. -/
noncomputable instance : OrderBot Space := inferInstanceAs (OrderBot OmegaOne)

/-- There are uncountably many countable ordinals. -/
instance : Uncountable Space := inferInstanceAs (Uncountable OmegaOne)

/-- The initial segments are countable. -/
theorem countable_Iic (a : Space) : (Iic a).Countable := OmegaOne.countable_Iic a

/-- The topology: `V` is open when every `y ∈ V` has finitely many points of `Set.Iic y` outside
`V`, and `⊥ ∈ V`. -/
instance : TopologicalSpace Space where
  IsOpen V := ∀ y ∈ V, ⊥ ∈ V ∧ (Iic y \ V).Finite
  isOpen_univ _ _ := ⟨mem_univ _, by simp⟩
  isOpen_inter U V hU hV y hy :=
    ⟨⟨(hU y hy.1).1, (hV y hy.2).1⟩, by
      rw [sdiff_inter]
      exact (hU y hy.1).2.union (hV y hy.2).2⟩
  isOpen_sUnion S hS := by
    rintro y ⟨U, hUS, hyU⟩
    exact ⟨⟨U, hUS, (hS U hUS y hyU).1⟩,
      (hS U hUS y hyU).2.subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUS))⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {V : Set Space} : IsOpen V ↔ ∀ y ∈ V, ⊥ ∈ V ∧ (Iic y \ V).Finite := by
  rfl

/-- Every nonempty open set contains `⊥`. -/
theorem bot_mem {V : Set Space} (hV : IsOpen V) {y : Space} (hy : y ∈ V) : ⊥ ∈ V :=
  (isOpen_iff.1 hV y hy).1

/-- The initial segments are open. -/
theorem isOpen_Iic (m : Space) : IsOpen (Iic m) :=
  isOpen_iff.2 fun y hy ↦ ⟨mem_Iic.2 bot_le, by rw [sdiff_eq_empty.2 (Iic_subset_Iic.2 hy)]; simp⟩

/-- The complement of a point other than `⊥` is open. -/
theorem isOpen_compl_singleton {m : Space} (hm : m ≠ ⊥) : IsOpen ({m}ᶜ : Set Space) :=
  isOpen_iff.2 fun _ _ ↦ ⟨hm.symm, (finite_singleton m).subset fun _ h ↦ not_not.1 h.2⟩

/-- A preconnected set missing `⊥` has at most one point. -/
theorem subsingleton_of_isPreconnected {t : Set Space} (ht : IsPreconnected t) (hbot : ⊥ ∉ t) :
    t.Subsingleton := by
  intro a ha b hb
  by_contra hab
  have hne : t.Nonempty := ⟨a, ha⟩
  let m := wellFounded_lt.min t hne
  have hmt : m ∈ t := wellFounded_lt.min_mem t hne
  have hmbot : m ≠ ⊥ := fun h ↦ hbot (h ▸ hmt)
  obtain ⟨c, hct, hcm⟩ : ∃ c ∈ t, c ≠ m := by
    by_cases ham : a = m
    · exact ⟨b, hb, fun h ↦ hab (ham.trans h.symm)⟩
    · exact ⟨a, ha, ham⟩
  obtain ⟨z, hzt, hzu, hzv⟩ := ht (Iic m) {m}ᶜ (isOpen_Iic m) (isOpen_compl_singleton hmbot)
    (fun z _ ↦ by
      by_cases h : z = m
      · exact Or.inl (le_of_eq h)
      · exact Or.inr h)
    ⟨m, hmt, mem_Iic.2 le_rfl⟩ ⟨c, hct, hcm⟩
  exact wellFounded_lt.not_lt_min t hzt (lt_of_le_of_ne hzu hzv)

/-- The space is biconnected. -/
instance : TopologyByExample.BiconnectedSpace Space where
  isPreconnected_univ := by
    rintro u v hu hv - ⟨x, -, hxu⟩ ⟨y, -, hyv⟩
    exact ⟨⊥, mem_univ _, bot_mem hu hxu, bot_mem hv hyv⟩
  partition_subsingleton s t hs ht hst hunion := by
    by_cases hbot : ⊥ ∈ s
    · exact Or.inr (subsingleton_of_isPreconnected ht fun h ↦ hst.notMem_of_mem_left hbot h)
    · exact Or.inl (subsingleton_of_isPreconnected hs hbot)

/-- A subspace with a countable subset meeting every open set that meets the subspace is
separable. -/
theorem separableSpace_of_countable {S D : Set Space} (hDS : D ⊆ S) (hD : D.Countable)
    (h : ∀ V : Set Space, IsOpen V → (V ∩ S).Nonempty → (V ∩ D).Nonempty) :
    SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective,
    dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨d, hdV, hdD⟩ := h V hV ⟨x, hx, x.property⟩
  exact ⟨⟨d, hDS hdD⟩, hdV, hdD⟩

/-- The space is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  let D : Set Space := {y | y ∈ S ∧ (Iio y ∩ S).Finite}
  have hDcount : D.Countable := by
    refine (mapsTo_univ (fun y ↦ (Iio y ∩ S).ncard) D).countable_of_injOn ?_ countable_univ
    have key : ∀ y ∈ D, ∀ y' ∈ D, y < y' → (Iio y ∩ S).ncard < (Iio y' ∩ S).ncard := by
      intro y hy y' hy' hlt
      refine ncard_lt_ncard ?_ hy'.2
      refine ⟨inter_subset_inter_left _ (Iio_subset_Iio hlt.le), fun hsub ↦ ?_⟩
      exact lt_irrefl y (hsub ⟨hlt, hy.1⟩).1
    intro y hy y' hy' heq
    rcases lt_trichotomy y y' with hlt | heq' | hgt
    · exact absurd heq (key y hy y' hy' hlt).ne
    · exact heq'
    · exact absurd heq.symm (key y' hy' y hy hgt).ne
  refine separableSpace_of_countable (S := S) (D := D) (fun y hy ↦ hy.1) hDcount
    fun V hV ⟨y, hyV, hyS⟩ ↦ ?_
  by_cases hyD : y ∈ D
  · exact ⟨y, hyV, hyD⟩
  by_contra hVD
  rw [not_nonempty_iff_eq_empty] at hVD
  have hDlt : ∀ d ∈ D, d < y := by
    intro d hd
    by_contra hle
    exact hyD ⟨hyS, hd.2.subset (inter_subset_inter_left _ (Iio_subset_Iio (not_lt.1 hle)))⟩
  have hDfin : D.Finite := by
    refine (isOpen_iff.1 hV y hyV).2.subset fun d hd ↦ ⟨(hDlt d hd).le, fun hdV ↦ ?_⟩
    exact (eq_empty_iff_forall_notMem.1 hVD) d ⟨hdV, hd⟩
  have hne : {w | w ∈ S ∧ w ∉ D}.Nonempty := ⟨y, hyS, hyD⟩
  have hz := wellFounded_lt.min_mem _ hne
  refine hz.2 ⟨hz.1, hDfin.subset fun w hw ↦ ?_⟩
  by_contra hwD
  exact wellFounded_lt.not_lt_min {w | w ∈ S ∧ w ∉ D} ⟨hw.2, hwD⟩ hw.1

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro h
  obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := Space)).elim_countable_subcover Iic isOpen_Iic
    fun y _ ↦ mem_iUnion.2 ⟨y, mem_Iic.2 le_rfl⟩
  have : (univ : Set Space).Countable :=
    (hr.biUnion fun i _ ↦ countable_Iic i).mono hcover
  exact not_countable (countable_univ_iff.1 this)

/-- The space is not hereditarily Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬ HereditarilyLindelofSpace Space :=
  fun _ ↦ not_lindelofSpace inferInstance

end TopologyByExample.PointedCofiniteLeftRayOmegaOne

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.PuncturedOrdinalCone
section _Consolidated_012

/-!
# The cone over `[0, ω₁]` with the bottom endpoint removed

The space `TopologyByExample.PuncturedOrdinalCone`.

Take the cone over the compact ordinal space `[0, ω₁]`, with the top level `[0, ω₁] × {1}`
collapsed (here: made indistinguishable rather than identified), and delete the single bottom
point `(ω₁, 0)`. Concretely the carrier is `([0, ω₁] × [0, 1]) \ {(ω₁, 0)}` and the topology is
generated by the sets `{(y, s) | s ∈ O}` for `O` open in `[0, 1]` and `{(y, s) | s < 1, y ∈ W}` for
`W` open in `[0, ω₁]`.

* Raising every point linearly to height `1` and then jumping to the apex is a homotopy (it never
  passes through the deleted point), so the space is contractible.
* Points of positive height lie in `{s > c}` whose closure sits in the image of the compact
  `[0, ω₁] × [c, 1]`; a bottom point `(a, 0)` with `a < ω₁` lies in `{s < 1/2, y ≤ a}`, whose
  closure sits in the image of the compact `[0, a] × [0, 1/2]`.
* The bottom level is a closed copy of `[0, ω₁)`, which is countably compact and not compact, hence
  not metacompact; metacompactness passes to closed subspaces.

This follows the witness proposed with the claim, with the cone topology realised by generators.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-- The points of `[0, ω₁] × [0, 1]` other than `(ω₁, 0)`. -/
structure PuncturedOrdinalCone where
  /-- The underlying point of `[0, ω₁] × [0, 1]`. -/
  pt : WithTop OmegaOne × I
  /-- The point is not `(ω₁, 0)`. -/
  ne : pt ≠ (⊤, 0)

namespace PuncturedOrdinalCone

/-- The generating open sets of the cone topology. -/
def coneGenerators : Set (Set PuncturedOrdinalCone) :=
  {A | ∃ O : Set I, IsOpen O ∧ A = {p | p.pt.2 ∈ O}} ∪
    {A | ∃ W : Set (WithTop OmegaOne), IsOpen W ∧ A = {p | p.pt.2 < 1 ∧ p.pt.1 ∈ W}}

/-- The cone topology. -/
instance : TopologicalSpace PuncturedOrdinalCone := generateFrom coneGenerators

/-- Preimages of open sets of heights are open. -/
theorem isOpen_height {O : Set I} (hO : IsOpen O) :
    IsOpen {p : PuncturedOrdinalCone | p.pt.2 ∈ O} :=
  GenerateOpen.basic _ (Or.inl ⟨O, hO, rfl⟩)

/-- The sets `{(y, s) | s < 1, y ∈ W}` with `W` open are open. -/
theorem isOpen_low {W : Set (WithTop OmegaOne)} (hW : IsOpen W) :
    IsOpen {p : PuncturedOrdinalCone | p.pt.2 < 1 ∧ p.pt.1 ∈ W} :=
  GenerateOpen.basic _ (Or.inr ⟨W, hW, rfl⟩)

/-- The height is continuous. -/
theorem continuous_height : Continuous fun p : PuncturedOrdinalCone => p.pt.2 :=
  continuous_def.2 fun _ hO => isOpen_height hO

/-- A criterion for continuity of maps into the cone. -/
theorem continuous_into {Z : Type*} [TopologicalSpace Z] {f : Z → PuncturedOrdinalCone}
    (h₁ : ∀ O : Set I, IsOpen O → IsOpen {z | (f z).pt.2 ∈ O})
    (h₂ : ∀ W : Set (WithTop OmegaOne), IsOpen W → IsOpen {z | (f z).pt.2 < 1 ∧ (f z).pt.1 ∈ W}) :
    Continuous f := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ (⟨O, hO, rfl⟩ | ⟨W, hW, rfl⟩)
  · exact h₁ O hO
  · exact h₂ W hW

/-- A compact subset of `[0, ω₁] × [0, 1]` avoiding `(ω₁, 0)` gives a compact subset of the
cone. -/
theorem isCompact_of_isCompact {A : Set (WithTop OmegaOne × I)} (hA : IsCompact A)
    (hA' : ((⊤, 0) : WithTop OmegaOne × I) ∉ A) :
    IsCompact {p : PuncturedOrdinalCone | p.pt ∈ A} := by
  let j : A → PuncturedOrdinalCone := fun q => ⟨q.val, fun h => hA' (h ▸ q.property)⟩
  have hj : Continuous j := by
    refine continuous_into (fun O hO => ?_) (fun W hW => ?_)
    · exact hO.preimage (continuous_snd.comp continuous_subtypeVal)
    · exact (isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const).inter
        (hW.preimage (continuous_fst.comp continuous_subtypeVal))
  have : CompactSpace A := isCompact_iff_compactSpace.1 hA
  have hrange : range j = {p : PuncturedOrdinalCone | p.pt ∈ A} := by
    ext p
    constructor
    · rintro ⟨q, rfl⟩
      exact q.property
    · intro h
      exact ⟨⟨p.pt, h⟩, rfl⟩
  rw [← hrange]
  exact isCompact_range hj

/-- Points of positive height have a neighbourhood with compact closure. -/
theorem exists_of_pos (p : PuncturedOrdinalCone) (hp : 0 < (p.pt.2 : ℝ)) :
    ∃ U : Set PuncturedOrdinalCone, IsOpen U ∧ p ∈ U ∧ IsCompact (closure U) := by
  set c : ℝ := (p.pt.2 : ℝ) / 2
  have hc : 0 < c := by positivity
  let K : Set PuncturedOrdinalCone := {q | q.pt ∈ (univ ×ˢ {t : I | c ≤ (t : ℝ)})}
  have hK : IsClosed K := by
    rw [← isOpen_compl_iff]
    have : Kᶜ = {q : PuncturedOrdinalCone | q.pt.2 ∈ {t : I | (t : ℝ) < c}} := by
      ext q
      simp [K]
    rw [this]
    exact isOpen_height (isOpen_lt continuous_subtypeVal continuous_const)
  have hKc : IsCompact K := by
    refine isCompact_of_isCompact
      (isCompact_univ.prod (isClosed_le continuous_const continuous_subtypeVal).isCompact) ?_
    simp only [mem_prod, mem_univ, mem_ofPred_eq, Set.Icc.coe_zero, true_and, not_le]
    exact hc
  refine ⟨{q | q.pt.2 ∈ {t : I | c < (t : ℝ)}},
    isOpen_height (isOpen_lt continuous_const continuous_subtypeVal), ?_, ?_⟩
  · change (p.pt.2 : ℝ) / 2 < (p.pt.2 : ℝ)
    linarith
  · exact hKc.of_isClosed_subset isClosed_closure
      (closure_minimal (fun q hq => ⟨trivial, le_of_lt (show c < (q.pt.2 : ℝ) from hq)⟩) hK)

/-- Points of height `0` have a neighbourhood with compact closure. -/
theorem exists_of_zero (p : PuncturedOrdinalCone) (hp : p.pt.2 = 0) :
    ∃ U : Set PuncturedOrdinalCone, IsOpen U ∧ p ∈ U ∧ IsCompact (closure U) := by
  have hne : p.pt.1 ≠ ⊤ := fun h => p.ne (Prod.ext h hp)
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.1 hne
  let W : Set (WithTop OmegaOne) := (↑) '' Iic a
  have hWo : IsOpen W := WithTop.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic a)
  have hWc : IsCompact W := (OmegaOne.isCompact_Iic a).image WithTop.continuous_coe
  let K : Set PuncturedOrdinalCone := {q | q.pt ∈ W ×ˢ {t : I | (t : ℝ) ≤ 1 / 2}}
  have hK : IsClosed K := by
    rw [← isOpen_compl_iff]
    have : Kᶜ = {q : PuncturedOrdinalCone | q.pt.2 ∈ {t : I | 1 / 2 < (t : ℝ)}} ∪
        {q : PuncturedOrdinalCone | q.pt.2 < 1 ∧ q.pt.1 ∈ Wᶜ} := by
      ext q
      simp only [K, mem_compl_iff, mem_ofPred_eq, mem_prod, not_and_or, not_le, mem_union]
      constructor
      · rintro (h | h)
        · by_cases ht : 1 / 2 < (q.pt.2 : ℝ)
          · exact Or.inl ht
          · refine Or.inr ⟨?_, h⟩
            rw [← Subtype.coe_lt_coe, Set.Icc.coe_one]
            linarith
        · exact Or.inl h
      · rintro (h | h)
        · exact Or.inr h
        · exact Or.inl h.2
    rw [this]
    exact (isOpen_height (isOpen_lt continuous_const continuous_subtypeVal)).union
      (isOpen_low hWc.isClosed.isOpen_compl)
  have hKc : IsCompact K := by
    refine isCompact_of_isCompact
      (hWc.prod (isClosed_le continuous_subtypeVal continuous_const).isCompact) ?_
    rintro ⟨⟨b, -, hb⟩, -⟩
    exact WithTop.coe_ne_top hb
  refine ⟨{q | q.pt.2 < 1 ∧ q.pt.1 ∈ W} ∩ {q | q.pt.2 ∈ {t : I | (t : ℝ) < 1 / 2}},
    (isOpen_low hWo).inter (isOpen_height (isOpen_lt continuous_subtypeVal continuous_const)),
    ⟨⟨by rw [hp]; exact zero_lt_one, ⟨a, mem_Iic.2 le_rfl, ha⟩⟩, ?_⟩, ?_⟩
  · change (p.pt.2 : ℝ) < 1 / 2
    rw [hp]
    norm_num
  · exact hKc.of_isClosed_subset isClosed_closure
      (closure_minimal
        (fun q hq => ⟨hq.1.2, le_of_lt (show (q.pt.2 : ℝ) < 1 / 2 from hq.2)⟩) hK)

/-- The cone is locally relatively compact. -/
instance : LocallyRelativelyCompactSpace PuncturedOrdinalCone := by
  refine ⟨fun p => ?_⟩
  rcases (p.pt.2.property.1).eq_or_lt with h | h
  · exact exists_of_zero p (Subtype.ext h.symm)
  · exact exists_of_pos p h

/-- The height `1 - (1 - t) (1 - s)` vanishes only when `t = s = 0`. -/
theorem symm_mul_symm_eq_zero (t s : I) : σ (σ t * σ s) = 0 ↔ t = 0 ∧ s = 0 := by
  have ht := t.property
  have hs := s.property
  simp only [Subtype.ext_iff, coe_symm_eq, Set.Icc.coe_mul, Set.Icc.coe_zero]
  constructor
  · intro h
    constructor <;> nlinarith [ht.1, ht.2, hs.1, hs.2]
  · rintro ⟨h1, h2⟩
    rw [h1, h2]
    ring

/-- The height `1 - (1 - t) (1 - s)` is below `1` exactly when `t < 1` and `s < 1`. -/
theorem symm_mul_symm_lt_one (t s : I) : σ (σ t * σ s) < 1 ↔ t < 1 ∧ s < 1 := by
  have ht := t.property
  have hs := s.property
  simp only [← Subtype.coe_lt_coe, coe_symm_eq, Set.Icc.coe_mul, Set.Icc.coe_one]
  constructor
  · intro h
    constructor <;> by_contra hc <;> nlinarith [ht.1, ht.2, hs.1, hs.2]
  · rintro ⟨h1, h2⟩
    nlinarith

/-- The apex of the cone. -/
def apex : PuncturedOrdinalCone := ⟨(⊤, 1), fun h => one_ne_zero (congrArg Prod.snd h)⟩

/-- The contraction: raise every point to height `1`, landing on the apex at time `1`. -/
noncomputable def contraction (x : I × PuncturedOrdinalCone) : PuncturedOrdinalCone :=
  ⟨(if x.1 = 1 then ⊤ else x.2.pt.1, σ (σ x.1 * σ x.2.pt.2)), fun h => by
    obtain ⟨ht, hs⟩ := (symm_mul_symm_eq_zero _ _).1 (congrArg Prod.snd h)
    have h1 : (if x.1 = 1 then ⊤ else x.2.pt.1) = ⊤ := congrArg Prod.fst h
    rw [ite_eq_right (by rw [ht]; exact zero_ne_one)] at h1
    exact x.2.ne (Prod.ext h1 hs)⟩

/-- The contraction is continuous. -/
theorem continuous_contraction : Continuous contraction := by
  refine continuous_into (fun O hO => ?_) (fun W hW => ?_)
  · exact hO.preimage (continuous_symm.comp ((continuous_symm.comp continuous_fst).mul
      (continuous_symm.comp (continuous_height.comp continuous_snd))))
  · have : {x : I × PuncturedOrdinalCone | (contraction x).pt.2 < 1 ∧ (contraction x).pt.1 ∈ W} =
        Iio 1 ×ˢ {p : PuncturedOrdinalCone | p.pt.2 < 1 ∧ p.pt.1 ∈ W} := by
      ext x
      simp only [contraction, symm_mul_symm_lt_one, mem_ofPred_eq, mem_prod, mem_Iio]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩
        rw [ite_eq_right h1.ne] at h3
        exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩
        rw [ite_eq_right h1.ne]
        exact ⟨⟨h1, h2⟩, h3⟩
    rw [this]
    exact isOpen_Iio.prod (isOpen_low hW)

/-- The cone is contractible. -/
instance : ContractibleSpace PuncturedOrdinalCone := by
  refine (contractible_iff_id_nullhomotopic PuncturedOrdinalCone).2 ⟨apex, ⟨?_⟩⟩
  refine
    { toFun := contraction
      continuous_toFun := continuous_contraction
      map_zero_left := fun p => ?_
      map_one_left := fun p => ?_ }
  · simp [contraction]
  · simp [contraction, apex]

/-- The bottom level, a copy of `[0, ω₁)`. -/
def bottom (a : OmegaOne) : PuncturedOrdinalCone := ⟨((a : WithTop OmegaOne), 0), fun h =>
  WithTop.coe_ne_top (congrArg Prod.fst h)⟩

/-- The bottom level is a closed embedding of `[0, ω₁)`. -/
theorem isClosedEmbedding_bottom : IsClosedEmbedding bottom := by
  refine .of_continuous_injective_isClosedMap ?_ ?_ ?_
  · refine continuous_into (fun O _ => ?_) (fun W hW => ?_)
    · by_cases h0 : (0 : I) ∈ O
      · simp [bottom, h0]
      · simp [bottom, h0]
    · have : {z : OmegaOne | (bottom z).pt.2 < 1 ∧ (bottom z).pt.1 ∈ W} = (↑) ⁻¹' W := by
        ext z
        simp [bottom]
      rw [this]
      exact hW.preimage WithTop.continuous_coe
  · intro a b h
    exact WithTop.coe_injective (congrArg (fun p : PuncturedOrdinalCone => p.pt.1) h)
  · intro C hC
    rw [← isOpen_compl_iff]
    have : (bottom '' C)ᶜ = {p : PuncturedOrdinalCone | p.pt.2 ∈ Ioi 0} ∪
        {p : PuncturedOrdinalCone | p.pt.2 < 1 ∧ p.pt.1 ∈ (↑) '' Cᶜ} := by
      ext ⟨⟨y, s⟩, hne⟩
      simp only [mem_compl_iff, mem_image, bottom, PuncturedOrdinalCone.mk.injEq, Prod.mk.injEq,
        mem_union, mem_ofPred_eq, mem_Ioi, not_exists, not_and]
      constructor
      · intro h
        rcases (s.property.1).eq_or_lt with hs | hs
        · have hs' : s = 0 := Subtype.ext hs.symm
          subst hs'
          obtain ⟨a, rfl⟩ :=
            WithTop.ne_top_iff_exists.1 (show y ≠ ⊤ from fun hy => hne (by rw [hy]))
          exact Or.inr ⟨zero_lt_one, a, fun haC => h a haC rfl rfl, rfl⟩
        · exact Or.inl hs
      · rintro (h | ⟨-, a, haC, rfl⟩) b hb hyb hsb
        · rw [← hsb] at h
          exact lt_irrefl _ h
        · exact haC (WithTop.coe_injective hyb ▸ hb)
    rw [this]
    exact (isOpen_height isOpen_Ioi).union
      (isOpen_low (WithTop.isOpenEmbedding_coe.isOpenMap _ hC.isOpen_compl))

/-- The cone is not metacompact: its bottom level is a closed copy of `[0, ω₁)`. -/
theorem not_metacompactSpace : ¬ MetacompactSpace PuncturedOrdinalCone := fun _ => by
  have := isClosedEmbedding_bottom.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end PuncturedOrdinalCone

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.RankExtensionOrdinalTrace
section _Consolidated_013

/-!
# A countably tight space with unique sequential limits that is not well-filtered

On the countable ordinals take the topology whose closed sets are the whole space and the closed
sets of the order topology with only finitely many accumulation points. This topology is coarser
than the order topology and every singleton is closed.

* Every final segment `[a, ω₁)` is compact: an open set containing `a` leaves out a closed set
  with finitely many accumulation points, which is compact in the order topology. The final
  segments are nonempty, decrease and have empty intersection, so the space is not well-filtered.
* A sequence converging to a point `z` has a subsequence converging in the order topology to
  some `c`; if `z ≠ c`, the range of a tail of that subsequence together with `c` is closed with
  one accumulation point and misses `z`, which is impossible. So limits are unique.
* If a set has finitely many accumulation points, its closure is its closure in the order
  topology, where countably many points suffice by first countability. Otherwise a countable
  subset already has infinitely many accumulation points and is dense.

The space is the trace on
the ordinals of the neighbourhoods of an apex of `TopologyByExample.RankExtension`, whose lemmas
are reused.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RankExtensionOrdinalTrace

/-- The countable ordinals, to be given the coarser topology described in the module
docstring. -/
structure Rank : Type where
  /-- The point with the given ordinal. -/
  mk ::
  /-- The ordinal of a point. -/
  out : OmegaOne

theorem mk_injective : Function.Injective Rank.mk := fun _ _ h ↦ congrArg Rank.out h

theorem preimage_mk_image (s : Set OmegaOne) : Rank.mk ⁻¹' (Rank.mk '' s) = s :=
  preimage_image_eq s mk_injective

theorem preimage_mk_compl_image (s : Set OmegaOne) :
    Rank.mk ⁻¹' (Rank.mk '' s)ᶜ = sᶜ := by
  rw [preimage_compl, preimage_mk_image]

instance : TopologicalSpace Rank where
  IsOpen U := U = ∅ ∨ (IsOpen (Rank.mk ⁻¹' U) ∧ (derivedSet (Rank.mk ⁻¹' U)ᶜ).Finite)
  isOpen_univ := Or.inr ⟨isOpen_univ, by
    rw [preimage_univ, compl_univ]
    exact finite_empty.subset ((isClosed_iff_derivedSet_subset _).mp isClosed_empty)⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    refine Or.inr ⟨hU.1.inter hV.1, ?_⟩
    rw [preimage_inter, compl_inter, derivedSet_union]
    exact hU.2.union hV.2
  isOpen_sUnion S hS := by
    by_cases h : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hU⟩ := h
      have hU' := (hS U hUS).resolve_left hU
      refine Or.inr ⟨?_, hU'.2.subset (derivedSet_mono _ _
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hUS))))⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hV ↦ ?_
      rcases hS V hV with rfl | hV'
      · simp
      · exact hV'.1
    · simp only [not_exists, not_and, not_not] at h
      exact Or.inl (sUnion_eq_empty.mpr h)

theorem isOpen_iff {U : Set Rank} :
    IsOpen U ↔ U = ∅ ∨ (IsOpen (Rank.mk ⁻¹' U) ∧ (derivedSet (Rank.mk ⁻¹' U)ᶜ).Finite) :=
  Iff.rfl

theorem continuous_mk : Continuous Rank.mk := by
  refine continuous_def.mpr fun U hU ↦ ?_
  rcases hU with rfl | hU
  · simp
  · exact hU.1

theorem isClosed_mk_image {C : Set OmegaOne} (hC : IsClosed C) (hf : (derivedSet C).Finite) :
    IsClosed (Rank.mk '' C) := by
  refine isOpen_compl_iff.mp (Or.inr ⟨?_, ?_⟩)
  · rw [preimage_mk_compl_image]
    exact hC.isOpen_compl
  · rwa [preimage_mk_compl_image, compl_compl]

instance : T1Space Rank where
  t1 x := by
    have h : ({x} : Set Rank) = Rank.mk '' {x.out} := by simp
    rw [h]
    exact isClosed_mk_image isClosed_singleton
      (finite_singleton x.out |>.subset ((isClosed_iff_derivedSet_subset _).mp isClosed_singleton))

/-- Every final segment is compact. -/
theorem isCompact_tail (a : OmegaOne) : IsCompact (Rank.mk '' Ici a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_image_of_mem _ (mem_Ici.mpr (le_refl a))))
  have hj' := (hU j).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨_, hj⟩)
  have hc := ((RankExtension.compact_of_finite_derived hj'.1.isClosed_compl hj'.2).inter_right
    (isClosed_Ici (a := a))).image continuous_mk
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU
    ((image_mono inter_subset_right).trans hcov)
  refine ⟨insert j t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U j
  · exact mem_biUnion (Finset.mem_insert_self _ _) hu
  obtain ⟨x, hx, rfl⟩ := hz
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (ht ⟨x, ⟨hu, hx⟩, rfl⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hk) hkx

/-- Every subset of a T₁ space is saturated. -/
theorem isSaturated_of_t1 {X : Type*} [TopologicalSpace X] [T1Space X] (s : Set X) :
    IsSaturated s :=
  isSaturated_iff_forall_specLE.2 fun _ hx _ hxy ↦ (specLE_iff_specializes.1 hxy).eq ▸ hx

/-- The final segments witness the failure of well-filteredness. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace Rank := by
  intro h
  let 𝒦 : Set (Set Rank) := range fun a : OmegaOne ↦ Rank.mk '' Ici a
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨_, ⟨max a b, rfl⟩, image_mono (Ici_subset_Ici.mpr (le_max_left a b)),
      image_mono (Ici_subset_Ici.mpr (le_max_right a b))⟩
  have hempty : ⋂₀ 𝒦 ⊆ ∅ := by
    intro x hx
    obtain ⟨b, hb⟩ := exists_gt x.out
    obtain ⟨y, hy, hyx⟩ := hx _ ⟨b, rfl⟩
    rw [← hyx] at hb
    exact absurd (mem_Ici.mp hy) (not_le.mpr hb)
  obtain ⟨K, ⟨a, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset 𝒦 ⟨_, ⟨⊥, rfl⟩⟩ hdir
    (by rintro _ ⟨a, rfl⟩; exact ⟨isCompact_tail a, isSaturated_of_t1 _⟩) ∅ isOpen_empty hempty
  exact hK (mem_image_of_mem _ (mem_Ici.mpr (le_refl a)))

/-- If a sequence converges to `z` and a subsequence of its ordinals converges in the order
topology to `c`, then `z` is `c`. -/
theorem eq_of_tendsto {u : ℕ → Rank} {z : Rank} (hz : Tendsto u atTop (𝓝 z)) {ψ : ℕ → ℕ}
    (hψ : StrictMono ψ) {c : OmegaOne} (hc : Tendsto (fun n ↦ (u (ψ n)).out) atTop (𝓝 c)) :
    z = Rank.mk c := by
  by_contra hne
  have hne' : z.out ≠ c := fun h ↦ hne (by rw [← h])
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hc.eventually (isOpen_compl_singleton.eventually_mem hne'.symm))
  let w : ℕ → OmegaOne := fun n ↦ (u (ψ (n + N))).out
  have hw : Tendsto w atTop (𝓝 c) := hc.comp (tendsto_add_atTop_nat N)
  have hD := isClosed_mk_image hw.isCompact_insert_range.isClosed
    (RankExtension.finite_derived_sequence hw)
  have hzD : z ∉ Rank.mk '' insert c (range w) := by
    rintro ⟨y, hy, rfl⟩
    rcases hy with rfl | ⟨n, hn⟩
    · exact hne rfl
    · exact hN (n + N) (Nat.le_add_left N n) (by simp [← hn, w])
  have ht : Tendsto (fun n ↦ u (ψ (n + N))) atTop (𝓝 z) :=
    hz.comp ((hψ.tendsto_atTop).comp (tendsto_add_atTop_nat N))
  obtain ⟨n, hn⟩ := (ht.eventually (hD.isOpen_compl.eventually_mem hzD)).exists
  exact hn ⟨w n, mem_insert_of_mem _ (mem_range_self n), rfl⟩

instance : UniqueSequentialLimitsSpace Rank where
  eq_of_tendsto {u a b} ha hb := by
    obtain ⟨c, ψ, hψ, hc⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (u n).out
    rw [eq_of_tendsto ha hψ hc, eq_of_tendsto hb hψ hc]

theorem countable_of_infinite_derived {A : Set OmegaOne} (hd : (derivedSet A).Infinite) :
    ∃ D ⊆ A, D.Countable ∧ (derivedSet D).Infinite := by
  obtain ⟨S, hS, hc, hi⟩ := hd.exists_subset_countable_infinite
  have : Countable S := hc.to_subtype
  have hm (x : S) : x.val ∈ closure (A \ {x.val}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp (hS x.property))
  choose v hv ht using fun x : S ↦ mem_closure_iff_seq_limit.mp (hm x)
  let D := ⋃ x : S, range (v x)
  refine ⟨D, iUnion_subset fun x ↦ range_subset_iff.mpr fun n ↦ (hv x n).1,
    countable_iUnion fun _ ↦ countable_range _, hi.mono ?_⟩
  intro a ha
  let x : S := ⟨a, ha⟩
  exact accPt_principal_iff_clusterPt.mpr (mem_closure_iff_clusterPt.mp
    (mem_closure_of_tendsto (ht x) (.of_forall fun n ↦
      ⟨mem_iUnion_of_mem x (mem_range_self n), (hv x n).2⟩)))

instance : CountablyTightSpace Rank where
  out A x hx := by
    by_cases hd : (derivedSet (Rank.mk ⁻¹' A)).Finite
    · have hC := isClosed_mk_image (isClosed_closure (s := Rank.mk ⁻¹' A))
        (by rwa [derivedSet_closure])
      have hsub : A ⊆ Rank.mk '' closure (Rank.mk ⁻¹' A) :=
        fun y hy ↦ ⟨y.out, subset_closure hy, rfl⟩
      obtain ⟨a, ha, rfl⟩ := closure_minimal hsub hC hx
      obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp ha
      exact ⟨range (Rank.mk ∘ v), range_subset_iff.mpr hv, countable_range _,
        mem_closure_of_tendsto ((continuous_mk.tendsto a).comp ht)
          (.of_forall fun n ↦ mem_range_self n)⟩
    · obtain ⟨D, hs, hc, hi⟩ := countable_of_infinite_derived hd
      refine ⟨Rank.mk '' D, image_subset_iff.mpr hs, hc.image _, mem_closure_iff.mpr ?_⟩
      intro U hU hu
      by_contra hn
      have hU' := hU.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hu⟩)
      exact hi (hU'.2.subset
        (derivedSet_mono D _ fun a ha hpt ↦ hn ⟨Rank.mk a, hpt, a, ha, rfl⟩))

end TopologyByExample.RankExtensionOrdinalTrace

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.RationalComb
section _Consolidated_014

/-!
# The rational comb

The rational comb is the subspace `(ℝ × ℚ) ∪ ({0} × ℝ)` of the plane: the horizontal lines at
rational heights together with the vertical axis.

* It is arc connected: the axis is a copy of the line, each horizontal line is attached to it,
  and two points at the same height lie on a common horizontal line (or coincide).
* The rational points `ℚ × ℚ` form a countable dispersion set. Off them, a point at rational
  height has irrational abscissa and a point at irrational height lies on the axis. A
  preconnected set of such points has constant abscissa, since every nondegenerate interval
  contains a nonzero rational; and then constant height, since a nondegenerate interval of
  heights would contain both a rational and an irrational height, putting the point at rational
  height on the axis, hence at a rational point.
* It is not Baire: it is the union of the axis and the countably many horizontal lines, which
  are closed and have empty interior.

The example is elementary and is not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- The rational comb `(ℝ × ℚ) ∪ ({0} × ℝ)` in the plane. -/
abbrev RationalComb : Type := {p : ℝ × ℝ // (∃ q : ℚ, p.2 = q) ∨ p.1 = 0}

namespace RationalComb

/-- The point of the axis at height `y`. -/
def axisPt (y : ℝ) : RationalComb := ⟨(0, y), Or.inr rfl⟩

/-- The point `(x, q)` on the horizontal line at the rational height `q`. -/
def linePt (q : ℚ) (x : ℝ) : RationalComb := ⟨(x, q), Or.inl ⟨q, rfl⟩⟩

lemma continuous_val : Continuous (Subtype.val : RationalComb → ℝ × ℝ) := continuous_subtypeVal

lemma continuous_axisPt : Continuous axisPt :=
  (continuous_const.prodMk continuous_id).subtype_mk _

lemma continuous_linePt (q : ℚ) : Continuous (linePt q) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RationalComb := by
  have : InjectivelyPathConnectedSpace ℝ := injectivelyPathConnectedSpace_of_real_vector_space
  refine injectivelyPathConnectedSpace_of_section
      (fun p : RationalComb ↦ p.val.2) axisPt continuous_axisPt
    (fun _ ↦ rfl) fun p p' hpp' hne ↦ ?_
  obtain ⟨⟨x, y⟩, hp⟩ := p
  obtain ⟨⟨x', y'⟩, hp'⟩ := p'
  dsimp only at hpp' hp hp'
  subst hpp'
  have hxx : x ≠ x' := fun h ↦ hne (by subst h; rfl)
  rcases hp with ⟨q, rfl⟩ | rfl
  · obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path x x' hxx
    refine ⟨(c.map (continuous_linePt q)).cast rfl rfl, ?_, fun t ↦ rfl⟩
    intro s t hst
    exact hc (congrArg (fun z : RationalComb ↦ z.val.1) hst)
  · rcases hp' with ⟨q, rfl⟩ | rfl
    · obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path (0 : ℝ) x' hxx
      refine ⟨(c.map (continuous_linePt q)).cast rfl rfl, ?_, fun t ↦ rfl⟩
      intro s t hst
      exact hc (congrArg (fun z : RationalComb ↦ z.val.1) hst)
    · exact (hxx rfl).elim

/-- A preconnected set of reals with two distinct points contains a nonzero rational and an
irrational. -/
lemma exists_of_isPreconnected {S : Set ℝ} (hS : IsPreconnected S) {a b : ℝ} (ha : a ∈ S)
    (hb : b ∈ S) (hab : a ≠ b) :
    (∃ q : ℚ, q ≠ 0 ∧ (q : ℝ) ∈ S) ∧ ∃ z ∈ S, Irrational z := by
  wlog hlt : a < b generalizing a b
  · exact this hb ha hab.symm (lt_of_le_of_ne (not_lt.1 hlt) hab.symm)
  have hsub : Icc a b ⊆ S := hS.ordConnected.out ha hb
  obtain ⟨q₁, hq₁a, hq₁b⟩ := exists_rat_btwn hlt
  obtain ⟨q₂, hq₂a, hq₂b⟩ := exists_rat_btwn hq₁a
  obtain ⟨z, hz, hza, hzb⟩ := exists_irrational_btwn hlt
  refine ⟨?_, z, hsub ⟨hza.le, hzb.le⟩, hz⟩
  by_cases h1 : q₁ = 0
  · refine ⟨q₂, fun h2 ↦ ?_, hsub ⟨hq₂a.le, (hq₂b.trans hq₁b).le⟩⟩
    have : (q₂ : ℝ) < q₁ := hq₂b
    simp [h1, h2] at this
  · exact ⟨q₁, h1, hsub ⟨hq₁a.le, hq₁b.le⟩⟩

theorem hasCountableDispersionSet : HasCountableDispersionSet RationalComb := by
  let D : Set RationalComb := range fun r : ℚ × ℚ ↦ linePt r.2 r.1
  refine ⟨D, countable_range _, fun t htD ht ↦ ?_⟩
  -- Points off `D`: rational height forces an irrational abscissa, and irrational height forces
  -- the axis.
  have hoff : ∀ p ∈ t, ∀ a b : ℚ, p.val ≠ ((a : ℝ), (b : ℝ)) := by
    rintro p hp a b h
    exact htD hp ⟨(a, b), Subtype.ext h.symm⟩
  have hfst : ∀ p ∈ t, ∀ a : ℚ, a ≠ 0 → p.val.1 ≠ a := by
    rintro ⟨⟨x, y⟩, hxy⟩ hp a ha (rfl : x = a)
    rcases hxy with ⟨b, hb⟩ | h
    · exact hoff _ hp a b (Prod.ext rfl hb)
    · have h' : (a : ℝ) = 0 := h
      exact ha (by exact_mod_cast h')
  -- The abscissa is constant on `t`.
  have hconst1 : ∀ p ∈ t, ∀ p' ∈ t, p.val.1 = p'.val.1 := by
    intro p hp p' hp'
    by_contra hne
    have hpre : IsPreconnected ((fun z : RationalComb ↦ z.val.1) '' t) :=
      ht.image _ (continuous_fst.comp continuous_val).continuousOn
    obtain ⟨⟨q, hq0, z, hz, hzq⟩, -⟩ :=
      exists_of_isPreconnected hpre (mem_image_of_mem _ hp) (mem_image_of_mem _ hp') hne
    exact hfst z hz q hq0 hzq
  -- The height is constant on `t`.
  have hconst2 : ∀ p ∈ t, ∀ p' ∈ t, p.val.2 = p'.val.2 := by
    intro p hp p' hp'
    by_contra hne
    have hpre : IsPreconnected ((fun z : RationalComb ↦ z.val.2) '' t) :=
      ht.image _ (continuous_snd.comp continuous_val).continuousOn
    obtain ⟨⟨q, -, w, hw, hwq⟩, _, ⟨u, hu, rfl⟩, hirr⟩ :=
      exists_of_isPreconnected hpre (mem_image_of_mem _ hp) (mem_image_of_mem _ hp') hne
    -- `u` has irrational height, so lies on the axis; then `w` has abscissa `0`.
    have hu0 : u.val.1 = 0 := by
      rcases u.property with ⟨b, hb⟩ | h
      · exact (hirr ⟨b, hb.symm⟩).elim
      · exact h
    have hw0 : w.val.1 = ((0 : ℚ) : ℝ) := by rw [hconst1 w hw u hu, hu0]; simp
    exact hoff w hw 0 q (Prod.ext hw0 hwq)
  intro p hp p' hp'
  exact Subtype.ext (Prod.ext (hconst1 p hp p' hp') (hconst2 p hp p' hp'))

/-- The pieces of the comb: the axis (`none`) and the horizontal lines. -/
def piece : Option ℚ → Set RationalComb
  | none => {p | p.val.1 = 0}
  | some q => {p | p.val.2 = q}

lemma isClosed_piece (i : Option ℚ) : IsClosed (piece i) := by
  cases i with
  | none => exact isClosed_eq (continuous_fst.comp continuous_val) continuous_const
  | some q => exact isClosed_eq (continuous_snd.comp continuous_val) continuous_const

lemma iUnion_piece : ⋃ i, piece i = univ := by
  refine eq_univ_of_forall fun p ↦ mem_iUnion.2 ?_
  rcases p.property with ⟨q, hq⟩ | h
  · exact ⟨some q, hq⟩
  · exact ⟨none, h⟩

/-- A set is not a neighbourhood of a point of the comb if points of the comb outside it come
arbitrarily close to that point in the plane. -/
lemma notMem_nhds_of {F : Set RationalComb} {p : RationalComb}
    (h : ∀ ε > 0, ∃ z : RationalComb, dist z.val p.val < ε ∧ z ∉ F) : F ∉ 𝓝 p := by
  intro hF
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hF
  obtain ⟨z, hz, hzF⟩ := h ε hε
  exact hzF (hball hz)

lemma interior_piece (i : Option ℚ) : interior (piece i) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp ↦
    notMem_nhds_of ?_ (mem_interior_iff_mem_nhds.1 hp)
  intro ε hε
  have hp' := interior_subset hp
  obtain ⟨⟨x, y⟩, hxy⟩ := p
  cases i with
  | none =>
    -- Move off the axis to a nearby rational height.
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show y < y + ε / 2 by linarith)
    refine ⟨linePt r (ε / 2), ?_, ?_⟩
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [linePt]
      refine max_lt ?_ ?_
      · change |ε / 2 - x| < ε
        have : x = 0 := hp'
        rw [this, sub_zero, abs_of_pos (by linarith)]
        linarith
      · rw [abs_of_pos (by linarith)]
        linarith
    · change ¬(ε / 2 = 0)
      linarith
  | some q =>
    -- Move to a nearby rational height different from `q`.
    have hyq : y = q := hp'
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show y < y + ε / 2 by linarith)
    refine ⟨linePt r x, ?_, ?_⟩
    · rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [linePt, sub_self, abs_zero]
      refine max_lt hε ?_
      rw [abs_of_pos (by linarith)]
      linarith
    · change ¬((r : ℝ) = q)
      linarith

theorem not_baireSpace : ¬BaireSpace RationalComb := by
  intro _
  have : Nonempty RationalComb := ⟨axisPt 0⟩
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed isClosed_piece iUnion_piece
  simp [interior_piece] at hi

end RationalComb

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.SequentialFan
section _Consolidated_015

/-!
# The sequential fan

In this file we define `TopologyByExample.SequentialFan`, the sequential fan `S_ω`. Its underlying
set is `Option (ℕ × ℕ)`: the point `none` is the *vertex* (`SequentialFan.vertex`) and
`some (m, n)` is the `n`-th point of the `m`-th *spine* (`SequentialFan.pt m n`). Every point other
than the vertex is isolated, and a set containing the vertex is a neighbourhood of it when it
contains all but finitely many points of every spine. So the space is obtained from countably many
convergent sequences by identifying their limits.

The topology is `nhdsAdjoint vertex spineFilter`, where `spineFilter` is the supremum over `m` of
the images of the cofinite filter under `pt m`.

## Main definitions

* `TopologyByExample.SequentialFan`: the sequential fan.
* `TopologyByExample.SequentialFan.vertex`, `TopologyByExample.SequentialFan.pt`: its points.
* `TopologyByExample.SequentialFan.spineFilter`: the filter of sets containing all but finitely
  many points of every spine.

## Main results

* `TopologyByExample.SequentialFan.isOpen_iff`: the open sets.
* Instances: `Countable`, `AlmostDiscreteSpace`, `ZeroDimensionalSpace`, `TotallySeparatedSpace`,
  `FrechetUrysohnSpace`.
* `TopologyByExample.SequentialFan.not_firstCountableTopology`: the vertex has no countable
  neighbourhood base.
* `TopologyByExample.SequentialFan.exists_spine_bound_of_isCompact`: a compact set meets only
  finitely many spines.
* `TopologyByExample.SequentialFan.isCompact_initialSpines`: the vertex together with finitely many
  spines is compact.

## References

* [K. Eda, G. Gruenhage, P. Koszmider, K. Tamano and S. Todorčević, *Sequential fans in
  topology*][eda-gruenhage-1995]

## Tags

sequential fan, Fréchet–Urysohn space, first countable, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The sequential fan: the vertex `none` together with the points `some (m, n)`, the `n`-th point
of the `m`-th spine. Points other than the vertex are isolated, and the neighbourhoods of the
vertex are the sets containing it and all but finitely many points of every spine. -/
def SequentialFan : Type := Option (ℕ × ℕ)

namespace SequentialFan

/-- The sequential fan is countable. -/
instance : Countable SequentialFan := inferInstanceAs (Countable (Option (ℕ × ℕ)))

/-- Equality of points of the sequential fan is decidable. -/
instance : DecidableEq SequentialFan := inferInstanceAs (DecidableEq (Option (ℕ × ℕ)))

/-- The vertex of the sequential fan, the only point that is not isolated. -/
def vertex : SequentialFan := (none : Option (ℕ × ℕ))

/-- The vertex is the default point of the sequential fan. -/
instance : Inhabited SequentialFan := ⟨vertex⟩

/-- The `n`-th point of the `m`-th spine of the sequential fan. -/
def pt (m n : ℕ) : SequentialFan := (some (m, n) : Option (ℕ × ℕ))

/-- A point of a spine is not the vertex. -/
theorem pt_ne_vertex (m n : ℕ) : pt m n ≠ vertex := Option.some_ne_none _

/-- The vertex is not a point of a spine. -/
theorem vertex_ne_pt (m n : ℕ) : vertex ≠ pt m n := (pt_ne_vertex m n).symm

/-- Two points of the spines are equal exactly when their indices are. -/
@[simp]
theorem pt_inj {m n m' n' : ℕ} : pt m n = pt m' n' ↔ m = m' ∧ n = n' :=
  Option.some_inj.trans Prod.ext_iff

/-- Each spine is injectively indexed by `ℕ`. -/
theorem pt_injective (m : ℕ) : Function.Injective (pt m) := fun _ _ h ↦ (pt_inj.1 h).2

/-- Every point of the sequential fan is the vertex or a point of a spine. -/
theorem eq_vertex_or_exists_pt (x : SequentialFan) : x = vertex ∨ ∃ m n, x = pt m n := by
  rcases (x : Option (ℕ × ℕ)) with _ | ⟨m, n⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨m, n, rfl⟩

/-- A point other than the vertex lies on a spine. -/
theorem exists_pt_of_ne {x : SequentialFan} (hx : x ≠ vertex) : ∃ m n, x = pt m n :=
  (eq_vertex_or_exists_pt x).resolve_left hx

/-- The filter of sets containing all but finitely many points of every spine. -/
def spineFilter : Filter SequentialFan := ⨆ m, map (pt m) cofinite

/-- A set belongs to the spine filter if and only if it contains all but finitely many points of
every spine. -/
theorem mem_spineFilter {s : Set SequentialFan} :
    s ∈ spineFilter ↔ ∀ m, {n | pt m n ∉ s}.Finite := by
  simp only [spineFilter, mem_iSup, mem_map, mem_cofinite]
  rfl

/-- The topology of the sequential fan: every point other than the vertex is isolated, and the
neighbourhoods of the vertex are given by the spine filter. -/
instance : TopologicalSpace SequentialFan := nhdsAdjoint vertex spineFilter

/-- The neighbourhood filter of the vertex. -/
theorem nhds_vertex : 𝓝 vertex = pure vertex ⊔ spineFilter :=
  nhds_nhdsAdjoint_same _ _

/-- A set is open if and only if, when it contains the vertex, it contains all but finitely many
points of every spine. -/
theorem isOpen_iff {s : Set SequentialFan} :
    IsOpen s ↔ (vertex ∈ s → ∀ m, {n | pt m n ∉ s}.Finite) :=
  imp_congr_right fun _ ↦ mem_spineFilter

/-- Every point other than the vertex is isolated. -/
theorem isOpen_singleton_of_ne {x : SequentialFan} (hx : x ≠ vertex) : IsOpen {x} :=
  isOpen_singleton_nhdsAdjoint _ hx

/-- Every point of a spine is isolated. -/
theorem isOpen_singleton_pt (m n : ℕ) : IsOpen {pt m n} :=
  isOpen_singleton_of_ne (pt_ne_vertex m n)

/-- Every set containing the vertex is closed. -/
theorem isClosed_of_vertex_mem {s : Set SequentialFan} (hs : vertex ∈ s) : IsClosed s :=
  ⟨fun h ↦ absurd hs h⟩

/-- A set that contains the vertex and meets every spine in a cofinite set is open. -/
theorem isOpen_of_vertex_mem {s : Set SequentialFan}
    (hs : ∀ m, {n | pt m n ∉ s}.Finite) : IsOpen s :=
  isOpen_iff.2 fun _ ↦ hs

/-- The complement of a point other than the vertex is open. -/
theorem isOpen_compl_singleton_pt (m n : ℕ) : IsOpen ({pt m n}ᶜ : Set SequentialFan) := by
  refine isOpen_of_vertex_mem fun m' ↦ (finite_singleton n).subset fun n' hn' ↦ ?_
  simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not, pt_inj] at hn'
  exact hn'.2

/-- Every point other than the vertex is open and closed. -/
theorem isClopen_singleton_pt (m n : ℕ) : IsClopen {pt m n} :=
  ⟨isOpen_compl_iff.1 (isOpen_compl_singleton_pt m n), isOpen_singleton_pt m n⟩

/-- The vertex is not isolated. -/
theorem not_isOpen_singleton_vertex : ¬IsOpen ({vertex} : Set SequentialFan) := by
  intro h
  have := isOpen_iff.1 h rfl 0
  refine infinite_univ (α := ℕ) (this.subset fun n _ ↦ ?_)
  simpa using pt_ne_vertex 0 n

/-- The sequential fan is almost discrete: the vertex is its only non-isolated point. -/
instance instAlmostDiscreteSpace : AlmostDiscreteSpace SequentialFan :=
  ⟨⟨vertex, not_isOpen_singleton_vertex, fun _ ↦ isOpen_singleton_of_ne⟩⟩

/-- The sequential fan is zero-dimensional: an open set containing the vertex is closed, and
every other point is open and closed. -/
instance instZeroDimensionalSpace : ZeroDimensionalSpace SequentialFan := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x u hx hu ↦ ?_)
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · exact ⟨u, ⟨isClosed_of_vertex_mem hx, hu⟩, hx, subset_rfl⟩
  · exact ⟨{pt m n}, isClopen_singleton_pt m n, rfl, singleton_subset_iff.2 hx⟩

/-- The sequential fan is totally separated: a point other than the vertex is open and closed. -/
instance instTotallySeparatedSpace : TotallySeparatedSpace SequentialFan := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · obtain ⟨m, n, rfl⟩ := exists_pt_of_ne hxy.symm
    exact ⟨{pt m n}ᶜ, (isClopen_singleton_pt m n).compl, hxy, fun h ↦ h rfl⟩
  · exact ⟨{pt m n}, isClopen_singleton_pt m n, rfl, Ne.symm hxy⟩

/-- The spine filter lies below the neighbourhood filter of the vertex. -/
theorem spineFilter_le_nhds : spineFilter ≤ 𝓝 vertex :=
  nhds_vertex ▸ le_sup_right

/-- An injective sequence along the `m`-th spine converges to the vertex. -/
theorem tendsto_pt_vertex (m : ℕ) {u : ℕ → ℕ} (hu : Function.Injective u) :
    Tendsto (fun k ↦ pt m (u k)) atTop (𝓝 vertex) := by
  refine Tendsto.mono_right (fun s hs ↦ ?_) spineFilter_le_nhds
  have := hu.tendsto_cofinite.eventually (mem_spineFilter.1 hs m).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at this
  exact this.mono fun k hk ↦ not_not.1 hk

/-- The sequential fan is a Fréchet–Urysohn space. A point other than the vertex is isolated; if
the vertex lies in the closure of a set `s` not containing it, then some spine meets `s` in
infinitely many points, and these points, in order, converge to the vertex. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace SequentialFan := by
  refine ⟨fun s x hx ↦ ?_⟩
  rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
  · by_cases hv : vertex ∈ s
    · exact subset_seqClosure hv
    obtain ⟨m, hm⟩ : ∃ m, {n | pt m n ∈ s}.Infinite := by
      by_contra! h
      have ho : IsOpen sᶜ := isOpen_of_vertex_mem fun m ↦ by simpa using h m
      obtain ⟨y, hy, hys⟩ := mem_closure_iff.1 hx sᶜ ho hv
      exact hy hys
    have := hm.to_subtype
    let e := Infinite.natEmbedding {n | pt m n ∈ s}
    exact ⟨fun k ↦ pt m (e k), fun k ↦ (e k).property,
      tendsto_pt_vertex m (Subtype.val_injective.comp e.injective)⟩
  · obtain ⟨y, hy, hys⟩ := mem_closure_iff.1 hx _ (isOpen_singleton_pt m n) rfl
    exact subset_seqClosure ((mem_singleton_iff.1 hy) ▸ hys)

/-- The sequential fan is not first countable. Given countably many neighbourhoods `U k` of the
vertex, choose a point of the `k`-th spine in `U k`; the complement of the set of chosen points is
a neighbourhood of the vertex containing no `U k`. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology SequentialFan := by
  intro _
  obtain ⟨U, hU⟩ := (𝓝 vertex).exists_antitone_basis
  have hmem (k : ℕ) : ∃ n, pt k n ∈ U k := by
    have h := hU.mem k
    rw [nhds_vertex] at h
    obtain ⟨n, hn⟩ := (mem_spineFilter.1 h.2 k).infinite_compl.nonempty
    exact ⟨n, not_not.1 hn⟩
  choose f hf using hmem
  have hV : (range fun k ↦ pt k (f k))ᶜ ∈ 𝓝 vertex := by
    rw [nhds_vertex]
    refine ⟨fun ⟨k, hk⟩ ↦ pt_ne_vertex _ _ hk, mem_spineFilter.2 fun m ↦ ?_⟩
    refine (finite_singleton (f m)).subset fun n hn ↦ ?_
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_range, pt_inj] at hn
    obtain ⟨k, rfl, rfl⟩ := hn
    rfl
  obtain ⟨k, -, hk⟩ := hU.toHasBasis.mem_iff.1 hV
  exact hk (hf k) ⟨k, rfl⟩

/-! ### Compact sets -/

/-- The vertex together with the spines numbered below `N`. -/
def initialSpines (N : ℕ) : Set SequentialFan := {x | ∀ m n, x = pt m n → m < N}

/-- The vertex lies in every set `initialSpines N`. -/
theorem vertex_mem_initialSpines (N : ℕ) : vertex ∈ initialSpines N :=
  fun _ _ h ↦ absurd h.symm (pt_ne_vertex _ _)

/-- A point of the `m`-th spine lies in `initialSpines N` exactly when `m < N`. -/
@[simp]
theorem pt_mem_initialSpines {N m n : ℕ} : pt m n ∈ initialSpines N ↔ m < N :=
  ⟨fun h ↦ h m n rfl, fun h _ _ e ↦ (pt_inj.1 e).1 ▸ h⟩

/-- The vertex together with finitely many spines is compact. -/
theorem isCompact_initialSpines (N : ℕ) : IsCompact (initialSpines N) := by
  have heq : initialSpines N = insert vertex (range fun p : Fin N × ℕ ↦ pt p.1 p.2) := by
    ext x
    rcases eq_vertex_or_exists_pt x with rfl | ⟨m, n, rfl⟩
    · simp [vertex_mem_initialSpines]
    · simp only [pt_mem_initialSpines, mem_insert_iff, pt_ne_vertex, mem_range, pt_inj,
        Prod.exists, false_or]
      exact ⟨fun h ↦ ⟨⟨m, h⟩, n, rfl, rfl⟩, fun ⟨i, k, h1, _⟩ ↦ h1 ▸ i.isLt⟩
  rw [heq]
  refine Tendsto.isCompact_insert_range_of_cofinite
    (Tendsto.mono_right (fun s hs ↦ mem_cofinite.2 ?_) spineFilter_le_nhds)
  refine (finite_iUnion fun i : Fin N ↦ ((mem_spineFilter.1 hs i).image (Prod.mk i))).subset ?_
  rintro ⟨i, n⟩ h
  exact mem_iUnion.2 ⟨i, n, h, rfl⟩

/-- The set of points other than the vertex is discrete. -/
theorem isDiscrete_compl_vertex : IsDiscrete ({vertex}ᶜ : Set SequentialFan) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
    ⟨{y}, isOpen_singleton_of_ne hy, inter_eq_left.2 (singleton_subset_iff.2 hy)⟩

/-- A compact subset of the sequential fan meets only finitely many spines. Otherwise, one point
from each of infinitely many spines gives an infinite closed discrete subset. -/
theorem exists_spine_bound_of_isCompact {K : Set SequentialFan} (hK : IsCompact K) :
    ∃ N, K ⊆ initialSpines N := by
  by_contra! h
  set M := {m | ∃ n, pt m n ∈ K}
  have hM : M.Infinite := by
    refine infinite_of_forall_exists_gt fun N ↦ ?_
    obtain ⟨x, hxK, hx⟩ := not_subset.1 (h (N + 1))
    simp only [initialSpines, mem_ofPred_eq, not_forall, not_lt] at hx
    obtain ⟨m, n, rfl, hm⟩ := hx
    exact ⟨m, ⟨n, hxK⟩, by omega⟩
  have := hM.to_subtype
  choose g hg using fun m : M ↦ m.property
  set D := range fun m : M ↦ pt m (g m)
  have hD : IsClosed D := by
    refine isOpen_compl_iff.1 (isOpen_of_vertex_mem fun m ↦ ?_)
    refine Subsingleton.finite fun n hn n' hn' ↦ ?_
    simp only [mem_ofPred_eq, mem_compl_iff, not_not, D, mem_range, pt_inj] at hn hn'
    obtain ⟨k, hk, rfl⟩ := hn
    obtain ⟨l, hl, rfl⟩ := hn'
    rw [Subtype.ext (hk.trans hl.symm)]
  have hinj : Function.Injective fun m : M ↦ pt m (g m) := fun a b hab ↦
    Subtype.ext (pt_inj.1 hab).1
  have hDv : D ⊆ {vertex}ᶜ := by
    rintro _ ⟨k, rfl⟩
    exact pt_ne_vertex _ _
  refine infinite_range_of_injective hinj ((hK.of_isClosed_subset hD ?_).finite
    (isDiscrete_compl_vertex.mono hDv))
  rintro _ ⟨k, rfl⟩
  exact hg k

end SequentialFan

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.TreeIncidence
section _Consolidated_016

/-!
# A compact topology on finitely supported tuples indexed by a binary tree

Make a proper subset closed if it is closed in the ambient product and all its
points are supported on the union of finitely many branches. This makes the
space compact. Indeed, every such closed set is compact in the product, and
the new topology on it is coarser. Every two nonempty open sets meet, since
there are always unused coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable {M : ℕ → Model}

/-- One common finite family of branches supports the entire set. -/
def Limited (A : Set (GroupOf M)) : Prop :=
  ∃ S : Set ℕ, Tree.Small S ∧ ∀ x ∈ A, ∀ i ∉ S, x.val i = 1

theorem Limited.mono {A B : Set (GroupOf M)} (h : Limited A) (hs : B ⊆ A) : Limited B := by
  obtain ⟨S, hS, h⟩ := h
  exact ⟨S, hS, fun x hx ↦ h x (hs hx)⟩

theorem Limited.union {A B : Set (GroupOf M)} (h : Limited A) (k : Limited B) :
    Limited (A ∪ B) := by
  obtain ⟨S, hS, h⟩ := h
  obtain ⟨T, hT, k⟩ := k
  refine ⟨S ∪ T, hS.union hT, ?_⟩
  rintro x (hx|hx) i hi
  · exact h x hx i (fun he ↦ hi (.inl he))
  · exact k x hx i (fun he ↦ hi (.inr he))

theorem limited_singleton (x : GroupOf M) : Limited {x} := by
  refine ⟨{i | x.val i ≠ 1}, Tree.small_finite x.property, ?_⟩
  rintro _ rfl i hi
  exact not_not.mp hi

theorem Limited.ne_univ {A : Set (GroupOf M)} (h : Limited A) : A ≠ univ := by
  obtain ⟨S, hS, h⟩ := h
  rintro rfl
  apply hS.ne_univ
  apply eq_univ_of_forall
  intro i
  obtain ⟨a, ha⟩ := exists_ne (1 : (M i).G)
  by_contra hi
  exact ha ((put_same (M := M) i _).symm.trans (h (put i a) trivial i hi))

variable (M)

/-- Only the ambient closed sets supported on finitely many paths remain
closed, together with the whole space. -/
scoped instance topology : TopologicalSpace (GroupOf M) where
  IsOpen U := U.Nonempty → Limited Uᶜ ∧ IsClosed (embed M '' Uᶜ)
  isOpen_univ := by
    intro _
    rw [compl_univ, image_empty]
    exact ⟨(limited_singleton (1 : GroupOf M)).mono (empty_subset _), isClosed_empty⟩
  isOpen_inter U V hu hv := by
    rintro ⟨x, hx, hy⟩
    obtain ⟨a, b⟩ := hu ⟨x, hx⟩
    obtain ⟨c, d⟩ := hv ⟨x, hy⟩
    rw [compl_inter, image_union]
    exact ⟨a.union c, b.union d⟩
  isOpen_sUnion S h := by
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨a, b⟩ := h U hu ⟨x, hx⟩
    refine ⟨a.mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)), ?_⟩
    let T := {V ∈ S | V.Nonempty}
    have he : embed M '' (⋃₀ S)ᶜ = ⋂ V ∈ T, embed M '' Vᶜ := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact mem_iInter₂.mpr fun V hv ↦ ⟨z, fun he ↦ hz (mem_sUnion.mpr ⟨V, hv.1, he⟩), rfl⟩
      intro hy
      obtain ⟨z, _, rfl⟩ := mem_iInter₂.mp hy U ⟨hu, x, hx⟩
      refine ⟨z, ?_, rfl⟩
      intro hz
      obtain ⟨V, hv, hz⟩ := mem_sUnion.mp hz
      obtain ⟨w, hw, he⟩ := mem_iInter₂.mp hy V ⟨hv, z, hz⟩
      exact hw ((embed_injective M he).symm ▸ hz)
    rw [he]
    exact isClosed_biInter fun V hv ↦ (h V hv.1 hv.2).2

theorem closed_of_limited {A : Set (GroupOf M)} (ha : Limited A)
    (hc : IsClosed (embed M '' A)) : IsClosed A := by
  rw [← isOpen_compl_iff]
  intro _
  rw [compl_compl]
  exact ⟨ha, hc⟩

theorem proper_closed {A : Set (GroupOf M)} (ha : IsClosed A) (hn : A ≠ univ) :
    Limited A ∧ IsClosed (embed M '' A) := by
  have h := ha.isOpen_compl (nonempty_compl.mpr hn)
  rwa [compl_compl] at h

scoped instance t1 : T1Space (GroupOf M) where
  t1 x := closed_of_limited M (limited_singleton x) (by
    rw [image_singleton]
    exact isClosed_singleton)

scoped instance hyper : PreirreducibleSpace (GroupOf M) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨z, hz⟩ := nonempty_compl.mpr (((hu ⟨x, hx⟩).1.union (hv ⟨y, hy⟩).1).ne_univ)
    rw [← compl_inter, compl_compl] at hz
    exact ⟨z, trivial, hz⟩

private theorem compact_of_image {A : Set (GroupOf M)} (hc : IsClosed (embed M '' A)) :
    IsCompact A := by
  classical
  have : ∀ i, CompactSpace (M i).X := by
    intro i
    have : NoetherianSpace (M i).X := noetherian
    infer_instance
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  let V := fun i ↦ (embed M '' (U i)ᶜ)ᶜ
  let J := {i | (U i).Nonempty}
  have hv (i : J) : IsOpen (V i.val) := ((ho i.val i.property).2).isOpen_compl
  have hs : embed M '' A ⊆ ⋃ i : J, V i.val := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hx)
    refine mem_iUnion.mpr ⟨⟨j, x, hj⟩, ?_⟩
    rintro ⟨w, hw, he⟩
    exact hw ((embed_injective M he).symm ▸ hj)
  obtain ⟨s, hs⟩ := hc.isCompact.elim_finite_subcover _ hv hs
  refine ⟨s.image Subtype.val, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (hs (mem_image_of_mem _ hx))
  exact mem_iUnion₂.mpr ⟨j.val, Finset.mem_image_of_mem _ hj,
    by_contra fun hn ↦ hv (mem_image_of_mem _ hn)⟩

/-- A subset is compact as soon as its intersection with every proper closed
set is compact. It suffices to remove the first nonempty member of any cover. -/
theorem compact_of_inter (A : Set (GroupOf M))
    (h : ∀ B : Set (GroupOf M), IsClosed B → B ≠ univ → IsCompact (A ∩ B)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hn : (U i)ᶜ ≠ univ := fun he ↦ (show x ∈ (U i)ᶜ by rw [he]; trivial) hi
  obtain ⟨s, hs⟩ := (h _ (ho i).isClosed_compl hn).elim_finite_subcover U ho
    (inter_subset_left.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

scoped instance compact : CompactSpace (GroupOf M) where
  isCompact_univ := compact_of_inter M _ fun B hb hn ↦ by
    rw [univ_inter]
    exact compact_of_image M (proper_closed M hb hn).2

theorem notT2 : ¬ T2Space (GroupOf M) := by
  have : Nontrivial (GroupOf M) := by
    obtain ⟨a, ha⟩ := exists_ne (1 : (M 0).G)
    exact ⟨put 0 a, 1, fun he ↦ ha (put_inj (M := M) 0 (he.trans (put_one 0).symm))⟩
  intro ht
  obtain ⟨a, b, h⟩ := exists_pair_ne (GroupOf M)
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation h
  obtain ⟨x, _, hx, hy⟩ := PreirreducibleSpace.isPreirreducible_univ U V hu hv
    ⟨a, trivial, ha⟩ ⟨b, trivial, hb⟩
  exact disjoint_left.mp hd hx hy

end TopologyByExample.Spaces.Incidence.BoundedAxes

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.UltrafilterLimitFan
section _Consolidated_017

/-!
# Many copies of an ultrafilter limit over `ℕ`

Fix a free ultrafilter `p` on `ℕ`. The space is `ℕ ⊕ Y` with `Y` a set of cardinality `2 ^ 𝔠`;
the points of `ℕ` are isolated, and the neighbourhoods of a point `y ∈ Y` are the sets
containing `y` together with a member of `p`. A set is open when its trace on `ℕ` lies in `p`
as soon as it contains a point of `Y`.

* The space is `T₁`, and every point has, for each infinite set, an open neighbourhood missing
  infinitely many of its points (split the trace on `ℕ` and keep a half outside `p`), so it is
  sequentially discrete.
* Each `y ∈ Y` has the smallest-looking neighbourhood `{y} ∪ ℕ`; a basis must contain, for each
  `y`, a set meeting `Y` exactly in `{y}`, so the weight is at least `2 ^ 𝔠 > 𝔠`.
* `ℕ` and `ℕ ∪ {y}` are countable dense sets; a homeomorphism maps isolated points to isolated
  points, and `y` is not isolated, so no homeomorphism carries the first onto the second.

The declarations are in the namespace `TopologyByExample.UltrafilterLimitFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.UltrafilterLimitFan

/-- The fixed free ultrafilter. -/
noncomputable abbrev p : Ultrafilter ℕ := hyperfilter ℕ

/-- `ℕ` together with `2 ^ 𝔠` copies of a limit point of `p`. -/
def PFan : Type := ℕ ⊕ Set ℝ

/-- The points of `ℕ`. -/
def nat (n : ℕ) : PFan := Sum.inl n

/-- The limit points. -/
def lim (y : Set ℝ) : PFan := Sum.inr y

/-- The trace of a set on `ℕ`. -/
def trace (U : Set PFan) : Set ℕ := {n | nat n ∈ U}

instance : TopologicalSpace PFan where
  IsOpen U := ∀ y, lim y ∈ U → trace U ∈ p
  isOpen_univ _ _ := univ_mem
  isOpen_inter U V hU hV y hy := inter_mem (hU y hy.1) (hV y hy.2)
  isOpen_sUnion S hS y hy := by
    obtain ⟨U, hU, hyU⟩ := mem_sUnion.1 hy
    exact mem_of_superset (hS U hU y hyU) fun n hn ↦ mem_sUnion.2 ⟨U, hU, hn⟩

theorem isOpen_iff {U : Set PFan} : IsOpen U ↔ ∀ y, lim y ∈ U → trace U ∈ p := Iff.rfl

theorem nat_injective : Function.Injective nat := Sum.inl_injective

theorem lim_injective : Function.Injective lim := Sum.inr_injective

theorem nat_ne_lim (n : ℕ) (y : Set ℝ) : nat n ≠ lim y := Sum.inl_ne_inr

theorem forall_cases {P : PFan → Prop} (hn : ∀ n, P (nat n)) (hy : ∀ y, P (lim y)) (x : PFan) :
    P x := by
  rcases x with n | y
  exacts [hn n, hy y]

theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set PFan) := by
  intro y hy
  exact absurd hy (Ne.symm (nat_ne_lim n y))

theorem not_isOpen_singleton_lim (y : Set ℝ) : ¬IsOpen ({lim y} : Set PFan) := by
  intro h
  have h' := h y rfl
  have : trace {lim y} = ∅ := eq_empty_of_forall_notMem fun n hn ↦ nat_ne_lim n y hn
  rw [this] at h'
  exact p.empty_notMem h'

instance : T1Space PFan := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro y _
  have hfin : {n | nat n = x}.Finite :=
    Set.Subsingleton.finite fun a ha b hb ↦ nat_injective (ha.trans hb.symm)
  exact mem_of_superset (compl_mem_hyperfilter_of_finite hfin) fun n hn ↦ hn

instance : SequentiallyDiscreteSpace PFan := by
  refine InfiniteThinning.sequentiallyDiscreteSpace_of_thinning fun A hA x ↦ ?_
  by_cases hR : (nat ⁻¹' A).Infinite
  · obtain ⟨H, hHA, hH, hHp⟩ := InfiniteThinning.exists_infinite_subset_notMem hR p
    refine ⟨insert x (nat '' Hᶜ), fun y _ ↦ ?_, mem_insert x _, ?_⟩
    · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 hHp) fun n hn ↦
        Or.inr ⟨n, hn, rfl⟩
    · have : ((nat '' H) \ {x}).Infinite :=
        (hH.image nat_injective.injOn).sdiff (finite_singleton x)
      refine this.mono ?_
      rintro _ ⟨⟨n, hn, rfl⟩, hnx⟩
      refine ⟨hHA hn, ?_⟩
      rintro (h | ⟨m, hm, hmn⟩)
      · exact hnx h
      · exact hm (nat_injective hmn ▸ hn)
  · have hA' : (A \ range nat).Infinite := by
      intro hfin
      refine hA ((hfin.union ((not_infinite.1 hR).image nat)).subset fun z hz ↦ ?_)
      by_cases h : z ∈ range nat
      · obtain ⟨n, rfl⟩ := h
        exact Or.inr ⟨n, hz, rfl⟩
      · exact Or.inl ⟨hz, h⟩
    refine ⟨insert x (range nat), fun y _ ↦ mem_of_superset univ_mem fun n _ ↦
      Or.inr ⟨n, rfl⟩, mem_insert x _, ?_⟩
    refine (hA'.sdiff (finite_singleton x)).mono ?_
    rintro z ⟨⟨hzA, hzr⟩, hzx⟩
    exact ⟨hzA, fun h ↦ h.elim hzx hzr⟩

theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum PFan := by
  rintro ⟨B, hB, hBc⟩
  have hopen : ∀ y, IsOpen (insert (lim y) (range nat)) := fun y _ _ ↦
    mem_of_superset univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩
  have hb : ∀ y, ∃ b ∈ B, lim y ∈ b ∧ b ⊆ insert (lim y) (range nat) := fun y ↦
    hB.exists_subset_of_mem_open (mem_insert _ _) (hopen y)
  choose b hbB hyb hbsub using hb
  have hinj : Function.Injective fun y ↦ (⟨b y, hbB y⟩ : B) := by
    intro y z h
    have h' : b y = b z := congrArg Subtype.val h
    have hz : lim y ∈ b z := h' ▸ hyb y
    rcases hbsub z hz with h'' | ⟨n, hn⟩
    · exact lim_injective h''
    · exact absurd hn (nat_ne_lim n y)
  have hle := (mk_le_of_injective hinj).trans hBc
  rw [mk_set, mk_real] at hle
  exact absurd hle (not_le.2 (cantor 𝔠))

theorem dense_range_nat : Dense (range nat) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  induction x using forall_cases with
  | hn n => exact ⟨nat n, hx, n, rfl⟩
  | hy y =>
    obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (hU y hx)
    exact ⟨nat n, hn, n, rfl⟩

theorem not_countableDenseHomogeneousSpace : ¬CountableDenseHomogeneousSpace PFan := by
  rintro ⟨h⟩
  let y₀ : Set ℝ := ∅
  obtain ⟨e, he⟩ := h (range nat) (insert (lim y₀) (range nat)) (countable_range nat)
    dense_range_nat ((countable_range nat).insert _)
    (dense_range_nat.mono (subset_insert _ _))
  have hy : lim y₀ ∈ e '' range nat := he ▸ mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hy
  have := e.isOpenMap _ (isOpen_singleton_nat n)
  rw [image_singleton, hn] at this
  exact not_isOpen_singleton_lim y₀ this

end TopologyByExample.UltrafilterLimitFan

end

end _Consolidated_017
