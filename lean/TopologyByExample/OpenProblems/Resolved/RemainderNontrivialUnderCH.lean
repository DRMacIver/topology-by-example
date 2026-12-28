/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.Theorems.RemainderSingleFixedPoint

/-!
# Under CH some autohomeomorphism of `ℕ*` is not trivial

A trivial autohomeomorphism is induced by a bijection between cofinite subsets of `ℕ`, and hence by
a self-map of `ℕ`. Under CH there is an autohomeomorphism that no self-map induces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RemainderCH

/-- A trivial autohomeomorphism of `ℕ*` is induced by a self-map of `ℕ`. -/
theorem exists_map_of_isTrivial {h : BetaNatRemainder ≃ₜ BetaNatRemainder}
    (hh : IsTrivialBetaNatAutohomeo h) : ∃ g : ℕ → ℕ, ∀ U, (h U).val = U.val.map g := by
  classical
  obtain ⟨A, B, e, hA, -, he⟩ := hh
  refine ⟨fun n ↦ if hn : n ∈ A then e ⟨n, hn⟩ else 0, fun U ↦ Ultrafilter.ext fun S ↦ ?_⟩
  have hAU : A ∈ U.val := U.property (by simpa using hA)
  rw [he, Ultrafilter.mem_map]
  constructor <;> intro hS <;> filter_upwards [hS, hAU] with n h1 h2
  · obtain ⟨a, ha, rfl⟩ := h1
    simpa using ha
  · exact ⟨⟨n, h2⟩, by simpa [h2] using h1, rfl⟩

/-- An autohomeomorphism of the space of free ultrafilters which is not induced by any self-map of
`ℕ` gives an autohomeomorphism of `ℕ*` which is not trivial. -/
theorem exists_not_isTrivial_of_not_map {h : StoneCechRemainder ≃ₜ StoneCechRemainder}
    (hh : ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h := by
  let r := TbeOp2653.remainderHomeomorph
  refine ⟨(r.trans h).trans r.symm, fun ht ↦ ?_⟩
  obtain ⟨g, hg⟩ := exists_map_of_isTrivial ht
  obtain ⟨u, hu⟩ := hh g
  refine hu ?_
  have := hg (r.symm u)
  simp only [Homeomorph.trans_apply, r.apply_symm_apply] at this
  exact this

/-- Assuming CH, not every autohomeomorphism of `ℕ*` is trivial. -/
theorem exists_not_isTrivial_of_ch (hCH : continuum.{0} = aleph 1) :
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬IsTrivialBetaNatAutohomeo h :=
  let ⟨_, hh⟩ := StoneCechRemainder.exists_homeomorph_not_map_of_ch hCH
  exists_not_isTrivial_of_not_map hh

end TopologyByExample.OpenProblems.Solutions.RemainderCH
