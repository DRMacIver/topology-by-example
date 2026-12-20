/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DisconnectedStabilizers
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.SetTheory.Cardinal.Basic
import TopologyByExample.Theorems.SparseTwin042

/-!
# Fixed-point-free homeomorphisms and point stabilizers

With a trivial stabilizer, a fixed-point-free homeomorphism of a disconnected space
is the only possible nonidentity homeomorphism. In the presence of an isolated
clopen singleton this forces the space to consist of a single pair of points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.PointStabilizers

open OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

/-- A nonabelian homeomorphism group excludes trivial point stabilizers in this setting. -/
theorem of_nonabelian (hd : ¬ PreconnectedSpace X)
    (hf : ¬ HomeomorphismFixedPointProperty X) (hi : ¬ AbelianHomeomorphismGroup X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  obtain ⟨_, hg⟩ := atMostTwo_of_not_hfpp hd hf hn
  apply hi
  constructor
  intro a b
  rcases hg a with rfl | rfl <;> rcases hg b with rfl | rfl <;> rfl

/-- In an R₀ space with an isolated point, a trivial stabilizer forces a fixed point
for every homeomorphism as soon as there are at least three points. -/
theorem of_isolated [R0Space X] [HasIsolatedPoint X] (h3 : 3 ≤ Cardinal.mk X)
    (hf : ¬ HomeomorphismFixedPointProperty X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  by_contra hn
  obtain ⟨p, hp⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  have hc : IsClopen ({p} : Set X) := by
    refine ⟨isClosed_of_closure_subset fun y hy ↦ ?_, hp⟩
    exact (specializes_iff_mem_closure.mpr hy).symm.mem_open hp (mem_singleton p)
  have hd : ¬ PreconnectedSpace X := by
    intro h
    obtain ⟨z, hz, -⟩ := Cardinal.exists_ne_ne_of_three_le h3 p p
    exact hz (mem_singleton_iff.mp (hc.eq_univ (singleton_nonempty p) ▸ mem_univ z :
      z ∈ ({p} : Set X)))
  obtain ⟨g, hg⟩ := atMostTwo_of_not_hfpp hd hf hn
  apply hf
  constructor
  intro f
  by_cases h : f p = p
  · exact ⟨p, h⟩
  have hd' : ∀ z ∈ ({p} : Set X), f z ∉ ({p} : Set X) := by
    rintro _ rfl
    exact h
  let s := clopenSwap f {p} hc hd'
  have hsp : s p = f p := clopenSwap_apply_of_mem _ _ _ _ (mem_singleton p)
  have hs : s = g := (hg s).resolve_left fun he ↦
    h (hsp.symm.trans (congrArg (fun k : X ≃ₜ X ↦ k p) he))
  have hfg : f = g := (hg f).resolve_left fun he ↦ h (congrArg (fun k : X ≃ₜ X ↦ k p) he)
  obtain ⟨z, hzp, hzf⟩ := Cardinal.exists_ne_ne_of_three_le h3 p (f p)
  refine ⟨z, ?_⟩
  rw [hfg.trans hs.symm]
  exact clopenSwap_apply_of_not_mem _ _ _ _ hzp fun he ↦ hzf (f.symm_apply_eq.mp he)

end TopologyByExample.PointStabilizers
