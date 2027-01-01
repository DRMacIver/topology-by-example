/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.LabelledFusion.Sequence
public import TopologyByExample.Forcing.PPoint.LimitGeneric
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The rules of a labelled fusion

Many preservation theorems for countable support iterations construct a condition at a limit stage
from a sequence of master conditions at earlier stages. Dense sets of conditions carry labels: a
condition of the full iteration together with further data. In each step the labels are refined
according to a task, and then extended to the next stage.

We state the hypotheses of this construction for arbitrary definable notions of labels: labels can
be refined, master conditions exist for them, and the property of the master conditions can be mixed
over antichains. One step of the construction is a definable relation.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PPointLimit.Setup

variable {M : CTM.{u}} {κ β k l p q q' q₀ r s t v a x x' x₀ x₁ y y₀ w A F F' H H' L g n θ N :
  ZFSet.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hl : l ∈ insert κ κ}

/-- Dense extensions suffice for the usual preservation properties. -/
def DenseMix (S : CSIterSpec M κ) (w : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ (i : ℕ) (hi : stage w i ∈ insert κ κ) (q : ZFSet.{u}), q ∈ (P S hi).P →
    (∀ v, (P S hi).Le v q → ∃ v' e, (P S hi).Le v' v ∧ (P S hi).Le v' e ∧ Good (zfNat i) e) →
    Good (zfNat i) q

/-- Closure under mixing over a predense family. This form retains the support of
each branch after the mixing stage and the exact common prefix. -/
def BranchMix (S : CSIterSpec M κ) (w : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ (i : ℕ) (hi : stage w i ∈ insert κ κ) (hl : stage w (i + 1) ∈ insert κ κ)
    (q q' A : ZFSet.{u}), Good (zfNat i) q → q' ∈ (P S hl).P → restrict q' (stage w i) = q →
    A ∈ M.carrier → IsPredenseBelow (P S hi) A q →
    (∀ a ∈ A, ∃ e ∈ (P S hl).P, Good (zfNat (i + 1)) e ∧
      ∀ v, (P S hl).Le v q' → (P S hi).Le (restrict v (stage w i)) a → (P S hl).Le v e) →
    Good (zfNat (i + 1)) q'

/-- The hypotheses for the fusion. The sequence `w` gives the stages, `L` is the set of labels,
`Good` the property of the master conditions, `Sup i x t` says that `t` supports the label `x` at
the start of step `i`, `Pre i x t` that it supports the label refined in step `i`, and `Ref i x' x`
says that `x'` refines `x` and fulfils the task of step `i`. -/
structure Rules (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ) (θ N w L : ZFSet.{u})
    (Good : ZFSet.{u} → ZFSet.{u} → Prop)
    (Sup Pre Ref : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (mix : Prop := DenseMix S w Good) : Prop
    extends StageSequence S hβ θ N w where
  labels : L ∈ M.carrier
  labels_sub : L ⊆ N
  label : ∀ x ∈ L, ∃ s ∈ (P S hβ).P, s ∈ N ∧ ∃ y ∈ M.carrier, x = ZFSet.pair s y
  goodDef : Definable2 M.carrier Good
  supDef : Definable3 M.carrier Sup
  preDef : Definable3 M.carrier Pre
  refDef : Definable3 M.carrier Ref
  preMono : ∀ {i x t t'}, Pre i x t → (P S hβ).Le t' t → Pre i x t'
  supMono : ∀ {i x t t'}, Sup i x t → (P S hβ).Le t' t → Sup i x t'
  mixed : mix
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

end TopologyByExample.Forcing.RandomGuess
