/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSplitting.Strong
import TopologyByExample.Forcing.Layer020
import all TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The uniform covering property and linked orders

Let the conditions of an order in `N` have countably many colours, and labels in a set of the
ground model which control the compatibility of finite sets of conditions of one colour. Then an
extension by this order keeps the uniform covering property.

For the proof let `r` be a function in the extension. For each condition `q` of the filter,
stationarily many `γ` have conditions `p_γ` below `q` which decide `r γ`. They have one colour for
stationarily many `γ`. The uniform property in `N` for the function which gives the label of `p_γ`
and the value of `r γ` yields a condition `p_δ` and a finite set, and by genericity such a condition
belongs to the filter. It is compatible with the finite sets of conditions provided by the uniform
property, since its label is avoided by the same members of the countable family.

* `IsGenExt.strongIn_of_linked`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {M N N' : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel N']
  {P R Y e h B K U r F k α γ ρ δ c l Z W V p q n O : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- The ordinals `γ` above `α` for which a condition of colour `n`, whose label avoids `O`, decides
a value of the function with table `Y` in the set with number `k`. -/
noncomputable def linkedCell (Ω P B Z Y U V c l n O k α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun γ ↦ α ∈ γ ∧ ∃ p ∈ P, ZFSet.pair p n ∈ c ∧
    (∃ z ∈ Z, ZFSet.pair p z ∈ l ∧ ZFSet.pair O z ∈ V) ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧
      ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) Ω

/-- The condition `q` decides a value for which one finite set works for all cells. -/
def Decisive (N : Set ZFSet.{u}) [TransitiveModel N] (P B Z K W Y U V c l e h q : ZFSet.{u}) :
    Prop :=
  ∃ δ ∈ aleph1In N, ∃ ρ ∈ B, ZFSet.pair q (ZFSet.pair δ ρ) ∈ Y ∧ ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    ZFSet.pair q n ∈ c ∧ ∃ z ∈ Z, ZFSet.pair q z ∈ l ∧ ∃ F ∈ b3FinSubsetsIn N (aleph1In N),
      ∀ k ∈ K, ZFSet.pair k ρ ∈ U → ∀ O ∈ W, ZFSet.pair O z ∈ V → ∀ α ∈ aleph1In N,
        Works N e h (linkedCell (aleph1In N) P B Z Y U V c l n O k α) F

/-- Below `q` stationarily many ordinals have decided values. -/
def Large (N : Set ZFSet.{u}) [TransitiveModel N] (P R B Y q : ZFSet.{u}) : Prop :=
  IsStationaryIn N (ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p q ∈ R ∧
    ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (aleph1In N))

theorem definable_large (hP : P ∈ N) (hR : R ∈ N) (hB : B ∈ N) (hY : Y ∈ N) :
    Definable1 N (Large N P R B Y) := by
  have hO := aleph1In_mem (M := N)
  have hPw := powersetIn_mem hO
  have hcl := definable_club (M := N)
  have key : Large N P R B Y = fun q ↦ ∀ C ∈ powersetIn N (aleph1In N), IsClubIn N C →
      ∃ γ ∈ C, ∃ p ∈ P, ZFSet.pair p q ∈ R ∧ ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y := by
    ext q
    refine ⟨fun h C hC hCc ↦ ?_, fun h ↦ ⟨ZFSet.sep_subset, fun C hC hCc ↦ ?_⟩⟩
    · obtain ⟨γ, h1, h2⟩ := h.2 C ((mem_powersetIn hO).mp hC).1 hCc
      exact ⟨γ, h2, (ZFSet.mem_sep.mp h1).2⟩
    · obtain ⟨γ, h1, h2⟩ := h C ((mem_powersetIn hO).mpr ⟨hC, hCc.1⟩) hCc
      exact ⟨γ, ZFSet.mem_sep.mpr ⟨hCc.1 h1, h2⟩, h1⟩
  rw [key]
  tvdef [hcl]

theorem definable_decisive (hP : P ∈ N) (hB : B ∈ N) (hZ : Z ∈ N) (hK : K ∈ N) (hW : W ∈ N)
    (hY : Y ∈ N) (hU : U ∈ N) (hV : V ∈ N) (hc : c ∈ N) (hl : l ∈ N) (he : e ∈ N) (hh : h ∈ N) :
    Definable1 N (Decisive N P B Z K W Y U V c l e h) := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hF := b3FinSubsetsIn_mem hO
  have hcv := definable_covIn he hh
  unfold Decisive Works linkedCell
  simp only [ZFSet.subset_def, ZFSet.mem_sep]
  tvdef [hcv]

/-- Below a large condition there is a decisive one. -/
theorem StrongIn.exists_decisive (hN : M ⊆ N) (hs : StrongIn M N e h) (hP : P ∈ N)
    (hR : R ∈ N) (hL : JointlyLinked P R c l Z W V) (hc : c ∈ N) (hl : l ∈ N) (hZ : Z ∈ M)
    (hZi : HasInjectionIn M Z (aleph1In M)) (hW : W ∈ M)
    (hWc : IsCountableIn M W) (hV : V ∈ M) (hB : B ∈ M) (hBi : HasInjectionIn M B (aleph1In M))
    (hK : K ∈ M) (hKc : IsCountableIn M K) (hU : U ∈ M) (hY : Y ∈ N) (hq : q ∈ P)
    (hq' : Large N P R B Y q) :
    ∃ p ∈ P, ZFSet.pair p q ∈ R ∧ Decisive N P B Z K W Y U V c l e h p := by
  have hOM := aleph1In_mem (M := M)
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hBN := hN hB
  have hZN := hN hZ
  have hqN := trans hP hq
  let S := ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p q ∈ R ∧
    ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (aleph1In N)
  have hS : S ∈ N := sep_mem_of_definable (by tvdef) hO
  obtain ⟨n, hn, hst⟩ := hq'.press_countable (S := S) hS hw isCountableIn_omega
    (R := fun n γ ↦ ∃ p ∈ P, ZFSet.pair p q ∈ R ∧ ZFSet.pair p n ∈ c ∧
      ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) (by tvdef) fun γ hγ ↦ by
    obtain ⟨-, p, hp, h2, h3⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨n, hn, h4⟩ := hL.color p hp
    exact ⟨n, hn, p, hp, h2, h4, h3⟩
  have hnN := trans hw hn
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := N)
    (I := ZFSet.sep (fun γ ↦ ∃ p ∈ P, ZFSet.pair p q ∈ R ∧ ZFSet.pair p n ∈ c ∧
      ∃ ρ ∈ B, ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y) S) (B := ZFSet.prod Z B)
    (P := fun γ v ↦ ∃ p ∈ P, ZFSet.pair p q ∈ R ∧ ZFSet.pair p n ∈ c ∧ ∃ z ∈ Z,
      ZFSet.pair p z ∈ l ∧ ∃ ρ ∈ B, v = ZFSet.pair z ρ ∧ ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y)
    (sep_mem_of_definable (by tvdef) hS) (prod_mem hZN hBN) (by tvdef) fun γ hγ ↦ by
      obtain ⟨-, p, hp, h2, h3, ρ, hρ, h4⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨z, hz, h5⟩ := hL.label p hp
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hz, hρ⟩, p, hp, h2, h3, z, hz, h5, ρ, hρ, rfl, h4⟩
  have hgF := isFunction_of_isFunc hgf
  have hgm {γ z ρ : ZFSet.{u}} (h2 : ZFSet.pair γ (ZFSet.pair z ρ) ∈ g) : ∃ p ∈ P,
      ZFSet.pair p q ∈ R ∧ ZFSet.pair p n ∈ c ∧ ZFSet.pair p z ∈ l ∧
        ZFSet.pair p (ZFSet.pair γ ρ) ∈ Y := by
    obtain ⟨h3, -⟩ := ZFSet.pair_mem_prod.mp (hgf.1 h2)
    obtain ⟨p, hp, h4, h5, z', -, h6, ρ', -, h7, h8⟩ := hgs γ h3
    rw [apply_eq_of_mem hgF h2] at h7
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h7
    exact ⟨p, hp, h4, h5, h6, h8⟩
  let U' := ZFSet.pairSep (fun x v ↦ ∃ O ∈ W, ∃ k ∈ K, ∃ z ∈ Z, ∃ ρ ∈ B, x = ZFSet.pair O k ∧
    v = ZFSet.pair z ρ ∧ ZFSet.pair O z ∈ V ∧ ZFSet.pair k ρ ∈ U) (ZFSet.prod W K) (ZFSet.prod Z B)
  have hU' : U' ∈ M := pairSep_mem (by tvdef) (prod_mem hW hK) (prod_mem hZ hB)
  have hUm {O k z ρ : ZFSet.{u}} : ZFSet.pair (ZFSet.pair O k) (ZFSet.pair z ρ) ∈ U' ↔
      (O ∈ W ∧ k ∈ K) ∧ (z ∈ Z ∧ ρ ∈ B) ∧ ZFSet.pair O z ∈ V ∧ ZFSet.pair k ρ ∈ U := by
    refine Filling.pair_mem_pairSep.trans ?_
    rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod]
    refine and_congr_right fun h2 ↦ and_congr_right fun h3 ↦ ⟨?_, fun h ↦
      ⟨O, h2.1, k, h2.2, z, h3.1, ρ, h3.2, rfl, rfl, h⟩⟩
    rintro ⟨O', -, k', -, z', -, ρ', -, h4, h5, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
    exact h
  have hKW : IsCountableIn M (ZFSet.prod W K) := hasInjectionIn_prod_of_bounds omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hW hK hWc hKc
  obtain ⟨δ, hδ, v, hv, hvg, F, hF, hwk⟩ := hs _ (prod_mem hZ hB)
    (hasInjectionIn_prod_of_bounds hOM isCardinalIn_aleph1In omega_subset_aleph1In hZ hB hZi hBi)
    _ (prod_mem hW hK) hKW U' hU' g hg (fun γ _ v _ v' _ h2 h3 ↦ hgF.2 _ _ _ h2 h3)
    (hst.mono (fun γ hγ ↦ mem_supp.mpr ⟨hst.1 hγ, _, apply_mem_codomain hgf hγ,
      pair_apply_mem hgF ((dom_eq_of_isFunc hgf).symm ▸ hγ)⟩) ZFSet.sep_subset)
  obtain ⟨z, hz, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨p, hp, h2, h3, h4, h5⟩ := hgm hvg
  refine ⟨p, hp, h2, δ, hδ, ρ, hρ, h5, n, hn, h3, z, hz, h4, F, hF, fun k hk hkρ O hO' hOz α hα ↦
    (hwk _ (ZFSet.pair_mem_prod.mpr ⟨hO', hk⟩) (hUm.mpr ⟨⟨hO', hk⟩, ⟨hz, hρ⟩, hOz, hkρ⟩) α
      hα).mono fun γ hγ ↦ ?_⟩
  obtain ⟨h6, h7, v, hv, h8, h9⟩ := mem_cell.mp hγ
  obtain ⟨z', hz', ρ', hρ', rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨-, -, h10, h11⟩ := hUm.mp h8
  obtain ⟨p', hp', -, h12, h13, h14⟩ := hgm h9
  exact ZFSet.mem_sep.mpr ⟨h6, h7, p', hp', h12, ⟨z', hz', h13, h10⟩, ρ', hρ', h11, h14⟩

/-- **The uniform covering property is preserved by orders with colours and labels.** -/
theorem IsGenExt.strongIn_of_linked (hX : IsGenExt N N' P R H) (hN : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (hi : IsIndexing (aleph1In N) e) (he : e ∈ N) (hh : h ∈ N)
    (hs : StrongIn M N e h) (hL : JointlyLinked P R c l Z W V)
    (hc : c ∈ N) (hl : l ∈ N) (hZ : Z ∈ M) (hZi : HasInjectionIn M Z (aleph1In M)) (hW : W ∈ M)
    (hWc : IsCountableIn M W) (hV : V ∈ M) : StrongIn M N' e h := by
  intro B hB hBi K hK hKc U hU r hr hrs hst
  have hO := aleph1In_mem (M := N)
  have hP := hX.P_mem
  have hR := hX.R_mem
  have hO' := hX.aleph1_eq
  have hBN := hN hB
  have hUN := hN hU
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_prod hN hB h1 hBi hr
  have hrT {γ ρ : ZFSet.{u}} (h1 : γ ∈ aleph1In N) (h2 : ρ ∈ B) :=
    hT.mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩)
  have hd1 := definable_large hP hR hBN hY
  have hd2 := definable_decisive hP hBN (hN hZ) (hN hK) (hN hW) hY hUN (hN hV) hc hl he hh
  obtain ⟨q₀, hq₀, h2⟩ := hX.meets_dense (Φ := fun q ↦ ¬ Large N P R B Y q ∨
    Decisive N P B Z K W Y U V c l e h q) (by tvdef [hd1, hd2]) fun q hq ↦ by
      by_cases h3 : Large N P R B Y q
      · obtain ⟨p, hp, h4, h5⟩ := hs.exists_decisive hN hP hR hL hc hl hZ hZi hW hWc hV hB hBi hK
          hKc hU hY hq h3
        exact ⟨p, hp, h4, .inr h5⟩
      · exact ⟨q, hq, hX.le_refl q hq, .inl h3⟩
  have hq₀P := hX.subset q₀ hq₀
  obtain ⟨δ, hδ, ρ, hρ, hqY, n, hn, hqn, z, hz, hqz, F, hF, hw⟩ := h2.resolve_left (not_not.mpr
    (isStationaryIn_down hX.subset_model hO' hst (fun γ hγ ↦ by
      obtain ⟨h3, ρ, hρ, h4⟩ := mem_supp.mp hγ
      rw [hO'] at h3
      obtain ⟨p, hp, h5⟩ := (hrT h3 hρ).mp h4
      obtain ⟨s, hs', h6, h7⟩ := hX.directed p hp q₀ hq₀
      have hsP := hX.subset s hs'
      exact ZFSet.mem_sep.mpr ⟨h3, s, hsP, h7, ρ, hρ, hT.mono p (hX.subset p hp) s hsP _ h6 h5⟩)
        ZFSet.sep_subset))
  refine ⟨δ, hO'.symm ▸ hδ, ρ, hρ, (hrT hδ hρ).mpr ⟨q₀, hq₀, hqY⟩, F,
    hO'.symm ▸ fin_up hX.subset_model hO hF, fun k hk hkρ α hα ↦ ?_⟩
  rw [hO'] at hα ⊢
  have hkN := trans (hN hK) hk
  have hαN := trans hO hα
  have hcv := definable_covIn he hh
  have hFin := b3FinSubsetsIn_mem hO
  have hFN := fin_mem hO hF
  refine hX.works_of_dense hi (Φ := fun q β ↦ ∃ A ∈ b3FinSubsetsIn N (aleph1In N),
    (∀ γ ∈ A, α ∈ γ ∧ ∃ ρ ∈ B, ZFSet.pair k ρ ∈ U ∧ ZFSet.pair q (ZFSet.pair γ ρ) ∈ Y) ∧
      CovIn N (aleph1In N) e h F A β) (by tvdef [hcv]) hq₀
    (fun β hβ q hq hqq ↦ ?_) fun β hβ q hq ⟨A, hA, h3, h4⟩ ↦ ⟨A, hA, fun γ hγ ↦ ?_,
      (covIn_iff hi hO (fin_subset hO hA) hβ).mp h4⟩
  · obtain ⟨O, hO₁, hOz, hj⟩ := hL.joint q hq q₀ hq₀P hqq n hn hqn z hz hqz
    obtain ⟨A, hA, hAc, h3⟩ := hw k hk hkρ O hO₁ hOz α hα β hβ
    have hAm (γ : ZFSet.{u}) (hγ : γ ∈ A) := (ZFSet.mem_sep.mp (hAc hγ)).2.2
    choose! p hpP hpn hpz ρ' hρ' hkρ' hpY using hAm
    obtain ⟨s, hs', h4, h5⟩ := hj (p '' {γ | γ ∈ A}) ((finite_of_mem_fin hO hA).image p) (by
      rintro _ ⟨γ, hγ, rfl⟩
      exact ⟨hpP γ hγ, hpn γ hγ, hpz γ hγ⟩)
    exact ⟨s, hs', h4, A, hA, fun γ hγ ↦ ⟨(ZFSet.mem_sep.mp (hAc hγ)).2.1, ρ' γ, hρ' γ hγ,
      hkρ' γ hγ, hT.mono _ (hpP γ hγ) s hs' _ (h5 _ ⟨γ, hγ, rfl⟩) (hpY γ hγ)⟩, h3⟩
  · obtain ⟨h5, ρ', h6, h7, h8⟩ := h3 γ hγ
    have h9 := fin_subset hO hA hγ
    exact mem_cell.mpr ⟨h9, h5, ρ', h6, h7, (hrT h9 h6).mpr ⟨q, hq, h8⟩⟩

end TopologyByExample.IndependentSplitting
