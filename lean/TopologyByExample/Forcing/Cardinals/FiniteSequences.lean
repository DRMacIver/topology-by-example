/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Satisfaction.Basic

/-!
# The number of finite sequences

The set of finite sequences of elements of a set `A` belongs to every transitive model which
contains `A`. The finite sequences from an infinite cardinal `μ` inject into `μ` in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `PureDelta0` step predicate for encoding finite sequences `s : n → μ` into `μ`. -/
private theorem pureDelta0_finSeqCodeStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=p, 1=n, 2=r, 3=F, 4=μ, 5=φ`
      ∃ s v, ρ 0 = ZFSet.pair s v ∧ s ∈ ρ 3 ∧ v ∈ ρ 4 ∧ ZFSet.IsFunc (ρ 1) (ρ 4) s ∧
        ((ρ 1 = ∅ ∧ v = ∅) ∨
         (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ g ∈ ran (ρ 2), ZFSet.pair k g ∈ ρ 2 ∧
            ∃ s' ∈ ρ 3, ∃ v' ∈ ρ 4, ∃ a ∈ ρ 4,
              s = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k (ρ 4) s' ∧
              ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) v ∈ ρ 5))) := by
  have hPairφ (a b v phi : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ phi) :=
    (PureDelta0.bex_pair_mem phi ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hInsPair (k a s' s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ s = insert (ZFSet.pair (ρ k) (ρ a)) (ρ s')) :=
    (PureDelta0.bex s ((PureDelta0.isPair (k + 1) (a + 1) 0).and
      (PureDelta0.isInsert 0 (s' + 1) (s + 1)))).of_iff fun ρ =>
        ⟨fun ⟨q, _, hq, hi⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hi; rw [← hq]; exact hi,
         fun h => ⟨ZFSet.pair (ρ k) (ρ a), h ▸ ZFSet.mem_insert _ _, rfl, h⟩⟩
  have hBase : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 3 = ∅ ∧ ρ 0 = ∅) :=
    (PureDelta0.isEmpty 3).and (PureDelta0.isEmpty 0)
  have hStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k ∈ ρ 3, ρ 3 = insert k k ∧ ∃ g ∈ ran (ρ 4), ZFSet.pair k g ∈ ρ 4 ∧
        ∃ s' ∈ ρ 5, ∃ v' ∈ ρ 6, ∃ a ∈ ρ 6,
          ρ 1 = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k (ρ 6) s' ∧
          ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) (ρ 0) ∈ ρ 7) :=
    PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
      (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 10
          ((hInsPair 4 0 2 6).and ((PureDelta0.isFunc 4 11 2).and
            ((PureDelta0.pair_mem 2 1 3).and (hPairφ 1 0 5 12))))))))))
  exact PureDelta0.bex_pair 0
    ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 6).and
      ((PureDelta0.isFunc 3 6 1).and (hBase.or hStep))))

private theorem pureDelta0_finSeqCodeFull :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s u, ρ 0 = ZFSet.pair s u ∧ ∃ n ∈ ρ 1, ∃ g ∈ ran (ρ 2), ZFSet.pair n g ∈ ρ 2 ∧
        ∃ v ∈ ρ 3, ZFSet.pair s v ∈ g ∧ ZFSet.pair (ZFSet.pair n v) u ∈ ρ 4) :=
  PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex_ran 5
    ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 4 0 1).and
      ((PureDelta0.bex_pair_mem 9 ((PureDelta0.isPair 4 2 1).and (PureDelta0.eq 0 5))).of_iff
        fun ρ => ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 0), ρ 3, h, rfl, rfl⟩⟩))))))

/-- For every infinite cardinal `μ ∈ M`, `finSeqs μ` injects into `μ` inside `M`
(assuming `finSeqs μ ∈ M`). -/
theorem hasInjectionIn_finSeqs_card {μ : ZFSet.{u}} (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hFM : finSeqs μ ∈ M) :
    HasInjectionIn M (finSeqs μ) μ := by
  obtain ⟨φ, hφM, hφInj⟩ := hasInjectionIn_card_prod_self hμM hμCard hWμ
  have hφF := hφInj.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0μ : (∅ : ZFSet.{u}) ∈ μ := hWμ (zfNat_mem_omega 0)
  have hFμM : ZFSet.prod (finSeqs μ) μ ∈ M := TransitiveModel.prod_mem hFM hμM
  let l := [finSeqs μ, μ, φ]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_finSeqCodeStep hFμM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun p => ∃ s v, p = ZFSet.pair s v ∧ s ∈ finSeqs μ ∧ v ∈ μ ∧
      ZFSet.IsFunc n μ s ∧
      ((n = ∅ ∧ v = ∅) ∨
       (∃ k ∈ n, n = insert k k ∧ ∃ g ∈ ran r, ZFSet.pair k g ∈ r ∧
          ∃ s' ∈ finSeqs μ, ∃ v' ∈ μ, ∃ a ∈ μ,
            s = insert (ZFSet.pair k a) s' ∧ ZFSet.IsFunc k μ s' ∧
            ZFSet.pair s' v' ∈ g ∧ ZFSet.pair (ZFSet.pair v' a) v ∈ φ))) (ZFSet.prod (finSeqs μ) μ)
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hPairφIff : ∀ a ∈ μ, ∀ b ∈ μ, ∀ v ∈ μ,
      ZFSet.pair (ZFSet.pair a b) v ∈ φ ↔ v = apply φ (ZFSet.pair a b) := fun a ha b hb _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφF) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφF)
      ((dom_eq_of_isFunc hφF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)⟩
  have hStage : ∀ n : ℕ,
      (∀ p ∈ wfRec G (zfNat.{u} n),
        ∃ s v, p = ZFSet.pair s v ∧ ZFSet.IsFunc (zfNat.{u} n) μ s ∧ v ∈ μ) ∧
      (∀ s, ZFSet.IsFunc (zfNat.{u} n) μ s → ∃! v, ZFSet.pair s v ∈ wfRec G (zfNat.{u} n)) ∧
      (∀ s₁ s₂ v, ZFSet.pair s₁ v ∈ wfRec G (zfNat.{u} n) →
        ZFSet.pair s₂ v ∈ wfRec G (zfNat.{u} n) → s₁ = s₂) := by
    intro n; induction n with
    | zero =>
      have h0 : wfRec G (zfNat.{u} 0) = {ZFSet.pair ∅ ∅} := by
        rw [wfRec_eq]; ext p
        simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
        constructor
        · rintro ⟨_, s, v, rfl, _, _, hsF, ⟨_, rfl⟩ | ⟨k, hk, _⟩⟩
          · have hs0 : s = ∅ := by
              ext q; simp only [ZFSet.notMem_empty, iff_false]
              intro hq; obtain ⟨x, hx, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hq)
              exact ZFSet.notMem_empty _ hx
            rw [hs0]
          · exact (ZFSet.notMem_empty _ hk).elim
        · rintro rfl
          have h0F : ZFSet.IsFunc (∅ : ZFSet.{u}) μ ∅ :=
            ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨∅, zfNat_mem_omega 0, h0F⟩, h0μ⟩,
            ∅, ∅, rfl, mem_finSeqs.mpr ⟨∅, zfNat_mem_omega 0, h0F⟩, h0μ, h0F, Or.inl ⟨trivial, rfl⟩⟩
      rw [h0]
      refine ⟨fun p hp => ?_, fun s hsF => ?_, fun s₁ s₂ v h1 h2 => ?_⟩
      · rw [ZFSet.mem_singleton] at hp; subst hp
        exact ⟨∅, ∅, rfl, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun _ h => (ZFSet.notMem_empty _ h).elim⟩, h0μ⟩
      · have hs0 : s = ∅ := by
          ext q; simp only [ZFSet.notMem_empty, iff_false]
          intro hq; obtain ⟨x, hx, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hq)
          exact ZFSet.notMem_empty _ hx
        subst hs0
        exact ⟨∅, ZFSet.mem_singleton.mpr rfl,
          fun v hv => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hv)).2⟩
      · rw [ZFSet.mem_singleton] at h1 h2
        exact (ZFSet.pair_inj.mp h1).1.trans (ZFSet.pair_inj.mp h2).1.symm
    | succ n ih =>
      have hStepIff : ∀ s v, ZFSet.pair s v ∈ wfRec G (zfNat.{u} (n + 1)) ↔
          ZFSet.IsFunc (zfNat.{u} (n + 1)) μ s ∧ v ∈ μ ∧
          ∃ s' v' a, s' ∈ finSeqs μ ∧ v' ∈ μ ∧ a ∈ μ ∧
            s = insert (ZFSet.pair (zfNat.{u} n) a) s' ∧ ZFSet.IsFunc (zfNat.{u} n) μ s' ∧
            ZFSet.pair s' v' ∈ wfRec G (zfNat.{u} n) ∧ v = apply φ (ZFSet.pair v' a) := by
        intro s v; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
        constructor
        · rintro ⟨_, s₁, v₁, hp, _, hvμ, hsF, ⟨h0, _⟩ |
            ⟨k, hkn, hkeq, g, _, hkg, s', hs'F, v', hv'μ, a, haμ, hsEq, hs'Func, hs'v', hφv⟩⟩
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert (zfNat n) (zfNat n))).elim
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hkn (zfNat_mem_omega (n + 1)))
            have hmn : m = n := Nat.succ.inj (zfNat_injective hkeq.symm)
            subst hmn
            obtain ⟨_, _, hkgp⟩ := mem_wfRecGraph.mp hkg
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hkgp
            exact ⟨hsF, hvμ, s', v', a, hs'F, hv'μ, haμ, hsEq, hs'Func, hs'v',
              (hPairφIff v' hv'μ a haμ v hvμ).mp hφv⟩
        · rintro ⟨hsF, hvμ, s', v', a, hs'F, hv'μ, haμ, hsEq, hs'Func, hs'v', rfl⟩
          have hsFin : s ∈ finSeqs μ := mem_finSeqs.mpr ⟨zfNat (n + 1), zfNat_mem_omega _, hsF⟩
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨hsFin, hvμ⟩, s, _, rfl, hsFin, hvμ, hsF,
            Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat n),
              mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
              mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩,
              s', hs'F, v', hv'μ, a, haμ, hsEq, hs'Func, hs'v',
              (hPairφIff v' hv'μ a haμ _ hvμ).mpr rfl⟩⟩
      refine ⟨fun p hp => ?_, fun s hsF => ?_, fun s₁ s₂ v h1 h2 => ?_⟩
      · rw [wfRec_eq] at hp
        obtain ⟨_, s, v, rfl, _, hvμ, hsF, _⟩ := ZFSet.mem_sep.mp hp
        exact ⟨s, v, rfl, hsF, hvμ⟩
      · let s' := restrict s (zfNat.{u} n)
        obtain ⟨a, hna, haUniq⟩ := hsF.2 (zfNat n) (ZFSet.mem_insert _ _)
        have haμ : a ∈ μ := (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
        have hs'Func : ZFSet.IsFunc (zfNat.{u} n) μ s' := by
          refine ⟨fun p hp => ?_, fun k hk => ?_⟩
          · obtain ⟨hps, j, hjn, w, rfl⟩ := mem_restrict.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨hjn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
          · obtain ⟨w, hkw, hwU⟩ := hsF.2 k (ZFSet.mem_insert_of_mem _ hk)
            exact ⟨w, mem_restrict.mpr ⟨hkw, k, hk, w, rfl⟩,
              fun w' hw' => hwU w' (mem_restrict.mp hw').1⟩
        have hsEq : s = insert (ZFSet.pair (zfNat.{u} n) a) s' := by
          ext p; rw [ZFSet.mem_insert_iff, mem_restrict]
          constructor
          · intro hps
            obtain ⟨k, hkn1, w, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
            rcases ZFSet.mem_insert_iff.mp hkn1 with rfl | hkn
            · exact Or.inl (congrArg (ZFSet.pair _) (haUniq w hps))
            · exact Or.inr ⟨hps, k, hkn, w, rfl⟩
          · rintro (rfl | ⟨hps, _⟩) <;> assumption
        obtain ⟨v', hv'mem, hv'uniq⟩ := ih.2.1 s' hs'Func
        have hv'μ : v' ∈ μ := by
          obtain ⟨_, _, hp, _, hv⟩ := ih.1 _ hv'mem
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp; exact hv
        have hvμ := apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨hv'μ, haμ⟩)
        refine ⟨apply φ (ZFSet.pair v' a), (hStepIff s _).mpr
          ⟨hsF, hvμ, s', v', a, mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, hs'Func⟩,
            hv'μ, haμ, hsEq, hs'Func, hv'mem, rfl⟩, fun w hw => ?_⟩
        obtain ⟨_, _, s'', v'', a'', _, _, _, hsEq'', hs''Func, hs''v'', rfl⟩ :=
          (hStepIff s w).mp hw
        have haEq : a'' = a := haUniq a'' (hsEq'' ▸ ZFSet.mem_insert _ _)
        have hs'Eq : s'' = s' := by
          ext p; rw [mem_restrict]
          constructor
          · intro hp
            obtain ⟨k, hkn, u, _, rfl⟩ := ZFSet.mem_prod.mp (hs''Func.1 hp)
            exact ⟨hsEq'' ▸ ZFSet.mem_insert_of_mem _ hp, k, hkn, u, rfl⟩
          · rintro ⟨hps, k, hkn, u, rfl⟩
            rw [hsEq''] at hps
            rcases ZFSet.mem_insert_iff.mp hps with hp | hp
            · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hkn)).elim
            · exact hp
        subst hs'Eq; subst haEq; rw [hv'uniq v'' hs''v'']
      · obtain ⟨_, _, s₁', v₁', a₁, _, hv₁'μ, ha₁μ, hs₁Eq, _, h1', hveq1⟩ := (hStepIff s₁ v).mp h1
        obtain ⟨_, _, s₂', v₂', a₂, _, hv₂'μ, ha₂μ, hs₂Eq, _, h2', hveq2⟩ := (hStepIff s₂ v).mp h2
        have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hv₁'μ, ha₁μ⟩)
          (ZFSet.pair_mem_prod.mpr ⟨hv₂'μ, ha₂μ⟩) (hveq1.symm.trans hveq2)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [hs₁Eq, hs₂Eq, ih.2.2 s₁' s₂' v₁' h1' h2']
  let full := ZFSet.sep (fun p => ∃ s u, p = ZFSet.pair s u ∧
      ∃ n ∈ ZFSet.omega.{u}, ∃ g ∈ ran seq, ZFSet.pair n g ∈ seq ∧
      ∃ v ∈ μ, ZFSet.pair s v ∈ g ∧ ZFSet.pair (ZFSet.pair n v) u ∈ φ) (ZFSet.prod (finSeqs μ) μ)
  have hFullM : full ∈ M := by
    have hD1 := pureDelta0_finSeqCodeFull.toDefinable1 (M := M) [ZFSet.omega, seq, μ, φ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hFμM
  refine ⟨full, hFullM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun s hsF => ?_⟩,
    fun s₁ _ s₂ _ u _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hsF
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨v, hvm, hvU⟩ := (hStage m).2.1 s hsFunc
    have hvμ : v ∈ μ := by
      obtain ⟨_, _, hp, _, hv⟩ := (hStage m).1 _ hvm
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp; exact hv
    have huμ := apply_mem_codomain hφF (ZFSet.pair_mem_prod.mpr ⟨hWμ hnW, hvμ⟩)
    refine ⟨apply φ (ZFSet.pair (zfNat m) v),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsF, huμ⟩, s, _, rfl, zfNat m, hnW,
        wfRec G (zfNat m), mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, hnW, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat m, hnW, rfl⟩, v, hvμ, hvm,
        pair_apply_mem (isFunction_of_isFunc hφF)
          ((dom_eq_of_isFunc hφF).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hWμ hnW, hvμ⟩)⟩, fun u' hu' => ?_⟩
    obtain ⟨_, _, _, hp, n', hn'W, g', _, hn'g', v', _, hsv', hφu'⟩ := ZFSet.mem_sep.mp hu'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨_, _, hgp⟩ := mem_wfRecGraph.mp hn'g'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hn'W
    obtain ⟨_, _, hp', hsFunc', _⟩ := (hStage m').1 _ hsv'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hm'm : m' = m :=
      zfNat_injective ((dom_eq_of_isFunc hsFunc').symm.trans (dom_eq_of_isFunc hsFunc))
    subst hm'm; rw [hvU v' hsv'] at hφu'
    exact (apply_eq_of_mem (isFunction_of_isFunc hφF) hφu').symm
  · obtain ⟨_, _, _, hp1, n₁, hn₁W, g₁, _, hn₁g₁, v₁, hv₁μ, hs₁v₁, hφ1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, hn₂W, g₂, _, hn₂g₂, v₂, hv₂μ, hs₂v₂, hφ2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₁W, hv₁μ⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hWμ hn₂W, hv₂μ⟩)
      ((apply_eq_of_mem (isFunction_of_isFunc hφF) hφ1).trans
        (apply_eq_of_mem (isFunction_of_isFunc hφF) hφ2).symm)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨_, _, hgp1⟩ := mem_wfRecGraph.mp hn₁g₁; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp1
    obtain ⟨_, _, hgp2⟩ := mem_wfRecGraph.mp hn₂g₂; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgp2
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁W
    exact (hStage m).2.2 s₁ s₂ v₁ hs₁v₁ hs₂v₂

/-- For any `A, B ∈ M`, an injection `A ↪ B` in `M` induces an injection `finSeqs A ↪ finSeqs B`
in `M` (assuming `finSeqs A, finSeqs B ∈ M`). -/
theorem hasInjectionIn_finSeqs_mono {A B : ZFSet.{u}} (hAM : A ∈ M) (hBM : B ∈ M)
    (hFA : finSeqs A ∈ M) (hFB : finSeqs B ∈ M) (hinj : HasInjectionIn M A B) :
    HasInjectionIn M (finSeqs A) (finSeqs B) := by
  obtain ⟨e, heM, heInj⟩ := hinj
  have heF := heInj.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let f := ZFSet.sep (fun p => ∃ s t, p = ZFSet.pair s t ∧
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s ∧ ZFSet.IsFunc n B t ∧
      ∀ k ∈ n, ∀ a ∈ A, ZFSet.pair k a ∈ s → ∃ b ∈ B, ZFSet.pair a b ∈ e ∧ ZFSet.pair k b ∈ t)
    (ZFSet.prod (finSeqs A) (finSeqs B))
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s t, ρ 0 = ZFSet.pair s t ∧ ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) s ∧
          ZFSet.IsFunc n (ρ 3) t ∧
          ∀ k ∈ n, ∀ a ∈ ρ 2, ZFSet.pair k a ∈ s →
            ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 4 ∧ ZFSet.pair k b ∈ t) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 3
        ((PureDelta0.isFunc 0 5 2).and ((PureDelta0.isFunc 0 6 1).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.pair_mem 2 0 4)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A, B, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFA hFB)
  refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun s hsF => ?_⟩,
    fun s₁ _ s₂ _ t _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hsF
    let t := ZFSet.sep (fun q => ∃ k b, q = ZFSet.pair k b ∧
        ∃ a ∈ A, ZFSet.pair k a ∈ s ∧ ZFSet.pair a b ∈ e) (ZFSet.prod n B)
    have htFunc : ZFSet.IsFunc n B t := by
      refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun k hk => ?_⟩
      obtain ⟨a, hka, haU⟩ := hsFunc.2 k hk
      have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).2
      obtain ⟨b, hab, hbU⟩ := heF.2 a haA
      have hbB : b ∈ B := (ZFSet.pair_mem_prod.mp (heF.1 hab)).2
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hbB⟩, k, b, rfl, a, haA, hka, hab⟩,
        fun b' hb' => ?_⟩
      obtain ⟨_, _, _, hp, a', _, hka', ha'b'⟩ := ZFSet.mem_sep.mp hb'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [haU a' hka'] at ha'b'
      exact hbU b' ha'b'
    have htF : t ∈ finSeqs B := mem_finSeqs.mpr ⟨n, hnW, htFunc⟩
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsF, htF⟩, s, t, rfl, n, hnW, hsFunc,
        htFunc, fun k hk a haA hka => ?_⟩, fun t' ht' => ?_⟩
    · obtain ⟨b, hab, _⟩ := heF.2 a haA
      have hbB : b ∈ B := (ZFSet.pair_mem_prod.mp (heF.1 hab)).2
      exact ⟨b, hbB, hab, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hbB⟩, k, b, rfl, a, haA, hka, hab⟩⟩
    · obtain ⟨_, _, _, hp, n', _, hsFunc', ht'Func, hMap⟩ := ZFSet.mem_sep.mp ht'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hneq : n' = n := (dom_eq_of_isFunc hsFunc').symm.trans (dom_eq_of_isFunc hsFunc)
      subst hneq
      ext q
      constructor
      · intro hq
        obtain ⟨k, hkn, b', _, rfl⟩ := ZFSet.mem_prod.mp (ht'Func.1 hq)
        obtain ⟨a, hka, _⟩ := hsFunc.2 k hkn
        have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).2
        obtain ⟨b, hbB, hab, hkb⟩ := hMap k hkn a haA hka
        have hbeq : b' = b := (isFunction_of_isFunc ht'Func).2 k b' b hq hkb
        exact hbeq ▸ ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hkn, hbB⟩, k, b, rfl, a, haA, hka, hab⟩
      · intro hq
        obtain ⟨_, k, b, rfl, a, haA, hka, hab⟩ := ZFSet.mem_sep.mp hq
        have hkn := (ZFSet.pair_mem_prod.mp (hsFunc.1 hka)).1
        obtain ⟨b', _, hab', hkb'⟩ := hMap k hkn a haA hka
        have hbeq : b = b' := (isFunction_of_isFunc heF).2 a b b' hab hab'
        exact hbeq ▸ hkb'
  · obtain ⟨_, _, _, hp1, n₁, _, hs₁F, htF1, hMap1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, n₂, _, hs₂F, htF2, hMap2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hneq : n₁ = n₂ := (dom_eq_of_isFunc htF1).symm.trans (dom_eq_of_isFunc htF2)
    subst hneq
    ext q
    constructor
    · intro hq
      obtain ⟨k, hkn, a₁, ha₁A, rfl⟩ := ZFSet.mem_prod.mp (hs₁F.1 hq)
      obtain ⟨b₁, _, ha₁b₁, hkb₁⟩ := hMap1 k hkn a₁ ha₁A hq
      obtain ⟨a₂, hka₂, _⟩ := hs₂F.2 k hkn
      have ha₂A : a₂ ∈ A := (ZFSet.pair_mem_prod.mp (hs₂F.1 hka₂)).2
      obtain ⟨b₂, _, ha₂b₂, hkb₂⟩ := hMap2 k hkn a₂ ha₂A hka₂
      have hbeq : b₁ = b₂ := (isFunction_of_isFunc htF1).2 k b₁ b₂ hkb₁ hkb₂
      have haeq : a₁ = a₂ := heInj.apply_inj ha₁A ha₂A
        ((apply_eq_of_mem (isFunction_of_isFunc heF) ha₁b₁).trans
          (hbeq ▸ (apply_eq_of_mem (isFunction_of_isFunc heF) ha₂b₂).symm))
      exact haeq ▸ hka₂
    · intro hq
      obtain ⟨k, hkn, a₂, ha₂A, rfl⟩ := ZFSet.mem_prod.mp (hs₂F.1 hq)
      obtain ⟨b₂, _, ha₂b₂, hkb₂⟩ := hMap2 k hkn a₂ ha₂A hq
      obtain ⟨a₁, hka₁, _⟩ := hs₁F.2 k hkn
      have ha₁A : a₁ ∈ A := (ZFSet.pair_mem_prod.mp (hs₁F.1 hka₁)).2
      obtain ⟨b₁, _, ha₁b₁, hkb₁⟩ := hMap1 k hkn a₁ ha₁A hka₁
      have hbeq : b₁ = b₂ := (isFunction_of_isFunc htF1).2 k b₁ b₂ hkb₁ hkb₂
      have haeq : a₁ = a₂ := heInj.apply_inj ha₁A ha₂A
        ((apply_eq_of_mem (isFunction_of_isFunc heF) ha₁b₁).trans
          (hbeq ▸ (apply_eq_of_mem (isFunction_of_isFunc heF) ha₂b₂).symm))
      exact haeq ▸ hka₁

/-- `finSeqs A ∈ M` for any `A ∈ M` in any `[TransitiveModel M]`. -/
theorem finSeqs_mem_of_mem {A : ZFSet.{u}} (hAM : A ∈ M) : finSeqs A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW hAM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.isFunc 0 3 1)
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, A] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hMemOfFunc : ∀ m : ℕ, ∀ s, ZFSet.IsFunc (zfNat.{u} m) A s → s ∈ M := by
    intro m; induction m with
    | zero =>
      intro s hF
      have hs0 : s = ∅ := by
        ext p; simp only [ZFSet.notMem_empty, iff_false]; intro hp
        obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hF.1 hp)
        exact ZFSet.notMem_empty k hk
      exact hs0 ▸ TransitiveModel.empty_mem M
    | succ m ih =>
      intro s hF
      let s' := ZFSet.sep (fun p => ∃ k ∈ zfNat.{u} m, ∃ a ∈ A, p = ZFSet.pair k a) s
      have hs'F : ZFSet.IsFunc (zfNat.{u} m) A s' := by
        refine ⟨fun p hp => ?_, fun k hk => ?_⟩
        · obtain ⟨_, k, hk, a, ha, rfl⟩ := ZFSet.mem_sep.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨hk, ha⟩
        · obtain ⟨a, hka, hU⟩ := hF.2 k (ZFSet.mem_insert_of_mem _ hk)
          have haA := (ZFSet.pair_mem_prod.mp (hF.1 hka)).2
          exact ⟨a, ZFSet.mem_sep.mpr ⟨hka, k, hk, a, haA, rfl⟩,
            fun a' ha' => hU a' (ZFSet.mem_sep.mp ha').1⟩
      obtain ⟨am, hma, _⟩ := hF.2 (zfNat.{u} m) (ZFSet.mem_insert _ _)
      have hamA := (ZFSet.pair_mem_prod.mp (hF.1 hma)).2
      have hsEq : s = insert (ZFSet.pair (zfNat.{u} m) am) s' := by
        ext p; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
        constructor
        · intro hp
          obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
          rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
          · left; rw [(isFunction_of_isFunc hF).2 _ a am hp hma]
          · right; exact ⟨hp, k, hkm, a, ha, rfl⟩
        · rintro (rfl | ⟨hp, _⟩)
          · exact hma
          · exact hp
      rw [hsEq]
      exact TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (TransitiveModel.trans hW (zfNat_mem_omega m))
          (TransitiveModel.trans hAM hamA)) (ih s' hs'F)
  have hEq : finSeqs A = ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s)
      (TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} A)) := by
    ext s; rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW hAM)]
    constructor
    · intro hs
      obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨⟨hMemOfFunc m s hF, fun p hp => by
        obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hk, ha⟩⟩,
        zfNat m, hn, hF⟩
    · rintro ⟨_, n, hn, hF⟩; exact mem_finSeqs.mpr ⟨n, hn, hF⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hPowM

/-- An injection `B ↪ κ` in `M` induces an injection `finSeqs B ↪ finSeqs κ` in `M`. -/
theorem hasInjectionIn_finSeqs_map {B κ : ZFSet.{u}} (hBM : B ∈ M) (hκM : κ ∈ M)
    (hBInj : HasInjectionIn M B κ) :
    HasInjectionIn M (finSeqs B) (finSeqs κ) := by
  have hFB := finSeqs_mem_of_mem hBM
  have hFκ := finSeqs_mem_of_mem hκM
  obtain ⟨e, heM, heInj⟩ := hBInj
  let Ψ := ZFSet.sep (fun pr => ∃ s t, pr = ZFSet.pair s t ∧ s ∈ finSeqs B ∧ t ∈ finSeqs κ ∧
      dom s = dom t ∧ ∀ i ∈ dom s, ∀ x ∈ B, ZFSet.pair i x ∈ s →
        ∀ y ∈ κ, ZFSet.pair x y ∈ e → ZFSet.pair i y ∈ t)
    (ZFSet.prod (finSeqs B) (finSeqs κ))
  have hΨM : Ψ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s t, ρ 0 = ZFSet.pair s t ∧ s ∈ ρ 1 ∧ t ∈ ρ 2 ∧
          (∀ i ∈ dom s, i ∈ dom t) ∧ (∀ i ∈ dom t, i ∈ dom s) ∧
          ∀ i ∈ dom s, ∀ x ∈ ρ 3, ZFSet.pair i x ∈ s →
            ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 5 → ZFSet.pair i y ∈ t) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball_dom 1 (PureDelta0.mem_dom 0 1)).and
         ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
          (PureDelta0.ball_dom 1 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 3).imp
            (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
              (PureDelta0.pair_mem 2 0 3))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, finSeqs κ, B, κ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun t => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨h1, h2, h3⟩ => ⟨ZFSet.ext fun i => ⟨h1 i, h2 i⟩, h3⟩,
         fun ⟨heq, h3⟩ => ⟨fun _ hi => heq ▸ hi, fun _ hi => heq.symm ▸ hi, h3⟩⟩)
      (TransitiveModel.prod_mem hFB hFκ)
  refine ⟨Ψ, hΨM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩,
    fun s₁ hs₁ s₂ hs₂ t _ h1 h2 => ?_⟩
  · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    let t := compFunc n B κ s e
    have htF : ZFSet.IsFunc n κ t := isFunc_compFunc hsF heInj.1
    have htIn : t ∈ finSeqs κ := mem_finSeqs.mpr ⟨n, hnW, htF⟩
    have hDomS := dom_eq_of_isFunc hsF
    have hDomT := dom_eq_of_isFunc htF
    refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, htIn⟩,
      s, t, rfl, hs, htIn, hDomS.trans hDomT.symm, fun i hi x hx hix y hy hxy =>
        pair_mem_compFunc.mpr ⟨hDomS ▸ hi, hy, x, hx, hix, hxy⟩⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, hp, _, ht'In, hDomEq, hComp⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n', _, ht'F⟩ := mem_finSeqs.mp ht'In
    have hnEq : n' = n := (dom_eq_of_isFunc ht'F).symm.trans (hDomEq.symm.trans hDomS)
    subst hnEq
    ext u; constructor
    · intro hu
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ht'F.1 hu)
      obtain ⟨x, hix, _⟩ := hsF.2 i hi
      have hxB := (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2
      obtain ⟨y', hxy', _⟩ := heInj.1.2 x hxB
      have hy'κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy')).2
      have hiy' := hComp i (hDomS.symm ▸ hi) x hxB hix y' hy'κ hxy'
      rw [(isFunction_of_isFunc ht'F).2 i y y' hu hiy']
      exact pair_mem_compFunc.mpr ⟨hi, hy'κ, x, hxB, hix, hxy'⟩
    · intro hu
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hu)
      obtain ⟨_, _, x, hx, hix, hxy⟩ := pair_mem_compFunc.mp hu
      exact hComp i (hDomS.symm ▸ hi) x hx hix y hy hxy
  · obtain ⟨_, _, _, hp1, _, htIn, hD1, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hD2, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨n1, _, hs1F⟩ := mem_finSeqs.mp hs₁
    obtain ⟨n2, _, hs2F⟩ := mem_finSeqs.mp hs₂
    obtain ⟨nt, _, htF⟩ := mem_finSeqs.mp htIn
    have hn1 : n1 = nt := (dom_eq_of_isFunc hs1F).symm.trans (hD1.trans (dom_eq_of_isFunc htF))
    have hn2 : n2 = nt := (dom_eq_of_isFunc hs2F).symm.trans (hD2.trans (dom_eq_of_isFunc htF))
    subst hn1; subst hn2
    ext u; constructor
    · intro hu
      obtain ⟨i, hi, x₁, hx₁, rfl⟩ := ZFSet.mem_prod.mp (hs1F.1 hu)
      obtain ⟨x₂, hix₂, _⟩ := hs2F.2 i hi
      have hx₂ := (ZFSet.pair_mem_prod.mp (hs2F.1 hix₂)).2
      obtain ⟨y₁, hxy₁, _⟩ := heInj.1.2 x₁ hx₁
      have hy₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₁)).2
      obtain ⟨y₂, hxy₂, _⟩ := heInj.1.2 x₂ hx₂
      have hy₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₂)).2
      have hyeq := (isFunction_of_isFunc htF).2 i y₁ y₂
        (hC1 i ((dom_eq_of_isFunc hs1F).symm ▸ hi) x₁ hx₁ hu y₁ hy₁ hxy₁)
        (hC2 i ((dom_eq_of_isFunc hs2F).symm ▸ hi) x₂ hx₂ hix₂ y₂ hy₂ hxy₂)
      have hxeq := heInj.2 x₁ hx₁ x₂ hx₂ y₂ hy₂ (hyeq ▸ hxy₁) hxy₂
      exact hxeq ▸ hix₂
    · intro hu
      obtain ⟨i, hi, x₂, hx₂, rfl⟩ := ZFSet.mem_prod.mp (hs2F.1 hu)
      obtain ⟨x₁, hix₁, _⟩ := hs1F.2 i hi
      have hx₁ := (ZFSet.pair_mem_prod.mp (hs1F.1 hix₁)).2
      obtain ⟨y₁, hxy₁, _⟩ := heInj.1.2 x₁ hx₁
      have hy₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₁)).2
      obtain ⟨y₂, hxy₂, _⟩ := heInj.1.2 x₂ hx₂
      have hy₂ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy₂)).2
      have hyeq := (isFunction_of_isFunc htF).2 i y₁ y₂
        (hC1 i ((dom_eq_of_isFunc hs1F).symm ▸ hi) x₁ hx₁ hix₁ y₁ hy₁ hxy₁)
        (hC2 i ((dom_eq_of_isFunc hs2F).symm ▸ hi) x₂ hx₂ hu y₂ hy₂ hxy₂)
      have hxeq := heInj.2 x₁ hx₁ x₂ hx₂ y₂ hy₂ (hyeq ▸ hxy₁) hxy₂
      exact hxeq ▸ hix₁

/-- The set of finite sequences of natural numbers is countable in the model. -/
theorem isCountableIn_finSeqs_omega : IsCountableIn M (finSeqs ZFSet.omega) :=
  hasInjectionIn_finSeqs_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h) (finSeqs_mem_of_mem TransitiveModel.omega_mem)

end TopologyByExample.Forcing
