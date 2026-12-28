/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.CompleteEmbedding

/-!
# Products of forcing posets

The product of two forcing posets with the complete embeddings of its factors. A generic filter on
the product is the product of generic filters on the factors.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The product forcing poset `P × Q` inside `M`, with coordinatewise order and top `(1_P, 1_Q)`. -/
def prodPoset (P Q : ForcingPoset M) : ForcingPoset M where
  P := ZFSet.prod P.P Q.P
  le := ZFSet.sep (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
      pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod P.P Q.P))
  one := ZFSet.pair P.one Q.one
  P_mem := TransitiveModel.prod_mem P.P_mem Q.P_mem
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        (∃ u ∈ M, u = ZFSet.pair p₁ q₁ ∧ ∃ v ∈ M, v = ZFSet.pair p₂ q₂ ∧ pr = ZFSet.pair u v) ∧
        P.Le p₁ p₂ ∧ Q.Le q₁ q₂) :=
      DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.P_mem
          ((DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
              (Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable)))).and
            ((P.delta0_le 3 1).toDefinable.and (Q.delta0_le 2 0).toDefinable)))))
    have hP' : Definable1 M (fun pr => ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p₁ => and_congr_right fun hp₁ =>
        exists_congr fun q₁ => and_congr_right fun hq₁ =>
        exists_congr fun p₂ => and_congr_right fun hp₂ =>
        exists_congr fun q₂ => and_congr_right fun hq₂ => and_congr_left fun _ => ?_
      exact ⟨fun ⟨u, _, hu, v, _, hv, hpr⟩ => hu ▸ hv ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp₁) (hTrans Q.P_mem hq₁), rfl,
         _, TransitiveModel.pair_mem (hTrans P.P_mem hp₂) (hTrans Q.P_mem hq₂), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem P.P_mem Q.P_mem)
        (TransitiveModel.prod_mem P.P_mem Q.P_mem))
  one_mem := TransitiveModel.pair_mem P.one_mem Q.one_mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
      p, hp, q, hq, p, hp, q, hq, rfl, P.le_refl p hp, Q.le_refl q hq⟩
  le_trans := fun x y z hxy hyz => by
    obtain ⟨_, p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, hp1, hP1, hQ1⟩ := ZFSet.mem_sep.mp hxy
    obtain ⟨_, p₂', _, q₂', _, p₃, hp₃, q₃, hq₃, hp2, hP2, hQ2⟩ := ZFSet.mem_sep.mp hyz
    obtain ⟨rfl, hy1⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hy2, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hy1.symm.trans hy2)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₃, hq₃⟩⟩,
      p₁, hp₁, q₁, hq₁, p₃, hp₃, q₃, hq₃, rfl, hP1.trans hP2, hQ1.trans hQ2⟩
  le_one := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩,
      p, hp, q, hq, P.one, P.one_mem_P, Q.one, Q.one_mem_P, rfl, P.le_one p hp, Q.le_one q hq⟩

theorem prodPoset_le_iff {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (prodPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (prodPoset P Q).le ↔ _
  simp only [prodPoset, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, a₁, _, b₁, _, a₂, _, b₂, _, hp, hP, hQ⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hP, hQ⟩
  · rintro ⟨hP, hQ⟩
    exact ⟨⟨⟨hP.mem_left, hQ.mem_left⟩, hP.mem_right, hQ.mem_right⟩,
      p₁, hP.mem_left, q₁, hQ.mem_left, p₂, hP.mem_right, q₂, hQ.mem_right, rfl, hP, hQ⟩

/-- `prodPoset_le_iff`, with the four conditions among the conclusions. -/
theorem prodPoset_le_iff_mem {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (prodPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ :=
  prodPoset_le_iff.trans ⟨fun ⟨hP, hQ⟩ ↦
    ⟨hP.mem_left, hQ.mem_left, hP.mem_right, hQ.mem_right, hP, hQ⟩, fun h ↦ h.2.2.2.2⟩

theorem prodPoset_compat_iff {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}}
    (hp₁ : p₁ ∈ P.P) (hq₁ : q₁ ∈ Q.P) (hp₂ : p₂ ∈ P.P) (hq₂ : q₂ ∈ Q.P) :
    (prodPoset P Q).Compat (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      P.Compat p₁ p₂ ∧ Q.Compat q₁ q₂ := by
  constructor
  · rintro ⟨w, hwP, h1, h2⟩
    obtain ⟨u, huP, v, hvQ, rfl⟩ := ZFSet.mem_prod.mp hwP
    obtain ⟨_, _, _, _, hu1, hv1⟩ := prodPoset_le_iff_mem.mp h1
    obtain ⟨_, _, _, _, hu2, hv2⟩ := prodPoset_le_iff_mem.mp h2
    exact ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
  · rintro ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
    exact ⟨ZFSet.pair u v, ZFSet.pair_mem_prod.mpr ⟨huP, hvQ⟩,
      prodPoset_le_iff_mem.mpr ⟨huP, hvQ, hp₁, hq₁, hu1, hv1⟩,
      prodPoset_le_iff_mem.mpr ⟨huP, hvQ, hp₂, hq₂, hu2, hv2⟩⟩

/-- Left canonical complete embedding `p ↦ (p, 1_Q)` from `P` into `P × Q`. -/
def prodInl (P Q : ForcingPoset M) : CompleteEmbedding P (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
    (ZFSet.prod P.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ p ∈ P.P, ∃ u ∈ M, u = ZFSet.pair p Q.one ∧
        pr = ZFSet.pair p u) :=
      (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 2 0 1).spec Q.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun p => and_congr_right fun hp => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem (hTrans P.P_mem hp) Q.one_mem, rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem P.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    refine ⟨ZFSet.pair p Q.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, p', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P, pr = ZFSet.pair p (ZFSet.pair p Q.one))
        (ZFSet.prod P.P (prodPoset P Q).P)) := by
      refine ⟨fun x hx => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨_, p, _, rfl⟩ := ZFSet.mem_sep.mp hx; exact ⟨p, ZFSet.pair p Q.one, rfl⟩
      · obtain ⟨_, p₁, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
        obtain ⟨_, p₂, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨P.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, P.one, P.one_mem_P, rfl⟩)
  mono := fun p₁ hp₁ p₂ hp₂ hle => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    rw [happ p₁ hp₁, happ p₂ hp₂, prodPoset_le_iff]
    exact ⟨hle, Q.le_refl Q.one Q.one_mem_P⟩
  incompat := fun p₁ hp₁ p₂ hp₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ p ∈ P.P, apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p =
        ZFSet.pair p Q.one := fun p hp => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩)
    obtain ⟨rp, hrp, rq, _, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ p₁ hp₁, prodPoset_le_iff] at hr1
    rw [happ p₂ hp₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rp, hrp, hr1.1, hr2.1⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨p, hp, fun p' hp' hp'p => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ p ∈ P.P,
        pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) p' =
        ZFSet.pair p' Q.one := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ p ∈ P.P,
          pr = ZFSet.pair p (ZFSet.pair p Q.one)) (ZFSet.prod P.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair a Q.one, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hp', ZFSet.pair_mem_prod.mpr ⟨hp', Q.one_mem_P⟩⟩, p', hp', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p' q, ZFSet.pair_mem_prod.mpr ⟨hp', hq⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p' hp', Q.le_one q hq⟩,
      prodPoset_le_iff.mpr ⟨hp'p, Q.le_refl q hq⟩⟩

/-- Right canonical complete embedding `q ↦ (1_P, q)` from `Q` into `P × Q`. -/
def prodInr (P Q : ForcingPoset M) : CompleteEmbedding Q (prodPoset P Q) where
  fn := ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
    (ZFSet.prod Q.P (prodPoset P Q).P)
  fn_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hP : Definable1 M (fun pr => ∃ q ∈ Q.P, ∃ u ∈ M, u = ZFSet.pair P.one q ∧
        pr = ZFSet.pair q u) :=
      (DefinablePred.bex_const hTrans Q.P_mem
        (DefinablePred.ex (((Delta0Pred.isPair hTrans hNe 0 2 1).spec P.one_mem).toDefinable.and
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q)) := by
      refine hP.of_iff fun ρ _ => exists_congr fun q => and_congr_right fun hq => ?_
      exact ⟨fun ⟨u, _, hu, hpr⟩ => hu ▸ hpr, fun hpr =>
        ⟨_, TransitiveModel.pair_mem P.one_mem (hTrans Q.P_mem hq), rfl, hpr⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem Q.P_mem (prodPoset P Q).P_mem)
  isFunc := by
    refine ⟨ZFSet.sep_subset, fun q hq => ?_⟩
    refine ⟨ZFSet.pair P.one q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩, fun y hy => ?_⟩
    obtain ⟨_, q', _, hpair⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair; rfl
  map_one := by
    have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P, pr = ZFSet.pair q (ZFSet.pair P.one q))
        (ZFSet.prod Q.P (prodPoset P Q).P)) :=
      ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
       fun _ _ _ h₁ h₂ => by
         obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
         obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
    exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨Q.one_mem_P, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩, Q.one, Q.one_mem_P, rfl⟩)
  mono := fun q₁ hq₁ q₂ hq₂ hle => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    rw [happ q₁ hq₁, happ q₂ hq₂, prodPoset_le_iff]
    exact ⟨P.le_refl P.one P.one_mem_P, hle⟩
  incompat := fun q₁ hq₁ q₂ hq₂ hinc ⟨r, hr, hr1, hr2⟩ => by
    have happ : ∀ q ∈ Q.P, apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q =
        ZFSet.pair P.one q := fun q hq => by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩)
    obtain ⟨rp, _, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp hr
    rw [happ q₁ hq₁, prodPoset_le_iff] at hr1
    rw [happ q₂ hq₂, prodPoset_le_iff] at hr2
    exact hinc ⟨rq, hrq, hr1.2, hr2.2⟩
  reduction := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨q, hq, fun q' hq' hq'q => ?_⟩
    have happ : apply (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
        pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) q' =
        ZFSet.pair P.one q' := by
      have hfn : IsFunction (ZFSet.sep (fun pr => ∃ q ∈ Q.P,
          pr = ZFSet.pair q (ZFSet.pair P.one q)) (ZFSet.prod Q.P (prodPoset P Q).P)) :=
        ⟨fun _ hx => let ⟨_, a, _, h⟩ := ZFSet.mem_sep.mp hx; ⟨a, ZFSet.pair P.one a, h⟩,
         fun _ _ _ h₁ h₂ => by
           obtain ⟨_, _, _, hp₁⟩ := ZFSet.mem_sep.mp h₁
           obtain ⟨_, _, _, hp₂⟩ := ZFSet.mem_sep.mp h₂
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₁
           obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp₂; rfl⟩
      exact apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hq', ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq'⟩⟩, q', hq', rfl⟩)
    rw [happ]
    exact ⟨ZFSet.pair p q', ZFSet.pair_mem_prod.mpr ⟨hp, hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q' hq'⟩,
      prodPoset_le_iff.mpr ⟨P.le_refl p hp, hq'q⟩⟩

/-- Every `M`-generic filter `G` on `P × Q` splits into `M`-generic filters `G₁` on `P` and `G₂`
on `Q` with `(p, q) ∈ G ↔ p ∈ G₁ ∧ q ∈ G₂`. -/
theorem prod_generic_split {P Q : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric (prodPoset P Q) G) :
    IsGeneric P ((prodInl P Q).preimage G) ∧ IsGeneric Q ((prodInr P Q).preimage G) ∧
      ∀ p q, ZFSet.pair p q ∈ G ↔
        p ∈ (prodInl P Q).preimage G ∧ q ∈ (prodInr P Q).preimage G := by
  have h1 := (prodInl P Q).preimage_isGeneric hG
  have h2 := (prodInr P Q).preimage_isGeneric hG
  have happL : ∀ p ∈ P.P, apply (prodInl P Q).fn p = ZFSet.pair p Q.one := fun p hp => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInl P Q).isFunc) ?_
    dsimp only [prodInl]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩⟩, p, hp, rfl⟩
  have happR : ∀ q ∈ Q.P, apply (prodInr P Q).fn q = ZFSet.pair P.one q := fun q hq => by
    refine apply_eq_of_mem (isFunction_of_isFunc (prodInr P Q).isFunc) ?_
    dsimp only [prodInr]
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩⟩, q, hq, rfl⟩
  refine ⟨h1, h2, fun p q => ?_⟩
  constructor
  · intro hpq
    obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp (hG.subset hpq)
    refine ⟨⟨hp, ?_⟩, ⟨hq, ?_⟩⟩
    · rw [happL p hp]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp, Q.one_mem_P⟩)
        (prodPoset_le_iff.mpr ⟨P.le_refl p hp, Q.le_one q hq⟩)
    · rw [happR q hq]
      exact hG.upward hpq (ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hq⟩)
        (prodPoset_le_iff.mpr ⟨P.le_one p hp, Q.le_refl q hq⟩)
  · rintro ⟨⟨hp, hpG⟩, ⟨hq, hqG⟩⟩
    rw [happL p hp] at hpG
    rw [happR q hq] at hqG
    obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hpG hqG
    obtain ⟨rp, hrp, rq, hrq, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hrG)
    rw [prodPoset_le_iff] at hr1 hr2
    exact hG.upward hrG (ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩)
      (prodPoset_le_iff.mpr ⟨hr1.1, hr2.2⟩)

end TopologyByExample.Forcing
