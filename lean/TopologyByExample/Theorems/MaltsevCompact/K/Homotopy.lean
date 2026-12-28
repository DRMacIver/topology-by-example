/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Group
import Mathlib.Analysis.Normed.Ring.Units

/-!
# Homotopy invariance for equivariant bundles

Transport the image and kernel simultaneously by a near-identity change
of basis. Compactness of the base gives local constancy of the isomorphism
class in a connected family, hence constancy over every homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X Y : Base G}

instance Rep.complete (V : Rep G) : CompleteSpace V := FiniteDimensional.completeSpace ℂ V

section Inverse

variable {V W : Rep G} {L : V →L[ℂ] V}

theorem inverse_apply (h : IsUnit L) (v : V) : Ring.inverse L (L v) = v :=
  DFunLike.congr_fun (Ring.inverse_mul_cancel L h) v

theorem apply_inverse (h : IsUnit L) (v : V) : L (Ring.inverse L v) = v :=
  DFunLike.congr_fun (Ring.mul_inverse_cancel L h) v

theorem unit_injective (h : IsUnit L) : Injective L :=
  fun _ _ e ↦ (inverse_apply h _).symm.trans ((congrArg (fun v : V ↦ Ring.inverse L v) e).trans
    (inverse_apply h _))

theorem continuous_inverse {Z : Type} [TopologicalSpace Z] {T : Z → V →L[ℂ] V}
    (hc : Continuous T) (hu : ∀ z, IsUnit (T z)) : Continuous (fun z ↦ Ring.inverse (T z)) := by
  apply continuous_iff_continuousAt.mpr
  intro z
  have ht : ContinuousAt Ring.inverse (T z) := by
    obtain ⟨u, e⟩ := hu z
    rw [← e]
    exact NormedRing.inverse_continuousAt u
  exact ht.comp hc.continuousAt

end Inverse

namespace Bundle

/-- The linear change of basis carrying one idempotent to the other
when they are sufficiently close. -/
def transfer {V : Rep G} (P Q : V →L[ℂ] V) := Q * P + (1 - Q) * (1 - P)

theorem transfer_self {V : Rep G} {P : V →L[ℂ] V} (hp : ∀ v, P (P v) = P v) :
    transfer P P = 1 := by
  ext v
  simp [transfer, hp]

variable {Z : Type} [TopologicalSpace Z]

theorem continuous_transfer {V : Rep G} {P Q : Z → V →L[ℂ] V} (hp : Continuous P)
    (hq : Continuous Q) : Continuous (fun z ↦ transfer (P z) (Q z)) :=
  (hq.mul hp).add ((continuous_const.sub hq).mul (continuous_const.sub hp))

/-- An equivariant family of projections gives isomorphic restrictions
whenever the simultaneous change of basis is pointwise invertible. -/
theorem iso_transfer (E : Bundle Y) (f g : Base.Map X Y)
    (hu : ∀ x, IsUnit (transfer (E.p (f x)) (E.p (g x)))) : (E.pull f).Iso (E.pull g) := by
  let T := fun x ↦ transfer (E.p (f x)) (E.p (g x))
  have ht : Continuous T := continuous_transfer (E.cont.comp f.cont) (E.cont.comp g.cont)
  have hp (x v) : E.p (g x) (T x v) = T x (E.p (f x) v) := by
    simp [T, transfer, E.idem]
  have he (a x v) : T (X.act a x) (E.V.act a v) = E.V.act a (T x v) := by
    simp [T, transfer, f.equiv, g.equiv, E.equiv]
  refine ⟨⟨T, ht, fun x v h ↦ (hp x v).trans (congrArg (T x) h), fun a x v _ ↦ he a x v⟩,
    ⟨_, continuous_inverse ht hu, fun x v h ↦ ?_, fun a x v _ ↦ ?_⟩,
    fun x v _ ↦ inverse_apply (hu x) v, fun x v _ ↦ apply_inverse (hu x) v⟩
  · apply unit_injective (hu x)
    change T x (E.p (f x) (Ring.inverse (T x) v)) = T x (Ring.inverse (T x) v)
    rw [← hp, apply_inverse (hu x)]
    exact h
  · apply unit_injective (hu (X.act a x))
    change T _ (Ring.inverse (T _) (E.V.act a v)) =
      T _ (E.V.act a (Ring.inverse (T x) v))
    rw [apply_inverse (hu _), he, apply_inverse (hu _)]

/-- The isomorphism class is locally constant in a compactly parametrized family. -/
theorem locally_iso (E : Bundle Y) (f : Z → Base.Map X Y)
    (hf : Continuous fun p : Z × X ↦ f p.1 p.2) (z : Z) :
    ∀ᶠ w in 𝓝 z, (E.pull (f z)).Iso (E.pull (f w)) := by
  let T := fun p : Z × X ↦ transfer (E.p (f z p.2)) (E.p (f p.1 p.2))
  have ht : Continuous T := continuous_transfer
    (E.cont.comp ((f z).cont.comp continuous_snd)) (E.cont.comp hf)
  have h : ({z} : Set Z) ×ˢ univ ⊆ {p | IsUnit (T p)} := by
    rintro ⟨w, x⟩ ⟨hw, -⟩
    obtain rfl : w = z := hw
    change IsUnit (transfer (E.p _) (E.p _))
    rw [transfer_self (E.idem _)]
    exact isUnit_one
  obtain ⟨U, _, hu, -, hz, hx, hsub⟩ := generalized_tube_lemma
    isCompact_singleton isCompact_univ (Units.isOpen.preimage ht) h
  filter_upwards [hu.mem_nhds (singleton_subset_iff.mp hz)] with w hw
  exact E.iso_transfer _ _ fun x ↦ hsub (show (w, x) ∈ U ×ˢ _ from ⟨hw, hx (mem_univ _)⟩)

/-- Isomorphism along a connected family of equivariant maps. -/
theorem family_iso [PreconnectedSpace Z] (E : Bundle Y) (f : Z → Base.Map X Y)
    (hf : Continuous fun p : Z × X ↦ f p.1 p.2) (z w : Z) :
    (E.pull (f z)).Iso (E.pull (f w)) := by
  let A := {t | (E.pull (f z)).Iso (E.pull (f t))}
  have ha : IsClopen A := by
    constructor
    · refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_)
      filter_upwards [E.locally_iso f hf t] with s hs
      exact fun h ↦ ht (Iso.trans h hs.symm)
    · refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
      filter_upwards [E.locally_iso f hf t] with s hs
      exact Iso.trans ht hs
  exact show w ∈ A from ha.eq_univ ⟨z, Iso.refl _⟩ ▸ mem_univ _

/-- A bundle over a cylinder is isomorphic to the pullback of its initial restriction. -/
theorem cylinder_iso (E : Bundle X.cylinder) :
    E.Iso ((E.pull (X.atTime 0)).pull ((Base.trivial G I).snd X)) := by
  let f : I → Base.Map X.cylinder X.cylinder := fun t ↦
    ⟨fun p ↦ (t * p.1, p.2), (continuous_const.mul continuous_fst).prodMk continuous_snd,
      fun _ _ ↦ rfl⟩
  have hf : Continuous (fun p : I × X.cylinder ↦ f p.1 p.2) :=
    (continuous_fst.mul continuous_snd.fst).prodMk continuous_snd.snd
  have h₁ : f 1 = Base.ident _ := Base.Map.ext fun p ↦ Prod.ext (one_mul _) rfl
  have h₀ : f 0 = (X.atTime 0).comp ((Base.trivial G I).snd X) :=
    Base.Map.ext fun p ↦ Prod.ext (zero_mul _) rfl
  have h := E.family_iso f hf 1 0
  rw [h₁, h₀] at h
  exact h

end Bundle

end TopologyByExample.MaltsevCompact.K
