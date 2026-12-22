/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConsequencesBorel
public import TopologyByExample.Theorems.GammaSelection

/-!
# A full sumset prevents finite γ-to-ω selection

For a continuous map into integer sequences, coordinate upper bounds
form γ-covers if each coordinate is unbounded. If the image added to
itself contains every sequence, any finite choices from those covers
miss a pair. Embedding the integer sequences into the reals carries
the obstruction together with the individual Borel selection properties.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology
open scoped MeasureTheory

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite selection from countable Borel ω-covers passes to Borel images. -/
theorem SFinite.borelOmega_of_borel_surjective
    (h : SFinite (borelOmegaCovers X) (borelOmegaCovers X)) {f : X → Y}
    (hf : Measurable[borel X, borel Y] f) (hs : Function.Surjective f) :
    SFinite (borelOmegaCovers Y) (borelOmegaCovers Y) := by
  refine sFinite_borelOmega_iff.mpr fun g hg ↦ ?_
  have hcomp := sFinite_borelOmega_iff.mp h (g ∘ f) (hg.comp hf)
  rwa [range_comp, hs.range_eq, image_univ] at hcomp

/-- Intersections of tails of γ-covers are increasing Borel ω-covers.
Finite choices on each such row can be absorbed by one original member. -/
theorem SFinite.sOne_gamma_omega_of_borelOmega
    (h : SFinite (borelOmegaCovers X) (borelOmegaCovers X)) :
    SOne (gammaCovers X) (omegaCovers X) := by
  intro U hu
  choose v hv hi using fun n ↦ (hu n).2.exists_injective_seq
  let V (n k : ℕ) := ⋂ i ≥ k, v n i
  have hs (n k : ℕ) : V n k ⊆ v n k := fun _ hx ↦ mem_iInter₂.mp hx k le_rfl
  have hm (n : ℕ) : Monotone (V n) := fun _ _ hle _ hx ↦
    mem_iInter₂.mpr fun i hki ↦ mem_iInter₂.mp hx i (hle.trans hki)
  have hc (n : ℕ) : range (V n) ∈ borelOmegaCovers X := by
    have he (x : X) : ∀ᶠ k in atTop, x ∈ V n k := by
      obtain ⟨k, hk⟩ := eventually_atTop.mp
        ((hu n).2.eventually_mem_of_injective (hv n) (hi n) x)
      exact eventually_atTop.mpr ⟨k, fun i hki ↦ hm n hki (mem_iInter₂.mpr hk)⟩
    have hp (k : ℕ) : V n k ≠ univ := by
      intro hfull
      have hfull' : v n k = univ := univ_subset_iff.mp (hfull ▸ hs n k)
      exact (hu n).2.not_univ (hfull' ▸ hv n k)
    refine ⟨isOmegaCover_range_of_eventually (V n) hp he, countable_range _, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact MeasurableSet.biInter (to_countable _) fun i _ ↦
      MeasurableSpace.GenerateMeasurable.basic _ ((hu n).1.isOpen _ (hv n i))
  obtain ⟨F, hf, hω⟩ := h _ hc
  choose k hk using fun n ↦ exists_bound_finite_subfamily (hm n) (F n) (hf n)
  refine ⟨fun n ↦ v n (k n), fun n ↦ hv n _, mem_omegaCovers_of_forall_finset_subset ?_ ?_ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hu n).1.isOpen _ (hv n _)
  · rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ hv n (k n))
  intro s
  obtain ⟨w, hw, hsw⟩ := hω.1.finite_subset s
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact ⟨_, mem_range_self n, fun _ hx ↦ hs n (k n) (hk n ⟨w, hn, hsw hx⟩)⟩

/-- Finite Borel ω-selection implies finite open γ-to-ω selection. -/
theorem SFinite.gamma_omega_of_borelOmega
    (h : SFinite (borelOmegaCovers X) (borelOmegaCovers X)) :
    SFinite (gammaCovers X) (omegaCovers X) :=
  h.sOne_gamma_omega_of_borelOmega.sFinite

namespace LuzinSum

/-- Coordinate γ-covers defeat every finite selection if each integer
sequence is the sum of two values of a continuous map. -/
theorem not_sFinite_of_sum (z : X → ℕ → ℤ) (hz : Continuous z)
    (hsum : ∀ t : ℕ → ℤ, ∃ x y : X, z x + z y = t) :
    ¬ SFinite (gammaCovers X) (omegaCovers X) := by
  classical
  let U (n k : ℕ) := {x | z x n < (k : ℤ)}
  have bad (x y : X) (b : ℕ → ℕ) (he : z x + z y = fun n ↦ (b n : ℤ) + b n) (n : ℕ)
      (hx : x ∈ U n (b n)) (hy : y ∈ U n (b n)) : False :=
    (add_lt_add (show z x n < (b n : ℤ) from hx)
      (show z y n < (b n : ℤ) from hy)).ne (congrFun he n)
  have hγ (n : ℕ) : range (U n) ∈ gammaCovers X := by
    apply range_mem_gammaCovers_of_eventually
    · exact fun _ ↦ isOpen_Iio.preimage ((continuous_apply n).comp hz)
    · intro k he
      obtain ⟨x, y, hxy⟩ := hsum (fun _ ↦ (k : ℤ) + k)
      exact bad x y (fun _ ↦ k) hxy n (he.symm ▸ mem_univ x) (he.symm ▸ mem_univ y)
    intro x
    filter_upwards [eventually_gt_atTop (z x n).toNat] with k hk
    change z x n < (k : ℤ)
    omega
  intro h
  obtain ⟨F, hf, hc⟩ := h _ hγ
  have hm (n : ℕ) : Monotone (U n) := fun _ _ hle _ hx ↦
    lt_of_lt_of_le hx (Int.ofNat_le.mpr hle)
  choose b hb using fun n ↦ exists_bound_finite_subfamily (hm n) (F n) (hf n)
  obtain ⟨x, y, he⟩ := hsum (fun n ↦ (b n : ℤ) + b n)
  obtain ⟨v, hv, hxy⟩ := hc.2.finite_subset {x, y}
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv
  exact bad x y b he n (hb n ⟨v, hn, hxy (by simp)⟩) (hb n ⟨v, hn, hxy (by simp)⟩)

/-- A full sumset yields two sets of reals retaining finite Borel
ω-selection whose union fails finite open γ-to-ω selection. -/
theorem obstruction {A B : Set (ℕ → ℤ)}
    (hsum : ∀ z : ℕ → ℤ, ∃ x ∈ A, ∃ y ∈ B, x + y = z)
    (hA : SFinite (borelOmegaCovers A) (borelOmegaCovers A))
    (hB : SFinite (borelOmegaCovers B) (borelOmegaCovers B)) :
    ∃ X Y : Set ℝ, SFinite (borelOmegaCovers X) (borelOmegaCovers X) ∧
      SFinite (borelOmegaCovers Y) (borelOmegaCovers Y) ∧
        ¬ SFinite (gammaCovers ↥(X ∪ Y)) (omegaCovers ↥(X ∪ Y)) := by
  let e : (ℕ → ℤ) ≃ₜ (ℕ → ℕ) :=
    Homeomorph.piCongrRight fun _ ↦ Equiv.intEquivNat.toHomeomorphOfDiscrete
  let f := baireReal ∘ e
  have he : IsEmbedding f := isEmbedding_baireReal.comp e.isEmbedding
  have h (C : Set (ℕ → ℤ)) (hc : SFinite (borelOmegaCovers C) (borelOmegaCovers C)) :
      SFinite (borelOmegaCovers ↥(f '' C)) (borelOmegaCovers ↥(f '' C)) :=
    hc.borelOmega_of_borel_surjective (he.homeomorphImage C).continuous.borel_measurable
      (he.homeomorphImage C).surjective
  refine ⟨f '' A, f '' B, h A hA, h B hB, ?_⟩
  rw [← image_union]
  let g := he.homeomorphImage (A ∪ B)
  apply not_sFinite_of_sum (fun x ↦ (g.symm x).val)
    (continuous_subtypeVal.comp g.symm.continuous)
  intro t
  obtain ⟨x, hx, y, hy, hxy⟩ := hsum t
  refine ⟨g ⟨x, Or.inl hx⟩, g ⟨y, Or.inr hy⟩, ?_⟩
  simpa only [Homeomorph.symm_apply_apply] using hxy

end LuzinSum

end TopologyByExample.SelectionPrinciples
