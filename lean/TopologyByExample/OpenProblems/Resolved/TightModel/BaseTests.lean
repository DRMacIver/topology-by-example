/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Small

/-!
# Small sequentially compact spaces in terms of a basis

We use the discrete-subspace conclusion of the revised Dow–Tall argument.
All the topological assumptions and the desired conclusion can be tested
on a single basis, including convergence of arbitrary subsequences.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SmallCompact


open Set Filter Topology TopologicalSpace

variable {X : Type}

/-- The family covers the space. -/
def Covers (B : Set (Set X)) : Prop := ∀ x, ∃ U ∈ B, x ∈ U

/-- Finite intersections admit basic refinements. -/
def Refines (B : Set (Set X)) : Prop :=
  ∀ U ∈ B, ∀ V ∈ B, ∀ x ∈ U, x ∈ V → ∃ W ∈ B, x ∈ W ∧ W ⊆ U ∧ W ⊆ V

/-- Separation of points by disjoint basic sets. -/
def Separates (B : Set (Set X)) : Prop :=
  ∀ x y : X, x ≠ y → ∃ U ∈ B, x ∈ U ∧ ∃ V ∈ B, y ∈ V ∧ ∀ z ∈ U, z ∉ V

/-- Shrinking a basic neighbourhood to one with closure inside it. -/
def Shrinks (B : Set (Set X)) : Prop :=
  ∀ U ∈ B, ∀ x ∈ U, ∃ V ∈ B, x ∈ V ∧
    ∀ y : X, y ∉ U → ∃ W ∈ B, y ∈ W ∧ ∀ z ∈ V, z ∉ W

/-- Every set isolated by basic open sets is countable. -/
def Thin (B : Set (Set X)) : Prop :=
  ∀ A : Set X, (∀ x ∈ A, ∃ U ∈ B, x ∈ U ∧ ∀ y ∈ A, y ∈ U → y = x) → A.Countable

/-- Convergence of a subsequence tested on the basis. -/
def Subsequence (B : Set (Set X)) : Prop :=
  ∀ f : ℕ → X, ∃ x, ∃ r : ℕ → ℕ, StrictMono r ∧
    ∀ U ∈ B, x ∈ U → ∃ m : ℕ, ∀ n, m < n → f (r n) ∈ U

/-- Compactness tested only on subfamilies of the basis. -/
def Subcover (B : Set (Set X)) : Prop :=
  ∀ F ⊆ B, Covers F → ∃ D ⊆ F, D.Finite ∧ Covers D

/-- The two basic tests make a basis in the generated topology. -/
theorem generated {B : Set (Set X)} (hc : Covers B) (hr : Refines B) :
    @IsTopologicalBasis X (generateFrom B) B := by
  let : TopologicalSpace X := generateFrom B
  refine ⟨fun U hu V hv x hx ↦ ?_, eq_univ_of_forall fun x ↦ mem_sUnion.mpr (hc x), rfl⟩
  obtain ⟨W, hw, hxw, hwu, hwv⟩ := hr U hu V hv x hx.1 hx.2
  exact ⟨W, hw, hxw, subset_inter hwu hwv⟩

variable [TopologicalSpace X] {B : Set (Set X)} (hb : IsTopologicalBasis B)
include hb

/-- A topological basis passes the two basic tests. -/
theorem basic : Covers B ∧ Refines B := by
  refine ⟨fun x ↦ mem_sUnion.mp (hb.sUnion_eq.symm ▸ mem_univ x),
    fun U hu V hv x hxu hxv ↦ ?_⟩
  obtain ⟨W, hw, hxw, h⟩ := hb.exists_subset_inter U hu V hv x ⟨hxu, hxv⟩
  exact ⟨W, hw, hxw, h.trans inter_subset_left, h.trans inter_subset_right⟩

/-- Basic Hausdorff separation. -/
theorem separates_iff : Separates B ↔ T2Space X := by
  constructor
  · intro h
    apply (t2Space_iff X).mpr
    intro x y hxy
    obtain ⟨U, hu, hx, V, hv, hy, h⟩ := h x y hxy
    exact ⟨U, V, hb.isOpen hu, hb.isOpen hv, hx, hy, disjoint_left.mpr fun z ↦ h z⟩
  intro h x y hxy
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨W, hw, hxw, hwu⟩ := hb.exists_subset_of_mem_open hx hu
  obtain ⟨Z, hz, hyz, hzv⟩ := hb.exists_subset_of_mem_open hy hv
  exact ⟨W, hw, hxw, Z, hz, hyz, fun _ h₁ h₂ ↦ disjoint_left.mp hd (hwu h₁) (hzv h₂)⟩

/-- Basic regularity. -/
theorem shrinks_iff : Shrinks B ↔ RegularSpace X := by
  constructor
  · intro h
    apply RegularSpace.of_exists_mem_nhds_isClosed_subset
    intro x A ha
    obtain ⟨U, hu, hx, hua⟩ := hb.mem_nhds_iff.mp ha
    obtain ⟨V, hv, hxv, hsep⟩ := h U hu x hx
    refine ⟨closure V, mem_of_superset ((hb.isOpen hv).mem_nhds hxv) subset_closure,
      isClosed_closure, fun y hy ↦ hua ?_⟩
    by_contra hn
    obtain ⟨W, hw, hyw, hd⟩ := hsep y hn
    obtain ⟨z, hzw, hzv⟩ := mem_closure_iff.mp hy W (hb.isOpen hw) hyw
    exact hd z hzv hzw
  intro h U hu x hx
  obtain ⟨A, ha, hc, hau⟩ := exists_mem_nhds_isClosed_subset ((hb.isOpen hu).mem_nhds hx)
  obtain ⟨V, hv, hxv, hva⟩ := hb.mem_nhds_iff.mp ha
  refine ⟨V, hv, hxv, fun y hy ↦ ?_⟩
  have hy' : y ∈ Aᶜ := fun h ↦ hy (hau h)
  obtain ⟨W, hw, hyw, hwc⟩ := hb.exists_subset_of_mem_open hy' hc.isOpen_compl
  exact ⟨W, hw, hyw, fun _ hz hzw ↦ hwc hzw (hva hz)⟩

/-- Basic isolation detects countable spread. -/
theorem thin_iff : Thin B ↔ CountableSpread X := by
  constructor
  · intro h
    refine ⟨fun A ha ↦ h A fun x hx ↦ ?_⟩
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp ha x hx
    have hxu : x ∈ U := (show x ∈ U ∩ A by rw [he]; exact rfl).1
    obtain ⟨V, hv, hxv, hvu⟩ := hb.exists_subset_of_mem_open hxu hu
    exact ⟨V, hv, hxv, fun y hy hyv ↦ he.subset ⟨hvu hyv, hy⟩⟩
  intro h A ha
  refine CountableSpread.out A (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_)
  obtain ⟨U, hu, hxU, h⟩ := ha x hx
  exact ⟨U, hb.isOpen hu, Subset.antisymm (fun y hy ↦ h y hy.2 hy.1)
    (singleton_subset_iff.mpr ⟨hxU, hx⟩)⟩

/-- Testing eventual containment in basic sets suffices for subsequences. -/
theorem subsequence_iff : Subsequence B ↔ SeqCompactSpace X := by
  constructor
  · intro h
    refine ⟨fun {f} _ ↦ ?_⟩
    obtain ⟨x, r, hr, h⟩ := h f
    refine ⟨x, mem_univ _, r, hr, hb.nhds_hasBasis.tendsto_right_iff.mpr ?_⟩
    rintro U ⟨hu, hx⟩
    obtain ⟨m, hm⟩ := h U hu hx
    exact eventually_atTop.mpr ⟨m+1, fun n hn ↦ hm n hn⟩
  intro h f
  obtain ⟨x, _, r, hr, ht⟩ := isSeqCompact_univ (X := X) (x := f) (fun _ ↦ mem_univ _)
  refine ⟨x, r, hr, fun U hu hx ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hb.nhds_hasBasis.tendsto_right_iff.mp ht U ⟨hu, hx⟩)
  exact ⟨m, fun n hn ↦ hm n hn.le⟩

/-- A finite subcover for every cover by basic opens suffices for compactness. -/
theorem subcover_iff : Subcover B ↔ CompactSpace X := by
  classical
  constructor
  · intro h
    apply isCompact_univ_iff.mp
    apply isCompact_iff_finite_subcover.mpr
    intro I V hv hc
    let F := {U ∈ B | ∃ i, U ⊆ V i}
    have hf : Covers F := by
      intro x
      obtain ⟨i, hx⟩ := mem_iUnion.mp (hc (mem_univ x))
      obtain ⟨U, hu, hx, hs⟩ := hb.exists_subset_of_mem_open hx (hv i)
      exact ⟨U, ⟨hu, i, hs⟩, hx⟩
    obtain ⟨D, hD, hd, hcov⟩ := h F (fun _ h ↦ h.1) hf
    choose f hsub using fun U : D ↦ (hD U.property).2
    have := hd.to_subtype
    refine ⟨(finite_range f).toFinset, fun x _ ↦ ?_⟩
    obtain ⟨U, hu, hx⟩ := hcov x
    exact mem_iUnion₂.mpr ⟨_, (finite_range f).mem_toFinset.mpr
      (mem_range_self (⟨U, hu⟩ : D)), hsub ⟨U, hu⟩ hx⟩
  intro h F hf hc
  obtain ⟨D, hd, hfin, hD⟩ := (isCompact_univ (X := X)).elim_finite_subcover_image
    (b := F) (c := id) (fun _ h ↦ hb.isOpen (hf h)) (fun x _ ↦ by
      simpa only [mem_iUnion, exists_prop, id_eq] using hc x)
  exact ⟨D, hd, hfin, fun x ↦ by
    simpa only [mem_iUnion, exists_prop, id_eq] using hD (mem_univ x)⟩

end TopologyByExample.Forcing.SmallCompact
