/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Programme
public import TopologyByExample.Forcing.Orbit.Order
public import TopologyByExample.Forcing.OrbitDow.Preparation

/-!
# Equivariance of neighbourhood orders

Translating a generic filter leaves the earlier rows unchanged. The
only tests defining a row examine shift-invariant labels at nonzero
block stages. The requested set of centres is also fixed, so shifting
both labels preserves comparisons in each neighbourhood order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitDow.Prepared

open TransitiveModel Orbit DowCompacta

variable {M : CTM.{u}} {p : Orbit.Plan M} {q : DowCompacta.Layout M.carrier}
  {B : Book M} {α x t g : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W

variable (s : Prepared p q) {hα : α ∈ aleph2In M.carrier}
  (a : Action (B.poset (B.index_lt hα)) (aleph1In M.carrier) p.A)

include s a

private theorem tested_forward (hx : x ∈ α) (hb : x ∈ q.block)
    (hg : g ∈ Γ) (hG : IsGeneric (B.poset (B.index_lt hα)) G)
    (ht : Tested W q.v (genericSet (B.poset (B.index_lt hα)) G) x t) :
    Tested W q.v (genericSet (B.poset (B.index_lt hα))
      (move (B.poset (B.index_lt hα)) p.A g G)) x t := by
  obtain ⟨i, hi, ⟨u, hu, hu'⟩, he⟩ := ht
  have h := (mem_genericSet hG.subset).mp hu
  have hm := Book.domain_mono B.index_top (B.index_lt hα)
    (B.index_subset (B.index_lt hα)) (hG.subset h)
  have hd : x ∈ dom u := mem_dom.mpr ⟨_, hu'⟩
  have hd' : x ∈ dom (apply (apply p.A g) u) := by rwa [p.table.support hg hm]
  have hh := pair_apply_mem ((mem_fsDomain aleph2In_mem).mp (p.table.point hg hm)).2.2.1 hd'
  rw [p.table.value hg hm hd, apply_eq_of_mem ((mem_fsDomain aleph2In_mem).mp hm).2.2.1 hu'] at hh
  refine ⟨_, apply_mem_codomain (p.layout.func hg x) hi,
    ⟨_, (mem_genericSet (a.generic hg hG).subset).mpr ((a.back hg (hG.subset h)).mpr h), hh⟩, ?_⟩
  have hn : x ≠ ∅ := fun e ↦ q.disjoint _ hb (e.symm ▸ s.zero)
  rw [labels_later hn (Plan.plain s.plain _), s.stable x
    (isOrdinal_aleph2In.isTransitive _ hα hx) _ (off_mem hg _) _ hi]
  exact he

private theorem square_eq (hg : g ∈ Γ) (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
    square W q.v q.block (genericSet (B.poset (B.index_lt hα))
      (move (B.poset (B.index_lt hα)) p.A g G)) α =
    square W q.v q.block (genericSet (B.poset (B.index_lt hα)) G) α := by
  ext z
  rw [square, square, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  refine exists_congr fun x ↦ and_congr_right fun hx ↦ exists_congr fun t ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  unfold Entry
  refine or_congr Iff.rfl (and_congr_right fun _ ↦ and_congr_right fun hb ↦ not_congr
    ⟨fun h ↦ ?_, s.tested_forward (hα := hα) a hx hb hg hG⟩)
  have he := s.tested_forward (hα := hα) a hx hb hg (a.generic hg hG) h
  rwa [a.move_mul hg hg, add_self, a.move_empty hG] at he

theorem equivariant (hn : α ≠ ∅) (hd : α ∉ q.free) (h : Follows q B α hα) :
    Equivariant B p.π p.e p.C p.Y p.A hα := by
  intro G hG g hg i hi k hk hik
  let P := B.poset (B.index_lt hα)
  let H := move P p.A g G
  have hH := a.generic hg hG
  have he : B.listed (B.index_lt hα) (apply q.raw α) H =
      B.listed (B.index_lt hα) (apply q.raw α) G :=
    s.same _ hα (genericSet P H) ((mem_genericSet hH.subset).mpr hH.one_mem)
      (genericSet P G) ((mem_genericSet hG.subset).mpr hG.one_mem)
  have ht := h hd H hH
  have hu := h hd G hG
  simp only [a.extension_eq hg hG] at ht
  rw [he] at ht
  unfold DowCompacta.Rule at ht hu
  rw [s.square_eq (hα := hα) a hg hG] at ht
  have hl (j) (hj : j ∈ W) :
      apply (apply q.v α) (apply (labels M.carrier p.π p.e p.C p.Y α g) j) =
        apply (apply q.v α) j := by
    rw [labels_later hn (Plan.plain s.plain _), s.stable _ hα _ (off_mem hg _) _ hj]
  have hi' := apply_mem_codomain (p.layout.func hg α) hi
  have hk' := apply_mem_codomain (p.layout.func hg α) hk
  by_cases hb : α ∈ q.block
  · refine ((ht.1 hb) _ hi' _ hk').mpr ?_
    simp only [Decodes, hl i hi, hl k hk]
    exact ((hu.1 hb) i hi k hk).mp hik
  refine ((ht.2 hb) _ hi' _ hk').mpr ?_
  simp only [Decodes, hl i hi, hl k hk]
  exact ((hu.2 hb) i hi k hk).mp hik

end TopologyByExample.Forcing.OrbitDow.Prepared
