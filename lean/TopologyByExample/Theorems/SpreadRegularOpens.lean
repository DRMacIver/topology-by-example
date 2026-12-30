/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularOpenCodes
import TopologyByExample.Theorems.Consolidated.GeneralLayer013
import Mathlib.Tactic.TypeStar

/-!
# Counting regular open sets under a partition principle

Close a family of marked regular open sets under the simultaneous
realisation of short lists of incidence conditions. Countable spread
allows arbitrary lists of relevant closed neighbourhood tests to be
compressed to countable lists, away from the closure of the marks.
This bounds the whole regular open algebra without a density hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ContinuumPartition

open CardinalFunctions.CountableSpread

universe u

variable {X : Type u} [TopologicalSpace X] {B : Set X}

private abbrev Mark (B : Set X) :=
  {p : Set X × X // IsRegularOpen p.1 ∧ p.1 ⊆ B ∧ p.2 ∈ p.1}

private abbrev piece (p : Mark B) : Set X := p.val.1
private abbrev point (p : Mark B) : X := p.val.2

private def Tests (A : ℕ × Bool → Mark B) (x : X) : Prop :=
  x ∉ closure (range fun n ↦ point (A (n, false))) ∧
    ∀ n, x ∈ closure (piece (A (n, true)))

private theorem compress [CountableSpread X] (H : Set (Mark B))
    {q : Mark B} (hq : q ∈ H) (he : piece q = B)
    (d : X) (hd : d ∈ B) (hm : d ∉ closure (point '' H)) :
    ∃ A : ℕ × Bool → Mark B, (∀ b, A b ∈ H) ∧ Tests A d ∧
      ∀ t ∈ H, Tests A (point t) → ∀ p ∈ H, d ∈ closure (piece p) →
        point t ∈ closure (piece p) := by
  classical
  have : Nonempty (Mark B) := ⟨q⟩
  let S := {x ∈ point '' H | ∃ p ∈ H, d ∈ closure (piece p) ∧ x ∉ closure (piece p)}
  choose! t ht htx using fun x (hx : x ∈ S) ↦ hx.1
  choose! p hp hdp hxp using fun x (hx : x ∈ S) ↦ hx.2
  obtain ⟨C, hc, hct, hcov⟩ := exists_countable_cover CountableSpread.out S
    (fun x ↦ (closure (piece (p x)))ᶜ)
    (fun x hx ↦ ⟨isClosed_closure.isOpen_compl, hxp x hx⟩)
  let g (x : X) := (t x, p x)
  obtain ⟨s, hs⟩ := ((hct.image g).insert (q, q)).exists_eq_range (insert_nonempty _ _)
  let A (b : ℕ × Bool) := if b.2 then (s b.1).2 else (s b.1).1
  have good (n : ℕ) : (s n).1 ∈ H ∧ (s n).2 ∈ H ∧ d ∈ closure (piece (s n).2) := by
    have h : s n ∈ insert (q, q) (g '' C) := hs ▸ mem_range_self n
    rcases h with h | ⟨x, hx, h⟩
    · rw [h]
      exact ⟨hq, hq, subset_closure (he.symm ▸ hd)⟩
    · rw [← h]
      exact ⟨ht x (hc hx), hp x (hc hx), hdp x (hc hx)⟩
  have ha (b) : A b ∈ H := by
    rcases b with ⟨n, _ | _⟩
    · exact (good n).1
    · exact (good n).2.1
  refine ⟨A, ha, ⟨fun h ↦ hm (closure_mono ?_ h), fun n ↦ (good n).2.2⟩, ?_⟩
  · exact range_subset_iff.mpr fun _ ↦ mem_image_of_mem _ (ha _)
  intro w hw hw' v hv hvd
  by_contra hn
  have witness (x) (hx : x ∈ C) : ∃ n, s n = g x :=
    hs.subset (mem_insert_of_mem _ (mem_image_of_mem _ hx))
  rcases hcov (show point w ∈ S from ⟨mem_image_of_mem _ hw, v, hv, hvd, hn⟩) with h | h
  · refine hw'.1 (closure_mono ?_ h)
    intro x hx
    obtain ⟨n, hn⟩ := witness x hx
    exact ⟨n, by change point (s n).1 = x; rw [hn]; exact htx x (hc hx)⟩
  obtain ⟨x, hx, hxw⟩ := mem_iUnion₂.mp h
  obtain ⟨n, hn⟩ := witness x hx
  have h' : point w ∈ closure (piece (s n).2) := hw'.2 n
  rw [hn] at h'
  exact hxw h'

variable {I : Type} [LinearOrder I]

private def Realises {i : I} (f : Iio i → ℕ × Bool → Mark B) (O : Mark B)
    (z : Iio i → Mark B) : Prop :=
  ∀ a, point (z a) ∉ closure (piece O) ∧ Tests (f a) (point (z a))

private theorem marked_hull [WellFoundedLT I] (hi : #I = 𝔠)
    (hb : ∀ i : I, 2 ^ #(Iio i) ≤ 𝔠) (hm : ∀ i : I, ∃ k, i < k) (q : Mark B) :
    ∃ H : Set (Mark B), q ∈ H ∧ #H ≤ 𝔠 ∧
      ∀ i : I, ∀ f : Iio i → ℕ × Bool → Mark B, (∀ a b, f a b ∈ H) →
        (∃ O z, Realises f O z) → ∃ O ∈ H, ∃ z, (∀ a, z a ∈ H) ∧ Realises f O z := by
  classical
  have pick (i : I) (f : Iio i → ℕ × Bool → Mark B) :
      ∃ O z, (∃ O z, Realises f O z) → Realises f O z := by
    by_cases h : ∃ O z, Realises f O z
    · obtain ⟨O, z, h⟩ := h
      exact ⟨O, z, fun _ ↦ h⟩
    exact ⟨q, fun _ ↦ q, fun hn ↦ (h hn).elim⟩
  choose O z hz using pick
  let F (i : I) (f : Iio i → ℕ × Bool → Mark B) := insert (O i f) (range (z i f))
  have hf (i f) : #(F i f) ≤ 𝔠 := by
    refine mk_insert_le.trans (add_le_of_le aleph0_le_continuum ?_
      (one_le_aleph0.trans aleph0_le_continuum))
    have h := mk_range_le_lift (f := z i f)
    rw [lift_uzero] at h
    exact h.trans ((lift_le.mpr ((cantor _).le.trans (hb i))).trans_eq lift_continuum)
  obtain ⟨H, hq, hc, hh⟩ := exists_hull hi hb hm F hf q
  refine ⟨H, hq, hc, fun i f h hex ↦ ?_⟩
  exact ⟨O i f, hh i f h (mem_insert _ _), z i f,
    fun a ↦ hh i f h (mem_insert_of_mem _ (mem_range_self a)), hz i f hex⟩

variable [CountableSpread X]

/-- Under the partition principle there are at most continuum many regular open
sets in every space of countable spread. -/
theorem regular_opens (hp : ContinuumPartition) (X : Type u) [TopologicalSpace X]
    [CountableSpread X] : #{U : Set X | IsRegularOpen U} ≤ 𝔠 := by
  classical
  by_contra h
  obtain ⟨B, hb, hn, large⟩ := large_region hp h
  obtain ⟨I, lo, wf, hi, hc, hp⟩ := hp
  have hm (i : I) : ∃ k, i < k := by
    rcases hp (fun _ ↦ univ) with ⟨S, hs, hS⟩ | ⟨S, hs, -⟩
    · exfalso
      apply hs
      suffices S.Subsingleton from this.countable
      intro j hj k hk
      exact le_antisymm (le_of_not_gt fun h ↦ hS _ hk _ hj h (mem_univ _))
        (le_of_not_gt fun h ↦ hS _ hj _ hk h (mem_univ _))
    obtain ⟨k, -, hk⟩ := hs i
    exact ⟨k, hk⟩
  obtain ⟨b, hb'⟩ := hn
  let q : Mark B := ⟨(B, b), hb, Subset.rfl, hb'⟩
  obtain ⟨H, hq, hH, hh⟩ := marked_hull hi hc hm q
  let M := point '' H
  have hM : #M ≤ 𝔠 := mk_image_le.trans hH
  obtain ⟨O, ho, hos, ⟨x, hx⟩, hd⟩ := large B hb Subset.rfl ⟨b, hb'⟩ M hM
  let W := B \ (closure M ∪ closure O)
  have hw : IsOpen W := hb.isOpen.sdiff (isClosed_closure.union isClosed_closure)
  have hit (p : Mark B) (hp : p ∈ H) : (W ∩ piece p).Nonempty := by
    have hn : (piece p \ closure O).Nonempty := by
      apply sdiff_nonempty.mpr
      intro hs
      have hs' : piece p ⊆ O := ho ▸ interior_maximal hs p.property.1.isOpen
      exact disjoint_left.mp hd (hs' p.property.2.2) (mem_image_of_mem _ hp)
    obtain ⟨V, hv, hs, ⟨y, hy⟩, hd⟩ := large _
      (p.property.1.inter (regular_exterior ho.isOpen))
      (sdiff_subset.trans p.property.2.1) hn M hM
    have hym : y ∉ closure M := by
      intro h
      obtain ⟨z, hz, hzm⟩ := mem_closure_iff.mp h _ hv.isOpen hy
      exact disjoint_left.mp hd hz hzm
    exact ⟨y, ⟨p.property.2.1 (hs hy).1, not_or.mpr ⟨hym, (hs hy).2⟩⟩, (hs hy).1⟩
  obtain ⟨i, d, hwd, test⟩ := small_code (no_left_sequence hp) (D := univ) hw
    (fun _ _ h ↦ h.mono (subset_inter Subset.rfl (subset_univ _)))
  have touches (p : Mark B) (h : p ∈ H) : ∃ a, (d a).val ∈ closure (piece p) := by
    by_contra! hn
    obtain ⟨y, hy, hy'⟩ := hit p h
    exact test _ (regular_exterior p.property.1.isOpen) hn hy (subset_closure hy')
  choose f hf hfd transfer using fun a ↦ compress H hq rfl (d a).val (hwd a).1
    (not_or.mp (hwd a).2).1
  have good : ∃ U z, Realises f U z :=
    ⟨⟨(O, x), ho, hos, hx⟩, fun a ↦ ⟨(B, (d a).val), hb, Subset.rfl, (hwd a).1⟩,
      fun a ↦ ⟨(not_or.mp (hwd a).2).2, hfd a⟩⟩
  obtain ⟨U, hu, z, hz, hu'⟩ := hh i f hf good
  obtain ⟨a, ha⟩ := touches U hu
  exact (hu' a).1 (transfer a _ (hz a) (hu' a).2 U hu ha)

/-- The regular open basis of a semiregular space of countable spread has
size at most continuum under the partition principle. -/
theorem semiregular [h : SemiregularSpace X] (hp : ContinuumPartition) :
    WeightAtMostContinuum X :=
  ⟨_, h.isTopologicalBasis, regular_opens hp X⟩

end TopologyByExample.ContinuumPartition
