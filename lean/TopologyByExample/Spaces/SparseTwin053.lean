/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.WithBot
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.SparseTwin053`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Spaces.OmegaOneSuccFinsetCosets
section _Consolidated_002

/-!
# A homogeneous Noetherian space that is not sequential

The points are the finite sets of indices in `ω₁ + 1`, realised as `WithTop OmegaOne`. For a
level `β` and a point `x`, let `C β x` be the set of points that agree with `x` at every index
above `β`. A set `U` is open when every `y ∈ U` lies outside some finite union `F` of sets
`C α x` with `α < ω₁` such that `U` contains the complement of `F`.

* Symmetric difference with a fixed finite set maps each `C α x` onto another such set, so it is a
  homeomorphism; these maps act transitively and the space is homogeneous.
* Every subset of a class `C β x` is compact, by well-founded induction on `β`: in an open cover
  of `t ⊆ C β x`, one member contains the complement of a finite union of classes, none of which
  of level at least `β` meets `t`; the classes of lower level meet `t` in compact sets. Since the
  whole space is `C ⊤ x`, every subset is compact, which says the space is Noetherian.
* The points not containing the top index form a set `A` that is not closed: a finite union of
  classes of levels below some countable `β` contains at most finitely many of the singletons
  `{γ}` with `γ > β`. But `A` is sequentially closed: the points of a sequence in `A` involve
  only countably many indices, all below some countable `β`, so the sequence lies in the closed
  set `C β ∅ ⊆ A`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open scoped symmDiff

namespace TopologyByExample.OmegaOneSuccFinsetCosets

/-- Finite sets of indices in `ω₁ + 1`. -/
def Space : Type := Finset (WithTop OmegaOne)

/-- The finite set of indices of a point. -/
def toFinset : Space → Finset (WithTop OmegaOne) := id

/-- The point with a given finite set of indices. -/
def ofFinset : Finset (WithTop OmegaOne) → Space := id

/-- The indices of the point with given indices. -/
@[simp] theorem toFinset_ofFinset (s : Finset (WithTop OmegaOne)) : toFinset (ofFinset s) = s :=
  rfl

/-- The points agreeing with `x` at every index above `β`. -/
def C (β : WithTop OmegaOne) (x : Space) : Set Space :=
  {y | ∀ i, β < i → (i ∈ toFinset y ↔ i ∈ toFinset x)}

/-- The finite union of the classes indexed by `s`. -/
def F (s : Finset (OmegaOne × Space)) : Set Space := ⋃ p ∈ s, C (p.1 : WithTop OmegaOne) p.2

/-- The union of two finite unions of classes. -/
theorem F_union [DecidableEq (OmegaOne × Space)] (s₁ s₂ : Finset (OmegaOne × Space)) :
    F (s₁ ∪ s₂) = F s₁ ∪ F s₂ :=
  Finset.set_biUnion_union _ _ _

/-- The topology: `U` is open when each of its points has a neighbourhood that is the complement
of a finite union of classes. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp [F], subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    classical
    obtain ⟨s₁, hy₁, h₁⟩ := hU y hy.1
    obtain ⟨s₂, hy₂, h₂⟩ := hV y hy.2
    refine ⟨s₁ ∪ s₂, by rw [F_union]; exact fun h ↦ h.elim hy₁ hy₂, ?_⟩
    rw [F_union, compl_union]
    exact subset_inter (inter_subset_left.trans h₁) (inter_subset_right.trans h₂)
  isOpen_sUnion S hS := by
    rintro y ⟨U, hUS, hyU⟩
    obtain ⟨s, hys, hs⟩ := hS U hUS y hyU
    exact ⟨s, hys, hs.trans (subset_sUnion_of_mem hUS)⟩

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ y ∈ U, ∃ s, y ∉ F s ∧ (F s)ᶜ ⊆ U := by
  rfl

/-- Every class of countable level is closed. -/
theorem isClosed_C (α : OmegaOne) (x : Space) : IsClosed (C (α : WithTop OmegaOne) x) := by
  classical
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨{(α, x)}, by simpa [F] using hy, ?_⟩⟩
  simp [F]

/-- Every subset of a class is compact. -/
theorem isCompact_of_subset_C (β : WithTop OmegaOne) :
    ∀ (x : Space) (t : Set Space), t ⊆ C β x → IsCompact t := by
  induction β using WellFoundedLT.induction with
  | _ β IH =>
  intro x t ht
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · exact ⟨∅, empty_subset _⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov hy)
  obtain ⟨s, hys, hsU⟩ := isOpen_iff.1 (hU i₀) y hi₀
  have hK : IsCompact (⋃ p ∈ s, t ∩ C (p.1 : WithTop OmegaOne) p.2) := by
    refine s.isCompact_biUnion fun p hp ↦ ?_
    by_cases hlt : (p.1 : WithTop OmegaOne) < β
    · exact IH _ hlt p.2 _ inter_subset_right
    · have hempty : t ∩ C (p.1 : WithTop OmegaOne) p.2 = ∅ := by
        refine eq_empty_of_forall_notMem fun w ⟨hwt, hwC⟩ ↦ hys ?_
        refine mem_biUnion hp fun i hi ↦ ?_
        have hβi : β < i := lt_of_le_of_lt (not_lt.1 hlt) hi
        rw [ht hy i hβi, ← ht hwt i hβi]
        exact hwC i hi
      rw [hempty]
      exact isCompact_empty
  obtain ⟨r, hr⟩ := hK.elim_finite_subcover U hU fun z hz ↦ by
    obtain ⟨p, -, hzp⟩ := mem_iUnion₂.1 hz
    exact hcov hzp.1
  classical
  refine ⟨insert i₀ r, fun z hz ↦ ?_⟩
  by_cases hzU : z ∈ U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hzU
  · have hzF : z ∈ F s := not_not.1 fun h ↦ hzU (hsU h)
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzF
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hr (mem_biUnion hp ⟨hz, hzp⟩))
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hzi

/-- The space is Noetherian. -/
instance : TopologicalSpace.NoetherianSpace Space :=
  TopologicalSpace.noetherianSpace_iff_isCompact.2 fun t ↦
    isCompact_of_subset_C ⊤ (ofFinset ∅) t fun _ _ _ hi ↦ absurd hi not_top_lt

section Translation

variable [DecidableEq (WithTop OmegaOne)]

/-- Symmetric difference with a fixed point. -/
def translateFun (h x : Space) : Space := ofFinset (toFinset x ∆ toFinset h)

/-- Membership in a translate. -/
theorem mem_translateFun (h x : Space) (i : WithTop OmegaOne) :
    i ∈ toFinset (translateFun h x) ↔ ¬ (i ∈ toFinset x ↔ i ∈ toFinset h) := by
  change i ∈ toFinset x ∆ toFinset h ↔ _
  rw [Finset.mem_symmDiff]
  tauto

/-- Translation preserves the classes. -/
theorem translateFun_mem_C_iff (h : Space) {β : WithTop OmegaOne} {x y : Space} :
    translateFun h y ∈ C β (translateFun h x) ↔ y ∈ C β x := by
  refine forall_congr' fun i ↦ imp_congr_right fun _ ↦ ?_
  rw [mem_translateFun, mem_translateFun]
  tauto

/-- Translation by a fixed point is an involution. -/
theorem translateFun_involutive (h : Space) : Function.Involutive (translateFun h) := fun x ↦
  symmDiff_symmDiff_cancel_right (toFinset h) (toFinset x)

/-- Translation by a fixed point is continuous. -/
theorem continuous_translateFun (h : Space) : Continuous (translateFun h) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff.2 fun z hz ↦ ?_
  classical
  obtain ⟨s, hzs, hsU⟩ := isOpen_iff.1 hU _ hz
  have key : ∀ w, w ∈ F (s.image fun p ↦ (p.1, translateFun h p.2)) ↔
      translateFun h w ∈ F s := by
    intro w
    constructor
    · intro hw
      obtain ⟨q, hq, hwq⟩ := mem_iUnion₂.1 hw
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hq
      refine mem_iUnion₂.2 ⟨p, hp, ?_⟩
      have := (translateFun_mem_C_iff h).2 hwq
      rwa [translateFun_involutive h] at this
    · intro hw
      obtain ⟨p, hp, hwp⟩ := mem_iUnion₂.1 hw
      refine mem_iUnion₂.2 ⟨(p.1, translateFun h p.2), Finset.mem_image_of_mem _ hp, ?_⟩
      exact (translateFun_mem_C_iff h).1 (by rw [translateFun_involutive h]; exact hwp)
  exact ⟨_, fun hz' ↦ hzs ((key z).1 hz'), fun w hw ↦ hsU fun hw' ↦ hw ((key w).2 hw')⟩

/-- Translation by a fixed point, as a homeomorphism. -/
def translate (h : Space) : Space ≃ₜ Space where
  toFun := translateFun h
  invFun := translateFun h
  left_inv := translateFun_involutive h
  right_inv := translateFun_involutive h
  continuous_toFun := continuous_translateFun h
  continuous_invFun := continuous_translateFun h

end Translation

/-- The space is homogeneous. -/
instance : TopologyByExample.HomogeneousSpace Space := by
  classical
  refine ⟨fun x y ↦ ⟨translate (translateFun x y), ?_⟩⟩
  change toFinset x ∆ (toFinset y ∆ toFinset x) = toFinset y
  rw [symmDiff_comm (toFinset y), symmDiff_symmDiff_cancel_left]

/-- The points not containing the top index. -/
def A : Set Space := {y | (⊤ : WithTop OmegaOne) ∉ toFinset y}

/-- The set `A` is not closed. -/
theorem not_isClosed_A : ¬ IsClosed A := by
  intro hA
  have hp : ofFinset {⊤} ∈ Aᶜ := by simp [A]
  obtain ⟨s, -, hs⟩ := isOpen_iff.1 hA.isOpen_compl _ hp
  have hAF : A ⊆ F s := fun y hy ↦ not_not.1 fun h ↦ hs h hy
  obtain ⟨γ, hγ⟩ := (s.image Prod.fst).bddAbove
  let T : Finset (WithTop OmegaOne) := s.biUnion fun q ↦ toFinset q.2
  have hsub : Ioi γ ⊆ (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (T : Set _) := by
    intro δ hδ
    have hmem : ofFinset {(δ : WithTop OmegaOne)} ∈ A := by simp [A]
    obtain ⟨q, hq, hδq⟩ := mem_iUnion₂.1 (hAF hmem)
    have hlt : (q.1 : WithTop OmegaOne) < δ :=
      WithTop.coe_lt_coe.2 (lt_of_le_of_lt (hγ (Finset.mem_image_of_mem _ hq)) hδ)
    have := (hδq _ hlt).1 (by simp)
    exact Finset.mem_biUnion.2 ⟨q, hq, this⟩
  exact (Set.Ioi_infinite γ) ((T.finite_toSet.preimage WithTop.coe_injective.injOn).subset hsub)

/-- The set `A` is sequentially closed. -/
theorem isSeqClosed_A : IsSeqClosed A := by
  intro u p hu hlim
  let S : Set OmegaOne :=
    ⋃ n, (fun δ : OmegaOne ↦ (δ : WithTop OmegaOne)) ⁻¹' (toFinset (u n) : Set _)
  have hS : S.Countable := countable_iUnion fun n ↦
    ((toFinset (u n)).finite_toSet.preimage WithTop.coe_injective.injOn).countable
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hS
  have hC : ∀ n, u n ∈ C (β : WithTop OmegaOne) (ofFinset ∅) := by
    intro n i hi
    rw [toFinset_ofFinset, iff_false_intro (Finset.notMem_empty i), iff_false]
    intro hin
    induction i with
    | top => exact hu n hin
    | coe δ =>
      exact absurd (hβ (mem_iUnion.2 ⟨n, hin⟩)) (not_le.2 (WithTop.coe_lt_coe.1 hi))
  have hp := (isClosed_C β (ofFinset ∅)).mem_of_tendsto hlim (Eventually.of_forall hC)
  intro hpA
  exact (by simp : (⊤ : WithTop OmegaOne) ∉ toFinset (ofFinset ∅))
    ((hp ⊤ (WithTop.coe_lt_top β)).1 hpA)

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬ SequentialSpace Space := fun _ ↦
  not_isClosed_A isSeqClosed_A.isClosed

end TopologyByExample.OmegaOneSuccFinsetCosets

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.OmegaOneSuccTailSpace
section _Consolidated_003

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
end _Consolidated_003
