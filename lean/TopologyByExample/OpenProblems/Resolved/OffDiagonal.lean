/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants

/-!
# First countable compacta with a paracompact complement of the diagonal

A first countable compact Hausdorff space `X` is metrizable if the complement of the diagonal in
the square is paracompact. Take a locally finite open cover of the complement by sets whose closures
miss the diagonal. Only countably many of its members meet a given line `{a} × X`. A closing-off
argument with finite subfamilies yields a countable dense set of points `a`. Hence the cover is
countable and the diagonal is a `G_δ`-set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OffDiagonal

variable {X : Type} [TopologicalSpace X]

/-- The complement of the diagonal. -/
abbrev Off (X : Type) : Set (X × X) := {p | p.1 ≠ p.2}

private theorem isOpen_off [T2Space X] : IsOpen (Off X) :=
  isOpen_ne_fun continuous_fst continuous_snd

/-- A locally finite family of open sets, covering the complement of the diagonal, whose closures
in the square miss the diagonal. -/
private theorem exists_cover [CompactSpace X] [T2Space X] [ParacompactSpace (Off X)] :
    ∃ V : Off X → Set (X × X), (∀ i, IsOpen (V i)) ∧ (∀ i, closure (V i) ⊆ Off X) ∧
      Off X ⊆ ⋃ i, V i ∧ ∀ K ⊆ Off X, IsCompact K → {i | (V i ∩ K).Nonempty}.Finite := by
  have h (y : Off X) : ∃ U : Set (X × X), IsOpen U ∧ y.val ∈ U ∧ closure U ⊆ Off X := by
    obtain ⟨C, ⟨hC, hCc⟩, hs⟩ :=
      (closed_nhds_basis y.val).mem_iff.mp ((isOpen_off (X := X)).mem_nhds y.property)
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC,
      (closure_minimal interior_subset hCc).trans hs⟩
  choose U hU hyU hUs using h
  obtain ⟨v, hv, hc, hf, hs⟩ := precise_refinement (fun y : Off X ↦ Subtype.val ⁻¹' U y)
    (fun y ↦ (hU y).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyU y⟩)
  have hsub (i) : Subtype.val '' v i ⊆ U i := image_subset_iff.mpr (hs i)
  refine ⟨fun i ↦ Subtype.val '' v i, fun i ↦ isOpen_off.isOpenMap_subtypeVal _ (hv i),
    fun i ↦ (closure_mono (hsub i)).trans (hUs i), fun p hp ↦ ?_, fun K hK hKc ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (⟨p, hp⟩ : Off X))
    exact mem_iUnion.mpr ⟨i, _, hi, rfl⟩
  · have hK' : IsCompact (Subtype.val ⁻¹' K : Set (Off X)) :=
      (IsInducing.subtypeVal.isCompact_preimage_iff (by rwa [Subtype.range_coe])).mpr hKc
    refine (hf.finite_nonempty_inter_compact hK').subset ?_
    rintro i ⟨_, ⟨y, hy, rfl⟩, hyK⟩
    exact ⟨y, hy, hyK⟩

section

variable [CompactSpace X] [T2Space X] [FirstCountableTopology X] {ι : Type} {V : ι → Set (X × X)}

/-- The indices of the members of the cover which meet a line. -/
private def Ind (V : ι → Set (X × X)) (A : Set X) : Set ι := {i | ∃ a ∈ A, ∃ x, (a, x) ∈ V i}

private theorem countable_ind (hsub : ∀ i, closure (V i) ⊆ Off X)
    (hf : ∀ K ⊆ Off X, IsCompact K → {i | (V i ∩ K).Nonempty}.Finite) {A : Set X}
    (hA : A.Countable) : (Ind V A).Countable := by
  have h : Ind V A = ⋃ a ∈ A, {i | ∃ x, (a, x) ∈ V i} := by
    ext i
    simp [Ind]
  rw [h]
  refine hA.biUnion fun a _ ↦ ?_
  obtain ⟨B, hB⟩ := (𝓝 a).exists_antitone_basis
  have hcov : {i | ∃ x, (a, x) ∈ V i} ⊆
      ⋃ n, {i | (V i ∩ (Prod.mk a '' (interior (B n))ᶜ)).Nonempty} := by
    rintro i ⟨x, hx⟩
    have hne : a ≠ x := hsub i (subset_closure hx)
    obtain ⟨n, -, hn⟩ := hB.toHasBasis.mem_iff.mp (isOpen_ne.mem_nhds hne)
    exact mem_iUnion.mpr ⟨n, (a, x), hx, x, fun h ↦ hn (interior_subset h) rfl, rfl⟩
  refine (countable_iUnion fun n ↦ (hf _ ?_ ?_).countable).mono hcov
  · rintro _ ⟨x, hx, rfl⟩ he
    obtain rfl : a = x := he
    exact hx (mem_interior_iff_mem_nhds.mpr (hB.toHasBasis.mem_of_mem trivial))
  · exact isOpen_interior.isClosed_compl.isCompact.image (by fun_prop)

/-- There is a countable dense set. -/
private theorem exists_dense (hV : ∀ i, IsOpen (V i)) (hsub : ∀ i, closure (V i) ⊆ Off X)
    (hc : Off X ⊆ ⋃ i, V i)
    (hf : ∀ K ⊆ Off X, IsCompact K → {i | (V i ∩ K).Nonempty}.Finite) [Nonempty X] :
    ∃ A : Set X, A.Countable ∧ Dense A := by
  classical
  have hp (F : Set ι) (A : Set X) : ∃ p : X, (∃ q, ∀ a ∈ A, (a, q) ∈ ⋃ i ∈ F, V i) →
      ∀ a ∈ A, (a, p) ∈ ⋃ i ∈ F, V i := by
    by_cases h : ∃ q, ∀ a ∈ A, (a, q) ∈ ⋃ i ∈ F, V i
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨Classical.arbitrary X, fun h' ↦ (h h').elim⟩
  choose p hp using hp
  let next (A : Set X) : Set X := A ∪ (fun F ↦ p F A) '' {F | F.Finite ∧ F ⊆ Ind V A}
  let S (n : ℕ) : Set X := next^[n] ∅
  have hS (n) : S (n + 1) = next (S n) := Function.iterate_succ_apply' _ _ _
  have hmono : Monotone S := monotone_nat_of_le_succ fun n ↦ hS n ▸ subset_union_left
  have hSc (n) : (S n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      rw [hS]
      exact ih.union ((countable_ofPred_finite_subset (countable_ind hsub hf ih)).image _)
  refine ⟨⋃ n, S n, countable_iUnion hSc, fun x ↦ by_contra fun hx ↦ ?_⟩
  let K : Set (X × X) := (fun b ↦ (b, x)) '' closure (⋃ n, S n)
  have hKs : K ⊆ Off X := by
    rintro _ ⟨b, hb, rfl⟩ he
    obtain rfl : b = x := he
    exact hx hb
  have hFf := hf K hKs (isClosed_closure.isCompact.image (by fun_prop))
  set F := {i | (V i ∩ K).Nonempty} with hF
  have hind : F ⊆ ⋃ n, Ind V (S n) := by
    rintro i ⟨_, hi, b, hb, rfl⟩
    obtain ⟨a, ha, haS⟩ := mem_closure_iff.mp hb _
      ((hV i).preimage (by fun_prop : Continuous fun b : X ↦ (b, x))) hi
    obtain ⟨n, hn⟩ := mem_iUnion.mp haS
    exact mem_iUnion.mpr ⟨n, a, hn, x, ha⟩
  obtain ⟨N, hN⟩ : ∃ N, F ⊆ Ind V (S N) := by
    have h (i) (hi : i ∈ F) : ∃ n, i ∈ Ind V (S n) := mem_iUnion.mp (hind hi)
    choose! g hg using h
    obtain ⟨N, hN⟩ := (hFf.image g).bddAbove
    refine ⟨N, fun i hi ↦ ?_⟩
    obtain ⟨a, ha, hx⟩ := hg i hi
    exact ⟨a, hmono (hN (mem_image_of_mem g hi)) ha, hx⟩
  have hq (n) (hn : N ≤ n) : p F (S n) ∈ S (n + 1) ∧ ∀ a ∈ S n, (a, p F (S n)) ∈ ⋃ i ∈ F, V i := by
    refine ⟨?_, hp F (S n) ⟨x, fun a ha ↦ ?_⟩⟩
    · rw [hS]
      refine .inr ⟨F, ⟨hFf, fun i hi ↦ ?_⟩, rfl⟩
      obtain ⟨a, ha, hx⟩ := hN hi
      exact ⟨a, hmono hn ha, hx⟩
    · have haK : (a, x) ∈ K := ⟨a, subset_closure (mem_iUnion.mpr ⟨n, ha⟩), rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (hKs haK))
      exact mem_iUnion₂.mpr ⟨i, ⟨_, hi, haK⟩, hi⟩
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (fun n ↦ p F (S n)) atTop)
  have hzc {C : Set X} (hC : IsClosed C) (h : ∀ᶠ n in atTop, p F (S n) ∈ C) : z ∈ C :=
    hC.closure_eq ▸ (mem_closure_iff_clusterPt.mpr (hz.mono (le_principal_iff.mpr h)))
  have h1 (a) (ha : a ∈ ⋃ n, S n) : (a, z) ∈ closure (⋃ i ∈ F, V i) := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp ha
    refine hzc (isClosed_closure.preimage (by fun_prop : Continuous fun b : X ↦ (a, b))) ?_
    filter_upwards [eventually_ge_atTop (max N m)] with n hn
    exact subset_closure ((hq n ((le_max_left _ _).trans hn)).2 a
      (hmono ((le_max_right _ _).trans hn) hm))
  have h2 : z ∈ closure (⋃ n, S n) := hzc isClosed_closure (by
    filter_upwards [eventually_ge_atTop N] with n hn
    exact subset_closure (mem_iUnion.mpr ⟨n + 1, (hq n hn).1⟩))
  have h3 : (z, z) ∈ closure (⋃ i ∈ F, V i) := by
    have hcl : closure (⋃ n, S n) ⊆ (fun b : X ↦ (b, z)) ⁻¹' closure (⋃ i ∈ F, V i) :=
      closure_minimal h1 (isClosed_closure.preimage (by fun_prop))
    exact hcl h2
  rw [hFf.closure_biUnion] at h3
  obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h3
  exact hsub i hi rfl

end

/-- A first countable compact Hausdorff space is metrizable if the complement of the diagonal in its
square is paracompact. -/
theorem metrizableSpace [CompactSpace X] [T2Space X] [FirstCountableTopology X]
    [ParacompactSpace (Off X)] : MetrizableSpace X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : DiscreteTopology X := ⟨Subsingleton.elim _ _⟩
    infer_instance
  obtain ⟨V, hV, hsub, hc, hf⟩ := exists_cover (X := X)
  obtain ⟨A, hA, hd⟩ := exists_dense hV hsub hc hf
  have hind := countable_ind hsub hf hA
  have hdiag : diagonal X = ⋂ i ∈ Ind V A, (closure (V i))ᶜ := by
    ext q
    simp only [mem_iInter]
    refine ⟨fun hq i _ hi ↦ hsub i hi hq, fun h ↦ by_contra fun hq ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show q ∈ Off X from hq))
    obtain ⟨a, ha, haA⟩ := hd.inter_open_nonempty _
      ((hV i).preimage (by fun_prop : Continuous fun b : X ↦ (b, q.2))) ⟨q.1, hi⟩
    exact h i ⟨a, haA, q.2, ha⟩ (subset_closure hi)
  exact CompactHausdorff.compact_t2_gDelta_diagonal_metrizable (hdiag ▸
    .biInter hind fun i _ ↦ isClosed_closure.isOpen_compl.isGδ)

end TopologyByExample.OpenProblems.Resolved.OffDiagonal
