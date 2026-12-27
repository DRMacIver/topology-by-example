/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Uniform
public import TopologyByExample.Theorems.CoreCube.Exceptions

/-!
# A single tail bound above compact subsets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

/-- Points over which the chosen sites have adequate tails at level `n`. -/
def safe (U : Set (Space A S T)) (E : Set A.D) (n : ℕ) : Set A.B :=
  {b | base b ∈ U ∧ ∀ d ∈ E, d.val = b → d ∈ A.active →
    ∀ j ≥ n, ∀ i, row (d, j) i ∈ U}

omit [TopologicalSpace S] [TopologicalSpace T] in
theorem safe_mono (U : Set (Space A S T)) (E : Set A.D) :
    Monotone fun n ↦ interior (safe U E n) := by
  intro n m hnm
  apply interior_mono
  exact fun _ h ↦ ⟨h.1, fun d hd he ha j hj ↦ h.2 d hd he ha j (hnm.trans hj)⟩

variable {K U : Set (Space A S T)}

theorem trace_of_sites (hu : Opens U) (hs : K ⊆ U) :
    foot '' K ⊆ base ⁻¹' U := by
  rintro _ ⟨x, hx, rfl⟩
  exact hu.site _ (hs hx)

/-- Above a compact set a single bound suffices in the uniform case. -/
theorem safe_uniform (ha : A.uniform = true) (hk : IsCompact K)
    (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ n, foot '' K ⊆ interior (safe U univ n) := by
  refine (hk.image continuous_foot).elim_directed_cover _ (fun _ ↦ isOpen_interior)
    ?_ (safe_mono U univ).directed_le
  intro b hb
  obtain ⟨V, hv, hbv, n, hn⟩ := tube_inside ha hu
    (trace_of_sites (open_iff.mp hu) hs hb)
  refine mem_iUnion.mpr ⟨n, interior_maximal ?_ hv hbv⟩
  refine fun c hc ↦ ⟨hn (base_tube.mpr hc), ?_⟩
  rintro d _ rfl hd j hj i
  exact hn (row_tube.mpr ⟨hc, hd, hj⟩)

/-- A bound suffices for all sites occupied by a compact set in the
pointwise case, since these form a finite set. -/
theorem safe_pointwise (ha : A.uniform = false) (hk : IsCompact K)
    (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ n, foot '' K ⊆ interior (safe U (occupied K) n) := by
  classical
  let E := occupied K ∩ A.active
  have h : ∀ d ∈ E, ∃ n : ℕ, ∀ j ≥ n, ∀ i, row (d, j) i ∈ U := by
    rintro d ⟨⟨j, i, hi⟩, hd⟩
    exact has_tail hu d hd ((open_iff.mp hu).site _ (hs hi))
  choose! f hf using h
  have he : E.Finite := (finite_occupied ha hk).subset inter_subset_left
  obtain ⟨n, hn⟩ := (he.image f).bddAbove
  refine ⟨n, (trace_of_sites (open_iff.mp hu) hs).trans
    (interior_maximal ?_ (open_iff.mp hu).trace)⟩
  exact fun _ hb ↦ ⟨hb, fun d hd _ hda j hj ↦ hf d ⟨hd, hda⟩ j
    ((hn (mem_image_of_mem _ ⟨hd, hda⟩)).trans hj)⟩

theorem safe_bound (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∃ (E : Set A.D) (n : ℕ), (E.Finite ∨ E = univ) ∧ occupied K ⊆ E ∧
      foot '' K ⊆ interior (safe U E n) := by
  cases ha : A.uniform with
  | false =>
    obtain ⟨n, hn⟩ := safe_pointwise ha hk hu hs
    exact ⟨_, n, .inl (finite_occupied ha hk), subset_rfl, hn⟩
  | true =>
    obtain ⟨n, hn⟩ := safe_uniform ha hk hu hs
    exact ⟨_, n, .inr rfl, subset_univ _, hn⟩

end Space

end TopologyByExample.CoreCube
