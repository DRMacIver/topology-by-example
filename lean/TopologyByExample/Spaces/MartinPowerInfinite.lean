/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Spaces.SplitPowerStudy

/-!
# Resolutions and symmetries of infinite powers

Regroup the coordinates into countably many blocks. Eventual
agreement with distinct constant block sequences gives disjoint
dense sets, and a bilateral shift has infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open Cardinal SplitPower

variable {X I : Type} [TopologicalSpace X]

theorem blocks [Infinite I] : Nonempty ((ℕ → I → X) ≃ₜ (I → X)) := by
  have he : #(ℕ × I) = #I := by
    rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_eq (aleph0_le_mk I)]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  exact ⟨Homeomorph.piCurry.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ : I ↦ X) e)⟩

theorem not_torsion [Infinite I] [Nontrivial X] :
    ¬TorsionHomeomorphismGroup (I → X) := by
  obtain ⟨e⟩ := blocks (I := I) (X := X)
  exact fun h ↦ HomeoGroups.countablePower_not_torsion
    ((Homeomorph.torsionHomeomorphismGroup_iff e).mpr h)

theorem eventually_constant (p : X) :
    Dense {x : ℕ → X | ∀ᶠ n in atTop, x n = p} := by
  intro x
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho _ hx
  let y (n : ℕ) := if n ∈ F then x n else p
  refine ⟨y, hs ?_, ?_⟩
  · intro i hi
    change i ∈ F at hi
    simp [y, hi, (hv i hi).2]
  filter_upwards [eventually_gt_atTop (F.sup id)] with n hn
  exact ite_eq_right (fun h ↦ hn.not_ge (Finset.le_sup (f := id) h))

theorem resolvable [Infinite I] [Nontrivial X] :
    OmegaResolvableSpace (I → X) := by
  classical
  obtain ⟨e⟩ := blocks (I := I) (X := X)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let r := Infinite.natEmbedding I
  let x (n : ℕ) (i : I) := if i = r n then a else b
  have hx : Injective x := by
    intro n m h
    by_contra hn
    have he := congrFun h (r n)
    simp [x, r.injective.ne hn, hab] at he
  apply (OmegaResolvableSpace.invariant e).mp
  refine ⟨fun k ↦ {z | ∀ᶠ n in atTop, z n = x k}, fun k ↦ eventually_constant _, ?_⟩
  intro i j hij
  refine disjoint_left.mpr fun z hi hj ↦ ?_
  obtain ⟨n, hi', hj'⟩ := Eventually.exists (Eventually.and hi hj)
  exact hij (hx (hi'.symm.trans hj'))

theorem split_resolvable (A : SplitSet) (I : Type) [Infinite I] :
    OmegaResolvableSpace (I → A.Point) := by
  have := A.nontrivial
  exact resolvable

theorem split_not_torsion (A : SplitSet) (I : Type) [Infinite I] :
    ¬TorsionHomeomorphismGroup (I → A.Point) := by
  have := A.nontrivial
  exact not_torsion

end TopologyByExample.MartinPower
