/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOrdinalBase
import TopologyByExample.OpenProblems.Resolved.CpOrdinalBins
import TopologyByExample.OpenProblems.Resolved.CpOrdinalTubes

/-!
# One finite rational pattern controls all relevant truncations

The functions obtained by stopping at a variable ordinal form a compact
family in the pointwise topology. Include the constant endpoint function
for the empty prefix. A common uniform radius for this family lets us choose
one set of thresholds. Whenever the pattern at the cut is the endpoint
pattern, holding the function constant there gives the desired prefix code.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpOrdinalCover

private def stop (f : Z) (p : K) : Z :=
  ⟨fun x ↦ f.val (e (min (e.symm x) p)), f.property.comp
    (e.continuous.comp (e.symm.continuous.min continuous_const))⟩

private theorem continuous_stop (f : Z) : Continuous (stop f) :=
  (continuous_pi fun x ↦ f.property.comp (e.continuous.comp
    ((continuous_const (y := e.symm x)).min continuous_id))).subtype_mk _

private def last (f : Z) : Z := ⟨fun _ ↦ f.val (e ⊤), continuous_const⟩

private theorem witness (f : Z) (Γ : Finset ℚ) (p : K)
    (hp : p = ⊥ ∨ code Γ f p = code Γ f ⊤) :
    ∃ w ∈ insert (last f) (range (stop f)), code Γ w = cut (code Γ f) p ∧
      ∀ x, ∃ y, w.val x = f.val y := by
  rcases hp with rfl | hp
  · refine ⟨last f, mem_insert _ _, ?_, fun _ ↦ ⟨e ⊤, rfl⟩⟩
    funext x
    rw [cut, ite_eq_right (not_lt_of_ge bot_le)]
    rfl
  · refine ⟨stop f p, mem_insert_of_mem (last f) (mem_range_self p), ?_,
      fun x ↦ ⟨e (min (e.symm x) p), rfl⟩⟩
    funext x
    have h : code Γ (stop f p) x = code Γ f (min x p) := by
      funext q
      simp only [code, stop, Homeomorph.symm_apply_apply]
    rw [h, cut]
    split
    · rw [min_eq_left (le_of_lt ‹_›)]
    · rw [min_eq_right (le_of_not_gt ‹_›), hp]

private theorem close_of_code {Γ : Finset ℚ} {f w g : Z} {ε : ℝ}
    (hbin : ∀ x (y : ℝ), (∀ r ∈ Γ, ((r : ℝ) < f.val x ↔ (r : ℝ) < y)) →
      |f.val x - y| < ε)
    (hw : ∀ x, ∃ y, w.val x = f.val y) (he : code Γ w = code Γ g)
    (x : OnePoint OmegaOne) : |w.val x - g.val x| < ε := by
  obtain ⟨y, hy⟩ := hw x
  rw [hy]
  apply hbin
  intro r hr
  have h := congrFun (congrFun he (e.symm x)) ⟨r, hr⟩
  simpa only [code, Homeomorph.apply_symm_apply, decide_eq_decide, hy] using h

/-- One choice of thresholds and a margin controls the entire code fibre
of every truncation that agrees with the endpoint at its cut. -/
public theorem suited (𝒰 : Set (Set Z)) (ho : ∀ U ∈ 𝒰, IsOpen U) (hu : ⋃₀ 𝒰 = Set.univ)
    (f : Z) : ∃ (Γ : Finset ℚ) (n : ℕ), Safe Γ n f ∧
      ∀ p : K, (p = ⊥ ∨ code Γ f p = code Γ f ⊤) →
        ∃ O : Set Z, IsOpen O ∧ (∃ U ∈ 𝒰, closure O ⊆ U) ∧
          {g : Z | code Γ g = cut (code Γ f) p} ⊆ O := by
  have hk := (isCompact_range (continuous_stop f)).insert (last f)
  obtain ⟨ε, hε, hO⟩ := CpOrdinalTubes.tubes 𝒰 ho hu hk
  obtain ⟨Γ, δ, hδ, hsafe, hbin⟩ := CpOrdinalBins.bins f ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨Γ, n, fun x r hr ↦ hn.le.trans (hsafe x r hr), fun p hp ↦ ?_⟩
  obtain ⟨w, hw, he, hval⟩ := witness f Γ p hp
  obtain ⟨O, hopen, hsub, hgo⟩ := hO w hw
  refine ⟨O, hopen, hsub, fun g hg ↦ hgo g ?_⟩
  change code Γ g = cut (code Γ f) p at hg
  exact close_of_code hbin hval (he.trans hg.symm)

end TopologyByExample.OpenProblems.Resolved.CpOrdinalCover
