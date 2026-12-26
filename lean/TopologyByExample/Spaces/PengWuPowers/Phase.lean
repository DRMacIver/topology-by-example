/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Approximation
public import TopologyByExample.Spaces.PengWuPowers.Parameters

/-!
# Stable vector targets on a finite torus

The approximation avoids poles, so its target persists under changes of the phase and of
all row and column parameters. Periodicity gives an open target in the torus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

open PengWu (pulse pulse_shift)

/-- The frequencies and coefficient vectors of one row. -/
abbrev Row (n l : ℕ) := (Fin n → ℝ) × (Fin l → Fin n → ℝ)

/-- The additive phases and vertical shifts of a column tuple. -/
abbrev Batch (l : ℕ) := (Fin l → ℝ) × (Fin l → ℝ)

variable {n l : ℕ}

/-- Turn oscillation differences into offsets of the phases. -/
def shifts (d : Fin l → ℤ) (y : Row n l) (z : Batch l) (r : Fin n) (j : Fin l) : ℝ :=
  y.1 r * d j + z.1 j

/-- Sum of columns as a function of all real parameters. -/
def realise (d : Fin l → ℤ) (x : Fin n → ℝ) (y : Row n l) (z : Batch l) : Fin n → ℝ :=
  mix y.2 z.2 (shifts d y z) x

private theorem realise_continuous (d : Fin l → ℤ)
    {x : Fin n → ℝ} {y : Row n l} {z : Batch l}
    (h : ∀ r j, Int.fract (x r + shifts d y z r j) ≠ 0) :
    ContinuousAt (fun t : (Fin n → ℝ) × Row n l × Batch l ↦ realise d t.1 t.2.1 t.2.2)
      (x, y, z) := by
  unfold realise mix
  refine Tendsto.add (tendsto_finsetSum _ fun j _ ↦ ?_)
    (tendsto_finsetSum _ fun r _ ↦ tendsto_finsetSum _ fun j _ ↦ ?_)
  · exact (show Continuous (fun t : (Fin n → ℝ) × Row n l × Batch l ↦
      t.2.2.2 j • t.2.1.2 j) by fun_prop).tendsto _
  have hc : Continuous (fun t : (Fin n → ℝ) × Row n l × Batch l ↦
      t.1 r + shifts d t.2.1 t.2.2 r j) := by unfold shifts; fun_prop
  have hv : Continuous (fun t : (Fin n → ℝ) × Row n l × Batch l ↦ t.2.1.2 j) := by fun_prop
  exact ((pulse_continuous (h r j)).tendsto.comp (hc.tendsto _)).smul (hv.tendsto _)

theorem open_reduce : IsOpenMap (reduce (n := n)) :=
  IsOpenMap.piMap (f := fun _ : Fin n ↦ (fun r : ℝ ↦ (r : UnitAddCircle)))
    (fun _ ↦ QuotientAddGroup.isOpenMap_coe)
    (Eventually.of_forall fun _ ↦ QuotientAddGroup.mk_surjective)

theorem realise_eq {x w : Fin n → ℝ} (h : reduce x = reduce w) (d : Fin l → ℤ)
    (y : Row n l) (z : Batch l) : realise d x y z = realise d w y z := by
  unfold realise mix
  refine congrArg (_ + ·) (Finset.sum_congr rfl fun r _ ↦ Finset.sum_congr rfl fun j _ ↦ ?_)
  exact congrArg (· • y.2 j) (pulse_shift (x := x r) (y := w r) (congrFun h r) _)

theorem phase_neighbourhood (d : Fin (l + 1) → ℤ)
    (y : Row n (l + 1)) (z : Batch (l + 1)) (hs : Offsets (shifts d y z))
    {U : Set (Fin n → ℝ)} (hu : IsOpen U)
    (hn : (U ∩ ↑(Submodule.span ℝ (range y.2))).Nonempty) :
    ∃ O : Set (Fin n → UnitAddCircle), IsOpen O ∧ O.Nonempty ∧
      ∃ V ∈ 𝓝 y, ∃ W ∈ 𝓝 z, ∀ x, reduce x ∈ O → ∀ y' ∈ V, ∀ z' ∈ W,
        realise d x y' z' ∈ U := by
  obtain ⟨x, hx, hp⟩ := approximate y.2 z.2 hs hu hn
  have hc := realise_continuous (x := x) (y := y) (z := z) d hp
  obtain ⟨P, hP, Q, hQ, he⟩ := mem_nhds_prod_iff.mp (hc.preimage_mem_nhds (hu.mem_nhds hx))
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp hQ
  obtain ⟨T, ht, ho, hm⟩ := mem_nhds_iff.mp hP
  refine ⟨reduce '' T, open_reduce _ ho, ⟨_, mem_image_of_mem _ hm⟩, V, hv, W, hw, ?_⟩
  rintro w ⟨t, ht', heq⟩ a ha b hb
  rw [realise_eq heq.symm]
  exact he (show (t, a, b) ∈ P ×ˢ Q from ⟨ht ht', hsub ⟨ha, hb⟩⟩)

end TopologyByExample.PengWuPowers
