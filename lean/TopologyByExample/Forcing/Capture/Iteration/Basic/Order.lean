/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Compare

/-!
# The order and its restrictions

Reflexivity, transitivity and persistence under strengthening of the
prefix suffice for the order axioms. We include the existence of
uniform meets at a fixed stem in the local hypotheses for the chain
condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f g p q r e e' e'' n ξ η : ZFSet.{u}}

/-- Local properties of the comparisons at coordinate `j`. -/
structure Law (C : Plan V wide) (f j : ZFSet.{u}) : Prop where
  refl : ∀ ⦃u e⦄, C.Valid j u → e ∈ entries V wide → Test f j u e e
  trans : ∀ ⦃u e e' e''⦄, C.Valid j u → e ∈ entries V wide → e' ∈ entries V wide →
    e'' ∈ entries V wide →
    Test f j u e e' → Test f j u e' e'' → Test f j u e e''
  mono : ∀ ⦃u v e e'⦄, C.Valid j u → C.Valid j v → Extends f u v →
    e ∈ entries V wide → e' ∈ entries V wide → Test f j v e e' → Test f j u e e'
  meet : ∀ ⦃n ξ η⦄, n ∈ C.indices → ξ ∈ aleph1In V → η ∈ aleph1In V →
    ∃ ζ ∈ aleph1In V, ∀ u ∈ C.pool j,
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n η)

/-- A book giving valid comparisons throughout an initial segment of the iteration. -/
structure Iter (C : Plan V wide) (f i : ZFSet.{u}) : Prop where
  mem : i ∈ V
  ord : i.IsOrdinal
  sub : i ⊆ C.κ
  book : f ∈ V
  fn : IsFunction f
  domain : i ⊆ dom f
  laws : ∀ j ∈ i, C.Law f j

/-- Local laws depend only on the book through the given coordinate, inclusive. -/
theorem Law.congr (L : C.Law f j) (he : apply f j = apply g j)
    (h : ∀ k ∈ j, apply f k = apply g k) : C.Law g j := by
  refine ⟨fun _ _ hu ha ↦ (test_congr he).mp (L.refl hu ha), ?_, ?_, ?_⟩
  · exact fun _ _ _ _ hu ha hb hc hab hbc ↦ (test_congr he).mp
      (L.trans hu ha hb hc ((test_congr he).mpr hab) ((test_congr he).mpr hbc))
  · intro u v a b hu hv huv ha hb hab
    have huv' : Extends f u v := (extends_congr fun k hk ↦ h k (hv.bound hk)).mpr huv
    exact (test_congr he).mp (L.mono hu hv huv' ha hb ((test_congr he).mpr hab))
  · intro n ξ η hn hξ hη
    obtain ⟨ζ, hζ, h⟩ := L.meet hn hξ hη
    exact ⟨ζ, hζ, fun u hu ↦ ⟨(test_congr he).mp (h u hu).1, (test_congr he).mp (h u hu).2⟩⟩

namespace Iter

variable (I : C.Iter f i)
include I

/-- A book also works at any smaller ordinal cut. -/
theorem initial (hj : j ∈ V) (ho : j.IsOrdinal) (h : j ⊆ i) : C.Iter f j :=
  ⟨hj, ho, fun _ hx ↦ I.sub (h hx), I.book, I.fn, fun _ hx ↦ I.domain (h hx),
    fun _ hx ↦ I.laws _ (h hx)⟩

/-- The prefix iteration at one of the coordinates. -/
theorem stage (j : ZFSet.{u}) (hj : j ∈ i) : C.Iter f j :=
  I.initial (trans I.mem hj) (I.ord.mem hj) (I.ord.isTransitive j hj)

/-- Restricting the book to its part in use preserves the local laws. -/
theorem truncate : C.Iter (restrict f i) i := by
  refine ⟨I.mem, I.ord, I.sub, restrict_mem I.book I.mem, isFunction_restrict I.fn, ?_, ?_⟩
  · rw [dom_restrict]
    exact fun _ hj ↦ ZFSet.mem_inter.mpr ⟨I.domain hj, hj⟩
  · intro j hj
    have he : ∀ j ∈ i, apply f j = apply (restrict f i) j :=
      fun _ hx ↦ (apply_restrict I.fn (I.domain hx) hx).symm
    exact (I.laws j hj).congr (he j hj) fun k hk ↦ he k (I.ord.isTransitive j hj hk)

/-- Inclusion of graphs gives an extension of conditions. -/
theorem extends_of_subset (hp : C.Valid i p) (hq : C.Valid i q) (h : q ⊆ p) : Extends f p q := by
  refine ⟨fun _ hx ↦ mem_dom.mpr ⟨_, h (mem_dom.mp hx).choose_spec⟩, ?_⟩
  intro j hj
  rw [apply_eq_of_mem hp.fn (h (pair_apply_mem hq.fn hj))]
  exact (I.laws j (hq.bound hj)).refl (hp.cut (trans I.mem (hq.bound hj))) (hq.entry hj)

/-- Transitivity of extension follows by strengthening the prefix at each coordinate. -/
theorem extends_trans (hp : C.Valid i p) (hq : C.Valid i q) (hr : C.Valid i r)
    (hpq : Extends f p q) (hqr : Extends f q r) : Extends f p r := by
  refine ⟨fun _ hx ↦ hpq.1 (hqr.1 hx), ?_⟩
  intro j hj
  have L := I.laws j (hr.bound hj)
  have hjV := trans I.mem (hr.bound hj)
  have hqj := hqr.1 hj
  have hpj := hpq.1 hqj
  have hcomp := L.mono (hp.cut hjV) (hq.cut hjV) (hpq.cut hp.fn hq.fn (I.ord.mem (hr.bound hj)))
    (hq.entry hqj) (hr.entry hj) (hqr.2 j hj)
  exact L.trans (hp.cut hjV) (hp.entry hpj) (hq.entry hqj) (hr.entry hj) (hpq.2 j hqj) hcomp

/-- The forcing order at the given cut. -/
def poset : ForcingPoset V where
  P := C.pool i
  le := C.rel f i
  one := ∅
  P_mem := C.pool_mem I.mem
  le_mem := C.rel_mem I.book I.mem
  one_mem := empty_mem _
  one_mem_P := mem_pool.mpr (C.empty_valid i)
  le_subset := by
    intro z hz
    obtain ⟨p, hp, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := by
    intro p hp
    have h := mem_pool.mp hp
    exact mem_rel.mpr ⟨h, h, I.extends_of_subset h h fun _ hx ↦ hx⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, hq, h⟩ := mem_rel.mp hpq
    obtain ⟨-, hr, h'⟩ := mem_rel.mp hqr
    exact mem_rel.mpr ⟨hp, hr, I.extends_trans hp hq hr h h'⟩
  le_one := by
    intro p hp
    have h := mem_pool.mp hp
    have h0 := C.empty_valid i
    exact mem_rel.mpr ⟨h, h0, I.extends_of_subset h h0 (ZFSet.empty_subset p)⟩

/-- Membership in the iteration poset. -/
theorem mem_iff : p ∈ I.poset.P ↔ C.Valid i p := mem_pool

/-- The strong order in the iteration poset. -/
theorem le_iff : I.poset.Le p q ↔ C.Valid i p ∧ C.Valid i q ∧ Extends f p q :=
  mem_rel

/-- Comparison between conditions. -/
theorem le_iff_extends (hp : C.Valid i p) (hq : C.Valid i q) :
    I.poset.Le p q ↔ Extends f p q :=
  ⟨fun h ↦ (I.le_iff.mp h).2.2, fun h ↦ I.le_iff.mpr ⟨hp, hq, h⟩⟩

/-- Adding entries while retaining all old values strengthens a condition. -/
theorem le_of_subset (hp : C.Valid i p) (hq : C.Valid i q) (h : q ⊆ p) : I.poset.Le p q :=
  I.le_iff.mpr ⟨hp, hq, I.extends_of_subset hp hq h⟩

/-- Restricting the book preserves the forcing poset. -/
theorem poset_truncate : I.truncate.poset = I.poset := by
  have h := C.rel_congr fun j hj ↦ apply_restrict I.fn (I.domain hj) hj
  unfold poset
  congr 1

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
