/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarCrowded
public import TopologyByExample.Spaces.CanjarMatching
public import TopologyByExample.Spaces.CanjarBaire
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Characterizing countable dense homogeneity of ultrafilter powers

For every nonempty countable power, countable dense homogeneity and
complete Baireness are both equivalent to being a P-point. The proof
uses the countable crowded diagram space for non-P-points, as in
Kunen, Medini and Zdomskyy, Theorem 10.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter

variable {p : Ultrafilter ℕ} {J : Type} [Countable J]

/-- A countable closed subspace must be Baire when the power is countable
dense homogeneous. Move it into the cofinite arrays and use their
common pseudointersection. -/
theorem countable_closed (h : CountableDenseHomogeneousSpace (Power p J))
    {Z : Set (Power p J)} (hc : Z.Countable) (hz : IsClosed Z) : BaireSpace Z := by
  let D := cofiniteArrays p J
  obtain ⟨e, he⟩ := h.out (Z ∪ D) D (hc.union (countable_cofinite p J))
    ((dense_cofinite p J).mono subset_union_right) (countable_cofinite p J) (dense_cofinite p J)
  have hd : Dense {z : e '' Z | Thick univ z.val} := by
    apply dense_univ.mono
    rintro ⟨_, x, hx, rfl⟩ _
    apply cofinite_thick
    change e x ∈ D
    rw [← he]
    exact ⟨x, Or.inl hx, rfl⟩
  have := baire_of_thick (e.isClosedMap _ hz) (univ_mem (f := p.toFilter)) hd
  exact (e.isEmbedding.homeomorphImage Z).symm.baireSpace

variable [Nonempty J]

omit [Countable J] in
/-- A power of a non-P-point contains a closed countable non-Baire subspace. -/
theorem closed_obstruction (hp : p.toFilter ≤ cofinite) (h : ¬ PPoint p) :
    ∃ Z : Set (Power p J), Z.Countable ∧ IsClosed Z ∧ ¬ BaireSpace Z := by
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨r, hr⟩ := bad_rows hp h
  let f (x : Space p) : Power p J := fun _ ↦ x
  have hi : LeftInverse (fun y : Power p J ↦ y j) f := fun _ ↦ rfl
  have hf : IsClosedEmbedding f :=
    hi.isClosedEmbedding (continuous_apply j) (continuous_pi fun _ ↦ continuous_id)
  refine ⟨_, hr.countable.image f, hf.isClosedMap _ isClosed_diagrams, fun hb ↦ ?_⟩
  exact hr.not_baire (hf.isEmbedding.homeomorphImage _).symm.baireSpace

/-- Countable dense homogeneity of a nonempty countable power precisely detects
the P-point condition. -/
theorem cdh_iff (hp : p.toFilter ≤ cofinite) :
    CountableDenseHomogeneousSpace (Power p J) ↔ PPoint p := by
  refine ⟨fun h ↦ ?_, fun h ↦ h.cdh hp⟩
  by_contra hn
  obtain ⟨Z, hc, hz, hb⟩ := closed_obstruction (J := J) hp hn
  exact hb (countable_closed h hc hz)

/-- Complete Baireness of any nonempty countable power detects the same condition. -/
theorem completely_baire_iff (hp : p.toFilter ≤ cofinite) :
    (∀ Z : Set (Power p J), IsClosed Z → BaireSpace Z) ↔ PPoint p := by
  refine ⟨fun h ↦ ?_, fun h _ hz ↦ h.completely_baire hz⟩
  by_contra hn
  obtain ⟨Z, -, hz, hb⟩ := closed_obstruction (J := J) hp hn
  exact hb (h Z hz)

end TopologyByExample.Canjar
