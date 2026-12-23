/-
Copyright (c) 2026 Yoshito Ishiki. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yoshito Ishiki
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Approximation
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Fusion
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Perfect
public import TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions.Stratification

/-!
# Compact-open function spaces, hereditary M₁ and Nagami’s μ-spaces

Prove the positive statements for arbitrary Polish domains and use the space on
Baire space for the negative answers. The unit interval problem uses pointwise convergence.

This file was written by Codex (OpenAI’s GPT-6) working under the direction of Yoshito Ishiki.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions

section

open Set Topology TopologicalSpace M1M3
open CompactOpenScattered CountableTopologyNetworks CompactTestNetworks
open TopologyByExample.OpenProblems

variable {X : Type} [t : TopologicalSpace X]

theorem toM1 [RegularSpace X] [T1Space X] (h : HasSigmaCPBase (X := X)) :
    IsM1Space X := by
  obtain ⟨B, cp, op, base⟩ := h
  refine ⟨inferInstance, inferInstance, fun n => B n, fun _ i => i.val, cp,
    isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro V hv
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp hv
    exact op n _ i.property
  · intro x U xu ou
    obtain ⟨n, V, hv, xv, vu⟩ := base x U ou xu
    exact ⟨V, mem_iUnion.mpr ⟨n, ⟨V, hv⟩, rfl⟩, xv, vu⟩

theorem toStratifiable [T1Space X] (S : ClosedStratification t) :
    IsStratifiableSpace X := by
  let G (n : ℕ) (U : Set X) := (closure (S.neigh n Uᶜ))ᶜ
  have sm n U (o : IsOpen U) : closure (G n U) ⊆ U := by
    have sub : G n U ⊆ (S.neigh n Uᶜ)ᶜ := compl_subset_compl.mpr subset_closure
    exact (closure_minimal sub (S.open_neigh _ _ o.isClosed_compl).isClosed_compl).trans
      (compl_subset_comm.mp (S.contains n _ o.isClosed_compl))
  refine ⟨inferInstance, G, fun n U o => ⟨isClosed_closure.isOpen_compl, sm n U o⟩, ?_, ?_⟩
  · intro U o
    simp only [G, ← compl_iInter, S.separates _ o.isClosed_compl, compl_compl]
  · intro n U V ou ov sub
    exact compl_subset_compl.mpr (closure_mono (S.mono n _ _ ov.isClosed_compl
      ou.isClosed_compl (compl_subset_compl.mpr sub)))

theorem whole_wap [PolishSpace X] {E : Type} [MetricSpace E] [SeparableSpace E] :
    WeakApprox C(X, E) := by
  let e := Homeomorph.Set.univ C(X, E)
  intro A ha
  have na : ¬IsClosed (e ⁻¹' A) := by
    intro h
    exact ha (by simpa only [image_preimage_eq _ e.surjective] using e.isClosedMap _ h)
  obtain ⟨B, bs, p, eq⟩ := hereditary_weak_approximation univ (e ⁻¹' A) na
  refine ⟨e '' B, image_subset_iff.mpr bs, e p, ?_⟩
  rw [e.isClosedMap.closure_image_eq_of_continuous e.continuous]
  ext x
  constructor
  · rintro ⟨⟨y, hy, rfl⟩, ny⟩
    have h : y ∈ closure B \ e ⁻¹' A := ⟨hy, ny⟩
    rw [eq] at h
    exact congrArg e (show y = p from h)
  · rintro rfl
    have h : p ∈ closure B \ e ⁻¹' A := eq.symm ▸ mem_singleton _
    exact ⟨mem_image_of_mem _ h.1, h.2⟩

/-- The subspace assertion also works for any separable metric range. -/
theorem hereditary_m1 [PolishSpace X] {E : Type} [MetricSpace E] [SeparableSpace E]
    (H : Set C(X, E)) : IsM1Space H := by
  obtain ⟨G⟩ := stratification (Y := X) (E := E)
  obtain ⟨S⟩ := restrictStrat G H
  obtain ⟨N⟩ := compact_open_network (Y := X) (E := E)
  exact toM1 (sigmaCP_of_wap S (hereditary_weak_approximation H) (restrict N H))

theorem op3456 : GeneralAndOrdered.GruenhageCkPolishHasWAP := by
  intro Y tY pol
  exact whole_wap

theorem op1844 : RecentProgress3Part2.GruenhageCkPolishHereditarilyM1 := by
  intro Y tY pol H
  exact hereditary_m1 H

/-- Real continuous functions on Baire space with the compact-open topology. -/
abbrev IrrC := C(ℕ → ℕ, ℝ)

theorem irr_stratifiable : IsStratifiableSpace IrrC := by
  obtain ⟨S⟩ := stratification (Y := ℕ → ℕ) (E := ℝ)
  exact toStratifiable S

theorem op0217 : GeneralAndOrdered.GruenhageCkIrrationalsIsM1 := by
  obtain ⟨S⟩ := stratification (Y := ℕ → ℕ) (E := ℝ)
  obtain ⟨N⟩ := compact_open_network (Y := ℕ → ℕ) (E := ℝ)
  exact toM1 (sigmaCP_of_wap S whole_wap N)

/-- The space is not even a perfect image of a Nagami μ-space. -/
theorem irr_not_nu : ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (p : Z → IrrC),
    GeneralAndOrdered.IsMuSpace Z ∧ IsPerfectMap p := by
  rintro ⟨Z, tZ, p, ⟨Y, tY, layers, q, emb⟩, cont, cl, onto, fib⟩
  choose M closed cover using fun n => (layers n).2.2
  exact PerfectNagamiFunctionObstruction.baire_no_perfect_layered_preimage
    p cont cl onto Y q emb.isInducing M (fun i j => (closed i j).1)
    (fun i j => (closed i j).2) (fun i => iUnion_eq_univ_iff.mp (cover i)) fib

theorem op0618 : ¬ Opit2Ch01To17.GruenhageCkIrrationalsIsMuSpace := by
  rintro ⟨Z, tZ, h, f, emb⟩
  choose F cl cover using fun n => (h n).2.2
  exact NagamiCompactTestObstruction.baire_function_not_layered Z f F
    (fun i j => (cl i j).1) (fun i j => (cl i j).2)
    (fun i => iUnion_eq_univ_iff.mp (cover i)) emb.isInducing

theorem op1410 : ¬ RecentProgress3Part2.GruenhageCkPolishIsMuSpace := by
  intro h
  obtain ⟨Z, tZ, f, emb, layers⟩ := h (ℕ → ℕ) inferInstance
  exact op0618 ⟨Z, tZ, layers, f, emb⟩

theorem op0151 : ¬ GeneralAndOrdered.GruenhageStratifiableIsMuSpace :=
  fun h => op0618 (h IrrC irr_stratifiable)

theorem op2266 : ¬ RecentProgress3Part2.TamanoTodorcevicCpUnitIntervalIsMuSpace := by
  rintro ⟨Z, tZ, f, emb, h⟩
  choose F cl cover using fun n => (h n).2.2
  obtain ⟨N⟩ := of_basis (Icc (0 : ℝ) 1)
  have ct := NagamiPointwiseDomain.pointwise_domain N Z f emb.isInducing F
    (fun i j => (cl i j).1) (fun i j => (cl i j).2)
    (fun i => iUnion_eq_univ_iff.mp (cover i))
  have count : (Icc (0 : ℝ) 1).Countable := Set.countable_coe_iff.mp ct
  norm_num at count

end

end TopologyByExample.OpenProblems.Resolved.CompactOpenFunctions
