/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Theorems.SemimetrizableProperties
import TopologyByExample.Theorems.Separation

/-!
# Asymmetric neighbourhoods of the right copies

A symmetric distance compatible with the topology would split the
right copies into countably many discrete families. Hereditary
Lindelöfness excludes this.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

variable (A : SplitSet) (I : Type) [Nonempty I] [Countable I]

theorem no_semi (hs : Subsingleton I) : ¬Develop.Semi (I → A.Point) := by
  intro _
  have := A.single_perfect I hs
  have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
    (X := I → A.Point)
  let i := Classical.arbitrary I
  let f (y : A.Y) := fun _ : I ↦ twin y true
  let U (p : I → A.Point) := {q : I → A.Point | ∃ y : A.Y, p = f y ∧ coord (q i) y = true}
  have hu : ∀ x ∈ range f, U x ∈ 𝓝 x := by
    rintro _ ⟨y, rfl⟩
    exact mem_of_superset ((open_cut i y true).mem_nhds (twin_self y true))
      fun _ h ↦ ⟨y, rfl, h⟩
  have ha : ∀ x ∈ range f, ∀ y ∈ range f, x ∈ U y → y ∈ U x → x = y := by
    rintro x _ y _ ⟨b, rfl, hx⟩ ⟨a, rfl, hy⟩
    by_contra h
    have hn : a ≠ b := fun e ↦ h (congrArg f e)
    have h₁ := (twin_other hn true).symm.trans hy
    have h₂ := (twin_other hn.symm true).symm.trans hx
    exact lexLt_asymm (lexB_eq_true.mp h₁) (lexB_eq_true.mp h₂)
  have hc := Develop.asymmetric _ U hu ha
  apply A.uncountable
  apply (hc.image (fun p ↦ base (p i))).mono
  exact fun x hx ↦ ⟨f ⟨x, hx⟩, mem_range_self _, rfl⟩

theorem no_symmetric (hs : Subsingleton I) : ¬Develop.Symmetrizable (I → A.Point) := by
  intro _
  have := A.first I
  exact no_semi A I hs SatD.frechet_t2_symmetrizable_semi

end TopologyByExample.MartinPower
