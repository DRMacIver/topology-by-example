/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.LocalBases
public import TopologyByExample.Forcing.Internal.ClosedParts
import TopologyByExample.Forcing.Model.Expressions

/-!
# Detecting disjoint expansions in a small closed subspace

Choose one point in every nonempty intersection of two basic neighbourhoods
at points of the distinguished set. Close up these points together with the
distinguished set. Disjointness of traces on this subspace then detects
disjointness of the original basic neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}

theorem LocalBases.meeting_points (b : LocalBases S) (D : S.Part) (hs : Small M D.val) :
    ∃ W : S.Part, Small M W.val ∧ ∀ U ∈ b.over D.val, ∀ V ∈ b.over D.val,
      (∃ x ∈ U, x ∈ V) → ∃ x ∈ W.val, x ∈ U ∧ x ∈ V := by
  have hm := b.over_mem D.mem
  have hb := b.small_over D.mem D.subset hs
  obtain ⟨W, hw, hsw, h⟩ := (hb.prod hb hm hm).witnesses (prod_mem hm hm) S.carrier_mem
    (P := fun p x ↦ x ∈ pairLeft p ∧ x ∈ pairRight p) (by zfdef)
  refine ⟨S.part hw, hsw, ?_⟩
  rintro U hu V hv ⟨x, hx, hxv⟩
  have he := h (ZFSet.pair U V) (ZFSet.pair_mem_prod.mpr ⟨hu, hv⟩)
  rw [pairLeft_pair, pairRight_pair] at he
  exact he ⟨x, S.topology.subset (b.over_subset D.subset hu) hx, hx, hxv⟩

theorem LocalBases.lift_expansion (b : LocalBases S) {D W Y : S.Part}
    (hw : W ⊆ Y)
    (hits : ∀ U ∈ b.over D.val, ∀ V ∈ b.over D.val,
      (∃ x ∈ U, x ∈ V) → ∃ x ∈ W.val, x ∈ U ∧ x ∈ V)
    (h : DisjointExpansion M Y.val Y.traces D.val) :
    DisjointExpansion M S.carrier S.opens D.val := by
  obtain ⟨f, hf, hn, he⟩ := h
  have hm := ((mem_funsIn D.mem (powersetIn_mem Y.mem)).mp hf).1
  have pick : ∀ x ∈ D.val, ∃ U ∈ S.opens, U ∈ apply b.bases.graph x ∧
      ∀ y ∈ U, y ∈ Y.val → y ∈ apply f x := by
    intro x hx
    obtain ⟨V, hv, hv'⟩ := Y.mem_traces.mp (hn x hx).1
    have hxv := (hn x hx).2
    rw [hv'] at hxv
    obtain ⟨U, hu, hs⟩ := b.refines _ (D.subset hx) V hv (ZFSet.mem_inter.mp hxv).1
    exact ⟨U, b.open_mem (D.subset hx) hu, hu, fun _ hy hy' ↦
      hv'.symm ▸ ZFSet.mem_inter.mpr ⟨hs hy, hy'⟩⟩
  obtain ⟨g, hg⟩ := Map.select D.mem S.opens_mem pick (by in_model [b.bases.mem])
  have hs : S.opens ⊆ powersetIn M S.carrier := fun _ hu ↦
    (mem_powersetIn S.carrier_mem).mpr ⟨trans S.opens_mem hu, S.topology.subset hu⟩
  refine ⟨g.graph, (mem_funsIn D.mem (powersetIn_mem S.carrier_mem)).mpr
    ⟨g.mem, isFunc_mono_right g.func hs⟩, fun x hx ↦
      ⟨g.maps hx, b.contains _ (D.subset hx) _ (hg x hx).1⟩, ?_⟩
  intro x hx y hy hxy z hzx hzy
  have hb {x} (hx : x ∈ D.val) : apply g.graph x ∈ b.over D.val :=
    (b.mem_over D.subset).mpr ⟨x, hx, (hg x hx).1⟩
  obtain ⟨w, hww, hxw, hyw⟩ := hits _ (hb hx) _ (hb hy) ⟨z, hzx, hzy⟩
  exact he _ hx _ hy hxy w ((hg x hx).2 _ hxw (hw hww)) ((hg y hy).2 _ hyw (hw hww))

/-- All obstructions to a disjoint expansion of this set are already
visible in one closed subspace of size at most the continuum. -/
theorem FirstCountable.detect_expansion (h : FirstCountable M S.carrier S.opens)
    (hh : Hausdorff S.carrier S.opens) (D : S.Part) (hs : Small M D.val) :
    ∃ Y : S.Part, D ⊆ Y ∧ Y.IsClosed ∧ Small M Y.val ∧
      (DisjointExpansion M Y.val Y.traces D.val →
        DisjointExpansion M S.carrier S.opens D.val) := by
  obtain ⟨b⟩ := h.bases (S := S)
  obtain ⟨W, hw, he⟩ := b.meeting_points D hs
  let A := D ∪ W
  have ha : Small M A.val := hs.union hw D.mem W.mem
  have hd : D ⊆ A.closure := fun _ hx ↦ A.subset_closure (ZFSet.mem_union.mpr (.inl hx))
  have hw' : W ⊆ A.closure := fun _ hx ↦ A.subset_closure (ZFSet.mem_union.mpr (.inr hx))
  exact ⟨A.closure, hd, A.isClosed_closure, ha.closure hh h, b.lift_expansion hw' he⟩

end TopologyByExample.Forcing.Internal
