/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepReflect
public import TopologyByExample.Forcing.FreePoints.Traces

/-!
# Exact traces of sets of reals

Suppose the continuum hypothesis holds at the start of the iteration and
fails at the end. For a set `T` of reals in the last model, a closed stage
knows *all* the members of `T` present there. Indeed, to a member `x` of
`T` assign a real appearing later than the stage at which the trace first
knows that `x` belongs to `T`. There is such a real because each stage
has only `ℵ₁` reals. Closure under this assignment suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageReflect

open TransitiveModel MillerReflect ProperIteration FilterLaver.Iteration
open TrivialAutomorphisms OCAZFC PartitionForcing

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- A test for closed stages on which the exact trace of a set of reals
is a set of the stage model. No restriction on the size of the set. -/
theorem exists_exact_trace (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hn : ¬ CHIn (finalModel hG).carrier) {T : ZFSet.{u}} (hT : T ∈ (finalModel hG).carrier) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α →
        ∃ T' ∈ (stage hG hα).carrier, ∀ x, x ⊆ ZFSet.omega →
          (x ∈ T' ↔ x ∈ T ∧ x ∈ (stage hG hα).carrier) := by
  have hw := omega_mem (M := M.carrier)
  have hc := hasInjectionIn_refl hw
  have h2 := ground_subset hG aleph2In_mem
  have ha := appears_def hG hw
  obtain ⟨W, hd, hm, he, hs⟩ := exists_trace hG hAll hCH hw hc hT
  let R (x y : ZFSet.{u}) := x ∈ T → ∀ γ ∈ aleph2In M.carrier,
    Appears S G ZFSet.omega y γ → W x γ
  have hr : Definable2 (finalModel hG).carrier R := by
    unfold R
    zfdef [ha, hd]
  obtain ⟨P, hP, hp⟩ := exists_closureTest hG hAll hCH hw hc hw hc hr fun x _ hx ↦ by
    by_cases h : x ∈ T
    · obtain ⟨β, hb, hβ⟩ := he x h hx
      have hlate : ∃ y ∈ (finalModel hG).carrier, y ⊆ ZFSet.omega ∧
          y ∉ (stage hG hb).carrier := by
        by_contra! h
        apply hn
        have hs := small hG hAll hCH hb hw hc
        have eq : powersetIn (finalModel hG).carrier ZFSet.omega =
            powersetIn (stage hG hb).carrier ZFSet.omega := by
          ext y
          rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
          exact ⟨fun ⟨hy, hys⟩ ↦ ⟨h y hy hys, hys⟩, fun ⟨hy, hys⟩ ↦
            ⟨stage_subset hG hb hy, hys⟩⟩
        rwa [← eq] at hs
      obtain ⟨y, hy, hyw, hny⟩ := hlate
      refine ⟨y, hy, hyw, fun _ γ hg hya ↦ hm x β γ ?_ hβ⟩
      rcases (isOrdinal_aleph2In.mem hb).mem_trichotomous (isOrdinal_aleph2In.mem hg) with
        h | rfl | h
      · exact (isOrdinal_aleph2In.mem hg).isTransitive _ h
      · exact fun _ h ↦ h
      · exact (hny ((appears_iff hG hb hw hyw).mp
          (hya.mono ((isOrdinal_aleph2In.mem hb).isTransitive _ h)))).elim
    · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, fun hx ↦ (h hx).elim⟩
  refine ⟨P, hP, fun α hα hcb hcl ↦ ?_⟩
  obtain ⟨hd, hs⟩ := hs α hα
  refine ⟨_, sep_mem_of_definable hd (powersetIn_mem omega_mem), fun x hx ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn omega_mem]
  refine ⟨fun h ↦ hs x hx h.2, fun ⟨h, hx'⟩ ↦ ⟨⟨hx', hx⟩, ?_⟩⟩
  obtain ⟨y, hy, hyw, hR⟩ := hp α hα hcb hcl x hx' hx
  exact hR h α hα ((appears_iff hG hα hw hyw).mpr hy)

end TopologyByExample.Forcing.StageReflect
