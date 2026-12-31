/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongBlocks
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# The support families for incompatible selections with strong fan tightness

Old left supports need only be almost disjoint. Every new right support
must almost miss every left support, including those chosen later. A
row-finite set almost missing all final right supports must be covered
modulo finite by finitely many left supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Filter

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable {I J : Type} {F : Supports I} {G : Supports J}
  {x : Tuple} {s : Array} {A : Set D} {P : ℕ → Set D}

/-- A finite union of left supports covers this set modulo a finite remainder. -/
def Covered (F : Supports I) (A : Set D) : Prop :=
  ∃ T : Set I, T.Finite ∧ (A \ ⋃ i ∈ T, F false i).Finite

/-- Properties required of the final families of supports. -/
structure Complete (F : Supports I) : Prop where
  /-- Each support meets every row finitely. -/
  rows : ∀ b i, RowFinite (F b i)
  /-- Distinct left supports meet finitely. -/
  ad : ∀ ⦃i j⦄, i ≠ j → (F false i ∩ F false j).Finite
  /-- Any two supports on opposite sides meet finitely. -/
  orth : ∀ i j, (F false i ∩ F true j).Finite
  /-- A set missed by the rows and right supports has a finite cover modulo finite. -/
  cover : ∀ A, RowFinite A → (∀ i, (A ∩ F true i).Finite) → Covered F A
  /-- Every feasible list of candidates has a suitable selection. -/
  resolve : ∀ x s, Feasible F x s →
    ∃ j : ℕ → I, Injective j ∧ Resolves F x s (F false ∘ j)

/-- A finite cover uses only the earlier supports after extension of the families. -/
theorem Covered.extend (h : Covered F A) (f : I → J) (hf : ∀ b i, G b (f i) = F b i) :
    Covered G A := by
  obtain ⟨T, ht, ha⟩ := h
  refine ⟨f '' T, ht.image f, ha.subset (sdiff_subset_sdiff Subset.rfl ?_)⟩
  refine iUnion₂_subset fun i hi ↦ ?_
  rw [← hf]
  exact fun _ h ↦ mem_iUnion₂.mpr ⟨f i, mem_image_of_mem _ hi, h⟩

/-- Feasibility passes to earlier families by reindexing the finite requests. -/
theorem Feasible.restrict (h : Feasible G x s) (f : I → J) (hf : ∀ b i, G b (f i) = F b i) :
    Feasible F x s := by
  classical
  let g (t : Coord × (I ⊕ D)) := (t.1, Sum.map f id t.2)
  intro n T
  obtain ⟨m, hm⟩ := h n (T.image g)
  refine ⟨m, fun t ht ↦ ?_⟩
  have hh := hm (g t) (Finset.mem_image_of_mem g ht)
  rcases t with ⟨i, j | d⟩
  · simpa [g, hf] using hh
  exact hh

/-- A selection stays valid after extension of the support families. -/
theorem Resolves.extend (h : Resolves F x s P) (f : I → J) (hf : ∀ b i, G b (f i) = F b i) :
    Resolves G x s P := by
  obtain ⟨v, hv, hs, ht⟩ := h
  refine ⟨v, hv, hs, fun i ↦ (ht i).imp_left ?_⟩
  rintro ⟨B, hb, hB⟩
  refine ⟨B, ?_, hB⟩
  rcases hb with h | h | ⟨j, rfl⟩
  · exact .inl h
  · exact .inr (.inl h)
  exact .inr (.inr ⟨f j, (hf _ _).symm⟩)

/-- If no finite collection of left supports suffices, a new right support
can witness this while avoiding every old left support modulo finite. -/
theorem choose_right (hi : #I < pseudoIntersectionNumber) (hr : RowFinite A)
    (ha : ¬Covered F A) :
    ∃ B, RowFinite B ∧ (∀ i, (F false i ∩ B).Finite) ∧ (A ∩ B).Infinite := by
  let K := Sum.elim (F false) (fun d : D ↦ {d})
  have ht (T : Finset (I ⊕ D)) : ∃ z : A, ∀ t ∈ T, z.val ∉ K t := by
    have hm : (A \ ⋃ i ∈ T.toLeft, F false i).Infinite :=
      fun h ↦ ha ⟨_, T.toLeft.finite_toSet, h⟩
    obtain ⟨z, ⟨hz, hn⟩, he⟩ := hm.exists_notMem_finset T.toRight
    refine ⟨⟨z, hz⟩, ?_⟩
    rintro (i | d) hh hc
    · exact hn (mem_iUnion₂.mpr ⟨i, Finset.mem_toLeft.mpr hh, hc⟩)
    exact he ((show z = d from hc).symm ▸ Finset.mem_toRight.mpr hh)
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (PowerMatrices.add_countable hi) (fun t (z : A) ↦ z.val ∉ K t) ht
  let f (n) := (u n).val
  have hf : range f ⊆ A := range_subset_iff.mpr fun _ ↦ (u _).property
  refine ⟨range f, fun n ↦ (hr n).subset (inter_subset_inter Subset.rfl hf), fun i ↦ ?_, ?_⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp (hu (.inl i))
    apply ((finite_Iio N).image f).subset
    rintro _ ⟨hz, n, rfl⟩
    exact ⟨n, show n < N from lt_of_not_ge fun hn ↦ hN n hn hz, rfl⟩
  intro h
  have hs := h.subset (subset_inter hf Subset.rfl)
  obtain ⟨n, hn⟩ := (hs.eventually_all.mpr fun d _ ↦ hu (.inr d)).exists
  exact hn (f n) (mem_range_self n) rfl

end TopologyByExample.Alpha.Crossed.Strong
