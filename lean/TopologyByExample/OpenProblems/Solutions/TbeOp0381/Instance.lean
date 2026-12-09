/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0381.Setting
public import TopologyByExample.OpenProblems.Solutions.TbeOp0019.Cardinals
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# An instance of the hypotheses of Balogh's construction

We take the columns to be the initial ordinal of the continuum `𝔠` and the stages to be the
initial ordinal of `2 ^ 𝔠`, and build listings `req` of requests and `ctrl` of control pairs
satisfying `Setting req ctrl`.

* There are at most `2 ^ 𝔠` requests, so they can be listed along the stages with each request
  occurring arbitrarily late; König's theorem gives `𝔠 < cof (2 ^ 𝔠)`, which bounds every family
  of `𝔠` finite sets of stages.
* A request equal to its trace on a countable set of columns is coded by a sequence of columns
  and data indexed by natural numbers, so there are at most `𝔠` of them; hence there are at most
  `𝔠` control pairs with a countable set of columns and a countable table supported on traces,
  and they can be listed along the columns with each occurring arbitrarily late. König's theorem
  gives `ℵ₀ < cof 𝔠`, so countable sets of columns are bounded.

## Main results

* `TopologyByExample.ScreenableDowker.mk_col`: there are `𝔠` columns.
* `TopologyByExample.ScreenableDowker.exists_setting`: the hypotheses can be met.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Cardinal Set
open TopologyByExample.KappaDowker (exists_toType_above_of_lt_cof mk_Iio_ord_toType_lt)

namespace TopologyByExample.ScreenableDowker

/-- The columns: the initial ordinal of the continuum. -/
abbrev Col : Type := (Cardinal.continuum.{0}).ord.ToType

/-- The stages: the initial ordinal of `2 ^ 𝔠`. -/
abbrev Stage : Type := ((2 : Cardinal.{0}) ^ Cardinal.continuum.{0}).ord.ToType

/-- There are continuum many columns. -/
theorem mk_col : #Col = 𝔠 := Cardinal.mk_ord_toType _

/-- There are `2 ^ 𝔠` stages. -/
theorem mk_stage : #Stage = 2 ^ 𝔠 := Cardinal.mk_ord_toType _

/-- König: the continuum has uncountable cofinality. -/
theorem aleph0_lt_cof_col : ℵ₀ < (Cardinal.ord 𝔠).cof := by
  have h := Cardinal.lt_cof_ord_power (le_refl ℵ₀) one_lt_two
  rwa [two_power_aleph0] at h

/-- König: the cofinality of `2 ^ 𝔠` exceeds `𝔠`. -/
theorem continuum_lt_cof_stage : 𝔠 < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
  Cardinal.lt_cof_ord_power aleph0_le_continuum one_lt_two

/-- `2 ^ 𝔠` is infinite. -/
theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor _).le

/-- The cofinality of `2 ^ 𝔠` is uncountable. -/
theorem aleph0_lt_cof_stage : ℵ₀ < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof :=
  aleph0_le_continuum.trans_lt continuum_lt_cof_stage

/-- A recurrent enumeration along the initial ordinal of `κ`. -/
theorem exists_recurrent_ord_toType {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hcof : ℵ₀ < κ.ord.cof)
    (R : Type) [Nonempty R] (hR : #R ≤ κ) :
    ∃ r : κ.ord.ToType → R, ∀ a : κ.ord.ToType, ∀ b : R, ∃ c, a < c ∧ r c = b := by
  classical
  have hcard : #(κ.ord.ToType × R) = #κ.ord.ToType := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_ord_toType]
    exact Cardinal.mul_eq_left hκ hR (Cardinal.mk_ne_zero R)
  let e : κ.ord.ToType × R ≃ κ.ord.ToType := Classical.choice (Cardinal.eq.1 hcard)
  refine ⟨fun c ↦ (e.symm c).2, ?_⟩
  intro a b
  by_contra! h
  obtain ⟨d, hd⟩ := exists_toType_above_of_lt_cof (ι := Unit)
    ((Cardinal.mk_le_aleph0 (α := Unit)).trans_lt hcof) fun _ ↦ a
  have hlt (i : κ.ord.ToType) : e (i, b) < d := by
    by_contra hle
    exact h (e (i, b)) ((hd ()).trans_le (not_lt.1 hle)) (by simp)
  let g : κ.ord.ToType → Iio d := fun i ↦ ⟨e (i, b), hlt i⟩
  have hg : Function.Injective g := by
    intro i j hij
    exact (Prod.mk.inj (e.injective (congrArg Subtype.val hij))).1
  have hc := Cardinal.mk_le_of_injective hg
  rw [Cardinal.mk_ord_toType] at hc
  exact (mk_Iio_ord_toType_lt κ d).not_ge hc

/-- There are at most `2 ^ 𝔠` requests on the columns. -/
theorem mk_request_le : #(Request Col) ≤ 2 ^ 𝔠 := by
  let f : (Set (Col × ℕ) × Set (Col × ℕ)) ⊕ (ℕ × (Col → Set (Col × ℕ))) → Request Col
    | .inl p => .pair p.1 p.2
    | .inr p => .seq p.1 p.2
  have hf : Function.Surjective f := by
    rintro (⟨S₀, S₁⟩ | ⟨n, S⟩)
    · exact ⟨.inl (S₀, S₁), rfl⟩
    · exact ⟨.inr (n, S), rfl⟩
  refine (Cardinal.mk_le_of_surjective hf).trans ?_
  have hset : #(Set (Col × ℕ)) = 2 ^ 𝔠 := by
    rw [mk_set, mk_prod, lift_id, lift_id, mk_col, mk_nat, continuum_mul_aleph0]
  have hfun : #(Col → Set (Col × ℕ)) = 2 ^ 𝔠 := by
    rw [← power_def, hset, mk_col, ← power_mul, mul_eq_self aleph0_le_continuum]
  have h2 := aleph0_le_two_power_continuum
  rw [mk_sum, mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id, lift_id, hset, hfun, mk_nat,
    mul_eq_self h2, mul_eq_right h2 h2 aleph0_ne_zero, add_eq_self h2]

/-- There is a column. -/
instance : Nonempty Col := Cardinal.mk_ne_zero_iff.1 (by rw [mk_col]; exact continuum_ne_zero)

/-- The control pairs used in the construction: a countable set of columns and a countable ctrlTable
supported on traces. -/
def GoodCtrl (c : Ctrl Col) : Prop :=
  c.A.Countable ∧ {r | c.d r ≠ none}.Countable ∧ ∀ r, c.d r ≠ none → trace c.A r = r

/-- The requests that are their own trace on some countable set of columns. -/
def TraceFixed : Set (Request Col) := {r | ∃ A : Set Col, A.Countable ∧ trace A r = r}

/-- Codes for the requests in `TraceFixed`: a listing of columns and data indexed by natural
numbers. -/
abbrev TraceCode : Type := (ℕ → Col) × ((Set (ℕ × ℕ) × Set (ℕ × ℕ)) ⊕ (ℕ × (ℕ → Set (ℕ × ℕ))))

/-- The request coded by a code. -/
def decodeTrace : TraceCode → Request Col
  | (e, .inl P) => .pair (Prod.map e id '' P.1) (Prod.map e id '' P.2)
  | (e, .inr Q) => .seq Q.1 fun ρ ↦ ⋃ i, if e i = ρ then Prod.map e id '' Q.2 i else ∅

/-- Every request fixed by the trace on a countable set has a code. -/
theorem traceFixed_subset_range : TraceFixed ⊆ range decodeTrace := by
  rintro r ⟨A, hA, h⟩
  obtain ⟨e, he⟩ := Set.countable_iff_exists_subset_range.1 hA
  have hsub {S : Set (Col × ℕ)} (hS : ∀ x ∈ S, x.1 ∈ A) : S ⊆ range (Prod.map e id) := by
    intro x hx
    obtain ⟨i, hi⟩ := he (hS x hx)
    exact ⟨(i, x.2), by simp [hi]⟩
  cases r with
  | pair S₀ S₁ =>
    simp only [trace, Request.pair.injEq] at h
    refine ⟨(e, .inl (Prod.map e id ⁻¹' S₀, Prod.map e id ⁻¹' S₁)), ?_⟩
    simp only [decodeTrace, Request.pair.injEq]
    constructor
    · refine image_preimage_eq_of_subset (hsub fun x hx ↦ ?_)
      rw [← h.1] at hx
      exact hx.2
    · refine image_preimage_eq_of_subset (hsub fun x hx ↦ ?_)
      rw [← h.2] at hx
      exact hx.2
  | seq n S =>
    simp only [trace, Request.seq.injEq, true_and] at h
    refine ⟨(e, .inr (n, fun i ↦ Prod.map e id ⁻¹' S (e i))), ?_⟩
    simp only [decodeTrace, Request.seq.injEq, true_and]
    have hSA (ρ : Col) : ∀ y ∈ S ρ, y.1 ∈ A ∧ ρ ∈ A := by
      intro y hy
      rw [← congrFun h ρ] at hy
      split_ifs at hy with hρ
      · exact ⟨hy.2, hρ⟩
      · exact absurd hy (notMem_empty y)
    funext ρ
    ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨i, hi⟩
      split_ifs at hi with hρ
      · subst hρ
        exact image_preimage_subset _ _ hi
      · exact absurd hi (notMem_empty x)
    · intro hx
      obtain ⟨i, rfl⟩ := he (hSA ρ x hx).2
      refine ⟨i, ?_⟩
      simp only [↓reduceIte]
      rwa [image_preimage_eq_of_subset (hsub fun y hy ↦ (hSA _ y hy).1)]

/-- There are at most continuum many codes. -/
theorem mk_traceCode_le : #TraceCode ≤ 𝔠 := by
  have hfun : #(ℕ → Col) = 𝔠 := by rw [← power_def, mk_col, mk_nat, continuum_power_aleph0]
  have hset : #(Set (ℕ × ℕ)) = 𝔠 := by
    rw [mk_set, mk_prod, lift_id, mk_nat, aleph0_mul_aleph0, two_power_aleph0]
  have hfs : #(ℕ → Set (ℕ × ℕ)) = 𝔠 := by
    rw [← power_def, hset, mk_nat, continuum_power_aleph0]
  rw [mk_prod, mk_sum, mk_prod, mk_prod]
  simp only [lift_id, hfun, hset, hfs, mk_nat, continuum_mul_self, aleph0_mul_continuum,
    continuum_add_self, le_refl]

/-- There are at most continuum many requests fixed by a countable trace. -/
theorem mk_traceFixed_le : #TraceFixed ≤ 𝔠 :=
  (mk_le_mk_of_subset traceFixed_subset_range).trans (mk_range_le.trans mk_traceCode_le)

/-- There are at most continuum many pairs of a fixed request and a preference. -/
theorem mk_traceFixed_prod_le : #(TraceFixed × (Bool ⊕ Col)) ≤ 𝔠 := by
  simp only [mk_prod, mk_sum, lift_id, mk_bool, mk_col]
  calc #TraceFixed * (2 + 𝔠) ≤ 𝔠 * (𝔠 + 𝔠) := by
        gcongr
        · exact mk_traceFixed_le
        · exact (nat_lt_continuum 2).le
    _ = 𝔠 := by rw [continuum_add_self, continuum_mul_self]

/-- The ctrlTable of a control pair, as a set of pairs (fixed request, preference). -/
def ctrlTable (c : Ctrl Col) : Set (TraceFixed × (Bool ⊕ Col)) := {p | c.d p.1.val = some p.2}

/-- The table of a good control pair is countable. -/
theorem mk_ctrlTable_le {c : Ctrl Col} (hc : GoodCtrl c) : #(ctrlTable c) ≤ ℵ₀ := by
  refine le_trans ?_ (le_aleph0_iff_set_countable.2 hc.2.1)
  refine Cardinal.mk_le_of_injective (f := fun p : ctrlTable c ↦
    (⟨p.val.1.val, by simp [show c.d p.val.1.val = some p.val.2 from p.property]⟩ :
      {r | c.d r ≠ none})) ?_
  rintro ⟨⟨r, v⟩, hp⟩ ⟨⟨r', v'⟩, hp'⟩ h
  simp only [Subtype.mk.injEq] at h
  have h' : r = r' := Subtype.ext h
  subst h'
  have : v = v' := Option.some_injective _ ((hp : c.d r.val = some v).symm.trans hp')
  subst this
  rfl

/-- The table of a good control pair determines its preferences. -/
theorem mem_ctrlTable_iff {c : Ctrl Col} (hc : GoodCtrl c) (r : Request Col) (v : Bool ⊕ Col) :
    c.d r = some v ↔
      ∃ hr : r ∈ TraceFixed, ((⟨r, hr⟩, v) : TraceFixed × (Bool ⊕ Col)) ∈ ctrlTable c := by
  constructor
  · intro h
    exact ⟨⟨c.A, hc.1, hc.2.2 r (by simp [h])⟩, h⟩
  · rintro ⟨_, h⟩
    exact h

/-- There are at most continuum many good control pairs. -/
theorem mk_goodCtrl_le : #{c : Ctrl Col // GoodCtrl c} ≤ 𝔠 := by
  let f : {c : Ctrl Col // GoodCtrl c} →
      {A : Set Col // #A ≤ ℵ₀} × {s : Set (TraceFixed × (Bool ⊕ Col)) // #s ≤ ℵ₀} :=
    fun c ↦ (⟨c.val.A, le_aleph0_iff_set_countable.2 c.property.1⟩,
      ⟨ctrlTable c.val, mk_ctrlTable_le c.property⟩)
  have hf : Function.Injective f := by
    rintro ⟨⟨A, d⟩, hc⟩ ⟨⟨A', d'⟩, hc'⟩ h
    simp only [f, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨rfl, ht⟩ := h
    have hd : d = d' := by
      funext r
      refine Option.ext fun v ↦ ?_
      rw [mem_ctrlTable_iff (c := ⟨A, d⟩) hc, mem_ctrlTable_iff (c := ⟨A, d'⟩) hc', ht]
    subst hd
    rfl
  refine (Cardinal.mk_le_of_injective hf).trans ?_
  rw [mk_prod, lift_id, lift_id]
  calc #{A : Set Col // #A ≤ ℵ₀} * #{s : Set (TraceFixed × (Bool ⊕ Col)) // #s ≤ ℵ₀}
      ≤ 𝔠 ^ ℵ₀ * 𝔠 ^ ℵ₀ := by
        gcongr
        · refine (mk_bounded_set_le _ _).trans (power_le_power_right ?_)
          rw [mk_col]
          exact max_le le_rfl aleph0_le_continuum
        · refine (mk_bounded_set_le _ _).trans (power_le_power_right ?_)
          exact max_le mk_traceFixed_prod_le aleph0_le_continuum
    _ = 𝔠 := by rw [continuum_power_aleph0, continuum_mul_self]

/-- **Existence of the setting.** There are listings of requests along the stages and of control
pairs along the columns satisfying the hypotheses of Balogh's argument. -/
theorem exists_setting :
    ∃ (req : Stage → Request Col) (ctrl : Col → Ctrl Col), Setting req ctrl := by
  classical
  have : Nonempty (Request Col) := ⟨.pair ∅ ∅⟩
  obtain ⟨req, hreq⟩ := exists_recurrent_ord_toType aleph0_le_two_power_continuum
    aleph0_lt_cof_stage (Request Col) mk_request_le
  have : Nonempty {c : Ctrl Col // GoodCtrl c} :=
    ⟨⟨⟨∅, fun _ ↦ none⟩, countable_empty, by simp, by simp⟩⟩
  obtain ⟨ctrl₀, hctrl⟩ := exists_recurrent_ord_toType aleph0_le_continuum aleph0_lt_cof_col
    {c : Ctrl Col // GoodCtrl c} mk_goodCtrl_le
  have hcol2 : #(Col × (Col × ℕ)) = 𝔠 := by
    simp only [mk_prod, lift_id, mk_col, mk_nat, continuum_mul_aleph0, continuum_mul_self]
  refine ⟨req, fun β ↦ (ctrl₀ β).val, ⟨⟨fun g ↦ ?_, fun r ξ ↦ ?_, fun n ↦ ?_⟩, fun s hs ↦ ?_,
    fun β ↦ (ctrl₀ β).property.1, fun c hA hd ht β₀ ↦ ?_⟩⟩
  · have hU : #(⋃ y, (g y : Set Stage)) < ((2 : Cardinal.{0}) ^ 𝔠).ord.cof := by
      refine (mk_iUnion_le _).trans_lt (lt_of_le_of_lt ?_ continuum_lt_cof_stage)
      rw [hcol2]
      calc 𝔠 * ⨆ y, #(g y : Set Stage) ≤ 𝔠 * ℵ₀ := by
            gcongr
            exact ciSup_le' fun y ↦
              le_aleph0_iff_set_countable.2 (Finset.finite_toSet _).countable
        _ = 𝔠 := continuum_mul_aleph0
    obtain ⟨ξ, hξ⟩ := exists_toType_above_of_lt_cof hU Subtype.val
    exact ⟨ξ, fun y η hη ↦ hξ ⟨η, mem_iUnion.2 ⟨y, hη⟩⟩⟩
  · obtain ⟨η, h₁, h₂⟩ := hreq ξ r
    exact ⟨η, h₁.le, h₂⟩
  · have h : #Col = #(Col × ℕ) := by
      simp only [mk_prod, lift_id, mk_col, mk_nat, continuum_mul_aleph0]
    let e : Col ≃ Col × ℕ := (Cardinal.eq.1 h).some
    exact ⟨e, fun x _ ↦ ⟨e.symm x, e.apply_symm_apply x⟩⟩
  · obtain ⟨β, hβ⟩ := exists_toType_above_of_lt_cof (ι := s)
      ((le_aleph0_iff_set_countable.2 hs).trans_lt aleph0_lt_cof_col) Subtype.val
    exact ⟨β, fun γ hγ ↦ hβ ⟨γ, hγ⟩⟩
  · obtain ⟨β, h₁, h₂⟩ := hctrl β₀ ⟨c, hA, hd, ht⟩
    exact ⟨β, h₁, congrArg Subtype.val h₂⟩

end TopologyByExample.ScreenableDowker
