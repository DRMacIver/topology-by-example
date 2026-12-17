/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Image
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Perfect
public import TopologyByExample.Theorems.TinyBundle002

/-!
# `TopologyByExample.Theorems.SparseTwin038`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenCorrespondence
section _Consolidated_001

/-!
# Partial correspondences of clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Remove the added coordinate from a finite pattern. -/
def oldPart (s : Finset (Option ι × Bool)) : Finset (ι × Bool) :=
  s.filterMap (fun i ↦ i.1.map (fun j ↦ (j, i.2))) (by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, v⟩ h₁ h₂
    cases a <;> cases c <;> simp_all)

/-- Old literals occur in the reduced pattern exactly when their lifted literals occur. -/
theorem mem_oldPart (s : Finset (Option ι × Bool)) (i : ι × Bool) :
    i ∈ oldPart s ↔ (some i.1, i.2) ∈ s := by
  simp only [oldPart, Finset.mem_filterMap]
  constructor
  · rintro ⟨⟨j, b⟩, hj, he⟩
    cases j with
    | none => simp at he
    | some j => cases i; simp only [Option.map_some, Option.some.injEq, Prod.mk.injEq] at he
                rcases he with ⟨rfl, rfl⟩; exact hj
  · intro hi
    exact ⟨(some i.1, i.2), hi, by simp⟩

/-- Add one clopen coordinate to a family. -/
def append (U : Clopens X) (A : ι → Clopens X) : Option ι → Clopens X :=
  fun i ↦ i.elim U A

/-- Appending one coordinate adds just its two possible literal constraints. -/
theorem cell_option (A : ι → Clopens X) (U : Clopens X)
    (s : Finset (Option ι × Bool)) (x : X) :
    x ∈ cell (append U A) s ↔ x ∈ cell A (oldPart s) ∧
      ((none, true) ∈ s → x ∈ U) ∧ ((none, false) ∈ s → x ∉ U) := by
  classical
  simp only [mem_cell_iff]
  constructor
  · intro hx
    refine ⟨fun i hi ↦ hx (some i.1, i.2) ((mem_oldPart s i).mp hi), ?_, ?_⟩
    · intro hi
      exact of_decide_eq_true (hx (none, true) hi)
    · intro hi
      exact of_decide_eq_false (hx (none, false) hi)
  · rintro ⟨hx, hp, hn⟩ ⟨i, b⟩ hi
    cases i with
    | none =>
      cases b with
      | false => exact decide_eq_false (hn hi)
      | true => exact decide_eq_true (hp hi)
    | some i => exact hx (i, b) ((mem_oldPart s (i, b)).mpr hi)

/-- A matched split transports any finite pattern using the added coordinate. -/
theorem option_nonempty {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {U : Clopens X} {V : Clopens Y}
    (hv : ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty))
    (s : Finset (Option ι × Bool)) :
    (cell (append U A) s).Nonempty → (cell (append V B) s).Nonempty := by
  classical
  rintro ⟨x, hx⟩
  obtain ⟨hx, hp, hn⟩ := (cell_option A U s x).mp hx
  by_cases ht : (none, true) ∈ s
  · obtain ⟨y, hy, hyV⟩ := (hv _).1.mp ⟨x, hx, hp ht⟩
    exact ⟨y, (cell_option B V s y).mpr ⟨hy, fun _ ↦ hyV,
      fun hf ↦ (hn hf (hp ht)).elim⟩⟩
  by_cases hf : (none, false) ∈ s
  · obtain ⟨y, hy, hyV⟩ := (hv _).2.mp ⟨x, hx, hn hf⟩
    exact ⟨y, (cell_option B V s y).mpr ⟨hy, fun hh ↦ (ht hh).elim, fun _ ↦ hyV⟩⟩
  · obtain ⟨y, hy⟩ := (h _).mp ⟨x, hx⟩
    exact ⟨y, (cell_option B V s y).mpr
      ⟨hy, fun hh ↦ (ht hh).elim, fun hh ↦ (hf hh).elim⟩⟩

/-- Matching both sides of a new clopen extends finite-pattern equivalence. -/
theorem SamePatterns.option {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) {U : Clopens X} {V : Clopens Y}
    (hv : ∀ s : Finset (ι × Bool),
      ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
      ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)) :
    SamePatterns (append U A) (append V B) := fun s ↦
  ⟨option_nonempty h hv s, option_nonempty h.symm
    (fun t ↦ ⟨(hv t).1.symm, (hv t).2.symm⟩) s⟩

/-- A relation between clopens respects every finite signed intersection of its pairs. -/
def Corresponds (R : Set (Clopens X × Clopens Y)) : Prop :=
  ∀ s : Finset ((Clopens X × Clopens Y) × Bool), (∀ i ∈ s, i.1 ∈ R) →
    ((cell (fun i : Clopens X × Clopens Y ↦ i.1) s).Nonempty ↔
      (cell (fun i : Clopens X × Clopens Y ↦ i.2) s).Nonempty)

/-- A correspondence has equivalent patterns when indexed by its members. -/
theorem Corresponds.samePatterns {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) :
    SamePatterns (fun i : R ↦ i.val.1) (fun i : R ↦ i.val.2) := by
  classical
  intro s
  have ha := cell_reindex (fun i : Clopens X × Clopens Y ↦ i.1) Subtype.val s
  have hb := cell_reindex (fun i : Clopens X × Clopens Y ↦ i.2) Subtype.val s
  change (cell ((fun i : Clopens X × Clopens Y ↦ i.1) ∘ Subtype.val) s).Nonempty ↔
    (cell ((fun i : Clopens X × Clopens Y ↦ i.2) ∘ Subtype.val) s).Nonempty
  rw [ha, hb]
  apply hR
  rintro i hi
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
  exact j.1.property

/-- A surjective indexing with matching patterns defines a correspondence. -/
theorem corresponds_range {A : ι → Clopens X} {B : ι → Clopens Y}
    (h : SamePatterns A B) : Corresponds (range fun i ↦ (A i, B i)) := by
  classical
  intro s hs
  rcases isEmpty_or_nonempty ι with hi | hn
  · have he : s = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro j hj
      obtain ⟨k, _⟩ := hs j hj
      exact isEmptyElim k
    subst s
    simpa [cell] using h ∅
  let pick (i : Clopens X × Clopens Y) : ι :=
    if hi : i ∈ range (fun j ↦ (A j, B j)) then hi.choose else Classical.choice hn
  have hp (i) (hi : i ∈ range (fun j ↦ (A j, B j))) : (A (pick i), B (pick i)) = i := by
    simp only [pick, dite_eq_left hi]
    exact hi.choose_spec
  let t := s.image (fun i ↦ (pick i.1, i.2))
  have ha : cell A t = cell (fun i : Clopens X × Clopens Y ↦ i.1) s := by
    rw [← cell_reindex A pick s]
    exact cell_congr_on s (fun i hi ↦ congrArg Prod.fst (hp _ (hs i hi)))
  have hb : cell B t = cell (fun i : Clopens X × Clopens Y ↦ i.2) s := by
    rw [← cell_reindex B pick s]
    exact cell_congr_on s (fun i hi ↦ congrArg Prod.snd (hp _ (hs i hi)))
  rw [← ha, ← hb]
  exact h t

/-- Restricting a correspondence preserves all its pattern information. -/
theorem Corresponds.mono {R S : Set (Clopens X × Clopens Y)} (hR : Corresponds R)
    (hSR : S ⊆ R) : Corresponds S := fun s hs ↦ hR s (fun i hi ↦ hSR (hs i hi))

/-- The empty relation is a correspondence between two nonempty spaces. -/
theorem corresponds_empty [Nonempty X] [Nonempty Y] :
    Corresponds (∅ : Set (Clopens X × Clopens Y)) := by
  intro s hs
  have he : s = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun i hi ↦ hs i hi
  subst s
  simp [cell]

/-- Directed unions preserve the finite-pattern invariant. -/
theorem Corresponds.iUnion {κ : Type*} [Nonempty κ]
    {R : κ → Set (Clopens X × Clopens Y)} (hR : ∀ i, Corresponds (R i))
    (hd : Directed (· ⊆ ·) R) : Corresponds (⋃ i, R i) := by
  classical
  intro s hs
  have bound (s : Finset ((Clopens X × Clopens Y) × Bool))
      (hs : ∀ i ∈ s, i.1 ∈ ⋃ j, R j) : ∃ j, ∀ i ∈ s, i.1 ∈ R j := by
    induction s using Finset.induction_on with
    | empty => exact ⟨Classical.choice inferInstance, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hs i (Finset.mem_insert_self _ _))
      obtain ⟨k, hk⟩ := ih (fun r hr ↦ hs r (Finset.mem_insert_of_mem hr))
      obtain ⟨l, hjl, hkl⟩ := hd j k
      refine ⟨l, ?_⟩
      intro r hr
      rcases Finset.mem_insert.mp hr with rfl | hr
      · exact hjl hj
      · exact hkl (hk r hr)
  obtain ⟨j, hj⟩ := bound s hs
  exact hR j s hj

/-- A matched cut extends the underlying clopen correspondence by one pair. -/
theorem Corresponds.insert_of_matching {R : Set (Clopens X × Clopens Y)}
    (hR : Corresponds R) {U : Clopens X} {V : Clopens Y}
    (hV : ∀ s : Finset (R × Bool),
      ((cell (fun i : R ↦ i.val.1) s ∩ (U : Set X)).Nonempty ↔
        (cell (fun i : R ↦ i.val.2) s ∩ (V : Set Y)).Nonempty) ∧
      ((cell (fun i : R ↦ i.val.1) s ∩ (U : Set X)ᶜ).Nonempty ↔
        (cell (fun i : R ↦ i.val.2) s ∩ (V : Set Y)ᶜ).Nonempty)) :
    Corresponds (insert (U, V) R) := by
  have hv := corresponds_range (hR.samePatterns.option hV)
  have he : (range fun i : Option R ↦
      ((append U (fun r : R ↦ r.val.1)) i,
       (append V (fun r : R ↦ r.val.2)) i)) = insert (U, V) R := by
    have hf : (fun i : Option R ↦
        ((append U (fun r : R ↦ r.val.1)) i,
         (append V (fun r : R ↦ r.val.2)) i)) =
        (fun i : Option R ↦ i.elim (U, V) Subtype.val) := by
      funext i
      cases i <;> rfl
    rw [hf, Option.range_elim, Subtype.range_coe]
  exact he ▸ hv

/-- Countable correspondences extend to include any prescribed clopen on the left. -/
theorem Corresponds.extend_left [CompactSpace Y] [ZeroDimensionalSpace Y] [T1Space Y]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    (U : Clopens X) : ∃ V : Clopens Y, Corresponds (insert (U, V) R) := by
  let := hc.to_subtype
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG hR.samePatterns U
  exact ⟨V, hR.insert_of_matching hV⟩

/-- Swapping the sides of a correspondence preserves its invariant. -/
theorem Corresponds.swap {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) :
    Corresponds (Prod.swap '' R) := by
  have h := corresponds_range hR.samePatterns.symm
  have he : (range fun i : R ↦ (i.val.2, i.val.1)) = Prod.swap '' R := by
    change range (Prod.swap ∘ (Subtype.val : R → _)) = _
    rw [Set.range_comp, Subtype.range_coe]
  rwa [he] at h

/-- Countable correspondences extend to include any prescribed clopen on the right. -/
theorem Corresponds.extend_right [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (hS : CountableSeparation X) (hG : InfiniteGdeltaInterior X)
    {R : Set (Clopens X × Clopens Y)} (hR : Corresponds R) (hc : R.Countable)
    (V : Clopens Y) : ∃ U : Clopens X, Corresponds (insert (U, V) R) := by
  obtain ⟨U, hU⟩ := hR.swap.extend_left hS hG (hc.image Prod.swap) V
  refine ⟨U, ?_⟩
  have hu := hU.swap
  simpa only [image_insert_eq, Prod.swap_prod_mk, image_image, Prod.swap_swap,
    image_id'] using hu

end TopologyByExample.ClopenPatterns

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ParovicenkoConditions
section _Consolidated_002

/-!
# The topological conditions in Parovičenko's characterization

On compact Hausdorff spaces the F-space condition is equivalently separation
of the closures of disjoint open F-sigma sets. We use that exact formulation,
and prove its equivalence with countable clopen separation in the
zero-dimensional case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X]

/-- The open-F-sigma formulation of the F-space condition, used on compact spaces. -/
def DisjointOpenFsigmaClosures (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → IsGδ Uᶜ → IsGδ Vᶜ →
    Disjoint U V → Disjoint (closure U) (closure V)

/-- Every nonempty G-delta has nonempty interior. -/
def NonemptyGdeltaInterior (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, IsGδ s → s.Nonempty → (interior s).Nonempty

/-- A compact set in an open set is contained in an intervening clopen set. -/
theorem exists_clopen_between [ZeroDimensionalSpace X] {K U : Set X}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ C : Clopens X, K ⊆ C ∧ (C : Set X) ⊆ U := by
  choose V hV hxV hVU using fun x : K ↦ exists_isClopen_mem_of_isOpen hU (hKU x.property)
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover V (fun x ↦ (hV x).isOpen)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  refine ⟨⟨⋃ x ∈ F, V x, isClopen_biUnion_finset fun x _ ↦ hV x⟩, hF, ?_⟩
  exact iUnion₂_subset fun x _ ↦ hVU x

/-- Disjoint open F-sigma closures imply countable clopen separation. -/
theorem DisjointOpenFsigmaClosures.countableSeparation [CompactSpace X]
    [ZeroDimensionalSpace X] (h : DisjointOpenFsigmaClosures X) : CountableSeparation X := by
  intro A B hd
  have hg (A : ℕ → Clopens X) : IsGδ (⋃ n, (A n : Set X))ᶜ := by
    rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun n ↦ (A n).isClopen.compl.isOpen
  have hc := h _ _ (isOpen_iUnion fun n ↦ (A n).isOpen)
    (isOpen_iUnion fun n ↦ (B n).isOpen) (hg A) (hg B) hd
  obtain ⟨C, hAC, hCB⟩ := exists_clopen_between isClosed_closure.isCompact
    isClosed_closure.isOpen_compl hc.subset_compl_right
  refine ⟨C, subset_closure.trans hAC, ?_⟩
  intro x hx hxc
  exact hCB hxc (subset_closure hx)

/-- In a compact zero-dimensional space every open F-sigma is a countable union of clopens. -/
theorem exists_clopen_union [CompactSpace X] [ZeroDimensionalSpace X]
    {U : Set X} (hU : IsOpen U) (hg : IsGδ Uᶜ) :
    ∃ A : ℕ → Clopens X, U = ⋃ n, (A n : Set X) := by
  obtain ⟨V, hV, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hu : U = ⋃ n, (V n)ᶜ := by
    have hh := congrArg compl he
    simpa only [compl_compl, compl_iInter] using hh
  have hsub (n) : (V n)ᶜ ⊆ U := hu ▸ subset_iUnion (fun k ↦ (V k)ᶜ) n
  choose A hVA hAU using fun n ↦
    exists_clopen_between (hV n).isClosed_compl.isCompact hU (hsub n)
  refine ⟨A, Subset.antisymm ?_ (iUnion_subset hAU)⟩
  rw [hu]
  exact iUnion_mono hVA

/-- Countable clopen separation implies the open-F-sigma closure condition. -/
theorem CountableSeparation.disjointOpenFsigmaClosures [CompactSpace X]
    [ZeroDimensionalSpace X] (h : CountableSeparation X) : DisjointOpenFsigmaClosures X := by
  intro U V hU hV hgU hgV hd
  obtain ⟨A, rfl⟩ := exists_clopen_union hU hgU
  obtain ⟨B, rfl⟩ := exists_clopen_union hV hgV
  obtain ⟨C, hAC, hBC⟩ := h A B hd
  exact disjoint_compl_right.mono
    (closure_minimal hAC C.isClosed) (closure_minimal hBC C.isClopen.compl.isClosed)

/-- The two F-space formulations agree for compact zero-dimensional spaces. -/
theorem disjointOpenFsigmaClosures_iff_countableSeparation [CompactSpace X]
    [ZeroDimensionalSpace X] : DisjointOpenFsigmaClosures X ↔ CountableSeparation X :=
  ⟨DisjointOpenFsigmaClosures.countableSeparation, CountableSeparation.disjointOpenFsigmaClosures⟩

/-- In a space without isolated points, nonempty G-delta interior is automatically infinite. -/
theorem NonemptyGdeltaInterior.infinite [T1Space X] [PerfectSpace X]
    (h : NonemptyGdeltaInterior X) : InfiniteGdeltaInterior X := by
  intro s hs hn
  obtain ⟨x, hx⟩ := h s hs hn
  exact infinite_of_mem_nhds x (isOpen_interior.mem_nhds hx)

/-- Infinite G-delta interior includes the nonempty-interior condition. -/
theorem InfiniteGdeltaInterior.nonempty (h : InfiniteGdeltaInterior X) :
    NonemptyGdeltaInterior X := fun s hs hn ↦ (h s hs hn).nonempty

/-- A topological space has a base of cardinality at most the given cardinal. -/
def WeightAtMost (X : Type*) [TopologicalSpace X] (κ : Cardinal) : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ κ

/-- Exact weight, stated without making a choice of a particular smallest base. -/
def HasWeight (X : Type*) [TopologicalSpace X] (κ : Cardinal) : Prop :=
  WeightAtMost X κ ∧ ∀ B : Set (Set X), IsTopologicalBasis B → κ ≤ #B

/-- In a compact space, a clopen set is a finite union from any base. -/
theorem exists_finite_basis_union [CompactSpace X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (U : Clopens X) :
    ∃ F : Finset B, (U : Set X) = ⋃ b ∈ F, (b : Set X) := by
  classical
  choose V hV hxV hVU using fun x : U ↦ hB.mem_nhds_iff.mp (U.isOpen.mem_nhds x.property)
  obtain ⟨F, hF⟩ := U.isClosed.isCompact.elim_finite_subcover V
    (fun x ↦ hB.isOpen (hV x)) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  let f : U → B := fun x ↦ ⟨V x, hV x⟩
  refine ⟨F.image f, Subset.antisymm ?_ ?_⟩
  · intro x hx
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hF hx)
    exact mem_iUnion₂.mpr ⟨f u, Finset.mem_image.mpr ⟨u, hu, rfl⟩, hxu⟩
  · intro x hx
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hb
    exact hVU u hxb

/-- A bound on the weight bounds the number of clopens by finite subsets of a base. -/
theorem cardinal_clopens_le [CompactSpace X] {κ : Cardinal}
    (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost X κ) : #(Clopens X) ≤ κ := by
  classical
  obtain ⟨B, hB, hBc⟩ := hw
  choose F hF using exists_finite_basis_union hB
  have hi : Function.Injective F := by
    intro U V he
    apply Clopens.ext
    rw [hF U, hF V, he]
  calc
    #(Clopens X) ≤ #(Finset B) := mk_le_of_injective hi
    _ ≤ #(List B) := mk_le_of_surjective List.toFinset_surjective
    _ ≤ max ℵ₀ #B := mk_list_le_max _
    _ ≤ κ := max_le hκ hBc

end TopologyByExample.ClopenPatterns

end
end _Consolidated_002
