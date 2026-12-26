/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Separable
public import TopologyByExample.Forcing.PartitionForcing.Poset
import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Posets catching the partial functions which copy a real

Let `Q` be a poset in a countable transitive model `W` with a name `x` for a real. If `Q` is
separable, then for each name `e` for a sequence of reals, countably many one-to-one partial
functions in `W` contain, up to finite sets, all partial functions along which rows of `e` copy `x`
in both directions, for all generic filters. We weaken this: a partial function `X` which is not
contained in one of the countably many has to fail for *some* generic filter only, which contains a
given condition and may depend on `X`.

The weaker property holds if below each condition some condition forces no relation between two
different late values of `x`, and if countably many sets which are dense in a countable elementary
submodel, but need not belong to it, are predense below some condition.

* `Catches`, `Catching`: the weaker property. `Separable.catching`: separable posets have it.
* `supplies_cohen_catching`: Cohen forcing has it.
* `Meeting`: the property of the poset concerning dense sets of a countable elementary submodel.
* `Untied`: the property of the name `x`.
* `Untied.catching`: the two properties imply `Catching`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.PPointLimit
open Forcing.PartitionForcing Forcing.ProperIteration

/-- The rows `i` and `i'` of `E` give a partial function with values in `{0, 1}` which copies the
set `A` along `X`. -/
@[expose] def CopiesAlong (E : Set (ℕ × ℕ)) (A : Set ℕ) (X : Set (ℕ × ℕ)) : Prop :=
  ∃ i i' : ℕ, ∀ q ∈ X, (i, q.2) ∈ E ∧ ((i', q.2) ∈ E ↔ q.1 ∈ A)

/-- The set `x` names a real such that for each name `e` for a sequence of reals and each condition
`p`, there are countably many one-to-one partial functions, forming a sequence in the model, with
the following property. If the one-to-one partial function `X` in the model is not contained in one
of them up to a finite set, then for some generic filter containing `p`, rows of `e` do not copy the
real both along `X` and along the inverse of `X`. -/
structure Catches {W : CTM.{u}} (Q : ForcingPoset W.carrier) (x : ZFSet.{u}) : Prop where
  name_mem : x ∈ W.carrier
  isName : IsName Q.P x
  catches : ∀ e ∈ W.carrier, IsName Q.P e → ∀ p ∈ Q.P,
    ∃ h : ℕ → Set (ℕ × ℕ), Real W.carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X, Real W.carrier X → PartialInj X →
        (∀ k, (X \ h k).Infinite) → ∃ G, IsGeneric Q G ∧ p ∈ G ∧
          ¬ (CopiesAlong (rd (ℕ × ℕ) (val G e)) (rd ℕ (val G x)) X ∧
            CopiesAlong (rd (ℕ × ℕ) (val G e)) (rd ℕ (val G x)) {q | (q.2, q.1) ∈ X})

/-- The poset adds a real which catches the partial functions copying it. -/
@[expose] def Catching (W : CTM.{u}) (Q : ForcingPoset W.carrier) : Prop :=
  ∃ x, Catches Q x

variable {W : CTM.{u}} {Q : ForcingPoset W.carrier}

/-- Separable posets have the weaker property. -/
theorem Separable.catching (hS : Separable W Q) : Catching W Q := by
  obtain ⟨x, L, m, hS⟩ := hS
  refine ⟨x, hS.name_mem, hS.isName, fun e he hen p hp ↦ ?_⟩
  obtain ⟨h, h1, h2, h3⟩ := exists_candidates hS he hen
  refine ⟨h, h1, h2, fun X hX hXi hk ↦ ?_⟩
  obtain ⟨G, hG, hpG⟩ := exists_generic W Q hp
  refine ⟨G, hG, hpG, fun ⟨⟨i, i', h4⟩, j, j', h5⟩ ↦ ?_⟩
  obtain ⟨k, h6⟩ := h3 G hG X hX hXi ⟨i, i', h4⟩ ⟨j, j', fun q hq ↦ h5 (q.2, q.1) hq⟩
  exact hk k h6

/-- Cohen forcing has the weaker property. -/
theorem supplies_cohen_catching (M : CTM.{u}) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) : Supplies (cohenSpec M hκ ho) Catching :=
  (supplies_cohen_separable M hκ ho).mono fun _ _ h ↦ h.catching

/-- Countably many sets which are dense in a countable elementary submodel are predense below some
condition. The sequence of these sets need not belong to the submodel. -/
@[expose] def Meeting (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧
      ∀ n : ℕ, ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ D ∧ Q.Compat r a

/-- Finitely decisive posets have the property. -/
theorem _root_.TopologyByExample.Forcing.PartitionForcing.FinitelyDecisive.meeting
    {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (hQ : FinitelyDecisive V Q) :
    Meeting V Q := fun θ N hm hP hl D hD hDN hd p hpN hp ↦ by
  obtain ⟨q, hq, A, -, hA, h⟩ := hQ θ N hm hP hl D hD hDN hd p hpN hp
  refine ⟨q, hq, fun n r hr ↦ ?_⟩
  obtain ⟨a, ha, h1⟩ := (h n).2 r hr
  exact ⟨a, hA ha, h1⟩

/-- The set `F` in the model relates conditions to numbers. Densely many conditions are related to
some number. If `p` is related to `n`, then `p` does not force the values of the real named by `x`
at two different places, which are at least `n`, to be equal. -/
structure Untied (Q : ForcingPoset W.carrier) (x F : ZFSet.{u}) : Prop where
  name_mem : x ∈ W.carrier
  isName : IsName Q.P x
  mem : F ∈ W.carrier
  dense : ∀ p ∈ Q.P, ∃ r ∈ Q.P, Q.Le r p ∧ ∃ n : ℕ, ZFSet.pair r (en n) ∈ F
  split : ∀ (n : ℕ), ∀ p ∈ Q.P, ZFSet.pair p (en n) ∈ F → ∀ l l' : ℕ, n ≤ l → n ≤ l' → l ≠ l' →
    ∃ G, IsGeneric Q G ∧ p ∈ G ∧ ¬ (l ∈ rd ℕ (val G x) ↔ l' ∈ rd ℕ (val G x))

section Definable

variable {Ex Ee : ZFSet.{u}} {i : (ℕ → ZFSet.{u}) → ℕ × ℕ} {l n : (ℕ → ZFSet.{u}) → ℕ}

private theorem copy_def (hx : Ex ∈ W.carrier) (he : Ee ∈ W.carrier) (k : ℕ)
    (hi : Term W.carrier i) (hl : Term W.carrier l) (hn : Term W.carrier n) :
    DefinablePred W.carrier (fun ρ ↦ Copy Q Ex Ee (ρ k) (i ρ) (l ρ) (n ρ)) := by
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ (k + 1)) →
      ZFSet.pair (ρ 0) (en ((i fun n ↦ ρ (n + 1)).2, n fun n ↦ ρ (n + 1))) ∉ Ee ∧
        ZFSet.pair (ρ 0) (en (l fun n ↦ ρ (n + 1))) ∉ Ex) :=
    .imp (Q.delta0_le 0 (k + 1)).toDefinable
      (.and (.not (pair_en_def he 0 (.prodMk hi.shift.snd hn.shift)))
        (.not (pair_en_def hx 0 hl.shift)))
  exact .and (pair_en_def he k (.prodMk hi.fst hn))
    (.or (.and (pair_en_def he k (.prodMk hi.snd hn)) (pair_en_def hx k hl))
      (.ball_const trans Q.P_mem h1))

/-- The condition `r` refutes the copying of `l` to `n`: no stronger condition decides it
positively. -/
private def Refutes (Q : ForcingPoset W.carrier) (Ex Ee r : ZFSet.{u}) (i : ℕ × ℕ) (l n : ℕ) :
    Prop :=
  ∀ s ∈ Q.P, Q.Le s r → ¬ Copy Q Ex Ee s i l n

private theorem refutes_def (hx : Ex ∈ W.carrier) (he : Ee ∈ W.carrier) (k : ℕ)
    (hi : Term W.carrier i) (hl : Term W.carrier l) (hn : Term W.carrier n) :
    DefinablePred W.carrier (fun ρ ↦ Refutes Q Ex Ee (ρ k) (i ρ) (l ρ) (n ρ)) := by
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ (k + 1)) →
      ¬ Copy Q Ex Ee (ρ 0) (i fun n ↦ ρ (n + 1)) (l fun n ↦ ρ (n + 1)) (n fun n ↦ ρ (n + 1))) :=
    .imp (Q.delta0_le 0 (k + 1)).toDefinable (copy_def hx he 0 hi.shift hl.shift hn.shift).not
  exact .ball_const trans Q.P_mem h1

private theorem copies_def (hx : Ex ∈ W.carrier) (he : Ee ∈ W.carrier) (k : ℕ)
    (hi : Term W.carrier i) (hl : Term W.carrier l) (hn : Term W.carrier n) :
    DefinablePred W.carrier (fun ρ ↦ Copies Q Ex Ee (ρ k) (i ρ) (l ρ) (n ρ)) := by
  have h1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ (k + 1)) →
      ¬ Refutes Q Ex Ee (ρ 0) (i fun n ↦ ρ (n + 1)) (l fun n ↦ ρ (n + 1))
        (n fun n ↦ ρ (n + 1))) :=
    .imp (Q.delta0_le 0 (k + 1)).toDefinable (refutes_def hx he 0 hi.shift hl.shift hn.shift).not
  refine DefinablePred.of_iff (.ball_const trans Q.P_mem h1) fun ρ _ ↦ ?_
  simp only [Refutes, Copies, not_forall, not_not, exists_prop]
  exact Iff.rfl

end Definable

variable {x e F Ex Ee : ZFSet.{u}}

/-- The candidate with index `k`, for the sequence `f` of conditions: the pairs of large numbers for
which the condition with the number `k.1` forces that the rows `k.2.2.1` of `e` copy the first
number to the second one, and the rows `k.2.2.2` the second number to the first one. -/
private def cand (Q : ForcingPoset W.carrier) (F f Ex Ee : ZFSet.{u})
    (k : ℕ × ℕ × (ℕ × ℕ) × ℕ × ℕ) : Set (ℕ × ℕ) :=
  {q | k.2.1 ≤ q.1 ∧ k.2.1 ≤ q.2 ∧ ∃ p ∈ Q.P, ZFSet.pair (en k.1) p ∈ f ∧
    ZFSet.pair p (en k.2.1) ∈ F ∧ Copies Q Ex Ee p k.2.2.1 q.1 q.2 ∧
      Copies Q Ex Ee p k.2.2.2 q.2 q.1}

/-- A condition related to a number does not force different numbers to be copied to one number. -/
private theorem copies_unique (hU : Untied Q x F) (hx : MemRel Q x Ex) (he : MemRel Q e Ee)
    {a : ℕ} {p : ZFSet.{u}} (hp : p ∈ Q.P) (hpF : ZFSet.pair p (en a) ∈ F) {i : ℕ × ℕ}
    {l l' n : ℕ} (hl : a ≤ l) (hl' : a ≤ l') (h : Copies Q Ex Ee p i l n)
    (h' : Copies Q Ex Ee p i l' n) : l = l' := by
  by_contra hne
  obtain ⟨G, hG, hpG, h1⟩ := hU.split a p hp hpF l l' hl hl' hne
  exact h1 ((h.eq hx he hG hpG).2.symm.trans (h'.eq hx he hG hpG).2)

/-- An infinite part of a one-to-one partial function has a member with large coordinates. -/
private theorem exists_large {X Y : Set (ℕ × ℕ)} (hX : PartialInj X) (hY : (X \ Y).Infinite)
    (n : ℕ) : ∃ q ∈ X, q ∉ Y ∧ n ≤ q.1 ∧ n ≤ q.2 := by
  by_contra hno
  push Not at hno
  have hf (f : ℕ × ℕ → ℕ) (hf : InjOn f X) : {q ∈ X | f q < n}.Finite :=
    Finite.of_finite_image ((finite_Iio n).subset (by rintro _ ⟨q, hq, rfl⟩; exact hq.2))
      (hf.mono fun q hq ↦ hq.1)
  refine hY (((hf Prod.fst fun q hq q' hq' h ↦ Prod.ext h ((hX q hq q' hq').mp h)).union
    (hf Prod.snd fun q hq q' hq' h ↦ Prod.ext ((hX q hq q' hq').mpr h) h)).subset ?_)
  rintro q ⟨hq, hqY⟩
  by_cases h : n ≤ q.1
  · exact .inr ⟨hq, hno q hq hqY h⟩
  · exact .inl ⟨hq, not_le.mp h⟩

/-- **A sufficient condition for `Catching`.** Let the poset have a real without relations between
its late values, and let countably many dense sets of a countable elementary submodel be predense
below some condition, for each such submodel. Then the poset catches the partial functions which
copy the real. -/
theorem Untied.catching (hU : Untied Q x F) (hQ : Meeting W.carrier Q) : Catching W Q := by
  refine ⟨x, hU.name_mem, hU.isName, fun e he hen p hp ↦ ?_⟩
  obtain ⟨Ex, hEx⟩ := exists_memRel hU.name_mem hU.isName
  obtain ⟨Ee, hEe⟩ := exists_memRel he hen
  have hP := Q.P_mem
  have hFm := hU.mem
  have hω : ZFSet.omega.{u} ∈ W.carrier := omega_mem
  -- the conditions related to a number, and those refuting an instance of copying
  let T := (ℕ × ℕ) × ℕ × ℕ
  have hd1 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ n : ℕ, ZFSet.pair (ρ 0) (en n) ∈ F) := ex_coded (pair_en_def hFm 1 (.ofDef (.var 0)))
  let A := ZFSet.sep (fun r ↦ ∃ n : ℕ, ZFSet.pair r (en n) ∈ F) Q.P
  have hA : A ∈ W.carrier := sep_mem_of_definable (hd1.of_iff fun _ _ ↦ Iff.rfl) hP
  have hd2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ Q.Le (ρ 0) (ρ 1) ∧
      Refutes Q Ex Ee (ρ 0) (de T (ρ 2)).1 (de T (ρ 2)).2.1 (de T (ρ 2)).2.2) := by
    have ht : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de T (ρ 2)) := .ofDef (.var 2)
    exact .and (Q.delta0_le 0 1).toDefinable
      (refutes_def hEx.mem hEe.mem 0 ht.fst ht.snd.fst ht.snd.snd)
  obtain ⟨B, hB, hcB⟩ := code_sections (V := W.carrier) (domains := [Q.P, ZFSet.omega]) hP
    (by simp [hP, hω]) hd2
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := W.carrier) (xs := [Q.P, Q.le, p, A, B]) (by
    simp [hP, Q.le_mem, trans hP hp, hA, hB])
  have hPN := hN Q.P (by simp)
  have hlN := hN Q.le (by simp)
  have hpN := hN p (by simp)
  have hAN := hN A (by simp)
  replace hcB := hcB θ N hm (hN B (by simp))
  have hNW := hm.elem.1
  have hωN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨p, hpN⟩
  -- the conditions in the submodel form a sequence
  obtain ⟨f, hf, hff, hfs⟩ : HasSurjectionIn W.carrier ZFSet.omega N :=
    hasSurjectionIn_of_hasInjectionIn hNW hω hpN hm.elem.2.1
  have hfF := isFunction_of_isFunc hff
  refine ⟨fun c ↦ cand Q F f Ex Ee (Coded.dec c), ?_, fun c ↦ ?_, fun X hX hXi hk ↦ ?_⟩
  · have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hq' : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
    have hk : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 0)).1 : ℕ × ℕ × (ℕ × ℕ) × ℕ × ℕ)) := .dec hq.fst
    have hk' : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 1)).1 : ℕ × ℕ × (ℕ × ℕ) × ℕ × ℕ)) := .dec hq'.fst
    have h0 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (en (Coded.dec
        (de (ℕ × ℕ × ℕ) (ρ 1)).1 : ℕ × ℕ × (ℕ × ℕ) × ℕ × ℕ).1) (ρ 0) ∈ f) :=
      en_def hk'.fst (R := fun y ρ ↦ ZFSet.pair y (ρ 0) ∈ f)
        (((Delta0Pred.pair_mem_const trans nonempty hf 0 1).toDefinable).of_iff
          fun _ _ ↦ Iff.rfl)
    have h1 := h0.and ((pair_en_def hFm 0 hk'.snd.fst).and
      ((copies_def (Q := Q) hEx.mem hEe.mem 0 hk'.snd.snd.fst hq'.snd.fst hq'.snd.snd).and
        (copies_def (Q := Q) hEx.mem hEe.mem 0 hk'.snd.snd.snd hq'.snd.snd hq'.snd.fst)))
    have h2 : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
        (de (ℕ × ℕ × ℕ) (ρ 0)).2 ∈ cand Q F f Ex Ee (Coded.dec (de (ℕ × ℕ × ℕ) (ρ 0)).1)) :=
      .and (Term.le hk.snd.fst hq.snd.fst) (.and (Term.le hk.snd.fst hq.snd.snd)
        (.bex_const trans hP h1))
    exact STerm.real (.setOf h2)
  · rintro ⟨l, j⟩ ⟨h1, h2, r, hr, hrf, hrF, h3, h4⟩ ⟨l', j'⟩ ⟨h1', h2', r', -, hrf', -, h3', h4'⟩
    obtain rfl := hfF.2 _ _ _ hrf hrf'
    constructor
    · rintro (rfl : l = l')
      exact copies_unique hU hEx hEe hr hrF h2 h2' h4 h4'
    · rintro (rfl : j = j')
      exact copies_unique hU hEx hEe hr hrF h1 h1' h3 h3'
  -- the dense sets of the conditions refuting the copying along `X` or along its inverse
  let R (k : (ℕ × ℕ) × ℕ × ℕ) (r : ZFSet.{u}) : Prop := ∃ q : ℕ × ℕ, q ∈ X ∧
    (Refutes Q Ex Ee r k.1 q.1 q.2 ∨ Refutes Q Ex Ee r k.2 q.2 q.1)
  let D := ZFSet.pairSep (fun n r ↦ r ∈ N ∧ R (de ((ℕ × ℕ) × ℕ × ℕ) n) r) ZFSet.omega Q.P
  have hR : DefinablePred W.carrier (fun ρ : ℕ → ZFSet.{u} ↦
      R (de ((ℕ × ℕ) × ℕ × ℕ) (ρ 0)) (ρ 1)) := by
    have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    have hk : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de ((ℕ × ℕ) × ℕ × ℕ) (ρ 1)) :=
      .ofDef (.var 1)
    exact ex_coded (.and (Term.mem hq (.const hX))
      (.or (refutes_def hEx.mem hEe.mem 2 hk.fst hq.fst hq.snd)
        (refutes_def hEx.mem hEe.mem 2 hk.snd hq.snd hq.fst)))
  have hD : D ∈ W.carrier := by
    refine pairSep_mem ?_ hω hP
    exact .and (Delta0Pred.mem_const hNW 1).toDefinable hR
  have hDi {n r : ZFSet.{u}} : ZFSet.pair n r ∈ D ↔ n ∈ ZFSet.omega ∧ r ∈ Q.P ∧ r ∈ N ∧
      R (de ((ℕ × ℕ) × ℕ × ℕ) n) r := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  -- a condition of the submodel not forcing an instance has an extension there refuting it
  have key {r : ZFSet.{u}} (hrN : r ∈ N) (hr : r ∈ Q.P) {i : ℕ × ℕ} {l n : ℕ}
      (h : ¬ Copies Q Ex Ee r i l n) : ∃ s ∈ N, Q.Le s r ∧ Refutes Q Ex Ee s i l n := by
    unfold Copies at h
    push Not at h
    obtain ⟨s, hs, hsr, h⟩ := h
    obtain ⟨t, htN, ht⟩ := hm.pick (hcB [r, en ((i, l, n) : T)] (.cons ⟨hrN, hr⟩
      (.cons ⟨hωN (en_mem_omega _), en_mem_omega _⟩ .nil)))
      ⟨s, ZFSet.mem_sep.mpr ⟨hs, hsr, by simpa [Refutes, envCons, envOfList] using h⟩⟩
    obtain ⟨-, h1, h2⟩ := ZFSet.mem_sep.mp ht
    exact ⟨t, htN, h1, by simpa [envCons, envOfList] using h2⟩
  obtain ⟨q, hqp, hq⟩ := hQ θ N hm hPN hlN D hD
    (fun n a h ↦ ⟨(hDi.mp h).2.2.1, (hDi.mp h).2.1⟩) (fun n hn r hrN hr ↦ by
      obtain ⟨s, hsA, hsN, hsr⟩ := elemSubmodel_dense_witness hm.mem hm.regular hm.elem.2.2 Q hPN
        hlN hAN (fun r hr ↦ by
          obtain ⟨s, hs, hsr, h⟩ := hU.dense r hr
          exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, h⟩, hsr⟩) hr hrN
      obtain ⟨hs, m, hsm⟩ := ZFSet.mem_sep.mp hsA
      obtain ⟨a, ha⟩ := hfs s hsN
      have haω := (ZFSet.pair_mem_prod.mp (hff.1 ha.2)).1
      let k := de ((ℕ × ℕ) × ℕ × ℕ) n
      obtain ⟨z, hzX, hz, hz1, hz2⟩ := exists_large hXi
        (hk (Coded.enc ((de ℕ a, m, k) : ℕ × ℕ × (ℕ × ℕ) × ℕ × ℕ))) m
      simp only [Coded.dec_enc] at hz
      have h1 : ¬ (Copies Q Ex Ee s k.1 z.1 z.2 ∧ Copies Q Ex Ee s k.2 z.2 z.1) := fun h ↦
        hz ⟨hz1, hz2, s, hs, by rw [en_de haω]; exact ha.2, hsm, h⟩
      obtain ⟨t, htN, hts, ht⟩ : ∃ t ∈ N, Q.Le t s ∧
          (Refutes Q Ex Ee t k.1 z.1 z.2 ∨ Refutes Q Ex Ee t k.2 z.2 z.1) := by
        by_cases h2 : Copies Q Ex Ee s k.1 z.1 z.2
        · obtain ⟨t, htN, hts, ht⟩ := key hsN hs fun h3 ↦ h1 ⟨h2, h3⟩
          exact ⟨t, htN, hts, .inr ht⟩
        · obtain ⟨t, htN, hts, ht⟩ := key hsN hs h2
          exact ⟨t, htN, hts, .inl ht⟩
      exact ⟨t, hDi.mpr ⟨hn, hts.mem_left, htN, z, hzX, ht⟩, hts.trans hsr⟩) p hpN hp
  obtain ⟨G, hG, hqG⟩ := exists_generic W Q hqp.mem_left
  refine ⟨G, hG, hG.upward hqG hp hqp, fun ⟨⟨i, i', h1⟩, j, j', h2⟩ ↦ ?_⟩
  have hY : Real W.carrier {q : ℕ × ℕ | (q.2, q.1) ∈ X} := by
    have hq : Term W.carrier (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (Term.mem (.prodMk hq.snd hq.fst) (.const hX)))
  obtain ⟨r, hr, h3⟩ := exists_copies (i := (i, i')) hEx hEe hG hX h1
  obtain ⟨r', hr', h4⟩ := exists_copies (i := (j, j')) hEx hEe hG hY h2
  obtain ⟨s, hs, hsr, hsr'⟩ := hG.directed hr hr'
  obtain ⟨t, ht, hts, htq⟩ := hG.directed hs hqG
  obtain ⟨a, ha, v, hv, hvt, hva⟩ := hq (Coded.enc (((i, i'), j, j') : (ℕ × ℕ) × ℕ × ℕ)) t htq
  obtain ⟨-, -, -, z, hz, h5⟩ := hDi.mp ha
  have h6 : de ((ℕ × ℕ) × ℕ × ℕ) (zfNat.{u} (Coded.enc (((i, i'), j, j') : (ℕ × ℕ) × ℕ × ℕ))) =
    ((i, i'), j, j') := de_en _
  rw [h6] at h5
  rcases h5 with h5 | h5
  · obtain ⟨w, hw, hwv, h7⟩ := h3 z hz v hv (hvt.trans (hts.trans hsr))
    exact h5 w hw (hwv.trans hva) h7
  · obtain ⟨w, hw, hwv, h7⟩ := h4 (z.2, z.1) hz v hv (hvt.trans (hts.trans hsr'))
    exact h5 w hw (hwv.trans hva) h7

end TopologyByExample.TrivialGluing
