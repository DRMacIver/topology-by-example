/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster (adapted portions)
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import all TopologyByExample.OpenProblems.Resolved.AbsorbingHomogeneousFactor

/-!
# A universal factor from Kunen's Class 2 question

Fix a weight bound. Take the product P of countably many copies of every
nonempty zero-dimensional compact Hausdorff space up to this weight.
P absorbs each factor by reindexing. In contrast to the starting hypothesis in
Deklan Webster's AbsorbingHomogeneousFactor, the individual products need not
be homogeneous. Apply Kunen's assertion just once, to P. The component quotient
argument of TBE-OP-0790 gives a zero-dimensional cofactor Z. Now P × Z is
homogeneous and still absorbs all the original factors.

The coding of the factors and the coordinate shift are adapted from
AbsorbingHomogeneousFactor, which was written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.KunenUniversal

open Set Cardinal TopologicalSpace QagtPartQ1
open Solutions.ClopenTranslationSwap
open AbsorbingHomogeneousFactor

private structure Model (U : Type) where
  carrier : Set U
  topology : TopologicalSpace carrier
  ne : Nonempty carrier
  k : CompactSpace carrier
  t : T2Space carrier
  z : ZeroDimensionalSpace carrier

private theorem universal (h : ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct) :
    ArhangelskiiUniversalHomogeneousZeroDimFactor := by
  classical
  intro κ _
  let U := ((2 : Cardinal.{0}) ^ κ).out
  let I := Model U
  let Y (i : I) := ↥i.carrier
  let _ : ∀ i, TopologicalSpace (Y i) := fun i ↦ i.topology
  have : ∀ i, Nonempty (Y i) := fun i ↦ i.ne
  have : ∀ i, CompactSpace (Y i) := fun i ↦ i.k
  have : ∀ i, T2Space (Y i) := fun i ↦ i.t
  have : ∀ i, ZeroDimensionalSpace (Y i) := fun i ↦ i.z
  let F (i : I) := ℕ → Y i × Y i
  let P := ∀ i, F i
  have : ∀ i, ZeroDimensionalSpace (Y i × Y i) := fun i ↦
    zeroDimensionalSpace_prod_iff.mpr ⟨i.z, i.z⟩
  have : ∀ i, ZeroDimensionalSpace (F i) := fun i ↦
    zeroDimensionalSpace_pi (Y := fun _ : ℕ ↦ Y i × Y i)
  have hz : ZeroDimensionalSpace P := zeroDimensionalSpace_pi (Y := F)
  obtain ⟨Z, tZ, nZ, kZ, sZ, zZ, hP⟩ :=
    h P inferInstance inferInstance inferInstance hz
  refine ⟨P × Z, inferInstance, inferInstance, inferInstance, inferInstance,
    zeroDimensionalSpace_prod_iff.mpr ⟨hz, zZ⟩, hP, ?_⟩
  intro X _ _ _ _ hx hw
  have hm : #X ≤ #U := by
    rw [show #U = 2 ^ κ from mk_out _]
    exact AbsorbingHomogeneousFactor.size hw
  let j : X ↪ U := (show Nonempty (X ↪ U) from hm).some
  let e := (Equiv.ofInjective j j.injective).symm
  let _ := TopologicalSpace.induced e ‹TopologicalSpace X›
  let d : ↥(range j) ≃ₜ X := e.toHomeomorphOfIsInducing ⟨rfl⟩
  let i : I := ⟨range j, inferInstance, d.surjective.nonempty, d.symm.compactSpace,
    d.isEmbedding.t2Space, (Homeomorph.zeroDimensionalSpace_iff d).mpr hx⟩
  let f := Homeomorph.piSplitAt i F
  let a : X × P ≃ₜ P := (d.symm.prodCongr f).trans
    ((Homeomorph.prodAssoc _ _ _).symm.trans
      (((absorb (Y i) (Y i)).prodCongr (Homeomorph.refl _)).trans f.symm))
  let b : (P × Z) × X ≃ₜ P × Z := (Homeomorph.prodComm _ _).trans
    ((Homeomorph.prodAssoc X P Z).symm.trans (a.prodCongr (Homeomorph.refl Z)))
  exact homogeneous b.symm hP

/-- TBE-OP-1022 is equivalent to TBE-OP-0790. The universal quantifier over
weight bounds permits choosing the bound after the space is given. -/
public theorem universal_iff_individual :
    ArhangelskiiUniversalHomogeneousZeroDimFactor ↔
      ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct := by
  constructor
  · intro H X _ hn hc ht hz
    obtain ⟨B, t, n, c, s, z, _, hu⟩ := H (max ℵ₁ (topWeight X))
      (aleph0_lt_aleph_one.trans_le (le_max_left _ _))
    exact ⟨B, t, n, c, s, z, homogeneous (Homeomorph.prodComm B X)
      (hu X hn hc ht hz (le_max_right _ _))⟩
  · exact universal

end TopologyByExample.OpenProblems.Resolved.KunenUniversal
