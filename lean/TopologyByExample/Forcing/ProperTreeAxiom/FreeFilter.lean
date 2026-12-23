/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Axiom
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.NamedKeeping
import all TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.Examples.PFAImpliesOCA

/-!
# Free sequences from filters

Suppose that every generic extension by a poset has a free sequence of length `ω₁` for a relation,
where the length and the sets are those of the ground model. If the poset has filters in the ground
model which meet any `ℵ₁` dense sets, then the ground model has such a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel ZFFormula

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The table of the decisions of a name. -/
private theorem exists_table (P : ForcingPoset M.carrier) {σ Z : ZFSet.{u}} (hσ : σ ∈ M.carrier)
    (hσn : IsName P.P σ) (hZ : Z ∈ M.carrier) : ∃ F ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ F → ZFSet.pair q z ∈ F) ∧
      (∀ p z, ZFSet.pair p z ∈ F → p ∈ P.P) ∧
      ∀ G (_ : IsGeneric P G), ∀ z ∈ Z, z ∈ val G σ ↔ ∃ p ∈ G, ZFSet.pair p z ∈ F := by
  have h := definable3_forcesMem_check M P hZ
  let F := ZFSet.sep (fun w ↦ ∃ p ∈ P.P, ∃ z ∈ Z, w = ZFSet.pair p z ∧
    (z ∈ Z ∧ ForcesMem P p (check P.one z) σ)) (ZFSet.prod P.P Z)
  have hPM := P.P_mem
  have hF : F ∈ M.carrier := sep_mem_of_definable (by zfdef [h]) (prod_mem hPM hZ)
  have hm {p z : ZFSet.{u}} : ZFSet.pair p z ∈ F ↔
      p ∈ P.P ∧ z ∈ Z ∧ ForcesMem P p (check P.one z) σ := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hp, hz, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hz⟩, p, hp, z,
      hz, rfl, hz, h⟩⟩
    rintro ⟨-, p, hp, z, hz, he, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hz, h⟩
  refine ⟨F, hF, fun p q z hqp h ↦ ?_, fun p z h ↦ (hm.mp h).1, fun G hG z hz ↦ ?_⟩
  · obtain ⟨-, hz, h⟩ := hm.mp h
    exact hm.mpr ⟨hqp.mem_left, hz, h.mono hqp⟩
  · have := truth_mem hG (check_mem P.one_mem (trans hZ hz)) hσ (isName_check P.one_mem_P z) hσn
    rw [val_check hG.one_mem] at this
    rw [this]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun h ↦ hm.mpr ⟨hG.subset hp, hz, h⟩, fun h ↦ (hm.mp h).2.2⟩

/-- **Free sequences from filters.** If every extension by `P` has a free sequence for `R`, and `P`
has filters meeting any `ℵ₁` dense sets, then there is a free sequence in the ground model. -/
theorem exists_freeSequence_of_hasFiltersIn {R : ZFSet.{u}} (hR : R ∈ M.carrier)
    (hF : HasFiltersIn M.carrier P)
    (h : ∀ G (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, ∃ B ∈ (M.extend P hG).carrier,
      IsFreeSequenceOn (M.extend P hG).carrier (aleph1In M.carrier)
        (powersetIn M.carrier ZFSet.omega) ZFSet.omega R A B) :
    ∃ A ∈ M.carrier, ∃ B ∈ M.carrier, IsFreeSequenceOn M.carrier (aleph1In M.carrier)
      (powersetIn M.carrier ZFSet.omega) ZFSet.omega R A B := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hp := powersetIn_mem hω
  have hPM := P.P_mem
  let c : ℕ → ZFSet.{u} := fun
    | 0 => check P.one (aleph1In M.carrier)
    | 1 => check P.one (powersetIn M.carrier ZFSet.omega)
    | 2 => check P.one ZFSet.omega
    | _ => check P.one R
  have hc (i) : c i ∈ M.carrier := by
    rcases i with _ | _ | _ | i
    exacts [check_mem P.one_mem h1, check_mem P.one_mem hp, check_mem P.one_mem hω,
      check_mem P.one_mem hR]
  have hcn (i) : IsName P.P (c i) := by
    rcases i with _ | _ | _ | i <;> exact isName_check P.one_mem_P _
  -- names for the two sequences
  have hg := isFreeSequenceOn_def.{u} 2 3 4 5 1 0
  obtain ⟨A', hcA, hnA, hA⟩ := PureFormula.exists_name_cons (P := P) hg.ex hc hcn fun G hG ↦ by
    obtain ⟨A, hA, B, hB, h⟩ := h G hG
    refine ⟨A, hA, B, hB, ?_⟩
    change IsFreeSequenceOn _ (val G (check P.one _)) (val G (check P.one _))
      (val G (check P.one _)) (val G (check P.one _)) A B
    simpa only [val_check hG.one_mem] using h
  obtain ⟨B', hcB, hnB, hB⟩ := PureFormula.exists_name_cons hg hcA hnA hA
  have key {G} (hG : IsGeneric P G) : IsFreeSequenceOn (M.extend P hG).carrier (aleph1In M.carrier)
      (powersetIn M.carrier ZFSet.omega) ZFSet.omega R (val G A') (val G B') := by
    have h := hB G hG
    change IsFreeSequenceOn _ (val G (check P.one _)) (val G (check P.one _))
      (val G (check P.one _)) (val G (check P.one _)) (val G A') (val G B') at h
    simpa only [val_check hG.one_mem] using h
  have hZ := prod_mem h1 hp
  obtain ⟨FA, hFA, hAm, hAP, hAv⟩ := exists_table P (hcA 0) (hnA 0) hZ
  obtain ⟨FB, hFB, hBm, hBP, hBv⟩ := exists_table P (hcB 0) (hnB 0) hZ
  change ∀ G (_ : IsGeneric P G), ∀ z ∈ ZFSet.prod (aleph1In M.carrier)
    (powersetIn M.carrier ZFSet.omega), z ∈ val G A' ↔ ∃ p ∈ G, ZFSet.pair p z ∈ FA at hAv
  change ∀ G (_ : IsGeneric P G), ∀ z ∈ ZFSet.prod (aleph1In M.carrier)
    (powersetIn M.carrier ZFSet.omega), z ∈ val G B' ↔ ∃ p ∈ G, ZFSet.pair p z ∈ FB at hBv
  -- the dense sets
  let S (ξ p : ZFSet.{u}) := (∃ a ∈ powersetIn M.carrier ZFSet.omega,
    ZFSet.pair p (ZFSet.pair ξ a) ∈ FA) ∧ ∃ b ∈ powersetIn M.carrier ZFSet.omega,
      ZFSet.pair p (ZFSet.pair ξ b) ∈ FB
  have hS : Definable2 M.carrier S := by zfdef
  have hpP := powersetIn_mem hPM
  let 𝒟 := ZFSet.sep (fun D ↦ ∃ ξ ∈ aleph1In M.carrier, ∀ p ∈ P.P, p ∈ D ↔ S ξ p)
    (powersetIn M.carrier P.P)
  have h𝒟 : 𝒟 ∈ M.carrier := sep_mem_of_definable (by zfdef [hS]) hpP
  have hDP {D p} (hD : D ∈ 𝒟) (hp : p ∈ D) : p ∈ P.P :=
    ((mem_powersetIn hPM).mp (ZFSet.mem_sep.mp hD).1).2 hp
  obtain ⟨H, hH, hHP, -, -, hHd, hHm⟩ := hF 𝒟 h𝒟 (by
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable h𝒟 h1
      (P := fun D ξ ↦ ∀ p ∈ P.P, p ∈ D ↔ S ξ p) (by zfdef [hS]) fun D hD ↦ (ZFSet.mem_sep.mp hD).2
    refine ⟨f, hf, hff, fun D hD D' hD' ξ _ hξ hξ' ↦ ZFSet.ext fun p ↦ ?_⟩
    have e := apply_eq_of_mem (isFunction_of_isFunc hff) hξ
    have e' := apply_eq_of_mem (isFunction_of_isFunc hff) hξ'
    exact ⟨fun h ↦ (hfs D' hD' p (hDP hD h)).mpr (e' ▸ e ▸ (hfs D hD p (hDP hD h)).mp h),
      fun h ↦ (hfs D hD p (hDP hD' h)).mpr (e ▸ e' ▸ (hfs D' hD' p (hDP hD' h)).mp h)⟩)
    fun D hD ↦ by
    obtain ⟨-, ξ, hξ, hDξ⟩ := ZFSet.mem_sep.mp hD
    intro p hp
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    obtain ⟨hAf, hBf, -⟩ := key hG
    obtain ⟨a, ha, -⟩ := hAf.2 ξ hξ
    obtain ⟨b, hb, -⟩ := hBf.2 ξ hξ
    obtain ⟨q, hqG, hq⟩ := (hAv G hG _ (hAf.1 ha)).mp ha
    obtain ⟨r, hrG, hr⟩ := (hBv G hG _ (hBf.1 hb)).mp hb
    obtain ⟨s, hsG, hsq, hsr⟩ := hG.directed hqG hrG
    obtain ⟨t, htG, hts, htp⟩ := hG.directed hsG hpG
    exact ⟨t, (hDξ t (hG.subset htG)).mpr
      ⟨⟨a, (ZFSet.pair_mem_prod.mp (hAf.1 ha)).2, hAm _ _ _ (hts.trans hsq) hq⟩,
        b, (ZFSet.pair_mem_prod.mp (hBf.1 hb)).2, hBm _ _ _ (hts.trans hsr) hr⟩, htp⟩
  have hHS (ξ) (hξ : ξ ∈ aleph1In M.carrier) : ∃ p ∈ H, S ξ p := by
    have hm : ZFSet.sep (S ξ) P.P ∈ 𝒟 := by
      have hξM := trans h1 hξ
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hPM).mpr ⟨sep_mem_of_definable (by zfdef) hPM,
        ZFSet.sep_subset⟩, ξ, hξ, fun p hp ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hp]
    obtain ⟨p, hp, h⟩ := hHm _ hm
    exact ⟨p, hp, (ZFSet.mem_sep.mp h).2⟩
  -- the sequences
  obtain ⟨A, hA, hAf, hAs⟩ := exists_selector_of_definable (M := M.carrier) h1 hp
    (P := fun ξ a ↦ ∃ p ∈ H, ZFSet.pair p (ZFSet.pair ξ a) ∈ FA) (by zfdef) fun ξ hξ ↦
      let ⟨p, hp, ⟨a, ha, h⟩, _⟩ := hHS ξ hξ
      ⟨a, ha, p, hp, h⟩
  obtain ⟨B, hB, hBf, hBs⟩ := exists_selector_of_definable (M := M.carrier) h1 hp
    (P := fun ξ b ↦ ∃ p ∈ H, ZFSet.pair p (ZFSet.pair ξ b) ∈ FB) (by zfdef) fun ξ hξ ↦
      let ⟨p, hp, _, b, hb, h⟩ := hHS ξ hξ
      ⟨b, hb, p, hp, h⟩
  have hiff {C f ξ y : ZFSet.{u}} (hf : ZFSet.IsFunc (aleph1In M.carrier) C f)
      (hξ : ξ ∈ aleph1In M.carrier) : ZFSet.pair ξ y ∈ f ↔ y = apply f ξ :=
    ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
      pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)⟩
  have hlow {F f : ZFSet.{u}} (hm : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ F → ZFSet.pair q z ∈ F)
      (hs : ∀ ξ ∈ aleph1In M.carrier, ∃ p ∈ H, ZFSet.pair p (ZFSet.pair ξ (apply f ξ)) ∈ F)
      {s : Set ZFSet.{u}} (hfin : s.Finite) (h1 : ∀ ξ ∈ s, ξ ∈ aleph1In M.carrier) :
      ∃ r ∈ H, ∀ ξ ∈ s, ZFSet.pair r (ZFSet.pair ξ (apply f ξ)) ∈ F := by
    induction s, hfin using Set.Finite.induction_on with
    | empty => exact let ⟨p, hp, _⟩ := hs _ (omega_mem_aleph1In); ⟨p, hp, fun _ h ↦ h.elim⟩
    | @insert ξ s _ _ ih =>
      obtain ⟨r, hr, h⟩ := ih fun x hx ↦ h1 x (.inr hx)
      obtain ⟨p, hp, hp'⟩ := hs ξ (h1 ξ (.inl rfl))
      obtain ⟨q, hq, hqr, hqp⟩ := hHd r hr p hp
      refine ⟨q, hq, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      exacts [hm _ _ _ hqp hp', hm _ _ _ hqr (h x hx)]
  -- the values in a generic extension
  have hval {s t : Set ZFSet.{u}} (hs : s.Finite) (ht : t.Finite)
      (hs1 : ∀ ξ ∈ s, ξ ∈ aleph1In M.carrier) (ht1 : ∀ ξ ∈ t, ξ ∈ aleph1In M.carrier) :
      ∃ G, ∃ _ : IsGeneric P G, (∀ ξ ∈ s, ZFSet.pair ξ (apply B ξ) ∈ val G B') ∧
        ∀ ξ ∈ t, ZFSet.pair ξ (apply A ξ) ∈ val G A' := by
    obtain ⟨p, hp, hpB⟩ := hlow hBm hBs hs hs1
    obtain ⟨q, hq, hqA⟩ := hlow hAm hAs ht ht1
    obtain ⟨r, hr, hrp, hrq⟩ := hHd p hp q hq
    obtain ⟨G, hG, hrG⟩ := exists_generic M P (hHP hr)
    exact ⟨G, hG, fun ξ hξ ↦ (hBv G hG _ (ZFSet.pair_mem_prod.mpr
      ⟨hs1 ξ hξ, apply_mem_codomain hBf (hs1 ξ hξ)⟩)).mpr ⟨r, hrG, hBm _ _ _ hrp (hpB ξ hξ)⟩,
        fun ξ hξ ↦ (hAv G hG _ (ZFSet.pair_mem_prod.mpr
          ⟨ht1 ξ hξ, apply_mem_codomain hAf (ht1 ξ hξ)⟩)).mpr ⟨r, hrG, hAm _ _ _ hrq (hqA ξ hξ)⟩⟩
  refine ⟨A, hA, B, hB, hAf, hBf, fun ξ hξ a ha b hb h h' ↦ ?_,
    fun η hη s hs t ht hsf htf h h' ↦ ?_⟩
  · obtain rfl := (hiff hAf hξ).mp h
    obtain rfl := (hiff hBf hξ).mp h'
    obtain ⟨G, hG, hGB, hGA⟩ := hval (Set.finite_singleton ξ) (Set.finite_singleton ξ)
      (by rintro _ rfl; exact hξ) (by rintro _ rfl; exact hξ)
    exact (key hG).2.2.1 ξ hξ _ ha _ hb (hGA ξ rfl) (hGB ξ rfl)
  · have hfin {s : ZFSet.{u}} (h : ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M.carrier s n) :
        Set.Finite {x | x ∈ s} := by
      obtain ⟨n, hn, f, -, hf, hi⟩ := h
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
        (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
      · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
      · obtain ⟨y, hy, -⟩ := hf.2 x hx
        have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
        exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩
    obtain ⟨G, hG, hGB, hGA⟩ := hval (hfin hsf.2) (hfin htf.2) (fun ξ hξ ↦ hsf.1 hξ)
      fun ξ hξ ↦ htf.1 hξ
    have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
    obtain ⟨hA', hB', -, hk⟩ := key hG
    obtain ⟨⟨hs1, n, hn, f, hf, hfi⟩, ht1, m, hm, g, hg, hgi⟩ := And.intro hsf htf
    obtain ⟨k, hk, hkB, hkA⟩ := hk η hη s (hsub hs) t (hsub ht) ⟨hs1, n, hn, f, hsub hf, hfi⟩
      ⟨ht1, m, hm, g, hsub hg, hgi⟩ h h'
    refine ⟨k, hk, fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨b, hb, hξb, hkb⟩ := hkB ξ hξ
      obtain rfl := (isFunction_of_isFunc hB').2 _ _ _ hξb (hGB ξ hξ)
      exact ⟨_, hb, (hiff hBf (hs1 hξ)).mpr rfl, hkb⟩
    · obtain ⟨a, ha, hξa, hka⟩ := hkA ξ hξ
      obtain rfl := (isFunction_of_isFunc hA').2 _ _ _ hξa (hGA ξ hξ)
      exact ⟨_, ha, (hiff hAf (ht1 hξ)).mpr rfl, hka⟩

end TopologyByExample.FiniteChains
