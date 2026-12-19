/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.AgreementIn
import TopologyByExample.Forcing.Layer007

/-!
# A first-order sentence for sparse agreement

Bind ω, the first uncountable ordinal and the set of functions from ω
to itself by their internal characterisations. Tests involving evaluation
can then be written entirely with bounded quantifiers over the graphs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.SparseAgreementIn

open PureDelta0

private def SmallAt (w x : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ v ∈ w, ZFSet.pair i v ∈ x → v ⊆ i

private def MatchAt (w x y i : ZFSet.{u}) : Prop :=
  ∀ v ∈ w, ZFSet.pair i v ∈ x → ZFSet.pair i v ∈ y

private def DiffAt (w X x y : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ t ∈ X, ∀ u ∈ X, MatchAt w t x k → MatchAt w u y k →
    ∀ i ∈ w, k ⊆ i → ¬ MatchAt w t u i

private def AvoidAt (w x f g : ZFSet.{u}) : Prop :=
  ∃ N ∈ w, ∀ n ∈ w, N ⊆ n → ∀ i ∈ w, ZFSet.pair n i ∈ f →
    ∀ v ∈ w, ZFSet.pair i v ∈ x → ZFSet.pair n v ∉ g

private theorem small_def (w x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ SmallAt (ρ w) (ρ x)) :=
  ball w (ball (w + 1) ((pair_mem 1 0 (x + 2)).imp (subset 0 1)))

private theorem match_def (w x y i : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MatchAt (ρ w) (ρ x) (ρ y) (ρ i)) :=
  ball w ((pair_mem (i + 1) 0 (x + 1)).imp (pair_mem (i + 1) 0 (y + 1)))

private theorem diff_def (w X x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ DiffAt (ρ w) (ρ X) (ρ x) (ρ y)) :=
  bex w (ball (X + 1) (ball (X + 2) ((match_def (w + 3) 1 (x + 3) 2).imp
    ((match_def (w + 3) 0 (y + 3) 2).imp
      (ball (w + 3) ((subset 3 0).imp (match_def (w + 4) 2 1 0).not))))))

private theorem avoid_def (w x f g : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ AvoidAt (ρ w) (ρ x) (ρ f) (ρ g)) :=
  bex w (ball (w + 1) ((subset 1 0).imp (ball (w + 2)
    ((pair_mem 1 0 (f + 3)).imp (ball (w + 3)
      ((pair_mem 1 0 (x + 4)).imp (pair_mem 2 0 (g + 4)).not))))))

private theorem injection_def (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

private theorem hasInjection_def (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (injection_def (a + 1) (b + 1) 0).toPureFormula

private def AlephAt (T : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal a ∧ ¬ HasInjectionIn T a w ∧ ∀ b ∈ a, HasInjectionIn T b w

private theorem aleph_def (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ AlephAt T (ρ w) (ρ a)) :=
  (isOrdinal a).toPureFormula.and ((hasInjection_def a w).not.and
    (PureFormula.ball a (hasInjection_def 0 (w + 1))))

private def FunsAt (T : Set ZFSet.{u}) (w W : ZFSet.{u}) : Prop :=
  ∀ f ∈ T, f ∈ W ↔ ZFSet.IsFunc w w f

private theorem funs_def (w W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FunsAt T (ρ w) (ρ W)) :=
  PureFormula.all ((mem 0 (W + 1)).iff (isFunc (w + 1) (w + 1) 0)).toPureFormula

private def ConclusionAt (T : Set ZFSet.{u}) (w W X : ZFSet.{u}) : Prop :=
  ∃ f ∈ W, ∀ g ∈ W, ∃ C ∈ T, HasInjectionIn T C w ∧
    ∀ x ∈ X, x ∉ C → AvoidAt w x f g

private theorem conclusion_def (w W X : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ConclusionAt T (ρ w) (ρ W) (ρ X)) :=
  PureFormula.bex W (PureFormula.ball (W + 1) (PureFormula.ex
    ((hasInjection_def 0 (w + 3)).and (ball (X + 3)
      ((mem 0 1).not.imp (avoid_def (w + 4) 0 3 2))).toPureFormula)))

private def BodyAt (T : Set ZFSet.{u}) (w a W : ZFSet.{u}) : Prop :=
  ∀ X ∈ T, X ⊆ W → HasInjectionIn T X a → (∀ x ∈ X, SmallAt w x) →
    (∀ x ∈ X, ∀ y ∈ X, x ≠ y → DiffAt w X x y) → ConclusionAt T w W X

private theorem body_def (w a W : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ BodyAt T (ρ w) (ρ a) (ρ W)) :=
  PureFormula.all ((subset 0 (W + 1)).toPureFormula.imp
    ((hasInjection_def 0 (a + 1)).imp
      ((ball 0 (small_def (w + 2) 0)).toPureFormula.imp
        ((ball 0 (ball 1 ((eq 1 0).not.imp (diff_def (w + 3) 2 1 0)))).toPureFormula.imp
          (conclusion_def (w + 1) (W + 1) 0)))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ a ∈ T, AlephAt T w a ∧ ∃ W ∈ T,
    FunsAt T w W ∧ BodyAt T w a W

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((aleph_def 1 0).and (PureFormula.ex ((funs_def 2 0).and
      (body_def 2 1 0))))))

private theorem output_iff {x i w : ZFSet.{u}} (hx : ZFSet.IsFunc w w x) (hi : i ∈ w)
    (P : ZFSet.{u} → Prop) :
    (∀ v ∈ w, ZFSet.pair i v ∈ x → P v) ↔ P (apply x i) := by
  refine ⟨fun h ↦ h _ (apply_mem_codomain hx hi) ?_, fun h v _ hv ↦ ?_⟩
  · exact pair_apply_mem (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hi)
  · exact (apply_eq_of_mem (isFunction_of_isFunc hx) hv) ▸ h

private theorem not_pair_iff {x i w : ZFSet.{u}} (hx : ZFSet.IsFunc w w x) (hi : i ∈ w)
    (v : ZFSet.{u}) : ZFSet.pair i v ∉ x ↔ v ≠ apply x i := by
  refine ⟨fun h he ↦ h ?_, fun h h' ↦ h (apply_eq_of_mem (isFunction_of_isFunc hx) h').symm⟩
  rw [he]
  exact pair_apply_mem (isFunction_of_isFunc hx) ((dom_eq_of_isFunc hx).symm ▸ hi)

private theorem small_iff {w x : ZFSet.{u}} (hx : ZFSet.IsFunc w w x) :
    SmallAt w x ↔ ∀ i ∈ w, apply x i ⊆ i :=
  forall_congr' fun _ ↦ imp_congr_right fun hi ↦ output_iff hx hi (fun v ↦ v ⊆ _)

private theorem match_iff {w x y i : ZFSet.{u}} (hx : ZFSet.IsFunc w w x)
    (hy : ZFSet.IsFunc w w y) (hi : i ∈ w) :
    MatchAt w x y i ↔ apply x i = apply y i :=
  (output_iff hx hi (fun v ↦ ZFSet.pair i v ∈ y)).trans
    (not_iff_not.mp (not_pair_iff hy hi _))

private theorem diff_iff {w X x y : ZFSet.{u}} (hX : ∀ t ∈ X, ZFSet.IsFunc w w t)
    (hx : x ∈ X) (hy : y ∈ X) :
    DiffAt w X x y ↔ ∃ k ∈ w, ∀ t ∈ X, ∀ u ∈ X, apply t k = apply x k →
      apply u k = apply y k → ∀ i ∈ w, k ⊆ i → apply t i ≠ apply u i := by
  refine exists_congr fun k ↦ and_congr_right fun hk ↦ forall_congr' fun t ↦
    imp_congr_right fun ht ↦ forall_congr' fun u ↦ imp_congr_right fun hu ↦
    imp_congr (match_iff (hX _ ht) (hX _ hx) hk)
      (imp_congr (match_iff (hX _ hu) (hX _ hy) hk) ?_)
  exact forall_congr' fun i ↦ imp_congr_right fun hi ↦ imp_congr_right fun _ ↦
    not_congr (match_iff (hX _ ht) (hX _ hu) hi)

private theorem avoid_iff {w x f g : ZFSet.{u}} (hx : ZFSet.IsFunc w w x)
    (hf : ZFSet.IsFunc w w f) (hg : ZFSet.IsFunc w w g) :
    AvoidAt w x f g ↔ ∃ N ∈ w, ∀ n ∈ w, N ⊆ n → apply x (apply f n) ≠ apply g n := by
  refine exists_congr fun N ↦ and_congr_right fun _ ↦ forall_congr' fun n ↦
    imp_congr_right fun hn ↦ imp_congr_right fun _ ↦ ?_
  refine (output_iff hf hn (fun i ↦ ∀ v ∈ w, ZFSet.pair i v ∈ x → ZFSet.pair n v ∉ g)).trans ?_
  exact (output_iff hx (apply_mem_codomain hf hn) (fun v ↦ ZFSet.pair n v ∉ g)).trans
    (not_pair_iff hg hn _)

open TransitiveModel

private theorem body_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    BodyAt M ZFSet.omega (aleph1In M) (omegaFunsIn M) ↔ SparseAgreementIn M := by
  refine forall_congr' fun X ↦ imp_congr_right fun _ ↦ imp_congr_right fun hX ↦
    imp_congr_right fun _ ↦ imp_congr ?_ (imp_congr ?_ ?_)
  · exact forall_congr' fun x ↦ imp_congr_right fun hx ↦
      small_iff (mem_omegaFunsIn.mp (hX hx)).2
  · exact forall_congr' fun x ↦ imp_congr_right fun hx ↦ forall_congr' fun y ↦
      imp_congr_right fun hy ↦ imp_congr_right fun _ ↦
        diff_iff (fun _ ht ↦ (mem_omegaFunsIn.mp (hX ht)).2) hx hy
  · refine exists_congr fun f ↦ and_congr_right fun hf ↦ forall_congr' fun g ↦
      imp_congr_right fun hg ↦ exists_congr fun C ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ forall_congr' fun x ↦ imp_congr_right fun hx ↦
      imp_congr_right fun _ ↦ ?_
    exact avoid_iff (mem_omegaFunsIn.mp (hX hx)).2
      (mem_omegaFunsIn.mp hf).2 (mem_omegaFunsIn.mp hg).2

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ SparseAgreementIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  rw [← body_iff]
  constructor
  · rintro ⟨_, _, rfl, a, _, ⟨ha, hn, hm⟩, W, hW, h, hb⟩
    have ea : a = aleph1In M := eq_cardSuccIn_of_char hw ha hn hm
    have eW : W = omegaFunsIn M := by
      ext f
      rw [mem_omegaFunsIn]
      exact ⟨fun hf ↦ ⟨trans hW hf, (h f (trans hW hf)).mp hf⟩,
        fun ⟨hf, hfunc⟩ ↦ (h f hf).mpr hfunc⟩
    exact ea ▸ eW ▸ hb
  · intro hb
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, omegaFunsIn_mem,
      fun _ hf ↦ by rw [mem_omegaFunsIn, and_iff_right hf], hb⟩

/-- A single closed sentence expresses sparse agreement in every transitive model. -/
public theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SparseAgreementIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end TopologyByExample.Forcing.SparseAgreementIn
