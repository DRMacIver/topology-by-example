/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Ultrafilter discrete extension `ℕ ⊔ ω₁`

The space `TopologyByExample.UltrafilterDiscreteExtension` is the disjoint union `ℕ ⊔ ω₁` equipped
with the topology in which a set `U` is open if and only if `U = ∅` or `nat ⁻¹' U ∈ hyperfilter ℕ`.

In ZFC, this space is a nondegenerate, $T_1$, biconnected, dispersion-free (Lipham) space that is:
* hyperconnected (`PreirreducibleSpace`), hence locally connected and not Hausdorff;
* separable (`range nat` is countable and dense), non-first-countable, non-Lindelöf (since
  `range ord` is an uncountable closed discrete subset), non-paracompact, non-compact,
  non-$\sigma$-compact, and not Baire;
* equipped with a countable dispersion set (`range nat`, whose complement is discrete);
* homogeneous (every finite swap fixes a cofinite subset of `ℕ`, hence preserves `hyperfilter ℕ`);
* **countable dense homogeneous** (given any two countable dense subsets `D₁, D₂`, their traces
  on `ℕ` both lie in `hyperfilter ℕ`, so their intersection `A ∈ hyperfilter ℕ` can be split into
  two disjoint infinite sets `B ⊔ C` with `B ∈ hyperfilter ℕ`; fixing `B` pointwise and mapping
  the countably infinite sets `D₁ \ B ≃ D₂ \ B` and the $\aleph_1$-sized complements
  `D₁ᶜ ≃ D₂ᶜ` yields an autohomeomorphism sending `D₁` onto `D₂`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- `ℕ ⊔ ω₁` with nonempty open sets determined by `nat ⁻¹' U ∈ hyperfilter ℕ`. -/
inductive UltrafilterDiscreteExtension : Type where
  /-- A point in the countable ultrafilter core `ℕ`. -/
  | nat (n : ℕ)
  /-- A point in the uncountable discrete remainder `ω₁`. -/
  | ord (α : OmegaOne)

namespace UltrafilterDiscreteExtension

private theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl

private theorem ord_injective : Function.Injective ord := fun _ _ h ↦ by cases h; rfl

/-- Topology on `UltrafilterDiscreteExtension`: `U` is open iff `U = ∅` or
`nat ⁻¹' U ∈ hyperfilter ℕ`. -/
instance instTopologicalSpace : TopologicalSpace UltrafilterDiscreteExtension where
  IsOpen U := U = ∅ ∨ nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ)
  isOpen_univ := Or.inr Filter.univ_mem
  isOpen_inter U₁ U₂ h₁ h₂ := by
    rcases h₁ with rfl | h₁
    · exact Or.inl (empty_inter _)
    · rcases h₂ with rfl | h₂
      · exact Or.inl (inter_empty _)
      · exact Or.inr (Filter.inter_mem h₁ h₂)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | hU
      · exact hxU.elim
      · exact Or.inr (Filter.mem_of_superset hU fun n hn ↦ ⟨U, hUS, hn⟩)

theorem isOpen_iff {U : Set UltrafilterDiscreteExtension} :
    IsOpen U ↔ U = ∅ ∨ nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) := Iff.rfl

instance : Nonempty UltrafilterDiscreteExtension := ⟨nat 0⟩

instance : Nontrivial UltrafilterDiscreteExtension := ⟨⟨nat 0, nat 1, by simp⟩⟩

/-- `UltrafilterDiscreteExtension` is nondegenerate. -/
theorem not_subsingleton : ¬Subsingleton UltrafilterDiscreteExtension :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `UltrafilterDiscreteExtension` is `T₁`. -/
instance t1Space : T1Space UltrafilterDiscreteExtension where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    right
    cases x with
    | nat m =>
      have : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterDiscreteExtension) = {m}ᶜ := by ext n; simp
      rw [this]
      exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | ord α =>
      have : nat ⁻¹' ({ord α}ᶜ : Set UltrafilterDiscreteExtension) = Set.univ := by ext n; simp
      rw [this]; exact Filter.univ_mem

/-- `UltrafilterDiscreteExtension` is hyperconnected (`PreirreducibleSpace`). -/
instance preirreducibleSpace : PreirreducibleSpace UltrafilterDiscreteExtension where
  isPreirreducible_univ U V hUo hVo hUne hVne := by
    rcases hUo with rfl | hU
    · simp at hUne
    · rcases hVo with rfl | hV
      · simp at hVne
      · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
        exact ⟨nat n, trivial, hnU, hnV⟩

/-- `UltrafilterDiscreteExtension` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterDiscreteExtension := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨V, hVo.mem_nhds hxV, fun A B hAo hBo _ ⟨a, haV, haA⟩ ⟨b, hbV, hbB⟩ ↦ ?_, hVU⟩
  have h1 : IsOpen (V ∩ A) := hVo.inter hAo
  have h2 : IsOpen (V ∩ B) := hVo.inter hBo
  rcases h1 with h1e | h1F
  · exact (Set.eq_empty_iff_forall_notMem.mp h1e a ⟨haV, haA⟩).elim
  · rcases h2 with h2e | h2F
    · exact (Set.eq_empty_iff_forall_notMem.mp h2e b ⟨hbV, hbB⟩).elim
    · obtain ⟨n, ⟨hnV, hnA⟩, ⟨_, hnB⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1F h2F)
      exact ⟨nat n, hnV, hnA, hnB⟩

/-- `UltrafilterDiscreteExtension` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UltrafilterDiscreteExtension := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ :=
    t2_separation (show (nat 0 : UltrafilterDiscreteExtension) ≠ nat 1 by simp)
  rcases hUo with rfl | hU
  · exact h0
  · rcases hVo with rfl | hV
    · exact h1
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact disjoint_left.mp hdisj hnU hnV

/-- `UltrafilterDiscreteExtension` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UltrafilterDiscreteExtension := by
  refine ⟨fun S T hS hT hdisj huniv ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  have hmem {P : Set UltrafilterDiscreteExtension} (hP : IsPreconnected P) (hPn : ¬P.Subsingleton) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hcompl : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    obtain ⟨x, hxP, y, hyP, hxy⟩ := Set.not_subsingleton_iff.mp hPn
    let U : Set UltrafilterDiscreteExtension := insert x (nat '' (nat ⁻¹' Pᶜ))
    let V : Set UltrafilterDiscreteExtension := {x}ᶜ
    have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hcompl fun n hn ↦ Or.inr ⟨n, hn, rfl⟩)
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun z _ ↦ by
      by_cases hzx : z = x
      · exact Or.inl (hzx ▸ mem_insert x _)
      · exact Or.inr hzx
    obtain ⟨z, hzP, hzU, hzx⟩ :=
      hP U V hUo hVo hcov ⟨x, hxP, mem_insert x _⟩ ⟨y, hyP, Ne.symm hxy⟩
    rcases hzU with rfl | ⟨n, hnPc, rfl⟩
    · exact hzx rfl
    · exact hnPc hzP
  obtain ⟨n, hnS, hnT⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (hmem hS hnot.1.not_subsingleton) (hmem hT hnot.2.not_subsingleton))
  exact disjoint_left.mp hdisj hnS hnT

/-- `UltrafilterDiscreteExtension` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterDiscreteExtension := by
  intro ⟨p, hp⟩
  let A : Set UltrafilterDiscreteExtension := range nat \ {p}
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, ⟨⟨m, rfl⟩, _⟩, hmU⟩ ⟨_, ⟨⟨k, rfl⟩, _⟩, hkV⟩
    rcases hUo with rfl | hU
    · exact hmU.elim
    · rcases hVo with rfl | hV
      · exact hkV.elim
      · have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterDiscreteExtension) ∈
            (hyperfilter ℕ : Filter ℕ) := by
          cases p with
          | nat q =>
            have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterDiscreteExtension) = {q}ᶜ := by ext n; simp
            rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
          | ord α =>
            have : nat ⁻¹' ({ord α}ᶜ : Set UltrafilterDiscreteExtension) = Set.univ := by
              ext n; simp
            rw [this]; exact Filter.univ_mem
        obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  have hAn : ¬A.Subsingleton := by
    intro hsub
    have hinf : (nat ⁻¹' A).Infinite := by
      cases p with
      | nat q =>
        have : nat ⁻¹' A = {q}ᶜ := by ext n; simp [A]
        rw [this]; exact (finite_singleton q).infinite_compl
      | ord α =>
        have : nat ⁻¹' A = Set.univ := by ext n; simp [A]
        rw [this]; exact infinite_univ
    obtain ⟨n₁, hn₁⟩ := hinf.nonempty
    obtain ⟨n₂, hn₂, hne⟩ := (hinf.sdiff (finite_singleton n₁)).nonempty
    exact hne (nat_injective (hsub hn₂ hn₁))
  exact hAn (hp A (fun _ h ↦ h.2) hApc)

/-- `UltrafilterDiscreteExtension` is separable (`range nat` is countable and dense). -/
theorem separableSpace : SeparableSpace UltrafilterDiscreteExtension := by
  refine ⟨⟨range nat, countable_range nat, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U (rfl | hU) hUne
  · exact (not_nonempty_empty hUne).elim
  · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hU
    exact ⟨nat n, hn, n, rfl⟩

/-- `UltrafilterDiscreteExtension` is not Lindelöf (`range ord` is uncountable closed discrete). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterDiscreteExtension := by
  intro hlind
  have hclosed : IsClosed (range ord) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    right
    have : nat ⁻¹' (range ord)ᶜ = Set.univ := by ext n; simp
    rw [this]; exact Filter.univ_mem
  let U (α : OmegaOne) : Set UltrafilterDiscreteExtension := insert (ord α) (range nat)
  have hUo (α : OmegaOne) : IsOpen (U α) := Or.inr (by
    have : nat ⁻¹' U α = Set.univ := by ext n; simp [U]
    rw [this]; exact Filter.univ_mem)
  have hcov : range ord ⊆ ⋃ α, U α := by
    rintro _ ⟨α, rfl⟩; exact mem_iUnion.mpr ⟨α, mem_insert _ _⟩
  obtain ⟨t, htcnt, htcov⟩ := hclosed.isLindelof.elim_countable_subcover U hUo hcov
  have hsurj : ∀ α : OmegaOne, α ∈ t := by
    intro α
    obtain ⟨β, hβt, hmem⟩ := mem_iUnion₂.mp (htcov ⟨α, rfl⟩)
    rcases hmem with h | ⟨_, h⟩
    · exact ord_injective h ▸ hβt
    · cases h
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable OmegaOne :=
    Function.Injective.countable (f := fun α ↦ (⟨α, hsurj α⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  obtain ⟨f, hf⟩ := exists_surjective_nat OmegaOne
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ f
  obtain ⟨n, hn⟩ := hf a
  exact lt_irrefl a (hn ▸ ha n)

/-- `UltrafilterDiscreteExtension` has a countable dispersion set (`range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterDiscreteExtension := by
  refine ⟨range nat, countable_range nat, fun S hSD hSconn x hx y hy ↦ ?_⟩
  by_contra hxy
  let U : Set UltrafilterDiscreteExtension := insert x (range nat)
  let V : Set UltrafilterDiscreteExtension := {x}ᶜ
  have hUo : IsOpen U := Or.inr (by
    have : nat ⁻¹' U = Set.univ := by ext n; simp [U]
    rw [this]; exact Filter.univ_mem)
  have hVo : IsOpen V := isClosed_singleton.isOpen_compl
  have hcov : S ⊆ U ∪ V := fun z _ ↦ by
    by_cases hzx : z = x
    · exact Or.inl (hzx ▸ mem_insert x _)
    · exact Or.inr hzx
  obtain ⟨z, hzS, hzU, hzx⟩ := hSconn U V hUo hVo hcov ⟨x, hx, mem_insert x _⟩ ⟨y, hy, Ne.symm hxy⟩
  rcases hzU with rfl | hznat
  · exact hzx rfl
  · exact hSD hzS hznat

/-- Any bijection fixing a `hyperfilter ℕ`-large subset of `range nat` pointwise is a
homeomorphism of `UltrafilterDiscreteExtension`. -/
private def homeomorphOfFixesHyperfilter
    (e : UltrafilterDiscreteExtension ≃ UltrafilterDiscreteExtension)
    {B : Set ℕ} (hB : B ∈ (hyperfilter ℕ : Filter ℕ)) (hfix : ∀ n ∈ B, e (nat n) = nat n) :
    UltrafilterDiscreteExtension ≃ₜ UltrafilterDiscreteExtension where
  toEquiv := e
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | hU
    · exact isOpen_empty
    · right
      refine Filter.mem_of_superset (Filter.inter_mem hB hU) fun n ⟨hnB, hnU⟩ ↦ ?_
      change e (nat n) ∈ U
      rwa [hfix n hnB]
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | hU
    · exact isOpen_empty
    · right
      refine Filter.mem_of_superset (Filter.inter_mem hB hU) fun n ⟨hnB, hnU⟩ ↦ ?_
      change e.symm (nat n) ∈ U
      have hsymm : e.symm (nat n) = nat n := e.symm_apply_eq.mpr (hfix n hnB).symm
      rwa [hsymm]

/-- `UltrafilterDiscreteExtension` is homogeneous (every swap fixes a cofinite subset of `ℕ`). -/
theorem homogeneousSpace : HomogeneousSpace UltrafilterDiscreteExtension where
  out x y := by
    classical
    let e := Equiv.swap x y
    let B : Set ℕ := {n : ℕ | nat n ≠ x ∧ nat n ≠ y}
    have hBfin : Bᶜ.Finite := by
      refine (((finite_singleton x).union (finite_singleton y)).preimage
        nat_injective.injOn).subset ?_
      intro n hn
      simp only [mem_compl_iff, mem_ofPred_eq, B, not_and_or, not_not, mem_preimage, mem_union,
        mem_singleton_iff] at hn ⊢
      exact hn
    have hB : B ∈ (hyperfilter ℕ : Filter ℕ) := hyperfilter_le_cofinite (mem_cofinite.mpr hBfin)
    refine ⟨homeomorphOfFixesHyperfilter e hB fun n ⟨hnx, hny⟩ ↦
      Equiv.swap_apply_of_ne_of_ne hnx hny, Equiv.swap_apply_left x y⟩

/-- `UltrafilterDiscreteExtension` is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace :
    CountableDenseHomogeneousSpace UltrafilterDiscreteExtension where
  out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense := by
    classical
    -- Both `D₁` and `D₂` meet `range nat` in a member of `hyperfilter ℕ`.
    have htrace {D : Set UltrafilterDiscreteExtension} (hD : Dense D) :
        nat ⁻¹' D ∈ (hyperfilter ℕ : Filter ℕ) := by
      by_contra hnot
      have hcompl : nat ⁻¹' Dᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
        (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' D)).resolve_left hnot
      let U : Set UltrafilterDiscreteExtension := nat '' (nat ⁻¹' Dᶜ)
      have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hcompl fun n hn ↦ ⟨n, hn, rfl⟩)
      obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hcompl
      obtain ⟨z, hzD, ⟨n, hnDc, rfl⟩⟩ := hD.exists_mem_open hUo ⟨nat m, m, hm, rfl⟩
      exact hnDc hzD
    let A : Set ℕ := nat ⁻¹' D₁ ∩ nat ⁻¹' D₂
    have hA : A ∈ (hyperfilter ℕ : Filter ℕ) := Filter.inter_mem (htrace hD₁dense) (htrace hD₂dense)
    have hAinf : A.Infinite := by
      intro hfin
      have hc : Aᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hfin))
      obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA hc)
      exact hn2 hn1
    -- Split `A` into two disjoint infinite sets `A₀ ⊔ A₁` via `Infinite.natEmbedding`.
    have : Infinite A := hAinf.to_subtype
    let f : ℕ → ℕ := fun k ↦ (Infinite.natEmbedding A k).val
    have hf_mem : ∀ k, f k ∈ A := fun k ↦ (Infinite.natEmbedding A k).property
    have hf_inj : Function.Injective f := fun i j h ↦
      (Infinite.natEmbedding A).injective (Subtype.ext h)
    let A₀ : Set ℕ := range (fun k ↦ f (2 * k))
    let A₁ : Set ℕ := range (fun k ↦ f (2 * k + 1))
    have hdisj : Disjoint A₀ A₁ := by
      rw [disjoint_left]
      rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
      have := hf_inj hj; omega
    have hA₀inf : A₀.Infinite :=
      infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hA₁inf : A₁.Infinite :=
      infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hsplit : ∃ B C : Set ℕ, B ⊆ A ∧ C ⊆ A ∧ Disjoint B C ∧
        B ∈ (hyperfilter ℕ : Filter ℕ) ∧ C.Infinite := by
      rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
      · exact ⟨A₀, A₁, by rintro _ ⟨k, rfl⟩; exact hf_mem _,
          by rintro _ ⟨k, rfl⟩; exact hf_mem _, hdisj, hA₀, hA₁inf⟩
      · exact ⟨A \ A₀, A₀, sdiff_subset, by rintro _ ⟨k, rfl⟩; exact hf_mem _,
          disjoint_sdiff_self_left, Filter.inter_mem hA hA₀c, hA₀inf⟩
    obtain ⟨B, C, hBA, hCA, hBCdisj, hBmem, hCinf⟩ := hsplit
    let B' : Set UltrafilterDiscreteExtension := nat '' B
    have hB'D₁ : B' ⊆ D₁ := by rintro _ ⟨n, hnB, rfl⟩; exact (hBA hnB).1
    have hB'D₂ : B' ⊆ D₂ := by rintro _ ⟨n, hnB, rfl⟩; exact (hBA hnB).2
    -- Both `D₁ \ B'` and `D₂ \ B'` are countably infinite (each contains `nat '' C`).
    have hCD₁ : nat '' C ⊆ D₁ \ B' := by
      rintro _ ⟨n, hnC, rfl⟩
      refine ⟨(hCA hnC).1, ?_⟩
      rintro ⟨m, hmB, hmn⟩
      exact disjoint_left.mp hBCdisj (nat_injective hmn ▸ hmB) hnC
    have hCD₂ : nat '' C ⊆ D₂ \ B' := by
      rintro _ ⟨n, hnC, rfl⟩
      refine ⟨(hCA hnC).2, ?_⟩
      rintro ⟨m, hmB, hmn⟩
      exact disjoint_left.mp hBCdisj (nat_injective hmn ▸ hmB) hnC
    have h1_inf : (D₁ \ B').Infinite := (hCinf.image nat_injective.injOn).mono hCD₁
    have h2_inf : (D₂ \ B').Infinite := (hCinf.image nat_injective.injOn).mono hCD₂
    have h1_cnt : (D₁ \ B').Countable := hD₁cnt.mono sdiff_subset
    have h2_cnt : (D₂ \ B').Countable := hD₂cnt.mono sdiff_subset
    have h1_card : #(D₁ \ B' : Set _) = ℵ₀ := by
      have : Infinite (D₁ \ B' : Set _) := h1_inf.to_subtype
      exact le_antisymm (Cardinal.le_aleph0_iff_set_countable.mpr h1_cnt) (Cardinal.aleph0_le_mk _)
    have h2_card : #(D₂ \ B' : Set _) = ℵ₀ := by
      have : Infinite (D₂ \ B' : Set _) := h2_inf.to_subtype
      exact le_antisymm (Cardinal.le_aleph0_iff_set_countable.mpr h2_cnt) (Cardinal.aleph0_le_mk _)
    let e_mid : (D₁ \ B' : Set _) ≃ (D₂ \ B' : Set _) :=
      (Cardinal.eq.mp (h1_card.trans h2_card.symm)).some
    -- Both `D₁ᶜ` and `D₂ᶜ` have cardinality `#UltrafilterDiscreteExtension`.
    have hcard_compl {D : Set UltrafilterDiscreteExtension} (hDcnt : D.Countable) :
        #(Dᶜ : Set UltrafilterDiscreteExtension) = #UltrafilterDiscreteExtension := by
      have hX_unc : ℵ₀ < #UltrafilterDiscreteExtension := by
        have h1 : #OmegaOne ≤ #UltrafilterDiscreteExtension :=
          Cardinal.mk_le_of_injective ord_injective
        have h2 : ℵ₀ < #OmegaOne := by
          by_contra hle
          push Not at hle
          have : Countable OmegaOne := Cardinal.mk_le_aleph0_iff.mp hle
          obtain ⟨g, hg⟩ := exists_surjective_nat OmegaOne
          obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ g
          obtain ⟨n, hn⟩ := hg a
          exact lt_irrefl a (hn ▸ ha n)
        exact h2.trans_le h1
      have hD_le : #D ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hDcnt
      have hsum : #D + #(Dᶜ : Set UltrafilterDiscreteExtension) =
          #UltrafilterDiscreteExtension := by
        rw [← Cardinal.mk_sum_compl D]
      have hDc_inf : ℵ₀ < #(Dᶜ : Set UltrafilterDiscreteExtension) := by
        by_contra hle
        push Not at hle
        have : #UltrafilterDiscreteExtension ≤ ℵ₀ := by
          rw [← hsum]
          exact (add_le_add hD_le hle).trans (by simp)
        exact hX_unc.not_ge this
      have hD_lt : #D < #(Dᶜ : Set UltrafilterDiscreteExtension) := hD_le.trans_lt hDc_inf
      rw [← hsum, Cardinal.add_eq_right hDc_inf.le hD_lt.le]
    let e_out : (D₁ᶜ : Set _) ≃ (D₂ᶜ : Set _) :=
      (Cardinal.eq.mp ((hcard_compl hD₁cnt).trans (hcard_compl hD₂cnt).symm)).some
    -- Assemble the global bijection `e : X ≃ X` fixing `B'` pointwise.
    let toFun (x : UltrafilterDiscreteExtension) : UltrafilterDiscreteExtension :=
      if hxB : x ∈ B' then x
      else if hx1 : x ∈ D₁ then (e_mid ⟨x, hx1, hxB⟩).val
      else (e_out ⟨x, hx1⟩).val
    let invFun (y : UltrafilterDiscreteExtension) : UltrafilterDiscreteExtension :=
      if hyB : y ∈ B' then y
      else if hy2 : y ∈ D₂ then (e_mid.symm ⟨y, hy2, hyB⟩).val
      else (e_out.symm ⟨y, hy2⟩).val
    have hleft : Function.LeftInverse invFun toFun := fun x ↦ by
      by_cases hxB : x ∈ B'
      · simp [toFun, invFun, hxB]
      · by_cases hx1 : x ∈ D₁
        · have hto : toFun x = (e_mid ⟨x, hx1, hxB⟩).val := by simp [toFun, hxB, hx1]
          have hprop := (e_mid ⟨x, hx1, hxB⟩).property
          rw [hto]
          simp only [invFun, hprop.2, ↓reduceDIte, hprop.1]
          exact congrArg Subtype.val (e_mid.symm_apply_apply ⟨x, hx1, hxB⟩)
        · have hto : toFun x = (e_out ⟨x, hx1⟩).val := by simp [toFun, hxB, hx1]
          have hprop : (e_out ⟨x, hx1⟩).val ∉ D₂ := (e_out ⟨x, hx1⟩).property
          have hnotB : (e_out ⟨x, hx1⟩).val ∉ B' := fun h ↦ hprop (hB'D₂ h)
          rw [hto]
          simp [invFun, hnotB, hprop]
    have hright : Function.RightInverse invFun toFun := fun y ↦ by
      by_cases hyB : y ∈ B'
      · simp [toFun, invFun, hyB]
      · by_cases hy2 : y ∈ D₂
        · have hinv : invFun y = (e_mid.symm ⟨y, hy2, hyB⟩).val := by simp [invFun, hyB, hy2]
          have hprop := (e_mid.symm ⟨y, hy2, hyB⟩).property
          rw [hinv]
          simp only [toFun, hprop.2, ↓reduceDIte, hprop.1]
          exact congrArg Subtype.val (e_mid.apply_symm_apply ⟨y, hy2, hyB⟩)
        · have hinv : invFun y = (e_out.symm ⟨y, hy2⟩).val := by simp [invFun, hyB, hy2]
          have hprop : (e_out.symm ⟨y, hy2⟩).val ∉ D₁ := (e_out.symm ⟨y, hy2⟩).property
          have hnotB : (e_out.symm ⟨y, hy2⟩).val ∉ B' := fun h ↦ hprop (hB'D₁ h)
          rw [hinv]
          simp [toFun, hnotB, hprop]
    let e : UltrafilterDiscreteExtension ≃ UltrafilterDiscreteExtension :=
      ⟨toFun, invFun, hleft, hright⟩
    have hfix : ∀ n ∈ B, e (nat n) = nat n := fun n hnB ↦ by
      have hmem : nat n ∈ B' := ⟨n, hnB, rfl⟩
      simp [e, toFun, hmem]
    refine ⟨homeomorphOfFixesHyperfilter e hBmem hfix, ?_⟩
    ext y
    constructor
    · rintro ⟨x, hxD₁, rfl⟩
      change toFun x ∈ D₂
      by_cases hxB : x ∈ B'
      · simp only [toFun, hxB, ↓reduceDIte]; exact hB'D₂ hxB
      · simp only [toFun, hxB, hxD₁, ↓reduceDIte]; exact (e_mid ⟨x, hxD₁, hxB⟩).property.1
    · intro hyD₂
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      change invFun y ∈ D₁
      by_cases hyB : y ∈ B'
      · simp only [invFun, hyB, ↓reduceDIte]; exact hB'D₁ hyB
      · simp only [invFun, hyB, hyD₂, ↓reduceDIte]; exact (e_mid.symm ⟨y, hyD₂, hyB⟩).property.1

end UltrafilterDiscreteExtension

end TopologyByExample
