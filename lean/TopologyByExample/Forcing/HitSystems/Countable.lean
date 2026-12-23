/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.HitSystems.Late
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Countable posets keep systems with hits

Let `p` force a family to be unbounded. For each condition `q` below `p` the members which
extensions of `q` put into the family are unbounded, so that all points from some index on are
limits of them. One index serves for all conditions, since the poset is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel

variable {w : ℕ∞} {M : CTM.{u}} {T : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Preservation.** Countable posets keep systems with hits. -/
theorem isHitIn_of_countable (hT : T ∈ M.carrier) (hf : IsHitIn w M.carrier T)
    (hc : IsCountableIn M.carrier P.P) (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    IsHitIn w (M.extend P hG).carrier T := by
  refine isHitIn_extend hG h1 hT fun A hA hAs hAm D hD p hp hl ↦ ?_
  have hW := aleph1In_mem (M := M.carrier)
  have hWo := isOrdinal_aleph1In (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := P.P_mem
  have hle := P.le_mem
  have hDM := hD.mem
  have hn := definable_near hT
  let I := ZFSet.sep (fun q ↦ ZFSet.pair q p ∈ P.le) P.P
  have hpM := trans hP hp
  have hI : I ∈ M.carrier := sep_mem_of_definable (by zfdef) hP
  let R (q β : ZFSet.{u}) := ∀ a ∈ aleph1In M.carrier, β ∈ a → ∀ n ∈ ZFSet.omega.{u},
    ∃ F ∈ A, Near T a n F ∧ ∃ s ∈ P.P, ZFSet.pair s q ∈ P.le ∧ ZFSet.pair s F ∈ D
  obtain ⟨β, hβ, h⟩ := exists_countable_bound (N := M.carrier) hI
    (isCountableIn_of_subset hI hP ZFSet.sep_subset hc) (R := R) (by zfdef [hn]) fun q hq ↦ by
      obtain ⟨hq, hqp⟩ := ZFSet.mem_sep.mp hq
      have hqM := trans hP hq
      let Y := ZFSet.sep (fun F ↦ ∃ s ∈ P.P, ZFSet.pair s q ∈ P.le ∧ ZFSet.pair s F ∈ D) A
      have hY : Y ∈ M.carrier := sep_mem_of_definable (by zfdef) hA
      obtain ⟨β, hβ, h⟩ := hf Y hY (fun F hF ↦ hAs (ZFSet.sep_subset hF))
        (hAm.mono ZFSet.sep_subset) fun c hc ↦ by
          obtain ⟨s, hs, hsq, F, hF, hcF, h⟩ := hl q hq hqp c hc
          exact ⟨F, ZFSet.mem_sep.mpr ⟨hF, s, hs, hsq, h⟩, hcF⟩
      refine ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
      obtain ⟨F, hF, hFa⟩ := h a ha hβa n hn
      obtain ⟨hF, hs⟩ := ZFSet.mem_sep.mp hF
      exact ⟨F, hF, hFa, hs⟩
  refine ⟨p, .refl hp, β, hβ, fun a ha hβa n hn r hr hrp ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := h r (ZFSet.mem_sep.mpr ⟨hr, hrp⟩)
  obtain ⟨F, hF, hFa, s, hs, hsr, hsF⟩ := h a ha
    ((hWo.mem ha).isTransitive.mem_trans hγ hβa) n hn
  exact ⟨s, hs, hsr, F, hF, hFa, hsF⟩

end TopologyByExample.Forcing.SubOstaszewski
