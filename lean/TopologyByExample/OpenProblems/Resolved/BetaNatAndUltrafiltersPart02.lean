/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafiltersPart02`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0980.lean
section _Consolidated_001

/-!
# TBE-OP-0980: Axiom `Ω` implies `ℕ*` has a nontrivial autohomeomorphism

This file formalizes the ZFC theorem that Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) implies the existence of a
nontrivial autohomeomorphism of `ℕ*` (J. van Mill; see also A. Dow and D. Chodounský–A. Dow on
the Katowice problem).

Given a homeomorphism `γ : ℕ* ≃ₜ ω₁*`, we identify `ω₁` with `ℤ × ω₁` and pull back the shift
`(n, α) ↦ (n + 1, α)` on `(ℤ × ω₁)*` to an autohomeomorphism `ρ` of `ℕ*`. If `ρ` were trivial
(induced by a bijection between cofinite subsets of `ℕ`), then after possibly replacing `ρ` by
`ρ⁻¹` (which is conjugate to `ρ` via `(n, α) ↦ (-n, α)`), `ρ` would be induced on clopen sets by
an injective map `g : ℕ → ℕ`. Analyzing the orbits of `g` against the pulled-back horizontal lines
`H_α = ℤ × {α}` and vertical lines `V_n = {n} × ω₁` yields a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0980

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.SetTheory
open scoped Cardinal

/-! ### 1. Clopen calculus on `BetaDiscreteRemainder κ` and `BetaNatRemainder` -/

/-- The principal ultrafilters form an open subset of `Ultrafilter κ`. -/
private theorem isOpen_range_pure (κ : Type) :
    IsOpen (range (pure : κ → Ultrafilter κ)) := by
  have h : range (pure : κ → Ultrafilter κ) = ⋃ x : κ, {u : Ultrafilter κ | {x} ∈ u} := by
    ext u
    simp only [mem_range, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨x, by simp⟩
    · rintro ⟨x, hx⟩
      obtain ⟨y, _, hy⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton x) hx
      exact ⟨y, hy.symm⟩
  rw [h]
  exact isOpen_iUnion fun x => ultrafilter_isOpen_basic {x}

/-- `BetaDiscreteRemainder κ` is compact as a closed subspace of `Ultrafilter κ`. -/
private local instance compactSpace_betaDiscreteRemainder (κ : Type) :
    CompactSpace (BetaDiscreteRemainder κ) := by
  have hcl : IsClosed {u : Ultrafilter κ | ∀ x : κ, u ≠ pure x} := by
    have heq : {u : Ultrafilter κ | ∀ x : κ, u ≠ pure x} =
        (range (pure : κ → Ultrafilter κ))ᶜ := by
      ext u
      simp only [ne_eq, mem_ofPred_eq, mem_compl_iff, mem_range, eq_comm, not_exists]
    rw [heq]
    exact (isOpen_range_pure κ).isClosed_compl
  exact isCompact_iff_compactSpace.mp hcl.isCompact

/-- A nonprincipal ultrafilter contains no finite set. -/
private theorem notMem_of_finite {κ : Type} (u : BetaDiscreteRemainder κ) {S : Set κ}
    (hS : S.Finite) : S ∉ u.val := by
  intro h
  obtain ⟨x, _, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hS h
  exact u.property x hx

/-- The basic clopen subset of `BetaDiscreteRemainder κ` determined by `S : Set κ`. -/
private def basicSet {κ : Type} (S : Set κ) : Set (BetaDiscreteRemainder κ) :=
  {u | S ∈ u.val}

/-- Basic subsets of `BetaDiscreteRemainder κ` are clopen. -/
private theorem isClopen_basicSet {κ : Type} (S : Set κ) : IsClopen (basicSet S) :=
  ⟨(ultrafilter_isClosed_basic S).preimage continuous_subtypeVal,
   (ultrafilter_isOpen_basic S).preimage continuous_subtypeVal⟩

/-- The basic clopen subsets form a topological basis for `BetaDiscreteRemainder κ`. -/
private theorem isTopologicalBasis_basic (κ : Type) :
    IsTopologicalBasis (range (basicSet (κ := κ))) := by
  have heq : range (basicSet (κ := κ)) =
      (Set.preimage (Subtype.val : BetaDiscreteRemainder κ → Ultrafilter κ)) ''
        ultrafilterBasis κ := by
    ext U
    constructor
    · rintro ⟨S, rfl⟩
      exact ⟨{u : Ultrafilter κ | S ∈ u}, ⟨S, rfl⟩, rfl⟩
    · rintro ⟨V, ⟨S, rfl⟩, rfl⟩
      exact ⟨S, rfl⟩
  rw [heq]
  exact ultrafilterBasis_is_basis.induced
    (Subtype.val : BetaDiscreteRemainder κ → Ultrafilter κ)

/-- Every clopen subset of `BetaDiscreteRemainder κ` equals `basicSet S` for some `S : Set κ`. -/
private theorem exists_basic_eq_of_isClopen {κ : Type} {U : Set (BetaDiscreteRemainder κ)}
    (hU : IsClopen U) : ∃ S : Set κ, basicSet S = U := by
  classical
  have hb (u : U) : ∃ S : Set κ, u.val ∈ basicSet S ∧ basicSet S ⊆ U := by
    obtain ⟨V, ⟨S, rfl⟩, hu, hsub⟩ :=
      (isTopologicalBasis_basic κ).mem_nhds_iff.mp (hU.isOpen.mem_nhds u.property)
    exact ⟨S, hu, hsub⟩
  choose S hm hs using hb
  obtain ⟨F, hF⟩ := hU.isClosed.isCompact.elim_finite_subcover
    (fun u : U => basicSet (S u)) (fun u => (isClopen_basicSet _).isOpen) (by
      intro u hu
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, hm ⟨u, hu⟩⟩)
  refine ⟨⋃ u ∈ F, S u, ?_⟩
  have heq : basicSet (⋃ u ∈ F, S u) = ⋃ u ∈ F, basicSet (S u) := by
    clear hF
    induction F using Finset.induction_on with
    | empty => ext v; simp only [basicSet, ne_eq, Finset.notMem_empty, iUnion_of_empty,
        iUnion_empty, Ultrafilter.empty_notMem, ofPred_false, mem_empty_iff_false, isEmpty_Prop,
        not_false_eq_true]
    | @insert u F hu ih =>
      simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left]
      rw [← ih]
      ext v
      simp only [basicSet, ne_eq, iUnion_coe_set, Ultrafilter.union_mem_iff, mem_ofPred_eq,
          mem_union]
  rw [heq]
  exact Subset.antisymm (iUnion₂_subset fun u _ => hs u) hF

/-- Every infinite subset of `κ` belongs to some nonprincipal ultrafilter on `κ`. -/
private theorem basic_nonempty_of_infinite {κ : Type} {S : Set κ} (hS : S.Infinite) :
    (basicSet S).Nonempty := by
  have := hS.cofinite_inf_principal_neBot
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter κ) ≤ cofinite := (Ultrafilter.of_le _).trans inf_le_left
  refine ⟨⟨u, ?_⟩, Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self S))⟩
  intro x hx
  have h := hu (finite_singleton x).compl_mem_cofinite
  rw [hx] at h
  simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
      not_true_eq_false] at h

/-- A basic clopen set is nonempty iff its indexing set is infinite. -/
private theorem basic_nonempty_iff {κ : Type} (S : Set κ) :
    (basicSet S).Nonempty ↔ S.Infinite := by
  refine ⟨?_, basic_nonempty_of_infinite⟩
  rintro ⟨u, hu⟩ hS
  exact notMem_of_finite u hS hu

/-- A basic clopen set is empty iff its indexing set is finite. -/
private theorem basic_eq_empty_iff {κ : Type} (S : Set κ) :
    basicSet S = ∅ ↔ S.Finite := by
  rw [← not_nonempty_iff_eq_empty, basic_nonempty_iff, not_infinite]

/-- Inclusion of basic clopen sets corresponds to inclusion modulo finite sets. -/
private theorem basic_subset_iff {κ : Type} (S T : Set κ) :
    basicSet S ⊆ basicSet T ↔ (S \ T).Finite := by
  constructor
  · intro h
    by_contra hinf
    obtain ⟨u, hu⟩ := basic_nonempty_of_infinite hinf
    obtain ⟨hS, hT⟩ := (u.val.sdiff_mem_iff).mp hu
    exact hT (h hS)
  · intro h u hS
    by_contra hT
    exact notMem_of_finite u h ((u.val.sdiff_mem_iff).mpr ⟨hS, hT⟩)

/-- Equality of basic clopen sets corresponds to finite symmetric difference. -/
private theorem basic_eq_iff {κ : Type} (S T : Set κ) :
    basicSet S = basicSet T ↔ (S \ T).Finite ∧ (T \ S).Finite := by
  rw [Subset.antisymm_iff, basic_subset_iff, basic_subset_iff]

/-- Intersection of basic clopen sets corresponds to intersection of indexing sets. -/
private theorem basic_inter {κ : Type} (S T : Set κ) :
    basicSet (S ∩ T) = basicSet S ∩ basicSet T := by
  ext u
  exact Filter.inter_mem_iff

/-- Continuity of pushing ultrafilters forward along any function. -/
private theorem continuous_ultrafilter_map {κ₁ κ₂ : Type} (φ : κ₁ → κ₂) :
    Continuous (fun u : Ultrafilter κ₁ => u.map φ) := by
  apply ultrafilterBasis_is_basis.continuous_iff.mpr
  rintro _ ⟨S, rfl⟩
  exact ultrafilter_isOpen_basic (φ ⁻¹' S)

/-- A bijection `φ : κ₁ ≃ κ₂` induces a homeomorphism between discrete remainders. -/
private def mapHomeo {κ₁ κ₂ : Type} (φ : κ₁ ≃ κ₂) :
    BetaDiscreteRemainder κ₁ ≃ₜ BetaDiscreteRemainder κ₂ where
  toFun u := ⟨u.val.map φ, fun y hy => by
    have hmem : {y} ∈ u.val.map φ := by rw [hy]; simp only [Ultrafilter.mem_pure, mem_singleton_iff]
    have hpre : φ ⁻¹' {y} ∈ u.val := Ultrafilter.mem_map.mp hmem
    have hfin : (φ ⁻¹' {y}).Finite := (finite_singleton y).preimage φ.injective.injOn
    exact notMem_of_finite u hfin hpre⟩
  invFun v := ⟨v.val.map φ.symm, fun x hx => by
    have hmem : {x} ∈ v.val.map φ.symm := by rw [hx]; simp only [Ultrafilter.mem_pure,
        mem_singleton_iff]
    have hpre : φ.symm ⁻¹' {x} ∈ v.val := Ultrafilter.mem_map.mp hmem
    have hfin : (φ.symm ⁻¹' {x}).Finite := (finite_singleton x).preimage φ.symm.injective.injOn
    exact notMem_of_finite v hfin hpre⟩
  left_inv u := Subtype.ext (by simp [Ultrafilter.map_map])
  right_inv v := Subtype.ext (by simp [Ultrafilter.map_map])
  continuous_toFun := ((continuous_ultrafilter_map φ).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((continuous_ultrafilter_map φ.symm).comp continuous_subtypeVal).subtype_mk _

/-- Action of `mapHomeo φ` on basic clopen sets. -/
private theorem mapHomeo_image_basicSet {κ₁ κ₂ : Type} (φ : κ₁ ≃ κ₂) (S : Set κ₁) :
    mapHomeo φ '' basicSet S = basicSet (φ '' S) := by
  ext v
  rw [Homeomorph.image_eq_preimage_symm]
  change S ∈ v.val.map φ.symm ↔ φ '' S ∈ v.val
  rw [Ultrafilter.mem_map]
  have heq : φ.symm ⁻¹' S = φ '' S := by
    ext y
    constructor
    · intro hy
      exact ⟨φ.symm y, hy, φ.apply_symm_apply y⟩
    · rintro ⟨x, hx, rfl⟩
      simpa only [mem_preimage, Equiv.symm_apply_apply] using hx
  rw [heq]

/-- Composition law for `mapHomeo`. -/
private theorem mapHomeo_trans {κ₁ κ₂ κ₃ : Type} (φ : κ₁ ≃ κ₂) (ψ : κ₂ ≃ κ₃) :
    (mapHomeo φ).trans (mapHomeo ψ) = mapHomeo (φ.trans ψ) := by
  ext1 u
  exact Subtype.ext (by simp [mapHomeo, Ultrafilter.map_map, Equiv.coe_trans])

/-- Inverse law for `mapHomeo`. -/
private theorem mapHomeo_symm {κ₁ κ₂ : Type} (φ : κ₁ ≃ κ₂) :
    (mapHomeo φ).symm = mapHomeo φ.symm := by
  ext1 v
  rfl

/-- An ultrafilter on `ℕ` is free iff it is nonprincipal. -/
private theorem isFreeUltrafilter_iff_ne_pure (U : Ultrafilter ℕ) :
    IsFreeUltrafilter U ↔ ∀ n : ℕ, U ≠ pure n := by
  constructor
  · intro hU n hn
    have h := hU (finite_singleton n).compl_mem_cofinite
    rw [hn] at h
    simp only [Ultrafilter.coe_pure, mem_pure, mem_compl_iff, mem_singleton_iff,
        not_true_eq_false] at h
  · intro hU S hS
    by_contra hnot
    have hc : Sᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hnot
    obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hS hc
    exact hU n hn

/-- Canonical homeomorphism between `BetaNatRemainder` and `BetaDiscreteRemainder ℕ`. -/
private def betaNatEquivDiscrete : BetaNatRemainder ≃ₜ BetaDiscreteRemainder ℕ where
  toFun u := ⟨u.val, (isFreeUltrafilter_iff_ne_pure u.val).mp u.property⟩
  invFun u := ⟨u.val, (isFreeUltrafilter_iff_ne_pure u.val).mpr u.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal.subtype_mk _
  continuous_invFun := continuous_subtypeVal.subtype_mk _

/-! ### 2. Normalizing a trivial autohomeomorphism to an injective map `ℕ → ℕ` -/

/-- Extending a bijection between cofinite subsets of `ℕ` to an injection `ℕ → ℕ` when the
complement of the domain is no larger than the complement of the codomain. -/
private theorem extend_equiv_to_inj {A B : Set ℕ} (e : A ≃ B) (hA : Aᶜ.Finite) (hB : Bᶜ.Finite)
    (hle : Aᶜ.ncard ≤ Bᶜ.ncard) :
    ∃ g : ℕ → ℕ, Function.Injective g ∧ ∀ a : A, g a.val = (e a).val := by
  classical
  let : Fintype (Aᶜ : Set ℕ) := hA.fintype
  let : Fintype (Bᶜ : Set ℕ) := hB.fintype
  have hcardA : Fintype.card (Aᶜ : Set ℕ) = Aᶜ.ncard := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
  have hcardB : Fintype.card (Bᶜ : Set ℕ) = Bᶜ.ncard := by
    rw [← Nat.card_eq_fintype_card, Nat.card_coe_set_eq]
  obtain ⟨f₀⟩ := Function.Embedding.nonempty_of_card_le (α := (Aᶜ : Set ℕ)) (β := (Bᶜ : Set ℕ))
    (by rw [hcardA, hcardB]; exact hle)
  let g : ℕ → ℕ := fun n =>
    if hn : n ∈ A then (e ⟨n, hn⟩).val else (f₀ ⟨n, hn⟩).val
  refine ⟨g, ?_, ?_⟩
  · intro m n hmn
    by_cases hm : m ∈ A <;> by_cases hn : n ∈ A
    · simp only [g, hm, hn, ↓reduceDIte] at hmn
      have := e.injective (Subtype.ext hmn)
      exact congrArg Subtype.val this
    · simp only [g, hm, hn, ↓reduceDIte] at hmn
      exact ((f₀ ⟨n, hn⟩).property (hmn ▸ (e ⟨m, hm⟩).property)).elim
    · simp only [g, hm, hn, ↓reduceDIte] at hmn
      exact ((f₀ ⟨m, hm⟩).property (hmn.symm ▸ (e ⟨n, hn⟩).property)).elim
    · simp only [g, hm, hn, ↓reduceDIte] at hmn
      have := f₀.injective (Subtype.ext hmn)
      exact congrArg Subtype.val this
  · intro a
    simp only [a.property, ↓reduceDIte, Subtype.coe_eta, g]

/-- Action of a trivial autohomeomorphism (or its inverse) on basic clopen sets, normalized to an
injective map `g : ℕ → ℕ`. -/
private theorem trivial_normalized_action {h : BetaNatRemainder ≃ₜ BetaNatRemainder}
    (htriv : IsTrivialBetaNatAutohomeo h) :
    (∃ g : ℕ → ℕ, Function.Injective g ∧ ∀ S : Set ℕ,
      (betaNatEquivDiscrete.symm.trans (h.trans betaNatEquivDiscrete)) '' basicSet S =
        basicSet (g '' S)) ∨
    (∃ g : ℕ → ℕ, Function.Injective g ∧ ∀ S : Set ℕ,
      (betaNatEquivDiscrete.symm.trans (h.symm.trans betaNatEquivDiscrete)) '' basicSet S =
        basicSet (g '' S)) := by
  obtain ⟨A, B, e, hA, hB, hact⟩ := htriv
  let h' : BetaDiscreteRemainder ℕ ≃ₜ BetaDiscreteRemainder ℕ :=
    betaNatEquivDiscrete.symm.trans (h.trans betaNatEquivDiscrete)
  have hpre : ∀ S : Set ℕ,
      h' ⁻¹' basicSet S =
        basicSet ((Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S))) := by
    intro S
    ext u
    exact hact (betaNatEquivDiscrete.symm u) S
  have himg : ∀ S : Set ℕ,
      h' '' basicSet S =
        basicSet ((Subtype.val : B → ℕ) '' (e '' ((Subtype.val : A → ℕ) ⁻¹' S))) := by
    intro S
    let T : Set ℕ := (Subtype.val : B → ℕ) '' (e '' ((Subtype.val : A → ℕ) ⁻¹' S))
    have hpreT : (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' T)) = S ∩ A := by
      ext m
      constructor
      · rintro ⟨a, ha, rfl⟩
        rcases ha with ⟨b, ⟨a', ha', rfl⟩, hba⟩
        have haa : a' = a := e.injective (Subtype.ext hba)
        exact ⟨haa ▸ ha', a.property⟩
      · rintro ⟨hmS, hmA⟩
        refine ⟨⟨m, hmA⟩, ?_, rfl⟩
        exact ⟨e ⟨m, hmA⟩, ⟨⟨m, hmA⟩, hmS, rfl⟩, rfl⟩
    have hSA : basicSet (S ∩ A) = basicSet S := by
      rw [basic_eq_iff]
      refine ⟨(Set.sdiff_eq_empty.mpr inter_subset_left).symm ▸ finite_empty,
        hA.subset fun x hx => fun hxA => hx.2 ⟨hx.1, hxA⟩⟩
    have hinv : h' ⁻¹' basicSet T = basicSet S := by
      rw [hpre T, hpreT, hSA]
    rw [← hinv, Set.image_preimage_eq _ h'.surjective]
  rcases le_total Aᶜ.ncard Bᶜ.ncard with hle | hle
  · left
    obtain ⟨g, hg, hge⟩ := extend_equiv_to_inj e hA hB hle
    refine ⟨g, hg, fun S => ?_⟩
    rw [himg S, basic_eq_iff]
    have hsub : (Subtype.val : B → ℕ) '' (e '' ((Subtype.val : A → ℕ) ⁻¹' S)) = g '' (S ∩ A) := by
      ext n
      constructor
      · rintro ⟨b, ⟨a, ha, rfl⟩, rfl⟩
        exact ⟨a.val, ⟨ha, a.property⟩, hge a⟩
      · rintro ⟨m, ⟨hmS, hmA⟩, rfl⟩
        exact ⟨e ⟨m, hmA⟩, ⟨⟨m, hmA⟩, hmS, rfl⟩, (hge ⟨m, hmA⟩).symm⟩
    rw [hsub]
    refine ⟨(Set.sdiff_eq_empty.mpr (Set.image_mono inter_subset_left)).symm ▸ finite_empty, ?_⟩
    refine (hA.image g).subset ?_
    rintro n ⟨⟨m, hmS, rfl⟩, hnot⟩
    refine ⟨m, ?_, rfl⟩
    intro hmA
    exact hnot ⟨m, ⟨hmS, hmA⟩, rfl⟩
  · right
    obtain ⟨g, hg, hge⟩ := extend_equiv_to_inj e.symm hB hA hle
    refine ⟨g, hg, fun S => ?_⟩
    have hsymm_eq :
        (betaNatEquivDiscrete.symm.trans (h.symm.trans betaNatEquivDiscrete)) = h'.symm := by
      ext u
      rfl
    rw [hsymm_eq, Homeomorph.image_eq_preimage_symm, Homeomorph.symm_symm, hpre S, basic_eq_iff]
    have hsub : (Subtype.val : A → ℕ) '' (e ⁻¹' ((Subtype.val : B → ℕ) ⁻¹' S)) = g '' (S ∩ B) := by
      ext n
      constructor
      · rintro ⟨a, ha, rfl⟩
        refine ⟨(e a).val, ⟨ha, (e a).property⟩, ?_⟩
        simpa only [Equiv.symm_apply_apply] using hge (e a)
      · rintro ⟨m, ⟨hmS, hmB⟩, rfl⟩
        refine ⟨e.symm ⟨m, hmB⟩, ?_, (hge ⟨m, hmB⟩).symm⟩
        simpa only [mem_preimage, Equiv.apply_symm_apply] using hmS
    rw [hsub]
    refine ⟨(Set.sdiff_eq_empty.mpr (Set.image_mono inter_subset_left)).symm ▸ finite_empty, ?_⟩
    refine (hB.image g).subset ?_
    rintro n ⟨⟨m, hmS, rfl⟩, hnot⟩
    refine ⟨m, ?_, rfl⟩
    intro hmB
    exact hnot ⟨m, ⟨hmS, hmB⟩, rfl⟩

/-! ### 3. The shift on `ℤ × ω₁` and its clopen combinatorics -/

/-- Local abbreviation for `ω₁`. -/
private abbrev I : Type := OrdinalCombinatorics.OmegaOne

/-- Cardinality of `I = ω₁`. -/
private theorem card_I : #I = ℵ₁ := by
  simp only [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]

/-- `I = ω₁` is uncountable. -/
private theorem uncountable_I : ¬ (Set.univ : Set I).Countable := by
  intro hc
  have hle : #I ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hc
  rw [card_I] at hle
  exact (Cardinal.aleph0_lt_aleph_one.not_ge) hle

/-- Since `#I = ℵ₁`, there is a bijection `ℤ × I ≃ I`. -/
private theorem equiv_int_prod_I : Nonempty (ℤ × I ≃ I) := by
  rw [← Cardinal.eq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_int, card_I]
  exact Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
    Cardinal.aleph0_ne_zero

/-- The horizontal shift `(n, α) ↦ (n + 1, α)` on `ℤ × I`. -/
private def shiftPerm : Equiv.Perm (ℤ × I) where
  toFun p := (p.1 + 1, p.2)
  invFun p := (p.1 - 1, p.2)
  left_inv p := by simp only [add_sub_cancel_right, Prod.mk.eta]
  right_inv p := by simp only [sub_add_cancel, Prod.mk.eta]

/-- The reflection `(n, α) ↦ (-n, α)` on `ℤ × I`. -/
private def negPerm : Equiv.Perm (ℤ × I) where
  toFun p := (-p.1, p.2)
  invFun p := (-p.1, p.2)
  left_inv p := by simp only [neg_neg, Prod.mk.eta]
  right_inv p := by simp only [neg_neg, Prod.mk.eta]

/-- Conjugating `shiftPerm` by `negPerm` yields `shiftPerm.symm`. -/
private theorem negPerm_conj_shiftPerm :
    negPerm.trans (shiftPerm.trans negPerm.symm) = shiftPerm.symm := by
  ext ⟨n, α⟩
  · simp only [negPerm, shiftPerm, Equiv.symm_mk, Equiv.trans_apply, Equiv.coe_fn_mk, neg_add_rev,
      Int.reduceNeg, neg_neg]
    omega
  · simp only [negPerm, shiftPerm, Equiv.symm_mk, Equiv.trans_apply, Equiv.coe_fn_mk, neg_add_rev,
      Int.reduceNeg, neg_neg]

/-- The vertical slice `{n} × I` in `ℤ × I`. -/
private def V (n : ℤ) : Set (ℤ × I) := {p | p.1 = n}

/-- The horizontal slice `ℤ × {α}` in `ℤ × I`. -/
private def H (α : I) : Set (ℤ × I) := {p | p.2 = α}

/-- `shiftPerm` shifts `V n` to `V (n + 1)`. -/
private theorem shiftPerm_image_V (n : ℤ) : shiftPerm '' V n = V (n + 1) := by
  ext ⟨m, α⟩
  constructor
  · rintro ⟨⟨k, β⟩, hk, h⟩
    simp only [shiftPerm, Equiv.coe_fn_mk, Prod.mk.injEq] at h
    change k = n at hk
    change m = n + 1
    omega
  · intro hm
    change m = n + 1 at hm
    exact ⟨(n, α), rfl, by simp [shiftPerm, hm]⟩

/-- `shiftPerm` fixes each horizontal slice `H α`. -/
private theorem shiftPerm_image_H (α : I) : shiftPerm '' H α = H α := by
  ext ⟨m, β⟩
  constructor
  · rintro ⟨⟨k, γ⟩, hγ, h⟩
    simp only [shiftPerm, Equiv.coe_fn_mk, Prod.mk.injEq] at h
    change γ = α at hγ
    change β = α
    exact h.2.symm.trans hγ
  · intro hβ
    change β = α at hβ
    exact ⟨(m - 1, α), rfl, by simp [shiftPerm, hβ]⟩

/-- Each horizontal slice `H α` is infinite. -/
private theorem infinite_H (α : I) : (H α).Infinite := by
  have hinj : Function.Injective (fun n : ℤ => (n, α)) := fun m n h => (Prod.mk.inj h).1
  exact (Set.infinite_range_of_injective hinj).mono (by rintro _ ⟨n, rfl⟩; rfl)

/-- Distinct horizontal slices are disjoint. -/
private theorem disjoint_H {α β : I} (hne : α ≠ β) : Disjoint (H α) (H β) := by
  refine disjoint_left.mpr fun p hα hβ => hne (hα.symm.trans hβ)

/-- Every vertical and horizontal slice meet in a singleton, hence a finite set. -/
private theorem finite_V_inter_H (n : ℤ) (α : I) : (V n ∩ H α).Finite := by
  refine (finite_singleton (n, α)).subset ?_
  rintro ⟨m, β⟩ ⟨hm, hβ⟩
  change m = n at hm
  change β = α at hβ
  simp only [hm, hβ, mem_singleton_iff]

/-- Maximality of `{H α* | α : I}` among shift-invariant clopen sets: any infinite `C ⊆ ℤ × I`
whose intersection with every `H α` is finite cannot satisfy
`basicSet (shiftPerm '' C) = basicSet C`. -/
private theorem shift_maximality {C : Set (ℤ × I)} (hC : C.Infinite)
    (hfin : ∀ α : I, (C ∩ H α).Finite) :
    basicSet (shiftPerm '' C) ≠ basicSet C := by
  classical
  intro heq
  have hdiff : (shiftPerm '' C \ C).Finite := ((basic_eq_iff _ _).mp heq).1
  let A : Set I := {α : I | (C ∩ H α).Nonempty}
  have hAinf : A.Infinite := by
    intro hAfin
    apply hC
    have hcov : C ⊆ ⋃ α ∈ A, C ∩ H α := by
      intro p hp
      exact mem_biUnion (show p.2 ∈ A from ⟨p, hp, rfl⟩) ⟨hp, rfl⟩
    exact (hAfin.biUnion fun α _ => hfin α).subset hcov
  have hSfin (α : I) : {n : ℤ | (n, α) ∈ C}.Finite := by
    have hinj : Function.Injective (fun n : ℤ => (n, α)) := fun m n h => (Prod.mk.inj h).1
    exact ((hfin α).preimage hinj.injOn).subset fun n hn => ⟨hn, rfl⟩
  have hSne (α : A) : (hSfin α.val).toFinset.Nonempty := by
    obtain ⟨⟨n, β⟩, hpC, hpH⟩ := α.property
    change β = α.val at hpH
    refine ⟨n, (Set.Finite.mem_toFinset (hSfin α.val)).mpr ?_⟩
    exact hpH ▸ hpC
  let f : A → ℤ × I := fun α => ((hSfin α.val).toFinset.max' (hSne α) + 1, α.val)
  have hfinj : Function.Injective f := fun α β h => Subtype.ext (Prod.mk.inj h).2
  have hfmem : ∀ α : A, f α ∈ shiftPerm '' C \ C := by
    intro α
    set m : ℤ := (hSfin α.val).toFinset.max' (hSne α)
    have hm : (m, α.val) ∈ C :=
      (Set.Finite.mem_toFinset (hSfin α.val)).mp (Finset.max'_mem _ (hSne α))
    refine ⟨⟨(m, α.val), hm, rfl⟩, ?_⟩
    intro hmem
    have hle : m + 1 ≤ m :=
      Finset.le_max' _ (m + 1) ((Set.Finite.mem_toFinset (hSfin α.val)).mpr hmem)
    omega
  have : Infinite A := hAinf.to_subtype
  exact (Set.infinite_range_of_injective hfinj) (hdiff.subset (by rintro _ ⟨α, rfl⟩; exact hfmem α))

/-- Pigeonhole lemma: if `C ⊆ ℤ × I` almost contains uncountably many horizontal slices `H α`,
then `C` meets some vertical slice `V n` in an infinite set. -/
private theorem pigeonhole_V {C : Set (ℤ × I)}
    (hunc : ¬ {α : I | (H α \ C).Finite}.Countable) :
    ∃ n : ℤ, (C ∩ V n).Infinite := by
  classical
  let A : Set I := {α : I | (H α \ C).Finite}
  have hFfin (α : A) : {n : ℤ | (n, α.val) ∉ C}.Finite := by
    have hinj : Function.Injective (fun n : ℤ => (n, α.val)) := fun m n h => (Prod.mk.inj h).1
    exact (α.property.preimage hinj.injOn).subset fun n hn => ⟨rfl, hn⟩
  let f : A → Finset ℤ := fun α => (hFfin α).toFinset
  have hex : ∃ s : Finset ℤ, (f ⁻¹' {s}).Infinite := by
    by_contra hall
    push Not at hall
    apply hunc
    change A.Countable
    have hcov : (Set.univ : Set A) = ⋃ s : Finset ℤ, f ⁻¹' {s} := by
      ext α
      simp only [mem_univ, mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
    have huc : (Set.univ : Set A).Countable := by
      rw [hcov]
      exact Set.countable_iUnion fun s => (hall s).countable
    have himg : (Subtype.val : A → I) '' Set.univ = A := by simp only [image_univ,
        Subtype.range_coe_subtype, ofPred_mem_eq]
    rw [← himg]
    exact huc.image _
  obtain ⟨s, hs⟩ := hex
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset s
  refine ⟨n, ?_⟩
  let φ : (f ⁻¹' {s} : Set A) → ℤ × I := fun α => (n, α.val.val)
  have hφinj : Function.Injective φ := fun α β h => Subtype.ext (Subtype.ext (Prod.mk.inj h).2)
  have hφmem : ∀ α : (f ⁻¹' {s} : Set A), φ α ∈ C ∩ V n := by
    intro α
    refine ⟨?_, rfl⟩
    by_contra hnot
    have hmem : n ∈ f α.val := (Set.Finite.mem_toFinset _).mpr hnot
    have heq : f α.val = s := α.property
    exact hn (heq ▸ hmem)
  have : Infinite (f ⁻¹' {s} : Set A) := hs.to_subtype
  exact (Set.infinite_range_of_injective hφinj).mono (by rintro _ ⟨α, rfl⟩; exact hφmem α)

/-! ### 4. Orbit combinatorics for an injective map `g : ℕ → ℕ` -/

/-- Two natural numbers lie in the same orbit of `g : ℕ → ℕ`. -/
private def SameOrbit (g : ℕ → ℕ) (k l : ℕ) : Prop :=
  ∃ n : ℕ, g^[n] k = l ∨ g^[n] l = k

/-- The orbit of `k : ℕ` under `g : ℕ → ℕ`. -/
private def orbit (g : ℕ → ℕ) (k : ℕ) : Set ℕ :=
  {l | SameOrbit g k l}

private theorem sameOrbit_refl (g : ℕ → ℕ) (k : ℕ) : SameOrbit g k k :=
  ⟨0, Or.inl rfl⟩

private theorem sameOrbit_symm {g : ℕ → ℕ} {k l : ℕ} (h : SameOrbit g k l) : SameOrbit g l k := by
  obtain ⟨n, h | h⟩ := h
  · exact ⟨n, Or.inr h⟩
  · exact ⟨n, Or.inl h⟩

private theorem sameOrbit_trans {g : ℕ → ℕ} (hg : Function.Injective g) {k l m : ℕ}
    (h1 : SameOrbit g k l) (h2 : SameOrbit g l m) : SameOrbit g k m := by
  obtain ⟨a, ha | ha⟩ := h1 <;> obtain ⟨b, hb | hb⟩ := h2
  · exact ⟨b + a, Or.inl (by rw [Function.iterate_add_apply, ha, hb])⟩
  · rcases le_total a b with hab | hba
    · refine ⟨b - a, Or.inr ?_⟩
      apply hg.iterate a
      rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hab, ha, hb]
    · refine ⟨a - b, Or.inl ?_⟩
      apply hg.iterate b
      rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hba, ha, hb]
  · rcases le_total a b with hab | hba
    · exact ⟨b - a, Or.inl (by rw [← ha, ← Function.iterate_add_apply, Nat.sub_add_cancel hab, hb])⟩
    · exact ⟨a - b, Or.inr (by rw [← hb, ← Function.iterate_add_apply, Nat.sub_add_cancel hba, ha])⟩
  · exact ⟨a + b, Or.inr (by rw [Function.iterate_add_apply, hb, ha])⟩

private theorem mem_orbit_self (g : ℕ → ℕ) (k : ℕ) : k ∈ orbit g k :=
  sameOrbit_refl g k

private theorem orbit_eq_of_mem {g : ℕ → ℕ} (hg : Function.Injective g) {k l : ℕ}
    (h : l ∈ orbit g k) : orbit g l = orbit g k := by
  ext m
  exact ⟨fun hm => sameOrbit_trans hg h hm, fun hm => sameOrbit_trans hg (sameOrbit_symm h) hm⟩

private theorem mem_orbit_map {g : ℕ → ℕ} (hg : Function.Injective g) {k l : ℕ}
    (h : l ∈ orbit g k) : g l ∈ orbit g k :=
  sameOrbit_trans hg h ⟨1, Or.inl rfl⟩

private theorem mem_orbit_iterate {g : ℕ → ℕ} (hg : Function.Injective g) {k l : ℕ}
    (h : l ∈ orbit g k) (n : ℕ) : g^[n] l ∈ orbit g k :=
  sameOrbit_trans hg h ⟨n, Or.inl rfl⟩

/-- If `S ⊆ ℕ` is almost `g`-invariant (symmetric difference between `g '' S` and `S` is finite),
then `S` splits only finitely many orbits of `g`. -/
private theorem finite_split_orbits {g : ℕ → ℕ} (hg : Function.Injective g) {S : Set ℕ}
    (hS : (g '' S \ S).Finite ∧ (S \ g '' S).Finite) :
    {O : Set ℕ | (∃ k, O = orbit g k) ∧ (O ∩ S).Nonempty ∧ (O \ S).Nonempty}.Finite := by
  let B : Set ℕ := (g '' S \ S) ∪ (S \ g '' S)
  have hB : B.Finite := hS.1.union hS.2
  refine (hB.image (orbit g)).subset ?_
  rintro O ⟨⟨k, rfl⟩, ⟨a, haO, haS⟩, ⟨b, hbO, hbS⟩⟩
  have hab : SameOrbit g a b := sameOrbit_trans hg (sameOrbit_symm haO) hbO
  have hex : ∃ x ∈ orbit g k, (x ∈ S ∧ g x ∉ S) ∨ (x ∉ S ∧ g x ∈ S) := by
    obtain ⟨n, hn | hn⟩ := hab
    · suffices ∀ m : ℕ, ∀ x ∈ orbit g k, x ∈ S → g^[m] x ∉ S →
          ∃ y ∈ orbit g k, y ∈ S ∧ g y ∉ S by
        obtain ⟨y, hyO, hyS, hgy⟩ := this n a haO haS (hn.symm ▸ hbS)
        exact ⟨y, hyO, Or.inl ⟨hyS, hgy⟩⟩
      intro m
      induction m with
      | zero => intro x _ hx hnx; exact (hnx hx).elim
      | succ m ih =>
        intro x hxO hxS hgm
        by_cases hgx : g x ∈ S
        · exact ih (g x) (mem_orbit_map hg hxO) hgx (by rwa [← Function.iterate_succ_apply])
        · exact ⟨x, hxO, hxS, hgx⟩
    · suffices ∀ m : ℕ, ∀ x ∈ orbit g k, x ∉ S → g^[m] x ∈ S →
          ∃ y ∈ orbit g k, y ∉ S ∧ g y ∈ S by
        obtain ⟨y, hyO, hyS, hgy⟩ := this n b hbO hbS (hn.symm ▸ haS)
        exact ⟨y, hyO, Or.inr ⟨hyS, hgy⟩⟩
      intro m
      induction m with
      | zero => intro x _ hnx hx; exact (hnx hx).elim
      | succ m ih =>
        intro x hxO hnx hgm
        by_cases hgx : g x ∈ S
        · exact ⟨x, hxO, hnx, hgx⟩
        · exact ih (g x) (mem_orbit_map hg hxO) hgx (by rwa [← Function.iterate_succ_apply])
  obtain ⟨x, hxO, ⟨hxS, hgx⟩ | ⟨hxS, hgx⟩⟩ := hex
  · refine ⟨g x, Or.inl ⟨⟨x, hxS, rfl⟩, hgx⟩, orbit_eq_of_mem hg (mem_orbit_map hg hxO)⟩
  · refine ⟨g x, Or.inr ⟨hgx, ?_⟩, orbit_eq_of_mem hg (mem_orbit_map hg hxO)⟩
    rintro ⟨y, hyS, hyx⟩
    exact hxS (hg hyx ▸ hyS)

/-- On an infinite orbit, the forward iterates `n ↦ g^[n] k` are pairwise distinct. -/
private theorem injective_iterate_of_infinite_orbit {g : ℕ → ℕ} (hg : Function.Injective g)
    {k : ℕ} (hinf : (orbit g k).Infinite) :
    Function.Injective (fun n : ℕ => g^[n] k) := by
  intro m n hmn
  dsimp only at hmn
  by_contra hne
  wlog hlt : m < n generalizing m n
  · exact this hmn.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  set d := n - m
  have hd : 0 < d := Nat.sub_pos_of_lt hlt
  have hper : g^[d] k = k := by
    apply hg.iterate m
    rw [← Function.iterate_add_apply, Nat.add_sub_cancel' hlt.le, hmn]
  have hmod : ∀ r : ℕ, g^[r] k = g^[r % d] k := by
    intro r
    have hmul : ∀ q : ℕ, g^[q * d] k = k := by
      intro q
      induction q with
      | zero => simp only [zero_mul, iterate_zero, id_eq]
      | succ q ih =>
        rw [Nat.succ_mul, Nat.add_comm, Function.iterate_add_apply, ih, hper]
    conv_lhs => rw [← Nat.div_add_mod r d, Nat.mul_comm, Nat.add_comm,
      Function.iterate_add_apply, hmul (r / d)]
  have hsub : orbit g k ⊆ (fun j : Fin d => g^[j.val] k) '' Set.univ := by
    intro l hl
    obtain ⟨r, rfl | hr⟩ := hl
    · exact ⟨⟨r % d, Nat.mod_lt r hd⟩, mem_univ _, (hmod r).symm⟩
    · have hle : r ≤ (r + 1) * d := by nlinarith
      have hmul : g^[((r + 1) * d)] k = k := by
        have := hmod ((r + 1) * d)
        rw [Nat.mul_mod_left] at this
        exact this
      have hl' : l = g^[((r + 1) * d - r)] k := by
        apply hg.iterate r
        rw [hr, ← Function.iterate_add_apply, Nat.add_sub_cancel' hle, hmul]
      rw [hl']
      exact ⟨⟨((r + 1) * d - r) % d, Nat.mod_lt _ hd⟩, mem_univ _, (hmod _).symm⟩
  exact hinf ((Set.finite_univ.image _).subset hsub)

/-- If an injective sequence `a : ℕ → ℕ` moves by one `g`-step at a time (forward or backward),
and `S` is almost `g`-invariant and meets `range a` infinitely, then `range a \ S` is finite. -/
private theorem finite_range_sdiff_of_infinite_inter {g : ℕ → ℕ} (hg : Function.Injective g)
    {a : ℕ → ℕ} (ha : Function.Injective a)
    (hstep : (∀ n, g (a n) = a (n + 1)) ∨ (∀ n, g (a (n + 1)) = a n))
    {S : Set ℕ} (hS : (g '' S \ S).Finite ∧ (S \ g '' S).Finite)
    (hinf : (range a ∩ S).Infinite) :
    (range a \ S).Finite := by
  let B : Set ℕ := (g '' S \ S) ∪ (S \ g '' S)
  have hB : B.Finite := hS.1.union hS.2
  let T : Set ℕ := {n : ℕ | ¬ (a n ∈ S ↔ a (n + 1) ∈ S)}
  have hTfin : T.Finite := by
    rcases hstep with hf | hb
    · refine (hB.preimage (ha.comp Nat.succ_injective).injOn).subset ?_
      intro n hn
      change a (n + 1) ∈ B
      have hgn : g (a n) = a (n + 1) := hf n
      by_cases h1 : a n ∈ S
      · have h2 : a (n + 1) ∉ S := fun h => hn ⟨fun _ => h, fun _ => h1⟩
        exact Or.inl ⟨⟨a n, h1, hgn⟩, h2⟩
      · have h2 : a (n + 1) ∈ S := by
          by_contra h2
          exact hn ⟨fun h => (h1 h).elim, fun h => (h2 h).elim⟩
        refine Or.inr ⟨h2, ?_⟩
        rintro ⟨y, hyS, hy⟩
        exact h1 (hg (hy.trans hgn.symm) ▸ hyS)
    · refine (hB.preimage ha.injOn).subset ?_
      intro n hn
      change a n ∈ B
      have hgn : g (a (n + 1)) = a n := hb n
      by_cases h1 : a (n + 1) ∈ S
      · have h2 : a n ∉ S := fun h => hn ⟨fun _ => h1, fun _ => h⟩
        exact Or.inl ⟨⟨a (n + 1), h1, hgn⟩, h2⟩
      · have h2 : a n ∈ S := by
          by_contra h2
          exact hn ⟨fun h => (h2 h).elim, fun h => (h1 h).elim⟩
        refine Or.inr ⟨h2, ?_⟩
        rintro ⟨y, hyS, hy⟩
        exact h1 (hg (hy.trans hgn.symm) ▸ hyS)
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n ≥ N, n ∉ T := by
    by_cases hTe : T.Nonempty
    · refine ⟨hTfin.toFinset.max' (hTfin.toFinset_nonempty.mpr hTe) + 1, fun n hn hmem => ?_⟩
      have hle := Finset.le_max' hTfin.toFinset n ((Set.Finite.mem_toFinset hTfin).mpr hmem)
      omega
    · rw [Set.not_nonempty_iff_eq_empty] at hTe
      exact ⟨0, fun n _ => by simp [hTe]⟩
  have hconst_add : ∀ d : ℕ, a (N + d) ∈ S ↔ a N ∈ S := by
    intro d
    induction d with
    | zero => simp only [add_zero]
    | succ d ih =>
      have hnd : N + d ∉ T := hN (N + d) (Nat.le_add_right N d)
      have heq : a (N + d) ∈ S ↔ a (N + d + 1) ∈ S := not_not.mp hnd
      exact heq.symm.trans ih
  have hconst : ∀ n ≥ N, a n ∈ S ↔ a N ∈ S := by
    intro n hn
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hn
    exact hconst_add d
  have haN : a N ∈ S := by
    have hfinN : (a '' {n : ℕ | n < N}).Finite := (Set.finite_lt_nat N).image a
    obtain ⟨y, ⟨⟨n, rfl⟩, hyS⟩, hnot⟩ := (hinf.sdiff hfinN).nonempty
    have hge : N ≤ n := by
      by_contra hlt
      exact hnot ⟨n, Nat.lt_of_not_ge hlt, rfl⟩
    exact (hconst n hge).mp hyS
  refine ((Set.finite_lt_nat N).image a).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hnot⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hge
  exact hnot ((hconst n (Nat.le_of_not_lt hge)).mpr haN)

/-- When the backward part `orbit g k \ range (fun n => g^[n] k)` of an infinite orbit is infinite,
it is enumerated by an injective backward ray `b : ℕ → ℕ` with `b 0 = k` and
`g (b (n + 1)) = b n`. -/
private theorem exists_backward_ray {g : ℕ → ℕ} (hg : Function.Injective g) {k : ℕ}
    (hinf : (orbit g k).Infinite)
    (hbinf : (orbit g k \ range (fun n : ℕ => g^[n] k)).Infinite) :
    ∃ b : ℕ → ℕ, Function.Injective b ∧ (∀ n, g (b (n + 1)) = b n) ∧
      orbit g k \ range (fun n : ℕ => g^[n] k) ⊆ range b := by
  classical
  let Rpos : Set ℕ := range (fun n : ℕ => g^[n] k)
  let Rneg : Set ℕ := orbit g k \ Rpos
  have hit : Function.Injective (fun n : ℕ => g^[n] k) :=
    injective_iterate_of_infinite_orbit hg hinf
  -- Every element of `Rneg` has a positive iterate equal to `k`.
  have hneg_spec : ∀ l ∈ Rneg, ∃ n : ℕ, 0 < n ∧ g^[n] l = k := by
    intro l ⟨hlO, hlR⟩
    obtain ⟨n, hn | hn⟩ := hlO
    · exact (hlR ⟨n, hn⟩).elim
    · rcases n with _ | n
      · exact (hlR ⟨0, hn.symm⟩).elim
      · exact ⟨n + 1, Nat.succ_pos n, hn⟩
  -- Every element of `Rneg` has a preimage in `Rneg`.
  have hpred_neg : ∀ l ∈ Rneg, ∃ l' ∈ Rneg, g l' = l := by
    intro l hl
    obtain ⟨n, hn, hgn⟩ := hneg_spec l hl
    have hpre : ∃ l' : ℕ, g l' = l := by
      by_contra hno
      push Not at hno
      apply hbinf
      refine ((Set.finite_lt_nat n).image (fun a => g^[a] l)).subset ?_
      intro m hm
      have hlm : SameOrbit g l m := sameOrbit_trans hg (sameOrbit_symm hl.1) hm.1
      obtain ⟨a, ha | ha⟩ := hlm
      · refine ⟨a, ?_, ha⟩
        by_contra hge
        have hge' : n ≤ a := Nat.le_of_not_lt hge
        apply hm.2
        refine ⟨a - n, ?_⟩
        change g^[a - n] k = m
        rw [← hgn, ← Function.iterate_add_apply, Nat.sub_add_cancel hge', ha]
      · rcases a with _ | a
        · exact ⟨0, hn, ha.symm⟩
        · rw [Function.iterate_succ_apply'] at ha
          exact (hno (g^[a] m) ha).elim
    obtain ⟨l', hl'⟩ := hpre
    refine ⟨l', ⟨sameOrbit_trans hg hl.1 ⟨1, Or.inr hl'⟩, ?_⟩, hl'⟩
    rintro ⟨j, hj⟩
    dsimp only at hj
    exact hl.2 ⟨j + 1, by change g^[j + 1] k = l; rw [Function.iterate_succ_apply', hj, hl']⟩
  -- Also `k` itself has a preimage in `Rneg`.
  have hpred_k : ∃ l' ∈ Rneg, g l' = k := by
    obtain ⟨l, hl⟩ := hbinf.nonempty
    obtain ⟨n, hn, hgn⟩ := hneg_spec l hl
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rw [Function.iterate_succ_apply'] at hgn
    refine ⟨g^[m] l, ⟨mem_orbit_iterate hg hl.1 m, ?_⟩, hgn⟩
    rintro ⟨j, hj⟩
    dsimp only at hj
    have : g^[j + 1] k = g^[0] k := by
      rw [Function.iterate_succ_apply', hj, hgn]
      rfl
    exact Nat.succ_ne_zero j (hit this)
  -- Define `b : ℕ → ℕ` recursively with `b 0 = k` and `b (n + 1) ∈ Rneg`, `g (b (n + 1)) = b n`.
  let step : (x : ℕ) → (x = k ∨ x ∈ Rneg) → {y : ℕ // y ∈ Rneg ∧ g y = x} := fun x hx =>
    if hxk : x = k then
      ⟨hpred_k.choose, hpred_k.choose_spec.1, hpred_k.choose_spec.2.trans hxk.symm⟩
    else
      let hx' : x ∈ Rneg := hx.resolve_left hxk
      ⟨(hpred_neg x hx').choose, (hpred_neg x hx').choose_spec⟩
  let aux : ℕ → {x : ℕ // x = k ∨ x ∈ Rneg} :=
    Nat.rec ⟨k, Or.inl rfl⟩ fun _ prev =>
      let next := step prev.val prev.property
      ⟨next.val, Or.inr next.property.1⟩
  let b : ℕ → ℕ := fun n => (aux n).val
  have hb0 : b 0 = k := rfl
  have hbstep : ∀ n, g (b (n + 1)) = b n := fun n => (step (aux n).val (aux n).property).property.2
  have hbneg : ∀ n, b (n + 1) ∈ Rneg := fun n => (step (aux n).val (aux n).property).property.1
  have hbiter : ∀ n, g^[n] (b n) = k := by
    intro n
    induction n with
    | zero => exact hb0
    | succ n ih => rw [Function.iterate_succ_apply, hbstep n, ih]
  have hshift : ∀ r d : ℕ, g^[r] (b (r + d)) = b d := by
    intro r
    induction r with
    | zero => intro d; simp only [zero_add, iterate_zero, id_eq]
    | succ r ih =>
      intro d
      rw [show r + 1 + d = (r + d) + 1 by omega, Function.iterate_succ_apply, hbstep (r + d), ih d]
  have hbinj : Function.Injective b := by
    intro m n hmn
    by_contra hne
    wlog hlt : m < n generalizing m n
    · exact this hmn.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
    have hdiff : 0 < n - m := Nat.sub_pos_of_lt hlt
    have hk : k = b (n - m) := by
      have := hshift m (n - m)
      rw [Nat.add_sub_cancel' hlt.le, ← hmn, hbiter m] at this
      exact this
    obtain ⟨d, hd⟩ := Nat.exists_eq_succ_of_ne_zero hdiff.ne'
    rw [hd] at hk
    exact (hbneg d).2 ⟨0, hk⟩
  refine ⟨b, hbinj, hbstep, ?_⟩
  intro l hl
  obtain ⟨n, _, hgn⟩ := hneg_spec l hl
  exact ⟨n, hg.iterate n (by rw [hbiter n, hgn])⟩

/-- Every finite orbit of an injective `g : ℕ → ℕ` is mapped onto itself by `g`. -/
private theorem finite_orbit_image_eq {g : ℕ → ℕ} (hg : Function.Injective g) {k : ℕ}
    (hfin : (orbit g k).Finite) : g '' orbit g k = orbit g k := by
  let : Finite (orbit g k) := hfin.to_subtype
  let f : orbit g k → orbit g k := fun x => ⟨g x.val, mem_orbit_map hg x.property⟩
  have hfinj : Function.Injective f := fun x y h => Subtype.ext (hg (congrArg Subtype.val h))
  have hfsurj : Function.Surjective f := Finite.surjective_of_injective hfinj
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    exact mem_orbit_map hg hx
  · intro hy
    obtain ⟨x, hx⟩ := hfsurj ⟨y, hy⟩
    exact ⟨x.val, x.property, congrArg Subtype.val hx⟩

/-! ### 5. Main contradiction: no injective map conjugates the shift on `(ℤ × ω₁)*` -/

/-- Each infinite orbit of an injective `g : ℕ → ℕ` meets at most countably many (in fact, at most
two) pairwise almost-disjoint almost-`g`-invariant sets `h α` infinitely. -/
private theorem countable_infinite_orbit_inter {g : ℕ → ℕ} (hg : Function.Injective g)
    {h : I → Set ℕ}
    (h22_inv : ∀ α : I, (g '' h α \ h α).Finite ∧ (h α \ g '' h α).Finite)
    (h22_disj : ∀ {α β : I}, α ≠ β → (h α ∩ h β).Finite)
    {k : ℕ} (hkinf : (orbit g k).Infinite) :
    {α : I | (orbit g k ∩ h α).Infinite}.Countable := by
  let Rpos : Set ℕ := range (fun n : ℕ => g^[n] k)
  let Rneg : Set ℕ := orbit g k \ Rpos
  have hit : Function.Injective (fun n : ℕ => g^[n] k) :=
    injective_iterate_of_infinite_orbit hg hkinf
  have hpos_inf : Rpos.Infinite := Set.infinite_range_of_injective hit
  have hpos_sub : {α : I | (Rpos ∩ h α).Infinite}.Subsingleton := by
    intro α hα β hβ
    have hstep : ∀ n, g (g^[n] k) = g^[n + 1] k :=
      fun n => (Function.iterate_succ_apply' g n k).symm
    have hα' : (Rpos \ h α).Finite :=
      finite_range_sdiff_of_infinite_inter hg hit (Or.inl hstep) (h22_inv α) hα
    have hβ' : (Rpos \ h β).Finite :=
      finite_range_sdiff_of_infinite_inter hg hit (Or.inl hstep) (h22_inv β) hβ
    have hinter : (Rpos ∩ (h α ∩ h β)).Infinite := by
      have heq : Rpos ∩ (h α ∩ h β) = Rpos \ ((Rpos \ h α) ∪ (Rpos \ h β)) := by
        ext x; simp only [mem_inter_iff, Set.mem_sdiff, mem_union]; tauto
      rw [heq]
      exact hpos_inf.sdiff (hα'.union hβ')
    by_contra hne
    exact hinter ((h22_disj hne).subset inter_subset_right)
  have hneg_sub : {α : I | (Rneg ∩ h α).Infinite}.Subsingleton := by
    by_cases hbinf : Rneg.Infinite
    · obtain ⟨b, hbinj, hbstep, hbsub⟩ := exists_backward_ray hg hkinf hbinf
      intro α hα β hβ
      have hα' : (Rneg \ h α).Finite :=
        (finite_range_sdiff_of_infinite_inter hg hbinj (Or.inr hbstep) (h22_inv α)
          (hα.mono (inter_subset_inter_left _ hbsub))).subset (Set.sdiff_subset_sdiff_left hbsub)
      have hβ' : (Rneg \ h β).Finite :=
        (finite_range_sdiff_of_infinite_inter hg hbinj (Or.inr hbstep) (h22_inv β)
          (hβ.mono (inter_subset_inter_left _ hbsub))).subset (Set.sdiff_subset_sdiff_left hbsub)
      have hinter : (Rneg ∩ (h α ∩ h β)).Infinite := by
        have heq : Rneg ∩ (h α ∩ h β) = Rneg \ ((Rneg \ h α) ∪ (Rneg \ h β)) := by
          ext x; simp only [mem_inter_iff, Set.mem_sdiff, mem_union]; tauto
        rw [heq]
        exact hbinf.sdiff (hα'.union hβ')
      by_contra hne
      exact hinter ((h22_disj hne).subset inter_subset_right)
    · intro α hα
      rw [not_infinite] at hbinf
      exact (hα (hbinf.subset inter_subset_left)).elim
  refine (hpos_sub.countable.union hneg_sub.countable).mono ?_
  intro α hα
  by_contra hnot
  have h1 : (Rpos ∩ h α).Finite := not_infinite.mp fun h => hnot (Or.inl h)
  have h2 : (Rneg ∩ h α).Finite := not_infinite.mp fun h => hnot (Or.inr h)
  apply hα
  refine (h1.union h2).subset ?_
  intro x ⟨hxO, hxh⟩
  by_cases hxp : x ∈ Rpos
  · exact Or.inl ⟨hxp, hxh⟩
  · exact Or.inr ⟨⟨hxO, hxp⟩, hxh⟩

/-- Contradiction from having infinitely many finite-orbit points in some vertical slice `v n₀`. -/
private theorem finite_orbit_slice_contradiction {g : ℕ → ℕ} (hg : Function.Injective g)
    {v : ℤ → Set ℕ} {h : I → Set ℕ}
    (h21 : ∀ n : ℤ, (g '' v n \ v (n + 1)).Finite ∧ (v (n + 1) \ g '' v n).Finite)
    (h22_inv : ∀ α : I, (g '' h α \ h α).Finite ∧ (h α \ g '' h α).Finite)
    (h22_max : ∀ {x : Set ℕ}, x.Infinite → basicSet (g '' x) = basicSet x →
      ∃ α : I, (x ∩ h α).Infinite)
    (h23 : ∀ α : I, (v 0 ∩ h α).Finite)
    {n₀ : ℤ} (hn₀ : ({k : ℕ | (orbit g k).Finite} ∩ v n₀).Infinite) :
    False := by
  classical
  let F : Set ℕ := {k : ℕ | (orbit g k).Finite}
  have hgF : g '' F = F := by
    ext k
    constructor
    · rintro ⟨l, hlF, rfl⟩
      change (orbit g (g l)).Finite
      rw [orbit_eq_of_mem hg (mem_orbit_map hg (mem_orbit_self g l))]
      exact hlF
    · intro hkF
      have : k ∈ g '' orbit g k := by
        rw [finite_orbit_image_eq hg hkF]
        exact mem_orbit_self g k
      obtain ⟨l, hlO, rfl⟩ := this
      refine ⟨l, ?_, rfl⟩
      change (orbit g l).Finite
      rw [orbit_eq_of_mem hg hlO]
      exact hkF
  have hshift_inf : ∀ m : ℤ, (F ∩ v m).Infinite ↔ (F ∩ v (m + 1)).Infinite := by
    intro m
    constructor
    · intro hm
      let S := F ∩ v m
      have h1 : (g '' S \ v (m + 1)).Finite := by
        refine (h21 m).1.subset ?_
        rintro _ ⟨⟨x, ⟨_, hxv⟩, rfl⟩, hnot⟩
        exact ⟨⟨x, hxv, rfl⟩, hnot⟩
      have h2 : (g '' S).Infinite := hm.image hg.injOn
      refine (h2.sdiff h1).mono ?_
      rintro y ⟨hyS, hnot⟩
      rcases hyS with ⟨x, ⟨hxF, hxv⟩, rfl⟩
      refine ⟨hgF ▸ ⟨x, hxF, rfl⟩, ?_⟩
      by_contra hnv
      exact hnot ⟨⟨x, ⟨hxF, hxv⟩, rfl⟩, hnv⟩
    · intro hm
      let S := F ∩ v (m + 1)
      let S' := g ⁻¹' S ∩ F
      have hgS' : g '' S' = S := by
        ext y
        constructor
        · rintro ⟨x, ⟨hxS, _⟩, rfl⟩; exact hxS
        · intro hyS
          obtain ⟨x, hxF, rfl⟩ := hgF ▸ hyS.1
          exact ⟨x, ⟨hyS, hxF⟩, rfl⟩
      have hS'inf : S'.Infinite := by
        intro hfin
        apply hm
        change S.Finite
        rw [← hgS']
        exact hfin.image g
      have hdiff : (S' \ v m).Finite := by
        refine ((h21 m).2.preimage hg.injOn).subset ?_
        rintro x ⟨⟨hxS, _⟩, hnv⟩
        refine ⟨hxS.2, ?_⟩
        rintro ⟨y, hyv, hyx⟩
        exact hnv (hg hyx ▸ hyv)
      refine (hS'inf.sdiff hdiff).mono ?_
      rintro x ⟨hxS', hnot⟩
      refine ⟨hxS'.2, ?_⟩
      by_contra hnv
      exact hnot ⟨hxS', hnv⟩
  have hFv0 : (F ∩ v 0).Infinite := by
    have hall : ∀ m : ℤ, (F ∩ v m).Infinite ↔ (F ∩ v 0).Infinite := by
      intro m
      induction m using Int.induction_on with
      | zero => exact Iff.rfl
      | succ k ih => exact (hshift_inf k).symm.trans ih
      | pred k ih =>
        have hstep := hshift_inf (-(k : ℤ) - 1)
        have heq : -(k : ℤ) - 1 + 1 = -(k : ℤ) := by ring
        rw [heq] at hstep
        exact hstep.trans ih
    exact (hall n₀).mp hn₀
  let s' : Set ℕ := F ∩ v 0
  let E : Set ℕ := ⋃ k ∈ s', orbit g k
  have hEinf : E.Infinite := hFv0.mono fun k hk => mem_biUnion hk (mem_orbit_self g k)
  have hgE : g '' E = E := by
    ext y
    constructor
    · rintro ⟨x, hxE, rfl⟩
      obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hxE
      exact mem_biUnion hk (mem_orbit_map hg hxk)
    · intro hyE
      obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hyE
      have : y ∈ g '' orbit g k := by
        rw [finite_orbit_image_eq hg hk.1]
        exact hyk
      obtain ⟨x, hxk, rfl⟩ := this
      exact ⟨x, mem_biUnion hk hxk, rfl⟩
  obtain ⟨α, hαE⟩ := h22_max hEinf (by rw [hgE])
  let 𝒪 : Set (Set ℕ) := {O : Set ℕ | ∃ k ∈ s', O = orbit g k ∧ (O ∩ h α).Nonempty}
  have h𝒪inf : 𝒪.Infinite := by
    intro h𝒪fin
    have hfin_each : ∀ O ∈ 𝒪, O.Finite := by
      rintro O ⟨k, hk, rfl, _⟩
      exact hk.1
    apply hαE
    refine (h𝒪fin.biUnion hfin_each).subset ?_
    intro x ⟨hxE, hxh⟩
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hxE
    exact mem_biUnion ⟨k, hk, rfl, ⟨x, hxk, hxh⟩⟩ hxk
  have hsplit_fin : {O ∈ 𝒪 | (O \ h α).Nonempty}.Finite := by
    refine (finite_split_orbits hg (h22_inv α)).subset ?_
    rintro O ⟨⟨k, _, rfl, hne⟩, hdiff⟩
    exact ⟨⟨k, rfl⟩, hne, hdiff⟩
  let 𝒪' : Set (Set ℕ) := 𝒪 \ {O ∈ 𝒪 | (O \ h α).Nonempty}
  have h𝒪'inf : 𝒪'.Infinite := h𝒪inf.sdiff hsplit_fin
  have hpick (O : 𝒪') : ∃ k ∈ s', orbit g k = O.val := by
    obtain ⟨k, hk, heq, _⟩ := O.property.1
    exact ⟨k, hk, heq.symm⟩
  choose rep hrep_s hrep_orb using hpick
  have hrep_inj : Function.Injective rep := by
    intro O₁ O₂ h12
    apply Subtype.ext
    rw [← hrep_orb O₁, ← hrep_orb O₂, h12]
  have hrep_mem : ∀ O : 𝒪', rep O ∈ v 0 ∩ h α := by
    intro O
    refine ⟨(hrep_s O).2, ?_⟩
    by_contra hnot
    apply O.property.2
    refine ⟨O.property.1, ⟨rep O, ?_, hnot⟩⟩
    rw [← hrep_orb O]
    exact mem_orbit_self g (rep O)
  have : Infinite 𝒪' := h𝒪'inf.to_subtype
  exact (Set.infinite_range_of_injective hrep_inj)
    ((h23 α).subset (by rintro _ ⟨O, rfl⟩; exact hrep_mem O))

/-- No homeomorphism `γ : ℕ* ≃ₜ (ℤ × ω₁)*` can conjugate `mapHomeo shiftPerm` to an action
induced by an injective map `g : ℕ → ℕ`. -/
private theorem no_injective_conjugate
    (γ : BetaDiscreteRemainder ℕ ≃ₜ BetaDiscreteRemainder (ℤ × I))
    (g : ℕ → ℕ) (hg : Function.Injective g)
    (hconj : ∀ S : Set ℕ,
      γ.symm '' (mapHomeo shiftPerm '' (γ '' basicSet S)) = basicSet (g '' S)) :
    False := by
  classical
  have hconj' : ∀ S : Set ℕ,
      mapHomeo shiftPerm '' (γ '' basicSet S) = γ '' basicSet (g '' S) := by
    intro S
    rw [← hconj S]
    simp only [image_image, Homeomorph.apply_symm_apply]
  have hv_ex (n : ℤ) : ∃ s : Set ℕ, basicSet s = γ.symm '' basicSet (V n) :=
    exists_basic_eq_of_isClopen
      ⟨γ.symm.isClosedMap _ (isClopen_basicSet (V n)).isClosed,
       γ.symm.isOpenMap _ (isClopen_basicSet (V n)).isOpen⟩
  choose v hv using hv_ex
  have hh_ex (α : I) : ∃ s : Set ℕ, basicSet s = γ.symm '' basicSet (H α) :=
    exists_basic_eq_of_isClopen
      ⟨γ.symm.isClosedMap _ (isClopen_basicSet (H α)).isClosed,
       γ.symm.isOpenMap _ (isClopen_basicSet (H α)).isOpen⟩
  choose h hh using hh_ex
  have hv_img (n : ℤ) : γ '' basicSet (v n) = basicSet (V n) := by
    rw [hv n]
    simp only [image_image, Homeomorph.apply_symm_apply, image_id']
  have hh_img (α : I) : γ '' basicSet (h α) = basicSet (H α) := by
    rw [hh α]
    simp only [image_image, Homeomorph.apply_symm_apply, image_id']
  have h21 (n : ℤ) : (g '' v n \ v (n + 1)).Finite ∧ (v (n + 1) \ g '' v n).Finite := by
    rw [← basic_eq_iff]
    apply Set.image_injective.mpr γ.injective
    rw [← hconj' (v n), hv_img n, mapHomeo_image_basicSet, shiftPerm_image_V, hv_img (n + 1)]
  have h22_inv (α : I) : (g '' h α \ h α).Finite ∧ (h α \ g '' h α).Finite := by
    rw [← basic_eq_iff]
    apply Set.image_injective.mpr γ.injective
    rw [← hconj' (h α), hh_img α, mapHomeo_image_basicSet, shiftPerm_image_H]
  have h22_disj {α β : I} (hne : α ≠ β) : (h α ∩ h β).Finite := by
    rw [← basic_eq_empty_iff, basic_inter, hh α, hh β, ← Set.image_inter γ.symm.injective,
      ← basic_inter, (disjoint_H hne).inter_eq]
    have h0 : basicSet (∅ : Set (ℤ × I)) = ∅ := (basic_eq_empty_iff _).mpr finite_empty
    rw [h0, Set.image_empty]
  have h22_max {x : Set ℕ} (hx : x.Infinite) (hxinv : basicSet (g '' x) = basicSet x) :
      ∃ α : I, (x ∩ h α).Infinite := by
    obtain ⟨C, hC⟩ := exists_basic_eq_of_isClopen
      ⟨γ.isClosedMap _ (isClopen_basicSet x).isClosed,
       γ.isOpenMap _ (isClopen_basicSet x).isOpen⟩
    have hCinf : C.Infinite := by
      rw [← basic_nonempty_iff, hC]
      exact ((basic_nonempty_iff x).mpr hx).image γ
    have hCinv : basicSet (shiftPerm '' C) = basicSet C := by
      rw [← mapHomeo_image_basicSet, hC, hconj' x, hxinv]
    have hnot : ¬ ∀ α : I, (C ∩ H α).Finite := fun hall => shift_maximality hCinf hall hCinv
    push Not at hnot
    obtain ⟨α, hα⟩ := hnot
    refine ⟨α, ?_⟩
    rw [← basic_nonempty_iff, basic_inter, hh α]
    have hne : (basicSet (C ∩ H α)).Nonempty := (basic_nonempty_iff _).mpr hα
    rw [basic_inter, hC] at hne
    have hpull : γ.symm '' (γ '' basicSet x ∩ basicSet (H α)) =
        basicSet x ∩ γ.symm '' basicSet (H α) := by
      rw [Set.image_inter γ.symm.injective]
      simp only [image_image, Homeomorph.symm_apply_apply, image_id']
    rw [← hpull]
    exact hne.image γ.symm
  have h23 (α : I) : (v 0 ∩ h α).Finite := by
    rw [← basic_eq_empty_iff, basic_inter, hv 0, hh α, ← Set.image_inter γ.symm.injective,
      ← basic_inter]
    rw [(basic_eq_empty_iff _).mpr (finite_V_inter_H 0 α), Set.image_empty]
  have h24 {c : Set ℕ} (hunc : ¬ {α : I | (h α \ c).Finite}.Countable) :
      ∃ n : ℤ, (c ∩ v n).Infinite := by
    obtain ⟨C, hC⟩ := exists_basic_eq_of_isClopen
      ⟨γ.isClosedMap _ (isClopen_basicSet c).isClosed,
       γ.isOpenMap _ (isClopen_basicSet c).isOpen⟩
    have hsub : {α : I | (h α \ c).Finite} ⊆ {α : I | (H α \ C).Finite} := by
      intro α hα
      change (H α \ C).Finite
      rw [← basic_subset_iff, hC, ← hh_img α]
      exact Set.image_mono ((basic_subset_iff _ _).mpr hα)
    have hCunc : ¬ {α : I | (H α \ C).Finite}.Countable := fun hc => hunc (hc.mono hsub)
    obtain ⟨n, hn⟩ := pigeonhole_V hCunc
    refine ⟨n, ?_⟩
    rw [← basic_nonempty_iff, basic_inter, hv n]
    have hne : (basicSet (C ∩ V n)).Nonempty := (basic_nonempty_iff _).mpr hn
    rw [basic_inter, hC] at hne
    have hpull : γ.symm '' (γ '' basicSet c ∩ basicSet (V n)) =
        basicSet c ∩ γ.symm '' basicSet (V n) := by
      rw [Set.image_inter γ.symm.injective]
      simp only [image_image, Homeomorph.symm_apply_apply, image_id']
    rw [← hpull]
    exact hne.image γ.symm
  let F : Set ℕ := {k : ℕ | (orbit g k).Finite}
  let G : Set ℕ := {k : ℕ | (orbit g k).Infinite}
  let D : Set I := ⋃ k : ℕ, {α : I | (orbit g k).Infinite ∧ (orbit g k ∩ h α).Infinite}
  have hDcount : D.Countable := by
    refine Set.countable_iUnion fun k => ?_
    by_cases hk : (orbit g k).Infinite
    · exact (countable_infinite_orbit_inter hg h22_inv h22_disj hk).mono fun α hα => hα.2
    · have : {α : I | (orbit g k).Infinite ∧ (orbit g k ∩ h α).Infinite} = ∅ := by
        ext α; simp only [hk, false_and, ofPred_false, mem_empty_iff_false]
      rw [this]
      exact countable_empty
  have hcompl_D : Dᶜ ⊆ {α : I | (h α \ F).Finite} := by
    intro α hαD
    let 𝒪 : Set (Set ℕ) := {O : Set ℕ | ∃ k ∈ G, O = orbit g k ∧ (O ∩ h α).Nonempty}
    have h𝒪fin : 𝒪.Finite := by
      refine (finite_split_orbits hg (h22_inv α)).subset ?_
      rintro O ⟨k, hkG, rfl, hne⟩
      refine ⟨⟨k, rfl⟩, hne, ?_⟩
      have hfin_int : (orbit g k ∩ h α).Finite := by
        by_contra hinf
        exact hαD (mem_iUnion.mpr ⟨k, hkG, hinf⟩)
      have hdiff_inf : (orbit g k \ h α).Infinite := by
        have heq : orbit g k \ h α = orbit g k \ (orbit g k ∩ h α) := by
          ext x; simp only [Set.mem_sdiff, mem_inter_iff]; tauto
        rw [heq]
        exact hkG.sdiff hfin_int
      exact hdiff_inf.nonempty
    have hfin_each : ∀ O ∈ 𝒪, (O ∩ h α).Finite := by
      rintro O ⟨k, hkG, rfl, _⟩
      by_contra hinf
      exact hαD (mem_iUnion.mpr ⟨k, hkG, hinf⟩)
    refine (h𝒪fin.biUnion hfin_each).subset ?_
    intro k ⟨hkh, hkF⟩
    have hkG : k ∈ G := hkF
    exact mem_biUnion ⟨k, hkG, rfl, ⟨k, mem_orbit_self g k, hkh⟩⟩ ⟨mem_orbit_self g k, hkh⟩
  have hFunc : ¬ {α : I | (h α \ F).Finite}.Countable := by
    intro hc
    apply uncountable_I
    have : (Set.univ : Set I) ⊆ D ∪ {α : I | (h α \ F).Finite} := by
      intro α _
      by_cases hα : α ∈ D
      · exact Or.inl hα
      · exact Or.inr (hcompl_D hα)
    exact (hDcount.union hc).mono this
  obtain ⟨n₀, hn₀⟩ := h24 hFunc
  exact finite_orbit_slice_contradiction hg h21 h22_inv h22_max h23 hn₀

/-! ### 6. Main theorem -/

/-- Verified resolution of TBE-OP-0980: Axiom `Ω` (`ℕ* ≃ₜ ω₁*`) implies that `ℕ*` admits a
nontrivial autohomeomorphism. -/
public theorem proved : AxiomOmegaImpliesNontrivialAutohomeoBetaNatRemainder := by
  rintro ⟨γ₀⟩
  obtain ⟨eI⟩ := equiv_int_prod_I
  let γ₁ : BetaNatRemainder ≃ₜ BetaDiscreteRemainder (ℤ × I) :=
    γ₀.trans (mapHomeo eI.symm)
  let ρ : BetaNatRemainder ≃ₜ BetaNatRemainder :=
    γ₁.trans ((mapHomeo shiftPerm).trans γ₁.symm)
  refine ⟨ρ, fun htriv => ?_⟩
  rcases trivial_normalized_action htriv with ⟨g, hg, hact⟩ | ⟨g, hg, hact⟩
  · let γ : BetaDiscreteRemainder ℕ ≃ₜ BetaDiscreteRemainder (ℤ × I) :=
      betaNatEquivDiscrete.symm.trans γ₁
    refine no_injective_conjugate γ g hg fun S => ?_
    rw [← hact S]
    ext u
    simp only [mem_image, γ, ρ, Homeomorph.trans_apply, Homeomorph.symm_trans_apply,
      Homeomorph.symm_symm]
    constructor
    · rintro ⟨w, ⟨z, ⟨v, hv, rfl⟩, rfl⟩, rfl⟩
      exact ⟨v, hv, rfl⟩
    · rintro ⟨v, hv, rfl⟩
      exact ⟨_, ⟨_, ⟨v, hv, rfl⟩, rfl⟩, rfl⟩
  · let γ : BetaDiscreteRemainder ℕ ≃ₜ BetaDiscreteRemainder (ℤ × I) :=
      betaNatEquivDiscrete.symm.trans (γ₁.trans (mapHomeo negPerm))
    refine no_injective_conjugate γ g hg fun S => ?_
    rw [← hact S]
    have hconj_map :
        (mapHomeo negPerm).trans ((mapHomeo shiftPerm).trans (mapHomeo negPerm).symm) =
          (mapHomeo shiftPerm).symm := by
      rw [mapHomeo_symm, mapHomeo_trans, mapHomeo_trans, negPerm_conj_shiftPerm, mapHomeo_symm]
    ext u
    simp only [mem_image]
    constructor
    · rintro ⟨w, ⟨z, ⟨v, hv, rfl⟩, rfl⟩, rfl⟩
      refine ⟨v, hv, ?_⟩
      have := congrArg (fun f : _ ≃ₜ _ => f (γ₁ (betaNatEquivDiscrete.symm v))) hconj_map
      simpa [γ, ρ] using (congrArg (fun x => betaNatEquivDiscrete (γ₁.symm x)) this).symm
    · rintro ⟨v, hv, rfl⟩
      refine ⟨_, ⟨_, ⟨v, hv, rfl⟩, rfl⟩, ?_⟩
      have := congrArg (fun f : _ ≃ₜ _ => f (γ₁ (betaNatEquivDiscrete.symm v))) hconj_map
      simpa [γ, ρ] using congrArg (fun x => betaNatEquivDiscrete (γ₁.symm x)) this

end TopologyByExample.OpenProblems.Solutions.TbeOp0980

end _Consolidated_001
