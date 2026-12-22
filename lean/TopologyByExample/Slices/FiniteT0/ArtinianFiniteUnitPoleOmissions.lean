/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleSums
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Leaving the second component unmarked

Make a finite suspension rigid by adding leaves before adjoining it
as a second component. This allows every fibre in the component to
be a doubleton without losing commutativity. No closed singleton
above this component is then available for a discrete kernel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Poles

open Set FastCap Moving FrameOrder Decoration

variable {X Y : Type} [PartialOrder X] [PartialOrder Y] {k : Kind}

private theorem follow [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X]
    [Nonempty X] [PreconnectedSpace X] (h : Signature X k)
    (d : DimAtMostOneSpace X) (s : Rigidify.Steps X Y) :
    Nonempty Y ∧ Finite Y ∧
      @PreconnectedSpace Y (Topology.upperSet _) ∧
      @Signature Y (Topology.upperSet _) k ∧ @DimAtMostOneSpace Y (Topology.upperSet _) := by
  induction s with
  | refl =>
    rw [← Topology.IsUpperSet.topology_eq_upperSetTopology (α := X)]
    exact ⟨inferInstance, inferInstance, inferInstance, h, d⟩
  | @add Z _ _ S ih =>
    let : TopologicalSpace Z := Topology.upperSet _
    let : Topology.IsUpperSet Z := ⟨rfl⟩
    obtain ⟨hn, _, hc, hs, hd⟩ := ih
    exact ⟨⟨of (Classical.choice hn)⟩, inferInstance,
      (collapse S).connected.mpr hc, hs.transfer (collapse S).equiv,
      Decoration.dimAtMostOneSpace_iff.mpr hd⟩

/-- A rigid connected summand of prescribed homotopy type, with no isolated
closed singleton. -/
theorem rigid (k : Kind) :
    ∃ (Y : Type) (_ : PartialOrder Y) (_ : TopologicalSpace Y) (_ : Topology.IsUpperSet Y)
      (_ : Finite Y) (_ : Nonempty Y) (_ : PreconnectedSpace Y),
      Signature Y k ∧ DimAtMostOneSpace Y ∧ OrderRigid Y ∧
      ∀ y : Y, IsMax y → ¬ IsMin y := by
  obtain ⟨A, _, _, _, h⟩ := available k
  have := Suspension.connectedSpace (V := A)
  obtain ⟨X, _, _, s, hx⟩ := Rigidify.exists_rigid (Suspension A)
  obtain ⟨hn, -, hc, hg, hd⟩ := follow h.toSignature Suspension.dimAtMostOneSpace s
  let : TopologicalSpace X := Topology.upperSet _
  let : Topology.IsUpperSet X := ⟨rfl⟩
  refine ⟨Single.Space X, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨of (Classical.choice hn)⟩, (collapse univ).connected.mpr hc,
    hg.transfer (collapse univ).equiv, Decoration.dimAtMostOneSpace_iff.mpr hd,
    Single.rigid.mpr hx, ?_⟩
  rintro (x | t) m l
  · exact not_top_le_of ⟨x, trivial⟩ x (m (of_le_top.mpr le_rfl))
  exact not_top_le_of t t.val (l (of_le_top.mpr le_rfl))

/-- The identity is an admissible action when nothing is marked. -/
def unmarked (h : OrderRigid X) : Action (fun _ : X ↦ False) True where
  e := Equiv.refl _
  order _ _ := Iff.rfl
  twice _ := rfl
  keep _ := Iff.rfl
  move _ := False.elim
  support _ _ _ := rfl
  orbit _ e he x := Or.inl (h e he x)

/-- A rigid summand with no marks makes the D-space test fail. -/
theorem omitSecond (k r : Kind) :
    Emits (k.target.sum r.target) false false false false true := by
  obtain ⟨Y, _, _, _, _, _, _, g, hd, hy, hs⟩ := rigid r
  obtain ⟨X, _, _, _, h, hm⟩ := prepare k (Nat.card Y)
  have := Suspension.connectedSpace (V := X)
  have hc := lt_of_lt_of_le hm (Nat.card_le_card_of_injective
    (Suspension.of : X → Suspension X) (fun _ _ ↦ Suspension.of.inj))
  let a := sumAction hc h.action (unmarked hy)
  have hk : ¬ (∀ y : Y, IsMin y → False) := by
    obtain ⟨y, -, my⟩ := Finite.exists_le_maximal (α := Yᵒᵈ) (p := fun _ ↦ True)
      (a := OrderDual.toDual (Classical.arbitrary Y)) trivial
    exact fun l ↦ l (OrderDual.ofDual y) (fun _ k ↦ my.2 trivial k)
  have hb := sumMarks (minima (X := X)) hs (fun _ ↦ False.elim) (iff_false_intro hk)
  have : T0Space (Suspension X ⊕ Y) := t0Space_of_isUpperSet
  obtain ⟨f, hf⟩ := (h.fits.sum g hd).body
  refine ⟨f, ?_⟩
  rw [show (false = true) = False from propext (iff_false_intro Bool.false_ne_true)]
  exact hf.model (relax a) hb (iff_false_intro (fun l ↦ not_preconnectedSpace_sum l.1))

/-- The disconnected recipe with no marked points in the rigid component. -/
theorem omittedWord (k r : Kind) {w : ℕ} {p : Bool}
    (h : Matches (k.target.sum r.target) w p) :
    Output w p false false false false true :=
  (omitSecond k r).output h

end TopologyByExample.FinitePoset.Extended.Poles
