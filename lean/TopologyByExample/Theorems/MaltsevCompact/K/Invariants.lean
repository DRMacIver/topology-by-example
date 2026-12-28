/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Projectors
public import TopologyByExample.Theorems.MaltsevCompact.K.ChangeGroup

/-!
# Invariant summands of equivariant vector bundles

Averaging a finite group acting fibrewise defines the invariant part of
a bundle. Any commuting action on the bundle preserves this part, giving
an additive operation between equivariant K groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

variable {D H : Type} [Group D] [Group H] [Fintype D]

/-- The finite group D acts trivially on the base and commutes with H. -/
structure FibreAction (X : Base G) (u : D →* G) (s : H →* G) : Prop where
  fixed : ∀ d x, X.act (u d) x = x
  comm : ∀ d h, u d * s h = s h * u d

namespace FibreAction

variable {u : D →* G} {s : H →* G} (A : FibreAction X u s)

/-- The fibrewise averaging projection. -/
def mean (u : D →* G) (V : Rep G) : V →L[ℂ] V :=
  (Fintype.card D : ℂ)⁻¹ • ∑ d : D, V.act (u d)

theorem mean_apply (V : Rep G) (v : V) :
    mean u V v = (Fintype.card D : ℂ)⁻¹ • ∑ d : D, V.act (u d) v := by
  simp [mean]

theorem mean_fixed (V : Rep G) (v : V) (d : D) :
    V.act (u d) (mean u V v) = mean u V v := by
  rw [mean_apply, map_smul, map_sum]
  apply congrArg ((Fintype.card D : ℂ)⁻¹ • ·)
  refine Fintype.sum_equiv (Equiv.mulLeft d) _ _ fun e ↦ ?_
  rw [Equiv.coe_mulLeft, map_mul, V.mul]

theorem mean_eq {V : Rep G} {v : V} (h : ∀ d, V.act (u d) v = v) :
    mean u V v = v := by
  rw [mean_apply]
  simp only [h, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ]
  exact inv_smul_smul₀ (by exact_mod_cast Fintype.card_ne_zero) _

include A in
theorem mean_comm (V : Rep G) (v : V) (g : H) :
    mean u V (V.act (s g) v) = V.act (s g) (mean u V v) := by
  rw [mean_apply, mean_apply, map_smul, map_sum]
  apply congrArg ((Fintype.card D : ℂ)⁻¹ • ·)
  exact Finset.sum_congr rfl fun d _ ↦ by rw [← V.mul, ← V.mul, A.comm]

include A in
theorem mean_image (E : Bundle X) (x : X) (v : E.V) :
    E.p x (mean u E.V (E.p x v)) = mean u E.V (E.p x v) := by
  rw [mean_apply, map_smul, map_sum]
  apply congrArg ((Fintype.card D : ℂ)⁻¹ • ·)
  refine Finset.sum_congr rfl fun d _ ↦ ?_
  simpa only [A.fixed, E.idem] using E.equiv (u d) x (E.p x v)

/-- Project onto the invariant part, keeping the commuting action. -/
def part (A : FibreAction X u s) (E : Bundle X) :
    Projector (X.change s) (E.V.change s) where
  p x := (mean u E.V).comp (E.p x)
  cont := continuous_const.clm_comp E.cont
  idem x v := by
    simp only [ContinuousLinearMap.comp_apply, A.mean_image, mean_eq (mean_fixed _ _)]
  equiv g x v := by
    change mean u E.V (E.p (X.act (s g) x) (E.V.act (s g) v)) =
      E.V.act (s g) (mean u E.V (E.p x v))
    rw [E.equiv, A.mean_comm]

theorem part_iff {E : Bundle X} {x : X} {v : E.V} :
    (A.part E).p x v = v ↔ E.p x v = v ∧ ∀ d, E.V.act (u d) v = v := by
  change mean u E.V (E.p x v) = v ↔ _
  refine ⟨fun h ↦ ?_, fun h ↦ by rw [h.1, mean_eq h.2]⟩
  rw [← h]
  exact ⟨A.mean_image E x v, mean_fixed _ _⟩

/-- Restrict an arrow to the invariant summands. -/
def arrow {E F : Bundle X} (f : E.Arrow F) :
    (A.part E).bundle.Arrow (A.part F).bundle where
  a := f.a
  cont := f.cont
  maps x v hv := by
    obtain ⟨h,h'⟩ := A.part_iff.mp hv
    refine A.part_iff.mpr ⟨f.maps _ _ h, fun d ↦ ?_⟩
    simpa only [A.fixed, h'] using (f.equiv (u d) x v h).symm
  equiv g x v h := f.equiv (s g) x v (A.part_iff.mp h).1

theorem iso {E F : Bundle X} (h : E.Iso F) :
    (A.part E).bundle.Iso (A.part F).bundle := by
  obtain ⟨f,r,h₁,h₂⟩ := h
  exact ⟨A.arrow f,A.arrow r,fun _ _ hv ↦ h₁ _ _ (A.part_iff.mp hv).1,
    fun _ _ hv ↦ h₂ _ _ (A.part_iff.mp hv).1⟩

theorem add (E F : Bundle X) :
    k (A.part (E.add F)).bundle = k (A.part E).bundle + k (A.part F).bundle := by
  rw [← k_add]
  apply Bundle.Iso.eq
  refine Bundle.iso_conj (ContinuousLinearEquiv.refl ℂ (E.V × F.V)) (fun x v ↦ ?_)
    (fun _ _ ↦ rfl)
  change mean u (E.V.add F.V) (E.p x v.1, F.p x v.2) =
    (mean u E.V (E.p x v.1), mean u F.V (F.p x v.2))
  rw [mean_apply, mean_apply, mean_apply]
  exact Prod.ext (by simp [Rep.add, Prod.fst_sum]) (by simp [Rep.add, Prod.snd_sum])

/-- Invariants along a fibre action, as an additive operation on K. -/
def invariant (A : FibreAction X u s) : K₀ X →+ K₀ (X.change s) :=
  lift (fun E ↦ k (A.part E).bundle) (fun _ _ h ↦ (A.iso h).eq) A.add

theorem invariant_k (E : Bundle X) : A.invariant (k E) = k (A.part E).bundle :=
  lift_k _ _ _ _

end FibreAction

end TopologyByExample.MaltsevCompact.K
