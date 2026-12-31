/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.QSetIteration.Stage
import TopologyByExample.Forcing.Souslin.Levels
import TopologyByExample.Forcing.SouslinFree.Preserve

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

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A monotone table read by a generic filter on a ccc order with countable traces
has countably many ground-model trace covers. -/
theorem HasCCC.exists_trace_cover {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q : ForcingPoset N} {I x Y : ZFSet.{u}} {H : Set ZFSet.{u}} (hQ : HasCCC N Q)
    (hO : Q.P = aleph1In N) (htr : CountableTraces Q.P Q.le)
    (hsub : ∀ p ∈ H, p ∈ Q.P)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q)
    (hmeet : ∀ D ∈ N, (∀ p ∈ Q.P, ∃ q ∈ D, q ∈ Q.P ∧ Q.Le q p) → ∃ p ∈ H, p ∈ D)
    (hI : I ∈ N) (hc : IsCountableIn N I) (hY : Y ∈ N)
    (hYd : ∀ p ∈ Q.P, ∀ q ∈ Q.P, ∀ i, Q.Le q p → ZFSet.pair p i ∈ Y → ZFSet.pair q i ∈ Y)
    (hYx : ∀ i ∈ I, i ∈ x ↔ ∃ q ∈ H, ZFSet.pair q i ∈ Y) :
    ∃ E ∈ N, ∃ δ ∈ Q.P, ∀ A ∈ N, (∀ i ∈ A, i ∈ I ∧ i ∉ x) → ∃ ζ ∈ δ,
      (∀ i ∈ I, i ∈ x → ZFSet.pair ζ i ∈ E) ∧ ∀ i ∈ A, ZFSet.pair ζ i ∉ E := by
  have hW := Q.P_mem
  let R := Q.le
  have hR : R ∈ N := Q.le_mem
  obtain ⟨B, hB, hBP, hBc, hpre⟩ := hQ.exists_predense hI hc hY
  obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hB (hO ▸ hBP) hBc
  rw [← hO] at hδ
  obtain ⟨δ', hδ', hrep⟩ := htr δ hδ
  let P (ζ i : ZFSet.{u}) := ∃ κ ∈ δ, ZFSet.pair κ i ∈ Y ∧ Meets Q.P R κ ζ
  have hP : Definable2 N P := ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and
    (pureDelta0_meets 5 6 0 1))).toDefinable2 (M := N) [δ, Y, Q.P, R]
      (by simp [trans hW hδ, hY, hW, hR])).of_iff fun _ _ ↦ Iff.rfl
  have hE {ζ i : ZFSet.{u}} (hζ : ζ ∈ Q.P) (hi : i ∈ I) :
      ZFSet.pair ζ i ∈ ZFSet.pairSep P Q.P I ↔ P ζ i := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, _, b, _, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h, fun h ↦ ⟨ζ, hζ, i, hi, rfl, h⟩⟩
  refine ⟨_, pairSep_mem hP hW hI, δ', hδ', fun A hA hAx ↦ ?_⟩
  -- a condition of the generic filter below which no point of `A` enters `x`
  let D := ZFSet.sep (fun η ↦ (∃ i ∈ A, ZFSet.pair η i ∈ Y) ∨ ∀ ρ ∈ Q.P,
    ZFSet.pair ρ η ∈ R → ∀ i ∈ A, ZFSet.pair ρ i ∉ Y) Q.P
  have hD : D ∈ N := sep_mem_of_definable ((((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
    (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.ball 2
      (PureDelta0.pair_mem 1 0 4).not)))).toDefinable1 (M := N) [A, Y, Q.P, R]
      (by simp [hA, hY, hW, hR])).of_iff fun _ _ ↦ Iff.rfl) hW
  obtain ⟨q, hqG, hqD⟩ := hmeet _ hD fun ζ hζ ↦ by
    by_cases h : ∃ ρ ∈ Q.P, ZFSet.pair ρ ζ ∈ R ∧ ∃ i ∈ A, ZFSet.pair ρ i ∈ Y
    · obtain ⟨ρ, hρ, hρζ, h⟩ := h
      exact ⟨ρ, ZFSet.mem_sep.mpr ⟨hρ, .inl h⟩, hρ, hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr fun ρ hρ hρζ i hi hY ↦ h ⟨ρ, hρ, hρζ, i, hi, hY⟩⟩, hζ,
        Q.le_refl ζ hζ⟩
  obtain ⟨hζ, hqD⟩ := ZFSet.mem_sep.mp hqD
  have hav := hqD.resolve_left fun ⟨i, hiA, h⟩ ↦
    (hAx i hiA).2 ((hYx i (hAx i hiA).1).mpr ⟨q, hqG, h⟩)
  obtain ⟨ζ', hζ', ht⟩ := hrep _ hζ
  have ho : Q.P.IsOrdinal := hO.symm ▸ isOrdinal_aleph1In
  have hζ'1 := ho.isTransitive _ hδ' hζ'
  have hPe {i : ZFSet.{u}} : P ζ' i ↔ P q i :=
    exists_congr fun κ ↦ and_congr_right fun hκ ↦ and_congr_right fun _ ↦ (ht κ hκ).symm
  refine ⟨ζ', hζ', fun i hiI hix ↦ (hE hζ'1 hiI).mpr (hPe.mpr ?_), fun i hiA h ↦ ?_⟩
  · obtain ⟨q', hq'G, hq'Y⟩ := (hYx i hiI).mp hix
    obtain ⟨r, hrG, hrq, hrq'⟩ := hdir q hqG q' hq'G
    have hρ := hsub _ hrG
    obtain ⟨κ, hκ, hκi, σ, hσ, h1, h2⟩ := hpre i hiI _ hρ
      (hYd _ (hsub _ hq'G) _ hρ _ hrq' hq'Y)
    exact ⟨κ, hb κ hκ, hκi, σ, hσ, h1, Q.le_trans h2 hrq⟩
  · obtain ⟨κ, hκ, hκi, ρ, hρ, h1, h2⟩ := hPe.mp ((hE hζ'1 (hAx i hiA).1).mp h)
    exact hav ρ hρ h2 i hiA (hYd _ (ho.isTransitive _ hδ hκ) _ hρ _ h1 hκi)

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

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
  have hil := B.index_lt hβ
  have hi := B.index_succ hβ
  have hcc := B.hasCCC hil
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hcc hK
  let Q := fsStagePoset M B.mem B.func hil (name_mem hβ) hgood.1 hK
  have hQ : HasCCC N Q :=
    (fsIter_isCCC_iff M B.mem B.func hil (name_mem hβ) hgood.1 hcc).mp hgood.2 _ hK
  have hcN : IsCountableIn N I := let ⟨e, he, hi⟩ := hc; ⟨e, hMN he, hi⟩
  obtain ⟨Y, hY, hYd, hYx⟩ := exists_succ_table hβ hgood hG hK hI hx
  let J := fsFrame M.carrier
  let H := J.coord (genericSet (B.poset hi) G) β
  obtain ⟨-, hsub, -, -, hdir, hmeet⟩ := J.stage_filter (hb := B.mem) (hbf := B.func) hβ
    hi (ZFSet.mem_insert _ _) hgood hG hK
  refine hQ.exists_trace_cover (H := {ξ | ξ ∈ H}) h1.symm htr (fun _ h ↦ hsub h)
    hdir hmeet (hMN hI) hcN hY (fun _ _ _ _ _ ↦ hYd _ _ _) fun i hiI ↦
      (hYx i hiI).trans ⟨?_, ?_⟩
  · rintro ⟨q, hq, hd, h⟩
    exact ⟨_, (J.mem_coord (P := B.poset hi) hG.subset).mpr
      ⟨(dom_apply hi (hG.subset hq) hd).1, q, hq, (dom_apply hi (hG.subset hq) hd).2⟩, h⟩
  · rintro ⟨ξ, hξ, h⟩
    obtain ⟨-, q, hq, hξq⟩ := (J.mem_coord (P := B.poset hi) hG.subset).mp hξ
    have hf := ((mem_fsDomain (B.index_mem hi)).mp (hG.subset hq)).2.2.1
    exact ⟨q, hq, mem_dom.mpr ⟨ξ, hξq⟩, (apply_eq_of_mem hf hξq).symm ▸ h⟩

end Book

end TopologyByExample.Forcing
