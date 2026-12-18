/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.LocallyConstant.Algebra
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.SparseTwin025
import all TopologyByExample.Spaces.SparseTwin025
public import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RigidCompactCombAttachment
public import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.SparseTwin091
public import TopologyByExample.Theorems.TinyBundle017
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Sweep29`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Sweep29ACompactT1.lean
section _Consolidated_001


/-!
# Homeomorphisms of the compact T₁ grid space

Facts about the homeomorphisms of `Spaces.CompactT1NonCompactOpenHomeoSpace.Point`, the grid
`ℕ × ℤ` of isolated points with two added points `apex` (whose neighbourhoods contain all but
finitely many points of the half grid `ℕ × ℕ`) and `infinity` (whose neighbourhoods are cofinite):

* `homeomorph_infinity`, `homeomorph_apex`: every homeomorphism fixes `infinity` (the only point
  all of whose neighbourhoods are cofinite) and `apex` (the only other non-isolated point);
* `swapHomeo`: exchanging two grid points is a homeomorphism;
* `motion`: translating one row by one step is a homeomorphism of infinite order.

Short arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

open Set TopologyByExample TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point

/-- The open sets of the grid space. -/
theorem isOpen_iff {U : Set Point} :
    IsOpen U ↔ (infinity ∈ U → Uᶜ.Finite) ∧ (apex ∈ U → (half \ U).Finite) :=
  Iff.rfl

/-- The complement of the half grid is infinite. -/
theorem infinite_compl_half : (halfᶜ : Set Point).Infinite := by
  have : Set.Infinite (range fun k : ℕ ↦ cell 0 (-(k : ℤ) - 1)) :=
    infinite_range_of_injective fun a b h ↦ by simp at h; omega
  refine this.mono ?_
  rintro _ ⟨k, rfl⟩
  change ¬(0 ≤ -(k : ℤ) - 1)
  omega

/-- The half grid minus a finite set is infinite. -/
theorem infinite_half_diff (F : Set Point) (hF : F.Finite) : (half \ F).Infinite := by
  have : Set.Infinite (range fun k : ℕ ↦ cell 0 (k : ℤ)) :=
    infinite_range_of_injective fun a b h ↦ by simpa only [cell.injEq, Nat.cast_inj,
        true_and] using h
  have hsub : range (fun k : ℕ ↦ cell 0 (k : ℤ)) ⊆ half := by
    rintro _ ⟨k, rfl⟩
    change (0 : ℤ) ≤ k
    omega
  exact fun h ↦ this ((h.union hF).subset fun x hx ↦
    (em (x ∈ F)).elim Or.inr fun hxF ↦ Or.inl ⟨hsub hx, hxF⟩)

/-- Grid points are isolated. -/
theorem isOpen_singleton_cell (i : ℕ) (j : ℤ) : IsOpen ({cell i j} : Set Point) :=
  ⟨fun h ↦ by simp at h, fun h ↦ by simp at h⟩

/-- `apex` is not isolated. -/
theorem not_isOpen_singleton_apex : ¬IsOpen ({apex} : Set Point) := fun h ↦
  infinite_half_diff {apex} (finite_singleton _) (h.2 rfl)

/-- Every neighbourhood of `apex` contains a grid point. -/
theorem exists_cell_mem {U : Set Point} (hU : IsOpen U) (ha : apex ∈ U) :
    ∃ i j, cell i j ∈ U := by
  obtain ⟨x, ⟨hxh, hxa⟩, hxU⟩ :=
    ((infinite_half_diff {apex} (finite_singleton _)).sdiff (hU.2 ha)).nonempty
  cases x with
  | apex => exact (hxa rfl).elim
  | infinity => exact hxh.elim
  | cell i j => exact ⟨i, j, not_not.1 fun h ↦ hxU ⟨hxh, h⟩⟩

/-- Every homeomorphism fixes `infinity`, the only point all of whose neighbourhoods are
cofinite. -/
theorem homeomorph_infinity (h : Point ≃ₜ Point) : h infinity = infinity := by
  have hP : ∀ U : Set Point, IsOpen U → h infinity ∈ U → Uᶜ.Finite := by
    intro U hU hiU
    have h1 : (h ⁻¹' U)ᶜ.Finite := (hU.preimage h.continuous).1 hiU
    have : Uᶜ = h '' (h ⁻¹' U)ᶜ := by
      rw [← preimage_compl, h.image_preimage]
    rw [this]
    exact h1.image _
  rcases hx : h infinity with _ | _ | ⟨i, j⟩
  · have := hP half ⟨False.elim, fun _ ↦ by simp⟩ (hx ▸ trivial)
    exact (infinite_compl_half this).elim
  · rfl
  · have := hP {cell i j} (isOpen_singleton_cell i j) (hx ▸ rfl)
    exact ((infinite_compl_half.sdiff (finite_singleton (cell i j))).not_finite
      (this.subset fun x hx ↦ hx.2)).elim

/-- Every homeomorphism fixes `apex`, the only non-isolated point other than `infinity`. -/
theorem homeomorph_apex (h : Point ≃ₜ Point) : h apex = apex := by
  rcases hx : h apex with _ | _ | ⟨i, j⟩
  · rfl
  · rw [← homeomorph_infinity h] at hx
    exact absurd (h.injective hx) (by simp only [reduceCtorEq, not_false_eq_true])
  · apply absurd _ not_isOpen_singleton_apex
    have : h ⁻¹' {cell i j} = {apex} := by
      ext y
      simp only [mem_preimage, mem_singleton_iff]
      exact ⟨fun hy ↦ h.injective (hy.trans hx.symm), fun hy ↦ hy ▸ hx⟩
    rw [← this]
    exact (isOpen_singleton_cell i j).preimage h.continuous

/-- An equivalence of the grid space fixing `apex` and `infinity` and moving only finitely many
points of the half grid out of it is continuous. -/
theorem continuous_of_equiv (e : Point ≃ Point) (ha : e apex = apex) (hi : e infinity = infinity)
    (hfin : {x | x ∈ half ∧ e x ∉ half}.Finite) : Continuous e := by
  refine continuous_def.2 fun U hU ↦ ⟨fun hiU ↦ ?_, fun haU ↦ ?_⟩
  · have := (hU.1 (by simpa only [mem_preimage, hi] using hiU)).preimage e.injective.injOn
    simpa only [preimage_compl] using this
  · have h1 := (hU.2 (by simpa only [mem_preimage, ha] using haU)).preimage e.injective.injOn
    refine (h1.union hfin).subset fun x ⟨hxh, hxU⟩ ↦ ?_
    by_cases hex : e x ∈ half
    · exact Or.inl ⟨hex, hxU⟩
    · exact Or.inr ⟨hxh, hex⟩

/-- Exchanging two grid points is a homeomorphism. -/
def swapHomeo (a b : Point) (ha : ∃ i j, a = cell i j) (hb : ∃ i j, b = cell i j) :
    Point ≃ₜ Point where
  toEquiv := Equiv.swap a b
  continuous_toFun := continuous_of_equiv _
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    ((finite_singleton a).insert b |>.subset fun x ⟨hxh, hx⟩ ↦ by
      by_contra hne
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
      exact hx (by rwa [Equiv.swap_apply_of_ne_of_ne hne.2 hne.1]))
  continuous_invFun := continuous_of_equiv _
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    (Equiv.swap_apply_of_ne_of_ne (by rintro rfl; simp at ha) (by rintro rfl; simp at hb))
    ((finite_singleton a).insert b |>.subset fun x ⟨hxh, hx⟩ ↦ by
      by_contra hne
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hne
      exact hx (by rwa [Equiv.swap_apply_of_ne_of_ne hne.2 hne.1]))

/-- `swapHomeo a b` sends `a` to `b`. -/
theorem swapHomeo_apply_left (a b : Point) (ha : ∃ i j, a = cell i j) (hb : ∃ i j, b = cell i j) :
    swapHomeo a b ha hb a = b :=
  Equiv.swap_apply_left a b

/-- Translation of row `0` by `d` steps. -/
def rowShift (d : ℤ) : Point → Point
  | apex => apex
  | infinity => infinity
  | cell i j => cell i (if i = 0 then j + d else j)

/-- Composing row translations adds the steps. -/
theorem rowShift_rowShift (d e : ℤ) (x : Point) :
    rowShift d (rowShift e x) = rowShift (e + d) x := by
  cases x with
  | apex => rfl
  | infinity => rfl
  | cell i j =>
    simp only [rowShift]
    split <;> simp [add_assoc]

/-- Translation by `0` steps is the identity. -/
theorem rowShift_zero (x : Point) : rowShift 0 x = x := by
  cases x <;> simp [rowShift]

/-- Translation of row `0` by one step, as an equivalence. -/
def rowEquiv : Point ≃ Point where
  toFun := rowShift 1
  invFun := rowShift (-1)
  left_inv x := by simp only [Int.reduceNeg, rowShift_rowShift, add_neg_cancel, rowShift_zero]
  right_inv x := by simp only [Int.reduceNeg, rowShift_rowShift, neg_add_cancel, rowShift_zero]

/-- A row translation moves only finitely many points of the half grid out of it. -/
theorem finite_rowShift (d : ℤ) : {x | x ∈ half ∧ rowShift d x ∉ half}.Finite := by
  refine (Set.finite_Icc 0 (-d) |>.image fun j ↦ cell 0 j).subset fun x ⟨hxh, hx⟩ ↦ ?_
  cases x with
  | apex => exact (hx trivial).elim
  | infinity => exact hxh.elim
  | cell i j =>
    change 0 ≤ j at hxh
    change ¬(0 ≤ if i = 0 then j + d else j) at hx
    split at hx
    · subst i
      exact ⟨j, ⟨by omega, by omega⟩, rfl⟩
    · exact (hx hxh).elim

/-- Translation of row `0` by one step, as a homeomorphism. -/
def motion : Point ≃ₜ Point where
  toEquiv := rowEquiv
  continuous_toFun := continuous_of_equiv _ rfl rfl (finite_rowShift 1)
  continuous_invFun := continuous_of_equiv rowEquiv.symm rfl rfl (finite_rowShift (-1))

/-- The `k`-th iterate of `motion` moves `cell 0 0` to `cell 0 k`, so `motion` has infinite
order. -/
theorem iterate_motion (k : ℕ) : (motion : Point → Point)^[k] (cell 0 0) = cell 0 (k : ℤ) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    simp only [motion, rowEquiv, Int.reduceNeg, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
        rowShift, ↓reduceIte, Nat.cast_add, Nat.cast_one]

end TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

end
end _Consolidated_001

-- Source: Sweep29BDiscrete.lean
section _Consolidated_002

/-!
# Sets all of whose subsets are closed

If every subset of a set `s` is closed, then `s` is closed and discrete. So `s` is finite in a
countably compact space (an accumulation point `a` of `s` would be avoided by the closed set
`s \ {a}`) and countable in a Lindelöf space. These standard facts are used to show that wedges of
infinitely many intervals or circles are not countably compact, or not Lindelöf when there are
uncountably many. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

variable {X : Type*} [TopologicalSpace X]

/-- In a countably compact space, a set all of whose subsets are closed is finite. -/
theorem finite_of_forall_isClosed [CountablyCompactSpace X] {s : Set X}
    (h : ∀ t ⊆ s, IsClosed t) : s.Finite := by
  by_contra hinf
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ s) hinf
  have hc : IsClosed (s \ {a}) := h _ sdiff_subset
  obtain ⟨y, ⟨hy, hys⟩, hya⟩ := accPt_iff_nhds.1 ha _ (hc.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
  exact hy ⟨hys, hya⟩

/-- In a Lindelöf space, a set all of whose subsets are closed is countable. -/
theorem countable_of_forall_isClosed [LindelofSpace X] {s : Set X}
    (h : ∀ t ⊆ s, IsClosed t) : s.Countable := by
  refine (h s le_rfl).isLindelof.countable_of_isDiscrete ⟨?_⟩
  refine discreteTopology_iff_isOpen_singleton.2 fun x ↦ ?_
  have : ({x} : Set s) = Subtype.val ⁻¹' (s \ {x.val})ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_compl_iff, Set.mem_sdiff, y.property,
      true_and, not_not]
    exact Subtype.ext_iff
  rw [this]
  exact (h _ sdiff_subset).isOpen_compl.preimage continuous_subtypeVal

end TopologyByExample.OpenProblems.Solutions.Sweep29BDiscrete

end
end _Consolidated_002

-- Source: Sweep29DHomeo.lean
section _Consolidated_003

/-!
# Shared lemmas for small homeomorphism-group witnesses

General facts used by several open-row witnesses of the homeomorphism-group study:

* `compactOpenHomeoGroup_sum_left`, `compactOpenHomeoGroup_sum_right`: if the homeomorphism
  group of `X ⊕ Y` is a topological group in the compact-open topology, so is that of each
  summand. The embedding `f ↦ f ⊕ id` is a group homomorphism, and composing it with the
  restriction to the left summand recovers the (inducing) map `f ↦ inl ∘ f`.
* `withUpper_rigid`: the upper (right order) topology on a well-ordered set is rigid, since
  homeomorphisms preserve the specialization order and a well-order has no nontrivial
  automorphism.
* Properties of the upper topology on `ω₁` (`Topology.WithUpper OmegaOne`): rigid, not
  separable (so countable dense homogeneity holds vacuously), compact, connected, not `T₁`.
* `not_preconnectedSpace_sum`: a sum of two nonempty spaces is not connected.
* `rightOrderIntegers_not_slh`: the upper topology on `ℤ` is not strongly locally homogeneous.

All arguments are short arguments of our own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo

open TopologyByExample TopologyByExample.HomeoGroups

universe u v

section CompactOpen

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private theorem sumMapLeft_trans (f g : X ≃ₜ X) :
    sumMapLeft (Y := Y) (f.trans g) = (sumMapLeft (Y := Y) f).trans (sumMapLeft g) := by
  ext z; cases z <;> rfl

private theorem sumMapLeft_symm (f : X ≃ₜ X) :
    sumMapLeft (Y := Y) f.symm = (sumMapLeft (Y := Y) f).symm := by
  ext z; cases z <;> rfl

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(X)`. -/
theorem compactOpenHomeoGroup_sum_left [hco : CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup X := by
  let tX : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let tXY : TopologicalSpace ((X ⊕ Y) ≃ₜ (X ⊕ Y)) := compactOpenHomeoTopology (X ⊕ Y)
  have hcomp : Continuous (fun p : ((X ⊕ Y) ≃ₜ (X ⊕ Y)) × ((X ⊕ Y) ≃ₜ (X ⊕ Y)) ↦
      p.1.trans p.2) := hco.continuous_comp
  have hsymm : Continuous (fun f : (X ⊕ Y) ≃ₜ (X ⊕ Y) ↦ f.symm) := hco.continuous_symm
  -- the embedding `ι : f ↦ f ⊕ id` is continuous
  have hι : Continuous (sumMapLeft (X := X) (Y := Y)) := by
    refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_)
    have hK₁ : IsCompact (Sum.inl ⁻¹' K : Set X) := IsClosedEmbedding.inl.isCompact_preimage hK
    have heq : {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U} =
        {f : X ≃ₜ X | MapsTo f.toContinuousMap (Sum.inl ⁻¹' K) (Sum.inl ⁻¹' U)} ∩
          {_f | MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)} := by
      ext f
      simp only [mem_ofPred_eq, mem_inter_iff, MapsTo, mem_preimage,
        Homeomorph.coe_toContinuousMap, id]
      constructor
      · intro h
        exact ⟨fun x hx ↦ h hx, fun y hy ↦ h hy⟩
      · rintro ⟨h₁, h₂⟩ (x | y) hz
        · exact h₁ hz
        · exact h₂ hz
    change IsOpen {f : X ≃ₜ X | MapsTo ((sumMapLeft (Y := Y) f).toContinuousMap) K U}
    rw [heq]
    refine IsOpen.inter ((ContinuousMap.isOpen_setOfPred_mapsTo hK₁
      (hU.preimage continuous_inl)).preimage continuous_induced_dom) ?_
    by_cases h : MapsTo (id : Y → Y) (Sum.inr ⁻¹' K) (Sum.inr ⁻¹' U)
    · simp only [h, ofPred_true, isOpen_univ]
    · simp only [h, ofPred_false, isOpen_empty]
  -- the map `A : f ↦ inl ∘ f` is inducing and factors through `ι`
  let inl' : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let A : (X ≃ₜ X) → C(X, X ⊕ Y) := fun f ↦ inl'.comp f.toContinuousMap
  have hA : IsInducing A :=
    (ContinuousMap.isInducing_postcomp inl' IsEmbedding.inl.isInducing).comp
      (IsInducing.induced _)
  let P : C(X ⊕ Y, X ⊕ Y) → C(X, X ⊕ Y) := fun G ↦ G.comp inl'
  have hP : Continuous P := ContinuousMap.continuous_precomp _
  have hAι : ∀ f : X ≃ₜ X, A f = P (sumMapLeft (Y := Y) f).toContinuousMap := fun f ↦ by
    ext x; rfl
  refine ⟨?_, ?_⟩
  · change Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2)
    rw [hA.continuous_iff]
    have : (A ∘ fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) =
        fun p ↦ P ((sumMapLeft (Y := Y) p.1).trans (sumMapLeft p.2)).toContinuousMap := by
      funext p
      simp only [comp_apply, hAι, sumMapLeft_trans]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp
      (hcomp.comp ((hι.comp continuous_fst).prodMk (hι.comp continuous_snd))))
  · change Continuous (fun f : X ≃ₜ X ↦ f.symm)
    rw [hA.continuous_iff]
    have : (A ∘ fun f : X ≃ₜ X ↦ f.symm) =
        fun f ↦ P (sumMapLeft (Y := Y) f).symm.toContinuousMap := by
      funext f
      simp only [comp_apply, hAι, sumMapLeft_symm]
    rw [this]
    exact hP.comp (continuous_induced_dom.comp (hsymm.comp hι))

/-- If `Homeo(X ⊕ Y)` is a topological group in the compact-open topology, so is `Homeo(Y)`. -/
theorem compactOpenHomeoGroup_sum_right [CompactOpenHomeoGroup (X ⊕ Y)] :
    CompactOpenHomeoGroup Y := by
  have : CompactOpenHomeoGroup (Y ⊕ X) :=
    TopologyByExample.Homeomorph.compactOpenHomeoGroup_of_homeomorph (Homeomorph.sumComm X Y)
  exact compactOpenHomeoGroup_sum_left (X := Y) (Y := X)

/-- A sum with a summand whose homeomorphism group is not compact-open topological fails the
same property (left summand). -/
theorem not_compactOpenHomeoGroup_sum_left (h : ¬CompactOpenHomeoGroup X) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_left (Y := Y))

/-- A sum with a summand whose homeomorphism group is not compact-open topological fails the
same property (right summand). -/
theorem not_compactOpenHomeoGroup_sum_right (h : ¬CompactOpenHomeoGroup Y) :
    ¬CompactOpenHomeoGroup (X ⊕ Y) := fun _ ↦ h (compactOpenHomeoGroup_sum_right (X := X))

/-- A sum of two nonempty spaces is not connected. -/
theorem not_preconnectedSpace_sum [Nonempty X] [Nonempty Y] : ¬PreconnectedSpace (X ⊕ Y) := by
  intro h
  rcases isClopen_iff.1 (isClopen_range_inl (X := X) (Y := Y)) with h₁ | h₁
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (h₁ ▸ mem_range_self x : Sum.inl x ∈ (∅ : Set (X ⊕ Y)))
  · obtain ⟨y⟩ := ‹Nonempty Y›
    have : Sum.inr y ∈ range (Sum.inl : X → X ⊕ Y) := h₁ ▸ mem_univ _
    obtain ⟨x, hx⟩ := this
    exact Sum.inl_ne_inr hx

/-- A space without a countable dense subset is countable dense homogeneous (vacuously). -/
theorem cdh_of_not_separableSpace (h : ¬SeparableSpace X) :
    CountableDenseHomogeneousSpace X :=
  ⟨fun D₁ _ hc hd _ _ ↦ (h ⟨⟨D₁, hc, hd⟩⟩).elim⟩

end CompactOpen

section Upper

/-- The upper (right order) topology on a well-ordered set is rigid. -/
theorem withUpper_rigid {α : Type u} [LinearOrder α] [WellFoundedLT α] :
    RigidSpace (WithUpper α) := by
  refine ⟨fun h ↦ ?_⟩
  have hle : ∀ x y : WithUpper α, h x ≤ h y ↔ x ≤ y := fun x y ↦ by
    rw [← Topology.IsUpper.specializes_iff, ← Topology.IsUpper.specializes_iff]
    refine ⟨fun hs ↦ ?_, fun hs ↦ hs.map h.continuous⟩
    have h1 := hs.map h.symm.continuous
    rwa [h.symm_apply_apply, h.symm_apply_apply] at h1
  let e : α ≃o α :=
    { toEquiv := (WithUpper.toUpper.trans h.toEquiv).trans WithUpper.ofUpper
      map_rel_iff' := fun {a b} ↦ hle (WithUpper.toUpper a) (WithUpper.toUpper b) }
  have he : e = OrderIso.refl α := Subsingleton.elim _ _
  ext x
  have := congrArg (fun k : α ≃o α ↦ k (WithUpper.ofUpper x)) he
  exact this

/-- The upper topology on `ω₁`. -/
abbrev UpperOmegaOne : Type := WithUpper OmegaOne

/-- The upper topology on `ω₁` is rigid. -/
theorem upperOmegaOne_rigid : RigidSpace UpperOmegaOne := withUpper_rigid

/-- The upper topology on `ω₁` is not separable. -/
theorem upperOmegaOne_not_separableSpace : ¬SeparableSpace UpperOmegaOne :=
  RightOrderTopologies.not_separableSpace fun _ hs ↦ OmegaOne.bddAbove_of_countable hs

/-- The upper topology on `ω₁` is countable dense homogeneous (vacuously). -/
theorem upperOmegaOne_cdh : CountableDenseHomogeneousSpace UpperOmegaOne :=
  cdh_of_not_separableSpace upperOmegaOne_not_separableSpace

/-- The upper topology on `ω₁` is compact (it has a least element). -/
theorem upperOmegaOne_compactSpace : CompactSpace UpperOmegaOne :=
  RightOrderTopologies.compactSpace ⟨⊥, isBot_bot⟩

/-- Upper topologies on linear orders are connected. -/
theorem withUpper_preconnectedSpace {α : Type u} [LinearOrder α] :
    PreconnectedSpace (WithUpper α) :=
  (preconnectedSpace_iff_clopen (α := WithUpper α)).2 fun U hU ↦ by
    by_cases hU' : U.Nonempty
    · right
      by_contra hne
      have hUc : Uᶜ.Nonempty := Set.nonempty_compl.2 hne
      obtain ⟨x, hxU, hxUc⟩ :=
        Topology.IsUpper.inter_nonempty_of_isOpen hU.isOpen hU.isClosed.isOpen_compl hU' hUc
      exact hxUc hxU
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hU')

/-- Upper topologies on nontrivial linear orders are not `T₁`. -/
theorem withUpper_not_t1Space {α : Type u} [LinearOrder α] [Nontrivial α] :
    ¬T1Space (WithUpper α) := by
  intro _
  obtain ⟨a, b, hab⟩ := exists_pair_ne α
  rcases lt_or_gt_of_ne hab with h | h
  · have hs : WithUpper.toUpper b ⤳ WithUpper.toUpper a :=
      (Topology.IsUpper.specializes_iff).2 h.le
    exact hab (congrArg WithUpper.ofUpper hs.eq).symm
  · have hs : WithUpper.toUpper a ⤳ WithUpper.toUpper b :=
      (Topology.IsUpper.specializes_iff).2 h.le
    exact hab (congrArg WithUpper.ofUpper hs.eq)

instance : Nontrivial OmegaOne := by
  have : Uncountable OmegaOne := OmegaOne.instUncountable
  infer_instance

/-- A rigid space with two points is not homogeneous. -/
theorem not_homogeneous_of_rigid {X : Type u} [TopologicalSpace X] [RigidSpace X]
    [Nontrivial X] : ¬HomogeneousSpace X := by
  intro hh
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨h, hh⟩ := hh.out a b
  rw [RigidSpace.out h] at hh
  exact hab hh

end Upper

/-- The upper topology on `ℤ` is not strongly locally homogeneous. -/
theorem rightOrderIntegers_not_slh : ¬StronglyLocallyHomogeneousSpace RightOrderIntegers := by
  intro _
  have : AbelianHomeomorphismGroup RightOrderIntegers := RightOrderIntegers.abelian
  have : DiscreteTopology RightOrderIntegers := slh_abelian_t0_discrete
  exact RightOrderIntegers.not_t1 inferInstance

end TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo

end
end _Consolidated_003

-- Source: Sweep29E1Witnesses.lean
section _Consolidated_004

/-!
# Small facts shared by several frontier-row witnesses

Facts about library spaces and products used by the solutions of several rows of the
"Other properties" frontier: the Alexandroff duplicate of the Cantor set and the compact
uncountable star are not separable, the duplicate is not perfectly normal, a product with the
two-point indiscrete space is not $T_0$, the sequentially compact Tychonoff corkscrew is not
totally separated, the cofinite topology on `ℝ` is not normal, and a few product facts. Short
arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29E1

open TopologyByExample TopologyByExample.OpenProblemFrontierSpaces Filter TopologicalSpace

/-- The two-point indiscrete space. -/
abbrev IndiscreteBool : Type := WithTopology Bool ⊤

/-- The Alexandroff duplicate of the Cantor set is not separable: it fails the countable chain
condition. -/
theorem alexandroffDuplicateCantor_not_separableSpace :
    ¬SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
  AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The Alexandroff duplicate of the Cantor set is not perfectly normal: a Lindelöf perfectly
normal space is hereditarily Lindelöf, hence has the countable chain condition. -/
theorem alexandroffDuplicateCantor_not_perfectlyNormalSpace :
    ¬PerfectlyNormalSpace AlexandroffDuplicateCantor.Space := fun _ ↦
  AlexandroffDuplicateCantor.not_countableChainCondition
    (have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := AlexandroffDuplicateCantor.Space)
     countableChainCondition_of_hereditarilyLindelofSpace)

/-- The compact uncountable star is not separable: it fails the countable chain condition. -/
theorem compactUncountableStar_not_separableSpace : ¬SeparableSpace CompactUncountableStar :=
  fun _ ↦ CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace

/-- The deleted rational Bernstein–Niemytzki corkscrew is nonempty. -/
theorem deletedRatNiemytzkiCorkscrew_nonempty : Nonempty DeletedRatNiemytzkiCorkscrew :=
  ⟨⟨.pos, by simp only [Set.mem_compl_iff, Set.mem_singleton_iff, reduceCtorEq, not_false_eq_true]⟩⟩

/-- A product with the two-point indiscrete space is not $T_0$. -/
theorem not_t0Space_prod_indiscreteBool {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬T0Space (X × IndiscreteBool) := by
  intro h
  have := (t0Space_prod_iff.1 h).2
  obtain ⟨x, y, hxy⟩ := exists_pair_ne IndiscreteBool
  exact hxy (Inseparable.all x y).eq

/-- A product with a nonempty first factor and a noncompact second factor is not compact. -/
theorem not_compactSpace_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X]
    (hY : ¬CompactSpace Y) : ¬CompactSpace (X × Y) := by
  intro h
  have := (isCompact_univ (X := X × Y)).image continuous_snd
  rw [Set.image_univ, Prod.snd_surjective.range_eq] at this
  exact hY ⟨this⟩

/-- A product of a nonempty space with `ℝ` is not sequentially compact. -/
theorem not_seqCompactSpace_prod_real {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬SeqCompactSpace (X × ℝ) := by
  intro h
  have h2 : IsSeqCompact (Set.range (Prod.snd : X × ℝ → ℝ)) :=
    IsSeqCompact.range continuous_snd.seqContinuous
  rw [Prod.snd_surjective.range_eq] at h2
  have : SeqCompactSpace ℝ := ⟨h2⟩
  have : CompactSpace ℝ := compactSpace_iff_seqCompactSpace.2 this
  exact noncompact_univ ℝ isCompact_univ

/-- `ℝ` is not totally disconnected. -/
theorem real_not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace ℝ := fun _ ↦ by
  have hs := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := ℝ) _
    (Set.subset_univ _) isPreconnected_univ
  exact absurd (hs (Set.mem_univ 0) (Set.mem_univ 1)) (by simp)

/-- The unit interval is not totally disconnected. -/
theorem unitInterval_not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace unitInterval :=
  fun _ ↦ by
  have hs := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := unitInterval) _
    (Set.subset_univ _) isPreconnected_univ
  exact absurd (hs (Set.mem_univ 0) (Set.mem_univ 1)) (by simp)

/-- The cofinite topology on `ℝ` is not normal: two points are disjoint closed sets, and any two
nonempty open sets meet. -/
theorem cofiniteReal_not_normalSpace : ¬NormalSpace (CofiniteTopology ℝ) := by
  intro h
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := h.normal _ _
    (isClosed_singleton (x := CofiniteTopology.of (0 : ℝ)))
    (isClosed_singleton (x := CofiniteTopology.of (1 : ℝ)))
    (by simp [CofiniteTopology.of])
  obtain ⟨z, hz⟩ := CofiniteTopology.nonempty_inter hU hV ⟨_, hxU rfl⟩ ⟨_, hyV rfl⟩
  exact Set.disjoint_left.mp hUV hz.1 hz.2

/-- In the Cantor space `ℕ → Bool`, the indicator functions of the singletons `{n}` converge to
the constant function `false`. -/
theorem tendsto_indicator_singleton :
    Tendsto (fun n : ℕ ↦ fun k : ℕ ↦ decide (k = n)) atTop (nhds fun _ ↦ false) := by
  refine tendsto_pi_nhds.2 fun k ↦ ?_
  rw [nhds_discrete, tendsto_pure]
  exact eventually_atTop.2 ⟨k + 1, fun n hn ↦ by simp only [decide_eq_false_iff_not]; omega⟩

/-- The indicator functions of singletons in `ℕ → Bool` differ from the constant `false`. -/
theorem indicator_singleton_ne (n : ℕ) : (fun k : ℕ ↦ decide (k = n)) ≠ fun _ ↦ false :=
  fun h ↦ by simpa only [decide_true, Bool.true_eq_false] using congrFun h n

open TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew in
/-- The sequentially compact Tychonoff corkscrew is not totally separated: a clopen set separating
its two ends would give a continuous real function taking different values at them. -/
theorem seqCompactTychonoffCorkscrew_not_totallySeparatedSpace :
    ¬TotallySeparatedSpace SeqCompactTychonoffCorkscrew := by
  intro h
  have hne : (TopologyByExample.DoubleJones.Space.neg : Corkscrew) ≠ .pos := by simp only [ne_eq,
      reduceCtorEq, not_false_eq_true]
  obtain ⟨u, v, hu, hv, hneg, hpos, huv, hd⟩ :=
    h.isTotallySeparated_univ (Set.mem_univ _) (Set.mem_univ _) hne
  have hcl : IsClopen u := by
    refine ⟨?_, hu⟩
    have : u = vᶜ := by
      ext x
      constructor
      · exact fun hx hx' ↦ Set.disjoint_left.mp hd hx hx'
      · intro hx
        rcases huv (Set.mem_univ x) with h | h
        · exact h
        · exact absurd h hx
    rw [this]
    exact hv.isClosed_compl
  have := ideal_values_eq (LocallyConstant.charFn ℝ hcl).continuous
  rw [LocallyConstant.coe_charFn] at this
  have hpu : DoubleJones.Space.pos ∉ u := fun h' ↦ Set.disjoint_left.mp hd h' hpos
  simp only [Set.indicator, hneg, ↓reduceIte, Pi.one_apply, hpu, one_ne_zero] at this

/-- The sequentially compact Tychonoff corkscrew is nonempty. -/
theorem seqCompactTychonoffCorkscrew_nonempty : Nonempty SeqCompactTychonoffCorkscrew :=
  ⟨.pos⟩

end TopologyByExample.OpenProblems.Solutions.Sweep29E1

end
end _Consolidated_004

-- Source: Sweep29E2Sums.lean
section _Consolidated_005

/-!
# Sums as witnesses, and facts about the Sierpiński space and square

Several open rows of the study of countability, compactness, separation and connectedness ask
for a disconnected space with a list of properties each of which a finite sum has exactly when
every summand has it. Such a row is realised by a sum of nonempty spaces each having every
required property, provided each forbidden property fails for at least one summand. The tactic
`sumWitnessTac` closes the resulting goals: it rewrites every property of a sum into the
conjunction of the properties of the summands, proves the positive ones by instance search, and
proves the negative ones by propositional reasoning from hypotheses in the context.

The Sierpiński space `Prop` and the Sierpiński square `Prop × Prop` serve as summands. Every point
of `Prop` specializes to `False`, so the closures of any two points meet: the space is
ultraconnected, and so is its square. An ultraconnected space is normal. Neither space is $T_1$,
and since both are $T_0$, neither is regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums

open TopologyByExample

/-- Every point of the Sierpiński space specializes to `False`. -/
theorem specializes_false (p : Prop) : p ⤳ False :=
  specializes_iff_nhds.2 (nhds_false ▸ le_top)

/-- The Sierpiński space is ultraconnected: the closure of every point contains `False`. -/
theorem ultraconnectedSpace : UltraconnectedSpace Prop :=
  ⟨fun x y ↦ ⟨False, specializes_iff_mem_closure.1 (specializes_false x),
    specializes_iff_mem_closure.1 (specializes_false y)⟩⟩

/-- The Sierpiński square is ultraconnected. -/
theorem square_ultraconnectedSpace : UltraconnectedSpace (Prop × Prop) :=
  have := ultraconnectedSpace
  ultraconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩

/-- The Sierpiński square is normal. -/
theorem square_normalSpace : NormalSpace (Prop × Prop) :=
  have := square_ultraconnectedSpace
  inferInstance

/-- The Sierpiński space is not regular: it is $T_0$ but not $T_1$. -/
theorem not_regularSpace : ¬RegularSpace Prop := fun _ ↦ Sierpinski.not_t1Space inferInstance

/-- The Sierpiński square is not $T_1$. -/
theorem square_not_t1Space : ¬T1Space (Prop × Prop) := fun h ↦
  Sierpinski.not_t1Space (t1Space_prod_iff.1 h).1

/-- The Sierpiński square is not regular: it is $T_0$ but not $T_1$. -/
theorem square_not_regularSpace : ¬RegularSpace (Prop × Prop) := fun _ ↦
  square_not_t1Space inferInstance

/-- Closes the goals of a row realised by a finite sum: splits the conjunction, proves the failure
of (path) connectedness of the sum, rewrites each remaining property of the sum into the
properties of the summands, and proves these by instance search or from the negative hypotheses
in the context. -/
syntax "sumWitnessTac" : tactic

macro_rules
  | `(tactic| sumWitnessTac) => `(tactic| (
      repeat' apply And.intro
      all_goals first
        | exact not_preconnectedSpace_sum
        | exact not_pathPreconnectedSpace_sum
        | (simp only [t0Space_sum_iff, t1Space_sum_iff, t2Space_sum_iff, t25Space_sum_iff,
            regularSpace_sum_iff, completelyRegularSpace_sum_iff, normalSpace_sum_iff,
            completelyNormalSpace_sum_iff, perfectlyNormalSpace_sum_iff,
            locallyConnectedSpace_sum_iff, locallyPathConnectedSpace_sum_iff,
            totallyDisconnectedSpace_sum_iff, totallySeparatedSpace_sum_iff,
            zeroDimensionalSpace_sum_iff, firstCountableTopology_sum_iff,
            secondCountableTopology_sum_iff, TopologicalSpace.separableSpace_sum_iff,
            lindelofSpace_sum_iff, metrizableSpace_sum_iff, compactSpace_sum_iff,
            sigmaCompactSpace_sum_iff, countablyCompactSpace_sum_iff, seqCompactSpace_sum_iff,
            weaklyLocallyCompactSpace_sum_iff]
           repeat' apply And.intro
           all_goals first | infer_instance | tauto)))

end TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums

end
end _Consolidated_005

-- Source: Sweep29FIrrationalPlane.lean
section _Consolidated_006

/-!
# The irrational-coordinate plane has covering dimension at most one

The plane with the rational pairs removed (points with at least one irrational coordinate) is the
union of two zero-dimensional subspaces: the points with both coordinates irrational, and the
points with exactly one rational coordinate. The second piece is a countable union of closed
zero-dimensional pieces (one for each rational value of one coordinate), hence zero-dimensional.
A separable metric space covered by two zero-dimensional subspaces has covering dimension at most
one. This is the planar case of the classical Nöbeling-type decomposition; a short argument, not
claimed as new.

The file also collects, under uniform names, the properties of the space used by the solutions of
this sweep.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane

open TopologyByExample TopologyByExample.PolishSpaces

/-- Any space embedding into a product `A ×ˢ B ⊆ ℝ × ℝ` where `Aᶜ` and `Bᶜ` are dense in `ℝ`
is zero-dimensional (small rectangles with sides avoiding `A` and `B` are clopen). -/
private theorem zeroDimensional_of_embedding_plane {X : Type*} [TopologicalSpace X]
    {f : X → ℝ × ℝ} {A B : Set ℝ} (hf : Topology.IsEmbedding f) (hA : Dense Aᶜ) (hB : Dense Bᶜ)
    (hsub : range f ⊆ A ×ˢ B) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (hs : IsClopen s) ↦ hs.isOpen)
    fun x U hxU hUo ↦ ?_
  obtain ⟨W, hWo, hWpre⟩ := hf.isInducing.isOpen_iff.1 hUo
  have hfxW : f x ∈ W := by
    have : x ∈ f ⁻¹' W := hWpre.symm ▸ hxU
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (f x) hfxW
  obtain ⟨a₁, ha₁_int, ha₁_c⟩ := hA.inter_open_nonempty (Ioo ((f x).1 - ε) (f x).1) isOpen_Ioo
    ⟨(f x).1 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₁, hb₁_int, hb₁_c⟩ := hA.inter_open_nonempty (Ioo (f x).1 ((f x).1 + ε)) isOpen_Ioo
    ⟨(f x).1 + ε / 2, by linarith, by linarith⟩
  obtain ⟨a₂, ha₂_int, ha₂_c⟩ := hB.inter_open_nonempty (Ioo ((f x).2 - ε) (f x).2) isOpen_Ioo
    ⟨(f x).2 - ε / 2, by linarith, by linarith⟩
  obtain ⟨b₂, hb₂_int, hb₂_c⟩ := hB.inter_open_nonempty (Ioo (f x).2 ((f x).2 + ε)) isOpen_Ioo
    ⟨(f x).2 + ε / 2, by linarith, by linarith⟩
  refine ⟨f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂), ⟨?_, (isOpen_Ioo.prod isOpen_Ioo).preimage hf.continuous⟩,
    ⟨⟨ha₁_int.2, hb₁_int.1⟩, ⟨ha₂_int.2, hb₂_int.1⟩⟩, ?_⟩
  · have heq : f ⁻¹' (Ioo a₁ b₁ ×ˢ Ioo a₂ b₂) = f ⁻¹' (Icc a₁ b₁ ×ˢ Icc a₂ b₂) := by
      ext z
      have hzAB : f z ∈ A ×ˢ B := hsub ⟨z, rfl⟩
      simp only [mem_preimage, mem_prod, mem_Ioo, mem_Icc]
      refine ⟨fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨h1.le, h2.le⟩, ⟨h3.le, h4.le⟩⟩,
        fun ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩ ↦ ⟨⟨lt_of_le_of_ne h1 fun h ↦ ha₁_c (h ▸ hzAB.1),
          lt_of_le_of_ne h2 fun h ↦ hb₁_c (h.symm ▸ hzAB.1)⟩,
          ⟨lt_of_le_of_ne h3 fun h ↦ ha₂_c (h ▸ hzAB.2),
          lt_of_le_of_ne h4 fun h ↦ hb₂_c (h.symm ▸ hzAB.2)⟩⟩⟩
    rw [heq]
    exact (isClosed_Icc.prod isClosed_Icc).preimage hf.continuous
  · intro z hz
    rw [← hWpre]
    apply hball
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq, max_lt_iff, abs_lt, abs_lt]
    exact ⟨⟨by linarith [ha₁_int.1, hz.1.1], by linarith [hb₁_int.2, hz.1.2]⟩,
      ⟨by linarith [ha₂_int.1, hz.2.1], by linarith [hb₂_int.2, hz.2.2]⟩⟩

/-- The rational numbers inside `ℝ`. -/
private abbrev Q : Set ℝ := range ((↑) : ℚ → ℝ)

private theorem dense_Q : Dense Q := Rat.denseRange_cast

private theorem dense_compl_Q : Dense Qᶜ := by
  have : Qᶜ = {x : ℝ | Irrational x} := rfl
  rw [this]
  exact dense_irrational

/-- The points of the plane with both coordinates irrational. -/
private def S₁ : Set IrrationalCoordinatePlane := {p | p.val.1 ∉ Q ∧ p.val.2 ∉ Q}

/-- The points of the plane with exactly one rational coordinate. -/
private def S₂ : Set IrrationalCoordinatePlane :=
  {p | (p.val.1 ∈ Q ∧ p.val.2 ∉ Q) ∨ (p.val.1 ∉ Q ∧ p.val.2 ∈ Q)}

private theorem zeroDimensional_S₁ : ZeroDimensionalSpace S₁ :=
  zeroDimensional_of_embedding_plane (A := Qᶜ) (B := Qᶜ)
    (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
    (by simpa only [compl_compl] using dense_Q) (by simpa only [compl_compl] using dense_Q)
    (by rintro _ ⟨x, rfl⟩; exact x.property)

/-- The closed pieces of `S₂`: a rational first coordinate (even indices) or a rational second
coordinate (odd indices), with the rational value given by an enumeration of `ℚ`. -/
private def piece (n : ℕ) : Set S₂ :=
  if n % 2 = 0 then {p | p.val.val.1 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}
  else {p | p.val.val.2 = ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)}

private theorem isClosed_piece (n : ℕ) : IsClosed (piece n) := by
  unfold piece
  split_ifs
  · exact isClosed_eq (continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      continuous_const
  · exact isClosed_eq (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      continuous_const

private theorem iUnion_piece : (⋃ n, piece n) = univ := by
  ext p
  simp only [mem_iUnion, mem_univ, iff_true]
  rcases p.property with ⟨⟨q, hq⟩, _⟩ | ⟨_, ⟨q, hq⟩⟩
  · refine ⟨2 * Denumerable.eqv ℚ q, ?_⟩
    have h1 : 2 * Denumerable.eqv ℚ q % 2 = 0 := by omega
    have h2 : 2 * Denumerable.eqv ℚ q / 2 = Denumerable.eqv ℚ q := by omega
    simp only [piece, h1, h2, ite_true, mem_ofPred_eq]
    rw [Equiv.symm_apply_apply]
    exact hq.symm
  · refine ⟨2 * Denumerable.eqv ℚ q + 1, ?_⟩
    have h1 : (2 * Denumerable.eqv ℚ q + 1) % 2 ≠ 0 := by omega
    have h2 : (2 * Denumerable.eqv ℚ q + 1) / 2 = Denumerable.eqv ℚ q := by omega
    simp only [piece, h1, h2, ite_false, mem_ofPred_eq]
    rw [Equiv.symm_apply_apply]
    exact hq.symm

private theorem zeroDimensional_piece (n : ℕ) : ZeroDimensionalSpace (piece n) := by
  let r : ℝ := ((Denumerable.eqv ℚ).symm (n / 2) : ℝ)
  have hrQ : r ∈ Q := ⟨_, rfl⟩
  have hemb : Topology.IsEmbedding
      (fun p : piece n ↦ p.val.val.val) :=
    Topology.IsEmbedding.subtypeVal.comp
      (Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal)
  by_cases hn : n % 2 = 0
  · refine zeroDimensional_of_embedding_plane (A := {r}) (B := Qᶜ) hemb
      (dense_compl_singleton r) (by simpa only [compl_compl] using dense_Q) ?_
    rintro _ ⟨p, rfl⟩
    have hp : p.val.val.val.1 = r := by
      have := p.property
      simp only [piece, hn, ite_true, mem_ofPred_eq] at this
      exact this
    refine ⟨hp, ?_⟩
    rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
    · exact h
    · exact absurd (hp ▸ hrQ) h
  · refine zeroDimensional_of_embedding_plane (A := Qᶜ) (B := {r}) hemb
      (by simpa only [compl_compl] using dense_Q) (dense_compl_singleton r) ?_
    rintro _ ⟨p, rfl⟩
    have hp : p.val.val.val.2 = r := by
      have := p.property
      simp only [piece, hn, ite_false, mem_ofPred_eq] at this
      exact this
    refine ⟨?_, hp⟩
    rcases p.val.property with ⟨_, h⟩ | ⟨h, _⟩
    · exact absurd (hp ▸ hrQ) h
    · exact h

private theorem zeroDimensional_S₂ : ZeroDimensionalSpace S₂ :=
  zeroDimensionalSpace_of_countable_isClosed_union piece isClosed_piece iUnion_piece
    zeroDimensional_piece

/-- The irrational-coordinate plane has covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace IrrationalCoordinatePlane := by
  have _ := zeroDimensional_S₁
  have _ := zeroDimensional_S₂
  refine dimAtMostOne_of_union_two_zeroDimensional S₁ S₂ ?_
  ext p
  simp only [S₁, S₂, mem_union, mem_ofPred_eq, mem_univ, iff_true]
  have hp := p.property
  have h1 : Irrational p.val.1 ↔ p.val.1 ∉ Q := Iff.rfl
  have h2 : Irrational p.val.2 ↔ p.val.2 ∉ Q := Iff.rfl
  rcases hp with h | h <;> by_cases hq1 : p.val.1 ∈ Q <;> by_cases hq2 : p.val.2 ∈ Q <;>
    simp_all

/-- The irrational-coordinate plane is finite-dimensional. -/
theorem finiteDimensional : FiniteDimensionalSpace IrrationalCoordinatePlane :=
  ⟨⟨1, dimAtMostOne.out⟩⟩

/-- The irrational-coordinate plane is path connected. -/
theorem pathPreconnected : PathPreconnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is connected. -/
theorem preconnected : PreconnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace IrrationalCoordinatePlane := inferInstance

/-- The irrational-coordinate plane is not compact. -/
theorem not_compact : ¬CompactSpace IrrationalCoordinatePlane := fun _ ↦
  IrrationalCoordinatePlane.not_sigmaCompactSpace inferInstance

/-- The irrational-coordinate plane is not biconnected (it is locally arc connected and not
discrete). -/
theorem not_biconnected : ¬BiconnectedSpace IrrationalCoordinatePlane := fun _ ↦ by
  have _ : DiscreteTopology IrrationalCoordinatePlane :=
    BiconnectedSpace.discreteTopology_of_locallyInjectivelyPathConnectedSpace
  exact irrationalCoordinatePlane_not_hasIsolatedPoint
    ⟨⟨⟨(√2, 0), Or.inl irrational_sqrt_two⟩, isOpen_discrete _⟩⟩

end TopologyByExample.OpenProblems.Solutions.Sweep29FIrrationalPlane

end
end _Consolidated_006

-- Source: Sweep29FToolkit.lean
section _Consolidated_007

/-!
# Transfer lemmas for sums and products used in the Polish spaces rows of this sweep

Short general facts about topological sums and binary products, used to exhibit witnesses for
open rows of the Polish spaces study:

* local connectedness of a sum, and its failure in a sum or a product with a factor that is not
  locally connected;
* total path-disconnectedness of sums and products;
* local compactness of a sum; failure of total disconnectedness and compactness in a sum
  with a summand failing them;
* failure of countable-dimensionality for separable metrizable spaces that are not weakly
  infinite-dimensional (the Hilbert cube and `ℝ^ℕ`);
* if `X × D` admits a topological group structure, with `X` connected and nonempty and `D`
  discrete, then so does `X` (the identity component is a copy of `X`).

All are short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit

open TopologyByExample TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Dimension -/

/-- A second-countable completely normal space that is not weakly infinite-dimensional is not
countable-dimensional. -/
theorem not_countableDimensional_of_not_weaklyInfiniteDimensional [SecondCountableTopology X]
    [CompletelyNormalSpace X] (h : ¬WeaklyInfiniteDimensionalSpace X) :
    ¬CountableDimensionalSpace X := fun _ ↦
  h countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The Hilbert cube is not countable-dimensional. -/
theorem hilbertCube_not_countableDimensional :
    ¬CountableDimensionalSpace (ℕ → unitInterval) :=
  not_countableDimensional_of_not_weaklyInfiniteDimensional
    not_weaklyInfiniteDimensionalSpace_hilbertCube

/-- The countable power `ℝ^ℕ` is not countable-dimensional. -/
theorem realPower_not_countableDimensional : ¬CountableDimensionalSpace (ℕ → ℝ) :=
  not_countableDimensional_of_not_weaklyInfiniteDimensional
    not_weaklyInfiniteDimensionalSpace_realPower

/-! ### Local connectedness -/

/-- A sum of locally connected spaces is locally connected. -/
theorem locallyConnected_sum [LocallyConnectedSpace X] [LocallyConnectedSpace Y] :
    LocallyConnectedSpace (X ⊕ Y) := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  rintro (x | y) U hU
  · obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance x (Sum.inl ⁻¹' U) (continuous_inl.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inl '' V, by simpa using hVU, isOpenMap_inl _ hVo, ⟨x, hxV, rfl⟩,
      hVc.image _ continuous_inl.continuousOn⟩
  · obtain ⟨V, hVU, hVo, hyV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      inferInstance y (Sum.inr ⁻¹' U) (continuous_inr.continuousAt.preimage_mem_nhds hU)
    exact ⟨Sum.inr '' V, by simpa using hVU, isOpenMap_inr _ hVo, ⟨y, hyV, rfl⟩,
      hVc.image _ continuous_inr.continuousOn⟩

/-- A sum with a left summand that is not locally connected is not locally connected. -/
theorem not_locallyConnected_sum_left (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inl : IsOpenEmbedding (Sum.inl : X → X ⊕ Y)).locallyConnectedSpace

/-- A sum with a right summand that is not locally connected is not locally connected. -/
theorem not_locallyConnected_sum_right (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X ⊕ Y) := fun _ ↦
  h (IsOpenEmbedding.inr : IsOpenEmbedding (Sum.inr : Y → X ⊕ Y)).locallyConnectedSpace

/-- A factor of a locally connected product with a nonempty other factor is locally connected
(the projection is open). -/
theorem locallyConnected_of_prod_left [Nonempty Y] [LocallyConnectedSpace (X × Y)] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    inferInstance (x, y) (U ×ˢ univ) (prod_mem_nhds hU Filter.univ_mem)
  refine ⟨Prod.fst '' V, ?_, isOpenMap_fst _ hVo, ⟨_, hxV, rfl⟩,
    hVc.image _ continuous_fst.continuousOn⟩
  rintro _ ⟨p, hp, rfl⟩
  exact (hVU hp).1

/-- A product with a left factor that is not locally connected (and a nonempty right factor) is
not locally connected. -/
theorem not_locallyConnected_prod_left [Nonempty Y] (h : ¬LocallyConnectedSpace X) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ h (locallyConnected_of_prod_left (Y := Y))

/-- A product with a right factor that is not locally connected (and a nonempty left factor) is
not locally connected. -/
theorem not_locallyConnected_prod_right [Nonempty X] (h : ¬LocallyConnectedSpace Y) :
    ¬LocallyConnectedSpace (X × Y) := fun _ ↦ by
  have _ : LocallyConnectedSpace (Y × X) :=
    (Homeomorph.prodComm X Y).symm.isOpenEmbedding.locallyConnectedSpace
  exact h (locallyConnected_of_prod_left (Y := X))

/-! ### Total path-disconnectedness -/

/-- A sum of totally path-disconnected spaces is totally path-disconnected. -/
theorem totallyPathDisconnected_sum [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X ⊕ Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  have hconst : ∀ t, (γ t).isLeft = (γ 0).isLeft := fun t ↦
    (continuous_isLeft.comp γ.continuous).isConst_of_preconnectedSpace.eq t 0
  have hb := hconst 1
  simp only [Path.source, Path.target] at hb
  rcases a with x | y <;> rcases b with x' | y'
  · let φ : X ⊕ Y → X := Sum.elim id fun _ ↦ x
    have hφ : Continuous φ := continuous_id.sumElim continuous_const
    have := TotallyPathDisconnectedSpace.eq_of_joined x x' ⟨(γ.map hφ).cast rfl rfl⟩
    rw [this]
  · simp only [Sum.isLeft_inr, Sum.isLeft_inl, Bool.false_eq_true] at hb
  · simp only [Sum.isLeft_inl, Sum.isLeft_inr, Bool.true_eq_false] at hb
  · let φ : X ⊕ Y → Y := Sum.elim (fun _ ↦ y) id
    have hφ : Continuous φ := continuous_const.sumElim continuous_id
    have := TotallyPathDisconnectedSpace.eq_of_joined y y' ⟨(γ.map hφ).cast rfl rfl⟩
    rw [this]

/-- A product of totally path-disconnected spaces is totally path-disconnected. -/
theorem totallyPathDisconnected_prod [TotallyPathDisconnectedSpace X]
    [TotallyPathDisconnectedSpace Y] : TotallyPathDisconnectedSpace (X × Y) := by
  refine ⟨fun a b ⟨γ⟩ ↦ Prod.ext ?_ ?_⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_fst⟩
  · exact TotallyPathDisconnectedSpace.eq_of_joined _ _ ⟨γ.map continuous_snd⟩

/-! ### Disconnectedness and compactness of summands -/

/-- A sum with a left summand that is not totally disconnected is not totally disconnected. -/
theorem not_totallyDisconnected_sum_left (h : ¬TotallyDisconnectedSpace X) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inl : IsEmbedding (Sum.inl : X → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum with a right summand that is not totally disconnected is not totally disconnected. -/
theorem not_totallyDisconnected_sum_right (h : ¬TotallyDisconnectedSpace Y) :
    ¬TotallyDisconnectedSpace (X ⊕ Y) := fun _ ↦
  h ⟨(IsEmbedding.inr : IsEmbedding (Sum.inr : Y → X ⊕ Y)).isTotallyDisconnected
    (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- A sum of locally compact spaces is locally compact. -/
theorem locallyCompact_sum [LocallyCompactSpace X] [LocallyCompactSpace Y] :
    LocallyCompactSpace (X ⊕ Y) := by
  refine ⟨?_⟩
  rintro (x | y) n hn
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds x (Sum.inl ⁻¹' n)
      (continuous_inl.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inl '' s, isOpenMap_inl.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inl⟩
  · obtain ⟨s, hs, hsn, hsc⟩ := LocallyCompactSpace.local_compact_nhds y (Sum.inr ⁻¹' n)
      (continuous_inr.continuousAt.preimage_mem_nhds hn)
    exact ⟨Sum.inr '' s, isOpenMap_inr.image_mem_nhds hs, by simpa using hsn,
      hsc.image continuous_inr⟩

/-- A sum with a left summand that is not compact is not compact. -/
theorem not_compact_sum_left (h : ¬CompactSpace X) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inl : IsClosedEmbedding (Sum.inl : X → X ⊕ Y)).compactSpace

/-- A sum with a right summand that is not compact is not compact. -/
theorem not_compact_sum_right (h : ¬CompactSpace Y) : ¬CompactSpace (X ⊕ Y) := fun _ ↦
  h (IsClosedEmbedding.inr : IsClosedEmbedding (Sum.inr : Y → X ⊕ Y)).compactSpace

/-- A product with a nonempty left factor and a noncompact right factor is not compact. -/
theorem not_compact_prod_right [Nonempty X] (h : ¬CompactSpace Y) : ¬CompactSpace (X × Y) :=
  fun _ ↦ h ⟨by simpa using (isCompact_univ (X := X × Y)).image continuous_snd⟩

/-- A product with a left factor that is not preconnected (and a nonempty right factor) is not
preconnected. -/
theorem not_preconnected_prod_left [Nonempty Y] (h : ¬PreconnectedSpace X) :
    ¬PreconnectedSpace (X × Y) := fun hp ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_fst.continuousOn⟩

/-- A product with a right factor that is not preconnected (and a nonempty left factor) is not
preconnected. -/
theorem not_preconnected_prod_right [Nonempty X] (h : ¬PreconnectedSpace Y) :
    ¬PreconnectedSpace (X × Y) := fun hp ↦
  h ⟨by simpa using (isPreconnected_univ (α := X × Y)).image _ continuous_snd.continuousOn⟩

/-! ### Group structures on products with a discrete factor -/

/-- If `X × D` admits a topological group structure, where `X` is preconnected and nonempty and
`D` is discrete, then `X` admits one: the connected component of the identity is a closed
subgroup homeomorphic to `X`. -/
theorem admitsTopologicalGroupStructure_of_prod_discrete {D : Type*} [TopologicalSpace D]
    [DiscreteTopology D] [PreconnectedSpace X] [AdmitsTopologicalGroupStructure (X × D)] :
    AdmitsTopologicalGroupStructure X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X × D)
  let _ : Group (X × D) := g
  let H := Subgroup.connectedComponentOfOne (X × D)
  set d₀ : D := (1 : X × D).2
  have hslice : connectedComponent (1 : X × D) = (Prod.snd ⁻¹' {d₀} : Set (X × D)) := by
    apply Subset.antisymm
    · exact (isClopen_discrete {d₀}).preimage continuous_snd |>.connectedComponent_subset rfl
    · intro p hp
      have hpre : IsPreconnected (range fun x : X ↦ (x, d₀)) :=
        isPreconnected_range (continuous_id.prodMk continuous_const)
      have h1 : ((1 : X × D).1, d₀) = (1 : X × D) := rfl
      have hsub := hpre.subset_connectedComponent (x := (1 : X × D)) ⟨_, h1⟩
      have : p = (p.1, d₀) := Prod.ext rfl hp
      exact hsub ⟨p.1, this.symm⟩
  have hmem : ∀ x : X, (x, d₀) ∈ H := fun x ↦ by
    change (x, d₀) ∈ connectedComponent (1 : X × D)
    rw [hslice]
    rfl
  let e : X ≃ₜ H :=
    { toFun := fun x ↦ ⟨(x, d₀), hmem x⟩
      invFun := fun p ↦ p.val.1
      left_inv := fun x ↦ rfl
      right_inv := fun p ↦ by
        have hp : p.val.2 = d₀ := by
          have : p.val ∈ connectedComponent (1 : X × D) := p.property
          rw [hslice] at this
          exact this
        exact Subtype.ext (Prod.ext rfl hp.symm)
      continuous_toFun := (continuous_id.prodMk continuous_const).subtype_mk _
      continuous_invFun := continuous_fst.comp continuous_subtypeVal }
  have _ : AdmitsTopologicalGroupStructure H := ⟨⟨inferInstance, inferInstance⟩⟩
  exact Homeomorph.admitsTopologicalGroupStructure_of_homeomorph e.symm

end TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit

end
end _Consolidated_007

-- Source: Sweep29HHilbertCube.lean
section _Consolidated_008

/-!
# Small supported homeomorphisms of the Hilbert cube

We show that the Hilbert cube `ℕ → unitInterval` is locally bumpable
(`Sweep29HTwoHomogeneous.LocalBump`): every point `x` and open `U ∋ x` admit an open `V`,
`x ∈ V ⊆ U`, such that `x` is carried to every point of `V` by a homeomorphism fixing every point
outside `U`. We also show that the complement of a point of the Hilbert cube is connected.

By homogeneity of the Hilbert cube (Keller's theorem, `PolishSpaces.hilbertCube_homogeneous`) it
suffices to work at the centre `(1/2, 1/2, ...)`. Inside a box `|z_j - 1/2| < ε`, `j < N`, the
coordinates from `N` on are moved first, by a homeomorphism `z ↦ (z_{<N}, Φ(μ(z_{<N}), z_{≥N}))`
where `Φ` is an isotopy of the Hilbert cube from the identity carrying the centre to the target
(built from the library's boundary-pushing isotopy `PolishSpaces.exists_isotopy_to_pseudoInterior`
followed by coordinatewise tent maps) and `μ` is a cut-off that is `1` on the smaller box and `0`
outside the larger one. The first `N` coordinates are then moved one at a time by shears
`z ↦ z[i ↦ τ_s(z_i)]`, where `τ_s(x) = x + s · max(0, 1 - |x - 1/2| / ε)` is an increasing tent
map and the parameter `s` is cut off by the other first `N` coordinates. Each of these maps is a
continuous bijection of the compact Hausdorff Hilbert cube, hence a homeomorphism, and each fixes
every point outside the box.

The complement of a point `p` is the union of the slices `{z | z_k = v}` with `v ≠ p_k`, which are
connected and are chained together by nonempty intersections.

Standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set unitInterval Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube

/-- The tent bump of half-width `ε` centred at `1/2`. -/
private noncomputable def bump (ε x : ℝ) : ℝ := max 0 (1 - |x - 1 / 2| / ε)

/-- tent -/
private noncomputable def tent (ε s x : ℝ) : ℝ := x + s * bump ε x

private theorem continuous_bump (ε : ℝ) : Continuous (bump ε) := by unfold bump; fun_prop

private theorem bump_lip {ε : ℝ} (hε : 0 < ε) (x y : ℝ) : |bump ε y - bump ε x| ≤ |y - x| / ε := by
  unfold bump
  rw [max_comm 0, max_comm 0]
  refine (abs_max_sub_max_le_abs _ _ (0 : ℝ)).trans ?_
  rw [show 1 - |y - 1 / 2| / ε - (1 - |x - 1 / 2| / ε) = (|x - 1 / 2| - |y - 1 / 2|) / ε by ring,
    abs_div, abs_of_pos hε]
  refine div_le_div_of_nonneg_right ?_ hε.le
  calc |(|x - 1 / 2| - |y - 1 / 2|)| ≤ |(x - 1 / 2) - (y - 1 / 2)| :=
        abs_abs_sub_abs_le_abs_sub _ _
    _ = |y - x| := by rw [abs_sub_comm]; ring_nf

private theorem strictMono_tent {ε s : ℝ} (hε : 0 < ε) (hs : |s| < ε) : StrictMono (tent ε s) := by
  intro x y hxy
  unfold tent
  have h1 : |s * (bump ε y - bump ε x)| ≤ |s| * ((y - x) / ε) := by
    rw [abs_mul]
    have := bump_lip hε x y
    rw [abs_of_pos (sub_pos.2 hxy)] at this
    exact mul_le_mul_of_nonneg_left this (abs_nonneg _)
  have h2 : |s| * ((y - x) / ε) < y - x := by
    rw [mul_div_assoc', div_lt_iff₀ hε]
    have : 0 < y - x := sub_pos.2 hxy
    nlinarith
  have h3 := neg_abs_le (s * (bump ε y - bump ε x))
  nlinarith

private theorem bump_eq_zero {ε x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : bump ε x = 0 := by
  unfold bump
  apply max_eq_left
  rw [sub_nonpos, le_div_iff₀ hε]; linarith

private theorem tent_of_far {ε s x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : tent ε s x = x := by
  simp only [tent, bump_eq_zero hε hx, mul_zero, add_zero]

private theorem tent_half (ε s : ℝ) : tent ε s (1 / 2) = 1 / 2 + s := by
  simp only [tent, one_div, bump, sub_self, abs_zero, zero_div, sub_zero, zero_le_one,
      sup_of_le_right, mul_one]

private theorem tent_zero_left (ε x : ℝ) : tent ε 0 x = x := by simp only [tent, zero_mul, add_zero]

private theorem tent_zero {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) : tent ε s 0 = 0 :=
  tent_of_far hε (by rw [zero_sub, abs_neg, abs_of_pos (by norm_num : (0:ℝ) < 1 / 2)]; exact hε2)

private theorem tent_one {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) : tent ε s 1 = 1 :=
  tent_of_far hε (by norm_num; exact hε2)

/-- The tent map on the unit interval (clamped). -/
private noncomputable def tentI (ε s : ℝ) (x : I) : I := projIcc 0 1 zero_le_one (tent ε s x)

private theorem continuous_tentI {X : Type*} [TopologicalSpace X] (ε : ℝ) {f : X → ℝ} {g : X → I}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun x ↦ tentI ε (f x) (g x) := by
  unfold tentI tent
  have := continuous_bump ε
  exact continuous_projIcc.comp (by fun_prop)

private theorem tentI_val {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (hs : |s| < ε) (x : I) :
    (tentI ε s x : ℝ) = tent ε s x := by
  have hm := strictMono_tent hε hs
  have h0 : 0 ≤ tent ε s x := by
    rw [← tent_zero (s := s) hε hε2]; exact hm.monotone x.property.1
  have h1 : tent ε s x ≤ 1 := by
    rw [← tent_one (s := s) hε hε2]; exact hm.monotone x.property.2
  simp only [tentI, projIcc, h1, inf_of_le_right, h0, sup_of_le_right]

private theorem bijective_tentI {ε s : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (hs : |s| < ε) :
    Function.Bijective (tentI ε s) := by
  refine ⟨fun x y hxy ↦ ?_, fun y ↦ ?_⟩
  · have := congrArg Subtype.val hxy
    rw [tentI_val hε hε2 hs, tentI_val hε hε2 hs] at this
    exact Subtype.ext ((strictMono_tent hε hs).injective this)
  · have hc : ContinuousOn (tent ε s) (Icc 0 1) := by
      unfold tent; exact (by have := continuous_bump ε; fun_prop : Continuous _).continuousOn
    obtain ⟨x, hx, hxy⟩ := intermediate_value_Icc zero_le_one hc
      (show (y : ℝ) ∈ Icc (tent ε s 0) (tent ε s 1) by
        rw [tent_zero hε hε2, tent_one hε hε2]; exact y.property)
    exact ⟨⟨x, hx⟩, Subtype.ext (by rw [tentI_val hε hε2 hs]; exact hxy)⟩


/-! ### Shears of the Hilbert cube -/


/-- A homeomorphism of the compact Hausdorff Hilbert cube from a continuous bijection. -/
private noncomputable def homeoOfBij (f : (ℕ → I) → (ℕ → I)) (hc : Continuous f)
    (hb : Function.Bijective f) :
    (ℕ → I) ≃ₜ (ℕ → I) :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hb) hc

private theorem homeoOfBij_apply (f : (ℕ → I) → (ℕ → I)) (hc : Continuous f)
    (hb : Function.Bijective f) (z : (ℕ → I)) :
    homeoOfBij f hc hb z = f z := rfl

/-- The shear changing coordinate `i` by a tent map whose parameter depends on the point. -/
private noncomputable def coordShear (ε : ℝ) (i : ℕ) (sg : (ℕ → I) → ℝ) (z : (ℕ → I)) : (ℕ → I) :=
  Function.update z i (tentI ε (sg z) (z i))

private theorem continuous_coordShear (ε : ℝ) (i : ℕ) {sg : (ℕ → I) → ℝ} (hsg : Continuous sg) :
    Continuous (coordShear ε i sg) := by
  have h : Continuous fun z : (ℕ → I) ↦ tentI ε (sg z) (z i) :=
    continuous_tentI ε hsg (continuous_apply i)
  exact continuous_id.update i h

private theorem bijective_coordShear {ε : ℝ} (hε : 0 < ε) (hε2 : ε ≤ 1 / 2) (i : ℕ)
    {sg : (ℕ → I) → ℝ}
    (hsg : ∀ z, |sg z| < ε) (hsgi : ∀ z (t : I), sg (Function.update z i t) = sg z) :
    Function.Bijective (coordShear ε i sg) := by
  refine ⟨fun z w hzw ↦ ?_, fun w ↦ ?_⟩
  · have hj : ∀ j, j ≠ i → z j = w j := fun j hj ↦ by
      simpa only [coordShear, Function.update_of_ne hj] using congrFun hzw j
    have hzw' : Function.update z i (w i) = w := by
      ext1 j
      by_cases h : j = i
      · subst h; simp only [Function.update_self]
      · simp only [Function.update_of_ne h, hj j h]
    have hsgzw : sg z = sg w := by rw [← hsgi z (w i), hzw']
    have hi := congrFun hzw i
    simp only [coordShear, Function.update_self, hsgzw] at hi
    have := (bijective_tentI hε hε2 (hsg w)).1 hi
    ext1 j
    by_cases h : j = i
    · subst h; exact this
    · exact hj j h
  · obtain ⟨x, hx⟩ := (bijective_tentI hε hε2 (hsg w)).2 (w i)
    refine ⟨Function.update w i x, ?_⟩
    simp only [coordShear, hsgi, Function.update_self, hx, Function.update_idem,
      Function.update_eq_self]

/-- The shear moving the coordinates from `N` on by an isotopy whose time depends on the first
`N` coordinates. -/
private noncomputable def tailShear (N : ℕ) (μ : (ℕ → I) → I) (Φ : I × (ℕ → I) → (ℕ → I))
    (z : ℕ → I) : ℕ → I :=
  fun k ↦ if k < N then z k else Φ (μ z, fun j ↦ z (N + j)) (k - N)

private theorem continuous_tailShear (N : ℕ) {μ : (ℕ → I) → I} {Φ : I × (ℕ → I) → (ℕ → I)}
    (hμ : Continuous μ)
    (hΦ : Continuous Φ) : Continuous (tailShear N μ Φ) := by
  refine continuous_pi fun k ↦ ?_
  by_cases hk : k < N
  · simpa only [tailShear, hk, ↓reduceIte] using continuous_apply k
  · simp only [tailShear, hk, ite_false]
    exact (continuous_apply _).comp
      (hΦ.comp (hμ.prodMk (continuous_pi fun j ↦ continuous_apply (N + j))))

private theorem bijective_tailShear (N : ℕ) {μ : (ℕ → I) → I} {Φ : I × (ℕ → I) → (ℕ → I)}
    (hμ : ∀ z w : (ℕ → I), (∀ k < N, z k = w k) → μ z = μ w)
    (hΦ : ∀ t, Function.Bijective fun z ↦ Φ (t, z)) :
    Function.Bijective (tailShear N μ Φ) := by
  refine ⟨fun z w hzw ↦ ?_, fun w ↦ ?_⟩
  · have hlow : ∀ k < N, z k = w k := fun k hk ↦ by
      simpa only [tailShear, hk, ↓reduceIte] using congrFun hzw k
    have hμzw := hμ z w hlow
    have htail : (fun j ↦ z (N + j)) = fun j ↦ w (N + j) := by
      apply (hΦ (μ w)).1
      ext1 j
      have := congrFun hzw (N + j)
      simpa only [tailShear, add_lt_iff_neg_left, not_lt_zero, ↓reduceIte, hμzw,
          add_tsub_cancel_left] using this
    ext1 k
    by_cases hk : k < N
    · exact hlow k hk
    · have := congrFun htail (k - N)
      rwa [Nat.add_sub_cancel' (not_lt.1 hk)] at this
  · obtain ⟨u, hu⟩ := (hΦ (μ w)).2 fun j ↦ w (N + j)
    let z : (ℕ → I) := fun k ↦ if k < N then w k else u (k - N)
    have hμz : μ z = μ w := hμ z w fun k hk ↦ by simp only [hk, ↓reduceIte, z]
    have hshift : (fun j ↦ z (N + j)) = u := by
      ext1 j; simp only [add_lt_iff_neg_left, not_lt_zero, ↓reduceIte, add_tsub_cancel_left, z]
    refine ⟨z, ?_⟩
    ext1 k
    by_cases hk : k < N
    · simp only [tailShear, hk, ↓reduceIte, z]
    · simp only [tailShear, hk, ite_false, hμz, hshift, hu]
      rw [Nat.add_sub_cancel' (not_lt.1 hk)]

/-! ### An isotopy of the Hilbert cube from the identity moving the centre anywhere -/

/-- The centre of the Hilbert cube. -/
private noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

private theorem exists_isotopy (y : ℕ → I) : ∃ Φ : I × (ℕ → I) → (ℕ → I), Continuous Φ ∧
    (∀ t, Function.Bijective fun z ↦ Φ (t, z)) ∧ (∀ z, Φ (0, z) = z) ∧
    Φ (1, fun _ ↦ half) = y := by
  obtain ⟨F, G, -, hG, hGF, hFG, hF0, hy, -⟩ :=
    TopologyByExample.PolishSpaces.exists_isotopy_to_pseudoInterior y y
  set y' := F (1, y)
  have hs : ∀ (t : I) k, |(t : ℝ) * ((y' k : ℝ) - 1 / 2)| < 1 / 2 := fun t k ↦ by
    have h1 := hy k
    have ht := t.property
    rw [abs_mul, abs_of_nonneg ht.1]
    have : |(y' k : ℝ) - 1 / 2| < 1 / 2 := by rw [abs_lt]; constructor <;> linarith [h1.1, h1.2]
    calc (t : ℝ) * |(y' k : ℝ) - 1 / 2| ≤ 1 * |(y' k : ℝ) - 1 / 2| :=
          mul_le_mul_of_nonneg_right ht.2 (abs_nonneg _)
      _ < 1 / 2 := by rw [one_mul]; exact this
  let P : I × (ℕ → I) → (ℕ → I) := fun p k ↦
    tentI (1 / 2) ((p.1 : ℝ) * ((y' k : ℝ) - 1 / 2)) (p.2 k)
  have hPc : Continuous P := continuous_pi fun k ↦
    continuous_tentI _ ((continuous_subtypeVal.comp continuous_fst).mul continuous_const)
      ((continuous_apply k).comp continuous_snd)
  have hPb : ∀ t, Function.Bijective fun z ↦ P (t, z) := fun t ↦ by
    have hb : ∀ k, Function.Bijective (tentI (1 / 2) ((t : ℝ) * ((y' k : ℝ) - 1 / 2))) :=
      fun k ↦ bijective_tentI (by norm_num) le_rfl (hs t k)
    refine ⟨fun z w h ↦ funext fun k ↦ (hb k).1 (congrFun h k), fun w ↦ ?_⟩
    choose x hx using fun k ↦ (hb k).2 (w k)
    exact ⟨x, funext hx⟩
  refine ⟨fun p ↦ G (p.1, P p), hG.comp (continuous_fst.prodMk hPc), fun t ↦ ?_, fun z ↦ ?_, ?_⟩
  · refine ⟨fun z w h ↦ (hPb t).1 ?_, fun w ↦ ?_⟩
    · have := congrArg (fun v ↦ F (t, v)) h
      simpa only [hFG] using this
    · obtain ⟨z, hz⟩ := (hPb t).2 (F (t, w))
      exact ⟨z, by simp only [hz, hGF]⟩
  · have hP0 : P (0, z) = z := funext fun k ↦ Subtype.ext (by
      rw [tentI_val (by norm_num) le_rfl (by simp)]
      simp only [tent, Icc.coe_zero, one_div, zero_mul, add_zero])
    simp only [hP0]
    simpa only [hF0] using hGF 0 z
  · have hP1 : P (1, fun _ ↦ half) = y' := funext fun k ↦ Subtype.ext (by
      rw [tentI_val (by norm_num) le_rfl (by simpa using hs 1 k)]
      change tent (1 / 2) (((1 : I) : ℝ) * ((y' k : ℝ) - 1 / 2)) (1 / 2) = y' k
      rw [tent_half]; simp only [one_div, Icc.coe_one, one_mul, add_sub_cancel])
    simp only [hP1, y', hGF]

/-! ### Small supported homeomorphisms at the centre -/

/-- A cut-off function: `1` within `ε / 2` of `1 / 2` and `0` from `ε` on. -/
private noncomputable def cut (ε x : ℝ) : ℝ := min 1 (max 0 (2 - 2 * |x - 1 / 2| / ε))

private theorem continuous_cut (ε : ℝ) : Continuous (cut ε) := by unfold cut; fun_prop

private theorem cut_nonneg (ε x : ℝ) : 0 ≤ cut ε x := le_min zero_le_one (le_max_left _ _)

private theorem cut_le_one (ε x : ℝ) : cut ε x ≤ 1 := min_le_left _ _

private theorem cut_eq_one {ε x : ℝ} (hε : 0 < ε) (hx : |x - 1 / 2| < ε / 2) : cut ε x = 1 := by
  unfold cut
  apply min_eq_left
  refine le_max_of_le_right ?_
  have : 2 * |x - 1 / 2| / ε < 1 := by rw [div_lt_one hε]; linarith
  linarith

private theorem cut_eq_zero {ε x : ℝ} (hε : 0 < ε) (hx : ε ≤ |x - 1 / 2|) : cut ε x = 0 := by
  unfold cut
  have : 2 ≤ 2 * |x - 1 / 2| / ε := by rw [le_div_iff₀ hε]; linarith
  rw [max_eq_left (by linarith)]
  exact min_eq_right zero_le_one

private theorem prod_cut_mem (ε : ℝ) (S : Finset ℕ) (z : ℕ → I) :
    0 ≤ ∏ j ∈ S, cut ε (z j) ∧ ∏ j ∈ S, cut ε (z j) ≤ 1 :=
  ⟨Finset.prod_nonneg fun _ _ ↦ cut_nonneg _ _,
    Finset.prod_le_one₀ (fun _ _ ↦ cut_nonneg _ _) fun _ _ ↦ cut_le_one _ _⟩

private theorem exists_box {U : Set (ℕ → I)} (hU : IsOpen U) (hc : (fun _ ↦ half) ∈ U) :
    ∃ N : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 2 ∧
      ∀ z : ℕ → I, (∀ j < N, |(z j : ℝ) - 1 / 2| < ε) → z ∈ U := by
  have hmem : U ∈ 𝓝 (fun _ ↦ half) := hU.mem_nhds hc
  rw [nhds_pi, Filter.mem_pi'] at hmem
  obtain ⟨S, t, ht, hsub⟩ := hmem
  choose r hr hrt using fun i ↦ Metric.mem_nhds_iff.1 (ht i)
  let N : ℕ := S.sup id + 1
  have hNne : (Finset.range N).Nonempty := ⟨0, by simp [N]⟩
  let ε : ℝ := min (1 / 2) ((Finset.range N).inf' hNne r)
  have hεpos : 0 < ε := lt_min (by norm_num) ((Finset.lt_inf'_iff hNne).2 fun i _ ↦ hr i)
  refine ⟨N, ε, hεpos, min_le_left _ _, fun z hz ↦ hsub fun i hi ↦ hrt i ?_⟩
  have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  calc |(z i : ℝ) - (half : ℝ)| < ε := hz i hiN
    _ ≤ (Finset.range N).inf' hNne r := min_le_right _ _
    _ ≤ r i := Finset.inf'_le _ (Finset.mem_range.2 hiN)

private theorem localBump_center (U : Set (ℕ → I)) (hU : IsOpen U) (hc : (fun _ ↦ half) ∈ U) :
    ∃ V : Set (ℕ → I), IsOpen V ∧ (fun _ ↦ half) ∈ V ∧ V ⊆ U ∧
      ∀ y ∈ V, ∃ h : (ℕ → I) ≃ₜ (ℕ → I), h (fun _ ↦ half) = y ∧ ∀ z, z ∉ U → h z = z := by
  obtain ⟨N, ε, hε, hε2, hbox⟩ := exists_box hU hc
  let V : Set (ℕ → I) := {z | ∀ j < N, |(z j : ℝ) - 1 / 2| < ε / 2}
  have hVeq : V = ⋂ j ∈ Finset.range N, {z : ℕ → I | |(z j : ℝ) - 1 / 2| < ε / 2} := by
    ext z; simp only [one_div, mem_ofPred_eq, Finset.mem_range, mem_iInter, V]
  have hVo : IsOpen V := by
    rw [hVeq]
    exact isOpen_biInter_finset fun j _ ↦ isOpen_lt
      ((continuous_abs.comp ((continuous_subtypeVal.comp (continuous_apply j)).sub
        continuous_const))) continuous_const
  have hhalf : ((half : I) : ℝ) = 1 / 2 := rfl
  have hh0 : |((half : I) : ℝ) - 1 / 2| < ε / 2 := by
    rw [hhalf, sub_self, abs_zero]; positivity
  refine ⟨V, hVo, fun j _ ↦ hh0, fun z hz ↦ hbox z fun j hj ↦
    (hz j hj).trans (by linarith), fun y hy ↦ ?_⟩
  -- the tail shear
  obtain ⟨Φ, hΦc, hΦb, hΦ0, hΦ1⟩ := exists_isotopy fun j ↦ y (N + j)
  let μ : (ℕ → I) → I := fun z ↦ projIcc 0 1 zero_le_one (∏ j ∈ Finset.range N, cut ε (z j))
  have hμc : Continuous μ := continuous_projIcc.comp (continuous_finsetProd _ fun j _ ↦
    (continuous_cut ε).comp (continuous_subtypeVal.comp (continuous_apply j)))
  have hμN : ∀ z w : ℕ → I, (∀ k < N, z k = w k) → μ z = μ w := fun z w h ↦ by
    simp only [μ]
    congr 1
    exact Finset.prod_congr rfl fun j hj ↦ by rw [h j (Finset.mem_range.1 hj)]
  let T : (ℕ → I) ≃ₜ (ℕ → I) := homeoOfBij (tailShear N μ Φ)
    (continuous_tailShear N hμc hΦc) (bijective_tailShear N hμN hΦb)
  -- the coordinate shears
  let sg : ℕ → (ℕ → I) → ℝ := fun i z ↦
    ((y i : ℝ) - 1 / 2) * ∏ j ∈ (Finset.range N).erase i, cut ε (z j)
  have hsgc : ∀ i, Continuous (sg i) := fun i ↦ continuous_const.mul
    (continuous_finsetProd ((Finset.range N).erase i) fun j _ ↦
      (continuous_cut ε).comp (continuous_subtypeVal.comp (continuous_apply j)))
  have hsgb : ∀ i, i < N → ∀ z, |sg i z| < ε := fun i hi z ↦ by
    obtain ⟨h0, h1⟩ := prod_cut_mem ε ((Finset.range N).erase i) z
    simp only [sg, abs_mul, abs_of_nonneg h0]
    calc |(y i : ℝ) - 1 / 2| * _ ≤ |(y i : ℝ) - 1 / 2| * 1 :=
          mul_le_mul_of_nonneg_left h1 (abs_nonneg _)
      _ < ε := by rw [mul_one]; linarith [hy i hi]
  have hsgi : ∀ i z (t : I), sg i (Function.update z i t) = sg i z := fun i z t ↦ by
    simp only [sg]
    congr 1
    exact Finset.prod_congr rfl fun j hj ↦ by
      rw [Function.update_of_ne (Finset.ne_of_mem_erase hj)]
  let S : ℕ → (ℕ → I) ≃ₜ (ℕ → I) := fun i ↦
    if hi : i < N then homeoOfBij (coordShear ε i (sg i)) (continuous_coordShear ε i (hsgc i))
      (bijective_coordShear hε hε2 i (hsgb i hi) (hsgi i)) else Homeomorph.refl _
  let H : ℕ → (ℕ → I) ≃ₜ (ℕ → I) := fun n ↦ Nat.rec T (fun i h ↦ h.trans (S i)) n
  have hH0 : H 0 = T := rfl
  have hHs : ∀ n, H (n + 1) = (H n).trans (S n) := fun _ ↦ rfl
  refine ⟨H N, ?_, fun z hzU ↦ ?_⟩
  · -- the centre goes to `y`
    have key : ∀ n ≤ N, ∀ k, H n (fun _ ↦ half) k = if n ≤ k ∧ k < N then half else y k := by
      intro n
      induction n with
      | zero =>
        intro _ k
        rw [hH0]
        change tailShear N μ Φ _ k = _
        have hμ1 : μ (fun _ ↦ half) = 1 := by
          simp only [μ]
          rw [Finset.prod_eq_one fun j _ ↦ cut_eq_one hε hh0]
          simp only [projIcc_right, Icc.mk_one]
        by_cases hk : k < N
        · simp only [tailShear, hk, ↓reduceIte, zero_le, and_self]
        · simp only [tailShear, hk, ite_false, hμ1, hΦ1, and_false]
          rw [Nat.add_sub_cancel' (not_lt.1 hk)]
      | succ n ih =>
        intro hn k
        have ih' := ih (Nat.le_of_succ_le hn)
        rw [hHs]
        change S n (H n (fun _ ↦ half)) k = _
        have hnN : n < N := hn
        simp only [S, hnN, dite_true]
        change coordShear ε n (sg n) (H n (fun _ ↦ half)) k = _
        set p := H n (fun _ ↦ half)
        have hpn : p n = half := by simpa only [Std.le_refl, hnN, and_self, ↓reduceIte] using ih' n
        have hsgp : sg n p = (y n : ℝ) - 1 / 2 := by
          simp only [sg]
          rw [Finset.prod_eq_one fun j hj ↦ cut_eq_one hε ?_, mul_one]
          rw [ih' j]
          split_ifs
          · exact hh0
          · exact hy j (Finset.mem_range.1 (Finset.mem_of_mem_erase hj))
        unfold coordShear
        by_cases hkn : k = n
        · subst hkn
          rw [Function.update_self, hsgp, hpn]
          simp only [Nat.not_succ_le_self, false_and, ite_false]
          apply Subtype.ext
          rw [tentI_val hε hε2 (hsgp ▸ hsgb k hnN p)]
          rw [hhalf, tent_half]; ring
        · rw [Function.update_of_ne hkn, ih' k]
          congr 1
          apply propext
          constructor
          · rintro ⟨h1, h2⟩; exact ⟨Nat.succ_le_of_lt (lt_of_le_of_ne h1 (Ne.symm hkn)), h2⟩
          · rintro ⟨h1, h2⟩; exact ⟨Nat.le_of_succ_le h1, h2⟩
    funext k
    rw [key N le_rfl k]
    simp only [ite_eq_right_iff, isEmpty_Prop, not_and, not_lt, imp_self, IsEmpty.forall_iff]
  · -- points outside the box are fixed
    have hzB : ∃ j < N, ε ≤ |(z j : ℝ) - 1 / 2| := by
      by_contra hne
      push Not at hne
      exact hzU (hbox z hne)
    obtain ⟨j, hjN, hj⟩ := hzB
    have hfixT : T z = z := by
      have hμ0 : μ z = 0 := by
        simp only [μ]
        rw [Finset.prod_eq_zero (Finset.mem_range.2 hjN) (cut_eq_zero hε hj)]
        simp only [projIcc_left, Icc.mk_zero]
      funext k
      change tailShear N μ Φ z k = z k
      by_cases hk : k < N
      · simp only [tailShear, hk, ↓reduceIte]
      · simp only [tailShear, hk, ite_false, hμ0, hΦ0]
        rw [Nat.add_sub_cancel' (not_lt.1 hk)]
    have hfixS : ∀ i, S i z = z := fun i ↦ by
      by_cases hi : i < N
      · simp only [S, hi, dite_true]
        change coordShear ε i (sg i) z = z
        unfold coordShear
        by_cases hij : j = i
        · subst hij
          rw [Function.update_eq_self_iff]
          apply Subtype.ext
          rw [tentI_val hε hε2 (hsgb j hi z), tent_of_far hε hj]
        · have hsg0 : sg i z = 0 := by
            simp only [sg]
            rw [Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hij, Finset.mem_range.2 hjN⟩)
              (cut_eq_zero hε hj), mul_zero]
          rw [hsg0, Function.update_eq_self_iff]
          apply Subtype.ext
          rw [tentI_val hε hε2 (by simpa only [abs_zero] using hε), tent_zero_left]
      · simp only [hi, ↓reduceDIte, Homeomorph.refl_apply, id_eq, S]
    have : ∀ n, H n z = z := fun n ↦ by
      induction n with
      | zero => exact hfixT
      | succ n ih => rw [hHs, Homeomorph.trans_apply, ih, hfixS]
    exact this N

/-! ### Consequences -/

open TopologyByExample TopologyByExample.OpenProblems.Solutions.Sweep29HTwoHomogeneous

/-- The Hilbert cube `ℕ → unitInterval` is locally bumpable. -/
theorem hilbertCube_localBump : LocalBump (ℕ → I) := by
  intro x U hU hxU
  obtain ⟨g, hgx⟩ := TopologyByExample.PolishSpaces.hilbertCube_homogeneous.out (fun _ ↦ half) x
  let U₀ : Set (ℕ → I) := g ⁻¹' U
  have hcU₀ : (fun _ ↦ half) ∈ U₀ := by change g _ ∈ U; rw [hgx]; exact hxU
  obtain ⟨V₀, hV₀o, hcV₀, hV₀U₀, hV₀⟩ := localBump_center U₀ (hU.preimage g.continuous) hcU₀
  refine ⟨g '' V₀, g.isOpenMap _ hV₀o, ⟨_, hcV₀, hgx⟩,
    by rintro _ ⟨z, hz, rfl⟩; exact hV₀U₀ hz, fun y ⟨y₀, hy₀, hy⟩ ↦ ?_⟩
  subst hy
  obtain ⟨h₀, hh₀c, hh₀⟩ := hV₀ y₀ hy₀
  refine ⟨g.symm.trans (h₀.trans g), ?_, fun z hzU ↦ ?_⟩
  · simp only [Homeomorph.trans_apply]
    rw [show g.symm x = fun _ ↦ half from g.injective (by simp [hgx]), hh₀c]
  · simp only [Homeomorph.trans_apply]
    rw [hh₀ (g.symm z) (fun hmem ↦ hzU (by simpa [U₀] using hmem)), g.apply_symm_apply]

/-- Removing a point from the Hilbert cube leaves a preconnected set. -/
theorem hilbertCube_isPreconnected_compl_singleton (p : ℕ → I) :
    IsPreconnected ({p}ᶜ : Set (ℕ → I)) := by
  let ι := {kv : ℕ × I // kv.2 ≠ p kv.1}
  let s : ι → Set (ℕ → I) := fun kv ↦ {z | z kv.val.1 = kv.val.2}
  have hs : ∀ kv, IsPreconnected (s kv) := fun kv ↦ by
    classical
    have : s kv = Set.pi univ
        (Function.update (fun _ : ℕ ↦ (univ : Set I)) kv.val.1 ({kv.val.2} : Set I)) := by
      ext z
      simp only [s, mem_ofPred_eq, mem_univ_pi]
      constructor
      · intro h i
        by_cases hi : i = kv.val.1
        · subst hi; simp only [ne_eq, Function.update_self, h, mem_singleton_iff]
        · simp only [ne_eq, Function.update_of_ne hi, mem_univ]
      · intro h; simpa only [ne_eq, Function.update_self, mem_singleton_iff] using h kv.val.1
    rw [this]
    exact isPreconnected_univ_pi fun i ↦ by
      by_cases hi : i = kv.val.1
      · subst hi; simpa only [ne_eq, Function.update_self] using isPreconnected_singleton
      · simpa only [ne_eq, Function.update_of_ne hi] using isPreconnected_univ
  have hU : (⋃ kv, s kv) = {p}ᶜ := by
    ext z
    simp only [mem_iUnion, mem_compl_singleton_iff, s, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨⟨k, v⟩, hv⟩, h⟩ hzp
      subst hzp
      exact hv h.symm
    · intro hz
      obtain ⟨k, hk⟩ := Function.ne_iff.1 hz
      exact ⟨⟨⟨k, z k⟩, hk⟩, rfl⟩
  have hmeet : ∀ a b : ι, a.val.1 ≠ b.val.1 → (s a ∩ s b).Nonempty := fun a b hab ↦ by
    classical
    refine ⟨Function.update (fun _ ↦ b.val.2) a.val.1 a.val.2, ?_, ?_⟩
    · simp only [ne_eq, mem_ofPred_eq, Function.update_self, s]
    · simp only [ne_eq, mem_ofPred_eq, Function.update_of_ne hab.symm, s]
  rw [← hU]
  refine IsPreconnected.iUnion_of_reflTransGen hs fun a b ↦ ?_
  let l : ℕ := a.val.1 + b.val.1 + 1
  obtain ⟨c, hc⟩ := exists_ne (p l)
  let m : ι := ⟨⟨l, c⟩, hc⟩
  have hal : a.val.1 ≠ l := by simp only [l]; omega
  have hbl : l ≠ b.val.1 := by simp only [l]; omega
  exact Relation.ReflTransGen.tail (Relation.ReflTransGen.single (hmeet a m hal)) (hmeet m b hbl)

end TopologyByExample.OpenProblems.Solutions.Sweep29HHilbertCube

end
end _Consolidated_008

-- Source: Sweep29DWitnesses.lean
section _Consolidated_009

/-!
# Small sums witnessing homeomorphism-group rows

Profiles of a few disjoint sums of library spaces, used as witnesses for open rows of the
homeomorphism-group study. Throughout, `ℤᵘ` is the upper (right order) topology on `ℤ`
(`RightOrderIntegers`), whose homeomorphisms are the translations.

* `ℤᵘ ⊕ Unit`: an isolated point added to `ℤᵘ`. Every homeomorphism fixes the isolated point
  (a connected space with two points cannot be mapped into a totally disconnected summand), so the
  fixed-point property holds, while the orbits (`ℤᵘ` and the point) are open.
* `ℤᵘ ⊕ ℕᵘ` with `ℕᵘ` the upper topology on `ℕ`: the two connected summands are not
  homeomorphic (`ℕᵘ` is compact), so homeomorphisms preserve them, and the rigid infinite summand
  `ℕᵘ` contributes infinitely many orbits.
* `ℤᵘ ⊕ ℕ` with `ℕ` discrete, `ℤᵘ ⊕ ℤᵘ`, `ℤᵘ ⊕ Fin 3`, the cofinite topology on `ℕ` plus a
  point, the Sierpiński space plus a point, the upper topology on `ω₁` plus `ℤᵘ`, `Fin 3` times the
  Sierpiński space, and the rigid open dendrite plus a two-point discrete space.

All arguments are short arguments of our own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

open TopologyByExample TopologyByExample.HomeoGroups
open TopologyByExample.OpenProblems.Solutions.Sweep29DHomeo

universe u v

/-! ### General helpers -/

section Helpers

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- If the left summand is not `T₂`, neither is the sum. -/
theorem not_t2Space_sum_left (h : ¬T2Space X) : ¬T2Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t2Space

/-- If the left summand is not `T₁`, neither is the sum. -/
theorem not_t1Space_sum_left (h : ¬T1Space X) : ¬T1Space (X ⊕ Y) := fun _ ↦
  h (IsEmbedding.inl (X := X) (Y := Y)).t1Space

/-- If the left summand is not `T₂`, the sum is not metrizable. -/
theorem not_metrizableSpace_sum_left (h : ¬T2Space X) : ¬MetrizableSpace (X ⊕ Y) := fun _ ↦
  not_t2Space_sum_left (Y := Y) h inferInstance

/-- If the left summand is not strongly locally homogeneous, neither is the sum. -/
theorem not_slh_sum_left (h : ¬StronglyLocallyHomogeneousSpace X) :
    ¬StronglyLocallyHomogeneousSpace (X ⊕ Y) := fun hs ↦ h (sum_slh_iff.1 hs).1

/-- A bihomogeneous space is homogeneous. -/
theorem homogeneous_of_bihomogeneous [BihomogeneousSpace X] : HomogeneousSpace X :=
  ⟨fun x y ↦ let ⟨h, hx, _⟩ := BihomogeneousSpace.out x y; ⟨h, hx⟩⟩

/-- A non-homogeneous space is not bihomogeneous. -/
theorem not_bihomogeneous_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬BihomogeneousSpace X := fun _ ↦ h homogeneous_of_bihomogeneous

/-- A non-homogeneous space is not strongly 2-homogeneous. -/
theorem not_s2h_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬StronglyTwoHomogeneousSpace X := fun _ ↦
  not_bihomogeneous_of_not_homogeneous h stronglyTwoHomogeneous_bihomogeneous

/-- A non-homogeneous space is not uniquely homogeneous. -/
theorem not_uh_of_not_homogeneous (h : ¬HomogeneousSpace X) :
    ¬UniquelyHomogeneousSpace X := fun _ ↦ h uniquelyHomogeneous_homogeneous

/-- If the left summand is not separable, neither is the sum. -/
theorem not_separableSpace_sum_left (h : ¬SeparableSpace X) : ¬SeparableSpace (X ⊕ Y) := by
  rintro ⟨D, hc, hd⟩
  exact h ⟨⟨Sum.inl ⁻¹' D, hc.preimage Sum.inl_injective, hd.preimage isOpenMap_inl⟩⟩

/-- The Sierpiński space is connected. -/
theorem prop_preconnectedSpace : PreconnectedSpace Prop :=
  (preconnectedSpace_iff_clopen (α := Prop)).2 fun U hU ↦ by
    have key : ∀ V : Set Prop, IsOpen V → False ∈ V → V = univ := fun V hV hf ↦ by
      have : V ∈ 𝓝 False := hV.mem_nhds hf
      rw [nhds_false, Filter.mem_top] at this
      exact this
    by_cases hf : False ∈ U
    · exact Or.inr (key U hU.isOpen hf)
    · left
      by_contra hne
      have hc := key Uᶜ hU.isClosed.isOpen_compl hf
      exact hne (by simpa only [compl_univ_iff] using hc)

/-- The Sierpiński space is not `T₁`. -/
theorem prop_not_t1Space : ¬T1Space Prop := by
  intro _
  have hs : True ⤳ False := by
    rw [specializes_iff_nhds, nhds_false]
    exact le_top
  exact (hs.eq ▸ trivial : False)

/-- The upper topology on `ℤ` is not `T₂`. -/
theorem rightOrderIntegers_not_t2Space : ¬T2Space RightOrderIntegers := fun _ ↦
  RightOrderIntegers.not_t1 inferInstance

instance : Countable RightOrderIntegers := inferInstanceAs (Countable ℤ)

instance : HomogeneousSpace RightOrderIntegers :=
  have : UniquelyHomogeneousSpace RightOrderIntegers := RightOrderIntegers.uniquelyHomogeneous
  uniquelyHomogeneous_homogeneous

instance : OpenOrbitsSpace RightOrderIntegers := homogeneous_openOrbits

instance : OpenOrbitsSpace Unit := subsingleton_openOrbitsSpace

instance : HomeomorphismFixedPointProperty Unit :=
  have : RigidSpace Unit := subsingleton_rigid
  rigid_nonempty_hfpp

instance : StronglyLocallyHomogeneousSpace Unit := subsingleton_stronglyLocallyHomogeneousSpace

instance : CountableHomeomorphismGroup RightOrderIntegers := RightOrderIntegers.countableHomeo

/-- The cofinite topology on `ℕ` is connected. -/
instance : PreconnectedSpace (CofiniteTopology ℕ) :=
  (CofiniteTopology.connectedSpace (X := ℕ)).toPreconnectedSpace

instance : Nontrivial (CofiniteTopology ℕ) := (CofiniteTopology.of (X := ℕ)).symm.nontrivial

instance : Countable (CofiniteTopology ℕ) := CofiniteTopology.countable

end Helpers

/-! ### `ℤᵘ ⊕ Unit` -/

namespace ZU

/-- The witness `ℤᵘ ⊕ Unit`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ Unit

/-- Homeomorphisms of `ℤᵘ ⊕ Unit` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `ℤᵘ ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp := sum_hfpp_of_right_of_inv hinv

/-- `ℤᵘ ⊕ Unit` has open orbits. -/
theorem openOrbits : OpenOrbitsSpace Sp := sum_openOrbits

/-- `ℤᵘ ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ Unit` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ Unit` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ Unit` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

/-- The homeomorphism group of `ℤᵘ ⊕ Unit` is not compact-open topological. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp :=
  not_compactOpenHomeoGroup_sum_left RightOrderIntegers.not_compactOpenHomeoGroup

/-- `ℤᵘ ⊕ Unit` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace Sp := sum_not_homogeneous_of_inv hinv

/-- `ℤᵘ ⊕ Unit` is not countable dense homogeneous (it is countable and not discrete). -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Sp :=
  countable_not_discrete_not_cdh fun _ ↦ not_t2 inferInstance

end ZU

/-! ### `ℤᵘ ⊕ ℕᵘ` -/

namespace ZN

/-- The witness `ℤᵘ ⊕ ℕᵘ`, with `ℕᵘ` the upper topology on `ℕ`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ WithUpper ℕ

instance : PreconnectedSpace (WithUpper ℕ) := withUpper_preconnectedSpace

/-- Homeomorphisms of `ℤᵘ ⊕ ℕᵘ` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have : CompactSpace (WithUpper ℕ) := RightOrderTopologies.compactSpace ⟨⊥, isBot_bot⟩
  exact RightOrderIntegers.not_compact e.symm.compactSpace

/-- `ℤᵘ ⊕ ℕᵘ` has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Sp := by
  intro _
  have : FinitelyManyOrbitsSpace (WithUpper ℕ) := (sum_finitelyManyOrbits_reflects_of_inv hinv).2
  have : RigidSpace (WithUpper ℕ) := withUpper_rigid
  have : Finite (WithUpper ℕ) := finitelyManyOrbits_rigid_finite
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ)
    (Finite.of_equiv _ WithUpper.ofUpper)

/-- The homeomorphism group of `ℤᵘ ⊕ ℕᵘ` is not compact-open topological. -/
theorem not_compactOpen : ¬CompactOpenHomeoGroup Sp :=
  not_compactOpenHomeoGroup_sum_left RightOrderIntegers.not_compactOpenHomeoGroup

/-- `ℤᵘ ⊕ ℕᵘ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ ℕᵘ` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := not_t1Space_sum_left RightOrderIntegers.not_t1

/-- `ℤᵘ ⊕ ℕᵘ` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left rightOrderIntegers_not_t2Space

end ZN

/-! ### `ℤᵘ ⊕ ℕ` with `ℕ` discrete -/

namespace ZD

/-- The witness `ℤᵘ ⊕ ℕ`, with `ℕ` discrete. -/
abbrev Sp : Type := RightOrderIntegers ⊕ ℕ

/-- The homeomorphism group of `ℤᵘ ⊕ ℕ` is uncountable. -/
theorem not_countableHomeo : ¬CountableHomeomorphismGroup Sp := by
  intro _
  have : CountableHomeomorphismGroup ℕ := (sum_countableHomeo_reflects (X := RightOrderIntegers)).2
  have : Finite ℕ := discrete_countableHomeo_finite
  exact not_finite_iff_infinite.2 (inferInstance : Infinite ℕ) this

/-- `ℤᵘ ⊕ ℕ` fails the homeomorphism fixed-point property. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  refine sum_not_hfpp_of_both RightOrderIntegers.not_hfpp fun _ ↦ ?_
  have : Subsingleton ℕ := discrete_hfpp_subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℕ) 1)

/-- `ℤᵘ ⊕ ℕ` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left rightOrderIntegers_not_t2Space

/-- `ℤᵘ ⊕ ℕ` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

end ZD

/-! ### `ℤᵘ ⊕ ℤᵘ` -/

namespace ZZ

/-- The witness `ℤᵘ ⊕ ℤᵘ`. -/
abbrev Sp : Type := RightOrderIntegers ⊕ RightOrderIntegers

/-- `ℤᵘ ⊕ ℤᵘ` is homogeneous: translate within a copy, and swap the copies. -/
theorem homogeneous : HomogeneousSpace Sp := by
  have hZ : ∀ a b : RightOrderIntegers, ∃ h : RightOrderIntegers ≃ₜ RightOrderIntegers, h a = b :=
    HomogeneousSpace.out
  let s : Sp ≃ₜ Sp := Homeomorph.sumComm _ _
  refine ⟨fun x y ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨sumMapLeft h, by simp only [sumMapLeft_inl, hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨(sumMapLeft h).trans s, by simp [s, hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨(sumMapRight h).trans s, by simp [s, hh]⟩
  · obtain ⟨h, hh⟩ := hZ a b
    exact ⟨sumMapRight h, by simp only [sumMapRight_inr, hh]⟩

/-- `ℤᵘ ⊕ ℤᵘ` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `ℤᵘ ⊕ ℤᵘ` is not strongly locally homogeneous. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace Sp :=
  not_slh_sum_left rightOrderIntegers_not_slh

end ZZ

/-! ### `ℤᵘ ⊕ Fin 3` -/

namespace ZF

/-- The witness `ℤᵘ ⊕ Fin 3`, with `Fin 3` discrete. -/
abbrev Sp : Type := RightOrderIntegers ⊕ Fin 3

/-- Homeomorphisms of `ℤᵘ ⊕ Fin 3` preserve the summand `ℤᵘ`. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is countable (it is `ℤ × S₃`). -/
theorem countableHomeo : CountableHomeomorphismGroup Sp :=
  have : FiniteHomeomorphismGroup (Fin 3) := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup (Fin 3) := finiteHomeomorphismGroup_countableHomeomorphismGroup
  sum_countableHomeo_of_inv hinv

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is not abelian. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup Sp := fun _ ↦
  ThreePointDiscrete.not_abelian (sum_abelian_reflects (X := RightOrderIntegers)).2

/-- The homeomorphism group of `ℤᵘ ⊕ Fin 3` is not torsion. -/
theorem not_torsion : ¬TorsionHomeomorphismGroup Sp := fun _ ↦
  RightOrderIntegers.not_torsion (sum_torsion_reflects (Y := Fin 3)).1

end ZF

/-! ### The cofinite topology on `ℕ` plus a point -/

namespace CU

/-- The witness `CofiniteTopology ℕ ⊕ Unit`. -/
abbrev Sp : Type := CofiniteTopology ℕ ⊕ Unit

/-- Homeomorphisms of `CofiniteTopology ℕ ⊕ Unit` preserve the cofinite summand. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `CofiniteTopology ℕ ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp := sum_hfpp_of_right_of_inv hinv

/-- `CofiniteTopology ℕ ⊕ Unit` is strongly locally homogeneous. -/
theorem slh : StronglyLocallyHomogeneousSpace Sp :=
  sum_slh_iff.2 ⟨cofiniteNat_slh, inferInstance⟩

/-- `CofiniteTopology ℕ ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := not_t2Space_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ Unit` is not metrizable. -/
theorem not_metrizable : ¬MetrizableSpace Sp :=
  not_metrizableSpace_sum_left CofiniteTopology.not_t2Space

/-- `CofiniteTopology ℕ ⊕ Unit` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace Sp := sum_not_homogeneous_of_inv hinv

/-- `CofiniteTopology ℕ ⊕ Unit` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Sp :=
  countable_not_discrete_not_cdh fun _ ↦ not_t2 inferInstance

end CU

/-! ### The Sierpiński space plus a point -/

namespace PU

/-- The witness `Prop ⊕ Unit` (Sierpiński space plus an isolated point). -/
abbrev Sp : Type := Prop ⊕ Unit

instance : PreconnectedSpace Prop := prop_preconnectedSpace

/-- `Prop ⊕ Unit` is rigid. -/
theorem rigid : RigidSpace Sp :=
  have : RigidSpace Prop := sierpinski_rigid
  have : RigidSpace Unit := subsingleton_rigid
  sum_rigid_of_inv fun h ↦ sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `Prop ⊕ Unit` has an abelian homeomorphism group. -/
theorem abelian : AbelianHomeomorphismGroup Sp :=
  have := rigid
  rigid_abelianHomeomorphismGroup

/-- `Prop ⊕ Unit` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp :=
  have := rigid
  rigid_nonempty_hfpp

/-- `Prop ⊕ Unit` is not connected. -/
theorem not_preconnected : ¬PreconnectedSpace Sp := not_preconnectedSpace_sum

/-- `Prop ⊕ Unit` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := not_t1Space_sum_left prop_not_t1Space

/-- `Prop ⊕ Unit` is not `T₂`. -/
theorem not_t2 : ¬T2Space Sp := fun _ ↦ not_t1 inferInstance

end PU

/-! ### The upper topology on `ω₁` alone and plus `ℤᵘ` -/

namespace W

/-- The upper topology on `ω₁` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_finiteHomeomorphismGroup

/-- The upper topology on `ω₁` has a countable homeomorphism group. -/
theorem countableHomeo : CountableHomeomorphismGroup UpperOmegaOne :=
  have := finiteHomeo
  finiteHomeomorphismGroup_countableHomeomorphismGroup

/-- The upper topology on `ω₁` has an abelian homeomorphism group. -/
theorem abelian : AbelianHomeomorphismGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_abelianHomeomorphismGroup

/-- The homeomorphism group of the upper topology on `ω₁` is compact-open topological. -/
theorem compactOpen : CompactOpenHomeoGroup UpperOmegaOne :=
  have := upperOmegaOne_rigid
  rigid_compactOpenHomeoGroup

instance : Nontrivial UpperOmegaOne := inferInstanceAs (Nontrivial OmegaOne)

/-- The upper topology on `ω₁` is not homogeneous. -/
theorem not_homogeneous : ¬HomogeneousSpace UpperOmegaOne :=
  have := upperOmegaOne_rigid
  not_homogeneous_of_rigid

/-- The upper topology on `ω₁` is not `T₂`. -/
theorem not_t2 : ¬T2Space UpperOmegaOne := fun _ ↦
  withUpper_not_t1Space (α := OmegaOne) inferInstance

/-- The witness `UpperOmegaOne ⊕ ℤᵘ`. -/
abbrev WZ : Type := UpperOmegaOne ⊕ RightOrderIntegers

instance : PreconnectedSpace UpperOmegaOne := withUpper_preconnectedSpace

/-- Homeomorphisms of `UpperOmegaOne ⊕ ℤᵘ` preserve the summands. -/
theorem hinv (h : WZ ≃ₜ WZ) : h '' range Sum.inl = range Sum.inl := by
  refine sum_preserves_inl_of_connected_not_homeomorph ⟨fun e ↦ ?_⟩ h
  have : CompactSpace UpperOmegaOne := upperOmegaOne_compactSpace
  exact RightOrderIntegers.not_compact e.compactSpace

/-- `UpperOmegaOne ⊕ ℤᵘ` is countable dense homogeneous (vacuously: it is not separable). -/
theorem wz_cdh : CountableDenseHomogeneousSpace WZ :=
  cdh_of_not_separableSpace (not_separableSpace_sum_left upperOmegaOne_not_separableSpace)

/-- The homeomorphism group of `UpperOmegaOne ⊕ ℤᵘ` is not compact-open topological. -/
theorem wz_not_compactOpen : ¬CompactOpenHomeoGroup WZ :=
  not_compactOpenHomeoGroup_sum_right RightOrderIntegers.not_compactOpenHomeoGroup

/-- `UpperOmegaOne ⊕ ℤᵘ` is not homogeneous. -/
theorem wz_not_homogeneous : ¬HomogeneousSpace WZ := sum_not_homogeneous_of_inv hinv

end W

/-! ### `Fin 3` times the Sierpiński space -/

namespace FP

/-- The witness `Fin 3 × Prop`. -/
abbrev Sp : Type := Fin 3 × Prop

/-- The homeomorphism group of `Fin 3 × Prop` is not abelian. -/
theorem not_abelian : ¬AbelianHomeomorphismGroup Sp := fun _ ↦
  ThreePointDiscrete.not_abelian (prod_abelian_reflects (X := Fin 3) (Y := Prop)).1

/-- The homeomorphism group of `Fin 3 × Prop` is compact-open topological (it is finite). -/
theorem compactOpen : CompactOpenHomeoGroup Sp := finite_t0_compactOpenHomeoGroup

/-- `Fin 3 × Prop` fails the homeomorphism fixed-point property: rotate the first factor. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty Sp := by
  intro h
  obtain ⟨⟨i, p⟩, hx⟩ := h.out (prodMapLeft (discreteHomeomorph (finRotate 3)))
  have : finRotate 3 i = i := congrArg Prod.fst hx
  revert this
  fin_cases i <;> decide

/-- `Fin 3 × Prop` is not `T₁`. -/
theorem not_t1 : ¬T1Space Sp := fun _ ↦
  prop_not_t1Space (isEmbedding_prodMkRight (Y := Prop) (0 : Fin 3)).t1Space

end FP

/-! ### The rigid open dendrite plus two points -/

namespace DB

/-- The witness `OpenRigidDendrite ⊕ Bool`. -/
abbrev Sp : Type := OpenRigidDendrite ⊕ Bool

instance : PreconnectedSpace OpenRigidDendrite :=
  OpenRigidDendrite.connectedSpace.toPreconnectedSpace

instance : Nontrivial OpenRigidDendrite := OpenRigidDendrite.nontrivial

instance : RigidSpace OpenRigidDendrite := OpenRigidDendrite.rigidSpace

/-- Homeomorphisms of `OpenRigidDendrite ⊕ Bool` preserve the dendrite. -/
theorem hinv (h : Sp ≃ₜ Sp) : h '' range Sum.inl = range Sum.inl :=
  sum_preserves_inl_of_connected_nontrivial_totallyDisconnected h

/-- `OpenRigidDendrite ⊕ Bool` has a finite homeomorphism group. -/
theorem finiteHomeo : FiniteHomeomorphismGroup Sp :=
  have : FiniteHomeomorphismGroup OpenRigidDendrite := rigid_finiteHomeomorphismGroup
  have : FiniteHomeomorphismGroup Bool := finite_finiteHomeomorphismGroup
  sum_finiteHomeo_of_inv hinv

/-- `OpenRigidDendrite ⊕ Bool` has a torsion homeomorphism group. -/
theorem torsion : TorsionHomeomorphismGroup Sp :=
  have := finiteHomeo
  finiteHomeomorphismGroup_torsionHomeomorphismGroup

/-- `OpenRigidDendrite ⊕ Bool` has the homeomorphism fixed-point property. -/
theorem hfpp : HomeomorphismFixedPointProperty Sp :=
  have : HomeomorphismFixedPointProperty OpenRigidDendrite := rigid_nonempty_hfpp
  sum_hfpp_of_left_of_inv hinv

/-- `OpenRigidDendrite ⊕ Bool` is not rigid: swap the two isolated points. -/
theorem not_rigid : ¬RigidSpace Sp := by
  intro h
  have := congrArg (fun k : Sp ≃ₜ Sp ↦ k (Sum.inr true))
    (h.out (sumMapRight (discreteHomeomorph (Equiv.swap true false))))
  simp only [discreteHomeomorph, sumMapRight_inr, Homeomorph.homeomorph_mk_coe,
      Equiv.swap_apply_left, Homeomorph.refl_apply, id_eq, Sum.inr.injEq,
      Bool.false_eq_true] at this

/-- `OpenRigidDendrite ⊕ Bool` is not compact. -/
theorem not_compact : ¬CompactSpace Sp := fun _ ↦
  OpenRigidDendrite.not_compactSpace
    (IsClosedEmbedding.inl (X := OpenRigidDendrite) (Y := Bool)).compactSpace

end DB

end TopologyByExample.OpenProblems.Solutions.Sweep29DWitnesses

end
end _Consolidated_009

-- Source: Sweep29FWitnesses.lean
section _Consolidated_010

/-!
# Witness spaces for Polish spaces rows of this sweep

Facts about sums and products of library Polish spaces, collected under uniform names and used
as witnesses for open rows of the Polish spaces study. Each fact is derived from library results
on the summands or factors and the transfer lemmas of `Sweep29FToolkit`; the arguments are
short and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

open TopologyByExample TopologyByExample.PolishSpaces
open TopologyByExample.OpenProblems.Solutions.Sweep29FToolkit

/-! ### Basic facts -/

/-- The Hilbert cube is homogeneous. -/
instance hilbertCube_homogeneousSpace : HomogeneousSpace (ℕ → I) := hilbertCube_homogeneous

/-- The Hilbert cube is bihomogeneous. -/
instance hilbertCube_bihomogeneousSpace : BihomogeneousSpace (ℕ → I) := hilbertCube_bihomogeneous

/-- `Bool` is bihomogeneous. -/
theorem bool_bihomogeneous : BihomogeneousSpace Bool :=
  have := bool_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- `ℕ` is bihomogeneous. -/
theorem nat_bihomogeneous : BihomogeneousSpace ℕ :=
  have := nat_admitsTopologicalGroupStructure
  admitsTopologicalGroupStructure_bihomogeneous

/-- A discrete space with two distinct points is not preconnected. -/
theorem not_preconnected_of_discrete {D : Type*} [TopologicalSpace D] [DiscreteTopology D]
    {a b : D} (hab : a ≠ b) : ¬PreconnectedSpace D := fun _ ↦
  hab (continuous_id.isConst_of_preconnectedSpace a b)

/-- `ℕ` is not compact. -/
theorem nat_not_compact : ¬CompactSpace ℕ := fun _ ↦
  Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

/-- Baire space is nowhere locally compact. -/
theorem baire_nowhereLocallyCompact : NowhereLocallyCompactSpace (ℕ → ℕ) :=
  piNat_nowhereLocallyCompact nat_not_compact

/-- The Cantor set has no isolated point. -/
theorem cantor_not_hasIsolatedPoint : ¬HasIsolatedPoint (ℕ → Bool) := piNat_not_hasIsolatedPoint

/-- The Cantor set is not locally connected. -/
theorem cantor_not_locallyConnected : ¬LocallyConnectedSpace (ℕ → Bool) := fun _ ↦ by
  have _ : DiscreteTopology (ℕ → Bool) := discreteTopology_of_locallyConnectedSpace
  exact cantor_not_hasIsolatedPoint ⟨⟨fun _ ↦ true, isOpen_discrete _⟩⟩

/-- The Cantor set is countable dense homogeneous. -/
theorem cantor_countableDenseHomogeneous : CountableDenseHomogeneousSpace (ℕ → Bool) :=
  compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous
    cantor_not_hasIsolatedPoint

/-- `ℝ` is not totally path-disconnected. -/
theorem real_not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace ℝ := fun h ↦
  zero_ne_one (h.eq_of_joined (0 : ℝ) 1 (JoinedIn.joined (JoinedIn.of_segment_subset
    (subset_univ _))))

/-- `ℝ` is not totally disconnected. -/
theorem real_not_totallyDisconnected : ¬TotallyDisconnectedSpace ℝ := fun _ ↦
  zero_ne_one ((subsingleton_of_preconnected_totallyDisconnected (α := ℝ)).elim 0 1)

/-- The Hilbert cube is not a singleton-type space: it is nontrivial. -/
theorem hilbertCube_not_subsingleton : ¬Subsingleton (ℕ → I) := fun h ↦
  zero_ne_one (congrFun (h.elim (fun _ ↦ (0 : I)) (fun _ ↦ 1)) 0)

/-! ### `Q ⊕ Q` -/

/-- `Q ⊕ Q` is homogeneous. -/
theorem hcSum_homogeneous : HomogeneousSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  sum_homogeneous_of_homogeneous_self

/-- `Q ⊕ Q` is not preconnected. -/
theorem hcSum_not_preconnected : ¬PreconnectedSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  not_preconnectedSpace_sum

/-- `Q ⊕ Q` is not finite-dimensional. -/
theorem hcSum_not_finiteDimensional : ¬FiniteDimensionalSpace ((ℕ → I) ⊕ (ℕ → I)) :=
  fun h ↦ not_finiteDimensionalSpace_hilbertCube (sum_finiteDimensional_iff.1 h).1

/-! ### `Q × Bool` -/

/-- `Q × Bool` is bihomogeneous. -/
theorem hcBool_bihomogeneous : BihomogeneousSpace ((ℕ → I) × Bool) :=
  have := bool_bihomogeneous
  prod_bihomogeneous

/-- `Q × Bool` is not preconnected. -/
theorem hcBool_not_preconnected : ¬PreconnectedSpace ((ℕ → I) × Bool) :=
  not_preconnected_prod_right (not_preconnected_of_discrete Bool.false_ne_true)

/-- `Q × Bool` is not countable-dimensional. -/
theorem hcBool_not_countableDimensional : ¬CountableDimensionalSpace ((ℕ → I) × Bool) :=
  prod_not_countableDimensional_of_left hilbertCube_not_countableDimensional

/-! ### `Q × ℕ` -/

/-- `Q × ℕ` is bihomogeneous. -/
theorem hcNat_bihomogeneous : BihomogeneousSpace ((ℕ → I) × ℕ) :=
  have := nat_bihomogeneous
  prod_bihomogeneous

/-- `Q × ℕ` is homogeneous. -/
theorem hcNat_homogeneous : HomogeneousSpace ((ℕ → I) × ℕ) :=
  have := hcNat_bihomogeneous
  bihomogeneous_homogeneous

/-- `Q × ℕ` admits no topological group structure: otherwise the identity component, a copy of
the Hilbert cube, would be a nontrivial topological group with the fixed-point property. -/
theorem hcNat_not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure ((ℕ → I) × ℕ) := fun _ ↦ by
  have _ : AdmitsTopologicalGroupStructure (ℕ → I) :=
    admitsTopologicalGroupStructure_of_prod_discrete (D := ℕ)
  have _ : FixedPointProperty (ℕ → I) := fixedPointProperty_hilbertCube
  exact hilbertCube_not_subsingleton admitsTopologicalGroupStructure_fixedPointProperty_subsingleton

/-- `Q × ℕ` is not compact. -/
theorem hcNat_not_compact : ¬CompactSpace ((ℕ → I) × ℕ) := not_compact_prod_right nat_not_compact

/-- `Q × ℕ` is not preconnected. -/
theorem hcNat_not_preconnected : ¬PreconnectedSpace ((ℕ → I) × ℕ) :=
  not_preconnected_prod_right (not_preconnected_of_discrete (zero_ne_one (α := ℕ)))

/-- `Q × ℕ` is not path connected. -/
theorem hcNat_not_pathPreconnected : ¬PathPreconnectedSpace ((ℕ → I) × ℕ) := fun _ ↦
  hcNat_not_preconnected inferInstance

/-! ### `ℝ × Q` -/

/-- `ℝ × Q` is path connected. -/
theorem realHc_pathPreconnected : PathPreconnectedSpace (ℝ × (ℕ → I)) :=
  have : ContractibleSpace (ℝ × (ℕ → I)) :=
    prod_contractible_iff.2 ⟨realLine_contractible, hilbertCube_contractible⟩
  contractible_pathPreconnected

/-- `ℝ × Q` does not have the fixed-point property. -/
theorem realHc_not_fixedPointProperty : ¬FixedPointProperty (ℝ × (ℕ → I)) :=
  prod_not_fixedPointProperty_of_left realLine_not_fixedPointProperty

/-- `ℝ × Q` is not finite-dimensional. -/
theorem realHc_not_finiteDimensional : ¬FiniteDimensionalSpace (ℝ × (ℕ → I)) :=
  prod_not_finiteDimensional_of_right not_finiteDimensionalSpace_hilbertCube

/-- `ℝ × Q` is not countable-dimensional. -/
theorem realHc_not_countableDimensional : ¬CountableDimensionalSpace (ℝ × (ℕ → I)) :=
  prod_not_countableDimensional_of_right hilbertCube_not_countableDimensional

/-! ### Disjoint cubes times Baire space, and disjoint cubes plus the Cantor set -/

/-- The disjoint union of cubes times Baire space is completely metrizable. -/
theorem cubesBaire_completelyMetrizable :
    IsCompletelyMetrizableSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := DisjointCubes.isCompletelyMetrizableSpace
  inferInstance

/-- The disjoint union of cubes times Baire space is countable-dimensional. -/
theorem cubesBaire_countableDimensional : CountableDimensionalSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := DisjointCubes.countableDimensionalSpace
  have : CountableDimensionalSpace (ℕ → ℕ) := zeroDimensional_countableDimensional
  prod_countableDimensional

/-- The disjoint union of cubes times Baire space is not finite-dimensional. -/
theorem cubesBaire_not_finiteDimensional : ¬FiniteDimensionalSpace (DisjointCubes × (ℕ → ℕ)) :=
  prod_not_finiteDimensional_of_left disjointCubes_not_finiteDimensional

/-- The disjoint union of cubes times Baire space is nowhere locally compact. -/
theorem cubesBaire_nowhereLocallyCompact :
    NowhereLocallyCompactSpace (DisjointCubes × (ℕ → ℕ)) :=
  have := baire_nowhereLocallyCompact
  prod_nowhereLocallyCompact_of_right

/-- The disjoint union of cubes plus the Cantor set is completely metrizable. -/
theorem cubesCantor_completelyMetrizable :
    IsCompletelyMetrizableSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := DisjointCubes.isCompletelyMetrizableSpace
  inferInstance

/-- The disjoint union of cubes plus the Cantor set is not compact. -/
theorem cubesCantor_not_compact : ¬CompactSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  not_compact_sum_left DisjointCubes.not_compactSpace

/-- The disjoint union of cubes plus the Cantor set is countable-dimensional. -/
theorem cubesCantor_countableDimensional : CountableDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  sum_countableDimensional_iff.2
    ⟨DisjointCubes.countableDimensionalSpace, zeroDimensional_countableDimensional⟩

/-- The disjoint union of cubes plus the Cantor set is weakly infinite-dimensional. -/
theorem cubesCantor_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := cubesCantor_completelyMetrizable
  have := cubesCantor_countableDimensional
  countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- The disjoint union of cubes plus the Cantor set is not finite-dimensional. -/
theorem cubesCantor_not_finiteDimensional : ¬FiniteDimensionalSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  fun h ↦ disjointCubes_not_finiteDimensional (sum_finiteDimensional_iff.1 h).1

/-- The disjoint union of cubes plus the Cantor set has no isolated point. -/
theorem cubesCantor_not_hasIsolatedPoint : ¬HasIsolatedPoint (DisjointCubes ⊕ (ℕ → Bool)) :=
  fun h ↦ (sum_hasIsolatedPoint_iff.1 h).elim DisjointCubes.not_hasIsolatedPoint
    cantor_not_hasIsolatedPoint

/-- The disjoint union of cubes plus the Cantor set is locally compact. -/
theorem cubesCantor_locallyCompact : LocallyCompactSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  have := DisjointCubes.locallyCompactSpace
  locallyCompact_sum

/-- The disjoint union of cubes plus the Cantor set is not locally connected. -/
theorem cubesCantor_not_locallyConnected : ¬LocallyConnectedSpace (DisjointCubes ⊕ (ℕ → Bool)) :=
  not_locallyConnected_sum_right cantor_not_locallyConnected

end TopologyByExample.OpenProblems.Solutions.Sweep29FWitnesses

end
end _Consolidated_010
