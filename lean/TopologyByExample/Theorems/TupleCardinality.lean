/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.OrbitIntersections
public import TopologyByExample.Theorems.DenseClosureCodes
import all TopologyByExample.Theorems.OrbitIntersections
import all TopologyByExample.Theorems.DenseClosureCodes
import all TopologyByExample.Theorems.LeafBundle027

/-!
# Cardinal bounds from finite neighbourhood obstructions

For points with the same closure record, intersecting a countable set with
a neighbourhood of any one point preserves adherence at all of them.
Thus a bound on simultaneous intersections makes each record fibre finite.
For sequential spaces the same obstruction bounds the number of limits
of each sequence. Closing a dense set under these limits then suffices.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.TupleCardinality

open OrbitIntersections

variable {X : Type*} [TopologicalSpace X] {m : ℕ}

/-- If at most countably many points can be limits of a given sequence, closing a
small dense subset under all such limits gives a small sequential space. -/
public theorem sequential_small [SequentialSpace X] (hd : Cardinals.density X ≤ 𝔠)
    (hl : ∀ u : ℕ → X, {x | Tendsto u atTop (𝓝 x)}.Countable) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp only [mk_eq_zero, zero_le]
  obtain ⟨S, hS, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let L (u : ℕ → X) := {x | Tendsto u atTop (𝓝 x)}
  choose! f hf using fun u (hu : (L u).Nonempty) ↦ (hl u).exists_eq_range hu
  obtain ⟨D, hsd, hs, hclosed⟩ := PiBounds.close_countable S (hc.trans hd)
    (fun u k ↦ f u (k 0).1)
  have hcD : IsClosed D := by
    apply SequentialSpace.isClosed_of_seq
    intro u x hu hx
    obtain ⟨i, rfl⟩ := (show x ∈ range (f u) by rw [← hf u ⟨x, hx⟩]; exact hx)
    exact hclosed u hu (fun _ ↦ (i, 0))
  rw [← hcD.closure_eq, (hS.mono hsd).closure_eq, mk_univ] at hs
  exact hs

/-- The set of limits of a sequence cannot contain m points that can be
separated by simultaneous open neighbourhoods. -/
public theorem finite_limits (hs : SeparatesTuples X m) (u : ℕ → X) :
    {x | Tendsto u atTop (𝓝 x)}.Finite := by
  by_contra hn
  let S := {x | Tendsto u atTop (𝓝 x)}
  have : Infinite S := Set.infinite_coe_iff.mpr hn
  let e : Fin m ↪ S := Fin.valEmbedding.trans (Infinite.natEmbedding _)
  obtain ⟨V, hV, hm, he⟩ := hs _ (Subtype.val_injective.comp e.injective)
  have hall : ∀ᶠ k in atTop, ∀ i, u k ∈ V i :=
    eventually_all.mpr fun i ↦ (e i).property ((hV i).mem_nhds (hm i))
  obtain ⟨k, hk⟩ := hall.exists
  exact he ⟨u k, hk⟩

/-- Finite-dimensional sequential T₁ spaces of small density have small cardinality. -/
public theorem sequential [T1Space X] [FiniteDimensionalSpace X] [SequentialSpace X]
    (hd : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact sequential_small hd fun u ↦ (finite_limits (dimension hn) u).countable

open DenseClosureCodes

private theorem move {D C : Set X} {x y : X}
    (he : code D x = code D y) (hc : C.Countable) (hsub : C ⊆ D) (hx : x ∈ closure C) :
    y ∈ closure C := by
  obtain ⟨g, rfl⟩ := hc.exists_eq_range (closure_nonempty_iff.mp ⟨x, hx⟩)
  let p (n : ℕ) : D := ⟨g n, hsub (mem_range_self n)⟩
  have hm : p ∈ code D x := hx
  rw [he] at hm
  exact hm

private theorem finite_fibre (hs : SeparatesTuples X m) {D : Set X} (x : X)
    (ha : ∃ C ⊆ D, C.Countable ∧ x ∈ closure C) :
    {y | code D y = code D x}.Finite := by
  classical
  by_contra hn
  let S := {y | code D y = code D x}
  have : Infinite S := Set.infinite_coe_iff.mpr hn
  let e : Fin m ↪ S := Fin.valEmbedding.trans (Infinite.natEmbedding _)
  obtain ⟨V, hV, hm, he⟩ := hs _ (Subtype.val_injective.comp e.injective)
  have aux (F : Finset (Fin m)) :
      ∃ C ⊆ D, C.Countable ∧ x ∈ closure C ∧ ∀ i ∈ F, C ⊆ V i := by
    induction F using Finset.induction_on with
    | empty =>
      obtain ⟨C, hc, hcnt, hx⟩ := ha
      exact ⟨C, hc, hcnt, hx, by simp⟩
    | @insert i F _ ih =>
      obtain ⟨C, hc, hcnt, hx, hsub⟩ := ih
      have hei : code D (e i).val = code D x := (e i).property
      have hy := move hei.symm hcnt hc hx
      have hz := (hV i).inter_closure (show (e i).val ∈ V i ∩ closure C from ⟨hm i, hy⟩)
      have hsub' := (inter_subset_right (s := V i)).trans hc
      have hcnt' := hcnt.mono (inter_subset_right (s := V i))
      refine ⟨V i ∩ C, hsub', hcnt', move hei hcnt' hsub' hz, ?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact inter_subset_left
      · exact inter_subset_right.trans (hsub j hj)
  obtain ⟨C, -, -, hx, hsub⟩ := aux Finset.univ
  obtain ⟨z, hz⟩ := closure_nonempty_iff.mp ⟨x, hx⟩
  exact he ⟨z, fun i ↦ hsub i (Finset.mem_univ i) hz⟩

/-- A countable approximation inside each dense set suffices for the power bound. -/
public theorem approximable (hs : SeparatesTuples X m) (hd : Cardinals.density X ≤ 𝔠)
    (ha : ∀ D : Set X, Dense D → ∀ x : X, ∃ C ⊆ D, C.Countable ∧ x ∈ closure C) :
    #X ≤ 2 ^ 𝔠 := by
  refine DenseClosureCodes.bound hd fun D hD x ↦ ?_
  exact (le_aleph0_iff_set_countable.mpr
    (finite_fibre hs x (ha D hD x)).countable).trans (aleph0_le_continuum.trans (cantor 𝔠).le)

/-- A countable local π-base gives a countable approximation in each dense set. -/
public theorem pi_approx [CountablePiCharacter X] {D : Set X} (hd : Dense D) (x : X) :
    ∃ C ⊆ D, C.Countable ∧ x ∈ closure C := by
  obtain ⟨B, ho, hb⟩ := PiBounds.local_family x
  choose g hg hgd using fun n ↦ hd.inter_open_nonempty _ (ho _ (mem_range_self n)).1
    (ho _ (mem_range_self n)).2
  refine ⟨range g, range_subset_iff.mpr hgd, countable_range _, mem_closure_iff.mpr ?_⟩
  intro U hU hx
  obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hb U hU hx
  exact ⟨_, hsub (hg k), mem_range_self _⟩

variable [T1Space X] [FiniteDimensionalSpace X]

/-- Closure records in a finite-dimensional T₁ space of countable tightness. -/
public theorem tight [CountablyTightSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact approximable (dimension hn) hd fun D hD x ↦ CountablyTightSpace.out D x (hD x)

/-- Closure records in a finite-dimensional T₁ space of countable π-character. -/
public theorem local_pi [CountablePiCharacter X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 2 ^ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact approximable (dimension hn) hd fun _ hD x ↦ pi_approx hD x

end TopologyByExample.TupleCardinality
