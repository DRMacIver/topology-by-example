/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThetaTwins
public import TopologyByExample.Spaces.IcosahedralSphereGadgets

/-!
# Four modifications of a complex with two exchanged vertices

A free order involution induces a free homeomorphism of the order complex exchanging
two vertices. The stabilizer of either vertex has finitely many orbits. These facts
survive multiplication by another finite order complex.

Pass to a prism, which has no cut points. One arc or one oscillating cylinder marks an
attachment point. With two oscillating cylinders we can exchange them by moving the
base and reflecting the prism. The bare prism and the prism with an arc have finitely
many orbits. All four spaces fail the fixed-point property.

The proofs adapt the involution in CWHigmanDoubleSymmetry and the prism and attachment
arguments in ThetaTwins and KleinTheta.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.CWFreeMods

open CWComplexes CWManifolds Wild GraphStick CWGadgetVariants SphereGadgets
  IcosahedralSpheres CWProducts

/-- A vertex whose stabilizer has finitely many orbits. -/
def Marked (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (c : CWComplex (univ : Set X)) (i : c.cell 0), FiniteStabilizerOrbits (c.map 0 i 0)

/-- Two vertices exchanged by a free homeomorphism. We require that the stabilizer
of the first has finitely many orbits. -/
def Pair (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (c : CWComplex (univ : Set X)) (i j : c.cell 0) (e : X ≃ₜ X),
    e (c.map 0 i 0) = c.map 0 j 0 ∧ e (c.map 0 j 0) = c.map 0 i 0 ∧
    (∀ z, e z ≠ z) ∧ FiniteStabilizerOrbits (c.map 0 i 0)

section Order

open McCord.Realization

/-- A single vertex of an order complex has the required stabilizer. -/
theorem markedOrder (α : Type) [PartialOrder α] [Fintype α]
    [Nonempty (McCord.Realization α)] : Marked (McCord.Realization α) :=
  ⟨cwComplex, Vertex.cell α, finiteStabilizerOrbits_of_card_support (Vertex.vertex_card α)⟩

variable {α : Type} [PartialOrder α] [Fintype α]

private theorem isVertex (z : McCord.Realization α) (h : (cwSupport z).card = 1) :
    ∃ i : Cell α 0, cellMap i 0 = z := by
  obtain ⟨v, -, hv⟩ := mem_image_cellOf z
  have aux {n : ℕ} (hn : n = 0) (i : Cell α n) (w : Fin n → ℝ) (hw : cellMap i w = z) :
      ∃ j : Cell α 0, cellMap j 0 = z := by
    subst n
    exact ⟨i, (congrArg (cellMap i) (Subsingleton.elim 0 w)).trans hw⟩
  exact aux (by rw [h]) (cellOf z) v hv

/-- Relabelling by a free order involution exchanges the marked vertex with a second
vertex. No invariant chain exists, so the homeomorphism has no fixed point. -/
theorem ofOrder [Nonempty (McCord.Realization α)] (s : α → α)
    (hs : ∀ x, s (s x) = x) (ho : ∀ x y, s x ≤ s y ↔ x ≤ y) (hf : ∀ x, s x ≠ x) :
    Pair (McCord.Realization α) := by
  let p : α ≃ α := ⟨s, s, hs, hs⟩
  let e := McCord.Realization.congr p fun x y ↦ or_congr (ho x y) (ho y x)
  have weight (z : McCord.Realization α) (a : α) : (e z).val a = z.val (s a) := rfl
  let z := Vertex.vertex α
  have hcard : (cwSupport (e z)).card = 1 := by
    have h : cwSupport (e z) = (cwSupport z).map p.toEmbedding := by
      ext a
      simp only [Finset.mem_map, mem_cwSupport, weight]
      refine ⟨fun ha ↦ ⟨s a, ha, hs a⟩, ?_⟩
      rintro ⟨b, hb, rfl⟩
      change 0 < z.val (s (s b))
      rwa [hs]
    rw [h, Finset.card_map]
    exact Vertex.vertex_card α
  obtain ⟨j, hj⟩ := isVertex _ hcard
  refine ⟨cwComplex, Vertex.cell α, j, e, hj.symm, ?_, ?_,
    finiteStabilizerOrbits_of_card_support (Vertex.vertex_card α)⟩
  · change e (cellMap j 0) = z
    rw [hj]
    apply Subtype.ext
    funext a
    rw [weight, weight, hs]
  · intro w he
    obtain ⟨a, ha⟩ := exists_pos_weight w
    have hb : 0 < w.val (s a) := by rw [← weight, he]; exact ha
    apply hf a
    rcases w.property.2.2 ha hb with h | h
    · exact le_antisymm (by simpa only [hs] using (ho _ _).mpr h) h
    · exact le_antisymm h (by simpa only [hs] using (ho _ _).mpr h)

end Order

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Keep the second coordinate fixed and take the product vertex in each fibre. -/
theorem Pair.prod [hX : CWComplexSpace X] [hY : CWComplexSpace Y] [CompactSpace X]
    (p : Pair X) (q : Marked Y) : Pair (X × Y) := by
  have := hX.t2
  have := hY.t2
  obtain ⟨c, i, j, e, hi, hj, he, hs⟩ := p
  obtain ⟨d, k, hk⟩ := q
  obtain ⟨a, ha⟩ := prod_cwComplex_marked c d
  obtain ⟨u, hu⟩ := ha i k
  obtain ⟨v, hv⟩ := ha j k
  refine ⟨a, u, v, e.prodCongr (Homeomorph.refl Y), ?_, ?_, ?_, ?_⟩
  · rw [hu, hv]; exact Prod.ext hi rfl
  · rw [hu, hv]; exact Prod.ext hj rfl
  · exact fun z hz ↦ he z.1 (congrArg Prod.fst hz)
  · rw [hu]; exact hs.prod hk

/-- A modification with specified symmetry properties and the original homotopy type. -/
structure Modification (Y : Type) [TopologicalSpace Y] (o a : Bool) where
  /-- The modified space. -/
  X : Type
  /-- The topology after gluing. -/
  [top : TopologicalSpace X]
  cw : CWComplexSpace X
  compact : CompactSpace X
  connected : PreconnectedSpace X
  /-- Collapse the attachments and the prism. -/
  equiv : ContinuousMap.HomotopyEquiv X Y
  notHomogeneous : ¬HomogeneousSpace X
  fixed : ¬FixedPointProperty X
  orbits : FinitelyManyOrbitsSpace X ↔ o
  hfpp : HomeomorphismFixedPointProperty X ↔ a

attribute [local instance] unitInterval_cwComplexSpace unitInterval_dimAtMostOne
  PolishSpaces.unitInterval_contractible

variable [hX : CWComplexSpace X] [CompactSpace X] [PathConnectedSpace X] [Nontrivial X]

/-- The two vertices give all four orbit and homeomorphism fixed-point choices. -/
def modify (p : Pair X) (o a : Bool) : Modification X o a := by
  have := hX.t2
  have : CWComplexSpace (X × I) := prod_cwComplex_of_locallyCompact_left
  let c := p.choose
  let i := p.choose_spec.choose
  let j := p.choose_spec.choose_spec.choose
  let e := p.choose_spec.choose_spec.choose_spec.choose
  have h := p.choose_spec.choose_spec.choose_spec.choose_spec
  have hi : e (c.map 0 i 0) = c.map 0 j 0 := h.1
  have hj : e (c.map 0 j 0) = c.map 0 i 0 := h.2.1
  have he : ∀ z, e z ≠ z := h.2.2.1
  have hs : FiniteStabilizerOrbits (c.map 0 i 0) := h.2.2.2
  let u := (c.map 0 i 0, (0 : I))
  let v := (c.map 0 j 0, (1 : I))
  have uncut (z : X × I) : IsPreconnected ({z}ᶜ : Set (X × I)) :=
    prod_compl_singleton_isPreconnected z.1 z.2
  have hf : ¬FixedPointProperty (X × I) :=
    fun _ ↦ cylinder_not_hfpp e he HomeoGroups.fixedPointProperty_hfpp
  let r : ContinuousMap.HomotopyEquiv (X × I) X := prodHomotopyEquivOfContractibleRight
  cases o <;> cases a
  · have hcw : CWComplexSpace (Twins u v) := by
      obtain ⟨d, k, l, hk, hl⟩ := Prism.markedPair c i j
      have h := twins_cw d k l
      rw [hk, hl] at h
      exact h
    have : CompactSpace (Attach u) := attach_compact
    have : PreconnectedSpace (Attach u) := attach_connected
    have : T2Space (Attach u) :=
      (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).mpr
        ⟨inferInstance, inferInstance⟩
    have hh : ¬HomeomorphismFixedPointProperty (Twins u v) :=
      twins_noHfpp (e.prodCongr unitInterval.symmHomeomorph)
        (Prod.ext hi unitInterval.symm_zero) (Prod.ext hj unitInterval.symm_one)
        (fun z hz ↦ he z.1 (congrArg Prod.fst hz))
    have ho : ¬FinitelyManyOrbitsSpace (Twins u v) := twins_infinite uncut
    exact {
      X := Twins u v
      cw := hcw
      compact := attach_compact
      connected := attach_connected
      equiv := (attachEquiv _).trans ((attachEquiv _).trans r)
      notHomogeneous := fun _ ↦ ho HomeoGroups.homogeneous_finitelyManyOrbits
      fixed := fun _ ↦ hh HomeoGroups.fixedPointProperty_hfpp
      orbits := no ho
      hfpp := no hh }
  · exact {
      X := Attach (point (X × I))
      cw := attach_cw
      compact := attach_compact
      connected := attach_connected
      equiv := (attachEquiv _).trans r
      notHomogeneous := fun _ ↦ attach_infinite (x := point (X × I)) uncut
        HomeoGroups.homogeneous_finitelyManyOrbits
      fixed := fun h ↦ hf (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp h).1
      orbits := no (attach_infinite uncut)
      hfpp := yes (attach_hfpp uncut) }
  · have := unitInterval_finitelyManyOrbits
    have := hs.finitelyManyOrbits
    exact {
      X := X × I
      cw := inferInstance
      compact := inferInstance
      connected := inferInstance
      equiv := r
      notHomogeneous := cylinder_not_homogeneous
      fixed := hf
      orbits := yes HomeoGroups.prod_finitelyManyOrbits
      hfpp := no (cylinder_not_hfpp e he) }
  · have hcw : CWComplexSpace (CWStick (X × I) u) := by
      obtain ⟨d, k, _, hk, _⟩ := Prism.markedPair c i j
      have h := cwStick_cwComplexSpace_of_zeroCell d k
      rw [hk] at h
      exact h
    have hu : FiniteStabilizerOrbits u := hs.prod (finiteStabilizerOrbits_of_dimAtMostOne 0)
    exact {
      X := CWStick (X × I) u
      cw := hcw
      compact := cwStick_compactSpace
      connected := cwStick_connectedSpace.toPreconnectedSpace
      equiv := cwStickHomotopyEquiv.trans r
      notHomogeneous := cwStick_not_homogeneous_of_preconnected _
      fixed := fun h ↦ hf (PolishSpaces.wedgeAt_fixedPointProperty_iff.mp h).1
      orbits := yes hu.stick
      hfpp := yes (cwStick_hfpp uncut _) }

end TopologyByExample.CWFreeMods
