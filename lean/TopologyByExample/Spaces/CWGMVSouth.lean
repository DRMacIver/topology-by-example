/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWGMVLow

/-!
# The southern inclusion in low degrees

The map from the overlap onto the northern piece induces an
isomorphism in each of two adjacent degrees. Exactness identifies
the homology of the southern piece with the homology of the total
space in the higher degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWGMV

open Set CWGBundle

attribute [local instance high] Prod.instModule

variable {G E : Type} [Group G] [TopologicalSpace G] [NormedAddCommGroup E]
  [InnerProductSpace ℝ E] [MulAction G (S E)] (d : Data G E)
  [ContinuousSMul G (S E)] [IsTopologicalGroup G]
  [PathConnectedSpace d.H]

variable {k n : ℕ}

omit [IsTopologicalGroup G] [PathConnectedSpace d.H] in
private theorem out_zero_left (y : H (B d) n) :
    mayerVietorisOut ℤ (A d) (B d) n (0, y) = push (mvInclVToX (B d)) n y := by
  change push (mvInclUToX (A d)) n 0 + push (mvInclVToX (B d)) n y = _
  rw [map_zero, zero_add]

theorem south_injective_low (s : d.Equator ≃ₜ EuclSphere k) (hn : n < k) :
    Function.Injective (push (mvInclVToX (B d)) n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro y hy
  rw [← out_zero_left] at hy
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_mid ℤ (openA d) (openB d) (coverAB d) n _).mp hy
  have he : z = 0 := by
    apply (north_bijective_low d s hn).1
    rw [map_zero]
    exact congrArg Prod.fst hz
  rw [he, map_zero] at hz
  exact (congrArg Prod.snd hz).symm

theorem south_surjective_low (s : d.Equator ≃ₜ EuclSphere k) (hn : n + 1 < k) :
    Function.Surjective (push (mvInclVToX (B d)) (n + 1)) := by
  intro x
  let δ := mayerVietorisBoundary ℤ (openA d) (openB d) (coverAB d) n
  have hδ : δ x = 0 := by
    apply (north_bijective_low d s (Nat.lt_of_succ_lt hn)).1
    rw [map_zero]
    exact congrArg Prod.fst
      ((mayerVietoris_exact_left ℤ (openA d) (openB d) (coverAB d) n (δ x)).mpr ⟨x, rfl⟩)
  obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℤ (openA d) (openB d) (coverAB d) n x).mp hδ
  obtain ⟨z, hz⟩ := (north_bijective_low d s hn).2 p.1
  let q := mayerVietorisIn ℤ (A d) (B d) (n + 1) z
  have hq : mayerVietorisOut ℤ (A d) (B d) (n + 1) q = 0 :=
    (mayerVietoris_exact_mid ℤ (openA d) (openB d) (coverAB d) (n + 1) q).mpr ⟨z, rfl⟩
  have he : (0, p.2 - q.2) = p - q := by
    refine Prod.ext ?_ rfl
    exact (sub_eq_zero.mpr (show p.1 = q.1 from hz.symm)).symm
  refine ⟨p.2 - q.2, ?_⟩
  rw [← out_zero_left, he, map_sub, hp, hq, sub_zero]

theorem south_bijective_low (s : d.Equator ≃ₜ EuclSphere k) (hn : n + 1 < k) :
    Function.Bijective (push (mvInclVToX (B d)) (n + 1)) :=
  ⟨south_injective_low d s hn, south_surjective_low d s hn⟩

end TopologyByExample.CWGMV
