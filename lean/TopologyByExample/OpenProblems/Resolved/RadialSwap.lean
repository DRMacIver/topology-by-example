/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialBase
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Local cylinder swaps

A translation on a union of two cylinders interchanges their patterns.
It extends by the identity elsewhere and preserves the radial conditions
since only two displacements occur. This works on the punctured space
when the distinguishing finite set contains both point supports.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)} {s t : Finset I} {u v w : V I}

public theorem matchesOn.refl (s : Finset I) (u : V I) : matchesOn s u u := fun _ _ ↦ rfl

public theorem matchesOn.symm (h : matchesOn s u v) : matchesOn s v u :=
  fun j hj ↦ (h j hj).symm

public theorem matchesOn.trans (h : matchesOn s u v) (k : matchesOn s v w) : matchesOn s u w :=
  fun j hj ↦ (h j hj).trans (k j hj)

public theorem matchesOn.mono (h : matchesOn s u v) (ht : t ⊆ s) : matchesOn t u v :=
  fun j hj ↦ h j (ht hj)

public theorem match_zero (h : matchesOn s u 0) (hu : u.support ⊆ s) : u = 0 := by
  apply Finsupp.ext
  intro j
  by_cases hj : j ∈ u.support
  · exact h j (hu hj)
  exact not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr hj)

public theorem Ordinary.inside {U : Set X} (h : Ordinary Uᶜ) {x : X} (hx : x ∈ U) :
    ∃ s : Finset I, ∀ y : X, matchesOn s x.val y.val → y ∈ U := by
  obtain ⟨s, hs⟩ := h x fun he ↦ he hx
  exact ⟨s, fun y hy ↦ Classical.byContradiction fun he ↦ hs y he hy⟩

namespace Layout

variable (L : Layout I)

private theorem shifted {F : Set X} (h : L.smallTraces F) (d : V I) :
    L.smallTraces {x : X | x.val + d ∈ Subtype.val '' F} := by
  intro s v
  filter_upwards [h s (v + d)] with n hn
  refine (Cardinal.mk_le_mk_of_subset ?_).trans_lt hn
  rintro i ⟨hi, x, hx, he⟩
  refine ⟨hi, ?_⟩
  change x.val + d ∈ Subtype.val '' F at hx
  rwa [he, add_right_comm, add_assoc (s n) v d] at hx

private theorem two_shift (s : Finset I) (d : V I) (p : X → Prop) [DecidablePred p]
    (hp : ∀ x y : X, matchesOn s x.val y.val → (p x ↔ p y)) (f : X → X)
    (hf : ∀ x, (f x).val = x.val + if p x then d else 0) :
    @Continuous X X (L.topology X) (L.topology X) f := by
  classical
  let _ := L.topology X
  refine continuous_iff_isClosed.mpr fun F h ↦ L.closed_iff.mpr ?_
  rcases L.closed_iff.mp h with rfl | ⟨ho, hs⟩
  · exact .inl preimage_univ
  refine .inr ⟨fun x hx ↦ ?_, L.small_mono (L.small_union hs (L.shifted hs d)) ?_⟩
  · obtain ⟨t, ht⟩ := ho (f x) hx
    refine ⟨s ∪ t, fun y hy he ↦ ht (f y) hy ?_⟩
    intro j hj
    have eq : (if p x then d else 0) = (if p y then d else 0) :=
      if_congr (hp x y (he.mono Finset.subset_union_left)) rfl rfl
    rw [hf, hf, eq, Finsupp.add_apply, Finsupp.add_apply, he j (Finset.mem_union_right _ hj)]
  intro x hx
  by_cases h : p x
  · exact .inr ⟨f x, hx, by rw [hf, ite_eq_left h]⟩
  have e : f x = x := Subtype.ext (by rw [hf, ite_eq_right h, add_zero])
  change f x ∈ F at hx
  exact .inl (e ▸ hx)

private theorem moved (x a b : V I) (h : matchesOn s a x) :
    matchesOn s b (x + (a + b)) := by
  intro j hj
  rw [Finsupp.add_apply, Finsupp.add_apply, ← h j hj, ← add_assoc, ZModModule.add_self, zero_add]

public theorem swap (full : ∀ x : V I, x ≠ 0 → x ∈ X) (a b : X)
    (ha : a.val.support ⊆ s) (hb : b.val.support ⊆ s) :
    ∃ e : @Homeomorph X X (L.topology X) (L.topology X), e a = b ∧ e b = a ∧
      (∀ x : X, matchesOn s a.val x.val → matchesOn s b.val (e x).val) ∧
      (∀ x : X, ¬matchesOn s a.val x.val → ¬matchesOn s b.val x.val → e x = x) := by
  classical
  let _ := L.topology X
  let d := a.val + b.val
  let p (x : X) := matchesOn s a.val x.val ∨ matchesOn s b.val x.val
  have left (x : X) (h : matchesOn s a.val x.val) : matchesOn s b.val (x.val + d) :=
    moved _ _ _ h
  have right (x : X) (h : matchesOn s b.val x.val) : matchesOn s a.val (x.val + d) := by
    rw [show d = b.val + a.val from add_comm _ _]
    exact moved _ _ _ h
  have hm (x : X) : x.val + (if p x then d else 0) ∈ X := by
    by_cases h : p x
    · rw [ite_eq_left h]
      by_cases e : x.val + d = 0
      · rw [e]
        rcases h with h | h
        · have eq := left x h
          rw [e] at eq
          exact match_zero eq hb ▸ b.property
        have eq := right x h
        rw [e] at eq
        exact match_zero eq ha ▸ a.property
      exact full _ e
    rw [ite_eq_right h, add_zero]
    exact x.property
  let f (x : X) : X := ⟨_, hm x⟩
  have hf (x : X) : (f x).val = x.val + if p x then d else 0 := rfl
  have app (x : X) (h : p x) : (f x).val = x.val + d := by rw [hf, ite_eq_left h]
  have fix (x : X) (h : ¬p x) : f x = x := Subtype.ext (by rw [hf, ite_eq_right h, add_zero])
  have inv : Function.Involutive f := by
    intro x
    by_cases h : p x
    · have h' : p (f x) := by
        unfold p
        rw [app _ h]
        exact h.elim (fun he ↦ .inr (left x he)) (fun he ↦ .inl (right x he))
      exact Subtype.ext (by rw [app _ h', app _ h, add_assoc, ZModModule.add_self, add_zero])
    rw [fix _ h, fix _ h]
  have hp (x y : X) (he : matchesOn s x.val y.val) : p x ↔ p y :=
    ⟨fun h ↦ h.imp (·.trans he) (·.trans he),
      fun h ↦ h.imp (·.trans he.symm) (·.trans he.symm)⟩
  have hc := L.two_shift s d p hp f hf
  let e : X ≃ₜ X := ⟨⟨f, f, inv, inv⟩, hc, hc⟩
  refine ⟨e, ?_, ?_, ?_, fun x hx hy ↦ fix x (not_or.mpr ⟨hx, hy⟩)⟩
  · change f a = b
    apply Subtype.ext
    rw [app a (.inl (.refl _ _))]
    unfold d
    rw [← add_assoc, ZModModule.add_self, zero_add]
  · change f b = a
    apply Subtype.ext
    rw [app b (.inr (.refl _ _))]
    unfold d
    rw [add_comm a.val, ← add_assoc, ZModModule.add_self, zero_add]
  intro x h
  change matchesOn s _ (f x).val
  rw [app _ (.inl h)]
  exact left x h

public theorem translate (hz : (0 : V I) ∈ X) (full : ∀ x : V I, x ≠ 0 → x ∈ X)
    [Nonempty I] : ¬ @HomeomorphismFixedPointProperty X (L.topology X) := by
  classical
  let _ := L.topology X
  obtain ⟨i⟩ := ‹Nonempty I›
  let d := axis i
  have mem (x : V I) : x ∈ X := by
    by_cases e : x = 0
    · exact e ▸ hz
    exact full x e
  let f (x : X) : X := ⟨x.val + d, mem _⟩
  have inv : Function.Involutive f := fun x ↦ Subtype.ext (show x.val + d + d = x.val by
    rw [add_assoc, ZModModule.add_self, add_zero])
  have hc := L.two_shift ∅ d (fun _ ↦ True) (fun _ _ _ ↦ Iff.rfl) f (fun _ ↦ rfl)
  let e : X ≃ₜ X := ⟨⟨f, f, inv, inv⟩, hc, hc⟩
  intro h
  obtain ⟨x, hx⟩ := h.out e
  have he : x.val + d = x.val := congrArg Subtype.val hx
  have hd : d = 0 := add_left_cancel (he.trans (add_zero _).symm)
  have he' := DFunLike.congr_fun hd i
  simp [d, axis] at he'

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
