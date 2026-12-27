/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Regions
public import TopologyByExample.Theorems.OpenApproximation.Saturation

/-!
# Extending locally constant predicates through square holes

To propagate a predicate across a perforated region, check that it is constant
along the part of each rim seen by the region. Filling each hole with that same
truth value then gives a locally constant predicate on the entire region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

variable {W D E : Square} {I J : Set Square} {x : P}

open OpenApproximation

variable {S : Set P} {p : P → Prop} {y : P}

/-- A proposition is locally constant on the indicated subset. -/
def Local (S : Set P) (p : P → Prop) : Prop :=
  ∀ x ∈ S, ∀ᶠ z in 𝓝 x, z ∈ S → (p x ↔ p z)

theorem Local.mono {U : Set P} (h : Local S p) (hs : U ⊆ S) : Local U p :=
  fun x hx ↦ (h x (hs hx)).mono fun _ hz h ↦ hz (hs h)

theorem Local.transfer (h : Local S p) (hc : IsPreconnected S) (hx : x ∈ S) (hy : y ∈ S) :
    p x ↔ p y := by
  have hv (z) (hz : z ∈ S) : ∃ U : Set P, IsOpen U ∧ z ∈ U ∧
      ∀ t ∈ U, t ∈ S → (p z ↔ p t) := by
    obtain ⟨U, hu, hu', hz'⟩ := _root_.mem_nhds_iff.mp (h z hz)
    exact ⟨U, hu', hz', fun _ ht ↦ hu ht⟩
  exact ⟨propagate hc p hv hx hy, propagate hc p hv hy hx⟩

/-- Propagate a predicate by filling in finitely many holes. -/
theorem Configuration.fill (H : Configuration W I) (hf : I.Finite)
    (hc : IsPreconnected S) (hs : S ⊆ W.disk) (hl : Local (domain W I ∩ S) p)
    (he : ∀ D ∈ I, ∀ x ∈ D.rim, x ∈ S → ∀ y ∈ D.rim, y ∈ S → (p x ↔ p y))
    (hx : x ∈ domain W I ∩ S) (hy : y ∈ domain W I ∩ S) : p x ↔ p y := by
  let L (D : Square) := ∃ z ∈ D.rim, z ∈ S ∧ p z
  let F (z : P) := (z ∈ domain W I ∧ p z) ∨ ∃ D ∈ I, z ∈ D.hole ∧ L D
  have hdom (z) (hz : z ∈ domain W I) : F z ↔ p z := by
    refine ⟨?_, fun h ↦ Or.inl ⟨hz, h⟩⟩
    rintro (⟨_, h⟩ | ⟨D, hd, h, _⟩)
    · exact h
    exact (hz.2 D hd h).elim
  have hhole (D) (hd : D ∈ I) (z) (hz : z ∈ D.hole) : F z ↔ L D := by
    refine ⟨?_, fun h ↦ Or.inr ⟨D, hd, hz, h⟩⟩
    rintro (⟨h, _⟩ | ⟨E, he, h, h'⟩)
    · exact (h.2 _ hd hz).elim
    by_cases ht : D = E
    · rwa [ht]
    exact (disjoint_left.mp (H.disjoint hd he ht) (D.hole_subset hz)
      (E.hole_subset h)).elim
  have cases' (z) (hz : z ∈ S) : z ∈ domain W I ∨ ∃ D ∈ I, z ∈ D.hole := by
    by_cases hv : ∃ D ∈ I, z ∈ D.hole
    · exact Or.inr hv
    exact Or.inl ⟨hs hz, fun D hd h ↦ hv ⟨D, hd, h⟩⟩
  have hF : Local S F := by
    intro z hz
    rcases cases' z hz with hz' | ⟨D, hd, hzd⟩
    · filter_upwards [nearby z hf, hl z ⟨hz', hz⟩] with t ht hzt
      intro hts
      rw [hdom z hz']
      rcases cases' t hts with ht' | ⟨D, hd, htd⟩
      · exact (hzt ⟨ht', hts⟩).trans (hdom _ ht').symm
      have hzD : z ∈ D.rim := by
        rw [← D.disk_sdiff]
        exact ⟨ht D hd (D.hole_subset htd), hz'.2 D hd⟩
      rw [hhole D hd t htd]
      refine ⟨fun h ↦ ⟨z, hzD, hz, h⟩, ?_⟩
      rintro ⟨u, hu, hu', hpu⟩
      exact (he D hd u hu hu' z hzD hz).mp hpu
    · filter_upwards [D.open_hole.mem_nhds hzd] with t ht
      exact fun _ ↦ (hhole D hd z hzd).trans (hhole D hd t ht).symm
  exact (hdom _ hx.1).symm.trans ((hF.transfer hc hx.2 hy.2).trans (hdom _ hy.1))

end TopologyByExample.CarpetPolygon
