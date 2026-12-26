/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.BorelTransfer
public import TopologyByExample.Theorems.HurewiczGroupable

/-!
# Single selections using Borel tail intersections

Enumerating distinct members of a γ-cover gives Borel tail intersections. These increase to
the whole space and refine individual members of the cover. Finite choices on the intersections
therefore give single choices in the original covers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [t : TopologicalSpace X]

/-- A Borel γ-cover admits an increasing Borel refinement without a finite subcover. -/
theorem exists_borel_refinement {A : Set (Set X)} (ha : A ∈ borelGammaCovers X) :
    ∃ U V : ℕ → Set X, (∀ i, U i ∈ A) ∧ (∀ i, V i ⊆ U i) ∧ Monotone V ∧
      range V ∈ borelCovers X ∧ NoFiniteSubcover (range V) := by
  obtain ⟨U, hu, hi⟩ := ha.1.exists_injective_sequence
  let V (i : ℕ) := ⋂ j ≥ i, U j
  have hsub (i) : V i ⊆ U i := iInter₂_subset i le_rfl
  have hm : Monotone V := fun _ _ hij x hx ↦
    mem_iInter₂.mpr fun k hk ↦ mem_iInter₂.mp hx k (hij.trans hk)
  have hp (i) : V i ≠ univ := fun h ↦
    ha.1.not_univ ((eq_univ_of_univ_subset (h ▸ hsub i)) ▸ hu i)
  refine ⟨U, V, hu, hsub, hm, ⟨⟨range_nonempty _, ?_, ?_⟩, countable_range _, ?_⟩, ?_⟩
  · intro x
    obtain ⟨i, hi'⟩ := eventually_atTop.mp (ha.1.eventually_mem_of_injective hu hi x)
    exact ⟨_, mem_range_self i, mem_iInter₂.mpr hi'⟩
  · rintro ⟨i, h⟩
    exact hp i h
  · rintro _ ⟨i, rfl⟩
    exact MeasurableSet.iInter fun j ↦ MeasurableSet.iInter fun _ ↦ ha.2.2 _ (hu j)
  · intro F hf h
    obtain ⟨i, hF⟩ := exists_bound_finite_subfamily hm F hf
    exact hp i (eq_univ_of_univ_subset (h ▸ hF))

private theorem selected_cover {A : ℕ → Set (Set X)} (ha : ∀ n, A n ∈ borelGammaCovers X)
    {U : ℕ → Set X} (hu : ∀ n, U n ∈ A n) (hc : ∀ x, ∃ n, x ∈ U n) :
    range U ∈ borelCovers X := by
  refine ⟨⟨range_nonempty _, ?_, ?_⟩, countable_range _, ?_⟩
  · intro x
    obtain ⟨n, hn⟩ := hc x
    exact ⟨_, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩
    exact (ha n).1.not_univ (hn ▸ hu n)
  · rintro _ ⟨n, rfl⟩
    exact (ha n).2.2 _ (hu n)

/-- Borel Menger selection gives single selections from Borel γ-covers. -/
theorem sOne_borel_gamma_of_sFinite_borel (h : SFinite (borelCovers X) (borelCovers X)) :
    SOne (borelGammaCovers X) (borelCovers X) := by
  intro A ha
  choose U V hu hs hm hv _ using fun n ↦ exists_borel_refinement (ha n)
  obtain ⟨F, hf, hc⟩ := h _ hv
  choose g hg using fun n ↦ exists_bound_finite_subfamily (hm n) (F n) (hf n)
  refine ⟨fun n ↦ U n (g n), fun n ↦ hu n (g n),
    selected_cover ha (fun n ↦ hu n (g n)) ?_⟩
  intro x
  obtain ⟨W, hW, hx⟩ := hc.1.covers x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hW
  exact ⟨n, hs n _ (hg n ⟨W, hn, hx⟩)⟩

/-- A Borel ω-cover of finite unions gives a Borel ω-cover of single choices from
γ-covers. -/
theorem sOne_borel_gamma_omega_of_uFinite
    (h : UFinite (borelCovers X) (borelOmegaCovers X)) :
    SOne (borelGammaCovers X) (borelOmegaCovers X) := by
  intro A ha
  choose U V hu hs hm hv hn using fun n ↦ exists_borel_refinement (ha n)
  obtain ⟨F, hf, hc⟩ := h _ hv hn
  choose g hg using fun n ↦ exists_bound_finite_subfamily (hm n) (F n) (hf n)
  have he (S : Finset X) : ∃ n, (S : Set X) ⊆ U n (g n) := by
    obtain ⟨_, ⟨n, rfl⟩, hS⟩ := hc.1.finite_subset S
    exact ⟨n, (hS.trans (hg n)).trans (hs n _)⟩
  have ho : (range fun n ↦ U n (g n)) ∈ borelCovers X := by
    apply selected_cover ha fun n ↦ hu n (g n)
    intro x
    obtain ⟨n, hn⟩ := he {x}
    exact ⟨n, hn (Finset.mem_singleton_self x)⟩
  refine ⟨fun n ↦ U n (g n), fun n ↦ hu n (g n), ⟨ho.1, ?_⟩, ho.2⟩
  intro S
  obtain ⟨n, hS⟩ := he S
  exact ⟨_, mem_range_self n, hS⟩

/-- Borel Hurewicz selection gives single γ-to-γ selections. The increasing
refinements are made open before extracting the eventual bound. -/
theorem sOne_borel_gamma_gamma_of_uFinite
    (h : UFinite (borelCovers X) (borelGammaCovers X)) :
    SOne (borelGammaCovers X) (borelGammaCovers X) := by
  intro A ha
  choose U V hu hs hm hv _ using fun n ↦ exists_borel_refinement (ha n)
  obtain ⟨s, hsc, hle, ho⟩ := CoverKind.auxiliary hv
  have hh : @Hurewicz X s := (uFinite_borel_iff (t := t)).mp h s hsc hle
  have hc (n) (x : X) : ∃ i, x ∈ V n i := by
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := (hv n).1.covers x
    exact ⟨i, hx⟩
  obtain ⟨g, hg⟩ := Hurewicz.exists_bound (X := X) hh V
    (fun n i ↦ (CoverKind.isOpenCover (ho n)).isOpen _ (mem_range_self i)) hc
  have he (x : X) : ∀ᶠ n in atTop, x ∈ U n (g n) := by
    filter_upwards [hg x] with n hn
    obtain ⟨i, hi, hx⟩ := hn
    exact hs n _ (hm n hi hx)
  refine ⟨fun n ↦ U n (g n), fun n ↦ hu n (g n),
    isGammaCover_range_of_eventually _ ?_ he, countable_range _, ?_⟩
  · exact fun n hn ↦ (ha n).1.not_univ (hn ▸ hu n (g n))
  · rintro _ ⟨n, rfl⟩
    exact (ha n).2.2 _ (hu n (g n))

end TopologyByExample.SelectionPrinciples
