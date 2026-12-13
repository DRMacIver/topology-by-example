/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousCellularity.Extensions
public import TopologyByExample.Theorems.PolishSpacesProperties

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
        _ = #{d : C // ltC d c} * κ := by simp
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
        _ = #{d : C // ltC d c} * κ := by simp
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
        _ = #{η : I // η < ξ} * M := by simp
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
        _ = #{η : I // η < ξ} * M := by simp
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
