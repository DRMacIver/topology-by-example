/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Excision
public import TopologyByExample.Theorems.MaltsevCompact.K.Fibre

/-!
# Descending an isomorphism through a compact quotient

An isomorphism specified on the fibres pulls down if its forward maps
agree wherever the images of the base points agree. Project first, then
use the quotient topology on the compact images. Invertibility can be
checked before descent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Cover

variable {f : Base.Map X Z} {g : Base.Map Y Z} {E F : Bundle Z}

/-- Descend a compatible pair of isomorphisms. -/
theorem descend (h : Cover f g) (a : Bridge (E.pull f) (F.pull f))
    (b : Bridge (E.pull g) (F.pull g))
    (hf : ∀ x x', f x = f x' → ∀ v, E.p (f x) v = v → a.f.a x v = a.f.a x' v)
    (hg : ∀ y y', g y = g y' → ∀ v, E.p (g y) v = v → b.f.a y v = b.f.a y' v)
    (he : ∀ x y, f x = g y → ∀ v, E.p (f x) v = v → a.f.a x v = b.f.a y v) : E.Iso F := by
  let A := fun x ↦ (a.f.a x).comp (E.p (f x))
  let B := fun y ↦ (b.f.a y).comp (E.p (g y))
  have ea (x x') (e : f x = f x') : A x = A x' := ContinuousLinearMap.ext fun v ↦ by
    simp only [A, ContinuousLinearMap.comp_apply, ← e]
    exact hf x x' e _ (E.idem _ _)
  have eb (y y') (e : g y = g y') : B y = B y' := ContinuousLinearMap.ext fun v ↦ by
    simp only [B, ContinuousLinearMap.comp_apply, ← e]
    exact hg y y' e _ (E.idem _ _)
  have ec (x y) (e : f x = g y) : A x = B y := ContinuousLinearMap.ext fun v ↦ by
    simp only [A, B, ContinuousLinearMap.comp_apply, ← e]
    exact he x y e _ (E.idem _ _)
  obtain ⟨u, hu, ha, hb⟩ := h.paste (a.f.cont.clm_comp (E.cont.comp f.cont))
    (b.f.cont.clm_comp (E.cont.comp g.cont)) ea eb ec
  have ua (x v) (hv : E.p (f x) v = v) : u (f x) v = a.f.a x v :=
    (DFunLike.congr_fun (ha x) v).trans (congrArg (a.f.a x) hv)
  have ub (y v) (hv : E.p (g y) v = v) : u (g y) v = b.f.a y v :=
    (DFunLike.congr_fun (hb y) v).trans (congrArg (b.f.a y) hv)
  let t : E.Arrow F := {
    a := u
    cont := hu
    maps := by
      intro z v hv
      rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
      · rw [ua x v hv]
        exact a.f.maps x v hv
      · rw [ub y v hv]
        exact b.f.maps y v hv
    equiv := by
      intro k z v hv
      have hw : E.p (Z.act k z) (E.V.act k v) = E.V.act k v :=
        (E.equiv k z v).trans (congrArg (E.V.act k) hv)
      rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
      · rw [← f.equiv] at hw ⊢
        rw [ua _ _ hw, ua _ _ hv]
        exact a.f.equiv k x v hv
      · rw [← g.equiv] at hw ⊢
        rw [ub _ _ hw, ub _ _ hv]
        exact b.f.equiv k y v hv }
  refine (Bridge.ofMono t ?_ ?_).iso
  · intro z v hv e
    rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
    · exact a.mono x v hv ((ua x v hv).symm.trans e)
    · exact b.mono y v hv ((ub y v hv).symm.trans e)
  · intro z
    rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
    · exact a.rank x
    · exact b.rank y

end Cover

/-- Glue two trivializations on an overlap by the matrix carrying a
specified fibre of the first one to a fibre of the second one. -/
def transition {E : Bundle Z} {V : Rep G} {f : Base.Map X Z} {g : Base.Map Y Z}
    (a : Bridge (E.pull f) (.full X V)) (b : Bridge (E.pull g) (.full Y V))
    (s : Base.Map Y X) (t : Base.Map Y Y) (e : ∀ y, f (s y) = g (t y)) :
    Bridge (.full Y V) (.full Y V) :=
  let j : Bridge ((E.pull g).pull t) ((E.pull f).pull s) := {
    f := ⟨fun _ ↦ 1, continuous_const, fun y v h ↦
      (congrArg (fun z ↦ E.p z v) (e y)).trans h, fun _ _ _ _ ↦ rfl⟩
    r := ⟨fun _ ↦ 1, continuous_const, fun y v h ↦
      (congrArg (fun z ↦ E.p z v) (e y).symm).trans h, fun _ _ _ _ ↦ rfl⟩
    left := fun _ _ _ ↦ rfl
    right := fun _ _ _ ↦ rfl }
  ((b.pull t).symm.trans j).trans (a.pull s)

theorem transition_apply {E : Bundle Z} {V : Rep G} {f : Base.Map X Z} {g : Base.Map Y Z}
    (a : Bridge (E.pull f) (.full X V)) (b : Bridge (E.pull g) (.full Y V))
    (s : Base.Map Y X) (t : Base.Map Y Y) (e : ∀ y, f (s y) = g (t y)) (y : Y) (v : V) :
    (transition a b s t e).f.a y v = a.f.a (s y) (b.r.a (t y) v) := rfl

end TopologyByExample.MaltsevCompact.K
