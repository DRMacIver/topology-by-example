/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomologyModel
public import TopologyByExample.Theorems.CompactHomologySupport
import all TopologyByExample.Theorems.CompactHomologySupport
import Mathlib.Logic.Equiv.Fintype

/-!
# Lifting a homology class with a prescribed relation

Represent the class by a cycle and take a chain bounding its prescribed multiple.
Extend each simplex of the cycle by one degeneracy and glue the resulting simplices
together with those of the bounding chain along all matching faces. Every represented
face lifts unambiguously. Consequently the lifted chains satisfy the original boundary
equations in a compact locally path connected, semilocally simply connected metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Convexity

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace FiniteHomology

section Faces

variable {J : Type u} [TopologicalSpace J] {m : ℕ} (F : J → C(Simplex m, X))

private def face {k : ℕ} (a : J) (e : Fin k → Fin m) : C(Simplex k, Q F) :=
  ⟨fun t ↦ q F (a, t.map e),
    continuous_quotient_mk'.comp (continuous_const.prodMk (StdSimplex.continuous_map ℝ e))⟩

/-- Two parametrisations of the same singular face agree in the quotient. -/
private theorem face_eq {k : ℕ} {a b : J} {e d : Fin k → Fin m}
    (he : Injective e) (hd : Injective d)
    (h : ∀ t : Simplex k, F a (t.map e) = F b (t.map d)) :
    face F a e = face F b d := by
  obtain ⟨p, hp⟩ := Equiv.Perm.exists_extending_pair e d he hd
  have hm (t : Simplex k) : (t.map e).map p = t.map d := by
    rw [← StdSimplex.map_comp, show p ∘ e = d from funext hp]
  apply ContinuousMap.ext
  intro t
  apply Quotient.sound
  refine ⟨p, hm t, fun z hz ↦ ?_⟩
  have hr : z ∈ range (StdSimplex.map e) :=
    (StdSimplex.mem_range_map_iff e z).mpr fun i hi ↦ hz i
      ((StdSimplex.mem_range_map_iff e (t.map e)).mp (mem_range_self t) i hi)
  obtain ⟨s, rfl⟩ := hr
  rw [hm]
  exact h s

private def Represented {k : ℕ} (s : C(Simplex k, X)) : Prop :=
  ∃ (a : J) (e : Fin k → Fin m), Injective e ∧ ∀ t, F a (t.map e) = s t

/-- Lift a simplex on a represented face, and send other generators to zero. -/
private def lift (i : ℕ) : ConcreteChain ℤ X i →ₗ[ℤ] ConcreteChain ℤ (Q F) i := by
  classical
  exact Finsupp.lsum ℤ fun s ↦
    if h : Represented F s then Finsupp.lsingle (face F h.choose h.choose_spec.choose)
    else 0

private theorem lift_single {i : ℕ} {s : C(Simplex (i + 1), X)} (a : J) (e : Fin (i + 1) → Fin m)
    (he : Injective e) (hs : ∀ t, F a (t.map e) = s t) (r : ℤ) :
    lift F i (Finsupp.single s r) = Finsupp.single (face F a e) r := by
  classical
  have h : Represented F s := ⟨a, e, he, hs⟩
  rw [lift, Finsupp.lsum_single, dite_eq_left h, Finsupp.lsingle_apply]
  have hc := h.choose_spec.choose_spec
  rw [face_eq F hc.1 he (fun t ↦ (hc.2 t).trans (hs t).symm)]

private theorem lift_boundary (i : ℕ) (c : ConcreteChain ℤ X (i + 1))
    (hc : ∀ s ∈ c.support, Represented F s) :
    concreteBoundary ℤ (Q F) i (lift F (i + 1) c) = lift F i (concreteBoundary ℤ X i c) := by
  have h : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
  rw [h, map_sum, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  obtain ⟨a, e, he, ha⟩ := hc s hs
  rw [lift_single F a e he ha, concreteBoundary_single, concreteBoundary_single, map_sum]
  refine Finset.sum_congr rfl fun j _ ↦ ?_
  have hcomp (t : Simplex (i + 1)) :
      F a (t.map (e ∘ j.succAbove)) = (s.comp (stdFaceMap j)) t := by
    rw [StdSimplex.map_comp, ha]
    rfl
  rw [map_smul, lift_single F a _ (he.comp Fin.succAbove_right_injective) hcomp]
  have hface : (face F a e).comp (stdFaceMap j) = face F a (e ∘ j.succAbove) := by
    apply ContinuousMap.ext
    intro t
    change q F (a, (t.map j.succAbove).map e) = q F (a, t.map (e ∘ j.succAbove))
    rw [StdSimplex.map_comp]
  rw [hface]

private theorem lift_map (f : C(Q F, X)) (hf : ∀ a, f (q F a) = F a.1 a.2)
    (i : ℕ) (c : ConcreteChain ℤ X i) (hc : ∀ s ∈ c.support, Represented F s) :
    concreteMapChain ℤ f i (lift F i c) = c := by
  have h : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
  rw [h, map_sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  obtain ⟨a, e, he, ha⟩ := hc s hs
  rw [lift_single F a e he ha, concreteMapChain_single]
  exact congrArg (fun t ↦ Finsupp.single t (c s))
    (ContinuousMap.ext fun t ↦ (hf (a, t.map e)).trans (ha t))

end Faces

private def extend {k : ℕ} (s : C(Simplex (k + 1), X)) : C(Simplex (k + 2), X) :=
  s.comp ⟨StdSimplex.map (0 : Fin (k + 1)).predAbove, StdSimplex.continuous_map ℝ _⟩

private theorem lift_chains {i : ℕ} (z : ConcreteChain ℤ X (i + 1))
    (c : ConcreteChain ℤ X (i + 2)) (hz : concreteBoundary ℤ X i z = 0)
    (n : ℤ) (hc : concreteBoundary ℤ X (i + 1) c = n • z) :
    ∃ (K : Type u) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      SecondCountableTopology K ∧ LocallyPathConnectedSpace K ∧ LocalHomotopy.SemiSimple K ∧
      ∃ (f : C(K, X)) (w : ConcreteChain ℤ K (i + 1)) (d : ConcreteChain ℤ K (i + 2)),
        concreteMapChain ℤ f (i + 1) w = z ∧ concreteBoundary ℤ K i w = 0 ∧
        concreteBoundary ℤ K (i + 1) d = n • w := by
  classical
  let S := c.support ∪ z.support.image extend
  let J := ↥S
  let _ : TopologicalSpace J := ⊥
  have : DiscreteTopology J := ⟨rfl⟩
  let F : J → C(Simplex (i + 3), X) := Subtype.val
  obtain ⟨hk, ht, hs, hp, hu, f, hf⟩ := model F
  have hr (s) (hs : s ∈ z.support) : Represented F s := by
    let a : J := ⟨extend s, Finset.mem_union_right _ (Finset.mem_image_of_mem extend hs)⟩
    let p := (0 : Fin (i + 2))
    refine ⟨a, p.castSucc.succAbove, Fin.succAbove_right_injective, fun t ↦ ?_⟩
    change s ((t.map p.castSucc.succAbove).map p.predAbove) = s t
    rw [← StdSimplex.map_comp,
      show p.predAbove ∘ p.castSucc.succAbove = id from funext (Fin.predAbove_succAbove p),
      StdSimplex.map_id]
  have ht' (s) (hs : s ∈ c.support) : Represented F s := by
    refine ⟨⟨s, Finset.mem_union_left _ hs⟩, id, injective_id, fun t ↦ ?_⟩
    rw [StdSimplex.map_id]
  refine ⟨Q F, inferInstance, hk, ht, hs, hp, hu, f, lift F _ z, lift F _ c,
    lift_map F f hf _ z hr, ?_, ?_⟩
  · rw [lift_boundary F i z hr, hz, map_zero]
  · rw [lift_boundary F (i + 1) c ht', hc, map_zsmul]

open CategoryTheory in
private theorem to_cycle (i : ℕ) (z : ConcreteChain ℤ X (i + 1))
    (hz : concreteBoundary ℤ X i z = 0) :
    ∃ w, (concreteSingularChainComplex ℤ X).iCycles (i + 1) w = z := by
  let L := concreteSingularChainComplex ℤ X
  let S := ShortComplex.mk (L.iCycles (i + 1)) (L.d (i + 1) i) (L.iCycles_d (i + 1) i)
  have hS : S.Exact := S.exact_of_f_is_kernel (L.cyclesIsKernel (i + 1) i (by simp))
  apply S.moduleCat_exact_iff.mp hS z
  change (concreteSingularChainComplex ℤ X).d (i + 1) i z = 0
  rw [concreteSingularChainComplex_d_succ]
  exact hz

private theorem of_cycle (i : ℕ) (z : (concreteSingularChainComplex ℤ X).cycles (i + 1)) :
    concreteBoundary ℤ X i ((concreteSingularChainComplex ℤ X).iCycles (i + 1) z) = 0 := by
  have h := (concreteSingularChainComplex ℤ X).iCycles_d (i + 1) i
  rw [concreteSingularChainComplex_d_succ] at h
  exact congrArg (fun g ↦ g z) h

end FiniteHomology

open FiniteHomology CompactHomologySupport CategoryTheory in
/-- An integral homology class of positive degree lifts to a compact metrizable, locally
path connected, semilocally simply connected space while preserving a prescribed relation.
Taking the multiplier to be zero gives a lift of any class. -/
theorem finite_homology_support (i : ℕ) (hi : 0 < i) (n : ℤ)
    (v : SingularHomology ℤ X i) (h : n • v = 0) :
    ∃ (K : Type u) (_ : TopologicalSpace K), CompactSpace K ∧ T2Space K ∧
      SecondCountableTopology K ∧ LocallyPathConnectedSpace K ∧ LocalHomotopy.SemiSimple K ∧
      ∃ (f : C(K, X)) (w : SingularHomology ℤ K i), singularHomologyMap ℤ f i w = v ∧
        n • w = 0 := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi.ne'
  let L := concreteSingularChainComplex ℤ X
  let e := singularHomologyIsoConcrete ℤ X (i + 1)
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective (L.homologyπ (i + 1))).mp inferInstance
    (e.hom v)
  have hn : L.homologyπ (i + 1) (n • z) = 0 := by
    rw [map_zsmul, hz, ← map_zsmul, h, map_zero]
  obtain ⟨c, hc⟩ := (class_zero_iff (i + 1) (n • z)).mp hn
  rw [map_zsmul] at hc
  obtain ⟨K, t, hk, ht, hs, hp, hu, f, a, d, ha, hcyc, hd⟩ :=
    lift_chains _ c (of_cycle i z) n hc
  let M := concreteSingularChainComplex ℤ K
  let b := singularHomologyIsoConcrete ℤ K (i + 1)
  obtain ⟨w, hw⟩ := to_cycle i a hcyc
  refine ⟨K, t, hk, ht, hs, hp, hu, f, b.inv (M.homologyπ (i + 1) w), ?_, ?_⟩
  · let φ := concreteSingularChainMap ℤ f
    have hnat : singularHomologyMap ℤ f (i + 1) ≫ e.hom =
        b.hom ≫ HomologicalComplex.homologyMap φ (i + 1) :=
      singularHomologyIsoConcrete_naturality ℤ f (i + 1)
    have hm : HomologicalComplex.cyclesMap φ (i + 1) w = z := by
      apply (ModuleCat.mono_iff_injective (L.iCycles (i + 1))).mp inferInstance
      rw [← ConcreteCategory.comp_apply, HomologicalComplex.cyclesMap_i,
        ConcreteCategory.comp_apply, hw]
      exact ha
    apply (ModuleCat.mono_iff_injective e.hom).mp inferInstance
    rw [← ConcreteCategory.comp_apply, hnat, ConcreteCategory.comp_apply, b.inv_hom_id_apply,
      ← ConcreteCategory.comp_apply, HomologicalComplex.homologyπ_naturality,
      ConcreteCategory.comp_apply, hm, hz]
  · have hn' : M.homologyπ (i + 1) (n • w) = 0 := by
      apply (class_zero_iff (i + 1) (n • w)).mpr
      exact ⟨d, by rw [map_zsmul, hw, hd]⟩
    rw [← map_zsmul, ← map_zsmul, hn', map_zero]

end TopologyByExample
