/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Coherent
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.UnitInterval

/-!
# Compact families on the unit interval

The countable compact sets, the nowhere dense compact sets and all compact sets each
generate the usual topology on the interval. Admissible Cantor injections and nonconstant
paths distinguish these three families up to probe-preserving isomorphism. Every compactology
on the interval with the subspace topologies exhibits one of these three patterns.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology Filter unitInterval

namespace TopologyByExample.CondensedTopology.Interval

/-- A compactology on the fixed Hausdorff interval, with each stage given its subspace topology. -/
structure Compactology where
  /-- The family of admissible compact subsets. -/
  stages : Set (Set I)
  /-- All stages are compact. -/
  compact : ∀ ⦃s⦄, s ∈ stages → IsCompact s
  /-- Every point lies in an admissible singleton. -/
  singleton : ∀ x, {x} ∈ stages
  /-- Stages are closed under binary unions. -/
  union : ∀ ⦃s t⦄, s ∈ stages → t ∈ stages → s ∪ t ∈ stages
  /-- A compact subset of an admissible stage is admissible. -/
  subset : ∀ ⦃s t⦄, s ∈ stages → t ⊆ s → IsCompact t → t ∈ stages

namespace Compactology

variable (F : Compactology)

/-- The empty set and all finite unions of stages are stages. -/
theorem biUnion_mem {ι : Type*} {s : Finset ι} {A : ι → Set I}
    (h : ∀ i ∈ s, A i ∈ F.stages) : (⋃ i ∈ s, A i) ∈ F.stages := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty]
    exact F.subset (F.singleton 0) (empty_subset _) isCompact_empty
  | insert i s hi ih =>
    simp only [Finset.mem_insert, forall_eq_or_imp] at h
    rw [Finset.set_biUnion_insert]
    exact F.union h.1 (ih h.2)

/-- Smaller stages have exactly the subspace topology induced from larger stages. -/
theorem isClosedEmbedding_inclusion {s t : Set I} (hs : s ∈ F.stages) (hst : s ⊆ t) :
    IsClosedEmbedding (inclusion hst) :=
  .inclusion hst ((F.compact hs).isClosed.preimage continuous_subtypeVal)

/-- A probe is admissible if its image lies in a single stage. -/
def Admissible {K : Type*} [TopologicalSpace K] (f : K → I) : Prop :=
  Continuous f ∧ ∃ s ∈ F.stages, range f ⊆ s

/-- The image of an admissible compact probe is itself a stage. -/
theorem admissible_iff {K : Type*} [TopologicalSpace K] [CompactSpace K] {f : K → I} :
    F.Admissible f ↔ Continuous f ∧ range f ∈ F.stages := by
  constructor
  · rintro ⟨hf, s, hs, hsub⟩
    exact ⟨hf, F.subset hs hsub (isCompact_range hf)⟩
  · rintro ⟨hf, hs⟩
    exact ⟨hf, _, hs, Subset.rfl⟩

/-- If the stage inclusions generate the topology, so do the admissible compact
Hausdorff probes. -/
theorem isOpen_iff_of_isCoherentWith (hF : IsCoherentWith F.stages) (U : Set I) :
    IsOpen U ↔ ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
      (f : K → I), F.Admissible f → IsOpen (f ⁻¹' U) := by
  refine ⟨fun hU _ _ _ _ _ hf ↦ hU.preimage hf.1, fun h ↦ hF.isOpen_iff.mpr fun s hs ↦ ?_⟩
  let : CompactSpace s := isCompact_iff_compactSpace.mp (F.compact hs)
  exact h s Subtype.val ⟨continuous_subtypeVal, s, hs, by rw [Subtype.range_val]⟩

/-- The family admits a continuous injection from Cantor space. -/
def HasCantor : Prop :=
  ∃ f : (ℕ → Bool) → I, F.Admissible f ∧ Injective f

/-- The family admits a nonconstant path. -/
def HasPath : Prop :=
  ∃ f : I → I, F.Admissible f ∧ (range f).Nontrivial

/-- An equivalence of points transporting admissible compact Hausdorff probes both ways. -/
structure Iso (G : Compactology) where
  /-- The underlying bijection. -/
  toEquiv : I ≃ I
  /-- Transport probes forward. -/
  map : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → I}, F.Admissible f → G.Admissible (toEquiv ∘ f)
  /-- Transport probes backward. -/
  inv : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → I}, G.Admissible f → F.Admissible (toEquiv.symm ∘ f)

namespace Iso

variable {F G : Compactology} (e : F.Iso G)

/-- Invert a probe-preserving equivalence. -/
def symm : G.Iso F := ⟨e.toEquiv.symm, e.inv, e.map⟩

/-- When the stages generate the given topology, the equivalence is a homeomorphism. -/
def homeomorph (hF : IsCoherentWith F.stages) (hG : IsCoherentWith G.stages) : I ≃ₜ I where
  toEquiv := e.toEquiv
  continuous_toFun := continuous_def.mpr fun _ hU ↦
    (F.isOpen_iff_of_isCoherentWith hF _).mpr fun _ _ _ _ _ hf ↦
      hU.preimage (e.map hf).1
  continuous_invFun := continuous_def.mpr fun _ hU ↦
    (G.isOpen_iff_of_isCoherentWith hG _).mpr fun _ _ _ _ _ hf ↦
      hU.preimage (e.inv hf).1

include e

/-- An admissible Cantor injection survives every isomorphism. -/
theorem hasCantor_iff : F.HasCantor ↔ G.HasCantor := by
  constructor
  · rintro ⟨f, hf, hi⟩
    exact ⟨_, e.map hf, e.toEquiv.injective.comp hi⟩
  · rintro ⟨f, hf, hi⟩
    exact ⟨_, e.inv hf, e.toEquiv.symm.injective.comp hi⟩

private theorem map_hasPath (h : F.HasPath) : G.HasPath := by
  obtain ⟨f, hf, _, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hxy⟩ := h
  exact ⟨_, e.map hf, _, ⟨x, rfl⟩, _, ⟨y, rfl⟩, e.toEquiv.injective.ne hxy⟩

/-- An admissible nonconstant path survives every isomorphism. -/
theorem hasPath_iff : F.HasPath ↔ G.HasPath :=
  ⟨e.map_hasPath, e.symm.map_hasPath⟩

end Iso

end Compactology

/-- The ordinary middle-thirds embedding of Cantor space into the interval. -/
def cantor : (ℕ → Bool) → I :=
  inclusion cantorSet_subset_unitInterval ∘ cantorSetHomeomorphNatToBool.symm

/-- The ternary parametrization is a topological embedding. -/
theorem isEmbedding_cantor : IsEmbedding cantor :=
  (IsEmbedding.inclusion cantorSet_subset_unitInterval).comp
    cantorSetHomeomorphNatToBool.symm.isEmbedding

private theorem uncountable_range {f : (ℕ → Bool) → I} (hi : Injective f) :
    ¬(range f).Countable := by
  intro h
  have : Countable (ℕ → Bool) := countable_univ_iff.mp
    (countable_of_injective_of_countable_image hi.injOn (by rwa [image_univ]))
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨x, hx⟩ := exists_fixed_point_of_surjective f hf Bool.not
  cases x <;> contradiction

/-- Every nondegenerate subinterval contains a copy of Cantor space. -/
theorem cantor_injection_into_Icc {a b : I} (hab : a < b) :
    ∃ f : (ℕ → Bool) → I, Continuous f ∧ Injective f ∧ range f ⊆ Icc a b := by
  have hmono : StrictMono (Icc.convexComb a b) := by
    intro x y hxy
    change (a : ℝ) < b at hab
    change (x : ℝ) < y at hxy
    rw [← Subtype.coe_lt_coe, Icc.coe_convexComb, Icc.coe_convexComb]
    linarith only [mul_pos (sub_pos.mpr hab) (sub_pos.mpr hxy)]
  refine ⟨Icc.convexComb a b ∘ cantor,
    (Icc.continuous_convexComb a b).comp isEmbedding_cantor.continuous,
    hmono.injective.comp isEmbedding_cantor.injective, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact ⟨Icc.le_convexComb hab.le _, Icc.convexComb_le hab.le _⟩

private theorem exists_Icc_of_interior_nonempty {s : Set I} (h : (interior s).Nonempty) :
    ∃ a b, a < b ∧ Icc a b ⊆ s := by
  obtain ⟨x, y, hxy, hsub⟩ := isOpen_interior.exists_Ioo_subset h
  obtain ⟨a, hxa, hay⟩ := exists_between hxy
  obtain ⟨b, hab, hby⟩ := exists_between hay
  exact ⟨a, b, hab, fun _ hz ↦ interior_subset (hsub ⟨hxa.trans_le hz.1, hz.2.trans_lt hby⟩)⟩

/-- Every countable compact subset of the interval is nowhere dense. -/
theorem isNowhereDense_of_countable {s : Set I} (hs : IsCompact s) (hc : s.Countable) :
    IsNowhereDense s := by
  rw [IsNowhereDense, hs.isClosed.closure_eq]
  by_contra h
  obtain ⟨a, b, hab, hsub⟩ := exists_Icc_of_interior_nonempty (ne_empty_iff_nonempty.mp h)
  obtain ⟨f, -, hi, hf⟩ := cantor_injection_into_Icc hab
  exact uncountable_range hi (hc.mono (hf.trans hsub))

/-- Cantor space embeds with nowhere dense image, since no nondegenerate interval
is totally disconnected. -/
theorem isNowhereDense_range_cantor : IsNowhereDense (range cantor) := by
  rw [IsNowhereDense, (isCompact_range isEmbedding_cantor.continuous).isClosed.closure_eq]
  by_contra h
  obtain ⟨a, b, hab, hsub⟩ := exists_Icc_of_interior_nonempty (ne_empty_iff_nonempty.mp h)
  have hd := isEmbedding_cantor.isTotallyDisconnected_range.mpr inferInstance
  exact hab.ne (hd _ hsub isPreconnected_Icc (left_mem_Icc.mpr hab.le)
    (right_mem_Icc.mpr hab.le))

/-- The countable compact subsets of the interval. -/
def countableCompacts : Compactology where
  stages := {s | IsCompact s ∧ s.Countable}
  compact _ hs := hs.1
  singleton x := ⟨isCompact_singleton, countable_singleton x⟩
  union _ _ hs ht := ⟨hs.1.union ht.1, hs.2.union ht.2⟩
  subset _ _ hs hts ht := ⟨ht, hs.2.mono hts⟩

/-- The nowhere dense compact subsets of the interval. -/
def nowhereDenseCompacts : Compactology where
  stages := {s | IsCompact s ∧ IsNowhereDense s}
  compact _ hs := hs.1
  singleton x := ⟨isCompact_singleton,
    isNowhereDense_of_countable isCompact_singleton (countable_singleton x)⟩
  union _ _ hs ht := ⟨hs.1.union ht.1, hs.2.union ht.2⟩
  subset _ _ hs hts ht := ⟨ht, hs.2.mono hts⟩

/-- All compact subsets of the interval. -/
def allCompacts : Compactology where
  stages := {s | IsCompact s}
  compact _ hs := hs
  singleton _ := isCompact_singleton
  union _ _ hs ht := IsCompact.union hs ht
  subset _ _ _ _ ht := ht

/-- Countable compacta are also stages of the nowhere dense family. -/
theorem countableCompacts_subset_nowhereDenseCompacts :
    countableCompacts.stages ⊆ nowhereDenseCompacts.stages :=
  fun _ hs ↦ ⟨hs.1, isNowhereDense_of_countable hs.1 hs.2⟩

/-- The range of a convergent sequence, including the limit, is a countable compactum. -/
theorem insert_range_mem_countableCompacts {u : ℕ → I} {x : I} (h : Tendsto u atTop (𝓝 x)) :
    insert x (range u) ∈ countableCompacts.stages :=
  ⟨h.isCompact_insert_range, (countable_range u).insert x⟩

/-- The countable compacta generate the usual topology by sequentiality. -/
theorem isCoherentWith_countableCompacts : IsCoherentWith countableCompacts.stages :=
  IsCoherentWith.of_seq fun _ _ h ↦ insert_range_mem_countableCompacts h

/-- The nowhere dense compacta generate the usual topology. -/
theorem isCoherentWith_nowhereDenseCompacts : IsCoherentWith nowhereDenseCompacts.stages :=
  isCoherentWith_countableCompacts.mono countableCompacts_subset_nowhereDenseCompacts

/-- All compacta generate the usual topology. -/
theorem isCoherentWith_allCompacts : IsCoherentWith allCompacts.stages :=
  isCoherentWith_countableCompacts.mono fun _ hs ↦ hs.1

/-- There is a nonconstant admissible path precisely when some stage contains a nondegenerate
interval. The forward direction uses the intermediate value property. -/
theorem Compactology.hasPath_iff (F : Compactology) :
    F.HasPath ↔ ∃ a b : I, a < b ∧ Icc a b ∈ F.stages := by
  constructor
  · rintro ⟨f, hf, hn⟩
    obtain ⟨a, ha, b, hb, hab⟩ := hn.exists_lt
    obtain ⟨hc, hs⟩ := F.admissible_iff.mp hf
    exact ⟨a, b, hab, F.subset hs ((isPreconnected_range hc).Icc_subset ha hb) isCompact_Icc⟩
  · rintro ⟨a, b, hab, hs⟩
    refine ⟨Icc.convexComb a b, ⟨Icc.continuous_convexComb a b, _, hs, ?_⟩, ?_⟩
    · rintro _ ⟨x, rfl⟩
      exact ⟨Icc.le_convexComb hab.le x, Icc.convexComb_le hab.le x⟩
    · exact ⟨a, ⟨0, Icc.convexComb_zero a b⟩, b, ⟨1, Icc.convexComb_one a b⟩, hab.ne⟩

/-- The fourth pattern is impossible. A nonconstant admissible path forces
an admissible Cantor injection. -/
theorem Compactology.hasCantor_of_hasPath {F : Compactology} (h : F.HasPath) : F.HasCantor := by
  obtain ⟨a, b, hab, hs⟩ := F.hasPath_iff.mp h
  obtain ⟨f, hc, hi, hf⟩ := cantor_injection_into_Icc hab
  exact ⟨f, ⟨hc, _, hs, hf⟩, hi⟩

/-- No countable stage can receive an injection from Cantor space. -/
theorem not_hasCantor_countableCompacts : ¬countableCompacts.HasCantor := by
  rintro ⟨f, hf, hi⟩
  exact uncountable_range hi (countableCompacts.admissible_iff.mp hf).2.2

/-- A nonconstant path cannot be confined to a countable stage. -/
theorem not_hasPath_countableCompacts : ¬countableCompacts.HasPath :=
  fun h ↦ not_hasCantor_countableCompacts (Compactology.hasCantor_of_hasPath h)

/-- The middle-thirds injection is admissible for the nowhere dense family. -/
theorem hasCantor_nowhereDenseCompacts : nowhereDenseCompacts.HasCantor :=
  ⟨cantor, nowhereDenseCompacts.admissible_iff.mpr ⟨isEmbedding_cantor.continuous,
    isCompact_range isEmbedding_cantor.continuous, isNowhereDense_range_cantor⟩,
    isEmbedding_cantor.injective⟩

/-- A nowhere dense stage cannot contain a nondegenerate interval. -/
theorem not_hasPath_nowhereDenseCompacts : ¬nowhereDenseCompacts.HasPath := by
  intro h
  obtain ⟨a, b, hab, hs⟩ := nowhereDenseCompacts.hasPath_iff.mp h
  have he : interior (closure (Icc a b)) = ∅ := hs.2
  have hsub : Ioo a b ⊆ interior (closure (Icc a b)) :=
    interior_maximal (Ioo_subset_Icc_self.trans subset_closure) isOpen_Ioo
  exact ((nonempty_Ioo.mpr hab).mono hsub).ne_empty he

/-- The full family admits the identity path. -/
theorem hasPath_allCompacts : allCompacts.HasPath := by
  refine ⟨id, allCompacts.admissible_iff.mpr ⟨continuous_id, isCompact_range continuous_id⟩, ?_⟩
  exact ⟨0, ⟨0, rfl⟩, 1, ⟨1, rfl⟩, zero_ne_one⟩

/-- The full family admits a Cantor injection. -/
theorem hasCantor_allCompacts : allCompacts.HasCantor :=
  Compactology.hasCantor_of_hasPath hasPath_allCompacts

/-- The countable and nowhere dense families are distinguished by Cantor injections. -/
theorem countable_not_iso_nowhereDense :
    ¬Nonempty (countableCompacts.Iso nowhereDenseCompacts) :=
  fun ⟨e⟩ ↦ not_hasCantor_countableCompacts (e.hasCantor_iff.mpr hasCantor_nowhereDenseCompacts)

/-- The countable and full families are distinguished by Cantor injections. -/
theorem countable_not_iso_all : ¬Nonempty (countableCompacts.Iso allCompacts) :=
  fun ⟨e⟩ ↦ not_hasCantor_countableCompacts (e.hasCantor_iff.mpr hasCantor_allCompacts)

/-- The nowhere dense and full families are distinguished by nonconstant paths. -/
theorem nowhereDense_not_iso_all : ¬Nonempty (nowhereDenseCompacts.Iso allCompacts) :=
  fun ⟨e⟩ ↦ not_hasPath_nowhereDenseCompacts (e.hasPath_iff.mpr hasPath_allCompacts)

/-- Exactly three patterns occur for a compactology generating the usual interval topology.
The only restriction is that admitting a nonconstant path implies admitting a Cantor injection. -/
theorem exists_compactology_iff (c p : Prop) :
    (∃ F : Compactology, IsCoherentWith F.stages ∧ (F.HasCantor ↔ c) ∧ (F.HasPath ↔ p)) ↔
      (p → c) := by
  constructor
  · rintro ⟨F, -, hc, hp⟩ h
    exact hc.mp (Compactology.hasCantor_of_hasPath (hp.mpr h))
  · intro h
    by_cases hp : p
    · exact ⟨allCompacts, isCoherentWith_allCompacts,
        iff_of_true hasCantor_allCompacts (h hp), iff_of_true hasPath_allCompacts hp⟩
    by_cases hc : c
    · exact ⟨nowhereDenseCompacts, isCoherentWith_nowhereDenseCompacts,
        iff_of_true hasCantor_nowhereDenseCompacts hc,
        iff_of_false not_hasPath_nowhereDenseCompacts hp⟩
    · exact ⟨countableCompacts, isCoherentWith_countableCompacts,
        iff_of_false not_hasCantor_countableCompacts hc,
        iff_of_false not_hasPath_countableCompacts hp⟩

end TopologyByExample.CondensedTopology.Interval
