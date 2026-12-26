/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Closure

/-!
# Cutting the domain by one regular chain

A chain of length `κ` consists of closed stages of size at most `δ`. An escape
sequence longer than `δ` supplies a point at each stage escaping everything
chosen earlier. The stages have room for additional witnesses depending on the
previous stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

variable {X : Type u} {Y s : Set X} {B : Set (Set X)} {ops : Set ((ℕ → X) → X)}
  {n m : ℕ} {p : Targets.{u} n} {h : Heights p} {R : Fin n → X → X → Prop}
  {E : X → X → Prop} {b d κ δ θ : Cardinal.{u}}

/-- Shrink the domain to a union of closed stages retaining a seed, realising
an escape sequence of length `κ`, and making room for an extra requirement
at every step. The intersections of the old blocks with the stages cover
all small sets in the union. -/
theorem cut_chain (hκ : κ.IsRegular) (hω : ℵ₀ < κ)
    (hb : b ≤ κ) (hd : κ ≤ d) (hcap : d ≤ δ)
    (hδ : δ.IsRegular) (hp : δ ^ ℵ₀ ≤ δ)
    (hθ : θ.IsRegular) (hlt : δ < θ) (he : Escape E θ Y)
    (hcov : Covers b d Y B) (hloc : BlockBounds h R m B)
    (hhi : ∀ j, j.val < m → h.hi j ≤ δ)
    (hpow : ∀ j, j.val < m → h.hi j = δ ∨ δ ^< h.hi j ≤ δ)
    (hop : #ops ≤ δ) (hc : ClosedUnder ops Y) (hs : s ⊆ Y) (hsize : #s ≤ δ)
    (extra : Set X → Set X → Prop)
    (hex : ∀ v ⊆ Y, #v ≤ δ → ∃ t ⊆ Y, #t ≤ d ∧ extra v t) :
    ∃ c : κ.ord.ToType → Set X, (⋃ i, c i) ⊆ Y ∧ s ⊆ ⋃ i, c i ∧
      ClosedUnder ops (⋃ i, c i) ∧ Covers b d (⋃ i, c i) (cuts B c) ∧
      BlockBounds h R m (cuts B c) ∧ Escape E κ (⋃ i, c i) ∧
      ∀ i, ∃ t ⊆ c i, #t ≤ d ∧ extra (before c i) t := by
  have hu := hω.trans_le (hd.trans hcap)
  let P (v w : Set X) :=
    s ⊆ w ∧ ClosedUnder ops w ∧
    (∀ j, j.val < m → ∀ A ∈ B, Bounds (R j) (h.hi j) (A ∩ w) (A ∩ w)) ∧
    (∃ x ∈ w, ∀ y ∈ v, E x y) ∧ (∃ t ⊆ w, #t ≤ d ∧ extra v t)
  have step : ∀ v ⊆ Y, #v ≤ δ → ∃ w ⊆ Y, #w ≤ δ ∧ v ⊆ w ∧ P v w := by
    intro v hv hv'
    obtain ⟨x, hx, hE⟩ := he.common hθ hv (hv'.trans_lt hlt)
    obtain ⟨t, ht, ht', hextra⟩ := hex v hv hv'
    have hsub : v ∪ s ∪ {x} ∪ t ⊆ Y :=
      union_subset (union_subset (union_subset hv hs) (singleton_subset_iff.mpr hx)) ht
    have hx' : #({x} : Set X) ≤ δ := by rw [mk_singleton]; exact (one_lt_aleph0.trans hu).le
    have htotal := Size.union hu.le
      (Size.union hu.le (Size.union hu.le hv' hsize) hx') (ht'.trans hcap)
    obtain ⟨w, hw, hw', hwc, hclosed, hblocks⟩ :=
      close_stage hδ hu hp hsub htotal hop hc (hcov.size.trans hcap) hcov.sub hloc hhi hpow
    refine ⟨w, hw, hw', fun _ h' ↦ hwc (.inl <| .inl <| .inl h'),
      fun _ h' ↦ hwc (.inl <| .inl <| .inr h'), hclosed, hblocks, ?_, ?_⟩
    · exact ⟨x, hwc (.inl <| .inr <| mem_singleton x), hE⟩
    · exact ⟨t, fun _ h' ↦ hwc (.inr h'), ht', hextra⟩
  obtain ⟨c, hc'⟩ := exists_chain hu.le (hd.trans hcap) P step
  obtain ⟨a⟩ : Nonempty κ.ord.ToType := Ordinal.nonempty_toType_iff.mpr hκ.ord_pos.ne'
  have hm (i) := (hc' i).2.2.1
  have hP (i) : P (before c i) (c i) := (hc' i).2.2.2
  exact ⟨c, iUnion_subset fun i ↦ (hc' i).1, (hP a).1.trans (subset_iUnion c a),
    ClosedUnder.iUnion hκ hω (fun i ↦ (hP i).2.1) hm,
    hcov.cuts hκ hb hd (fun i ↦ (hc' i).1) hm,
    blockBounds_cuts fun i ↦ (hP i).2.2.1,
    escape_of_before hκ fun i ↦ (hP i).2.2.2.1,
    fun i ↦ (hP i).2.2.2.2⟩

end TopologyByExample.Forcing.Thinning
