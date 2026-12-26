/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementInSyntax
public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Layer007

/-!
# A first-order sentence for the nested-sequence principle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.BorelIn

open PureDelta0 SparseAgreementIn

/-- Members of `X` which match at `j` match at all smaller places. -/
@[expose] public def NestedAt (w X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ w, ∀ j ∈ w, i ⊆ j → MatchAt w x y j → MatchAt w x y i

/-- The value of `x` at the number which `f` assigns to `n` is the value of `g` or of `h` at `n`. -/
@[expose] public def HitAt (w x f g h n : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ZFSet.pair n i ∈ f → ∀ v ∈ w, ZFSet.pair i v ∈ x →
    ZFSet.pair n v ∈ g ∨ ZFSet.pair n v ∈ h

/-- For each `f`, two functions `g` and `h` hit all members of `X` at arbitrarily large numbers. -/
@[expose] public def PredictAt (w W X : ZFSet.{u}) : Prop :=
  ∀ f ∈ W, ∃ g ∈ W, ∃ h ∈ W, ∀ x ∈ X, ∀ N ∈ w, ∃ n ∈ w, N ⊆ n ∧ HitAt w x f g h n

public theorem nested_def (w X : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => NestedAt (ρ w) (ρ X)) :=
  ball X (ball (X + 1) (ball (w + 2) (ball (w + 3) ((subset 1 0).imp
    ((match_def (w + 4) 3 2 0).imp (match_def (w + 4) 3 2 1))))))

public theorem hit_def (w x f g h n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => HitAt (ρ w) (ρ x) (ρ f) (ρ g) (ρ h) (ρ n)) :=
  ball w ((pair_mem (n + 1) 0 (f + 1)).imp (ball (w + 1)
    ((pair_mem 1 0 (x + 2)).imp ((pair_mem (n + 2) 0 (g + 2)).or
      (pair_mem (n + 2) 0 (h + 2))))))

private theorem predict_def (w W X : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => PredictAt (ρ w) (ρ W) (ρ X)) :=
  ball W (bex (W + 1) (bex (W + 2) (ball (X + 3) (ball (w + 4) (bex (w + 5)
    ((subset 1 0).and (hit_def (w + 6) 2 5 4 3 0)))))))

/-- A nested family of size at most `a` of small functions is countable if it can be predicted. -/
@[expose] public def MainAt (T : Set ZFSet.{u}) (w a W : ZFSet.{u}) : Prop :=
  ∀ X ∈ T, X ⊆ W → HasInjectionIn T X a → (∀ x ∈ X, SmallAt w x) →
    NestedAt w X → PredictAt w W X → HasInjectionIn T X w

private theorem main_def (w a W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} => fun ρ => MainAt T (ρ w) (ρ a) (ρ W)) :=
  PureFormula.all ((subset 0 (W + 1)).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (a + 1)).imp
      ((ball 0 (small_def (w + 2) 0)).toPureFormula.imp
        ((nested_def (w + 1) 0).toPureFormula.imp
          ((predict_def (w + 1) (W + 1) 0).toPureFormula.imp
            (PureFormula.hasInjectionIn 0 (w + 1)))))))

/-- The bound on nested families, as a statement about a transitive set `T`. -/
@[expose] public def Bound (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ a ∈ T, PureFormula.AlephAt T w a ∧ ∃ W ∈ T,
    FunsAt T w W ∧ MainAt T w a W

public theorem bound_def : PureFormula (fun T : Set ZFSet.{u} => fun _ => Bound T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and (PureFormula.ex ((funs_def 2 0).and
      (main_def 2 1 0))))))

private theorem hit_iff {w x f g h n : ZFSet.{u}} (hx : ZFSet.IsFunc w w x)
    (hf : ZFSet.IsFunc w w f) (hg : ZFSet.IsFunc w w g) (hh : ZFSet.IsFunc w w h) (hn : n ∈ w) :
    HitAt w x f g h n ↔
      (apply x (apply f n) = apply g n ∨ apply x (apply f n) = apply h n) := by
  let P (v : ZFSet.{u}) := ZFSet.pair n v ∈ g ∨ ZFSet.pair n v ∈ h
  refine (output_iff hf hn (fun i => ∀ v ∈ w, ZFSet.pair i v ∈ x → P v)).trans ?_
  exact (output_iff hx (apply_mem_codomain hf hn) P).trans
    (or_congr (not_iff_not.mp (not_pair_iff hg hn _)) (not_iff_not.mp (not_pair_iff hh hn _)))

private theorem main_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    MainAt M ZFSet.omega (aleph1In M) (omegaFunsIn M) ↔ BorelIn M := by
  refine forall_congr' fun X => imp_congr_right fun _ => imp_congr_right fun hX =>
    imp_congr_right fun _ => imp_congr ?_ (imp_congr ?_ (imp_congr ?_ Iff.rfl))
  · exact forall_congr' fun x => imp_congr_right fun hx =>
      small_iff (mem_omegaFunsIn.mp (hX hx)).2
  · refine forall_congr' fun x => imp_congr_right fun hx => forall_congr' fun y =>
      imp_congr_right fun hy => forall_congr' fun i => imp_congr_right fun hi =>
      forall_congr' fun j => imp_congr_right fun hj => imp_congr_right fun _ => ?_
    have he {k} (hk : k ∈ ZFSet.omega) :=
      match_iff (mem_omegaFunsIn.mp (hX hx)).2 (mem_omegaFunsIn.mp (hX hy)).2 hk
    exact imp_congr (he hj) (he hi)
  · refine forall_congr' fun f => imp_congr_right fun hf => exists_congr fun g =>
      and_congr_right fun hg => exists_congr fun h => and_congr_right fun hh =>
      forall_congr' fun x => imp_congr_right fun hx => forall_congr' fun N =>
      imp_congr_right fun _ => exists_congr fun n => and_congr_right fun hn =>
      and_congr_right fun _ => ?_
    exact hit_iff (mem_omegaFunsIn.mp (hX hx)).2 (mem_omegaFunsIn.mp hf).2
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp hh).2 hn

open TransitiveModel

public theorem bound_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Bound M ↔ BorelIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  rw [← main_iff]
  constructor
  · rintro ⟨_, _, rfl, a, _, ⟨ha, hn, hm⟩, W, hW, h, hb⟩
    have ea : a = aleph1In M := eq_cardSuccIn_of_char hw ha hn hm
    have eW : W = omegaFunsIn M := by
      ext f
      rw [mem_omegaFunsIn]
      exact ⟨fun hf => ⟨trans hW hf, (h f (trans hW hf)).mp hf⟩,
        fun ⟨hf, hfunc⟩ => (h f hf).mpr hfunc⟩
    exact ea ▸ eW ▸ hb
  · intro hb
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb => hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, omegaFunsIn_mem,
      fun _ hf => by rw [mem_omegaFunsIn, and_iff_right hf], hb⟩

/-- A closed sentence uniformly expressing the nested-sequence criterion. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ BorelIn M) := by
  obtain ⟨φ, hφ⟩ := bound_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ => ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Bound M)
    (hφ M trans) (fun _ => ∅) (fun _ => empty_mem M)).trans (bound_iff M)

end TopologyByExample.Forcing.BorelIn
