/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-0427: A well-filtered dcpo whose Scott space is not sober

We prove `SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober` (Heckmann's problem; Xu–Zhao 2020,
Section 4, p. 5; first resolved by Kou 2001, with a countable example later given by Jia 2018):
there exists a dcpo `P` whose Scott space `Σ P` is well-filtered yet not sober.

## Construction

We lift Johnstone's non-sober dcpo to `ω₁`: let `UncountableJohnstone` be the disjoint union of
`ω₁ × ω₁` (`fin α β`) and `ω₁` (`top γ`), ordered by
* `fin α β ≤ fin α' β' ↔ α = α' ∧ β ≤ β'`,
* `fin α β ≤ top γ ↔ α = γ ∨ β ≤ γ`,
* `top γ ≤ top γ' ↔ γ = γ'`,
and no `top` element lies below any `fin` element.

1. Every nonempty directed subset either contains a maximal element `top γ` or lies inside a single
   column `{fin α β | β < ω₁}`, where it has a least upper bound `fin α (sSup B)` if bounded and
   `top α` if unbounded. Thus `UncountableJohnstone` is a dcpo.
2. Every nonempty Scott-open set contains `top γ` for all sufficiently large `γ < ω₁`, so `univ`
   is irreducible; yet distinct maximal elements `top ⊥` and `top γ` have no common upper bound, so
   `univ` is not the closure of any singleton. Hence the Scott space is not sober.
3. Uncountable cofinality of `ω₁` forces every compact saturated subset `K` to meet only finitely
   many columns in `ω₁ × ω₁`, and any compact subset of `ω₁ × {∞}` (or `K \ U` when `K \ U` misses
   `ω₁ × ω₁`) to be finite. A short case analysis then shows that the Scott space is well-filtered.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0427

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open Set

/-- The uncountable Johnstone dcpo `ω₁ × (ω₁ ∪ {∞})`. -/
inductive UncountableJohnstone : Type
  | fin (α β : OmegaOne) : UncountableJohnstone
  | top (α : OmegaOne) : UncountableJohnstone

namespace UncountableJohnstone

/-- The partial order on `UncountableJohnstone`. -/
def le : UncountableJohnstone → UncountableJohnstone → Prop
  | .fin α β, .fin α' β' => α = α' ∧ β ≤ β'
  | .fin α β, .top γ => α = γ ∨ β ≤ γ
  | .top _, .fin _ _ => False
  | .top γ, .top γ' => γ = γ'

instance instPartialOrder : PartialOrder UncountableJohnstone where
  le := le
  le_refl x := by
    cases x with
    | fin _ _ => exact ⟨rfl, le_rfl⟩
    | top _ => exact rfl
  le_trans a b c hab hbc := by
    cases a with
    | fin α β =>
      cases b with
      | fin α' β' =>
        cases c with
        | fin α'' β'' => exact ⟨hab.1.trans hbc.1, hab.2.trans hbc.2⟩
        | top γ =>
          rcases hbc with rfl | hle
          · exact Or.inl hab.1
          · exact Or.inr (hab.2.trans hle)
      | top γ =>
        cases c with
        | fin _ _ => exact False.elim hbc
        | top γ' =>
          cases hbc
          exact hab
    | top γ =>
      cases b with
      | fin _ _ => exact False.elim hab
      | top γ' =>
        cases hab
        exact hbc
  le_antisymm a b hab hba := by
    cases a with
    | fin α β =>
      cases b with
      | fin α' β' =>
        cases hab.1
        exact congrArg (fin α) (le_antisymm hab.2 hba.2)
      | top _ => exact False.elim hba
    | top γ =>
      cases b with
      | fin _ _ => exact False.elim hab
      | top γ' => exact congrArg top hab

@[simp] lemma fin_le_fin {α β α' β' : OmegaOne} :
    fin α β ≤ fin α' β' ↔ α = α' ∧ β ≤ β' := Iff.rfl

@[simp] lemma fin_le_top {α β γ : OmegaOne} :
    fin α β ≤ top γ ↔ α = γ ∨ β ≤ γ := Iff.rfl

@[simp] lemma not_top_le_fin {γ α β : OmegaOne} : ¬ (top γ ≤ fin α β) := id

@[simp] lemma top_le_top {γ γ' : OmegaOne} : top γ ≤ top γ' ↔ γ = γ' := Iff.rfl

lemma eq_top_of_top_le {γ : OmegaOne} {x : UncountableJohnstone} (h : top γ ≤ x) :
    x = top γ := by
  cases x with
  | fin _ _ => exact False.elim h
  | top γ' => exact congrArg top h.symm

/-- Every nonempty directed subset without a `top` element lies in a single column. -/
lemma directed_col {D : Set UncountableJohnstone} (hDdir : DirectedOn (· ≤ ·) D)
    (hnotop : ∀ γ, top γ ∉ D) {α₀ β₀ : OmegaOne} (h0 : fin α₀ β₀ ∈ D) :
    ∀ x ∈ D, ∃ β : OmegaOne, x = fin α₀ β := by
  intro x hx
  obtain ⟨z, hzD, h0z, hxz⟩ := hDdir (fin α₀ β₀) h0 x hx
  cases z with
  | top γ => exact False.elim (hnotop γ hzD)
  | fin α' β' =>
    have hα' : α₀ = α' := h0z.1
    cases x with
    | top γ => exact False.elim (not_top_le_fin hxz)
    | fin α β =>
      have hα : α = α' := hxz.1
      exact ⟨β, by rw [hα, hα']⟩

/-- `UncountableJohnstone` is a dcpo. -/
lemma isDCPO : IsDCPO UncountableJohnstone := by
  intro D hDne hDdir
  by_cases htop : ∃ γ, top γ ∈ D
  · obtain ⟨γ, hγD⟩ := htop
    refine ⟨top γ, ?_, fun u hu ↦ hu hγD⟩
    intro x hx
    obtain ⟨z, _, hγz, hxz⟩ := hDdir (top γ) hγD x hx
    rw [eq_top_of_top_le hγz] at hxz
    exact hxz
  · push Not at htop
    obtain ⟨x₀, hx₀D⟩ := hDne
    cases x₀ with
    | top γ => exact False.elim (htop γ hx₀D)
    | fin α₀ β₀ =>
      have hcol := directed_col hDdir htop hx₀D
      let B : Set OmegaOne := {β | fin α₀ β ∈ D}
      have hBne : B.Nonempty := ⟨β₀, hx₀D⟩
      by_cases hBbdd : BddAbove B
      · let s : OmegaOne := sSup B
        have hsLUB : IsLUB B s := isLUB_csSup hBne hBbdd
        refine ⟨fin α₀ s, ?_, ?_⟩
        · intro x hx
          obtain ⟨β, rfl⟩ := hcol x hx
          exact ⟨rfl, hsLUB.1 hx⟩
        · intro u hu
          cases u with
          | fin α' β' =>
            have h0le : fin α₀ β₀ ≤ fin α' β' := hu hx₀D
            have hα' : α₀ = α' := h0le.1
            refine ⟨hα', hsLUB.2 fun β hβ ↦ ?_⟩
            exact (hu hβ).2
          | top γ =>
            by_cases hαγ : α₀ = γ
            · exact Or.inl hαγ
            · refine Or.inr (hsLUB.2 fun β hβ ↦ ?_)
              rcases hu hβ with h | h
              · exact False.elim (hαγ h)
              · exact h
      · refine ⟨top α₀, ?_, ?_⟩
        · intro x hx
          obtain ⟨β, rfl⟩ := hcol x hx
          exact Or.inl rfl
        · intro u hu
          cases u with
          | fin α' β' =>
            exfalso
            apply hBbdd
            exact ⟨β', fun β hβ ↦ (hu hβ).2⟩
          | top γ =>
            by_contra hne
            have hγub : γ ∈ upperBounds B := by
              intro β hβ
              rcases hu hβ with h | h
              · exact False.elim (hne h)
              · exact h
            exact hBbdd ⟨γ, hγub⟩

/-- The Scott topology on `UncountableJohnstone`. -/
@[instance_reducible]
def scottTopology : TopologicalSpace UncountableJohnstone where
  IsOpen := IsScottOpen
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ⟨x, hx⟩ _ _ _ _ ↦ ⟨x, hx, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx y hxy ↦ ⟨hU.1 x hx.1 y hxy, hV.1 x hx.2 y hxy⟩, ?_⟩
    intro D hDne hDdir s hsLUB hsUV
    obtain ⟨d₁, hd₁D, hd₁U⟩ := hU.2 D hDne hDdir s hsLUB hsUV.1
    obtain ⟨d₂, hd₂D, hd₂V⟩ := hV.2 D hDne hDdir s hsLUB hsUV.2
    obtain ⟨d₃, hd₃D, h13, h23⟩ := hDdir d₁ hd₁D d₂ hd₂D
    exact ⟨d₃, hd₃D, hU.1 d₁ hd₁U d₃ h13, hV.1 d₂ hd₂V d₃ h23⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun x ⟨U, hU𝒮, hxU⟩ y hxy ↦ ⟨U, hU𝒮, (h𝒮 U hU𝒮).1 x hxU y hxy⟩, ?_⟩
    intro D hDne hDdir s hsLUB ⟨U, hU𝒮, hsU⟩
    obtain ⟨d, hdD, hdU⟩ := (h𝒮 U hU𝒮).2 D hDne hDdir s hsLUB hsU
    exact ⟨d, hdD, U, hU𝒮, hdU⟩

lemma isScottTopology_scottTopology : IsScottTopology scottTopology :=
  fun _ ↦ Iff.rfl

/-- Every Scott-open set containing `top α` meets column `α` at some `fin α β`. -/
lemma exists_fin_mem_of_top_mem {U : Set UncountableJohnstone} (hU : IsScottOpen U)
    {α : OmegaOne} (hα : top α ∈ U) : ∃ β : OmegaOne, fin α β ∈ U := by
  let D : Set UncountableJohnstone := range (fin α)
  have hDne : D.Nonempty := ⟨fin α ⊥, ⊥, rfl⟩
  have hDdir : DirectedOn (· ≤ ·) D := by
    rintro _ ⟨β₁, rfl⟩ _ ⟨β₂, rfl⟩
    exact ⟨fin α (max β₁ β₂), ⟨max β₁ β₂, rfl⟩, ⟨rfl, le_max_left _ _⟩, ⟨rfl, le_max_right _ _⟩⟩
  have hDLUB : IsLUB D (top α) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨β, rfl⟩
      exact Or.inl rfl
    · intro u hu
      cases u with
      | fin α' β' =>
        obtain ⟨β'', hβ''⟩ := exists_gt β'
        have hle : fin α β'' ≤ fin α' β' := hu ⟨β'', rfl⟩
        exact False.elim (not_lt_of_ge hle.2 hβ'')
      | top γ =>
        obtain ⟨β'', hβ''⟩ := exists_gt γ
        rcases hu ⟨β'', rfl⟩ with h | h
        · exact h
        · exact False.elim (not_lt_of_ge h hβ'')
  obtain ⟨_, ⟨β, rfl⟩, hβU⟩ := hU.2 D hDne hDdir (top α) hDLUB hα
  exact ⟨β, hβU⟩

/-- Principal downsets are Scott-closed. -/
lemma isClosed_Iic (x : UncountableJohnstone) :
    @IsClosed UncountableJohnstone scottTopology {y | y ≤ x} := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  rw [← isOpen_compl_iff]
  change IsScottOpen {y | y ≤ x}ᶜ
  refine ⟨fun a ha b hab hbx ↦ ha (hab.trans hbx), ?_⟩
  intro D _ _ s hsLUB hs
  by_contra hD
  push Not at hD
  have hub : x ∈ upperBounds D := fun d hd ↦ by
    by_contra hdx
    have hmem : d ∈ D ∩ {y | y ≤ x}ᶜ := ⟨hd, hdx⟩
    rw [hD] at hmem
    exact hmem
  exact hs (hsLUB.2 hub)

/-- The Scott space of `UncountableJohnstone` is not sober. -/
lemma not_isSoberSpace : ¬ @IsSoberSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  intro hsober
  have hirr : IsIrreducible (univ : Set UncountableJohnstone) := by
    refine ⟨⟨top ⊥, trivial⟩, ?_⟩
    intro U V hUo hVo hUne hVne
    obtain ⟨u, _, huU⟩ := hUne
    obtain ⟨v, _, hvV⟩ := hVne
    have hUtop : ∃ α₁, top α₁ ∈ U := by
      cases u with
      | fin α β => exact ⟨α, hUo.1 _ huU _ (Or.inl rfl)⟩
      | top α => exact ⟨α, huU⟩
    have hVtop : ∃ α₂, top α₂ ∈ V := by
      cases v with
      | fin α β => exact ⟨α, hVo.1 _ hvV _ (Or.inl rfl)⟩
      | top α => exact ⟨α, hvV⟩
    obtain ⟨α₁, hα₁U⟩ := hUtop
    obtain ⟨α₂, hα₂V⟩ := hVtop
    obtain ⟨β₁, hβ₁U⟩ := exists_fin_mem_of_top_mem hUo hα₁U
    obtain ⟨β₂, hβ₂V⟩ := exists_fin_mem_of_top_mem hVo hα₂V
    refine ⟨top (max β₁ β₂), trivial, ?_, ?_⟩
    · exact hUo.1 _ hβ₁U _ (Or.inr (le_max_left β₁ β₂))
    · exact hVo.1 _ hβ₂V _ (Or.inr (le_max_right β₁ β₂))
  obtain ⟨x, hx, _⟩ := hsober univ isClosed_univ hirr
  have hsub : closure ({x} : Set UncountableJohnstone) ⊆ {y | y ≤ x} :=
    closure_minimal (singleton_subset_iff.mpr (le_rfl : x ≤ x)) (isClosed_Iic x)
  rw [hx] at hsub
  obtain ⟨γ, hγ⟩ := exists_gt (⊥ : OmegaOne)
  have h1 : top ⊥ ≤ x := hsub trivial
  have h2 : top γ ≤ x := hsub trivial
  rw [eq_top_of_top_le h1] at h2
  exact hγ.ne h2.symm

/-- First family of test Scott-open sets: `V δ S` contains all `top` points, all `fin α β` with
`β > δ`, and all `fin α β` with `α ∉ S`. -/
def openV (δ : OmegaOne) (S : Set OmegaOne) : Set UncountableJohnstone :=
  {x | match x with
    | .fin α β => δ < β ∨ α ∉ S
    | .top _ => True}

lemma isScottOpen_openV (δ : OmegaOne) (S : Set OmegaOne) : IsScottOpen (openV δ S) := by
  refine ⟨?_, ?_⟩
  · intro x hx y hxy
    cases x with
    | fin α β =>
      cases y with
      | fin α' β' =>
        rcases hx with hβ | hα
        · exact Or.inl (lt_of_lt_of_le hβ hxy.2)
        · exact Or.inr (hxy.1 ▸ hα)
      | top _ => trivial
    | top _ =>
      cases y with
      | fin _ _ => exact False.elim hxy
      | top _ => trivial
  · intro D hDne hDdir s hsLUB hsV
    by_cases htop : ∃ γ, top γ ∈ D
    · obtain ⟨γ, hγD⟩ := htop
      exact ⟨top γ, hγD, trivial⟩
    · push Not at htop
      obtain ⟨x₀, hx₀D⟩ := hDne
      cases x₀ with
      | top γ => exact False.elim (htop γ hx₀D)
      | fin α₀ β₀ =>
        have hcol := directed_col hDdir htop hx₀D
        let B : Set OmegaOne := {β | fin α₀ β ∈ D}
        cases s with
        | top γ =>
          have hnotbdd : ¬ BddAbove B := by
            intro ⟨b, hb⟩
            have hle : top γ ≤ fin α₀ b := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              exact ⟨rfl, hb hx⟩
            exact not_top_le_fin hle
          have hnotub : ¬ δ ∈ upperBounds B := fun h ↦ hnotbdd ⟨δ, h⟩
          simp only [upperBounds, mem_ofPred_eq, not_forall, not_le] at hnotub
          obtain ⟨β, hβB, hδβ⟩ := hnotub
          exact ⟨fin α₀ β, hβB, Or.inl hδβ⟩
        | fin α lam =>
          have hα : α₀ = α := (hsLUB.1 hx₀D).1
          subst hα
          rcases hsV with hδlam | hαS
          · by_contra hno
            push Not at hno
            have hle : fin α₀ lam ≤ fin α₀ δ := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              refine ⟨rfl, le_of_not_gt fun hδβ ↦ ?_⟩
              have hmem : fin α₀ β ∈ D ∩ openV δ S := ⟨hx, Or.inl hδβ⟩
              rw [hno] at hmem
              exact hmem
            exact not_lt_of_ge hle.2 hδlam
          · exact ⟨fin α₀ β₀, hx₀D, Or.inr hαS⟩

/-- Second family of test Scott-closed sets: `F δ S` consists of all `fin α β` with `β ≤ δ` or
`α ∈ S`, and all `top γ` with `γ ∈ S`, assuming every `γ ∈ S` satisfies `γ ≤ δ`. -/
def closedF (δ : OmegaOne) (S : Set OmegaOne) : Set UncountableJohnstone :=
  {x | match x with
    | .fin α β => β ≤ δ ∨ α ∈ S
    | .top γ => γ ∈ S}

lemma isScottOpen_compl_closedF {δ : OmegaOne} {S : Set OmegaOne} (hS : ∀ γ ∈ S, γ ≤ δ) :
    IsScottOpen (closedF δ S)ᶜ := by
  refine ⟨fun x hx y hxy hyF ↦ hx ?_, ?_⟩
  · cases x with
    | fin α β =>
      cases y with
      | fin α' β' =>
        rcases hyF with hβ' | hα'
        · exact Or.inl (hxy.2.trans hβ')
        · exact Or.inr (hxy.1.symm ▸ hα')
      | top γ =>
        rcases hxy with rfl | hβγ
        · exact Or.inr hyF
        · exact Or.inl (hβγ.trans (hS γ hyF))
    | top γ =>
      cases y with
      | fin _ _ => exact False.elim hxy
      | top γ' => exact hxy ▸ hyF
  · intro D hDne hDdir s hsLUB hs
    by_contra hno
    push Not at hno
    have hDF : ∀ x ∈ D, x ∈ closedF δ S := fun x hx ↦ by
      by_contra hxc
      have hmem : x ∈ D ∩ (closedF δ S)ᶜ := ⟨hx, hxc⟩
      rw [hno] at hmem
      exact hmem
    by_cases htop : ∃ γ, top γ ∈ D
    · obtain ⟨γ, hγD⟩ := htop
      have hsEq : s = top γ := eq_top_of_top_le (hsLUB.1 hγD)
      exact hs (hsEq ▸ hDF (top γ) hγD)
    · push Not at htop
      obtain ⟨x₀, hx₀D⟩ := hDne
      cases x₀ with
      | top γ => exact False.elim (htop γ hx₀D)
      | fin α₀ β₀ =>
        have hcol := directed_col hDdir htop hx₀D
        by_cases hα₀S : α₀ ∈ S
        · cases s with
          | fin α β =>
            have hα : α₀ = α := (hsLUB.1 hx₀D).1
            exact hs (Or.inr (hα ▸ hα₀S))
          | top γ =>
            have hle : top γ ≤ top α₀ := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              exact Or.inl rfl
            exact hs (hle ▸ hα₀S)
        · have hub : fin α₀ δ ∈ upperBounds D := fun x hx ↦ by
            obtain ⟨β, rfl⟩ := hcol x hx
            rcases hDF (fin α₀ β) hx with hβδ | hαS
            · exact ⟨rfl, hβδ⟩
            · exact False.elim (hα₀S hαS)
          have hsle : s ≤ fin α₀ δ := hsLUB.2 hub
          cases s with
          | fin α β => exact hs (Or.inl hsle.2)
          | top _ => exact not_top_le_fin hsle

/-- Saturated sets in the Scott topology are upward closed. -/
lemma saturated_upper {K : Set UncountableJohnstone}
    (hK : @IsSaturatedSet UncountableJohnstone scottTopology K)
    {x y : UncountableJohnstone} (hx : x ∈ K) (hxy : x ≤ y) : y ∈ K := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  rw [hK]
  intro U ⟨hUo, hKU⟩
  exact hUo.1 x (hKU hx) y hxy

/-- For any compact `K` and any bound `δ`, only finitely many columns meet `K` at height `≤ δ`. -/
lemma finite_cols_le {K : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K) (δ : OmegaOne) :
    {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K}.Finite := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  by_contra hinf
  have hinf' : {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K}.Infinite := hinf
  let emb := hinf'.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, ∃ β ≤ δ, fin (g n) β ∈ K := fun n ↦ (emb n).property
  let U : ℕ → Set UncountableJohnstone := fun n ↦ openV δ {α | ∃ m ≥ n, g m = α}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isScottOpen_openV δ _
  have hUcov : K ⊆ ⋃ n, U n := by
    intro x _
    cases x with
    | top _ => exact mem_iUnion.mpr ⟨0, trivial⟩
    | fin α β =>
      by_cases h : ∃ m, g m = α
      · obtain ⟨m, rfl⟩ := h
        refine mem_iUnion.mpr ⟨m + 1, Or.inr ?_⟩
        rintro ⟨k, hkm, hgk⟩
        have hk : k = m := hg_inj hgk
        omega
      · refine mem_iUnion.mpr ⟨0, Or.inr ?_⟩
        rintro ⟨k, _, hgk⟩
        exact h ⟨k, hgk⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hUcov
  let N : ℕ := t.sup id + 1
  obtain ⟨βN, hβNle, hfinN⟩ := hg_mem N
  have hmem := ht hfinN
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hUn⟩ := hmem
  rcases hUn with hlt | hnotS
  · exact not_lt_of_ge hβNle hlt
  · have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    exact hnotS ⟨N, hnle, rfl⟩

/-- Any compact subset `K` meets only finitely many columns in `ω₁ × ω₁`. -/
lemma finite_cols {K : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K) :
    {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K}.Finite := by
  by_contra hinf
  have hinf' : {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K}.Infinite := hinf
  let emb := hinf'.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, ∃ β : OmegaOne, fin (g n) β ∈ K := fun n ↦ (emb n).property
  choose β hβ using hg_mem
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  have hsub : range g ⊆ {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K} := by
    rintro _ ⟨n, rfl⟩
    exact ⟨β n, hδ ⟨n, rfl⟩, hβ n⟩
  exact (Set.infinite_range_of_injective hg_inj) ((finite_cols_le hKc δ).subset hsub)

/-- If `K` is compact and `K \ U` contains no `fin` elements (for open `U`), then `K \ U` is
finite. -/
lemma finite_diff_of_no_fin {K U : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K)
    (hUo : @IsOpen UncountableJohnstone scottTopology U)
    (hnofin : ∀ α β, fin α β ∈ K → fin α β ∈ U) : (K \ U).Finite := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  by_contra hinf
  have hinfTop : {γ : OmegaOne | top γ ∈ K \ U}.Infinite := by
    intro hfin
    apply hinf
    refine (hfin.image top).subset ?_
    intro x hx
    cases x with
    | fin α β => exact False.elim (hx.2 (hnofin α β hx.1))
    | top γ => exact ⟨γ, hx, rfl⟩
  let emb := hinfTop.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, top (g n) ∈ K \ U := fun n ↦ (emb n).property
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  let W : ℕ → Set UncountableJohnstone :=
    fun n ↦ U ∪ (closedF δ {γ | ∃ m ≥ n, g m = γ})ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    hUo.union (isScottOpen_compl_closedF fun γ ⟨m, _, hm⟩ ↦ hm ▸ hδ ⟨m, rfl⟩)
  have hWcov : K ⊆ ⋃ n, W n := by
    intro x hx
    cases x with
    | fin α β => exact mem_iUnion.mpr ⟨0, Or.inl (hnofin α β hx)⟩
    | top γ =>
      by_cases h : ∃ m, g m = γ
      · obtain ⟨m, rfl⟩ := h
        refine mem_iUnion.mpr ⟨m + 1, Or.inr ?_⟩
        rintro ⟨k, hkm, hgk⟩
        have hk : k = m := hg_inj hgk
        omega
      · refine mem_iUnion.mpr ⟨0, Or.inr ?_⟩
        rintro ⟨k, _, hgk⟩
        exact h ⟨k, hgk⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo hWcov
  let N : ℕ := t.sup id + 1
  have htopN : top (g N) ∈ K \ U := hg_mem N
  have hmem := ht htopN.1
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hWn⟩ := hmem
  rcases hWn with hU | hnotF
  · exact htopN.2 hU
  · have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    exact hnotF ⟨N, hnle, rfl⟩

/-- A downward-directed family of nonempty subsets of a finite set has nonempty intersection. -/
lemma nonempty_sInter_of_finite {α : Type*} {ℱ : Set (Set α)} {A : Set α}
    (hAfin : A.Finite) (hℱne : ℱ.Nonempty)
    (hℱsub : ∀ K ∈ ℱ, (K ∩ A).Nonempty)
    (hℱdir : ∀ K₁ ∈ ℱ, ∀ K₂ ∈ ℱ, ∃ K₃ ∈ ℱ, K₃ ⊆ K₁ ∩ K₂) :
    (⋂₀ ℱ ∩ A).Nonempty := by
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hcov : ∀ a ∈ A, ∃ K ∈ ℱ, a ∉ K := by
    intro a ha
    by_contra h
    push Not at h
    have : a ∈ ⋂₀ ℱ ∩ A := ⟨h, ha⟩
    rw [hemp] at this
    exact this
  choose K hKℱ haK using hcov
  have hfin : ∃ K₀ ∈ ℱ, ∀ a ∈ A, a ∉ K₀ := by
    classical
    suffices h : ∀ s : Finset α, (∀ a ∈ s, a ∈ A) → ∃ K₀ ∈ ℱ, ∀ a ∈ s, a ∉ K₀ by
      obtain ⟨K₀, hK₀, hdisj⟩ := h hAfin.toFinset (fun a ha ↦ hAfin.mem_toFinset.mp ha)
      exact ⟨K₀, hK₀, fun a ha ↦ hdisj a (hAfin.mem_toFinset.mpr ha)⟩
    intro s
    refine Finset.induction_on s ?_ ?_
    · intro _
      obtain ⟨K₀, hK₀⟩ := hℱne
      exact ⟨K₀, hK₀, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
    · intro a s _ ih hsA
      obtain ⟨K₁, hK₁ℱ, hsK₁⟩ := ih fun b hb ↦ hsA b (Finset.mem_insert_of_mem hb)
      have haA : a ∈ A := hsA a (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂ℱ, hK₂sub⟩ := hℱdir K₁ hK₁ℱ (K a haA) (hKℱ a haA)
      refine ⟨K₂, hK₂ℱ, fun b hb ↦ ?_⟩
      rcases Finset.mem_insert.mp hb with rfl | hbs
      · exact fun h ↦ haK b haA (hK₂sub h).2
      · exact fun h ↦ hsK₁ b hbs (hK₂sub h).1
  obtain ⟨K₀, hK₀ℱ, hK₀disj⟩ := hfin
  obtain ⟨a, haK₀, haA⟩ := hℱsub K₀ hK₀ℱ
  exact hK₀disj a haA haK₀

/-- The Scott space of `UncountableJohnstone` is well-filtered. -/
lemma isWellFilteredSpace : @IsWellFilteredSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  intro ℱ U hℱne hUo hℱcs hℱdir hsub
  by_contra hno
  push Not at hno
  have hKdiffne : ∀ K ∈ ℱ, (K \ U).Nonempty := fun K hK ↦
    Set.sdiff_nonempty.mpr (hno K hK)
  let B : Set UncountableJohnstone → Set OmegaOne :=
    fun K ↦ {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K \ U}
  by_cases hBempty : ∃ K₁ ∈ ℱ, B K₁ = ∅
  · obtain ⟨K₁, hK₁ℱ, hBK₁⟩ := hBempty
    have hnofin : ∀ α β, fin α β ∈ K₁ → fin α β ∈ U := fun α β hmem ↦ by
      by_contra hnotU
      have : α ∈ B K₁ := ⟨β, hmem, hnotU⟩
      rw [hBK₁] at this
      exact this
    have hfin : (K₁ \ U).Finite := finite_diff_of_no_fin (hℱcs K₁ hK₁ℱ).1 hUo hnofin
    have hmeet : ∀ K ∈ ℱ, (K ∩ (K₁ \ U)).Nonempty := by
      intro K hKℱ
      obtain ⟨K', hK'ℱ, hK'sub⟩ := hℱdir K hKℱ K₁ hK₁ℱ
      obtain ⟨x, hxK', hxU⟩ := hKdiffne K' hK'ℱ
      exact ⟨x, (hK'sub hxK').1, (hK'sub hxK').2, hxU⟩
    obtain ⟨x, hxInter, _, hxU⟩ := nonempty_sInter_of_finite hfin hℱne hmeet hℱdir
    exact hxU (hsub hxInter)
  · push Not at hBempty
    obtain ⟨K₀, hK₀ℱ⟩ := hℱne
    have hBK₀fin : (B K₀).Finite :=
      (finite_cols (hℱcs K₀ hK₀ℱ).1).subset fun α ⟨β, h⟩ ↦ ⟨β, h.1⟩
    let ℬ : Set (Set OmegaOne) := B '' ℱ
    have hℬne : ℬ.Nonempty := ⟨B K₀, K₀, hK₀ℱ, rfl⟩
    have hℬdir : ∀ S₁ ∈ ℬ, ∀ S₂ ∈ ℬ, ∃ S₃ ∈ ℬ, S₃ ⊆ S₁ ∩ S₂ := by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, hK₃sub⟩ := hℱdir K₁ hK₁ K₂ hK₂
      exact ⟨B K₃, ⟨K₃, hK₃, rfl⟩, fun α ⟨β, hβK₃, hβU⟩ ↦
        ⟨⟨β, (hK₃sub hβK₃).1, hβU⟩, ⟨β, (hK₃sub hβK₃).2, hβU⟩⟩⟩
    have hℬmeet : ∀ S ∈ ℬ, (S ∩ B K₀).Nonempty := by
      rintro _ ⟨K, hK, rfl⟩
      obtain ⟨K', hK', hK'sub⟩ := hℱdir K hK K₀ hK₀ℱ
      obtain ⟨α, β, hβK', hβU⟩ := hBempty K' hK'
      exact ⟨α, ⟨β, (hK'sub hβK').1, hβU⟩, ⟨β, (hK'sub hβK').2, hβU⟩⟩
    obtain ⟨α₁, hα₁Inter, _⟩ := nonempty_sInter_of_finite hBK₀fin hℬne hℬmeet hℬdir
    have hα₁all : ∀ K ∈ ℱ, ∃ β : OmegaOne, fin α₁ β ∈ K \ U := fun K hK ↦
      hα₁Inter (B K) ⟨K, hK, rfl⟩
    have htopMem : top α₁ ∈ ⋂₀ ℱ := by
      intro K hK
      obtain ⟨β, hβK, _⟩ := hα₁all K hK
      exact saturated_upper (hℱcs K hK).2 hβK (Or.inl rfl)
    obtain ⟨β₁, hβ₁U⟩ := exists_fin_mem_of_top_mem hUo (hsub htopMem)
    let M : Set OmegaOne := {m | ∃ K ∈ ℱ,
      fin α₁ m ∈ K ∧ ∀ β : OmegaOne, fin α₁ β ∈ K → m ≤ β}
    have hMne : M.Nonempty := by
      obtain ⟨β, hβK₀, _⟩ := hα₁all K₀ hK₀ℱ
      let S := {β : OmegaOne | fin α₁ β ∈ K₀}
      have hSne : S.Nonempty := ⟨β, hβK₀⟩
      exact ⟨WellFounded.min wellFounded_lt S hSne, K₀, hK₀ℱ,
        WellFounded.min_mem wellFounded_lt S hSne,
        fun γ hγ ↦ le_of_not_gt (WellFounded.not_lt_min wellFounded_lt S hγ)⟩
    have hMnotU : ∀ m ∈ M, fin α₁ m ∉ U := by
      rintro m ⟨K, hK, _, hmmin⟩ hmU
      obtain ⟨β, hβK, hβU⟩ := hα₁all K hK
      exact hβU (hUo.1 _ hmU _ ⟨rfl, hmmin β hβK⟩)
    have hMbdd : BddAbove M := by
      refine ⟨β₁, fun m hm ↦ le_of_not_gt fun hlt ↦ ?_⟩
      exact hMnotU m hm (hUo.1 _ hβ₁U _ ⟨rfl, hlt.le⟩)
    let lam : OmegaOne := sSup M
    have hlamLUB : IsLUB M lam := isLUB_csSup hMne hMbdd
    have hlamInter : fin α₁ lam ∈ ⋂₀ ℱ := by
      intro K hK
      obtain ⟨β, hβK, _⟩ := hα₁all K hK
      let S := {γ : OmegaOne | fin α₁ γ ∈ K}
      have hSne : S.Nonempty := ⟨β, hβK⟩
      let mK := WellFounded.min wellFounded_lt S hSne
      have hmK_mem : mK ∈ M := ⟨K, hK, WellFounded.min_mem wellFounded_lt S hSne,
        fun γ hγ ↦ le_of_not_gt (WellFounded.not_lt_min wellFounded_lt S hγ)⟩
      exact saturated_upper (hℱcs K hK).2 (WellFounded.min_mem wellFounded_lt S hSne)
        ⟨rfl, hlamLUB.1 hmK_mem⟩
    have hlamU : fin α₁ lam ∈ U := hsub hlamInter
    by_cases hlamM : lam ∈ M
    · exact hMnotU lam hlamM hlamU
    · let D : Set UncountableJohnstone := {x | ∃ m ∈ M, x = fin α₁ m}
      have hDne : D.Nonempty := by
        obtain ⟨m, hm⟩ := hMne
        exact ⟨fin α₁ m, m, hm, rfl⟩
      have hDdir : DirectedOn (· ≤ ·) D := by
        rintro _ ⟨m₁, hm₁, rfl⟩ _ ⟨m₂, hm₂, rfl⟩
        rcases le_total m₁ m₂ with h12 | h21
        · exact ⟨fin α₁ m₂, ⟨m₂, hm₂, rfl⟩, ⟨rfl, h12⟩, le_rfl⟩
        · exact ⟨fin α₁ m₁, ⟨m₁, hm₁, rfl⟩, le_rfl, ⟨rfl, h21⟩⟩
      have hDLUB : IsLUB D (fin α₁ lam) := by
        refine ⟨?_, ?_⟩
        · rintro _ ⟨m, hm, rfl⟩
          exact ⟨rfl, hlamLUB.1 hm⟩
        · intro u hu
          obtain ⟨m₀, hm₀⟩ := hMne
          cases u with
          | fin α' β' =>
            have h0le : fin α₁ m₀ ≤ fin α' β' := hu ⟨m₀, hm₀, rfl⟩
            exact ⟨h0le.1, hlamLUB.2 fun m hm ↦ (hu ⟨m, hm, rfl⟩).2⟩
          | top γ =>
            by_cases hαγ : α₁ = γ
            · exact Or.inl hαγ
            · refine Or.inr (hlamLUB.2 fun m hm ↦ ?_)
              rcases hu ⟨m, hm, rfl⟩ with h | h
              · exact False.elim (hαγ h)
              · exact h
      obtain ⟨_, ⟨m, hmM, rfl⟩, hmU⟩ := hUo.2 D hDne hDdir (fin α₁ lam) hDLUB hlamU
      exact hMnotU m hmM hmU

/-- `UncountableJohnstone` is uncountable. -/
theorem not_countable : ¬ Countable UncountableJohnstone := by
  intro h
  have htop : Function.Injective top := fun _ _ h ↦ by injection h
  have : Countable OmegaOne := htop.countable
  exact _root_.not_countable (α := OmegaOne) this

/-- `UncountableJohnstone` with its Scott topology is not compact. -/
theorem not_compactSpace : ¬ @CompactSpace UncountableJohnstone scottTopology := by
  intro hc
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  have hfin := finite_cols (isCompact_univ (X := UncountableJohnstone))
  have huniv :
      {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ (univ : Set UncountableJohnstone)} = univ :=
    eq_univ_of_forall fun α ↦ ⟨⊥, trivial⟩
  rw [huniv] at hfin
  exact Set.infinite_univ hfin

/-- Principal upper sets are compact in the Scott topology. -/
private lemma isCompact_Ici_scott (x : UncountableJohnstone) :
    @IsCompact UncountableJohnstone scottTopology (Ici x) := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (le_refl x))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, (hUo i).1 _ hi _ hy⟩⟩

/-- Principal upper sets are saturated in the Scott topology. -/
private lemma isSaturated_Ici_scott (x : UncountableJohnstone) :
    @TopologyByExample.IsSaturated UncountableJohnstone scottTopology (Ici x) := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine Subset.antisymm (fun y hy ↦ ?_) (TopologyByExample.subset_saturation _)
  by_contra hnot
  have hopen : IsOpen (Iic y)ᶜ := (isClosed_Iic y).isOpen_compl
  have hsub : Ici x ⊆ (Iic y)ᶜ := fun z (hxz : x ≤ z) (hzy : z ≤ y) ↦ hnot (le_trans hxz hzy)
  exact hy (Iic y)ᶜ ⟨hopen, hsub⟩ (le_refl y)

/-- `UncountableJohnstone` with its Scott topology is not coherent. -/
theorem not_coherentSpace : ¬ @CoherentSpace UncountableJohnstone scottTopology := by
  intro hcoh
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  let α₀ : OmegaOne := ⊥
  let α₁ : OmegaOne := Order.succ (⊥ : OmegaOne)
  have hne : α₀ ≠ α₁ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have hK : IsCompact (Ici (fin α₀ ⊥) ∩ Ici (fin α₁ ⊥)) :=
    hcoh.isCompact_inter _ _ (isCompact_Ici_scott _) (isSaturated_Ici_scott _)
      (isCompact_Ici_scott _) (isSaturated_Ici_scott _)
  have hfin := finite_diff_of_no_fin hK isOpen_empty fun α β hmem ↦ by
    exact (hne (hmem.1.1.trans hmem.2.1.symm)).elim
  rw [sdiff_empty] at hfin
  have hrange : range top ⊆ Ici (fin α₀ ⊥) ∩ Ici (fin α₁ ⊥) := by
    rintro _ ⟨γ, rfl⟩
    exact ⟨Or.inr bot_le, Or.inr bot_le⟩
  exact (Set.infinite_range_of_injective (fun _ _ h ↦ by injection h)) (hfin.subset hrange)

/-- `UncountableJohnstone` with its Scott topology is a Baire space. -/
theorem baireSpace : @BaireSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hex (U : Set UncountableJohnstone) (hU : IsOpen U) (hne : U.Nonempty) :
      ∃ β : OmegaOne, ∀ γ, β ≤ γ → top γ ∈ U := by
    obtain ⟨x, hx⟩ := hne
    cases x with
    | fin α β => exact ⟨β, fun γ hβγ ↦ hU.1 _ hx _ (Or.inr hβγ)⟩
    | top α =>
      obtain ⟨β, hβ⟩ := exists_fin_mem_of_top_mem hU hx
      exact ⟨β, fun γ hβγ ↦ hU.1 _ hβ _ (Or.inr hβγ)⟩
  choose β hβ using fun n ↦ hex (f n) (hfo n) ((hfd n).nonempty_iff.mpr ⟨top ⊥⟩)
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨βV, hβV⟩ := hex V hVo hVne
  refine ⟨top (max δ βV), hβV _ (le_max_right _ _), mem_iInter.mpr fun n ↦ ?_⟩
  exact hβ n _ (le_trans (hδ ⟨n, rfl⟩) (le_max_left _ _))

end UncountableJohnstone

/-- **TBE-OP-0427** holds: there exists a dcpo whose Scott space is well-filtered yet not sober. -/
theorem proved : SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober :=
  ⟨UncountableJohnstone, UncountableJohnstone.instPartialOrder, UncountableJohnstone.scottTopology,
    UncountableJohnstone.isDCPO, UncountableJohnstone.isScottTopology_scottTopology,
    UncountableJohnstone.isWellFilteredSpace, UncountableJohnstone.not_isSoberSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0427
