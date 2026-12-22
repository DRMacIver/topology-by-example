/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Operators.Product

/-!
# From homogeneous products to an absorbing compactum

For each factor Y take countably many copies of B × Y. An extra Y can be shifted
into those copies. A basis bounds the size of the underlying set, so the product
over all the required homeomorphism types stays in the same universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.AbsorbingHomogeneousFactor

open Set Cardinal TopologicalSpace QagtPartQ1 Solutions.ClopenTranslationSwap

private theorem homogeneous {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) : IsHomogeneousSpace Y := by
  intro x y
  obtain ⟨f, hf⟩ := h (e.symm x) (e.symm y)
  exact ⟨(e.symm.trans f).trans e, by simp [hf]⟩

private theorem homogeneous_pi {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]
    (h : ∀ i, IsHomogeneousSpace (X i)) : IsHomogeneousSpace (∀ i, X i) := by
  intro x y
  choose e he using fun i ↦ h i (x i) (y i)
  exact ⟨Homeomorph.piCongrRight e, funext he⟩

private def absorb (B Y : Type) [TopologicalSpace B] [TopologicalSpace Y] :
    Y × (ℕ → B × Y) ≃ₜ (ℕ → B × Y) where
  toFun p n := ((p.2 n).1, Nat.casesOn n p.1 fun k ↦ (p.2 k).2)
  invFun f := ((f 0).2, fun n ↦ ((f n).1, (f (n + 1)).2))
  left_inv p := rfl
  right_inv f := by funext n; cases n <;> rfl
  continuous_toFun := by
    apply continuous_pi
    intro n
    cases n
    · exact ((continuous_apply 0).comp continuous_snd).fst.prodMk continuous_fst
    · exact ((continuous_apply _).comp continuous_snd).fst.prodMk
        ((continuous_apply _).comp continuous_snd).snd
  continuous_invFun := (continuous_apply 0).snd.prodMk (continuous_pi fun n ↦
    (continuous_apply n).fst.prodMk (continuous_apply (n + 1)).snd)

private theorem size {X : Type} [TopologicalSpace X] [T1Space X] {κ : Cardinal.{0}}
    (h : topWeight X ≤ κ) : #X ≤ 2 ^ κ := by
  have hB : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = topWeight X :=
    csInf_mem (s := {μ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = μ})
      ⟨_, _, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hb, hm⟩ := hB
  have hi : Function.Injective (fun x : X ↦ {U : B | x ∈ U.val}) := by
    intro x y he
    by_contra hn
    obtain ⟨U, hu, hx, hy⟩ := hb.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set X) from hn) isClosed_singleton.isOpen_compl
    have hv : (⟨U, hu⟩ : B) ∈ {V : B | x ∈ V.val} := hx
    rw [show {V : B | x ∈ V.val} = {V : B | y ∈ V.val} from he] at hv
    exact hy hv rfl
  refine (Cardinal.mk_le_of_injective hi).trans ?_
  rw [mk_set, hm]
  exact power_le_power_left two_ne_zero h

private structure Factor (B U : Type) [TopologicalSpace B] where
  carrier : Set U
  topology : TopologicalSpace carrier
  ne : Nonempty carrier
  k : CompactSpace carrier
  t : T2Space carrier
  z : ZeroDimensionalSpace carrier
  hom : IsHomogeneousSpace (B × carrier)

/-- A homogeneous factor for all spaces up to the given weight gives an absorbing one. -/
theorem absorbing_iff :
    ArhangelskiiUniversalAbsorbingZeroDimCompactum ↔
      ArhangelskiiUniversalHomogeneousZeroDimFactor := by
  constructor
  · intro h κ hk
    obtain ⟨B, t, n, c, s, z, b, hu⟩ := h κ hk
    refine ⟨B, t, n, c, s, z, b, ?_⟩
    intro Y _ hn hc ht hz hw
    exact homogeneous (hu Y hn hc ht hz hw).some.symm b
  intro h κ hk
  obtain ⟨B, t, n, c, s, z, _, hu⟩ := h κ hk
  let U := ((2 : Cardinal.{0}) ^ κ).out
  let I := Factor B U
  let Y (i : I) := ↥i.carrier
  let _ : ∀ i, TopologicalSpace (Y i) := fun i ↦ i.topology
  have : ∀ i, Nonempty (Y i) := fun i ↦ i.ne
  have : ∀ i, CompactSpace (Y i) := fun i ↦ i.k
  have : ∀ i, T2Space (Y i) := fun i ↦ i.t
  have : ∀ i, ZeroDimensionalSpace (Y i) := fun i ↦ i.z
  let F (i : I) := ℕ → B × Y i
  let P := ∀ i, F i
  have : ∀ i, ZeroDimensionalSpace (B × Y i) := fun i ↦
    zeroDimensionalSpace_prod_iff.mpr ⟨z, i.z⟩
  have : ∀ i, ZeroDimensionalSpace (F i) := fun i ↦
    zeroDimensionalSpace_pi (Y := fun _ : ℕ ↦ B × Y i)
  refine ⟨P, inferInstance, inferInstance, inferInstance, inferInstance,
    zeroDimensionalSpace_pi (Y := F), homogeneous_pi (X := F) fun i ↦
      homogeneous_pi (X := fun _ : ℕ ↦ B × Y i) fun _ ↦ i.hom, ?_⟩
  intro X _ hn hc ht hz hw
  have hm : #X ≤ #U := by rw [show #U = 2 ^ κ from mk_out _]; exact size hw
  let j : X ↪ U := (show Nonempty (X ↪ U) from hm).some
  let e := (Equiv.ofInjective j j.injective).symm
  let _ := TopologicalSpace.induced e ‹TopologicalSpace X›
  let d : ↥(range j) ≃ₜ X := e.toHomeomorphOfIsInducing ⟨rfl⟩
  let i : I := ⟨range j, inferInstance, d.surjective.nonempty, d.symm.compactSpace,
    d.isEmbedding.t2Space, (Homeomorph.zeroDimensionalSpace_iff d).mpr hz,
    homogeneous ((Homeomorph.refl B).prodCongr d.symm) (hu X hn hc ht hz hw)⟩
  classical
  let f := Homeomorph.piSplitAt i F
  exact ⟨(Homeomorph.prodComm P X).trans ((d.symm.prodCongr f).trans
    ((Homeomorph.prodAssoc _ _ _).symm.trans (((absorb B (Y i)).prodCongr
      (Homeomorph.refl _)).trans f.symm)))⟩

end TopologyByExample.OpenProblems.Resolved.AbsorbingHomogeneousFactor
