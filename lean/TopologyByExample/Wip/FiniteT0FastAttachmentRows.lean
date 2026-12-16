/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ConcreteCylinder
public import TopologyByExample.Wip.FiniteT0FastKleinAttachment
public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Slices.FiniteT0.DimensionRules
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point rows with finite nonzero first homology

The aspherical attachment has torsion-free fundamental group. Wedging
with a simply connected rationally acyclic space with torsion preserves
this group while destroying asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment

open FiniteT0 UpperBound CWComplexes FixedWedge PerfectWedge

open Pi1Cert.Examples HigmanAspherical

/-- The cylinder before marking, in target then source order. -/
@[expose] def concrete : FinitePoset.Model :=
  present (.ofCode kleinQuotientCode) (.ofCode hopCode) (.ofCode circle4Code)
    (axis true) FreeSeam.attachment

/-- Homotopy coordinates of the two attachments. -/
@[expose] def data (a : Bool) : HomotopyValues :=
  ⟨false, a, false, false, true, false, true, false, false⟩

theorem facts : (data true).Agrees Model ∧ ¬ DimAtMostOneSpace Model := by
  obtain ⟨hq, nh⟩ := homology
  have := hq.pathConnected
  have := t0Space_of_isUpperSet (α := Model)
  have := model_aspherical
  have ns : ¬ SimplyConnectedSpace Model := fun _ ↦ nh simplyConnected_trivialFirstHomology
  have nf : ¬ FiniteFundamentalGroupSpace Model :=
    fun _ ↦ ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  have na : ¬ AbelianFundamentalGroupSpace Model :=
    fun _ ↦ nf finiteFundamentalGroup_of_rationallyAcyclic_of_abelian
  have nt : ¬ TorsionFreeHomologySpace Model :=
    fun _ ↦ nh trivialFirstHomology_of_rationallyAcyclic_of_torsionFreeHomology
  refine ⟨?_, fun _ ↦ ns (dimAtMostOneSpace_rationallyAcyclic_simplyConnected
    doubleOverlapCoverFreeFundamentalGroup)⟩
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true model_aspherical rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun h ↦ nh ⟨h.vanish 1 le_rfl⟩) Bool.false_ne_true,
    iff_of_true hq rfl, iff_of_false nt Bool.false_ne_true, iff_of_false nh Bool.false_ne_true⟩

theorem pack (p : FinitePoset.Model) {n : ℕ} (w : Fence.Walk p.carrier n)
    {a : Bool} (h : (data a).Agrees p.carrier) (d : ¬ DimAtMostOneSpace p.carrier) :
    (fenced p w).Realises (if a then 345515200 else 337126592) := by
  unfold FinitePoset.Model.Realises
  let X := p.carrier
  have := t0Space_of_isUpperSet (α := X)
  have hq := h.rationallyAcyclic.mpr rfl
  have := hq.pathConnected
  have eq : FixedWedge.profile (data a) false true true true =
      wordRow32 (if a then 345515200 else 337126592) := by
    funext i
    cases a <;> fin_cases i <;> rfl
  rw [← eq]
  exact fenced_agrees p d (iff_of_true (fixedPointProperty_of_rationallyAcyclicSpace X) rfl)
    h rfl (iff_of_false rationallyAcyclic_not_eulerCharacteristicZero Bool.false_ne_true) w

/-- Visit every point of the double cylinder, using both peaks and valleys as labels. -/
@[expose] def cylinderWalk : Fence.Walk concrete.carrier 134 :=
  Fence.flexibleWalk concrete
    [40, 72, 113, 138, 139, 140, 162, 161, 142, 141, 160, 174, 154, 143, 158, 45, 114, 41,
      111, 42, 176, 122, 121, 120, 170, 123, 124, 125, 171, 175, 145, 146, 147, 172, 131, 144,
      129, 130, 151, 127, 128, 152, 30, 95, 26, 180, 133, 134, 168, 132, 155, 156, 136, 135,
      169, 137, 157, 39, 106, 35, 102, 34, 105, 70, 38, 149, 59, 27, 96, 63, 31, 153, 167, 33,
      173, 150, 126, 166, 24, 164, 19, 51, 177, 16, 83, 20, 87, 21, 88, 22, 89, 23, 148, 165,
      25, 94, 97, 28, 179, 13, 12, 15, 14, 0, 5, 1, 11, 7, 2, 178, 29, 148, 159, 43, 75, 116,
      47, 119, 46, 154, 44, 154, 32, 103, 36, 107, 37, 176, 17, 81, 18, 180, 6, 3]
    [40, 40, 40, 73, 74, 112, 115, 118, 77, 117, 110, 76, 78, 79, 45, 45, 41, 41, 42, 42, 82,
      50, 49, 48, 52, 53, 54, 55, 163, 80, 84, 85, 86, 99, 62, 60, 61, 98, 91, 58, 92, 30, 30,
      26, 26, 101, 66, 67, 64, 100, 104, 108, 69, 68, 71, 109, 39, 39, 35, 35, 34, 34, 38, 38,
      38, 27, 27, 27, 31, 31, 31, 65, 33, 33, 93, 90, 56, 24, 24, 19, 19, 19, 16, 16, 20, 20,
      21, 21, 22, 22, 23, 23, 57, 25, 25, 29, 28, 28, 8, 9, 4, 10, 0, 0, 1, 1, 3, 2, 2, 29,
      29, 20, 43, 43, 43, 47, 47, 46, 46, 44, 44, 32, 32, 36, 36, 37, 37, 17, 17, 18, 18, 2,
      3, 3]
    [103, 105, 108, 133, 100, 104, 132, 107, 98, 99, 101, 106, 100, 99, 102, 101, 83, 128,
      130, 80, 85, 87, 89, 91, 78, 94, 44, 67, 97, 110, 42, 70, 122, 73, 61, 59, 124, 126, 64,
      57, 0, 17, 19, 113, 120, 15, 118, 116, 23, 22, 21, 81, 24, 25, 26, 27, 76, 92, 39, 66,
      35, 36, 34, 69, 48, 71, 46, 47, 53, 52, 63, 54, 1, 3, 4, 114, 11, 8, 12, 13, 29, 129,
      20, 84, 30, 31, 32, 86, 88, 90, 75, 38, 40, 74, 95, 43, 68, 96, 37, 33, 49, 45, 60, 123,
      50, 62, 58, 125, 51, 55, 10, 18, 5, 2, 16, 6, 115, 9, 7, 117, 23, 22, 21, 25, 26, 27,
      76, 39, 40, 36, 37, 34, 49, 46, 47, 53, 52, 55, 3, 4, 5, 9, 8, 13, 35, 30, 31, 32, 92,
      65, 75, 38, 41, 71, 12, 50, 51, 56, 14, 112, 10, 7, 6, 28, 79, 93, 77, 72, 48, 54, 24,
      28, 33, 74, 11, 29, 20, 82, 109, 98, 45]
    [103, 105, 108, 133, 103, 103, 108, 107, 103, 105, 103, 105, 100, 99, 102, 101, 83, 128,
      130, 80, 85, 87, 89, 91, 78, 94, 44, 67, 97, 110, 42, 70, 122, 73, 61, 59, 124, 126, 64,
      57, 0, 17, 19, 113, 120, 15, 118, 116, 83, 128, 130, 80, 85, 87, 89, 91, 78, 94, 44, 66,
      97, 110, 42, 69, 122, 73, 61, 59, 124, 126, 63, 57, 0, 17, 19, 113, 120, 15, 118, 116,
      83, 128, 80, 83, 87, 89, 80, 85, 87, 89, 78, 44, 44, 78, 94, 42, 67, 96, 42, 42, 73, 61,
      59, 122, 73, 61, 57, 124, 64, 57, 0, 17, 19, 0, 15, 19, 113, 15, 15, 116, 23, 22, 21,
      25, 26, 27, 76, 39, 40, 36, 37, 34, 49, 46, 47, 53, 52, 55, 0, 4, 5, 9, 8, 13, 35, 30,
      31, 32, 69, 63, 75, 38, 41, 57, 0, 50, 51, 56, 14, 0, 0, 7, 6, 87, 35, 69, 63, 57, 0,
      14, 0, 28, 33, 49, 0, 0, 0, 35, 69, 33, 0]
    (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

/-- Add a path to the cylinder before completing its semiregularisation. -/
@[expose] def asphericalModel : Certified 345515200 :=
  ⟨fenced concrete cylinderWalk, pack concrete cylinderWalk (a := true) facts.1 facts.2⟩

theorem asphericalRow : wordRow32 345515200 ∈ realisedRows := asphericalModel.mem

/-- Attach a simply connected rationally acyclic order at a common maximum. -/
@[expose] def extended {c : Code} (h : c.RealisesWord32 1465398464) : FinitePoset.Model :=
  have : Nonempty concrete.carrier := homology.1.pathConnected.nonempty
  have : Nonempty (FinitePoset.Model.ofCode c).carrier :=
    (h.data.agrees.rationallyAcyclic.mpr rfl).pathConnected.nonempty
  joined concrete (.ofCode c) (firstMax concrete).val (firstMax (.ofCode c)).val

/-- Peak labels in the extended order. -/
@[expose] def peaks : List ℕ :=
    [181, 198, 194, 189, 192, 204, 200, 202, 187, 182, 193, 190, 201, 203, 195, 199, 12, 14,
      13, 15, 9, 3, 11, 1, 4, 0, 8, 2, 10, 177, 130, 129, 150, 126, 127, 128, 152, 151, 26,
      91, 94, 25, 148, 131, 179, 144, 164, 122, 147, 146, 121, 120, 145, 123, 124, 125, 165,
      159, 170, 140, 139, 138, 160, 161, 142, 141, 171, 143, 162, 175, 20, 178, 29, 98, 30,
      172, 16, 83, 176, 132, 133, 134, 168, 154, 174, 169, 166, 24, 93, 28, 167, 137, 157,
      156, 155, 135, 136, 180, 173, 36, 103, 32, 100, 33, 101, 34, 102, 35, 106, 39, 109, 38,
      108, 37, 153, 31, 96, 59, 27, 176, 17, 84, 21, 88, 163, 44, 117, 113, 40, 110, 41, 111,
      42, 115, 46, 115, 112, 43, 116, 47, 158, 45, 176, 22, 89, 23, 86, 19, 82, 50, 18]

/-- Valley labels in the extended order. -/
@[expose] def valleys : List ℕ :=
    [181, 184, 185, 183, 188, 196, 191, 186, 182, 182, 185, 185, 197, 191, 191, 181, 6, 5, 7,
      3, 3, 3, 1, 1, 0, 0, 2, 2, 0, 62, 61, 97, 90, 57, 58, 92, 95, 26, 26, 25, 25, 25, 63,
      99, 60, 56, 51, 82, 85, 81, 49, 80, 87, 53, 54, 55, 52, 48, 75, 74, 73, 110, 114, 118,
      77, 76, 79, 119, 116, 20, 20, 29, 29, 30, 30, 16, 16, 20, 64, 65, 66, 67, 78, 72, 158,
      68, 24, 24, 28, 28, 71, 109, 105, 104, 107, 69, 70, 149, 36, 36, 32, 32, 33, 33, 34, 34,
      35, 35, 39, 39, 38, 38, 37, 37, 31, 31, 27, 27, 27, 17, 17, 21, 21, 21, 44, 44, 44, 40,
      40, 41, 41, 42, 42, 46, 46, 42, 43, 43, 47, 47, 45, 45, 22, 22, 23, 23, 19, 19, 18, 18,
      18]

/-- A path index with each specified label. -/
@[expose] def visits : List ℕ :=
    [25, 23, 27, 21, 24, 17, 16, 18, 26, 20, 28, 22, 16, 18, 17, 19, 76, 120, 150, 147, 70,
      122, 143, 145, 87, 41, 38, 118, 89, 72, 74, 115, 101, 103, 105, 107, 99, 113, 111, 109,
      128, 130, 132, 137, 125, 141, 134, 139, 57, 50, 149, 46, 56, 53, 54, 55, 45, 33, 34,
      117, 44, 30, 29, 42, 78, 79, 80, 81, 85, 95, 96, 90, 83, 60, 59, 58, 65, 64, 82, 66, 51,
      49, 148, 77, 121, 48, 146, 52, 123, 144, 32, 39, 35, 88, 40, 36, 116, 31, 73, 43, 102,
      104, 106, 100, 93, 92, 108, 94, 112, 110, 129, 131, 136, 127, 62, 133, 138, 126, 63, 67,
      51, 50, 47, 53, 54, 55, 33, 34, 35, 31, 30, 43, 79, 80, 81, 95, 96, 91, 61, 60, 59, 65,
      64, 67, 45, 52, 49, 48, 42, 97, 32, 37, 36, 114, 83, 94, 93, 92, 140, 57, 62, 63, 68,
      124, 46, 56, 86, 90, 82, 85, 58, 66, 75, 98, 84, 69, 78, 29, 71, 44, 97, 0, 9, 3, 1, 2,
      7, 8, 4, 3, 11, 6, 4, 10, 2, 14, 5, 12, 1, 15, 6, 12, 7, 13, 5]

/-- A peak index below each specified label. -/
@[expose] def lower : List ℕ :=
    [25, 23, 27, 21, 23, 23, 21, 21, 25, 20, 25, 21, 0, 18, 17, 19, 76, 120, 150, 147, 70,
      122, 143, 145, 87, 41, 38, 118, 89, 72, 74, 115, 101, 103, 105, 107, 99, 113, 111, 109,
      128, 130, 132, 137, 125, 141, 134, 139, 76, 120, 149, 147, 70, 122, 143, 145, 87, 41,
      38, 117, 89, 72, 74, 115, 101, 103, 105, 107, 99, 113, 111, 109, 128, 130, 132, 137,
      125, 141, 134, 139, 76, 120, 147, 70, 120, 143, 145, 70, 122, 143, 41, 38, 38, 87, 40,
      38, 115, 72, 72, 74, 101, 103, 105, 99, 103, 105, 107, 99, 111, 109, 128, 130, 132, 125,
      130, 132, 137, 125, 134, 134, 51, 50, 47, 53, 54, 55, 33, 34, 35, 31, 30, 43, 79, 80,
      81, 95, 96, 91, 61, 60, 59, 65, 64, 67, 45, 52, 49, 48, 41, 87, 32, 37, 36, 89, 83, 94,
      93, 92, 99, 57, 62, 63, 68, 120, 45, 41, 86, 89, 82, 85, 57, 66, 31, 79, 61, 51, 30, 25,
      27, 25, 25, 0, 9, 0, 0, 0, 9, 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- Check the proposed path against the actual right summand. -/
@[expose] def Valid {c : Code} (h : c.RealisesWord32 1465398464)
    (hp : 0 < (extended h).size) : Prop :=
  let p := extended h
  let idx := Fence.index p hp
  (∀ i : Fin 151, p.point (idx valleys i) ≤ p.point (idx peaks i) ∧
    (i.val + 1 < 151 → p.point (idx valleys i) ≤ p.point (idx peaks (i.val + 1)))) ∧
  ∀ j : Fin p.size,
    (idx peaks (visits[j.val]?.getD 0 % 151) = j ∨
      idx valleys (visits[j.val]?.getD 0 % 151) = j) ∧
    p.point (idx peaks (lower[j.val]?.getD 0 % 151)) ≤ p.point j

instance {c : Code} {h : c.RealisesWord32 1465398464} {hp} :
    Decidable (Valid h hp) := by unfold Valid; infer_instance

/-- Join the cylinder and specified order before adding the path. -/
@[expose] def wedgeModel {c : Code} (h : c.RealisesWord32 1465398464)
    (hp : 0 < (extended h).size) (check : Valid h hp) : Certified 337126592 := by
  have : Nonempty concrete.carrier := homology.1.pathConnected.nonempty
  have : Nonempty (FinitePoset.Model.ofCode c).carrier :=
    (h.data.agrees.rationallyAcyclic.mpr rfl).pathConnected.nonempty
  let w : Fence.Walk (extended h).carrier 151 :=
    Fence.flexibleWalk (extended h) peaks valleys visits lower hp (by decide) check.1 check.2
  refine ⟨fenced (extended h) w, ?_⟩
  have := homology.1.pathConnected
  have := (h.data.agrees.rationallyAcyclic.mpr rfl).pathConnected
  let x : Model := (firstMax concrete).val
  let y : c.Space := (firstMax (.ofCode c)).val
  have hx : IsMax x := (firstMax concrete).property
  have hy : IsMax y := (firstMax (.ofCode c)).property
  obtain ⟨ht, wide, U, V, p, hw, ⟨f⟩, ⟨g⟩⟩ := axes_data hx hy facts.2
  exact pack (extended h) w (a := false)
    (FixedWedge.agrees hw f g facts.1 h.data.agrees rfl rfl rfl rfl (Or.inl rfl)) wide

theorem wedgeRow {c : Code} (h : c.RealisesWord32 1465398464)
    (hp : 0 < (extended h).size) (check : Valid h hp) :
    wordRow32 337126592 ∈ realisedRows := (wedgeModel h hp check).mem

assert_standard_axioms asphericalRow
assert_standard_axioms wedgeRow

end TopologyByExample.FinitePoset.DoubleCylinder.KleinAttachment
