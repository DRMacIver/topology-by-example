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

variable {X : Type u} [TopologicalSpace X]

private abbrev Mark (X : Type u) [TopologicalSpace X] :=
  {p : Set X × X // IsOpen p.1 ∧ p.2 ∈ p.1}

private abbrev piece (p : Mark X) : Set X := p.val.1
private abbrev point (p : Mark X) : X := p.val.2

private def Tests (exactly : Bool) (A : ℕ × Bool → Mark X) (x : X) : Prop :=
  if exactly then x = point (A (0, false))
  else x ∉ closure (range fun n ↦ point (A (n, false))) ∧
      ∀ n, x ∈ closure (piece (A (n, true)))

private theorem compress [CountableSpread X] (H : Set (Mark X))
    {q : Mark X} (hq : q ∈ H) (he : piece q = univ)
    (d : X) (hd : d ∈ (point '' H) ∪ (closure (point '' H))ᶜ) :
    ∃ e, ∃ A : ℕ × Bool → Mark X, (∀ b, A b ∈ H) ∧ Tests e A d ∧
      ∀ t ∈ H, Tests e A (point t) → ∀ p ∈ H, d ∈ closure (piece p) →
        point t ∈ closure (piece p) := by
  classical
  rcases hd with ⟨a, ha, rfl⟩ | hm
  · exact ⟨true, fun _ ↦ a, fun _ ↦ ha, rfl, fun t _ h p _ hc ↦
      (show point t = point a from h).symm ▸ hc⟩
  have : Nonempty (Mark X) := ⟨q⟩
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
      exact ⟨hq, hq, subset_closure (he.symm ▸ mem_univ d)⟩
    · rw [← h]
      exact ⟨ht x (hc hx), hp x (hc hx), hdp x (hc hx)⟩
  have ha (b) : A b ∈ H := by
    rcases b with ⟨n, _ | _⟩
    · exact (good n).1
    · exact (good n).2.1
  refine ⟨false, A, ha, ⟨fun h ↦ hm (closure_mono ?_ h), fun n ↦ (good n).2.2⟩, ?_⟩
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

private def Realises {i : I} (e : Iio i → Bool) (f : Iio i → ℕ × Bool → Mark X) (O : Mark X)
    (z : Iio i → Mark X) : Prop :=
  ∀ a, point (z a) ∉ closure (piece O) ∧ Tests (e a) (f a) (point (z a))

private theorem marked_hull [WellFoundedLT I] (hi : #I = 𝔠)
    (hb : ∀ i : I, 2 ^ #(Iio i) ≤ 𝔠) (hm : ∀ i : I, ∃ k, i < k) (q : Mark X) :
    ∃ H : Set (Mark X), q ∈ H ∧ #H ≤ 𝔠 ∧
      ∀ i : I, ∀ e, ∀ f : Iio i → ℕ × Bool → Mark X, (∀ a b, f a b ∈ H) →
        (∃ O z, Realises e f O z) → ∃ O ∈ H, ∃ z, (∀ a, z a ∈ H) ∧ Realises e f O z := by
  classical
  have pick (i : I) (e : Iio i → Bool) (f : Iio i → ℕ × Bool → Mark X) :
      ∃ O z, (∃ O z, Realises e f O z) → Realises e f O z := by
    by_cases h : ∃ O z, Realises e f O z
    · obtain ⟨O, z, h⟩ := h
      exact ⟨O, z, fun _ ↦ h⟩
    exact ⟨q, fun _ ↦ q, fun hn ↦ (h hn).elim⟩
  choose O z hz using pick
  let F (i : I) (f : Iio i → ℕ × Bool → Mark X) := ⋃ e, insert (O i e f) (range (z i e f))
  have hf (i f) : #(F i f) ≤ 𝔠 := by
    have h := mk_iUnion_le_lift (fun e ↦ insert (O i e f) (range (z i e f)))
    rw [lift_uzero] at h
    refine h.trans (mul_le_of_le aleph0_le_continuum ?_ (ciSup_le' fun e ↦ ?_))
    · rw [mk_arrow, lift_id, lift_id, mk_bool]
      exact (lift_le.mpr (hb i)).trans_eq lift_continuum
    rw [lift_uzero]
    refine mk_insert_le.trans (add_le_of_le aleph0_le_continuum ?_
      (one_le_aleph0.trans aleph0_le_continuum))
    have h := mk_range_le_lift (f := z i e f)
    rw [lift_uzero] at h
    exact h.trans ((lift_le.mpr ((cantor _).le.trans (hb i))).trans_eq lift_continuum)
  obtain ⟨H, hq, hc, hh⟩ := exists_hull hi hb hm F hf q
  refine ⟨H, hq, hc, fun i e f h hex ↦ ?_⟩
  have hs : insert (O i e f) (range (z i e f)) ⊆ H := (subset_iUnion _ e).trans (hh i f h)
  exact ⟨O i e f, hs (mem_insert _ _), z i e f,
    fun a ↦ hs (mem_insert_of_mem _ (mem_range_self a)), hz i e f hex⟩

variable [CountableSpread X]

/-- Under the partition principle there are at most continuum many regular open
sets in every space of countable spread. -/
theorem regular_opens (hp : ContinuumPartition) (X : Type u) [TopologicalSpace X]
    [CountableSpread X] : #{U : Set X | IsRegularOpen U} ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hempty | ⟨⟨b⟩⟩
  · exact regular_opens_of_meets hp (D := ∅) (by simp)
      fun _ _ ⟨x, _⟩ ↦ isEmptyElim x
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
  let q : Mark X := ⟨(univ, b), isOpen_univ, mem_univ _⟩
  obtain ⟨H, hq, hH, hh⟩ := marked_hull hi hc hm q
  let M := point '' H
  have hM : #M ≤ 𝔠 := mk_image_le.trans hH
  refine regular_opens_of_meets ⟨I, lo, wf, hi, hc, hp⟩ hM ?_
  rintro O ho ⟨x, hx⟩
  by_contra hd
  let W := (closure O)ᶜ
  have hw : IsOpen W := isClosed_closure.isOpen_compl
  have meets (V : Set X) (_ : IsRegularOpen V) (h : (W \ closure V).Nonempty) :
      ((W \ closure V) ∩ (M ∪ (closure M)ᶜ)).Nonempty := by
    obtain ⟨y, hy⟩ := h
    by_cases hm : y ∈ closure M
    · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hm _ (hw.sdiff isClosed_closure) hy
      exact ⟨z, hz, Or.inl hz'⟩
    exact ⟨y, hy, Or.inr hm⟩
  obtain ⟨i, d, hwd, test⟩ := small_code (no_left_sequence hp) hw meets
  have touches (p : Mark X) (h : p ∈ H) : ∃ a, (d a).val ∈ closure (piece p) := by
    by_contra! hn
    have hs : piece p ⊆ closure O := by
      intro y hy
      by_contra h'
      exact test _ (regular_exterior p.property.1) hn h' (subset_closure hy)
    have hs' : piece p ⊆ O := ho ▸ interior_maximal hs p.property.1
    exact hd ⟨point p, hs' p.property.2, mem_image_of_mem _ h⟩
  choose e f hf hfd transfer using fun a ↦ compress H hq rfl (d a).val (d a).property
  have good : ∃ U z, Realises e f U z :=
    ⟨⟨(O, x), ho.isOpen, hx⟩, fun a ↦ ⟨(univ, (d a).val), isOpen_univ, mem_univ _⟩,
      fun a ↦ ⟨hwd a, hfd a⟩⟩
  obtain ⟨U, hu, z, hz, hu'⟩ := hh i e f hf good
  obtain ⟨a, ha⟩ := touches U hu
  exact (hu' a).1 (transfer a _ (hz a) (hu' a).2 U hu ha)

/-- The regular open basis of a semiregular space of countable spread has
size at most continuum under the partition principle. -/
theorem semiregular [h : SemiregularSpace X] (hp : ContinuumPartition) :
    WeightAtMostContinuum X :=
  ⟨_, h.isTopologicalBasis, regular_opens hp X⟩

end TopologyByExample.ContinuumPartition
