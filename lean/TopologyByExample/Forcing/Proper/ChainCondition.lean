/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Generic conditions of ccc posets

Every condition of a ccc poset is generic for every countable elementary submodel which contains the
poset.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Every condition of a ccc poset is generic for every countable elementary submodel which contains
the poset. -/
theorem HasCCC.isNGenericIn {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {θ N q : ZFSet.{u}} (hccc : HasCCC V Q) (hm : PPointLimit.Model V θ N) (hP : Q.P ∈ N)
    (hle : Q.le ∈ N) (hq : q ∈ Q.P) : IsNGenericIn V Q N q := by
  refine ⟨hq, fun D hDN hDs hD r hr ↦ ?_⟩
  obtain ⟨A, hAN, hA, hAD⟩ :=
    elemSubmodel_exists_maxAntichain_in hm.mem hm.regular hm.elem.2.2 Q hP hle hDN hDs hD
  obtain ⟨a, ha, hc⟩ := hA.2 r hr.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD ha,
    hm.countable_subset hAN (hccc A (hm.trans hAN) hA.1) ha⟩, hc⟩

end TopologyByExample.Forcing
