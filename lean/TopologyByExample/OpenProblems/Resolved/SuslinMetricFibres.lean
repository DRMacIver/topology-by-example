/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.Separation

/-!
# Metric fibres on a compact Suslin interval

For a map to a compact metric space, cover each basic open preimage by
countably many convex open sets and mark one point of each. On an interval
missing all marks, each value must coincide with one of the endpoint values.
Two separable fibres would then cover a nonseparable open interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.SuslinMetricFibres

open Set Topology TopologicalSpace SuslinLine SuslinProductCone CompactaAndHomogeneity

variable {X : Type} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [HereditarilyLindelofSpace X]

private theorem sample (U : Set X) (hu : IsOpen U) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∈ U, ∃ d ∈ D, ∃ V : Set X,
      OrdConnected V ∧ d ∈ V ∧ x ∈ V ∧ V ⊆ U := by
  choose V hv hx hs using fun x : U ↦
    isTopologicalBasis_isOpen_ordConnected.exists_subset_of_mem_open x.property hu
  obtain ⟨A, ha, hc⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    V (fun x ↦ (hv x).1) (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx _⟩)
  refine ⟨Subtype.val '' A, ha.image _, fun x h ↦ ?_⟩
  obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.mp (hc h)
  exact ⟨d, mem_image_of_mem _ hd, V d, (hv d).2, hx d, hxd, hs d⟩

private theorem thin [Nontrivial X] (hn : ¬ SeparableSpace X)
    {M : Type} [TopologicalSpace M] [SecondCountableTopology M] [T1Space M]
    {f : X → M} (hf : Continuous f) :
    ∃ a b : X, a < b ∧ Ioo a b ⊆ f ⁻¹' {f a} ∪ f ⁻¹' {f b} := by
  obtain ⟨B, hb, _, hB⟩ := exists_countable_basis M
  choose D hd hD using fun U : B ↦ sample _ ((hB.isOpen U.property).preimage hf)
  have := hb.to_subtype
  have hn' : ¬ Dense (⋃ u, D u) := fun h ↦ hn ⟨_, countable_iUnion hd, h⟩
  obtain ⟨x, hx⟩ := not_forall.mp hn'
  obtain ⟨a, b, hab, hs⟩ := isClosed_closure.isOpen_compl.exists_Ioo_subset
    (show (closure (⋃ u, D u))ᶜ.Nonempty from ⟨x, hx⟩)
  refine ⟨a, b, hab, fun y hy ↦ ?_⟩
  by_contra h
  have hm : f y ∈ ({f a, f b} : Set M)ᶜ := h
  obtain ⟨V, hv, hyV, hv'⟩ := hB.exists_subset_of_mem_open hm
    (Set.finite_singleton (f b) |>.insert (f a) |>.isClosed.isOpen_compl)
  obtain ⟨d, hdm, W, hw, hdw, hyw, hsub⟩ := hD ⟨V, hv⟩ y hyV
  have hdne : d ∉ Ioo a b := fun hda ↦ hs hda (subset_closure (mem_iUnion.mpr ⟨_, hdm⟩))
  by_cases hda : d ≤ a
  · exact hv' (hsub (hw.out hdw hyw (show a ∈ Icc d y from ⟨hda, hy.1.le⟩)))
      (mem_insert _ _)
  have hbd : b ≤ d := le_of_not_gt fun hdb ↦ hdne ⟨lt_of_not_ge hda, hdb⟩
  exact hv' (hsub (hw.out hyw hdw (show b ∈ Icc y d from ⟨hy.2.le, hbd⟩)))
    (mem_insert_of_mem _ rfl)

/-- A nowhere-separable Suslin interval gives negative consistency for TBE-OP-3763. -/
public theorem op3763 (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMoorePerfectCompactumMetricFibres := by
  intro H
  obtain ⟨M, t, hm, f, hf, hs, hmet⟩ :=
    H (Interval h) inferInstance inferInstance inferInstance
  have : CompactSpace M := hs.compactSpace hf
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  obtain ⟨a, b, hab, hsub⟩ := thin (interval_not_separable h) hf
  have sep (y : M) : IsSeparable (f ⁻¹' {y}) := by
    have : CompactSpace (f ⁻¹' {y}) :=
      isCompact_iff_compactSpace.mp (isClosed_singleton.preimage hf).isCompact
    have := hmet y
    exact IsSeparable.of_subtype _
  have hi := ((sep (f a)).union (sep (f b))).mono hsub
  have hh := hi.image continuous_subtypeVal
  apply (chosenLine h).reduced_interval_nonseparable a.val b.val hab
  apply separableSpace_of_isOpen_isSeparable isOpen_Ioo
  refine hh.mono fun y hy ↦ ?_
  exact ⟨⟨y, a.property.1.trans hy.1.le, hy.2.le.trans b.property.2⟩, hy, rfl⟩

private theorem countable_pieces {Y I : Type} [TopologicalSpace Y] [CompactSpace Y]
    [Countable I] (U V : I → Set Y) (hu : ∀ i, IsOpen (U i)) (hv : ∀ i, IsOpen (V i))
    (hd : ∀ i, Disjoint (U i) (V i))
    (hs : ∀ A : Set Y, IsClopen A → ∀ x ∈ A, ∀ y ∉ A, ∃ i, x ∈ U i ∧ y ∈ V i) :
    {A : Set Y | IsClopen A}.Countable := by
  classical
  let W (s : Finset I) := ⋂ i ∈ s, U i
  have hw (s) : IsOpen (W s) := isOpen_biInter_finset fun i _ ↦ hu i
  refine (countable_range (fun r : Finset (Finset I) ↦ ⋃ s ∈ r, W s)).mono ?_
  intro A h
  change IsClopen A at h
  have loc (x : A) : ∃ s, x.val ∈ W s ∧ W s ⊆ A := by
    choose i hi hj using fun y : ↥(Aᶜ) ↦ hs A h x x.property y y.property
    obtain ⟨t, ht⟩ := h.compl.isClosed.isCompact.elim_finite_subcover (fun y ↦ V (i y))
      (fun y ↦ hv _) fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hj _⟩
    refine ⟨t.image i, mem_iInter₂.mpr ?_, fun y hy ↦ ?_⟩
    · intro j hmem
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hmem
      exact hi z
    by_contra hn
    obtain ⟨z, hz, hvz⟩ := mem_iUnion₂.mp (ht hn)
    exact disjoint_left.mp (hd _) (mem_iInter₂.mp hy _ (Finset.mem_image_of_mem i hz)) hvz
  choose s hsx hsub using loc
  obtain ⟨t, ht⟩ := h.isClosed.isCompact.elim_finite_subcover (fun x ↦ W (s x))
    (fun x ↦ hw _) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hsx _⟩
  refine ⟨t.image s, Subset.antisymm ?_ ?_⟩
  · apply iUnion₂_subset
    intro j hj
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hj
    exact hsub x
  intro x hx
  obtain ⟨z, hz, hwz⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem s hz, hwz⟩

variable {L : Type}

private theorem between [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
    [OrderTopology L] [DenselyOrdered L] {K : Set L} {A : Set K} (ha : IsClopen A)
    {x y : K} (hx : x ∈ A) (hy : y ∉ A) : ∃ z ∈ uIcc x.val y.val, z ∉ K := by
  by_contra! h
  let e := Set.inclusion (show uIcc x.val y.val ⊆ K from h)
  have : PreconnectedSpace (uIcc x.val y.val) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_uIcc
  have he : IsClopen (e ⁻¹' A) := ha.preimage (continuous_inclusion _)
  have hfull := he.eq_univ ⟨⟨x, left_mem_uIcc⟩, hx⟩
  have hm : (⟨y, right_mem_uIcc⟩ : uIcc x.val y.val) ∈ e ⁻¹' A := by rw [hfull]; trivial
  exact hy hm

private theorem clopens [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
    [OrderTopology L] [DenselyOrdered L] [HereditarilyLindelofSpace L]
    {K : Set L} [CompactSpace K] (hk : IsClosed K) :
    {A : Set K | IsClopen A}.Countable := by
  obtain ⟨D, hd, hD⟩ := sample _ hk.isOpen_compl
  have := hd.to_subtype
  let U (i : D × Bool) : Set K := if i.2 then {x | x.val < i.1.val} else {x | i.1.val < x.val}
  have ho (i) : IsOpen (U i) := by
    unfold U
    split
    · exact isOpen_Iio.preimage continuous_subtypeVal
    · exact isOpen_Ioi.preimage continuous_subtypeVal
  refine countable_pieces U (fun i ↦ U (i.1, !i.2)) ho (fun _ ↦ ho _) ?_ ?_
  · rintro ⟨d, b⟩
    cases b <;> simp [U, disjoint_left] <;> grind
  intro A ha x hx y hy
  obtain ⟨z, hz, hzk⟩ := between ha hx hy
  obtain ⟨d, hdm, W, hw, hdw, hzw, hsub⟩ := hD z hzk
  have hn (p : K) : p.val ∉ W := fun hp ↦ hsub hp p.property
  rcases le_total x.val y.val with hxy | hyx
  · rw [uIcc_of_le hxy] at hz
    have hxd : x.val < d := lt_of_not_ge fun he ↦ hn x (hw.out hdw hzw ⟨he, hz.1⟩)
    have hdy : d < y.val := lt_of_not_ge fun he ↦ hn y (hw.out hzw hdw ⟨hz.2, he⟩)
    exact ⟨(⟨d, hdm⟩, true), hxd, hdy⟩
  rw [uIcc_of_ge hyx] at hz
  have hyd : y.val < d := lt_of_not_ge fun he ↦ hn y (hw.out hdw hzw ⟨he, hz.1⟩)
  have hdx : d < x.val := lt_of_not_ge fun he ↦ hn x (hw.out hzw hdw ⟨hz.2, he⟩)
  exact ⟨(⟨d, hdm⟩, false), hdx, hyd⟩

/-- Each closed subspace of a compact Suslin interval has only countably many
clopens, giving the negative consistency direction of TBE-OP-4520. -/
public theorem op4520 (h : ExistsBinarySouslinTree) :
    ¬ GruenhageMooreNonmetrizablePerfectCompactumClopenPiece := by
  intro H
  have hn : ¬ MetrizableSpace (Interval h) := fun _ ↦ interval_not_separable h inferInstance
  obtain ⟨K, hk, hk'⟩ := H (Interval h) inferInstance inferInstance inferInstance hn
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  exact hk' (clopens hk)

end TopologyByExample.OpenProblems.Resolved.SuslinMetricFibres
