/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.ConnectorExtension
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Symmetry of the connector functor

The action on the original copy reflects equality. In particular the functor
is faithful, and on automorphisms of nontrivial T₁ spaces it is also full.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

namespace TopologyByExample.ConnectorExtension

theorem map_injective {X Y : Type*} : Function.Injective (@map X Y) := by
  intro f g h
  exact funext fun x ↦ base.inj (congrFun h (base x))

variable {X : Type*} [TopologicalSpace X]

theorem lift_injective : Function.Injective (lift (X := X) (Y := X)) := by
  intro e f h
  exact Homeomorph.ext fun x ↦ base.inj (DFunLike.congr_fun h (base x))

theorem lift_trans (f g : X ≃ₜ X) : lift (f.trans g) = (lift f).trans (lift g) := by
  ext p
  exact congrFun (map_comp f g) p

variable [T1Space X] [Nontrivial X]

/-- Lifting identifies the abstract groups. No topology on either group is needed. -/
noncomputable def symmetry :
    (X ≃ₜ X) ≃* (ConnectorExtension X ≃ₜ ConnectorExtension X) where
  toEquiv := Equiv.ofBijective lift ⟨lift_injective, lift_surjective⟩
  map_mul' f g := lift_trans g f

theorem finite_iff : FiniteHomeomorphismGroup (ConnectorExtension X) ↔
    FiniteHomeomorphismGroup X := by
  constructor
  · intro h
    have := h.out
    exact ⟨Finite.of_injective lift lift_injective⟩
  · intro h
    have := h.out
    exact ⟨Finite.of_surjective lift lift_surjective⟩

theorem countable_iff : CountableHomeomorphismGroup (ConnectorExtension X) ↔
    CountableHomeomorphismGroup X := by
  constructor
  · intro h
    exact ⟨@Countable.of_equiv _ _ h.out symmetry.toEquiv.symm⟩
  · intro h
    exact ⟨@Countable.of_equiv _ _ h.out symmetry.toEquiv⟩

theorem abelian_iff : AbelianHomeomorphismGroup (ConnectorExtension X) ↔
    AbelianHomeomorphismGroup X := by
  constructor
  · exact fun h ↦ ⟨fun f g ↦ lift_injective (by rw [lift_trans, lift_trans, h.out])⟩
  · intro h
    refine ⟨fun f g ↦ ?_⟩
    obtain ⟨u, rfl⟩ := lift_surjective f
    obtain ⟨v, rfl⟩ := lift_surjective g
    rw [← lift_trans, ← lift_trans, h.out]

theorem rigid_iff : RigidSpace (ConnectorExtension X) ↔ RigidSpace X := by
  have hid : lift (Homeomorph.refl X) = Homeomorph.refl _ := by
    ext x
    cases x <;> rfl
  constructor
  · exact fun h ↦ ⟨fun f ↦ lift_injective ((h.out (lift f)).trans hid.symm)⟩
  · intro h
    refine ⟨fun f ↦ ?_⟩
    obtain ⟨u, rfl⟩ := lift_surjective f
    exact (congrArg lift (h.out u)).trans hid

end TopologyByExample.ConnectorExtension
