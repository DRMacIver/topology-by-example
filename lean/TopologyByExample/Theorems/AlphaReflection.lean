/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaInjection
public import TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Simultaneous countable reflection of the α-properties

Every countable set can be enlarged to a countable subspace in which each
point has the same five local α-properties as in the ambient space. At
those points this agreement persists in all intermediate subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- The number of strictly earlier positions in the hierarchy. -/
def Kind.index : Kind → ℕ
  | .one => 0
  | .half => 1
  | .two => 2
  | .three => 3
  | .four => 4

/-- Different requirements occupy different positions. -/
theorem Kind.index_injective : Injective Kind.index := by
  intro i j
  cases i <;> cases j <;> simp [Kind.index]

instance : Finite Kind :=
  Finite.of_injective (fun i ↦ (⟨i.index, by cases i <;> decide⟩ : Fin 5))
    fun _ _ h ↦ Kind.index_injective (congrArg Fin.val h)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {k : Kind} {x : X} {y : Y} {f : Y → X}

/-- Subspace convergence of sets, expressed with the image in the ambient space. -/
theorem converges_image_iff (hf : IsEmbedding f) (he : f y = x) (S : Set Y) :
    Converges x (f '' S) ↔ Converges y S := by
  subst x
  constructor
  · intro h U hu
    rw [hf.isInducing.nhds_eq_comap] at hu
    obtain ⟨V, hv, hvu⟩ := mem_comap.mp hu
    exact ((h V hv).preimage hf.injective.injOn).subset fun z hz ↦
      ⟨mem_image_of_mem f hz.1, fun h ↦ hz.2 (hvu h)⟩
  intro h U hu
  refine ((h _ (hf.continuous.continuousAt.preimage_mem_nhds hu)).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hz'⟩
  exact ⟨z, ⟨hz, hz'⟩, rfl⟩

/-- The local properties pass to subspaces. -/
theorem Selects.of_embedding (h : Selects k x) (hf : IsEmbedding f) (he : f y = x) :
    Selects k y :=
  h.restrict hf.injective (converges_image_iff hf he)

/-- Solve the selection problem on all matrices supported on D. -/
def SelectsOn (k : Kind) (x : X) (D : Set X) : Prop :=
  ∀ s : ℕ → Set X, Rows x s → (∀ i, s i ⊆ D) → (k = .half → Pairwise (Disjoint on s)) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k

/-- Restrict the family of matrices. -/
theorem Selects.on (h : Selects k x) (D : Set X) : SelectsOn k x D :=
  fun s hs _ ↦ h s hs

/-- If the support of the matrix lies in a subspace, a solution there
also solves the selection problem in the ambient space. -/
theorem Selects.on_subset (h : Selects k y) (hf : IsEmbedding f) (he : f y = x)
    {D : Set X} (hD : D ⊆ range f) : SelectsOn k x D := by
  intro s hs hsub hd
  let t (i) := f ⁻¹' s i
  have him (i) : f '' t i = s i := image_preimage_eq_of_subset ((hsub i).trans hD)
  have ht : Rows y t := fun i ↦ ⟨(hs i).1.preimage hf.injective,
    .of_image f (by rw [him]; exact (hs i).2.1),
    (converges_image_iff hf he _).mp (by rw [him]; exact (hs i).2.2)⟩
  obtain ⟨A, ha, hc, hi, hl, hk⟩ := h t ht (fun e _ _ hne ↦
    disjoint_left.mpr fun _ hz hw ↦ disjoint_left.mp (hd e hne) hz hw)
  refine ⟨f '' A, ?_, hc.image f, hi.image hf.injective.injOn,
    (converges_image_iff hf he A).mpr hl, ?_⟩
  · simpa only [image_iUnion, him] using image_mono (f := f) ha
  cases k <;> simpa only [Captures, ← him, ← image_sdiff hf.injective,
      ← image_inter hf.injective, finite_image_iff hf.injective.injOn,
      infinite_image_iff hf.injective.injOn, image_nonempty] using hk

private theorem support_at (k : Kind) (x : X) :
    ∃ D : Set X, D.Countable ∧ (¬ Selects k x → D.Infinite) ∧
      ∀ E : Set X, D ⊆ E → SelectsOn k x E → Selects k x := by
  by_cases h : Selects k x
  · exact ⟨∅, countable_empty, fun hn ↦ (hn h).elim, fun _ _ _ ↦ h⟩
  unfold Selects at h
  push Not at h
  obtain ⟨s, hs, hd, bad⟩ := h
  refine ⟨⋃ n, s n, countable_iUnion fun n ↦ (hs n).1,
    fun _ ↦ (hs 0).2.1.mono (subset_iUnion s 0), fun E he hp ↦ ?_⟩
  obtain ⟨A, ha, hc, hi, hl, hk⟩ := hp s hs (fun i ↦ (subset_iUnion s i).trans he) hd
  exact (bad A ha hc hi hl hk).elim

/-- A countable set containing all the obstructions at a given point. -/
theorem simultaneous_support (x : X) :
    ∃ D : Set X, D.Countable ∧ x ∈ D ∧ (∀ k, ¬ Selects k x → D.Infinite) ∧
      ∀ E : Set X, D ⊆ E → ∀ k, SelectsOn k x E ↔ Selects k x := by
  choose T hc hi ht using fun k ↦ support_at k x
  refine ⟨insert x (⋃ k, T k), (countable_iUnion hc).insert x, mem_insert _ _, ?_, ?_⟩
  · exact fun k hk ↦ (hi k hk).mono ((subset_iUnion T k).trans (subset_insert _ _))
  exact fun E he k ↦ ⟨ht k E ((subset_iUnion T k).trans ((subset_insert _ _).trans he)),
    fun h ↦ h.on E⟩

/-- Every countable set lies in a countable subspace whose points retain
their entire local α-profile in all intermediate subspaces. -/
theorem countable_reflection {S : Set X} (hc : S.Countable) :
    ∃ D : Set X, D.Countable ∧ S ⊆ D ∧ ∀ E : Set X, D ⊆ E →
      ∀ y : E, y.val ∈ D → ∀ k, Selects k y ↔ Selects k y.val := by
  choose T ht _ _ he using simultaneous_support (X := X)
  let U : ℕ → Set X := Nat.rec S fun _ V ↦ ⋃ x ∈ V, T x
  have hu (n) : (U n).Countable := by
    induction n with
    | zero => exact hc
    | succ n ih => exact ih.biUnion fun x _ ↦ ht x
  refine ⟨⋃ n, U n, countable_iUnion hu, subset_iUnion U 0, ?_⟩
  intro E hE y hy k
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  have hnext : T y.val ⊆ ⋃ x ∈ U n, T x := fun _ h ↦ mem_iUnion₂.mpr ⟨_, hn, h⟩
  have hsub := hnext.trans ((subset_iUnion U (n + 1)).trans hE)
  refine ⟨fun h ↦ (he _ E hsub k).mp ?_, fun h ↦ h.of_embedding IsEmbedding.subtypeVal rfl⟩
  exact h.on_subset IsEmbedding.subtypeVal rfl fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩

end TopologyByExample.Alpha
