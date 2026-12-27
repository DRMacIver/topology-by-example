/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge

/-!
# Elementary changes of coordinates for equivariant bundles

A triangular shear is invertible without an invertibility hypothesis on
its off-diagonal entry. Three such shears move a transition through a
direct sum and implement the composition law for reduced classes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open ContinuousLinearMap

variable {G : Type} [Group G] {X : Base G} {E F H : Bundle X}

namespace Bundle.Arrow

/-- Scale a map by an invariant continuous function. -/
def scale (u : E.Arrow F) {s : X → ℂ} (hs : Continuous s)
    (he : ∀ g x, s (X.act g x) = s x) : E.Arrow F where
  a x := s x • u.a x
  cont := hs.smul u.cont
  maps x v h := by simp [u.maps x v h]
  equiv g x v h := by simp [he, u.equiv g x v h]

/-- Pointwise negative of a map of bundles. -/
def neg (u : E.Arrow F) : E.Arrow F where
  a x := -u.a x
  cont := u.cont.neg
  maps x v h := by simp [u.maps x v h]
  equiv g x v h := by simp [u.equiv g x v h]

/-- The lower triangular elementary matrix. -/
def lower (u : E.Arrow F) : (E.add F).Arrow (E.add F) := by
  let a := fun x ↦ (fst ℂ E.V F.V).prod
    (snd ℂ E.V F.V + (u.a x).comp (fst ℂ E.V F.V))
  have ha : Continuous a := by
    apply continuous_clm_apply.mpr
    rintro ⟨v,w⟩
    exact continuous_const.prodMk (continuous_const.add (u.cont.clm_apply continuous_const))
  refine ⟨a, ha, ?_, ?_⟩
  · rintro x ⟨v,w⟩ h
    refine Prod.ext (show E.p x v = v from Bundle.left h) ?_
    change F.p x (w + u.a x v) = w + u.a x v
    rw [map_add, u.maps x v (Bundle.left h), show F.p x w = w from Bundle.right h]
  · rintro g x ⟨v,w⟩ h
    refine Prod.ext rfl ?_
    change F.V.act g w + u.a (X.act g x) (E.V.act g v) = F.V.act g (w + u.a x v)
    rw [map_add, u.equiv g x v (Bundle.left h)]

/-- The upper triangular elementary matrix. -/
def upper (u : F.Arrow E) : (E.add F).Arrow (E.add F) := by
  let a := fun x ↦ (fst ℂ E.V F.V + (u.a x).comp (snd ℂ E.V F.V)).prod
    (snd ℂ E.V F.V)
  have ha : Continuous a := by
    apply continuous_clm_apply.mpr
    rintro ⟨v,w⟩
    exact (continuous_const.add (u.cont.clm_apply continuous_const)).prodMk continuous_const
  refine ⟨a, ha, ?_, ?_⟩
  · rintro x ⟨v,w⟩ h
    refine Prod.ext ?_ (show F.p x w = w from Bundle.right h)
    change E.p x (v + u.a x w) = v + u.a x w
    rw [map_add, u.maps x w (Bundle.right h), show E.p x v = v from Bundle.left h]
  · rintro g x ⟨v,w⟩ h
    refine Prod.ext ?_ rfl
    change E.V.act g v + u.a (X.act g x) (F.V.act g w) = E.V.act g (v + u.a x w)
    rw [map_add, u.equiv g x w (Bundle.right h)]

end Bundle.Arrow

namespace Bridge

/-- Shear in the second summand. -/
def lower (u : E.Arrow F) : Bridge (E.add F) (E.add F) :=
  ⟨u.lower, u.neg.lower,
    fun _ _ _ ↦ Prod.ext rfl (add_neg_cancel_right _ _),
    fun _ _ _ ↦ Prod.ext rfl (neg_add_cancel_right _ _)⟩

/-- Shear in the first summand. -/
def upper (u : F.Arrow E) : Bridge (E.add F) (E.add F) :=
  ⟨u.upper, u.neg.upper,
    fun _ _ _ ↦ Prod.ext (add_neg_cancel_right _ _) rfl,
    fun _ _ _ ↦ Prod.ext (neg_add_cancel_right _ _) rfl⟩

/-- Exchange summands and negate the first one. -/
def rotate (E F : Bundle X) : Bridge (E.add F) (F.add E) := by
  let f := (snd ℂ E.V F.V).prod (-fst ℂ E.V F.V)
  let r := (-snd ℂ F.V E.V).prod (fst ℂ F.V E.V)
  refine ⟨⟨fun _ ↦ f, continuous_const, ?_, ?_⟩,
    ⟨fun _ ↦ r, continuous_const, ?_, ?_⟩, ?_, ?_⟩
  · rintro x ⟨v,w⟩ h
    exact Prod.ext (Bundle.right h)
      ((map_neg (E.p x) v).trans (congrArg Neg.neg (Bundle.left h)))
  · rintro g _ ⟨v,w⟩ -
    exact Prod.ext rfl (map_neg (E.V.act g) v).symm
  · rintro x ⟨v,w⟩ h
    exact Prod.ext ((map_neg (E.p x) w).trans (congrArg Neg.neg (Bundle.right h))) (Bundle.left h)
  · rintro g _ ⟨v,w⟩ -
    exact Prod.ext (map_neg (E.V.act g) w).symm rfl
  · rintro _ ⟨v,w⟩ -
    exact Prod.ext (neg_neg v) rfl
  · rintro _ ⟨v,w⟩ -
    exact Prod.ext rfl (neg_neg w)

end Bridge

end TopologyByExample.MaltsevCompact.K
