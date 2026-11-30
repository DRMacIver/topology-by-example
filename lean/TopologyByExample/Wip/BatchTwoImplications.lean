/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Seven implications between properties of spaces

This file proves seven implications between properties of topological spaces. No separation axiom
is assumed anywhere unless it is stated.

## Main statements

* `TopologyByExample.locallyPathConnectedSpace_of_exists_linearOrder`: a path connected linearly
  orderable space is locally path connected.
* `TopologyByExample.seqCompactSpace_of_compactSpace_of_countable`: a countable compact space is
  sequentially compact.
* `TopologyByExample.locallyConnectedSpace_of_exists_linearOrder`: a connected linearly orderable
  space is locally connected.
* `TopologyByExample.isCompletelyMetrizableSpace_of_almostDiscreteSpace`: a first countable almost
  discrete T₁ space is completely metrizable.
* `TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology`: a second countable
  Alexandrov T₀ space is countable.
* `TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace`: a
  completely normal hyperconnected space is hereditarily connected.
* `TopologyByExample.extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace`: an
  almost discrete space that is not semiregular is extremally disconnected.

## Implementation notes

In a linear order with its order topology, an order-connected set containing two points `a ≤ b`
contains the range of the clamp `x ↦ max a (min x b)`, a continuous map onto `[a, b]`; so in a
(path) connected order topology every order-connected set is (path) connected, and the
order-connected components of neighbourhoods form a neighbourhood basis.

The countable compact case uses no subsequence extraction beyond one step: if no subsequence
converged, a nested sequence of infinite index sets would yield an open cover with no finite
subcover.

An almost discrete first countable T₁ space is completely metrizable because it is a closed
subspace of a countable product of discrete spaces.

## Tags

linearly orderable, locally connected, sequentially compact, completely metrizable, Alexandrov,
almost discrete, hereditarily connected, extremally disconnected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Linearly orderable spaces -/

section Order

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- In a linear order with its order topology, the clamp `x ↦ max a (min x b)` is continuous. -/
theorem continuous_max_min (a b : α) : Continuous fun x : α ↦ max a (min x b) :=
  continuous_const.max (continuous_id.min continuous_const)

omit [TopologicalSpace α] [OrderTopology α] in
/-- For `a ≤ b`, the clamp `x ↦ max a (min x b)` takes the values `a` and `b`, and every value it
takes lies in any order-connected set containing `a` and `b`. -/
theorem range_max_min_subset {s : Set α} (hs : s.OrdConnected) {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (hab : a ≤ b) :
    a ∈ range (fun x : α ↦ max a (min x b)) ∧ b ∈ range (fun x : α ↦ max a (min x b)) ∧
      range (fun x : α ↦ max a (min x b)) ⊆ s := by
  refine ⟨⟨a, by simp [hab]⟩, ⟨b, by simp [hab]⟩, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact hs.out ha hb ⟨le_max_left _ _, max_le hab (min_le_right _ _)⟩

/-- In a preconnected linear order with its order topology, every order-connected set is
preconnected. -/
theorem OrdConnected.isPreconnected_of_preconnectedSpace [PreconnectedSpace α] {s : Set α}
    (hs : s.OrdConnected) : IsPreconnected s := by
  refine isPreconnected_of_forall_pair fun a ha b hb ↦ ?_
  rcases le_total a b with hab | hba
  · obtain ⟨h₁, h₂, h₃⟩ := range_max_min_subset hs ha hb hab
    exact ⟨_, h₃, h₁, h₂, isPreconnected_range (continuous_max_min a b)⟩
  · obtain ⟨h₁, h₂, h₃⟩ := range_max_min_subset hs hb ha hba
    exact ⟨_, h₃, h₂, h₁, isPreconnected_range (continuous_max_min b a)⟩

/-- In a path preconnected linear order with its order topology, every nonempty order-connected
set is path connected. -/
theorem OrdConnected.isPathConnected_of_pathPreconnectedSpace [PathPreconnectedSpace α]
    {s : Set α} (hs : s.OrdConnected) (hne : s.Nonempty) : IsPathConnected s := by
  have : Nonempty α := hne.to_subtype.map Subtype.val
  have := PathPreconnectedSpace.pathConnectedSpace (X := α)
  refine isPathConnected_iff.2 ⟨hne, fun a ha b hb ↦ ?_⟩
  rcases le_total a b with hab | hba
  · obtain ⟨h₁, h₂, h₃⟩ := range_max_min_subset hs ha hb hab
    exact ((isPathConnected_range (continuous_max_min a b)).joinedIn a h₁ b h₂).mono h₃
  · obtain ⟨h₁, h₂, h₃⟩ := range_max_min_subset hs hb ha hba
    exact (((isPathConnected_range (continuous_max_min b a)).joinedIn b h₁ a h₂).mono h₃).symm

/-- In a linear order with its order topology, the order-connected components at `x` of the
neighbourhoods of `x` form a basis of the neighbourhoods of `x`. -/
theorem hasBasis_nhds_ordConnectedComponent (x : α) :
    (𝓝 x).HasBasis (fun s : Set α ↦ s ∈ 𝓝 x) fun s ↦ ordConnectedComponent s x :=
  ⟨fun t ↦ ⟨fun ht ↦ ⟨t, ht, ordConnectedComponent_subset⟩,
    fun ⟨_, hs, hst⟩ ↦ mem_of_superset (ordConnectedComponent_mem_nhds.2 hs) hst⟩⟩

/-- A path preconnected linear order with its order topology is locally path connected. -/
theorem locallyPathConnectedSpace_of_orderTopology_of_pathPreconnectedSpace
    [PathPreconnectedSpace α] : LocallyPathConnectedSpace α :=
  .of_bases hasBasis_nhds_ordConnectedComponent fun x _ hs ↦
    OrdConnected.isPathConnected_of_pathPreconnectedSpace inferInstance
      ⟨x, self_mem_ordConnectedComponent.2 (mem_of_mem_nhds hs)⟩

/-- A preconnected linear order with its order topology is locally connected. -/
theorem locallyConnectedSpace_of_orderTopology_of_preconnectedSpace [PreconnectedSpace α] :
    LocallyConnectedSpace α :=
  locallyConnectedSpace_iff_connected_subsets.2 fun x _ hU ↦
    ⟨ordConnectedComponent _ x, ordConnectedComponent_mem_nhds.2 hU,
      OrdConnected.isPreconnected_of_preconnectedSpace inferInstance,
      ordConnectedComponent_subset⟩

end Order

/-- A path connected linearly orderable space is locally path connected. -/
theorem locallyPathConnectedSpace_of_exists_linearOrder
    (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) [PathPreconnectedSpace X] :
    LocallyPathConnectedSpace X := by
  obtain ⟨o, h⟩ := h
  exact locallyPathConnectedSpace_of_orderTopology_of_pathPreconnectedSpace

/-- A connected linearly orderable space is locally connected. -/
theorem locallyConnectedSpace_of_exists_linearOrder
    (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) [PreconnectedSpace X] :
    LocallyConnectedSpace X := by
  obtain ⟨o, h⟩ := h
  exact locallyConnectedSpace_of_orderTopology_of_preconnectedSpace

/-! ### Countable compact spaces -/

/-- If, for every open set `U` containing `a`, only finitely many indices `n` in an infinite set
`s` have `x n ∉ U`, then some subsequence of `x` converges to `a`. -/
theorem exists_strictMono_tendsto_of_finite {x : ℕ → X} {a : X} {s : Set ℕ} (hs : s.Infinite)
    (h : ∀ U, IsOpen U → a ∈ U → {n | n ∈ s ∧ x n ∉ U}.Finite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a) := by
  obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hs)
  refine ⟨φ, hφ, (nhds_basis_opens a).tendsto_right_iff.2 fun U ⟨haU, hU⟩ ↦ ?_⟩
  have hfin : ∀ᶠ n in atTop, n ∉ {n | n ∈ s ∧ x n ∉ U} := by
    rw [← Nat.cofinite_eq_atTop]
    exact (h U hU haU).compl_mem_cofinite
  filter_upwards [hφ.tendsto_atTop.eventually hfin] with n hn
  by_contra hxn
  exact hn ⟨hφs n, hxn⟩

/-- A countable compact space is sequentially compact. No separation axiom is assumed. -/
theorem seqCompactSpace_of_compactSpace_of_countable [CompactSpace X] [Countable X] :
    SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have : Nonempty X := ⟨x 0⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  -- For every point `a` and every infinite set of indices, some open set containing `a` misses
  -- infinitely many of the terms with those indices.
  have step : ∀ (a : X) (s : Set ℕ), s.Infinite →
      ∃ U, IsOpen U ∧ a ∈ U ∧ {n | n ∈ s ∧ x n ∉ U}.Infinite := by
    intro a s hs
    by_contra hU
    push Not at hU
    obtain ⟨φ, hφ, hlim⟩ := exists_strictMono_tendsto_of_finite hs hU
    exact hcon a (mem_univ a) φ hφ hlim
  choose! U hUo hUa hUinf using step
  -- The nested infinite sets of indices.
  let S : ℕ → Set ℕ := fun k ↦
    Nat.rec (motive := fun _ ↦ Set ℕ) univ (fun k s ↦ {n | n ∈ s ∧ x n ∉ U (e k) s}) k
  have hSsucc : ∀ k, S (k + 1) = {n | n ∈ S k ∧ x n ∉ U (e k) (S k)} := fun _ ↦ rfl
  have hSinf : ∀ k, (S k).Infinite := by
    intro k
    induction k with
    | zero => exact infinite_univ
    | succ k ih => rw [hSsucc]; exact hUinf _ _ ih
  have hSanti : Antitone S :=
    antitone_nat_of_succ_le fun k ↦ by rw [hSsucc]; exact fun n hn ↦ hn.1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun k ↦ U (e k) (S k))
    (fun k ↦ hUo _ _ (hSinf k)) fun y _ ↦ by
      obtain ⟨k, rfl⟩ := he y
      exact mem_iUnion.2 ⟨k, hUa _ _ (hSinf k)⟩
  obtain ⟨n, hn⟩ := (hSinf (t.sup id + 1)).nonempty
  obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (ht (mem_univ (x n)))
  have hkn : n ∈ S (k + 1) :=
    hSanti (Nat.succ_le_succ (Finset.le_sup (f := id) hk)) hn
  rw [hSsucc] at hkn
  exact hkn.2 hxk

/-! ### Almost discrete spaces -/

/-- A first countable almost discrete T₁ space is completely metrizable: it is a closed subspace
of a countable product of discrete spaces. -/
theorem isCompletelyMetrizableSpace_of_almostDiscreteSpace [T1Space X] [FirstCountableTopology X]
    [AlmostDiscreteSpace X] : IsCompletelyMetrizableSpace X := by
  classical
  obtain ⟨p, -, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  obtain ⟨V, hV⟩ := (𝓝 p).exists_antitone_basis
  have hpV : ∀ k, p ∈ V k := fun k ↦ mem_of_mem_nhds (hV.mem k)
  -- Every point other than `p` lies outside some `V k`.
  have hout : ∀ y, y ≠ p → ∃ k, y ∉ V k := fun y hy ↦ by
    obtain ⟨k, -, hk⟩ := hV.toHasBasis.mem_iff.1 (isOpen_compl_singleton.mem_nhds hy.symm)
    exact ⟨k, fun hyk ↦ hk hyk rfl⟩
  let _ : TopologicalSpace (Option X) := ⊥
  have : DiscreteTopology (Option X) := ⟨rfl⟩
  let g : X → ℕ → Option X := fun y k ↦ if y ∈ V k then none else some y
  have hgp : g p = fun _ ↦ none := funext fun k ↦ by simp [g, hpV k]
  have hg_some : ∀ y z k, g y k = some z → y = z ∧ y ∉ V k := fun y z k h ↦ by
    by_cases hy : y ∈ V k
    · simp [g, hy] at h
    · simp only [g, hy] at h
      exact ⟨Option.some_injective _ h, hy⟩
  have hg_none : ∀ y k, g y k = none ↔ y ∈ V k := fun y k ↦ by
    by_cases hy : y ∈ V k <;> simp [g, hy]
  have hcont : Continuous g := by
    refine continuous_pi fun k ↦ continuous_iff_continuousAt.2 fun y ↦ ?_
    by_cases hy : y = p
    · rw [hy]
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [hV.mem k] with z hz
      rw [(hg_none p k).2 (hpV k), (hg_none z k).2 hz]
    · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure y).1 (hiso y hy)]
      exact tendsto_pure_nhds _ _
  have hinj : Function.Injective g := by
    have key : ∀ y z, y ≠ p → g y = g z → y = z := fun y z hy h ↦ by
      obtain ⟨k, hk⟩ := hout y hy
      have hyk : g y k = some y := by simp [g, hk]
      exact ((hg_some z y k (h ▸ hyk)).1).symm
    intro y z h
    by_cases hy : y = p
    · by_cases hz : z = p
      · rw [hy, hz]
      · exact (key z y hz h.symm).symm
    · exact key y z hy h
  have hclosed : IsClosedMap g := by
    intro C hC
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun w hw ↦ ?_)
    by_cases hw' : ∃ k y, w k = some y
    · obtain ⟨k, y, hk⟩ := hw'
      have h₀ : ({some y} : Set (Option X)) ∈ 𝓝 (w k) :=
        hk ▸ (isOpen_discrete {some y}).mem_nhds rfl
      have h₁ : {w' : ℕ → Option X | w' k = some y} ∈ 𝓝 w :=
        (continuous_apply k).continuousAt.preimage_mem_nhds h₀
      by_cases hyC : y ∈ C
      · have h₂ : w ≠ g y := fun hwy ↦ hw ⟨y, hyC, hwy.symm⟩
        filter_upwards [h₁, isOpen_compl_singleton.mem_nhds h₂] with w' hw'k hw'y
        rintro ⟨c, -, rfl⟩
        obtain ⟨rfl, -⟩ := hg_some c y k hw'k
        exact hw'y rfl
      · filter_upwards [h₁] with w' hw'k
        rintro ⟨c, hc, rfl⟩
        obtain ⟨rfl, -⟩ := hg_some c y k hw'k
        exact hyC hc
    · push Not at hw'
      have hwp : w = g p := by
        rw [hgp]
        funext k
        exact Option.eq_none_iff_forall_ne_some.2 (hw' k)
      have hpC : p ∉ C := fun hp ↦ hw ⟨p, hp, hwp.symm⟩
      obtain ⟨k, -, hk⟩ := hV.toHasBasis.mem_iff.1 (hC.isOpen_compl.mem_nhds hpC)
      have h₀ : ({none} : Set (Option X)) ∈ 𝓝 (w k) := by
        rw [hwp, hgp]
        exact (isOpen_discrete {none}).mem_nhds rfl
      have h₁ : {w' : ℕ → Option X | w' k = none} ∈ 𝓝 w :=
        (continuous_apply k).continuousAt.preimage_mem_nhds h₀
      filter_upwards [h₁] with w' hw'k
      rintro ⟨c, hc, rfl⟩
      exact hk ((hg_none c k).1 hw'k) hc
  exact (Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap hcont hinj
    hclosed).IsCompletelyMetrizableSpace

/-- An almost discrete space that is not semiregular is extremally disconnected. No separation
axiom is assumed; a T₁ almost discrete space is always semiregular. -/
theorem extremallyDisconnected_of_almostDiscreteSpace_of_not_semiregularSpace
    [AlmostDiscreteSpace X] (h : ¬SemiregularSpace X) : ExtremallyDisconnected X := by
  obtain ⟨p, -, hiso⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  -- A set is open as soon as it is a neighbourhood of `p` when it contains `p`.
  have hopen : ∀ s : Set X, (p ∈ s → s ∈ 𝓝 p) → IsOpen s := fun s hs ↦
    isOpen_iff_mem_nhds.2 fun y hy ↦ by
      by_cases hyp : y = p
      · rw [hyp] at hy ⊢
        exact hs hy
      · exact mem_of_superset ((hiso y hyp).mem_nhds rfl) (singleton_subset_iff.2 hy)
  -- Taking the closure of a set adds at most the point `p`.
  have hcl : ∀ s : Set X, closure s ⊆ insert p s := fun s y hy ↦ by
    by_cases hyp : y = p
    · exact .inl hyp
    · obtain ⟨z, hzy, hzs⟩ := mem_closure_iff.1 hy {y} (hiso y hyp) rfl
      rw [mem_singleton_iff.1 hzy] at hzs
      exact .inr hzs
  refine ⟨fun U hU ↦ ?_⟩
  by_contra hcU
  refine h ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun a u hau hu ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  by_cases hap : a = p
  · -- An open set containing `p` is closed, hence regular open.
    refine ⟨u, ?_, hau, subset_rfl⟩
    have hclu : closure u = u :=
      (subset_antisymm (fun y hy ↦ (hcl u hy).elim (fun hyp ↦ hyp ▸ hap ▸ hau) id)
        subset_closure)
    change interior (closure u) = u
    rw [hclu, hu.interior_eq]
  · -- The singleton of an isolated point is regular open, or else `closure U` would be open.
    refine ⟨{a}, ?_, rfl, singleton_subset_iff.2 hau⟩
    change interior (closure {a}) = {a}
    refine subset_antisymm (fun y hy ↦ ?_) (interior_maximal subset_closure (hiso a hap))
    rcases hcl {a} (interior_subset hy) with hyp | hya
    · exfalso
      refine hcU (hopen _ fun hpU ↦ ?_)
      have hW : interior (closure {a}) ∈ 𝓝 p := isOpen_interior.mem_nhds (hyp ▸ hy)
      obtain ⟨z, hzW, hzU⟩ := mem_closure_iff_nhds.1 hpU _ hW
      rcases hcl {a} (interior_subset hzW) with hzp | hza
      · exact mem_of_superset (hU.mem_nhds (hzp ▸ hzU)) subset_closure
      · refine mem_of_superset hW fun w hw ↦ ?_
        rcases hcl {a} (interior_subset hw) with hwp | hwa
        · exact hwp ▸ hpU
        · rw [mem_singleton_iff.1 hwa, ← mem_singleton_iff.1 hza]
          exact subset_closure hzU
    · exact hya

/-! ### Alexandrov spaces -/

/-- A second countable Alexandrov T₀ space is countable: the smallest neighbourhood of each point
belongs to every base, and distinct points have distinct smallest neighbourhoods. -/
theorem countable_of_alexandrovDiscrete_of_secondCountableTopology [T0Space X]
    [AlexandrovDiscrete X] [SecondCountableTopology X] : Countable X := by
  have hB := isBasis_countableBasis X
  have hmem : ∀ x : X, nhdsKer {x} ∈ countableBasis X := fun x ↦ by
    obtain ⟨b, hb, hxb, hbsub⟩ :=
      hB.exists_subset_of_mem_open (subset_nhdsKer (mem_singleton x)) isOpen_nhdsKer
    have hsub : nhdsKer {x} ⊆ b :=
      nhdsKer_singleton_subset_iff_mem_nhds.2 ((hB.isOpen hb).mem_nhds hxb)
    rwa [← subset_antisymm hbsub hsub]
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  refine Function.Injective.countable
    (f := fun x ↦ (⟨nhdsKer {x}, hmem x⟩ : countableBasis X)) fun x y hxy ↦ ?_
  have hker : nhdsKer {x} = nhdsKer {y} := congrArg Subtype.val hxy
  refine Inseparable.eq ?_
  change 𝓝 x = 𝓝 y
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton, hker]

/-! ### Hyperconnected spaces -/

/-- A completely normal hyperconnected space is hereditarily connected: two separated nonempty
sets would have disjoint nonempty open neighbourhoods. -/
theorem hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
    [PreirreducibleSpace X] [CompletelyNormalSpace X] : HereditarilyConnectedSpace X := by
  refine ⟨fun s u v hu hv _ hsu hsv ↦ ?_⟩
  by_contra hne
  have h₁ : Disjoint (closure (s ∩ u)) (s ∩ v) := by
    refine Set.disjoint_left.2 fun y hyc ⟨_, hyv⟩ ↦ ?_
    obtain ⟨z, hzv, hzs, hzu⟩ := mem_closure_iff.1 hyc v hv hyv
    exact hne ⟨z, hzs, hzu, hzv⟩
  have h₂ : Disjoint (s ∩ u) (closure (s ∩ v)) := by
    refine Set.disjoint_right.2 fun y hyc ⟨_, hyu⟩ ↦ ?_
    obtain ⟨z, hzu, hzs, hzv⟩ := mem_closure_iff.1 hyc u hu hyu
    exact hne ⟨z, hzs, hzu, hzv⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h₁ h₂)
  obtain ⟨y, hy⟩ := hsu
  obtain ⟨z, hz⟩ := hsv
  obtain ⟨w, -, hwU, hwV⟩ := PreirreducibleSpace.isPreirreducible_univ U V hU hV
    ⟨y, trivial, hAU hy⟩ ⟨z, trivial, hBV hz⟩
  exact Set.disjoint_left.1 hUV hwU hwV

end TopologyByExample
