/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Conjugate
public import TopologyByExample.Theorems.MaltsevCompact.K.ExtendArrow
public import TopologyByExample.Theorems.MaltsevCompact.K.Shear

/-!
# Normal forms for relative equivariant K classes

A class vanishing on an invariant closed subspace is a difference of
two projections that agree there, with the second one constant on the
whole space. Extend a stable isomorphism and use three triangular shears
to align the two projections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

/-- An equivariant projection in a fixed representation. -/
structure Idem (V : Rep G) where
  /-- The linear projection. -/
  p : V →L[ℂ] V
  idem : ∀ v, p (p v) = p v
  equiv : ∀ g v, p (V.act g v) = V.act g (p v)

/-- The constant bundle associated to an equivariant projection. -/
abbrev Idem.bundle {V : Rep G} (e : Idem V) (X : Base G) : Bundle X :=
  ⟨V, fun _ ↦ e.p, continuous_const, fun _ ↦ e.idem, fun g _ ↦ e.equiv g⟩

/-- Second-factor projection. -/
def Idem.second (V W : Rep G) : Idem (V.add W) :=
  ⟨(0 : V →L[ℂ] V).prodMap (1 : W →L[ℂ] W), fun _ ↦ rfl,
    fun g _ ↦ Prod.ext (map_zero (V.act g)).symm rfl⟩

theorem Idem.second_k (X : Base G) (V W : Rep G) :
    k ((Idem.second V W).bundle X) = k (Bundle.full X W) := by
  change k ((Bundle.null X V).add (Bundle.full X W)) = _
  rw [k_add, Bundle.null_zero, zero_add]

namespace Bundle

open ContinuousLinearMap

variable {W : Rep G} {E : Bundle X} {i : Base.Map Y X}

/-- Three elementary operations interchanging two identified images. -/
def interchange {V : Rep G} (f : (full X V).Arrow (full X W))
    (r : (full X W).Arrow (full X V)) :
    Bridge (full X (V.add W)) (full X (V.add W)) :=
  ((Bridge.lower f).trans (Bridge.upper r.neg)).trans (Bridge.lower f)

theorem interchange_at (f : (full X E.V).Arrow (full X W))
    (r : (full X W).Arrow (full X E.V)) (x : X)
    (l : ∀ v, r.a x (f.a x v) = E.p x v) (h : ∀ w, f.a x (r.a x w) = w)
    (m : ∀ w, E.p x (r.a x w) = r.a x w) :
    ((E.add (null X W)).conjugate (interchange f r)).p x = (Idem.second E.V W).p := by
  apply ContinuousLinearMap.ext
  rintro ⟨v,w⟩
  let t := interchange f r
  have hi : (t.r.a x (v,w)).1 = v + r.a x (w - f.a x v) := by
    change v + -(-r.a x (w + -f.a x v)) = _
    rw [neg_neg, sub_eq_add_neg]
  have he : (E.add (null X W)).p x (t.r.a x (v,w)) = (r.a x w,0) := by
    refine Prod.ext (show E.p x (t.r.a x (v,w)).1 = r.a x w from ?_) rfl
    rw [hi, map_sub, l, map_add, map_sub, m, E.idem, add_sub_cancel]
  change t.f.a x ((E.add (null X W)).p x (t.r.a x (v,w))) = (0,w)
  rw [he]
  change (r.a x w + -r.a x (0 + f.a x (r.a x w)), 0 + f.a x (r.a x w) +
    f.a x (r.a x w + -r.a x (0 + f.a x (r.a x w)))) = (0,w)
  simp [h]

theorem extend_bridge [Finite G] (hi : Injective i) (b : Bridge (E.pull i) (full Y W)) :
    ∃ t : Bridge (full X (E.V.add W)) (full X (E.V.add W)),
      ∀ y, ((E.add (null X W)).conjugate t).p (i y) = (Idem.second E.V W).p := by
  let a := fun y ↦ (b.f.a y).comp (E.p (i y))
  have hc : Continuous a := b.f.cont.clm_comp (E.cont.comp i.cont)
  have ha (g y v) : a (Y.act g y) (E.V.act g v) = W.act g (a y v) := by
    simp only [a, ContinuousLinearMap.comp_apply, i.equiv, E.equiv]
    exact b.f.equiv g y _ (E.idem _ _)
  obtain ⟨f, hf⟩ := extend_equiv i hi a hc ha
  obtain ⟨r, hr⟩ := extend_equiv (V := W) (W := E.V) i hi b.r.a b.r.cont
    (fun g y v ↦ b.r.equiv g y v rfl)
  refine ⟨interchange f r, fun y ↦ interchange_at f r (i y) ?_ ?_ ?_⟩
  · intro v
    rw [hf, hr]
    exact b.left y _ (E.idem _ _)
  · intro w
    rw [hr, hf]
    change b.f.a y (E.p (i y) (b.r.a y w)) = w
    rw [show E.p (i y) (b.r.a y w) = b.r.a y w from b.r.maps y w rfl]
    exact b.right y w rfl
  · intro w
    rw [hr]
    exact b.r.maps y w rfl

end Bundle

/-- Represent a relative class by two projectors equal on the subspace. -/
theorem relative [Finite G] {q : K₀ X} (i : Base.Map Y X) (hi : Injective i)
    (h : pull i q = 0) :
    ∃ (E : Bundle X) (c : Idem E.V), q = k E - k (c.bundle X) ∧ ∀ y, E.p (i y) = c.p := by
  obtain ⟨E,W,e,⟨b⟩⟩ := represent_trivial i h
  obtain ⟨t, ht⟩ := Bundle.extend_bridge hi b
  refine ⟨(E.add (Bundle.null X W)).conjugate t, Idem.second E.V W, ?_, ht⟩
  rw [e, ← ((E.add (Bundle.null X W)).conjugate_iso t).eq,
    k_add, Bundle.null_zero, add_zero, Idem.second_k]

end TopologyByExample.MaltsevCompact.K
