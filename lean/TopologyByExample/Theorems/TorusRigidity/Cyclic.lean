/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Theorems.CompactAbelian.PeterWeyl

/-!
# A dense cyclic subgroup of a connected compact abelian group

For a second-countable compact abelian group, the discrete character group is countable.
Connectedness makes every nontrivial character kernel nowhere dense. Avoid all of them
by Baire, then use separation on a quotient to prove that the chosen element generates
a dense subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.CompactAbelian

namespace TopologyByExample.CompactAbelian

variable (A : Type*) [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
    [CompactSpace A] [T2Space A] [SecondCountableTopology A] [ConnectedSpace A]

private theorem avoid_kernels :
    ∃ a : A, ∀ χ : PontryaginDual A, χ ≠ 1 → χ a ≠ 1 := by
  have : SecondCountableTopology (PontryaginDual A) :=
    (ContinuousMonoidHom.isInducing_toContinuousMap A Circle).secondCountableTopology
  have : Countable (PontryaginDual A) := separableSpace_iff_countable.mp inferInstance
  let J := {χ : PontryaginDual A // χ ≠ 1}
  let U (χ : J) := {x : A | χ.val x ≠ 1}
  have ho (χ : J) : IsOpen (U χ) :=
    isClosed_singleton.isOpen_compl.preimage (map_continuous χ.val)
  have hd (χ : J) : Dense (U χ) := by
    let K := (χ.val : A →ₜ* Circle).toMonoidHom.ker
    change Dense (K : Set A)ᶜ
    rw [← interior_eq_empty_iff_dense_compl]
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    have h := K.isOpen_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx)
    have hk : (K : Set A) = univ :=
      IsClopen.eq_univ ⟨K.isClosed_of_isOpen h, h⟩ ⟨1, K.one_mem⟩
    exact χ.property (PontryaginDual.ext fun y ↦ show y ∈ K from hk.ge (mem_univ y))
  obtain ⟨a, ha⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  exact ⟨a, fun χ hχ ↦ mem_iInter.mp ha ⟨χ, hχ⟩⟩

/-- Every compact connected second-countable Hausdorff abelian group has an element whose
integer powers are dense. -/
theorem exists_dense_zpowers : ∃ a : A, DenseRange fun k : ℤ ↦ a ^ k := by
  obtain ⟨a, ha⟩ := avoid_kernels A
  let H := (Subgroup.zpowers a).topologicalClosure
  have : IsClosed (H : Set A) := (Subgroup.zpowers a).isClosed_topologicalClosure
  let q : A →ₜ* (A ⧸ H) := ⟨QuotientGroup.mk' H, continuous_quot_mk⟩
  refine ⟨a, fun x ↦ ?_⟩
  change x ∈ H
  by_contra hx
  have hq : q x ≠ 1 := mt (QuotientGroup.eq_one_iff _).mp hx
  obtain ⟨χ, hχ⟩ := charsSeparate_of_compact _ _ hq
  let ψ : PontryaginDual A := χ.comp q
  have hψ : ψ ≠ 1 := fun h ↦ hχ (DFunLike.congr_fun h x)
  apply ha ψ hψ
  have hqa : q a = 1 := (QuotientGroup.eq_one_iff _).mpr
    ((Subgroup.zpowers a).le_topologicalClosure (Subgroup.mem_zpowers a))
  change χ (q a) = 1
  rw [hqa, map_one]

end TopologyByExample.CompactAbelian
