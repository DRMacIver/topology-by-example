/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameFinish
public import TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Data retained by a moving marking

The action on the quotient can change even as the homotopy data and
dimension remain unchanged. These are sufficient for testing the total
space once the action on marked and unmarked points has been determined.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FiniteT0 FrameOrder

variable {X Y : Type} [PartialOrder X] [PartialOrder Y]

/-- One involution moves every marked point. In the controlled case its
orbits contain the orbit under the full group at each point and its
fixed points are precisely those without a mark. -/
structure Action (P : X → Prop) (L : Prop) where
  /-- The chosen motion. -/
  e : Equiv.Perm X
  /-- Order preservation. -/
  order : PreservesOrder e
  /-- The motion is an involution. -/
  twice : ∀ x, e (e x) = x
  /-- The marked set is invariant. -/
  keep : ∀ x, P (e x) ↔ P x
  /-- Each marked point moves. -/
  move : ∀ x, P x → e x ≠ x
  /-- Only marked points move in the controlled case. -/
  support : L → ∀ x, ¬ P x → e x = x
  /-- Each symmetry preserves the orbits of the chosen motion. -/
  orbit : L → ∀ f : Equiv.Perm X, PreservesOrder f → ∀ x, f x = x ∨ f x = e x

namespace Action

variable {P : X → Prop} {L : Prop} (a : Action P L)

include a

theorem commute (l : L) : OrderAutomorphismsCommute X := by
  intro f g hf hg x
  have swap (u : Equiv.Perm X) (hu : PreservesOrder u) : u (a.e x) = a.e (u x) := by
    rcases a.orbit l u hu x with h | h <;> rw [h]
    · exact (a.orbit l u hu (a.e x)).elim id fun k ↦
        (k.trans (a.twice x)).trans (u.injective ((k.trans (a.twice x)).trans h.symm)).symm
    rcases a.orbit l u hu (a.e x) with k | k
    · exact k.trans (congrArg _ (u.injective (h.trans k.symm)))
    exact k
  rcases a.orbit l f hf x with h | h <;> rcases a.orbit l g hg x with k | k
  · rw [k, h, k]
  · rw [k, h, k, swap f hf, h]
  · rw [k, h, swap g hg, k]
  · rw [k, h, swap f hf, swap g hg, h, k]

theorem controlled [TopologicalSpace X] [Topology.IsUpperSet X] (l : L) :
    MarkedFibres.Controlled P := by
  constructor
  · intro e d _ _
    exact (abelianHomeomorphismGroup_iff.mpr (a.commute l)).out e d
  exact fun e _ x hx ↦ (a.orbit l _ (preservesOrder_toEquiv e) x).elim id fun h ↦
    h.trans (a.support l x hx)

end Action

/-- The coordinates needed from a finite quotient, without prescribing
the group of the quotient. -/
structure Body (X : Type) [TopologicalSpace X] (r : Slices.Row 32) (p s : Bool) : Prop where
  /-- Only the action coordinates of the quotient are free. -/
  row : ∃ g a f, ∀ i, (coordinate i).holds X ↔ decoratedRow r g a s f i = true
  /-- Pointed contractions. -/
  pointed : Contracts X ↔ p = true

variable (d : ComparableRetraction Y X) [Finite Y]

include d in
private theorem lift_min (x : X) (hx : IsMin x) :
    ∃ y : Y, IsMin y ∧ y ≤ d.i x ∧ d.r y = x := by
  obtain ⟨y, hy, hm⟩ := Finite.exists_le_maximal (α := Yᵒᵈ)
    (p := fun _ ↦ True) (a := OrderDual.toDual (d.i x)) trivial
  have h : d.r (OrderDual.ofDual y) ≤ x := (d.mr hy).trans_eq (d.fix _)
  exact ⟨_, fun _ k ↦ hm.2 trivial k, hy, le_antisymm h (hx h)⟩

variable [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
  [TopologicalSpace Y] [Topology.IsUpperSet Y]
  {r : Slices.Row 32} {p s t : Bool}

include d in
private theorem normal (h : NormalSpace Y) : NormalSpace X := by
  rw [normalSpace_iff_unique_minimum_below] at h ⊢
  intro x a b ha hb hax hbx
  obtain ⟨y, hy, l, rfl'⟩ := lift_min d a ha
  obtain ⟨z, hz, k, rfl''⟩ := lift_min d b hb
  have he := h (d.i x) y z hy hz (l.trans (d.mi hax)) (k.trans (d.mi hbx))
  exact rfl'.symm.trans ((congrArg d.r he).trans rfl'')

include d in
private theorem extremal (h : ExtremallyDisconnected Y) : ExtremallyDisconnected X := by
  rw [extremallyDisconnected_iff_unique_maximum_above] at h ⊢
  intro x a b ha hb hax hbx
  obtain ⟨y, hy, my⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := d.i a) trivial
  obtain ⟨z, hz, mz⟩ := Finite.exists_le_maximal (p := fun _ : Y ↦ True) (a := d.i b) trivial
  have he := h (d.i x) y z (fun _ l ↦ my.2 trivial l) (fun _ l ↦ mz.2 trivial l)
    ((d.mi hax).trans hy) ((d.mi hbx).trans hz)
  exact (ha.eq_of_le ((d.fix _).symm.trans_le (d.mr hy))).trans
    ((congrArg d.r he).trans (hb.eq_of_le ((d.fix _).symm.trans_le (d.mr hz))).symm)

include d in
/-- The covering dimension of the retract is bounded by that of the ambient order. -/
theorem dimension (h : DimAtMostOneSpace Y) : DimAtMostOneSpace X := by
  rw [FinitePoset.dimAtMostOneSpace_iff] at h ⊢
  intro x
  have hs : minimalBelow x ⊆ d.r '' minimalBelow (d.i x) := by
    intro z hz
    obtain ⟨y, hy, l, he⟩ := lift_min d z hz.1
    exact ⟨y, ⟨hy, l.trans (d.mi hz.2)⟩, he⟩
  exact (ncard_le_ncard hs).trans ((ncard_image_le).trans (h _))

namespace Body

omit [PartialOrder X] [Topology.IsUpperSet X] [Finite X] in
section

theorem of_form (h : Form X r p s) : Body X r p s :=
  ⟨⟨_, _, _, h.row⟩, h.pointed⟩

theorem not_normal (h : Body X r p s) : ¬ NormalSpace X := by
  obtain ⟨_, _, _, e⟩ := h.row
  exact fun k ↦ Bool.false_ne_true ((e 8).mp k)

theorem not_extremal (h : Body X r p s) : ¬ ExtremallyDisconnected X := by
  obtain ⟨_, _, _, e⟩ := h.row
  exact fun k ↦ Bool.false_ne_true ((e 11).mp k)

theorem connected (h : Body X r p s) : PreconnectedSpace X ↔ r 13 = true := by
  obtain ⟨_, _, _, e⟩ := h.row
  exact e 13

theorem semi (h : Body X r p s) : SemiregularSpace X ↔ s = true := by
  obtain ⟨_, _, _, e⟩ := h.row
  exact e 10

theorem dim (h : Body X r p s) : DimAtMostOneSpace X ↔ r 12 = true := by
  obtain ⟨_, _, _, e⟩ := h.row
  exact e 12

end

theorem extend (h : Body X r p s) (d : ComparableRetraction Y X)
    (hd : DimAtMostOneSpace X → DimAtMostOneSpace Y) (hs : SemiregularSpace Y ↔ t = true)
    (hp : Contracts Y ↔ Contracts X) : Body Y r p t := by
  classical
  obtain ⟨_, _, _, e⟩ := h.row
  have he := d.row e (fun k ↦ h.not_normal (normal d k))
    (fun k ↦ h.not_extremal (extremal d k)) ((Iff.intro (dimension d) hd).trans (e 12))
    decide_eq_true_iff.symm decide_eq_true_iff.symm hs decide_eq_true_iff.symm
  rw [decorate_twice] at he
  exact ⟨⟨_, _, _, he⟩, hp.trans h.pointed⟩

theorem decorate (h : Body X r p s) {S : Set X}
    (hs : SemiregularSpace (Decoration X S) ↔ t = true) : Body (Decoration X S) r p t :=
  h.extend (collapse S) Decoration.dimAtMostOneSpace_iff.mpr hs (Contracts.decoration S)

end Body

end TopologyByExample.FinitePoset.Extended.Moving
