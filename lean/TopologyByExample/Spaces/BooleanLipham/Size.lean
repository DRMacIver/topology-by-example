/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Process

/-!
# Size and separability of the subgroup

Adapted from Deklan Webster's separability argument in `BiconnectedGroups`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable {T : Stage → Task D} {p : Stage → Entry X}
  {a : Stage} {x : Coordinate → X}

theorem Process.size (s : Process f d T p) (w : Wall f) : #(built d p univ) = 𝔠 := by
  let g (b : Stage) : built d p univ := ⟨(p b).1, point_mem _ _ (mem_univ b)⟩
  have h {a b : Stage} (hab : a < b) : g a ≠ g b := by
    intro he
    have : Nonempty Coordinate := mk_ne_zero_iff.mp
      (cardinal_coordinate.trans_ne continuum_pos.ne')
    obtain ⟨i⟩ := this
    have hb := ((s b).fresh i (p a).1 (point_mem d p hab)).2
    rw [show (p a).1 = (p b).1 from congrArg Subtype.val he, w.twice] at hb
    exact hb (mem_insert _ _)
  have hi : Injective g := fun a b he ↦ le_antisymm (le_of_not_gt fun h' ↦ h h' he.symm)
    (le_of_not_gt fun h' ↦ h h' he)
  refine le_antisymm ?_ (BernsteinRecursion.cardinal_index.symm.trans_le (mk_le_of_injective hi))
  let u := Sum.elim d (fun b ↦ (p b).1)
  have hu : built d p univ = AddSubgroup.closure (range u) := by
    simp [built, rows, u, Set.Sum.elim_range]
  rw [hu, ← Submodule.span_int_eq_addSubgroupClosure, ← Finsupp.range_linearCombination]
  change #(range (Finsupp.linearCombination ℤ u)) ≤ 𝔠
  refine mk_range_le.trans ?_
  rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_sum, lift_id, lift_id, mk_nat,
    BernsteinRecursion.cardinal_index]
  exact max_le ((add_le_add_left aleph0_lt_continuum.le _).trans_eq continuum_add_self)
    (mk_le_aleph0.trans aleph0_lt_continuum.le)

theorem separable (hd : DenseRange d) (p : Stage → Entry X) :
    SeparableSpace (built d p univ) := by
  let g : ℕ → built d p univ := fun n ↦ ⟨d n, seed_mem d p univ n⟩
  have hg : DenseRange g := by
    rw [DenseRange, dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨n, hn⟩ := hd.exists_mem_open hv ⟨x.val, hx⟩
    exact ⟨g n, hn, mem_range_self _⟩
  exact hg.separableSpace continuous_of_discreteTopology

end TopologyByExample.BooleanLipham
