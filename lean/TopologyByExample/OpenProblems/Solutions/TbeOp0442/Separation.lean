/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Plane
public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Cardinals
import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis

/-!
# A discrete family in the square of the pointwise function space

Each coordinate projection is a pair of continuous real functions.
Restricted to the matching copy of the plane, this pair takes the
vertices of a triangle to a noncollinear triple. All other coordinates
on that copy have collinear images.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

private def area (p q r : Plane) : ℝ :=
  (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1)

private theorem area_eq_zero {u : Plane → Plane} (h : OnLine u) (p q r : Plane) :
    area (u p) (u q) (u r) = 0 := by
  obtain ⟨v, w, h⟩ := h
  obtain ⟨a, ha⟩ := h p
  obtain ⟨b, hb⟩ := h q
  obtain ⟨d, hd⟩ := h r
  rw [ha, hb, hd]
  simp only [area, along, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    Prod.fst_sub, Prod.snd_sub, smul_eq_mul]
  ring

variable (c : Omega2 → Omega2 → ℕ)

private abbrev Pairs := CpSpace (carrier c) × CpSpace (carrier c)

private def proj (i : Omega2) : Pairs c :=
  (⟨fun x ↦ (x.val i).1, ((continuous_apply i).comp continuous_subtypeVal).fst⟩,
   ⟨fun x ↦ (x.val i).2, ((continuous_apply i).comp continuous_subtypeVal).snd⟩)

private def readPair (i : Omega2) (g : Pairs c) (p : Plane) : Plane :=
  (g.1.val (point c i p), g.2.val (point c i p))

private def test (i : Omega2) (g : Pairs c) : ℝ :=
  area (readPair c i g 0) (readPair c i g (1, 0)) (readPair c i g (0, 1))

private theorem test_continuous (i : Omega2) : Continuous (test c i) := by
  have hd (p : Plane) : Continuous fun g ↦ readPair c i g p :=
    ((TbeOp3534.continuous_eval _).comp continuous_fst).prodMk
      ((TbeOp3534.continuous_eval _).comp continuous_snd)
  unfold test area
  exact (((hd _).fst.sub (hd _).fst).mul ((hd _).snd.sub (hd _).snd)).sub
    (((hd _).snd.sub (hd _).snd).mul ((hd _).fst.sub (hd _).fst))

private theorem test_ne_zero (i j) : test c i (proj c j) ≠ 0 ↔ i = j := by
  have he : readPair c i (proj c j) = coord c i j := rfl
  unfold test
  rw [he]
  by_cases h : i = j
  · subst j
    rw [coord_self]
    norm_num [area]
  · rw [area_eq_zero (coord_onLine c h)]
    simp [h]

/-- The square contains a discrete set of size `ℵ₂`, for every coloring. -/
theorem spread_square : ℵ₁ < topSpread (CpSpace (carrier c) × CpSpace (carrier c)) := by
  have hi : Function.Injective (proj c) := by
    intro i j h
    apply (test_ne_zero c i j).mp
    rw [← h]
    exact (test_ne_zero c i i).mpr rfl
  have hd : IsDiscrete (range (proj c)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨{g | test c i g ≠ 0}, isOpen_ne_fun (test_continuous c i) continuous_const,
      eq_singleton_iff_unique_mem.mpr ⟨⟨(test_ne_zero c i i).mpr rfl,
      mem_range_self _⟩, ?_⟩⟩
    rintro _ ⟨h, j, rfl⟩
    exact congrArg (proj c) ((test_ne_zero c i j).mp h).symm
  refine lt_of_lt_of_le ?_ (le_spread _ hd)
  have he := mk_range_eq_of_injective hi
  rw [lift_id, lift_id, mk_omega2] at he
  exact he.symm ▸ Order.lt_succ _

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
