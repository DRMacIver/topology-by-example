/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenCylinder
public import TopologyByExample.Wip.FiniteT0ReductionQuillenOrder
public import TopologyByExample.Wip.FiniteT0ReductionQuillenRealization
public import TopologyByExample.Wip.FiniteT0ReductionQuillenVertex
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertOpposite
public import TopologyByExample.Theorems.CWCompact1D

/-!
# The fibre theorem for finite posets

Contractible realizations of the inverse principal lower ideals of a monotone map
imply that the source and target have homotopy-equivalent order realizations.
This follows by deleting the target vertices of the non-Hausdorff mapping cylinder
in increasing order, following Barmak's proof of the McCord–Quillen fibre theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology ContinuousMap

namespace TopologyByExample.McCord.Realization

/-- The order realization of a finite partial order using its classical finite enumeration. -/
abbrev OfFinite (α : Type*) [PartialOrder α] [Finite α] :=
  @Realization α _ (Fintype.ofFinite α)

/-- An order isomorphism gives a homeomorphism of finite realizations. -/
def ofFiniteCongr {α β : Type*} [PartialOrder α] [PartialOrder β] [Finite α] [Finite β]
    (e : α ≃o β) : OfFinite α ≃ₜ OfFinite β := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  exact congr e.toEquiv (fun a b ↦ or_congr e.le_iff_le e.le_iff_le)

namespace FibreTheorem

open TopologyByExample.FinitePoset

variable {α β : Type*} [PartialOrder α] [PartialOrder β] [Finite α] [Finite β]
  (f : α →o β)

/-- If the inverse principal lower ideals have contractible realizations, the
remaining cylinder at each stage is homotopy equivalent to the source realization. -/
theorem remaining_homotopyEquiv (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b)))
    (s : Set β) : Nonempty (OfFinite ↑(OrderCylinder.remaining f s) ≃ₕ
      OfFinite α) := by
  classical
  induction s using (measure (fun s : Set β ↦ sᶜ.ncard)).wf.induction with
  | h s ih =>
    by_cases he : sᶜ.Nonempty
    · obtain ⟨b, hb⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ sᶜ) he
      have hpred : Iio b ⊆ s := by
        intro c hc
        by_contra hcs
        exact hc.not_ge (hb.2 hcs hc.le)
      have hlt : (insert b s)ᶜ ⊂ sᶜ :=
        ⟨compl_subset_compl.mpr (subset_insert b s),
          fun hsub ↦ (hsub hb.1) (mem_insert b s)⟩
      obtain ⟨E⟩ := ih (insert b s) (ncard_lt_ncard hlt)
      let z := OrderCylinder.rightRemaining f hb.1
      let C := ↑(OrderCylinder.remaining f s)
      let T := ↑(({z} : Set C)ᶜ)
      let : Fintype C := Fintype.ofFinite C
      let : Fintype ↑(Iio z) := Fintype.ofFinite ↑(Iio z)
      let : Fintype T := Fintype.ofFinite T
      let leftLink := ofFiniteCongr (OrderCylinder.lowerLinkOrderIso f hb.1 hpred)
      have hl : ContractibleSpace (OfFinite (Iio z)) :=
        (Homeomorph.contractibleSpace_iff leftLink).mp (hf b)
      let del : OfFinite C ≃ₕ OfFinite T :=
        homotopyEquivDeleteOfContractibleLower z hl
      let changeStage := ofFiniteCongr (OrderCylinder.removeRightOrderIso f hb.1)
      exact ⟨del.trans (changeStage.toHomotopyEquiv.trans E)⟩
    · have hu : s = univ := by
        simpa only [compl_empty_iff] using (not_nonempty_iff_eq_empty.mp he)
      subst s
      exact ⟨(ofFiniteCongr (OrderCylinder.allRemovedOrderIso f)).toHomotopyEquiv⟩

/-- The McCord–Quillen fibre theorem for the order realizations of finite posets. -/
def homotopyEquiv (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b))) :
    OfFinite α ≃ₕ OfFinite β := by
  let : Fintype (OrderCylinder f) := Fintype.ofFinite (OrderCylinder f)
  let : Fintype β := Fintype.ofFinite β
  let cylinderToTarget : OfFinite (OrderCylinder f) ≃ₕ OfFinite β :=
    homotopyEquivOfUpperSet (OrderCylinder.homotopyEquivTarget f)
  let start := ofFiniteCongr (OrderCylinder.noneRemovedOrderIso f)
  exact ((remaining_homotopyEquiv f hf ∅).some.symm.trans start.toHomotopyEquiv).trans
    cylinderToTarget

/-- Under the fibre hypothesis, asphericity agrees between the two finite posets. -/
theorem asphericalSpace_iff (hf : ∀ b : β, ContractibleSpace (OfFinite (f ⁻¹' Iic b))) :
    AsphericalSpace (WithUpperSet α) ↔ AsphericalSpace (WithUpperSet β) := by
  let : Fintype α := Fintype.ofFinite α
  let : Fintype β := Fintype.ofFinite β
  exact Realization.asphericalSpace_iff.symm.trans
    ((CWComplexes.asphericalSpace_iff_of_homotopyEquiv (homotopyEquiv f hf)).trans
      Realization.asphericalSpace_iff)

assert_standard_axioms homotopyEquiv
assert_standard_axioms asphericalSpace_iff

end FibreTheorem

end TopologyByExample.McCord.Realization
