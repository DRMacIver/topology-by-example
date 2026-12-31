/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.Poset.Meets
public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.RandomTreeIteration.TraceLabels
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Posets with countably many traces keep catching sequences

The trace of a condition `p` on a set `K` of conditions consists of the members of `K` which are
compatible with `p`. We consider posets on `ω₁` which have only countably many traces on each
countable set. This includes the countable posets and the posets which specialise a tree with
countable antichains by finite functions.

Let `r` be a relation between `ω₁` and a countable set `I` whose rows catch a family `E` of subsets
of `I`. We show that this remains true after forcing with a ccc poset which has countably many
traces. Let `Y` be a name for an unbounded set. By the countable chain condition there is a
countable set `K` which contains, for each `i ∈ I`, enough conditions deciding whether `i` belongs
to a row with index in `Y`. Uncountably many ordinals are forced into `Y` by conditions with one
trace on `K`, and the rows of these ordinals cover some `e ∈ E`. Let `p` be one of the conditions.
If some `q ≤ p` forced that `i ∈ e` is not covered, then a member of `K` compatible with `p` would
do so. But it is also compatible with a condition which forces an index of a row containing `i`
into `Y`. So `p` forces that `e` is covered.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If every condition below one of colour `n` is compatible with all conditions of colour `n`, then
there are countably many traces. -/
theorem Coloured.countableTraces {N : Set ZFSet.{u}} [TransitiveModel N] {R c : ZFSet.{u}}
    (hc : c ∈ N) (h : Coloured (aleph1In N) R c)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :
    CountableTraces (aleph1In N) R := by
  have hW := aleph1In_mem (M := N)
  have hsame {n p q κ : ZFSet.{u}} (hp : ZFSet.pair p n ∈ c) (hq : ZFSet.pair q n ∈ c)
      (hm : Meets (aleph1In N) R κ p) : Meets (aleph1In N) R κ q := by
    obtain ⟨ρ, hρ, hρk, hρp⟩ := hm
    obtain ⟨hpW, hn⟩ := ZFSet.pair_mem_prod.mp (h.func.1 hp)
    obtain ⟨σ, hσ, h1, h2⟩ := h.compat ρ hρ p hpW hρp n hn hp q
      (ZFSet.pair_mem_prod.mp (h.func.1 hq)).1 hq
    exact ⟨σ, hσ, htr _ _ _ h1 hρk, h2⟩
  obtain ⟨δ', hδ', hb⟩ := exists_countable_bound (M := N) omega_mem isCountableIn_omega
    (R := fun n γ ↦ (∃ ζ ∈ aleph1In N, ZFSet.pair ζ n ∈ c) → ZFSet.pair γ n ∈ c)
    ((((PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 4)).imp
      (PureDelta0.pair_mem 1 0 3)).toDefinable2 (M := N) [aleph1In N, c]
        (by simp [hW, hc])).of_iff fun _ _ ↦ Iff.rfl) fun n _ ↦ by
      by_cases h : ∃ ζ ∈ aleph1In N, ZFSet.pair ζ n ∈ c
      · exact ⟨h.choose, h.choose_spec.1, fun _ ↦ h.choose_spec.2⟩
      · exact ⟨∅, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), fun h' ↦ (h h').elim⟩
  refine fun δ _ ↦ ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := h.func.2 ζ hζ
  obtain ⟨ζ', hζ', h'⟩ := hb n (ZFSet.pair_mem_prod.mp (h.func.1 hn)).2
  exact ⟨ζ', hζ', fun κ _ ↦ ⟨hsame hn (h' ⟨ζ, hζ, hn⟩), hsame (h' ⟨ζ, hζ, hn⟩) hn⟩⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {r E : ZFSet.{u}}

/-- A single label imposes no further obligation. -/
theorem Catches.with_empty_label (h : Catches (aleph1In N) r E N) :
    CatchesLabelled (aleph1In N) {∅} {∅} r E N := by
  intro Y hY hYs hu
  have hW := aleph1In_mem (M := N)
  let U := ZFSet.sep (fun ξ ↦ ZFSet.pair ξ ∅ ∈ Y) (aleph1In N)
  have hU : U ∈ N := sep_mem_of_definable (by zfdef) hW
  have hun (β) (hβ : β ∈ aleph1In N) : ∃ ξ ∈ U, β ∈ ξ := by
    obtain ⟨ξ, y, hξ, h⟩ := hu β hβ
    obtain ⟨hi, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξ)
    obtain rfl := ZFSet.mem_singleton.mp hy
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hi, hξ⟩, h⟩
  obtain ⟨e, he, hc⟩ := h U hU ZFSet.sep_subset hun
  obtain ⟨ξ, hξ, -⟩ := hun ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  refine ⟨ξ, ∅, (ZFSet.mem_sep.mp hξ).2, e, he, fun U _ ha i hi ↦ ?_⟩
  obtain ⟨ζ, hζ, hr⟩ := hc i hi
  exact ⟨ζ, ∅, (ZFSet.mem_sep.mp hζ).2, hr, ha⟩

/-- A ccc poset with countably many traces keeps catching families of subsets of a countable set. -/
theorem CountableTraces.keepsCatching (Q : ForcingPoset N) (hQ : Q.P = aleph1In N)
    (hccc : HasCCC N Q) {I r E : ZFSet.{u}} (hI : I ∈ N) (hIc : IsCountableIn N I) (hr : r ∈ N)
    (hE : ∀ e ∈ E, e ⊆ I) (htrace : CountableTraces (aleph1In N) Q.le)
    (h : Catches (aleph1In N) r E N) : KeepsCatching N (aleph1In N) Q.le r E := by
  intro T hT hdown η hη
  have hW := aleph1In_mem (M := N)
  have hZ := singleton_mem (empty_mem N)
  have h := (htrace.hasCountableTraces hQ).keepsLabels hccc hI hZ hZ
    (isCountableIn_prod hI hZ hIc (isCountableIn_singleton (empty_mem N))) hr hE h.with_empty_label
  rw [hQ] at h
  let L := ZFSet.pairSep (fun p x ↦ ∃ ξ ∈ aleph1In N, x = ZFSet.pair ξ ∅ ∧ ZFSet.pair p ξ ∈ T)
    (aleph1In N) (ZFSet.prod (aleph1In N) {∅})
  have hL : L ∈ N := pairSep_mem (by zfdef) hW (prod_mem hW hZ)
  have he (p ξ) (hp : p ∈ aleph1In N) (hξ : ξ ∈ aleph1In N) :
      ZFSet.pair p (ZFSet.pair ξ ∅) ∈ L ↔ ZFSet.pair p ξ ∈ T := by
    simp [L, hp, hξ, ZFSet.pair_inj]
  obtain ⟨q, hq, hqη, hb⟩ := h L hL (fun p p' i hle hp ↦ by
    obtain ⟨-, hi, ξ, hξ, he, ht⟩ := pair_mem_pairSep.mp hp
    have hp' := (ZFSet.pair_mem_prod.mp (Q.le_subset hle)).1
    exact pair_mem_pairSep.mpr ⟨hQ ▸ hp', hi, ξ, hξ, he, hdown _ _ _ hle ht⟩) η hη
  refine ⟨q, hq, hqη, ?_⟩
  rcases hb with ⟨_, -, _, -, -, e, he', hcov⟩ | ⟨γ, hγ, hb⟩
  · refine .inl ⟨e, he', fun i hi z hz hle ↦ ?_⟩
    obtain ⟨s, hs, hsz, ξ, hξ, y, hy, hl, hr, -⟩ :=
      hcov ∅ (by simp) (by simp) i hi z hz hle
    obtain rfl := ZFSet.mem_singleton.mp hy
    exact ⟨s, hs, hsz, ξ, hξ, (he s ξ hs hξ).mp hl, hr⟩
  exact .inr ⟨γ, hγ, fun s hs hsq ξ hξ ht ↦ hb s hs hsq ξ hξ ∅ (by simp) ((he s ξ hs hξ).mpr ht)⟩

end TopologyByExample.Forcing
