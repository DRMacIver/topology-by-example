/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Preservation.Hitting
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Orders with countable traces

The trace of a condition `ζ` on a set `A` of conditions is the set of the members of `A` which are
compatible with `ζ`. An order has *countable traces* if for each countable set `A` there are only
countably many traces on `A`. Countable orders have this property, and so have the orders which
specialise a tree with countable antichains by finite functions.

* `CountableTraces`: the property for a relation on `ω₁`, which is absolute.
* `HasCountableTraces`: the property for a poset of a model.
* `HasCountableTraces.hitsBelow`: a ccc poset with countable traces keeps each sequence which hits
  the large subsets of a countable set `I`.

For the last result, let `Y` be a table which is a name for a large set. By the countable chain
condition there is a countable set `A` of conditions such that each condition which forces `i ∈ I`
into the named set is compatible with a member of `A` which does so. For a condition `ζ` consider
the set of those `i` which some member of `A` compatible with `ζ` forces into the named set. It
is large and depends only on the trace of `ζ` on `A`. So one point of the sequence serves for all
these sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Two conditions have a common lower bound for the relation `R` on `W`. -/
@[expose] def Meets (W R κ ζ : ZFSet.{u}) : Prop :=
  ∃ ρ ∈ W, ZFSet.pair ρ κ ∈ R ∧ ZFSet.pair ρ ζ ∈ R

/-- The relation `R` on the ordinal `W` has countable traces: for each `δ` in `W`, the conditions
below some `δ'` in `W` represent all traces on `δ`. -/
@[expose] def CountableTraces (W R : ZFSet.{u}) : Prop :=
  ∀ δ ∈ W, ∃ δ' ∈ W, ∀ ζ ∈ W, ∃ ζ' ∈ δ', ∀ κ ∈ δ, Meets W R κ ζ ↔ Meets W R κ ζ'

/-- The existence of a common lower bound is a bounded formula. -/
theorem pureDelta0_meets (W R κ ζ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Meets (ρ W) (ρ R) (ρ κ) (ρ ζ)) :=
  PureDelta0.bex W ((PureDelta0.pair_mem 0 (κ + 1) (R + 1)).and
    (PureDelta0.pair_mem 0 (ζ + 1) (R + 1)))

/-- Countable traces are expressed by a bounded formula. -/
theorem pureDelta0_countableTraces (W R : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CountableTraces (ρ W) (ρ R)) :=
  PureDelta0.ball W (PureDelta0.bex (W + 1) (PureDelta0.ball (W + 2) (PureDelta0.bex 1
    (PureDelta0.ball 3 ((pureDelta0_meets (W + 5) (R + 5) 0 2).iff
      (pureDelta0_meets (W + 5) (R + 5) 0 1))))))

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The full relation has countable traces. -/
theorem countableTraces_full :
    CountableTraces (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  intro δ hδ
  have hm {κ ζ : ZFSet.{u}} (hκ : κ ∈ aleph1In N) (hζ : ζ ∈ aleph1In N) :
      Meets (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) κ ζ :=
    ⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hκ⟩, ZFSet.pair_mem_prod.mpr ⟨h0, hζ⟩⟩
  refine ⟨insert ∅ ∅, isLimitOrdinal_aleph1In.2.2 _ h0, fun ζ hζ ↦ ⟨∅, ZFSet.mem_insert _ _,
    fun κ hκ ↦ ?_⟩⟩
  have hκ := isOrdinal_aleph1In.isTransitive _ hδ hκ
  exact iff_of_true (hm hκ hζ) (hm hκ h0)

/-- For each countable set `A` of conditions there are countably many conditions which represent
all the traces on `A`, that is all sets of the members of `A` compatible with some condition. -/
@[expose] def HasCountableTraces (K : Set ZFSet.{u}) [TransitiveModel K] (Q : ForcingPoset K) :
    Prop :=
  ∀ A ∈ K, A ⊆ Q.P → IsCountableIn K A → ∃ L ∈ K, L ⊆ Q.P ∧ IsCountableIn K L ∧
    ∀ p ∈ Q.P, ∃ q ∈ L, ∀ k ∈ A, Q.Compat k p ↔ Q.Compat k q

/-- A poset on `ω₁` has countable traces if its order has. -/
theorem CountableTraces.hasCountableTraces {Q : ForcingPoset N} (hQ : Q.P = aleph1In N)
    (h : CountableTraces (aleph1In N) Q.le) : HasCountableTraces N Q := by
  intro A hA hAQ hAc
  obtain ⟨δ, hδ, hAδ⟩ := exists_bound_of_isCountableIn_aleph1 hA (hQ ▸ hAQ) hAc
  obtain ⟨δ', hδ', ht⟩ := h δ hδ
  refine ⟨δ', trans aleph1In_mem hδ', hQ ▸ isOrdinal_aleph1In.isTransitive _ hδ',
    isCountableIn_of_mem_aleph1In hδ', fun p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := ht p (hQ ▸ hp)
  refine ⟨q, hq, fun k hk ↦ ?_⟩
  have := hpq k (hAδ k hk)
  rwa [Meets, Meets, ← hQ] at this

namespace HasCCC

variable {Q : ForcingPoset N}

/-- In each row of a table with values in a countable set, countably many conditions suffice to
meet all the others. -/
theorem exists_predense (hQ : HasCCC N Q) {I Y : ZFSet.{u}} (hI : I ∈ N)
    (hIc : IsCountableIn N I) (hY : Y ∈ N) :
    ∃ A ∈ N, A ⊆ Q.P ∧ IsCountableIn N A ∧ ∀ i ∈ I, ∀ p ∈ Q.P, ZFSet.pair p i ∈ Y →
      ∃ k ∈ A, ZFSet.pair k i ∈ Y ∧ Q.Compat k p := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hAM := antichainsIn_mem Q
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable hI hAM (P := fun i B ↦
      (∀ k ∈ B, ZFSet.pair k i ∈ Y) ∧ ∀ p ∈ Q.P, ZFSet.pair p i ∈ Y → ∃ k ∈ B, ∃ w ∈ Q.P,
        ZFSet.pair w p ∈ Q.le ∧ ZFSet.pair w k ∈ Q.le) (by zfdef) fun i hi ↦ by
    have hiN := trans hI hi
    obtain ⟨B, hB, hBS, hBm⟩ := exists_max_antichain_in_subset Q
      (S := ZFSet.sep (fun p ↦ ZFSet.pair p i ∈ Y) Q.P)
      (sep_mem_of_definable (by zfdef) hP) ZFSet.sep_subset
    exact ⟨B, hB, fun k hk ↦ (ZFSet.mem_sep.mp (hBS hk)).2, fun p hp hpi ↦
      hBm p (ZFSet.mem_sep.mpr ⟨hp, hpi⟩)⟩
  have hFi {i : ZFSet.{u}} (hi : i ∈ I) := (mem_antichainsIn Q).mp (apply_mem_codomain hFf hi)
  have hR : Definable2 N fun i k ↦ k ∈ apply F i := by zfdef
  refine ⟨ZFSet.sep (fun k ↦ ∃ i ∈ I, k ∈ apply F i) Q.P, sep_mem_of_definable (by zfdef) hP,
    ZFSet.sep_subset, isCountableIn_biUnion hI hP hIc hR fun i hi ↦ ?_, fun i hi p hp hpi ↦ ?_⟩
  · have hiN := trans hI hi
    exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hP) (hFi hi).1
      (fun q hq ↦ (ZFSet.mem_sep.mp hq).2) (hQ _ (hFi hi).1 (hFi hi).2)
  · obtain ⟨k, hk, w, hw, hwp, hwk⟩ := (h i hi).2 p hp hpi
    exact ⟨k, ZFSet.mem_sep.mpr ⟨(hFi hi).2.1 hk, i, hi, hk⟩, (h i hi).1 k hk, w, hw, hwk, hwp⟩

end HasCCC

/-- The iterand at a good stage is ccc, and it has countable traces if its order has. -/
theorem fsStagePoset_traces (M : CTM.{u}) {book β : ZFSet.{u}} (hb : book ∈ M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hb hbf β
      (ZFSet.mem_insert_of_mem _ hβ)) K)
    (ht : CountableTraces (aleph1In M.carrier) (fsEvalRel M.carrier (apply book β)
      (genericSet (fsIterPoset M.carrier book hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) K))) :
    let Q := fsStagePoset M hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ)
      hgood.1 hK
    HasCCC (M.extend _ hK).carrier Q ∧ HasCountableTraces (M.extend _ hK).carrier Q := by
  have hc := fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)
  have h1 := ccc_aleph1In_eq M _ hc hK
  exact ⟨(fsIter_isCCC_iff M hb hbf _ (apply_mem_codomain hbf hβ) hgood.1 hc).mp hgood.2 K hK,
    CountableTraces.hasCountableTraces h1.symm (h1.symm ▸ ht)⟩

/-- **Countable traces keep sequences.** A ccc poset with countable traces satisfies the condition
`HitsBelow` for each sequence which the model keeps. -/
theorem HasCountableTraces.hitsBelow {Q : ForcingPoset N} (ht : HasCountableTraces N Q)
    (hQ : HasCCC N Q) {I E T O : ZFSet.{u}} (hI : I ∈ N) (hIc : IsCountableIn N I) (hT : T ∈ N)
    (hO : O ∈ N) (hOo : ZFSet.IsOrdinal O)
    (hOb : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ ξ ∈ O, K ⊆ ξ) (h : EventuallyHits N I E T O) :
    HitsBelow N Q.P Q.le I E T O := by
  intro Y hY hYs hYd hYl
  have hP := Q.P_mem
  have hle := Q.le_mem
  obtain ⟨A, hA, hAP, hAc, hpre⟩ := hQ.exists_predense hI hIc hY
  obtain ⟨L, hL, hLP, hLc, hrep⟩ := ht A hA hAP hAc
  obtain ⟨ξ, hξ, hhit⟩ := exists_bound_of_definable hO omega_mem hOb hL hLc
    (R := fun q ξ ↦ ∀ η ∈ O, ξ ∈ η → ∀ a ∈ ran T, ZFSet.pair η a ∈ T → ∃ i ∈ a, i ∈ I ∧
      ∃ k ∈ A, ZFSet.pair k i ∈ Y ∧ ∃ w ∈ Q.P, ZFSet.pair w k ∈ Q.le ∧ ZFSet.pair w q ∈ Q.le)
    (by zfdef) fun q hq ↦ by
      have hqN := trans hL hq
      obtain ⟨ξ, hξ, hc⟩ := h (ZFSet.sep (fun i ↦ ∃ k ∈ A, ZFSet.pair k i ∈ Y ∧ ∃ w ∈ Q.P,
        ZFSet.pair w k ∈ Q.le ∧ ZFSet.pair w q ∈ Q.le) I) (sep_mem_of_definable (by zfdef) hI)
        ZFSet.sep_subset fun e he ↦ by
          obtain ⟨p, hpq, i, hi, hpi⟩ := hYl q (hLP hq) e he
          obtain ⟨hp, hiI⟩ := ZFSet.pair_mem_prod.mp (hYs hpi)
          obtain ⟨k, hk, hki, w, hw, hwk, hwp⟩ := hpre i hiI p hp hpi
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨hiI, k, hk, hki, w, hw, hwk, Q.le_trans hwp hpq⟩⟩
      refine ⟨ξ, hξ, fun η hη hlt a _ ha ↦ ?_⟩
      obtain ⟨i, hi, hi'⟩ := hc η hη hlt a ha
      exact ⟨i, hi, ZFSet.mem_sep.mp hi'⟩
  refine ⟨ξ, hξ, fun η hη hlt a ha p hp ↦ ?_⟩
  obtain ⟨q, hq, hpq⟩ := hrep p hp
  obtain ⟨ξ', hξ', hc⟩ := hhit q hq
  obtain ⟨i, hi, -, k, hk, hki, hkq⟩ :=
    hc η hη ((hOo.mem hη).isTransitive _ hlt hξ') a (mem_ran.mpr ⟨η, ha⟩) ha
  obtain ⟨w, -, hwk, hwp⟩ := (hpq k hk).mpr hkq
  exact ⟨w, hwp, i, hi, hYd _ _ _ hwk hki⟩

end TopologyByExample.Forcing
