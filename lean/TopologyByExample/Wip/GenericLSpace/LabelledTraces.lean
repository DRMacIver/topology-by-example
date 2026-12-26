/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.GenericLSpace.Traces
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.SouslinFree.Preserve

/-!
# Posets with countably many traces keep catching with labels

Let `r` be a relation on `ω₁ × I` whose rows catch a family `E` of subsets of the countable set `I`,
with labels in `Z` and countably many neighbourhoods. A ccc poset with countably many traces keeps
this property. Let `Y` be a name for a set of pairs of an index and a label. Countably many
conditions suffice to decide whether `i` belongs to a row whose label is in the neighbourhood `O`,
for all `i` and `O`. So it is enough to consider the pairs which are forced into `Y` by conditions
with one trace on this countable set.

Finite support iterations can combine these posets with those that have clustered colourings, or
linked colourings with labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

section Table

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Z F I r E T : ZFSet.{u}}

/-- For a poset with countably many traces, densely many conditions decide the name in one of the
two ways. -/
private theorem exists_covers_or_bounds_labelled (Q : ForcingPoset N) (hQ : Q.P = aleph1In N)
    (hccc : HasCCC N Q) (hZ : Z ∈ N) (hF : F ∈ N) (hI : I ∈ N)
    (hIc : IsCountableIn N (ZFSet.prod I F)) (hr : r ∈ N) (hEI : ∀ e ∈ E, e ⊆ I) (hT : T ∈ N)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ Q.le → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (htrace : CountableTraces (aleph1In N) Q.le)
    (h : CatchesLabelled (aleph1In N) Z F r E N) {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ aleph1In N) :
    ∃ q ∈ aleph1In N, ZFSet.pair q η₀ ∈ Q.le ∧
      (CoversAt (aleph1In N) Z F r E Q.le T q ∨ BoundsAt (aleph1In N) Z Q.le T q) := by
  obtain ⟨W, hWe⟩ : ∃ W, W = aleph1In N := ⟨_, rfl⟩
  have hW : W ∈ N := hWe ▸ aleph1In_mem
  have hηN := trans aleph1In_mem hη₀
  have hR := Q.le_mem
  obtain ⟨R, hRe⟩ : ∃ R, R = Q.le := ⟨_, rfl⟩
  rw [← hRe] at hR
  by_cases hno : BoundsAt (aleph1In N) Z Q.le T η₀
  · exact ⟨η₀, hη₀, Q.le_refl _ (hQ ▸ hη₀), .inr hno⟩
  -- the pairs `(i, O)` put into the set by a condition
  obtain ⟨r', hr'e⟩ : ∃ r', r' = ZFSet.pairSep (fun q w ↦ ∃ i ∈ I, ∃ O ∈ F, w = ZFSet.pair i O ∧
      ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y)
        W (ZFSet.prod I F) := ⟨_, rfl⟩
  have hIF := prod_mem hI hF
  have hr' : r' ∈ N := hr'e ▸ pairSep_mem (by
    unfold Definable2
    definable_terms) hW hIF
  have hr'm {q i O : ZFSet.{u}} (hi : i ∈ I) (hO : O ∈ F) : ZFSet.pair q (ZFSet.pair i O) ∈ r' ↔
      q ∈ W ∧ ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair ξ i ∈ r ∧
        ∀ n ∈ O, n ∉ y := by
    rw [hr'e, Filling.pair_mem_pairSep]
    refine ⟨fun ⟨hq, _, i', _, O', _, he, h⟩ ↦ ?_, fun ⟨hq, h⟩ ↦
      ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩, i, hi, O, hO, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hq, h⟩
  obtain ⟨T', hT'e⟩ : ∃ T', T' = ZFSet.pairSep (fun p q ↦ p = q) W W := ⟨_, rfl⟩
  have hT' : T' ∈ N := hT'e ▸ pairSep_mem (by
    unfold Definable2
    definable_terms) hW hW
  have hputs {q i O : ZFSet.{u}} (hi : i ∈ I) (hO : O ∈ F) :
      Puts (aleph1In N) r' T' (ZFSet.pair i O) q ↔ q ∈ W ∧ ∃ ξ ∈ W, ∃ y ∈ Z,
        ZFSet.pair q (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y := by
    rw [← hr'm hi hO]
    refine ⟨fun ⟨ξ, _, h1, h2⟩ ↦ ?_, fun h ↦ ?_⟩
    · rw [hT'e, Filling.pair_mem_pairSep] at h1
      obtain ⟨-, -, rfl⟩ := h1
      exact h2
    · have hq := ((hr'm hi hO).mp h).1
      exact ⟨q, hWe ▸ hq, hT'e ▸ Filling.pair_mem_pairSep.mpr ⟨hq, hq, rfl⟩, h⟩
  obtain ⟨α, hα, hread⟩ := exists_readers Q hQ hccc hIF hIc hr' hT'
  obtain ⟨δ, hδ, hδt⟩ := htrace α hα
  rw [← hWe] at h
  rw [← hWe, ← hRe] at hno hδt hread
  rw [← hWe] at hη₀ hputs hα hδ
  have hαN := trans hW hα
  have hδN := trans hW hδ
  -- one trace is enough
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W
  have hA : A ∈ N := sep_mem' hW (by definable_terms)
  have hRn : Definable2 N (fun n ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, (∀ κ ∈ α, (∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧
      ZFSet.pair ρ z ∈ R) ↔ ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ n ∈ R) ∧
        ZFSet.pair z η₀ ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T) := by
    unfold Definable2
    definable_terms
  obtain ⟨n, hn, hnu⟩ := exists_unbounded_piece (N := N) hδN
    (isCountableIn_of_mem_aleph1In (hWe ▸ hδ)) hA hRn
    (fun β hβ ↦ by
      by_contra! hb
      exact hno ⟨β, hWe ▸ hβ, fun ζ hζ hle ξ hξ y hy h ↦
        hb ξ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, ζ, hζ, hle, h⟩)⟩) (hWe ▸ ZFSet.sep_subset)
    fun ξ hξ ↦ by
      obtain ⟨-, y, hy, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨n, hn, h⟩ := hδt z hz
      exact ⟨n, hn, y, hy, z, hz, h, h1, h2⟩
  have hnN := trans hδN hn
  let Y := ZFSet.pairSep (fun ξ y ↦ ∃ z ∈ W, (∀ κ ∈ α, (∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧
      ZFSet.pair ρ z ∈ R) ↔ ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ n ∈ R) ∧
        ZFSet.pair z η₀ ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W Z
  have hY : Y ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hW hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h Y hY (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, ⟨y, hy, h⟩, hβξ⟩ := hnu β (hWe ▸ hβ)
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, p, hp, hpn, hpη, hpT⟩ := Filling.pair_mem_pairSep.mp hηy
  rw [← hRe] at hTd ⊢
  have htr {a b c : ZFSet.{u}} (h1 : ZFSet.pair a b ∈ R) (h2 : ZFSet.pair b c ∈ R) :
      ZFSet.pair a c ∈ R := by
    rw [hRe] at *
    exact Q.le_trans h1 h2
  rw [← hWe]
  refine ⟨p, hp, hpη, .inl ⟨η, hη, y, hy, hpT, e, he, fun O hO ha i hi q hq hqp ↦ ?_⟩⟩
  have hiI := hEI e he hi
  obtain ⟨k, hk, hkr, ρ, hρ, hρk, hρq⟩ := hread _ (ZFSet.pair_mem_prod.mpr ⟨hiI, hO⟩) q hq
  rcases hkr with h1 | hno
  · obtain ⟨-, ξ, hξ, y', hy', h1, h2⟩ := (hputs hiI hO).mp h1
    exact ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hTd _ _ _ hρk h1, h2⟩
  · obtain ⟨ξ, y', hξY, hri, ha'⟩ := hcov O hO ha i hi
    obtain ⟨hξ, hy', z, hz, hzn, -, hzT⟩ := Filling.pair_mem_pairSep.mp hξY
    obtain ⟨σ, hσ, hσk, hσz⟩ := (hzn k hk).mpr ((hpn k hk).mp ⟨ρ, hρ, hρk, htr hρq hqp⟩)
    exact (hno σ hσ hσk ((hputs hiI hO).mpr
      ⟨hσ, ξ, hξ, y', hy', hTd _ _ _ hσz hzT, hri, ha'⟩)).elim

end Table

namespace Book

variable {M : CTM.{u}} {B : Book M} {Z F I r E : ZFSet.{u}}

/-- The relation used at every stage has a clustered colouring, or a linked colouring with labels,
or countable traces. -/
@[expose] def TracedAt (B : Book M) (d : EscapeData.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
      (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Linked d (B.rel hβ K) c e) ∨
      CountableTraces (aleph1In M.carrier) (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the ground model, with labels, then they do
so in the extension by each stage. -/
theorem catchesLabelled_extend_traced {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hB : B.TracedAt d) (hr : r ∈ M.carrier) (hE : E ∈ M.carrier)
    (hEI : ∀ e ∈ E, e ⊆ I) (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hIF := prod_mem hI hd.F
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  -- No new subsets of `I × F` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ ZFSet.prod I d.F → C ∈ (M.extend _ hK).carrier) :
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih β hβ _ _ hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr)
        (hMK hE) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.of_no_new hMG hW1 hd.Z hd.F hI hr hE hEI fun C hC hCI ↦ no_new_zero hG hIF hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
      have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
        fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
      obtain ⟨hrefl, -, htr⟩ :=
        (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ)).mp hgood.1 _ hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ⟨c, hc, e, he, hL⟩ | ht
      · exact catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦
          hcol.exists_covers_or_bounds h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs hrefl htr hTd
            (hs.mono hMK) hβc hη
      · refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE)
          fun T hT hTd η hη ↦ ?_
        have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
          (hW.symm ▸ hrefl) hTd (hW.symm ▸ hβc) (hW.symm ▸ hη)
        rwa [hW] at this
      · have hccc := (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ) hgood.1
          (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ))).mp hgood.2 _ hK
        refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE)
          fun T hT hTd η hη ↦ ?_
        have := exists_covers_or_bounds_labelled (T := T) (fsStagePoset M B.mem B.func
          (B.index_lt hβ) (name_mem hβ) hgood.1 hK) h1.symm hccc (hMK hd.Z) (hMK hd.F) (hMK hI)
            (hIc.in_larger_model hMK) (hMK hr) hEI hT hTd (h1.symm ▸ ht) (h1.symm ▸ hβc)
              (h1.symm ▸ hη)
        rwa [h1] at this
    · exact hnn β hm hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hIF hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hIc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
