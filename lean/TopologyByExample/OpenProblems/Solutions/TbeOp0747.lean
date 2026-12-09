/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.Data.Set.Card
import Mathlib.Order.Filter.Ultrafilter.Basic
import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-0747: H-closed spaces with countable closed pseudocharacter have cardinality at most `𝔠`

Every Hausdorff H-closed space `X` in which each point is a countable intersection of closures of
open neighborhoods has cardinality at most `𝔠`.

This formalizes the ZFC proof of Dow–Porter (1982) and Carlson–Porter (2012, Theorem 3.4,
Proposition 2.12, Theorem 4.4, Corollary 4.6) via an ultrafilter-based `hat` operator and Hodel's
`ω₁`-closing-off argument (analogous to Arhangel'skiĭ's theorem).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0747

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal Ordinal
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

section CardinalHelpers

private theorem mk_iUnion_le_mul {ι α : Type} (f : ι → Set α) {κ : Cardinal.{0}}
    (hc : ∀ i, #(f i) ≤ κ) : #(⋃ i, f i) ≤ #ι * κ := by
  let g : (Σ i : ι, f i) → ⋃ i, f i :=
    fun p => ⟨p.2.val, mem_iUnion.2 ⟨p.1, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.1 ha with ⟨i, hi⟩
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ι, f i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι => #(f i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι => κ) := Cardinal.sum_le_sum _ _ hc
    _ = #ι * κ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]

private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [Cardinal.mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    have : Countable (Finset α) := inferInstance
    exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le

private theorem mk_omegaOne_le_continuum : #OmegaOne ≤ (𝔠 : Cardinal.{0}) := by
  have hmk : #OmegaOne = Cardinal.aleph 1 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [hmk]
  exact Cardinal.aleph_one_le_continuum

end CardinalHelpers

section HatOperator

variable {X : Type} [TopologicalSpace X]

private theorem dense_inter_of_isOpen {D₁ D₂ : Set X} (h1o : IsOpen D₁) (h1d : Dense D₁)
    (h2d : Dense D₂) : Dense (D₁ ∩ D₂) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨y, hyU, hy1⟩ := h1d.inter_open_nonempty U hUo hUne
  obtain ⟨z, ⟨hzU, hz1⟩, hz2⟩ := h2d.inter_open_nonempty (U ∩ D₁) (hUo.inter h1o) ⟨y, hyU, hy1⟩
  exact ⟨z, hzU, hz1, hz2⟩

private noncomputable def denseOpenBasis (X : Type) [TopologicalSpace X] : FilterBasis X where
  sets := {D : Set X | IsOpen D ∧ Dense D}
  nonempty := ⟨univ, isOpen_univ, dense_univ⟩
  inter_sets := by
    rintro D₁ D₂ ⟨h1o, h1d⟩ ⟨h2o, h2d⟩
    exact ⟨D₁ ∩ D₂, ⟨h1o.inter h2o, dense_inter_of_isOpen h1o h1d h2d⟩, Subset.rfl⟩

private instance neBot_nhds_inf_denseOpen (x : X) :
    (𝓝 x ⊓ (denseOpenBasis X).filter).NeBot := by
  rw [Filter.neBot_iff]
  intro hbot
  have hmem : (∅ : Set X) ∈ 𝓝 x ⊓ (denseOpenBasis X).filter := by
    rw [hbot]
    exact trivial
  rcases Filter.mem_inf_iff.1 hmem with ⟨S, hS, T, hT, hST⟩
  rcases mem_nhds_iff.1 hS with ⟨U, hUS, hUo, hxU⟩
  rcases (denseOpenBasis X).mem_filter_iff.1 hT with ⟨D, ⟨_, hDd⟩, hDT⟩
  obtain ⟨y, hyU, hyD⟩ := hDd.inter_open_nonempty U hUo ⟨x, hxU⟩
  have hyEmpty : y ∈ (∅ : Set X) := hST ▸ ⟨hUS hyU, hDT hyD⟩
  exact hyEmpty

private noncomputable def denseUltrafilter (x : X) : Ultrafilter X :=
  Ultrafilter.of (𝓝 x ⊓ (denseOpenBasis X).filter)

private theorem denseUltrafilter_le_nhds (x : X) :
    (denseUltrafilter x : Filter X) ≤ 𝓝 x :=
  (Ultrafilter.of_le _).trans inf_le_left

private theorem mem_denseUltrafilter_of_open_dense (x : X) {D : Set X}
    (hDo : IsOpen D) (hDd : Dense D) : D ∈ denseUltrafilter x := by
  have hD : D ∈ (denseOpenBasis X).filter :=
    (denseOpenBasis X).mem_filter_iff.2 ⟨D, ⟨hDo, hDd⟩, Subset.rfl⟩
  exact ((Ultrafilter.of_le _).trans inf_le_right) hD

private def hat (U : Set X) : Set X :=
  {y : X | closure U ∈ denseUltrafilter y}

private def hatCl (A : Set X) : Set X :=
  {x : X | ∀ U : Set X, IsOpen U → x ∈ U → (hat U ∩ A).Nonempty}

private theorem subset_hat_of_isOpen {U : Set X} (hU : IsOpen U) : U ⊆ hat U := by
  intro y hy
  have hUmem : U ∈ (denseUltrafilter y : Filter X) :=
    denseUltrafilter_le_nhds y (hU.mem_nhds hy)
  exact Filter.mem_of_superset hUmem subset_closure

private theorem hat_subset_closure (U : Set X) : hat U ⊆ closure U := by
  intro y hy
  by_contra hnot
  have hcompl : (closure U)ᶜ ∈ (denseUltrafilter y : Filter X) :=
    denseUltrafilter_le_nhds y (isClosed_closure.isOpen_compl.mem_nhds hnot)
  have hempty : (∅ : Set X) ∈ (denseUltrafilter y : Filter X) := by
    simpa only [inter_compl_self] using Filter.inter_mem hy hcompl
  exact Filter.empty_notMem _ hempty

private theorem hat_mono_closure {U W : Set X} (h : closure U ⊆ closure W) :
    hat U ⊆ hat W :=
  fun _ hy => Filter.mem_of_superset hy h

private theorem closure_interior_closure_of_isOpen {U : Set X} (hU : IsOpen U) :
    closure (interior (closure U)) = closure U :=
  Subset.antisymm (closure_minimal interior_subset isClosed_closure)
    (closure_mono (interior_maximal subset_closure hU))

private theorem hat_interior_closure {U : Set X} (hU : IsOpen U) :
    hat (interior (closure U)) = hat U :=
  Subset.antisymm
    (hat_mono_closure (closure_interior_closure_of_isOpen hU).subset)
    (hat_mono_closure (closure_interior_closure_of_isOpen hU).symm.subset)

private theorem dense_compl_frontier_of_isOpen {U : Set X} (hU : IsOpen U) :
    Dense (frontier U)ᶜ := by
  rw [dense_iff_inter_open]
  intro G hGo ⟨z, hzG⟩
  by_cases hGU : (G ∩ U).Nonempty
  · obtain ⟨w, hwG, hwU⟩ := hGU
    refine ⟨w, hwG, ?_⟩
    rw [mem_compl_iff, frontier, hU.interior_eq]
    exact fun h => h.2 hwU
  · refine ⟨z, hzG, ?_⟩
    rw [mem_compl_iff, frontier]
    intro h
    exact hGU (mem_closure_iff_nhds.1 h.1 G (hGo.mem_nhds hzG))

private theorem hat_inter {U W : Set X} (hU : IsOpen U) (hW : IsOpen W) :
    hat (U ∩ W) = hat U ∩ hat W := by
  refine Subset.antisymm ?_ ?_
  · exact subset_inter (hat_mono_closure (closure_mono inter_subset_left))
      (hat_mono_closure (closure_mono inter_subset_right))
  · rintro y ⟨hyU, hyW⟩
    have hFU : (frontier U)ᶜ ∈ (denseUltrafilter y : Filter X) :=
      mem_denseUltrafilter_of_open_dense y isClosed_frontier.isOpen_compl
        (dense_compl_frontier_of_isOpen hU)
    have hFW : (frontier W)ᶜ ∈ (denseUltrafilter y : Filter X) :=
      mem_denseUltrafilter_of_open_dense y isClosed_frontier.isOpen_compl
        (dense_compl_frontier_of_isOpen hW)
    have hmem : ((closure U ∩ (frontier U)ᶜ) ∩ (closure W ∩ (frontier W)ᶜ)) ∈
        (denseUltrafilter y : Filter X) :=
      Filter.inter_mem (Filter.inter_mem hyU hFU) (Filter.inter_mem hyW hFW)
    refine Filter.mem_of_superset hmem ?_
    rintro z ⟨⟨hzclU, hzfrU⟩, ⟨hzclW, hzfrW⟩⟩
    have hzU : z ∈ U := by
      by_contra hnot
      exact hzfrU ⟨hzclU, by rwa [hU.interior_eq]⟩
    have hzW : z ∈ W := by
      by_contra hnot
      exact hzfrW ⟨hzclW, by rwa [hW.interior_eq]⟩
    exact subset_closure ⟨hzU, hzW⟩

private theorem disjoint_hat_of_disjoint {U W : Set X} (hU : IsOpen U) (hW : IsOpen W)
    (hUW : Disjoint U W) : Disjoint (hat U) (hat W) := by
  rw [Set.disjoint_iff_inter_eq_empty, ← hat_inter hU hW, hUW.inter_eq]
  exact subset_empty_iff.1 ((hat_subset_closure ∅).trans closure_empty.subset)

private theorem hat_cover_of_isHClosed (hH : IsHClosedSpace X) {𝒱 : Set (Set X)}
    (hopen : ∀ W ∈ 𝒱, IsOpen W) (hcov : ⋃₀ 𝒱 = univ) :
    ∃ F : Finset (Set X), (∀ W ∈ F, W ∈ 𝒱) ∧ (⋃ W ∈ F, hat W) = univ := by
  obtain ⟨F, hFsub, hFdense⟩ := hH.2 𝒱 hopen hcov
  have hcl : (⋃ W ∈ F, closure W) = univ := by
    have h := F.finite_toSet.closure_biUnion (f := fun W : Set X => W)
    simpa only [Finset.mem_coe, hFdense.closure_eq] using h.symm
  refine ⟨F, hFsub, eq_univ_of_forall fun y => ?_⟩
  by_contra hy
  have hnot : ∀ W ∈ F, closure W ∉ denseUltrafilter y := by
    intro W hWF hmem
    exact hy (mem_iUnion₂.2 ⟨W, hWF, hmem⟩)
  have hcompl : ∀ W ∈ F, (closure W)ᶜ ∈ (denseUltrafilter y : Filter X) :=
    fun W hWF => Ultrafilter.compl_mem_iff_notMem.2 (hnot W hWF)
  have hinter : (⋂ W ∈ F, (closure W)ᶜ) ∈ (denseUltrafilter y : Filter X) :=
    (Filter.biInter_finset_mem F).2 hcompl
  have hempty : (⋂ W ∈ F, (closure W)ᶜ) = ∅ := by
    rw [← compl_iUnion₂, hcl, compl_univ]
  rw [hempty] at hinter
  exact Filter.empty_notMem _ hinter

private theorem subset_hatCl (A : Set X) : A ⊆ hatCl A :=
  fun x hx _ hUo hxU => ⟨x, subset_hat_of_isOpen hUo hxU, hx⟩

private theorem hatCl_mono {A B : Set X} (h : A ⊆ B) : hatCl A ⊆ hatCl B :=
  fun _ hx _ hUo hxU => (hx _ hUo hxU).mono (inter_subset_inter_right _ h)

private theorem hatCl_hat_subset_closure {V : Set X} (hV : IsOpen V) :
    hatCl (hat V) ⊆ closure V := by
  intro y hy
  by_contra hnot
  obtain ⟨z, hzW, hzV⟩ := hy (closure V)ᶜ isClosed_closure.isOpen_compl hnot
  have hdisj : Disjoint (hat (closure V)ᶜ) (hat V) :=
    disjoint_hat_of_disjoint isClosed_closure.isOpen_compl hV
      (disjoint_compl_left.mono_right subset_closure)
  exact hdisj.le_bot ⟨hzW, hzV⟩

end HatOperator

section ThetaBase

variable {X : Type} [TopologicalSpace X]

private def thetaBase (U : X → ℕ → Set X) (x : X) (n : ℕ) : Set X :=
  ⋂ k ∈ Finset.range (n + 1), interior (closure (U x k))

private theorem isOpen_thetaBase (U : X → ℕ → Set X) (x : X) (n : ℕ) :
    IsOpen (thetaBase U x n) :=
  isOpen_biInter_finset fun _ _ => isOpen_interior

private theorem mem_thetaBase {U : X → ℕ → Set X} (hUo : ∀ x n, IsOpen (U x n))
    (hUm : ∀ x n, x ∈ U x n) (x : X) (n : ℕ) : x ∈ thetaBase U x n :=
  mem_iInter₂.2 fun k _ => interior_maximal subset_closure (hUo x k) (hUm x k)

private theorem antitone_thetaBase (U : X → ℕ → Set X) (x : X) :
    Antitone (thetaBase U x) := fun _ _ hmn =>
  biInter_subset_biInter_left (Finset.range_mono (Nat.add_le_add_right hmn 1))

private theorem iInter_closure_thetaBase {U : X → ℕ → Set X}
    (hUo : ∀ x n, IsOpen (U x n)) (hUm : ∀ x n, x ∈ U x n)
    (hUinter : ∀ x, (⋂ n, closure (U x n)) = {x}) (x : X) :
    (⋂ n, closure (thetaBase U x n)) = {x} := by
  refine Subset.antisymm ?_ ?_
  · calc
      (⋂ n, closure (thetaBase U x n)) ⊆ ⋂ n, closure (U x n) := by
        refine iInter_mono fun n => closure_minimal ?_ isClosed_closure
        exact (biInter_subset_of_mem (Finset.mem_range.2 (Nat.lt_succ_self n))).trans
          interior_subset
      _ = {x} := hUinter x
  · exact singleton_subset_iff.2 (mem_iInter.2 fun n =>
      subset_closure (mem_thetaBase hUo hUm x n))

private theorem exists_thetaBase_subset_interior_closure (hH : IsHClosedSpace X)
    {U : X → ℕ → Set X} (hUinter : ∀ x, (⋂ n, closure (U x n)) = {x})
    (x : X) {W : Set X} (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ n : ℕ, thetaBase U x n ⊆ interior (closure W) := by
  classical
  let 𝒱 : Set (Set X) := insert W (range fun k : ℕ => (closure (U x k))ᶜ)
  have h𝒱_open : ∀ O ∈ 𝒱, IsOpen O := by
    rintro O (rfl | ⟨k, rfl⟩)
    · exact hWo
    · exact isClosed_closure.isOpen_compl
  have h𝒱_cov : ⋃₀ 𝒱 = univ := by
    refine eq_univ_of_forall fun y => ?_
    by_cases hyx : y = x
    · exact ⟨W, mem_insert W _, hyx ▸ hxW⟩
    · have hnot : y ∉ ⋂ k, closure (U x k) := by
        rw [hUinter x]
        exact hyx
      rcases not_forall.1 (by simpa only [mem_iInter] using hnot) with ⟨k, hk⟩
      exact ⟨(closure (U x k))ᶜ, mem_insert_of_mem W ⟨k, rfl⟩, hk⟩
  obtain ⟨F, hFsub, hFdense⟩ := hH.2 𝒱 h𝒱_open h𝒱_cov
  have hFcl : (⋃ O ∈ F, closure O) = univ := by
    have h := F.finite_toSet.closure_biUnion (f := fun O : Set X => O)
    simpa only [Finset.mem_coe, hFdense.closure_eq] using h.symm
  let K : Finset ℕ := F.image fun O =>
    if h : ∃ k : ℕ, O = (closure (U x k))ᶜ then Classical.choose h else 0
  let n : ℕ := K.sup id
  refine ⟨n, interior_maximal ?_ (isOpen_thetaBase U x n)⟩
  intro y hyV
  have hyU : y ∈ ⋃ O ∈ F, closure O := hFcl.symm ▸ mem_univ y
  rcases mem_iUnion₂.1 hyU with ⟨O, hOF, hyO⟩
  rcases hFsub O hOF with rfl | ⟨k, rfl⟩
  · exact hyO
  · dsimp only at hOF hyO
    have hex : ∃ m : ℕ, (closure (U x k))ᶜ = (closure (U x m))ᶜ := ⟨k, rfl⟩
    let m : ℕ := Classical.choose hex
    have hm_eq : (closure (U x k))ᶜ = (closure (U x m))ᶜ := Classical.choose_spec hex
    have hmK : m ∈ K := by
      refine Finset.mem_image.2 ⟨(closure (U x k))ᶜ, hOF, ?_⟩
      exact dite_eq_left hex
    have hmn : m ≤ n := Finset.le_sup (f := id) hmK
    have hyInt : y ∈ interior (closure (U x m)) :=
      mem_iInter₂.1 hyV m (Finset.mem_range.2 (Nat.lt_succ_of_le hmn))
    rw [hm_eq, closure_compl] at hyO
    exact (hyO hyInt).elim

private theorem hatCl_tail_props (hH : IsHClosedSpace X) {U : X → ℕ → Set X}
    (hUinter : ∀ x, (⋂ n, closure (U x n)) = {x})
    (A : Set X) (x : X) (a : ℕ → A)
    (ha : ∀ n, (a n : X) ∈ hat (thetaBase U x n)) :
    (∀ n, x ∈ hatCl ((fun m => (a m : X)) '' Ici n)) ∧
    (∀ n, hatCl ((fun m => (a m : X)) '' Ici n) ⊆ closure (thetaBase U x n)) := by
  constructor
  · intro n W hWo hxW
    obtain ⟨N, hN⟩ := exists_thetaBase_subset_interior_closure hH hUinter x hWo hxW
    let m := max n N
    have hVmN : thetaBase U x m ⊆ thetaBase U x N := antitone_thetaBase U x (le_max_right n N)
    have hhat : hat (thetaBase U x m) ⊆ hat W := by
      rw [← hat_interior_closure hWo]
      exact hat_mono_closure (closure_mono (hVmN.trans hN))
    exact ⟨(a m : X), hhat (ha m), ⟨m, le_max_left n N, rfl⟩⟩
  · intro n
    have hsub : (fun m => (a m : X)) '' Ici n ⊆ hat (thetaBase U x n) := by
      rintro _ ⟨m, hmn, rfl⟩
      exact hat_mono_closure (closure_mono (antitone_thetaBase U x hmn)) (ha m)
    exact (hatCl_mono hsub).trans (hatCl_hat_subset_closure (isOpen_thetaBase U x n))

private theorem hatCl_countable_of_thetaBase (hH : IsHClosedSpace X) {U : X → ℕ → Set X}
    (hUo : ∀ x n, IsOpen (U x n)) (hUm : ∀ x n, x ∈ U x n)
    (hUinter : ∀ x, (⋂ n, closure (U x n)) = {x})
    (A : Set X) (x : X) (hx : x ∈ hatCl A) :
    ∃ C ⊆ A, C.Countable ∧ x ∈ hatCl C := by
  have hex : ∀ n : ℕ, ∃ y : A, (y : X) ∈ hat (thetaBase U x n) := fun n => by
    obtain ⟨y, hyV, hyA⟩ := hx (thetaBase U x n) (isOpen_thetaBase U x n)
      (mem_thetaBase hUo hUm x n)
    exact ⟨⟨y, hyA⟩, hyV⟩
  choose a ha using hex
  refine ⟨range fun m => (a m : X), ?_, countable_range _, ?_⟩
  · rintro _ ⟨m, rfl⟩
    exact (a m).property
  · exact hatCl_mono (image_subset_range _ _) ((hatCl_tail_props hH hUinter A x a ha).1 0)

private theorem mk_hatCl_le_continuum_of_thetaBase (hH : IsHClosedSpace X) {U : X → ℕ → Set X}
    (hUo : ∀ x n, IsOpen (U x n)) (hUm : ∀ x n, x ∈ U x n)
    (hUinter : ∀ x, (⋂ n, closure (U x n)) = {x})
    {A : Set X} (hA : #A ≤ 𝔠) : #(hatCl A) ≤ 𝔠 := by
  have hch : ∀ x : hatCl A, ∃ a : ℕ → A, ∀ n, (a n : X) ∈ hat (thetaBase U x.val n) := by
    intro x
    have hex : ∀ n : ℕ, ∃ y : A, (y : X) ∈ hat (thetaBase U x.val n) := fun n => by
      obtain ⟨y, hyV, hyA⟩ := x.property (thetaBase U x.val n) (isOpen_thetaBase U x.val n)
        (mem_thetaBase hUo hUm x.val n)
      exact ⟨⟨y, hyA⟩, hyV⟩
    exact Classical.axiomOfChoice hex
  choose a ha using hch
  have hinj : Injective a := by
    intro x y hxy
    apply Subtype.ext
    have hy_mem : y.val ∈ ⋂ n, closure (thetaBase U x.val n) := by
      refine mem_iInter.2 fun n => ?_
      have hy_in : y.val ∈ hatCl ((fun m => (a y m : X)) '' Ici n) :=
        (hatCl_tail_props hH hUinter A y.val (a y) (ha y)).1 n
      rw [← hxy] at hy_in
      exact (hatCl_tail_props hH hUinter A x.val (a x) (ha x)).2 n hy_in
    rw [iInter_closure_thetaBase hUo hUm hUinter x.val] at hy_mem
    exact hy_mem.symm
  calc
    #(hatCl A) ≤ #(ℕ → A) := Cardinal.mk_le_of_injective hinj
    _ = #A ^ #ℕ := by rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #A ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mk_nat]
    _ ≤ 𝔠 ^ (ℵ₀ : Cardinal.{0}) := Cardinal.power_le_power_right hA
    _ = (2 ^ (ℵ₀ : Cardinal.{0})) ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{0}) * ℵ₀) := by rw [← Cardinal.power_mul]
    _ = 2 ^ (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = 𝔠 := Cardinal.two_power_aleph0

end ThetaBase

/-- Verified resolution of TBE-OP-0747 (Dow–Porter 1982; Carlson–Porter 2012): every Hausdorff
H-closed space with countable closed pseudocharacter has cardinality at most `𝔠`. -/
public theorem proved : HClosedCountableClosedPseudocharacterCardLeContinuum := by
  classical
  intro X _ _ hH hψ
  choose U hU_prop hU_inter using hψ
  have hUo : ∀ x n, IsOpen (U x n) := fun x n => (hU_prop x n).1
  have hUm : ∀ x n, x ∈ U x n := fun x n => (hU_prop x n).2
  let V : X → ℕ → Set X := thetaBase U
  let pick : Finset (X × ℕ) → Set X := fun u =>
    if h : (⋃ p ∈ u, closure (V p.1 p.2)) ≠ Set.univ then
      {Classical.choose (nonempty_compl.2 h)}
    else ∅
  let step : Set X → Set X := fun S =>
    hatCl (S ∪ ⋃ u : Finset (↥S × ℕ), pick (u.image fun p => (p.1.val, p.2)))
  let F : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec =>
      step (hatCl (⋃ β : Iio α, rec β.val β.property))
  have hF_eq : ∀ α : OmegaOne, F α = step (hatCl (⋃ β : Iio α, F β.val)) := fun α => by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hF_sub : ∀ {β α : OmegaOne}, β < α → F β ⊆ F α := fun {β α} hβα => by
    rw [hF_eq α]
    exact (subset_iUnion (fun γ : Iio α => F γ.val) ⟨β, hβα⟩).trans
      ((subset_hatCl _).trans (subset_union_left.trans (subset_hatCl _)))
  have hF_mono : Monotone F := fun β α hle => by
    rcases hle.lt_or_eq with hlt | rfl
    · exact hF_sub hlt
    · exact Subset.rfl
  have hF_card : ∀ α : OmegaOne, #(F α) ≤ 𝔠 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      have hIio : #(Iio α) ≤ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α)
      have hU : #(⋃ β : Iio α, F β.val) ≤ 𝔠 := by
        calc
          #(⋃ β : Iio α, F β.val) ≤ #(Iio α) * 𝔠 :=
            mk_iUnion_le_mul (fun β : Iio α => F β.val) (fun β => ih β.val β.property)
          _ ≤ (ℵ₀ : Cardinal.{0}) * 𝔠 := mul_le_mul' hIio le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      set S : Set X := hatCl (⋃ β : Iio α, F β.val)
      have hS : #S ≤ 𝔠 := mk_hatCl_le_continuum_of_thetaBase hH hUo hUm hU_inter hU
      have hprod : #(↥S × ℕ) ≤ 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
        calc
          #S * (ℵ₀ : Cardinal.{0}) ≤ 𝔠 * 𝔠 :=
            mul_le_mul' hS Cardinal.aleph0_lt_continuum.le
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      have hfin : #(Finset (↥S × ℕ)) ≤ 𝔠 := mk_finset_le_continuum hprod
      have hpick_le : ∀ u : Finset (X × ℕ), #(pick u) ≤ (1 : Cardinal.{0}) := by
        intro u
        dsimp only [pick]
        split_ifs <;> simp
      let W : Set X :=
        ⋃ u : Finset (↥S × ℕ), pick (u.image fun p => (p.1.val, p.2))
      have hW : #W ≤ 𝔠 := by
        calc
          #W ≤ #(Finset (↥S × ℕ)) * 1 := mk_iUnion_le_mul _ (fun _ => hpick_le _)
          _ = #(Finset (↥S × ℕ)) := mul_one _
          _ ≤ 𝔠 := hfin
      have hunion : #((S ∪ W : Set X)) ≤ 𝔠 := by
        calc
          #((S ∪ W : Set X)) ≤ #S + #W := Cardinal.mk_union_le S W
          _ ≤ 𝔠 + 𝔠 := add_le_add hS hW
          _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
      exact mk_hatCl_le_continuum_of_thetaBase hH hUo hUm hU_inter hunion
  let H : Set X := ⋃ α : OmegaOne, F α
  have hH_hatCl : hatCl H ⊆ H := by
    intro x hx
    obtain ⟨C, hCH, hCcount, hxC⟩ := hatCl_countable_of_thetaBase hH hUo hUm hU_inter H x hx
    choose α hα using fun c : C => mem_iUnion.1 (hCH c.property)
    have : Countable C := hCcount.to_subtype
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    let γ' : OmegaOne := Order.succ γ
    have hCsub : C ⊆ ⋃ β : Iio γ', F β.val := fun c hc =>
      mem_iUnion.2 ⟨⟨γ, Order.lt_succ γ⟩, hF_mono (hγ ⟨⟨c, hc⟩, rfl⟩) (hα ⟨c, hc⟩)⟩
    have hxF : x ∈ F γ' := by
      rw [hF_eq γ']
      exact subset_hatCl _ (Or.inl (hatCl_mono hCsub hxC))
    exact mem_iUnion.2 ⟨γ', hxF⟩
  have hH_univ : H = Set.univ := by
    by_contra hne
    obtain ⟨q, hqH⟩ := nonempty_compl.2 hne
    have havoid : ∀ a : H, ∃ n : ℕ, q ∉ closure (V a.val n) := by
      intro a
      have haq : q ≠ a.val := fun h => hqH (h ▸ a.property)
      have hnot : q ∉ ⋂ n, closure (V a.val n) := by
        rw [iInter_closure_thetaBase hUo hUm hU_inter a.val]
        exact haq
      exact not_forall.1 (by simpa only [mem_iInter] using hnot)
    choose idx hidx using havoid
    have hout : ∀ y : {y : X // y ∉ H}, ∃ O : Set X, IsOpen O ∧ y.val ∈ O ∧
        ∀ z ∈ hat O, z ∉ H := by
      intro y
      by_contra h
      apply y.property
      apply hH_hatCl
      intro O hOo hyO
      by_contra hne'
      exact h ⟨O, hOo, hyO, fun z hzO hzH => hne' ⟨z, hzO, hzH⟩⟩
    choose O hO_open hO_mem hO_disj using hout
    let 𝒱 : Set (Set X) :=
      (range fun a : H => V a.val (idx a)) ∪ (range fun y : {y : X // y ∉ H} => O y)
    have h𝒱_open : ∀ W ∈ 𝒱, IsOpen W := by
      rintro W (⟨a, rfl⟩ | ⟨y, rfl⟩)
      · exact isOpen_thetaBase U a.val (idx a)
      · exact hO_open y
    have h𝒱_cov : ⋃₀ 𝒱 = univ := by
      refine eq_univ_of_forall fun z => ?_
      by_cases hz : z ∈ H
      · exact ⟨V z (idx ⟨z, hz⟩), Or.inl ⟨⟨z, hz⟩, rfl⟩, mem_thetaBase hUo hUm z _⟩
      · exact ⟨O ⟨z, hz⟩, Or.inr ⟨⟨z, hz⟩, rfl⟩, hO_mem ⟨z, hz⟩⟩
    obtain ⟨G, hGsub, hGcov⟩ := hat_cover_of_isHClosed hH h𝒱_open h𝒱_cov
    let t : Finset H := G.biUnion fun W =>
      if h : ∃ a : H, W = V a.val (idx a) then {Classical.choose h} else ∅
    have ht_cov : H ⊆ ⋃ a ∈ t, closure (V a.val (idx a)) := by
      intro z hzH
      have hzG : z ∈ ⋃ W ∈ G, hat W := hGcov.symm ▸ mem_univ z
      rcases mem_iUnion₂.1 hzG with ⟨W, hWG, hzW⟩
      rcases hGsub W hWG with ⟨a, rfl⟩ | ⟨y, rfl⟩
      · have hex : ∃ a' : H, V a.val (idx a) = V a'.val (idx a') := ⟨a, rfl⟩
        let a' : H := Classical.choose hex
        have ha'_eq : V a.val (idx a) = V a'.val (idx a') := Classical.choose_spec hex
        have ha't : a' ∈ t := by
          refine Finset.mem_biUnion.2 ⟨V a.val (idx a), hWG, ?_⟩
          simp [a', hex]
        refine mem_iUnion₂.2 ⟨a', ha't, ?_⟩
        rw [← ha'_eq]
        exact hat_subset_closure _ hzW
      · exact (hO_disj y z hzW hzH).elim
    choose β hβ using fun a : H => mem_iUnion.1 a.property
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ((t.countable_toSet).image β)
    let γ : OmegaOne := Order.succ δ
    set Sγ : Set X := hatCl (⋃ β' : Iio γ, F β'.val)
    have htS : ∀ a : H, a ∈ t → a.val ∈ Sγ := fun a hat' => by
      have hlt : β a < γ := (hδ ⟨a, hat', rfl⟩).trans_lt (Order.lt_succ δ)
      exact subset_hatCl _ (mem_iUnion.2 ⟨⟨β a, hlt⟩, hβ a⟩)
    let u : Finset (↥Sγ × ℕ) :=
      t.attach.image fun a => (⟨a.val.val, htS a.val a.property⟩, idx a.val)
    let u' : Finset (X × ℕ) := u.image fun p => (p.1.val, p.2)
    have hu'_eq : (⋃ p ∈ u', closure (V p.1 p.2)) = ⋃ a ∈ t, closure (V a.val (idx a)) := by
      ext z
      simp only [u', u, mem_iUnion, Finset.mem_image, Finset.mem_attach, true_and]
      constructor
      · rintro ⟨p, ⟨_, ⟨a, rfl⟩, rfl⟩, hz⟩
        exact ⟨a.val, a.property, hz⟩
      · rintro ⟨a, hat', hz⟩
        exact ⟨(a.val, idx a), ⟨(⟨a.val, htS a hat'⟩, idx a), ⟨⟨a, hat'⟩, rfl⟩, rfl⟩, hz⟩
    have hnot_univ : (⋃ p ∈ u', closure (V p.1 p.2)) ≠ Set.univ := by
      intro huniv
      have hq : q ∈ ⋃ a ∈ t, closure (V a.val (idx a)) := by
        rw [← hu'_eq, huniv]
        exact mem_univ q
      rcases mem_iUnion₂.1 hq with ⟨a, _, hqa⟩
      exact hidx a hqa
    let w : X := Classical.choose (nonempty_compl.2 hnot_univ)
    have hw_not : w ∉ ⋃ p ∈ u', closure (V p.1 p.2) :=
      Classical.choose_spec (nonempty_compl.2 hnot_univ)
    have hw_pick : w ∈ pick u' := by
      dsimp only [pick]
      rw [dite_eq_left_of_eq_true (eq_true hnot_univ)]
      rfl
    have hw_Fγ : w ∈ F γ := by
      rw [hF_eq γ]
      exact subset_hatCl _ (Or.inr (mem_iUnion.2 ⟨u, hw_pick⟩))
    have hw_H : w ∈ H := mem_iUnion.2 ⟨γ, hw_Fγ⟩
    exact hw_not (hu'_eq ▸ ht_cov hw_H)
  calc
    #X = #(Set.univ : Set X) := (Cardinal.mk_univ (α := X)).symm
    _ = #H := by rw [hH_univ]
    _ ≤ #OmegaOne * 𝔠 := mk_iUnion_le_mul F hF_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' mk_omegaOne_le_continuum le_rfl
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

end TopologyByExample.OpenProblems.Solutions.TbeOp0747
