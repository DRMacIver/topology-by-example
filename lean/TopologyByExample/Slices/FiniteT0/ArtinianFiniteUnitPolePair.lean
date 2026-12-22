/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleOmissions
public import TopologyByExample.Theorems.ArtinianFiniteUnitPoleExceptional
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameFinish
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Preserving the conflict between two closed points

Only one of the two minima of a suspension needs a larger fibre to
obtain collectionwise Hausdorffness. Rigidification and a rooted
product preserve this property because neither introduces new minima.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set Sum FastCap FrameOrder Moving Decoration FiniteT0

/-- A distinguished minimum meeting another, with no conflicts among
the remaining minima. -/
structure Pair (X : Type) [PartialOrder X] where
  /-- The point to be doubled. -/
  b : X
  /-- A distinct closed point. -/
  c : X
  /-- Both are closed. -/
  low : IsMin b ∧ IsMin c
  /-- The points differ. -/
  ne : c ≠ b
  /-- The points have a common upper bound. -/
  above : ∃ z : X, b ≤ z ∧ c ≤ z
  /-- The remaining closed points have disjoint principal filters. -/
  good : Separated (fun x ↦ x ≠ b)

variable {X Y : Type} [PartialOrder X] [PartialOrder Y]

namespace Pair

/-- The two poles share an upper bound. -/
def poles (X : Type) [PartialOrder X] [Nonempty X] : Pair (Suspension X) where
  b := Suspension.bot false
  c := Suspension.bot true
  low := ⟨minimum _, minimum _⟩
  ne := fun h ↦ Bool.false_ne_true (Suspension.bot.inj h.symm)
  above := ⟨Suspension.of (Classical.arbitrary X), Suspension.bot_le_of _ _,
    Suspension.bot_le_of _ _⟩
  good := by
    intro _ y z _ _ my hy mz hz
    obtain ⟨u, rfl⟩ := Suspension.isMin_iff.mp my
    obtain ⟨v, rfl⟩ := Suspension.isMin_iff.mp mz
    cases u <;> cases v <;> simp_all

/-- An extra singleton does not create a conflict. -/
def sum [Subsingleton Y] (d : Pair X) : Pair (X ⊕ Y) where
  b := inl d.b
  c := inl d.c
  low := ⟨isMin_inl_iff.mpr d.low.1, isMin_inl_iff.mpr d.low.2⟩
  ne := fun e ↦ d.ne (inl_injective e)
  above := by
    obtain ⟨z, l, k⟩ := d.above
    exact ⟨inl z, inl_le_inl_iff.mpr l, inl_le_inl_iff.mpr k⟩
  good := by
    rintro (x | x) (y | y) (z | z) l k my hy mz hz
    · exact congrArg inl (d.good x y z (inl_le_inl_iff.mp l) (inl_le_inl_iff.mp k)
        (isMin_inl_iff.mp my) (fun e ↦ hy (congrArg inl e))
        (isMin_inl_iff.mp mz) (fun e ↦ hz (congrArg inl e)))
    · exact (not_inr_le_inl k).elim
    · exact (not_inr_le_inl l).elim
    · exact (not_inr_le_inl l).elim
    · exact (not_inl_le_inr l).elim
    · exact (not_inl_le_inr l).elim
    · exact (not_inl_le_inr k).elim
    exact congrArg inr (Subsingleton.elim _ _)

/-- No new minimum lies among the leaves. -/
def decorate (d : Pair X) (S : Set X) : Pair (Decoration X S) where
  b := of d.b
  c := of d.c
  low := ⟨isMin_of.mpr d.low.1, isMin_of.mpr d.low.2⟩
  ne := fun e ↦ d.ne (of_injective e)
  above := by
    obtain ⟨z, l, k⟩ := d.above
    exact ⟨of z, of_le_of.mpr l, of_le_of.mpr k⟩
  good := by
    rintro x (y | y) (z | z) l k my hy mz hz
    · exact congrArg of (d.good ((collapse S).r x) y z
        ((collapse S).mr l) ((collapse S).mr k)
        (isMin_of.mp my) (fun e ↦ hy (congrArg of e))
        (isMin_of.mp mz) (fun e ↦ hz (congrArg of e)))
    · exact (not_top_le_of z z.val (mz (of_le_top.mpr le_rfl))).elim
    · exact (not_top_le_of y y.val (my (of_le_top.mpr le_rfl))).elim
    exact (not_top_le_of y y.val (my (of_le_top.mpr le_rfl))).elim

/-- The minima in the product all lie at height zero. -/
def product [OrderBot Y] (d : Pair X) : Pair (X × Y) where
  b := (d.b, ⊥)
  c := (d.c, ⊥)
  low := ⟨d.low.1.prodMk isMin_bot, d.low.2.prodMk isMin_bot⟩
  ne := fun e ↦ d.ne (congrArg Prod.fst e)
  above := by
    obtain ⟨z, l, k⟩ := d.above
    exact ⟨(z, ⊥), ⟨l, le_rfl⟩, ⟨k, le_rfl⟩⟩
  good := by
    intro x y z l k my hy mz hz
    have ey := le_bot_iff.mp ((Prod.isMin_iff.mp my).2 bot_le)
    have ez := le_bot_iff.mp ((Prod.isMin_iff.mp mz).2 bot_le)
    exact Prod.ext (d.good x.1 y.1 z.1 l.1 k.1
      (Prod.isMin_iff.mp my).1 (fun e ↦ hy (Prod.ext e ey))
      (Prod.isMin_iff.mp mz).1 (fun e ↦ hz (Prod.ext e ez))) (ey.trans ez.symm)

end Pair

variable {r : Slices.Row 32} {p s : Bool}

private theorem followPair [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    (d : Pair X) (h : Body X r p s) (e : Rigidify.Steps X Y) :
    Finite Y ∧ Nonempty (Pair Y) ∧ ∃ u, @Body Y (Topology.upperSet _) r p u := by
  classical
  induction e with
  | refl =>
    rw [← Topology.IsUpperSet.topology_eq_upperSetTopology (α := X)]
    exact ⟨inferInstance, ⟨d⟩, _, h⟩
  | @add Z _ _ S ih =>
    let : TopologicalSpace Z := Topology.upperSet _
    let : Topology.IsUpperSet Z := ⟨rfl⟩
    obtain ⟨_, ⟨a⟩, u, f⟩ := ih
    exact ⟨inferInstance, ⟨a.decorate S⟩, _,
      f.decorate (S := S) decide_eq_true_iff.symm⟩

/-- Prepared for either value of semiregularity. -/
def Paired (r : Slices.Row 32) (p : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X)
    (_ : Finite X), Nonempty (Pair X) ∧ Form X r p false ∧ NoBeat X ∧
      ∀ x : X, IsMax x → ¬ IsMin x

private theorem addRoot [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    (d : Pair X) (h : Body X r p s) (hr : OrderRigid X) : Paired r p := by
  obtain ⟨g, a, f, e⟩ := h.row
  have he := (e 6).mp (rigidSpace_iff.mpr hr)
  have h' := Form.single e h.pointed rfl rfl he
  have hh := h'.row
  rw [decorate_twice] at hh
  have h0 : Form (Single.Space X) r p false := ⟨hh, h'.pointed⟩
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
  let : Topology.IsUpperSet (Single.Space X × Y) := Topology.IsUpperSet.prod
  have hl : ShortLeaves (Single.Space X) := short (fun _ _ ↦ trivial)
  have hs : ∀ x : Single.Space X, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx hm
    · exact not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr le_rfl))
    exact not_top_le_of t t.val (hm (of_le_top.mpr le_rfl))
  exact ⟨Single.Space X × Y, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨(d.decorate univ).product⟩, h0.product hl hy (hu.mpr rfl), RootedProduct.noBeat hs,
    fun _ l k ↦ hs _ (Prod.isMax_iff.mp l).1 (Prod.isMin_iff.mp k).1⟩

/-- The rigidity construction is compatible with the designated minimum. -/
theorem paired [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    (d : Pair X) (h : Body X r p s) : Paired r p := by
  obtain ⟨Y, _, _, e, hr⟩ := Rigidify.exists_rigid X
  obtain ⟨-, ⟨a⟩, u, f⟩ := followPair d h e
  let : TopologicalSpace Y := Topology.upperSet _
  let : Topology.IsUpperSet Y := ⟨rfl⟩
  exact addRoot a f hr

end TopologyByExample.FinitePoset.Extended.Poles
