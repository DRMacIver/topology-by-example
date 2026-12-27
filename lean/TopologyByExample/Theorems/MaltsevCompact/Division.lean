/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.DivisionPatch

/-!
# Division up to homotopy on compact parameter spaces

A finite closed cover suffices to extend a continuous family of solutions
of a homotopy division problem. In particular one may prescribe the unit
as the quotient on the diagonal and a constant path there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
  {μ : C(X × X, X)} {y z d : Z → X} {A B : Set Z} {H p : I × Z → X} {e : X}

/-- Adjoin one closed set over which the left factor is homotopic to the unit. -/
theorem Division.adjoin (h : Division μ y z A d H) (hX : CompactANE X)
    (he : ∀ x, μ (e, x) = x) (hz : Continuous z)
    (ha : IsClosed A) (hb : IsClosed B)
    (hp : ContinuousOn p (univ ×ˢ B)) (hp₀ : ∀ b ∈ B, p (0, b) = e)
    (hp₁ : ∀ b ∈ B, p (1, b) = y b) :
    ∃ d' H', Division μ y z (A ∪ B) d' H' ∧ EqOn d' d A ∧ EqOn H' H (univ ×ˢ A) := by
  obtain ⟨d₁, H₁, h₁, hd₁, he₁⟩ := (h.mono inter_subset_left).extend_patch hX he hz
    (ha.inter hb) hb inter_subset_right hp hp₀ hp₁
  obtain ⟨d', hd', hda, hdb⟩ := paste ha hb h.divisor h₁.divisor
    (fun _ a b ↦ (hd₁ ⟨a, b⟩).symm)
  obtain ⟨H', hH', hHa, hHb⟩ := paste (isClosed_univ.prod ha) (isClosed_univ.prod hb)
    h.paths h₁.paths (fun _ a b ↦ (he₁ ⟨a.1, a.2, b.2⟩).symm)
  refine ⟨d', H', ⟨hd', by rwa [prod_union], ?_, ?_⟩, hda, hHa⟩
  · rintro b (a | a)
    · rw [hHa ⟨mem_univ _, a⟩, h.start b a, hda a]
    · rw [hHb ⟨mem_univ _, a⟩, h₁.start b a, hdb a]
  · rintro b (a | a)
    · exact (hHa (x := (1, b)) ⟨mem_univ _, a⟩).trans (h.finish b a)
    · exact (hHb (x := (1, b)) ⟨mem_univ _, a⟩).trans (h₁.finish b a)

variable [PathConnectedSpace X]

/-- Homotopy division extends from a closed subset of the parameter space. -/
theorem Division.extend (h : Division μ y z A d H) (hX : CompactANE X)
    (he : ∀ x, μ (e, x) = x) (hy : Continuous y) (hz : Continuous z) (ha : IsClosed A) :
    ∃ d' H', Division μ y z univ d' H' ∧ EqOn d' d A ∧ EqOn H' H (univ ×ˢ A) := by
  classical
  choose B hB hi hpaths using hX.local_paths hy e
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun b ↦ interior (B b))
    (fun _ ↦ isOpen_interior) fun b _ ↦ mem_iUnion.mpr ⟨b, hi b⟩
  have aux (t : Finset Z) :
      ∃ U : Set Z, ∃ d' H', IsClosed U ∧ A ⊆ U ∧ (∀ b ∈ t, B b ⊆ U) ∧
        Division μ y z U d' H' ∧ EqOn d' d A ∧ EqOn H' H (univ ×ˢ A) := by
    induction t using Finset.induction_on with
    | empty =>
      exact ⟨A, d, H, ha, Subset.rfl, by simp, h, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩
    | @insert b t _ ih =>
      obtain ⟨U, d₀, H₀, hu, hau, hbu, h₀, hd, hh⟩ := ih
      obtain ⟨p, hp, hp₀, hp₁⟩ := hpaths b
      obtain ⟨d', H', h', hd', hh'⟩ := h₀.adjoin hX he hz hu (hB b) hp hp₀ hp₁
      refine ⟨U ∪ B b, d', H', hu.union (hB b), hau.trans subset_union_left,
        ?_, h', (hd'.mono hau).trans hd, (hh'.mono (prod_mono_right hau)).trans hh⟩
      intro b' hb'
      rcases Finset.mem_insert.mp hb' with rfl | hb'
      · exact subset_union_right
      · exact (hbu b' hb').trans subset_union_left
  obtain ⟨U, d', H', -, -, hU, h', hd, hh⟩ := aux s
  refine ⟨d', H', h'.mono ?_, hd, hh⟩
  intro b hb
  obtain ⟨b', hb', hh⟩ := mem_iUnion₂.mp (hs hb)
  exact hU b' hb' (interior_subset hh)

/-- For a two-sided unit one may prescribe the constant solution on the diagonal. -/
theorem CompactANE.division [CompactSpace X] [T2Space X] (hX : CompactANE X)
    (hl : ∀ x, μ (e, x) = x) (hr : ∀ x, μ (x, e) = x) :
    ∃ (d : X × X → X) (H : I × X × X → X), Continuous d ∧ Continuous H ∧
      (∀ x, d (x, x) = e) ∧ (∀ t x, H (t, x, x) = x) ∧
      (∀ y z, H (0, y, z) = μ (y, d (y, z))) ∧ ∀ y z, H (1, y, z) = z := by
  have h : Division μ Prod.fst Prod.snd (diagonal X) (fun _ ↦ e)
      (fun q ↦ q.2.1) := ⟨continuousOn_const, continuous_snd.fst.continuousOn,
        fun b _ ↦ (hr b.1).symm, fun _ h ↦ h⟩
  obtain ⟨d, H, h', hd, hh⟩ :=
    h.extend hX hl continuous_fst continuous_snd isClosed_diagonal
  refine ⟨d, H, continuousOn_univ.mp h'.divisor, ?_, fun x ↦ hd (x := (x, x)) rfl,
    fun t x ↦ hh (x := (t, x, x)) ⟨mem_univ _, rfl⟩,
    fun y z ↦ h'.start (y, z) (mem_univ _), fun y z ↦ h'.finish (y, z) (mem_univ _)⟩
  simpa only [univ_prod_univ, continuousOn_univ] using h'.paths

end TopologyByExample.MaltsevCompact
