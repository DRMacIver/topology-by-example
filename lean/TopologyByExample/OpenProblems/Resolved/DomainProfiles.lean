/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Spaces.SparseTwin056

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.DomainProfiles`

Consolidated from 3 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesDomainEquiv.lean
section _Consolidated_001

/-!
# Domain-theoretic ZFC equivalences across `DomainProfiles` (`25` pairs, `+2,460` points)

This module proves `25` ZFC equivalences among open `DomainProfiles` problems using three
self-contained domain-theoretic constructions:

1. **`ClosedExtension X`** (`bot` adjoined to `X` with open sets `univ` and `coe '' U` for `U` open
   in `X`): adjoins a strict specialisation bottom `bot` whose only open neighbourhood is `univ`.
   The space is always compact and non-`T₁` (when `X` is nonempty), and preserves and reflects all
   thirteen remaining domain-theoretic predicates (`T0Space`, `TDSpace`, `DSpace`,
   `WellFilteredSpace`, `SoberSpace`, `ScottTopologySpace`, `CoreCompactSpace`,
   `LocallyCompactSpace`, `CoherentSpace`, `BaireSpace`, `Countable`, `FirstCountableTopology`,
   `SecondCountableTopology`).

2. **Disjoint sum `X ⊕ Y`** (applied with `Y = ℕ` discrete to turn compact profiles into
   noncompact ones, and with `Y = NatScott`, the Scott/upper-set topology on `(ℕ, ≤)`, to turn
   Baire non-`d`-space profiles into non-Baire ones): every domain-theoretic predicate splits
   cleanly as `P (X ⊕ Y) ↔ P X ∧ P Y`.

3. **`TopExt X`** (`top` adjoined to `X` with open sets `∅` and `insert top (coe '' U)` for `U`
   open in `X`): adjoins an isolated specialisation top `top` lying in every nonempty open set.
   The space is always Baire while preserving and reflecting `T0Space`, `TDSpace`, `CompactSpace`,
   `LocallyCompactSpace`, `CoreCompactSpace`, `CoherentSpace`, `Countable`,
   `SecondCountableTopology`, `¬DSpace`, and `¬ScottTopologySpace`.

Together these yield:
- `16` D4 (`120`-point) `Compact ↔ ¬Compact` equivalences (`6108↔6106`, `6109↔6107`,
  `6114↔6110`, `6115↔6111`, `6116↔6112`, `6117↔6113`, `6124↔6118`, `6125↔6119`, `6126↔6120`,
  `6127↔6121`, `6128↔6122`, `6129↔6123`, `6160↔6158`, `6161↔6159`, `6168↔6166`, `6169↔6167`);
- `9` D3 (`60`-point) `(±Compact, ±Baire)` equivalences collapsing three full 4-tuples to their
  earliest survivor (`6089, 6092, 6093 ↔ 6088`; `6135, 6148, 6149 ↔ 6134`;
  `6139, 6152, 6153 ↔ 6138`).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.DomainProfiles

/-! ## Part 1: `ClosedExtension X` (adjoining a strict bottom `⊥`) -/

section ClosedExtension

/-- `ClosedExtension X` adjoins a strict specialisation bottom `bot` to `X`. -/
inductive ClosedExtension (X : Type) : Type
  | bot : ClosedExtension X
  | coe : X → ClosedExtension X

namespace ClosedExtension

/-- `ClosedExtension.coe` is injective. -/
lemma coe_injective {X : Type} : Function.Injective (coe : X → ClosedExtension X) :=
  fun _ _ h ↦ by injection h

/-- Equivalence `ClosedExtension X ≃ Option X`. -/
def equivOption (X : Type) : ClosedExtension X ≃ Option X where
  toFun | bot => none | coe x => some x
  invFun | none => bot | some x => coe x
  left_inv z := by cases z <;> rfl
  right_inv z := by cases z <;> rfl

/-- Topology on `ClosedExtension X`: `U` is open iff `U = univ` or `bot ∉ U` and `coe ⁻¹' U` is
open in `X`. -/
@[instance_reducible]
def instTop (X : Type) [TopologicalSpace X] : TopologicalSpace (ClosedExtension X) where
  IsOpen U := U = univ ∨ (bot ∉ U ∧ IsOpen (coe ⁻¹' U))
  isOpen_univ := Or.inl rfl
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUb, hUo⟩
    · simpa only [subset_univ, inf_of_le_right] using hV
    · rcases hV with rfl | ⟨hVb, hVo⟩
      · simpa only [subset_univ, inf_of_le_left] using Or.inr ⟨hUb, hUo⟩
      · exact Or.inr ⟨fun h ↦ hUb h.1, hUo.inter hVo⟩
  isOpen_sUnion S hS := by
    by_cases hmem : (bot : ClosedExtension X) ∈ ⋃₀ S
    · obtain ⟨U, hUS, hUb⟩ := mem_sUnion.mp hmem
      rcases hS U hUS with rfl | ⟨hUnot, _⟩
      · exact Or.inl (eq_univ_iff_forall.mpr fun x ↦ mem_sUnion.mpr ⟨univ, hUS, trivial⟩)
      · exact (hUnot hUb).elim
    · refine Or.inr ⟨hmem, ?_⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun U hUS ↦ ?_
      rcases hS U hUS with rfl | ⟨_, hUo⟩
      · exact (hmem (mem_sUnion.mpr ⟨univ, hUS, trivial⟩)).elim
      · exact hUo

section CEProps

variable {X : Type} [TopologicalSpace X]

attribute [local instance] instTop

omit [TopologicalSpace X] in
private lemma preimage_coe_image (U : Set X) : (coe : X → ClosedExtension X) ⁻¹' (coe '' U) = U :=
  preimage_image_eq U coe_injective

omit [TopologicalSpace X] in
private lemma bot_notMem_coe_image (U : Set X) : (bot : ClosedExtension X) ∉ coe '' U := by
  rintro ⟨_, _, h⟩; cases h

private lemma isOpen_coe_image {U : Set X} (hU : IsOpen U) :
    IsOpen ((coe : X → ClosedExtension X) '' U) :=
  Or.inr ⟨bot_notMem_coe_image U, by rwa [preimage_coe_image]⟩

private lemma isOpen_preimage_coe {U : Set (ClosedExtension X)} (hU : IsOpen U) :
    IsOpen ((coe : X → ClosedExtension X) ⁻¹' U) := by
  rcases hU with rfl | ⟨_, hUo⟩
  · exact isOpen_univ
  · exact hUo

private lemma isOpenEmbedding_coe : IsOpenEmbedding (coe : X → ClosedExtension X) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ coe_injective
    fun _ hU ↦ isOpen_coe_image hU
  rw [continuous_def]
  exact fun _ hU ↦ isOpen_preimage_coe hU

private lemma compactSpace_ce : CompactSpace (ClosedExtension X) := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (bot : ClosedExtension X)))
  rcases hUo i with hEq | ⟨hnot, _⟩
  · exact ⟨{i}, fun _ _ ↦ mem_biUnion (Finset.mem_singleton_self i) (hEq ▸ trivial)⟩
  · exact (hnot hi).elim

private lemma t0Space_ce [T0Space X] : T0Space (ClosedExtension X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | bot =>
    cases b with
    | bot => rfl
    | coe y =>
      have hopen : IsOpen ((coe : X → ClosedExtension X) '' univ) := isOpen_coe_image isOpen_univ
      have hmem : (coe y : ClosedExtension X) ∈ coe '' univ := ⟨y, trivial, rfl⟩
      exact (bot_notMem_coe_image univ ((hab.mem_open_iff hopen).mpr hmem)).elim
  | coe x =>
    cases b with
    | bot =>
      have hopen : IsOpen ((coe : X → ClosedExtension X) '' univ) := isOpen_coe_image isOpen_univ
      have hmem : (coe x : ClosedExtension X) ∈ coe '' univ := ⟨x, trivial, rfl⟩
      exact (bot_notMem_coe_image univ ((hab.mem_open_iff hopen).mp hmem)).elim
    | coe y =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hU
      have h := hab.mem_open_iff (isOpen_coe_image hU)
      constructor
      · intro hx
        obtain ⟨a, haU, haeq⟩ := h.mp ⟨x, hx, rfl⟩
        exact coe_injective haeq ▸ haU
      · intro hy
        obtain ⟨a, haU, haeq⟩ := h.mpr ⟨y, hy, rfl⟩
        exact coe_injective haeq ▸ haU

private lemma not_t1Space_ce [Nonempty X] : ¬T1Space (ClosedExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen : IsOpen (({coe x} : Set (ClosedExtension X))ᶜ) := isClosed_singleton.isOpen_compl
  rcases hopen with hEq | ⟨hnot, _⟩
  · have : (coe x : ClosedExtension X) ∈ ({coe x} : Set (ClosedExtension X))ᶜ := hEq ▸ trivial
    exact this rfl
  · exact hnot (by simp only [mem_compl_iff, mem_singleton_iff, reduceCtorEq, not_false_eq_true])

private lemma specLE_ce_iff {a b : ClosedExtension X} :
    SpecLE a b ↔ a = bot ∨ ∃ x y, a = coe x ∧ b = coe y ∧ SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  cases a with
  | bot =>
    constructor
    · intro _; exact Or.inl rfl
    · intro _ U hUo hU
      rcases hUo with rfl | ⟨hnot, _⟩
      · trivial
      · exact (hnot hU).elim
  | coe x =>
    cases b with
    | bot =>
      constructor
      · intro h
        have hmem := h (coe '' univ) (isOpen_coe_image isOpen_univ) ⟨x, trivial, rfl⟩
        exact (bot_notMem_coe_image univ hmem).elim
      · rintro (h | ⟨_, _, _, h, _⟩) <;> cases h
    | coe y =>
      constructor
      · intro h
        refine Or.inr ⟨x, y, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hxU ↦ ?_⟩
        obtain ⟨a, haU, haeq⟩ := h (coe '' U) (isOpen_coe_image hUo) ⟨x, hxU, rfl⟩
        exact coe_injective haeq ▸ haU
      · rintro (h | ⟨x', y', hx, hy, hxy⟩)
        · cases h
        · cases coe_injective hx
          cases coe_injective hy
          intro U hUo hxU
          exact specLE_iff_forall_isOpen.mp hxy (coe ⁻¹' U) (isOpen_preimage_coe hUo) hxU

private lemma isSaturated_ce_iff {K : Set (ClosedExtension X)} :
    IsSaturated K ↔
      K = univ ∨ (bot ∉ K ∧ IsSaturated ((coe : X → ClosedExtension X) ⁻¹' K)) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    by_cases hmem : (bot : ClosedExtension X) ∈ K
    · exact Or.inl (eq_univ_iff_forall.mpr fun y ↦ h bot hmem y (specLE_ce_iff.mpr (Or.inl rfl)))
    · refine Or.inr ⟨hmem, fun x hx y hxy ↦ ?_⟩
      exact h (coe x) hx (coe y) (specLE_ce_iff.mpr (Or.inr ⟨x, y, rfl, rfl, hxy⟩))
  · rintro (rfl | ⟨hnot, hsat⟩) a ha b hab
    · trivial
    · rcases specLE_ce_iff.mp hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
      · exact (hnot ha).elim
      · exact hsat x ha y hxy

private lemma isCompact_ce_of_notMem {K : Set (ClosedExtension X)}
    (hnot : (bot : ClosedExtension X) ∉ K) :
    IsCompact K ↔ IsCompact ((coe : X → ClosedExtension X) ⁻¹' K) := by
  have heq : (coe : X → ClosedExtension X) '' (coe ⁻¹' K) = K := by
    ext z
    cases z with
    | bot => exact ⟨fun h ↦ (bot_notMem_coe_image _ h).elim, fun h ↦ (hnot h).elim⟩
    | coe x => exact ⟨fun ⟨a, ha, h⟩ ↦ coe_injective h ▸ ha, fun h ↦ ⟨x, h, rfl⟩⟩
  constructor
  · intro hK
    rw [← heq] at hK
    exact isOpenEmbedding_coe.isEmbedding.isCompact_iff.mpr hK
  · intro hK
    rw [← heq]
    exact hK.image isOpenEmbedding_coe.continuous

omit [TopologicalSpace X] in
private lemma countable_ce_iff : Countable (ClosedExtension X) ↔ Countable X :=
  ⟨fun _ ↦ Function.Injective.countable coe_injective,
   fun _ ↦ (equivOption X).countable_iff.mpr inferInstance⟩

private lemma firstCountable_ce_iff :
    FirstCountableTopology (ClosedExtension X) ↔ FirstCountableTopology X := by
  constructor
  · intro _
    exact isOpenEmbedding_coe.isEmbedding.firstCountableTopology
  · intro _
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | bot =>
      have hnhds : 𝓝 (bot : ClosedExtension X) = ⊤ := by
        rw [eq_top_iff]
        intro s hs
        obtain ⟨U, hUs, hUo, hUb⟩ := mem_nhds_iff.mp hs
        rcases hUo with rfl | ⟨hnot, _⟩
        · exact eq_univ_of_univ_subset hUs ▸ Filter.univ_mem
        · exact (hnot hUb).elim
      rw [hnhds]
      infer_instance
    | coe x =>
      rw [← isOpenEmbedding_coe.map_nhds_eq x]
      infer_instance

private lemma secondCountable_ce_iff :
    SecondCountableTopology (ClosedExtension X) ↔ SecondCountableTopology X := by
  constructor
  · intro _
    exact isOpenEmbedding_coe.isEmbedding.secondCountableTopology
  · intro _
    obtain ⟨B, hBcnt, _, hBbasis⟩ := exists_countable_basis X
    refine ⟨⟨insert univ ((fun U ↦ (coe : X → ClosedExtension X) '' U) '' B),
      (hBcnt.image _).insert _, ?_⟩⟩
    apply TopologicalSpace.ext
    funext U
    apply propext
    constructor
    · intro hUo
      rcases hUo with rfl | ⟨hnot, hpre⟩
      · exact GenerateOpen.basic univ (mem_insert _ _)
      · have heq : U = (coe : X → ClosedExtension X) '' (coe ⁻¹' U) := by
          ext z
          cases z with
          | bot => exact ⟨fun h ↦ (hnot h).elim, fun h ↦ (bot_notMem_coe_image _ h).elim⟩
          | coe x => exact ⟨fun h ↦ ⟨x, h, rfl⟩, fun ⟨a, ha, h⟩ ↦ coe_injective h ▸ ha⟩
        obtain ⟨S₀, hS₀B, hS₀eq⟩ := hBbasis.open_iff_eq_sUnion.mp hpre
        rw [heq, hS₀eq, image_sUnion]
        refine GenerateOpen.sUnion _ fun V hV ↦ ?_
        obtain ⟨W, hW, rfl⟩ := hV
        exact GenerateOpen.basic _ (mem_insert_of_mem _ ⟨W, hS₀B hW, rfl⟩)
    · intro hgen
      induction hgen with
      | basic V hV =>
        rcases mem_insert_iff.mp hV with rfl | ⟨W, hWB, rfl⟩
        · exact isOpen_univ
        · exact isOpen_coe_image (hBbasis.isOpen hWB)
      | univ => exact isOpen_univ
      | inter _ _ _ _ h1 h2 => exact h1.inter h2
      | sUnion _ _ ih => exact isOpen_sUnion ih

private lemma dense_ce_iff [Nonempty X] {S : Set (ClosedExtension X)} :
    Dense S ↔ Dense ((coe : X → ClosedExtension X) ⁻¹' S) := by
  constructor
  · intro hS
    rw [dense_iff_inter_open] at hS ⊢
    intro U hUo ⟨x, hxU⟩
    obtain ⟨z, hzU, hzS⟩ := hS (coe '' U) (isOpen_coe_image hUo) ⟨coe x, x, hxU, rfl⟩
    obtain ⟨y, hyU, rfl⟩ := hzU
    exact ⟨y, hyU, hzS⟩
  · intro hS
    rw [dense_iff_inter_open] at hS ⊢
    intro U hUo hUne
    rcases hUo with rfl | ⟨hnot, hpre⟩
    · obtain ⟨x⟩ := ‹Nonempty X›
      obtain ⟨y, _, hyS⟩ := hS univ isOpen_univ ⟨x, trivial⟩
      exact ⟨coe y, trivial, hyS⟩
    · obtain ⟨z, hzU⟩ := hUne
      cases z with
      | bot => exact (hnot hzU).elim
      | coe x =>
        obtain ⟨y, hyU, hyS⟩ := hS (coe ⁻¹' U) hpre ⟨x, hzU⟩
        exact ⟨coe y, hyU, hyS⟩

private lemma baireSpace_ce_iff [Nonempty X] :
    BaireSpace (ClosedExtension X) ↔ BaireSpace X := by
  constructor
  · intro hB
    refine ⟨fun f hf_open hf_dense ↦ ?_⟩
    have hopen : ∀ n, IsOpen ((coe : X → ClosedExtension X) '' f n) :=
      fun n ↦ isOpen_coe_image (hf_open n)
    have hdense : ∀ n, Dense ((coe : X → ClosedExtension X) '' f n) := fun n ↦ by
      refine dense_ce_iff.mpr ?_
      rw [preimage_coe_image]
      exact hf_dense n
    have hinter := hB.baire_property _ hopen hdense
    have hpre := dense_ce_iff.mp hinter
    have heq : (coe : X → ClosedExtension X) ⁻¹' ⋂ n, coe '' f n = ⋂ n, f n := by
      simp only [preimage_iInter, preimage_coe_image]
    rwa [heq] at hpre
  · intro hB
    refine ⟨fun f hf_open hf_dense ↦ ?_⟩
    have hopen : ∀ n, IsOpen ((coe : X → ClosedExtension X) ⁻¹' f n) :=
      fun n ↦ isOpen_preimage_coe (hf_open n)
    have hdense : ∀ n, Dense ((coe : X → ClosedExtension X) ⁻¹' f n) :=
      fun n ↦ dense_ce_iff.mp (hf_dense n)
    have hinter := hB.baire_property _ hopen hdense
    exact dense_ce_iff.mpr (by simpa only [preimage_iInter] using hinter)

private lemma tdSpace_ce_iff : TDSpace (ClosedExtension X) ↔ TDSpace X := by
  constructor
  · intro hTD
    refine ⟨fun x ↦ ?_⟩
    have hlc := (hTD.isLocallyClosed_singleton (coe x)).preimage isOpenEmbedding_coe.continuous
    convert hlc using 1
    ext y
    exact ⟨fun h ↦ h ▸ rfl, fun h ↦ coe_injective h⟩
  · intro hTD
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | bot =>
      have hcl : IsClosed ({(bot : ClosedExtension X)} : Set (ClosedExtension X)) := by
        rw [← isOpen_compl_iff]
        have heq : ({(bot : ClosedExtension X)} : Set (ClosedExtension X))ᶜ = coe '' univ := by
          ext w; cases w with
          | bot => simp only [mem_compl_iff, mem_singleton_iff, not_true_eq_false, image_univ,
              mem_range, reduceCtorEq, exists_false]
          | coe y => exact ⟨fun _ ↦ ⟨y, trivial, rfl⟩, fun _ h ↦ by cases h⟩
        rw [heq]
        exact isOpen_coe_image isOpen_univ
      exact hcl.isLocallyClosed
    | coe x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hTD.isLocallyClosed_singleton x
      refine ⟨coe '' U, insert bot (coe '' F), isOpen_coe_image hUo, ?_, ?_⟩
      · rw [← isOpen_compl_iff]
        have heq : (insert (bot : ClosedExtension X) (coe '' F))ᶜ = coe '' Fᶜ := by
          ext w
          cases w with
          | bot => simp only [mem_compl_iff, mem_insert_iff, mem_image, reduceCtorEq, and_false,
              exists_false, or_false, not_true_eq_false]
          | coe y =>
            simp only [mem_compl_iff, mem_insert_iff, reduceCtorEq, false_or, mem_image]
            constructor
            · intro h; exact ⟨y, fun hyF ↦ h ⟨y, hyF, rfl⟩, rfl⟩
            · rintro ⟨a, haFc, haeq⟩ ⟨b, hbF, hbeq⟩
              exact haFc ((coe_injective haeq).trans (coe_injective hbeq).symm ▸ hbF)
        rw [heq]
        exact isOpen_coe_image hFc.isOpen_compl
      · ext w
        cases w with
        | bot => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_image, and_false,
            exists_false, mem_insert_iff, or_false, and_true]
        | coe y =>
          have hy : y = x ↔ y ∈ U ∧ y ∈ F := by
            simpa only [mem_singleton_iff, mem_inter_iff,
                eq_iff_iff] using congrFun (congrArg Membership.mem hEq) y
          constructor
          · intro h
            cases coe_injective h
            have h1 := hy.mp rfl
            exact ⟨⟨x, h1.1, rfl⟩, Or.inr ⟨x, h1.2, rfl⟩⟩
          · rintro ⟨⟨a, haU, haeq⟩, h2⟩
            cases coe_injective haeq
            rcases h2 with h | ⟨b, hbF, hbeq⟩
            · cases h
            · cases coe_injective hbeq
              exact congrArg coe (hy.mpr ⟨haU, hbF⟩)

private lemma dSpace_ce_iff [T0Space X] : DSpace (ClosedExtension X) ↔ DSpace X := by
  have : T0Space (ClosedExtension X) := t0Space_ce
  constructor
  · intro hD
    refine ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩
    let D' : Set (ClosedExtension X) := coe '' D
    have hD'dir : DirectedOn SpecLE D' := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨c, hcD, hac, hbc⟩ := hDdir a ha b hb
      exact ⟨coe c, ⟨c, hcD, rfl⟩, specLE_ce_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
        specLE_ce_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
    obtain ⟨s, hsLUB, hsCl⟩ := hD.exists_lub_and_mem_closure D' (hDne.image _) hD'dir
    cases s with
    | bot =>
      obtain ⟨a, ha⟩ := hDne
      have := specLE_ce_iff.mp (hsLUB.1 (coe a) ⟨a, ha, rfl⟩)
      rcases this with h | ⟨_, _, _, h, _⟩ <;> cases h
    | coe s₀ =>
      refine ⟨s₀, ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
      · rcases specLE_ce_iff.mp (hsLUB.1 (coe d) ⟨d, hd, rfl⟩) with h | ⟨x', y', hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
      · have hub : ∀ z ∈ D', SpecLE z (coe u) := by
          rintro _ ⟨d, hd, rfl⟩
          exact specLE_ce_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
        rcases specLE_ce_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨x', y', hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
      · rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨z, hzU, hzD'⟩ := hsCl (coe '' U) (isOpen_coe_image hUo) ⟨s₀, hsU, rfl⟩
        obtain ⟨d, hdU, rfl⟩ := hzU
        obtain ⟨d', hd'D, hdeq⟩ := hzD'
        exact ⟨d, hdU, coe_injective hdeq ▸ hd'D⟩
  · intro hD
    refine ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩
    let D₀ : Set X := coe ⁻¹' D
    by_cases hD0 : D₀.Nonempty
    · have hD0dir : DirectedOn SpecLE D₀ := by
        intro a ha b hb
        obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
        rcases specLE_ce_iff.mp hac with h | ⟨_, z, h1, rfl, haz⟩
        · cases h
        · cases coe_injective h1
          rcases specLE_ce_iff.mp hbc with h | ⟨_, z', h2, h3, hbz⟩
          · cases h
          · cases coe_injective h2; cases coe_injective h3
            exact ⟨z, hcD, haz, hbz⟩
      obtain ⟨s₀, hsLUB, hsCl⟩ := hD.exists_lub_and_mem_closure D₀ hD0 hD0dir
      refine ⟨coe s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
      · cases z with
        | bot => exact specLE_ce_iff.mpr (Or.inl rfl)
        | coe d => exact specLE_ce_iff.mpr (Or.inr ⟨d, s₀, rfl, rfl, hsLUB.1 d hz⟩)
      · cases u with
        | bot =>
          obtain ⟨d, hd⟩ := hD0
          rcases specLE_ce_iff.mp (hu (coe d) hd) with h | ⟨_, _, _, h, _⟩ <;> cases h
        | coe u₀ =>
          refine specLE_ce_iff.mpr (Or.inr ⟨s₀, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
          rcases specLE_ce_iff.mp (hu (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
          · cases h
          · cases coe_injective hx; cases coe_injective hy; exact hxy
      · rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨d, hdU, hdD0⟩ := hsCl (coe ⁻¹' U) (isOpen_preimage_coe hUo) hsU
        exact ⟨coe d, hdU, hdD0⟩
    · rw [Set.not_nonempty_iff_eq_empty] at hD0
      have hDeq : D = {bot} := by
        ext z
        cases z with
        | bot =>
          refine ⟨fun _ ↦ rfl, fun _ ↦ ?_⟩
          obtain ⟨w, hw⟩ := hDne
          cases w with
          | bot => exact hw
          | coe x =>
            have : x ∈ D₀ := hw
            rw [hD0] at this; exact this.elim
        | coe x =>
          refine ⟨fun hx ↦ ?_, fun h ↦ by cases h⟩
          have : x ∈ D₀ := hx
          rw [hD0] at this; exact this.elim
      subst hDeq
      exact ⟨bot, ⟨fun d hd ↦ hd ▸ specLE_refl bot, fun u hu ↦ hu bot rfl⟩, subset_closure rfl⟩

private lemma coherentSpace_ce_iff : CoherentSpace (ClosedExtension X) ↔ CoherentSpace X := by
  constructor
  · intro hC
    refine ⟨fun K₁ K₂ hK1c hK1s hK2c hK2s ↦ ?_⟩
    have h1c : IsCompact ((coe : X → ClosedExtension X) '' K₁) :=
      hK1c.image isOpenEmbedding_coe.continuous
    have h2c : IsCompact ((coe : X → ClosedExtension X) '' K₂) :=
      hK2c.image isOpenEmbedding_coe.continuous
    have h1s : IsSaturated ((coe : X → ClosedExtension X) '' K₁) :=
      isSaturated_ce_iff.mpr (Or.inr ⟨bot_notMem_coe_image _, by rwa [preimage_coe_image]⟩)
    have h2s : IsSaturated ((coe : X → ClosedExtension X) '' K₂) :=
      isSaturated_ce_iff.mpr (Or.inr ⟨bot_notMem_coe_image _, by rwa [preimage_coe_image]⟩)
    have hinter := hC.isCompact_inter _ _ h1c h1s h2c h2s
    have hnot : (bot : ClosedExtension X) ∉ (coe '' K₁) ∩ (coe '' K₂) :=
      fun h ↦ bot_notMem_coe_image _ h.1
    have hpre := (isCompact_ce_of_notMem hnot).mp hinter
    simpa only [preimage_inter, preimage_coe_image] using hpre
  · intro hC
    refine ⟨fun K₁ K₂ hK1c hK1s hK2c hK2s ↦ ?_⟩
    rcases isSaturated_ce_iff.mp hK1s with rfl | ⟨hn1, hs1⟩
    · simpa only [subset_univ, inf_of_le_right] using hK2c
    · rcases isSaturated_ce_iff.mp hK2s with rfl | ⟨hn2, hs2⟩
      · simpa only [subset_univ, inf_of_le_left] using hK1c
      · have hc1 := (isCompact_ce_of_notMem hn1).mp hK1c
        have hc2 := (isCompact_ce_of_notMem hn2).mp hK2c
        have hnot : (bot : ClosedExtension X) ∉ K₁ ∩ K₂ := fun h ↦ hn1 h.1
        exact (isCompact_ce_of_notMem hnot).mpr (hC.isCompact_inter _ _ hc1 hs1 hc2 hs2)

private lemma wellFiltered_ce_iff :
    WellFilteredSpace (ClosedExtension X) ↔ WellFilteredSpace X := by
  constructor
  · intro hWF
    refine ⟨fun 𝒦 hKne hKdir hKcs U hUo hsub ↦ ?_⟩
    let 𝒦' : Set (Set (ClosedExtension X)) := (fun K ↦ coe '' K) '' 𝒦
    have hK'dir : DirectedOn (· ⊇ ·) 𝒦' := by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
      exact ⟨coe '' K₃, ⟨K₃, hK₃, rfl⟩, image_mono h1, image_mono h2⟩
    have hK'cs : ∀ K' ∈ 𝒦', IsCompact K' ∧ IsSaturated K' := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨(hKcs K hK).1.image isOpenEmbedding_coe.continuous,
        isSaturated_ce_iff.mpr (Or.inr ⟨bot_notMem_coe_image _,
          by rw [preimage_coe_image]; exact (hKcs K hK).2⟩)⟩
    have hsub' : ⋂₀ 𝒦' ⊆ coe '' U := by
      intro z hz
      obtain ⟨K₀, hK₀⟩ := hKne
      obtain ⟨x, _, rfl⟩ := hz (coe '' K₀) ⟨K₀, hK₀, rfl⟩
      refine ⟨x, hsub fun K hK ↦ ?_, rfl⟩
      obtain ⟨a, haK, haeq⟩ := hz (coe '' K) ⟨K, hK, rfl⟩
      exact coe_injective haeq ▸ haK
    obtain ⟨_, ⟨K, hK, rfl⟩, hKU⟩ := hWF.exists_subset_of_sInter_subset 𝒦' (hKne.image _)
      hK'dir hK'cs (coe '' U) (isOpen_coe_image hUo) hsub'
    refine ⟨K, hK, fun x hx ↦ ?_⟩
    obtain ⟨a, haU, haeq⟩ := hKU ⟨x, hx, rfl⟩
    exact coe_injective haeq ▸ haU
  · intro hWF
    refine ⟨fun 𝒦 hKne hKdir hKcs U hUo hsub ↦ ?_⟩
    rcases hUo with rfl | ⟨hUnot, hUpre⟩
    · obtain ⟨K₀, hK₀⟩ := hKne
      exact ⟨K₀, hK₀, subset_univ _⟩
    · have hex : ∃ K₀ ∈ 𝒦, (bot : ClosedExtension X) ∉ K₀ := by
        by_contra hall
        push Not at hall
        exact hUnot (hsub fun K hK ↦ hall K hK)
      obtain ⟨K₀, hK₀, hK₀not⟩ := hex
      let 𝒦₀ : Set (Set (ClosedExtension X)) := {K ∈ 𝒦 | K ⊆ K₀}
      let 𝒦' : Set (Set X) := (fun K ↦ coe ⁻¹' K) '' 𝒦₀
      have hK'ne : 𝒦'.Nonempty := ⟨coe ⁻¹' K₀, K₀, ⟨hK₀, subset_rfl⟩, rfl⟩
      have hK'dir : DirectedOn (· ⊇ ·) 𝒦' := by
        rintro _ ⟨K₁, ⟨hK₁, _⟩, rfl⟩ _ ⟨K₂, ⟨hK₂, _⟩, rfl⟩
        obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
        obtain ⟨K₄, hK₄, h3, h0⟩ := hKdir K₃ hK₃ K₀ hK₀
        exact ⟨coe ⁻¹' K₄, ⟨K₄, ⟨hK₄, h0⟩, rfl⟩,
          preimage_mono (h3.trans h1), preimage_mono (h3.trans h2)⟩
      have hK'cs : ∀ K' ∈ 𝒦', IsCompact K' ∧ IsSaturated K' := by
        rintro _ ⟨K, ⟨hK, hKK0⟩, rfl⟩
        have hnot : (bot : ClosedExtension X) ∉ K := fun h ↦ hK₀not (hKK0 h)
        refine ⟨(isCompact_ce_of_notMem hnot).mp (hKcs K hK).1, ?_⟩
        rcases isSaturated_ce_iff.mp (hKcs K hK).2 with hEq | ⟨_, hsat⟩
        · exact (hnot (hEq ▸ trivial)).elim
        · exact hsat
      have hsub' : ⋂₀ 𝒦' ⊆ coe ⁻¹' U := by
        intro x hx
        refine hsub fun K hK ↦ ?_
        obtain ⟨K₁, hK₁, h1K, h1K0⟩ := hKdir K hK K₀ hK₀
        exact h1K (hx (coe ⁻¹' K₁) ⟨K₁, ⟨hK₁, h1K0⟩, rfl⟩)
      obtain ⟨_, ⟨K, ⟨hK, hKK0⟩, rfl⟩, hKU⟩ :=
        hWF.exists_subset_of_sInter_subset 𝒦' hK'ne hK'dir hK'cs _ hUpre hsub'
      refine ⟨K, hK, fun z hz ↦ ?_⟩
      cases z with
      | bot => exact (hK₀not (hKK0 hz)).elim
      | coe x => exact hKU hz

private lemma soberSpace_ce_iff [T0Space X] : SoberSpace (ClosedExtension X) ↔ SoberSpace X := by
  have : T0Space (ClosedExtension X) := t0Space_ce
  constructor
  · intro hS
    have : QuasiSober X := ⟨fun {F} hFirr hFcl ↦ by
      let F' : Set (ClosedExtension X) := insert bot (coe '' F)
      have hF'cl : IsClosed F' := by
        rw [← isOpen_compl_iff]
        have heq : F'ᶜ = coe '' Fᶜ := by
          ext z
          cases z with
          | bot => simp only [mem_compl_iff, mem_insert_iff, mem_image, reduceCtorEq, and_false,
              exists_false, or_false, not_true_eq_false, F']
          | coe x =>
            simp only [F', mem_compl_iff, mem_insert_iff, reduceCtorEq, false_or, mem_image]
            constructor
            · intro h; exact ⟨x, fun hxF ↦ h ⟨x, hxF, rfl⟩, rfl⟩
            · rintro ⟨a, haFc, haeq⟩ ⟨b, hbF, hbeq⟩
              exact haFc ((coe_injective haeq).trans (coe_injective hbeq).symm ▸ hbF)
        rw [heq]; exact isOpen_coe_image hFcl.isOpen_compl
      have hF'irr : IsIrreducible F' := by
        refine ⟨⟨bot, Or.inl rfl⟩, fun U V hUo hVo hFU hFV ↦ ?_⟩
        rcases hUo with rfl | ⟨hUn, hUpre⟩
        · obtain ⟨z, hzF', hzV⟩ := hFV; exact ⟨z, hzF', trivial, hzV⟩
        · rcases hVo with rfl | ⟨hVn, hVpre⟩
          · obtain ⟨z, hzF', hzU⟩ := hFU; exact ⟨z, hzF', hzU, trivial⟩
          · obtain ⟨z₁, hz₁F', hz₁U⟩ := hFU
            obtain ⟨z₂, hz₂F', hz₂V⟩ := hFV
            cases z₁ with
            | bot => exact (hUn hz₁U).elim
            | coe x₁ =>
              cases z₂ with
              | bot => exact (hVn hz₂V).elim
              | coe x₂ =>
                have hx₁F : x₁ ∈ F := by
                  rcases hz₁F' with h | ⟨a, haF, haeq⟩
                  · cases h
                  · exact coe_injective haeq ▸ haF
                have hx₂F : x₂ ∈ F := by
                  rcases hz₂F' with h | ⟨a, haF, haeq⟩
                  · cases h
                  · exact coe_injective haeq ▸ haF
                obtain ⟨x, hxF, hxU, hxV⟩ :=
                  hFirr.2 (coe ⁻¹' U) (coe ⁻¹' V) hUpre hVpre ⟨x₁, hx₁F, hz₁U⟩ ⟨x₂, hx₂F, hz₂V⟩
                exact ⟨coe x, Or.inr ⟨x, hxF, rfl⟩, hxU, hxV⟩
      obtain ⟨z, hz⟩ := hS.sober hF'irr hF'cl
      have hz' : closure ({z} : Set (ClosedExtension X)) = F' := hz
      cases z with
      | bot =>
        obtain ⟨x, hxF⟩ := hFirr.1
        have hmem : (coe x : ClosedExtension X) ∈ closure ({bot} : Set (ClosedExtension X)) := by
          rw [hz']; exact Or.inr ⟨x, hxF, rfl⟩
        obtain ⟨w, hwU, hwEq⟩ :=
          mem_closure_iff.mp hmem (coe '' univ) (isOpen_coe_image isOpen_univ) ⟨x, trivial, rfl⟩
        rw [mem_singleton_iff.mp hwEq] at hwU
        exact (bot_notMem_coe_image univ hwU).elim
      | coe x =>
        refine ⟨x, ?_⟩
        change closure ({x} : Set X) = F
        ext y
        constructor
        · intro hycl
          have hmem : (coe y : ClosedExtension X) ∈ closure ({coe x} : Set (ClosedExtension X)) :=
            specLE_ce_iff.mpr (Or.inr ⟨y, x, rfl, rfl, hycl⟩)
          rw [hz'] at hmem
          rcases hmem with h | ⟨a, haF, haeq⟩
          · cases h
          · exact coe_injective haeq ▸ haF
        · intro hyF
          have hyF' : (coe y : ClosedExtension X) ∈ F' := Or.inr ⟨y, hyF, rfl⟩
          rw [← hz'] at hyF'
          rcases specLE_ce_iff.mp hyF' with h | ⟨_, _, hx1, hy1, hxy⟩
          · cases h
          · cases coe_injective hx1; cases coe_injective hy1; exact hxy⟩
    exact {}
  · intro hS
    have : QuasiSober (ClosedExtension X) := ⟨fun {F} hFirr hFcl ↦ by
      let F₀ : Set X := coe ⁻¹' F
      by_cases hF0ne : F₀.Nonempty
      · have hF0cl : IsClosed F₀ := hFcl.preimage isOpenEmbedding_coe.continuous
        have hF0irr : IsIrreducible F₀ := by
          refine ⟨hF0ne, fun U V hUo hVo ⟨a, haF, haU⟩ ⟨b, hbF, hbV⟩ ↦ ?_⟩
          obtain ⟨z, hzF, hzU, hzV⟩ := hFirr.2 (coe '' U) (coe '' V)
            (isOpen_coe_image hUo) (isOpen_coe_image hVo)
            ⟨coe a, haF, a, haU, rfl⟩ ⟨coe b, hbF, b, hbV, rfl⟩
          obtain ⟨c, hcU, rfl⟩ := hzU
          obtain ⟨c', hc'V, hceq⟩ := hzV
          exact ⟨c, hzF, hcU, coe_injective hceq ▸ hc'V⟩
        obtain ⟨x, hx⟩ := hS.sober hF0irr hF0cl
        have hx' : closure ({x} : Set X) = F₀ := hx
        refine ⟨coe x, ?_⟩
        change closure ({coe x} : Set (ClosedExtension X)) = F
        ext z
        cases z with
        | bot =>
          refine ⟨fun _ ↦ ?_, fun _ ↦ specLE_ce_iff.mpr (Or.inl rfl)⟩
          obtain ⟨a, ha⟩ := hF0ne
          have hmem : (bot : ClosedExtension X) ∈ closure ({coe a} : Set (ClosedExtension X)) :=
            specLE_ce_iff.mpr (Or.inl rfl)
          exact hFcl.closure_subset_iff.mpr (singleton_subset_iff.mpr ha) hmem
        | coe y =>
          have h1 : SpecLE y x ↔ y ∈ F₀ := by
            simpa only [SpecLE, eq_iff_iff] using congrFun (congrArg Membership.mem hx') y
          change SpecLE (coe y) (coe x) ↔ y ∈ F₀
          rw [← h1, specLE_ce_iff]
          constructor
          · rintro (h | ⟨_, _, hx1, hy1, hxy⟩)
            · cases h
            · cases coe_injective hx1; cases coe_injective hy1; exact hxy
          · intro h; exact Or.inr ⟨y, x, rfl, rfl, h⟩
      · rw [Set.not_nonempty_iff_eq_empty] at hF0ne
        have hFeq : F = {bot} := by
          ext z
          cases z with
          | bot =>
            refine ⟨fun _ ↦ rfl, fun _ ↦ ?_⟩
            obtain ⟨w, hw⟩ := hFirr.1
            cases w with
            | bot => exact hw
            | coe x =>
              have : x ∈ F₀ := hw
              rw [hF0ne] at this; exact this.elim
          | coe x =>
            refine ⟨fun hx ↦ ?_, fun h ↦ by cases h⟩
            have : x ∈ F₀ := hx
            rw [hF0ne] at this; exact this.elim
        refine ⟨bot, ?_⟩
        change closure ({bot} : Set (ClosedExtension X)) = F
        have hcl : IsClosed ({(bot : ClosedExtension X)} : Set (ClosedExtension X)) := by
          rw [← isOpen_compl_iff]
          have heq : ({(bot : ClosedExtension X)} : Set (ClosedExtension X))ᶜ = coe '' univ := by
            ext w; cases w with
            | bot => simp only [mem_compl_iff, mem_singleton_iff, not_true_eq_false, image_univ,
                mem_range, reduceCtorEq, exists_false]
            | coe y => exact ⟨fun _ ↦ ⟨y, trivial, rfl⟩, fun _ h ↦ by cases h⟩
          rw [heq]; exact isOpen_coe_image isOpen_univ
        rw [hFeq, hcl.closure_eq]⟩
    exact {}

private lemma coreCompact_ce_iff : CoreCompactSpace (ClosedExtension X) ↔ CoreCompactSpace X := by
  constructor
  · intro hCC
    refine ⟨fun U hUo x hxU ↦ ?_⟩
    obtain ⟨V, hVo, hxV, hVU, hwb⟩ :=
      hCC.exists_wayBelowOpen (coe '' U) (isOpen_coe_image hUo) (coe x) ⟨x, hxU, rfl⟩
    refine ⟨coe ⁻¹' V, isOpen_preimage_coe hVo, hxV,
      fun y hy ↦ by obtain ⟨a, haU, haeq⟩ := hVU hy; exact coe_injective haeq ▸ haU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ', hℱ'sub, hℱ'fin, hℱ'cov⟩ := hwb ((fun W ↦ coe '' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_coe_image (h𝒰o W hW))
      (by rintro _ ⟨y, hyU, rfl⟩
          obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hyU)
          exact mem_sUnion.mpr ⟨coe '' W, ⟨W, hW𝒰, rfl⟩, y, hyW, rfl⟩)
    refine ⟨(fun W' ↦ coe ⁻¹' W') '' ℱ', ?_, hℱ'fin.image _, fun y hy ↦ ?_⟩
    · rintro _ ⟨W', hW', rfl⟩
      obtain ⟨W, hW𝒰, rfl⟩ := hℱ'sub hW'
      dsimp only
      rwa [preimage_coe_image]
    · obtain ⟨W', hW', hyW'⟩ := mem_sUnion.mp (hℱ'cov hy)
      exact mem_sUnion.mpr ⟨coe ⁻¹' W', ⟨W', hW', rfl⟩, hyW'⟩
  · intro hCC
    refine ⟨fun U hUo z hzU ↦ ?_⟩
    rcases hUo with rfl | ⟨hnot, hpre⟩
    · refine ⟨univ, isOpen_univ, trivial, subset_rfl, fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨W, hW𝒰, hWb⟩ := mem_sUnion.mp (hcov (mem_univ (bot : ClosedExtension X)))
      rcases h𝒰o W hW𝒰 with rfl | ⟨hWnot, _⟩
      · exact ⟨{univ}, singleton_subset_iff.mpr hW𝒰, finite_singleton _, fun _ _ ↦
          mem_sUnion.mpr ⟨univ, mem_singleton _, trivial⟩⟩
      · exact (hWnot hWb).elim
    · cases z with
      | bot => exact (hnot hzU).elim
      | coe x =>
        obtain ⟨V₀, hV₀o, hxV₀, hV₀U, hwb⟩ := hCC.exists_wayBelowOpen _ hpre x hzU
        refine ⟨coe '' V₀, isOpen_coe_image hV₀o, ⟨x, hxV₀, rfl⟩,
          by rintro _ ⟨y, hy, rfl⟩; exact hV₀U hy, fun 𝒰 h𝒰o hcov ↦ ?_⟩
        obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ coe ⁻¹' W) '' 𝒰)
          (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_preimage_coe (h𝒰o W hW))
          (fun y hy ↦ by
            obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
            exact mem_sUnion.mpr ⟨coe ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hyW⟩)
        choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
        let ℱ : Set (Set (ClosedExtension X)) := range (fun p : ℱ₀ ↦ g p.val p.property)
        have := hℱ₀fin.to_subtype
        refine ⟨ℱ, by rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property, finite_range _, ?_⟩
        rintro _ ⟨y, hyV₀, rfl⟩
        obtain ⟨W₀, hW₀, hyW₀⟩ := mem_sUnion.mp (hℱ₀cov hyV₀)
        refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
        have hEq : coe ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
        have : y ∈ coe ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hyW₀
        exact this

private lemma locallyCompact_ce_iff :
    LocallyCompactSpace (ClosedExtension X) ↔ LocallyCompactSpace X := by
  constructor
  · intro hLC
    refine ⟨fun x s hs ↦ ?_⟩
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
      hLC.local_compact_nhds (coe x) (coe '' U) ((isOpen_coe_image hUo).mem_nhds ⟨x, hxU, rfl⟩)
    have hnot : (bot : ClosedExtension X) ∉ K := fun h ↦ bot_notMem_coe_image U (hKU h)
    refine ⟨coe ⁻¹' K, isOpenEmbedding_coe.continuous.continuousAt.preimage_mem_nhds hKnhds,
      fun y hy ↦ hUs (by obtain ⟨a, haU, haeq⟩ := hKU hy; exact coe_injective haeq ▸ haU),
      (isCompact_ce_of_notMem hnot).mp hKcomp⟩
  · intro hLC
    have : CompactSpace (ClosedExtension X) := compactSpace_ce
    refine ⟨fun z s hs ↦ ?_⟩
    cases z with
    | bot =>
      obtain ⟨U, hUs, hUo, hUb⟩ := mem_nhds_iff.mp hs
      rcases hUo with rfl | ⟨hnot, _⟩
      · exact ⟨univ, Filter.univ_mem, hUs, isCompact_univ⟩
      · exact (hnot hUb).elim
    | coe x =>
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        hLC.local_compact_nhds x (coe ⁻¹' U) ((isOpen_preimage_coe hUo).mem_nhds hxU)
      refine ⟨coe '' K, ?_, (image_mono hKU).trans (by rintro _ ⟨y, hy, rfl⟩; exact hUs hy),
        hKcomp.image isOpenEmbedding_coe.continuous⟩
      rw [← isOpenEmbedding_coe.map_nhds_eq x]
      exact Filter.image_mem_map hKnhds

private lemma scottTopology_ce_iff [T0Space X] :
    ScottTopologySpace (ClosedExtension X) ↔ ScottTopologySpace X := by
  have : T0Space (ClosedExtension X) := t0Space_ce
  have hsc_iff : ∀ W : Set (ClosedExtension X),
      IsScottOpenSpec W ↔ W = univ ∨ (bot ∉ W ∧ IsScottOpenSpec (coe ⁻¹' W)) := by
    intro W
    constructor
    · rintro ⟨hWsat, hWdir⟩
      rcases isSaturated_ce_iff.mp hWsat with rfl | ⟨hnot, hsat⟩
      · exact Or.inl rfl
      · refine Or.inr ⟨hnot, hsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
        let D' : Set (ClosedExtension X) := coe '' D
        have hD'dir : DirectedOn SpecLE D' := by
          rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
          obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
          exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_ce_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
            specLE_ce_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
        have hLUB' : IsSpecLUB D' (coe s) := by
          refine ⟨by rintro _ ⟨d, hd, rfl⟩
                     exact specLE_ce_iff.mpr (Or.inr ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
            fun u hu ↦ ?_⟩
          cases u with
          | bot =>
            obtain ⟨d, hd⟩ := hDne
            rcases specLE_ce_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, _, h, _⟩ <;> cases h
          | coe u₀ =>
            refine specLE_ce_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
            rcases specLE_ce_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
            · cases h
            · cases coe_injective hx; cases coe_injective hy; exact hxy
        obtain ⟨_, ⟨d, hd, rfl⟩, hzW⟩ := hWdir D' (hDne.image _) hD'dir (coe s) hLUB' hsW
        exact ⟨d, hd, hzW⟩
    · rintro (rfl | ⟨hnot, hsat, hdir⟩)
      · exact ⟨isOpen_univ.isSaturated, fun D ⟨d, hd⟩ _ _ _ _ ↦ ⟨d, hd, trivial⟩⟩
      · refine ⟨isSaturated_ce_iff.mpr (Or.inr ⟨hnot, hsat⟩), fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
        cases s with
        | bot => exact (hnot hsW).elim
        | coe s₀ =>
          let D₀ : Set X := coe ⁻¹' D
          have hD0ne : D₀.Nonempty := by
            by_contra hempty
            rw [Set.not_nonempty_iff_eq_empty] at hempty
            have hDeq : D = {bot} := by
              ext z
              cases z with
              | bot =>
                refine ⟨fun _ ↦ rfl, fun _ ↦ ?_⟩
                obtain ⟨w, hw⟩ := hDne
                cases w with
                | bot => exact hw
                | coe x =>
                  have : x ∈ D₀ := hw
                  rw [hempty] at this; exact this.elim
              | coe x =>
                refine ⟨fun hx ↦ ?_, fun h ↦ by cases h⟩
                have : x ∈ D₀ := hx
                rw [hempty] at this; exact this.elim
            have hlub0 : IsSpecLUB D bot := hDeq ▸ ⟨fun d hd ↦ hd ▸ specLE_refl bot,
              fun u hu ↦ hu bot rfl⟩
            have hEq := hsLUB.eq hlub0
            cases hEq
          have hD0dir : DirectedOn SpecLE D₀ := by
            intro a ha b hb
            obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
            rcases specLE_ce_iff.mp hac with h | ⟨_, z, h1, rfl, haz⟩
            · cases h
            · cases coe_injective h1
              rcases specLE_ce_iff.mp hbc with h | ⟨_, z', h2, h3, hbz⟩
              · cases h
              · cases coe_injective h2; cases coe_injective h3
                exact ⟨z, hcD, haz, hbz⟩
          have hs0LUB : IsSpecLUB D₀ s₀ := by
            refine ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩
            · rcases specLE_ce_iff.mp (hsLUB.1 (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
              · cases h
              · cases coe_injective hx; cases coe_injective hy; exact hxy
            · have hub : ∀ z ∈ D, SpecLE z (coe u) := fun z hz ↦ by
                cases z with
                | bot => exact specLE_ce_iff.mpr (Or.inl rfl)
                | coe d => exact specLE_ce_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hz⟩)
              rcases specLE_ce_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨_, _, hx, hy, hxy⟩
              · cases h
              · cases coe_injective hx; cases coe_injective hy; exact hxy
          obtain ⟨d, hdD0, hdW⟩ := hdir D₀ hD0ne hD0dir s₀ hs0LUB hsW
          exact ⟨coe d, hdD0, hdW⟩
  constructor
  · intro hSc
    refine ⟨fun U ↦ ?_⟩
    have h := hSc.isOpen_iff_isScottOpenSpec (coe '' U)
    rw [hsc_iff] at h
    change ((coe '' U : Set (ClosedExtension X)) = univ ∨
      (bot ∉ coe '' U ∧ IsOpen (coe ⁻¹' (coe '' U)))) ↔ _ at h
    have hnot : (bot : ClosedExtension X) ∉ coe '' U := bot_notMem_coe_image U
    have hne : (coe '' U : Set (ClosedExtension X)) ≠ univ := fun heq ↦ hnot (heq ▸ trivial)
    simpa only [hne, hnot, not_false_eq_true, preimage_coe_image, true_and, false_or] using h
  · intro hSc
    refine ⟨fun W ↦ ?_⟩
    rw [hsc_iff]
    change (W = univ ∨ (bot ∉ W ∧ IsOpen (coe ⁻¹' W))) ↔ _
    rw [hSc.isOpen_iff_isScottOpenSpec]

end CEProps

end ClosedExtension

end ClosedExtension

/-! ## Part 2: Disjoint sum `X ⊕ Y`, discrete `ℕ`, and Scott-open `(ℕ, ≤)` -/

section DisjointSum

section SumProps

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private lemma t0Space_sum [T0Space X] [T0Space Y] : T0Space (X ⊕ Y) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | inl x₁ =>
    cases b with
    | inl x₂ =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpenMap_inl _ hUo)
      simpa only [mem_image, Sum.inl.injEq, exists_eq_right] using h
    | inr y₂ =>
      have h := (hab.mem_open_iff (isOpenMap_inl _ isOpen_univ)).mp ⟨x₁, trivial, rfl⟩
      simp only [image_univ, mem_range, reduceCtorEq, exists_false] at h
  | inr y₁ =>
    cases b with
    | inl x₂ =>
      have h := (hab.mem_open_iff (isOpenMap_inr _ isOpen_univ)).mp ⟨y₁, trivial, rfl⟩
      simp only [image_univ, mem_range, reduceCtorEq, exists_false] at h
    | inr y₂ =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro V hVo
      have h := hab.mem_open_iff (isOpenMap_inr _ hVo)
      simpa only [mem_image, Sum.inr.injEq, exists_eq_right] using h

private lemma specLE_sum_iff {a b : X ⊕ Y} :
    SpecLE a b ↔ (∃ x₁ x₂, a = Sum.inl x₁ ∧ b = Sum.inl x₂ ∧ SpecLE x₁ x₂) ∨
      (∃ y₁ y₂, a = Sum.inr y₁ ∧ b = Sum.inr y₂ ∧ SpecLE y₁ y₂) := by
  rw [specLE_iff_forall_isOpen]
  cases a with
  | inl x₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        refine Or.inl ⟨x₁, x₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hx₁ ↦ ?_⟩
        simpa using h (Sum.inl '' U) (isOpenMap_inl _ hUo) ⟨x₁, hx₁, rfl⟩
      · rintro (⟨_, _, h1, h2, hxy⟩ | ⟨_, _, h, _, _⟩)
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2
          intro U hUo hx₁
          exact specLE_iff_forall_isOpen.mp hxy (Sum.inl ⁻¹' U) (isOpen_sum_iff.mp hUo).1 hx₁
        · cases h
    | inr y₂ =>
      constructor
      · intro h
        have := h (Sum.inl '' univ) (isOpenMap_inl _ isOpen_univ) ⟨x₁, trivial, rfl⟩
        simp only [image_univ, mem_range, reduceCtorEq, exists_false] at this
      · rintro (⟨_, _, _, h, _⟩ | ⟨_, _, h, _, _⟩) <;> cases h
  | inr y₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        have := h (Sum.inr '' univ) (isOpenMap_inr _ isOpen_univ) ⟨y₁, trivial, rfl⟩
        simp only [image_univ, mem_range, reduceCtorEq, exists_false] at this
      · rintro (⟨_, _, h, _, _⟩ | ⟨_, _, _, h, _⟩) <;> cases h
    | inr y₂ =>
      constructor
      · intro h
        refine Or.inr ⟨y₁, y₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun V hVo hy₁ ↦ ?_⟩
        simpa using h (Sum.inr '' V) (isOpenMap_inr _ hVo) ⟨y₁, hy₁, rfl⟩
      · rintro (⟨_, _, h, _, _⟩ | ⟨_, _, h1, h2, hxy⟩)
        · cases h
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2
          intro U hUo hy₁
          exact specLE_iff_forall_isOpen.mp hxy (Sum.inr ⁻¹' U) (isOpen_sum_iff.mp hUo).2 hy₁

private lemma isSaturated_sum_iff {S : Set (X ⊕ Y)} :
    IsSaturated S ↔ IsSaturated (Sum.inl ⁻¹' S) ∧ IsSaturated (Sum.inr ⁻¹' S) := by
  simp only [isSaturated_iff_forall_specLE]
  constructor
  · intro h
    refine ⟨fun x hx x' hxx' ↦ h (Sum.inl x) hx (Sum.inl x')
        (specLE_sum_iff.mpr (Or.inl ⟨x, x', rfl, rfl, hxx'⟩)),
      fun y hy y' hyy' ↦ h (Sum.inr y) hy (Sum.inr y')
        (specLE_sum_iff.mpr (Or.inr ⟨y, y', rfl, rfl, hyy'⟩))⟩
  · rintro ⟨h1, h2⟩ a ha b hab
    rcases specLE_sum_iff.mp hab with ⟨x₁, x₂, rfl, rfl, h⟩ | ⟨y₁, y₂, rfl, rfl, h⟩
    · exact h1 x₁ ha x₂ h
    · exact h2 y₁ ha y₂ h

private lemma isCompact_sum_iff {K : Set (X ⊕ Y)} :
    IsCompact K ↔ IsCompact (Sum.inl ⁻¹' K) ∧ IsCompact (Sum.inr ⁻¹' K) := by
  have heq : K = (Sum.inl '' (Sum.inl ⁻¹' K)) ∪ (Sum.inr '' (Sum.inr ⁻¹' K)) := by
    ext z; cases z <;> simp
  constructor
  · intro hK
    have hc1 : IsCompact (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inl := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inl (Y := Y))
    have hc2 : IsCompact (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inr := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inr (X := X))
    exact ⟨(IsEmbedding.inl (Y := Y)).isCompact_iff.mpr hc1,
      (IsEmbedding.inr (X := X)).isCompact_iff.mpr hc2⟩
  · rintro ⟨h1, h2⟩
    rw [heq]
    exact (h1.image continuous_inl).union (h2.image continuous_inr)

private lemma tdSpace_sum_iff : TDSpace (X ⊕ Y) ↔ TDSpace X ∧ TDSpace Y := by
  constructor
  · intro hTD
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · have := (hTD.isLocallyClosed_singleton (Sum.inl x)).preimage continuous_inl
      convert this using 1; ext a; simp only [mem_singleton_iff, mem_preimage, Sum.inl.injEq]
    · have := (hTD.isLocallyClosed_singleton (Sum.inr y)).preimage continuous_inr
      convert this using 1; ext b; simp only [mem_singleton_iff, mem_preimage, Sum.inr.injEq]
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hX.isLocallyClosed_singleton x
      refine ⟨Sum.inl '' U, Sum.inl '' F, isOpenMap_inl _ hUo, isClosedMap_inl _ hFc, ?_⟩
      ext w
      cases w with
      | inl a =>
        have ha : a = x ↔ a ∈ U ∧ a ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) a
        simpa only [mem_singleton_iff, Sum.inl.injEq, mem_inter_iff, mem_image,
            exists_eq_right] using ha
      | inr _ => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_image, and_false,
          exists_false, and_self]
    | inr y =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hY.isLocallyClosed_singleton y
      refine ⟨Sum.inr '' U, Sum.inr '' F, isOpenMap_inr _ hUo, isClosedMap_inr _ hFc, ?_⟩
      ext w
      cases w with
      | inl _ => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_image, and_false,
          exists_false, and_self]
      | inr b =>
        have hb : b = y ↔ b ∈ U ∧ b ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) b
        simpa only [mem_singleton_iff, Sum.inr.injEq, mem_inter_iff, mem_image,
            exists_eq_right] using hb

private lemma dSpace_sum_iff [T0Space X] [T0Space Y] : DSpace (X ⊕ Y) ↔ DSpace X ∧ DSpace Y := by
  have : T0Space (X ⊕ Y) := t0Space_sum
  constructor
  · intro hD
    refine ⟨⟨inferInstance, fun D hDne hDdir ↦ ?_⟩, ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩⟩
    · let D' : Set (X ⊕ Y) := Sum.inl '' D
      have hD'dir : DirectedOn SpecLE D' := by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
        obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
        exact ⟨Sum.inl c, ⟨c, hc, rfl⟩, specLE_sum_iff.mpr (Or.inl ⟨a, c, rfl, rfl, hac⟩),
          specLE_sum_iff.mpr (Or.inl ⟨b, c, rfl, rfl, hbc⟩)⟩
      obtain ⟨s, hsLUB, hsCl⟩ := hD.exists_lub_and_mem_closure D' (hDne.image _) hD'dir
      cases s with
      | inr y =>
        obtain ⟨a, ha⟩ := hDne
        have := hsLUB.1 (Sum.inl a) ⟨a, ha, rfl⟩
        simp only [specLE_sum_iff, Sum.inl.injEq, reduceCtorEq, false_and, and_false, exists_false,
            Sum.inr.injEq, or_self] at this
      | inl s₀ =>
        refine ⟨s₀, ⟨fun d hd ↦ by simpa [specLE_sum_iff] using hsLUB.1 (Sum.inl d) ⟨d, hd, rfl⟩,
          fun u hu ↦ by
            have hub : ∀ z ∈ D', SpecLE z (Sum.inl u) := by
              rintro _ ⟨d, hd, rfl⟩; exact specLE_sum_iff.mpr (Or.inl ⟨d, u, rfl, rfl, hu d hd⟩)
            simpa [specLE_sum_iff] using hsLUB.2 (Sum.inl u) hub⟩, ?_⟩
        rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨z, hzU, hzD'⟩ := hsCl (Sum.inl '' U) (isOpenMap_inl _ hUo) ⟨s₀, hsU, rfl⟩
        obtain ⟨d, hdU, rfl⟩ := hzU
        exact ⟨d, hdU, by simpa only [mem_image, Sum.inl.injEq, exists_eq_right, D'] using hzD'⟩
    · let D' : Set (X ⊕ Y) := Sum.inr '' D
      have hD'dir : DirectedOn SpecLE D' := by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
        obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
        exact ⟨Sum.inr c, ⟨c, hc, rfl⟩, specLE_sum_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
          specLE_sum_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
      obtain ⟨s, hsLUB, hsCl⟩ := hD.exists_lub_and_mem_closure D' (hDne.image _) hD'dir
      cases s with
      | inl x =>
        obtain ⟨a, ha⟩ := hDne
        have := hsLUB.1 (Sum.inr a) ⟨a, ha, rfl⟩
        simp only [specLE_sum_iff, reduceCtorEq, Sum.inl.injEq, false_and, exists_false,
            Sum.inr.injEq, and_false, or_self] at this
      | inr s₀ =>
        refine ⟨s₀, ⟨fun d hd ↦ by simpa [specLE_sum_iff] using hsLUB.1 (Sum.inr d) ⟨d, hd, rfl⟩,
          fun u hu ↦ by
            have hub : ∀ z ∈ D', SpecLE z (Sum.inr u) := by
              rintro _ ⟨d, hd, rfl⟩; exact specLE_sum_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
            simpa [specLE_sum_iff] using hsLUB.2 (Sum.inr u) hub⟩, ?_⟩
        rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨z, hzU, hzD'⟩ := hsCl (Sum.inr '' U) (isOpenMap_inr _ hUo) ⟨s₀, hsU, rfl⟩
        obtain ⟨d, hdU, rfl⟩ := hzU
        exact ⟨d, hdU, by simpa only [mem_image, Sum.inr.injEq, exists_eq_right, D'] using hzD'⟩
  · rintro ⟨hX, hY⟩
    refine ⟨inferInstance, fun D ⟨z₀, hz₀⟩ hDdir ↦ ?_⟩
    cases z₀ with
    | inl x₀ =>
      have hsub : D = Sum.inl '' (Sum.inl ⁻¹' D) := by
        ext w
        cases w with
        | inl a => simp only [mem_image, mem_preimage, Sum.inl.injEq, exists_eq_right]
        | inr b =>
          simp only [mem_image, mem_preimage, reduceCtorEq, and_false, exists_false, iff_false]
          intro hb
          obtain ⟨c, _, hx0c, hbc⟩ := hDdir (Sum.inl x₀) hz₀ (Sum.inr b) hb
          rcases specLE_sum_iff.mp hx0c with ⟨_, _, _, rfl, _⟩ | ⟨_, _, h, _, _⟩
          · simp only [specLE_sum_iff, reduceCtorEq, Sum.inl.injEq, false_and, exists_false,
              Sum.inr.injEq, and_false, or_self] at hbc
          · simp only [reduceCtorEq] at h
      have hdir₀ : DirectedOn SpecLE (Sum.inl ⁻¹' D) := fun a ha b hb ↦ by
        obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inl a) ha (Sum.inl b) hb
        rcases specLE_sum_iff.mp hac with ⟨_, c₀, h1, rfl, h⟩ | ⟨_, _, h, _, _⟩
        · cases Sum.inl_injective h1
          exact ⟨c₀, hcD, h, by simpa [specLE_sum_iff] using hbc⟩
        · simp only [reduceCtorEq] at h
      obtain ⟨s, hsLUB, hsCl⟩ := hX.exists_lub_and_mem_closure (Sum.inl ⁻¹' D) ⟨x₀, hz₀⟩ hdir₀
      refine ⟨Sum.inl s, ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
      · rw [hsub] at hd; obtain ⟨a, ha, rfl⟩ := hd
        exact specLE_sum_iff.mpr (Or.inl ⟨a, s, rfl, rfl, hsLUB.1 a ha⟩)
      · cases u with
        | inr y =>
          have := hu (Sum.inl x₀) hz₀; simp only [specLE_sum_iff, Sum.inl.injEq, reduceCtorEq,
              false_and, and_false, exists_false, Sum.inr.injEq, or_self] at this
        | inl u₀ =>
          exact specLE_sum_iff.mpr (Or.inl ⟨s, u₀, rfl, rfl,
            hsLUB.2 u₀ fun a ha ↦ by simpa [specLE_sum_iff] using hu (Sum.inl a) ha⟩)
      · rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨a, haU, haD⟩ := hsCl (Sum.inl ⁻¹' U) (isOpen_sum_iff.mp hUo).1 hsU
        exact ⟨Sum.inl a, haU, haD⟩
    | inr y₀ =>
      have hsub : D = Sum.inr '' (Sum.inr ⁻¹' D) := by
        ext w
        cases w with
        | inr b => simp only [mem_image, mem_preimage, Sum.inr.injEq, exists_eq_right]
        | inl a =>
          simp only [mem_image, mem_preimage, reduceCtorEq, and_false, exists_false, iff_false]
          intro ha
          obtain ⟨c, _, hy0c, hac⟩ := hDdir (Sum.inr y₀) hz₀ (Sum.inl a) ha
          rcases specLE_sum_iff.mp hy0c with ⟨_, _, h, _, _⟩ | ⟨_, _, _, rfl, _⟩
          · simp only [reduceCtorEq] at h
          · simp only [specLE_sum_iff, Sum.inl.injEq, reduceCtorEq, false_and, and_false,
              exists_false, Sum.inr.injEq, or_self] at hac
      have hdir₀ : DirectedOn SpecLE (Sum.inr ⁻¹' D) := fun a ha b hb ↦ by
        obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inr a) ha (Sum.inr b) hb
        rcases specLE_sum_iff.mp hac with ⟨_, _, h, _, _⟩ | ⟨_, c₀, h1, rfl, h⟩
        · simp only [reduceCtorEq] at h
        · cases Sum.inr_injective h1
          exact ⟨c₀, hcD, h, by simpa [specLE_sum_iff] using hbc⟩
      obtain ⟨s, hsLUB, hsCl⟩ := hY.exists_lub_and_mem_closure (Sum.inr ⁻¹' D) ⟨y₀, hz₀⟩ hdir₀
      refine ⟨Sum.inr s, ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
      · rw [hsub] at hd; obtain ⟨b, hb, rfl⟩ := hd
        exact specLE_sum_iff.mpr (Or.inr ⟨b, s, rfl, rfl, hsLUB.1 b hb⟩)
      · cases u with
        | inl x =>
          have := hu (Sum.inr y₀) hz₀; simp only [specLE_sum_iff, reduceCtorEq, Sum.inl.injEq,
              false_and, exists_false, Sum.inr.injEq, and_false, or_self] at this
        | inr u₀ =>
          exact specLE_sum_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl,
            hsLUB.2 u₀ fun b hb ↦ by simpa [specLE_sum_iff] using hu (Sum.inr b) hb⟩)
      · rw [mem_closure_iff] at hsCl ⊢
        intro U hUo hsU
        obtain ⟨b, hbU, hbD⟩ := hsCl (Sum.inr ⁻¹' U) (isOpen_sum_iff.mp hUo).2 hsU
        exact ⟨Sum.inr b, hbU, hbD⟩

private lemma coherentSpace_sum_iff :
    CoherentSpace (X ⊕ Y) ↔ CoherentSpace X ∧ CoherentSpace Y := by
  constructor
  · intro hC
    refine ⟨⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩, ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩⟩
    · have hinter := hC.isCompact_inter (Sum.inl '' K₁) (Sum.inl '' K₂)
        (hc1.image continuous_inl)
        (isSaturated_sum_iff.mpr ⟨by simpa only [preimage_image_eq _ Sum.inl_injective] using hs1,
          by simpa only [preimage_inr_image_inl] using isOpen_empty.isSaturated⟩)
        (hc2.image continuous_inl)
        (isSaturated_sum_iff.mpr ⟨by simpa only [preimage_image_eq _ Sum.inl_injective] using hs2,
          by simpa only [preimage_inr_image_inl] using isOpen_empty.isSaturated⟩)
      have h1 := (isCompact_sum_iff.mp hinter).1
      simpa only [preimage_inter, preimage_image_eq _ Sum.inl_injective] using h1
    · have hinter := hC.isCompact_inter (Sum.inr '' K₁) (Sum.inr '' K₂)
        (hc1.image continuous_inr)
        (isSaturated_sum_iff.mpr ⟨by simpa using isOpen_empty.isSaturated,
          by simpa only [preimage_image_eq _ Sum.inr_injective] using hs1⟩)
        (hc2.image continuous_inr)
        (isSaturated_sum_iff.mpr ⟨by simpa using isOpen_empty.isSaturated,
          by simpa only [preimage_image_eq _ Sum.inr_injective] using hs2⟩)
      have h2 := (isCompact_sum_iff.mp hinter).2
      simpa only [preimage_inter, preimage_image_eq _ Sum.inr_injective] using h2
  · rintro ⟨hX, hY⟩
    refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ isCompact_sum_iff.mpr ⟨?_, ?_⟩⟩
    · exact hX.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).1 (isSaturated_sum_iff.mp hs1).1
        (isCompact_sum_iff.mp hc2).1 (isSaturated_sum_iff.mp hs2).1
    · exact hY.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).2 (isSaturated_sum_iff.mp hs1).2
        (isCompact_sum_iff.mp hc2).2 (isSaturated_sum_iff.mp hs2).2

private lemma wellFiltered_sum_iff :
    WellFilteredSpace (X ⊕ Y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y := by
  constructor
  · intro hWF
    refine ⟨⟨fun 𝒦 hKne hKdir hKcs U hUo hsub ↦ ?_⟩,
      ⟨fun 𝒦 hKne hKdir hKcs U hUo hsub ↦ ?_⟩⟩
    · let 𝒦' : Set (Set (X ⊕ Y)) := (fun K ↦ Sum.inl '' K) '' 𝒦
      have hK'dir : DirectedOn (· ⊇ ·) 𝒦' := by
        rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
        obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
        exact ⟨Sum.inl '' K₃, ⟨K₃, hK₃, rfl⟩, image_mono h1, image_mono h2⟩
      have hK'cs : ∀ K' ∈ 𝒦', IsCompact K' ∧ IsSaturated K' := by
        rintro _ ⟨K, hK, rfl⟩
        exact ⟨(hKcs K hK).1.image continuous_inl,
          isSaturated_sum_iff.mpr ⟨by simpa [preimage_image_eq _ Sum.inl_injective] using
            (hKcs K hK).2, by simpa only [preimage_inr_image_inl] using isOpen_empty.isSaturated⟩⟩
      have hsub' : ⋂₀ 𝒦' ⊆ Sum.inl '' U := by
        intro z hz
        obtain ⟨K₀, hK₀⟩ := hKne
        obtain ⟨x, _, rfl⟩ := hz (Sum.inl '' K₀) ⟨K₀, hK₀, rfl⟩
        exact ⟨x, hsub fun K hK ↦ by simpa using hz (Sum.inl '' K) ⟨K, hK, rfl⟩, rfl⟩
      obtain ⟨_, ⟨K, hK, rfl⟩, hKU⟩ := hWF.exists_subset_of_sInter_subset 𝒦' (hKne.image _)
        hK'dir hK'cs (Sum.inl '' U) (isOpenMap_inl _ hUo) hsub'
      exact ⟨K, hK, fun x hx ↦ by simpa using hKU ⟨x, hx, rfl⟩⟩
    · let 𝒦' : Set (Set (X ⊕ Y)) := (fun K ↦ Sum.inr '' K) '' 𝒦
      have hK'dir : DirectedOn (· ⊇ ·) 𝒦' := by
        rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
        obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
        exact ⟨Sum.inr '' K₃, ⟨K₃, hK₃, rfl⟩, image_mono h1, image_mono h2⟩
      have hK'cs : ∀ K' ∈ 𝒦', IsCompact K' ∧ IsSaturated K' := by
        rintro _ ⟨K, hK, rfl⟩
        exact ⟨(hKcs K hK).1.image continuous_inr,
          isSaturated_sum_iff.mpr ⟨by simpa using isOpen_empty.isSaturated,
            by simpa only [preimage_image_eq _ Sum.inr_injective] using (hKcs K hK).2⟩⟩
      have hsub' : ⋂₀ 𝒦' ⊆ Sum.inr '' U := by
        intro z hz
        obtain ⟨K₀, hK₀⟩ := hKne
        obtain ⟨y, _, rfl⟩ := hz (Sum.inr '' K₀) ⟨K₀, hK₀, rfl⟩
        exact ⟨y, hsub fun K hK ↦ by simpa using hz (Sum.inr '' K) ⟨K, hK, rfl⟩, rfl⟩
      obtain ⟨_, ⟨K, hK, rfl⟩, hKU⟩ := hWF.exists_subset_of_sInter_subset 𝒦' (hKne.image _)
        hK'dir hK'cs (Sum.inr '' U) (isOpenMap_inr _ hUo) hsub'
      exact ⟨K, hK, fun y hy ↦ by simpa using hKU ⟨y, hy, rfl⟩⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun 𝒦 hKne hKdir hKcs U hUo hsub ↦ ?_⟩
    let 𝒦₁ : Set (Set X) := (fun K ↦ Sum.inl ⁻¹' K) '' 𝒦
    let 𝒦₂ : Set (Set Y) := (fun K ↦ Sum.inr ⁻¹' K) '' 𝒦
    have h1dir : DirectedOn (· ⊇ ·) 𝒦₁ := by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
      exact ⟨Sum.inl ⁻¹' K₃, ⟨K₃, hK₃, rfl⟩, preimage_mono h1, preimage_mono h2⟩
    have h2dir : DirectedOn (· ⊇ ·) 𝒦₂ := by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h1, h2⟩ := hKdir K₁ hK₁ K₂ hK₂
      exact ⟨Sum.inr ⁻¹' K₃, ⟨K₃, hK₃, rfl⟩, preimage_mono h1, preimage_mono h2⟩
    obtain ⟨_, ⟨K₁, hK₁, rfl⟩, hK₁U⟩ := hX.exists_subset_of_sInter_subset 𝒦₁ (hKne.image _) h1dir
      (by rintro _ ⟨K, hK, rfl⟩; exact ⟨(isCompact_sum_iff.mp (hKcs K hK).1).1,
        (isSaturated_sum_iff.mp (hKcs K hK).2).1⟩)
      (Sum.inl ⁻¹' U) (isOpen_sum_iff.mp hUo).1
      (fun x hx ↦ hsub fun K hK ↦ hx (Sum.inl ⁻¹' K) ⟨K, hK, rfl⟩)
    obtain ⟨_, ⟨K₂, hK₂, rfl⟩, hK₂U⟩ := hY.exists_subset_of_sInter_subset 𝒦₂ (hKne.image _) h2dir
      (by rintro _ ⟨K, hK, rfl⟩; exact ⟨(isCompact_sum_iff.mp (hKcs K hK).1).2,
        (isSaturated_sum_iff.mp (hKcs K hK).2).2⟩)
      (Sum.inr ⁻¹' U) (isOpen_sum_iff.mp hUo).2
      (fun y hy ↦ hsub fun K hK ↦ hy (Sum.inr ⁻¹' K) ⟨K, hK, rfl⟩)
    obtain ⟨K, hK, hK1, hK2⟩ := hKdir K₁ hK₁ K₂ hK₂
    refine ⟨K, hK, fun z hz ↦ ?_⟩
    cases z with
    | inl x => exact hK₁U (hK1 hz)
    | inr y => exact hK₂U (hK2 hz)

private lemma soberSpace_sum_iff [T0Space X] [T0Space Y] :
    SoberSpace (X ⊕ Y) ↔ SoberSpace X ∧ SoberSpace Y := by
  have : T0Space (X ⊕ Y) := t0Space_sum
  constructor
  · intro hS
    have : QuasiSober X := ⟨fun {F} hFirr hFcl ↦ by
      have hF'cl : IsClosed (Sum.inl '' F : Set (X ⊕ Y)) := isClosedMap_inl (Y := Y) F hFcl
      have hF'irr : IsIrreducible (Sum.inl '' F : Set (X ⊕ Y)) :=
        hFirr.image _ continuous_inl.continuousOn
      obtain ⟨z, hz⟩ := hS.sober hF'irr hF'cl
      have hz' : closure ({z} : Set (X ⊕ Y)) = Sum.inl '' F := hz
      cases z with
      | inr y =>
        have hmem : (Sum.inr y : X ⊕ Y) ∈ Sum.inl '' F := hz' ▸ subset_closure rfl
        simp only [mem_image, reduceCtorEq, and_false, exists_false] at hmem
      | inl x =>
        refine ⟨x, ?_⟩
        change closure ({x} : Set X) = F
        ext a
        have := congrFun (congrArg Membership.mem hz') (Sum.inl a)
        change SpecLE a x ↔ a ∈ F
        have h1 : SpecLE (Sum.inl a : X ⊕ Y) (Sum.inl x) ↔ (Sum.inl a : X ⊕ Y) ∈ Sum.inl '' F := by
          simpa only [SpecLE, mem_image, Sum.inl.injEq, exists_eq_right, eq_iff_iff] using this
        simpa [specLE_sum_iff] using h1⟩
    have : QuasiSober Y := ⟨fun {F} hFirr hFcl ↦ by
      have hF'cl : IsClosed (Sum.inr '' F : Set (X ⊕ Y)) := isClosedMap_inr (X := X) F hFcl
      have hF'irr : IsIrreducible (Sum.inr '' F : Set (X ⊕ Y)) :=
        hFirr.image _ continuous_inr.continuousOn
      obtain ⟨z, hz⟩ := hS.sober hF'irr hF'cl
      have hz' : closure ({z} : Set (X ⊕ Y)) = Sum.inr '' F := hz
      cases z with
      | inl x =>
        have hmem : (Sum.inl x : X ⊕ Y) ∈ Sum.inr '' F := hz' ▸ subset_closure rfl
        simp only [mem_image, reduceCtorEq, and_false, exists_false] at hmem
      | inr y =>
        refine ⟨y, ?_⟩
        change closure ({y} : Set Y) = F
        ext b
        have := congrFun (congrArg Membership.mem hz') (Sum.inr b)
        change SpecLE b y ↔ b ∈ F
        have h1 : SpecLE (Sum.inr b : X ⊕ Y) (Sum.inr y) ↔ (Sum.inr b : X ⊕ Y) ∈ Sum.inr '' F := by
          simpa only [SpecLE, mem_image, Sum.inr.injEq, exists_eq_right, eq_iff_iff] using this
        simpa [specLE_sum_iff] using h1⟩
    exact ⟨{}, {}⟩
  · rintro ⟨hX, hY⟩
    have : QuasiSober (X ⊕ Y) := ⟨fun {F} hFirr hFcl ↦ by
      by_cases h1 : (Sum.inl ⁻¹' F).Nonempty
      · have h2empty : Sum.inr ⁻¹' F = ∅ := by
          by_contra hne
          obtain ⟨b, hb⟩ := Set.ne_empty_iff_nonempty.mp hne
          obtain ⟨a, ha⟩ := h1
          obtain ⟨z, _, hz1, hz2⟩ := hFirr.2 (Sum.inl '' univ) (Sum.inr '' univ)
            (isOpenMap_inl _ isOpen_univ) (isOpenMap_inr _ isOpen_univ)
            ⟨Sum.inl a, ha, a, trivial, rfl⟩ ⟨Sum.inr b, hb, b, trivial, rfl⟩
          rcases hz1 with ⟨_, _, rfl⟩
          simp only [image_univ, mem_range, reduceCtorEq, exists_false] at hz2
        have hF0cl : IsClosed (Sum.inl ⁻¹' F) := hFcl.preimage continuous_inl
        have hF0irr : IsIrreducible (Sum.inl ⁻¹' F) := by
          refine ⟨h1, fun U V hUo hVo ⟨a, haF, haU⟩ ⟨b, hbF, hbV⟩ ↦ ?_⟩
          obtain ⟨z, hzF, hzU, hzV⟩ := hFirr.2 (Sum.inl '' U) (Sum.inl '' V)
            (isOpenMap_inl _ hUo) (isOpenMap_inl _ hVo)
            ⟨Sum.inl a, haF, a, haU, rfl⟩ ⟨Sum.inl b, hbF, b, hbV, rfl⟩
          obtain ⟨c, hcU, rfl⟩ := hzU
          exact ⟨c, hzF, hcU, by simpa only [mem_image, Sum.inl.injEq, exists_eq_right] using hzV⟩
        obtain ⟨x, hx⟩ := hX.sober hF0irr hF0cl
        have hx' : closure ({x} : Set X) = Sum.inl ⁻¹' F := hx
        refine ⟨Sum.inl x, ?_⟩
        change closure ({Sum.inl x} : Set (X ⊕ Y)) = F
        ext z
        cases z with
        | inl a =>
          have ha : SpecLE a x ↔ a ∈ Sum.inl ⁻¹' F := by
            simpa only [SpecLE, mem_preimage,
                eq_iff_iff] using congrFun (congrArg Membership.mem hx') a
          change SpecLE (Sum.inl a) (Sum.inl x) ↔ a ∈ Sum.inl ⁻¹' F
          rw [← ha, specLE_sum_iff]; simp only [Sum.inl.injEq, exists_and_left, ↓existsAndEq,
              true_and, exists_eq_left', reduceCtorEq, false_and, and_self, exists_false, or_false]
        | inr b =>
          change SpecLE (Sum.inr b) (Sum.inl x) ↔ b ∈ Sum.inr ⁻¹' F
          rw [h2empty, specLE_sum_iff]; simp only [reduceCtorEq, Sum.inl.injEq, false_and,
              exists_false, Sum.inr.injEq, and_false, or_self, mem_empty_iff_false]
      · rw [Set.not_nonempty_iff_eq_empty] at h1
        have h2 : (Sum.inr ⁻¹' F).Nonempty := by
          obtain ⟨z, hz⟩ := hFirr.1
          cases z with
          | inl a =>
            have : a ∈ Sum.inl ⁻¹' F := hz
            rw [h1] at this; exact this.elim
          | inr b => exact ⟨b, hz⟩
        have hF0cl : IsClosed (Sum.inr ⁻¹' F) := hFcl.preimage continuous_inr
        have hF0irr : IsIrreducible (Sum.inr ⁻¹' F) := by
          refine ⟨h2, fun U V hUo hVo ⟨a, haF, haU⟩ ⟨b, hbF, hbV⟩ ↦ ?_⟩
          obtain ⟨z, hzF, hzU, hzV⟩ := hFirr.2 (Sum.inr '' U) (Sum.inr '' V)
            (isOpenMap_inr _ hUo) (isOpenMap_inr _ hVo)
            ⟨Sum.inr a, haF, a, haU, rfl⟩ ⟨Sum.inr b, hbF, b, hbV, rfl⟩
          obtain ⟨c, hcU, rfl⟩ := hzU
          exact ⟨c, hzF, hcU, by simpa only [mem_image, Sum.inr.injEq, exists_eq_right] using hzV⟩
        obtain ⟨y, hy⟩ := hY.sober hF0irr hF0cl
        have hy' : closure ({y} : Set Y) = Sum.inr ⁻¹' F := hy
        refine ⟨Sum.inr y, ?_⟩
        change closure ({Sum.inr y} : Set (X ⊕ Y)) = F
        ext z
        cases z with
        | inl a =>
          change SpecLE (Sum.inl a) (Sum.inr y) ↔ a ∈ Sum.inl ⁻¹' F
          rw [h1, specLE_sum_iff]; simp only [Sum.inl.injEq, reduceCtorEq, false_and, and_false,
              exists_false, Sum.inr.injEq, or_self, mem_empty_iff_false]
        | inr b =>
          have hb : SpecLE b y ↔ b ∈ Sum.inr ⁻¹' F := by
            simpa only [SpecLE, mem_preimage,
                eq_iff_iff] using congrFun (congrArg Membership.mem hy') b
          change SpecLE (Sum.inr b) (Sum.inr y) ↔ b ∈ Sum.inr ⁻¹' F
          rw [← hb, specLE_sum_iff]; simp⟩
    exact {}

private lemma coreCompact_sum_iff :
    CoreCompactSpace (X ⊕ Y) ↔ CoreCompactSpace X ∧ CoreCompactSpace Y := by
  constructor
  · intro hCC
    refine ⟨⟨fun U hUo x hxU ↦ ?_⟩, ⟨fun U hUo y hyU ↦ ?_⟩⟩
    · obtain ⟨V, hVo, hxV, hVU, hwb⟩ := hCC.exists_wayBelowOpen (Sum.inl '' U)
        (isOpenMap_inl _ hUo) (Sum.inl x) ⟨x, hxU, rfl⟩
      refine ⟨Sum.inl ⁻¹' V, (isOpen_sum_iff.mp hVo).1, hxV, fun a ha ↦ by simpa using hVU ha,
        fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ', hℱ'sub, hℱ'fin, hℱ'cov⟩ := hwb ((fun W ↦ Sum.inl '' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpenMap_inl _ (h𝒰o W hW))
        (by rintro _ ⟨a, haU, rfl⟩
            obtain ⟨W, hW𝒰, haW⟩ := mem_sUnion.mp (hcov haU)
            exact mem_sUnion.mpr ⟨Sum.inl '' W, ⟨W, hW𝒰, rfl⟩, a, haW, rfl⟩)
      refine ⟨(fun W' ↦ Sum.inl ⁻¹' W') '' ℱ', ?_, hℱ'fin.image _, fun a ha ↦ ?_⟩
      · rintro _ ⟨W', hW', rfl⟩
        obtain ⟨W, hW𝒰, rfl⟩ := hℱ'sub hW'
        simpa only [preimage_image_eq _ Sum.inl_injective] using hW𝒰
      · obtain ⟨W', hW', haW'⟩ := mem_sUnion.mp (hℱ'cov ha)
        exact mem_sUnion.mpr ⟨Sum.inl ⁻¹' W', ⟨W', hW', rfl⟩, haW'⟩
    · obtain ⟨V, hVo, hyV, hVU, hwb⟩ := hCC.exists_wayBelowOpen (Sum.inr '' U)
        (isOpenMap_inr _ hUo) (Sum.inr y) ⟨y, hyU, rfl⟩
      refine ⟨Sum.inr ⁻¹' V, (isOpen_sum_iff.mp hVo).2, hyV, fun b hb ↦ by simpa using hVU hb,
        fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ', hℱ'sub, hℱ'fin, hℱ'cov⟩ := hwb ((fun W ↦ Sum.inr '' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpenMap_inr _ (h𝒰o W hW))
        (by rintro _ ⟨b, hbU, rfl⟩
            obtain ⟨W, hW𝒰, hbW⟩ := mem_sUnion.mp (hcov hbU)
            exact mem_sUnion.mpr ⟨Sum.inr '' W, ⟨W, hW𝒰, rfl⟩, b, hbW, rfl⟩)
      refine ⟨(fun W' ↦ Sum.inr ⁻¹' W') '' ℱ', ?_, hℱ'fin.image _, fun b hb ↦ ?_⟩
      · rintro _ ⟨W', hW', rfl⟩
        obtain ⟨W, hW𝒰, rfl⟩ := hℱ'sub hW'
        simpa only [preimage_image_eq _ Sum.inr_injective] using hW𝒰
      · obtain ⟨W', hW', hbW'⟩ := mem_sUnion.mp (hℱ'cov hb)
        exact mem_sUnion.mpr ⟨Sum.inr ⁻¹' W', ⟨W', hW', rfl⟩, hbW'⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUo z hzU ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨V₀, hV₀o, hxV₀, hV₀U, hwb⟩ :=
        hX.exists_wayBelowOpen (Sum.inl ⁻¹' U) (isOpen_sum_iff.mp hUo).1 x hzU
      refine ⟨Sum.inl '' V₀, isOpenMap_inl _ hV₀o, ⟨x, hxV₀, rfl⟩,
        by rintro _ ⟨a, ha, rfl⟩; exact hV₀U ha, fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inl ⁻¹' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact (isOpen_sum_iff.mp (h𝒰o W hW)).1)
        (fun a ha ↦ by
          obtain ⟨W, hW𝒰, haW⟩ := mem_sUnion.mp (hcov ha)
          exact mem_sUnion.mpr ⟨Sum.inl ⁻¹' W, ⟨W, hW𝒰, rfl⟩, haW⟩)
      choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
      let ℱ : Set (Set (X ⊕ Y)) := range (fun p : ℱ₀ ↦ g p.val p.property)
      have := hℱ₀fin.to_subtype
      refine ⟨ℱ, by rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property, finite_range _, ?_⟩
      rintro _ ⟨a, haV₀, rfl⟩
      obtain ⟨W₀, hW₀, haW₀⟩ := mem_sUnion.mp (hℱ₀cov haV₀)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inl ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : a ∈ Sum.inl ⁻¹' g W₀ hW₀ := by rw [hEq]; exact haW₀
      exact this
    | inr y =>
      obtain ⟨V₀, hV₀o, hyV₀, hV₀U, hwb⟩ :=
        hY.exists_wayBelowOpen (Sum.inr ⁻¹' U) (isOpen_sum_iff.mp hUo).2 y hzU
      refine ⟨Sum.inr '' V₀, isOpenMap_inr _ hV₀o, ⟨y, hyV₀, rfl⟩,
        by rintro _ ⟨b, hb, rfl⟩; exact hV₀U hb, fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inr ⁻¹' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact (isOpen_sum_iff.mp (h𝒰o W hW)).2)
        (fun b hb ↦ by
          obtain ⟨W, hW𝒰, hbW⟩ := mem_sUnion.mp (hcov hb)
          exact mem_sUnion.mpr ⟨Sum.inr ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hbW⟩)
      choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
      let ℱ : Set (Set (X ⊕ Y)) := range (fun p : ℱ₀ ↦ g p.val p.property)
      have := hℱ₀fin.to_subtype
      refine ⟨ℱ, by rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property, finite_range _, ?_⟩
      rintro _ ⟨b, hbV₀, rfl⟩
      obtain ⟨W₀, hW₀, hbW₀⟩ := mem_sUnion.mp (hℱ₀cov hbV₀)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inr ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : b ∈ Sum.inr ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hbW₀
      exact this

private lemma locallyCompact_sum_iff :
    LocallyCompactSpace (X ⊕ Y) ↔ LocallyCompactSpace X ∧ LocallyCompactSpace Y := by
  constructor
  · intro hLC
    refine ⟨⟨fun x s hs ↦ ?_⟩, ⟨fun y s hs ↦ ?_⟩⟩
    · obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (Sum.inl x) (Sum.inl '' U)
        ((isOpenMap_inl _ hUo).mem_nhds ⟨x, hxU, rfl⟩)
      exact ⟨Sum.inl ⁻¹' K, continuous_inl.continuousAt.preimage_mem_nhds hKnhds,
        fun a ha ↦ hUs (by simpa using hKU ha), (isCompact_sum_iff.mp hKcomp).1⟩
    · obtain ⟨U, hUs, hUo, hyU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (Sum.inr y) (Sum.inr '' U)
        ((isOpenMap_inr _ hUo).mem_nhds ⟨y, hyU, rfl⟩)
      exact ⟨Sum.inr ⁻¹' K, continuous_inr.continuousAt.preimage_mem_nhds hKnhds,
        fun b hb ↦ hUs (by simpa using hKU hb), (isCompact_sum_iff.mp hKcomp).2⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun z s hs ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        hX.local_compact_nhds x (Sum.inl ⁻¹' U) ((isOpen_sum_iff.mp hUo).1.mem_nhds hxU)
      refine ⟨Sum.inl '' K, ?_, (image_mono hKU).trans (by rintro _ ⟨a, ha, rfl⟩; exact hUs ha),
        hKcomp.image continuous_inl⟩
      rw [← IsOpenEmbedding.inl.map_nhds_eq x]
      exact Filter.image_mem_map hKnhds
    | inr y =>
      obtain ⟨U, hUs, hUo, hyU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        hY.local_compact_nhds y (Sum.inr ⁻¹' U) ((isOpen_sum_iff.mp hUo).2.mem_nhds hyU)
      refine ⟨Sum.inr '' K, ?_, (image_mono hKU).trans (by rintro _ ⟨b, hb, rfl⟩; exact hUs hb),
        hKcomp.image continuous_inr⟩
      rw [← IsOpenEmbedding.inr.map_nhds_eq y]
      exact Filter.image_mem_map hKnhds

private lemma scottTopology_sum_iff :
    ScottTopologySpace (X ⊕ Y) ↔ ScottTopologySpace X ∧ ScottTopologySpace Y := by
  have hsc_iff : ∀ W : Set (X ⊕ Y),
      IsScottOpenSpec W ↔ IsScottOpenSpec (Sum.inl ⁻¹' W) ∧ IsScottOpenSpec (Sum.inr ⁻¹' W) := by
    intro W
    constructor
    · rintro ⟨hWsat, hWdir⟩
      refine ⟨⟨(isSaturated_sum_iff.mp hWsat).1, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩,
        ⟨(isSaturated_sum_iff.mp hWsat).2, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩⟩
      · let D' : Set (X ⊕ Y) := Sum.inl '' D
        have hD'dir : DirectedOn SpecLE D' := by
          rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
          obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
          exact ⟨Sum.inl c, ⟨c, hc, rfl⟩, specLE_sum_iff.mpr (Or.inl ⟨a, c, rfl, rfl, hac⟩),
            specLE_sum_iff.mpr (Or.inl ⟨b, c, rfl, rfl, hbc⟩)⟩
        have hLUB' : IsSpecLUB D' (Sum.inl s) :=
          ⟨by rintro _ ⟨d, hd, rfl⟩
              exact specLE_sum_iff.mpr (Or.inl ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
           fun u hu ↦ by
            cases u with
            | inr _ =>
              obtain ⟨d, hd⟩ := hDne
              have := hu (Sum.inl d) ⟨d, hd, rfl⟩; simp only [specLE_sum_iff, Sum.inl.injEq,
                  reduceCtorEq, false_and, and_false, exists_false, Sum.inr.injEq, or_self] at this
            | inl u₀ =>
              exact specLE_sum_iff.mpr (Or.inl ⟨s, u₀, rfl, rfl,
                hsLUB.2 u₀ fun d hd ↦ by simpa [specLE_sum_iff] using hu (Sum.inl d) ⟨d, hd, rfl⟩⟩)⟩
        obtain ⟨_, ⟨d, hd, rfl⟩, hdW⟩ := hWdir D' (hDne.image _) hD'dir (Sum.inl s) hLUB' hsW
        exact ⟨d, hd, hdW⟩
      · let D' : Set (X ⊕ Y) := Sum.inr '' D
        have hD'dir : DirectedOn SpecLE D' := by
          rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
          obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
          exact ⟨Sum.inr c, ⟨c, hc, rfl⟩, specLE_sum_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
            specLE_sum_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
        have hLUB' : IsSpecLUB D' (Sum.inr s) :=
          ⟨by rintro _ ⟨d, hd, rfl⟩
              exact specLE_sum_iff.mpr (Or.inr ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
           fun u hu ↦ by
            cases u with
            | inl _ =>
              obtain ⟨d, hd⟩ := hDne
              have := hu (Sum.inr d) ⟨d, hd, rfl⟩; simp only [specLE_sum_iff, reduceCtorEq,
                  Sum.inl.injEq, false_and, exists_false, Sum.inr.injEq, and_false, or_self] at this
            | inr u₀ =>
              exact specLE_sum_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl,
                hsLUB.2 u₀ fun d hd ↦ by simpa [specLE_sum_iff] using hu (Sum.inr d) ⟨d, hd, rfl⟩⟩)⟩
        obtain ⟨_, ⟨d, hd, rfl⟩, hdW⟩ := hWdir D' (hDne.image _) hD'dir (Sum.inr s) hLUB' hsW
        exact ⟨d, hd, hdW⟩
    · rintro ⟨⟨hs1, hd1⟩, ⟨hs2, hd2⟩⟩
      refine ⟨isSaturated_sum_iff.mpr ⟨hs1, hs2⟩, fun D ⟨z₀, hz₀⟩ hDdir s hsLUB hsW ↦ ?_⟩
      cases z₀ with
      | inl x₀ =>
        have hsub : D = Sum.inl '' (Sum.inl ⁻¹' D) := by
          ext w
          cases w with
          | inl a => simp only [mem_image, mem_preimage, Sum.inl.injEq, exists_eq_right]
          | inr b =>
            simp only [mem_image, mem_preimage, reduceCtorEq, and_false, exists_false, iff_false]
            intro hb
            obtain ⟨c, _, h1, h2⟩ := hDdir (Sum.inl x₀) hz₀ (Sum.inr b) hb
            rcases specLE_sum_iff.mp h1 with ⟨_, _, _, rfl, _⟩ | ⟨_, _, h, _, _⟩
            · simp only [specLE_sum_iff, reduceCtorEq, Sum.inl.injEq, false_and, exists_false,
                Sum.inr.injEq, and_false, or_self] at h2
            · simp only [reduceCtorEq] at h
        cases s with
        | inr y =>
          have := hsLUB.1 (Sum.inl x₀) hz₀; simp only [specLE_sum_iff, Sum.inl.injEq, reduceCtorEq,
              false_and, and_false, exists_false, Sum.inr.injEq, or_self] at this
        | inl s₀ =>
          have hdir₀ : DirectedOn SpecLE (Sum.inl ⁻¹' D) := fun a ha b hb ↦ by
            obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inl a) ha (Sum.inl b) hb
            rcases specLE_sum_iff.mp hac with ⟨_, c₀, h1, rfl, h⟩ | ⟨_, _, h, _, _⟩
            · cases Sum.inl_injective h1
              exact ⟨c₀, hcD, h, by simpa [specLE_sum_iff] using hbc⟩
            · simp only [reduceCtorEq] at h
          have hlub₀ : IsSpecLUB (Sum.inl ⁻¹' D) s₀ :=
            ⟨fun d hd ↦ by simpa [specLE_sum_iff] using hsLUB.1 (Sum.inl d) hd,
             fun u hu ↦ by
              have hub : ∀ z ∈ D, SpecLE z (Sum.inl u) := fun z hz ↦ by
                rw [hsub] at hz; obtain ⟨d, hd, rfl⟩ := hz
                exact specLE_sum_iff.mpr (Or.inl ⟨d, u, rfl, rfl, hu d hd⟩)
              simpa [specLE_sum_iff] using hsLUB.2 (Sum.inl u) hub⟩
          obtain ⟨d, hdD, hdW⟩ := hd1 (Sum.inl ⁻¹' D) ⟨x₀, hz₀⟩ hdir₀ s₀ hlub₀ hsW
          exact ⟨Sum.inl d, hdD, hdW⟩
      | inr y₀ =>
        have hsub : D = Sum.inr '' (Sum.inr ⁻¹' D) := by
          ext w
          cases w with
          | inr b => simp only [mem_image, mem_preimage, Sum.inr.injEq, exists_eq_right]
          | inl a =>
            simp only [mem_image, mem_preimage, reduceCtorEq, and_false, exists_false, iff_false]
            intro ha
            obtain ⟨c, _, h1, h2⟩ := hDdir (Sum.inr y₀) hz₀ (Sum.inl a) ha
            rcases specLE_sum_iff.mp h1 with ⟨_, _, h, _, _⟩ | ⟨_, _, _, rfl, _⟩
            · simp only [reduceCtorEq] at h
            · simp only [specLE_sum_iff, Sum.inl.injEq, reduceCtorEq, false_and, and_false,
                exists_false, Sum.inr.injEq, or_self] at h2
        cases s with
        | inl x =>
          have := hsLUB.1 (Sum.inr y₀) hz₀; simp only [specLE_sum_iff, reduceCtorEq, Sum.inl.injEq,
              false_and, exists_false, Sum.inr.injEq, and_false, or_self] at this
        | inr s₀ =>
          have hdir₀ : DirectedOn SpecLE (Sum.inr ⁻¹' D) := fun a ha b hb ↦ by
            obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inr a) ha (Sum.inr b) hb
            rcases specLE_sum_iff.mp hac with ⟨_, _, h, _, _⟩ | ⟨_, c₀, h1, rfl, h⟩
            · simp only [reduceCtorEq] at h
            · cases Sum.inr_injective h1
              exact ⟨c₀, hcD, h, by simpa [specLE_sum_iff] using hbc⟩
          have hlub₀ : IsSpecLUB (Sum.inr ⁻¹' D) s₀ :=
            ⟨fun d hd ↦ by simpa [specLE_sum_iff] using hsLUB.1 (Sum.inr d) hd,
             fun u hu ↦ by
              have hub : ∀ z ∈ D, SpecLE z (Sum.inr u) := fun z hz ↦ by
                rw [hsub] at hz; obtain ⟨d, hd, rfl⟩ := hz
                exact specLE_sum_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
              simpa [specLE_sum_iff] using hsLUB.2 (Sum.inr u) hub⟩
          obtain ⟨d, hdD, hdW⟩ := hd2 (Sum.inr ⁻¹' D) ⟨y₀, hz₀⟩ hdir₀ s₀ hlub₀ hsW
          exact ⟨Sum.inr d, hdD, hdW⟩
  constructor
  · intro hSc
    refine ⟨⟨fun U ↦ ?_⟩, ⟨fun V ↦ ?_⟩⟩
    · have := hSc.isOpen_iff_isScottOpenSpec (Sum.inl '' U)
      rw [isOpen_sum_iff, hsc_iff] at this
      have hemp : IsScottOpenSpec (∅ : Set Y) :=
        ⟨isOpen_empty.isSaturated, fun _ _ _ _ _ h ↦ h.elim⟩
      simpa only [preimage_image_eq _ Sum.inl_injective, preimage_inr_image_inl, isOpen_empty,
          and_true, hemp] using this
    · have := hSc.isOpen_iff_isScottOpenSpec (Sum.inr '' V)
      rw [isOpen_sum_iff, hsc_iff] at this
      have hemp : IsScottOpenSpec (∅ : Set X) :=
        ⟨isOpen_empty.isSaturated, fun _ _ _ _ _ h ↦ h.elim⟩
      simpa only [preimage_inl_image_inr, isOpen_empty, preimage_image_eq _ Sum.inr_injective,
          true_and, hemp] using this
  · rintro ⟨hX, hY⟩
    refine ⟨fun W ↦ ?_⟩
    rw [isOpen_sum_iff, hsc_iff, hX.isOpen_iff_isScottOpenSpec, hY.isOpen_iff_isScottOpenSpec]

private lemma dense_sum_iff {S : Set (X ⊕ Y)} :
    Dense S ↔ Dense (Sum.inl ⁻¹' S) ∧ Dense (Sum.inr ⁻¹' S) := by
  simp only [dense_iff_inter_open]
  constructor
  · intro hS
    refine ⟨fun U hUo ⟨x, hxU⟩ ↦ ?_, fun V hVo ⟨y, hyV⟩ ↦ ?_⟩
    · obtain ⟨z, hzU, hzS⟩ := hS (Sum.inl '' U) (isOpenMap_inl _ hUo) ⟨Sum.inl x, x, hxU, rfl⟩
      obtain ⟨a, haU, rfl⟩ := hzU
      exact ⟨a, haU, hzS⟩
    · obtain ⟨z, hzV, hzS⟩ := hS (Sum.inr '' V) (isOpenMap_inr _ hVo) ⟨Sum.inr y, y, hyV, rfl⟩
      obtain ⟨b, hbV, rfl⟩ := hzV
      exact ⟨b, hbV, hzS⟩
  · rintro ⟨h1, h2⟩ U hUo ⟨z, hzU⟩
    cases z with
    | inl x =>
      obtain ⟨a, haU, haS⟩ := h1 (Sum.inl ⁻¹' U) (isOpen_sum_iff.mp hUo).1 ⟨x, hzU⟩
      exact ⟨Sum.inl a, haU, haS⟩
    | inr y =>
      obtain ⟨b, hbU, hbS⟩ := h2 (Sum.inr ⁻¹' U) (isOpen_sum_iff.mp hUo).2 ⟨y, hzU⟩
      exact ⟨Sum.inr b, hbU, hbS⟩

private lemma baireSpace_sum_iff : BaireSpace (X ⊕ Y) ↔ BaireSpace X ∧ BaireSpace Y := by
  constructor
  · intro hB
    refine ⟨⟨fun f hf_open hf_dense ↦ ?_⟩, ⟨fun f hf_open hf_dense ↦ ?_⟩⟩
    · let g : ℕ → Set (X ⊕ Y) := fun n ↦ Sum.inl '' f n ∪ Sum.inr '' univ
      have hgo : ∀ n, IsOpen (g n) := fun n ↦
        (isOpenMap_inl _ (hf_open n)).union (isOpenMap_inr _ isOpen_univ)
      have hgd : ∀ n, Dense (g n) := fun n ↦
        dense_sum_iff.mpr ⟨by simpa [g, preimage_image_eq _ Sum.inl_injective] using hf_dense n,
          by simp [g]⟩
      have hinter := (dense_sum_iff.mp (hB.baire_property g hgo hgd)).1
      simpa [g, preimage_iInter, preimage_image_eq _ Sum.inl_injective] using hinter
    · let g : ℕ → Set (X ⊕ Y) := fun n ↦ Sum.inl '' univ ∪ Sum.inr '' f n
      have hgo : ∀ n, IsOpen (g n) := fun n ↦
        (isOpenMap_inl _ isOpen_univ).union (isOpenMap_inr _ (hf_open n))
      have hgd : ∀ n, Dense (g n) := fun n ↦
        dense_sum_iff.mpr ⟨by simp [g],
          by simpa [g, preimage_image_eq _ Sum.inr_injective] using hf_dense n⟩
      have hinter := (dense_sum_iff.mp (hB.baire_property g hgo hgd)).2
      simpa [g, preimage_iInter, preimage_image_eq _ Sum.inr_injective] using hinter
  · rintro ⟨hX, hY⟩
    refine ⟨fun f hf_open hf_dense ↦ dense_sum_iff.mpr ⟨?_, ?_⟩⟩
    · simpa [preimage_iInter] using hX.baire_property (fun n ↦ Sum.inl ⁻¹' f n)
        (fun n ↦ (isOpen_sum_iff.mp (hf_open n)).1) (fun n ↦ (dense_sum_iff.mp (hf_dense n)).1)
    · simpa [preimage_iInter] using hY.baire_property (fun n ↦ Sum.inr ⁻¹' f n)
        (fun n ↦ (isOpen_sum_iff.mp (hf_open n)).2) (fun n ↦ (dense_sum_iff.mp (hf_dense n)).2)

private lemma compactSpace_sum_iff : CompactSpace (X ⊕ Y) ↔ CompactSpace X ∧ CompactSpace Y := by
  simp only [← isCompact_univ_iff]
  simpa only [preimage_univ] using (isCompact_sum_iff (K := (univ : Set (X ⊕ Y))))

private lemma firstCountable_sum_iff :
    FirstCountableTopology (X ⊕ Y) ↔ FirstCountableTopology X ∧ FirstCountableTopology Y := by
  constructor
  · intro _
    exact ⟨(IsEmbedding.inl (Y := Y)).firstCountableTopology,
      (IsEmbedding.inr (X := X)).firstCountableTopology⟩
  · rintro ⟨_, _⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x => rw [← (IsOpenEmbedding.inl (Y := Y)).map_nhds_eq x]; infer_instance
    | inr y => rw [← (IsOpenEmbedding.inr (X := X)).map_nhds_eq y]; infer_instance

private lemma secondCountable_sum_iff :
    SecondCountableTopology (X ⊕ Y) ↔ SecondCountableTopology X ∧ SecondCountableTopology Y :=
  ⟨fun _ ↦ ⟨(IsEmbedding.inl (Y := Y)).secondCountableTopology,
    (IsEmbedding.inr (X := X)).secondCountableTopology⟩,
   fun ⟨_, _⟩ ↦ inferInstance⟩

private lemma not_t1Space_sum_of_left (h : ¬T1Space X) : ¬T1Space (X ⊕ Y) :=
  fun _ ↦ h (IsEmbedding.inl (Y := Y)).t1Space

end SumProps

/-! ### Discrete `ℕ` satisfies all positive domain-theoretic predicates and is noncompact -/

section DiscreteNat

private lemma tdSpace_nat : TDSpace ℕ := ⟨fun n ↦ (isOpen_discrete {n}).isLocallyClosed⟩

private lemma dSpace_nat : DSpace ℕ := by
  refine ⟨inferInstance, fun D ⟨n₀, hn₀⟩ hDdir ↦ ?_⟩
  have hDeq : D = {n₀} := by
    ext m
    constructor
    · intro hm
      obtain ⟨k, _, h1, h2⟩ := hDdir n₀ hn₀ m hm
      have h1' : n₀ = k := by simpa only [SpecLE, isClosed_discrete, IsClosed.closure_eq,
          mem_singleton_iff] using h1
      have h2' : m = k := by simpa only [SpecLE, isClosed_discrete, IsClosed.closure_eq,
          mem_singleton_iff] using h2
      exact h2'.trans h1'.symm
    · intro h; exact h ▸ hn₀
  exact ⟨n₀, ⟨fun d hd ↦ by rw [hDeq] at hd; exact (mem_singleton_iff.mp hd) ▸ specLE_refl n₀,
    fun u hu ↦ hu n₀ hn₀⟩, subset_closure hn₀⟩

private lemma coherentSpace_nat : CoherentSpace ℕ :=
  ⟨fun _ _ hc1 _ hc2 _ ↦ hc1.inter hc2⟩

private lemma wellFiltered_nat : WellFilteredSpace ℕ := by
  refine ⟨fun 𝒦 ⟨K₀, hK₀⟩ hKdir hKcs U _ hsub ↦ ?_⟩
  have hK₀fin : K₀.Finite := isCompact_iff_finite.mp (hKcs K₀ hK₀).1
  have hdiff_fin : (K₀ \ U).Finite := hK₀fin.sdiff
  have hex : ∀ n ∈ K₀ \ U, ∃ K ∈ 𝒦, n ∉ K := fun n ⟨_, hnU⟩ ↦ by
    by_contra hall
    push Not at hall
    exact hnU (hsub hall)
  choose g hg𝒦 hgn using hex
  have hfold : ∀ (s : Finset ℕ), (∀ n ∈ s, n ∈ K₀ \ U) →
      ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ n ∈ s, n ∉ K := by
    intro s
    induction s using Finset.induction_on with
    | empty => intro _; exact ⟨K₀, hK₀, subset_rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | insert a t hat ih =>
      intro hs
      obtain ⟨K₁, hK₁, hK₁0, hK₁t⟩ := ih fun n hn ↦ hs n (Finset.mem_insert_of_mem hn)
      have ha : a ∈ K₀ \ U := hs a (Finset.mem_insert_self a t)
      obtain ⟨K₂, hK₂, h21, h2a⟩ := hKdir K₁ hK₁ (g a ha) (hg𝒦 a ha)
      refine ⟨K₂, hK₂, h21.trans hK₁0, fun n hn ↦ ?_⟩
      rcases Finset.mem_insert.mp hn with hn_eq | hnt
      · subst hn_eq; exact fun h ↦ hgn n ha (h2a h)
      · exact fun h ↦ hK₁t n hnt (h21 h)
  obtain ⟨K, hK, hKK₀, hKmiss⟩ :=
    hfold hdiff_fin.toFinset (fun n hn ↦ hdiff_fin.mem_toFinset.mp hn)
  refine ⟨K, hK, fun n hn ↦ ?_⟩
  by_contra hnU
  exact hKmiss n (hdiff_fin.mem_toFinset.mpr ⟨hKK₀ hn, hnU⟩) hn

private lemma soberSpace_nat : SoberSpace ℕ := by
  have : QuasiSober ℕ := ⟨fun {F} hFirr _ ↦ by
    obtain ⟨n₀, hn₀⟩ := hFirr.1
    refine ⟨n₀, ?_⟩
    change closure ({n₀} : Set ℕ) = F
    ext m
    constructor
    · intro hm
      have : m = n₀ := by simpa only [isClosed_discrete, IsClosed.closure_eq,
          mem_singleton_iff] using hm
      exact this ▸ hn₀
    · intro hm
      by_contra hne
      have hne' : m ≠ n₀ := fun h ↦ hne (by simp [h])
      obtain ⟨k, _, hk1, hk2⟩ := hFirr.2 {n₀} {m} (isOpen_discrete _) (isOpen_discrete _)
        ⟨n₀, hn₀, rfl⟩ ⟨m, hm, rfl⟩
      exact hne' ((mem_singleton_iff.mp hk2).symm.trans (mem_singleton_iff.mp hk1))⟩
  exact {}

private lemma coreCompact_nat : CoreCompactSpace ℕ :=
  ⟨fun U _ n hn ↦ ⟨{n}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hn,
    fun 𝒰 _ hcov ↦ by
      obtain ⟨W, hW𝒰, hnW⟩ := mem_sUnion.mp (hcov hn)
      exact ⟨{W}, singleton_subset_iff.mpr hW𝒰, finite_singleton _,
        fun m hm ↦ mem_sUnion.mpr ⟨W, mem_singleton _, (mem_singleton_iff.mp hm) ▸ hnW⟩⟩⟩⟩

private lemma scottTopology_nat : ScottTopologySpace ℕ :=
  ⟨fun U ↦ ⟨fun _ ↦ ⟨(isOpen_discrete U).isSaturated, fun D ⟨d, hd⟩ _ s hsLUB hsU ↦ by
      have hds : d = s := by simpa only [SpecLE, isClosed_discrete, IsClosed.closure_eq,
          mem_singleton_iff] using hsLUB.1 d hd
      exact ⟨d, hd, hds.symm ▸ hsU⟩⟩,
    fun _ ↦ isOpen_discrete U⟩⟩

private lemma not_compactSpace_nat : ¬CompactSpace ℕ :=
  fun h ↦ Set.infinite_univ (isCompact_iff_finite.mp h.isCompact_univ)

end DiscreteNat

/-! ### `NatScott`: `(ℕ, ≤)` with the upper-set Scott topology (non-Baire, non-`d`-space) -/

section NatScott

/-- `NatScott` is `ℕ` equipped with the upper-set topology (`∅` and `{k | n ≤ k.val}`), which is a
countable second-countable `T_D` coherent locally compact Scott-topology space that is neither
Baire nor a `d`-space. -/
@[ext]
structure NatScott : Type where
  /-- Underlying natural number. -/
  val : ℕ

namespace NatScott

/-- Upper ray `{k : NatScott | n ≤ k.val}`. -/
def ray (n : ℕ) : Set NatScott := {k | n ≤ k.val}

/-- Upper-set topology on `NatScott`: `U` is open iff `U = ∅` or `U = ray n` for some `n : ℕ`. -/
@[instance_reducible]
def instTop : TopologicalSpace NatScott where
  IsOpen U := U = ∅ ∨ ∃ n : ℕ, U = ray n
  isOpen_univ := Or.inr ⟨0, by ext k; simp only [mem_univ, ray, zero_le, ofPred_true]⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨m, rfl⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨n, rfl⟩
      · exact Or.inl (inter_empty _)
      · exact Or.inr ⟨max m n, by ext k; simp only [ray, mem_inter_iff, mem_ofPred_eq, sup_le_iff]⟩
  isOpen_sUnion S hS := by
    classical
    by_cases hne : (⋃₀ S).Nonempty
    · have hex : ∃ n : ℕ, ⟨n⟩ ∈ ⋃₀ S := by obtain ⟨⟨n⟩, hn⟩ := hne; exact ⟨n, hn⟩
      let m := Nat.find hex
      have hm : ⟨m⟩ ∈ ⋃₀ S := Nat.find_spec hex
      refine Or.inr ⟨m, ?_⟩
      ext ⟨k⟩
      constructor
      · intro hk
        exact Nat.find_min' hex hk
      · intro hmk
        obtain ⟨U, hUS, hmU⟩ := mem_sUnion.mp hm
        rcases hS U hUS with rfl | ⟨n, rfl⟩
        · exact hmU.elim
        · exact mem_sUnion.mpr ⟨ray n, hUS, le_trans (show n ≤ m from hmU) hmk⟩
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)

attribute [local instance] instTop

private lemma specLE_iff {a b : NatScott} : SpecLE a b ↔ a.val ≤ b.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    exact h (ray a.val) (Or.inr ⟨a.val, rfl⟩) (show a.val ≤ a.val from le_rfl)
  · intro hab U hUo haU
    rcases hUo with rfl | ⟨n, rfl⟩
    · exact haU.elim
    · exact le_trans (show n ≤ a.val from haU) hab

private lemma t0Space_ns : T0Space NatScott := by
  refine ⟨fun a b hab ↦ ?_⟩
  have h1 : a.val ≤ b.val := specLE_iff.mp (specLE_iff_specializes.mpr hab.symm.specializes)
  have h2 : b.val ≤ a.val := specLE_iff.mp (specLE_iff_specializes.mpr hab.specializes)
  exact NatScott.ext (le_antisymm h1 h2)

private lemma tdSpace_ns : TDSpace NatScott := by
  refine ⟨fun n ↦ ?_⟩
  refine ⟨ray n.val, (ray (n.val + 1))ᶜ, Or.inr ⟨n.val, rfl⟩,
    isOpen_compl_iff.mp (by rw [compl_compl]; exact Or.inr ⟨n.val + 1, rfl⟩), ?_⟩
  ext k
  constructor
  · intro h
    have hk : k = n := mem_singleton_iff.mp h
    subst hk
    exact ⟨show k.val ≤ k.val from le_rfl, by change ¬(k.val + 1 ≤ k.val); omega⟩
  · rintro ⟨h1, h2⟩
    change n.val ≤ k.val at h1
    change ¬(n.val + 1 ≤ k.val) at h2
    exact mem_singleton_iff.mpr (NatScott.ext (by omega))

private lemma isSaturated_iff {S : Set NatScott} :
    IsSaturated S ↔ S = ∅ ∨ ∃ n : ℕ, S = ray n := by
  classical
  rw [isSaturated_iff_forall_specLE]
  constructor
  · intro h
    by_cases hne : S.Nonempty
    · have hex : ∃ n : ℕ, ⟨n⟩ ∈ S := by obtain ⟨⟨n⟩, hn⟩ := hne; exact ⟨n, hn⟩
      let m := Nat.find hex
      refine Or.inr ⟨m, ?_⟩
      ext ⟨k⟩
      constructor
      · intro hk; exact Nat.find_min' hex hk
      · intro hmk; exact h ⟨m⟩ (Nat.find_spec hex) ⟨k⟩ (specLE_iff.mpr hmk)
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)
  · rintro (rfl | ⟨n, rfl⟩) a ha b hab
    · exact ha.elim
    · exact le_trans (show n ≤ a.val from ha) (specLE_iff.mp hab)

private lemma isCompact_ray (n : ℕ) : IsCompact (ray n) := by
  refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show n ≤ (⟨n⟩ : NatScott).val from le_rfl))
  refine ⟨{i}, fun k hk ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
  rcases hUo i with hEq | ⟨m, hEq⟩
  · rw [hEq] at hi; exact hi.elim
  · rw [hEq] at hi ⊢; exact le_trans (show m ≤ n from hi) (show n ≤ k.val from hk)

private lemma coherentSpace_ns : CoherentSpace NatScott := by
  refine ⟨fun K₁ K₂ _ hs1 _ hs2 ↦ ?_⟩
  rcases isSaturated_iff.mp hs1 with rfl | ⟨m, rfl⟩
  · simp only [empty_subset, inf_of_le_left, finite_empty, Finite.isCompact]
  · rcases isSaturated_iff.mp hs2 with rfl | ⟨n, rfl⟩
    · simp only [empty_subset, inf_of_le_right, finite_empty, Finite.isCompact]
    · have heq : ray m ∩ ray n = ray (max m n) := by ext k; simp only [ray, mem_inter_iff,
        mem_ofPred_eq, sup_le_iff]
      rw [heq]
      exact isCompact_ray (max m n)

private lemma coreCompact_ns : CoreCompactSpace NatScott := by
  refine ⟨fun U hUo n hnU ↦ ?_⟩
  rcases hUo with rfl | ⟨m, rfl⟩
  · exact hnU.elim
  · refine ⟨ray m, Or.inr ⟨m, rfl⟩, hnU, subset_rfl, fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨W, hW𝒰, hmW⟩ := mem_sUnion.mp (hcov (show m ≤ (⟨m⟩ : NatScott).val from le_rfl))
    refine ⟨{W}, singleton_subset_iff.mpr hW𝒰, finite_singleton _, fun k hk ↦ ?_⟩
    refine mem_sUnion.mpr ⟨W, mem_singleton _, ?_⟩
    rcases h𝒰o W hW𝒰 with rfl | ⟨p, rfl⟩
    · exact hmW.elim
    · exact le_trans (show p ≤ m from hmW) (show m ≤ k.val from hk)

private lemma secondCountable_ns : SecondCountableTopology NatScott := by
  refine ⟨⟨range ray, countable_range _, ?_⟩⟩
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · rintro (rfl | ⟨n, rfl⟩)
    · exact @isOpen_empty _ (generateFrom (range ray))
    · exact GenerateOpen.basic _ ⟨n, rfl⟩
  · intro hgen
    induction hgen with
    | basic _ h => obtain ⟨n, rfl⟩ := h; exact Or.inr ⟨n, rfl⟩
    | univ => exact isOpen_univ
    | inter _ _ _ _ h1 h2 => exact h1.inter h2
    | sUnion _ _ ih => exact isOpen_sUnion ih

private lemma not_baireSpace_ns : ¬BaireSpace NatScott := by
  intro hB
  have hopen : ∀ n : ℕ, IsOpen (ray n) := fun n ↦ Or.inr ⟨n, rfl⟩
  have hdense : ∀ n : ℕ, Dense (ray n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨k, hkU⟩
    rcases hUo with rfl | ⟨m, rfl⟩
    · exact hkU.elim
    · exact ⟨⟨max n m⟩, le_max_right n m, le_max_left n m⟩
  have hinter := hB.baire_property ray hopen hdense
  have hempty : (⋂ n : ℕ, ray n) = ∅ := by
    ext ⟨k⟩
    simp only [mem_iInter, ray, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_forall]
    exact ⟨k + 1, by omega⟩
  rw [hempty] at hinter
  obtain ⟨_, _, hk⟩ := dense_iff_inter_open.mp hinter univ isOpen_univ ⟨⟨0⟩, trivial⟩
  exact hk

private lemma countable_ns : Countable NatScott :=
  Function.Injective.countable (fun _ _ h ↦ NatScott.ext h : Function.Injective NatScott.val)

end NatScott

end NatScott

end DisjointSum

/-! ## Part 3: `TopExt X` (adjoining an isolated dense top `⊤`, `¬Baire → Baire`) -/

section TopExt

/-- `TopExt X` adjoins an isolated specialisation top `top` to `X`. -/
inductive TopExt (X : Type) : Type
  | top : TopExt X
  | coe : X → TopExt X

namespace TopExt

/-- `TopExt.coe` is injective. -/
lemma coe_injective {X : Type} : Function.Injective (coe : X → TopExt X) :=
  fun _ _ h ↦ by injection h

/-- Equivalence `TopExt X ≃ Option X`. -/
def equivOption (X : Type) : TopExt X ≃ Option X where
  toFun | top => none | coe x => some x
  invFun | none => top | some x => coe x
  left_inv z := by cases z <;> rfl
  right_inv z := by cases z <;> rfl

/-- Topology on `TopExt X`: `U` is open iff `U = ∅` or `top ∈ U` and `coe ⁻¹' U` is open in `X`. -/
@[instance_reducible]
def instTop (X : Type) [TopologicalSpace X] : TopologicalSpace (TopExt X) where
  IsOpen U := U = ∅ ∨ (top ∈ U ∧ IsOpen (coe ⁻¹' U))
  isOpen_univ := Or.inr ⟨trivial, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUt, hUo⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hVt, hVo⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨⟨hUt, hVt⟩, hUo.inter hVo⟩
  isOpen_sUnion S hS := by
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨z, hz⟩ := hne
      obtain ⟨U, hUS, hzU⟩ := mem_sUnion.mp hz
      have htop : (top : TopExt X) ∈ ⋃₀ S := by
        rcases hS U hUS with rfl | ⟨hUt, _⟩
        · exact hzU.elim
        · exact mem_sUnion.mpr ⟨U, hUS, hUt⟩
      refine Or.inr ⟨htop, ?_⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hVS ↦ ?_
      rcases hS V hVS with rfl | ⟨_, hVo⟩
      · exact isOpen_empty
      · exact hVo
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)

section TEProps

variable {X : Type} [TopologicalSpace X]

attribute [local instance] instTop

omit [TopologicalSpace X] in
private lemma preimage_coe_insert (U : Set X) :
    (coe : X → TopExt X) ⁻¹' insert top (coe '' U) = U := by
  ext x
  constructor
  · rintro (h | ⟨a, haU, haeq⟩)
    · cases h
    · exact coe_injective haeq ▸ haU
  · intro hx; exact Or.inr ⟨x, hx, rfl⟩

private lemma isOpen_insert {U : Set X} (hU : IsOpen U) :
    IsOpen (insert (top : TopExt X) (coe '' U)) :=
  Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩

private lemma isOpen_preimage_coe {U : Set (TopExt X)} (hU : IsOpen U) :
    IsOpen ((coe : X → TopExt X) ⁻¹' U) := by
  rcases hU with rfl | ⟨_, hUo⟩
  · exact isOpen_empty
  · exact hUo

private lemma isOpen_singleton_top : IsOpen ({(top : TopExt X)} : Set (TopExt X)) :=
  Or.inr ⟨rfl, by
    have : (coe : X → TopExt X) ⁻¹' {top} = ∅ := by ext x; simp only [mem_preimage,
        mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    rw [this]; exact isOpen_empty⟩

private lemma isClosedEmbedding_coe : IsClosedEmbedding (coe : X → TopExt X) := by
  have hcont : Continuous (coe : X → TopExt X) := by
    rw [continuous_def]; exact fun _ hU ↦ isOpen_preimage_coe hU
  have hcl : IsClosed (range (coe : X → TopExt X)) := by
    rw [← isOpen_compl_iff]
    have heq : (range (coe : X → TopExt X))ᶜ = {top} := by
      ext z; cases z with
      | top => exact ⟨fun _ ↦ rfl, fun _ ⟨_, h⟩ ↦ by cases h⟩
      | coe x => exact ⟨fun h ↦ (h ⟨x, rfl⟩).elim, fun h ↦ by cases h⟩
    rw [heq]; exact isOpen_singleton_top
  have hind : IsInducing (coe : X → TopExt X) := by
    rw [isInducing_iff]
    apply TopologicalSpace.ext
    funext U
    apply propext
    constructor
    · intro hUo
      exact ⟨insert top (coe '' U), isOpen_insert hUo, preimage_coe_insert U⟩
    · rintro ⟨V, hVo, rfl⟩
      exact isOpen_preimage_coe hVo
  exact ⟨⟨hind, coe_injective⟩, hcl⟩

private lemma baireSpace_te : BaireSpace (TopExt X) := by
  refine ⟨fun f hf_open hf_dense ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have htopU : (top : TopExt X) ∈ U := by
    rcases hUo with rfl | ⟨hUt, _⟩
    · exact absurd rfl hUne.ne_empty
    · exact hUt
  refine ⟨top, htopU, mem_iInter.mpr fun n ↦ ?_⟩
  rcases hf_open n with hEq | ⟨hft, _⟩
  · obtain ⟨z, _, hz⟩ := dense_iff_inter_open.mp (hf_dense n) univ isOpen_univ ⟨top, trivial⟩
    rw [hEq] at hz; exact hz.elim
  · exact hft

private lemma t0Space_te [T0Space X] : T0Space (TopExt X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | top =>
    cases b with
    | top => rfl
    | coe y =>
      have := (hab.mem_open_iff isOpen_singleton_top).mp rfl
      cases this
  | coe x =>
    cases b with
    | top =>
      have := (hab.mem_open_iff isOpen_singleton_top).mpr rfl
      cases this
    | coe y =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpen_insert hUo)
      constructor
      · intro hx
        rcases h.mp (Or.inr ⟨x, hx, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · intro hy
        rcases h.mpr (Or.inr ⟨y, hy, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU

private lemma specLE_te_iff {a b : TopExt X} :
    SpecLE a b ↔ b = top ∨ ∃ x y, a = coe x ∧ b = coe y ∧ SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  cases b with
  | top =>
    constructor
    · intro _; exact Or.inl rfl
    · intro _ U hUo haU
      rcases hUo with rfl | ⟨hUt, _⟩
      · exact haU.elim
      · exact hUt
  | coe y =>
    cases a with
    | top =>
      constructor
      · intro h; cases (h {top} isOpen_singleton_top rfl)
      · rintro (h | ⟨_, _, h, _, _⟩) <;> cases h
    | coe x =>
      constructor
      · intro h
        refine Or.inr ⟨x, y, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hxU ↦ ?_⟩
        rcases h (insert top (coe '' U)) (isOpen_insert hUo) (Or.inr ⟨x, hxU, rfl⟩) with
          h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · rintro (h | ⟨_, _, h1, h2, hxy⟩)
        · cases h
        · cases coe_injective h1; cases coe_injective h2
          intro U hUo hxU
          exact specLE_iff_forall_isOpen.mp hxy (coe ⁻¹' U) (isOpen_preimage_coe hUo) hxU

private lemma isSaturated_te_iff {K : Set (TopExt X)} :
    IsSaturated K ↔ K = ∅ ∨ (top ∈ K ∧ IsSaturated ((coe : X → TopExt X) ⁻¹' K)) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    by_cases hne : K.Nonempty
    · obtain ⟨a, ha⟩ := hne
      refine Or.inr ⟨h a ha top (specLE_te_iff.mpr (Or.inl rfl)), fun x hx y hxy ↦ ?_⟩
      exact h (coe x) hx (coe y) (specLE_te_iff.mpr (Or.inr ⟨x, y, rfl, rfl, hxy⟩))
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)
  · rintro (rfl | ⟨htop, hsat⟩) a ha b hab
    · exact ha.elim
    · rcases specLE_te_iff.mp hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
      · exact htop
      · exact hsat x ha y hxy

private lemma isCompact_te_iff {K : Set (TopExt X)} :
    IsCompact K ↔ IsCompact ((coe : X → TopExt X) ⁻¹' K) := by
  constructor
  · intro hK
    have hK' : IsCompact (coe '' (coe ⁻¹' K)) := by
      have heq : (coe : X → TopExt X) '' (coe ⁻¹' K) = K ∩ range coe := by
        ext z
        cases z with
        | top => exact ⟨(by rintro ⟨_, _, h⟩; cases h), (by rintro ⟨_, _, h⟩; cases h)⟩
        | coe x => exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨coe_injective h ▸ ha, x, rfl⟩,
            fun ⟨h, _⟩ ↦ ⟨x, h, rfl⟩⟩
      rw [heq]; exact hK.inter_right isClosedEmbedding_coe.isClosed_range
    exact isClosedEmbedding_coe.isEmbedding.isCompact_iff.mpr hK'
  · intro hK
    classical
    have hc : IsCompact (coe '' (coe ⁻¹' K)) := hK.image isClosedEmbedding_coe.continuous
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo fun z hz ↦ by
      rcases hz with ⟨x, hx, rfl⟩; exact hcov hx
    by_cases htop : (top : TopExt X) ∈ K
    · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov htop)
      refine ⟨insert i₀ t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact mem_biUnion (Finset.mem_insert_self i₀ t) hi₀
      | coe x =>
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨x, hz, rfl⟩)
        exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · refine ⟨t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact (htop hz).elim
      | coe x => exact ht ⟨x, hz, rfl⟩

private lemma tdSpace_te_iff : TDSpace (TopExt X) ↔ TDSpace X := by
  constructor
  · intro hTD
    refine ⟨fun x ↦ ?_⟩
    have := (hTD.isLocallyClosed_singleton (coe x)).preimage isClosedEmbedding_coe.continuous
    convert this using 1
    ext y; exact ⟨fun h ↦ h ▸ rfl, fun h ↦ coe_injective h⟩
  · intro hTD
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | top => exact isOpen_singleton_top.isLocallyClosed
    | coe x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hTD.isLocallyClosed_singleton x
      refine ⟨insert top (coe '' U), coe '' F, isOpen_insert hUo,
        isClosedEmbedding_coe.isClosedMap F hFc, ?_⟩
      ext z
      cases z with
      | top => exact ⟨(by intro h; cases h), (by rintro ⟨_, _, _, h⟩; cases h)⟩
      | coe y =>
        have hy : y = x ↔ y ∈ U ∧ y ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) y
        constructor
        · intro h
          cases coe_injective h
          have h1 := hy.mp rfl
          exact ⟨Or.inr ⟨x, h1.1, rfl⟩, ⟨x, h1.2, rfl⟩⟩
        · rintro ⟨h1, ⟨b, hbF, hbeq⟩⟩
          cases coe_injective hbeq
          rcases h1 with h | ⟨a, haU, haeq⟩
          · cases h
          · cases coe_injective haeq
            exact congrArg coe (hy.mpr ⟨haU, hbF⟩)

private lemma compactSpace_te_iff : CompactSpace (TopExt X) ↔ CompactSpace X := by
  simp only [← isCompact_univ_iff]
  simpa only [preimage_univ] using (isCompact_te_iff (K := (univ : Set (TopExt X))))

private lemma locallyCompact_te_iff : LocallyCompactSpace (TopExt X) ↔ LocallyCompactSpace X := by
  constructor
  · intro hLC
    refine ⟨fun x s hs ↦ ?_⟩
    obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
    obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (coe x)
      (insert top (coe '' U)) ((isOpen_insert hUo).mem_nhds (Or.inr ⟨x, hxU, rfl⟩))
    refine ⟨coe ⁻¹' K, isClosedEmbedding_coe.continuous.continuousAt.preimage_mem_nhds hKnhds,
      fun y hy ↦ hUs ?_, isCompact_te_iff.mp hKcomp⟩
    rcases hKU hy with h | ⟨a, haU, haeq⟩
    · cases h
    · exact coe_injective haeq ▸ haU
  · intro hLC
    refine ⟨fun z s hs ↦ ?_⟩
    cases z with
    | top =>
      exact ⟨{top}, isOpen_singleton_top.mem_nhds rfl,
        singleton_subset_iff.mpr (mem_of_mem_nhds hs), isCompact_singleton⟩
    | coe x =>
      obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        hLC.local_compact_nhds x (coe ⁻¹' U) ((isOpen_preimage_coe hUo).mem_nhds hxU)
      obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.mp hKnhds
      have htopU : (top : TopExt X) ∈ U := by
        rcases hUo with rfl | ⟨hUt, _⟩
        · exact hxU.elim
        · exact hUt
      refine ⟨insert top (coe '' K),
        Filter.mem_of_superset ((isOpen_insert hWo).mem_nhds (Or.inr ⟨x, hxW, rfl⟩))
          (by rintro w (rfl | ⟨y, hy, rfl⟩)
              · exact Or.inl rfl
              · exact Or.inr ⟨y, hWK hy, rfl⟩),
        by rintro w (rfl | ⟨y, hy, rfl⟩)
           · exact hUs htopU
           · exact hUs (hKU hy),
        isCompact_te_iff.mpr (by rwa [preimage_coe_insert])⟩

private lemma coreCompact_te_iff : CoreCompactSpace (TopExt X) ↔ CoreCompactSpace X := by
  constructor
  · intro hCC
    refine ⟨fun U hUo x hxU ↦ ?_⟩
    obtain ⟨V, hVo, hxV, hVU, hwb⟩ :=
      hCC.exists_wayBelowOpen (insert top (coe '' U)) (isOpen_insert hUo)
        (coe x) (Or.inr ⟨x, hxU, rfl⟩)
    refine ⟨coe ⁻¹' V, isOpen_preimage_coe hVo, hxV,
      fun y hy ↦ by
        rcases hVU hy with h | ⟨a, haU, haeq⟩
        · cases h
        · exact coe_injective haeq ▸ haU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ', hℱ'sub, hℱ'fin, hℱ'cov⟩ := hwb ((fun W ↦ insert top (coe '' W)) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_insert (h𝒰o W hW))
      (by rintro z (rfl | ⟨y, hyU, rfl⟩)
          · obtain ⟨W, hW𝒰, _⟩ := mem_sUnion.mp (hcov hxU)
            exact mem_sUnion.mpr ⟨insert top (coe '' W), ⟨W, hW𝒰, rfl⟩, Or.inl rfl⟩
          · obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hyU)
            exact mem_sUnion.mpr ⟨insert top (coe '' W), ⟨W, hW𝒰, rfl⟩, Or.inr ⟨y, hyW, rfl⟩⟩)
    refine ⟨(fun W' ↦ coe ⁻¹' W') '' ℱ', ?_, hℱ'fin.image _, fun y hy ↦ ?_⟩
    · rintro _ ⟨W', hW', rfl⟩
      obtain ⟨W, hW𝒰, rfl⟩ := hℱ'sub hW'
      dsimp only
      rwa [preimage_coe_insert]
    · obtain ⟨W', hW', hyW'⟩ := mem_sUnion.mp (hℱ'cov hy)
      exact mem_sUnion.mpr ⟨coe ⁻¹' W', ⟨W', hW', rfl⟩, hyW'⟩
  · intro hCC
    refine ⟨fun U hUo z hzU ↦ ?_⟩
    rcases hUo with rfl | ⟨hUt, hpre⟩
    · exact hzU.elim
    · cases z with
      | top =>
        refine ⟨{top}, isOpen_singleton_top, rfl, singleton_subset_iff.mpr hUt,
          fun 𝒰 _ hcov ↦ ?_⟩
        obtain ⟨W, hW𝒰, hWt⟩ := mem_sUnion.mp (hcov hUt)
        exact ⟨{W}, singleton_subset_iff.mpr hW𝒰, finite_singleton _,
          fun w hw ↦ mem_sUnion.mpr ⟨W, mem_singleton _, (mem_singleton_iff.mp hw) ▸ hWt⟩⟩
      | coe x =>
        obtain ⟨V₀, hV₀o, hxV₀, hV₀U, hwb⟩ := hCC.exists_wayBelowOpen _ hpre x hzU
        refine ⟨insert top (coe '' V₀), isOpen_insert hV₀o, Or.inr ⟨x, hxV₀, rfl⟩,
          by rintro w (rfl | ⟨y, hy, rfl⟩)
             · exact hUt
             · exact hV₀U hy, fun 𝒰 h𝒰o hcov ↦ ?_⟩
        obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ coe ⁻¹' W) '' 𝒰)
          (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_preimage_coe (h𝒰o W hW))
          (fun y hy ↦ by
            obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
            exact mem_sUnion.mpr ⟨coe ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hyW⟩)
        obtain ⟨W₁, hW₁𝒰, hW₁t⟩ := mem_sUnion.mp (hcov hUt)
        choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
        let ℱ : Set (Set (TopExt X)) := insert W₁ (range (fun p : ℱ₀ ↦ g p.val p.property))
        have := hℱ₀fin.to_subtype
        refine ⟨ℱ, ?_, (finite_range _).insert W₁, ?_⟩
        · rintro W (rfl | ⟨p, rfl⟩)
          · exact hW₁𝒰
          · exact hg𝒰 p.val p.property
        · rintro w (rfl | ⟨y, hyV₀, rfl⟩)
          · exact mem_sUnion.mpr ⟨W₁, Or.inl rfl, hW₁t⟩
          · obtain ⟨W₀, hW₀, hyW₀⟩ := mem_sUnion.mp (hℱ₀cov hyV₀)
            refine mem_sUnion.mpr ⟨g W₀ hW₀, Or.inr ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
            have hEq : coe ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
            have : y ∈ coe ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hyW₀
            exact this

private lemma coherentSpace_te_iff : CoherentSpace (TopExt X) ↔ CoherentSpace X := by
  constructor
  · intro hC
    refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
    have hinter := hC.isCompact_inter (insert top (coe '' K₁)) (insert top (coe '' K₂))
      (isCompact_te_iff.mpr (by rwa [preimage_coe_insert]))
      (isSaturated_te_iff.mpr (Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩))
      (isCompact_te_iff.mpr (by rwa [preimage_coe_insert]))
      (isSaturated_te_iff.mpr (Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩))
    have hpre := isCompact_te_iff.mp hinter
    rw [preimage_inter, preimage_coe_insert, preimage_coe_insert] at hpre
    exact hpre
  · intro hC
    refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
    rcases isSaturated_te_iff.mp hs1 with rfl | ⟨_, hsat1⟩
    · simp only [empty_subset, inf_of_le_left, finite_empty, Finite.isCompact]
    · rcases isSaturated_te_iff.mp hs2 with rfl | ⟨_, hsat2⟩
      · simp only [empty_subset, inf_of_le_right, finite_empty, Finite.isCompact]
      · exact isCompact_te_iff.mpr (hC.isCompact_inter _ _ (isCompact_te_iff.mp hc1) hsat1
          (isCompact_te_iff.mp hc2) hsat2)

private lemma not_dSpace_te [T0Space X] (h : ¬DSpace X) : ¬DSpace (TopExt X) := by
  intro hD
  apply h
  refine ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩
  let D' : Set (TopExt X) := coe '' D
  have hD'dir : DirectedOn SpecLE D' := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
    exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
      specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
  obtain ⟨s, hsLUB, hsCl⟩ := hD.exists_lub_and_mem_closure D' (hDne.image _) hD'dir
  cases s with
  | top =>
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hsCl {top} isOpen_singleton_top rfl
    rw [mem_singleton_iff.mp hz1] at hz2
    rcases hz2 with ⟨_, _, hEq⟩; cases hEq
  | coe s₀ =>
    refine ⟨s₀, ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · rcases specLE_te_iff.mp (hsLUB.1 (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
      · cases h
      · cases coe_injective hx; cases coe_injective hy; exact hxy
    · have hub : ∀ z ∈ D', SpecLE z (coe u) := by
        rintro _ ⟨d, hd, rfl⟩; exact specLE_te_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
      rcases specLE_te_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨_, _, hx, hy, hxy⟩
      · cases h
      · cases coe_injective hx; cases coe_injective hy; exact hxy
    · rw [mem_closure_iff] at hsCl ⊢
      intro U hUo hsU
      obtain ⟨z, hzU, ⟨d, hd, rfl⟩⟩ := hsCl (insert top (coe '' U)) (isOpen_insert hUo)
        (Or.inr ⟨s₀, hsU, rfl⟩)
      rcases hzU with h | ⟨a, haU, haeq⟩
      · cases h
      · exact ⟨d, coe_injective haeq ▸ haU, hd⟩

private lemma not_scottTopology_te (h : ¬ScottTopologySpace X) :
    ¬ScottTopologySpace (TopExt X) := by
  intro hSc
  by_cases hdir : ∃ D : Set X, D.Nonempty ∧ DirectedOn SpecLE D ∧ ¬∃ u : X, ∀ d ∈ D, SpecLE d u
  · obtain ⟨D, hDne, hDdir, hno⟩ := hdir
    have hsc := (hSc.isOpen_iff_isScottOpenSpec {top}).mp isOpen_singleton_top
    let D' : Set (TopExt X) := coe '' D
    have hD'dir : DirectedOn SpecLE D' := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
      exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
        specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
    have hLUB : IsSpecLUB D' top := by
      refine ⟨fun _ _ ↦ specLE_te_iff.mpr (Or.inl rfl), fun u hu ↦ ?_⟩
      cases u with
      | top => exact specLE_refl top
      | coe u₀ =>
        exfalso
        refine hno ⟨u₀, fun d hd ↦ ?_⟩
        rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
    obtain ⟨_, ⟨d, _, rfl⟩, hz⟩ := hsc.2 D' (hDne.image _) hD'dir top hLUB rfl
    cases hz
  · push Not at hdir
    apply h
    refine ⟨fun U ↦ ?_⟩
    by_cases hU : U = ∅
    · subst hU
      exact ⟨fun _ ↦ ⟨isOpen_empty.isSaturated, fun _ _ _ _ _ he ↦ he.elim⟩,
        fun _ ↦ isOpen_empty⟩
    · let W : Set (TopExt X) := insert top (coe '' U)
      have hopen_iff : IsOpen W ↔ IsOpen U :=
        ⟨fun hWo ↦ by rw [← preimage_coe_insert U]; exact isOpen_preimage_coe hWo, isOpen_insert⟩
      have hsc_iff : IsScottOpenSpec W ↔ IsScottOpenSpec U := by
        constructor
        · rintro ⟨hWsat, hWdir⟩
          have hUsat : IsSaturated U := by
            rcases isSaturated_te_iff.mp hWsat with he | ⟨_, hpre⟩
            · exact absurd (he ▸ Or.inl rfl : (top : TopExt X) ∈ (∅ : Set (TopExt X))) id
            · rwa [preimage_coe_insert] at hpre
          refine ⟨hUsat, fun D hDne hDdir s hsLUB hsU ↦ ?_⟩
          let D' : Set (TopExt X) := coe '' D
          have hD'dir : DirectedOn SpecLE D' := by
            rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
            obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
            exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
              specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
          have hLUB' : IsSpecLUB D' (coe s) :=
            ⟨by rintro _ ⟨d, hd, rfl⟩
                exact specLE_te_iff.mpr (Or.inr ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
             fun u hu ↦ by
              cases u with
              | top => exact specLE_te_iff.mpr (Or.inl rfl)
              | coe u₀ =>
                refine specLE_te_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
                rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
                · cases h
                · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
          obtain ⟨_, ⟨d, hd, rfl⟩, hzW⟩ :=
            hWdir D' (hDne.image _) hD'dir (coe s) hLUB' (Or.inr ⟨s, hsU, rfl⟩)
          rcases hzW with h1 | ⟨a, haU, haeq⟩
          · cases h1
          · exact ⟨d, hd, coe_injective haeq ▸ haU⟩
        · rintro ⟨hUsat, hUdir⟩
          have hWsat : IsSaturated W :=
            isSaturated_te_iff.mpr (Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩)
          refine ⟨hWsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
          by_cases htopD : (top : TopExt X) ∈ D
          · exact ⟨top, htopD, Or.inl rfl⟩
          · let D₀ : Set X := coe ⁻¹' D
            have hDeq : D = coe '' D₀ := by
              ext z
              cases z with
              | top => exact ⟨fun h ↦ (htopD h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
              | coe a => exact ⟨fun h ↦ ⟨a, h, rfl⟩, fun ⟨b, hb, h⟩ ↦ coe_injective h ▸ hb⟩
            have hD0ne : D₀.Nonempty := by
              obtain ⟨z, hz⟩ := hDne
              cases z with
              | top => exact (htopD hz).elim
              | coe a => exact ⟨a, hz⟩
            have hD0dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
              obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
              cases c with
              | top => exact (htopD hcD).elim
              | coe c₀ =>
                refine ⟨c₀, hcD, ?_, ?_⟩
                · rcases specLE_te_iff.mp hac with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
                · rcases specLE_te_iff.mp hbc with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
            cases s with
            | top =>
              obtain ⟨u₀, hu₀⟩ := hdir D₀ hD0ne hD0dir
              have hub : ∀ z ∈ D, SpecLE z (coe u₀) := fun z hz ↦ by
                rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                exact specLE_te_iff.mpr (Or.inr ⟨d, u₀, rfl, rfl, hu₀ d hd⟩)
              rcases specLE_te_iff.mp (hsLUB.2 (coe u₀) hub) with h | ⟨_, _, h, _, _⟩ <;> cases h
            | coe s₀ =>
              have hs0U : s₀ ∈ U := by
                rcases hsW with h | ⟨a, haU, haeq⟩
                · cases h
                · exact coe_injective haeq ▸ haU
              have hlub₀ : IsSpecLUB D₀ s₀ :=
                ⟨fun d hd ↦ by
                  rcases specLE_te_iff.mp (hsLUB.1 (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy,
                 fun u hu ↦ by
                  have hub : ∀ z ∈ D, SpecLE z (coe u) := fun z hz ↦ by
                    rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                    exact specLE_te_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
                  rcases specLE_te_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
              obtain ⟨d, hdD0, hdU⟩ := hUdir D₀ hD0ne hD0dir s₀ hlub₀ hs0U
              exact ⟨coe d, hdD0, Or.inr ⟨d, hdU, rfl⟩⟩
      rw [← hopen_iff, hSc.isOpen_iff_isScottOpenSpec, hsc_iff]

omit [TopologicalSpace X] in
private lemma countable_te_iff : Countable (TopExt X) ↔ Countable X :=
  ⟨fun _ ↦ Function.Injective.countable coe_injective,
   fun _ ↦ (equivOption X).countable_iff.mpr inferInstance⟩

private lemma secondCountable_te_iff :
    SecondCountableTopology (TopExt X) ↔ SecondCountableTopology X := by
  constructor
  · intro _
    exact isClosedEmbedding_coe.isEmbedding.secondCountableTopology
  · intro _
    obtain ⟨B, hBcnt, _, hBbasis⟩ := exists_countable_basis X
    let B' : Set (Set (TopExt X)) :=
      insert {top} ((fun U ↦ insert (top : TopExt X) (coe '' U)) '' B)
    refine ⟨⟨B', (hBcnt.image _).insert _, ?_⟩⟩
    apply TopologicalSpace.ext
    funext U
    apply propext
    constructor
    · intro hUo
      rcases hUo with rfl | ⟨hUt, hpre⟩
      · exact @isOpen_empty _ (generateFrom B')
      · obtain ⟨S₀, hS₀B, hS₀eq⟩ := hBbasis.open_iff_eq_sUnion.mp hpre
        let S : Set (Set (TopExt X)) :=
          insert {top} ((fun W ↦ insert (top : TopExt X) (coe '' W)) '' S₀)
        have heq : U = ⋃₀ S := by
          ext z
          cases z with
          | top =>
            simp only [hUt, mem_sUnion, true_iff]
            exact ⟨{top}, Or.inl rfl, rfl⟩
          | coe x =>
            constructor
            · intro hxU
              have hxpre : x ∈ ⋃₀ S₀ := by rwa [← hS₀eq]
              obtain ⟨W, hWS₀, hxW⟩ := mem_sUnion.mp hxpre
              exact mem_sUnion.mpr ⟨insert top (coe '' W), Or.inr ⟨W, hWS₀, rfl⟩,
                Or.inr ⟨x, hxW, rfl⟩⟩
            · intro hxS
              obtain ⟨V, hVS, hxV⟩ := mem_sUnion.mp hxS
              rcases hVS with rfl | ⟨W, hWS₀, rfl⟩
              · cases hxV
              · rcases hxV with h | ⟨a, haW, haeq⟩
                · cases h
                · have hax : x ∈ ⋃₀ S₀ := mem_sUnion.mpr ⟨W, hWS₀, coe_injective haeq ▸ haW⟩
                  rwa [← hS₀eq] at hax
        rw [heq]
        refine GenerateOpen.sUnion S fun V hV ↦ ?_
        rcases hV with rfl | ⟨W, hWS₀, rfl⟩
        · exact GenerateOpen.basic _ (Or.inl rfl)
        · exact GenerateOpen.basic _ (Or.inr ⟨W, hS₀B hWS₀, rfl⟩)
    · intro hgen
      induction hgen with
      | basic V hV =>
        rcases hV with rfl | ⟨W, hWB, rfl⟩
        · exact isOpen_singleton_top
        · exact isOpen_insert (hBbasis.isOpen hWB)
      | univ => exact isOpen_univ
      | inter _ _ _ _ h1 h2 => exact h1.inter h2
      | sUnion _ _ ih => exact isOpen_sUnion ih

end TEProps

end TopExt

end TopExt

/-! ## Part 4: The 25 `DomainProfiles` ZFC Equivalences (`+2,460` points) -/

section Equivalences

/-- Helper: a noncompact space is nonempty. -/
private lemma nonempty_of_not_compactSpace {X : Type} [TopologicalSpace X]
    (h : ¬CompactSpace X) : Nonempty X := by
  by_contra hne
  rw [not_nonempty_iff] at hne
  exact h inferInstance

/-- `TBE-OP-6108 ↔ TBE-OP-6106`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6108_iff_op6106 :
    DomainProfile00001000000110010000000 ↔ DomainProfile00001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, _, hNLC, hCoh, hN1, hNB, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, hNB, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6109 ↔ TBE-OP-6107`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6109_iff_op6107 :
    DomainProfile00001000000110010000001 ↔ DomainProfile00001000000100010000001 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, _, hNLC, hCoh, hN1, hB, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, hB, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6114 ↔ TBE-OP-6110`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6114_iff_op6110 :
    DomainProfile00001000100010010000100 ↔ DomainProfile00001000100000010000100 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, _, hCoh, h1, hN2, hNB, hNTD, hNCnt⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ hNCC (coreCompact_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ))⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, hNC, hCoh, h1, hN2, hNB, hNTD, hNCnt⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      fun h ↦ hNCC (ClosedExtension.coreCompact_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h)⟩

/-- `TBE-OP-6115 ↔ TBE-OP-6111`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6115_iff_op6111 :
    DomainProfile00001000100010010000101 ↔ DomainProfile00001000100000010000101 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, _, hCoh, h1, hN2, hB, hNTD, hNCnt⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ hNCC (coreCompact_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ))⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, hNC, hCoh, h1, hN2, hB, hNTD, hNCnt⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      fun h ↦ hNCC (ClosedExtension.coreCompact_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h)⟩

/-- `TBE-OP-6116 ↔ TBE-OP-6112`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6116_iff_op6112 :
    DomainProfile00001000100010010000110 ↔ DomainProfile00001000100000010000110 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, _, hCoh, h2, hNB, hNTD, hNCnt, h1⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ hNCC (coreCompact_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, hNC, hCoh, h2, hNB, hNTD, hNCnt, h1⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      fun h ↦ hNCC (ClosedExtension.coreCompact_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.secondCountable_ce_iff.mpr h2,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1⟩

/-- `TBE-OP-6117 ↔ TBE-OP-6113`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6117_iff_op6113 :
    DomainProfile00001000100010010000111 ↔ DomainProfile00001000100000010000111 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, _, hCoh, h2, hB, hNTD, hNCnt, h1⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ hNCC (coreCompact_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNCC, hNC, hCoh, h2, hB, hNTD, hNCnt, h1⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      fun h ↦ hNCC (ClosedExtension.coreCompact_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.secondCountable_ce_iff.mpr h2,
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1⟩

/-- `TBE-OP-6124 ↔ TBE-OP-6118`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6124_iff_op6118 :
    DomainProfile00001000100110010000000 ↔ DomainProfile00001000100100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hSc, hCC, _, hNLC, hCoh, hN1, hNB, hNTD, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hSc, hCC, hNC, hNLC, hCoh, hN1, hNB, hNTD, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6125 ↔ TBE-OP-6119`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6125_iff_op6119 :
    DomainProfile00001000100110010000001 ↔ DomainProfile00001000100100010000001 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hSc, hCC, _, hNLC, hCoh, hN1, hB, hNTD, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hSc, hCC, hNC, hNLC, hCoh, hN1, hB, hNTD, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6126 ↔ TBE-OP-6120`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6126_iff_op6120 :
    DomainProfile00001000100111000000100 ↔ DomainProfile00001000100101000000100 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hSc, _, hLC, hNCoh, h1, hNB, hNTD, hNCnt, hN2, hNWF, hNSob⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      fun h ↦ hNCoh (coherentSpace_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hSc, hNC, hLC, hNCoh, h1, hNB, hNTD, hNCnt, hN2, hNWF, hNSob⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.compactSpace_ce,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      fun h ↦ hNCoh (ClosedExtension.coherentSpace_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h)⟩

/-- `TBE-OP-6127 ↔ TBE-OP-6121`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6127_iff_op6121 :
    DomainProfile00001000100111000000101 ↔ DomainProfile00001000100101000000101 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, _, hLC, hNCoh, h1, hB, hNTD, hNCnt, hN2, hNSob⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      fun h ↦ hNCoh (coherentSpace_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNC, hLC, hNCoh, h1, hB, hNTD, hNCnt, hN2, hNSob⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.compactSpace_ce,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      fun h ↦ hNCoh (ClosedExtension.coherentSpace_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h)⟩

/-- `TBE-OP-6128 ↔ TBE-OP-6122`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6128_iff_op6122 :
    DomainProfile00001000100111010000100 ↔ DomainProfile00001000100101010000100 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hSc, _, hLC, hCoh, h1, hNB, hNTD, hNCnt, hN2, hNWF, hNSob⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hSc, hNC, hLC, hCoh, h1, hNB, hNTD, hNCnt, hN2, hNWF, hNSob⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.compactSpace_ce,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h)⟩

/-- `TBE-OP-6129 ↔ TBE-OP-6123`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6129_iff_op6123 :
    DomainProfile00001000100111010000101 ↔ DomainProfile00001000100101010000101 := by
  constructor
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, _, hLC, hCoh, h1, hB, hNTD, hNCnt, hN2, hNSob⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hD, hNWF, hSc, hNC, hLC, hCoh, h1, hB, hNTD, hNCnt, hN2, hNSob⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h),
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.compactSpace_ce,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.firstCountable_ce_iff.mpr h1,
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h)⟩

/-- `TBE-OP-6160 ↔ TBE-OP-6158`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6160_iff_op6158 :
    DomainProfile10001000000110010000000 ↔ DomainProfile10001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, _, hNLC, hCoh, hN1, hNB, hNSc, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
      not_t1Space_sum_of_left hNT1,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, hNC, hNLC, hCoh, hN1, hNB, hNSc, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.tdSpace_ce_iff.mpr hTD,
      ClosedExtension.not_t1Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6161 ↔ TBE-OP-6159`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6161_iff_op6159 :
    DomainProfile10001000000110010000001 ↔ DomainProfile10001000000100010000001 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, _, hNLC, hCoh, hN1, hB, hNSc, hNCnt, hN2, hNWF⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
      not_t1Space_sum_of_left hNT1,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      fun h ↦ hN2 (secondCountable_sum_iff.mp h).1,
      fun h ↦ hNWF (wellFiltered_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, hNC, hNLC, hCoh, hN1, hB, hNSc, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.tdSpace_ce_iff.mpr hTD,
      ClosedExtension.not_t1Space_ce,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      ClosedExtension.baireSpace_ce_iff.mpr hB,
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      fun h ↦ hN2 (ClosedExtension.secondCountable_ce_iff.mp h),
      fun h ↦ hNWF (ClosedExtension.wellFiltered_ce_iff.mp h)⟩

/-- `TBE-OP-6168 ↔ TBE-OP-6166`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6168_iff_op6166 :
    DomainProfile00001000100111010000000 ↔ DomainProfile00001000100101010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hSc, hD, hLC, hCoh, hNSob, hN1, _, hNB⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1⟩
  · rintro ⟨X, _, hT0, hSc, hD, hLC, hCoh, hNSob, hN1, hNC, hNB⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h),
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h)⟩

/-- `TBE-OP-6169 ↔ TBE-OP-6167`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6169_iff_op6167 :
    DomainProfile00001000100111010000001 ↔ DomainProfile00001000100101010000001 := by
  constructor
  · rintro ⟨X, _, hT0, hSc, hD, hLC, hCoh, hNSob, hN1, _, hB⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      scottTopology_sum_iff.mpr ⟨hSc, scottTopology_nat⟩,
      dSpace_sum_iff.mpr ⟨hD, dSpace_nat⟩,
      locallyCompact_sum_iff.mpr ⟨hLC, inferInstance⟩,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hNSob (soberSpace_sum_iff.mp h).1,
      fun h ↦ hN1 (firstCountable_sum_iff.mp h).1,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hSc, hD, hLC, hCoh, hNSob, hN1, hNC, hB⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.scottTopology_ce_iff.mpr hSc,
      ClosedExtension.dSpace_ce_iff.mpr hD,
      ClosedExtension.locallyCompact_ce_iff.mpr hLC,
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hNSob (ClosedExtension.soberSpace_ce_iff.mp h),
      fun h ↦ hN1 (ClosedExtension.firstCountable_ce_iff.mp h),
      ClosedExtension.compactSpace_ce,
      ClosedExtension.baireSpace_ce_iff.mpr hB⟩

/-- `TBE-OP-6089 ↔ TBE-OP-6088`: Baire vs non-Baire ZFC equivalence via `TopExt` and `X ⊕
NatScott`. -/
theorem op6089_iff_op6088 :
    DomainProfile00000000000100010001111 ↔ DomainProfile00000000000100010001110 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hCC, hNC, hNLC, hCoh, hCnt, h2, _, hND, hNSc, h1⟩
    let := NatScott.instTop
    have : T0Space NatScott := NatScott.t0Space_ns
    have : SecondCountableTopology NatScott := NatScott.secondCountable_ns
    have : Countable NatScott := NatScott.countable_ns
    refine ⟨X ⊕ NatScott, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, NatScott.coreCompact_ns⟩,
      fun h ↦ hNC (compactSpace_sum_iff.mp h).1,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, NatScott.coherentSpace_ns⟩,
      inferInstance,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ NatScott.not_baireSpace_ns (baireSpace_sum_iff.mp h).2,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hNTD, hCC, hNC, hNLC, hCoh, hCnt, h2, _, hND, hNSc, _⟩
    let := TopExt.instTop X
    have : SecondCountableTopology (TopExt X) := TopExt.secondCountable_te_iff.mpr h2
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      fun h ↦ hNTD (TopExt.tdSpace_te_iff.mp h),
      TopExt.coreCompact_te_iff.mpr hCC,
      fun h ↦ hNC (TopExt.compactSpace_te_iff.mp h),
      fun h ↦ hNLC (TopExt.locallyCompact_te_iff.mp h),
      TopExt.coherentSpace_te_iff.mpr hCoh,
      TopExt.countable_te_iff.mpr hCnt,
      inferInstance,
      TopExt.baireSpace_te,
      TopExt.not_dSpace_te hND,
      TopExt.not_scottTopology_te hNSc,
      inferInstance⟩

/-- `TBE-OP-6092 ↔ TBE-OP-6088`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6092_iff_op6088 :
    DomainProfile00000000000110010001110 ↔ DomainProfile00000000000100010001110 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hCC, _, hNLC, hCoh, hCnt, h2, hNB, hND, hNSc, h1⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      inferInstance,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hNTD, hCC, hNC, hNLC, hCoh, hCnt, h2, hNB, hND, hNSc, h1⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.countable_ce_iff.mpr hCnt,
      ClosedExtension.secondCountable_ce_iff.mpr h2,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1⟩

/-- `TBE-OP-6093 ↔ TBE-OP-6088`: compact Baire vs noncompact non-Baire ZFC equivalence. -/
theorem op6093_iff_op6088 :
    DomainProfile00000000000110010001111 ↔ DomainProfile00000000000100010001110 := by
  have h1 : DomainProfile00000000000110010001111 ↔ DomainProfile00000000000100010001111 := by
    constructor
    · rintro ⟨X, _, hT0, hNTD, hCC, _, hNLC, hCoh, hCnt, h2, hB, hND, hNSc, h1⟩
      refine ⟨X ⊕ ℕ, inferInstance,
        t0Space_sum,
        fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
        coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
        fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
        fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
        coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
        inferInstance,
        secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
        baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
        fun h ↦ hND (dSpace_sum_iff.mp h).1,
        fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
        firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
    · rintro ⟨X, _, hT0, hNTD, hCC, hNC, hNLC, hCoh, hCnt, h2, hB, hND, hNSc, h1⟩
      have : Nonempty X := nonempty_of_not_compactSpace hNC
      let := ClosedExtension.instTop X
      refine ⟨ClosedExtension X, ClosedExtension.instTop X,
        ClosedExtension.t0Space_ce,
        fun h ↦ hNTD (ClosedExtension.tdSpace_ce_iff.mp h),
        ClosedExtension.coreCompact_ce_iff.mpr hCC,
        ClosedExtension.compactSpace_ce,
        fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
        ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
        ClosedExtension.countable_ce_iff.mpr hCnt,
        ClosedExtension.secondCountable_ce_iff.mpr h2,
        ClosedExtension.baireSpace_ce_iff.mpr hB,
        fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
        fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
        ClosedExtension.firstCountable_ce_iff.mpr h1⟩
  exact h1.trans op6089_iff_op6088

/-- `TBE-OP-6135 ↔ TBE-OP-6134`: Baire vs non-Baire ZFC equivalence via `TopExt` and `X ⊕
NatScott`. -/
theorem op6135_iff_op6134 :
    DomainProfile10000000000100010000111 ↔ DomainProfile10000000000100010000110 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hND, hCC, hNC, hNLC, hCoh, hNCnt, h2, _, hNSc, h1⟩
    let := NatScott.instTop
    have : T0Space NatScott := NatScott.t0Space_ns
    have : SecondCountableTopology NatScott := NatScott.secondCountable_ns
    refine ⟨X ⊕ NatScott, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, NatScott.tdSpace_ns⟩,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, NatScott.coreCompact_ns⟩,
      fun h ↦ hNC (compactSpace_sum_iff.mp h).1,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, NatScott.coherentSpace_ns⟩,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X NatScott)),
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ NatScott.not_baireSpace_ns (baireSpace_sum_iff.mp h).2,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hTD, hND, hCC, hNC, hNLC, hCoh, hNCnt, h2, _, hNSc, _⟩
    let := TopExt.instTop X
    have : SecondCountableTopology (TopExt X) := TopExt.secondCountable_te_iff.mpr h2
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      TopExt.tdSpace_te_iff.mpr hTD,
      TopExt.not_dSpace_te hND,
      TopExt.coreCompact_te_iff.mpr hCC,
      fun h ↦ hNC (TopExt.compactSpace_te_iff.mp h),
      fun h ↦ hNLC (TopExt.locallyCompact_te_iff.mp h),
      TopExt.coherentSpace_te_iff.mpr hCoh,
      fun h ↦ hNCnt (TopExt.countable_te_iff.mp h),
      inferInstance,
      TopExt.baireSpace_te,
      TopExt.not_scottTopology_te hNSc,
      inferInstance⟩

/-- `TBE-OP-6148 ↔ TBE-OP-6134`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6148_iff_op6134 :
    DomainProfile10000000000110010000110 ↔ DomainProfile10000000000100010000110 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hND, hCC, _, hNLC, hCoh, hNCnt, h2, hNB, hNSc, h1⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hTD, hND, hCC, hNC, hNLC, hCoh, hNCnt, h2, hNB, hNSc, h1⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.tdSpace_ce_iff.mpr hTD,
      fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
      ClosedExtension.secondCountable_ce_iff.mpr h2,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1⟩

/-- `TBE-OP-6149 ↔ TBE-OP-6134`: compact Baire vs noncompact non-Baire ZFC equivalence. -/
theorem op6149_iff_op6134 :
    DomainProfile10000000000110010000111 ↔ DomainProfile10000000000100010000110 := by
  have h1 : DomainProfile10000000000110010000111 ↔ DomainProfile10000000000100010000111 := by
    constructor
    · rintro ⟨X, _, hT0, hTD, hND, hCC, _, hNLC, hCoh, hNCnt, h2, hB, hNSc, h1⟩
      refine ⟨X ⊕ ℕ, inferInstance,
        t0Space_sum,
        tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
        fun h ↦ hND (dSpace_sum_iff.mp h).1,
        coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
        fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
        fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
        coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
        fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X ℕ)),
        secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
        baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
        fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
        firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
    · rintro ⟨X, _, hT0, hTD, hND, hCC, hNC, hNLC, hCoh, hNCnt, h2, hB, hNSc, h1⟩
      have : Nonempty X := nonempty_of_not_compactSpace hNC
      let := ClosedExtension.instTop X
      refine ⟨ClosedExtension X, ClosedExtension.instTop X,
        ClosedExtension.t0Space_ce,
        ClosedExtension.tdSpace_ce_iff.mpr hTD,
        fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
        ClosedExtension.coreCompact_ce_iff.mpr hCC,
        ClosedExtension.compactSpace_ce,
        fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
        ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
        fun h ↦ hNCnt (ClosedExtension.countable_ce_iff.mp h),
        ClosedExtension.secondCountable_ce_iff.mpr h2,
        ClosedExtension.baireSpace_ce_iff.mpr hB,
        fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
        ClosedExtension.firstCountable_ce_iff.mpr h1⟩
  exact h1.trans op6135_iff_op6134

/-- `TBE-OP-6139 ↔ TBE-OP-6138`: Baire vs non-Baire ZFC equivalence via `TopExt` and `X ⊕
NatScott`. -/
theorem op6139_iff_op6138 :
    DomainProfile10000000000100010001111 ↔ DomainProfile10000000000100010001110 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hCC, hNC, hNLC, hCoh, hCnt, h2, _, hND, hNSc, h1⟩
    let := NatScott.instTop
    have : T0Space NatScott := NatScott.t0Space_ns
    have : SecondCountableTopology NatScott := NatScott.secondCountable_ns
    have : Countable NatScott := NatScott.countable_ns
    refine ⟨X ⊕ NatScott, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, NatScott.tdSpace_ns⟩,
      coreCompact_sum_iff.mpr ⟨hCC, NatScott.coreCompact_ns⟩,
      fun h ↦ hNC (compactSpace_sum_iff.mp h).1,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, NatScott.coherentSpace_ns⟩,
      inferInstance,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ NatScott.not_baireSpace_ns (baireSpace_sum_iff.mp h).2,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hTD, hCC, hNC, hNLC, hCoh, hCnt, h2, _, hND, hNSc, _⟩
    let := TopExt.instTop X
    have : SecondCountableTopology (TopExt X) := TopExt.secondCountable_te_iff.mpr h2
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      TopExt.tdSpace_te_iff.mpr hTD,
      TopExt.coreCompact_te_iff.mpr hCC,
      fun h ↦ hNC (TopExt.compactSpace_te_iff.mp h),
      fun h ↦ hNLC (TopExt.locallyCompact_te_iff.mp h),
      TopExt.coherentSpace_te_iff.mpr hCoh,
      TopExt.countable_te_iff.mpr hCnt,
      inferInstance,
      TopExt.baireSpace_te,
      TopExt.not_dSpace_te hND,
      TopExt.not_scottTopology_te hNSc,
      inferInstance⟩

/-- `TBE-OP-6152 ↔ TBE-OP-6138`: compact vs noncompact ZFC equivalence via `ClosedExtension` and
`X ⊕ ℕ`. -/
theorem op6152_iff_op6138 :
    DomainProfile10000000000110010001110 ↔ DomainProfile10000000000100010001110 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hCC, _, hNLC, hCoh, hCnt, h2, hNB, hND, hNSc, h1⟩
    refine ⟨X ⊕ ℕ, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
      coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
      fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
      fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
      coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
      inferInstance,
      secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
      fun h ↦ hNB (baireSpace_sum_iff.mp h).1,
      fun h ↦ hND (dSpace_sum_iff.mp h).1,
      fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
      firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
  · rintro ⟨X, _, hT0, hTD, hCC, hNC, hNLC, hCoh, hCnt, h2, hNB, hND, hNSc, h1⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := ClosedExtension.instTop X
    refine ⟨ClosedExtension X, ClosedExtension.instTop X,
      ClosedExtension.t0Space_ce,
      ClosedExtension.tdSpace_ce_iff.mpr hTD,
      ClosedExtension.coreCompact_ce_iff.mpr hCC,
      ClosedExtension.compactSpace_ce,
      fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
      ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
      ClosedExtension.countable_ce_iff.mpr hCnt,
      ClosedExtension.secondCountable_ce_iff.mpr h2,
      fun h ↦ hNB (ClosedExtension.baireSpace_ce_iff.mp h),
      fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
      fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
      ClosedExtension.firstCountable_ce_iff.mpr h1⟩

/-- `TBE-OP-6153 ↔ TBE-OP-6138`: compact Baire vs noncompact non-Baire ZFC equivalence. -/
theorem op6153_iff_op6138 :
    DomainProfile10000000000110010001111 ↔ DomainProfile10000000000100010001110 := by
  have h1 : DomainProfile10000000000110010001111 ↔ DomainProfile10000000000100010001111 := by
    constructor
    · rintro ⟨X, _, hT0, hTD, hCC, _, hNLC, hCoh, hCnt, h2, hB, hND, hNSc, h1⟩
      refine ⟨X ⊕ ℕ, inferInstance,
        t0Space_sum,
        tdSpace_sum_iff.mpr ⟨hTD, tdSpace_nat⟩,
        coreCompact_sum_iff.mpr ⟨hCC, coreCompact_nat⟩,
        fun h ↦ not_compactSpace_nat (compactSpace_sum_iff.mp h).2,
        fun h ↦ hNLC (locallyCompact_sum_iff.mp h).1,
        coherentSpace_sum_iff.mpr ⟨hCoh, coherentSpace_nat⟩,
        inferInstance,
        secondCountable_sum_iff.mpr ⟨h2, inferInstance⟩,
        baireSpace_sum_iff.mpr ⟨hB, inferInstance⟩,
        fun h ↦ hND (dSpace_sum_iff.mp h).1,
        fun h ↦ hNSc (scottTopology_sum_iff.mp h).1,
        firstCountable_sum_iff.mpr ⟨h1, inferInstance⟩⟩
    · rintro ⟨X, _, hT0, hTD, hCC, hNC, hNLC, hCoh, hCnt, h2, hB, hND, hNSc, h1⟩
      have : Nonempty X := nonempty_of_not_compactSpace hNC
      let := ClosedExtension.instTop X
      refine ⟨ClosedExtension X, ClosedExtension.instTop X,
        ClosedExtension.t0Space_ce,
        ClosedExtension.tdSpace_ce_iff.mpr hTD,
        ClosedExtension.coreCompact_ce_iff.mpr hCC,
        ClosedExtension.compactSpace_ce,
        fun h ↦ hNLC (ClosedExtension.locallyCompact_ce_iff.mp h),
        ClosedExtension.coherentSpace_ce_iff.mpr hCoh,
        ClosedExtension.countable_ce_iff.mpr hCnt,
        ClosedExtension.secondCountable_ce_iff.mpr h2,
        ClosedExtension.baireSpace_ce_iff.mpr hB,
        fun h ↦ hND (ClosedExtension.dSpace_ce_iff.mp h),
        fun h ↦ hNSc (ClosedExtension.scottTopology_ce_iff.mp h),
        ClosedExtension.firstCountable_ce_iff.mpr h1⟩
  exact h1.trans op6139_iff_op6138

end Equivalences

end TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv

end
end _Consolidated_001

-- Source: HeightProfiles.lean
section _Consolidated_002

/-!
# Coherent locally compact Tᴅ spaces without a compact-open basis

Start with the countable space of rational heights. Taking its sum with the
almost disjoint Noetherian space destroys first countability. Adjoining a dense
open point gives the Baire property. Adjoining a bottom point makes the space
compact. All three operations preserve the obstructions below.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HeightProfiles

open DomainProfiles Spaces.HeightTails

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  not_d : ¬DSpace Y
  not_prespectral : ¬PrespectralSpace Y
  not_scott : ¬ScottTopologySpace Y

private theorem base : Obstructions X :=
  ⟨X.not_dSpace, X.not_prespectralSpace, X.not_scottTopologySpace⟩

private abbrev Wide := X ⊕ AlmostDisjointNoetherianNat

private theorem wide : Obstructions Wide :=
  ⟨fun h ↦ base.not_d (dSpace_sum_iff.mp h).1,
   fun h ↦ base.not_prespectral (prespectralSpace_sum_iff.mp h).1,
   fun h ↦ base.not_scott (scottTopologySpace_sum_iff.mp h).1⟩

private theorem wide_not_first : ¬FirstCountableTopology Wide :=
  fun h ↦ AlmostDisjointNoetherianNat.not_firstCountableTopology
    (firstCountableTopology_sum_iff.mp h).2

private theorem wide_not_compact : ¬CompactSpace Wide :=
  fun h ↦ X.not_compactSpace (compactSpace_sum_iff.mp h).1

private theorem wide_not_baire : ¬BaireSpace Wide :=
  fun _ ↦ X.not_baireSpace (IsOpenEmbedding.inl (Y := AlmostDisjointNoetherianNat)).baireSpace

private theorem Obstructions.addTop {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (ClosedExtension Y) :=
  ⟨fun hd ↦ h.not_d (ClosedExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_prespectral (ClosedExtension.prespectralSpace_iff.mp hp),
   fun _ ↦ h.not_scott ClosedExtension.scottTopologySpace_of_closedExtension⟩

private theorem Obstructions.addBottom {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (OpenExtension Y) :=
  ⟨fun hd ↦ h.not_d (OpenExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_prespectral (OpenExtension.prespectralSpace_iff.mp hp),
   fun hs ↦ h.not_scott (OpenExtension.scottTopologySpace_iff.mp hs)⟩

/-- TBE-OP-6140. The sum fails first countability on the right and Baire on the left. -/
public theorem op6140 : DomainProfile10000000000101010001000 :=
  ⟨Wide, inferInstance, inferInstance, inferInstance, wide.not_d, wide_not_compact,
    inferInstance, wide.not_prespectral, inferInstance, inferInstance, wide_not_first,
    wide_not_baire, wide.not_scott, fun _ ↦ wide_not_first inferInstance⟩

/-- TBE-OP-6141. A dense open point makes the sum Baire. -/
public theorem op6141 : DomainProfile10000000000101010001001 := by
  have h := wide.addTop
  have hf : ¬FirstCountableTopology (ClosedExtension Wide) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp he)
  exact ⟨ClosedExtension Wide, inferInstance, inferInstance, inferInstance, h.not_d,
    fun hc ↦ wide_not_compact (ClosedExtension.compactSpace_iff.mp hc),
    inferInstance, h.not_prespectral, inferInstance, inferInstance, hf, inferInstance,
    h.not_scott, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6142. The original height space is second countable and non-Baire. -/
public theorem op6142 : DomainProfile10000000000101010001110 :=
  ⟨X, inferInstance, inferInstance, inferInstance, base.not_d, X.not_compactSpace,
    inferInstance, base.not_prespectral, inferInstance, inferInstance, inferInstance,
    X.not_baireSpace, base.not_scott, inferInstance⟩

/-- TBE-OP-6143. A dense open point makes the height space Baire. -/
public theorem op6143 : DomainProfile10000000000101010001111 := by
  have h := base.addTop
  exact ⟨ClosedExtension X, inferInstance, inferInstance, inferInstance, h.not_d,
    fun hc ↦ X.not_compactSpace (ClosedExtension.compactSpace_iff.mp hc),
    inferInstance, h.not_prespectral, inferInstance, inferInstance, inferInstance,
    inferInstance, h.not_scott, inferInstance⟩

/-- TBE-OP-6154. Add a bottom point to the non-Baire sum. -/
public theorem op6154 : DomainProfile10000000000111010001000 := by
  have h := wide.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension Wide) :=
    fun he ↦ wide_not_first (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension Wide, inferInstance, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance, hf,
    fun hb ↦ wide_not_baire (OpenExtension.baireSpace_iff.mp hb), h.not_scott,
    fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6155. Add both a top and a bottom point to the sum. -/
public theorem op6155 : DomainProfile10000000000111010001001 := by
  have h := wide.addTop.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension (ClosedExtension Wide)) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp
      (OpenExtension.firstCountableTopology_iff.mp he))
  exact ⟨OpenExtension (ClosedExtension Wide), inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    hf, OpenExtension.baireSpace_iff.mpr inferInstance, h.not_scott, fun _ ↦ hf inferInstance⟩

/-- TBE-OP-6156. Add a bottom point to the height space. -/
public theorem op6156 : DomainProfile10000000000111010001110 := by
  have h := base.addBottom
  exact ⟨OpenExtension X, inferInstance, inferInstance, inferInstance, h.not_d,
    inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    inferInstance, fun hb ↦ X.not_baireSpace (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, inferInstance⟩

/-- TBE-OP-6157. Add both a top and a bottom point to the height space. -/
public theorem op6157 : DomainProfile10000000000111010001111 := by
  have h := base.addTop.addBottom
  exact ⟨OpenExtension (ClosedExtension X), inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance, inferInstance, h.not_prespectral, inferInstance, inferInstance,
    inferInstance, OpenExtension.baireSpace_iff.mpr inferInstance, h.not_scott, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.HeightProfiles

end _Consolidated_002

-- Source: TaggedProfiles.lean
section _Consolidated_003

/-!
# Coherent core-compact Tᴅ spaces without local compactness

Start with tagged heights over the Hofmann–Lawson space. Taking its sum with the
almost disjoint Noetherian space destroys first countability. Adjoining a dense
open point gives the Baire property. Adjoining a bottom point makes the space
compact. All three operations preserve the obstructions below.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TaggedProfiles

open DomainProfiles TaggedHeights

private structure Obstructions (Y : Type) [TopologicalSpace Y] : Prop where
  not_d : ¬DSpace Y
  not_lc : ¬LocallyCompactSpace Y
  not_scott : ¬ScottTopologySpace Y
  uncountable : ¬Countable Y
  not_second : ¬SecondCountableTopology Y

private theorem base : Obstructions Point :=
  ⟨Point.not_d, Point.not_locallyCompact, Point.not_scott,
   Point.not_countable, Point.not_second⟩

private abbrev Wide := Point ⊕ AlmostDisjointNoetherianNat

private theorem wide : Obstructions Wide :=
  ⟨fun h ↦ base.not_d (dSpace_sum_iff.mp h).1,
   fun h ↦ base.not_lc (locallyCompactSpace_sum_iff.mp h).1,
   fun h ↦ base.not_scott (scottTopologySpace_sum_iff.mp h).1,
   fun _ ↦ base.uncountable (Function.Injective.countable (f := (Sum.inl : Point → Wide))
     Sum.inl_injective),
   fun h ↦ base.not_second (secondCountableTopology_sum_iff.mp h).1⟩

private theorem wide_not_first : ¬FirstCountableTopology Wide :=
  fun h ↦ AlmostDisjointNoetherianNat.not_firstCountableTopology
    (firstCountableTopology_sum_iff.mp h).2

private theorem wide_not_compact : ¬CompactSpace Wide :=
  fun h ↦ Point.not_compact (compactSpace_sum_iff.mp h).1

private theorem wide_not_baire : ¬BaireSpace Wide :=
  fun _ ↦ Point.not_baire (IsOpenEmbedding.inl (Y := AlmostDisjointNoetherianNat)).baireSpace

private theorem Obstructions.addTop {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (ClosedExtension Y) :=
  ⟨fun hd ↦ h.not_d (ClosedExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_lc (ClosedExtension.locallyCompactSpace_iff.mp hp),
   fun _ ↦ h.not_scott ClosedExtension.scottTopologySpace_of_closedExtension,
   fun hc ↦ h.uncountable (ClosedExtension.countable_iff.mp hc),
   fun hs ↦ h.not_second (ClosedExtension.secondCountableTopology_iff.mp hs)⟩

private theorem Obstructions.addBottom {Y : Type} [TopologicalSpace Y] (h : Obstructions Y) :
    Obstructions (OpenExtension Y) :=
  ⟨fun hd ↦ h.not_d (OpenExtension.dSpace_iff.mp hd),
   fun hp ↦ h.not_lc (OpenExtension.locallyCompactSpace_iff.mp hp),
   fun hs ↦ h.not_scott (OpenExtension.scottTopologySpace_iff.mp hs),
   fun hc ↦ h.uncountable (OpenExtension.countable_iff.mp hc),
   fun hs ↦ h.not_second (OpenExtension.secondCountableTopology_iff.mp hs)⟩

/-- TBE-OP-6130. Noncompact, non-Baire, failure of first countability. -/
public theorem op6130 : DomainProfile10000000000100010000000 := by
  have h := wide
  exact ⟨Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    wide_not_compact, h.not_lc, inferInstance,
    h.uncountable, wide_not_first, wide_not_baire,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6131. Noncompact, Baire, failure of first countability. -/
public theorem op6131 : DomainProfile10000000000100010000001 := by
  have h := wide.addTop
  have hf : ¬FirstCountableTopology (ClosedExtension Wide) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp he)
  exact ⟨ClosedExtension Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    fun hc ↦ wide_not_compact (ClosedExtension.compactSpace_iff.mp hc),
    h.not_lc, inferInstance,
    h.uncountable, hf, inferInstance,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6132. Noncompact, non-Baire, first countable. -/
public theorem op6132 : DomainProfile10000000000100010000100 := by
  have h := base
  exact ⟨Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    Point.not_compact, h.not_lc, inferInstance,
    inferInstance, h.not_second, Point.not_baire,
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6133. Noncompact, Baire, first countable. -/
public theorem op6133 : DomainProfile10000000000100010000101 := by
  have h := base.addTop
  exact ⟨ClosedExtension Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    fun hc ↦ Point.not_compact (ClosedExtension.compactSpace_iff.mp hc),
    h.not_lc, inferInstance,
    inferInstance, h.not_second, inferInstance,
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6144. Compact, non-Baire, failure of first countability. -/
public theorem op6144 : DomainProfile10000000000110010000000 := by
  have h := wide.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension Wide) :=
    fun he ↦ wide_not_first (OpenExtension.firstCountableTopology_iff.mp he)
  exact ⟨OpenExtension Wide, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    h.uncountable, hf,
    fun hb ↦ wide_not_baire (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, h.not_second⟩

/-- TBE-OP-6145. Compact, Baire, failure of first countability. -/
public theorem op6145 : DomainProfile10000000000110010000001 := by
  have h := wide.addTop.addBottom
  have hf : ¬FirstCountableTopology (OpenExtension (ClosedExtension Wide)) :=
    fun he ↦ wide_not_first (ClosedExtension.firstCountableTopology_iff.mp
      (OpenExtension.firstCountableTopology_iff.mp he))
  exact ⟨OpenExtension (ClosedExtension Wide), inferInstance, inferInstance,
    inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    h.uncountable, hf, OpenExtension.baireSpace_iff.mpr inferInstance,
    h.not_scott, h.not_second⟩

/-- TBE-OP-6146. Compact, non-Baire, first countable. -/
public theorem op6146 : DomainProfile10000000000110010000100 := by
  have h := base.addBottom
  exact ⟨OpenExtension Point, inferInstance, inferInstance, inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    inferInstance, h.not_second,
    fun hb ↦ Point.not_baire (OpenExtension.baireSpace_iff.mp hb),
    h.not_scott, h.uncountable⟩

/-- TBE-OP-6147. Compact, Baire, first countable. -/
public theorem op6147 : DomainProfile10000000000110010000101 := by
  have h := base.addTop.addBottom
  exact ⟨OpenExtension (ClosedExtension Point), inferInstance, inferInstance,
    inferInstance,
    h.not_d, inferInstance,
    inferInstance, h.not_lc, inferInstance,
    inferInstance, h.not_second, OpenExtension.baireSpace_iff.mpr inferInstance,
    h.not_scott, h.uncountable⟩

end TopologyByExample.OpenProblems.Solutions.TaggedProfiles

end _Consolidated_003
