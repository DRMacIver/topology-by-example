/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Blocks
import all TopologyByExample.Forcing.ColumnModels.RandomLarge
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# The change of a value under the change of a block

Let `V y` be the set coded by a level code at the coin tosses `y` along some sequence of
coordinates, and let `a` be a block of coordinates. Suppose that on a set `X` of generic sequences
the change of `V y` under the addition of a set `C` to the block is, modulo a finite set, a set
`Ψ y C` which does not depend on the block. Then for almost all `y` the change of `V` at the place
`n` has the same value for `95` percent of all changes of the block, for almost all `n`. The proof
adds to the block the tosses in a second, independent block `b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.RandomColumns
open MeasureTheory Filter Set

/-- The set with the level code `c` at the coin tosses `y` along `e`. -/
@[expose] def valueAt (c : ZFSet.{u}) (e : ℕ → ZFSet.{u}) (y : ZFSet.{u} → Bool) : Set ℕ :=
  value c fun i ↦ y (e i)

open scoped Classical in
/-- The change at `n` of the set coded by `c` if `C` is added to the block `a`. -/
@[expose] noncomputable def change (c : ZFSet.{u}) (e a : ℕ → ZFSet.{u}) (C : Set ℕ) (n : ℕ)
    (y : ZFSet.{u} → Bool) : Bool :=
  decide (n ∈ valueAt c e y) ^^ decide (n ∈ valueAt c e (addAt a C y))

theorem change_eq_true {c : ZFSet.{u}} {e a : ℕ → ZFSet.{u}} {C : Set ℕ} {n : ℕ}
    {y : ZFSet.{u} → Bool} : change c e a C n y = true ↔
      ¬ (n ∈ valueAt c e y ↔ n ∈ valueAt c e (addAt a C y)) := by
  unfold change
  by_cases h : n ∈ valueAt c e y <;> by_cases h' : n ∈ valueAt c e (addAt a C y) <;> simp [h, h']

/-- If most changes of the block `a` lead to a member of `X`, then some finite change of `y` leads
to a member of `X` to which `C` can be added, and there the change of the set coded by `c`
at `n` is the usual one, for almost all `n`. -/
@[expose] def Typical (c : ZFSet.{u}) (e a : ℕ → ZFSet.{u}) (X : Set (ZFSet.{u} → Bool))
    (C : Set ℕ) (y : ZFSet.{u} → Bool) : Prop :=
  99 / 100 < coinMeasure.real {w | merge (range a) (y, w) ∈ X} →
    ∃ D : Finset ℕ, addAt a D y ∈ X ∧ addAt a C (addAt a D y) ∈ X ∧ ∀ᶠ n in atTop,
      coinMeasure.real {w | change c e a C n (merge (range a) (y, w)) ≠
        change c e a C n (addAt a D y)} ≤ 1 / 20

section Measurable

variable {c c' : ZFSet.{u}} {e e' a : ℕ → ZFSet.{u}} {X : Set (ZFSet.{u} → Bool)}

private theorem measurable_decide {Y : Type*} [MeasurableSpace Y] {p : Y → Prop}
    [DecidablePred p] (h : MeasurableSet {y | p y}) : Measurable fun y ↦ decide (p y) :=
  measurable_to_bool (by convert h using 1; ext y; simp)

private theorem measurable_valueAt (hc : IsLevelCode c) (e : ℕ → ZFSet.{u}) (n : ℕ) :
    MeasurableSet {y | n ∈ valueAt c e y} := by
  classical
  obtain ⟨d, hd, -⟩ := mem_value_iff hc n
  simp only [valueAt, hd]
  let S : Set (Fin d → Bool) := {w | ZFSet.pair (zfNat n) (rndOfFinBool w) ∈ c}
  have h : Measurable fun (x : ZFSet.{u} → Bool) (i : Fin d) ↦ x (e i) :=
    measurable_pi_iff.mpr fun i ↦ measurable_pi_apply (e i)
  exact h (S.toFinite.measurableSet)

private theorem measurable_addAt (hc : IsLevelCode c') :
    Measurable fun p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) ↦
      addAt a (valueAt c' e' p.1) p.2 := by
  classical
  refine measurable_pi_iff.mpr fun i ↦ ?_
  have hxor : Measurable fun b : Bool × Bool ↦ b.1 ^^ b.2 := .of_discrete
  have h1 : MeasurableSet {p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) |
      ∃ m ∈ valueAt c' e' p.1, a m = i} := by
    have : {p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) | ∃ m ∈ valueAt c' e' p.1, a m = i} =
        ⋃ m, ⋃ _ : a m = i, Prod.fst ⁻¹' {y | m ∈ valueAt c' e' y} := by
      ext p
      simp [and_comm]
    rw [this]
    exact .iUnion fun m ↦ .iUnion fun _ ↦ measurable_fst (measurable_valueAt hc e' m)
  exact hxor.comp (((measurable_pi_apply i).comp measurable_snd).prodMk
    (measurable_decide h1))

private theorem measurable_change (hc : IsLevelCode c) (hc' : IsLevelCode c') (n : ℕ) :
    Measurable fun p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) ↦
      change c e a (valueAt c' e' p.1) n p.2 := by
  classical
  have hxor : Measurable fun b : Bool × Bool ↦ b.1 ^^ b.2 := .of_discrete
  have hV := measurable_valueAt hc e n
  exact hxor.comp ((measurable_decide (measurable_snd hV)).prodMk
    (measurable_decide (measurable_addAt hc' hV)))

private theorem measurable_section {Y : Type*} [MeasurableSpace Y]
    {E : Set (Y × (ZFSet.{u} → Bool))} (hE : MeasurableSet E) :
    Measurable fun y ↦ coinMeasure.real {w | (y, w) ∈ E} :=
  (measurable_measure_prodMk_left hE).ennreal_toReal

private theorem measurableSet_typical (hc : IsLevelCode c) (hc' : IsLevelCode c')
    (hX : MeasurableSet X) : MeasurableSet {y | Typical c e a X (valueAt c' e' y) y} := by
  have hm := (measurePreserving_merge (range a)).measurable
  have hD (D : Finset ℕ) := (measurePreserving_addAt a (D : Set ℕ)).measurable
  have h1 : MeasurableSet {y | 99 / 100 <
      coinMeasure.real {w | merge (range a) (y, w) ∈ X}} :=
    measurableSet_lt measurable_const (measurable_section (hm hX))
  have h2 (D : Finset ℕ) : MeasurableSet
      {y | addAt a (valueAt c' e' y) (addAt a D y) ∈ X} :=
    ((measurable_addAt hc').comp (measurable_id.prodMk (hD D))) hX
  have h3 (D : Finset ℕ) (n : ℕ) : MeasurableSet {y | coinMeasure.real
      {w | change c e a (valueAt c' e' y) n (merge (range a) (y, w)) ≠
        change c e a (valueAt c' e' y) n (addAt a D y)} ≤ 1 / 20} := by
    have h4 := (measurable_change (e := e) (a := a) (e' := e') hc hc' n).comp
      (measurable_fst.prodMk hm)
    have h5 := (measurable_change (e := e) (a := a) (e' := e') hc hc' n).comp
      (measurable_fst.prodMk ((hD D).comp
        (measurable_fst : Measurable fun p : (ZFSet.{u} → Bool) × (ZFSet.{u} → Bool) ↦ p.1)))
    exact measurableSet_le (measurable_section (measurableSet_eq_fun h4 h5).compl)
      measurable_const
  have h4 : {y | Typical c e a X (valueAt c' e' y) y} =
      {y | 99 / 100 < coinMeasure.real {w | merge (range a) (y, w) ∈ X}}ᶜ ∪
        ⋃ D : Finset ℕ, (addAt a D ⁻¹' X) ∩
          ({y | addAt a (valueAt c' e' y) (addAt a D y) ∈ X} ∩ ⋃ k, ⋂ n, ⋂ _ : k ≤ n,
            {y | coinMeasure.real
              {w | change c e a (valueAt c' e' y) n (merge (range a) (y, w)) ≠
                change c e a (valueAt c' e' y) n (addAt a D y)} ≤ 1 / 20}) := by
    ext y
    simp only [Typical, mem_ofPred_eq, imp_iff_not_or, eventually_atTop, mem_union, mem_compl_iff,
      mem_iUnion, mem_inter_iff, mem_iInter, mem_preimage]
  rw [h4]
  exact h1.compl.union (.iUnion fun D ↦ (hD D hX).inter ((h2 D).inter
    (.iUnion fun k ↦ .iInter fun n ↦ .iInter fun _ ↦ h3 D n)))

end Measurable

variable {M : CTM.{u}} {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hω : ZFSet.omega.{u} ⊆ κ)

/-- On the generic members of `X` the change of the set coded by `c` under the addition of `C` to
the block `a` is `Ψ y C` modulo a finite set, and this set does not change with the block. -/
structure Additive (c : ZFSet.{u}) (e a : ℕ → ZFSet.{u}) (X : Set (ZFSet.{u} → Bool))
    (Ψ : (ZFSet.{u} → Bool) → Set ℕ → Set ℕ) : Prop where
  /-- The change of the set is almost equal to `Ψ y C`. -/
  step : ∀ (y) (h : Gen hκ hω y) (C), Real (model M hκ hω h).carrier C →
    ∀ h' : Gen hκ hω (addAt a C y), (model M hκ hω h').carrier = (model M hκ hω h).carrier →
      y ∈ X → addAt a C y ∈ X →
        ∀ᶠ n in atTop, change c e a C n y = true ↔ n ∈ Ψ y C
  /-- The set `Ψ y C` does not depend on the block. -/
  congr : ∀ (y) (h : Gen hκ hω y) (E) (h' : Gen hκ hω (addAt a E y)),
    (model M hκ hω h').carrier = (model M hκ hω h).carrier → y ∈ X → addAt a E y ∈ X →
      ∀ C, Real (model M hκ hω h).carrier C → ∀ᶠ n in atTop, n ∈ Ψ y C ↔ n ∈ Ψ (addAt a E y) C

variable {hκ hω} {c c' : ZFSet.{u}} {a b e e' t : ℕ → ZFSet.{u}} {X : Set (ZFSet.{u} → Bool)}
  {Ψ : (ZFSet.{u} → Bool) → Set ℕ → Set ℕ}

private theorem addAt_merge (ha : a.Injective) (z : ZFSet.{u} → Bool) (E : Set ℕ)
    (w : ZFSet.{u} → Bool) :
    addAt a E (merge (range a) (z, w)) = merge (range a) (z, addAt a E w) := by
  funext i
  by_cases hi : i ∈ range a
  · obtain ⟨m, rfl⟩ := hi
    rw [addAt_apply ha, merge_of_mem (mem_range_self m), merge_of_mem (mem_range_self m)]
    exact (addAt_apply ha m).symm
  · rw [addAt_of_notMem hi, merge_of_notMem hi, merge_of_notMem hi]

private theorem le_measure_inter (ha : a.Injective) (hX : MeasurableSet X) (C : Set ℕ)
    {z : ZFSet.{u} → Bool} (hz : 99 / 100 < coinMeasure.real {w | merge (range a) (z, w) ∈ X}) :
    49 / 50 ≤ coinMeasure.real {w | merge (range a) (z, w) ∈ X ∩ addAt a C ⁻¹' X} := by
  let A := {w | merge (range a) (z, w) ∈ X}
  have hA : MeasurableSet A :=
    ((measurePreserving_merge (range a)).measurable.comp measurable_prodMk_left) hX
  have h1 : {w | merge (range a) (z, w) ∈ X ∩ addAt a C ⁻¹' X} = A ∩ addAt a C ⁻¹' A := by
    ext w
    simp only [A, mem_ofPred_eq, mem_inter_iff, mem_preimage, addAt_merge ha]
  have h2 : coinMeasure.real (addAt a C ⁻¹' A) = coinMeasure.real A :=
    (measurePreserving_addAt a C).measureReal_preimage hA.nullMeasurableSet
  have h3 := measureReal_union_add_inter (μ := coinMeasure) (s := A)
    ((measurePreserving_addAt a C).measurable hA)
  have h4 : coinMeasure.real (A ∪ addAt a C ⁻¹' A) ≤ 1 := measureReal_le_one
  rw [h1]
  rw [h2] at h3
  have : 99 / 100 < coinMeasure.real A := hz
  linarith

/-- The change of the set does not depend on the tosses in the block. -/
private theorem Additive.change_tosses (h : Additive hκ hω c e a X Ψ)
    (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b) (he' : Coord M.carrier κ e')
    (hab : ∀ i j, a i ≠ b j) (hea : ∀ i, e' i ∉ range a) (hcM' : c' ∈ M.carrier)
    (hc' : IsLevelCode c') {y : ZFSet.{u} → Bool} (hw : Gen hκ hω y) {C : Set ℕ}
    (hC : C = valueAt c' e' y) (h1 : y ∈ X) (h2 : addAt a C y ∈ X)
    (h3 : addAt a {m | y (b m) = true} y ∈ X)
    (h4 : addAt a C (addAt a {m | y (b m) = true} y) ∈ X) : ∀ᶠ n in atTop,
      change c e a C n (addAt a {m | y (b m) = true} y) = change c e a C n y := by
  have hCr : C = valueAt c' e' (addAt a {m | y (b m) = true} y) := by
    rw [hC]
    unfold valueAt
    simp only [addAt_of_notMem (hea _)]
  have hCN : Real (model M hκ hω hw).carrier C := by
    rw [hC]
    exact real_value (subset_model hκ hω hw) hcM' hc' (real_tosses hκ hω hw he')
  have g1 := exists_addAt_value hκ hω ha hb hab he' hea hcM' hc' hw
  obtain ⟨g2, m2⟩ := exists_addAt_tosses hκ hω ha hb hab hw
  have g3 := exists_addAt_value hκ hω ha hb hab he' hea hcM' hc' g2
  change ∃ h, (model M hκ hω (x := addAt a (valueAt c' e' y) y) h).carrier = _ at g1
  change ∃ h, (model M hκ hω (x := addAt a (valueAt c' e' (addAt a {m | y (b m) = true} y))
    (addAt a {m | y (b m) = true} y)) h).carrier = _ at g3
  rw [← hC] at g1
  rw [← hCr] at g3
  obtain ⟨g1, m1⟩ := g1
  obtain ⟨g3, m3⟩ := g3
  have e1 := h.step y hw C hCN g1 m1 h1 h2
  have e2 := h.step _ g2 C (m2 ▸ hCN) g3 m3 h3 h4
  filter_upwards [e1, e2, h.congr y hw _ g2 m2 h1 h3 C hCN] with n h1 h2 h3
  exact Bool.eq_iff_iff.mpr (h2.trans (h3.symm.trans h1.symm))

/-- **The change has a typical value.** -/
theorem Additive.ae_typical (h : Additive hκ hω c e a X Ψ) (hX : MeasurableSet X)
    (ha : Coord M.carrier κ a) (hb : Coord M.carrier κ b) (he' : Coord M.carrier κ e')
    (hab : ∀ i j, a i ≠ b j) (heb : ∀ i, e i ∉ range b) (htb : ∀ i, t i ∉ range b)
    (hXt : ∀ x y : ZFSet.{u} → Bool, (∀ i, x (t i) = y (t i)) → (x ∈ X ↔ y ∈ X))
    (hea : ∀ i, e' i ∉ range a) (heb' : ∀ i, e' i ∉ range b)
    (hc : IsLevelCode c) (hcM' : c' ∈ M.carrier) (hc' : IsLevelCode c') :
    ∀ᵐ y ∂coinMeasure, Typical c e a X (valueAt c' e' y) y := by
  have hT := measurableSet_typical (e := e) (a := a) (e' := e') hc hc' hX
  have hmA := measurePreserving_merge (range a)
  have hmAB := measurePreserving_merge (range a ∪ range b)
  rw [← hmA.map_eq, ae_map_iff hmA.measurable.aemeasurable hT]
  refine (Measure.ae_prod_iff_ae_ae (p := fun p ↦ Typical c e a X
    (valueAt c' e' (merge (range a) p)) (merge (range a) p)) (hmA.measurable hT)).mpr ?_
  have hgen : ∀ᵐ y ∂coinMeasure, Gen hκ hω y := ae_isGeneric M hκ hω
  have hg := Measure.ae_ae_of_ae_prod (hmAB.quasiMeasurePreserving.ae hgen)
  filter_upwards [hg] with z hz
  have hmm (w w' : ZFSet.{u} → Bool) :
      merge (range a) (merge (range a) (z, w), w') = merge (range a) (z, w') := by
    funext i
    by_cases hi : i ∈ range a <;> simp only [merge_of_mem, merge_of_notMem, hi, not_false_eq_true]
  have hma := addAt_merge ha.injective z
  have hv (w : ZFSet.{u} → Bool) :
      valueAt c' e' (merge (range a) (z, w)) = valueAt c' e' z := by
    unfold valueAt
    simp only [merge_of_notMem (hea _)]
  by_cases hz0 : 99 / 100 < coinMeasure.real {w | merge (range a) (z, w) ∈ X}
  swap
  · refine .of_forall fun w hw ↦ (hz0 ?_).elim
    simpa only [hmm] using hw
  -- the members of `X` to which the set can be added
  set C := valueAt c' e' z with hC
  let X' : Set (ZFSet.{u} → Bool) := X ∩ addAt a C ⁻¹' X
  have hX' : MeasurableSet X' := hX.inter ((measurePreserving_addAt a C).measurable hX)
  have hsec : Measurable fun w : ZFSet.{u} → Bool ↦ merge (range a) (z, w) :=
    hmA.measurable.comp measurable_prodMk_left
  have hzX : 49 / 50 ≤ coinMeasure.real {w | merge (range a) (z, w) ∈ X'} :=
    le_measure_inter ha.injective hX C hz0
  have hbig (x y : ZFSet.{u} → Bool) (hxy : ∀ i ∉ range b, x i = y i) (E : Set ℕ) :
      ∀ i ∉ range b, addAt a E x i = addAt a E y i := fun i hi ↦ by
    unfold addAt
    rw [hxy i hi]
  have hXi (x y : ZFSet.{u} → Bool) (hxy : ∀ i ∉ range b, x i = y i) : (x ∈ X) = (y ∈ X) :=
    propext (hXt x y fun i ↦ hxy _ (htb i))
  have hVi (x y : ZFSet.{u} → Bool) (hxy : ∀ i ∉ range b, x i = y i) :
      valueAt c e x = valueAt c e y := by
    unfold valueAt
    simp only [hxy _ (heb _)]
  have key := ae_eventually_le (z := z) (X := X') (k := change c e a C) ha.injective hb.injective
    hab hX' (fun x y hxy ↦ by
      change (x ∈ X ∧ addAt a C x ∈ X) = (y ∈ X ∧ addAt a C y ∈ X)
      rw [hXi x y hxy, hXi _ _ (hbig x y hxy C)])
    (fun n ↦ by
      classical
      have hV := measurable_valueAt hc e n
      have hxor : Measurable fun b : Bool × Bool ↦ b.1 ^^ b.2 := .of_discrete
      exact hxor.comp ((measurable_decide hV).prodMk
        (measurable_decide ((measurePreserving_addAt a C).measurable hV))))
    (fun n x y hxy ↦ by
      unfold change
      rw [hVi x y hxy, hVi _ _ (hbig x y hxy C)]) hzX (by
    filter_upwards [hz] with w hw hy1 hy2
    have hwb : {m | w (b m) = true} =
        {m | merge (range a ∪ range b) (z, w) (b m) = true} := by
      ext m
      have hm : b m ∈ range a ∪ range b := .inr (mem_range_self m)
      simp only [mem_ofPred_eq, merge_of_mem hm]
    have hCy : C = valueAt c' e' (merge (range a ∪ range b) (z, w)) := by
      have hm (i : ℕ) : e' i ∉ range a ∪ range b := fun h ↦ h.elim (hea i) (heb' i)
      rw [hC]
      unfold valueAt
      simp only [merge_of_notMem (hm _)]
    rw [hwb] at hy2 ⊢
    exact h.change_tosses ha hb he' hab hea hcM' hc' hw hCy hy1.1 hy1.2 hy2.1 hy2.2)
  have hY := ae_exists_finset (a := a) (Y := {w | merge (range a) (z, w) ∈ X'}) ha.injective
    (hsec hX') (fun x y hxy ↦ by
      have : merge (range a) (z, x) = merge (range a) (z, y) := by
        funext i
        by_cases hi : i ∈ range a
        · rw [merge_of_mem hi, merge_of_mem hi]
          exact hxy i (not_not.mpr hi)
        · rw [merge_of_notMem hi, merge_of_notMem hi]
      simp only [mem_ofPred_eq, this]) fun h0 ↦ by
      rw [measureReal_def, h0] at hzX
      norm_num at hzX
  have key' : ∀ᵐ w ∂coinMeasure, ∀ D : Finset ℕ, merge (range a) (z, addAt a D w) ∈ X' →
      ∀ᶠ n in atTop, coinMeasure.real {w' | change c e a C n (merge (range a) (z, w')) ≠
        change c e a C n (merge (range a) (z, addAt a D w))} ≤ 1 / 20 :=
    ae_all_iff.mpr fun D ↦ (measurePreserving_addAt a (D : Set ℕ)).quasiMeasurePreserving.ae key
  filter_upwards [hY, key'] with w ⟨D, hD⟩ hw _
  have hD' : merge (range a) (z, addAt a D w) ∈ X' := hD
  refine ⟨D, ?_, ?_, ?_⟩
  · rw [hma]
    exact hD'.1
  · rw [hv, hma]
    exact hD'.2
  · simpa only [hv, hmm, hma] using hw D hD'

end TopologyByExample.RandomAutomorphisms
