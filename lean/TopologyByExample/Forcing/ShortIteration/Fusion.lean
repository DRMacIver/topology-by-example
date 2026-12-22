/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Localize
public import TopologyByExample.Forcing.ShortIteration.Strategy

/-!
# Fusion against an opponent

In the usual fusion argument for an iteration of tree forcings a sequence of requirements is met one
by one. Here an opponent chooses the requirements during the construction, and the bounds obtained
are given by a strategy in the ground model. For iterated Sacks forcing this bounds a new function
on `ω × Y` along every ground model sequence in `Y`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeIterSchedule

section General

variable [TreeIteration.{u}]

/-- Suppose that every requirement `R n y b`, for a suitable `b ∈ Z` depending on the condition, can
be met while protecting finitely many coordinates. Then a strategy in the ground model
chooses `b` from the moves made so far, so that for every sequence of moves in the ground model a
single condition meets all requirements. -/
theorem treeIter_fusion_strategy (M : CTM.{u}) {β p Y Z : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (hY : Y ∈ M.carrier) (hZ : Z ∈ M.carrier) (hne : ∃ z, z ∈ Z)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : DefinablePred M.carrier (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)))
    (hm : ∀ n y b q r, (csIterPoset M (TreeIteration.spec M) hβ).Le r q →
      R n y b q → R n y b r)
    (hs : ∀ (n : ℕ), ∀ y ∈ Y, ∀ u, (csIterPoset M (TreeIteration.spec M) hβ).Le u p →
      ∀ F : Finset ZFSet.{u}, (∀ ξ ∈ F, ξ ∈ dom u) →
      ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q u ∧
        (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat n) q u) ∧
          ∃ b ∈ Z, R (zfNat n) y b q) :
    ∃ W ∈ M.carrier, ZFSet.IsFunc (finSeqs Y) Z W ∧
      ∀ s ∈ M.carrier, ZFSet.IsFunc ZFSet.omega Y s →
        ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧ ∀ k : ℕ,
          R (zfNat k) (apply s (zfNat k)) (apply W (restrict s (zfNat (k + 1)))) q := by
  classical
  let P := csIterPoset M (TreeIteration.spec M) hβ
  let A := ZFSet.sep (fun u ↦ P.Le u p) P.P
  let B := finSeqs (rows M.carrier β)
  let X := ZFSet.prod A B
  have ht := M.model.trans
  have hn := M.model.nonempty
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hβM := csIter_mem_M (TreeIteration.spec M) hβ
  have hA : A ∈ M.carrier := by
    have h : Definable1 M.carrier (fun u ↦ P.Le u p) :=
      ((P.delta0_le 1 0).spec (ht P.P_mem hp)).toDefinable
    exact sep_mem_of_definable h P.P_mem
  have hB : B ∈ M.carrier := finSeqs_mem_of_mem (rows_mem hβM)
  have hX : X ∈ M.carrier := prod_mem hA hB
  have hpA : p ∈ A := ZFSet.mem_sep.mpr ⟨hp, .refl hp⟩
  have he : (∅ : ZFSet.{u}) ∈ B := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  let T (_ _ : ZFSet.{u}) : Prop := True
  have hT : Definable2 M.carrier T :=
    (Delta0Pred.eq hn 0 0).toDefinable.of_iff fun _ _ ↦ iff_of_true rfl trivial
  let S (n x y x' z : ZFSet.{u}) := ∃ u ∈ A, ∃ h ∈ B, ∃ q ∈ A, ∃ h' ∈ B,
    x = ZFSet.pair u h ∧ x' = ZFSet.pair q h' ∧ Step M hβ T n u h q h' ∧ R n y z q
  have hS : DefinablePred M.carrier (fun ρ ↦ S (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :=
    (DefinablePred.bex_const ht hA (DefinablePred.bex_const ht hB (DefinablePred.bex_const ht hA
      (DefinablePred.bex_const ht hB ((Delta0Pred.isPair ht hn 3 2 5).toDefinable.and
        ((Delta0Pred.isPair ht hn 1 0 7).toDefinable.and
          (((step_def M hβ hT).reindex (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0)).and
            (hR.reindex (fun | 0 => 4 | 1 => 6 | 2 => 8 | _ => 1))))))))).of_iff
              fun _ _ ↦ Iff.rfl
  obtain ⟨W, hW, hWf, hWs⟩ := exists_strategy hX hY hZ (ZFSet.pair_mem_prod.mpr ⟨hpA, he⟩) hne hS
    (by
      intro n hn x hx y hy
      obtain ⟨u, hu, h, hh, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨hu', hup⟩ := ZFSet.mem_sep.mp hu
      have hspec := (mem_csIterP (TreeIteration.spec M) hβ).mp hu'
      obtain ⟨h', hh', hrec⟩ := record_support hβM hspec.2.2.1 hspec.2.2.2.1 hh
      have hf := finite_marked hspec.2.2.1 hh i
      obtain ⟨q, hq, hkeep, b, hb, hr⟩ := hs i y hy u hup hf.toFinset
        (fun _ hx ↦ (hf.mem_toFinset.mp hx).1)
      have hqA : q ∈ A := ZFSet.mem_sep.mpr ⟨hq.mem_left, hq.trans hup⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hqA, hh'⟩, b, hb, u, hu, h, hh, q, hqA, h', hh', rfl,
        rfl, ⟨hq, trivial, hrec, fun ξ _ h hξ ↦ hkeep ξ hξ (hf.mem_toFinset.mpr h)⟩, hr⟩)
  refine ⟨W, hW, hWf, fun s hsM hsf ↦ ?_⟩
  obtain ⟨t, htM, htf, ht0, hts⟩ := hWs s hsM hsf
  let First (n a : ZFSet.{u}) := ∃ b ∈ B, ∃ z ∈ X, z = ZFSet.pair a b ∧ ZFSet.pair n z ∈ t
  have hd : Definable2 M.carrier First := (Delta0Pred.bex_const ht hB (Delta0Pred.bex_const ht hX
    ((Delta0Pred.isPair ht hn 3 1 0).and (Delta0Pred.pair_mem_const ht hn htM 2 0)))).toDefinable
  obtain ⟨f, hf, hfF, hfs⟩ := exists_selector_of_definable hω hA hd fun n hn ↦ by
    have hv := apply_mem_codomain htf hn
    obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp hv
    exact ⟨a, ha, b, hb, _, hv, he, pair_apply_mem (isFunction_of_isFunc htf)
      ((dom_eq_of_isFunc htf).symm ▸ hn)⟩
  have hgx (i : ℕ) : ∃ b, apply t (zfNat i) = ZFSet.pair (apply f (zfNat i)) b := by
    obtain ⟨b, -, _, -, he, hz⟩ := hfs _ (zfNat_mem_omega i)
    exact ⟨b, (apply_eq_of_mem (isFunction_of_isFunc htf) hz).trans he⟩
  choose g hg using hgx
  have hf0 : apply f ∅ = p := (ZFSet.pair_inj.mp ((hg 0).symm.trans ht0)).1
  have hstep (i : ℕ) : Step M hβ T (zfNat i) (apply f (zfNat i)) (g i)
      (apply f (zfNat (i + 1))) (g (i + 1)) ∧ R (zfNat i) (apply s (zfNat i))
        (apply W (restrict s (zfNat (i + 1)))) (apply f (zfNat (i + 1))) := by
    obtain ⟨u, -, h, -, q, -, h', -, h1, h2, h3, h4⟩ := hts i
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg i).symm.trans h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hg (i + 1)).symm.trans h2)
    exact ⟨h3, h4⟩
  have hF : ZFSet.IsFunc ZFSet.omega P.P f := by
    refine ⟨fun z hz ↦ ?_, hfF.2⟩
    obtain ⟨i, hi, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.sep_subset hq⟩
  obtain ⟨q, -, -, hq⟩ := treeIterFusion M hβ hf hF (fun n hn ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact (hstep i).1.1) (eventual M hβ hF g fun i ↦ (hstep i).1)
  exact ⟨q, hf0 ▸ hq _ ZFSet.omega_zero, fun k ↦
    hm _ _ _ _ q (hq _ (zfNat_mem_omega (k + 1))) (hstep k).2⟩

end General

section Sacks

attribute [local instance] sacksTreeIteration

private theorem decides_iff {M : CTM.{u}} {P : ForcingPoset M.carrier} {τ a b : ZFSet.{u}}
    (hτ : τ ∈ M.carrier) (hτN : IsName P.P τ) (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric P H) : ZFSet.pair a b ∈ val H τ ↔
      ∃ w ∈ H, ForcesMem P w (opairName P.one (check P.one a) (check P.one b)) τ := by
  have hv : val H (opairName P.one (check P.one a) (check P.one b)) = ZFSet.pair a b := by
    rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem]
  rw [← hv]
  exact truth_mem hH (opairName_mem P.one_mem (check_mem P.one_mem ha) (check_mem P.one_mem hb)) hτ
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) (isName_check P.one_mem_P _)) hτN

/-- Let `f : ω × Y → ω` and `x` satisfy a bounded formula in the iterated Sacks extension. There is
a strategy `W` in the ground model such that, for every sequence `s` in `Y` from the ground model,
some generic extension has witnesses `f'` and `x'` of the same formula with `f' (k, s k)` bounded
by the answer of `W` to the first `k + 1` terms of `s`. -/
theorem sacksIter_bounding_strategy (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {Y f x : ZFSet.{u}} (hY : Y ∈ M.carrier)
    (hf : f ∈ (M.extend _ hG).carrier) (hx : x ∈ (M.extend _ hG).carrier)
    (hff : ZFSet.IsFunc (ZFSet.prod ZFSet.omega Y) ZFSet.omega f)
    {Q : (ℕ → ZFSet.{u}) → Prop} (hQ : PureDelta0 Q) {c : ℕ → ZFSet.{u}}
    (hc : ∀ i, c i ∈ M.carrier) (hQx : Q (envCons x (envCons f c))) :
    ∃ W ∈ M.carrier, ZFSet.IsFunc (finSeqs Y) ZFSet.omega W ∧
      ∀ s ∈ M.carrier, ZFSet.IsFunc ZFSet.omega Y s →
        ∃ (H : Set ZFSet.{u}) (hH : IsGeneric (sacksIterPoset M) H),
          ∃ x' ∈ (M.extend _ hH).carrier, ∃ f' ∈ (M.extend _ hH).carrier,
            ZFSet.IsFunc (ZFSet.prod ZFSet.omega Y) ZFSet.omega f' ∧
              Q (envCons x' (envCons f' c)) ∧ ∀ k : ℕ,
                apply f' (ZFSet.pair (zfNat k) (apply s (zfNat k))) ⊆
                  apply W (restrict s (zfNat (k + 1))) := by
  let P := sacksIterPoset M
  have ht := M.model.trans
  have hβ : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hD := prod_mem hω hY
  have h0 := P.one_mem
  obtain ⟨σ, hσ, hσN, rfl⟩ := hx
  obtain ⟨τ, hτ, hτN, rfl⟩ := hf
  let d : ℕ → ZFSet.{u} := envCons (ZFSet.prod ZFSet.omega Y) (envCons ZFSet.omega c)
  have hd (i : ℕ) : d i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [hD, hω, hc i]
  let env : ℕ → ZFSet.{u} := envCons σ (envCons τ fun i ↦ check P.one (d i))
  have hEnv (i : ℕ) : env i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [hσ, hτ, check_mem h0 (hd i)]
  have hEnvN (i : ℕ) : IsName P.P (env i) := by
    rcases i with _ | _ | i
    exacts [hσN, hτN, isName_check P.one_mem_P _]
  have hval {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
      val H ∘ env = envCons (val H σ) (envCons (val H τ) d) := by
    funext i
    rcases i with _ | _ | i
    exacts [rfl, rfl, val_check hH.one_mem _]
  obtain ⟨φ, -, hφ⟩ := (PureDelta0.isFunc.{u} 2 3 1).and
    (hQ.reindex (fun | 0 => 0 | 1 => 1 | i + 2 => i + 4))
  have hcomp (a b : ZFSet.{u}) : (envCons a (envCons b d) ∘
      fun | 0 => 0 | 1 => 1 | i + 2 => i + 4) = envCons a (envCons b c) := by
    funext i
    rcases i with _ | _ | i <;> rfl
  have hreal {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
      Realize (M.extend P hH).carrier φ (val H ∘ env) ↔
        ZFSet.IsFunc (ZFSet.prod ZFSet.omega Y) ZFSet.omega (val H τ) ∧
          Q (envCons (val H σ) (envCons (val H τ) c)) := by
    refine (hφ _ (M.extend P hH).model.trans (val H ∘ env)
      fun i ↦ ⟨_, hEnv i, hEnvN i, rfl⟩).trans ?_
    rw [hval hH, hcomp]
    rfl
  obtain ⟨p, hpG, hpφ⟩ := (truth_lemma hG φ hEnv hEnvN).mp ((hreal hG).mpr ⟨hff, hQx⟩)
  have hgood {H : Set ZFSet.{u}} (hH : IsGeneric P H) (hpH : p ∈ H) :=
    (hreal hH).mp ((truth_lemma hH φ hEnv hEnvN).mpr ⟨p, hpH, hpφ⟩)
  let Dec (w a b : ZFSet.{u}) : Prop :=
    ForcesMem P w (opairName P.one (check P.one a) (check P.one b)) τ
  have hDec : Definable3 M.carrier Dec := definable3_forcesPairMem_public P hτ
  let R₀ (n y b w : ZFSet.{u}) : Prop :=
    ∃ a ∈ ZFSet.omega, a ⊆ b ∧ ∃ z ∈ ZFSet.prod ZFSet.omega Y, z = ZFSet.pair n y ∧ Dec w z a
  have hR₀ : DefinablePred M.carrier (fun ρ ↦ R₀ (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.bex_const ht hω ((PureDelta0.subset 0 3).toDefinablePred.and
      (DefinablePred.bex_const ht hD ((PureDelta0.isPair 2 3 0).toDefinablePred.and
        (hDec.reindex (fun | 0 => 5 | 1 => 0 | _ => 1)))))).of_iff fun _ _ ↦ Iff.rfl
  let R (n y b q : ZFSet.{u}) : Prop := ∀ r ∈ P.P, P.Le r q → ∃ w ∈ P.P, P.Le w r ∧ R₀ n y b w
  have hR : DefinablePred M.carrier (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
    (DefinablePred.ball_const ht P.P_mem ((P.delta0_le 0 4).toDefinable.imp
      (DefinablePred.bex_const ht P.P_mem ((P.delta0_le 0 1).toDefinable.and
        (hR₀.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | _ => 0)))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨W, hW, hWf, hWs⟩ := treeIter_fusion_strategy M hβ (hG.subset hpG) hY hω
    ⟨_, ZFSet.omega_zero⟩ hR (fun n y b q r hrq h t ht htr ↦ h t ht (htr.trans hrq))
    (fun n y hy v hvp F hF ↦ by
      have hz : ZFSet.pair (zfNat n) y ∈ ZFSet.prod ZFSet.omega Y :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hy⟩
      let D := ZFSet.sep (fun w ↦ ∃ a ∈ ZFSet.omega, Dec w (ZFSet.pair (zfNat n) y) a) P.P
      have hDM : D ∈ M.carrier := sep_mem_of_definable ((DefinablePred.bex_const ht hω
        ((hDec.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec (ht hD hz))).of_iff
          fun _ _ ↦ Iff.rfl) P.P_mem
      have hDp : IsPredenseBelow P D v := by
        intro r hrv
        obtain ⟨H, hH, hrH⟩ := exists_generic M P hrv.mem_left
        have hF := (hgood hH (hH.upward hrH (hG.subset hpG) (hrv.trans hvp))).1
        have ha := apply_mem_codomain hF hz
        obtain ⟨t, htH, htD⟩ := (decides_iff hτ hτN (ht hD hz) (ht hω ha) hH).mp
          (pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hz))
        obtain ⟨w, hwH, hwr, hwt⟩ := hH.directed hrH htH
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hH.subset hwH, _, ha, htD.mono hwt⟩, w, hH.subset hwH, hwr,
          .refl (hH.subset hwH)⟩
      obtain ⟨q, hqv, hkeep, e, he, heq⟩ :=
        sacksIter_keep_predense_finite M hβ hvp.mem_left n F hF hDM hDp
      have hpick (j) : ∃ a : ℕ, Dec (e j) (ZFSet.pair (zfNat n) y) (zfNat a) := by
        obtain ⟨-, a, ha, h⟩ := ZFSet.mem_sep.mp (he j)
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
        exact ⟨a, h⟩
      choose a ha using hpick
      refine ⟨q, hqv, hkeep, _, zfNat_mem_omega (Finset.univ.sup a), fun r _ hrq ↦ ?_⟩
      obtain ⟨w', hw', w, hw, hwr, hww⟩ := heq r hrq
      obtain ⟨j, rfl⟩ := mem_finRangeZF.mp hw'
      exact ⟨w, hw, hwr, _, zfNat_mem_omega (a j),
        zfNat_subset_iff.mpr (Finset.le_sup (Finset.mem_univ j)), _, hz, rfl, (ha j).mono hww⟩)
  refine ⟨W, hW, hWf, fun s hs hsf ↦ ?_⟩
  obtain ⟨q, hqp, hq⟩ := hWs s hs hsf
  obtain ⟨H, hH, hqH⟩ := exists_generic M P hqp.mem_left
  obtain ⟨h1, h2⟩ := hgood hH (hH.upward hqH (hG.subset hpG) hqp)
  refine ⟨H, hH, _, ⟨σ, hσ, hσN, rfl⟩, _, ⟨τ, hτ, hτN, rfl⟩, h1, h2, fun k ↦ ?_⟩
  have hbM := ht hω (apply_mem_codomain hWf (prefix_mem_finSeqs hsf (k + 1)).2)
  have hkM := ht hω (zfNat_mem_omega k)
  have hyM := ht hY (apply_mem_codomain hsf (zfNat_mem_omega k))
  have hR₁ : Definable1 M.carrier (R₀ (zfNat k) (apply s (zfNat k))
    (apply W (restrict s (zfNat (k + 1))))) := ((hR₀.spec hkM).spec hyM).spec hbM
  obtain ⟨w, hwH, ⟨a, haω, hab, z, hz, rfl, hwa⟩, -⟩ :=
    hH.meets_definable_denseBelow hqH hR₁ (hq k)
  have := (decides_iff hτ hτN (ht hD hz) (ht hω haω) hH).mpr ⟨w, hwH, hwa⟩
  rwa [apply_eq_of_mem (isFunction_of_isFunc h1) this]

end Sacks

end TopologyByExample.Forcing
