/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.RigidPseudoArcTree
public import TopologyByExample.Operators.ArclessAttachmentBase
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Countable dispersion sets in trees of spaces

Delete a countable dispersion set in each piece. Each coordinate projection is locally
constant at remaining points over its dispersion set, since such points lie off the
corresponding piece. Thus each projection is constant on every preconnected subset of the
remainder. This applies both to the compatible tree of tuples and to attachments to a core.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample

private theorem eq_of_locally_constant_over_dispersion {Z P : Type*}
    [TopologicalSpace Z] [TopologicalSpace P] [T1Space P]
    {S : Set Z} (hc : IsPreconnected S) {D : Set P} (ht : IsTotallyDisconnected Dᶜ)
    {f : Z → P} (hf : Continuous f)
    (hl : ∀ z ∈ S, f z ∈ D → z ∈ interior (f ⁻¹' {f z}))
    {x y : Z} (hx : x ∈ S) (hy : y ∈ S) : f x = f y := by
  by_cases h : f '' S ⊆ Dᶜ
  · exact ht _ h (hc.image f hf.continuousOn) (mem_image_of_mem f hx) (mem_image_of_mem f hy)
  obtain ⟨_, ⟨z, hz, rfl⟩, hn⟩ := not_subset.mp h
  have hd : f z ∈ D := not_not.mp hn
  let E := f ⁻¹' {f z}
  have hopen : IsOpen Eᶜ := (isClosed_singleton.preimage hf).isOpen_compl
  have hsub : S ⊆ interior E := by
    refine hc.subset_left_of_subset_union isOpen_interior hopen
      (disjoint_compl_right.mono_left interior_subset) ?_ ⟨z, hz, hl z hz hd⟩
    intro w hw
    by_cases he : f w = f z
    · left
      have hi := hl w hw (he.symm ▸ hd)
      rw [he] at hi
      exact hi
    · exact Or.inr he
  have same (w : Z) (hw : w ∈ S) : f w = f z := interior_subset (hsub hw)
  exact (same x hx).trans (same y hy).symm

namespace RigidPseudoArcTree

variable {P : Type*} {o : P} {parent : ℕ → ℕ} {attachment : ℕ → P}

local notation "Tree" => Attached o parent attachment

private theorem trunc_of_active (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) {x : Tree} {n : ℕ} (hx : x.val n ≠ o) :
    trunc hp n x = stagePiece hp o attachment n o := by
  have hact : (trunc hp (n + 1) x).val n ≠ o := by simpa [trunc] using hx
  rw [← trunc_trunc hp (Nat.le_succ n) x,
    eq_stagePiece_of_active hp ha (trunc_mem_finiteStage hp (n + 1) x) hact, trunc_stagePiece]

/-- A countable dispersion set in the factor gives one in the compatible tree of tuples. -/
public theorem countableDispersion_attached [TopologicalSpace P] [T1Space P]
    [HasCountableDispersionSet P] (hp : ∀ n ≠ 0, parent n < n)
    (ha : ∀ n ≠ 0, attachment n ≠ o) : HasCountableDispersionSet Tree := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := P)
  refine ⟨⋃ n, stagePiece hp o attachment n '' D,
    countable_iUnion fun _ ↦ hd.image _, ?_⟩
  intro S hs hc x hx y hy
  refine Subtype.ext (funext fun n ↦ ?_)
  let f (z : Tree) := z.val n
  have hf : Continuous f := (continuous_apply n).comp continuous_subtypeVal
  refine eq_of_locally_constant_over_dispersion hc ht hf ?_ hx hy
  intro z hz hzD
  have hne : z ≠ stagePiece hp o attachment n (z.val n) :=
    fun h ↦ hs hz (mem_iUnion.mpr ⟨n, _, hzD, h.symm⟩)
  by_cases h : ∃ m, n < m ∧ z.val m ≠ o
  · obtain ⟨m, hm, hzm⟩ := h
    let U := {v : Tree | v.val m ≠ o}
    have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage
      ((continuous_apply m).comp continuous_subtypeVal)
    refine interior_maximal ?_ hu hzm
    intro v hv
    have he := (trunc_of_active hp ha hv).trans (trunc_of_active hp ha hzm).symm
    change v.val n = z.val n
    simpa only [trunc, hm, ↓reduceIte] using congrArg (fun w : Tree ↦ w.val n) he
  push Not at h
  have hfin : z ∈ finiteStage (n + 1) := fun k hk ↦ h k hk
  have ho : z.val n = o := by
    by_contra hn
    exact hne (eq_stagePiece_of_active hp ha hfin hn)
  have hfin' : z ∈ finiteStage n := by
    intro k hk
    rcases eq_or_lt_of_le hk with rfl | hl
    · exact ho
    · exact h k hl
  let U := {v : Tree | trunc hp n v ≠ stagePiece hp o attachment n o}
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage (continuous_trunc hp n)
  have hzU : z ∈ U := by
    rw [ho] at hne
    exact fun he ↦ hne ((trunc_eq_self hp hfin').symm.trans he)
  refine interior_maximal ?_ hu hzU
  intro v hv
  change v.val n = z.val n
  rw [ho]
  exact by_contra fun hn ↦ hv (trunc_of_active hp ha hn)

end RigidPseudoArcTree

namespace ArclessAttachment

/-- Countable dispersion sets in the core and the attached spaces suffice for their union. -/
public theorem countableDispersion {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]
    [T1Space X] [T1Space T] [HasCountableDispersionSet X] [HasCountableDispersionSet T]
    (d : ℕ → X) (r : ℕ → T) : HasCountableDispersionSet (Space d r) := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨E, he, hu⟩ := HasCountableDispersionSet.exists_set (X := T)
  refine ⟨core d r '' D ∪ ⋃ n, leaf d r n '' E,
    (hd.image _).union (countable_iUnion fun _ ↦ he.image _), ?_⟩
  intro S hs hc x hx y hy
  refine Subtype.ext (Prod.ext ?_ (funext fun n ↦ ?_))
  · have hf : Continuous (fun z : Space d r ↦ z.val.1) := continuous_subtypeVal.fst
    refine eq_of_locally_constant_over_dispersion hc ht hf ?_ hx hy
    intro z hz hzD
    have hactive : ∃ n, z.val.2 n ≠ r n := by
      by_contra! h
      exact hs hz (Or.inl ⟨_, hzD, (eq_core h).symm⟩)
    obtain ⟨n, hn⟩ := hactive
    let U := {v : Space d r | v.val.2 n ≠ r n}
    have hopen : IsOpen U := isClosed_singleton.isOpen_compl.preimage
      ((continuous_apply n).comp continuous_subtypeVal.snd)
    exact interior_maximal (fun v hv ↦ (v.property n hv).1.trans (z.property n hn).1.symm)
      hopen hn
  · have hf : Continuous (fun z : Space d r ↦ z.val.2 n) :=
      (continuous_apply n).comp continuous_subtypeVal.snd
    refine eq_of_locally_constant_over_dispersion hc hu hf ?_ hx hy
    intro z hz hzE
    have hzU : z ∈ (range (leaf d r n))ᶜ := by
      rintro ⟨t, rfl⟩
      exact hs hz (Or.inr (mem_iUnion.mpr ⟨n, t, by simpa using hzE, rfl⟩))
    have inactive (v : Space d r) (hv : v ∈ (range (leaf d r n))ᶜ) : v.val.2 n = r n := by
      by_contra hn
      exact hv ⟨_, (eq_leaf hn).symm⟩
    exact interior_maximal (fun v hv ↦ (inactive v hv).trans (inactive z hzU).symm)
      (isClosedEmbedding_leaf d r n).isClosed_range.isOpen_compl hzU

end ArclessAttachment

end TopologyByExample
