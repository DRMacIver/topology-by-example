/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.AvoidFair
public import TopologyByExample.Forcing.AlphaModels.FairNames
public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept

/-!
# Fair sequences in finite support iterations with several kinds of iterands

A fair sequence of the ground model remains fair at every stage of a finite support iteration of
copies of the poset of strings, posets which avoid an ideal, and ccc posets with countable traces
(`fair_mixed`). An order which keeps fair sequences satisfies the condition for the general theorem
on finite support iterations (`FairTests.hitsBelow`), and copies of the poset of strings keep fair
sequences (`keepsFair_of_isRealCopy`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight RandomGuess Encodable CreatureQSet

section Orders

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X R O e : ZFSet.{u}}

/-- A copy of the poset of strings keeps fair sequences. -/
theorem keepsFair_of_isRealCopy (hcopy : IsRealCopy summablePoset N R O e) (hO : O ∈ N)
    (he : e ∈ N) (hRO : R ⊆ ZFSet.prod O O) (hX : X ∈ N) (hf : Fair N X (aleph1In N)) :
    KeepsFair N X R := by
  intro Pos hPos hPm b ξ₀ hex
  have h𝒩 : ArithClosed (reals N) := arithClosed_reals
  let A := stemRel N Pos O e
  have hA : A ∈ reals N := stemRel_mem hPos hO he
  obtain ⟨ξ, hξ, hc⟩ := hf.exists_index hX hA b
  refine ⟨ξ, hξ, fun η hη hξη ζ hζξ ↦ ?_⟩
  obtain ⟨hζ1, hξ₀1⟩ := ZFSet.pair_mem_prod.mp (hRO hζξ)
  obtain ⟨U, hU, hUc, hζU⟩ := hcopy.total ζ hζ1
  have hUc : Cond U := hUc
  obtain ⟨t, ht⟩ := hUc.1
  -- a condition with a prescribed stem and the union of two assignments
  have hunion {V V' : Set ℕ} (hV : V ∈ reals N) (hV' : V' ∈ reals N) (hs : Small V)
      (hs' : Small V') (v : List Str) : ∃ C ∈ reals N, Cond C ∧ IsStem C v ∧
        ∀ u, Av C u = Av V u ∪ Av V' u := by
    refine ⟨ofPair v fun u ↦ Av V u ∪ Av V' u, ofPair_mem h𝒩 v ?_, cond_ofPair v fun u ↦
      ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨hs u, hs' u⟩) (weight_union_le _ _),
      isStem_ofPair _ _, av_ofPair _ _⟩
    exact (Ar.or h𝒩 (ar_av h𝒩 hV) (ar_av h𝒩 hV')).of_iff fun _ ↦ Iff.rfl
  obtain ⟨⟨t', f⟩, hr, hfA, hl⟩ := hc t (fun m φ hφ hφs ↦ by
    obtain ⟨V, hV, hVc, hVt, hVa⟩ := hunion hφ hU hφs hUc.2 t
    obtain ⟨ζ₁, hζ₁, hζ₁V⟩ := hcopy.surj V hV hVc
    have hle : ZFSet.pair ζ₁ ζ ∈ R := (hcopy.le_iff _ hζ₁ _ hζ1 V hV U hU hVc hUc hζ₁V hζU).mpr
      ((le_iff_reach hVt ht).mpr ⟨fun u ↦ by rw [hVa]; exact Set.subset_union_right, .refl _ _⟩)
    obtain ⟨η', hη', f, hf, hjP⟩ := hex ζ₁ (hcopy.trans hζ₁ hζ1 hξ₀1 hle hζξ) m
    have hη'1 := (ZFSet.pair_mem_prod.mp (hRO hη')).1
    obtain ⟨V', hV', hVc', hηV⟩ := hcopy.total η' hη'1
    have hVc' : Cond V' := hVc'
    obtain ⟨t', ht'⟩ := hVc'.1
    have hle' := (le_iff_reach ht' hVt).mp
      ((hcopy.le_iff _ hη'1 _ hζ₁ V' hV' V hV hVc' hVc hηV hζ₁V).mp hη')
    exact ⟨(t', f), hle'.2.mono fun u ↦ by rw [hVa]; exact Set.subset_union_left, hf,
      t', f, rfl, η', hη'1, hjP, V', hV', hηV, ht', hVc'⟩) η hη hξη U hU hUc.2
  obtain ⟨t₁, f₁, he₁, ξ', hξ', hfξ, V, hV, hξV, hVt, hVc⟩ := hfA
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective he₁)
  obtain ⟨C, hC, hCc, hCt, hCa⟩ := hunion hU hV hUc.2 hVc.2 t'
  obtain ⟨ζ₂, hζ₂, hζ₂C⟩ := hcopy.surj C hC hCc
  refine ⟨ζ₂, (hcopy.le_iff _ hζ₂ _ hζ1 C hC U hU hCc hUc hζ₂C hζU).mpr
    ((le_iff_reach hCt ht).mpr ⟨fun u ↦ by rw [hCa]; exact Set.subset_union_left, hr⟩), f, ?_, hl⟩
  refine hPm _ _ _ hfξ ?_
  exact (hcopy.le_iff _ hζ₂ _ hξ' C hC V hV hCc hVc hζ₂C hξV).mpr ((le_iff_reach hCt hVt).mpr
    ⟨fun u ↦ by rw [hCa]; exact Set.subset_union_right, .refl _ _⟩)

/-- An order which keeps fair sequences satisfies the condition `HitsBelow` for the tests. -/
theorem FairTests.hitsBelow {b : ℕ} {E T : ZFSet.{u}} (h : FairTests X (aleph1In N) b E T)
    {Q : ForcingPoset N} (hk : KeepsFair N X Q.le) :
    HitsBelow N Q.P Q.le ZFSet.omega E T (aleph1In N) := by
  intro Y hY hYs hYd hYl
  have hl {ζ ζ' : ZFSet.{u}} (h : ZFSet.pair ζ ζ' ∈ Q.le) :=
    (ZFSet.pair_mem_prod.mp (Q.le_subset h)).1
  obtain ⟨ξ, hξ, hc⟩ := hk (ZFSet.pairSep (fun j ζ ↦ ZFSet.pair ζ j ∈ Y) ZFSet.omega Q.P)
    (pairSep_mem (by zfdef) omega_mem Q.P_mem) (fun j ζ ζ' hj hle ↦ by
      obtain ⟨hj, -, hY⟩ := pair_mem_pairSep.mp hj
      exact pair_mem_pairSep.mpr ⟨hj, hl hle, hYd _ _ _ hle hY⟩) b Q.one fun ζ hζ m ↦ by
      obtain ⟨f, hf, ζ', h1, h2⟩ := (h.far fun i ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧
        ZFSet.pair ζ' i ∈ Y).mp (fun e he ↦ by
          obtain ⟨ζ', h1, i, hi, h2⟩ := hYl ζ (hl hζ) e he
          exact ⟨i, hi, ζ', h1, h2⟩) m
      exact ⟨ζ', h1, f, hf, pair_mem_pairSep.mpr ⟨zfNat_mem_omega _, hl h1, h2⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt a ha ζ hζ ↦ ?_⟩
  obtain ⟨ζ', h1, f, hf, hf'⟩ := hc η hη hlt ζ (Q.le_one ζ hζ)
  obtain ⟨i, hi, θ, h2, h3⟩ := (h.hits (fun i ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧
    ZFSet.pair ζ' i ∈ Y) η hη).mpr ⟨f, ⟨ζ', h1, (pair_mem_pairSep.mp hf).2.2⟩, hf'⟩ a ha
  exact ⟨θ, h2, i, hi, h3⟩

end Orders

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A fair sequence of the ground model remains fair at every stage of an iteration of copies of
the poset of strings, copies of posets which avoid an ideal, and posets with countable traces. -/
theorem fair_mixed {X B : ZFSet.{u}} (hX : X ∈ M.carrier) (hB : B ∈ M.carrier)
    (h0 : Fair M.carrier X (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        (∃ e ∈ (M.extend _ hK).carrier, IsRealCopy summablePoset (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e) ∨
        (∃ S ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
          Avoid.IsCopy (Avoid.small (M.extend _ hK).carrier B S)
            (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
            (aleph1In M.carrier) e) ∨
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Fair (M.extend _ hG).carrier X (aleph1In M.carrier) := by
  choose E hE T hT ht using exists_fairTests hX (aleph1In_mem (M := M.carrier))
  refine (fair_iff ht).mpr ((fsFrame M.carrier).eventuallyHits (hb := hb) (hbf := hbf) hα
    (fun γ hγ _ ↦ fsIter_hasCCC M hb hbf γ hγ) hG omega_mem isCountableIn_omega hE hT aleph1In_mem
    isOrdinal_aleph1In ?_ ((fair_iff ht).mp h0) fun β hβ _ hgood hK h b ↦ ?_)
  · rw [← ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG]
    exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc
  have hf := (fair_iff ht).mpr h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β hβ') hK
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let Q := fsStagePoset M hb hbf hβ' (apply_mem_codomain hbf hβ) hgood.1 hK
  have hO : aleph1In M.carrier ∈ (M.extend _ hK).carrier := hsub aleph1In_mem
  have hk (hk : KeepsFair (M.extend _ hK).carrier X Q.le) :=
    FairTests.hitsBelow (h1.symm ▸ ht b) hk
  rw [h1] at hk
  rcases (hbook β hβ).2 _ hK with ⟨e, he, hc⟩ | ⟨S, hS, e, he, hc⟩ | htr
  · exact hk (keepsFair_of_isRealCopy hc hO he nameValue_subset (hsub hX) (h1.symm ▸ hf))
  · exact hk (hc.keepsFair (hsub hB) hS hO Q.le_mem he nameValue_subset (hsub hX) (h1.symm ▸ hf))
  · obtain ⟨hQ, hQt⟩ := fsStagePoset_traces M hb hbf hβ hgood hK htr
    refine hQt.hitsBelow hQ omega_mem isCountableIn_omega (hsub (hT b)) hO isOrdinal_aleph1In ?_
      (h b)
    rw [← h1]
    exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc

end TopologyByExample.Forcing.SummableLaver
