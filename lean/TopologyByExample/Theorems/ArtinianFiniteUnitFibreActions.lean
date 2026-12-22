/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationActions
import all TopologyByExample.Theorems.DoubleRecognition
import TopologyByExample.Theorems.RigidT0
import Mathlib.Tactic.NormNum

/-!
# Abelian actions and point stabilizers on indiscrete fibres

Only homeomorphisms preserving fibre sizes lift to the total space.
The size-preserving group and the sizes of its fixed fibres determine
whether the total group is abelian. If any fibre is nontrivial, they
also determine the existence of a point with trivial stabilizer.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Function

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- The subgroup preserving each fibre size is abelian. -/
def Commute (m : X → Cardinal.{u}) : Prop :=
  ∀ d f : X ≃ₜ X, (∀ x, m x = m (d x)) → (∀ x, m x = m (f x)) → d.trans f = f.trans d

/-- Only the identity preserves fibre sizes. -/
def Rigid (m : X → Cardinal.{u}) : Prop :=
  ∀ d : X ≃ₜ X, (∀ x, m x = m (d x)) → d = Homeomorph.refl _

private theorem commute_pair {A : Type u} (ha : #A = 2) {f g : A → A}
    (hf : Injective f) (hg : Injective g) (a : A) : f (g a) = g (f a) := by
  obtain ⟨b, hb, h⟩ := (Cardinal.mk_eq_two_iff' a).mp ha
  by_cases hf' : f a = a
  · rw [hf']
    by_cases hg' : g a = a
    · rw [hg', hf']
    exact (h _ (fun he ↦ hg' (hf (he.trans hf'.symm)))).trans (h _ hg').symm
  by_cases hg' : g a = a
  · rw [hg']
    exact (h _ hf').trans (h _ (fun he ↦ hf' (hg (he.trans hg'.symm)))).symm
  have aux (d : A → A) (hd : Injective d) (hd' : d a ≠ a) : d b = a :=
    by_contra fun hn ↦ hb (hd ((h _ hn).trans (h _ hd').symm))
  rw [h _ hg', h _ hf', aux _ hf hf', aux _ hg hg']

variable [T0Space X] (h : IndiscreteFibres m p)

include h

private theorem pair_of_abelian [AbelianHomeomorphismGroup Y] {x : X} (hx : m x ≠ 1) :
    m x = 2 ∧ ∀ d : X ≃ₜ X, (∀ z, m z = m (d z)) → d x = x := by
  classical
  have : Nontrivial {y // p y = x} :=
    not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff x).mpr hx)
  obtain ⟨y, z, hyz⟩ := exists_pair_ne {y // p y = x}
  have ht := DoubleRecognition.support (show z.val ≠ y.val from
    fun he ↦ hyz (Subtype.ext he.symm))
    (h.inseparable_iff.mpr (y.property.trans z.property.symm))
  constructor
  · rw [← h.size, Cardinal.mk_eq_two_iff' y]
    refine ⟨z, hyz.symm, fun w hw ↦ ?_⟩
    let e := RigidT0.swapHomeomorph (h.inseparable_iff.mpr (y.property.trans w.property.symm))
    have he : e y.val = w.val := Equiv.swap_apply_left _ _
    have hne : e y.val ≠ y.val := fun h' ↦ hw (Subtype.ext (he.symm.trans h'))
    exact Subtype.ext (he.symm.trans ((ht e).resolve_left hne))
  intro d hd
  obtain ⟨e, he, -⟩ := h.lift d hd
  rw [← y.property, ← he]
  exact (ht e).elim (congrArg p) (fun he' ↦
    (congrArg p he').trans (z.property.trans y.property.symm))

/-- The group is abelian exactly when the size-preserving group on the base
is abelian and each nonsingleton fibre is an invariant pair. -/
theorem abelian_iff :
    AbelianHomeomorphismGroup Y ↔ Commute m ∧
      ∀ x, m x ≠ 1 → m x = 2 ∧ ∀ d : X ≃ₜ X, (∀ z, m z = m (d z)) → d x = x := by
  constructor
  · intro ha
    refine ⟨fun d f hd hf ↦ ?_, fun _ ↦ h.pair_of_abelian⟩
    obtain ⟨e, he, -⟩ := h.lift d hd
    obtain ⟨g, hg, -⟩ := h.lift f hf
    refine Homeomorph.ext fun x ↦ ?_
    obtain ⟨y, rfl⟩ := h.surjective x
    have heq : g (e y) = e (g y) := DFunLike.congr_fun (ha.out e g) y
    change f (d (p y)) = d (f (p y))
    rw [← he, ← hg, heq, he, hg]
  rintro ⟨ha, hpair⟩
  constructor
  intro e g
  obtain ⟨d, he, hd⟩ := h.descend e
  obtain ⟨f, hg, hf⟩ := h.descend g
  refine Homeomorph.ext fun y ↦ ?_
  change g (e y) = e (g y)
  by_cases hy : m (p y) = 1
  · have h₁ : m (f (d (p y))) = 1 := by rw [← hf, ← hd, hy]
    have := (h.singleton_iff _).mp h₁
    have heq : p (e (g y)) = f (d (p y)) := by
      rw [he, hg]
      exact DFunLike.congr_fun (ha f d hf hd) (p y)
    exact congrArg Subtype.val (Subsingleton.elim
      (⟨g (e y), by rw [hg, he]⟩ : {z // p z = f (d (p y))}) ⟨e (g y), heq⟩)
  obtain ⟨h₂, ht⟩ := hpair _ hy
  let A := {z // p z = p y}
  let a : A → A := fun z ↦ ⟨e z, by rw [he, z.property, ht _ hd]⟩
  let b : A → A := fun z ↦ ⟨g z, by rw [hg, z.property, ht _ hf]⟩
  have hi : Injective a := fun _ _ h' ↦ Subtype.ext (e.injective (congrArg Subtype.val h'))
  have hj : Injective b := fun _ _ h' ↦ Subtype.ext (g.injective (congrArg Subtype.val h'))
  exact congrArg Subtype.val (commute_pair ((h.size _).trans h₂) hj hi ⟨y, rfl⟩)

private theorem pair_of_stabilizer {y : Y}
    (hy : ∀ e : Y ≃ₜ Y, e y = y → e = Homeomorph.refl _)
    (hn : ¬ T0Space Y) :
    m (p y) = 2 ∧ ∀ x, x ≠ p y → m x = 1 := by
  classical
  have away (a b : Y) (ha : a ≠ y) (hb : b ≠ y) (he : p a = p b) : a = b := by
    let e := RigidT0.swapHomeomorph (h.inseparable_iff.mpr he)
    have hey : e y = y := Equiv.swap_apply_of_ne_of_ne ha.symm hb.symm
    have hea : e a = b := Equiv.swap_apply_left _ _
    rwa [hy e hey, Homeomorph.refl_apply] at hea
  have other (x) (hx : x ≠ p y) : m x = 1 := by
    apply (h.singleton_iff x).mpr
    refine ⟨fun a b ↦ Subtype.ext (away _ _ ?_ ?_ (a.property.trans b.property.symm))⟩
    · exact fun he ↦ hx (a.property.symm.trans (congrArg p he))
    exact fun he ↦ hx (b.property.symm.trans (congrArg p he))
  have hne : m (p y) ≠ 1 := fun he ↦ hn (h.t0_iff.mpr fun x ↦
    (eq_or_ne x (p y)).elim (fun h' ↦ h'.symm ▸ he) (other x))
  have : Nontrivial {z // p z = p y} :=
    not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff _).mpr hne)
  obtain ⟨z, hz⟩ := exists_ne (⟨y, rfl⟩ : {z // p z = p y})
  refine ⟨?_, other⟩
  rw [← h.size, Cardinal.mk_eq_two_iff' (⟨y, rfl⟩ : {z // p z = p y})]
  exact ⟨z, hz, fun v hv ↦ Subtype.ext (away _ _ (fun he ↦ hv (Subtype.ext he))
    (fun he ↦ hz (Subtype.ext he)) (v.property.trans z.property.symm))⟩

private theorem rigid_of_stabilizer {y : Y}
    (hy : ∀ e : Y ≃ₜ Y, e y = y → e = Homeomorph.refl _) (hn : ¬ T0Space Y) :
    Rigid m := by
  classical
  obtain ⟨h₂, h₁⟩ := h.pair_of_stabilizer hy hn
  intro d hd
  have hd' : d (p y) = p y := by
    by_contra ne
    have hi := (hd (p y)).trans (h₁ _ ne)
    rw [h₂] at hi
    norm_num at hi
  obtain ⟨e, he, -⟩ := h.lift d hd
  have he' : p (e y) = p y := (he y).trans hd'
  let g := RigidT0.swapHomeomorph (h.inseparable_iff.mpr he')
  have hg (z : Y) : p (g z) = p z := by
    change p (Equiv.swap (e y) y z) = p z
    by_cases h₁ : z = e y
    · rw [h₁, Equiv.swap_apply_left, he']
    by_cases h₂ : z = y
    · rw [h₂, Equiv.swap_apply_right, he']
    rw [Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  have hge := hy (e.trans g) (Equiv.swap_apply_left _ _)
  refine Homeomorph.ext fun x ↦ ?_
  obtain ⟨z, rfl⟩ := h.surjective x
  exact (he z).symm.trans ((hg _).symm.trans (congrArg p (DFunLike.congr_fun hge z)))

/-- In a non-T₀ space some point has trivial stabilizer precisely when
there is just one nonsingleton fibre, it has size two, and only the
identity preserves all fibre sizes. -/
theorem trivial_stabilizer_iff (hn : ¬ T0Space Y) :
    (¬ ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ↔
      Rigid m ∧ ∃ x, m x = 2 ∧ ∀ z, z ≠ x → m z = 1 := by
  constructor
  · intro ht
    obtain ⟨y, hy⟩ := not_forall.mp ht
    have he (e : Y ≃ₜ Y) (hey : e y = y) : e = Homeomorph.refl _ :=
      by_contra fun hn' ↦ hy ⟨e, hey, hn'⟩
    exact ⟨h.rigid_of_stabilizer he hn, p y, h.pair_of_stabilizer he hn⟩
  rintro ⟨hr, x, h₂, h₁⟩ ht
  obtain ⟨y, rfl⟩ := h.surjective x
  obtain ⟨e, hey, he⟩ := ht y
  obtain ⟨d, hd, hm⟩ := h.descend e
  rw [hr d hm] at hd
  apply he
  refine Homeomorph.ext fun z ↦ ?_
  change e z = z
  by_cases hz : p z = p y
  · by_cases hzy : z = y
    · exact hzy ▸ hey
    rw [← h.size, Cardinal.mk_eq_two_iff' (⟨y, rfl⟩ : {z // p z = p y})] at h₂
    have hez : e z ≠ y := fun he' ↦ hzy (e.injective (he'.trans hey.symm))
    refine congrArg Subtype.val (h₂.unique (y₁ := (⟨e z, (hd z).trans hz⟩ : {z // p z = p y}))
      (y₂ := ⟨z, hz⟩) ?_ ?_)
    · exact fun he' ↦ hez (congrArg Subtype.val he')
    exact fun he' ↦ hzy (congrArg Subtype.val he')
  have := (h.singleton_iff _).mp (h₁ _ hz)
  exact congrArg Subtype.val (Subsingleton.elim (⟨e z, hd z⟩ : {v // p v = p z}) ⟨z, rfl⟩)

end TopologyByExample.IndiscreteFibres
