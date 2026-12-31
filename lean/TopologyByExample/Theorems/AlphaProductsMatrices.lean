/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectors
public import TopologyByExample.Theorems.AlphaProductsPowers
public import TopologyByExample.Theorems.FrechetSequentialSets
public import TopologyByExample.Theorems.AlphaThreeBounds
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# Failure of α₄ in a product of two countable Fréchet–Urysohn spaces

Put the two systems of tests on separate matrices, taking each corner to be
the only nonisolated point of that matrix. Pairing the rows gives an array
with no convergent diagonal even on an infinite set of rows. Neither matrix
can therefore have α₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped Cardinal

namespace TopologyByExample.Alpha.Crossed

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable (p : Pair) (i : Bool)

/-- One side of a pair of incompatible matrix tests. -/
def Side (_p : Pair) (_i : Bool) := D

/-- The matrix topology given by the tests on this side. -/
instance : TopologicalSpace (Side p i) := grid (p.tests i)
/-- Each side has countably many cells. -/
instance : Countable (Side p i) := inferInstanceAs (Countable D)
/-- The corner belongs to each side. -/
instance : Nonempty (Side p i) := ⟨(0, 0)⟩

/-- Singletons can be removed from any open set. -/
theorem t1 : T1Space (Side p i) := by
  refine ⟨fun {x} ↦ isOpen_compl_iff.mp ?_⟩
  intro _ A _
  exact (finite_singleton x).subset fun y hy ↦ not_not.mp hy.2

/-- Only the corner is nonisolated. -/
theorem almostDiscrete : AlmostDiscreteSpace (Side p i) := by
  refine ⟨(⟨0, 0⟩ : D), fun ho ↦ ?_, fun x hx h ↦ (hx (Eq.symm h)).elim⟩
  have hf := ho rfl _ (p.rows i 1)
  exact row_infinite 1 (hf.subset fun z hz ↦ ⟨hz, fun he ↦ one_ne_zero
    ((show z.1 = 1 from hz).symm.trans (congrArg Prod.fst (mem_singleton_iff.mp he)))⟩)

/-- Neighbourhoods are specified by requiring a family of sets to converge. -/
theorem frechet : FrechetUrysohnSpace (Side p i) :=
  frechet_of_converging_sets ((0, 0) : D) (Avoids (p.tests i)) fun _ ↦ Iff.rfl

/-- Each matrix admits the selections required for α₄. -/
theorem four : Space .four (Side p i) := by
  change @Space .four D (grid (p.tests i))
  let := grid (p.tests i)
  constructor
  intro x s hs _
  by_cases hx : x = (0, 0)
  · subst x
    obtain ⟨A, ha, hi, hu, hc⟩ := p.select i s (fun n ↦ (hs n).2.1)
      (fun n ↦ (converges_iff _ _).mp (hs n).2.2)
    exact ⟨A, ha, to_countable _, hi, (converges_iff _ _).mpr hu, hc⟩
  have ho : IsOpen {x} := fun hn ↦ False.elim (hx (Eq.symm hn))
  have hf := (hs 0).2.2 {x} (ho.mem_nhds (mem_singleton x))
  exact False.elim ((hs 0).2.1 (hf.of_sdiff (finite_singleton _)))

/-- One cell in the chosen matrix. -/
def cell (n k : ℕ) : Side p i := (n, k)

/-- Each standard row tends to the corner on each side. -/
private theorem tendsto_row (n : ℕ) :
    Tendsto (cell p i n) atTop (𝓝 (cell p i 0 0)) := by
  have ht : Converges (cell p i 0 0) (row n) := (converges_iff _ _).mpr (p.rows i n)
  refine tendsto_def.mpr fun U hu ↦ ?_
  rw [← Nat.cofinite_eq_atTop, mem_cofinite]
  exact ((ht U hu).preimage (Prod.mk_right_injective n).injOn).subset fun _ h ↦ ⟨rfl, h⟩

/-- A diagonal through infinitely many rows cannot converge on both sides. -/
theorem not_four_product : ¬Space .four (Side p false × Side p true) := by
  intro h
  let f (n k : ℕ) : Side p false × Side p true := ((n, k), (n, k))
  have ht (n : ℕ) : Tendsto (f n) atTop (𝓝 (f 0 0)) :=
    (tendsto_row p false n).prodMk_nhds (tendsto_row p true n)
  obtain ⟨r, c, hr, hd⟩ := sequence_diagonal ht
  let d (n : ℕ) : D := (r n, c n)
  have hi : Injective d := fun _ _ e ↦ hr.injective (Prod.mk.inj e).1
  have hf : RowFinite (range d) := by
    intro k
    apply ((finite_Iic k).image d).subset
    rintro _ ⟨hk, n, rfl⟩
    exact ⟨n, (hr.id_le n).trans_eq (show r n = k from hk), rfl⟩
  exact infinite_range_of_injective hi (p.separate _ hf
    ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p false) hd.fst_nhds))
    ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p true) hd.snd_nhds)))

/-- The marked pairs form a sequentially closed set missing a point of its closure. -/
theorem not_sequential_product : ¬SequentialSpace (Side p false × Side p true) := by
  intro h
  have := t1 p false
  have := t1 p true
  obtain ⟨E, hr, ho, hw⟩ := p.witness
  let d (z : D) : Side p false × Side p true := (z, z)
  have hc : d (0, 0) ∈ closure (d '' E) := by
    apply mem_closure_iff_nhds.mpr
    intro W hW
    obtain ⟨U, hu, V, hv, hUV⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨z, hz, hu', hv'⟩ := hw U V
      (fun A ha ↦ (show Converges (cell p false 0 0) A from
        (converges_iff _ _).mpr ha) _ hu)
      (fun A ha ↦ (show Converges (cell p true 0 0) A from
        (converges_iff _ _).mpr ha) _ hv)
    exact ⟨d z, hUV ⟨hu', hv'⟩, mem_image_of_mem _ hz⟩
  have hs : IsSeqClosed (d '' E) := by
    rintro u ⟨x, y⟩ hu ht
    choose z hz he using hu
    have ht' : Tendsto (d ∘ z) atTop (𝓝 (x, y)) := (show d ∘ z = u from funext he).symm ▸ ht
    have finish (F : Set D) (hf : F.Finite) (hev : ∀ᶠ n in atTop, z n ∈ F) : (x, y) ∈ d '' E :=
      image_mono inter_subset_right ((hf.inter_of_left E).image d |>.isClosed.mem_of_tendsto ht'
        (hev.mono fun n hn ↦ mem_image_of_mem _ ⟨hn, hz n⟩))
    by_cases hx : x = cell p false 0 0
    · by_cases hy : y = cell p true 0 0
      · subst x y
        have hf := p.separate (range z)
          (fun i ↦ (hr i).subset (inter_subset_inter Subset.rfl (range_subset_iff.mpr hz)))
          ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p false) ht'.fst_nhds))
          ((converges_iff _ _).mp (WeakLimits.range_converges (X := Side p true) ht'.snd_nhds))
        exact finish _ hf (Eventually.of_forall mem_range_self)
      have hv : IsOpen {y} := fun h ↦ (hy (Eq.symm h)).elim
      exact finish _ (finite_singleton y) (ht'.snd_nhds (hv.mem_nhds (mem_singleton _)))
    have hu : IsOpen {x} := fun h ↦ (hx (Eq.symm h)).elim
    exact finish _ (finite_singleton x) (ht'.fst_nhds (hu.mem_nhds (mem_singleton _)))
  obtain ⟨z, hz, he⟩ := hs.isClosed.closure_subset hc
  exact ho ((Prod.mk.inj he).1 ▸ hz)

/-- Neither side has α₃, since an α₃ factor preserves α₄. -/
theorem not_three : ¬Space .three (Side p i) := by
  cases i
  · exact fun h ↦ not_four_product p (three_four_prod h (four p true))
  exact fun h ↦ not_four_product p
    ((space_iff (Homeomorph.prodComm _ _)).mp (three_four_prod h (four p false)))

/-- A choice of the two families under 𝔱 = 𝔠. -/
def model (h : towerNumber = 𝔠) : Pair := Classical.choice (exists_pair (bounding_of_tower h))

end TopologyByExample.Alpha.Crossed
