/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Continuum
public import TopologyByExample.Theorems.PlanarLipschitz.Restriction
public import TopologyByExample.Theorems.PlanarLipschitz.Property

/-!
# Minimal invariant continua and the obstruction to local connectedness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K S : Set ℂ} {f : ℂ → ℂ}

/-- There is a minimal invariant subcontinuum on which the map is onto,
the displacement still lifts and there is a minimal compact subsystem
of uniform failures of local connectedness relative to that continuum. -/
theorem obstructed_continuum (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ M ⊆ K, IsCompact M ∧ IsConnected M ∧ f '' M = M ∧
      (∀ S ⊆ M, IsCompact S → IsConnected S → MapsTo f S S → S = M) ∧
      LiftsOn (fun x ↦ bearing (f x) x) M ∧
      ∃ b > 0, ∃ B ⊆ M, B.Nonempty ∧ IsCompact B ∧ f '' B = B ∧
        (∀ x ∈ B, closure (range fun n : ℕ ↦ f^[n] x) = B) ∧
          ∀ x ∈ B, Torn M b x := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨M, hs, hk', hc', he, hmin⟩ := minimal_continuum hk hc hf hm
  have hi : MapsTo f M M := fun _ hx ↦ he ▸ mem_image_of_mem f hx
  obtain ⟨E, _, _, _⟩ := D.restrict hs hk' hc' hi
  obtain ⟨B, hb, hne, hco, _, hbe, hd, ht⟩ := E.bad_set
  exact ⟨M, hs, hk', hc', he, hmin, ⟨E.A, E.continuous_arg, E.arg⟩,
    E.a / 2, half_pos E.pos, B, hb, hne, hco, hbe, hd, ht⟩

/-- A locally connected invariant continuum suffices even if it separates
the plane. Local connectedness is relative to the invariant continuum. -/
theorem fixed_of_locally_connected_invariant (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K) (hs : S ⊆ K)
    (hk' : IsCompact S) (hc' : IsConnected S) (hi : MapsTo f S S)
    [LocallyConnectedSpace S] : ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨E, _, _, _⟩ := D.restrict hs hk' hc' hi
  obtain ⟨B, hb, ⟨x, hx⟩, _, _, _, _, ht⟩ := E.bad_set
  exact ht _ hx (small_neighbourhoods (hb hx) (half_pos E.pos))

/-- The image of any single iterate can supply the locally connected
invariant subcontinuum. -/
theorem fixed_of_locally_connected_iterate (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (n : ℕ) [LocallyConnectedSpace (f^[n] '' K)] : ∃ x ∈ K, f x = x := by
  have hf' := hf.iterate hm n
  refine fixed_of_locally_connected_invariant hk hc ho hf hm (hm.iterate n).image_subset
    (hk.image_of_continuousOn hf') (hc.image _ hf') ?_
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨f x, hm hx, (iterate_succ_apply f n x).symm.trans (iterate_succ_apply' f n x)⟩

end TopologyByExample.PlanarLipschitz
