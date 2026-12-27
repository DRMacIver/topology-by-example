/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Minimal
public import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.Monoid

/-!
# The local test from hereditary local minimality

On a subgroup disjoint from a sufficiently small closed normal subgroup,
the quotient map preserves a prescribed neighbourhood. Once it embeds
the subgroup, its kernel is disjoint from the closure as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

variable [T2Space G]

/-- A homomorphism embedding a subgroup cannot kill a nonidentity point
in its closure. -/
theorem closure_kernel {B : Type} [Group B] [TopologicalSpace B]
    (D : Subgroup G) (q : G →* B) (hq : Continuous q) (he : IsEmbedding (q.comp D.subtype))
    {x : G} (hx : q x = 1) (hd : x ∈ D.topologicalClosure) : x = 1 := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hxU, h₁, hdis⟩ := t2_separation hn
  have hw : D.subtype ⁻¹' V ∈ 𝓝 (1 : D) :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds (hv.mem_nhds h₁)
  rw [he.isInducing.nhds_eq_comap, map_one] at hw
  obtain ⟨W, hW, hs⟩ := mem_comap.mp hw
  have ha : q ⁻¹' W ∈ 𝓝 x := hq.continuousAt.preimage_mem_nhds (by rwa [hx])
  obtain ⟨y, ⟨hy, hy'⟩, hDy⟩ := (mem_closure_iff_nhds.mp
    (show x ∈ closure (D : Set G) from hd)) _ (inter_mem (hu.mem_nhds hxU) ha)
  exact disjoint_left.mp hdis hy (hs (show (⟨y, hDy⟩ : D) ∈ (q.comp D.subtype) ⁻¹' W from hy'))

/-- Local minimality of subgroups gives a neighbourhood test on closed
normal subgroups. -/
theorem local_of_rigid (h : ∀ D : Subgroup G, Rigid D) : LocalTest G := by
  intro D
  obtain ⟨V, hv, hm⟩ := h D
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype (D : Set G) 1 V).mp hv
  obtain ⟨U, hu, h₁, hmul⟩ := exists_open_nhds_one_split (show W ∈ 𝓝 (1 : G) from hw)
  refine ⟨U, hu.mem_nhds h₁, fun N hn hc hN hd x hx ↦ ?_⟩
  let q := QuotientGroup.mk' N
  let f := q.comp D.subtype
  have hq : Continuous q := QuotientGroup.continuous_mk
  have hi : Injective f := by
    apply f.ker_eq_bot_iff.mp
    refine bot_unique fun y hy ↦ Subgroup.mem_bot.mpr (Subtype.ext ?_)
    exact hd y ((QuotientGroup.eq_one_iff _).mp hy) y.property
  have he : IsEmbedding f := by
    apply hm f (hq.comp continuous_subtypeVal) hi
    have ho : IsOpenMap q := QuotientGroup.isOpenMap_coe
    refine ⟨q '' U, ?_, fun y hy ↦ hs ?_⟩
    · simpa using ho.image_mem_nhds (hu.mem_nhds h₁)
    obtain ⟨a, ha, he⟩ := hy
    have hb : a⁻¹ * (y : G) ∈ N := QuotientGroup.eq.mp he
    simpa using hmul a ha _ (hN hb)
  exact closure_kernel D q hq he ((QuotientGroup.eq_one_iff _).mpr hx)

omit [IsTopologicalGroup G] [T2Space G] in
/-- The test holds in every embedded group if all ambient subgroups are
locally minimal. -/
theorem all_of_rigid (h : ∀ D : Subgroup G, Rigid D) : AllTest G := by
  intro A _ _ _ _ e he
  apply local_of_rigid
  intro D
  let i := D.equivMapOfInjective e he.injective
  refine (h _).of_equiv i (IsEmbedding.subtypeVal.of_comp_iff.mp ?_)
  exact he.comp IsEmbedding.subtypeVal

end TopologyByExample.HereditaryNss
