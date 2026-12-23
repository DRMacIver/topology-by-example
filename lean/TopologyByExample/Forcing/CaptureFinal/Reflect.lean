/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.BridgeFins
public import TopologyByExample.Forcing.CaptureStages.Recursion
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# Rank-stage reflection and invariance of `CaptureStages.atCut`

Provides three self-contained lemmas used in the final cut:

1. `bridge_fixes_vStageIn`: any `CaptureHull.Bridge V V θ K` fixing an ordinal `α ∈ K`
   with `vStageIn V α ∈ space V θ` puts `vStageIn V α ∈ K` and fixes it.
2. `exists_vStage_reflecting`: Montague–Lévy reflection for any single `ZFFormula` on
   a cumulative hierarchy level `vStageIn M.carrier α` inside any `CTM`.
3. `isAtCut_uniform`, `isAtCut_iff`, and `bridge_maps_atCut`: a uniform formula
   characterizing `CaptureStages.atCut`, and its invariance under a `Bridge` preserving
   a reflecting stage `vStageIn N α`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureStages CaptureCanonical CaptureFormula ZFFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {θ K : ZFSet.{u}}

/-! ### Part 1: Bridge invariance of `vStageIn` -/

/-- Helper: `tc x` is transitive. -/
private theorem tc_isTrans {x y z : ZFSet.{u}} (hy : y ∈ tc x) (hzy : z ∈ y) : z ∈ tc x := by
  induction x using ZFSet.inductionOn generalizing y z with
  | h x ih =>
    rcases mem_tc_iff.mp hy with hyx | ⟨w, hwx, hyw⟩
    · exact mem_tc_iff.mpr (.inr ⟨y, hyx, mem_tc_iff.mpr (.inl hzy)⟩)
    · exact mem_tc_iff.mpr (.inr ⟨w, hwx, ih w hwx hyw hzy⟩)

/-- Helper: transitivity of `insert x (tc x)`. -/
private theorem insert_tc_trans {x y z : ZFSet.{u}}
    (hy : y ∈ insert x (tc x)) (hzy : z ∈ y) : z ∈ insert x (tc x) :=
  ZFSet.mem_insert_of_mem _ <|
    (ZFSet.mem_insert_iff.mp hy).elim
      (fun h ↦ mem_tc_iff.mpr (.inl (h ▸ hzy)))
      (fun h ↦ tc_isTrans h hzy)

/-- A witness test characterizing `x ∈ vStageIn V α` via a transitive superset `t`
and a rank-bounding function `f : t → α`. -/
private theorem mem_vStageIn_iff_witness {α x : ZFSet.{u}}
    (hαV : α ∈ V) (hαO : α.IsOrdinal) (hVα : vStageIn V α ∈ V) :
    x ∈ vStageIn V α ↔
      ∃ t ∈ V, x ∈ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧
        ∃ f ∈ V, ZFSet.IsFunc t α f ∧
          ∀ y ∈ t, ∀ z ∈ y, ∀ a ∈ α, ∀ b ∈ α,
            ZFSet.pair y a ∈ f → ZFSet.pair z b ∈ f → b ∈ a := by
  constructor
  · intro hx
    have hxV : x ∈ V := TransitiveModel.trans hVα hx
    have hxrk : x.rank < α.rank := ((mem_vStageIn_iff hαV hαO).mp hx).2
    let t := insert x (tc x)
    have htV : t ∈ V := insert_mem hxV (tc_mem hxV)
    have ht_rk : ∀ y ∈ t, y.rank < α.rank := fun y hy ↦
      (ZFSet.mem_insert_iff.mp hy).elim
        (fun h ↦ h ▸ hxrk) (fun h ↦ lt_trans (rank_lt_of_mem_tc h) hxrk)
    let f := ZFSet.pairSep (fun y a ↦ a = y.rank.toZFSet) t α
    have hfV : f ∈ V := pairSep_mem definable2_rank htV hαV
    refine ⟨t, htV, ZFSet.mem_insert x _, fun _ hy _ hzy ↦ insert_tc_trans hy hzy,
      f, hfV, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩, fun y _ z hzy a _ b _ hya hzb ↦ ?_⟩
    · have hya : y.rank.toZFSet ∈ α := by
        rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, ht_rk y hy, rfl⟩
      exact ⟨y.rank.toZFSet, Filling.pair_mem_pairSep.mpr ⟨hy, hya, rfl⟩,
        fun b hb ↦ (Filling.pair_mem_pairSep.mp hb).2.2⟩
    · rw [(Filling.pair_mem_pairSep.mp hya).2.2, (Filling.pair_mem_pairSep.mp hzb).2.2]
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (ZFSet.rank_lt_of_mem hzy)
  · rintro ⟨t, htV, hxt, ht_tr, f, -, hff, hmono⟩
    have hbd : ∀ y, y ∈ t → ∀ a, ZFSet.pair y a ∈ f → y.rank ≤ a.rank := by
      intro y
      induction y using ZFSet.inductionOn with
      | h y ih =>
        intro hyt a hya
        rw [ZFSet.rank_le_iff]
        intro z hzy
        have hzt := ht_tr y hyt z hzy
        obtain ⟨b, hzb, -⟩ := hff.2 z hzt
        have haα := (ZFSet.pair_mem_prod.mp (hff.1 hya)).2
        have hbα := (ZFSet.pair_mem_prod.mp (hff.1 hzb)).2
        exact lt_of_le_of_lt (ih z hzy hzt b hzb)
          (ZFSet.rank_lt_of_mem (hmono y hyt z hzy a haα b hbα hya hzb))
    obtain ⟨a, hxa, -⟩ := hff.2 x hxt
    have haα := (ZFSet.pair_mem_prod.mp (hff.1 hxa)).2
    exact (mem_vStageIn_iff hαV hαO).mpr
      ⟨TransitiveModel.trans htV hxt,
        lt_of_le_of_lt (hbd x hxt a hxa) (ZFSet.rank_lt_of_mem haα)⟩

/-- Helper: witness characterization inside `space V θ` when `vStageIn V α ∈ space V θ`. -/
private theorem mem_vStageIn_iff_space {α x : ZFSet.{u}}
    (hsz : Size V θ) (hαH : α ∈ space V θ) (hαO : α.IsOrdinal)
    (hVαH : vStageIn V α ∈ space V θ) :
    x ∈ vStageIn V α ↔
      ∃ t ∈ space V θ, x ∈ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧
        ∃ f ∈ space V θ, ZFSet.IsFunc t α f ∧
          ∀ y ∈ t, ∀ z ∈ y, ∀ a ∈ α, ∀ b ∈ α,
            ZFSet.pair y a ∈ f → ZFSet.pair z b ∈ f → b ∈ a := by
  have hαV := hsz.sub hαH
  have hVαV := hsz.sub hVαH
  constructor
  · intro hx
    have hxV := TransitiveModel.trans hVαV hx
    have hxrk : x.rank < α.rank := ((mem_vStageIn_iff hαV hαO).mp hx).2
    let t := insert x (tc x)
    have ht_sub : t ⊆ vStageIn V α := fun y hy ↦ (mem_vStageIn_iff hαV hαO).mpr
      ⟨TransitiveModel.trans (insert_mem hxV (tc_mem hxV)) hy,
        (ZFSet.mem_insert_iff.mp hy).elim
          (fun h ↦ h ▸ hxrk) (fun h ↦ lt_trans (rank_lt_of_mem_tc h) hxrk)⟩
    have htH : t ∈ space V θ := hsz.subset (insert_mem hxV (tc_mem hxV)) hVαH ht_sub
    let f := ZFSet.pairSep (fun y a ↦ a = y.rank.toZFSet) t α
    have hfH : f ∈ space V θ :=
      hsz.subset (pairSep_mem definable2_rank (hsz.sub htH) hαV) (hsz.prod htH hαH)
        Filling.pairSep_subset
    refine ⟨t, htH, ZFSet.mem_insert x _, fun _ hy _ hzy ↦ insert_tc_trans hy hzy,
      f, hfH, ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩, fun y _ z hzy a _ b _ hya hzb ↦ ?_⟩
    · have hyrk : y.rank < α.rank := ((mem_vStageIn_iff hαV hαO).mp (ht_sub hy)).2
      have hya : y.rank.toZFSet ∈ α := by
        rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
        exact ⟨y.rank, hyrk, rfl⟩
      exact ⟨y.rank.toZFSet, Filling.pair_mem_pairSep.mpr ⟨hy, hya, rfl⟩,
        fun b hb ↦ (Filling.pair_mem_pairSep.mp hb).2.2⟩
    · rw [(Filling.pair_mem_pairSep.mp hya).2.2, (Filling.pair_mem_pairSep.mp hzb).2.2]
      exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (ZFSet.rank_lt_of_mem hzy)
  · rintro ⟨t, htH, hxt, ht_tr, f, hfH, hff, hmono⟩
    exact (mem_vStageIn_iff_witness hαV hαO hVαV).mpr
      ⟨t, hsz.sub htH, hxt, ht_tr, f, hsz.sub hfH, hff, hmono⟩

/-- Any `CaptureHull.Bridge V V θ K` fixing an ordinal `α ∈ K` with `vStageIn V α ∈ space V θ`
puts `vStageIn V α ∈ K` and fixes it. -/
theorem bridge_fixes_vStageIn (b : Bridge V V θ K) {α : ZFSet.{u}}
    (hαK : α ∈ K) (hαO : α.IsOrdinal) (hmapα : b.map α = α)
    (hVαH : vStageIn V α ∈ space V θ) :
    vStageIn V α ∈ K ∧ b.map (vStageIn V α) = vStageIn V α := by
  let pf : PureFormula fun U ρ ↦
      ∀ x ∈ U, x ∈ ρ 0 ↔
        ∃ t ∈ U, x ∈ t ∧ (∀ y ∈ t, ∀ z ∈ y, z ∈ t) ∧
          ∃ f ∈ U, ZFSet.IsFunc t (ρ 1) f ∧
            ∀ y ∈ t, ∀ z ∈ y, ∀ a ∈ ρ 1, ∀ c ∈ ρ 1,
              ZFSet.pair y a ∈ f → ZFSet.pair z c ∈ f → c ∈ a :=
    PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
      (PureFormula.ex ((PureDelta0.mem 1 0).toPureFormula.and
        ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isFunc 1 4 0).toPureFormula.and
            ((PureDelta0.ball 1 (PureDelta0.ball 0 (PureDelta0.ball 6 (PureDelta0.ball 7
              ((PureDelta0.pair_mem 3 1 4).imp
                ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.mem 0 1))))))).toPureFormula)))))))
  obtain ⟨ψ, hψ⟩ := pf
  have hdef : ∀ Y ∈ space V θ,
      Realize (space V θ) ψ (envCons Y (envOfList [α])) ↔ Y = vStageIn V α := fun Y hYH ↦ by
    rw [hψ _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      cases i with
      | zero => exact hYH
      | succ k => exact b.source.member (b.source.listed (by simp [hαK]) k))]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    constructor
    · intro hiff; ext x
      by_cases hx : x ∈ space V θ
      · rw [hiff x hx, mem_vStageIn_iff_space b.source.toSize (b.source.member hαK) hαO hVαH]
      · exact ⟨fun h ↦ (hx (b.source.down hYH h)).elim,
          fun h ↦ (hx (b.source.down hVαH h)).elim⟩
    · rintro rfl x _
      exact mem_vStageIn_iff_space b.source.toSize (b.source.member hαK) hαO hVαH
  have hVαK : vStageIn V α ∈ K := pane_mem_of_unique b.source hVαH (by simp [hαK]) hdef
  exact ⟨hVαK, bridge_fix_of_unique b hVαK (by simp [hαK]) (by simp [hmapα]) hdef⟩

/-! ### Part 2: Montague–Lévy reflection on `vStageIn` -/

/-- All subformulas of a `ZFFormula`. -/
def subformulas : ZFFormula → List ZFFormula
  | .eq i j => [.eq i j]
  | .mem i j => [.mem i j]
  | .and φ₁ φ₂ => .and φ₁ φ₂ :: (subformulas φ₁ ++ subformulas φ₂)
  | .not φ => .not φ :: subformulas φ
  | .ex φ => .ex φ :: subformulas φ

/-- Subformula closure for `and`. -/
theorem mem_subformulas_of_and {φ φ₁ φ₂ : ZFFormula} (h : .and φ₁ φ₂ ∈ subformulas φ) :
    φ₁ ∈ subformulas φ ∧ φ₂ ∈ subformulas φ := by
  have self (χ : ZFFormula) : χ ∈ subformulas χ := by cases χ <;> simp [subformulas]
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
      exact ⟨.inr (.inl (self _)), .inr (.inr (self _))⟩
    · exact ⟨.inr (.inl (ih₁ h1).1), .inr (.inl (ih₁ h1).2)⟩
    · exact ⟨.inr (.inr (ih₂ h2).1), .inr (.inr (ih₂ h2).2)⟩

/-- Subformula closure for `not`. -/
theorem mem_subformulas_of_not {φ ψ : ZFFormula} (h : .not ψ ∈ subformulas φ) :
    ψ ∈ subformulas φ := by
  have self (χ : ZFFormula) : χ ∈ subformulas χ := by cases χ <;> simp [subformulas]
  induction φ with
  | eq | mem => simp [subformulas] at h
  | not _ ih =>
    simp only [subformulas, List.mem_cons] at h ⊢
    rcases h with he | h'
    · injection he with e; subst e; exact .inr (self _)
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
  have self (χ : ZFFormula) : χ ∈ subformulas χ := by cases χ <;> simp [subformulas]
  induction φ with
  | eq | mem => simp [subformulas] at h
  | not _ ih =>
    simp only [subformulas, List.mem_cons, reduceCtorEq, false_or] at h
    exact List.mem_cons_of_mem _ (ih h)
  | ex _ ih =>
    simp only [subformulas, List.mem_cons] at h ⊢
    rcases h with he | h'
    · injection he with e; subst e; exact .inr (self _)
    · exact .inr (ih h')
  | and _ _ ih₁ ih₂ =>
    simp only [subformulas, List.mem_cons, List.mem_append, reduceCtorEq, false_or] at h ⊢
    exact h.elim (fun h1 ↦ .inr (.inl (ih₁ h1))) (fun h2 ↦ .inr (.inr (ih₂ h2)))

/-- Every formula belongs to its own subformula list. -/
theorem self_mem_subformulas (φ : ZFFormula) : φ ∈ subformulas φ := by
  cases φ <;> simp [subformulas]

/-- The set of all functions `zfNat m → S` inside `V`. -/
private def tupleSpace (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ZFSet.IsFunc (zfNat m) S t) (powersetIn V (ZFSet.prod (zfNat m) S))

private theorem tupleSpace_mem {m : ℕ} {S : ZFSet.{u}} (hSV : S ∈ V) :
    tupleSpace V m S ∈ V := by
  have hz : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hIsF : Definable3 V ZFSet.IsFunc :=
    (Delta0Pred.isFunc TransitiveModel.trans TransitiveModel.nonempty 0 1 2).toDefinable
  exact sep_mem_of_definable (((hIsF.spec hz).spec hSV).of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem (prod_mem hz hSV))

private theorem mem_tupleSpace {m : ℕ} {S t : ZFSet.{u}} (hSV : S ∈ V) :
    t ∈ tupleSpace V m S ↔ t ∈ V ∧ ZFSet.IsFunc (zfNat m) S t := by
  have hz : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  rw [tupleSpace, ZFSet.mem_sep, mem_powersetIn (prod_mem hz hSV)]
  exact ⟨fun ⟨⟨ht, _⟩, hf⟩ ↦ ⟨ht, hf⟩, fun ⟨ht, hf⟩ ↦ ⟨⟨ht, hf.1⟩, hf⟩⟩

private theorem tuple_mem_tupleSpace {m : ℕ} {S : ZFSet.{u}} (hSM : S ∈ M.carrier)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i < m, ρ i ∈ S) :
    let t := ZFSet.range fun i : Fin m ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
    t ∈ tupleSpace M.carrier m S ∧ ∀ i < m, apply t (zfNat i) = ρ i := by
  intro t
  have hfn_in : ∀ (l : List ZFSet.{u}), (∀ p ∈ l, p ∈ M.carrier) →
      (l.foldr insert (∅ : ZFSet.{u})) ∈ M.carrier := by
    intro l; induction l with
    | nil => intro _; exact empty_mem M.carrier
    | cons a l ih =>
      intro hl
      exact insert_mem (hl a (by simp)) (ih fun p hp ↦ hl p (List.mem_cons_of_mem a hp))
  have hfr : ∀ (l : List ZFSet.{u}) p, p ∈ l.foldr insert (∅ : ZFSet.{u}) ↔ p ∈ l := by
    intro l; induction l with
    | nil => intro p; exact ⟨fun h ↦ (ZFSet.notMem_empty p h).elim, fun h ↦ nomatch h⟩
    | cons a l ih =>
      intro p
      change p ∈ insert a (l.foldr insert (∅ : ZFSet.{u})) ↔ p ∈ a :: l
      rw [ZFSet.mem_insert_iff, ih p, List.mem_cons]
  have htM : t ∈ M.carrier := by
    have heq : (List.ofFn fun i : Fin m ↦ ZFSet.pair (zfNat i.val) (ρ i.val)).foldr
        insert (∅ : ZFSet.{u}) = t := by
      ext p; rw [hfr, List.mem_ofFn, ZFSet.mem_range]
    rw [← heq]
    refine hfn_in _ fun p hp ↦ ?_
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
    exact pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega i.val))
      (TransitiveModel.trans hSM (hρ i.val i.isLt))
  have hff : ZFSet.IsFunc (zfNat m) S t :=
    ⟨fun p hp ↦ by
        obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, hρ i.val i.isLt⟩,
      fun k hk ↦ by
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hk)
        have hi : i < m := zfNat_mem_iff.mp hk
        refine ⟨ρ i, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun y hy ↦ ?_⟩
        obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
        obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp hj
        rw [← he2, zfNat_injective he1]⟩
  exact ⟨(mem_tupleSpace hSM).mpr ⟨htM, hff⟩,
    fun i hi ↦ apply_eq_of_mem (isFunction_of_isFunc hff)
      (ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩)⟩

/-- Helper: `ZFSet.IsOrdinal` is uniform. -/
private theorem uniform_isOrdinal : TreePoset.Uniform.{u} fun _ _ ρ ↦ (ρ 0).IsOrdinal := by
  have hpd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ y ∈ ρ 0, ∀ z ∈ y, z ∈ ρ 0) ∧
      (∀ y ∈ ρ 0, ∀ z ∈ y, ∀ w ∈ z, w ∈ y) :=
    (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
      (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
  exact (TreePoset.Uniform.bounded hpd).of_iff fun _ _ _ _ ↦ by
    rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, h2⟩⟩

/-- Helper: `S = vStageIn V α` is uniform. -/
private theorem uniform_vStageIn :
    TreePoset.Uniform.{u} fun V _ ρ ↦ ρ 1 = vStageIn V (ρ 0) := by
  have hTr : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ dom (ρ 0), ∀ y ∈ x, y ∈ dom (ρ 0) :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (CaptureFormula.ball (.var 0)
        (CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 2))))
  have hIn : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 ∈ dom (ρ 0) :=
    CaptureFormula.mem (.var 1) (CaptureFormula.Term.domain (.var 0))
  have hAp : TreePoset.Uniform.{u} fun _ _ ρ ↦ apply (ρ 0) (ρ 1) = ρ 2 :=
    CaptureFormula.eq (CaptureFormula.Term.value (.var 0) (.var 1)) (.var 2)
  have hSub : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ dom (ρ 0), ∀ z ∈ V, z ∈ apply (ρ 0) x ↔
        ∃ y ∈ x, ∃ w ∈ V, ZFSet.pair y w ∈ ρ 0 ∧ z ⊆ w :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (CaptureFormula.all
        ((CaptureFormula.mem (.var 0) (CaptureFormula.Term.value (.var 2) (.var 1))).iff
          (CaptureFormula.bex (.var 1) (CaptureFormula.ex
            ((CaptureFormula.mem (CaptureFormula.Term.pair (.var 1) (.var 0)) (.var 4)).and
              (CaptureFormula.sub (.var 2) (.var 0)))))))
  refine (TreePoset.Uniform.ex (CaptureCanonical.function.and
    (hTr.and (hIn.and (hAp.and hSub))))).of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨g, hgV, hgfn, hgtr, h0d, happ0, hrec⟩
    have heq : ∀ x, x ∈ dom g → apply g x = vStageIn V x := by
      intro x; induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxd
        have hxV : x ∈ V := TransitiveModel.trans (dom_mem hgV) hxd
        unfold vStageIn; rw [wfRec_eq]
        have hGrV := wfRecGraph_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep hxV
        ext z
        rw [mem_vStageStep hGrV]
        by_cases hzV : z ∈ V
        · have hrx := hrec x hxd z hzV
          simp only [envCons_zero] at hrx
          rw [hrx, and_iff_right hzV]
          constructor
          · rintro ⟨y, hyx, w, -, hpg, hzw⟩
            have hyw := ih y hyx (hgtr x hxd y hyx)
            have he : w = vStageIn V y := (apply_eq_of_mem hgfn hpg).symm.trans hyw
            exact ⟨w, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, congrArg (ZFSet.pair y) he⟩⟩,
              hzw⟩
          · rintro ⟨w, hw, hzw⟩
            obtain ⟨y, hy⟩ := mem_ran.mp hw
            obtain ⟨y', hyx, hp⟩ := mem_wfRecGraph.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            have hyd : y ∈ dom g := hgtr x hxd y hyx
            refine ⟨y, hyx, apply g y, apply_mem hgV (TransitiveModel.trans (dom_mem hgV) hyd),
              pair_apply_mem hgfn hyd, ?_⟩
            rwa [ih y hyx hyd]
        · exact ⟨fun h ↦ (hzV (TransitiveModel.trans
              (apply_mem hgV (TransitiveModel.trans (dom_mem hgV) hxd)) h)).elim,
            fun h ↦ (hzV h.1).elim⟩
    exact happ0.symm.trans (heq (ρ 0) h0d)
  · intro he
    let t := insert (ρ 0) (tc (ρ 0))
    have htV : t ∈ V := insert_mem (hρ 0) (tc_mem (hρ 0))
    have hGrV : wfRecGraph (vStageStep V) t ∈ V :=
      wfRecGraph_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep htV
    have hfn : IsFunction (wfRecGraph (vStageStep V) t) := csIter_isFunction_wfRecGraph _ _
    have hdom : ∀ x, x ∈ dom (wfRecGraph (vStageStep V) t) ↔ x ∈ t := fun x ↦ by
      rw [mem_dom]; constructor
      · rintro ⟨v, hv⟩; obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hv
        exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
      · intro hx; exact ⟨wfRec (vStageStep V) x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
    refine ⟨wfRecGraph (vStageStep V) t, hGrV, hfn,
      fun x hxd y hyx ↦ (hdom y).mpr (insert_tc_trans ((hdom x).mp hxd) hyx),
      (hdom (ρ 0)).mpr (ZFSet.mem_insert _ _),
      by
        change apply (wfRecGraph (vStageStep V) t) (ρ 0) = ρ 1
        rw [apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨ρ 0, ZFSet.mem_insert _ _, rfl⟩), he]; rfl,
      fun x hxd z hzV ↦ ?_⟩
    have hxt := (hdom x).mp hxd
    have hxV := TransitiveModel.trans htV hxt
    have hGrx := wfRecGraph_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep hxV
    have h1 := apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨x, hxt, rfl⟩)
    have h2 : wfRec (vStageStep V) x = vStageStep V x (wfRecGraph (vStageStep V) x) := wfRec_eq _ _
    change z ∈ apply (wfRecGraph (vStageStep V) t) x ↔ _
    rw [h1, h2, mem_vStageStep hGrx, and_iff_right hzV]
    constructor
    · rintro ⟨w, hw, hzw⟩
      obtain ⟨y, hy⟩ := mem_ran.mp hw
      obtain ⟨y', hyx, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hyt := insert_tc_trans hxt hyx
      have hyV := TransitiveModel.trans htV hyt
      exact ⟨y, hyx, wfRec (vStageStep V) y,
        wfRec_mem (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep hyV,
        mem_wfRecGraph.mpr ⟨y, hyt, rfl⟩, hzw⟩
    · rintro ⟨y, hyx, w, -, hpg, hzw⟩
      obtain ⟨y', -, hp⟩ := mem_wfRecGraph.mp hpg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨_, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, hzw⟩

/-- Helper: `Realize V χ (envCons x (fun i ↦ apply t (zfNat i)))` is uniform for fixed `χ`. -/
private theorem uniform_realize_tuple (χ : ZFFormula) :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      Realize V χ (envCons (ρ 0) fun i ↦ apply (ρ 1) (zfNat i)) := by
  have hbuild : ∀ (n : ℕ), TreePoset.Uniform.{u} fun V _ ρ ↦
      Realize V χ (envCons (ρ 0) fun i ↦ if i < n then apply (ρ 1) (zfNat i) else ρ (i + 2)) := by
    intro n; induction n with
    | zero =>
      have h0 : TreePoset.Uniform.{u} fun V _ ρ ↦ Realize V χ ρ := ⟨χ, fun _ _ _ _ ↦ Iff.rfl⟩
      exact (h0.reindex (fun | 0 => 0 | i + 1 => i + 2)).of_iff fun _ _ _ _ ↦
        iff_of_eq (congrArg (Realize _ χ) (funext fun i ↦ by cases i <;> simp))
    | succ n ih =>
      have hEq : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 2) (zfNat n) :=
        CaptureFormula.eq (.var 0)
          (CaptureFormula.Term.value (.var 2)
            (.const (fun _ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega n))
              (by
                have hnat : ∀ k : ℕ, TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 = zfNat k := by
                  intro k; induction k with
                  | zero => exact .bounded (PureDelta0.isEmpty 0)
                  | succ k ihk =>
                    exact (TreePoset.Uniform.ex (ihk.and (.bounded (PureDelta0.isSucc 0 1)))).of_iff
                      fun _ _ _ _ ↦ ⟨fun ⟨_, _, he, hs⟩ ↦ by
                        change _ = zfNat k at he; rw [he] at hs; exact hs,
                        fun hs ↦ ⟨zfNat k, TransitiveModel.trans omega_mem (zfNat_mem_omega k),
                          rfl, hs⟩⟩
                exact hnat n)))
      let fsh : ℕ → ℕ := fun
        | 0 => 1
        | 1 => 2
        | k + 2 => if k = n then 0 else k + 3
      have hshift : TreePoset.Uniform.{u} fun V _ ρ ↦
          Realize V χ (envCons (ρ 1) fun i ↦
            if i < n then apply (ρ 2) (zfNat i) else (if i = n then ρ 0 else ρ (i + 3))) :=
        (ih.reindex fsh).of_iff fun _ _ _ _ ↦
          iff_of_eq (congrArg (Realize _ χ) (funext fun i ↦ by
            cases i with
            | zero => rfl
            | succ k =>
              dsimp only [envCons_succ, Function.comp_apply, fsh]
              by_cases hk : k < n
              · simp [hk]
              · by_cases he : k = n <;> simp [hk, he]))
      refine (TreePoset.Uniform.ex (hEq.and hshift)).of_iff fun V _ ρ hρ ↦ ?_
      have hz : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
      constructor
      · rintro ⟨y, -, hy, hR⟩
        refine (realize_congr fun i _ ↦ ?_).mp hR
        cases i with
        | zero => rfl
        | succ k =>
          dsimp only [envCons_succ]
          by_cases hk : k < n
          · have hk' : k < n + 1 := Nat.lt_succ_of_lt hk; simp [hk, hk']
          · by_cases he : k = n
            · subst he; simp [hy]
            · have hk' : ¬ k < n + 1 := by omega
              simp [hk, hk', he]
      · intro hR
        refine ⟨apply (ρ 1) (zfNat n), apply_mem (hρ 1) hz, rfl, ?_⟩
        refine (realize_congr fun i _ ↦ ?_).mp hR
        cases i with
        | zero => rfl
        | succ k =>
          dsimp only [envCons_succ]
          by_cases hk : k < n
          · have hk' : k < n + 1 := Nat.lt_succ_of_lt hk; simp [hk, hk']
          · by_cases he : k = n
            · subst he; simp
            · have hk' : ¬ k < n + 1 := by omega
              simp [hk, hk', he]
  exact (hbuild χ.freeBound).of_iff fun _ _ _ _ ↦ realize_congr fun i hi ↦ by
    cases i with
    | zero => rfl
    | succ k => have hk : k < χ.freeBound := by omega
                simp [hk]

/-- Helper: `t ∈ tupleSpace V m S` is uniform. -/
private theorem uniform_mem_tupleSpace (m : ℕ) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ tupleSpace V m (ρ 1) := by
  have hnat : ∀ k : ℕ, TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 = zfNat k := by
    intro k; induction k with
    | zero => exact .bounded (PureDelta0.isEmpty 0)
    | succ k ihk =>
      exact (TreePoset.Uniform.ex (ihk.and (.bounded (PureDelta0.isSucc 0 1)))).of_iff
        fun _ _ _ _ ↦ ⟨fun ⟨_, _, he, hs⟩ ↦ by
          change _ = zfNat k at he; rw [he] at hs; exact hs,
          fun hs ↦ ⟨zfNat k, TransitiveModel.trans omega_mem (zfNat_mem_omega k), rfl, hs⟩⟩
  refine (TreePoset.Uniform.ex ((hnat m).and
    (.bounded (PureDelta0.isFunc 0 2 1)))).of_iff fun _ _ ρ hρ ↦ ?_
  rw [mem_tupleSpace (hρ 1), and_iff_right (hρ 0)]
  exact ⟨fun ⟨_, _, he, hf⟩ ↦ by subst he; exact hf,
    fun hf ↦ ⟨zfNat m, TransitiveModel.trans omega_mem (zfNat_mem_omega m), rfl, hf⟩⟩

/-- Helper: `GoodOne χ α β` is uniform. -/
private theorem uniform_goodOne (χ : ZFFormula) :
    TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V (ρ 0)),
        (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
        ∃ x ∈ vStageIn V (ρ 1), Realize V χ (envCons x fun i ↦ apply t (zfNat i)) := by
  have hR := uniform_realize_tuple.{u} χ
  have hS1 := uniform_vStageIn.{u}
  have hT := uniform_mem_tupleSpace.{u} χ.freeBound
  refine (TreePoset.Uniform.ex ((hS1.reindex (fun | 0 => 1 | _ => 0)).and
    (TreePoset.Uniform.ex ((hS1.reindex (fun | 0 => 3 | _ => 0)).and
      ((CaptureFormula.imp (hT.reindex (fun | 0 => 0 | _ => 2))
          (CaptureFormula.imp (TreePoset.Uniform.ex (hR.reindex (fun | 0 => 0 | _ => 1)))
            (TreePoset.Uniform.ex
              ((CaptureFormula.mem (.var 0) (.var 2)).and
                (hR.reindex (fun | 0 => 0 | _ => 1)))))).not.ex.not))))).of_iff
    fun V _ ρ hρ ↦ ?_
  have hVα := vStageIn_mem (hρ 0)
  have hVβ := vStageIn_mem (hρ 1)
  constructor
  · rintro ⟨_, -, he1, _, -, he2, h⟩
    change _ = vStageIn V (ρ 0) at he1
    change _ = vStageIn V (ρ 1) at he2
    subst he1; subst he2
    intro t ht hex
    by_contra hno
    refine h ⟨t, TransitiveModel.trans (tupleSpace_mem hVα) ht,
      fun hall ↦ ?_⟩
    obtain ⟨x, -, hxβ, hxr⟩ := hall ht hex
    exact hno ⟨x, hxβ, hxr⟩
  · intro h
    refine ⟨_, hVα, rfl, _, hVβ, rfl, fun ⟨t, _, hnot⟩ ↦
      hnot (fun ht hex ↦ let ⟨x, hxβ, hxr⟩ := h t ht hex
        ⟨x, TransitiveModel.trans hVβ hxβ, hxβ, hxr⟩)⟩

/-- One-step witness rank bound for a single formula `χ` over `vStageIn M.carrier α`. -/
private theorem exists_reflect_one (M : CTM.{u}) (χ : ZFFormula)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) :
    ∃ β ∈ M.carrier, β.IsOrdinal ∧ α ∈ β ∧
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
        (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
        ∃ x ∈ vStageIn M.carrier β, Realize M.carrier χ (envCons x ρ) := by
  let S := vStageIn M.carrier α
  have hSM : S ∈ M.carrier := vStageIn_mem hαM
  let D := tupleSpace M.carrier χ.freeBound S
  have hDM : D ∈ M.carrier := tupleSpace_mem hSM
  have hR := uniform_realize_tuple.{u} χ
  have hdef : Definable2 M.carrier fun t b ↦
      ((∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))) ∧
        (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i)) ∧
          x.rank.toZFSet = b) ∧
        (∀ y ∈ M.carrier, Realize M.carrier χ (envCons y fun i ↦ apply t (zfNat i)) →
          b ⊆ y.rank.toZFSet)) ∨
      ((¬ ∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))) ∧ b = ∅) := by
    have h1 : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply (ρ 0) (zfNat i)) :=
      TreePoset.Uniform.ex (hR.reindex (fun | 0 => 0 | _ => 1))
    have h2 : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply (ρ 0) (zfNat i)) ∧
          (ρ 1) = x.rank.toZFSet :=
      TreePoset.Uniform.ex ((hR.reindex (fun | 0 => 0 | _ => 1)).and
        (CaptureCanonical.rank.reindex (fun | 0 => 2 | _ => 0)))
    have h3 : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ y ∈ V, Realize V χ (envCons y fun i ↦ apply (ρ 0) (zfNat i)) →
          ρ 1 ⊆ y.rank.toZFSet :=
      (((CaptureFormula.imp (hR.reindex (fun | 0 => 0 | _ => 1))
        (TreePoset.Uniform.ex ((CaptureCanonical.rank.reindex (fun | 0 => 0 | _ => 1)).and
          (.bounded (PureDelta0.subset 3 0))))).not.ex.not)).of_iff fun V _ ρ hρ ↦ by
        simp only [not_exists, not_and, not_not, Function.comp_apply, envCons_zero, envCons_succ]
        refine forall₂_congr fun y hy ↦ imp_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hs⟩ ↦ he ▸ hs,
           fun hs ↦ ⟨y.rank.toZFSet, rank_toZFSet_mem hy, rfl, hs⟩⟩
    exact CaptureCanonical.definable
      ((h1.and (h2.and h3)).or (h1.not.and (.bounded (PureDelta0.isEmpty 1))))
      |>.of_iff fun _ _ ↦ by
        refine or_congr (and_congr_right fun _ ↦ and_congr_left fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ eq_comm) Iff.rfl
  obtain ⟨R, hRM, hRiff⟩ := replacement_of_definable hdef hDM fun t _ ↦ by
    by_cases hex : ∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))
    · obtain ⟨x₀, hx₀M, hx₀R, hmin⟩ := CaptureCanonical.least (V := M.carrier)
        (Φ := fun x ↦ Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))) hex
      have hord_le {a b : Ordinal.{u}} (h : a ≤ b) : a.toZFSet ⊆ b.toZFSet :=
        ((ZFSet.isOrdinal_toZFSet _).subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet _)).mpr <|
          (lt_or_eq_of_le h).elim
            (fun h' ↦ .inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr h'))
            (fun h' ↦ .inl (congrArg Ordinal.toZFSet h'))
      refine ⟨x₀.rank.toZFSet, ⟨rank_toZFSet_mem hx₀M, .inl ⟨hex, ⟨x₀, hx₀M, hx₀R, rfl⟩,
        fun y hyM hyR ↦ hord_le (le_of_not_gt (hmin y hyM hyR))⟩⟩, fun b ⟨_, hb⟩ ↦ ?_⟩
      rcases hb with ⟨-, ⟨x₁, hx₁M, hx₁R, rfl⟩, hbmin⟩ | ⟨hn, -⟩
      · exact ZFSet.ext fun z ↦ ⟨fun h ↦ hbmin x₀ hx₀M hx₀R h,
          fun h ↦ hord_le (le_of_not_gt (hmin x₁ hx₁M hx₁R)) h⟩
      · exact (hn hex).elim
    · exact ⟨∅, ⟨empty_mem _, .inr ⟨hex, rfl⟩⟩, fun b ⟨_, hb⟩ ↦ by
        rcases hb with ⟨h, -⟩ | ⟨-, rfl⟩
        · exact (hex h).elim
        · rfl⟩
  let u := ZFSet.sUnion (insert α R)
  have huM : u ∈ M.carrier := sUnion_mem (insert_mem hαM hRM)
  have huO : u.IsOrdinal := isOrdinal_sUnion fun b hb ↦ by
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hbR
    · exact hαO
    · obtain ⟨_, _, -, hb⟩ := (hRiff b).mp hbR
      rcases hb with ⟨-, ⟨_, -, -, rfl⟩, -⟩ | ⟨-, rfl⟩
      · exact ZFSet.isOrdinal_toZFSet _
      · exact ZFSet.isOrdinal_empty
  let β := insert u u
  have hβM : β ∈ M.carrier := insert_mem huM huM
  have hβO : β.IsOrdinal := ZFSet.isOrdinal_succ huO
  have hαβ : α ∈ β := by
    have hαsub : α ⊆ u := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_insert α R, hz⟩
    rcases (hαO.subset_iff_eq_or_mem huO).mp hαsub with he | hlt
    · rw [he]; exact ZFSet.mem_insert u u
    · exact ZFSet.mem_insert_of_mem u hlt
  refine ⟨β, hβM, hβO, hαβ, fun ρ hρ ⟨x, hxM, hxR⟩ ↦ ?_⟩
  let t := ZFSet.range fun i : Fin χ.freeBound ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
  obtain ⟨htD, happ⟩ := tuple_mem_tupleSpace hSM ρ (fun i _ ↦ hρ i)
  have henv : Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i)) :=
    (realize_congr fun i hi ↦ by
      cases i with
      | zero => rfl
      | succ k =>
        have hk : k < χ.freeBound := by omega
        exact (happ k hk).symm).mp hxR
  obtain ⟨x₀, hx₀M, hx₀R, hmin⟩ := CaptureCanonical.least (V := M.carrier)
    (Φ := fun y ↦ Realize M.carrier χ (envCons y fun i ↦ apply t (zfNat i))) ⟨x, hxM, henv⟩
  have hbR : x₀.rank.toZFSet ∈ R := (hRiff _).mpr ⟨rank_toZFSet_mem hx₀M, t, htD,
    .inl ⟨⟨x, hxM, henv⟩, ⟨x₀, hx₀M, hx₀R, rfl⟩, fun y hyM hyR ↦
      ((ZFSet.isOrdinal_toZFSet _).subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet _)).mpr <|
        (lt_or_eq_of_le (le_of_not_gt (hmin y hyM hyR))).elim
          (fun h ↦ .inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr h))
          (fun h ↦ .inl (congrArg Ordinal.toZFSet h))⟩⟩
  have hx₀β : x₀.rank.toZFSet ∈ β := by
    have hsub : x₀.rank.toZFSet ⊆ u :=
      fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_insert_of_mem α hbR, hz⟩
    rcases ((ZFSet.isOrdinal_toZFSet _).subset_iff_eq_or_mem huO).mp hsub with he | hlt
    · exact he ▸ ZFSet.mem_insert u u
    · exact ZFSet.mem_insert_of_mem u hlt
  have hx₀S : x₀ ∈ vStageIn M.carrier β := (mem_vStageIn_iff hβM hβO).mpr
    ⟨hx₀M, by simpa [Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hx₀β⟩
  exact ⟨x₀, hx₀S, (realize_congr fun i hi ↦ by
    cases i with
    | zero => rfl
    | succ k =>
      have hk : k < χ.freeBound := by omega
      exact happ k hk).mp hx₀R⟩

/-- One-step witness rank bound for a finite list of formulas. -/
private theorem exists_reflect_list (M : CTM.{u}) (l : List ZFFormula)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) (hαO : α.IsOrdinal) :
    ∃ β ∈ M.carrier, β.IsOrdinal ∧ α ∈ β ∧
      ∀ χ, .ex χ ∈ l → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
        (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
        ∃ x ∈ vStageIn M.carrier β, Realize M.carrier χ (envCons x ρ) := by
  induction l with
  | nil => exact ⟨insert α α, insert_mem hαM hαM, ZFSet.isOrdinal_succ hαO,
      ZFSet.mem_insert α α, fun _ h ↦ nomatch h⟩
  | cons ψ l ih =>
    obtain ⟨β₁, hβ₁M, hβ₁O, hαβ₁, h1⟩ := ih
    cases ψ with
    | ex χ =>
      obtain ⟨β₂, hβ₂M, hβ₂O, hαβ₂, h2⟩ := exists_reflect_one M χ hαM hαO
      rcases hβ₁O.mem_trichotomous hβ₂O with hlt | heq | hgt
      · refine ⟨β₂, hβ₂M, hβ₂O, hαβ₂, fun χ' hmem ρ hρ hex ↦ ?_⟩
        rcases List.mem_cons.mp hmem with he | hl
        · injection he with e; subst e; exact h2 ρ hρ hex
        · obtain ⟨x, hx, hxR⟩ := h1 χ' hl ρ hρ hex
          exact ⟨x, (mem_vStageIn_iff hβ₂M hβ₂O).mpr
            ⟨TransitiveModel.trans (vStageIn_mem hβ₁M) hx,
              lt_trans ((mem_vStageIn_iff hβ₁M hβ₁O).mp hx).2 (ZFSet.rank_lt_of_mem hlt)⟩, hxR⟩
      · subst heq
        refine ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hmem ρ hρ hex ↦ ?_⟩
        rcases List.mem_cons.mp hmem with he | hl
        · injection he with e; subst e; exact h2 ρ hρ hex
        · exact h1 χ' hl ρ hρ hex
      · refine ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hmem ρ hρ hex ↦ ?_⟩
        rcases List.mem_cons.mp hmem with he | hl
        · injection he with e; subst e
          obtain ⟨x, hx, hxR⟩ := h2 ρ hρ hex
          exact ⟨x, (mem_vStageIn_iff hβ₁M hβ₁O).mpr
            ⟨TransitiveModel.trans (vStageIn_mem hβ₂M) hx,
              lt_trans ((mem_vStageIn_iff hβ₂M hβ₂O).mp hx).2 (ZFSet.rank_lt_of_mem hgt)⟩, hxR⟩
        · exact h1 χ' hl ρ hρ hex
    | eq | mem | and | not =>
      exact ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hmem ↦
        h1 χ' ((List.mem_cons.mp hmem).resolve_left fun h ↦ nomatch h)⟩

/-- Definability of the minimal ordinal `β` meeting `exists_reflect_list` for a fixed list `l`. -/
private theorem exists_min_reflect_step (M : CTM.{u}) (l : List ZFFormula) :
    ∃ step : ZFSet.{u} → ZFSet.{u},
      (∀ α ∈ M.carrier, step α ∈ M.carrier) ∧
      Definable2 M.carrier (fun α β ↦ β = step α) ∧
      ∀ α ∈ M.carrier, α.IsOrdinal → α ≠ ∅ →
        (step α).IsOrdinal ∧ α ∈ step α ∧
        ∀ χ, .ex χ ∈ l → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
          (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
          ∃ x ∈ vStageIn M.carrier (step α), Realize M.carrier χ (envCons x ρ) := by
  let Good (α β : ZFSet.{u}) : Prop :=
    β.IsOrdinal ∧ α ∈ β ∧
      ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace M.carrier χ.freeBound (vStageIn M.carrier α),
        (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))) →
        ∃ x ∈ vStageIn M.carrier β, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i))
  have hGood_u : TreePoset.Uniform.{u} fun V _ ρ ↦
      (ρ 1).IsOrdinal ∧ ρ 0 ∈ ρ 1 ∧
        ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V (ρ 0)),
          (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
          ∃ x ∈ vStageIn V (ρ 1), Realize V χ (envCons x fun i ↦ apply t (zfNat i)) := by
    have hlist : ∀ l' : List ZFFormula, TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ χ, .ex χ ∈ l' → ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V (ρ 0)),
          (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
          ∃ x ∈ vStageIn V (ρ 1), Realize V χ (envCons x fun i ↦ apply t (zfNat i)) := fun l' ↦ by
      induction l' with
      | nil =>
        exact (TreePoset.Uniform.bounded (PureDelta0.eq 0 0)).of_iff fun _ _ _ _ ↦
          ⟨(fun _ _ h ↦ by cases h), fun _ ↦ rfl⟩
      | cons ψ l' ih =>
        cases ψ with
        | ex χ =>
          exact ((uniform_goodOne.{u} χ).and ih).of_iff fun _ _ _ _ ↦
            ⟨fun ⟨h1, h2⟩ χ' hm ↦ (List.mem_cons.mp hm).elim
              (fun e ↦ by cases e; exact h1) (h2 χ'),
             fun h ↦ ⟨h χ List.mem_cons_self, fun χ' hm ↦ h χ' (List.mem_cons_of_mem _ hm)⟩⟩
        | eq | mem | and | not =>
          exact ih.of_iff fun _ _ _ _ ↦
            ⟨fun h χ' hm ↦ h χ' ((List.mem_cons.mp hm).resolve_left fun e ↦ nomatch e),
             fun h χ' hm ↦ h χ' (List.mem_cons_of_mem _ hm)⟩
    exact (uniform_isOrdinal.reindex (fun | 0 => 1 | _ => 0)).and
      ((TreePoset.Uniform.bounded (PureDelta0.mem 0 1)).and (hlist l))
  let Rel (V : Set ZFSet.{u}) [TransitiveModel V] (α β : ZFSet.{u}) : Prop :=
    ((α.IsOrdinal ∧ α ≠ ∅) ∧
      (β.IsOrdinal ∧ α ∈ β ∧
        ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V α),
          (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
          ∃ x ∈ vStageIn V β, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) ∧
      ∀ γ ∈ V,
        (γ.IsOrdinal ∧ α ∈ γ ∧
          ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V α),
            (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
            ∃ x ∈ vStageIn V γ, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
        β ⊆ γ) ∨
    (¬ (α.IsOrdinal ∧ α ≠ ∅) ∧ β = ∅)
  have hRel_def : Definable2 M.carrier (Rel M.carrier) := by
    have hONe : TreePoset.Uniform.{u} fun _ _ ρ ↦ (ρ 0).IsOrdinal ∧ ρ 0 ≠ ∅ :=
      uniform_isOrdinal.and (TreePoset.Uniform.bounded (PureDelta0.isEmpty 0).not)
    have hmin : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ γ ∈ V,
          (γ.IsOrdinal ∧ ρ 0 ∈ γ ∧
            ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace V χ.freeBound (vStageIn V (ρ 0)),
              (∃ x ∈ V, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
              ∃ x ∈ vStageIn V γ, Realize V χ (envCons x fun i ↦ apply t (zfNat i))) →
          ρ 1 ⊆ γ :=
      ((CaptureFormula.imp (hGood_u.reindex (fun | 0 => 1 | _ => 0))
        (CaptureFormula.sub (.var 2) (.var 0))).not.ex.not).of_iff fun _ _ _ _ ↦ by
        simp only [not_exists, not_and, not_not, envCons_zero, envCons_succ]
        rfl
    exact CaptureCanonical.definable
      ((hONe.and (hGood_u.and hmin)).or (hONe.not.and (.bounded (PureDelta0.isEmpty 1))))
  have hex : ∀ α ∈ M.carrier, ∃ β ∈ M.carrier,
      Rel M.carrier α β ∧ ∀ γ ∈ M.carrier, Rel M.carrier α γ → γ = β := by
    intro α hαM
    by_cases hαO : α.IsOrdinal ∧ α ≠ ∅
    · obtain ⟨hαO, hαne⟩ := hαO
      obtain ⟨β₀, hβ₀M, hβ₀O, hαβ₀, hβ₀⟩ := exists_reflect_list M l hαM hαO
      have h0a : ∅ ∈ α :=
        (ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hαO).mp (ZFSet.empty_subset _)
          |>.resolve_left (Ne.symm hαne)
      have hGβ₀ : Good α β₀ := ⟨hβ₀O, hαβ₀, fun χ hχ t htD ⟨x, hxM, hxR⟩ ↦ by
        let ρ' (i : ℕ) : ZFSet.{u} := if i < χ.freeBound then apply t (zfNat i) else ∅
        have hρ'S : ∀ i, ρ' i ∈ vStageIn M.carrier α := fun i ↦ by
          by_cases hi : i < χ.freeBound
          · simp only [ρ', hi, ↓reduceIte]
            exact apply_mem_codomain ((mem_tupleSpace (vStageIn_mem hαM)).mp htD).2
              (zfNat_mem_iff.mpr hi)
          · simp only [ρ', hi, ↓reduceIte]
            exact (mem_vStageIn_iff hαM hαO).mpr
              ⟨empty_mem _, by simpa using ZFSet.rank_lt_of_mem h0a⟩
        have hxR' : Realize M.carrier χ (envCons x ρ') :=
          (realize_congr fun i hi ↦ by
            cases i with
            | zero => rfl
            | succ k =>
              have hk : k < χ.freeBound := by omega
              simp [ρ', hk]).mp hxR
        obtain ⟨x₀, hx₀S, hx₀R⟩ := hβ₀ χ hχ ρ' hρ'S ⟨x, hxM, hxR'⟩
        exact ⟨x₀, hx₀S, (realize_congr fun i hi ↦ by
          cases i with
          | zero => rfl
          | succ k =>
            have hk : k < χ.freeBound := by omega
            simp [ρ', hk]).mp hx₀R⟩⟩
      obtain ⟨β, hβM, hβG, hβmin⟩ :=
        CaptureCanonical.least (V := M.carrier) (Φ := Good α) ⟨β₀, hβ₀M, hGβ₀⟩
      have hβsub : ∀ γ ∈ M.carrier, Good α γ → β ⊆ γ := fun γ hγM hγG ↦
        (hβG.1.subset_iff_eq_or_mem hγG.1).mpr <|
          (lt_or_eq_of_le (le_of_not_gt (hβmin γ hγM hγG))).elim
            (fun h ↦ .inr (by
              have := Ordinal.toZFSet_mem_toZFSet_iff.mpr h
              rwa [hβG.1.toZFSet_rank_eq, hγG.1.toZFSet_rank_eq] at this))
            (fun h ↦ .inl (by
              have := congrArg Ordinal.toZFSet h
              rwa [hβG.1.toZFSet_rank_eq, hγG.1.toZFSet_rank_eq] at this))
      refine ⟨β, hβM, .inl ⟨⟨hαO, hαne⟩, hβG, hβsub⟩, fun γ hγM hγR ↦ ?_⟩
      rcases hγR with ⟨-, hγG, hγsub⟩ | ⟨hn, -⟩
      · exact ZFSet.ext fun z ↦ ⟨fun h ↦ hγsub β hβM hβG h, fun h ↦ hβsub γ hγM hγG h⟩
      · exact (hn ⟨hαO, hαne⟩).elim
    · exact ⟨∅, empty_mem _, .inr ⟨hαO, rfl⟩, fun γ _ hγR ↦ by
        rcases hγR with ⟨h, -⟩ | ⟨-, rfl⟩
        · exact (hαO h).elim
        · rfl⟩
  classical
  let step (α : ZFSet.{u}) : ZFSet.{u} :=
    if h : α ∈ M.carrier then (hex α h).choose else ∅
  refine ⟨step, fun α hα ↦ by simp only [step, hα, ↓reduceDIte]; exact (hex α hα).choose_spec.1,
    hRel_def.of_iff fun ρ hρ ↦ by
      simp only [step, hρ 0, ↓reduceDIte]
      exact ⟨fun h ↦ (hex (ρ 0) (hρ 0)).choose_spec.2.2 (ρ 1) (hρ 1) h,
        fun h ↦ h ▸ (hex (ρ 0) (hρ 0)).choose_spec.2.1⟩,
    fun α hα hαO hαne ↦ ?_⟩
  have hR := (hex α hα).choose_spec.2.1
  have hst : step α = (hex α hα).choose := by simp [step, hα]
  rw [hst]
  rcases hR with ⟨-, ⟨hO, hlt, hG⟩, -⟩ | ⟨hn, -⟩
  · refine ⟨hO, hlt, fun χ hχ ρ hρ ⟨x, hxM, hxR⟩ ↦ ?_⟩
    let t := ZFSet.range fun i : Fin χ.freeBound ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
    obtain ⟨htD, happ⟩ := tuple_mem_tupleSpace (vStageIn_mem hα) ρ (fun i _ ↦ hρ i)
    have hR' : ∃ x ∈ M.carrier, Realize M.carrier χ (envCons x fun i ↦ apply t (zfNat i)) :=
      ⟨x, hxM, (realize_congr fun i hi ↦ by
        cases i with
        | zero => rfl
        | succ k =>
          have hk : k < χ.freeBound := by omega
          exact (happ k hk).symm).mp hxR⟩
    obtain ⟨x₀, hx₀S, hx₀R⟩ := hG χ hχ t htD hR'
    exact ⟨x₀, hx₀S, (realize_congr fun i hi ↦ by
      cases i with
      | zero => rfl
      | succ k =>
        have hk : k < χ.freeBound := by omega
        exact happ k hk).mp hx₀R⟩
  · exact (hn ⟨hαO, hαne⟩).elim

/-- Definability of the reflection-sequence recursion step. -/
private theorem definable3_reflect_step (M : CTM.{u}) {α₀ : ZFSet.{u}} (hα₀M : α₀ ∈ M.carrier)
    {st : ZFSet.{u} → ZFSet.{u}} (hstD : Definable2 M.carrier fun α β ↦ β = st α) :
    letI := Classical.decEq ZFSet.{u}
    Definable3 M.carrier fun n prev b ↦ b = if n = ∅ then α₀ else st (ZFSet.sUnion (ran prev)) := by
  classical
  have h0D : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 = ∅ :=
    CaptureCanonical.definable (TreePoset.Uniform.bounded (PureDelta0.isEmpty 0))
  have hαD : DefinablePred M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 2 = α₀ :=
    ⟨.eq 4 1, fun | 0 => α₀ | _ => ∅, fun k ↦ by cases k <;> [exact hα₀M; exact empty_mem _],
     fun _ _ ↦ by simp [interleave]⟩
  have hsu : Definable2 M.carrier fun prev a ↦ a = ZFSet.sUnion (ran prev) := by
    have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 = ZFSet.sUnion (ran (ρ 0)) :=
      (((CaptureFormula.mem (.var 0) (.var 2)).iff
        (TreePoset.Uniform.ex (TreePoset.Uniform.ex
          ((CaptureFormula.mem (CaptureFormula.Term.pair (.var 0) (.var 1)) (.var 3)).and
            (CaptureFormula.mem (.var 2) (.var 1)))))).not.ex.not).of_iff fun V _ ρ hρ ↦ by
        simp only [not_exists, not_and, not_not, envCons_zero, envCons_succ]
        constructor
        · intro hiff; ext z; by_cases hz : z ∈ V
          · have hziff := hiff z hz
            change z ∈ ρ 1 ↔
              ∃ v ∈ V, ∃ a ∈ V, ZFSet.pair a v ∈ ρ 0 ∧ z ∈ v at hziff
            rw [hziff, ZFSet.mem_sUnion]
            exact ⟨fun ⟨v, _, a, _, hp, hzv⟩ ↦ ⟨v, mem_ran.mpr ⟨a, hp⟩, hzv⟩,
              fun ⟨v, hv, hzv⟩ ↦ let ⟨a, hp⟩ := mem_ran.mp hv
                ⟨v, TransitiveModel.trans (ran_mem (hρ 0)) hv,
                 a, TransitiveModel.trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨v, hp⟩), hp, hzv⟩⟩
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans (sUnion_mem (ran_mem (hρ 0))) h)).elim⟩
        · intro he z _
          change z ∈ ρ 1 ↔
            ∃ v ∈ V, ∃ a ∈ V, ZFSet.pair a v ∈ ρ 0 ∧ z ∈ v
          rw [he, ZFSet.mem_sUnion]
          exact ⟨fun ⟨v, hv, hzv⟩ ↦ let ⟨a, hp⟩ := mem_ran.mp hv
              ⟨v, TransitiveModel.trans (ran_mem (hρ 0)) hv,
               a, TransitiveModel.trans (dom_mem (hρ 0)) (mem_dom.mpr ⟨v, hp⟩), hp, hzv⟩,
            fun ⟨v, _, a, _, hp, hzv⟩ ↦ ⟨v, mem_ran.mpr ⟨a, hp⟩, hzv⟩⟩
    exact CaptureCanonical.definable hu
  exact ((h0D.and hαD).or (h0D.not.and
    (DefinablePred.ex ((hsu.reindex (fun | 0 => 2 | 1 => 0 | _ => 0)).and
      (hstD.reindex (fun | 0 => 0 | 1 => 3 | _ => 0)))))).of_iff fun ρ hρ ↦ by
    by_cases h0 : ρ 0 = ∅
    · simp [h0]
    · simp only [h0, false_and, false_or, not_false_eq_true, true_and]
      exact ⟨fun ⟨w, _, he1, he2⟩ ↦ by
          change w = ZFSet.sUnion (ran (ρ 1)) at he1
          change ρ 2 = st w at he2
          exact he1 ▸ he2,
        fun he ↦ ⟨ZFSet.sUnion (ran (ρ 1)), sUnion_mem (ran_mem (hρ 1)), rfl, he⟩⟩

/-- Tarski–Vaught reflection along an increasing `ω`-chain of `vStageIn` ordinals. -/
private theorem tarski_vStage_limit (M : CTM.{u}) {φ : ZFFormula}
    {f : ℕ → ZFSet.{u}} {α : ZFSet.{u}} (hαM : α ∈ M.carrier)
    (hfM : ∀ n, f n ∈ M.carrier) (hfO : ∀ n, (f n).IsOrdinal)
    (h0f : ∀ n, ∅ ∈ f n) (hmono : ∀ j k, j ≤ k → f j ⊆ f k)
    (hV_eq : ∀ {x}, x ∈ vStageIn M.carrier α ↔ ∃ n : ℕ, x ∈ vStageIn M.carrier (f n))
    (hstep : ∀ n (χ : ZFFormula), .ex χ ∈ subformulas φ → ∀ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ vStageIn M.carrier (f n)) →
      (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
      ∃ x ∈ vStageIn M.carrier (f (n + 1)), Realize M.carrier χ (envCons x ρ)) :
    ∀ ψ ∈ subformulas φ, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
      (Realize { z | z ∈ vStageIn M.carrier α } ψ ρ ↔ Realize M.carrier ψ ρ) := by
  intro ψ; induction ψ with
  | eq _ _ => intro _ _ _; rfl
  | mem _ _ => intro _ _ _; rfl
  | and _ _ ih₁ ih₂ =>
    intro hmem ρ hρ
    exact and_congr (ih₁ (mem_subformulas_of_and hmem).1 ρ hρ)
      (ih₂ (mem_subformulas_of_and hmem).2 ρ hρ)
  | not _ ih => intro hmem ρ hρ; exact not_congr (ih (mem_subformulas_of_not hmem) ρ hρ)
  | ex χ ih =>
    intro hmem ρ hρ
    constructor
    · rintro ⟨x, hxS, hxR⟩
      exact ⟨x, TransitiveModel.trans (vStageIn_mem hαM) hxS,
        (ih (mem_subformulas_of_ex hmem) (envCons x ρ)
          (fun i ↦ by cases i <;> [exact hxS; exact hρ _])).mp hxR⟩
    · rintro ⟨x, hxM, hxR⟩
      have hfin_bd : ∀ k : ℕ, ∃ n : ℕ,
          ∀ i < k, ρ i ∈ vStageIn M.carrier (f n) := by
        intro k; induction k with
        | zero => exact ⟨0, fun _ h ↦ nomatch h⟩
        | succ k ihk =>
          obtain ⟨n₁, h1⟩ := ihk
          obtain ⟨n₂, h2⟩ := hV_eq.mp (hρ k)
          refine ⟨max n₁ n₂, fun i hi ↦ ?_⟩
          by_cases hik : i = k
          · subst hik
            exact (mem_vStageIn_iff (hfM _) (hfO _)).mpr
              ⟨TransitiveModel.trans (vStageIn_mem (hfM n₂)) h2,
                lt_of_lt_of_le ((mem_vStageIn_iff (hfM n₂) (hfO n₂)).mp h2).2
                  ((ZFSet.rank_le_iff).mpr fun z hz ↦
                    ZFSet.rank_lt_of_mem (hmono n₂ (max n₁ n₂) (Nat.le_max_right _ _) hz))⟩
          · have h1i := h1 i (by omega)
            exact (mem_vStageIn_iff (hfM _) (hfO _)).mpr
              ⟨TransitiveModel.trans (vStageIn_mem (hfM n₁)) h1i,
                lt_of_lt_of_le ((mem_vStageIn_iff (hfM n₁) (hfO n₁)).mp h1i).2
                  ((ZFSet.rank_le_iff).mpr fun z hz ↦
                    ZFSet.rank_lt_of_mem (hmono n₁ (max n₁ n₂) (Nat.le_max_left _ _) hz))⟩
      obtain ⟨n, hn⟩ := hfin_bd χ.freeBound
      let ρ' (i : ℕ) : ZFSet.{u} := if i < χ.freeBound then ρ i else ∅
      have hρ'S : ∀ i, ρ' i ∈ vStageIn M.carrier (f n) := fun i ↦ by
        by_cases hi : i < χ.freeBound
        · simp [ρ', hi, hn i hi]
        · simp only [ρ', hi, ↓reduceIte]
          exact (mem_vStageIn_iff (hfM n) (hfO n)).mpr
            ⟨empty_mem _, by simpa using ZFSet.rank_lt_of_mem (h0f n)⟩
      have hxR' : Realize M.carrier χ (envCons x ρ') :=
        (realize_congr fun i hi ↦ by
          cases i with
          | zero => rfl
          | succ k =>
            have hk : k < χ.freeBound := by omega
            simp [ρ', hk]).mp hxR
      obtain ⟨x₀, hx₀S, hx₀R⟩ := hstep n χ hmem ρ' hρ'S ⟨x, hxM, hxR'⟩
      have hx₀α : x₀ ∈ vStageIn M.carrier α := hV_eq.mpr ⟨n + 1, hx₀S⟩
      have hx₀R' : Realize M.carrier χ (envCons x₀ ρ) :=
        (realize_congr fun i hi ↦ by
          cases i with
          | zero => rfl
          | succ k =>
            have hk : k < χ.freeBound := by omega
            simp [ρ', hk]).mp hx₀R
      exact ⟨x₀, hx₀α, (ih (mem_subformulas_of_ex hmem) (envCons x₀ ρ)
        (fun i ↦ by cases i <;> [exact hx₀α; exact hρ _])).mpr hx₀R'⟩

/-- For any `M : CTM.{u}`, `φ : ZFFormula`, and `A ∈ M.carrier`, there exists an ordinal
`α ∈ M.carrier` such that `A ∈ vStageIn M.carrier α` and `vStageIn M.carrier α` reflects `φ`. -/
theorem exists_vStage_reflecting (M : CTM.{u}) (φ : ZFFormula)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    ∃ α ∈ M.carrier, α.IsOrdinal ∧ A ∈ vStageIn M.carrier α ∧
      ∀ ψ ∈ subformulas φ, ∀ ρ : ℕ → ZFSet.{u},
        (∀ i, ρ i ∈ vStageIn M.carrier α) →
        (Realize { z | z ∈ vStageIn M.carrier α } ψ ρ ↔ Realize M.carrier ψ ρ) := by
  let l := subformulas φ
  let α₀ := insert (insert A.rank.toZFSet A.rank.toZFSet) (insert A.rank.toZFSet A.rank.toZFSet)
  have hα₀M : α₀ ∈ M.carrier :=
    insert_mem (insert_mem (rank_toZFSet_mem hAM) (rank_toZFSet_mem hAM))
      (insert_mem (rank_toZFSet_mem hAM) (rank_toZFSet_mem hAM))
  have hα₀O : α₀.IsOrdinal :=
    ZFSet.isOrdinal_succ (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _))
  have h0_α₀ : ∅ ∈ α₀ := by
    have h1 := ZFSet.isOrdinal_empty.subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet A.rank)
      |>.mp (ZFSet.empty_subset _)
    rcases h1 with he | hlt
    · exact ZFSet.mem_insert_of_mem _ (he ▸ ZFSet.mem_insert _ _)
    · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hlt)
  obtain ⟨st, hstM, hstD, hst⟩ := exists_min_reflect_step M l
  classical
  let stepFn (n prev : ZFSet.{u}) : ZFSet.{u} :=
    if n = ∅ then α₀ else st (ZFSet.sUnion (ran prev))
  have hstepM : ∀ n ∈ M.carrier, ∀ prev ∈ M.carrier, stepFn n prev ∈ M.carrier := fun n _ _ hp ↦ by
    by_cases h0 : n = ∅
    · simp [stepFn, h0, hα₀M]
    · simp [stepFn, h0, hstM _ (sUnion_mem (ran_mem hp))]
  have hstepD : Definable3 M.carrier fun n prev b ↦ b = stepFn n prev :=
    definable3_reflect_step M hα₀M hstD
  let seq := wfRecGraph stepFn ZFSet.omega.{u}
  have hseqM : seq ∈ M.carrier := wfRecGraph_mem hstepM hstepD omega_mem
  have hseq_zero : wfRec stepFn (zfNat 0) = α₀ := by rw [wfRec_eq]; simp [stepFn, zfNat]
  have hprop : ∀ k : ℕ, (wfRec stepFn (zfNat k)).IsOrdinal ∧ ∅ ∈ wfRec stepFn (zfNat k) ∧
      (∀ j ≤ k, wfRec stepFn (zfNat j) ⊆ wfRec stepFn (zfNat k)) ∧
      wfRec stepFn (zfNat (k + 1)) = st (wfRec stepFn (zfNat k)) := by
    intro k; induction k with
    | zero =>
      have hsucc : wfRec stepFn (zfNat 1) = st (wfRec stepFn (zfNat 0)) := by
        rw [wfRec_eq]
        have hne : zfNat.{u} 1 ≠ ∅ :=
          fun h ↦ ZFSet.notMem_empty (zfNat 0) (h ▸ ZFSet.mem_insert _ _)
        simp only [stepFn, hne, ↓reduceIte]
        congr 1; ext z; rw [ZFSet.mem_sUnion]; constructor
        · rintro ⟨v, hv, hzv⟩
          obtain ⟨m, hm⟩ := mem_ran.mp hv
          obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1) hm')
          have hj : j = 0 := by have := zfNat_mem_iff.mp hm'; omega
          subst hj; exact hzv
        · intro hz
          exact ⟨wfRec stepFn (zfNat 0),
            mem_ran.mpr ⟨zfNat 0, mem_wfRecGraph.mpr
              ⟨zfNat 0, zfNat_mem_iff.mpr Nat.zero_lt_one, rfl⟩⟩, hz⟩
      exact ⟨hseq_zero ▸ hα₀O, hseq_zero ▸ h0_α₀,
        fun j hj ↦ by
          have : j = 0 := by omega
          subst this; exact subset_rfl,
        hsucc⟩
    | succ k ih =>
      have hwm := wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
      have hne0 : wfRec stepFn (zfNat k) ≠ ∅ :=
        fun h ↦ ZFSet.notMem_empty ∅ (h ▸ ih.2.1)
      have hsk := hst _ hwm ih.1 hne0
      have hOk1 : (wfRec stepFn (zfNat (k + 1))).IsOrdinal := ih.2.2.2 ▸ hsk.1
      have h0k1 : ∅ ∈ wfRec stepFn (zfNat (k + 1)) :=
        ih.2.2.2 ▸ hsk.1.isTransitive _ hsk.2.1 ih.2.1
      have hsubk1 : ∀ j ≤ k + 1, wfRec stepFn (zfNat j) ⊆ wfRec stepFn (zfNat (k + 1)) :=
        fun j hj ↦ by
          by_cases hjk : j = k + 1
          · subst hjk; exact subset_rfl
          · exact fun z hz ↦ ih.2.2.2 ▸ hsk.1.isTransitive _ hsk.2.1 (ih.2.2.1 j (by omega) hz)
      have hsucc : wfRec stepFn (zfNat (k + 2)) = st (wfRec stepFn (zfNat (k + 1))) := by
        rw [wfRec_eq]
        have hne : zfNat.{u} (k + 2) ≠ ∅ :=
          fun h ↦ ZFSet.notMem_empty (zfNat (k + 1)) (h ▸ ZFSet.mem_insert _ _)
        simp only [stepFn, hne, ↓reduceIte]
        congr 1; ext z; rw [ZFSet.mem_sUnion]; constructor
        · rintro ⟨v, hv, hzv⟩
          obtain ⟨m, hm⟩ := mem_ran.mp hv
          obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2)) hm')
          exact hsubk1 j (Nat.le_of_lt_succ (zfNat_mem_iff.mp hm')) hzv
        · intro hz
          exact ⟨wfRec stepFn (zfNat (k + 1)),
            mem_ran.mpr ⟨zfNat (k + 1), mem_wfRecGraph.mpr
              ⟨zfNat (k + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self (k + 1)), rfl⟩⟩, hz⟩
      exact ⟨hOk1, h0k1, hsubk1, hsucc⟩
  have hord (n : ℕ) : (wfRec stepFn (zfNat n)).IsOrdinal ∧
      wfRec stepFn (zfNat n) ∈ wfRec stepFn (zfNat (n + 1)) := by
    have hwn := wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
    have hne0 : wfRec stepFn (zfNat n) ≠ ∅ := fun h ↦ ZFSet.notMem_empty ∅ (h ▸ (hprop n).2.1)
    exact ⟨(hprop n).1, (hprop n).2.2.2 ▸ (hst _ hwn (hprop n).1 hne0).2.1⟩
  let α := ZFSet.sUnion (ran seq)
  have hαM : α ∈ M.carrier := sUnion_mem (ran_mem hseqM)
  have hαO : α.IsOrdinal := isOrdinal_sUnion fun b hb ↦ by
    obtain ⟨m, hm⟩ := mem_ran.mp hb
    obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'
    exact (hord n).1
  have hmem_α (n : ℕ) : wfRec stepFn (zfNat n) ∈ α := by
    have hsub : wfRec stepFn (zfNat n) ⊆ α := fun z hz ↦
      ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
        ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hz⟩
    rcases ((hord n).1.subset_iff_eq_or_mem hαO).mp hsub with he | hlt
    · exfalso
      have h2 : wfRec stepFn (zfNat (n + 1)) ⊆ α := fun z hz ↦
        ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
          ⟨zfNat (n + 1), mem_wfRecGraph.mpr ⟨zfNat (n + 1), zfNat_mem_omega (n + 1), rfl⟩⟩, hz⟩
      exact ZFSet.mem_irrefl _ (he ▸ h2 (hord n).2)
    · exact hlt
  have hA_in : A ∈ vStageIn M.carrier α := (mem_vStageIn_iff hαM hαO).mpr
    ⟨hAM, by
      have : A.rank.toZFSet ∈ α := hαO.isTransitive _ (hmem_α 0)
        (hseq_zero ▸ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
      simpa [Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem this⟩
  have hV_eq {x : ZFSet.{u}} :
      x ∈ vStageIn M.carrier α ↔ ∃ n : ℕ, x ∈ vStageIn M.carrier (wfRec stepFn (zfNat n)) := by
    constructor
    · intro hx
      obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff hαM hαO).mp hx
      have hlt : x.rank.toZFSet ∈ α := by
        rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxrk, rfl⟩
      obtain ⟨v, hv, hxv⟩ := ZFSet.mem_sUnion.mp hlt
      obtain ⟨m, hm⟩ := mem_ran.mp hv
      obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'
      exact ⟨n, (mem_vStageIn_iff
        (wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
        (hord n).1).mpr ⟨hxM, by simpa [Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hxv⟩⟩
    · rintro ⟨n, hx⟩
      have hwn := wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff hwn (hord n).1).mp hx
      exact (mem_vStageIn_iff hαM hαO).mpr ⟨hxM, lt_trans hxrk (ZFSet.rank_lt_of_mem (hmem_α n))⟩
  refine ⟨α, hαM, hαO, hA_in,
    tarski_vStage_limit M (φ := φ) hαM
      (fun n ↦ wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
      (fun n ↦ (hord n).1) (fun n ↦ (hprop n).2.1) (fun j k hjk ↦ (hprop k).2.2.1 j hjk)
      hV_eq fun n χ hmem ρ hρ hex ↦ ?_⟩
  have hwn := wfRec_mem hstepM hstepD (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hne0 : wfRec stepFn (zfNat n) ≠ ∅ := fun h ↦ ZFSet.notMem_empty ∅ (h ▸ (hprop n).2.1)
  exact (hprop n).2.2.2 ▸ (hst _ hwn (hord n).1 hne0).2.2 χ hmem ρ hρ hex

/-! ### Part 3: Uniform formula and bridge invariance for `CaptureStages.atCut` -/

/-- A single uniform relation characterizing `c = atCut Φ he ht i`. -/
def IsAtCut (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V]
    (E T i c : ZFSet.{u}) : Prop :=
  ∃ g ∈ V, IsFunction g ∧ (∀ x ∈ dom g, ∀ y ∈ x, y ∈ dom g) ∧
    i ∈ dom g ∧ apply g i = c ∧
    ∀ x ∈ dom g,
      Select V (Rule Φ V E T x
        (ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g)) (apply g x)

/-- `IsAtCut Φ` is a uniform formula independent of `V`. -/
theorem isAtCut_uniform (Φ : Recipe.{u}) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ IsAtCut Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hSel : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) (ρ 4) :=
    (selection (S := fun V _ ρ ↦ Rule Φ V (ρ 1) (ρ 2) (ρ 3) (ρ 4))
      ((rule Φ).reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0))).reindex
      (fun | 0 => 4 | n + 1 => n)
  have hTr : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∀ x ∈ dom (ρ 0), ∀ y ∈ x, y ∈ dom (ρ 0) :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (CaptureFormula.ball (.var 0)
        (CaptureFormula.mem (.var 0) (CaptureFormula.Term.domain (.var 2))))
  have hIn : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 3 ∈ dom (ρ 0) :=
    CaptureFormula.mem (.var 3) (CaptureFormula.Term.domain (.var 0))
  have hAp : TreePoset.Uniform.{u} fun _ _ ρ ↦ apply (ρ 0) (ρ 3) = ρ 4 :=
    CaptureFormula.eq (CaptureFormula.Term.value (.var 0) (.var 3)) (.var 4)
  have hSep : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ p ∈ V, p ∈ ρ 0 ↔ p ∈ ρ 2 ∧ ∃ y ∈ ρ 1, ∃ w ∈ V, p = ZFSet.pair y w :=
    CaptureFormula.all
      ((CaptureFormula.mem (.var 0) (.var 1)).iff
        ((CaptureFormula.mem (.var 0) (.var 3)).and
          (CaptureFormula.bex (.var 2) (TreePoset.Uniform.ex
            (CaptureFormula.eq (.var 2) (CaptureFormula.Term.pair (.var 1) (.var 0)))))))
  have hSelAp : TreePoset.Uniform.{u} fun V _ ρ ↦
      Select V (Rule Φ V (ρ 3) (ρ 4) (ρ 1) (ρ 0)) (apply (ρ 2) (ρ 1)) :=
    (TreePoset.Uniform.ex
      ((CaptureFormula.eq (.var 0) (CaptureFormula.Term.value (.var 3) (.var 2))).and
        (hSel.reindex (fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 1 | _ => 0)))).of_iff
      fun _ _ ρ hρ ↦ ⟨fun ⟨w, _, hw, hs⟩ ↦ by
        change w = apply (ρ 2) (ρ 1) at hw
        change Select _ _ w at hs
        rwa [hw] at hs,
        fun hs ↦ ⟨apply (ρ 2) (ρ 1), apply_mem (hρ 2) (hρ 1), rfl, hs⟩⟩
  have hStep : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ dom (ρ 0), ∃ s ∈ V,
        (∀ p ∈ V, p ∈ s ↔ p ∈ ρ 0 ∧ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) ∧
        Select V (Rule Φ V (ρ 1) (ρ 2) x s) (apply (ρ 0) x) :=
    CaptureFormula.ball (CaptureFormula.Term.domain (.var 0))
      (TreePoset.Uniform.ex ((hSep.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).and hSelAp))
  refine (TreePoset.Uniform.ex (CaptureCanonical.function.and
    (hTr.and (hIn.and (hAp.and hStep))))).of_iff fun V _ ρ _ ↦
    exists_congr fun g ↦ and_congr_right fun hgV ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ forall₂_congr fun x hx ↦ ?_
  have hxV : x ∈ V := TransitiveModel.trans (dom_mem hgV) hx
  have hsep_mem : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g ∈ V :=
    sep_mem_of_definable
      (DefinablePred.bex_const TransitiveModel.trans hxV
        (DefinablePred.ex ((Delta0Pred.isPair TransitiveModel.trans
          TransitiveModel.nonempty 1 0 2).toDefinable))
        |>.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hgV
  constructor
  · rintro ⟨s, hsV', hsiff, hsel⟩
    have hseq : s = ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g := by
      ext p; by_cases hp : p ∈ V
      · rw [hsiff p hp, ZFSet.mem_sep]; simp only [envCons_zero]
      · exact ⟨fun h ↦ (hp (TransitiveModel.trans hsV' h)).elim,
          fun h ↦ (hp (TransitiveModel.trans hgV (ZFSet.mem_sep.mp h).1)).elim⟩
    exact hseq ▸ hsel
  · intro hsel
    exact ⟨_, hsep_mem, fun _ _ ↦ ZFSet.mem_sep, hsel⟩

/-- For every `i ∈ V`, `IsAtCut Φ V E T i c` holds iff `c = atCut Φ he ht i`. -/
theorem isAtCut_iff (Φ : Recipe.{u}) {E T i c : ZFSet.{u}}
    (he : E ∈ V) (ht : T ∈ V) (hi : i ∈ V) :
    IsAtCut Φ V E T i c ↔ c = atCut Φ he ht i := by
  constructor
  · rintro ⟨g, hgV, hgfn, hgtr, hid, happi, hrec⟩
    have hval : ∀ x, x ∈ dom g → apply g x = atCut Φ he ht x := by
      intro x; induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hxd
        have hxV : x ∈ V := TransitiveModel.trans (dom_mem hgV) hxd
        have htab_eq : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w) g =
            table Φ he ht x := by
          ext p; rw [ZFSet.mem_sep, table, mem_wfRecGraph]
          constructor
          · rintro ⟨hpg, y, hyx, w, -, hpeq⟩
            rw [hpeq] at hpg ⊢
            exact ⟨y, hyx, congrArg (ZFSet.pair y)
              ((apply_eq_of_mem hgfn hpg).symm.trans (ih y hyx (hgtr x hxd y hyx)))⟩
          · rintro ⟨y, hyx, hpeq⟩
            rw [hpeq]
            have hyd := hgtr x hxd y hyx
            have hpw := pair_apply_mem hgfn hyd
            have hwy : apply g y = wfRec (step Φ he ht) y := ih y hyx hyd
            exact ⟨by rwa [← hwy], y, hyx, wfRec (step Φ he ht) y,
              hwy ▸ apply_mem hgV (TransitiveModel.trans (dom_mem hgV) hyd), rfl⟩
        have hsel1 := hrec x hxd
        rw [htab_eq] at hsel1
        have hsel2 := (step_spec Φ he ht hxV (table_mem Φ he ht hxV)).2
        change apply g x = wfRec (step Φ he ht) x
        rw [wfRec_eq]
        exact Select.unique (apply_mem hgV hxV)
          (step_mem Φ he ht x hxV _ (table_mem Φ he ht hxV)) hsel1 hsel2
    exact happi.symm.trans (hval i hid)
  · rintro rfl
    let t := insert i (tc i)
    have htV : t ∈ V := insert_mem hi (tc_mem hi)
    have hGrV := wfRecGraph_mem (step_mem Φ he ht) (step_def Φ he ht) htV
    have hfn : IsFunction (wfRecGraph (step Φ he ht) t) := csIter_isFunction_wfRecGraph _ _
    have hdom : ∀ x, x ∈ dom (wfRecGraph (step Φ he ht) t) ↔ x ∈ t := fun x ↦ by
      rw [mem_dom]; constructor
      · rintro ⟨v, hv⟩; obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hv
        exact (ZFSet.pair_inj.mp hp).1 ▸ hx'
      · intro hx; exact ⟨atCut Φ he ht x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
    refine ⟨wfRecGraph (step Φ he ht) t, hGrV, hfn,
      fun x hxd y hyx ↦ (hdom y).mpr (insert_tc_trans ((hdom x).mp hxd) hyx),
      (hdom i).mpr (ZFSet.mem_insert _ _),
      apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨i, ZFSet.mem_insert _ _, rfl⟩),
      fun x hxd ↦ ?_⟩
    have hxt := (hdom x).mp hxd
    have hxV := TransitiveModel.trans htV hxt
    have htab_eq : ZFSet.sep (fun p ↦ ∃ y ∈ x, ∃ w ∈ V, p = ZFSet.pair y w)
        (wfRecGraph (step Φ he ht) t) = table Φ he ht x := by
      ext p; rw [ZFSet.mem_sep, mem_wfRecGraph, table, mem_wfRecGraph]
      constructor
      · rintro ⟨⟨y', -, hp⟩, y, hyx, w, -, hpeq⟩
        rw [hpeq] at hp ⊢
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨y, hyx, rfl⟩
      · rintro ⟨y, hyx, hpeq⟩
        rw [hpeq]
        have hyt := insert_tc_trans hxt hyx
        exact ⟨⟨y, hyt, rfl⟩, y, hyx, atCut Φ he ht y,
          atCut_mem Φ he ht (TransitiveModel.trans htV hyt), rfl⟩
    rw [htab_eq, apply_eq_of_mem hfn (mem_wfRecGraph.mpr ⟨x, hxt, rfl⟩)]
    change Select V (Rule Φ V E T x (table Φ he ht x)) (wfRec (step Φ he ht) x)
    rw [wfRec_eq]
    exact (step_spec Φ he ht hxV (table_mem Φ he ht hxV)).2

/-- Any `CaptureHull.Bridge V V θ K` fixing a reflecting stage `vStageIn V α` carries
`atCut Φ hE₁ hT₁ i` to `atCut Φ hE₂ hT₂ i`. -/
theorem bridge_maps_atCut (Φ : Recipe.{u}) (b : Bridge V V θ K)
    {φ : ZFFormula}
    (hφ : ∀ {U : Set ZFSet.{u}} [TransitiveModel U] (ρ : ℕ → ZFSet.{u}),
      (∀ k, ρ k ∈ U) → (Realize U φ ρ ↔ IsAtCut Φ U (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    {α : ZFSet.{u}} (hαV : α ∈ V) (hαO : α.IsOrdinal)
    (hVαK : vStageIn V α ∈ K) (hmap_Vα : b.map (vStageIn V α) = vStageIn V α)
    (hrefl : ∀ ρ : ℕ → ZFSet.{u}, (∀ k, ρ k ∈ vStageIn V α) →
      (Realize { z | z ∈ vStageIn V α } φ ρ ↔ Realize V φ ρ))
    {E₁ E₂ T₁ T₂ i : ZFSet.{u}}
    (hE₁ : E₁ ∈ V) (hE₂ : E₂ ∈ V) (hT₁ : T₁ ∈ V) (hT₂ : T₂ ∈ V) (hi : i ∈ V)
    (hE₁K : E₁ ∈ K) (hT₁K : T₁ ∈ K) (hiK : i ∈ K)
    (hmapE : b.map E₁ = E₂) (hmapT : b.map T₁ = T₂) (hmapi : b.map i = i)
    (hE₁A : E₁ ∈ vStageIn V α) (hT₁A : T₁ ∈ vStageIn V α) (hiA : i ∈ vStageIn V α)
    (hc₁K : atCut Φ hE₁ hT₁ i ∈ K)
    (hc₁A : atCut Φ hE₁ hT₁ i ∈ vStageIn V α) :
    b.map (atCut Φ hE₁ hT₁ i) = atCut Φ hE₂ hT₂ i := by
  let c₁ := atCut Φ hE₁ hT₁ i
  have hrel_form : ∀ (χ : ZFFormula) (s : ℕ), ∃ ψ : ZFFormula,
      ∀ (ρ : ℕ → ZFSet.{u}), ρ s ∈ space V θ →
        (Realize (space V θ) ψ ρ ↔ Realize { z | z ∈ ρ s } χ ρ) := by
    intro χ; induction χ with
    | eq j k => intro _; exact ⟨.eq j k, fun _ _ ↦ Iff.rfl⟩
    | mem j k => intro _; exact ⟨.mem j k, fun _ _ ↦ Iff.rfl⟩
    | and _ _ ih₁ ih₂ =>
      intro s; obtain ⟨ψ₁, h₁⟩ := ih₁ s; obtain ⟨ψ₂, h₂⟩ := ih₂ s
      exact ⟨.and ψ₁ ψ₂, fun ρ hρ ↦ and_congr (h₁ ρ hρ) (h₂ ρ hρ)⟩
    | not _ ih =>
      intro s; obtain ⟨ψ, h⟩ := ih s
      exact ⟨.not ψ, fun ρ hρ ↦ not_congr (h ρ hρ)⟩
    | ex _ ih =>
      intro s; obtain ⟨ψ, h⟩ := ih (s + 1)
      exact ⟨.ex ((ZFFormula.mem 0 (s + 1)).and ψ), fun ρ hρ ↦
        ⟨fun ⟨x, _, hxs, hxR⟩ ↦ ⟨x, hxs, (h (envCons x ρ) hρ).mp hxR⟩,
         fun ⟨x, hxs, hxR⟩ ↦ ⟨x, b.source.down hρ hxs, hxs, (h (envCons x ρ) hρ).mpr hxR⟩⟩⟩
  let s := max 4 φ.freeBound
  have hs0 : 0 ≠ s := by omega
  have hs1 : 1 ≠ s := by omega
  have hs2 : 2 ≠ s := by omega
  have hs3 : 3 ≠ s := by omega
  let ρ : ℕ → ZFSet.{u} := fun k ↦
    if k = 0 then E₁ else if k = 1 then T₁ else if k = 2 then i
    else if k = 3 then c₁ else if k = s then vStageIn V α else ∅
  have hρK : ∀ k, ρ k ∈ K := fun k ↦ by
    simp only [ρ]; split_ifs
    · exact hE₁K
    · exact hT₁K
    · exact hiK
    · exact hc₁K
    · exact hVαK
    · exact b.source.empty
  have h0_mem_Vα : ∅ ∈ vStageIn V α :=
    (mem_vStageIn_iff hαV hαO).mpr ⟨empty_mem _, by
      have hαne : α ≠ ∅ := by
        intro he; subst he
        have := ((mem_vStageIn_iff hαV hαO).mp hiA).2
        simp at this
      have h0a : ∅ ∈ α :=
        (ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hαO).mp (ZFSet.empty_subset _)
          |>.resolve_left (Ne.symm hαne)
      simpa using ZFSet.rank_lt_of_mem h0a⟩
  let ρ₀ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else ρ k
  have hρ₀A : ∀ k, ρ₀ k ∈ vStageIn V α := fun k ↦ by
    simp only [ρ₀, ρ]; split_ifs
    · exact h0_mem_Vα
    · exact hE₁A
    · exact hT₁A
    · exact hiA
    · exact hc₁A
    · exact h0_mem_Vα
  have hρ_eq_ρ₀ : Realize { z | z ∈ vStageIn V α } φ ρ ↔ Realize { z | z ∈ vStageIn V α } φ ρ₀ :=
    realize_congr fun k hk ↦ by
      have : k ≠ s := by omega
      simp [ρ₀, this]
  have h1 : Realize { z | z ∈ vStageIn V α } φ ρ :=
    hρ_eq_ρ₀.mpr ((hrefl ρ₀ hρ₀A).mpr ((hφ ρ₀ (fun k ↦
      TransitiveModel.trans (vStageIn_mem hαV) (hρ₀A k))).mpr
      (by simpa [ρ₀, ρ, hs0, hs1, hs2, hs3] using (isAtCut_iff Φ hE₁ hT₁ hi).mpr rfl)))
  obtain ⟨ψ, hψ⟩ := hrel_form φ s
  have hρs : ρ s = vStageIn V α := by simp [ρ, hs0.symm, hs1.symm, hs2.symm, hs3.symm]
  have h2 : Realize { z | z ∈ vStageIn V α } φ (b.map ∘ ρ) := by
    have htr := (hψ ρ (b.source.member (hρK s))).mpr (hρs.symm ▸ h1)
    have htr' := (b.transfer ψ ρ hρK).mp htr
    have he := (hψ (b.map ∘ ρ) (b.image (hρK s))).mp htr'
    have hms : (b.map ∘ ρ) s = vStageIn V α := by
      change b.map (ρ s) = vStageIn V α; rw [hρs, hmap_Vα]
    exact hms ▸ he
  let ρ₁ : ℕ → ZFSet.{u} := fun k ↦ if k = s then ∅ else (b.map ∘ ρ) k
  have hρ₁A : ∀ k, ρ₁ k ∈ vStageIn V α := fun k ↦ by
    by_cases hks : k = s
    · simpa [ρ₁, hks] using h0_mem_Vα
    · simp only [ρ₁, hks, ↓reduceIte, Function.comp_apply]
      rw [← hmap_Vα]
      exact (b.mem (hρK k) hVαK).mp (by simpa [ρ₀, hks] using hρ₀A k)
  have h2' : Realize { z | z ∈ vStageIn V α } φ ρ₁ :=
    (realize_congr fun k hk ↦ by
      have : k ≠ s := by omega
      simp [ρ₁, this]).mp h2
  have h3 : IsAtCut Φ V E₂ T₂ i (b.map c₁) := by
    have h := (hφ ρ₁ (fun k ↦ TransitiveModel.trans (vStageIn_mem hαV) (hρ₁A k))).mp
      ((hrefl ρ₁ hρ₁A).mp h2')
    have h0' : ρ₁ 0 = E₂ := by simp [ρ₁, ρ, hs0, hmapE]
    have h1' : ρ₁ 1 = T₂ := by simp [ρ₁, ρ, hs1, hmapT]
    have h2'' : ρ₁ 2 = i := by simp [ρ₁, ρ, hs2, hmapi]
    have h3' : ρ₁ 3 = b.map c₁ := by simp [ρ₁, ρ, hs3]
    rwa [h0', h1', h2'', h3'] at h
  exact (isAtCut_iff Φ hE₂ hT₂ hi).mp h3

end TopologyByExample.Forcing.CaptureFinal
