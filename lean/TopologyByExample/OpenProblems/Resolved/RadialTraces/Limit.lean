/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Step
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.Preserve
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.TowerQSet.Narrow

/-!
# Narrow families from an intermediate stage

This relative version of TowerQSet.Narrow uses the limit argument of Dow (1997).
Project a real name to a countable cofinal set of stages. A section from an
earlier model meeting all the projections infinitely often meets the real
infinitely often, by amalgamating above the support of a condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Book Hechler Tower

variable {M : CTM.{u}} {b : Book M} {α δ A F : ZFSet.{u}} {G : Set ZFSet.{u}}

private def Project (P F β : ZFSet.{u}) (G : Set ZFSet.{u}) (j : ZFSet.{u}) :=
  ∃ q ∈ P, ZFSet.pair q j ∈ F ∧ restrict q β ∈ G

private theorem projected_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {P K g : ZFSet.{u}} (hP : P ∈ N) (hF : F ∈ N) (hg : g ∈ N) (hK : K ∈ N) :
    ∃ W ∈ N, ∀ β ∈ K, ∀ j ∈ ZFSet.omega.{u},
      ZFSet.pair β j ∈ W ↔ Project P F β {q | q ∈ g} j := by
  have hd : Definable2 N (fun β j ↦ ∃ q ∈ P, ZFSet.pair q j ∈ F ∧
      ∃ r ∈ g, r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and
      (PureDelta0.bex 5 (delta0_isRestrict 0 1 2)))).toDefinable2 (M := N) [P, F, g]
        (by simp [hP, hF, hg])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨_, pairSep_mem hd hK omega_mem, fun β hβ j hj ↦
    Filling.pair_mem_pairSep.trans ?_⟩
  constructor
  · rintro ⟨-, -, q, hq, hqF, r, hr, he⟩
    obtain rfl := isRestrict_iff.mp he
    exact ⟨q, hq, hqF, hr⟩
  · rintro ⟨q, hq, hqF, hr⟩
    exact ⟨hβ, hj, q, hq, hqF, _, hr, isRestrict_iff.mpr rfl⟩

private theorem projected_real (hα : b.Index α)
    (hF : F ∈ M.carrier) {β : ZFSet.{u}} (hβ : β ∈ α)
    (hK : IsGeneric (b.poset (b.index_of_mem hα hβ)) (b.res G β)) :
    ∃ Y ∈ (M.extend _ hK).carrier, ∀ j ∈ ZFSet.omega.{u},
      j ∈ Y ↔ Project (b.poset hα).P F β G j := by
  have hi := b.index_of_mem hα hβ
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hβM := hs (b.index_mem hi)
  obtain ⟨W, hW, hw⟩ := projected_mem (hs (b.poset hα).P_mem) (hs hF)
    (genericSet_mem_genericExtension _ hK.toIsFilter) (singleton_mem hβM)
  refine ⟨_, sec_mem hW omega_mem hβM, fun j hj ↦ ZFSet.mem_sep.trans
    ((and_iff_right hj).trans ((hw β (ZFSet.mem_singleton.mpr rfl) j hj).trans ?_))⟩
  refine exists_congr fun q ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦ ?_
  exact (mem_genericSet hK.subset).trans
    ⟨fun h ↦ h.1, fun h ↦ ⟨h, restrict_mem_domain hα hi (b.subset_of_mem hα hβ) hq⟩⟩

private theorem projection_hit (hα : b.Index α) (hG : IsGeneric (b.poset hα) G)
    (hδ : δ ∈ α) (hD : IsGeneric (b.poset (b.index_of_mem hα hδ)) (b.res G δ))
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hD).carrier) (hF : F ∈ M.carrier)
    (h : ∀ p ∈ G, ∃ β ∈ α, δ ⊆ β ∧ p ∈ fsDomain M.carrier β ∧
      Often fun j ↦ j ∈ Y ∧ Project (b.poset hα).P F β G j) :
    Often fun j ↦ j ∈ Y ∧ ∃ q ∈ G, ZFSet.pair q j ∈ F := by
  let P := b.poset hα
  have hi := b.index_of_mem hα hδ
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨D, hd, -, he⟩ := exists_decisions M _ hD hY hw
  intro m hm
  by_contra hn
  let E := ZFSet.sep (fun r ↦ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
    (∃ q ∈ P.P, ZFSet.pair q j ∈ F ∧ ZFSet.pair r q ∈ P.le) ∧
      ∃ s ∈ fsDomain M.carrier δ, ZFSet.pair s j ∈ D ∧ ZFSet.pair r s ∈ P.le) P.P
  have hE : E ∈ M.carrier := by
    have raw := PureDelta0.bex.{u} 1 ((PureDelta0.mem 3 0).and
      ((PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.pair_mem 2 0 7))).and
        (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.pair_mem 2 0 7)))))
    refine sep_mem_of_definable ((raw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, m, P.P, F, P.le, fsDomain M.carrier δ, D] ?_).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hw, trans hw hm, P.P_mem, hF, P.le_mem, (b.poset hi).P_mem, hd⟩
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun r hr hrG ↦ by
      obtain ⟨-, j, hj, hmj, ⟨q, hq, hqF, hrq⟩, s, hs, hsD, hrs⟩ := ZFSet.mem_sep.mp hr
      have hsG := hG.upward hrG (domain_mono hα hi (b.subset_of_mem hα hδ) hs) hrs
      exact hn ⟨j, hj, hmj, (he j hj).mpr ⟨s, ⟨hsG, hs⟩, hsD⟩, q, hG.upward hrG hq hrq, hqF⟩
  obtain ⟨β, hβ, hδβ, hpβ, ho⟩ := h p hp
  have hj := b.index_of_mem hα hβ
  have hs := b.subset_of_mem hα hβ
  have hK := res_generic hα hj hs hG
  obtain ⟨j, hjw, hmj, hjY, q, hq, hqF, hqG⟩ := ho m hm
  obtain ⟨s, hsg, hsD⟩ := (he j hjw).mp hjY
  have hsβ := domain_mono hj hi hδβ hsg.2
  obtain ⟨t, ht, htp, hts⟩ := hK.directed (show p ∈ b.res G β from ⟨hp, hpβ⟩)
    (show s ∈ b.res G β from ⟨hsg.1, hsβ⟩)
  obtain ⟨v, hv, hvt, hvq⟩ := hK.directed ht
    (show restrict q β ∈ b.res G β from ⟨hqG, restrict_mem_domain hα hj hs hq⟩)
  obtain ⟨hr, -, hrv, hrq⟩ := fsIter_compat_of_le_restrict (book := b.f) hα hj hs hq hv.2 hvq
  have hle {x} (hx : x ∈ fsDomain M.carrier β) (hl : (b.poset hj).Le t x) :=
    (fsIter_le_iff_of_mem (book := b.f) hα hj hs hv.2 hx).mpr ((b.poset hj).le_trans hvt hl)
  exact hav _ hr (P.le_trans hrv (hle hpβ htp)) (ZFSet.mem_sep.mpr
    ⟨hr, j, hjw, hmj, ⟨q, hq, hqF, hrq⟩, s, hsg.2, hsD, P.le_trans hrv (hle hsβ hts)⟩)

/-- At a limit of countable cofinality we need only countably many projections.
Their bounds can be chosen uniformly inside the limit extension. -/
theorem narrow_limit (hα : b.Index α) (hG : IsGeneric (b.poset hα) G)
    (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) (hδ : δ ∈ α)
    (hD : IsGeneric (b.poset (b.index_of_mem hα hδ)) (b.res G δ))
    (hA : A ∈ (M.extend _ hD).carrier)
    {K : ZFSet.{u}} (hK : K ∈ M.carrier) (hKc : IsCountableIn M.carrier K)
    (hKs : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    (ih : ∀ β, ∀ hβ : β ∈ α, δ ⊆ β →
      ∀ hL : IsGeneric (b.poset (b.index_of_mem hα hβ)) (b.res G β),
        Narrow (M.extend _ hL).carrier A (aleph1In M.carrier)) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  let P := b.poset hα
  have o := b.index_ordinal hα
  have hi := b.index_of_mem hα hδ
  have hsub := extend_mono hα hi (b.subset_of_mem hα hδ) hG hD
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ccc_aleph1In_eq M _ (fsIter_hasCCC M b.mem b.func α hα) hG
  obtain ⟨F, hF, -, he⟩ := exists_decisions M _ hG hx omega_mem
  obtain ⟨W, hW, hw⟩ := projected_mem (hs P.P_mem) (hs hF)
    (genericSet_mem_genericExtension _ hG.toIsFilter) (hs hK)
  have hm {β j} (hβ : β ∈ K) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair β j ∈ W ↔ Project P.P F β G j :=
    (hw β hβ j hj).trans (exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ mem_genericSet hG.subset)
  -- Ignore the projections before the starting model.
  let L := ZFSet.sep (fun β ↦ δ ⊆ β) K
  have hl : L ∈ M.carrier := sep_mem_of_definable (((PureDelta0.subset 1 0).toDefinable1
    (M := M.carrier) [δ] (by simp [b.index_mem hi])).of_iff fun _ _ ↦ Iff.rfl) hK
  have hlc : IsCountableIn M.carrier L :=
    isCountableIn_of_subset hl hK ZFSet.sep_subset hKc
  obtain ⟨ξ, hξ, hξ'⟩ := Tower.exists_uniform_index (hsub hA) (hs hl)
    (let ⟨f, hf, h⟩ := hlc; ⟨f, hs hf, h⟩) hW fun β hβ hoW ↦ by
      obtain ⟨hβK, hδβ⟩ := ZFSet.mem_sep.mp hβ
      have hj := b.index_of_mem hα (hKs hβK)
      have hL := res_generic hα hj (b.subset_of_mem hα (hKs hβK)) hG
      obtain ⟨Y, hY, hy⟩ := projected_real hα hF (hKs hβK) hL
      obtain ⟨ξ, hξ, ht⟩ := ih β (hKs hβK) hδβ hL Y hY (hoW.mono fun j hj h ↦
        (hy j hj).mpr ((hm hβK hj).mp h))
      rw [h1]
      exact ⟨ξ, hξ, fun η hη hg ↦ (ht η hη hg).mono fun j hj h ↦
        ⟨h.1, (hm hβK hj).mpr ((hy j hj).mp h.2)⟩⟩
  rw [h1] at hξ hξ'
  refine ⟨ξ, hξ, fun η hη hξη ↦ ?_⟩
  have hηM := trans (M := M.carrier) aleph1In_mem hη
  have hηD := subset_genericExtension _ hD.one_mem hηM
  have hh := projection_hit hα hG hδ hD (sec_mem hA omega_mem hηD) hF fun p hp ↦ by
    obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain (b.index_mem hα)).mp (hG.subset hp)
    obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit o h0 hlim (fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
    obtain ⟨β, hβ, hβγ⟩ : ∃ β ∈ K, β ∉ γ ∪ δ := by
      by_contra! h
      exact hcof _ (union_mem_of_isOrdinal o hγ hδ) h
    have sub {a} (ha : a ∈ α) (hn : β ∉ a) : a ⊆ β := by
      rcases (o.mem ha).mem_trichotomous (o.mem (hKs hβ)) with h | rfl | h
      exacts [(o.mem (hKs hβ)).isTransitive _ h, fun _ h ↦ h, (hn h).elim]
    have hδβ := sub hδ fun h ↦ hβγ (ZFSet.mem_union.mpr (.inr h))
    have hγβ := sub hγ fun h ↦ hβγ (ZFSet.mem_union.mpr (.inl h))
    have hj := b.index_of_mem hα (hKs hβ)
    have hba := b.subset_of_mem hα (hKs hβ)
    refine ⟨β, hKs hβ, hδβ, (mem_fsDomain_iff_dom_subset (b.index_mem hj) (b.index_mem hα)
      hba).mpr ⟨hG.subset hp, hpγ.trans hγβ⟩, ?_⟩
    have hoff : Often fun j ↦ ZFSet.pair β j ∈ W := ho.mono fun j hjw hx ↦ by
      obtain ⟨q, hq, hqF⟩ := (he j hjw).mp hx
      exact (hm hβ hjw).mpr ⟨q, hG.subset hq, hqF, (restrict_mem_res hα hj hba hG hq).1⟩
    exact (hξ' η hη hξη β (ZFSet.mem_sep.mpr ⟨hβ, hδβ⟩) hoff).mono fun j hj h ↦
      ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, (hm hβ hj).mp h.2⟩
  exact hh.mono fun j hj h ↦ ⟨(ZFSet.mem_sep.mp h.1).2, (he j hj).mpr h.2⟩

end TopologyByExample.Forcing.Dow
