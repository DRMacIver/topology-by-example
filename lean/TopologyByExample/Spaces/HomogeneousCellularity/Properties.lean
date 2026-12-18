/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.Extensions
public import TopologyByExample.Theorems.TinyBundle039
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.HomogeneousCellularity.Properties`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.Homogeneity
section _Consolidated_001

/-!
# Back-and-forth homogeneity of the row space

This file formalizes Section 3 ("Back and forth"):
* `limitChain`: the limit of a chain of `PartialIso κ p q` extensions.
* `extendIncludeRow`: including any specified row on the left (via its dependency closure in
  nondecreasing level order), adding at most `κ` rows on each side.
* `isHomogeneous_rowSpace`: transfinite back-and-forth of length `2^κ`, proving
  `IsHomogeneousSpace (RowSpace κ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 1. Limit of a chain of extensions -/

/-- The limit of a nonempty chain of `PartialIso κ p q` extensions. -/
noncomputable def limitChain {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    PartialIso κ p q := by
  classical
  let A : Set (Row κ) := ⋃ i : ι, (φ i).A
  let B : Set (Row κ) := ⋃ i : ι, (φ i).B
  have hA : IsClosedSet A := isClosedSet_iUnion fun i => (φ i).hA
  have hB : IsClosedSet B := isClosedSet_iUnion fun i => (φ i).hB
  have hA_sub : ∀ i : ι, (φ i).A ⊆ A := fun i => subset_iUnion (fun i => (φ i).A) i
  have hB_sub : ∀ i : ι, (φ i).B ⊆ B := fun i => subset_iUnion (fun i => (φ i).B) i
  -- Agreement of forward maps on overlapping `B`-coordinates:
  have hfwd_agree : ∀ (x : XSub κ A) (i j : ι) (s : Row κ) (hi : s ∈ (φ i).B) (hj : s ∈ (φ j).B),
      ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s, hi⟩ =
      ((φ j).h (restrictSub (φ j).hA (hA_sub j) x)).val ⟨s, hj⟩ := by
    intro x i j s hi hj
    rcases hchain i j with ⟨hAij, hBij, hcij⟩ | ⟨hAji, hBji, hcji⟩
    · have h1 := hcij (restrictSub (φ j).hA (hA_sub j) x)
      have hres : restrictSub (φ i).hA hAij (restrictSub (φ j).hA (hA_sub j) x) =
          restrictSub (φ i).hA (hA_sub i) x := by ext u; rfl
      rw [hres] at h1
      exact (congrFun (congrArg Subtype.val h1) ⟨s, hi⟩).symm
    · have h1 := hcji (restrictSub (φ i).hA (hA_sub i) x)
      have hres : restrictSub (φ j).hA hAji (restrictSub (φ i).hA (hA_sub i) x) =
          restrictSub (φ j).hA (hA_sub j) x := by ext u; rfl
      rw [hres] at h1
      exact congrFun (congrArg Subtype.val h1) ⟨s, hj⟩
  -- Agreement of inverse maps on overlapping `A`-coordinates:
  have hinv_agree : ∀ (y : XSub κ B) (i j : ι) (s : Row κ) (hi : s ∈ (φ i).A) (hj : s ∈ (φ j).A),
      ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s, hi⟩ =
      ((φ j).h.symm (restrictSub (φ j).hB (hB_sub j) y)).val ⟨s, hj⟩ := by
    intro y i j s hi hj
    rcases hchain i j with hij | hji
    · obtain ⟨hBij, hAij, hcij⟩ := PartialIso.extends_symm hij
      have h1 := hcij (restrictSub (φ j).symm.hA (hB_sub j) y)
      have hres : restrictSub (φ i).symm.hA hBij (restrictSub (φ j).symm.hA (hB_sub j) y) =
          restrictSub (φ i).symm.hA (hB_sub i) y := by ext u; rfl
      rw [hres] at h1
      exact (congrFun (congrArg Subtype.val h1) ⟨s, hi⟩).symm
    · obtain ⟨hBji, hAji, hcji⟩ := PartialIso.extends_symm hji
      have h1 := hcji (restrictSub (φ i).symm.hA (hB_sub i) y)
      have hres : restrictSub (φ j).symm.hA hBji (restrictSub (φ i).symm.hA (hB_sub i) y) =
          restrictSub (φ j).symm.hA (hB_sub j) y := by ext u; rfl
      rw [hres] at h1
      exact congrFun (congrArg Subtype.val h1) ⟨s, hj⟩
  -- Forward map `toF : XSub κ A → XSub κ B`:
  let toF_raw : XSub κ A → B → BlankOr (ValIdx κ) := fun x s =>
    let hi := mem_iUnion.mp s.property
    ((φ hi.choose).h (restrictSub (φ hi.choose).hA (hA_sub hi.choose) x)).val
      ⟨s.val, hi.choose_spec⟩
  have htoF_eq : ∀ (x : XSub κ A) (i : ι) (s : Row κ) (hs : s ∈ (φ i).B),
      toF_raw x ⟨s, hB_sub i hs⟩ = ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s, hs⟩ := by
    intro x i s hs
    exact hfwd_agree x _ i s _ hs
  let toF : XSub κ A → XSub κ B := fun x =>
    ⟨toF_raw x, fun s k hsk => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
      have hEq : toF_raw x s = ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s.val, hi⟩ :=
        htoF_eq x i s.val hi
      rw [hEq] at hsk
      have hsat := ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).property ⟨s.val, hi⟩ k hsk
      refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
      intro w hw
      have hwB : w ∈ (φ i).B := (φ i).hB s.val hi (mem_iUnion.mpr ⟨k, hw⟩)
      rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ (hB_sub i hwB)]
      exact (htoF_eq x i w hwB).symm⟩
  -- Inverse map `invF : XSub κ B → XSub κ A`:
  let invF_raw : XSub κ B → A → BlankOr (ValIdx κ) := fun y s =>
    let hi := mem_iUnion.mp s.property
    ((φ hi.choose).h.symm (restrictSub (φ hi.choose).hB (hB_sub hi.choose) y)).val
      ⟨s.val, hi.choose_spec⟩
  have hinvF_eq : ∀ (y : XSub κ B) (i : ι) (s : Row κ) (hs : s ∈ (φ i).A),
      invF_raw y ⟨s, hA_sub i hs⟩ =
      ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s, hs⟩ := by
    intro y i s hs
    exact hinv_agree y _ i s _ hs
  let invF : XSub κ B → XSub κ A := fun y =>
    ⟨invF_raw y, fun s k hsk => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
      have hEq : invF_raw y s =
          ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s.val, hi⟩ :=
        hinvF_eq y i s.val hi
      rw [hEq] at hsk
      have hsat := ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).property ⟨s.val, hi⟩ k hsk
      refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
      intro w hw
      have hwA : w ∈ (φ i).A := (φ i).hA s.val hi (mem_iUnion.mpr ⟨k, hw⟩)
      rw [extendBlank_of_mem _ hwA, extendBlank_of_mem _ (hA_sub i hwA)]
      exact (hinvF_eq y i w hwA).symm⟩
  -- Continuity of `toF` and `invF`:
  have hcont_toF : Continuous toF := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro s
    obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
    have hfun : (fun x => (toF x).val s) =
        fun x => ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s.val, hi⟩ := by
      ext x; exact htoF_eq x i s.val hi
    rw [hfun]
    exact ((continuous_apply (⟨s.val, hi⟩ : (φ i).B)).comp continuous_subtypeVal).comp
      ((φ i).h.continuous.comp (continuous_restrictSub (φ i).hA (hA_sub i)))
  have hcont_invF : Continuous invF := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro s
    obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
    have hfun : (fun y => (invF y).val s) =
        fun y => ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s.val, hi⟩ := by
      ext y; exact hinvF_eq y i s.val hi
    rw [hfun]
    exact ((continuous_apply (⟨s.val, hi⟩ : (φ i).A)).comp continuous_subtypeVal).comp
      ((φ i).h.symm.continuous.comp (continuous_restrictSub (φ i).hB (hB_sub i)))
  -- Left and right inverse:
  have hleft : Function.LeftInverse invF toF := by
    intro x
    ext ⟨s, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    change invF_raw (toF x) ⟨s, hA_sub i hi⟩ = x.val ⟨s, hA_sub i hi⟩
    rw [hinvF_eq (toF x) i s hi]
    have hres : restrictSub (φ i).hB (hB_sub i) (toF x) =
        (φ i).h (restrictSub (φ i).hA (hA_sub i) x) := by
      ext ⟨w, hw⟩; exact htoF_eq x i w hw
    rw [hres, Homeomorph.symm_apply_apply]
    rfl
  have hright : Function.RightInverse invF toF := by
    intro y
    ext ⟨s, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    change toF_raw (invF y) ⟨s, hB_sub i hi⟩ = y.val ⟨s, hB_sub i hi⟩
    rw [htoF_eq (invF y) i s hi]
    have hres : restrictSub (φ i).hA (hA_sub i) (invF y) =
        (φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y) := by
      ext ⟨w, hw⟩; exact hinvF_eq y i w hw
    rw [hres, Homeomorph.apply_symm_apply]
    rfl
  exact
    { A := A
      B := B
      hA := hA
      hB := hB
      h :=
        { toFun := toF
          invFun := invF
          left_inv := hleft
          right_inv := hright
          continuous_toFun := hcont_toF
          continuous_invFun := hcont_invF }
      hpq := by
        ext ⟨s, hs⟩
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        change toF_raw (restrictFromFull hA p) ⟨s, hB_sub i hi⟩ = q.val s
        rw [htoF_eq (restrictFromFull hA p) i s hi]
        have hres : restrictSub (φ i).hA (hA_sub i) (restrictFromFull hA p) =
            restrictFromFull (φ i).hA p := by ext w; rfl
        rw [hres, (φ i).hpq]
        rfl }

theorem limitChain_A {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    (limitChain φ hchain).A = ⋃ i : ι, (φ i).A := rfl

theorem limitChain_B {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    (limitChain φ hchain).B = ⋃ i : ι, (φ i).B := rfl

theorem extends_limitChain {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) (i : ι) :
    (φ i).Extends (limitChain φ hchain) := by
  classical
  refine ⟨subset_iUnion (fun j => (φ j).A) i, subset_iUnion (fun j => (φ j).B) i, fun x => ?_⟩
  ext ⟨s, hs⟩
  -- Unfold the coordinatewise definition of `(limitChain φ hchain).h`
  let j := (mem_iUnion.mp (subset_iUnion (fun k => (φ k).B) i hs)).choose
  have hj : s ∈ (φ j).B := (mem_iUnion.mp (subset_iUnion (fun k => (φ k).B) i hs)).choose_spec
  change ((φ j).h (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x)).val ⟨s, hj⟩ =
    ((φ i).h (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x)).val ⟨s, hs⟩
  rcases hchain j i with ⟨hAji, hBji, hcji⟩ | ⟨hAij, hBij, hcij⟩
  · have h1 := hcji (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x)
    have hres : restrictSub (φ j).hA hAji
        (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x) =
        restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x := by ext u; rfl
    rw [hres] at h1
    exact (congrFun (congrArg Subtype.val h1) ⟨s, hj⟩).symm
  · have h1 := hcij (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x)
    have hres : restrictSub (φ i).hA hAij
        (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x) =
        restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x := by ext u; rfl
    rw [hres] at h1
    exact congrFun (congrArg Subtype.val h1) ⟨s, hs⟩

/-! ### 2. Including an arbitrary row via its dependency closure -/

/-- Lexicographic strict well-order on `Row κ`: first by `Row.level`, then by `WellOrderingRel`. -/
private def rowLex {κ : Cardinal.{0}} (r₁ r₂ : Row κ) : Prop :=
  r₁.level < r₂.level ∨ (r₁.level = r₂.level ∧ WellOrderingRel r₁ r₂)

private theorem wf_rowLex {κ : Cardinal.{0}} : WellFounded (@rowLex κ) := by
  have h1 : WellFounded (Prod.Lex (· < · : Level κ → Level κ → Prop)
      (WellOrderingRel : Row κ → Row κ → Prop)) :=
    WellFounded.prod_lex wellFounded_lt (inferInstance : IsWellOrder (Row κ) WellOrderingRel).wf
  refine Subrelation.wf (r := InvImage (Prod.Lex (· < ·) WellOrderingRel) (fun r => (r.level, r)))
    ?_ (InvImage.wf _ h1)
  intro a b hab
  change Prod.Lex (· < ·) WellOrderingRel (a.level, a) (b.level, b)
  rcases hab with hlt | ⟨heq, hwo⟩
  · exact Prod.Lex.left _ _ hlt
  · rw [heq]
    exact Prod.Lex.right _ hwo

private theorem rowLex_total {κ : Cardinal.{0}} (r₁ r₂ : Row κ) :
    rowLex r₁ r₂ ∨ r₁ = r₂ ∨ rowLex r₂ r₁ := by
  rcases lt_trichotomy r₁.level r₂.level with hlt | heq | hgt
  · exact Or.inl (Or.inl hlt)
  · rcases trichotomous_of WellOrderingRel r₁ r₂ with h1 | h2 | h3
    · exact Or.inl (Or.inr ⟨heq, h1⟩)
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr (Or.inr ⟨heq.symm, h3⟩))
  · exact Or.inr (Or.inr (Or.inl hgt))

/-- Include any specified row `r* : Row κ` on the left by processing its dependency closure
in `rowLex` order, adding at most `κ` rows on each side. -/
theorem extendIncludeRow {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ₀ : PartialIso κ p q) (hA₀ : #φ₀.A < lambdaCard κ) (hB₀ : #φ₀.B < lambdaCard κ)
    (r₀ : Row κ) :
    ∃ ψ : PartialIso κ p q,
      φ₀.Extends ψ ∧ r₀ ∈ ψ.A ∧
      #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ := by
  classical
  let C : Set (Row κ) := depClosure r₀
  have hC_closed : IsClosedSet C := isClosedSet_depClosure r₀
  have hC_card : #C ≤ κ := mk_depClosure_le hκ r₀
  let ltC : C → C → Prop := fun x y => rowLex x.val y.val
  have hwfC : WellFounded ltC := InvImage.wf Subtype.val wf_rowLex
  -- Build a well-ordered chain `S : C → {ψ : PartialIso κ p q // ...}` by `WellFounded.fix`,
  -- carrying the compatibility and cardinality invariants inside a Sigma/Subtype structure.
  let Good (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q) (ψ : PartialIso κ p q) : Prop :=
    φ₀.Extends ψ ∧
    (∀ d (hd : ltC d c), (prev d hd).Extends ψ) ∧
    c.val ∈ ψ.A ∧
    #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧
    #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ
  -- Helper: from a compatible prefix `prev`, build the next step `ψ`.
  have hstep : ∀ (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q),
      (∀ d (hd : ltC d c), φ₀.Extends (prev d hd) ∧
        d.val ∈ (prev d hd).A ∧
        #((prev d hd).A \ φ₀.A : Set (Row κ)) ≤ κ ∧
        #((prev d hd).B \ φ₀.B : Set (Row κ)) ≤ κ) →
      (∀ d₁ (hd₁ : ltC d₁ c) d₂ (hd₂ : ltC d₂ c),
        (prev d₁ hd₁).Extends (prev d₂ hd₂) ∨ (prev d₂ hd₂).Extends (prev d₁ hd₁)) →
      ∃ ψ : PartialIso κ p q, Good c prev ψ := by
    intro c prev hprev hch
    -- Take the limit of `{φ₀} ∪ {prev d | d < c}`!
    let idx := Option {d : C // ltC d c}
    let fam : idx → PartialIso κ p q
      | none => φ₀
      | some d => prev d.val d.property
    have hfam_chain : ∀ i j : idx, (fam i).Extends (fam j) ∨ (fam j).Extends (fam i) := by
      rintro (_ | d₁) (_ | d₂)
      · exact Or.inl (PartialIso.extends_refl φ₀)
      · exact Or.inl (hprev d₂.val d₂.property).1
      · exact Or.inr (hprev d₁.val d₁.property).1
      · exact hch d₁.val d₁.property d₂.val d₂.property
    let lim : PartialIso κ p q := limitChain fam hfam_chain
    have hφ₀_lim : φ₀.Extends lim := extends_limitChain fam hfam_chain none
    have hprev_lim : ∀ d (hd : ltC d c), (prev d hd).Extends lim := fun d hd =>
      extends_limitChain fam hfam_chain (some ⟨d, hd⟩)
    -- Size bounds on `lim.A \ φ₀.A` and `lim.B \ φ₀.B`:
    have hidx_le : #{d : C // ltC d c} ≤ κ :=
      (Cardinal.mk_subtype_le _).trans hC_card
    have hlimA_diff : #(lim.A \ φ₀.A : Set (Row κ)) ≤ κ := by
      have hsub : (lim.A \ φ₀.A : Set (Row κ)) ⊆
          ⋃ d : {d : C // ltC d c}, ((prev d.val d.property).A \ φ₀.A) := by
        intro s ⟨hs, hs0⟩
        rw [limitChain_A] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact (hs0 hi).elim
        | some d => exact mem_iUnion.mpr ⟨d, hi, hs0⟩
      calc #(lim.A \ φ₀.A : Set (Row κ))
          ≤ #(⋃ d : {d : C // ltC d c}, ((prev d.val d.property).A \ φ₀.A)) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun d : {d : C // ltC d c} =>
              #((prev d.val d.property).A \ φ₀.A : Set (Row κ))) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _d : {d : C // ltC d c} => κ) :=
            Cardinal.sum_le_sum _ _ fun d => (hprev d.val d.property).2.2.1
        _ = #{d : C // ltC d c} * κ := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ κ * κ := by gcongr
        _ = κ := Cardinal.mul_eq_self hκ
    have hlimB_diff : #(lim.B \ φ₀.B : Set (Row κ)) ≤ κ := by
      have hsub : (lim.B \ φ₀.B : Set (Row κ)) ⊆
          ⋃ d : {d : C // ltC d c}, ((prev d.val d.property).B \ φ₀.B) := by
        intro s ⟨hs, hs0⟩
        rw [limitChain_B] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact (hs0 hi).elim
        | some d => exact mem_iUnion.mpr ⟨d, hi, hs0⟩
      calc #(lim.B \ φ₀.B : Set (Row κ))
          ≤ #(⋃ d : {d : C // ltC d c}, ((prev d.val d.property).B \ φ₀.B)) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun d : {d : C // ltC d c} =>
              #((prev d.val d.property).B \ φ₀.B : Set (Row κ))) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _d : {d : C // ltC d c} => κ) :=
            Cardinal.sum_le_sum _ _ fun d => (hprev d.val d.property).2.2.2
        _ = #{d : C // ltC d c} * κ := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ κ * κ := by gcongr
        _ = κ := Cardinal.mul_eq_self hκ
    by_cases hc_in : c.val ∈ lim.A
    · exact ⟨lim, hφ₀_lim, hprev_lim, hc_in, hlimA_diff, hlimB_diff⟩
    · -- All dependencies of `c.val` are in `C` with strictly lower level, hence in `lim.A`!
      have hcDeps : c.val.deps ⊆ lim.A := by
        intro s hs
        have hsC : s ∈ C := hC_closed c.val c.property hs
        obtain ⟨i, hsi⟩ := mem_iUnion.mp hs
        have hlt : s.level < c.val.level := Row.level_lt_of_mem_support c.val i hsi
        have hltC : ltC ⟨s, hsC⟩ c := Or.inl hlt
        have hs_in : s ∈ (prev ⟨s, hsC⟩ hltC).A := (hprev ⟨s, hsC⟩ hltC).2.1
        obtain ⟨hsub, _, _⟩ := hprev_lim ⟨s, hsC⟩ hltC
        exact hsub hs_in
      have hlimA_lt : #lim.A < lambdaCard κ := by
        have hcov : lim.A ⊆ φ₀.A ∪ (lim.A \ φ₀.A) := fun s hs => by
          by_cases h0 : s ∈ φ₀.A
          · exact Or.inl h0
          · exact Or.inr ⟨hs, h0⟩
        exact ((Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le _ _)).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA₀
            (hlimA_diff.trans_lt (kappa_lt_lambdaCard κ)))
      have hlimB_lt : #lim.B < lambdaCard κ := by
        have hcov : lim.B ⊆ φ₀.B ∪ (lim.B \ φ₀.B) := fun s hs => by
          by_cases h0 : s ∈ φ₀.B
          · exact Or.inl h0
          · exact Or.inr ⟨hs, h0⟩
        exact ((Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le _ _)).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hB₀
            (hlimB_diff.trans_lt (kappa_lt_lambdaCard κ)))
      obtain ⟨ψ, hlim_ψ, hc_ψ, hψA_diff, hψB_diff⟩ :=
        extendStep hκ lim hlimA_lt hlimB_lt hc_in hcDeps
      refine ⟨ψ, PartialIso.extends_trans hφ₀_lim hlim_ψ,
        fun d hd => PartialIso.extends_trans (hprev_lim d hd) hlim_ψ, hc_ψ, ?_, ?_⟩
      · have hsub : (ψ.A \ φ₀.A : Set (Row κ)) ⊆ (lim.A \ φ₀.A) ∪ (ψ.A \ lim.A) := by
          intro s ⟨hs, hs0⟩
          by_cases hsl : s ∈ lim.A
          · exact Or.inl ⟨hsl, hs0⟩
          · exact Or.inr ⟨hs, hsl⟩
        calc #(ψ.A \ φ₀.A : Set (Row κ))
            ≤ #((lim.A \ φ₀.A) ∪ (ψ.A \ lim.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(lim.A \ φ₀.A : Set (Row κ)) + #(ψ.A \ lim.A : Set (Row κ)) :=
              Cardinal.mk_union_le _ _
          _ ≤ κ + κ := add_le_add hlimA_diff hψA_diff
          _ = κ := Cardinal.add_eq_self hκ
      · have hsub : (ψ.B \ φ₀.B : Set (Row κ)) ⊆ (lim.B \ φ₀.B) ∪ (ψ.B \ lim.B) := by
          intro s ⟨hs, hs0⟩
          by_cases hsl : s ∈ lim.B
          · exact Or.inl ⟨hsl, hs0⟩
          · exact Or.inr ⟨hs, hsl⟩
        calc #(ψ.B \ φ₀.B : Set (Row κ))
            ≤ #((lim.B \ φ₀.B) ∪ (ψ.B \ lim.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(lim.B \ φ₀.B : Set (Row κ)) + #(ψ.B \ lim.B : Set (Row κ)) :=
              Cardinal.mk_union_le _ _
          _ ≤ κ + κ := add_le_add hlimB_diff hψB_diff
          _ = κ := Cardinal.add_eq_self hκ
  -- Run `WellFounded.fix` on `C`!
  let nextVal (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q) : PartialIso κ p q :=
    if h : ∃ ψ, Good c prev ψ then h.choose else φ₀
  let chain : C → PartialIso κ p q := WellFounded.fix hwfC nextVal
  have hchain_good : ∀ c : C, Good c (fun d _ => chain d) (chain c) := by
    intro c
    refine WellFounded.induction (C := fun c => Good c (fun d _ => chain d) (chain c))
      hwfC c fun c ih => ?_
    have hfix : chain c = nextVal c (fun d _ => chain d) :=
      WellFounded.fix_eq hwfC nextVal c
    have hex : ∃ ψ, Good c (fun d _ => chain d) ψ := by
      refine hstep c (fun d _ => chain d)
        (fun d hd => ⟨(ih d hd).1, (ih d hd).2.2.1, (ih d hd).2.2.2.1, (ih d hd).2.2.2.2⟩) ?_
      intro d₁ hd₁ d₂ hd₂
      rcases rowLex_total d₁.val d₂.val with h12 | heq | h21
      · exact Or.inl ((ih d₂ hd₂).2.1 d₁ h12)
      · have : d₁ = d₂ := Subtype.ext heq
        subst this
        exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inr ((ih d₁ hd₁).2.1 d₂ h21)
    rw [hfix]
    simp only [nextVal, hex, ↓reduceDIte]
    exact hex.choose_spec
  -- Now take the limit of `{chain c | c : C}` (we only need `chain ⟨r₀, mem_depClosure_self r₀⟩`!)
  let c₀ : C := ⟨r₀, mem_depClosure_self r₀⟩
  have hg₀ := hchain_good c₀
  exact ⟨chain c₀, hg₀.1, hg₀.2.2.1, hg₀.2.2.2.1, hg₀.2.2.2.2⟩

/-- Include any specified row `r₀ : Row κ` on the right, adding at most `κ` rows on each side. -/
theorem extendIncludeRowRight {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ₀ : PartialIso κ p q) (hA₀ : #φ₀.A < lambdaCard κ) (hB₀ : #φ₀.B < lambdaCard κ)
    (r₀ : Row κ) :
    ∃ ψ : PartialIso κ p q,
      φ₀.Extends ψ ∧ r₀ ∈ ψ.B ∧
      #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ := by
  obtain ⟨ψ, hext, hr₀, hBdiff, hAdiff⟩ :=
    extendIncludeRow hκ φ₀.symm hB₀ hA₀ r₀
  exact ⟨ψ.symm, PartialIso.extends_symm hext, hr₀, hAdiff, hBdiff⟩

/-! ### 3. Main back-and-forth homogeneity theorem -/

set_option linter.longDeclaration false in
/-- For every infinite cardinal `κ`, `RowSpace κ` is homogeneous. -/
theorem homogeneousSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    HomogeneousSpace (RowSpace κ) := by
  classical
  refine ⟨fun p q => ?_⟩
  -- Well-order `Row κ` with order type `(lambdaCard κ).ord`.
  let I : Type 0 := (lambdaCard κ).ord.ToType
  have hI_mk : #I = lambdaCard κ := by
    rw [← Ordinal.card_type (· < · : I → I → Prop), Ordinal.type_toType, Cardinal.card_ord]
  obtain ⟨enum⟩ := Cardinal.eq.mp (hI_mk.trans (mk_row κ hκ).symm)
  have hIio_lt : ∀ ξ : I, #{η : I // η < ξ} < lambdaCard κ := by
    intro ξ
    have h1 : Ordinal.typein (· < · : I → I → Prop) ξ < (lambdaCard κ).ord := by
      simpa [I, Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : I → I → Prop) ξ
    have h2 : (Ordinal.typein (· < · : I → I → Prop) ξ).card < lambdaCard κ :=
      Cardinal.lt_ord.mp h1
    have h3 : (Ordinal.typein (· < · : I → I → Prop) ξ).card = #{η : I // η < ξ} := by
      rw [← Ordinal.card_type (· < · : {η : I // η < ξ} → _ → _)]
      congr 1
    exact h3 ▸ h2
  have hIic_le : ∀ ξ : I, #{η : I // η ≤ ξ} ≤ max κ #{η : I // η < ξ} := by
    intro ξ
    have hsub : {η : I | η ≤ ξ} ⊆ insert ξ {η : I | η < ξ} := fun η (hη : η ≤ ξ) => by
      rcases lt_or_eq_of_le hη with hlt | rfl
      · exact Or.inr hlt
      · exact Or.inl rfl
    calc #{η : I // η ≤ ξ}
        ≤ #(insert ξ {η : I | η < ξ} : Set I) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{η : I // η < ξ} + 1 := Cardinal.mk_insert_le
      _ ≤ max κ #{η : I // η < ξ} + 1 := add_le_add_left (le_max_right _ _) 1
      _ = max κ #{η : I // η < ξ} := Cardinal.add_one_eq (hκ.trans (le_max_left _ _))
  -- Invariant at stage `ξ : I`:
  let Good (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q) (ψ : PartialIso κ p q) : Prop :=
    (∀ η (hη : η < ξ), (prev η hη).Extends ψ) ∧
    enum ξ ∈ ψ.A ∧
    enum ξ ∈ ψ.B ∧
    #ψ.A ≤ max κ #{η : I // η ≤ ξ} ∧
    #ψ.B ≤ max κ #{η : I // η ≤ ξ}
  have hstep : ∀ (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q),
      (∀ η (hη : η < ξ),
        #(prev η hη).A ≤ max κ #{ζ : I // ζ ≤ η} ∧
        #(prev η hη).B ≤ max κ #{ζ : I // ζ ≤ η}) →
      (∀ η₁ (h₁ : η₁ < ξ) η₂ (h₂ : η₂ < ξ),
        (prev η₁ h₁).Extends (prev η₂ h₂) ∨ (prev η₂ h₂).Extends (prev η₁ h₁)) →
      ∃ ψ : PartialIso κ p q, Good ξ prev ψ := by
    intro ξ prev hprev hch
    let idx := Option {η : I // η < ξ}
    let fam : idx → PartialIso κ p q
      | none => PartialIso.empty κ p q
      | some η => prev η.val η.property
    have hfam_ch : ∀ i j : idx, (fam i).Extends (fam j) ∨ (fam j).Extends (fam i) := by
      rintro (_ | η₁) (_ | η₂)
      · exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inl (PartialIso.empty_extends _)
      · exact Or.inr (PartialIso.empty_extends _)
      · exact hch η₁.val η₁.property η₂.val η₂.property
    let lim : PartialIso κ p q := limitChain fam hfam_ch
    let M : Cardinal.{0} := max κ #{η : I // η < ξ}
    have hM_inf : ℵ₀ ≤ M := hκ.trans (le_max_left _ _)
    have hM_lt : M < lambdaCard κ := max_lt (kappa_lt_lambdaCard κ) (hIio_lt ξ)
    have hη_le_M : ∀ η : {η : I // η < ξ}, max κ #{ζ : I // ζ ≤ η.val} ≤ M := by
      intro η
      refine max_le (le_max_left _ _) ?_
      refine le_trans ?_ (le_max_right _ _)
      exact Cardinal.mk_le_of_injective
        (f := fun ζ : {ζ : I // ζ ≤ η.val} => ⟨ζ.val, lt_of_le_of_lt ζ.property η.property⟩)
        (fun a b hab => Subtype.ext (Subtype.mk.inj hab))
    have hlimA_le : #lim.A ≤ M := by
      have hsub : lim.A ⊆ ⋃ η : {η : I // η < ξ}, (prev η.val η.property).A := by
        intro s hs
        rw [limitChain_A] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact hi.elim
        | some η => exact mem_iUnion.mpr ⟨η, hi⟩
      calc #lim.A
          ≤ #(⋃ η : {η : I // η < ξ}, (prev η.val η.property).A) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun η : {η : I // η < ξ} => #(prev η.val η.property).A) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _η : {η : I // η < ξ} => M) :=
            Cardinal.sum_le_sum _ _ fun η => (hprev η.val η.property).1.trans (hη_le_M η)
        _ = #{η : I // η < ξ} * M := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ M * M := by gcongr; exact le_max_right _ _
        _ = M := Cardinal.mul_eq_self hM_inf
    have hlimB_le : #lim.B ≤ M := by
      have hsub : lim.B ⊆ ⋃ η : {η : I // η < ξ}, (prev η.val η.property).B := by
        intro s hs
        rw [limitChain_B] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact hi.elim
        | some η => exact mem_iUnion.mpr ⟨η, hi⟩
      calc #lim.B
          ≤ #(⋃ η : {η : I // η < ξ}, (prev η.val η.property).B) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun η : {η : I // η < ξ} => #(prev η.val η.property).B) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _η : {η : I // η < ξ} => M) :=
            Cardinal.sum_le_sum _ _ fun η => (hprev η.val η.property).2.trans (hη_le_M η)
        _ = #{η : I // η < ξ} * M := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ M * M := by gcongr; exact le_max_right _ _
        _ = M := Cardinal.mul_eq_self hM_inf
    -- Step 1: include `enum ξ` on the left.
    obtain ⟨ψ₁, hlim_ψ₁, hξA, hψ₁A_diff, hψ₁B_diff⟩ :=
      extendIncludeRow hκ lim (hlimA_le.trans_lt hM_lt) (hlimB_le.trans_lt hM_lt) (enum ξ)
    have hψ₁A_le : #ψ₁.A ≤ M := by
      have hcov : ψ₁.A ⊆ lim.A ∪ (ψ₁.A \ lim.A) := fun s hs =>
        if h : s ∈ lim.A then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₁.A
          ≤ #(lim.A ∪ (ψ₁.A \ lim.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #lim.A + #(ψ₁.A \ lim.A : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hlimA_le (hψ₁A_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
    have hψ₁B_le : #ψ₁.B ≤ M := by
      have hcov : ψ₁.B ⊆ lim.B ∪ (ψ₁.B \ lim.B) := fun s hs =>
        if h : s ∈ lim.B then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₁.B
          ≤ #(lim.B ∪ (ψ₁.B \ lim.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #lim.B + #(ψ₁.B \ lim.B : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hlimB_le (hψ₁B_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
    -- Step 2: include `enum ξ` on the right.
    obtain ⟨ψ₂, hψ₁_ψ₂, hξB, hψ₂A_diff, hψ₂B_diff⟩ :=
      extendIncludeRowRight hκ ψ₁ (hψ₁A_le.trans_lt hM_lt) (hψ₁B_le.trans_lt hM_lt) (enum ξ)
    have hM_le_Iic : M ≤ max κ #{η : I // η ≤ ξ} := by
      refine max_le (le_max_left _ _) (le_trans ?_ (le_max_right _ _))
      exact Cardinal.mk_le_of_injective
        (f := fun η : {η : I // η < ξ} => ⟨η.val, le_of_lt η.property⟩)
        (fun a b hab => Subtype.ext (Subtype.mk.inj hab))
    have hψ₂A_le : #ψ₂.A ≤ max κ #{η : I // η ≤ ξ} := by
      have hcov : ψ₂.A ⊆ ψ₁.A ∪ (ψ₂.A \ ψ₁.A) := fun s hs =>
        if h : s ∈ ψ₁.A then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₂.A
          ≤ #(ψ₁.A ∪ (ψ₂.A \ ψ₁.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #ψ₁.A + #(ψ₂.A \ ψ₁.A : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hψ₁A_le (hψ₂A_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
        _ ≤ max κ #{η : I // η ≤ ξ} := hM_le_Iic
    have hψ₂B_le : #ψ₂.B ≤ max κ #{η : I // η ≤ ξ} := by
      have hcov : ψ₂.B ⊆ ψ₁.B ∪ (ψ₂.B \ ψ₁.B) := fun s hs =>
        if h : s ∈ ψ₁.B then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₂.B
          ≤ #(ψ₁.B ∪ (ψ₂.B \ ψ₁.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #ψ₁.B + #(ψ₂.B \ ψ₁.B : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hψ₁B_le (hψ₂B_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
        _ ≤ max κ #{η : I // η ≤ ξ} := hM_le_Iic
    refine ⟨ψ₂, ?_, ?_, hξB, hψ₂A_le, hψ₂B_le⟩
    · intro η hη
      exact PartialIso.extends_trans
        (PartialIso.extends_trans (extends_limitChain fam hfam_ch (some ⟨η, hη⟩)) hlim_ψ₁)
        hψ₁_ψ₂
    · obtain ⟨hsub, _, _⟩ := hψ₁_ψ₂
      exact hsub hξA
  -- Run transfinite recursion of length `λ = 2^κ`!
  let nextVal (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q) : PartialIso κ p q :=
    if h : ∃ ψ, Good ξ prev ψ then h.choose else PartialIso.empty κ p q
  let chain : I → PartialIso κ p q := WellFounded.fix wellFounded_lt nextVal
  have hchain_good : ∀ ξ : I, Good ξ (fun η _ => chain η) (chain ξ) := by
    intro ξ
    refine WellFounded.induction (C := fun ξ => Good ξ (fun η _ => chain η) (chain ξ))
      wellFounded_lt ξ fun ξ ih => ?_
    have hfix : chain ξ = nextVal ξ (fun η _ => chain η) :=
      WellFounded.fix_eq wellFounded_lt nextVal ξ
    have hex : ∃ ψ, Good ξ (fun η _ => chain η) ψ := by
      refine hstep ξ (fun η _ => chain η)
        (fun η hη => ⟨(ih η hη).2.2.2.1, (ih η hη).2.2.2.2⟩) ?_
      intro η₁ h₁ η₂ h₂
      rcases lt_trichotomy η₁ η₂ with h12 | rfl | h21
      · exact Or.inl ((ih η₂ h₂).1 η₁ h12)
      · exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inr ((ih η₁ h₁).1 η₂ h21)
    rw [hfix]
    simp only [nextVal, hex, ↓reduceDIte]
    exact hex.choose_spec
  have hchain_ch : ∀ ξ₁ ξ₂ : I, (chain ξ₁).Extends (chain ξ₂) ∨ (chain ξ₂).Extends (chain ξ₁) := by
    intro ξ₁ ξ₂
    rcases lt_trichotomy ξ₁ ξ₂ with h12 | rfl | h21
    · exact Or.inl ((hchain_good ξ₂).1 ξ₁ h12)
    · exact Or.inl (PartialIso.extends_refl _)
    · exact Or.inr ((hchain_good ξ₁).1 ξ₂ h21)
  let final : PartialIso κ p q := limitChain chain hchain_ch
  have hfinalA : final.A = Set.univ := by
    ext r
    simp only [mem_univ, iff_true]
    rw [limitChain_A]
    exact mem_iUnion.mpr ⟨enum.symm r, by simpa using (hchain_good (enum.symm r)).2.1⟩
  have hfinalB : final.B = Set.univ := by
    ext r
    simp only [mem_univ, iff_true]
    rw [limitChain_B]
    exact mem_iUnion.mpr ⟨enum.symm r, by simpa using (hchain_good (enum.symm r)).2.2.1⟩
  let eA : XSub κ Set.univ ≃ₜ XSub κ final.A :=
    { toFun := restrictSub final.hA (by rw [hfinalA])
      invFun := restrictSub isClosedSet_univ (by rw [hfinalA])
      left_inv := fun x => by ext r; rfl
      right_inv := fun x => by ext r; rfl
      continuous_toFun := continuous_restrictSub final.hA (by rw [hfinalA])
      continuous_invFun := continuous_restrictSub isClosedSet_univ (by rw [hfinalA]) }
  let eB : XSub κ final.B ≃ₜ XSub κ Set.univ :=
    { toFun := restrictSub isClosedSet_univ (by rw [hfinalB])
      invFun := restrictSub final.hB (by rw [hfinalB])
      left_inv := fun x => by ext r; rfl
      right_inv := fun x => by ext r; rfl
      continuous_toFun := continuous_restrictSub isClosedSet_univ (by rw [hfinalB])
      continuous_invFun := continuous_restrictSub final.hB (by rw [hfinalB]) }
  let H : RowSpace κ ≃ₜ RowSpace κ :=
    (((xSubUnivHomeomorph κ).symm.trans eA).trans final.h).trans (eB.trans (xSubUnivHomeomorph κ))
  refine ⟨H, ?_⟩
  have h1 : eA ((xSubUnivHomeomorph κ).symm p) = restrictFromFull final.hA p := by ext r; rfl
  have h2 : eB (restrictFromFull final.hB q) = (xSubUnivHomeomorph κ).symm q := by ext r; rfl
  simp only [H, Homeomorph.trans_apply, h1, final.hpq, h2, Homeomorph.apply_symm_apply]

end TopologyByExample.HomogeneousCellularity

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.DeltaSystem
section _Consolidated_002

/-!
# General finite Δ-system lemma

For any regular uncountable cardinal `θ` and any family `(F i)_{i ∈ I}` of finite sets
indexed by a set `I` of cardinality at least `θ`, there exists a subset `J ⊆ I` of
cardinality at least `θ` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct
`i, j ∈ J`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.HomogeneousCellularity

universe u

/-- Pigeonhole principle for a regular cardinal `θ`: if `f : ι → α` with `#α < θ` and `θ ≤ #ι`,
then some fiber has cardinality at least `θ`. -/
theorem exists_fiber_card_ge_of_isRegular {ι α : Type u} {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hα : #α < θ) (hι : θ ≤ #ι) (f : ι → α) :
    ∃ a : α, θ ≤ #{i : ι // f i = a} := by
  by_contra h
  push Not at h
  have hlt : Cardinal.sum (fun a : α => #{i : ι // f i = a}) < θ :=
    Cardinal.sum_lt_of_isRegular hθ hα h
  have hsum : Cardinal.sum (fun a : α => #{i : ι // f i = a}) = #ι := by
    rw [← Cardinal.mk_sigma]
    exact Cardinal.mk_congr (Equiv.sigmaFiberEquiv f)
  exact not_le_of_gt (hsum ▸ hlt) hι

/-- Finite Δ-system lemma for any regular uncountable cardinal `θ` (uniform cardinality bound). -/
private theorem exists_delta_system_le {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) :
    ∀ n : ℕ, ∀ (I : Set ι) (F : ι → Finset R),
      θ ≤ #I → (∀ i ∈ I, (F i).card ≤ n) →
      ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ
  | 0, I, F, hI, hcard => by
    refine ⟨I, Subset.rfl, hI, ∅, fun i hi j _ _ => ?_⟩
    have hi0 : F i = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hcard i hi))
    simp only [hi0, Finset.empty_subset, inf_of_le_left]
  | n + 1, I, F, hI, hcard => by
    -- Take a maximal subset `M ⊆ I` whose images under `F` are pairwise disjoint.
    let P : Set (Set ι) :=
      {M | M ⊆ I ∧ ∀ i ∈ M, ∀ j ∈ M, i ≠ j → Disjoint (F i) (F j)}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hc hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · exact sUnion_subset fun s hs => (hc hs).1
      · intro i hi j hj hij
        obtain ⟨s₁, hs₁, his₁⟩ := mem_sUnion.mp hi
        obtain ⟨s₂, hs₂, hjs₂⟩ := mem_sUnion.mp hj
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hc hs₂).2 i (h12 his₁) j hjs₂ hij
        · exact (hc hs₁).2 i his₁ j (h21 hjs₂) hij
    obtain ⟨M, hMP, hMmax⟩ := zorn_subset P hchain
    by_cases hM : θ ≤ #M
    · refine ⟨M, hMP.1, hM, ∅, fun i hi j hj hij => ?_⟩
      exact Finset.disjoint_iff_inter_eq_empty.mp (hMP.2 i hi j hj hij)
    · push Not at hM
      -- `U = ⋃ i ∈ M, F i` has cardinality `< θ`.
      let U : Set R := ⋃ i : M, (F i.val : Set R)
      have hU_lt : #U < θ := by
        have hle : #U ≤ Cardinal.sum (fun i : M => #(F i.val : Set R)) :=
          Cardinal.mk_iUnion_le_sum_mk
        have hfin : ∀ i : M, #(F i.val : Set R) ≤ (n + 1 : Cardinal.{u}) := by
          intro i
          have hmk : #(F i.val : Set R) = ((F i.val).card : Cardinal.{u}) := by simp only [
              SetLike.coe_sort_coe, mk_fintype, Fintype.card_coe]
          rw [hmk]
          exact_mod_cast hcard i.val (hMP.1 i.property)
        have hsum_le : Cardinal.sum (fun i : M => #(F i.val : Set R)) ≤
            #M * (n + 1 : Cardinal.{u}) := by
          calc Cardinal.sum (fun i : M => #(F i.val : Set R))
              ≤ Cardinal.sum (fun _i : M => (n + 1 : Cardinal.{u})) :=
                Cardinal.sum_le_sum _ _ hfin
            _ = #M * (n + 1 : Cardinal.{u}) := by simp only [sum_const, lift_eq_id, id_eq]
        refine lt_of_le_of_lt (hle.trans hsum_le) ?_
        exact Cardinal.mul_lt_of_lt hθ.aleph0_le hM (by exact_mod_cast hθ.nat_lt (n + 1))
      -- Split off empty `F i` if there are `θ` of them.
      let I₀ : Set ι := {i ∈ I | F i = ∅}
      by_cases hI₀ : θ ≤ #I₀
      · refine ⟨I₀, fun _ h => h.1, hI₀, ∅, fun i hi j _ _ => ?_⟩
        simp only [hi.2, Finset.empty_subset, inf_of_le_left]
      · push Not at hI₀
        let I₁ : Set ι := {i ∈ I | (F i).Nonempty}
        have hI₁ : θ ≤ #I₁ := by
          by_contra hlt
          push Not at hlt
          have hcov : I ⊆ I₀ ∪ I₁ := fun i hi => by
            by_cases hne : (F i).Nonempty
            · exact Or.inr ⟨hi, hne⟩
            · exact Or.inl ⟨hi, Finset.not_nonempty_iff_eq_empty.mp hne⟩
          have hle : #I ≤ #I₀ + #I₁ :=
            (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le I₀ I₁)
          exact not_le_of_gt (Cardinal.add_lt_of_lt hθ.aleph0_le hI₀ hlt) (hI.trans hle)
        -- Every `i ∈ I₁` intersects `U` by maximality of `M`.
        have hinter : ∀ i : I₁, ∃ u : U, u.val ∈ F i.val := by
          intro ⟨i, hiI, hiNe⟩
          by_contra hno
          push Not at hno
          have hdisj : ∀ j ∈ M, Disjoint (F i) (F j) := by
            intro j hjM
            rw [Finset.disjoint_left]
            intro r hri hrj
            have hrU : r ∈ U := mem_iUnion.mpr ⟨⟨j, hjM⟩, hrj⟩
            exact hno ⟨r, hrU⟩ hri
          have hiM : i ∈ M := by
            have hP' : insert i M ∈ P := by
              refine ⟨insert_subset hiI hMP.1, fun a ha b hb hab => ?_⟩
              rcases mem_insert_iff.mp ha with rfl | haM <;>
              rcases mem_insert_iff.mp hb with rfl | hbM
              · exact (hab rfl).elim
              · exact hdisj b hbM
              · exact (hdisj a haM).symm
              · exact hMP.2 a haM b hbM hab
            exact hMmax hP' (subset_insert i M) (mem_insert i M)
          obtain ⟨r, hri⟩ := hiNe
          exact hno ⟨r, mem_iUnion.mpr ⟨⟨i, hiM⟩, hri⟩⟩ hri
        choose pick hpick using hinter
        obtain ⟨⟨u, _⟩, hu⟩ := exists_fiber_card_ge_of_isRegular hθ hU_lt hI₁ pick
        let I₂ : Set ι := {i ∈ I₁ | u ∈ F i}
        have hI₂ : θ ≤ #I₂ := by
          refine hu.trans (Cardinal.mk_le_of_injective
            (f := fun x : {i : I₁ // pick i = ⟨u, _⟩} => ⟨x.val.val, x.val.property, ?_⟩) ?_)
          · have hx := hpick x.val
            rwa [x.property] at hx
          · intro a b hab
            dsimp only at hab
            exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
        let G : ι → Finset R := fun i => (F i).erase u
        have hGcard : ∀ i ∈ I₂, (G i).card ≤ n := by
          intro i hi
          have hle := hcard i hi.1.1
          have hpos : (F i).card = (G i).card + 1 := (Finset.card_erase_add_one hi.2).symm
          omega
        obtain ⟨J, hJI₂, hJθ, Δ, hΔ⟩ :=
          exists_delta_system_le hθ hθ_unc n I₂ G hI₂ hGcard
        refine ⟨J, hJI₂.trans fun _ h => h.1.1, hJθ, insert u Δ, fun i hi j hj hij => ?_⟩
        have hui : u ∈ F i := (hJI₂ hi).2
        have huj : u ∈ F j := (hJI₂ hj).2
        ext r
        simp only [Finset.mem_inter, Finset.mem_insert]
        by_cases hru : r = u
        · subst hru; simp only [hui, huj, and_self, true_or]
        · have hmem := Finset.ext_iff.mp (hΔ i hi j hj hij) r
          simp only [G, Finset.mem_inter, Finset.mem_erase, hru, ne_eq, not_false_eq_true,
            true_and] at hmem
          simp only [hmem, hru, false_or]

/-- The finite Δ-system lemma for any regular uncountable cardinal `θ`:
given a family `(F i)_{i ∈ I}` of finite sets with `θ ≤ #I`, there is `J ⊆ I`
with `θ ≤ #J` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct `i, j ∈ J`. -/
theorem exists_delta_system {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) (I : Set ι) (F : ι → Finset R) (hI : θ ≤ #I) :
    ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ := by
  have hnat : #(ULift.{u} ℕ) < θ := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact hθ_unc
  obtain ⟨⟨n⟩, hn⟩ :=
    exists_fiber_card_ge_of_isRegular hθ hnat hI (fun i : I => ULift.up (F i.val).card)
  let Iₙ : Set ι := {i ∈ I | (F i).card = n}
  have hIₙ : θ ≤ #Iₙ := by
    refine hn.trans (Cardinal.mk_le_of_injective
      (f := fun x : {i : I // ULift.up (F i.val).card = ULift.up n} =>
        ⟨x.val.val, x.val.property, ?_⟩) ?_)
    · exact congrArg ULift.down x.property
    · intro a b hab
      dsimp only at hab
      exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
  obtain ⟨J, hJsub, hJθ, Δ, hΔ⟩ :=
    exists_delta_system_le hθ hθ_unc n Iₙ F hIₙ (fun i hi => le_of_eq hi.2)
  exact ⟨J, hJsub.trans fun _ h => h.1, hJθ, Δ, hΔ⟩

end TopologyByExample.HomogeneousCellularity

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.Properties
section _Consolidated_003

/-!
# Topological properties and cardinal invariants of `RowSpace κ`

For every infinite cardinal `κ`, we prove that `RowSpace κ` is:
* compact, Hausdorff, zero-dimensional (`ZeroDimensionalSpace`), and totally separated;
* homogeneous (`HomogeneousSpace`) and strongly 2-homogeneous (`StronglyTwoHomogeneousSpace`);
* of cellularity `κ` (`cellularity_le_kappa`, `exists_pairwiseDisjoint_open_kappa`) and weight
  `2^κ` (`exists_clopen_basis_rowSpace`, `weight_basis_ge_lambda`);
* infinite, disconnected, and with a non-torsion homeomorphism group (via copy-index shifts);
* for `ℵ₀ < κ`, failing the countable chain condition (and hence admitting no compatible
  topological group structure by `compact_t2_admitsGroup_implies_ccc`).

We also package `HomogeneousCellularityAlephOne := RowSpace (Order.succ ℵ₀)` for the main space
library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 1. Clopen basis, zero-dimensionality, and strong 2-homogeneity -/

/-- `RowSpace κ` has a clopen basis of cardinality at most `2^κ`. -/
theorem exists_clopen_basis_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ ℬ : Set (Set (RowSpace κ)),
      IsTopologicalBasis ℬ ∧ (∀ U ∈ ℬ, IsClopen U) ∧ #ℬ ≤ lambdaCard κ := by
  classical
  let f : Finset (Row κ × ValIdx κ × Bool) → Set (RowSpace κ) :=
    fun c => {x : RowSpace κ | ({c} : Formula (Row κ) (ValIdx κ)).eval x.val}
  refine ⟨range f, ?_, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨c, rfl⟩
      exact ((Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage
        continuous_subtypeVal).isOpen
    · intro x U hx hU
      obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
      have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
      obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
      refine ⟨f c, ⟨c, rfl⟩, hcx, fun y hy => ?_⟩
      have hyW : y.val ∈ W := hcW hy
      rwa [← mem_preimage, hW_eq] at hyW
  · rintro _ ⟨c, rfl⟩
    exact (Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage continuous_subtypeVal
  · have hlam : ℵ₀ ≤ lambdaCard κ := aleph0_le_lambdaCard κ hκ
    have hlit : #(Row κ × ValIdx κ × Bool) ≤ lambdaCard κ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_row κ hκ, mk_valIdx, Cardinal.mk_bool]
      have h1 : κ * 2 ≤ lambdaCard κ := by
        calc κ * 2 ≤ lambdaCard κ * lambdaCard κ := by
              gcongr
              · exact le_of_lt (kappa_lt_lambdaCard κ)
              · exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hlam
          _ = lambdaCard κ := Cardinal.mul_eq_self hlam
      calc lambdaCard κ * (κ * 2) ≤ lambdaCard κ * lambdaCard κ := by gcongr
        _ = lambdaCard κ := Cardinal.mul_eq_self hlam
    have hinf : Infinite (Row κ × ValIdx κ × Bool) := by
      rw [Cardinal.infinite_iff]
      have hne_v : Nonempty (ValIdx κ) := by
        rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
        exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
      obtain ⟨i₀⟩ := hne_v
      have hle : lambdaCard κ ≤ #(Row κ × ValIdx κ × Bool) := by
        rw [← mk_row κ hκ]
        exact Cardinal.mk_le_of_injective (f := fun r => (r, i₀, true))
          (fun _ _ h => (Prod.mk.inj h).1)
      exact hlam.trans hle
    calc #(range f)
        ≤ #(Finset (Row κ × ValIdx κ × Bool)) := Cardinal.mk_range_le
      _ = #(Row κ × ValIdx κ × Bool) := Cardinal.mk_finset_of_infinite _
      _ ≤ lambdaCard κ := hlit

/-- `RowSpace κ` is zero-dimensional. -/
theorem zeroDimensionalSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ZeroDimensionalSpace (RowSpace κ) := by
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  exact ZeroDimensionalSpace.of_isTopologicalBasis hℬ_clopen hℬ_basis

/-- `RowSpace κ` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    StronglyTwoHomogeneousSpace (RowSpace κ) := by
  have : ZeroDimensionalSpace (RowSpace κ) := zeroDimensionalSpace_rowSpace hκ
  have : HomogeneousSpace (RowSpace κ) := homogeneousSpace_rowSpace hκ
  exact stronglyTwoHomogeneous_of_totallySeparated

/-! ### 2. Weight lower bound, disconnectedness, and infiniteness -/

/-- A single-row point with `x r = BlankOr.val i` and `blank` elsewhere, for a row `r`
whose formula for every `i` is `Formula.top`. -/
noncomputable def singleTopPoint {κ : Cardinal.{0}} (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) (i : ValIdx κ) : RowSpace κ := by
  classical
  let r₀ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c
  refine ⟨fun s => if s = r₀ then BlankOr.val i else BlankOr.blank, fun s j hsj => ?_⟩
  by_cases hsr : s = r₀
  · subst hsr
    simp only [↓reduceIte] at hsj
    rw [Row.formula_mkOfLevel_eval]
    exact Formula.eval_top _
  · simp only [hsr, ↓reduceIte] at hsj
    exact (BlankOr.blank_ne_val j hsj).elim

/-- Every topological basis of `RowSpace κ` has cardinality at least `2^κ`. -/
theorem weight_basis_ge_lambda {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {ℬ : Set (Set (RowSpace κ))} (hℬ : IsTopologicalBasis ℬ) :
    lambdaCard κ ≤ #ℬ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp only [Formula.support_top, Finset.notMem_empty] at hs
  let r : CopyIdx κ → Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi
  have hr_inj : Function.Injective r := Row.mkOfLevel_injective_copy α₀ _ hpsi
  let U : CopyIdx κ → Set (RowSpace κ) := fun c => {x : RowSpace κ | x.val (r c) = BlankOr.val i₀}
  have hU_clopen : ∀ c, IsClopen (U c) := fun c =>
    (BlankOr.isClopen_singleton_val i₀).preimage
      ((continuous_apply (r c)).comp continuous_subtypeVal)
  have hU_inj : Function.Injective U := by
    intro c₁ c₂ hEq
    by_contra hne
    let x := singleTopPoint α₀ hpsi c₁ i₀
    have hx₁ : x ∈ U c₁ := by simp only [singleTopPoint, mem_ofPred_eq, ↓reduceIte, U, r, x]
    have hx₂ : x ∉ U c₂ := by
      have hrne : r c₂ ≠ r c₁ := fun h => hne (hr_inj h).symm
      simp only [singleTopPoint, mem_ofPred_eq, hrne, ↓reduceIte, BlankOr.blank_ne_val,
          not_false_eq_true, U, r, x]
    exact hx₂ (hEq ▸ hx₁)
  have hfin_cov : ∀ c : CopyIdx κ, ∃ t : Finset ℬ, U c = ⋃ b ∈ t, b.val := by
    intro c
    have hU_comp : IsCompact (U c) := (hU_clopen c).isClosed.isCompact
    have hpt : ∀ x ∈ U c, ∃ b : ℬ, x ∈ b.val ∧ b.val ⊆ U c := by
      intro x hx
      obtain ⟨V, hVℬ, hxV, hVU⟩ := hℬ.exists_subset_of_mem_open hx (hU_clopen c).isOpen
      exact ⟨⟨V, hVℬ⟩, hxV, hVU⟩
    choose fb hfb_x hfb_sub using hpt
    obtain ⟨t, ht⟩ := hU_comp.elim_finite_subcover
      (fun x : U c => (fb x.val x.property).val)
      (fun x => hℬ.isOpen (fb x.val x.property).property)
      (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hfb_x x hx⟩)
    refine ⟨t.image (fun x => fb x.val x.property), subset_antisymm ?_ ?_⟩
    · intro x hx
      have := ht hx
      simp only [mem_iUnion, exists_prop] at this ⊢
      obtain ⟨y, hyt, hxy⟩ := this
      exact ⟨fb y.val y.property, Finset.mem_image_of_mem _ hyt, hxy⟩
    · intro x hx
      simp only [mem_iUnion, exists_prop] at hx
      obtain ⟨b, hbt, hxb⟩ := hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hbt
      exact hfb_sub y.val y.property hxb
  choose cov hcov using hfin_cov
  have hcov_inj : Function.Injective cov := by
    intro c₁ c₂ hEq
    apply hU_inj
    rw [hcov c₁, hcov c₂, hEq]
  have hle : lambdaCard κ ≤ #(Finset ℬ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hcov_inj
  by_cases hfin : #ℬ < ℵ₀
  · exfalso
    have : Finite ℬ := Cardinal.lt_aleph0_iff_finite.mp hfin
    let : Fintype ℬ := Fintype.ofFinite ℬ
    have hlt : #(Finset ℬ) < ℵ₀ := Cardinal.lt_aleph0_of_finite (Finset ℬ)
    exact not_lt_of_ge (hκ.trans (le_of_lt (kappa_lt_lambdaCard κ))) (hlt.trans_le' hle)
  · push Not at hfin
    have : Infinite ℬ := Cardinal.infinite_iff.mpr hfin
    rwa [Cardinal.mk_finset_of_infinite ℬ] at hle

/-- `RowSpace κ` is infinite (for infinite `κ`). -/
theorem not_finite_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ¬ Finite (RowSpace κ) := by
  intro hfin
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp only [Formula.support_top, Finset.notMem_empty] at hs
  have hinj : Function.Injective (fun c : CopyIdx κ => singleTopPoint α₀ hpsi c i₀) := by
    intro c₁ c₂ hEq
    by_contra hne
    have h1 := congrFun (congrArg Subtype.val hEq)
      (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁)
    have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁ ≠
        Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₂ :=
      fun h => hne (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    simp only [singleTopPoint, ↓reduceIte, hrne] at h1
    exact BlankOr.blank_ne_val i₀ h1.symm
  have hle : lambdaCard κ ≤ #(RowSpace κ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (aleph0_le_lambdaCard κ hκ |>.trans hle)
    (Cardinal.lt_aleph0_of_finite (RowSpace κ))

/-- `RowSpace κ` is disconnected (for infinite `κ`). -/
theorem not_preconnected_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ PreconnectedSpace (RowSpace κ) := by
  intro hconn
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  have hinf : Infinite (RowSpace κ) := not_finite_iff_infinite.mp (not_finite_rowSpace hκ)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (RowSpace κ)
  obtain ⟨U, hUℬ, hxU, hUsub⟩ := hℬ_basis.exists_subset_of_mem_open
    (show x ∈ ({y} : Set _)ᶜ from hxy) isOpen_compl_singleton
  have hUcl : IsClopen U := hℬ_clopen U hUℬ
  have hyU : y ∉ U := fun hy => hUsub hy rfl
  have hsub := hconn.isPreconnected_univ U Uᶜ hUcl.isOpen hUcl.compl.isOpen
    (fun z _ => em (z ∈ U))
    ⟨x, mem_univ x, hxU⟩ ⟨y, mem_univ y, hyU⟩
  obtain ⟨z, _, hzU, hzc⟩ := hsub
  exact hzc hzU

/-! ### 3. Cellularity `c(RowSpace κ) = κ` -/

private noncomputable def supportClosureStep {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) (rec : ∀ s : Row κ, s.level < r.level → Finset (Row κ)) :
    Finset (Row κ) :=
  match x.val r with
  | none => {r}
  | some i =>
    insert r ((r.formula i).support.attach.biUnion fun s =>
      rec s.val (Row.level_lt_of_mem_support r i s.property))

private noncomputable def supportClosure {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) : Row κ → Finset (Row κ) :=
  WellFounded.fix (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x)

private theorem supportClosure_eq {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) :
    supportClosure x r =
      match x.val r with
      | none => {r}
      | some i =>
        insert r ((r.formula i).support.attach.biUnion fun s => supportClosure x s.val) :=
  WellFounded.fix_eq (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x) r

private theorem mem_supportClosure_self {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) : r ∈ supportClosure x r := by
  rw [supportClosure_eq]
  cases x.val r with
  | none => exact Finset.mem_singleton_self r
  | some i => exact Finset.mem_insert_self r _

private theorem supportClosure_closed {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) :
    ∀ (r s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r := by
  intro r
  refine WellFounded.induction
    (C := fun r => ∀ (s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r)
    (InvImage.wf Row.level wellFounded_lt) r fun r ih s i hs hxsi => ?_
  rw [supportClosure_eq] at hs ⊢
  cases hxr : x.val r with
  | none =>
    simp only [hxr] at hs
    rw [Finset.mem_singleton.mp hs] at hxsi
    exact (BlankOr.blank_ne_val i (hxr.symm.trans hxsi)).elim
  | some j =>
    simp only [hxr] at hs ⊢
    rcases Finset.mem_insert.mp hs with rfl | hs_bi
    · have hij : j = i := BlankOr.val_injective (hxr.symm.trans hxsi)
      subst hij
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨⟨u, hu⟩, Finset.mem_attach _ _, mem_supportClosure_self x u⟩)
    · obtain ⟨t, _, hst⟩ := Finset.mem_biUnion.mp hs_bi
      have hsub := ih t.val (Row.level_lt_of_mem_support r j t.property) s i hst hxsi
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨t, Finset.mem_attach _ _, hsub hu⟩)

private theorem exists_finite_witness {κ : Cardinal.{0}} {U : Set (RowSpace κ)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U) := by
  classical
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
  have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
  obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
  let F : Finset (Row κ) := (c.image Prod.fst).biUnion (supportClosure x)
  refine ⟨x, F, ?_, ?_⟩
  · intro y hyF r hrF i hyri
    have hxri : x.val r = BlankOr.val i := (hyF r hrF).symm.trans hyri
    have hsat := x.property r i hxri
    refine (Formula.eval_congr (r.formula i) ?_).mp hsat
    intro s hs
    obtain ⟨r₀, hr₀c, hrr₀⟩ := Finset.mem_biUnion.mp hrF
    have hs_cl : s ∈ supportClosure x r₀ := supportClosure_closed x r₀ r i hrr₀ hxri hs
    have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨r₀, hr₀c, hs_cl⟩
    exact (hyF s hsF).symm
  · intro y hyF
    have hcy : ({c} : Formula (Row κ) (ValIdx κ)).eval y.val := by
      refine (Formula.eval_congr ({c} : Formula (Row κ) (ValIdx κ)) ?_).mp hcx
      intro s hs
      have hsc : s ∈ c.image Prod.fst := by
        simpa only [Finset.mem_image, Prod.exists, exists_and_right, Bool.exists_bool,
            exists_eq_right, Formula.support, Finset.singleton_biUnion] using hs
      have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨s, hsc, mem_supportClosure_self x s⟩
      exact (hyF s hsF).symm
    have hyW : y.val ∈ W := hcW hcy
    rwa [← mem_preimage, hW_eq] at hyW

/-- Every pairwise disjoint family of nonempty open subsets of `RowSpace κ` has size `≤ κ`. -/
theorem cellularity_le_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {𝒰 : Set (Set (RowSpace κ))} (h𝒰_open : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (h𝒰_disj : 𝒰.PairwiseDisjoint id) : #𝒰 ≤ κ := by
  classical
  by_contra hgt
  push Not at hgt
  have hsucc : Order.succ κ ≤ #𝒰 := Order.succ_le_of_lt hgt
  have hreg : (Order.succ κ).IsRegular := Cardinal.isRegular_succ hκ
  have hunc : ℵ₀ < Order.succ κ := lt_of_le_of_lt hκ (Order.lt_succ κ)
  have hwit : ∀ U : 𝒰, ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U.val) :=
    fun U => exists_finite_witness (h𝒰_open U.val U.property).1 (h𝒰_open U.val U.property).2
  choose x F hF_sat hF_mem using hwit
  let I : Set 𝒰 := Set.univ
  have hI : Order.succ κ ≤ #I := by simpa [I] using hsucc
  obtain ⟨J, _, hJ_card, Δ, hΔ⟩ := exists_delta_system hreg hunc I F hI
  have hD_mk : #(BlankOr (ValIdx κ)) = κ := by
    change #(Option (ValIdx κ)) = κ
    rw [Cardinal.mk_option, mk_valIdx, Cardinal.add_one_eq hκ]
  have hfun_lt : #(Δ → BlankOr (ValIdx κ)) < Order.succ κ := by
    rw [Cardinal.mk_pi]
    calc Cardinal.prod (fun _ : Δ => #(BlankOr (ValIdx κ)))
        = κ ^ #(Δ : Set (Row κ)) := by simp only [hD_mk, prod_const, lift_eq_id, id_eq, mk_fintype,
            Fintype.card_coe, power_natCast, SetLike.coe_sort_coe]
      _ = κ ^ (Δ.card : Cardinal.{0}) := by
          have hmk : #(Δ : Set (Row κ)) = (Δ.card : Cardinal.{0}) := by simp only [
              SetLike.coe_sort_coe, mk_fintype, Fintype.card_coe]
          rw [hmk]
      _ ≤ κ := by
          have hpow : ∀ n : ℕ, κ ^ (n : Cardinal.{0}) ≤ κ := by
            intro n
            induction n with
            | zero =>
              simp only [Nat.cast_zero, power_zero]
              exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
            | succ m ih =>
              rw [Nat.cast_succ, Cardinal.power_add, power_one]
              calc κ ^ (m : Cardinal.{0}) * κ ≤ κ * κ := by gcongr
                _ = κ := Cardinal.mul_eq_self hκ
          exact hpow Δ.card
      _ < Order.succ κ := Order.lt_succ κ
  let restrictΔ : J → (Δ → BlankOr (ValIdx κ)) := fun U r => (x U.val).val r.val
  obtain ⟨f₀, hf₀⟩ := exists_fiber_card_ge_of_isRegular hreg hfun_lt hJ_card restrictΔ
  have htwo : (2 : Cardinal.{0}) ≤ #{U : J // restrictΔ U = f₀} :=
    (le_of_lt (lt_trans (Cardinal.natCast_lt_aleph0 (n := 2)) hunc)).trans hf₀
  have hnontriv : Nontrivial {U : J // restrictΔ U = f₀} := by
    rw [← Cardinal.one_lt_iff_nontrivial]
    exact lt_of_lt_of_le (by norm_num) htwo
  obtain ⟨⟨U₁, hU₁⟩, ⟨U₂, hU₂⟩, hne⟩ := exists_pair_ne {U : J // restrictΔ U = f₀}
  have hneU : U₁.val ≠ U₂.val := fun h => hne (Subtype.ext (Subtype.ext h))
  have hneSet : U₁.val.val ≠ U₂.val.val := fun h => hneU (Subtype.ext h)
  have hinter : F U₁.val ∩ F U₂.val = Δ := hΔ U₁.val U₁.property U₂.val U₂.property hneU
  let yRaw : Row κ → BlankOr (ValIdx κ) := fun r =>
    if r ∈ F U₁.val then (x U₁.val).val r
    else if r ∈ F U₂.val then (x U₂.val).val r
    else BlankOr.blank
  have hy₁ : ∀ r ∈ F U₁.val, yRaw r = (x U₁.val).val r := fun r hr => by
    simp only [hr, ↓reduceIte, yRaw]
  have hy₂ : ∀ r ∈ F U₂.val, yRaw r = (x U₂.val).val r := fun r hr => by
    by_cases hr₁ : r ∈ F U₁.val
    · have hrΔ : r ∈ Δ := hinter ▸ Finset.mem_inter.mpr ⟨hr₁, hr⟩
      have h1 := congrFun hU₁ ⟨r, hrΔ⟩
      have h2 := congrFun hU₂ ⟨r, hrΔ⟩
      simp only [yRaw, hr₁, ↓reduceIte]
      exact h1.trans h2.symm
    · simp only [hr₁, ↓reduceIte, hr, yRaw]
  let y : RowSpace κ := ⟨yRaw, fun r i hyri => by
    by_cases hr₁ : r ∈ F U₁.val
    · exact hF_sat U₁.val yRaw hy₁ r hr₁ i hyri
    · by_cases hr₂ : r ∈ F U₂.val
      · exact hF_sat U₂.val yRaw hy₂ r hr₂ i hyri
      · simp only [yRaw, hr₁, hr₂, ↓reduceIte] at hyri
        exact (BlankOr.blank_ne_val i hyri).elim⟩
  have hyU₁ : y ∈ U₁.val.val := hF_mem U₁.val y hy₁
  have hyU₂ : y ∈ U₂.val.val := hF_mem U₂.val y hy₂
  exact Set.disjoint_left.mp (h𝒰_disj U₁.val.property U₂.val.property hneSet) hyU₁ hyU₂

/-- There exists a pairwise disjoint family of `κ` nonempty open subsets of `RowSpace κ`. -/
theorem exists_pairwiseDisjoint_open_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ 𝒰 : Set (Set (RowSpace κ)),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_C : Nonempty (CopyIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_copyIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) (aleph0_le_lambdaCard κ hκ)).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨c₀⟩ := hne_C
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp only [Formula.support_top, Finset.notMem_empty] at hs
  let r₀ : Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₀
  let V : ValIdx κ → Set (RowSpace κ) := fun i => {x : RowSpace κ | x.val r₀ = BlankOr.val i}
  have hV_inj : Function.Injective V := by
    intro i₁ i₂ hEq
    have hx₁ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₁ := by
      simp only [singleTopPoint, mem_ofPred_eq, ↓reduceIte, V, r₀]
    have hx₂ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₂ := hEq ▸ hx₁
    simp only [V, singleTopPoint, r₀, mem_ofPred_eq, ↓reduceIte] at hx₂
    exact BlankOr.val_injective hx₂
  refine ⟨range V, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨((BlankOr.isClopen_singleton_val i).preimage
      ((continuous_apply r₀).comp continuous_subtypeVal)).isOpen,
      ⟨singleTopPoint α₀ hpsi c₀ i, by simp [V, singleTopPoint, r₀]⟩⟩
  · rintro _ ⟨i₁, rfl⟩ _ ⟨i₂, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
    intro x hx₁ hx₂
    have heq : i₁ = i₂ := BlankOr.val_injective (hx₁.symm.trans hx₂)
    exact hne (by rw [heq])
  · rw [Cardinal.mk_range_eq V hV_inj, mk_valIdx]

/-- When `ℵ₀ < κ`, `RowSpace κ` does not satisfy the countable chain condition. -/
theorem not_ccc_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) :
    ¬ (∀ S : Set (Set (RowSpace κ)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  obtain ⟨𝒰, h𝒰_open, h𝒰_disj, h𝒰_mk⟩ := exists_pairwiseDisjoint_open_kappa (le_of_lt hκ)
  have hcnt : 𝒰.Countable := hccc 𝒰 h𝒰_open h𝒰_disj
  have hle : #𝒰 ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  exact not_lt_of_ge (h𝒰_mk ▸ hle) hκ

/-! ### 4. Non-torsion homeomorphism group via copy-index shifts -/

private lemma formula_map_comp_id {R V : Type} (e : R ≃ R) (φ : Formula R V) :
    (φ.map e).map e.symm = φ := by
  classical
  ext cl
  simp only [Formula.map, Finset.mem_image]
  constructor
  · rintro ⟨_, ⟨cl'', hcl'', rfl⟩, rfl⟩
    convert hcl'' using 1
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa only [Equiv.symm_apply_apply, Prod.mk.eta] using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩
  · intro hcl
    refine ⟨_, ⟨cl, hcl, rfl⟩, ?_⟩
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa only [Equiv.symm_apply_apply, Prod.mk.eta] using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩

private noncomputable def formulaEquiv {R V : Type} (e : R ≃ R) :
    (V → Formula R V) ≃ (V → Formula R V) where
  toFun φ i := (φ i).map e
  invFun φ i := (φ i).map e.symm
  left_inv φ := funext fun i => formula_map_comp_id e (φ i)
  right_inv φ := funext fun i => formula_map_comp_id e.symm (φ i)

/-- Any permutation `σ : CopyIdx κ ≃ CopyIdx κ` lifts recursively to `RowAt κ α`. -/
private noncomputable def permRowAt {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    ∀ α : Level κ, RowAt κ α ≃ RowAt κ α :=
  WellFounded.fix wellFounded_lt fun α rec =>
    let prevEquiv : (Σ β : {β : Level κ // β < α}, RowAt κ β.val) ≃
        (Σ β : {β : Level κ // β < α}, RowAt κ β.val) :=
      Equiv.sigmaCongrRight fun β => rec β.val β.property
    (RowAt.equiv κ α).trans (((formulaEquiv prevEquiv).prodCongr σ).trans (RowAt.equiv κ α).symm)

private noncomputable def permRow {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    Row κ ≃ Row κ :=
  Equiv.sigmaCongrRight (permRowAt σ)

private theorem permRow_eval {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (r : Row κ) (i : ValIdx κ) (x : Row κ → BlankOr (ValIdx κ)) :
    ((permRow σ r).formula i).eval x ↔ (r.formula i).eval (x ∘ permRow σ) := by
  have hfix : permRowAt σ r.1 =
      (RowAt.equiv κ r.1).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < r.1} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ r.1).symm) :=
    WellFounded.fix_eq wellFounded_lt _ r.1
  rw [Row.formula, Row.formula, Formula.eval_map, Formula.eval_map]
  change ((((RowAt.equiv κ r.1) (permRowAt σ r.1 r.2)).1 i).eval (x ∘ prevToRow)) ↔ _
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_fst,
    formulaEquiv, Equiv.coe_fn_mk, Formula.eval_map]
  rfl

private theorem permRow_mkOfLevel_top {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) :
    permRow σ (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c) =
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ c) := by
  have hfix : permRowAt σ α₀ =
      (RowAt.equiv κ α₀).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < α₀} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ α₀).symm) :=
    WellFounded.fix_eq wellFounded_lt _ α₀
  change (⟨α₀, permRowAt σ α₀ ((RowAt.equiv κ α₀).symm _)⟩ : Row κ) =
    ⟨α₀, (RowAt.equiv κ α₀).symm _⟩
  congr 1
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_apply,
    formulaEquiv, Equiv.coe_fn_mk]
  congr 1

/-- The autohomeomorphism of `RowSpace κ` induced by a permutation `σ : CopyIdx κ ≃ CopyIdx κ`. -/
private noncomputable def permHomeo {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    RowSpace κ ≃ₜ RowSpace κ where
  toFun x := ⟨fun r => x.val ((permRow σ).symm r), fun r i hri => by
    have hsat := x.property ((permRow σ).symm r) i hri
    have h := (permRow_eval σ ((permRow σ).symm r) i (fun s => x.val ((permRow σ).symm s))).mpr
    simp only [Equiv.apply_symm_apply] at h
    exact h (by
      have hcomp : (fun s => x.val ((permRow σ).symm s)) ∘ permRow σ = x.val := by
        ext s; simp only [Function.comp_apply, Equiv.symm_apply_apply]
      rwa [hcomp])⟩
  invFun x := ⟨fun r => x.val (permRow σ r), fun r i hri => by
    have hsat := x.property (permRow σ r) i hri
    exact (permRow_eval σ r i x.val).mp hsat⟩
  left_inv x := by ext r; simp only [Equiv.symm_apply_apply]
  right_inv x := by ext r; simp only [Equiv.apply_symm_apply]
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply ((permRow σ).symm r)).comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply (permRow σ r)).comp continuous_subtypeVal

/-- `RowSpace κ` does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ TorsionHomeomorphismGroup (RowSpace κ) := by
  intro htors
  classical
  have hinfC : Infinite (CopyIdx κ) := by
    rw [Cardinal.infinite_iff, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  -- Embed `ℤ` into `CopyIdx κ` and define a shift permutation `σ` of infinite order.
  have hleZ : #ℤ ≤ #(CopyIdx κ) := by
    rw [Cardinal.mk_int, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).mp hleZ
  let σ_fun : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose + 1) else c
  let σ_inv : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose - 1) else c
  have hσ_emb : ∀ z : ℤ, σ_fun (emb z) = emb (z + 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_fun, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· + 1) (emb.injective hex.choose_spec)
  have hσinv_emb : ∀ z : ℤ, σ_inv (emb z) = emb (z - 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_inv, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· - 1) (emb.injective hex.choose_spec)
  let σ : CopyIdx κ ≃ CopyIdx κ :=
    { toFun := σ_fun
      invFun := σ_inv
      left_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσ_emb, hσinv_emb]
          simp only [add_sub_cancel_right]
        · simp only [h, ↓reduceDIte, σ_inv, σ_fun]
      right_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσinv_emb, hσ_emb]
          simp only [sub_add_cancel]
        · simp [σ_fun, σ_inv, h] }
  -- Check that `(permHomeo σ)^[n]` shifts `singleTopPoint (emb 0)` to `singleTopPoint (emb n)`!
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp only [Formula.support_top, Finset.notMem_empty] at hs
  have hshift_one : ∀ z : ℤ,
      permHomeo σ (singleTopPoint α₀ hpsi (emb z) i₀) =
        singleTopPoint α₀ hpsi (emb (z + 1)) i₀ := by
    intro z
    ext r
    change (singleTopPoint α₀ hpsi (emb z) i₀).val ((permRow σ).symm r) =
      (singleTopPoint α₀ hpsi (emb (z + 1)) i₀).val r
    have hiff : (permRow σ).symm r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb z) ↔
        r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (z + 1)) := by
      rw [Equiv.symm_apply_eq, permRow_mkOfLevel_top]
      change r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ_fun (emb z)) ↔ _
      rw [hσ_emb]
    simp only [singleTopPoint, hiff]
  have hshift_nat : ∀ n : ℕ,
      (permHomeo σ : RowSpace κ → RowSpace κ)^[n] (singleTopPoint α₀ hpsi (emb 0) i₀) =
        singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ := by
    intro n
    induction n with
    | zero => simp only [Function.iterate_zero, id_eq, CharP.cast_eq_zero]
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, hshift_one, Nat.cast_succ]
  obtain ⟨n, hn_pos, hn_id⟩ := htors.out (permHomeo σ)
  have hEq : singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ = singleTopPoint α₀ hpsi (emb 0) i₀ := by
    rw [← hshift_nat n, hn_id, id_eq]
  have hval := congrFun (congrArg Subtype.val hEq)
    (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)))
  have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)) ≠
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb 0) := by
    intro h
    have h0 : (n : ℤ) = 0 := emb.injective (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    omega
  simp only [singleTopPoint, ↓reduceIte, hrne] at hval
  exact BlankOr.blank_ne_val i₀ hval.symm

/-! ### 5. Concrete space instance `HomogeneousCellularityAlephOne` (`κ = ℵ₁`) -/

/-- The homogeneous zero-dimensional compact Hausdorff space of cellularity `ℵ₁` and weight
`2^{ℵ₁}` (`RowSpace (Order.succ ℵ₀)`). -/
abbrev HomogeneousCellularityAlephOne : Type 0 := RowSpace (Order.succ ℵ₀)

namespace HomogeneousCellularityAlephOne

theorem aleph0_lt : (ℵ₀ : Cardinal.{0}) < Order.succ ℵ₀ := Order.lt_succ ℵ₀

theorem aleph0_le : (ℵ₀ : Cardinal.{0}) ≤ Order.succ ℵ₀ := le_of_lt aleph0_lt

instance : CompactSpace HomogeneousCellularityAlephOne := inferInstance

instance : T2Space HomogeneousCellularityAlephOne := inferInstance

instance : ZeroDimensionalSpace HomogeneousCellularityAlephOne :=
  zeroDimensionalSpace_rowSpace aleph0_le

instance : HomogeneousSpace HomogeneousCellularityAlephOne :=
  homogeneousSpace_rowSpace aleph0_le

instance : StronglyTwoHomogeneousSpace HomogeneousCellularityAlephOne :=
  stronglyTwoHomogeneousSpace_rowSpace aleph0_le

theorem not_ccc :
    ¬ (∀ S : Set (Set HomogeneousCellularityAlephOne),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_rowSpace aleph0_lt

theorem not_finite : ¬ Finite HomogeneousCellularityAlephOne :=
  not_finite_rowSpace aleph0_le

theorem not_preconnected : ¬ PreconnectedSpace HomogeneousCellularityAlephOne :=
  not_preconnected_rowSpace aleph0_le

theorem not_torsionHomeomorphismGroup :
    ¬ TorsionHomeomorphismGroup HomogeneousCellularityAlephOne :=
  not_torsionHomeomorphismGroup_rowSpace aleph0_le

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity

end
end _Consolidated_003
