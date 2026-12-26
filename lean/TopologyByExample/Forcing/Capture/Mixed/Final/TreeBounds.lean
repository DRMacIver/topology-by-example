/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.BoundsCore
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Uniform tree formula and ground cardinality bounds

Consolidates:
- `phiTree`, `realize_phiTree_iff`, `realize_phiTree_space_iff`,
- `pure_isRecord`, `exists_psiHor`, `exists_unbounded_psiHor`,
- `check_uniform`, `exists_ground_ord_sup_of_formula`,
- `exists_ground_hor_tc_bound`, `exists_ground_order_tc_bound`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset FormulaMeta

variable {M : CTM.{u}}

/-- `PureFormula` characterizing `IsBinarySouslinTreeIn` at `[ω, ω₁, zfNat 2, T]`. -/
theorem pfTree : PureFormula.{u} fun U ρ ↦
    (∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t) ∧
    (∃ t ∈ ρ 3, t = t) ∧
    (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
      ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
        (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s)) ∧
    (∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
      ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
        (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b)) ∧
    (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
      ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s) ∧
    (∀ A ∈ U, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
      ∃ f ∈ U, IsInjection A (ρ 0) f) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t :=
    PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.isFunc 0 4 1))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 3, t = t :=
    PureDelta0.bex 3 (PureDelta0.eq 0 0)
  have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
        ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
          (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s) :=
    PureDelta0.ball 3 (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.pair_mem 1 0 2)).imp
      (PureDelta0.bex 5 ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
          (PureDelta0.bex 2 (PureDelta0.bex 7 (PureDelta0.isPair 1 0 2))))).and
        (PureDelta0.ball 2 ((PureDelta0.bex 2 (PureDelta0.bex 7
          (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))
  have h4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
        ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
          (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b) :=
    (PureDelta0.ball 3 (PureDelta0.ball 3 (PureDelta0.ball 3 ((PureDelta0.isFunc 0 5 2).imp
      (PureDelta0.bex 6 ((PureDelta0.subset 3 0).and
        ((PureDelta0.bex 0 (PureDelta0.isPair 2 3 0)).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 4).or (PureDelta0.isPair 2 3 0)))))))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]; rfl
  have h5 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
        ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s :=
    (PureDelta0.ball 3 (PureDelta0.ball 2
      ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).imp
        (PureDelta0.bex 5 ((PureDelta0.isFunc 1 5 0).and (PureDelta0.subset 2 0)))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  have hInj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 1) (ρ 2) (ρ 0) :=
    ((PureDelta0.isFunc 1 2 0).and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
      ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ, IsInjection]
  have h6 : PureFormula.{u} fun U ρ ↦
      ∀ A ∈ U, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
        ∃ f ∈ U, IsInjection A (ρ 0) f :=
    PureFormula.all ((PureDelta0.subset 0 4).toPureFormula.imp
      ((PureDelta0.ball 0 (PureDelta0.ball 1
          ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))).toPureFormula.imp
        (PureFormula.ex hInj.toPureFormula)))
  exact ((h1.and (h2.and (h3.and (h4.and h5)))).toPureFormula.and h6).of_iff fun _ _ _ _ ↦ by
    simp only [and_assoc]

/-- Existential form of `pfTree` for choosing a canonical formula `phiTree`. -/
theorem exists_phiTree : ∃ φ : ZFFormula, ∀ (T : Set ZFSet.{u}), IsTransitiveClass T →
    ∀ (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ T) →
      (Realize T φ ρ ↔
        (∀ t ∈ ρ 3, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t) ∧
        (∃ t ∈ ρ 3, t = t) ∧
        (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∃ b ∈ ρ 2, ZFSet.pair β b ∈ t) →
          ∃ s ∈ ρ 3, (∀ p ∈ s, p ∈ t ∧ ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) ∧
            (∀ p ∈ t, (∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) → p ∈ s)) ∧
        (∀ t ∈ ρ 3, ∀ b ∈ ρ 2, ∀ α ∈ ρ 1, ZFSet.IsFunc α (ρ 2) t →
          ∃ s ∈ ρ 3, (∀ p ∈ t, p ∈ s) ∧ (∃ q ∈ s, q = ZFSet.pair α b) ∧
            (∀ q ∈ s, q ∈ t ∨ q = ZFSet.pair α b)) ∧
        (∀ t ∈ ρ 3, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ γ ∈ β, ∃ b ∈ ρ 2, p = ZFSet.pair γ b) →
          ∃ s ∈ ρ 3, ZFSet.IsFunc β (ρ 2) s ∧ t ⊆ s) ∧
        (∀ A ∈ T, A ⊆ ρ 3 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
          ∃ f ∈ T, IsInjection A (ρ 0) f)) :=
  let ⟨φ, hφ⟩ := pfTree.{u}; ⟨φ, hφ⟩

/-- `ZFFormula` characterizing `IsBinarySouslinTreeIn` at `[ω, ω₁, 2, T]`. -/
def phiTree.{v} : ZFFormula := exists_phiTree.{v}.choose

/-- Shared equivalence between the `pfTree` clauses and `IsBinarySouslinTreeIn` on a class `U`
closed under subsets of `T` and injections into `ω`. -/
private theorem phiTree_iff_of_closed {W U : Set ZFSet.{u}} [TransitiveModel W]
    (hUW : U ⊆ W) (hUtr : IsTransitiveClass U)
    {T : ZFSet.{u}} (h1U : aleph1In W ∈ U) (hωU : ZFSet.omega.{u} ∈ U)
    (h2U : zfNat.{u} 2 ∈ U) (h0U : (∅ : ZFSet.{u}) ∈ U) (hTU : T ∈ U)
    (hsub_in : ∀ A ∈ W, A ⊆ T → A ∈ U)
    (hinj_in : ∀ A f, A ⊆ T → f ∈ W → IsInjection A ZFSet.omega.{u} f → f ∈ U) :
    Realize U phiTree.{u} (envOfList [ZFSet.omega.{u}, aleph1In W, zfNat.{u} 2, T]) ↔
      IsBinarySouslinTreeIn W T := by
  have hspec := exists_phiTree.{u}.choose_spec U hUtr
    (envOfList [ZFSet.omega.{u}, aleph1In W, zfNat.{u} 2, T])
    (fun i ↦ by rcases i with _ | _ | _ | _ | _; exacts [hωU, h1U, h2U, hTU, h0U])
  rw [phiTree, hspec]
  simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ, IsBinarySouslinTreeIn]
  constructor
  · rintro ⟨c1, ⟨t₀, ht₀, -⟩, c3, c4, c5, c6⟩
    refine ⟨c1, fun he ↦ ZFSet.notMem_empty t₀ (he ▸ ht₀), fun t ht β hβ ↦ ?_,
      fun t ht b hb ↦ ?_, fun t ht β hβ hsub ↦ ?_, fun A hAW hAT hanti ↦ ?_⟩
    · obtain ⟨α, hα1, hf⟩ := c1 t ht
      have hβα : β ∈ α := dom_eq_of_isFunc hf ▸ hβ
      obtain ⟨b, hβb, -⟩ := hf.2 β hβα
      obtain ⟨s, hs, h1, h2⟩ := c3 t ht β (isOrdinal_aleph1In.mem_trans hβα hα1)
        ⟨b, (ZFSet.pair_mem_prod.mp (hf.1 hβb)).2, hβb⟩
      have hseq : s = ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ b ∈ zfNat 2, p = ZFSet.pair γ b) t :=
        ZFSet.ext fun p ↦ by
          rw [ZFSet.mem_sep]; exact ⟨h1 p, fun ⟨hp, he⟩ ↦ h2 p hp he⟩
      exact hseq ▸ hs
    · obtain ⟨α, hα1, hf⟩ := c1 t ht
      obtain ⟨s, hs, h1, ⟨q, hqs, hqe⟩, h3⟩ := c4 t ht b hb α hα1 hf
      have hseq : s = insert (ZFSet.pair (dom t) b) t := ZFSet.ext fun p ↦ by
        rw [ZFSet.mem_insert_iff, dom_eq_of_isFunc hf]
        exact ⟨fun hp ↦ (h3 p hp).symm,
          fun hp ↦ hp.elim (fun he ↦ he ▸ hqe ▸ hqs) (h1 p)⟩
      exact hseq ▸ hs
    · obtain ⟨α, _, hf⟩ := c1 t ht
      obtain ⟨s, hs, hsf, hts⟩ := c5 t ht β hβ fun p hp ↦ by
        obtain ⟨γ, hγ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
        exact ⟨γ, hsub (dom_eq_of_isFunc hf ▸ hγ), b, hb, rfl⟩
      exact ⟨s, hs, dom_eq_of_isFunc hsf, hts⟩
    · obtain ⟨f, hfU, hfi⟩ := c6 A (hsub_in A hAW hAT) hAT hanti
      exact ⟨f, hUW hfU, hfi⟩
  · rintro ⟨c1, c2, c3, c4, c5, c6⟩
    obtain ⟨t₀, ht₀⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left c2
    refine ⟨c1, ⟨t₀, ht₀, trivial⟩, fun t ht β _ ⟨b, _, hβb⟩ ↦
        ⟨_, c3 t ht β (mem_dom.mpr ⟨b, hβb⟩),
          fun _ h ↦ ZFSet.mem_sep.mp h, fun _ hp he ↦ ZFSet.mem_sep.mpr ⟨hp, he⟩⟩,
      fun t ht b hb α _ hf ↦ ⟨_, dom_eq_of_isFunc hf ▸ c4 t ht b hb,
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h,
        ⟨ZFSet.pair α b, ZFSet.mem_insert _ _, rfl⟩,
        fun _ h ↦ (ZFSet.mem_insert_iff.mp h).symm⟩,
      fun t ht β hβ hsub_p ↦ by
        obtain ⟨s, hs, hds, hts⟩ := c5 t ht β hβ fun γ hγ ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp hγ
          obtain ⟨γ', hγ', _, _, he⟩ := hsub_p _ hb
          exact (ZFSet.pair_inj.mp he).1 ▸ hγ'
        obtain ⟨α', _, hfs⟩ := c1 s hs
        exact ⟨s, hs, (dom_eq_of_isFunc hfs).symm.trans hds ▸ hfs, hts⟩,
      fun A hAU hAT hanti ↦ by
        obtain ⟨f, hfW, hfi⟩ := c6 A (hUW hAU) hAT hanti
        exact ⟨f, hinj_in A f hAT hfW hfi, hfi⟩⟩

/-- Exact equivalence between `Realize U phiTree [ω, ω₁, 2, T]` and `IsBinarySouslinTreeIn U T`. -/
theorem realize_phiTree_iff {U : Set ZFSet.{u}} [TransitiveModel U] {T : ZFSet.{u}}
    (hTU : T ∈ U) :
    Realize U phiTree.{u} (envOfList [ZFSet.omega.{u}, aleph1In U, zfNat.{u} 2, T]) ↔
      IsBinarySouslinTreeIn U T :=
  phiTree_iff_of_closed subset_rfl (fun _ _ a b ↦ TransitiveModel.trans a b)
    aleph1In_mem omega_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
    (empty_mem U) hTU (fun _ h _ ↦ h) (fun _ _ _ h _ ↦ h)

/-- Exact equivalence in `HThetaSpace W θ` containing `P(binPairs W)` and `P(binPairs W × ω)`. -/
theorem realize_phiTree_space_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ T : ZFSet.{u}}
    (hθ : HThetaSize W θ) (h1θ : aleph1In W ∈ θ)
    (hPT : powersetIn W (binPairs W) ∈ HThetaSpace W θ)
    (hPf : powersetIn W (ZFSet.prod (binPairs W) ZFSet.omega) ∈ HThetaSpace W θ)
    (hTH : T ∈ HThetaSpace W θ) (hTsub : T ⊆ binPairs W) :
    Realize { z | z ∈ HThetaSpace W θ } phiTree.{u}
        (envOfList [ZFSet.omega.{u}, aleph1In W, zfNat.{u} 2, T]) ↔
      IsBinarySouslinTreeIn W T :=
  have h1H := ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1 h1θ
  have hωH := hθ.down h1H omega_mem_aleph1In
  phiTree_iff_of_closed (fun _ hx ↦ hθ.sub hx) (fun _ _ a b ↦ hθ.down a b)
    h1H hωH (hθ.down hωH (zfNat_mem_omega 2)) (hθ.down hωH ZFSet.omega_zero) hTH
    (fun _ hAW hAT ↦ hθ.down hPT ((mem_powersetIn binPairs_mem).mpr
      ⟨hAW, fun _ hx ↦ hTsub (hAT hx)⟩))
    (fun _ _ hAT hfW hfi ↦ hθ.down hPf ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr
      ⟨hfW, fun _ hz ↦ by
        obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hTsub (hAT ha), hn⟩⟩))

/-- Unpack `(P, le, o)` from `triple P le o` via a bounded formula. -/
theorem pure_isRecord (r p l o : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ r = triple (ρ p) (ρ l) (ρ o) := by
  refine (PureDelta0.bex r (PureDelta0.bex 0
    ((PureDelta0.isPair (l + 2) (o + 2) 0).and (PureDelta0.isPair (p + 2) 0 (r + 2))))).of_iff
    fun ρ ↦ ?_
  simp only [triple]; exact ⟨fun ⟨_, _, _, _, h1, h2⟩ ↦ h1 ▸ h2,
    fun hr ↦ ⟨{ρ p, ZFSet.pair (ρ l) (ρ o)}, by rw [hr]; simp [ZFSet.pair],
      ZFSet.pair (ρ l) (ρ o), ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), rfl, hr⟩⟩

private theorem pairTestD0 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w := by
  have hv : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ZFSet.pair (ρ 5) (ρ 6)) (ρ 0) ∈ ρ 1 :=
    (PureDelta0.bex_pair_mem 1 ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff
      fun ρ ↦ ⟨fun ⟨_, _, h, e, e'⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at e e'; rwa [e, e'] at h,
        fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  exact .bex_ran 0 (hv.and (PureDelta0.mem 4 0))

/-- Uniform `ZFFormula` for `ForcesEq P p τ₁ τ₂` in any transitive model `V`. -/
theorem equality_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le → (Realize V φ ρ ↔ ForcesEq P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨φ, hφ⟩ := (pureDelta0_isForcesEqApprox.{u}.and pairTestD0).toPureFormula.ex
  refine ⟨φ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
  rw [hφ V (fun _ _ hu hv ↦ TransitiveModel.trans hu hv) _ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]
  refine ⟨fun ⟨F, _, hf, w, _, hw, hp⟩ ↦ ?_, fun hp ↦ ?_⟩
  · have ht := (isForcesEqApprox_iff_pureDelta0 P F).mpr hf
    exact (ht.mem_apply_iff (mem_dom.mpr ⟨_, hw⟩)).mp ((apply_eq_of_mem ht.1 hw).symm ▸ hp)
  · obtain ⟨F, hf, hv, hd⟩ := exists_forcesEqApprox_mem P (hρ 3) (hρ 4)
    have hw := pair_apply_mem hv.1 hd
    exact ⟨_, hf, (isForcesEqApprox_iff_pureDelta0 P F).mp hv, _,
      mem_ran.mpr ⟨_, hw⟩, hw, (hv.mem_apply_iff hd).mpr hp⟩

/-- Uniform `ZFFormula` for `ForcesMem P p τ₁ τ₂` in any transitive model `V`. -/
theorem membership_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le → (Realize V φ ρ ↔ ForcesMem P (ρ 2) (ρ 3) (ρ 4)) := by
  obtain ⟨ψ, hψ⟩ := equality_uniform.{u}
  have hr : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
  let shift : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  obtain ⟨φ, hφ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
    (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
      (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
        (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
          ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hr.reindex shift))))))))
  refine ⟨φ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
  rw [hφ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ]
  simp only [envCons_zero, envCons_succ, he, hl]; unfold ForcesMem
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hs ↦
      and_congr_right fun _ ↦ exists_congr fun z ↦ exists_congr fun t ↦
        and_congr_right fun hz ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hzu : z ∈ V := TransitiveModel.trans
    (TransitiveModel.trans (TransitiveModel.trans (hρ 4) hz)
      (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have htu : t ∈ V := TransitiveModel.trans
    (TransitiveModel.trans (TransitiveModel.trans (hρ 4) hz)
      (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
  exact hψ P _ (fun i ↦ by
    rw [Function.comp_apply]; rcases shift i with _ | _ | _ | _ | j
    exacts [htu, hzu, TransitiveModel.trans P.P_mem hs, TransitiveModel.trans P.P_mem hq, hρ j])
    he hl

/-- Uniform `ZFFormula` for `Forces P φ p ρ` in any transitive model `V`. -/
theorem forces_uniform (φ : ZFFormula) : ∃ ψ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) →
      ρ 0 = P.P → ρ 1 = P.le →
      (Realize V ψ ρ ↔ Forces P φ (ρ 2) (fun i ↦ ρ (i + 3))) := by
  induction φ with
  | eq i j =>
    obtain ⟨ψ, hψ⟩ := equality_uniform.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [realize_reindex, Forces]; exact hψ P _ (fun k ↦ hρ (f k)) he hl
  | mem i j =>
    obtain ⟨ψ, hψ⟩ := membership_uniform.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [realize_reindex, Forces]; exact hψ P _ (fun k ↦ hρ (f k)) he hl
  | and φ₁ φ₂ ih₁ ih₂ =>
    obtain ⟨a, ha⟩ := ih₁; obtain ⟨b, hb⟩ := ih₂
    exact ⟨a.and b, fun {V} _ P ρ hρ he hl ↦ by
      rw [realize_and, Forces, ha P ρ hρ he hl, hb P ρ hρ he hl]⟩
  | not φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    let f : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    let r : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (r.reindex f).not))
    refine ⟨χ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [hχ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ, Forces]
    simp only [envCons_zero, envCons_succ, he, hl]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ not_congr <| hψ P _ (fun k ↦ by
        rw [Function.comp_apply]; rcases f k with _ | j
        exacts [TransitiveModel.trans P.P_mem hq, hρ j]) he hl
  | ex φ ih =>
    obtain ⟨ψ, hψ⟩ := ih
    obtain ⟨φN, hφN⟩ := pureFormula_isName.{u}
    let f : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | n + 4 => n + 6
    let rn : PureFormula (fun T ρ ↦ Realize T φN ρ) := ⟨φN, fun _ _ _ _ ↦ Iff.rfl⟩
    let rψ : PureFormula (fun T ρ ↦ Realize T ψ ρ) := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩
    let g : ℕ → ℕ := fun | 0 => 3 | _ => 0
    obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          ((rn.reindex g).and (rψ.reindex f)).ex))))
    refine ⟨χ, fun {V} _ P ρ hρ he hl ↦ ?_⟩
    rw [hχ V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb) ρ hρ, Forces]
    simp only [envCons_zero, envCons_succ, he, hl]
    refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
      imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
        and_congr_right fun _ ↦ exists_congr fun τ ↦ and_congr_right fun hτ ↦ ?_
    have h1 := hφN V (fun _ _ ha hb ↦ TransitiveModel.trans ha hb)
      (fun k ↦ envCons τ (envCons r (envCons q ρ)) (g k)) (fun k ↦ by
        rcases g k with _ | _ | _ | j
        exacts [hτ, TransitiveModel.trans P.P_mem hr, TransitiveModel.trans P.P_mem hq, hρ j])
    have h2 := hψ P (fun k ↦ envCons τ (envCons r (envCons q ρ)) (f k)) (fun k ↦ by
      rcases f k with _ | _ | _ | j
      exacts [hτ, TransitiveModel.trans P.P_mem hr, TransitiveModel.trans P.P_mem hq, hρ j]) he hl
    have hc3 : (fun i ↦ envCons τ (envCons r (envCons q ρ)) (f (i + 3))) =
        envCons τ (fun i ↦ ρ (i + 3)) := funext fun i ↦ by cases i <;> rfl
    refine and_congr ?_ (by rwa [hc3] at h2)
    rw [show envCons τ (envCons r (envCons q ρ)) (g 0) = P.P from he,
      show envCons τ (envCons r (envCons q ρ)) (g 1) = τ from rfl] at h1
    exact h1.trans ⟨fun ⟨S, _, hx, hs⟩ ↦ IsNameSet.isName (fun _ ha _ hz ↦
        let ⟨σ, p, he', ht, hp⟩ := hs _ ha _ hz; ⟨σ, ht, p, hp, he'⟩) hx,
      fun hn ↦ let ⟨S, hs, hx, hv⟩ := IsName.exists_nameSet_mem P.P_mem hτ hn
        ⟨S, hs, hx, fun a ha z hz ↦ let ⟨σ, ht, p, hp, he'⟩ := hv a ha z hz; ⟨σ, p, he', ht, hp⟩⟩⟩

/-- Uniform `ZFFormula` asserting in `HThetaSpace W θ` that `ρ 3 = record Q` and `ρ 4` forces
`phiTree` at `[ρ 0, ρ 1, ρ 2, ρ 5]` over `(Q, HThetaSpace W θ)`. -/
theorem exists_psiHor :
    ∃ ψ : ZFFormula, ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
      (_hθ : HThetaSize W θ) (Q : ForcingPoset W) (q c₀ c₁ c₂ τ : ZFSet.{u}),
      Fits Q θ → q ∈ HThetaSpace W θ →
      c₀ ∈ HThetaSpace W θ → c₁ ∈ HThetaSpace W θ → c₂ ∈ HThetaSpace W θ →
      τ ∈ HThetaSpace W θ →
      (Realize (HThetaSpace W θ) ψ (envOfList [c₀, c₁, c₂, record Q, q, τ]) ↔
        ForcesInHTheta Q θ phiTree.{u} q (envOfList [c₀, c₁, c₂, τ])) := by
  obtain ⟨χ, hχ⟩ := Elementary.formula phiTree.{u}
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 6 2 1 0
  refine ⟨.ex (.ex (.ex (.and φRec (χ.reindex fun
    | 0 => 2 | 1 => 1 | 2 => 7 | 3 => 3 | 4 => 4 | 5 => 5 | 6 => 8 | _ => 9)))), ?_⟩
  intro W _ θ hθ Q q c₀ c₁ c₂ τ hQ hq hc₀ hc₁ hc₂ hτ
  have h1H := hθ.down hQ.points Q.one_mem_P
  have hrecH := pair_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega hQ.points
    (pair_mem_heredCardLtIn hθ.mem hθ.regular hθ.omega hQ.order h1H)
  have h0H := hθ.down (ordinal_mem_heredCardLtIn hθ.mem hθ.regular.1 hθ.omega) ZFSet.omega_zero
  have hm {p l o : ZFSet.{u}} (hp : p ∈ HThetaSpace W θ) (hl : l ∈ HThetaSpace W θ)
      (ho : o ∈ HThetaSpace W θ) (i : ℕ) :
      envCons o (envCons l (envCons p (envOfList [c₀, c₁, c₂, record Q, q, τ]))) i ∈
        HThetaSpace W θ := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [ho, hl, hp, hc₀, hc₁, hc₂, hrecH, hq, hτ, h0H]
  have hma (i : ℕ) : envOfList [c₀, c₁, c₂, τ] i ∈ HThetaSpace W θ := by
    rcases i with _ | _ | _ | _ | _; exacts [hc₀, hc₁, hc₂, hτ, h0H]
  have hce : envCons Q.one (envCons Q.le (envCons Q.P (envOfList [c₀, c₁, c₂, record Q, q, τ]))) ∘
      (fun | 0 => 2 | 1 => 1 | 2 => 7 | 3 => 3 | 4 => 4 | 5 => 5 | 6 => 8 | _ => 9) =
      args Q q (envOfList [c₀, c₁, c₂, τ]) := funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> rfl
  exact ⟨fun ⟨_, hpH, _, hlH, _, hoH, htr, hχR⟩ ↦ by
      have htr' := (hRec (HThetaSpace W θ) (fun _ _ a b ↦ hθ.down a b) _ (hm hpH hlH hoH)).mp htr
      obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp htr'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
      rw [realize_reindex, hce] at hχR; exact (hχ Q hQ hq hma).mp hχR,
    fun hF ↦ ⟨Q.P, hQ.points, Q.le, hQ.order, Q.one, h1H,
      (hRec (HThetaSpace W θ) (fun _ _ a b ↦ hθ.down a b) _ (hm hQ.points hQ.order h1H)).mpr rfl,
      by rw [realize_reindex, hce]; exact (hχ Q hQ hq hma).mpr hF⟩⟩

/-- Uniform `ZFFormula` asserting in `W` that `ρ 0 = record Q`, `ρ 5` is a `Q`-name, and `ρ 1`
forces `phiTree` at `[ρ 2, ρ 3, ρ 4, ρ 5]` over `(Q, W)`. -/
theorem exists_unbounded_psiHor :
    ∃ ψ : ZFFormula, ∀ {W : Set ZFSet.{u}} [TransitiveModel W] (Q : ForcingPoset W)
      {r c₀ c₁ c₂ τ : ZFSet.{u}}, r ∈ W → c₀ ∈ W → c₁ ∈ W → c₂ ∈ W → τ ∈ W →
      (Realize W ψ (envOfList [record Q, r, c₀, c₁, c₂, τ]) ↔
        IsName Q.P τ ∧ Forces Q phiTree.{u} r (envOfList [c₀, c₁, c₂, τ])) := by
  obtain ⟨χ, hχ⟩ := forces_uniform phiTree.{u}
  obtain ⟨φN, hφN⟩ := pureFormula_isName.{u}
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 3 2 1 0
  refine ⟨.ex (.ex (.ex (.and φRec (.and (φN.reindex fun | 0 => 2 | _ => 8)
    (χ.reindex fun | 0 => 2 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9))))),
    ?_⟩
  intro W _ Q r c₀ c₁ c₂ τ hr hc₀ hc₁ hc₂ hτ
  have h1W := TransitiveModel.trans Q.P_mem Q.one_mem_P
  have hrecW := record_mem Q; have h0W := empty_mem W
  have hm {p l o : ZFSet.{u}} (hp : p ∈ W) (hl : l ∈ W) (ho : o ∈ W) (i : ℕ) :
      envCons o (envCons l (envCons p (envOfList [record Q, r, c₀, c₁, c₂, τ]))) i ∈ W := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _
    exacts [ho, hl, hp, hrecW, hr, hc₀, hc₁, hc₂, hτ, h0W]
  have hce : envCons Q.one (envCons Q.le (envCons Q.P (envOfList [record Q, r, c₀, c₁, c₂, τ]))) ∘
      (fun | 0 => 2 | 1 => 1 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9) =
      envCons Q.P (envCons Q.le (envCons r (envOfList [c₀, c₁, c₂, τ]))) := funext fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ <;> simp [envOfList]
  have hcN : envCons Q.one (envCons Q.le (envCons Q.P (envOfList [record Q, r, c₀, c₁, c₂, τ]))) ∘
      (fun | 0 => 2 | _ => 8) = fun | 0 => Q.P | _ => τ := funext fun i ↦ by cases i <;> rfl
  have hmχ (i : ℕ) : envCons Q.P (envCons Q.le (envCons r (envOfList [c₀, c₁, c₂, τ]))) i ∈ W :=
    match i with
    | 0 => Q.P_mem | 1 => Q.le_mem | 2 => hr | 3 => hc₀ | 4 => hc₁ | 5 => hc₂ | 6 => hτ
    | _ + 7 => by simpa [envCons, envOfList] using h0W
  have hsh : (fun i ↦ envCons Q.P (envCons Q.le (envCons r
      (envOfList [c₀, c₁, c₂, τ]))) (i + 3)) =
      envOfList [c₀, c₁, c₂, τ] := funext fun i ↦ by rcases i with _ | _ | _ | _ | _ <;> rfl
  have hN_iff : Realize W φN (fun | 0 => Q.P | _ => τ) ↔ IsName Q.P τ := by
    rw [hφN W (fun _ _ a b ↦ TransitiveModel.trans a b) _ (fun i ↦ by
      cases i <;> [exact Q.P_mem; exact hτ])]
    exact ⟨fun ⟨S, _, hx, hs⟩ ↦ IsNameSet.isName (fun a ha z hz ↦
        let ⟨σ, p, he, ht, hp⟩ := hs _ ha _ hz; ⟨σ, ht, p, hp, he⟩) hx,
      fun hn ↦ let ⟨S, hs, hx, hv⟩ := IsName.exists_nameSet_mem Q.P_mem hτ hn
        ⟨S, hs, hx, fun a ha z hz ↦ let ⟨σ, ht, p, hp, he⟩ := hv a ha z hz; ⟨σ, p, he, ht, hp⟩⟩⟩
  exact ⟨fun ⟨_, hp, _, hl, _, ho, htr, hRN, hR⟩ ↦ by
      have htr' := (hRec W (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm hp hl ho)).mp htr
      obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp htr'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
      rw [realize_reindex, hcN] at hRN; rw [realize_reindex, hce] at hR
      have hF := (hχ Q _ hmχ rfl rfl).mp hR; exact ⟨hN_iff.mp hRN, by rwa [hsh] at hF⟩,
    fun ⟨hN, hF⟩ ↦ ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, h1W,
      (hRec W (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm Q.P_mem Q.le_mem h1W)).mpr rfl,
      by rw [realize_reindex, hcN]; exact hN_iff.mpr hN,
      by rw [realize_reindex, hce]; exact (hχ Q _ hmχ rfl rfl).mpr (by rwa [hsh])⟩⟩

/-- Uniform `ZFFormula` for `ρ 0 = check (ρ 1) (ρ 2)` in any transitive model `V`. -/
theorem check_uniform : ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V]
    (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → (Realize V φ ρ ↔ ρ 0 = check (ρ 1) (ρ 2)) := by
  obtain ⟨φ, hφ⟩ := pureFormula_isCheck.{u}.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
  refine ⟨φ, fun {V} _ ρ hρ ↦ ?_⟩
  rw [hφ V (fun _ _ a b ↦ TransitiveModel.trans a b) ρ hρ]
  refine ⟨fun ⟨f, _, hf, hv, hu⟩ ↦ (apply_eq_of_mem hf.1 hu).symm.trans (hf.apply_eq hv),
    fun he ↦ ?_⟩
  obtain ⟨θ, hθV, hθReg, hθ1, hpairH⟩ :=
    exists_regular_uncountable_cardinal_with (M := V) (pair_mem (hρ 1) (hρ 2))
  have hH := heredCardLtIn_isTransitive hθV hθReg.1
  obtain ⟨f, hfH, hfv, hfu⟩ := exists_checkApprox_mem_heredCardLtIn hθV hθReg
    (hθReg.1.1.mem_trans omega_mem_aleph1In hθ1)
    (hH _ (hH _ hpairH (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl))
    (hH _ (hH _ hpairH (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)))
  exact ⟨f, ((mem_heredCardLtIn hθV hθReg.1).mp hfH).1, hfv, hfu.1,
    by simpa only [Function.comp_apply, he] using hfu.2⟩

/-- Any ordinal uniquely defined by `φ` in every `P`-generic extension of `V` from a single
`P`-name `τ` is uniformly bounded below a single ordinal `γ ∈ V`. -/
theorem exists_ground_ord_sup_of_formula (V : CTM.{u}) (P : ForcingPoset V.carrier)
    (φ : ZFFormula) {τ : ZFSet.{u}} (hτV : τ ∈ V.carrier) (hτN : IsName P.P τ)
    (huniq : ∀ G (hG : IsGeneric P G), ∃ α ∈ (V.extend P hG).carrier, α.IsOrdinal ∧
      Realize (V.extend P hG).carrier φ (envOfList [α, val G τ]) ∧
      ∀ β ∈ (V.extend P hG).carrier, β.IsOrdinal →
        Realize (V.extend P hG).carrier φ (envOfList [β, val G τ]) → β = α) :
    ∃ γ ∈ V.carrier, γ.IsOrdinal ∧
      ∀ G (hG : IsGeneric P G), ∀ α ∈ (V.extend P hG).carrier, α.IsOrdinal →
        Realize (V.extend P hG).carrier φ (envOfList [α, val G τ]) → α ∈ γ := by
  let : TransitiveModel V.carrier := V.model
  have hF3 : Definable3 V.carrier fun p a b ↦ Forces P φ p (envOfList [a, b]) := by
    obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces P φ
    have e := empty_mem V.carrier
    refine ⟨ψ.reindex fun n ↦
      if n = 0 then 0 else if n = 2 then 2 else if n = 4 then 4
      else if n % 2 = 0 then 1 else 2 * (2 * (n / 2) + 1) + 1,
      interleave (fun _ ↦ (∅ : ZFSet.{u})) σ, interleave_mem (fun _ ↦ e) hσ, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    have hcomp : interleave ρ (interleave (fun _ ↦ (∅ : ZFSet.{u})) σ) ∘
        (fun n ↦ if n = 0 then 0 else if n = 2 then 2 else if n = 4 then 4
          else if n % 2 = 0 then 1 else 2 * (2 * (n / 2) + 1) + 1) =
        interleave (envCons (ρ 0) (envOfList [ρ 1, ρ 2])) σ := by
      funext n; rcases n with _ | _ | _ | _ | _ | k
      · rfl
      · simp [interleave]
      · rfl
      · simp [interleave]
      · rfl
      · by_cases he : (k + 5) % 2 = 0
        · simp only [Function.comp_apply, show k + 5 ≠ 0 by omega, show k + 5 ≠ 2 by omega,
            show k + 5 ≠ 4 by omega, he, ↓reduceIte, interleave, envCons, envOfList]
          rcases hd : (k + 5) / 2 with _ | _ | _ | _
          · omega
          · omega
          · omega
          · simp [List.getD]
        · simp only [Function.comp_apply, show k + 5 ≠ 0 by omega, show k + 5 ≠ 2 by omega,
            show k + 5 ≠ 4 by omega, he, ↓reduceIte, interleave]
          simp [show (2 * (2 * ((k + 5) / 2) + 1) + 1) / 2 = 2 * ((k + 5) / 2) + 1 by omega,
            show (2 * (2 * ((k + 5) / 2) + 1) + 1) % 2 = 1 by omega,
            show (2 * ((k + 5) / 2) + 1) / 2 = (k + 5) / 2 by omega]
    rw [hcomp]
    exact hψ (envCons (ρ 0) (envOfList [ρ 1, ρ 2])) fun i ↦ match i with
      | 0 => hρ 0 | 1 => hρ 1 | 2 => hρ 2 | _ + 3 => empty_mem V.carrier
  have hF_def : Definable2 V.carrier fun p α ↦
      α.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α, τ]) := by
    have hCk := definable2_check P.one_mem
    have hOrd := (definable1_isOrdinal (V := V.carrier)).reindex (fun _ ↦ 1)
    have hEx : Definable2 V.carrier fun p α ↦
        ∃ a ∈ V.carrier, a = check P.one α ∧ Forces P φ p (envOfList [a, τ]) := by
      have h1 : DefinablePred V.carrier fun η ↦ η 0 = check P.one (η 2) :=
        (hCk.reindex (fun | 0 => 2 | _ => 0)).of_iff fun _ _ ↦ by simp
      have h2 : DefinablePred V.carrier fun η ↦ Forces P φ (η 1) (envOfList [η 0, τ]) :=
        ((hF3.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec hτV).of_iff fun _ _ ↦ by
          simp [envCons]
      exact (DefinablePred.ex (h1.and h2)).of_iff fun _ _ ↦ by simp [envCons]
    exact (hOrd.and hEx).of_iff fun η hη ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, ha, hF⟩ ↦ ha ▸ hF, fun hF ↦ ⟨_, check_mem P.one_mem (hη 1), rfl, hF⟩⟩
  have hargs (α : ZFSet.{u}) (hα : α ∈ V.carrier) :=
    (⟨fun i ↦ by
        rcases i with _ | _ | _ <;> simp [envOfList, check_mem P.one_mem hα, hτV, empty_mem],
      fun i ↦ by
        rcases i with _ | _ | _ <;> simp [envOfList, isName_check P.one_mem_P, hτN, isName_empty]⟩ :
      (∀ i, envOfList [check P.one α, τ] i ∈ V.carrier) ∧
      (∀ i, IsName P.P (envOfList [check P.one α, τ] i)))
  have hval (G : Set ZFSet.{u}) (hG : IsGeneric P G) (α : ZFSet.{u}) :
      val G ∘ envOfList [check P.one α, τ] = envOfList [α, val G τ] :=
    funext fun i ↦ by rcases i with _ | _ | _ <;> simp [envOfList, val_check hG.one_mem, val_empty]
  have hR_def : Definable2 V.carrier fun p α ↦
      (p ∈ P.P ∧ α.IsOrdinal ∧ Forces P φ p (envOfList [check P.one α, τ])) ∨
      ((¬ ∃ β ∈ V.carrier, β.IsOrdinal ∧ Forces P φ p (envOfList [check P.one β, τ])) ∧
        α = ∅) := by have := P.P_mem; zfdef [hF_def]
  obtain ⟨A, hAV, hAiff⟩ := replacement_of_definable hR_def P.P_mem fun p hp ↦ by
    by_cases hex : ∃ β ∈ V.carrier, β.IsOrdinal ∧ Forces P φ p (envOfList [check P.one β, τ])
    · obtain ⟨β, hβV, hβO, hβF⟩ := hex
      refine ⟨β, ⟨hβV, .inl ⟨hp, hβO, hβF⟩⟩, fun α ⟨hαV, hα⟩ ↦ ?_⟩
      rcases hα with ⟨_, hαO, hαF⟩ | ⟨hno, _⟩
      · obtain ⟨G, hG, hpG⟩ := exists_generic V P hp
        obtain ⟨α₀, -, -, -, huniq₀⟩ := huniq G hG
        have r₁ := (truth_lemma hG φ (hargs α hαV).1 (hargs α hαV).2).mpr ⟨p, hpG, hαF⟩
        have r₂ := (truth_lemma hG φ (hargs β hβV).1 (hargs β hβV).2).mpr ⟨p, hpG, hβF⟩
        rw [hval G hG] at r₁ r₂
        exact (huniq₀ α (subset_genericExtension P hG.one_mem hαV) hαO r₁).trans
          (huniq₀ β (subset_genericExtension P hG.one_mem hβV) hβO r₂).symm
      · exact (hno ⟨β, hβV, hβO, hβF⟩).elim
    · exact ⟨∅, ⟨empty_mem _, .inr ⟨hex, rfl⟩⟩, fun _ ⟨hαV, hα⟩ ↦
        hα.elim (fun ⟨_, h⟩ ↦ (hex ⟨_, hαV, h⟩).elim) And.right⟩
  have hAO : ∀ α ∈ A, α.IsOrdinal := fun α hα ↦ by
    obtain ⟨_, _, _, hR⟩ := (hAiff α).mp hα
    exact hR.elim (fun h ↦ h.2.1) (fun h ↦ h.2 ▸ ZFSet.isOrdinal_empty)
  have hSUO : (ZFSet.sUnion A).IsOrdinal := ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
    ⟨fun _ hx _ hy ↦ let ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      ZFSet.mem_sUnion.mpr ⟨α, hαA, (hAO α hαA).isTransitive _ hxα hy⟩,
     fun _ hx _ hy _ hz ↦ let ⟨α, hαA, hxα⟩ := ZFSet.mem_sUnion.mp hx
      ((hAO α hαA).mem hxα).isTransitive _ hy hz⟩
  refine ⟨insert (ZFSet.sUnion A) (ZFSet.sUnion A), insert_mem (sUnion_mem hAV) (sUnion_mem hAV),
    ZFSet.isOrdinal_succ hSUO, fun G hG α hαE hαO hreal ↦ ?_⟩
  have hαV := ord_mem_ground V P hG hαE hαO
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φ (hargs α hαV).1 (hargs α hαV).2).mp
    (by rwa [hval G hG])
  have hsub : α ⊆ ZFSet.sUnion A := fun _ hz ↦ ZFSet.mem_sUnion.mpr
    ⟨α, (hAiff α).mpr ⟨hαV, p, hG.subset hpG, .inl ⟨hG.subset hpG, hαO, hpF⟩⟩, hz⟩
  rcases (hαO.subset_iff_eq_or_mem hSUO).mp hsub with heq | hlt
  · exact heq ▸ ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ hlt

/-- A `ZFFormula` characterizing `ρ 0 = cardIn V (tc P.P)` given `ρ 1 = record P`. -/
theorem exists_phiCardInRecordTc :
    ∃ φ : ZFFormula, ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)
      (ρ : ℕ → ZFSet.{u}), (∀ i, ρ i ∈ V) → ρ 1 = record P →
      (Realize V φ ρ ↔ (ρ 0).IsOrdinal ∧ ρ 0 = cardIn V (tc P.P)) := by
  obtain ⟨φRec, -, hRec⟩ := pure_isRecord 4 2 1 0
  have hOrd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ (ρ 0).IsOrdinal :=
    ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
      (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))).of_iff
      fun _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm
  have hInj : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ 1) (ρ 3) (ρ 0) :=
    ((PureDelta0.isFunc 1 3 0).and (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))).of_iff fun _ ↦ Iff.rfl
  obtain ⟨φO, -, hO⟩ := hOrd; obtain ⟨φI, -, hI⟩ := hInj
  let φH : ZFFormula :=
    .ex (.and (.not (.ex (.and (.mem 0 2) (.not (.mem 0 1)))))
      (.and (.not (.ex (.and (.mem 0 1) (.ex (.and (.mem 0 1) (.not (.mem 0 2))))))) (.ex φI)))
  let φCard : ZFFormula :=
    .and φO (.and (φH.reindex fun | 0 => 1 | _ => 0)
      (.not (.ex (.and (.mem 0 1) (φH.reindex fun | 0 => 2 | _ => 0)))))
  refine ⟨.ex (.ex (.ex (.and φRec (φCard.reindex fun | 0 => 3 | _ => 2)))), ?_⟩
  have hH_iff {V : Set ZFSet.{u}} [TransitiveModel V] {X α : ZFSet.{u}}
      (hXV : X ∈ V) (hαV : α ∈ V) :
      Realize V φH (envCons X (fun _ ↦ α)) ↔ HasInjectionIn V (tc X) α := by
    have h1 : Realize V φH (envCons X (fun _ ↦ α)) ↔
        ∃ t ∈ V, X ⊆ t ∧ (∀ x ∈ t, ∀ y ∈ x, y ∈ t) ∧ HasInjectionIn V t α :=
      ⟨fun ⟨t, htV, hs, ht, f, hfV, hf⟩ ↦
        ⟨t, htV, fun x hx ↦ by by_contra hn; exact hs ⟨x, TransitiveModel.trans hXV hx, hx, hn⟩,
         fun x hx y hy ↦ by
           by_contra hn
           exact ht ⟨x, TransitiveModel.trans htV hx, hx, y,
             TransitiveModel.trans (TransitiveModel.trans htV hx) hy, hy, hn⟩,
         f, hfV, (hI V (fun _ _ a b ↦ TransitiveModel.trans a b)
           (envCons f (envCons t (envCons X (fun _ ↦ α))))
           (fun i ↦ by rcases i with _ | _ | _ | _; exacts [hfV, htV, hXV, hαV])).mp hf⟩,
       fun ⟨t, htV, hs, ht, f, hfV, hf⟩ ↦
        ⟨t, htV, fun ⟨_, _, hx, hn⟩ ↦ hn (hs hx), fun ⟨_, _, hx, _, _, hy, hn⟩ ↦ hn (ht _ hx _ hy),
         f, hfV, (hI V (fun _ _ a b ↦ TransitiveModel.trans a b)
           (envCons f (envCons t (envCons X (fun _ ↦ α))))
           (fun i ↦ by rcases i with _ | _ | _ | _; exacts [hfV, htV, hXV, hαV])).mpr hf⟩⟩
    rw [h1]
    exact ⟨fun ⟨t, htV, hs, ht, hi⟩ ↦ hasInjectionIn_trans (tc_mem hXV) htV hαV
        (hasInjectionIn_of_subset (tc_mem hXV) (tc_subset_of_isTransitive hs ht)) hi,
      fun hi ↦ ⟨tc X, tc_mem hXV, subset_tc X,
        fun _ hx _ hy ↦ tc_mem_trans hx (subset_tc _ hy), hi⟩⟩
  intro V _ P ρ hρ hrec
  have hcard_iff {α : ZFSet.{u}} (hαV : α ∈ V) :
      Realize V φCard (envCons α (fun _ ↦ P.P)) ↔ α.IsOrdinal ∧ α = cardIn V (tc P.P) := by
    have htcV := tc_mem P.P_mem
    have hmain : Realize V φCard (envCons α (fun _ ↦ P.P)) ↔
        α.IsOrdinal ∧ HasInjectionIn V (tc P.P) α ∧
        ∀ β ∈ α, ¬ HasInjectionIn V (tc P.P) β := by
      have hc1 : envCons α (fun _ ↦ P.P) ∘ (fun | 0 => 1 | _ => 0) = envCons P.P (fun _ ↦ α) :=
        funext fun i ↦ by cases i <;> rfl
      refine ⟨fun ⟨ho, hh, hm⟩ ↦ ⟨(hO V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (fun i ↦ by cases i <;> [exact hαV; exact P.P_mem])).mp ho,
          (hH_iff P.P_mem hαV).mp (by rwa [realize_reindex, hc1] at hh),
          fun β hβ hi ↦ hm ⟨β, TransitiveModel.trans hαV hβ, hβ, by
            rw [realize_reindex, show envCons β (envCons α (fun _ ↦ P.P)) ∘
              (fun | 0 => 2 | _ => 0) = envCons P.P (fun _ ↦ β) from funext fun i ↦ by
                cases i <;> rfl]
            exact (hH_iff P.P_mem (TransitiveModel.trans hαV hβ)).mpr hi⟩⟩,
        fun ⟨ho, hh, hm⟩ ↦ ⟨(hO V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (fun i ↦ by cases i <;> [exact hαV; exact P.P_mem])).mpr ho,
          by rw [realize_reindex, hc1]; exact (hH_iff P.P_mem hαV).mpr hh,
          fun ⟨β, hβV, hβ, hb⟩ ↦ by
            rw [realize_reindex, show envCons β (envCons α (fun _ ↦ P.P)) ∘
              (fun | 0 => 2 | _ => 0) = envCons P.P (fun _ ↦ β) from funext fun i ↦ by
                cases i <;> rfl] at hb
            exact hm β hβ ((hH_iff P.P_mem hβV).mp hb)⟩⟩
    rw [hmain]
    exact ⟨fun ⟨ho, hh, hm⟩ ↦ ⟨ho, by
        rcases (isOrdinal_cardIn htcV).subset_iff_eq_or_mem ho |>.mp
            (cardIn_le_of_hasInjectionIn htcV hαV ho hh) with heq | hlt
        · exact heq.symm
        · exact (hm _ hlt (hasInjectionIn_cardIn htcV)).elim⟩,
      fun ⟨ho, heq⟩ ↦ heq ▸ ⟨isOrdinal_cardIn htcV, hasInjectionIn_cardIn htcV, fun β hβ hi ↦
        ZFSet.mem_irrefl β (cardIn_le_of_hasInjectionIn htcV
          (TransitiveModel.trans (cardIn_mem htcV) hβ) ((isOrdinal_cardIn htcV).mem hβ) hi hβ)⟩⟩
  exact ⟨fun ⟨p, hpV, l, hlV, o, hoV, hr, hc⟩ ↦ by
      have hr' := (hRec V (fun _ _ a b ↦ TransitiveModel.trans a b)
        (envCons o (envCons l (envCons p ρ)))
        (fun i ↦ by rcases i with _ | _ | _ | k; exacts [hoV, hlV, hpV, hρ k])).mp hr
      change ρ 1 = triple p l o at hr'; rw [hrec, record] at hr'
      obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp hr'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
      rw [realize_reindex, show envCons P.one (envCons P.le (envCons P.P ρ)) ∘
        (fun | 0 => 3 | _ => 2) = envCons (ρ 0) (fun _ ↦ P.P) from funext fun i ↦ by
          cases i <;> rfl] at hc
      exact (hcard_iff (hρ 0)).mp hc,
    fun h ↦ ⟨P.P, P.P_mem, P.le, P.le_mem, P.one, P.one_mem,
      (hRec V (fun _ _ a b ↦ TransitiveModel.trans a b)
        (envCons P.one (envCons P.le (envCons P.P ρ)))
        (fun i ↦ by rcases i with _ | _ | _ | k; exacts [P.one_mem, P.le_mem, P.P_mem, hρ k])).mpr
        hrec,
      by rw [realize_reindex, show envCons P.one (envCons P.le (envCons P.P ρ)) ∘
          (fun | 0 => 3 | _ => 2) = envCons (ρ 0) (fun _ ↦ P.P) from funext fun i ↦ by
            cases i <;> rfl]; exact (hcard_iff (hρ 0)).mpr h⟩⟩

/-- Uniform ground ordinal bounding `cardIn N (tc (L.hor hκδ).P)`. -/
theorem exists_ground_hor_tc_bound {hP : PowerBase M} (sd : SourceData hP) :
    ∃ γ ∈ M.carrier, γ.IsOrdinal ∧
      ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
        cardIn (M.extend _ hg).carrier (tc ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) ∈
          γ := by
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨E_name, ⟨hEM, hEN⟩, hEval⟩ := sd.toSource.horizontal
  let κ := aleph2In M.carrier; have hκM : κ ∈ M.carrier := aleph2In_mem
  let τ := opairName R.one E_name (check R.one κ)
  obtain ⟨φCard, hCard⟩ := exists_phiCardInRecordTc.{u}
  obtain ⟨φPair, -, hPair⟩ := PureDelta0.isPair 2 1 4
  obtain ⟨φAp, -, hAp⟩ := CapturePairing.apply_test.reindex fun | 0 => 2 | 1 => 1 | _ => 0
  let φ : ZFFormula := .ex (.ex (.ex (.and φPair (.and φAp (φCard.reindex fun | 0 => 3 | _ => 0)))))
  have hspec {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) {α E k : ZFSet.{u}}
      (hαV : α ∈ V) (hEV : E ∈ V) (hkV : k ∈ V) (heq : apply E k = record Q) :
      Realize V φ (envOfList [α, ZFSet.pair E k]) ↔ α.IsOrdinal ∧ α = cardIn V (tc Q.P) := by
    have hm {e k' r : ZFSet.{u}} (he : e ∈ V) (hk' : k' ∈ V) (hr : r ∈ V) (i : ℕ) :
        envCons r (envCons k' (envCons e (envOfList [α, ZFSet.pair E k]))) i ∈ V := by
      rcases i with _ | _ | _ | _ | _ | _; exacts [hr, hk', he, hαV, pair_mem hEV hkV, empty_mem V]
    exact ⟨fun ⟨_, heV, _, hk'V, r, hrV, hp, ha, hc⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
          ((hPair V (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm heV hk'V hrV)).mp hp)
        have ha' : r = record Q :=
          ((hAp V (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm heV hk'V hrV)).mp ha).trans heq
        rw [realize_reindex, show envCons r (envCons k (envCons E (envOfList [α, ZFSet.pair E k])))
          ∘ (fun | 0 => 3 | _ => 0) = envCons α (fun _ ↦ record Q) from funext fun i ↦ by
            cases i <;> simp [ha']] at hc
        exact (hCard Q _ (fun i ↦ by cases i <;> simp [hαV, record_mem Q]) rfl).mp hc,
      fun h ↦ ⟨E, hEV, k, hkV, record Q, record_mem Q,
        (hPair V (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm hEV hkV (record_mem Q))).mpr rfl,
        (hAp V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hm hEV hkV (record_mem Q))).mpr heq.symm,
        by rw [realize_reindex, show envCons (record Q) (envCons k (envCons E
            (envOfList [α, ZFSet.pair E k]))) ∘ (fun | 0 => 3 | _ => 0) =
            envCons α (fun _ ↦ record Q) from funext fun i ↦ by cases i <;> rfl]
           exact (hCard Q _ (fun i ↦ by cases i <;> simp [hαV, record_mem Q]) rfl).mpr h⟩⟩
  have hval (G) (hg : IsGeneric R G) : val G τ = ZFSet.pair (sd.toSource.layout hg).E κ := by
    change val G (opairName R.one E_name (check R.one κ)) = _
    rw [val_opairName hg.one_mem, hEval G hg, val_check hg.one_mem]
  obtain ⟨γ, hγM, hγO, hγ⟩ := exists_ground_ord_sup_of_formula M R φ
    (opairName_mem R.one_mem hEM (check_mem R.one_mem hκM))
    (isName_opairName R.one_mem_P hEN (isName_check R.one_mem_P κ)) fun G hg ↦ by
      let N := M.extend R hg; let Q := (sd.toSource.layout hg).hor (sd.toSource.last hg)
      have hsub := subset_genericExtension R hg.one_mem
      exact ⟨cardIn N.carrier (tc Q.P), cardIn_mem (tc_mem Q.P_mem),
        isOrdinal_cardIn (tc_mem Q.P_mem),
        by rw [hval G hg]; exact (hspec Q (cardIn_mem (tc_mem Q.P_mem))
            (sd.toSource.layout hg).horizontal (hsub hκM)
            ((sd.toSource.layout hg).read (sd.toSource.last hg))).mpr
            ⟨isOrdinal_cardIn (tc_mem Q.P_mem), rfl⟩,
        fun _ hβN _ hβR ↦ ((hspec Q hβN (sd.toSource.layout hg).horizontal (hsub hκM)
          ((sd.toSource.layout hg).read (sd.toSource.last hg))).mp (by rwa [hval G hg] at hβR)).2⟩
  exact ⟨γ, hγM, hγO, fun G hg ↦ hγ G hg _
    (cardIn_mem (tc_mem ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P_mem))
    (isOrdinal_cardIn (tc_mem ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P_mem)) (by
    rw [hval G hg]
    exact (hspec _ (cardIn_mem (tc_mem ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P_mem))
      (sd.toSource.layout hg).horizontal (subset_genericExtension R hg.one_mem hκM)
      ((sd.toSource.layout hg).read (sd.toSource.last hg))).mpr
      ⟨isOrdinal_cardIn (tc_mem ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P_mem), rfl⟩)⟩

private theorem exists_phiOrd : ∃ φO : ZFFormula,
    ∀ (V : Set ZFSet.{u}), (∀ x y : ZFSet.{u}, x ∈ V → y ∈ x → y ∈ V) →
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ V) → (Realize V φO ρ ↔ (ρ 0).IsOrdinal) := by
  obtain ⟨φO, -, hO⟩ := ((PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))).and
    (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.mem 0 2))))).of_iff
    fun _ ↦ ZFSet.isOrdinal_iff_forall_mem_isTransitive.symm
  exact ⟨φO, hO⟩

private theorem exists_ground_order_tc_bound_sup {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (φC : ZFFormula) {β c : ZFSet.{u}} (hβV : β ∈ V) (hcV : c ∈ V) :
    let φO := exists_phiOrd.{u}.choose
    let φF := (forces_uniform.{u} φC).choose
    let φCk := (check_uniform.{u}).choose
    let φExB (b p l o ci : ℕ) : ZFFormula :=
      .ex (.and (.mem 0 (p + 1)) (.ex (.and φO (.ex (.and
        (φCk.reindex fun | 0 => 0 | 1 => o + 3 | _ => 1)
        (.and (φF.reindex fun
          | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100)
          (.not (.mem 1 (b + 3)))))))))
    let φSup : ZFFormula :=
      .and φO (.and (.not (φExB 0 1 2 3 4))
        (.not (.ex (.and (.mem 0 1) (.not (φExB 0 2 3 4 5))))))
    Realize V φSup (envOfList [β, Q.P, Q.le, Q.one, c]) ↔
      β.IsOrdinal ∧
      (∀ q ∈ Q.P, ∀ α ∈ V, α.IsOrdinal →
        Forces Q φC q (envOfList [check Q.one α, c]) → α ∈ β) ∧
      ∀ β' ∈ β, ∃ q ∈ Q.P, ∃ α ∈ V, α.IsOrdinal ∧
        Forces Q φC q (envOfList [check Q.one α, c]) ∧ ¬ α ∈ β' := by
  intro φO φF φCk φExB φSup
  have hF := @Exists.choose_spec _ _ (forces_uniform.{u} φC) V _
  have hCk := @Exists.choose_spec _ _ check_uniform.{u} V _
  have hO := exists_phiOrd.{u}.choose_spec
  have hEB {b p l o ci : ℕ} (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ V)
      (hp : ρ p = Q.P) (hl : ρ l = Q.le) (ho : ρ o = Q.one) (hc : ρ ci = c) (h0 : ρ 97 = ∅) :
      Realize V (φExB b p l o ci) ρ ↔ ∃ q ∈ Q.P, ∃ α ∈ V, α.IsOrdinal ∧
        Forces Q φC q (envOfList [check Q.one α, c]) ∧ ¬ α ∈ ρ b := by
    have hm {q α t : ZFSet.{u}} (hq : q ∈ V) (hα : α ∈ V) (ht : t ∈ V) (i : ℕ) :
        envCons t (envCons α (envCons q ρ)) i ∈ V := by
      rcases i with _ | _ | _ | k; exacts [ht, hα, hq, hρ k]
    exact ⟨fun ⟨q, hqV, hqP, α, hαV, hαO, t, htV, htck, htF, hnot⟩ ↦ by
        have htk' : t = check Q.one α := by
          have h1 := (hCk (envCons t (envCons α (envCons q ρ)) ∘
            fun | 0 => 0 | 1 => o + 3 | _ => 1)
            (fun i ↦ hm hqV hαV htV _)).mp ((realize_reindex _ _ _ _).mp htck)
          simpa [Function.comp_apply, ho] using h1
        have hF' := (hF Q (envCons t (envCons α (envCons q ρ)) ∘
            fun | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100)
            (fun i ↦ hm hqV hαV htV _) (by simp [hp]) (by simp [hl])).mp
            ((realize_reindex _ _ _ _).mp htF)
        rw [show (fun i ↦ (envCons t (envCons α (envCons q ρ)) ∘ fun
            | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100) (i + 3)) =
            envOfList [check Q.one α, c] from funext fun i ↦ by
              rcases i with _ | _ | _ <;> simp [envCons, envOfList, htk', hc, h0]] at hF'
        exact ⟨q, hp ▸ hqP, α, hαV, (hO V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (fun i ↦ by rcases i with _ | _ | k; exacts [hαV, hqV, hρ k])).mp hαO, hF', hnot⟩,
      fun ⟨q, hqP, α, hαV, hαO, hqF, hnot⟩ ↦
        let hqV := TransitiveModel.trans Q.P_mem hqP; let htV := check_mem Q.one_mem hαV
        ⟨q, hqV, by change q ∈ ρ p; rwa [hp], α, hαV,
          (hO V (fun _ _ a b ↦ TransitiveModel.trans a b) _
            (fun i ↦ by rcases i with _ | _ | k; exacts [hαV, hqV, hρ k])).mpr hαO,
          check Q.one α, htV,
          (realize_reindex _ _ _ _).mpr <|
            (hCk (envCons (check Q.one α) (envCons α (envCons q ρ)) ∘
              fun | 0 => 0 | 1 => o + 3 | _ => 1)
              (fun i ↦ hm hqV hαV htV _)).mpr (by simp [Function.comp_apply, ho]),
          (realize_reindex _ _ _ _).mpr <|
            (hF Q (envCons (check Q.one α) (envCons α (envCons q ρ)) ∘
              fun | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100)
              (fun i ↦ hm hqV hαV htV _) (by simp [hp]) (by simp [hl])).mpr (by
              rw [show (fun i ↦ (envCons (check Q.one α) (envCons α (envCons q ρ)) ∘ fun
                | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100) (i + 3)) =
                envOfList [check Q.one α, c] from funext fun i ↦ by
                  rcases i with _ | _ | _ <;> simp [envCons, envOfList, hc, h0]]
              exact hqF),
          hnot⟩⟩
  have hρ (i : ℕ) : envOfList [β, Q.P, Q.le, Q.one, c] i ∈ V := by
    rcases i with _ | _ | _ | _ | _ | _
    exacts [hβV, Q.P_mem, Q.le_mem, Q.one_mem, hcV, empty_mem V]
  change (Realize V φO _ ∧ ¬ Realize V (φExB 0 1 2 3 4) _ ∧
    ¬ ∃ β' ∈ V, β' ∈ β ∧ ¬ Realize V (φExB 0 2 3 4 5) (envCons β' _)) ↔ _
  rw [hO V (fun _ _ a b ↦ TransitiveModel.trans a b) _ hρ,
    not_congr (hEB _ hρ rfl rfl rfl rfl rfl)]
  exact and_congr_right fun _ ↦ and_congr
    ⟨fun h q hq α hα hαO hF' ↦ by by_contra hn; exact h ⟨q, hq, α, hα, hαO, hF', hn⟩,
     fun h ⟨q, hq, α, hα, hαO, hF', hn⟩ ↦ hn (h q hq α hα hαO hF')⟩
    ⟨fun h β' hβ' ↦ by
        by_contra hn
        exact h ⟨β', TransitiveModel.trans hβV hβ', hβ', fun hr ↦ hn
          ((hEB _ (fun i ↦ by cases i <;> [exact TransitiveModel.trans hβV hβ'; exact hρ _])
            rfl rfl rfl rfl rfl).mp hr)⟩,
     fun h ⟨β', hβ'V, hβ', hn⟩ ↦ hn
        ((hEB _ (fun i ↦ by cases i <;> [exact hβ'V; exact hρ _]) rfl rfl rfl rfl rfl).mpr
          (h β' hβ'))⟩

/-- Uniform ground ordinal bounding `cardIn W (tc (L.order hH).P)`. -/
theorem exists_ground_order_tc_bound {hP : PowerBase M} (sd : SourceData hP) :
    ∃ γ ∈ M.carrier, γ.IsOrdinal ∧
      ∀ G (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G),
      ∀ H (hH : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H),
        cardIn ((sd.toSource.layout hg).world hH).carrier
          (tc ((sd.toSource.layout hg).order hH).P) ∈ γ := by
  let φC := exists_phiCardInRecordTc.{u}.choose; let φO := exists_phiOrd.{u}.choose
  let φF := (forces_uniform.{u} φC).choose; let φCk := (check_uniform.{u}).choose
  let φExB (b p l o ci : ℕ) : ZFFormula := .ex (.and (.mem 0 (p + 1)) (.ex (.and φO (.ex (.and
    (φCk.reindex fun | 0 => 0 | 1 => o + 3 | _ => 1) (.and (φF.reindex fun
      | 0 => p + 3 | 1 => l + 3 | 2 => 2 | 3 => 0 | 4 => ci + 3 | _ => 100)
      (.not (.mem 1 (b + 3)))))))))
  let φSup : ZFFormula :=
    .and φO (.and (.not (φExB 0 1 2 3 4)) (.not (.ex (.and (.mem 0 1) (.not (φExB 0 2 3 4 5))))))
  have hSup {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) {β c : ZFSet.{u}}
      (hβV : β ∈ V) (hcV : c ∈ V) := exists_ground_order_tc_bound_sup Q φC hβV hcV
  obtain ⟨φCut, hCut⟩ := isAtCut_uniform.{u} markAll
  obtain ⟨φTr', -, hTr'⟩ := pure_isRecord 9 7 6 5
  obtain ⟨φAp', -, hAp'⟩ := CapturePairing.apply_test.reindex fun | 0 => 7 | 1 => 5 | _ => 4
  obtain ⟨φRec', -, hRec'⟩ := pure_isRecord 4 3 2 1
  let φ : ZFFormula := .ex (.ex (.ex (.ex (.ex (.ex (.ex (.ex (.and φTr' (.and φAp' (.and φRec'
    (.and (φCut.reindex fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0)
      (φSup.reindex fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10))))))))))))
  have hspec {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
      {β E T k c : ZFSet.{u}} (hβV : β ∈ V) (hEV : E ∈ V) (hTV : T ∈ V) (hkV : k ∈ V) (hcV : c ∈ V)
      (hEk : apply E k = record Q) (hcut_eq : ∀ y ∈ V, IsAtCut markAll V E T k y ↔ y = c) :
      Realize V φ (envOfList [β, triple E T k]) ↔
        β.IsOrdinal ∧
        (∀ q ∈ Q.P, ∀ α ∈ V, α.IsOrdinal →
          Forces Q φC q (envOfList [check Q.one α, c]) → α ∈ β) ∧
        ∀ β' ∈ β, ∃ q ∈ Q.P, ∃ α ∈ V, α.IsOrdinal ∧
          Forces Q φC q (envOfList [check Q.one α, c]) ∧ ¬ α ∈ β' := by
    have hm {e t k' r p l o c' : ZFSet.{u}} (he : e ∈ V) (ht : t ∈ V) (hk' : k' ∈ V)
        (hr : r ∈ V) (hp : p ∈ V) (hl : l ∈ V) (ho : o ∈ V) (hc' : c' ∈ V) (i : ℕ) :
        envCons c' (envCons o (envCons l (envCons p (envCons r (envCons k' (envCons t
          (envCons e (envOfList [β, triple E T k])))))))) i ∈ V := by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _
      exacts [hc', ho, hl, hp, hr, hk', ht, he, hβV, triple_mem hEV hTV hkV, empty_mem V]
    exact ⟨fun ⟨_, he, _, ht, _, hk', r, hr, _, hp, _, hl, _, ho, c', hc',
        htr, hap, hrc, hcu, hsp⟩ ↦ by
        obtain ⟨rfl, htk⟩ := ZFSet.pair_inj.mp
          ((hTr' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
            (hm he ht hk' hr hp hl ho hc')).mp htr)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htk
        have hap' : r = record Q :=
          ((hAp' V (fun _ _ a b ↦ TransitiveModel.trans a b) _ (hm he ht hk' hr hp hl ho hc')).mp
            hap).trans hEk
        have hrc' := (hRec' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hm he ht hk' hr hp hl ho hc')).mp hrc
        change r = triple _ _ _ at hrc'; rw [hap', record] at hrc'
        obtain ⟨rfl, hlo⟩ := ZFSet.pair_inj.mp hrc'; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hlo
        rw [realize_reindex, show envCons c' (envCons Q.one (envCons Q.le (envCons Q.P (envCons r
          (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
          (fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0) = envCons E (envCons T (envCons k (fun _ ↦ c')))
          from funext fun i ↦ by rcases i with _ | _ | _ | _ <;> rfl] at hcu
        have hc'_eq : c' = c := (hcut_eq c' hc').mp
          ((hCut (V := V) _ (fun i ↦ by
            rcases i with _ | _ | _ | _; exacts [hEV, hTV, hkV, hc'])).mp hcu)
        rw [realize_reindex, show envCons c' (envCons Q.one (envCons Q.le (envCons Q.P (envCons r
          (envCons k (envCons T (envCons E (envOfList [β, triple E T k])))))))) ∘
          (fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10) =
          envOfList [β, Q.P, Q.le, Q.one, c] from funext fun i ↦ by
            rcases i with _ | _ | _ | _ | _ | _ <;> simp [envOfList, hc'_eq]] at hsp
        exact (hSup Q hβV hcV).mp hsp,
      fun h ↦ ⟨E, hEV, T, hTV, k, hkV, record Q, record_mem Q, Q.P, Q.P_mem, Q.le, Q.le_mem,
        Q.one, Q.one_mem, c, hcV,
        (hTr' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hm hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr rfl,
        (hAp' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hm hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr hEk.symm,
        (hRec' V (fun _ _ a b ↦ TransitiveModel.trans a b) _
          (hm hEV hTV hkV (record_mem Q) Q.P_mem Q.le_mem Q.one_mem hcV)).mpr rfl,
        by rw [realize_reindex, show envCons c (envCons Q.one (envCons Q.le (envCons Q.P
            (envCons (record Q) (envCons k (envCons T (envCons E
              (envOfList [β, triple E T k])))))))) ∘
            (fun | 0 => 7 | 1 => 6 | 2 => 5 | _ => 0) =
            envCons E (envCons T (envCons k (fun _ ↦ c)))
            from funext fun i ↦ by rcases i with _ | _ | _ | _ <;> rfl]
           exact (hCut (V := V) _ (fun i ↦ by
             rcases i with _ | _ | _ | _; exacts [hEV, hTV, hkV, hcV])).mpr
               ((hcut_eq c hcV).mpr rfl),
        by rw [realize_reindex, show envCons c (envCons Q.one (envCons Q.le (envCons Q.P
            (envCons (record Q) (envCons k (envCons T (envCons E
              (envOfList [β, triple E T k])))))))) ∘
            (fun | 0 => 8 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | _ => 10) =
            envOfList [β, Q.P, Q.le, Q.one, c] from funext fun i ↦ by
              rcases i with _ | _ | _ | _ | _ | _ <;> rfl]
           exact (hSup Q hβV hcV).mpr h⟩⟩
  let R := symPrep M.carrier (aleph2In M.carrier) aleph2In_mem
  obtain ⟨E_name, ⟨hEM, hEN⟩, hEval⟩ := sd.toSource.horizontal
  obtain ⟨T_name, ⟨hTM, hTN⟩, hTval⟩ := sd.toSource.patterns
  let κ := aleph2In M.carrier; have hκM : κ ∈ M.carrier := aleph2In_mem
  let τ := opairName R.one E_name (opairName R.one T_name (check R.one κ))
  have hvalτ (G) (hg : IsGeneric R G) :
      val G τ = triple (sd.toSource.layout hg).E (sd.toSource.layout hg).T κ := by
    change val G (opairName R.one E_name (opairName R.one T_name (check R.one κ))) = _
    rw [val_opairName hg.one_mem, val_opairName hg.one_mem, hEval G hg, hTval G hg,
      val_check hg.one_mem]; rfl
  have hsup_ex (G) (hg : IsGeneric R G) :
      let N := M.extend R hg; let L := sd.toSource.layout hg
      let Q := L.hor (sd.toSource.last hg); let c := L.code κ
      ∃ β ∈ N.carrier, β.IsOrdinal ∧
        (∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
          Forces Q φC q (envOfList [check Q.one α, c]) → α ∈ β) ∧
        ∀ β' ∈ β, ∃ q ∈ Q.P, ∃ α ∈ N.carrier, α.IsOrdinal ∧
          Forces Q φC q (envOfList [check Q.one α, c]) ∧ α ∉ β' := by
    let N := M.extend R hg; let L := sd.toSource.layout hg
    let Q := L.hor (sd.toSource.last hg); let c := L.code κ
    let : TransitiveModel N.carrier := N.model
    have hcN := (L.name (sd.toSource.last hg)).mem
    have hcName := (L.name (sd.toSource.last hg)).isName
    obtain ⟨γ₀, hγ₀N, hγ₀O, hγ₀⟩ := exists_ground_ord_sup_of_formula N Q φC hcN hcName fun H hH ↦ by
      let W := L.world hH; let : TransitiveModel W.carrier := W.model
      exact ⟨cardIn W.carrier (tc (L.order hH).P), cardIn_mem (tc_mem (L.order hH).P_mem),
        isOrdinal_cardIn (tc_mem (L.order hH).P_mem),
        by rw [(L.live hH).code]; exact (exists_phiCardInRecordTc.{u}.choose_spec (L.order hH) _
            (fun i ↦ by
              cases i with
              | zero => exact cardIn_mem (tc_mem (L.order hH).P_mem)
              | succ k => cases k with
                | zero => exact record_mem (L.order hH)
                | succ _ => exact empty_mem W.carrier) rfl).mpr
            ⟨isOrdinal_cardIn (tc_mem (L.order hH).P_mem), rfl⟩,
        fun α hαW _ hαR ↦ ((exists_phiCardInRecordTc.{u}.choose_spec (L.order hH)
          (envOfList [α, record (L.order hH)])
          (fun i ↦ by
            cases i with
            | zero => exact hαW
            | succ k => cases k with
              | zero => exact record_mem (L.order hH)
              | succ _ => exact empty_mem W.carrier) rfl).mp
          (by rwa [(L.live hH).code] at hαR)).2⟩
    have hγ₀_ub : ∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
        Forces Q φC q (envOfList [check Q.one α, c]) → α ∈ γ₀ := fun q hq α hαN hαO hF' ↦ by
      obtain ⟨H, hH, hqH⟩ := exists_generic N Q hq
      have hr := (truth_lemma hH φC
        (fun i ↦ by rcases i with _ | _ | _; exacts [check_mem Q.one_mem hαN, hcN, empty_mem _])
        (fun i ↦ by rcases i with _ | _ | _; exacts [isName_check Q.one_mem_P _, hcName,
          isName_empty _])).mpr ⟨q, hqH, hF'⟩
      rw [show val H ∘ envOfList [check Q.one α, c] = envOfList [α, val H c] from funext fun i ↦ by
        rcases i with _ | _ | _; exacts [val_check hH.one_mem _, rfl, val_empty H]] at hr
      exact hγ₀ H hH α (subset_genericExtension Q hH.one_mem hαN) hαO hr
    obtain ⟨β, hβ₁, hβub, hβmin⟩ := exists_mem_min_ord
      (P := fun β ↦ ∀ q ∈ Q.P, ∀ α ∈ N.carrier, α.IsOrdinal →
        Forces Q φC q (envOfList [check Q.one α, c]) → α ∈ β)
      (ZFSet.isOrdinal_succ hγ₀O) ⟨γ₀, ZFSet.mem_insert _ _, hγ₀_ub⟩
    exact ⟨β, TransitiveModel.trans (insert_mem hγ₀N hγ₀N) hβ₁, (ZFSet.isOrdinal_succ hγ₀O).mem hβ₁,
      hβub, fun β' hβ' ↦ by by_contra hno; push Not at hno; exact hβmin β' hβ' hno⟩
  obtain ⟨γ, hγM, hγO, hγ⟩ := exists_ground_ord_sup_of_formula M R φ
    (opairName_mem R.one_mem hEM (opairName_mem R.one_mem hTM (check_mem R.one_mem hκM)))
    (isName_opairName R.one_mem_P hEN (isName_opairName R.one_mem_P hTN
      (isName_check R.one_mem_P κ)))
    fun G hg ↦ by
      let N := M.extend R hg; let L := sd.toSource.layout hg; let Q := L.hor (sd.toSource.last hg)
      have hsub := subset_genericExtension R hg.one_mem
      have hce : ∀ y ∈ N.carrier, IsAtCut markAll N.carrier L.E L.T κ y ↔ y = L.code κ :=
        fun _ _ ↦ isAtCut_iff markAll L.horizontal L.patterns (hsub hκM)
      obtain ⟨β, hβN, hβO, hβub, hβmin⟩ := hsup_ex G hg
      exact ⟨β, hβN, hβO,
        by rw [hvalτ G hg]; exact (hspec Q hβN L.horizontal L.patterns (hsub hκM)
            (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg)) hce).mpr
            ⟨hβO, hβub, hβmin⟩,
        fun β' hβ'N hβ'O hβ'R ↦ by
          obtain ⟨-, hβ'ub, hβ'min⟩ := (hspec Q hβ'N L.horizontal L.patterns (hsub hκM)
            (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg)) hce).mp
            (by rwa [hvalτ G hg] at hβ'R)
          rcases ZFSet.IsOrdinal.mem_trichotomous hβ'O hβO with hlt | rfl | hgt
          · obtain ⟨q, hq, α, hα, hαO, hF', hn⟩ := hβmin β' hlt
            exact (hn (hβ'ub q hq α hα hαO hF')).elim
          · rfl
          · obtain ⟨q, hq, α, hα, hαO, hF', hn⟩ := hβ'min β hgt
            exact (hn (hβub q hq α hα hαO hF')).elim⟩
  refine ⟨γ, hγM, hγO, fun G hg H hH ↦ ?_⟩
  let N := M.extend R hg; let L := sd.toSource.layout hg; let Q := L.hor (sd.toSource.last hg)
  let W := L.world hH; let : TransitiveModel W.carrier := W.model
  have hsub := subset_genericExtension R hg.one_mem
  obtain ⟨β, hβN, hβO, hβub, hβmin⟩ := hsup_ex G hg
  have hβγ := hγ G hg β hβN hβO (by
    rw [hvalτ G hg]; exact (hspec Q hβN L.horizontal L.patterns (hsub hκM)
      (L.name (sd.toSource.last hg)).mem (L.read (sd.toSource.last hg))
      (fun _ _ ↦ isAtCut_iff markAll L.horizontal L.patterns (hsub hκM))).mpr ⟨hβO, hβub, hβmin⟩)
  let α := cardIn W.carrier (tc (L.order hH).P)
  have hαO := isOrdinal_cardIn (tc_mem (L.order hH).P_mem)
  have hαN := ord_mem_ground N Q hH (cardIn_mem (tc_mem (L.order hH).P_mem)) hαO
  obtain ⟨q, hqH, hqF⟩ := (truth_lemma hH φC (ρ := envOfList [check Q.one α, L.code κ])
    (fun i ↦ by rcases i with _ | _ | _; exacts [check_mem Q.one_mem hαN,
      (L.name (sd.toSource.last hg)).mem, empty_mem _])
    (fun i ↦ by rcases i with _ | _ | _; exacts [isName_check Q.one_mem_P _,
      (L.name (sd.toSource.last hg)).isName, isName_empty _])).mp
    (by rw [show val H ∘ envOfList [check Q.one α, L.code κ] = envOfList [α, record (L.order hH)]
          from funext fun i ↦ by
            rcases i with _ | _ | _
            exacts [val_check hH.one_mem _, (L.live hH).code, val_empty H]]
        exact (exists_phiCardInRecordTc.{u}.choose_spec (L.order hH)
          (envOfList [α, record (L.order hH)])
          (fun i ↦ match i with
            | 0 => cardIn_mem (tc_mem (L.order hH).P_mem)
            | 1 => record_mem (L.order hH)
            | _ + 2 => by simpa [envOfList] using empty_mem W.carrier) rfl).mpr ⟨hαO, rfl⟩)
  exact hγO.mem_trans (hβub q (hH.subset hqH) α hαN hαO hqF) hβγ

end TopologyByExample.Forcing.CaptureFinal
