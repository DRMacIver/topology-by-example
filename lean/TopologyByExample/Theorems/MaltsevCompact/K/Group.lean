/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Sum
public import Mathlib.GroupTheory.MonoidLocalization.GrothendieckGroup

/-!
# The equivariant Grothendieck group

We use the additive group only, together with pullback and tensoring by
characters. Equality of bundle classes means stable isomorphism, for
which it suffices to add a constant representation to both bundles.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open Algebra

variable {G : Type} [Group G] {X Y Z : Base G}

/-- Equivariant K in degree zero, formed from bundles presented as images of equivariant
idempotents in a constant finite-dimensional representation. For a finite group every
equivariant vector bundle over a compact Hausdorff space has this form, so this is the usual
group. That comparison is not proved here. For an infinite group it may differ from the group
of all equivariant bundles. -/
abbrev K₀ (X : Base G) := GrothendieckAddGroup (Classes X)

/-- The K class of an equivariant image bundle. -/
def k (E : Bundle X) : K₀ X := GrothendieckAddGroup.of (cls E)

theorem k_add (E F : Bundle X) : k (E.add F) = k E + k F :=
  map_add GrothendieckAddGroup.of (cls E) (cls F)

theorem k_zero (X : Base G) : k (Bundle.zero X) = 0 :=
  map_zero GrothendieckAddGroup.of

theorem Bundle.Iso.eq {E F : Bundle X} (h : E.Iso F) : k E = k F :=
  congrArg GrothendieckAddGroup.of (cls_eq.mpr h)

/-- Every virtual class is a difference of bundles. -/
theorem represent (a : K₀ X) : ∃ E F : Bundle X, a = k E - k F := by
  induction a using AddLocalization.ind with
  | H p =>
    obtain ⟨u, ⟨v, h⟩⟩ := p
    obtain ⟨E, rfl⟩ := cls_surjective u
    obtain ⟨F, rfl⟩ := cls_surjective v
    refine ⟨E, F, ?_⟩
    change _ = AddLocalization.mk (cls E) 0 - AddLocalization.mk (cls F) 0
    rw [GrothendieckAddGroup.mk_sub_mk]
    simp

/-- Equality in K can be witnessed by adding a fixed representation. -/
theorem stable {E F : Bundle X} (h : k E = k F) :
    ∃ V : Rep G, (E.add (.full X V)).Iso (F.add (.full X V)) := by
  change AddLocalization.mk (cls E) (0 : (⊤ : AddSubmonoid (Classes X))) =
    AddLocalization.mk (cls F) 0 at h
  obtain ⟨c, hc⟩ := AddLocalization.r_iff_exists.mp (AddLocalization.mk_eq_mk_iff.mp h)
  obtain ⟨H, hH⟩ := cls_surjective c.val
  have he : cls E + cls H = cls F + cls H := by
    rw [hH, add_comm, add_comm (cls F)]
    simpa using hc
  refine ⟨H.V, cls_eq.mp ?_⟩
  rw [cls_add, cls_add, ← cls_eq.mpr H.iso_compl, cls_add, ← add_assoc, ← add_assoc, he]

section Lift

variable {A : Type*} [AddCommGroup A] (f : Bundle X → A)
  (hi : ∀ E F, Bundle.Iso E F → f E = f F) (ha : ∀ E F, f (E.add F) = f E + f F)

/-- Descend an additive quantity to isomorphism classes. -/
def classesMap : Classes X →+ A where
  toFun := Quotient.lift f hi
  map_zero' := by
    have h := (ha (Bundle.zero X) (Bundle.zero X)).symm.trans
      (hi _ _ (Bundle.iso_zero _))
    exact add_left_cancel (h.trans (add_zero _).symm)
  map_add' a b := by
    obtain ⟨E, rfl⟩ := cls_surjective a
    obtain ⟨F, rfl⟩ := cls_surjective b
    exact ha _ _

/-- Extend an additive quantity on bundles to virtual classes. -/
def lift : K₀ X →+ A := GrothendieckAddGroup.lift (classesMap f hi ha)

theorem lift_k (E : Bundle X) : lift f hi ha (k E) = f E := by
  have h := GrothendieckAddGroup.lift.symm_apply_apply (classesMap f hi ha)
  exact DFunLike.congr_fun h (cls E)

end Lift

/-- Pull back virtual classes. -/
def pull (f : Base.Map Y X) : K₀ X →+ K₀ Y := lift (fun E : Bundle X ↦ k (E.pull f))
  (fun _ _ h ↦ (h.pull f).eq) (fun E F ↦ k_add (E.pull f) (F.pull f))

theorem pull_k (f : Base.Map Y X) (E : Bundle X) : pull f (k E) = k (E.pull f) :=
  lift_k _ _ _ _

/-- Action of a character on K. -/
def twist (χ : G →* Circle) : K₀ X →+ K₀ X := lift (fun E : Bundle X ↦ k (E.twist χ))
  (fun _ _ h ↦ (h.twist χ).eq) (fun E F ↦ k_add (E.twist χ) (F.twist χ))

theorem twist_k (χ : G →* Circle) (E : Bundle X) : twist χ (k E) = k (E.twist χ) :=
  lift_k _ _ _ _

theorem pull_comp (f : Base.Map Y X) (g : Base.Map Z Y) (a : K₀ X) :
    pull (f.comp g) a = pull g (pull f a) := by
  obtain ⟨E, F, rfl⟩ := represent a
  simp only [map_sub, pull_k]
  rfl

theorem pull_ident (a : K₀ X) : pull (Base.ident X) a = a := by
  obtain ⟨E, F, rfl⟩ := represent a
  simp only [map_sub, pull_k]
  rfl

theorem pull_twist (f : Base.Map Y X) (χ : G →* Circle) (a : K₀ X) :
    pull f (twist χ a) = twist χ (pull f a) := by
  obtain ⟨E, F, rfl⟩ := represent a
  simp only [map_sub, pull_k, twist_k]

end TopologyByExample.MaltsevCompact.K
