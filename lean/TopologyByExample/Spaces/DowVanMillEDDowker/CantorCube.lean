/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Homeomorph.Defs
public import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Regular open subsets of Cantor cubes have countable support

In a Cantor cube `ι → Bool`, every regular open set `U` is determined by countably many
coordinates: there is a countable `S ⊆ ι` such that whether a point lies in `U` depends only on its
coordinates in `S`. Take a maximal pairwise disjoint family of basic cylinders inside `U`; it is
countable by the countable chain condition of Cantor cubes, its union `W` is dense in `U`, and
`U = int (cl W)`. A translation `x ↦ x xor a` with `a` vanishing on the coordinates used by the
family fixes `W`, hence fixes `U`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0265

variable {ι : Type*}

/-- Pointwise exclusive or with a fixed point of a Cantor cube, as a homeomorphism. -/
def xorHomeo (a : ι → Bool) : (ι → Bool) ≃ₜ (ι → Bool) where
  toFun x i := xor (x i) (a i)
  invFun x i := xor (x i) (a i)
  left_inv x := by funext i; simp
  right_inv x := by funext i; simp
  continuous_toFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a i))).comp (continuous_apply i)
  continuous_invFun := continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a i))).comp (continuous_apply i)

@[simp]
theorem xorHomeo_apply (a x : ι → Bool) (i : ι) : xorHomeo a x i = xor (x i) (a i) := rfl

/-- The basic cylinder of points agreeing with `z` on the finite set `F`. -/
def cyl (z : ι → Bool) (F : Finset ι) : Set (ι → Bool) := {x | ∀ i ∈ F, x i = z i}

theorem mem_cyl_self (z : ι → Bool) (F : Finset ι) : z ∈ cyl z F := fun _ _ ↦ rfl

theorem isOpen_cyl (z : ι → Bool) (F : Finset ι) : IsOpen (cyl z F) := by
  have : cyl z F = ⋂ i ∈ F, (fun x : ι → Bool ↦ x i) ⁻¹' {z i} := by
    ext x; simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)

/-- Every open neighbourhood of a point contains a basic cylinder around it. -/
theorem exists_cyl_subset {U : Set (ι → Bool)} (hU : IsOpen U) {z : ι → Bool} (hz : z ∈ U) :
    ∃ F : Finset ι, cyl z F ⊆ U := by
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hU z hz
  refine ⟨I, fun x hx ↦ hIu fun a ha ↦ ?_⟩
  rw [hx a ha]
  exact (hu a ha).2

instance (ι : Type*) : DyadicSpace (ι → Bool) :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨ι, id, continuous_id, Function.surjective_id⟩⟩⟩

/-- A set `U` is determined by the coordinates in `S`. -/
def IsSupportedOn (S : Set ι) (U : Set (ι → Bool)) : Prop :=
  ∀ x y : ι → Bool, (∀ i ∈ S, x i = y i) → x ∈ U → y ∈ U

/-- **Countable support.** Every regular open subset of a Cantor cube is determined by countably
many coordinates. -/
theorem exists_countable_support {U : Set (ι → Bool)} (hU : interior (closure U) = U) :
    ∃ S : Set ι, S.Countable ∧ IsSupportedOn S U := by
  classical
  have hUo : IsOpen U := by rw [← hU]; exact isOpen_interior
  let P : Set (Set (Set (ι → Bool))) :=
    {C | (∀ c ∈ C, (∃ z F, c = cyl z F) ∧ c ⊆ U) ∧ C.PairwiseDisjoint id}
  obtain ⟨C, hCP, hCmax⟩ := zorn_subset P fun ch hchP hch ↦ by
    refine ⟨⋃₀ ch, ⟨fun c hc ↦ ?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨D, hD, hcD⟩ := mem_sUnion.1 hc
      exact (hchP hD).1 c hcD
    · exact (pairwiseDisjoint_sUnion hch.directedOn).2 fun D hD ↦ (hchP hD).2
  have hzf : ∀ c ∈ C, ∃ z F, c = cyl z F := fun c hc ↦ (hCP.1 c hc).1
  have hcU : ∀ c ∈ C, c ⊆ U := fun c hc ↦ (hCP.1 c hc).2
  have hCc : C.Countable := by
    refine CompactHausdorff.dyadic_ccc C (fun c hc ↦ ?_) hCP.2
    obtain ⟨z, F, rfl⟩ := hzf c hc
    exact ⟨isOpen_cyl z F, z, mem_cyl_self z F⟩
  choose! zz FF hzz using hzf
  let S : Set ι := ⋃ c ∈ C, ((FF c : Finset ι) : Set ι)
  have hS : S.Countable := hCc.biUnion fun c _ ↦ (FF c).countable_toSet
  let W : Set (ι → Bool) := ⋃₀ C
  have hWU : W ⊆ U := sUnion_subset hcU
  have hUW : U ⊆ closure W := by
    intro x hxU
    by_contra hxW
    obtain ⟨F, hF⟩ := exists_cyl_subset (hUo.inter isClosed_closure.isOpen_compl) ⟨hxU, hxW⟩
    have hins : insert (cyl x F) C ∈ P := by
      refine ⟨fun c hc ↦ ?_, hCP.2.insert fun c hc _ ↦ ?_⟩
      · rcases mem_insert_iff.1 hc with rfl | hc
        · exact ⟨⟨x, F, rfl⟩, hF.trans inter_subset_left⟩
        · exact ⟨⟨zz c, FF c, hzz c hc⟩, hcU c hc⟩
      · refine Disjoint.mono_left (hF.trans inter_subset_right) ?_
        exact disjoint_compl_left.mono_right ((subset_sUnion_of_mem hc).trans subset_closure)
    have hmem : cyl x F ∈ C := hCmax hins (subset_insert _ _) (mem_insert _ _)
    exact hxW (subset_closure (mem_sUnion_of_mem (mem_cyl_self x F) hmem))
  refine ⟨S, hS, fun x y hxy hxU ↦ ?_⟩
  let h := xorHomeo fun i ↦ xor (x i) (y i)
  have hhx : h x = y := by funext i; simp [h]
  have hhW : h '' W ⊆ W := by
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨c, hc, hwc⟩ := mem_sUnion.1 hw
    refine mem_sUnion_of_mem ?_ hc
    rw [hzz c hc] at hwc ⊢
    intro i hi
    have hiS : i ∈ S := mem_biUnion hc hi
    simp [h, hxy i hiS, hwc i hi]
  have hint : h '' interior (closure W) ⊆ interior (closure W) := by
    rw [h.image_interior, h.image_closure]
    exact interior_mono (closure_minimal (hhW.trans subset_closure) isClosed_closure)
  have hxW : x ∈ interior (closure W) := hUo.subset_interior_iff.2 hUW hxU
  rw [← hU, ← hhx]
  exact interior_mono (closure_mono hWU) (hint (mem_image_of_mem h hxW))

/-- Translating a set supported on `S` by two points agreeing on `S` gives the same set. -/
theorem preimage_xorHomeo_eq {S : Set ι} {U : Set (ι → Bool)} (hU : IsSupportedOn S U)
    {a b : ι → Bool} (hab : ∀ i ∈ S, a i = b i) : xorHomeo a ⁻¹' U = xorHomeo b ⁻¹' U := by
  ext x
  constructor <;> intro hx
  · exact hU _ _ (fun i hi ↦ by simp [hab i hi]) hx
  · exact hU _ _ (fun i hi ↦ by simp [hab i hi]) hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0265
