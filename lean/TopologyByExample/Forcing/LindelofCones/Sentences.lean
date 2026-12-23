/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.SlalomIn
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Lindelöf cones, slaloms and ladder uniformisation in models of set theory

We state the principle of Lindelöf cones and the principle of ladder uniformisation for a transitive
model of ZFC. The first is stated in the form of a family of countable subsets of `ω₁`. Together
with the slalom property, they are expressed by closed sentences of the language of set theory.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- The set `s` is a finite subset of `a` in the sense of the class `T`: it injects into a natural
number. -/
@[expose] def FinitePartIn (T : Set ZFSet.{u}) (a s : ZFSet.{u}) : Prop :=
  s ⊆ a ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn T s n

/-- The principle of Lindelöf cones in a transitive model. There is a closed set `Y` of countable
subsets of `ω₁` such that each ordinal below `ω₁` is in a member of `Y`, different ordinals are in
different members, and each set `U` of pairs `(s, t)` of finite sets has a countable subset `V` such
that each member of `Y` which contains `s` and is disjoint from `t` for a pair in `U` has the same
property for a pair in `V`. -/
@[expose] def LindelofConesIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ Y ∈ M, (∀ y ∈ Y, y ⊆ aleph1In M ∧ IsCountableIn M y) ∧
    (∀ z ∈ M, z ⊆ aleph1In M →
      (∀ s ∈ M, FinitePartIn M (aleph1In M) s → ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
    (∀ b ∈ aleph1In M, ∃ y ∈ Y, b ∈ y) ∧
    (∀ b ∈ aleph1In M, ∀ c ∈ aleph1In M, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y)) ∧
    ∀ U ∈ M, (∀ x ∈ U, ∃ s ∈ M, ∃ t ∈ M, x = ZFSet.pair s t ∧ FinitePartIn M (aleph1In M) s ∧
      FinitePartIn M (aleph1In M) t) →
      ∃ V ∈ M, V ⊆ U ∧ IsCountableIn M V ∧ ∀ y ∈ Y, ∀ s ∈ M, ∀ t ∈ M, ZFSet.pair s t ∈ U →
        s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ M, ∃ t' ∈ M, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y

/-- Ladder uniformisation in a transitive model. There are a stationary set `E` of countable limit
ordinals and a ladder `h d` for each `d` in `E`, such that for all functions `F d` on `ω` there is
one function `u` on `ω₁` which agrees with `F d` along almost all of the ladder of `d`, for each `d`
in `E`. -/
@[expose] def LadderUniformisationIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ E ∈ M, ∃ h ∈ M, IsStationaryIn M E ∧ (∀ d ∈ E, IsLadder d (apply h d)) ∧
    ∀ F ∈ M, (∀ d ∈ E, ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply F d)) →
      ∃ u ∈ M, ZFSet.IsFunc (aleph1In M) ZFSet.omega u ∧
        ∀ d ∈ E, ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n →
          apply u (apply (apply h d) n) = apply (apply F d) n

/-- A term with a value in the class can be replaced by a bound variable. -/
private theorem ex_eq_iff {M : Set ZFSet.{u}} {x : ZFSet.{u}} (hx : x ∈ M)
    {P : ZFSet.{u} → Prop} : (∃ v ∈ M, v = x ∧ P v) ↔ P x := by
  constructor
  · rintro ⟨_, -, rfl, h⟩
    exact h
  · exact fun h ↦ ⟨x, hx, rfl, h⟩

/-! ### The slalom property -/

private def SlalomAt (T : Set ZFSet.{u}) (a w : ZFSet.{u}) : Prop :=
  ∃ D ∈ T, HasInjectionIn T D a ∧
    (∀ S ∈ D, (∀ z ∈ S, ∃ n ∈ w, ∃ x ∈ w, z = ZFSet.pair n x) ∧
      ∀ n ∈ w, ∃ s ∈ T, ∃ m ∈ T, (∀ x ∈ T, x ∈ s ↔ x ∈ w ∧ ZFSet.pair n x ∈ S) ∧
        m = insert n n ∧ HasInjectionIn T s m) ∧
    ∀ f ∈ T, ZFSet.IsFunc w w f → ∃ S ∈ D, ∃ N ∈ w, ∀ n ∈ w, N ⊆ n →
      ∃ v ∈ T, v = apply f n ∧ ZFSet.pair n v ∈ S

private theorem slalomAt_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SlalomAt T (ρ 0) (ρ 1)) :=
  PureFormula.ex ((PureFormula.hasInjectionIn 0 1).and
    ((PureFormula.ball 0 ((ball 0 (bex 4 (bex 5 (isPair 1 0 2)))).toPureFormula.and
      (PureFormula.ball 3 (PureFormula.ex (PureFormula.ex
        ((PureFormula.all ((mem 0 2).iff ((mem 0 7).and (pair_mem 3 0 4))).toPureFormula).and
          ((isSucc 2 0).toPureFormula.and (PureFormula.hasInjectionIn 1 0)))))))).and
    (PureFormula.all ((isFunc 3 3 0).toPureFormula.imp
      (PureFormula.bex 1 (PureFormula.bex 4 (PureFormula.ball 5
        ((subset 1 0).toPureFormula.imp (PureFormula.ex
          ((PureFormula.isApply 4 1 0).and (pair_mem 1 0 3).toPureFormula))))))))))

private theorem slalomAt_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    SlalomAt M (aleph1In M) ZFSet.omega ↔ SlalomPropertyIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  refine exists_congr fun D ↦ and_congr_right fun hD ↦ and_congr_right fun _ ↦
    and_congr (forall_congr' fun S ↦ imp_congr_right fun hS ↦ and_congr ?_ ?_)
      (forall_congr' fun f ↦ ?_)
  · exact forall_congr' fun z ↦ imp_congr_right fun _ ↦ ZFSet.mem_prod.symm
  · refine forall_congr' fun n ↦ imp_congr_right fun hn ↦ ?_
    have hnM : n ∈ M := trans hw hn
    have hs : ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ S) ZFSet.omega ∈ M := by
      have hSM : S ∈ M := trans hD hS
      exact sep_mem_of_definable (by zfdef) hw
    constructor
    · rintro ⟨s, hsM, _, -, hsx, rfl, hi⟩
      obtain rfl : s = ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ S) ZFSet.omega := by
        ext x
        rw [ZFSet.mem_sep]
        exact ⟨fun hx ↦ (hsx x (trans hsM hx)).mp hx, fun hx ↦ (hsx x (trans hw hx.1)).mpr hx⟩
      exact hi
    · exact fun hi ↦ ⟨_, hs, _, insert_mem hnM hnM, fun x _ ↦ ZFSet.mem_sep, rfl, hi⟩
  · rw [mem_omegaFunsIn, and_imp]
    refine imp_congr_right fun hf ↦ imp_congr_right fun _ ↦ exists_congr fun S ↦
      and_congr_right fun _ ↦ exists_congr fun N ↦ and_congr_right fun _ ↦
      forall_congr' fun n ↦ imp_congr_right fun hn ↦ imp_congr_right fun _ ↦ ?_
    exact ex_eq_iff (P := fun v ↦ ZFSet.pair n v ∈ S) (apply_mem hf (trans hw hn))

/-- A closed sentence expresses the slalom property in each transitive model. -/
theorem SlalomPropertyIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SlalomPropertyIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 slalomAt_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans (slalomAt_iff M)⟩

/-! ### Lindelöf cones -/

private def ConesAt (T : Set ZFSet.{u}) (a w : ZFSet.{u}) : Prop :=
  ∃ Y ∈ T, (∀ y ∈ Y, y ⊆ a ∧ HasInjectionIn T y w) ∧
    (∀ z ∈ T, z ⊆ a → (∀ s ∈ T, (s ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T s n) →
      ∃ y ∈ Y, ∀ b ∈ s, b ∈ y ↔ b ∈ z) → z ∈ Y) ∧
    (∀ b ∈ a, ∃ y ∈ Y, b ∈ y) ∧ (∀ b ∈ a, ∀ c ∈ a, b ≠ c → ∃ y ∈ Y, ¬(b ∈ y ↔ c ∈ y)) ∧
    ∀ U ∈ T, (∀ x ∈ U, ∃ s ∈ T, ∃ t ∈ T, x = ZFSet.pair s t ∧
      (s ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T s n) ∧ t ⊆ a ∧ ∃ n ∈ w, HasInjectionIn T t n) →
      ∃ V ∈ T, V ⊆ U ∧ HasInjectionIn T V w ∧ ∀ y ∈ Y, ∀ s ∈ T, ∀ t ∈ T, ZFSet.pair s t ∈ U →
        s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ T, ∃ t' ∈ T, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y

private theorem finitePart_def (s a w : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ρ s ⊆ ρ a ∧ ∃ n ∈ ρ w, HasInjectionIn T (ρ s) n) :=
  (subset s a).toPureFormula.and (PureFormula.bex w (PureFormula.hasInjectionIn (s + 1) 0))

private theorem lindelof_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ∀ U ∈ T, (∀ x ∈ U, ∃ s ∈ T, ∃ t ∈ T, x = ZFSet.pair s t ∧
      (s ⊆ ρ 1 ∧ ∃ n ∈ ρ 2, HasInjectionIn T s n) ∧ t ⊆ ρ 1 ∧ ∃ n ∈ ρ 2, HasInjectionIn T t n) →
      ∃ V ∈ T, V ⊆ U ∧ HasInjectionIn T V (ρ 2) ∧ ∀ y ∈ ρ 0, ∀ s ∈ T, ∀ t ∈ T,
        ZFSet.pair s t ∈ U → s ⊆ y → (∀ b ∈ t, b ∉ y) →
          ∃ s' ∈ T, ∃ t' ∈ T, ZFSet.pair s' t' ∈ V ∧ s' ⊆ y ∧ ∀ b ∈ t', b ∉ y) :=
  PureFormula.all (.imp
    (PureFormula.ball 0 (PureFormula.ex (PureFormula.ex ((isPair 1 0 2).toPureFormula.and
      ((finitePart_def 1 5 6).and (finitePart_def 0 5 6))))))
    (PureFormula.ex ((subset 0 1).toPureFormula.and ((PureFormula.hasInjectionIn 0 4).and
      (PureFormula.ball 2 (PureFormula.all (PureFormula.all
        ((pair_mem 1 0 4).toPureFormula.imp ((subset 1 2).toPureFormula.imp
          ((ball 0 (mem 0 3).not).toPureFormula.imp (PureFormula.ex (PureFormula.ex
            ((pair_mem 1 0 5).and ((subset 1 4).and
              (ball 0 (mem 0 5).not))).toPureFormula))))))))))))

private theorem conesAt_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ConesAt T (ρ 0) (ρ 1)) :=
  PureFormula.ex
    ((PureFormula.ball 0 ((subset 0 2).toPureFormula.and (PureFormula.hasInjectionIn 0 3))).and
    ((PureFormula.all ((subset 0 2).toPureFormula.imp (.imp
      (PureFormula.all ((finitePart_def 0 3 4).imp
        (bex 2 (ball 1 ((mem 0 1).iff (mem 0 3)))).toPureFormula)) (mem 0 1).toPureFormula))).and
    ((ball 1 (bex 1 (mem 1 0))).toPureFormula.and
    ((ball 1 (ball 2 ((eq 1 0).not.imp
      (bex 2 ((mem 2 0).iff (mem 1 0)).not)))).toPureFormula.and lindelof_def))))

/-- A closed sentence expresses the principle of Lindelöf cones in each transitive model. -/
theorem LindelofConesIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LindelofConesIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 conesAt_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-! ### Ladder uniformisation -/

private def ClubAt (a C : ZFSet.{u}) : Prop :=
  C ⊆ a ∧ (∀ α ∈ a, ∃ β ∈ C, α ∈ β) ∧
    ∀ α ∈ a, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C

private theorem clubAt_def (a C : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ClubAt (ρ a) (ρ C)) :=
  (subset C a).and ((ball a (bex (C + 1) (mem 1 0))).and
    (ball a ((isEmpty 0).not.imp ((ball 0 (bex (C + 2) ((mem 1 0).and (mem 0 2)))).imp
      (mem 0 (C + 1))))))

private def LadderAt (T : Set ZFSet.{u}) (w d L : ZFSet.{u}) : Prop :=
  IsLimitOrdinal d ∧ ZFSet.IsFunc w d L ∧
    (∀ n ∈ w, ∃ x ∈ T, x = apply L n ∧ ∃ m ∈ T, m = insert n n ∧ ∃ y ∈ T, y = apply L m ∧ x ∈ y) ∧
    ∀ β ∈ d, ∃ n ∈ w, ∃ x ∈ T, x = apply L n ∧ β ∈ x

private theorem ladderAt_def (w d L : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ LadderAt T (ρ w) (ρ d) (ρ L)) :=
  (isLimitOrdinal d).toPureFormula.and ((isFunc w d L).toPureFormula.and
    ((PureFormula.ball w (PureFormula.ex ((PureFormula.isApply (L + 2) 1 0).and
      (PureFormula.ex ((isSucc 2 0).toPureFormula.and (PureFormula.ex
        ((PureFormula.isApply (L + 4) 1 0).and (mem 2 0).toPureFormula))))))).and
    (PureFormula.ball d (PureFormula.bex (w + 1) (PureFormula.ex
      ((PureFormula.isApply (L + 3) 1 0).and (mem 2 0).toPureFormula))))))

private theorem ladderAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {d L : ZFSet.{u}}
    (hL : L ∈ M) : LadderAt M ZFSet.omega d L ↔ IsLadder d L := by
  have hw {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ M := trans omega_mem hn
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr
    (forall_congr' fun n ↦ imp_congr_right fun hn ↦ ?_)
    (forall_congr' fun β ↦ imp_congr_right fun _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_)
  · have hs := insert_mem (hw hn) (hw hn)
    rw [ex_eq_iff (apply_mem hL (hw hn)), ex_eq_iff hs, ex_eq_iff (apply_mem hL hs)]
  · rw [ex_eq_iff (apply_mem hL (hw hn))]

private def AgreeAt (T : Set ZFSet.{u}) (w h F u d : ZFSet.{u}) : Prop :=
  ∃ N ∈ w, ∀ n ∈ w, N ⊆ n → ∃ L ∈ T, L = apply h d ∧ ∃ x ∈ T, x = apply L n ∧
    ∃ g ∈ T, g = apply F d ∧ ∃ v ∈ T, v = apply u x ∧ v = apply g n

private theorem agreeAt_def (w h F u d : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    AgreeAt T (ρ w) (ρ h) (ρ F) (ρ u) (ρ d)) :=
  PureFormula.bex w (PureFormula.ball (w + 1) ((subset 1 0).toPureFormula.imp
    (PureFormula.ex ((PureFormula.isApply (h + 3) (d + 3) 0).and
      (PureFormula.ex ((PureFormula.isApply 1 2 0).and
        (PureFormula.ex ((PureFormula.isApply (F + 5) (d + 5) 0).and
          (PureFormula.ex ((PureFormula.isApply (u + 6) 2 0).and
            (PureFormula.isApply 1 4 0)))))))))))

private def UniformAt (T : Set ZFSet.{u}) (a w : ZFSet.{u}) : Prop :=
  ∃ E ∈ T, ∃ h ∈ T, (E ⊆ a ∧ ∀ C ∈ T, ClubAt a C → ∃ α ∈ E, α ∈ C) ∧
    (∀ d ∈ E, ∃ L ∈ T, L = apply h d ∧ LadderAt T w d L) ∧
    ∀ F ∈ T, (∀ d ∈ E, ∃ g ∈ T, g = apply F d ∧ ZFSet.IsFunc w w g) →
      ∃ u ∈ T, ZFSet.IsFunc a w u ∧ ∀ d ∈ E, AgreeAt T w h F u d

private theorem uniformAt_def :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ UniformAt T (ρ 0) (ρ 1)) :=
  PureFormula.ex (PureFormula.ex
    (((subset 1 2).toPureFormula.and
      (PureFormula.all ((clubAt_def 3 0).imp (bex 2 (mem 0 1))).toPureFormula)).and
    ((PureFormula.ball 1 (PureFormula.ex ((PureFormula.isApply 2 1 0).and
      (ladderAt_def 5 1 0)))).and
    (PureFormula.all (.imp (PureFormula.ball 2 (PureFormula.ex ((PureFormula.isApply 2 1 0).and
      (isFunc 6 6 0).toPureFormula))) (PureFormula.ex ((isFunc 4 5 0).toPureFormula.and
        (PureFormula.ball 3 (agreeAt_def 6 3 2 1 0)))))))))

private theorem uniformAt_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    UniformAt M (aleph1In M) ZFSet.omega ↔ LadderUniformisationIn M := by
  have hw {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : n ∈ M := trans omega_mem hn
  refine exists_congr fun E ↦ and_congr_right fun hE ↦ exists_congr fun h ↦
    and_congr_right fun hh ↦ and_congr Iff.rfl (and_congr
      (forall_congr' fun d ↦ imp_congr_right fun hd ↦ ?_)
      (forall_congr' fun F ↦ imp_congr_right fun hF ↦ imp_congr
        (forall_congr' fun d ↦ imp_congr_right fun hd ↦ ?_)
        (exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦
          forall_congr' fun d ↦ imp_congr_right fun hd ↦ exists_congr fun N ↦
          and_congr_right fun _ ↦ forall_congr' fun n ↦ imp_congr_right fun hn ↦
          imp_congr_right fun _ ↦ ?_)))
  · have hL := apply_mem hh (trans hE hd)
    rw [ex_eq_iff hL, ladderAt_iff hL]
  · rw [ex_eq_iff (apply_mem hF (trans hE hd))]
  · have hL := apply_mem hh (trans hE hd)
    have hx := apply_mem hL (hw hn)
    rw [ex_eq_iff hL, ex_eq_iff hx, ex_eq_iff (apply_mem hF (trans hE hd)),
      ex_eq_iff (apply_mem hu hx)]

/-- A closed sentence expresses ladder uniformisation in each transitive model. -/
theorem LadderUniformisationIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LadderUniformisationIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 uniformAt_def
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans (uniformAt_iff M)⟩

end TopologyByExample.Forcing
