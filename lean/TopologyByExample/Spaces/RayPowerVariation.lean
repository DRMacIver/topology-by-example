/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RayPowerCompact
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Free coordinates in infinite closed-ray powers

Varying an unrestricted coordinate shows failure of isolation
and of the P-space property. The compact open bases have an exact
order-theoretic criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RayPowers

open Set Topology TopologicalSpace WithUpperSet

variable {I A : Type} [LinearOrder A]

theorem not_isolated [Infinite I] [Nontrivial A] : ¬ HasIsolatedPoint (Space I A) := by
  rintro ⟨x, hx⟩
  obtain ⟨F, hs⟩ := small (hx.mem_nhds (mem_singleton x))
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
  obtain ⟨a, ha⟩ := exists_ne (ofUpperSet (x i))
  obtain ⟨y, hy, he⟩ := (image_cylinder (x := x) hi).symm.subset (mem_univ (toUpperSet a))
  have hyx : y = x := hs hy
  exact ha (he.symm.trans (congrFun hyx i))

theorem not_p [Infinite I] [Nontrivial A] : ¬ PSpace (Space I A) := by
  intro h
  let e := Infinite.natEmbedding I
  obtain ⟨a, b, hab⟩ := exists_pair_lt A
  let V (n : ℕ) := {x : Space I A | toUpperSet b ≤ x (e n)}
  let x : Space I A := fun _ ↦ toUpperSet b
  have hx : x ∈ ⋂ n, V n := mem_iInter.mpr fun _ ↦ le_rfl
  obtain ⟨F, hs⟩ := small ((PSpace.isOpen_iInter V (fun _ ↦ coordinate _ _)).mem_nhds hx)
  have hf := F.finite_toSet.preimage e.injective.injOn
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset hf.toFinset
  have hi : e n ∉ F := fun h ↦ hn (hf.mem_toFinset.mpr h)
  obtain ⟨y, hy, he⟩ := (image_cylinder (x := x) hi).symm.subset (mem_univ (toUpperSet a))
  have hle : toUpperSet b ≤ y (e n) := mem_iInter.mp (hs hy) n
  exact hab.not_ge (hle.trans_eq he)

theorem nowhere_locally_compact [Infinite I] [Nonempty A] (h : ¬ ∃ a : A, IsBot a) :
    NowhereLocallyCompactSpace (Space I A) :=
  ⟨fun _ hk ↦ eq_empty_of_forall_notMem fun _ hx ↦
    h (bot_of_compact_nhds hk (mem_interior_iff_mem_nhds.mp hx))⟩

theorem prespectral (h : ∃ a : A, IsBot a) : PrespectralSpace (Space I A) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.1) fun x U hx hu ↦ ?_⟩
  obtain ⟨F, hs⟩ := small (hu.mem_nhds hx)
  exact ⟨_, ⟨cylinder_open x F, compact_cylinder h x F⟩, mem_cylinder _ _, hs⟩

end TopologyByExample.RayPowers
