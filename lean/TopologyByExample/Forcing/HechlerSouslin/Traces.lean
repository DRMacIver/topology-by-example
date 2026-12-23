/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Iterands with countable traces

The trace of a condition `ζ` of a poset on `ω₁` on a set `δ` of conditions is the set of members
of `δ` compatible with `ζ`. The poset has *countable traces* if for each `δ < ω₁` there are only
countably many traces on `δ`. This is an absolute property of the order.

Let `N[H]` be an extension by a ccc poset with countable traces, and let `x` be a subset of a
countable set in `N[H]`. Then countably many supersets of `x`, listed in `N`, suffice to
separate `x` from each set of `N` disjoint from it. The superset for a condition `ζ` consists of the
points which some condition in a countable set `δ` compatible with `ζ` puts into `x`. It
depends only on the trace of `ζ` on `δ`. So properties of the form "each set in `N` which covers
`x` meets some set of a given family", such as splitting, unboundedness and the Luzin property,
pass from `N` to `N[H]`.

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

/-- The full relation has countable traces. -/
theorem countableTraces_full {N : Set ZFSet.{u}} [TransitiveModel N] :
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

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- In each row of a table with values in a countable set, countably many conditions suffice to
meet all the others. -/
private theorem exists_predense (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {I Y : ZFSet.{u}}
    (hI : I ∈ (M.extend _ hK).carrier) (hc : IsCountableIn (M.extend _ hK).carrier I)
    (hY : Y ∈ (M.extend _ hK).carrier) :
    ∃ δ ∈ aleph1In M.carrier, ∀ i ∈ I, ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ i ∈ Y →
      ∃ κ ∈ δ, ZFSet.pair κ i ∈ Y ∧ Meets (aleph1In M.carrier) (B.rel hβ (B.res G β)) κ ζ := by
  let N := (M.extend _ hK).carrier
  replace hI : I ∈ N := hI
  replace hY : Y ∈ N := hY
  have hil := B.index_lt hβ
  have hcc := fsIter_hasCCC M B.mem B.func β hil
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1N : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hcc hK
  have hW : aleph1In M.carrier ∈ N := hMN aleph1In_mem
  let Q := fsStagePoset M B.mem B.func hil (name_mem hβ) hgood.1 hK
  have hQ : HasCCC N Q :=
    (fsIter_isCCC_iff M B.mem B.func hil (name_mem hβ) hgood.1 hcc).mp hgood.2 _ hK
  have hRN : B.rel hβ (B.res G β) ∈ N := Q.le_mem
  have hR : Definable2 N (fun i γ ↦ ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair ζ i ∈ Y →
      ∃ κ ∈ γ, ZFSet.pair κ i ∈ Y ∧
        Meets (aleph1In M.carrier) (B.rel hβ (B.res G β)) κ ζ) :=
    ((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 2
      ((PureDelta0.pair_mem 0 2 5).and (pureDelta0_meets 4 6 0 1))))).toDefinable2 (M := N)
      [aleph1In M.carrier, Y, B.rel hβ (B.res G β)] (by simp [hW, hY, hRN])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound hI hc hR fun i hi ↦ by
    let S := ZFSet.sep (fun ζ ↦ ZFSet.pair ζ i ∈ Y) (aleph1In M.carrier)
    have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N)
      [i, Y] (by simp [trans hI hi, hY])).of_iff fun _ _ ↦ Iff.rfl) hW
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
    obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (M := N) hAN
      (h1N.symm ▸ hAa.1) (hQ A hAN hAa)
    refine ⟨γ, hγ, fun ζ hζ hζi ↦ ?_⟩
    obtain ⟨κ, hκ, ρ, hρ, h1, h2⟩ := hAm ζ (ZFSet.mem_sep.mpr ⟨hζ, hζi⟩)
    exact ⟨κ, hb κ hκ, (ZFSet.mem_sep.mp (hAS hκ)).2, ρ, hρ, h2, h1⟩
  rw [h1N] at hδ
  refine ⟨δ, hδ, fun i hi ζ hζ hζi ↦ ?_⟩
  obtain ⟨γ, hγ, hs⟩ := h i hi
  obtain ⟨κ, hκ, h⟩ := hs ζ hζ hζi
  exact ⟨κ, (isOrdinal_aleph1In.mem hδ).isTransitive _ hγ hκ, h⟩

/-- **Trace covers.** Let the iterand at the good stage `β` have countable traces, and let `x` be
a subset of the countable set `I` in the next stage. There is a countable sequence of sets in the
model at stage `β`, the sections of `E`, such that each set of that model disjoint from `x` is
disjoint from a section which includes `x`. -/
theorem exists_trace_cover (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (htr : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    {I x : ZFSet.{u}} (hI : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hx : x ∈ (M.extend _ hG).carrier) :
    ∃ E ∈ (M.extend _ hK).carrier, ∃ δ ∈ aleph1In M.carrier,
      ∀ A ∈ (M.extend _ hK).carrier, (∀ i ∈ A, i ∈ I ∧ i ∉ x) → ∃ ζ ∈ δ,
        (∀ i ∈ I, i ∈ x → ZFSet.pair ζ i ∈ E) ∧ ∀ i ∈ A, ZFSet.pair ζ i ∉ E := by
  let N := (M.extend _ hK).carrier
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW : aleph1In M.carrier ∈ N := hMN aleph1In_mem
  let Q := fsStagePoset M B.mem B.func hil (name_mem hβ) hgood.1 hK
  let R := B.rel hβ (B.res G β)
  have hR : R ∈ N := Q.le_mem
  have hcN : IsCountableIn N I := let ⟨e, he, hi⟩ := hc; ⟨e, hMN he, hi⟩
  obtain ⟨Y, hY, hYd, hYx⟩ := exists_succ_table hβ hgood hG hK hI hx
  replace hY : Y ∈ N := hY
  obtain ⟨δ, hδ, hpre⟩ := exists_predense hβ hgood hK (hMN hI) hcN hY
  obtain ⟨δ', hδ', hrep⟩ := htr δ hδ
  let P (ζ i : ZFSet.{u}) := ∃ κ ∈ δ, ZFSet.pair κ i ∈ Y ∧ Meets (aleph1In M.carrier) R κ ζ
  have hP : Definable2 N P := ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and
    (pureDelta0_meets 5 6 0 1))).toDefinable2 (M := N) [δ, Y, aleph1In M.carrier, R]
      (by simp [trans hW hδ, hY, hW, hR])).of_iff fun _ _ ↦ Iff.rfl
  have hE {ζ i : ZFSet.{u}} (hζ : ζ ∈ aleph1In M.carrier) (hi : i ∈ I) :
      ZFSet.pair ζ i ∈ ZFSet.pairSep P (aleph1In M.carrier) I ↔ P ζ i := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h, fun h ↦ ⟨ζ, hζ, i, hi, rfl, h⟩⟩
  refine ⟨_, pairSep_mem hP hW (hMN hI), δ', hδ', fun A hA hAx ↦ ?_⟩
  replace hA : A ∈ N := hA
  -- a condition of the generic filter below which no point of `A` enters `x`
  let D := ZFSet.sep (fun η ↦ (∃ i ∈ A, ZFSet.pair η i ∈ Y) ∨ ∀ ρ ∈ aleph1In M.carrier,
    ZFSet.pair ρ η ∈ R → ∀ i ∈ A, ZFSet.pair ρ i ∉ Y) (aleph1In M.carrier)
  have hD : D ∈ N := sep_mem_of_definable ((((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
    (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.ball 2
      (PureDelta0.pair_mem 1 0 4).not)))).toDefinable1 (M := N) [A, Y, aleph1In M.carrier, R]
      (by simp [hA, hY, hW, hR])).of_iff fun _ _ ↦ Iff.rfl) hW
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK hD fun ζ hζ ↦ by
    by_cases h : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ∃ i ∈ A, ZFSet.pair ρ i ∈ Y
    · obtain ⟨ρ, hρ, hρζ, h⟩ := h
      exact ⟨ρ, ZFSet.mem_sep.mpr ⟨hρ, .inl h⟩, hρ, hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr fun ρ hρ hρζ i hi hY ↦ h ⟨ρ, hρ, hρζ, i, hi, hY⟩⟩, hζ,
        Q.le_refl ζ hζ⟩
  obtain ⟨hζ, hqD⟩ := ZFSet.mem_sep.mp hqD
  have hav := hqD.resolve_left fun ⟨i, hiA, h⟩ ↦
    (hAx i hiA).2 ((hYx i (hAx i hiA).1).mpr ⟨q, hqG, hqd, h⟩)
  obtain ⟨ζ', hζ', ht⟩ := hrep _ hζ
  have hζ'1 := isOrdinal_aleph1In.isTransitive _ hδ' hζ'
  have hPe {i : ZFSet.{u}} : P ζ' i ↔ P (apply q β) i :=
    exists_congr fun κ ↦ and_congr_right fun hκ ↦ and_congr_right fun _ ↦ (ht κ hκ).symm
  refine ⟨ζ', hζ', fun i hiI hix ↦ (hE hζ'1 hiI).mpr (hPe.mpr ?_), fun i hiA h ↦ ?_⟩
  · obtain ⟨q', hq'G, hq'd, hq'Y⟩ := (hYx i hiI).mp hix
    obtain ⟨r, hrG, hrq, hrq'⟩ := hG.directed hqG hq'G
    have hrK := restrict_mem_res hi hil hs hG hrG
    have hrd : β ∈ dom r := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp
      hrq).2.2.1 hqd
    have hρ := (dom_apply hi (hG.subset hrG) hrd).1
    obtain ⟨κ, hκ, hκi, σ, hσ, h1, h2⟩ := hpre i hiI _ hρ
      (hYd _ _ _ (rel_of_le hβ hgood hK hrq' hq'd hrK) hq'Y)
    exact ⟨κ, hκ, hκi, σ, hσ, h1, Q.le_trans h2 (rel_of_le hβ hgood hK hrq hqd hrK)⟩
  · obtain ⟨κ, hκ, hκi, ρ, hρ, h1, h2⟩ := hPe.mp ((hE hζ'1 (hAx i hiA).1).mp h)
    exact hav ρ hρ h2 i hiA (hYd _ _ _ h1 hκi)

end Book

end TopologyByExample.Forcing
