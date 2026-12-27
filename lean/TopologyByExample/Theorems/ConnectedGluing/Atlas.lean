/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Seed

/-!
# Gluing spaces over a discrete core

Each sheet is a closed copy of a fixed seed, with its ports attached to
the core. Neighbourhoods of a core point can be chosen to meet only the
sheets incident to that point. These properties control the continuity
of the branch retractions used for light maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedGluing

/-- A countable gluing of copies of a seed, with the prescribed attachments. -/
structure Atlas (s : Seed) {J K : Type} (u : J → s.D → K) where
  /-- The resulting space. -/
  X : Type
  /-- Its metric. -/
  [metric : MetricSpace X]
  /-- Metric completeness. -/
  [complete : CompleteSpace X]
  /-- A countable basis. -/
  [second : SecondCountableTopology X]
  /-- Inclusion of the core. -/
  core : K → X
  /-- The core has distinct points. -/
  injective : Injective core
  /-- The core is closed. -/
  closed : IsClosed (range core)
  /-- Inclusion of an unpadded copy of the seed. -/
  sheet : J → s.Z → X
  /-- Each sheet is closed and embedded. -/
  embedding : ∀ i, IsClosedEmbedding (sheet i)
  /-- Attachment of the ports. -/
  ports : ∀ i d, sheet i (s.port d) = core (u i d)
  /-- Only ports go to core points. -/
  only : ∀ i z, sheet i z ∈ range core → z ∈ range s.port
  /-- Every point outside the core lies on a sheet. -/
  cover : ∀ x, x ∉ range core → ∃ i z, sheet i z = x
  /-- Distinct sheets meet only on the core. -/
  separate : ∀ i j z w, sheet i z = sheet j w → z ∉ range s.port → i = j
  /-- The non-port part of each sheet is open. -/
  bulk : ∀ i, IsOpen (range (sheet i) \ range core)
  /-- A small neighbourhood of each core point meets no other core point and
  meets only sheets incident to that point. -/
  star : ∀ k, ∃ U : Set X, IsOpen U ∧ core k ∈ U ∧
    (∀ l, core l ∈ U → l = k) ∧ ∀ i z, sheet i z ∈ U → k ∈ range (u i)

attribute [instance] Atlas.metric Atlas.complete Atlas.second

namespace Atlas

variable {s : Seed} {J K : Type} {u : J → s.D → K} (a : Atlas s u)

/-- Discreteness of the core follows from the local star property. -/
theorem discrete : IsDiscrete (range a.core) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨k, rfl⟩
  obtain ⟨U, ho, hk, h, -⟩ := a.star k
  refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hk, mem_range_self _⟩)⟩
  rintro _ ⟨hl, l, rfl⟩
  exact congrArg a.core (h l hl)

lemma mem_core_iff (i : J) (z : s.Z) : a.sheet i z ∈ range a.core ↔ z ∈ range s.port := by
  refine ⟨a.only i z, ?_⟩
  rintro ⟨d, rfl⟩
  exact ⟨_, (a.ports i d).symm⟩

/-- Case split into a core point or an unmarked point of some sheet. -/
lemma cases (x : a.X) :
    (∃ k, a.core k = x) ∨ ∃ i z, z ∉ range s.port ∧ a.sheet i z = x := by
  by_cases h : x ∈ range a.core
  · exact .inl h
  obtain ⟨i, z, rfl⟩ := a.cover x h
  exact .inr ⟨i, z, mt (a.mem_core_iff i z).mpr h, rfl⟩

lemma sheet_mem_nhds (i : J) {z : s.Z} (hz : z ∉ range s.port) :
    range (a.sheet i) ∈ 𝓝 (a.sheet i z) :=
  mem_of_superset ((a.bulk i).mem_nhds
    ⟨mem_range_self z, mt (a.mem_core_iff i z).mp hz⟩) sdiff_subset

/-- An arbitrary assignment of values to core points and to all unmarked points. -/
def fill {M : Type*} (c : K → M) (g : J → s.Z → M) (x : a.X) : M :=
  open Classical in
  if h : x ∈ range a.core then c h.choose
  else g (a.cover x h).choose (a.cover x h).choose_spec.choose

lemma fill_core {M : Type*} (c : K → M) (g : J → s.Z → M) (k : K) :
    a.fill c g (a.core k) = c k := by
  rw [fill, dite_eq_left (mem_range_self k)]
  exact congrArg c (a.injective (mem_range_self (f := a.core) k).choose_spec)

lemma fill_off {M : Type*} (c : K → M) (g : J → s.Z → M)
    (i : J) (z : s.Z) (hz : z ∉ range s.port) :
    a.fill c g (a.sheet i z) = g i z := by
  have h := mt (a.mem_core_iff i z).mp hz
  rw [fill, dite_eq_right h]
  have he := (a.cover (a.sheet i z) h).choose_spec.choose_spec
  exact (show ∀ j w, a.sheet j w = a.sheet i z → g j w = g i z from by
    intro j w he
    obtain rfl := a.separate i j z w he.symm hz
    exact congrArg (g i) ((a.embedding i).injective he)) _ _ he

lemma fill_sheet {M : Type*} (c : K → M) (g : J → s.Z → M)
    (hc : ∀ i d, g i (s.port d) = c (u i d)) (i : J) (z : s.Z) :
    a.fill c g (a.sheet i z) = g i z := by
  by_cases hz : z ∈ range s.port
  · obtain ⟨d, rfl⟩ := hz
    rw [ports, fill_core, hc]
  exact a.fill_off c g i z hz

lemma continuousAt_off {M : Type*} [TopologicalSpace M] {f : a.X → M}
    (i : J) {z : s.Z} (hz : z ∉ range s.port) (h : ContinuousAt (f ∘ a.sheet i) z) :
    ContinuousAt f (a.sheet i z) :=
  ((a.embedding i).isInducing.continuousAt_iff' (a.sheet_mem_nhds i hz)).mp h


/-- A map on a subspace that is continuous along one sheet and constant
along each of the other sheets is continuous. The constants may differ. -/
theorem continuous_branch {M : Type*} [TopologicalSpace M] {A : Set a.X} {f : a.X → M}
    (i : J) (ψ : s.Z → M) (hψ : Continuous ψ) (c : J → M)
    (hi : ∀ z, a.sheet i z ∈ A → f (a.sheet i z) = ψ z)
    (hj : ∀ j, j ≠ i → ∀ z, a.sheet j z ∈ A → f (a.sheet j z) = c j) :
    ContinuousOn f A := by
  intro x hx
  rw [ContinuousWithinAt, (nhds_basis_opens _).tendsto_right_iff]
  rintro V ⟨hxv, hv⟩
  obtain ⟨W, hw, hxw, hsub⟩ :
      ∃ W : Set a.X, IsOpen W ∧ x ∈ W ∧ ∀ z, a.sheet i z ∈ W → ψ z ∈ V := by
    by_cases h : x ∈ range (a.sheet i)
    · obtain ⟨z, rfl⟩ := h
      obtain ⟨W, hw, he⟩ := (a.embedding i).isInducing.isOpen_iff.mp (hv.preimage hψ)
      rw [hi z hx] at hxv
      refine ⟨W, hw, ?_, ?_⟩
      · exact show z ∈ a.sheet i ⁻¹' W from he.symm ▸
          (show z ∈ ψ ⁻¹' V from hxv)
      · intro u hu
        exact show u ∈ ψ ⁻¹' V from he ▸ (show u ∈ a.sheet i ⁻¹' W from hu)
    exact ⟨_, (a.embedding i).isClosed_range.isOpen_compl, h,
      fun z hz ↦ (hz (mem_range_self z)).elim⟩
  rcases a.cases x with ⟨k, rfl⟩ | ⟨j, z, hz, rfl⟩
  · obtain ⟨U, hu, hk, hone, hall⟩ := a.star k
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (hw.mem_nhds hxw),
      mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hk)] with b hb hbw hbu
    rcases a.cases b with ⟨l, rfl⟩ | ⟨j, z, -, rfl⟩
    · rw [hone l hbu]
      exact hxv
    by_cases h : j = i
    · subst j
      rw [hi z hb]
      exact hsub z hbw
    obtain ⟨d, hd⟩ := hall j z hbu
    have he : a.sheet j (s.port d) = a.core k := (a.ports j d).trans (congrArg a.core hd)
    rw [hj j h z hb, ← hj j h (s.port d) (by rwa [he]), he]
    exact hxv
  · filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (hw.mem_nhds hxw),
      mem_nhdsWithin_of_mem_nhds (a.sheet_mem_nhds j hz)] with b hb hbw hbr
    obtain ⟨v, rfl⟩ := hbr
    by_cases h : j = i
    · subst j
      rw [hi v hb]
      exact hsub v hbw
    rw [hj j h v hb, ← hj j h z hx]
    exact hxv

end Atlas

end TopologyByExample.ConnectedGluing
