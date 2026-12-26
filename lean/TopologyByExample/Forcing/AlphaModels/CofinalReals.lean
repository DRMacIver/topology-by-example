/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.SummableReals
public import TopologyByExample.Forcing.AlphaModels.RealBook
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.HechlerIteration.Preserve
public import TopologyByExample.Forcing.AlphaModels.Catching
public import TopologyByExample.Forcing.AlphaModels.SummableStems
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Strings
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.RandomGuess.Uniformity
import all TopologyByExample.Forcing.AlphaModels.SummableReals

/-!
# The reals added if the poset of strings is used cofinally often

In a finite support iteration of length `ω₂` which uses the poset of strings cofinally often, each
family of `ℵ₁` reals belongs to a stage at which this poset is used. So neither the bounding number
nor the covering number of the meagre ideal is `ℵ₁` in the final model, and there is an `ω`-hitting
family without a hitting subfamily of size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet
open scoped ENNReal

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- If an iteration of length `ω₂` uses the poset of strings cofinally often, then in the final
model neither the bounding number nor the covering number of the meagre ideal is `ℵ₁`, and any `ℵ₁`
thin sets of strings can be escaped. -/
theorem not_bounding_not_meagreCovering_escapes_of_cofinal
    (hcof : ∀ α₀ ∈ aleph2In M.carrier, ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α ∧
      Avoid.AlwaysRealCopy summablePoset M hb hbf (apply book α) hα)
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      EscapesIn (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h𝒦 : ArithClosed (reals (M.extend _ hG).carrier) := arithClosed_reals
  have hwi {B : ZFSet.{u}} (hB : B ∈ M.carrier) (hc : IsCountableIn M.carrier B) :
      HasInjectionIn M.carrier B (aleph1In M.carrier) :=
    hasInjectionIn_trans hB hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hres {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β) :=
    fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ isOrdinal_aleph2In.isTransitive _ hβ h) hG
  -- a later stage at which the poset of strings is used
  have hlate {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
      ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        (M.extend _ (hres hβ)).carrier ⊆ (M.extend _ (hres hα)).carrier ∧
        Avoid.AlwaysRealCopy summablePoset M hb hbf (apply book α) hα := by
    obtain ⟨α, hα, hβα, hc⟩ := hcof β hβ
    have hs := (isOrdinal_aleph2In.mem hα).isTransitive _ hβα
    refine ⟨α, hα, fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert_of_mem _ hβ) hs (hres hβ) (hres hα) (Set.ext fun p ↦
        ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩), hc⟩
    exact fsDomain_mono (TransitiveModel.trans aleph2In_mem hβ)
      (TransitiveModel.trans aleph2In_mem hα) hs h.2
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨F, hF, hFi, hFs, hFu⟩
    have hww := prod_mem hw hw
    obtain ⟨β₀, hβ₀, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf hww (hwi hww
      (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)) hG hF
      (fun f hf ↦ (mem_powersetIn (hsub hww)).mpr ⟨(mem_omegaFunsIn.mp (hFs hf)).1,
        (mem_omegaFunsIn.mp (hFs hf)).2.1⟩) hFi
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    obtain ⟨h, hh, hhg⟩ := exists_omegaFun (f := fun n ↦ (g n).length) (by
      obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
          ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals (M.extend _ hG).carrier) fun p : ℕ × ℕ ↦ ∃ k : Str, Q (p.1, k) ∧
          k.length = p.2 := by arith h𝒦 [hQ]
      simp only [← hQi] at this
      exact this.of_iff fun p ↦ by simp)
    obtain ⟨f, hf, hn⟩ := hFu h hh
    have hfβ := hββ (hFβ f hf)
    obtain ⟨f', hfa, hf'⟩ := exists_fun_of_mem hfβ (mem_omegaFunsIn.mp (hFs hf)).2
    obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg hfa
    refine hn ⟨zfNat m, zfNat_mem_omega m, fun n hn hmn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have hmn : m ≤ n := by
      by_contra hlt
      exact ZFSet.mem_irrefl _ (hmn (zfNat_mem_iff.mpr (not_le.mp hlt)))
    rw [hhg, hf']
    exact (isOrdinal_omega.mem (zfNat_mem_omega _)).isTransitive _ (zfNat_mem_iff.mpr (hm n hmn))
  · rintro ⟨F, hF, hFi, hFn, hFc⟩
    obtain ⟨β₀, hβ₀, hFβ⟩ := fsIter_aleph1_subset_stage M hb hbf rndBinSeqs_mem
      (hwi rndBinSeqs_mem isCountableIn_rndBinSeqs) hG hF
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hF hT,
        (hFn T hT).1⟩) hFi
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    obtain ⟨c, hc, hcs⟩ := exists_point (V := (M.extend _ hG).carrier)
      (x := fun i ↦ hd (g i)) (by
        obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
          ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
        have : Ar (reals (M.extend _ hG).carrier) fun n : ℕ ↦ ∃ k : Str, Q (n, k) ∧
            hd k = true := by arith h𝒦 [hQ, primrec_hd]
        simp only [← hQi] at this
        exact this.of_iff fun p ↦ by simp)
    obtain ⟨T, hT, hcT⟩ := hFc c hc
    have hTβ := hββ (hFβ T hT)
    obtain ⟨-, hTn⟩ := hFn T hT
    obtain ⟨n, hn⟩ := hS.exists_seg_notMem arithClosed_reals hSg (T := {s | toSet s ∈ T})
      (ar_toSet hTβ) fun s ↦ by
      obtain ⟨t, ht, hst, htT⟩ := hTn _ (toSet_mem s)
      obtain ⟨t, rfl⟩ := exists_toSet ht
      exact ⟨t, toSet_subset.mp hst, htT⟩
    exact hn (hcT _ (toSet_mem _) ((hcs _).mpr (by simp)))
  · intro D hD hDω hD1
    obtain ⟨β₀, hβ₀, hDβ⟩ := fsIter_aleph1_subset_stage M hb hbf hw (hwi hw isCountableIn_omega)
      hG hD (fun x hx ↦ hDω hx) hD1
    obtain ⟨β, hβ, hββ, hcp⟩ := hlate hβ₀
    obtain ⟨g, hg, S, hS, hSg⟩ := exists_generic M hb hbf hβ
      (hcp.stageGood _ M hb hbf (apply_mem_codomain hbf hβ)).1 hcp hG
      (hres hβ)
    refine ⟨{n | ∃ i : ℕ, n = encode (g i)}, ?_, ?_, fun T hT hTu ↦ ?_⟩
    · obtain ⟨Q, hQ, hQi⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals (M.extend _ hG).carrier) Q ∧
        ∀ n k, g n = k ↔ Q (n, k) := ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
      have : Ar (reals (M.extend _ hG).carrier) fun n : ℕ ↦ ∃ (i : ℕ) (k : Str), Q (i, k) ∧
          n = encode k := by arith h𝒦 [hQ]
      simp only [← hQi, exists_eq_left'] at this
      simpa [Ar] using this
    · obtain ⟨m, hm⟩ := hS.dominates arithClosed_reals hSg (f := fun n ↦ n)
        (Ar.eq arithClosed_reals .fst .snd)
      intro hfin
      obtain ⟨B, hB⟩ := ((hfin.preimage
        (encode_injective (α := Str)).injOn).image List.length).bddAbove
      have h1 := hm (max m B) (le_max_left _ _)
      have h2 := hB ⟨g (max m B), ⟨_, rfl⟩, rfl⟩
      exact absurd (h1.trans_le h2) (le_max_right _ _).not_gt
    · have hTβ : T ∈ reals (M.extend _ (hres hβ)).carrier := hββ (hDβ _ hT)
      obtain ⟨m, hm⟩ := hS.eventually_avoids arithClosed_reals hSg (T := {s | encode s ∈ T}) (by
        have h1 : Ar (reals (M.extend _ (hres hβ)).carrier) fun n : ℕ ↦ n ∈ T := by
          simpa [Ar] using hTβ
        exact h1.comp arithClosed_reals (f := fun s : Str ↦ encode s) .encode)
        hTu
      refine ((Set.finite_Iio m).image fun i ↦ encode (g i)).subset ?_
      rintro _ ⟨⟨i, rfl⟩, hi⟩
      exact ⟨i, not_le.mp fun h ↦ hm i h hi, rfl⟩

end TopologyByExample.Forcing.SummableLaver
