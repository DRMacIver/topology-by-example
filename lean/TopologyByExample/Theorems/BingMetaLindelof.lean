/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.TinyBundle004

/-!
# Bing's Example H is not meta-Lindelöf

From one spike at each distinguished point we obtain uncountably many
with a common point, by a Δ-system argument on the finite parity tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.BingExampleH

/-- Uncountably many assigned spikes have a common point. -/
theorem uncountable_spikes (F : ℝ → Finset Coord) (height : ℝ → ℕ) :
    ∃ x : Space, ¬{p | x ∈ spike (point p) (F p) (height p)}.Countable := by
  classical
  have hu : ℵ₁ ≤ #(↥(univ : Set ℝ)) := by
    rw [mk_univ, mk_real]
    exact aleph_one_le_continuum
  obtain ⟨T, _, ht, R, _, hd⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hu F
  obtain ⟨n, hn⟩ := Morita.exists_fiber_card_le isRegular_aleph_one ht height
    (by rw [mk_nat]; exact aleph0_lt_aleph_one)
  let values : ℝ → (↥R → Prop) := fun p q ↦ p ∈ q.val
  obtain ⟨v, hv⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hn values
    ((lt_aleph0_of_finite _).trans aleph0_lt_aleph_one)
  let A := (T ∩ height ⁻¹' {n}) ∩ values ⁻¹' {v}
  let S := {q : Coord | ∃ p ∈ A, q ∈ F p ∧ p ∈ q}
  have agrees (p : ℝ) (hp : p ∈ A) (q : Coord) (hq : q ∈ F p) : q ∈ S ↔ p ∈ q := by
    refine ⟨?_, fun h ↦ ⟨p, hp, hq, h⟩⟩
    rintro ⟨r, hr, hqr, h⟩
    by_cases he : r = p
    · exact he ▸ h
    have hroot : q ∈ R := by
      by_contra hno
      exact Finset.disjoint_left.mp (hd hr.1.1 hp.1.1 he)
        (Finset.mem_sdiff.mpr ⟨hqr, hno⟩) (Finset.mem_sdiff.mpr ⟨hq, hno⟩)
    have heq : values r = values p := (show values r = v from hr.2).trans
      (show values p = v from hp.2).symm
    exact (Iff.of_eq (congrFun heq ⟨q, hroot⟩)).mp h
  refine ⟨liftBinary S n, fun hc ↦ aleph0_lt_aleph_one.not_ge
    (hv.trans (mk_le_aleph0_iff.mpr (hc.mono ?_)))⟩
  intro p hp
  refine Or.inr ⟨?_, ?_⟩
  · intro q
    rw [show height p = n from hp.1.2]
    exact liftBinary_high _ _ _
  · intro q hq
    rw [liftBinary_parity]
    by_cases h : p ∈ q <;> simp [point, h, agrees p hp q hq]

/-- An open refinement of the separating cover has uncountable order somewhere. -/
theorem not_metaLindelof : ¬MetaLindelofSpace Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h.refineCover separatingCover (fun _ h ↦ h.1)
    sUnion_separatingCover
  choose W hw hp using fun p ↦ Refinements.member (hv 0).cover (point p)
  have hi : Function.Injective W := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := (hv 0).refines _ (hw p)
    exact hU.2 (hsub (hp p)) (hsub (he.symm ▸ hp q))
  choose a _ ha using fun p ↦ (nhds_point p).mem_iff.mp
    (((hv 0).isOpen _ (hw p)).mem_nhds (hp p))
  obtain ⟨x, hx⟩ := uncountable_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  apply hx
  apply ((hc x).preimage hi).mono
  exact fun p h ↦ ⟨hw p, ha p h⟩

end TopologyByExample.BingExampleH
