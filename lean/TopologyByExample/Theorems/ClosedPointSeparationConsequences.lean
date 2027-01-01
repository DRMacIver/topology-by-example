/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointTests
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
import all TopologyByExample.Theorems.NetworkMultiplicity
import all TopologyByExample.Theorems.CurveTestsPoints
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Closed point separation and connectedness

Small classes suffice for the separation property in pseudonormal spaces.
In the presence of compact point closures, common specialisations give
compactness and the fibres of the map to closed points give a closed partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Any finite family of open sets covering a point closure already covers
the whole space if any two point closures meet. -/
theorem CompactPointClosures.compact_of_ultraconnected [UltraconnectedSpace X]
    (hc : CompactPointClosures X) : CompactSpace X := by
  rcases isEmpty_or_nonempty X with h | hn
  · infer_instance
  obtain ⟨x⟩ := hn
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_⟩
  obtain ⟨s, hs⟩ := (hc x).elim_finite_subcover U ho ((subset_univ _).trans hcov)
  refine ⟨s, fun y _ ↦ ?_⟩
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hs hzx)
  exact mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr hzy).mem_open (ho i) hz⟩

namespace CountableClosedPointSeparation

/-- The part of an indistinguishability class outside a dispersion set has
at most one member. -/
theorem of_dispersion [PseudonormalSpace X] [HasCountableDispersionSet X] :
    CountableClosedPointSeparation X :=
  of_pseudonormal NetworkMultiplicity.dispersion

/-- In the absence of convergent injections every class is finite. -/
theorem of_noSequence [PseudonormalSpace X] (hn : ¬ HasNontrivialConvergentSequence X) :
    CountableClosedPointSeparation X :=
  of_pseudonormal (NetworkMultiplicity.sequence hn)

/-- The whole class of a point lies in any of its countable neighbourhoods. -/
theorem of_locallyCountable [PseudonormalSpace X] [LocallyCountableSpace X] :
    CountableClosedPointSeparation X := by
  apply of_pseudonormal
  intro x
  obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
  exact hc.mono fun y hy ↦ mem_of_mem_nhds ((show Inseparable y x from hy).specializes hu)

/-- Every indistinguishability class lies in the compact saturation of one point. -/
theorem of_small_compacts [PseudonormalSpace X] (h : CompactSetsCountable X) :
    CountableClosedPointSeparation X := by
  apply of_pseudonormal
  intro x
  exact (h _ (isCompact_saturation_singleton x)).mono fun y hy ↦ mem_saturation_iff.mpr
    ⟨x, rfl, (show Inseparable y x from hy).specializes.mem_closure⟩

/-- A discrete subspace meets each indistinguishability class at most once. -/
theorem of_sigmaDiscrete [PseudonormalSpace X] [SigmaDiscreteSpace X] :
    CountableClosedPointSeparation X := by
  apply of_pseudonormal
  intro x
  obtain ⟨D, hd, hdis⟩ := SigmaDiscreteSpace.out (X := X)
  let F := {y : X | Inseparable y x}
  have small (n : ℕ) : (F ∩ D n).Subsingleton := by
    rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hdis n) b hb'
    have hab : Inseparable a b := (show Inseparable a x from ha).trans
      (show Inseparable b x from hb).symm
    exact he.subset ⟨hab.specializes.mem_open hu (he.symm.subset (mem_singleton b)).1, ha'⟩
  have eq : (⋃ n, F ∩ D n) = F := by rw [← inter_iUnion, hd, inter_univ]
  change F.Countable
  rw [← eq]
  exact countable_iUnion fun n ↦ (small n).countable

/-- In a hyperconnected space every pair belongs to the closure of the diagonal. -/
theorem ultra_of_hyper [PreirreducibleSpace X] (h : CountableClosedPointSeparation X)
    (hc : CompactPointClosures X) : UltraconnectedSpace X := by
  refine ⟨fun x y ↦ h.diagonal hc (mem_closure_iff.mpr ?_)⟩
  intro W hw hxy
  obtain ⟨A, B, ha, hb, hx, hy, hsub⟩ := isOpen_prod_iff.mp hw x y hxy
  obtain ⟨z, hza, hzb⟩ := nonempty_preirreducible_inter ha hb ⟨x, hx⟩ ⟨y, hy⟩
  exact ⟨(z, z), hsub ⟨hza, hzb⟩, rfl⟩

/-- In a σ-connected space, a closed partition is trivial if every part
lies in a countable open set. -/
private theorem same_of_small_parts {Y : Type*} [hs : RadialMore.SigmaConnected X]
    (r : X → Y) (hcl : ∀ a, IsClosed {z | r z = r a})
    (ho : ∀ a, ∃ U : Set X, IsOpen U ∧ U.Countable ∧ ∀ z, r z = r a → z ∈ U)
    (x y : X) : r x = r y := by
  classical
  choose U hopen hcount hall using ho
  let A : ℕ → Set X := Nat.rec (U x ∪ U y) fun _ s ↦ ⋃ z ∈ s, U z
  let S := ⋃ n, A n
  have hS : S.Countable := by
    apply countable_iUnion
    intro n
    induction n with
    | zero => exact (hcount x).union (hcount y)
    | succ n ih => exact ih.biUnion fun z _ ↦ hcount z
  have hsO : IsOpen S := by
    apply isOpen_iUnion
    rintro (_ | n)
    · exact (hopen x).union (hopen y)
    exact isOpen_biUnion fun z _ ↦ hopen z
  have sat {a z : X} (ha : a ∈ S) (he : r z = r a) : z ∈ S := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨a, hn, hall a z he⟩⟩
  obtain ⟨i, hi⟩ := countable_iff_exists_injOn.mp (hS.image r)
  let f := fun z ↦ if z ∈ S then i (r z) + 1 else 0
  have hf (n : ℕ) : IsClosed {z | f z = n} := by
    cases n with
    | zero =>
      convert hsO.isClosed_compl using 1
      ext z
      by_cases hz : z ∈ S <;> simp [f, hz]
    | succ n =>
      by_cases h : ∃ a ∈ S, i (r a) = n
      · obtain ⟨a, ha, rfl⟩ := h
        convert hcl a using 1
        ext z
        by_cases hz : z ∈ S
        · simp only [mem_ofPred_eq, f, hz, ↓reduceIte, Nat.add_right_cancel_iff]
          exact ⟨hi (mem_image_of_mem r hz) (mem_image_of_mem r ha), congrArg i⟩
        simp [f, hz, show r z ≠ r a from fun e ↦ hz (sat ha e)]
      convert (isClosed_empty : IsClosed (∅ : Set X)) using 1
      ext z
      by_cases hz : z ∈ S
      · simp [f, hz, show i (r z) ≠ n from fun e ↦ h ⟨z, hz, e⟩]
      simp [f, hz]
  have hx : x ∈ S := mem_iUnion.mpr ⟨0, Or.inl (hall x x rfl)⟩
  have hy : y ∈ S := mem_iUnion.mpr ⟨0, Or.inr (hall y y rfl)⟩
  apply hi (mem_image_of_mem r hx) (mem_image_of_mem r hy)
  simpa only [f, hx, hy, ↓reduceIte, Nat.add_right_cancel_iff] using hs.out f hf x y

open KolmogorovQuotient in
/-- The closed specialisation fibres lie in countable open neighbourhoods
of their representatives, so σ-connectedness puts all points in one fibre. -/
theorem ultra_of_sigma_local [LocallyCountableSpace X] [RadialMore.SigmaConnected X]
    (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X) :
    UltraconnectedSpace X := by
  choose r hr hr' using fun x : X ↦ (CompactPointClosures.quotient_iff.mpr hc).points (mk x)
  have spec (x : X) : x ⤳ mkSection (r x) :=
    (mk_eq_mk.mp (mk_mkSection (mk x)).symm).specializes.trans
      ((hr' x).map continuous_mkSection)
  have closed (a : X) : IsClosed {z | r z = r a} := by
    refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
    obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := CurveTests.Separates.pair h (hr x) (hr a) hx
    refine ⟨mk ⁻¹' U, fun z hz he ↦ disjoint_left.mp hd (show mk z ∈ U from hz)
      ((hr' z).mem_open hv ?_), hu.preimage continuous_mk, (hr' x).mem_open hu (ha rfl)⟩
    rw [show r z = r a from he]
    exact hb rfl
  have small (a : X) : ∃ U : Set X, IsOpen U ∧ U.Countable ∧ ∀ z, r z = r a → z ∈ U := by
    obtain ⟨V, hv, hv'⟩ := LocallyCountableSpace.out (mkSection (r a))
    exact ⟨interior V, isOpen_interior, hv'.mono interior_subset, fun z he ↦
      (spec z).mem_open isOpen_interior (by rw [he]; exact mem_interior_iff_mem_nhds.mpr hv)⟩
  refine ⟨fun x y ↦ ⟨mkSection (r x), (spec x).mem_closure, ?_⟩⟩
  rw [same_of_small_parts r closed small x y]
  exact (spec y).mem_closure

/-- In particular, a countable σ-connected space has only one closed class
if it is nonempty. -/
theorem ultra_of_sigma [Countable X] [RadialMore.SigmaConnected X]
    (h : CountableClosedPointSeparation X) (hc : CompactPointClosures X) :
    UltraconnectedSpace X := by
  have : LocallyCountableSpace X := LocallyCountableSpace.of_countable
  exact h.ultra_of_sigma_local hc

end CountableClosedPointSeparation

end TopologyByExample
