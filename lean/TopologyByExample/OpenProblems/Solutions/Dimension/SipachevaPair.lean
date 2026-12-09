/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.TreeRetract
public import TopologyByExample.OpenProblems.Solutions.Dimension.PartitionTopology
public import Mathlib.Topology.MetricSpace.PiNat

/-!
# Sipacheva's pair of Boolean groups

Let `C₁` be a space with a continuous injection `a : C₁ → ℕ → Bool` into the Cantor space, such
that `C₁` has a base of open sets that are closed for the tree of `a` (every point outside has a
cell disjoint from the set). Let `S₂` be any subset of the Cantor space, with the subspace
topology. Following Sipacheva (arXiv:2303.08878), put

* `G₁ = LinFreeBoolean C₁`, the free Boolean group with the linear topology; `C₁` is a retract of
  `G₁` (`continuous_retractionG₁`, `retractionG₁_ιLin`);
* `K = CantorFreeBoolean`, a σ-compact, second-countable, nonarchimedean Hausdorff group, and its
  subgroup `supportSubgroup S₂` of the elements supported in `S₂`; for nonempty `S₂`, `S₂` is a
  retract of that subgroup (`continuous_retractionS₂`, `retractionS₂_inclS₂`).

Hence `C₁ × S₂` is a retract of `G₁ × supportSubgroup S₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean

noncomputable section

namespace TopologyByExample.Dimension

universe u

/-! ### The Cantor space as a tree -/

theorem cell_id_eq_cylinder (n : ℕ) (x : ℕ → Bool) : cell id n x = PiNat.cylinder x n := rfl

theorem isOpen_cell_id (n : ℕ) (x : ℕ → Bool) : IsOpen (cell id n x) :=
  PiNat.isOpen_cylinder (fun _ => Bool) x n

theorem treeClosed_cell_id (m : ℕ) (x : ℕ → Bool) : TreeClosed id (cell id m x) := by
  intro y hy
  refine ⟨m, fun z hz hzx => hy ?_⟩
  rw [← cell_eq_of_mem hzx, cell_eq_of_mem hz]
  exact mem_cell_self m y

theorem exists_cell_id_subset {x : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : U ∈ 𝓝 x) :
    ∃ n, cell id n x ⊆ U := by
  obtain ⟨t, ⟨y, n, rfl⟩, hxt, htU⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => Bool)).mem_nhds_iff.1 hU
  refine ⟨n, ?_⟩
  rw [cell_eq_of_mem (a := id) hxt]
  exact htU

/-- The partition into a cylinder of level `m` and the maximal cells outside it is coarser than
the partition into the cylinders of level `m`. -/
theorem levelSetoid_le_gammaSetoid (m : ℕ) (x : ℕ → Bool) :
    levelSetoid m ≤ gammaSetoid id (treeClosed_cell_id m x) := by
  rw [Setoid.le_def]
  intro z y hzy
  have hzy' : z ∈ cell id m y := fun i hi => levelSetoid_rel_iff.1 hzy i hi
  rw [gammaSetoid_rel_iff]
  by_cases hy : y ∈ cell id m x
  · refine Or.inl ⟨hy, ?_⟩
    rw [← cell_eq_of_mem hy]
    exact hzy'
  · refine Or.inr ⟨hy, ?_⟩
    have hle : gammaLevel (treeClosed_cell_id m x) y ≤ m := by
      by_contra hlt
      push Not at hlt
      obtain ⟨v, hv, hvx⟩ := gammaLevel_min (treeClosed_cell_id m x) hy hlt
      apply hy
      rw [← cell_eq_of_mem hvx, cell_eq_of_mem hv]
      exact mem_cell_self m y
    exact cell_mono hle y hzy'

/-! ### The Cantor group and its support subgroups -/

/-- The elements of the Cantor group supported in `S`. -/
def supportSubgroup (S : Set (ℕ → Bool)) : Subgroup CantorFreeBoolean where
  carrier := {g | ∀ x ∈ support (g : FreeBoolean (ℕ → Bool)), x ∈ S}
  one_mem' := by
    intro x hx
    change x ∈ support (1 : FreeBoolean (ℕ → Bool)) at hx
    simp at hx
  mul_mem' := by
    intro g h hg hh x hx
    have := (mem_support_mul (g := (g : FreeBoolean (ℕ → Bool))) (h := h) (x := x)).1 hx
    by_cases hxg : x ∈ support (g : FreeBoolean (ℕ → Bool))
    · exact hg x hxg
    · exact hh x (by tauto)
  inv_mem' := by
    intro g hg
    have : g⁻¹ = g := inv_eq_self (X := ℕ → Bool) g
    rw [this]
    exact hg

/-- The tree retraction of the Cantor group onto the Cantor space. -/
def cantorRetraction (x₀ : ℕ → Bool) : CantorFreeBoolean → ℕ → Bool := treeRetraction id x₀

/-- The tree retraction of the Cantor group is continuous. -/
theorem continuous_cantorRetraction (x₀ : ℕ → Bool) : Continuous (cantorRetraction x₀) := by
  have hγ : ∀ (F : Set (ℕ → Bool)) (hF : F ∈ {F | ∃ m x, F = cell id m x}),
      (partitionSubgroup (gammaSetoid id
        (show TreeClosed id F by obtain ⟨m, x, rfl⟩ := hF; exact treeClosed_cell_id m x)) :
        Set (FreeBoolean (ℕ → Bool))) ∈ 𝓝 (1 : CantorFreeBoolean) := by
    rintro F ⟨m, x, rfl⟩
    refine Filter.mem_of_superset ((isOpen_cantor_partitionSubgroup m).mem_nhds
      (Subgroup.one_mem _)) ?_
    exact partitionSubgroup_mono (levelSetoid_le_gammaSetoid m x)
  exact continuous_treeRetraction (a := id) Function.injective_id x₀ isOpen_cell_id
    {F | ∃ m x, F = cell id m x}
    (fun F hF => by obtain ⟨m, x, rfl⟩ := hF; exact treeClosed_cell_id m x)
    (fun x U hU => by
      obtain ⟨n, hn⟩ := exists_cell_id_subset hU
      exact ⟨cell id n x, ⟨n, x, rfl⟩, mem_cell_self n x, hn⟩)
    (partTopology (Set.range levelSetoid)) (isTopologicalGroup_partTopology _) hγ
    (Filter.mem_of_superset ((isOpen_cantor_partitionSubgroup 0).mem_nhds (Subgroup.one_mem _))
      (partitionSubgroup_mono le_top))

variable {S₂ : Set (ℕ → Bool)}

/-- The inclusion of `S₂` into its support subgroup. -/
def inclS₂ (y : S₂) : supportSubgroup S₂ :=
  ⟨ιK y.val, fun x hx => by
    have : x ∈ support (ι (y.val)) := hx
    rw [support_ι, Finset.mem_singleton] at this
    rw [this]
    exact y.property⟩

theorem continuous_inclS₂ : Continuous (inclS₂ (S₂ := S₂)) :=
  (continuous_ιK.comp continuous_subtypeVal).subtype_mk _

/-- The retraction of the support subgroup onto `S₂`. -/
def retractionS₂ (x₀ : S₂) (g : supportSubgroup S₂) : S₂ :=
  ⟨cantorRetraction x₀.val g.val, by
    unfold cantorRetraction
    rcases treeRetraction_mem_support (a := id) x₀.val (g.val : FreeBoolean (ℕ → Bool)) with h | h
    · exact g.property _ h
    · rw [h]
      exact x₀.property⟩

theorem continuous_retractionS₂ (x₀ : S₂) : Continuous (retractionS₂ x₀) :=
  by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_cantorRetraction x₀.val).comp continuous_subtypeVal

theorem retractionS₂_inclS₂ (x₀ y : S₂) : retractionS₂ x₀ (inclS₂ y) = y :=
  Subtype.ext (treeRetraction_ι (a := id) x₀.val y.val)

/-! ### The group `G₁` -/

variable {C₁ : Type u} [TopologicalSpace C₁] {a : C₁ → ℕ → Bool}

theorem isOpen_cell_of_continuous (hac : Continuous a) (n : ℕ) (x : C₁) :
    IsOpen (cell a n x) :=
  (PiNat.isOpen_cylinder (fun _ => Bool) (a x) n).preimage hac

/-- A space with a continuous injection into the Cantor space is totally separated. -/
theorem totallySeparatedSpace_of_injective (ha : Function.Injective a) (hac : Continuous a) :
    TotallySeparatedSpace C₁ := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  have hne : a x ≠ a y := fun h => hxy (ha h)
  obtain ⟨i, hi⟩ : ∃ i, a x i ≠ a y i := by
    by_contra h
    push Not at h
    exact hne (funext h)
  refine ⟨{z | a z i = a x i}, ?_, rfl, hi.symm⟩
  have hc : Continuous fun z => a z i := (continuous_apply i).comp hac
  exact ⟨isClosed_eq hc continuous_const, (isOpen_discrete {a x i}).preimage hc⟩

/-- The retraction of `LinFreeBoolean C₁` onto `C₁`. -/
def retractionG₁ (a : C₁ → ℕ → Bool) (x₀ : C₁) : LinFreeBoolean C₁ → C₁ := treeRetraction a x₀

theorem continuous_retractionG₁ (ha : Function.Injective a) (hac : Continuous a) (x₀ : C₁)
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U) :
    Continuous (retractionG₁ a x₀) :=
  continuous_treeRetraction_linTopology ha x₀ (isOpen_cell_of_continuous hac) hbase

omit [TopologicalSpace C₁] in
theorem retractionG₁_ιLin (a : C₁ → ℕ → Bool) (x₀ x : C₁) : retractionG₁ a x₀ (ιLin x) = x :=
  treeRetraction_ι x₀ x

/-! ### The data needed from the spaces -/

/-- The properties of the spaces `C₁` and `S₂ ⊆ ℕ → Bool` used in Sipacheva's examples: `C₁` has
a coarser Cantor tree with a base of tree-closed open sets, all finite powers of `C₁` are
Lindelöf, and `C₁ × S₂` is not strongly zero-dimensional. (Sipacheva takes such spaces from
Charalambous's book; here they are supplied by Wage's example, `Wage.sipachevaSpaces_wage`.) -/
structure SipachevaSpaces (C₁ : Type u) [TopologicalSpace C₁] (S₂ : Set (ℕ → Bool)) : Prop where
  exists_tree : ∃ a : C₁ → ℕ → Bool, Function.Injective a ∧ Continuous a ∧
    ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U
  lindelofSpace_pi : ∀ n : ℕ, LindelofSpace (Fin n → C₁)
  not_stronglyZeroDimensional : ¬ OpenProblems.StronglyZeroDimensional (C₁ × S₂)

/-- An empty space is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_isEmpty {Y : Type*} [TopologicalSpace Y] [IsEmpty Y] :
    OpenProblems.StronglyZeroDimensional Y :=
  fun _ _ _ => ⟨0, Fin.elim0, fun j => j.elim0, Subsingleton.elim _ _⟩

end TopologyByExample.Dimension
