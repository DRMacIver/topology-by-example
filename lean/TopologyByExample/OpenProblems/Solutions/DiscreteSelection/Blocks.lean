/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3187.Game

/-!
# A criterion for winning the discrete selection game

We use countably many pairs of disjoint compact blocks. In each round the picker can
shrink any block off the finite support of the current move. Compactness leaves a point
in each nested sequence of blocks. If the two blocks of some pair are sufficiently close
in the values of a given function, the surviving points of that pair exclude all late
responses from a neighbourhood of the function.

The finite interpolation and history recursion come from the solution of TBE-OP-3187.
The final two-point neighbourhood argument adapts that file, written by Claude under
the direction of Lucas Wiman.
This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.DiscreteSelection

open QagtPartQ3 (CpUnitInterval IsDiscretelyGSelective)
open TbeOp3187 (exists_center exists_cp_eqOn histState histState_induction
  isClosed_and_isDiscrete_of_finite)

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A system of disjoint blocks that can be shrunk off finite sets and detect every
continuous function via a pair with small oscillation gives a winning strategy. -/
theorem selective_of_blocks (E : ℕ → Set X) (B : ℕ → Set (Set X))
    (hne : ∀ i, (B i).Nonempty)
    (hB : ∀ i C, C ∈ B i → C.Nonempty ∧ IsClosed C ∧ C ⊆ E i)
    (hshrink : ∀ i C, C ∈ B i → ∀ Q : Set X, Q.Finite →
      ∃ D ∈ B i, D ⊆ C ∧ Disjoint Q D)
    (hdis : Pairwise fun i j ↦ Disjoint (E i) (E j))
    (hosc : ∀ f : CpUnitInterval X, ∃ i, ∀ a ∈ E (2 * i), ∀ b ∈ E (2 * i + 1),
      |(f.val a : ℝ) - (f.val b : ℝ)| < 1 / 2) :
    IsDiscretelyGSelective (CpUnitInterval X) := by
  classical
  let Move := {U : Set (CpUnitInterval X) // IsOpen U ∧ U.Nonempty}
  let State := (i : ℕ) → B i
  choose g Q hQ hg using fun U : Move ↦ exists_center U
  let s₀ : State := fun i ↦ ⟨(hne i).choose, (hne i).choose_spec⟩
  have hstep (s : State) (U : Move) :
      ∃ t : State, ∀ i, (t i).val ⊆ (s i).val ∧ Disjoint (Q U) (t i).val := by
    choose D hD hsub hd using fun i ↦ hshrink i (s i).val (s i).property (Q U) (hQ U)
    exact ⟨fun i ↦ ⟨D i, hD i⟩, fun i ↦ ⟨hsub i, hd i⟩⟩
  choose step hstep using hstep
  let W (n : ℕ) (h : Fin (n + 1) → Move) : State := histState s₀ step n h
  have hlast (n : ℕ) (h : Fin (n + 1) → Move) (i : ℕ) :
      Disjoint (Q (h (Fin.last n))) ((W n h) i).val := by
    cases n <;> exact (hstep _ _ i).2
  let block (s : State) (n r : ℕ) : Set X := ⋃ j : Fin (n + 1), (s (2 * j.val + r)).val
  have hblock (s : State) (n r : ℕ) : IsClosed (block s n r) :=
    isClosed_iUnion_of_finite fun j ↦ (hB _ _ (s (2 * j.val + r)).property).2.1
  have hans (n : ℕ) (h : Fin (n + 1) → Move) :
      ∃ f : CpUnitInterval X, f ∈ (h (Fin.last n)).val ∧
        (∀ x ∈ block (W n h) n 0, (f.val x : ℝ) = 0) ∧
        ∀ x ∈ block (W n h) n 1, (f.val x : ℝ) = 1 := by
    have hab : Disjoint (block (W n h) n 0) (block (W n h) n 1) := by
      refine disjoint_left.2 fun x hx hy ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact disjoint_left.1 (hdis (show 2 * i.val + 0 ≠ 2 * j.val + 1 by omega))
        ((hB _ _ ((W n h) _).property).2.2 hi) ((hB _ _ ((W n h) _).property).2.2 hj)
    have hq (r : ℕ) : Disjoint (Q (h (Fin.last n))) (block (W n h) n r) :=
      disjoint_iUnion_right.mpr fun _ ↦ hlast n h _
    obtain ⟨f, hf, ha, hb⟩ := exists_cp_eqOn (g (h (Fin.last n))) (hblock _ _ _) (hblock _ _ _)
      (hQ _).isClosed hab (disjoint_union_right.mpr ⟨hq 0, hq 1⟩)
    exact ⟨f, hg _ f hf, ha, hb⟩
  choose ans hans using hans
  refine ⟨ans, fun n h ↦ (hans n h).1, fun U ↦ ?_⟩
  let play (n : ℕ) := ans n fun j ↦ U j.val
  let C (n i : ℕ) := ((W n fun j ↦ U j.val) i).val
  have hC (n i : ℕ) : C n i ∈ B i := ((W n fun j ↦ U j.val) i).property
  have hsurv (i : ℕ) : ∃ x, ∀ n, x ∈ C n i := by
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ C n i) (fun n ↦ (hstep (W n fun j ↦ U j.val) (U (n + 1)) i).1)
      (fun n ↦ (hB _ _ (hC n i)).1) (hB _ _ (hC 0 i)).2.1.isCompact
      (fun n ↦ (hB _ _ (hC n i)).2.1)
    exact ⟨x, mem_iInter.mp hx⟩
  choose x hx using hsurv
  refine isClosed_and_isDiscrete_of_finite fun f ↦ ?_
  obtain ⟨N, hN⟩ := hosc f
  let a := x (2 * N)
  let b := x (2 * N + 1)
  have hab := hN a ((hB _ _ (hC 0 _)).2.2 (hx _ 0)) b ((hB _ _ (hC 0 _)).2.2 (hx _ 0))
  have ev (z : X) : Continuous fun h : CpUnitInterval X ↦ (h.val z : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply z).comp continuous_subtypeVal)
  refine ⟨{h | dist (h.val a : ℝ) (f.val a) < 1 / 4} ∩ {h | dist (h.val b : ℝ) (f.val b) < 1 / 4},
    inter_mem ((ev a).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num)))
      ((ev b).continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))), ?_⟩
  refine ((finite_Iio N).image play).subset ?_
  rintro _ ⟨⟨ha, hb⟩, ⟨n, rfl⟩⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  let j : Fin (n + 1) := ⟨N, by change ¬n < N at hn; omega⟩
  have ha0 := (hans n (fun j ↦ U j.val)).2.1 a
    (mem_iUnion.mpr ⟨j, by simpa [j, a] using hx (2 * N) n⟩)
  have hb1 := (hans n (fun j ↦ U j.val)).2.2 b
    (mem_iUnion.mpr ⟨j, by simpa [j, b] using hx (2 * N + 1) n⟩)
  change dist ((ans n _).val a : ℝ) (f.val a) < _ at ha
  change dist ((ans n _).val b : ℝ) (f.val b) < _ at hb
  rw [ha0, Real.dist_eq, abs_lt] at ha
  rw [hb1, Real.dist_eq, abs_lt] at hb
  rw [abs_lt] at hab
  linarith [ha.1, hb.2, hab.1]

end TopologyByExample.OpenProblems.Solutions.DiscreteSelection
