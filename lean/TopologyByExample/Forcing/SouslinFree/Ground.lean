/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Preservation.ContinuumBound

/-!
# Catching sequences under the continuum hypothesis

Assume the continuum hypothesis. A Luzin set gives a sequence of reals whose initial segments catch
the cones. For the second case let `r` be a relation between `ω₁` and a countable set `I`, and list
the subsets of `I` as `U_δ` for `δ < ω₁`. For each `δ` choose `g(δ) > δ` with `r_{g(δ)} ⊆ U_δ`, if
there is one. The set `A` of closure points of `g` is unbounded and contains no value of `g`. If `Y`
is unbounded, let `U_δ` be the union of the rows with index in `Y`. Then `g(δ) ∉ A`, and the row of
`g(δ)` is contained in `U_δ`. Hence `r` catches its rows with index outside `A`.

The continuum hypothesis holds at all stages before `ω₂` of a finite support iteration over a model
of the continuum hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Under the continuum hypothesis there is an unbounded set `A` such that the relation `r` catches
its rows with index outside `A`. -/
theorem exists_catches_rowsOff (hCH : CHIn N) {I r : ZFSet.{u}} (hI : I ∈ N)
    (hc : IsCountableIn N I) (hr : r ∈ N) :
    ∃ A ∈ N, A ⊆ aleph1In N ∧ (∀ β ∈ aleph1In N, ∃ ξ ∈ A, β ∈ ξ) ∧
      Catches (aleph1In N) r (rowsOff (aleph1In N) I r A) N := by
  have hW := aleph1In_mem (M := N)
  have hω := omega_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hPI := powersetIn_mem hI
  obtain ⟨U, hU, hUf, hUs⟩ := hasSurjectionIn_of_hasInjectionIn hPI hW
    ((mem_powersetIn hI).mpr ⟨empty_mem N, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    (hasInjectionIn_trans hPI (powersetIn_mem hω) hW
      (hasInjectionIn_powersetIn_of_hasInjectionIn hI hω hc) hCH)
  -- The choice of rows.
  let S (δ j : ZFSet.{u}) := δ ∈ j ∧ ∀ V ∈ powersetIn N I, ZFSet.pair δ V ∈ U →
    ∀ i ∈ I, ZFSet.pair j i ∈ r → i ∈ V
  let P (p j : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ δ ∈ aleph1In N, p = ZFSet.pair n δ ∧
    δ ∈ j ∧ ((∃ k ∈ aleph1In N, S δ k) → S δ j)
  have hS (a b k l m o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ a ∈ ρ b ∧ ∀ V ∈ ρ k,
      ZFSet.pair (ρ a) V ∈ ρ l → ∀ i ∈ ρ m, ZFSet.pair (ρ b) i ∈ ρ o → i ∈ V) :=
    (PureDelta0.mem a b).and (PureDelta0.ball k ((PureDelta0.pair_mem (a + 1) 0 (l + 1)).imp
      (PureDelta0.ball (m + 1) ((PureDelta0.pair_mem (b + 2) 0 (o + 2)).imp (PureDelta0.mem 0 1)))))
  have hP : Definable2 N P :=
    ((PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and ((PureDelta0.mem 0 3).and
      ((PureDelta0.bex 5 (hS 1 0 7 8 9 10)).imp (hS 0 3 6 7 8 9)))))).toDefinable2 (M := N)
        [ZFSet.omega, aleph1In N, powersetIn N I, U, I, r]
          (by simp [hω, hW, hPI, hU, hI, hr])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (prod_mem hω hW) hW hP fun p hp ↦ by
    obtain ⟨n, hn, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp hp
    by_cases h : ∃ k ∈ aleph1In N, S δ k
    · obtain ⟨k, hk, hSk⟩ := h
      exact ⟨k, hk, n, hn, δ, hδ, rfl, hSk.1, fun _ ↦ hSk⟩
    · exact ⟨_, (isLimitOrdinal_aleph1In (M := N)).2.2 δ hδ, n, hn, δ, hδ, rfl,
        ZFSet.mem_insert _ _, fun h' ↦ (h h').elim⟩
  obtain ⟨hA, hAc⟩ := isClubIn_closedUnder_omega_prod hg hgf
  refine ⟨_, hA, hAc.1, hAc.2.1, fun Y hY hYW hu ↦ ?_⟩
  let V := ZFSet.sep (fun i ↦ ∃ ξ ∈ Y, ZFSet.pair ξ i ∈ r) I
  have hV : V ∈ powersetIn N I := (mem_powersetIn hI).mpr ⟨sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N) [Y, r]
      (by simp [hY, hr])).of_iff fun _ _ ↦ Iff.rfl) hI, ZFSet.sep_subset⟩
  obtain ⟨δ, hδ, hδV⟩ := hUs V hV
  have h0 : ZFSet.pair ∅ δ ∈ ZFSet.prod ZFSet.omega (aleph1In N) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hδ⟩
  obtain ⟨n, -, δ', -, he, hlt, hSg⟩ := hgs _ h0
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hj := apply_mem_codomain hgf h0
  have hSj := hSg (by
    obtain ⟨ξ, hξ, hδξ⟩ := hu δ hδ
    refine ⟨ξ, hYW hξ, hδξ, fun V' _ hV' i hi hri ↦ ?_⟩
    rw [(isFunction_of_isFunc hUf).2 _ _ _ hV' hδV]
    exact ZFSet.mem_sep.mpr ⟨hi, ξ, hξ, hri⟩)
  refine ⟨_, row_mem_rowsOff hj fun hjA ↦ ?_, fun i hi ↦ ?_⟩
  · exact ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp hjA).2 ∅ ZFSet.omega_zero δ hlt)
  · obtain ⟨hi, hri⟩ := ZFSet.mem_sep.mp hi
    exact (ZFSet.mem_sep.mp (hSj.2 V hV hδV i hi hri)).2

/-- Under the continuum hypothesis there is a sequence of reals whose initial segments catch the
cones. -/
theorem exists_catches_cones (hCH : CHIn N) :
    ∃ x ∈ N, ZFSet.IsFunc (aleph1In N) (cantorRealsIn N) x ∧
      Catches (aleph1In N) (segments (aleph1In N) x) cones N := by
  have hW := aleph1In_mem (M := N)
  have hB := rndBinSeqs_mem (M := N)
  obtain ⟨L, hL, hLu, hLs, hLn⟩ := chIn_implies_existsLuzinSetIn hCH
  obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hL hLu
  have hx1 := isFunction_of_isFunc hxi.1
  have hxL {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ x) := ZFSet.pair_mem_prod.mp (hxi.1.1 h)
  have hr := segments_mem hW hx
  refine ⟨x, hx, ⟨fun z hz ↦ ?_, hxi.1.2⟩, fun Y hY hYW hu ↦ ?_⟩
  · obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxi.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hLs hy⟩
  by_contra! hno
  -- The tree of initial segments of the points with index in `Y` is nowhere dense.
  let T := ZFSet.sep (fun t ↦ ∃ ξ ∈ Y, ZFSet.pair ξ t ∈ segments (aleph1In N) x) rndBinSeqs
  have hT : T ∈ N := sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1 (M := N)
      [Y, segments (aleph1In N) x] (by simp [hY, hr])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hTn : IsNowhereDenseTree T := by
    refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
    obtain ⟨t, ht, h⟩ := hno (ZFSet.sep (s ⊆ ·) rndBinSeqs) (ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_powerset.mpr ZFSet.sep_subset, s, hs, fun t ht hst ↦ ZFSet.mem_sep.mpr ⟨ht, hst⟩⟩)
    obtain ⟨ht, hst⟩ := ZFSet.mem_sep.mp ht
    exact ⟨t, ht, hst, fun htT ↦ by
      obtain ⟨-, ξ, hξ, h'⟩ := ZFSet.mem_sep.mp htT
      exact h ξ hξ h'⟩
  -- So only countably many of them are in its body.
  have hcount := hLn T hT hTn
  have hYc : IsCountableIn N Y := by
    refine hasInjectionIn_trans hY (sep_inTreeBody_mem hL hT) omega_mem
      ⟨restrict x Y, restrict_mem hx hY, ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, ?_⟩ hcount
    · obtain ⟨hz, ξ, hξ, y, rfl⟩ := mem_restrict.mp hz
      refine ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_sep.mpr ⟨(hxL hz).2, fun t ht hty ↦ ?_⟩⟩
      exact ZFSet.mem_sep.mpr ⟨ht, ξ, hξ, mem_segments.mpr ⟨hYW hξ, ht, y, hz, hty⟩⟩
    · obtain ⟨y, hy, -⟩ := hxi.1.2 ξ (hYW hξ)
      exact ⟨y, pair_mem_restrict.mpr ⟨hy, hξ⟩, fun z hz ↦
        hx1.2 _ _ _ (pair_mem_restrict.mp hz).1 hy⟩
    · intro a ha b hb y hy h1 h2
      exact hxi.2 a (hYW ha) b (hYW hb) y (ZFSet.mem_sep.mp hy).1 (pair_mem_restrict.mp h1).1
        (pair_mem_restrict.mp h2).1
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hY hYW hYc
  obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
  exact ZFSet.mem_asymm hβξ (hb ξ hξ)

/-- The stages do not change the first uncountable cardinal. -/
theorem Book.aleph1_stage {M : CTM.{u}} (B : Book M) {α : ZFSet.{u}} (hα : B.Index α)
    {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) :
    aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hK

/-- The continuum hypothesis holds in the extensions by all stages before `ω₂`. -/
theorem Book.chIn_stage {M : CTM.{u}} (B : Book M) (hCH : CHIn M.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (B.poset (B.index_lt hβ)) K) : CHIn (M.extend _ hK).carrier := by
  have hccc := fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)
  have h := ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (hasInjectionIn_fsDomain_aleph1 hβ) hK
  unfold CHIn
  rwa [ccc_aleph1In_eq M _ hccc hK]

end TopologyByExample.Forcing
