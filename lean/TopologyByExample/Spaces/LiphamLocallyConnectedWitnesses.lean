/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
import TopologyByExample.Theorems.ConnectednessExtremes
import Mathlib.Tactic.TypeStar

/-!
# Six ZFC locally connected Lipham spaces

We construct six ZFC hyperconnected (hence locally connected), non-Hausdorff, $T_1$, nondegenerate,
biconnected, dispersion-free spaces completing every non-Baire, non-homogeneous pattern in the
locally connected sector of the Lipham-space classification:

1. `CompactUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in
   `ω₁ × ℕ` — compact, paracompact, Lindelöf, $\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
2. `LindelofUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cocountable in
   `ω₁ × ℕ` — Lindelöf, non-paracompact, non-$\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
3. `SigmaCompactUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ ℕ` with `k`-neighbourhoods cofinite in
   `ω₁ × {k}` — Lindelöf, $\sigma$-compact, non-compact, non-paracompact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
4. `NonHomogeneousUniformUltrafilterOmegaOne`: `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in
   `ω₁ × {0}` — non-Lindelöf, non-paracompact, non-$\sigma$-compact, non-separable, non-Baire,
   non-homogeneous, no countable dispersion set.
5. `UltrafilterBaireExtension`: `ℕ ⊔ (ℕ → ℕ)` with `hyperfilter ℕ` on `ℕ` and the product topology
   on `ℕ → ℕ` — separable, Lindelöf, non-paracompact, non-$\sigma$-compact, non-Baire,
   non-homogeneous, countable dispersion set.
6. `UltrafilterHalfCompactExtension`: `ℕ ⊔ {∞}` with `hyperfilter ℕ` on `ℕ` and `∞`-neighbourhoods
   cofinite on one infinite half of the complement of a fixed `hyperfilter ℕ`-set — separable,
   Lindelöf, $\sigma$-compact, non-compact, non-paracompact, non-Baire, non-homogeneous, countable
   dispersion set.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

private theorem not_countable_omegaOne : ¬Countable OmegaOne := by
  intro hcnt
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- Every hyperconnected space (`PreirreducibleSpace`) is locally connected. -/
private theorem locallyConnectedSpace_of_preirreducible {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨V, hVo.mem_nhds hxV, fun A B hAo hBo _ ⟨a, haV, haA⟩ ⟨b, hbV, hbB⟩ ↦ ?_, hVU⟩
  obtain ⟨z, _, ⟨hzV, hzA⟩, ⟨_, hzB⟩⟩ :=
    PreirreducibleSpace.isPreirreducible_univ (V ∩ A) (V ∩ B) (hVo.inter hAo) (hVo.inter hBo)
      ⟨a, trivial, haV, haA⟩ ⟨b, trivial, hbV, hbB⟩
  exact ⟨z, hzV, hzA, hzB⟩

/-- Every hyperconnected space with at least two points is not Hausdorff. -/
private theorem not_t2Space_of_preirreducible {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] [Nontrivial X] : ¬T2Space X := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
  obtain ⟨z, _, hzU, hzV⟩ := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    ⟨x, trivial, hxU⟩ ⟨y, trivial, hyV⟩
  exact disjoint_left.mp hdisj hzU hzV

/-! ### 1. `CompactUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cofinite in `ω₁ × ℕ`. -/
inductive CompactUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace CompactUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace CompactUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → (core ⁻¹' U)ᶜ.Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          rw [preimage_inter, compl_inter]
          exact (hf₁ hinf.1).union (hf₂ hinf.2)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩, fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset (compl_subset_compl.mpr fun y hy ↦ ⟨V, hVS, hy⟩)

instance : Nonempty CompactUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial CompactUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set CompactUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, core.injEq]
    exact Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p),
      fun _ ↦ by rw [hpre, compl_compl]; exact finite_singleton p⟩

instance preirreducibleSpace : PreirreducibleSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace CompactUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space CompactUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set CompactUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    -- Pick a point of `P` that is not `infty` if possible, else both can't be `infty`.
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set CompactUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set CompactUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint CompactUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem compactSpace : CompactSpace CompactUniformUltrafilterOmegaOne := by
  refine isCompact_univ_iff.mp (isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ infty))
  rcases hUo i₀ with hEmpty | ⟨_, hfin⟩
  · exact (hEmpty ▸ hi₀).elim
  · have hmiss : (U i₀)ᶜ.Finite := by
      have hsub : (U i₀)ᶜ ⊆ core '' (core ⁻¹' U i₀)ᶜ := by
        intro x hx
        cases x with
        | infty => exact (hx hi₀).elim
        | core p => exact ⟨p, hx, rfl⟩
      exact (hfin hi₀).image core |>.subset hsub
    classical
    have hch : ∀ x ∈ (U i₀)ᶜ, ∃ i : ι, x ∈ U i := fun x _ ↦ mem_iUnion.mp (hcov (mem_univ x))
    choose f hf using hch
    refine ⟨insert i₀ (hmiss.toFinset.image fun x ↦ if hx : x ∈ (U i₀)ᶜ then f x hx else i₀), ?_⟩
    intro x _
    by_cases hx : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hx⟩
    · refine mem_iUnion₂.mpr ⟨f x hx, Finset.mem_insert_of_mem ?_, hf x hx⟩
      exact Finset.mem_image.mpr ⟨x, hmiss.mem_toFinset.mpr hx, by simp [hx]⟩

theorem not_separableSpace : ¬SeparableSpace CompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace CompactUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set CompactUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace CompactUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  let U : Set CompactUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun hinf ↦ by rcases hinf with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have hinfV : infty ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  rcases hVo with hEmpty | ⟨_, hfin⟩
  · exact (hEmpty ▸ hinfV).elim
  · have hUc_fin : Uᶜ.Finite := by
      have hVc_fin : (h '' U)ᶜ.Finite := by
        have hsub : (h '' U)ᶜ ⊆ core '' (core ⁻¹' (h '' U))ᶜ := by
          intro x hx
          cases x with
          | infty => exact (hx hinfV).elim
          | core p => exact ⟨p, hx, rfl⟩
        exact ((hfin hinfV).image core).subset hsub
      have heq : Uᶜ = h.symm '' (h '' U)ᶜ := by
        ext x
        refine ⟨fun hx ↦ ⟨h x, fun ⟨y, hy, hyx⟩ ↦ hx (h.injective hyx ▸ hy),
          h.symm_apply_apply x⟩,
          fun ⟨y, hy, hyx⟩ hx ↦ hy ⟨x, hx, by rw [← hyx, h.apply_symm_apply]⟩⟩
      rw [heq]; exact hVc_fin.image h.symm
    have hsub : (fun α : OmegaOne ↦ core (α, 0)) '' ({⊥}ᶜ : Set OmegaOne) ⊆ Uᶜ := by
      rintro _ ⟨α, hα, rfl⟩ (⟨p, hp, hpeq⟩ | h0)
      · have h2 := congrArg Prod.snd (core_injective hpeq); dsimp at hp h2; omega
      · exact hα (congrArg Prod.fst (core_injective h0))
    have hcnt : ({⊥}ᶜ : Set OmegaOne).Countable := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      exact ((hUc_fin.subset hsub).preimage hinj.injOn).countable.mono (subset_preimage_image _ _)
    exact not_countable_omegaOne (Set.countable_univ_iff.mp (by
      rw [← union_compl_self ({⊥} : Set OmegaOne)]; exact (countable_singleton _).union hcnt))

end CompactUniformUltrafilterOmegaOne

/-! ### 2. `LindelofUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` with `∞`-neighbourhoods cocountable in `ω₁ × ℕ`. -/
inductive LindelofUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace LindelofUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace LindelofUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → (core ⁻¹' U)ᶜ.Countable))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hc₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hc₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          rw [preimage_inter, compl_inter]
          exact (hc₁ hinf.1).union (hc₂ hinf.2)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩, fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hcV⟩
        · exact hinfV.elim
        · exact (hcV hinfV).mono (compl_subset_compl.mpr fun y hy ↦ ⟨V, hVS, hy⟩)

instance : Nonempty LindelofUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial LindelofUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set LindelofUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, core.injEq]
    exact Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p),
      fun _ ↦ by rw [hpre, compl_compl]; exact countable_singleton p⟩

instance preirreducibleSpace : PreirreducibleSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace LindelofUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space LindelofUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set LindelofUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set LindelofUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set LindelofUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem lindelofSpace : LindelofSpace LindelofUniformUltrafilterOmegaOne := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ infty))
  rcases hUo i₀ with hEmpty | ⟨_, hcnt⟩
  · exact (hEmpty ▸ hi₀).elim
  · have hmiss : (U i₀)ᶜ.Countable := by
      have hsub : (U i₀)ᶜ ⊆ core '' (core ⁻¹' U i₀)ᶜ := by
        intro x hx
        cases x with
        | infty => exact (hx hi₀).elim
        | core p => exact ⟨p, hx, rfl⟩
      exact ((hcnt hi₀).image core).mono hsub
    have hch : ∀ x : ↥((U i₀)ᶜ), ∃ i : ι, (x : LindelofUniformUltrafilterOmegaOne) ∈ U i :=
      fun x ↦ mem_iUnion.mp (hcov (mem_univ x.val))
    choose f hf using hch
    have : Countable ↥((U i₀)ᶜ) := hmiss.to_subtype
    refine ⟨insert i₀ (range f), (countable_range f).insert i₀, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, mem_insert _ _, hx⟩
    · exact mem_iUnion₂.mpr ⟨f ⟨x, hx⟩, mem_insert_of_mem _ (mem_range_self _), hf ⟨x, hx⟩⟩

theorem not_separableSpace : ¬SeparableSpace LindelofUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace LindelofUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set LindelofUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace LindelofUniformUltrafilterOmegaOne := by
  intro hsc
  -- Every compact subset is finite: any countably infinite subset of `range core` is closed
  -- discrete (its complement is cocountable and contains `infty`, hence open).
  have hfin : ∀ K : Set LindelofUniformUltrafilterOmegaOne, IsCompact K → K.Finite := by
    intro K hK
    by_contra hinf
    have hKcore_inf : (K ∩ range core).Infinite := by
      intro hf
      have hsub : K ⊆ (K ∩ range core) ∪ {infty} := by
        intro x hx; cases x with
        | core p => exact Or.inl ⟨hx, p, rfl⟩
        | infty => exact Or.inr rfl
      exact hinf ((hf.union (finite_singleton infty)).subset hsub)
    have : Infinite (K ∩ range core : Set _) := hKcore_inf.to_subtype
    let e : ℕ → LindelofUniformUltrafilterOmegaOne :=
      fun n ↦ (Infinite.natEmbedding (K ∩ range core : Set _) n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding (K ∩ range core : Set _)).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦
      (Infinite.natEmbedding (K ∩ range core : Set _) n).property.1
    let U : ℕ → Set LindelofUniformUltrafilterOmegaOne :=
      fun n ↦ (range e)ᶜ ∪ {e n}
    have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
      have hpre_cnt : (core ⁻¹' U n)ᶜ.Countable := by
        have hsub : (core ⁻¹' U n)ᶜ ⊆ core ⁻¹' range e := fun p hp ↦ by
          by_contra hnot; exact hp (Or.inl hnot)
        exact ((countable_range e).preimage core_injective).mono hsub
      exact Or.inr ⟨UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl hpre_cnt,
        fun _ ↦ hpre_cnt⟩
    have hcov : K ⊆ ⋃ n : ℕ, U n := fun x _ ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl hx⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    have hmem := ht (heK N)
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨n, hnt, hnU⟩ := hmem
    rcases hnU with hnot | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  have hcnt : (Set.univ : Set LindelofUniformUltrafilterOmegaOne).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦ (hfin _ (isCompact_compactCovering _ n)).countable
  exact not_countable_omegaOne (Set.countable_univ_iff.mp
    (by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      simpa using hcnt.preimage hinj))

theorem not_homogeneousSpace : ¬HomogeneousSpace LindelofUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  let U : Set LindelofUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun hinf ↦ by rcases hinf with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have hinfV : infty ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  rcases hVo with hEmpty | ⟨_, hcnt⟩
  · exact (hEmpty ▸ hinfV).elim
  · have hUc_cnt : Uᶜ.Countable := by
      have hVc_cnt : (h '' U)ᶜ.Countable := by
        have hsub : (h '' U)ᶜ ⊆ core '' (core ⁻¹' (h '' U))ᶜ := by
          intro x hx
          cases x with
          | infty => exact (hx hinfV).elim
          | core p => exact ⟨p, hx, rfl⟩
        exact ((hcnt hinfV).image core).mono hsub
      have heq : Uᶜ = h.symm '' (h '' U)ᶜ := by
        ext x
        refine ⟨fun hx ↦ ⟨h x, fun ⟨y, hy, hyx⟩ ↦ hx (h.injective hyx ▸ hy),
          h.symm_apply_apply x⟩,
          fun ⟨y, hy, hyx⟩ hx ↦ hy ⟨x, hx, by rw [← hyx, h.apply_symm_apply]⟩⟩
      rw [heq]; exact hVc_cnt.image h.symm
    have hsub : (fun α : OmegaOne ↦ core (α, 0)) '' ({⊥}ᶜ : Set OmegaOne) ⊆ Uᶜ := by
      rintro _ ⟨α, hα, rfl⟩ (⟨p, hp, hpeq⟩ | h0)
      · have h2 := congrArg Prod.snd (core_injective hpeq); dsimp at hp h2; omega
      · exact hα (congrArg Prod.fst (core_injective h0))
    have hcnt' : ({⊥}ᶜ : Set OmegaOne).Countable := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      exact ((hUc_cnt.mono hsub).preimage hinj).mono (subset_preimage_image _ _)
    exact not_countable_omegaOne (Set.countable_univ_iff.mp (by
      rw [← union_compl_self ({⊥} : Set OmegaOne)]; exact (countable_singleton _).union hcnt'))

end LindelofUniformUltrafilterOmegaOne

/-! ### 3. `SigmaCompactUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ ℕ` where `k`-neighbourhoods are cofinite on `ω₁ × {k}`. -/
inductive SigmaCompactUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | tip (k : ℕ)

namespace SigmaCompactUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl
theorem tip_injective : Function.Injective tip := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace SigmaCompactUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      ∀ k : ℕ, tip k ∈ U → {α : OmegaOne | core (α, k) ∉ U}.Finite)
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun k hk ↦ ?_⟩
          have hsub : {α : OmegaOne | core (α, k) ∉ U₁ ∩ U₂} ⊆
              {α : OmegaOne | core (α, k) ∉ U₁} ∪ {α : OmegaOne | core (α, k) ∉ U₂} :=
            fun α hα ↦ by
              by_cases h1 : core (α, k) ∈ U₁
              · exact Or.inr fun h2 ↦ hα ⟨h1, h2⟩
              · exact Or.inl h1
          exact ((hf₁ k hk.1).union (hf₂ k hk.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩,
          fun k ⟨V, hVS, hkV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hkV.elim
        · exact (hfV k hkV).subset fun α hα hαV ↦ hα ⟨V, hVS, hαV⟩

instance : Nonempty SigmaCompactUniformUltrafilterOmegaOne := ⟨tip 0⟩
instance nontrivial : Nontrivial SigmaCompactUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), tip 0, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | tip m =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun k _ ↦ by
        have : {α : OmegaOne | core (α, k) ∉ ({tip m}ᶜ : Set _)} = ∅ := by ext α; simp only [
            mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true, not_true_eq_false,
            ofPred_false, mem_empty_iff_false]
        rw [this]; exact finite_empty⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set SigmaCompactUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, core.injEq]
    refine Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p), fun k _ ↦ ?_⟩
    exact (finite_singleton p.1).subset fun α hα ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hα
      exact congrArg Prod.fst (core_injective hα)

instance preirreducibleSpace : PreirreducibleSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace SigmaCompactUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space SigmaCompactUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set SigmaCompactUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    -- Separate `x` from `y` if `x = core p`; if `P ⊆ range tip`, `range tip` is discrete!
    by_cases hcore : ∃ p, core p ∈ P
    · obtain ⟨p, hpP⟩ := hcore
      obtain ⟨w, hwP, hwp⟩ := Set.Nontrivial.exists_ne hPn' (core p)
      let U : Set SigmaCompactUniformUltrafilterOmegaOne := insert (core p) (core '' (core ⁻¹' Pᶜ))
      let V : Set SigmaCompactUniformUltrafilterOmegaOne := {core p}ᶜ
      have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun q hq ↦ Or.inr ⟨q, hq, rfl⟩,
        fun k hk ↦ by rcases hk with h | ⟨_, _, h⟩ <;> cases h⟩
      have hVo : IsOpen V := isClosed_singleton.isOpen_compl
      have hcov : P ⊆ U ∪ V := fun u _ ↦ by
        by_cases hup : u = core p
        · exact Or.inl (hup ▸ mem_insert _ _)
        · exact Or.inr hup
      obtain ⟨u, huP, huU, hup⟩ := hP U V hUo hVo hcov ⟨core p, hpP, mem_insert _ _⟩ ⟨w, hwP, hwp⟩
      rcases huU with rfl | ⟨q, hqPc, rfl⟩
      · exact hup rfl
      · exact hqPc huP
    · push Not at hcore
      cases x with
      | core p => exact (hcore p hxP).elim
      | tip k =>
        let U : Set SigmaCompactUniformUltrafilterOmegaOne := insert (tip k) (range core)
        let V : Set SigmaCompactUniformUltrafilterOmegaOne := {tip k}ᶜ
        have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
          fun q _ ↦ Or.inr ⟨q, rfl⟩, fun j _ ↦ by
            have : {α : OmegaOne | core (α, j) ∉ U} = ∅ := by
              ext α
              simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
              exact Or.inr ⟨(α, j), rfl⟩
            rw [this]; exact finite_empty⟩
        have hVo : IsOpen V := isClosed_singleton.isOpen_compl
        have hcov : P ⊆ U ∪ V := fun u _ ↦ by
          by_cases huk : u = tip k
          · exact Or.inl (huk ▸ mem_insert _ _)
          · exact Or.inr huk
        obtain ⟨u, huP, huU, huk⟩ :=
          hP U V hUo hVo hcov ⟨tip k, hxP, mem_insert _ _⟩ ⟨y, hyP, hxy.symm⟩
        rcases huU with rfl | ⟨q, rfl⟩
        · exact huk rfl
        · exact hcore q huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem sigmaCompactSpace : SigmaCompactSpace SigmaCompactUniformUltrafilterOmegaOne := by
  refine ⟨fun k ↦ insert (tip k) (range fun α : OmegaOne ↦ core (α, k)), fun k ↦ ?_, ?_⟩
  · refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert (tip k) _))
    rcases hUo i₀ with hEmpty | ⟨_, hfin⟩
    · exact (hEmpty ▸ hi₀).elim
    · have hmiss : {α : OmegaOne | core (α, k) ∉ U i₀}.Finite := hfin k hi₀
      classical
      have hch : ∀ α ∈ {α : OmegaOne | core (α, k) ∉ U i₀}, ∃ i : ι, core (α, k) ∈ U i :=
        fun α _ ↦ mem_iUnion.mp (hcov (Or.inr ⟨α, rfl⟩))
      choose f hf using hch
      refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
        if hα : core (α, k) ∉ U i₀ then f α hα else i₀), ?_⟩
      rintro x (rfl | ⟨α, rfl⟩)
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hα : core (α, k) ∈ U i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
        · refine mem_iUnion₂.mpr ⟨f α hα, Finset.mem_insert_of_mem ?_, hf α hα⟩
          exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr hα, by simp [hα]⟩
  · ext x
    simp only [mem_iUnion, mem_insert_iff, mem_range, mem_univ, iff_true]
    cases x with
    | tip k => exact ⟨k, Or.inl rfl⟩
    | core p => exact ⟨p.2, Or.inr ⟨p.1, rfl⟩⟩

theorem not_compactSpace : ¬CompactSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hc
  let U : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne := fun k ↦ insert (tip k) (range core)
  have hUo : ∀ k, IsOpen (U k) := fun k ↦ Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun q _ ↦ Or.inr ⟨q, rfl⟩, fun j _ ↦ by
      have : {α : OmegaOne | core (α, j) ∉ U k} = ∅ := by
        ext α
        simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
        exact Or.inr ⟨(α, j), rfl⟩
      rw [this]; exact finite_empty⟩
  have hcov : Set.univ ⊆ ⋃ k : ℕ, U k := fun x _ ↦ by
    cases x with
    | tip k => exact mem_iUnion.mpr ⟨k, Or.inl rfl⟩
    | core p => exact mem_iUnion.mpr ⟨0, Or.inr ⟨p, rfl⟩⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  have hN : N ∉ t := fun h ↦ by
    have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
  have hmem := ht (mem_univ (tip N))
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨k, hkt, hkU⟩ := hmem
  rcases hkU with hEq | ⟨_, h⟩
  · exact hN (tip_injective hEq ▸ hkt)
  · cases h

theorem not_separableSpace : ¬SeparableSpace SigmaCompactUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun _ ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨tip 0, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace SigmaCompactUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) (tip 0)
  let U : Set SigmaCompactUniformUltrafilterOmegaOne :=
    core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ {core (⊥, 0)}
  have hUo : IsOpen U :=
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1)
    fun p hp ↦ Or.inl ⟨p, hp, rfl⟩, fun _ hk ↦ by rcases hk with ⟨_, _, h⟩ | h <;> cases h⟩
  have hVo : IsOpen (h '' U) := h.isOpenMap _ hUo
  have h0V : tip 0 ∈ h '' U := ⟨core (⊥, 0), Or.inr rfl, hh⟩
  -- Every point of `range core` has an open neighborhood whose complement is uncountable;
  -- Wait: here `h '' U` misses only finitely many `core (α, 0)`! So `core (α, 0) ∈ h '' U` for
  -- uncountably many `α`, yet `U` meets `range (fun α ↦ core (α, 0))` in only 1 point — no, `h`
  -- can map `core (α, 1)` to `core (α, 0)`! Instead use `K = insert (tip 0) {core (α, 0)}`:
  -- `tip 0` belongs to an uncountable compact set? No, even simpler: in `X`, `range core` is
  -- open and `range tip` is closed discrete; does `core (⊥, 0)` have a neighborhood whose
  -- intersection with EVERY compact set is finite? No!
  -- Actually, EVERY open neighborhood of `tip 0` contains all but finitely many `core (α, 0)`!
  -- Wait: we can just use that `tip 0` is a cluster point of `{core (α, 0) | α}` while NO
  -- `core p` is? No, `core p` might not be, let's check: `{core (α, 0) | α}` is CLOSED in
  -- `range core` (its complement in `range core` is `{x | 1 ≤ x.2} ∈ F`, which is open!), and
  -- its closure in `X` is `{core (α, 0) | α} ∪ {tip 0}` (1 extra point!).
  -- Better: `{tip k | k : ℕ}`? No, even simpler: `tip 0` has NO open neighborhood `W` such that
  -- every compact subset of `W` is finite? Wait: if `W` is open containing `tip 0`, then
  -- `insert (tip 0) (W ∩ {core (α, 0)})` IS an uncountable compact subset of `W`!
  -- Whereas `range core` is an open neighborhood of `core (⊥, 0)` in which EVERY compact subset
  -- is FINITE!!
  -- YES!! CHECK THAT:
  -- 1. In `range core`, every compact subset `K ⊆ range core` is FINITE (same proof: any
  --    countably infinite subset `E ⊆ K` has `(range core \ E) ∪ {e_n}` open, covering `K`!).
  -- 2. Every open neighborhood `V` of `tip 0` contains `insert (tip 0) {core (α, 0) | core (α, 0)
  --    which is UNCOUNTABLE and COMPACT!
  -- Therefore NO homeomorphism can map `core (⊥, 0)` to `tip 0`!!
  have hcomp_core_fin : ∀ K : Set SigmaCompactUniformUltrafilterOmegaOne,
      IsCompact K → K ⊆ range core → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hKinf : K.Infinite := hinf
    have : Infinite K := hKinf.to_subtype
    let e : ℕ → SigmaCompactUniformUltrafilterOmegaOne := fun n ↦ (Infinite.natEmbedding K n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding K).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
    let W : ℕ → Set SigmaCompactUniformUltrafilterOmegaOne :=
      fun n ↦ (range core \ range e) ∪ {e n}
    have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
      have hcnt : (core ⁻¹' range e).Countable := (countable_range e).preimage core_injective
      have hmem : core ⁻¹' W n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
        Filter.mem_of_superset (UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
          (by rw [compl_compl]; exact hcnt)) fun p hp ↦ Or.inl ⟨⟨p, rfl⟩, hp⟩
      exact Or.inr ⟨hmem, fun k hk ↦ by
        rcases hk with ⟨⟨_, h⟩, _⟩ | h
        · cases h
        · obtain ⟨_, h'⟩ := hKsub (heK n); exact (h'.trans h.symm |> fun h'' ↦ by cases h'')⟩
    have hcov : K ⊆ ⋃ n : ℕ, W n := fun x hxK ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl ⟨hKsub hxK, hx⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    obtain ⟨n, hnt, hnW⟩ := by
      have := ht (heK N); simp only [mem_iUnion, exists_prop] at this; exact this
    rcases hnW with ⟨_, hnot⟩ | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  -- Now `V = h '' range core` is an open neighborhood of `tip 0`.
  have hrco : IsOpen (range core) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun p _ ↦ ⟨p, rfl⟩, fun _ ⟨_, h⟩ ↦ by cases h⟩
  have hV'o : IsOpen (h '' range core) := h.isOpenMap _ hrco
  have h0V' : tip 0 ∈ h '' range core := ⟨core (⊥, 0), ⟨_, rfl⟩, hh⟩
  rcases hV'o with hEmpty | ⟨_, hfin0⟩
  · exact (hEmpty ▸ h0V').elim
  · let K : Set SigmaCompactUniformUltrafilterOmegaOne :=
      insert (tip 0) {x | ∃ α : OmegaOne, x = core (α, 0) ∧ core (α, 0) ∈ h '' range core}
    have hKsub : K ⊆ h '' range core := by
      rintro x (rfl | ⟨α, rfl, hmem⟩)
      · exact h0V'
      · exact hmem
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert (tip 0) _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀}.Finite :=
          (hfW 0 hi₀).subset fun _ h ↦ h.2
        classical
        have hch : ∀ α ∈ {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀},
            ∃ i : ι, core (α, 0) ∈ W i := fun α hα ↦ mem_iUnion.mp (hcov hα.1)
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
          if hα : core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀ then f α hα else i₀), ?_⟩
        rintro x (rfl | ⟨α, rfl, hmem⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hα : core (α, 0) ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
          · have hαK : core (α, 0) ∈ K := Or.inr ⟨α, rfl, hmem⟩
            refine mem_iUnion₂.mpr ⟨f α ⟨hαK, hα⟩, Finset.mem_insert_of_mem ?_, hf α ⟨hαK, hα⟩⟩
            exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr ⟨hαK, hα⟩, by simp [hαK, hα]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range core := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa only [Homeomorph.symm_apply_apply, mem_range] using hy
      have hpre_fin := hcomp_core_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp only [mem_image,
          exists_exists_and_eq_and, Homeomorph.apply_symm_apply, exists_eq_right]
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : {α : OmegaOne | core (α, 0) ∈ h '' range core}.Finite := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      refine (hKfin.subset (fun x hx ↦ Or.inr hx)).preimage hinj.injOn |>.subset ?_
      intro α hα; exact ⟨α, rfl, hα⟩
    have huniv_fin : (Set.univ : Set OmegaOne).Finite := by
      have hsub : (Set.univ : Set OmegaOne) ⊆
          {α : OmegaOne | core (α, 0) ∈ h '' range core} ∪
          {α : OmegaOne | core (α, 0) ∉ h '' range core} := fun α _ ↦ em _
      exact (hgood_fin.union (hfin0 0 h0V')).subset hsub
    exact not_countable_omegaOne (Set.countable_univ_iff.mp huniv_fin.countable)

end SigmaCompactUniformUltrafilterOmegaOne

/-! ### 4. `NonHomogeneousUniformUltrafilterOmegaOne` -/

/-- `(ω₁ × ℕ) ⊔ {∞}` where `∞`-neighbourhoods are cofinite on `ω₁ × {0}` (and unconstrained on
`ω₁ × {1}`). -/
inductive NonHomogeneousUniformUltrafilterOmegaOne : Type
  | core (x : UniformUltrafilterOmegaOne)
  | infty

namespace NonHomogeneousUniformUltrafilterOmegaOne

/-- The uniform ultrafilter on `ω₁ × ℕ`. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace NonHomogeneousUniformUltrafilterOmegaOne where
  IsOpen U :=
    U = ∅ ∨ (core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) ∧
      (infty ∈ U → {α : OmegaOne | core (α, 0) ∉ U}.Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          have hsub : {α : OmegaOne | core (α, 0) ∉ U₁ ∩ U₂} ⊆
              {α : OmegaOne | core (α, 0) ∉ U₁} ∪ {α : OmegaOne | core (α, 0) ∉ U₂} :=
            fun α hα ↦ by
              by_cases h1 : core (α, 0) ∈ U₁
              · exact Or.inr fun h2 ↦ hα ⟨h1, h2⟩
              · exact Or.inl h1
          exact ((hf₁ hinf.1).union (hf₂ hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun y hy ↦ ⟨U, hUS, hy⟩,
          fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset fun α hα hαV ↦ hα ⟨V, hVS, hαV⟩

instance : Nonempty NonHomogeneousUniformUltrafilterOmegaOne := ⟨infty⟩
instance nontrivial : Nontrivial NonHomogeneousUniformUltrafilterOmegaOne :=
  ⟨⟨core (⊥, 0), infty, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | core p =>
    have hpre : core ⁻¹' ({core p}ᶜ : Set NonHomogeneousUniformUltrafilterOmegaOne) = {p}ᶜ := by
      ext q; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, core.injEq]
    refine Or.inr ⟨hpre ▸ UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton p), fun _ ↦ ?_⟩
    exact (finite_singleton p.1).subset fun α hα ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hα
      exact congrArg Prod.fst (core_injective hα)

instance preirreducibleSpace : PreirreducibleSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨core p, trivial, hpU, hpV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace NonHomogeneousUniformUltrafilterOmegaOne :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space NonHomogeneousUniformUltrafilterOmegaOne :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set NonHomogeneousUniformUltrafilterOmegaOne} (hP : IsPreconnected P)
      (hPn : P.Nontrivial) : core ⁻¹' P ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    by_contra hnotmem
    have hA : core ⁻¹' Pᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (Ultrafilter.mem_or_compl_mem F (core ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set NonHomogeneousUniformUltrafilterOmegaOne := insert z (core '' (core ⁻¹' Pᶜ))
    let V : Set NonHomogeneousUniformUltrafilterOmegaOne := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun p hp ↦ Or.inr ⟨p, hp, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨p, hpPc, rfl⟩
    · exact huz rfl
    · exact hpPc huP
  obtain ⟨p, hpS, hpT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hpc : IsPreconnected (range core \ D) := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨p, ⟨hpU, hpV⟩, hpDc⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
        exact ⟨core p, ⟨⟨p, rfl⟩, hpDc⟩, hpU, hpV⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hss := hDtd (range core \ D) (fun _ hx ↦ hx.2) hpc
  exact hq (Or.inl (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩).symm)

theorem not_hasDispersionPoint : ¬HasDispersionPoint NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨p, hp⟩; exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

theorem not_lindelofSpace : ¬LindelofSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hl
  let U : OmegaOne → Set NonHomogeneousUniformUltrafilterOmegaOne := fun α ↦
    insert (core (α, 1)) (insert infty (core '' {x : UniformUltrafilterOmegaOne | x.2 ≠ 1}))
  have hUo : ∀ α, IsOpen (U α) := fun α ↦ by
    have hcore : core ⁻¹' U α ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 2) fun p hp ↦
        Or.inr (Or.inr ⟨p, show p.2 ≠ 1 by simp only [mem_ofPred_eq] at hp; omega, rfl⟩)
    refine Or.inr ⟨hcore, fun _ ↦ ?_⟩
    have : {β : OmegaOne | core (β, 0) ∉ U α} = ∅ := by
      ext β
      simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_not]
      exact Or.inr (Or.inr ⟨(β, 0), show (0 : ℕ) ≠ 1 by decide, rfl⟩)
    rw [this]; exact finite_empty
  have hcov : Set.univ ⊆ ⋃ α : OmegaOne, U α := fun x _ ↦ by
    cases x with
    | infty => exact mem_iUnion.mpr ⟨⊥, Or.inr (Or.inl rfl)⟩
    | core p =>
      by_cases h1 : p.2 = 1
      · exact mem_iUnion.mpr ⟨p.1, Or.inl (by cases p; dsimp at h1; subst h1; rfl)⟩
      · exact mem_iUnion.mpr ⟨⊥, Or.inr (Or.inr ⟨p, h1, rfl⟩)⟩
  obtain ⟨t, htcnt, htcov⟩ := hl.isLindelof_univ.elim_countable_subcover U hUo hcov
  have huniv : t = Set.univ := by
    ext α; simp only [mem_univ, iff_true]
    have hmem := htcov (mem_univ (core (α, 1)))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    rcases hαβ with hEq | hInf | ⟨p, hp, hpeq⟩
    · have heq : α = β := congrArg Prod.fst (core_injective hEq)
      exact heq ▸ hβt
    · cases hInf
    · exact (hp (show p.2 = 1 from congrArg Prod.snd (core_injective hpeq))).elim
  exact not_countable_omegaOne (Set.countable_univ_iff.mp (huniv ▸ htcnt))

theorem not_separableSpace : ¬SeparableSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  rintro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  have hUo : IsOpen (core '' (core ⁻¹' Dᶜ)) :=
    Or.inr ⟨Filter.mem_of_superset hDc fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ := hDdense.exists_mem_open hUo ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

theorem not_baireSpace : ¬BaireSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hb
  let D : ℕ → Set NonHomogeneousUniformUltrafilterOmegaOne :=
    fun n ↦ core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2}
  have hDo : ∀ n, IsOpen (D n) := fun n ↦
    Or.inr ⟨Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n)
      fun p hp ↦ ⟨p, hp, rfl⟩, fun ⟨_, _, h⟩ ↦ by cases h⟩
  have hDd : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · obtain ⟨p, hpU, hpn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core p, hpU, p, hpn, rfl⟩
  have hdense := hb.baire_property D hDo hDd
  obtain ⟨z, hzI, -⟩ := hdense.exists_mem_open isOpen_univ ⟨infty, trivial⟩
  obtain ⟨p, -, rfl⟩ := mem_iInter.mp hzI 0
  obtain ⟨q, hq, hqp⟩ := mem_iInter.mp hzI (p.2 + 1)
  have heq := congrArg Prod.snd (core_injective hqp)
  dsimp at hq heq; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace NonHomogeneousUniformUltrafilterOmegaOne := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (core (⊥, 0)) infty
  -- Every compact subset of `range core` is finite, whereas every open neighborhood of `infty`
  -- contains an uncountable compact subset `insert infty (V ∩ {core (α, 0)})`.
  have hcomp_core_fin : ∀ K : Set NonHomogeneousUniformUltrafilterOmegaOne,
      IsCompact K → K ⊆ range core → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hKinf : K.Infinite := hinf
    have : Infinite K := hKinf.to_subtype
    let e : ℕ → NonHomogeneousUniformUltrafilterOmegaOne := fun n ↦ (Infinite.natEmbedding K n).val
    have he_inj : Function.Injective e := fun _ _ h ↦
      (Infinite.natEmbedding K).injective (Subtype.ext h)
    have heK : ∀ n, e n ∈ K := fun n ↦ (Infinite.natEmbedding K n).property
    let W : ℕ → Set NonHomogeneousUniformUltrafilterOmegaOne :=
      fun n ↦ (range core \ range e) ∪ {e n}
    have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
      have hcnt : (core ⁻¹' range e).Countable := (countable_range e).preimage core_injective
      have hmem : core ⁻¹' W n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
        Filter.mem_of_superset (UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
          (by rw [compl_compl]; exact hcnt)) fun p hp ↦ Or.inl ⟨⟨p, rfl⟩, hp⟩
      exact Or.inr ⟨hmem, fun hinf ↦ by
        rcases hinf with ⟨⟨_, h⟩, _⟩ | h
        · cases h
        · obtain ⟨_, h'⟩ := hKsub (heK n); exact (h'.trans h.symm |> fun h'' ↦ by cases h'')⟩
    have hcov : K ⊆ ⋃ n : ℕ, W n := fun x hxK ↦ by
      by_cases hx : x ∈ range e
      · obtain ⟨n, rfl⟩ := hx; exact mem_iUnion.mpr ⟨n, Or.inr rfl⟩
      · exact mem_iUnion.mpr ⟨0, Or.inl ⟨hKsub hxK, hx⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    let N : ℕ := t.sup id + 1
    have hN : N ∉ t := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    obtain ⟨n, hnt, hnW⟩ := by
      have := ht (heK N); simp only [mem_iUnion, exists_prop] at this; exact this
    rcases hnW with ⟨_, hnot⟩ | heq
    · exact hnot (mem_range_self N)
    · exact hN (he_inj heq ▸ hnt)
  have hrco : IsOpen (range core) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun p _ ↦ ⟨p, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
  have hVo : IsOpen (h '' range core) := h.isOpenMap _ hrco
  have hinfV : infty ∈ h '' range core := ⟨core (⊥, 0), ⟨_, rfl⟩, hh⟩
  rcases hVo with hEmpty | ⟨_, hfin0⟩
  · exact (hEmpty ▸ hinfV).elim
  · let K : Set NonHomogeneousUniformUltrafilterOmegaOne :=
      insert infty {x | ∃ α : OmegaOne, x = core (α, 0) ∧ core (α, 0) ∈ h '' range core}
    have hKsub : K ⊆ h '' range core := by
      rintro x (rfl | ⟨α, rfl, hmem⟩)
      · exact hinfV
      · exact hmem
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀}.Finite :=
          (hfW hi₀).subset fun _ h ↦ h.2
        classical
        have hch : ∀ α ∈ {α : OmegaOne | core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀},
            ∃ i : ι, core (α, 0) ∈ W i := fun α hα ↦ mem_iUnion.mp (hcov hα.1)
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun α ↦
          if hα : core (α, 0) ∈ K ∧ core (α, 0) ∉ W i₀ then f α hα else i₀), ?_⟩
        rintro x (rfl | ⟨α, rfl, hmem⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hα : core (α, 0) ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hα⟩
          · have hαK : core (α, 0) ∈ K := Or.inr ⟨α, rfl, hmem⟩
            refine mem_iUnion₂.mpr ⟨f α ⟨hαK, hα⟩, Finset.mem_insert_of_mem ?_, hf α ⟨hαK, hα⟩⟩
            exact Finset.mem_image.mpr ⟨α, hmiss.mem_toFinset.mpr ⟨hαK, hα⟩, by simp [hαK, hα]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range core := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa only [Homeomorph.symm_apply_apply, mem_range] using hy
      have hpre_fin := hcomp_core_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp only [mem_image,
          exists_exists_and_eq_and, Homeomorph.apply_symm_apply, exists_eq_right]
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : {α : OmegaOne | core (α, 0) ∈ h '' range core}.Finite := by
      have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
        fun _ _ h ↦ congrArg Prod.fst (core_injective h)
      refine (hKfin.subset (fun x hx ↦ Or.inr hx)).preimage hinj.injOn |>.subset ?_
      intro α hα; exact ⟨α, rfl, hα⟩
    have huniv_fin : (Set.univ : Set OmegaOne).Finite := by
      have hsub : (Set.univ : Set OmegaOne) ⊆
          {α : OmegaOne | core (α, 0) ∈ h '' range core} ∪
          {α : OmegaOne | core (α, 0) ∉ h '' range core} := fun α _ ↦ em _
      exact (hgood_fin.union (hfin0 hinfV)).subset hsub
    exact not_countable_omegaOne (Set.countable_univ_iff.mp huniv_fin.countable)

end NonHomogeneousUniformUltrafilterOmegaOne

/-! ### 5. `UltrafilterBaireExtension` -/

/-- `ℕ ⊔ (ℕ → ℕ)` with `hyperfilter ℕ` on `ℕ` and the product topology on `ℕ → ℕ`. -/
inductive UltrafilterBaireExtension : Type
  | nat (n : ℕ)
  | seq (f : ℕ → ℕ)

namespace UltrafilterBaireExtension

theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl
theorem seq_injective : Function.Injective seq := fun _ _ h ↦ by cases h; rfl

instance instTopologicalSpace : TopologicalSpace UltrafilterBaireExtension where
  IsOpen U :=
    U = ∅ ∨ (nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) ∧ IsOpen (seq ⁻¹' U))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, isOpen_univ⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hs₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hs₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · exact Or.inr ⟨Filter.inter_mem hu₁ hu₂, hs₁.inter hs₂⟩
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun n hn ↦ ⟨U, hUS, hn⟩, ?_⟩
        rw [preimage_sUnion]
        refine isOpen_biUnion fun V hVS ↦ ?_
        rcases hS V hVS with rfl | ⟨_, hsV⟩
        · exact isOpen_empty
        · exact hsV

instance : Nonempty UltrafilterBaireExtension := ⟨nat 0⟩
instance nontrivial : Nontrivial UltrafilterBaireExtension :=
  ⟨⟨nat 0, nat 1, fun h ↦ by cases h⟩⟩

instance t1Space : T1Space UltrafilterBaireExtension := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | nat m =>
    have hnat : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterBaireExtension) = {m}ᶜ := by ext n; simp only [
        preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, nat.injEq]
    have hseq : seq ⁻¹' ({nat m}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext f; simp
    exact Or.inr ⟨hnat ▸ hyperfilter_le_cofinite (mem_cofinite.mpr (by simp)), hseq ▸ isOpen_univ⟩
  | seq f₀ =>
    have hnat : nat ⁻¹' ({seq f₀}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext n; simp
    have hseq : seq ⁻¹' ({seq f₀}ᶜ : Set UltrafilterBaireExtension) = {f₀}ᶜ := by ext f; simp only [
        preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, seq.injEq]
    exact Or.inr ⟨hnat ▸ Filter.univ_mem, hseq ▸ isClosed_singleton.isOpen_compl⟩

instance preirreducibleSpace : PreirreducibleSpace UltrafilterBaireExtension := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨nat n, trivial, hnU, hnV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterBaireExtension :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space UltrafilterBaireExtension :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace UltrafilterBaireExtension := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set UltrafilterBaireExtension} (hP : IsPreconnected P) (hPn : P.Nontrivial) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hA : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    by_cases hnat : ∃ n, nat n ∈ P
    · obtain ⟨n, hnP⟩ := hnat
      obtain ⟨w, hwP, hwn⟩ := Set.Nontrivial.exists_ne hPn (nat n)
      let U : Set UltrafilterBaireExtension := insert (nat n) (nat '' (nat ⁻¹' Pᶜ))
      let V : Set UltrafilterBaireExtension := {nat n}ᶜ
      have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun k hk ↦ Or.inr ⟨k, hk, rfl⟩,
        by
          have : seq ⁻¹' U = ∅ := by ext f; simp only [preimage_compl, mem_preimage,
              mem_insert_iff, reduceCtorEq, mem_image, mem_compl_iff, and_false, exists_const,
              or_self, mem_empty_iff_false, U]
          rw [this]; exact isOpen_empty⟩
      have hVo : IsOpen V := isClosed_singleton.isOpen_compl
      have hcov : P ⊆ U ∪ V := fun u _ ↦ by
        by_cases hun : u = nat n
        · exact Or.inl (hun ▸ mem_insert _ _)
        · exact Or.inr hun
      obtain ⟨u, huP, huU, hun⟩ := hP U V hUo hVo hcov ⟨nat n, hnP, mem_insert _ _⟩ ⟨w, hwP, hwn⟩
      rcases huU with rfl | ⟨k, hkPc, rfl⟩
      · exact hun rfl
      · exact hkPc huP
    · push Not at hnat
      obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
      cases x with
      | nat n => exact (hnat n hxP).elim
      | seq f =>
        cases y with
        | nat m => exact (hnat m hyP).elim
        | seq g =>
          have hfg : f ≠ g := fun h ↦ hxy (congrArg seq h)
          have hex : ∃ k, f k ≠ g k := by
            by_contra hall; push Not at hall; exact hfg (funext hall)
          obtain ⟨k, hk⟩ := hex
          let W : Set (ℕ → ℕ) := (fun h : ℕ → ℕ ↦ h k) ⁻¹' {f k}
          have hWo : IsOpen W := (isOpen_discrete {f k}).preimage (continuous_apply k)
          have hWco : IsOpen Wᶜ :=
            isOpen_compl_iff.mpr ((isClosed_discrete {f k}).preimage (continuous_apply k))
          let U : Set UltrafilterBaireExtension := nat '' (nat ⁻¹' Pᶜ) ∪ seq '' W
          let V : Set UltrafilterBaireExtension := nat '' (nat ⁻¹' Pᶜ) ∪ seq '' Wᶜ
          have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hA fun m hm ↦ Or.inl ⟨m, hm, rfl⟩,
            by
              have : seq ⁻¹' U = W := by ext h; simp only [preimage_compl, preimage_union,
                  mem_union, mem_preimage, mem_image, mem_compl_iff, reduceCtorEq, and_false,
                  exists_const, seq.injEq, exists_eq_right, false_or, U]
              rw [this]; exact hWo⟩
          have hVo : IsOpen V := Or.inr ⟨Filter.mem_of_superset hA fun m hm ↦ Or.inl ⟨m, hm, rfl⟩,
            by
              have : seq ⁻¹' V = Wᶜ := by ext h; simp only [preimage_compl, preimage_union,
                  mem_union, mem_preimage, mem_image, mem_compl_iff, reduceCtorEq, and_false,
                  exists_const, seq.injEq, exists_eq_right, false_or, V]
              rw [this]; exact hWco⟩
          have hcov : P ⊆ U ∪ V := fun u huP ↦ by
            cases u with
            | nat m => exact (hnat m huP).elim
            | seq h =>
              by_cases hh : h ∈ W
              · exact Or.inl (Or.inr ⟨h, hh, rfl⟩)
              · exact Or.inr (Or.inr ⟨h, hh, rfl⟩)
          obtain ⟨u, huP, huU, huV⟩ := hP U V hUo hVo hcov
            ⟨seq f, hxP, Or.inr ⟨f, rfl, rfl⟩⟩ ⟨seq g, hyP, Or.inr ⟨g, Ne.symm hk, rfl⟩⟩
          cases u with
          | nat m => exact hnat m huP
          | seq h =>
            rcases huU with ⟨_, _, hh⟩ | ⟨h₁, hh₁, hEq₁⟩
            · cases hh
            · rcases huV with ⟨_, _, hh⟩ | ⟨h₂, hh₂, hEq₂⟩
              · cases hh
              · exact hh₂ ((seq_injective hEq₂).trans (seq_injective hEq₁).symm ▸ hh₁)
  obtain ⟨n, hnS, hnT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hnS hnT

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterBaireExtension := by
  rintro ⟨p, hp⟩
  let A : Set UltrafilterBaireExtension := range nat \ {p}
  have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterBaireExtension) ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat q =>
      have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterBaireExtension) = {q}ᶜ := by ext n; simp only [
          preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, nat.injEq]
      rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | seq f =>
      have : nat ⁻¹' ({seq f}ᶜ : Set UltrafilterBaireExtension) = Set.univ := by ext n; simp only [
          preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
          not_false_eq_true, mem_univ]
      rw [this]; exact Filter.univ_mem
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hne
  obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hne
    (hyperfilter_le_cofinite (mem_cofinite.mpr (by rw [compl_compl]; exact finite_singleton m))))
  have hss := hp A (fun _ hx ↦ hx.2) hApc
  exact hk2 (nat_injective (hss ⟨⟨m, rfl⟩, hm⟩ ⟨⟨k, rfl⟩, hk1⟩).symm)

theorem separableSpace : SeparableSpace UltrafilterBaireExtension := by
  refine ⟨⟨range nat, countable_range nat, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · obtain ⟨n, hnU⟩ := Filter.nonempty_of_mem hU
    exact ⟨nat n, hnU, ⟨n, rfl⟩⟩

theorem lindelofSpace : LindelofSpace UltrafilterBaireExtension := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  -- `seq ⁻¹' U i` is an open cover of the second-countable (hence Lindelöf) space `ℕ → ℕ`.
  have hseq_o : ∀ i, IsOpen (seq ⁻¹' U i) := fun i ↦ by
    rcases hUo i with hE | ⟨_, hs⟩
    · rw [hE, preimage_empty]; exact isOpen_empty
    · exact hs
  have hseq_cov : Set.univ ⊆ ⋃ i, seq ⁻¹' U i := fun f _ ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (seq f)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨t₁, ht₁c, ht₁cov⟩ := isLindelof_univ.elim_countable_subcover _ hseq_o hseq_cov
  have hch : ∀ n : ℕ, ∃ i : ι, nat n ∈ U i := fun n ↦ mem_iUnion.mp (hcov (mem_univ (nat n)))
  choose g hg using hch
  refine ⟨t₁ ∪ range g, ht₁c.union (countable_range g), fun x _ ↦ ?_⟩
  cases x with
  | nat n => exact mem_iUnion₂.mpr ⟨g n, Or.inr ⟨n, rfl⟩, hg n⟩
  | seq f =>
    obtain ⟨i, hi, hfi⟩ := by
      have := ht₁cov (mem_univ f); simp only [mem_iUnion, exists_prop] at this; exact this
    exact mem_iUnion₂.mpr ⟨i, Or.inl hi, hfi⟩

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UltrafilterBaireExtension := by
  intro hsc
  -- `seq` is a closed embedding of `ℕ → ℕ`, which is not σ-compact (diagonalize on coordinate `n`).
  have hcont_seq : Continuous seq := continuous_def.mpr fun U hUo ↦ by
    rcases hUo with rfl | ⟨_, hs⟩
    · exact isOpen_empty
    · exact hs
  have hclosed_seq : IsClosed (range seq) := by
    rw [← isOpen_compl_iff]
    have hpre : (range seq)ᶜ = range nat := by
      ext x; cases x with
      | nat n => simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_const,
          not_false_eq_true, nat.injEq, exists_eq]
      | seq f => simp only [mem_compl_iff, mem_range, seq.injEq, exists_eq, not_true_eq_false,
          reduceCtorEq, exists_const]
    rw [hpre]
    exact Or.inr ⟨Filter.mem_of_superset Filter.univ_mem fun n _ ↦ ⟨n, rfl⟩,
      by
        have : seq ⁻¹' range nat = ∅ := by ext f; simp only [mem_preimage, mem_range, reduceCtorEq,
            exists_const, mem_empty_iff_false]
        rw [this]; exact isOpen_empty⟩
  have hseq_comp : ∀ K : Set UltrafilterBaireExtension, IsCompact K → IsCompact (seq ⁻¹' K) := by
    intro K hK
    have hK' : IsCompact (K ∩ range seq) := hK.inter_right hclosed_seq
    refine isCompact_iff_finite_subcover.mpr fun {ι} V hVo hcov ↦ ?_
    let W : ι → Set UltrafilterBaireExtension := fun i ↦ range nat ∪ seq '' V i
    have hWo : ∀ i, IsOpen (W i) := fun i ↦ Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
      fun n _ ↦ Or.inl ⟨n, rfl⟩, by
        have : seq ⁻¹' W i = V i := by ext f; simp only [preimage_union, mem_union, mem_preimage,
            mem_range, reduceCtorEq, exists_const, mem_image, seq.injEq, exists_eq_right, false_or,
            W]
        rw [this]; exact hVo i⟩
    have hWcov : K ∩ range seq ⊆ ⋃ i, W i := by
      rintro _ ⟨hxK, ⟨f, rfl⟩⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hxK)
      exact mem_iUnion.mpr ⟨i, Or.inr ⟨f, hi, rfl⟩⟩
    obtain ⟨t, ht⟩ := hK'.elim_finite_subcover W hWo hWcov
    refine ⟨t, fun f hf ↦ ?_⟩
    have hmem := ht ⟨hf, ⟨f, rfl⟩⟩
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨i, hit, hiW⟩ := hmem
    rcases hiW with ⟨_, h⟩ | ⟨g, hg, hfg⟩
    · cases h
    · exact mem_iUnion₂.mpr ⟨i, hit, seq_injective hfg ▸ hg⟩
  have hbdd : ∀ n : ℕ, ∃ M : ℕ, ∀ f ∈ seq ⁻¹' compactCovering UltrafilterBaireExtension n,
      f n ≤ M := by
    intro n
    have hK : IsCompact ((fun f : ℕ → ℕ ↦ f n) '' (seq ⁻¹' compactCovering _ n)) :=
      (hseq_comp _ (isCompact_compactCovering _ n)).image (continuous_apply n)
    have hfin : ((fun f : ℕ → ℕ ↦ f n) '' (seq ⁻¹' compactCovering _ n)).Finite :=
      hK.finite_of_discrete
    refine ⟨hfin.toFinset.sup id, fun f hf ↦ ?_⟩
    exact Finset.le_sup (f := id) (hfin.mem_toFinset.mpr ⟨f, hf, rfl⟩)
  choose M hM using hbdd
  let f : ℕ → ℕ := fun n ↦ M n + 1
  have hf : seq f ∈ ⋃ n, compactCovering UltrafilterBaireExtension n := by
    rw [iUnion_compactCovering]; exact mem_univ _
  obtain ⟨n, hn⟩ := mem_iUnion.mp hf
  have hle := hM n f hn
  dsimp [f] at hle; omega

theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterBaireExtension := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (nat 0) (seq fun _ ↦ 0)
  have hrco : IsOpen (range nat) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun n _ ↦ ⟨n, rfl⟩, by
      have : seq ⁻¹' range nat = ∅ := by ext f; simp only [mem_preimage, mem_range, reduceCtorEq,
          exists_const, mem_empty_iff_false]
      rw [this]; exact isOpen_empty⟩
  have hVo : IsOpen (h '' range nat) := h.isOpenMap _ hrco
  have h0V : seq (fun _ ↦ 0) ∈ h '' range nat := ⟨nat 0, ⟨0, rfl⟩, hh⟩
  rcases hVo with hE | ⟨_, hseq_o⟩
  · exact (hE ▸ h0V).elim
  · have hVcnt : (h '' range nat).Countable := (countable_range nat).image h
    have hseq_cnt : (seq ⁻¹' (h '' range nat)).Countable := hVcnt.preimage seq_injective
    rw [isOpen_pi_iff] at hseq_o
    obtain ⟨I, u, hu, hsub⟩ := hseq_o (fun _ ↦ 0) h0V
    let N : ℕ := I.sup id + 1
    have hN : N ∉ I := fun h ↦ by
      have := Finset.le_sup (f := id) h; dsimp [id] at this; omega
    let emb : (ℕ → Bool) → (ℕ → ℕ) :=
      fun c k ↦ if k < N then 0 else if c (k - N) then 1 else 0
    have hemb_inj : Function.Injective emb := fun c₁ c₂ heq ↦ funext fun k ↦ by
      have hval := congrFun heq (k + N)
      have hnotlt : ¬(k + N < N) := by omega
      simp only [emb, hnotlt, ↓reduceIte, Nat.add_sub_cancel] at hval
      cases hc1 : c₁ k <;> cases hc2 : c₂ k <;> simp [hc1, hc2] at hval ⊢
    have hemb_mem : ∀ c, emb c ∈ seq ⁻¹' (h '' range nat) := fun c ↦ hsub fun i hi ↦ by
      have hilt : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      simpa only [hilt, ↓reduceIte, emb] using (hu i hi).2
    have hcntB : Countable (ℕ → Bool) := by
      have : Countable (seq ⁻¹' (h '' range nat) : Set _) := hseq_cnt.to_subtype
      exact Function.Injective.countable
        (f := fun c ↦ (⟨emb c, hemb_mem c⟩ : (seq ⁻¹' (h '' range nat) : Set _)))
        (fun _ _ heq ↦ hemb_inj (congrArg Subtype.val heq))
    have hlt : ℵ₀ < #(ℕ → Bool) := by
      rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id]
      exact Cardinal.cantor ℵ₀
    exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcntB)

end UltrafilterBaireExtension

/-! ### 6. `UltrafilterHalfCompactExtension` -/

/-- `ℕ ⊔ {∞}` with `hyperfilter ℕ` on `ℕ` and `∞`-neighbourhoods cofinite on one infinite half of
the complement of a fixed `hyperfilter ℕ`-set. -/
inductive UltrafilterHalfCompactExtension : Type
  | nat (n : ℕ)
  | infty

namespace UltrafilterHalfCompactExtension

theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl

/-- Partition `ℕ` into three infinite sets, picking `E ∈ hyperfilter ℕ` and two disjoint infinite
subsets `A, B ⊆ Eᶜ`. -/
theorem exists_split :
    ∃ (E A B : Set ℕ), E ∈ (hyperfilter ℕ : Filter ℕ) ∧ Disjoint E A ∧ Disjoint E B ∧
      Disjoint A B ∧ A.Infinite ∧ B.Infinite := by
  let evens : Set ℕ := {n | n % 2 = 0}
  rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) evens with hE | hO
  · refine ⟨evens, {n | n % 4 = 1}, {n | n % 4 = 3}, hE, ?_, ?_, ?_, ?_, ?_⟩
    · rw [disjoint_left]; intro n h1 h2; simp only [evens, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [evens, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [mem_ofPred_eq] at h1 h2; omega
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 1)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 3)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
  · refine ⟨evensᶜ, {n | n % 4 = 0}, {n | n % 4 = 2}, hO, ?_, ?_, ?_, ?_, ?_⟩
    · rw [disjoint_left]; intro n h1 h2;
          simp only [evens, mem_compl_iff, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2;
          simp only [evens, mem_compl_iff, mem_ofPred_eq] at h1 h2; omega
    · rw [disjoint_left]; intro n h1 h2; simp only [mem_ofPred_eq] at h1 h2; omega
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)
    · exact infinite_of_injective_forall_mem (f := fun k ↦ 4 * k + 2)
        (fun _ _ h ↦ by dsimp at h; omega) (fun k ↦ by simp only [mem_ofPred_eq]; omega)

/-- Fixed `hyperfilter ℕ`-large set `E`. -/
def E : Set ℕ := exists_split.choose
/-- First infinite half `A ⊆ Eᶜ` (constrained at `∞`). -/
def A : Set ℕ := exists_split.choose_spec.choose
/-- Second infinite half `B ⊆ Eᶜ` (unconstrained at `∞`). -/
def B : Set ℕ := exists_split.choose_spec.choose_spec.choose

private theorem E_mem : E ∈ (hyperfilter ℕ : Filter ℕ) :=
  exists_split.choose_spec.choose_spec.choose_spec.1
private theorem E_disj_A : Disjoint E A :=
  exists_split.choose_spec.choose_spec.choose_spec.2.1
private theorem E_disj_B : Disjoint E B :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.1
private theorem A_disj_B : Disjoint A B :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.1
private theorem A_inf : A.Infinite :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.2.1
private theorem B_inf : B.Infinite :=
  exists_split.choose_spec.choose_spec.choose_spec.2.2.2.2.2

instance instTopologicalSpace : TopologicalSpace UltrafilterHalfCompactExtension where
  IsOpen U :=
    U = ∅ ∨ (nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) ∧
      (infty ∈ U → (A \ nat ⁻¹' U).Finite))
  isOpen_univ := Or.inr ⟨Filter.univ_mem, fun _ ↦ by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    by_cases hemp : U₁ ∩ U₂ = ∅
    · exact Or.inl hemp
    · rcases h₁ with rfl | ⟨hu₁, hf₁⟩
      · simp only [empty_subset, inf_of_le_left, not_true_eq_false] at hemp
      · rcases h₂ with rfl | ⟨hu₂, hf₂⟩
        · simp only [empty_subset, inf_of_le_right, not_true_eq_false] at hemp
        · refine Or.inr ⟨Filter.inter_mem hu₁ hu₂, fun hinf ↦ ?_⟩
          have hsub : A \ nat ⁻¹' (U₁ ∩ U₂) ⊆ (A \ nat ⁻¹' U₁) ∪ (A \ nat ⁻¹' U₂) := by
            intro n ⟨hnA, hn⟩
            by_cases h1 : nat n ∈ U₁
            · exact Or.inr ⟨hnA, fun h2 ↦ hn ⟨h1, h2⟩⟩
            · exact Or.inl ⟨hnA, h1⟩
          exact ((hf₁ hinf.1).union (hf₂ hinf.2)).subset hsub
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨x, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | ⟨huU, _⟩
      · exact hxU.elim
      · refine Or.inr ⟨Filter.mem_of_superset huU fun n hn ↦ ⟨U, hUS, hn⟩,
          fun ⟨V, hVS, hinfV⟩ ↦ ?_⟩
        rcases hS V hVS with rfl | ⟨_, hfV⟩
        · exact hinfV.elim
        · exact (hfV hinfV).subset fun n ⟨hnA, hn⟩ ↦ ⟨hnA, fun hV ↦ hn ⟨V, hVS, hV⟩⟩

instance : Nonempty UltrafilterHalfCompactExtension := ⟨infty⟩
instance nontrivial : Nontrivial UltrafilterHalfCompactExtension :=
  ⟨⟨nat 0, infty, fun h ↦ by cases h⟩⟩

instance : Countable UltrafilterHalfCompactExtension := by
  let f : UltrafilterHalfCompactExtension → Option ℕ
    | nat n => some n
    | infty => none
  exact Function.Injective.countable (f := f) fun a b h ↦ by
    cases a <;> cases b <;> simp only [f, Option.some.injEq, reduceCtorEq] at h ⊢
    exact congrArg nat h

instance t1Space : T1Space UltrafilterHalfCompactExtension := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | infty =>
    refine Or.inr ⟨Filter.mem_of_superset Filter.univ_mem (fun _ _ h ↦ by cases h),
      fun h ↦ (h rfl).elim⟩
  | nat m =>
    have hpre : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterHalfCompactExtension) = {m}ᶜ := by ext n; simp
    refine Or.inr ⟨hpre ▸ hyperfilter_le_cofinite (mem_cofinite.mpr (by simp)), fun _ ↦ ?_⟩
    exact (finite_singleton m).subset fun n ⟨_, hn⟩ ↦ by simpa only [mem_singleton_iff, hpre,
        mem_compl_iff, Decidable.not_not] using hn

instance preirreducibleSpace : PreirreducibleSpace UltrafilterHalfCompactExtension := by
  refine ⟨fun U V hUo hVo ⟨_, _, hxU⟩ ⟨_, _, hyV⟩ ↦ ?_⟩
  rcases hUo with rfl | ⟨hU, _⟩
  · exact hxU.elim
  · rcases hVo with rfl | ⟨hV, _⟩
    · exact hyV.elim
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact ⟨nat n, trivial, hnU, hnV⟩

theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterHalfCompactExtension :=
  locallyConnectedSpace_of_preirreducible

theorem not_t2Space : ¬T2Space UltrafilterHalfCompactExtension :=
  not_t2Space_of_preirreducible

theorem biconnectedSpace : BiconnectedSpace UltrafilterHalfCompactExtension := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot; push Not at hnot
  have hmem {P : Set UltrafilterHalfCompactExtension} (hP : IsPreconnected P) (hPn : P.Nontrivial) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hAc : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    have hPn' := hPn
    obtain ⟨x, hxP, y, hyP, hxy⟩ := hPn
    have hex : ∃ z ∈ P, z ≠ infty := by
      by_cases hxi : x = infty
      · exact ⟨y, hyP, fun hyi ↦ hxy (hxi.trans hyi.symm)⟩
      · exact ⟨x, hxP, hxi⟩
    obtain ⟨z, hzP, hzi⟩ := hex
    obtain ⟨w, hwP, hwz⟩ := Set.Nontrivial.exists_ne hPn' z
    let U : Set UltrafilterHalfCompactExtension := insert z (nat '' (nat ⁻¹' Pᶜ))
    let V : Set UltrafilterHalfCompactExtension := {z}ᶜ
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hAc fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
      fun hinf ↦ match hinf with | Or.inl h => (hzi h.symm).elim | Or.inr ⟨_, _, h⟩ => by cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun u _ ↦ by
      by_cases huz : u = z
      · exact Or.inl (huz ▸ mem_insert z _)
      · exact Or.inr huz
    obtain ⟨u, huP, huU, huz⟩ := hP U V hUo hVo hcov ⟨z, hzP, mem_insert z _⟩ ⟨w, hwP, hwz⟩
    rcases huU with rfl | ⟨n, hnPc, rfl⟩
    · exact huz rfl
    · exact hnPc huP
  obtain ⟨n, hnS, hnT⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hmem hS hnot.1) (hmem hT hnot.2))
  exact disjoint_left.mp hdisj hnS hnT

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterHalfCompactExtension := by
  rintro ⟨p, hp⟩
  let S : Set UltrafilterHalfCompactExtension := range nat \ {p}
  have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterHalfCompactExtension) ∈ (hyperfilter ℕ : Filter ℕ) := by
    cases p with
    | nat q =>
      have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterHalfCompactExtension) = {q}ᶜ := by ext n; simp
      rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | infty =>
      have : nat ⁻¹' ({infty}ᶜ : Set UltrafilterHalfCompactExtension) = Set.univ := by ext n; simp
      rw [this]; exact Filter.univ_mem
  have hSpc : IsPreconnected S := by
    intro U V hUo hVo _ ⟨_, _, hxU⟩ ⟨_, _, hyV⟩
    rcases hUo with rfl | ⟨hU, _⟩
    · exact hxU.elim
    · rcases hVo with rfl | ⟨hV, _⟩
      · exact hyV.elim
      · obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hne
  obtain ⟨k, hk1, hk2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hne
    (hyperfilter_le_cofinite (mem_cofinite.mpr (by rw [compl_compl]; exact finite_singleton m))))
  have hss := hp S (fun _ hx ↦ hx.2) hSpc
  exact hk2 (nat_injective (hss ⟨⟨m, rfl⟩, hm⟩ ⟨⟨k, rfl⟩, hk1⟩).symm)

theorem not_compactSpace : ¬CompactSpace UltrafilterHalfCompactExtension := by
  intro hc
  let U : B → Set UltrafilterHalfCompactExtension :=
    fun b ↦ insert (nat b.val) (insert infty (nat '' Bᶜ))
  have hUo : ∀ b : B, IsOpen (U b) := fun b ↦ by
    have hEsub : E ⊆ Bᶜ := fun _ hnE hnB ↦ disjoint_left.mp E_disj_B hnE hnB
    have hAsub : A ⊆ Bᶜ := fun _ hnA hnB ↦ disjoint_left.mp A_disj_B hnA hnB
    refine Or.inr ⟨Filter.mem_of_superset E_mem fun n hnE ↦ Or.inr (Or.inr ⟨n, hEsub hnE, rfl⟩),
      fun _ ↦ ?_⟩
    have : A \ nat ⁻¹' U b = ∅ := by
      ext n
      simp only [Set.mem_sdiff, mem_preimage, mem_empty_iff_false, iff_false, not_and, not_not]
      intro hnA; exact Or.inr (Or.inr ⟨n, hAsub hnA, rfl⟩)
    rw [this]; exact finite_empty
  have hcov : Set.univ ⊆ ⋃ b : B, U b := fun x _ ↦ by
    obtain ⟨b₀, hb₀⟩ := B_inf.nonempty
    cases x with
    | infty => exact mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, Or.inr (Or.inl rfl)⟩
    | nat n =>
      by_cases hnB : n ∈ B
      · exact mem_iUnion.mpr ⟨⟨n, hnB⟩, Or.inl rfl⟩
      · exact mem_iUnion.mpr ⟨⟨b₀, hb₀⟩, Or.inr (Or.inr ⟨n, hnB, rfl⟩)⟩
  obtain ⟨t, ht⟩ := hc.isCompact_univ.elim_finite_subcover U hUo hcov
  have hBfin : B.Finite := by
    have hsub : B ⊆ Subtype.val '' (t : Set B) := fun n hnB ↦ by
      have hmem := ht (mem_univ (nat n))
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨b, hbt, hbU⟩ := hmem
      rcases hbU with hEq | hInf | ⟨m, hmBc, hmn⟩
      · exact ⟨b, hbt, (nat_injective hEq).symm⟩
      · cases hInf
      · exact (hmBc (nat_injective hmn ▸ hnB)).elim
    exact (t.finite_toSet.image Subtype.val).subset hsub
  exact B_inf hBfin

theorem not_homogeneousSpace : ¬HomogeneousSpace UltrafilterHalfCompactExtension := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (nat 0) infty
  -- Every compact subset of `range nat` is finite (since `range nat` is the free ultrafilter
  -- topology on `ℕ`), whereas every open neighborhood of `infty` contains the infinite compact
  -- set `insert infty (nat '' (A ∩ nat ⁻¹' V))`.
  have hcomp_nat_fin : ∀ K : Set UltrafilterHalfCompactExtension,
      IsCompact K → K ⊆ range nat → K.Finite := by
    intro K hK hKsub
    by_contra hinf
    have hpre_inf : (nat ⁻¹' K).Infinite := fun hf ↦
      hinf ((hf.image nat).subset fun x hx ↦ by obtain ⟨n, rfl⟩ := hKsub hx; exact ⟨n, hx, rfl⟩)
    -- Split `nat ⁻¹' K` into two infinite pieces; pick the piece `C ∉ hyperfilter ℕ`!
    have : Infinite (nat ⁻¹' K : Set ℕ) := hpre_inf.to_subtype
    let f : ℕ → ℕ := fun k ↦ (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ) k).val
    have hf_inj : Function.Injective f := fun _ _ h ↦
      (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ)).injective (Subtype.ext h)
    have hf_mem : ∀ k, nat (f k) ∈ K := fun k ↦
      (Infinite.natEmbedding (nat ⁻¹' K : Set ℕ) k).property
    let C₀ : Set ℕ := range fun k ↦ f (2 * k)
    let C₁ : Set ℕ := range fun k ↦ f (2 * k + 1)
    have hdisj : Disjoint C₀ C₁ := by
      rw [disjoint_left]; rintro _ ⟨i, rfl⟩ ⟨j, hj⟩; have := hf_inj hj; omega
    have hC₀inf : C₀.Infinite := infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hC₁inf : C₁.Infinite := infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    obtain ⟨C, hCsub, hCinf, hCc⟩ :
        ∃ C : Set ℕ, C ⊆ nat ⁻¹' K ∧ C.Infinite ∧ Cᶜ ∈ (hyperfilter ℕ : Filter ℕ) := by
      rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) C₀ with h0 | h0c
      · exact ⟨C₁, by rintro _ ⟨k, rfl⟩; exact hf_mem _, hC₁inf,
          Filter.mem_of_superset h0 fun n hn0 hn1 ↦ disjoint_left.mp hdisj hn0 hn1⟩
      · exact ⟨C₀, by rintro _ ⟨k, rfl⟩; exact hf_mem _, hC₀inf, h0c⟩
    let W : C → Set UltrafilterHalfCompactExtension := fun c ↦ insert (nat c.val) (nat '' Cᶜ)
    have hWo : ∀ c : C, IsOpen (W c) := fun c ↦
      Or.inr ⟨Filter.mem_of_superset hCc fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
        fun hinf ↦ by rcases hinf with h | ⟨_, _, h⟩ <;> cases h⟩
    have hcov : K ⊆ ⋃ c : C, W c := fun x hxK ↦ by
      obtain ⟨c₀, hc₀⟩ := hCinf.nonempty
      obtain ⟨n, rfl⟩ := hKsub hxK
      by_cases hnC : n ∈ C
      · exact mem_iUnion.mpr ⟨⟨n, hnC⟩, Or.inl rfl⟩
      · exact mem_iUnion.mpr ⟨⟨c₀, hc₀⟩, Or.inr ⟨n, hnC, rfl⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hcov
    have hCfin : C.Finite := by
      have hsub : C ⊆ Subtype.val '' (t : Set C) := fun n hnC ↦ by
        have hmem := ht (hCsub hnC)
        simp only [mem_iUnion, exists_prop] at hmem
        obtain ⟨c, hct, hcW⟩ := hmem
        rcases hcW with hEq | ⟨m, hmCc, hmn⟩
        · exact ⟨c, hct, (nat_injective hEq).symm⟩
        · exact (hmCc (nat_injective hmn ▸ hnC)).elim
      exact (t.finite_toSet.image Subtype.val).subset hsub
    exact hCinf hCfin
  have hrco : IsOpen (range nat) := Or.inr ⟨Filter.mem_of_superset Filter.univ_mem
    fun n _ ↦ ⟨n, rfl⟩, fun ⟨_, h⟩ ↦ by cases h⟩
  have hVo : IsOpen (h '' range nat) := h.isOpenMap _ hrco
  have hinfV : infty ∈ h '' range nat := ⟨nat 0, ⟨0, rfl⟩, hh⟩
  rcases hVo with hEmpty | ⟨_, hfinA⟩
  · exact (hEmpty ▸ hinfV).elim
  · let K : Set UltrafilterHalfCompactExtension :=
      insert infty (nat '' (A ∩ nat ⁻¹' (h '' range nat)))
    have hKsub : K ⊆ h '' range nat := by
      rintro x (rfl | ⟨n, ⟨_, hnV⟩, rfl⟩)
      · exact hinfV
      · exact hnV
    have hKcomp : IsCompact K := by
      refine isCompact_iff_finite_subcover.mpr fun {ι} W hWo hcov ↦ ?_
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert infty _))
      rcases hWo i₀ with hE | ⟨_, hfW⟩
      · exact (hE ▸ hi₀).elim
      · have hmiss : ((A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀).Finite :=
          (hfW hi₀).subset fun n ⟨⟨hnA, _⟩, hnW⟩ ↦ ⟨hnA, hnW⟩
        classical
        have hch : ∀ n ∈ (A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀,
            ∃ i : ι, nat n ∈ W i := fun n hn ↦ mem_iUnion.mp (hcov (Or.inr ⟨n, hn.1, rfl⟩))
        choose f hf using hch
        refine ⟨insert i₀ (hmiss.toFinset.image fun n ↦
          if hn : n ∈ (A ∩ nat ⁻¹' (h '' range nat)) \ nat ⁻¹' W i₀ then f n hn else i₀), ?_⟩
        rintro x (rfl | ⟨n, hn, rfl⟩)
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hnW : nat n ∈ W i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hnW⟩
          · refine mem_iUnion₂.mpr ⟨f n ⟨hn, hnW⟩, Finset.mem_insert_of_mem ?_, hf n ⟨hn, hnW⟩⟩
            exact Finset.mem_image.mpr ⟨n, hmiss.mem_toFinset.mpr ⟨hn, hnW⟩, by simp [hn, hnW]⟩
    have hKfin : K.Finite := by
      have hpre_comp : IsCompact (h.symm '' K) := hKcomp.image h.symm.continuous
      have hpre_sub : h.symm '' K ⊆ range nat := by
        rintro _ ⟨x, hxK, rfl⟩
        obtain ⟨y, hy, rfl⟩ := hKsub hxK
        simpa only [Homeomorph.symm_apply_apply, mem_range] using hy
      have hpre_fin := hcomp_nat_fin _ hpre_comp hpre_sub
      have heq : K = h '' (h.symm '' K) := by ext x; simp only [mem_image,
          exists_exists_and_eq_and, Homeomorph.apply_symm_apply, exists_eq_right]
      rw [heq]; exact hpre_fin.image h
    have hgood_fin : (A ∩ nat ⁻¹' (h '' range nat)).Finite :=
      (hKfin.preimage nat_injective.injOn).subset fun n hn ↦ Or.inr ⟨n, hn, rfl⟩
    have hAfin : A.Finite := by
      have hsub : A ⊆ (A ∩ nat ⁻¹' (h '' range nat)) ∪ (A \ nat ⁻¹' (h '' range nat)) :=
        fun n hnA ↦ by
          by_cases hV : nat n ∈ h '' range nat
          · exact Or.inl ⟨hnA, hV⟩
          · exact Or.inr ⟨hnA, hV⟩
      exact (hgood_fin.union (hfinA hinfV)).subset hsub
    exact A_inf hAfin

end UltrafilterHalfCompactExtension

end TopologyByExample
