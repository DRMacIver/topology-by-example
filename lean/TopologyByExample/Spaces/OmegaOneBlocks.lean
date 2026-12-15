/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PolishSpacesProperties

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
