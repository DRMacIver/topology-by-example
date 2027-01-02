/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Reserve
public import TopologyByExample.Theorems.AlphaOverlap.Blocks
public import TopologyByExample.Theorems.AlphaOverlap.Spaces
public import TopologyByExample.Theorems.AlphaBoundedOverlap
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Row bounds do not suffice for compact incidence

At any allowed scale κ, the rich array of rank ω · κ blocks
cofinite selection. The example admits cofinite selection at every
smaller rank and has a strongly Fréchet countable power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics

variable {δ : Scale} {s : ℕ → Set D} {C : Set D}

/-- A rich set meets almost every row of a point-finite array in
infinitely many cells. Two rounds of the game suffice. -/
theorem Rich.intersections (h : Rich δ s C) (hp : PointFinite s) :
    {n | (C ∩ s n).Finite}.Finite := by
  by_contra hi
  have hl : 2 < δ.bound := by simpa using δ.nat_lt 2
  apply h 0 ⟨2, hl⟩
  rw [Spoil]
  refine .inr ⟨⟨1, mem_Iio.mpr one_lt_two⟩, 1, fun N ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := Set.Infinite.exists_gt hi N
  refine ⟨{n}, le_of_eq (Finset.card_singleton _), by simpa using he.le, ?_⟩
  rw [Spoil]
  refine .inr ⟨⟨0, mem_Iio.mpr zero_lt_one⟩, 1, fun M ↦ ?_⟩
  have hf := (show (C ∩ s n).Finite from hn).biUnion fun z _ ↦ hp z
  obtain ⟨m, hm, hm'⟩ := hf.infinite_compl.exists_gt M
  refine ⟨{m}, le_of_eq (Finset.card_singleton _), by simpa using hm'.le, ?_⟩
  apply Spoil.done
  intro z hz
  exact (hm (mem_iUnion₂.mpr ⟨z, ⟨hz.1.1.1, hz.1.2 n (Finset.mem_singleton_self _)⟩,
    hz.2 m (Finset.mem_singleton_self _)⟩)).elim

private theorem captures {u : Ultrafilter D} (h : ∀ C ∈ u, Rich δ s C)
    (hp : PointFinite s) (A : Set D) (ha : Captures s A .half) : A ∈ u := by
  by_contra hn
  have hc := (h _ (Ultrafilter.compl_mem_iff_notMem.mpr hn)).intersections hp
  exact ha (hc.subset fun n hh ↦
    (show (s n \ A).Finite from hh).subset fun _ he ↦ ⟨he.2, he.1⟩)

/-- Under 𝔥 = 𝔠 one ultrafilter permits infinite small subunions
for every short array, but blocks cofinite selection at rank ω · κ. -/
theorem middle_bound (δ : Scale) (h : distributivityNumber = 𝔠) :
    ∃ u : Ultrafilter D, Bound u ∧
      (∀ t : ℕ → Set D, Short δ t → ∃ J : Set ℕ, J.Infinite ∧ portion t J ∉ u) ∧
      ∃ s : ℕ → Set D, Ranked (ω * δ.bound) s ∧ (∀ n, (s n).Infinite) ∧
        (∀ n, s n ⊆ ⋃ i ∈ Iic n, row i) ∧ ∀ A, Captures s A .half → A ∈ u := by
  obtain ⟨s, hs, hp, hi, hr⟩ := rich_ranked δ
  obtain ⟨u, hu, ht⟩ := rich_ultrafilter s h hs
  have hc := captures hu hp.compactIncidence.pointFinite
  refine ⟨u, ⟨?_, ?_⟩, ht, s, hp, hi, hr, hc⟩
  · intro n hn
    exact hu _ hn (n + 1) ⟨1, δ.one_lt⟩ (.done fun z hz ↦ (Nat.not_succ_le_self n
      (hz.2.trans_eq (show z.1 = n from hz.1))).elim)
  intro A ha
  refine hc A (infinite_univ.mono fun n _ ↦ ?_)
  refine ((finite_Iic n).biUnion fun i _ ↦ ha i).subset ?_
  intro z hz
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hr n hz.1)
  exact mem_iUnion₂.mpr ⟨i, hi, hzi, hz.2⟩

/-- Realize a first failure at ω · κ with cofinite selection at
every point on all arrays of lower rank. -/
theorem realize_scale (h : pseudoIntersectionNumber = 𝔠) (δ : Scale) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧
      (∀ x : X, HalfFor x (Short δ)) ∧ ∃ x : X, ¬ HalfFor x (Ranked (ω * δ.bound)) := by
  have hh : distributivityNumber = 𝔠 := le_antisymm
    (distributivityNumber_le_splittingNumber.trans splittingNumber_le_continuum)
    (h.ge.trans (pseudoIntersectionNumber_le_towerNumber.trans towerNumber_le_distributivityNumber))
  obtain ⟨u, hu, ht, s, hs, hi, hc, hd⟩ := middle_bound δ hh
  have he (t : ℕ → Set D) (h : Pairwise (Disjoint on t)) : Short δ t :=
    short_of_omega δ (ranked_omega_iff.mpr ⟨fun _ ↦ 1,
      rowBound_of_disjoint (fun _ ↦ Nat.one_pos) h⟩)
  obtain ⟨m, hm, hp⟩ := realize h hu (Short δ) he ht
  exact ⟨PowerMatrices.Point m, inferInstance, witness hu hm, hp,
    (0, 0), obstruction hu hm hs hi hc hd⟩

/-- Even simultaneous cofinite selection under all row bounds does
not give cofinite selection on compact incidences. -/
theorem middle_separation (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Witness X ∧
      (∀ (x : X) (g : ℕ → ℕ), HalfFor x (RowBound g)) ∧
      ∃ x : X, ¬ HalfFor x CompactIncidence := by
  let δ : Scale := ⟨ω, le_rfl, Ordinal.omega0_lt_omega_one, Ordinal.isPrincipal_add_omega0⟩
  obtain ⟨X, t, hw, hp, x, hn⟩ := realize_scale h δ
  refine ⟨X, t, hw, fun y g ↦ (hp y).mono ?_, x,
    fun he ↦ hn (he.mono fun _ hr ↦ hr.compactIncidence)⟩
  exact fun _ hg ↦ short_of_omega δ (ranked_omega_iff.mpr ⟨g, hg⟩)

end TopologyByExample.Alpha.Overlap
