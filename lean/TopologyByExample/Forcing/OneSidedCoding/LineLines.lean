/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Preserve
public import TopologyByExample.Forcing.OneSidedCoding.LineLimit
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The one-sided coding preserves the lines

The one-sided coding has the one-step preservation property for lines, for submodels which contain
the tower. So it keeps partitions of Cantor space into `ℵ₁` closed sets. In the fusion the points of
the row of the tower at the height of the submodel stay free, as for the two-sided coding.

* `preservesLines_codePoset`: the preservation property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLines

open TransitiveModel PartitionTight PartitionQSet Encodable PPointLimit PartitionForcing
  ProperIteration
open BoundedQSet (Has Free IsCode IsTower Open Corner Ev ev_iff not_free definable_free
  empty_mem_two one_mem_two Free.mono Has.mono)
open OneSidedCoding (Setting Cnd codeLe codePoset codePoset_le codeP_subset fr_iff mem_codeP
  pair_mem_codeLe)

variable {M : CTM.{u}} {θ N C Ω B A e Y X : ZFSet.{u}} {G : Set ZFSet.{u}} {ℓ : Line.{u}}

section Generic

variable {q : ZFSet.{u}} {D T l r : ℕ → ZFSet.{u}} {v : ℕ → Node} {K a H : ℕ → ZFSet.{u}}
  {E : ℕ → List ℕ} {hA : A ∈ M.carrier} {hB : B ∈ M.carrier} {he : e ∈ M.carrier}
  {hY : Y ∈ M.carrier}

/-- Generic sets containing a condition have members below it which are defined on a given finite
set. -/
theorem exists_full_mem (S : Setting M.carrier B A e Y)
    (hG : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) G) (hq : q ∈ G) (F : List ℕ) :
    ∃ s ∈ G, s ∈ Cnd M.carrier B A e Y ∧ s ⊆ q ∧ Full e s F := by
  have h1 := definable_free S.meme
  have h2 : setOf.{u} F ∈ M.carrier := setOf_mem F
  obtain ⟨s, hs, h3, h4⟩ := hG.meets_definable_denseBelow hq
    (Q := fun s ↦ ∀ k ∈ setOf.{u} F, ¬ Free e s k) (by zfdef [h1]) fun s hs _ ↦ by
      obtain ⟨t, ht, hts, h⟩ := exists_full S hs F
      exact ⟨t, ht, codePoset_le.mpr ⟨ht, hs, hts⟩, forall_setOf.mpr h⟩
  exact ⟨s, hs, hG.subset hs, (codePoset_le.mp h4).2.2, forall_setOf.mp h3⟩

namespace Run

variable (R : Run M.carrier C Ω B A e Y N ℓ D T l r v K a H E q)
  (hG : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) G) (hqG : q ∈ G)

include R hG hqG

/-- The tables of the tasks give trees which meet the line. -/
theorem meets_task (S : Setting M.carrier B A e Y) (n : ℕ) :
    ∃ t, Meets C ℓ (genTree G (T n)) t := by
  obtain ⟨c, hc⟩ := (R.next n).treat.root
  have h1 (k : ℕ) : ∃ u, n + 1 ≤ k → Under (v (n + 1)).length u (v k) ∧
      encode (u.take (v (n + 1)).length) ≤ c ∧ u ∈ genTree G (T n) := by
    by_cases hk : n + 1 ≤ k
    · obtain ⟨k, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      obtain ⟨s, hs, hsP, hsq, hf⟩ := exists_full_mem S hG hqG (E (k + 1))
      obtain ⟨u, h2, h3, h4⟩ := hc s hsP _ (R.table_anti hk (R.pair_mem hsP hsq hf))
      exact ⟨u, fun _ ↦ ⟨h2, h3, s, hs, h4⟩⟩
    · exact ⟨[], fun h ↦ (hk h).elim⟩
  choose u hu using h1
  obtain ⟨t, ht⟩ := exists_common fun k hk ↦ (hu k hk).2.1
  refine ⟨t, fun j ↦ ?_⟩
  obtain ⟨k, hjk, hk, rfl⟩ := ht j
  obtain ⟨h2, -, h3⟩ := hu k hk
  obtain ⟨h4, h5⟩ := R.on hk
  have h6 : ((u k).take (v (n + 1)).length).length = (v (n + 1)).length := by
    rw [List.length_take, h2.1]
    exact min_eq_left h4.length_le
  refine ⟨u k, h3, List.take_prefix _ _, h2.1 ▸ hjk.trans (R.length k), ?_⟩
  rw [h6]
  exact h5.under h2 le_rfl

/-- The tree of the first table meets the line. -/
theorem meets_start (S : Setting M.carrier B A e Y) {T₀ : ZFSet.{u}} {w : Node} {c : ℕ}
    (hw : v 0 = w) (hK : K 0 = shade (Cnd M.carrier B A e Y) T₀ w w.length c) :
    Meets C ℓ (genTree G T₀) w := by
  intro j
  obtain ⟨s, hs, hsP, hsq, hf⟩ := exists_full_mem S hG hqG (E (j + 1))
  have h1 := R.table_anti (Nat.zero_le (j + 1)) (R.pair_mem hsP hsq hf)
  rw [hK] at h1
  obtain ⟨-, u, h2, h3, -, h4⟩ := mem_shade.mp h1
  have h5 := (R.on (Nat.zero_le (j + 1))).2
  rw [hw] at h5
  exact ⟨u, ⟨s, hs, h4⟩, h2, h3.1 ▸ (Nat.le_succ j).trans (R.length _), h5.under h3 le_rfl⟩

end Run

end Generic

/-- **One-step preservation.** The forcing which codes a set by a tower preserves the lines, for
submodels which contain a parameter for the tower. The coded set need not be a parameter. -/
theorem preservesLines_codePoset {hB : B ∈ M.carrier} {hA : A ∈ M.carrier} {he : e ∈ M.carrier}
    {hY : Y ∈ M.carrier} (hX : ∀ θ N, ArithModel M.carrier θ N → X ∈ N →
      A ∈ N ∧ e ∈ N ∧ rndBinSeqs.{u} ∈ N) :
    PreservesLines M.carrier (codePoset M.carrier aleph1In_mem hB hA he hY) C Ω B X := by
  by_cases hset : IsCode e ∧ IsTower M.carrier (aleph1In M.carrier) B A
  swap
  · exact preservesLines_of_single (fun p hp ↦ (mem_codeP.mp hp).2.resolve_right fun h ↦ hset h.1)
      C Ω B X
  have S : Setting M.carrier B A e Y := ⟨hB, hA, he, hY, hset.1, hset.2⟩
  intro θ N ℓ h hpow hPN hl hC hΩ hBN hXN hℓ hF p hp hpP T hT w hTt hm
  obtain ⟨hAN, heN, hr⟩ := hX θ N h hXN
  have hP : Params N (Cnd M.carrier B A e Y) A e := ⟨hPN, hAN, heN, hr, fun r hr ↦ codeP_subset hr⟩
  have hmod := h.model
  have hne := h.nonempty
  obtain ⟨g, H, hH, hs⟩ := exists_start h hP hl hp hpP hT hTt hm
  obtain ⟨τ, hτ, D, U, l, htask, hτi, hall⟩ := exists_tasks S h hPN hC hΩ
  obtain ⟨r, v, K, a, G₀, E, hr0, hv0, hK0, hst, hnext, q, hq, hlim⟩ :=
    exists_run S h hP hBN hC hΩ hℓ hF hτ htask hτi hs hH
  have R : Run M.carrier C Ω B A e Y N ℓ D U l r v K a G₀ E q := ⟨htask, hst, hnext, hq, hlim⟩
  have t₀ := htask 0
  have hqP : q ∈ Cnd M.carrier B A e Y := R.limit_mem S h hℓ fun i hi hi1 ↦ by
    obtain ⟨n, -, -, hn⟩ := hall _ _ i ⟨t₀.memD, t₀.dense, t₀.memT, t₀.table, t₀.root, hi, hi1⟩
    exact ⟨n, hn⟩
  have hqp : q ⊆ p := hr0 ▸ R.sub 0
  refine ⟨q, codePoset_le.mpr ⟨hqP, hpP, hqp⟩, ⟨hqP, fun D' hD' hsub hdense s hs ↦ ?_⟩,
    fun G hG hqG ↦ ⟨?_, R.meets_start hG hqG S hv0 hK0⟩⟩
  · obtain ⟨hsP, -, hsq⟩ := codePoset_le.mp hs
    let D₁ := ZFSet.sep (fun s ↦ ∃ d ∈ D', ∀ z ∈ s, z ∈ d) (Cnd M.carrier B A e Y)
    have hD₁ : D₁ ∈ N := sep_mem_model hmod hPN (by bdef hne)
    obtain ⟨n, hn, -, -⟩ := hall D₁ _ _ ⟨hD₁, ⟨ZFSet.sep_subset, fun r hr s hs hsr ↦ by
      obtain ⟨-, d, hd, h1⟩ := ZFSet.mem_sep.mp hr
      exact ZFSet.mem_sep.mpr ⟨hs, d, hd, fun z hz ↦ h1 z (hsr hz)⟩, fun r hr _ ↦ by
        obtain ⟨d, hd, hdr⟩ := hdense r hr
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hsub hd, d, hd, fun _ h ↦ h⟩, (codePoset_le.mp hdr).2.2⟩⟩,
          t₀.memT, t₀.table, t₀.root, t₀.meml, t₀.index⟩
    obtain ⟨d, hd, hdN, s', hs', hss, hsd⟩ := R.generic S h hP ⟨n, hn⟩ hsP hsq
    obtain ⟨-, d', hd', h1⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨d', hd'N, h2⟩ := hmod.pick (sep_mem_model hmod hD' (R := fun x ↦ ∀ z ∈ d, z ∈ x)
      (by bdef hne)) ⟨d', ZFSet.mem_sep.mpr ⟨hd', h1⟩⟩
    obtain ⟨hd', h2⟩ := ZFSet.mem_sep.mp h2
    exact ⟨d', ZFSet.mem_inter.mpr ⟨hd', hd'N⟩, s', hs', codePoset_le.mpr ⟨hs', hsP, hss⟩,
      codePoset_le.mpr ⟨hs', hsub hd', fun z hz ↦ h2 z (hsd hz)⟩⟩
  · refine fast_of_tables h hpow hPN hl hr hC hΩ hG fun T hT hfull ↦ ?_
    obtain ⟨n, -, rfl, -⟩ := hall _ T _ ⟨t₀.memD, t₀.dense, hT, hfull.table, fun s hs ↦ by
      obtain ⟨s', h1, h2⟩ := hfull.root s hs
      obtain ⟨h3, -, h4⟩ := codePoset_le.mp h1
      exact ⟨s', h3, h4, h2⟩, t₀.meml, t₀.index⟩
    exact R.meets_task hG hqG S n

end TopologyByExample.Forcing.OneSidedLines
