/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSmall
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Changing the generic with a prescribed finite request

In the proof after A. Dow's *Compact C-closed spaces need not be sequential*,
the finite set of exits includes all points from all common promise stems.
A second generic preserves both the original decision and a reflected witness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Slots Vote

variable {W : Run.{u}} {N p q a j : ZFSet.{u}}

/-- Prepare a condition forcing a given statement and fixing target levels. -/
theorem Secures.target {R : Run.{u} → Prop} (h : W.Secures Set.univ R)
    (ha : a ∈ W.κ) {F : Set ZFSet.{u}} (hf : F.Finite) (hs : ∀ i ∈ F, i ∈ W.O) :
    ∃ p ∈ W.G, W.Prepared p ∧ ∀ H : W.Alternative, p ∈ H.val →
      R (W.change H) ∧ ∀ i ∈ F, W.Fixed p H a i := by
  obtain ⟨s, hs', -, hr⟩ := h
  obtain ⟨t, ht, hts, hd⟩ := W.fix_levels hs' ha hf hs
  obtain ⟨p, hp, hpt, he⟩ := W.prepare ht
  refine ⟨_, hp, he, fun H hh ↦ ⟨hr H (H.property.upward hh (W.generic.subset hs')
    (hpt.trans hts)), fun i hi ↦ ?_⟩⟩
  exact (hd H (H.property.upward hh (W.generic.subset ht) hpt) i hi).enlarge (W.supports hpt)

private theorem cover (h : W.Cut N) (hp : p ∈ W.G) (hq : q ∈ W.G)
    (hs : W.Reflected N p q) (k : ℕ) (D : Finset ZFSet.{u}) (hm : ∀ i ∈ D, i ∈ W.cut N)
    (hb : ∀ i ∈ D, ∀ j ∈ W.small N p, j ∈ i) :
    ∃ C : W.Request N p, C.Covers q ∧ C.k = k ∧ ∀ i ∈ D, i ∈ C.F ∧ C.special i := by
  classical
  let A := {a | a ∈ W.κ ∧ W.last a ∈ dom p ∧ W.last a ∈ dom q}
  have hf : A.Finite := by
    refine Set.Finite.of_injOn (f := W.last) (fun _ ha ↦ ha.2.1) ?_ (W.finite_dom hp)
    intro a ha b hb he
    exact (Slots.unique ha.1 hb.1 (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _) he).1
  let S := ⋃ a ∈ A, (W.points q a).toSet
  have ht : S.Finite := hf.biUnion fun a ha ↦
    ((mem_finSubsetsIn_iff (trans aleph1In_mem (W.bound_spec a).1)).mp
      (W.finite_parts hq ha.2.2).1).2
  have hx (i) (hi : i ∈ D ∪ ht.toFinset) : i ∈ W.cut N := by
    rcases Finset.mem_union.mp hi with hi | hi
    · exact hm _ hi
    obtain ⟨a, ha, hi'⟩ := Set.mem_iUnion₂.mp (ht.mem_toFinset.mp hi)
    exact h.stem_small ha.1 (h.index a ha.1 (hs.supp ha.2.2)) hq ha.2.2 hi'
  refine ⟨⟨k, D ∪ ht.toFinset, (· ∈ D), hx, fun i _ hi j hj hu ↦ hb i hi j ⟨hj, hu⟩⟩,
    ?_, rfl, fun i hi ↦ ⟨Finset.mem_union_left _ hi, hi⟩⟩
  intro a ha hm hm' i hi
  exact Finset.mem_union_right _ (ht.mem_toFinset.mpr (Set.mem_iUnion₂.mpr
    ⟨a, ⟨ha, hm, hm'⟩, hi⟩))

/-- Realize all the requested extensions in a generic containing the original
condition and also making the reflected statement true. -/
theorem Ready.redirect (h : W.Ready N) (hp : p ∈ W.G) (hd : W.Prepared p)
    {R : Run.{u} → Prop} (hr : W.Secures N.toSet R)
    (k : ℕ) (D : Finset ZFSet.{u}) (hm : ∀ i ∈ D, i ∈ W.cut N)
    (hb : ∀ i ∈ D, ∀ j ∈ W.small N p, j ∈ i) :
    ∃ (C : W.Request N p) (H : W.Alternative), C.k = k ∧ (∀ i ∈ D, i ∈ C.F ∧ C.special i) ∧
      p ∈ H.val ∧ R (W.change H) ∧ ∃ u ∈ H.val, C.Applied u := by
  obtain ⟨s, hs, hn, hh⟩ := hr
  obtain ⟨q, hq, hqs, hq'⟩ := h.reflect hp hs hn
  obtain ⟨C, hc, hk, he⟩ := cover h.toCut hp hq hq' k D hm hb
  obtain ⟨u, hu, hup, huq, ht⟩ := Request.amalgamate h.toCut hp hq hd hq' hc
  obtain ⟨G, hg, hu'⟩ := exists_generic W.M W.Q hu
  exact ⟨C, ⟨G, hg⟩, hk, he, hg.upward hu' (W.generic.subset hp) hup,
    hh ⟨G, hg⟩ (hg.upward hu' (W.generic.subset hs) (huq.trans hqs)), _, hu', ht⟩

/-- An old condition in the changed filter supplies every restriction needed
for replay on the target branch. -/
theorem Fixed.earlier {H : W.Alternative} (h : W.Fixed p H a j)
    (hp : p ∈ H.val) : restrict p (W.L a j) ∈ H.val := by
  have hβ := (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp
    (H.property.subset hp)).2.1 (Book.dom_apply W.B.index_top (H.property.subset hp) h.mem).2)).1
  exact (Book.restrict_mem_res W.B.index_top (W.B.index_lt hβ)
    (W.B.index_subset (W.B.index_lt hβ)) H.property hp).1

end TopologyByExample.OpenProblems.Resolved.Dow.Run
