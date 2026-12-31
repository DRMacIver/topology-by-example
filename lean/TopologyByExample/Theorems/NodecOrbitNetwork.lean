/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A σ-locally finite network and the points missed by injective sequences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

namespace Network

variable {X : Type*}

/-- The membership tests at a point in an initial segment of the network. -/
def tests (B : ℕ → Set (Set X)) (n : ℕ) (x : X) : Set (Set X) :=
  {V | (∃ i ≤ n, V ∈ B i) ∧ x ∈ V}

/-- At this stage the tests at x admit only finitely many possibilities. -/
def layer (B : ℕ → Set (Set X)) (n : ℕ) : Set X :=
  {x | (⋂₀ tests B n x).Finite}

/-- Choose a different point at each step. -/
private theorem distinct (A : ℕ → Set X) (ha : ∀ n, (A n).Infinite) :
    ∃ f : ℕ → X, Injective f ∧ ∀ n, f n ∈ A n := by
  have pick (n : ℕ) (P : Iio n → X) : ∃ x ∈ A n, x ∉ range P := by
    by_contra! h
    exact ha n ((finite_range P).subset h)
  let f : ℕ → X := wellFounded_lt.fix fun n P ↦ (pick n fun i ↦ P i i.property).choose
  have good (n : ℕ) : f n ∈ A n ∧ f n ∉ range (fun i : Iio n ↦ f i) := by
    have he : f n = (pick n fun i ↦ f i).choose := WellFounded.fix_eq _ _ _
    rw [he]
    exact (pick n _).choose_spec
  refine ⟨f, fun m n he ↦ ?_, fun n ↦ (good n).1⟩
  rcases lt_trichotomy m n with h | h | h
  · exact ((good n).2 ⟨⟨m, h⟩, he⟩).elim
  · exact h
  exact ((good m).2 ⟨⟨n, h⟩, he.symm⟩).elim

variable [TopologicalSpace X] {B : ℕ → Set (Set X)}

/-- Outside the layers there is an injective sequence converging to x. -/
theorem sequence (hn : Cardinals.IsNetwork (⋃ n, B n))
    {x : X} (hx : x ∉ ⋃ n, layer B n) :
    ∃ f : ℕ → X, Injective f ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨f, hf, hi⟩ := distinct (fun n ↦ ⋂₀ tests B n x)
    (fun n h ↦ hx (mem_iUnion.mpr ⟨n, h⟩))
  refine ⟨f, hf, tendsto_nhds.mpr fun U ho hx ↦ ?_⟩
  obtain ⟨V, hv, hm, hs⟩ := hn x U ho hx
  obtain ⟨m, hV⟩ := mem_iUnion.mp hv
  exact (eventually_ge_atTop m).mono fun n h ↦ hs (mem_sInter.mp (hi n) V ⟨⟨m, h, hV⟩, hm⟩)

/-- Each neighbourhood meets only finitely many points in the layer
after a suitable shrinking. -/
theorem locally_finite (hl : ∀ i, LocallyFinite (fun b : B i ↦ b.val)) (n : ℕ) (x : X) :
    ∃ U ∈ 𝓝 x, (U ∩ layer B n).Finite := by
  choose U hu hf using fun i ↦ hl i x
  let T := ⋂ i ∈ Iic n, U i
  let D := ⋃ i ∈ Iic n, Subtype.val '' {b : B i | (b.val ∩ U i).Nonempty}
  have hd : D.Finite := (finite_Iic n).biUnion fun i _ ↦ (hf i).image _
  let P := {C ∈ 𝒫 D | (⋂₀ C).Finite}
  have hp : P.Finite := hd.powerset.subset fun _ h ↦ h.1
  have he : (⋃ C ∈ P, ⋂₀ C).Finite := hp.biUnion fun _ h ↦ h.2
  refine ⟨T, (biInter_mem (finite_Iic n)).mpr fun i _ ↦ hu i, he.subset ?_⟩
  rintro y ⟨hy, hc⟩
  refine mem_iUnion₂.mpr ⟨tests B n y, ⟨?_, hc⟩, mem_sInter.mpr fun _ h ↦ h.2⟩
  rintro V ⟨⟨i, hi, hv⟩, hm⟩
  exact mem_iUnion₂.mpr ⟨i, hi, ⟨V, hv⟩, ⟨y, hm, mem_iInter₂.mp hy i hi⟩, rfl⟩

/-- Every point outside a countable union of locally finite sets
is the limit of an injective sequence. -/
theorem most [SigmaLocallyFiniteNetwork X] :
    ∃ D : ℕ → Set X, (∀ n x, ∃ U ∈ 𝓝 x, (U ∩ D n).Finite) ∧
      ∀ x ∉ ⋃ n, D n, ∃ f : ℕ → X, Injective f ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  exact ⟨layer B, locally_finite hl, fun _ ↦ sequence hn⟩

theorem cover [SigmaLocallyFiniteNetwork X] (hs : ¬ HasNontrivialConvergentSequence X) :
    ∃ D : ℕ → Set X, (⋃ n, D n) = univ ∧ ∀ n x, ∃ U ∈ 𝓝 x, (U ∩ D n).Finite := by
  obtain ⟨D, hl, hn⟩ := most (X := X)
  refine ⟨D, eq_univ_of_forall fun x ↦ by_contra fun he ↦ ?_, hl⟩
  obtain ⟨f, hf, ht⟩ := hn x he
  exact hs ⟨f, x, hf, ht⟩

/-- No separation axiom is needed for the countability conclusion. -/
theorem countable [SigmaLocallyFiniteNetwork X] [LindelofSpace X]
    (hs : ¬ HasNontrivialConvergentSequence X) : Countable X := by
  obtain ⟨D, hd, hl⟩ := cover hs
  apply countable_univ_iff.mp
  rw [← hd]
  refine countable_iUnion fun n ↦ ?_
  choose U hu hf using hl n
  obtain ⟨A, ha, hc⟩ := countable_cover_nhds hu
  refine (ha.biUnion fun x _ ↦ (hf x).countable).mono fun y hy ↦ ?_
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (hc.symm ▸ mem_univ y : y ∈ ⋃ x ∈ A, U x)
  exact mem_iUnion₂.mpr ⟨x, hx, hm, hy⟩

/-- In T₁ spaces the exceptional layers are closed discrete. -/
theorem closed_discrete [T1Space X] [SigmaLocallyFiniteNetwork X]
    (hs : ¬ HasNontrivialConvergentSequence X) : SigmaClosedDiscreteSpace X := by
  obtain ⟨D, hd, hl⟩ := cover hs
  refine ⟨D, hd, fun n ↦ ?_⟩
  have closed (A : Set X) (ha : A ⊆ D n) : IsClosed A := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨U, hu, hf⟩ := hl n x
    have h : IsClosed (U ∩ A) := (hf.subset (inter_subset_inter_right U ha)).isClosed
    exact (h.closure_subset (closure_mono (inter_subset_inter_left _ interior_subset)
      (isOpen_interior.inter_closure ⟨mem_interior_iff_mem_nhds.mpr hu, hx⟩))).2
  exact ⟨closed _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr fun A ha ↦
    ⟨A, closed A ha, inter_eq_left.mpr ha⟩⟩

end Network

end TopologyByExample.NodecOrbit
