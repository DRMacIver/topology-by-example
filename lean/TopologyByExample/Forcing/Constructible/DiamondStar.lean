/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Constructible.StageInjections

/-!
# `♢*` in `L`

Jensen's theorem that `♢*` holds in every transitive model of the axiom of constructibility. For a
subset of `ω₁` the closure points of countable Skolem hulls form a club on which the set is guessed,
by condensation.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: for `α₀ ∈ ω₁^M`, `(α₀ ∪ ω) + 1 ∈ ω₁^M` and contains both `α₀` and `ω`. -/
private theorem union_omega_succ_mem_aleph1 {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
    β₀ ∈ M ∧ β₀ ∈ aleph1In M ∧ α₀ ∈ β₀ ∧ ZFSet.omega.{u} ∈ β₀ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  have hα₀M : α₀ ∈ M := TransitiveModel.trans hω1M hα₀
  have hUωM : α₀ ∪ ZFSet.omega.{u} ∈ M := TransitiveModel.union_mem hα₀M hW
  have hβ₀M : β₀ ∈ M := TransitiveModel.insert_mem hUωM hUωM
  have hUωMem : α₀ ∪ ZFSet.omega.{u} ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hα₀) isOrdinal_omega with hlt | heq | hgt
    · have heq' : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => isOrdinal_omega.isTransitive _ hlt hz) id, Or.inr⟩
      rw [heq']; exact alephNatIn_mem_succ 0
    · have heq' : α₀ ∪ ZFSet.omega.{u} = ZFSet.omega.{u} := by ext z; simp only [heq,
        ZFSet.mem_union, or_self]
      rw [heq']; exact alephNatIn_mem_succ 0
    · have heq' : α₀ ∪ ZFSet.omega.{u} = α₀ := by
        ext z; rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (hω1Ord.mem hα₀).isTransitive _ hgt hz), Or.inl⟩
      rw [heq']; exact hα₀
  have hβ₀ω1 : β₀ ∈ aleph1In M := by
    have hOrdU : ZFSet.IsOrdinal (α₀ ∪ ZFSet.omega.{u}) := hω1Ord.mem hUωMem
    have hOrdB : ZFSet.IsOrdinal β₀ := by
      dsimp only [β₀]; rw [← hOrdU.toZFSet_rank_eq, ← toZFSet_succ]
      exact ZFSet.isOrdinal_toZFSet _
    have hInj : HasInjectionIn M β₀ ZFSet.omega.{u} :=
      hasInjectionIn_trans hβ₀M hUωM hW
        (hasInjectionIn_insert_card hUωM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz)) hUωM)
        (hasInjectionIn_of_mem_cardSuccIn hW hUωMem)
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrdB hω1Ord with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hW
        (show HasInjectionIn M (aleph1In M) ZFSet.omega.{u} from heq ▸ hInj)).elim
    · exact (not_hasInjectionIn_cardSuccIn hW (hasInjectionIn_trans hω1M hβ₀M hW
        (hasInjectionIn_of_subset hω1M (hOrdB.isTransitive _ hgt)) hInj)).elim
  have hα₀Mem : α₀ ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hα₀) (hω1Ord.mem hUωMem) with
      hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl heq)
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl hgt))).elim
  have hWMem : ZFSet.omega.{u} ∈ β₀ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega (hω1Ord.mem hUωMem) with
      hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hgt))).elim
  exact ⟨hβ₀M, hβ₀ω1, hα₀Mem, hWMem⟩

/-- Unboundedness of the `♢*` Skolem-hull club in `ω₁^M`. -/
private theorem diamondStar_club_unbounded (hProp : SatisfiesAxLProp M)
    {X : ZFSet.{u}} (hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M))
    (hBaseSub : ∀ α ∈ aleph1In M,
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank)
    (hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank ∧
      H = skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α))))
    {α₀ : ZFSet.{u}} (hα₀ : α₀ ∈ aleph1In M) :
    ∃ α ∈ aleph1In M, α₀ ∈ α ∧ α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M,
        ξ ∈ skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
          (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Card : IsCardinalIn M (aleph2In M) := isCardinalIn_alephNatIn 2
  have hLamM : (aleph2In M).rank.toZFSet ∈ M := hω2Card.1.toZFSet_rank_eq.symm ▸ hω2M
  have hStageM : lStage (aleph2In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph2In M).rank hLamM).2.1
  have hOrdM : lOrder (aleph2In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph2In M).rank hLamM).2.2
  have hXM : X ∈ M := TransitiveModel.trans (TransitiveModel.powersetIn_mem hω1M) hXP
  let lam := (aleph2In M).rank
  let hull (α : ZFSet.{u}) : ZFSet.{u} :=
    skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
  let β₀ := insert (α₀ ∪ ZFSet.omega.{u}) (α₀ ∪ ZFSet.omega.{u})
  obtain ⟨hβ₀M, hβ₀ω1, hα₀β₀, hWβ₀⟩ := union_omega_succ_mem_aleph1 hα₀
  let P (n r z : ZFSet.{u}) : Prop :=
    (n = ∅ ∧ z ∈ β₀) ∨
    (∃ m ∈ M, ∃ β ∈ M, ∃ H ∈ M,
      (m ∈ n ∧ n = insert m m ∧ ZFSet.pair m β ∈ r ∧ β ∈ aleph1In M) ∧
      (insert X (insert (aleph1In M) β) ⊆ lStage lam ∧ H = hull β) ∧
      ∃ ξ ∈ H, ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ))
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sep (P n r) (aleph1In M)
  obtain ⟨hGM, hGDef⟩ := diamondStar_unbounded_step_mem_def hβ₀M hHullDef
  let seq := wfRecGraph G ZFSet.omega.{u}
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  have hβ0Eq : wfRec G (zfNat.{u} 0) = β₀ := by
    rw [wfRec_eq]; ext z; simp only [G, P, ZFSet.mem_sep, zfNat]
    constructor
    · rintro ⟨_, ⟨_, hz⟩ | ⟨m, _, _, _, _, _, ⟨hm, _⟩, _⟩⟩
      · exact hz
      · exact (ZFSet.notMem_empty _ hm).elim
    · intro hz; exact ⟨hω1Ord.isTransitive _ hβ₀ω1 hz, Or.inl ⟨trivial, hz⟩⟩
  have hSuccEq : ∀ k : ℕ, wfRec G (zfNat.{u} k) ∈ aleph1In M →
      ∀ z, z ∈ wfRec G (zfNat.{u} (k + 1)) ↔
        z ∈ aleph1In M ∧ ∃ ξ ∈ hull (wfRec G (zfNat.{u} k)), ξ ∈ aleph1In M ∧ (z = ξ ∨ z ∈ ξ) := by
    intro k hkω1 z; rw [wfRec_eq]; simp only [G, P, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzω1, ⟨h0, _⟩ | ⟨m, _, β, _, H, _, ⟨hm, hmeq, hmb, _⟩, ⟨_, rfl⟩, hEx⟩⟩
      · exact (ZFSet.notMem_empty (zfNat k) (h0 ▸ ZFSet.mem_insert (zfNat k) (zfNat k))).elim
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hm (zfNat_mem_omega (k + 1)))
        have hjk : j = k := Nat.succ.inj (zfNat_injective hmeq.symm); subst hjk
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hmb; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨hzω1, hEx⟩
    · rintro ⟨hzω1, hEx⟩
      have hβM : wfRec G (zfNat.{u} k) ∈ M := TransitiveModel.trans hω1M hkω1
      have hYM : insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))) ∈ M :=
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hβM)
      exact ⟨hzω1, Or.inr ⟨zfNat k, TransitiveModel.trans hW (zfNat_mem_omega k),
        wfRec G (zfNat k), hβM, hull (wfRec G (zfNat k)),
        skolemHull_mem hStageM hOrdM hYM,
        ⟨ZFSet.mem_insert _ _, rfl, mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩, hkω1⟩,
        ⟨hBaseSub _ hkω1, rfl⟩, hEx⟩⟩
  have hStage : ∀ k : ℕ,
      wfRec G (zfNat.{u} k) ∈ aleph1In M ∧ ZFSet.omega.{u} ∈ wfRec G (zfNat.{u} k) := by
    intro k; induction k with
    | zero => rw [hβ0Eq]; exact ⟨hβ₀ω1, hWβ₀⟩
    | succ k ih =>
      obtain ⟨hkω1, hWk⟩ := ih
      have hkM : wfRec G (zfNat.{u} k) ∈ M := TransitiveModel.trans hω1M hkω1
      have hkOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} k)) := hω1Ord.mem hkω1
      have hYM : insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))) ∈ M :=
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hkM)
      have hYW : HasInjectionIn M (insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k))))
          ZFSet.omega.{u} := by
        have hWSub : ZFSet.omega.{u} ⊆ wfRec G (zfNat.{u} k) := hkOrd.isTransitive _ hWk
        have h1 := hasInjectionIn_insert_card hkM hWSub hω1M
        have h2 := hasInjectionIn_insert_card (TransitiveModel.insert_mem hω1M hkM)
          (fun z hz => ZFSet.mem_insert_of_mem _ (hWSub hz)) hXM
        exact hasInjectionIn_trans hYM hkM hW
          (hasInjectionIn_trans hYM (TransitiveModel.insert_mem hω1M hkM) hkM h2 h1)
          (hasInjectionIn_of_mem_cardSuccIn hW hkω1)
      have hHullCnt : IsCountableIn M (hull (wfRec G (zfNat.{u} k))) :=
        hasInjectionIn_skolemHull hStageM hOrdM hYM (hBaseSub _ hkω1) (lOrder_props lam).1
          hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hYW
      have hIntM : hull (wfRec G (zfNat.{u} k)) ∩ aleph1In M ∈ M :=
        TransitiveModel.inter_mem (skolemHull_mem hStageM hOrdM hYM) hω1M
      have hIntCnt : IsCountableIn M (hull (wfRec G (zfNat.{u} k)) ∩ aleph1In M) :=
        hasInjectionIn_trans hIntM (skolemHull_mem hStageM hOrdM hYM) hW
          (hasInjectionIn_of_subset hIntM fun _ hz => (ZFSet.mem_inter.mp hz).1) hHullCnt
      obtain ⟨γ, hγω1, hγBd⟩ := exists_bound_of_isCountableIn_aleph1 hIntM
        (fun _ hz => (ZFSet.mem_inter.mp hz).2) hIntCnt
      -- Show `wfRec G (zfNat (k + 1))` is an ordinal `⊆ insert γ γ ∈ ω₁`, hence `∈ ω₁`!
      have hNextSub : wfRec G (zfNat.{u} (k + 1)) ⊆ γ := by
        intro z hz
        obtain ⟨_, ξ, hξH, hξω1, hzEq | hzξ⟩ := (hSuccEq k hkω1 z).mp hz
        · rw [hzEq]; exact hγBd ξ (ZFSet.mem_inter.mpr ⟨hξH, hξω1⟩)
        · exact (hω1Ord.mem hγω1).isTransitive _
            (hγBd ξ (ZFSet.mem_inter.mpr ⟨hξH, hξω1⟩)) hzξ
      have hNextOrd : ZFSet.IsOrdinal (wfRec G (zfNat.{u} (k + 1))) := by
        refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => ?_, fun z hz =>
          hω1Ord.mem ((hSuccEq k hkω1 z).mp hz).1⟩
        obtain ⟨hzω1, ξ, hξH, hξω1, hzEq | hzξ⟩ := (hSuccEq k hkω1 z).mp hz
        · rw [hzEq] at hwz
          exact (hSuccEq k hkω1 w).mpr ⟨hω1Ord.isTransitive _ hξω1 hwz, ξ, hξH, hξω1, Or.inr hwz⟩
        · exact (hSuccEq k hkω1 w).mpr ⟨hω1Ord.isTransitive _ hzω1 hwz, ξ, hξH, hξω1,
            Or.inr ((hω1Ord.mem hξω1).isTransitive _ hzξ hwz)⟩
      have hNextω1 : wfRec G (zfNat.{u} (k + 1)) ∈ aleph1In M := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hNextOrd (hω1Ord.mem hγω1) with hlt | heq | hgt
        · exact hω1Ord.isTransitive _ hγω1 hlt
        · exact heq ▸ hγω1
        · exact (ZFSet.mem_irrefl γ (hNextSub hgt)).elim
      have hWNext : ZFSet.omega.{u} ∈ wfRec G (zfNat.{u} (k + 1)) :=
        (hSuccEq k hkω1 _).mpr ⟨alephNatIn_mem_succ 0, ZFSet.omega.{u},
          skolemHull_subset_base (hBaseSub _ hkω1)
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hWk)),
          alephNatIn_mem_succ 0, Or.inl rfl⟩
      exact ⟨hNextω1, hWNext⟩
  have hMono : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ wfRec G (zfNat.{u} (k + 1)) := fun k z hz =>
    (hSuccEq k (hStage k).1 z).mpr ⟨hω1Ord.isTransitive _ (hStage k).1 hz, z,
      skolemHull_subset_base (hBaseSub _ (hStage k).1)
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)),
      hω1Ord.isTransitive _ (hStage k).1 hz, Or.inl rfl⟩
  have hMonoLe : ∀ {m n : ℕ}, m ≤ n → wfRec G (zfNat.{u} m) ⊆ wfRec G (zfNat.{u} n) := by
    intro m n hmn; induction hmn with
    | refl => exact fun _ h => h
    | step _ ih => exact fun z hz => hMono _ (ih hz)
  let α := ZFSet.sUnion (ran seq)
  have hRanSub : ran seq ⊆ aleph1In M := by
    intro b hb
    obtain ⟨n, hnb⟩ := mem_ran.mp hb
    obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
    exact (hStage k).1
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran seq) seq := by
    refine ⟨fun p hp => ?_, fun n hn => ?_⟩
    · obtain ⟨n, hnW, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, mem_ran.mpr ⟨n, mem_wfRecGraph.mpr ⟨n, hnW, rfl⟩⟩⟩
    · refine ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => ?_⟩
      obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hRanCnt : IsCountableIn M (ran seq) :=
    hasInjectionIn_of_surjection_in_M (ran_mem hSeqM) hW hSeqM hSeqFunc (fun b hb =>
      let ⟨n, hnb⟩ := mem_ran.mp hb
      ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnb)).1, hnb⟩)
  obtain ⟨δ, hδω1, hδBd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hSeqM) hRanSub hRanCnt
  have hαSub : α ⊆ δ := fun z hz => by
    obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
    exact (hω1Ord.mem hδω1).isTransitive _ (hδBd b hb) hzb
  have hαOrd : ZFSet.IsOrdinal α :=
    ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun z hz w hwz => by
      obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
      exact ZFSet.mem_sUnion.mpr ⟨b, hb, (hω1Ord.mem (hRanSub hb)).isTransitive _ hzb hwz⟩,
      fun z hz => by
        obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
        exact (hω1Ord.mem (hRanSub hb)).mem hzb⟩
  have hαω1 : α ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (hω1Ord.mem hδω1) with hlt | heq | hgt
    · exact hω1Ord.isTransitive _ hδω1 hlt
    · exact heq ▸ hδω1
    · exact (ZFSet.mem_irrefl δ (hαSub hgt)).elim
  have hβkSubα : ∀ k : ℕ, wfRec G (zfNat.{u} k) ⊆ α := fun k z hz =>
    ZFSet.mem_sUnion.mpr ⟨wfRec G (zfNat k),
      mem_ran.mpr ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, zfNat_mem_omega k, rfl⟩⟩, hz⟩
  have hα₀α : α₀ ∈ α := hβkSubα 0 (hβ0Eq ▸ hα₀β₀)
  refine ⟨α, hαω1, hα₀α, fun h => ZFSet.notMem_empty _ (h ▸ hβkSubα 0 (hStage 0).2),
    hβkSubα 0 (hStage 0).2, fun ξ hξω1 => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hαω1)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα))⟩⟩
  let Y : ℕ → ZFSet.{u} := fun k => insert X (insert (aleph1In M) (wfRec G (zfNat.{u} k)))
  have hYSub : ∀ k, Y k ⊆ lStage lam := fun k => hBaseSub _ (hStage k).1
  have hInsMono : ∀ {m n : ℕ}, m ≤ n → Y m ⊆ Y n := fun hmn z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.mem_insert _ _
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzi
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (hMonoLe hmn hzi))
  have hDir : ∀ i j : ℕ, ∃ k : ℕ, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j =>
    ⟨max i j, hInsMono (le_max_left i j), hInsMono (le_max_right i j)⟩
  have hUnion : ∀ z, z ∈ insert X (insert (aleph1In M) α) ↔ ∃ k : ℕ, z ∈ Y k := fun z => by
    simp only [Y, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | hzα)
      · exact ⟨0, Or.inl rfl⟩
      · exact ⟨0, Or.inr (Or.inl rfl)⟩
      · obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hzα
        obtain ⟨n, hnb⟩ := mem_ran.mp hb
        obtain ⟨n', hn'W, hp⟩ := mem_wfRecGraph.mp hnb
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'W
        exact ⟨k, Or.inr (Or.inr hzb)⟩
    · rintro ⟨k, rfl | rfl | hzk⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (hβkSubα k hzk))
  obtain ⟨k, hξHk⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  exact hβkSubα (k + 1) ((hSuccEq k (hStage k).1 ξ).mpr ⟨hξω1, ξ, hξHk, hξω1, Or.inl rfl⟩)

/-- Closedness of the `♢*` Skolem-hull club in `ω₁^M`. -/
private theorem diamondStar_club_closed {X : ZFSet.{u}}
    (hBaseSub : ∀ α ∈ aleph1In M,
      insert X (insert (aleph1In M) α) ⊆ lStage (aleph2In M).rank)
    {C : ZFSet.{u}}
    (hCDef : C = ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage (aleph2In M).rank) (lOrder (aleph2In M).rank)
        (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M))
    {α : ZFSet.{u}} (hα : α ∈ aleph1In M) (hαne : α ≠ ∅)
    (hUnb : ∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) : α ∈ C := by
  subst hCDef
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  let lam := (aleph2In M).rank
  have hCne : { β : ZFSet.{u} |
      β ∈ ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
        ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage lam) (lOrder lam)
          (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M) ∧ β ∈ α }.Nonempty := by
    have h0Ord : ZFSet.IsOrdinal (∅ : ZFSet.{u}) :=
      Ordinal.toZFSet_zero ▸ ZFSet.isOrdinal_toZFSet 0
    have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous h0Ord (hω1Ord.mem hα) with hlt | heq | hgt
      · exact hlt
      · exact (hαne heq.symm).elim
      · exact (ZFSet.notMem_empty _ hgt).elim
    obtain ⟨γ, hγC, _, hγα⟩ := hUnb ∅ h0α
    exact ⟨γ, hγC, hγα⟩
  have hWα : ZFSet.omega.{u} ∈ α := by
    obtain ⟨γ, hγC, hγα⟩ := hCne
    exact (hω1Ord.mem hα).isTransitive _ hγα (ZFSet.mem_sep.mp hγC).2.2.1
  refine ZFSet.mem_sep.mpr ⟨hα, hαne, hWα, fun ξ hξω1 => ⟨fun hξH => ?_, fun hξα =>
    skolemHull_subset_base (hBaseSub α hα)
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hξα))⟩⟩
  let C' := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
    ∀ ξ ∈ aleph1In M, ξ ∈ skolemHull (lStage lam) (lOrder lam)
      (insert X (insert (aleph1In M) α)) ↔ ξ ∈ α) (aleph1In M)
  let I := { β : ZFSet.{u} // β ∈ C' ∧ β ∈ α }
  have hIne : Nonempty I := let ⟨γ, hγ⟩ := hCne; ⟨⟨γ, hγ⟩⟩
  let Y : I → ZFSet.{u} := fun i => insert X (insert (aleph1In M) i.val)
  have hYSub : ∀ i : I, Y i ⊆ lStage lam := fun i =>
    hBaseSub i.val (ZFSet.mem_sep.mp i.property.1).1
  have hDir : ∀ i j : I, ∃ k : I, Y i ⊆ Y k ∧ Y j ⊆ Y k := fun i j => by
    have hiOrd := hω1Ord.mem (ZFSet.mem_sep.mp i.property.1).1
    have hjOrd := hω1Ord.mem (ZFSet.mem_sep.mp j.property.1).1
    rcases ZFSet.IsOrdinal.mem_trichotomous hiOrd hjOrd with hlt | heq | hgt
    · exact ⟨j, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.mem_insert _ _
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzi
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
              (hjOrd.isTransitive _ hlt hzi)), fun _ h => h⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        have : j.val = i.val := heq.symm; simpa only [ZFSet.mem_insert_iff, this, Y] using hz⟩
    · exact ⟨i, fun _ h => h, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.mem_insert _ _
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzj
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
          · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
              (hiOrd.isTransitive _ hgt hzj))⟩
  have hUnion : ∀ z, z ∈ insert X (insert (aleph1In M) α) ↔ ∃ i : I, z ∈ Y i := fun z => by
    simp only [Y, ZFSet.mem_insert_iff]
    constructor
    · rintro (rfl | rfl | hzα)
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inl rfl⟩
      · obtain ⟨i⟩ := hIne; exact ⟨i, Or.inr (Or.inl rfl)⟩
      · obtain ⟨γ, hγC, hzγ, hγα⟩ := hUnb z hzα
        exact ⟨⟨γ, hγC, hγα⟩, Or.inr (Or.inr hzγ)⟩
    · rintro ⟨i, rfl | rfl | hzi⟩
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr ((hω1Ord.mem hα).isTransitive _ i.property.2 hzi))
  obtain ⟨i, hξHi⟩ := (skolemHull_directed_union Y hYSub hDir hUnion ξ).mp hξH
  have hξi : ξ ∈ i.val := ((ZFSet.mem_sep.mp i.property.1).2.2.2 ξ hξω1).mp hξHi
  exact (hω1Ord.mem hα).isTransitive _ i.property.2 hξi

/-- Helper for `diamondStarIn_of_satisfies_axL`: for any `X ∈ powersetIn M ω₁`, the club of
countable elementary hulls inside `lStage ω₂.rank` guarantees `X ∩ α ∈ lStage γ_min(α)`. -/
private theorem diamondStar_club_guess (hProp : SatisfiesAxLProp M)
    {X : ZFSet.{u}} (hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M)) :
    ∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, ∀ γ ∈ aleph1In M,
      (α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f) →
      X ∩ α ∈ lStage γ.rank := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hω1Card : IsCardinalIn M (aleph1In M) := isCardinalIn_alephNatIn 1
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Card : IsCardinalIn M (aleph2In M) := isCardinalIn_alephNatIn 2
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let lam := (aleph2In M).rank
  have hWω2 : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hLamLim : Order.IsSuccLimit lam := isSuccLimit_rank_of_isCardinalIn hω2M hω2Card hWω2
  have hOmLt : Ordinal.omega0.{u} < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, omega0_toZFSet_eq_omega, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_of_lt (m := 0) (n := 2) (by omega)
  have hLamM : lam.toZFSet ∈ M := hω2Card.1.toZFSet_rank_eq.symm ▸ hω2M
  have hStageM : lStage lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.1
  have hOrdM : lOrder lam ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 lam hLamM).2.2
  have hXL : X ∈ lStage lam :=
    powersetIn_subset_lStage_cardSucc hProp hω1M hω1Card (omega_subset_alephNatIn 1) hXP
  have hω1Lt : (aleph1In M).rank < lam := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hω1Ord.toZFSet_rank_eq, hω2Card.1.toZFSet_rank_eq]
    exact alephNatIn_mem_succ 1
  have hω1L : aleph1In M ∈ lStage lam :=
    hω1Ord.toZFSet_rank_eq ▸ toZFSet_mem_lStage_of_lt hω1Lt
  have hXM : X ∈ M := TransitiveModel.trans hPow1M hXP
  have hXSubω1 : X ⊆ aleph1In M := ((TransitiveModel.mem_powersetIn hω1M).mp hXP).2
  have hBaseSub : ∀ α ∈ aleph1In M, insert X (insert (aleph1In M) α) ⊆ lStage lam :=
    fun α hα z hz => by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hXL
      · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzα
        · exact hω1L
        · exact (isTransitive_lStage lam) (aleph1In M) hω1L (hω1Ord.isTransitive _ hα hzα)
  let hull (α : ZFSet.{u}) : ZFSet.{u} :=
    skolemHull (lStage lam) (lOrder lam) (insert X (insert (aleph1In M) α))
  have hInsDef : Definable2 M (fun α Y => Y = insert X (insert (aleph1In M) α)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, z = ρ 2 ∨ z = ρ 3 ∨ z ∈ ρ 0) ∧
        ρ 2 ∈ ρ 1 ∧ ρ 3 ∈ ρ 1 ∧ ∀ z ∈ ρ 0, z ∈ ρ 1) :=
      (PureDelta0.ball 1 ((PureDelta0.eq 0 3).or ((PureDelta0.eq 0 4).or (PureDelta0.mem 0 1)))).and
        ((PureDelta0.mem 2 1).and ((PureDelta0.mem 3 1).and
          (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    exact (hRaw.toDefinable2 (M := M) [X, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨h1, h2, h3, h4⟩; ext z; simp only [ZFSet.mem_insert_iff]
        exact ⟨fun hz => h1 z hz, fun h => by
          rcases h with rfl | rfl | hz <;> [exact h2; exact h3; exact h4 z hz]⟩
      · intro h; rw [h]
        exact ⟨fun z hz => by simpa only [ZFSet.mem_insert_iff] using hz,
          ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
          fun z hz => ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩
  have hSkDef := definable2_subset_and_skolemHull hStageM hOrdM
  have hHullDef : Definable2 M (fun α H =>
      insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) := by
    have hEx : DefinablePred M (fun ρ => ∃ Y ∈ M,
        Y = insert X (insert (aleph1In M) (ρ 0)) ∧
        (Y ⊆ lStage lam ∧ ρ 1 = skolemHull (lStage lam) (lOrder lam) Y)) :=
      DefinablePred.ex ((hInsDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hSkDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)))
    refine hEx.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨Y, _, hYeq, hSub, hHeq⟩; rw [hYeq] at hSub hHeq; exact ⟨hSub, hHeq⟩
    · rintro ⟨hSub, hHeq⟩
      exact ⟨insert X (insert (aleph1In M) (ρ 0)),
        TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M (hρ 0)), rfl, hSub, hHeq⟩
  let C := ZFSet.sep (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α ∧
      ∀ ξ ∈ aleph1In M, ξ ∈ hull α ↔ ξ ∈ α) (aleph1In M)
  have hCM : C ∈ M := by
    have hEqInt : Definable2 M (fun α H => ∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ ξ ∈ ρ 2, (ξ ∈ ρ 1 → ξ ∈ ρ 0) ∧ (ξ ∈ ρ 0 → ξ ∈ ρ 1)) :=
        PureDelta0.ball 2 (((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1)).and
          ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 2)))
      exact (hRaw.toDefinable2 (M := M) [aleph1In M] (by simp [hω1M])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, iff_def]
    have hCond1 : Definable1 M (fun α => α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) :=
      (((PureDelta0.isEmpty 0).not.and (PureDelta0.mem 1 0)).toDefinable1 (M := M) [ZFSet.omega]
        (by simp [hW])).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    have hCond2 : Definable1 M (fun α => ∃ H ∈ M,
        (insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) ∧
        (∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α)) :=
      DefinablePred.ex ((hHullDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (hEqInt.reindex (fun | 0 => 1 | 1 => 0 | n => n)))
    have hEq : C = ZFSet.sep (fun α => (α ≠ ∅ ∧ ZFSet.omega.{u} ∈ α) ∧
        ∃ H ∈ M, (insert X (insert (aleph1In M) α) ⊆ lStage lam ∧ H = hull α) ∧
          (∀ ξ ∈ aleph1In M, ξ ∈ H ↔ ξ ∈ α)) (aleph1In M) := by
      ext α; simp only [C, ZFSet.mem_sep]
      constructor
      · rintro ⟨hα, hne, hWα, hiff⟩
        have hY : insert X (insert (aleph1In M) α) ∈ M :=
          TransitiveModel.insert_mem hXM
            (TransitiveModel.insert_mem hω1M (TransitiveModel.trans hω1M hα))
        exact ⟨hα, ⟨hne, hWα⟩, hull α, skolemHull_mem hStageM hOrdM hY,
          ⟨hBaseSub α hα, rfl⟩, hiff⟩
      · rintro ⟨hα, ⟨hne, hWα⟩, _, _, ⟨_, rfl⟩, hiff⟩
        exact ⟨hα, hne, hWα, hiff⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable ((hCond1.and hCond2).of_iff fun _ _ => Iff.rfl) hω1M
  have hCClub : IsClubIn M C :=
    ⟨fun α hα => (ZFSet.mem_sep.mp hα).1, fun α₀ hα₀ => by
      obtain ⟨α, hαω1, hα₀α, hne, hWα, hiff⟩ :=
        diamondStar_club_unbounded hProp hXP hBaseSub hHullDef hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hαω1, hne, hWα, hiff⟩, hα₀α⟩,
      fun _ hα hαne hUnb => diamondStar_club_closed hBaseSub rfl hα hαne hUnb⟩
  -- Finally prove guessing: for `α ∈ C`, collapse `hull α` to `lStage β` and show `β ≤ γ.rank`.
  refine ⟨C, hCM, hCClub, fun α hαC γ hγω1 ⟨_, fγ, hfγL, hfγInj⟩ => ?_⟩
  obtain ⟨hαω1, _, hWα, hHullInt⟩ := ZFSet.mem_sep.mp hαC
  have hαM : α ∈ M := TransitiveModel.trans hω1M hαω1
  have hαOrd : ZFSet.IsOrdinal α := hω1Ord.mem hαω1
  have hYM : insert X (insert (aleph1In M) α) ∈ M :=
    TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hω1M hαM)
  have hYW : HasInjectionIn M (insert X (insert (aleph1In M) α)) ZFSet.omega.{u} := by
    have hWSub : ZFSet.omega.{u} ⊆ α := hαOrd.isTransitive _ hWα
    have h1 : HasInjectionIn M (insert (aleph1In M) α) α :=
      hasInjectionIn_insert_card hαM hWSub hω1M
    have h2 : HasInjectionIn M (insert X (insert (aleph1In M) α)) (insert (aleph1In M) α) :=
      hasInjectionIn_insert_card (TransitiveModel.insert_mem hω1M hαM)
        (fun z hz => ZFSet.mem_insert_of_mem _ (hWSub hz)) hXM
    exact hasInjectionIn_trans hYM hαM hW
      (hasInjectionIn_trans hYM (TransitiveModel.insert_mem hω1M hαM) hαM h2 h1)
      (hasInjectionIn_of_mem_cardSuccIn hW hαω1)
  obtain ⟨_, hYH, _, β, _, _, _, _, _, _, hFunc, hPair, _, _, hSurj⟩ :=
    condensation_skolemHull hProp hLamLim hOmLt hLamM
      hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
      hYM (hBaseSub α hαω1) ⟨X, ZFSet.mem_insert _ _⟩ hYW
  let H := hull α
  let π := mostowskiCollapse { z : ZFSet.{u} | z ∈ H }
  have hαH : α ⊆ H := fun z hz => hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz))
  have hFixα : ∀ z ∈ α, π z = z := mostowskiCollapse_eq_self_of_transitive hαH hαOrd.isTransitive
  have hπW : π ZFSet.omega.{u} = ZFSet.omega.{u} := hFixα _ hWα
  have hπω1 : π (aleph1In M) = α := by
    ext z; rw [mem_mostowskiCollapse]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwω1, rfl⟩
      have hwα : w ∈ α := (hHullInt w hwω1).mp hwH
      change π w ∈ α; rwa [hFixα w hwα]
    · intro hzα
      exact ⟨z, hαH hzα, hω1Ord.isTransitive _ hαω1 hzα, hFixα z hzα⟩
  have hπX : π X = X ∩ α := by
    ext z; rw [mem_mostowskiCollapse, ZFSet.mem_inter]; simp only [Set.mem_ofPred_eq]
    constructor
    · rintro ⟨w, hwH, hwX, rfl⟩
      have hwα : w ∈ α := (hHullInt w (hXSubω1 hwX)).mp hwH
      change π w ∈ X ∧ π w ∈ α; rw [hFixα w hwα]; exact ⟨hwX, hwα⟩
    · rintro ⟨hzX, hzα⟩
      exact ⟨z, hαH hzα, hzX, hFixα z hzα⟩
  have hXH : X ∈ H := hYH (ZFSet.mem_insert _ _)
  have hω1H : aleph1In M ∈ H := hYH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hWH : ZFSet.omega.{u} ∈ H := hαH hWα
  have hXαLβ : X ∩ α ∈ lStage β := by
    have h : π X ∈ lStage β := (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair X hXH))).2
    rwa [hπX] at h
  have hβLe : β ≤ γ.rank := by
    by_contra hnot
    have hγLt : γ.rank < β := lt_of_not_ge hnot
    have hfγLβ : fγ ∈ lStage β := lStage_mono (le_of_lt hγLt) hfγL
    obtain ⟨φInj, _, hφInj⟩ := PureDelta0.isInjection 1 2 0
    have hTransβ : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage β } :=
      fun _ _ ha hb => isTransitive_lStage β _ ha hb
    have hTransLam : IsTransitiveClass { z : ZFSet.{u} | z ∈ lStage lam } :=
      fun _ _ ha hb => isTransitive_lStage lam _ ha hb
    let ρH : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | _ => ZFSet.omega.{u}
    have hρH : ∀ i, ρH i ∈ H := fun i => by cases i <;> [exact hω1H; exact hWH]
    have hπρ : ∀ i, π (ρH i) ∈ lStage β := fun i =>
      (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair (ρH i) (hρH i)))).2
    have hExβ : Realize { z : ZFSet.{u} | z ∈ lStage β } (ZFFormula.ex φInj) (π ∘ ρH) := by
      refine ⟨fγ, hfγLβ, (hφInj _ hTransβ _ (fun i => by
        cases i with | zero => exact hfγLβ | succ i => exact hπρ i)).mpr ?_⟩
      simpa [envCons_zero, envCons_succ, Function.comp_apply, ρH, hπω1, hπW] using hfγInj
    have hHExt : IsExtensionalIn { z : ZFSet.{u} | z ∈ H } :=
      skolemHull_isExtensionalIn (isTransitive_lStage lam) (lOrder_props lam).1
    have hImgEq : π '' { z : ZFSet.{u} | z ∈ H } = { z : ZFSet.{u} | z ∈ lStage β } := by
      ext z; simp only [Set.mem_image, Set.mem_ofPred_eq]
      exact ⟨fun ⟨x, hxH, h⟩ => h ▸ (ZFSet.pair_mem_prod.mp (hFunc.1 (hPair x hxH))).2, hSurj z⟩
    have hExH : Realize { z : ZFSet.{u} | z ∈ H } (ZFFormula.ex φInj) ρH := by
      rw [← hImgEq] at hExβ
      exact (realize_mostowskiCollapse_image hHExt (ZFFormula.ex φInj) ρH hρH).mp hExβ
    have hExLam : Realize { z : ZFSet.{u} | z ∈ lStage lam } (ZFFormula.ex φInj) ρH :=
      (skolemHull_realize_iff (lOrder_props lam).1 (ZFFormula.ex φInj) ρH hρH).mp hExH
    obtain ⟨f, hfLam, hfReal⟩ := hExLam
    have hfInj : IsInjection (aleph1In M) ZFSet.omega.{u} f := by
      have := (hφInj _ hTransLam _ (fun i => by
        cases i with
        | zero => exact hfLam
        | succ i => exact skolemHull_subset_ambient (hρH i))).mp hfReal
      simpa [envCons_zero, envCons_succ, ρH] using this
    exact not_hasInjectionIn_cardSuccIn hW ⟨f, TransitiveModel.trans hStageM hfLam, hfInj⟩
  exact lStage_mono hβLe hXαLβ

/-- **Jensen's `♢*` in `L`**: every `[TransitiveModel M]` satisfying `axL` satisfies
`DiamondStarIn M`. -/
theorem diamondStarIn_of_satisfies_axL (hAx : Satisfies M axL.{u}) : DiamondStarIn M := by
  have hProp : SatisfiesAxLProp M :=
    (satisfies_axL_iff TransitiveModel.trans (TransitiveModel.empty_mem M)).mp hAx
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hL1M : lOrderSeq (aleph1In M).rank ∈ M :=
    ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 (aleph1In M).rank
      (hω1Ord.toZFSet_rank_eq.symm ▸ hω1M)).1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hPow2M : TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPow1M
  let HasStage (γ α : ZFSet.{u}) : Prop :=
    ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
      ∃ Y R, q = ZFSet.pair Y R ∧ α ∈ Y ∧ ∃ f ∈ Y, IsInjection α ZFSet.omega.{u} f
  have hHasStageIff : ∀ γ ∈ aleph1In M, ∀ α,
      HasStage γ α ↔ α ∈ lStage γ.rank ∧ ∃ f ∈ lStage γ.rank, IsInjection α ZFSet.omega.{u} f := by
    intro γ hγω1 α
    have hγOrd := hω1Ord.mem hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    constructor
    · rintro ⟨q, _, hLq, Y, R, rfl, hαY, f, hfY, hfInj⟩
      rw [← hγOrd.toZFSet_rank_eq] at hLq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
      exact ⟨hαY, f, hfY, hfInj⟩
    · rintro ⟨hαL, f, hfL, hfInj⟩
      have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
          lOrderSeq (aleph1In M).rank := by
        have h := (pair_mem_lOrderSeq hγLe).mpr rfl
        rwa [hγOrd.toZFSet_rank_eq] at h
      exact ⟨_, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl, hαL, f, hfL, hfInj⟩
  let A := ZFSet.sep (fun p => ∃ α S, p = ZFSet.pair α S ∧ α ∈ aleph1In M ∧
      ∃ γ ∈ aleph1In M, HasStage γ α ∧ (∀ γ' ∈ γ, ¬ HasStage γ' α) ∧
        ∃ q ∈ ran (lOrderSeq (aleph1In M).rank), ZFSet.pair γ q ∈ lOrderSeq (aleph1In M).rank ∧
        ∃ Y R, q = ZFSet.pair Y R ∧ (∀ s ∈ S, s ∈ Y ∧ s ⊆ α) ∧ (∀ s ∈ Y, s ⊆ α → s ∈ S))
    (ZFSet.prod (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))))
  have hAM : A ∈ M := by
    have hD1 := pureDelta0_diamondStarGraph.toDefinable1 (M := M)
      [aleph1In M, lOrderSeq (aleph1In M).rank, ZFSet.omega] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [HasStage, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hPow2M)
  have hAFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    obtain ⟨γ₀, hγ₀ω1, hαL0, f₀, hf₀L, hf₀Inj⟩ := exists_stage_injection_omega hProp hα
    have hne : { γ | γ ∈ aleph1In M ∧ HasStage γ α }.Nonempty :=
      ⟨γ₀, hγ₀ω1, (hHasStageIff γ₀ hγ₀ω1 α).mpr ⟨hαL0, f₀, hf₀L, hf₀Inj⟩⟩
    let γ := ZFSet.mem_wf.min _ hne
    obtain ⟨hγω1, hHas⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ γ' ∈ γ, ¬ HasStage γ' α := fun γ' hγ' hH =>
      ZFSet.mem_wf.not_lt_min { γ | γ ∈ aleph1In M ∧ HasStage γ α }
        ⟨hω1Ord.isTransitive _ hγω1 hγ', hH⟩ hγ'
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    let S := ZFSet.sep (fun s => s ⊆ α) (lStage γ.rank)
    have hSM : S ∈ M := TransitiveModel.sep_mem_of_definable
      ((PureDelta0.subset 0 1).toDefinable1 (M := M) [α] (by simp [TransitiveModel.trans hω1M hα])
        |>.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hLγM
    have hSPow : S ∈ TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M)) := by
      refine (TransitiveModel.mem_powersetIn hPow1M).mpr ⟨hSM, fun s hs => ?_⟩
      obtain ⟨hsL, hsα⟩ := ZFSet.mem_sep.mp hs
      exact (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨TransitiveModel.trans hLγM hsL, fun z hz => hω1Ord.isTransitive _ hα (hsα hz)⟩
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    have hLq : ZFSet.pair γ (ZFSet.pair (lStage γ.rank) (lOrder γ.rank)) ∈
        lOrderSeq (aleph1In M).rank := by
      have h := (pair_mem_lOrderSeq hγLe).mpr rfl
      rwa [hγOrd.toZFSet_rank_eq] at h
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hSPow⟩, α, S, rfl, hα, γ, hγω1,
        hHas, hMin, _, mem_ran.mpr ⟨_, hLq⟩, hLq, lStage γ.rank, lOrder γ.rank, rfl,
        fun s hs => ZFSet.mem_sep.mp hs, fun s hsL hsα => ZFSet.mem_sep.mpr ⟨hsL, hsα⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, hp, _, γ', hγ'ω1, hHas', hMin', q', _, hLq', Y', R', rfl, h1, h2⟩ :=
      ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγeq : γ' = γ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem hγ'ω1) (hω1Ord.mem hγω1) with
        hlt | heq | hgt
      · exact (hMin γ' hlt hHas').elim
      · exact heq
      · exact (hMin' γ hgt hHas).elim
    subst hγeq
    have hLq'' : ZFSet.pair γ.rank.toZFSet (ZFSet.pair Y' R') ∈ lOrderSeq (aleph1In M).rank := by
      rwa [hγOrd.toZFSet_rank_eq]
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq'')
    ext s; rw [ZFSet.mem_sep]
    exact ⟨fun hs => h1 s hs, fun ⟨hsL, hsα⟩ => h2 s hsL hsα⟩
  have hACount : ∀ α ∈ aleph1In M, IsCountableIn M (apply A α) ∧ ∀ s ∈ apply A α, s ⊆ α := by
    intro α hα
    have hmem : ZFSet.pair α (apply A α) ∈ A :=
      pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα)
    obtain ⟨_, _, _, hp, _, γ, hγω1, _, _, q, _, hLq, Y, R, rfl, h1, _⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hγOrd := hω1Ord.mem hγω1
    have hγM : γ ∈ M := TransitiveModel.trans hω1M hγω1
    have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
      exact hγω1)
    rw [← hγOrd.toZFSet_rank_eq] at hLq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
    have hLγM : lStage γ.rank ∈ M :=
      ((condensation_class TransitiveModel.trans hProp).2.2.2.2.1 γ.rank
        (hγOrd.toZFSet_rank_eq.symm ▸ hγM)).2.1
    have hAppM : apply A α ∈ M := apply_mem hAM (TransitiveModel.trans hω1M hα)
    refine ⟨hasInjectionIn_trans hAppM hLγM hW
      (hasInjectionIn_of_subset hAppM fun s hs => (h1 s hs).1)
      (hasInjectionIn_lStage_card hProp hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hγM hγOrd
        (hasInjectionIn_of_mem_cardSuccIn hW hγω1)), fun s hs => (h1 s hs).2⟩
  refine ⟨A, hAM, hAFunc, hACount, fun X hXP => ?_⟩
  obtain ⟨C, hCM, hCClub, hGuess⟩ := diamondStar_club_guess hProp hXP
  refine ⟨C, hCM, hCClub, fun α hαC => ?_⟩
  have hαω1 : α ∈ aleph1In M := hCClub.1 hαC
  have hmem : ZFSet.pair α (apply A α) ∈ A :=
    pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hαω1)
  obtain ⟨_, _, _, hp, _, γ, hγω1, hHas, _, q, _, hLq, Y, R, rfl, _, h2⟩ := ZFSet.mem_sep.mp hmem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγOrd := hω1Ord.mem hγω1
  have hγLe : γ.rank ≤ (aleph1In M).rank := le_of_lt (by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, hγOrd.toZFSet_rank_eq, hω1Ord.toZFSet_rank_eq]
    exact hγω1)
  rw [← hγOrd.toZFSet_rank_eq] at hLq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((pair_mem_lOrderSeq hγLe).mp hLq)
  exact h2 (X ∩ α) (hGuess α hαC γ hγω1 ((hHasStageIff γ hγω1 α).mp hHas))
    (fun z hz => (ZFSet.mem_inter.mp hz).2)

end TopologyByExample.Forcing
