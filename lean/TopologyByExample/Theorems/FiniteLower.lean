/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Sequences

/-!
# Lower Vietoris topology on nonempty finite subsets

The construction, continuity of union, and coherence argument are adapted from the
finite-subset construction in the Adaptive section of
`TopologyByExample.OpenProblems.Resolved.MultiCatLayer049`, consolidated by
Antigravity (Google's AI model). Union also joins any two limits of a filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Nonempty finite subsets with the lower Vietoris topology. -/
@[ext] structure FiniteLower (X : Type*) where
  /-- The underlying finite set. -/
  val : Finset X
  /-- Each member of the hyperspace contains at least one point. -/
  ne : val.Nonempty

namespace FiniteLower

variable {X : Type*}

instance [Countable X] : Countable (FiniteLower X) :=
  Function.Injective.countable (f := val) fun _ _ ↦ FiniteLower.ext

/-- The singleton map. -/
def one (x : X) : FiniteLower X := ⟨{x}, Finset.singleton_nonempty _⟩

theorem one_injective : Function.Injective (one : X → FiniteLower X) := by
  intro x y h
  simpa [one] using congrArg val h

instance [Nonempty X] : Nonempty (FiniteLower X) := Nonempty.map one ‹_›

instance [Nontrivial X] : Nontrivial (FiniteLower X) := one_injective.nontrivial

open scoped Classical in
/-- Binary union of finite sets. -/
noncomputable def join (p : FiniteLower X × FiniteLower X) : FiniteLower X :=
  ⟨p.1.val ∪ p.2.val, p.1.ne.mono Finset.subset_union_left⟩

/-- The family of finite sets meeting a given set. -/
def hit (U : Set X) : Set (FiniteLower X) := {A | ∃ x ∈ A.val, x ∈ U}

variable [TopologicalSpace X]

/-- The lower Vietoris subbasis. -/
def generators (X : Type*) [TopologicalSpace X] : Set (Set (FiniteLower X)) :=
  {W | ∃ U : Set X, IsOpen U ∧ W = hit U}

instance : TopologicalSpace (FiniteLower X) := generateFrom (generators X)

theorem open_hit {U : Set X} (hU : IsOpen U) : IsOpen (hit U) :=
  isOpen_generateFrom_of_mem (g := generators X) ⟨U, hU, rfl⟩

theorem cont_one : Continuous (one : X → FiniteLower X) := by
  apply (continuous_generateFrom_iff (b := generators X)).mpr
  rintro _ ⟨U, hU, rfl⟩
  simpa [hit, one, preimage] using hU

theorem embedding : IsEmbedding (one : X → FiniteLower X) := by
  refine ⟨⟨TopologicalSpace.ext (funext fun S ↦ propext ?_)⟩, one_injective⟩
  rw [isOpen_induced_iff]
  refine ⟨fun hs ↦ ⟨hit S, open_hit hs, ?_⟩, ?_⟩
  · ext x
    simp [hit, one]
  rintro ⟨U, hu, rfl⟩
  exact hu.preimage cont_one

/-- The original space embeds by singletons. -/
theorem frechet_of_extension [FrechetUrysohnSpace (FiniteLower X)] : FrechetUrysohnSpace X :=
  embedding.isInducing.frechetUrysohnSpace

theorem cont_join : Continuous (join (X := X)) := by
  classical
  apply (continuous_generateFrom_iff (b := generators X)).mpr
  rintro _ ⟨U, hU, rfl⟩
  have he : join ⁻¹' hit U = Prod.fst ⁻¹' hit U ∪ Prod.snd ⁻¹' hit U := by
    ext p
    simp [join, hit, or_and_right, exists_or]
  rw [he]
  exact ((open_hit hU).preimage continuous_fst).union ((open_hit hU).preimage continuous_snd)

theorem upward {A B : FiniteLower X} (h : A.val ⊆ B.val) : SpecLE A B := by
  refine specLE_iff_forall_isOpen.mpr fun U hU ↦ ?_
  change GenerateOpen (generators X) U at hU
  induction hU with
  | basic W hW =>
    obtain ⟨V, _, rfl⟩ := hW
    rintro ⟨x, hx, hV⟩
    exact ⟨x, h hx, hV⟩
  | univ => exact fun _ ↦ trivial
  | inter _ _ _ _ i j => exact fun h ↦ ⟨i h.1, j h.2⟩
  | sUnion S _ i =>
    intro h
    obtain ⟨V, hV, ha⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨V, hV, i V hV ha⟩

private theorem subset_of_spec [T1Space X] {A B : FiniteLower X} (h : SpecLE A B) :
    A.val ⊆ B.val := by
  intro x hx
  by_contra hn
  obtain ⟨y, hy, he⟩ := specLE_iff_forall_isOpen.mp h _
    (open_hit B.val.finite_toSet.isClosed.isOpen_compl) ⟨x, hx, hn⟩
  exact he hy

instance [T1Space X] : T0Space (FiniteLower X) where
  t0 _ _ h := FiniteLower.ext (Finset.Subset.antisymm
    (subset_of_spec (specLE_iff_forall_isOpen.mpr fun _ ho ↦ (h.mem_open_iff ho).mp))
    (subset_of_spec (specLE_iff_forall_isOpen.mpr fun _ ho ↦ (h.mem_open_iff ho).mpr)))

private theorem left (x y : FiniteLower X) : join (x, y) ⤳ x := by
  classical
  exact specLE_iff_specializes.mp (upward Finset.subset_union_left)

private theorem right (x y : FiniteLower X) : join (x, y) ⤳ y := by
  classical
  exact specLE_iff_specializes.mp (upward Finset.subset_union_right)

/-- Union gives a common generalisation of any two limits of an ultrafilter. -/
theorem common_ultra (f : Ultrafilter (FiniteLower X)) (x y : FiniteLower X)
    (hx : f.toFilter ≤ 𝓝 x) (hy : f.toFilter ≤ 𝓝 y) :
    ∃ z, f.toFilter ≤ 𝓝 z ∧ z ⤳ x ∧ z ⤳ y := by
  classical
  refine ⟨join (x, y), ?_, left x y, right x y⟩
  have h := (cont_join.tendsto (x, y)).comp
    ((tendsto_id.mono_right hx).prodMk_nhds (tendsto_id.mono_right hy))
  have he : join ∘ (fun z : FiniteLower X ↦ (z, z)) = id := by
    funext z
    exact FiniteLower.ext (Finset.union_self _)
  change Tendsto (join ∘ fun z ↦ (z, z)) _ _ at h
  rw [he] at h
  exact tendsto_id'.mp h

instance : LocallyPathConnectedSpace (FiniteLower X) := by
  refine ⟨fun x ↦ ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨_, hv, hs⟩ ↦ mem_of_superset hv.1 hs⟩⟩⟩
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  refine ⟨V, ⟨ho.mem_nhds hx, x, hx, fun y hy ↦ ?_⟩, hs⟩
  have hz := (left x y).mem_open ho hx
  exact ((left x y).joinedIn hz hx).symm.trans ((right x y).joinedIn hz hy)

private def Upper (S : Set (FiniteLower X)) : Prop :=
  ∀ ⦃x y⦄, x ∈ S → x.val ⊆ y.val → y ∈ S

private theorem compact_inter {A B : Set (FiniteLower X)} (ha : IsCompact A) (hs : Upper A)
    (hb : IsCompact B) (ht : Upper B) : IsCompact (A ∩ B) := by
  classical
  have he : join '' (A ×ˢ B) = A ∩ B := by
    ext x
    constructor
    · rintro ⟨⟨u, v⟩, ⟨hu, hv⟩, rfl⟩
      exact ⟨hs hu Finset.subset_union_left, ht hv Finset.subset_union_right⟩
    · exact fun h ↦ ⟨(x, x), h, FiniteLower.ext (Finset.union_self _)⟩
  rw [← he]
  exact (ha.prod hb).image cont_join

instance : CoherentSpace (FiniteLower X) where
  isCompact_inter _ _ ha hs hb ht := compact_inter ha
    (fun _ _ hx h ↦ isSaturated_iff_forall_specLE.mp hs _ hx _ (upward h)) hb
    (fun _ _ hx h ↦ isSaturated_iff_forall_specLE.mp ht _ hx _ (upward h))

private theorem hit_compact {C : Set X} (hc : IsCompact C) : IsCompact (hit C) := by
  refine isCompact_of_finite_subcover fun V ho hs ↦ ?_
  obtain ⟨t, ht⟩ := (hc.image cont_one).elim_finite_subcover V ho (by
    rintro _ ⟨x, hx, rfl⟩
    exact hs ⟨x, by simp [one], hx⟩)
  refine ⟨t, ?_⟩
  rintro A ⟨x, hx, hc'⟩
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (ht ⟨x, hc', rfl⟩)
  have h : SpecLE (one x) A := upward (Finset.singleton_subset_iff.mpr hx)
  exact mem_iUnion₂.mpr ⟨i, hi, specLE_iff_forall_isOpen.mp h _ (ho i) he⟩

private theorem shrink_hit [LocallyCompactSpace X] {A : FiniteLower X} {V : Set X}
    (ho : IsOpen V) (ha : A ∈ hit V) :
    ∃ K ∈ 𝓝 A, K ⊆ hit V ∧ IsCompact K ∧ Upper K := by
  obtain ⟨x, hx, hv⟩ := ha
  obtain ⟨C, hc, hs, hk⟩ := local_compact_nhds (ho.mem_nhds hv)
  refine ⟨hit C, ?_, ?_, hit_compact hk, ?_⟩
  · refine mem_of_superset ((open_hit isOpen_interior).mem_nhds
      ⟨x, hx, mem_interior_iff_mem_nhds.mpr hc⟩) ?_
    rintro _ ⟨y, hy, h⟩
    exact ⟨y, hy, interior_subset h⟩
  · rintro _ ⟨y, hy, h⟩
    exact ⟨y, hy, hs h⟩
  rintro _ _ ⟨y, hy, h⟩ hsub
  exact ⟨y, hsub hy, h⟩

private theorem shrink [LocallyCompactSpace X] {A : FiniteLower X} {U : Set (FiniteLower X)}
    (ho : IsOpen U) (ha : A ∈ U) : ∃ K ∈ 𝓝 A, K ⊆ U ∧ IsCompact K ∧ Upper K := by
  change GenerateOpen (generators X) U at ho
  induction ho with
  | basic W hW =>
    obtain ⟨V, hv, rfl⟩ := hW
    exact shrink_hit hv ha
  | univ =>
    obtain ⟨x, hx⟩ := A.ne
    obtain ⟨K, hk, _, h, hu⟩ := shrink_hit (A := A) isOpen_univ ⟨x, hx, trivial⟩
    exact ⟨K, hk, subset_univ _, h, hu⟩
  | inter _ _ _ _ i j =>
    obtain ⟨K, hk, sk, ck, uk⟩ := i ha.1
    obtain ⟨L, hl, sl, cl, ul⟩ := j ha.2
    exact ⟨_, inter_mem hk hl, inter_subset_inter sk sl, compact_inter ck uk cl ul,
      fun _ _ h e ↦ ⟨uk h.1 e, ul h.2 e⟩⟩
  | sUnion S _ i =>
    obtain ⟨V, hv, ha⟩ := mem_sUnion.mp ha
    obtain ⟨K, hk, sk, ck, uk⟩ := i V hv ha
    exact ⟨K, hk, sk.trans (subset_sUnion_of_mem hv), ck, uk⟩

instance [LocallyCompactSpace X] : LocallyCompactSpace (FiniteLower X) := by
  refine ⟨fun A U hu ↦ ?_⟩
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨K, hk, sk, ck, _⟩ := shrink ho hx
  exact ⟨K, hk, sk.trans hs, ck⟩

instance [CompactSpace X] : CompactSpace (FiniteLower X) := by
  have he : hit (univ : Set X) = univ := eq_univ_of_forall fun A ↦ by
    obtain ⟨x, hx⟩ := A.ne
    exact ⟨x, hx, trivial⟩
  exact ⟨he ▸ hit_compact isCompact_univ⟩

instance : PreirreducibleSpace (FiniteLower X) := by
  refine ⟨?_⟩
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  exact ⟨join (x, y), trivial, (left x y).mem_open hu hx, (right x y).mem_open hv hy⟩

end FiniteLower

end TopologyByExample
