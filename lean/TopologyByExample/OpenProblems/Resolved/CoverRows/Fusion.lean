/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoverRows.Finite
public import TopologyByExample.OpenProblems.Resolved.CoverRows.Schedule
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Capturing the covers

When every refinement allows each cover to reach each point, the run can be
sealed by a final promise. The range of the selected tests already covers
all the rows of the limit and has the required density at every cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoverRows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {p τ : ZFSet.{u}}

/-- Each cover can reach every point after refining this condition. -/
def Reaches (M : Set ZFSet.{u}) [TransitiveModel M] (τ p : ZFSet.{u}) : Prop :=
  ∀ n ∈ omega, ∀ x ∈ K M, ∃ r ∈ pool M, Extends r p ∧
    x ∈ labels r ∧ ∃ u ∈ tests M (labels r), Chosen M τ r n u ∧ Hits (row r x) u

/-- We commit to covering by one test from each cover. -/
def Captured (M : Set ZFSet.{u}) [TransitiveModel M] (τ p : ZFSet.{u}) : Prop :=
  ∃ g ∈ M, IsFunc omega (tests M (K M)) g ∧ ran g ∈ promises p ∧
    ∀ n ∈ omega, Chosen M τ p n (apply g n)

theorem reaches_def (ht : τ ∈ M) : Definable1 M (Reaches M τ) := by
  have hp := pool_mem M
  have hk := km M
  have hf := definable1_isFiniteIn (M := M)
  have hch := chosen_def ht
  have he := extends_def (M := M)
  unfold Reaches Hits EqOn tests finSubsetsIn row line mat labels bits left right
  zfdef [hf, hch, he]

theorem captured_def (ht : τ ∈ M) : Definable1 M (Captured M τ) := by
  have hk := tests_mem (km M)
  have hch := chosen_def ht
  unfold Captured promises right
  zfdef [hch]

theorem Covering.seal (h : Covering M τ p) (hp : p ∈ pool M) (ht : τ ∈ M) :
    ∃ r ∈ pool M, Extends r p ∧ Captured M τ r := by
  obtain ⟨f, hf, hf0, g, hg, hgf, hu, hdone⟩ := h.run hp ht
  obtain ⟨q, hq, hl, hcov⟩ := hf.limit
  have hs : ran g ⊆ tests M (labels q) := by
    intro u h
    rw [mem_ran_iff (isFunction_of_isFunc hgf), dom_eq_of_isFunc hgf] at h
    obtain ⟨n, hn, rfl⟩ := h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact tests_mono (labels_mem (obj (hf.in_pool i))) (labels_mem (obj hq)) (hl i).1
      (hu _ hn).1
  have ha : ∀ t ∈ tasks M (labels q), ∃ u ∈ ran g, Done q t u := by
    intro t he
    obtain ⟨k, hk⟩ := hf.tasks_mem hq hcov he
    obtain ⟨n, hn, hkn, hd⟩ := hdone _ (zfNat_mem_omega k) t hk
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, apply_mem_ran_of_isFunc hgf hn, hd.mono (hf.in_pool i) (hu _ hn).1
      (tasks_mono (labels_mem (obj (hf.in_pool k))) (labels_mem (obj (hf.in_pool i)))
        (hf.mono (le_of_lt (zfNat_mem_iff.mp hkn))).1 hk) (hl i)⟩
  obtain ⟨r, hr, he, hh⟩ := promise hq (ran_mem hg) hs (sound_of_done hq ha)
  refine ⟨r, hr, he.trans ((hl 0).trans hf0), g, hg, hgf, hh, fun n hn ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact ForcesMem.mono (hu _ hn).2 (le_iff.mpr ⟨hr, hf.in_pool i, he.trans (hl i)⟩)

theorem capture {G : Set ZFSet.{u}} (hg : IsGeneric (poset M) G) (ht : τ ∈ M)
    (h : ∀ p ∈ G, Reaches M τ p) : ∃ p ∈ G, Captured M τ p := by
  obtain ⟨p, hp, he⟩ := hg.meets_of_refinements
    (F := fun p ↦ Captured M τ p ∨ ¬ Reaches M τ p) ((captured_def ht).or (reaches_def ht).not) (by
      intro p hp
      by_cases hh : Covering M τ p
      · obtain ⟨q, hq, hl, hc⟩ := hh.seal (hg.subset hp) ht
        exact ⟨q, hq, le_iff.mpr ⟨hq, hg.subset hp, hl⟩, .inl hc⟩
      have ex : ∃ q ∈ pool M, Extends q p ∧ ¬ Reaches M τ q := by
        by_contra! hn
        exact hh fun q hq he ↦ hn q hq he
      obtain ⟨q, hq, he, hn⟩ := ex
      exact ⟨q, hq, le_iff.mpr ⟨hq, hg.subset hp, he⟩, .inr hn⟩)
  exact ⟨p, hp, he.resolve_right (fun hn ↦ hn (h p hp))⟩

end TopologyByExample.Forcing.CoverRows
