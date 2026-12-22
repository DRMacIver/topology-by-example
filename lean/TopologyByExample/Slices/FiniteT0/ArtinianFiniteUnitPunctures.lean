/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMaps
public import TopologyByExample.Theorems.DoorRecognition

/-!
# Door and cut-point tests on small finite orders

On a nonempty finite order the door property is equivalent to the
existence of a point incident with every strict comparison. For cut
points we give two sufficient tests. A pendant point is isolated on
removal of its neighbour, whereas short comparability paths avoiding
each puncture witness the absence of cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.SmallModels

open Set

variable {c : Code}

/-- In a nonempty finite order, the door property is the star condition. -/
theorem door_iff [Nonempty c.Space] : DoorSpace c.Space ↔ c.checkStar = true := by
  rw [Code.checkStar_eq_true_iff]
  constructor
  · intro h
    by_cases hd : DiscreteTopology c.Space
    · exact ⟨Classical.arbitrary _, fun x y _ _ hxy ↦
        ((FiniteT0.isOpen_singleton_iff_isMax x).mp (isOpen_discrete _)).eq_of_le hxy⟩
    by_cases ha : AlmostDiscreteSpace c.Space
    · obtain ⟨p, _, hp⟩ := ha.exists_not_isOpen_singleton
      exact ⟨p, fun x y hx _ hxy ↦
        ((FiniteT0.isOpen_singleton_iff_isMax x).mp (hp x hx)).eq_of_le hxy⟩
    have ht : ¬ T1Space c.Space := by
      intro ht
      exact hd inferInstance
    obtain ⟨p, hp⟩ := DoorSpace.principalPresentation hd ha ht
    refine ⟨p, fun x y _ hy hxy ↦ ?_⟩
    have hcy : IsClosed ({y} : Set c.Space) :=
      isOpen_compl_iff.mp ((hp _).mpr (Or.inl hy.symm))
    exact le_antisymm hxy (((FiniteT0.isClosed_singleton_iff_isMin y).mp hcy) hxy)
  rintro ⟨p, hp⟩
  constructor
  intro s
  by_cases ho : IsOpen s
  · exact Or.inl ho
  right
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet] at ho
  apply Topology.IsUpperSet.isClosed_iff_isLower.mpr
  unfold IsUpperSet at ho
  push Not at ho
  obtain ⟨a, b, hab, ha, hb⟩ := ho
  intro x y hyx hx
  by_contra hy
  have hs : a = p ∨ b = p :=
    or_iff_not_imp_left.mpr fun ha' ↦ by_contra fun hb' ↦ hb ((hp a b ha' hb' hab) ▸ ha)
  have ht : y = p ∨ x = p :=
    or_iff_not_imp_left.mpr fun hy' ↦ by_contra fun hx' ↦ hy ((hp y x hy' hx' hyx).symm ▸ hx)
  rcases hs with hs | hs <;> subst p <;> rcases ht with he | he
  · subst y
    exact hy ha
  · subst x
    have hya : y ≠ a := ne_of_mem_of_not_mem ha hy |>.symm
    have hba : b ≠ a := ne_of_mem_of_not_mem ha hb |>.symm
    have he := hp y b hya hba (hyx.trans hab)
    exact hba (le_antisymm (he ▸ hyx) hab)
  · subst y
    have hab' : a ≠ b := ne_of_mem_of_not_mem ha hb
    have hxb : x ≠ b := ne_of_mem_of_not_mem hx hb
    have he := hp a x hab' hxb (hab.trans hyx)
    exact hab' (le_antisymm hab (he.symm ▸ hyx))
  · subst x
    exact hb hx

/-- A point comparable to just one other point, with a third point available. -/
def pendant (c : Code) : Bool :=
  decide (∃ x p : c.Space, x ≠ p ∧ (∀ z, z ≤ x ∨ x ≤ z → z = x ∨ z = p) ∧
    ∃ y : c.Space, y ≠ x ∧ y ≠ p)

/-- Deleting the neighbour makes a proper singleton clopen in the puncture. -/
theorem cut_of_pendant [PreconnectedSpace c.Space] (h : pendant c = true) :
    HasCutPoint c.Space := by
  obtain ⟨x, p, hxp, hp, y, hyx, hyp⟩ := of_decide_eq_true h
  let A : Set c.Space := {p}ᶜ
  let u : A := ⟨x, hxp⟩
  let v : A := ⟨y, hyp⟩
  have hu : IsMax u := by
    intro z hz
    have he : z = u := Subtype.ext ((hp _ (Or.inr hz)).resolve_right z.property)
    exact he.le
  have hl : IsMin u := by
    intro z hz
    have he : z = u := Subtype.ext ((hp _ (Or.inl hz)).resolve_right z.property)
    exact he.ge
  have hcl : IsClopen ({u} : Set A) := ⟨(FiniteT0.isClosed_singleton_iff_isMin u).mpr hl,
    (FiniteT0.isOpen_singleton_iff_isMax u).mpr hu⟩
  refine ⟨p, fun hc ↦ ?_⟩
  rcases preconnectedSpace_iff_clopen.mp (isPreconnected_iff_preconnectedSpace.mp hc)
      _ hcl with he | he
  · exact (singleton_nonempty _).ne_empty he
  have hv : v ∈ ({u} : Set A) := he.symm ▸ mem_univ _
  exact hyx (congrArg Subtype.val (mem_singleton_iff.mp hv))

/-- Start at one label and spread along comparabilities. The deleted
point may be reached, but can never be used to reach a further point. -/
def spread (p a : c.Space) : ℕ → ℕ
  | 0 => 2 ^ a.val
  | k + 1 =>
    let S := spread p a k
    orIdx (fun i d ↦ if i ≠ p.val ∧ S.testBit i = true then d ||| c.up i else 0) c.rows 0

private theorem spread_sound (p a : c.Space) (ha : a ≠ p) (k : ℕ) (x : c.Space) (hx : x ≠ p)
    (h : (spread p a k).testBit x.val = true) :
    Relation.EqvGen (α := ({p}ᶜ : Set c.Space)) (· ≤ ·) ⟨a, ha⟩ ⟨x, hx⟩ := by
  induction k generalizing x with
  | zero =>
    rw [spread, Nat.testBit_two_pow, decide_eq_true_eq] at h
    obtain rfl := Code.Space.ext h
    exact .refl _
  | succ k ih =>
    rw [spread, Code.testBit_orIdx_points] at h
    obtain ⟨y, hy⟩ := h
    split_ifs at hy with hw
    · have hyp : y ≠ p := fun he ↦ hw.1 (congrArg _ he)
      refine .trans _ _ _ (ih y hyp hw.2) ?_
      rw [Nat.testBit_lor, Bool.or_eq_true, Code.testBit_up_iff_le] at hy
      exact hy.elim (fun hh ↦ .symm _ _ (.rel _ _ hh)) (fun hh ↦ .rel _ _ hh)
    · exact Bool.false_ne_true (by simpa only [Nat.zero_testBit] using hy) |>.elim

/-- Three steps suffice for the examples here. A separate starting
point is allowed for each puncture. -/
def punctures (c : Code) : Bool := (points c).all fun p ↦ (points c).any fun a ↦
  decide (a ≠ p) && (points c).all fun x ↦ decide (x = p) || (spread p a 3).testBit x.val

/-- When these paths exist, no point is a cut point. -/
theorem no_cut (h : punctures c = true) : ¬ HasCutPoint c.Space := by
  intro hc
  obtain ⟨p, hp⟩ := hc.exists_point
  obtain ⟨a, _, ha⟩ := List.any_eq_true.mp (List.all_eq_true.mp h p (mem_points _))
  rw [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at ha
  have reached (x : ({p}ᶜ : Set c.Space)) :
      Relation.EqvGen (· ≤ ·) (⟨a, ha.1⟩ : ({p}ᶜ : Set c.Space)) x := by
    have hx := ha.2 x (mem_points _)
    rw [Bool.or_eq_true, decide_eq_true_eq] at hx
    exact spread_sound p a ha.1 3 x x.property (hx.resolve_left x.property)
  apply hp
  apply isPreconnected_iff_preconnectedSpace.mpr
  exact FiniteT0.preconnectedSpace_iff_comparability.mpr fun x y ↦
    .trans _ _ _ (.symm _ _ (reached x)) (reached y)

end TopologyByExample.FinitePoset.Extended.SmallModels
