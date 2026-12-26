/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Small
public import TopologyByExample.Forcing.QSetIteration.Apply
public import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetColumns.Closed
import TopologyByExample.Forcing.QSetColumns.Diagonal
import TopologyByExample.Forcing.QSetColumns.Extend

/-!
# Small tests in the last model

In the last model let `F` be a free filter and `K` a dense family of infinite sets of naturals.
For each code there is a member of `K` which is almost contained in all sections of the code
belonging to `F`. Take a proper stage which is closed under this operation. Then the sets of
naturals in the extension by this stage test `F` and `K`: let `A ∈ F` and let `B` be a set all
of whose supersets in the stage belong to `F`. A member of `K` in the stage, almost contained in the
sections in `F` of shadows of `A` and of `B`, meets both `A` and `B` in infinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TopologyByExample.Forcing.SplittingColumns

/-- A finite set does not contain large naturals. -/
private theorem exists_bound_notMem {a : ZFSet.{u}} (ha : Set.Finite {m | m ∈ a}) :
    ∃ n ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, n ∈ m → m ∉ a := by
  have hf : Set.Finite {k : ℕ | zfNat.{u} k ∈ a} :=
    ha.preimage (f := zfNat) zfNat_injective.injOn
  obtain ⟨n, hn⟩ := hf.bddAbove
  refine ⟨zfNat n, zfNat_mem_omega n, fun m hm hnm hma ↦ ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact absurd (zfNat_mem_iff.mp hnm) (not_lt.mpr (hn hma))

/-- Two naturals are bounded by one of them. -/
private theorem exists_common {T m n : ZFSet.{u}} (hT : IsInfiniteSubOmega T)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) : ∃ t ∈ T, m ∈ t ∧ n ∈ t := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, ht, hkt⟩ := hT.2 _ (zfNat_mem_omega (max k l))
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hT.1 ht)
  have h := zfNat_mem_iff.mp hkt
  exact ⟨_, ht, zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega)⟩

/-- In the last model all free filters and dense families are tested by `ℵ₁` sets. -/
theorem Book.Ready.smallTestsIn {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    {s : Prop} (hr : B.Ready d I s) (hGCH : GCHIn M.carrier) (hTame : B.Tame d I)
    (hωI : HasInjectionIn M.carrier ZFSet.omega I) {j : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hJ : IsJoin d j) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] (hM₀ : M₀ ⊆ M.carrier)
    (hZ₀ : d.Z = powersetIn M₀ ZFSet.omega) (hF₀ : d.F = b3FinSubsetsIn M₀ ZFSet.omega) :
    SmallTestsIn (M.extend _ hG).carrier := by
  intro F hF K hK ⟨hF1, hF2, hF3, hF4⟩ hKs hKd
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hω₀ : ZFSet.omega.{u} ∈ M₀ := omega_mem
  have h2₀ := trans hω₀ (zfNat_mem_omega.{u} 2)
  have hω : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  obtain ⟨Q, hQe⟩ : ∃ Q : ZFSet.{u}, Q = ZFSet.prod (zfNat 2) ZFSet.omega := ⟨_, rfl⟩
  have hQ : Q ∈ M₀ := hQe ▸ prod_mem h2₀ hω₀
  have hQc : IsCountableIn M₀ Q := hQe ▸ isCountableIn_prod h2₀ hω₀
    (hasInjectionIn_of_subset h2₀ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
      isCountableIn_omega
  have hF₀M : d.F ∈ M₀ := hF₀ ▸ b3FinSubsetsIn_mem hω₀
  have hFc : IsCountableIn M₀ d.F := hF₀ ▸ b3_hasInjectionIn_finSubsetsIn hω₀ hω₀
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) isCountableIn_omega
  have hQF := prod_mem hQ hF₀M
  have hJ₀ := prod_mem hω₀ hQF
  have hJc₀ : IsCountableIn M₀ (ZFSet.prod ZFSet.omega (ZFSet.prod Q d.F)) :=
    isCountableIn_prod hω₀ hQF isCountableIn_omega (isCountableIn_prod hQ hF₀M hQc hFc)
  have hJc := hJc₀.in_larger_model hM₀
  have hdN := hr.data.mono hMN
  have hdZ := hdN.Z
  have hdF := hdN.F
  have hQN := hMN (hM₀ hQ)
  let R (x T : ZFSet.{u}) := T ∈ K ∧ IsInfiniteSubOmega T ∧ ∀ q ∈ Q, ∀ z ∈ d.Z,
    (∃ E ∈ F, ∀ m ∈ ZFSet.omega, m ∈ E ↔ Near d x q z m) →
      ∃ n ∈ ZFSet.omega, ∀ m ∈ T, n ∈ m → Near d x q z m
  have hR : Definable2 (M.extend _ hG).carrier R := by
    change Definable2 (M.extend _ hG).carrier (fun x T ↦ T ∈ K ∧
      (T ⊆ ZFSet.omega ∧ ∀ N ∈ ZFSet.omega, ∃ n ∈ T, N ∈ n) ∧ ∀ q ∈ Q, ∀ z ∈ d.Z,
        (∃ E ∈ F, ∀ m ∈ ZFSet.omega, m ∈ E ↔
          ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair q O) ∈ x ∧ ∀ i ∈ O, i ∉ z) →
        ∃ n ∈ ZFSet.omega, ∀ m ∈ T, n ∈ m →
          ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair q O) ∈ x ∧ ∀ i ∈ O, i ∉ z)
    zfdef
  -- Each code has a member of `K` almost contained in all its sections belonging to `F`.
  obtain ⟨γ, hγ, hGγ, hcl⟩ := B.exists_closed_stage hGCH hG (hM₀ hJ₀) hJc (hM₀ hω₀)
    isCountableIn_omega hR fun x hx _ ↦ by
      have hZd : Definable1 (M.extend _ hG).carrier (fun e ↦ ∃ q ∈ Q, ∃ z ∈ d.Z,
          e = ZFSet.pair q z ∧ ∃ E ∈ F, ∀ m ∈ ZFSet.omega, m ∈ E ↔
            ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair q O) ∈ x ∧ ∀ i ∈ O, i ∉ z) := by zfdef
      have hZ := sep_mem_of_definable hZd (prod_mem hQN hdZ)
      obtain ⟨T₀, hT₀, hT₀i, hT₀s⟩ := hr.exists_almost_subset hG hM₀ hZ₀ hF₀ hQ hQc hx hZ
        ZFSet.sep_subset fun E hE hEf n hn ↦ by
          have key : ∀ P : Set ZFSet.{u}, P.Finite → (∀ e ∈ P, e ∈ E) →
              ∃ X ∈ F, ∀ m ∈ X, ∀ q z, ZFSet.pair q z ∈ P → Near d x q z m := by
            intro P hP
            induction P, hP using Set.Finite.induction_on with
            | empty => exact fun _ ↦ ⟨_, hF1, fun _ _ _ _ h ↦ h.elim⟩
            | @insert e P _ _ ih =>
              intro hP
              obtain ⟨X, hX, hXP⟩ := ih fun e he ↦ hP e (Set.mem_insert_of_mem _ he)
              obtain ⟨-, q, -, z, -, rfl, Y, hY, hYe⟩ :=
                ZFSet.mem_sep.mp (hE (hP e (Set.mem_insert _ _)))
              obtain ⟨X', hX', hs⟩ := hF3 X hX Y hY
              refine ⟨X', hX', fun m hm q' z' h ↦ ?_⟩
              rcases h with h | h
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
                exact (hYe m ((hF2 X' hX').1 hm)).mp (hs m hm).2
              · exact hXP m (hs m hm).1 q' z' h
          obtain ⟨X, hX, hXE⟩ := key _ hEf fun _ h ↦ h
          obtain ⟨m, hm, hnm⟩ := (hF2 X hX).2 n hn
          exact ⟨m, (hF2 X hX).1 hm, hnm, hXE m hm⟩
      obtain ⟨T, hT, hTT, hTi⟩ := hKd T₀ hT₀ hT₀i
      refine ⟨T, trans hK hT, hTi.1, hT, hTi, fun q hq z hz h ↦ ?_⟩
      obtain ⟨a, ha, hTa⟩ := hT₀s q z (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hz⟩, q, hq, z, hz, rfl, h⟩)
      obtain ⟨n, hn, hna⟩ := exists_bound_notMem ha
      exact ⟨n, hn, fun m hm hnm ↦ hTa m (hTT hm) (hna m (hTi.1 hm) hnm)⟩
  have hMW : M.carrier ⊆ (M.extend _ hGγ).carrier := subset_genericExtension _ hGγ.one_mem
  have hγi := B.index_lt hγ
  have hWN := Book.extend_mono B.index_top hγi (B.index_subset hγi) hG hGγ
  have hωW : ZFSet.omega.{u} ∈ (M.extend _ hGγ).carrier := omega_mem
  have hWP := powersetIn_mem hωW
  refine ⟨_, hWN hWP, fun E hE ↦ ?_, Book.small_stage hGCH hG omega_mem isCountableIn_omega hγ hGγ,
    fun A hA D hD hDω hDF ↦ ?_⟩
  · obtain ⟨hE, hEω⟩ := (mem_powersetIn hωW).mp hE
    exact (mem_powersetIn hω).mpr ⟨hWN hE, hEω⟩
  have hsh := Book.hasShadows_extend hr.data hr.index hr.zero_label hr.zero_finite
    (hFc.in_larger_model hM₀) hj hJ hr.questions hωI hTame hγi _ B.index_top
      (B.index_subset hγi) G hG hGγ ZFSet.omega omega_mem isCountableIn_omega
  obtain ⟨C₀, hC₀, hCA⟩ := hsh A (trans hF hA) (hF2 A hA).1
  obtain ⟨C₁, hC₁, hCD⟩ := hsh D hD hDω
  have hdW := hr.data.mono hMW
  have hdZW := hdW.Z
  have hdFW := hdW.F
  have h2 : zfNat.{u} 2 ∈ (M.extend _ hGγ).carrier := hMW (hM₀ h2₀)
  have h0' := trans hωW (zfNat_mem_omega.{u} 0)
  have h1' := trans hωW (zfNat_mem_omega.{u} 1)
  -- Put the two codes together.
  obtain ⟨x, hx, hxs, hxm⟩ := exists_triples (Q := Q) (P := fun m a O ↦ ∃ k ∈ ZFSet.omega,
    (a = ZFSet.pair (zfNat 0) k ∧ ZFSet.pair m (ZFSet.pair k O) ∈ C₀) ∨
      (a = ZFSet.pair (zfNat 1) k ∧ ZFSet.pair m (ZFSet.pair k O) ∈ C₁)) hωW (hMW (hM₀ hQ))
        hdFW (by zfdef)
  obtain ⟨T, hT, hTω, hTK, hTi, hTs⟩ := hcl x hx hxs
  have key {i A' C : ZFSet.{u}} (hi : i ∈ zfNat 2) (hC : C ∈ (M.extend _ hGγ).carrier)
      (hCA : IsShadow d (M.extend _ hGγ).carrier ZFSet.omega ZFSet.omega A' C)
      (hA' : A' ⊆ ZFSet.omega)
      (hAF : ∀ E ∈ (M.extend _ hGγ).carrier, E ⊆ ZFSet.omega → A' ⊆ E → E ∈ F)
      (hxC : ∀ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∀ O ∈ d.F,
        ZFSet.pair m (ZFSet.pair (ZFSet.pair i k) O) ∈ x ↔ ZFSet.pair m (ZFSet.pair k O) ∈ C) :
      ∀ m ∈ ZFSet.omega, ∃ n ∈ T, m ∈ n ∧ n ∈ A' := by
    by_contra! hno
    obtain ⟨m₀, hm₀, hno⟩ := hno
    have hm₀W := trans hωW hm₀
    obtain ⟨k, hk, z, hz, h1, h2⟩ := hCA (ZFSet.sep (fun n ↦ m₀ ∈ n) T)
      (sep_mem_of_definable (by zfdef) hT) (ZFSet.sep_subset.trans hTω)
      fun n hn ↦ hno n (ZFSet.mem_sep.mp hn).1 (ZFSet.mem_sep.mp hn).2
    have hnear (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) :
        Near d x (ZFSet.pair i k) z m ↔ Near d C k z m :=
      exists_congr fun O ↦ and_congr_right fun hO ↦ and_congr_left fun _ ↦ hxC m hm k hk O hO
    have hD : Definable1 (M.extend _ hGγ).carrier (fun m ↦
        ∃ O ∈ d.F, ZFSet.pair m (ZFSet.pair k O) ∈ C ∧ ∀ i ∈ O, i ∉ z) := by
      have hkW := trans hωW hk
      have hzW := trans hdZW hz
      zfdef
    have hE := hAF _ (sep_mem_of_definable hD hωW) ZFSet.sep_subset fun m hm ↦
      ZFSet.mem_sep.mpr ⟨hA' hm, h1 m hm⟩
    obtain ⟨n, hn, hTn⟩ := hTs _ (hQe ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩) z hz ⟨_, hE, fun m hm ↦ by
      rw [ZFSet.mem_sep, and_iff_right hm]
      exact (hnear m hm).symm⟩
    obtain ⟨t, ht, hmt, hnt⟩ := exists_common hTi hm₀ hn
    exact h2 t (ZFSet.mem_sep.mpr ⟨ht, hmt⟩) ((hnear t (hTω ht)).mp (hTn t ht hnt))
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ zero_ne_one (zfNat_injective h)
  have h02 : zfNat.{u} 0 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  have h12 : zfNat.{u} 1 ∈ zfNat 2 := zfNat_mem_iff.mpr (by omega)
  refine ⟨T, hTK, key h02 hC₀ hCA (hF2 A hA).1 (fun E hE hEω hAE ↦ ?_) fun m hm k hk O hO ↦ ?_,
    key h12 hC₁ hCD hDω (fun E hE hEω hDE ↦ hDF E ((mem_powersetIn hωW).mpr ⟨hE, hEω⟩) hDE)
      fun m hm k hk O hO ↦ ?_⟩
  · exact hF4 E (hWN hE) hEω A hA _ (zfNat_mem_omega 0) fun n hn _ ↦ hAE hn
  · rw [hxm]
    constructor
    · rintro ⟨-, -, -, l, -, ⟨h, h'⟩ | ⟨h, -⟩⟩
      · exact (ZFSet.pair_inj.mp h).2 ▸ h'
      · exact (h01 (ZFSet.pair_inj.mp h).1).elim
    · exact fun h ↦ ⟨hm, hQe ▸ ZFSet.pair_mem_prod.mpr ⟨h02, hk⟩, hO, k, hk, .inl ⟨rfl, h⟩⟩
  · rw [hxm]
    constructor
    · rintro ⟨-, -, -, l, -, ⟨h, -⟩ | ⟨h, h'⟩⟩
      · exact (h01 (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2 ▸ h'
    · exact fun h ↦ ⟨hm, hQe ▸ ZFSet.pair_mem_prod.mpr ⟨h12, hk⟩, hO, k, hk, .inr ⟨rfl, h⟩⟩

end TopologyByExample.Forcing
