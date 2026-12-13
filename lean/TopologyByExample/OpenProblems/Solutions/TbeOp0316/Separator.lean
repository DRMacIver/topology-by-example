/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Solutions.DimensionSum.CountableSum
import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Fiber

/-!
# Separators for spaces with a light map into the countable cube

Successively separate the closed sides of a neighborhood while lowering the multiplicity
of a countable family of test covers on the eventual frontier. On each compact piece, the
totally disconnected fibers allow one to split a suitable test refinement into pieces
subordinate to an arbitrary finite open cover, without increasing multiplicity. The closed
sum theorem then applies to the whole frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- A finite refinement by ambient open sets with the required bound on the indicated
subset. It need only cover that subset. -/
private def Passes (n : ℕ) (C : Set (Set X)) (E : Set X) : Prop :=
  ∃ (m : ℕ) (V : Fin m → Set X), (∀ j, IsOpen (V j) ∧ ∃ U ∈ C, V j ⊆ U) ∧
    E ⊆ ⋃ j, V j ∧ ∀ x ∈ E, {j | x ∈ V j}.ncard ≤ n + 1

private structure Sides (X : Type) [TopologicalSpace X] where
  left : Set X
  right : Set X
  cl : IsClosed left
  cr : IsClosed right
  sep : Disjoint left right

private def Next (n : ℕ) (C : Set (Set X)) (s t : Sides X) : Prop :=
  s.left ⊆ interior t.left ∧ s.right ⊆ interior t.right ∧
    (⋃₀ C = univ → Passes n C (t.leftᶜ ∩ t.rightᶜ))

/-- Refine the test cover jointly with a cover separating the two closed sides.
Where both colors occur, retaining just the left color saves one unit of multiplicity. -/
private theorem advance [NormalSpace X] (hdim : CoveringDimLe (n + 1) X)
    (C : Set (Set X)) (hc : C.Finite) (ho : ∀ U ∈ C, IsOpen U)
    (s : Sides X) : ∃ t : Sides X, Next n C s t := by
  classical
  obtain ⟨A, ha, hsa, hab⟩ :=
    normal_exists_closure_subset s.cl s.cr.isOpen_compl s.sep.subset_compl_right
  obtain ⟨B, hb, hsb, hba⟩ := normal_exists_closure_subset s.cr isClosed_closure.isOpen_compl
    (show s.right ⊆ (closure A)ᶜ from fun _ hx hy ↦ hab hy hx)
  by_cases hC : ⋃₀ C = univ
  swap
  · exact ⟨⟨closure A, closure B, isClosed_closure, isClosed_closure,
      Set.disjoint_left.mpr fun _ hx hy ↦ hba hy hx⟩,
      hsa.trans (interior_maximal subset_closure ha),
      hsb.trans (interior_maximal subset_closure hb),
      fun h ↦ (hC h).elim⟩
  have : Finite C := hc.to_subtype
  let U (p : C × Bool) := p.1.val ∩ if p.2 then (closure B)ᶜ else (closure A)ᶜ
  have hu (p : C × Bool) : IsOpen (U p) := by
    refine (ho _ p.1.property).inter ?_
    split <;> exact isClosed_closure.isOpen_compl
  have huc : ⋃ p, U p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, huC, hxu⟩ := mem_sUnion.mp (hC ▸ mem_univ x)
    by_cases hx : x ∈ closure A
    · exact mem_iUnion.mpr ⟨(⟨u, huC⟩, true), hxu, fun hy ↦ hba hy hx⟩
    · exact mem_iUnion.mpr ⟨(⟨u, huC⟩, false), hxu, hx⟩
  obtain ⟨m, W, hw, hwc, hwo⟩ := coveringDimLe_exists_refinement hdim U hu huc
  choose a haW using fun j ↦ (hw j).2
  let L (j : Fin m) := if (a j).2 then W j else ∅
  let R (j : Fin m) := if (a j).2 then ∅ else W j
  have hL (j) : IsOpen (L j) := by unfold L; split <;> simp [(hw j).1]
  have hR (j) : IsOpen (R j) := by unfold R; split <;> simp [(hw j).1]
  have hd : Disjoint (⋃ j, R j)ᶜ (⋃ j, L j)ᶜ := by
    refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hwc ▸ mem_univ x)
    by_cases he : (a j).2 = true
    · exact hy (mem_iUnion.mpr ⟨j, by simpa [L, he] using hj⟩)
    · exact hx (mem_iUnion.mpr ⟨j, by simpa [R, he] using hj⟩)
  let t : Sides X := ⟨_, _, (isOpen_iUnion hR).isClosed_compl,
    (isOpen_iUnion hL).isClosed_compl, hd⟩
  refine ⟨t, hsa.trans (interior_maximal ?_ ha), hsb.trans (interior_maximal ?_ hb), fun _ ↦ ?_⟩
  · intro x hx hxr
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxr
    by_cases he : (a j).2 = true
    · simp [R, he] at hj
    · have h := (haW j (show x ∈ W j by simpa [R, he] using hj)).2
      exact (show x ∉ closure A by simpa [he] using h) (subset_closure hx)
  · intro x hx hxl
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxl
    by_cases he : (a j).2 = true
    · have h := (haW j (show x ∈ W j by simpa [L, he] using hj)).2
      exact (show x ∉ closure B by simpa [he] using h) (subset_closure hx)
    · simp [L, he] at hj
  · have hLW (j : Fin m) : L j ⊆ W j := by unfold L; split <;> simp
    refine ⟨m, L, fun j ↦ ⟨hL j, (a j).1.val, (a j).1.property,
      (hLW j).trans ((haW j).trans inter_subset_left)⟩, ?_, ?_⟩
    · exact fun x hx ↦ not_not.mp hx.2
    intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, R i from not_not.mp hx.1)
    have he : (a j).2 ≠ true := by intro h; simp [R, h] at hj
    have hs : {i | x ∈ L i} ⊂ {i | x ∈ W i} := by
      refine (ssubset_iff_of_subset (fun i hi ↦ hLW i hi)).mpr ⟨j, ?_, ?_⟩
      · simpa [R, he] using hj
      · simp [L, he]
    exact Nat.le_of_lt_succ ((ncard_lt_ncard hs).trans_le (hwo x))

private theorem simultaneous [NormalSpace X] (hdim : CoveringDimLe (n + 1) X)
    {I : Type} [Nonempty I] [Countable I] (C : I → Set (Set X))
    (hc : ∀ i, (C i).Finite) (ho : ∀ i, ∀ U ∈ C i, IsOpen U)
    (A O : Set X) (hA : IsClosed A) (hO : IsOpen O) (hAO : A ⊆ O) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ V ⊆ O ∧
      ∀ i, ⋃₀ C i = univ → Passes n (C i) (frontier V) := by
  classical
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  let s₀ : Sides X := ⟨A, Oᶜ, hA, hO.isClosed_compl,
    Set.disjoint_left.mpr fun _ hx hy ↦ hy (hAO hx)⟩
  let step (i : ℕ) (s : Sides X) := advance hdim (C (f i)) (hc _) (ho _) s
  let s : ℕ → Sides X := Nat.rec s₀ (fun i t ↦ (step i t).choose)
  have hs (i : ℕ) : Next n (C (f i)) (s i) (s (i + 1)) := (step i (s i)).choose_spec
  have hm : Monotone (fun i ↦ (s i).left) :=
    monotone_nat_of_le_succ fun i ↦ (hs i).1.trans interior_subset
  have hn : Monotone (fun i ↦ (s i).right) :=
    monotone_nat_of_le_succ fun i ↦ (hs i).2.1.trans interior_subset
  let V := ⋃ i, (s i).left
  have hv : IsOpen V := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp ((hs i).1 hi))
      (subset_iUnion (fun j ↦ (s j).left) (i + 1))
  have hd (i : ℕ) : Disjoint (closure V) (s i).right := by
    have hl : V ⊆ (interior (s (i + 1)).right)ᶜ := by
      intro x hx hy
      obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      exact Set.disjoint_left.mp (s (max j (i + 1))).sep (hm (le_max_left _ _) hj)
        (hn (le_max_right _ _) (interior_subset hy))
    have hcl := closure_minimal hl isOpen_interior.isClosed_compl
    exact Set.disjoint_left.mpr fun _ hx hy ↦ hcl hx ((hs i).2.1 hy)
  refine ⟨V, hv, subset_iUnion (fun i ↦ (s i).left) 0, ?_, ?_⟩
  · intro x hx
    by_contra hxo
    exact Set.disjoint_left.mp (hd 0) (subset_closure hx) hxo
  intro i hi
  obtain ⟨j, rfl⟩ := hf i
  obtain ⟨m, U, hu, huc, huo⟩ := (hs j).2.2 hi
  have hsub : frontier V ⊆ (s (j + 1)).leftᶜ ∩ (s (j + 1)).rightᶜ := by
    rw [hv.frontier_eq]
    exact fun x hx ↦ ⟨fun h ↦ hx.2 (mem_iUnion.mpr ⟨j + 1, h⟩),
      Set.disjoint_left.mp (hd (j + 1)) hx.1⟩
  exact ⟨m, U, hu, hsub.trans huc, fun x hx ↦ huo x (hsub hx)⟩

private abbrev Cube := ℕ → unitInterval

private def test (p : X → Cube) (F : Finset (countableBasis Cube)) : Set (Set X) :=
  (fun B : countableBasis Cube ↦ p ⁻¹' B.val) '' (F : Set (countableBasis Cube))

/-- For each cover of a compact domain, a finite basic cover of the entire cube suffices.
This includes neighborhoods of values outside the image, whose fibers are empty. -/
private theorem basic_splitting {E : Type} [TopologicalSpace E] [T2Space E] [CompactSpace E]
    (q : E → Cube) (hq : Continuous q)
    (hlight : ∀ C : Set E, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, q x = q y) → C.Subsingleton)
    {k : ℕ} (U : Fin k → Set E) (hu : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ F : Finset (countableBasis Cube), (∀ y : Cube, ∃ B ∈ F, y ∈ B.val) ∧
      ∀ B ∈ F, ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
        Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ q ⁻¹' B.val ⊆ ⋃ i, V i := by
  classical
  have localBasis (y : Cube) : ∃ B : countableBasis Cube, y ∈ B.val ∧
      ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
        Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ q ⁻¹' B.val ⊆ ⋃ i, V i := by
    obtain ⟨W, hw, hy, V, hv, hd, hcov⟩ := local_split q hq hlight U hu hc y
    obtain ⟨B, hB, hyB, hb⟩ := (isBasis_countableBasis Cube).exists_subset_of_mem_open hy hw
    exact ⟨⟨B, hB⟩, hyB, V, hv, hd, (preimage_mono hb).trans hcov⟩
  choose a ha hv using localBasis
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun y ↦ (a y).val)
    (fun y ↦ isOpen_of_mem_countableBasis (a y).property)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, ha y⟩)
  refine ⟨s.image a, fun y ↦ ?_, fun B hB ↦ ?_⟩
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨a z, Finset.mem_image_of_mem a hz, hy⟩
  · obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hB
    exact hv y

/-- Split each member of the ambient refinement by a disjoint family on the compact piece.
At each point, the projection onto the original indices is injective on the covering indices. -/
private theorem piece_dim {E : Type} [TopologicalSpace E] [T2Space E] [CompactSpace E]
    (p : X → Cube) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {S : Set X} (hpass : ∀ F, ⋃₀ test p F = univ → Passes n (test p F) S)
    (r : E → X) (hr : Continuous r) (hi : Injective r) (hs : ∀ e, r e ∈ S) :
    CoveringDimLe n E := by
  classical
  have hl (C : Set E) (hc : IsCompact C) (hd : IsConnected C)
      (he : ∀ x ∈ C, ∀ y ∈ C, (p ∘ r) x = (p ∘ r) y) : C.Subsingleton := by
    have hsub : (r '' C).Subsingleton := by
      refine hlight _ (hc.image hr) (hd.image r hr.continuousOn) ?_
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact he x hx y hy
    exact fun _ hx _ hy ↦ hi (hsub (mem_image_of_mem r hx) (mem_image_of_mem r hy))
  refine coveringDimLe_of_finite_refinement fun k U hu hc ↦ ?_
  obtain ⟨F, hf, hsplit⟩ := basic_splitting (p ∘ r) (hp.comp hr) hl U hu hc
  have hfc : ⋃₀ test p F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨B, hB, hx⟩ := hf (p x)
    exact mem_sUnion.mpr ⟨p ⁻¹' B.val, ⟨B, hB, rfl⟩, hx⟩
  obtain ⟨m, W, hw, hwc, hwo⟩ := hpass F hfc
  have each (j : Fin m) : ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      Pairwise (fun i l ↦ Disjoint (V i) (V l)) ∧ r ⁻¹' W j ⊆ ⋃ i, V i := by
    obtain ⟨_, ⟨B, hB, rfl⟩, hsub⟩ := (hw j).2
    obtain ⟨V, hv, hd, hvC⟩ := hsplit B hB
    exact ⟨V, hv, hd, fun _ h ↦ hvC (hsub h)⟩
  choose V hv hd hvC using each
  let Q (a : Fin m × Fin k) := r ⁻¹' W a.1 ∩ V a.1 a.2
  refine ⟨Fin m × Fin k, inferInstance, Q, fun a ↦ ⟨((hw a.1).1.preimage hr).inter
    (hv a.1 a.2).1, a.2, inter_subset_right.trans (hv a.1 a.2).2⟩, ?_, fun e ↦ ?_⟩
  · refine eq_univ_of_forall fun e ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hwc (hs e))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvC j hj)
    exact mem_iUnion.mpr ⟨(j, i), hj, hi⟩
  · refine (ncard_le_ncard_of_injOn (s := {a | e ∈ Q a}) (t := {j | r e ∈ W j})
      Prod.fst (fun a ha ↦ ha.1) ?_).trans
      (hwo (r e) (hs e))
    rintro ⟨j, i⟩ ha ⟨j', i'⟩ hb (he : j = j')
    subst j'
    have h : i = i' := by
      by_contra hne
      exact Set.disjoint_left.mp (hd j hne) ha.2 hb.2
    rw [h]

/-- A normal σ-compact space of dimension at most `n + 1` admitting a continuous map
to the countable cube which collapses no nondegenerate continuum has neighborhoods with
frontier of dimension at most `n`. -/
public theorem light_separator {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    [SigmaCompactSpace X] {n : ℕ} (hdim : CoveringDimLe (n + 1) X)
    (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    (A O : Set X) (hA : IsClosed A) (hO : IsOpen O) (hAO : A ⊆ O) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ V ⊆ O ∧ CoveringDimLe n (frontier V) := by
  have hc (F : Finset (countableBasis Cube)) : (test p F).Finite :=
    F.finite_toSet.image _
  have ho (F : Finset (countableBasis Cube)) : ∀ U ∈ test p F, IsOpen U := by
    rintro _ ⟨B, _, rfl⟩
    exact (isOpen_of_mem_countableBasis B.property).preimage hp
  obtain ⟨V, hv, ha, hvo, hpass⟩ := simultaneous hdim (test p) hc ho A O hA hO hAO
  refine ⟨V, hv, ha, hvo, ?_⟩
  have : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
  have : SigmaCompactSpace (frontier V) := isClosed_frontier.sigmaCompactSpace
  refine DimensionSum.coveringDimLe_of_closed_cover (compactCovering (frontier V))
    (fun i ↦ (isCompact_compactCovering _ i).isClosed) (iUnion_compactCovering _) (fun i ↦ ?_)
  have : CompactSpace (compactCovering (frontier V) i) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering _ i)
  exact piece_dim p hp hlight hpass (fun x ↦ x.val.val)
    (continuous_subtypeVal.comp continuous_subtypeVal)
    (Subtype.val_injective.comp Subtype.val_injective) (fun x ↦ x.val.property)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
