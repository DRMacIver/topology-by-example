/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Constructible.GCH

/-!
# Countable intersections of clubs

In a transitive model the intersection of countably many clubs in `ω₁` is a club, and so is the set
of countable ordinals closed under a function from `ω₁ × ω` to `ω₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The ordinal successor of any element of `ω₁^M` stays in `ω₁^M`. -/
theorem succ_mem_aleph1 {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    insert α₀ α₀ ∈ aleph1In M := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hα₀Lt : α₀.rank < (aleph1In M).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω1Ord.mem hα₀).toZFSet_rank_eq,
      hω1Ord.toZFSet_rank_eq]; exact hα₀
  have hLim : Order.IsSuccLimit (aleph1In M).rank :=
    isSuccLimit_rank_of_isCardinalIn hω1M (isCardinalIn_alephNatIn 1)
      (omega_subset_alephNatIn 1)
  rw [← hω1Ord.toZFSet_rank_eq, ← (hω1Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
  exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hα₀Lt)

/-- Unboundedness part of `isClubIn_iInter_omega`. -/
private theorem isClubIn_iInter_omega_unbounded {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F)
    (hClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M), α₀ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hApplyIff : ∀ n ∈ ZFSet.omega.{u}, ∀ D, ZFSet.pair n D ∈ F ↔ D = apply F n := fun n hn D =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hFFunc)
       ((dom_eq_of_isFunc hFFunc).symm ▸ hn)⟩
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  let β₀ := insert α₀ α₀
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hα₀M hα₀M
  have hβ₀ω1 : β₀ ∈ aleph1In M := succ_mem_aleph1 hα₀
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 3) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ β ∈ ran (ρ 2), ZFSet.pair m β ∈ ρ 2 ∧
        ∃ k ∈ ρ 4, ∃ D ∈ ran (ρ 5), ZFSet.pair k D ∈ ρ 5 ∧
        ∃ γ ∈ D, β ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') ∧ (ρ 0 = γ ∨ ρ 0 ∈ γ))) :=
    ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 3)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.bex 6 (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 1 0 9).and
            (PureDelta0.bex 0 ((PureDelta0.mem 3 0).and
              ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 4 0).not)).and
                ((PureDelta0.eq 5 0).or (PureDelta0.mem 5 0))))))))))))
  let l := [β₀, ZFSet.omega.{u}, F]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hω1M l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun z => (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ n, n = insert m m ∧ ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧
        ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ ran F, ZFSet.pair k D ∈ F ∧
        ∃ γ ∈ D, β ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') ∧ (z = γ ∨ z ∈ γ))) (aleph1In M)
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, hm, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccIff : ∀ j : ℕ, ∀ z, z ∈ wfRec G (zfNat.{u} (j + 1)) ↔
      z ∈ aleph1In M ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ γ ∈ apply F k,
        wfRec G (zfNat.{u} j) ∈ γ ∧ (∀ γ' ∈ γ, γ' ∈ apply F k → wfRec G (zfNat.{u} j) ∉ γ') ∧
        (z = γ ∨ z ∈ γ) := by
    intro j z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, ⟨h0, _⟩ | ⟨m, hm, hmeq, β, _, hmb, k, hkW, D, _, hkD, γ, hγD, hβγ, hMin, hzγ⟩⟩
      · exact (ZFSet.notMem_empty (zfNat j) (h0 ▸ ZFSet.mem_insert (zfNat j) (zfNat j))).elim
      · obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (j + 1)))
        have hj' : j' = j := Nat.succ.inj (zfNat_injective hmeq.symm); subst hj'
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [(hApplyIff k hkW D).mp hkD] at hγD hMin
        exact ⟨hz, k, hkW, γ, hγD, hβγ, hMin, hzγ⟩
    · rintro ⟨hz, k, hkW, γ, hγF, hβγ, hMin, hzγ⟩
      exact ⟨hz, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat j),
        mem_ran.mpr ⟨zfNat j, mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩, k, hkW, apply F k,
        mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩, (hApplyIff k hkW _).mpr rfl,
        γ, hγF, hβγ, hMin, hzγ⟩⟩
  have hStage : ∀ j : ℕ, wfRec G (zfNat.{u} j) ∈ aleph1In M := by
    intro j; induction j with
    | zero => rw [hβ0Eq]; exact hβ₀ω1
    | succ j ih =>
      let β := wfRec G (zfNat.{u} j)
      have hβM : β ∈ M := TransitiveModel.trans hω1M ih
      let f := ZFSet.sep (fun p => ∃ k γ, p = ZFSet.pair k γ ∧ k ∈ ZFSet.omega.{u} ∧
          ∃ D ∈ ran F, ZFSet.pair k D ∈ F ∧ γ ∈ D ∧ β ∈ γ ∧
          ∀ γ' ∈ γ, γ' ∈ D → β ∉ γ') (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ k γ, ρ 0 = ZFSet.pair k γ ∧ k ∈ ρ 1 ∧
              ∃ D ∈ ran (ρ 2), ZFSet.pair k D ∈ ρ 2 ∧ γ ∈ D ∧ ρ 3 ∈ γ ∧
              ∀ γ' ∈ γ, γ' ∈ D → ρ 3 ∉ γ') :=
          PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
              ((PureDelta0.mem 1 0).and ((PureDelta0.mem 6 1).and
                (PureDelta0.ball 1 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 7 0).not)))))))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, F, β] (fun x hx => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
          rcases hx with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hω1M)
      have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran f) f := by
        refine ⟨fun p hp => ?_, fun k hkW => ?_⟩
        · obtain ⟨k, hkW, γ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
          exact ZFSet.pair_mem_prod.mpr ⟨hkW, mem_ran.mpr ⟨k, hp⟩⟩
        · obtain ⟨γ₀, hγ₀F, hβγ₀⟩ := (hClub k hkW).2.1 β ih
          have hne : { γ | γ ∈ apply F k ∧ β ∈ γ }.Nonempty := ⟨γ₀, hγ₀F, hβγ₀⟩
          let γ := ZFSet.mem_wf.min _ hne
          obtain ⟨hγF, hβγ⟩ := ZFSet.mem_wf.min_mem _ hne
          have hMin : ∀ γ' ∈ γ, γ' ∈ apply F k → β ∉ γ' := fun γ' hγ' hγ'F hβγ' =>
            ZFSet.mem_wf.not_lt_min { γ | γ ∈ apply F k ∧ β ∈ γ } ⟨hγ'F, hβγ'⟩ hγ'
          have hMem : ZFSet.pair k γ ∈ f := ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, (hClub k hkW).1 hγF⟩, k, γ, rfl, hkW,
              apply F k, mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩,
              (hApplyIff k hkW _).mpr rfl, hγF, hβγ, hMin⟩
          refine ⟨γ, hMem, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, hp, _, D, _, hkD, hγ'D, hβγ', hMin'⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [(hApplyIff k hkW D).mp hkD] at hγ'D hMin'
          rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem ((hClub k hkW).1 hγ'D))
              (hω1Ord.mem ((hClub k hkW).1 hγF)) with hlt | heq | hgt
          · exact (hMin γ' hlt hγ'D hβγ').elim
          · exact heq
          · exact (hMin' γ hgt hγF hβγ).elim
      have hRanSub : ran f ⊆ aleph1In M := fun γ hγ => by
        obtain ⟨k, hkγ⟩ := mem_ran.mp hγ
        exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hkγ).1).2
      have hRanCnt : IsCountableIn M (ran f) :=
        hasInjectionIn_of_surjection_in_M (ran_mem hfM) hW hfM hfFunc (fun γ hγ =>
          let ⟨k, hkγ⟩ := mem_ran.mp hγ
          ⟨k, (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hkγ).1).1, hkγ⟩)
      obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM) hRanSub hRanCnt
      have hNextSub : wfRec G (zfNat.{u} (j + 1)) ⊆ δ := fun z hz => by
        obtain ⟨_, k, hkW, γ, hγF, hβγ, hMin, hzOr⟩ := (hSuccIff j z).mp hz
        have hγRan : γ ∈ ran f := mem_ran.mpr ⟨k, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, (hClub k hkW).1 hγF⟩, k, γ, rfl, hkW, apply F k,
            mem_ran.mpr ⟨k, (hApplyIff k hkW _).mpr rfl⟩, (hApplyIff k hkW _).mpr rfl,
            hγF, hβγ, hMin⟩⟩
        rcases hzOr with hzEq | hzγ
        · rw [hzEq]; exact hδBd γ hγRan
        · exact (hω1Ord.mem hδω1).isTransitive _ (hδBd γ hγRan) hzγ
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (j + 1))) :=
        ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
          obtain ⟨hzω1, k, hkW, γ, hγF, hβγ, hMin, hzEq | hzγ⟩ := (hSuccIff j z).mp hz
          · rw [hzEq] at hwz
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ ((hClub k hkW).1 hγF) hwz,
              k, hkW, γ, hγF, hβγ, hMin, Or.inr hwz⟩
          · exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz, k, hkW, γ, hγF, hβγ, hMin,
              Or.inr ((hω1Ord.mem ((hClub k hkW).1 hγF)).isTransitive _ hzγ hwz)⟩,
          fun z hz => hω1Ord.mem ((hSuccIff j z).mp hz).1⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
      · exact hω1Ord.isTransitive _ hδω1 hlt
      · exact heq ▸ hδω1
      · exact (ZFSet.mem_irrefl δ (hNextSub hgt)).elim
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := fun b hb => by
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W; exact hStage k
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq :=
    ⟨fun p hp => let ⟨n, hnW, hp'⟩ := mem_wfRecGraph.mp hp;
      hp' ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hp' ▸ hp⟩⟩,
     fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => let ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz; (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (by
        obtain ⟨b, hb, hdb⟩ := ZFSet.mem_sUnion.mp hgt
        exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hdb)).elim
  have hβkSub : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  have hα₀α : α₀ ∈ α := hβkSub 0 (hβ0Eq ▸ ZFSet.mem_insert _ _)
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, fun k hkW => ?_⟩, hα₀α⟩
  refine (hClub k hkW).2.2 α hαω1 (fun h => ZFSet.notMem_empty _ (h ▸ hα₀α)) fun ξ hξα => ?_
  obtain ⟨b, hb, hξb⟩ := ZFSet.mem_sUnion.mp hξα
  obtain ⟨n, hnb⟩ := mem_ran.mp hb
  obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn'W
  obtain ⟨γ₀, hγ₀F, hβγ₀⟩ := (hClub k hkW).2.1 (wfRec G (zfNat j)) (hStage j)
  have hne : { γ | γ ∈ apply F k ∧ wfRec G (zfNat j) ∈ γ }.Nonempty := ⟨γ₀, hγ₀F, hβγ₀⟩
  let γ := ZFSet.mem_wf.min _ hne
  obtain ⟨hγF, hβγ⟩ := ZFSet.mem_wf.min_mem _ hne
  have hMin : ∀ γ' ∈ γ, γ' ∈ apply F k → wfRec G (zfNat j) ∉ γ' := fun γ' hγ' hγ'F hβγ' =>
    ZFSet.mem_wf.not_lt_min { γ | γ ∈ apply F k ∧ wfRec G (zfNat j) ∈ γ } ⟨hγ'F, hβγ'⟩ hγ'
  have hγα : γ ∈ α := hβkSub (j + 1)
    ((hSuccIff j γ).mpr ⟨(hClub k hkW).1 hγF, k, hkW, γ, hγF, hβγ, hMin, Or.inl rfl⟩)
  exact ⟨γ, hγF, (hω1Ord.mem ((hClub k hkW).1 hγF)).isTransitive _ hβγ hξb, hγα⟩

/-- A countable intersection of clubs in `ω₁^M` (indexed by `F : ω → 𝒫^M(ω₁^M)` in `M`) is a club
in `ω₁^M`. -/
theorem isClubIn_iInter_omega {F : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F)
    (hClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n)) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, α ∈ apply F n) (aleph1In M)
  have hApplyIff : ∀ n ∈ ZFSet.omega.{u}, ∀ D, ZFSet.pair n D ∈ F ↔ D = apply F n := fun n hn D =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hFFunc)
       ((dom_eq_of_isFunc hFFunc).symm ▸ hn)⟩
  have hCM : C ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ D ∈ ran (ρ 2), ZFSet.pair n D ∈ ρ 2 → ρ 0 ∈ D) :=
      PureDelta0.ball 1
        (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, F] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · intro h n hn
        exact h n hn (apply F n) (mem_ran.mpr ⟨n, (hApplyIff n hn _).mpr rfl⟩)
          ((hApplyIff n hn _).mpr rfl)
      · intro h n hn D _ hnD
        rw [(hApplyIff n hn D).mp hnD]; exact h n hn) hω1M
  refine ⟨hCM, fun α hα => (ZFSet.mem_sep.mp hα).1,
    fun α₀ hα₀ => isClubIn_iInter_omega_unbounded hFM hFFunc hClub hα₀,
    fun α hα hαne hUnb => ?_⟩
  refine ZFSet.mem_sep.mpr ⟨hα, fun n hnW => (hClub n hnW).2.2 α hα hαne fun β hβα => ?_⟩
  obtain ⟨γ, hγC, hβγ, hγα⟩ := hUnb β hβα
  exact ⟨γ, (ZFSet.mem_sep.mp hγC).2 n hnW, hβγ, hγα⟩

/-- Unboundedness part of `isClubIn_closedUnder_omega_prod`. -/
private theorem isClubIn_closedUnder_omega_prod_unbounded {φ : ZFSet.{u}} (hφM : φ ∈ M)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
      apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M), α₀ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPairφIff : ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ aleph1In M, ∀ v ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair n ξ) v ∈ φ ↔ v = apply φ (ZFSet.pair n ξ) := fun n hn ξ hξ _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφFunc)
       ((dom_eq_of_isFunc hφFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩)⟩
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  let β₀ := insert α₀ α₀
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hα₀M hα₀M
  have hβ₀ω1 : β₀ ∈ aleph1In M := succ_mem_aleph1 hα₀
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 = ∅ ∧ ρ 0 ∈ ρ 3) ∨
      (∃ m ∈ ρ 1, ρ 1 = insert m m ∧ ∃ β ∈ ran (ρ 2), ZFSet.pair m β ∈ ρ 2 ∧
        (ρ 0 ∈ β ∨ ∃ k ∈ ρ 4, ∃ ξ ∈ β, ∃ v ∈ ρ 5,
          ZFSet.pair (ZFSet.pair k ξ) v ∈ ρ 6 ∧ (ρ 0 = v ∨ ρ 0 ∈ v)))) :=
    ((PureDelta0.isEmpty 1).and (PureDelta0.mem 0 3)).or
      (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
        (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
          ((PureDelta0.mem 2 0).or (PureDelta0.bex 6 (PureDelta0.bex 1 (PureDelta0.bex 9
            ((hPairMem 2 1 0 11).and ((PureDelta0.eq 5 0).or (PureDelta0.mem 5 0)))))))))))
  let l := [β₀, ZFSet.omega.{u}, aleph1In M, φ]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hω1M l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
    ZFSet.sep (fun z => (n = ∅ ∧ z ∈ β₀) ∨
      (∃ m ∈ n, n = insert m m ∧ ∃ β ∈ ran r, ZFSet.pair m β ∈ r ∧
        (z ∈ β ∨ ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ β, ∃ v ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair k ξ) v ∈ φ ∧ (z = v ∨ z ∈ v)))) (aleph1In M)
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, hm, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccIff : ∀ j : ℕ, ∀ z, z ∈ wfRec G (zfNat.{u} (j + 1)) ↔
      z ∈ aleph1In M ∧ (z ∈ wfRec G (zfNat.{u} j) ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ ξ ∈ wfRec G (zfNat.{u} j),
          z = apply φ (ZFSet.pair k ξ) ∨ z ∈ apply φ (ZFSet.pair k ξ)) := by
    intro j z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, ⟨h0, _⟩ | ⟨m, hm, hmeq, β, _, hmb, hOr⟩⟩
      · exact (ZFSet.notMem_empty (zfNat j) (h0 ▸ ZFSet.mem_insert (zfNat j) (zfNat j))).elim
      · obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (j + 1)))
        have hj' : j' = j := Nat.succ.inj (zfNat_injective hmeq.symm); subst hj'
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        refine ⟨hz, hOr.imp id fun ⟨k, hkW, ξ, hξβ, v, hv, hφv, hzv⟩ => ?_⟩
        have hvEq : v = apply φ (ZFSet.pair k ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ⟨k, hkW, ξ, hξβ, hvEq ▸ hzv⟩
    · rintro ⟨hz, hOr⟩
      refine ⟨hz, Or.inr ⟨zfNat j, ZFSet.mem_insert _ _, rfl, wfRec G (zfNat j),
        mem_ran.mpr ⟨zfNat j, mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩⟩,
        mem_wfRecGraph.mpr ⟨zfNat j, ZFSet.mem_insert _ _, rfl⟩, hOr.imp id ?_⟩⟩
      rintro ⟨k, hkW, ξ, hξβ, hzv⟩
      have hξ1 : ξ ∈ aleph1In M := by
        rw [wfRec_eq] at hξβ; exact (ZFSet.mem_sep.mp hξβ).1
      have hv := apply_mem_codomain hφFunc (ZFSet.pair_mem_prod.mpr ⟨hkW, hξ1⟩)
      exact ⟨k, hkW, ξ, hξβ, _, hv, (hPairφIff k hkW ξ hξ1 _ hv).mpr rfl, hzv⟩
  have hStage : ∀ j : ℕ, wfRec G (zfNat.{u} j) ∈ aleph1In M := by
    intro j; induction j with
    | zero => rw [hβ0Eq]; exact hβ₀ω1
    | succ j ih =>
      let β := wfRec G (zfNat.{u} j)
      have hβM : β ∈ M := TransitiveModel.trans hω1M ih
      let img := ran (restrict φ (ZFSet.prod ZFSet.omega.{u} β))
      have hImgM : img ∈ M := ran_mem (restrict_mem hφM (TransitiveModel.prod_mem hW hβM))
      have hImgSub : img ⊆ aleph1In M := fun v hv => by
        obtain ⟨p, hp⟩ := mem_ran.mp hv
        exact (ZFSet.pair_mem_prod.mp (hφFunc.1 (mem_restrict.mp hp).1)).2
      have hResFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} β) img
          (restrict φ (ZFSet.prod ZFSet.omega.{u} β)) := by
        refine ⟨fun q hq => ?_, fun p hp => ?_⟩
        · obtain ⟨hqφ, p, hpDom, v, rfl⟩ := mem_restrict.mp hq
          exact ZFSet.pair_mem_prod.mpr ⟨hpDom, mem_ran.mpr ⟨p, hq⟩⟩
        · obtain ⟨k, hkW, ξ, hξβ, rfl⟩ := ZFSet.mem_prod.mp hp
          obtain ⟨v, hpv, hvU⟩ := hφFunc.2 (ZFSet.pair k ξ)
            (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩)
          exact ⟨v, mem_restrict.mpr ⟨hpv, _, hp, v, rfl⟩,
            fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
      have hDomCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} β) :=
        hasInjectionIn_trans (TransitiveModel.prod_mem hW hβM)
          (TransitiveModel.prod_mem hW hW) hW
          (hasInjectionIn_prod_map hW hβM hW hW (hasInjectionIn_refl hW)
            (hasInjectionIn_of_mem_cardSuccIn hW ih))
          (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
      have hImgCnt : IsCountableIn M img :=
        hasInjectionIn_trans hImgM (TransitiveModel.prod_mem hW hβM) hW
          (hasInjectionIn_of_surjection_in_M hImgM (TransitiveModel.prod_mem hW hβM)
            (restrict_mem hφM (TransitiveModel.prod_mem hW hβM)) hResFunc (fun v hv =>
              let ⟨p, hpv⟩ := mem_ran.mp hv
              ⟨p, (ZFSet.pair_mem_prod.mp (hResFunc.1 hpv)).1, hpv⟩)) hDomCnt
      obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 hImgM hImgSub hImgCnt
      let bound := β ∪ δ
      have hBoundω1 : bound ∈ aleph1In M := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem ih) (hω1Ord.mem hδω1) with
          hlt | heq | hgt
        · have : bound = δ := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim (fun hz => (hω1Ord.mem hδω1).isTransitive _ hlt hz) id, Or.inr⟩
          rw [this]; exact hδω1
        · have : bound = δ := by ext z; simp only [heq, ZFSet.mem_union, or_self, bound, β]
          rw [this]; exact hδω1
        · have : bound = β := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim id (fun hz => (hω1Ord.mem ih).isTransitive _ hgt hz), Or.inl⟩
          rw [this]; exact ih
      have hNextSub : wfRec G (zfNat.{u} (j + 1)) ⊆ bound := fun z hz => by
        obtain ⟨_, hzβ | ⟨k, hkW, ξ, hξβ, hzEq | hzv⟩⟩ := (hSuccIff j z).mp hz
        · exact ZFSet.mem_union.mpr (Or.inl hzβ)
        · have hvImg : apply φ (ZFSet.pair k ξ) ∈ img := mem_ran.mpr ⟨ZFSet.pair k ξ,
            mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hφFunc)
              ((dom_eq_of_isFunc hφFunc).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩),
              _, ZFSet.pair_mem_prod.mpr ⟨hkW, hξβ⟩, _, rfl⟩⟩
          exact ZFSet.mem_union.mpr (Or.inr (hzEq ▸ hδBd _ hvImg))
        · have hvImg : apply φ (ZFSet.pair k ξ) ∈ img := mem_ran.mpr ⟨ZFSet.pair k ξ,
            mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hφFunc)
              ((dom_eq_of_isFunc hφFunc).symm ▸
                ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩),
              _, ZFSet.pair_mem_prod.mpr ⟨hkW, hξβ⟩, _, rfl⟩⟩
          exact ZFSet.mem_union.mpr (Or.inr ((hω1Ord.mem hδω1).isTransitive _ (hδBd _ hvImg) hzv))
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (j + 1))) :=
        ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
          obtain ⟨hzω1, hzβ | ⟨k, hkW, ξ, hξβ, hzEq | hzv⟩⟩ := (hSuccIff j z).mp hz
          · exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inl ((hω1Ord.mem ih).isTransitive _ hzβ hwz)⟩
          · rw [hzEq] at hwz hzω1
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inr ⟨k, hkW, ξ, hξβ, Or.inr hwz⟩⟩
          · have hvω1 := apply_mem_codomain hφFunc
              (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ ih hξβ⟩)
            exact (hSuccIff j w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz,
              Or.inr ⟨k, hkW, ξ, hξβ, Or.inr ((hω1Ord.mem hvω1).isTransitive _ hzv hwz)⟩⟩,
          fun z hz => hω1Ord.mem ((hSuccIff j z).mp hz).1⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hBoundω1) with hlt | heq | hgt
      · exact hω1Ord.isTransitive _ hBoundω1 hlt
      · exact heq ▸ hBoundω1
      · exact (ZFSet.mem_irrefl bound (hNextSub hgt)).elim
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := fun b hb => by
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W; exact hStage k
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq :=
    ⟨fun p hp => let ⟨n, hnW, hp'⟩ := mem_wfRecGraph.mp hp;
      hp' ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, hp' ▸ hp⟩⟩,
     fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => let ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz; (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (by
        obtain ⟨b, hb, hdb⟩ := ZFSet.mem_sUnion.mp hgt
        exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hdb)).elim
  have hβkSub : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  refine ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, fun k hkW ξ hξα => ?_⟩,
    hβkSub 0 (hβ0Eq ▸ ZFSet.mem_insert _ _)⟩
  obtain ⟨b, hb, hξb⟩ := ZFSet.mem_sUnion.mp hξα
  obtain ⟨n, hnb⟩ := mem_ran.mp hb
  obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn'W
  have hvω1 := apply_mem_codomain hφFunc
    (ZFSet.pair_mem_prod.mpr ⟨hkW, hω1Ord.isTransitive _ (hStage j) hξb⟩)
  exact hβkSub (j + 1) ((hSuccIff j _).mpr ⟨hvω1, Or.inr ⟨k, hkW, ξ, hξb, Or.inl rfl⟩⟩)

/-- For any function `φ : ω × ω₁^M → ω₁^M` in `M`, the closure set
`{ α ∈ ω₁^M | ∀ n ∈ ω, ∀ ξ ∈ α, φ(n, ξ) ∈ α }` is a club in `ω₁^M`. -/
theorem isClubIn_closedUnder_omega_prod {φ : ZFSet.{u}} (hφM : φ ∈ M)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ) :
    let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
        apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPairφIff : ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ aleph1In M, ∀ v ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair n ξ) v ∈ φ ↔ v = apply φ (ZFSet.pair n ξ) := fun n hn ξ hξ _ _ =>
    ⟨fun h => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) h).symm,
     fun h => h ▸ pair_apply_mem (isFunction_of_isFunc hφFunc)
       ((dom_eq_of_isFunc hφFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩)⟩
  let C := ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
      apply φ (ZFSet.pair n ξ) ∈ α) (aleph1In M)
  have hCM : C ∈ M := by
    have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ ξ ∈ ρ 0, ∀ v ∈ ρ 2, ZFSet.pair (ZFSet.pair n ξ) v ∈ ρ 3 → v ∈ ρ 0) :=
      PureDelta0.ball 1 (PureDelta0.ball 1 (PureDelta0.ball 4
        ((hPairMem 2 1 0 6).imp (PureDelta0.mem 0 3))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, aleph1In M, φ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEq : C = ZFSet.sep (fun α => ∀ n ∈ ZFSet.omega.{u}, ∀ ξ ∈ α,
        ∀ v ∈ aleph1In M, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ → v ∈ α) (aleph1In M) := by
      ext α; simp only [C, ZFSet.mem_sep]
      refine and_congr_right fun hα => ⟨fun h n hn ξ hξ v hv hφv => ?_, fun h n hn ξ hξ => ?_⟩
      · rw [(hPairφIff n hn ξ (hω1Ord.isTransitive _ hα hξ) v hv).mp hφv]; exact h n hn ξ hξ
      · have hξ1 := hω1Ord.isTransitive _ hα hξ
        have hv := apply_mem_codomain hφFunc (ZFSet.pair_mem_prod.mpr ⟨hn, hξ1⟩)
        exact h n hn ξ hξ _ hv ((hPairφIff n hn ξ hξ1 _ hv).mpr rfl)
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  refine ⟨hCM, fun α hα => (ZFSet.mem_sep.mp hα).1,
    fun α₀ hα₀ => isClubIn_closedUnder_omega_prod_unbounded hφM hφFunc hα₀,
    fun α hα _ hUnb => ?_⟩
  refine ZFSet.mem_sep.mpr ⟨hα, fun n hnW ξ hξα => ?_⟩
  obtain ⟨γ, hγC, hξγ, hγα⟩ := hUnb ξ hξα
  exact (hω1Ord.mem hα).isTransitive _ hγα ((ZFSet.mem_sep.mp hγC).2 n hnW ξ hξγ)

end TopologyByExample.Forcing
