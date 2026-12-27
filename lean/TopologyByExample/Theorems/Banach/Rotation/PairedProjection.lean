/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.FullSupport
public import TopologyByExample.Theorems.Banach.Rotation.Contraction

/-!
# Projections associated to paired contractions

A pair of contractions for the mixed difference of a power of a
transitive non-Hilbert norm has a splitting projection as its composite.
In the separable complete case that excludes intermediate image lengths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ} {T S : E →ₗ[ℝ] E}

theorem Paired.generalized_inverse (h : Paired (energy p) T S) (hp : 0 < p)
    (ht : SphereTransitive E) (he : ¬ InnerProductSpaceable E) (y : E) :
    T (S (T y)) = T y := by
  apply ht.separates he hp
  intro x z
  exact (h.transfer x z (S (T y))).trans (h.third_eq x z y).symm

theorem Paired.projection (h : Paired (energy p) T S) (hp : 0 < p)
    (ht : SphereTransitive E) (he : ¬ InnerProductSpaceable E)
    (hs : ∀ u, ‖S u‖ ≤ ‖u‖) : Splits (energy p) (S.comp T) := by
  constructor
  · intro y
    change S (T (S (T y))) = _
    rw [h.generalized_inverse hp ht he]
    rfl
  · intro y
    have hn (x : E) : energy p (-x) = energy p x := by simp [energy]
    have hm : energy p (S (T y)) = energy p (T y) :=
      congrArg (fun r : ℝ ↦ r ^ p) (h.norm_on_range hp ht he hs y)
    have hxy := h (-T y) y
    unfold mixed at hxy
    rw [neg_add_cancel, energy_zero hp, hn, map_neg, hn, add_comm, ← sub_eq_add_neg, hm] at hxy
    change energy p y = energy p (S (T y)) + energy p (y - S (T y))
    rw [hm]
    linarith

theorem SphereTransitive.innerProductSpaceable_of_paired [CompleteSpace E]
    [TopologicalSpace.SeparableSpace E] (ht : SphereTransitive E) (hp : 0 < p)
    (h : Paired (energy p) T S) (hs : ∀ u, ‖S u‖ ≤ ‖u‖)
    {v : E} (hv : 0 < ‖T v‖) (hl : ‖T v‖ < ‖v‖) : InnerProductSpaceable E := by
  by_contra he
  have hn : ‖S.comp T v‖ = ‖T v‖ := h.norm_on_range hp ht he hs v
  exact he (ht.innerProductSpaceable_of_split hp (h.projection hp ht he hs)
    (norm_pos_iff.mp (hv.trans_eq hn.symm))
    (fun e ↦ hl.ne (hn.symm.trans (congrArg norm e))))

end TopologyByExample.Banach.Rotation
