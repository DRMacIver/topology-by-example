/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.InterlockingInterval
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpcRationalsSquare
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.TwinPoints

/-!
# `TopologyByExample.Theorems.SeparationMore`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SorgenfreyBoxes
section _Consolidated_001

/-!
# Uniform boxes in finite Sorgenfrey powers

Finite products have a neighbourhood basis of lower-limit boxes with one common
positive reciprocal-integer width. Replacing one coordinate by the ordinary
real line gives the mixed products used in the perfectness induction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*}

/-- A lower-limit box with common width in every coordinate. -/
def box (r : ℝₗ) (x : ι → ℝₗ) : Set (ι → ℝₗ) :=
  {y | ∀ i, x i ≤ y i ∧ y i < x i + r}

/-- Finite lower-limit boxes are open. -/
theorem isOpen_box [Finite ι] (r : ℝₗ) (x : ι → ℝₗ) : IsOpen (box r x) := by
  have he : box r x = ⋂ i, (fun y : ι → ℝₗ ↦ y i) ⁻¹' Ico (x i) (x i + r) := by
    ext y
    simp [box]
  rw [he]
  exact isOpen_iInter_of_finite fun i ↦
    (SorgenfreyLine.isOpen_Ico _ _).preimage (continuous_apply i)

/-- A positive-width box is a neighbourhood of its lower corner. -/
theorem box_mem_nhds [Finite ι] {r : ℝₗ} (hr : 0 < r) (x : ι → ℝₗ) : box r x ∈ 𝓝 x :=
  (isOpen_box r x).mem_nhds fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩

/-- Reciprocal-integer boxes refine every open neighbourhood. -/
theorem exists_box_subset {U : Set (ι → ℝₗ)} (hU : IsOpen U) {x : ι → ℝₗ}
    (hx : x ∈ U) : ∃ n : ℕ+, box ((n : ℝₗ)⁻¹) x ⊆ U := by
  classical
  obtain ⟨J, A, hA, hsub⟩ := isOpen_pi_iff.1 hU x hx
  have hex (i : ι) : ∃ n : ℕ+, i ∈ J → Ico (x i) (x i + (n : ℝₗ)⁻¹) ⊆ A i := by
    by_cases hi : i ∈ J
    · obtain ⟨n, _, hn⟩ := (SorgenfreyLine.nhds_basis_Ico_inv_pnat (x i)).mem_iff.1
        ((hA i hi).1.mem_nhds (hA i hi).2)
      exact ⟨n, fun _ ↦ hn⟩
    · exact ⟨1, fun h ↦ False.elim (hi h)⟩
  choose a ha using hex
  let n : ℕ+ := ⟨J.sup (fun i ↦ (a i : ℕ)) + 1, by omega⟩
  refine ⟨n, fun y hy ↦ hsub ?_⟩
  intro i hi
  apply ha i hi
  refine ⟨(hy i).1, (hy i).2.trans_le ?_⟩
  apply add_le_add le_rfl
  apply inv_anti₀ (Nat.cast_pos.2 (a i).pos)
  apply Nat.cast_le.2
  exact (Finset.le_sup (f := fun i ↦ (a i : ℕ)) hi).trans (Nat.le_succ _)

/-- The mixed product with coordinate `i` given its ordinary real topology. -/
abbrev Mixed (i : ι) := ({j : ι // j ≠ i} → ℝₗ) × ℝ

/-- The coordinate-replacement bijection, continuous from the lower-limit product. -/
def mixedEquiv (i : ι) : (ι → ℝₗ) ≃ Mixed i := by
  classical
  exact
    { toFun := fun x ↦ (fun j ↦ x j, SorgenfreyLine.toReal (x i))
      invFun := fun z j ↦ if h : j = i then SorgenfreyLine.toReal.symm z.2 else z.1 ⟨j, h⟩
      left_inv := fun x ↦ by funext j; by_cases h : j = i <;> simp [h]
      right_inv := fun z ↦ by
        apply Prod.ext
        · funext j
          simp [j.property]
        · simp }

/-- The formula for the forward mixed-coordinate map. -/
@[simp] theorem mixedEquiv_apply (i : ι) (x : ι → ℝₗ) :
    mixedEquiv i x = (fun j : {j : ι // j ≠ i} ↦ x j, SorgenfreyLine.toReal (x i)) := rfl

/-- The mixed-coordinate map is continuous. -/
theorem continuous_mixedEquiv (i : ι) : Continuous (mixedEquiv i) :=
  (continuous_pi fun j ↦ continuous_apply j.val).prodMk
    (SorgenfreyLine.continuous_toReal.comp (continuous_apply i))

/-- The part of a set that is interior after replacing coordinate `i` by the real topology. -/
def mixedInterior (U : Set (ι → ℝₗ)) (i : ι) : Set (ι → ℝₗ) :=
  mixedEquiv i ⁻¹' interior (mixedEquiv i '' U)

/-- A mixed-topology interior is contained in the original set. -/
theorem mixedInterior_subset (U : Set (ι → ℝₗ)) (i : ι) : mixedInterior U i ⊆ U := by
  intro x hx
  obtain ⟨y, hy, he⟩ := interior_subset hx
  exact (mixedEquiv i).injective he ▸ hy

end TopologyByExample.SorgenfreyPower

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SorgenfreyMixedInterior
section _Consolidated_002

/-!
# Strict coordinates and mixed-topology interiors

A point of a lower-limit box which is strictly above its lower endpoint in one
coordinate is an interior point when that coordinate is given the ordinary
real topology. This is the geometric step in the finite-power argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*} [Finite ι]

/-- A strict coordinate of a box gives interior in the corresponding mixed topology. -/
theorem mem_mixedInterior_of_box {U : Set (ι → ℝₗ)} {r : ℝₗ}
    {y z : ι → ℝₗ} (i : ι) (hbox : box r y ⊆ U) (hz : z ∈ box r y)
    (hstrict : y i < z i) : z ∈ mixedInterior U i := by
  classical
  let O : Set (Mixed i) :=
    {w | (∀ j : {j : ι // j ≠ i}, y j ≤ w.1 j ∧ w.1 j < y j + r) ∧
      SorgenfreyLine.toReal (y i) < w.2 ∧ w.2 < SorgenfreyLine.toReal (y i + r)}
  have hOo : IsOpen O := by
    have he : O = (⋂ j : {j : ι // j ≠ i},
        (fun w : Mixed i ↦ w.1 j) ⁻¹' Ico (y j) (y j + r)) ∩
      Prod.snd ⁻¹' Ioo (SorgenfreyLine.toReal (y i)) (SorgenfreyLine.toReal (y i + r)) := by
      ext w
      simp [O]
    rw [he]
    exact (isOpen_iInter_of_finite fun j ↦
      (SorgenfreyLine.isOpen_Ico _ _).preimage ((continuous_apply j).comp continuous_fst)).inter
      (isOpen_Ioo.preimage continuous_snd)
  have hzO : mixedEquiv i z ∈ O :=
    ⟨fun j ↦ hz j, SorgenfreyLine.toReal_lt_toReal.2 hstrict,
      SorgenfreyLine.toReal_lt_toReal.2 (hz i).2⟩
  have hOU : O ⊆ mixedEquiv i '' U := by
    intro w hw
    let x := (mixedEquiv i).symm w
    have hix : SorgenfreyLine.toReal (x i) = w.2 :=
      congrArg Prod.snd ((mixedEquiv i).apply_symm_apply w)
    have hjx (j : {j : ι // j ≠ i}) : x j = w.1 j :=
      congrArg (fun a : Mixed i ↦ a.1 j) ((mixedEquiv i).apply_symm_apply w)
    refine ⟨x, hbox ?_, (mixedEquiv i).apply_symm_apply w⟩
    intro j
    by_cases hj : j = i
    · subst j
      constructor
      · apply SorgenfreyLine.toReal_le_toReal.1
        rw [hix]
        exact hw.2.1.le
      · apply SorgenfreyLine.toReal_lt_toReal.1
        rw [hix]
        exact hw.2.2
    · simpa only [hjx ⟨j, hj⟩] using hw.1 ⟨j, hj⟩
  exact mem_interior_iff_mem_nhds.2 (Filter.mem_of_superset (hOo.mem_nhds hzO) hOU)

end TopologyByExample.SorgenfreyPower

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.SorgenfreyResidual
section _Consolidated_003

/-!
# Closed residual levels in finite Sorgenfrey powers

Remove from an open set its interiors in the mixed coordinate topologies. For
each fixed positive width, the remaining points whose lower-limit boxes stay
in the open set form a closed set. The proof separates points by the finite
patterns of coordinates equal to a chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*}

/-- Points not interior in any of the mixed coordinate topologies. -/
def residual (U : Set (ι → ℝₗ)) : Set (ι → ℝₗ) := U \ ⋃ i, mixedInterior U i

/-- Residual points admitting a box of a specified width inside the open set. -/
def residualLevel (U : Set (ι → ℝₗ)) (r : ℝₗ) : Set (ι → ℝₗ) :=
  {x | x ∈ residual U ∧ box r x ⊆ U}

/-- Every positive-width residual level is closed. -/
theorem isClosed_residualLevel [Finite ι] (U : Set (ι → ℝₗ)) {r : ℝₗ} (hr : 0 < r) :
    IsClosed (residualLevel U r) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  let slice (L : Set ι) : Set (ι → ℝₗ) :=
    {y | y ∈ residualLevel U r ∧ ∀ i, y i = x i ↔ i ∈ L}
  have hex (L : Set ι) : ∃ V, IsOpen V ∧ x ∈ V ∧ Disjoint V (slice L) := by
    by_cases hz : (box r x ∩ slice L).Nonempty
    · obtain ⟨z, hzx, hzL⟩ := hz
      let V : Set (ι → ℝₗ) := box r x ∩ ⋂ i, ⋂ (_ : i ∉ L), {y | y i < z i}
      have hVo : IsOpen V := (isOpen_box r x).inter
        (isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun _ ↦
          isOpen_Iio.preimage (continuous_apply i))
      have hxV : x ∈ V := by
        refine ⟨fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩, mem_iInter₂.2 ?_⟩
        intro i hi
        apply lt_of_le_of_ne (hzx i).1
        exact fun he ↦ hi ((hzL.2 i).1 he.symm)
      refine ⟨V, hVo, hxV, disjoint_left.2 ?_⟩
      intro y hyV hyL
      have hyne : y ≠ x := fun he ↦ hx (he ▸ hyL.1)
      obtain ⟨m, hm⟩ := Function.ne_iff.1 hyne
      have hmL : m ∉ L := fun h ↦ hm ((hyL.2 m).2 h)
      have hzy : z ∈ box r y := by
        intro i
        by_cases hi : i ∈ L
        · rw [(hyL.2 i).2 hi, (hzL.2 i).2 hi]
          exact ⟨le_rfl, lt_add_of_pos_right _ hr⟩
        · exact ⟨(mem_iInter₂.1 hyV.2 i hi).le,
            (hzx i).2.trans_le (add_le_add (hyV.1 i).1 le_rfl)⟩
      have hzint := mem_mixedInterior_of_box m hyL.1.2 hzy
        (mem_iInter₂.1 hyV.2 m hmL)
      exact hzL.1.1.2 (mem_iUnion.2 ⟨m, hzint⟩)
    · exact ⟨box r x, isOpen_box r x,
        fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩,
        disjoint_left.2 fun y hy hyL ↦ hz ⟨y, hy, hyL⟩⟩
  choose V hVo hxV hV using hex
  apply Filter.mem_of_superset ((isOpen_iInter_of_finite hVo).mem_nhds (mem_iInter.2 hxV))
  intro y hy hyA
  let L : Set ι := {i | y i = x i}
  exact disjoint_left.1 (hV L) (mem_iInter.1 hy L) ⟨hyA, fun _ ↦ Iff.rfl⟩

/-- Reciprocal-width residual levels cover the entire residual set of an open set. -/
theorem iUnion_residualLevel {U : Set (ι → ℝₗ)} (hU : IsOpen U) :
    (⋃ n : ℕ+, residualLevel U ((n : ℝₗ)⁻¹)) = residual U := by
  apply Subset.antisymm
  · exact iUnion_subset fun _ _ hx ↦ hx.1
  · intro x hx
    obtain ⟨n, hn⟩ := exists_box_subset hU hx.1
    exact mem_iUnion.2 ⟨n, hx, hn⟩

/-- Mixed-coordinate perfectness implies perfectness of the lower-limit product. -/
theorem isGδ_compl_of_mixed_products [Finite ι]
    (hmix : ∀ i : ι, ∀ F : Set (Mixed i), IsClosed F → IsGδ F)
    {U : Set (ι → ℝₗ)} (hU : IsOpen U) : IsGδ Uᶜ := by
  have hstar : IsGδ (⋃ i, mixedInterior U i)ᶜ := by
    rw [compl_iUnion]
    apply IsGδ.iInter
    intro i
    change IsGδ (mixedEquiv i ⁻¹' interior (mixedEquiv i '' U))ᶜ
    rw [← preimage_compl]
    exact (hmix i _ isOpen_interior.isClosed_compl).preimage (continuous_mixedEquiv i)
  have hres : IsGδ (residual U)ᶜ := by
    rw [← iUnion_residualLevel hU, compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun n ↦
      (isClosed_residualLevel U (inv_pos.2 (Nat.cast_pos.2 n.pos))).isOpen_compl
  have hsub : (⋃ i, mixedInterior U i) ⊆ U := iUnion_subset (mixedInterior_subset U)
  have he : U = (⋃ i, mixedInterior U i) ∪ residual U := by
    ext x
    constructor
    · intro hx
      by_cases hs : x ∈ ⋃ i, mixedInterior U i
      · exact Or.inl hs
      · exact Or.inr ⟨hx, hs⟩
    · rintro (hx | hx)
      · exact hsub hx
      · exact hx.1
  rw [he, compl_union]
  exact hstar.inter hres

end TopologyByExample.SorgenfreyPower

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.PerfectCountableProducts
section _Consolidated_004

/-!
# Perfectness of countable products from finite initial products

If every finite initial product has G-delta closed sets, then so does the whole
countable product. Each open set is a countable union of inverse images of open
sets in finite initial products. Taking complements reduces the conclusion to
countable intersections of G-delta sets. No normality or separation hypothesis
is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Heath–Michael's finite-initial-product criterion for closed G-delta sets. -/
theorem isGδ_closed_pi_of_finite_initial_products
    (X : ℕ → Type*) [∀ i, TopologicalSpace (X i)]
    (hfin : ∀ n (F : Set (∀ i : Fin n, X i)), IsClosed F → IsGδ F)
    {F : Set (∀ i, X i)} (hF : IsClosed F) : IsGδ F := by
  classical
  let r (n : ℕ) (x : ∀ i, X i) : ∀ i : Fin n, X i := fun i ↦ x i
  have hr (n : ℕ) : Continuous (r n) := continuous_pi fun i ↦ continuous_apply i.val
  let V (n : ℕ) : Set (∀ i : Fin n, X i) :=
    ⋃₀ {W | IsOpen W ∧ r n ⁻¹' W ⊆ Fᶜ}
  have hVo (n : ℕ) : IsOpen (V n) := isOpen_sUnion fun _ hW ↦ hW.1
  have hVU (n : ℕ) : r n ⁻¹' V n ⊆ Fᶜ := by
    intro x hx
    obtain ⟨W, hW, hxW⟩ := mem_sUnion.1 hx
    exact hW.2 hxW
  have hcover : Fᶜ = ⋃ n, r n ⁻¹' V n := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨J, A, hA, hsub⟩ := isOpen_pi_iff.1 hF.isOpen_compl x hx
      let n := J.sup id + 1
      have hJn (j : ℕ) (hj : j ∈ J) : j < n := by
        have h := Finset.le_sup (f := id) hj
        change j ≤ J.sup id at h
        dsimp [n]
        omega
      let W : Set (∀ i : Fin n, X i) := {y | ∀ i : Fin n, i.val ∈ J → y i ∈ A i.val}
      have hWo : IsOpen W := by
        have he : W = ⋂ i : Fin n, ⋂ (_ : i.val ∈ J),
            (fun y : ∀ i : Fin n, X i ↦ y i) ⁻¹' A i.val := by
          ext y
          simp [W]
        rw [he]
        exact isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun hi ↦
          ((hA i.val hi).1).preimage (continuous_apply i)
      have hWU : r n ⁻¹' W ⊆ Fᶜ := by
        intro y hy
        apply hsub
        intro j hj
        exact hy ⟨j, hJn j hj⟩ hj
      exact mem_iUnion.2 ⟨n, mem_sUnion.2 ⟨W, ⟨hWo, hWU⟩,
        fun i hi ↦ (hA i.val hi).2⟩⟩
    · exact iUnion_subset hVU
  have he : F = ⋂ n, r n ⁻¹' (V n)ᶜ := by
    simpa only [compl_compl, compl_iUnion, ← preimage_compl] using congrArg compl hcover
  rw [he]
  exact IsGδ.iInter fun n ↦ (hfin n (V n)ᶜ (hVo n).isClosed_compl).preimage (hr n)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.SorgenfreyPerfectProducts
section _Consolidated_005

/-!
# Heath–Michael perfectness of Sorgenfrey powers

Every finite power of the Sorgenfrey line has G-delta closed sets. Induction
replaces one coordinate by the usual real topology and uses the closed residual
levels. The finite-initial-product criterion then gives the countable power.
These statements assert perfectness, not normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

/-- Every closed set in a finite Sorgenfrey power is G-delta. -/
theorem isGδ_closed_fin (n : ℕ) (F : Set (Fin n → ℝₗ)) (hF : IsClosed F) : IsGδ F := by
  classical
  induction n with
  | zero => exact (isOpen_discrete F).isGδ
  | succ n ih =>
    have hmix (i : Fin (n + 1)) (K : Set (Mixed i)) (hK : IsClosed K) : IsGδ K := by
      apply isGδ_closed_prod_of_secondCountable_right ?_ (fun _ h ↦ h.isGδ) hK
      intro A hA
      let e : (Fin n → ℝₗ) ≃ₜ ({j : Fin (n + 1) // j ≠ i} → ℝₗ) :=
        Homeomorph.piCongrLeft (Y := fun _ ↦ ℝₗ) (finSuccAboveEquiv i)
      have hg := (ih (e ⁻¹' A) (hA.preimage e.continuous)).preimage e.symm.continuous
      convert hg using 1
      ext x
      simp
    simpa only [compl_compl] using isGδ_compl_of_mixed_products hmix hF.isOpen_compl

/-- Heath–Michael's theorem: every closed set in the countable Sorgenfrey power is G-delta. -/
theorem isGδ_closed_countable (F : Set (ℕ → ℝₗ)) (hF : IsClosed F) : IsGδ F :=
  isGδ_closed_pi_of_finite_initial_products (fun _ ↦ ℝₗ) isGδ_closed_fin hF

end TopologyByExample.SorgenfreyPower

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.SorgenfreyPerfectPlane
section _Consolidated_006

/-!
# Closed G-delta sets in the Sorgenfrey plane

The plane is the two-coordinate case of Heath–Michael's finite-power theorem.
The closed-set characterization also gives countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

/-- Every closed subset of the Sorgenfrey plane is G-delta. -/
theorem isGδ_of_isClosed_prod {F : Set (ℝₗ × ℝₗ)} (hF : IsClosed F) : IsGδ F := by
  let e : (Fin 2 → ℝₗ) ≃ₜ (ℝₗ × ℝₗ) := Homeomorph.finTwoArrow
  have h := (SorgenfreyPower.isGδ_closed_fin 2 (e ⁻¹' F)
    (hF.preimage e.continuous)).preimage e.symm.continuous
  convert h using 1
  ext x
  simp

/-- The Sorgenfrey plane is countably metacompact. -/
theorem countablyMetacompactSpace_prod : CountablyMetacompactSpace (ℝₗ × ℝₗ) :=
  countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ isGδ_of_isClosed_prod h

end TopologyByExample.SorgenfreyLine

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.SeparationMore
section _Consolidated_007

/-!
# Further separation and compactness conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Separate points in different components by a clopen set. -/
class ConnectedQuasicomponents (X : Type*) [TopologicalSpace X] : Prop where
  /-- A clopen separator. -/
  out : ∀ ⦃x y : X⦄, y ∉ connectedComponent x → ∃ s : Set X, IsClopen s ∧ x ∈ s ∧ y ∉ s

namespace ConnectedQuasicomponents

/-- Pull back the clopen separator. -/
theorem of_homeomorph (e : X ≃ₜ Y) [ConnectedQuasicomponents Y] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : e y ∉ connectedComponent (e x) := fun h ↦ hy (by
    simpa using e.symm.continuous.image_connectedComponent_subset (e x) (mem_image_of_mem _ h))
  obtain ⟨s, hs, hx, hys⟩ := out hn
  exact ⟨_, hs.preimage e.continuous, hx, hys⟩

/-- Invariance of connected quasicomponents. -/
theorem invariant (e : X ≃ₜ Y) : ConnectedQuasicomponents X ↔ ConnectedQuasicomponents Y :=
  ⟨fun _ ↦ of_homeomorph e.symm, fun _ ↦ of_homeomorph e⟩

/-- A component that is open is itself a clopen separator. -/
theorem of_open (h : ∀ x : X, IsOpen (connectedComponent x)) : ConnectedQuasicomponents X :=
  ⟨fun {x _} hy ↦ ⟨_, ⟨isClosed_connectedComponent, h x⟩, mem_connectedComponent, hy⟩⟩

/-- Components of compact Hausdorff spaces are intersections of clopens. -/
theorem of_compact [CompactSpace X] [T2Space X] : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter, not_forall] at hy
  obtain ⟨s, hs⟩ := hy
  exact ⟨s, s.property.1, s.property.2, hs⟩

/-- In a totally separated space any two distinct points have a clopen separator. -/
theorem of_totallySeparated [TotallySeparatedSpace X] : ConnectedQuasicomponents X :=
  ⟨fun {_ _} hy ↦ totallySeparatedSpace_iff_exists_isClopen.mp ‹_›
    (fun h ↦ hy (h ▸ mem_connectedComponent))⟩

/-- When all components are singletons, the condition gives total separation. -/
theorem totallySeparated [ConnectedQuasicomponents X] [TotallyDisconnectedSpace X] :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hn
  exact out (by rw [connectedComponent_eq_singleton]; exact hn.symm)

end ConnectedQuasicomponents

/-- Separate countable closed sets from disjoint closed sets. -/
class PseudonormalSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The first closed set is countable. -/
  out : ∀ ⦃s t : Set X⦄, s.Countable → IsClosed s → IsClosed t → Disjoint s t → SeparatedNhds s t

namespace PseudonormalSpace

/-- A closed embedding preserves the two closed sets and reflects their separation. -/
theorem of_isClosedEmbedding {f : X → Y} (hf : IsClosedEmbedding f) [PseudonormalSpace Y] :
    PseudonormalSpace X := by
  constructor
  intro s t hc hs ht hd
  have h := out (hc.image f) (hf.isClosedMap _ hs) (hf.isClosedMap _ ht)
    (disjoint_image_of_injective hf.injective hd)
  simpa only [preimage_image_eq _ hf.injective] using h.preimage hf.continuous

/-- Homeomorphism invariance of pseudonormality. -/
theorem invariant (e : X ≃ₜ Y) : PseudonormalSpace X ↔ PseudonormalSpace Y :=
  ⟨fun _ ↦ of_isClosedEmbedding e.symm.isClosedEmbedding,
    fun _ ↦ of_isClosedEmbedding e.isClosedEmbedding⟩

/-- Normality drops the countability restriction. -/
theorem of_normal [NormalSpace X] : PseudonormalSpace X :=
  ⟨fun {_ _} _ ↦ NormalSpace.normal _ _⟩

/-- Countable pseudonormal spaces are normal. -/
theorem normal [PseudonormalSpace X] [Countable X] : NormalSpace X :=
  ⟨fun s _ ↦ out (to_countable s)⟩

/-- Closed singletons permit separation of a point and a closed set. -/
theorem regular [PseudonormalSpace X] [T1Space X] : RegularSpace X := by
  constructor
  intro s x hs hx
  rw [← nhdsSet_singleton, ← separatedNhds_iff_disjoint]
  exact (out (countable_singleton x) isClosed_singleton hs (disjoint_singleton_left.mpr hx)).symm

end PseudonormalSpace

/-- Normal Hausdorff spaces that are not countably paracompact. -/
def DowkerSpace (X : Type*) [TopologicalSpace X] : Prop :=
  (NormalSpace X ∧ T2Space X) ∧ ¬ CountablyParacompactSpace X

namespace DowkerSpace

/-- Homeomorphism invariance of the Dowker property. -/
theorem invariant (e : X ≃ₜ Y) : DowkerSpace X ↔ DowkerSpace Y :=
  and_congr (and_congr (Homeomorph.normalSpace_iff e) (Homeomorph.t2Space_iff e))
    (not_congr (Homeomorph.countablyParacompactSpace_iff e))

/-- Dowker spaces are normal Hausdorff. -/
theorem normal (h : DowkerSpace X) : NormalSpace X ∧ T2Space X := h.1

/-- Dowker spaces fail countable paracompactness. -/
theorem not_countablyParacompact (h : DowkerSpace X) : ¬CountablyParacompactSpace X := h.2

/-- The two conditions defining the Dowker property. -/
theorem of_normal (h : NormalSpace X ∧ T2Space X) (hn : ¬CountablyParacompactSpace X) :
    DowkerSpace X := ⟨h, hn⟩

end DowkerSpace

/-- A regular open neighbourhood of each point can omit any specified other point. -/
class SemiHausdorffSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Separation by a regular open set. -/
  out : ∀ ⦃x y : X⦄, x ≠ y → ∃ U : Set X, IsRegularOpen U ∧ x ∈ U ∧ y ∉ U

namespace SemiHausdorffSpace

/-- Transport regular open sets along a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [SemiHausdorffSpace Y] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, hu, hx, hy⟩ := out (e.injective.ne hn)
  refine ⟨e ⁻¹' U, ?_, hx, hy⟩
  rw [isRegularOpen_iff, ← e.preimage_closure, ← e.preimage_interior, isRegularOpen_iff.mp hu]

/-- Invariance of semi-Hausdorff separation. -/
theorem invariant (e : X ≃ₜ Y) : SemiHausdorffSpace X ↔ SemiHausdorffSpace Y :=
  ⟨fun _ ↦ of_homeomorph e.symm, fun _ ↦ of_homeomorph e⟩

/-- A regular open separator is open. -/
theorem t1 [SemiHausdorffSpace X] : T1Space X := by
  apply t1Space_iff_exists_open.mpr
  intro x y hn
  obtain ⟨U, hu, hx, hy⟩ := out hn
  exact ⟨U, hu.isOpen, hx, hy⟩

/-- Regularise one of two disjoint open neighbourhoods. -/
theorem of_t2 [T2Space X] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  refine ⟨_, isRegularOpen_interior_closure U, interior_maximal subset_closure hu hx, ?_⟩
  intro h
  obtain ⟨z, hzv, hzu⟩ := mem_closure_iff.mp (interior_subset h) V hv hy
  exact disjoint_left.mp hd hzu hzv

/-- Use the regular open basis inside the complement of a singleton. -/
theorem of_semiregular [T1Space X] [SemiregularSpace X] : SemiHausdorffSpace X := by
  constructor
  intro x y hn
  obtain ⟨U, hu, hx, hs⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set X) from hn) isOpen_compl_singleton
  exact ⟨U, hu, hx, fun hy ↦ hs hy rfl⟩

/-- Neighbourhood closures at one point may force regular opens to contain another. -/
theorem obstruction {x y : X} (h : ∀ U ∈ 𝓝 x, closure U ∈ 𝓝 y) (hne : x ≠ y) :
    ¬ SemiHausdorffSpace X := by
  intro _
  obtain ⟨U, hu, hx, hy⟩ := out hne
  exact hy (mem_of_isRegularOpen_of_closure_mem_nhds h hu hx)

/-- Dense neighbourhoods force membership in all regular open neighbourhoods. -/
theorem of_dense_nhds {x y : X} (hne : x ≠ y) (h : ∀ U ∈ 𝓝 x, Dense U) :
    ¬ SemiHausdorffSpace X :=
  obstruction (fun U hu ↦ by rw [(h U hu).closure_eq]; exact univ_mem) hne

/-- A nontrivial hyperconnected space fails semi-Hausdorff separation. -/
theorem not_hyperconnected [SemiHausdorffSpace X] (hn : ¬Subsingleton X) :
    ¬ PreirreducibleSpace X := by
  intro h
  have := not_subsingleton_iff_nontrivial.mp hn
  obtain ⟨x, y, hne⟩ := exists_pair_ne X
  apply of_dense_nhds hne _ ‹_›
  intro U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact (ho.dense ⟨x, hx⟩).mono hv

end SemiHausdorffSpace

/-- Every closed set is a countable intersection of open sets. -/
class GDeltaSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Closed sets are Gδ. -/
  out : ∀ ⦃s : Set X⦄, IsClosed s → IsGδ s

namespace GDeltaSpace

/-- Pull back a closed set in the ambient space. -/
theorem of_isInducing {f : X → Y} (hf : IsInducing f) [GDeltaSpace Y] : GDeltaSpace X := by
  constructor
  intro s hs
  obtain ⟨t, ht, rfl⟩ := hf.isClosed_iff.mp hs
  exact (out ht).preimage hf.continuous

/-- Invariance of the Gδ condition. -/
theorem invariant (e : X ≃ₜ Y) : GDeltaSpace X ↔ GDeltaSpace Y :=
  ⟨fun _ ↦ of_isInducing e.symm.isInducing, fun _ ↦ of_isInducing e.isInducing⟩

/-- Perfect normality includes the Gδ condition. -/
theorem of_perfectlyNormal [PerfectlyNormalSpace X] : GDeltaSpace X :=
  ⟨fun {_} h ↦ h.isGδ⟩

/-- Normality and the Gδ condition give perfect normality. -/
theorem perfectlyNormal [GDeltaSpace X] [NormalSpace X] : PerfectlyNormalSpace X :=
  ⟨out⟩

/-- Closed singletons are Gδ. -/
theorem points [GDeltaSpace X] [T1Space X] (x : X) : IsGδ ({x} : Set X) :=
  out isClosed_singleton

/-- A closed Gδ is stable under specialization in both directions. -/
theorem r0 [GDeltaSpace X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ specializes_iff_mem_closure.mpr ?_⟩⟩
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp (out (isClosed_closure (s := {y})))
  have hy : y ∈ ⋂ n, U n := he ▸ subset_closure (mem_singleton y)
  rw [he]
  exact mem_iInter.mpr fun n ↦ specializes_iff_forall_open.mp h _ (hu n) (mem_iInter.mp hy n)

/-- In a countable R₀ space, open sets are countable unions of point closures. -/
theorem of_countable [Countable X] [R0Space X] : GDeltaSpace X := by
  constructor
  intro s hs
  have he : s = ⋂ x : (sᶜ : Set X), (closure ({x.val} : Set X))ᶜ := by
    ext y
    rw [mem_iInter]
    refine ⟨fun hy x hm ↦ x.property ?_, fun h ↦ by_contra fun hn ↦
      h ⟨y, hn⟩ (subset_closure (mem_singleton y))⟩
    exact closure_minimal (singleton_subset_iff.mpr hy) hs
      (specializes_iff_mem_closure.mp (specializes_iff_mem_closure.mpr hm).symm)
  rw [he]
  exact IsGδ.iInter fun _ ↦ isClosed_closure.isOpen_compl.isGδ

/-- Open subspaces of a Lindelöf Gδ space are countable unions of closed subspaces. -/
theorem hereditarilyLindelof [GDeltaSpace X] [LindelofSpace X] :
    HereditarilyLindelofSpace X := by
  apply HereditarilyLindelofSpace.of_forall_isOpen
  intro s hs
  obtain ⟨U, hu, he⟩ := isGδ_iff_eq_iInter_nat.mp (out hs.isClosed_compl)
  rw [← compl_compl s, he, compl_iInter]
  exact isLindelof_iUnion fun n ↦ (hu n).isClosed_compl.isLindelof

end GDeltaSpace

namespace Spectral

/-- Transport the spectral property along a homeomorphism. -/
theorem of_homeomorph (e : X ≃ₜ Y) [SpectralSpace X] : SpectralSpace Y := by
  have := e.compactSpace
  exact e.symm.isOpenEmbedding.spectralSpace

/-- Homeomorphism invariance of spectral spaces. -/
theorem invariant (e : X ≃ₜ Y) : SpectralSpace X ↔ SpectralSpace Y :=
  ⟨fun _ ↦ of_homeomorph e, fun _ ↦ of_homeomorph e.symm⟩

/-- Spectral spaces are sober. -/
theorem sober [SpectralSpace X] : SoberSpace X := {}

/-- Spectral spaces are compact. -/
theorem compact [SpectralSpace X] : CompactSpace X := inferInstance

/-- The clopens in a Stone space give a compact open basis. -/
theorem of_stone (h : CompactSpace X ∧ T2Space X ∧ TotallyDisconnectedSpace X) :
    SpectralSpace X := by
  obtain ⟨_, _, _⟩ := h
  have : PrespectralSpace X := PrespectralSpace.of_isTopologicalBasis isTopologicalBasis_isClopen
    fun _ hu ↦ (show IsClopen _ from hu).isClosed.isCompact
  exact {}

end Spectral

/-- Two distinct origins belong to exactly the same regular open sets. -/
theorem WithOrigins.not_semiHausdorff {A I : Type*} [TopologicalSpace A] [T1Space A]
    {p : A} [(𝓝[≠] p).NeBot] [Nontrivial I] : ¬ SemiHausdorffSpace (WithOrigins A p I) := by
  obtain ⟨i, j, hn⟩ := exists_pair_ne I
  exact SemiHausdorffSpace.obstruction (closure_mem_nhds_origin i j) (origin_injective.ne hn)

/-- The line with distinct origins is not semi-Hausdorff. -/
theorem LineWithOrigins.not_semiHausdorff {I : Type*} [Nontrivial I] :
    ¬ SemiHausdorffSpace (LineWithOrigins I) := WithOrigins.not_semiHausdorff

/-- The doubled circle point has indistinguishable regular open neighbourhoods. -/
theorem CircleTwoOrigins.not_semiHausdorff : ¬ SemiHausdorffSpace CircleTwoOrigins :=
  WithOrigins.not_semiHausdorff

/-- The two endpoints are not distinguished by regular opens. -/
theorem Telophase.not_semiHausdorff : ¬ SemiHausdorffSpace Telophase :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_endpoint false true)
    (WithOrigins.origin_injective.ne (by decide))

/-- Every regular open containing the first endpoint contains the second. -/
theorem ModifiedTelophase.not_semiHausdorff : ¬ SemiHausdorffSpace ModifiedTelophase :=
  SemiHausdorffSpace.obstruction closure_mem_nhds_top (top_injective.ne (by decide))

/-- The two ordinal endpoints have the same regular open neighbourhoods. -/
theorem OmegaOnePlusOneDoubledEndpoint.not_semiHausdorff :
    ¬ SemiHausdorffSpace OmegaOnePlusOneDoubledEndpoint :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_top false true)
    (WithOrigins.origin_injective.ne (by decide))

/-- The two points over zero cannot be separated by regular opens. -/
theorem EverywhereDoubledLine.not_semiHausdorff : ¬ SemiHausdorffSpace EverywhereDoubledLine :=
  SemiHausdorffSpace.obstruction (closure_mem_nhds_pt 0) (by simp [pt_injective])

/-- Every regular open containing one infinity contains the other. -/
theorem ModifiedFort.not_semiHausdorff {A : Type*} [Infinite A] :
    ¬ SemiHausdorffSpace (ModifiedFort A) := by
  apply SemiHausdorffSpace.obstruction (x := infty false) (y := infty true) _ (by simp)
  intro U hu
  obtain ⟨_, hf⟩ := mem_nhds_infty_iff.mp hu
  have hinf : (some ⁻¹' U).Infinite := by simpa using hf.infinite_compl
  exact mem_nhds_infty_iff.mpr ⟨closure_mono (image_preimage_subset some U)
    (infty_mem_closure hinf true), hf.subset (compl_subset_compl.mpr
      (preimage_mono subset_closure))⟩

open scoped _root_.OnePoint

/-- Every neighbourhood of the added point in the rational compactification is dense. -/
theorem OpcRationals.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ℚ) :=
  SemiHausdorffSpace.of_dense_nhds (OnePoint.infty_ne_coe (0 : ℚ))
    (fun _ ↦ dense_of_mem_nhds_infty)

/-- The same dense-neighbourhood obstruction applies to the square. -/
theorem OpcRationalsSquare.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ℚ × OnePoint ℚ) :=
  SemiHausdorffSpace.of_dense_nhds (show ((∞ : OnePoint ℚ), (∞ : OnePoint ℚ)) ≠
    (((0 : ℚ) : OnePoint ℚ), ((0 : ℚ) : OnePoint ℚ)) by simp [Prod.ext_iff])
    (fun _ ↦ dense_of_mem_nhds_infty)

/-- A regular open containing infinity contains the base point of Arens–Fort space. -/
theorem OpcArensFort.not_semiHausdorff : ¬ SemiHausdorffSpace (OnePoint ArensFort) := by
  intro h
  obtain ⟨U, hu, hx, hy⟩ := h.out (OnePoint.infty_ne_coe ArensFort.basePoint)
  exact hy (basePoint_mem_of_isRegularOpen hu hx)

/-- All neighbourhoods of the extra point are dense. -/
theorem RealsCocountablePoint.not_semiHausdorff : ¬ SemiHausdorffSpace RealsCocountablePoint :=
  SemiHausdorffSpace.of_dense_nhds (ofReal_ne_infty 0).symm (fun _ ↦ dense_of_mem_nhds_infty)

/-- Every set in the strong ultrafilter topology is Gδ. -/
theorem StrongUltrafilter.gdeltaSpace : GDeltaSpace StrongUltrafilter := by
  have := totallySeparatedSpace
  constructor
  intro s _
  have ho : IsOpen (s ∪ range nat) := isOpen_iff.mpr fun F _ ↦
    mem_of_superset univ_mem fun n _ ↦ Or.inr (mem_range_self n)
  have hc : (range nat \ s).Countable := (countable_range _).mono sdiff_subset
  have he : s = (s ∪ range nat) ∩ (range nat \ s)ᶜ := by grind
  rw [he]
  exact ho.isGδ.inter hc.isGδ_compl

/-- If the second factor is countable, the vertical edge gives the countable closed set. -/
theorem not_pseudonormal_deleted_product [T1Space X] [T1Space Y] [Countable Y]
    {p : X} {q : Y} (hp : ∀ N : ℕ → Set X, (∀ n, N n ∈ 𝓝 p) → ∃ x, x ≠ p ∧ ∀ n, x ∈ N n)
    {y : ℕ → Y} (hyq : ∀ n, y n ≠ q) (hy : Tendsto y atTop (𝓝 q)) :
    ¬ PseudonormalSpace ({(p, q)}ᶜ : Set (X × Y)) := by
  intro h
  let D : Set (X × Y) := {(p, q)}ᶜ
  let f (n : ℕ) : X → D := fun x ↦ ⟨(x, y n), fun he ↦ hyq n (congrArg Prod.snd he)⟩
  have hf (n : ℕ) : Continuous (f n) := (continuous_id.prodMk continuous_const).subtype_mk _
  let A := {z : D | z.val.1 = p}
  let B := {z : D | z.val.2 = q}
  have ha : IsClosed A := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hb : IsClosed B := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hd : Disjoint A B := disjoint_left.mpr fun z h₁ h₂ ↦ z.property (Prod.ext h₁ h₂)
  have hc : A.Countable := by
    refine Set.Countable.mono ?_ (((countable_singleton p).prod (countable_univ (α := Y))).preimage
      (Subtype.val_injective (p := (· ∈ D))))
    exact fun _ hz ↦ ⟨hz, trivial⟩
  obtain ⟨U, V, hu, hv, hau, hbv, huv⟩ := h.out hc ha hb hd
  obtain ⟨x, hx, hxU⟩ := hp (fun n ↦ f n ⁻¹' U) fun n ↦
    (hu.preimage (hf n)).mem_nhds (hau (show f n p ∈ A from rfl))
  let g : Y → D := fun z ↦ ⟨(x, z), fun he ↦ hx (congrArg Prod.fst he)⟩
  have hg : Continuous g := (continuous_const.prodMk continuous_id).subtype_mk _
  obtain ⟨n, hn⟩ := (hy.eventually ((hv.preimage hg).mem_nhds
    (hbv (show g q ∈ B from rfl)))).exists
  exact disjoint_left.mp huv (hxU n) hn

/-- The right edge is countable and cannot be separated from the top edge. -/
theorem DeletedTychonoffPlank.not_pseudonormal : ¬ PseudonormalSpace DeletedTychonoffPlank :=
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  not_pseudonormal_deleted_product OmegaOnePlusOne.exists_ne_infty_forall_mem
    (fun n ↦ OnePoint.coe_ne_infty n) TychonoffPlank.tendsto_coe_nat_infty

/-- A closed copy of the deleted plank lies on each floor of the corkscrew. -/
theorem TychonoffCorkscrew.not_pseudonormal : ¬ PseudonormalSpace Space :=
  fun _ ↦ DeletedTychonoffPlank.not_pseudonormal
    (PseudonormalSpace.of_isClosedEmbedding (closedEmbedding_chart 0))

/-- The same deleted-product argument applies to the Thomas plank. -/
theorem ThomasPlank.not_pseudonormal : ¬ PseudonormalSpace ThomasPlank :=
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  not_pseudonormal_deleted_product FortSpaces.exists_ne_infty_forall_mem
    (fun n ↦ OnePoint.coe_ne_infty n) TychonoffPlank.tendsto_coe_nat_infty

/-- The rational part of the antidiagonal cannot be separated from the irrational part. -/
theorem SorgenfreyLine.not_pseudonormal_prod :
    ¬ PseudonormalSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro h
  apply not_separatedNhds_rat_irrational_antidiag
  refine h.out ?_ (isClosed_of_subset_antidiagonal (c := 0) fun _ hx ↦ hx.1)
    (isClosed_of_subset_antidiagonal (c := 0) fun _ hx ↦ hx.1) ?_
  · refine Set.Countable.mono ?_
      (countable_range (fun r : ℚ ↦ ((r : SorgenfreyLine), -(r : SorgenfreyLine))))
    rintro ⟨x, y⟩ ⟨he, q, hq⟩
    exact ⟨q, Prod.ext hq (by simpa [show (q : SorgenfreyLine) = x from hq] using
      (eq_neg_of_add_eq_zero_right he).symm)⟩
  · apply disjoint_left.mpr
    rintro ⟨x, y⟩ ⟨_, q, hq⟩ ⟨_, hi⟩
    exact hi.ne_rat q (by rw [← hq]; simp)

namespace Niemytzki

/-- Each subset of the closed discrete axis is closed. -/
theorem closed_of_subset_axis {s : Set Niemytzki} (hs : s ⊆ axis) : IsClosed s := by
  have he : s ⊆ range (Subtype.val : axis → Niemytzki) := by simpa using hs
  rw [← image_preimage_eq_of_subset he]
  exact isClosed_axis.isClosedMap_subtypeVal _ (isClosed_discrete _)

/-- The horizontal sections of disjoint separating open sets would make the rationals Gδ. -/
theorem not_pseudonormal : ¬ PseudonormalSpace Niemytzki := by
  intro h
  let A := range fun q : ℚ ↦ axisPt q
  have ha : A ⊆ axis := by
    rintro _ ⟨q, rfl⟩
    exact show (axisPt q).toPlane.2 = 0 by simp
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := h.out (countable_range _)
    (closed_of_subset_axis ha) (closed_of_subset_axis (sdiff_subset (s := axis) (t := A)))
    disjoint_sdiff_right
  let f (n : ℕ) (x : ℝ) := ofPlane (x, 1 / ((n : ℝ) + 1))
  have hf (n : ℕ) : Continuous (f n) := by
    apply continuous_iff_continuousAt.mpr
    intro x
    have hc : Continuous (fun a : ℝ ↦ (a, 1 / ((n : ℝ) + 1))) := by fun_prop
    exact (continuousAt_ofPlane (q := (x, 1 / ((n : ℝ) + 1))) (by dsimp; positivity)).comp
      (f := fun a : ℝ ↦ (a, 1 / ((n : ℝ) + 1))) hc.continuousAt
  have ht (x : ℝ) : Tendsto (fun n ↦ f n x) atTop (𝓝 (axisPt x)) :=
    ((continuous_ofPlane_vertical x).tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
  let W := ⋂ n, ⋃ m ≥ n, f m ⁻¹' U
  have hw : IsGδ W := IsGδ.iInter fun n ↦
    (isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ hu.preimage (hf m)).isGδ
  have hwd : Dense W := by
    apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
    rintro _ ⟨q, rfl⟩
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨m, hm, hmu⟩ := ((eventually_ge_atTop n).and
      ((ht q).eventually (hu.mem_nhds (hau (mem_range_self q))))).exists
    exact mem_iUnion₂.mpr ⟨m, hm, hmu⟩
  obtain ⟨x, hx, hi⟩ := (hwd.inter_of_Gδ hw IsGδ.setOfPred_irrational dense_irrational).nonempty
  have hxv : axisPt x ∈ V := by
    apply hbv
    refine ⟨show (axisPt x).toPlane.2 = 0 by simp, ?_⟩
    rintro ⟨q, hq⟩
    exact hi.ne_rat q (by simpa using congrArg (fun p ↦ (toPlane p).1) hq.symm)
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((ht x).eventually (hv.mem_nhds hxv))
  obtain ⟨m, hm, hmu⟩ := mem_iUnion₂.mp (mem_iInter.mp hx n)
  exact disjoint_left.mp hd hmu (hn m hm)

end Niemytzki

/-- Each nonempty closed set contains an interval of uncountably many points. -/
theorem InterlockingInterval.pseudonormal : PseudonormalSpace InterlockingInterval := by
  constructor
  intro s t hc hs _ _
  have he : s = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨n, hn, hxn⟩ := exists_mem_S x
    have hi : Ioo (n : ℝ) (n + 1) ⊆ toReal '' s := by
      rintro r ⟨h₁, h₂⟩
      let y := mk r n h₁ h₂
      refine ⟨y, ?_, rfl⟩
      have hxy : x ⤳ y := specializes_of_forall_mem fun m hm hy ↦ by
        obtain rfl := (mem_S_iff_eq (x := y) hn hm h₁ h₂).mp hy
        exact hxn
      exact closure_minimal (singleton_subset_iff.mpr hx) hs (specializes_iff_mem_closure.mp hxy)
    exact (Cardinal.Real.Ioo_countable_iff.mp (Set.Countable.mono hi (hc.image toReal))).not_gt
      (lt_add_one _)
  subst s
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, by simp⟩

/-- Distinct doubletons over the first coordinate are countable disjoint closed sets. -/
theorem CocountableTopology.double_not_pseudonormal {A : Type*} [Uncountable A] :
    ¬ PseudonormalSpace (CocountableTopology A × WithTopology Bool ⊤) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne A
  let f := of (X := A)
  let y := WithTopology.toTopology (⊤ : TopologicalSpace Bool) true
  have hc : ({f a} ×ˢ (univ : Set (WithTopology Bool ⊤))).Countable :=
    (countable_singleton _).prod countable_univ
  have hd : Disjoint ({f a} ×ˢ (univ : Set (WithTopology Bool ⊤))) ({f b} ×ˢ univ) :=
    disjoint_left.mpr fun z hz hz' ↦ hab
      (f.injective ((show z.1 = f a from hz.1).symm.trans hz'.1))
  obtain ⟨U, V, hu, hv, h₁, h₂, hdis⟩ := h.out hc (isClosed_singleton.prod isClosed_univ)
    (isClosed_singleton.prod isClosed_univ) hd
  have ne := nonempty_inter (hu.preimage (continuous_id.prodMk (continuous_const (y := y))))
    (hv.preimage (continuous_id.prodMk (continuous_const (y := y))))
    ⟨f a, h₁ ⟨rfl, trivial⟩⟩ ⟨f b, h₂ ⟨rfl, trivial⟩⟩
  obtain ⟨x, hx, hx'⟩ := ne
  exact disjoint_left.mp hdis hx hx'

/-- In the right order topology of a dense chain no nonempty proper open is compact. -/
theorem RightOrderTopologies.not_spectral {A : Type*} [LinearOrder A] [Nontrivial A]
    [DenselyOrdered A] : ¬ SpectralSpace (WithUpper A) := by
  intro h
  have : DenselyOrdered (WithUpper A) := ‹DenselyOrdered A›
  have : Nontrivial (WithUpper A) := ‹Nontrivial A›
  obtain ⟨a, b, hab⟩ := exists_pair_lt (WithUpper A)
  obtain ⟨U, ⟨ho, hc⟩, hb, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show b ∈ Ioi a from hab) isOpen_Ioi
  obtain ⟨x, hx, hm⟩ := hc.exists_isMinOn ⟨b, hb⟩ continuousOn_id
  have hn : U ≠ univ := fun he ↦ (lt_irrefl a) (hs (he.symm ▸ mem_univ a))
  obtain ⟨y, hy, he⟩ := (IsUpper.isOpen_iff_of_isUpperSet
    (IsUpper.isUpperSet_of_isOpen ho) hn).mp ho x hx (fun _ h ↦ hm h)
  obtain ⟨z, hz, hz'⟩ := exists_between hy
  exact (show (Ioo y x).Nonempty from ⟨z, hz, hz'⟩).ne_empty he

/-- A compact open neighbourhood of zero missing the right endpoint would have
a positive greatest coordinate, contradicting ordinary openness. -/
theorem OverlappingInterval.not_spectral : ¬ SpectralSpace OverlappingInterval := by
  intro h
  obtain ⟨U, ⟨ho, hc⟩, hz, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show zero ∈ {x | toReal x < 1} from (zero_lt_one : (0 : ℝ) < 1)) (isOpen_lt zero_lt_one)
  have bigger : ∀ x ∈ U, ∃ y ∈ U, toReal x < toReal y := by
    intro x hx
    have hxo := (ho.preimage continuous_ofIcc).mem_nhds
      (show toIcc x ∈ toIcc.symm ⁻¹' U by simpa)
    have hlt : toIcc x < ⟨1, by norm_num⟩ := show toReal x < 1 from hs hx
    obtain ⟨b, hb, hsub⟩ := exists_Ico_subset_of_mem_nhds hxo ⟨_, hlt⟩
    obtain ⟨z, hz, hzb⟩ := exists_between hb
    exact ⟨toIcc.symm z, hsub ⟨hz.le, hzb⟩, by
      change toIcc x < toIcc (toIcc.symm z)
      simpa using hz⟩
  let A := {x ∈ U | 0 < toReal x}
  obtain ⟨p, hp, hp0⟩ := bigger zero hz
  have : Nonempty A := ⟨⟨p, hp, hp0⟩⟩
  let V (a : A) := {x | toReal x < toReal a}
  have hv : U ⊆ ⋃ a, V a := by
    intro x hx
    by_cases ht : 0 < toReal x
    · obtain ⟨y, hy, hxy⟩ := bigger x hx
      exact mem_iUnion.mpr ⟨⟨y, hy, ht.trans hxy⟩, hxy⟩
    · exact mem_iUnion.mpr ⟨⟨p, hp, hp0⟩, (le_of_not_gt ht).trans_lt hp0⟩
  obtain ⟨a, ha⟩ := hc.elim_directed_cover V (fun a ↦ isOpen_lt a.property.2) hv (by
    intro a b
    rcases le_total (toReal a) (toReal b) with hab | hba
    · exact ⟨b, fun _ h ↦ lt_of_lt_of_le h hab, subset_rfl⟩
    · exact ⟨a, subset_rfl, fun _ h ↦ lt_of_lt_of_le h hba⟩)
  exact (lt_irrefl (toReal a)) (ha a.property.1)

namespace DeletedRadius

open DeletedDiscPlane

/-- A deleted-radius neighbourhood consists of an ordinary open set and its centre. -/
theorem gdeltaSpace : GDeltaSpace DeletedRadius := by
  have := hereditarilyLindelofSpace
  constructor
  intro s hs
  let B (p : DeletedRadius) (r : ℝ) : Set DeletedRadius :=
    DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) (toPlane p) r
  have hb (p : DeletedRadius) (r : ℝ) (hr : 0 < r) : p ∈ B p r :=
    ⟨_, mem_nbhd_self zero_notMem _ hr, rfl⟩
  have hg (p : DeletedRadius) (r : ℝ) (hr : 0 < r) : IsGδ (B p r)ᶜ := by
    let V := nbhd (Ioi (0 : ℝ)) (toPlane p) r \ {toPlane p}
    have he : B p r = insert p (toPlane ⁻¹' V) := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        by_cases h : y = toPlane p
        · exact Or.inl h
        · exact Or.inr ⟨hy, h⟩
      · rintro (rfl | hx)
        · exact hb _ _ hr
        · exact ⟨toPlane x, hx.1, rfl⟩
    rw [he, ← singleton_union, compl_union]
    exact isOpen_compl_singleton.isGδ.inter
      ((isOpen_nbhd_diff _ _).isClosed_compl.isGδ.preimage continuous_toPlane)
  have hcov (p : DeletedRadius) (hp : p ∈ sᶜ) : ∃ r > 0, B p r ⊆ sᶜ := hs.isOpen_compl p hp
  choose! r hr hsub using hcov
  obtain ⟨t, ht, hts, hst⟩ := (HereditarilyLindelofSpace.isLindelof sᶜ).elim_nhds_subcover
    (fun p ↦ B p (r p)) fun p hp ↦ (isOpen_nbhd add_notMem _ _).mem_nhds (hb p _ (hr p hp))
  have he : sᶜ = ⋃ p ∈ t, B p (r p) := Subset.antisymm hst (iUnion₂_subset fun p hp ↦
    hsub p (hts p hp))
  rw [← compl_compl s, he, compl_iUnion]
  simp_rw [compl_iUnion]
  exact IsGδ.biInter ht fun p hp ↦ hg p _ (hr p (hts p hp))

end DeletedRadius

/-- The finite-power theorem at two coordinates. -/
theorem SorgenfreyLine.gdeltaSpace_prod : GDeltaSpace (SorgenfreyLine × SorgenfreyLine) :=
  ⟨fun {_} h ↦ isGδ_of_isClosed_prod h⟩

/-- The countable-power version of the same theorem. -/
theorem SorgenfreyLine.gdeltaSpace_countable : GDeltaSpace (ℕ → SorgenfreyLine) :=
  ⟨fun {_} h ↦ SorgenfreyPower.isGδ_closed_countable _ h⟩

/-- A compact open basis is part of the spectral property. -/
theorem Spectral.prespectral [SpectralSpace X] : PrespectralSpace X := inferInstance

/-- Coherence supplies the finite-intersection condition on compact opens. -/
theorem Spectral.of_coherent [CompactSpace X] [SoberSpace X] [CoherentSpace X]
    [PrespectralSpace X] : SpectralSpace X where
  inter_isCompact := fun U V hu hc hv hd ↦
    CoherentSpace.isCompact_inter U V hc (IsOpen.isSaturated hu) hd (IsOpen.isSaturated hv)

/-- Open components are clopen. -/
theorem ConnectedQuasicomponents.of_openComponents (h : LocalHomotopy.OpenComponents X) :
    ConnectedQuasicomponents X := of_open (LocalHomotopy.components_iff.mp h)

/-- A clopen neighbourhood outside a component separates it from a given point. -/
theorem ConnectedQuasicomponents.of_zeroDimensional [ZeroDimensionalSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  obtain ⟨U, hu, hU, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show y ∈ (connectedComponent x)ᶜ from hy) isClosed_connectedComponent.isOpen_compl
  exact ⟨Uᶜ, (show IsClopen U from hu).compl, fun hx ↦ hs hx mem_connectedComponent,
    not_not.mpr hU⟩

/-- Every closed set is open in a Gδ P-space. -/
theorem GDeltaSpace.partition [GDeltaSpace X] [PSpace X] : PartitionTopologySpace X :=
  ⟨fun _ ho ↦ isOpen_compl_iff.mp (isOpen_of_isGδ (out ho.isClosed_compl))⟩

/-- Apply the closed Gδ criterion for countable metacompactness. -/
theorem GDeltaSpace.countablyMetacompact [GDeltaSpace X] : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ out h

/-- Use a closed neighbourhood around each point before choosing a network element,
then unite all closures contained in the open set, one locally finite family at a time. -/
theorem GDeltaSpace.of_network [RegularSpace X] [SigmaLocallyFiniteNetwork X] : GDeltaSpace X := by
  constructor
  intro s hs
  obtain ⟨N, hn, hlf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let C (n : ℕ) := ⋃ a : {a : N n // closure (a : Set X) ⊆ sᶜ}, closure (a.val : Set X)
  have hc (n : ℕ) : IsClosed (C n) :=
    ((hlf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have he : sᶜ = ⋃ n, C n := by
    refine Subset.antisymm ?_ (iUnion_subset fun n ↦ iUnion_subset fun a ↦ a.property)
    intro x hx
    obtain ⟨V, hv, hvc, hvs⟩ := exists_mem_nhds_isClosed_subset (hs.isOpen_compl.mem_nhds hx)
    obtain ⟨A, ha, hxa, hav⟩ := hn x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
    obtain ⟨n, hna⟩ := mem_iUnion.mp ha
    have hcl := (closure_minimal (hav.trans interior_subset) hvc).trans hvs
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨⟨⟨A, hna⟩, hcl⟩, subset_closure hxa⟩⟩
  rw [← compl_compl s, he, compl_iUnion]
  exact IsGδ.iInter fun n ↦ (hc n).isOpen_compl.isGδ

/-- Intersect the countably many open neighbourhoods of the second closed set. -/
theorem PseudonormalSpace.of_regular_pSpace [RegularSpace X] [PSpace X] : PseudonormalSpace X := by
  constructor
  intro s t hs _ ht hd
  have : Countable s := hs.to_subtype
  have h (x : s) : SeparatedNhds ({x.val} : Set X) t := by
    rw [separatedNhds_iff_disjoint, nhdsSet_singleton]
    exact (RegularSpace.regular ht (disjoint_left.mp hd x.property)).symm
  choose U V hu hv hx hv' hd' using h
  refine ⟨⋃ x, U x, ⋂ x, V x, isOpen_iUnion hu,
    isOpen_of_isGδ (IsGδ.iInter_of_isOpen hv), fun x hxs ↦ mem_iUnion.mpr
      ⟨⟨x, hxs⟩, hx _ rfl⟩, subset_iInter hv', disjoint_left.mpr ?_⟩
  intro x hxU hxV
  obtain ⟨a, ha⟩ := mem_iUnion.mp hxU
  exact disjoint_left.mp (hd' a) ha (mem_iInter.mp hxV a)

namespace NestedRectangles

/-- A continuous coordinate constant on each rectangle, with value one on the two lines. -/
noncomputable def level (p : NestedRectangles) : ℝ :=
  max |p.val.1| (|p.val.2| / (|p.val.2| + 1))

private theorem continuous_level : Continuous level := by
  unfold level
  exact (continuous_fst.comp continuous_subtypeVal).abs.max
    ((continuous_snd.comp continuous_subtypeVal).abs.div
      ((continuous_snd.comp continuous_subtypeVal).abs.add continuous_const) fun x ↦ by
        dsimp
        positivity)

private theorem level_mem (p : NestedRectangles) : level p ∈ widths := by
  have h := (Set.ext_iff.mp nestedRectangles_eq p.val).mp p.property
  unfold level
  rcases h with ⟨h₁, h₂⟩ | ⟨⟨n, hn⟩, h₂⟩
  · rw [max_eq_left ((div_le_iff₀ (by positivity)).mpr (by linarith))]
    exact h₁
  · rw [max_eq_right ((le_div_iff₀ (by positivity)).mpr h₂), ← hn]
    exact Or.inr ⟨n, by unfold halfWidth; ring⟩

private def minusOne : NestedRectangles := ⟨(-1, 0), Or.inl (by simp)⟩

private theorem different_components : minusOne ∉ connectedComponent one := by
  intro h
  have hc := isPreconnected_connectedComponent (x := one)
  have hx : 0 ∈ (fun p : NestedRectangles ↦ p.val.1) '' connectedComponent one :=
    hc.intermediate_value h mem_connectedComponent
      (continuous_fst.comp continuous_subtypeVal).continuousOn
      (show (0 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)
  obtain ⟨p, hp, hp₀⟩ := hx
  have hl : level p < 1 := by
    change p.val.1 = 0 at hp₀
    rw [level, hp₀, abs_zero]
    exact max_lt zero_lt_one ((div_lt_one (by positivity)).mpr (lt_add_one _))
  have he : level one = 1 := by norm_num [level, one]
  have hi : Ioo (level p) 1 ⊆ widths := by
    rw [← he]
    refine Ioo_subset_Icc_self.trans ((hc.intermediate_value hp mem_connectedComponent
      continuous_level.continuousOn).trans ?_)
    rintro _ ⟨z, _, rfl⟩
    exact level_mem z
  exact (Cardinal.Real.Ioo_countable_iff.mp (Set.Countable.mono hi countable_widths)).not_gt hl

private noncomputable def side (n : ℕ) (x : ℝ) (hx : |x| = halfWidth n)
    (t : Icc (0 : ℝ) ((n : ℝ) + 1)) : NestedRectangles :=
  ⟨(x, t), Or.inr (mem_iUnion.mpr ⟨n, Or.inl ⟨hx,
    show |t.val| ≤ (n : ℝ) + 1 by rw [abs_of_nonneg t.property.1]; exact t.property.2⟩⟩)⟩

private noncomputable def across (n : ℕ) (t : Icc (-halfWidth n) (halfWidth n)) :
    NestedRectangles :=
  ⟨(t, (n : ℝ) + 1), Or.inr (mem_iUnion.mpr ⟨n, Or.inr
    ⟨abs_of_nonneg (by dsimp; positivity), abs_le.mpr t.property⟩⟩)⟩

private noncomputable def right (n : ℕ) : NestedRectangles := ⟨_, side_mem n⟩

private noncomputable def left (n : ℕ) : NestedRectangles :=
  side n (-halfWidth n) (by rw [abs_neg, abs_of_pos (halfWidth_pos n)]) ⟨0, le_rfl, by positivity⟩

private theorem side_iff {U : Set NestedRectangles} (hu : IsClopen U) (n : ℕ) :
    right n ∈ U ↔ left n ∈ U := by
  have ht (x : ℝ) (hx : |x| = halfWidth n) :
      side n x hx ⟨0, le_rfl, by positivity⟩ ∈ U ↔
      side n x hx ⟨(n : ℝ) + 1, by positivity, le_rfl⟩ ∈ U := by
    have hc : Continuous (side n x hx) :=
      (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    have : PreconnectedSpace (Icc (0 : ℝ) ((n : ℝ) + 1)) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    have h := hu.preimage hc
    change (⟨_, le_rfl, by positivity⟩ : Icc (0 : ℝ) ((n : ℝ) + 1)) ∈ side n x hx ⁻¹' U ↔
      (⟨_, by positivity, le_rfl⟩ : Icc (0 : ℝ) ((n : ℝ) + 1)) ∈ side n x hx ⁻¹' U
    constructor
    · intro hp
      rw [h.eq_univ ⟨_, hp⟩]
      trivial
    · intro hp
      rw [h.eq_univ ⟨_, hp⟩]
      trivial
  have : PreconnectedSpace (Icc (-halfWidth n) (halfWidth n)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  have hle : -halfWidth n ≤ halfWidth n := neg_le_self (halfWidth_pos n).le
  have hc : Continuous (across n) :=
    (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have h := hu.preimage hc
  refine (ht _ (abs_of_pos (halfWidth_pos n))).trans (Iff.trans ?_
    (ht (-halfWidth n) (by rw [abs_neg, abs_of_pos (halfWidth_pos n)])).symm)
  change (⟨_, hle, le_rfl⟩ : Icc (-halfWidth n) (halfWidth n)) ∈ across n ⁻¹' U ↔
    (⟨_, le_rfl, hle⟩ : Icc (-halfWidth n) (halfWidth n)) ∈ across n ⁻¹' U
  constructor
  · intro hp
    rw [h.eq_univ ⟨_, hp⟩]
    trivial
  · intro hp
    rw [h.eq_univ ⟨_, hp⟩]
    trivial

/-- The two lines cannot be separated by a clopen: the rectangles link
their neighbourhoods, but the lines belong to different components. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents NestedRectangles := by
  intro h
  obtain ⟨U, hu, hr, hl⟩ := h.out different_components
  have h₁ : Tendsto right atTop (𝓝 one) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  have h₂ : Tendsto left atTop (𝓝 minusOne) :=
    tendsto_subtype_rng.mpr (tendsto_halfWidth.neg.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, hn, hn'⟩ := ((h₁.eventually (hu.isOpen.mem_nhds hr)).and
    (h₂.eventually (hu.isClosed.isOpen_compl.mem_nhds hl))).exists
  exact hn' ((side_iff hu n).mp hn)

end NestedRectangles

/-- Compact saturated sets are intersections of compact open supersets.
Intersecting two such families gives a filtered intersection of compact opens. -/
theorem Spectral.coherent [h : SpectralSpace X] : CoherentSpace X := by
  have := sober (X := X)
  have := wellFilteredSpace_of_soberSpace (X := X)
  constructor
  intro K L hk hks hl hls
  let F := {U : Set X | IsOpen U ∧ IsCompact U ∧ K ∩ L ⊆ U}
  have hne : F.Nonempty := ⟨univ, isOpen_univ, isCompact_univ, subset_univ _⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    intro A ha B hb
    exact ⟨A ∩ B, ⟨ha.1.inter hb.1, h.inter_isCompact A B ha.1 ha.2.1 hb.1 hb.2.1,
      subset_inter ha.2.2 hb.2.2⟩, inter_subset_left, inter_subset_right⟩
  have hs (A : Set X) (hac : IsCompact A) (ha : IsSaturated A) (hsub : K ∩ L ⊆ A) :
      ⋂₀ F ⊆ A := by
    apply Subset.trans _ (show saturation A ⊆ A from ha.subset)
    refine subset_sInter fun W hw ↦ ?_
    obtain ⟨U, hu, ho, hau, huw⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
      hac hw.1 hw.2
    exact (sInter_subset_of_mem (show U ∈ F from ⟨ho, hu, hsub.trans hau⟩)).trans huw
  have he : K ∩ L = ⋂₀ F := Subset.antisymm (subset_sInter fun _ h ↦ h.2.2)
    (subset_inter (hs K hk hks inter_subset_left) (hs L hl hls inter_subset_right))
  rw [he]
  exact (isCompact_and_isSaturated_sInter_of_wellFiltered hne hd fun _ hu ↦
    ⟨hu.2.1, IsOpen.isSaturated hu.1⟩).1

/-- Products inherit clopen separation of distinct components. -/
theorem ConnectedQuasicomponents.prod [ConnectedQuasicomponents X] [ConnectedQuasicomponents Y] :
    ConnectedQuasicomponents (X × Y) := by
  constructor
  rintro ⟨x, y⟩ ⟨a, b⟩ hn
  rw [connectedComponent_prod, mem_prod] at hn
  rcases not_and_or.mp hn with h | h
  · obtain ⟨U, hu, hx, ha⟩ := out h
    exact ⟨_, hu.preimage continuous_fst, hx, ha⟩
  · obtain ⟨V, hv, hy, hb⟩ := out h
    exact ⟨_, hv.preimage continuous_snd, hy, hb⟩

/-- A nonempty product has connected quasicomponents exactly when its factors do. -/
theorem ConnectedQuasicomponents.prod_iff [Nonempty X] [Nonempty Y] :
    ConnectedQuasicomponents (X × Y) ↔ ConnectedQuasicomponents X ∧ ConnectedQuasicomponents Y := by
  refine ⟨fun h ↦ ⟨⟨?_⟩, ⟨?_⟩⟩, fun ⟨_, _⟩ ↦ prod⟩
  · intro x a ha
    let y := Classical.arbitrary Y
    have hn : (a, y) ∉ connectedComponent (x, y) :=
      fun he ↦ ha (continuous_fst.mapsTo_connectedComponent (x, y) he)
    obtain ⟨U, hu, hx, ha⟩ := out hn
    exact ⟨_, hu.preimage (isInducing_prodMkLeft y).continuous, hx, ha⟩
  · intro y b hb
    let x := Classical.arbitrary X
    have hn : (x, b) ∉ connectedComponent (x, y) :=
      fun he ↦ hb (continuous_snd.mapsTo_connectedComponent (x, y) he)
    obtain ⟨V, hv, hy, hb⟩ := out hn
    exact ⟨_, hv.preimage (isInducing_prodMkRight x).continuous, hy, hb⟩

/-- Restrict to the copies of the factors in a nonempty product. -/
theorem GDeltaSpace.factors [Nonempty X] [Nonempty Y] [GDeltaSpace (X × Y)] :
    GDeltaSpace X ∧ GDeltaSpace Y :=
  ⟨of_isInducing (isInducing_prodMkLeft (Classical.arbitrary Y)),
    of_isInducing (isInducing_prodMkRight (Classical.arbitrary X))⟩

/-- In a hyperconnected pseudonormal space, every closed point is focal. -/
theorem PseudonormalSpace.not_of_hyperconnected [PreirreducibleSpace X] [HasClosedPoint X]
    (hn : ¬ HasFocalPoint X) : ¬ PseudonormalSpace X := by
  intro h
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  apply hn
  refine ⟨x, fun y ↦ specializes_iff_mem_closure.mpr (by_contra fun hy ↦ ?_)⟩
  obtain ⟨U, V, hu, hv, hxu, hyv, hd⟩ := h.out (countable_singleton x) hx isClosed_closure
    (disjoint_singleton_left.mpr hy)
  obtain ⟨z, hz, hz'⟩ := (hu.dense ⟨x, hxu rfl⟩).inter_open_nonempty V hv
    ⟨y, hyv (subset_closure (mem_singleton y))⟩
  exact disjoint_left.mp hd hz' hz

/-- A discrete subspace of a T₁ Gδ space is a countable union of closed discrete sets. -/
theorem GDeltaSpace.countableSpread [GDeltaSpace X] [T1Space X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : CountableSpread X := by
  constructor
  intro D hd
  obtain ⟨U, F, hu, hf, hD⟩ := hd.isLocallyClosed
  obtain ⟨V, hv, heq⟩ := isGδ_iff_eq_iInter_nat.mp (out hu.isClosed_compl)
  have hcov : D = ⋃ n, (V n)ᶜ ∩ F := by
    rw [hD, ← compl_compl U, heq, compl_iInter, iUnion_inter]
  rw [hcov]
  exact countable_iUnion fun n ↦ countableExtent_iff.mp he _ ((hv n).isClosed_compl.inter hf)
    (hd.mono (hcov.symm ▸ subset_iUnion (fun k ↦ (V k)ᶜ ∩ F) n))

private theorem GDeltaSpace.product_second_right [GDeltaSpace X] [GDeltaSpace Y]
    [SecondCountableTopology Y] : GDeltaSpace (X × Y) :=
  ⟨fun {_} hf ↦ isGδ_closed_prod_of_secondCountable_right (fun _ h ↦ out h)
    (fun _ h ↦ out h) hf⟩

/-- A second countable factor permits countably many open rectangles. -/
theorem GDeltaSpace.product_second :
    (GDeltaSpace X → GDeltaSpace Y → SecondCountableTopology Y → GDeltaSpace (X × Y)) ∧
    (GDeltaSpace X → GDeltaSpace Y → SecondCountableTopology X → GDeltaSpace (X × Y)) := by
  exact ⟨fun _ _ _ ↦ product_second_right,
    fun _ _ _ ↦ (invariant (Homeomorph.prodComm X Y)).mpr product_second_right⟩

end TopologyByExample

end
end _Consolidated_007
