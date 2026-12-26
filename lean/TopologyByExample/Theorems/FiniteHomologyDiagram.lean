/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomologySupport
import all TopologyByExample.Theorems.FiniteHomologySupport
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.Basic.Countable.Small
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Finite models for a map of singular chains

Use one finite family of simplices on the source and another on the target,
containing all images of the first family. The finite face quotients then
carry a map commuting with the evaluation maps. Canonical lifts of represented
chains over an arbitrary commutative ring commute with this map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Convexity CategoryTheory

namespace TopologyByExample.FiniteHomology

universe u

variable {X Y J K : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace J] [TopologicalSpace K] {m : ℕ}
  {R : Type} [CommRing R]

/-- Lift represented generators by their common face in the quotient. -/
private def faceLift (F : J → C(Simplex m, X)) (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R (Q F) n := by
  classical
  exact Finsupp.lsum R fun s ↦
    if h : Represented F s then Finsupp.lsingle (face F h.choose h.choose_spec.choose)
    else 0

variable {F : J → C(Simplex m, X)} {G : K → C(Simplex m, Y)}

private theorem faceLift_single {n : ℕ} {s : C(Simplex (n + 1), X)}
    (a : J) (e : Fin (n + 1) → Fin m) (he : Function.Injective e)
    (hs : ∀ t, F a (t.map e) = s t) (r : R) :
    faceLift F n (Finsupp.single s r) = Finsupp.single (face F a e) r := by
  classical
  have h : Represented F s := ⟨a, e, he, hs⟩
  rw [faceLift, Finsupp.lsum_single, dite_eq_left h, Finsupp.lsingle_apply]
  have hc := h.choose_spec.choose_spec
  rw [face_eq F hc.1 he (fun t ↦ (hc.2 t).trans (hs t).symm)]

private theorem faceLift_boundary (n : ℕ) (c : ConcreteChain R X (n + 1))
    (hc : ∀ s ∈ c.support, Represented F s) :
    concreteBoundary R (Q F) n (faceLift F (n + 1) c) =
      faceLift F n (concreteBoundary R X n c) := by
  classical
  conv_lhs => rw [← c.sum_single, Finsupp.sum]
  conv_rhs => rw [← c.sum_single, Finsupp.sum]
  rw [map_sum, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  obtain ⟨a, e, he, ha⟩ := hc s hs
  rw [faceLift_single a e he ha, concreteBoundary_single, concreteBoundary_single, map_sum]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  have hcomp (t : Simplex (n + 1)) :
      F a (t.map (e ∘ i.succAbove)) = (s.comp (stdFaceMap i)) t := by
    rw [StdSimplex.map_comp, ha]
    rfl
  rw [map_smul, faceLift_single a _ (he.comp Fin.succAbove_right_injective) hcomp]
  have hface : (face F a e).comp (stdFaceMap i) = face F a (e ∘ i.succAbove) := by
    apply ContinuousMap.ext
    intro t
    change q F (a, (t.map i.succAbove).map e) = q F (a, t.map (e ∘ i.succAbove))
    rw [StdSimplex.map_comp]
  rw [hface]

private theorem faceLift_eval (i : C(Q F, X)) (hi : ∀ a, i (q F a) = F a.1 a.2)
    (n : ℕ) (c : ConcreteChain R X n) (hc : ∀ s ∈ c.support, Represented F s) :
    concreteMapChain R i n (faceLift F n c) = c := by
  classical
  have hc' : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
  rw [hc', map_sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  obtain ⟨a, e, he, ha⟩ := hc s hs
  rw [faceLift_single a e he ha, concreteMapChain_single]
  exact congrArg (fun t ↦ Finsupp.single t (c s))
    (ContinuousMap.ext fun t ↦ (hi (a, t.map e)).trans (ha t))

private theorem faceLift_natural (f : C(X, Y)) (u : J → K) (hu : ∀ j, G (u j) = f.comp (F j))
    (r : C(Q F, Q G)) (hr : ∀ a, r (q F a) = q G (u a.1, a.2))
    (n : ℕ) (c : ConcreteChain R X n) (hc : ∀ s ∈ c.support, Represented F s) :
    concreteMapChain R r n (faceLift F n c) =
      faceLift G n (concreteMapChain R f n c) := by
  classical
  have hc' : c = ∑ s ∈ c.support, Finsupp.single s (c s) := c.sum_single.symm
  rw [hc', map_sum, map_sum, map_sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  obtain ⟨a, e, he, ha⟩ := hc s hs
  have hb (t : Simplex (n + 1)) : G (u a) (t.map e) = (f.comp s) t := by
    rw [hu, ContinuousMap.comp_apply, ha]
    rfl
  rw [faceLift_single a e he ha, concreteMapChain_single, concreteMapChain_single,
    faceLift_single (u a) e he hb]
  exact congrArg (fun t ↦ Finsupp.single t (c s))
    (ContinuousMap.ext fun t ↦ hr (a, t.map e))

/-- A map of indexing families induces a map on the finite face quotients. -/
private theorem quotient_map [DiscreteTopology J] (f : C(X, Y)) (u : J → K)
    (hu : ∀ j, G (u j) = f.comp (F j)) :
    ∃ r : C(Q F, Q G), ∀ a, r (q F a) = q G (u a.1, a.2) := by
  let w (a : J × Simplex m) := q G (u a.1, a.2)
  have hw : Continuous w :=
    continuous_quotient_mk'.comp ((continuous_of_discreteTopology.comp continuous_fst).prodMk
      continuous_snd)
  have he : ∀ a b, glue F a b → w a = w b := by
    rintro a b ⟨e, he, h⟩
    refine Quotient.sound ⟨e, he, ?_⟩
    intro z hz
    simp only [hu, ContinuousMap.comp_apply, h z hz]
  exact ⟨⟨Quotient.lift w he, Continuous.quotient_lift hw _⟩, fun _ ↦ rfl⟩

/-- A lifted cycle is a cycle, also in degree zero. -/
private theorem faceLift_cycle (n : ℕ) (z : (concreteSingularChainComplex R X).cycles n)
    (hc : ∀ s ∈ ((concreteSingularChainComplex R X).iCycles n z :
      ConcreteChain R X n).support, Represented F s) :
    ∃ w, (concreteSingularChainComplex R (Q F)).iCycles n w =
      faceLift F n ((concreteSingularChainComplex R X).iCycles n z) := by
  let L := concreteSingularChainComplex R (Q F)
  cases n with
  | zero =>
    have hshape : L.d 0 ((ComplexShape.down ℕ).next 0) = 0 := L.shape 0 _ (by simp)
    have : IsIso (L.iCycles 0) := ShortComplex.isIso_iCycles (L.sc 0) hshape
    exact (ModuleCat.epi_iff_surjective (L.iCycles 0)).mp inferInstance _
  | succ n =>
    let S := ShortComplex.mk (L.iCycles (n + 1)) (L.d (n + 1) n) (L.iCycles_d (n + 1) n)
    have hS : S.Exact := S.exact_of_f_is_kernel (L.cyclesIsKernel (n + 1) n (by simp))
    apply S.moduleCat_exact_iff.mp hS
    have h := (concreteSingularChainComplex R X).iCycles_d (n + 1) n
    rw [concreteSingularChainComplex_d_succ] at h
    have hz : concreteBoundary R X n ((concreteSingularChainComplex R X).iCycles (n + 1) z)
        = 0 := congrArg (fun g ↦ g z) h
    change (concreteSingularChainComplex R (Q F)).d (n + 1) n _ = 0
    rw [concreteSingularChainComplex_d_succ]
    exact (faceLift_boundary n _ hc).trans (by rw [hz, map_zero])

/-- Support a cycle and a proposed bounding chain for its image on a commuting
square with compact metrizable top row. If the chain does bound the image,
the lifted cycle maps to a boundary already in the square. -/
theorem cycle_diagram (f : C(X, Y)) (n : ℕ)
    (z : (concreteSingularChainComplex R X).cycles n) (c : ConcreteChain R Y (n + 1)) :
    ∃ (A B : Type u) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      Small.{0} A ∧ Small.{0} B ∧ CompactSpace A ∧ CompactSpace B ∧
      MetrizableSpace A ∧ MetrizableSpace B ∧
      ∃ (i : C(A, X)) (j : C(B, Y)) (r : C(A, B))
        (w : (concreteSingularChainComplex R A).cycles n),
        j.comp r = f.comp i ∧
        concreteMapChain R i n ((concreteSingularChainComplex R A).iCycles n w) =
          (concreteSingularChainComplex R X).iCycles n z ∧
        (concreteBoundary R Y n c =
          concreteMapChain R f n ((concreteSingularChainComplex R X).iCycles n z) →
          ∃ d, concreteBoundary R B n d =
            concreteMapChain R r n ((concreteSingularChainComplex R A).iCycles n w)) := by
  classical
  let a : ConcreteChain R X n := (concreteSingularChainComplex R X).iCycles n z
  let J := ↥a.support
  let K := J ⊕ ↥c.support
  let _ : TopologicalSpace J := ⊥
  let _ : TopologicalSpace K := ⊥
  have : DiscreteTopology J := ⟨rfl⟩
  have : DiscreteTopology K := ⟨rfl⟩
  let F : J → C(Simplex (n + 2), X) := fun s ↦ extend s.val
  let G : K → C(Simplex (n + 2), Y) :=
    Sum.elim (fun s ↦ f.comp (F s)) Subtype.val
  obtain ⟨hA, hAt, hAs, -, -, i, hi⟩ := model F
  obtain ⟨hB, hBt, hBs, -, -, j, hj⟩ := model G
  have hg (s : J) : G (.inl s) = f.comp (F s) := rfl
  obtain ⟨r, hr⟩ := quotient_map f Sum.inl hg
  have ha (s) (hs : s ∈ a.support) : Represented F s := by
    let p := (0 : Fin (n + 1))
    refine ⟨⟨s, hs⟩, p.castSucc.succAbove, Fin.succAbove_right_injective, fun t ↦ ?_⟩
    change s ((t.map p.castSucc.succAbove).map p.predAbove) = s t
    rw [← StdSimplex.map_comp,
      show p.predAbove ∘ p.castSucc.succAbove = id from funext (Fin.predAbove_succAbove p),
      StdSimplex.map_id]
  have hc (s) (hs : s ∈ c.support) : Represented G s := by
    refine ⟨.inr ⟨s, hs⟩, id, injective_id, fun t ↦ ?_⟩
    rw [StdSimplex.map_id]
    rfl
  obtain ⟨w, hw⟩ := faceLift_cycle n z ha
  refine ⟨Q F, Q G, inferInstance, inferInstance, inferInstance, inferInstance,
    hA, hB, inferInstance, inferInstance, i, j, r, w, ?_, ?_, ?_⟩
  · apply ContinuousMap.ext
    intro x
    obtain ⟨s, rfl⟩ := (show Surjective (q F) from Quotient.mk_surjective) x
    rw [ContinuousMap.comp_apply, hr, hj, ContinuousMap.comp_apply, hi]
    rfl
  · rw [hw]
    exact faceLift_eval i hi n a ha
  intro h
  refine ⟨faceLift G (n + 1) c, ?_⟩
  rw [faceLift_boundary n c hc, h, hw, faceLift_natural f Sum.inl hg r hr n _ ha]

end TopologyByExample.FiniteHomology
