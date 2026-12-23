/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.Lift
public import TopologyByExample.Forcing.CaptureHull.Bridge
public import TopologyByExample.Forcing.CapturePatterns.Size
import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.CohenSymmetry.Bounds
import TopologyByExample.Forcing.Layer018

/-!
# Long-limit `ℵ₁`-sized elementary panes and fixed codes

Builds an `ℵ₁`-sized `CaptureHull.Pane M.carrier θ K` containing a given `ℵ₁`-sized set of
parameters such that `a := K ∩ ω₂^M` is a limit ordinal of cofinality `ω₁` strictly below
`ω₂^M` and closed under a ground bounding function `f : ω₂^M → ω₂^M`.

Also proves:
1. `hullGen_inter_kappa_eq`: lifting a `Pane` through an `ℵ₂`-cc forcing preserving `ω₁` and `ω₂`
   keeps `hullGen P K G ∩ ω₂ = K ∩ ω₂`.
2. `bridge_fixes_node` and `bridge_fixes_binary_souslin_tree`: any `CaptureHull.Bridge` fixes
   every node in `2^{<ω₁}` and every binary Souslin tree in its domain.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureStages

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {θ K : ZFSet.{u}}

/-- One-step Skolem closure preserves cardinality `≤ ℵ₁`. -/
private theorem size_aleph1_skolemStep {A R Y : ZFSet.{u}}
    (hAM : A ∈ M.carrier) (hRM : R ∈ M.carrier) (hYM : Y ∈ M.carrier) (hYA : Y ⊆ A)
    (hWO : IsStrictWellOrder A R)
    (hYsz : HasInjectionIn M.carrier Y (aleph1In M.carrier)) :
    HasInjectionIn M.carrier (skolemStep A R (finSeqs A) (satRel A) Y) (aleph1In M.carrier) := by
  let a₁ := aleph1In M.carrier
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have ha₁C : IsCardinalIn M.carrier a₁ := isCardinalIn_aleph1In
  have hw₁ : ZFSet.omega.{u} ⊆ a₁ := omega_subset_aleph1In
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hCM : codedFormulas.{u} ∈ M.carrier := codedFormulas_mem
  have hFM : finSeqs A ∈ M.carrier := finSeqs_mem_of_mem hAM
  have hSM : satRel A ∈ M.carrier := satRel_mem hAM
  have hFYM : finSeqs Y ∈ M.carrier := finSeqs_mem_of_mem hYM
  have hFYsz : HasInjectionIn M.carrier (finSeqs Y) a₁ :=
    hasInjectionIn_trans hFYM (finSeqs_mem_of_mem ha₁) ha₁
      (hasInjectionIn_finSeqs_map hYM ha₁ hYsz)
      (hasInjectionIn_finSeqs_card ha₁ ha₁C hw₁ (finSeqs_mem_of_mem ha₁))
  let D := ZFSet.prod codedFormulas.{u} (finSeqs Y)
  have hDM : D ∈ M.carrier := prod_mem hCM hFYM
  have hDsz : HasInjectionIn M.carrier D a₁ :=
    CapturePatterns.size_product 1 hCM hFYM
      (hasInjectionIn_trans hCM hW ha₁ isCountableIn_codedFormulas
        (hasInjectionIn_of_subset hW hw₁))
      hFYsz
  let Z := ZFSet.sep (fun x ↦
    ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs A,
      (∀ p ∈ s, ∃ k v, p = ZFSet.pair k v ∧ v ∈ Y) ∧
      (∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
      (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
        ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
          ZFSet.pair c s' ∉ satRel A)) A
  have hZM : Z ∈ M.carrier := by
    have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
          (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
          (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
            ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
      PureDelta0.bex 6 (PureDelta0.bex 4
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
          ((PureDelta0.bex 5
              ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
           (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
            (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
              (PureDelta0.pair_mem 3 0 8).not)))))))
    have hD1 := hWit.toDefinable1 (M := M.carrier)
      [A, R, finSeqs A, satRel A, Y, codedFormulas.{u}, ZFSet.omega.{u}]
      (fun z hz ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact sep_mem_of_definable (hD1.of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hZsz : HasInjectionIn M.carrier Z a₁ := by
    rcases ZFSet.eq_empty_or_nonempty Z with hZ0 | ⟨x₀, hx₀Z⟩
    · rw [hZ0]; exact hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)
    · let g := ZFSet.sep (fun pr ↦ ∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs Y, ∃ x ∈ Z,
          pr = ZFSet.pair (ZFSet.pair c s) x ∧
          ((∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧ ZFSet.pair c s' ∈ satRel A) ∧
           (∀ x' ∈ A, ZFSet.pair x' x ∈ R →
             ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
               ZFSet.pair c s' ∉ satRel A) ∨
           ((∀ y ∈ A, ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y s s' →
               ZFSet.pair c s' ∉ satRel A) ∧ x = x₀)))
        (ZFSet.prod D Z)
      have hx₀M := TransitiveModel.trans hZM hx₀Z
      have hgM : g ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
            ∃ c ∈ ρ 1, ∃ s ∈ ρ 2, ∃ x ∈ ρ 3,
              (∃ cs x', ρ 0 = ZFSet.pair cs x' ∧ cs = ZFSet.pair c s ∧ x' = x) ∧
              (((∃ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x s s' ∧ ZFSet.pair c s' ∈ ρ 7) ∧
                (∀ x' ∈ ρ 6, ZFSet.pair x' x ∈ ρ 8 →
                  ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) x' s s' → ZFSet.pair c s' ∉ ρ 7)) ∨
               ((∀ y ∈ ρ 6, ∀ s' ∈ ρ 4, IsConsFinSeq (ρ 5) (ρ 6) y s s' →
                   ZFSet.pair c s' ∉ ρ 7) ∧ x = ρ 9))) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.bex_pair 3 ((PureDelta0.isPair 4 3 1).and (PureDelta0.eq 0 2))).and
              (((PureDelta0.bex 7 ((pureDelta0_isConsFinSeq 9 10 1 2 0).and
                  (PureDelta0.pair_mem 3 0 11))).and
                (PureDelta0.ball 9 ((PureDelta0.pair_mem 0 1 12).imp
                  (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 10 11 1 3 0).imp
                    (PureDelta0.pair_mem 4 0 12).not))))).or
               ((PureDelta0.ball 9 (PureDelta0.ball 8 ((pureDelta0_isConsFinSeq 10 11 1 3 0).imp
                  (PureDelta0.pair_mem 4 0 12).not))).and (PureDelta0.eq 0 12))))))
        have hD1 := hRaw.toDefinable1 (M := M.carrier)
          [codedFormulas.{u}, finSeqs Y, Z, finSeqs A, ZFSet.omega.{u}, A, satRel A, R, x₀]
          (fun z hz ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact sep_mem_of_definable (hD1.of_iff fun ρ _ ↦ by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun c ↦ and_congr_right fun _ ↦
            exists_congr fun s ↦ and_congr_right fun _ ↦
            exists_congr fun x ↦ and_congr_right fun _ ↦
            and_congr ?_ Iff.rfl
          exact ⟨fun ⟨cs, x', h1, h2, h3⟩ ↦ by rw [h2, h3] at h1; exact h1,
            fun h1 ↦ ⟨ZFSet.pair c s, x, h1, rfl, rfl⟩⟩) (prod_mem hDM hZM)
      have hSurj : HasSurjectionIn M.carrier D Z := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun cs hcs ↦ ?_⟩, fun x hxZ ↦ ?_⟩
        · obtain ⟨c, hcC, s, hsFY, rfl⟩ := ZFSet.mem_prod.mp hcs
          have hsFA : s ∈ finSeqs A := by
            obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsFY
            exact mem_finSeqs.mpr ⟨n, hnW,
              ⟨fun p hp ↦ by
                obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
                exact ZFSet.pair_mem_prod.mpr ⟨hj, hYA hv⟩, hsF.2⟩⟩
          by_cases hex : ∃ y ∈ A, ∃ s' ∈ finSeqs A,
              IsConsFinSeq ZFSet.omega.{u} A y s s' ∧ ZFSet.pair c s' ∈ satRel A
          · let S : Set { z : ZFSet.{u} // z ∈ A } :=
              { y | ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A y.val s s' ∧
                  ZFSet.pair c s' ∈ satRel A }
            have hSne : S.Nonempty := let ⟨y, hyA, h⟩ := hex; ⟨⟨y, hyA⟩, h⟩
            let ySub := hWO.2.2.2.2.min S hSne
            let y := ySub.val
            have hyA : y ∈ A := ySub.property
            have hyWit := hWO.2.2.2.2.min_mem S hSne
            have hyMin : ∀ x' ∈ A, ZFSet.pair x' y ∈ R →
                ∀ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x' s s' →
                  ZFSet.pair c s' ∉ satRel A := fun x' hx' hlt s' hs' hcons hsat ↦
              hWO.2.2.2.2.not_lt_min S (x := ⟨x', hx'⟩) ⟨s', hs', hcons, hsat⟩ hlt
            have hyZ : y ∈ Z := ZFSet.mem_sep.mpr ⟨hyA, c, hcC, s, hsFA, fun p hp ↦ by
              obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsFY
              obtain ⟨j, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
              exact ⟨j, v, rfl, hv⟩, hyWit, hyMin⟩
            refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hyZ⟩,
              c, hcC, s, hsFY, y, hyZ, rfl, .inl ⟨hyWit, hyMin⟩⟩, fun y' hy' ↦ ?_⟩
            obtain ⟨_, c', _, s', _, _, hy'Z, hp, ⟨hy'Wit, hy'Min⟩ | ⟨hNo, _⟩⟩ :=
              ZFSet.mem_sep.mp hy'
            · obtain ⟨hcsEq, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              have hy'A : y' ∈ A := (ZFSet.mem_sep.mp hy'Z).1
              rcases hWO.2.2.2.1 y' hy'A y hyA with hlt | heq | hgt
              · obtain ⟨s', hs', hcons', hsat'⟩ := hy'Wit
                exact (hyMin y' hy'A hlt s' hs' hcons' hsat').elim
              · exact heq
              · obtain ⟨s', hs', hcons', hsat'⟩ := hyWit
                exact (hy'Min y hyA hgt s' hs' hcons' hsat').elim
            · obtain ⟨hcsEq, _⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              obtain ⟨s', hs', hcons', hsat'⟩ := hyWit
              exact (hNo y hyA s' hs' hcons' hsat').elim
          · push Not at hex
            refine ⟨x₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcs, hx₀Z⟩,
              c, hcC, s, hsFY, x₀, hx₀Z, rfl, .inr ⟨hex, rfl⟩⟩, fun y' hy' ↦ ?_⟩
            obtain ⟨_, c', _, s', _, _, hy'Z, hp, ⟨⟨s', hs', hcons', hsat'⟩, _⟩ | ⟨_, rfl⟩⟩ :=
              ZFSet.mem_sep.mp hy'
            · obtain ⟨hcsEq, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hcsEq
              exact (hex y' (ZFSet.mem_sep.mp hy'Z).1 s' hs' hcons' hsat').elim
            · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨_, c, hcC, s, hsFA, hRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxZ
          have hsFY : s ∈ finSeqs Y := by
            obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsFA
            exact mem_finSeqs.mpr ⟨n, hnW,
              ⟨fun p hp ↦ by
                obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
                obtain ⟨_, _, hp', hvY⟩ := hRng (ZFSet.pair j v) hp
                obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp'
                exact ZFSet.pair_mem_prod.mpr ⟨hj, hvY⟩, hsF.2⟩⟩
          exact ⟨ZFSet.pair c s, ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hcC, hsFY⟩, hxZ⟩,
              c, hcC, s, hsFY, x, hxZ, rfl, .inl ⟨hWit, hMin⟩⟩⟩
      exact hasInjectionIn_trans hZM hDM ha₁
        (hasInjectionIn_of_hasSurjectionIn hZM hDM hSurj) hDsz
  exact hasInjectionIn_union_of_card ha₁ ha₁C hw₁ hYM hZM hYsz hZsz

/-- `skolemHull A R X` has size at most `ℵ₁` whenever `X ⊆ A` has size at most `ℵ₁`. -/
theorem size_aleph1_skolemHull {A R X : ZFSet.{u}}
    (hAM : A ∈ M.carrier) (hRM : R ∈ M.carrier) (hXM : X ∈ M.carrier) (hXA : X ⊆ A)
    (hWO : IsStrictWellOrder A R)
    (hXsz : HasInjectionIn M.carrier X (aleph1In M.carrier)) :
    HasInjectionIn M.carrier (skolemHull A R X) (aleph1In M.carrier) := by
  let a₁ := aleph1In M.carrier
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have ha₁C : IsCardinalIn M.carrier a₁ := isCardinalIn_aleph1In
  have hw₁ : ZFSet.omega.{u} ⊆ a₁ := omega_subset_aleph1In
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
        (ρ 0 ∈ Y ∨
         (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
           (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
           (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
             ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) := by
    have hWit : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        ∃ c ∈ ρ 6, ∃ s ∈ ρ 3, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ ρ 5) ∧
          (∃ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 4) ∧
          (∀ x' ∈ ρ 1, ZFSet.pair x' (ρ 0) ∈ ρ 2 →
            ∀ s' ∈ ρ 3, IsConsFinSeq (ρ 7) (ρ 1) x' s s' → ZFSet.pair c s' ∉ ρ 4)) :=
      PureDelta0.bex 6 (PureDelta0.bex 4
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 10))).and
          ((PureDelta0.bex 5
              ((pureDelta0_isConsFinSeq 10 4 3 1 0).and (PureDelta0.pair_mem 2 0 7))).and
           (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 3 5).imp
            (PureDelta0.ball 6 ((pureDelta0_isConsFinSeq 11 5 1 2 0).imp
              (PureDelta0.pair_mem 3 0 8).not)))))))
    let shift : ℕ → ℕ
      | 0 => 2 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 0 | 6 => 10 | _ => 11
    exact ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.mem 2 0).or (hWit.reindex shift))))))
  let l := [A, R, finSeqs A, satRel A, X, codedFormulas.{u}, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ M.carrier := fun z hz ↦ by
    have := codedFormulas_mem (M := M.carrier)
    have := finSeqs_mem_of_mem hAM
    have := satRel_mem hAM
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hAM l hl
  let Gr := wfRecGraph (skolemRecStep A R (finSeqs A) (satRel A) X) ZFSet.omega.{u}
  have hGrM : Gr ∈ M.carrier := wfRecGraph_mem hGM hGDef hW
  have hGrFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran Gr) Gr := by
    refine ⟨fun p hp ↦ ?_, fun k hk ↦ ?_⟩
    · obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hp⟩⟩
    · refine ⟨wfRec _ k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy ↦ ?_⟩
      obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hStageMem : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ∈ M.carrier := fun n ↦
    TransitiveModel.trans (ran_mem hGrM) (mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hStageSub : ∀ n : ℕ,
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n) ⊆ A := fun n x hx ↦ by
    rw [wfRec_eq] at hx; exact (ZFSet.mem_sep.mp hx).1
  have hStageSz : ∀ n : ℕ,
      HasInjectionIn M.carrier
        (wfRec (skolemRecStep A R (finSeqs A) (satRel A) X) (zfNat.{u} n)) a₁ := by
    intro n; induction n with
    | zero => rw [skolemRecStep_wfRec_zero hXA]; exact hXsz
    | succ n ih =>
      rw [skolemRecStep_wfRec_succ]
      exact size_aleph1_skolemStep hAM hRM (hStageMem n) (hStageSub n) hWO ih
  have hGr_sz : HasInjectionIn M.carrier ZFSet.omega.{u} a₁ :=
    hasInjectionIn_of_subset hW hw₁
  have hres := hasInjectionIn_sUnion_of_indexed_card ha₁ ha₁C hw₁ hW hGr_sz hGrM
    (isFunction_of_isFunc hGrFunc) (dom_eq_of_isFunc hGrFunc) fun k hk ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      rw [apply_eq_of_mem (isFunction_of_isFunc hGrFunc)
        (mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)]
      exact hStageSz n
  exact hres

/-- A transitive set of ordinals contained in `κ` has `K ∩ κ` transitive when `K ≺ H(θ)` and
`ω₁ ⊆ K`. -/
private theorem pane_inter_kappa_isOrdinal {K : ZFSet.{u}}
    (hK : Pane M.carrier θ K) :
    (K ∩ aleph2In M.carrier).IsOrdinal := by
  have hκOrd : (aleph2In M.carrier).IsOrdinal := isOrdinal_aleph2In
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun α hα β hβα ↦ ?_, fun α hα ↦ hκOrd.mem (ZFSet.mem_inter.mp hα).2⟩
  obtain ⟨hαK, hακ⟩ := ZFSet.mem_inter.mp hα
  have hβκ : β ∈ aleph2In M.carrier := hκOrd.mem_trans hβα hακ
  have hαsz : HasInjectionIn M.carrier α (aleph1In M.carrier) :=
    hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hακ
  exact ZFSet.mem_inter.mpr ⟨hK.small hαK hαsz hβα, hβκ⟩

/-- Recursive step building an `ω₁`-chain of Skolem hulls closed under suprema in `ω₂`. -/
private noncomputable def paneStep (H R Z₀ κ α g : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if α = ∅ then skolemHull H R Z₀
    else if ZFSet.sUnion α ∈ α then
      skolemHull H R (insert (ZFSet.sUnion (apply g (ZFSet.sUnion α) ∩ κ))
        (apply g (ZFSet.sUnion α)))
    else ZFSet.sUnion (ran g)

private theorem paneStep_mem {H R Z₀ κ α g : ZFSet.{u}}
    (hHM : H ∈ M.carrier) (hRM : R ∈ M.carrier) (hZ₀M : Z₀ ∈ M.carrier)
    (hκ : κ ∈ M.carrier) (hα : α ∈ M.carrier) (hg : g ∈ M.carrier) :
    paneStep H R Z₀ κ α g ∈ M.carrier := by
  unfold paneStep
  split_ifs
  · exact skolemHull_mem_general hHM hRM hZ₀M
  · have hprev := apply_mem hg (sUnion_mem hα)
    exact skolemHull_mem_general hHM hRM
      (insert_mem (sUnion_mem (inter_mem hprev hκ)) hprev)
  · exact sUnion_mem (ran_mem hg)

private theorem paneStep_def {H R Z₀ κ : ZFSet.{u}}
    (hHM : H ∈ M.carrier) (hRM : R ∈ M.carrier) (hZ₀M : Z₀ ∈ M.carrier)
    (hκ : κ ∈ M.carrier) :
    Definable3 M.carrier (fun α g y ↦ y = paneStep H R Z₀ κ α g) := by
  have hsk := definable2_skolemHull (M := M.carrier) hHM hRM
  have hSU : Definable2 M.carrier (fun A U ↦ U = ZFSet.sUnion A) := by
    have hd : Definable2 M.carrier (fun A U ↦
        ∀ x ∈ M.carrier, x ∈ U ↔ ∃ s ∈ A, x ∈ s) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = ZFSet.sUnion (ρ 0)
    constructor
    · intro hiff; ext x; by_cases hx : x ∈ M.carrier
      · rw [hiff x hx, ZFSet.mem_sUnion]
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hx (TransitiveModel.trans (sUnion_mem (hρ 0)) h)).elim⟩
    · intro he x _; rw [he, ZFSet.mem_sUnion]
  have hR : Definable2 M.carrier (fun g rg ↦ ran g = rg) := by
    have hd : Definable2 M.carrier (fun g rg ↦
        ∀ y ∈ M.carrier, y ∈ rg ↔ ∃ x ∈ M.carrier, ZFSet.pair x y ∈ g) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ran (ρ 0) = ρ 1
    constructor
    · intro hiff; ext y; by_cases hy : y ∈ M.carrier
      · rw [mem_ran, hiff y hy]
        exact ⟨fun ⟨x, h⟩ ↦ ⟨x, TransitiveModel.trans
            (TransitiveModel.trans (TransitiveModel.trans (hρ 0) h)
              (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), h⟩,
          fun ⟨x, _, h⟩ ↦ ⟨x, h⟩⟩
      · exact ⟨fun h ↦ (hy (TransitiveModel.trans (ran_mem (hρ 0)) h)).elim,
          fun h ↦ (hy (TransitiveModel.trans (hρ 1) h)).elim⟩
    · intro he y _; rw [← he, mem_ran]
      exact ⟨fun ⟨x, h⟩ ↦ ⟨x,
          TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans (hρ 0) h)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl), h⟩,
        fun ⟨x, _, h⟩ ↦ ⟨x, h⟩⟩
  have hdef : Definable3 M.carrier (fun α g y ↦
      (α = ∅ ∧ y = skolemHull H R Z₀) ∨
      (α ≠ ∅ ∧ (∃ β ∈ α, β = ZFSet.sUnion α ∧
        ∃ U ∈ M.carrier, U = apply g β ∧
        ∃ Uk ∈ M.carrier, (∀ x ∈ M.carrier, x ∈ Uk ↔ x ∈ U ∧ x ∈ κ) ∧
        ∃ γ ∈ M.carrier, γ = ZFSet.sUnion Uk ∧
        ∃ W ∈ M.carrier, (∀ x ∈ M.carrier, x ∈ W ↔ x = γ ∨ x ∈ U) ∧
        y = skolemHull H R W)) ∨
      (α ≠ ∅ ∧ (¬ ∃ β ∈ α, β = ZFSet.sUnion α) ∧
        ∃ rg ∈ M.carrier, ran g = rg ∧ y = ZFSet.sUnion rg)) := by
    have hsk0 := skolemHull_mem_general hHM hRM hZ₀M
    zfdef [hsk, CaptureIteration.apply_def (V := M.carrier), hSU, hR]
  refine hdef.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 2 = paneStep H R Z₀ κ (ρ 0) (ρ 1)
  unfold paneStep
  by_cases h0 : ρ 0 = ∅
  · simp [h0]
  · by_cases hs : ZFSet.sUnion (ρ 0) ∈ ρ 0
    · have hsm := sUnion_mem (hρ 0)
      have hUm := apply_mem (hρ 1) hsm
      have hUkm := inter_mem hUm hκ
      have hgm := sUnion_mem hUkm
      have hWm := insert_mem hgm hUm
      constructor
      · rintro (⟨h, _⟩ |
          ⟨-, β, -, rfl, U, -, rfl, Uk, hUkm', hUkiff, γ, -, rfl, W, hWm', hWiff, hy⟩ |
          ⟨-, hn, _⟩)
        · exact (h0 h).elim
        · have hUkeq : Uk = apply (ρ 1) (ZFSet.sUnion (ρ 0)) ∩ κ := by
            ext x; by_cases hx : x ∈ M.carrier
            · rw [hUkiff x hx, ZFSet.mem_inter]
            · exact ⟨fun h ↦ (hx (TransitiveModel.trans hUkm' h)).elim,
                fun h ↦ (hx (TransitiveModel.trans hUkm h)).elim⟩
          have hWeq : W = insert (ZFSet.sUnion Uk) (apply (ρ 1) (ZFSet.sUnion (ρ 0))) := by
            ext x; by_cases hx : x ∈ M.carrier
            · rw [hWiff x hx, ZFSet.mem_insert_iff]
            · exact ⟨fun h ↦ (hx (TransitiveModel.trans hWm' h)).elim,
                fun h ↦ (hx (TransitiveModel.trans (hUkeq ▸ hWm) h)).elim⟩
          rw [hWeq, hUkeq] at hy; simp [h0, hs, hy]
        · exact (hn ⟨_, hs, rfl⟩).elim
      · intro hy; simp only [h0, hs, ↓reduceIte] at hy
        exact .inr (.inl ⟨h0, _, hs, rfl, _, hUm, rfl, _, hUkm,
          fun _ _ ↦ ZFSet.mem_inter, _, hgm, rfl, _, hWm,
          fun _ _ ↦ ZFSet.mem_insert_iff, hy⟩)
    · constructor
      · rintro (⟨h, _⟩ | ⟨-, β, hβ, rfl, _⟩ | ⟨-, -, rg, -, rfl, hy⟩)
        · exact (h0 h).elim
        · exact (hs hβ).elim
        · simp [h0, hs, hy]
      · intro hy; simp only [h0, hs, ↓reduceIte] at hy
        exact .inr (.inr ⟨h0, fun ⟨_, hβ, he⟩ ↦ hs (he ▸ hβ), _, ran_mem (hρ 1), rfl, hy⟩)

private theorem sUnion_inter_aleph2_mem {U : ZFSet.{u}}
    (hUm : U ∈ M.carrier) (hUsz : HasInjectionIn M.carrier U (aleph1In M.carrier)) :
    ZFSet.sUnion (U ∩ aleph2In M.carrier) ∈ aleph2In M.carrier := by
  let a₁ := aleph1In M.carrier
  let κ := aleph2In M.carrier
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hSUm : U ∩ κ ∈ M.carrier := inter_mem hUm hκ
  have hSUsz : HasInjectionIn M.carrier (U ∩ κ) a₁ :=
    hasInjectionIn_trans hSUm hUm ha₁
      (hasInjectionIn_of_subset hSUm (fun _ h ↦ (ZFSet.mem_inter.mp h).1)) hUsz
  rcases ZFSet.eq_empty_or_nonempty (U ∩ κ) with hempty | ⟨u, hu⟩
  · rw [hempty, show (∅ : ZFSet.{u}).sUnion = ∅ by ext x; simp]
    exact isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
      (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In)
  · obtain ⟨h2reg, _⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
      ha₁ isCardinalIn_aleph1In omega_subset_aleph1In
    obtain ⟨g, hgm, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hSUm ha₁ hu hSUsz
    have hgk : a₁.IsFunc κ g := ⟨fun z hz ↦ by
      obtain ⟨ξ, hξ, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hgs.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, (ZFSet.mem_inter.mp hx).2⟩, hgs.1.2⟩
    obtain ⟨β, hβκ, hbd⟩ := h2reg.2.2 a₁ aleph1In_mem_aleph2In g hgm hgk
    have hsub_β : ZFSet.sUnion (U ∩ κ) ⊆ β := fun y hy ↦ by
      obtain ⟨x, hx, hyx⟩ := ZFSet.mem_sUnion.mp hy
      obtain ⟨ξ, hξ, hξx⟩ := hgs.2 x hx
      exact (isOrdinal_aleph2In.mem hβκ).mem_trans hyx
        (apply_eq_of_mem (isFunction_of_isFunc hgs.1) hξx ▸ hbd ξ hξ)
    have ho_s : (ZFSet.sUnion (U ∩ κ)).IsOrdinal :=
      isOrdinal_sUnion fun _ hx ↦ isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hx).2
    rcases (ho_s.subset_iff_eq_or_mem (isOrdinal_aleph2In.mem hβκ)).mp hsub_β with heq | hlt
    · exact heq ▸ hβκ
    · exact isOrdinal_aleph2In.mem_trans hlt hβκ

private theorem paneStep_zero (H R Z₀ κ g : ZFSet.{u}) :
    paneStep H R Z₀ κ ∅ g = skolemHull H R Z₀ := by
  simp [paneStep]

private theorem paneStep_succ (H R Z₀ κ α g : ZFSet.{u}) (hs : ZFSet.sUnion α ∈ α) :
    paneStep H R Z₀ κ α g =
      skolemHull H R (insert (ZFSet.sUnion (apply g (ZFSet.sUnion α) ∩ κ))
        (apply g (ZFSet.sUnion α))) := by
  have h0 : α ≠ ∅ := by rintro rfl; exact ZFSet.notMem_empty _ hs
  simp [paneStep, h0, hs]

private theorem paneStep_limit (H R Z₀ κ α g : ZFSet.{u}) (h0 : α ≠ ∅)
    (hs : ZFSet.sUnion α ∉ α) :
    paneStep H R Z₀ κ α g = ZFSet.sUnion (ran g) := by
  simp [paneStep, h0, hs]

private theorem paneChain_props {θ H R Z₀ : ZFSet.{u}}
    (_hθM : θ ∈ M.carrier) (_hθReg : IsRegularCardinalIn M.carrier θ)
    (hHM : H ∈ M.carrier) (hHtr : ∀ y ∈ H, ∀ x ∈ y, x ∈ H)
    (hRM : R ∈ M.carrier) (hWO : IsStrictWellOrder H R)
    (hZ₀M : Z₀ ∈ M.carrier) (hZ₀H : Z₀ ⊆ H)
    (hZ₀sz : HasInjectionIn M.carrier Z₀ (aleph1In M.carrier))
    (hκH : aleph2In M.carrier ∈ H) :
    let stepF := paneStep H R Z₀ (aleph2In M.carrier)
    let seq := wfRec stepF
    (∀ α ∈ aleph1In M.carrier, seq α ∈ M.carrier) ∧
    (∀ α ∈ aleph1In M.carrier, seq α ⊆ H ∧ HasInjectionIn M.carrier (seq α) (aleph1In M.carrier)) ∧
    (∀ α ∈ aleph1In M.carrier, Z₀ ⊆ seq α) ∧
    (∀ α β, β ∈ α → α ∈ aleph1In M.carrier → seq β ⊆ seq α) := by
  let a₁ := aleph1In M.carrier
  let κ := aleph2In M.carrier
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have ha₁C : IsCardinalIn M.carrier a₁ := isCardinalIn_aleph1In
  have hw₁ : ZFSet.omega.{u} ⊆ a₁ := omega_subset_aleph1In
  let stepF := paneStep H R Z₀ κ
  have hstep_mem : ∀ α ∈ M.carrier, ∀ g ∈ M.carrier, stepF α g ∈ M.carrier :=
    fun _ hα _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα hg
  have hstep_def : Definable3 M.carrier (fun α g y ↦ y = stepF α g) :=
    paneStep_def hHM hRM hZ₀M hκ
  let seq := wfRec stepF
  have hseqM : ∀ α ∈ a₁, seq α ∈ M.carrier := fun α hα ↦
    wfRec_mem hstep_mem hstep_def (TransitiveModel.trans ha₁ hα)
  have hseq_subH : ∀ α ∈ a₁, seq α ⊆ H ∧ HasInjectionIn M.carrier (seq α) a₁ := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · rw [h0, paneStep_zero]
        exact ⟨skolemHull_subset_ambient,
          size_aleph1_skolemHull hHM hRM hZ₀M hZ₀H hWO hZ₀sz⟩
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (csIter_isFunction_wfRecGraph _ _)
              (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          rw [hprev]
          have hβα₁ := isOrdinal_aleph1In.mem_trans hs hα
          obtain ⟨hsub_prev, hsz_prev⟩ := ih (ZFSet.sUnion α) hs hβα₁
          have hγk := sUnion_inter_aleph2_mem (hseqM _ hβα₁) hsz_prev
          have hγH := hHtr _ hκH _ hγk
          have hins_sub : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ))
              (seq (ZFSet.sUnion α)) ⊆ H := fun x hx ↦
            (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hγH) (fun h ↦ hsub_prev h)
          have hγM := TransitiveModel.trans hκ hγk
          have hins_sz : HasInjectionIn M.carrier
              (insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α))) a₁ := by
            have heq : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)) (seq (ZFSet.sUnion α)) =
                {ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ)} ∪ seq (ZFSet.sUnion α) := by
              ext x; simp [ZFSet.mem_insert_iff, ZFSet.mem_union]
            rw [heq]
            exact hasInjectionIn_union_of_card ha₁ ha₁C hw₁ (singleton_mem hγM) (hseqM _ hβα₁)
              (hasInjectionIn_trans (singleton_mem hγM) omega_mem ha₁
                (isCountableIn_singleton hγM) (hasInjectionIn_of_subset omega_mem hw₁))
              hsz_prev
          exact ⟨skolemHull_subset_ambient,
            size_aleph1_skolemHull hHM hRM (insert_mem hγM (hseqM _ hβα₁)) hins_sub hWO hins_sz⟩
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          refine ⟨fun x hx ↦ ?_, ?_⟩
          · obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
            obtain ⟨β, hβY⟩ := mem_ran.mp hY
            obtain ⟨β', hβ', he⟩ := mem_wfRecGraph.mp hβY
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact (ih β hβ' (isOrdinal_aleph1In.mem_trans hβ' hα)).1 hxY
          · have hGαM : wfRecGraph stepF α ∈ M.carrier :=
              wfRecGraph_mem hstep_mem hstep_def (TransitiveModel.trans ha₁ hα)
            have hGαfn := csIter_isFunction_wfRecGraph stepF α
            have hGαd : dom (wfRecGraph stepF α) = α := by
              ext β; rw [mem_dom]; constructor
              · rintro ⟨Y, h⟩; obtain ⟨β', hβ', he⟩ := mem_wfRecGraph.mp h
                exact (ZFSet.pair_inj.mp he).1 ▸ hβ'
              · intro hβ; exact ⟨seq β, mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩⟩
            exact hasInjectionIn_sUnion_of_indexed_card ha₁ ha₁C hw₁
              (TransitiveModel.trans ha₁ hα)
              (hasInjectionIn_trans (TransitiveModel.trans ha₁ hα) omega_mem ha₁
                (hasInjectionIn_of_mem_cardSuccIn omega_mem hα)
                (hasInjectionIn_of_subset omega_mem hw₁))
              hGαM hGαfn hGαd fun β hβ ↦ by
                rw [apply_eq_of_mem hGαfn (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)]
                exact (ih β hβ (isOrdinal_aleph1In.mem_trans hβ hα)).2
  have hγ_mem : ∀ α ∈ a₁, ZFSet.sUnion (seq α ∩ κ) ∈ κ := fun α hα ↦
    sUnion_inter_aleph2_mem (hseqM α hα) (hseq_subH α hα).2
  have hseq_base : ∀ α ∈ a₁, Z₀ ⊆ seq α := by
    intro α hα
    induction α using ZFSet.inductionOn with
    | h α ih =>
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · rw [h0, paneStep_zero]; exact skolemHull_subset_base hZ₀H
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hβα₁ := isOrdinal_aleph1In.mem_trans hs hα
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (csIter_isFunction_wfRecGraph _ _)
              (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          rw [hprev]
          have hsub : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ))
              (seq (ZFSet.sUnion α)) ⊆ H := fun x hx ↦
            (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ h ▸ hHtr _ hκH _ (hγ_mem _ hβα₁))
              (fun h ↦ (hseq_subH _ hβα₁).1 h)
          exact fun x hx ↦ skolemHull_subset_base hsub
            (ZFSet.mem_insert_of_mem _ (ih _ hs hβα₁ hx))
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          have h0α : ∅ ∈ α := by
            rcases CaptureStages.split (isOrdinal_aleph1In.mem hα) with rfl | ⟨β, he, hβo⟩ | hl
            · exact (h0 rfl).elim
            · exact (hs (by rw [he, CaptureStages.previous hβo]; exact ZFSet.mem_insert _ _)).elim
            · exact hl.1
          intro x hx
          refine ZFSet.mem_sUnion.mpr ⟨seq ∅, mem_ran.mpr ⟨∅,
            mem_wfRecGraph.mpr ⟨∅, h0α, rfl⟩⟩, ?_⟩
          have h0eq : seq ∅ = skolemHull H R Z₀ :=
            (wfRec_eq stepF ∅).trans (paneStep_zero H R Z₀ κ _)
          rw [h0eq]
          exact skolemHull_subset_base hZ₀H hx
  have hseq_mono : ∀ α β, β ∈ α → α ∈ a₁ → seq β ⊆ seq α := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro β hβα hα
      have hweq : seq α = paneStep H R Z₀ κ α (wfRecGraph stepF α) := wfRec_eq stepF α
      rw [hweq]
      by_cases h0 : α = ∅
      · exact (ZFSet.notMem_empty β (h0 ▸ hβα)).elim
      · by_cases hs : ZFSet.sUnion α ∈ α
        · rw [paneStep_succ _ _ _ _ _ _ hs]
          have hprev : apply (wfRecGraph stepF α) (ZFSet.sUnion α) = seq (ZFSet.sUnion α) :=
            apply_eq_of_mem (csIter_isFunction_wfRecGraph _ _)
              (mem_wfRecGraph.mpr ⟨_, hs, rfl⟩)
          rw [hprev]
          have hβle : β = ZFSet.sUnion α ∨ β ∈ ZFSet.sUnion α := by
            have hsub : β ⊆ ZFSet.sUnion α := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨β, hβα, hz⟩
            exact ((isOrdinal_aleph1In.mem (isOrdinal_aleph1In.mem_trans hβα hα))
              |>.subset_iff_eq_or_mem (isOrdinal_aleph1In.mem (isOrdinal_aleph1In.mem_trans hs hα)))
              |>.mp hsub
          have h1 : seq β ⊆ seq (ZFSet.sUnion α) :=
            hβle.elim (fun h ↦ h ▸ subset_rfl) fun h ↦
              ih (ZFSet.sUnion α) hs β h (isOrdinal_aleph1In.mem_trans hs hα)
          have hsub : insert (ZFSet.sUnion (seq (ZFSet.sUnion α) ∩ κ))
              (seq (ZFSet.sUnion α)) ⊆ H := fun x hx ↦
            (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ h ▸ hHtr _ hκH _ (hγ_mem _ (isOrdinal_aleph1In.mem_trans hs hα)))
              (fun h ↦ (hseq_subH _ (isOrdinal_aleph1In.mem_trans hs hα)).1 h)
          exact fun x hx ↦ skolemHull_subset_base hsub (ZFSet.mem_insert_of_mem _ (h1 hx))
        · rw [paneStep_limit _ _ _ _ _ _ h0 hs]
          intro x hx
          exact ZFSet.mem_sUnion.mpr ⟨seq β, mem_ran.mpr ⟨β,
            mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩⟩, hx⟩
  exact ⟨hseqM, hseq_subH, hseq_base, hseq_mono⟩

private theorem paneChain_elem {H R Z₀ : ZFSet.{u}}
    (hWO : IsStrictWellOrder H R)
    (hseq_subH : ∀ α ∈ aleph1In M.carrier,
      wfRec (paneStep H R Z₀ (aleph2In M.carrier)) α ⊆ H ∧
      HasInjectionIn M.carrier
        (wfRec (paneStep H R Z₀ (aleph2In M.carrier)) α) (aleph1In M.carrier))
    (hseq_base : ∀ α ∈ aleph1In M.carrier,
      Z₀ ⊆ wfRec (paneStep H R Z₀ (aleph2In M.carrier)) α)
    (hseq_mono : ∀ α β, β ∈ α → α ∈ aleph1In M.carrier →
      wfRec (paneStep H R Z₀ (aleph2In M.carrier)) β ⊆
      wfRec (paneStep H R Z₀ (aleph2In M.carrier)) α)
    (h0Z₀ : ∅ ∈ Z₀) :
    let stepF := paneStep H R Z₀ (aleph2In M.carrier)
    let seq := wfRec stepF
    let K := ZFSet.sUnion (ran (wfRecGraph stepF (aleph1In M.carrier)))
    (∀ α ∈ aleph1In M.carrier, α = ∅ ∨ ZFSet.sUnion α ∈ α → IsElemSubmodel H (seq α)) ∧
    IsElemSubmodel H K := by
  let a₁ := aleph1In M.carrier
  let stepF := paneStep H R Z₀ (aleph2In M.carrier)
  let seq := wfRec stepF
  let Gr := wfRecGraph stepF a₁
  let K := ZFSet.sUnion (ran Gr)
  have h0a₁ : ∅ ∈ a₁ := isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have hK_subH : K ⊆ H := fun x hx ↦ by
    obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨α, hαY⟩ := mem_ran.mp hY
    obtain ⟨α', hα', he⟩ := mem_wfRecGraph.mp hαY
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (hseq_subH α hα').1 hxY
  have hmemK : ∀ {α x : ZFSet.{u}}, α ∈ a₁ → x ∈ seq α → x ∈ K := fun {α _} hα hx ↦
    ZFSet.mem_sUnion.mpr ⟨seq α, mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩, hx⟩
  have hseq_elem : ∀ α ∈ a₁, α = ∅ ∨ ZFSet.sUnion α ∈ α → IsElemSubmodel H (seq α) := by
    intro α _ hcase
    have hweq : seq α = paneStep H R Z₀ (aleph2In M.carrier) α (wfRecGraph stepF α) :=
      wfRec_eq stepF α
    rw [hweq]
    rcases hcase with rfl | hs
    · rw [paneStep_zero]
      exact ⟨skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
    · rw [paneStep_succ _ _ _ _ _ _ hs]
      exact ⟨skolemHull_subset_ambient, fun φ ρ hρ ↦ skolemHull_realize_iff hWO φ ρ hρ⟩
  refine ⟨hseq_elem, hK_subH, fun φ ρ hρ ↦ ?_⟩
  induction φ generalizing ρ with
  | eq i j => rfl
  | mem i j => rfl
  | and φ₁ φ₂ ih₁ ih₂ => exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | not φ ih => exact not_congr (ih ρ hρ)
  | ex φ ih =>
    constructor
    · rintro ⟨x, hxK, hxR⟩
      exact ⟨x, hK_subH hxK,
        (ih (envCons x ρ) (fun i ↦ by cases i <;> [exact hxK; exact hρ _])).mp hxR⟩
    · intro ⟨x, hxH, hxR⟩
      let m := φ.freeBound
      have hfin : ∀ k : ℕ, ∃ α ∈ a₁, ∀ i < k, ρ i ∈ seq α := by
        intro k; induction k with
        | zero => exact ⟨∅, h0a₁, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ihk =>
          obtain ⟨α, hα, hαk⟩ := ihk
          obtain ⟨Y, hY, hρY⟩ := ZFSet.mem_sUnion.mp (hρ k)
          obtain ⟨β, hβY⟩ := mem_ran.mp hY
          obtain ⟨β', hβ', he⟩ := mem_wfRecGraph.mp hβY
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous
              (isOrdinal_aleph1In.mem hβ') with hlt | rfl | hgt
          · exact ⟨β, hβ', fun i hi ↦ by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
              · exact hseq_mono β α hlt hβ' (hαk i hi)
              · exact hρY⟩
          · exact ⟨α, hα, fun i hi ↦ by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
              · exact hαk i hi
              · exact hρY⟩
          · exact ⟨α, hα, fun i hi ↦ by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
              · exact hαk i hi
              · exact hseq_mono α β hgt hα hρY⟩
      obtain ⟨α, hα, hαm⟩ := hfin (m + 1)
      let α' := insert α α
      have hα'a₁ : α' ∈ a₁ := isLimitOrdinal_aleph1In.2.2 α hα
      have hα'_succ : ZFSet.sUnion α' ∈ α' := by
        rw [CaptureStages.previous (isOrdinal_aleph1In.mem hα)]; exact ZFSet.mem_insert α α
      let ρ' : ℕ → ZFSet.{u} := fun i ↦ if i < m + 1 then ρ i else ∅
      have hρ' : ∀ i, ρ' i ∈ seq α' := fun i ↦ by
        dsimp only [ρ']; split_ifs with hi
        · exact hseq_mono α' α (ZFSet.mem_insert α α) hα'a₁ (hαm i hi)
        · exact hseq_base α' hα'a₁ h0Z₀
      have hxR' : Realize { z | z ∈ H } (.ex φ) ρ' := ⟨x, hxH,
        (realize_congr_freeBound (M := { z | z ∈ H }) (φ := φ)
          (ρ₁ := envCons x ρ) (ρ₂ := envCons x ρ') (fun i hi ↦ by
            cases i with
            | zero => rfl
            | succ k =>
              have hk : k < m + 1 := by omega
              change ρ k = if k < m + 1 then ρ k else ∅
              rw [ite_eq_left hk])).mp hxR⟩
      have hel := hseq_elem α' hα'a₁ (.inr hα'_succ)
      obtain ⟨y, hyα', hyR'⟩ := (hel.2 (.ex φ) ρ' hρ').mpr hxR'
      have hyK : y ∈ K := hmemK hα'a₁ hyα'
      have hyR_H : Realize { z | z ∈ H } φ (envCons y ρ) := by
        have h1 := (hel.2 φ (envCons y ρ')
          (fun i ↦ by cases i <;> [exact hyα'; exact hρ' _])).mp hyR'
        exact (realize_congr_freeBound (M := { z | z ∈ H }) (φ := φ)
          (ρ₁ := envCons y ρ) (ρ₂ := envCons y ρ') (fun i hi ↦ by
            cases i with
            | zero => rfl
            | succ k =>
              have hk : k < m + 1 := by omega
              change ρ k = if k < m + 1 then ρ k else ∅
              rw [ite_eq_left hk])).mpr h1
      exact ⟨y, hyK,
        (ih (envCons y ρ) (fun i ↦ by cases i <;> [exact hyK; exact hρ _])).mpr hyR_H⟩

private theorem paneChain_long {θ R Z₀ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hθw : ZFSet.omega.{u} ∈ θ)
    (hκH : aleph2In M.carrier ∈ heredCardLtIn M.carrier θ)
    (hGrM : wfRecGraph (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier))
      (aleph1In M.carrier) ∈ M.carrier)
    (hseqM : ∀ α ∈ aleph1In M.carrier,
      wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) α ∈ M.carrier)
    (hseq_subH : ∀ α ∈ aleph1In M.carrier,
      wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) α ⊆
        heredCardLtIn M.carrier θ ∧
      HasInjectionIn M.carrier
        (wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) α)
        (aleph1In M.carrier))
    (hseq_mono : ∀ α β, β ∈ α → α ∈ aleph1In M.carrier →
      wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) β ⊆
      wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) α)
    (hseq_elem : ∀ α ∈ aleph1In M.carrier, α = ∅ ∨ ZFSet.sUnion α ∈ α →
      IsElemSubmodel (heredCardLtIn M.carrier θ)
        (wfRec (paneStep (heredCardLtIn M.carrier θ) R Z₀ (aleph2In M.carrier)) α))
    (hElem : IsElemSubmodel (heredCardLtIn M.carrier θ)
      (ZFSet.sUnion (ran (wfRecGraph (paneStep (heredCardLtIn M.carrier θ) R Z₀
        (aleph2In M.carrier)) (aleph1In M.carrier))))) :
    ¬ Short M.carrier
      (ZFSet.sUnion (ran (wfRecGraph (paneStep (heredCardLtIn M.carrier θ) R Z₀
        (aleph2In M.carrier)) (aleph1In M.carrier))) ∩ aleph2In M.carrier) := by
  let H := heredCardLtIn M.carrier θ
  have hHtr : ∀ y ∈ H, ∀ x ∈ y, x ∈ H := heredCardLtIn_isTransitive hθM hθReg.1
  let a₁ := aleph1In M.carrier
  let κ := aleph2In M.carrier
  let stepF := paneStep H R Z₀ κ
  let seq := wfRec stepF
  let Gr := wfRecGraph stepF a₁
  let K := ZFSet.sUnion (ran Gr)
  let a := K ∩ κ
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have h0a₁ : ∅ ∈ a₁ := isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have hmemK : ∀ {α x : ZFSet.{u}}, α ∈ a₁ → x ∈ seq α → x ∈ K := fun {α _} hα hx ↦
    ZFSet.mem_sUnion.mpr ⟨seq α, mem_ran.mpr ⟨α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩, hx⟩
  have hγ_mem : ∀ α ∈ a₁, ZFSet.sUnion (seq α ∩ κ) ∈ κ := fun α hα ↦
    sUnion_inter_aleph2_mem (hseqM α hα) (hseq_subH α hα).2
  have hstep_gt : ∀ α ∈ a₁, ZFSet.sUnion (seq α ∩ κ) ∈ a ∧
      ∀ β ∈ seq α ∩ κ, β ∈ ZFSet.sUnion (seq α ∩ κ) := by
    intro α hα
    let α' := insert α α
    have hα'a₁ : α' ∈ a₁ := isLimitOrdinal_aleph1In.2.2 α hα
    have hγ_in : ZFSet.sUnion (seq α ∩ κ) ∈ seq α' := by
      have hweq : seq α' = paneStep H R Z₀ κ α' (wfRecGraph stepF α') := wfRec_eq stepF α'
      have hs : ZFSet.sUnion α' ∈ α' := by
        rw [CaptureStages.previous (isOrdinal_aleph1In.mem hα)]; exact ZFSet.mem_insert α α
      rw [hweq, paneStep_succ _ _ _ _ _ _ hs]
      have hprev : apply (wfRecGraph stepF α') (ZFSet.sUnion α') = seq α := by
        rw [CaptureStages.previous (isOrdinal_aleph1In.mem hα)]
        exact apply_eq_of_mem (csIter_isFunction_wfRecGraph _ _)
          (mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert α α, rfl⟩)
      rw [hprev]
      have hsub : insert (ZFSet.sUnion (seq α ∩ κ)) (seq α) ⊆ H := fun x hx ↦
        (ZFSet.mem_insert_iff.mp hx).elim
          (fun h ↦ h ▸ hHtr _ hκH _ (hγ_mem α hα)) (fun h ↦ (hseq_subH α hα).1 h)
      exact skolemHull_subset_base hsub (ZFSet.mem_insert _ _)
    refine ⟨ZFSet.mem_inter.mpr ⟨hmemK hα'a₁ hγ_in, hγ_mem α hα⟩, fun β hβ ↦ ?_⟩
    have hβα : β ⊆ ZFSet.sUnion (seq α ∩ κ) := fun z hz ↦ ZFSet.mem_sUnion.mpr ⟨β, hβ, hz⟩
    have hlt_or : β = ZFSet.sUnion (seq α ∩ κ) ∨ β ∈ ZFSet.sUnion (seq α ∩ κ) :=
      ((isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp hβ).2).subset_iff_eq_or_mem
        (isOrdinal_aleph2In.mem (hγ_mem α hα))).mp hβα
    refine hlt_or.resolve_left fun heq ↦ ?_
    have hseq_succ_closed : ∀ γ ∈ a₁, ∀ x ∈ seq γ, insert x x ∈ seq γ := by
      intro γ hγ
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        intro x hx
        rcases CaptureStages.split (isOrdinal_aleph1In.mem hγ) with rfl | ⟨ζ, he, hζo⟩ | hl
        · exact elemSubmodel_insert_mem hθM hθReg hθw (hseq_elem ∅ hγ (.inl rfl)) hx hx
        · have hs : ZFSet.sUnion γ ∈ γ := by
            rw [he, CaptureStages.previous hζo]; exact ZFSet.mem_insert ζ ζ
          exact elemSubmodel_insert_mem hθM hθReg hθw (hseq_elem γ hγ (.inr hs)) hx hx
        · have h0 : γ ≠ ∅ := by rintro rfl; exact ZFSet.notMem_empty _ hl.1
          have hweq : seq γ = paneStep H R Z₀ κ γ (wfRecGraph stepF γ) := wfRec_eq stepF γ
          rw [hweq, paneStep_limit _ _ _ _ _ _ h0 hl.2] at hx ⊢
          obtain ⟨Y, hY, hxY⟩ := ZFSet.mem_sUnion.mp hx
          obtain ⟨ζ, hζY⟩ := mem_ran.mp hY
          obtain ⟨ζ', hζ', he⟩ := mem_wfRecGraph.mp hζY
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ZFSet.mem_sUnion.mpr ⟨seq ζ, mem_ran.mpr ⟨ζ,
            mem_wfRecGraph.mpr ⟨ζ, hζ', rfl⟩⟩,
            ih ζ hζ' (isOrdinal_aleph1In.mem_trans hζ' hγ) x hxY⟩
    have hβsucc : insert β β ∈ seq α := hseq_succ_closed α hα β (ZFSet.mem_inter.mp hβ).1
    have hβsk : insert β β ∈ seq α ∩ κ :=
      ZFSet.mem_inter.mpr ⟨hβsucc, isLimitOrdinal_aleph2In.2.2 β (ZFSet.mem_inter.mp hβ).2⟩
    exact ZFSet.mem_irrefl β (by
      have := ZFSet.mem_sUnion.mpr ⟨insert β β, hβsk, ZFSet.mem_insert β β⟩
      rw [← heq] at this; exact this)
  rintro ⟨C, hCM, hCa, hCcnt, hCSU⟩
  have hC_sub : ∀ c ∈ C, ∃ α ∈ a₁, c ∈ seq α ∩ κ := fun c hc ↦ by
    obtain ⟨hck, hck'⟩ := ZFSet.mem_inter.mp (hCa hc)
    obtain ⟨Y, hY, hcY⟩ := ZFSet.mem_sUnion.mp hck
    obtain ⟨α, hαY⟩ := mem_ran.mp hY
    obtain ⟨α', hα', he⟩ := mem_wfRecGraph.mp hαY
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨α, hα', ZFSet.mem_inter.mpr ⟨hcY, hck'⟩⟩
  have hdef : Definable2 M.carrier (fun c α ↦ α ∈ a₁ ∧ c ∈ seq α ∩ κ) := by
    have hd : Definable2 M.carrier (fun c α ↦
        α ∈ a₁ ∧ ∃ Y ∈ M.carrier, ZFSet.pair α Y ∈ Gr ∧ c ∈ Y ∧ c ∈ κ) := by
      have := hGrM; zfdef
    refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hα ↦ ?_
    constructor
    · rintro ⟨Y, -, hmem, hcY, hck⟩
      obtain ⟨α', -, he⟩ := mem_wfRecGraph.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.mem_inter.mpr ⟨hcY, hck⟩
    · intro h
      exact ⟨seq (ρ 1), hseqM _ hα, mem_wfRecGraph.mpr ⟨ρ 1, hα, rfl⟩,
        (ZFSet.mem_inter.mp h).1, (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨B, hBm, hBcov⟩ := collection_of_definable hdef hCM fun c hc ↦
    let ⟨α, hα, hcα⟩ := hC_sub c hc; ⟨α, TransitiveModel.trans ha₁ hα, hα, hcα⟩
  obtain ⟨g, hgm, hgfn, hgrel⟩ := exists_selector_of_definable hCM hBm hdef hBcov
  have hreg := (isRegularCardinalIn_cardSuccIn (M := M.carrier) omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)).1
  have hR_sub : ran g ⊆ a₁ := fun α hα ↦ by
    obtain ⟨c, hc⟩ := mem_ran.mp hα
    have := (hgrel c (ZFSet.pair_mem_prod.mp (hgfn.1 hc)).1).1
    rwa [apply_eq_of_mem (isFunction_of_isFunc hgfn) hc] at this
  have hR_cnt : IsCountableIn M.carrier (ran g) :=
    hasInjectionIn_trans (ran_mem hgm) hCM omega_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hgm) hCM
        ⟨g, hgm, ⟨fun z hz ↦ by
            obtain ⟨c, hc, α, hα, rfl⟩ := ZFSet.mem_prod.mp (hgfn.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hc, mem_ran.mpr ⟨c, hz⟩⟩, hgfn.2⟩,
          fun α hα ↦ let ⟨c, hc⟩ := mem_ran.mp hα
            ⟨c, (ZFSet.pair_mem_prod.mp (hgfn.1 hc)).1, hc⟩⟩)
      hCcnt
  obtain ⟨δ, hδa₁, hδbd⟩ : ∃ δ ∈ a₁, ∀ α ∈ ran g, α ∈ δ := by
    rcases ZFSet.eq_empty_or_nonempty (ran g) with hempty | ⟨u, hu⟩
    · exact ⟨∅, h0a₁, fun _ h ↦ (ZFSet.notMem_empty _ (hempty ▸ h)).elim⟩
    · obtain ⟨e, hem, he⟩ := hasSurjectionIn_of_hasInjectionIn (ran_mem hgm) omega_mem hu hR_cnt
      have he1 : ZFSet.omega.IsFunc a₁ e := ⟨fun z hz ↦ by
        obtain ⟨n, hn, α, hα, rfl⟩ := ZFSet.mem_prod.mp (he.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hR_sub hα⟩, he.1.2⟩
      obtain ⟨δ, hδ, hbd⟩ := hreg.2.2 ZFSet.omega omega_mem_aleph1In e hem he1
      exact ⟨δ, hδ, fun α hα ↦ by
        obtain ⟨n, hn, hnα⟩ := he.2 α hα
        exact apply_eq_of_mem (isFunction_of_isFunc he.1) hnα ▸ hbd n hn⟩
  obtain ⟨hγa, hγgt⟩ := hstep_gt δ hδa₁
  have hγ_le : ZFSet.sUnion (seq δ ∩ κ) ∈ ZFSet.sUnion C := by
    have hsuccK : insert (ZFSet.sUnion (seq δ ∩ κ)) (ZFSet.sUnion (seq δ ∩ κ)) ∈ K :=
      elemSubmodel_insert_mem hθM hθReg hθw hElem
        (ZFSet.mem_inter.mp hγa).1 (ZFSet.mem_inter.mp hγa).1
    have hsucck : insert (ZFSet.sUnion (seq δ ∩ κ)) (ZFSet.sUnion (seq δ ∩ κ)) ∈ κ :=
      isLimitOrdinal_aleph2In.2.2 _ (ZFSet.mem_inter.mp hγa).2
    have hsucc_in : insert (ZFSet.sUnion (seq δ ∩ κ)) (ZFSet.sUnion (seq δ ∩ κ)) ∈ a :=
      ZFSet.mem_inter.mpr ⟨hsuccK, hsucck⟩
    rw [show a = ZFSet.sUnion C from hCSU] at hsucc_in
    obtain ⟨c, hcC, hsc⟩ := ZFSet.mem_sUnion.mp hsucc_in
    exact ZFSet.mem_sUnion.mpr ⟨c, hcC,
      (isOrdinal_aleph2In.mem (ZFSet.mem_inter.mp (hCa hcC)).2).mem_trans
        (ZFSet.mem_insert _ _) hsc⟩
  obtain ⟨c, hcC, hγc⟩ := ZFSet.mem_sUnion.mp hγ_le
  have hcd : apply g c ∈ δ := hδbd _ (mem_ran.mpr ⟨c, pair_apply_mem (isFunction_of_isFunc hgfn)
    ((dom_eq_of_isFunc hgfn).symm ▸ hcC)⟩)
  have hc_in : c ∈ seq δ ∩ κ :=
    ZFSet.mem_inter.mpr ⟨hseq_mono δ (apply g c) hcd hδa₁
      (ZFSet.mem_inter.mp (hgrel c hcC).2).1, (ZFSet.mem_inter.mp (hgrel c hcC).2).2⟩
  exact ZFSet.mem_irrefl (ZFSet.sUnion (seq δ ∩ κ))
    ((isOrdinal_aleph2In.mem (hγ_mem δ hδa₁)).mem_trans hγc (hγgt c hc_in))

/-- Existence of an `ℵ₁`-sized `CaptureHull.Pane M.carrier θ K` containing `X₀` and with
`a := K ∩ ω₂^M` a long limit strictly below `ω₂^M` and closed under `f`. -/
theorem exists_pane_long_limit
    {f X₀ B : ZFSet.{u}}
    (hfM : f ∈ M.carrier) (hf : (aleph2In M.carrier).IsFunc (aleph2In M.carrier) f)
    (hX₀M : X₀ ∈ M.carrier) (hX₀sz : HasInjectionIn M.carrier X₀ (aleph1In M.carrier))
    (hBM : B ∈ M.carrier) :
    ∃ θ K a : ZFSet.{u},
      Pane M.carrier θ K ∧
      B ∈ space M.carrier θ ∧
      X₀ ⊆ K ∧
      f ∈ K ∧
      aleph2In M.carrier ∈ K ∧
      HasInjectionIn M.carrier K (aleph1In M.carrier) ∧
      a = K ∩ aleph2In M.carrier ∧
      a ∈ aleph2In M.carrier ∧
      Limit a ∧
      ¬ Short M.carrier a ∧
      ∀ j ∈ a, apply f j ∈ a := by
  let a₁ := aleph1In M.carrier
  let κ := aleph2In M.carrier
  have ha₁ : a₁ ∈ M.carrier := aleph1In_mem
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have ha₁C : IsCardinalIn M.carrier a₁ := isCardinalIn_aleph1In
  have hw₁ : ZFSet.omega.{u} ⊆ a₁ := omega_subset_aleph1In
  let base := insert f (insert κ (insert B X₀))
  have hbaseM : base ∈ M.carrier :=
    insert_mem hfM (insert_mem hκ (insert_mem hBM hX₀M))
  obtain ⟨θ, hθM, hθReg, hθ1, hbaseH⟩ :=
    exists_regular_uncountable_cardinal_with (M := M.carrier) (union_mem hbaseM ha₁)
  let H := heredCardLtIn M.carrier θ
  have hHM : H ∈ M.carrier := heredCardLtIn_mem hθM
  have hHtr : ∀ y ∈ H, ∀ x ∈ y, x ∈ H := heredCardLtIn_isTransitive hθM hθReg.1
  have hθw : ZFSet.omega.{u} ∈ θ := hθReg.1.1.mem_trans omega_mem_aleph1In hθ1
  have hbaseSub : base ⊆ H := fun x hx ↦ hHtr _ hbaseH x (ZFSet.mem_union.mpr (.inl hx))
  have ha₁Sub : a₁ ⊆ H := fun x hx ↦ hHtr _ hbaseH x (ZFSet.mem_union.mpr (.inr hx))
  have hBH : B ∈ H := hbaseSub (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
    (ZFSet.mem_insert _ _)))
  have hκH : κ ∈ H := hbaseSub (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hfH : f ∈ H := hbaseSub (ZFSet.mem_insert _ _)
  have hX₀H : X₀ ⊆ H := fun x hx ↦
    hbaseSub (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hx)))
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem (M := M.carrier) hHM
  let Z₀ := insert f (insert κ X₀) ∪ a₁
  have hZ₀M : Z₀ ∈ M.carrier := union_mem (insert_mem hfM (insert_mem hκ hX₀M)) ha₁
  have hZ₀H : Z₀ ⊆ H := fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ by
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact hfH
    rcases ZFSet.mem_insert_iff.mp h with rfl | h
    · exact hκH
    · exact hX₀H h) (fun h ↦ ha₁Sub h)
  have hZ₀sz : HasInjectionIn M.carrier Z₀ a₁ := by
    have hsing_sz : ∀ {x : ZFSet.{u}}, x ∈ M.carrier → HasInjectionIn M.carrier {x} a₁ :=
      fun {x} hx ↦ hasInjectionIn_trans (singleton_mem hx) omega_mem ha₁
        (isCountableIn_singleton hx) (hasInjectionIn_of_subset omega_mem hw₁)
    have h1 : HasInjectionIn M.carrier ({f} ∪ ({κ} ∪ X₀) ∪ a₁) a₁ :=
      hasInjectionIn_union_of_card ha₁ ha₁C hw₁
        (union_mem (singleton_mem hfM) (union_mem (singleton_mem hκ) hX₀M)) ha₁
        (hasInjectionIn_union_of_card ha₁ ha₁C hw₁
          (singleton_mem hfM) (union_mem (singleton_mem hκ) hX₀M) (hsing_sz hfM)
          (hasInjectionIn_union_of_card ha₁ ha₁C hw₁
            (singleton_mem hκ) hX₀M (hsing_sz hκ) hX₀sz))
        (hasInjectionIn_refl ha₁)
    have heq : Z₀ = {f} ∪ ({κ} ∪ X₀) ∪ a₁ := by
      ext x; simp [Z₀, ZFSet.mem_insert_iff, ZFSet.mem_union]
    rw [heq]; exact h1
  let stepF := paneStep H R Z₀ κ
  let seq := wfRec stepF
  let Gr := wfRecGraph stepF a₁
  let K := ZFSet.sUnion (ran Gr)
  have hGrM : Gr ∈ M.carrier :=
    wfRecGraph_mem (fun _ hα _ hg ↦ paneStep_mem hHM hRM hZ₀M hκ hα hg)
      (paneStep_def hHM hRM hZ₀M hκ) ha₁
  have hKM : K ∈ M.carrier := sUnion_mem (ran_mem hGrM)
  obtain ⟨hseqM, hseq_subH, hseq_base, hseq_mono⟩ :=
    paneChain_props hθM hθReg hHM hHtr hRM hWO hZ₀M hZ₀H hZ₀sz hκH
  have h0a₁ : ∅ ∈ a₁ := isOrdinal_aleph1In.mem_trans ZFSet.omega_zero omega_mem_aleph1In
  have h0Z₀ : ∅ ∈ Z₀ := ZFSet.mem_union.mpr (.inr h0a₁)
  obtain ⟨hseq_elem, hElem⟩ := paneChain_elem hWO hseq_subH hseq_base hseq_mono h0Z₀
  have hGr_fn := csIter_isFunction_wfRecGraph stepF a₁
  have hGr_d : dom Gr = a₁ := by
    ext α; rw [mem_dom]; constructor
    · rintro ⟨Y, h⟩; obtain ⟨α', hα', he⟩ := mem_wfRecGraph.mp h
      exact (ZFSet.pair_inj.mp he).1 ▸ hα'
    · intro hα; exact ⟨seq α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩
  have hKsz : HasInjectionIn M.carrier K a₁ :=
    hasInjectionIn_sUnion_of_indexed_card ha₁ ha₁C hw₁ ha₁ (hasInjectionIn_refl ha₁)
      hGrM hGr_fn hGr_d fun α hα ↦ by
        rw [apply_eq_of_mem hGr_fn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)]
        exact (hseq_subH α hα).2
  have hZ₀K : Z₀ ⊆ K := fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨seq ∅, mem_ran.mpr ⟨∅, mem_wfRecGraph.mpr ⟨∅, h0a₁, rfl⟩⟩,
      hseq_base ∅ h0a₁ hx⟩
  have hPane : Pane M.carrier θ K :=
    ⟨⟨hθM, hθReg, hθ1⟩, hKM, hElem, fun α hα ↦ hZ₀K (ZFSet.mem_union.mpr (.inr hα))⟩
  let a := K ∩ κ
  have ha_ord : a.IsOrdinal := pane_inter_kappa_isOrdinal hPane
  have ha_sub : a ⊆ κ := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have ha_mem : a ∈ κ := by
    have haM : a ∈ M.carrier := inter_mem hKM hκ
    have hasz : HasInjectionIn M.carrier a a₁ :=
      hasInjectionIn_trans haM hKM ha₁
        (hasInjectionIn_of_subset haM (fun _ h ↦ (ZFSet.mem_inter.mp h).1)) hKsz
    rcases (ha_ord.subset_iff_eq_or_mem isOrdinal_aleph2In).mp ha_sub with heq | hlt
    · exfalso; exact not_hasInjectionIn_cardSuccIn (M := M.carrier) ha₁
        (by
          have : a = κ := heq
          exact (show HasInjectionIn M.carrier κ a₁ from this ▸ hasz))
    · exact hlt
  have ha_lim : Limit a := by
    refine ⟨ZFSet.mem_inter.mpr ⟨hPane.empty, isOrdinal_aleph2In.mem_trans ZFSet.omega_zero
      (isOrdinal_aleph2In.mem_trans omega_mem_aleph1In aleph1In_mem_aleph2In)⟩, fun hSU ↦ ?_⟩
    obtain ⟨hSUK, hSUk⟩ := ZFSet.mem_inter.mp hSU
    exact ZFSet.mem_irrefl (ZFSet.sUnion a)
      (ZFSet.mem_sUnion.mpr ⟨insert (ZFSet.sUnion a) (ZFSet.sUnion a),
        ZFSet.mem_inter.mpr ⟨elemSubmodel_insert_mem hθM hθReg hθw hElem hSUK hSUK,
          isLimitOrdinal_aleph2In.2.2 _ hSUk⟩, ZFSet.mem_insert _ _⟩)
  have ha_long : ¬ Short M.carrier a :=
    paneChain_long hθM hθReg hθw hκH hGrM hseqM hseq_subH hseq_mono hseq_elem hElem
  refine ⟨θ, K, a, hPane, hBH,
    fun x hx ↦ hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ hx)))),
    hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
    hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
    hKsz, rfl, ha_mem, ha_lim, ha_long, fun j hj ↦ ?_⟩
  obtain ⟨hjK, hjk⟩ := ZFSet.mem_inter.mp hj
  exact ZFSet.mem_inter.mpr
    ⟨hPane.lookup (hZ₀K (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))) hjK,
     apply_mem_codomain hf hjk⟩

/-- Any `CaptureHull.Bridge` fixes every node in `2^{<ω₁}` in its domain. -/
theorem bridge_fixes_node (b : Bridge V W θ K) {x : ZFSet.{u}} (hxK : x ∈ K)
    (hnode : ∃ α ∈ aleph1In V, ZFSet.IsFunc α (zfNat 2) x) :
    b.map x = x := by
  obtain ⟨α, hα, hfn⟩ := hnode
  have hxV := b.source.inside hxK
  have hαV := TransitiveModel.trans (M := V) aleph1In_mem hα
  have hx_cnt : IsCountableIn V x := by
    let g := ZFSet.pairSep (fun p β ↦ ∃ i ∈ zfNat 2, p = ZFSet.pair β i) x α
    have hgm : g ∈ V := pairSep_mem (by
      have := zfNat_mem_omega.{u} 2
      have hV : zfNat.{u} 2 ∈ V := trans (M := V) omega_mem (zfNat_mem_omega 2)
      zfdef) hxV hαV
    refine isCountableIn_of_hasInjectionIn hxV hαV ⟨g, hgm, ?_⟩
      (hasInjectionIn_of_mem_cardSuccIn omega_mem hα)
    refine ⟨⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ β _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
      refine ⟨β, Filling.pair_mem_pairSep.mpr ⟨hp, hβ, i, hi, rfl⟩, fun γ hγ ↦ ?_⟩
      obtain ⟨j, -, he⟩ := (Filling.pair_mem_pairSep.mp hγ).2.2
      exact (ZFSet.pair_inj.mp he).1.symm
    · obtain ⟨i₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨i₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      exact congrArg (ZFSet.pair β) ((hfn.2 β (ZFSet.pair_mem_prod.mp (hfn.1 hp₁)).1).choose_spec.2
        i₁ hp₁ |>.trans ((hfn.2 β (ZFSet.pair_mem_prod.mp (hfn.1 hp₁)).1).choose_spec.2
        i₂ hp₂).symm)
  exact b.fixed_set hxK
    (hasInjectionIn_trans hxV omega_mem aleph1In_mem hx_cnt
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
    fun p hp ↦ by
      obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
      have hβα : β ∈ aleph1In V := isOrdinal_aleph1In.mem_trans hβ hα
      have hiα : i ∈ aleph1In V := isOrdinal_aleph1In.mem_trans
        ((isOrdinal_aleph1In.mem (omega_mem_aleph1In (M := V))).mem_trans hi
          (zfNat_mem_omega.{u} 2))
        (omega_mem_aleph1In (M := V))
      rw [b.pair (b.source.all hβα) (b.source.all hiα), b.fixed hβα, b.fixed hiα]

/-- Any `CaptureHull.Bridge` fixes every binary Souslin tree in its domain. -/
theorem bridge_fixes_binary_souslin_tree (b : Bridge V W θ K) {T : ZFSet.{u}}
    (hTK : T ∈ K) (hT : IsBinarySouslinTreeIn V T) :
    b.map T = T := by
  have hTV := b.source.inside hTK
  have ha₁ : aleph1In V ∈ V := aleph1In_mem
  have hdom_def : Definable2 V (fun t α ↦ dom t = α) := by
    have hd : Definable2 V (fun t α ↦
        ∀ x ∈ V, x ∈ α ↔ ∃ y ∈ V, ZFSet.pair x y ∈ t) := by zfdef
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ dom (ρ 0) = ρ 1
    constructor
    · intro hiff; ext x; by_cases hx : x ∈ V
      · rw [mem_dom, hiff x hx]
        exact ⟨fun ⟨y, h⟩ ↦ ⟨y, TransitiveModel.trans (M := V)
            (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) h)
              (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), h⟩,
          fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (M := V) (dom_mem (hρ 0)) h)).elim,
          fun h ↦ (hx (TransitiveModel.trans (M := V) (hρ 1) h)).elim⟩
    · intro he x _; rw [← he, mem_dom]
      exact ⟨fun ⟨y, h⟩ ↦ ⟨y, TransitiveModel.trans (M := V)
          (TransitiveModel.trans (M := V) (TransitiveModel.trans (M := V) (hρ 0) h)
            (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), h⟩,
        fun ⟨y, _, h⟩ ↦ ⟨y, h⟩⟩
  have hTsz : HasInjectionIn V T (aleph1In V) := by
    let lvl (α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ dom t = α) T
    have hldef : Definable2 V (fun α L ↦ L = lvl α) := by
      have hd : Definable2 V (fun α L ↦ ∀ t ∈ V, t ∈ L ↔ t ∈ T ∧ dom t = α) := by
        zfdef [hdom_def]
      refine hd.of_iff fun ρ hρ ↦ ?_
      change _ ↔ ρ 1 = lvl (ρ 0)
      constructor
      · intro hiff; ext t; by_cases ht : t ∈ V
        · rw [hiff t ht, ZFSet.mem_sep]
        · exact ⟨fun h ↦ (ht (TransitiveModel.trans (M := V) (hρ 1) h)).elim,
            fun h ↦ (ht (TransitiveModel.trans (M := V) hTV (ZFSet.mem_sep.mp h).1)).elim⟩
      · intro he t _; rw [he, ZFSet.mem_sep]
    have hlvlM : ∀ α ∈ V, lvl α ∈ V := fun α hα ↦
      sep_mem_of_definable (by zfdef [hdom_def]) hTV
    obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hldef ha₁ fun α hα ↦
      ⟨lvl α, ⟨hlvlM α (TransitiveModel.trans (M := V) ha₁ hα), rfl⟩, fun _ h ↦ h.2⟩
    let G := ZFSet.pairSep (fun α L ↦ L = lvl α) (aleph1In V) R
    have hGm : G ∈ V := pairSep_mem hldef ha₁ hRm
    have hGfn : IsFunction G :=
      ⟨fun z hz ↦ by obtain ⟨a, -, c, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨a, c, rfl⟩,
       fun _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
         (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
    have hGd : dom G = aleph1In V := by
      ext α; rw [mem_dom]; constructor
      · rintro ⟨L, h⟩; exact (Filling.pair_mem_pairSep.mp h).1
      · intro hα
        exact ⟨lvl α, Filling.pair_mem_pairSep.mpr
          ⟨hα, (hRiff _).mpr ⟨hlvlM α (TransitiveModel.trans (M := V) ha₁ hα),
            α, hα, rfl⟩, rfl⟩⟩
    have hTeq : T = ZFSet.sUnion (ran G) := by
      ext t; rw [ZFSet.mem_sUnion]; constructor
      · intro ht
        obtain ⟨α, hα, hfn⟩ := hT.1 t ht
        have hdom : dom t = α := dom_eq_of_isFunc hfn
        refine ⟨lvl α, mem_ran.mpr ⟨α, Filling.pair_mem_pairSep.mpr
          ⟨hα, (hRiff _).mpr ⟨hlvlM α (TransitiveModel.trans (M := V) ha₁ hα),
            α, hα, rfl⟩, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨ht, hdom⟩⟩
      · rintro ⟨L, hL, htL⟩
        obtain ⟨α, hα⟩ := mem_ran.mp hL
        have hLeq := (Filling.pair_mem_pairSep.mp hα).2.2
        rw [hLeq] at htL; exact (ZFSet.mem_sep.mp htL).1
    rw [hTeq]
    refine hasInjectionIn_sUnion_of_indexed_card ha₁ isCardinalIn_aleph1In omega_subset_aleph1In
      ha₁ (hasInjectionIn_refl ha₁) hGm hGfn hGd fun α hα ↦ ?_
    have hαV := TransitiveModel.trans (M := V) ha₁ hα
    have hGa : apply G α = lvl α :=
      apply_eq_of_mem hGfn (Filling.pair_mem_pairSep.mpr
        ⟨hα, (hRiff _).mpr ⟨hlvlM α hαV, α, hα, rfl⟩, rfl⟩)
    rw [hGa]
    refine hasInjectionIn_trans (hlvlM α hαV) omega_mem ha₁
      (hT.2.2.2.2.2 (lvl α) (hlvlM α hαV) ZFSet.sep_subset fun s hs t ht hne hst ↦ ?_)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    obtain ⟨hsT, hsd⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htT, htd⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨_, _, hfs⟩ := hT.1 s hsT
    obtain ⟨_, _, hft⟩ := hT.1 t htT
    have hdeq : dom s = dom t := hsd.trans htd.symm
    exact hne (ZFSet.ext fun p ↦ ⟨fun hp ↦ hst hp, fun hp ↦ by
      obtain ⟨β, hβ, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hft.1 hp)
      have hβs : β ∈ dom s := hdeq.symm ▸ (dom_eq_of_isFunc hft).symm ▸ hβ
      obtain ⟨j, hj⟩ := mem_dom.mp hβs
      have hjt := hst hj
      have hji : j = i :=
        (hft.2 β hβ).choose_spec.2 j hjt |>.trans ((hft.2 β hβ).choose_spec.2 i hp).symm
      exact hji ▸ hj⟩)
  exact b.fixed_set hTK hTsz fun t ht ↦
    bridge_fixes_node b (b.source.small hTK hTsz ht) (hT.1 t ht)

private theorem exists_pane_ordinal_decider {P : ForcingPoset M.carrier}
    (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hκK : aleph2In M.carrier ∈ K)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ p₀ : ZFSet.{u}} (hτK : τ ∈ K) (hτN : IsName P.P τ)
    (hp₀G : p₀ ∈ G) (hp₀K : p₀ ∈ K) (hp₀F : ForcesMem P p₀ τ (check P.one (aleph2In M.carrier))) :
    ∃ p ∈ G, ∃ β ∈ K, β ∈ aleph2In M.carrier ∧ ForcesEq P p τ (check P.one β) := by
  let κ := aleph2In M.carrier
  obtain ⟨ψEq, hψEq⟩ := CaptureHull.equality.{u}
  obtain ⟨ψCk, hψCk⟩ := CaptureHull.check_formula.{u}
  let shEq : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 2 | 3 => 7 | _ => 0
  let shCk : ℕ → ℕ := fun | 0 => 0 | 1 => 5 | _ => 1
  let φDec : ZFFormula :=
    .ex ((ZFFormula.mem 0 5).and (.ex ((ψCk.reindex shCk).and (ψEq.reindex shEq))))
  have hNC_pd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ¬ ∃ w ∈ ρ 1, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 6) ∈ ρ 2 :=
    (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 7 3))).not
  obtain ⟨ψNC, hψNC⟩ := hNC_pd.toPureFormula
  let ps : List ZFSet.{u} := [P.P, P.le, P.one, κ, τ, p₀]
  have hpsK : ∀ z ∈ ps, z ∈ K := fun z hz ↦ by
    simp only [ps, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  have hdec_iff {p : ZFSet.{u}} (hpH : p ∈ space M.carrier θ) :
      Realize (space M.carrier θ) φDec (envCons p (envOfList ps)) ↔
        ∃ β ∈ κ, ForcesEq P p τ (check P.one β) := by
    simp only [φDec, realize_ex, realize_and, realize_mem, realize_reindex,
      envCons_zero, envCons_succ, envOfList]
    constructor
    · rintro ⟨β, hβH, hβκ, c, hcH, hcCk, hcEq⟩
      have hck : c = check P.one β :=
        (hψCk M.carrier hP.toSize _ (fun i ↦ by
          cases i with
          | zero => exact hcH
          | succ k => cases k with
            | zero => exact h₀.member hP1
            | succ _ => exact hβH)).mp hcCk
      have heq := (hψEq P hP _ (fun i ↦ by
        dsimp only [Function.comp_apply, shEq]
        rcases i with _ | _ | _ | _ | _
        · exact hP.points
        · exact hP.order
        · exact hpH
        · exact h₀.member hτK
        · exact hcH) rfl rfl).mp hcEq
      exact ⟨β, hβκ, hck ▸ heq⟩
    · rintro ⟨β, hβκ, hF⟩
      have hβH : β ∈ space M.carrier θ := h₀.down (h₀.member hκK) hβκ
      have hckH : check P.one β ∈ space M.carrier θ :=
        check_mem_heredCardLtIn hP.mem hP.regular hP.omega (h₀.member hP1) hβH
      refine ⟨β, hβH, hβκ, check P.one β, hckH, ?_, ?_⟩
      · exact (hψCk M.carrier hP.toSize _ (fun i ↦ by
          cases i with
          | zero => exact hckH
          | succ k => cases k with
            | zero => exact h₀.member hP1
            | succ _ => exact hβH)).mpr rfl
      · exact (hψEq P hP _ (fun i ↦ by
          dsimp only [Function.comp_apply, shEq]
          rcases i with _ | _ | _ | _ | _
          · exact hP.points
          · exact hP.order
          · exact hpH
          · exact h₀.member hτK
          · exact hckH) rfl rfl).mpr hF
  let D := ZFSet.sep (fun p ↦
    (∃ β ∈ κ, ForcesEq P p τ (check P.one β)) ∨
    ¬ ∃ w ∈ P.P, P.Le w p ∧ P.Le w p₀) P.P
  have hDm : D ∈ M.carrier := by
    have h1 : Definable1 M.carrier fun p ↦ ∃ β ∈ κ, ForcesEq P p τ (check P.one β) := by
      have hfeq := definable3_forcesEq P
      have hck := definable2_check (M := M.carrier) P.one_mem
      have hτM := h₀.inside hτK
      have hκM := aleph2In_mem (M := M.carrier)
      have h1' : Definable1 M.carrier fun p ↦
          ∃ β ∈ κ, ∃ c ∈ M.carrier, c = check P.one β ∧
            ∃ t ∈ M.carrier, t = τ ∧ ForcesEq P p t c := by
        zfdef [hfeq, hck]
      exact h1'.of_iff fun _ _ ↦ exists_congr fun β ↦ and_congr_right fun hβ ↦
        ⟨by rintro ⟨_, -, rfl, _, -, rfl, hf⟩; exact hf, fun hf ↦
          ⟨check P.one β, check_mem P.one_mem (TransitiveModel.trans aleph2In_mem hβ), rfl,
            τ, hτM, rfl, hf⟩⟩
    have h2 : Definable1 M.carrier fun p ↦ ¬ ∃ w ∈ P.P, P.Le w p ∧ P.Le w p₀ := by
      have := P.P_mem; have := P.le_mem; have := h₀.inside hp₀K
      unfold ForcingPoset.Le
      zfdef
    exact sep_mem_of_definable ((h1.or h2).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  have hDH : D ∈ space M.carrier θ := h₀.subset hDm (h₀.member hPP) ZFSet.sep_subset
  have hDK : D ∈ K := by
    refine elemSubmodel_sep_mem h₀.elem (heredCardLtIn_isTransitive hP.mem hP.regular.1)
      (φ := φDec.or ψNC) (h₀.listed hpsK) hPP hDH ZFSet.sep_subset fun p hpP ↦ ?_
    have hpH : p ∈ space M.carrier θ := h₀.down (h₀.member hPP) hpP
    rw [ZFSet.mem_sep, and_iff_right hpP, realize_or, hdec_iff hpH,
      hψNC _ (fun _ _ hx hy ↦ h₀.down hx hy) _ (fun i ↦ by
        cases i with
        | zero => exact hpH
        | succ k => exact h₀.member (h₀.listed hpsK k))]
    simp [ps, ForcingPoset.Le]
  have hDdense : P.IsDense D := fun q hqP ↦ by
    by_cases hc : ∃ w ∈ P.P, P.Le w q ∧ P.Le w p₀
    · obtain ⟨w, hwP, hwq, hwp₀⟩ := hc
      obtain ⟨G', hG', hwG'⟩ := exists_generic M P hwP
      have hmem : val G' τ ∈ κ := by
        have hρmH : ∀ i, (fun | 0 => τ | _ => check P.one κ) i ∈ space M.carrier θ := fun i ↦ by
          cases i with
          | zero => exact h₀.member hτK
          | succ _ => exact h₀.member (h₀.check_mem hP1 hκK)
        have hρmN : ∀ i, IsName P.P ((fun | 0 => τ | _ => check P.one κ) i) := fun i ↦ by
          cases i with
          | zero => exact hτN
          | succ _ => exact isName_check P.one_mem_P _
        have := (truth_lemma_heredCardLtIn M P hP.mem hP.regular hP.omega hP.power hG'
          (.mem 0 1) hρmH hρmN).mpr
          ⟨p₀, hG'.upward hwG' hwp₀.mem_right hwp₀, hp₀F⟩
        change val G' τ ∈ val G' (check P.one κ) at this
        rwa [val_check hG'.one_mem] at this
      let ρτ : ℕ → ZFSet.{u} := fun | 0 => τ | _ => check P.one (val G' τ)
      have hEqR : Realize (genericExtension M.carrier P.P G') (.eq 0 1) (val G' ∘ ρτ) := by
        change val G' τ = val G' (check P.one (val G' τ))
        rw [val_check hG'.one_mem]
      have hρτM : ∀ i, ρτ i ∈ M.carrier := fun i ↦ by
        cases i with
        | zero => exact h₀.inside hτK
        | succ _ => exact check_mem P.one_mem (TransitiveModel.trans aleph2In_mem hmem)
      have hρτN : ∀ i, IsName P.P (ρτ i) := fun i ↦ by
        cases i with
        | zero => exact hτN
        | succ _ => exact isName_check P.one_mem_P _
      obtain ⟨r, hrG', hrF⟩ := (truth_lemma hG' (.eq 0 1) hρτM hρτN).mp hEqR
      obtain ⟨u, huG', huw, hur⟩ := hG'.directed hwG' hrG'
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hG'.subset huG', .inl ⟨val G' τ, hmem, hrF.mono hur⟩⟩,
        huw.trans hwq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, .inr hc⟩, P.le_refl q hqP⟩
  obtain ⟨p, hpG, hpD, hpK⟩ := meets_dense_in_pane h₀ hPP hPL hcc hG hDK ZFSet.sep_subset hDdense
  have hp_dec : ∃ β ∈ κ, ForcesEq P p τ (check P.one β) := by
    rcases (ZFSet.mem_sep.mp hpD).2 with h | hnc
    · exact h
    · obtain ⟨w, hwG, hwp, hwp₀⟩ := hG.directed hpG hp₀G
      exact (hnc ⟨w, hG.subset hwG, hwp, hwp₀⟩).elim
  let ps' : List ZFSet.{u} := [P.P, P.le, P.one, κ, τ, p]
  have hps'K : ∀ z ∈ ps', z ∈ K := fun z hz ↦ by
    simp only [ps', List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  let φB : ZFFormula :=
    (ZFFormula.mem 0 4).and (.ex
      ((ψCk.reindex (fun | 0 => 0 | 1 => 4 | _ => 1)).and
       (ψEq.reindex (fun | 0 => 2 | 1 => 3 | 2 => 7 | 3 => 6 | _ => 0))))
  obtain ⟨β, hβκ, hβF⟩ := hp_dec
  have hβH : β ∈ space M.carrier θ := h₀.down (h₀.member hκK) hβκ
  have hckH : check P.one β ∈ space M.carrier θ :=
    check_mem_heredCardLtIn hP.mem hP.regular hP.omega (h₀.member hP1) hβH
  have hsat : ∃ β ∈ space M.carrier θ,
      Realize (space M.carrier θ) φB (envCons β (envOfList ps')) := by
    refine ⟨β, hβH, ?_⟩
    simp only [φB, realize_ex, realize_and, realize_mem, realize_reindex,
      envCons_zero, envCons_succ, envOfList]
    refine ⟨hβκ, check P.one β, hckH, ?_, ?_⟩
    · exact (hψCk M.carrier hP.toSize _ (fun i ↦ by
        cases i with
        | zero => exact hckH
        | succ k => cases k with
          | zero => exact h₀.member hP1
          | succ _ => exact hβH)).mpr rfl
    · exact (hψEq P hP _ (fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact hP.points
        · exact hP.order
        · exact h₀.member hpK
        · exact h₀.member hτK
        · exact hckH) rfl rfl).mpr hβF
  obtain ⟨β', hβ'K, hβ'R⟩ := elemSubmodel_witness h₀.elem (h₀.listed hps'K) hsat
  simp only [φB, realize_ex, realize_and, realize_mem, realize_reindex,
    envCons_zero, envCons_succ, envOfList] at hβ'R
  obtain ⟨hβ'κ, c, hcH, hcCk, hcEq⟩ := hβ'R
  have hck' : c = check P.one β' :=
    (hψCk M.carrier hP.toSize _ (fun i ↦ by
      cases i with
      | zero => exact hcH
      | succ k => cases k with
        | zero => exact h₀.member hP1
        | succ _ => exact h₀.member hβ'K)).mp hcCk
  have hF' := (hψEq P hP _ (fun i ↦ by
    rcases i with _ | _ | _ | _ | _
    · exact hP.points
    · exact hP.order
    · exact h₀.member hpK
    · exact h₀.member hτK
    · exact hcH) rfl rfl).mp hcEq
  exact ⟨p, hpG, β', hβ'K, hβ'κ, hck' ▸ hF'⟩

/-- Lifting a `CaptureHull.Pane` through an `ℵ₂`-cc forcing preserving `ℵ₁` and `ℵ₂` preserves
its intersection with `ω₂`. -/
theorem hullGen_inter_kappa_eq {P : ForcingPoset M.carrier} (h₀ : Pane M.carrier θ K)
    (hP : Fits P θ) (hPP : P.P ∈ K) (hPL : P.le ∈ K) (hP1 : P.one ∈ K)
    (hκK : aleph2In M.carrier ∈ K)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h2 : aleph2In (M.extend P hG).carrier = aleph2In M.carrier) :
    hullGen P K G ∩ aleph2In (M.extend P hG).carrier = K ∩ aleph2In M.carrier := by
  let κ := aleph2In M.carrier
  rw [h2]
  ext α
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  constructor
  · rintro ⟨hαG, hακ⟩
    refine ⟨?_, hακ⟩
    obtain ⟨τ, hτK, hτN, hval⟩ := mem_hullGen.mp hαG
    have hreal : Realize (space (M.extend P hG).carrier θ) (.mem 0 1)
        (val G ∘ fun | 0 => τ | _ => check P.one κ) := by
      change val G τ ∈ val G (check P.one κ)
      rw [hval, val_check hG.one_mem]; exact hακ
    obtain ⟨p₀, hp₀G, hp₀K, hp₀F⟩ := (truth_lemma_pane h₀ hP hPP hPL hcc hG (.mem 0 1)
      (fun i ↦ by cases i <;> [exact hτK; exact h₀.check_mem hP1 hκK])
      (fun i ↦ by cases i <;> [exact hτN; exact isName_check P.one_mem_P _])).mp hreal
    obtain ⟨p, hpG, β, hβK, hβκ, hpF⟩ :=
      exists_pane_ordinal_decider h₀ hP hPP hPL hP1 hκK hcc hG hτK hτN hp₀G hp₀K hp₀F
    have heq : α = β := by
      let ρβ : ℕ → ZFSet.{u} := fun | 0 => τ | _ => check P.one β
      have hρβM : ∀ i, ρβ i ∈ M.carrier := fun i ↦ by
        cases i with
        | zero => exact h₀.inside hτK
        | succ _ => exact check_mem P.one_mem (TransitiveModel.trans aleph2In_mem hβκ)
      have hρβN : ∀ i, IsName P.P (ρβ i) := fun i ↦ by
        cases i with
        | zero => exact hτN
        | succ _ => exact isName_check P.one_mem_P _
      have := (truth_lemma hG (.eq 0 1) hρβM hρβN).mpr ⟨p, hpG, hpF⟩
      change val G τ = val G (check P.one β) at this
      rwa [hval, val_check hG.one_mem] at this
    exact heq ▸ hβK
  · rintro ⟨hαK, hακ⟩
    exact ⟨mem_hullGen.mpr ⟨check P.one α, h₀.check_mem hP1 hαK,
      isName_check P.one_mem_P α, val_check hG.one_mem α⟩, hακ⟩

end TopologyByExample.Forcing.CaptureFinal
