/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Concentrate

/-!
# Perturbing a countable set by a null sequence

Use sufficiently late terms to place each point in a prescribed target.
Assign the indices so that an injective sequence in the image lifts to
one in the original set with the same limit. Applied to the entire union
of a concentrated family, this shows that translates by nonidentity
elements already suffice for capture.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [Countable G]

/-- Small perturbations can enforce a target property without creating
new limits of injective sequences. -/
theorem perturb {s : ℕ → G} (hs : Tendsto s atTop (𝓝 1)) {D : Set G}
    (T : Set G) (hp : ∀ d ∈ D, ∃ᶠ n in atTop, s n * d ∈ T) :
    ∃ B ⊆ T,
      (∀ V ∈ 𝓝 (1 : G), (D ∩ V).Infinite → ∃ v ∈ V, ∃ w ∈ V, v * w ∈ B) ∧
      ∀ (u : ℕ → G) (x : G), Injective u → (∀ n, u n ∈ B) → Tendsto u atTop (𝓝 x) →
        ∃ t : ℕ → G, Injective t ∧ (∀ n, t n ∈ D) ∧ Tendsto t atTop (𝓝 x) := by
  obtain ⟨e, he⟩ := exists_injective_nat G
  choose! k hk ht using fun d hd ↦ frequently_atTop.mp (hp d hd) (e d)
  let f (d : G) := s (k d) * d
  refine ⟨f '' D, image_subset_iff.mpr (fun _ h ↦ ht _ h), ?_, ?_⟩
  · intro V hv hi
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hs.eventually (eventually_mem_set.mpr hv))
    obtain ⟨d, ⟨hd, hd'⟩, hn⟩ := hi.exists_notMem_finite
      ((finite_lt_nat m).preimage he.injOn)
    have hmd : m ≤ e d := le_of_not_gt hn
    exact ⟨s (k d), hm _ (hmd.trans (hk d hd)), d, hd', mem_image_of_mem f hd⟩
  · intro u x hi hu hl
    choose t hd htu using hu
    have hti : Injective t := fun m n heq ↦ hi
      ((htu m).symm.trans ((congrArg f heq).trans (htu n)))
    have hkt : Tendsto (k ∘ t) atTop atTop := tendsto_atTop_mono
      (fun n ↦ hk _ (hd n)) (he.comp hti).nat_tendsto_atTop
    have hh := (hs.comp hkt).inv.mul hl
    rw [inv_one, one_mul] at hh
    refine ⟨t, hti, hd, hh.congr fun n ↦ ?_⟩
    simp only [comp_apply, ← htu n, f, inv_mul_cancel_left]

variable {D : ℕ → Set G} {α : Ordinal.{0}}

/-- For every null sequence some nonidentity right translate is eventually
in the capturing set. -/
theorem Concentrated.shift (h : Concentrated D) (P : Trap G α)
    (hr : QagtPartQ3.IsRemotelySequentialSpace G) (s : ℕ → G) (hs : Tendsto s atTop (𝓝 1)) :
    ∃ p : G, p ≠ 1 ∧ ∀ᶠ n in atTop, s n * p ∈ P.carrier := by
  by_contra hn
  have hp (d) (hd : d ∈ ⋃ i, D i) : ∃ᶠ n in atTop, s n * d ∈ P.carrierᶜ := by
    have hne : d ≠ 1 := fun he ↦ h.avoids (he ▸ hd)
    exact not_eventually.mp fun ht ↦ hn ⟨d, hne, ht⟩
  obtain ⟨B, hb, hv, ht⟩ := perturb hs _ hp
  have hcl : (1 : G) ∈ closure B := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨V, hV, hvv⟩ := exists_nhds_one_split hu
    obtain ⟨i, hi⟩ := h.vd V hV
    obtain ⟨v, h1, w, h2, he⟩ := hv V hV (hi.mono
      (inter_subset_inter (subset_iUnion D i) Subset.rfl))
    exact ⟨_, hvv _ h1 _ h2, he⟩
  have h1 : (1 : G) ∈ P.carrier := (P.catches _ tendsto_const_nhds).exists.choose_spec
  have hnc : ¬ IsClosed B := fun hc ↦ hb (hc.closure_eq.subset hcl) h1
  obtain ⟨u, x, hi, hu, hl⟩ := hr _ hnc
  obtain ⟨t, hti, htd, htl⟩ := ht _ _ hi hu hl
  have hx := h.only t x hti htd htl
  subst x
  obtain ⟨n, he⟩ := (P.catches u hl).exists
  exact hb (hu n) he

end TopologyByExample.OpenProblems.Resolved.IdealGroups
