/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Separable
public import TopologyByExample.Forcing.Tracked.Witness

/-!
# The clopen witness from terminal paths

Each nonempty fibre is available arbitrarily close to the corresponding omitted
point. The zero-set property for countable sets extends to all subsets of the
terminal paths by hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {T : Space.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The compactification and tightness along fibres give the clopen basis witness. -/
theorem noncompactIn_of_close (h : T.Good V) (hc : T.Close V) : NoncompactIn V := by
  obtain ⟨p, hp⟩ := h.nonempty
  have hpk : p ∈ T.K ∧ p ∉ T.X := ZFSet.mem_sdiff.mp (h.rem ▸ hp)
  refine ⟨_, h.k_mem, _, h.x_mem, _, h.b_mem, h.x_sub, ⟨h.cover, h.refine, ?_⟩,
    ⟨p, hpk.1, ?_, ?_⟩, h.cluster, ?_⟩
  · intro b hb x hx he
    have hn : ¬T.Adh b x := fun ha ↦ he ((h.clopen b hb).1.2 x hx ha)
    unfold Space.Adh at hn
    push Not at hn
    obtain ⟨c, hcb, hxc, h⟩ := hn
    exact ⟨c, hcb, hxc, fun y hy hyb ↦ h y hyb hy⟩
  · intro b hb hpb
    obtain ⟨a, ha, he⟩ := h.small p hp b hb hpb
    obtain ⟨x, hx, hat⟩ := h.at_nonempty p hp a ha
    exact ⟨x, hx, he x hx hat⟩
  · intro x hx
    exact h.separate p hpk.1 x (h.x_sub hx) (fun e ↦ hpk.2 (e ▸ hx))
  · intro D hD hd
    obtain ⟨d, hm, hs, hdc, hden⟩ := Space.hs_of_close h hc D hD hd
    obtain ⟨C, hC, hcb, hcc, he⟩ := h.zero d hm (fun _ hx ↦ hd (hs hx)) hdc
    refine ⟨C, hC, hcb, hcc, fun x hx ↦ ?_⟩
    have ha : T.Adh D x ↔ T.Adh d x :=
      ⟨fun h ↦ h.of_dense hden, fun h ↦ h.mono hs⟩
    exact ha.not.trans (he x (h.x_sub hx))

end TopologyByExample.Forcing.Tracked
