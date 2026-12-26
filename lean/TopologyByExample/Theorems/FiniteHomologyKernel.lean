/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomologyDiagram
import all TopologyByExample.Theorems.CompactHomologySupport

/-!
# Compact metrizable tests for singular homology

A homology class and its vanishing under a continuous map admit a common
support on a map between two compact metrizable spaces. Consequently a
bijection on homotopy classes of maps from compact metrizable test spaces
induces an isomorphism on singular homology over every commutative ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace CategoryTheory

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {R : Type} [CommRing R]

open CompactHomologySupport in
/-- Lift a class along with its vanishing under a given map to a diagram
of compact metrizable spaces. No separation conditions on the original
spaces are needed. -/
theorem finite_homology_diagram (f : C(X, Y)) (n : ℕ) (v : SingularHomology R X n) :
    ∃ (A B : Type u) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      Small.{0} A ∧ Small.{0} B ∧ CompactSpace A ∧ CompactSpace B ∧
      MetrizableSpace A ∧ MetrizableSpace B ∧
      ∃ (i : C(A, X)) (j : C(B, Y)) (r : C(A, B)) (w : SingularHomology R A n),
        j.comp r = f.comp i ∧ singularHomologyMap R i n w = v ∧
        (singularHomologyMap R f n v = 0 ↔ singularHomologyMap R r n w = 0) := by
  let L := concreteSingularChainComplex R X
  let e := singularHomologyIsoConcrete R X n
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (L.homologyπ n)).mp inferInstance (e.hom v)
  have hex : ∃ c : ConcreteChain R Y (n + 1), singularHomologyMap R f n v = 0 →
      concreteBoundary R Y n c = concreteMapChain R f n (L.iCycles n z) := by
    by_cases h : singularHomologyMap R f n v = 0
    · obtain ⟨c, hc⟩ := (map_zero_iff f n v z hz).mp h
      exact ⟨c, fun _ ↦ hc⟩
    exact ⟨0, fun he ↦ (h he).elim⟩
  obtain ⟨c, hc⟩ := hex
  obtain ⟨A, B, tA, tB, hAs, hBs, hAc, hBc, hAm, hBm, i, j, r, w, hr, hw, hd⟩ :=
    FiniteHomology.cycle_diagram f n z c
  let M := concreteSingularChainComplex R A
  let b := singularHomologyIsoConcrete R A n
  let u := b.inv (M.homologyπ n w)
  have hi : singularHomologyMap R i n u = v := by
    let φ := concreteSingularChainMap R i
    have hnat : singularHomologyMap R i n ≫ e.hom =
        b.hom ≫ HomologicalComplex.homologyMap φ n :=
      singularHomologyIsoConcrete_naturality R i n
    have hm : HomologicalComplex.cyclesMap φ n w = z := by
      apply (ModuleCat.mono_iff_injective (L.iCycles n)).mp inferInstance
      rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i,
        ConcreteCategory.comp_apply]
      exact hw
    apply (ModuleCat.mono_iff_injective e.hom).mp inferInstance
    unfold u
    rw [← ConcreteCategory.comp_apply, hnat, ConcreteCategory.comp_apply, b.inv_hom_id_apply,
      ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
      ConcreteCategory.comp_apply, hm, hz]
  refine ⟨A, B, tA, tB, hAs, hBs, hAc, hBc, hAm, hBm, i, j, r, u, hr, hi, ?_⟩
  constructor
  · intro h
    have hu : M.homologyπ n w = b.hom u := (b.inv_hom_id_apply _).symm
    exact (map_zero_iff r n u w hu).mpr (hd (hc h))
  intro h
  rw [← hi, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, ← hr,
    singularHomologyMap_comp, ConcreteCategory.comp_apply, h, map_zero]

/-- Every singular homology class has compact metrizable support in the sense
of a map from a compact metrizable space carrying a class to it. -/
theorem compact_metrizable_homology_support (n : ℕ) (v : SingularHomology R X n) :
    ∃ (A : Type u) (_ : TopologicalSpace A), Small.{0} A ∧ CompactSpace A ∧
      MetrizableSpace A ∧ ∃ (i : C(A, X)) (w : SingularHomology R A n),
        singularHomologyMap R i n w = v := by
  obtain ⟨A, B, tA, tB, hAs, -, hAc, -, hAm, -, i, j, r, w, -, hi, -⟩ :=
    finite_homology_diagram (.id X) n v
  exact ⟨A, tA, hAs, hAc, hAm, i, w, hi⟩

/-- A map inducing bijections on homotopy classes of maps from compact
metrizable spaces induces isomorphisms on singular homology. -/
theorem singularHomologyMap_isIso_of_metrizable_tests (f : C(X, Y))
    (hs : ∀ (A : Type u) [TopologicalSpace A] [Small.{0} A] [CompactSpace A]
      [MetrizableSpace A] (g : C(A, Y)), ∃ h : C(A, X), (f.comp h).Homotopic g)
    (hi : ∀ (A : Type u) [TopologicalSpace A] [Small.{0} A] [CompactSpace A]
      [MetrizableSpace A] (g h : C(A, X)), (f.comp g).Homotopic (f.comp h) → g.Homotopic h)
    (R : Type) [CommRing R] (n : ℕ) : IsIso (singularHomologyMap R f n) := by
  rw [ConcreteCategory.isIso_iff_bijective]
  constructor
  · apply (injective_iff_map_eq_zero _).mpr
    intro v hv
    obtain ⟨A, B, tA, tB, hAs, hBs, hAc, hBc, hAm, hBm, i, j, r, w, hr, hw, hz⟩ :=
      finite_homology_diagram f n v
    obtain ⟨k, hk⟩ := hs B j
    have he : (k.comp r).Homotopic i := by
      apply hi A
      rw [← ContinuousMap.comp_assoc, ← hr]
      exact hk.comp (.refl r)
    rw [← hw, ← singularHomologyMap_congr_homotopic R he n, singularHomologyMap_comp,
      ConcreteCategory.comp_apply, hz.mp hv, map_zero]
  intro v
  obtain ⟨A, tA, hAs, hAc, hAm, i, w, hw⟩ := compact_metrizable_homology_support n v
  obtain ⟨g, hg⟩ := hs A i
  refine ⟨singularHomologyMap R g n w, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
    singularHomologyMap_congr_homotopic R hg n, hw]

end TopologyByExample
