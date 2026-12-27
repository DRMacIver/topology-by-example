/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaApproximation
public import TopologyByExample.Spaces.RankedSigmaCutoff

/-!
# Avoiding a support covered by countably many pieces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A : Type}

/-- Select at most continuum many labels so that the existence of a tuple
outside them implies internal avoidance of any admitted support. -/
theorem avoidance (T : Set (ℕ → Label A)) (ht : ∀ t ∈ T, ∀ i, Eligible (t i)) :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧ ∀ t ∈ T, (∀ i, t i ∉ M) →
      ∀ S ∈ supports A, ∃ u ∈ T, range u ⊆ M ∧ ∀ i, u i ∉ S := by
  choose C hc ha using at_cutoff T ht
  obtain ⟨r₀, -⟩ := bound_height (I := Empty) (mk_le_aleph0.trans aleph0_le_continuum)
    (fun i ↦ nomatch i)
  have : Nonempty Height := ⟨r₀⟩
  choose! r hr using fun K : Set (Label A) ↦ fun hk : K.Countable ↦
    bound_height (countable_le hk) fun d : K ↦ rank d.val
  obtain ⟨M, hM, hcl⟩ := closed_hull (fun K ↦ C (r K)) (fun K _ ↦ hc _)
  refine ⟨M, hM, fun t h hmiss S hS ↦ ?_⟩
  obtain ⟨P, hp, hg⟩ := (cover_of_mem hS).2.2
  obtain ⟨K, hk, hdet⟩ := detects hp.1 M
  have hsub : C (r K) ⊆ M := hcl _ hk
  have hθ : ∀ p ∈ P, ∀ d ∈ M, p.1 ≤ rank d → p.1 ≤ r K := by
    intro p hP d hd hle
    obtain ⟨a, ha, hag⟩ := hdet p hP d hd hle
    exact hag.trans (hr K hk.1 ⟨a, ha⟩).le
  obtain ⟨b, hb, hv, happrox⟩ := ha (r K) t h (fun i hi ↦ hmiss i (hsub hi))
  obtain ⟨H, hH, htest⟩ := simultaneous hp.1 hg hv
  obtain ⟨u, hu, hub, hm, he, htrace⟩ := happrox H hH
  refine ⟨u, hu, hub.trans hsub, fun i hi ↦ ?_⟩
  obtain ⟨p, hP, hpi⟩ := hp.2 _ hi
  have hlt := below hθ (hb.trans hsub) he hP ((hg p hP).1 _ hpi)
  exact hm i (htest p hP i hlt _ hpi (htrace i))

end TopologyByExample.RankedSigma
