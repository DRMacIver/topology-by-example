/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Topology.Spectral.Basic
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Refinements

/-!
# Door spaces and spaces with one nonisolated point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A nonisolated singleton is closed, so ultraconnectedness makes it unique. -/
theorem DoorSpace.almostDiscrete_of_ultraconnected [DoorSpace X] [UltraconnectedSpace X]
    (h : ¬Subsingleton X) : AlmostDiscreteSpace X := by
  have key (x y : X) (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set X)) : x = y := by
    obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
    rw [hx.closure_eq] at hz
    rw [hy.closure_eq] at hz'
    exact (mem_singleton_iff.mp hz).symm.trans (mem_singleton_iff.mp hz')
  have hn : ¬DiscreteTopology X := fun hd ↦
    h ⟨fun x y ↦ key x y isClosed_singleton isClosed_singleton⟩
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hn
  obtain ⟨p, hp⟩ := hn
  exact ⟨p, hp, fun x hx ↦ (out _).resolve_right fun hc ↦
    hx (key x p hc ((out _).resolve_left hp))⟩

namespace AlmostDiscreteSpace

variable [AlmostDiscreteSpace X]

/-- Retain one member of the cover and add singletons outside it. -/
theorem ultraparacompact : UltraparacompactSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro U ho hc
  obtain ⟨u, hu, hp⟩ := Refinements.member hc p
  let V := insert u ((fun x ↦ ({x} : Set X)) '' uᶜ)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hu
    · exact hi x (fun h ↦ hx (h.symm ▸ hp))
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases hx : x ∈ u
    · exact ⟨u, Or.inl rfl, hx⟩
    · exact ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, -, rfl⟩)
    · exact ⟨_, hu, subset_rfl⟩
    · obtain ⟨v, hv, hx⟩ := Refinements.member hc x
      exact ⟨v, hv, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨rfl | ⟨a, ha, rfl⟩, hx⟩ _ ⟨rfl | ⟨b, hb, rfl⟩, hy⟩
    · rfl
    · exact (hb ((mem_singleton_iff.mp hy) ▸ hx)).elim
    · exact (ha ((mem_singleton_iff.mp hx) ▸ hy)).elim
    · rw [← mem_singleton_iff.mp hx, ← mem_singleton_iff.mp hy]

/-- Only the nonisolated point needs to be removed. -/
theorem dispersion [PreconnectedSpace X] : HasDispersionPoint X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨p, fun t ht hc ↦ hc.isDiscrete_iff_subsingleton.mp ?_⟩
  exact isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
    ⟨{y}, hi y (ht hy), inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩

/-- Failure of regular openness of an isolated singleton gives a finite neighbourhood. -/
theorem locallyFinite_of_not_semiregular (h : ¬SemiregularSpace X) : LocallyFiniteSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    by_contra hn
    refine h ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun y U hy ho ↦ ?_⟩
    · rw [← show interior (closure s) = s from hs]
      exact isOpen_interior
    by_cases he : y = p
    · subst y
      have hc := isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
        (not_not.mpr hy : p ∉ Uᶜ))
      exact ⟨U, by change interior (closure U) = U; rw [hc.closure_eq, ho.interior_eq],
        hy, subset_rfl⟩
    refine ⟨{y}, ?_, rfl, singleton_subset_iff.mpr hy⟩
    change interior (closure {y}) = {y}
    have hs : closure {y} ⊆ insert p ({y} : Set X) := by
      intro z hz
      by_cases hz' : z = p
      · exact Or.inl hz'
      exact Or.inr ((specializes_iff_mem_closure.mpr hz).mem_open (hi z hz') rfl).symm
    refine Subset.antisymm (fun z hz ↦ ?_) (interior_maximal subset_closure (hi y he))
    exact (hs (interior_subset hz)).resolve_left fun heq ↦
      hn ⟨_, mem_interior_iff_mem_nhds.mp (heq ▸ hz),
        ((finite_singleton y).insert p).subset hs⟩
  exact ⟨{x}, (hi x hx).mem_nhds rfl, finite_singleton _⟩

/-- Shrink precisely the neighbourhoods of isolated points to singletons. -/
theorem monotonicallyNormal [T1Space X] : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine ⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩
  · intro x U ho hx
    dsimp only
    split
    · exact ⟨ho, hx⟩
    · exact ⟨hi x ‹_›, rfl⟩
  · rintro x U _ hx y V _ hy ⟨z, hz, hz'⟩
    dsimp only at hz hz'
    split at hz <;> split at hz' <;> grind

/-- The isolated terms of a nontrivial convergent sequence supply the local π-base. -/
theorem piCharacter (h : ¬SequentiallyDiscreteSpace X) : CountablePiCharacter X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have hn : ¬∀ u : ℕ → X, ∀ y, Tendsto u atTop (𝓝 y) → ∀ᶠ n in atTop, u n = y :=
    fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨u, y, hu, hy⟩ := hn
  have he : y = p := by
    by_contra hne
    exact hy ((hu.eventually ((hi y hne).mem_nhds rfl)).mono fun _ e h ↦ h e)
  subst y
  constructor
  intro x
  by_cases hx : x = p
  · subst x
    refine ⟨_, ⟨?_, ?_⟩, (countable_range u).mono (sdiff_subset (t := {p}))
      |>.image (fun z ↦ ({z} : Set X))⟩
    · rintro _ ⟨z, ⟨-, hz⟩, rfl⟩
      exact ⟨hi z hz, singleton_nonempty _⟩
    · intro U ho hp
      obtain ⟨n, hn, hn'⟩ := (hy.and_eventually (hu.eventually (ho.mem_nhds hp))).exists
      exact ⟨{u n}, ⟨u n, ⟨mem_range_self _, hn⟩, rfl⟩, singleton_subset_iff.mpr hn'⟩
  exact ⟨{{x}}, ⟨by rintro _ rfl; exact ⟨hi x hx, singleton_nonempty _⟩,
    fun _ _ hU ↦ ⟨_, rfl, singleton_subset_iff.mpr hU⟩⟩, countable_singleton _⟩

end AlmostDiscreteSpace

namespace DoorSpace

private theorem disjoint_nonclosed {K S : Set X} (hc : IsCompact K) (hs : S ⊆ K)
    (hi : S.Infinite) :
    ∃ A B : Set X, A ⊆ S ∧ B ⊆ S ∧ Disjoint A B ∧ ¬IsClosed A ∧ ¬IsClosed B := by
  have key (T : Set X) (ht : T ⊆ S) (hit : T.Infinite) : ∃ A ⊆ T, ¬IsClosed A := by
    by_contra! h
    exact hit ((hc.of_isClosed_subset (h T subset_rfl) (ht.trans hs)).finite
      (isDiscrete_iff_forall_mem_exists_isClosed.mpr fun U hu ↦
        ⟨U, h U hu, inter_eq_self_of_subset_left hu⟩))
  obtain ⟨T, W, he, hd, hcard⟩ := hi.exists_union_disjoint_cardinal_eq_of_infinite
  have hiff : T.Infinite ↔ W.Infinite := by
    rw [← Cardinal.aleph0_le_mk_set, ← Cardinal.aleph0_le_mk_set, hcard]
  have ht : T.Infinite := (infinite_union.mp (he.symm ▸ hi : (T ∪ W).Infinite)).elim id hiff.mpr
  have ht' : T ⊆ S := subset_union_left.trans he.le
  have hw' : W ⊆ S := subset_union_right.trans he.le
  obtain ⟨A, ha, hna⟩ := key T ht' ht
  obtain ⟨B, hb, hnb⟩ := key W hw' (hiff.mp ht)
  exact ⟨A, B, ha.trans ht', hb.trans hw', hd.mono ha hb, hna, hnb⟩

variable [DoorSpace X]

/-- Disjoint infinite parts of a compact set contain disjoint nonempty open subsets. -/
theorem anticompact_of_preirreducible [PreirreducibleSpace X] : AnticompactSpace X := by
  constructor
  intro K hc
  by_contra hi
  obtain ⟨A, B, -, -, hd, ha, hb⟩ := disjoint_nonclosed hc subset_rfl hi
  exact not_disjoint_iff_nonempty_inter.mpr (nonempty_preirreducible_inter
    ((out A).resolve_right ha) ((out B).resolve_right hb)
    (ne_empty_iff_nonempty.mp fun e ↦ ha (e.symm ▸ isClosed_empty))
    (ne_empty_iff_nonempty.mp fun e ↦ hb (e.symm ▸ isClosed_empty))) hd

private theorem nonisolated_mem_closure {p : X} {A : Set X} (hp : ¬IsOpen ({p} : Set X))
    (ha : ¬IsClosed A) : p ∈ closure A := by
  by_contra hn
  have ho := (out (insert p A)).resolve_right fun hc ↦ ha (isClosed_of_closure_subset
    fun x hx ↦ (closure_minimal (subset_insert p A) hc hx).resolve_left fun e ↦ hn (e ▸ hx))
  have he : insert p A ∩ (closure A)ᶜ = {p} := by
    ext x
    exact ⟨fun h ↦ h.1.resolve_right fun hx ↦ h.2 (subset_closure hx),
      fun h ↦ ⟨Or.inl h, (mem_singleton_iff.mp h).symm ▸ hn⟩⟩
  exact hp (he ▸ ho.inter isClosed_closure.isOpen_compl)

private theorem isolate {p q : X} {A B : Set X} (hq : ¬IsOpen ({q} : Set X))
    (hne : q ≠ p) (ha : ¬IsClosed A) (hb : ¬IsClosed B) (hd : Disjoint A B)
    (hqa : q ∉ A) (hqb : q ∉ B) : IsOpen ({p} : Set X) := by
  have key (U : Set X) (hu : ¬IsClosed U) (hqu : q ∉ U) : IsOpen (insert p U) :=
    (out _).resolve_right fun hc ↦ (closure_minimal (subset_insert p U) hc
      (nonisolated_mem_closure hq hu)).elim hne hqu
  simpa [← insert_inter_distrib, disjoint_iff_inter_eq_empty.mp hd] using
    (key A ha hqa).inter (key B hb hqb)

/-- An infinite compact set forces exactly one nonisolated point. -/
theorem almostDiscrete_of_not_anticompact (h : ¬AnticompactSpace X) : AlmostDiscreteSpace X := by
  have hn : ¬∀ K : Set X, IsCompact K → K.Finite := fun hh ↦ h ⟨hh⟩
  push Not at hn
  obtain ⟨K, hc, hi⟩ := hn
  have nd : ¬DiscreteTopology X := fun _ ↦ hi hc.finite_of_discrete
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ ?_⟩
  obtain ⟨A, B, hA, hB, hd, ha, hb⟩ :=
    disjoint_nonclosed hc sdiff_subset (hi.sdiff (finite_singleton q))
  exact hp (isolate hno hq ha hb hd (fun hz ↦ (hA hz).2 rfl) (fun hz ↦ (hB hz).2 rfl))

/-- In a connected door space a pair of disjoint nonempty opens forces almost discreteness. -/
theorem preirreducible_of_connected_not_almostDiscrete [PreconnectedSpace X]
    (h : ¬AlmostDiscreteSpace X) : PreirreducibleSpace X := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hU hV
  by_contra hn
  have hd := not_not.mp (mt not_disjoint_iff_nonempty_inter.mp hn)
  have hnu : ¬IsClosed U := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hu⟩ hU, univ_inter]; exact hV)
  have hnv : ¬IsClosed V := fun hc ↦
    hn (by rw [IsClopen.eq_univ ⟨hc, hv⟩ hV, inter_univ]; exact hU)
  have nd : ¬DiscreteTopology X := fun _ ↦ hnu (isClosed_discrete _)
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at nd
  obtain ⟨p, hp⟩ := nd
  refine h ⟨p, hp, fun q hq ↦ by_contra fun hno ↦ hp (isolate hno hq hnu hnv hd ?_ ?_)⟩
  · exact fun hqU ↦ hn (mem_closure_iff.mp (nonisolated_mem_closure hno hnv) U hu hqU)
  · exact fun hqV ↦ hn ((mem_closure_iff.mp (nonisolated_mem_closure hno hnu) V hv hqV).mono
      (inter_comm _ _).le)

end DoorSpace

/-- A compact set either contains the exceptional point or is finite. -/
theorem AlmostDiscreteSpace.spectral [AlmostDiscreteSpace X] [CompactSpace X] :
    SpectralSpace X := by
  have : DoorSpace X := DoorSpace.of_almostDiscrete
  have : T0Space X := DoorSpace.t0
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have compact (S : Set X) (hp : p ∈ S) : IsCompact S :=
    (isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi
      (not_not.mpr hp : p ∉ Sᶜ))).isCompact
  have finite (S : Set X) (hc : IsCompact S) (hp : p ∉ S) : S.Finite :=
    hc.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun y hy ↦
      ⟨{y}, hi y (fun h ↦ hp (h ▸ hy)),
        inter_eq_self_of_subset_left (singleton_subset_iff.mpr hy)⟩)
  have : QuasiSeparatedSpace X := by
    constructor
    intro U V _ hu _ hv
    by_cases h : p ∈ U
    · by_cases h' : p ∈ V
      · exact compact _ ⟨h, h'⟩
      · exact ((finite V hv h').subset inter_subset_right).isCompact
    · exact ((finite U hu h).subset inter_subset_left).isCompact
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.1) fun x U hx hu ↦ ?_⟩
    by_cases h : x = p
    · exact ⟨U, ⟨hu, compact U (h ▸ hx)⟩, hx, subset_rfl⟩
    · exact ⟨{x}, ⟨hi x h, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
  have : QuasiSober X := by
    constructor
    intro F hf hc
    by_cases h : ∃ x ∈ F, x ≠ p
    · obtain ⟨x, hx, hn⟩ := h
      refine ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc) fun y hy ↦ mem_closure_iff.mpr ?_)⟩
      intro U hu hyU
      obtain ⟨z, -, hz⟩ := hf.2 U {x} hu (hi x hn) ⟨y, hy, hyU⟩ ⟨x, hx, rfl⟩
      exact ⟨z, hz⟩
    · push Not at h
      obtain ⟨x, hx⟩ := hf.nonempty
      exact ⟨x, isGenericPoint_def.mpr (Subset.antisymm
        (closure_minimal (singleton_subset_iff.mpr hx) hc)
        fun y hy ↦ subset_closure ((h y hy).trans (h x hx).symm))⟩
  exact {}

end TopologyByExample
