/-
Copyright (c) 2026 Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.MooreLSpace.Oscillation

/-!
# Simultaneous extension of the lower traces of a finite tuple

This generalizes the single-column closing-off argument in
`MooreLSpace.Oscillation` by Lucas Wiman for use with Theorem 13 of Assaf Shani,
*On Moore's partition*. The same finite trace is appended to every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ}

/-- A finite ordered list of countable ordinals represented by its coordinate function. -/
abbrev Tup (k : ℕ) := Fin k → Ω

/-- Coordinatewise lower bounds. -/
def Above (δ : Ω) (v : Tup k) : Prop := ∀ i, δ ≤ v i

/-- In both extension steps every right column appends precisely the same final block. -/
def Extension (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (R : ℕ → ℕ → Prop)
    (δ : Ω) (a a' : Tup k) (b b' : Tup l) : Prop :=
  ∃ P : Finset Ω, P.Nonempty ∧ ∀ j,
    (∀ i, AgreeUpTo e L δ (b j) (a i) (a' i)) ∧
    AgreeUpTo e L δ (b j) (b j) (b' j) ∧
    (∀ x ∈ L δ (b j), ∀ y ∈ P, x < y) ∧
    L δ (b' j) = L δ (b j) ∪ P ∧ ∀ ξ ∈ P, ∀ i, R (e (a' i) ξ) (e (b' j) ξ)

/-- A synchronized extension of the two input tuples. -/
def Step (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))
    (R : ℕ → ℕ → Prop) (δ : Ω) : Prop :=
  ∀ a ∈ A, Above δ a → ∀ b ∈ B, Above δ b →
  ∃ a' ∈ A, Above δ a' ∧ ∃ b' ∈ B, Above δ b' ∧ Extension e L R δ a a' b b'

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

private abbrev Params (k l : ℕ) := Ω × Ω × (Fin k → Ω → ℕ) × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def Valid (p : Params k l) : Prop :=
  (∀ i, p.2.2.1 i ∈ range (restr e p.1)) ∧
  (∀ j, p.2.2.2.1 j ∈ range (restr e p.1)) ∧
  (∀ j, ∀ x ∈ p.2.2.2.2 j, x < p.1)

private theorem reflParams (he : CoherentFTO e) (D : Params k l → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, Valid e p → max p.1 p.2.1 < δ → δ ∈ D p → ¬BddAbove (D p) := by
  have hct (ν : Ω) : {p : Params k l | Valid e p ∧ max p.1 p.2.1 ≤ ν}.Countable := by
    refine ((OmegaOne.countable_Iic ν).biUnion fun θ _ ↦
      (countable_singleton θ).prod ((OmegaOne.countable_Iic ν).prod
        ((countable_pi fun _ ↦ countable_range_restr he θ).prod
         ((countable_pi fun _ ↦ countable_range_restr he θ).prod
           (countable_pi fun _ ↦ countable_finset_lt θ))))).mono ?_
    rintro ⟨θ, γ, f, g, s⟩ ⟨⟨hf, hg, hs⟩, h⟩
    exact mem_biUnion (x := θ) (max_le_iff.mp h).1 ⟨rfl, (max_le_iff.mp h).2, hf, hg, hs⟩
  obtain ⟨F, hF, h⟩ := reflect_unbounded (P := {p : Params k l // Valid e p})
    (fun p ↦ max p.val.1 p.val.2.1)
    (fun ν ↦ ((hct ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show Valid e q.val ∧ max q.val.1 q.val.2.1 ≤ ν from ⟨q.property, hq⟩)
    (fun p ↦ D p.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p,hp⟩⟩

/-- The equality extension step of Moore's argument for any number of columns. -/
theorem exists_step_eq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → Step e L A B Eq δ := by
  obtain ⟨F, hF, h⟩ := reflParams e he (k := k) (l := l) fun p ↦
    {δ' | ∃ a' ∈ A, Above δ' a' ∧ ∃ b' ∈ B, Above δ' b' ∧
      (∀ i, restr e p.1 (a' i) = p.2.2.1 i) ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ (∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x) ∧
      ∀ i j ξ, p.1 < ξ → ξ < δ' → e (a' i) ξ = e (b' j) ξ}
  refine ⟨F, hF, fun δ hδ hcl a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨θ, hθ, hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ i, {ξ | ξ < δ ∧ e (a i) ξ ≠ e δ ξ}) ∪
      (⋃ j, {ξ | ξ < δ ∧ e (b j) ξ ≠ e δ ξ}) ∪ ⋃ j, ↑(L δ (b j)))
    (((finite_iUnion fun i ↦ he.finite_ne' (haδ i)).union
      (finite_iUnion fun j ↦ he.finite_ne' (hbδ j))).union
      (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet))
    (by
      rintro x ((hx | hx) | hx)
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx; exact hi.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hj.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < θ := fun j x hx ↦ hθ' x (.inr (mem_iUnion.2 ⟨j,hx⟩))
  have hag : ∀ i j ξ, θ < ξ → ξ < δ → e (a i) ξ = e (b j) ξ := by
    intro i j ξ hlo hhi
    have ha' : e (a i) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inl (mem_iUnion.2 ⟨i,hhi,hne⟩))))
    have hb' : e (b j) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inr (mem_iUnion.2 ⟨j,hhi,hne⟩))))
    exact ha'.trans hb'.symm
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  let p : Params k l := (θ,γ, fun i ↦ restr e θ (a i), fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h δ hcl p ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,hbnd⟩ (max_lt hθ hγ)
    ⟨a,ha,haδ,b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,fun _ ↦ rfl,hlim,hag⟩
  obtain ⟨δ', ⟨a',ha',haa,b',hb',hbb,hra,hrb,hLb,hlim',hag'⟩, hlt⟩ :=
    not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  refine ⟨a',ha',fun i ↦ hlt.le.trans (haa i),b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ (hbnd j x hx).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hra i) (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) (hx'.trans_lt (hbnd j x hx)),hsep,?_,
    fun ξ hξ i ↦ hag' i j ξ (hP ξ hξ).1 ((hP ξ hξ).2.trans hlt)⟩
  have ht : L δ' (b' j) = L δ (b j) := hLb j
  rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]

/-- The strict extension step. A limit of closure points allows all coordinates
on the left to dominate all coordinates on the right along the appended trace. -/
theorem exists_step_gt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        Step e L A B (· > ·) δ := by
  obtain ⟨F₁, hF₁, h₁⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a₁ ∈ A, (∀ i, δ' ≤ a₁ i) ∧ (∀ i, restr e p.1 (a₁ i) = p.2.2.2.1 i) ∧
      ∀ i ξ, p.1 ≤ ξ → ξ < δ' → p.2.2.1 < e (a₁ i) ξ}
  -- The next reflection concerns the entire tuple.
  obtain ⟨F₂,hF₂,h₂⟩ := reflParams e he (k := 0) (l := l) fun p ↦
    {δ' | ∃ b' ∈ B, Above δ' b' ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ ∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x}
  -- Moore's Claim 4.3: every limit `ν` closed under `F₁` has the property `E(ν)`
  have hE : ∀ ν, IsSuccLimit ν → ClosedUnder F₁ ν → ∀ a₀ ∈ A, (∀ i, ν ≤ a₀ i) →
      ∀ ν₀ < ν, ∀ ε n, ∃ a₁ ∈ A, (∀ i, ε ≤ a₁ i) ∧
        (∀ i ξ, ξ < ν₀ → e (a₁ i) ξ = e (a₀ i) ξ) ∧ ∀ i ξ, ν ≤ ξ → ξ < ε → n < e (a₁ i) ξ := by
    intro ν hν hcl a₀ ha₀ ha₀ν ν₀ hν₀ ε n
    obtain ⟨ν₁, hν₁ν, hν₁⟩ := exists_gt_of_finite hν
      (S := insert ν₀ (⋃ i, {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n}))
      ((finite_iUnion fun i ↦ (he.finite_le (a₀ i) n).subset (t := {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n})
        fun ξ hξ ↦ ⟨hξ.1.trans_le (ha₀ν i), hξ.2⟩).insert ν₀)
      (by
        rintro x (rfl | hx)
        · exact hν₀
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact hi.1)
    have hν₀₁ : ν₀ < ν₁ := hν₁ ν₀ (mem_insert _ _)
    set p : Param k := (ν₁, ⊥, n, fun i ↦ restr e ν₁ (a₀ i), restr e ν₁ ν₁, ∅)
    have hp : ParamValid e p :=
      ⟨fun i ↦ restr_mem_range e ν₁ (a₀ i), restr_mem_range e ν₁ ν₁, by simp [p]⟩
    have hunb := h₁ ν hcl p hp (max_lt hν₁ν hν.bot_lt)
      ⟨a₀, ha₀, ha₀ν, fun i ↦ rfl, fun i ξ h1 h2 ↦ by
        by_contra hle
        exact absurd h1 (not_le.2 (hν₁ ξ (mem_insert_of_mem _
          (mem_iUnion.2 ⟨i, h2, not_lt.1 hle⟩))))⟩
    obtain ⟨δ', ⟨a₁, ha₁, ha₁δ', hra₁, hgt⟩, hεδ'⟩ := not_bddAbove_iff.1 hunb ε
    exact ⟨a₁, ha₁, fun i ↦ hεδ'.le.trans (ha₁δ' i),
      fun i ξ hξ ↦ eq_of_restr_eq (hra₁ i) (hξ.trans hν₀₁),
      fun i ξ h1 h2 ↦ hgt i ξ (hν₁ν.le.trans h1) (h2.trans hεδ')⟩
  -- The next reflection concerns the entire tuple.
  refine ⟨F₁ ⊔ F₂, fun ν ↦ (hF₁ ν).union (hF₂ ν), fun δ hδ hcl hcof a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨β₀,hβδ,hβ⟩ := exists_gt_of_finite hδ (S := ⋃ j, ↑(L δ (b j)))
    (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet)
    (fun x hx ↦ by obtain ⟨j,hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨θ,hβθ,hθ,hθlim,hθcl⟩ := hcof β₀ hβδ
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < β₀ := fun j x hx ↦ hβ x (mem_iUnion.2 ⟨j,hx⟩)
  let p : Params 0 l := (θ,γ,fun _ ↦ restr e θ θ,fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h₂ δ (closedUnder_union.1 hcl).2 p
    ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,fun j x hx ↦ (hbnd j x hx).trans hβθ⟩ (max_lt hθ hγ)
    ⟨b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,hlim⟩
  obtain ⟨δ',⟨b',hb',hbb,hrb,hLb,hlim'⟩,hlt⟩ := not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  obtain ⟨a',ha',haa,hra,hgt⟩ := hE θ hθlim (closedUnder_union.1 hθcl).1 a ha
    (fun i ↦ hθ.le.trans (haδ i)) β₀ hβθ δ (Finset.univ.sup fun j ↦ (L δ δ').sup (e (b' j)))
  refine ⟨a',ha',haa,b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ ((hbnd j x hx).trans hβθ).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ hra i ξ (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) ((hx'.trans_lt (hbnd j x hx)).trans hβθ),
    hsep,?_,fun ξ hξ i ↦ ?_⟩
  · have ht : L δ' (b' j) = L δ (b j) := hLb j
    rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]
  · exact (Finset.le_sup (f := e (b' j)) hξ).trans_lt
      ((Finset.le_sup (f := fun j ↦ (L δ δ').sup (e (b' j))) (Finset.mem_univ j)).trans_lt
        (hgt i ξ (hP ξ hξ).1.le (hP ξ hξ).2))

end TopologyByExample.OpenProblems.Solutions.Shani
