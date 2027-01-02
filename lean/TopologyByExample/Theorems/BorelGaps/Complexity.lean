/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Codes
public import TopologyByExample.Theorems.AlphaControl.Rank
public import TopologyByExample.Theorems.Transversal.Separation.Ideals

/-!
# Complexity of direct sums and their orthogonals

On a countable sum the orthogonal adds a finite support condition to
the tests on the individual columns. Carry the two bounds together so
that neither step requires an estimate for an arbitrary orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Control

variable {X Y : Type*} {I : Set (Set X)}

variable {Z : Type*} [TopologicalSpace Z]

/-- For open membership tests, using only finitely many distinct
labels from a countable set is an Fσ condition. -/
theorem fSigma_finite_support [Countable Y] (f : X → Y) {A : Z → Set X}
    (ha : ∀ x, IsOpen {u | x ∈ A u}) : FSigma {u | (f '' A u).Finite} := by
  classical
  obtain ⟨L, hl⟩ := exists_surjective_nat (Finset Y)
  let C (n : ℕ) := ⋂ x : {x | f x ∉ L n}, {u | x.val ∈ A u}ᶜ
  refine ⟨C, fun n ↦ isClosed_iInter fun x ↦ (ha x.val).isClosed_compl, ?_⟩
  ext u
  change (f '' A u).Finite ↔ _
  constructor
  · intro h
    obtain ⟨n, hn⟩ := hl h.toFinset
    refine mem_iUnion.mpr ⟨n, mem_iInter.mpr fun x ↦ ?_⟩
    obtain ⟨x, hx⟩ := x
    intro hu
    apply hx
    rw [hn, h.mem_toFinset]
    exact mem_image_of_mem f (show x ∈ A u from hu)
  intro h
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  refine (L n).finite_toSet.subset ?_
  rintro _ ⟨x, hx, rfl⟩
  by_contra hm
  exact (show x ∉ A u from mem_iInter.mp hn ⟨x, hm⟩) hx

/-- A countable intersection of Fσδ sets is Fσδ. -/
theorem fSigmaDelta_iInter {ι : Type} [Countable ι] [TopologicalSpace Y] {A : ι → Set Y}
    (ha : ∀ i, FSigmaDelta (A i)) : FSigmaDelta (⋂ i, A i) := by
  choose C hc he using ha
  cases isEmpty_or_nonempty ι
  · rw [iInter_of_empty]
    exact ⟨fun _ ↦ univ, fun _ ↦ FSigma.of_closed isClosed_univ, (iInter_const _).symm⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat (ι × ℕ)
  refine ⟨fun n ↦ C (b n).1 (b n).2, fun n ↦ hc _ _, ?_⟩
  ext y
  simp only [he, mem_iInter]
  refine ⟨fun h _ ↦ h _ _, fun h i j ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb (i, j)
  simpa only [hn] using h n

/-- An Fσ set can be tested by the same condition at each stage. -/
theorem repeat_fSigma {A : Set Z} (h : FSigma A) :
    FSigmaDelta A := ⟨fun _ ↦ A, fun _ ↦ h, (iInter_const A).symm⟩

/-- Even for open membership tests on an arbitrary parameter space,
both sides of a generated pair have Fσδ codes. -/
theorem Generated.bounds_of_open (h : Generated I) {A : Z → Set X}
    (ha : ∀ x, IsOpen {u | x ∈ A u}) :
    FSigmaDelta {u | A u ∈ I} ∧ FSigmaDelta {u | A u ∈ orth I} := by
  induction h with
  | fin X =>
    rw [orth_fin]
    have hf := fSigma_finite_support id ha
    simp only [image_id] at hf
    exact ⟨repeat_fSigma hf, repeat_fSigma (FSigma.of_closed isClosed_univ)⟩
  | @dual X K hk ih =>
    rw [show orth (orth K) = K from hk.bipolar]
    exact (ih ha).symm
  | @sum ι _ D J hk ih =>
    let B (i : ι) (u : Z) := Sigma.mk i ⁻¹' A u
    have hs (i : ι) := ih i (A := B i) fun x ↦ ha (Sigma.mk i x)
    constructor
    · have he : {u | A u ∈ directSum J} = ⋂ i, {u | B i u ∈ J i} := by
        ext u
        rw [mem_iInter]
        rfl
      rw [he]
      exact fSigmaDelta_iInter fun i ↦ (hs i).1
    have he : {u | A u ∈ orth (directSum J)} =
        {u | (Sigma.fst '' A u).Finite} ∩ ⋂ i, {u | B i u ∈ orth (J i)} := by
      ext u
      rw [mem_inter_iff, mem_iInter]
      exact mem_orth_directSum_iff fun i ↦ (hk i).bipolar
    rw [he]
    exact (repeat_fSigma (fSigma_finite_support _ ha)).inter
      (fSigmaDelta_iInter fun i ↦ (hs i).2)
  | @iso X Y K e _ ih =>
    rw [orth_transport]
    apply ih (A := fun u ↦ e '' A u)
    intro x
    simp only [Equiv.image_eq_preimage_symm]
    exact ha _

/-- The Fσδ bound of Guevara and Uzcátegui, by simultaneous induction. -/
theorem Generated.bounds (h : Generated I) :
    FSigmaDelta (incidence I) ∧ FSigmaDelta (incidence (orth I)) := by
  apply h.bounds_of_open (A := fun u : X → Bool ↦ {x | u x = true})
  intro x
  exact (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous fun u : X → Bool ↦ u x from continuous_apply x)

end TopologyByExample.Alpha.Transversal.Separation
