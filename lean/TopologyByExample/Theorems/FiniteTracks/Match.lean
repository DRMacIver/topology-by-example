/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace

/-!
# Matching simultaneous finite tracks

An isotopy from and to the identity can match two systems of tracks by
correcting each index separately, provided each correction respects all
other source and target tracks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {ι X : Type} [MetricSpace X] {P Q R : ι → I → X}

/-- An isotopy whose final map is the identity and whose evaluations
take one system of paths onto a second system point by point. -/
def Matches (P Q : ι → I → X) : Prop :=
  ∃ G : Isotopy X, (∀ y, G.map 1 y = y) ∧ ∀ i t, G.map t (P i t) = Q i t

theorem Matches.refl (P : ι → I → X) : Matches P P :=
  ⟨Isotopy.refl X, fun _ ↦ rfl, fun _ _ ↦ rfl⟩

theorem Matches.symm (h : Matches P Q) : Matches Q P := by
  obtain ⟨G, hG, hg⟩ := h
  exact ⟨G.inverse, fun y ↦ (G.map 1).symm_apply_eq.mpr (hG y).symm,
    fun i t ↦ (G.map t).symm_apply_eq.mpr (hg i t).symm⟩

theorem Matches.trans (h : Matches P Q) (k : Matches Q R) : Matches P R := by
  obtain ⟨F, hF, hf⟩ := h
  obtain ⟨G, hG, hg⟩ := k
  exact ⟨F.trans G, fun y ↦ (congrArg (G.map 1) (hF y)).trans (hG y),
    fun i t ↦ (congrArg (G.map t) (hf i t)).trans (hg i t)⟩

/-- An individual correction fixes all other paths in both systems. -/
def MatchesAt (P Q : ι → I → X) (i : ι) : Prop :=
  ∃ G : Isotopy X, (∀ y, G.map 1 y = y) ∧ (∀ t, G.map t (P i t) = Q i t) ∧
    ∀ j, j ≠ i → ∀ t, G.map t (P j t) = P j t ∧ G.map t (Q j t) = Q j t

theorem Matches.of_individual [Finite ι] (h : ∀ i, MatchesAt P Q i) : Matches P Q := by
  classical
  have hs (s : Finset ι) : ∃ G : Isotopy X, (∀ y, G.map 1 y = y) ∧
      (∀ i ∈ s, ∀ t, G.map t (P i t) = Q i t) ∧
      ∀ i ∉ s, ∀ t, G.map t (P i t) = P i t := by
    induction s using Finset.induction_on with
    | empty => exact ⟨Isotopy.refl X, fun _ ↦ rfl, by simp, fun _ _ _ ↦ rfl⟩
    | @insert i s hi ih =>
      obtain ⟨F, hF, hf, hf'⟩ := ih
      obtain ⟨G, hG, hg, hg'⟩ := h i
      refine ⟨F.trans G, fun y ↦ (congrArg (G.map 1) (hF y)).trans (hG y), ?_, ?_⟩
      · intro j hj t
        rcases Finset.mem_insert.mp hj with rfl | hj'
        · exact (congrArg (G.map t) (hf' _ hi t)).trans (hg t)
        exact (congrArg (G.map t) (hf _ hj' t)).trans
          (hg' j (fun hji ↦ hi (hji ▸ hj')) t).2
      intro j hj t
      obtain ⟨hne, hjs⟩ := not_or.mp (mt Finset.mem_insert.mpr hj)
      exact (congrArg (G.map t) (hf' _ hjs t)).trans (hg' _ hne t).1
  let := Fintype.ofFinite ι
  obtain ⟨G, hG, hg, -⟩ := hs Finset.univ
  exact ⟨G, hG, fun i ↦ hg _ (Finset.mem_univ i)⟩

/-- If every nearby pair can be matched, every track system can be matched
to the initial one. -/
theorem Matches.of_near (P : I → ι → I → X)
    (h : ∀ a, ∀ᶠ b in 𝓝 a, Matches (P a) (P b)) : Matches (P 0) (P 1) := by
  let S := {a : I | Matches (P 0) (P a)}
  have ho : IsOpen S := isOpen_iff_mem_nhds.mpr fun a ha ↦
    (h a).mono (fun _ hb ↦ Matches.trans ha hb)
  have hc : IsOpen Sᶜ := isOpen_iff_mem_nhds.mpr fun a ha ↦
    (h a).mono (fun _ hb h' ↦ ha (Matches.trans h' hb.symm))
  have hS : S = Set.univ :=
    IsClopen.eq_univ ⟨isOpen_compl_iff.mp hc, ho⟩ ⟨0, Matches.refl _⟩
  exact hS.ge (Set.mem_univ 1)

end TopologyByExample.FixedPointIndex.Tracks
