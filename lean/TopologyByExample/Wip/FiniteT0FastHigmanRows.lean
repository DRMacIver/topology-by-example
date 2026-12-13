/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0Concrete
public import TopologyByExample.Wip.FiniteT0FastHigmanSphere
public import TopologyByExample.Wip.FiniteT0FastTwins
public import TopologyByExample.Slices.FiniteT0.UpperBoundHomotopy
public import TopologyByExample.Slices.FiniteT0.DimensionRules
public import TopologyByExample.Slices.FiniteT0.VanKampenCover

/-!
# Disconnected witnesses from a homology sphere

Doubling fixes both fixed-point coordinates independently of the component.
Adding twin maxima then makes the space semiregular with a nonabelian
automorphism group, since the two copies can be exchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Model

open Set

/-- Enumerate the two strips along a subset, omitting their intersection in the second. -/
@[expose] def strips (p : Model) (s : Set p.carrier) (d : DecidablePred (· ∈ s)) : Model :=
  letI := d
  let inside := p.points.filter fun x ↦ decide (x ∈ s)
  let outside := p.points.filter fun x ↦ decide (x ∉ s)
  let xs := inside ×ˢ p.points ++ outside ×ˢ inside
  let t := s ×ˢ univ ∪ univ ×ˢ s
  have good : ∀ z, z ∈ xs ↔ z ∈ t := by
    rintro ⟨x, y⟩
    simp [xs, t, inside, outside, p.complete]
    tauto
  have nodup : xs.Nodup := by
    have hi : inside.Nodup := p.nodup.filter _
    have ho : outside.Nodup := p.nodup.filter _
    refine List.nodup_append.mpr ⟨hi.product p.nodup, ho.product hi, ?_⟩
    rintro u hu v hv rfl
    have hin := (List.mem_filter.mp (List.mem_product.mp hu).1).2
    have hout := (List.mem_filter.mp (List.mem_product.mp hv).1).2
    exact of_decide_eq_true hout (of_decide_eq_true hin)
  { carrier := t
    width := p.width * p.width
    label := (Function.Embedding.subtype _).trans ((p.label.prodMap p.label).trans
      finProdFinEquiv.toEmbedding)
    points := xs.attachWith (· ∈ t) (fun z ↦ (good z).mp)
    nodup := List.nodup_attachWith.mpr nodup
    complete := fun z ↦ (List.mem_attachWith _ _).mpr ((good _).mpr z.property)
    compareLE := fun z w ↦
      decidable_of_iff (z.val.1 ≤ w.val.1 ∧ z.val.2 ≤ w.val.2) Iff.rfl }

end TopologyByExample.FinitePoset.Model


namespace TopologyByExample.FinitePoset.HigmanAspherical

open FastSum UpperBound

/-- Pairs in the Higman square with one coordinate on the six-point seam. -/
@[expose] def crossModel : Model :=
  Model.strips (.ofCode hopCode) (Set.range seam) fun (x : hopCode.Space) ↦ by
    exact inferInstanceAs (Decidable (∃ y : circle6Code.Space, seam y = x))

private theorem assemble (r : Slices.Row 32) (hr : ∀ i, (coordinate i).holds cross ↔ r i = true)
    (h0 : r 0 = false) (h8 : r 8 = false) (h11 : r 11 = false)
    (h12 : r 12 = false) (h21 : r 21 = false) (h23 : r 23 = true)
    (h24 : r 24 = false) (h25 : r 25 = false) (h26 : r 26 = true)
    (h29 : r 29 = true) (h30 : r 30 = true) (h31 : r 31 = true) :
    (crossModel.sum crossModel).twins.Realises 3833594880 := by
  have hd := Twins.twin_agrees (double_agrees hr h0) h8 h11
  have eq : Twins.twinRow (doubleRow r) = wordRow32 3833594880 := by
    funext i
    fin_cases i <;> first | rfl | assumption
  unfold Model.Realises
  rw [← eq]
  exact hd

theorem double_twins_agrees : (crossModel.sum crossModel).twins.Realises 3833594880 := by
  classical
  have := cross_connected
  have ab : ¬ AbelianFundamentalGroupSpace cross :=
    fun h ↦ Bool.false_ne_true (cross_values.abelianFundamentalGroup.mp h)
  have := cross_values.trivialFirstHomology.mpr rfl
  have dim : ¬ DimAtMostOneSpace cross := fun _ ↦
    ab (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
      doubleOverlapCoverFreeFundamentalGroup)
  have hs : ¬ AdmitsHSpaceStructure cross := fun _ ↦
    ab CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
  have hn : ¬ NormalSpace cross := fun _ ↦
    not_eulerCharacteristicZeroSpace_of_normalSpace cross_euler
  have he : ¬ ExtremallyDisconnected cross := fun _ ↦
    not_eulerCharacteristicZeroSpace_of_extremallyDisconnected cross_euler
  have hd : ¬ DiscreteTopology cross := fun _ ↦ hn inferInstance
  let r : Slices.Row 32 := fun i ↦ decide ((coordinate i).holds cross)
  have h (i : Fin 32) : (coordinate i).holds cross ↔ r i = true := decide_eq_true_iff.symm
  have no (i : Fin 32) (hp : ¬ (coordinate i).holds cross) : r i = false :=
    Bool.eq_false_iff.mpr (hp ∘ (h i).mpr)
  exact assemble r h
    (no 0 hd) (no 8 hn) (no 11 he) (no 12 dim) (no 21 hs)
    ((h 23).mp cross_aspherical) (no 24 ab)
    (no 25 fun x ↦ Bool.false_ne_true (cross_values.finiteFundamentalGroup.mp x))
    ((h 26).mp (cross_values.torsionFreeFundamentalGroup.mpr rfl))
    ((h 29).mp (cross_values.torsionFreeHomology.mpr rfl))
    ((h 30).mp (cross_values.trivialFirstHomology.mpr rfl)) ((h 31).mp cross_euler)

/-- Two copies of the cross with twin leaves at every point. -/
@[expose] def doubleTwinsModel : Certified 3833594880 :=
  ⟨(crossModel.sum crossModel).twins, double_twins_agrees⟩

theorem double_twins : wordRow32 3833594880 ∈ realisedRows := doubleTwinsModel.mem

assert_standard_axioms double_twins

end TopologyByExample.FinitePoset.HigmanAspherical
