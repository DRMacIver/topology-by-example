/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# A family of Skolem hulls

The function which assigns to each member `ξ` of a set `κ ⊆ H` the Skolem hull in `H` of a fixed set
together with `ξ` lies in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- Characterizes `N = skolemHull H R (insert ξ S₀)` via a witnessing function `Gr : ω → 𝒫^M(H)`.
-/
private def SkolemHullChar (M : Set ZFSet.{u}) [TransitiveModel M]
    (H R S₀ ξ N : ZFSet.{u}) : Prop :=
  ∃ Gr ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H),
    (∀ x ∈ H, (∃ Y ∈ TransitiveModel.powersetIn M H, ZFSet.pair ∅ Y ∈ Gr ∧ x ∈ Y) ↔
      (x = ξ ∨ x ∈ S₀)) ∧
    (∀ m ∈ ZFSet.omega.{u}, ∀ Y ∈ TransitiveModel.powersetIn M H, ZFSet.pair m Y ∈ Gr →
      ∀ Y' ∈ TransitiveModel.powersetIn M H, ZFSet.pair (insert m m) Y' ∈ Gr →
        ∀ x ∈ H, x ∈ Y' ↔ (x ∈ Y ∨
          (∃ c ∈ codedFormulas.{u}, ∃ s ∈ finSeqs H,
            (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
            (∃ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H x s s' ∧
              ZFSet.pair c s' ∈ satRel H) ∧
            (∀ x' ∈ H, ZFSet.pair x' x ∈ R →
              ∀ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H x' s s' →
                ZFSet.pair c s' ∉ satRel H)))) ∧
    (∀ x ∈ N, ∃ Y ∈ ran Gr, x ∈ Y) ∧ (∀ Y ∈ ran Gr, Y ⊆ N)

private theorem skolemHullChar_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {H R S₀ ξ N : ZFSet.{u}} (hHM : H ∈ M) (hRM : R ∈ M) (hS₀M : S₀ ∈ M) (hξM : ξ ∈ M)
    (hS₀H : S₀ ⊆ H) (hξH : ξ ∈ H) :
    SkolemHullChar M H R S₀ ξ N ↔ N = skolemHull H R (insert ξ S₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs H ∈ M := finSeqs_mem_of_mem hHM
  have hSM : satRel H ∈ M := satRel_mem hHM
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  have hXSub : insert ξ S₀ ⊆ H := fun x hx =>
    (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hξH) (fun h => hS₀H h)
  have hXM : insert ξ S₀ ∈ M := TransitiveModel.insert_mem hξM hS₀M
  let f := skolemRecStep H R (finSeqs H) (satRel H) (insert ξ S₀)
  constructor
  · rintro ⟨Gr, hGrF, hBase, hStep, hN1, hN2⟩
    obtain ⟨_, hGrFunc⟩ := (TransitiveModel.mem_funsIn hW hPHM).mp hGrF
    have hGrEq : ∀ n : ℕ, apply Gr (zfNat.{u} n) = wfRec f (zfNat.{u} n) := by
      intro n; induction n with
      | zero =>
        rw [skolemRecStep_wfRec_zero hXSub]
        have hY0 := apply_mem_codomain hGrFunc (zfNat_mem_omega 0)
        have hP0 := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega 0)
        ext x; rw [ZFSet.mem_insert_iff]; constructor
        · intro hx
          have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hY0).2 hx
          exact (hBase x hxH).mp ⟨apply Gr ∅, hY0, hP0, hx⟩
        · intro hx
          obtain ⟨Y, _, h0Y, hxY⟩ := (hBase x (hXSub (ZFSet.mem_insert_iff.mpr hx))).mpr hx
          rwa [(isFunction_of_isFunc hGrFunc).2 ∅ Y (apply Gr ∅) h0Y hP0] at hxY
      | succ k ih =>
        rw [skolemRecStep_wfRec_succ k, ← ih]
        have hYk := apply_mem_codomain hGrFunc (zfNat_mem_omega k)
        have hYk1 := apply_mem_codomain hGrFunc (zfNat_mem_omega (k + 1))
        have hPk := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega k)
        have hPk1 := pair_apply_mem (isFunction_of_isFunc hGrFunc)
          (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega (k + 1))
        ext x; simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep]; constructor
        · intro hx
          have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hYk1).2 hx
          rcases (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mp hx
            with h1 | h2
          · exact Or.inl h1
          · exact Or.inr ⟨hxH, h2⟩
        · rintro (h1 | ⟨hxH, h2⟩)
          · have hxH := ((TransitiveModel.mem_powersetIn hHM).mp hYk).2 h1
            exact (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mpr (Or.inl h1)
          · exact (hStep (zfNat k) (zfNat_mem_omega k) _ hYk hPk _ hYk1 hPk1 x hxH).mpr (Or.inr h2)
    ext x; rw [skolemHull, ZFSet.mem_sUnion]; constructor
    · intro hxN
      obtain ⟨Y, hYR, hxY⟩ := hN1 x hxN
      obtain ⟨m, hmY⟩ := mem_ran.mp hYR
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hGrFunc.1 hmY)).1
      have hYEq : Y = wfRec f (zfNat n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hGrFunc) hmY).symm.trans (hGrEq n)
      exact ⟨wfRec f (zfNat n), mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr
        ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hYEq ▸ hxY⟩
    · rintro ⟨Y, hYR, hxY⟩
      obtain ⟨m, hmY⟩ := mem_ran.mp hYR
      obtain ⟨m', hm'W, hP⟩ := mem_wfRecGraph.mp hmY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'W
      exact hN2 (apply Gr (zfNat n)) (mem_ran.mpr ⟨zfNat n, pair_apply_mem
        (isFunction_of_isFunc hGrFunc) (dom_eq_of_isFunc hGrFunc ▸ zfNat_mem_omega n)⟩)
        ((hGrEq n).symm ▸ hxY)
  · rintro rfl
    let Gr := wfRecGraph f ZFSet.omega.{u}
    have hGrM : Gr ∈ M := by
      have hWitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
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
      have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 7) ∨
          (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ Y ∈ ran (ρ 2), ZFSet.pair m Y ∈ ρ 2 ∧
            (ρ 0 ∈ Y ∨
             (∃ c ∈ ρ 8, ∃ s ∈ ρ 5, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
               (∃ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) (ρ 0) s s' ∧ ZFSet.pair c s' ∈ ρ 6) ∧
               (∀ x' ∈ ρ 3, ZFSet.pair x' (ρ 0) ∈ ρ 4 →
                 ∀ s' ∈ ρ 5, IsConsFinSeq (ρ 9) (ρ 3) x' s s' → ZFSet.pair c s' ∉ ρ 6))))) :=
        ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 7)).or
          (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
            (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              ((PureDelta0.mem 2 0).or (hWitRaw.reindex shift))))))
      obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hHM
        [H, R, finSeqs H, satRel H, insert ξ S₀, codedFormulas.{u}, ZFSet.omega.{u}]
        fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      exact wfRecGraph_mem hGM hGDef hW
    obtain ⟨hGrFn, _, _⟩ := wfRecGraph_props f ZFSet.omega.{u}
    have hGrF : Gr ∈ TransitiveModel.funsIn M ZFSet.omega.{u}
        (TransitiveModel.powersetIn M H) := by
      refine (TransitiveModel.mem_funsIn hW hPHM).mpr ⟨hGrM, ⟨fun p hp => ?_, fun m hm => ?_⟩⟩
      · obtain ⟨m, hmW, rfl⟩ := mem_wfRecGraph.mp hp
        have hSub : wfRec f m ⊆ H := by rw [wfRec_eq]; exact fun _ hx => (ZFSet.mem_sep.mp hx).1
        have hMem : wfRec f m ∈ M := hTrans (ran_mem hGrM) (mem_ran.mpr ⟨m, hp⟩)
        exact ZFSet.pair_mem_prod.mpr ⟨hmW, (TransitiveModel.mem_powersetIn hHM).mpr ⟨hMem, hSub⟩⟩
      · exact ⟨wfRec f m, mem_wfRecGraph.mpr ⟨m, hm, rfl⟩,
          fun Y hY => hGrFn.2 m Y (wfRec f m) hY (mem_wfRecGraph.mpr ⟨m, hm, rfl⟩)⟩
    refine ⟨Gr, hGrF, fun x hxH => ?_, fun m hmW Y _ hmY Y' _ hm1Y' x hxH => ?_,
      fun x hx => ZFSet.mem_sUnion.mp hx, fun Y hY x hx => ZFSet.mem_sUnion.mpr ⟨Y, hY, hx⟩⟩
    · have hY0 : wfRec f ∅ = insert ξ S₀ := skolemRecStep_wfRec_zero hXSub
      constructor
      · rintro ⟨Y, _, h0Y, hxY⟩
        obtain ⟨a, _, hP⟩ := mem_wfRecGraph.mp h0Y; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ZFSet.mem_insert_iff.mp (hY0 ▸ hxY)
      · intro hx
        refine ⟨insert ξ S₀, (TransitiveModel.mem_powersetIn hHM).mpr ⟨hXM, hXSub⟩,
          hY0 ▸ mem_wfRecGraph.mpr ⟨∅, ZFSet.omega_zero, rfl⟩, ZFSet.mem_insert_iff.mpr hx⟩
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨a, _, hP1⟩ := mem_wfRecGraph.mp hmY; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
      obtain ⟨b, _, hP2⟩ := mem_wfRecGraph.mp hm1Y'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
      change x ∈ wfRec f (zfNat (k + 1)) ↔ _
      rw [skolemRecStep_wfRec_succ k]
      simp only [skolemStep, ZFSet.mem_union, ZFSet.mem_sep, hxH, true_and]; rfl

/-- Given `H, R, S₀, κ ∈ M` with `S₀ ⊆ H` and `κ ⊆ H`, there is a function `Nmap : κ → 𝒫^M(H)` in
`M` with `apply Nmap ξ = skolemHull H R (insert ξ S₀)` for every `ξ ∈ κ`. -/
theorem exists_skolemHull_map {M : Set ZFSet.{u}} [TransitiveModel M]
    {H R S₀ κ : ZFSet.{u}} (hHM : H ∈ M) (hRM : R ∈ M) (hS₀M : S₀ ∈ M) (hκM : κ ∈ M)
    (hS₀H : S₀ ⊆ H) (hκH : κ ⊆ H) :
    ∃ Nmap ∈ M, ZFSet.IsFunc κ (TransitiveModel.powersetIn M H) Nmap ∧
      ∀ ξ ∈ κ, apply Nmap ξ = skolemHull H R (insert ξ S₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hFM : finSeqs H ∈ M := finSeqs_mem_of_mem hHM
  have hSM : satRel H ∈ M := satRel_mem hHM
  have hPHM : TransitiveModel.powersetIn M H ∈ M := TransitiveModel.powersetIn_mem hHM
  have hGrSpaceM : TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H) ∈ M :=
    TransitiveModel.funsIn_mem hW hPHM
  have hWitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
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
  have hDef : Definable2 M (SkolemHullChar M H R S₀) := by
    let shift : ℕ → ℕ
      | 0 => 0 | 1 => 10 | 2 => 11 | 3 => 12 | 4 => 13 | 5 => 2 | 6 => 14 | _ => 8
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ Gr ∈ ρ 2,
          (∀ x ∈ ρ 5, (∃ Y ∈ ρ 4, (∃ e ∈ ρ 3, e = ∅ ∧ ZFSet.pair e Y ∈ Gr) ∧ x ∈ Y) ↔
            (x = ρ 0 ∨ x ∈ ρ 10)) ∧
          (∀ m ∈ ρ 3, ∀ Y ∈ ρ 4, ZFSet.pair m Y ∈ Gr →
            ∀ Y' ∈ ρ 4, (∃ m' ∈ ρ 3, m' = insert m m ∧ ZFSet.pair m' Y' ∈ Gr) →
              ∀ x ∈ ρ 5, x ∈ Y' ↔ (x ∈ Y ∨
                (∃ c ∈ ρ 9, ∃ s ∈ ρ 7, (∀ p ∈ s, ∃ j v, p = ZFSet.pair j v ∧ v ∈ Y) ∧
                  (∃ s' ∈ ρ 7, IsConsFinSeq (ρ 3) (ρ 5) x s s' ∧ ZFSet.pair c s' ∈ ρ 8) ∧
                  (∀ x' ∈ ρ 5, ZFSet.pair x' x ∈ ρ 6 →
                    ∀ s' ∈ ρ 7, IsConsFinSeq (ρ 3) (ρ 5) x' s s' → ZFSet.pair c s' ∉ ρ 8)))) ∧
          (∀ x ∈ ρ 1, ∃ Y ∈ ran Gr, x ∈ Y) ∧ (∀ Y ∈ ran Gr, Y ⊆ ρ 1)) :=
      PureDelta0.bex 2
        ((PureDelta0.ball 6
          ((PureDelta0.bex 6 ((PureDelta0.bex 6 ((PureDelta0.isEmpty 0).and
            (PureDelta0.pair_mem 0 1 3))).and (PureDelta0.mem 1 0))).iff
            ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 12)))).and
        ((PureDelta0.ball 4 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 2).imp
          (PureDelta0.ball 7 ((PureDelta0.bex 7 ((PureDelta0.isSucc 3 0).and
            (PureDelta0.pair_mem 0 1 4))).imp
            (PureDelta0.ball 9 ((PureDelta0.mem 0 1).iff
              ((PureDelta0.mem 0 2).or (hWitRaw.reindex shift))))))))).and
        ((PureDelta0.ball 2 (PureDelta0.bex_ran 1 (PureDelta0.mem 1 0))).and
          (PureDelta0.ball_ran 0 (PureDelta0.subset 0 3)))))
    refine (hRaw.toDefinable2
      [TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M H), ZFSet.omega.{u},
        TransitiveModel.powersetIn M H, H, R, finSeqs H, satRel H, codedFormulas.{u}, S₀]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption).of_iff
      fun ρ _ => ?_
    simp only [SkolemHullChar, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    refine exists_congr fun Gr => and_congr_right fun _ => and_congr ?_ (and_congr ?_ Iff.rfl)
    · refine forall_congr' fun x => imp_congr_right fun _ => iff_congr ?_ Iff.rfl
      refine exists_congr fun Y => and_congr_right fun _ => and_congr_left fun _ =>
        ⟨fun ⟨e, _, h0, hp⟩ => h0 ▸ hp, fun hp => ⟨∅, ZFSet.omega_zero, rfl, hp⟩⟩
    · refine forall_congr' fun m => imp_congr_right fun hm => forall_congr' fun Y =>
        imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun Y' =>
        imp_congr_right fun _ => imp_congr ?_ Iff.rfl
      exact ⟨fun ⟨m', _, hEq, hp⟩ => hEq ▸ hp,
        fun hp => ⟨insert m m, ZFSet.omega_succ hm, rfl, hp⟩⟩
  let Nmap := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ N ∈ TransitiveModel.powersetIn M H,
    pr = ZFSet.pair ξ N ∧ N = skolemHull H R (insert ξ S₀))
    (ZFSet.prod κ (TransitiveModel.powersetIn M H))
  have hNmapM : Nmap ∈ M := by
    have hD1 : Definable1 M (fun pr => ∃ ξ ∈ κ, ∃ N ∈ TransitiveModel.powersetIn M H,
        pr = ZFSet.pair ξ N ∧ SkolemHullChar M H R S₀ ξ N) :=
      (DefinablePred.bex_const hTrans hκM (DefinablePred.bex_const hTrans hPHM
        ((Delta0Pred.isPair hTrans (TransitiveModel.nonempty (M := M)) 1 0 2).toDefinable.and
          (hDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hκM hPHM)
    exact exists_congr fun ξ => and_congr_right fun hξ => exists_congr fun N =>
      and_congr_right fun _ => and_congr_right fun _ =>
      skolemHullChar_iff hHM hRM hS₀M (hTrans hκM hξ) hS₀H (hκH hξ)
  have hNmapFunc : ZFSet.IsFunc κ (TransitiveModel.powersetIn M H) Nmap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hXM : insert ξ S₀ ∈ M := TransitiveModel.insert_mem (hTrans hκM hξ) hS₀M
    have hNPH : skolemHull H R (insert ξ S₀) ∈ TransitiveModel.powersetIn M H :=
      (TransitiveModel.mem_powersetIn hHM).mpr
        ⟨skolemHull_mem_general hHM hRM hXM, skolemHull_subset_ambient⟩
    refine ⟨skolemHull H R (insert ξ S₀), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hNPH⟩, ξ, hξ, _, hNPH, rfl, rfl⟩, fun N hN => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, rfl⟩ := ZFSet.mem_sep.mp hN
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  refine ⟨Nmap, hNmapM, hNmapFunc, fun ξ hξ => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hNmapFunc)
    (dom_eq_of_isFunc hNmapFunc ▸ hξ)
  obtain ⟨_, _, _, _, _, hEq, hN⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hEq
  exact hE2.trans hN

end ChainConditions

end TopologyByExample.Forcing
