/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProfileSequentialBridgeTreeAutomorphisms
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Closed discrete subsets of the sequential bridge tree

A set of vertices containing at most one child of each vertex and no apex is closed, and so are
all its subsets. Every neighbourhood of an apex contains a child of every vertex, hence such a
family indexed by all vertices. The apexes themselves also form an uncountable closed discrete
subset. These give failures of the compactness, Lindelöf and local-compactness properties and
of first countability.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.SequentialBridgeTree

attribute [local instance] Classical.propDecidable

/-- The index set is uncountable. -/
theorem not_countable_index : ¬(univ : Set I).Countable :=
  fun h ↦ notMem_ultra_of_countable h univ_mem

/-- A set containing at most one child of each vertex is closed. -/
theorem isClosed_of_oneChild {C : Set SequentialBridgeTree}
    (hC : ∀ w, {z : {x : Cube // Bad x} | child w z ∈ C}.Subsingleton) : IsClosed C := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ?_)
  intro w x hx hw u hu ht
  by_contra hn
  obtain ⟨φ, hφ, hmem⟩ := extraction_of_frequently_atTop (show ∃ᶠ n in atTop,
    point w (u n) ∈ C from hn)
  have hc (n : ℕ) : child w ⟨u (φ n), hu _⟩ ∈ C := by
    have := hmem n
    rwa [point_bad w (hu _)] at this
  have heq (n : ℕ) : u (φ n) = u (φ 0) :=
    congrArg Subtype.val (hC w (hc n) (hc 0))
  have ht' : Tendsto (fun n ↦ u (φ n)) atTop (𝓝 x) := ht.comp hφ.tendsto_atTop
  have hx' : x = u (φ 0) := by
    refine tendsto_nhds_unique ht' ?_
    simp only [heq]
    exact tendsto_const_nhds
  apply hw
  rw [hx', point_bad w (hu _)]
  exact hc 0

theorem isClosed_of_subset_oneChild {C S : Set SequentialBridgeTree}
    (hC : ∀ w, {z : {x : Cube // Bad x} | child w z ∈ C}.Subsingleton) (hS : S ⊆ C) :
    IsClosed S :=
  isClosed_of_oneChild fun w _ h _ h' ↦ hC w (hS h) (hS h')

/-- A set all of whose subsets are closed is discrete. -/
theorem isDiscrete_of_forall_closed {C : Set SequentialBridgeTree}
    (h : ∀ S, S ⊆ C → IsClosed S) : IsDiscrete C := by
  refine ⟨discreteTopology_iff_isOpen_singleton.mpr fun c ↦ ?_⟩
  refine isOpen_induced_iff.mpr ⟨(C \ {c.val})ᶜ, (h _ sdiff_subset).isOpen_compl, ?_⟩
  ext ⟨d, hd⟩
  simp [Subtype.ext_iff]

theorem isDiscrete_of_oneChild {C : Set SequentialBridgeTree}
    (hC : ∀ w, {z : {x : Cube // Bad x} | child w z ∈ C}.Subsingleton) : IsDiscrete C :=
  isDiscrete_of_forall_closed fun _ hS ↦ isClosed_of_subset_oneChild hC hS

/-- A set containing at most one child of each vertex is closed and discrete, and so are all its
subsets. -/
theorem oneChild_closed_discrete {C : Set SequentialBridgeTree}
    (hC : ∀ w, {z : {x : Cube // Bad x} | child w z ∈ C}.Subsingleton) :
    (∀ S, S ⊆ C → IsClosed S) ∧ IsDiscrete C :=
  ⟨fun _ hS ↦ isClosed_of_subset_oneChild hC hS, isDiscrete_of_oneChild hC⟩

instance : T1Space SequentialBridgeTree where
  t1 x := by
    cases x with
    | apex i => simpa using isClosed_apex {i}
    | child w z =>
      refine isClosed_of_oneChild fun w' t ht t' ht' ↦ ?_
      have h1 : child w' t = child w z := ht
      have h2 : child w' t' = child w z := ht'
      exact (SequentialBridgeTree.child.inj h1).2.trans (SequentialBridgeTree.child.inj h2).2.symm


instance : Infinite I := ⟨fun h ↦ not_countable_index (haveI := h; Set.countable_univ)⟩

instance : Infinite SequentialBridgeTree := Infinite.of_injective apex apex_injective

/-- Each neighbourhood of an apex contains a child of every vertex. -/
theorem exists_child_mem_nhds_apex {i : I} {U : Set SequentialBridgeTree}
    (hU : U ∈ 𝓝 (apex i)) (w : SequentialBridgeTree) :
    ∃ z : {x : Cube // Bad x}, child w z ∈ U := by
  obtain ⟨V, hVU, hV, hi⟩ := mem_nhds_iff.mp hU
  have key := isOpen_iff.mp hV w (mark i) (Or.inr (Or.inl ⟨i, rfl⟩))
    (by rw [point_mark]; exact hi) (fun n ↦ shift (idx n) (mark i)) (fun n ↦ shift_bad _ _)
    (tendsto_shift idx_injective _)
  obtain ⟨n, hn⟩ := key.exists
  rw [point_bad w (shift_bad _ _)] at hn
  exact ⟨_, hVU hn⟩

/-- Each neighbourhood of an apex contains a closed discrete family indexed by all vertices,
with one child of each vertex. -/
theorem exists_family {i : I} {U : Set SequentialBridgeTree} (hU : U ∈ 𝓝 (apex i)) :
    ∃ c : SequentialBridgeTree → SequentialBridgeTree, Function.Injective c ∧ range c ⊆ U ∧
      ∀ w, {z : {x : Cube // Bad x} | child w z ∈ range c}.Subsingleton := by
  choose z hz using exists_child_mem_nhds_apex hU
  refine ⟨fun w ↦ child w (z w), fun w w' h ↦ (child.inj h).1, ?_, ?_⟩
  · rintro _ ⟨w, rfl⟩
    exact hz w
  · rintro w t ⟨v, hv⟩ t' ⟨v', hv'⟩
    obtain ⟨rfl, h1⟩ := child.inj hv
    obtain ⟨rfl, h2⟩ := child.inj hv'
    exact h1.symm.trans h2

/-- No compact set is a neighbourhood of an apex. -/
theorem not_isCompact_mem_nhds_apex (i : I) {K : Set SequentialBridgeTree} (hK : IsCompact K) :
    K ∉ 𝓝 (apex i) := by
  intro hKn
  obtain ⟨c, hinj, hsub, hC⟩ := exists_family hKn
  have hcomp : IsCompact (range c) := hK.of_isClosed_subset (isClosed_of_oneChild hC) hsub
  exact (infinite_range_of_injective hinj) (hcomp.finite (isDiscrete_of_oneChild hC))

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨K, hK, hKn⟩ := h (apex (idx 0))
  exact not_isCompact_mem_nhds_apex _ hK hKn

theorem not_locallyCompactSpace : ¬LocallyCompactSpace SequentialBridgeTree :=
  fun _ ↦ not_weaklyLocallyCompactSpace inferInstance

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨U, hU, hx, hK⟩ := h (apex (idx 0))
  exact not_isCompact_mem_nhds_apex _ hK (mem_of_superset (hU.mem_nhds hx) subset_closure)

theorem not_locallyCountableSpace : ¬LocallyCountableSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨V, hV, hcount⟩ := h (apex (idx 0))
  obtain ⟨c, hinj, hsub, -⟩ := exists_family hV
  have : Countable (range c) := (hcount.mono hsub).to_subtype
  have : Countable SequentialBridgeTree := (Equiv.ofInjective c hinj).countable_iff.mpr this
  have : Countable I := apex_injective.countable
  exact not_countable_index Set.countable_univ

theorem not_firstCountableTopology : ¬FirstCountableTopology SequentialBridgeTree := by
  intro h
  obtain ⟨b, hb⟩ := (𝓝 (apex (idx 0))).exists_antitone_basis
  choose z hz using fun n ↦ exists_child_mem_nhds_apex (hb.mem n) (apex (idx n))
  let S := range fun n ↦ child (apex (idx n)) (z n)
  have hS : IsClosed S := by
    refine isClosed_of_oneChild ?_
    rintro w t ⟨n, hn⟩ t' ⟨m, hm⟩
    obtain ⟨h1, h2⟩ := child.inj hn
    obtain ⟨h3, h4⟩ := child.inj hm
    obtain rfl : n = m := idx_injective (apex_injective (h1.trans h3.symm))
    exact h2.symm.trans h4
  have hn : Sᶜ ∈ 𝓝 (apex (idx 0)) := hS.isOpen_compl.mem_nhds (by
    rintro ⟨n, hn⟩
    cases hn)
  obtain ⟨n, -, hsub⟩ := hb.toHasBasis.mem_iff.mp hn
  exact hsub (hz n) ⟨n, rfl⟩


/-! ### The apexes -/

theorem isClosed_of_subset_range_apex {S : Set SequentialBridgeTree} (h : S ⊆ range apex) :
    IsClosed S := by
  have : S = apex '' (apex ⁻¹' S) := by
    ext x
    refine ⟨fun hx ↦ ?_, ?_⟩
    · obtain ⟨i, rfl⟩ := h hx
      exact ⟨i, hx, rfl⟩
    · rintro ⟨i, hi, rfl⟩
      exact hi
  rw [this]
  exact isClosed_apex _

/-- The apexes form an uncountable closed discrete subset. -/
theorem isDiscrete_range_apex : IsDiscrete (range apex : Set SequentialBridgeTree) :=
  isDiscrete_of_forall_closed fun _ hS ↦ isClosed_of_subset_range_apex hS

theorem not_countable_range_apex : ¬(range apex : Set SequentialBridgeTree).Countable := by
  intro h
  have : Countable (range apex : Set SequentialBridgeTree) := h.to_subtype
  have : Countable I := (Equiv.ofInjective apex apex_injective).countable_iff.mpr this
  exact not_countable_index Set.countable_univ

/-- The apexes form an uncountable closed discrete set. -/
theorem apex_closed_discrete_uncountable :
    IsClosed (range apex : Set SequentialBridgeTree) ∧ IsDiscrete (range apex : Set _) ∧
      ¬(range apex : Set SequentialBridgeTree).Countable :=
  ⟨isClosed_of_subset_range_apex subset_rfl, isDiscrete_range_apex, not_countable_range_apex⟩

theorem not_lindelofSpace : ¬LindelofSpace SequentialBridgeTree := by
  intro h
  exact not_countable_range_apex
    ((isClosed_of_subset_range_apex subset_rfl).isLindelof.countable_of_isDiscrete
      isDiscrete_range_apex)

theorem not_countableSpread : ¬TopologyByExample.CountableSpread SequentialBridgeTree :=
  fun ⟨h⟩ ↦ not_countable_range_apex (h _ isDiscrete_range_apex)

/-- No point is an accumulation point of the set of apexes. -/
theorem not_accPt_range_apex (x : SequentialBridgeTree) :
    ¬AccPt x (𝓟 (range apex : Set SequentialBridgeTree)) := by
  intro h
  rw [accPt_iff_nhds] at h
  have hc : IsClosed (range apex \ {x}) :=
    isClosed_of_subset_range_apex sdiff_subset
  obtain ⟨y, ⟨hy, hyr⟩, hne⟩ := h _ (hc.isOpen_compl.mem_nhds (fun hx ↦ hx.2 rfl))
  exact hy ⟨hyr, hne⟩

theorem not_limitPointCompact :
    ¬∀ s : Set SequentialBridgeTree, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨x, hx⟩ := h (range apex) (infinite_range_of_injective apex_injective)
  exact not_accPt_range_apex x hx

theorem not_countablyCompactSpace : ¬CountablyCompactSpace SequentialBridgeTree := by
  intro h
  have := isCountablyCompact_iff_infinite_subset_has_accPt.mp
    h.isCountablyCompact_univ (range apex) (subset_univ _)
    (infinite_range_of_injective apex_injective)
  obtain ⟨x, -, hx⟩ := this
  exact not_accPt_range_apex x hx

theorem not_seqCompactSpace : ¬SeqCompactSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨x, -, φ, hφ, ht⟩ := h (x := fun n ↦ apex (idx n)) (fun n ↦ mem_univ _)
  let S : Set SequentialBridgeTree := (range fun n ↦ apex (idx (φ n))) \ {x}
  have hS : IsClosed S := isClosed_of_subset_range_apex fun y hy ↦ by
    obtain ⟨n, rfl⟩ := hy.1
    exact ⟨_, rfl⟩
  have hev := ht.eventually (hS.isOpen_compl.mem_nhds (fun hx ↦ hx.2 rfl))
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  have h1 : apex (idx (φ N)) = x := by
    by_contra hne
    exact hN N le_rfl ⟨⟨N, rfl⟩, hne⟩
  have h2 : apex (idx (φ (N + 1))) = x := by
    by_contra hne
    exact hN (N + 1) (by omega) ⟨⟨N + 1, rfl⟩, hne⟩
  have := idx_injective (apex_injective (h1.trans h2.symm))
  exact absurd (hφ.injective this) (by omega)


/-! ### A closed discrete set of size the continuum -/

/-- A bad point recording a set of natural numbers on singleton coordinates. -/
def badOf (s : Set ℕ) : {x : Cube // Bad x} :=
  ⟨fun A ↦ if A = ∅ ∨ A = univ then true else decide (∃ n ∈ s, A = {idx n}),
    ⟨∅, by simp⟩⟩

theorem singleton_idx_ne_univ (n : ℕ) : ({idx n} : Set I) ≠ univ := by
  intro h
  have : idx (n + 1) ∈ ({idx n} : Set I) := h ▸ mem_univ _
  exact absurd (idx_injective this) (by omega)

theorem badOf_singleton (s : Set ℕ) (n : ℕ) : (badOf s).val {idx n} = decide (n ∈ s) := by
  have h1 : ({idx n} : Set I) ≠ ∅ := (singleton_nonempty _).ne_empty
  have h2 := singleton_idx_ne_univ n
  simp [badOf, h1, h2, idx_injective.eq_iff]

theorem badOf_injective : Function.Injective badOf := by
  intro s t h
  ext n
  have := congrArg (fun z : {x : Cube // Bad x} ↦ z.val {idx n}) h
  simpa [badOf_singleton] using this

/-- A closed discrete set whose cardinality is the continuum. -/
theorem exists_closed_discrete_continuum :
    ∃ s : Set SequentialBridgeTree, IsClosed s ∧ IsDiscrete s ∧
      Cardinal.continuum ≤ Cardinal.mk s := by
  let c (t : Set ℕ) : SequentialBridgeTree := child (child (apex (idx 0)) (badOf t)) (badOf ∅)
  have hC : ∀ w, {z : {x : Cube // Bad x} | child w z ∈ range c}.Subsingleton := by
    rintro w t ⟨a, ha⟩ t' ⟨b, hb⟩
    exact (child.inj ha).2.symm.trans (child.inj hb).2
  have hinj : Function.Injective c := by
    intro a b h
    exact badOf_injective (child.inj (child.inj h).1).2
  refine ⟨range c, isClosed_of_oneChild hC, isDiscrete_of_oneChild hC, ?_⟩
  calc Cardinal.continuum = Cardinal.mk (Set ℕ) := Cardinal.mk_set_nat.symm
    _ ≤ _ := Cardinal.mk_le_of_injective (f := fun t : Set ℕ ↦ (⟨c t, mem_range_self t⟩ : range c))
      (fun a b h ↦ hinj (congrArg Subtype.val h))

/-! ### Category and the countable chain condition -/

/-- The distance from an apex. -/
def level : SequentialBridgeTree → ℕ
  | apex _ => 0
  | child w _ => level w + 1

theorem level_point_le (w : SequentialBridgeTree) {x : Cube} (hx : Used x) :
    level (point w x) ≤ level w + 1 := by
  rcases hx with rfl | ⟨i, rfl⟩ | hb
  · rw [point_centre]; omega
  · rw [point_mark]; exact Nat.zero_le _
  · rw [point_bad w hb]; rfl

theorem isClosed_level_le (n : ℕ) : IsClosed {x | level x ≤ n} := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ?_)
  intro w x hx hw u hu ht
  refine Eventually.of_forall fun k ↦ ?_
  have h1 : n < level (point w x) := not_le.mp hw
  have h2 := level_point_le w hx
  rw [point_bad w (hu k)]
  change ¬ level w + 1 ≤ n
  omega

theorem exists_child_mem_open {V : Set SequentialBridgeTree} (hV : IsOpen V)
    {v : SequentialBridgeTree} (hv : v ∈ V) : ∃ z : {x : Cube // Bad x}, child v z ∈ V := by
  have key := isOpen_iff.mp hV v centre (Or.inl rfl) (by rw [point_centre]; exact hv)
    (fun n ↦ shift (idx n) centre) (fun n ↦ shift_bad _ _) (tendsto_shift idx_injective _)
  obtain ⟨n, hn⟩ := key.exists
  rw [point_bad v (shift_bad _ _)] at hn
  exact ⟨_, hn⟩

theorem exists_level_ge {V : Set SequentialBridgeTree} (hV : IsOpen V) (m : ℕ) :
    ∀ v ∈ V, ∃ v' ∈ V, level v + m ≤ level v' := by
  induction m with
  | zero => exact fun v hv ↦ ⟨v, hv, le_rfl⟩
  | succ m ih =>
    intro v hv
    obtain ⟨z, hz⟩ := exists_child_mem_open hV hv
    obtain ⟨v', hv', hl⟩ := ih _ hz
    exact ⟨v', hv', by simp only [level] at hl; omega⟩

theorem isNowhereDense_level_le (n : ℕ) : IsNowhereDense {x | level x ≤ n} := by
  rw [IsNowhereDense, (isClosed_level_le n).closure_eq]
  refine eq_empty_iff_forall_notMem.mpr fun v hv ↦ ?_
  obtain ⟨v', hv', hl⟩ := exists_level_ge isOpen_interior (n + 1) v hv
  have := interior_subset hv'
  change level v' ≤ n at this
  omega

/-- The tree is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set SequentialBridgeTree) := by
  have : (univ : Set SequentialBridgeTree) = ⋃ n : ℕ, {x | level x ≤ n} := by
    ext x
    simp only [mem_univ, mem_iUnion, true_iff]
    exact ⟨level x, show level x ≤ level x from le_rfl⟩
  rw [this]
  exact isMeagre_iUnion fun n ↦ (isNowhereDense_level_le n).isMeagre

/-- The open set of vertices below one apex, excluding the apex. -/
def branch (r : I) : Set SequentialBridgeTree := {x | root x = r ∧ x ≠ apex r}

theorem isOpen_branch (r : I) : IsOpen (branch r) := by
  refine isOpen_iff.mpr ?_
  intro w x hx hw u hu ht
  refine Eventually.of_forall fun k ↦ ?_
  rw [point_bad w (hu k)]
  have hroot : root (point w x) = r := hw.1
  rcases hx with rfl | ⟨i, rfl⟩ | hb
  · rw [point_centre] at hroot
    exact ⟨hroot, fun h ↦ by cases h⟩
  · rw [point_mark] at hw hroot
    exact absurd (congrArg apex (hroot : i = r)) hw.2
  · rw [point_bad w hb] at hroot
    exact ⟨hroot, fun h ↦ by cases h⟩

/-- The branches are nonempty open sets, pairwise disjoint. -/
theorem branch_family : (∀ r, IsOpen (branch r) ∧ (branch r).Nonempty) ∧
    Pairwise (Function.onFun Disjoint branch) := by
  refine ⟨fun r ↦ ⟨isOpen_branch r, child (apex r) (badOf ∅), rfl, fun h ↦ by cases h⟩, ?_⟩
  intro r r' hrr'
  refine disjoint_left.mpr fun x hx hx' ↦ hrr' ?_
  rw [← hx.1, ← hx'.1]

theorem not_countableChainCondition :
    ¬∀ S : Set (Set SequentialBridgeTree), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let z0 : {x : Cube // Bad x} := badOf ∅
  have hne (r : I) : (branch r).Nonempty := ⟨child (apex r) z0, rfl, fun h ↦ by cases h⟩
  have hcount := h (range branch) (by
    rintro _ ⟨r, rfl⟩
    exact ⟨isOpen_branch r, hne r⟩) (by
    rintro _ ⟨r, rfl⟩ _ ⟨r', rfl⟩ hrr'
    refine disjoint_left.mpr fun x hx hx' ↦ hrr' ?_
    rw [← hx.1, ← hx'.1])
  have hinj : Function.Injective branch := by
    intro r r' e
    obtain ⟨x, hx⟩ := hne r
    have hx' : x ∈ branch r' := e ▸ hx
    exact hx.1.symm.trans hx'.1
  have : Countable (range branch) := hcount.to_subtype
  have : Countable I := (Equiv.ofInjective branch hinj).countable_iff.mpr this
  exact not_countable_index Set.countable_univ


/-! ### Core compactness, prespectrality and nowhere local compactness -/

theorem not_coreCompactSpace : ¬CoreCompactSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨V, hV, hx, -, hcov⟩ := h univ isOpen_univ (apex (idx 0)) (mem_univ _)
  obtain ⟨c, hinj, hsub, hC⟩ := exists_family (hV.mem_nhds hx)
  let R := range c
  have hRcl (S : Set SequentialBridgeTree) (hS : S ⊆ R) : IsClosed S :=
    isClosed_of_subset_oneChild hC hS
  have hopen : ∀ W ∈ (fun y ↦ (R \ {y})ᶜ) '' R, IsOpen W := by
    rintro _ ⟨y, -, rfl⟩
    exact (hRcl _ sdiff_subset).isOpen_compl
  have hcover : (univ : Set SequentialBridgeTree) ⊆ ⋃₀ ((fun y ↦ (R \ {y})ᶜ) '' R) := by
    intro x _
    by_cases hxR : x ∈ R
    · exact ⟨_, ⟨x, hxR, rfl⟩, fun hh ↦ hh.2 rfl⟩
    · exact ⟨_, ⟨c (apex (idx 0)), mem_range_self _, rfl⟩, fun hh ↦ hxR hh.1⟩
  obtain ⟨ℱ, hℱ, hfin, hsubℱ⟩ := hcov _ hopen hcover
  obtain ⟨T, hTR, hTfin, hTcov⟩ := (Set.exists_subset_image_finite_and
    (f := fun y ↦ (R \ {y})ᶜ) (s := R) (p := fun u ↦ V ⊆ ⋃₀ u)).mp ⟨ℱ, hℱ, hfin, hsubℱ⟩
  have hRT : R ⊆ T := by
    intro r hr
    obtain ⟨_, ⟨y, hyT, rfl⟩, hry⟩ := hTcov (hsub hr)
    by_contra hrT
    exact hry ⟨hr, fun h ↦ hrT (h ▸ hyT)⟩
  exact infinite_range_of_injective hinj (hTfin.subset hRT)

theorem not_prespectralSpace : ¬PrespectralSpace SequentialBridgeTree := by
  intro h
  obtain ⟨K, ⟨hKo, hKc⟩, hxK, -⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open (mem_univ (apex (idx 0))) isOpen_univ
  exact not_isCompact_mem_nhds_apex _ hKc (hKo.mem_nhds hxK)

theorem not_preirreducibleSpace : ¬PreirreducibleSpace SequentialBridgeTree := by
  intro h
  have h0 : (branch (idx 0)).Nonempty := ⟨child (apex (idx 0)) (badOf ∅), rfl, fun h ↦ by cases h⟩
  have h1 : (branch (idx 1)).Nonempty := ⟨child (apex (idx 1)) (badOf ∅), rfl, fun h ↦ by cases h⟩
  obtain ⟨x, -, hx0, hx1⟩ := h.isPreirreducible_univ _ _ (isOpen_branch _) (isOpen_branch _)
    (by simpa using h0) (by simpa using h1)
  exact absurd (hx0.1.symm.trans hx1.1) (idx_injective.ne (by norm_num))

theorem not_extremallyDisconnected : ¬ExtremallyDisconnected SequentialBridgeTree := by
  intro h
  have hcl := h.open_closure _ (isOpen_branch (idx 0))
  have hmem : apex (idx 0) ∈ closure (branch (idx 0)) := by
    rw [mem_closure_iff]
    intro V hV hxV
    obtain ⟨z, hz⟩ := exists_child_mem_open hV hxV
    exact ⟨_, hz, rfl, fun h ↦ by cases h⟩
  obtain ⟨z, hz⟩ := exists_child_mem_nhds_apex (hcl.mem_nhds hmem) (apex (idx 1))
  have hd : Disjoint (branch (idx 0)) (branch (idx 1)) := by
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    exact idx_injective.ne (by norm_num) (hx.1.symm.trans hx'.1)
  have hz' : child (apex (idx 1)) z ∈ branch (idx 1) := ⟨rfl, fun h ↦ by cases h⟩
  exact (hd.closure_left (isOpen_branch _)).le_bot ⟨hz, hz'⟩ |>.elim


/-- Every nonempty open set contains an infinite closed discrete set, the successive
descendants along a chain of vertices of the set. -/
theorem exists_infinite_closed_discrete {W : Set SequentialBridgeTree} (hW : IsOpen W)
    (hne : W.Nonempty) : ∃ R ⊆ W, R.Infinite ∧
      ∀ w, {z : {x : Cube // Bad x} | child w z ∈ R}.Subsingleton := by
  obtain ⟨x, hx⟩ := hne
  choose f hf using fun v : W ↦ exists_child_mem_open hW v.property
  let next (v : W) : W := ⟨child v.val (f v), hf v⟩
  let v (k : ℕ) : W := next^[k] ⟨x, hx⟩
  have hv (k : ℕ) : v (k + 1) = next (v k) := Function.iterate_succ_apply' _ _ _
  have hlev (k : ℕ) : level (v k).val = level x + k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [hv, show (next (v k)).val = child (v k).val (f (v k)) from rfl, level, ih]
      rfl
  have hlinj : Function.Injective fun k ↦ (v k).val := by
    intro a b h
    have ha := hlev a
    have hb := hlev b
    have h' : (v a).val = (v b).val := h
    rw [h'] at ha
    omega
  refine ⟨range fun k ↦ (v (k + 1)).val, ?_, ?_, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact (v (k + 1)).property
  · refine infinite_range_of_injective fun a b h ↦ ?_
    have := hlinj h
    omega
  · rintro w t ⟨a, ha⟩ t' ⟨b, hb⟩
    change (v (a + 1)).val = child w t at ha
    change (v (b + 1)).val = child w t' at hb
    rw [hv a, show (next (v a)).val = child (v a).val (f (v a)) from rfl] at ha
    rw [hv b, show (next (v b)).val = child (v b).val (f (v b)) from rfl] at hb
    obtain ⟨h1, h2⟩ := child.inj ha
    obtain ⟨h3, h4⟩ := child.inj hb
    obtain rfl : a = b := hlinj (h1.trans h3.symm)
    exact h2.symm.trans h4

theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace SequentialBridgeTree := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hne
  obtain ⟨R, hRW, hRinf, hR⟩ := exists_infinite_closed_discrete (isOpen_interior (s := K))
    (ne_empty_iff_nonempty.mp hne)
  have hcomp : IsCompact R := hK.of_isClosed_subset (isClosed_of_oneChild hR)
    (hRW.trans interior_subset)
  exact hRinf (hcomp.finite (isDiscrete_of_oneChild hR))


/-! ### Cardinality -/

open scoped Cardinal

theorem continuum_lt_card_cube : 𝔠 < #Cube := by
  have h1 : #Cube = 2 ^ #(Set I) := by
    rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool]
  have h2 : 𝔠 ≤ #(Set I) := by
    rw [Cardinal.mk_set, ← Cardinal.two_power_aleph0]
    exact Cardinal.power_le_power_left two_ne_zero (Cardinal.aleph0_le_mk I)
  rw [h1]
  exact h2.trans_lt (Cardinal.cantor _)

theorem continuum_lt_card_bad : 𝔠 < #{x : Cube // Bad x} := by
  by_contra hle
  push Not at hle
  let i₀ := idx 0
  let e : Cube → {x : Cube // Bad x} × Bool × Bool :=
    fun x ↦ (⟨shift i₀ x, shift_bad _ _⟩, x {i₀}, x {i₀}ᶜ)
  have he : Function.Injective e := by
    intro x y h
    simp only [e, Prod.mk.injEq, Subtype.mk.injEq] at h
    obtain ⟨h1, h2, h3⟩ := h
    funext A
    by_cases hA : A = {i₀}
    · rw [hA]; exact h2
    by_cases hA' : A = {i₀}ᶜ
    · rw [hA']; exact h3
    have := congrFun h1 A
    simpa [shift, hA, hA'] using this
  have h4 : #Cube ≤ #({x : Cube // Bad x} × Bool × Bool) := Cardinal.mk_le_of_injective he
  rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_bool] at h4
  have h5 : #{x : Cube // Bad x} * (2 * 2) ≤ 𝔠 := by
    have hc : 𝔠 * (2 * 2) ≤ 𝔠 := by
      have : (2 : Cardinal) * 2 < 𝔠 := by
        calc (2 : Cardinal) * 2 = 4 := by norm_num
          _ < ℵ₀ := Cardinal.natCast_lt_aleph0 (n := 4)
          _ ≤ 𝔠 := Cardinal.aleph0_le_continuum
      exact (Cardinal.mul_eq_left Cardinal.aleph0_le_continuum this.le (by norm_num)).le
    exact (mul_le_mul_left hle _).trans hc
  exact absurd (continuum_lt_card_cube.trans_le (h4.trans h5)) (lt_irrefl _)

theorem continuum_lt_card : 𝔠 < #SequentialBridgeTree := by
  refine continuum_lt_card_bad.trans_le (Cardinal.mk_le_of_injective
    (f := fun z : {x : Cube // Bad x} ↦ child (apex (idx 0)) z) ?_)
  intro a b h
  exact (child.inj h).2

theorem not_card_eq_continuum : ¬#SequentialBridgeTree = 𝔠 :=
  continuum_lt_card.ne'

theorem not_card_lt_continuum : ¬#SequentialBridgeTree < 𝔠 :=
  not_lt.mpr continuum_lt_card.le

end TopologyByExample.SequentialBridgeTree

end
