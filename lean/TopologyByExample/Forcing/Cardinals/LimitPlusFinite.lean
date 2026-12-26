/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.PairingNaturals

/-!
# Ordinals as limit plus finite

Every ordinal is the sum of zero or a limit ordinal and a finite ordinal, in exactly one way.
Therefore `α × ω` injects into `α` in the model for every infinite ordinal `α` of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An ordinal is zero or a limit ordinal. -/
def IsZeroOrLimit (μ : ZFSet.{u}) : Prop :=
  μ = ∅ ∨ IsLimitOrdinal μ

theorem IsZeroOrLimit.isOrdinal {μ : ZFSet.{u}} (h : IsZeroOrLimit μ) : μ.IsOrdinal := by
  rcases h with rfl | h
  · exact ZFSet.isOrdinal_empty
  · exact h.1

/-- Every von Neumann ordinal `γ` can be written as `ordAdd μ n` with `μ` zero or a limit ordinal
and `n ∈ ω`. -/
theorem exists_limit_add_finite {γ : ZFSet.{u}} (hγ : ZFSet.IsOrdinal γ) :
    ∃ μ, IsZeroOrLimit μ ∧ (μ ∈ γ ∨ μ = γ) ∧ ∃ n ∈ ZFSet.omega, γ = ordAdd μ n := by
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    by_cases h0 : γ = ∅
    · subst h0
      exact ⟨∅, Or.inl rfl, Or.inr rfl, ∅, ZFSet.omega_zero,
        (ordAdd_empty ZFSet.isOrdinal_empty).symm⟩
    · by_cases hlim : ∀ δ ∈ γ, insert δ δ ∈ γ
      · exact ⟨γ, Or.inr ⟨hγ, h0, hlim⟩, Or.inr rfl, ∅, ZFSet.omega_zero, (ordAdd_empty hγ).symm⟩
      · push Not at hlim
        obtain ⟨δ, hδγ, hδsucc⟩ := hlim
        have hδOrd : δ.IsOrdinal := hγ.mem hδγ
        have hγeq : γ = insert δ δ := by
          have hsOrd := ZFSet.isOrdinal_succ hδOrd
          rcases ZFSet.IsOrdinal.mem_trichotomous hsOrd hγ with hlt | heq | hgt
          · exact (hδsucc hlt).elim
          · exact heq.symm
          · exfalso
            rcases ZFSet.mem_insert_iff.mp hgt with rfl | hγδ
            · exact ZFSet.mem_irrefl _ hδγ
            · exact ZFSet.mem_irrefl _ (hγ.isTransitive.mem_trans hγδ hδγ)
        obtain ⟨μ, hμ, hμδ, n, hn, hδeq⟩ := ih δ hδγ hδOrd
        refine ⟨μ, hμ, Or.inl ?_, insert n n, ZFSet.omega_succ hn, ?_⟩
        · rcases hμδ with h | rfl
          · exact hγ.isTransitive.mem_trans h hδγ
          · exact hδγ
        · rw [hγeq, hδeq, ordAdd_succ hμ.isOrdinal (isOrdinal_omega.mem hn)]

/-- Uniqueness of the `limit + finite` decomposition of an ordinal. -/
theorem limit_add_finite_unique {μ₁ μ₂ n₁ n₂ : ZFSet.{u}}
    (hμ₁ : IsZeroOrLimit μ₁) (hμ₂ : IsZeroOrLimit μ₂)
    (hn₁ : n₁ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : ordAdd μ₁ n₁ = ordAdd μ₂ n₂) : μ₁ = μ₂ ∧ n₁ = n₂ := by
  have hμeq : μ₁ = μ₂ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμ₁.isOrdinal hμ₂.isOrdinal with hlt | h | hgt
    · exfalso
      have hlim₂ : IsLimitOrdinal μ₂ := by
        rcases hμ₂ with rfl | h
        · exact (ZFSet.notMem_empty _ hlt).elim
        · exact h
      have h1 : ordAdd μ₁ n₁ ∈ μ₂ := ordAdd_mem_of_isLimitOrdinal hlim₂ hlt hn₁
      have hsub : μ₂ ⊆ ordAdd μ₂ n₂ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₂.isOrdinal (isOrdinal_omega.mem hn₂), Ordinal.mem_toZFSet_iff]
        rw [← hμ₂.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₂.rank ≤ μ₂.rank + n₂.rank := by
          have := (add_le_add_iff_left μ₂.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₂.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq ▸ h1))
    · exact h
    · exfalso
      have hlim₁ : IsLimitOrdinal μ₁ := by
        rcases hμ₁ with rfl | h
        · exact (ZFSet.notMem_empty _ hgt).elim
        · exact h
      have h2 : ordAdd μ₂ n₂ ∈ μ₁ := ordAdd_mem_of_isLimitOrdinal hlim₁ hgt hn₂
      have hsub : μ₁ ⊆ ordAdd μ₁ n₁ := by
        intro z hz
        rw [ordAdd_eq_toZFSet hμ₁.isOrdinal (isOrdinal_omega.mem hn₁), Ordinal.mem_toZFSet_iff]
        rw [← hμ₁.isOrdinal.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hz
        obtain ⟨c, hc, rfl⟩ := hz
        have hle : μ₁.rank ≤ μ₁.rank + n₁.rank := by
          have := (add_le_add_iff_left μ₁.rank).mpr (zero_le : (0 : Ordinal.{u}) ≤ n₁.rank)
          rwa [add_zero] at this
        exact ⟨c, lt_of_lt_of_le hc hle, rfl⟩
      exact ZFSet.mem_irrefl _ (hsub (heq.symm ▸ h2))
  subst hμeq
  exact ⟨rfl,
    ordAdd_right_inj hμ₁.isOrdinal (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) heq⟩

/-- For any limit ordinal `lam ∈ M`, `lam × ω` injects into `lam` inside `M`. -/
theorem hasInjectionIn_limit_prod_omega {lam : ZFSet.{u}}
    (hlamM : lam ∈ M) (hlam : IsLimitOrdinal lam) :
    HasInjectionIn M (ZFSet.prod lam ZFSet.omega) lam := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hOA := definable3_ordAdd (M := M)
  have hPN := definable3_pairNat (M := M)
  -- `IsZeroOrLimit μ` is `Δ₀`!
  have hZL : Delta0Pred M (fun ρ => IsZeroOrLimit (ρ 0)) := by
    have hLim : Delta0Pred M (fun ρ =>
        (ρ 0).IsOrdinal ∧ ρ 0 ≠ ∅ ∧ ∀ β ∈ ρ 0, ∃ s ∈ ρ 0, s = insert β β) :=
      (Delta0Pred.isOrdinal hTrans hNe 0).and
        ((Delta0Pred.isEmpty hTrans hNe 0).not.and
          (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 1 (Delta0Pred.isSucc hTrans hNe 1 0))))
    refine ((Delta0Pred.isEmpty hTrans hNe 0).or hLim).of_iff fun ρ _ => ?_
    unfold IsZeroOrLimit IsLimitOrdinal
    refine or_congr_right (and_congr_right fun _ => and_congr_right fun _ => ?_)
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    exact ⟨fun ⟨s, hs, hseq⟩ => hseq ▸ hs, fun hs => ⟨insert β β, hs, rfl⟩⟩
  let f := ZFSet.sep (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)))
    (ZFSet.prod (ZFSet.prod lam ZFSet.omega) lam)
  have hfM : f ∈ M := by
    have hInner : DefinablePred M (fun ρ =>
        ρ 3 = ordAdd (ρ 1) (ρ 0) ∧
        ∃ u ∈ M, u = ZFSet.pair (ρ 3) (ρ 2) ∧
        ∃ k ∈ M, k = pairNat (ρ 0) (ρ 2) ∧
        ∃ z ∈ M, z = ordAdd (ρ 1) k ∧ ρ 4 = ZFSet.pair u z) :=
      (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
            (DefinablePred.ex
              ((hPN.reindex (fun | 0 => 2 | 1 => 4 | 2 => 0 | n => n)).and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.isPair hTrans hNe 2 0 7).toDefinable))))))
    have hP : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          ∃ u ∈ M, u = ZFSet.pair γ n ∧ ∃ k ∈ M, k = pairNat m n ∧
          ∃ z ∈ M, z = ordAdd μ k ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hlamM
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.bex_const hTrans hlamM
            ((hZL.toDefinable).and (DefinablePred.bex_const hTrans hW hInner))))
    have hP' : Definable1 M (fun p => ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
        ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
          p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n))) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun γ => and_congr_right fun hγ =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun μ => and_congr_right fun hμ =>
        and_congr_right fun _ =>
        exists_congr fun m => and_congr_right fun hm =>
        and_congr_right fun _ => ?_
      have hγM := hTrans hlamM hγ
      have hnM := hTrans hW hn
      have hμM := hTrans hlamM hμ
      have hmM := hTrans hW hm
      constructor
      · rintro ⟨u, _, rfl, k, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hγM hnM, rfl, _, pairNat_mem hmM hnM, rfl,
          _, ordAdd_mem hμM (pairNat_mem hmM hnM), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hlamM hW) hlamM)
  have hmem : ∀ p, p ∈ f ↔ ∃ γ ∈ lam, ∃ n ∈ ZFSet.omega, ∃ μ ∈ lam, IsZeroOrLimit μ ∧
      ∃ m ∈ ZFSet.omega, γ = ordAdd μ m ∧
        p = ZFSet.pair (ZFSet.pair γ n) (ordAdd μ (pairNat m n)) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨γ, hγ, n, hn, μ, hμ, _, m, hm, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hn⟩,
      ordAdd_mem_of_isLimitOrdinal hlam hμ (pairNat_mem_omega hm hn)⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod lam ZFSet.omega) lam f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨γ, hγ, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨μ, hμ, hμγ, m, hm, hγeq⟩ := exists_limit_add_finite (hlam.1.mem hγ)
    have hμlam : μ ∈ lam := by
      rcases hμγ with h | rfl
      · exact hlam.1.isTransitive.mem_trans h hγ
      · exact hγ
    refine ⟨ordAdd μ (pairNat m n), (hmem _).mpr ⟨γ, hγ, n, hn, μ, hμlam, hμ, m, hm, hγeq, rfl⟩,
      fun y hy => ?_⟩
    obtain ⟨γ', _, n', _, μ', _, hμ', m', hm', hγ'eq, hpair⟩ := (hmem _).mp hy
    obtain ⟨hgn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hgn
    obtain ⟨rfl, rfl⟩ := limit_add_finite_unique hμ' hμ hm' hm (hγ'eq.symm.trans hγeq)
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨γ₁, _, n₁, hn₁, μ₁, _, hμ₁, m₁, hm₁, hγ₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨γ₂, _, n₂, hn₂, μ₂, _, hμ₂, m₂, hm₂, hγ₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, hpn⟩ := limit_add_finite_unique hμ₁ hμ₂
    (pairNat_mem_omega hm₁ hn₁) (pairNat_mem_omega hm₂ hn₂) (hy₁.symm.trans hy₂)
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ hpn
  rw [hγ₁, hγ₂]

/-- If `a` injects into `b` inside `M`, then `a × c` injects into `b × c` inside `M`. -/
theorem hasInjectionIn_prod_right {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (ZFSet.prod a c) (ZFSet.prod b c) := by
  obtain ⟨g, hgM, hgj⟩ := hinj
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let h := ZFSet.sep (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n))
    (ZFSet.prod (ZFSet.prod a c) (ZFSet.prod b c))
  have hhM : h ∈ M := by
    have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ ∃ u ∈ M, u = ZFSet.pair x n ∧
        ∃ v ∈ M, v = ZFSet.pair y n ∧ p = ZFSet.pair u v) :=
      DefinablePred.bex_const hTrans ha
        (DefinablePred.bex_const hTrans hc
          (DefinablePred.bex_const hTrans hb
            ((Delta0Pred.pair_mem_const hTrans hNe hgM 2 0).toDefinable.and
              (DefinablePred.ex
                ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
                  (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans hNe 2 3 0).toDefinable.and
                      (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))))
    have hP' : Definable1 M (fun p => ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
        ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun x => and_congr_right fun hx =>
        exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun y => and_congr_right fun hy =>
        and_congr_right fun _ => ?_
      constructor
      · rintro ⟨u, _, rfl, v, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem (hTrans ha hx) (hTrans hc hn), rfl,
          _, TransitiveModel.pair_mem (hTrans hb hy) (hTrans hc hn), rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem ha hc) (TransitiveModel.prod_mem hb hc))
  have hhmem : ∀ p, p ∈ h ↔ ∃ x ∈ a, ∃ n ∈ c, ∃ y ∈ b,
      ZFSet.pair x y ∈ g ∧ p = ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y n) := by
    intro p
    simp only [h, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨x, hx, n, hn, y, hy, _, rfl⟩
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, ZFSet.pair_mem_prod.mpr ⟨hy, hn⟩⟩
  refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ w _ h₁ h₂ => ?_⟩
  · obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨y, hxy, hyuniq⟩ := hgj.1.2 x hx
    have hyb : y ∈ b := (ZFSet.pair_mem_prod.mp (hgj.1.1 hxy)).2
    refine ⟨ZFSet.pair y n, (hhmem _).mpr ⟨x, hx, n, hn, y, hyb, hxy, rfl⟩, fun w hw => ?_⟩
    obtain ⟨x', _, n', _, y', _, hx'y', hp⟩ := (hhmem _).mp hw
    obtain ⟨hxn, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxn
    rw [hyuniq y' hx'y']
  · obtain ⟨x₁, hx₁, n₁, _, y₁, hy₁, hg₁, hp₁⟩ := (hhmem _).mp h₁
    obtain ⟨x₂, hx₂, n₂, _, y₂, _, hg₂, hp₂⟩ := (hhmem _).mp h₂
    obtain ⟨rfl, hw₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨rfl, hw₂⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hw₁.symm.trans hw₂)
    rw [hgj.2 x₁ hx₁ x₂ hx₂ y₁ hy₁ hg₁ hg₂]

/-- Every infinite ordinal `α ∈ M` (`ω ⊆ α`) has a bijection with a limit ordinal `lam ∈ M`
(obtained by absorbing its finite tail into `ω`), hence satisfies `HasInjectionIn M (α × ω) α`. -/
theorem hasInjectionIn_infinite_ord_prod_omega {α : ZFSet.{u}}
    (hαM : α ∈ M) (hαOrd : ZFSet.IsOrdinal α) (hinf : ZFSet.omega ⊆ α) :
    HasInjectionIn M (ZFSet.prod α ZFSet.omega) α := by
  obtain ⟨lam, hlamZL, hlamα, k, hk, hαeq⟩ := exists_limit_add_finite hαOrd
  have hlamLim : IsLimitOrdinal lam := by
    rcases hlamZL with rfl | h
    · exfalso
      have hkeq : ordAdd ∅ k = k := by
        rw [ordAdd_eq_toZFSet ZFSet.isOrdinal_empty (isOrdinal_omega.mem hk),
          ZFSet.rank_empty, zero_add, (isOrdinal_omega.mem hk).toZFSet_rank_eq]
      have hka : k ∈ α := hinf hk
      rw [hkeq] at hαeq
      exact ZFSet.mem_irrefl k (hαeq ▸ hka)
    · exact h
  have hlamM : lam ∈ M := by
    rcases hlamα with h | rfl
    · exact TransitiveModel.trans hαM h
    · exact hαM
  have hlamSub : lam ⊆ α := by
    rcases hlamα with h | rfl
    · exact hαOrd.isTransitive _ h
    · exact fun _ hx => hx
  -- If `k = ∅`, then `α = lam` and we are done immediately!
  rcases eq_or_ne k ∅ with rfl | hk0
  · rw [ordAdd_empty hlamLim.1] at hαeq
    rw [hαeq]
    exact hasInjectionIn_limit_prod_omega hlamM hlamLim
  · -- Otherwise build a bijection `α ↔ lam` (or just an injection `α ↪ lam` and `lam ⊆ α`)!
    -- Wait: we only need an injection `α ↪ lam`! Then `α × ω ↪ lam × ω ↪ lam ⊆ α`!
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hOA := definable3_ordAdd (M := M)
    have hkM : k ∈ M := hTrans hW hk
    have hWSub : ZFSet.omega ⊆ lam := by
      -- Since `lam` is a limit ordinal, `ω ⊆ lam`!
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      clear hx
      induction n with
      | zero =>
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamLim.1 with h | h | h
        · exact h
        · exact (hlamLim.2.1 h.symm).elim
        · exact (ZFSet.notMem_empty _ h).elim
      | succ n ih => exact hlamLim.2.2 _ ih
    -- Map `x ∈ α` into `lam`:
    --   if `x ∈ ω`, send `x ↦ ordAdd k x ∈ ω ⊆ lam`
    --   if `x ∈ lam \ ω`, send `x ↦ x ∈ lam`
    --   if `x = ordAdd lam j` for `j ∈ k`, send `x ↦ j ∈ ω ⊆ lam`!
    let g := ZFSet.sep (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) (ZFSet.prod α lam)
    have hgM : g ∈ M := by
      have hP : Definable1 M (fun p => ∃ x ∈ α, ∃ y ∈ lam, p = ZFSet.pair x y ∧
          ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
           (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
           (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y))) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans hlamM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
              (((Delta0Pred.mem_const hW 1).toDefinable.and
                ((hOA.spec hkM).reindex (fun | 0 => 1 | 1 => 0 | n => n))).or
                ((((Delta0Pred.mem_const hlamM 1).and
                    (Delta0Pred.mem_const hW 1).not).and
                    (Delta0Pred.eq hNe 0 1)).toDefinable.or
                  (((Delta0Pred.mem_const hlamM 1).not.and
                    (Delta0Pred.mem_const hkM 0)).toDefinable.and
                    ((hOA.spec hlamM).reindex (fun | 0 => 0 | 1 => 1 | n => n)))))))).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
      exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hαM hlamM)
    have hmem : ∀ x y, ZFSet.pair x y ∈ g ↔ x ∈ α ∧ y ∈ lam ∧
        ((x ∈ ZFSet.omega ∧ y = ordAdd k x) ∨
         (x ∈ lam ∧ x ∉ ZFSet.omega ∧ y = x) ∨
         (x ∉ lam ∧ y ∈ k ∧ x = ordAdd lam y)) := by
      intro x y
      simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
      constructor
      · rintro ⟨⟨hx, hy⟩, x', _, y', _, hpair, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨hx, hy, h⟩
      · rintro ⟨hx, hy, h⟩
        exact ⟨⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hgj : IsInjection α lam g := by
      have hfunc : ZFSet.IsFunc α lam g := by
        refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
        by_cases hxw : x ∈ ZFSet.omega
        · have hyw : ordAdd k x ∈ ZFSet.omega := by
            obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
            obtain ⟨b, rfl⟩ := mem_omega_iff.mp hxw
            rw [ordAdd_zfNat]; exact zfNat_mem_omega _
          refine ⟨ordAdd k x, (hmem _ _).mpr ⟨hx, hWSub hyw, Or.inl ⟨hxw, rfl⟩⟩, fun y hy => ?_⟩
          obtain ⟨_, _, ⟨_, rfl⟩ | ⟨_, hnw, _⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
          · rfl
          · exact (hnw hxw).elim
          · exact (hnl (hWSub hxw)).elim
        · by_cases hxl : x ∈ lam
          · refine ⟨x, (hmem _ _).mpr ⟨hx, hxl, Or.inr (Or.inl ⟨hxl, hxw, rfl⟩)⟩, fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨_, _, rfl⟩ | ⟨hnl, _, _⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · rfl
            · exact (hnl hxl).elim
          · -- `x ∈ α = ordAdd lam k` and `x ∉ lam`, so `x = ordAdd lam j` for a unique `j ∈ k`!
            have hxOrd := hαOrd.mem hx
            have hle : lam.rank ≤ x.rank := by
              rcases ZFSet.IsOrdinal.mem_trichotomous hxOrd hlamLim.1 with h | rfl | h
              · exact (hxl h).elim
              · exact le_rfl
              · exact le_of_lt (ZFSet.rank_lt_of_mem h)
            let d := x.rank - lam.rank
            have hxd : lam.rank + d = x.rank := Ordinal.add_sub_cancel_of_le hle
            have hdk : d < k.rank := by
              have hxlt : x.rank < lam.rank + k.rank := by
                have := ZFSet.rank_lt_of_mem (hαeq ▸ hx)
                rwa [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hk),
                  Ordinal.rank_toZFSet] at this
              by_contra h
              exact not_lt_of_ge (hxd ▸ (add_le_add_iff_left lam.rank).mpr (le_of_not_gt h)) hxlt
            have hjk : d.toZFSet ∈ k := by
              rw [← (isOrdinal_omega.mem hk).toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
              exact ⟨d, hdk, rfl⟩
            have hjw : d.toZFSet ∈ ZFSet.omega := isOrdinal_omega.isTransitive.mem_trans hjk hk
            have hxeq : x = ordAdd lam d.toZFSet := by
              rw [ordAdd_eq_toZFSet hlamLim.1 (isOrdinal_omega.mem hjw),
                Ordinal.rank_toZFSet, hxd, hxOrd.toZFSet_rank_eq]
            refine ⟨d.toZFSet, (hmem _ _).mpr ⟨hx, hWSub hjw, Or.inr (Or.inr ⟨hxl, hjk, hxeq⟩)⟩,
              fun y hy => ?_⟩
            obtain ⟨_, _, ⟨hw, _⟩ | ⟨hl, _, _⟩ | ⟨_, hyk, hyeq⟩⟩ := (hmem _ _).mp hy
            · exact (hxw hw).elim
            · exact (hxl hl).elim
            · exact ordAdd_right_inj hlamLim.1
                (isOrdinal_omega.mem (isOrdinal_omega.isTransitive.mem_trans hyk hk))
                (isOrdinal_omega.mem hjw) (hyeq.symm.trans hxeq)
      refine ⟨hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
      obtain ⟨_, _, ⟨hw₁, rfl⟩ | ⟨hl₁, hnw₁, rfl⟩ | ⟨hnl₁, hyk₁, hx₁⟩⟩ := (hmem _ _).mp h₁ <;>
        obtain ⟨_, _, ⟨hw₂, hy₂⟩ | ⟨hl₂, hnw₂, hy₂⟩ | ⟨hnl₂, hyk₂, hx₂⟩⟩ := (hmem _ _).mp h₂
      · exact ordAdd_right_inj (isOrdinal_omega.mem hk)
          (isOrdinal_omega.mem hw₁) (isOrdinal_omega.mem hw₂) hy₂
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hy₂
        exact hnw₂ (hy₂ ▸ zfNat_mem_omega _)
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₁
        rw [ordAdd_zfNat] at hyk₂
        have := zfNat_mem_iff.mp hyk₂; omega
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        exact hnw₁ (hy₂.symm ▸ zfNat_mem_omega _)
      · exact hy₂
      · exact (hnw₁ (isOrdinal_omega.isTransitive.mem_trans hyk₂ hk)).elim
      · exfalso
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp hk
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp hw₂
        rw [ordAdd_zfNat] at hy₂
        have := zfNat_mem_iff.mp (hy₂ ▸ hyk₁); omega
      · exact (hnw₂ (hy₂.symm ▸ isOrdinal_omega.isTransitive.mem_trans hyk₁ hk)).elim
      · rw [hx₁, hx₂]
    -- Now compose `α × ω ↪ lam × ω ↪ lam ↪ α`!
    exact hasInjectionIn_trans (TransitiveModel.prod_mem hαM hW)
      (TransitiveModel.prod_mem hlamM hW) hαM
      (hasInjectionIn_prod_right hαM hlamM hW ⟨g, hgM, hgj⟩)
      (hasInjectionIn_trans (TransitiveModel.prod_mem hlamM hW) hlamM hαM
        (hasInjectionIn_limit_prod_omega hlamM hlamLim)
        (hasInjectionIn_of_subset hlamM hlamSub))

end TopologyByExample.Forcing
