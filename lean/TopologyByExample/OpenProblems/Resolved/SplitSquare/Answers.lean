/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitSquare.Probes
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import all TopologyByExample.OpenProblems.Resolved.CpSquarePerfectCH
import TopologyByExample.OpenProblems.Resolved.NormalDense

/-!
# A Lindelöf pointwise function space with nonnormal square under diamond

The plane-valued projections give continuum many points in a closed discrete
subspace of the square. Applying Deklan Webster's countable coding of closures
of open sets, normality would give too many codes. The square is therefore
neither normal nor Lindelöf, so it is not a continuous image of the original
function space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

open OrdinalCombinatorics CpTheoryAndFunctionSpaces

section Bound

open Cardinal CpSquarePerfectCH

private theorem obstruction (hd : Diamond) {p : Plan}
    (hp : ¬ {t | p t = some .full}.Countable) : ¬ NormalSpace (Square p) := by
  classical
  intro hn
  let P := Code (X p) × Code (X p)
  let O (q : P) : Set (Square p) := cyl q.1 ×ˢ cyl q.2
  have ho (q : P) : IsOpen (O q) := (isOpen_cyl _).prod (isOpen_cyl _)
  have hb (U : Set (Square p)) (hu : IsOpen U) (f : Square p) (hf : f ∈ U) :
      ∃ q, f ∈ O q ∧ O q ⊆ U := by
    obtain ⟨S, T, hs, ht, h₁, h₂, hu⟩ := isOpen_prod_iff.mp hu f.1 f.2 hf
    obtain ⟨a, ha, has⟩ := exists_cyl hs h₁
    obtain ⟨b, hb, hbt⟩ := exists_cyl ht h₂
    exact ⟨(a, b), ⟨ha, hb⟩, (prod_mono has hbt).trans hu⟩
  have encode (A : Set (Full p)) : ∃ u : ℕ → Option P,
      A = probe ⁻¹' closure (⋃ n, (u n).elim ∅ O) := by
    have hdis : Disjoint (probe '' A) (probe '' Aᶜ) :=
      (disjoint_image_iff (probe_injective p)).mpr disjoint_compl_right
    obtain ⟨U, V, hu, hv, hau, hav, huv⟩ :=
      normal_separation (probe_closed A) (probe_closed Aᶜ) hdis
    obtain ⟨u, he⟩ := NormalDense.closure_code ccc_square ho hb hu
    refine ⟨u, ?_⟩
    rw [he]
    refine Subset.antisymm (fun w hw ↦ subset_closure (hau (mem_image_of_mem _ hw))) ?_
    intro w hw
    by_contra h
    exact (huv.closure_left hv).ne_of_mem hw (hav ⟨w, h, rfl⟩) rfl
  choose u hu using encode
  have hX : #(X p) ≤ 𝔠 := (mk_le_of_surjective (point_surjective p)).trans coord_card
  have hP : #P ≤ 𝔠 := by
    rw [mk_prod, lift_id]
    exact mul_le_of_le aleph0_le_continuum (mk_code hX) (mk_code hX)
  have hi : Injective u := by
    intro A B h
    rw [hu A, hu B, h]
  have hc : #(Set (Full p)) ≤ 𝔠 := by
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_option]
    exact (power_le_power_right (add_le_of_le aleph0_le_continuum hP
      (one_le_aleph0.trans aleph0_le_continuum))).trans_eq continuum_power_aleph0
  have hl : 𝔠 ≤ #(Full p) := by
    rw [hd.continuum_hypothesis, ← succ_aleph0]
    exact Order.succ_le_of_lt (not_le.mp (fun h ↦ hp (mk_le_aleph0_iff.mp h).to_set))
  rw [mk_set] at hc
  exact (cantor _).not_ge (hc.trans hl)

end Bound

/-- A common counterexample for the square and the countable power. -/
public theorem example_space (hd : Diamond) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T35Space Y ∧ Infinite Y ∧
      LindelofSpace (CpSpace Y) ∧ ¬ NormalSpace (CpSpace Y × CpSpace Y) := by
  obtain ⟨p, _, hp, hl⟩ := resolution hd
  have hi : Infinite (X p) := by
    have hn : Infinite (Full p) := by
      rw [← not_finite_iff_infinite]
      exact fun hf ↦ hp (Set.finite_coe_iff.mp hf).countable
    refine Infinite.of_injective (fun w : Full p ↦ point p (w.val, 0)) ?_
    intro u w h
    exact Subtype.ext (congrArg (fun x : X p ↦ x.val.1) h)
  exact ⟨X p, inferInstance, inferInstance, hi, hl, obstruction hd hp⟩

/-- Under diamond Lindelöfness of a pointwise function space can fail on squaring. -/
public theorem not_op0076 (hd : Diamond) :
    ¬ CpLindelofSquareLindelof := by
  obtain ⟨Y, _, hy, _, hl, hn⟩ := example_space hd
  have : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  intro h
  have := h Y hy hl
  exact hn inferInstance

/-- Even normality can fail on squaring under diamond. -/
public theorem not_op0112 (hd : Diamond) : ¬ CpNormalSquareNormal := by
  obtain ⟨Y, _, hy, _, _, hn⟩ := example_space hd
  have : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  exact fun h ↦ hn (h Y hy inferInstance)

/-- Under diamond the countable power need not be Lindelöf. -/
public theorem not_op1076 (hd : Diamond) :
    ¬ PearlTopologyProceedings2.ArhangelskiiS41CpLindelofImpliesCountablePowerLindelof := by
  intro h
  apply not_op0076 hd
  intro Y _ hy hl
  have := h Y hy hl
  exact LindelofSpace.of_continuous_surjective
    ((continuous_apply (0 : ℕ)).prodMk (continuous_apply 1))
    (fun q ↦ ⟨fun n ↦ if n = 0 then q.1 else q.2, by simp⟩)

/-- Under diamond a pointwise function space on an infinite Tychonoff space
need not map continuously onto its square. -/
public theorem not_op4383 (hd : Diamond) : ¬ CpContinuousSurjectionOntoSquare := by
  intro h
  obtain ⟨Y, _, hy, hi, hl, hn⟩ := example_space hd
  obtain ⟨f, hc, hs⟩ := h Y hy hi
  have : T35Space (CpSpace Y) := inferInstanceAs (T35Space {f : Y → ℝ // Continuous f})
  have := LindelofSpace.of_continuous_surjective hc hs
  exact hn inferInstance

end TopologyByExample.OpenProblems.Resolved.SplitSquare
