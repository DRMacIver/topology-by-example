/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Earring
public import TopologyByExample.Spaces.ClosureComplementClosure
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.FiniteRealIntervalSums
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.CompactOrbitCounts

/-!
# Finitely many orbits in compact metric examples

Inversion identifies the punctured earring with countably many real lines.
The closure of the fourteen-set example decomposes into a convergent sequence,
one point and three compact intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint

namespace TopologyByExample.HomeoGroups

private theorem nat_homogeneous : HomogeneousSpace ℕ := by
  refine ⟨fun a b ↦ ⟨(Equiv.swap a b).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology (fun s _ ↦ isOpen_discrete _),?_⟩⟩
  exact Equiv.swap_apply_left a b

open Earring

private noncomputable def circles (p : ℕ × ℝ) : HawaiianEarring :=
  ⟨lineMap p.1 p.2,mem_iUnion.mpr ⟨p.1,lineMap_mem_circle _ _⟩⟩

private theorem inv_circles (p : ℕ × ℝ) :
    inversion (circles p).val = (((p.1 : ℝ) + 1) / 2,p.2) :=
  inversion_inversion (fun h ↦ by
    have he : ((p.1 : ℝ) + 1) / 2 = 0 := congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' he)

private theorem circles_range : range circles = {HawaiianEarring.origin}ᶜ := by
  ext x
  constructor
  · rintro ⟨p,rfl⟩ he
    have h := inv_circles p
    rw [he] at h
    have h0 : 0 = ((p.1 : ℝ) + 1) / 2 := by
      simpa [HawaiianEarring.origin,inversion] using congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne h0
  · intro hx
    obtain ⟨n,hn⟩ := mem_iUnion.mp x.property
    exact ⟨(n,(inversion x.val).2),Subtype.ext (eq_lineMap hn
      (fun h ↦ hx (Subtype.ext h))).symm⟩

private theorem circles_embedding : IsEmbedding circles := by
  let P : Set HawaiianEarring := {HawaiianEarring.origin}ᶜ
  let f : ℕ × ℝ → P := fun p ↦ ⟨circles p,circles_range.subset (mem_range_self p)⟩
  have hf : Continuous f := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    apply continuous_iff_continuousAt.mpr
    intro p
    have h : (((p.1 : ℝ) + 1) / 2,p.2) ≠ (0,0) := fun he ↦
      (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' (congrArg Prod.fst he)
    exact (continuousAt_inversion h).comp (f := fun z : ℕ × ℝ ↦ (((z.1 : ℝ) + 1) / 2,z.2))
      (((continuous_of_discreteTopology (f := fun n : ℕ ↦ ((n : ℝ) + 1) / 2)).comp
        continuous_fst).prodMk continuous_snd).continuousAt
  let g (x : P) := (2 * (inversion x.val.val).1 - 1,(inversion x.val.val).2)
  have hg : Continuous g := by
    have hc : Continuous fun x : P ↦ inversion x.val.val := by
      rw [continuous_iff_continuousAt]
      exact fun x ↦ (continuousAt_inversion
        (show x.val.val ≠ (0,0) from fun he ↦ x.property (Subtype.ext he))).comp
          (f := fun y : P ↦ y.val.val)
          (continuous_subtypeVal.comp continuous_subtypeVal).continuousAt
    unfold g
    fun_prop
  have he : g ∘ f = Prod.map (fun n : ℕ ↦ (n : ℝ)) (id : ℝ → ℝ) := by
    funext p
    change (2 * (inversion (circles p).val).1 - 1,(inversion (circles p).val).2) =
      ((p.1 : ℝ),p.2)
    rw [inv_circles]
    exact Prod.ext (by dsimp; ring) rfl
  have hi : IsEmbedding (g ∘ f) := by
    rw [he]
    exact Nat.isClosedEmbedding_coe_real.isEmbedding.prodMap IsEmbedding.id
  exact IsEmbedding.subtypeVal.comp (IsEmbedding.of_comp hf hg hi)

/-- Inversion straightens the earring away from the origin. -/
noncomputable def earringHomeomorph : OnePoint (ℕ × ℝ) ≃ₜ HawaiianEarring :=
  OnePoint.equivOfIsEmbeddingOfRangeEq _ circles circles_embedding circles_range

/-- The Hawaiian earring has finitely many homeomorphism orbits. -/
theorem earring_finitelyManyOrbits : FinitelyManyOrbitsSpace HawaiianEarring := by
  have : HomogeneousSpace (ℕ × ℝ) := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f,hf⟩ := nat_homogeneous.out x.1 y.1
    exact ⟨f.prodCongr (Homeomorph.addRight (y.2 - x.2)),Prod.ext hf (by
      change x.2 + (y.2 - x.2) = y.2
      ring)⟩
  have : FinitelyManyOrbitsSpace (ℕ × ℝ) := homogeneous_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff earringHomeomorph).mp OnePointActions.finiteOrbits

open ClosureComplementSubsets

/-- The closure of the fourteen-set example has finitely many orbits. -/
theorem closureFourteen_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosureSpace := by
  obtain ⟨e,_⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have := nat_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace FortSpaces.harmonicSet :=
    (Homeomorph.finitelyManyOrbitsSpace_iff e).mp OnePointActions.finiteOrbits
  have := unitInterval_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (unitInterval ⊕ unitInterval) := sum_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (Icc (2 : ℝ) 4 ∪ Icc 5 6 : Set ℝ) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (FiniteRealIntervalSums.twoClosed
      2 4 5 6 (by norm_num) (by norm_num) (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace (Icc (7 : ℝ) 8) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (iccHomeoI 7 8 (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace ({9 / 2} : Set ℝ) := subsingleton_finitelyManyOrbitsSpace
  have : FinitelyManyOrbitsSpace ({9 / 2} ∪ Icc 7 8 : Set ℝ) := by
    apply (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.cutHomeomorph
      {9 / 2} (Icc 7 8) 6 ?_ ?_)).mpr
    · exact sum_finitelyManyOrbits
    · norm_num
    · intro x hx
      exact (by norm_num : (6 : ℝ) < 7).trans_le hx.1
  have : FinitelyManyOrbitsSpace remainder := by
    let A : Set ℝ := {9 / 2} ∪ Icc 7 8
    let B : Set ℝ := Icc 2 4 ∪ Icc 5 6
    have hd : Disjoint A B := by
      rw [disjoint_left]
      rintro x (rfl|⟨hx,_⟩) (⟨ha,hb⟩|⟨ha,hb⟩) <;> norm_num at * <;> linarith
    have hc : IsClosed A := isClosed_singleton.union isClosed_Icc
    have hc' : IsClosed B := isClosed_Icc.union isClosed_Icc
    have hopen (S T : Set ℝ) (h : IsClosed T) (d : Disjoint S T)
        (hs : S ∪ T = A ∪ B) : IsOpen (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) := by
      have he : (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) = Subtype.val ⁻¹' Tᶜ := by
        ext x
        exact ⟨fun hx ↦ disjoint_left.mp d hx, fun ht ↦
          (hs.symm.subset x.property).resolve_right ht⟩
      rw [he]
      exact h.isOpen_compl.preimage continuous_subtypeVal
    exact (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.unionHomeomorph
      A B hd (hopen A B hc' hd rfl) (hopen B A hc hd.symm (union_comm ..)))).mpr
        sum_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff closureSplit).mpr sum_finitelyManyOrbits

end TopologyByExample.HomeoGroups
