/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerFinal

/-!
# Uniform `W₀`-code lifting for `Rₙ`-names of Cantor codes

Given a `W₀`-Cantor reading table `f_read` reading a ccc poset `P` at `zₙ`
(`0 < n`) and a single `P`-name `σ_C ∈ M.carrier` that evaluates to a Cantor
code of arity `l > 0` with `HasEval` in every `P`-generic `G`, builds a
**single** `W₀`-Cantor code `C_univ` of arity `n + l` evaluating in `W₀` such
that for **every** `P`-generic `G` satisfying `hf_read G`, every transitive
extension `W' ⊇ M[G]`, and every `y ∈ (2^ω)^l`:
`evalCodeOn W' (n + l) C_univ (concatTuple n l (val G z_name) y) ↔
  evalCodeOn W' l (val G σ_C) y`.

Also provides `positive_of_fiber_pos`, showing that if a `W₀`-code `C_tot` of
arity `n + l` has a positive fiber on `c.X^l` over some `Rₙ`-generic `Gₙ`,
then `eval(C_tot) ∩ c.X^(n + l)` is positive on `c.X^(n + l)` in `W₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

private theorem tag2_ne0_u {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 0 := fun h ↦ by
  have hm := h ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _ from ZFSet.mem_insert _ _)
  exact ZFSet.notMem_empty _ hm

private theorem tag2_ne1_u {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 1 := fun h ↦ by
  have hm : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
  change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm
  have h0 : zfNat.{u} 2 ∈ ({zfNat.{u} 2} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm ▸ h0)

private theorem codeLabel_mem_u {V : Set ZFSet.{u}} [TransitiveModel V] (m : ℕ) :
    codeLabel (zfNat.{u} m) ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem (omega_mem (M := V)) (prod_mem hm (prod_mem omega_mem omega_mem))
  exact union_mem (insert_mem h0 (singleton_mem h1)) (sep_mem_of_definable (by zfdef) hpm)

private theorem evalCodeOn_mono_u {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂] (hsub : W₁ ⊆ W₂)
    {m : ℕ} {C B y : ZFSet.{u}} (hCm : C ∈ W₁)
    (hEv : HasEval W₁ (cantorRealsIn W₁) (zfNat m) C B)
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat m)) :
    evalCodeOn W₁ m C y ↔ evalCodeOn W₂ m C y := by
  obtain ⟨B₂, -, hEv₂⟩ := hasEval_cantor_lift hsub hCm hEv
  exact evalCodeOn_abs hsub hy ⟨B, hasEval_mem_val hEv, hEv⟩ ⟨B₂, hasEval_mem_val hEv₂, hEv₂⟩

/-! ### 1. `TreePoset.Uniform` formula for `IsCodeTree` + flat table -/

private theorem uniform_isSnocSeq_u (t' t m : ℕ) :
    TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ t' = snocSeq (ρ t) (ρ m) := by
  have hpd_dom : Forcing.PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ dom (ρ (t + 2)) :=
    (Forcing.PureDelta0.bex (t + 2) (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
      (Forcing.PureDelta0.isPair 3 0 2)))).of_iff fun ρ ↦ by
      constructor
      · rintro ⟨p, hpt, _, _, y, _, hp⟩; exact mem_dom.mpr ⟨y, hp ▸ hpt⟩
      · intro h
        obtain ⟨y, hy⟩ := mem_dom.mp h
        refine ⟨ZFSet.pair (ρ 0) y, hy, {ρ 0, y}, ?_, y, ?_, rfl⟩
        · unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
  have hdom : TreePoset.Uniform fun _ _ ρ ↦ ρ 0 = dom (ρ (t + 1)) :=
    TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball 0 hpd_dom).and
        (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.ball 0
          (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 1
            (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 1 0 3)
              (Forcing.PureDelta0.mem 1 4))))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, h2⟩
          refine ZFSet.ext fun x ↦ ⟨h1 x, fun hx ↦ ?_⟩
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          have hpair : {x, y} ∈ ZFSet.pair x y := by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          exact h2 _ hy _ hpair x (ZFSet.mem_insert _ _) y
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) rfl
        · rintro he
          refine ⟨fun _ hx ↦ he ▸ hx, fun p hpt _ _ a _ y _ hp ↦ ?_⟩
          dsimp only [envCons_zero, envCons_succ]
          exact he ▸ mem_dom.mpr ⟨y, (hp : p = ZFSet.pair a y) ▸ hpt⟩)
  have hbody : TreePoset.Uniform fun _ _ ρ ↦
      ρ 0 = dom (ρ (t + 1)) ∧ ρ (t' + 1) = insert (ZFSet.pair (ρ 0) (ρ (m + 1))) (ρ (t + 1)) :=
    hdom.and (TreePoset.Uniform.bounded
      (((Forcing.PureDelta0.ball (t' + 1)
          ((Forcing.PureDelta0.mem 0 (t + 2)).or (Forcing.PureDelta0.isPair 1 (m + 2) 0))).and
        ((Forcing.PureDelta0.bex (t' + 1) (Forcing.PureDelta0.isPair 1 (m + 2) 0)).and
          (Forcing.PureDelta0.ball (t + 1) (Forcing.PureDelta0.mem 0 (t' + 2))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨h1, ⟨_, hq, hqp⟩, h2⟩
          change _ = ZFSet.pair (ρ 0) (ρ (m + 1)) at hqp
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (h1 z hz).elim
              (fun h ↦ ZFSet.mem_insert_of_mem _ h)
              (fun hp ↦ by
                change z = ZFSet.pair (ρ 0) (ρ (m + 1)) at hp
                rw [hp]; exact ZFSet.mem_insert _ _),
            fun hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
              (fun he ↦ by rw [he, ← hqp]; exact hq) (h2 z)⟩
        · rintro he
          refine ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp (he ▸ hz)).symm,
            ⟨_, he ▸ ZFSet.mem_insert _ _, rfl⟩, fun z hz ↦ ?_⟩
          change z ∈ ρ (t + 1) at hz; change z ∈ ρ (t' + 1)
          rw [he]; exact ZFSet.mem_insert_of_mem _ hz))
  exact hbody.ex.of_iff fun _ _ ρ hρ ↦
    ⟨fun ⟨x, _, hd, he⟩ ↦ by
        change x = dom (ρ t) at hd
        change ρ t' = insert (ZFSet.pair x (ρ m)) (ρ t) at he
        rw [he, hd]; rfl,
     fun he ↦ ⟨dom (ρ t), dom_mem (hρ t), rfl, by
        change ρ t' = insert (ZFSet.pair (dom (ρ t)) (ρ m)) (ρ t)
        exact he⟩⟩

/-- `TreePoset.Uniform` formula asserting `ρ 4` is the flat table of a valid
`IsCodeTree (ρ 6) (ρ 5) (ρ 0) (ρ 1) (ρ 2) (ρ 3)`.
Indices: `0=C, 1=D, 2=α, 3=r, 4=F, 5=l, 6=κ, 7=CB, 8=FS, 9=ω, 10=n0, 11=n1, 12=n2, 13=CL`. -/
private theorem uniform_isCodeTree_flat :
    TreePoset.Uniform.{u} fun _ _ ρ ↦
      (ρ 0 ⊆ ρ 7 ∧ IsDetCode (ρ 0) ∧ (ρ 2).IsOrdinal ∧ ρ 2 ∈ ρ 6 ∧
        ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 3) ∧ ρ 10 ∈ ρ 1 ∧ ρ 1 ⊆ ρ 8 ∧
        ∀ s ∈ ρ 1,
          (∃ i ∈ ρ 5, ∃ j ∈ ρ 9, ∃ b ∈ ρ 9,
            ZFSet.pair s (ZFSet.pair (ρ 12) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
          (ZFSet.pair s (ρ 10) ∈ ρ 0 ∧ snocSeq s (ρ 10) ∈ ρ 1 ∧
            ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair (snocSeq s (ρ 10)) γ' ∈ ρ 3) ∨
          (ZFSet.pair s (ρ 11) ∈ ρ 0 ∧ ∀ k ∈ ρ 9, snocSeq s k ∈ ρ 1 ∧
            ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair (snocSeq s k) γ' ∈ ρ 3)) ∧
      (∀ p ∈ ρ 4, ∃ s ∈ ρ 1, ∃ lbl ∈ ρ 13, ∃ β ∈ ρ 2,
        p = ZFSet.pair (ZFSet.pair (ρ 10) s) (ZFSet.pair lbl β) ∧
        ZFSet.pair s lbl ∈ ρ 0 ∧ ZFSet.pair s β ∈ ρ 3) ∧
      (∀ s ∈ ρ 1, ∀ lbl ∈ ρ 13, ∀ β ∈ ρ 2,
        ZFSet.pair s lbl ∈ ρ 0 → ZFSet.pair s β ∈ ρ 3 →
        ZFSet.pair (ZFSet.pair (ρ 10) s) (ZFSet.pair lbl β) ∈ ρ 4) := by
  have hmk : ∀ a b : ZFSet.{u}, {a, b} ∈ ZFSet.pair a b := fun a b ↦ by
    unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
  have hmk2 : ∀ a b : ZFSet.{u}, b ∈ ({a, b} : ZFSet.{u}) := fun a b ↦
    ZFSet.mem_insert_of_mem a (ZFSet.mem_singleton.mpr rfl)
  have hu_sub : ∀ a b, TreePoset.Uniform fun _ _ ρ ↦ ρ a ⊆ ρ b := fun a b ↦
    TreePoset.Uniform.bounded (Forcing.PureDelta0.ball a (Forcing.PureDelta0.mem 0 (b + 1)))
  have hu_det : TreePoset.Uniform fun _ _ ρ ↦ IsDetCode (ρ 0) :=
    (TreePoset.Uniform.bounded
      (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 1
        (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 1
          (Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.ball 2
            (Forcing.PureDelta0.ball 2
              (Forcing.PureDelta0.imp
                ((Forcing.PureDelta0.isPair 2 1 6).and (Forcing.PureDelta0.isPair 2 0 5))
                (Forcing.PureDelta0.eq 1 0)))))))))).of_iff fun _ _ ρ _ ↦ by
      constructor
      · intro h s v₁ v₂ h1 h2
        exact h _ h1 _ h2 _ (hmk _ _) _ (hmk _ _) s (ZFSet.mem_insert _ _)
          v₁ (hmk2 _ _) v₂ (hmk2 _ _) ⟨rfl, rfl⟩
      · rintro h p₁ hp₁ p₂ hp₂ _ _ _ _ s _ v₁ _ v₂ _ ⟨he1, he2⟩
        exact h s v₁ v₂ ((he1 : p₁ = ZFSet.pair s v₁) ▸ hp₁)
          ((he2 : p₂ = ZFSet.pair s v₂) ▸ hp₂)
  have hu_isFunc : TreePoset.Uniform fun _ _ ρ ↦ ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 3) := by
    have h1 : TreePoset.Uniform fun _ _ ρ ↦
        ∀ p ∈ ρ 3, ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, p = ZFSet.pair a b :=
      TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 3
        (Forcing.PureDelta0.bex 2 (Forcing.PureDelta0.bex 4
          (Forcing.PureDelta0.isPair 1 0 2))))
    have h2 : TreePoset.Uniform fun _ _ ρ ↦
        ∀ a ∈ ρ 1, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 3 ∧
          ∀ b' ∈ ρ 2, ZFSet.pair a b' ∈ ρ 3 → b' = b :=
      TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 1
        (Forcing.PureDelta0.bex 3
          ((pd0_pair_mem_bt 1 0 5).and
            (Forcing.PureDelta0.ball 4
              (Forcing.PureDelta0.imp (pd0_pair_mem_bt 2 0 6)
                (Forcing.PureDelta0.eq 0 1))))))
    exact (h1.and h2).of_iff fun _ _ ρ _ ↦ by
      constructor
      · rintro ⟨hsub, htot⟩
        refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨a, ha, b, hb, he⟩ := hsub p hp
          rw [(he : p = ZFSet.pair a b)]; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
        · obtain ⟨b, hb, hpair, hu⟩ := htot a ha
          exact ⟨b, hpair, fun b' hpair' ↦ by
            obtain ⟨a', _, b'', hb'', he⟩ := hsub _ hpair'
            exact hu b' ((ZFSet.pair_inj.mp (he : ZFSet.pair a b' = ZFSet.pair a' b'')).2 ▸ hb'')
              hpair'⟩
      · intro hf
        refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩
        · obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ⟨a, ha, b, hb, he⟩
        · obtain ⟨b, hpair, hu⟩ := hf.2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hpair)).2, hpair, fun b' _ hp' ↦ hu b' hp'⟩
  have hu_cyl : TreePoset.Uniform fun _ _ ρ ↦
      ZFSet.pair (ρ 3) (ZFSet.pair (ρ 16) (ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)))) ∈ ρ 4 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.bex 4
      (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
        (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 0
          ((Forcing.PureDelta0.isPair 10 4 6).and
           ((Forcing.PureDelta0.isPair 23 2 4).and
            ((Forcing.PureDelta0.isPair 9 0 2).and
             (Forcing.PureDelta0.isPair 8 7 0)))))))))))).of_iff fun _ _ ρ _ ↦ by
      constructor
      · rintro ⟨_, hp, _, _, p1, _, _, _, p2, _, _, _, p3, _, h0, h1, h2, h3⟩
        dsimp only [envCons_zero, envCons_succ] at h0 h1 h2 h3 hp
        rw [h1, h2, h3] at h0; exact h0 ▸ hp
      · intro hp
        let p3 := ZFSet.pair (ρ 1) (ρ 0); let p2 := ZFSet.pair (ρ 2) p3
        let p1 := ZFSet.pair (ρ 16) p2; let p0 := ZFSet.pair (ρ 3) p1
        exact ⟨p0, hp, {ρ 3, p1}, hmk _ _, p1, hmk2 _ _, {ρ 16, p2}, hmk _ _, p2, hmk2 _ _,
          {ρ 2, p3}, hmk _ _, p3, hmk2 _ _, rfl, rfl, rfl, rfl⟩
  have hu_node : TreePoset.Uniform fun _ _ ρ ↦
      ∀ s ∈ ρ 1,
        (∃ i ∈ ρ 5, ∃ j ∈ ρ 9, ∃ b ∈ ρ 9,
          ZFSet.pair s (ZFSet.pair (ρ 12) (ZFSet.pair i (ZFSet.pair j b))) ∈ ρ 0) ∨
        (ZFSet.pair s (ρ 10) ∈ ρ 0 ∧
          ∃ s' ∈ ρ 1, s' = snocSeq s (ρ 10) ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) ∨
        (ZFSet.pair s (ρ 11) ∈ ρ 0 ∧
          ∀ k ∈ ρ 9, ∃ s' ∈ ρ 1, s' = snocSeq s k ∧
          ∃ γ ∈ ρ 2, ∃ γ' ∈ γ, ZFSet.pair s γ ∈ ρ 3 ∧ ZFSet.pair s' γ' ∈ ρ 3) := by
    have hb0 := u_bex_bt 6 (u_bex_bt 11 (u_bex_bt 12 hu_cyl))
    have hb1 : TreePoset.Uniform fun _ _ ρ ↦
        ZFSet.pair (ρ 0) (ρ 11) ∈ ρ 1 ∧
        ∃ s' ∈ ρ 2, s' = snocSeq (ρ 0) (ρ 11) ∧
        ∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 4 ∧ ZFSet.pair s' γ' ∈ ρ 4 :=
      (TreePoset.Uniform.bounded (pd0_pair_mem_bt 0 11 1)).and
        (u_bex_bt 2 ((uniform_isSnocSeq_u 0 1 12).and
          (u_bex_bt 4 (u_bex_bt 0 (TreePoset.Uniform.bounded
            ((pd0_pair_mem_bt 3 1 7).and (pd0_pair_mem_bt 2 0 7)))))))
    have hb2 : TreePoset.Uniform fun _ _ ρ ↦
        ZFSet.pair (ρ 0) (ρ 12) ∈ ρ 1 ∧
        ∀ k ∈ ρ 10, ∃ s' ∈ ρ 2, s' = snocSeq (ρ 0) k ∧
        ∃ γ ∈ ρ 3, ∃ γ' ∈ γ, ZFSet.pair (ρ 0) γ ∈ ρ 4 ∧ ZFSet.pair s' γ' ∈ ρ 4 :=
      (TreePoset.Uniform.bounded (pd0_pair_mem_bt 0 12 1)).and
        (u_ball_bt 10 (u_bex_bt 3 ((uniform_isSnocSeq_u 0 2 1).and
          (u_bex_bt 5 (u_bex_bt 0 (TreePoset.Uniform.bounded
            ((pd0_pair_mem_bt 4 1 8).and (pd0_pair_mem_bt 2 0 8))))))))
    exact u_ball_bt 1 (hb0.or (hb1.or hb2))
  have pd_pair4_eq : ∀ (p n0 s lbl β : ℕ),
      Forcing.PureDelta0.{u} fun ρ : ℕ → ZFSet.{u} ↦
        ρ p = ZFSet.pair (ZFSet.pair (ρ n0) (ρ s)) (ZFSet.pair (ρ lbl) (ρ β)) :=
    fun p n0 s lbl β ↦
      (Forcing.PureDelta0.bex p (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex (p + 2)
        (Forcing.PureDelta0.bex 0 ((Forcing.PureDelta0.isPair (n0 + 4) (s + 4) 2).and
          ((Forcing.PureDelta0.isPair (lbl + 4) (β + 4) 0).and
            (Forcing.PureDelta0.isPair 2 0 (p + 4)))))))).of_iff fun ρ ↦ by
        constructor
        · rintro ⟨_, _, a, _, _, _, b, _, h1, h2, h3⟩
          dsimp only [envCons_zero, envCons_succ] at h1 h2 h3
          rw [h1, h2] at h3; exact h3
        · intro hp
          let a := ZFSet.pair (ρ n0) (ρ s); let b := ZFSet.pair (ρ lbl) (ρ β)
          have hm1 : {a, b} ∈ ρ p := hp ▸ hmk a b
          exact ⟨{a, b}, hm1, a, ZFSet.mem_insert _ _, {a, b}, hm1, b, hmk2 a b, rfl, rfl, hp⟩
  have hu_F1 : TreePoset.Uniform fun _ _ ρ ↦
      ∀ p ∈ ρ 4, ∃ s ∈ ρ 1, ∃ lbl ∈ ρ 13, ∃ β ∈ ρ 2,
        p = ZFSet.pair (ZFSet.pair (ρ 10) s) (ZFSet.pair lbl β) ∧
        ZFSet.pair s lbl ∈ ρ 0 ∧ ZFSet.pair s β ∈ ρ 3 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 4
      (Forcing.PureDelta0.bex 2 (Forcing.PureDelta0.bex 15 (Forcing.PureDelta0.bex 5
        ((pd_pair4_eq 3 14 2 1 0).and
          ((pd0_pair_mem_bt 2 1 4).and (pd0_pair_mem_bt 2 0 7)))))))).of_iff
      fun _ _ _ _ ↦ by simp only [envCons]
  have hu_F2 : TreePoset.Uniform fun _ _ ρ ↦
      ∀ s ∈ ρ 1, ∀ lbl ∈ ρ 13, ∀ β ∈ ρ 2,
        ZFSet.pair s lbl ∈ ρ 0 → ZFSet.pair s β ∈ ρ 3 →
        ZFSet.pair (ZFSet.pair (ρ 10) s) (ZFSet.pair lbl β) ∈ ρ 4 :=
    (TreePoset.Uniform.bounded (Forcing.PureDelta0.ball 1
      (Forcing.PureDelta0.ball 14 (Forcing.PureDelta0.ball 4
        (Forcing.PureDelta0.imp ((pd0_pair_mem_bt 2 1 3).and (pd0_pair_mem_bt 2 0 6))
          (Forcing.PureDelta0.bex 7 (pd_pair4_eq 0 14 3 2 1))))))).of_iff
      fun _ _ ρ _ ↦ by
        simp only [envCons]
        exact ⟨fun h s hs lbl hl β hβ h1 h2 ↦
            let ⟨p, hp, he⟩ := h s hs lbl hl β hβ ⟨h1, h2⟩; he ▸ hp,
          fun h s hs lbl hl β hβ ⟨h1, h2⟩ ↦
            ⟨_, h s hs lbl hl β hβ h1 h2, rfl⟩⟩
  exact ((hu_sub 0 7).and (hu_det.and ((TreePoset.Uniform.bounded (.isOrdinal 2)).and
    ((TreePoset.Uniform.bounded (.mem 2 6)).and (hu_isFunc.and
      ((TreePoset.Uniform.bounded (.mem 10 1)).and ((hu_sub 1 8).and hu_node))))))).and
    (hu_F1.and hu_F2) |>.of_iff fun _ _ ρ _ ↦ by
      refine and_congr_left fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun s _ ↦ ?_
      exact or_congr_right (or_congr
        (and_congr_right fun _ ↦
          ⟨fun ⟨s', hs', he, hg⟩ ↦ ⟨(he : s' = snocSeq s (ρ 10)) ▸ hs',
             (he : s' = snocSeq s (ρ 10)) ▸ hg⟩,
           fun ⟨hs', hg⟩ ↦ ⟨snocSeq s (ρ 10), hs', rfl, hg⟩⟩)
        (and_congr_right fun _ ↦ forall₂_congr fun k _ ↦
          ⟨fun ⟨s', hs', he, hg⟩ ↦ ⟨(he : s' = snocSeq s k) ▸ hs',
             (he : s' = snocSeq s k) ▸ hg⟩,
           fun ⟨hs', hg⟩ ↦ ⟨snocSeq s k, hs', rfl, hg⟩⟩))

set_option linter.longDeclaration false in
set_option maxHeartbeats 600000 in
-- Combines `IsCodeTree` flat-table forcing mixing with `exists_read_code_rec` induction.
/-- Given a `W₀`-Cantor reading table `f_read` reading a ccc poset `P` at `z_name`
(`0 < n`) and a single `P`-name `σ_C ∈ M.carrier` that evaluates to a Cantor code
of arity `l > 0` with `HasEval` in every `P`-generic `G`, builds a single
`W₀`-Cantor code `C_univ` of arity `n + l` valid for **every** `P`-generic `G`
satisfying `hf_read G`. -/
theorem exists_univ_code_of_name {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    {n l : ℕ} (hn : 0 < n) (hl : 0 < l)
    {f_read z_name σ_C : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hσ_m : σ_C ∈ M.carrier) (hσ_n : IsName P.P σ_C)
    (hσ_ev : ∀ G, ∀ hG : IsGeneric P G,
      ∃ B ∈ (M.extend P hG).carrier,
        HasEval (M.extend P hG).carrier (cantorRealsIn (M.extend P hG).carrier)
          (zfNat l) (val G σ_C) B) :
    ∃ C_univ ∈ W₀, C_univ ⊆ codeBase (zfNat (n + l)) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C_univ B) ∧
      ∀ G, ∀ hG : IsGeneric P G,
        W₀ ⊆ (M.extend P hG).carrier →
        val G z_name ∈ tuples (M.extend P hG).carrier
          (cantorRealsIn (M.extend P hG).carrier) (zfNat n) →
        (∀ q ∈ P.P, q ∈ G ↔
          evalCodeOn (M.extend P hG).carrier n (apply f_read q) (val G z_name)) →
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], (M.extend P hG).carrier ⊆ W' →
          ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
            evalCodeOn W' (n + l) C_univ (concatTuple n l (val G z_name) y) ↔
              evalCodeOn W' l (val G σ_C) y := by
  let m := n + l
  have hm_pos : 0 < m := Nat.lt_of_lt_of_le hn (Nat.le_add_right n l)
  have hω₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hfsM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hfs₀ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω₀
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω₀ (zfNat_mem_omega n))
  have hcb_lM : codeBase.{u} (zfNat l) ∈ M.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
  have hcb_m : codeBase.{u} (zfNat m) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω₀ (zfNat_mem_omega m))
  have hcl_lM : codeLabel (zfNat.{u} l) ∈ M.carrier := codeLabel_mem_u l
  have ha1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hα_m : aleph1In M.carrier ∈ W₀ := hMW₀ ha1M
  have hα_ord : (aleph1In M.carrier).IsOrdinal := isOrdinal_aleph1In
  let K := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
  let L := ZFSet.prod (codeLabel (zfNat.{u} l)) (aleph1In M.carrier)
  have hKm : K ∈ M.carrier := prod_mem omega_mem hfsM
  have hLm : L ∈ M.carrier := prod_mem hcl_lM ha1M
  have hKW₀ : K ∈ W₀ := hMW₀ hKm
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h0m₀ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω₀ h0w
  let niceD := powersetIn M.carrier (ZFSet.prod (dom (check P.one (finSeqs ZFSet.omega.{u}))) P.P)
  let niceR := powersetIn M.carrier
    (ZFSet.prod (dom (check P.one (ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In M.carrier)))) P.P)
  let niceF := powersetIn M.carrier (ZFSet.prod (dom (check P.one (ZFSet.prod K L))) P.P)
  have hnice_name : ∀ {U σ : ZFSet.{u}}, U ∈ M.carrier →
      σ ∈ powersetIn M.carrier (ZFSet.prod (dom (check P.one U)) P.P) → IsName P.P σ :=
    fun hU hσ ↦ isName_iff.mpr fun z hz ↦ by
      obtain ⟨c', hc', q, hq, rfl⟩ := ZFSet.mem_prod.mp
        (((mem_powersetIn (prod_mem (dom_mem (check_mem P.one_mem hU)) P.P_mem)).mp hσ).2 hz)
      obtain ⟨_, hx⟩ := mem_dom.mp hc'
      obtain ⟨y, _, he⟩ := mem_check.mp hx
      exact ⟨_, _, rfl, hq, (ZFSet.pair_inj.mp he).1 ▸ isName_check P.one_mem_P y⟩
  have hnice_of_val : ∀ {U : ZFSet.{u}} (hU : U ∈ M.carrier) {G : Set ZFSet.{u}}
      (hG : IsGeneric P G) {A : ZFSet.{u}} (hAm : A ∈ (M.extend P hG).carrier) (hAs : A ⊆ U),
      ∃ σ ∈ powersetIn M.carrier (ZFSet.prod (dom (check P.one U)) P.P), val G σ = A := by
    intro U hU G hG A hAm hAs
    obtain ⟨σ₀, hσ₀M, hσ₀N, hσ₀v⟩ := hAm
    let pU := ZFSet.prod (dom (check P.one U)) P.P
    have hpUM : pU ∈ M.carrier := prod_mem (dom_mem (check_mem P.one_mem hU)) P.P_mem
    let σ := ZFSet.sep (fun z ↦ ∃ w ∈ U, ∃ r ∈ P.P,
      ForcesMem P r (check P.one w) σ₀ ∧ z = ZFSet.pair (check P.one w) r) pU
    have hσM : σ ∈ M.carrier := by
      have _ := hU; have _ := P.P_mem; have _ := hσ₀M
      have hfm := definable3_forcesMem P
      have hck := definable2_check (M := M.carrier) P.one_mem
      have hd : Definable1 M.carrier fun z ↦ ∃ w ∈ U, ∃ r ∈ P.P,
          ∃ cw ∈ M.carrier, cw = check P.one w ∧ ForcesMem P r cw σ₀ ∧
          z = ZFSet.pair cw r := by zfdef [hfm, hck]
      exact sep_mem_of_definable (hd.of_iff fun _ _ ↦
        exists_congr fun w ↦ and_congr_right fun hw ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
         fun hf ↦ ⟨_, check_mem P.one_mem (TransitiveModel.trans hU hw), rfl, hf⟩⟩) hpUM
    refine ⟨σ, (mem_powersetIn hpUM).mpr ⟨hσM, ZFSet.sep_subset⟩, ZFSet.ext fun w ↦ ?_⟩
    constructor
    · intro hw
      obtain ⟨c', r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hw
      obtain ⟨_, w', hwU, _, _, hfm, he⟩ := ZFSet.mem_sep.mp hcr
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hU hwU))
        hσ₀M (isName_check P.one_mem_P _) hσ₀N).mpr ⟨r, hrG, hfm⟩
      rw [val_check hG.one_mem, hσ₀v] at this
      rw [val_check hG.one_mem]
      exact this
    · intro hwA
      have hwU := hAs hwA
      have hm : val G (check P.one w) ∈ val G σ₀ := by rwa [val_check hG.one_mem, hσ₀v]
      obtain ⟨r, hrG, hfm⟩ := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hU hwU))
        hσ₀M (isName_check P.one_mem_P _) hσ₀N).mp hm
      exact Forcing.mem_val.mpr ⟨check P.one w, r, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨P.one, mem_check.mpr ⟨w, hwU, rfl⟩⟩, hG.subset hrG⟩,
         w, hwU, r, hG.subset hrG, hfm, rfl⟩, hrG, val_check hG.one_mem w⟩
  -- Build a single `P`-name `σ_flat ∈ niceF` picking `(D, α, r)` over a maximal antichain.
  let φ := uniform_isCodeTree_flat.{u}.choose
  have hφ := uniform_isCodeTree_flat.{u}.choose_spec
  let mkEnv : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ℕ → ZFSet.{u} :=
    fun σD α σr σF ↦
      envOfList [σ_C, σD, check P.one α, σr, σF, check P.one (zfNat l),
        check P.one (aleph1In M.carrier), check P.one (codeBase (zfNat l)),
        check P.one (finSeqs ZFSet.omega.{u}), check P.one ZFSet.omega.{u},
        check P.one (zfNat 0), check P.one (zfNat 1), check P.one (zfNat 2),
        check P.one (codeLabel (zfNat l))]
  have hmk_iff : ∀ σD α σr σF,
      σD ∈ niceD → α ∈ aleph1In M.carrier → σr ∈ niceR → σF ∈ niceF →
      ∀ G, ∀ hG : IsGeneric P G,
        Realize (M.extend P hG).carrier φ (val G ∘ mkEnv σD α σr σF) ↔
          IsCodeTree (aleph1In M.carrier) (zfNat l) (val G σ_C)
            (val G σD) α (val G σr) ∧
          (∀ p ∈ val G σF, ∃ s ∈ val G σD, ∃ lbl ∈ codeLabel (zfNat l), ∃ β ∈ α,
            p = ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∧
            ZFSet.pair s lbl ∈ val G σ_C ∧ ZFSet.pair s β ∈ val G σr) ∧
          (∀ s ∈ val G σD, ∀ lbl ∈ codeLabel (zfNat l), ∀ β ∈ α,
            ZFSet.pair s lbl ∈ val G σ_C → ZFSet.pair s β ∈ val G σr →
            ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∈ val G σF) := by
    intro σD α σr σF hD hα hr hF G hG
    have hαM : α ∈ M.carrier := TransitiveModel.trans ha1M hα
    have hDM : σD ∈ M.carrier := TransitiveModel.trans
      (powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem hfsM)) P.P_mem)) hD
    have hrM : σr ∈ M.carrier := TransitiveModel.trans
      (powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem (prod_mem hfsM ha1M))) P.P_mem)) hr
    have hFM : σF ∈ M.carrier := TransitiveModel.trans
      (powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem (prod_mem hKm hLm))) P.P_mem)) hF
    have hρM : ∀ i, mkEnv σD α σr σF i ∈ M.carrier :=
      envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl
        · exact hσ_m
        · exact hDM
        · exact check_mem P.one_mem hαM
        · exact hrM
        · exact hFM
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        · exact check_mem P.one_mem ha1M
        · exact check_mem P.one_mem hcb_lM
        · exact check_mem P.one_mem hfsM
        · exact check_mem P.one_mem omega_mem
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        · exact check_mem P.one_mem hcl_lM
    have hρN : ∀ i, IsName P.P (mkEnv σD α σr σF i) :=
      envOfList_forall (isName_empty P.P) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl
        · exact hσ_n
        · exact hnice_name hfsM hD
        · exact isName_check P.one_mem_P _
        · exact hnice_name (prod_mem hfsM ha1M) hr
        · exact hnice_name (prod_mem hKm hLm) hF
        all_goals exact isName_check P.one_mem_P _
    have hs := hφ (M.extend P hG).carrier (val G ∘ mkEnv σD α σr σF)
      fun i ↦ (Name.mk (hρM i) (hρN i)).value hG
    have hck : ∀ x, val G (check P.one x) = x := fun x ↦ val_check hG.one_mem x
    exact hs.trans (by
      simp only [Function.comp_apply, mkEnv, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, hck]
      exact Iff.rfl)
  have hdef_f : DefinablePred M.carrier fun ρ ↦
      Forces P φ (ρ 0) (mkEnv (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
    obtain ⟨ψ, σf, hσf, hψ⟩ := definable_forces P φ
    let cList : List ZFSet.{u} :=
      [σ_C, check P.one (zfNat l), check P.one (aleph1In M.carrier),
       check P.one (codeBase (zfNat l)), check P.one (finSeqs ZFSet.omega.{u}),
       check P.one ZFSet.omega.{u}, check P.one (zfNat 0), check P.one (zfNat 1),
       check P.one (zfNat 2), check P.one (codeLabel (zfNat l))]
    have hcM : ∀ w ∈ cList, w ∈ M.carrier := fun w hw ↦ by
      simp only [cList, List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hσ_m
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      · exact check_mem P.one_mem ha1M
      · exact check_mem P.one_mem hcb_lM
      · exact check_mem P.one_mem hfsM
      · exact check_mem P.one_mem omega_mem
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      · exact check_mem P.one_mem hcl_lM
    let σc : ℕ → ZFSet.{u} := fun i ↦
      if i % 2 = 0 then envOfList cList (i / 2) else σf (i / 2)
    have hσc : ∀ i, σc i ∈ M.carrier := fun i ↦ by
      dsimp only [σc]; split_ifs
      · exact envOfList_forall (empty_mem M.carrier) hcM (i / 2)
      · exact hσf (i / 2)
    let idx : ℕ → ℕ := fun i ↦
      if i = 0 then 0
      else if i % 2 = 1 then 2 * i + 1
      else if i = 2 then 1
      else if i = 4 then 2
      else if i = 6 then 4
      else if i = 8 then 6
      else if i = 10 then 8
      else if i ≤ 28 then 2 * (i - 10) + 1
      else 41
    have hbase : DefinablePred M.carrier fun ρ ↦
        Forces P φ (ρ 0) (envOfList [σ_C, ρ 1, ρ 2, ρ 3, ρ 4,
          check P.one (zfNat l), check P.one (aleph1In M.carrier),
          check P.one (codeBase (zfNat l)), check P.one (finSeqs ZFSet.omega.{u}),
          check P.one ZFSet.omega.{u}, check P.one (zfNat 0), check P.one (zfNat 1),
          check P.one (zfNat 2), check P.one (codeLabel (zfNat l))]) := by
      refine ⟨ψ.reindex idx, σc, hσc, fun ρ hρ ↦ ?_⟩
      rw [Forcing.realize_reindex]
      let τ : ℕ → ZFSet.{u} := fun i ↦ match i with
        | 0 => ρ 0
        | k + 1 => envOfList [σ_C, ρ 1, ρ 2, ρ 3, ρ 4,
            check P.one (zfNat l), check P.one (aleph1In M.carrier),
            check P.one (codeBase (zfNat l)), check P.one (finSeqs ZFSet.omega.{u}),
            check P.one ZFSet.omega.{u}, check P.one (zfNat 0), check P.one (zfNat 1),
            check P.one (zfNat 2), check P.one (codeLabel (zfNat l))] k
      have hτm : ∀ i, τ i ∈ M.carrier := fun i ↦ by
        cases i with
        | zero => exact hρ 0
        | succ k =>
          refine envOfList_forall (empty_mem M.carrier) (fun w hw ↦ ?_) k
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
          rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
            rfl | rfl | rfl | rfl
          · exact hσ_m
          · exact hρ 1
          · exact hρ 2
          · exact hρ 3
          · exact hρ 4
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
          · exact hcM _ (by simp [cList])
      have heq : interleave ρ σc ∘ idx = interleave τ σf := by
        funext i; change interleave ρ σc (idx i) = interleave τ σf i
        by_cases h0 : i = 0
        · subst h0; simp [idx, interleave, τ]
        · by_cases hm : i % 2 = 1
          · have hi : idx i = 2 * i + 1 := by simp [idx, h0, hm]
            rw [hi]; simp only [interleave, show i % 2 ≠ 0 by omega, ite_false,
              show (2 * i + 1) % 2 ≠ 0 by omega, show (2 * i + 1) / 2 = i by omega, σc]
          · by_cases h2 : i = 2
            · subst h2; simp [idx, interleave, σc, cList, τ, envOfList]
            · by_cases h4 : i = 4
              · subst h4; simp [idx, interleave, τ, envOfList]
              · by_cases h6 : i = 6
                · subst h6; simp [idx, interleave, τ, envOfList]
                · by_cases h8 : i = 8
                  · subst h8; simp [idx, interleave, τ, envOfList]
                  · by_cases h10 : i = 10
                    · subst h10; simp [idx, interleave, τ, envOfList]
                    · by_cases h28 : i ≤ 28
                      · have hi : idx i = 2 * (i - 10) + 1 := by
                          simp [idx, h0, hm, h2, h4, h6, h8, h10, h28]
                        have hcases : i = 12 ∨ i = 14 ∨ i = 16 ∨ i = 18 ∨ i = 20 ∨
                            i = 22 ∨ i = 24 ∨ i = 26 ∨ i = 28 := by omega
                        rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
                          simp [idx, interleave, σc, cList, τ, envOfList]
                      · have hi : idx i = 41 := by simp [idx, h0, hm, h2, h4, h6, h8, h10, h28]
                        rw [hi]; simp only [interleave, show i % 2 = 0 by omega, ite_true,
                          show (41 : ℕ) % 2 ≠ 0 by omega, ite_false,
                          show (41 : ℕ) / 2 = 20 by omega, σc,
                          show (20 : ℕ) % 2 = 0 by omega, ite_true,
                          show (20 : ℕ) / 2 = 10 by omega]
                        have heof_ge : ∀ (xs : List ZFSet.{u}) (j : ℕ), xs.length ≤ j →
                            envOfList xs j = ∅ := by
                          intro xs; induction xs with
                          | nil => intro _ _; rfl
                          | cons _ _ ih => intro j hj; cases j with
                            | zero => simp at hj
                            | succ j => exact ih j (by simpa using hj)
                        rw [heof_ge cList 10 (by simp [cList])]
                        cases i with
                        | zero => omega
                        | succ k =>
                          rw [show (k + 1) / 2 = (k - 1) / 2 + 1 by omega]
                          exact (heof_ge _ _ (by simp; omega)).symm
      rw [heq]; exact hψ τ hτm
    have hck := definable2_check (M := M.carrier) P.one_mem
    have hbase' : DefinablePred M.carrier fun ρ ↦
        Forces P φ (ρ 1) (envOfList [σ_C, ρ 2, ρ 0, ρ 4, ρ 5,
          check P.one (zfNat l), check P.one (aleph1In M.carrier),
          check P.one (codeBase (zfNat l)), check P.one (finSeqs ZFSet.omega.{u}),
          check P.one ZFSet.omega.{u}, check P.one (zfNat 0), check P.one (zfNat 1),
          check P.one (zfNat 2), check P.one (codeLabel (zfNat l))]) :=
      hbase.reindex fun | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 4 | 4 => 5 | k => k + 1
    have hre : DefinablePred M.carrier fun ρ ↦
        ∃ cα ∈ M.carrier, cα = check P.one (ρ 2) ∧
          Forces P φ (ρ 0) (envOfList [σ_C, ρ 1, cα, ρ 3, ρ 4,
            check P.one (zfNat l), check P.one (aleph1In M.carrier),
            check P.one (codeBase (zfNat l)), check P.one (finSeqs ZFSet.omega.{u}),
            check P.one ZFSet.omega.{u}, check P.one (zfNat 0), check P.one (zfNat 1),
            check P.one (zfNat 2), check P.one (codeLabel (zfNat l))]) :=
      DefinablePred.ex ((hck.reindex fun | 0 => 3 | _ => 0).and hbase')
    exact hre.of_iff fun ρ hρ ↦
      ⟨fun ⟨cα, _, he, h⟩ ↦ by simpa [mkEnv, envOfList, he] using h,
       fun h ↦ ⟨_, check_mem P.one_mem (hρ 2), rfl, by simpa [mkEnv, envOfList] using h⟩⟩
  have hniceD_m : niceD ∈ M.carrier :=
    powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem hfsM)) P.P_mem)
  have hniceR_m : niceR ∈ M.carrier :=
    powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem (prod_mem hfsM ha1M))) P.P_mem)
  have hniceF_m : niceF ∈ M.carrier :=
    powersetIn_mem (prod_mem (dom_mem (check_mem P.one_mem (prod_mem hKm hLm))) P.P_mem)
  let GoodF : ZFSet.{u} → ZFSet.{u} → Prop := fun q σF ↦
    ∃ σD ∈ niceD, ∃ α ∈ aleph1In M.carrier, ∃ σr ∈ niceR,
      Forces P φ q (mkEnv σD α σr σF)
  have hdef_good : Definable2 M.carrier GoodF := by
    have hmem_c : ∀ {S : ZFSet.{u}}, S ∈ M.carrier →
        DefinablePred M.carrier fun ρ ↦ ρ 0 ∈ S := fun {S} hS ↦
      ⟨ZFFormula.mem 0 1, fun _ ↦ S, fun _ ↦ hS, fun _ _ ↦ Iff.rfl⟩
    have hbody : DefinablePred M.carrier fun ρ ↦
        ρ 0 ∈ niceR ∧ Forces P φ (ρ 3) (mkEnv (ρ 2) (ρ 1) (ρ 0) (ρ 4)) :=
      (hmem_c hniceR_m).and (hdef_f.reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | _ => 4)
    have h2 : DefinablePred M.carrier fun ρ ↦
        ρ 0 ∈ aleph1In M.carrier ∧ ∃ σr ∈ niceR,
          Forces P φ (ρ 2) (mkEnv (ρ 1) (ρ 0) σr (ρ 3)) :=
      (hmem_c ha1M).and (hbody.ex.of_iff fun _ _ ↦
        ⟨fun ⟨x, _, h1, h2⟩ ↦ ⟨x, h1, h2⟩,
         fun ⟨x, h1, h2⟩ ↦ ⟨x, TransitiveModel.trans hniceR_m h1, h1, h2⟩⟩)
    have h1 : DefinablePred M.carrier fun ρ ↦
        ρ 0 ∈ niceD ∧ ∃ α ∈ aleph1In M.carrier, ∃ σr ∈ niceR,
          Forces P φ (ρ 1) (mkEnv (ρ 0) α σr (ρ 2)) :=
      (hmem_c hniceD_m).and (h2.ex.of_iff fun _ _ ↦
        ⟨fun ⟨x, _, h1, h2⟩ ↦ ⟨x, h1, h2⟩,
         fun ⟨x, h1, h2⟩ ↦ ⟨x, TransitiveModel.trans ha1M h1, h1, h2⟩⟩)
    exact h1.ex.of_iff fun _ _ ↦
      ⟨fun ⟨x, _, h1, h2⟩ ↦ ⟨x, h1, h2⟩,
       fun ⟨x, h1, h2⟩ ↦ ⟨x, TransitiveModel.trans hniceD_m h1, h1, h2⟩⟩
  let D_set := ZFSet.sep (fun q ↦ ∃ σF ∈ niceF, GoodF q σF) P.P
  have hDm_set : D_set ∈ M.carrier := by
    have _ := hniceF_m
    exact sep_mem_of_definable (by zfdef [hdef_good]) P.P_mem
  have hD_den : ∀ q ∈ P.P, ∃ d ∈ D_set, P.Le d q := fun q hq ↦ by
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    let W := (M.extend P hG).carrier
    obtain ⟨B, -, hEv⟩ := hσ_ev G hG
    obtain ⟨E, hEm, α, hαa1, r, hrm, hce, hd0, _⟩ := hasEval_countable_rank hEv
    have hα_ground : α ∈ aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG ▸ hαa1
    have hD_fs : dom E ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ by
      rcases hce.node t ht with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hEv.1 h)).1
    have hrf_E : ZFSet.IsFunc (dom E) α r :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
       fun a ha ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
          exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
    have hCT : IsCodeTree (aleph1In M.carrier) (zfNat l) (val G σ_C) (dom E) α r :=
      ⟨hEv.1, hEv.2.1, hce.ord, hα_ground, hrf_E, hd0, hD_fs, fun t ht ↦ by
        rcases hce.node t ht with ⟨i, hi, j, hj, b, hb, hC', _⟩ |
          ⟨hC', hsn, hlt, _⟩ | ⟨hC', hall⟩
        · exact .inl ⟨i, hi, j, hj, b, hb, hC'⟩
        · exact .inr (.inl ⟨hC', hsn, apply r t, hce.rank_mem t ht,
            apply r (snocSeq t (zfNat 0)), hlt,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩)
        · exact .inr (.inr ⟨hC', fun k hk ↦ ⟨(hall.1 k hk).1,
            apply r t, hce.rank_mem t ht,
            apply r (snocSeq t k), (hall.1 k hk).2,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ ht),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hall.1 k hk).1)⟩⟩)⟩
    let F := ZFSet.sep (fun p ↦
      ∃ s ∈ dom E, ∃ lbl ∈ codeLabel (zfNat l), ∃ β ∈ α,
        p = ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∧
        ZFSet.pair s lbl ∈ val G σ_C ∧ ZFSet.pair s β ∈ r) (ZFSet.prod K L)
    have hFm : F ∈ W := by
      have hMW : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
      have _ := hMW hKm; have _ := hMW hLm
      have _ : dom E ∈ W := dom_mem hEm
      have _ : codeLabel (zfNat.{u} l) ∈ W := hMW hcl_lM
      have _ : α ∈ W := TransitiveModel.trans aleph1In_mem hαa1
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem h0w
      have _ : val G σ_C ∈ W := (Name.mk hσ_m hσ_n).value hG
      have _ := hrm
      exact sep_mem_of_definable (by zfdef) (prod_mem (hMW hKm) (hMW hLm))
    obtain ⟨σD, hσD, hσDv⟩ := hnice_of_val hfsM hG (dom_mem hEm) hD_fs
    obtain ⟨σr, hσr, hσrv⟩ := hnice_of_val (prod_mem hfsM ha1M) hG hrm fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hrf_E.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hD_fs ha, isOrdinal_aleph1In.isTransitive α hα_ground hb⟩
    obtain ⟨σF, hσF, hσFv⟩ := hnice_of_val (prod_mem hKm hLm) hG hFm ZFSet.sep_subset
    have hreal : Realize W φ (val G ∘ mkEnv σD α σr σF) := by
      rw [hmk_iff σD α σr σF hσD hα_ground hσr hσF G hG, hσDv, hσrv, hσFv]
      refine ⟨hCT, fun p hp ↦ (ZFSet.mem_sep.mp hp).2, fun s hs lbl hlbl β hβ hC hr ↦ ?_⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h0w, hD_fs hs⟩,
         ZFSet.pair_mem_prod.mpr ⟨hlbl, isOrdinal_aleph1In.isTransitive α hα_ground hβ⟩⟩,
        s, hs, lbl, hlbl, β, hβ, rfl, hC, hr⟩
    have hDM : σD ∈ M.carrier := TransitiveModel.trans hniceD_m hσD
    have hrM : σr ∈ M.carrier := TransitiveModel.trans hniceR_m hσr
    have hFM : σF ∈ M.carrier := TransitiveModel.trans hniceF_m hσF
    have hαM : α ∈ M.carrier := TransitiveModel.trans ha1M hα_ground
    have hρM : ∀ i, mkEnv σD α σr σF i ∈ M.carrier :=
      envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl
        · exact hσ_m
        · exact hDM
        · exact check_mem P.one_mem hαM
        · exact hrM
        · exact hFM
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        · exact check_mem P.one_mem ha1M
        · exact check_mem P.one_mem hcb_lM
        · exact check_mem P.one_mem hfsM
        · exact check_mem P.one_mem omega_mem
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
        · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
        · exact check_mem P.one_mem hcl_lM
    have hρN : ∀ i, IsName P.P (mkEnv σD α σr σF i) :=
      envOfList_forall (isName_empty P.P) fun w hw ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl
        · exact hσ_n
        · exact hnice_name hfsM hσD
        · exact isName_check P.one_mem_P _
        · exact hnice_name (prod_mem hfsM ha1M) hσr
        · exact hnice_name (prod_mem hKm hLm) hσF
        all_goals exact isName_check P.one_mem_P _
    obtain ⟨r₁, hr₁G, hr₁f⟩ := (truth_lemma hG φ hρM hρN).mp hreal
    obtain ⟨w, hwG, hwq, hwr₁⟩ := hG.directed hqG hr₁G
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hG.subset hwG, σF, hσF, σD, hσD, α, hα_ground, σr, hσr,
      hr₁f.mono hwr₁⟩, hwq⟩
  -- Mix `σF` over a maximal antichain `A ⊆ D_set`.
  obtain ⟨A, hA_anti, hAD, hA_max⟩ := exists_max_antichain_in_subset P hDm_set ZFSet.sep_subset
  have hAm : A ∈ M.carrier := ((mem_antichainsIn P).mp hA_anti).1
  have hAP : A ⊆ P.P := ((mem_antichainsIn P).mp hA_anti).2.1
  have hA_inc : ∀ q₁ ∈ A, ∀ q₂ ∈ A, q₁ ≠ q₂ → ¬ P.Compat q₁ q₂ :=
    ((mem_antichainsIn P).mp hA_anti).2.2
  obtain ⟨f_F, hfFm, hfFf, hfFr⟩ := exists_selector_of_definable hAm hniceF_m hdef_good
    fun q hq ↦ (ZFSet.mem_sep.mp (hAD hq)).2
  let pKL := ZFSet.prod (dom (check P.one (ZFSet.prod K L))) P.P
  have hpKLM : pKL ∈ M.carrier :=
    prod_mem (dom_mem (check_mem P.one_mem (prod_mem hKm hLm))) P.P_mem
  let σ_flat := ZFSet.sep (fun z ↦ ∃ q ∈ A, ∃ c' ∈ dom (check P.one (ZFSet.prod K L)),
    ∃ r ∈ P.P, ∃ r' ∈ P.P, P.Le r' q ∧ P.Le r' r ∧
    ZFSet.pair c' r ∈ apply f_F q ∧ z = ZFSet.pair c' r') pKL
  have hσf_m : σ_flat ∈ M.carrier := by
    have _ := hAm; have _ := P.P_mem; have _ := P.le_mem; have _ := hfFm
    have _ := dom_mem (check_mem P.one_mem (prod_mem hKm hLm))
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, def_app, app_mem]) hpKLM
  have hσf_n : IsName P.P σ_flat := hnice_name (prod_mem hKm hLm)
    ((mem_powersetIn hpKLM).mpr ⟨hσf_m, ZFSet.sep_subset⟩)
  -- Feed `σ_flat` into `exists_flat_antichain_table` and `exists_read_code_rec`.
  obtain ⟨D_tab, hD_tabM, Y_tab, hYM, E_tab, hEM, hDp, -, hEj, hDf, hDhit⟩ :=
    exists_flat_antichain_table hccc hKm hLm hσf_m hσf_n
  have hDW₀ : D_tab ∈ W₀ := hMW₀ hD_tabM
  have hYW₀ : Y_tab ∈ W₀ := hMW₀ hYM
  have hEW₀ : E_tab ∈ W₀ := hMW₀ hEM
  have hDP : ∀ x ∈ K, apply D_tab x ⊆ P.P := fun x hx ↦ ((mem_powersetIn P.P_mem).mp (hDp x hx)).2
  have hf_sub_m : ∀ q ∈ P.P, apply f_read q ⊆ codeBase (zfNat m) := fun q hq ↦
    ((mem_powersetIn hcb_n).mp (apply_mem_codomain hf_func hq)).2.trans (codeBase_mono_add n l)
  have hf_ev_m : ∀ q ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat m) (apply f_read q) B := fun q hq ↦ by
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    have hBp := hasEval_padRight cantorRealsIn_mem l hB
    exact ⟨_, hasEval_mem_val hBp, hBp⟩
  obtain ⟨H, hHm, hHf, hH_func, hH_ev, hH_eval⟩ :=
    exists_read_code_rec hn hl hMW₀ hα_m hα_ord hf_mem hDW₀ hYW₀ hEW₀ hf_sub_m hf_ev_m hDP hEj
  let C_univ := childCode W₀ m f_read D_tab Y_tab E_tab H (aleph1In M.carrier) (zfNat 0) ∅
  have hx0K : ZFSet.pair (zfNat 0) ∅ ∈ K :=
    ZFSet.pair_mem_prod.mpr ⟨h0w, empty_mem_finSeqs_omega⟩
  have hx0W₀ : ZFSet.pair (zfNat 0) ∅ ∈ W₀ := TransitiveModel.trans hKW₀ hx0K
  have hsp := childCode_spec hm_pos hf_mem
    (fun q hq ↦ hf_sub_m q (hDP _ hx0K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx0K hq))
    (apply_mem hDW₀ hx0W₀) (apply_mem hYW₀ hx0W₀) (apply_mem hEW₀ hx0W₀)
    hHm hα_m h0m₀ (empty_mem W₀) (hEj _ hx0K)
    (fun β' hβ' ↦ ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ') hx0K)).2)
    (fun β' hβ' ↦ hH_ev β' hβ' _ hx0K)
  refine ⟨C_univ, hsp.1, hsp.2.1, hsp.2.2.1, fun G hG hW₀W hz_W hf_read W' _ hWW' y hy ↦ ?_⟩
  let zₙ := val G z_name
  -- Find the unique `a ∈ A ∩ G` and its `(D, α, r)` witness.
  have hDA_m : ZFSet.sep (fun p ↦ ∃ a ∈ A, P.Le p a) P.P ∈ M.carrier := by
    have _ := hAm; have _ := P.P_mem; have _ := P.le_mem
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) P.P_mem
  obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense _ hDA_m fun p hp ↦ by
    obtain ⟨d, hdD, hdp⟩ := hD_den p hp
    obtain ⟨a, haA, w, hw, hwd, hwa⟩ := hA_max d hdD
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, haA, hwa⟩, hwd.trans hdp⟩
  obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
  have haG : a ∈ G := hG.upward hpG (hAP haA) hpa
  have hσa_nice := apply_mem_codomain hfFf haA
  have hval_eq : val G σ_flat = val G (apply f_F a) := ZFSet.ext fun w ↦ by
    constructor
    · intro hw
      obtain ⟨c', r', hcr', hr'G, rfl⟩ := Forcing.mem_val.mp hw
      obtain ⟨_, a', ha'A, _, _, r, _, _, _, hr'a', hr'r, hmem_a', he⟩ :=
        ZFSet.mem_sep.mp hcr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have ha'_eq : a' = a := by
        by_contra hne
        obtain ⟨v, hv, hv1, hv2⟩ := hG.directed hr'G haG
        exact hA_inc a' ha'A a haA hne ⟨v, hG.subset hv, hv1.trans hr'a', hv2⟩
      subst ha'_eq
      exact Forcing.mem_val.mpr ⟨c', r, hmem_a', hG.upward hr'G
        (by obtain ⟨_, _, _, rp, heq'⟩ := ZFSet.mem_prod.mp
              (((mem_powersetIn hpKLM).mp hσa_nice).2 hmem_a')
            exact (ZFSet.pair_inj.mp heq').2 ▸ rp) hr'r, rfl⟩
    · intro hw
      obtain ⟨c', r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hw
      obtain ⟨c0, hc0, r0, hr0, heq'⟩ := ZFSet.mem_prod.mp
        (((mem_powersetIn hpKLM).mp hσa_nice).2 hcr)
      have ⟨he_c, he_r⟩ := ZFSet.pair_inj.mp heq'
      obtain ⟨r', hr'G, hr'a, hr'r⟩ := hG.directed haG hrG
      exact Forcing.mem_val.mpr ⟨c', r', ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨he_c ▸ hc0, hG.subset hr'G⟩,
         a, haA, c', he_c ▸ hc0, r, he_r ▸ hr0, r', hG.subset hr'G, hr'a, hr'r, hcr, rfl⟩,
        hr'G, rfl⟩
  obtain ⟨σD, hσD, α, hα_g, σr, hσr, hfa⟩ := hfFr a haA
  have hDM : σD ∈ M.carrier := TransitiveModel.trans hniceD_m hσD
  have hrM : σr ∈ M.carrier := TransitiveModel.trans hniceR_m hσr
  have hFM : apply f_F a ∈ M.carrier := TransitiveModel.trans hniceF_m hσa_nice
  have hαM : α ∈ M.carrier := TransitiveModel.trans ha1M hα_g
  have hρM_a : ∀ i, mkEnv σD α σr (apply f_F a) i ∈ M.carrier :=
    envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl
      · exact hσ_m
      · exact hDM
      · exact check_mem P.one_mem hαM
      · exact hrM
      · exact hFM
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
      · exact check_mem P.one_mem ha1M
      · exact check_mem P.one_mem hcb_lM
      · exact check_mem P.one_mem hfsM
      · exact check_mem P.one_mem omega_mem
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
      · exact check_mem P.one_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      · exact check_mem P.one_mem hcl_lM
  have hρN_a : ∀ i, IsName P.P (mkEnv σD α σr (apply f_F a) i) :=
    envOfList_forall (isName_empty P.P) fun w hw ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
      rcases hw with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl
      · exact hσ_n
      · exact hnice_name hfsM hσD
      · exact isName_check P.one_mem_P _
      · exact hnice_name (prod_mem hfsM ha1M) hσr
      · exact hnice_name (prod_mem hKm hLm) hσa_nice
      all_goals exact isName_check P.one_mem_P _
  obtain ⟨hCT, hF1, hF2⟩ :=
    (hmk_iff σD α σr (apply f_F a) hσD hα_g hσr hσa_nice G hG).mp
      ((truth_lemma hG φ hρM_a hρN_a).mpr ⟨a, haG, hfa⟩)
  -- Run the exact `IndExtBorelTowerRo.lean` rank induction using `hCT`, `hF1`, `hF2`.
  let W := (M.extend P hG).carrier
  let D_g := val G σD; let r_g := val G σr; let F_flat := val G σ_flat
  have hD_m : D_g ∈ W := (Name.mk hDM (hnice_name hfsM hσD)).value hG
  have hr_m : r_g ∈ W := (Name.mk hrM (hnice_name (prod_mem hfsM ha1M) hσr)).value hG
  have hα_W : α ∈ W := (subset_genericExtension P hG.one_mem) hαM
  have hσC_vM : val G σ_C ∈ W := (Name.mk hσ_m hσ_n).value hG
  have hF_eq : F_flat = val G (apply f_F a) := hval_eq
  let E_ct := (hasEval_of_codeTree hσC_vM hD_m hα_W hr_m hCT).choose
  have hCE_ev : HasEval W (cantorRealsIn W) (zfNat l) (val G σ_C) (apply E_ct ∅) :=
    ⟨hCT.1, hCT.2.1, (hasEval_of_codeTree hσC_vM hD_m hα_W hr_m hCT).choose_spec.2.2.2.2.2.2⟩
  have hrf := isFunction_of_isFunc hCT.2.2.2.2.1
  have hdom_r : dom r_g = D_g := dom_eq_of_isFunc hCT.2.2.2.2.1
  have hF_uniq : ∀ x ∈ K, ∀ y₁ ∈ L, ∀ y₂ ∈ L,
      ZFSet.pair x y₁ ∈ F_flat → ZFSet.pair x y₂ ∈ F_flat → y₁ = y₂ := by
    intro x _ y₁ _ y₂ _ h1 h2
    obtain ⟨s₁, _, l₁, _, β₁, _, he1, hC1, hr1⟩ := hF1 _ (hF_eq ▸ h1)
    obtain ⟨s₂, _, l₂, _, β₂, _, he2, hC2, hr2⟩ := hF1 _ (hF_eq ▸ h2)
    have hse := (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp he1).1.symm.trans
      (ZFSet.pair_inj.mp he2).1)).2
    subst hse
    have hβe : β₁ = β₂ := (apply_eq_of_mem hrf hr1).symm.trans (apply_eq_of_mem hrf hr2)
    rw [(ZFSet.pair_inj.mp he1).2, (ZFSet.pair_inj.mp he2).2,
      hCT.2.1 s₁ l₁ l₂ hC1 hC2, hβe]
  have hf_read_ext : ∀ (V' : Set ZFSet.{u}) [TransitiveModel V'], W ⊆ V' →
      ∀ q ∈ P.P, ∀ y' ∈ tuples V' (cantorRealsIn V') (zfNat l),
        q ∈ G ↔ evalCodeOn V' m (apply f_read q) (concatTuple n l zₙ y') := by
    intro V' _ hWV' q hq y' hy'
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    have hfq_m0 : apply f_read q ∈ W₀ :=
      apply_mem hf_mem (hMW₀ (TransitiveModel.trans P.P_mem hq))
    obtain ⟨BV', -, hBV'⟩ := hasEval_cantor_lift (hW₀W.trans hWV') hfq_m0 hB
    have hz' := cantor_tuples_sub hWV' n hz_W
    have hcy := concatTuple_mem_cantor (W := V') hz' hy'
    rw [evalCodeOn_padRight l hBV' hcy, dropLast_concatTuple (V := V') cantorRealsIn_mem hz' hy',
      hf_read q hq]
    exact evalCodeOn_mono_u hWV' (hW₀W hfq_m0)
      (hasEval_cantor_lift hW₀W hfq_m0 hB).choose_spec.2 hz_W
  have hsound_G : ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ q ∈ apply D_tab (ZFSet.pair (zfNat 0) s), q ∈ G →
      ZFSet.pair (ZFSet.pair (zfNat 0) s) (apply (apply Y_tab (ZFSet.pair (zfNat 0) s)) q) ∈
        F_flat := by
    intro s hs q hq hqG
    have hxK : ZFSet.pair (zfNat 0) s ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hs⟩
    have hxM : ZFSet.pair (zfNat 0) s ∈ M.carrier := TransitiveModel.trans hKm hxK
    have hfm_q := hDf _ hxK q hq
    have hmem := (truth_mem hG (check_mem P.one_mem (pair_mem hxM
      (apply_mem (apply_mem hYM hxM) (TransitiveModel.trans (apply_mem hD_tabM hxM) hq))))
      hσf_m (isName_check P.one_mem_P _) hσf_n).mpr ⟨q, hqG, hfm_q⟩
    rwa [val_check hG.one_mem _] at hmem
  have hget_lbl : ∀ s ∈ D_g, ∃ lbl ∈ codeLabel (zfNat l), ZFSet.pair s lbl ∈ val G σ_C :=
    fun s hs ↦ by
      rcases hCT.2.2.2.2.2.2.2 s hs with ⟨i, hi, j, hj, b, hb, hC'⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
      · exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           i, hi, j, hj, b, hb, rfl⟩)), hC'⟩
      · exact ⟨zfNat 0, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), hC'⟩
      · exact ⟨zfNat 1, ZFSet.mem_union.mpr
          (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))), hC'⟩
  have hcy : concatTuple n l zₙ y ∈ tuples W' (cantorRealsIn W') (zfNat m) :=
    concatTuple_mem_cantor (W := W') (cantor_tuples_sub hWW' n hz_W) hy
  obtain ⟨B', -, hEv'⟩ := hasEval_cantor_lift hWW' hσC_vM hCE_ev
  obtain ⟨_, _, E', hE'm, α', hα'm, r', hr'm, hce', hd0', hA'⟩ := hEv'
  have hrec_sound : ∀ β ∈ α, ∀ s ∈ D_g, s ∈ dom E' → ZFSet.pair s β ∈ r_g →
      (evalCodeOn W' m (apply (apply H β) (ZFSet.pair (zfNat 0) s))
        (concatTuple n l zₙ y) ↔ y ∈ apply E' s) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ s hsD hsE' hsr
      have hβa : β ∈ aleph1In M.carrier := hα_ord.isTransitive α hα_g hβ
      have hβm : β ∈ W₀ := TransitiveModel.trans hα_m hβa
      have hrm_b : restrict H β ∈ W₀ := restrict_mem hHm hβm
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := hCT.2.2.2.2.2.2.1 hsD
      have hxK : ZFSet.pair (zfNat 0) s ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hsf⟩
      have hchild_iff : ∀ s' ∈ finSeqs ZFSet.omega.{u}, s' ∈ dom E' →
          (∀ β', ZFSet.pair s' β' ∈ r_g → β' ∈ β) →
          (evalCodeOn W' m (childCode W₀ m f_read D_tab Y_tab E_tab (restrict H β) β (zfNat 0) s')
            (concatTuple n l zₙ y) ↔ s' ∈ D_g ∧ y ∈ apply E' s') := by
        intro s' hs'f hs'E' hlt
        have hx'K : ZFSet.pair (zfNat 0) s' ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hs'f⟩
        have hx'W₀ : ZFSet.pair (zfNat 0) s' ∈ W₀ := TransitiveModel.trans hKW₀ hx'K
        have hch := childCode_spec hm_pos hf_mem
          (fun q hq ↦ hf_sub_m q (hDP _ hx'K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx'K hq))
          (apply_mem hDW₀ hx'W₀) (apply_mem hYW₀ hx'W₀) (apply_mem hEW₀ hx'W₀)
          hrm_b hβm h0m₀ (TransitiveModel.trans hfs₀ hs'f) (hEj _ hx'K)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβa hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ'a) hx'K)).2)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβa hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact hH_ev β' hβ'a _ hx'K)
        rw [hch.2.2.2 W' (hW₀W.trans hWW') _ hcy]
        constructor
        · rintro ⟨q, hqD, lbl', β', hβ'β, hYq, hfq, hHev⟩
          have hqG := (hf_read_ext W' hWW' q (hDP _ hx'K hqD) y hy).mpr hfq
          have hmemF := hsound_G s' hs'f q hqD hqG
          rw [hYq] at hmemF
          obtain ⟨s'', hs''D, _, _, β'', hβ''α, heqF, _, hs''r⟩ := hF1 _ (hF_eq ▸ hmemF)
          have hse := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2
          have hβe := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2
          subst hse; subst hβe
          have hβ'a := hα_ord.isTransitive β hβa hβ'β
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β] at hHev
          exact ⟨hs''D, (ih β' hβ'β hβ''α s' hs''D hs'E' hs''r).mp hHev⟩
        · rintro ⟨hs'D, hys'⟩
          obtain ⟨β', hs'β'⟩ := mem_dom.mp (hdom_r.symm ▸ hs'D)
          have hβ'β : β' ∈ β := hlt β' hs'β'
          have hβ'a := hα_ord.isTransitive β hβa hβ'β
          obtain ⟨lbl, hlbl, hC'lbl⟩ := hget_lbl s' hs'D
          have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) s') (ZFSet.pair lbl β') ∈ F_flat :=
            hF_eq.symm ▸ hF2 s' hs'D lbl hlbl β'
              (hCT.2.2.1.isTransitive β hβ hβ'β) hC'lbl hs'β'
          obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx'K G hG (hF_uniq _ hx'K)
            (ZFSet.pair lbl β') (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) hmemF
          refine ⟨q, hqD, lbl, β', hβ'β, hYq,
            (hf_read_ext W' hWW' q (hDP _ hx'K hqD) y hy).mp hqG, ?_⟩
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β]
          exact (ih β' hβ'β (hCT.2.2.1.isTransitive β hβ hβ'β) s' hs'D hs'E' hs'β').mpr hys'
      have hβ_eq : apply r_g s = β := apply_eq_of_mem hrf hsr
      have hget_q : ∀ lbl ∈ codeLabel (zfNat l), ZFSet.pair s lbl ∈ val G σ_C →
          ∃ q ∈ apply D_tab (ZFSet.pair (zfNat 0) s), q ∈ G ∧
            apply (apply Y_tab (ZFSet.pair (zfNat 0) s)) q = ZFSet.pair lbl β :=
        fun lbl hlbl hC' ↦ hDhit _ hxK G hG (hF_uniq _ hxK) (ZFSet.pair lbl β)
          (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβa⟩)
          (show ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∈ F_flat from
            hF_eq.symm ▸ hF2 s hsD lbl hlbl β hβ hC' hsr)
      rw [hH_eval W' (hW₀W.trans hWW') β hβa (zfNat 0) h0w s hsf _ hcy]
      constructor
      · rintro ⟨q, hqD, hfq, hdisj⟩
        have hqG := (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mpr hfq
        have hmemF := hsound_G s hsf q hqD hqG
        rcases hdisj with ⟨hY0, hnot⟩ | ⟨hY1, j, hj, hevj⟩ | ⟨i, hil, j, b, hY2, hcyl⟩
        · rw [hY0] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, hC0, _⟩ := hF1 _ (hF_eq ▸ hmemF)
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h0l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hCT.2.2.2.2.2.2.2 s hsD with
              ⟨_, _, _, _, _, _, hC2⟩ | ⟨_, hs0D, γ, _, γ', hγ'γ, hsγ, hs0γ'⟩ | ⟨hC1, _⟩
          · exact (tag2_ne0_u (hCT.2.1 s _ _ hC2 (h0l ▸ hC0))).elim
          · rcases hce'.node s hsE' with
                ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨_, hs0E', _, hEs'⟩ | ⟨hC1', _⟩
            · exact (tag2_ne0_u (hCT.2.1 s _ _ hC2' (h0l ▸ hC0))).elim
            · rw [hEs', CaptureTraces.mem_neg]
              have hγe := apply_eq_of_mem hrf hsγ
              exact ⟨hy, fun hy0 ↦ hnot ((hchild_iff _ (snocSeq_mem_finSeqs hsf h0w) hs0E'
                fun β' hβ' ↦ by
                  have hβ'e := apply_eq_of_mem hrf hβ'
                  have hγ'e := apply_eq_of_mem hrf hs0γ'
                  rw [← hβ'e, hγ'e, ← hβ_eq, hγe]; exact hγ'γ).mpr ⟨hs0D, hy0⟩)⟩
            · exact (zfNat_injective (hCT.2.1 s _ _ (h0l ▸ hC0) hC1') |> Nat.noConfusion)
          · exact (zfNat_injective (hCT.2.1 s _ _ (h0l ▸ hC0) hC1) |> Nat.noConfusion)
        · rw [hY1] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, hC1, _⟩ := hF1 _ (hF_eq ▸ hmemF)
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h1l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hCT.2.2.2.2.2.2.2 s hsD with ⟨_, _, _, _, _, _, hC2⟩ | ⟨hC0, _⟩ | ⟨_, hsn⟩
          · exact (tag2_ne1_u (hCT.2.1 s _ _ hC2 (h1l ▸ hC1))).elim
          · exact (zfNat_injective (hCT.2.1 s _ _ hC0 (h1l ▸ hC1)) |> Nat.noConfusion)
          · rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨hC0', _⟩ | ⟨_, hsn', hEs'⟩
            · exact (tag2_ne1_u (hCT.2.1 s _ _ hC2' (h1l ▸ hC1))).elim
            · exact (zfNat_injective (hCT.2.1 s _ _ hC0' (h1l ▸ hC1)) |> Nat.noConfusion)
            · obtain ⟨_, γ, _, γ', hγ'γ, hsγ, hskγ'⟩ := hsn j hj
              have hch' := (hchild_iff _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                fun β' hβ' ↦ by
                  have hβ'e := apply_eq_of_mem hrf hβ'
                  have hγ'e := apply_eq_of_mem hrf hskγ'
                  have hγe := apply_eq_of_mem hrf hsγ
                  rw [← hβ'e, hγ'e, ← hβ_eq, hγe]; exact hγ'γ).mp hevj
              rw [hEs', ZFSet.mem_sep]; exact ⟨hy, j, hj, hch'.2⟩
        · rw [hY2] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, hC2, _⟩ := hF1 _ (hF_eq ▸ hmemF)
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h2l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hce'.node s hsE' with ⟨i', _, j', _, b', _, hC2', hEs'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
          · have hp := ZFSet.pair_inj.mp (hCT.2.1 s _ _ hC2' (h2l ▸ hC2))
            have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
            rw [hEs', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2]
            refine ⟨hy, ?_⟩
            rwa [apply_concatTuple_add' (l := n) (n := l) (z_l := zₙ) (v := y) hil] at hcyl
          · exact (tag2_ne0_u (hCT.2.1 s _ _ (h2l ▸ hC2) hC0')).elim
          · exact (tag2_ne1_u (hCT.2.1 s _ _ (h2l ▸ hC2) hC1')).elim
      · intro hys
        rcases hCT.2.2.2.2.2.2.2 s hsD with ⟨i, hi, j, hj, b, hb, hC2⟩ |
            ⟨hC0, hs0D, γ, _, γ', hγ'γ, hsγ, hs0γ'⟩ | ⟨hC1, hsn⟩
        · obtain ⟨i', rfl⟩ := index_cases hi
          obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
          obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
          have hlbl : ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i'.val)
              (ZFSet.pair (zfNat j') (zfNat b'))) ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
               _, hi, _, hj, _, hb, rfl⟩))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC2
          rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', hEs'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
          · have hp := ZFSet.pair_inj.mp (hCT.2.1 s _ _ hC2' hC2)
            have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
            rw [hEs', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2] at hys
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inr (.inr ⟨i'.val, i'.isLt, j', b', hYq, ?_⟩)⟩
            rw [apply_concatTuple_add' (l := n) (n := l) (z_l := zₙ) (v := y) i'.isLt]
            exact hys.2
          · exact (tag2_ne0_u (hCT.2.1 s _ _ hC2 hC0')).elim
          · exact (tag2_ne1_u (hCT.2.1 s _ _ hC2 hC1')).elim
        · have hlbl : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC0
          rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨_, hs0E', _, hEs'⟩ | ⟨hC1', _⟩
          · exact (tag2_ne0_u (hCT.2.1 s _ _ hC2' hC0)).elim
          · rw [hEs', CaptureTraces.mem_neg] at hys
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inl ⟨hYq, fun hch ↦ hys.2 ((hchild_iff _ (snocSeq_mem_finSeqs hsf h0w) hs0E'
                fun β' hβ' ↦ by
                  have hβ'e := apply_eq_of_mem hrf hβ'
                  have hγ'e := apply_eq_of_mem hrf hs0γ'
                  have hγe := apply_eq_of_mem hrf hsγ
                  rw [← hβ'e, hγ'e, ← hβ_eq, hγe]; exact hγ'γ).mp hch).2⟩⟩
          · exact (zfNat_injective (hCT.2.1 s _ _ hC0 hC1') |> Nat.noConfusion)
        · have hlbl : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC1
          rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨hC0', _⟩ | ⟨_, hsn', hEs'⟩
          · exact (tag2_ne1_u (hCT.2.1 s _ _ hC2' hC1)).elim
          · exact (zfNat_injective (hCT.2.1 s _ _ hC0' hC1) |> Nat.noConfusion)
          · rw [hEs', ZFSet.mem_sep] at hys
            obtain ⟨_, j, hj, hyj⟩ := hys
            obtain ⟨hskD, γ, _, γ', hγ'γ, hsγ, hskγ'⟩ := hsn j hj
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inr (.inl ⟨hYq, j, hj, (hchild_iff _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                fun β' hβ' ↦ by
                  have hβ'e := apply_eq_of_mem hrf hβ'
                  have hγ'e := apply_eq_of_mem hrf hskγ'
                  have hγe := apply_eq_of_mem hrf hsγ
                  rw [← hβ'e, hγ'e, ← hβ_eq, hγe]; exact hγ'γ).mpr ⟨hskD, hyj⟩⟩)⟩
  rw [hsp.2.2.2 W' (hW₀W.trans hWW') _ hcy,
    evalCodeOn_iff_of_hasEval ⟨hCT.1, hCT.2.1, E', hE'm, α', hα'm, r', hr'm, hce', hd0', hA'⟩]
  constructor
  · rintro ⟨q, hqD, lbl', β', _, hYq, hfq, hHev⟩
    have hqG := (hf_read_ext W' hWW' q (hDP _ hx0K hqD) y hy).mpr hfq
    have hmemF := hsound_G ∅ empty_mem_finSeqs_omega q hqD hqG
    rw [hYq] at hmemF
    obtain ⟨_, h0D, _, _, β'', hβ''α, heqF, _, h0r⟩ := hF1 _ (hF_eq ▸ hmemF)
    have hse := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2
    have hβe := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2
    subst hse; subst hβe
    exact hA' ▸ (hrec_sound β' hβ''α ∅ h0D hd0' h0r).mp hHev
  · intro hy'
    have h0D : ∅ ∈ D_g := hCT.2.2.2.2.2.1
    obtain ⟨β', h0β'⟩ := mem_dom.mp (hdom_r.symm ▸ h0D)
    have hβ'α : β' ∈ α := (ZFSet.pair_mem_prod.mp (hCT.2.2.2.2.1.1 h0β')).2
    have hβ'a : β' ∈ aleph1In M.carrier := hα_ord.isTransitive α hα_g hβ'α
    obtain ⟨lbl, hlbl, hC0⟩ := hget_lbl ∅ h0D
    have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) ∅) (ZFSet.pair lbl β') ∈ F_flat :=
      hF_eq.symm ▸ hF2 ∅ h0D lbl hlbl β' hβ'α hC0 h0β'
    obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx0K G hG (hF_uniq _ hx0K)
      (ZFSet.pair lbl β') (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) hmemF
    exact ⟨q, hqD, lbl, β', hβ'a, hYq,
      (hf_read_ext W' hWW' q (hDP _ hx0K hqD) y hy).mp hqG,
      (hrec_sound β' hβ'α ∅ h0D hd0' h0β').mpr (hA'.symm ▸ hy')⟩

/-! ### 2. `positive_of_fiber_pos` -/

/-- Generic worker for `positive_of_fiber_pos` avoiding `roPoset`/`RemapStageData` unfolding. -/
private theorem positive_of_fiber_pos_aux {W₀ Wₙ : Set ZFSet.{u}}
    [TransitiveModel W₀] [TransitiveModel Wₙ] (hW₀_n : W₀ ⊆ Wₙ)
    {X : ZFSet.{u}} (hx₀ : X ∈ W₀) (hXsub₀ : X ⊆ cantorRealsIn W₀)
    {n l : ℕ} (hn : 0 < n) {zₙ C_tot A_tot : ZFSet.{u}}
    (hzₙ : zₙ ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat n))
    (hCm : C_tot ∈ W₀)
    (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C_tot A_tot)
    (hnonpos : ∀ C_y A_y, C_y ∈ W₀ → HasEval W₀ X (zfNat n) C_y A_y →
      ¬ Positive W₀ X (zfNat n) A_y → ¬ evalCodeOn Wₙ n C_y zₙ)
    (hpos_fib : Positive Wₙ X (zfNat l)
      (ZFSet.sep (fun y ↦ evalCodeOn Wₙ (n + l) C_tot (concatTuple n l zₙ y))
        (tuples Wₙ X (zfNat l)))) :
    Positive W₀ X (zfNat (n + l)) (A_tot ∩ tuples W₀ X (zfNat (n + l))) := by
  have hlw₀ : zfNat.{u} l ∈ ZFSet.omega.{u} := zfNat_mem_omega l
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem hlw₀
  have hTl_eq : tuples Wₙ X (zfNat l) = tuples W₀ X (zfNat l) :=
    (tuples_eq (hW₀_n hx₀) hlw₀).trans (tuples_eq hx₀ hlw₀).symm
  intro E hEm hEX hEc
  have hEc_n : IsCountableIn Wₙ E := let ⟨f, hfm, hff⟩ := hEc; ⟨f, hW₀_n hfm, hff⟩
  obtain ⟨y, hyt_n, hyd, hya, hyS⟩ := hpos_fib E (hW₀_n hEm) hEX hEc_n
  have hyt : y ∈ tuples W₀ X (zfNat l) := hTl_eq ▸ hyt_n
  have hy_m₀ : y ∈ W₀ := TransitiveModel.trans (tuples_mem X hx₀ (zfNat l) hlm₀) hyt
  have hy_cr : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat l) :=
    tuples_sub_cantor hx₀ hXsub₀ _ hlw₀ hyt
  have hyeval : evalCodeOn Wₙ (n + l) C_tot (concatTuple n l zₙ y) :=
    (ZFSet.mem_sep.mp hyS).2
  obtain ⟨C_y, hCym, -, ⟨A_y, -, hEv_y⟩, hiff_y⟩ := exists_substConstTailCode hn hCm hEv hy_cr
  have hEv_y_X := hasEval_trace hx₀ hXsub₀ hEv_y
  have hpos_y : Positive W₀ X (zfNat n) (A_y ∩ tuples W₀ X (zfNat n)) := by
    by_contra hnp
    exact hnonpos C_y _ hCym hEv_y_X hnp ((hiff_y Wₙ hW₀_n _ hzₙ).mpr hyeval)
  have hr_m₀ : ran y ∈ W₀ := ran_mem hy_m₀
  have hE'_m : E ∪ ran y ∈ W₀ := union_mem hEm hr_m₀
  have hE'_X : E ∪ ran y ⊆ X := fun w hw ↦
    (ZFSet.mem_union.mp hw).elim (hEX ·) fun hr ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hr
      have hi_l : i ∈ zfNat l := (dom_eq_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)) ▸
        mem_dom.mpr ⟨w, hi⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)) hi]
      exact apply_mem_codomain ((mem_tuples hx₀ hlw₀).mp hyt) hi_l
  have hr_cnt : IsCountableIn W₀ (ran y) := by
    have hfun := isFunction_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)
    have hdom := dom_eq_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)
    let f_inv := ZFSet.pairSep (fun w i ↦ ZFSet.pair i w ∈ y) (ran y) ZFSet.omega.{u}
    have hf_m : f_inv ∈ W₀ := pairSep_mem (by zfdef) hr_m₀ omega_mem
    refine ⟨f_inv, hf_m, ⟨Filling.pairSep_subset, fun w hw ↦ ?_⟩, fun w₁ hw₁ w₂ hw₂ i _ h1 h2 ↦ ?_⟩
    · obtain ⟨i, hi⟩ := mem_ran.mp hw
      have hi_l : i ∈ zfNat l := hdom ▸ mem_dom.mpr ⟨w, hi⟩
      have hi_ω : i ∈ ZFSet.omega.{u} :=
        let ⟨i', he⟩ := index_cases hi_l; he ▸ zfNat_mem_omega i'.val
      refine ⟨i, Filling.pair_mem_pairSep.mpr ⟨hw, hi_ω, hi⟩, fun j hj ↦ ?_⟩
      have hjy := (Filling.pair_mem_pairSep.mp hj).2.2
      have hj_l : j ∈ zfNat l := hdom ▸ mem_dom.mpr ⟨w, hjy⟩
      have he1 := apply_eq_of_mem hfun hi
      have he2 := apply_eq_of_mem hfun hjy
      exact hyd j hj_l i hi_l (he2.trans he1.symm)
    · have hp1 := (Filling.pair_mem_pairSep.mp h1).2.2
      have hp2 := (Filling.pair_mem_pairSep.mp h2).2.2
      exact (apply_eq_of_mem hfun hp1).symm.trans (apply_eq_of_mem hfun hp2)
  have hE'_c : IsCountableIn W₀ (E ∪ ran y) :=
    isCountableIn_union hEm hr_m₀ hEc hr_cnt
  obtain ⟨z, hzt, hzd, hza, hzA⟩ := hpos_y (E ∪ ran y) hE'_m hE'_X hE'_c
  have hct := concatTuple_mem_tuples hx₀ hzt hyt
  have hge_eq : ∀ {i : ℕ} (hi : ¬ i < n) (hlt : i < n + l),
      apply (concatTuple n l z y) (zfNat i) = apply y (zfNat (i - n)) := fun {i} hi hlt ↦ by
    have h := apply_concatTuple_add' (l := n) (n := l) (z_l := z) (v := y) (i := i - n) (by omega)
    rwa [show n + (i - n) = i by omega] at h
  refine ⟨concatTuple n l z y, hct, ?_, ?_, ZFSet.mem_inter.mpr ⟨?_, hct⟩⟩
  · intro i hi j hj hij
    obtain ⟨i', rfl⟩ := index_cases hi; obtain ⟨j', rfl⟩ := index_cases hj
    by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
    · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' h2] at hij
      have := zfNat_injective (hzd _ (zfNat_mem_iff.mpr h1) _ (zfNat_mem_iff.mpr h2) hij)
      congr 1
    · rw [apply_concatTuple_lt' h1, hge_eq h2 j'.isLt] at hij
      exact (hza _ (zfNat_mem_iff.mpr h1) (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨zfNat (j'.val - n),
          hij.symm ▸ pair_apply_mem (isFunction_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)).symm ▸
              zfNat_mem_iff.mpr (by omega))⟩)))).elim
    · rw [hge_eq h1 i'.isLt, apply_concatTuple_lt' h2] at hij
      exact (hza _ (zfNat_mem_iff.mpr h2) (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨zfNat (i'.val - n),
          hij ▸ pair_apply_mem (isFunction_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ hlw₀).mp hyt)).symm ▸
              zfNat_mem_iff.mpr (by omega))⟩)))).elim
    · rw [hge_eq h1 i'.isLt, hge_eq h2 j'.isLt] at hij
      have := zfNat_injective (hyd _ (zfNat_mem_iff.mpr (by omega))
        _ (zfNat_mem_iff.mpr (by omega)) hij)
      congr 1; omega
  · intro i hi hm
    obtain ⟨i', rfl⟩ := index_cases hi
    by_cases h1 : i'.val < n
    · rw [apply_concatTuple_lt' h1] at hm
      exact hza _ (zfNat_mem_iff.mpr h1) (ZFSet.mem_union.mpr (.inl hm))
    · rw [hge_eq h1 i'.isLt] at hm
      exact hya _ (zfNat_mem_iff.mpr (by omega)) hm
  · have hz_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega n) hzt
    exact (evalCodeOn_iff_of_hasEval hEv).mp
      ((hiff_y W₀ (fun _ h ↦ h) z hz_cr).mp
        ((evalCodeOn_iff_of_hasEval hEv_y).mpr (ZFSet.mem_inter.mp hzA).1))

/-- If a `W₀`-Cantor code `C_tot` of arity `n + l` has a positive fiber on `c.X^l`
over some `Rₙ`-generic `Gₙ` projecting to `G₀`, then its trace on `c.X^(n + l)` is
positive in `W₀`. -/
theorem positive_of_fiber_pos {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {n l : ℕ} (hn : 0 < n)
    {G₀ Gₙ : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hGₙ : IsGeneric (roPoset (S.iters n).poset) Gₙ)
    (hproj₀ : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀)
    {C_tot A_tot : ZFSet.{u}}
    (hCm : C_tot ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (cantorRealsIn (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
      (zfNat (n + l)) C_tot A_tot)
    (hpos_fib : Positive (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier
      c.X (zfNat l)
      (ZFSet.sep (fun y ↦
        evalCodeOn (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier (n + l)
          C_tot (concatTuple n l (val Gₙ (iterZName S n)) y))
        (tuples (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier c.X (zfNat l)))) :
    Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat (n + l))
      (A_tot ∩ tuples (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
        c.X (zfNat (n + l))) := by
  have hMW₀ : s.middle.carrier ⊆ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier :=
    subset_genericExtension _ hG₀.one_mem
  have hGc : IsGeneric (roPoset (S.iters (0 + n)).poset) Gₙ := by simpa [Nat.zero_add] using hGₙ
  have hW₀_n : (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier ⊆
      (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier := by
    have hπ := R.toReadTableTower.proj 0 n
    have hsub := projImage_ext_sub hπ hGc
    have h1 : (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier =
        (s.middle.extend (roPoset (S.iters 0).poset) (projImage_generic hπ hGc)).carrier := by
      have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric (roPoset (S.iters 0).poset) H₁)
          (b : IsGeneric (roPoset (S.iters 0).poset) H₂),
          (s.middle.extend _ a).carrier = (s.middle.extend _ b).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux hproj₀.symm hG₀ (projImage_generic hπ hGc)
    have h2 : (s.middle.extend (roPoset (S.iters (0 + n)).poset) hGc).carrier =
        (s.middle.extend (roPoset (S.iters n).poset) hGₙ).carrier := by
      have aux : ∀ {a b : ℕ} (_ : a = b)
          (h1 : IsGeneric (roPoset (S.iters a).poset) Gₙ)
          (h2 : IsGeneric (roPoset (S.iters b).poset) Gₙ),
          (s.middle.extend _ h1).carrier = (s.middle.extend _ h2).carrier := by
        rintro _ _ rfl _ _; rfl
      exact aux (Nat.zero_add n) hGc hGₙ
    exact fun x hx ↦ h2 ▸ hsub (h1 ▸ hx)
  refine positive_of_fiber_pos_aux hW₀_n (hMW₀ (s.ground_sub c.mem_X))
    ((baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀))
    hn (iterZName_mem_tuples S n hGₙ) hCm hEv (fun C_y A_y hCy hEy hnp ↦ ?_) hpos_fib
  have hGc0 : IsGeneric (roPoset (S.iters (0 + n)).poset) Gₙ := hGc
  have hpr0 : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀ := hproj₀
  have hfail := R.code_nonpos_false 0 n G₀ hG₀ C_y A_y hCy hEy hnp Gₙ hGc0 hpr0
  have hd0 : dropFirst 0 n (val Gₙ (iterZName S (0 + n))) = val Gₙ (iterZName S n) := by
    have aux : ∀ {a b : ℕ} (_ : a = b)
        (h1 : IsGeneric (roPoset (S.iters a).poset) Gₙ)
        (h2 : IsGeneric (roPoset (S.iters b).poset) Gₙ),
        dropFirst 0 b (val Gₙ (iterZName S a)) = val Gₙ (iterZName S b) := by
      rintro _ _ rfl h1 h2
      exact dropFirst_zero_eq_fls cantorRealsIn_mem (iterZName_mem_tuples S _ h1)
    exact aux (Nat.zero_add n) hGc hGₙ
  have hcast_ev : ∀ {a b : ℕ} (_ : a = b)
      (h1 : IsGeneric (roPoset (S.iters a).poset) Gₙ)
      (h2 : IsGeneric (roPoset (S.iters b).poset) Gₙ) (z : ZFSet.{u}),
      evalCodeOn (s.middle.extend (roPoset (S.iters b).poset) h2).carrier n C_y z →
      evalCodeOn (s.middle.extend (roPoset (S.iters a).poset) h1).carrier n C_y z := by
    rintro _ _ rfl _ _ _; exact id
  exact fun hev ↦ hfail (hd0.symm ▸ hcast_ev (Nat.zero_add n) hGc0 hGₙ _ hev)

end TopologyByExample.Forcing.CaptureWideModels
