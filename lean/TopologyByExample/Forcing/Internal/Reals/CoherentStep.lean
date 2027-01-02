/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Involutions
public import TopologyByExample.Forcing.UltrafilterTower.Internal
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Extending a countable coherent family of involutions

The complements of the tower rows increase modulo finite sets. Each carries
an involution. At stage ξ, give priority to a prescribed involution on a set
almost disjoint from the earlier supports. Number the earlier stages by distinct
natural numbers. Accept an edge of the matching from stage η if it lies in the
remaining part of the new support and no earlier priority conflicts with the
edge at either endpoint. These edges form a matching. For a fixed η only
finitely many priorities precede its own, so coherence guarantees that all
but finitely many of its edges are accepted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {A ξ η T e p q r s i j k : ZFSet.{u}}

/-- The permutation is supported on the complement of the indicated row. -/
@[expose] def Supported (A ξ p : ZFSet.{u}) : Prop :=
  Involution p ∧ ∀ i ∈ ZFSet.omega, ZFSet.pair ξ i ∈ A → apply p i = i

/-- Agreement at almost all points outside the earlier row. -/
@[expose] def Agrees (A η p q : ZFSet.{u}) : Prop :=
  ∀ᶠ i in atOmega, ZFSet.pair η i ∉ A → apply q i = apply p i

/-- A subset of the new support almost disjoint from each earlier support. -/
@[expose] def Spare (A ξ r : ZFSet.{u}) : Prop :=
  (∀ i ∈ r, ZFSet.pair ξ i ∉ A) ∧
    ∀ η ∈ ξ, ∀ᶠ i in atOmega, i ∈ r → ZFSet.pair η i ∈ A

/-- The involution preserves the set on which it is allowed to move points. -/
theorem Supported.maps (h : Supported A ξ p) (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega p)
    (hi : i ∈ ZFSet.omega) (hn : ZFSet.pair ξ i ∉ A) : ZFSet.pair ξ (apply p i) ∉ A := by
  intro h'
  have he := (h.1 i hi).symm.trans (h.2 _ (apply_mem_codomain hf hi) h')
  exact hn (he.symm ▸ h')

private def Edge (A ξ T e r i j : ZFSet.{u}) : Prop :=
  i ∉ r ∧ j ∉ r ∧ ZFSet.pair ξ i ∉ A ∧ ZFSet.pair ξ j ∉ A ∧
    ∃ η ∈ ξ, ZFSet.pair η i ∉ A ∧ ZFSet.pair η j ∉ A ∧ apply (apply T η) i = j ∧
      ∀ β ∈ ξ, apply e β ∈ apply e η →
        (ZFSet.pair β i ∉ A → apply (apply T β) i = j) ∧
        (ZFSet.pair β j ∉ A → apply (apply T β) j = i)

private theorem Edge.symm (ht : ∀ η ∈ ξ, Supported A η (apply T η)) (hi : i ∈ ZFSet.omega)
    (h : Edge A ξ T e r i j) : Edge A ξ T e r j i := by
  obtain ⟨hi', hj', hiξ, hjξ, η, hη, hiη, hjη, rfl, h⟩ := h
  exact ⟨hj', hi', hjξ, hiξ, η, hη, hjη, hiη, (ht _ hη).1 _ hi,
    fun β hβ hβη ↦ (h β hβ hβη).symm⟩

private theorem Edge.unique (he : IsInjection ξ ZFSet.omega e)
    (h : Edge A ξ T e r i j) (h' : Edge A ξ T e r i k) : j = k := by
  obtain ⟨-, -, -, -, α, hα, hiα, -, rfl, h⟩ := h
  obtain ⟨-, -, -, -, β, hβ, hiβ, -, rfl, h'⟩ := h'
  rcases (isOrdinal_omega.mem (apply_mem_codomain he.1 hα)).mem_trichotomous
    (isOrdinal_omega.mem (apply_mem_codomain he.1 hβ)) with heq | heq | heq
  · exact (h' _ hα heq).1 hiα
  · rw [he.apply_inj hα hβ heq]
  · exact ((h _ hβ heq).1 hiβ).symm

private theorem many_edges (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A)
    (hξ : ξ ∈ aleph1In M) (hTf : ZFSet.IsFunc ξ (omegaFunsIn M) T)
    (ht : ∀ η ∈ ξ, Supported A η (apply T η))
    (ha : ∀ η ∈ ξ, ∀ β ∈ η, Agrees A β (apply T β) (apply T η))
    (hr : Spare A ξ r) (he : IsInjection ξ ZFSet.omega e) (hη : η ∈ ξ) :
    ∀ᶠ i in atOmega, ZFSet.pair η i ∉ A → Edge A ξ T e r i (apply (apply T η) i) := by
  have hp := apply_mem_codomain hTf hη
  have htend := (ht _ hη).1.tendsto hp
  have hfree : ∀ᶠ i in atOmega, ZFSet.pair η i ∉ A → i ∉ r ∧ ZFSet.pair ξ i ∉ A := by
    filter_upwards [hr.2 _ hη, eventually_atOmega.mpr (hA.2 _ hξ _ hη)] with i h1 h2 h3
    exact ⟨mt h1 h3, mt h2 h3⟩
  let B := {β | β ∈ ξ ∧ apply e β ∈ apply e η}
  have hb : B.Finite := by
    refine Set.Finite.of_finite_image (f := apply e) ?_
      (fun _ h _ h' hEq ↦ he.apply_inj h.1 h'.1 hEq)
    obtain ⟨n, hn⟩ := mem_omega_iff.mp (apply_mem_codomain he.1 hη)
    apply (finite_zfNat n).subset
    rintro _ ⟨β, hβ, rfl⟩
    exact hn ▸ hβ.2
  have hc : ∀ᶠ i in atOmega, ∀ β ∈ B, ZFSet.pair η i ∉ A → ZFSet.pair β i ∉ A →
      apply (apply T β) i = apply (apply T η) i := by
    refine (eventually_all_finite hb).mpr fun β hβ ↦ ?_
    have ho := isOrdinal_aleph1In.mem hξ
    rcases (ho.mem hβ.1).mem_trichotomous (ho.mem hη) with h | rfl | h
    · exact (ha _ hη _ h).mono fun i hh _ h' ↦ (hh h').symm
    · exact .of_forall fun _ _ _ ↦ rfl
    · exact (ha _ hβ.1 _ h).mono fun i hh h' _ ↦ hh h'
  filter_upwards [eventually_mem_omega, hfree, htend.eventually hfree, hc, htend.eventually hc]
    with i hi hi' hj' hci hcj hni
  have hnj := (ht _ hη).maps (mem_omegaFunsIn.mp hp).2 hi hni
  exact ⟨(hi' hni).1, (hj' hnj).1, (hi' hni).2, (hj' hnj).2, η, hη, hni, hnj, rfl,
    fun β hβ hβη ↦ ⟨hci β ⟨hβ, hβη⟩ hni, fun h' ↦
      (hcj β ⟨hβ, hβη⟩ hnj h').trans ((ht _ hη).1 _ hi)⟩⟩

/-- Extend the earlier involutions while prescribing the action on the spare set. -/
theorem extend (hAM : A ∈ M) (hA : IsDecreasingRows ZFSet.omega (aleph1In M) A)
    (hξ : ξ ∈ aleph1In M) (hT : T ∈ M) (hTf : ZFSet.IsFunc ξ (omegaFunsIn M) T)
    (ht : ∀ η ∈ ξ, Supported A η (apply T η))
    (ha : ∀ η ∈ ξ, ∀ β ∈ η, Agrees A β (apply T β) (apply T η))
    (hrM : r ∈ M) (hr : Spare A ξ r) (hs : s ∈ omegaFunsIn M) (hinv : Involution s)
    (hfix : ∀ i ∈ ZFSet.omega, i ∉ r → apply s i = i) :
    ∃ p ∈ omegaFunsIn M, Supported A ξ p ∧
      (∀ η ∈ ξ, Agrees A η (apply T η) p) ∧ ∀ i ∈ r, i ∈ ZFSet.omega → apply p i = apply s i := by
  obtain ⟨e, heM, he⟩ := isCountableIn_of_mem_aleph1In hξ
  have hξM := trans aleph1In_mem hξ
  obtain ⟨hsM, hsf⟩ := mem_omegaFunsIn.mp hs
  let E := fun i j ↦ (i ∈ r ∧ j ∈ r ∧ apply s i = j) ∨ Edge A ξ T e r i j
  obtain ⟨p, hp, hi, he', he''⟩ := complete_matching (M := M) (E := E)
    (by unfold E Edge; zfdef) (by
      rintro i hi j hj (⟨hir, hjr, rfl⟩ | h)
      · exact .inl ⟨hjr, hir, hinv _ hi⟩
      · exact .inr (h.symm ht hi)) (by
      rintro i hi j hj k hk (⟨hir, -, rfl⟩ | h) (⟨hir', -, rfl⟩ | h')
      · rfl
      · exact (h'.1 hir).elim
      · exact (h.1 hir').elim
      · exact h.unique he h')
  refine ⟨p, hp, ⟨hi, fun i hi hix ↦ he'' i hi ?_⟩, fun η hη ↦ ?_, fun i hir hi ↦ ?_⟩
  · rintro j hj (⟨hir, -⟩ | h)
    · exact hr.1 i hir hix
    · exact h.2.2.1 hix
  · filter_upwards [eventually_mem_omega, many_edges hA hξ hTf ht ha hr he hη]
      with i hi h hni
    exact he' i hi _ (apply_mem_codomain
      (mem_omegaFunsIn.mp (apply_mem_codomain hTf hη)).2 hi) (.inr (h hni))
  · have hsi := apply_mem_codomain hsf hi
    refine he' i hi _ hsi (.inl ⟨hir, ?_, rfl⟩)
    by_contra hn
    exact hn (((hinv _ hi).symm.trans (hfix _ hsi hn)) ▸ hir)

end TopologyByExample.Forcing.Internal.Tr
