/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Refinements
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.Separation.DisjointCover

/-!
# Lower points at the principal ultrafilters

Add a new point below each principal ultrafilter in the Stone–Čech compactification
of the natural numbers. Its least neighbourhood is the pair it forms with the
principal ultrafilter. The pairs are disjoint, but infinitely many meet the
compact set of all ultrafilters. This obstructs countable paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechPairs

/-- The original ultrafilters and the new points below the principal ones. -/
inductive Space where
  /-- An ultrafilter in the compact open subspace. -/
  | high (p : Ultrafilter ℕ)
  /-- The point below the principal ultrafilter at `n`. -/
  | low (n : ℕ)

open Space

instance : Nonempty Space := ⟨low 0⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (high ⁻¹' U) ∧ ∀ n, low n ∈ U → high (pure n) ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun n h ↦ ⟨hu.2 n h.1, hv.2 n h.2⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · apply isOpen_iff_forall_mem_open.mpr
      intro p hp
      obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
      exact ⟨_, preimage_mono (subset_sUnion_of_mem hu), (h U hu).1, hp⟩
    intro n hn
    obtain ⟨U, hu, hn⟩ := mem_sUnion.mp hn
    exact mem_sUnion.mpr ⟨U, hu, (h U hu).2 n hn⟩

/-- The projection collapsing each pair. -/
def project : Space → Ultrafilter ℕ
  | high p => p
  | low n => pure n

/-- The least open neighbourhood of the new point below `pure n`. -/
def pair (n : ℕ) : Set Space := {low n, high (pure n)}

private theorem opens {U : Set Space} :
    IsOpen U ↔ IsOpen (high ⁻¹' U) ∧ ∀ n, low n ∈ U → high (pure n) ∈ U := Iff.rfl

/-- The projection is continuous. -/
theorem continuous_project : Continuous project :=
  continuous_def.mpr fun _ ho ↦ opens.mpr ⟨ho, fun _ h ↦ h⟩

private theorem continuous_high : Continuous high :=
  continuous_def.mpr fun _ hu ↦ (opens.mp hu).1

private theorem open_high : IsOpenMap high := by
  intro U hu
  refine opens.mpr ⟨?_, by simp⟩
  rwa [preimage_image_eq _ (show Function.Injective high from fun _ _ h ↦ high.inj h)]

private theorem open_range_high : IsOpen (range high) := open_high.isOpen_range

private theorem compact_range_high : IsCompact (range high) :=
  isCompact_range continuous_high

private theorem open_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have eq : {p : Ultrafilter ℕ | {n} ∈ p} = {pure n} := by
    ext p
    constructor
    · intro h
      exact Ultrafilter.eq_of_le (Filter.le_pure_iff.mpr h)
    rintro rfl
    exact Ultrafilter.mem_pure.mpr rfl
  rw [← eq]
  exact ultrafilter_isOpen_basic _

private theorem open_pair (n : ℕ) : IsOpen (pair n) := by
  refine opens.mpr ⟨?_, ?_⟩
  · convert open_pure n using 1
    ext p
    simp [pair]
  intro m hm
  simp only [pair, mem_insert_iff, low.injEq, mem_singleton_iff, reduceCtorEq,
    or_false] at hm
  simp [pair, hm]

private theorem low_mem_pair {m n : ℕ} : low m ∈ pair n ↔ m = n := by simp [pair]

private theorem high_mem_pair {p : Ultrafilter ℕ} {n : ℕ} :
    high p ∈ pair n ↔ p = pure n := by simp [pair]

private theorem pair_subset {n : ℕ} {U : Set Space} (ho : IsOpen U) (hn : low n ∈ U) :
    pair n ⊆ U :=
  insert_subset hn (singleton_subset_iff.mpr ((opens.mp ho).2 n hn))

private theorem high_project {U : Set Space} (ho : IsOpen U) {x : Space} (hx : x ∈ U) :
    high (project x) ∈ U := by
  cases x with
  | high _ => exact hx
  | low n => exact (opens.mp ho).2 n hx

/-- The principal ultrafilters are dense. -/
theorem dense_principals : DenseRange (fun n : ℕ ↦ high (pure n)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  obtain ⟨_, h, n, rfl⟩ := Dense.inter_open_nonempty (denseRange_pure (α := ℕ)) _
    (opens.mp ho).1 ⟨project x, high_project ho hx⟩
  exact ⟨_, h, n, rfl⟩

/-- The principal ultrafilters form a countable dense set. -/
theorem separable : SeparableSpace Space :=
  dense_principals.separableSpace continuous_of_discreteTopology

/-- Every dense open set contains all principal ultrafilters. -/
theorem baire : BaireSpace Space := by
  refine ⟨fun U _ hd ↦ Dense.mono ?_ dense_principals⟩
  rintro _ ⟨n, rfl⟩
  refine mem_iInter.mpr fun i ↦ ?_
  obtain ⟨_, h, hm⟩ := (hd i).inter_open_nonempty _
    (open_high _ (open_pure n)) ⟨_, mem_image_of_mem high (mem_singleton _)⟩
  rw [image_singleton, mem_singleton_iff] at h
  rw [h] at hm
  exact hm

/-- The closure of an open set is the inverse image of the closure of its trace
on the ultrafilters. -/
theorem closure_open {U : Set Space} (ho : IsOpen U) :
    closure U = project ⁻¹' closure (high ⁻¹' U) := by
  refine Subset.antisymm (closure_minimal (fun _ hx ↦ subset_closure (high_project ho hx))
    (isClosed_closure.preimage continuous_project)) ?_
  intro x hx
  refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
  obtain ⟨p, hp, hu⟩ :=
    mem_closure_iff.mp hx _ (opens.mp hv).1 (high_project hv hxv)
  exact ⟨high p, hp, hu⟩

/-- Open sets have open closures. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space where
  open_closure _ ho := by
    have := extremallyDisconnected_ultrafilter ℕ
    rw [closure_open ho]
    exact (ExtremallyDisconnected.open_closure _ (opens.mp ho).1).preimage continuous_project

/-- Compact open sets form a basis. -/
theorem prespectral : PrespectralSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  rintro (p | n) U hx hu
  · obtain ⟨_, ⟨A, rfl⟩, hp, hsub⟩ :=
      ultrafilterBasis_is_basis.exists_subset_of_mem_open
        (show p ∈ high ⁻¹' U from hx) (opens.mp hu).1
    exact ⟨_, ⟨open_high _ (ultrafilter_isOpen_basic A),
      (ultrafilter_isClosed_basic A).isCompact.image continuous_high⟩, mem_image_of_mem high hp,
      image_subset_iff.mpr hsub⟩
  exact ⟨pair n, ⟨open_pair n, ((finite_singleton _).insert _).isCompact⟩,
    low_mem_pair.mpr rfl, pair_subset hu hx⟩

private theorem t0 : T0Space Space := by
  constructor
  intro x y h
  have hproj := (h.map continuous_project).eq
  have hr := h.mem_open_iff open_range_high
  cases x <;> cases y
  · exact congrArg high hproj
  · simp at hr
  · simp at hr
  exact congrArg low (Ultrafilter.pure_injective hproj)

private theorem quasiSober : QuasiSober Space := by
  constructor
  intro S hir hc
  have hs := (hir.isConnected.isPreconnected.image project
    continuous_project.continuousOn).subsingleton
  have eq {x y} (hx : x ∈ S) (hy : y ∈ S) : project x = project y :=
    hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  by_cases h : ∃ p, high p ∈ S
  · obtain ⟨p, hp⟩ := h
    refine ⟨high p, isGenericPoint_iff_forall_closed hc hp |>.mpr ?_⟩
    intro Z hz hzp x hx
    by_contra hnx
    have hpx := high_project hz.isOpen_compl hnx
    rw [eq hx hp] at hpx
    exact hpx hzp
  obtain ⟨x, hx⟩ := hir.nonempty
  refine ⟨x, isGenericPoint_iff_forall_closed hc hx |>.mpr ?_⟩
  intro Z _ hxz y hy
  have he := eq hx hy
  cases x with
  | high p => exact (h ⟨p, hx⟩).elim
  | low n =>
    cases y with
    | high p => exact (h ⟨p, hy⟩).elim
    | low m =>
      have : n = m := Ultrafilter.pure_injective he
      exact this ▸ hxz

/-- An irreducible closed set lies in one fibre, which is a chain of at most two points. -/
theorem sober : SoberSpace Space where
  toQuasiSober := quasiSober
  toT0Space := t0

private theorem compact_high_preimage {K : Set Space} (hk : IsCompact K) (hs : IsSaturated K) :
    IsCompact (high ⁻¹' K) := by
  have eq : high ⁻¹' K = project '' K := by
    refine Subset.antisymm (fun p hp ↦ ⟨high p, hp, rfl⟩) ?_
    rintro _ ⟨x, hx, rfl⟩
    exact isSaturated_iff_forall_specLE.mp hs _ hx _ (specLE_iff_forall_isOpen.mpr
      fun _ ho hu ↦ high_project ho hu)
  rw [eq]
  exact hk.image continuous_project

private theorem finite_low_preimage {K : Set Space} (hk : IsCompact K) :
    (low ⁻¹' K).Finite := by
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover (fun n ↦ range high ∪ pair n)
    (fun n ↦ open_range_high.union (open_pair n)) (by
      rintro (p | n) _
      · exact mem_iUnion.mpr ⟨0, Or.inl ⟨_, rfl⟩⟩
      exact mem_iUnion.mpr ⟨n, Or.inr (low_mem_pair.mpr rfl)⟩)
  refine t.finite_toSet.subset fun n hn ↦ ?_
  obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp (ht hn)
  rcases hv with (⟨_, h⟩ | h)
  · cases h
  rwa [low_mem_pair.mp h]

/-- Compact saturated sets have compact traces on the ultrafilters and
only finitely many lower points. -/
theorem coherent : CoherentSpace Space := by
  constructor
  intro K L hk hks hl hls
  have h₁ := compact_high_preimage hk hks
  have h₂ := compact_high_preimage hl hls
  have h₃ : (low ⁻¹' (K ∩ L)).Finite :=
    (finite_low_preimage hk).subset (preimage_mono inter_subset_left)
  have eq : K ∩ L =
      high '' (high ⁻¹' K ∩ high ⁻¹' L) ∪ low '' (low ⁻¹' (K ∩ L)) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset high (K ∩ L))
      (image_preimage_subset low (K ∩ L)))
    rintro (p | n) h
    · exact Or.inl ⟨_, h, rfl⟩
    exact Or.inr ⟨_, h, rfl⟩
  rw [eq]
  exact ((h₁.inter_right h₂.isClosed).image continuous_high).union (h₃.image _).isCompact

/-- Open components would give the infinite compact space of ultrafilters
the discrete topology. -/
theorem not_openComponents : ¬LocalHomotopy.OpenComponents Space := by
  intro h
  have : DiscreteTopology (Ultrafilter ℕ) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun p ↦ ?_
    have eq : high ⁻¹' connectedComponent (high p) = {p} := by
      refine Subset.antisymm (fun q hq ↦ ?_) (singleton_subset_iff.mpr mem_connectedComponent)
      exact (isPreconnected_connectedComponent.image project
        continuous_project.continuousOn).subsingleton
        (mem_image_of_mem _ hq) (mem_image_of_mem _ mem_connectedComponent)
    rw [← eq]
    exact (LocalHomotopy.components_iff.mp h _).preimage continuous_high
  exact ((Set.infinite_range_iff (Ultrafilter.pure_injective (α := ℕ))).mpr inferInstance)
    (isCompact_univ.finite_of_discrete.subset (subset_univ _))

private theorem pair_eq {x : Space} {i j : ℕ} (hi : x ∈ pair i) (hj : x ∈ pair j) :
    i = j := by
  cases x with
  | low _ => exact (low_mem_pair.mp hi).symm.trans (low_mem_pair.mp hj)
  | high p =>
    rw [high_mem_pair] at hi hj
    exact Ultrafilter.pure_injective (hi.symm.trans hj)

private theorem pair_injective : Function.Injective pair := by
  intro n m h
  exact low_mem_pair.mp (h ▸ (low_mem_pair.mpr rfl : low n ∈ pair n))

/-- Every open refinement of the indicated countable cover must contain all pairs,
which meet the compact set of ultrafilters. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace Space := by
  intro h
  obtain ⟨V, hv, hcov, hlf, hr⟩ := h.locallyFinite_refinement (insert (range high) (range pair))
    ((countable_range pair).insert _) (forall_mem_insert.mpr
      ⟨open_range_high, forall_mem_range.mpr open_pair⟩) (by
        rw [sUnion_insert, sUnion_range]
        refine eq_univ_of_forall ?_
        rintro (p | n)
        · exact Or.inl ⟨_, rfl⟩
        exact Or.inr (mem_iUnion.mpr ⟨n, low_mem_pair.mpr rfl⟩))
  have hpair (n : ℕ) : pair n ∈ V := by
    obtain ⟨v, hvm, hn⟩ := Refinements.member hcov (low n)
    obtain ⟨_, (rfl | ⟨m, rfl⟩), hs⟩ := hr v hvm
    · obtain ⟨p, hp⟩ := hs hn
      cases hp
    obtain rfl := low_mem_pair.mp (hs hn)
    rwa [Subset.antisymm (pair_subset (hv _ hvm) hn) hs]
  have fin := (hlf.finite_nonempty_inter_compact compact_range_high).image Subtype.val
  apply (Set.infinite_range_iff pair_injective).mpr inferInstance
  refine fin.subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨⟨_, hpair n⟩, ⟨high (pure n), by simp [pair], ⟨_, rfl⟩⟩, rfl⟩

private theorem refinements {U : Set (Set Space)}
    (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V : ℕ → Set (Set Space), (∀ n, OpenRefinement U (V n)) ∧
      (∀ x, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton) ∧
      (∀ x, {v ∈ V 0 | x ∈ v}.Finite) := by
  let T (u : U) := high ⁻¹' u.val
  have ht (u : U) : IsOpen (T u) := (opens.mp (ho _ u.property)).1
  have htc : ⋃ u, T u = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨u, hu, hp⟩ := Refinements.member hc (high p)
    exact mem_iUnion.mpr ⟨⟨u, hu⟩, hp⟩
  obtain ⟨k, W, hw, hcover, hd⟩ :=
    (IsOpenCover.of_sets ht htc).exists_finite_nonempty_disjoint_clopen_cover
  let A (n : ℕ) (j : Fin k) := high '' ((W j : Set (Ultrafilter ℕ)) \ {pure n})
  let V (n : ℕ) := range (A n) ∪ range pair
  have only_pair (n : ℕ) (x : Space) (hx : ∀ j, x ∉ A n j) :
      {v ∈ V n | x ∈ v}.Subsingleton := by
    rintro _ ⟨(⟨i, rfl⟩ | ⟨i, rfl⟩), hi⟩ _ ⟨(⟨j, rfl⟩ | ⟨j, rfl⟩), hj⟩
    · exact (hx i hi).elim
    · exact (hx i hi).elim
    · exact (hx j hj).elim
    exact congrArg pair (pair_eq hi hj)
  refine ⟨V, fun n ↦ ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · rintro _ (⟨j, rfl⟩ | ⟨i, rfl⟩)
    · exact open_high _ ((W j).isOpen.sdiff isClosed_singleton)
    exact open_pair i
  · apply eq_univ_of_forall
    rintro (p | i)
    · by_cases hp : p = pure n
      · subst p
        exact mem_sUnion.mpr ⟨_, Or.inr ⟨n, rfl⟩, by simp [pair]⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hcover (mem_univ p))
      exact mem_sUnion.mpr ⟨_, Or.inl ⟨j, rfl⟩, p, ⟨hj, hp⟩, rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inr ⟨i, rfl⟩, low_mem_pair.mpr rfl⟩
  · rintro _ (⟨j, rfl⟩ | ⟨i, rfl⟩)
    · obtain ⟨u, hu⟩ := (hw j).2
      exact ⟨_, u.property, image_subset_iff.mpr (fun _ h ↦ hu h.1)⟩
    obtain ⟨u, hu, hi⟩ := Refinements.member hc (low i)
    exact ⟨u, hu, pair_subset (ho _ hu) hi⟩
  · rintro (p | i)
    · by_cases hp : ∃ n, p = pure n
      · obtain ⟨n, rfl⟩ := hp
        exact ⟨n, only_pair n _ (by simp [A])⟩
      refine ⟨0, ?_⟩
      have htop {v} (h : v ∈ V 0) (hm : high p ∈ v) : ∃ j, v = A 0 j ∧ p ∈ W j := by
        rcases h with (⟨j, rfl⟩ | ⟨j, rfl⟩)
        · obtain ⟨_, ⟨hmem, -⟩, he⟩ := hm
          exact ⟨j, rfl, high.inj he ▸ hmem⟩
        exact (hp ⟨j, high_mem_pair.mp hm⟩).elim
      rintro u ⟨hu, hpu⟩ v ⟨hv, hpv⟩
      obtain ⟨i, rfl, hi⟩ := htop hu hpu
      obtain ⟨j, rfl, hj⟩ := htop hv hpv
      apply congrArg (A 0)
      by_contra hne
      exact (hd hne).le_bot (show p ∈ W i ⊓ W j from ⟨hi, hj⟩)
    exact ⟨0, only_pair 0 _ (by simp [A])⟩
  intro x
  have hpairs : {v ∈ range pair | x ∈ v}.Subsingleton := by
    rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩
    exact congrArg pair (pair_eq hi hj)
  refine ((finite_range (A 0)).union hpairs.finite).subset ?_
  rintro v ⟨(hv | hv), hx⟩
  · exact Or.inl hv
  exact Or.inr ⟨hv, hx⟩

/-- At stage `n`, remove the principal ultrafilter at `n` from the top partition. -/
theorem subparacompact : SubparacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hs, -⟩ := refinements ho hc
  exact ⟨V, hv, hs⟩

/-- Each point lies in at most one member of the top partition and at most one pair. -/
theorem metacompact : MetacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, -, hf⟩ := refinements ho hc
  refine ⟨V 0, (hv 0).isOpen, (hv 0).cover, fun x ↦ ?_, (hv 0).refines⟩
  exact ((hf x).preimage Subtype.val_injective.injOn).subset fun v hx ↦ ⟨v.property, hx⟩

end TopologyByExample.StoneCechPairs
