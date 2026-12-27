/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5Restoration
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Canonical uncountable core and quasicomponent collapse

If a nontrivial Polish biconnected space without a dispersion point has no
good Polish subspace admitting a closed countable dispersion set, then the
intersection `canonicalCore` of the closures of the unique nondegenerate
components after closed countable deletions is a proper, closed, uncountable
subset which:

* becomes a dispersion set after deleting at most one point outside it;
* cannot have any two of its points separated by a countable closed separator;
* collapses modulo any countable subset `D` into a single quasicomponent of
  `Dᶜ` (`canonicalCore_diff_subset_same_clopen`);
* meets the surviving component `Q_T` uncountably along every closed separator
  separating two of its points.

As an immediate consequence, every nontrivial Polish biconnected space without
a dispersion point that admits a countable set with totally separated complement
— in particular, every rim-countable (rational) such space — must contain a
good Polish subspace with a closed countable dispersion set.

This file was written by Gemini (Google's AI model) via Antigravity working
under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter
open TopologyByExample.Conj5Restoration

namespace TopologyByExample.Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X]

/-- A subset `C` admits a closed countable dispersion set (in its subspace topology). -/
def HasClosedCountableCore (C : Set X) : Prop :=
  ∃ S : Set X, S ⊆ C ∧ IsClosed (Subtype.val ⁻¹' S : Set C) ∧
    S.Countable ∧ IsTotallyDisconnected (C \ S)

/-- A space is rim-countable (rational) if it admits a topological basis of open
sets whose frontiers are countable. -/
def IsRimCountable (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧ ∀ U ∈ ℬ, (frontier U).Countable

/-- The type of closed countable subsets of `X`. -/
abbrev ClosedCountable (X : Type*) [TopologicalSpace X] :=
  {S : Set X // IsClosed S ∧ S.Countable}

/-- In a nontrivial connected Polish space, every nonempty open set is uncountable. -/
theorem not_countable_of_isOpen_nonempty [PolishSpace X] [PreconnectedSpace X] [Nontrivial X]
    {U : Set X} (hUo : IsOpen U) (hUne : U.Nonempty) : ¬U.Countable := by
  intro hUc
  have : BaireSpace U := hUo.baireSpace
  have : Countable U := hUc.to_subtype
  have hnot_all_dense : ¬∀ x : U, Dense ({x}ᶜ : Set U) := by
    intro hall
    have hdense := dense_iInter_of_isOpen (fun x : U ↦ isClosed_singleton.isOpen_compl) hall
    have hempty : (⋂ x : U, ({x}ᶜ : Set U)) = ∅ := by
      ext x
      simp
    rw [hempty] at hdense
    obtain ⟨x, hx⟩ := hUne
    exact Set.notMem_empty (⟨x, hx⟩ : U) (by simpa using hdense ⟨x, hx⟩)
  push Not at hnot_all_dense
  obtain ⟨y, hy⟩ := hnot_all_dense
  have hnot_closed_compl : ¬closure ({y}ᶜ : Set U) = Set.univ := fun h ↦
    hy (dense_iff_closure_eq.mpr h)
  have hsub : (closure ({y}ᶜ : Set U))ᶜ ⊆ ({y} : Set U) := by
    intro z hz
    by_contra hzy
    exact hz (subset_closure hzy)
  have hne : ((closure ({y}ᶜ : Set U))ᶜ : Set U).Nonempty :=
    Set.nonempty_compl.mpr hnot_closed_compl
  have hEq : ({y} : Set U) = (closure ({y}ᶜ : Set U))ᶜ := by
    apply Subset.antisymm _ hsub
    obtain ⟨z, hz⟩ := hne
    have hzy : z = y := hsub hz
    subst hzy
    exact singleton_subset_iff.mpr hz
  have hopen_sub : IsOpen ({y} : Set U) := hEq ▸ isClosed_closure.isOpen_compl
  have hopen_X : IsOpen ({y.val} : Set X) := by
    have himg : Subtype.val '' ({y} : Set U) = {y.val} := image_singleton
    rw [← himg]
    exact hUo.isOpenEmbedding_subtypeVal.isOpenMap _ hopen_sub
  have hclopen : IsClopen ({y.val} : Set X) := ⟨isClosed_singleton, hopen_X⟩
  have huniv : ({y.val} : Set X) = Set.univ := hclopen.eq_univ (singleton_nonempty _)
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have ha : a = y.val := by
    have : a ∈ ({y.val} : Set X) := huniv ▸ mem_univ a
    exact this
  have hb : b = y.val := by
    have : b ∈ ({y.val} : Set X) := huniv ▸ mem_univ b
    exact this
  exact hab (ha.trans hb.symm)

/-- In a nontrivial connected Polish space, the complement of a countable set is dense. -/
theorem dense_compl_of_countable [PolishSpace X] [PreconnectedSpace X] [Nontrivial X]
    {D : Set X} (hDc : D.Countable) : Dense Dᶜ := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  by_contra hdisj
  have hsub : U ⊆ D := fun x hxU ↦ by
    by_contra hxD
    exact hdisj ⟨x, hxU, hxD⟩
  exact not_countable_of_isOpen_nonempty hUo hUne (hDc.mono hsub)

/-- Under the no-closed-countable-core hypothesis, the complement of every closed
countable set is nonsmall. -/
theorem not_small_compl_of_no_closedCountableCore [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S : ClosedCountable X) : ¬Small S.valᶜ := by
  intro hs
  obtain ⟨F, hFsub, hFtd⟩ := small_iff_subsingleton_dispersion.mp hs
  apply hno Set.univ hX
  refine ⟨S.val ∪ F, subset_univ _, ?_, S.property.2.union hFsub.countable, ?_⟩
  · exact (S.property.1.union hFsub.finite.isClosed).preimage continuous_subtypeVal
  · convert hFtd using 1
    ext x
    simp [Set.mem_union, not_or]

/-- The unique nondegenerate good component of the complement of a closed countable set. -/
def survivingComponent [PolishSpace X] [BiconnectedSpace X]
    (hX : Good (Set.univ : Set X))
    (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)
    (S : ClosedCountable X) : Set X :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose

section SurvivingComponentAPI

variable [PolishSpace X] [BiconnectedSpace X]
variable (hX : Good (Set.univ : Set X))
variable (hno : ∀ C : Set X, Good C → ¬HasClosedCountableCore C)

theorem survivingComponent_subset (S : ClosedCountable X) :
    survivingComponent hX hno S ⊆ S.valᶜ :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose_spec.1

theorem survivingComponent_isPreconnected (S : ClosedCountable X) :
    IsPreconnected (survivingComponent hX hno S) :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose_spec.2.1

theorem survivingComponent_nontrivial (S : ClosedCountable X) :
    (survivingComponent hX hno S).Nontrivial :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose_spec.2.2.1

theorem survivingComponent_eq_connectedComponentIn (S : ClosedCountable X) :
    ∃ x ∈ S.valᶜ, survivingComponent hX hno S = connectedComponentIn S.valᶜ x :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose_spec.2.2.2.1

theorem survivingComponent_max (S : ClosedCountable X) {B : Set X}
    (hBS : B ⊆ S.valᶜ) (hBc : IsPreconnected B) (hBn : B.Nontrivial) :
    B ⊆ survivingComponent hX hno S :=
  (exists_maximal_component
    (fun h ↦ not_small_compl_of_no_closedCountableCore hX hno S
      (small_of_totallyDisconnected h))).choose_spec.2.2.2.2 B hBS hBc hBn

/-- Relative closedness of `survivingComponent S` in `Sᶜ` gives `closure (Q S) \ S = Q S`. -/
theorem closure_survivingComponent_diff (S : ClosedCountable X) :
    closure (survivingComponent hX hno S) \ S.val = survivingComponent hX hno S := by
  obtain ⟨x, hx, hEq⟩ := survivingComponent_eq_connectedComponentIn hX hno S
  obtain ⟨F, hFc, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
    (s := connectedComponent (⟨x, hx⟩ : (S.valᶜ : Set X))) isClosed_connectedComponent
  have hQeq : survivingComponent hX hno S = F ∩ S.valᶜ := by
    rw [hEq, connectedComponentIn_eq_image hx, hFeq, Subtype.range_coe]
  apply Subset.antisymm
  · intro y hy
    have hyF : y ∈ F := closure_minimal (hQeq ▸ inter_subset_left) hFc hy.1
    rw [hQeq]
    exact ⟨hyF, hy.2⟩
  · intro y hy
    exact ⟨subset_closure hy, survivingComponent_subset hX hno S hy⟩

/-- Surviving components shrink as the deleted closed countable set grows. -/
theorem survivingComponent_anti {S T : ClosedCountable X} (hST : S.val ⊆ T.val) :
    survivingComponent hX hno T ⊆ survivingComponent hX hno S :=
  survivingComponent_max hX hno S
    ((survivingComponent_subset hX hno T).trans (compl_subset_compl.mpr hST))
    (survivingComponent_isPreconnected hX hno T)
    (survivingComponent_nontrivial hX hno T)

/-- The canonical core `K_X = ⋂_S closure (Q_S)` over all closed countable sets `S`. -/
def canonicalCore : Set X :=
  ⋂ S : ClosedCountable X, closure (survivingComponent hX hno S)

theorem isClosed_canonicalCore : IsClosed (canonicalCore hX hno) :=
  isClosed_iInter fun _ ↦ isClosed_closure

theorem canonicalCore_subset_closure (S : ClosedCountable X) :
    canonicalCore hX hno ⊆ closure (survivingComponent hX hno S) :=
  iInter_subset _ S

theorem canonicalCore_diff_subset_survivingComponent (S : ClosedCountable X) :
    canonicalCore hX hno \ S.val ⊆ survivingComponent hX hno S := by
  rw [← closure_survivingComponent_diff hX hno S]
  exact sdiff_subset_sdiff_left (canonicalCore_subset_closure hX hno S)

/-- `canonicalCore` is a proper closed subset of `X`. -/
theorem canonicalCore_ne_univ : canonicalCore hX hno ≠ Set.univ := by
  let : Nontrivial X := nontrivial_univ_iff.mp hX.nontrivial
  obtain ⟨S, ⟨hSc, U, V, hUo, hVo, hUV, hUne, hVne, hcov⟩, hScount⟩ :=
    exists_countable_closedSeparator_of_polishSpace_biconnected (X := X)
  let S' : ClosedCountable X := ⟨S, hSc, hScount⟩
  have hQsub : survivingComponent hX hno S' ⊆ U ∪ V :=
    (survivingComponent_subset hX hno S').trans hcov.symm.subset
  intro huniv
  rcases (survivingComponent_isPreconnected hX hno S').subset_or_subset hUo hVo hUV hQsub with
      hQU | hQV
  · obtain ⟨v, hv⟩ := hVne
    have hvK : v ∈ canonicalCore hX hno := huniv ▸ mem_univ v
    have hvcl : v ∈ closure (survivingComponent hX hno S') :=
      canonicalCore_subset_closure hX hno S' hvK
    have hsubV : survivingComponent hX hno S' ⊆ Vᶜ :=
      fun z hz hzv ↦ Set.disjoint_left.mp hUV (hQU hz) hzv
    exact closure_minimal hsubV hVo.isClosed_compl hvcl hv
  · obtain ⟨u, hu⟩ := hUne
    have huK : u ∈ canonicalCore hX hno := huniv ▸ mem_univ u
    have hucl : u ∈ closure (survivingComponent hX hno S') :=
      canonicalCore_subset_closure hX hno S' huK
    have hsubU : survivingComponent hX hno S' ⊆ Uᶜ :=
      fun z hz hzu ↦ Set.disjoint_left.mp hUV hzu (hQV hz)
    exact closure_minimal hsubU hUo.isClosed_compl hucl hu

/-- The complement of `canonicalCore` has a closed countable dispersion set, so it is small. -/
theorem small_compl_canonicalCore : Small (canonicalCore hX hno)ᶜ := by
  classical
  obtain ⟨J, hJc, hJeq⟩ := isOpen_iUnion_countable
    (fun S : ClosedCountable X ↦ (closure (survivingComponent hX hno S))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl)
  have hKcompl : (canonicalCore hX hno)ᶜ = ⋃ S ∈ J, (closure (survivingComponent hX hno S))ᶜ := by
    rw [canonicalCore, compl_iInter, ← hJeq]
  have hJne : J.Nonempty := by
    by_contra hje
    rw [not_nonempty_iff_eq_empty.mp hje] at hKcompl
    simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, compl_empty_iff] at hKcompl
    exact canonicalCore_ne_univ hX hno hKcompl
  obtain ⟨seq, hseq⟩ := hJc.exists_eq_range hJne
  -- Cumulative closed countable sets `T n = ⋃ j ≤ n, seq j`
  let T : ℕ → ClosedCountable X := fun n ↦
    ⟨⋃ j ≤ n, (seq j).val,
      (finite_le_nat n).isClosed_biUnion fun j _ ↦ (seq j).property.1,
      (finite_le_nat n).countable.biUnion fun j _ ↦ (seq j).property.2⟩
  let C : ℕ → Set X := fun n ↦
    match n with
    | 0 => Set.univ
    | n + 1 => closure (survivingComponent hX hno (T n))
  have hCclosed : ∀ n, IsClosed (C n) := fun n ↦ by
    cases n with
    | zero => exact isClosed_univ
    | succ n => exact isClosed_closure
  have hCanti : Antitone C := by
    refine antitone_nat_of_succ_le fun n ↦ ?_
    cases n with
    | zero => exact subset_univ _
    | succ n =>
      apply closure_mono
      apply survivingComponent_anti hX hno
      intro x hx
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨j, Nat.le_succ_of_le hj, hxj⟩
  have hKeq : canonicalCore hX hno = ⋂ n : ℕ, C n := by
    apply Subset.antisymm
    · refine subset_iInter fun n ↦ ?_
      cases n with
      | zero => exact subset_univ _
      | succ n => exact canonicalCore_subset_closure hX hno (T n)
    · intro x hx
      by_contra hxK
      have hxU : x ∈ (canonicalCore hX hno)ᶜ := hxK
      rw [hKcompl, hseq] at hxU
      obtain ⟨S, ⟨n, rfl⟩, hxS⟩ := mem_iUnion₂.mp hxU
      have hxCn : x ∈ C (n + 1) := mem_iInter.mp hx (n + 1)
      apply hxS
      have hsub : (seq n).val ⊆ (T n).val := fun y hy ↦
        mem_iUnion₂.mpr ⟨n, le_rfl, hy⟩
      exact closure_mono (survivingComponent_anti hX hno hsub) hxCn
  let R : Set X := ⋃ n : ℕ, (T n).val ∩ C n
  have hRcount : R.Countable :=
    countable_iUnion fun n ↦ (T n).property.2.mono inter_subset_left
  have hRclosed_in : IsOpen ((canonicalCore hX hno)ᶜ \ R) := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨hxK, hxR⟩
    rw [hKeq] at hxK
    have hxnot : ∃ N : ℕ, x ∉ C N := by
      by_contra hall
      push Not at hall
      exact hxK (mem_iInter.mpr hall)
    obtain ⟨N, hN⟩ := hxnot
    let F : Set X := C N ∪ ⋃ j < N, ((T j).val ∩ C j)
    have hFc : IsClosed F :=
      (hCclosed N).union ((finite_lt_nat N).isClosed_biUnion fun j _ ↦
        (T j).property.1.inter (hCclosed j))
    refine ⟨Fᶜ, ?_, hFc.isOpen_compl, ?_⟩
    · intro y hyF
      refine ⟨?_, ?_⟩
      · intro hyK
        rw [hKeq] at hyK
        exact hyF (Or.inl (mem_iInter.mp hyK N))
      · intro hyR
        obtain ⟨m, hym⟩ := mem_iUnion.mp hyR
        rcases lt_or_ge m N with hlt | hge
        · exact hyF (Or.inr (mem_iUnion₂.mpr ⟨m, hlt, hym⟩))
        · exact hyF (Or.inl (hCanti hge hym.2))
    · rintro (hxC | hxU)
      · exact hN hxC
      · obtain ⟨j, _, hxj⟩ := mem_iUnion₂.mp hxU
        exact hxR (mem_iUnion.mpr ⟨j, hxj⟩)
  have hRdisp : IsTotallyDisconnected ((canonicalCore hX hno)ᶜ \ R) := by
    intro E hE hEc
    by_contra hEn
    have hEnt : E.Nontrivial := Set.not_subsingleton_iff.mp hEn
    have hEC : ∀ n : ℕ, E ⊆ C n := by
      intro n
      induction n with
      | zero => exact subset_univ _
      | succ n ih =>
        have hET : E ⊆ (T n).valᶜ := fun y hy hyT ↦
          (hE hy).2 (mem_iUnion.mpr ⟨n, hyT, ih hy⟩)
        exact (survivingComponent_max hX hno (T n) hET hEc hEnt).trans subset_closure
    obtain ⟨x, hxE⟩ := hEnt.nonempty
    exact (hE hxE).1 (hKeq ▸ mem_iInter.mpr fun n ↦ hEC n hxE)
  by_contra hns
  obtain ⟨Y, hYK, hYg⟩ := exists_good_component
    (isClosed_canonicalCore hX hno).isOpen_compl.isGδ hns
  apply hno Y hYg
  refine ⟨R ∩ Y, inter_subset_right, ?_, hRcount.mono inter_subset_left, ?_⟩
  · have hEq : (Subtype.val ⁻¹' (R ∩ Y) : Set Y) =
        (Subtype.val ⁻¹' ((canonicalCore hX hno)ᶜ \ R) : Set Y)ᶜ := by
      ext ⟨y, hyY⟩
      simp only [mem_preimage, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
      have hyK : y ∈ (canonicalCore hX hno)ᶜ := hYK hyY
      tauto
    rw [hEq]
    exact (hRclosed_in.preimage continuous_subtypeVal).isClosed_compl
  · exact totallyDisconnected_mono hRdisp fun y ⟨hyY, hyRY⟩ ↦
      ⟨hYK hyY, fun hyR ↦ hyRY ⟨hyR, hyY⟩⟩

/-- After deleting at most one point outside `canonicalCore`, `canonicalCore` disperses `X`. -/
theorem exists_atMostOne_puncture_canonicalCore_dispersion :
    ∃ F : Set X, F.Subsingleton ∧ F ⊆ (canonicalCore hX hno)ᶜ ∧
      IsTotallyDisconnected (canonicalCore hX hno ∪ F)ᶜ := by
  obtain ⟨F₀, hF₀sub, hF₀td⟩ :=
    small_iff_subsingleton_dispersion.mp (small_compl_canonicalCore hX hno)
  refine ⟨F₀ ∩ (canonicalCore hX hno)ᶜ, hF₀sub.anti inter_subset_left, inter_subset_right, ?_⟩
  convert hF₀td using 1
  ext x
  simp only [mem_compl_iff, mem_union, Set.mem_sdiff, mem_inter_iff]
  tauto

/-- `canonicalCore` is uncountable. -/
theorem not_countable_canonicalCore : ¬(canonicalCore hX hno).Countable := by
  intro hKc
  obtain ⟨F, hFsub, _, hFtd⟩ := exists_atMostOne_puncture_canonicalCore_dispersion hX hno
  apply hno Set.univ hX
  refine ⟨canonicalCore hX hno ∪ F, subset_univ _, ?_, hKc.union hFsub.countable, ?_⟩
  · exact ((isClosed_canonicalCore hX hno).union hFsub.finite.isClosed).preimage
      continuous_subtypeVal
  · rwa [← compl_eq_univ_sdiff]

/-- **No countable closed separator separates any two points of `canonicalCore`.** -/
theorem not_separated_canonicalCore_of_countable_closedSeparator
    {S U V : Set X} (hSc : IsClosed S) (hScount : S.Countable)
    (hUo : IsOpen U) (hVo : IsOpen V) (hUV : Disjoint U V) (hcov : U ∪ V = Sᶜ)
    {x y : X} (hxK : x ∈ canonicalCore hX hno) (hyK : y ∈ canonicalCore hX hno)
    (hxU : x ∈ U) (hyV : y ∈ V) : False := by
  let S' : ClosedCountable X := ⟨S, hSc, hScount⟩
  have hxS : x ∉ S := by
    have : x ∈ Sᶜ := hcov ▸ Or.inl hxU
    exact this
  have hyS : y ∉ S := by
    have : y ∈ Sᶜ := hcov ▸ Or.inr hyV
    exact this
  have hxQ : x ∈ survivingComponent hX hno S' :=
    canonicalCore_diff_subset_survivingComponent hX hno S' ⟨hxK, hxS⟩
  have hyQ : y ∈ survivingComponent hX hno S' :=
    canonicalCore_diff_subset_survivingComponent hX hno S' ⟨hyK, hyS⟩
  have hQsub : survivingComponent hX hno S' ⊆ U ∪ V :=
    (survivingComponent_subset hX hno S').trans hcov.symm.subset
  rcases (survivingComponent_isPreconnected hX hno S').subset_or_subset hUo hVo hUV hQsub with
      hQU | hQV
  · exact Set.disjoint_left.mp hUV (hQU hyQ) hyV
  · exact Set.disjoint_left.mp hUV hxU (hQV hxQ)

/-- **Quasicomponent Collapse of `canonicalCore`:**
for every countable `D ⊆ X` and every clopen `P ⊆ Dᶜ`, the uncountable set
`canonicalCore \ D` lies entirely on one side of the clopen partition `(P, Pᶜ)`. -/
theorem canonicalCore_diff_subset_same_clopen
    {D : Set X} (hDc : D.Countable) {P : Set (Dᶜ : Set X)} (hP : IsClopen P) :
    (canonicalCore hX hno \ D ⊆ Subtype.val '' P) ∨
      (canonicalCore hX hno \ D ⊆ Subtype.val '' Pᶜ) := by
  let : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  let : Nontrivial X := nontrivial_univ_iff.mp hX.nontrivial
  let A : Set X := Subtype.val '' P
  let B : Set X := Subtype.val '' Pᶜ
  have hAB : A ∪ B = Dᶜ := by
    rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
  have hcl_univ : closure A ∪ closure B = Set.univ := by
    rw [← closure_union, hAB, (dense_compl_of_countable hDc).closure_eq]
  have hA_disj : Disjoint A (closure B) := by
    rw [disjoint_left]
    rintro _ ⟨a, haP, rfl⟩ haCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hP.isOpen
    have haW : a.val ∈ W := by
      change a ∈ Subtype.val ⁻¹' W
      rwa [hWP]
    obtain ⟨z, hzW, ⟨b, hbP, rfl⟩⟩ := mem_closure_iff.mp haCl W hWo haW
    have hbP' : b ∈ P := by
      rw [← hWP]
      exact hzW
    exact hbP hbP'
  have hB_disj : Disjoint B (closure A) := by
    rw [disjoint_left]
    rintro _ ⟨b, hbP, rfl⟩ hbCl
    obtain ⟨W, hWo, hWP⟩ := isOpen_induced_iff.mp hP.compl.isOpen
    have hbW : b.val ∈ W := by
      change b ∈ Subtype.val ⁻¹' W
      rwa [hWP]
    obtain ⟨z, hzW, ⟨a, haP, rfl⟩⟩ := mem_closure_iff.mp hbCl W hWo hbW
    have haP' : a ∈ Pᶜ := by
      rw [← hWP]
      exact hzW
    exact haP' haP
  let S : Set X := closure A ∩ closure B
  have hSc : IsClosed S := isClosed_closure.inter isClosed_closure
  have hSsubD : S ⊆ D := by
    intro z ⟨hzA, hzB⟩
    by_contra hzD
    have hzAB : z ∈ A ∪ B := hAB.symm ▸ hzD
    rcases hzAB with hzA' | hzB'
    · exact Set.disjoint_left.mp hA_disj hzA' hzB
    · exact Set.disjoint_left.mp hB_disj hzB' hzA
  have hScount : S.Countable := hDc.mono hSsubD
  let U : Set X := (closure B)ᶜ
  let V : Set X := (closure A)ᶜ
  have hUo : IsOpen U := isClosed_closure.isOpen_compl
  have hVo : IsOpen V := isClosed_closure.isOpen_compl
  have hUV : Disjoint U V := by
    rw [disjoint_left]
    intro z hzU hzV
    have : z ∈ closure A ∪ closure B := hcl_univ ▸ mem_univ z
    exact this.elim hzV hzU
  have hcov : U ∪ V = Sᶜ := by
    ext z
    simp [U, V, S, or_comm]
  have hAU : A ⊆ U := fun z hz ↦ Set.disjoint_left.mp hA_disj hz
  have hBV : B ⊆ V := fun z hz ↦ Set.disjoint_left.mp hB_disj hz
  by_contra hboth
  rw [not_or] at hboth
  obtain ⟨x, ⟨hxK, hxD⟩, hxA⟩ := Set.not_subset.mp hboth.1
  obtain ⟨y, ⟨hyK, hyD⟩, hyB⟩ := Set.not_subset.mp hboth.2
  have hxDc : x ∈ Dᶜ := hxD
  have hyDc : y ∈ Dᶜ := hyD
  have hxB : x ∈ B := (hAB.symm ▸ hxDc).resolve_left hxA
  have hyA : y ∈ A := (hAB.symm ▸ hyDc).resolve_right hyB
  exact not_separated_canonicalCore_of_countable_closedSeparator hX hno hSc hScount hUo hVo hUV
    hcov hyK hxK (hAU hyA) (hBV hxB)

/-- Every closed separator separating two points of `canonicalCore` meets every
surviving component `Q_T` (for closed countable `T` avoiding the two points) uncountably. -/
theorem not_countable_inter_survivingComponent_of_closedSeparator_canonicalCore
    {S U V : Set X} (hSc : IsClosed S) (hUo : IsOpen U) (hVo : IsOpen V)
    (hUV : Disjoint U V) (hcov : U ∪ V = Sᶜ)
    {x y : X} (hxK : x ∈ canonicalCore hX hno) (hyK : y ∈ canonicalCore hX hno)
    (hxU : x ∈ U) (hyV : y ∈ V)
    (T : ClosedCountable X) (hxT : x ∉ T.val) (hyT : y ∉ T.val) :
    ¬(survivingComponent hX hno T ∩ S).Countable := by
  intro hcount
  let T'set : Set X := T.val ∪ (closure (survivingComponent hX hno T) ∩ S)
  have hT'closed : IsClosed T'set := T.property.1.union (isClosed_closure.inter hSc)
  have hT'sub : closure (survivingComponent hX hno T) ∩ S ⊆
      T.val ∪ (survivingComponent hX hno T ∩ S) := by
    intro z ⟨hzcl, hzS⟩
    by_cases hzT : z ∈ T.val
    · exact Or.inl hzT
    · exact Or.inr ⟨(closure_survivingComponent_diff hX hno T) ▸ ⟨hzcl, hzT⟩, hzS⟩
  have hT'count : T'set.Countable :=
    T.property.2.union ((T.property.2.union hcount).mono hT'sub)
  let T' : ClosedCountable X := ⟨T'set, hT'closed, hT'count⟩
  have hxS : x ∉ S := fun h ↦ by
    have : x ∈ Sᶜ := hcov ▸ Or.inl hxU
    exact this h
  have hyS : y ∉ S := fun h ↦ by
    have : y ∈ Sᶜ := hcov ▸ Or.inr hyV
    exact this h
  have hxT' : x ∉ T'.val := by
    rintro (h | ⟨_, h⟩)
    · exact hxT h
    · exact hxS h
  have hyT' : y ∉ T'.val := by
    rintro (h | ⟨_, h⟩)
    · exact hyT h
    · exact hyS h
  have hQ'subQ : survivingComponent hX hno T' ⊆ survivingComponent hX hno T :=
    survivingComponent_anti hX hno subset_union_left
  have hQ'disjS : survivingComponent hX hno T' ⊆ Sᶜ := fun z hz hzS ↦
    survivingComponent_subset hX hno T' hz (Or.inr ⟨subset_closure (hQ'subQ hz), hzS⟩)
  have hxQ' : x ∈ survivingComponent hX hno T' :=
    canonicalCore_diff_subset_survivingComponent hX hno T' ⟨hxK, hxT'⟩
  have hyQ' : y ∈ survivingComponent hX hno T' :=
    canonicalCore_diff_subset_survivingComponent hX hno T' ⟨hyK, hyT'⟩
  have hQ'cov : survivingComponent hX hno T' ⊆ U ∪ V := hQ'disjS.trans hcov.symm.subset
  rcases (survivingComponent_isPreconnected hX hno T').subset_or_subset hUo hVo hUV hQ'cov with
      hQU | hQV
  · exact Set.disjoint_left.mp hUV (hQU hyQ') hyV
  · exact Set.disjoint_left.mp hUV hxU (hQV hxQ')

end SurvivingComponentAPI

/-- **Main Corollary 1 (Totally-Separated Complement ⇒ Closed Countable Core):**
every nontrivial Polish biconnected space without a dispersion point that admits
a countable subset with totally separated complement contains a good Polish
subspace with a closed countable dispersion set. -/
theorem exists_good_closedCountableCore_of_exists_countable_totallySeparated_compl
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X] (hnd : ¬HasDispersionPoint X)
    {D : Set X} (hDc : D.Countable) (hTs : TotallySeparatedSpace (Dᶜ : Set X)) :
    ∃ C : Set X, Good C ∧ HasClosedCountableCore C := by
  have hX : Good (Set.univ : Set X) := by
    refine ⟨IsGδ.univ, isPreconnected_univ, ?_⟩
    rintro ⟨F, hF, ht⟩
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hnd hF (by simpa only [← compl_eq_univ_sdiff] using ht)
  by_contra hno
  push Not at hno
  have hKunc : ¬(canonicalCore hX hno \ D).Countable := fun hc ↦
    not_countable_canonicalCore hX hno ((hc.union hDc).mono fun x hx ↦ by
      by_cases hxD : x ∈ D
      · exact Or.inr hxD
      · exact Or.inl ⟨hx, hxD⟩)
  have hKnontriv : (canonicalCore hX hno \ D).Nontrivial := by
    by_contra hs
    exact hKunc (Set.not_nontrivial_iff.mp hs).countable
  obtain ⟨x, hx, y, hy, hxy⟩ := hKnontriv
  have hne : (⟨x, hx.2⟩ : (Dᶜ : Set X)) ≠ ⟨y, hy.2⟩ := fun h ↦ hxy (congrArg Subtype.val h)
  obtain ⟨P, hPclopen, hxP, hyP⟩ := totallySeparatedSpace_iff_exists_isClopen.mp hTs hne
  rcases canonicalCore_diff_subset_same_clopen hX hno hDc hPclopen with hleft | hright
  · obtain ⟨w, hwP, hwEq⟩ := hleft hy
    have hw : w = ⟨y, hy.2⟩ := Subtype.ext hwEq
    exact hyP (hw ▸ hwP)
  · obtain ⟨w, hwP, hwEq⟩ := hright hx
    have hw : w = ⟨x, hx.2⟩ := Subtype.ext hwEq
    exact hwP (hw ▸ hxP)

/-- **Main Corollary 2 (Rim-Countable / Rational Polish Biconnected ⇒ Closed Countable Core):**
every nontrivial rim-countable (rational) Polish biconnected space without a
dispersion point contains a good Polish subspace with a closed countable
dispersion set. -/
theorem exists_good_closedCountableCore_of_rimCountable
    [PolishSpace X] [BiconnectedSpace X] [Nontrivial X] (hnd : ¬HasDispersionPoint X)
    (hrim : IsRimCountable X) :
    ∃ C : Set X, Good C ∧ HasClosedCountableCore C := by
  classical
  obtain ⟨ℬ₀, hℬ₀basis, hℬ₀fr⟩ := hrim
  obtain ⟨ℬ₁, hℬ₁c, _, hℬ₁basis⟩ := TopologicalSpace.exists_countable_basis X
  have hcover : ∀ V : ℬ₁, ∃ J : Set (Set X), J.Countable ∧ J ⊆ ℬ₀ ∧
      (∀ U ∈ J, U ⊆ V.val) ∧ ⋃ U ∈ J, U = V.val := by
    intro V
    let I := {U : Set X // U ∈ ℬ₀ ∧ U ⊆ V.val}
    obtain ⟨K, hKc, hKeq⟩ := isOpen_iUnion_countable (fun U : I ↦ U.val)
      (fun U ↦ hℬ₀basis.isOpen U.property.1)
    refine ⟨Subtype.val '' K, hKc.image Subtype.val, ?_, ?_, ?_⟩
    · rintro _ ⟨U, _, rfl⟩; exact U.property.1
    · rintro _ ⟨U, _, rfl⟩; exact U.property.2
    · apply Subset.antisymm
      · rintro x hx
        obtain ⟨U, ⟨W, _, rfl⟩, hxW⟩ := mem_iUnion₂.mp hx
        exact W.property.2 hxW
      · intro x hxV
        obtain ⟨U, hUℬ₀, hxU, hUV⟩ :=
          hℬ₀basis.exists_subset_of_mem_open hxV (hℬ₁basis.isOpen V.property)
        have hxUnion : x ∈ ⋃ W : I, W.val := mem_iUnion.mpr ⟨⟨U, hUℬ₀, hUV⟩, hxU⟩
        rw [← hKeq] at hxUnion
        obtain ⟨W, hWK, hxW⟩ := mem_iUnion₂.mp hxUnion
        exact mem_iUnion₂.mpr ⟨W.val, ⟨W, hWK, rfl⟩, hxW⟩
  choose J hJc hJsub hJsubV hJeq using hcover
  let ℬ : Set (Set X) := ⋃ V : ℬ₁, J V
  have : Countable ℬ₁ := hℬ₁c.to_subtype
  have hℬc : ℬ.Countable := countable_iUnion hJc
  have hℬsub : ℬ ⊆ ℬ₀ := iUnion_subset hJsub
  have hℬfr : ∀ U ∈ ℬ, (frontier U).Countable := fun U hU ↦ hℬ₀fr U (hℬsub hU)
  let D : Set X := ⋃ U ∈ ℬ, frontier U
  have hDc : D.Countable := hℬc.biUnion hℬfr
  have hTs : TotallySeparatedSpace (Dᶜ : Set X) := by
    rw [totallySeparatedSpace_iff_exists_isClopen]
    intro x y hxy
    have hne : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
    obtain ⟨V, hVℬ₁, hxV, hyV⟩ := hℬ₁basis.exists_subset_of_mem_open
      (show x.val ∈ ({y.val}ᶜ : Set X) from hne) isClosed_singleton.isOpen_compl
    have hxU' : x.val ∈ ⋃ U ∈ J ⟨V, hVℬ₁⟩, U := (hJeq ⟨V, hVℬ₁⟩).symm ▸ hxV
    obtain ⟨U, hUJ, hxU⟩ := mem_iUnion₂.mp hxU'
    have hUℬ : U ∈ ℬ := mem_iUnion.mpr ⟨⟨V, hVℬ₁⟩, hUJ⟩
    have hUo : IsOpen U := hℬ₀basis.isOpen (hℬsub hUℬ)
    have hyU : U ⊆ ({y.val}ᶜ : Set X) := (hJsubV ⟨V, hVℬ₁⟩ U hUJ).trans hyV
    let P : Set (Dᶜ : Set X) := Subtype.val ⁻¹' U
    have hPo : IsOpen P := hUo.preimage continuous_subtypeVal
    have hPc : IsClosed P := by
      have hEq : P = Subtype.val ⁻¹' closure U := by
        ext ⟨z, hzD⟩
        simp only [P, mem_preimage]
        constructor
        · exact fun hzU ↦ subset_closure hzU
        · intro hzcl
          by_contra hzU
          apply hzD
          refine mem_iUnion₂.mpr ⟨U, hUℬ, ?_⟩
          rw [hUo.frontier_eq]
          exact ⟨hzcl, hzU⟩
      rw [hEq]
      exact isClosed_closure.preimage continuous_subtypeVal
    refine ⟨P, ⟨hPc, hPo⟩, hxU, fun hyP ↦ hyU hyP rfl⟩
  exact exists_good_closedCountableCore_of_exists_countable_totallySeparated_compl hnd hDc hTs

/-- **Branch B Localization:** in the free-ultrafilter branch (`¬TwoCores`, `NormalForm Y D U`),
every countable dispersion set `S` of any good subspace `W ⊆ Y` has `U`-large trace on `D`
(and therefore `S ∩ D` disperses the entire ambient space `Y`). -/
theorem dispersion_trace_mem_of_normalForm [PolishSpace X] [BiconnectedSpace X]
    (hnotTwo : ¬TwoCores (X := X)) {Y D : Set X} {U : Ultrafilter D}
    (hN : NormalForm Y D U) {W S : Set X} (hWY : W ⊆ Y) (hW : Good W)
    (hSc : S.Countable) (hStd : IsTotallyDisconnected (W \ S)) :
    (Subtype.val ⁻¹' S : Set D) ∈ U := by
  classical
  by_contra hnot
  let A : Set D := Subtype.val ⁻¹' S
  have hSD_eq : Subtype.val '' A = S ∩ D := by
    ext x
    simp only [A, mem_image, mem_preimage, mem_inter_iff]
    constructor
    · rintro ⟨d, hdS, rfl⟩; exact ⟨hdS, d.property⟩
    · rintro ⟨hxS, hxD⟩; exact ⟨⟨x, hxD⟩, hxS, rfl⟩
  let W' : Set X := W \ (S ∩ D)
  by_cases hW'small : Conj5Restoration.Small W'
  · obtain ⟨F₀, hF₀sub, hF₀td⟩ := small_iff_subsingleton_dispersion.mp hW'small
    let W₁ : Set X := W \ F₀
    have hW₁ : Good W₁ := hW.diff_finite hF₀sub.finite
    let E₀ : Set X := W₁ ∩ (S ∩ D)
    let E₁ : Set X := W₁ ∩ (D \ S)
    apply hnotTwo
    refine ⟨W₁, hW₁, E₀, E₁, (hSc.mono inter_subset_left).mono inter_subset_right,
      (hN.1.mono sdiff_subset).mono inter_subset_right, inter_subset_left, inter_subset_left,
      ?_, ?_, ?_⟩
    · rw [disjoint_left]
      rintro x ⟨_, hxS, _⟩ ⟨_, _, hxnotS⟩
      exact hxnotS hxS
    · refine totallyDisconnected_mono hF₀td ?_
      rintro x ⟨⟨hxW, hxF₀⟩, hxE₀⟩
      refine ⟨⟨hxW, fun hxSD ↦ hxE₀ ⟨⟨hxW, hxF₀⟩, hxSD⟩⟩, hxF₀⟩
    · have hAtd : IsTotallyDisconnected (restore Y D A) := (hN.2.2.2.2 A).mpr hnot
      refine totallyDisconnected_mono hAtd ?_
      rintro x ⟨⟨hxW, hxF₀⟩, hxE₁⟩
      by_cases hxD : x ∈ D
      · by_cases hxS : x ∈ S
        · exact Or.inr ⟨⟨x, hxD⟩, hxS, rfl⟩
        · exact (hxE₁ ⟨⟨hxW, hxF₀⟩, hxD, hxS⟩).elim
      · exact Or.inl ⟨hWY hxW, hxD⟩
  · have hW'g : IsGδ W' := hW.1.inter (hSc.mono inter_subset_left).isGδ_compl
    obtain ⟨W'', hW''sub, hW''good⟩ := exists_good_component hW'g hW'small
    let E₀ : Set X := W'' ∩ S
    let E₁ : Set X := W'' ∩ D
    apply hnotTwo
    refine ⟨W'', hW''good, E₀, E₁, hSc.mono inter_subset_right, hN.1.mono inter_subset_right,
      inter_subset_left, inter_subset_left, ?_, ?_, ?_⟩
    · rw [disjoint_left]
      rintro x ⟨hxW'', hxS⟩ ⟨_, hxD⟩
      exact (hW''sub hxW'').2 ⟨hxS, hxD⟩
    · refine totallyDisconnected_mono hStd ?_
      rintro x ⟨hxW'', hxE₀⟩
      exact ⟨(hW''sub hxW'').1, fun hxS ↦ hxE₀ ⟨hxW'', hxS⟩⟩
    · have hEmpty : (∅ : Set D) ∉ U := by
        intro hmem
        exact infinite_of_mem_free hN.2.2.1 hmem finite_empty
      have hYDtd : IsTotallyDisconnected (Y \ D) := by
        have h := (hN.2.2.2.2 ∅).mpr hEmpty
        refine totallyDisconnected_mono h ?_
        exact fun x hx ↦ Or.inl hx
      refine totallyDisconnected_mono hYDtd ?_
      rintro x ⟨hxW'', hxE₁⟩
      exact ⟨hWY (hW''sub hxW'').1, fun hxD ↦ hxE₁ ⟨hxW'', hxD⟩⟩

/-- Combining `exists_good_closedCountableCore_of_exists_countable_totallySeparated_compl`
with Branch B localization: if `¬TwoCores` and `NormalForm Y D U` on a good Polish subspace `Y`,
and `Y` admits *any* countable set `D' ⊆ Y` whose complement `Y \ D'` is totally separated,
then there is a good Polish subspace `W ⊆ Y` with a closed countable dispersion set `S ⊆ W`
whose trace `S ∩ D` belongs to `U` (hence disperses all of `Y`). -/
theorem exists_closed_countable_core_mem_ultrafilter_of_totallySeparated_compl
    [PolishSpace X] [BiconnectedSpace X]
    (hnotTwo : ¬TwoCores (X := X)) {Y D : Set X} {U : Ultrafilter D}
    (hY : Good Y) (hN : NormalForm Y D U)
    {D' : Set X} (hD'c : D'.Countable) (hTs : TotallySeparatedSpace (Y \ D' : Set X)) :
    ∃ W S : Set X, W ⊆ Y ∧ Good W ∧ S ⊆ W ∧
      IsClosed (Subtype.val ⁻¹' S : Set W) ∧ S.Countable ∧
      IsTotallyDisconnected (W \ S) ∧ (Subtype.val ⁻¹' S : Set D) ∈ U := by
  let : PolishSpace Y := hY.1.polishSpace
  let : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected hY.2.1
  let : Nontrivial Y := hY.nontrivial.coe_sort
  let D'' : Set Y := Subtype.val ⁻¹' D'
  have hD''c : D''.Countable := hD'c.preimage Subtype.val_injective
  have hTs' : TotallySeparatedSpace (D''ᶜ : Set Y) := by
    let e : (D''ᶜ : Set Y) ≃ₜ (Y \ D' : Set X) :=
      { toFun := fun z ↦ ⟨z.val.val, z.val.property, z.property⟩
        invFun := fun z ↦ ⟨⟨z.val, z.property.1⟩, z.property.2⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    rw [totallySeparatedSpace_iff_exists_isClopen] at hTs ⊢
    intro a b hab
    obtain ⟨P, hP, ha, hb⟩ := hTs (fun h ↦ hab (e.injective h))
    exact ⟨e ⁻¹' P, hP.preimage e.continuous, ha, hb⟩
  obtain ⟨W₀, hW₀good, S₀, hS₀W₀, hS₀cl, hS₀c, hS₀td⟩ :=
    exists_good_closedCountableCore_of_exists_countable_totallySeparated_compl
      hY.not_hasDispersionPoint hD''c hTs'
  let W : Set X := Subtype.val '' W₀
  let S : Set X := Subtype.val '' S₀
  have hWY : W ⊆ Y := by rintro _ ⟨y, _, rfl⟩; exact y.property
  have hWg : IsGδ W := by
    obtain ⟨Useq, hUopen, hW₀eq⟩ := isGδ_iff_eq_iInter_nat.mp hW₀good.1
    choose O hOo hOU using fun n ↦ isOpen_induced_iff.mp (hUopen n)
    have hWeq : W = Y ∩ ⋂ n : ℕ, O n := by
      ext x
      simp only [W, mem_image, mem_inter_iff, mem_iInter]
      constructor
      · rintro ⟨y, hyW₀, rfl⟩
        refine ⟨y.property, fun n ↦ ?_⟩
        have hyn : y ∈ Useq n := by rw [hW₀eq] at hyW₀; exact mem_iInter.mp hyW₀ n
        change y ∈ Subtype.val ⁻¹' O n
        rwa [hOU n]
      · rintro ⟨hxY, hxO⟩
        refine ⟨⟨x, hxY⟩, ?_, rfl⟩
        rw [hW₀eq]
        refine mem_iInter.mpr fun n ↦ ?_
        rw [← hOU n]
        exact hxO n
    rw [hWeq]
    exact hY.1.inter (.iInter fun n ↦ (hOo n).isGδ)
  have hWgood : Good W := by
    refine ⟨hWg, hW₀good.2.1.image Subtype.val continuous_subtypeVal.continuousOn, ?_⟩
    rintro ⟨F, hF, hFtd⟩
    apply hW₀good.2.2
    refine ⟨Subtype.val ⁻¹' F, hF.preimage Subtype.val_injective.injOn, ?_⟩
    apply IsEmbedding.subtypeVal.isTotallyDisconnected_image.mp
    refine totallyDisconnected_mono hFtd ?_
    rintro _ ⟨y, ⟨hyW₀, hyF⟩, rfl⟩
    exact ⟨⟨y, hyW₀, rfl⟩, hyF⟩
  have hSW : S ⊆ W := image_mono hS₀W₀
  have hScl : IsClosed (Subtype.val ⁻¹' S : Set W) := by
    obtain ⟨F, hFc, hFS₀⟩ := isClosed_induced_iff.mp hS₀cl
    obtain ⟨K, hKc, hKF⟩ := isClosed_induced_iff.mp hFc
    have hEq : (Subtype.val ⁻¹' S : Set W) = Subtype.val ⁻¹' K := by
      ext ⟨x, ⟨y, hyW₀, hyEq⟩⟩
      simp only [S, mem_preimage, mem_image]
      constructor
      · rintro ⟨z, hzS₀, hzEq⟩
        have hzy : z = y := Subtype.val_injective (hzEq.trans hyEq.symm)
        subst hzy
        have h1 : (⟨z, hyW₀⟩ : W₀) ∈ Subtype.val ⁻¹' F := hFS₀.symm ▸ hzS₀
        have h2 : z ∈ Subtype.val ⁻¹' K := hKF.symm ▸ h1
        exact hyEq ▸ h2
      · intro hxK
        have hyK : y ∈ Subtype.val ⁻¹' K := by
          change y.val ∈ K
          rwa [hyEq]
        have hyF : y ∈ F := hKF ▸ hyK
        have hyS₀ : (⟨y, hyW₀⟩ : W₀) ∈ Subtype.val ⁻¹' S₀ := hFS₀ ▸ hyF
        exact ⟨y, hyS₀, hyEq⟩
    rw [hEq]
    exact hKc.preimage continuous_subtypeVal
  have hSc : S.Countable := hS₀c.image Subtype.val
  have hStd : IsTotallyDisconnected (W \ S) := by
    have hEq : W \ S = Subtype.val '' (W₀ \ S₀) := (image_sdiff Subtype.val_injective W₀ S₀).symm
    rw [hEq]
    exact IsEmbedding.subtypeVal.isTotallyDisconnected_image.mpr hS₀td
  exact ⟨W, S, hWY, hWgood, hSW, hScl, hSc, hStd,
    dispersion_trace_mem_of_normalForm hnotTwo hN hWY hWgood hSc hStd⟩

end TopologyByExample.Conj5ClosedCoreObstruction
