/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Generic
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Diagonalization in the generic ultrafilter

Countable closure brings a sequence of members back to the ground model.
There the conditions disjoint from one of its terms or diagonal for all
of them are dense. The diagonal condition is constructed by recursion with
choice inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The reals of the model, represented by subsets of ω. -/
abbrev reals (M : Set ZFSet.{0}) [TransitiveModel M] :=
  TransitiveModel.powersetIn M W

theorem reals_mem : reals M ∈ M :=
  TransitiveModel.powersetIn_mem TransitiveModel.omega_mem

theorem real_iff {A : ZFSet.{0}} : A ∈ reals M ↔ A ∈ M ∧ A ⊆ W :=
  TransitiveModel.mem_powersetIn TransitiveModel.omega_mem

/-- The next element is above earlier ones and belongs to the sets they index. -/
def Next (M : Set ZFSet.{0}) [TransitiveModel M] (s p n r y : ZFSet.{0}) : Prop :=
  y ∈ p ∧ n ∈ y ∧ ∀ i ∈ n, ∀ j ∈ W, ZFSet.pair i j ∈ r →
    j ∈ y ∧ ∀ B ∈ reals M, ZFSet.pair j B ∈ s → y ∈ B

theorem next_def {s p} (hs : s ∈ M) (hp : p ∈ M) : Definable3 M (Next M s p) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.mem_const hp 2).and ((Delta0Pred.mem e 0 2).and
    (Delta0Pred.ball t 0 (Delta0Pred.ball_const t TransitiveModel.omega_mem
      ((Delta0Pred.pair_mem t e 1 0 3).imp ((Delta0Pred.mem e 0 4).and
        (Delta0Pred.ball_const t reals_mem
          ((Delta0Pred.pair_mem_const t e hs 1 0).imp (Delta0Pred.mem e 5 0))))))))).toDefinable

theorem next_ex {p s} (hp : p ∈ conditions M) (hf : ZFSet.IsFunc W (reals M) s)
    (hsub : ∀ j ∈ W, decode p ⊆* decode (apply s j))
    {n r} (hn : n ∈ W) (hr : ZFSet.IsFunc n W r) :
    ∃ y ∈ W, Next M s p n r y := by
  classical
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  let T (i : ℕ) := {m : ℕ | apply r (zfNat i) ∈ zfNat m ∧
    m ∈ decode (apply s (apply r (zfNat i)))}
  have ht : decode p ⊆* ⋂ i ∈ Iio n, T i := by
    apply almostSubset_biInter (finite_Iio n)
    intro i hi
    have ha := apply_mem_codomain hr (zfNat_mem_iff.mpr hi)
    obtain ⟨k, hk⟩ := mem_omega_iff.mp ha
    refine ((finite_Iic k).union (hsub _ ha)).subset ?_
    intro m hm
    by_cases hkm : k < m
    · exact Or.inr ⟨hm.1, fun he => hm.2 ⟨hk.symm ▸ zfNat_mem_iff.mpr hkm, he⟩⟩
    exact Or.inl (not_lt.mp hkm)
  have hp' : decode p ⊆* decode p ∩ ⋂ i ∈ Iio n, T i :=
    ht.subset fun _ h => ⟨h.1, fun h' => h.2 ⟨h.1, h'⟩⟩
  obtain ⟨y, ⟨hy, hT⟩, hny⟩ := (hp'.infinite (condition_iff.mp hp).2.2).exists_gt n
  refine ⟨_, zfNat_mem_omega y, hy, zfNat_mem_iff.mpr hny, ?_⟩
  intro i hi j _ hij
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hi)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hr) hij]
  have h := mem_iInter₂.mp hT a (zfNat_mem_iff.mp hi)
  refine ⟨h.1, fun B _ hb => ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hb]
  exact h.2

/-- Either one term is avoided entirely, or every two points in order meet
the diagonal test. -/
def Good (M : Set ZFSet.{0}) [TransitiveModel M] (s q : ZFSet.{0}) : Prop :=
  (∃ i ∈ W, ∃ B ∈ reals M, ZFSet.pair i B ∈ s ∧ ∀ j ∈ q, j ∉ B) ∨
  ∀ i ∈ q, ∀ j ∈ q, i ∈ j → ∀ B ∈ reals M, ZFSet.pair i B ∈ s → j ∈ B

theorem good_def {s} (hs : s ∈ M) : Definable1 M (Good M s) := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  exact ((Delta0Pred.bex_const t TransitiveModel.omega_mem
    (Delta0Pred.bex_const t reals_mem ((Delta0Pred.pair_mem_const t e hs 1 0).and
      (Delta0Pred.ball t 2 (Delta0Pred.mem e 0 1).not)))).or
    (Delta0Pred.ball t 0 (Delta0Pred.ball t 1 ((Delta0Pred.mem e 1 0).imp
      (Delta0Pred.ball_const t reals_mem
        ((Delta0Pred.pair_mem_const t e hs 2 0).imp (Delta0Pred.mem e 1 0))))))).toDefinable

theorem dense_good {p s} (hp : p ∈ conditions M) (hs : s ∈ M)
    (hf : ZFSet.IsFunc W (reals M) s) :
    ∃ q ∈ conditions M, (poset M).Le q p ∧ Good M s q := by
  obtain ⟨hpm, hpw, _⟩ := condition_iff.mp hp
  have w : W ∈ M := TransitiveModel.omega_mem
  by_cases hsub : ∀ j ∈ W, decode p ⊆* decode (apply s j)
  · obtain ⟨f, hfm, step⟩ := exists_ord_seq_of_step w isOrdinal_omega w (zfNat_mem_omega 0)
      (next_def hs hpm) (fun _ hn _ _ hr _ => next_ex hp hf hsub hn hr)
    obtain ⟨hfM, hfun⟩ := (TransitiveModel.mem_funsIn w w).mp hfm
    have hff := isFunction_of_isFunc hfun
    have hf' {i} (hi : i ∈ W) : ZFSet.pair i (apply f i) ∈ f :=
      pair_apply_mem hff (by rwa [dom_eq_of_isFunc hfun])
    have hin {x} (hx : x ∈ ran f) : ∃ i ∈ W, apply f i = x := by
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      exact ⟨i, (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1, apply_eq_of_mem hff hi⟩
    have hr : ran f ⊆ p := by
      intro x hx
      obtain ⟨i, hi, rfl⟩ := hin hx
      exact (step i hi).1
    have hc : ran f ∈ conditions M := by
      refine condition_iff.mpr ⟨ran_mem hfM, fun _ hx => hpw (hr hx),
        (infinite_iff (fun _ hx => hpw (hr hx))).mp ⟨fun _ hx => hpw (hr hx), ?_⟩⟩
      exact fun n hn => ⟨_, mem_ran.mpr ⟨_, hf' hn⟩, (step n hn).2.1⟩
    refine ⟨_, hc, le_iff.mpr ⟨hc, hp, almostSubset_of_subset fun _ hx => hr hx⟩,
      Or.inr ?_⟩
    intro x hx y hy hxy
    obtain ⟨i, hi, rfl⟩ := hin hx
    obtain ⟨j, hj, rfl⟩ := hin hy
    have hlt {a b} (ha : a ∈ W) (hb : b ∈ W) (hab : a ∈ b) :=
      (step _ hb).2.2 _ hab _ (apply_mem_codomain hfun ha)
        (pair_mem_restrict.mpr ⟨hf' ha, hab⟩)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rcases lt_trichotomy i j with h | rfl | h
    · exact (hlt hi hj (zfNat_mem_iff.mpr h)).2
    · exact (ZFSet.mem_irrefl _ hxy).elim
    exact (ZFSet.mem_asymm hxy (hlt hj hi (zfNat_mem_iff.mpr h)).1).elim
  push Not at hsub
  obtain ⟨i, hi, h⟩ := hsub
  have hb := apply_mem_codomain hf hi
  have hc : p \ apply s i ∈ conditions M := by
    refine condition_iff.mpr ⟨TransitiveModel.sdiff_mem hpm (real_iff.mp hb).1,
      fun _ hx => hpw (ZFSet.mem_sdiff.mp hx).1, ?_⟩
    exact fun hfin => h (hfin.subset fun _ hx => ZFSet.mem_sdiff.mpr hx)
  exact ⟨_, hc, le_iff.mpr ⟨hc, hp,
    almostSubset_of_subset fun _ hx => (ZFSet.mem_sdiff.mp hx).1⟩,
    Or.inl ⟨_, hi, _, hb, pair_apply_mem (isFunction_of_isFunc hf)
      (by rwa [dom_eq_of_isFunc hf]), fun _ hx => (ZFSet.mem_sdiff.mp hx).2⟩⟩

/-- The parts of selectivity needed for the group. -/
structure DiagonalBase (M : Set ZFSet.{0}) [TransitiveModel M] (U : ZFSet.{0}) : Prop where
  mem : U ∈ M
  full : W ∈ U
  real : ∀ A ∈ U, A ∈ reals M
  infinite : ∀ A ∈ U, (decode A).Infinite
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  avoids : ∀ i : ℕ, W \ {zfNat i} ∈ U
  decide : ∀ A ∈ reals M, A ∈ U ∨ W \ A ∈ U
  diagonal : ∀ s ∈ M, ZFSet.IsFunc W (reals M) s → (∀ i ∈ W, apply s i ∈ U) →
    ∃ D ∈ U, ∀ i ∈ D, ∀ j ∈ D, i ∈ j → j ∈ apply s i

theorem generic_diagonal (N : CTM.{0}) {G} (h : IsGeneric (poset N.carrier) G) :
    DiagonalBase (N.extend _ h).carrier (genericSet (poset N.carrier) G) := by
  have hm := @mem_genericSet _ _ _ _ h.subset
  have hc {p} (hp : p ∈ G) := (condition_iff (M := N.carrier)).mp (h.subset hp)
  have hr : reals (N.extend _ h).carrier = reals N.carrier :=
    sigmaClosed_powersetIn_omega_eq N _ sigmaClosed h
  refine ⟨genericSet_mem_genericExtension _ h.toIsFilter, hm.mpr h.one_mem, ?_,
    fun _ hp => (hc (hm.mp hp)).2.2,
    fun _ hp _ hq => hm.mpr (inter_mem h.toIsFilter (hm.mp hp) (hm.mp hq)),
    fun i => hm.mpr (omit_mem h.toIsFilter i), ?_, ?_⟩
  · intro A ha
    rw [hr]
    exact real_iff.mpr ⟨(hc (hm.mp ha)).1, (hc (hm.mp ha)).2.1⟩
  · intro A ha
    rw [hr] at ha
    exact (decide_ground h (real_iff.mp ha).1 (real_iff.mp ha).2).imp hm.mpr hm.mpr
  intro s hs hf hU
  rw [hr] at hf
  have hsM := sigmaClosed_no_new_omega_seq N _ sigmaClosed h reals_mem hs hf
  obtain ⟨p, hp, hg, _⟩ := h.meets_definable_denseBelow h.one_mem (good_def hsM)
    (fun _ hq _ => dense_good hq hsM hf)
  rcases hg with ⟨i, hi, B, _, he, hdis⟩ | hg
  · have hb := hm.mp (hU i hi)
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) he] at hb
    obtain ⟨j, hj⟩ := (hc (inter_mem h.toIsFilter hp hb)).2.2.nonempty
    exact (hdis _ (ZFSet.mem_inter.mp hj).1 (ZFSet.mem_inter.mp hj).2).elim
  refine ⟨_, hm.mpr hp, fun i hi j hj hij => ?_⟩
  exact hg i hi j hj hij _ (apply_mem_codomain hf ((hc hp).2.1 hi))
    (pair_apply_mem (isFunction_of_isFunc hf) (by
      rw [dom_eq_of_isFunc hf]
      exact (hc hp).2.1 hi))

variable {U : ZFSet.{0}}

/-- Apply diagonalization to a definable request for one set per number. -/
theorem DiagonalBase.choose (h : DiagonalBase M U)
    {P : ZFSet.{0} → ZFSet.{0} → Prop} (hd : Definable3 M (fun i _ A => A ∈ U ∧ P i A))
    (he : ∀ i ∈ W, ∃ A ∈ U, P i A) :
    ∃ D ∈ U, ∀ i ∈ D, ∃ A ∈ U, P i A ∧ ∀ j ∈ D, i ∈ j → j ∈ A := by
  have w : W ∈ M := TransitiveModel.omega_mem
  obtain ⟨s, hs, H⟩ := exists_ord_seq_of_step w isOrdinal_omega reals_mem
    (h.real _ h.full) hd (by
      intro i hi _ _ _ _
      obtain ⟨A, ha, hp⟩ := he i hi
      exact ⟨_, h.real _ ha, ha, hp⟩)
  obtain ⟨hsM, hf⟩ := (TransitiveModel.mem_funsIn w reals_mem).mp hs
  obtain ⟨D, hD, h'⟩ := h.diagonal _ hsM hf (fun i hi => (H i hi).1)
  refine ⟨_, hD, fun i hi => ?_⟩
  have ha := H _ ((real_iff.mp (h.real D hD)).2 hi)
  exact ⟨_, ha.1, ha.2, h' _ hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
