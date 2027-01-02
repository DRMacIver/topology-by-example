/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Branch
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Detecting λ′-sets by α₂ on a compactification

A countable set of missing branches yields convergent rows at infinity.
The branches meeting an α₂ witness infinitely often form a Gδ containing
that countable set but none of the labels. The λ-set property handles
labels already present. Thus pseudonormality before compactification
together with α₂ afterwards characterizes λ′-sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

/-- The Gδ separation formulation of the λ′ condition. -/
theorem lambdaPrime_iff_gdelta :
    LambdaPrime T ↔ ∀ C : Set Bits, C.Countable →
      ∃ G, IsGδ G ∧ C ⊆ G ∧ ∀ x ∈ T, x ∈ G → x ∈ C := by
  constructor
  · intro hl C hc
    obtain ⟨K, hk, hd, hcov⟩ := hl C hc
    refine ⟨⋂ n, (K n)ᶜ, IsGδ.iInter_of_isOpen fun n ↦ (hk n).isOpen_compl,
      fun x hx ↦ mem_iInter.mpr fun n ↦ disjoint_right.mp (hd n) hx,
      fun x hx h ↦ by_contra fun hn ↦ ?_⟩
    obtain ⟨n, hn'⟩ := hcov x hx hn
    exact mem_iInter.mp h n hn'
  intro h C hc
  obtain ⟨G, hg, hs, hm⟩ := h C hc
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ (hu n).isClosed_compl,
    fun n ↦ disjoint_right.mpr fun _ hx h' ↦ h' (mem_iInter.mp (hs hx) n),
    fun x hx hn ↦ ?_⟩
  exact not_forall.mp (mt mem_iInter.mpr (mt (hm x hx) hn))

/-- In particular a λ′-set is a λ-set. -/
theorem lambda_of_lambdaPrime (h : LambdaPrime T) : LambdaSet T := by
  intro S hs
  obtain ⟨G, hg, hc, h'⟩ := lambdaPrime_iff_gdelta.mp h _ (hs.image Subtype.val)
  have he : S = (Subtype.val : T → Bits) ⁻¹' G := by
    ext x
    refine ⟨fun hx ↦ hc (mem_image_of_mem _ hx), fun hx ↦ ?_⟩
    obtain ⟨z, hz, he⟩ := h' x.val x.property hx
    exact (show z = x from Subtype.ext he) ▸ hz
  rw [he]
  exact hg.preimage continuous_subtypeVal

/-- For a λ-set, a countable set of labels can be cut out by an
ambient Gδ. -/
private theorem internal (hl : LambdaSet T) (C : Set Bits) (hc : C.Countable) :
    ∃ G, IsGδ G ∧ ∀ x ∈ T, x ∈ G ↔ x ∈ C := by
  obtain ⟨U, hu, he⟩ := (hl ((Subtype.val : T → Bits) ⁻¹' C)
    (hc.preimage Subtype.val_injective)).eq_iInter_nat
  choose V hv hV using fun n ↦ isOpen_induced_iff.mp (hu n)
  refine ⟨⋂ n, V n, IsGδ.iInter_of_isOpen hv, fun x hx ↦ ?_⟩
  change x ∈ ⋂ n, V n ↔ (⟨x, hx⟩ : T) ∈ (Subtype.val : T → Bits) ⁻¹' C
  rw [he]
  simp only [mem_iInter, ← hV, mem_preimage]

/-- A countable family of missing branches is separated from all
present branches by the Gδ of paths meeting an α₂ witness infinitely. -/
theorem external (h : Space .two (branches T).compactum)
    {C : Set Bits} (hc : C.Countable) (hd : Disjoint C T) :
    ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G T := by
  rcases C.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, isOpen_empty.isGδ, Subset.rfl, empty_disjoint _⟩
  obtain ⟨c, rfl⟩ := hc.exists_eq_range hne
  let A := range (branches T).trace
  let s (n) := range (prefixCode (c n))
  have ha (n) : Avoids A (s n) := by
    rintro _ ⟨x, rfl⟩
    exact finite_inter_branch fun he ↦ disjoint_left.mp hd (mem_range_self n)
      (he.symm ▸ x.property)
  have hs := (Psi.space_iff_selects (branches T).almostDisjoint (converges_iff A)).mp h
  obtain ⟨B, -, -, -, hb, hB⟩ := hs s (fun n ↦ ⟨to_countable _, (branch (c n)).property,
    (converges_iff A _).mpr (ha n)⟩) (by simp)
  have h' : Avoids A B := (converges_iff A _).mp hb
  let U (m : ℕ) := {x : Bits | prefixCode x m ∈ B}
  have ho (m) : IsOpen (U m) := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    apply mem_of_superset ((PiNat.isOpen_cylinder (fun _ ↦ Bool) x m).mem_nhds
      (PiNat.self_mem_cylinder x m))
    exact fun y hy ↦ show prefixCode y m ∈ B from (branches.code_eq hy).symm ▸ hx
  refine ⟨⋂ j, ⋃ m ≥ j, U m,
    IsGδ.iInter_of_isOpen fun _ ↦ isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ ho m,
    ?_, disjoint_right.mpr fun x hx hG ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    refine mem_iInter.mpr fun j ↦ ?_
    obtain ⟨p, ⟨⟨m, rfl⟩, hp⟩, hne⟩ := (hB n).exists_notMem_finite
      ((finite_Iio j).image (prefixCode (c n)))
    exact mem_iUnion₂.mpr ⟨m, le_of_not_gt fun h' ↦ hne (mem_image_of_mem _ h'), hp⟩
  have hf := (h' _ (mem_range_self (⟨x, hx⟩ : T))).preimage (prefixCode_injective x).injOn
  obtain ⟨N, hN⟩ := hf.bddAbove
  obtain ⟨m, hm, hp⟩ := mem_iUnion₂.mp (mem_iInter.mp hG (N + 1))
  exact (Nat.not_succ_le_self N) (hm.trans (hN (a := m) ⟨hp, mem_range_self m⟩))

/-- A λ-set is λ′ if it can be separated from every countable
family of missing paths. -/
theorem lambdaPrime_of_external (hl : LambdaSet T)
    (h : ∀ C : Set Bits, C.Countable → Disjoint C T →
      ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G T) : LambdaPrime T := by
  refine lambdaPrime_iff_gdelta.mpr fun C hc ↦ ?_
  obtain ⟨G, hg, hG⟩ := internal hl C hc
  obtain ⟨H, hh, hs, hd⟩ := h _ (hc.mono sdiff_subset)
    (disjoint_sdiff_left (s := T) (t := C))
  refine ⟨G ∪ H, hg.union hh, fun x hx ↦ ?_, fun x hx h' ↦ ?_⟩
  · by_cases h' : x ∈ T
    · exact .inl ((hG x h').mpr hx)
    exact .inr (hs ⟨hx, h'⟩)
  exact (hG x hx).mp (h'.resolve_right (disjoint_right.mp hd hx))

/-- For λ-sets the exact threshold for α₂ is the λ′ condition. -/
theorem two_iff (hl : LambdaSet T) :
    Space .two (branches T).compactum ↔ LambdaPrime T :=
  ⟨fun h ↦ lambdaPrime_of_external hl (fun _ ↦ external h), two_of_lambdaPrime⟩

/-- A purely topological test for λ′-sets of Cantor labels. -/
theorem lambdaPrime_iff_pseudonormal_two :
    LambdaPrime T ↔ PseudonormalSpace (branches T).Space ∧ Space .two (branches T).compactum := by
  rw [branches.pseudonormalSpace_iff]
  exact ⟨fun h ↦ ⟨lambda_of_lambdaPrime h, two_of_lambdaPrime h⟩,
    fun h ↦ (two_iff h.1).mp h.2⟩

end TopologyByExample.Alpha.Branch
