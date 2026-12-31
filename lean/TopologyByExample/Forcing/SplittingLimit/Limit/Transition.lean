/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Limit.Prefix
public import TopologyByExample.Forcing.SplittingLimit.Limit.Allowed

/-!
# Arranging a single test at a limit stage

An allowed extension from the submodel can be used before performing the ordinary
transition. Conversely, by agreement with the prefix, if the final trace ever meets
a downward closed test then the test was available.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.AtLimit

open TransitiveModel CSIter FarRelationRows PPointLimit NoNewReals SplittingLimit.Frame

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {o H J θ₀ θ K X n a b p g f gl x y v w c r u t m D N C : ZFSet.{u}}
  (h : AtLimit S o H J θ₀ θ K X n a) {G : Set ZFSet.{u}}
  {hc : c ∈ κ} {W : Set ZFSet.{u}} [TransitiveModel W]

include h

theorem reflected (hx : GoodWith S K n a c p g (goodTraces M.carrier H J K))
    (hG : IsGeneric (before S hc) G) (hs : ∀ t ∈ g, t ∈ G)
    (hF : GenFor (before S hc) K G) (hB : Base (before S hc) C θ₀ K)
    (hN : Model (M.extend _ hG).carrier θ₀ (genericSubmodel (before S hc) K G))
    (he : allowed S h.stage c p G ∈ genericSubmodel (before S hc) K G)
    (hD : D ∈ genericSubmodel (before S hc) K G) (hh : ∃ t ∈ allowed S h.stage c p G, t ∈ D) :
    ∃ r ∈ K, (csIterPoset M S h.stage).Le r p ∧ restrict r c ∈ g ∧ r ∈ D := by
  obtain ⟨s, hsk, hse, hsd⟩ := hN.witness he (.mem 0 1) [D] (by simp [hD])
    (fun _ _ ↦ Iff.rfl) hh
  obtain ⟨hle, hsg⟩ := mem_allowed.mp hse
  have hsK := hB.ground hG hF hsk h.ctx.base.P_mem ((mem_stage h.stage).mp hle.mem_left).1
  have hk := h.ctx.base
  have hc' := ZFSet.mem_insert_of_mem κ hc
  obtain ⟨⟨hcK, -, -, -, -, hf, -⟩, _⟩ := hx
  refine ⟨s, hsK, hle, hf.mem_of hk.model hk.P_mem hk.le_mem hcK
    (hk.model.restrict_mem hsK hcK) dom_restrict_subset ?_, hsd⟩
  intro t ht
  obtain ⟨q, hq, hqt, hqs⟩ := hG.directed (hs _ ht) hsg
  have hd := ((mem_stage hc').mp (hG.subset hq)).2
  exact ⟨q, hd, (le_stage hc' hd (hf.sub t ht).2.2).mp hqt,
    (le_stage hc' hd dom_restrict_subset).mp hqs⟩

theorem transition {l : Extension M.carrier W}
    (hv : Schedule M.carrier K v) (hstart : GoodWith S K n a b u f (goodTraces M.carrier H J K))
    (hx : GoodWith S K n a c p g (goodTraces M.carrier H J K)) (hm : m ∈ ZFSet.omega)
    (hs : ∀ t ∈ g, t ∈ G) (hD : Test (l.oldPoset (csIterPoset M S h.stage)) N D)
    (href : (∃ t ∈ allowed S h.stage c p G, t ∈ D) →
      ∃ r ∈ K, (csIterPoset M S h.stage).Le r p ∧ restrict r c ∈ g ∧ r ∈ D) :
    ∃ y ∈ (h.search hv hstart).states, (h.search hv hstart).next m (state c p g) y ∧
      ∀ F, (h.search hv hstart).Run F → ∀ i ∈ ZFSet.omega, apply F i = y →
        ∃ gl, Search.Generates (csIterPoset M S h.stage) K move F gl ∧
          Trace (csIterPoset M S h.stage) K gl ∧
          (single (l.oldPoset (P S h.stage)) (allowed S h.stage c p G)).Decided D gl := by
  obtain ⟨hcK, hca, hpk, hp, hpa, hf, ht, hpg, hq⟩ := hx.1
  obtain ⟨r, hrK, hrp, hrg, hd⟩ : ∃ r ∈ K, (csIterPoset M S h.stage).Le r p ∧
      restrict r c ∈ g ∧ ((∃ t ∈ allowed S h.stage c p G, t ∈ D) → r ∈ D) := by
    by_cases hh : ∃ t ∈ allowed S h.stage c p G, t ∈ D
    · obtain ⟨r, h₁, h₂, h₃, h₄⟩ := href hh
      exact ⟨r, h₁, h₂, h₃, fun _ ↦ h₄⟩
    exact ⟨p, hpk, .refl ((mem_stage h.stage).mpr ⟨hp, hpa⟩), hpg, fun h ↦ (hh h).elim⟩
  obtain ⟨hr, hra⟩ := (mem_stage h.stage).mp hrp.mem_left
  have hx' : GoodWith S K n a c r g (goodTraces M.carrier H J K) :=
    ⟨⟨hcK, hca, hrK, hr, hra, hf, ht, hrg, hq⟩, hx.2⟩
  obtain ⟨c', p', g', hy, hcc, hpr, hu, hw, hw'⟩ := h.ctx.exists_succ h.stage h.limit
    h.steps hx' (apply_mem_codomain hv.func hm)
  have hpr' := (le_stage h.stage hy.1.2.2.2.2.1 hra).mpr hpr
  have hnext : NextState S n a (apply v m) (state c p g) (state c' p' g') :=
    ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, hcc,
      hpr.trans ((le_stage h.stage hra hpa).mp hrp), hu, hw, hw'⟩
  have hy' := (h.ctx.mem_statesWith h.stage).mpr hy
  have hlink := h.linked_step ((h.ctx.mem_statesWith h.stage).mpr hx) hy' hnext (linked_self hf)
  refine ⟨_, hy', hnext, fun F hF i hi he ↦ ?_⟩
  obtain ⟨gl, hgl, htr⟩ := trace hF
  have hsub : allowed S h.stage c p G ⊆ (l.oldPoset (csIterPoset M S h.stage)).P := allowed_sub
  refine ⟨gl, hgl, htr, (single_available hsub).trans ?_⟩
  have hm : move (apply F i) = p' := by rw [he, move, fst_pair, snd_pair]
  constructor
  · intro hh
    exact ⟨_, (hgl _).mpr ⟨hrK, i, hi, hm ▸ hpr'⟩, hd hh⟩
  rintro ⟨s, hsg, hsd⟩
  obtain ⟨q, _, hqs, hqp, hqg⟩ := later hF (he ▸ hlink) hi hgl hsg
  rw [hm] at hqp
  exact ⟨q, mem_allowed.mpr ⟨hqp.trans (hpr'.trans hrp), hs _ hqg⟩, hD.down _ hsd _ hqs⟩

end TopologyByExample.Forcing.SplittingLimit.AtLimit
