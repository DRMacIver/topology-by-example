/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineLocal
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.ArcPathTools
import Mathlib.Tactic.TypeStar

/-!
# Injective paths along attached lines

To connect points on distinct lines, use the two segments to their
origins and an injective path along the zero section.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

private theorem injective_line (x : X) {I : Set ℝ} (hc : Convex ℝ I) :
    InjectivelyPathConnectedSpace (line x '' I) := by
  let : InjectivelyPathConnectedSpace I := injectivelyPathConnectedSpace_of_convex hc
  exact injectivelyPathConnectedSpace_image (continuous_line x)
    (fun _ _ h ↦ congrArg height h) I

private theorem injective_over {A : Set X} {V : Set (AttachedLines X)}
    (hA : InjectivelyPathConnectedSpace A) (hz : zeroSection ⁻¹' V = A)
    (hb : ∀ p ∈ V, p.base ∈ A) (hc : ∀ x, Convex ℝ (line x ⁻¹' V)) :
    InjectivelyPathConnectedSpace V := by
  let d : V → A := fun p ↦ ⟨p.val.base, hb _ p.property⟩
  let e : A → V := fun a ↦ ⟨zeroSection a.val, show a.val ∈ zeroSection ⁻¹' V by
    rw [hz]; exact a.property⟩
  have he : Continuous e := (continuous_zeroSection.comp continuous_subtypeVal).subtype_mk _
  apply injectivelyPathConnectedSpace_of_section d e he (fun _ ↦ rfl)
  rintro ⟨⟨x, s⟩, hs⟩ ⟨⟨y, t⟩, ht⟩ hxy hst
  have h : x = y := congrArg Subtype.val hxy
  subst y
  have hne : s ≠ t := fun h ↦ hst (Subtype.ext (congrArg (line x) h))
  let p := Path.segment s t
  have hp (u : unitInterval) : line x (p u) ∈ V :=
    (hc x).segment_subset hs ht (by rw [← Path.range_segment]; exact mem_range_self u)
  let q : Path (⟨line x s, hs⟩ : V) ⟨line x t, ht⟩ :=
    { toFun := fun u ↦ ⟨line x (p u), hp u⟩
      continuous_toFun := ((continuous_line x).comp p.continuous).subtype_mk _
      source' := Subtype.ext (congrArg (line x) p.source)
      target' := Subtype.ext (congrArg (line x) p.target) }
  exact ⟨q, fun _ _ h ↦ Path.segment_injective_of_ne hne
    (congrArg (fun w : V ↦ w.val.height) h), fun _ ↦ rfl⟩

/-- Attaching a line at each point preserves local injective path connectedness. -/
theorem locallyInjective [LocallyInjectivelyPathConnectedSpace X] :
    LocallyInjectivelyPathConnectedSpace (AttachedLines X) := by
  refine ⟨fun ⟨x, t⟩ U hU hx ↦ ?_⟩
  by_cases ht : t = 0
  · subst t
    obtain ⟨A, ha, hxA, hs, hc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x
      (zeroSection ⁻¹' U) (hU.preimage continuous_zeroSection) hx
    obtain ⟨V, hv, hsub, hz, hb, hi⟩ := basic_of_zero ha hU hs
    exact ⟨V, hv, show x ∈ zeroSection ⁻¹' V from hz.symm ▸ hxA,
      hsub, injective_over hc hz hb hi⟩
  obtain ⟨I, hi, -, hc, hv, hs⟩ := basic_of_nonzero (x := x) ht hU hx
  exact ⟨line x '' I, hv, mem_image_of_mem _ hi, hs, injective_line x hc⟩

/-- In particular, lines attached to the cofinite real line have an open
neighbourhood basis of injectively path connected sets. -/
theorem locallyInjectiveCofinite :
    LocallyInjectivelyPathConnectedSpace (AttachedLines (_root_.CofiniteTopology ℝ)) := by
  let := ArcExampleCoverage.cofinite_local Cardinal.mk_real.ge
  exact locallyInjective

end TopologyByExample.AttachedLines
