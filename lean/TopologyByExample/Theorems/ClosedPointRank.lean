/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankReduction
public import TopologyByExample.Theorems.CountableClosedPointSeparation
public import TopologyByExample.Theorems.CurveTestsPoints
import all TopologyByExample.Theorems.CurveTestsPoints
import all TopologyByExample.Theorems.QuotientDimensionOne
import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import TopologyByExample.Operators.KolmogorovQuotient
import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.HomologyPairs

/-!
# The graph of closed specialisation

When closed specialisations exist and satisfy the countable separation
condition, their graph in the product retains all convergent sequences.
It retracts onto the subspace of closed points by a last-instant homotopy.
The individual fibres are closed in the original topology, which is enough
for the local circle criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open ClosedPointRetraction CurveRank Theorems.DispersionSetOnlyMainClosures

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem test_of_t2 [T2Space X]
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) : Test X := by
  rcases hd with hd | hd
  · exact .inl ⟨⟨fun _ _ _ _ _ hf ↦ (isCompact_range hf).isClosed⟩, hd⟩
  exact .inr ⟨⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩, hd⟩

namespace CurveTests

private theorem dim_points [hd : DimAtMostOneSpace X] (r : X → Points X)
    (hr : ∀ x, x ⤳ (r x).val) : DimAtMostOneSpace (Points X) := by
  constructor
  intro m U hu hc
  choose V hv he using fun i ↦ isOpen_induced_iff.mp (hu i)
  have hcov : (⋃ i, V i) = univ := by
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc (r x)
    rw [← he] at hi
    exact ⟨i, (hr x).mem_open (hv i) hi⟩
  obtain ⟨W, hw, hs, hW, ho⟩ := hd.out m V hv hcov
  refine ⟨fun i ↦ Subtype.val ⁻¹' W i, fun i ↦ (hw i).preimage continuous_subtypeVal,
    fun i x hx ↦ ?_, iUnion_eq_univ_iff.mpr fun x ↦ iUnion_eq_univ_iff.mp hW x.val,
    fun x ↦ ho x.val⟩
  rw [← he]
  exact hs i hx

private theorem Separates.reduction_over {A : Type u} [TopologicalSpace A] (hs : Separates X)
    (hp : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X)
    (q : C(A, X)) (j : C(X, A)) (qj : ∀ x, q (j x) = x) (aj : ∀ a, a ⤳ j (q a)) :
    Reduction A := by
  choose p hc hp' using hp
  let r : X → Points X := fun x ↦ ⟨p x, hc x⟩
  have hr (x : X) : x ⤳ (r x).val := hp' x
  have fix (y : Points X) : r y.val = y := Subtype.ext ((hr y.val).mem_closed y.property rfl)
  have hsep {y z : Points X} (hne : y ≠ z) :=
    hs.pair y.property z.property (fun he ↦ hne (Subtype.ext he))
  have : T2Space (Points X) := by
    refine ⟨fun y z hyz ↦ ?_⟩
    obtain ⟨U, V, hu, hv, hy, hz, hdis⟩ := hsep hyz
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hu.preimage continuous_subtypeVal,
      hv.preimage continuous_subtypeVal, hy rfl, hz rfl, hdis.preimage Subtype.val⟩
  have test : Test (Points X) := by
    apply test_of_t2
    rcases hd with hd | hd
    · exact .inl (dim_points r hr)
    exact .inr (hasCountableDispersionSet_of_continuous_injective
      continuous_subtypeVal Subtype.val_injective hd)
  have fibre (y : Points X) : IsClosed (r ⁻¹' {y}) := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
    obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := hsep (show r x ≠ y from hx)
    refine ⟨U, fun z hz he ↦ disjoint_left.mp hd hz ((hr z).mem_open hv ?_),
      hu, (hr x).mem_open hu (ha rfl)⟩
    rw [show r z = y from he]
    exact hb rfl
  let Z := {z : A × Points X // r (q z.1) = z.2}
  let b : A ≃ Z :=
    ⟨fun a ↦ ⟨(a, r (q a)), rfl⟩, fun z ↦ z.val.1, fun _ ↦ rfl,
      fun z ↦ Subtype.ext (Prod.ext rfl z.property)⟩
  have hb : SeqContinuous b := by
    intro u x h
    have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
    have : SecondCountableTopology (OnePoint ℕ) :=
      secondCountableTopology_of_countable_of_locallyCompact_of_t2
    let f := OnePoint.continuousMapMkNat u x h
    let g := q.comp f
    have hr' : Continuous (r ∘ g) := (hs.continuous g.continuous (fun x _ ↦ ⟨p x, hc x, hr x⟩)
      (fun t ↦ ⟨hc (g t), hr (g t)⟩) (r := p ∘ g)).subtype_mk _
    have h' : Continuous (b ∘ f) := (f.continuous.prodMk hr').subtype_mk _
    exact (OnePoint.continuous_iff_from_nat _).mp h'
  have hb' : Continuous b.symm := continuous_fst.comp continuous_subtypeVal
  let s : SeqEquiv A Z := ⟨b, hb, hb'.seqContinuous⟩
  let proj : C(Z, Points X) := ⟨fun z ↦ z.val.2, continuous_snd.comp continuous_subtypeVal⟩
  let i : C(Points X, Z) := ⟨fun y ↦ ⟨(j y.val, y), (congrArg r (qj y.val)).trans (fix y)⟩,
    ((j.continuous.comp continuous_subtypeVal).prodMk continuous_id).subtype_mk _⟩
  have hj : (ContinuousMap.id Z).Homotopic (i.comp proj) := by
    apply SpecializationContractions.homotopic_of_specializes
    intro z
    apply (subtype_specializes_iff _ _).mpr
    refine specializes_prod.mpr ⟨?_, specializes_rfl⟩
    change z.val.1 ⤳ j z.val.2.val
    rw [← z.property]
    exact (aj _).trans ((hr _).map j.continuous)
  let e : ContinuousMap.HomotopyEquiv Z (Points X) :=
    ⟨proj, i, hj.symm, ContinuousMap.Homotopic.refl _⟩
  exact ⟨Z, Points X, inferInstance, inferInstance, s, e, test, hb',
    fun y ↦ (fibre y).preimage q.continuous⟩

/-- Countable separation suffices to compare the original space with
the subspace of all closed points. -/
theorem Separates.reduction (hs : Separates X)
    (hp : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ x ⤳ y)
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) : Reduction X :=
  hs.reduction_over hp hd (.id X) (.id X) (fun _ ↦ rfl) fun _ ↦ specializes_rfl

end CurveTests

open SeparationQuotient KolmogorovQuotient in
/-- Form the graph over the original space using closed points in its quotient. -/
theorem CountableClosedPointSeparation.reduction (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X)
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) : Reduction X := by
  refine CurveTests.Separates.reduction_over h (CompactPointClosures.quotient_iff.mpr hc).points ?_
    ⟨mk, continuous_mk⟩ ⟨mkSection, continuous_mkSection⟩ mk_mkSection
    (fun a ↦ (mk_eq_mk.mp (mk_mkSection (mk a)).symm).specializes)
  exact hd.elim (fun _ ↦ .inl KolmogorovQuotient.quotient_dim)
    fun _ ↦ .inr KolmogorovQuotient.hasCountableDispersionSet_of

/-- In preregular spaces use the Hausdorff quotient directly. -/
theorem CurveRank.r1_reduction [R1Space X]
    (hd : DimAtMostOneSpace X ∨ HasCountableDispersionSet X) : Reduction X := by
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  refine Test.of_equiv (test_of_t2 ?_) e
  exact hd.elim (fun _ ↦ .inl KolmogorovQuotient.quotient_dim)
    fun _ ↦ .inr KolmogorovQuotient.hasCountableDispersionSet_of

end TopologyByExample
