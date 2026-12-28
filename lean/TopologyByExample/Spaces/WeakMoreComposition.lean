/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreConditionalSwap

/-!
# Failure of compact-open composition at the identity

Exchanging two rows transports a point of one fixed compact set to
where the conditional transposition moves the distinguished coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

open Row

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I}

theorem Row.transports (c : Coordinates L Labels) (r n : ℕ) :
    conditional G c (r, n) (exchange G c (r, n) (point G L (table c) n (n + 1))) ∈
      moved G L (c.index none) := by
  let x := point G L (table c) n (n + 1)
  have h (k : ℕ) (hk : k < n + 1) :
      exchange G c (r, n) x ∈ moved G L (table c (r, k)) :=
    (exchange_moved c r n k x).mpr (point_test _ _ _ k hk)
  exact (conditional_moved c (r, n) (x := exchange G c (r, n) x)
    (fun k hk ↦ h k (Nat.lt_succ_of_lt hk))).mpr (h n n.lt_succ_self)

variable [Infinite I]

theorem composition_discontinuous :
    let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
    ¬ContinuousAt (fun p : (Mixed G L ≃ₜ Mixed G L) × (Mixed G L ≃ₜ Mixed G L) ↦
      p.1.trans p.2) (Homeomorph.refl _, Homeomorph.refl _) := by
  intro _ hc
  obtain ⟨c⟩ := countable_coordinates (L := L) (D := Labels)
  let K := insert (centre G L) (range fun n ↦ point G L (table c) n (n + 1))
  have hk : IsCompact K := compact_points _ _
  let U := (moved G L (c.index none))ᶜ
  have hu : IsOpen U := (moved_clopen _).isClosed.isOpen_compl
  have hs : K ⊆ U := by
    rintro x (rfl | ⟨n, rfl⟩)
    · exact centre_not_moved
    intro h
    obtain ⟨k, _, he⟩ := (point_moved _ _ _ _).mp h
    exact Option.some_ne_none (n, k) (c.index.injective he)
  let W := {f : Mixed G L ≃ₜ Mixed G L | MapsTo f K U}
  have hw : IsOpen W :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hk hu).preimage continuous_induced_dom
  have hm : (Homeomorph.refl _).trans (Homeomorph.refl _) ∈ W := fun _ hx ↦ hs hx
  have ht := (hc.tendsto.comp ((exchange_limit (G := G) c).prodMk_nhds
    (conditional_limit c))).eventually (hw.mem_nhds hm)
  obtain ⟨r, hr⟩ := (eventually_curry_iff.mp ht).exists
  obtain ⟨n, hn⟩ := hr.exists
  exact hn (.inr (mem_range_self n)) (transports c r n)

theorem not_compact_open_homeo_group : ¬CompactOpenHomeoGroup (Mixed G L) := by
  intro h
  let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
  exact composition_discontinuous h.continuous_comp.continuousAt

end TopologyByExample.WeakProduct.Switch
