/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnderSet
public import TopologyByExample.Theorems.AlphaPsiTest
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing α-selection by a point below all the tips of a Ψ-space

The isolated part of a convergent set must meet each set orthogonal to
the family in only finitely many indices. Thus a second orthogonal takes
the place of the single orthogonal in the compactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.Alpha.UnderPsi

open UnderSet UnderSet.Point PsiSpace Orthogonal

/-- Each member of the family carries a tip, and all tips specialise to the new point. -/
abbrev Model (A : Set (Set ℕ)) := Point (addedPoints (𝒜 := A))

/-- Orthogonality means finite intersection. -/
def polar (A : Set (Set ℕ)) := {S | Avoids A S}

variable {A : Set (Set ℕ)} {k : Kind}

/-- The original isolated copy of the natural numbers. -/
def ground (A : Set (Set ℕ)) (n : ℕ) : Model A := old (nat n)

theorem injective (A : Set (Set ℕ)) : Injective (ground A) :=
  fun _ _ h ↦ nat.inj (old.inj h)

/-- The convergence test at the root. -/
theorem converges (S : Set (Model A)) :
    Converges root S ↔ Avoids (polar A) (ground A ⁻¹' S) := by
  constructor
  · intro h T ht
    have ho : IsOpen ((ground A '' T)ᶜ : Set (Model A)) := by
      constructor
      · apply PsiSpace.isOpen_iff.mpr
        intro a _
        refine ((show Avoids A T from ht) _ a.property).subset ?_
        rintro n ⟨hn, hn'⟩
        obtain ⟨m, hm, he⟩ := not_not.mp (show ¬ground A n ∉ ground A '' T from hn')
        exact ⟨injective A he ▸ hm, hn⟩
      · rintro _ _ ⟨a, rfl⟩ ⟨n, _, hn⟩
        cases hn
    have hf := h _ (ho.mem_nhds (by rintro ⟨_, _, h⟩; cases h))
    exact (hf.preimage (injective A).injOn).subset fun n hn ↦
      ⟨hn.1, fun hu ↦ hu (mem_image_of_mem _ hn.2)⟩
  intro h U hu
  obtain ⟨V, hs, hv, hr⟩ := mem_nhds_iff.mp hu
  have ha : Avoids A (ground A ⁻¹' Vᶜ) := by
    intro a ha
    let i : A := ⟨a, ha⟩
    exact ((PsiSpace.isOpen_iff.mp hv.1) i (hv.2 hr (mem_range_self _))).subset fun _ hn ↦
      ⟨hn.2, hn.1⟩
  refine ((h _ ha).image (ground A)).subset ?_
  rintro (z | _) ⟨hp, hn⟩
  · cases z with
    | point i => exact (hn (hs (hv.2 hr (mem_range_self i)))).elim
    | nat n => exact ⟨n, ⟨hp, fun hh ↦ hn (hs hh)⟩, rfl⟩
  exact (hn (hs hr)).elim

theorem space_iff_selects {t : TopologicalSpace ℕ} {x : ℕ}
    (h : ∀ T : Set ℕ, @Converges ℕ t x T ↔ Avoids (polar A) T) :
    Space k (Model A) ↔ @Selects ℕ t k x := by
  have he : Selects k (root : Model A) ↔ @Selects ℕ t k x :=
    @selects_iff _ _ _ t k _ _ _ (injective A) fun S ↦ (converges S).trans (h _).symm
  refine ⟨fun hp ↦ he.mp (hp.out root), fun hp ↦ ⟨?_⟩⟩
  intro z
  cases z with
  | root => exact he.mpr hp
  | old z =>
    apply selects_of_countable
    rw [← embedding.map_nhds_eq]
    infer_instance

/-- Equivalence with the ordinary orthogonal-family space for the polar family. -/
theorem space_iff : Space k (Model A) ↔ @Space k ℕ (topology (polar A)) := by
  let := topology (polar A)
  rw [space_iff_selects (converges_iff (polar A))]
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ h.out 0⟩
  intro z s hs hd
  by_cases hz : z = 0
  · subst z
    exact h s hs hd
  have ho : IsOpen {z} := fun hm ↦ (hz (Eq.symm hm)).elim
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton z))).elim

end TopologyByExample.Alpha.UnderPsi
