/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRequests

/-!
# Separating ground families of intervals

Use Martin's axiom for σ-centred orders in the ground model only. One dense
set for each pair of ordinals suffices.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace IntervalOrder

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {A C I K X Y R : ZFSet.{u}}

private theorem filter (hma : MartinAxiomSigmaCentredIn N) (hch : ¬ CHIn N)
    (P : ForcingPoset N) (hsc : IsSigmaCentredIn N P)
    (hi : I ∈ N) (hsub : I ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    {D : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 N D)
    (h : ∀ i ∈ I, ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ D i q) :
    ∃ H ∈ N, H ⊆ P.P ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, P.Le r p ∧ P.Le r q) ∧
      ∀ i ∈ I, ∃ p ∈ H, D i p := by
  have hp := P.P_mem
  have hw : aleph1In N ∈ N := aleph1In_mem
  have hdef : Definable2 N (fun i B ↦ ∀ p ∈ P.P, p ∈ B ↔ D i p) := by zfdef [hd]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hi (powersetIn_mem hp) hdef
    fun i hii ↦ by
      have him := trans hi hii
      exact ⟨ZFSet.sep (D i) P.P, (mem_powersetIn hp).mpr
        ⟨sep_mem_of_definable (by zfdef [hd]) hp, ZFSet.sep_subset⟩,
          fun p hp ↦ by simp [ZFSet.mem_sep, hp]⟩
  have hr := ran_mem hf
  obtain ⟨H, hm, hs, -, -, hdir, hall⟩ := hma P hsc _ hr
    (fun h ↦ hch (hasInjectionIn_trans (powersetIn_mem omega_mem) hr hw h
      (hasInjectionIn_trans hr hi hw (hasInjectionIn_ran_of_func hi hf hff)
        (hasInjectionIn_trans hi (prod_mem hw hw) hw (hasInjectionIn_of_subset hi hsub)
          (hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In)))))
    fun B hb p hpp ↦ by
      obtain ⟨i, hif⟩ := mem_ran.mp hb
      have hii := (ZFSet.pair_mem_prod.mp (hff.1 hif)).1
      obtain ⟨q, hq, hl, hd⟩ := h i hii p hpp
      rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hif]
      exact ⟨q, (he i hii q hq).mpr hd, hl⟩
  refine ⟨_, hm, hs, hdir, fun i hii ↦ ?_⟩
  obtain ⟨p, hph, hpd⟩ := hall _ (mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hii)⟩)
  exact ⟨p, hph, (he i hii p (hs hph)).mp hpd⟩

/-- Separation of all ground families with almost disjoint opposite traces. -/
theorem separate (hma : MartinAxiomSigmaCentredIn N) (hch : ¬ CHIn N)
    (ha : A ∈ N) (hc : C ∈ N) (hi : I ∈ N) (hk : K ∈ N)
    (hsc : nsvIsSigmaCentredIn N (nsvPoset N A C ha hc))
    (hsub : I ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) (h : Codes N A C I K)
    (hr : ∀ i j, ZFSet.pair i j ∈ R →
      ∃ b ∈ ZFSet.omega, ∀ n, ZFSet.pair i n ∈ K → ZFSet.pair j n ∈ K → n ∈ b) :
    Crossing.Separates N I R K := by
  intro X hx hxi Y hy hyi hxy
  have hd : Compatible K X Y := fun i hi j hj ↦ hr i j (hxy i hi j hj)
  have hd' : Compatible K Y X := fun j hj i hi ↦ by
    obtain ⟨b, hb, h⟩ := hd i hi j hj
    exact ⟨b, hb, fun n h₁ h₂ ↦ h n h₂ h₁⟩
  obtain ⟨Q, hQ, hmem, hle⟩ := restrict_order ha hc hx hy hsc
  let L := nsvFinSubsetsIn N (nsvTriplesIn N C)
  have hL : L ∈ N := nsvFinSubsetsIn_mem (nsvTriplesIn_mem hc)
  let D i p := ∃ F ∈ L, ∃ G ∈ L, p = ZFSet.pair F G ∧
    (i ∈ X → Has i F) ∧ (i ∈ Y → Has i G)
  have hdef : Definable2 N D := by unfold D Has; zfdef
  obtain ⟨H, hm, hs, hdir, hall⟩ := filter hma hch Q hQ hi hsub hdef fun i _ p hp ↦ by
    obtain ⟨F, hf, G, hg, rfl, hdis, hF, hG⟩ := (hmem p).mp hp
    have hap := (apart_iff h (enlarge hF hxi) (enlarge hG hyi)).mpr hdis
    obtain ⟨U, hu, hfu, hU, hu', hx'⟩ := add hc h hxi hd hf hg hF hG hap i
    obtain ⟨V, hv, hgv, hV, hv', hy'⟩ := add hc h hyi hd' hg hu hG hU
      (fun j h₁ h₂ ↦ hu' j h₂ h₁) i
    have hd := (apart_iff h (enlarge hU hxi) (enlarge hV hyi)).mp fun j h₁ h₂ ↦ hv' j h₂ h₁
    have hq := (hmem _).mpr ⟨U, hu, V, hv, rfl, hd, hU, hV⟩
    exact ⟨_, hq, (hle _ _ _ _ hq hp).mpr ⟨hfu, hgv⟩, U, hu, V, hv, rfl, hx', hy'⟩
  let U := ZFSet.sep (fun j ↦ ∃ p ∈ H, ∃ F ∈ L, ∃ G ∈ L,
    p = ZFSet.pair F G ∧ Marks K I F j) ZFSet.omega
  have hU : U ∈ N := sep_mem_of_definable (by unfold Marks; zfdef) omega_mem
  refine ⟨U, (mem_powersetIn omega_mem).mpr ⟨hU, ZFSet.sep_subset⟩, ?_, ?_⟩
  · intro i hii
    obtain ⟨_, hp, F, hf, G, hg, rfl, h, -⟩ := hall i (hxi hii)
    obtain ⟨k, hk, he⟩ := h hii
    exact ⟨k, hk, fun j hj hkj hK ↦ ZFSet.mem_sep.mpr
      ⟨hj, _, hp, F, hf, G, hg, rfl, i, hxi hii, k, hk, he, hK, ZFSet.mem_asymm hkj⟩⟩
  intro i hii
  obtain ⟨_, hp, F, -, G, -, rfl, -, hh⟩ := hall i (hyi hii)
  obtain ⟨k, hk, he⟩ := hh hii
  refine ⟨k, hk, fun j _ hkj hK hj ↦ ?_⟩
  obtain ⟨-, _, hq, B, -, E, -, rfl, z, hz, m, hm, he', hK', hn⟩ := ZFSet.mem_sep.mp hj
  obtain ⟨r, hr, hrp, hrq⟩ := hdir _ hp _ hq
  obtain ⟨U, -, V, -, rfl, hd, hU, hV⟩ := (hmem r).mp (hs hr)
  have hap := (apart_iff h (enlarge hU hxi) (enlarge hV hyi)).mpr hd
  exact hap j ⟨z, hz, m, hm, ((hle _ _ _ _ (hs hr) (hs hq)).mp hrq).1 he', hK', hn⟩
    ⟨i, hyi hii, k, hk, ((hle _ _ _ _ (hs hr) (hs hp)).mp hrp).2 he, hK,
      ZFSet.mem_asymm hkj⟩

end IntervalOrder

end TopologyByExample.Forcing.Dow
