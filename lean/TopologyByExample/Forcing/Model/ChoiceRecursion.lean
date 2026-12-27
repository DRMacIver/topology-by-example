/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Recursion with choice inside a model

A definable step which is always possible can be repeated along an ordinal, with a sequence of
choices in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Generic definable transfinite recursion with choice inside `M`: given an ordinal `κ ∈ M`,
a nonempty target set `A ∈ M` (`a₀ ∈ A`), and a `Definable3 M` step predicate `Step α r y`,
if every valid partial sequence `r : α → A` admits some `y ∈ A` with `Step α r y`, then there
exists `f ∈ funsIn M κ A` such that `Step α (restrict f α) (apply f α)` for all `α ∈ κ`. -/
theorem exists_ord_seq_of_step {κ A a₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α A r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) → ∃ y ∈ A, Step α r y) :
    ∃ f ∈ TransitiveModel.funsIn M κ A, ∀ α ∈ κ, Step α (restrict f α) (apply f α) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hAM
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun α r =>
    open Classical in
    if h : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y then
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      apply W (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) S
        (let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩)).toZFSet
    else a₀
  have hGMemA : ∀ α r, G α r ∈ A := fun α r => by
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α r y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, _⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      exact hy₀A
    · exact ha₀
  have hGMem : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α _ r _ => hTrans hAM (hGMemA α r)
  have hGDef : Definable3 M (fun α r y => y = G α r) := by
    -- Branch 1: `∃ ξ ∈ θ, (ξ, y) ∈ W ∧ y ∈ A ∧ Step α r y ∧` minimality of `ξ`
    have hB1 : DefinablePred M (fun ρ =>
        ∃ ξ ∈ θ, ZFSet.pair ξ (ρ 2) ∈ W ∧ ρ 2 ∈ A ∧ Step (ρ 0) (ρ 1) (ρ 2) ∧
          ∀ η ∈ ξ, ∀ z ∈ A, ZFSet.pair η z ∈ W → ¬ Step (ρ 0) (ρ 1) z) :=
      (DefinablePred.bex_const hTrans hθM
        ((Delta0Pred.pair_mem_const hTrans hNe hWM 0 3).toDefinable.and
          ((Delta0Pred.mem_const hAM 3).toDefinable.and
            ((hStepDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | n => n)).and
              (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hAM
                ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
                  (hStepDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | n => n)).not))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    -- Branch 2: `(∀ ξ ∈ θ, ∀ z ∈ A, (ξ, z) ∈ W → ¬ Step α r z) ∧ y = a₀`
    have hB2 : DefinablePred M (fun ρ =>
        (∀ ξ ∈ θ, ∀ z ∈ A, ZFSet.pair ξ z ∈ W → ¬ Step (ρ 0) (ρ 1) z) ∧ ρ 2 = a₀) :=
      ((DefinablePred.ball_const hTrans hθM (DefinablePred.ball_const hTrans hAM
          ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
            (hStepDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | n => n)).not))).and
        ((Delta0Pred.eq hNe 3 0).spec ha₀M).toDefinable).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (hB1.or hB2).of_iff fun ρ _ => ?_
    dsimp only [G]; split_ifs with h
    · let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step (ρ 0) (ρ 1) y }
      have hSne : S.Nonempty :=
        let ⟨ξ, hξ, y, hy, hξy, hSt⟩ := h; ⟨ξ.rank, ξ, hξ, rfl, y, hy, hξy, hSt⟩
      obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, hy₀A, hξ₀y₀, hSt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
        apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
      constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, hMin⟩ | ⟨hNo, _⟩)
        · have hξEq : ξ = ξ₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξθ) (hθOrd.mem hξ₀θ) with
              hlt | heq | hgt
            · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
                ⟨ξ, hξθ, rfl, ρ 2, hyA, hξy, hSty⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
            · exact heq
            · exact (hMin ξ₀ hgt y₀ hy₀A hξ₀y₀ hSt₀).elim
          exact (isFunction_of_isFunc hWFunc).2 ξ₀ (ρ 2) y₀ (hξEq ▸ hξy) hξ₀y₀
        · exact (hNo ξ₀ hξ₀θ y₀ hy₀A hξ₀y₀ hSt₀).elim
      · rintro rfl
        exact Or.inl ⟨ξ₀, hξ₀θ, hξ₀y₀, hy₀A, hSt₀, fun η hη z hz hηz hStz =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξ₀θ hη, rfl, z, hz, hηz, hStz⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)⟩
    · constructor
      · rintro (⟨ξ, hξθ, hξy, hyA, hSty, _⟩ | ⟨_, hEq⟩)
        · exact (h ⟨ξ, hξθ, ρ 2, hyA, hξy, hSty⟩).elim
        · exact hEq
      · rintro rfl
        exact Or.inr ⟨fun ξ hξ z hz hξz hStz => h ⟨ξ, hξ, z, hz, hξz, hStz⟩, rfl⟩
  let f := wfRecGraph G κ
  have hfM : f ∈ M := wfRecGraph_mem hGMem hGDef hκM
  have hfFunc : ZFSet.IsFunc κ A f := by
    refine ⟨fun p hp => ?_, fun α hα => ?_⟩
    · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hα, by rw [wfRec_eq]; exact hGMemA _ _⟩
    · refine ⟨wfRec G α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩, fun y hy => ?_⟩
      obtain ⟨α', _, hp⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  have hfApp : ∀ α ∈ κ, apply f α = wfRec G α := fun α hα =>
    apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  have hfRestr : ∀ α ∈ κ, restrict f α = wfRecGraph G α := fun α hα => by
    ext p; rw [mem_restrict]; constructor
    · rintro ⟨hp, β, hβα, y, rfl⟩
      obtain ⟨β', _, hp'⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
    · intro hp
      obtain ⟨β, hβα, rfl⟩ := mem_wfRecGraph.mp hp
      exact ⟨mem_wfRecGraph.mpr ⟨β, hκOrd.isTransitive _ hα hβα, rfl⟩, β, hβα, wfRec G β, rfl⟩
  refine ⟨f, (TransitiveModel.mem_funsIn hκM hAM).mpr ⟨hfM, hfFunc⟩, fun α hα => ?_⟩
  refine ZFSet.mem_wf.induction (C := fun α => α ∈ κ → Step α (restrict f α) (apply f α)) α
    (fun α ih hα => ?_) hα
  have hrM : restrict f α ∈ M := restrict_mem hfM (hTrans hκM hα)
  have hrFunc : ZFSet.IsFunc α A (restrict f α) :=
    ⟨fun p hp => let ⟨hpf, β, hβα, y, hE⟩ := mem_restrict.mp hp
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨hβα, (ZFSet.pair_mem_prod.mp (hfFunc.1 (hE ▸ hpf))).2⟩,
     fun β hβα => let ⟨y, hβy, hu⟩ := hfFunc.2 β (hκOrd.isTransitive _ hα hβα)
      ⟨y, mem_restrict.mpr ⟨hβy, β, hβα, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  have hrPrev : ∀ β ∈ α, Step β (restrict (restrict f α) β) (apply (restrict f α) β) := by
    intro β hβα
    have hβκ : β ∈ κ := hκOrd.isTransitive _ hα hβα
    have hRestrEq : restrict (restrict f α) β = restrict f β := by
      ext p; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hpf, _⟩, γ, hγβ, y, hE⟩ => ⟨hpf, γ, hγβ, y, hE⟩,
        fun ⟨hpf, γ, hγβ, y, hE⟩ => ⟨⟨hpf, γ, (hκOrd.mem hα).isTransitive _ hβα hγβ, y, hE⟩,
          γ, hγβ, y, hE⟩⟩
    have hAppEq : apply (restrict f α) β = apply f β :=
      apply_eq_of_mem (isFunction_of_isFunc hrFunc)
        (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hfFunc)
          ((dom_eq_of_isFunc hfFunc).symm ▸ hβκ), β, hβα, apply f β, rfl⟩)
    rw [hRestrEq, hAppEq]
    exact ih β hβα hβκ
  obtain ⟨y₁, hy₁A, hSty₁⟩ := hStepEx α hα (restrict f α) hrM hrFunc hrPrev
  obtain ⟨ξ₁, hξ₁θ, hξ₁y₁⟩ := hWSurj y₁ hy₁A
  rw [hfApp α hα, wfRec_eq, ← hfRestr α hα]
  dsimp only [G]
  have hEx : ∃ ξ ∈ θ, ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y :=
    ⟨ξ₁, hξ₁θ, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  simp only [hEx, ↓reduceDIte]
  let S : Set Ordinal.{u} :=
    { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ W ∧ Step α (restrict f α) y }
  have hSne : S.Nonempty := ⟨ξ₁.rank, ξ₁, hξ₁θ, rfl, y₁, hy₁A, hξ₁y₁, hSty₁⟩
  obtain ⟨ξ₀, hξ₀θ, hξ₀r, y₀, _, hξ₀y₀, hSt₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  rw [hξ₀r, (hθOrd.mem hξ₀θ).toZFSet_rank_eq,
    apply_eq_of_mem (isFunction_of_isFunc hWFunc) hξ₀y₀]
  exact hSt₀

/-- Specialized `ω`-chain recursion inside `M`: given `A ∈ M`, `a₀ ∈ A`, and a `Definable3 M`
transition predicate `Step n prev y` such that every `(n, prev) ∈ ω × A` has some `y ∈ A` with
`Step n prev y`, there exists `f ∈ funsIn M ω A` with `f(0) = a₀` and `Step n (f n) (f (n+1))`. -/
theorem exists_omega_chain_of_step {A a₀ : ZFSet.{u}} (hAM : A ∈ M) (ha₀ : a₀ ∈ A)
    {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef : Definable3 M Step)
    (hStepEx : ∀ n ∈ ZFSet.omega, ∀ prev ∈ A, ∃ y ∈ A, Step n prev y) :
    ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega A,
      apply f ∅ = a₀ ∧ ∀ n : ℕ, Step (zfNat.{u} n) (apply f (zfNat.{u} n))
        (apply f (zfNat.{u} (n + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have ha₀M : a₀ ∈ M := hTrans hAM ha₀
  let StepOrd : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r y =>
    (n = ∅ ∧ y = a₀) ∨ (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ A, ZFSet.pair k prev ∈ r ∧ Step k prev y)
  have hStepOrdDef : Definable3 M StepOrd :=
    (((Delta0Pred.isEmpty hTrans hNe 0).and ((Delta0Pred.eq hNe 3 0).spec ha₀M)).toDefinable.or
      (DefinablePred.bex hTrans 0 ((Delta0Pred.isSucc hTrans hNe 0 1).toDefinable.and
        (DefinablePred.bex_const hTrans hAM
          ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and
            (hStepDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 4 | n => n))))))).of_iff fun _ _ => by
      simp only [StepOrd, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨f, hfFuns, hfSpec⟩ := exists_ord_seq_of_step hW isOrdinal_omega hAM ha₀ hStepOrdDef
    (fun n hnW r _ hrFunc _ => by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      cases m with
      | zero => exact ⟨a₀, ha₀, Or.inl ⟨rfl, rfl⟩⟩
      | succ k =>
        obtain ⟨prev, hkp, _⟩ := hrFunc.2 (zfNat k) (ZFSet.mem_insert _ _)
        have hprevA : prev ∈ A := (ZFSet.pair_mem_prod.mp (hrFunc.1 hkp)).2
        obtain ⟨y, hyA, hSty⟩ := hStepEx (zfNat k) (zfNat_mem_omega k) prev hprevA
        exact ⟨y, hyA, Or.inr ⟨zfNat k, ZFSet.mem_insert _ _, rfl, prev, hprevA, hkp, hSty⟩⟩)
  have hfFunc := ((TransitiveModel.mem_funsIn hW hAM).mp hfFuns).2
  refine ⟨f, hfFuns, ?_, fun n => ?_⟩
  · rcases hfSpec ∅ ZFSet.omega_zero with ⟨_, h0⟩ | ⟨k, hk, _⟩
    · exact h0
    · exact (ZFSet.notMem_empty k hk).elim
  · rcases hfSpec (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) with
      ⟨h0, _⟩ | ⟨k, hk, hEq, prev, _, hkp, hSt⟩
    · exact (ZFSet.notMem_empty (zfNat n) (h0 ▸ ZFSet.mem_insert _ _)).elim
    · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hk)
      have hjn : j = n := Nat.succ.inj (zfNat_injective hEq.symm)
      subst hjn
      have hprevEq : prev = apply f (zfNat j) :=
        (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hkp).1).symm
      exact hprevEq ▸ hSt

/-- Restricting twice to nested domains `β ⊆ α` equals restricting directly to `β`. -/
theorem restrict_restrict_of_subset {p α β : ZFSet.{u}} (hsub : β ⊆ α) :
    restrict (restrict p α) β = restrict p β := by
  ext z; simp only [mem_restrict]
  constructor
  · rintro ⟨⟨hzp, _⟩, γ, hγβ, ξ, rfl⟩; exact ⟨hzp, γ, hγβ, ξ, rfl⟩
  · rintro ⟨hzp, γ, hγβ, ξ, rfl⟩; exact ⟨⟨hzp, γ, hsub hγβ, ξ, rfl⟩, γ, hγβ, ξ, rfl⟩

end TopologyByExample.Forcing
