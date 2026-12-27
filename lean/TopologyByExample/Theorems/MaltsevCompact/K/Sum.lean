/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bundle

/-!
# Direct sum and complements of equivariant bundles

The isomorphism classes form a commutative monoid. Every bundle admits
a complementary bundle in a fixed representation, which suffices for
all later stabilization arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G}

namespace Bundle

open ContinuousLinearMap

/-- An equivariant change of basis intertwining the idempotents. -/
theorem iso_conj {E F : Bundle X} (T : E.V ≃L[ℂ] F.V)
    (hp : ∀ x v, T (E.p x v) = F.p x (T v))
    (hg : ∀ g v, T (E.V.act g v) = F.V.act g (T v)) : E.Iso F := by
  refine ⟨⟨fun _ ↦ T.toContinuousLinearMap, continuous_const, fun x v h ↦ ?_,
    fun g _ v _ ↦ hg g v⟩,
    ⟨fun _ ↦ T.symm.toContinuousLinearMap, continuous_const, fun x v h ↦ ?_,
    fun g _ v _ ↦ ?_⟩, fun _ v _ ↦ T.symm_apply_apply v, fun _ v _ ↦ T.apply_symm_apply v⟩
  · exact (hp x v).symm.trans (congrArg T h)
  · apply T.injective
    change T (E.p x (T.symm v)) = T (T.symm v)
    rw [hp, T.apply_symm_apply, h]
  · apply T.injective
    change T (T.symm (F.V.act g v)) = T (E.V.act g (T.symm v))
    rw [hg, T.apply_symm_apply, T.apply_symm_apply]

theorem iso_comm (E F : Bundle X) : (E.add F).Iso (F.add E) :=
  iso_conj (ContinuousLinearEquiv.prodComm ℂ E.V F.V) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)

theorem iso_assoc (E F H : Bundle X) : ((E.add F).add H).Iso (E.add (F.add H)) :=
  iso_conj (ContinuousLinearEquiv.prodAssoc ℂ E.V F.V H.V) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)

theorem iso_zero (E : Bundle X) : (E.add (zero X)).Iso E := by
  let f : Arrow (E.add (zero X)) E :=
    ⟨fun _ ↦ fst ℂ E.V ℂ, continuous_const, fun _ _ h ↦ left h, fun _ _ _ _ ↦ rfl⟩
  let g : Arrow E (E.add (zero X)) :=
    ⟨fun _ ↦ inl ℂ E.V ℂ, continuous_const, fun _ _ h ↦ Prod.ext h rfl, fun _ _ _ _ ↦ rfl⟩
  exact ⟨f, g, fun _ _ h ↦ Prod.ext rfl (right h), fun _ _ _ ↦ rfl⟩

theorem iso_compl (E : Bundle X) : (E.add E.compl).Iso (full X E.V) := by
  let f : Arrow (E.add E.compl) (full X E.V) :=
    ⟨fun _ ↦ fst ℂ E.V E.V + snd ℂ E.V E.V, continuous_const, fun _ _ _ ↦ rfl,
      fun u _ v _ ↦ (map_add (E.V.act u) v.1 v.2).symm⟩
  have hc : Continuous fun x ↦ (E.p x).prod (E.compl.p x) :=
    continuous_clm_apply.mpr fun _ ↦ (E.cont.clm_apply continuous_const).prodMk
      (E.compl.cont.clm_apply continuous_const)
  let g : Arrow (full X E.V) (E.add E.compl) :=
    ⟨_, hc, fun x v _ ↦ Prod.ext (E.idem x v) (E.compl.idem x v),
      fun u x v _ ↦ Prod.ext (E.equiv u x v) (E.compl.equiv u x v)⟩
  refine ⟨f, g, ?_, fun x v _ ↦ ?_⟩
  · rintro x ⟨v, w⟩ h
    have hv : E.p x v = v := left h
    have hw : w - E.p x w = w := right h
    have he : E.p x (v + w) = v := by
      rw [map_add, hv, sub_eq_self.mp hw, add_zero]
    exact Prod.ext he (show v + w - E.p x (v + w) = w from by rw [he, add_sub_cancel_left])
  · change E.p x v + (v - E.p x v) = v
    exact add_sub_cancel _ _

end Bundle

/-- The setoid of isomorphic image bundles. -/
def isoSetoid (X : Base G) : Setoid (Bundle X) :=
  ⟨Bundle.Iso, Bundle.Iso.refl, Bundle.Iso.symm, Bundle.Iso.trans⟩

/-- The monoid of isomorphism classes of equivariant image bundles. -/
def Classes (X : Base G) := Quotient (isoSetoid X)

/-- Isomorphism class of a bundle. -/
def cls (E : Bundle X) : Classes X := Quotient.mk (isoSetoid X) E

theorem cls_eq {E F : Bundle X} : cls E = cls F ↔ E.Iso F :=
  ⟨Quotient.exact, fun h ↦ Quotient.sound (s := isoSetoid X) h⟩

theorem cls_surjective (a : Classes X) : ∃ E : Bundle X, cls E = a :=
  Quotient.exists_rep a

instance : Zero (Classes X) := ⟨cls (Bundle.zero X)⟩

instance : Add (Classes X) := ⟨Quotient.lift₂ (fun E F ↦ cls (E.add F))
  fun _ _ _ _ h k ↦ cls_eq.mpr (Bundle.Iso.add h k)⟩

theorem cls_add (E F : Bundle X) : cls (E.add F) = cls E + cls F := rfl

instance : AddCommMonoid (Classes X) where
  add_comm a b := by
    obtain ⟨E, rfl⟩ := cls_surjective a
    obtain ⟨F, rfl⟩ := cls_surjective b
    exact cls_eq.mpr (E.iso_comm F)
  add_assoc a b c := by
    obtain ⟨E, rfl⟩ := cls_surjective a
    obtain ⟨F, rfl⟩ := cls_surjective b
    obtain ⟨H, rfl⟩ := cls_surjective c
    exact cls_eq.mpr (E.iso_assoc F H)
  add_zero a := by
    obtain ⟨E, rfl⟩ := cls_surjective a
    exact cls_eq.mpr E.iso_zero
  zero_add a := by
    obtain ⟨E, rfl⟩ := cls_surjective a
    exact cls_eq.mpr (((Bundle.zero X).iso_comm E).trans E.iso_zero)
  nsmul := nsmulRec

end TopologyByExample.MaltsevCompact.K
