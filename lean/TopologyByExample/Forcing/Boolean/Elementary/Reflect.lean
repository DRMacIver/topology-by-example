/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.PaneBridge

/-!
# Uniqueness invariance, `vStageIn`, and Montague–Lévy reflection

Model-independent reflection helpers on `Elementary.PaneBridge` and `vStageIn`:
- `bridge_fix_of_unique`, `pane_mem_of_unique`, `bridge_fix_sep_domain`,
- `bridge_fixes_vStageIn`,
- `subformulas`, `self_mem_subformulas`, `mem_subformulas_of_{and,not,ex}`,
- `exists_vStage_reflecting`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel ZFFormula FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- Any set in `K` uniquely defined in `H(θ)` from parameters fixed by `b` is fixed by `b`. -/
theorem bridge_fix_of_unique (b : PaneBridge V V θ K) {ψ : ZFFormula}
    {X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (hXK : X ∈ K) (hpsK : ∀ p ∈ ps, p ∈ K) (hfix : ∀ p ∈ ps, b.map p = p)
    (hdef : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψ (envCons Y (envOfList ps)) ↔ Y = X) :
    b.map X = X := by
  have h1 := (b.transfer ψ (envCons X (envOfList ps))
    fun i ↦ by cases i <;> [exact hXK; exact b.source.listed hpsK _]).mp
    ((hdef X (b.source.member hXK)).mpr rfl)
  have hcomp : b.map ∘ envCons X (envOfList ps) = envCons (b.map X) (envOfList ps) :=
    funext fun i ↦ by
      cases i with
      | zero => rfl
      | succ k =>
        change b.map (envOfList ps k) = envOfList ps k; unfold envOfList
        by_cases hk : k < ps.length
        · simp [List.getD, hk, hfix _ (List.getElem_mem hk)]
        · simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hk), b.empty]
  rw [hcomp] at h1; exact (hdef (b.map X) (b.image hXK)).mp h1

/-- Any `X ∈ H(θ)` uniquely defined in `H(θ)` from parameters in `K` belongs to `K`. -/
theorem pane_mem_of_unique (h₀ : Pane V θ K) {ψ : ZFFormula}
    {X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (hXH : X ∈ HThetaSpace V θ) (hpsK : ∀ p ∈ ps, p ∈ K)
    (hdef : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψ (envCons Y (envOfList ps)) ↔ Y = X) :
    X ∈ K := by
  obtain ⟨Y, hYK, hYR⟩ := elemSubmodel_witness h₀.elem (h₀.listed hpsK)
    (φ := ψ) ⟨X, hXH, (hdef X hXH).mpr rfl⟩
  exact (hdef Y (h₀.member hYK)).mp hYR ▸ hYK

/-- `b.map` fixes a subset of a fixed `D ∈ K` defined by comprehension from fixed parameters. -/
theorem bridge_fix_sep_domain (b : PaneBridge V V θ K)
    {ψ : ZFFormula} {D X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (hDK : D ∈ K) (hmapD : b.map D = D) (hXH : X ∈ HThetaSpace V θ)
    (hpsK : ∀ p ∈ ps, p ∈ K) (hfix : ∀ p ∈ ps, b.map p = p)
    (hmem : ∀ x ∈ HThetaSpace V θ,
      x ∈ X ↔ x ∈ D ∧ Realize (HThetaSpace V θ) ψ (envCons x (envOfList ps))) :
    X ∈ K ∧ b.map X = X := by
  have hps' : ∀ p ∈ D :: ps, p ∈ K := fun _ hp ↦ (List.mem_cons.mp hp).elim (· ▸ hDK) (hpsK _)
  have hfix' : ∀ p ∈ D :: ps, b.map p = p :=
    fun _ hp ↦ (List.mem_cons.mp hp).elim (· ▸ hmapD) (hfix _)
  let φ : ZFFormula :=
    .not (.ex (.not ((ZFFormula.mem 0 1).iff
      ((ZFFormula.mem 0 2).and (ψ.reindex fun | 0 => 0 | k + 1 => k + 3)))))
  have hdef : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) φ (envCons Y (envOfList (D :: ps))) ↔ Y = X := fun Y hYH ↦ by
    have hiff : Realize (HThetaSpace V θ) φ (envCons Y (envOfList (D :: ps))) ↔
        ∀ x ∈ HThetaSpace V θ,
          (x ∈ Y ↔ x ∈ D ∧ Realize (HThetaSpace V θ) ψ (envCons x (envOfList ps))) := by
      simp only [φ, realize_not, realize_ex, realize_iff, realize_and, realize_mem,
        realize_reindex, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun hn x hx ↦ Classical.byContradiction fun hc ↦ hn ⟨x, hx, by
          convert hc using 2
          exact and_congr_right fun _ ↦ realize_congr fun i _ ↦ by cases i <;> rfl⟩,
        fun h ⟨x, hx, hn⟩ ↦ hn (by
          convert h x hx using 2; exact realize_congr fun i _ ↦ by cases i <;> rfl)⟩
    rw [hiff]
    exact ⟨fun h ↦ ZFSet.ext fun x ↦ by
        by_cases hx : x ∈ HThetaSpace V θ
        · exact (h x hx).trans (hmem x hx).symm
        · exact ⟨fun h' ↦ (hx (b.source.down hYH h')).elim,
               fun h' ↦ (hx (b.source.down hXH h')).elim⟩,
      fun he x hx ↦ he ▸ hmem x hx⟩
  have hXK := pane_mem_of_unique b.pane hXH hps' hdef
  exact ⟨hXK, bridge_fix_of_unique b hXK hps' hfix' hdef⟩

/-- `Definable2` characterization of `a = y.rank.toZFSet` in any transitive model `V`. -/
private theorem definable2_rank_eq : Definable2 V fun y a ↦ a = y.rank.toZFSet :=
  definable2_rank (M := V)

/-- Any `PaneBridge V V θ K` fixing an ordinal `α ∈ K` with `vStageIn V α ∈ HThetaSpace V θ`
puts `vStageIn V α ∈ K` and fixes it. -/
theorem bridge_fixes_vStageIn (b : PaneBridge V V θ K) {α : ZFSet.{u}}
    (hαK : α ∈ K) (hαO : α.IsOrdinal) (hmapα : b.map α = α)
    (hVαH : vStageIn V α ∈ HThetaSpace V θ) :
    vStageIn V α ∈ K ∧ b.map (vStageIn V α) = vStageIn V α := by
  obtain ⟨ψ, hψ⟩ := (by pure_formula : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      ∀ x ∈ U, x ∈ ρ 0 ↔
        ∃ t ∈ U, x ∈ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧
          ∃ f ∈ U, ZFSet.IsFunc t (ρ 1) f ∧
            ∀ y ∈ t, ∀ z ∈ y, ∀ a ∈ ρ 1, ∀ c ∈ ρ 1,
              ZFSet.pair y a ∈ f → ZFSet.pair z c ∈ f → c ∈ a)
  have hmem_space : ∀ x ∈ HThetaSpace V θ, x ∈ vStageIn V α ↔
      ∃ t ∈ HThetaSpace V θ, x ∈ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧
        ∃ f ∈ HThetaSpace V θ, ZFSet.IsFunc t α f ∧
          ∀ y ∈ t, ∀ z ∈ y, ∀ a ∈ α, ∀ c ∈ α,
            ZFSet.pair y a ∈ f → ZFSet.pair z c ∈ f → c ∈ a := fun x hxH ↦
    ⟨fun hx ↦ by
        obtain ⟨hxV, hxrk⟩ := (mem_vStageIn_iff (b.source.inside hαK) hαO).mp hx
        let t := insert x (tc x)
        have htH := b.source.toHThetaSize.insert hxH
          (tc_mem_heredCardLtIn b.source.mem b.source.regular.1 hxH)
        let f := ZFSet.pairSep (fun y a ↦ a = y.rank.toZFSet) t α
        have hfrk : ∀ y ∈ t, y.rank.toZFSet ∈ α := fun y hy ↦ by
          have hlt : y.rank < α.rank := lt_of_le_of_lt
            ((ZFSet.mem_insert_iff.mp hy).elim (· ▸ le_rfl)
              fun h ↦ le_of_lt (rank_lt_of_mem_tc h)) hxrk
          rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨y.rank, hlt, rfl⟩
        refine ⟨t, htH, ZFSet.mem_insert _ _, fun _ hy _ hz ↦
            ZFSet.mem_insert_of_mem _ ((ZFSet.mem_insert_iff.mp hy).elim
              (fun he ↦ subset_tc x (he ▸ hz))
              fun hy' ↦ isTransitive_tc x _ hy' hz),
          f, b.source.toHThetaSize.subset (pairSep_mem definable2_rank_eq
            (b.source.toHThetaSize.mem_V htH) (b.source.inside hαK))
            (b.source.toHThetaSize.prod htH (b.source.member hαK)) fun _ hp ↦
              let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hp
              he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          ⟨fun _ hp ↦ let ⟨_, ha, _, hb, he, _⟩ := ZFSet.mem_pairSep.mp hp
              he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
           fun y hy ↦ ⟨y.rank.toZFSet, ZFSet.mem_pairSep.mpr ⟨_, hy, _, hfrk y hy, rfl, rfl⟩,
              fun _ hc ↦ let ⟨_, _, _, _, he, e⟩ := ZFSet.mem_pairSep.mp hc
                (ZFSet.pair_inj.mp he).2 ▸ ((ZFSet.pair_inj.mp he).1 ▸ e)⟩⟩,
          fun _ _ _ hz _ _ _ _ h1 h2 ↦ by
            obtain ⟨_, _, _, _, he1, e1⟩ := ZFSet.mem_pairSep.mp h1
            obtain ⟨_, _, _, _, he2, e2⟩ := ZFSet.mem_pairSep.mp h2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
            rw [e1, e2]; exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (ZFSet.rank_lt_of_mem hz)⟩,
     fun ⟨t, htH, hxt, htr, f, _, hff, hmono⟩ ↦ by
      have hbound : ∀ y ∈ t, ∀ a ∈ α, ZFSet.pair y a ∈ f → y.rank ≤ a.rank := by
        intro y; induction y using ZFSet.inductionOn with
        | h y ih =>
          intro hyt a ha hya
          refine ZFSet.rank_le_iff.mpr fun z hz ↦ ?_
          have hzt : z ∈ t := htr y hyt z hz
          obtain ⟨c, hzc, -⟩ := hff.2 z hzt
          have hcα : c ∈ α := (ZFSet.pair_mem_prod.mp (hff.1 hzc)).2
          have hca : c ∈ a := hmono y hyt z hz a ha c hcα hya hzc
          exact lt_of_le_of_lt (ih z hz hzt c hcα hzc) (ZFSet.rank_lt_of_mem hca)
      obtain ⟨a, hxa, -⟩ := hff.2 x hxt
      have ha := (ZFSet.pair_mem_prod.mp (hff.1 hxa)).2
      exact (mem_vStageIn_iff (b.source.inside hαK) hαO).mpr
        ⟨b.source.toHThetaSize.mem_V hxH,
          lt_of_le_of_lt (hbound x hxt a ha hxa) (ZFSet.rank_lt_of_mem ha)⟩⟩
  have hdef : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψ (envCons Y (envOfList [α])) ↔ Y = vStageIn V α := fun Y hYH ↦ by
    rw [hψ _ (fun _ _ ha hb ↦ b.source.down ha hb) _ fun i ↦ by
      cases i <;> [exact hYH; exact b.source.member (b.source.listed (by simp [hαK]) _)]]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact ⟨fun h ↦ ZFSet.ext fun x ↦ by
        by_cases hx : x ∈ HThetaSpace V θ
        · exact (h x hx).trans (hmem_space x hx).symm
        · exact ⟨fun h' ↦ (hx (b.source.down hYH h')).elim,
               fun h' ↦ (hx (b.source.down hVαH h')).elim⟩,
      fun he x hx ↦ he ▸ hmem_space x hx⟩
  have hVαK := pane_mem_of_unique b.pane hVαH (by simp [hαK]) hdef
  exact ⟨hVαK, bridge_fix_of_unique b hVαK (by simp [hαK]) (by simp [hmapα]) hdef⟩

/-- All subformulas of a `ZFFormula`. -/
def subformulas : ZFFormula → List ZFFormula
  | .eq i j => [.eq i j]
  | .mem i j => [.mem i j]
  | .and φ₁ φ₂ => .and φ₁ φ₂ :: (subformulas φ₁ ++ subformulas φ₂)
  | .not φ => .not φ :: subformulas φ
  | .ex φ => .ex φ :: subformulas φ

/-- Every formula belongs to its own subformula list. -/
theorem self_mem_subformulas (φ : ZFFormula) : φ ∈ subformulas φ := by
  cases φ <;> simp [subformulas]

/-- Subformula closure for `and`. -/
theorem mem_subformulas_of_and {φ φ₁ φ₂ : ZFFormula} (h : .and φ₁ φ₂ ∈ subformulas φ) :
    φ₁ ∈ subformulas φ ∧ φ₂ ∈ subformulas φ := by
  induction φ with
  | eq | mem => simp [subformulas] at h
  | not _ ih =>
    simp only [subformulas, List.mem_cons, reduceCtorEq, false_or] at h
    exact ⟨List.mem_cons_of_mem _ (ih h).1, List.mem_cons_of_mem _ (ih h).2⟩
  | ex _ ih =>
    simp only [subformulas, List.mem_cons, reduceCtorEq, false_or] at h
    exact ⟨List.mem_cons_of_mem _ (ih h).1, List.mem_cons_of_mem _ (ih h).2⟩
  | and _ _ ih₁ ih₂ =>
    simp only [subformulas, List.mem_cons, List.mem_append] at h ⊢
    rcases h with he | h1 | h2
    · injection he with e1 e2; subst e1; subst e2
      exact ⟨.inr (.inl (self_mem_subformulas _)), .inr (.inr (self_mem_subformulas _))⟩
    · exact ⟨.inr (.inl (ih₁ h1).1), .inr (.inl (ih₁ h1).2)⟩
    · exact ⟨.inr (.inr (ih₂ h2).1), .inr (.inr (ih₂ h2).2)⟩

/-- Subformula closure for `not`. -/
theorem mem_subformulas_of_not {φ ψ : ZFFormula} (h : .not ψ ∈ subformulas φ) :
    ψ ∈ subformulas φ := by
  induction φ with
  | eq | mem => simp [subformulas] at h
  | not _ ih =>
    simp only [subformulas, List.mem_cons] at h ⊢
    rcases h with he | h'
    · injection he with e; subst e; exact .inr (self_mem_subformulas _)
    · exact .inr (ih h')
  | ex _ ih =>
    simp only [subformulas, List.mem_cons, reduceCtorEq, false_or] at h
    exact List.mem_cons_of_mem _ (ih h)
  | and _ _ ih₁ ih₂ =>
    simp only [subformulas, List.mem_cons, List.mem_append, reduceCtorEq, false_or] at h ⊢
    exact h.elim (fun h1 ↦ .inr (.inl (ih₁ h1))) (fun h2 ↦ .inr (.inr (ih₂ h2)))

/-- Subformula closure for `ex`. -/
theorem mem_subformulas_of_ex {φ ψ : ZFFormula} (h : .ex ψ ∈ subformulas φ) :
    ψ ∈ subformulas φ := by
  induction φ with
  | eq | mem => simp [subformulas] at h
  | not _ ih =>
    simp only [subformulas, List.mem_cons, reduceCtorEq, false_or] at h
    exact List.mem_cons_of_mem _ (ih h)
  | ex _ ih =>
    simp only [subformulas, List.mem_cons] at h ⊢
    rcases h with he | h'
    · injection he with e; subst e; exact .inr (self_mem_subformulas _)
    · exact .inr (ih h')
  | and _ _ ih₁ ih₂ =>
    simp only [subformulas, List.mem_cons, List.mem_append, reduceCtorEq, false_or] at h ⊢
    exact h.elim (fun h1 ↦ .inr (.inl (ih₁ h1))) (fun h2 ↦ .inr (.inr (ih₂ h2)))

end TopologyByExample.Forcing.Elementary
