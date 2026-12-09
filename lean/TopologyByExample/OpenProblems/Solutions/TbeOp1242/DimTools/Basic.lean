/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Basic tools for the inductive and covering dimensions

Elementary facts about the dimension predicates `LargeInductiveDimLe`, `SmallInductiveDimLe` and
`OpenProblems.CoveringDimLe` of `TopologyByExample.OpenProblems`, used in the formalization of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76.

* empty spaces satisfy every bound, and the bounds are monotone in `n`;
* `smallInductiveDimLe_zero_iff`: `ind X ≤ 0` is Mathlib's `ZeroDimensionalSpace`;
* `largeInductiveDimLe_zero_of_lindelof`, `zeroDimensionalSpace_of_largeInductiveDimLe_zero`,
  `largeInductiveDimLe_zero_of_coveringDimLe_zero`: the classical relations in dimension zero;
* invariance of the three predicates under homeomorphisms, and the subspace-of-a-subspace
  transfer;
* `CoveringDimLe` passes to closed subspaces (no separation hypothesis is needed with this
  definition) and may be tested with refinements indexed by any finite type;
* `zeroDimensionalSpace_of_iUnion_closed`: the countable sum theorem for zero-dimensional
  spaces in regular Lindelöf spaces, with its corollaries for countable spaces.

Charalambous quotes facts of this kind from Engelking's books without proof. The arguments here
are the standard textbook ones, reconstructed and written out in our own words; no specific
textbook statement was checked against them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v w

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-! ### Empty spaces and monotonicity -/

/-- The empty space satisfies `Ind ≤ n` for every `n`. -/
theorem largeInductiveDimLe_of_isEmpty (n : ℕ) (Z : Type w) [TopologicalSpace Z] [IsEmpty Z] :
    LargeInductiveDimLe n Z := by
  induction n generalizing Z with
  | zero =>
    intro F U _ _ _
    exact ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, frontier_empty⟩
  | succ n ih =>
    intro F U _ _ _
    refine ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, ?_⟩
    rw [frontier_empty]
    exact ih _

/-- The empty space satisfies `ind ≤ n` for every `n`. -/
theorem smallInductiveDimLe_of_isEmpty (n : ℕ) (Z : Type w) [TopologicalSpace Z] [IsEmpty Z] :
    SmallInductiveDimLe n Z := by
  cases n with
  | zero => intro x; exact isEmptyElim x
  | succ n => intro x; exact isEmptyElim x

/-- An empty frontier satisfies `Ind ≤ n` for every `n`. -/
theorem largeInductiveDimLe_of_eq_empty {s : Set X} (hs : s = ∅) (n : ℕ) :
    LargeInductiveDimLe n s := by
  subst hs
  exact largeInductiveDimLe_of_isEmpty n _

/-- An empty frontier satisfies `ind ≤ n` for every `n`. -/
theorem smallInductiveDimLe_of_eq_empty {s : Set X} (hs : s = ∅) (n : ℕ) :
    SmallInductiveDimLe n s := by
  subst hs
  exact smallInductiveDimLe_of_isEmpty n _

/-- `Ind ≤ n` implies `Ind ≤ n + 1`. -/
theorem largeInductiveDimLe_succ {n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : LargeInductiveDimLe n Z) : LargeInductiveDimLe (n + 1) Z := by
  induction n generalizing Z with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
    exact ⟨V, hV, hFV, hVU, largeInductiveDimLe_of_eq_empty hfr 0⟩
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
    exact ⟨V, hV, hFV, hVU, ih hfr⟩

/-- `Ind ≤ m` implies `Ind ≤ n` for `m ≤ n`. -/
theorem largeInductiveDimLe_mono {m n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : LargeInductiveDimLe m Z) (hmn : m ≤ n) : LargeInductiveDimLe n Z := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact largeInductiveDimLe_succ ih

/-- `ind ≤ n` implies `ind ≤ n + 1`. -/
theorem smallInductiveDimLe_succ {n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : SmallInductiveDimLe n Z) : SmallInductiveDimLe (n + 1) Z := by
  induction n generalizing Z with
  | zero =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, hV, hxV, hVU, smallInductiveDimLe_of_eq_empty hfr 0⟩
  | succ n ih =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, hV, hxV, hVU, ih hfr⟩

/-- `ind ≤ m` implies `ind ≤ n` for `m ≤ n`. -/
theorem smallInductiveDimLe_mono {m n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : SmallInductiveDimLe m Z) (hmn : m ≤ n) : SmallInductiveDimLe n Z := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact smallInductiveDimLe_succ ih

/-! ### Dimension zero -/

/-- An open set with empty frontier is clopen. -/
theorem isClopen_of_frontier_eq_empty {V : Set X} (hV : IsOpen V) (hfr : frontier V = ∅) :
    IsClopen V := by
  refine ⟨?_, hV⟩
  rw [← closure_subset_iff_isClosed]
  intro y hy
  by_contra hyV
  have : y ∈ frontier V := ⟨hy, by rwa [hV.interior_eq]⟩
  rw [hfr] at this
  exact this

/-- `ind X ≤ 0` is exactly Mathlib's `ZeroDimensionalSpace X` (a base of clopen sets). -/
theorem smallInductiveDimLe_zero_iff : SmallInductiveDimLe 0 X ↔ ZeroDimensionalSpace X := by
  constructor
  · intro h
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hx hU ↦ ?_
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, hxV, hVU⟩
  · intro _ x U hU hx
    obtain ⟨V, hVc, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
    exact ⟨V, hVc.isOpen, hxV, hVU, hVc.frontier_eq⟩

/-- `ind X ≤ 0` gives `ZeroDimensionalSpace X`. -/
theorem zeroDimensionalSpace_of_smallInductiveDimLe_zero (h : SmallInductiveDimLe 0 X) :
    ZeroDimensionalSpace X :=
  smallInductiveDimLe_zero_iff.1 h

/-- A zero-dimensional space has `ind ≤ 0`. -/
theorem smallInductiveDimLe_zero [ZeroDimensionalSpace X] : SmallInductiveDimLe 0 X :=
  smallInductiveDimLe_zero_iff.2 inferInstance

/-- `Ind X ≤ 0` says exactly that disjoint closed sets are separated by a clopen set. -/
theorem largeInductiveDimLe_zero_iff : LargeInductiveDimLe 0 X ↔
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  constructor
  · intro h A B hA hB hAB
    obtain ⟨V, hV, hAV, hVB, hfr⟩ :=
      h A Bᶜ hA hB.isOpen_compl (subset_compl_iff_disjoint_right.2 hAB)
    exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, hAV, subset_compl_iff_disjoint_right.1 hVB⟩
  · intro h F U hF hU hFU
    obtain ⟨C, hC, hFC, hCU⟩ := h F Uᶜ hF hU.isClosed_compl
      (subset_compl_iff_disjoint_right.1 (by rwa [compl_compl]))
    refine ⟨C, hC.isOpen, hFC, ?_, hC.frontier_eq⟩
    simpa using subset_compl_iff_disjoint_right.2 hCU

/-- A Lindelöf zero-dimensional space has `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_lindelof [LindelofSpace X] [ZeroDimensionalSpace X] :
    LargeInductiveDimLe 0 X := by
  rw [largeInductiveDimLe_zero_iff]
  intro A B hA hB hAB
  obtain ⟨P, Q, hP, hQ, hPQ, hAP, hBQ, hPQu⟩ :=
    PolishSpaces.exists_clopen_sep_of_zeroDimensional_lindelof hA hB hAB
  have hPc : IsClosed P := by
    have : P = Qᶜ := by
      ext x
      constructor
      · intro hxP hxQ; exact disjoint_left.1 hPQ hxP hxQ
      · intro hxQ
        have : x ∈ P ∪ Q := hPQu ▸ mem_univ x
        exact this.resolve_right hxQ
    rw [this]; exact hQ.isClosed_compl
  exact ⟨P, ⟨hPc, hP⟩, hAP, hPQ.mono_right hBQ⟩

/-- A regular space with `Ind ≤ 0` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_largeInductiveDimLe_zero [RegularSpace X]
    (h : LargeInductiveDimLe 0 X) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hx hU ↦ ?_
  obtain ⟨t, htn, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  obtain ⟨V, hV, htV, hVU, hfr⟩ := h t U htc hU htU
  exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, htV (mem_of_mem_nhds htn), hVU⟩

omit [TopologicalSpace X] in
/-- A refinement of order at most one is pairwise disjoint. -/
theorem disjoint_of_ncard_le_one {ι : Type w} [Finite ι] {V : ι → Set X}
    (h : ∀ x, {j | x ∈ V j}.ncard ≤ 1) {i j : ι} (hij : i ≠ j) : Disjoint (V i) (V j) := by
  refine disjoint_left.2 fun x hxi hxj ↦ ?_
  have hsub : ({i, j} : Set ι) ⊆ {l | x ∈ V l} := by
    rintro l (rfl | rfl) <;> assumption
  have := Set.ncard_le_ncard hsub (toFinite _)
  rw [Set.ncard_pair hij] at this
  have := h x
  omega

/-- In any space, `dim ≤ 0` implies `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_coveringDimLe_zero (h : OpenProblems.CoveringDimLe 0 X) :
    LargeInductiveDimLe 0 X := by
  classical
  intro F U hF hU hFU
  let W : Fin 2 → Set X := fun i ↦ if i = 0 then U else Fᶜ
  have hWo : ∀ i, IsOpen (W i) := fun i ↦ by
    by_cases hi : i = 0 <;> simp [W, hi, hU, hF.isOpen_compl]
  have hWc : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hx : x ∈ F
    · exact ⟨0, by simpa [W] using hFU hx⟩
    · exact ⟨1, by simpa [W] using hx⟩
  obtain ⟨m, V, hV, hVc, hord⟩ := h 2 W hWo hWc
  let P : Set X := ⋃ (j : Fin m) (_ : ¬ V j ⊆ Fᶜ), V j
  let Q : Set X := ⋃ (j : Fin m) (_ : V j ⊆ Fᶜ), V j
  have hPo : IsOpen P := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1
  have hQo : IsOpen Q := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1
  have hPQ : P = Qᶜ := by
    ext x
    simp only [P, Q, mem_iUnion, mem_compl_iff, not_exists, exists_prop]
    constructor
    · rintro ⟨j, hj, hxj⟩ l ⟨hl, hxl⟩
      have hjl : j ≠ l := fun e ↦ hj (e ▸ hl)
      exact disjoint_left.1 (disjoint_of_ncard_le_one (by simpa using hord) hjl) hxj hxl
    · intro hx
      have : x ∈ ⋃ j, V j := hVc ▸ mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 this
      exact ⟨j, fun hjF ↦ hx j ⟨hjF, hj⟩, hj⟩
  have hPc : IsClopen P := ⟨hPQ ▸ hQo.isClosed_compl, hPo⟩
  refine ⟨P, hPo, ?_, ?_, hPc.frontier_eq⟩
  · intro x hxF
    have : x ∈ ⋃ j, V j := hVc ▸ mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 this
    exact mem_iUnion₂.2 ⟨j, fun hjF ↦ hjF hj hxF, hj⟩
  · intro x hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    obtain ⟨i, hi⟩ := (hV j).2
    by_cases hi0 : i = 0
    · simpa [W, hi0] using hi hxj
    · exact absurd (by simpa [W, hi0] using hi) hj

/-! ### Invariance under homeomorphisms -/

/-- `Ind ≤ n` is invariant under homeomorphisms. -/
theorem largeInductiveDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) (h : LargeInductiveDimLe n Z₁) :
    LargeInductiveDimLe n Z₂ := by
  induction n generalizing Z₁ Z₂ with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h (e ⁻¹' F) (e ⁻¹' U) (hF.preimage e.continuous)
      (hU.preimage e.continuous) (preimage_mono hFU)
    refine ⟨e '' V, e.isOpenMap V hV, ?_, ?_, ?_⟩
    · intro y hy; exact ⟨e.symm y, hFV (by simpa using hy), by simp⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · rw [← e.image_frontier, hfr, image_empty]
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h (e ⁻¹' F) (e ⁻¹' U) (hF.preimage e.continuous)
      (hU.preimage e.continuous) (preimage_mono hFU)
    refine ⟨e '' V, e.isOpenMap V hV, ?_, ?_, ?_⟩
    · intro y hy; exact ⟨e.symm y, hFV (by simpa using hy), by simp⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · exact ih ((e.image (frontier V)).trans (Homeomorph.setCongr (e.image_frontier V))) hfr

/-- `ind ≤ n` is invariant under homeomorphisms. -/
theorem smallInductiveDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) (h : SmallInductiveDimLe n Z₁) :
    SmallInductiveDimLe n Z₂ := by
  induction n generalizing Z₁ Z₂ with
  | zero =>
    intro y U hU hy
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h (e.symm y) (e ⁻¹' U) (hU.preimage e.continuous)
      (by simpa using hy)
    refine ⟨e '' V, e.isOpenMap V hV, ⟨e.symm y, hxV, by simp⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · rw [← e.image_frontier, hfr, image_empty]
  | succ n ih =>
    intro y U hU hy
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h (e.symm y) (e ⁻¹' U) (hU.preimage e.continuous)
      (by simpa using hy)
    refine ⟨e '' V, e.isOpenMap V hV, ⟨e.symm y, hxV, by simp⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · exact ih ((e.image (frontier V)).trans (Homeomorph.setCongr (e.image_frontier V))) hfr

/-- `Ind ≤ n` is invariant under homeomorphisms. -/
theorem largeInductiveDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    LargeInductiveDimLe n Z₁ ↔ LargeInductiveDimLe n Z₂ :=
  ⟨largeInductiveDimLe_of_homeomorph e, largeInductiveDimLe_of_homeomorph e.symm⟩

/-- `ind ≤ n` is invariant under homeomorphisms. -/
theorem smallInductiveDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    SmallInductiveDimLe n Z₁ ↔ SmallInductiveDimLe n Z₂ :=
  ⟨smallInductiveDimLe_of_homeomorph e, smallInductiveDimLe_of_homeomorph e.symm⟩

/-- Zero-dimensionality is invariant under homeomorphisms. -/
theorem zeroDimensionalSpace_congr {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    ZeroDimensionalSpace Z₁ ↔ ZeroDimensionalSpace Z₂ :=
  smallInductiveDimLe_zero_iff.symm.trans ((smallInductiveDimLe_congr e).trans
    smallInductiveDimLe_zero_iff)

/-- A subspace `G` of a subspace `F` is homeomorphic to its image in the ambient space. -/
def subspaceImageHomeomorph (F : Set X) (G : Set F) : G ≃ₜ (Subtype.val '' G : Set X) :=
  IsEmbedding.subtypeVal.homeomorphImage G

/-- `Ind ≤ n` of a subspace of a subspace agrees with that of its image. -/
theorem largeInductiveDimLe_subspace_iff {n : ℕ} (F : Set X) (G : Set F) :
    LargeInductiveDimLe n G ↔ LargeInductiveDimLe n (Subtype.val '' G : Set X) :=
  largeInductiveDimLe_congr (subspaceImageHomeomorph F G)

/-- `ind ≤ n` of a subspace of a subspace agrees with that of its image. -/
theorem smallInductiveDimLe_subspace_iff {n : ℕ} (F : Set X) (G : Set F) :
    SmallInductiveDimLe n G ↔ SmallInductiveDimLe n (Subtype.val '' G : Set X) :=
  smallInductiveDimLe_congr (subspaceImageHomeomorph F G)

/-- Zero-dimensionality of a subspace of a subspace agrees with that of its image. -/
theorem zeroDimensionalSpace_subspace_iff (F : Set X) (G : Set F) :
    ZeroDimensionalSpace G ↔ ZeroDimensionalSpace (Subtype.val '' G : Set X) :=
  zeroDimensionalSpace_congr (subspaceImageHomeomorph F G)

/-! ### Covering dimension -/

/-- `dim ≤ m` implies `dim ≤ n` for `m ≤ n`. -/
theorem coveringDimLe_mono {m n : ℕ} (h : OpenProblems.CoveringDimLe m X) (hmn : m ≤ n) :
    OpenProblems.CoveringDimLe n X := by
  intro k U hU hc
  obtain ⟨l, V, hV, hVc, hord⟩ := h k U hU hc
  exact ⟨l, V, hV, hVc, fun x ↦ (hord x).trans (by omega)⟩

/-- A covering-dimension bound applies to covers indexed by any finite type. -/
theorem coveringDimLe_exists_refinement {n : ℕ} (h : OpenProblems.CoveringDimLe n X)
    {ι : Type w} [Finite ι]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ (m : ℕ) (V : Fin m → Set X), (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = univ) ∧ ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  obtain ⟨m, V, hV, hVc, hord⟩ := h k (U ∘ e.symm) (fun i ↦ hU _)
    (by rw [← hc]; exact e.symm.surjective.iUnion_comp U)
  refine ⟨m, V, fun j ↦ ⟨(hV j).1, ?_⟩, hVc, hord⟩
  obtain ⟨i, hi⟩ := (hV j).2
  exact ⟨e.symm i, hi⟩

/-- To prove a covering-dimension bound it suffices to find refinements indexed by finite
types. -/
theorem coveringDimLe_of_finite_refinement {n : ℕ}
    (h : ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
      ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X), (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
        (⋃ j, V j = univ) ∧ ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1) :
    OpenProblems.CoveringDimLe n X := by
  intro k U hU hc
  obtain ⟨κ, _, V, hV, hVc, hord⟩ := h k U hU hc
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin κ
  refine ⟨m, V ∘ e.symm, fun j ↦ hV _, ?_, fun x ↦ ?_⟩
  · rw [← hVc]; exact e.symm.surjective.iUnion_comp V
  · have : {j : Fin m | x ∈ (V ∘ e.symm) j} = e.symm ⁻¹' {j | x ∈ V j} := rfl
    rw [this, Set.ncard_preimage_of_injective_subset_range e.symm.injective
      (by simp)]
    exact hord x

/-- `dim ≤ n` is invariant under homeomorphisms. -/
theorem coveringDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂)
    (h : OpenProblems.CoveringDimLe n Z₁) :
    OpenProblems.CoveringDimLe n Z₂ := by
  intro k U hU hc
  obtain ⟨m, V, hV, hVc, hord⟩ := h k (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨m, fun j ↦ e.symm ⁻¹' V j, fun j ↦ ⟨(hV j).1.preimage e.symm.continuous, ?_⟩, ?_,
    fun y ↦ hord (e.symm y)⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun y hy ↦ ?_⟩
    simpa using hi hy
  · rw [← preimage_iUnion, hVc, preimage_univ]

/-- `dim ≤ n` is invariant under homeomorphisms. -/
theorem coveringDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    OpenProblems.CoveringDimLe n Z₁ ↔ OpenProblems.CoveringDimLe n Z₂ :=
  ⟨coveringDimLe_of_homeomorph e, coveringDimLe_of_homeomorph e.symm⟩

/-- `dim ≤ n` passes to closed subspaces. With the open-cover definition used here no separation
hypothesis is needed. -/
theorem coveringDimLe_subspace_of_isClosed {n : ℕ} (h : OpenProblems.CoveringDimLe n X) {F : Set X}
    (hF : IsClosed F) : OpenProblems.CoveringDimLe n F := by
  classical
  intro k U hU hc
  choose U' hU' hUU' using fun i ↦ isOpen_induced_iff.1 (hU i)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      have : x ∈ ⋃ i : Fin 0, U i := hc ▸ mem_univ x
      obtain ⟨i, _⟩ := mem_iUnion.1 this
      exact i.elim0
    · rw [Set.eq_empty_of_isEmpty {j : Fin 0 | _}, Set.ncard_empty]; omega
  let W : Option (Fin k) → Set X := fun o ↦ o.elim Fᶜ U'
  have hWo : ∀ o, IsOpen (W o) := by
    rintro (_ | i)
    · exact hF.isOpen_compl
    · exact hU' i
  have hWc : (⋃ o, W o) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hx : x ∈ F
    · have : (⟨x, hx⟩ : F) ∈ ⋃ i, U i := hc ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 this
      refine ⟨some i, ?_⟩
      have : (⟨x, hx⟩ : F) ∈ Subtype.val ⁻¹' U' i := by rw [hUU' i]; exact hi
      exact this
    · exact ⟨none, hx⟩
  obtain ⟨m, V, hV, hVc, hord⟩ := coveringDimLe_exists_refinement h W hWo hWc
  refine ⟨m, fun j ↦ Subtype.val ⁻¹' V j, fun j ↦ ⟨(hV j).1.preimage continuous_subtypeVal, ?_⟩,
    ?_, fun x ↦ hord x⟩
  · obtain ⟨o, ho⟩ := (hV j).2
    cases o with
    | none =>
      refine ⟨⟨0, hk⟩, fun x hx ↦ absurd x.property (ho hx)⟩
    | some i =>
      refine ⟨i, fun x hx ↦ ?_⟩
      rw [← hUU' i]
      exact ho hx
  · rw [← preimage_iUnion, hVc, preimage_univ]

/-! ### The countable sum theorem in dimension zero -/

/-- A pair of open sets with disjoint closures. -/
structure SepPair (X : Type u) [TopologicalSpace X] where
  /-- The first open set. -/
  U : Set X
  /-- The second open set. -/
  V : Set X
  isOpen_U : IsOpen U
  isOpen_V : IsOpen V
  disj : Disjoint (closure U) (closure V)

/-- One step of the sum theorem: a closed set with `Ind ≤ 0` can be absorbed into the two sides
of a separating pair. -/
theorem SepPair.exists_step [NormalSpace X] (p : SepPair X) {F : Set X} (hF : IsClosed F)
    (hFd : LargeInductiveDimLe 0 F) :
    ∃ q : SepPair X, closure p.U ⊆ q.U ∧ closure p.V ⊆ q.V ∧ F ⊆ q.U ∪ q.V := by
  rw [largeInductiveDimLe_zero_iff] at hFd
  obtain ⟨C, hC, hAC, hCB⟩ := hFd (Subtype.val ⁻¹' closure p.U) (Subtype.val ⁻¹' closure p.V)
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) (p.disj.preimage _)
  have hCX : IsClosed (Subtype.val '' C : Set X) :=
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ hC.1
  have hDX : IsClosed (Subtype.val '' Cᶜ : Set X) :=
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ hC.compl.1
  have hS : IsClosed (closure p.U ∪ Subtype.val '' C) := isClosed_closure.union hCX
  have hT : IsClosed (closure p.V ∪ Subtype.val '' Cᶜ) := isClosed_closure.union hDX
  have hST : Disjoint (closure p.U ∪ Subtype.val '' C) (closure p.V ∪ Subtype.val '' Cᶜ) := by
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨p.disj, ?_⟩, ?_, ?_⟩
    · refine disjoint_left.2 fun x hx ⟨y, hy, hyx⟩ ↦ hy (hAC ?_)
      change y.val ∈ closure p.U
      rw [hyx]; exact hx
    · refine disjoint_left.2 fun x ⟨y, hy, hyx⟩ hx ↦ disjoint_left.1 hCB hy ?_
      change y.val ∈ closure p.V
      rw [hyx]; exact hx
    · exact disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U₀, V₀, hU₀, hV₀, hSU₀, hTV₀, hUV₀⟩ := normal_separation hS hT hST
  obtain ⟨U₁, hU₁, hSU₁, hU₁c⟩ := normal_exists_closure_subset hS hU₀ hSU₀
  obtain ⟨V₁, hV₁, hTV₁, hV₁c⟩ := normal_exists_closure_subset hT hV₀ hTV₀
  refine ⟨⟨U₁, V₁, hU₁, hV₁, hUV₀.mono hU₁c hV₁c⟩, fun x hx ↦ hSU₁ (Or.inl hx),
    fun x hx ↦ hTV₁ (Or.inl hx), fun x hx ↦ ?_⟩
  by_cases hxC : (⟨x, hx⟩ : F) ∈ C
  · exact Or.inl (hSU₁ (Or.inr ⟨_, hxC, rfl⟩))
  · exact Or.inr (hTV₁ (Or.inr ⟨_, hxC, rfl⟩))

/-- The countable sum theorem for `Ind ≤ 0` in normal spaces: a normal space covered by
countably many closed sets of large inductive dimension `0` has `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_iUnion_nat [NormalSpace X] (F : ℕ → Set X)
    (hF : ∀ n, IsClosed (F n)) (hcov : (⋃ n, F n) = univ)
    (hd : ∀ n, LargeInductiveDimLe 0 (F n)) : LargeInductiveDimLe 0 X := by
  rw [largeInductiveDimLe_zero_iff]
  intro A B hA hB hAB
  obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ := normal_separation hA hB hAB
  obtain ⟨U₁, hU₁, hAU₁, hU₁c⟩ := normal_exists_closure_subset hA hU₀ hAU₀
  obtain ⟨V₁, hV₁, hBV₁, hV₁c⟩ := normal_exists_closure_subset hB hV₀ hBV₀
  let p₀ : SepPair X := ⟨U₁, V₁, hU₁, hV₁, hUV₀.mono hU₁c hV₁c⟩
  choose step hstepU hstepV hstepF using fun (n : ℕ) (p : SepPair X) ↦ p.exists_step (hF n) (hd n)
  let seq : ℕ → SepPair X := fun n ↦ Nat.rec (step 0 p₀) (fun k q ↦ step (k + 1) q) n
  have hseq0 : seq 0 = step 0 p₀ := rfl
  have hseqS : ∀ k, seq (k + 1) = step (k + 1) (seq k) := fun _ ↦ rfl
  have hmonoU : Monotone fun n ↦ (seq n).U := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    simp only [hseqS]
    exact subset_closure.trans (hstepU _ _)
  have hmonoV : Monotone fun n ↦ (seq n).V := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    simp only [hseqS]
    exact subset_closure.trans (hstepV _ _)
  have hFn : ∀ n, F n ⊆ (seq n).U ∪ (seq n).V := by
    intro n
    cases n with
    | zero => rw [hseq0]; exact hstepF _ _
    | succ k => rw [hseqS]; exact hstepF _ _
  let P : Set X := ⋃ n, (seq n).U
  let Q : Set X := ⋃ n, (seq n).V
  have hPQ : Disjoint P Q := by
    rw [disjoint_iUnion_left]; intro n; rw [disjoint_iUnion_right]; intro l
    have hnl := (hmonoU (le_max_left n l))
    have hln := (hmonoV (le_max_right n l))
    exact ((seq (max n l)).disj.mono subset_closure subset_closure).mono hnl hln
  have hPQu : P ∪ Q = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have : x ∈ ⋃ n, F n := hcov ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 this
    rcases hFn n hn with h | h
    · exact Or.inl (mem_iUnion.2 ⟨n, h⟩)
    · exact Or.inr (mem_iUnion.2 ⟨n, h⟩)
  have hPo : IsOpen P := isOpen_iUnion fun n ↦ (seq n).isOpen_U
  have hQo : IsOpen Q := isOpen_iUnion fun n ↦ (seq n).isOpen_V
  have hPc : IsClosed P := by
    have : P = Qᶜ := by
      ext x
      refine ⟨fun hxP hxQ ↦ disjoint_left.1 hPQ hxP hxQ, fun hxQ ↦ ?_⟩
      have : x ∈ P ∪ Q := hPQu ▸ mem_univ x
      exact this.resolve_right hxQ
    rw [this]; exact hQo.isClosed_compl
  have hA0 : A ⊆ P := fun x hx ↦ mem_iUnion.2 ⟨0, by
    rw [hseq0]; exact hstepU _ _ (subset_closure (hAU₁ hx))⟩
  have hB0 : B ⊆ Q := fun x hx ↦ mem_iUnion.2 ⟨0, by
    rw [hseq0]; exact hstepV _ _ (subset_closure (hBV₁ hx))⟩
  exact ⟨P, ⟨hPc, hPo⟩, hA0, hPQ.mono_right hB0⟩

/-- **The countable sum theorem for zero-dimensional spaces.** A regular Lindelöf space covered
by countably many closed zero-dimensional subspaces is zero-dimensional. -/
theorem zeroDimensionalSpace_of_iUnion_closed [RegularSpace X] [LindelofSpace X]
    (F : ℕ → Set X) (hF : ∀ n, IsClosed (F n)) (hcov : (⋃ n, F n) = univ)
    (hd : ∀ n, ZeroDimensionalSpace (F n)) : ZeroDimensionalSpace X := by
  refine zeroDimensionalSpace_of_largeInductiveDimLe_zero
    (largeInductiveDimLe_zero_of_iUnion_nat F hF hcov fun n ↦ ?_)
  have := hd n
  have : LindelofSpace (F n) := isLindelof_iff_lindelofSpace.1 (hF n).isLindelof
  exact largeInductiveDimLe_zero_of_lindelof

/-- The countable sum theorem for zero-dimensional spaces, for a closed cover indexed by any
countable type. -/
theorem zeroDimensionalSpace_of_iUnion_closed_countable [RegularSpace X] [LindelofSpace X]
    {ι : Type w} [Countable ι] (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hcov : (⋃ i, F i) = univ) (hd : ∀ i, ZeroDimensionalSpace (F i)) :
    ZeroDimensionalSpace X := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · have : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i, F i := hcov ▸ mem_univ x
      obtain ⟨i, _⟩ := mem_iUnion.1 this
      exact isEmptyElim i⟩
    infer_instance
  · obtain ⟨f, hf⟩ := exists_surjective_nat ι
    exact zeroDimensionalSpace_of_iUnion_closed (F ∘ f) (fun n ↦ hF _)
      (by rw [← hcov]; exact hf.iUnion_comp F) fun n ↦ hd _

/-- A countable regular `T₁` space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable [T1Space X] [RegularSpace X] [Countable X] :
    ZeroDimensionalSpace X := by
  refine zeroDimensionalSpace_of_iUnion_closed_countable (fun x : X ↦ ({x} : Set X))
    (fun x ↦ isClosed_singleton) (iUnion_of_singleton X) fun x ↦ ?_
  infer_instance

/-- A countable subset of a regular `T₁` space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable_set [T1Space X] [RegularSpace X] {s : Set X}
    (hs : s.Countable) : ZeroDimensionalSpace s := by
  have := hs.to_subtype
  exact zeroDimensionalSpace_of_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp1242
