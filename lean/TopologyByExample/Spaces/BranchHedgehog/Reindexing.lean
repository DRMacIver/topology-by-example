/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.SmallHeights
public import TopologyByExample.Spaces.BranchHedgehog.Dilation

/-!
# Permuting infinitely many arms

An involution on the set of words gives a homeomorphism when
the moved arms are covered by finitely many branches whose
coordinates read the full height on those arms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- Move each point to the same height on the arm given by a map of words. -/
def reindex (p : Word → Word) (x : Space) :=
  arm (p (label x)) (height (label x) x)

theorem reindex_arm (p : Word → Word) (w : Word) (t : I) :
    reindex p (arm w t) = arm (p w) t := by
  by_cases ht : t = 0
  · have hz (v) : height v root = 0 := Subtype.ext (coord_root v)
    simp [reindex, ht, hz]
  have hw : label (arm w t) = w := by
    have h := congrArg (coord w) (representation (arm w t))
    by_contra hh
    simp [Ne.symm hh, unitInterval.coe_ne_zero.mpr ht |>.symm] at h
  simp [reindex, hw]

/-- Finitely many coordinates suffice to recover the heights
of points on all moved arms. -/
def Controlled (p : Word → Word) :=
  ∃ F : Set Branch, F.Finite ∧
    ∀ w, p w ≠ w → ∃ h ∈ F, ∀ t : I, watch h (arm w t) = t.val

theorem continuous_reindex {p : Word → Word} (hc : Controlled p) :
    Continuous (reindex p) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x = root
  · subst x
    have hr : reindex p root = root := by simpa using reindex_arm p [] 0
    rw [ContinuousAt, hr, tendsto_iff_forall_eventually_mem]
    intro U hu
    obtain ⟨V, hv, hs⟩ := small_heights hu
    obtain ⟨F, hf, hm⟩ := hc
    have he : ∀ᶠ y in 𝓝 root, ∀ h ∈ F, watch h y ∈ V := by
      apply (eventually_all_finite hf).mpr
      intro h _
      exact (continuous_watch h).continuousAt (by simpa using hv)
    filter_upwards [hu, he] with y hy hv'
    obtain ⟨w, t, rfl⟩ := exists_arm y
    rw [reindex_arm]
    by_cases h : p w = w
    · rwa [h]
    obtain ⟨g, hg, hh⟩ := hm w h
    exact hs _ _ ((hh t) ▸ hv' g hg)
  obtain ⟨w, hw⟩ := away hx
  refine ((continuous_arm (p w)).comp (continuous_height w)).continuousAt.congr ?_
  filter_upwards [(open_sector w).mem_nhds hw] with y hy
  exact (reindex_arm p w (height w y)).symm.trans (congrArg (reindex p) (on_arm hy))

/-- The homeomorphism permuting the arms by a controlled involution of the words. -/
def armInvolution {p : Word → Word} (hi : Involutive p) (hc : Controlled p) :
    Space ≃ₜ Space :=
  let h : Involutive (reindex p) := by
    intro x
    obtain ⟨w, t, rfl⟩ := exists_arm x
    rw [reindex_arm, reindex_arm, hi]
  ⟨⟨reindex p, reindex p, h, h⟩, continuous_reindex hc, continuous_reindex hc⟩

theorem involution_arm {p : Word → Word} (hi : Involutive p) (hc : Controlled p)
    (w : Word) (t : I) : armInvolution hi hc (arm w t) = arm (p w) t :=
  reindex_arm p w t

end TopologyByExample.BranchHedgehog
