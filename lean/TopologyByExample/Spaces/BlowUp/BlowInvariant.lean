/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowFull
public import TopologyByExample.Spaces.BlowUp.CPProfile

/-!
# Homological invariants of a blow-up

The exceptional divisor adds a free generator in each positive even
degree strictly below the top. Torsion-freeness is preserved in both
directions. Blowing up a homology sphere gives projective homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp

open CWManifolds CWComplexes

variable {M : Type} [TopologicalSpace M] [CompactSpace M] [T2Space M] {m : ℕ}
  (b : Ball M (m + 1))

/-- The blow-up of a homology sphere has the homology of complex projective
space. The coefficient ring need not be a field. -/
theorem projective_homology {R : Type} [CommRing R]
    (h : RankOneHomology R M {2 * (m + 1)}) : ProjectiveHomology R (Space b) (m + 1) := by
  have hd : Disjoint (degrees m) {2 * (m + 1)} := by
    rw [Finset.disjoint_singleton_right, ProjectiveHomology.mem]
    rintro ⟨i, _, hi, he⟩
    omega
  have he : degrees (m + 1) = degrees m ∪ {2 * (m + 1)} := by
    simp only [degrees, Finset.range_add_one, Finset.image_insert, Finset.union_singleton]
  unfold ProjectiveHomology
  rw [he]
  exact RankOneHomology.of_sum (CP.homology R m) h hd (positive_homology b R)

/-- Equivalently, for a field it suffices to specify the vanishing in
all other degrees and top Betti number one. -/
theorem projective_of_ranks {K : Type} [Field K]
    (hv : ∀ j, 1 ≤ j → j ≠ 2 * (m + 1) → Subsingleton (SingularHomology K M j))
    (ht : Module.finrank K (SingularHomology K M (2 * (m + 1))) = 1) :
    ProjectiveHomology K (Space b) (m + 1) := by
  apply projective_homology
  refine ⟨by simp, fun j hj ↦ ?_, fun j hj ha ↦ hv j hj (fun h ↦ ha (Finset.mem_singleton.mpr h))⟩
  rw [Finset.mem_singleton] at hj
  subst j
  obtain ⟨e⟩ := Module.nonempty_linearEquiv_of_finrank_eq_one ht
  exact ⟨e.symm⟩

/-- Vanishing of first integral homology is unchanged. -/
theorem first_iff : TrivialFirstHomologySpace (Space b) ↔ TrivialFirstHomologySpace M := by
  let e := LinearEquiv.ofBijective (singularHomologyMap ℤ (down b) 1).hom
    (down_homology_bijective b ℤ 1 le_rfl (Or.inl odd_one))
  constructor
  · intro h
    have := h.out
    exact ⟨e.symm.toEquiv.subsingleton⟩
  · intro h
    have := h.out
    exact ⟨e.toEquiv.subsingleton⟩

/-- Adding free homology preserves and reflects torsion-freeness. -/
theorem torsionFreeHomology_iff [PathConnectedSpace M] [PathConnectedSpace (Space b)] :
    TorsionFreeHomologySpace (Space b) ↔ TorsionFreeHomologySpace M := by
  constructor
  · intro h
    refine ⟨fun j ↦ ?_⟩
    cases j with
    | zero => exact torsionFree_of_linearEquiv_int (pathConnectedSingularHomologyZeroEquiv ℤ)
    | succ j =>
      intro x k hk hx
      obtain ⟨e⟩ := positive_homology b ℤ (j + 1) (by omega)
      have hz := h.out _ (e (0, x)) k hk (by
        rw [← map_nsmul, Prod.smul_mk, smul_zero, hx]
        exact map_zero e)
      exact congrArg Prod.snd ((map_eq_zero_iff _ e.injective).mp hz)
  · intro h
    refine ⟨fun j ↦ ?_⟩
    cases j with
    | zero => exact torsionFree_of_linearEquiv_int (pathConnectedSingularHomologyZeroEquiv ℤ)
    | succ j =>
      intro z k hk hz
      obtain ⟨e⟩ := positive_homology b ℤ (j + 1) (by omega)
      obtain ⟨⟨x, y⟩, rfl⟩ := e.surjective z
      rw [← map_nsmul, map_eq_zero_iff _ e.injective] at hz
      have hx := (CP.torsionFree m).out _ x k hk (congrArg Prod.fst hz)
      have hy := h.out _ y k hk (congrArg Prod.snd hz)
      rw [hx, hy]
      exact map_zero e

end TopologyByExample.BlowUp
