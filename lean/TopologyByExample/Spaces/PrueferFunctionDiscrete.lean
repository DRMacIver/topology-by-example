/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionPeaks
import TopologyByExample.Spaces.PrueferSpectrum

/-!
# A discrete family of functions indexed by centres

Compact sets of centres give closed discrete subspaces. Closedness is
tested after restriction to the dense interior, where the assignment
depends continuously on its parameter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal PointwiseFunctionSpace

variable {A K : Set ℝ}

private theorem test {a : ℝ} (b : A) :
    (peak A a).toFun (Pruefer.edge b 0) ≠ 0 ↔ b.val = a := by
  rw [peak_edge]
  split <;> simp_all

theorem peak_injOn (h : K ⊆ A) : InjOn (peak A) K := by
  intro a ha b _ he
  let x : A := ⟨a, h ha⟩
  have hne := (test (a := a) x).mpr rfl
  rw [he] at hne
  exact (test x).mp hne

theorem peak_discrete (h : K ⊆ A) : IsDiscrete (peak A '' K) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, ha, rfl⟩
  let x : A := ⟨a, h ha⟩
  let V := {f : Space A | f.toFun (Pruefer.edge x 0) ≠ 0}
  refine ⟨V, isOpen_ne_fun (continuous_eval _) continuous_const, ?_⟩
  ext f
  constructor
  · rintro ⟨hv, b, -, rfl⟩
    exact congrArg (peak A) ((test x).mp hv).symm
  rintro rfl
  exact ⟨(test x).mpr rfl, mem_image_of_mem _ ha⟩

theorem peak_closed (A : Set ℝ) (hc : IsCompact K) : IsClosed (peak A '' K) := by
  let r (f : Space A) (x : Pruefer.Upper) := f.toFun (Pruefer.sky A x)
  have hr : Continuous r := continuous_pi fun _ ↦ continuous_eval _
  have hi : Function.Injective r := by
    intro f g he
    apply isEmbedding_toFun.injective
    exact (Pruefer.dense_sky A).equalizer f.toContinuousMap.continuous
      g.toContinuousMap.continuous he
  have hp : Continuous (r ∘ peak A) := continuous_pi (continuous_parameter A)
  have h := (hc.image hp).isClosed.preimage hr
  rwa [image_comp, preimage_image_eq _ hi] at h

theorem peak_family (h : K ⊆ A) (hc : IsCompact K) :
    ∃ D : Set (Space A), IsClosed D ∧ IsDiscrete D ∧ #D = #K :=
  ⟨_, peak_closed A hc, peak_discrete h, mk_image_eq_of_injOn _ _ (peak_injOn h)⟩

end TopologyByExample.PrueferFunction
