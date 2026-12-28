/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProbePair
public import Mathlib.GroupTheory.Commutator.Basic
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.Theorems.FewerThanContinuum
import Mathlib.Tactic.Abel

/-!
# A Heisenberg group with trivial quasi-component

Use the product topology on the row, column and center. Their
integer and rational coordinates separate points by clopens.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Probe

open scoped commutatorElement

/-- The group of triples with multiplication twisted by evaluation. -/
structure G where
  /-- A lattice row. -/
  x : E
  /-- A column. -/
  y : F
  /-- A central vector. -/
  z : Z

instance : Mul G := ⟨fun p q ↦ ⟨p.x + q.x, p.y + q.y, p.z + q.z + pair p.x q.y⟩⟩
instance : One G := ⟨⟨0, 0, 0⟩⟩
instance : Inv G := ⟨fun p ↦ ⟨-p.x, -p.y, -p.z + pair p.x p.y⟩⟩

theorem mul_mk (p q : G) : p * q = ⟨p.x + q.x, p.y + q.y, p.z + q.z + pair p.x q.y⟩ :=
  rfl

theorem one_mk : (1 : G) = ⟨0, 0, 0⟩ := rfl
theorem inv_mk (p : G) : p⁻¹ = ⟨-p.x, -p.y, -p.z + pair p.x p.y⟩ := rfl

instance : Group G where
  mul_assoc a b c := by
    simp only [mul_mk, G.mk.injEq, pair_add, add_pair]
    exact ⟨add_assoc .., add_assoc .., by abel⟩
  one_mul p := by cases p; simp [mul_mk, one_mk, zero_pair]
  mul_one p := by cases p; simp [mul_mk, one_mk, pair_zero]
  inv_mul_cancel p := by
    simp only [mul_mk, inv_mk, one_mk, G.mk.injEq, pair_neg, neg_add_cancel, true_and]
    abel

/-- Coordinates of a group element. -/
def view (p : G) := (p.x, p.y, p.z)

instance : TopologicalSpace G := .induced view inferInstance

theorem emb : IsEmbedding view := by
  refine ⟨⟨rfl⟩, fun x y h ↦ ?_⟩
  exact G.mk.injEq .. |>.mpr ⟨(Prod.mk.inj h).1, Prod.mk.inj (Prod.mk.inj h).2⟩

instance : T2Space G := emb.t2Space

theorem cont_x : Continuous G.x := emb.continuous.fst
theorem cont_y : Continuous G.y := emb.continuous.snd.fst
theorem cont_z : Continuous G.z := emb.continuous.snd.snd

instance : IsTopologicalGroup G where
  continuous_mul := by
    apply emb.continuous_iff.mpr
    simp only [comp_def, view, mul_mk]
    exact ((cont_x.comp continuous_fst).add (cont_x.comp continuous_snd)).prodMk
      (((cont_y.comp continuous_fst).add (cont_y.comp continuous_snd)).prodMk
        (((cont_z.comp continuous_fst).add (cont_z.comp continuous_snd)).add
          (pair_cont.comp ((cont_x.comp continuous_fst).prodMk (cont_y.comp continuous_snd)))))
  continuous_inv := by
    apply emb.continuous_iff.mpr
    simp only [comp_def, view, inv_mk]
    exact cont_x.neg.prodMk (cont_y.neg.prodMk
      (cont_z.neg.add (pair_cont.comp (cont_x.prodMk cont_y))))

/-- Embed the lattice. -/
def row (x : E) : G := ⟨x, 0, 0⟩

/-- Embed the column. -/
def col (y : F) : G := ⟨0, y, 0⟩

/-- Embed the central vector. -/
def central (z : Z) : G := ⟨0, 0, z⟩

theorem row_cont : Continuous row :=
  emb.continuous_iff.mpr (continuous_id.prodMk (continuous_const.prodMk continuous_const))

theorem col_cont : Continuous col :=
  emb.continuous_iff.mpr (continuous_const.prodMk (continuous_id.prodMk continuous_const))

theorem central_cont : Continuous central :=
  emb.continuous_iff.mpr (continuous_const.prodMk (continuous_const.prodMk continuous_id))

theorem comm_pair (x : E) (y : F) : ⁅row x, col y⁆ = central (pair x y) := by
  simp [commutatorElement_def, mul_mk, inv_mk, row, col, central, zero_pair, pair_zero, neg_pair]

/-- Clopen neighbourhoods of the identity separate it from all other points. -/
theorem trivial_quasi : RecentProgress3Part1.HasTrivialQuasiComponent G := by
  have : TotallySeparatedSpace ℚ := totallySeparatedSpace_of_countable
  ext p
  rw [mem_sInter, mem_singleton_iff]
  refine ⟨fun hp ↦ ?_, fun e U h ↦ e.symm ▸ h.2⟩
  have h {X : Type} [TopologicalSpace X] [TotallySeparatedSpace X] (f : G → X)
      (hf : Continuous f) : f p = f 1 := by
    by_contra hn
    obtain ⟨W, hw, h1, hnp⟩ := exists_isClopen_of_totally_separated (Ne.symm hn)
    exact hnp (hp _ ⟨hw.preimage hf, h1⟩)
  apply emb.injective
  refine Prod.ext (coeff_zero ?_) (Prod.ext ?_ ?_)
  · exact fun n ↦ (h _ ((coeff_cont n).comp cont_x)).trans (map_zero _)
  · apply Finsupp.ext
    intro n
    apply probes_injective
    exact funext fun i ↦ h _ ((probe_cont i).comp ((entry_cont n).comp cont_y))
  · apply probes_injective
    exact funext fun i ↦ h _ ((probe_cont i).comp cont_z)

end TopologyByExample.OpenProblems.Resolved.Probe
