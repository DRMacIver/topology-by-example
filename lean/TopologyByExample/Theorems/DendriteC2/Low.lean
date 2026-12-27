/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Regions
public import TopologyByExample.Theorems.NFoldCells.Cube

/-!
# Detection of regular members by the five-cube test

A family on the regular part has no three-od in any of its sweeps.
Consequently two components together support at most four independent
parameters. We use this to give one half of the intrinsic description
of regular members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {Z W X : Type*} [TopologicalSpace Z] [TopologicalSpace W] [TopologicalSpace X]

/-- The points near which a five-cube cannot be injected continuously. -/
def low (Z : Type*) [TopologicalSpace Z] : Set Z :=
  {z | ∃ U, IsOpen U ∧ z ∈ U ∧ ¬ ∃ f : Cube 5 → Z,
    Continuous f ∧ Injective f ∧ ∀ p, f p ∈ U}

/-- The low-dimensional part is preserved by homeomorphisms. -/
theorem map_low (e : Z ≃ₜ W) {z : Z} (h : z ∈ low Z) : e z ∈ low W := by
  obtain ⟨U, hu, hz, hn⟩ := h
  refine ⟨e.symm ⁻¹' U, hu.preimage e.symm.continuous, by simpa, ?_⟩
  rintro ⟨f, hf, hi, h⟩
  exact hn ⟨e.symm ∘ f, e.symm.continuous.comp hf, e.symm.injective.comp hi, h⟩

/-- Characterization of the image of the low-dimensional part. -/
theorem low_iff (e : Z ≃ₜ W) (z : Z) : e z ∈ low W ↔ z ∈ low Z :=
  ⟨fun h ↦ by simpa using map_low e.symm h, map_low e⟩

variable [Tree X]

/-- No connected subset of the regular part can contain a three-od. -/
theorem regular_od {S : Set X} {n : ℕ} (ho : HasOd (regular X) S n) : n ≤ 2 := by
  obtain ⟨A, -, ha, -, hs, B, hb⟩ := ho
  choose x hx using fun i ↦ (hb.branch i).outside
  have hn (i j k : Fin n) (hij : i ≠ j) (hik : i ≠ k) : x i ∉ arcHull (x j) (x k) := by
    have hc := ha.union (hb.branch j).meets (hb.branch j).connected
    have hc' := hc.union ((hb.branch k).meets.mono (inter_subset_inter_left _ subset_union_left))
      (hb.branch k).connected
    intro h
    rcases arcHull_subset hc'.isPreconnected (.inl (.inr (hx j).1)) (.inr (hx k).1) h with
      (h | h) | h
    · exact (hx i).2 h
    · exact (hx i).2 (hb.independent hij ⟨(hx i).1, h⟩)
    · exact (hx i).2 (hb.independent hik ⟨(hx i).1, h⟩)
  by_contra! h
  let i : Fin n := ⟨0, by omega⟩
  let j : Fin n := ⟨1, by omega⟩
  let k : Fin n := ⟨2, h⟩
  have hi (a) : x a ∈ body A B := branch_subset a (hx a).1
  rcases between_three (hb.connected ha).isPreconnected
      (fun _ h ↦ regular_not_branch (hb.subset hs h)) (hi i) (hi j) (x k) with h | h | h
  · exact hn i j k (by simp [i, j]) (by simp [i, k]) h
  · exact hn j i k (by simp [j, i]) (by simp [j, k]) h
  · exact hn k i j (by simp [k, i]) (by simp [k, j]) h

/-- The upper Vietoris set of members avoiding branching has no five-cube. -/
theorem regular_low {K : Member X} (h : K.val ⊆ regular X) : K ∈ low (Member X) := by
  refine ⟨Member.inside (regular X), Member.inside_open regular_open, h, ?_⟩
  rintro ⟨f, hf, hi, hs⟩
  let F : Cube 5 → Set X := fun p ↦ (f p).val
  have hv : Varies F := Member.continuous_iff.mp hf
  have hi' : Injective F := fun _ _ he ↦ hi (Member.ext he)
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  obtain ⟨k, hk, U, W, ho, hw, he⟩ := hv.localize (fun p ↦ (f p).closed)
    (fun p ↦ (f p).nonempty) (by decide : 1 ≤ 2) (fun p ↦ (f p).covered)
  obtain ⟨g, hg, hg', hW⟩ := shrink_cube ho hw
  have hh := he g hW
  let G (i : Fin k) (p : Cube 5) := F (g p) ∩ closure (U i)
  have hG (i) : Family (G i) := hh.family (hv.comp hg) i
  let H (_ : Fin k) := regular X
  have hc (i) : Control univ (H i) (G i) :=
    (hG i).control fun p ↦ inter_subset_left.trans (hs (g p))
  have hn (i) : ¬ HasOd (H i) ∅ 3 := fun h ↦ (by decide : ¬3 ≤ 2) (regular_od h)
  obtain ⟨p, -, r, hr, ha⟩ := extract hG (hh.distinguish (hi'.comp hg')) (by decide) hn
    5 univ isClosed_univ (cube_not_thin 5) H (fun _ ↦ subset_rfl) hc
  have hle : (∑ i, r i) ≤ ∑ _i : Fin k, 2 :=
    Finset.sum_le_sum fun i _ ↦ regular_od (ha i)
  simp [hr] at hle
  omega

end TopologyByExample.DendriteC2
