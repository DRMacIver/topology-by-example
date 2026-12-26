/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ShortMathias.Model
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer024

/-!
# Uniformity of the short mixed iteration

In the construction of `ShortMathias.Model` choose the poset before
the generic. The levels depend on the generic. At each successor the
restriction to the preceding level agrees with the direct restriction
of the whole generic, so the reals added there work at that level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Signed

open TransitiveModel CompactnessFails

theorem mixed_poset (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧
      ∀ G (hG : IsGeneric P G), ∃ V : ZFSet.{u} → Set ZFSet.{u},
        (∀ W ∈ M.carrier, IsBinarySouslinTreeIn M.carrier W →
          IsBinarySouslinTreeIn (M.extend P hG).carrier W) ∧
        IsLevels M.carrier (M.extend P hG).carrier V ∧
        ∀ β ∈ aleph1In (M.extend P hG).carrier,
          Frame.AddsReals (V β) (M.extend P hG).carrier β := by
  let I := Frame.short M.carrier
  have hL : I.L = aleph1In M.carrier := rfl
  have hLi := ZFSet.mem_insert I.L I.L
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  obtain ⟨book, hb, hbf, h⟩ := I.exists_hechler_mathias_book (omega_subset_alephNatIn 2)
    (hasInjectionIn_card_prod_self aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    fun book hb hbf α hα hP K hK ↦ by
      have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ hP
        (Frame.hasInjectionIn_conds_short (ZFSet.mem_insert_of_mem _ hα)) hpow hK).1
      rwa [ccc_aleph2In_eq M _ hP hK] at h
  have hall (α) (hα : α ∈ insert I.L I.L) :=
    I.ccc hb hbf α hα fun β hβ _ ↦ (h β hβ).2.1 _
  have hccc := hall _ hLi
  refine ⟨I.poset book hb hbf I.L hLi, hccc, Frame.hasInjectionIn_conds_short hLi, fun G hG ↦ ?_⟩
  have h1 : aleph1In (M.extend _ hG).carrier = I.L := ccc_aleph1In_eq M _ hccc hG
  refine ⟨I.level G, fun W hW hWT ↦ ?_, I.isLevels hb hbf hL hall hG, ?_⟩
  · exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hW hWT
      (I.prod_ccc hb hbf _ (b3SouslinTreePoset_hasCCC W hW hWT) _ hLi
        fun β hβ _ ↦ (h β hβ).2.1 _) hG
  rw [h1]
  intro β hβ
  have hs : insert β β ∈ I.L := (isLimitOrdinal_aleph1In (M := M.carrier)).2.2 β hβ
  have hsi := ZFSet.mem_insert_of_mem I.L hs
  have hβi := ZFSet.mem_insert_of_mem I.L hβ
  have hK := I.iter_generic_restrict hb hbf hLi hsi (I.stage_subset hsi) hG
  have hK' := I.iter_generic_restrict hb hbf hLi hβi (I.stage_subset hβi) hG
  have hr : I.res (I.res G (insert β β)) β = I.res G β := by
    ext p
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hβ)
      (trans I.L_mem hs) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) h.2⟩, h.2⟩⟩
  have hK'' : IsGeneric (I.before hb hbf hβ) (I.res (I.res G (insert β β)) β) := hr ▸ hK'
  have hsub : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
    I.extend_subset hb hbf hLi hsi (I.stage_subset hsi) hK hG rfl
  have hlev : (M.extend _ hK'').carrier = I.level G β := by
    change genericExtension _ _ _ = genericExtension _ _ _
    rw [hr]
    rfl
  have hadd := h.exists_reals hβ hsi hK hK''
  rw [← hlev]
  constructor
  · intro hl
    obtain ⟨⟨g, hg, h1⟩, c, hc, h2⟩ := hadd.1 hl
    obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨hcN, hcf⟩ := mem_cantorRealsIn.mp hc
    exact ⟨⟨g, mem_omegaFunsIn.mpr ⟨hsub hgN, hgf⟩, h1⟩, c,
      mem_cantorRealsIn.mpr ⟨hsub hcN, hcf⟩, h2⟩
  · intro hn
    obtain ⟨Y, hY, hu⟩ := hadd.2 hn
    exact ⟨Y, hsub hY, hu⟩

end TopologyByExample.Forcing.Signed
