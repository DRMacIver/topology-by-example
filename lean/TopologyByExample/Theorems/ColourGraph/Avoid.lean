/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Neighbourhoods
public import TopologyByExample.Theorems.ColourGraph.Fusion

/-!
# Avoiding the exceptional sets before reading the reserved bits

Assume all supported prescriptions on proper initial segments
have realizations. To handle an exceptional set at one stage,
extend the earlier part to miss that set, keeping later entries
unchanged. Countable fusion handles all stages of the prescription.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable [LinearOrder J]

namespace Plan

variable (D : Plan I J X)

variable {D} {L : Set J} {P : Pattern I J} [WellFoundedLT J]

/-- Extend a good prescription around a point inside a prescribed open set. -/
theorem Good.refine (hp : D.Good L P) (hL : IsLowerSet L)
    {U : Set X} (ho : IsOpen[D.topology L] U) {x : X} (hx : x ∈ U) (hP : x ∈ D.realize P) :
    ∃ Q : Pattern I J, D.Good L Q ∧ P ⊆ Q ∧ D.realize Q ⊆ U := by
  obtain ⟨R,hr,hl,hx',hs⟩ := exists_box ho hx
  have hu : Uses (P ∪ R) L := fun q h ↦ h.elim (hp.uses q) (hl q)
  have hy : x ∈ D.realize (P ∪ R) := fun q h ↦ h.elim (hP q) (hx' q)
  obtain ⟨Q,hq,ht,-⟩ := D.enlarge hL (hp.countable.union hr) hu hy
  exact ⟨Q,hq,subset_union_left.trans ht,(box_anti (subset_union_right.trans ht)).trans hs⟩

/-- A dense open requirement can be met provided the first
prescription has at least one realization. -/
theorem Good.meet (hp : D.Good L P) (hL : IsLowerSet L)
    (hne : (D.realize P).Nonempty) {U : Set X} (ho : IsOpen[D.topology L] U)
    (hd : @Dense X (D.topology L) U) :
    ∃ Q : Pattern I J, D.Good L Q ∧ P ⊆ Q ∧ D.realize Q ⊆ U := by
  let := D.topology L
  obtain ⟨x,hx,hp'⟩ := hd.exists_mem_open (box_open hp.countable hp.uses) hne
  exact hp.refine hL ho hx hp'

variable (D)

/-- The requirements preceding j ensure that the exceptional set is avoided. -/
def Avoids (j : J) (Q : Pattern I J) : Prop :=
  Disjoint (D.realize (restrictTo Q (Iio j))) (D.exceptional j)

omit [WellFoundedLT J] in
/-- Avoidance is preserved by extension. -/
theorem avoids_mono (j : J) (Q T : Pattern I J) (h : Q ⊆ T)
    (ha : D.Avoids j Q) : D.Avoids j T :=
  ha.mono_left (box_anti (show restrictTo Q (Iio j) ⊆ restrictTo T (Iio j) from
    fun _ hq ↦ ⟨h hq.1,hq.2⟩))

/-- Extend a prescription so its initial part forces avoidance
of the current exceptional set. -/
theorem avoid_one (hL : IsLowerSet L) (j : J) (hj : j ∈ L)
    (hne : ∀ P, D.Good (Iio j) P → (D.realize P).Nonempty)
    (P : Pattern I J) (hp : D.Good L P) :
    ∃ T, D.Good L T ∧ P ⊆ T ∧ D.Avoids j T := by
  let := D.topology (Iio j)
  have hd : Dense (closure (D.exceptional j))ᶜ :=
    (isClosed_isNowhereDense_iff_compl.mp ⟨isClosed_closure,(D.thin j).closure⟩).2
  have hs := hp.prefix j
  obtain ⟨Q,hq,hsub,hx⟩ := hs.meet (IsLowerSet.Iio j) (hne _ hs)
    isClosed_closure.isOpen_compl hd
  have hl : Iio j ⊆ L := fun _ hk ↦ hL (show _ < j from hk).le hj
  refine ⟨_,hp.combine hq hl hsub,subset_union_left,disjoint_left.mpr ?_⟩
  intro x ht he
  have hQ : Q ⊆ restrictTo (P ∪ Q) (Iio j) := fun q h ↦ ⟨Or.inr h,hq.uses q h⟩
  exact hx (box_anti hQ ht) (subset_closure he)

/-- Simultaneously arrange avoidance for each site of the enlarged
prescription, provided initial prescriptions have realizations. -/
theorem avoid_all (hL : IsLowerSet L)
    (hne : ∀ j ∈ L, ∀ P, D.Good (Iio j) P → (D.realize P).Nonempty)
    (hp : D.Good L P) :
    ∃ T, D.Good L T ∧ P ⊆ T ∧ ∀ j ∈ sites T, D.Avoids j T :=
  meet_sites hp D.Avoids D.avoids_mono fun j hj ↦ D.avoid_one hL j hj (hne j hj)

end Plan

end TopologyByExample.ColourGraph
