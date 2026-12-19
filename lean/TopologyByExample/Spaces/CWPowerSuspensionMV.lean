/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# Splitting cycles over a binary open cover

Subdivide a cycle until each simplex belongs to one of the two opens. Exactness
of the Mayer--Vietoris sequence on chains gives one cycle in the intersection
which represents the two resulting boundaries with opposite signs. Keeping the
bounding chain for the subdivision explicit allows evaluation by cochains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.CWPower

variable (R : Type) [CommRing R] {X : Type} [TopologicalSpace X] {U V : Set X} {n : ℕ}

private theorem small_split (z : SmallChain R U V n) :
    ∃ (u : ConcreteChain R U n) (v : ConcreteChain R V n),
      smallChainIncl R U V n z =
        concreteMapChain R (mvInclUToX U) n u + concreteMapChain R (mvInclVToX V) n v := by
  let S := mayerVietorisShortComplex R U V
  have hg : Epi (S.g.f n) :=
    ((HomologicalComplex.shortExact_iff_degreewise_shortExact S).mp
      (mayerVietorisShortExact R U V) n).epi_g
  obtain ⟨⟨u, v⟩, huv⟩ := (ModuleCat.epi_iff_surjective _).mp hg z
  change smallMapFromU R U V n u + smallMapFromV R U V n v = z at huv
  refine ⟨u, v, ?_⟩
  rw [← huv, map_add, ← LinearMap.comp_apply, smallChainIncl_comp_smallMapFromU,
    ← LinearMap.comp_apply, smallChainIncl_comp_smallMapFromV]

private theorem common_boundary (u : ConcreteChain R U n) (v : ConcreteChain R V n)
    (h : concreteMapChain R (mvInclUToX U) n u + concreteMapChain R (mvInclVToX V) n v = 0) :
    ∃ w : ConcreteChain R (U ∩ V : Set X) n,
      concreteMapChain R (mvInclUVToU U V) n w = u ∧
        -concreteMapChain R (mvInclUVToV U V) n w = v := by
  let S := mayerVietorisShortComplex R U V
  have hex := ((HomologicalComplex.shortExact_iff_degreewise_shortExact S).mp
    (mayerVietorisShortExact R U V) n).exact
  have hsmall : smallMapFromU R U V n u + smallMapFromV R U V n v = 0 := by
    apply smallChainIncl_injective R U V n
    rw [map_zero, map_add, ← LinearMap.comp_apply, smallChainIncl_comp_smallMapFromU,
      ← LinearMap.comp_apply, smallChainIncl_comp_smallMapFromV]
    exact h
  obtain ⟨w, hw⟩ := (ShortComplex.moduleCat_exact_iff _).mp hex (u, v) hsmall
  change (concreteMapChain R (mvInclUVToU U V) n w, (0 : ConcreteChain R V n)) -
    ((0 : ConcreteChain R U n), concreteMapChain R (mvInclUVToV U V) n w) = (u, v) at hw
  refine ⟨w, ?_, ?_⟩
  · simpa only [Prod.fst_sub, sub_zero] using congrArg Prod.fst hw
  · simpa only [Prod.snd_sub, zero_sub] using congrArg Prod.snd hw

private theorem boundary_map {Y : Type} [TopologicalSpace Y] (f : C(X, Y))
    (z : ConcreteChain R X (n + 1)) :
    concreteBoundary R Y n (concreteMapChain R f (n + 1) z) =
      concreteMapChain R f n (concreteBoundary R X n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain R f n) z

private theorem boundary_twice (z : ConcreteChain R X (n + 2)) :
    concreteBoundary R X n (concreteBoundary R X (n + 1) z) = 0 :=
  LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary R X n) z

/-- Split a cycle of degree at least two into chains on the two patches and a boundary.
The patch boundaries come from a common cycle of the intersection. -/
theorem split_cycle (hU : IsOpen U) (hV : IsOpen V) (hc : U ∪ V = univ)
    (z : ConcreteChain R X (n + 2)) (hz : concreteBoundary R X (n + 1) z = 0) :
    ∃ (u : ConcreteChain R U (n + 2)) (v : ConcreteChain R V (n + 2))
      (w : ConcreteChain R (U ∩ V : Set X) (n + 1)) (y : ConcreteChain R X (n + 3)),
      z = concreteMapChain R (mvInclUToX U) (n + 2) u +
        concreteMapChain R (mvInclVToX V) (n + 2) v + concreteBoundary R X (n + 2) y ∧
      concreteMapChain R (mvInclUVToU U V) (n + 1) w = concreteBoundary R U (n + 1) u ∧
      -concreteMapChain R (mvInclUVToV U V) (n + 1) w = concreteBoundary R V (n + 1) v ∧
      concreteBoundary R (U ∩ V : Set X) n w = 0 := by
  obtain ⟨k, hk⟩ := exists_sdSingular_pow_small R hU hV hc z
  obtain ⟨s, hs⟩ := (mem_range_smallChainIncl_iff R U V _ _).mpr hk
  obtain ⟨u, v, huv⟩ := small_split R s
  let y := homotopySingularIter R X (n + 2) k z
  have h := LinearMap.congr_fun (homotopySingularIter_identity R X (n + 1) k) z
  simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
    hz, map_zero, add_zero, ← hs, huv] at h
  have he : z = concreteMapChain R (mvInclUToX U) (n + 2) u +
      concreteMapChain R (mvInclVToX V) (n + 2) v + concreteBoundary R X (n + 2) y := by
    exact (eq_sub_iff_add_eq.mp h).symm.trans (add_comm _ _)
  have hc' := hz
  rw [he, map_add, map_add, boundary_twice, add_zero, boundary_map, boundary_map] at hc'
  obtain ⟨w, hw, hw'⟩ := common_boundary R _ _ hc'
  refine ⟨u, v, w, y, he, hw, hw', ?_⟩
  have hi : Function.Injective (mvInclUVToU U V) :=
    fun _ _ h ↦ Subtype.ext (congrArg (fun z : U ↦ z.val) h)
  apply concreteMapChain_injective R hi n
  rw [← boundary_map, hw, boundary_twice, map_zero]

end TopologyByExample.CWPower
