/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FreeSteps
public import TopologyByExample.Forcing.SymmetricSystems.FreeSequence
import TopologyByExample.Forcing.SymmetricSystems.Size
import TopologyByExample.Forcing.SequentialModels.SizeBound
import TopologyByExample.Forcing.Examples.CountablyClosedForcing

/-!
# Preparing orders exist

Let `R` be a splitting relation of being far in a model of CH and `2 ^ ℵ₁ = ℵ₂`, and let `T` be a
Souslin tree none of whose branches adds a free sequence for `R`. Then some order on pairs of
ordinals below `ω₂` prepares `R`: it has the same extensions as the poset of infinite sets modulo
finite sets, and in the extension the forcing with symmetric systems has the same extensions as an
order on pairs of ordinals below `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration SymmetricSystems

/-- The code of a poset is as small as its set of conditions. -/
theorem code_mem_heredCardLtIn {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (hQ : Q.P ∈ heredCardLtIn V (aleph3In V)) : code Q ∈ heredCardLtIn V (aleph3In V) := by
  have hθ : aleph3In V ∈ V := alephNatIn_mem 3
  have hr := aleph3_regular (V := V)
  have hω := omega_mem_aleph3 (V := V)
  obtain ⟨hle, h1⟩ := le_mem_heredCardLtIn hθ hr hω hQ
  have hn (n : ℕ) := heredCardLtIn_isTransitive hθ hr.1 _ (omega_mem_heredCardLtIn hθ hr.1 hω)
    (zfNat_mem_omega.{u} n)
  have ha := pair_mem_heredCardLtIn hθ hr hω (hn 0) hQ
  have hb := pair_mem_heredCardLtIn hθ hr hω (hn 1) hle
  have hc := pair_mem_heredCardLtIn hθ hr hω (hn 2) h1
  have hsub {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V (aleph3In V)) : x ∈ V :=
    ((mem_heredCardLtIn hθ hr.1).mp hx).1
  have hbc := upair_mem (hsub hb) (hsub hc)
  refine mem_heredCardLtIn_of_subset hθ hr hω (insert_mem (hsub ha) hbc) (fun x hx ↦ ?_)
    ⟨_, hω, isCountableIn_insert (hsub ha) hbc (isCountableIn_upair (hsub hb) (hsub hc))⟩
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact ha
  rcases ZFSet.mem_pair.mp hx with rfl | rfl
  exacts [hb, hc]

/-- A poset of size `ℵ₁` which preserves `ℵ₁` keeps `2 ^ ℵ₁ ≤ ℵ₂`. -/
theorem powersetIn_aleph1_le_of_small (N : CTM.{u}) (P : ForcingPoset N.carrier)
    (hP2 : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (aleph2In N.carrier)) (hP : HasInjectionIn N.carrier P.P (aleph1In N.carrier))
    (hprop : IsProperIn N.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    aleph2In (N.extend P hG).carrier = aleph2In N.carrier ∧
      HasInjectionIn (N.extend P hG).carrier
        (powersetIn (N.extend P hG).carrier (aleph1In (N.extend P hG).carrier))
        (aleph2In (N.extend P hG).carrier) := by
  let L := (N.extend P hG).carrier
  have hsub : N.carrier ⊆ L := subset_genericExtension P hG.one_mem
  have h1 := aleph1In_mem (M := N.carrier)
  have h2 := aleph2In_mem (M := N.carrier)
  have hPM := P.P_mem
  have hAM := antichainsIn_mem P
  have hcc : HasAleph2CC N.carrier P := fun A hA ha ↦
    hasInjectionIn_trans hA P.P_mem h1 (hasInjectionIn_of_subset hA ha.1) hP
  have e1 : aleph1In L = aleph1In N.carrier :=
    proper_and_aleph2CC_preserves_alephNat N P hprop hcc hG 1
  have e2 : aleph2In L = aleph2In N.carrier :=
    proper_and_aleph2CC_preserves_alephNat N P hprop hcc hG 2
  refine ⟨e2, ?_⟩
  have h1P := prod_mem h1 P.P_mem
  have hF := funsIn_mem h1 hAM
  have hB := powersetIn_mem h1P
  have hi : HasInjectionIn N.carrier (funsIn N.carrier (aleph1In N.carrier)
      (antichainsIn N.carrier P)) (powersetIn N.carrier (ZFSet.prod (aleph1In N.carrier) P.P)) := by
    obtain ⟨F, hFM, hFf, hFs⟩ := exists_selector_of_definable (P := fun f B ↦
      ∀ ξ ∈ aleph1In N.carrier, ∀ p ∈ P.P, ZFSet.pair ξ p ∈ B ↔
        ∃ A ∈ antichainsIn N.carrier P, ZFSet.pair ξ A ∈ f ∧ p ∈ A) hF hB (by zfdef) fun f hf ↦ by
      have hfM := trans hF hf
      refine ⟨ZFSet.pairSep (fun ξ p ↦ ∃ A ∈ antichainsIn N.carrier P, ZFSet.pair ξ A ∈ f ∧ p ∈ A)
        (aleph1In N.carrier) P.P, (mem_powersetIn h1P).mpr ⟨pairSep_mem (by zfdef) h1 P.P_mem,
          fun z hz ↦ ?_⟩, fun ξ hξ p hp ↦ ?_⟩
      · obtain ⟨ξ, hξ, p, hp, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩
      · refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨ξ, hξ, p, hp, rfl, h⟩⟩
        rintro ⟨_, -, _, -, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
    have key {f f' B : ZFSet.{u}} (hf : f ∈ funsIn N.carrier (aleph1In N.carrier)
        (antichainsIn N.carrier P)) (hf' : f' ∈ funsIn N.carrier (aleph1In N.carrier)
        (antichainsIn N.carrier P)) (h : ZFSet.pair f B ∈ F) (h' : ZFSet.pair f' B ∈ F) :
        f ⊆ f' := by
      have hfn := isFunction_of_isFunc hFf
      have hs := hFs f hf
      have hs' := hFs f' hf'
      rw [apply_eq_of_mem hfn h] at hs
      rw [apply_eq_of_mem hfn h'] at hs'
      have hff := ((mem_funsIn h1 hAM).mp hf).2
      have hff' := ((mem_funsIn h1 hAM).mp hf').2
      intro z hz
      obtain ⟨ξ, hξ, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      obtain ⟨A', hA', -⟩ := hff'.2 ξ hξ
      have hAA := (ZFSet.pair_mem_prod.mp (hff'.1 hA')).2
      have he : A = A' := by
        have sub {A : ZFSet.{u}} (hA : A ∈ antichainsIn N.carrier P) : A ⊆ P.P :=
          ((mem_antichainsIn P).mp hA).2.1
        ext p
        constructor
        · intro hp
          obtain ⟨C, -, hC, hpC⟩ := (hs' ξ hξ p (sub hA hp)).mp
            ((hs ξ hξ p (sub hA hp)).mpr ⟨A, hA, hz, hp⟩)
          exact (hff'.2 ξ hξ).unique hC hA' ▸ hpC
        · intro hp
          obtain ⟨C, -, hC, hpC⟩ := (hs ξ hξ p (sub hAA hp)).mp
            ((hs' ξ hξ p (sub hAA hp)).mpr ⟨A', hAA, hA', hp⟩)
          exact (hff.2 ξ hξ).unique hC hz ▸ hpC
      exact he ▸ hA'
    exact ⟨F, hFM, hFf, fun f hf f' hf' B _ h h' ↦ (key hf hf' h h').antisymm (key hf' hf h' h)⟩
  obtain ⟨f, hf, hfi⟩ : HasInjectionIn N.carrier (funsIn N.carrier (aleph1In N.carrier)
      (antichainsIn N.carrier P)) (aleph2In N.carrier) := by
    have hi1 := hasInjectionIn_trans h1P (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 P.P_mem h1 h1 (hasInjectionIn_refl h1) hP)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    exact hasInjectionIn_trans hF hB h2 hi (hasInjectionIn_trans hB (powersetIn_mem h1) h2
      (powersetIn_card_mono h1P h1 hi1) hP2)
  rw [e1, e2]
  exact hasInjectionIn_trans (powersetIn_mem (hsub h1)) (hsub hF) (hsub h2)
    (ccc_powersetIn_injects_funsIn_antichains N P hG h1) ⟨f, hsub hf, hfi⟩

/-- Countable transitive models with the same sets are equal. -/
theorem ctm_ext {N N' : CTM.{u}} (h : N.carrier = N'.carrier) : N = N' := by
  cases N
  cases N'
  cases h
  rfl

/-- **Preparing orders exist.** -/
theorem exists_isNext {N : CTM.{u}} (hCH : CHIn N.carrier)
    (hP2 : HasInjectionIn N.carrier (powersetIn N.carrier (aleph1In N.carrier))
      (aleph2In N.carrier)) {R T : ZFSet.{u}} (hRM : R ∈ N.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R)
    (hTM : T ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier T)
    (hno : ∀ b (hb : IsGeneric (b3SouslinTreePoset T hTM hT) b),
      ¬ HasFreeSequenceOver N.carrier (N.extend _ hb).carrier R) :
    ∃ s, ∃ (hs : s ∈ N.carrier) (h' : IsOrderOn (pairs (aleph2In N.carrier)) s),
      IsNext N T R (pairs_mem aleph2In_mem) hs h' := by
  have hθ (V : Set ZFSet.{u}) [TransitiveModel V] : aleph2In V ∈ aleph3In V :=
    alephNatIn_mem_succ 2
  have hsmall : HasInjectionIn N.carrier (infPoset N.carrier).P (aleph1In N.carrier) :=
    hasInjectionIn_trans infs_mem (powersetIn_mem omega_mem) aleph1In_mem
      (hasInjectionIn_of_subset infs_mem infs_sub) hCH
  obtain ⟨r, hr, ho, hpic, hext⟩ := exists_order (infPoset N.carrier) (code_mem_heredCardLtIn
    (infPoset_mem_heredCardLtIn (alephNatIn_mem 3) aleph3_regular (hθ _) hCH))
  refine ⟨r, hr, ho, hpic isPicIn_infPoset, fun H hH ↦ ?_⟩
  obtain ⟨U, hU, he⟩ := hext H hH
  -- The property only depends on the model.
  suffices h : ∀ W : CTM.{u}, W = N.extend _ hU → (KeepF W.carrier T ZFSet.omega ∧
      powersetIn W.carrier ZFSet.omega = powersetIn N.carrier ZFSet.omega) ∧
        ∃ s, ∃ (hX : pairs (aleph2In N.carrier) ∈ W.carrier) (hs : s ∈ W.carrier)
          (h' : IsOrderOn (pairs (aleph2In N.carrier)) s), IsFree W T R hX hs h' by
    obtain ⟨h, s, _, hs, h', hf⟩ := h _ (ctm_ext he.symm)
    exact ⟨h, s, hs, h', hf⟩
  rintro _ rfl
  obtain ⟨e2, hP2'⟩ := powersetIn_aleph1_le_of_small N _ hP2 hsmall isPicIn_infPoset.proper hU
  have hT' := countablyClosed_preserves_souslin_tree N _ infPoset_isCountablyClosed hU hTM hT
  refine ⟨⟨keepF_of_souslin hT',
    countablyClosed_powersetIn_omega_eq N _ infPoset_isCountablyClosed hU⟩, ?_⟩
  obtain ⟨E, hE, hG⟩ := exists_sys_of_far hCH hRM hf hs hTM hT hno hU
  obtain ⟨s, hs, h', hpic', hext'⟩ := exists_order (symPoset E) (code_mem_heredCardLtIn
    (symPoset_mem_heredCardLtIn (alephNatIn_mem 3) aleph3_regular (hθ _) E hP2'))
  rw [← e2]
  refine ⟨s, pairs_mem aleph2In_mem, hs, h', hpic' hE, fun K hK ↦ ?_⟩
  obtain ⟨K', hK', he'⟩ := hext' K hK
  rw [← ctm_ext he']
  obtain ⟨h1, h2⟩ := hG K' hK'
  exact ⟨keepF_of_souslin h1, (hasFreeSequenceOver_infPoset hU).mpr h2⟩

end TopologyByExample.Forcing.NamedOrder
