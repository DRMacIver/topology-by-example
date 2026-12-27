/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OdSpace.Limit
public import TopologyByExample.Spaces.OdSpace.Injective
public import TopologyByExample.Theorems.TinyBundle037
import TopologyByExample.Theorems.SparseTwin011

/-!
# Proper subcontinua of the generalized Ingram example

For a proper subcontinuum the late projections omit the centre. Indeed, arbitrarily late
visits to the centre would give outer marks in every projection and hence cofinally many
full projections by the two-step covering property. Once the centre is avoided at both
ends of a bond, a single further observation suffices. Either the domain meets the outer
marks, or the image eventually misses them. In both cases the restriction is injective.
This argument also handles the truncated peaks in the subdivision word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OdSpace

open SequentialInverseLimit

variable {n : ℕ} {A : Set (Space n)}

/-- The projected set meets the outer half of a leg. -/
def ReachesTail (A : Set (Space n)) (k : ℕ) : Prop := ∃ x ∈ stage n k '' A, Tail x

theorem ReachesTail.prev {k : ℕ} (h : ReachesTail A (k + 1)) : ReachesTail A k := by
  obtain ⟨x, hx, ht⟩ := h
  refine ⟨bond x, ?_, ht.bond_mem⟩
  rw [← bond_image_stage]
  exact mem_image_of_mem _ hx

theorem ReachesTail.earlier {k l : ℕ} (h : ReachesTail A l) (hkl : k ≤ l) :
    ReachesTail A k := by
  induction l, hkl using Nat.le_induction with
  | base => exact h
  | succ l _ ih => exact ih h.prev

theorem reachesTail_of_origin {k : ℕ} (h : origin (n + 1) ∈ stage n (k + 1) '' A) :
    ReachesTail A k := by
  refine ⟨_, ?_, tail_bond_origin n⟩
  rw [← bond_image_stage]
  exact mem_image_of_mem _ h

theorem stage_preconnected (hc : IsPreconnected A) (k : ℕ) :
    IsPreconnected (stage n k '' A) := hc.image _ (stage n k).continuous.continuousOn

theorem full_of_origin_of_tail (hc : IsPreconnected A) {k : ℕ}
    (ho : origin (n + 1) ∈ stage n (k + 2) '' A) (ht : ReachesTail A (k + 2)) :
    stage n k '' A = univ := by
  have h := stretch (stage_preconnected hc _) ho ht
  rwa [bond_image_stage, bond_image_stage] at h

/-- A compact connected proper subset has projections avoiding the centre from
some stage onwards. -/
theorem eventually_avoids_origin (hk : IsCompact A) (hc : IsPreconnected A) (hp : A ≠ univ) :
    ∃ N, ∀ k ≥ N, origin (n + 1) ∉ stage n k '' A := by
  by_contra! h
  have ht (k : ℕ) : ReachesTail A k := by
    obtain ⟨l, hl, ho⟩ := h (k + 1)
    cases l with
    | zero => omega
    | succ l => exact (reachesTail_of_origin ho).earlier (by omega)
  apply hp
  apply eq_univ_of_cofinally_full_projections (X := fun _ ↦ Star (n + 1)) (system n) hk
  intro k
  obtain ⟨l, hl, ho⟩ := h (k + 2)
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (show 2 ≤ l by omega)
  rw [Nat.add_comm 2 j] at ho
  exact ⟨j, by omega, full_of_origin_of_tail hc ho (ht _)⟩

/-- From some stage onwards the bond is injective on each projected proper subcontinuum. -/
theorem eventually_injOn_bond (hk : IsCompact A) (hc : IsPreconnected A) (hp : A ≠ univ) :
    ∃ N, ∀ k ≥ N, InjOn bond (stage n (k + 1) '' A) := by
  obtain ⟨M, hM⟩ := eventually_avoids_origin hk hc hp
  have ht : ∃ N, ∀ k ≥ N, ReachesTail A (k + 1) ∨ ¬ ReachesTail A k := by
    by_cases h : ∀ k, ReachesTail A k
    · exact ⟨0, fun k _ ↦ .inl (h _)⟩
    obtain ⟨N, hN⟩ := not_forall.mp h
    exact ⟨N, fun k hnk ↦ .inr (fun hk' ↦ hN (hk'.earlier hnk))⟩
  obtain ⟨N, hN⟩ := ht
  refine ⟨max M N, fun k hk' ↦ injOn_bond (stage_preconnected hc _) (hM _ (by omega))
    (by rw [bond_image_stage]; exact hM _ (by omega)) ?_⟩
  rcases hN k (by omega) with ht | ht
  · exact .inl ht
  · refine .inr fun x hx h ↦ ht ⟨bond x, ?_, h⟩
    rw [← bond_image_stage]
    exact mem_image_of_mem _ hx

/-- Every nondegenerate proper subcontinuum is an arc. -/
theorem proper_arc (A : Set (Space n)) (hk : IsCompact A) (hc : IsConnected A)
    (hnt : A.Nontrivial) (hp : A ≠ univ) : Nonempty (↥A ≃ₜ unitInterval) := by
  obtain ⟨M, hM⟩ := eventually_avoids_origin hk hc.isPreconnected hp
  obtain ⟨N, hN⟩ := eventually_injOn_bond hk hc.isPreconnected hp
  let k := max M N
  have hinj : InjOn (stage n k) A :=
    injOn_projection_of_injOn_bonding (X := fun _ ↦ Star (n + 1))
      (system n) k (fun m hm ↦ hN m ((le_max_right _ _).trans hm))
  obtain ⟨i, hi⟩ := single_direction (stage_preconnected hc.isPreconnected k)
    (hM k (le_max_left _ _))
  have : CompactSpace ↥A := isCompact_iff_compactSpace.mp hk
  have : ConnectedSpace ↥A := isConnected_iff_connectedSpace.mp hc
  have : Nontrivial ↥A := hnt.coe_sort
  apply exists_homeomorph_unitInterval_of_injective_real
    ((continuous_coord i).comp ((stage n k).continuous.comp continuous_subtypeVal))
  intro x y he
  apply Subtype.ext
  apply hinj x.property y.property
  exact (eq_leg_of_ne (hi _ (mem_image_of_mem _ x.property))).trans
    ((congrArg (leg i) he).trans (eq_leg_of_ne (hi _ (mem_image_of_mem _ y.property))).symm)

/-- The space cannot be a union of two proper subcontinua, since at a late common stage
neither projected set contains the centre. -/
theorem indecomposable (n : ℕ) : IndecomposableSpace (Space n) := by
  intro A B hk hc hk' hc' hab
  by_contra! hn
  obtain ⟨M, hM⟩ := eventually_avoids_origin hk hc hn.1
  obtain ⟨N, hN⟩ := eventually_avoids_origin hk' hc' hn.2
  obtain ⟨x, hx⟩ := surjective_stage n (max M N) (origin (n + 1))
  have hu : x ∈ A ∪ B := by rw [hab]; trivial
  rcases hu with h | h
  · exact hM _ (le_max_left _ _) ⟨x, h, hx⟩
  · exact hN _ (le_max_right _ _) ⟨x, h, hx⟩

end TopologyByExample.OdSpace
