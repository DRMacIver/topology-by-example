/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.Forcing.Layer012
import Mathlib.Tactic.TypeStar

/-!
# Gödel's `GCH`, `♢*`, and `♢` in Constructible Models of `ZFC + V = L`

This file proves that **every** transitive model `[TransitiveModel M]` satisfying the
first-order sentence `axL.{u}` (from `Constructible/Condensation.lean`) satisfies:

1. **`GCHIn M`** (`gchIn_of_satisfies_axL`): for every infinite cardinal `κ ∈ M`,
   `𝒫^M(κ) ⊆ L_{(κ^+)^M}` injects into `(κ^+)^M` inside `M`.
2. **`DiamondStarIn M`** (`diamondStarIn_of_satisfies_axL`): Jensen's `♢*` on `ω₁^M`.
3. **`DiamondIn M`** (`diamondIn_of_satisfies_axL`): Jensen's `♢` on `ω₁^M`.

Combining these with `exists_ctm_axL` yields `exists_ctm_constructible`, a concrete countable
transitive model `M : CTM.{u}` satisfying `GCH`, `CH`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔱 = 𝔠`, `♢*`, `♢`,
`♣*`, a normal binary Souslin tree, and the negations of all large-continuum axioms.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Bridges from `PureDelta0` / `PureFormula` and `wfRecGraph` Closure -/

private theorem envOfList_mem {l : List ZFSet.{u}} (hl : ∀ p ∈ l, p ∈ M) (i : ℕ) :
    envOfList l i ∈ M := by
  unfold envOfList
  by_cases hi : i < l.length
  · simp only [List.getD, hi, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hi)]
  · simp only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hi), Option.getD_none,
      TransitiveModel.empty_mem M]

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable1 M`. -/
theorem PureDelta0.toDefinable1 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable1 M (fun x => P (envCons x (envOfList l))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | n + 1 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | n + 1 => 2 * n + 1) =
      envCons (ρ 0) (envOfList l) := by
    funext i; cases i with
    | zero => exact interleave_even ρ (envOfList l) 0
    | succ n => exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    cases i <;> [exact hρ 0; exact envOfList_mem hl _]).symm

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable2 M`. -/
theorem PureDelta0.toDefinable2 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable2 M (fun x y => P (envCons x (envCons y (envOfList l)))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | 1 => 2 | n + 2 => 2 * n + 1) =
      envCons (ρ 0) (envCons (ρ 1) (envOfList l)) := by
    funext i; rcases i with _ | _ | n
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | n <;> [exact hρ 0; exact hρ 1; exact envOfList_mem hl n]).symm

/-- Convert a `PureDelta0` predicate with parameters `l` in `M` into a `Definable3 M`. -/
theorem PureDelta0.toDefinable3 {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable3 M (fun x y z => P (envCons x (envCons y (envCons z (envOfList l))))) := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | n + 3 => 2 * n + 1),
    envOfList l, envOfList_mem hl, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | 1 => 2 | 2 => 4 | n + 3 => 2 * n + 1) =
      envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2) (envOfList l))) := by
    funext i; rcases i with _ | _ | _ | n
    · exact interleave_even ρ (envOfList l) 0
    · exact interleave_even ρ (envOfList l) 1
    · exact interleave_even ρ (envOfList l) 2
    · exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    rcases i with _ | _ | _ | n <;>
      [exact hρ 0; exact hρ 1; exact hρ 2; exact envOfList_mem hl n]).symm

/-- Convert a `PureFormula` with parameters `l` in `M` into a `Definable1 M`. -/
theorem PureFormula.toDefinable1 {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P)
    (l : List ZFSet.{u}) (hl : ∀ p ∈ l, p ∈ M) :
    Definable1 M (fun x => P M (envCons x (envOfList l))) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (fun | 0 => 0 | n + 1 => 2 * n + 1), envOfList l, envOfList_mem hl,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (envOfList l) ∘ (fun | 0 => 0 | n + 1 => 2 * n + 1) =
      envCons (ρ 0) (envOfList l) := by
    funext i; cases i with
    | zero => exact interleave_even ρ (envOfList l) 0
    | succ n => exact interleave_odd ρ (envOfList l) n
  rw [hcomp]
  exact (hφ M TransitiveModel.trans _ fun i => by
    cases i <;> [exact hρ 0; exact envOfList_mem hl _]).symm

/-- Graph closure for well-founded recursion: `wfRecGraph G a ∈ M` whenever `a ∈ M` and `G` is
definable and maps `M` into `M`. -/
theorem wfRecGraph_mem {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hGM : ∀ x ∈ M, ∀ r ∈ M, G x r ∈ M)
    (hGDef : Definable3 M (fun x r y => y = G x r))
    {a : ZFSet.{u}} (ha : a ∈ M) : wfRecGraph G a ∈ M := by
  obtain ⟨f, hfM, haf, hdom⟩ := exists_wfRecApprox_mem hGM hGDef ha
  have heq : wfRecGraph G a = restrict f a := by
    ext p; rw [mem_wfRecGraph, mem_restrict]
    constructor
    · rintro ⟨x, hxa, rfl⟩
      have hxdom : x ∈ dom f := haf.2.1.mem_trans hxa hdom
      exact ⟨haf.apply_eq hxdom ▸ pair_apply_mem haf.1 hxdom, x, hxa, wfRec G x, rfl⟩
    · rintro ⟨hpf, x, hxa, w, rfl⟩
      have hxdom : x ∈ dom f := haf.2.1.mem_trans hxa hdom
      have hweq : w = wfRec G x :=
        (apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hxdom)
      exact ⟨x, hxa, hweq ▸ rfl⟩
  rw [heq]
  exact restrict_mem hfM ha

/-- Convenience helper: if a `PureDelta0` predicate `P(p, n, r, l...)` defines a subset
`G n r = sep (fun p => P(p, n, r, l...)) domSet` with `domSet ∈ M` and `l ⊆ M`, then `G` maps
`M` into `M` and `y = G n r` is `Definable3 M`. -/
theorem sep_wfRec_mem_and_def {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P)
    {domSet : ZFSet.{u}} (hDomM : domSet ∈ M) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M) :
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
      ZFSet.sep (fun p => P (envCons p (envCons n (envCons r (envOfList l))))) domSet
    (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧ Definable3 M (fun n r y => y = G n r) := by
  intro G
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    have hD := hP.toDefinable1 (M := M) (n :: r :: l) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz
      · exact hn
      · rcases List.mem_cons.mp hz with rfl | hz
        · exact hr
        · exact hl z hz)
    have hEq : (fun p => P (envCons p (envCons n (envCons r (envOfList l))))) =
        (fun p => P (envCons p (envOfList (n :: r :: l)))) := by
      funext p; congr 1; funext i; rcases i with _ | _ | _ | i <;> rfl
    rw [show G n r = ZFSet.sep (fun p => P (envCons p (envOfList (n :: r :: l)))) domSet from by
      simp only [G, hEq]]
    exact TransitiveModel.sep_mem_of_definable hD hDomM
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    -- `0=n, 1=r, 2=y, 3=domSet, 4+i=l[i]`:
    -- inside `ball 2` (p at 0): `0=p, 1=n, 2=r, 3=y, 4=domSet, 5+i=l[i]`.
    -- `P` expects `0=p, 1=n, 2=r, 3+i=l[i]`.
    let shiftP : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | k + 3 => k + 5
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 2, p ∈ ρ 3 ∧ P (envCons p ρ ∘ shiftP)) ∧
        (∀ p ∈ ρ 3, P (envCons p ρ ∘ shiftP) → p ∈ ρ 2)) :=
      (PureDelta0.ball 2 ((PureDelta0.mem 0 4).and (hP.reindex shiftP))).and
      (PureDelta0.ball 3 ((hP.reindex shiftP).imp (PureDelta0.mem 0 3)))
    have hD3 := hRaw.toDefinable3 (M := M) (domSet :: l) (fun z hz => by
      rcases List.mem_cons.mp hz with rfl | hz <;> [exact hDomM; exact hl z hz])
    refine hD3.of_iff fun ρ _ => ?_
    have hComp : ∀ p, envCons p (envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2)
        (envOfList (domSet :: l))))) ∘ shiftP =
        envCons p (envCons (ρ 0) (envCons (ρ 1) (envOfList l))) := fun p => by
      funext i; rcases i with _ | _ | _ | i <;> rfl
    simp only [hComp, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    constructor
    · rintro ⟨h1, h2⟩; ext p; rw [ZFSet.mem_sep]
      exact ⟨fun hp => h1 p hp, fun ⟨hp, hPp⟩ => h2 p hp hPp⟩
    · intro h; rw [h]
      exact ⟨fun p hp => ZFSet.mem_sep.mp hp, fun p hp hPp => ZFSet.mem_sep.mpr ⟨hp, hPp⟩⟩
  exact ⟨hGM, hGDef⟩

/-- If `f : b → a` is a surjection in `M`, then `HasInjectionIn M a b`. -/
theorem hasInjectionIn_of_surjection_in_M {a b f : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hfM : f ∈ M)
    (hfF : ZFSet.IsFunc b a f) (hsurj : ∀ y ∈ a, ∃ x ∈ b, ZFSet.pair x y ∈ f) :
    HasInjectionIn M a b := by
  obtain ⟨θ, hθM, hθOrd, e, heM, heF, heSurj⟩ := TransitiveModel.choice hb
  -- `0=p, 1=θ, 2=e, 3=f, 4=b`:
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y x, ρ 0 = ZFSet.pair y x ∧
        ∃ ξ ∈ ρ 1, ZFSet.pair ξ x ∈ ρ 2 ∧ ZFSet.pair x y ∈ ρ 3 ∧
          ∀ ξ' ∈ ξ, ∀ x' ∈ ρ 4, ZFSet.pair ξ' x' ∈ ρ 2 → ZFSet.pair x' y ∉ ρ 3) :=
    PureDelta0.bex_pair 0 (PureDelta0.bex 3
      ((PureDelta0.pair_mem 0 1 5).and ((PureDelta0.pair_mem 1 2 6).and
        (PureDelta0.ball 0 (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.pair_mem 0 4 8).not))))))
  let g := ZFSet.sep (fun p => ∃ y x, p = ZFSet.pair y x ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f ∧
        ∀ ξ' ∈ ξ, ∀ x' ∈ b, ZFSet.pair ξ' x' ∈ e → ZFSet.pair x' y ∉ f) (ZFSet.prod a b)
  have hgM : g ∈ M := by
    have hD1 := hRaw.toDefinable1 (M := M) [θ, e, f, b] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable
      (hD1.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem ha hb)
  refine ⟨g, hgM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun y hya => ?_⟩,
    fun y₁ _ y₂ _ x _ h1 h2 => ?_⟩
  · obtain ⟨x₀, hx₀b, hx₀y⟩ := hsurj y hya
    obtain ⟨ξ₀, hξ₀θ, hξ₀x₀⟩ := heSurj x₀ hx₀b
    have hne : { ξ : ZFSet.{u} |
        ξ ∈ θ ∧ ∃ x ∈ b, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f }.Nonempty :=
      ⟨ξ₀, hξ₀θ, x₀, hx₀b, hξ₀x₀, hx₀y⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, x, hxb, hξx, hxy⟩ := ZFSet.mem_wf.min_mem _ hne
    have hmin : ∀ ξ' ∈ ξ, ∀ x' ∈ b, ZFSet.pair ξ' x' ∈ e → ZFSet.pair x' y ∉ f :=
      fun ξ' hξ' x' hx'b hξ'x' h' =>
        ZFSet.mem_wf.not_lt_min
          { ξ : ZFSet.{u} | ξ ∈ θ ∧ ∃ x ∈ b, ZFSet.pair ξ x ∈ e ∧ ZFSet.pair x y ∈ f }
          ⟨hθOrd.isTransitive _ hξθ hξ', x', hx'b, hξ'x', h'⟩ hξ'
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hya, hxb⟩, y, x, rfl,
        ξ, hξθ, hξx, hxy, hmin⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, hp, ξ', hξ'θ, hξ'x', hxy', hmin'⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξeq : ξ = ξ' := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξθ) (hθOrd.mem hξ'θ) with hlt | heq | hgt
      · exact (hmin' ξ hlt x hxb hξx hxy).elim
      · exact heq
      · exact (hmin ξ' hgt x' (ZFSet.pair_mem_prod.mp (hfF.1 hxy')).1 hξ'x' hxy').elim
    exact (isFunction_of_isFunc heF).2 ξ x' x (hξeq ▸ hξ'x') hξx
  · obtain ⟨_, _, _, hp1, _, _, _, hxy1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, _, hxy2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact (isFunction_of_isFunc hfF).2 x y₁ y₂ hxy1 hxy2

/-! ### Cardinality Bounds for `codedFormulas` and `finSeqs μ` inside `M` -/

/-- Recursive encoding of `ZFFormula` into `ω` using a pairing injection `φ : ω × ω ↪ ω`. -/
private def encForm (φ : ZFSet.{u}) : ZFFormula → ZFSet.{u}
  | .mem i j => apply φ (ZFSet.pair (zfNat 0) (apply φ (ZFSet.pair (zfNat i) (zfNat j))))
  | .eq i j => apply φ (ZFSet.pair (zfNat 1) (apply φ (ZFSet.pair (zfNat i) (zfNat j))))
  | .not ψ => apply φ (ZFSet.pair (zfNat 2) (encForm φ ψ))
  | .ex ψ => apply φ (ZFSet.pair (zfNat 4) (encForm φ ψ))
  | .and ψ₁ ψ₂ =>
      apply φ (ZFSet.pair (zfNat 3) (apply φ (ZFSet.pair (encForm φ ψ₁) (encForm φ ψ₂))))

private theorem encForm_mem {φ : ZFSet.{u}}
    (hφF : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega φ) (ψ : ZFFormula) :
    encForm φ ψ ∈ ZFSet.omega.{u} := by
  induction ψ with
  | mem i j =>
    exact apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0,
      apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩)⟩)
  | eq i j =>
    exact apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,
      apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩)⟩)
  | not _ ih => exact apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ih⟩)
  | ex _ ih => exact apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 4, ih⟩)
  | and _ _ ih1 ih2 =>
    exact apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 3,
      apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨ih1, ih2⟩)⟩)

private theorem encForm_inj {φ : ZFSet.{u}}
    (hφ : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega φ) :
    Function.Injective (encForm φ) := by
  have hTag : ∀ ψ : ZFFormula, ∃ a ∈ ZFSet.omega.{u},
      encForm φ ψ = apply φ (ZFSet.pair (zfNat.{u} (formTag ψ)) a) := fun ψ => by
    cases ψ with
    | mem i j =>
      exact ⟨_, apply_mem_codomain hφ.1
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩), rfl⟩
    | eq i j =>
      exact ⟨_, apply_mem_codomain hφ.1
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩), rfl⟩
    | not χ => exact ⟨encForm φ χ, encForm_mem hφ.1 χ, rfl⟩
    | and χ₁ χ₂ =>
      exact ⟨_, apply_mem_codomain hφ.1
        (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφ.1 χ₁, encForm_mem hφ.1 χ₂⟩), rfl⟩
    | ex χ => exact ⟨encForm φ χ, encForm_mem hφ.1 χ, rfl⟩
  intro ψ₁; induction ψ₁ with
  | mem i₁ j₁ =>
    intro ψ₂ heq
    obtain ⟨a₁, ha₁, h1⟩ := hTag (.mem i₁ j₁)
    obtain ⟨a₂, ha₂, h2⟩ := hTag ψ₂
    have hp := hφ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₂⟩) (h1.symm.trans (heq.trans h2))
    cases ψ₂ with
    | mem i₂ j₂ =>
      have hp' := hφ.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₁, zfNat_mem_omega j₁⟩)
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₂, zfNat_mem_omega j₂⟩)
        (ZFSet.pair_inj.mp (hφ.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₁, zfNat_mem_omega j₁⟩)⟩)
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₂, zfNat_mem_omega j₂⟩)⟩) heq)).2
      obtain ⟨hi, hj⟩ := ZFSet.pair_inj.mp hp'
      rw [zfNat_injective hi, zfNat_injective hj]
    | eq _ _ | not _ | and _ _ | ex _ =>
      exact (zfNat_ne_of_ne (by simp [formTag]) (ZFSet.pair_inj.mp hp).1).elim
  | eq i₁ j₁ =>
    intro ψ₂ heq
    obtain ⟨a₁, ha₁, h1⟩ := hTag (.eq i₁ j₁)
    obtain ⟨a₂, ha₂, h2⟩ := hTag ψ₂
    have hp := hφ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₂⟩) (h1.symm.trans (heq.trans h2))
    cases ψ₂ with
    | eq i₂ j₂ =>
      have hp' := hφ.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₁, zfNat_mem_omega j₁⟩)
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₂, zfNat_mem_omega j₂⟩)
        (ZFSet.pair_inj.mp (hφ.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₁, zfNat_mem_omega j₁⟩)⟩)
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i₂, zfNat_mem_omega j₂⟩)⟩) heq)).2
      obtain ⟨hi, hj⟩ := ZFSet.pair_inj.mp hp'
      rw [zfNat_injective hi, zfNat_injective hj]
    | mem _ _ | not _ | and _ _ | ex _ =>
      exact (zfNat_ne_of_ne (by simp [formTag]) (ZFSet.pair_inj.mp hp).1).elim
  | not χ₁ ih =>
    intro ψ₂ heq
    obtain ⟨a₁, ha₁, h1⟩ := hTag (.not χ₁)
    obtain ⟨a₂, ha₂, h2⟩ := hTag ψ₂
    have hp := hφ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₂⟩) (h1.symm.trans (heq.trans h2))
    cases ψ₂ with
    | not χ₂ =>
      have hp' := hφ.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, encForm_mem hφ.1 χ₁⟩)
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, encForm_mem hφ.1 χ₂⟩) heq
      rw [ih (ZFSet.pair_inj.mp hp').2]
    | mem _ _ | eq _ _ | and _ _ | ex _ =>
      exact (zfNat_ne_of_ne (by simp [formTag]) (ZFSet.pair_inj.mp hp).1).elim
  | ex χ₁ ih =>
    intro ψ₂ heq
    obtain ⟨a₁, ha₁, h1⟩ := hTag (.ex χ₁)
    obtain ⟨a₂, ha₂, h2⟩ := hTag ψ₂
    have hp := hφ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₂⟩) (h1.symm.trans (heq.trans h2))
    cases ψ₂ with
    | ex χ₂ =>
      have hp' := hφ.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 4, encForm_mem hφ.1 χ₁⟩)
        (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 4, encForm_mem hφ.1 χ₂⟩) heq
      rw [ih (ZFSet.pair_inj.mp hp').2]
    | mem _ _ | eq _ _ | not _ | and _ _ =>
      exact (zfNat_ne_of_ne (by simp [formTag]) (ZFSet.pair_inj.mp hp).1).elim
  | and χ₁ χ₂ ih1 ih2 =>
    intro ψ₂ heq
    obtain ⟨a₁, ha₁, h1⟩ := hTag (.and χ₁ χ₂)
    obtain ⟨a₂, ha₂, h2⟩ := hTag ψ₂
    have hp := hφ.apply_inj (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₁⟩)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ha₂⟩) (h1.symm.trans (heq.trans h2))
    cases ψ₂ with
    | and η₁ η₂ =>
      have hp' := hφ.apply_inj
        (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφ.1 χ₁, encForm_mem hφ.1 χ₂⟩)
        (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφ.1 η₁, encForm_mem hφ.1 η₂⟩)
        (ZFSet.pair_inj.mp (hφ.apply_inj
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 3, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφ.1 χ₁, encForm_mem hφ.1 χ₂⟩)⟩)
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 3, apply_mem_codomain hφ.1
            (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφ.1 η₁, encForm_mem hφ.1 η₂⟩)⟩) heq)).2
      obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp hp'
      rw [ih1 e1, ih2 e2]
    | mem _ _ | eq _ _ | not _ | ex _ =>
      exact (zfNat_ne_of_ne (by simp [formTag]) (ZFSet.pair_inj.mp hp).1).elim

/-- `PureDelta0` step predicate for coding `codedFormulas` into `ω` by depth. -/
private theorem pureDelta0_codeFormStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=n, 2=r, 3=C, 4=D, 5=w, 6=φ`
      ∃ c k, ρ 0 = ZFSet.pair c k ∧ c ∈ ρ 3 ∧ ZFSet.pair c (ρ 1) ∈ ρ 4 ∧ k ∈ ρ 5 ∧
        ((∃ i ∈ ρ 5, ∃ j ∈ ρ 5, c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧
            ∃ u ∈ ρ 5, ZFSet.pair (ZFSet.pair i j) u ∈ ρ 6 ∧
              ZFSet.pair (ZFSet.pair (zfNat 0) u) k ∈ ρ 6) ∨
         (∃ i ∈ ρ 5, ∃ j ∈ ρ 5, c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧
            ∃ u ∈ ρ 5, ZFSet.pair (ZFSet.pair i j) u ∈ ρ 6 ∧
              ZFSet.pair (ZFSet.pair (zfNat 1) u) k ∈ ρ 6) ∨
         (∃ m ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair m g ∈ ρ 2 ∧
            ∃ c₁ ∈ ρ 3, ∃ k₁ ∈ ρ 5, c = ZFSet.pair (zfNat 2) c₁ ∧
              ZFSet.pair c₁ m ∈ ρ 4 ∧ ZFSet.pair c₁ k₁ ∈ g ∧
              ZFSet.pair (ZFSet.pair (zfNat 2) k₁) k ∈ ρ 6) ∨
         (∃ m ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair m g ∈ ρ 2 ∧
            ∃ c₁ ∈ ρ 3, ∃ k₁ ∈ ρ 5, c = ZFSet.pair (zfNat 4) c₁ ∧
              ZFSet.pair c₁ m ∈ ρ 4 ∧ ZFSet.pair c₁ k₁ ∈ g ∧
              ZFSet.pair (ZFSet.pair (zfNat 4) k₁) k ∈ ρ 6) ∨
         (∃ m₁ ∈ ρ 1, ∃ m₂ ∈ ρ 1, ∃ g₁ ∈ ran (ρ 2), ∃ g₂ ∈ ran (ρ 2),
            ZFSet.pair m₁ g₁ ∈ ρ 2 ∧ ZFSet.pair m₂ g₂ ∈ ρ 2 ∧
            ∃ c₁ ∈ ρ 3, ∃ c₂ ∈ ρ 3, ∃ k₁ ∈ ρ 5, ∃ k₂ ∈ ρ 5,
              c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) ∧
              ZFSet.pair c₁ m₁ ∈ ρ 4 ∧ ZFSet.pair c₂ m₂ ∈ ρ 4 ∧
              ZFSet.pair c₁ k₁ ∈ g₁ ∧ ZFSet.pair c₂ k₂ ∈ g₂ ∧
              ∃ u ∈ ρ 5, ZFSet.pair (ZFSet.pair k₁ k₂) u ∈ ρ 6 ∧
                ZFSet.pair (ZFSet.pair (zfNat 3) u) k ∈ ρ 6))) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hTagφ (t : ℕ) (b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat.{u} t) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isTagged t (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (zfNat t) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hAt (t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ i ∈ ρ 7, ∃ j ∈ ρ 7, ρ 1 = ZFSet.pair (zfNat.{u} t) (ZFSet.pair i j) ∧
        ∃ u ∈ ρ 7, ZFSet.pair (ZFSet.pair i j) u ∈ ρ 8 ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} t) u) (ρ 0) ∈ ρ 8) :=
    PureDelta0.bex 7 (PureDelta0.bex 8
      ((PureDelta0.isTaggedPair t 1 0 3).and
        (PureDelta0.bex 9 ((hPairφ 2 1 0 11).and (hTagφ t 0 3 11)))))
  have hUn (t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ m ∈ ρ 3, ∃ g ∈ ran (ρ 4), ZFSet.pair m g ∈ ρ 4 ∧
        ∃ c₁ ∈ ρ 5, ∃ k₁ ∈ ρ 7, ρ 1 = ZFSet.pair (zfNat.{u} t) c₁ ∧
          ZFSet.pair c₁ m ∈ ρ 6 ∧ ZFSet.pair c₁ k₁ ∈ g ∧
          ZFSet.pair (ZFSet.pair (zfNat.{u} t) k₁) (ρ 0) ∈ ρ 8) :=
    PureDelta0.bex 3 (PureDelta0.bex_ran 5
      ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 7 (PureDelta0.bex 10
          ((PureDelta0.isTagged t 1 5).and
            ((PureDelta0.pair_mem 1 3 10).and
              ((PureDelta0.pair_mem 1 0 2).and (hTagφ t 0 4 12))))))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ m₁ ∈ ρ 3, ∃ m₂ ∈ ρ 3, ∃ g₁ ∈ ran (ρ 4), ∃ g₂ ∈ ran (ρ 4),
        ZFSet.pair m₁ g₁ ∈ ρ 4 ∧ ZFSet.pair m₂ g₂ ∈ ρ 4 ∧
        ∃ c₁ ∈ ρ 5, ∃ c₂ ∈ ρ 5, ∃ k₁ ∈ ρ 7, ∃ k₂ ∈ ρ 7,
          ρ 1 = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) ∧
          ZFSet.pair c₁ m₁ ∈ ρ 6 ∧ ZFSet.pair c₂ m₂ ∈ ρ 6 ∧
          ZFSet.pair c₁ k₁ ∈ g₁ ∧ ZFSet.pair c₂ k₂ ∈ g₂ ∧
          ∃ u ∈ ρ 7, ZFSet.pair (ZFSet.pair k₁ k₂) u ∈ ρ 8 ∧
            ZFSet.pair (ZFSet.pair (zfNat 3) u) (ρ 0) ∈ ρ 8) :=
    PureDelta0.bex 3 (PureDelta0.bex 4 (PureDelta0.bex_ran 6 (PureDelta0.bex_ran 7
      ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 2 0 8).and
        (PureDelta0.bex 9 (PureDelta0.bex 10 (PureDelta0.bex 13 (PureDelta0.bex 14
          ((PureDelta0.isTaggedPair 3 3 2 9).and
            ((PureDelta0.pair_mem 3 7 14).and ((PureDelta0.pair_mem 2 6 14).and
              ((PureDelta0.pair_mem 3 1 5).and ((PureDelta0.pair_mem 2 0 4).and
                (PureDelta0.bex 15 ((hPairφ 2 1 0 17).and (hTagφ 3 0 9 17)))))))))))))))))
  exact PureDelta0.bex_pair 0
    ((PureDelta0.mem 1 5).and ((PureDelta0.pair_mem 1 3 6).and ((PureDelta0.mem 0 7).and
      ((hAt 0).or ((hAt 1).or ((hUn 2).or ((hUn 4).or hBin)))))))

/-- `codedFormulas` is countable inside `M` whenever `SatisfiesAxLProp M`. -/
theorem hasInjectionIn_codedFormulas_omega (hAx : SatisfiesAxLProp M) :
    HasInjectionIn M codedFormulas.{u} ZFSet.omega.{u} := by
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  have hD : formDepth.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.2.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨φ, hφM, hφInj⟩ :=
    hasInjectionIn_card_prod_self (M := M) hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
  have hφF := hφInj.1
  let l := [codedFormulas.{u}, formDepth.{u}, ZFSet.omega.{u}, φ]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_codeFormStep
    (TransitiveModel.prod_mem hC hW) l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun p =>
      ∃ c k, p = ZFSet.pair c k ∧ c ∈ codedFormulas.{u} ∧ ZFSet.pair c n ∈ formDepth.{u} ∧
        k ∈ ZFSet.omega.{u} ∧
        ((∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
            c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧
            ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i j) u ∈ φ ∧
              ZFSet.pair (ZFSet.pair (zfNat 0) u) k ∈ φ) ∨
         (∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
            c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧
            ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair i j) u ∈ φ ∧
              ZFSet.pair (ZFSet.pair (zfNat 1) u) k ∈ φ) ∨
         (∃ m ∈ n, ∃ g ∈ ran r, ZFSet.pair m g ∈ r ∧
            ∃ c₁ ∈ codedFormulas.{u}, ∃ k₁ ∈ ZFSet.omega.{u},
              c = ZFSet.pair (zfNat 2) c₁ ∧ ZFSet.pair c₁ m ∈ formDepth.{u} ∧
              ZFSet.pair c₁ k₁ ∈ g ∧ ZFSet.pair (ZFSet.pair (zfNat 2) k₁) k ∈ φ) ∨
         (∃ m ∈ n, ∃ g ∈ ran r, ZFSet.pair m g ∈ r ∧
            ∃ c₁ ∈ codedFormulas.{u}, ∃ k₁ ∈ ZFSet.omega.{u},
              c = ZFSet.pair (zfNat 4) c₁ ∧ ZFSet.pair c₁ m ∈ formDepth.{u} ∧
              ZFSet.pair c₁ k₁ ∈ g ∧ ZFSet.pair (ZFSet.pair (zfNat 4) k₁) k ∈ φ) ∨
         (∃ m₁ ∈ n, ∃ m₂ ∈ n, ∃ g₁ ∈ ran r, ∃ g₂ ∈ ran r,
            ZFSet.pair m₁ g₁ ∈ r ∧ ZFSet.pair m₂ g₂ ∈ r ∧
            ∃ c₁ ∈ codedFormulas.{u}, ∃ c₂ ∈ codedFormulas.{u},
            ∃ k₁ ∈ ZFSet.omega.{u}, ∃ k₂ ∈ ZFSet.omega.{u},
              c = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) ∧
              ZFSet.pair c₁ m₁ ∈ formDepth.{u} ∧ ZFSet.pair c₂ m₂ ∈ formDepth.{u} ∧
              ZFSet.pair c₁ k₁ ∈ g₁ ∧ ZFSet.pair c₂ k₂ ∈ g₂ ∧
              ∃ u ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair k₁ k₂) u ∈ φ ∧
                ZFSet.pair (ZFSet.pair (zfNat 3) u) k ∈ φ)))
      (ZFSet.prod codedFormulas.{u} ZFSet.omega.{u})
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  let codeMap := ZFSet.sUnion (ran seq)
  have hCodeM : codeMap ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hPairφIff : ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair a b) v ∈ φ ↔ v = apply φ (ZFSet.pair a b) := fun a ha b hb _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφF) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφF)
      ((dom_eq_of_isFunc hφF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩
  have hStage : ∀ d : ℕ, ∀ p : ZFSet.{u},
      p ∈ wfRec G (zfNat.{u} d) ↔
        ∃ ψ : ZFFormula, formDepthNat ψ = d ∧
          p = ZFSet.pair (codeFormula.{u} ψ) (encForm φ ψ) := by
    intro d; refine Nat.strong_induction_on d fun d ih p => ?_
    rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, c, k, rfl, hcC, hcd, hkW, hDisj⟩
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hcC
      have hdeq : formDepthNat ψ = d := zfNat_injective (pair_mem_formDepth.mp hcd).symm
      refine ⟨ψ, hdeq, congrArg (ZFSet.pair _) ?_⟩
      rcases hDisj with ⟨i, hiW, j, hjW, htag, u, huW, hu1, hu2⟩ |
        ⟨i, hiW, j, hjW, htag, u, huW, hu1, hu2⟩ |
        ⟨m, hmd, g, _, hmg, c₁, hc₁C, k₁, _, htag, _, hc₁k₁, hfk⟩ |
        ⟨m, hmd, g, _, hmg, c₁, hc₁C, k₁, _, htag, _, hc₁k₁, hfk⟩ |
        ⟨m₁, hm₁d, m₂, hm₂d, g₁, _, g₂, _, hm₁g₁, hm₂g₂, c₁, hc₁C, c₂, hc₂C, k₁, _, k₂, _,
          htag, _, _, hc₁k₁, hc₂k₂, u, huW, hu1, hu2⟩
      · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiW; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjW
        have hψ : ψ = .mem i' j' := codeFormula_injective htag; subst hψ
        have huEq := (hPairφIff _ hiW _ hjW _ huW).mp hu1
        exact (hPairφIff _ (zfNat_mem_omega 0) _ (huEq ▸ huW) _ hkW).mp (huEq ▸ hu2)
      · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hiW; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hjW
        have hψ : ψ = .eq i' j' := codeFormula_injective htag; subst hψ
        have huEq := (hPairφIff _ hiW _ hjW _ huW).mp hu1
        exact (hPairφIff _ (zfNat_mem_omega 1) _ (huEq ▸ huW) _ hkW).mp (huEq ▸ hu2)
      · obtain ⟨m', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega d))
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmg; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp hc₁C
        have hψ : ψ = .not χ := codeFormula_injective htag; subst hψ
        obtain ⟨χ', _, hp'⟩ := (ih m' ((zfNat_mem_zfNat_iff m' d).mp hmd) _).mp hc₁k₁
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
        rw [codeFormula_injective h1]
        exact (hPairφIff _ (zfNat_mem_omega 2) _ (encForm_mem hφF χ') _ hkW).mp hfk
      · obtain ⟨m', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hmd (zfNat_mem_omega d))
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmg; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp hc₁C
        have hψ : ψ = .ex χ := codeFormula_injective htag; subst hψ
        obtain ⟨χ', _, hp'⟩ := (ih m' ((zfNat_mem_zfNat_iff m' d).mp hmd) _).mp hc₁k₁
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
        rw [codeFormula_injective h1]
        exact (hPairφIff _ (zfNat_mem_omega 4) _ (encForm_mem hφF χ') _ hkW).mp hfk
      · obtain ⟨m₁', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm₁d (zfNat_mem_omega d))
        obtain ⟨m₂', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm₂d (zfNat_mem_omega d))
        obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp hm₁g₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp hm₂g₂; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨χ₁, rfl⟩ := mem_codedFormulas.mp hc₁C; obtain ⟨χ₂, rfl⟩ := mem_codedFormulas.mp hc₂C
        have hψ : ψ = .and χ₁ χ₂ := codeFormula_injective htag; subst hψ
        obtain ⟨η₁, _, hq1⟩ := (ih m₁' ((zfNat_mem_zfNat_iff m₁' d).mp hm₁d) _).mp hc₁k₁
        obtain ⟨e1, rfl⟩ := ZFSet.pair_inj.mp hq1
        obtain ⟨η₂, _, hq2⟩ := (ih m₂' ((zfNat_mem_zfNat_iff m₂' d).mp hm₂d) _).mp hc₂k₂
        obtain ⟨e2, rfl⟩ := ZFSet.pair_inj.mp hq2
        rw [codeFormula_injective e1, codeFormula_injective e2]
        have huEq := (hPairφIff _ (encForm_mem hφF η₁) _ (encForm_mem hφF η₂) _ huW).mp hu1
        exact (hPairφIff _ (zfNat_mem_omega 3) _ (huEq ▸ huW) _ hkW).mp (huEq ▸ hu2)
    · rintro ⟨ψ, hdeq, rfl⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨codeFormula_mem_codedFormulas ψ, encForm_mem hφF ψ⟩,
        codeFormula ψ, encForm φ ψ, rfl, codeFormula_mem_codedFormulas ψ,
        pair_mem_formDepth.mpr (congrArg zfNat hdeq.symm), encForm_mem hφF ψ, ?_⟩
      cases ψ with
      | mem i j =>
        left
        have huW := apply_mem_codomain hφF
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩)
        exact ⟨zfNat i, zfNat_mem_omega i, zfNat j, zfNat_mem_omega j, rfl, _, huW,
          (hPairφIff _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ huW).mpr rfl,
          (hPairφIff _ (zfNat_mem_omega 0) _ huW _ (encForm_mem hφF (.mem i j))).mpr rfl⟩
      | eq i j =>
        right; left
        have huW := apply_mem_codomain hφF
          (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩)
        exact ⟨zfNat i, zfNat_mem_omega i, zfNat j, zfNat_mem_omega j, rfl, _, huW,
          (hPairφIff _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ huW).mpr rfl,
          (hPairφIff _ (zfNat_mem_omega 1) _ huW _ (encForm_mem hφF (.eq i j))).mpr rfl⟩
      | not χ =>
        right; right; left
        have hmlt : formDepthNat χ < d := by simp only [formDepthNat] at hdeq; omega
        have hmMem : zfNat.{u} (formDepthNat χ) ∈ zfNat.{u} d := (zfNat_mem_zfNat_iff _ _).mpr hmlt
        exact ⟨zfNat (formDepthNat χ), hmMem, wfRec G (zfNat (formDepthNat χ)),
          mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hmMem, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, hmMem, rfl⟩, codeFormula χ, codeFormula_mem_codedFormulas χ,
          encForm φ χ, encForm_mem hφF χ, rfl, pair_mem_formDepth.mpr rfl,
          (ih _ hmlt _).mpr ⟨χ, rfl, rfl⟩,
          (hPairφIff _ (zfNat_mem_omega 2) _ (encForm_mem hφF χ) _
            (encForm_mem hφF (.not χ))).mpr rfl⟩
      | ex χ =>
        right; right; right; left
        have hmlt : formDepthNat χ < d := by simp only [formDepthNat] at hdeq; omega
        have hmMem : zfNat.{u} (formDepthNat χ) ∈ zfNat.{u} d := (zfNat_mem_zfNat_iff _ _).mpr hmlt
        exact ⟨zfNat (formDepthNat χ), hmMem, wfRec G (zfNat (formDepthNat χ)),
          mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hmMem, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, hmMem, rfl⟩, codeFormula χ, codeFormula_mem_codedFormulas χ,
          encForm φ χ, encForm_mem hφF χ, rfl, pair_mem_formDepth.mpr rfl,
          (ih _ hmlt _).mpr ⟨χ, rfl, rfl⟩,
          (hPairφIff _ (zfNat_mem_omega 4) _ (encForm_mem hφF χ) _
            (encForm_mem hφF (.ex χ))).mpr rfl⟩
      | and χ₁ χ₂ =>
        right; right; right; right
        have hm1lt : formDepthNat χ₁ < d := by simp only [formDepthNat] at hdeq; omega
        have hm2lt : formDepthNat χ₂ < d := by simp only [formDepthNat] at hdeq; omega
        have hm1Mem := (zfNat_mem_zfNat_iff (formDepthNat χ₁) d).mpr hm1lt
        have hm2Mem := (zfNat_mem_zfNat_iff (formDepthNat χ₂) d).mpr hm2lt
        have huW := apply_mem_codomain hφF
          (ZFSet.pair_mem_prod.mpr ⟨encForm_mem hφF χ₁, encForm_mem hφF χ₂⟩)
        exact ⟨_, hm1Mem, _, hm2Mem, _, mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hm1Mem, rfl⟩⟩,
          _, mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hm2Mem, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, hm1Mem, rfl⟩, mem_wfRecGraph.mpr ⟨_, hm2Mem, rfl⟩,
          codeFormula χ₁, codeFormula_mem_codedFormulas χ₁,
          codeFormula χ₂, codeFormula_mem_codedFormulas χ₂,
          encForm φ χ₁, encForm_mem hφF χ₁, encForm φ χ₂, encForm_mem hφF χ₂, rfl,
          pair_mem_formDepth.mpr rfl, pair_mem_formDepth.mpr rfl,
          (ih _ hm1lt _).mpr ⟨χ₁, rfl, rfl⟩, (ih _ hm2lt _).mpr ⟨χ₂, rfl, rfl⟩, _, huW,
          (hPairφIff _ (encForm_mem hφF χ₁) _ (encForm_mem hφF χ₂) _ huW).mpr rfl,
          (hPairφIff _ (zfNat_mem_omega 3) _ huW _ (encForm_mem hφF (.and χ₁ χ₂))).mpr rfl⟩
  have hCodeIff : ∀ p, p ∈ codeMap ↔
      ∃ ψ : ZFFormula, p = ZFSet.pair (codeFormula.{u} ψ) (encForm φ ψ) := by
    intro p; simp only [codeMap, ZFSet.mem_sUnion, mem_ran, seq, mem_wfRecGraph]
    constructor
    · rintro ⟨g, ⟨n, n', hn'W, hp⟩, hpg⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn'W
      obtain ⟨ψ, _, rfl⟩ := (hStage d p).mp hpg
      exact ⟨ψ, rfl⟩
    · rintro ⟨ψ, rfl⟩
      exact ⟨wfRec G (zfNat (formDepthNat ψ)),
        ⟨_, _, zfNat_mem_omega (formDepthNat ψ), rfl⟩,
        (hStage (formDepthNat ψ) _).mpr ⟨ψ, rfl, rfl⟩⟩
  refine ⟨codeMap, hCodeM, ⟨fun p hp => ?_, fun c hc => ?_⟩, fun c₁ _ c₂ _ k _ h1 h2 => ?_⟩
  · obtain ⟨ψ, rfl⟩ := (hCodeIff p).mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨codeFormula_mem_codedFormulas ψ, encForm_mem hφF ψ⟩
  · obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc
    refine ⟨encForm φ ψ, (hCodeIff _).mpr ⟨ψ, rfl⟩, fun k hk => ?_⟩
    obtain ⟨ψ', hp⟩ := (hCodeIff _).mp hk
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [codeFormula_injective h1]
  · obtain ⟨ψ₁, hp1⟩ := (hCodeIff _).mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨ψ₂, hp2⟩ := (hCodeIff _).mp h2; obtain ⟨rfl, heq⟩ := ZFSet.pair_inj.mp hp2
    rw [encForm_inj hφInj heq]

/-- `PureDelta0` step predicate for encoding finite sequences `s : n → μ` into `μ`. -/
private theorem pureDelta0_finSeqCodeStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=n, 2=r, 3=F, 4=μ, 5=φ`
      ∃ s v, ρ 0 = ZFSet.pair s v ∧ s ∈ ρ 3 ∧ v ∈ ρ 4 ∧ ZFSet.IsFunc (ρ 1) (ρ 4) s ∧
        ((ρ 1 = ∅ ∧ v = ∅) ∨
         (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ g ∈ ran (ρ 2), ZFSet.pair k g ∈ ρ 2 ∧
            ∃ s' ∈ ρ 3, ∃ v' ∈ ρ 4, ∃ a ∈ ρ 4,
              s = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k (ρ 4) s' ∧
              ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) v ∈ ρ 5))) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hInsPair (k a s' s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ s = insert (ZFSet.pair (ρ k) (ρ a)) (ρ s')) :=
    (PureDelta0.bex s ((PureDelta0.isPair (k + 1) (a + 1) 0).and
      (PureDelta0.isInsert 0 (s' + 1) (s + 1)))).of_iff fun ρ =>
        ⟨fun ⟨q, _, hq, hi⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hi; rw [← hq]; exact hi,
         fun h => ⟨ZFSet.pair (ρ k) (ρ a), h ▸ ZFSet.mem_insert _ _, rfl, h⟩⟩
  have hBase : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 3 = ∅ ∧ ρ 0 = ∅) :=
    (PureDelta0.isEmpty 3).and (PureDelta0.isEmpty 0)
  have hStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k ∈ ρ 3, ρ 3 = insert k k ∧ ∃ g ∈ ran (ρ 4), ZFSet.pair k g ∈ ρ 4 ∧
        ∃ s' ∈ ρ 5, ∃ v' ∈ ρ 6, ∃ a ∈ ρ 6,
          ρ 1 = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k (ρ 6) s' ∧
          ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) (ρ 0) ∈ ρ 7) :=
    PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 10
          ((hInsPair 4 0 2 6).and ((PureDelta0.isFunc 4 11 2).and
            ((PureDelta0.pair_mem 2 1 3).and (hPairφ 1 0 5 12))))))))))
  exact PureDelta0.bex_pair 0
    ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 6).and
      ((PureDelta0.isFunc 3 6 1).and (hBase.or hStep))))

private theorem pureDelta0_finSeqCodeFull :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s u, ρ 0 = ZFSet.pair s u ∧ ∃ n ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair n g ∈ ρ 2 ∧
        ∃ v ∈ ρ 3, ZFSet.pair s v ∈ g ∧ ZFSet.pair (ZFSet.pair n v) u ∈ ρ 4) :=
  PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex_ran 5
    ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 4 0 1).and
      ((PureDelta0.bex_pair_mem 9 ((PureDelta0.isPair 4 2 1).and (PureDelta0.eq 0 5))).of_iff
        fun ρ => ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 0), ρ 3, h, rfl, rfl⟩⟩))))))

/-- For every infinite cardinal `μ ∈ M`, `finSeqs μ` injects into `μ` inside `M`
(assuming `finSeqs μ ∈ M`). -/
theorem hasInjectionIn_finSeqs_card {μ : ZFSet.{u}} (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hFM : finSeqs μ ∈ M) :
    HasInjectionIn M (finSeqs μ) μ := by
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  have hφF := hφInj.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0μ : (∅ : ZFSet.{u}) ∈ μ := hWμ (zfNat_mem_omega 0)
  have hFμM : ZFSet.prod (finSeqs μ) μ ∈ M := TransitiveModel.prod_mem hFM hμM
  let l := [finSeqs μ, μ, φ]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_finSeqCodeStep hFμM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun p => ∃ s v, p = ZFSet.pair s v ∧ s ∈ finSeqs μ ∧ v ∈ μ ∧
      ZFSet.IsFunc n μ s ∧
      ((n = ∅ ∧ v = ∅) ∨
       (∃ k ∈ n, n = insert k k ∧ ∃ g ∈ ran r, ZFSet.pair k g ∈ r ∧
          ∃ s' ∈ finSeqs μ, ∃ v' ∈ μ, ∃ a ∈ μ,
            s = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k μ s' ∧
            ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) v ∈ φ))) (ZFSet.prod (finSeqs μ) μ)
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hPairφIff : ∀ a ∈ μ, ∀ b ∈ μ, ∀ v ∈ μ,
      ZFSet.pair (ZFSet.pair a b) v ∈ φ ↔ v = apply φ (ZFSet.pair a b) := fun a ha b hb _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφF) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφF)
      ((dom_eq_of_isFunc hφF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩
  have hStage : ∀ n : ℕ,
      (∀ p ∈ wfRec G (zfNat.{u} n),
        ∃ s v, p = ZFSet.pair s v ∧ ZFSet.IsFunc (zfNat.{u} n) μ s ∧ v ∈ μ) ∧
      (∀ s, ZFSet.IsFunc (zfNat.{u} n) μ s → ∃! v, ZFSet.pair s v ∈ wfRec G (zfNat.{u} n)) ∧
      (∀ s₁ s₂ v, ZFSet.pair s₁ v ∈ wfRec G (zfNat.{u} n) →
        ZFSet.pair s₂ v ∈ wfRec G (zfNat.{u} n) → s₁ = s₂) := by
    intro n; induction n with
    | zero =>
      have h0 : wfRec G (zfNat.{u} 0) = {ZFSet.pair ∅ ∅} := by
        rw [wfRec_eq]; ext p
        simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
        constructor
        · rintro ⟨_, s, v, rfl, _, _, hsF, ⟨_, rfl⟩ | ⟨k, hk, _⟩⟩
          · have hs0 : s = ∅ := by
              ext q; simp only [ZFSet.notMem_empty, iff_false]
              intro hq; obtain ⟨x, hx, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hq)
              exact ZFSet.notMem_empty _ hx
            rw [hs0]
          · exact (ZFSet.notMem_empty _ hk).elim
        · rintro rfl
          have h0F : ZFSet.IsFunc (∅ : ZFSet.{u}) μ ∅ :=
            ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨∅, zfNat_mem_omega 0, h0F⟩, h0μ⟩,
            ∅, ∅, rfl, mem_finSeqs.mpr ⟨∅, zfNat_mem_omega 0, h0F⟩, h0μ, h0F, Or.inl ⟨trivial, rfl⟩⟩
      rw [h0]
      refine ⟨fun p hp => ?_, fun s hsF => ?_, fun s₁ s₂ v h1 h2 => ?_⟩
      · rw [ZFSet.mem_singleton] at hp; subst hp
        exact ⟨∅, ∅, rfl, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun _ h => (ZFSet.notMem_empty _ h).elim⟩, h0μ⟩
      · have hs0 : s = ∅ := by
          ext q; simp only [ZFSet.notMem_empty, iff_false]
          intro hq; obtain ⟨x, hx, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hq)
          exact ZFSet.notMem_empty _ hx
        subst hs0
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
          fun v hv => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hv)).2⟩
      · rw [ZFSet.mem_singleton] at h1 h2
        exact (ZFSet.pair_inj.mp h1).1.trans (ZFSet.pair_inj.mp h2).1.symm
    | succ n ih =>
      have hStepIff : ∀ s v, ZFSet.pair s v ∈ wfRec G (zfNat.{u} (n + 1)) ↔
          ZFSet.IsFunc (zfNat.{u} (n + 1)) μ s ∧ v ∈ μ ∧
          ∃ s' v' a, s' ∈ finSeqs μ ∧ v' ∈ μ ∧ a ∈ μ ∧
            s = insert (ZFSet.pair (zfNat.{u} n) a) s' ∧ ZFSet.IsFunc (zfNat.{u} n) μ s' ∧
            ZFSet.pair s' v' ∈ wfRec G (zfNat.{u} n) ∧ v = apply φ (ZFSet.pair v' a) := by
        intro s v; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
        constructor
        · rintro ⟨_, s₁, v₁, hp, _, hvμ, hsF, ⟨h0, _⟩ |
            ⟨k, hkn, hkeq, g, _, hkg, s', hs'F, v', hv'μ, a, haμ, hsEq, hs'Func, hs'v', hφv⟩⟩
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hkn (zfNat_mem_omega (n + 1)))
            have hmn : m = n := Nat.succ.inj (zfNat_injective hkeq.symm)
            subst hmn
            obtain ⟨_, _, hkgp⟩ := mem_wfRecGraph.mp hkg
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hkgp
            exact ⟨hsF, hvμ, s', v', a, hs'F, hv'μ, haμ, hsEq, hs'Func, hs'v',
              (hPairφIff v' hv'μ a haμ v hvμ).mp hφv⟩
        · rintro ⟨hsF, hvμ, s', v', a, hs'F, hv'μ, haμ, hsEq, hs'Func, hs'v', rfl⟩
          have hsFin : s ∈ finSeqs μ := mem_finSeqs.mpr ⟨zfNat (n + 1), zfNat_mem_omega _, hsF⟩
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨hsFin, hvμ⟩, s, _, rfl, hsFin, hvμ, hsF,
            Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat n),
              mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
              mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩,
              s', hs'F, v', hv'μ, a, haμ, hsEq, hs'Func, hs'v',
              (hPairφIff v' hv'μ a haμ _ hvμ).mpr rfl⟩⟩
      refine ⟨fun p hp => ?_, fun s hsF => ?_, fun s₁ s₂ v h1 h2 => ?_⟩
      · rw [wfRec_eq] at hp
        obtain ⟨_, s, v, rfl, _, hvμ, hsF, _⟩ := ZFSet.mem_sep.mp hp
        exact ⟨s, v, rfl, hsF, hvμ⟩
      · let s' := restrict s (zfNat.{u} n)
        obtain ⟨a, hna, haUniq⟩ := hsF.2 (zfNat n) (ZFSet.mem_insert _ _)
        have haμ : a ∈ μ := (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
        have hs'Func : ZFSet.IsFunc (zfNat.{u} n) μ s' := by
          refine ⟨fun p hp => ?_, fun k hk => ?_⟩
          · obtain ⟨hps, j, hjn, w, rfl⟩ := mem_restrict.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨hjn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
          · obtain ⟨w, hkw, hwU⟩ := hsF.2 k (ZFSet.mem_insert_of_mem _ hk)
            exact ⟨w, mem_restrict.mpr ⟨hkw, k, hk, w, rfl⟩,
              fun w' hw' => hwU w' (mem_restrict.mp hw').1⟩
        have hsEq : s = insert (ZFSet.pair (zfNat.{u} n) a) s' := by
          ext p; rw [ZFSet.mem_insert_iff, mem_restrict]
          constructor
          · intro hps
            obtain ⟨k, hkn1, w, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
            rcases ZFSet.mem_insert_iff.mp hkn1 with rfl | hkn
            · exact Or.inl (congrArg (ZFSet.pair _) (haUniq w hps))
            · exact Or.inr ⟨hps, k, hkn, w, rfl⟩
          · rintro (rfl | ⟨hps, _⟩) <;> assumption
        obtain ⟨v', hv'mem, hv'uniq⟩ := ih.2.1 s' hs'Func
        have hv'μ : v' ∈ μ := by
          obtain ⟨_, _, hp, _, hv⟩ := ih.1 _ hv'mem
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp; exact hv
        have hvμ := apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨hv'μ, haμ⟩)
        refine ⟨apply φ (ZFSet.pair v' a), (hStepIff s _).mpr
          ⟨hsF, hvμ, s', v', a, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, hs'Func⟩,
            hv'μ, haμ, hsEq, hs'Func, hv'mem, rfl⟩, fun w hw => ?_⟩
        obtain ⟨_, _, s'', v'', a'', _, _, _, hsEq'', hs''Func, hs''v'', rfl⟩ :=
          (hStepIff s w).mp hw
        have haEq : a'' = a := haUniq a'' (hsEq'' ▸ ZFSet.mem_insert _ _)
        have hs'Eq : s'' = s' := by
          ext p; rw [mem_restrict]
          constructor
          · intro hp
            obtain ⟨k, hkn, u, _, rfl⟩ := ZFSet.mem_prod.mp (hs''Func.1 hp)
            exact ⟨hsEq'' ▸ ZFSet.mem_insert_of_mem _ hp, k, hkn, u, rfl⟩
          · rintro ⟨hps, k, hkn, u, rfl⟩
            rw [hsEq''] at hps
            rcases ZFSet.mem_insert_iff.mp hps with hp | hp
            · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hkn)).elim
            · exact hp
        subst hs'Eq; subst haEq; rw [hv'uniq v'' hs''v'']
      · obtain ⟨_, _, s₁', v₁', a₁, _, hv₁'μ, ha₁μ, hs₁Eq, _, h1', hveq1⟩ := (hStepIff s₁ v).mp h1
        obtain ⟨_, _, s₂', v₂', a₂, _, hv₂'μ, ha₂μ, hs₂Eq, _, h2', hveq2⟩ := (hStepIff s₂ v).mp h2
        have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hv₁'μ, ha₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hv₂'μ, ha₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [hs₁Eq, hs₂Eq, ih.2.2 s₁' s₂' v₁' h1' h2']
  let full := ZFSet.sep (fun p => ∃ s u, p = ZFSet.pair s u ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ ran seq, ZFSet.pair n g ∈ seq ∧
      ∃ v ∈ μ, ZFSet.pair s v ∈ g ∧ ZFSet.pair (ZFSet.pair n v) u ∈ φ) (ZFSet.prod (finSeqs μ) μ)
  have hFullM : full ∈ M := by
    have hD1 := pureDelta0_finSeqCodeFull.toDefinable1 (M := M) [ZFSet.omega, seq, μ, φ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hFμM
  refine ⟨full, hFullM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun s hsF => ?_⟩,
    fun s₁ _ s₂ _ u _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hsF
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨v, hvm, hvU⟩ := (hStage m).2.1 s hsFunc
    have hvμ : v ∈ μ := by
      obtain ⟨_, _, hp, _, hv⟩ := (hStage m).1 _ hvm
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp; exact hv
    have huμ := apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨hWμ hnW, hvμ⟩)
    refine ⟨apply φ (ZFSet.pair (zfNat m) v),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsF, huμ⟩, s, _, rfl, zfNat m, hnW,
        wfRec G (zfNat m), mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, hnW, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat m, hnW, rfl⟩, v, hvμ, hvm,
        pair_apply_mem (isFunction_of_isFunc hφF)
          ((dom_eq_of_isFunc hφF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hWμ hnW, hvμ⟩)⟩, fun u' hu' => ?_⟩
    obtain ⟨_, _, _, hp, n', hn'W, g', _, hn'g', v', _, hsv', hφu'⟩ := ZFSet.mem_sep.mp hu'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hn'W
    obtain ⟨_, _, hp', hsFunc', _⟩ := (hStage m').1 _ hsv'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hm'm : m' = m :=
      zfNat_injective ((dom_eq_of_isFunc hsFunc').symm.trans (dom_eq_of_isFunc hsFunc))
    subst hm'm; rw [hvU v' hsv'] at hφu'
    exact (apply_eq_of_mem (isFunction_of_isFunc hφF) hφu').symm
  · obtain ⟨_, _, _, hp1, n₁, hn₁W, g₁, _, hn₁g₁, v₁, hv₁μ, hs₁v₁, hφ1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, hn₂W, g₂, _, hn₂g₂, v₂, hv₂μ, hs₂v₂, hφ2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₁W, hv₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₂W, hv₂μ⟩)
      ((apply_eq_of_mem (isFunction_of_isFunc hφF) hφ1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hφF) hφ2).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨_, _, hgp1⟩ := mem_wfRecGraph.mp hn₁g₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp1
    obtain ⟨_, _, hgp2⟩ := mem_wfRecGraph.mp hn₂g₂; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁W
    exact (hStage m).2.2 s₁ s₂ v₁ hs₁v₁ hs₂v₂

/-- For any `A, B ∈ M`, an injection `A ↪ B` in `M` induces an injection `finSeqs A ↪ finSeqs B`
in `M` (assuming `finSeqs A, finSeqs B ∈ M`). -/
theorem hasInjectionIn_finSeqs_mono {A B : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M)
    (hFA : finSeqs A ∈ M) (hFB : finSeqs B ∈ M) (hinj : HasInjectionIn M A B) :
    HasInjectionIn M (finSeqs A) (finSeqs B) := by
  obtain ⟨e, heM, heInj⟩ := hinj
  have heF := heInj.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let f := ZFSet.sep (fun p => ∃ s t, p = ZFSet.pair s t ∧
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s ∧ ZFSet.IsFunc n B t ∧
      ∀ k ∈ n, ∀ a ∈ A, ZFSet.pair k a ∈ s → ∃ b ∈ B, ZFSet.pair a b ∈ e ∧ ZFSet.pair k b ∈ t)
    (ZFSet.prod (finSeqs A) (finSeqs B))
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s t, ρ 0 = ZFSet.pair s t ∧ ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) s ∧
          ZFSet.IsFunc n (ρ 3) t ∧
          ∀ k ∈ n, ∀ a ∈ ρ 2, ZFSet.pair k a ∈ s →
            ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 4 ∧ ZFSet.pair k b ∈ t) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 3
        ((PureDelta0.isFunc 0 5 2).and ((PureDelta0.isFunc 0 6 1).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A, B, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFA hFB)
  refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun s hsF => ?_⟩,
    fun s₁ _ s₂ _ t _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hsF
    let t := ZFSet.sep (fun q => ∃ k b, q = ZFSet.pair k b ∧
        ∃ a ∈ A, ZFSet.pair k a ∈ s ∧ ZFSet.pair a b ∈ e) (ZFSet.prod n B)
    have htFunc : ZFSet.IsFunc n B t := by
      refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun k hk => ?_⟩
      obtain ⟨a, hka, haU⟩ := hsFunc.2 k hk
      have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).2
      obtain ⟨b, hab, hbU⟩ := heF.2 a haA
      have hbB : b ∈ B := (ZFSet.pair_mem_prod.mp (heF.1 hab)).2
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hbB⟩, k, b, rfl, a, haA, hka, hab⟩,
        fun b' hb' => ?_⟩
      obtain ⟨_, _, _, hp, a', _, hka', ha'b'⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [haU a' hka'] at ha'b'
      exact hbU b' ha'b'
    have htF : t ∈ finSeqs B := mem_finSeqs.mpr ⟨n, hnW, htFunc⟩
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsF, htF⟩, s, t, rfl, n, hnW, hsFunc,
        htFunc, fun k hk a haA hka => ?_⟩, fun t' ht' => ?_⟩
    · obtain ⟨b, hab, _⟩ := heF.2 a haA
      have hbB : b ∈ B := (ZFSet.pair_mem_prod.mp (heF.1 hab)).2
      exact ⟨b, hbB, hab, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hbB⟩, k, b, rfl, a, haA, hka, hab⟩⟩
    · obtain ⟨_, _, _, hp, n', _, hsFunc', ht'Func, hMap⟩ := ZFSet.mem_sep.mp ht'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hneq : n' = n := (dom_eq_of_isFunc hsFunc').symm.trans (dom_eq_of_isFunc hsFunc)
      subst hneq
      ext q
      constructor
      · intro hq
        obtain ⟨k, hkn, b', _, rfl⟩ := ZFSet.mem_prod.mp (ht'Func.1 hq)
        obtain ⟨a, hka, _⟩ := hsFunc.2 k hkn
        have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).2
        obtain ⟨b, hbB, hab, hkb⟩ := hMap k hkn a haA hka
        have hbeq : b' = b := (isFunction_of_isFunc ht'Func).2 k b' b hq hkb
        exact hbeq ▸ ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hkn, hbB⟩, k, b, rfl, a, haA, hka, hab⟩
      · intro hq
        obtain ⟨_, k, b, rfl, a, haA, hka, hab⟩ := ZFSet.mem_sep.mp hq
        have hkn := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).1
        obtain ⟨b', _, hab', hkb'⟩ := hMap k hkn a haA hka
        have hbeq : b = b' := (isFunction_of_isFunc heF).2 a b b' hab hab'
        exact hbeq ▸ hkb'
  · obtain ⟨_, _, _, hp1, n₁, _, hs₁F, htF1, hMap1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, _, hs₂F, htF2, hMap2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hneq : n₁ = n₂ := (dom_eq_of_isFunc htF1).symm.trans (dom_eq_of_isFunc htF2)
    subst hneq
    ext q
    constructor
    · intro hq
      obtain ⟨k, hkn, a₁, ha₁A, rfl⟩ := ZFSet.mem_prod.mp (hs₁F.1 hq)
      obtain ⟨b₁, _, ha₁b₁, hkb₁⟩ := hMap1 k hkn a₁ ha₁A hq
      obtain ⟨a₂, hka₂, _⟩ := hs₂F.2 k hkn
      have ha₂A : a₂ ∈ A := (ZFSet.pair_mem_prod.mp (hs₂F.1 hka₂)).2
      obtain ⟨b₂, _, ha₂b₂, hkb₂⟩ := hMap2 k hkn a₂ ha₂A hka₂
      have hbeq : b₁ = b₂ := (isFunction_of_isFunc htF1).2 k b₁ b₂ hkb₁ hkb₂
      have haeq : a₁ = a₂ := heInj.apply_inj ha₁A ha₂A
        ((apply_eq_of_mem (isFunction_of_isFunc heF) ha₁b₁).trans
          (hbeq ▸ (apply_eq_of_mem (isFunction_of_isFunc heF) ha₂b₂).symm))
      exact haeq ▸ hka₂
    · intro hq
      obtain ⟨k, hkn, a₂, ha₂A, rfl⟩ := ZFSet.mem_prod.mp (hs₂F.1 hq)
      obtain ⟨b₂, _, ha₂b₂, hkb₂⟩ := hMap2 k hkn a₂ ha₂A hq
      obtain ⟨a₁, hka₁, _⟩ := hs₁F.2 k hkn
      have ha₁A : a₁ ∈ A := (ZFSet.pair_mem_prod.mp (hs₁F.1 hka₁)).2
      obtain ⟨b₁, _, ha₁b₁, hkb₁⟩ := hMap1 k hkn a₁ ha₁A hka₁
      have hbeq : b₁ = b₂ := (isFunction_of_isFunc htF1).2 k b₁ b₂ hkb₁ hkb₂
      have haeq : a₁ = a₂ := heInj.apply_inj ha₁A ha₂A
        ((apply_eq_of_mem (isFunction_of_isFunc heF) ha₁b₁).trans
          (hbeq ▸ (apply_eq_of_mem (isFunction_of_isFunc heF) ha₂b₂).symm))
      exact haeq ▸ hka₁

/-! ### Internal Skolem Hull and Internal Mostowski Collapse -/

/-- Helper: under `SatisfiesAxLProp M`, `finSeqs A` and `satRel A` lie in `M` for every `A ∈ M`. -/
theorem finSeqs_and_satRel_mem (hAx : SatisfiesAxLProp M) {A : ZFSet.{u}} (hAM : A ∈ M) :
    finSeqs A ∈ M ∧ satRel A ∈ M := by
  obtain ⟨_, _, w, _, rfl, C, _, hIsC, _, _, _, _, _, _, hFinEx, hSatEx, _⟩ := hAx
  have hCEq : C = codedFormulas.{u} := (isCodedFormulas_iff TransitiveModel.trans
    TransitiveModel.omega_mem (fun _ hx _ hy => TransitiveModel.upair_mem hx hy)
    (fun _ hx => TransitiveModel.sUnion_mem hx)).mp hIsC
  subst hCEq
  obtain ⟨F, hFM, hFin⟩ := hFinEx A hAM
  have hFeq : F = finSeqs A := isFinSeqs_iff.mp hFin
  subst hFeq
  obtain ⟨S, hSM, hSat⟩ := hSatEx A hAM (finSeqs A) hFM (isFinSeqs_iff.mpr rfl)
  exact ⟨hFM, isSatRel_iff.mp hSat ▸ hSM⟩

/-- One-step Skolem hull inside `(A, R)` (with `F = finSeqs A`, `S = satRel A`):
adds to `Y` every `R`-least witness `x ∈ A` of an existential formula with parameters in `Y`. -/
def skolemStep (A R F S Y : ZFSet.{u}) : ZFSet.{u} :=
  Y ∪ ZFSet.sep (fun x =>
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Y) ∧
      (∃ s' ∈ F, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ S) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ F, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ S)) A

private theorem pureDelta0_skolemStep_elem :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=A, 2=R, 3=F, 4=S, 5=Y, 6=C, 7=w`
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ ρ 5) ∧
        (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
        (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
          ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
  PureDelta0.bex 6 (PureDelta0.bex 4
    ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
      ((PureDelta0.bex 5 ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
       (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
        (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
          (PureDelta0.pair_mem 3 0 8).not)))))))

theorem skolemStep_mem (hAx : SatisfiesAxLProp M) {A R Y : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hYM : Y ∈ M) :
    skolemStep A R (finSeqs A) (satRel A) Y ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFM, hSM⟩ := finSeqs_and_satRel_mem hAx hAM
  have hD1 := pureDelta0_skolemStep_elem.toDefinable1 (M := M)
    [A, R, finSeqs A, satRel A, Y, codedFormulas, ZFSet.omega] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.union_mem hYM
    (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hAM)

/-- Iteration step for `skolemHull`: for `X ⊆ A`, `H_0 = X` and `H_{n+1} = skolemStep H_n`. -/
def skolemRecStep (A R F S X : ZFSet.{u}) (k r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x =>
    (k = ∅ ∧ x ∈ X) ∨
    (∃ m ∈ k, k = insert m m ∧ ∃ Y ∈ ran r, ZFSet.pair m Y ∈ r ∧
      (x ∈ Y ∨
       (∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
         (∃ s' ∈ F, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ S) ∧
         (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
           ∀ s' ∈ F, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ S))))) A

/-- The `ω`-step Skolem hull `skolemHull A R X = ⋃_{n ∈ ω} H_n` inside `(A, R)`. -/
def skolemHull (A R X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ran (wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}))

private theorem pureDelta0_skolemRecStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=k, 2=r, 3=A, 4=R, 5=F, 6=S, 7=X, 8=C, 9=w`
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
  let shift : ℕ → ℕ
    | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
  exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        ((PureDelta0.mem 2 0).or (pureDelta0_skolemStep_elem.reindex shift))))))

theorem skolemRecStep_wfRec_zero {A R X : ZFSet.{u}} (hXA : X ⊆ A) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} 0) = X := by
  rw [wfRec_eq]; ext x
  simp only [skolemRecStep, ZFSet.mem_sep, zfNat]
  constructor
  · rintro ⟨_, ⟨_, hxX⟩ | ⟨m, hm, _⟩⟩
    · exact hxX
    · exact (ZFSet.notMem_empty _ hm).elim
  · intro hxX; exact ⟨hXA hxX, Or.inl ⟨trivial, hxX⟩⟩

theorem skolemRecStep_wfRec_succ {A R X : ZFSet.{u}} (n : ℕ) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} (n + 1)) =
      skolemStep A R (finSeqs A) (satRel A)
        (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) := by
  have hSubA : ∀ k : ℕ, wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} k) ⊆ A := by
    intro k; rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
  rw [wfRec_eq]; ext x
  simp only [skolemRecStep, skolemStep, ZFSet.mem_sep, ZFSet.mem_union]
  constructor
  · rintro ⟨hxA, ⟨h0, _⟩ | ⟨m, hmn, hmeq, Y, _, hmY, hOr⟩⟩
    · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hmn (zfNat_mem_omega (n + 1)))
      have hkn : k = n := Nat.succ.inj (zfNat_injective hmeq.symm)
      subst hkn
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases hOr with hxY | hWit
      · exact Or.inl hxY
      · exact Or.inr ⟨hxA, hWit⟩
  · rintro (hxY | ⟨hxA, hWit⟩)
    · refine ⟨hSubA n hxY, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, _,
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, Or.inl hxY⟩⟩
    · refine ⟨hxA, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, _,
        mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, Or.inr hWit⟩⟩

theorem skolemHull_mem_iff {A R X x : ZFSet.{u}} :
    x ∈ skolemHull A R X ↔
      ∃ n : ℕ, x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
  simp only [skolemHull, ZFSet.mem_sUnion, mem_ran, mem_wfRecGraph]
  constructor
  · rintro ⟨Y, ⟨k, k', hk'W, hp⟩, hxY⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'W
    exact ⟨n, hxY⟩
  · rintro ⟨n, hx⟩
    exact ⟨_, ⟨_, _, zfNat_mem_omega n, rfl⟩, hx⟩

theorem skolemHull_stage_mono {A R X : ZFSet.{u}} {m n : ℕ} (hmn : m ≤ n) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} m) ⊆
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) := by
  induction hmn with
  | refl => exact fun _ h => h
  | step _ ih =>
    intro x hx
    rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union]
    exact Or.inl (ih hx)

theorem skolemHull_mem (hAx : SatisfiesAxLProp M) {A R X : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) :
    skolemHull A R X ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFM, hSM⟩ := finSeqs_and_satRel_mem hAx hAM
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas, ZFSet.omega]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemRecStep hAM l hl
  exact TransitiveModel.sUnion_mem (ran_mem (wfRecGraph_mem hGM hGDef hW))

theorem skolemHull_subset_base {A R X : ZFSet.{u}} (hXA : X ⊆ A) : X ⊆ skolemHull A R X :=
  fun _ hx => skolemHull_mem_iff.mpr ⟨0, (skolemRecStep_wfRec_zero hXA).symm ▸ hx⟩

theorem skolemHull_subset_ambient {A R X : ZFSet.{u}} : skolemHull A R X ⊆ A := by
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  rw [wfRec_eq] at hxn; exact (ZFSet.mem_sep.mp hxn).1

theorem skolemStep_mono {A R F S Y₁ Y₂ : ZFSet.{u}} (h : Y₁ ⊆ Y₂) :
    skolemStep A R F S Y₁ ⊆ skolemStep A R F S Y₂ := by
  intro x hx
  simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx ⊢
  rcases hx with hx | ⟨hxA, c, hc, s, hs, hRange, hEx, hMin⟩
  · exact Or.inl (h hx)
  · refine Or.inr ⟨hxA, c, hc, s, hs, fun p hp => ?_, hEx, hMin⟩
    obtain ⟨k, v, hpEq, hv⟩ := hRange p hp
    exact ⟨k, v, hpEq, h hv⟩

theorem skolemHull_mono {A R X₁ X₂ : ZFSet.{u}} (hX₁A : X₁ ⊆ A) (hX₂A : X₂ ⊆ A)
    (h : X₁ ⊆ X₂) : skolemHull A R X₁ ⊆ skolemHull A R X₂ := by
  have hStage : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₁) (zfNat.{u} n) ⊆
        wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₂) (zfNat.{u} n) := by
    intro n; induction n with
    | zero => rw [skolemRecStep_wfRec_zero hX₁A, skolemRecStep_wfRec_zero hX₂A]; exact h
    | succ n ih =>
      rw [skolemRecStep_wfRec_succ, skolemRecStep_wfRec_succ]
      exact skolemStep_mono ih
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  exact skolemHull_mem_iff.mpr ⟨n, hStage n hxn⟩

/-- Every finite sequence with values in `skolemHull A R X` has all its values in a single
finite stage `H_N`. -/
theorem skolemHull_finSeq_bounded {A R X s : ZFSet.{u}}
    {n : ℕ} (hsF : ZFSet.IsFunc (zfNat.{u} n) (skolemHull A R X) s) :
    ∃ N : ℕ, ∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧
      v ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} N) := by
  induction n generalizing s with
  | zero =>
    refine ⟨0, fun p hp => ?_⟩
    obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    exact (ZFSet.notMem_empty _ hk).elim
  | succ n ih =>
    let s' := restrict s (zfNat.{u} n)
    have hs'F : ZFSet.IsFunc (zfNat.{u} n) (skolemHull A R X) s' := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨hps, j, hjn, v, rfl⟩ := mem_restrict.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hjn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
      · obtain ⟨v, hkv, hvU⟩ := hsF.2 k (ZFSet.mem_insert_of_mem _ hk)
        exact ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
          fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
    obtain ⟨N₁, hN₁⟩ := ih hs'F
    obtain ⟨a, hna, haU⟩ := hsF.2 (zfNat n) (ZFSet.mem_insert _ _)
    obtain ⟨N₂, hN₂⟩ := skolemHull_mem_iff.mp (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
    refine ⟨max N₁ N₂, fun p hp => ?_⟩
    obtain ⟨k, hkn1, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
    rcases ZFSet.mem_insert_iff.mp hkn1 with rfl | hkn
    · rw [haU v hp]
      exact ⟨zfNat n, a, rfl, skolemHull_stage_mono (le_max_right N₁ N₂) hN₂⟩
    · obtain ⟨k', v', hp', hv'⟩ := hN₁ _ (mem_restrict.mpr ⟨hp, k, hkn, v, rfl⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨k, v, rfl, skolemHull_stage_mono (le_max_left N₁ N₂) hv'⟩

/-- Directed union continuity of `skolemHull`: if `{X_i | i ∈ I}` is a nonempty directed family
of subsets of `A`, then `skolemHull A R (⋃_i X_i) = ⋃_i skolemHull A R (X_i)`. -/
theorem skolemHull_directed_union {A R : ZFSet.{u}} {ι : Type*} [Nonempty ι]
    (X : ι → ZFSet.{u}) (hXA : ∀ i, X i ⊆ A)
    (hDir : ∀ i j : ι, ∃ k : ι, X i ⊆ X k ∧ X j ⊆ X k)
    {U : ZFSet.{u}} (hU : ∀ x, x ∈ U ↔ ∃ i : ι, x ∈ X i) :
    ∀ x, x ∈ skolemHull A R U ↔ ∃ i : ι, x ∈ skolemHull A R (X i) := by
  have hUA : U ⊆ A := fun x hx => let ⟨i, hxi⟩ := (hU x).mp hx; hXA i hxi
  have hStage : ∀ n : ℕ, ∀ x,
      x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) U) (zfNat.{u} n) →
        ∃ i : ι, x ∈ skolemHull A R (X i) := by
    intro n; induction n with
    | zero =>
      intro x hx
      rw [skolemRecStep_wfRec_zero hUA] at hx
      obtain ⟨i, hxi⟩ := (hU x).mp hx
      exact ⟨i, skolemHull_subset_base (hXA i) hxi⟩
    | succ n ih =>
      intro x hx
      rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx
      rcases hx with hx | ⟨hxA, c, hcC, s, hsF, hRange, hEx, hMin⟩
      · exact ih x hx
      · obtain ⟨len, hlenW, hsFunc⟩ := mem_finSeqs.mp hsF
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hlenW
        have hAll : ∃ i : ι, ∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ skolemHull A R (X i) := by
          clear hEx hMin hsF
          induction m generalizing s with
          | zero =>
            obtain ⟨i₀⟩ := ‹Nonempty ι›
            refine ⟨i₀, fun p hp => ?_⟩
            obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            exact (ZFSet.notMem_empty _ hk).elim
          | succ m ihm =>
            let s' := restrict s (zfNat.{u} m)
            have hs'F : ZFSet.IsFunc (zfNat.{u} m) A s' := by
              refine ⟨fun p hp => ?_, fun k hk => ?_⟩
              · obtain ⟨hps, j, hjm, v, rfl⟩ := mem_restrict.mp hp
                exact ZFSet.pair_mem_prod.mpr ⟨hjm, (ZFSet.pair_mem_prod.mp (hsFunc.1 hps)).2⟩
              · obtain ⟨v, hkv, hvU⟩ := hsFunc.2 k (ZFSet.mem_insert_of_mem _ hk)
                exact ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
                  fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
            have hRange' : ∀ p ∈ s', ∃ k v, p = ZFSet.pair k v ∧
                v ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) U) (zfNat.{u} n) :=
              fun p hp => hRange p (mem_restrict.mp hp).1
            obtain ⟨i₁, hi₁⟩ := ihm s' hRange' (zfNat_mem_omega m) hs'F
            obtain ⟨a, hma, haU⟩ := hsFunc.2 (zfNat m) (ZFSet.mem_insert _ _)
            obtain ⟨_, _, hp', haStage⟩ := hRange _ hma
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨i₂, hi₂⟩ := ih a haStage
            obtain ⟨i, h1i, h2i⟩ := hDir i₁ i₂
            refine ⟨i, fun p hp => ?_⟩
            obtain ⟨k, hkm1, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            rcases ZFSet.mem_insert_iff.mp hkm1 with rfl | hkm
            · rw [haU v hp]
              exact ⟨zfNat m, a, rfl, skolemHull_mono (hXA i₂) (hXA i) h2i hi₂⟩
            · obtain ⟨k', v', hp'', hv'⟩ := hi₁ _ (mem_restrict.mpr ⟨hp, k, hkm, v, rfl⟩)
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
              exact ⟨k, v, rfl, skolemHull_mono (hXA i₁) (hXA i) h1i hv'⟩
        obtain ⟨i, hi⟩ := hAll
        have hsH : ZFSet.IsFunc (zfNat.{u} m) (skolemHull A R (X i)) s :=
          ⟨fun p hp => by
            obtain ⟨k, hkm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
            obtain ⟨_, _, hp', hv⟩ := hi (ZFSet.pair k v) hp
            obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            exact ZFSet.pair_mem_prod.mpr ⟨hkm, hv⟩, hsFunc.2⟩
        obtain ⟨N, hN⟩ := skolemHull_finSeq_bounded hsH
        refine ⟨i, skolemHull_mem_iff.mpr ⟨N + 1, ?_⟩⟩
        rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        exact Or.inr ⟨hxA, c, hcC, s, hsF, hN, hEx, hMin⟩
  intro x; constructor
  · intro hx; obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx; exact hStage n x hxn
  · rintro ⟨i, hxi⟩
    exact skolemHull_mono (hXA i) hUA (fun z hz => (hU z).mpr ⟨i, hz⟩) hxi

/-- **Tarski–Vaught Test for `skolemHull`**: if `R` is a strict well-order on `A` and `X ⊆ A`,
then `skolemHull A R X` is an elementary substructure of `A` for all `ZFFormula`s. -/
theorem skolemHull_realize_iff {A R X : ZFSet.{u}} (hWO : IsStrictWellOrder A R)
    (φ : ZFFormula) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ skolemHull A R X) →
      (Realize { z : ZFSet.{u} | z ∈ skolemHull A R X } φ ρ ↔
        Realize { z : ZFSet.{u} | z ∈ A } φ ρ) := by
  induction φ with
  | mem i j => intro _ _; rfl
  | eq i j => intro _ _; rfl
  | not ψ ih => intro ρ hρ; exact not_congr (ih ρ hρ)
  | and ψ₁ ψ₂ ih₁ ih₂ => intro ρ hρ; exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex ψ ih =>
    intro ρ hρ
    simp only [Realize, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, haH, hreal⟩
      exact ⟨a, skolemHull_subset_ambient haH, (ih _ (fun i => by
        cases i with | zero => exact haH | succ i => exact hρ i)).mp hreal⟩
    · rintro ⟨a₀, ha₀A, hreal₀⟩
      let m := ψ.freeBound
      let l : List ZFSet.{u} := List.ofFn (fun i : Fin m => ρ i.val)
      have hlH : ∀ z ∈ l, z ∈ skolemHull A R X := fun z hz => by
        obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hz; exact hρ i.val
      have hlA : ∀ z ∈ l, z ∈ A := fun z hz => skolemHull_subset_ambient (hlH z hz)
      -- Build the finite sequence `s : m → skolemHull A R X` with `s(i) = ρ i`.
      let s := ZFSet.sep (fun p => ∃ i : Fin m, p = ZFSet.pair (zfNat.{u} i.val) (ρ i.val))
        (ZFSet.prod (zfNat.{u} m) (skolemHull A R X))
      have hsH : ZFSet.IsFunc (zfNat.{u} m) (skolemHull A R X) s := by
        refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun k hk => ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega m))
        have hi : i < m := (zfNat_mem_zfNat_iff i m).mp hk
        refine ⟨ρ i, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hρ i⟩, ⟨i, hi⟩, rfl⟩,
          fun v hv => ?_⟩
        obtain ⟨_, j, hp⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [zfNat_injective h1]
      have hsA : ZFSet.IsFunc (zfNat.{u} m) A s :=
        ⟨fun p hp => by
          obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsH.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hk, skolemHull_subset_ambient hv⟩, hsH.2⟩
      have hsFin : s ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsA⟩
      have hEnvEq : ∀ i < m, envOfFinSeq s i = ρ i := fun i hi => by
        have him : zfNat.{u} i ∈ zfNat.{u} m := (zfNat_mem_zfNat_iff i m).mpr hi
        have hmem : ZFSet.pair (zfNat.{u} i) (ρ i) ∈ s :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨him, hρ i⟩, ⟨i, hi⟩, rfl⟩
        unfold envOfFinSeq
        rw [dom_eq_of_isFunc hsA]
        split_ifs
        exact apply_eq_of_mem (isFunction_of_isFunc hsA) hmem
      have hCongr : ∀ a, Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a (envOfFinSeq s)) ↔
          Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a ρ) := fun a =>
        realize_congr fun i hi => by
          cases i with
          | zero => rfl
          | succ i => exact hEnvEq i (by omega)
      -- Pick the `R`-least `a ∈ A` satisfying `ψ` with `envCons a (envOfFinSeq s)`.
      let W : Set { x : ZFSet.{u} // x ∈ A } :=
        { a | Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a.val (envOfFinSeq s)) }
      have hWne : W.Nonempty := ⟨⟨a₀, ha₀A⟩, (hCongr a₀).mpr hreal₀⟩
      let aSub := hWO.2.2.2.2.min W hWne
      let a := aSub.val
      have haA : a ∈ A := aSub.property
      have haReal : Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons a (envOfFinSeq s)) :=
        hWO.2.2.2.2.min_mem W hWne
      have haMin : ∀ x' ∈ A, Realize { z : ZFSet.{u} | z ∈ A } ψ (envCons x' (envOfFinSeq s)) →
          ZFSet.pair x' a ∉ R := fun x' hx'A hreal' =>
        hWO.2.2.2.2.not_lt_min W (x := ⟨x', hx'A⟩) hreal'
      obtain ⟨N, hN⟩ := skolemHull_finSeq_bounded hsH
      have haH : a ∈ skolemHull A R X := by
        refine skolemHull_mem_iff.mpr ⟨N + 1, ?_⟩
        rw [skolemRecStep_wfRec_succ, skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
        have hcs := consFinSeq_isConsFinSeq haA (zfNat_mem_omega m) hsA
        have hcsFin : consFinSeq a s ∈ finSeqs A := by
          obtain ⟨n', hn'W, _, hcsF, _, _⟩ := hcs
          obtain ⟨k', rfl⟩ := mem_omega_iff.mp hn'W
          exact mem_finSeqs.mpr ⟨zfNat (k' + 1), zfNat_mem_omega (k' + 1), hcsF⟩
        refine Or.inr ⟨haA, codeFormula ψ, codeFormula_mem_codedFormulas ψ, s, hsFin, hN,
          ⟨consFinSeq a s, hcsFin, hcs, (pair_mem_satRel hcsFin).mpr
            (by rw [envOfFinSeq_consFinSeq haA (zfNat_mem_omega m) hsA]; exact haReal)⟩,
          fun x' hx'A hx'a s' hs'Fin hcs' hsat' => ?_⟩
        have hs'Eq := isConsFinSeq_unique hcs'; subst hs'Eq
        have hreal' := (pair_mem_satRel hs'Fin).mp hsat'
        rw [envOfFinSeq_consFinSeq hx'A (zfNat_mem_omega m) hsA] at hreal'
        exact haMin x' hx'A hreal' hx'a
      refine ⟨a, haH, (ih _ (fun i => by
        cases i with | zero => exact haH | succ i => exact hρ i)).mpr ((hCongr a).mp haReal)⟩

/-- If `A` is transitive and `R` is a strict well-order on `A`, then `skolemHull A R X` is
extensional (when `X ⊆ A`). -/
theorem skolemHull_isExtensionalIn {A R X : ZFSet.{u}} (hTrans : ZFSet.IsTransitive A)
    (hWO : IsStrictWellOrder A R) :
    IsExtensionalIn { z : ZFSet.{u} | z ∈ skolemHull A R X } := by
  intro x hx y hy hiff
  have hxA : x ∈ A := skolemHull_subset_ambient hx
  have hyA : y ∈ A := skolemHull_subset_ambient hy
  -- Formula `∃ z, (z ∈ x ∧ z ∉ y) ∨ (z ∈ y ∧ z ∉ x)` is false in `H`, hence false in `A`.
  let diffForm : ZFFormula :=
    ZFFormula.ex
      (((ZFFormula.mem 0 1).and (ZFFormula.not (ZFFormula.mem 0 2))).or
        ((ZFFormula.mem 0 2).and (ZFFormula.not (ZFFormula.mem 0 1))))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | _ => y
  have hρ : ∀ i, ρ i ∈ skolemHull A R X := fun i => by cases i <;> assumption
  have hNotH : ¬ Realize { z : ZFSet.{u} | z ∈ skolemHull A R X } diffForm ρ := by
    simp only [diffForm, realize_ex, realize_or, realize_and, realize_not, realize_mem,
      envCons_zero, envCons_succ, ρ, not_exists, not_and, Set.mem_ofPred_eq]
    intro z hzH hOr
    rcases hOr with ⟨hzx, hzy⟩ | ⟨hzy, hzx⟩
    · exact hzy ((hiff z hzH).mp hzx)
    · exact hzx ((hiff z hzH).mpr hzy)
  have hNotA : ¬ Realize { z : ZFSet.{u} | z ∈ A } diffForm ρ :=
    fun h => hNotH ((skolemHull_realize_iff hWO diffForm ρ hρ).mpr h)
  ext z
  by_contra hne
  apply hNotA
  simp only [diffForm, realize_ex, realize_or, realize_and, realize_not, realize_mem,
    envCons_zero, envCons_succ, ρ, Set.mem_ofPred_eq]
  by_cases hzx : z ∈ x
  · exact ⟨z, hTrans x hxA hzx, Or.inl ⟨hzx, fun hzy => hne (iff_of_true hzx hzy)⟩⟩
  · have hzy : z ∈ y := by tauto
    exact ⟨z, hTrans y hyA hzy, Or.inr ⟨hzy, hzx⟩⟩

/-- `PureDelta0` predicate encoding that `v₀` is the code of a Skolem witness `(c, s)` for `x`
over `dom g` via `φ, γ, δ` (`0=v₀, 1=x, 2=g, 3=A, 4=R, 5=F, 6=S, 7=C, 8=w, 9=μ, 10=Fμ,
11=φ, 12=γ, 13=δ`). -/
private theorem pureDelta0_skolemWitnessCode :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
        (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ ρ 2) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) (ρ 1) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 1) ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ ρ 2 ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) (ρ 0) ∈ ρ 11) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hRange := PureDelta0.ball 0 (PureDelta0.bex_pair 0
    (PureDelta0.bex 14 (PureDelta0.pair_mem 1 0 8)))
  have hEx := PureDelta0.bex 7 ((pureDelta0_isConsFinSeq 11 6 4 1 0).and
    (PureDelta0.pair_mem 2 0 9))
  have hMin := PureDelta0.ball 5 ((PureDelta0.pair_mem 0 4 7).imp
    (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 12 7 1 2 0).imp
      (PureDelta0.pair_mem 3 0 10).not)))
  have hMap := PureDelta0.bex 12 ((PureDelta0.isFunc 0 8 3).and ((PureDelta0.isFunc 0 14 1).and
    (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 16 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4))))))))
  have hCode := PureDelta0.bex 11 ((PureDelta0.pair_mem 2 0 15).and
    (PureDelta0.bex 13 (hMap.and
      (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 18).and (hPairφ 2 0 5 16))))))
  exact PureDelta0.bex 7 (PureDelta0.bex 6 (hRange.and (hEx.and (hMin.and hCode))))

/-- Step predicate for the canonical `ω`-recursion producing injections `e_n : H_n ↪ μ`. -/
private theorem pureDelta0_skolemInjStep :
    -- `0=p, 1=n, 2=r, 3=A, 4=R, 5=F, 6=S, 7=C, 8=w, 9=μ, 10=Fμ, 11=φ, 12=γ, 13=δ, 14=e₀`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x v, ρ 0 = ZFSet.pair x v ∧ x ∈ ρ 3 ∧ v ∈ ρ 9 ∧
        ((ρ 1 = ∅ ∧ ZFSet.pair x v ∈ ρ 14) ∨
         (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ g ∈ ran (ρ 2), ZFSet.pair m g ∈ ρ 2 ∧
            ((∃ u ∈ ρ 9, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair ∅ u) v ∈ ρ 11) ∨
             ((∀ u ∈ ρ 9, ZFSet.pair x u ∉ g) ∧
              ∃ v₀ ∈ ρ 9, ZFSet.pair (ZFSet.pair (zfNat 1) v₀) v ∈ ρ 11 ∧
                (∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
                  (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ ρ 11) ∧
      ∀ v₁ ∈ v₀, ¬ (∃ c ∈ ρ 7, ∃ s ∈ ρ 5,
        (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g) ∧
        (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
        (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
          ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6) ∧
        ∃ kc ∈ ρ 9, ZFSet.pair c kc ∈ ρ 12 ∧ ∃ t ∈ ρ 10,
          (∃ k ∈ ρ 8, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 9) t ∧
            ∀ j ∈ k, ∀ y ∈ ρ 3, ZFSet.pair j y ∈ s →
              ∃ u ∈ ρ 9, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 9, ZFSet.pair t kt ∈ ρ 13 ∧ ZFSet.pair (ZFSet.pair kc kt) v₁ ∈ ρ 11)))))) := by
  have hPair0 (u v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair ∅ (ρ u)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi
      ((PureDelta0.bex_pair 1 ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 (u + 4)))).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, ⟨a, b, hq, ha, hb⟩, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq ha hb hw
            rw [hq, ha, hb, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair ∅ (ρ u), ρ v, h, ⟨∅, ρ u, rfl, rfl, rfl⟩, rfl⟩⟩
  have hPair1 (v0 v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (zfNat 1) (ρ v0)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi
      ((PureDelta0.bex_pair 1
        ((PureDelta0.bex 1 ((PureDelta0.isEmpty 0).and (PureDelta0.isSucc 0 2))).and
          (PureDelta0.eq 0 (v0 + 4)))).and (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, ⟨a, b, hq, ⟨z, _, hz, ha⟩, hb⟩, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hz ha hb hw
          rw [hq, ha, hz, hb, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (zfNat 1) (ρ v0), ρ v, h,
           ⟨zfNat 1, ρ v0, rfl, ⟨∅, ZFSet.mem_insert _ _, rfl, rfl⟩, rfl⟩, rfl⟩⟩
  -- Inside `bex_pair 0` (+2), `bex 3` (+1), `bex_ran 5` (+1), `bex 13` (`v₀ ∈ μ`, +1):
  -- `0=v₀, 1=g, 2=m, 3=v, 4=x, 5=p, 6=n, 7=r, 8=A, 9=R, 10=F, 11=S, 12=C, 13=w, 14=μ, ...`
  let sh0 : ℕ → ℕ
    | 0 => 0 | 1 => 4 | 2 => 1 | 3 => 8 | 4 => 9 | 5 => 10 | 6 => 11
    | 7 => 12 | 8 => 13 | 9 => 14 | 10 => 15 | 11 => 16 | 12 => 17 | _ => 18
  let sh1 : ℕ → ℕ
    | 0 => 0 | 1 => 5 | 2 => 2 | 3 => 9 | 4 => 10 | 5 => 11 | 6 => 12
    | 7 => 13 | 8 => 14 | 9 => 15 | 10 => 16 | 11 => 17 | 12 => 18 | _ => 19
  have hOld := PureDelta0.bex 13 ((PureDelta0.pair_mem 4 0 1).and (hPair0 0 3 16))
  have hNew := (PureDelta0.ball 13 (PureDelta0.pair_mem 4 0 1).not).and
    (PureDelta0.bex 13 ((hPair1 0 3 16).and
      ((pureDelta0_skolemWitnessCode.reindex sh0).and
        (PureDelta0.ball 0 (pureDelta0_skolemWitnessCode.reindex sh1).not))))
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 11).and
    (((PureDelta0.isEmpty 3).and (PureDelta0.pair_mem 1 0 16)).or
      (PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (hOld.or hNew))))))))

/-- Helper: given an injection `e : Y ↪ μ` and `φ, γ, δ`, the canonical witness-code predicate
`SkolemWitnessCode` yields a unique `R`-least witness `x` per code `v₀`. -/
private theorem skolemWitnessCode_inj {A R μ φ γ δ g : ZFSet.{u}}
    (hWO : IsStrictWellOrder A R)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δ)
    (hgInj : IsInjection (dom g) μ g)
    {x₁ x₂ v₀ : ZFSet.{u}} (hx₁A : x₁ ∈ A) (hx₂A : x₂ ∈ A)
    (h1 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x₁ s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x₁ ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ)
    (h2 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x₂ s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x₂ ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ) :
    x₁ = x₂ := by
  obtain ⟨c₁, hc₁, s₁, _, hR1, ⟨s₁', hs₁'F, hcs1, hsat1⟩, hMin1,
    kc₁, hkc₁, hc1k, t₁, ht₁, ⟨k₁, _, hs1F, ht1F, hmap1⟩, kt₁, hkt₁, ht1k, hφ1⟩ := h1
  obtain ⟨c₂, hc₂, s₂, _, hR2, ⟨s₂', hs₂'F, hcs2, hsat2⟩, hMin2,
    kc₂, hkc₂, hc2k, t₂, ht₂, ⟨k₂, _, hs2F, ht2F, hmap2⟩, kt₂, hkt₂, ht2k, hφ2⟩ := h2
  have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hkc₁, hkt₁⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hkc₂, hkt₂⟩)
    ((apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ1).trans
      (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ2).symm)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  have hceq : c₁ = c₂ :=
    hγInj.2 c₁ hc₁ c₂ hc₂ kc₁ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hc1k)).2 hc1k hc2k
  subst hceq
  have hteq : t₁ = t₂ := hδInj.2 t₁ ht₁ t₂ ht₂ kt₁ hkt₁ ht1k ht2k
  subst hteq
  have hkeq : k₁ = k₂ := (dom_eq_of_isFunc ht1F).symm.trans (dom_eq_of_isFunc ht2F)
  subst hkeq
  have hseq : s₁ = s₂ := by
    ext p
    have hdir : ∀ sA sB : ZFSet.{u}, ZFSet.IsFunc k₁ A sA → ZFSet.IsFunc k₁ A sB →
        (∀ j ∈ k₁, ∀ y ∈ A, ZFSet.pair j y ∈ sA →
          ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        (∀ j ∈ k₁, ∀ y ∈ A, ZFSet.pair j y ∈ sB →
          ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        ∀ q ∈ sA, q ∈ sB := by
      intro sA sB hFA hFB hmA hmB q hq
      obtain ⟨j, hj, y₁, hy₁A, rfl⟩ := ZFSet.mem_prod.mp (hFA.1 hq)
      obtain ⟨u₁, hu₁μ, hy₁u₁, hju₁⟩ := hmA j hj y₁ hy₁A hq
      obtain ⟨y₂, hjy₂, _⟩ := hFB.2 j hj
      have hy₂A : y₂ ∈ A := (ZFSet.pair_mem_prod.mp (hFB.1 hjy₂)).2
      obtain ⟨u₂, hu₂μ, hy₂u₂, hju₂⟩ := hmB j hj y₂ hy₂A hjy₂
      have hueq : u₁ = u₂ := (isFunction_of_isFunc ht1F).2 j u₁ u₂ hju₁ hju₂
      subst hueq
      have hyeq : y₁ = y₂ := hgInj.2 y₁ (mem_dom.mpr ⟨u₁, hy₁u₁⟩) y₂ (mem_dom.mpr ⟨u₁, hy₂u₂⟩)
        u₁ hu₁μ hy₁u₁ hy₂u₂
      exact hyeq ▸ hjy₂
    exact ⟨hdir s₁ s₂ hs1F hs2F hmap1 hmap2 p, hdir s₂ s₁ hs2F hs1F hmap2 hmap1 p⟩
  subst hseq
  rcases hWO.2.2.2.1 x₁ hx₁A x₂ hx₂A with hlt | heq | hgt
  · exact (hMin2 x₁ hx₁A hlt s₁' hs₁'F hcs1 hsat1).elim
  · exact heq
  · exact (hMin1 x₂ hx₂A hgt s₂' hs₂'F hcs2 hsat2).elim

/-- `PureDelta0` predicate for combining the stage injections `e_n : H_n ↪ μ` into `H ↪ μ`. -/
private theorem pureDelta0_skolemInjFull :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=w, 2=seq, 3=μ, 4=φ`
      ∃ x v, ρ 0 = ZFSet.pair x v ∧
        ∃ n ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair n g ∈ ρ 2 ∧
        ∃ u ∈ ρ 3, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair n u) v ∈ ρ 4 ∧
        ∀ n' ∈ n, ∀ g' ∈ ran (ρ 2), ZFSet.pair n' g' ∈ ρ 2 →
          ∀ u' ∈ ρ 3, ZFSet.pair x u' ∉ g') := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex_ran 5
    ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.bex 7
      ((PureDelta0.pair_mem 4 0 1).and ((hPairφ 2 0 3 9).and
        (PureDelta0.ball 2 (PureDelta0.ball_ran 8
          ((PureDelta0.pair_mem 1 0 9).imp
            (PureDelta0.ball 10 (PureDelta0.pair_mem 7 0 1).not))))))))))

/-- Step function for the canonical `ω`-recursion producing injections `e_n : H_n ↪ μ`. -/
private def skolemInjRecStep (A R μ φ γ δ e₀ : ZFSet.{u}) (n r : ZFSet.{u}) : ZFSet.{u} :=
  let WPred (g x v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧ x ∈ A ∧ v ∈ μ ∧
    ((n = ∅ ∧ ZFSet.pair x v ∈ e₀) ∨
     (∃ m ∈ n, n = insert m m ∧ ∃ g ∈ ran r, ZFSet.pair m g ∈ r ∧
        ((∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair ∅ u) v ∈ φ) ∨
         ((∀ u ∈ μ, ZFSet.pair x u ∉ g) ∧
          ∃ v₀ ∈ μ, ZFSet.pair (ZFSet.pair (zfNat 1) v₀) v ∈ φ ∧
            WPred g x v₀ ∧ ∀ v₁ ∈ v₀, ¬ WPred g x v₁))))) (ZFSet.prod A μ)

/-- Inductive stage invariant for `skolemInjRecStep`: stage `n` is an injection `H_n ↪ μ`. -/
private theorem skolemInjRecStep_stage {A R X μ φ γ δ e₀ : ZFSet.{u}}
    (hXA : X ⊆ A) (hWO : IsStrictWellOrder A R) (hμOrd : ZFSet.IsOrdinal μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δ)
    (he₀Inj : IsInjection X μ e₀) (n : ℕ) :
    IsInjection (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) μ
      (wfRec (skolemInjRecStep A R μ φ γ δ e₀) (zfNat.{u} n)) := by
  let G := skolemInjRecStep A R μ φ γ δ e₀
  let WPred (g x v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ j y, p = ZFSet.pair j y ∧ ∃ u ∈ μ, ZFSet.pair y u ∈ g) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega A x' s s' → ZFSet.pair c s' ∉ satRel A) ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ y ∈ A, ZFSet.pair j y ∈ s →
            ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δ ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  have h0μ : (∅ : ZFSet.{u}) ∈ μ := hWμ (zfNat_mem_omega 0)
  have h1μ : zfNat.{u} 1 ∈ μ := hWμ (zfNat_mem_omega 1)
  have hPairφIff : ∀ a ∈ μ, ∀ b ∈ μ, ∀ v ∈ μ,
      ZFSet.pair (ZFSet.pair a b) v ∈ φ ↔ v = apply φ (ZFSet.pair a b) := fun a ha b hb _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφInj.1)
      ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩
  induction n with
  | zero =>
    rw [skolemRecStep_wfRec_zero hXA]
    have hG0 : wfRec G (zfNat.{u} 0) = e₀ := by
      rw [wfRec_eq]; ext p
      simp only [G, skolemInjRecStep, ZFSet.mem_sep, zfNat]
      constructor
      · rintro ⟨_, x, v, rfl, _, _, ⟨_, hxv⟩ | ⟨m, hm, _⟩⟩
        · exact hxv
        · exact (ZFSet.notMem_empty _ hm).elim
      · intro hp
        obtain ⟨x, hxX, v, hvμ, rfl⟩ := ZFSet.mem_prod.mp (he₀Inj.1.1 hp)
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hXA hxX, hvμ⟩, x, v, rfl, hXA hxX, hvμ,
          Or.inl ⟨trivial, hp⟩⟩
    rw [hG0]; exact he₀Inj
  | succ n ih =>
    let Hn := wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)
    let g := wfRec G (zfNat.{u} n)
    have hdomg : dom g = Hn := dom_eq_of_isFunc ih.1
    have hHnA : Hn ⊆ A := fun x hx => skolemHull_subset_ambient (skolemHull_mem_iff.mpr ⟨n, hx⟩)
    have hStepIff : ∀ x v, ZFSet.pair x v ∈ wfRec G (zfNat.{u} (n + 1)) ↔
        x ∈ A ∧ v ∈ μ ∧
        ((∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ v = apply φ (ZFSet.pair ∅ u)) ∨
         ((∀ u ∈ μ, ZFSet.pair x u ∉ g) ∧
          ∃ v₀ ∈ μ, v = apply φ (ZFSet.pair (zfNat 1) v₀) ∧
            WPred g x v₀ ∧ ∀ v₁ ∈ v₀, ¬ WPred g x v₁)) := by
      intro x v; rw [wfRec_eq]; simp only [G, skolemInjRecStep, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, x₁, v₁, hp, hxA, hvμ, ⟨h0, _⟩ | ⟨m, hmn, hmeq, g', _, hmg', hOr⟩⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hmn (zfNat_mem_omega (n + 1)))
          have hkn : k = n := Nat.succ.inj (zfNat_injective hmeq.symm); subst hkn
          obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hmg'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
          refine ⟨hxA, hvμ, ?_⟩
          rcases hOr with ⟨u, huμ, hxu, hφv⟩ | ⟨hNot, v₀, hv₀μ, hφv, hW0, hMin⟩
          · exact Or.inl ⟨u, huμ, hxu, (hPairφIff ∅ h0μ u huμ v hvμ).mp hφv⟩
          · exact Or.inr ⟨hNot, v₀, hv₀μ, (hPairφIff _ h1μ v₀ hv₀μ v hvμ).mp hφv, hW0, hMin⟩
      · rintro ⟨hxA, hvμ, hOr⟩
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨hxA, hvμ⟩, x, v, rfl, hxA, hvμ,
          Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, g,
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩, ?_⟩⟩
        rcases hOr with ⟨u, huμ, hxu, rfl⟩ | ⟨hNot, v₀, hv₀μ, rfl, hW0, hMin⟩
        · exact Or.inl ⟨u, huμ, hxu, (hPairφIff ∅ h0μ u huμ _ hvμ).mpr rfl⟩
        · exact Or.inr ⟨hNot, v₀, hv₀μ, (hPairφIff _ h1μ v₀ hv₀μ _ hvμ).mpr rfl, hW0, hMin⟩
    rw [skolemRecStep_wfRec_succ]
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
    · rw [wfRec_eq] at hp
      have hp' := hp; rw [skolemInjRecStep] at hp'
      obtain ⟨_, x, v, rfl, hxA, hvμ, _⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨_, _, hOr⟩ := (hStepIff x v).mp (by rw [wfRec_eq]; exact hp)
      refine ZFSet.pair_mem_prod.mpr ⟨?_, hvμ⟩
      rw [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
      rcases hOr with ⟨u, _, hxu, _⟩ | ⟨_, v₀, _, _, ⟨c, hcC, s, hsF, hR, hEx, hMin, _⟩, _⟩
      · exact Or.inl (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).1
      · refine Or.inr ⟨hxA, c, hcC, s, hsF, fun q hq => ?_, hEx, hMin⟩
        obtain ⟨j, y, hqEq, u, _, hyu⟩ := hR q hq
        exact ⟨j, y, hqEq, (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).1⟩
    · by_cases hxHn : x ∈ Hn
      · obtain ⟨u, hxu, huU⟩ := ih.1.2 x hxHn
        have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).2
        have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨h0μ, huμ⟩)
        refine ⟨apply φ (ZFSet.pair ∅ u),
          (hStepIff x _).mpr ⟨hHnA hxHn, hvμ, Or.inl ⟨u, huμ, hxu, rfl⟩⟩, fun v' hv' => ?_⟩
        obtain ⟨_, _, ⟨u', _, hxu', rfl⟩ | ⟨hNot, _⟩⟩ := (hStepIff x v').mp hv'
        · rw [huU u' hxu']
        · exact (hNot u huμ hxu).elim
      · rw [skolemStep, ZFSet.mem_union, ZFSet.mem_sep] at hx
        rcases hx with hx' | ⟨hxA, c, hcC, s, hsF, hRange, hEx, hMin⟩
        · exact (hxHn hx').elim
        · obtain ⟨k, hkW, hsFunc⟩ := mem_finSeqs.mp hsF
          let t := ZFSet.sep (fun q => ∃ j u, q = ZFSet.pair j u ∧
              ∃ y ∈ A, ZFSet.pair j y ∈ s ∧ ZFSet.pair y u ∈ g) (ZFSet.prod k μ)
          have htFunc : ZFSet.IsFunc k μ t := by
            refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun j hj => ?_⟩
            obtain ⟨y, hjy, hyU⟩ := hsFunc.2 j hj
            obtain ⟨_, _, hp', hyHn⟩ := hRange _ hjy; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
            obtain ⟨u, hyu, huU⟩ := ih.1.2 y hyHn
            have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2
            refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩,
              j, u, rfl, y, hHnA hyHn, hjy, hyu⟩, fun u' hu' => ?_⟩
            obtain ⟨_, _, _, hp, y', _, hjy', hy'u'⟩ := ZFSet.mem_sep.mp hu'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            rw [hyU y' hjy'] at hy'u'; exact huU u' hy'u'
          obtain ⟨kc, hckc, _⟩ := hγInj.1.2 c hcC
          have hkcμ : kc ∈ μ := hWμ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hckc)).2
          have htFin : t ∈ finSeqs μ := mem_finSeqs.mpr ⟨k, hkW, htFunc⟩
          obtain ⟨kt, htkt, _⟩ := hδInj.1.2 t htFin
          have hktμ : kt ∈ μ := (ZFSet.pair_mem_prod.mp (hδInj.1.1 htkt)).2
          have hv₀Mem := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)
          have hWex : { v₀ | v₀ ∈ μ ∧ WPred g x v₀ }.Nonempty := by
            refine ⟨apply φ (ZFSet.pair kc kt), hv₀Mem, c, hcC, s, hsF, fun q hq => ?_,
              hEx, hMin, kc, hkcμ, hckc, t, htFin,
              ⟨k, hkW, hsFunc, htFunc, fun j hj y hyA hjy => ?_⟩, kt, hktμ, htkt,
              pair_apply_mem (isFunction_of_isFunc hφInj.1)
                ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)⟩
            · obtain ⟨j, y, hqEq, hyHn⟩ := hRange q hq
              obtain ⟨u, hyu, _⟩ := ih.1.2 y hyHn
              exact ⟨j, y, hqEq, u, (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2, hyu⟩
            · obtain ⟨_, _, hp', hyHn⟩ := hRange _ hjy; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
              obtain ⟨u, hyu, _⟩ := ih.1.2 y hyHn
              have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ih.1.1 hyu)).2
              exact ⟨u, huμ, hyu, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩, j, u, rfl, y, hyA, hjy, hyu⟩⟩
          let v₀ := ZFSet.mem_wf.min _ hWex
          obtain ⟨hv₀μ, hWv₀⟩ := ZFSet.mem_wf.min_mem _ hWex
          have hMinv₀ : ∀ v₁ ∈ v₀, ¬ WPred g x v₁ := fun v₁ hv₁ hW1 =>
            ZFSet.mem_wf.not_lt_min { v₀ | v₀ ∈ μ ∧ WPred g x v₀ }
              ⟨hμOrd.isTransitive _ hv₀μ hv₁, hW1⟩ hv₁
          have hNotg : ∀ u ∈ μ, ZFSet.pair x u ∉ g :=
            fun u _ hxu => hxHn (ZFSet.pair_mem_prod.mp (ih.1.1 hxu)).1
          have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀μ⟩)
          refine ⟨apply φ (ZFSet.pair (zfNat 1) v₀),
            (hStepIff x _).mpr ⟨hxA, hvμ, Or.inr ⟨hNotg, v₀, hv₀μ, rfl, hWv₀, hMinv₀⟩⟩,
            fun v' hv' => ?_⟩
          obtain ⟨_, _, ⟨u, huμ, hxu, _⟩ | ⟨_, v₀', hv₀'μ, rfl, hWv₀', hMinv₀'⟩⟩ :=
            (hStepIff x v').mp hv'
          · exact (hNotg u huμ hxu).elim
          · have hv0eq : v₀' = v₀ := by
              rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hv₀'μ) (hμOrd.mem hv₀μ) with
                hlt | heq | hgt
              · exact (hMinv₀ v₀' hlt hWv₀').elim
              · exact heq
              · exact (hMinv₀' v₀ hgt hWv₀).elim
            rw [hv0eq]
    · obtain ⟨hx₁A, _, hOr1⟩ := (hStepIff x₁ v).mp h1
      obtain ⟨hx₂A, _, hOr2⟩ := (hStepIff x₂ v).mp h2
      rcases hOr1 with ⟨u₁, hu₁μ, hx₁u₁, hveq1⟩ | ⟨_, v₀₁, hv₀₁μ, hveq1, hW1, _⟩ <;>
      rcases hOr2 with ⟨u₂, hu₂μ, hx₂u₂, hveq2⟩ | ⟨_, v₀₂, hv₀₂μ, hveq2, hW2, _⟩
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ih.2 x₁ (ZFSet.pair_mem_prod.mp (ih.1.1 hx₁u₁)).1
          x₂ (ZFSet.pair_mem_prod.mp (ih.1.1 hx₂u₂)).1 u₁ hu₁μ hx₁u₁ hx₂u₂
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₂μ⟩) (hveq1.symm.trans hveq2)
        have h01 : (∅ : ZFSet.{u}) = insert ∅ ∅ := (ZFSet.pair_inj.mp hp).1
        have hmem : (∅ : ZFSet.{u}) ∈ insert ∅ ∅ := ZFSet.mem_insert ∅ ∅
        rw [← h01] at hmem; exact (ZFSet.notMem_empty ∅ hmem).elim
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h0μ, hu₂μ⟩) (hveq1.symm.trans hveq2)
        have h01 : (∅ : ZFSet.{u}) = insert ∅ ∅ := (ZFSet.pair_inj.mp hp).1.symm
        have hmem : (∅ : ZFSet.{u}) ∈ insert ∅ ∅ := ZFSet.mem_insert ∅ ∅
        rw [← h01] at hmem; exact (ZFSet.notMem_empty ∅ hmem).elim
      · have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨h1μ, hv₀₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
        exact skolemWitnessCode_inj hWO hφInj hγInj hδInj (hdomg.symm ▸ ih)
          hx₁A hx₂A hW1 hW2

/-- **Cardinality of `skolemHull` inside `M`**: if `X ⊆ A` injects into an infinite cardinal `μ`
inside `M` and `(A, R)` is strictly well-ordered, then `skolemHull A R X` also injects into `μ`
inside `M`. -/
theorem hasInjectionIn_skolemHull (hAx : SatisfiesAxLProp M) {A R X μ : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) (hXM : X ∈ M) (hXA : X ⊆ A) (hWO : IsStrictWellOrder A R)
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hXμ : HasInjectionIn M X μ) :
    HasInjectionIn M (skolemHull A R X) μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFM, hSM⟩ := finSeqs_and_satRel_mem hAx hAM
  obtain ⟨hFμM, _⟩ := finSeqs_and_satRel_mem hAx hμM
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  obtain ⟨γ, hγM, hγInj⟩ := hasInjectionIn_codedFormulas_omega hAx
  obtain ⟨δ, hδM, hδInj⟩ := hasInjectionIn_finSeqs_card hμM hμCard hWμ hFμM
  obtain ⟨e₀, he₀M, he₀Inj⟩ := hXμ
  have hAμM : ZFSet.prod A μ ∈ M := TransitiveModel.prod_mem hAM hμM
  let l := [A, R, finSeqs A, satRel A, codedFormulas, ZFSet.omega, μ, finSeqs μ, φ, γ, δ, e₀]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemInjStep hAμM l hl
  let G := skolemInjRecStep A R μ φ γ δ e₀
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hStage : ∀ n : ℕ,
      IsInjection (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) μ
        (wfRec G (zfNat.{u} n)) :=
    skolemInjRecStep_stage hXA hWO hμCard.1 hWμ hφInj hγInj hδInj he₀Inj
  let H := skolemHull A R X
  have hHM : H ∈ M := skolemHull_mem hAx hAM hRM hXM
  let full := ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ ran seq, ZFSet.pair n g ∈ seq ∧
      ∃ u ∈ μ, ZFSet.pair x u ∈ g ∧ ZFSet.pair (ZFSet.pair n u) v ∈ φ ∧
      ∀ n' ∈ n, ∀ g' ∈ ran seq, ZFSet.pair n' g' ∈ seq → ∀ u' ∈ μ, ZFSet.pair x u' ∉ g')
    (ZFSet.prod H μ)
  have hFullM : full ∈ M := by
    have hD1 := pureDelta0_skolemInjFull.toDefinable1 (M := M) [ZFSet.omega, seq, μ, φ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHM hμM)
  refine ⟨full, hFullM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hxH => ?_⟩,
    fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
  · have hne : { n : ℕ |
        x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) }.Nonempty :=
      skolemHull_mem_iff.mp hxH
    classical
    let m := Nat.find hne
    have hmMem : x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} m) :=
      Nat.find_spec hne
    obtain ⟨u, hxu, huU⟩ := (hStage m).1.2 x hmMem
    have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hxu)).2
    have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hWμ (zfNat_mem_omega m), huμ⟩)
    refine ⟨apply φ (ZFSet.pair (zfNat m) u), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxH, hvμ⟩, x, _, rfl, zfNat m, zfNat_mem_omega m,
        wfRec G (zfNat m),
        mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩, u, huμ, hxu,
        pair_apply_mem (isFunction_of_isFunc hφInj.1) ((dom_eq_of_isFunc hφInj.1).symm ▸
          ZFSet.pair_mem_prod.mpr ⟨hWμ (zfNat_mem_omega m), huμ⟩),
        fun n' hn' g' _ hn'g' u' _ hxu' => ?_⟩, fun v' hv' => ?_⟩
    · obtain ⟨m', rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hn' (zfNat_mem_omega m))
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      exact Nat.find_min hne ((zfNat_mem_zfNat_iff m' m).mp hn')
        (ZFSet.pair_mem_prod.mp ((hStage m').1.1 hxu')).1
    · obtain ⟨_, _, _, hp, n', hn'W, g', _, hn'g', u', _, hxu', hφv', hMin'⟩ :=
        ZFSet.mem_sep.mp hv'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      obtain ⟨m', rfl⟩ := mem_omega_iff.mp hn'W
      have hm'm : m' = m := by
        rcases lt_trichotomy m' m with hlt | heq | hgt
        · exact (Nat.find_min hne hlt (ZFSet.pair_mem_prod.mp ((hStage m').1.1 hxu')).1).elim
        · exact heq
        · exact (hMin' (zfNat m) ((zfNat_mem_zfNat_iff m m').mpr hgt) (wfRec G (zfNat m))
            (mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩⟩)
            (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩) u huμ hxu).elim
      subst hm'm; rw [huU u' hxu'] at hφv'
      exact (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφv').symm
  · obtain ⟨_, _, _, hp1, n₁, hn₁W, g₁, _, hn₁g₁, u₁, hu₁μ, hx₁u₁, hφ1, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, hn₂W, g₂, _, hn₂g₂, u₂, hu₂μ, hx₂u₂, hφ2, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hp := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₁W, hu₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₂W, hu₂μ⟩)
      ((apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ2).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hgp1⟩ := mem_wfRecGraph.mp hn₁g₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp1
    obtain ⟨_, _, hgp2⟩ := mem_wfRecGraph.mp hn₂g₂; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁W
    exact (hStage m).2 x₁ (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hx₁u₁)).1
      x₂ (ZFSet.pair_mem_prod.mp ((hStage m).1.1 hx₂u₂)).1 u₁ hu₁μ hx₁u₁ hx₂u₂

/-! ### Internal Mostowski Collapse and Condensation for Skolem Hulls -/

/-- The Mostowski collapse function on `H` as an internal `ZFSet` graph via `wfRecGraph`. -/
def mostowskiCollapseGraph (H : ZFSet.{u}) : ZFSet.{u} :=
  wfRecGraph (fun _ r => ran (restrict r H)) H

theorem wfRec_collapseStep_eq (H x : ZFSet.{u}) :
    wfRec (fun _ r => ran (restrict r H)) x = mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x := by
  refine ZFSet.mem_wf.induction (C := fun x =>
      wfRec (fun _ r => ran (restrict r H)) x = mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x)
    x fun x ih => ?_
  rw [wfRec_eq]
  ext z
  rw [mem_mostowskiCollapse]
  simp only [mem_ran, mem_restrict, mem_wfRecGraph, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, ⟨y', hy'x, hp⟩, _, hyH, _, hp2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ⟨y, hyH, hy'x, (ih y hy'x).symm⟩
  · rintro ⟨y, hyH, hyx, rfl⟩
    exact ⟨y, ⟨y, hyx, congrArg (ZFSet.pair y) (ih y hyx).symm⟩, y, hyH,
      mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y, rfl⟩

theorem mostowskiCollapseGraph_mem {H : ZFSet.{u}} (hHM : H ∈ M) :
    mostowskiCollapseGraph H ∈ M := by
  have hStepM : ∀ x ∈ M, ∀ r ∈ M, ran (restrict r H) ∈ M :=
    fun _ _ _ hr => ran_mem (restrict_mem hr hHM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=r, 2=y, 3=H`
      (∀ v ∈ ρ 2, ∃ u ∈ ρ 3, ZFSet.pair u v ∈ ρ 1) ∧
      (∀ v ∈ ran (ρ 1), ∀ u ∈ ρ 3, ZFSet.pair u v ∈ ρ 1 → v ∈ ρ 2)) :=
    (PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.pair_mem 0 1 3))).and
      (PureDelta0.ball_ran 1 (PureDelta0.ball 4
        ((PureDelta0.pair_mem 0 1 3).imp (PureDelta0.mem 1 4))))
  have hD3 := hRaw.toDefinable3 (M := M) [H] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ hHM)
  have hDef : Definable3 M (fun _ r y => y = ran (restrict r H)) :=
    hD3.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      constructor
      · rintro ⟨h1, h2⟩; ext v
        rw [mem_ran]
        constructor
        · intro hv; obtain ⟨u, huH, huv⟩ := h1 v hv
          exact ⟨u, mem_restrict.mpr ⟨huv, u, huH, v, rfl⟩⟩
        · rintro ⟨u, hu⟩
          obtain ⟨huv, u', hu'H, v', hp⟩ := mem_restrict.mp hu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact h2 v (mem_ran.mpr ⟨u, huv⟩) u hu'H huv
      · intro h; rw [h]
        refine ⟨fun v hv => ?_, fun v _ u huH huv => ?_⟩
        · obtain ⟨u, hu⟩ := mem_ran.mp hv
          obtain ⟨huv, u', hu'H, v', hp⟩ := mem_restrict.mp hu
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact ⟨u, hu'H, huv⟩
        · exact mem_ran.mpr ⟨u, mem_restrict.mpr ⟨huv, u, huH, v, rfl⟩⟩
  exact wfRecGraph_mem hStepM hDef hHM

/-- If `T ⊆ H` is transitive, then `mostowskiCollapse { z | z ∈ H }` fixes every element of `T`. -/
theorem mostowskiCollapse_eq_self_of_transitive {H T : ZFSet.{u}}
    (hTH : T ⊆ H) (hTrans : ZFSet.IsTransitive T) :
    ∀ x ∈ T, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = x := by
  intro x
  refine ZFSet.mem_wf.induction (C := fun x =>
      x ∈ T → mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = x) x fun x ih hxT => ?_
  ext z
  rw [mem_mostowskiCollapse]
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, _, hyx, rfl⟩
    have hyT : y ∈ T := hTrans x hxT hyx
    rwa [ih y hyx hyT]
  · intro hzx
    have hzT : z ∈ T := hTrans x hxT hzx
    exact ⟨z, hTH hzT, hzx, ih z hzx hzT⟩

/-- **Condensation for Internal Skolem Hulls**:
Given `SatisfiesAxLProp M`, a limit ordinal `lam > ω` with `lam.toZFSet ∈ M`, an infinite
cardinal `μ ∈ M`, and a nonempty `X ⊆ lStage lam` in `M` injecting into `μ`, the Skolem hull
`H = skolemHull (lStage lam) (lOrder lam) X` lies in `M`, is elementary in `lStage lam`,
and its Mostowski collapse `π = mostowskiCollapse { z | z ∈ H }` is an internal bijection
`H ≃ lStage β` for a limit ordinal `β > ω` with `β.toZFSet ∈ cardSuccIn M μ`. -/
theorem condensation_skolemHull (hAx : SatisfiesAxLProp M) {lam : Ordinal.{u}}
    (hLim : Order.IsSuccLimit lam) (hOm : Ordinal.omega0.{u} < lam)
    (hLamM : lam.toZFSet ∈ M) {μ X : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hXM : X ∈ M) (hXSub : X ⊆ lStage lam) (hXne : ∃ x₀, x₀ ∈ X)
    (hXμ : HasInjectionIn M X μ) :
    let H := skolemHull (lStage lam) (lOrder lam) X
    H ∈ M ∧ X ⊆ H ∧ H ⊆ lStage lam ∧
    ∃ β : Ordinal.{u}, Order.IsSuccLimit β ∧ Ordinal.omega0.{u} < β ∧
      lStage β ∈ M ∧ β.toZFSet ∈ M ∧ β.toZFSet ∈ cardSuccIn M μ ∧
      mostowskiCollapseGraph H ∈ M ∧
      ZFSet.IsFunc H (lStage β) (mostowskiCollapseGraph H) ∧
      (∀ x ∈ H, ZFSet.pair x (mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x) ∈
        mostowskiCollapseGraph H) ∧
      (∀ x ∈ H, ∀ y ∈ H, x ∈ y ↔
        mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x ∈
          mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y) ∧
      (∀ x ∈ H, ∀ y ∈ H,
        mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x =
          mostowskiCollapse { z : ZFSet.{u} | z ∈ H } y → x = y) ∧
      (∀ z ∈ lStage β, ∃ x ∈ H, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = z) := by
  have hStageM := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 lam hLamM).2.1
  have hOrdM := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 lam hLamM).2.2
  have hWO : IsStrictWellOrder (lStage lam) (lOrder lam) := (lOrder_props lam).1
  let H := skolemHull (lStage lam) (lOrder lam) X
  have hHM : H ∈ M := skolemHull_mem hAx hStageM hOrdM hXM
  have hXH : X ⊆ H := skolemHull_subset_base hXSub
  have hHSub : H ⊆ lStage lam := skolemHull_subset_ambient
  have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
    skolemHull_isExtensionalIn (isTransitive_lStage lam) hWO
  obtain ⟨x₀, hx₀X⟩ := hXne
  have hHne : { z : ZFSet.{u} | z ∈ H }.Nonempty := ⟨x₀, hXH hx₀X⟩
  have hSatH : Satisfies { z : ZFSet.{u} | z ∈ H } axL.{u} := by
    have hSatLam := satisfies_axL_lStage_limit hOm
      (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β))
    rw [← realize_of_isSentence isSentence_axL (fun _ => x₀)] at hSatLam ⊢
    exact (skolemHull_realize_iff hWO axL (fun _ => x₀) (fun _ => hXH hx₀X)).mpr hSatLam
  obtain ⟨β, hβLim, hβOm, hImgEq⟩ := condensation_mostowski
    (B := lStage lam) (fun x hx => hHSub hx) hHExt hHne hSatH
  have hGraphM : mostowskiCollapseGraph H ∈ M := mostowskiCollapseGraph_mem hHM
  have hPairGraph : ∀ x ∈ H,
      ZFSet.pair x (mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x) ∈ mostowskiCollapseGraph H :=
    fun x hx => mem_wfRecGraph.mpr ⟨x, hx, congrArg (ZFSet.pair x) (wfRec_collapseStep_eq H x).symm⟩
  have hImgMem : ∀ z, z ∈ lStage β ↔
      ∃ x ∈ H, mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x = z := fun z => by
    have h := Set.ext_iff.mp hImgEq z
    simpa only [SetLike.setOfPred_mem_eq, SetLike.mem_coe, Set.mem_image] using h.symm
  have hRanEq : ran (mostowskiCollapseGraph H) = lStage β := by
    ext z
    rw [mem_ran, hImgMem]
    constructor
    · rintro ⟨x, hxz⟩
      obtain ⟨x', hx'H, hp⟩ := mem_wfRecGraph.mp hxz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨x, hx'H, (wfRec_collapseStep_eq H x).symm⟩
    · rintro ⟨x, hxH, rfl⟩
      exact ⟨x, hPairGraph x hxH⟩
  have hLβM : lStage β ∈ M := hRanEq ▸ ran_mem hGraphM
  have hGraphFunc : ZFSet.IsFunc H (lStage β) (mostowskiCollapseGraph H) := by
    refine ⟨fun p hp => ?_, fun x hx => ?_⟩
    · obtain ⟨x, hxH, rfl⟩ := mem_wfRecGraph.mp hp
      rw [wfRec_collapseStep_eq]
      exact ZFSet.pair_mem_prod.mpr ⟨hxH, (hImgMem _).mpr ⟨x, hxH, rfl⟩⟩
    · refine ⟨mostowskiCollapse { z : ZFSet.{u} | z ∈ H } x, hPairGraph x hx, fun y hy => ?_⟩
      obtain ⟨x', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact wfRec_collapseStep_eq H x
  have hβSub : β.toZFSet ⊆ lStage β := fun y hy => by
    have hyOrd := (ZFSet.isOrdinal_toZFSet β).mem hy
    have hlt : y.rank < β := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hyOrd.toZFSet_rank_eq]; exact hy
    rw [← hyOrd.toZFSet_rank_eq]
    exact toZFSet_mem_lStage_of_lt hlt
  have hβEqSep : β.toZFSet = ZFSet.sep ZFSet.IsOrdinal (lStage β) := by
    ext y; rw [ZFSet.mem_sep]
    constructor
    · intro hy; exact ⟨hβSub hy, (ZFSet.isOrdinal_toZFSet β).mem hy⟩
    · rintro ⟨hyL, hyOrd⟩
      have hlt : y.rank < β := rank_lStage β ▸ ZFSet.rank_lt_of_mem hyL
      rw [← hyOrd.toZFSet_rank_eq]
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hβM : β.toZFSet ∈ M := by
    have hOrdDef := (PureDelta0.isOrdinal 0).toDefinable1 (M := M) [] (by simp)
    exact hβEqSep ▸ TransitiveModel.sep_mem_of_definable
      (hOrdDef.of_iff fun _ _ => by simp only [envCons_zero]) hLβM
  -- Show `HasInjectionIn M β.toZFSet μ` via `β.toZFSet ⊆ lStage β ≃ H ↪ μ`, hence `β ∈ μ⁺`.
  have hHμ : HasInjectionIn M H μ :=
    hasInjectionIn_skolemHull hAx hStageM hOrdM hXM hXSub hWO hμM hμCard hWμ hXμ
  have hLβH : HasInjectionIn M (lStage β) H :=
    hasInjectionIn_of_surjection_in_M hLβM hHM hGraphM hGraphFunc (fun z hz => by
      obtain ⟨x, hxH, rfl⟩ := (hImgMem z).mp hz
      exact ⟨x, hxH, hPairGraph x hxH⟩)
  have hβLβ : HasInjectionIn M β.toZFSet (lStage β) :=
    hasInjectionIn_of_subset hβM hβSub
  have hβμ : HasInjectionIn M β.toZFSet μ :=
    hasInjectionIn_trans hβM hHM hμM (hasInjectionIn_trans hβM hLβM hHM hβLβ hLβH) hHμ
  have hβCardSucc : β.toZFSet ∈ cardSuccIn M μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_toZFSet β)
        (isOrdinal_cardSuccIn hμM) with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hμM (heq ▸ hβμ)).elim
    · exact (not_hasInjectionIn_cardSuccIn hμM (hasInjectionIn_trans (cardSuccIn_mem hμM) hβM hμM
        (hasInjectionIn_of_subset (cardSuccIn_mem hμM)
          ((ZFSet.isOrdinal_toZFSet β).isTransitive _ hgt)) hβμ)).elim
  refine ⟨hHM, hXH, hHSub, β, hβLim, hβOm, hLβM, hβM, hβCardSucc, hGraphM, hGraphFunc,
    hPairGraph, fun _ hx _ _ => (mostowskiCollapse_mem_iff hHExt hx).symm,
    fun _ hx _ hy h => mostowskiCollapse_injOn hHExt hx hy h,
    fun z hz => (hImgMem z).mp hz⟩

/-! ### Cardinality of Constructible Levels `lStage δ.rank` inside `M` -/

/-- `PureDelta0` predicate encoding that `v₀` codes a `DefinesIn` pair `(c, s)` for
`y ∈ lStage (β+1)` over `A = lStage β` via `g : A ↪ μ` and `φ, γ, δCode`
(`0=v₀, 1=y, 2=g, 3=A, 4=F, 5=S, 6=C, 7=w, 8=μ, 9=Fμ, 10=φ, 11=γ, 12=δCode`). -/
private theorem pureDelta0_lStageDefCode :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 6, ∃ s ∈ ρ 4, DefinesIn (ρ 7) (ρ 3) (ρ 4) (ρ 5) (ρ 1) c s ∧
        ∃ kc ∈ ρ 8, ZFSet.pair c kc ∈ ρ 11 ∧ ∃ t ∈ ρ 9,
          (∃ k ∈ ρ 7, ZFSet.IsFunc k (ρ 3) s ∧ ZFSet.IsFunc k (ρ 8) t ∧
            ∀ j ∈ k, ∀ a ∈ ρ 3, ZFSet.pair j a ∈ s →
              ∃ u ∈ ρ 8, ZFSet.pair a u ∈ ρ 2 ∧ ZFSet.pair j u ∈ t) ∧
          ∃ kt ∈ ρ 8, ZFSet.pair t kt ∈ ρ 12 ∧ ZFSet.pair (ZFSet.pair kc kt) (ρ 0) ∈ ρ 10) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hMap := PureDelta0.bex 11 ((PureDelta0.isFunc 0 8 3).and ((PureDelta0.isFunc 0 13 1).and
    (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.bex 15 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4))))))))
  exact PureDelta0.bex 6 (PureDelta0.bex 5
    ((pureDelta0_definesIn 9 5 6 7 3 1 0).and
      (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 14).and
        (PureDelta0.bex 12 (hMap.and
          (PureDelta0.bex 12 ((PureDelta0.pair_mem 1 0 17).and (hPairφ 2 0 5 15)))))))))

/-- Step predicate for the canonical transfinite recursion building injections
`e_α : lStage α ↪ μ`. -/
private theorem pureDelta0_lStageInjStep :
    -- `0=p, 1=α, 2=r, 3=L, 4=B, 5=C, 6=w, 7=μ, 8=Fμ, 9=φ, 10=γ, 11=δCode, 12=ι`
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ y v, ρ 0 = ZFSet.pair y v ∧ v ∈ ρ 7 ∧
        ((∃ β ∈ ρ 1, ρ 1 = insert β β ∧
            ∃ q' ∈ ran (ρ 3), ZFSet.pair (ρ 1) q' ∈ ρ 3 ∧
            ∃ A' R', q' = ZFSet.pair A' R' ∧ y ∈ A' ∧
            ∃ q ∈ ran (ρ 3), ZFSet.pair β q ∈ ρ 3 ∧ ∃ A R, q = ZFSet.pair A R ∧
            ∃ g ∈ ran (ρ 2), ZFSet.pair β g ∈ ρ 2 ∧
            ∃ F ∈ ρ 4, IsFinSeqs (ρ 6) A F ∧ ∃ S ∈ ρ 4, IsSatRel (ρ 6) A F (ρ 5) S ∧
              (∃ c ∈ ρ 5, ∃ s ∈ F, DefinesIn (ρ 6) A F S y c s ∧
                ∃ kc ∈ ρ 7, ZFSet.pair c kc ∈ ρ 10 ∧ ∃ t ∈ ρ 8,
                  (∃ k ∈ ρ 6, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k (ρ 7) t ∧
                    ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
                      ∃ u ∈ ρ 7, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
                  ∃ kt ∈ ρ 7, ZFSet.pair t kt ∈ ρ 11 ∧ ZFSet.pair (ZFSet.pair kc kt) v ∈ ρ 9) ∧
              ∀ v₁ ∈ v, ¬ (∃ c ∈ ρ 5, ∃ s ∈ F, DefinesIn (ρ 6) A F S y c s ∧
                ∃ kc ∈ ρ 7, ZFSet.pair c kc ∈ ρ 10 ∧ ∃ t ∈ ρ 8,
                  (∃ k ∈ ρ 6, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k (ρ 7) t ∧
                    ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
                      ∃ u ∈ ρ 7, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
                  ∃ kt ∈ ρ 7, ZFSet.pair t kt ∈ ρ 11 ∧ ZFSet.pair (ZFSet.pair kc kt) v₁ ∈ ρ 9)) ∨
         (ρ 1 ≠ ∅ ∧ (∀ β ∈ ρ 1, ρ 1 ≠ insert β β) ∧
            ∃ β ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair β g ∈ ρ 2 ∧
            ∃ u ∈ ρ 7, ZFSet.pair y u ∈ g ∧
            ∃ kβ ∈ ρ 7, ZFSet.pair β kβ ∈ ρ 12 ∧ ZFSet.pair (ZFSet.pair kβ u) v ∈ ρ 9 ∧
            ∀ β' ∈ β, ∀ g' ∈ ran (ρ 2), ZFSet.pair β' g' ∈ ρ 2 →
              ∀ u' ∈ ρ 7, ZFSet.pair y u' ∉ g'))) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  let sh0 : ℕ → ℕ
    | 0 => 10 | 1 => 11 | 2 => 2 | 3 => 4 | 4 => 1 | 5 => 0 | 6 => 17
    | 7 => 18 | 8 => 19 | 9 => 20 | 10 => 21 | 11 => 22 | _ => 23
  let sh1 : ℕ → ℕ
    | 0 => 0 | 1 => 12 | 2 => 3 | 3 => 5 | 4 => 2 | 5 => 1 | 6 => 18
    | 7 => 19 | 8 => 20 | 9 => 21 | 10 => 22 | 11 => 23 | _ => 24
  have hSucc := PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
    (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 5 0 7).and
      (PureDelta0.bex_pair 0 ((PureDelta0.mem 5 1).and
        (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and
          (PureDelta0.bex_pair 0 (PureDelta0.bex_ran 11 ((PureDelta0.pair_mem 7 0 12).and
            (PureDelta0.bex 14 ((pureDelta0_isFinSeqs 17 3 0).and
              (PureDelta0.bex 15 ((pureDelta0_isSatRel 18 4 1 17 0).and
                ((pureDelta0_lStageDefCode.reindex sh0).and
                  (PureDelta0.ball 10 (pureDelta0_lStageDefCode.reindex sh1).not))))))))))))))))
  have hLim := (PureDelta0.isEmpty 3).not.and ((PureDelta0.ball 3 (PureDelta0.isSucc 0 4).not).and
    (PureDelta0.bex 3 (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
      (PureDelta0.bex 11 ((PureDelta0.pair_mem 4 0 1).and
        (PureDelta0.bex 12 ((PureDelta0.pair_mem 3 0 18).and ((hPairφ 0 1 4 15).and
          (PureDelta0.ball 3 (PureDelta0.ball_ran 9
            ((PureDelta0.pair_mem 1 0 10).imp
              (PureDelta0.ball 15 (PureDelta0.pair_mem 8 0 1).not)))))))))))))
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 0 9).and (hSucc.or hLim))

/-- Helper: `LDefCode` uniquely determines `y ⊆ A` from `v₀`. -/
private theorem lStageDefCode_inj {A μ φ γ δCode g y₁ y₂ v₀ : ZFSet.{u}}
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hgInj : IsInjection A μ g)
    (h1 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y₁ c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ)
    (h2 : ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      DefinesIn ZFSet.omega A (finSeqs A) (satRel A) y₂ c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ) :
    y₁ = y₂ := by
  obtain ⟨c₁, hc₁, s₁, hs₁, hDef1, kc₁, hkc₁, hc1k, t₁, ht₁, ⟨k₁, _, hs1F, ht1F, hmap1⟩,
    kt₁, hkt₁, ht1k, hφ1⟩ := h1
  obtain ⟨c₂, hc₂, s₂, hs₂, hDef2, kc₂, hkc₂, hc2k, t₂, ht₂, ⟨k₂, _, hs2F, ht2F, hmap2⟩,
    kt₂, hkt₂, ht2k, hφ2⟩ := h2
  have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hkc₁, hkt₁⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hkc₂, hkt₂⟩)
    ((apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ1).trans
      (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ2).symm)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
  have hceq : c₁ = c₂ :=
    hγInj.2 c₁ hc₁ c₂ hc₂ kc₁ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hc1k)).2 hc1k hc2k
  subst hceq
  have hteq : t₁ = t₂ := hδInj.2 t₁ ht₁ t₂ ht₂ kt₁ hkt₁ ht1k ht2k
  subst hteq
  have hkeq : k₁ = k₂ := (dom_eq_of_isFunc ht1F).symm.trans (dom_eq_of_isFunc ht2F)
  subst hkeq
  have hseq : s₁ = s₂ := by
    ext p
    have hdir : ∀ sA sB : ZFSet.{u}, ZFSet.IsFunc k₁ A sA → ZFSet.IsFunc k₁ A sB →
        (∀ j ∈ k₁, ∀ a ∈ A, ZFSet.pair j a ∈ sA →
          ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        (∀ j ∈ k₁, ∀ a ∈ A, ZFSet.pair j a ∈ sB →
          ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t₁) →
        ∀ q ∈ sA, q ∈ sB := by
      intro sA sB hFA hFB hmA hmB q hq
      obtain ⟨j, hj, a₁, ha₁A, rfl⟩ := ZFSet.mem_prod.mp (hFA.1 hq)
      obtain ⟨u₁, hu₁μ, ha₁u₁, hju₁⟩ := hmA j hj a₁ ha₁A hq
      obtain ⟨a₂, hja₂, _⟩ := hFB.2 j hj
      have ha₂A : a₂ ∈ A := (ZFSet.pair_mem_prod.mp (hFB.1 hja₂)).2
      obtain ⟨u₂, hu₂μ, ha₂u₂, hju₂⟩ := hmB j hj a₂ ha₂A hja₂
      have hueq : u₁ = u₂ := (isFunction_of_isFunc ht1F).2 j u₁ u₂ hju₁ hju₂
      subst hueq
      exact (hgInj.2 a₁ ha₁A a₂ ha₂A u₁ hu₁μ ha₁u₁ ha₂u₂) ▸ hja₂
    exact ⟨hdir s₁ s₂ hs1F hs2F hmap1 hmap2 p, hdir s₂ s₁ hs2F hs1F hmap2 hmap1 p⟩
  subst hseq
  obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₁
  have hIff1 := (definesIn_iff hs₁).mp hDef1
  have hIff2 := (definesIn_iff hs₁).mp hDef2
  ext a
  constructor
  · intro ha; have haA := hIff1.1 ha; exact (hIff2.2 a haA).mpr ((hIff1.2 a haA).mp ha)
  · intro ha; have haA := hIff2.1 ha; exact (hIff1.2 a haA).mpr ((hIff2.2 a haA).mp ha)

/-- Step function for the canonical transfinite recursion building `e_α : lStage α.rank ↪ μ`. -/
private def lStageInjStep (L B μ φ γ δCode ι : ZFSet.{u}) (α r : ZFSet.{u}) : ZFSet.{u} :=
  let LDefCode (g A F S y v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, DefinesIn ZFSet.omega A F S y c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  ZFSet.sep (fun p => ∃ y v, p = ZFSet.pair y v ∧ v ∈ μ ∧
    ((∃ β ∈ α, α = insert β β ∧
        ∃ q' ∈ ran L, ZFSet.pair α q' ∈ L ∧ ∃ A' R', q' = ZFSet.pair A' R' ∧ y ∈ A' ∧
        ∃ q ∈ ran L, ZFSet.pair β q ∈ L ∧ ∃ A R, q = ZFSet.pair A R ∧
        ∃ g ∈ ran r, ZFSet.pair β g ∈ r ∧
        ∃ F ∈ B, IsFinSeqs ZFSet.omega A F ∧ ∃ S ∈ B, IsSatRel ZFSet.omega A F codedFormulas S ∧
          LDefCode g A F S y v ∧ ∀ v₁ ∈ v, ¬ LDefCode g A F S y v₁) ∨
     (α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧
        ∃ β ∈ α, ∃ g ∈ ran r, ZFSet.pair β g ∈ r ∧
        ∃ u ∈ μ, ZFSet.pair y u ∈ g ∧
        ∃ kβ ∈ μ, ZFSet.pair β kβ ∈ ι ∧ ZFSet.pair (ZFSet.pair kβ u) v ∈ φ ∧
        ∀ β' ∈ β, ∀ g' ∈ ran r, ZFSet.pair β' g' ∈ r → ∀ u' ∈ μ, ZFSet.pair y u' ∉ g')))
    (ZFSet.prod (lStage (dom L).rank) μ)

/-- Successor case of `lStageInjStep_stage`. -/
private theorem lStageInjStep_stage_succ {θ ξ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hμOrd : ZFSet.IsOrdinal μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hζθ : Order.succ ξ ≤ θ)
    (hDomRank : (dom (lOrderSeq θ)).rank = Order.succ θ)
    (ihξ : IsInjection (lStage ξ) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) ξ.toZFSet)) :
    IsInjection (lStage (Order.succ ξ)) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) (Order.succ ξ).toZFSet) := by
  let γOrd := max Ordinal.omega0.{u} θ
  let L := lOrderSeq θ
  let B := lStage (ordAddNat γOrd 7)
  let G := lStageInjStep L B μ φ γ δCode ι
  let LDefCode (g A F S y v₀ : ZFSet.{u}) : Prop :=
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ F, DefinesIn ZFSet.omega A F S y c s ∧
      ∃ kc ∈ μ, ZFSet.pair c kc ∈ γ ∧ ∃ t ∈ finSeqs μ,
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.IsFunc k A s ∧ ZFSet.IsFunc k μ t ∧
          ∀ j ∈ k, ∀ a ∈ A, ZFSet.pair j a ∈ s →
            ∃ u ∈ μ, ZFSet.pair a u ∈ g ∧ ZFSet.pair j u ∈ t) ∧
        ∃ kt ∈ μ, ZFSet.pair t kt ∈ δCode ∧ ZFSet.pair (ZFSet.pair kc kt) v₀ ∈ φ
  have hξlt : ξ < Order.succ ξ := Order.lt_succ ξ
  have hξθ : ξ ≤ θ := le_of_lt (lt_of_lt_of_le hξlt hζθ)
  let A := lStage ξ
  let g := wfRec G ξ.toZFSet
  have hA_B : A ∈ lStage (Order.succ γOrd) :=
    lStage_mono (Order.succ_le_succ (le_trans hξθ (le_max_right _ _))) (lStage_mem_lStage_succ ξ)
  have hFB : finSeqs A ∈ B := by
    refine lStage_mono ?_ (finSeqs_mem_lStage (le_max_left _ _) hA_B)
    simp only [ordAddNat]
    exact le_trans (Order.le_succ _) (le_trans (Order.le_succ _) (Order.le_succ _))
  have hSB : satRel A ∈ B := satRel_mem_lStage (le_max_left _ _) hA_B
  have hStepIff : ∀ y v, ZFSet.pair y v ∈ wfRec G (Order.succ ξ).toZFSet ↔
      y ∈ lStage (Order.succ ξ) ∧ v ∈ μ ∧
      LDefCode g A (finSeqs A) (satRel A) y v ∧
      ∀ v₁ ∈ v, ¬ LDefCode g A (finSeqs A) (satRel A) y v₁ := by
    intro y v; rw [wfRec_eq]; simp only [G, lStageInjStep, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y₁, v₁, hp, hvμ, ⟨β, hβMem, hβSucc, q', _, hLq', A', R', rfl, hyA',
          q, _, hLq, A₀, R₀, rfl, g', _, hrg', F, _, hIsF, S, _, hIsS, hDef, hMin⟩ |
          ⟨_, hNotSucc, _⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβOrd := (ZFSet.isOrdinal_toZFSet (Order.succ ξ)).mem hβMem
        have hβEq : β = ξ.toZFSet := by
          rw [← hβOrd.toZFSet_rank_eq, ← toZFSet_succ] at hβSucc
          rw [← hβOrd.toZFSet_rank_eq]
          exact congrArg Ordinal.toZFSet
            (Order.succ_injective (Ordinal.toZFSet_injective hβSucc.symm))
        subst hβEq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hζθ).mp hLq')
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hξθ).mp hLq)
        obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hrg'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
        have hFeq := isFinSeqs_iff.mp hIsF; subst hFeq
        have hSeq := isSatRel_iff.mp hIsS; subst hSeq
        exact ⟨hyA', hvμ, hDef, hMin⟩
      · exact (hNotSucc ξ.toZFSet (toZFSet_succ ξ ▸ ZFSet.mem_insert _ _) (toZFSet_succ ξ)).elim
    · rintro ⟨hyS, hvμ, hDef, hMin⟩
      have hyDom : y ∈ lStage (dom L).rank :=
        lStage_mono (hDomRank ▸ le_trans hζθ (Order.le_succ θ)) hyS
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hyDom, hvμ⟩, y, v, rfl, hvμ,
        Or.inl ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, toZFSet_succ ξ,
          _, mem_ran.mpr ⟨_, (pair_mem_lOrderSeq hζθ).mpr rfl⟩,
          (pair_mem_lOrderSeq hζθ).mpr rfl, lStage (Order.succ ξ), lOrder (Order.succ ξ),
          rfl, hyS, _, mem_ran.mpr ⟨_, (pair_mem_lOrderSeq hξθ).mpr rfl⟩,
          (pair_mem_lOrderSeq hξθ).mpr rfl, A, lOrder ξ, rfl, g,
          mem_ran.mpr ⟨ξ.toZFSet, mem_wfRecGraph.mpr
            ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨ξ.toZFSet, toZFSet_succ ξ ▸ ZFSet.mem_insert _ _, rfl⟩,
          finSeqs A, hFB, isFinSeqs_iff.mpr rfl, satRel A, hSB, isSatRel_iff.mpr rfl,
          hDef, hMin⟩⟩
  refine ⟨⟨fun p hp => ?_, fun y hy => ?_⟩, fun y₁ _ y₂ _ v _ h1 h2 => ?_⟩
  · rw [wfRec_eq] at hp; have hp' := hp; simp only [lStageInjStep] at hp'
    obtain ⟨_, y, v, rfl, _, _⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨hyS, hvμ, _, _⟩ := (hStepIff y v).mp (by rw [wfRec_eq]; exact hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hyS, hvμ⟩
  · rw [lStage_succ] at hy
    obtain ⟨hyA, ψ, s, hsF, hyDef⟩ := mem_defPowerset.mp hy
    obtain ⟨k, hkW, hsFunc⟩ := mem_finSeqs.mp hsF
    let t := ZFSet.sep (fun q => ∃ j u, q = ZFSet.pair j u ∧
        ∃ a ∈ A, ZFSet.pair j a ∈ s ∧ ZFSet.pair a u ∈ g) (ZFSet.prod k μ)
    have htFunc : ZFSet.IsFunc k μ t := by
      refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun j hj => ?_⟩
      obtain ⟨a, hja, haU⟩ := hsFunc.2 j hj
      have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hja)).2
      obtain ⟨u, hau, huU⟩ := ihξ.1.2 a haA
      have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ihξ.1.1 hau)).2
      refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩,
        j, u, rfl, a, haA, hja, hau⟩, fun u' hu' => ?_⟩
      obtain ⟨_, _, _, hp, a', _, hja', ha'u'⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [haU a' hja'] at ha'u'; exact huU u' ha'u'
    obtain ⟨kc, hckc, _⟩ := hγInj.1.2 (codeFormula ψ) (codeFormula_mem_codedFormulas ψ)
    have hkcμ : kc ∈ μ := hWμ (ZFSet.pair_mem_prod.mp (hγInj.1.1 hckc)).2
    have htFin : t ∈ finSeqs μ := mem_finSeqs.mpr ⟨k, hkW, htFunc⟩
    obtain ⟨kt, htkt, _⟩ := hδInj.1.2 t htFin
    have hktμ : kt ∈ μ := (ZFSet.pair_mem_prod.mp (hδInj.1.1 htkt)).2
    have hv₀Mem := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)
    have hWex : { v₀ | v₀ ∈ μ ∧ LDefCode g A (finSeqs A) (satRel A) y v₀ }.Nonempty := by
      refine ⟨apply φ (ZFSet.pair kc kt), hv₀Mem, codeFormula ψ,
        codeFormula_mem_codedFormulas ψ, s, hsF, (definesIn_iff hsF).mpr ⟨hyA, hyDef⟩,
        kc, hkcμ, hckc, t, htFin, ⟨k, hkW, hsFunc, htFunc, fun j hj a haA hja => ?_⟩,
        kt, hktμ, htkt, pair_apply_mem (isFunction_of_isFunc hφInj.1)
          ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkcμ, hktμ⟩)⟩
      obtain ⟨u, hau, _⟩ := ihξ.1.2 a haA
      have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp (ihξ.1.1 hau)).2
      exact ⟨u, huμ, hau, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hj, huμ⟩, j, u, rfl, a, haA, hja, hau⟩⟩
    let v₀ := ZFSet.mem_wf.min _ hWex
    obtain ⟨hv₀μ, hWv₀⟩ := ZFSet.mem_wf.min_mem _ hWex
    have hMinv₀ : ∀ v₁ ∈ v₀, ¬ LDefCode g A (finSeqs A) (satRel A) y v₁ := fun v₁ hv₁ hW1 =>
      ZFSet.mem_wf.not_lt_min { v₀ | v₀ ∈ μ ∧ LDefCode g A (finSeqs A) (satRel A) y v₀ }
        ⟨hμOrd.isTransitive _ hv₀μ hv₁, hW1⟩ hv₁
    refine ⟨v₀, (hStepIff y v₀).mpr ⟨by rw [lStage_succ]; exact hy, hv₀μ, hWv₀, hMinv₀⟩,
      fun v' hv' => ?_⟩
    obtain ⟨_, hv'μ, hWv', hMinv'⟩ := (hStepIff y v').mp hv'
    rcases ZFSet.IsOrdinal.mem_trichotomous (hμOrd.mem hv'μ) (hμOrd.mem hv₀μ) with
      hlt | heq | hgt
    · exact (hMinv₀ v' hlt hWv').elim
    · exact heq
    · exact (hMinv' v₀ hgt hWv₀).elim
  · obtain ⟨_, _, hW1, _⟩ := (hStepIff y₁ v).mp h1
    obtain ⟨_, _, hW2, _⟩ := (hStepIff y₂ v).mp h2
    exact lStageDefCode_inj hφInj hγInj hδInj ihξ hW1 hW2

/-- Limit case of `lStageInjStep_stage`. -/
private theorem lStageInjStep_stage_limit {θ ζ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hιInj : IsInjection θ.toZFSet μ ι)
    (h0 : ζ ≠ 0) (hns : ∀ ξ : Ordinal.{u}, ζ ≠ Order.succ ξ) (hζθ : ζ ≤ θ)
    (hDomRank : (dom (lOrderSeq θ)).rank = Order.succ θ)
    (ih : ∀ β < ζ, β ≤ θ → IsInjection (lStage β) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) β.toZFSet)) :
    IsInjection (lStage ζ) μ
      (wfRec (lStageInjStep (lOrderSeq θ) (lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7))
        μ φ γ δCode ι) ζ.toZFSet) := by
  let L := lOrderSeq θ
  let B := lStage (ordAddNat (max Ordinal.omega0.{u} θ) 7)
  let G := lStageInjStep L B μ φ γ δCode ι
  have hNotSuccZ : ∀ β ∈ ζ.toZFSet, ζ.toZFSet ≠ insert β β := fun β hβ heq => by
    have hβOrd := (ZFSet.isOrdinal_toZFSet ζ).mem hβ
    rw [← hβOrd.toZFSet_rank_eq, ← toZFSet_succ] at heq
    exact hns β.rank (Ordinal.toZFSet_injective heq)
  have hζne0 : ζ.toZFSet ≠ ∅ := fun h =>
    h0 (Ordinal.toZFSet_injective (h.trans Ordinal.toZFSet_zero.symm))
  have hStepIff : ∀ y v, ZFSet.pair y v ∈ wfRec G ζ.toZFSet ↔
      v ∈ μ ∧ ∃ β < ζ, ∃ u ∈ μ, ZFSet.pair y u ∈ wfRec G β.toZFSet ∧
        v = apply φ (ZFSet.pair (apply ι β.toZFSet) u) ∧
        ∀ β' < β, ∀ u' ∈ μ, ZFSet.pair y u' ∉ wfRec G β'.toZFSet := by
    intro y v; rw [wfRec_eq]; simp only [G, lStageInjStep, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, y₁, v₁, hp, hvμ, ⟨β, hβMem, hβSucc, _⟩ |
          ⟨_, _, β, hβMem, g, _, hβg, u, huμ, hyu, kβ, hkβμ, hβk, hφv, hMin⟩⟩
      · exact (hNotSuccZ β hβMem hβSucc).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hβOrd := (ZFSet.isOrdinal_toZFSet ζ).mem hβMem
        have hβlt : β.rank < ζ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hβOrd.toZFSet_rank_eq]; exact hβMem
        obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hβg; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
        rw [← hβOrd.toZFSet_rank_eq] at hyu hβk hMin
        have hkβEq : kβ = apply ι β.rank.toZFSet :=
          (apply_eq_of_mem (isFunction_of_isFunc hιInj.1) hβk).symm
        have hvEq : v = apply φ (ZFSet.pair (apply ι β.rank.toZFSet) u) := by
          rw [← hkβEq]; exact (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφv).symm
        refine ⟨hvμ, β.rank, hβlt, u, huμ, hyu, hvEq, fun β' hβ'β u' hu'μ hyu' => ?_⟩
        have hβ'Mem : β'.toZFSet ∈ β.rank.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβ'β
        have hβ'ζ : β'.toZFSet ∈ ζ.toZFSet :=
          Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_trans hβ'β hβlt)
        exact hMin β'.toZFSet hβ'Mem (wfRec G β'.toZFSet)
          (mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hβ'ζ, rfl⟩⟩)
          (mem_wfRecGraph.mpr ⟨_, hβ'ζ, rfl⟩) u' hu'μ hyu'
    · rintro ⟨hvμ, β, hβlt, u, huμ, hyu, rfl, hMin⟩
      have hβθ : β < θ := lt_of_lt_of_le hβlt hζθ
      have hβζ : β.toZFSet ∈ ζ.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβlt
      have hyβ : y ∈ lStage β := (ZFSet.pair_mem_prod.mp ((ih β hβlt (le_of_lt hβθ)).1.1 hyu)).1
      have hyDom : y ∈ lStage (dom L).rank :=
        lStage_mono (hDomRank ▸ le_of_lt (lt_of_lt_of_le hβθ (Order.le_succ θ))) hyβ
      have hβDom : β.toZFSet ∈ θ.toZFSet := Ordinal.toZFSet_mem_toZFSet_iff.mpr hβθ
      have hkβμ := apply_mem_codomain hιInj.1 hβDom
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨hyDom, hvμ⟩, y, _, rfl, hvμ,
        Or.inr ⟨hζne0, hNotSuccZ, β.toZFSet, hβζ, wfRec G β.toZFSet,
          mem_ran.mpr ⟨_, mem_wfRecGraph.mpr ⟨_, hβζ, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨_, hβζ, rfl⟩, u, huμ, hyu, apply ι β.toZFSet, hkβμ,
          pair_apply_mem (isFunction_of_isFunc hιInj.1)
            ((dom_eq_of_isFunc hιInj.1).symm ▸ hβDom),
          pair_apply_mem (isFunction_of_isFunc hφInj.1)
            ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hkβμ, huμ⟩),
          fun β' hβ'β g' _ hβ'g' u' hu'μ hyu' => ?_⟩⟩
      obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hβ'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
      have hβ'Ord := (ZFSet.isOrdinal_toZFSet β).mem hβ'β
      have hβ'lt : β'.rank < β := by
        rw [← Ordinal.toZFSet_mem_toZFSet_iff, hβ'Ord.toZFSet_rank_eq]; exact hβ'β
      rw [← hβ'Ord.toZFSet_rank_eq] at hyu'
      exact hMin β'.rank hβ'lt u' hu'μ hyu'
  refine ⟨⟨fun p hp => ?_, fun y hy => ?_⟩, fun y₁ _ y₂ _ v _ h1 h2 => ?_⟩
  · rw [wfRec_eq] at hp; have hp' := hp; simp only [lStageInjStep] at hp'
    obtain ⟨_, y, v, rfl, _, _⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨hvμ, β, hβlt, _, _, hyu, _, _⟩ := (hStepIff y v).mp (by rw [wfRec_eq]; exact hp)
    have hβθ : β ≤ θ := le_of_lt (lt_of_lt_of_le hβlt hζθ)
    have hyβ := (ZFSet.pair_mem_prod.mp ((ih β hβlt hβθ).1.1 hyu)).1
    exact ZFSet.pair_mem_prod.mpr ⟨lStage_mono (le_of_lt hβlt) hyβ, hvμ⟩
  · obtain ⟨β₀, hβ₀lt, hyβ₀⟩ := (mem_lStage_limit h0 hns).mp hy
    have hWex : { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }.Nonempty := ⟨β₀, hβ₀lt, hyβ₀⟩
    let β := WellFounded.min (Ordinal.lt_wf) _ hWex
    obtain ⟨hβlt, hyβ⟩ := WellFounded.min_mem (Ordinal.lt_wf) _ hWex
    have hβθ : β < θ := lt_of_lt_of_le hβlt hζθ
    obtain ⟨u, hyu, huU⟩ := (ih β hβlt (le_of_lt hβθ)).1.2 y hyβ
    have huμ : u ∈ μ := (ZFSet.pair_mem_prod.mp ((ih β hβlt (le_of_lt hβθ)).1.1 hyu)).2
    have hkβμ := apply_mem_codomain hιInj.1 (Ordinal.toZFSet_mem_toZFSet_iff.mpr hβθ)
    have hvμ := apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hkβμ, huμ⟩)
    refine ⟨apply φ (ZFSet.pair (apply ι β.toZFSet) u),
      (hStepIff y _).mpr ⟨hvμ, β, hβlt, u, huμ, hyu, rfl, fun β' hβ'β u' _ hyu' => ?_⟩,
      fun v' hv' => ?_⟩
    · have hyβ' := (ZFSet.pair_mem_prod.mp
        ((ih β' (lt_trans hβ'β hβlt) (le_of_lt (lt_trans hβ'β hβθ))).1.1 hyu')).1
      exact Ordinal.lt_wf.not_lt_min { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }
        ⟨lt_trans hβ'β hβlt, hyβ'⟩ hβ'β
    · obtain ⟨_, β', hβ'lt, u', hu'μ, hyu', rfl, hMin'⟩ := (hStepIff y v').mp hv'
      have hβ'eq : β' = β := by
        rcases lt_trichotomy β' β with hlt | heq | hgt
        · have hyβ' := (ZFSet.pair_mem_prod.mp
            ((ih β' hβ'lt (le_of_lt (lt_of_lt_of_le hβ'lt hζθ))).1.1 hyu')).1
          exact (Ordinal.lt_wf.not_lt_min { β : Ordinal.{u} | β < ζ ∧ y ∈ lStage β }
            ⟨hβ'lt, hyβ'⟩ hlt).elim
        · exact heq
        · exact (hMin' β hgt u huμ hyu).elim
      subst hβ'eq; rw [huU u' hyu']
  · obtain ⟨_, β₁, hβ₁lt, u₁, hu₁μ, hy₁u₁, hveq1, _⟩ := (hStepIff y₁ v).mp h1
    obtain ⟨_, β₂, hβ₂lt, u₂, hu₂μ, hy₂u₂, hveq2, _⟩ := (hStepIff y₂ v).mp h2
    have hβ₁θ := Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hβ₁lt hζθ)
    have hβ₂θ := Ordinal.toZFSet_mem_toZFSet_iff.mpr (lt_of_lt_of_le hβ₂lt hζθ)
    have hpair := hφInj.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hιInj.1 hβ₁θ, hu₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hιInj.1 hβ₂θ, hu₂μ⟩)
      (hveq1.symm.trans hveq2)
    obtain ⟨hιeq, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hβeq : β₁ = β₂ := Ordinal.toZFSet_injective (hιInj.apply_inj hβ₁θ hβ₂θ hιeq)
    subst hβeq
    have ihβ := ih β₁ hβ₁lt (le_of_lt (lt_of_lt_of_le hβ₁lt hζθ))
    exact ihβ.2 y₁ (ZFSet.pair_mem_prod.mp (ihβ.1.1 hy₁u₁)).1
      y₂ (ZFSet.pair_mem_prod.mp (ihβ.1.1 hy₂u₂)).1 u₁ hu₁μ hy₁u₁ hy₂u₂

/-- Inductive invariant for `lStageInjStep`: for every `ζ ≤ θ`, `wfRec G ζ.toZFSet` is an
injection `lStage ζ ↪ μ`. -/
private theorem lStageInjStep_stage {θ : Ordinal.{u}} {μ φ γ δCode ι : ZFSet.{u}}
    (hμOrd : ZFSet.IsOrdinal μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hφInj : IsInjection (ZFSet.prod μ μ) μ φ)
    (hγInj : IsInjection codedFormulas.{u} ZFSet.omega.{u} γ)
    (hδInj : IsInjection (finSeqs μ) μ δCode)
    (hιInj : IsInjection θ.toZFSet μ ι) :
    let γOrd := max Ordinal.omega0.{u} θ
    let L := lOrderSeq θ
    let B := lStage (ordAddNat γOrd 7)
    ∀ ζ ≤ θ, IsInjection (lStage ζ) μ (wfRec (lStageInjStep L B μ φ γ δCode ι) ζ.toZFSet) := by
  intro γOrd L B
  let G := lStageInjStep L B μ φ γ δCode ι
  have hDomL : dom L = insert θ.toZFSet θ.toZFSet := by
    ext x; rw [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨q, hxq⟩
      obtain ⟨ζ, hζ, hp⟩ := mem_lOrderSeq.mp hxq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      rcases lt_or_eq_of_le hζ with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
    · rintro (rfl | hx)
      · exact ⟨_, (pair_mem_lOrderSeq le_rfl).mpr rfl⟩
      · have hxOrd := (ZFSet.isOrdinal_toZFSet θ).mem hx
        have hlt : x.rank < θ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq]; exact hx
        rw [← hxOrd.toZFSet_rank_eq]
        exact ⟨_, (pair_mem_lOrderSeq (le_of_lt hlt)).mpr rfl⟩
  have hDomRank : (dom L).rank = Order.succ θ := by
    rw [hDomL, ← toZFSet_succ, toZFSet_rank_self]
  intro ζ; refine Ordinal.lt_wf.induction (motive := fun ζ =>
      ζ ≤ θ → IsInjection (lStage ζ) μ (wfRec G ζ.toZFSet)) ζ fun ζ ih hζθ => ?_
  by_cases h0 : ζ = 0
  · subst h0
    have hG0 : wfRec G (0 : Ordinal.{u}).toZFSet = ∅ := by
      rw [wfRec_eq]; ext p
      simp only [G, lStageInjStep, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
      rintro ⟨_, _, _, _, _, ⟨β, hβ, _⟩ | ⟨hne, _⟩⟩
      · rw [Ordinal.toZFSet_zero] at hβ; exact ZFSet.notMem_empty _ hβ
      · exact hne Ordinal.toZFSet_zero
    rw [hG0, lStage_zero]
    exact ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · by_cases hSucc : ∃ ξ : Ordinal.{u}, ζ = Order.succ ξ
    · obtain ⟨ξ, rfl⟩ := hSucc
      exact lStageInjStep_stage_succ hμOrd hWμ hφInj hγInj hδInj hζθ hDomRank
        (ih ξ (Order.lt_succ ξ) (le_of_lt (lt_of_lt_of_le (Order.lt_succ ξ) hζθ)))
    · exact lStageInjStep_stage_limit hφInj hιInj h0 (fun ξ h => hSucc ⟨ξ, h⟩) hζθ hDomRank ih

/-- **Cardinality of constructible levels inside `M`**: if `SatisfiesAxLProp M`, `μ ∈ M` is an
infinite cardinal, and `δ ∈ M` is an ordinal injecting into `μ` in `M`, then `lStage δ.rank`
injects into `μ` inside `M`. -/
theorem hasInjectionIn_lStage_card (hAx : SatisfiesAxLProp M) {μ δ : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (hδM : δ ∈ M) (hδOrd : ZFSet.IsOrdinal δ) (hδμ : HasInjectionIn M δ μ) :
    HasInjectionIn M (lStage δ.rank) μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFμM, _⟩ := finSeqs_and_satRel_mem hAx hμM
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  obtain ⟨γ, hγM, hγInj⟩ := hasInjectionIn_codedFormulas_omega hAx
  obtain ⟨δCode, hδCodeM, hδCodeInj⟩ := hasInjectionIn_finSeqs_card hμM hμCard hWμ hFμM
  obtain ⟨ι, hιM, hιInj⟩ := hδμ
  let θ := δ.rank
  have hθEq : θ.toZFSet = δ := hδOrd.toZFSet_rank_eq
  have hθM : θ.toZFSet ∈ M := hθEq.symm ▸ hδM
  have hLM : lOrderSeq θ ∈ M := ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 θ hθM).1
  let γOrd := max Ordinal.omega0.{u} θ
  have hγOrdM : γOrd.toZFSet ∈ M := by
    dsimp only [γOrd]
    rcases le_total Ordinal.omega0.{u} θ with h | h
    · rw [max_eq_right h]; exact hθM
    · rw [max_eq_left h, omega0_toZFSet_eq_omega]; exact hW
  have hAddM : ∀ k : ℕ, (ordAddNat γOrd k).toZFSet ∈ M := fun k => by
    induction k with
    | zero => exact hγOrdM
    | succ k ih =>
      rw [ordAddNat, toZFSet_succ]
      exact TransitiveModel.insert_mem ih ih
  have hBM : lStage (ordAddNat γOrd 7) ∈ M :=
    ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 (ordAddNat γOrd 7) (hAddM 7)).2.1
  have hDomL : dom (lOrderSeq θ) = insert θ.toZFSet θ.toZFSet := by
    ext x; rw [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨q, hxq⟩
      obtain ⟨ζ, hζ, hp⟩ := mem_lOrderSeq.mp hxq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      rcases lt_or_eq_of_le hζ with hlt | rfl
      · exact Or.inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt)
      · exact Or.inl rfl
    · rintro (rfl | hx)
      · exact ⟨_, (pair_mem_lOrderSeq le_rfl).mpr rfl⟩
      · have hxOrd := (ZFSet.isOrdinal_toZFSet θ).mem hx
        have hlt : x.rank < θ := by
          rw [← Ordinal.toZFSet_mem_toZFSet_iff, hxOrd.toZFSet_rank_eq]; exact hx
        rw [← hxOrd.toZFSet_rank_eq]
        exact ⟨_, (pair_mem_lOrderSeq (le_of_lt hlt)).mpr rfl⟩
  have hStageSuccM : lStage (dom (lOrderSeq θ)).rank ∈ M := by
    rw [hDomL, ← toZFSet_succ, toZFSet_rank_self]
    exact ((condensation_class TransitiveModel.trans hAx).2.2.2.2.1 (Order.succ θ)
      (toZFSet_succ θ ▸ TransitiveModel.insert_mem hθM hθM)).2.1
  have hDomProdM : ZFSet.prod (lStage (dom (lOrderSeq θ)).rank) μ ∈ M :=
    TransitiveModel.prod_mem hStageSuccM hμM
  let l := [lOrderSeq θ, lStage (ordAddNat γOrd 7), codedFormulas, ZFSet.omega, μ,
    finSeqs μ, φ, γ, δCode, ι]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_lStageInjStep hDomProdM l hl
  let G := lStageInjStep (lOrderSeq θ) (lStage (ordAddNat γOrd 7)) μ φ γ δCode ι
  refine ⟨wfRec G θ.toZFSet, wfRec_mem hGM hGDef hθM, ?_⟩
  exact lStageInjStep_stage hμCard.1 hWμ hφInj hγInj hδCodeInj (hθEq.symm ▸ hιInj) θ le_rfl

/-! ### Section 2: GCH in `L` (`GCHIn`) -/

/-- An infinite cardinal `κ ∈ M` absorbs a single extra element: `insert y κ ↪ κ` inside `M`. -/
theorem hasInjectionIn_insert_card {κ y : ZFSet.{u}} (hκM : κ ∈ M)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hyM : y ∈ M) :
    HasInjectionIn M (insert y κ) κ := by
  by_cases hyκ : y ∈ κ
  · have heq : insert y κ = κ := by
      ext z; rw [ZFSet.mem_insert_iff]; exact ⟨fun h => h.elim (fun h => h ▸ hyκ) id, Or.inr⟩
    rw [heq]; exact hasInjectionIn_refl hκM
  · have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hInsM : insert y κ ∈ M := TransitiveModel.insert_mem hyM hκM
    let f := ZFSet.sep (fun p => ∃ x v, p = ZFSet.pair x v ∧
        ((x = y ∧ v = ∅) ∨
         (x ∈ ZFSet.omega.{u} ∧ v = insert x x) ∨
         (x ≠ y ∧ x ∉ ZFSet.omega.{u} ∧ v = x))) (ZFSet.prod (insert y κ) κ)
    have hfM : f ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=y, 2=w`
          ∃ x v, ρ 0 = ZFSet.pair x v ∧
            ((x = ρ 1 ∧ v = ∅) ∨
             (x ∈ ρ 2 ∧ v = insert x x) ∨
             (x ≠ ρ 1 ∧ x ∉ ρ 2 ∧ v = x))) :=
        PureDelta0.bex_pair 0
          (((PureDelta0.eq 1 3).and (PureDelta0.isEmpty 0)).or
            (((PureDelta0.mem 1 4).and (PureDelta0.isSucc 1 0)).or
              ((PureDelta0.eq 1 3).not.and ((PureDelta0.mem 1 4).not.and (PureDelta0.eq 0 1)))))
      have hD1 := hRaw.toDefinable1 (M := M) [y, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hκM)
    refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩,
      fun x₁ _ x₂ _ v _ h1 h2 => ?_⟩
    · by_cases hxy : x = y
      · subst hxy
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hWκ (zfNat_mem_omega 0)⟩,
          x, ∅, rfl, Or.inl ⟨rfl, rfl⟩⟩, fun v hv => ?_⟩
        obtain ⟨_, _, _, hp, ⟨_, rfl⟩ | ⟨hxW, _⟩ | ⟨hne, _⟩⟩ := ZFSet.mem_sep.mp hv
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (hyκ (hWκ ((ZFSet.pair_inj.mp hp).1 ▸ hxW))).elim
        · exact (hne (ZFSet.pair_inj.mp hp).1.symm).elim
      · have hxκ : x ∈ κ := (ZFSet.mem_insert_iff.mp hx).resolve_left hxy
        by_cases hxW : x ∈ ZFSet.omega.{u}
        · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hxW
          have hSκ : zfNat.{u} (n + 1) ∈ κ := hWκ (zfNat_mem_omega (n + 1))
          refine ⟨zfNat (n + 1), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSκ⟩,
            zfNat n, zfNat (n + 1), rfl, Or.inr (Or.inl ⟨hxW, rfl⟩)⟩, fun v hv => ?_⟩
          obtain ⟨_, _, _, hp, ⟨hEq, _⟩ | ⟨_, rfl⟩ | ⟨_, hnotW, _⟩⟩ := ZFSet.mem_sep.mp hv
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxy hEq).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hnotW hxW).elim
        · refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxκ⟩,
            x, x, rfl, Or.inr (Or.inr ⟨hxy, hxW, rfl⟩)⟩, fun v hv => ?_⟩
          obtain ⟨_, _, _, hp, ⟨hEq, _⟩ | ⟨hW', _⟩ | ⟨_, _, rfl⟩⟩ := ZFSet.mem_sep.mp hv
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxy hEq).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hxW hW').elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨_, _, _, hp1, h1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, h2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases h1' with ⟨rfl, rfl⟩ | ⟨hx₁W, rfl⟩ | ⟨h1ne, h1notW, rfl⟩ <;>
      rcases h2' with ⟨rfl, h0⟩ | ⟨hx₂W, hS⟩ | ⟨h2ne, h2notW, hEq⟩
      · rfl
      · exact (ZFSet.notMem_empty x₂ (hS ▸ ZFSet.mem_insert x₂ x₂)).elim
      · exact (h2notW (hEq.symm ▸ zfNat_mem_omega 0)).elim
      · exact (ZFSet.notMem_empty x₁ (h0.symm ▸ ZFSet.mem_insert x₁ x₁)).elim
      · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx₁W; obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx₂W
        exact congrArg zfNat (Nat.succ.inj (zfNat_injective hS))
      · obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hx₁W
        exact (h2notW (hEq.symm ▸ zfNat_mem_omega (n₁ + 1))).elim
      · exact (h1notW (h0 ▸ zfNat_mem_omega 0)).elim
      · obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hx₂W
        exact (h1notW (hS ▸ zfNat_mem_omega (n₂ + 1))).elim
      · exact hEq

/-- Every infinite cardinal `κ ∈ M` has a limit ordinal rank (`Order.IsSuccLimit κ.rank`). -/
theorem isSuccLimit_rank_of_isCardinalIn {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) :
    Order.IsSuccLimit κ.rank := by
  have h0lt : 0 < κ.rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, Ordinal.toZFSet_zero, hκCard.1.toZFSet_rank_eq]
    exact hWκ (zfNat_mem_omega 0)
  refine ⟨not_isMin_iff.mpr ⟨0, h0lt⟩, fun β hcov => ?_⟩
  have hEq : κ.rank = Order.succ β :=
    (le_antisymm (Order.succ_le_of_lt hcov.lt)
      (le_of_not_gt fun h => hcov.2 (Order.lt_succ β) h)).symm
  have hκEq : κ = insert β.toZFSet β.toZFSet := by
    rw [← hκCard.1.toZFSet_rank_eq, hEq, toZFSet_succ]
  have hβM : β.toZFSet ∈ M := TransitiveModel.trans hκM (hκEq ▸ ZFSet.mem_insert _ _)
  have hWβ : ZFSet.omega.{u} ⊆ β.toZFSet := by
    intro n hnW
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hk1 : zfNat.{u} (k + 1) ∈ insert β.toZFSet β.toZFSet :=
      hκEq ▸ hWκ (zfNat_mem_omega (k + 1))
    rcases ZFSet.mem_insert_iff.mp hk1 with heq | hmem
    · exact heq ▸ ZFSet.mem_insert (zfNat k) (zfNat k)
    · exact (ZFSet.isOrdinal_toZFSet β).isTransitive _ hmem (ZFSet.mem_insert _ _)
  have hinj : HasInjectionIn M κ β.toZFSet :=
    hκEq ▸ hasInjectionIn_insert_card hβM hWβ hβM
  exact hκCard.2 β.toZFSet (hκEq ▸ ZFSet.mem_insert _ _) hinj

/-- **Key GCH Containment in `L`**: under `SatisfiesAxLProp M`, every subset of an infinite
cardinal `κ ∈ M` that lies in `M` belongs to `lStage (cardSuccIn M κ).rank`. -/
theorem powersetIn_subset_lStage_cardSucc (hAx : SatisfiesAxLProp M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    TransitiveModel.powersetIn M κ ⊆ lStage (cardSuccIn M κ).rank := by
  intro y hyP
  have hyM : y ∈ M := TransitiveModel.trans (TransitiveModel.powersetIn_mem hκM) hyP
  have hySub : y ⊆ κ := ((TransitiveModel.mem_powersetIn hκM).mp hyP).2
  obtain ⟨α, hαM, hyLα⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 y |>.mp hyM
  -- Pick a limit ordinal `lam > max α (max κ.rank ω)` in `M` via `cardSuccIn`.
  let baseOrd := max α (max κ.rank Ordinal.omega0.{u})
  let base := baseOrd.toZFSet
  have hBaseM : base ∈ M := by
    dsimp only [base, baseOrd]
    rcases le_total α (max κ.rank Ordinal.omega0.{u}) with h1 | h1
    · rw [max_eq_right h1]
      rcases le_total κ.rank Ordinal.omega0.{u} with h2 | h2
      · rw [max_eq_right h2, omega0_toZFSet_eq_omega]; exact TransitiveModel.omega_mem
      · rw [max_eq_left h2, hκCard.1.toZFSet_rank_eq]; exact hκM
    · rw [max_eq_left h1]; exact hαM
  have hBaseOrd : ZFSet.IsOrdinal base := ZFSet.isOrdinal_toZFSet baseOrd
  let lamZ := cardSuccIn M base
  have hLamZM : lamZ ∈ M := cardSuccIn_mem hBaseM
  have hLamCard : IsCardinalIn M lamZ := isCardinalIn_cardSuccIn hBaseM
  have hBaseLt : base ∈ lamZ := mem_cardSuccIn_of_isOrdinal hBaseM hBaseOrd
  let lam := lamZ.rank
  have hBaseLtOrd : baseOrd < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hLamCard.1.toZFSet_rank_eq]; exact hBaseLt
  have hOmLt : Ordinal.omega0.{u} < lam :=
    lt_of_le_of_lt (le_trans (le_max_right _ _) (le_max_right _ _)) hBaseLtOrd
  have hαLt : α < lam := lt_of_le_of_lt (le_max_left _ _) hBaseLtOrd
  have hκLt : κ.rank < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hBaseLtOrd
  have hWlam : ZFSet.omega.{u} ⊆ lamZ := by
    rw [← omega0_toZFSet_eq_omega, ← hLamCard.1.toZFSet_rank_eq]
    exact (ZFSet.isOrdinal_toZFSet lam).isTransitive _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hOmLt)
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hLamZM hLamCard hWlam
  have hXSub : insert y κ ⊆ lStage lam := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzκ
    · exact lStage_mono (le_of_lt hαLt) hyLα
    · have hzOrd := hκCard.1.mem hzκ
      have hzLt : z.rank < lam := lt_trans
        (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, hκCard.1.toZFSet_rank_eq];
            exact hzκ) hκLt
      rw [← hzOrd.toZFSet_rank_eq]
      exact toZFSet_mem_lStage_of_lt hzLt
  obtain ⟨_, hXH, _, β, _, _, _, _, hβSucc, _, hFunc, hPair, _, _, _⟩ :=
    condensation_skolemHull hAx hLamLim hOmLt (hLamCard.1.toZFSet_rank_eq.symm ▸ hLamZM)
      hκM hκCard hWκ (TransitiveModel.insert_mem hyM hκM) hXSub ⟨y, ZFSet.mem_insert _ _⟩
      (hasInjectionIn_insert_card hκM hWκ hyM)
  let H := skolemHull (lStage lam) (lOrder lam) (insert y κ)
  have hκH : κ ⊆ H := fun z hz => hXH (ZFSet.mem_insert_of_mem _ hz)
  have hyH : y ∈ H := hXH (ZFSet.mem_insert _ _)
  have hFixκ : ∀ z ∈ κ, mostowskiCollapse { w : ZFSet.{u} | w ∈ H } z = z :=
    mostowskiCollapse_eq_self_of_transitive hκH hκCard.1.isTransitive
  have hFixY : mostowskiCollapse { w : ZFSet.{u} | w ∈ H } y = y := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwy, rfl⟩; rwa [hFixκ w (hySub hwy)]
    · intro hzy; exact ⟨z, hκH (hySub hzy), hzy, hFixκ z (hySub hzy)⟩
  have hyLβ : y ∈ lStage β := by
    have hπy : mostowskiCollapse { w : ZFSet.{u} | w ∈ H } y ∈ lStage β :=
      (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair y hyH))).2
    rwa [hFixY] at hπy
  have hβLt : β < (cardSuccIn M κ).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_cardSuccIn hκM).toZFSet_rank_eq]
    exact hβSucc
  exact lStage_mono (le_of_lt hβLt) hyLβ

/-- **Gödel's GCH Theorem in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`GCHIn M`. -/
theorem gchIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : GCHIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  intro κ hκM hκCard hWκ
  have hκpM : cardSuccIn M κ ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M (cardSuccIn M κ) := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ cardSuccIn M κ := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1) (hWκ hz)
  have hStageM : lStage (cardSuccIn M κ).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (cardSuccIn M κ).rank
      (hκpCard.1.toZFSet_rank_eq.symm ▸ hκpM)).2.1
  have hPowSub : TransitiveModel.powersetIn M κ ⊆ lStage (cardSuccIn M κ).rank :=
    powersetIn_subset_lStage_cardSucc hProp hκM hκCard hWκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκM) hStageM hκpM
    (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem hκM) hPowSub)
    (hasInjectionIn_lStage_card hProp hκpM hκpCard hWκp hκpM hκpCard.1 (hasInjectionIn_refl hκpM))

/-! ### Section 3: Jensen's `♢*` in `L` (`DiamondStarIn`) -/

/-- `PureDelta0` predicate for `IsInjection (ρ a) (ρ b) (ρ f)`. -/
private theorem pureDelta0_isInjection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsInjection (ρ a) (ρ b) (ρ f)) :=
  ((PureDelta0.isFunc a b f).and
    (PureDelta0.ball a (PureDelta0.ball (a + 1) (PureDelta0.ball (b + 2)
      ((PureDelta0.pair_mem 2 0 (f + 3)).imp
        ((PureDelta0.pair_mem 1 0 (f + 3)).imp (PureDelta0.eq 2 1))))))).of_iff fun ρ => by
    simp only [IsInjection, envCons_zero, envCons_succ]

/-- For a limit ordinal `lam > ω`, `skolemHull (lStage lam) (lOrder lam) X` is closed under
unordered pairs `{a, b}` (and hence Kuratowski ordered pairs `ZFSet.pair a b`). -/
theorem skolemHull_upair_mem {lam : Ordinal.{u}} (hLim : Order.IsSuccLimit lam)
    (hOm : Ordinal.omega0.{u} < lam) {X a b : ZFSet.{u}}
    (ha : a ∈ skolemHull (lStage lam) (lOrder lam) X)
    (hb : b ∈ skolemHull (lStage lam) (lOrder lam) X) :
    ({a, b} : ZFSet.{u}) ∈ skolemHull (lStage lam) (lOrder lam) X := by
  let H := skolemHull (lStage lam) (lOrder lam) X
  have hWO := (lOrder_props lam).1
  have hTrans := isTransitive_lStage lam
  have hSatLam := satisfiesAxLProp_lStage_limit hOm
    (fun β h => hLim.isSuccPrelimit β (h ▸ Order.covBy_succ β))
  have haL : a ∈ lStage lam := skolemHull_subset_ambient ha
  have hbL : b ∈ lStage lam := skolemHull_subset_ambient hb
  obtain ⟨u₀, hu₀L, hu₀Eq⟩ := hSatLam.1 a haL b hbL
  -- Formula `∀ z, z ∈ v0 ↔ z = v1 ∨ z = v2` (indices: `0=z, 1=u, 2=a, 3=b`).
  let upairBody : ZFFormula :=
    ZFFormula.all ((ZFFormula.mem 0 1).iff ((ZFFormula.eq 0 2).or (ZFFormula.eq 0 3)))
  let ρ : ℕ → ZFSet.{u} := fun | 0 => a | _ => b
  have hρ : ∀ i, ρ i ∈ H := fun i => by cases i <;> assumption
  have hExLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex upairBody) ρ := by
    refine ⟨u₀, hu₀L, ?_⟩
    simp only [upairBody, realize_all, realize_iff, realize_mem, realize_or, realize_eq,
      envCons_zero, envCons_succ, ρ, hu₀Eq, ZFSet.mem_pair]
    intro _ _; trivial
  obtain ⟨u, huH, huHSpec⟩ := (skolemHull_realize_iff hWO (ZFFormula.ex upairBody) ρ hρ).mpr hExLam
  have huLamSpec := (skolemHull_realize_iff hWO upairBody (envCons u ρ)
    (fun i => by cases i with | zero => exact huH | succ i => exact hρ i)).mp huHSpec
  have huEq : u = {a, b} := by
    ext z; rw [ZFSet.mem_pair]
    simp only [upairBody, realize_all, realize_iff, realize_mem, realize_or, realize_eq,
      envCons_zero, envCons_succ, ρ] at huLamSpec
    constructor
    · intro hzu
      exact (huLamSpec z (hTrans u (skolemHull_subset_ambient huH) hzu)).mp hzu
    · rintro (hza | hzb)
      · rw [hza]; exact (huLamSpec a haL).mpr (Or.inl rfl)
      · rw [hzb]; exact (huLamSpec b hbL).mpr (Or.inr rfl)
  exact huEq ▸ huH

/-- Every countable ordinal `α ∈ ω₁^M` has an injection `α ↪ ω` inside some countable stage
`lStage γ.rank` with `γ ∈ ω₁^M` and `α ∈ lStage γ.rank`. -/
theorem exists_stage_injection_omega (hAx : SatisfiesAxLProp M) {α : ZFSet.{u}}
    (hα : α ∈ aleph1In M) :
    ∃ γ ∈ aleph1In M, α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hαM : α ∈ M := TransitiveModel.trans hω1M hα
  have hαOrd : ZFSet.IsOrdinal α := (isOrdinal_alephNatIn (M := M) 1).mem hα
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_mem_cardSuccIn hW hα
  obtain ⟨β₁, hβ₁M, hαL⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 α |>.mp hαM
  obtain ⟨β₂, hβ₂M, hfL⟩ := (condensation_class TransitiveModel.trans hAx).2.2.2.2.2 f |>.mp hfM
  let baseOrd := max β₁ (max β₂ (max α.rank Ordinal.omega0.{u}))
  let base := baseOrd.toZFSet
  have hBaseM : base ∈ M := by
    dsimp only [base, baseOrd]
    rcases le_total β₁ (max β₂ (max α.rank Ordinal.omega0.{u})) with h1 | h1
    · rw [max_eq_right h1]
      rcases le_total β₂ (max α.rank Ordinal.omega0.{u}) with h2 | h2
      · rw [max_eq_right h2]
        rcases le_total α.rank Ordinal.omega0.{u} with h3 | h3
        · rw [max_eq_right h3, omega0_toZFSet_eq_omega]; exact hW
        · rw [max_eq_left h3, hαOrd.toZFSet_rank_eq]; exact hαM
      · rw [max_eq_left h2]; exact hβ₂M
    · rw [max_eq_left h1]; exact hβ₁M
  let lamZ := cardSuccIn M base
  have hLamZM : lamZ ∈ M := cardSuccIn_mem hBaseM
  have hLamCard : IsCardinalIn M lamZ := isCardinalIn_cardSuccIn hBaseM
  let lam := lamZ.rank
  have hBaseLt : baseOrd < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hLamCard.1.toZFSet_rank_eq]
    exact mem_cardSuccIn_of_isOrdinal hBaseM (ZFSet.isOrdinal_toZFSet baseOrd)
  have hOmLt : Ordinal.omega0.{u} < lam :=
    lt_of_le_of_lt (le_trans (le_max_right _ _)
      (le_trans (le_max_right _ _) (le_max_right _ _))) hBaseLt
  have hβ₁Lt : β₁ < lam := lt_of_le_of_lt (le_max_left _ _) hBaseLt
  have hβ₂Lt : β₂ < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _) (le_max_right _ _)) hBaseLt
  have hαLt : α.rank < lam :=
    lt_of_le_of_lt (le_trans (le_max_left _ _)
      (le_trans (le_max_right _ _) (le_max_right _ _))) hBaseLt
  have hWlam : ZFSet.omega.{u} ⊆ lamZ := by
    rw [← omega0_toZFSet_eq_omega, ← hLamCard.1.toZFSet_rank_eq]
    exact (ZFSet.isOrdinal_toZFSet lam).isTransitive _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hOmLt)
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hLamZM hLamCard hWlam
  -- Take `T = max α ω` (an ordinal `∈ M` injecting into `ω` with `α ⊆ T` and `ω ⊆ T`).
  let T := (max α.rank Ordinal.omega0.{u}).toZFSet
  have hTM : T ∈ M := by
    dsimp only [T]
    rcases le_total α.rank Ordinal.omega0.{u} with h | h
    · rw [max_eq_right h, omega0_toZFSet_eq_omega]; exact hW
    · rw [max_eq_left h, hαOrd.toZFSet_rank_eq]; exact hαM
  have hTSubα : α ⊆ T := fun z hz => by
    have hzOrd := hαOrd.mem hz
    have hlt : z.rank < max α.rank Ordinal.omega0.{u} := lt_of_lt_of_le
      (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, hαOrd.toZFSet_rank_eq]
          exact hz) (le_max_left _ _)
    rw [← hzOrd.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hTSubW : ZFSet.omega.{u} ⊆ T := fun z hz => by
    have hzOrd := isOrdinal_omega.mem hz
    have hlt : z.rank < max α.rank Ordinal.omega0.{u} := lt_of_lt_of_le
      (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq, omega0_toZFSet_eq_omega]
          exact hz) (le_max_right _ _)
    rw [← hzOrd.toZFSet_rank_eq]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt
  have hTW : HasInjectionIn M T ZFSet.omega.{u} := by
    dsimp only [T]
    rcases le_total α.rank Ordinal.omega0.{u} with h | h
    · rw [max_eq_right h, omega0_toZFSet_eq_omega]; exact hasInjectionIn_refl hW
    · rw [max_eq_left h, hαOrd.toZFSet_rank_eq]; exact ⟨f, hfM, hfInj⟩
  let X := insert f (insert α T)
  have hXM : X ∈ M := TransitiveModel.insert_mem hfM (TransitiveModel.insert_mem hαM hTM)
  have hXSub : X ⊆ lStage lam := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact lStage_mono (le_of_lt hβ₂Lt) hfL
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzT
      · exact lStage_mono (le_of_lt hβ₁Lt) hαL
      · have hzOrd := (ZFSet.isOrdinal_toZFSet (max α.rank Ordinal.omega0.{u})).mem hzT
        have hlt : z.rank < lam := lt_trans
          (by rw [← Ordinal.toZFSet_mem_toZFSet_iff, hzOrd.toZFSet_rank_eq]; exact hzT)
          (max_lt hαLt hOmLt)
        rw [← hzOrd.toZFSet_rank_eq]; exact toZFSet_mem_lStage_of_lt hlt
  have hXW : HasInjectionIn M X ZFSet.omega.{u} := by
    have h1 : HasInjectionIn M (insert α T) T := hasInjectionIn_insert_card hTM hTSubW hαM
    have h2 : HasInjectionIn M X (insert α T) :=
      hasInjectionIn_insert_card (TransitiveModel.insert_mem hαM hTM)
        (fun z hz => ZFSet.mem_insert_of_mem _ (hTSubW hz)) hfM
    exact hasInjectionIn_trans hXM hTM hW
      (hasInjectionIn_trans hXM (TransitiveModel.insert_mem hαM hTM) hTM h2 h1) hTW
  obtain ⟨_, hXH, _, β, _, _, _, _, hβω1, _, hFunc, hPair, _, _, _⟩ :=
    condensation_skolemHull hAx hLamLim hOmLt (hLamCard.1.toZFSet_rank_eq.symm ▸ hLamZM)
      hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hXM hXSub ⟨f, ZFSet.mem_insert _ _⟩ hXW
  let H := skolemHull (lStage lam) (lOrder lam) X
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hTH : T ⊆ H := fun z hz => hXH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz))
  have hFixT : ∀ z ∈ T, π z = z :=
    mostowskiCollapse_eq_self_of_transitive hTH (ZFSet.isOrdinal_toZFSet _).isTransitive
  have hFixUpair : ∀ a b, a ∈ H → b ∈ H → π a = a → π b = b →
      ({a, b} : ZFSet.{u}) ∈ H ∧ π {a, b} = {a, b} := by
    intro a b haH hbH hpa hpb
    refine ⟨skolemHull_upair_mem hLamLim hOmLt haH hbH, ?_⟩
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_pair]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwp, rfl⟩
      rcases ZFSet.mem_pair.mp hwp with rfl | rfl
      · exact Or.inl hpa
      · exact Or.inr hpb
    · rintro (hza | hzb)
      · rw [hza]; exact ⟨a, haH, ZFSet.mem_pair.mpr (Or.inl rfl), hpa⟩
      · rw [hzb]; exact ⟨b, hbH, ZFSet.mem_pair.mpr (Or.inr rfl), hpb⟩
  have hFixPair : ∀ a b, a ∈ H → b ∈ H → π a = a → π b = b →
      ZFSet.pair a b ∈ H ∧ π (ZFSet.pair a b) = ZFSet.pair a b := fun a b haH hbH hpa hpb => by
    have h1 := hFixUpair a a haH haH hpa hpa
    have h2 := hFixUpair a b haH hbH hpa hpb
    have hEqSing : ({a, a} : ZFSet.{u}) = {a} := by ext z; simp only [ZFSet.pair_eq_singleton,
        ZFSet.mem_singleton]
    rw [hEqSing] at h1
    simpa only [ZFSet.pair] using hFixUpair { a } { a, b } h1.1 h2.1 h1.2 h2.2
  have hFixα : π α = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, _, hwα, rfl⟩; change π w ∈ α; rwa [hFixT w (hTSubα hwα)]
    · intro hzα; exact ⟨z, hTH (hTSubα hzα), hzα, hFixT z (hTSubα hzα)⟩
  have hFixf : π f = f := by
    ext p; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨q, _, hqf, rfl⟩
      obtain ⟨ξ, hξα, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hqf)
      change π (ZFSet.pair ξ n) ∈ f
      rw [(hFixPair ξ n (hTH (hTSubα hξα)) (hTH (hTSubW hnW))
        (hFixT ξ (hTSubα hξα)) (hFixT n (hTSubW hnW))).2]; exact hqf
    · intro hpf
      obtain ⟨ξ, hξα, n, hnW, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpf)
      have hp := hFixPair ξ n (hTH (hTSubα hξα)) (hTH (hTSubW hnW))
        (hFixT ξ (hTSubα hξα)) (hFixT n (hTSubW hnW))
      exact ⟨ZFSet.pair ξ n, hp.1, hpf, hp.2⟩
  have hαH : α ∈ H := hXH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hfH : f ∈ H := hXH (ZFSet.mem_insert _ _)
  have hαLβ : α ∈ lStage β := by
    have h : π α ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair α hαH))).2
    rwa [hFixα] at h
  have hfLβ : f ∈ lStage β := by
    have h : π f ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair f hfH))).2
    rwa [hFixf] at h
  exact ⟨β.toZFSet, hβω1, by rw [toZFSet_rank_self]; exact hαLβ, f,
    by rw [toZFSet_rank_self]; exact hfLβ, hfInj⟩

/-- `PureDelta0` predicate: `lStage γ.rank` (read from `L₁`) contains `α` and an injection `α ↪ ω`
(`0=γ, 1=α, 2=L₁, 3=w`). -/
private theorem pureDelta0_hasStageInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ran (ρ 2), ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
        ρ 1 ∈ Y ∧ ∃ f ∈ Y, IsInjection (ρ 1) (ρ 3) f) :=
  PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
    (PureDelta0.bex_pair 0 ((PureDelta0.mem 4 1).and
      (PureDelta0.bex 1 (pureDelta0_isInjection 5 7 0)))))

/-- `PureDelta0` predicate defining the `♢*`-guessing function `A : ω₁ → 𝒫(𝒫(ω₁))`
(`0=p, 1=ω₁, 2=L₁, 3=w`). -/
private theorem pureDelta0_diamondStarGraph :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α S, ρ 0 = ZFSet.pair α S ∧ α ∈ ρ 1 ∧
        ∃ γ ∈ ρ 1,
          (∃ q ∈ ran (ρ 2), ZFSet.pair γ q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            α ∈ Y ∧ ∃ f ∈ Y, IsInjection α (ρ 3) f) ∧
          (∀ γ' ∈ γ, ¬ (∃ q ∈ ran (ρ 2), ZFSet.pair γ' q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            α ∈ Y ∧ ∃ f ∈ Y, IsInjection α (ρ 3) f)) ∧
          ∃ q ∈ ran (ρ 2), ZFSet.pair γ q ∈ ρ 2 ∧ ∃ Y R, q = ZFSet.pair Y R ∧
            (∀ s ∈ S, s ∈ Y ∧ s ⊆ α) ∧ (∀ s ∈ Y, s ⊆ α → s ∈ S)) := by
  let sh0 : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 5 | _ => 6
  let sh1 : ℕ → ℕ | 0 => 0 | 1 => 3 | 2 => 6 | _ => 7
  exact PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
    (PureDelta0.bex 3 ((pureDelta0_hasStageInj.reindex sh0).and
      ((PureDelta0.ball 0 (pureDelta0_hasStageInj.reindex sh1).not).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
          (PureDelta0.bex_pair 0
            ((PureDelta0.ball 4 ((PureDelta0.mem 0 2).and (PureDelta0.subset 0 6))).and
              (PureDelta0.ball 1 ((PureDelta0.subset 0 6).imp (PureDelta0.mem 0 5)))))))))))

/-- Definability of `skolemHull A R` as a binary relation `(Y, H)` in `M` for fixed `A, R ∈ M`. -/
private theorem definable2_skolemHull (hAx : SatisfiesAxLProp M) {A R : ZFSet.{u}}
    (hAM : A ∈ M) (hRM : R ∈ M) :
    Definable2 M (fun Y H => Y ⊆ A ∧ H = skolemHull A R Y) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := (condensation_class TransitiveModel.trans hAx).2.1
  obtain ⟨hFM, hSM⟩ := finSeqs_and_satRel_mem hAx hAM
  have hPAM : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  -- `0=seq, 1=Y, 2=H, 3=A, 4=R, 5=F, 6=S, 7=C, 8=w, 9=PA`
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 1 ⊆ ρ 3 ∧ ZFSet.IsFunc (ρ 8) (ρ 9) (ρ 0) ∧ ZFSet.pair ∅ (ρ 1) ∈ ρ 0 ∧
      (∀ n ∈ ρ 8, ∀ Z ∈ ran (ρ 0), ZFSet.pair n Z ∈ ρ 0 →
        ∀ Z' ∈ ran (ρ 0), ZFSet.pair (insert n n) Z' ∈ ρ 0 →
          (∀ x ∈ Z', x ∈ ρ 3 ∧ (x ∈ Z ∨
            (∃ c ∈ ρ 7, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Z) ∧
              (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
              (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
                ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6)))) ∧
          (∀ x ∈ Z, x ∈ Z') ∧
          (∀ x ∈ ρ 3,
            (∃ c ∈ ρ 7, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Z) ∧
              (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
              (∀ x' ∈ ρ 3, ZFSet.pair x' x ∈ ρ 4 →
                ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 8) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6)) →
            x ∈ Z')) ∧
      (∀ x ∈ ρ 2, ∃ Z ∈ ran (ρ 0), x ∈ Z) ∧ (∀ Z ∈ ran (ρ 0), ∀ x ∈ Z, x ∈ ρ 2)) := by
    have hPair0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair ∅ (ρ 1) ∈ ρ 0) :=
      (PureDelta0.bex_pair_mem 0 ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 3))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hab, ha, hb⟩ => by
          simp only [envCons_zero, envCons_succ] at ha hb; rw [ha, hb] at hab; exact hab,
         fun h => ⟨∅, ρ 1, h, rfl, rfl⟩⟩
    have hPairSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=Z', 1=Z, 2=n, 3=seq, ...`
        ZFSet.pair (insert (ρ 2) (ρ 2)) (ρ 0) ∈ ρ 3) :=
      (PureDelta0.bex_pair_mem 3 ((PureDelta0.isSucc 4 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hab, ha, hb⟩ => by
          simp only [envCons_zero, envCons_succ] at ha hb; rw [ha, hb] at hab; exact hab,
         fun h => ⟨insert (ρ 2) (ρ 2), ρ 0, h, rfl, rfl⟩⟩
    -- Inside `ball 8` (+1), `ball_ran 1` (+1), `ball_ran 2` (+1), `ball 0` (`x ∈ Z'`, +1):
    -- `0=x, 1=Z', 2=Z, 3=n, 4=seq, 5=Y, 6=H, 7=A, 8=R, 9=F, 10=S, 11=C, 12=w, 13=PA`
    let shStep : ℕ → ℕ
      | 0 => 0 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 10 | 5 => 2 | 6 => 11 | _ => 12
    have hStepEq :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 7).and
        ((PureDelta0.mem 0 2).or (pureDelta0_skolemStep_elem.reindex shStep)))).and
      ((PureDelta0.ball 1 (PureDelta0.mem 0 1)).and
       (PureDelta0.ball 6 ((pureDelta0_skolemStep_elem.reindex shStep).imp (PureDelta0.mem 0 1))))
    have hRec := PureDelta0.ball 8 (PureDelta0.ball_ran 1
      ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.ball_ran 2 (hPairSucc.imp hStepEq))))
    have hUnion := (PureDelta0.ball 2 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball_ran 0 (PureDelta0.ball 0 (PureDelta0.mem 0 4)))
    exact (PureDelta0.subset 1 3).and ((PureDelta0.isFunc 8 9 0).and
      (hPair0.and (hRec.and hUnion)))
  let l := [A, R, finSeqs A, satRel A, codedFormulas, ZFSet.omega, TransitiveModel.powersetIn M A]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hD3 := hBody.toDefinable3 (M := M) l hl
  have hEx := DefinablePred.ex (M := M) hD3
  refine hEx.of_iff fun ρ hρ => ?_
  simp only [l, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨seq, _, hYA, hFunc, h0, hStep, hU1, hU2⟩
    have hAgree : ∀ n : ℕ, ZFSet.pair (zfNat.{u} n)
        (wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) (zfNat.{u} n)) ∈ seq := by
      intro n; induction n with
      | zero => rw [skolemRecStep_wfRec_zero hYA]; exact h0
      | succ n ih =>
        obtain ⟨Z', hZ'mem, _⟩ := hFunc.2 (zfNat (n + 1)) (zfNat_mem_omega (n + 1))
        obtain ⟨h1, h2, h3⟩ := hStep (zfNat n) (zfNat_mem_omega n) _ (mem_ran.mpr ⟨_, ih⟩) ih
          Z' (mem_ran.mpr ⟨_, hZ'mem⟩) hZ'mem
        have hZ'Eq : Z' = wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0))
            (zfNat.{u} (n + 1)) := by
          rw [skolemRecStep_wfRec_succ]; ext x
          simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]
          constructor
          · intro hx; obtain ⟨hxA, hOr⟩ := h1 x hx
            exact hOr.imp id (fun h => ⟨hxA, h⟩)
          · rintro (hx | ⟨hxA, hWit⟩)
            · exact h2 x hx
            · exact h3 x hxA hWit
        exact hZ'Eq ▸ hZ'mem
    refine ⟨hYA, ?_⟩
    ext x; rw [skolemHull_mem_iff]
    constructor
    · intro hx
      obtain ⟨Z, hZran, hxZ⟩ := hU1 x hx
      obtain ⟨k, hkZ⟩ := mem_ran.mp hZran
      have hkW : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hFunc.1 hkZ)).1
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hkW
      have hZEq : Z = wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) (zfNat.{u} n) :=
        (isFunction_of_isFunc hFunc).2 (zfNat n) Z _ hkZ (hAgree n)
      exact ⟨n, hZEq ▸ hxZ⟩
    · rintro ⟨n, hxn⟩
      exact hU2 _ (mem_ran.mpr ⟨_, hAgree n⟩) x hxn
  · rintro ⟨hYA, hHeq⟩
    rw [hHeq]
    let lRec := [A, R, finSeqs A, satRel A, ρ 0, codedFormulas, ZFSet.omega]
    have hlRec : ∀ z ∈ lRec, z ∈ M := fun z hz => by
      simp only [lRec, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact hRM
      · exact hFM
      · exact hSM
      · exact hρ 0
      · exact hC
      · exact hW
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_skolemRecStep hAM lRec hlRec
    let seq := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) ZFSet.omega.{u}
    have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M A) seq := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hp
        have hValM : wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) k ∈ M :=
          wfRec_mem hGM hGDef (TransitiveModel.trans hW hkW)
        have hValSub : wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ρ 0)) k ⊆ A := by
          rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
        exact ZFSet.pair_mem_prod.mpr
          ⟨hkW, (TransitiveModel.mem_powersetIn hAM).mpr ⟨hValM, hValSub⟩⟩
      · refine ⟨_, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    refine ⟨seq, hSeqM, hYA, hFunc,
      mem_wfRecGraph.mpr ⟨∅, zfNat_mem_omega 0,
        congrArg (ZFSet.pair ∅) (skolemRecStep_wfRec_zero hYA).symm⟩,
      fun n hnW Z _ hnZ Z' _ hsnZ' => ?_,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun Z hZ x hx => ZFSet.mem_sUnion.mpr ⟨Z, hZ, hx⟩⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp hnZ; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp hsnZ'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rw [show insert (zfNat.{u} m) (zfNat.{u} m) = zfNat.{u} (m + 1) from rfl,
      skolemRecStep_wfRec_succ]
    refine ⟨fun x hx => ?_, fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
      fun x hxA hWit => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hxA, hWit⟩))⟩
    rcases ZFSet.mem_union.mp hx with hxZ | hxSep
    · exact ⟨skolemHull_subset_ambient (skolemHull_mem_iff.mpr ⟨m, hxZ⟩), Or.inl hxZ⟩
    · obtain ⟨hxA, hWit⟩ := ZFSet.mem_sep.mp hxSep; exact ⟨hxA, Or.inr hWit⟩

/-- Helper: membership and definability of the `ω`-recursion step `G` for
`diamondStar_club_unbounded`. -/
private theorem diamondStar_unbounded_step_mem_def {X β₀ : ZFSet.{u}}
    (hβ₀M : β₀ ∈ M)
    (hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank ∧
      H = skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α)))) :
    let lam := (aleph2In M).rank
    let hull (α : ZFSet.{u}) : ZFSet.{u} :=
      skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
    let P (n r z : ZFSet.{u}) : Prop :=
      (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
        (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
        ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ))
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sep (P n r) (aleph1In M)
    (∀ n ∈ M, ∀ r ∈ M, G n r ∈ M) ∧ Definable3 M (fun n r y => y = G n r) := by
  intro lam hull P G
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPDef : Definable3 M P := by
    have hP1 : Definable3 M (fun n _ z => n = ∅ ∧ z ∈ β₀) :=
      (((PureDelta0.isEmpty 0).and (PureDelta0.mem 2 3)).toDefinable3 (M := M) [β₀]
        (by simp [hβ₀M])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hSuccPair : Definable3 M (fun m n β => m ∈ n ∧ n = insert m m ∧ β ∈ aleph1In M) :=
      (((PureDelta0.mem 0 1).and ((PureDelta0.isSucc 0 1).and
        (PureDelta0.mem 2 3))).toDefinable3 (M := M) [aleph1In M] (by simp [hω1M])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hPMem : Definable3 M (fun m β r => ZFSet.pair m β ∈ r) :=
      ((PureDelta0.pair_mem 0 1 2).toDefinable3 (M := M) [] (by simp)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hExWit : Definable2 M (fun H z => ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ)) :=
      ((PureDelta0.bex 0 ((PureDelta0.mem 0 3).and
        ((PureDelta0.eq 2 0).or (PureDelta0.mem 2 0)))).toDefinable2 (M := M) [aleph1In M]
        (by simp [hω1M])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hBody : DefinablePred M (fun ρ =>
        (ρ 2 ∈ ρ 3 ∧ ρ 3 = insert (ρ 2) (ρ 2) ∧ ZFSet.pair (ρ 2) (ρ 1) ∈ ρ 4 ∧ ρ 1 ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) (ρ 1)) ⊆ lStage lam ∧ ρ 0 = hull (ρ 1)) ∧
        ∃ ξ ∈ ρ 0, ξ ∈ aleph1In M ∧ (ρ 5 = ξ ∨ ρ 5 ∈ ξ)) :=
      (((hSuccPair.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | n => n)).and
        (hPMem.reindex (fun | 0 => 2 | 1 => 1 | 2 => 4 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply]; tauto).and
      ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hExWit.reindex (fun | 0 => 0 | 1 => 5 | n => n)))
    have hP2 : Definable3 M (fun n r z => ∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
        (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
        (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
        ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ)) :=
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex hBody))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact hP1.or hP2
  have hGM : ∀ n ∈ M, ∀ r ∈ M, G n r ∈ M := fun n hn r hr => by
    obtain ⟨φ, σ, hσM, hφ⟩ := hPDef
    have hP1 : Definable1 M (fun z => P n r z) := by
      let σ' : ℕ → ZFSet.{u} := fun | 0 => n | 1 => r | k + 2 => σ k
      have hσ'M : ∀ i, σ' i ∈ M := fun i => by
        rcases i with _ | _ | k <;> [exact hn; exact hr; exact hσM k]
      let re : ℕ → ℕ
        | 0 => 1 | 2 => 3 | k => if k % 2 = 0 then 0 else k + 4
      refine ⟨φ.reindex re, σ', hσ'M, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hInt : interleave ρ σ' ∘ re = interleave (fun | 0 => n | 1 => r | _ => ρ 0) σ := by
        funext i
        rcases i with _ | _ | _ | _ | i
        · simp only [Function.comp_apply, interleave, Nat.mod_succ, one_ne_zero, ↓reduceIte,
            Nat.reduceDiv, Nat.zero_mod, Nat.zero_div, σ', re]
        · simp only [zero_add, Function.comp_apply, interleave, Nat.mod_succ, one_ne_zero,
            ↓reduceIte, Nat.reduceAdd, Nat.reduceMod, Nat.reduceDiv, σ', re]
        · simp only [zero_add, Nat.reduceAdd, Function.comp_apply, interleave, Nat.reduceMod,
            one_ne_zero, ↓reduceIte, Nat.reduceDiv, Nat.mod_self, Order.lt_two_iff, zero_le,
            Nat.div_self, σ', re]
        · simp only [zero_add, Nat.reduceAdd, Function.comp_apply, interleave, Nat.reduceMod,
            one_ne_zero, ↓reduceIte, Nat.reduceDiv, σ', re]
        · simp only [Function.comp_apply, re]
          split_ifs with he
          · have hdiv : (i + 4) / 2 ≥ 2 := by omega
            simp only [interleave, he, ↓reduceIte]
            match h : (i + 4) / 2 with
            | 0 => omega
            | 1 => omega
            | _ + 2 => rfl
          · have hodd : (i + 4 + 4) % 2 ≠ 0 := by omega
            have hdiv : (i + 4 + 4) / 2 = (i + 4) / 2 + 2 := by omega
            simp only [interleave, he, hodd, ↓reduceIte, hdiv, σ']
      rw [hInt]
      exact hφ (fun | 0 => n | 1 => r | _ => ρ 0)
        (fun i => by rcases i with _ | _ | _ <;> [exact hn; exact hr; exact hρ 0])
    exact TransitiveModel.sep_mem_of_definable hP1 hω1M
  have hGDef : Definable3 M (fun n r y => y = G n r) := by
    have hMemW : Definable1 M (fun z => z ∈ aleph1In M) :=
      ((PureDelta0.mem 0 1).toDefinable1 (M := M) [aleph1In M] (by simp [hω1M])).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hDir1 : Definable3 M (fun n r y => ∀ z ∈ y, z ∈ aleph1In M ∧ P n r z) :=
      (DefinablePred.ball TransitiveModel.trans 2
        ((hMemW.reindex (fun _ => 0)).and
          (hPDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hDir2 : Definable3 M (fun n r y => ∀ z ∈ aleph1In M, P n r z → z ∈ y) := by
      have hAll : DefinablePred M (fun ρ =>
          ∀ z ∈ M, z ∈ aleph1In M → P (ρ 0) (ρ 1) z → z ∈ ρ 2) :=
        (DefinablePred.all
          ((hMemW.reindex (fun _ => 0)).imp
            ((hPDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).imp
              (Delta0Pred.mem TransitiveModel.nonempty 0 3).toDefinable))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine hAll.of_iff fun ρ _ => ?_
      exact ⟨fun h z hz => h z (TransitiveModel.trans hω1M hz) hz, fun h z _ hz => h z hz⟩
    refine (hDir1.and hDir2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sep]
      exact ⟨fun hz => h1 z hz, fun ⟨hz, hP⟩ => h2 z hz hP⟩
    · intro h; rw [h]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz, fun z hz hP => ZFSet.mem_sep.mpr ⟨hz, hP⟩⟩
  exact ⟨hGM, hGDef⟩

/-- Helper: for `α₀ ∈ ω₁^M`, `(α₀ ∪ ω) + 1 ∈ ω₁^M` and contains both `α₀` and `ω`. -/
private theorem union_omega_succ_mem_aleph1 {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
    β₀ ∈ M ∧ β₀ ∈ aleph1In M ∧ α₀ ∈ β₀ ∧ ZFSet.omega.{u} ∈ β₀ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  have hUωM : α₀ ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hα₀M hW
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hUωM hUωM
  have hUωMem : α₀ ∪ ZFSet.omega.{u} ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hα₀) isOrdinal_omega with hlt | heq | hgt
    · have heq' : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => isOrdinal_omega.isTransitive _ hlt hz) id, Or.inr⟩
      rw [heq']; exact alephNatIn_mem_succ 0
    · have heq' : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by ext z; simp only [heq,
        ZFSet.mem_union, or_self]
      rw [heq']; exact alephNatIn_mem_succ 0
    · have heq' : α₀ ∪ ZFSet.omega.{u} = α₀ := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (hω1Ord.mem hα₀).isTransitive _ hgt hz), Or.inl⟩
      rw [heq']; exact hα₀
  have hβ₀ω1 : β₀ ∈ aleph1In M := by
    have hOrdU : ZFSet.IsOrdinal (α₀ ∪ ZFSet.omega.{u}) := hω1Ord.mem hUωMem
    have hOrdB : ZFSet.IsOrdinal β₀ := by
      dsimp only [β₀]; rw [← hOrdU.toZFSet_rank_eq, ← toZFSet_succ]
      exact ZFSet.isOrdinal_toZFSet _
    have hInj : HasInjectionIn M β₀ ZFSet.omega.{u} :=
      hasInjectionIn_trans hβ₀M hUωM hW
        (hasInjectionIn_insert_card hUωM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz)) hUωM)
        (hasInjectionIn_of_mem_cardSuccIn hW hUωMem)
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrdB hω1Ord with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hW
        (show HasInjectionIn M (aleph1In M) ZFSet.omega.{u} from heq ▸ hInj)).elim
    · exact (not_hasInjectionIn_cardSuccIn hW (hasInjectionIn_trans hω1M hβ₀M hW
        (hasInjectionIn_of_subset hω1M (hOrdB.isTransitive _ hgt)) hInj)).elim
  have hα₀Mem : α₀ ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hα₀) (hω1Ord.mem hUωMem) with
      hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl heq)
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hWMem : ZFSet.omega.{u} ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega (hω1Ord.mem hUωMem) with
      hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  exact ⟨hβ₀M, hβ₀ω1, hα₀Mem, hWMem⟩

/-- Unboundedness of the `♢*` Skolem-hull club in `ω₁^M`. -/
private theorem diamondStar_club_unbounded (hProp : SatisfiesAxLProp M)
    {X : ZFSet.{u}} (hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M))
    (hBaseSub : ∀ α ∈ aleph1In M,
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank)
    (hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank ∧
      H = skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α))))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ aleph1In M, α₀ ∈ α ∧ α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M,
        ξ ∈ skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
          (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Card : IsCardinalIn M (aleph2In M) := isCardinalIn_alephNatIn 2
  have hLamM : (aleph2In M).rank.toZFSet ∈ M := hω2Card.1.toZFSet_rank_eq.symm ▸ hω2M
  have hStageM : lStage (aleph2In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph2In M).rank hLamM).2.1
  have hOrdM : lOrder (aleph2In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph2In M).rank hLamM).2.2
  have hXM : X ∈ M := TransitiveModel.trans (TransitiveModel.powersetIn_mem hω1M) hXP
  let lam := (aleph2In M).rank
  let hull (α : ZFSet.{u}) : ZFSet.{u} :=
    skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  obtain ⟨hβ₀M, hβ₀ω1, hα₀β₀, hWβ₀⟩ := union_omega_succ_mem_aleph1 hα₀
  let P (n r z : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ z ∈ β₀) ∨
    (∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
      (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
      (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
      ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ))
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sep (P n r) (aleph1In M)
  obtain ⟨hGM, hGDef⟩ := diamondStar_unbounded_step_mem_def hβ₀M hHullDef
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, P, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, _, _, _, _, _, ⟨hm, _⟩, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccEq : ∀ k : ℕ, wfRec G (zfNat.{u} k) ∈ aleph1In M →
      ∀ z, z ∈ wfRec G (zfNat.{u} (k + 1)) ↔
        z ∈ aleph1In M ∧ ∃ ξ ∈ hull (wfRec G (zfNat.{u} k)), ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ) := by
    intro k hkω1 z; rw [wfRec_eq]; simp only [G, P, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzω1, ⟨h0, _⟩ | ⟨m, _, β, _, H, _, ⟨hm, hmeq, hmb, _⟩, ⟨_, rfl⟩, hEx⟩⟩
      · exact (ZFSet.notMem_empty (zfNat k) (h0 ▸ ZFSet.mem_insert (zfNat k) (zfNat k))).elim
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (k + 1)))
        have hjk : j = k := Nat.succ.inj (zfNat_injective hmeq.symm); subst hjk
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨hzω1, hEx⟩
    · rintro ⟨hzω1, hEx⟩
      have hβM : wfRec G (zfNat.{u} k) ∈ M := TransitiveModel.trans hω1M hkω1
      have hYM : insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))) ∈ M :=
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hβM)
      exact ⟨hzω1, Or.inr ⟨zfNat k, TransitiveModel.trans hW (zfNat_mem_omega k),
        wfRec G (zfNat k), hβM, hull (wfRec G (zfNat k)),
        skolemHull_mem hProp hStageM hOrdM hYM,
        ⟨ZFSet.mem_insert _ _, rfl, mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩, hkω1⟩,
        ⟨hBaseSub _ hkω1, rfl⟩, hEx⟩⟩
  have hStage : ∀ k : ℕ,
      wfRec G (zfNat.{u} k) ∈ aleph1In M ∧ ZFSet.omega.{u} ∈ wfRec G (zfNat.{u} k) := by
    intro k; induction k with
    | zero => rw [hβ0Eq]; exact ⟨hβ₀ω1, hWβ₀⟩
    | succ k ih =>
      obtain ⟨hkω1, hWk⟩ := ih
      have hkM : wfRec G (zfNat.{u} k) ∈ M := TransitiveModel.trans hω1M hkω1
      have hkOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} k)) := hω1Ord.mem hkω1
      have hYM : insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))) ∈ M :=
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hkM)
      have hYW : HasInjectionIn M (insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))))
          ZFSet.omega.{u} := by
        have hWSub : ZFSet.omega.{u} ⊆ wfRec G (zfNat.{u} k) := hkOrd.isTransitive _ hWk
        have h1 := hasInjectionIn_insert_card hkM hWSub hω1M
        have h2 := hasInjectionIn_insert_card (TransitiveModel.insert_mem hω1M hkM)
          (fun z hz => ZFSet.mem_insert_of_mem _ (hWSub hz)) hXM
        exact hasInjectionIn_trans hYM hkM hW
          (hasInjectionIn_trans hYM (TransitiveModel.insert_mem hω1M hkM) hkM h2 h1)
          (hasInjectionIn_of_mem_cardSuccIn hW hkω1)
      have hHullCnt : IsCountableIn M (hull (wfRec G (zfNat.{u} k))) :=
        hasInjectionIn_skolemHull hProp hStageM hOrdM hYM (hBaseSub _ hkω1) (lOrder_props lam).1
          hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hYW
      have hIntM : hull (wfRec G (zfNat.{u} k)) ∩ aleph1In M ∈ M :=
        TransitiveModel.inter_mem (skolemHull_mem hProp hStageM hOrdM hYM) hω1M
      have hIntCnt : IsCountableIn M (hull (wfRec G (zfNat.{u} k)) ∩ aleph1In M) :=
        hasInjectionIn_trans hIntM (skolemHull_mem hProp hStageM hOrdM hYM) hW
          (hasInjectionIn_of_subset hIntM fun _ hz => (ZFSet.mem_inter.mp hz).1) hHullCnt
      obtain ⟨γ, hγω1, hγBd⟩ := exists_bound_of_isCountableIn_aleph1 hIntM
        (fun _ hz => (ZFSet.mem_inter.mp hz).2) hIntCnt
      -- Show `wfRec G (zfNat (k + 1))` is an ordinal `⊆ insert γ γ ∈ ω₁`, hence `∈ ω₁`!
      have hNextSub : wfRec G (zfNat.{u} (k + 1)) ⊆ γ := by
        intro z hz
        obtain ⟨_, ξ, hξH, hξω1, hzEq | hzξ⟩ := (hSuccEq k hkω1 z).mp hz
        · rw [hzEq]; exact hγBd ξ (ZFSet.mem_inter.mpr ⟨hξH, hξω1⟩)
        · exact (hω1Ord.mem hγω1).isTransitive _
            (hγBd ξ (ZFSet.mem_inter.mpr ⟨hξH, hξω1⟩)) hzξ
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (k + 1))) := by
        refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => ?_, fun z hz =>
          hω1Ord.mem ((hSuccEq k hkω1 z).mp hz).1⟩
        obtain ⟨hzω1, ξ, hξH, hξω1, hzEq | hzξ⟩ := (hSuccEq k hkω1 z).mp hz
        · rw [hzEq] at hwz
          exact (hSuccEq k hkω1 w).mpr ⟨hω1Ord.isTransitive _ hξω1 hwz, ξ, hξH, hξω1, Or.inr hwz⟩
        · exact (hSuccEq k hkω1 w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz, ξ, hξH, hξω1,
            Or.inr ((hω1Ord.mem hξω1).isTransitive _ hzξ hwz)⟩
      have hNextω1 : wfRec G (zfNat.{u} (k + 1)) ∈ aleph1In M := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hγω1) with hlt | heq | hgt
        · exact hω1Ord.isTransitive _ hγω1 hlt
        · exact heq ▸ hγω1
        · exact (ZFSet.mem_irrefl γ (hNextSub hgt)).elim
      have hWNext : ZFSet.omega.{u} ∈ wfRec G (zfNat.{u} (k + 1)) :=
        (hSuccEq k hkω1 _).mpr ⟨alephNatIn_mem_succ 0, ZFSet.omega.{u},
          skolemHull_subset_base (hBaseSub _ hkω1)
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hWk)),
          alephNatIn_mem_succ 0, Or.inl rfl⟩
      exact ⟨hNextω1, hWNext⟩
  have hMono : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ wfRec G (zfNat.{u} (k + 1)) := fun k z hz =>
    (hSuccEq k (hStage k).1 z).mpr ⟨hω1Ord.isTransitive _ (hStage k).1 hz, z,
      skolemHull_subset_base (hBaseSub _ (hStage k).1)
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)),
      hω1Ord.isTransitive _ (hStage k).1 hz, Or.inl rfl⟩
  have hMonoLe : ∀ {m n : ℕ}, m ≤ n → wfRec G (zfNat.{u} m) ⊆ wfRec G (zfNat.{u} n) := by
    intro m n hmn; induction hmn with
    | refl => exact fun _ h => h
    | step _ ih => exact fun z hz => hMono _ (ih hz)
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := by
    intro b hb
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    exact (hStage k).1
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq := by
    refine ⟨fun p hp => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hnW, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, mem_wfRecGraph.mpr ⟨n, hnW, rfl⟩⟩⟩
    · refine ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαSub : α ⊆ δ := fun z hz => by
    obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
    exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hzb
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => by
        obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
        exact (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (hαSub hgt)).elim
  have hβkSubα : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  have hα₀α : α₀ ∈ α := hβkSubα 0 (hβ0Eq ▸ hα₀β₀)
  refine ⟨α, hαω1, hα₀α, fun h => ZFSet.notMem_empty _ (h ▸ hβkSubα 0 (hStage 0).2),
    hβkSubα 0 (hStage 0).2, fun ξ hξω1 => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hαω1)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα))⟩⟩
  let Y : ℕ → ZFSet.{u} := fun k => insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k)))
  have hYSub : ∀ k, Y k ⊆ lStage lam := fun k => hBaseSub _ (hStage k).1
  have hInsMono : ∀ {m n : ℕ}, m ≤ n → Y m ⊆ Y n := fun hmn z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.mem_insert _ _
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzi
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hMonoLe hmn hzi))
  have hDir : ∀ i j : ℕ, ∃ k : ℕ, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j =>
    ⟨max i j, hInsMono (le_max_left i j), hInsMono (le_max_right i j)⟩
  have hUnion : ∀ z, z ∈ insert X (insert (aleph1In M) α) ↔ ∃ k : ℕ, z ∈ Y k := fun z => by
    simp only [Y, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | hzα)
      · exact ⟨0, Or.inl rfl⟩
      · exact ⟨0, Or.inr (Or.inl rfl)⟩
      · obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hzα
        obtain ⟨n, hnb⟩ := mem_ran.mp hb
        obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
        exact ⟨k, Or.inr (Or.inr hzb)⟩
    · rintro ⟨k, rfl | rfl | hzk⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (hβkSubα k hzk))
  obtain ⟨k, hξHk⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  exact hβkSubα (k + 1) ((hSuccEq k (hStage k).1 ξ).mpr ⟨hξω1, ξ, hξHk, hξω1, Or.inl rfl⟩)

/-- Closedness of the `♢*` Skolem-hull club in `ω₁^M`. -/
private theorem diamondStar_club_closed {X : ZFSet.{u}}
    (hBaseSub : ∀ α ∈ aleph1In M,
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank)
    {C : ZFSet.{u}}
    (hCDef : C = ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M))
    {α : ZFSet.{u}} (hα : α ∈ aleph1In M) (hαne : α ≠ ∅)
    (hUnb : ∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) : α ∈ C := by
  subst hCDef
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  let lam := (aleph2In M).rank
  have hCne : { β : ZFSet.{u} |
      β ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
        ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage lam) (lOrder lam)
          (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M) ∧ β ∈ α }.Nonempty := by
    have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
      Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
    have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord (hω1Ord.mem hα) with hlt | heq | hgt
      · exact hlt
      · exact (hαne heq.symm).elim
      · exact (ZFSet.notMem_empty _ hgt).elim
    obtain ⟨γ, hγC, _, hγα⟩ := hUnb ∅ h0α
    exact ⟨γ, hγC, hγα⟩
  have hWα : ZFSet.omega.{u} ∈ α := by
    obtain ⟨γ, hγC, hγα⟩ := hCne
    exact (hω1Ord.mem hα).isTransitive _ hγα (ZFSet.mem_sep.mp hγC).2.2.1
  refine ZFSet.mem_sep.mpr ⟨hα, hαne, hWα, fun ξ hξω1 => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hα)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα))⟩⟩
  let C' := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
    ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M)
  let I := { β : ZFSet.{u} // β ∈ C' ∧ β ∈ α }
  have hIne : Nonempty I := let ⟨γ, hγ⟩ := hCne; ⟨⟨γ, hγ⟩⟩
  let Y : I → ZFSet.{u} := fun i => insert X (insert (aleph1In M) i.val)
  have hYSub : ∀ i : I, Y i ⊆ lStage lam := fun i =>
    hBaseSub i.val (ZFSet.mem_sep.mp i.property.1).1
  have hDir : ∀ i j : I, ∃ k : I, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j => by
    have hiOrd := hω1Ord.mem (ZFSet.mem_sep.mp i.property.1).1
    have hjOrd := hω1Ord.mem (ZFSet.mem_sep.mp j.property.1).1
    rcases ZFSet.IsOrdinal.mem_trichotomous hiOrd hjOrd with hlt | heq | hgt
    · exact ⟨j, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.mem_insert _ _
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzi
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
              (hjOrd.isTransitive _ hlt hzi)), fun _ h => h⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        have : j.val = i.val := heq.symm; simpa only [ZFSet.mem_insert_iff, this, Y] using hz⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.mem_insert _ _
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzj
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
              (hiOrd.isTransitive _ hgt hzj))⟩
  have hUnion : ∀ z, z ∈ insert X (insert (aleph1In M) α) ↔ ∃ i : I, z ∈ Y i := fun z => by
    simp only [Y, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | hzα)
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inl rfl⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inl rfl)⟩
      · obtain ⟨γ, hγC, hzγ, hγα⟩ := hUnb z hzα
        exact ⟨⟨γ, hγC, hγα⟩, Or.inr (Or.inr hzγ)⟩
    · rintro ⟨i, rfl | rfl | hzi⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ((hω1Ord.mem hα).isTransitive _ i.property.2 hzi))
  obtain ⟨i, hξHi⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  have hξi : ξ ∈ i.val := ((ZFSet.mem_sep.mp i.property.1).2.2.2 ξ hξω1).mp hξHi
  exact (hω1Ord.mem hα).isTransitive _ i.property.2 hξi

/-- Helper for `diamondStarIn_of_satisfies_axL`: for any `X ∈ powersetIn M ω₁`, the club of
countable elementary hulls inside `lStage ω₂.rank` guarantees `X ∩ α ∈ lStage γ_min(α)`. -/
private theorem diamondStar_club_guess (hProp : SatisfiesAxLProp M)
    {X : ZFSet.{u}} (hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M)) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, ∀ γ ∈ aleph1In M,
      (α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f) →
      X ∩ α ∈ lStage γ.rank := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hω1Card : IsCardinalIn M (aleph1In M) := isCardinalIn_alephNatIn 1
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Card : IsCardinalIn M (aleph2In M) := isCardinalIn_alephNatIn 2
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let lam := (aleph2In M).rank
  have hWω2 : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hω2M hω2Card hWω2
  have hOmLt : Ordinal.omega0.{u} < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, omega0_toZFSet_eq_omega, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_of_lt (m := 0) (n := 2) (by omega)
  have hLamM : lam.toZFSet ∈ M := hω2Card.1.toZFSet_rank_eq.symm ▸ hω2M
  have hStageM : lStage lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.2
  have hXL : X ∈ lStage lam :=
    powersetIn_subset_lStage_cardSucc hProp hω1M hω1Card (omega_subset_alephNatIn 1) hXP
  have hω1Lt : (aleph1In M).rank < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hω1Ord.toZFSet_rank_eq, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_succ 1
  have hω1L : aleph1In M ∈ lStage lam :=
    hω1Ord.toZFSet_rank_eq ▸ toZFSet_mem_lStage_of_lt hω1Lt
  have hXM : X ∈ M := TransitiveModel.trans hPow1M hXP
  have hXSubω1 : X ⊆ aleph1In M := ((TransitiveModel.mem_powersetIn hω1M).mp hXP).2
  have hBaseSub : ∀ α ∈ aleph1In M, insert X (insert (aleph1In M) α) ⊆ lStage lam :=
    fun α hα z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hXL
      · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzα
        · exact hω1L
        · exact (isTransitive_lStage lam) (aleph1In M) hω1L (hω1Ord.isTransitive _ hα hzα)
  let hull (α : ZFSet.{u}) : ZFSet.{u} :=
    skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
  have hInsDef : Definable2 M (fun α Y => Y = insert X (insert (aleph1In M) α)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z = ρ 2 ∨ z = ρ 3 ∨ z ∈ ρ 0) ∧
        ρ 2 ∈ ρ 1 ∧ ρ 3 ∈ ρ 1 ∧ ∀ z ∈ ρ 0, z ∈ ρ 1) :=
      (PureDelta0.ball 1 ((PureDelta0.eq 0 3).or ((PureDelta0.eq 0 4).or (PureDelta0.mem 0 1)))).and
        ((PureDelta0.mem 2 1).and ((PureDelta0.mem 3 1).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    exact (hRaw.toDefinable2 (M := M) [X, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨h1, h2, h3, h4⟩; ext z; simp only [ZFSet.mem_insert_iff]
        exact ⟨fun hz => h1 z hz, fun h => by
          rcases h with rfl | rfl | hz <;> [exact h2; exact h3; exact h4 z hz]⟩
      · intro h; rw [h]
        exact ⟨fun z hz => by simpa only [ZFSet.mem_insert_iff] using hz,
          ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
          fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩
  have hSkDef := definable2_skolemHull hProp hStageM hOrdM
  have hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) := by
    have hEx : DefinablePred M (fun ρ => ∃ Y ∈ M,
        Y = insert X (insert (aleph1In M) (ρ 0)) ∧
        (Y ⊆ lStage lam ∧ ρ 1 = skolemHull (lStage lam) (lOrder lam) Y)) :=
      DefinablePred.ex ((hInsDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hSkDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))
    refine hEx.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨Y, _, hYeq, hSub, hHeq⟩; rw [hYeq] at hSub hHeq; exact ⟨hSub, hHeq⟩
    · rintro ⟨hSub, hHeq⟩
      exact ⟨insert X (insert (aleph1In M) (ρ 0)),
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M (hρ 0)), rfl, hSub, hHeq⟩
  let C := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M, ξ ∈ hull α ↔ ξ ∈ α) (aleph1In M)
  have hCM : C ∈ M := by
    have hEqInt : Definable2 M (fun α H => ∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ ξ ∈ ρ 2, (ξ ∈ ρ 1 → ξ ∈ ρ 0) ∧ (ξ ∈ ρ 0 → ξ ∈ ρ 1)) :=
        PureDelta0.ball 2 (((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1)).and
          ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))
      exact (hRaw.toDefinable2 (M := M) [aleph1In M] (by simp [hω1M])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, iff_def]
    have hCond1 : Definable1 M (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) :=
      (((PureDelta0.isEmpty 0).not.and (PureDelta0.mem 1 0)).toDefinable1 (M := M) [ZFSet.omega]
        (by simp [hW])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hCond2 : Definable1 M (fun α => ∃ H ∈ M,
        (insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) ∧
        (∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α)) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hEqInt.reindex (fun | 0 => 1 | 1 => 0 | n => n)))
    have hEq : C = ZFSet.sep (fun α => (α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) ∧
        ∃ H ∈ M, (insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) ∧
          (∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α)) (aleph1In M) := by
      ext α; simp only [C, ZFSet.mem_sep]
      constructor
      · rintro ⟨hα, hne, hWα, hiff⟩
        have hY : insert X (insert (aleph1In M) α) ∈ M :=
          TransitiveModel.insert_mem hXM
            (TransitiveModel.insert_mem hω1M (TransitiveModel.trans hω1M hα))
        exact ⟨hα, ⟨hne, hWα⟩, hull α, skolemHull_mem hProp hStageM hOrdM hY,
          ⟨hBaseSub α hα, rfl⟩, hiff⟩
      · rintro ⟨hα, ⟨hne, hWα⟩, _, _, ⟨_, rfl⟩, hiff⟩
        exact ⟨hα, hne, hWα, hiff⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable ((hCond1.and hCond2).of_iff fun _ _ => Iff.rfl) hω1M
  have hCClub : IsClubIn M C :=
    ⟨fun α hα => (ZFSet.mem_sep.mp hα).1, fun α₀ hα₀ => by
      obtain ⟨α, hαω1, hα₀α, hne, hWα, hiff⟩ :=
        diamondStar_club_unbounded hProp hXP hBaseSub hHullDef hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, hne, hWα, hiff⟩, hα₀α⟩,
      fun _ hα hαne hUnb => diamondStar_club_closed hBaseSub rfl hα hαne hUnb⟩
  -- Finally prove guessing: for `α ∈ C`, collapse `hull α` to `lStage β` and show `β ≤ γ.rank`.
  refine ⟨C, hCM, hCClub, fun α hαC γ hγω1 ⟨_, fγ, hfγL, hfγInj⟩ => ?_⟩
  obtain ⟨hαω1, _, hWα, hHullInt⟩ := ZFSet.mem_sep.mp hαC
  have hαM : α ∈ M := TransitiveModel.trans hω1M hαω1
  have hαOrd : ZFSet.IsOrdinal α := hω1Ord.mem hαω1
  have hYM : insert X (insert (aleph1In M) α) ∈ M :=
    TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hαM)
  have hYW : HasInjectionIn M (insert X (insert (aleph1In M) α)) ZFSet.omega.{u} := by
    have hWSub : ZFSet.omega.{u} ⊆ α := hαOrd.isTransitive _ hWα
    have h1 : HasInjectionIn M (insert (aleph1In M) α) α :=
      hasInjectionIn_insert_card hαM hWSub hω1M
    have h2 : HasInjectionIn M (insert X (insert (aleph1In M) α)) (insert (aleph1In M) α) :=
      hasInjectionIn_insert_card (TransitiveModel.insert_mem hω1M hαM)
        (fun z hz => ZFSet.mem_insert_of_mem _ (hWSub hz)) hXM
    exact hasInjectionIn_trans hYM hαM hW
      (hasInjectionIn_trans hYM (TransitiveModel.insert_mem hω1M hαM) hαM h2 h1)
      (hasInjectionIn_of_mem_cardSuccIn hW hαω1)
  obtain ⟨_, hYH, _, β, _, _, _, _, _, _, hFunc, hPair, _, _, hSurj⟩ :=
    condensation_skolemHull hProp hLamLim hOmLt hLamM
      hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
      hYM (hBaseSub α hαω1) ⟨X, ZFSet.mem_insert _ _⟩ hYW
  let H := hull α
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hαH : α ⊆ H := fun z hz => hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz))
  have hFixα : ∀ z ∈ α, π z = z := mostowskiCollapse_eq_self_of_transitive hαH hαOrd.isTransitive
  have hπW : π ZFSet.omega.{u} = ZFSet.omega.{u} := hFixα _ hWα
  have hπω1 : π (aleph1In M) = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwω1, rfl⟩
      have hwα : w ∈ α := (hHullInt w hwω1).mp hwH
      change π w ∈ α; rwa [hFixα w hwα]
    · intro hzα
      exact ⟨z, hαH hzα, hω1Ord.isTransitive _ hαω1 hzα, hFixα z hzα⟩
  have hπX : π X = X ∩ α := by
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_inter]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwX, rfl⟩
      have hwα : w ∈ α := (hHullInt w (hXSubω1 hwX)).mp hwH
      change π w ∈ X ∧ π w ∈ α; rw [hFixα w hwα]; exact ⟨hwX, hwα⟩
    · rintro ⟨hzX, hzα⟩
      exact ⟨z, hαH hzα, hzX, hFixα z hzα⟩
  have hXH : X ∈ H := hYH (ZFSet.mem_insert _ _)
  have hω1H : aleph1In M ∈ H := hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hWH : ZFSet.omega.{u} ∈ H := hαH hWα
  have hXαLβ : X ∩ α ∈ lStage β := by
    have h : π X ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair X hXH))).2
    rwa [hπX] at h
  have hβLe : β ≤ γ.rank := by
    by_contra hnot
    have hγLt : γ.rank < β := lt_of_not_ge hnot
    have hfγLβ : fγ ∈ lStage β := lStage_mono (le_of_lt hγLt) hfγL
    obtain ⟨φInj, _, hφInj⟩ := pureDelta0_isInjection 1 2 0
    have hTransβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
      fun _ _ ha hb => isTransitive_lStage β _ ha hb
    have hTransLam : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
      fun _ _ ha hb => isTransitive_lStage lam _ ha hb
    let ρH : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | _ => ZFSet.omega.{u}
    have hρH : ∀ i, ρH i ∈ H := fun i => by cases i <;> [exact hω1H; exact hWH]
    have hπρ : ∀ i, π (ρH i) ∈ lStage β := fun i =>
      (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair (ρH i) (hρH i)))).2
    have hExβ : Realize { z : ZFSet.{u} | z ∈ lStage β } (ZFFormula.ex φInj) (π ∘ ρH) := by
      refine ⟨fγ, hfγLβ, (hφInj _ hTransβ _ (fun i => by
        cases i with | zero => exact hfγLβ | succ i => exact hπρ i)).mpr ?_⟩
      simpa [envCons_zero, envCons_succ, Function.comp_apply, ρH, hπω1, hπW] using hfγInj
    have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
      skolemHull_isExtensionalIn (isTransitive_lStage lam) (lOrder_props lam).1
    have hImgEq : π '' { z : ZFSet.{u} | z ∈ H } = { z : ZFSet.{u} | z ∈ lStage β } := by
      ext z; simp only [Set.mem_image, Set.mem_ofPred_eq]
      exact ⟨fun ⟨x, hxH, h⟩ => h ▸ (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair x hxH))).2, hSurj z⟩
    have hExH : Realize { z : ZFSet.{u} | z ∈ H } (ZFFormula.ex φInj) ρH := by
      rw [← hImgEq] at hExβ
      exact (realize_mostowskiCollapse_image hHExt (ZFFormula.ex φInj) ρH hρH).mp hExβ
    have hExLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φInj) ρH :=
      (skolemHull_realize_iff (lOrder_props lam).1 (ZFFormula.ex φInj) ρH hρH).mp hExH
    obtain ⟨f, hfLam, hfReal⟩ := hExLam
    have hfInj : IsInjection (aleph1In M) ZFSet.omega.{u} f := by
      have := (hφInj _ hTransLam _ (fun i => by
        cases i with
        | zero => exact hfLam
        | succ i => exact skolemHull_subset_ambient (hρH i))).mp hfReal
      simpa [envCons_zero, envCons_succ, ρH] using this
    exact not_hasInjectionIn_cardSuccIn hW ⟨f, TransitiveModel.trans hStageM hfLam, hfInj⟩
  exact lStage_mono hβLe hXαLβ

/-- **Jensen's `♢*` in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`DiamondStarIn M`. -/
theorem diamondStarIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondStarIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hL1M : lOrderSeq (aleph1In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph1In M).rank
      (hω1Ord.toZFSet_rank_eq.symm ▸ hω1M)).1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hPow2M : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPow1M
  let HasStage (γ α : ZFSet.{u}) : Prop :=
    ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
      ∃ Y R, q = ZFSet.pair Y R ∧ α ∈ Y ∧ ∃ f ∈ Y, IsInjection α ZFSet.omega.{u} f
  have hHasStageIff : ∀ γ ∈ aleph1In M, ∀ α,
      HasStage γ α ↔ α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f := by
    intro γ hγω1 α
    have hγOrd := hω1Ord.mem hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    constructor
    · rintro ⟨q, _, hLq, Y, R, rfl, hαY, f, hfY, hfInj⟩
      rw [← hγOrd.toZFSet_rank_eq] at hLq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
      exact ⟨hαY, f, hfY, hfInj⟩
    · rintro ⟨hαL, f, hfL, hfInj⟩
      have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
          lOrderSeq (aleph1In M).rank := by
        have h := (pair_mem_lOrderSeq hγLe).mpr rfl
        rwa [hγOrd.toZFSet_rank_eq] at h
      exact ⟨_, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl, hαL, f, hfL, hfInj⟩
  let A := ZFSet.sep (fun p => ∃ α S, p = ZFSet.pair α S ∧ α ∈ aleph1In M ∧
      ∃ γ ∈ aleph1In M, HasStage γ α ∧ (∀ γ' ∈ γ, ¬ HasStage γ' α) ∧
        ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
        ∃ Y R, q = ZFSet.pair Y R ∧ (∀ s ∈ S, s ∈ Y ∧ s ⊆ α) ∧ (∀ s ∈ Y, s ⊆ α → s ∈ S))
    (ZFSet.prod (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))))
  have hAM : A ∈ M := by
    have hD1 := pureDelta0_diamondStarGraph.toDefinable1 (M := M)
      [aleph1In M, lOrderSeq (aleph1In M).rank, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [HasStage, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hPow2M)
  have hAFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    obtain ⟨γ₀, hγ₀ω1, hαL0, f₀, hf₀L, hf₀Inj⟩ := exists_stage_injection_omega hProp hα
    have hne : { γ | γ ∈ aleph1In M ∧ HasStage γ α }.Nonempty :=
      ⟨γ₀, hγ₀ω1, (hHasStageIff γ₀ hγ₀ω1 α).mpr ⟨hαL0, f₀, hf₀L, hf₀Inj⟩⟩
    let γ := ZFSet.mem_wf.min _ hne
    obtain ⟨hγω1, hHas⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ γ' ∈ γ, ¬ HasStage γ' α := fun γ' hγ' hH =>
      ZFSet.mem_wf.not_lt_min { γ | γ ∈ aleph1In M ∧ HasStage γ α }
        ⟨hω1Ord.isTransitive _ hγω1 hγ', hH⟩ hγ'
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    let S := ZFSet.sep (fun s => s ⊆ α) (lStage γ.rank)
    have hSM : S ∈ M := TransitiveModel.sep_mem_of_definable
      ((PureDelta0.subset 0 1).toDefinable1 (M := M) [α] (by simp [TransitiveModel.trans hω1M hα])
        |>.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hLγM
    have hSPow : S ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) := by
      refine (TransitiveModel.mem_powersetIn hPow1M).mpr ⟨hSM, fun s hs => ?_⟩
      obtain ⟨hsL, hsα⟩ := ZFSet.mem_sep.mp hs
      exact (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨TransitiveModel.trans hLγM hsL, fun z hz => hω1Ord.isTransitive _ hα (hsα hz)⟩
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
        lOrderSeq (aleph1In M).rank := by
      have h := (pair_mem_lOrderSeq hγLe).mpr rfl
      rwa [hγOrd.toZFSet_rank_eq] at h
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hSPow⟩, α, S, rfl, hα, γ, hγω1,
        hHas, hMin, _, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl,
        fun s hs => ZFSet.mem_sep.mp hs, fun s hsL hsα => ZFSet.mem_sep.mpr ⟨hsL, hsα⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, hp, _, γ', hγ'ω1, hHas', hMin', q', _, hLq', Y', R', rfl, h1, h2⟩ :=
      ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγeq : γ' = γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hγ'ω1) (hω1Ord.mem hγω1) with
        hlt | heq | hgt
      · exact (hMin γ' hlt hHas').elim
      · exact heq
      · exact (hMin' γ hgt hHas).elim
    subst hγeq
    have hLq'' : ZFSet.pair γ.rank.toZFSet (ZFSet.pair Y' R') ∈ lOrderSeq (aleph1In M).rank := by
      rwa [hγOrd.toZFSet_rank_eq]
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq'')
    ext s; rw [ZFSet.mem_sep]
    exact ⟨fun hs => h1 s hs, fun ⟨hsL, hsα⟩ => h2 s hsL hsα⟩
  have hACount : ∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α := by
    intro α hα
    have hmem : ZFSet.pair α (apply A α) ∈ A :=
      pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα)
    obtain ⟨_, _, _, hp, _, γ, hγω1, _, _, q, _, hLq, Y, R, rfl, h1, _⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    rw [← hγOrd.toZFSet_rank_eq] at hLq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    have hAppM : apply A α ∈ M := apply_mem hAM (TransitiveModel.trans hω1M hα)
    refine ⟨hasInjectionIn_trans hAppM hLγM hW
      (hasInjectionIn_of_subset hAppM fun s hs => (h1 s hs).1)
      (hasInjectionIn_lStage_card hProp hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hγM hγOrd
        (hasInjectionIn_of_mem_cardSuccIn hW hγω1)), fun s hs => (h1 s hs).2⟩
  refine ⟨A, hAM, hAFunc, hACount, fun X hXP => ?_⟩
  obtain ⟨C, hCM, hCClub, hGuess⟩ := diamondStar_club_guess hProp hXP
  refine ⟨C, hCM, hCClub, fun α hαC => ?_⟩
  have hαω1 : α ∈ aleph1In M := hCClub.1 hαC
  have hmem : ZFSet.pair α (apply A α) ∈ A :=
    pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hαω1)
  obtain ⟨_, _, _, hp, _, γ, hγω1, hHas, _, q, _, hLq, Y, R, rfl, _, h2⟩ := ZFSet.mem_sep.mp hmem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγOrd := hω1Ord.mem hγω1
  have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
    exact hγω1)
  rw [← hγOrd.toZFSet_rank_eq] at hLq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
  exact h2 (X ∩ α) (hGuess α hαC γ hγω1 ((hHasStageIff γ hγω1 α).mp hHas))
    (fun z hz => (ZFSet.mem_inter.mp hz).2)

/-! ### Section 4: `♢*` Implies `♢` in ZFC -/

/-- The ordinal successor of any element of `ω₁^M` stays in `ω₁^M`. -/
private theorem succ_mem_aleph1 {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    insert α₀ α₀ ∈ aleph1In M := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hα₀Lt : α₀.rank < (aleph1In M).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω1Ord.mem hα₀).toZFSet_rank_eq,
      hω1Ord.toZFSet_rank_eq]; exact hα₀
  have hLim : Order.IsSuccLimit (aleph1In M).rank :=
    isSuccLimit_rank_of_isCardinalIn hω1M (isCardinalIn_alephNatIn 1)
      (omega_subset_alephNatIn 1)
  rw [← hω1Ord.toZFSet_rank_eq, ← (hω1Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
  exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hα₀Lt)

/-- Unboundedness part of `isClubIn_iInter_omega`. -/
private theorem isClubIn_iInter_omega_unbounded {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F)
    (hClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M), α₀ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hApplyIff : ∀ n ∈ ZFSet.omega.{u}, ∀ D, ZFSet.pair n D ∈ F ↔ D = apply F n := fun n hn D =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hFFunc)
       ((dom_eq_of_isFunc hFFunc).symm ▸ hn)⟩
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  let β₀ := insert α₀ α₀
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hα₀M hα₀M
  have hβ₀ω1 : β₀ ∈ aleph1In M := succ_mem_aleph1 hα₀
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 3) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ β ∈ ran (ρ 2), ZFSet.pair m β ∈ ρ 2 ∧
        ∃ k ∈ ρ 4, ∃ D ∈ ran (ρ 5), ZFSet.pair k D ∈ ρ 5 ∧
        ∃ γ ∈ D, β ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') ∧ (ρ 0 = γ ∨ ρ 0 ∈ γ))) :=
    ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 3)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 6 (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 1 0 9).and
            (PureDelta0.bex 0 ((PureDelta0.mem 3 0).and
              ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 4 0).not)).and
                ((PureDelta0.eq 5 0).or (PureDelta0.mem 5 0))))))))))))
  let l := [β₀, ZFSet.omega.{u}, F]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hω1M l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun z => (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ n, n = insert m m ∧ ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧
        ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ ran F, ZFSet.pair k D ∈ F ∧
        ∃ γ ∈ D, β ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') ∧ (z = γ ∨ z ∈ γ))) (aleph1In M)
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, hm, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccIff : ∀ j : ℕ, ∀ z, z ∈ wfRec G (zfNat.{u} (j + 1)) ↔
      z ∈ aleph1In M ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ γ ∈ apply F k,
        wfRec G (zfNat.{u} j) ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ apply F k → wfRec G (zfNat.{u} j) ∉ γ') ∧
        (z = γ ∨ z ∈ γ) := by
    intro j z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, ⟨h0, _⟩ | ⟨m, hm, hmeq, β, _, hmb, k, hkW, D, _, hkD, γ, hγD, hβγ, hMin, hzγ⟩⟩
      · exact (ZFSet.notMem_empty (zfNat j) (h0 ▸ ZFSet.mem_insert (zfNat j) (zfNat j))).elim
      · obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (j + 1)))
        have hj' : j' = j := Nat.succ.inj (zfNat_injective hmeq.symm); subst hj'
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [(hApplyIff k hkW D).mp hkD] at hγD hMin
        exact ⟨hz, k, hkW, γ, hγD, hβγ, hMin, hzγ⟩
    · rintro ⟨hz, k, hkW, γ, hγF, hβγ, hMin, hzγ⟩
      exact ⟨hz, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat j),
        mem_ran.mpr ⟨zfNat j, mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩, k, hkW, apply F k,
        mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩, (hApplyIff k hkW _).mpr rfl,
        γ, hγF, hβγ, hMin, hzγ⟩⟩
  have hStage : ∀ j : ℕ, wfRec G (zfNat.{u} j) ∈ aleph1In M := by
    intro j; induction j with
    | zero => rw [hβ0Eq]; exact hβ₀ω1
    | succ j ih =>
      let β := wfRec G (zfNat.{u} j)
      have hβM : β ∈ M := TransitiveModel.trans hω1M ih
      let f := ZFSet.sep (fun p => ∃ k γ, p = ZFSet.pair k γ ∧ k ∈ ZFSet.omega.{u} ∧
          ∃ D ∈ ran F, ZFSet.pair k D ∈ F ∧ γ ∈ D ∧ β ∈ γ ∧
          ∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ k γ, ρ 0 = ZFSet.pair k γ ∧ k ∈ ρ 1 ∧
              ∃ D ∈ ran (ρ 2), ZFSet.pair k D ∈ ρ 2 ∧ γ ∈ D ∧ ρ 3 ∈ γ ∧
              ∀ γ' ∈ γ, γ' ∈ D → ρ 3 ∉ γ') :=
          PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
              ((PureDelta0.mem 1 0).and ((PureDelta0.mem 6 1).and
                (PureDelta0.ball 1 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 7 0).not)))))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, F, β] (fun x hx => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hω1M)
      have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran f) f := by
        refine ⟨fun p hp => ?_, fun k hkW => ?_⟩
        · obtain ⟨k, hkW, γ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
          exact ZFSet.pair_mem_prod.mpr ⟨hkW, mem_ran.mpr ⟨k, hp⟩⟩
        · obtain ⟨γ₀, hγ₀F, hβγ₀⟩ := (hClub k hkW).2.1 β ih
          have hne : { γ | γ ∈ apply F k ∧ β ∈ γ }.Nonempty := ⟨γ₀, hγ₀F, hβγ₀⟩
          let γ := ZFSet.mem_wf.min _ hne
          obtain ⟨hγF, hβγ⟩ := ZFSet.mem_wf.min_mem _ hne
          have hMin : ∀ γ' ∈ γ, γ' ∈ apply F k → β ∉ γ' := fun γ' hγ' hγ'F hβγ' =>
            ZFSet.mem_wf.not_lt_min { γ | γ ∈ apply F k ∧ β ∈ γ } ⟨hγ'F, hβγ'⟩ hγ'
          have hMem : ZFSet.pair k γ ∈ f := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, (hClub k hkW).1 hγF⟩, k, γ, rfl, hkW,
              apply F k, mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩,
              (hApplyIff k hkW _).mpr rfl, hγF, hβγ, hMin⟩
          refine ⟨γ, hMem, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, hp, _, D, _, hkD, hγ'D, hβγ', hMin'⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [(hApplyIff k hkW D).mp hkD] at hγ'D hMin'
          rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem ((hClub k hkW).1 hγ'D))
              (hω1Ord.mem ((hClub k hkW).1 hγF)) with hlt | heq | hgt
          · exact (hMin γ' hlt hγ'D hβγ').elim
          · exact heq
          · exact (hMin' γ hgt hγF hβγ).elim
      have hRanSub : ran f ⊆ aleph1In M := fun γ hγ => by
        obtain ⟨k, hkγ⟩ := mem_ran.mp hγ
        exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hkγ).1).2
      have hRanCnt : IsCountableIn M (ran f) :=
        hasInjectionIn_of_surjection_in_M (ran_mem hfM) hW hfM hfFunc (fun γ hγ =>
          let ⟨k, hkγ⟩ := mem_ran.mp hγ
          ⟨k, (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hkγ).1).1, hkγ⟩)
      obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM) hRanSub hRanCnt
      have hNextSub : wfRec G (zfNat.{u} (j + 1)) ⊆ δ := fun z hz => by
        obtain ⟨_, k, hkW, γ, hγF, hβγ, hMin, hzOr⟩ := (hSuccIff j z).mp hz
        have hγRan : γ ∈ ran f := mem_ran.mpr ⟨k, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, (hClub k hkW).1 hγF⟩, k, γ, rfl, hkW, apply F k,
            mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩, (hApplyIff k hkW _).mpr rfl,
            hγF, hβγ, hMin⟩⟩
        rcases hzOr with hzEq | hzγ
        · rw [hzEq]; exact hδBd γ hγRan
        · exact (hω1Ord.mem hδω1).isTransitive _ (hδBd γ hγRan) hzγ
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (j + 1))) :=
        ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
          obtain ⟨hzω1, k, hkW, γ, hγF, hβγ, hMin, hzEq | hzγ⟩ := (hSuccIff j z).mp hz
          · rw [hzEq] at hwz
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ ((hClub k hkW).1 hγF) hwz,
              k, hkW, γ, hγF, hβγ, hMin, Or.inr hwz⟩
          · exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz, k, hkW, γ, hγF, hβγ, hMin,
              Or.inr ((hω1Ord.mem ((hClub k hkW).1 hγF)).isTransitive _ hzγ hwz)⟩,
          fun z hz => hω1Ord.mem ((hSuccIff j z).mp hz).1⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
      · exact hω1Ord.isTransitive _ hδω1 hlt
      · exact heq ▸ hδω1
      · exact (ZFSet.mem_irrefl δ (hNextSub hgt)).elim
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := fun b hb => by
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W; exact hStage k
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq :=
    ⟨fun p hp => let ⟨n, hnW, hp'⟩ := mem_wfRecGraph.mp hp;
      hp' ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hp' ▸ hp⟩⟩,
     fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => let ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz; (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (by
        obtain ⟨b, hb, hdb⟩ := ZFSet.mem_sUnion.mp hgt
        exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hdb)).elim
  have hβkSub : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  have hα₀α : α₀ ∈ α := hβkSub 0 (hβ0Eq ▸ ZFSet.mem_insert _ _)
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, fun k hkW => ?_⟩, hα₀α⟩
  refine (hClub k hkW).2.2 α hαω1 (fun h => ZFSet.notMem_empty _ (h ▸ hα₀α)) fun ξ hξα => ?_
  obtain ⟨b, hb, hξb⟩ := ZFSet.mem_sUnion.mp hξα
  obtain ⟨n, hnb⟩ := mem_ran.mp hb
  obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn'W
  obtain ⟨γ₀, hγ₀F, hβγ₀⟩ := (hClub k hkW).2.1 (wfRec G (zfNat j)) (hStage j)
  have hne : { γ | γ ∈ apply F k ∧ wfRec G (zfNat j) ∈ γ }.Nonempty := ⟨γ₀, hγ₀F, hβγ₀⟩
  let γ := ZFSet.mem_wf.min _ hne
  obtain ⟨hγF, hβγ⟩ := ZFSet.mem_wf.min_mem _ hne
  have hMin : ∀ γ' ∈ γ, γ' ∈ apply F k → wfRec G (zfNat j) ∉ γ' := fun γ' hγ' hγ'F hβγ' =>
    ZFSet.mem_wf.not_lt_min { γ | γ ∈ apply F k ∧ wfRec G (zfNat j) ∈ γ } ⟨hγ'F, hβγ'⟩ hγ'
  have hγα : γ ∈ α := hβkSub (j + 1)
    ((hSuccIff j γ).mpr ⟨(hClub k hkW).1 hγF, k, hkW, γ, hγF, hβγ, hMin, Or.inl rfl⟩)
  exact ⟨γ, hγF, (hω1Ord.mem ((hClub k hkW).1 hγF)).isTransitive _ hβγ hξb, hγα⟩

/-- A countable intersection of clubs in `ω₁^M` (indexed by `F : ω → 𝒫^M(ω₁^M)` in `M`) is a club
in `ω₁^M`. -/
theorem isClubIn_iInter_omega {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F)
    (hClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n)) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M)
  have hApplyIff : ∀ n ∈ ZFSet.omega.{u}, ∀ D, ZFSet.pair n D ∈ F ↔ D = apply F n := fun n hn D =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hFFunc)
       ((dom_eq_of_isFunc hFFunc).symm ▸ hn)⟩
  have hCM : C ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ D ∈ ran (ρ 2), ZFSet.pair n D ∈ ρ 2 → ρ 0 ∈ D) :=
      PureDelta0.ball 1
        (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · intro h n hn
        exact h n hn (apply F n) (mem_ran.mpr ⟨n, (hApplyIff n hn _).mpr rfl⟩)
          ((hApplyIff n hn _).mpr rfl)
      · intro h n hn D _ hnD
        rw [(hApplyIff n hn D).mp hnD]; exact h n hn) hω1M
  refine ⟨hCM, fun α hα => (ZFSet.mem_sep.mp hα).1,
    fun α₀ hα₀ => isClubIn_iInter_omega_unbounded hFM hFFunc hClub hα₀,
    fun α hα hαne hUnb => ?_⟩
  refine ZFSet.mem_sep.mpr ⟨hα, fun n hnW => (hClub n hnW).2.2 α hα hαne fun β hβα => ?_⟩
  obtain ⟨γ, hγC, hβγ, hγα⟩ := hUnb β hβα
  exact ⟨γ, (ZFSet.mem_sep.mp hγC).2 n hnW, hβγ, hγα⟩

/-- Unboundedness part of `isClubIn_closedUnder_omega_prod`. -/
private theorem isClubIn_closedUnder_omega_prod_unbounded {φ : ZFSet.{u}} (hφM : φ ∈ M)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
      apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M), α₀ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPairφIff : ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ aleph1In M, ∀ v ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair n ξ) v ∈ φ ↔ v = apply φ (ZFSet.pair n ξ) := fun n hn ξ hξ _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφFunc)
       ((dom_eq_of_isFunc hφFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩)⟩
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  let β₀ := insert α₀ α₀
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hα₀M hα₀M
  have hβ₀ω1 : β₀ ∈ aleph1In M := succ_mem_aleph1 hα₀
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 3) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ β ∈ ran (ρ 2), ZFSet.pair m β ∈ ρ 2 ∧
        (ρ 0 ∈ β ∨ ∃ k ∈ ρ 4, ∃ ξ ∈ β, ∃ v ∈ ρ 5,
          ZFSet.pair (ZFSet.pair k ξ) v ∈ ρ 6 ∧ (ρ 0 = v ∨ ρ 0 ∈ v)))) :=
    ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 3)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.mem 2 0).or (PureDelta0.bex 6 (PureDelta0.bex 1 (PureDelta0.bex 9
            ((hPairMem 2 1 0 11).and ((PureDelta0.eq 5 0).or (PureDelta0.mem 5 0)))))))))))
  let l := [β₀, ZFSet.omega.{u}, aleph1In M, φ]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hω1M l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun z => (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ n, n = insert m m ∧ ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧
        (z ∈ β ∨ ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ β, ∃ v ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair k ξ) v ∈ φ ∧ (z = v ∨ z ∈ v)))) (aleph1In M)
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, hm, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccIff : ∀ j : ℕ, ∀ z, z ∈ wfRec G (zfNat.{u} (j + 1)) ↔
      z ∈ aleph1In M ∧ (z ∈ wfRec G (zfNat.{u} j) ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ wfRec G (zfNat.{u} j),
          z = apply φ (ZFSet.pair k ξ) ∨ z ∈ apply φ (ZFSet.pair k ξ)) := by
    intro j z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, ⟨h0, _⟩ | ⟨m, hm, hmeq, β, _, hmb, hOr⟩⟩
      · exact (ZFSet.notMem_empty (zfNat j) (h0 ▸ ZFSet.mem_insert (zfNat j) (zfNat j))).elim
      · obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (j + 1)))
        have hj' : j' = j := Nat.succ.inj (zfNat_injective hmeq.symm); subst hj'
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        refine ⟨hz, hOr.imp id fun ⟨k, hkW, ξ, hξβ, v, hv, hφv, hzv⟩ => ?_⟩
        have hvEq : v = apply φ (ZFSet.pair k ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ⟨k, hkW, ξ, hξβ, hvEq ▸ hzv⟩
    · rintro ⟨hz, hOr⟩
      refine ⟨hz, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat j),
        mem_ran.mpr ⟨zfNat j, mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩, hOr.imp id ?_⟩⟩
      rintro ⟨k, hkW, ξ, hξβ, hzv⟩
      have hξ1 : ξ ∈ aleph1In M := by
        rw [wfRec_eq] at hξβ; exact (ZFSet.mem_sep.mp hξβ).1
      have hv := apply_mem_codomain hφFunc (ZFSet.pair_mem_prod.mpr ⟨hkW, hξ1⟩)
      exact ⟨k, hkW, ξ, hξβ, _, hv, (hPairφIff k hkW ξ hξ1 _ hv).mpr rfl, hzv⟩
  have hStage : ∀ j : ℕ, wfRec G (zfNat.{u} j) ∈ aleph1In M := by
    intro j; induction j with
    | zero => rw [hβ0Eq]; exact hβ₀ω1
    | succ j ih =>
      let β := wfRec G (zfNat.{u} j)
      have hβM : β ∈ M := TransitiveModel.trans hω1M ih
      let img := ran (restrict φ (ZFSet.prod ZFSet.omega.{u} β))
      have hImgM : img ∈ M := ran_mem (restrict_mem hφM (TransitiveModel.prod_mem hW hβM))
      have hImgSub : img ⊆ aleph1In M := fun v hv => by
        obtain ⟨p, hp⟩ := mem_ran.mp hv
        exact (ZFSet.pair_mem_prod.mp (hφFunc.1 (mem_restrict.mp hp).1)).2
      have hResFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} β) img
          (restrict φ (ZFSet.prod ZFSet.omega.{u} β)) := by
        refine ⟨fun q hq => ?_, fun p hp => ?_⟩
        · obtain ⟨hqφ, p, hpDom, v, rfl⟩ := mem_restrict.mp hq
          exact ZFSet.pair_mem_prod.mpr ⟨hpDom, mem_ran.mpr ⟨p, hq⟩⟩
        · obtain ⟨k, hkW, ξ, hξβ, rfl⟩ := ZFSet.mem_prod.mp hp
          obtain ⟨v, hpv, hvU⟩ := hφFunc.2 (ZFSet.pair k ξ)
            (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩)
          exact ⟨v, mem_restrict.mpr ⟨hpv, _, hp, v, rfl⟩,
            fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
      have hDomCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} β) :=
        hasInjectionIn_trans (TransitiveModel.prod_mem hW hβM)
          (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hW hβM hW hW (hasInjectionIn_refl hW)
            (hasInjectionIn_of_mem_cardSuccIn hW ih))
          (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
      have hImgCnt : IsCountableIn M img :=
        hasInjectionIn_trans hImgM (TransitiveModel.prod_mem hW hβM) hW
          (hasInjectionIn_of_surjection_in_M hImgM (TransitiveModel.prod_mem hW hβM)
            (restrict_mem hφM (TransitiveModel.prod_mem hW hβM)) hResFunc (fun v hv =>
              let ⟨p, hpv⟩ := mem_ran.mp hv
              ⟨p, (ZFSet.pair_mem_prod.mp (hResFunc.1 hpv)).1, hpv⟩)) hDomCnt
      obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 hImgM hImgSub hImgCnt
      let bound := β ∪ δ
      have hBoundω1 : bound ∈ aleph1In M := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem ih) (hω1Ord.mem hδω1) with
          hlt | heq | hgt
        · have : bound = δ := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim (fun hz => (hω1Ord.mem hδω1).isTransitive _ hlt hz) id, Or.inr⟩
          rw [this]; exact hδω1
        · have : bound = δ := by ext z; simp only [heq, ZFSet.mem_union, or_self, bound, β]
          rw [this]; exact hδω1
        · have : bound = β := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim id (fun hz => (hω1Ord.mem ih).isTransitive _ hgt hz), Or.inl⟩
          rw [this]; exact ih
      have hNextSub : wfRec G (zfNat.{u} (j + 1)) ⊆ bound := fun z hz => by
        obtain ⟨_, hzβ | ⟨k, hkW, ξ, hξβ, hzEq | hzv⟩⟩ := (hSuccIff j z).mp hz
        · exact ZFSet.mem_union.mpr (Or.inl hzβ)
        · have hvImg : apply φ (ZFSet.pair k ξ) ∈ img := mem_ran.mpr ⟨ZFSet.pair k ξ,
            mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hφFunc)
              ((dom_eq_of_isFunc hφFunc).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩),
              _, ZFSet.pair_mem_prod.mpr ⟨hkW, hξβ⟩, _, rfl⟩⟩
          exact ZFSet.mem_union.mpr (Or.inr (hzEq ▸ hδBd _ hvImg))
        · have hvImg : apply φ (ZFSet.pair k ξ) ∈ img := mem_ran.mpr ⟨ZFSet.pair k ξ,
            mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hφFunc)
              ((dom_eq_of_isFunc hφFunc).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩),
              _, ZFSet.pair_mem_prod.mpr ⟨hkW, hξβ⟩, _, rfl⟩⟩
          exact ZFSet.mem_union.mpr (Or.inr ((hω1Ord.mem hδω1).isTransitive _ (hδBd _ hvImg) hzv))
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (j + 1))) :=
        ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
          obtain ⟨hzω1, hzβ | ⟨k, hkW, ξ, hξβ, hzEq | hzv⟩⟩ := (hSuccIff j z).mp hz
          · exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inl ((hω1Ord.mem ih).isTransitive _ hzβ hwz)⟩
          · rw [hzEq] at hwz hzω1
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inr ⟨k, hkW, ξ, hξβ, Or.inr hwz⟩⟩
          · have hvω1 := apply_mem_codomain hφFunc
              (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩)
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inr ⟨k, hkW, ξ, hξβ, Or.inr ((hω1Ord.mem hvω1).isTransitive _ hzv hwz)⟩⟩,
          fun z hz => hω1Ord.mem ((hSuccIff j z).mp hz).1⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hBoundω1) with hlt | heq | hgt
      · exact hω1Ord.isTransitive _ hBoundω1 hlt
      · exact heq ▸ hBoundω1
      · exact (ZFSet.mem_irrefl bound (hNextSub hgt)).elim
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := fun b hb => by
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W; exact hStage k
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq :=
    ⟨fun p hp => let ⟨n, hnW, hp'⟩ := mem_wfRecGraph.mp hp;
      hp' ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hp' ▸ hp⟩⟩,
     fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => let ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz; (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (by
        obtain ⟨b, hb, hdb⟩ := ZFSet.mem_sUnion.mp hgt
        exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hdb)).elim
  have hβkSub : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, fun k hkW ξ hξα => ?_⟩,
    hβkSub 0 (hβ0Eq ▸ ZFSet.mem_insert _ _)⟩
  obtain ⟨b, hb, hξb⟩ := ZFSet.mem_sUnion.mp hξα
  obtain ⟨n, hnb⟩ := mem_ran.mp hb
  obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn'W
  have hvω1 := apply_mem_codomain hφFunc
    (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ (hStage j) hξb⟩)
  exact hβkSub (j + 1) ((hSuccIff j _).mpr ⟨hvω1, Or.inr ⟨k, hkW, ξ, hξb, Or.inl rfl⟩⟩)

/-- For any function `φ : ω × ω₁^M → ω₁^M` in `M`, the closure set
`{ α ∈ ω₁^M | ∀ n ∈ ω, ∀ ξ ∈ α, φ(n, ξ) ∈ α }` is a club in `ω₁^M`. -/
theorem isClubIn_closedUnder_omega_prod {φ : ZFSet.{u}} (hφM : φ ∈ M)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
        apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPairφIff : ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ aleph1In M, ∀ v ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair n ξ) v ∈ φ ↔ v = apply φ (ZFSet.pair n ξ) := fun n hn ξ hξ _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφFunc)
       ((dom_eq_of_isFunc hφFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩)⟩
  let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
      apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)
  have hCM : C ∈ M := by
    have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ ξ ∈ ρ 0, ∀ v ∈ ρ 2, ZFSet.pair (ZFSet.pair n ξ) v ∈ ρ 3 → v ∈ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball 1 (PureDelta0.ball 4
        ((hPairMem 2 1 0 6).imp (PureDelta0.mem 0 3))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, φ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEq : C = ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
        ∀ v ∈ aleph1In M, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ → v ∈ α) (aleph1In M) := by
      ext α; simp only [C, ZFSet.mem_sep]
      refine and_congr_right fun hα => ⟨fun h n hn ξ hξ v hv hφv => ?_, fun h n hn ξ hξ => ?_⟩
      · rw [(hPairφIff n hn ξ (hω1Ord.isTransitive _ hα hξ) v hv).mp hφv]; exact h n hn ξ hξ
      · have hξ1 := hω1Ord.isTransitive _ hα hξ
        have hv := apply_mem_codomain hφFunc (ZFSet.pair_mem_prod.mpr ⟨hn, hξ1⟩)
        exact h n hn ξ hξ _ hv ((hPairφIff n hn ξ hξ1 _ hv).mpr rfl)
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  refine ⟨hCM, fun α hα => (ZFSet.mem_sep.mp hα).1,
    fun α₀ hα₀ => isClubIn_closedUnder_omega_prod_unbounded hφM hφFunc hα₀,
    fun α hα _ hUnb => ?_⟩
  refine ZFSet.mem_sep.mpr ⟨hα, fun n hnW ξ hξα => ?_⟩
  obtain ⟨γ, hγC, hξγ, hγα⟩ := hUnb ξ hξα
  exact (hω1Ord.mem hα).isTransitive _ hγα ((ZFSet.mem_sep.mp hγC).2 n hnW ξ hξγ)

/-- Helper: every nonempty countable `S ∈ M` with `S ⊆ B` receives a surjection from `ω`
inside `M`. -/
private theorem exists_surjection_omega_of_isCountableIn {S B : ZFSet.{u}}
    (hSM : S ∈ M) (hBM : B ∈ M) (hSB : S ⊆ B) (hCnt : IsCountableIn M S) (hne : ∃ s₀, s₀ ∈ S) :
    ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega.{u} B,
      ∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hCnt
  obtain ⟨s₀, hs₀S⟩ := hne
  have hs₀M : s₀ ∈ M := TransitiveModel.trans hSM hs₀S
  let g := ZFSet.sep (fun p => ∃ n s, p = ZFSet.pair n s ∧ n ∈ ZFSet.omega.{u} ∧ s ∈ B ∧
      (ZFSet.pair s n ∈ e ∨ ((∀ s' ∈ S, ZFSet.pair s' n ∉ e) ∧ s = s₀)))
    (ZFSet.prod ZFSet.omega.{u} B)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=w, 2=B, 3=e, 4=S, 5=s₀`
        ∃ n s, ρ 0 = ZFSet.pair n s ∧ n ∈ ρ 1 ∧ s ∈ ρ 2 ∧
          (ZFSet.pair s n ∈ ρ 3 ∨ ((∀ s' ∈ ρ 4, ZFSet.pair s' n ∉ ρ 3) ∧ s = ρ 5))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 7)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, B, e, S, s₀] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hBM)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} B g := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    by_cases hHit : ∃ s ∈ S, ZFSet.pair s n ∈ e
    · obtain ⟨s, hsS, hsn⟩ := hHit
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hsS⟩,
        n, s, rfl, hnW, hSB hsS, Or.inl hsn⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, hsn' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hs'S : s' ∈ S := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn')).1
        exact heInj.2 s' hs'S s hsS n hnW hsn' hsn
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s hsS hsn).elim
    · have hNo : ∀ s' ∈ S, ZFSet.pair s' n ∉ e := fun s' hs' h => hHit ⟨s', hs', h⟩
      refine ⟨s₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hs₀S⟩,
        n, s₀, rfl, hnW, hSB hs₀S, Or.inr ⟨hNo, rfl⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, hsn' | ⟨_, hEq⟩⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hNo s' (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn')).1 hsn').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
  refine ⟨g, (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hgM, hgFunc⟩, fun s hsS => ?_⟩
  obtain ⟨n, hsn, _⟩ := heInj.1.2 s hsS
  have hnW : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn)).2
  exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hsS⟩,
    n, s, rfl, hnW, hSB hsS, Or.inl hsn⟩⟩

/-- Helper 1 for Kunen's `♢* → ♢`: uniformly enumerate every `apply A α` by a function
`apply E α : ω → 𝒫^M(ω₁^M)` in `M`. -/
private theorem diamondStar_enum_exists {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A)
    (hACount : ∀ α ∈ aleph1In M, IsCountableIn M (apply A α)) :
    ∃ E ∈ M,
      ZFSet.IsFunc (aleph1In M)
        (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E ∧
      ∀ α ∈ aleph1In M, ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair n s ∈ apply E α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let Funs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))
  have hFunsM : Funs ∈ M := TransitiveModel.funsIn_mem hW hPow1M
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hFunsM
  have hSurjPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 1, ∃ n ∈ ρ 2, ZFSet.pair n s ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 2))
  let E := ZFSet.sep (fun p => ∃ α g, p = ZFSet.pair α g ∧ α ∈ aleph1In M ∧ g ∈ Funs ∧
      ∃ S ∈ ran A, ZFSet.pair α S ∈ A ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ g ∈ W ∧ (∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g) ∧
        ∀ ξ' ∈ ξ, ∀ g' ∈ Funs, ZFSet.pair ξ' g' ∈ W →
          ¬ (∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g')) (ZFSet.prod (aleph1In M) Funs)
  have hEM : E ∈ M := by
    let sh0 : ℕ → ℕ | 0 => 2 | 1 => 1 | _ => 10
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 3 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α g, ρ 0 = ZFSet.pair α g ∧ α ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair α S ∈ ρ 3 ∧
            ∃ ξ ∈ ρ 4, ZFSet.pair ξ g ∈ ρ 5 ∧ (∀ s ∈ S, ∃ n ∈ ρ 6, ZFSet.pair n s ∈ g) ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ ρ 2, ZFSet.pair ξ' g' ∈ ρ 5 →
              ¬ (∀ s ∈ S, ∃ n ∈ ρ 6, ZFSet.pair n s ∈ g')) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 9).and
            ((hSurjPred.reindex sh0).and
              (PureDelta0.ball 0 (PureDelta0.ball 7
                ((PureDelta0.pair_mem 1 0 11).imp (hSurjPred.reindex sh1).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, Funs, A, θ, W, ZFSet.omega] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hFunsM)
  have hEFunc : ZFSet.IsFunc (aleph1In M) Funs E := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    have hαA : ZFSet.pair α (apply A α) ∈ A :=
      pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα)
    have hSA := apply_mem_codomain hAFunc hα
    have hSsub : apply A α ⊆ TransitiveModel.powersetIn M (aleph1In M) :=
      ((TransitiveModel.mem_powersetIn hPow1M).mp hSA).2
    have hSM : apply A α ∈ M := apply_mem hAM (TransitiveModel.trans hω1M hα)
    have hExG : ∃ g ∈ Funs, ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g := by
      by_cases hne : ∃ s₀, s₀ ∈ apply A α
      · exact exists_surjection_omega_of_isCountableIn hSM hPow1M hSsub (hACount α hα) hne
      · let c0 := ZFSet.sep (fun p => ∃ n, p = ZFSet.pair n ∅) (ZFSet.prod ZFSet.omega.{u} {∅})
        have hc0M : c0 ∈ M := TransitiveModel.sep_mem_of_definable
          (((PureDelta0.bex_pair 0 (PureDelta0.isEmpty 0)).toDefinable1 (M := M) []
            (by simp)).of_iff fun ρ _ => by
              simp only [envCons_zero]
              exact ⟨fun ⟨n, y, hp, hy⟩ => ⟨n, hy ▸ hp⟩, fun ⟨n, hp⟩ => ⟨n, ∅, hp, rfl⟩⟩)
          (TransitiveModel.prod_mem hW
            (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)))
        have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (aleph1In M) :=
          (TransitiveModel.mem_powersetIn hω1M).mpr
            ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
        have hc0F : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) c0 :=
          ⟨fun p hp => by
            obtain ⟨_, n, rfl⟩ := ZFSet.mem_sep.mp hp
            exact ZFSet.pair_mem_prod.mpr
              ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hp).1).1, h0Pow⟩,
           fun n hnW => ⟨∅, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.mem_singleton.mpr rfl⟩, n, rfl⟩,
            fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_sep.mp hy).2.choose_spec).2⟩⟩
        exact ⟨c0, (TransitiveModel.mem_funsIn hW hPow1M).mpr ⟨hc0M, hc0F⟩,
          fun s hs => (hne ⟨s, hs⟩).elim⟩
    obtain ⟨g₀, hg₀F, hg₀S⟩ := hExG
    obtain ⟨ξ₀, hξ₀θ, hξ₀g₀⟩ := hWSurj g₀ hg₀F
    have hne : { ξ | ξ ∈ θ ∧ ∃ g ∈ Funs, ZFSet.pair ξ g ∈ W ∧
        ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g }.Nonempty :=
      ⟨ξ₀, hξ₀θ, g₀, hg₀F, hξ₀g₀, hg₀S⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, g, hgF, hξg, hgS⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ ξ' ∈ ξ, ∀ g' ∈ Funs, ZFSet.pair ξ' g' ∈ W →
        ¬ (∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g') :=
      fun ξ' hξ' g' hg'F hξ'g' hg'S => ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ θ ∧ ∃ g ∈ Funs, ZFSet.pair ξ g ∈ W ∧
          ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g }
        ⟨hθOrd.isTransitive _ hξθ hξ', g', hg'F, hξ'g', hg'S⟩ hξ'
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hgF⟩, α, g, rfl, hα, hgF,
        apply A α, mem_ran.mpr ⟨α, hαA⟩, hαA, ξ, hξθ, hξg, hgS, hMin⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'F, S', _, hαS', ξ', hξ'θ, hξ'g', hg'S, hMin'⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hS'Eq : S' = apply A α := (isFunction_of_isFunc hAFunc).2 α S' _ hαS' hαA
    subst hS'Eq
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt g' hg'F hξ'g' hg'S).elim
      · exact heq
      · exact (hMin' ξ hgt g hgF hξg hgS).elim
    exact (isFunction_of_isFunc hWFunc).2 ξ g' g (hξEq ▸ hξ'g') hξg
  refine ⟨E, hEM, hEFunc, fun α hα s hs => ?_⟩
  have hαE := pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hα)
  obtain ⟨_, _, _, hp, _, _, S, _, hαS, _, _, _, hESurj, _⟩ := ZFSet.mem_sep.mp hαE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hSEq : S = apply A α := (isFunction_of_isFunc hAFunc).2 α S _ hαS
    (pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα))
  exact hESurj s (hSEq ▸ hs)

/-- Helper 2 for Kunen's `♢* → ♢`: for each `n ∈ ω`, the decoded sequence
`D n : α ↦ { ξ ∈ α | φ(n, ξ) ∈ E(α)(n) }` lives in `M`. -/
private theorem diamondStar_decode_exists {E φ : ZFSet.{u}} (hEM : E ∈ M) (hφM : φ ∈ M)
    (hEFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    {n : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u}) :
    let decode (α : ZFSet.{u}) :=
      ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
    ∃ Dn ∈ M,
      ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) Dn ∧
      ∀ α ∈ aleph1In M, apply Dn α = decode α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hnM : n ∈ M := TransitiveModel.trans hW hnW
  let decode (α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  let Dn := ZFSet.sep (fun p => ∃ α d, p = ZFSet.pair α d ∧ α ∈ aleph1In M ∧ d = decode α)
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)))
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hDecRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α d, ρ 0 = ZFSet.pair α d ∧ α ∈ ρ 1 ∧
        ∃ g ∈ ran (ρ 2), ZFSet.pair α g ∈ ρ 2 ∧ ∃ s ∈ ran g, ZFSet.pair (ρ 3) s ∈ g ∧
          (∀ ξ ∈ d, ξ ∈ α ∧ ∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 3) ξ) v ∈ ρ 4) ∧
          (∀ ξ ∈ α, (∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 3) ξ) v ∈ ρ 4) → ξ ∈ d)) :=
    PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
        (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 7 0 1).and
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 4).and
            (PureDelta0.bex 1 (hPairMem 9 1 0 10)))).and
           (PureDelta0.ball 3 ((PureDelta0.bex 1 (hPairMem 9 1 0 10)).imp
            (PureDelta0.mem 0 3)))))))))
  have hD1 := hDecRaw.toDefinable1 (M := M) [aleph1In M, E, n, φ] (fun x hx => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption)
  have hDM' : Dn ∈ M := by
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hω1M hPow1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => exists_congr fun d => and_congr_right fun _ =>
      and_congr_right fun hα => ?_
    have hαE : ZFSet.pair α (apply E α) ∈ E :=
      pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hα)
    have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hα)).2
    have hns : ZFSet.pair n (apply (apply E α) n) ∈ apply E α :=
      pair_apply_mem (isFunction_of_isFunc hEgF) ((dom_eq_of_isFunc hEgF).symm ▸ hnW)
    constructor
    · rintro ⟨g, _, hαg, s, _, hns', h1, h2⟩
      have hgEq : g = apply E α := (isFunction_of_isFunc hEFunc).2 α g _ hαg hαE
      subst hgEq
      have hsEq : s = apply (apply E α) n := (isFunction_of_isFunc hEgF).2 n s _ hns' hns
      subst hsEq
      ext ξ; rw [ZFSet.mem_sep]
      constructor
      · intro hξd; obtain ⟨hξα, v, hvs, hφv⟩ := h1 ξ hξd
        have hvEq : v = apply φ (ZFSet.pair n ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ⟨hξα, hvEq ▸ hvs⟩
      · rintro ⟨hξα, hMem⟩
        exact h2 ξ hξα ⟨apply φ (ZFSet.pair n ξ), hMem,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩
    · intro hdeq; rw [hdeq]
      refine ⟨apply E α, mem_ran.mpr ⟨α, hαE⟩, hαE, apply (apply E α) n,
        mem_ran.mpr ⟨n, hns⟩, hns, fun ξ hξ => ?_, fun ξ hξα ⟨v, hvs, hφv⟩ => ?_⟩
      · obtain ⟨hξα, hMem⟩ := ZFSet.mem_sep.mp hξ
        exact ⟨hξα, apply φ (ZFSet.pair n ξ), hMem,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩
      · have hvEq : v = apply φ (ZFSet.pair n ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ZFSet.mem_sep.mpr ⟨hξα, hvEq ▸ hvs⟩
  have hDFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) Dn := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    have hDecM : decode α ∈ M := by
      have hSαM : apply (apply E α) n ∈ M :=
        apply_mem (apply_mem hEM (TransitiveModel.trans hω1M hα)) hnM
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ v ∈ ρ 1, ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) v ∈ ρ 3) :=
        PureDelta0.bex 1 (hPairMem 3 1 0 4)
      have hP1 := hRaw.toDefinable1 (M := M) [apply (apply E α) n, n, φ] (fun x hx => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl <;> assumption)
      have hEq : decode α = ZFSet.sep (fun ξ =>
          ∃ v ∈ apply (apply E α) n, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ) α := by
        ext ξ; simp only [decode, ZFSet.mem_sep]
        refine and_congr_right fun hξα => ⟨fun h => ⟨_, h,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩,
          fun ⟨v, hvs, hφv⟩ => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hP1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.trans hω1M hα)
    have hDecPow : decode α ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨hDecM, fun ξ hξ => hω1Ord.isTransitive _ hα (ZFSet.mem_sep.mp hξ).1⟩
    refine ⟨decode α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hDecPow⟩,
      α, decode α, rfl, hα, rfl⟩, fun d hd => ?_⟩
    obtain ⟨_, _, _, hp, _, rfl⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  refine ⟨Dn, hDM', hDFunc, fun α hα => ?_⟩
  have hMem : ZFSet.pair α (apply Dn α) ∈ Dn :=
    pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hα)
  obtain ⟨_, _, _, hp, _, hEq⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq

/-- Helper 3 for Kunen's `♢* → ♢`: given that every decoded sequence `n` fails `♢`, pick a single
sequence `seqXC : ω → 𝒫^M(ω₁^M) × 𝒫^M(ω₁^M)` in `M` witnessing the failures. -/
private theorem diamondStar_counterexample_seq {E φ : ZFSet.{u}} (hEM : E ∈ M) (hφM : φ ∈ M)
    (hEFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    (hFail : ∀ n ∈ ZFSet.omega.{u},
      ∃ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ Cn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsClubIn M Cn ∧ ∀ α ∈ Cn,
          ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α ≠ Xn ∩ α) :
    ∃ seqXC ∈ M,
      ZFSet.IsFunc ZFSet.omega.{u}
        (ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
          (TransitiveModel.powersetIn M (aleph1In M))) seqXC ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ Xn Cn,
        ZFSet.pair n (ZFSet.pair Xn Cn) ∈ seqXC ∧ IsClubIn M Cn ∧
        ∀ α ∈ Cn,
          ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α ≠ Xn ∩ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let decode (n α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  obtain ⟨η, hηM, hηOrd, W₂, hW₂M, hW₂Func, hW₂Surj⟩ :=
    TransitiveModel.choice (TransitiveModel.prod_mem hPow1M hPow1M)
  have hClubPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 1 ∧ (∀ α ∈ ρ 1, ∃ β ∈ ρ 0, α ∈ β) ∧
      ∀ α ∈ ρ 1, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) :=
    (PureDelta0.subset 0 1).and ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball 1 ((PureDelta0.isEmpty 0).not.imp
        ((PureDelta0.ball 0 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp
          (PureDelta0.mem 0 1)))))
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hFailPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ Xn Cn, ρ 0 = ZFSet.pair Xn Cn ∧
        (Cn ⊆ ρ 2 ∧ (∀ α ∈ ρ 2, ∃ β ∈ Cn, α ∈ β) ∧
          ∀ α ∈ ρ 2, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
        ∀ α ∈ Cn, ∃ g ∈ ran (ρ 3), ZFSet.pair α g ∈ ρ 3 ∧ ∃ s ∈ ran g, ZFSet.pair (ρ 1) s ∈ g ∧
          ∃ ξ ∈ α,
            ((∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 1) ξ) v ∈ ρ 4) ∧ ξ ∉ Xn) ∨
            ((∀ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 1) ξ) v ∉ ρ 4) ∧ ξ ∈ Xn)) := by
    let shC : ℕ → ℕ | 0 => 0 | _ => 4
    have hDisj := PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 1 0 7).and
      (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 6 0 1).and
        (PureDelta0.bex 2
          (((PureDelta0.bex 1 (hPairMem 8 1 0 11)).and (PureDelta0.mem 0 5).not).or
           ((PureDelta0.ball 1 (hPairMem 8 1 0 11).not).and (PureDelta0.mem 0 5)))))))
    exact PureDelta0.bex_pair 0 ((hClubPred.reindex shC).and (PureDelta0.ball 0 hDisj))
  let FFail (n q : ZFSet.{u}) : Prop :=
    ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ IsClubIn M Cn ∧ ∀ α ∈ Cn, decode n α ≠ Xn ∩ α
  have hFailIff : ∀ n ∈ ZFSet.omega.{u}, ∀ q, FFail n q ↔
      ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧
        (Cn ⊆ aleph1In M ∧ (∀ α ∈ aleph1In M, ∃ β ∈ Cn, α ∈ β) ∧
          ∀ α ∈ aleph1In M, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
        ∀ α ∈ Cn, ∃ g ∈ ran E, ZFSet.pair α g ∈ E ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
          ∃ ξ ∈ α,
            ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ) ∧ ξ ∉ Xn) ∨
            ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ) v ∉ φ) ∧ ξ ∈ Xn) := by
    intro n hnW q
    refine exists_congr fun Xn => exists_congr fun Cn => and_congr_right fun _ =>
      and_congr_right fun hClub => forall_congr' fun α => imp_congr_right fun hαC => ?_
    have hαω1 := hClub.1 hαC
    have hαE := pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hαω1)
    have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hαω1)).2
    have hns := pair_apply_mem (isFunction_of_isFunc hEgF) ((dom_eq_of_isFunc hEgF).symm ▸ hnW)
    constructor
    · intro hne
      have hDiff : ∃ ξ ∈ α, (ξ ∈ decode n α ∧ ξ ∉ Xn) ∨ (ξ ∉ decode n α ∧ ξ ∈ Xn) := by
        by_contra hall; push Not at hall
        apply hne; ext ξ; rw [ZFSet.mem_inter]
        constructor
        · intro hξ; have hξα := (ZFSet.mem_sep.mp hξ).1
          exact ⟨(hall ξ hξα).1 hξ, hξα⟩
        · rintro ⟨hξX, hξα⟩; by_contra hnD; exact (hall ξ hξα).2 hnD hξX
      obtain ⟨ξ, hξα, hOr⟩ := hDiff
      refine ⟨apply E α, mem_ran.mpr ⟨α, hαE⟩, hαE, apply (apply E α) n, mem_ran.mpr ⟨n, hns⟩, hns,
        ξ, hξα, ?_⟩
      rcases hOr with ⟨hξD, hξnX⟩ | ⟨hξnD, hξX⟩
      · exact Or.inl ⟨⟨apply φ (ZFSet.pair n ξ), (ZFSet.mem_sep.mp hξD).2,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hαω1 hξα⟩)⟩, hξnX⟩
      · refine Or.inr ⟨fun v hvs hφv => hξnD (ZFSet.mem_sep.mpr ⟨hξα, ?_⟩), hξX⟩
        exact (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs
    · rintro ⟨g, _, hαg, s, _, hns', ξ, hξα, hOr⟩ hEq
      have hgEq : g = apply E α := (isFunction_of_isFunc hEFunc).2 α g _ hαg hαE; subst hgEq
      have hsEq : s = apply (apply E α) n :=
        (isFunction_of_isFunc hEgF).2 n s _ hns' hns; subst hsEq
      rcases hOr with ⟨⟨v, hvs, hφv⟩, hξnX⟩ | ⟨hNo, hξX⟩
      · have hξD : ξ ∈ decode n α := ZFSet.mem_sep.mpr
          ⟨hξα, (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs⟩
        rw [hEq, ZFSet.mem_inter] at hξD; exact hξnX hξD.1
      · have hξD : ξ ∈ decode n α := by rw [hEq]; exact ZFSet.mem_inter.mpr ⟨hξX, hξα⟩
        exact hNo (apply φ (ZFSet.pair n ξ)) (ZFSet.mem_sep.mp hξD).2
          (pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hαω1 hξα⟩))
  let P2 := ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
    (TransitiveModel.powersetIn M (aleph1In M))
  have hP2M : P2 ∈ M := TransitiveModel.prod_mem hPow1M hPow1M
  let seqXC := ZFSet.sep (fun p => ∃ n q, p = ZFSet.pair n q ∧ n ∈ ZFSet.omega.{u} ∧ q ∈ P2 ∧
      ∃ ξ ∈ η, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q ∧
        ∀ ξ' ∈ ξ, ∀ q' ∈ P2, ZFSet.pair ξ' q' ∈ W₂ → ¬ FFail n q') (ZFSet.prod ZFSet.omega.{u} P2)
  have hSeqXCM : seqXC ∈ M := by
    let sh0 : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 8 | 3 => 9 | _ => 10
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 4 | 2 => 10 | 3 => 11 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n q, ρ 0 = ZFSet.pair n q ∧ n ∈ ρ 1 ∧ q ∈ ρ 2 ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∃ Xn Cn, q = ZFSet.pair Xn Cn ∧
              (Cn ⊆ ρ 5 ∧ (∀ α ∈ ρ 5, ∃ β ∈ Cn, α ∈ β) ∧
                ∀ α ∈ ρ 5, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
              ∀ α ∈ Cn, ∃ g ∈ ran (ρ 6), ZFSet.pair α g ∈ ρ 6 ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
                ∃ ξ₀ ∈ α,
                  ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∈ ρ 7) ∧ ξ₀ ∉ Xn) ∨
                  ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∉ ρ 7) ∧ ξ₀ ∈ Xn)) ∧
            ∀ ξ' ∈ ξ, ∀ q' ∈ ρ 2, ZFSet.pair ξ' q' ∈ ρ 4 →
              ¬ (∃ Xn Cn, q' = ZFSet.pair Xn Cn ∧
                (Cn ⊆ ρ 5 ∧ (∀ α ∈ ρ 5, ∃ β ∈ Cn, α ∈ β) ∧
                  ∀ α ∈ ρ 5, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
                ∀ α ∈ Cn, ∃ g ∈ ran (ρ 6), ZFSet.pair α g ∈ ρ 6 ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
                  ∃ ξ₀ ∈ α,
                    ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∈ ρ 7) ∧ ξ₀ ∉ Xn) ∨
                    ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∉ ρ 7) ∧ ξ₀ ∈ Xn))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
          ((hFailPred.reindex sh0).and
            (PureDelta0.ball 0 (PureDelta0.ball 6
              ((PureDelta0.pair_mem 1 0 9).imp (hFailPred.reindex sh1).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, P2, η, W₂, aleph1In M, E, φ]
      (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => exists_congr fun q => and_congr_right fun _ =>
        and_congr_right fun hnW => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr (hFailIff n hnW q).symm (forall_congr' fun _ => imp_congr_right fun _ =>
          forall_congr' fun q' => imp_congr_right fun _ => imp_congr_right fun _ =>
            not_congr (hFailIff n hnW q').symm)) (TransitiveModel.prod_mem hW hP2M)
  have hSeqXCFunc : ZFSet.IsFunc ZFSet.omega.{u} P2 seqXC := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    obtain ⟨Xn, hXnP, Cn, hCnP, hCnClub, hCnFail⟩ := hFail n hnW
    obtain ⟨ξ₀, hξ₀η, hξ₀q⟩ := hW₂Surj (ZFSet.pair Xn Cn) (ZFSet.pair_mem_prod.mpr ⟨hXnP, hCnP⟩)
    have hne : { ξ | ξ ∈ η ∧ ∃ q ∈ P2, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q }.Nonempty :=
      ⟨ξ₀, hξ₀η, ZFSet.pair Xn Cn, ZFSet.pair_mem_prod.mpr ⟨hXnP, hCnP⟩, hξ₀q,
        Xn, Cn, rfl, hCnClub, hCnFail⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξη, q, hqP2, hξq, hqF⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ ξ' ∈ ξ, ∀ q' ∈ P2, ZFSet.pair ξ' q' ∈ W₂ → ¬ FFail n q' :=
      fun ξ' hξ' q' hq'P hξ'q' hq'F => ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ η ∧ ∃ q ∈ P2, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q }
        ⟨hηOrd.isTransitive _ hξη hξ', q', hq'P, hξ'q', hq'F⟩ hξ'
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqP2⟩, n, q, rfl, hnW, hqP2,
      ξ, hξη, hξq, hqF, hMin⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, hp, _, hq'P, ξ', hξ'η, hξ'q', hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hηOrd.mem hξ'η) (hηOrd.mem hξη) with hlt | heq | hgt
      · exact (hMin ξ' hlt q' hq'P hξ'q' hq'F).elim
      · exact heq
      · exact (hMin' ξ hgt q hqP2 hξq hqF).elim
    exact (isFunction_of_isFunc hW₂Func).2 ξ q' q (hξEq ▸ hξ'q') hξq
  refine ⟨seqXC, hSeqXCM, hSeqXCFunc, fun n hnW => ?_⟩
  have hnq := pair_apply_mem (isFunction_of_isFunc hSeqXCFunc)
    ((dom_eq_of_isFunc hSeqXCFunc).symm ▸ hnW)
  obtain ⟨_, _, _, hp, _, _, _, _, _, ⟨Xn, Cn, rfl, hClub, hDisj⟩, _⟩ := ZFSet.mem_sep.mp hnq
  obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp
  exact ⟨Xn, Cn, hEq ▸ hnq, hClub, hDisj⟩

/-- **Kunen's Theorem (`♢* → ♢` in ZFC)**: inside any `[TransitiveModel M]`, `DiamondStarIn M`
implies `DiamondIn M`. -/
theorem diamondStarIn_implies_diamondIn (hDS : DiamondStarIn M) : DiamondIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  obtain ⟨A, hAM, hAFunc, hACount, hAGuess⟩ := hDS
  -- Step 1: Injection `φ : ω × ω₁^M ↪ ω₁^M` in `M`.
  obtain ⟨φ₀, hφ₀M, hφ₀Inj⟩ :=
    hasInjectionIn_card_prod_self hω1M (isCardinalIn_alephNatIn 1) (omega_subset_alephNatIn 1)
  have hProdM : ZFSet.prod ZFSet.omega.{u} (aleph1In M) ∈ M := TransitiveModel.prod_mem hW hω1M
  let φ := restrict φ₀ (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
  have hφM : φ ∈ M := restrict_mem hφ₀M hProdM
  have hφInj : IsInjection (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ := by
    have hSub : ZFSet.prod ZFSet.omega.{u} (aleph1In M) ⊆ ZFSet.prod (aleph1In M) (aleph1In M) :=
      fun p hp => by
        obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hn, hξ⟩
    refine ⟨⟨fun q hq => ?_, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ v hv h1 h2 =>
      hφ₀Inj.2 p₁ (hSub hp₁) p₂ (hSub hp₂) v hv (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    · obtain ⟨hq0, p, hp, v, rfl⟩ := mem_restrict.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hφ₀Inj.1.1 hq0)).2⟩
    · obtain ⟨v, hpv, hvU⟩ := hφ₀Inj.1.2 p (hSub hp)
      exact ⟨v, mem_restrict.mpr ⟨hpv, p, hp, v, rfl⟩, fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
  -- Step 2: Uniform enumeration `E : ω₁^M → (ω → 𝒫^M(ω₁^M))` of every `apply A α`.
  obtain ⟨E, hEM, hEFunc, hESurj⟩ :=
    diamondStar_enum_exists hAM hAFunc (fun α hα => (hACount α hα).1)
  let decode (n α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  -- Step 3: If no `n ∈ ω` gives a `♢`-sequence, assemble a single sequence `seqXC` of failures.
  by_contra hNoD
  have hFail : ∀ n ∈ ZFSet.omega.{u},
      ∃ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ Cn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsClubIn M Cn ∧ ∀ α ∈ Cn, decode n α ≠ Xn ∩ α := by
    intro n hnW
    obtain ⟨Dn, hDnM, hDnFunc, hDnApp⟩ := diamondStar_decode_exists hEM hφM hEFunc hφInj.1 hnW
    have hNotStat : ¬ ∀ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsStationaryIn M (ZFSet.sep (fun α => apply Dn α = Xn ∩ α) (aleph1In M)) := fun hAll =>
      hNoD ⟨Dn, hDnM, hDnFunc, fun α hα => by
        rw [hDnApp α hα]; exact fun _ h => (ZFSet.mem_sep.mp h).1, hAll⟩
    push Not at hNotStat
    obtain ⟨Xn, hXnP, hNotS⟩ := hNotStat
    simp only [IsStationaryIn, not_and, not_forall, not_exists] at hNotS
    obtain ⟨Cn, hCnM, hCnClub, hDisj⟩ := hNotS (fun _ h => (ZFSet.mem_sep.mp h).1)
    refine ⟨Xn, hXnP, Cn, (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hCnM, hCnClub.1⟩,
      hCnClub, fun α hαC hEq => hDisj α (ZFSet.mem_sep.mpr ⟨hCnClub.1 hαC, by
        rw [hDnApp α (hCnClub.1 hαC)]; exact hEq⟩) hαC⟩
  obtain ⟨seqXC, hSeqXCM, hSeqXCFunc, hSeqXCProp⟩ :=
    diamondStar_counterexample_seq hEM hφM hEFunc hφInj.1 hFail
  -- Step 4: Extract `F : ω → 𝒫(ω₁)` (clubs `C_n`) and `X ⊆ ω₁` (coding all `X_n` via `φ`).
  let F := ZFSet.sep (fun p => ∃ n Cn, p = ZFSet.pair n Cn ∧ n ∈ ZFSet.omega.{u} ∧
      ∃ q ∈ ran seqXC, ZFSet.pair n q ∈ seqXC ∧ ∃ Xn, q = ZFSet.pair Xn Cn)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)))
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n Cn, ρ 0 = ZFSet.pair n Cn ∧ n ∈ ρ 1 ∧
          ∃ q ∈ ran (ρ 2), ZFSet.pair n q ∈ ρ 2 ∧ ∃ Xn Cn', q = ZFSet.pair Xn Cn' ∧ Cn' = Cn) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
        (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seqXC] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => exists_congr fun Cn => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun q => and_congr_right fun _ =>
        and_congr_right fun _ => ⟨fun ⟨Xn, _, hq, rfl⟩ => ⟨Xn, hq⟩,
          fun ⟨Xn, hq⟩ => ⟨Xn, Cn, hq, rfl⟩⟩) (TransitiveModel.prod_mem hW hPow1M)
  have hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    have hnq : ZFSet.pair n (apply seqXC n) ∈ seqXC :=
      pair_apply_mem (isFunction_of_isFunc hSeqXCFunc) ((dom_eq_of_isFunc hSeqXCFunc).symm ▸ hnW)
    obtain ⟨Xn, _, Cn, hCnP, hqEq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hSeqXCFunc hnW)
    refine ⟨Cn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hCnP⟩,
      n, Cn, rfl, hnW, apply seqXC n, mem_ran.mpr ⟨n, hnq⟩, hnq, Xn, hqEq⟩, fun C' hC' => ?_⟩
    obtain ⟨_, _, _, hp, _, q', _, hnq', Xn', hq'Eq⟩ := ZFSet.mem_sep.mp hC'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqeq : q' = apply seqXC n := (isFunction_of_isFunc hSeqXCFunc).2 n q' _ hnq' hnq
    exact (ZFSet.pair_inj.mp (hq'Eq.symm.trans (hqeq.trans hqEq))).2
  have hFClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n) ∧
      ∃ Xn, ZFSet.pair n (ZFSet.pair Xn (apply F n)) ∈ seqXC ∧
        ∀ α ∈ apply F n, decode n α ≠ Xn ∩ α := by
    intro n hnW
    have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
    obtain ⟨_, _, _, hp, _, q, _, hnq, Xn, rfl⟩ := ZFSet.mem_sep.mp hnF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨Xn', Cn', hnq', hClub, hDisj⟩ := hSeqXCProp n hnW
    have hqEq := (isFunction_of_isFunc hSeqXCFunc).2 n _ _ hnq hnq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqEq
    exact ⟨hClub, Xn, hnq, hDisj⟩
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  let X := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ ran seqXC, ZFSet.pair n q ∈ seqXC ∧
      ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ ∃ ξ ∈ Xn, ZFSet.pair (ZFSet.pair n ξ) z ∈ φ) (aleph1In M)
  have hXM : X ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ q ∈ ran (ρ 2), ZFSet.pair n q ∈ ρ 2 ∧
          ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ ∃ ξ ∈ Xn, ZFSet.pair (ZFSet.pair n ξ) (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_pair 0 (PureDelta0.bex 1 (hPairMem 4 0 5 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seqXC, φ] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  have hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M) :=
    (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hXM, fun _ h => (ZFSet.mem_sep.mp h).1⟩
  -- Step 5: Intersect `C_φ`, `C_X`, and `⋂_{n ∈ ω} C_n` to obtain a contradiction.
  obtain ⟨hCφM, hCφClub⟩ := isClubIn_closedUnder_omega_prod hφM hφInj.1
  obtain ⟨CX, hCXM, hCXClub, hCXGuess⟩ := hAGuess X hXP
  obtain ⟨hCFM, hCFClub⟩ := isClubIn_iInter_omega hFM hFFunc (fun n hn => (hFClub n hn).1)
  have hC1M := TransitiveModel.inter_mem hCφM hCXM
  have hC1Club := isClubIn_inter hCφM hCXM hCφClub hCXClub
  have hCAllM := TransitiveModel.inter_mem hC1M hCFM
  have hCAllClub := isClubIn_inter hC1M hCFM hC1Club hCFClub
  obtain ⟨α, hαAll, _⟩ := hCAllClub.2.1 ∅
    (hω1Ord.isTransitive _ (alephNatIn_mem_succ 0) (zfNat_mem_omega 0))
  obtain ⟨hα1, hαCF⟩ := ZFSet.mem_inter.mp hαAll
  obtain ⟨hαφ, hαCX⟩ := ZFSet.mem_inter.mp hα1
  have hαω1 := hCAllClub.1 hαAll
  obtain ⟨n, hnW, hnXα⟩ := hESurj α hαω1 (X ∩ α) (hCXGuess α hαCX)
  have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hαω1)).2
  have hAppEn : apply (apply E α) n = X ∩ α := (apply_eq_of_mem (isFunction_of_isFunc hEgF) hnXα)
  obtain ⟨_, Xn, hnq, hDisj⟩ := hFClub n hnW
  have hαCn : α ∈ apply F n := (ZFSet.mem_sep.mp hαCF).2 n hnW
  apply hDisj α hαCn
  ext ξ; rw [ZFSet.mem_sep, ZFSet.mem_inter, hAppEn, ZFSet.mem_inter]
  constructor
  · rintro ⟨hξα, hφX, _⟩
    obtain ⟨_, n', hn'W, q', _, hn'q', Xn', Cn', rfl, ξ', hξ'X', hφ'⟩ := ZFSet.mem_sep.mp hφX
    have hξ1 := hω1Ord.isTransitive _ hαω1 hξα
    have hξ'1 : ξ' ∈ aleph1In M :=
      ((TransitiveModel.mem_powersetIn hω1M).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hSeqXCFunc.1 hn'q')).2).1).2 hξ'X'
    have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hn'W, hξ'1⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩)
      (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hqEq := (isFunction_of_isFunc hSeqXCFunc).2 n' _ _ hn'q' hnq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact ⟨hξ'X', hξα⟩
  · rintro ⟨hξXn, hξα⟩
    have hξ1 := hω1Ord.isTransitive _ hαω1 hξα
    have hφMem : apply φ (ZFSet.pair n ξ) ∈ α := (ZFSet.mem_sep.mp hαφ).2 n hnW ξ hξα
    have hφX : apply φ (ZFSet.pair n ξ) ∈ X := ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩),
        n, hnW, ZFSet.pair Xn (apply F n), mem_ran.mpr ⟨n, hnq⟩, hnq, Xn, apply F n, rfl,
        ξ, hξXn, pair_apply_mem (isFunction_of_isFunc hφInj.1)
          ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩)⟩
    exact ⟨hξα, hφX, hφMem⟩

/-! ### Section 5: Model 1 — The Constructible CTM and Its Consequences -/

/-- **Jensen's `♢` in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`DiamondIn M`. -/
theorem diamondIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondIn M :=
  diamondStarIn_implies_diamondIn (diamondStarIn_of_satisfies_axL hAx)

/-- **Model 1 (Constructible CTM)**: there exists a countable transitive model of `ZFC + V = L`,
which satisfies `GCH`, `♢*`, and `♢`. -/
theorem exists_ctm_constructible :
    ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} ∧
      GCHIn M.carrier ∧ DiamondStarIn M.carrier ∧ DiamondIn M.carrier := by
  obtain ⟨M, hAx⟩ := exists_ctm_axL.{u}
  exact ⟨M, hAx, gchIn_of_satisfies_axL hAx, diamondStarIn_of_satisfies_axL hAx,
    diamondIn_of_satisfies_axL hAx⟩

/-- Model existence for `CH` (from `L`). -/
theorem exists_ctm_ch_constructible : ∃ M : CTM.{u}, CHIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, gchIn_implies_chIn hGCH⟩

/-- Model existence for `¬ (𝔠 = ℵ₂)` (from `L`). -/
theorem exists_ctm_not_continuumEqAleph2 : ∃ M : CTM.{u}, ¬ ContinuumEqAleph2In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumEqAleph2In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ₂ < 𝔠)` (from `L`). -/
theorem exists_ctm_not_continuumGtAleph2 : ∃ M : CTM.{u}, ¬ ContinuumGtAleph2In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumGtAleph2In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ_ω ≤ 𝔠)` (from `L`). -/
theorem exists_ctm_not_continuumGeAlephOmega :
    ∃ M : CTM.{u}, ¬ ContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_continuumGeAlephOmegaIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `¬ (ℵ_ω ≤ 2^𝔠)` (from `L`). -/
theorem exists_ctm_not_powerContinuumGeAlephOmega :
    ∃ M : CTM.{u}, ¬ PowerContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, gchIn_implies_not_powerContinuumGeAlephOmegaIn hGCH⟩

/-- Model existence for `¬ (2^{ℵ₁} = 𝔠)` (from `L`). -/
theorem exists_ctm_not_powerAleph1EqContinuum :
    ∃ M : CTM.{u}, ¬ PowerAleph1EqContinuumIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_not_powerAleph1EqContinuumIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔟 = ℵ₁` (from `L`). -/
theorem exists_ctm_boundingNumberEqAleph1 : ∃ M : CTM.{u}, BoundingNumberEqAleph1In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_boundingNumberEqAleph1In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔱 = ℵ₁` (from `L`). -/
theorem exists_ctm_towerNumberEqAleph1 : ∃ M : CTM.{u}, TowerNumberEqAleph1In M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_towerNumberEqAleph1In (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `𝔱 = 𝔠` (from `L`). -/
theorem exists_ctm_towerNumberEqContinuum : ∃ M : CTM.{u}, TowerNumberEqContinuumIn M.carrier :=
  let ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  ⟨M, chIn_implies_towerNumberEqContinuumIn (gchIn_implies_chIn hGCH)⟩

/-- Model existence for `♢` (from `L`). -/
theorem exists_ctm_diamond : ∃ M : CTM.{u}, DiamondIn M.carrier :=
  let ⟨M, _, _, _, hD⟩ := exists_ctm_constructible.{u}
  ⟨M, hD⟩

/-- Model existence for `♣*` (from `L`, via `♢* → ♣*`). -/
theorem exists_ctm_clubGuessingStar : ∃ M : CTM.{u}, ClubGuessingStarIn M.carrier :=
  let ⟨M, _, _, hDS, _⟩ := exists_ctm_constructible.{u}
  ⟨M, diamondStarIn_implies_clubGuessingStarIn hDS⟩

/-- Model existence for a normal binary Souslin tree (from `L`, via `♢ → Souslin tree`). -/
theorem exists_ctm_binarySouslinTree : ∃ M : CTM.{u}, ExistsBinarySouslinTreeIn M.carrier :=
  let ⟨M, _, _, _, hD⟩ := exists_ctm_constructible.{u}
  ⟨M, diamondIn_implies_existsBinarySouslinTreeIn hD⟩

end TopologyByExample.Forcing
