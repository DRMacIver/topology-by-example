/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.K3Pairs
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# Compact support for vanishing in singular homology

Suppose a map from a compact Hausdorff space into a weak Hausdorff space kills a
homology class. Choose a cycle representing the class and a chain bounding its image.
The original map and the finitely many simplices in the bounding chain together have
compact Hausdorff image. The boundary equation already holds in that image, since the
inclusion of a subspace induces an injection on chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function CategoryTheory Convexity

namespace TopologyByExample

universe u

variable {R : Type} [CommRing R] {A X : Type u} [TopologicalSpace A] [TopologicalSpace X]

namespace CompactHomologySupport

/-- A concrete cycle represents zero exactly when it is the boundary of a chain. -/
private theorem class_zero_iff (n : ℕ) (z : (concreteSingularChainComplex R X).cycles n) :
    (concreteSingularChainComplex R X).homologyπ n z = 0 ↔
      ∃ c, concreteBoundary R X n c = (concreteSingularChainComplex R X).iCycles n z := by
  let L := concreteSingularChainComplex R X
  let S := ShortComplex.mk (L.toCycles (n + 1) n) (L.homologyπ n)
    (L.toCycles_comp_homologyπ (n + 1) n)
  have hS : S.Exact := S.exact_of_g_is_cokernel (L.homologyIsCokernel (n + 1) n (by simp))
  have hd (c : ConcreteChain R X (n + 1)) :
      L.iCycles n (L.toCycles (n + 1) n c) = concreteBoundary R X n c := by
    rw [← ConcreteCategory.comp_apply, HomologicalComplex.toCycles_i,
      concreteSingularChainComplex_d_succ]
    rfl
  constructor
  · intro hz
    obtain ⟨c, hc⟩ := S.moduleCat_exact_iff.mp hS z hz
    exact ⟨c, (hd c).symm.trans (congrArg (L.iCycles n) hc)⟩
  · rintro ⟨c, hc⟩
    have he : L.toCycles (n + 1) n c = z :=
      (ModuleCat.mono_iff_injective (L.iCycles n)).mp inferInstance ((hd c).trans hc)
    rw [← he]
    exact S.moduleCat_zero_apply c

/-- Read the vanishing of a mapped class on a chosen representative of the source. -/
private theorem map_zero_iff (f : C(A, X)) (n : ℕ) (v : SingularHomology R A n)
    (z : (concreteSingularChainComplex R A).cycles n)
    (hz : (concreteSingularChainComplex R A).homologyπ n z =
      (singularHomologyIsoConcrete R A n).hom v) :
    singularHomologyMap R f n v = 0 ↔
      ∃ c, concreteBoundary R X n c =
        concreteMapChain R f n ((concreteSingularChainComplex R A).iCycles n z) := by
  let e := singularHomologyIsoConcrete R X n
  let φ := concreteSingularChainMap R f
  have hnat : singularHomologyMap R f n ≫ e.hom =
      (singularHomologyIsoConcrete R A n).hom ≫ HomologicalComplex.homologyMap φ n :=
    singularHomologyIsoConcrete_naturality R f n
  have hinj := (ModuleCat.mono_iff_injective e.hom).mp inferInstance
  rw [← hinj.eq_iff, map_zero, ← ConcreteCategory.comp_apply, hnat, ConcreteCategory.comp_apply,
    ← hz, ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
    ConcreteCategory.comp_apply, class_zero_iff, ← ConcreteCategory.comp_apply,
    HomologicalComplex.cyclesMap_i]
  rfl

/-- Take a single compact Hausdorff image containing the map and every simplex in a chain. -/
private theorem support [CompactSpace A] [T2Space A] [WeakHausdorffSpace X]
    (f : C(A, X)) {m : ℕ} (c : ConcreteChain R X m) :
    ∃ K : Set X, IsCompact K ∧ IsClosed K ∧ T2Space K ∧ range f ⊆ K ∧
      ∃ d : ConcreteChain R K m, concreteMapChain R (mvInclUToX K) m d = c := by
  classical
  let Δ := StdSimplex ℝ (Fin (m + 1))
  have : T2Space Δ := (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin (m + 1))).t2Space
  let p : A ⊕ (Σ _ : ↥c.support, Δ) → X := Sum.elim f fun y ↦ y.1.val y.2
  have hp : Continuous p :=
    continuous_sum_dom.mpr ⟨f.continuous, continuous_sigma_iff.mpr fun s ↦ s.val.continuous⟩
  let K := range p
  refine ⟨K, isCompact_range hp, WeakHausdorffSpace.isClosed_range hp,
    CompactTests.hausdorff_image hp, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact ⟨.inl a, rfl⟩
  · have hmem (s : ↥c.support) (x : Δ) : s.val x ∈ K := ⟨.inr ⟨s, x⟩, rfl⟩
    let lift (s : ↥c.support) : C(Δ, K) :=
      ⟨fun x ↦ ⟨s.val x, hmem s x⟩, s.val.continuous.subtype_mk _⟩
    refine ⟨∑ s ∈ c.support.attach, Finsupp.single (lift s) (c s.val), ?_⟩
    have hcomp (s : ↥c.support) : (mvInclUToX K).comp (lift s) = s.val := rfl
    simp only [map_sum, concreteMapChain_single, hcomp]
    rw [Finset.sum_attach c.support (fun s ↦ Finsupp.single s (c s))]
    exact c.sum_single

end CompactHomologySupport

open CompactHomologySupport in
/-- If a map from a compact Hausdorff space to a weak Hausdorff space kills a singular
homology class, it already kills it in a closed compact Hausdorff subspace. -/
theorem compact_homology_support [CompactSpace A] [T2Space A] [WeakHausdorffSpace X]
    (f : C(A, X)) (n : ℕ) (v : SingularHomology R A n) (h : singularHomologyMap R f n v = 0) :
    ∃ K : Set X, IsCompact K ∧ IsClosed K ∧ T2Space K ∧
      ∃ g : C(A, K), (∀ a, (g a).val = f a) ∧ singularHomologyMap R g n v = 0 := by
  obtain ⟨z, hz⟩ :=
    (ModuleCat.epi_iff_surjective ((concreteSingularChainComplex R A).homologyπ n)).mp
      inferInstance ((singularHomologyIsoConcrete R A n).hom v)
  obtain ⟨c, hc⟩ := (map_zero_iff f n v z hz).mp h
  obtain ⟨K, hK, hcl, hT, hf, d, hd⟩ := support f c
  let g : C(A, K) := ⟨fun a ↦ ⟨f a, hf (mem_range_self a)⟩, f.continuous.subtype_mk _⟩
  refine ⟨K, hK, hcl, hT, g, fun _ ↦ rfl, (map_zero_iff g n v z hz).mpr ⟨d, ?_⟩⟩
  let ι := mvInclUToX K
  have hinj : Injective (concreteMapChain R ι n) :=
    Finsupp.mapDomain_injective fun _ _ he ↦
      ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun he t)
  apply hinj
  rw [← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply, hd, hc,
    ← LinearMap.comp_apply (concreteMapChain R ι n), ← concreteMapChain_comp]
  rfl

end TopologyByExample
