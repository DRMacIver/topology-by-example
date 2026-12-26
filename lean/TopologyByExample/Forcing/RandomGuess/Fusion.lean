/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitGeneric
public import TopologyByExample.Forcing.PPoint.LimitSetup
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.Mix
import TopologyByExample.Forcing.LaverHitting.LimitFusion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitCompare
import TopologyByExample.Forcing.PPoint.LimitFollow
import TopologyByExample.Forcing.PPoint.LimitMixture
import TopologyByExample.Forcing.PPoint.LimitPairs

/-!
# A labelled fusion for limit stages

Many preservation theorems for countable support iterations construct a condition at a limit stage
from a sequence of master conditions at earlier stages. Dense sets of conditions carry labels: a
condition of the full iteration together with further data. In each step the labels are refined
according to a task, and then extended to the next stage.

We carry out this construction for arbitrary definable notions of labels. The hypotheses are that
labels can be refined, that master conditions exist for them, and that the property of the master
conditions can be mixed over antichains.

The argument adapts the proof for the hitting sets of the Laver model written by Codex (OpenAI's
AI model) under the direction of David R. MacIver, and its version for labels with tables in
`PartitionTight`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup

variable {M : CTM.{u}} {κ β k l p q q' q₀ r s t v a x x' x₀ x₁ y y₀ w A F F' H H' L g n θ N :
  ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ}

/-- The hypotheses for the fusion. The sequence `w` gives the stages, `L` is the set of labels,
`Good` the property of the master conditions, `Sup i x t` says that `t` supports the label `x` at
the start of step `i`, `Pre i x t` that it supports the label refined in step `i`, and `Ref i x' x`
says that `x'` refines `x` and fulfils the task of step `i`. -/
structure Rules (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) (θ N w L : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop)
    (Sup Pre Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  model : Model M.carrier θ N
  mem : w ∈ M.carrier
  func : ZFSet.IsFunc ZFSet.omega (N ∩ β) w
  inc : ∀ i : ℕ, stage w i ∈ stage w (i + 1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i : ℕ, γ ∈ stage w i
  labels : L ∈ M.carrier
  labels_sub : L ⊆ N
  label : ∀ x ∈ L, ∃ s ∈ (P S hβ).P, s ∈ N ∧ ∃ y ∈ M.carrier, x = ZFSet.pair s y
  goodDef : Definable2 M.carrier Good
  supDef : Definable3 M.carrier Sup
  preDef : Definable3 M.carrier Pre
  refDef : Definable3 M.carrier Ref
  preMono : ∀ {i x t t'}, Pre i x t → (P S hβ).Le t' t → Pre i x t'
  supMono : ∀ {i x t t'}, Sup i x t → (P S hβ).Le t' t → Sup i x t'
  mixed : ∀ (i : ℕ) (hi : stage w i ∈ insert κ κ) (q : ZFSet.{u}), q ∈ (P S hi).P →
    (∀ v, (P S hi).Le v q → ∃ v' e, (P S hi).Le v' v ∧ (P S hi).Le v' e ∧ Good (zfNat i) e) →
    Good (zfNat i) q
  refine_ : ∀ (i : ℕ) (hi : stage w i ∈ insert κ κ) (q s y a : ZFSet.{u}),
    IsNGenericIn M.carrier (P S hi) N q → Good (zfNat i) q → ZFSet.pair s y ∈ L →
    (P S hi).Le a q → (P S hi).Le a (restrict s (stage w i)) →
    Sup (zfNat i) (ZFSet.pair s y) a → ∃ a' s' y', (P S hi).Le a' a ∧ ZFSet.pair s' y' ∈ L ∧
      (P S hβ).Le s' s ∧ (P S hi).Le a' (restrict s' (stage w i)) ∧
      Pre (zfNat i) (ZFSet.pair s' y') a' ∧
      Ref (zfNat i) (ZFSet.pair s' y') (ZFSet.pair s y)
  extend : ∀ (i : ℕ) (hi : stage w i ∈ insert κ κ) (hi' : stage w (i + 1) ∈ insert κ κ)
    (q s y a : ZFSet.{u}), IsNGenericIn M.carrier (P S hi) N q → Good (zfNat i) q →
    ZFSet.pair s y ∈ L → Pre (zfNat i) (ZFSet.pair s y) a →
    ∃ e, Master (P S hi') N (stage w i) q (restrict s (stage w (i + 1))) e ∧
      Good (zfNat (i + 1)) e ∧ ∀ v ∈ (P S hi').P, (P S hi').Le v e →
        (P S hi).Le (restrict v (stage w i)) (restrict s (stage w i)) →
        Pre (zfNat i) (ZFSet.pair s y) (restrict v (stage w i)) →
        Sup (zfNat (i + 1)) (ZFSet.pair s y) v

/-- The set of possible relations between conditions and labels. -/
abbrev LabelPool (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) (L : ZFSet.{u}) :=
  powersetIn M.carrier (ZFSet.prod (P S hβ).P L)

/-- Densely many conditions below `q` carry a label, the labels in `H` extend the conditions
assigned by `F`, compatible conditions have the same label, and each condition supports its
label. -/
structure Carries (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (L : ZFSet.{u})
    (Sup : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (i l q F H : ZFSet.{u}) : Prop where
  dense : PrefixDense (P S hβ) l q fun t ↦ ∃ x ∈ L, ZFSet.pair t x ∈ H
  label : ∀ t ∈ (P S hβ).P, ∀ s ∈ (P S hβ).P, ∀ y ∈ M.carrier,
    ZFSet.pair t (ZFSet.pair s y) ∈ H → ZFSet.pair t s ∈ F ∧ Sup i (ZFSet.pair s y) t
  agree : ∀ t ∈ (P S hβ).P, ∀ x ∈ L, ZFSet.pair t x ∈ H → ∀ t' ∈ (P S hβ).P, ∀ x' ∈ L,
    ZFSet.pair t' x' ∈ H → (∃ u ∈ (P S hβ).P, (P S hβ).Le u t ∧ (P S hβ).Le u t') → x = x'

/-- The labels in `H'` refine labels in `H`. -/
def Links (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (L : ZFSet.{u})
    (Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (i H H' : ZFSet.{u}) : Prop :=
  ∀ a ∈ (P S hβ).P, ∀ x' ∈ L, ZFSet.pair a x' ∈ H' → ∃ b ∈ (P S hβ).P, ∃ x ∈ L,
    (P S hβ).Le a b ∧ ZFSet.pair b x ∈ H ∧ Ref i x' x

/-- One transition of the fusion. -/
def Step (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (N w L : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop)
    (Sup Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (n q z q' z' : ZFSet.{u}) : Prop :=
  ∃ F ∈ Pool S hβ, ∃ F' ∈ Pool S hβ, ∃ H ∈ LabelPool S hβ L, ∃ H' ∈ LabelPool S hβ L,
    z = ZFSet.pair F H ∧ z' = ZFSet.pair F' H' ∧ Advance S hβ ∅ ∅ N ∅ w n q F q' F' ∧
    Good (insert n n) q' ∧
    (∃ l ∈ β, ZFSet.pair (insert n n) l ∈ w ∧ Carries S hβ L Sup (insert n n) l q' F' H') ∧
    Links S hβ L Ref n H H'

/-- The relation is definable over the model. -/
theorem definable_step {Good : ZFSet.{u} → ZFSet.{u} → Prop}
    {Sup Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hN : N ∈ M.carrier)
    (hw : w ∈ M.carrier) (hL : L ∈ M.carrier) (h₁ : Definable2 M.carrier Good)
    (h₂ : Definable3 M.carrier Sup) (h₃ : Definable3 M.carrier Ref) :
    DefinablePred M.carrier
      (fun ρ ↦ Step S hβ N w L Good Sup Ref (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have h0 := empty_mem M.carrier
  have h4 : Pool S hβ ∈ M.carrier := pool_mem S hβ
  have h5 : LabelPool S hβ L ∈ M.carrier := powersetIn_mem (prod_mem hP hL)
  have h6 := (def_advance S hβ h0 h0 hN h0 hw).reindex
    (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 7 | 4 => 2 | m => m)
  have hβM := csIter_mem_M S hβ
  have h7 : Definable3 M.carrier (fun n q z ↦ ∃ l ∈ β, ZFSet.pair (insert n n) l ∈ w ∧
      ∃ F ∈ M.carrier, ∃ H ∈ M.carrier, z = ZFSet.pair F H ∧
        Carries S hβ L Sup (insert n n) l q F H) := by
    have : Definable3 M.carrier (fun n q z ↦ ∃ l ∈ β, ZFSet.pair (insert n n) l ∈ w ∧
      ∃ F ∈ M.carrier, ∃ H ∈ M.carrier, z = ZFSet.pair F H ∧
        PrefixDense (P S hβ) l q (fun t ↦ ∃ x ∈ L, ZFSet.pair t x ∈ H) ∧
      (∀ t ∈ (P S hβ).P, ∀ s ∈ (P S hβ).P, ∀ y ∈ M.carrier, ZFSet.pair t (ZFSet.pair s y) ∈ H →
        ZFSet.pair t s ∈ F ∧ Sup (insert n n) (ZFSet.pair s y) t) ∧
      (∀ t ∈ (P S hβ).P, ∀ x ∈ L, ZFSet.pair t x ∈ H → ∀ t' ∈ (P S hβ).P, ∀ x' ∈ L,
        ZFSet.pair t' x' ∈ H → (∃ u ∈ (P S hβ).P, (P S hβ).Le u t ∧ (P S hβ).Le u t') →
          x = x')) := by
      unfold PrefixDense
      zfdef [hle, h₂]
    refine this.of_iff fun ρ _ ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun F ↦ and_congr_right fun _ ↦ exists_congr fun H ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.dense, h.label, h.agree⟩⟩
  have h8 : Definable3 M.carrier (Links S hβ L Ref) := by
    unfold Links
    zfdef [h₃, hle]
  have h9 : DefinablePred M.carrier (fun ρ ↦
      ∃ F ∈ Pool S hβ, ∃ F' ∈ Pool S hβ, ∃ H ∈ LabelPool S hβ L, ∃ H' ∈ LabelPool S hβ L,
      ρ 2 = ZFSet.pair F H ∧ ρ 4 = ZFSet.pair F' H' ∧
      Advance S hβ ∅ ∅ N ∅ w (ρ 0) (ρ 1) F (ρ 3) F' ∧ Good (insert (ρ 0) (ρ 0)) (ρ 3) ∧
      (∃ l ∈ β, ZFSet.pair (insert (ρ 0) (ρ 0)) l ∈ w ∧ ∃ F₁ ∈ M.carrier, ∃ H₁ ∈ M.carrier,
        ZFSet.pair F' H' = ZFSet.pair F₁ H₁ ∧
          Carries S hβ L Sup (insert (ρ 0) (ρ 0)) l (ρ 3) F₁ H₁) ∧
      Links S hβ L Ref (ρ 0) H H') := by
    refine .bex' (.const h4) (.bex' (.const h4) (.bex' (.const h5) (.bex' (.const h5)
      (.and (by zfdef) (.and (by zfdef) (.and (h6.of_iff fun _ _ ↦ Iff.rfl)
        (.and ?_ (.and ?_ ?_))))))))
    · zfdef [h₁]
    · zfdef [h7]
    · zfdef [h8]
  refine h9.of_iff fun ρ _ ↦ exists_congr fun F ↦ and_congr_right fun _ ↦ exists_congr fun F' ↦
    and_congr_right fun hF' ↦ exists_congr fun H ↦ and_congr_right fun _ ↦ exists_congr fun H' ↦
      and_congr_right fun hH' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦
          exists_congr fun l ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨F₁, -, H₁, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨F', M.model.trans h4 hF', H', M.model.trans h5 hH', rfl, h⟩

namespace Rules

variable {Good : ZFSet.{u} → ZFSet.{u} → Prop}
  {Sup Pre Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  (E : Rules S hβ θ N w L Good Sup Pre Ref)

include E

theorem info (i : ℕ) : stage w i ∈ N ∧ stage w i ∈ β :=
  ZFSet.mem_inter.mp (apply_mem_codomain E.func (zfNat_mem_omega i))

theorem index (i : ℕ) : stage w i ∈ insert κ κ :=
  ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ (E.info i).2)

theorem sub (i : ℕ) : stage w i ⊆ β :=
  (csIter_isOrdinal S hβ).isTransitive _ (E.info i).2

theorem grow (i : ℕ) : stage w i ⊆ stage w (i + 1) :=
  ((csIter_isOrdinal S hβ).mem (E.info (i + 1)).2).isTransitive _ (E.inc i)

theorem entry (i : ℕ) : ZFSet.pair (zfNat i) (stage w i) ∈ w :=
  pair_apply_mem (isFunction_of_isFunc E.func) ((dom_eq_of_isFunc E.func).symm ▸ zfNat_mem_omega i)

/-- Choose master conditions for the labels on an antichain. -/
private theorem master_map (i : ℕ) (hq : IsNGenericIn M.carrier (P S (E.index i)) N q)
    (hG : Good (zfNat i) q) (hA : A ∈ M.carrier) (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A L g)
    (hpre : ∀ a ∈ A, Pre (zfNat i) (apply g a) a) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc A (P S (E.index (i + 1))).P h ∧ IsCountableIn M.carrier (ran h) ∧
      ∀ a ∈ A, ∃ s ∈ (P S hβ).P, ∃ y ∈ M.carrier, apply g a = ZFSet.pair s y ∧
        Master (P S (E.index (i + 1))) N (stage w i) q (restrict s (stage w (i + 1))) (apply h a) ∧
        Good (zfNat (i + 1)) (apply h a) ∧ ∀ v ∈ (P S (E.index (i + 1))).P,
          (P S (E.index (i + 1))).Le v (apply h a) →
          (P S (E.index i)).Le (restrict v (stage w i)) (restrict s (stage w i)) →
          Pre (zfNat i) (apply g a) (restrict v (stage w i)) →
          Sup (zfNat (i + 1)) (apply g a) v := by
  let k := stage w i
  let l := stage w (i + 1)
  let Pl := P S (E.index (i + 1))
  let Pk := P S (E.index i)
  let R (x e : ZFSet.{u}) := ∃ s ∈ (P S hβ).P, ∃ y ∈ M.carrier, x = ZFSet.pair s y ∧
        Master Pl N k q (restrict s l) e ∧ Good (zfNat (i + 1)) e ∧
        ∀ v ∈ Pl.P, Pl.Le v e → Pk.Le (restrict v k) (restrict s k) →
          Pre (zfNat i) x (restrict v k) → Sup (zfNat (i + 1)) x v
  have hkM : k ∈ M.carrier := csIter_mem_M S (E.index i)
  have hlM : l ∈ M.carrier := csIter_mem_M S (E.index (i + 1))
  have hN := E.model.elem.1
  have hd : Definable2 M.carrier R := by
    have hP := (P S hβ).P_mem
    have hPl := Pl.P_mem
    have hLl := definable_le Pl
    have hLk := definable_le Pk
    have hm := def_master Pl hN hkM (M.model.trans Pk.P_mem hq.1) hlM
    have h1 := E.goodDef
    have h2 := E.preDef
    have h3 := E.supDef
    have h4 : zfNat.{u} i ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega i)
    have h5 : zfNat.{u} (i + 1) ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega _)
    unfold R
    zfdef [hLl, hLk, hm, h1, h2, h3]
  have hfn := isFunction_of_isFunc hgf
  have hs : ran g ⊆ L := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hgf.1 ha)).2
  have hc := isCountableIn_of_subset (ran_mem hg) hN (hs.trans E.labels_sub) E.model.elem.2.1
  obtain ⟨f, hf, hff, hmaster⟩ := exists_selector_of_definable (ran_mem hg) Pl.P_mem hd
    fun x hx ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hx
      obtain ⟨s, hsP, -, y, hy, rfl⟩ := E.label x (hs hx)
      have h := hpre a (ZFSet.pair_mem_prod.mp (hgf.1 ha)).1
      rw [apply_eq_of_mem hfn ha] at h
      obtain ⟨e, he, h1⟩ := E.extend i (E.index i) (E.index (i + 1)) q s y a hq hG (hs hx) h
      exact ⟨e, he.2.1.1, s, hsP, y, hy, rfl, he, h1⟩
  have hfr : ZFSet.IsFunc A (ran g) g := (dom_eq_of_isFunc hgf) ▸ hfn.isFunc_dom_ran
  let h := compFunc A (ran g) Pl.P g f
  have hh : h ∈ M.carrier := compFunc_mem hA (ran_mem hg) Pl.P_mem hg hf
  have hhf : ZFSet.IsFunc A Pl.P h := isFunc_compFunc hfr hff
  have hwr := countable_ran_of_isFunction hf (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hc)
  have hgr : ran h ⊆ ran f := by
    intro e he
    obtain ⟨a, ha⟩ := mem_ran.mp he
    obtain ⟨-, -, s, -, -, hw⟩ := pair_mem_compFunc.mp ha
    exact mem_ran.mpr ⟨s, hw⟩
  refine ⟨h, hh, hhf, isCountableIn_of_subset (ran_mem hh) (ran_mem hf) hgr hwr, fun a ha ↦ ?_⟩
  have hav := apply_mem_codomain hfr ha
  have he : apply h a = apply f (apply g a) :=
    apply_eq_of_mem (isFunction_of_isFunc hhf) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hff hav, _, hav,
        pair_apply_mem hfn ((dom_eq_of_isFunc hgf).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hav)⟩)
  rw [he]
  exact hmaster _ hav

/-- Advance to the next stage using an antichain of conditions carrying labels. -/
private theorem mix_labels (i : ℕ) (hq : IsNGenericIn M.carrier (P S (E.index i)) N q)
    (hG : Good (zfNat i) q) (hA : A ∈ M.carrier) (ha : (P S (E.index i)).IsAntichain A)
    (hd : IsPredenseBelow (P S (E.index i)) A q) (hlow : ∀ a ∈ A, (P S (E.index i)).Le a q)
    (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A L g)
    (hres : ∀ a ∈ A, ∀ s y, apply g a = ZFSet.pair s y →
      (P S (E.index i)).Le a (restrict s (stage w i)) ∧ Pre (zfNat i) (ZFSet.pair s y) a) :
    ∃ q', IsNGenericIn M.carrier (P S (E.index (i + 1))) N q' ∧ Good (zfNat (i + 1)) q' ∧
      restrict q' (stage w i) = q ∧ ∀ a ∈ A, ∀ s y, apply g a = ZFSet.pair s y → ∀ v,
        (P S (E.index (i + 1))).Le v q' → (P S (E.index (i + 1))).Le v a →
        (P S (E.index (i + 1))).Le v (restrict s (stage w (i + 1))) ∧
          Sup (zfNat (i + 1)) (ZFSet.pair s y) v := by
  have hk := E.index i
  have hl := E.index (i + 1)
  have hkl := E.grow i
  have hkb := E.sub i
  obtain ⟨h, hh, hhf, hc, hmaster⟩ := E.master_map i hq hG hA hg hgf fun a haA ↦ by
    obtain ⟨s, -, -, y, -, hx⟩ := E.label _ (apply_mem_codomain hgf haA)
    rw [hx]
    exact (hres a haA s y hx).2
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hh hhf hc fun _ h ↦ by
      obtain ⟨_, -, _, -, -, h, -⟩ := hmaster _ h
      exact h.1
  have hcase (v) (hv : (P S hl).Le v q') :
      ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hl).Le w (apply h a) := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha', hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hwv, a, ha', hbranch w (hwv.trans hv) a ha' hwa⟩
  refine ⟨q', ⟨hq', ?_⟩, E.mixed (i + 1) hl q' hq' fun v hv ↦ ?_, he, ?_⟩
  · intro D hdn hds hdd v hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨_, -, _, -, -, h, -⟩ := hmaster a ha'
    obtain ⟨d, hd', u, hu, huw, hud⟩ := h.2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd', u, hu, huw.trans hwv, hud⟩
  · obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨_, -, _, -, -, -, h, -⟩ := hmaster a ha'
    exact ⟨w, _, hwv, hwe, h⟩
  intro a ha' s y hlab v hv hva
  obtain ⟨hr1, hr2⟩ := hres a ha' s y hlab
  obtain ⟨s', hs', y', -, hlab', h1, -, h2⟩ := hmaster a ha'
  rw [hlab] at hlab' h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlab'
  have hvk := proj_le hk hva (ha.1 ha')
  have hve := hbranch v hv a ha' hvk
  constructor
  · apply h1.2.2 v hv.mem_left hve
    rw [restrict_restrict_of_subset hkl]
    exact hva.trans (lift_le hl hkl hr1)
  · exact h2 v hv.mem_left hve (hvk.trans hr1) (E.preMono hr2 (lift_le hβ hkb hvk))

/-- Record the labels at the next stage on all conditions below the corresponding member of the
antichain. -/
private theorem record (hkl : k ⊆ l) (hlb : l ⊆ β) (i : ZFSet.{u})
    (hq : q ∈ (P S hk).P) (hq' : q' ∈ (P S hl).P) (he : restrict q' k = q)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hg : g ∈ M.carrier) (hgf : ZFSet.IsFunc A L g)
    (hnext : ∀ a ∈ A, ∀ s y, apply g a = ZFSet.pair s y → ∃ b ∈ (P S hβ).P, ∃ r ∈ (P S hβ).P,
      (P S hβ).Le a b ∧ b = restrict b k ∧ ZFSet.pair b r ∈ F ∧ (P S hβ).Le s r)
    (hbranch : ∀ a ∈ A, ∀ s y, apply g a = ZFSet.pair s y → ∀ v, (P S hl).Le v q' →
      (P S hl).Le v a → (P S hl).Le v (restrict s l) ∧ Sup i (ZFSet.pair s y) v) :
    ∃ F' ∈ Pool S hβ, ∃ H' ∈ LabelPool S hβ L,
      Valid (P S hβ) ∅ ∅ N ∅ l n q' F' ∧ Progress (P S hβ) k l q F q' F' ∧
      Carries S hβ L Sup i l q' F' H' ∧
      ∀ t x, ZFSet.pair t x ∈ H' → ∃ a ∈ A, (P S hβ).Le t a ∧ apply g a = x := by
  let Pl := P S hl
  let Q := P S hβ
  have hkb : k ⊆ β := hkl.trans hlb
  let R (v s) := Pl.Le v q' ∧ ∃ a ∈ A, Pl.Le v a ∧ ∃ y ∈ M.carrier,
    ZFSet.pair a (ZFSet.pair s y) ∈ g
  let R' (v x) := Pl.Le v q' ∧ ∃ a ∈ A, Pl.Le v a ∧ ZFSet.pair a x ∈ g
  let F' := ZFSet.pairSep R Pl.P Q.P
  let H' := ZFSet.pairSep R' Pl.P L
  have ht := M.model.trans
  have hLP := Pl.P_mem
  have hQP := Q.P_mem
  have hLd := definable_le Pl
  have hq'M := ht hLP hq'
  have hlabs := E.labels
  have hm : F' ∈ M.carrier := pairSep_mem (by unfold R; zfdef [hLd]) hLP hQP
  have hm' : H' ∈ M.carrier := pairSep_mem (by unfold R'; zfdef [hLd]) hLP hlabs
  have hgp {a} (ha : a ∈ A) : ZFSet.pair a (apply g a) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ ha)
  have hga {a} (ha : a ∈ A) := apply_mem_codomain hgf ha
  have hcomp {s y} (h : ZFSet.pair s y ∈ L) : s ∈ Q.P ∧ s ∈ N ∧ y ∈ M.carrier := by
    obtain ⟨s', h1, h2, y', h3, h4⟩ := E.label _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    exact ⟨h1, h2, h3⟩
  have hpair {v a s y} (hv : Pl.Le v q') (ha : a ∈ A) (hva : Pl.Le v a)
      (hs : apply g a = ZFSet.pair s y) : ZFSet.pair v s ∈ F' := by
    have h := hgp ha
    have h' := hga ha
    rw [hs] at h h'
    obtain ⟨h1, -, h3⟩ := hcomp h'
    exact ZFSet.mem_pairSep.mpr ⟨v, hv.mem_left, _, h1, rfl, hv, a, ha, hva, _, h3, h⟩
  have hunpack {v s} (h : ZFSet.pair v s ∈ F') :
      Pl.Le v q' ∧ ∃ a ∈ A, Pl.Le v a ∧ ∃ y, apply g a = ZFSet.pair s y := by
    obtain ⟨u, -, r, -, he, hv, a, ha, hua, y, -, har⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hv, a, ha, hua, y, apply_eq_of_mem (isFunction_of_isFunc hgf) har⟩
  have hunpack' {v x} (h : ZFSet.pair v x ∈ H') :
      Pl.Le v q' ∧ ∃ a ∈ A, Pl.Le v a ∧ apply g a = x := by
    obtain ⟨u, -, r, -, he, hv, a, ha, hua, har⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hv, a, ha, hua, apply_eq_of_mem (isFunction_of_isFunc hgf) har⟩
  -- Compatible conditions lie below the same member of the antichain.
  have huniq {t v a b} (ha' : a ∈ A) (hb : b ∈ A) (hta : Pl.Le t a) (hvb : Pl.Le v b)
      (h : ∃ u ∈ Q.P, Q.Le u t ∧ Q.Le u v) : a = b := by
    obtain ⟨w, -, hwt, hwv⟩ := h
    have hwa := proj_le hk (hwt.trans (lift_le hβ hlb hta)) (ha.1 ha')
    have hwb := proj_le hk (hwv.trans (lift_le hβ hlb hvb)) (ha.1 hb)
    by_contra h
    exact ha.2 a ha' b hb h ⟨_, hwa.mem_left, hwa, hwb⟩
  have hden (v) (hv : Pl.Le v q') : ∃ w, Pl.Le w v ∧ ∃ a ∈ A, Pl.Le w a := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hw, a, ha, hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hw, a, ha, le_prefix_of_proj hkl hw.mem_left hwa⟩
  refine ⟨F', (mem_powersetIn (prod_mem hQP hQP)).mpr ⟨hm, fun z hz ↦ ?_⟩, H',
    (mem_powersetIn (prod_mem hQP hlabs)).mpr ⟨hm', fun z hz ↦ ?_⟩, ⟨?_, ?_, ?_⟩, ?_, ⟨?_, ?_, ?_⟩,
    fun t x h ↦ ?_⟩
  · obtain ⟨v, -, s, hs, rfl, hv, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hlb hv).mem_left, hs⟩
  · obtain ⟨v, -, s, hs, rfl, hv, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(lift_le hβ hlb hv).mem_left, hs⟩
  · refine (dense_iff hl hlb hq').mpr fun v hv ↦ ?_
    obtain ⟨w, hw, a, ha, hwa⟩ := hden v hv
    obtain ⟨s, h1, -, y, -, hs⟩ := E.label _ (hga ha)
    exact ⟨w, hw, s, h1, hpair (hw.trans hv) ha hwa hs⟩
  · intro t _ s _ hts v _ r _ hvr htv
    obtain ⟨-, a, ha', hta, y, h1⟩ := hunpack hts
    obtain ⟨-, b, hb, hvb, y', h2⟩ := hunpack hvr
    obtain rfl := huniq ha' hb hta hvb htv
    exact (ZFSet.pair_inj.mp (h1.symm.trans h2)).1
  · intro v _ s hsP hvs
    obtain ⟨hv, a, ha', hva, y, h1⟩ := hunpack hvs
    exact ⟨lift_le hβ hlb (hbranch a ha' s y h1 v hv hva).1, (hcomp (h1 ▸ hga ha')).2.1,
      Q.le_one s hsP, fun i hi ↦ (ZFSet.notMem_empty i hi).elim, LaverHitting.empty_app hlb hl s⟩
  · refine (dense_iff hk hkb hq).mpr fun x hx ↦ ?_
    obtain ⟨a, ha', t, -, htx, hta⟩ := hd x hx
    obtain ⟨s, -, -, y, -, hs⟩ := E.label _ (hga ha')
    obtain ⟨b, hb, r, hr, hab, hbe, hbr, hsr⟩ := hnext a ha' s y hs
    refine ⟨t, htx, b, hb, r, hr, s, hsr.mem_left, (lift_le hβ hkb hta).trans hab,
      hbe, hbr, hsr, ?_⟩
    intro v hv he hvq hvt
    have hv' := (prefix_iff (S := S) (hβ := hβ) hl hlb).mpr ⟨hv, he⟩
    exact hpair ((csIter_le_iff_of_mem S hl hβ hlb hv' hq').mp hvq) ha'
      (((csIter_le_iff_of_mem S hl hβ hlb hv' (lift_le hl hkl hta).mem_left).mp hvt).trans
        (lift_le hl hkl hta)) hs
  · refine (dense_iff hl hlb hq').mpr fun v hv ↦ ?_
    obtain ⟨w, hw, a, ha, hwa⟩ := hden v hv
    exact ⟨w, hw, _, hga ha, ZFSet.mem_pairSep.mpr ⟨w, hw.mem_left, _, hga ha, rfl, hw.trans hv, a,
      ha, hwa, hgp ha⟩⟩
  · intro t _ s _ y _ h
    obtain ⟨hv, a, ha', hva, h1⟩ := hunpack' h
    exact ⟨hpair hv ha' hva h1, (hbranch a ha' s y h1 t hv hva).2⟩
  · intro t _ x _ h t' _ x' _ h' hc
    obtain ⟨-, a, ha', hta, rfl⟩ := hunpack' h
    obtain ⟨-, b, hb, hvb, rfl⟩ := hunpack' h'
    rw [huniq ha' hb hta hvb hc]
  · obtain ⟨-, a, ha', hta, rfl⟩ := hunpack' h
    exact ⟨a, ha', lift_le hβ hlb hta, rfl⟩

/-- One step of the fusion. -/
private theorem step (i : ℕ) (hq : IsNGenericIn M.carrier (P S (E.index i)) N q)
    (hG : Good (zfNat i) q) (hFp : F ∈ Pool S hβ) (hHp : H ∈ LabelPool S hβ L)
    (hv : Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) q F)
    (hm : Carries S hβ L Sup (zfNat i) (stage w i) q F H) :
    ∃ q' ∈ (P S hβ).P, ∃ z' ∈ ZFSet.prod (Pool S hβ) (LabelPool S hβ L),
      Step S hβ N w L Good Sup Ref (zfNat i) q (ZFSet.pair F H) q' z' := by
  have hk := E.index i
  have hkb := E.sub i
  have hkM : stage w i ∈ M.carrier := csIter_mem_M S hk
  have hP := (P S hβ).P_mem
  have hL := E.labels
  have hle := definable_le (P S hβ)
  have hlk := definable_le (P S hk)
  have hqM := M.model.trans (P S hk).P_mem hq.1
  have hHM : H ∈ M.carrier := ((mem_powersetIn (prod_mem hP hL)).mp hHp).1
  have hiM : zfNat.{u} i ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega i)
  have h1 := E.preDef
  have h2 := E.refDef
  have hdef : Definable2 M.carrier (fun a' x' ↦ (∃ s' ∈ (P S hβ).P, ∃ y' ∈ M.carrier,
      x' = ZFSet.pair s' y' ∧ (P S hk).Le a' (restrict s' (stage w i)) ∧ Pre (zfNat i) x' a' ∧
      ∃ b ∈ (P S hβ).P, ∃ s ∈ (P S hβ).P, ∃ y ∈ M.carrier, (P S hβ).Le a' b ∧
        b = restrict b (stage w i) ∧ ZFSet.pair s y ∈ L ∧ ZFSet.pair b (ZFSet.pair s y) ∈ H ∧
        (P S hβ).Le s' s ∧ Ref (zfNat i) x' (ZFSet.pair s y))) := by
    zfdef [hle, hlk, h1, h2]
  obtain ⟨A, hA, ha, hden, hlow, g, hg, hgf, hn⟩ := labelled_antichain hdef hL hq.1 fun a h ↦ by
    obtain ⟨b, hba, x, hx, hbx⟩ := (dense_iff hk hkb hq.1).mp hm.dense a h
    obtain ⟨s, hs, -, y, hy, rfl⟩ := E.label x hx
    have hb := lift_le hβ hkb hba
    have hbs := (hm.label b hb.mem_left s hs y hy hbx).1
    have h3 := (hv.labels b hb.mem_left s hs hbs).1
    have h4 := (csIter_le_iff_of_mem S hk hβ hkb hba.mem_left (res_mem hk hs)).mp h3
    obtain ⟨a', s', y', h5, h6, h7, h8, h9, h10⟩ := E.refine_ i hk q s y b hq hG hx
      (hba.trans h) h4 (hm.label b hb.mem_left s hs y hy hbx).2
    have hy' : y' ∈ M.carrier := by
      obtain ⟨_, -, -, y₁, hy₁, he⟩ := E.label _ h6
      exact (ZFSet.pair_inj.mp he).2 ▸ hy₁
    exact ⟨a', h5.trans hba, _, h6, s', h7.mem_left, y', hy', rfl, h8, h9, b, hb.mem_left, s, hs, y,
      hy, lift_le hβ hkb h5, (res_self hba.mem_left).symm, hx, hbx, h7, h10⟩
  obtain ⟨u, hu, hGu, heq, hb⟩ := E.mix_labels i hq hG hA ha hden hlow hg hgf fun a haA s y hs ↦ by
      obtain ⟨s', -, y', -, h1, h2, h3, -⟩ := hn a haA
      rw [hs] at h1 h3
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      exact ⟨h2, h3⟩
  obtain ⟨F', hF', H', hH', hv', hprog, hmark, hfrom⟩ := E.record (n := zfNat (i + 1)) (F := F)
    (hk := hk) (hl := E.index (i + 1)) (E.grow i) (E.sub (i + 1)) (zfNat (i + 1)) hq.1 hu.1 heq
    hA ha hden hg hgf (fun a haA s y hs ↦ by
      obtain ⟨s', -, y', -, h1, -, -, b, hb, s₁, hs₁, y₁, hy₁, h2, h3, -, h4, h5, -⟩ := hn a haA
      rw [hs] at h1
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h1
      exact ⟨b, hb, s₁, hs₁, h2, h3, (hm.label b hb s₁ hs₁ y₁ hy₁ h4).1, h5⟩) hb
  have hup := ((prefix_iff (S := S) (hβ := hβ) (E.index (i + 1)) (E.sub _)).mp hu.1).1
  refine ⟨u, hup, _, ZFSet.pair_mem_prod.mpr ⟨hF', hH'⟩, F, hFp, F', hF', H, hHp, H', hH', rfl, rfl,
    ⟨_, zfNat_mem_omega (i + 1), rfl, _, (E.info i).2, E.entry i, _, (E.info (i + 1)).2,
      E.entry (i + 1), heq.symm, ⟨_, hu⟩, hv', hprog⟩, hGu,
      ⟨_, (E.info (i + 1)).2, E.entry (i + 1), hmark⟩, fun a' _ x' _ h ↦ ?_⟩
  obtain ⟨a, haA, h1, rfl⟩ := hfrom a' x' h
  obtain ⟨-, -, -, -, -, -, -, b, hb, s₁, hs₁, y₁, hy₁, h2, -, h3, h4, -, h5⟩ := hn a haA
  exact ⟨b, hb, _, h3, h1.trans h2, h4, h5⟩

/-- The information in a transition. -/
private theorem unpack (i : ℕ)
    (h : Step S hβ N w L Good Sup Ref (zfNat i) q (ZFSet.pair F H) q' (ZFSet.pair F' H')) :
    restrict q' (stage w i) = q ∧ IsNGenericIn M.carrier (P S (E.index (i + 1))) N q' ∧
      Good (zfNat (i + 1)) q' ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w (i + 1)) (zfNat (i + 1)) q' F' ∧
      Progress (P S hβ) (stage w i) (stage w (i + 1)) q F q' F' ∧
      Carries S hβ L Sup (zfNat (i + 1)) (stage w (i + 1)) q' F' H' ∧
      Links S hβ L Ref (zfNat i) H H' := by
  obtain ⟨F₁, -, F₂, -, H₁, -, H₂, -, he₁, he₂, ⟨m, -, rfl, k, -, hk, l, -, hl, heq, ⟨_, hg⟩, hv,
    hp⟩, hG, ⟨l', -, hl', hm⟩, hlink⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  have h₁ : stage w i = k := apply_eq_of_mem (isFunction_of_isFunc E.func) hk
  have h₂ : stage w (i + 1) = l := apply_eq_of_mem (isFunction_of_isFunc E.func) hl
  have h₃ : stage w (i + 1) = l' := apply_eq_of_mem (isFunction_of_isFunc E.func) hl'
  subst k l l'
  exact ⟨heq.symm, hg, hG, hv, hp, hm, hlink⟩

/-- The labels at the first stage. The label `y` is used below the conditions which support it. -/
private theorem start (hq : q₀ ∈ (P S (E.index 0)).P) (hp : ZFSet.pair p y ∈ L)
    (hy₁ : ZFSet.pair p x₀ ∈ L) (hy₂ : ZFSet.pair ∅ x₁ ∈ L)
    (h₁ : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → Sup (zfNat 0) (ZFSet.pair p x₀) t)
    (h₂ : ∀ t ∈ (P S (E.index 0)).P, Sup (zfNat 0) (ZFSet.pair ∅ x₁) t) :
    ∃ F ∈ Pool S hβ, ∃ H ∈ LabelPool S hβ L,
      Valid (P S hβ) ∅ ∅ N ∅ (stage w 0) (zfNat 0) q₀ F ∧
      (∀ t, (P S hβ).Le t (restrict p (stage w 0)) → ZFSet.pair t p ∈ F) ∧
      Carries S hβ L Sup (zfNat 0) (stage w 0) q₀ F H ∧
      ∀ a, (P S (E.index 0)).Le a (restrict p (stage w 0)) →
        Sup (zfNat 0) (ZFSet.pair p y) a → ZFSet.pair a (ZFSet.pair p y) ∈ H := by
  have hk := E.index 0
  have hkb := E.sub 0
  let k := stage w 0
  let Q := P S hβ
  have hcomp {s y} (h : ZFSet.pair s y ∈ L) : s ∈ Q.P ∧ s ∈ N ∧ y ∈ M.carrier := by
    obtain ⟨s', h1, h2, y', h3, h4⟩ := E.label _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    exact ⟨h1, h2, h3⟩
  obtain ⟨hpP, hpN, hyM⟩ := hcomp hp
  have hx₀M := (hcomp hy₁).2.2
  obtain ⟨h0P, h0N, hx₁M⟩ := hcomp hy₂
  have hP := Q.P_mem
  have hL := E.labels
  have hle := definable_le Q
  have hkM : k ∈ M.carrier := csIter_mem_M S hk
  have hpM := E.model.trans hpN
  have h0M := empty_mem M.carrier
  have hzM : zfNat.{u} 0 ∈ M.carrier := M.model.trans omega_mem (zfNat_mem_omega 0)
  have hsup := E.supDef
  let Y (b : ZFSet.{u}) := Q.Le b (restrict p k) ∧ Sup (zfNat 0) (ZFSet.pair p y) b
  have hYd : Definable1 M.carrier Y := by unfold Y; zfdef [hle, hsup]
  let R (a x : ZFSet.{u}) := a = restrict a k ∧ ((x = ZFSet.pair p y ∧ Y a) ∨
    (x = ZFSet.pair p x₀ ∧ Q.Le a (restrict p k) ∧
      ∀ b ∈ Q.P, b = restrict b k → Q.Le b a → ¬ Y b) ∨
    (x = ZFSet.pair ∅ x₁ ∧ ∀ b ∈ Q.P, Q.Le b a → ¬ Q.Le b (restrict p k)))
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hle, hYd]
  let R₀ (a s : ZFSet.{u}) := (s = p ∧ Q.Le a (restrict p k)) ∨
    (s = ∅ ∧ ∀ b ∈ Q.P, Q.Le b a → ¬ Q.Le b (restrict p k))
  have hR₀ : Definable2 M.carrier R₀ := by unfold R₀; zfdef [hle]
  let F := ZFSet.pairSep R₀ Q.P Q.P
  let H := ZFSet.pairSep R Q.P L
  have hF : F ∈ M.carrier := pairSep_mem hR₀ hP hP
  have hH : H ∈ M.carrier := pairSep_mem hR hP hL
  have hFm {a s} : ZFSet.pair a s ∈ F ↔ a ∈ Q.P ∧ s ∈ Q.P ∧ R₀ a s := by
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨a, h.1, s, h.2.1, rfl, h.2.2⟩⟩
    obtain ⟨_, h1, _, h2, he, h3⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h3⟩
  have hHm {a x} : ZFSet.pair a x ∈ H ↔ a ∈ Q.P ∧ x ∈ L ∧ R a x := by
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨a, h.1, x, h.2.1, rfl, h.2.2⟩⟩
    obtain ⟨_, h1, _, h2, he, h3⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h3⟩
  have hpre {a} : a ∈ (P S hk).P ↔ a ∈ Q.P ∧ a = restrict a k := prefix_iff hk hkb
  have hle' {a b} (ha : a ∈ (P S hk).P) (hb : b ∈ (P S hk).P) (h : Q.Le a b) :
      (P S hk).Le a b := (csIter_le_iff_of_mem S hk hβ hkb ha hb).mp h
  have hresP := res_mem hk hpP
  -- Conditions which carry the label `y`, or no such label.
  have hnew (a) (ha : a ∈ (P S hk).P) (h : Y a) : ZFSet.pair a (ZFSet.pair p y) ∈ H :=
    hHm.mpr ⟨(hpre.mp ha).1, hp, (hpre.mp ha).2, .inl ⟨rfl, h⟩⟩
  have hcross {u a a' : ZFSet.{u}} (ha : a ∈ (P S hk).P) (ha' : a' ∈ (P S hk).P)
      (h1 : Q.Le u a) (h2 : Q.Le u a') (hY : Y a)
      (hno : ∀ b ∈ Q.P, b = restrict b k → Q.Le b a' → ¬ Y b) : False := by
    have h3 := proj_le hk h1 ha
    have h5 := lift_le hβ hkb h3
    exact hno _ h5.mem_left (hpre.mp h3.mem_left).2 (lift_le hβ hkb (proj_le hk h2 ha'))
      ⟨h5.trans hY.1, E.supMono hY.2 h5⟩
  refine ⟨F, (mem_powersetIn (prod_mem hP hP)).mpr ⟨hF, fun z hz ↦ ?_⟩,
    H, (mem_powersetIn (prod_mem hP hL)).mpr ⟨hH, fun z hz ↦ ?_⟩, ⟨?_, ?_, ?_⟩, fun t ht ↦ ?_,
    ⟨?_, ?_, ?_⟩, fun a ha h ↦ hnew a ha.mem_left ⟨lift_le hβ hkb ha, h⟩⟩
  · obtain ⟨a, ha, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩
  · obtain ⟨a, ha, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩
  · refine (dense_iff hk hkb hq).mpr fun v hv ↦ ?_
    by_cases h : ∃ b ∈ Q.P, Q.Le b v ∧ Q.Le b (restrict p k)
    · obtain ⟨b, -, h1, h2⟩ := h
      have h3 := proj_le hk h1 hv.mem_left
      have h4 := hpre.mp h3.mem_left
      exact ⟨_, h3, p, hpP, hFm.mpr ⟨h4.1, hpP, .inl ⟨rfl,
        lift_le hβ hkb (proj_le hk h2 hresP)⟩⟩⟩
    · have h4 := hpre.mp hv.mem_left
      exact ⟨v, .refl hv.mem_left, ∅, h0P, hFm.mpr ⟨h4.1, h0P, .inr ⟨rfl, fun b hb h1 h2 ↦
        h ⟨b, hb, h1, h2⟩⟩⟩⟩
  · intro t _ s _ hts u _ b _ hub ⟨z, hz, hzt, hzu⟩
    obtain ⟨-, -, ⟨rfl, h1⟩ | ⟨rfl, h1⟩⟩ := hFm.mp hts <;>
      obtain ⟨-, -, ⟨rfl, h2⟩ | ⟨rfl, h2⟩⟩ := hFm.mp hub
    · rfl
    · exact (h2 z hz hzu (hzt.trans h1)).elim
    · exact (h1 z hz hzt (hzu.trans h2)).elim
    · rfl
  · intro t _ s hs hts
    obtain ⟨ht, -, h⟩ := hFm.mp hts
    refine ⟨?_, ?_, Q.le_one s hs, fun i hi ↦ (ZFSet.notMem_empty i hi).elim,
      LaverHitting.empty_app hkb hk s⟩
    · obtain ⟨rfl, h1⟩ | ⟨rfl, h1⟩ := h
      · exact h1
      · rw [show restrict (∅ : ZFSet.{u}) (stage w 0) = ∅ from
          (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1]
        exact Q.le_one t ht
    · obtain ⟨rfl, -⟩ | ⟨rfl, -⟩ := h
      · exact hpN
      · exact h0N
  · exact hFm.mpr ⟨ht.mem_left, hpP, .inl ⟨rfl, ht⟩⟩
  · refine (dense_iff hk hkb hq).mpr fun v hv ↦ ?_
    by_cases h : ∃ b ∈ Q.P, Q.Le b v ∧ Q.Le b (restrict p k)
    · obtain ⟨b, -, h1, h2⟩ := h
      have h3 := proj_le hk h1 hv.mem_left
      have h4 := hpre.mp h3.mem_left
      have h5 := lift_le hβ hkb (proj_le hk h2 hresP)
      by_cases h : ∃ d ∈ Q.P, d = restrict d k ∧ Q.Le d (restrict b k) ∧ Y d
      · obtain ⟨d, hd, hdk, hdb, hY⟩ := h
        have hdP := hpre.mpr ⟨hd, hdk⟩
        exact ⟨d, (hle' hdP h3.mem_left hdb).trans h3, _, hp, hnew d hdP hY⟩
      · push Not at h
        exact ⟨_, h3, _, hy₁, hHm.mpr ⟨h4.1, hy₁, h4.2, .inr (.inl ⟨rfl, h5, h⟩)⟩⟩
    · have h4 := hpre.mp hv.mem_left
      exact ⟨v, .refl hv.mem_left, _, hy₂, hHm.mpr ⟨h4.1, hy₂, h4.2, .inr (.inr ⟨rfl,
        fun b hb h1 h2 ↦ h ⟨b, hb, h1, h2⟩⟩)⟩⟩
  · intro t _ s _ z _ h
    obtain ⟨ht, -, htk, ⟨he, h1⟩ | ⟨he, h1, -⟩ | ⟨he, h1⟩⟩ := hHm.mp h <;>
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    · exact ⟨hFm.mpr ⟨ht, hpP, .inl ⟨rfl, h1.1⟩⟩, h1.2⟩
    · exact ⟨hFm.mpr ⟨ht, hpP, .inl ⟨rfl, h1⟩⟩, h₁ t h1⟩
    · exact ⟨hFm.mpr ⟨ht, h0P, .inr ⟨rfl, h1⟩⟩, h₂ t (hpre.mpr ⟨ht, htk⟩)⟩
  · intro t _ x _ h t' _ x' _ h' ⟨u, hu, hut, hut'⟩
    obtain ⟨ht, -, htk, h⟩ := hHm.mp h
    obtain ⟨ht', -, htk', h'⟩ := hHm.mp h'
    have hc := hpre.mpr ⟨ht, htk⟩
    have hc' := hpre.mpr ⟨ht', htk'⟩
    rcases h with ⟨rfl, h1⟩ | ⟨rfl, h1, h2⟩ | ⟨rfl, h1⟩ <;>
      rcases h' with ⟨rfl, h1'⟩ | ⟨rfl, h1', h2'⟩ | ⟨rfl, h1'⟩
    · rfl
    · exact (hcross hc hc' hut hut' h1 h2').elim
    · exact (h1' u hu hut' (hut.trans h1.1)).elim
    · exact (hcross hc' hc hut' hut h1' h2).elim
    · rfl
    · exact (h1' u hu hut' (hut.trans h1)).elim
    · exact (h1 u hu hut (hut'.trans h1'.1)).elim
    · exact (h1 u hu hut (hut'.trans h1')).elim
    · rfl

/-- **The labelled fusion.** Let `q₀` be a good generic condition at the first stage. There is a
condition `r` which extends `q₀`, lies below `p` as soon as its restriction does, and for which each
generic set determines a sequence of labels, each of them refining its predecessor. If the generic
set supports the label `y` of `p`, then the sequence starts with this label. -/
theorem exists_fusion (hq : IsNGenericIn M.carrier (P S (E.index 0)) N q₀)
    (hG₀ : Good (zfNat 0) q₀) (hp : ZFSet.pair p y ∈ L)
    (hy₁ : ZFSet.pair p x₀ ∈ L) (hy₂ : ZFSet.pair ∅ x₁ ∈ L)
    (h₁ : ∀ t, (P S hβ).Le t (restrict p (stage w 0)) → Sup (zfNat 0) (ZFSet.pair p x₀) t)
    (h₂ : ∀ t ∈ (P S (E.index 0)).P, Sup (zfNat 0) (ZFSet.pair ∅ x₁) t) :
    ∃ r ∈ (P S hβ).P, restrict r (stage w 0) = q₀ ∧
      (∀ v, (P S hβ).Le v r →
        (P S (E.index 0)).Le (restrict v (stage w 0)) (restrict p (stage w 0)) →
          (P S hβ).Le v p) ∧
      ∀ G, IsGeneric (P S hβ) G → r ∈ G → ∃ x : ℕ → ZFSet.{u}, (∀ i, x i ∈ L) ∧
        (∀ i s y, x i = ZFSet.pair s y → s ∈ G) ∧ (∀ i, Ref (zfNat i) (x (i + 1)) (x i)) ∧
        (∀ i, ∃ a ∈ G, a ∈ (P S (E.index i)).P ∧ Sup (zfNat i) (x i) a) ∧
        ∀ a ∈ G, (P S (E.index 0)).Le a (restrict p (stage w 0)) →
          Sup (zfNat 0) (ZFSet.pair p y) a → x 0 = ZFSet.pair p y := by
  obtain ⟨F₀, hF₀, H₀, hH₀, hv, hfirst, hm, hstart⟩ := E.start hq.1 hp hy₁ hy₂ h₁ h₂
  have hpP : p ∈ (P S hβ).P := by
    obtain ⟨s, h1, -, _, -, h2⟩ := E.label _ hp
    exact (ZFSet.pair_inj.mp h2).1 ▸ h1
  have hL := E.labels
  have hN := E.model.elem.1
  have hP := (P S hβ).P_mem
  have hA := prod_mem (pool_mem S hβ) (powersetIn_mem (M := M.carrier) (prod_mem hP hL))
  have hx := ((prefix_iff (S := S) (hβ := hβ) (E.index 0) (E.sub 0)).mp hq.1).1
  obtain ⟨f, hf, hfn, q, z, he₁, he₂, he, hs⟩ := partial_sequence hP hA hx
    (ZFSet.pair_mem_prod.mpr ⟨hF₀, hH₀⟩) (R := Step S hβ N w L Good Sup Ref)
    (definable_step hN E.mem hL E.goodDef E.supDef E.refDef)
  have hz (i : ℕ) : ∃ F ∈ Pool S hβ, ∃ H ∈ LabelPool S hβ L, z i = ZFSet.pair F H := by
    have h := apply_mem_codomain hfn (zfNat_mem_omega i)
    rw [he] at h
    exact ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp h).2
  choose F hFp H hHp hzi using hz
  obtain ⟨hF0, hH0⟩ := ZFSet.pair_inj.mp ((hzi 0).symm.trans he₂)
  subst he₁
  have hv' (i : ℕ) : IsNGenericIn M.carrier (P S (E.index i)) N (q i) ∧ Good (zfNat i) (q i) ∧
      Valid (P S hβ) ∅ ∅ N ∅ (stage w i) (zfNat i) (q i) (F i) ∧
      Carries S hβ L Sup (zfNat i) (stage w i) (q i) (F i) (H i) := by
    induction i with
    | zero => exact ⟨hq, hG₀, hF0 ▸ hv, hF0 ▸ hH0 ▸ hm⟩
    | succ i ih =>
      have h := hs i (hzi i ▸ E.step i ih.1 ih.2.1 (hFp i) (hHp i) ih.2.2.1 ih.2.2.2)
      rw [hzi, hzi] at h
      have h := E.unpack i h
      exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2.1⟩
  have hstep (i : ℕ) := by
    have h := hs i (hzi i ▸ E.step i (hv' i).1 (hv' i).2.1 (hFp i) (hHp i) (hv' i).2.2.1
      (hv' i).2.2.2)
    rw [hzi, hzi] at h
    exact E.unpack i h
  -- The union of the prefixes is a condition.
  let A := N ∪ ZFSet.prod (Pool S hβ) (LabelPool S hβ L)
  have hW : ZFSet.IsFunc ZFSet.omega (A ∩ β) w := by
    refine ⟨fun z hz ↦ ?_, E.func.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (E.func.1 hz)
    obtain ⟨hN, hb⟩ := ZFSet.mem_inter.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl hN), hb⟩⟩
  have hfA : ZFSet.IsFunc ZFSet.omega (ZFSet.prod (P S hβ).P A) f := by
    refine ⟨fun z hz ↦ ?_, hfn.2⟩
    obtain ⟨a, ht, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_union.mpr (.inr hy)⟩⟩
  obtain ⟨r, hr, hres, -⟩ := csIter_limit_union_of_seq S hβ (union_mem hN hA) hf hW E.inc hfA q z he
    (fun i ↦ (hv' i).1.1) (fun i ↦ by
      rw [hzi]
      exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hFp i, hHp i⟩)))
    fun i ↦ (hstep i).1
  have D : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
      ⟨E.model, E.index, E.sub, E.grow, E.cof⟩ ∅ ∅ ∅ r q F :=
    ⟨hr, hres, fun i ↦ M.model.trans (pool_mem S hβ) (hFp i), fun i ↦ (hv' i).2.2.1,
      fun i ↦ (hstep i).2.2.2.2.1⟩
  refine ⟨r, hr, hres 0, fun v hvr hvp ↦ ?_, fun G hG hrG ↦ ?_⟩
  · have hv := hvr.mem_left
    exact D.below_choice 0 hvr (res_mem (E.index 0) hv)
      (csIter_le_restrict_self S (E.index 0) hβ (E.sub 0) hv) hpP
      (hF0 ▸ hfirst _ (lift_le hβ (E.sub 0) hvp))
  have hx (i : ℕ) : ∃ x ∈ L, ∃ a ∈ G, a ∈ (P S (E.index i)).P ∧ ZFSet.pair a x ∈ H i := by
    have hk := E.index i
    have hkb := E.sub i
    have hK := csIter_generic_restrict S hk hβ hkb hG
    have hrk : q i ∈ {p | p ∈ (P S hk).P ∧ p ∈ G} := by
      have h := csIter_le_restrict_self S hk hβ hkb hr
      rw [← hres i]
      exact ⟨res_mem hk hr, hG.upward hrG h.mem_right h⟩
    have hHM : H i ∈ M.carrier := ((mem_powersetIn (prod_mem hP hL)).mp (hHp i)).1
    obtain ⟨a, ha, ⟨x, hx, hax⟩, -⟩ := hK.meets_definable_denseBelow hrk
      (Q := fun a ↦ ∃ x ∈ L, ZFSet.pair a x ∈ H i) (by zfdef) fun v _ hv ↦ by
        obtain ⟨a, ha, h⟩ := (dense_iff hk hkb (hv' i).1.1).mp (hv' i).2.2.2.dense v hv
        exact ⟨a, ha.mem_left, ha, h⟩
    exact ⟨x, hx, a, ha.2, ha.1, hax⟩
  choose x hxL a haG haP hax using hx
  have huniq (i) (b) (hb : b ∈ G) (y) (hy : y ∈ L) (h : ZFSet.pair b y ∈ H i) : x i = y := by
    obtain ⟨u, hu, h1, h2⟩ := hG.directed (haG i) hb
    exact (hv' i).2.2.2.agree _ (hG.subset (haG i)) _ (hxL i) (hax i) b (hG.subset hb) y hy h
      ⟨u, hG.subset hu, h1, h2⟩
  refine ⟨x, hxL, fun i s y h ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, fun a ha h1 h2 ↦ ?_⟩
  · have hsy : ZFSet.pair s y ∈ L := h ▸ hxL i
    obtain ⟨s', hsP, -, y', hyM, he⟩ := E.label _ hsy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have h1 := ((hv' i).2.2.2.label _ (hG.subset (haG i)) s hsP y hyM (h ▸ hax i)).1
    obtain ⟨u, hu, hur, hua⟩ := hG.directed hrG (haG i)
    exact hG.upward hu hsP (D.below_choice i hur (haP i) hua hsP h1)
  · obtain ⟨b, -, y, hy, h1, h2, h3⟩ := (hstep i).2.2.2.2.2.2 _ (hG.subset (haG (i + 1))) _
      (hxL (i + 1)) (hax (i + 1))
    rwa [huniq i b (hG.upward (haG (i + 1)) h1.mem_right h1) y hy h2]
  · obtain ⟨s, hsP, -, y, hyM, he⟩ := E.label _ (hxL i)
    have h := (hv' i).2.2.2.label _ (hG.subset (haG i)) s hsP y hyM (he ▸ hax i)
    exact ⟨a i, haG i, haP i, he ▸ h.2⟩
  · exact huniq 0 a ha _ hp (hH0 ▸ hstart a h1 h2)

end Rules

end TopologyByExample.Forcing.RandomGuess
