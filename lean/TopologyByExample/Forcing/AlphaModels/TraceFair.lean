/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.FairIteration
public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.AlphaModels.StemFair
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerSouslin.Traces
import all TopologyByExample.Forcing.AlphaModels.FairIteration

/-!
# Two kinds of orders which keep fair sequences

A ccc order on `ω₁` with countable traces keeps fair sequences
(`keepsFair_of_countableTraces`): each name for a set of measures has countably many traces, and
one index serves for all of them. Copies of the poset of strings also keep fair sequences
(`keepsFair_of_isRealCopy`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X R O e : ZFSet.{u}}

/-- Countably many conditions suffice to meet all conditions which put a number into the named
set. -/
private theorem exists_predense {Q : ForcingPoset N} (hQ : HasCCC N Q) (hP : Q.P = aleph1In N)
    {Pos : ZFSet.{u}} (hPos : Pos ∈ N) : ∃ δ ∈ aleph1In N, ∀ j ∈ ZFSet.omega.{u},
      ∀ ζ ∈ aleph1In N, ZFSet.pair j ζ ∈ Pos →
        ∃ κ ∈ δ, ZFSet.pair j κ ∈ Pos ∧ Meets (aleph1In N) Q.le κ ζ := by
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hR := Q.le_mem
  refine exists_uniform (N := N) (I := ZFSet.omega) (P := fun j δ ↦ ∀ ζ ∈ aleph1In N,
    ZFSet.pair j ζ ∈ Pos → ∃ κ ∈ δ, ZFSet.pair j κ ∈ Pos ∧ ∃ ρ ∈ aleph1In N,
      ZFSet.pair ρ κ ∈ Q.le ∧ ZFSet.pair ρ ζ ∈ Q.le) hw isCountableIn_omega (by zfdef)
    (fun j hj ↦ ?_) fun j _ δ _ δ' hδ' hlt h ζ hζ hjζ ↦ ?_
  · have hjN := TransitiveModel.trans hw hj
    let S := ZFSet.sep (fun ζ ↦ ZFSet.pair j ζ ∈ Pos) (aleph1In N)
    have hS : S ∈ N := sep_mem_of_definable (by zfdef) hO
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS (hP ▸ ZFSet.sep_subset)
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := N) hAN
      (hP ▸ hAa.1) (hQ A hAN hAa)
    refine ⟨γ, hγ, fun ζ hζ hζj ↦ ?_⟩
    obtain ⟨κ, hκ, ρ, hρ, h1, h2⟩ := hAm ζ (ZFSet.mem_sep.mpr ⟨hζ, hζj⟩)
    exact ⟨κ, hb κ hκ, (ZFSet.mem_sep.mp (hAS hκ)).2, ρ, hP ▸ hρ, h2, h1⟩
  · obtain ⟨κ, hκ, h⟩ := h ζ hζ hjζ
    exact ⟨κ, (isOrdinal_aleph1In.mem hδ').isTransitive _ hlt hκ, h⟩

/-- A ccc order with countable traces keeps fair sequences. -/
theorem keepsFair_of_countableTraces {Q : ForcingPoset N} (hQ : HasCCC N Q)
    (hP : Q.P = aleph1In N) (htr : CountableTraces (aleph1In N) Q.le) (hX : X ∈ N)
    (hf : Fair N X (aleph1In N)) : KeepsFair N X Q.le := by
  intro Pos hPos hPm b ξ₀ hex
  have hO : aleph1In N ∈ N := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hR := Q.le_mem
  have hQ1 {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ Q.le) : ξ ∈ aleph1In N ∧ η ∈ aleph1In N :=
    hP ▸ ZFSet.pair_mem_prod.mp (Q.le_subset h)
  obtain ⟨δ, hδ, hpre⟩ := exists_predense hQ hP hPos
  obtain ⟨δ', hδ', ht⟩ := htr δ hδ
  have hδN := TransitiveModel.trans hO hδ
  have hδN' := TransitiveModel.trans hO hδ'
  obtain ⟨i, hi, hif, hii⟩ := isCountableIn_of_mem_aleph1In hδ'
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := N) Primrec₂.natPair
  -- the traces of the named set
  let Tr (ζ : ZFSet.{u}) (n : ℕ) : Prop :=
    ∃ κ ∈ δ, ZFSet.pair (zfNat n) κ ∈ Pos ∧ Meets (aleph1In N) Q.le κ ζ
  let S : Set ℕ := {c | ∃ n j, c = Nat.pair n j ∧ ∃ ζ ∈ δ', ZFSet.pair ζ (zfNat n) ∈ i ∧ Tr ζ j}
  have hS : S ∈ reals N := by
    refine mem_reals (P := fun c ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n j) c ∈ π ∧ ∃ ζ ∈ δ', ZFSet.pair ζ n ∈ i ∧ ∃ κ ∈ δ,
        ZFSet.pair j κ ∈ Pos ∧ ∃ ρ ∈ aleph1In N, ZFSet.pair ρ κ ∈ Q.le ∧ ZFSet.pair ρ ζ ∈ Q.le)
      (by zfdef) fun c ↦ ⟨?_, ?_⟩
    · rintro ⟨n, hn, j, hj, hp, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨n, j, (hpi _ _ _).mp hp, h⟩
    · rintro ⟨n, j, hc, h⟩
      exact ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega j, (hpi _ _ _).mpr hc, h⟩
  obtain ⟨ξ, hξ, hc⟩ := hf.sections hX b hS
  refine ⟨ξ, hξ, fun η hη hlt ζ hζ ↦ ?_⟩
  have hζ1 := (hQ1 hζ).1
  obtain ⟨ζ', hζ', htr⟩ := ht ζ hζ1
  have hTr (j : ℕ) : Tr ζ j ↔ Tr ζ' j :=
    exists_congr fun κ ↦ and_congr_right fun hκ ↦ and_congr_right fun _ ↦ htr κ hκ
  obtain ⟨n, hn⟩ := hif.2 ζ' hζ'
  replace hn := hn.1
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hif.1 hn)).2
  have hSn (j : ℕ) : Nat.pair n j ∈ S ↔ Tr ζ j := by
    rw [hTr]
    constructor
    · rintro ⟨n', j', he, ζ₁, hζ₁, hn', h⟩
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp he
      obtain rfl := hii _ hζ₁ _ hζ' _ (zfNat_mem_omega n) hn' hn
      exact h
    · exact fun h ↦ ⟨n, j, rfl, ζ', hζ', hn, h⟩
  obtain ⟨f, hfS, hl⟩ := hc n (fun m ↦ by
    obtain ⟨χ, hχ, f, hfm, hfP⟩ := hex ζ hζ m
    obtain ⟨κ, hκ, hκP, ρ, hρ, h1, h2⟩ := hpre _ (zfNat_mem_omega _) χ (hQ1 hχ).1 hfP
    exact ⟨f, hfm, (hSn _).mpr ⟨κ, hκ, hκP, ρ, hρ, h1, Q.le_trans h2 hχ⟩⟩) η hη hlt
  obtain ⟨κ, -, hκP, ρ, -, h1, h2⟩ := (hSn _).mp hfS
  exact ⟨ρ, h2, f, hPm _ _ _ hκP h1, hl⟩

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

end TopologyByExample.Forcing.SummableLaver
