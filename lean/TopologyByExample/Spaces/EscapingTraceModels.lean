/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceAligned

/-!
# Local choices respecting the ultrafilters

At each sufficiently large integer a finite list of assigned sets imposes
at most one ultrafilter constraint. It is then possible to realize all the
required finite decisions by a point of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter MooreTraces

variable {X I : Type} {B : I → Set X} {A F : I → Set ℕ} {p : I → Ultrafilter X}

theorem decides_set (p : Ultrafilter X) (U : Set X) :
    ∀ᶠ x in (p : Filter X), x ∈ U ↔ U ∈ p := by
  by_cases h : U ∈ p
  · exact (show ∀ᶠ x in (p : Filter X), x ∈ U from h).mono fun _ hx ↦ iff_of_true hx h
  have he : ∀ᶠ x in (p : Filter X), x ∉ U := Ultrafilter.compl_mem_iff_notMem.mpr h
  exact he.mono fun _ hx ↦ iff_of_false hx h

/-- Model the old coordinates in L and respect the ultrafilters in L
when assigning a trace to U. -/
def Suits (B : I → Set X) (A F : I → Set ℕ) (p : I → Ultrafilter X)
    (U : Set X) (L : Set I) (n : ℕ) (x : X) : Prop :=
  Match B A L n x ∧ ∀ i ∈ L, n ∈ F i → (x ∈ U ↔ U ∈ p i)

theorem Suits.mono {U : Set X} {L T : Set I} {n : ℕ} {x : X}
    (h : Suits B A F p U L n x) (hs : T ⊆ L) : Suits B A F p U T n x :=
  ⟨h.1.mono hs, fun i hi ↦ h.2 i (hs hi)⟩

theorem Aligned.suits {D : Set I} (h : Aligned B A F p D D)
    (U : Set X) (L : Set I) (hs : L ⊆ D) (hl : L.Finite) :
    ∀ᶠ n in atTop, ∃ x, Suits B A F p U L n x := by
  have ha : ∀ᶠ n in atTop, ∀ i ∈ L, ∀ j ∈ L, n ∈ F i → n ∈ F j → i = j := by
    refine hl.eventually_all.mpr fun i hi ↦ hl.eventually_all.mpr fun j hj ↦ ?_
    by_cases he : i = j
    · exact Eventually.of_forall fun _ _ _ ↦ he
    exact (h.almost i (hs hi) j (hs hj) he).mono fun _ hn hu hv ↦ (hn hu hv).elim
  have hd : ∀ᶠ n in atTop, ∀ i ∈ L, ∀ j ∈ L, n ∈ F i → (n ∈ A j ↔ B j ∈ p i) :=
    hl.eventually_all.mpr fun i hi ↦ hl.eventually_all.mpr fun j hj ↦
      h.decides i (hs hi) j (hs hj)
  filter_upwards [ha, hd, h.models L hs hl] with n hn hd' hm
  by_cases hex : ∃ i ∈ L, n ∈ F i
  · obtain ⟨i, hi, hni⟩ := hex
    have hp : ∀ᶠ x in (p i : Filter X), ∀ j ∈ L, x ∈ B j ↔ B j ∈ p i :=
      hl.eventually_all.mpr fun j _ ↦ decides_set _ _
    obtain ⟨x, hx, hu⟩ := (hp.and (decides_set _ U)).exists
    refine ⟨x, fun j hj ↦ (hd' i hi j hj hni).trans (hx j hj).symm, fun j hj hnj ↦ ?_⟩
    rwa [← hn i hi j hj hni hnj]
  obtain ⟨x, hx⟩ := hm
  exact ⟨x, hx, fun i hi hp ↦ (hex ⟨i, hi, hp⟩).elim⟩

end TopologyByExample.EscapingTraces
