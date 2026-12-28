/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Transport
public import TopologyByExample.Forcing.HechlerSplitting.Joint
import TopologyByExample.Forcing.FilledTowers.Orbit.Forest.Common
import TopologyByExample.Forcing.FilledTowers.Orbit.Fresh

/-!
# Matching through a common condition

For a normal condition the usual tower and Hechler matchings allow the
same prescription on both sides. At the coding stages, the fresh flag
ensures that a constraint and its translate can be imposed together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

namespace Follows

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {g j k r : ZFSet.{u}}
  (h : Follows c B) (hr : r ∈ fsDomain M.carrier (aleph2In M.carrier)) (hn : Normal c.D r)
include h hr hn

private theorem start (hg' : g ∈ c.C) (ho : Only (aleph1In M.carrier) j g ∅)
    (hu : ∀ β ∈ dom r, β ∉ changes (aleph1In M.carrier) c.L.stage g)
    (hk : k ∈ ZFSet.omega) (ht : ZFSet.pair j k ∈ g)
    (hf : ∀ β ∈ dom r, Fresh (ZFSet.pair j k) (pos c.E (apply r β)) ∧
      Fresh (ZFSet.pair j k) (neg c.E (apply r β))) :
    B.CommonStart (c.Pair B g) (aleph2In M.carrier) r := by
  intro β _ hβ G H hg hh hp p hm e hd hpg hph
  have hi := B.index_lt hβ
  have hβr : β ∈ dom r := by
    rw [e, dom_restrict] at hd
    exact (ZFSet.mem_inter.mp hd).1
  have hv := (dom_apply (B.index_succ hβ) hm hd).1
  by_cases hq : c.Coding (aleph1In M.carrier) β
  · have hf' := hf β hβr
    have hv' : apply p β = apply r β := by
      rw [e, apply_restrict (Tower.cond_spec B.index_top hr).1 hβr (ZFSet.mem_insert _ _)]
    rw [← hv'] at hf'
    obtain ⟨R, -, X, -, hr, hw⟩ := h.coding _ hβ hq G hg
    obtain ⟨S, -, Z, -, hs, hw'⟩ := h.coding _ hβ hq H hh
    have ⟨he, hx⟩ := h.tables hi hg hh hp (h.carries β) hg' hq.2.1 hr hs
    rw [Config.Pair, ite_eq_left hq]
    by_cases hsp : c.Special β
    · exact (hw.special hsp).start h.table hg' (hw'.special hsp)
        (h.recover (h.carries β _ hg') hi hg hh hp hg').1 h.layout.stage.1 he ho ht hv hf'.2
    exact (hw.separate hsp).start h.table hg' (hw'.separate hsp)
      (h.table.shift_zeroth hg' he) hx ho hk ht hv hf'.1 hf'.2
  obtain ⟨he, hr'⟩ := h.recover (h.carries β _ hg') hi hg hh hp hg'
  rw [Config.Pair, ite_eq_right hq]
  unfold WithHechler.Pair
  split_ifs with hT hO
  · obtain ⟨n, L, hn⟩ := hn
    have hnp := normal_restrict B.index_top h.ok hn hr (B.index_succ hβ)
    rw [← e] at hnp
    exact hr'.start h.ok hT h.tower hg hh hm hnp hd hpg hph h.full
  · exact ⟨_, _, (rel_isPre hβ (h.good hβ) hg).refl _ hv, (rel_isPre hβ (h.good hβ) hh).refl _ hv,
      Coin.Match.refl (hu β hβr) _⟩
  exact (h.lateOrder β hβ hT hO (fun e ↦ hq ⟨hT, hO, e⟩)).start h.list hβ hg hh he hv

/-- Change all but finitely many bits of one block through a normal condition. -/
theorem couple (hj : j ∈ aleph1In M.carrier) :
    ∃ g ∈ c.C, Only (aleph1In M.carrier) j g ∅ ∧
    ∃ G H, IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) H ∧
      r ∈ G ∧ r ∈ H ∧ c.Paired B g (aleph2In M.carrier) G H ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ n ∈ ZFSet.omega,
        apply c.L.stage (ZFSet.pair j n) ∉ D → Toggle g j n := by
  have hr' := Tower.cond_spec B.index_top hr
  obtain ⟨g, hg, ho, hu, ⟨k, hk, ht, hf⟩, hd⟩ := h.table.exists_change h.layout hj hr'.2.1
    (fun β hβ ↦ (hr'.2.2.2 β hβ).1)
  obtain ⟨G, H, hG, hH, h₁, h₂, hp⟩ :=
    (h.carries _ _ hg).both B.index_top (fun _ hβ ↦ h.good hβ) hr (h.start hr hn hg ho hu hk ht hf)
  exact ⟨_, hg, ho, G, H, hG, hH, h₁, h₂, hp, hd⟩

end Follows

end TopologyByExample.Forcing.MixedTower.Orbit
