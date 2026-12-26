/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster (adapted portions)
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Separation.Regular
import TopologyByExample.OpenProblems.Resolved.NormalDense
import TopologyByExample.Theorems.CpClopenDensity
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Countable separation in normal Boolean function spaces

We adapt Deklan Webster's countable box argument from NormalDense to the
two-point target. Each point of one closed set can be distinguished from
the other by finitely many tests from a fixed countable set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. NormalDense was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BoolBoxes

/-- Boolean-valued continuous maps with the topology of pointwise convergence. -/
abbrev Space (X : Type) [TopologicalSpace X] := {f : X → Bool // Continuous f}

variable {X : Type} [TopologicalSpace X]

/-- A finite cylinder in the Boolean function space. -/
@[expose] def cylinder (a : Space X) (F : Finset X) : Set (Space X) :=
  {b | EqOn a.val b.val (F : Set X)}

/-- Finite coordinate tests are open. -/
theorem open_cylinder (a : Space X) (F : Finset X) : IsOpen (cylinder a F) := by
  have he : cylinder a F = ⋂ x ∈ (F : Set X), (fun b : Space X ↦ b.val x) ⁻¹' {a.val x} := by
    ext b
    simp only [cylinder, mem_ofPred_eq, EqOn, mem_iInter, mem_preimage, mem_singleton_iff]
    exact forall_congr' fun _ ↦ forall_congr' fun _ ↦ eq_comm
  rw [he]
  exact F.finite_toSet.isOpen_biInter fun x _ ↦ (isOpen_discrete _).preimage
    ((continuous_apply x).comp continuous_subtypeVal)

/-- Every open neighbourhood contains a finite cylinder. -/
theorem basis {U : Set (Space X)} (hu : IsOpen U) {a : Space X} (ha : a ∈ U) :
    ∃ F : Finset X, cylinder a F ⊆ U := by
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, w, ho, hs⟩ := isOpen_pi_iff.mp hw a.val ha
  refine ⟨F, fun b hb ↦ hs fun x hx ↦ ?_⟩
  exact (hb hx) ▸ (ho x hx).2

/-- In a normal Boolean function space over a totally separated space, two
disjoint closed sets can be distinguished on countably many coordinates. -/
theorem boxes [TotallySeparatedSpace X] [NormalSpace (Space X)] {A B : Set (Space X)}
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ E : Set X, E.Countable ∧ ∀ a ∈ A, ∃ F : Finset X, (F : Set X) ⊆ E ∧
      ∀ b ∈ B, ¬ EqOn a.val b.val (F : Set X) := by
  classical
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := normal_separation ha hb hd
  have hden : IsDenseInducing (Subtype.val : Space X → X → Bool) := by
    refine ⟨⟨rfl⟩, ?_⟩
    refine (PointwiseFunctionSpace.denseRange_toFun_of_totallySeparated
      (X := X) (Y := Bool)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  let O (p : Space X × Finset X) := cylinder p.1 p.2
  have hbase : ∀ W, IsOpen W → ∀ a ∈ W, ∃ p, a ∈ O p ∧ O p ⊆ W := by
    intro W hw a haw
    obtain ⟨F, hF⟩ := basis hw haw
    exact ⟨(a, F), fun _ _ ↦ rfl, hF⟩
  obtain ⟨s, hs⟩ := NormalDense.closure_code (O := O)
    (ccc_of_isDenseInducing hden ccc_pi_of_separable) (fun p ↦ open_cylinder p.1 p.2) hbase hv
  let E := ⋃ n, (s n).elim ∅ fun p ↦ (p.2 : Set X)
  have hc : E.Countable := countable_iUnion fun n ↦ by
    cases s n with
    | none => exact countable_empty
    | some p => exact p.2.countable_toSet
  refine ⟨E, hc, fun a hA ↦ ?_⟩
  obtain ⟨F, hF⟩ := basis hu (hau hA)
  let T := F.filter (· ∈ E)
  refine ⟨T, fun _ hx ↦ (Finset.mem_filter.mp hx).2, fun b hB hab ↦ ?_⟩
  have he : b ∈ closure (⋃ n, (s n).elim ∅ O) := by
    rw [hs]
    exact subset_closure (hbv hB)
  obtain ⟨v, hvT, hv'⟩ := mem_closure_iff.mp he _ (open_cylinder a T) hab
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  cases hsn : s n with
  | none => simp only [hsn, Option.elim_none, mem_empty_iff_false] at hn
  | some p =>
    rw [hsn] at hn
    have hvp : EqOn p.1.val v.val (p.2 : Set X) := hn
    let k (x : X) := if x ∈ E then v.val x else a.val x
    obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant_of_totallySeparated
      (F.finite_toSet.union p.2.finite_toSet) k
    let w : Space X := ⟨g.toFun, g.toContinuousMap.continuous⟩
    have hwu : w ∈ U := by
      refine hF fun x hx ↦ ?_
      change a.val x = g.toFun x
      rw [hg (.inl hx)]
      by_cases h : x ∈ E
      · exact (hvT (Finset.mem_filter.mpr ⟨hx, h⟩)).trans (ite_eq_left h).symm
      · exact (ite_eq_right h).symm
    have hwp : w ∈ O p := by
      intro x hx
      have hxE : x ∈ E := mem_iUnion.mpr ⟨n, by rw [hsn]; exact hx⟩
      exact (hvp hx).trans ((ite_eq_left hxE).symm.trans (hg (.inr hx)).symm)
    refine (huv.closure_right hu).ne_of_mem hwu ?_ rfl
    rw [← hs]
    exact subset_closure (mem_iUnion.mpr ⟨n, by rw [hsn]; exact hwp⟩)

end TopologyByExample.OpenProblems.Resolved.BoolBoxes
