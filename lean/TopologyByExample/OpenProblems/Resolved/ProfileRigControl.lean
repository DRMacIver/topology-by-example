/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigTests
import Mathlib.Tactic

/-!
# Rigidity reduces to finitely many coordinates

Any coarser Hausdorff group topology with open stabilizers controls the
entire tail by the commutator tests. This leaves only finitely many
acting groups and the product of the finite kernels.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


open scoped commutatorElement

variable {Y : Type} [Group Y] [TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y]
  {ψ : Y ≃* F.J}

/-- A coarser Hausdorff group topology with open affine stabilizers,
expressed by a continuous bijection in the opposite direction. -/
structure Admissible (ψ : Y ≃* F.J) : Prop where
  /-- The bijection from the given group is continuous. -/
  continuous : Continuous ψ.symm
  /-- The stabilizer of each point is open. -/
  fixed : ∀ x : Places F, ∀ᶠ y in 𝓝 (1 : Y), ψ y • x = x

/-- Small elements must act trivially and translate diagonally in all high rows. -/
theorem Admissible.control (h : Admissible ψ) : ∃ m, ∀ᶠ y in 𝓝 (1 : Y), ∀ i ≥ m,
    ((ψ y).v.val i).1 = ((ψ y).v.val i).2 ∧ (ψ y).d.val i ∈ F.K i := by
  let W := ({ψ.symm (mark F)} : Set Y)ᶜ
  have hw : W ∈ 𝓝 1 := isOpen_compl_singleton.mem_nhds fun he ↦ mark_ne (F := F)
    (ψ.symm.injective ((mem_singleton_iff.mp he).symm.trans (map_one ψ.symm).symm))
  obtain ⟨U, hu, hcomm⟩ := CrossedHom.exists_commutator_nhds hw
  obtain ⟨V, hv, hnest⟩ := CrossedHom.exists_commutator_nhds hu
  have hc : Tendsto ψ.symm (𝓝 1) (𝓝 1) := by simpa using h.continuous.tendsto 1
  obtain ⟨m, hm⟩ := basic.mp (hc (inter_mem hu hv))
  have hp (i) (hi : m ≤ i) (z : Plane (F.X i)) :
      ψ.symm (tr (pulse F i z)) ∈ U ∩ V := hm (pulse_mem i m hi z)
  have ha (y : Y) (hy : y ∈ U) (i) (hi : m ≤ i) (z : Plane (F.X i)) :
      ⁅ψ y, tr (pulse F i z)⁆ ≠ mark F := by
    intro he
    apply hcomm y hy _ (hp i hi z).1
    exact mem_singleton_iff.mpr (by rw [← he, map_commutatorElement, ψ.symm_apply_apply])
  refine ⟨m, ?_⟩
  filter_upwards [hu, hv] with y hy hy' i hi
  have hd : (ψ y).d.val i ∈ F.K i := by
    apply double_test
    intro z z'
    have H := ha _ (hnest y hy' _ (hp i hi z).2) i hi z'
    rwa [map_commutatorElement, ψ.apply_symm_apply] at H
  exact ⟨test i hd (ha y hy i hi), hd⟩

omit [IsTopologicalGroup Y] [T2Space Y] in
/-- Origins are fixed near the identity, so a single row of translations
eventually vanishes. -/
theorem Admissible.zero (h : Admissible ψ) (i : ℕ) :
    ∀ᶠ y in 𝓝 (1 : Y), (ψ y).v.val i = 0 := by
  filter_upwards [h.fixed ⟨i, 0⟩] with y hy
  have he : applyRow (ψ y) i 0 = 0 := eq_of_heq (Sigma.mk.inj hy).2
  simpa [applyRow] using he

omit [IsTopologicalGroup Y] [T2Space Y] in
/-- The acting part of a fixed row has open point stabilizers. -/
theorem Admissible.stab (h : Admissible ψ) (i : ℕ) (x : F.X i) :
    ∀ᶠ y in 𝓝 (1 : Y), (ψ y).d.val i • x = x := by
  classical
  let u : Row (F.X i) := ((Finsupp.single x 1, 0), 0)
  filter_upwards [h.fixed ⟨i, u⟩, h.zero i] with y hy hz
  have he : applyRow (ψ y) i u = u := eq_of_heq (Sigma.mk.inj hy).2
  have ht := congrArg (fun v ↦ v.1.1 x) he
  by_contra hn
  simp [applyRow, hz, u, move, Ne.symm hn] at ht

/-- Restrict to elements acting through their kernels from a given row on. -/
def cut (ψ : Y ≃* F.J) (n : ℕ) : Subgroup Y where
  carrier := {y | ∀ i ≥ n, (ψ y).d.val i ∈ F.K i}
  one_mem' := fun i _ ↦ by rw [map_one]; exact (F.K i).one_mem
  mul_mem' := fun {a b} ha hb i hi ↦ by
    rw [map_mul]
    exact (F.K i).mul_mem (ha i hi) (hb i hi)
  inv_mem' := fun {a} ha i hi ↦ by
    rw [map_inv]
    exact (F.K i).inv_mem (ha i hi)

omit [T2Space Y] in
/-- Each of these subgroups is closed in the competing topology. -/
theorem Admissible.closed_cut (h : Admissible ψ) (n : ℕ) : IsClosed (cut ψ n : Set Y) := by
  let St (i : ℕ) (x : F.X i) := (MulAction.stabilizer (F.H i) x).comap
    ((read F i).comp ψ.toMonoidHom)
  have ho (i x) : IsOpen (St i x : Set Y) := (St i x).isOpen_of_mem_nhds (h.stab i x)
  have he : (cut ψ n : Set Y) = ⋂ i ≥ n, ⋂ x, (St i x : Set Y) := by
    ext y
    simp only [mem_iInter]
    rfl
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun x ↦
    (St i x).isClosed_of_isOpen (ho i x)

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
