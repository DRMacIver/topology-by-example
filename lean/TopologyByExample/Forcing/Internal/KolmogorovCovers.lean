/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Kolmogorov

/-!
# Compactness tests on the Kolmogorov quotient

Both directions hold in ZF. A family and its image have the same
indices up to a definable bijection of opens, even if no section
of the map on points exists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Space

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (S : Space M)
  {x y U V A B C : ZFSet.{u}}

namespace Kolmogorov

theorem covers (hb : B ⊆ S.opens) :
    Covers (space S).carrier ((openLabels S).image B) ↔ Covers S.carrier B := by
  constructor
  · intro h x hx
    obtain ⟨V, hv, hxv⟩ := h _ (maps S hx)
    obtain ⟨U, hu, rfl⟩ := (openLabels S).mem_image.mp hv
    exact ⟨U, hu, (proj_mem S (hb hu) hx).mp hxv⟩
  · intro h A ha
    obtain ⟨x, hx, rfl⟩ := (mem_carrier S).mp ha
    obtain ⟨U, hu, hxU⟩ := h _ hx
    exact ⟨_, (openLabels S).maps hu, send_mem S hxU⟩

theorem subcover (hb : B ∈ powersetIn M S.opens) :
    (∃ F ∈ finSubsetsIn M ((openLabels S).image B), Covers (space S).carrier F) ↔
      ∃ F ∈ finSubsetsIn M B, Covers S.carrier F := by
  let r := (openLabels S).part hb
  refine r.exists_fin.trans <| exists_congr fun F ↦ and_congr_right fun hf ↦ ?_
  have hs := ((mem_finSubsetsIn r.mem).mp hf).2.1
  exact covers S (fun _ hu ↦ (openLabels S).sub hb (hs hu))

theorem compact : Compact M (space S).carrier (space S).opens ↔
    Compact M S.carrier S.opens := by
  refine (openLabels S).forall_power.trans <| forall₂_congr fun B hb ↦
    imp_congr (covers S ((openLabels S).sub hb)) (subcover S hb)

theorem countablyCompact : CountablyCompact M (space S).carrier (space S).opens ↔
    CountablyCompact M S.carrier S.opens := by
  refine (openLabels S).forall_power.trans <| forall₂_congr fun B hb ↦
    imp_congr ((openLabels S).countable_part hb)
      (imp_congr (covers S ((openLabels S).sub hb)) (subcover S hb))

end Kolmogorov

end TopologyByExample.Forcing.Internal.Space
