/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.SetAccumulate
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.ArcExampleCoverage
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ScatteredSobriety
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.TinyBundle022

/-!
# `TopologyByExample.Theorems.TinyBundle028`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HyperconnectedSobriety
section _Consolidated_001

/-!
# Sobriety of hyperconnected T₁ spaces

The whole space, when nonempty, must have a generic point. The T₁ axiom
forces the space to consist of this point alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A hyperconnected sober T₁ space has at most one point. -/
theorem subsingleton_of_hyperconnected_t1_sober {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] [T1Space X] [SoberSpace X] : Subsingleton X := by
  rcases subsingleton_or_nontrivial X with h | h
  · exact h
  · exact (OpenProblems.Solutions.Sweep29BSober.not_soberSpace_of_preirreducibleSpace
      (X := X) inferInstance).elim

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.KatetovSequence
section _Consolidated_002

/-!
# Katětov's obstruction with a nondiscrete Fréchet–Urysohn factor

A nondiscrete Fréchet–Urysohn space has a sequence converging to a point that is
different from every term. Katětov's product theorem therefore applies whenever
one factor is not perfectly normal and the other is nondiscrete, Fréchet–Urysohn
and T₁. First countability gives an immediate specialization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A nondiscrete Fréchet–Urysohn space has a convergent sequence none of whose terms
equals its limit. -/
theorem exists_tendsto_ne_of_not_discreteTopology [FrechetUrysohnSpace Y]
    (hY : ¬DiscreteTopology Y) :
    ∃ (y : ℕ → Y) (y₀ : Y), Tendsto y atTop (𝓝 y₀) ∧ ∀ n, y n ≠ y₀ := by
  obtain ⟨y₀, hy₀⟩ : ∃ y₀ : Y, ¬IsOpen ({y₀} : Set Y) := by
    simpa only [discreteTopology_iff_isOpen_singleton, not_forall] using hY
  have hclosure : y₀ ∈ closure ({y₀}ᶜ : Set Y) := by
    rw [mem_closure_iff_nhdsWithin_neBot, neBot_iff]
    exact mt (isOpen_singleton_iff_punctured_nhds y₀).mpr hy₀
  obtain ⟨y, hy, hlim⟩ := mem_closure_iff_seq_limit.mp hclosure
  exact ⟨y, y₀, hlim, fun n ↦ hy n⟩

/-- A product is not completely normal if its first factor is not perfectly normal
and its second factor is a nondiscrete Fréchet–Urysohn T₁ space. -/
theorem not_completelyNormalSpace_prod_of_frechetUrysohn [T1Space Y]
    [FrechetUrysohnSpace Y] (hX : ¬PerfectlyNormalSpace X) (hY : ¬DiscreteTopology Y) :
    ¬CompletelyNormalSpace (X × Y) := by
  obtain ⟨y, y₀, hlim, hne⟩ := exists_tendsto_ne_of_not_discreteTopology hY
  exact not_completelyNormalSpace_prod hX hlim hne

/-- A product is not completely normal if its second factor is not perfectly normal
and its first factor is a nondiscrete Fréchet–Urysohn T₁ space. -/
theorem not_completelyNormalSpace_prod_of_frechetUrysohn_left [T1Space X]
    [FrechetUrysohnSpace X] (hY : ¬PerfectlyNormalSpace Y) (hX : ¬DiscreteTopology X) :
    ¬CompletelyNormalSpace (X × Y) := by
  intro h
  have : CompletelyNormalSpace (Y × X) :=
    (Homeomorph.prodComm Y X).isInducing.completelyNormalSpace
  exact not_completelyNormalSpace_prod_of_frechetUrysohn hY hX inferInstance

/-- A product is not completely normal if its first factor is not perfectly normal
and its second factor is a nondiscrete first-countable T₁ space. -/
theorem not_completelyNormalSpace_prod_of_firstCountable [T1Space Y]
    [FirstCountableTopology Y] (hX : ¬PerfectlyNormalSpace X) (hY : ¬DiscreteTopology Y) :
    ¬CompletelyNormalSpace (X × Y) :=
  not_completelyNormalSpace_prod_of_frechetUrysohn hX hY

/-- A product is not completely normal if its second factor is not perfectly normal
and its first factor is a nondiscrete first-countable T₁ space. -/
theorem not_completelyNormalSpace_prod_of_firstCountable_left [T1Space X]
    [FirstCountableTopology X] (hY : ¬PerfectlyNormalSpace Y) (hX : ¬DiscreteTopology X) :
    ¬CompletelyNormalSpace (X × Y) :=
  not_completelyNormalSpace_prod_of_frechetUrysohn_left hY hX

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LocalArcBasics
section _Consolidated_003

/-!
# Local arcs in open subspaces and disjoint sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Local arc connectedness pulls back along an open embedding. -/
theorem locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding
    [LocallyInjectivelyPathConnectedSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) : LocallyInjectivelyPathConnectedSpace X := by
  constructor
  intro x U hU hx
  obtain ⟨V, hVo, hxV, hVU, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open (f x) (f '' U)
    (hf.isOpenMap U hU) (mem_image_of_mem f hx)
  have hr : V ⊆ range f := hVU.trans (image_subset_range _ _)
  have he : f '' (f ⁻¹' V) = V := image_preimage_eq_of_subset hr
  let e := (hf.isEmbedding.homeomorphImage (f ⁻¹' V)).trans (Homeomorph.setCongr he)
  refine ⟨f ⁻¹' V, hVo.preimage hf.continuous, hxV, ?_,
    (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr hArc⟩
  intro y hy
  obtain ⟨z, hz, hzy⟩ := hVU hy
  exact hf.injective hzy ▸ hz

/-- An open embedding carries local arc-connected neighborhoods into the ambient space. -/
theorem exists_open_arc_of_isOpenEmbedding [LocallyInjectivelyPathConnectedSpace X] {f : X → Y}
    (hf : IsOpenEmbedding f) (x : X) {U : Set Y} (hU : IsOpen U) (hx : f x ∈ U) :
    ∃ V : Set Y, IsOpen V ∧ f x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V := by
  obtain ⟨W, ho, hw, hs, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x (f ⁻¹' U)
    (hU.preimage hf.continuous) hx
  exact ⟨f '' W, hf.isOpenMap W ho, mem_image_of_mem f hw, image_subset_iff.mpr hs,
    (Homeomorph.injectivelyPathConnectedSpace_iff (hf.isEmbedding.homeomorphImage W)).mp hArc⟩

/-- A disjoint sum of locally arc-connected spaces is locally arc connected. -/
instance (priority := 100) locallyInjectivelyPathConnectedSpace_sum
    [LocallyInjectivelyPathConnectedSpace X] [LocallyInjectivelyPathConnectedSpace Y] :
    LocallyInjectivelyPathConnectedSpace (X ⊕ Y) := by
  constructor
  intro x U hU hx
  cases x with
  | inl x => exact exists_open_arc_of_isOpenEmbedding IsOpenEmbedding.inl x hU hx
  | inr y => exact exists_open_arc_of_isOpenEmbedding IsOpenEmbedding.inr y hU hx

/-- A disjoint sum is locally arc connected exactly when both summands are. -/
theorem locallyInjectivelyPathConnectedSpace_sum_iff :
    LocallyInjectivelyPathConnectedSpace (X ⊕ Y) ↔ LocallyInjectivelyPathConnectedSpace X ∧
        LocallyInjectivelyPathConnectedSpace Y :=
  ⟨fun _ ↦ ⟨locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding (IsOpenEmbedding.inl (X := X) (Y
      := Y)),
    locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding (IsOpenEmbedding.inr (X := X) (Y
        := Y))⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- An indiscrete locally arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_of_indiscrete_of_locallyInjectivelyPathConnectedSpace
    [IndiscreteTopology X]
        [LocallyInjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  constructor
  intro x y hxy
  obtain ⟨V, hVo, hxV, _, hArc⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x univ isOpen_univ (mem_univ x)
  have he : V = univ := ((IndiscreteTopology.isOpen_iff V).mp hVo).resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨x, hxV⟩)
  subst V
  let := (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ X)).mp hArc
  exact InjectivelyPathConnectedSpace.exists_injective_path x y hxy

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OrderCountablyMetacompact
section _Consolidated_004

/-!
# Linearly ordered spaces are countably metacompact

A space is countably metacompact as soon as every increasing sequence of open sets `G n` covering
it can be shrunk to closed sets `C n ⊆ G n` that still cover it. A linearly ordered space has this
property, so it is countably metacompact and, being normal, countably paracompact.

For the shrinking, call two points equivalent if the interval between them lies in some `G n`.
The classes are open and convex, so they form a partition into clopen sets. Choose a point `p` in
each class. For each `m`, the set of points `y` of the class such that the interval from `p` to `y`
lies in `G m` is convex, so its closure adds at most a supremum and an infimum, and lies in some
later `G n`. The set `C n` collects, over all classes, those of these closures with `m ≤ n` that
lie in `G n`. It is closed because inside each class it is a finite union of closed sets.

## Main statements

* `TopologyByExample.countablyMetacompactSpace_of_exists_closed_shrinking`: the shrinking
  criterion for countable metacompactness.
* `TopologyByExample.isLUB_or_isGLB_of_mem_closure_of_notMem`: a point of the closure of an
  order-connected set that is not in the set is its supremum or its infimum.
* `TopologyByExample.exists_closed_shrinking_of_orderTopology`: increasing countable open covers
  of a linearly ordered space have closed shrinkings.
* `TopologyByExample.OrderTopology.countablyMetacompactSpace`: a linearly ordered space is
  countably metacompact.
* `TopologyByExample.OrderTopology.countablyParacompactSpace`: a linearly ordered space is
  countably paracompact.

## Tags

linearly ordered space, order topology, countably metacompact, countably paracompact

This file was written by Claude (Anthropic's AI model) and extended by Codex (OpenAI's AI
model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Interval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space in which every increasing sequence of open sets covering the space can be shrunk to a
sequence of closed sets covering the space is countably metacompact. -/
theorem countablyMetacompactSpace_of_exists_closed_shrinking
    (h : ∀ G : ℕ → Set X, Monotone G → (∀ n, IsOpen (G n)) → ⋃ n, G n = univ →
      ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ) :
    CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, by simp, hU, fun x ↦ toFinite _, by simp⟩
  obtain ⟨f, rfl⟩ := hUc.exists_eq_range hne
  have hfo : ∀ n, IsOpen (f n) := fun n ↦ hUo _ (mem_range_self n)
  have hfu : ⋃ n, f n = univ := by rwa [sUnion_range] at hU
  obtain ⟨C, hCc, hCG, hCu⟩ := h (accumulate f) monotone_accumulate
    (fun n ↦ by
      rw [accumulate_def]
      exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hfo k) (by rw [iUnion_accumulate, hfu])
  let E (n : ℕ) : Set X := ⋃ k ∈ Iio n, C k
  have hE (n : ℕ) : IsClosed (E n) := (finite_Iio n).isClosed_biUnion fun k _ ↦ hCc k
  let v (n : ℕ) : Set X := f n \ E n
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (hfo n).sdiff (hE n)
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : ∃ n, x ∈ f n := mem_iUnion.1 (hfu.symm ▸ mem_univ x)
    refine mem_sUnion.2 ⟨v (Nat.find hx), mem_range_self _, Nat.find_spec hx, fun he ↦ ?_⟩
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 he
    obtain ⟨j, hj, hxj⟩ := mem_accumulate.1 (hCG k hxk)
    exact Nat.find_min hx (lt_of_le_of_lt hj hk) hxj
  · intro x
    obtain ⟨m, hxm⟩ := mem_iUnion.1 (hCu.symm ▸ mem_univ x)
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic m).image v).subset
    rintro _ ⟨⟨w, n, rfl⟩, hxw, rfl⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hn
    exact hxw.2 (mem_iUnion₂.2 ⟨m, mem_Iio.2 (not_le.1 hn), hxm⟩)
  · rintro _ ⟨n, rfl⟩
    exact ⟨f n, mem_range_self n, sdiff_subset⟩

section Order

variable [LinearOrder X]

section Convex

variable [ClosedIicTopology X] [ClosedIciTopology X]

/-- With open rays, a point of the closure of an order-connected set that does not
belong to the set is its supremum or its infimum. -/
theorem isLUB_or_isGLB_of_mem_closure_of_notMem {S : Set X} [hS : OrdConnected S] {w : X}
    (hw : w ∈ closure S) (hwS : w ∉ S) : IsLUB S w ∨ IsGLB S w := by
  by_cases hup : ∀ s ∈ S, s ≤ w
  · refine Or.inl ⟨hup, fun u hu ↦ ?_⟩
    by_contra hlt
    obtain ⟨s, hsu, hsS⟩ := mem_closure_iff.1 hw (Ioi u) isOpen_Ioi (lt_of_not_ge hlt)
    exact (hu hsS).not_gt hsu
  · push Not at hup
    obtain ⟨s₀, hs₀, hws₀⟩ := hup
    have hlow : ∀ s ∈ S, w ≤ s := fun s hs ↦ by
      by_contra hlt
      exact hwS (hS.out hs hs₀ ⟨(lt_of_not_ge hlt).le, hws₀.le⟩)
    refine Or.inr ⟨hlow, fun u hu ↦ ?_⟩
    by_contra hlt
    obtain ⟨s, hsu, hsS⟩ := mem_closure_iff.1 hw (Iio u) isOpen_Iio (lt_of_not_ge hlt)
    exact (hu hsS).not_gt hsu

/-- With open rays and an increasing sequence of sets covering the space, the closure of an
order-connected subset of one of them is contained in a later one. -/
theorem exists_closure_subset_of_ordConnected {G : ℕ → Set X} (hG : Monotone G)
    (hGu : ⋃ n, G n = univ) {S : Set X} [OrdConnected S] {m : ℕ} (hS : S ⊆ G m) :
    ∃ n, closure S ⊆ G n := by
  have key : ∀ P : X → Prop, (∀ a b, P a → P b → a = b) → ∃ n, ∀ w, P w → w ∈ G n := by
    intro P hP
    by_cases h : ∃ w, P w
    · obtain ⟨w, hw⟩ := h
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ w)
      exact ⟨n, fun w' hw' ↦ hP w w' hw hw' ▸ hn⟩
    · exact ⟨0, fun w hw ↦ (h ⟨w, hw⟩).elim⟩
  obtain ⟨n₁, h₁⟩ := key (IsLUB S) fun _ _ ha hb ↦ ha.unique hb
  obtain ⟨n₂, h₂⟩ := key (IsGLB S) fun _ _ ha hb ↦ ha.unique hb
  refine ⟨max m (max n₁ n₂), fun w hw ↦ ?_⟩
  by_cases hwS : w ∈ S
  · exact hG (le_max_left _ _) (hS hwS)
  · rcases isLUB_or_isGLB_of_mem_closure_of_notMem hw hwS with h | h
    · exact hG ((le_max_left _ _).trans (le_max_right _ _)) (h₁ w h)
    · exact hG ((le_max_right _ _).trans (le_max_right _ _)) (h₂ w h)

/-- Open rays and a convex neighbourhood basis suffice for closed shrinkings. -/
theorem exists_closed_shrinking_of_convex_basis
    (hb : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (G : ℕ → Set X) (hG : Monotone G)
    (hGo : ∀ n, IsOpen (G n)) (hGu : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  -- Two points are equivalent if the interval between them lies in some `G n`.
  let r : Setoid X :=
    { r := fun x y ↦ ∃ n, [[x, y]] ⊆ G n
      iseqv :=
        { refl := fun x ↦ by
            obtain ⟨n, hn⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ x)
            exact ⟨n, by simpa using hn⟩
          symm := fun ⟨n, hn⟩ ↦ ⟨n, by rwa [uIcc_comm]⟩
          trans := fun ⟨n, hn⟩ ⟨m, hm⟩ ↦ ⟨max n m, uIcc_subset_uIcc_union_uIcc.trans
            (union_subset (hn.trans (hG (le_max_left _ _)))
              (hm.trans (hG (le_max_right _ _))))⟩ } }
  -- A representative of each class.
  let p : X → X := fun x ↦ (Quotient.mk r x).out
  have hp : ∀ x, ∃ n, [[p x, x]] ⊆ G n := fun x ↦ Quotient.mk_out (s := r) x
  have hp_eq : ∀ x y, (∃ n, [[x, y]] ⊆ G n) → p x = p y := fun x y h ↦
    congrArg Quotient.out (Quotient.sound (s := r) h)
  let T (m : ℕ) (q : X) : Set X := closure (ordConnectedComponent (G m) q)
  refine ⟨fun n ↦ {z | ∃ m ≤ n, z ∈ T m (p z) ∧ T m (p z) ⊆ G n}, fun n ↦ ?_, ?_, ?_⟩
  · -- Near `z` the set is a finite union of closed sets, because the class of `z` is open.
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hGu.symm ▸ mem_univ z)
    obtain ⟨V, hv, hc, hsub⟩ := hb z _ ((hGo k).mem_nhds hk)
    have hN : ordConnectedComponent (G k) z ∈ 𝓝 z := mem_of_superset hv fun y hy ↦
      mem_ordConnectedComponent.mpr ((hc.uIcc_subset (mem_of_mem_nhds hv) hy).trans hsub)
    let F : Set X := ⋃ m ∈ {m | m ≤ n ∧ T m (p z) ⊆ G n}, T m (p z)
    have hfin : {m | m ≤ n ∧ T m (p z) ⊆ G n}.Finite := (finite_Iic n).subset fun m hm ↦ hm.1
    have hF : IsClosed F := hfin.isClosed_biUnion fun m _ ↦ isClosed_closure
    have hzF : z ∈ F := by
      refine hF.closure_subset (mem_closure_iff_nhds.2 fun t ht ↦ ?_)
      obtain ⟨y, ⟨hyt, hyN⟩, m, hmn, hym, hmG⟩ :=
        mem_closure_iff_nhds.1 hz _ (inter_mem ht hN)
      have hpy : p y = p z := (hp_eq z y ⟨k, mem_ordConnectedComponent.1 hyN⟩).symm
      rw [hpy] at hym hmG
      exact ⟨y, hyt, mem_iUnion₂.2 ⟨m, ⟨hmn, hmG⟩, hym⟩⟩
    obtain ⟨m, ⟨hmn, hmG⟩, hzm⟩ := mem_iUnion₂.1 hzF
    exact ⟨m, hmn, hzm, hmG⟩
  · rintro n z ⟨m, -, hzm, hmG⟩
    exact hmG hzm
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨m, hm⟩ := hp z
    obtain ⟨n, hn⟩ := exists_closure_subset_of_ordConnected hG hGu
      (S := ordConnectedComponent (G m) (p z)) (m := m) ordConnectedComponent_subset
    exact mem_iUnion.2 ⟨max m n, m, le_max_left _ _,
      subset_closure (mem_ordConnectedComponent.2 hm), hn.trans (hG (le_max_right _ _))⟩

end Convex

variable [OrderTopology X]

/-- In a linearly ordered space, every increasing sequence of open sets covering the space can be
shrunk to a sequence of closed sets covering the space. -/
theorem exists_closed_shrinking_of_orderTopology (G : ℕ → Set X) (hG : Monotone G)
    (hGo : ∀ n, IsOpen (G n)) (hGu : ⋃ n, G n = univ) :
    ∃ C : ℕ → Set X, (∀ n, IsClosed (C n)) ∧ (∀ n, C n ⊆ G n) ∧ ⋃ n, C n = univ := by
  refine exists_closed_shrinking_of_convex_basis ?_ G hG hGo hGu
  intro x U hu
  exact ⟨_, ordConnectedComponent_mem_nhds.2 hu, inferInstance, ordConnectedComponent_subset⟩

/-- A linearly ordered space with the order topology is countably metacompact. -/
instance (priority := 100) OrderTopology.countablyMetacompactSpace :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_exists_closed_shrinking exists_closed_shrinking_of_orderTopology

/-- A linearly ordered space with the order topology is countably paracompact. -/
instance (priority := 100) OrderTopology.countablyParacompactSpace :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_normal_countablyMetacompact

end Order

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PathlessConeRegular
section _Consolidated_005

/-!
# Complete regularity of the pathless cone

A cylinder separator is combined with a height cutoff which is constantly one
near bottom. The resulting function extends continuously over the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.PathlessCone

variable {X : Type*} [TopologicalSpace X]

/-- Extend an interval-valued cylinder function by the value one at the apex. -/
def extendOne (f : X × PathlessConeHeight → unitInterval) : PathlessCone X → unitInterval
  | none => 1
  | some p => f p

/-- A cylinder function constantly one on an initial strip extends continuously. -/
theorem continuous_extendOne {f : X × PathlessConeHeight → unitInterval} (hf : Continuous f)
    {ε : LexicographicHilbertCube} (hε : ⊥ < ε)
    (he : ∀ p, p.2.val < ε → f p = 1) : Continuous (extendOne f) := by
  rw [continuous_def]
  intro U hU
  apply (isOpen_iff _).mpr
  refine ⟨hU.preimage hf, fun ha ↦ ⟨ε, hε, fun p hp ↦ ?_⟩⟩
  change f p ∈ U
  rw [he p hp]
  exact ha

instance [CompletelyRegularSpace X] : CompletelyRegularSpace (PathlessCone X) := by
  rw [completelyRegularSpace_iff_isOpen]
  intro z U hU hz
  cases z with
  | none =>
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset (hU.mem_nhds hz)
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      (⊥ : LexicographicHilbertCube) (Ici ε) isClosed_Ici (not_le.mpr hε)
    refine ⟨g ∘ height, hg.comp continuous_height, hg0, ?_⟩
    intro z hzu
    apply hg1
    change ε ≤ height z
    exact le_of_not_gt fun h ↦ hzu (hεU h)
  | some p =>
    obtain ⟨f, hf, hf0, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen
      p (of ⁻¹' U) ((isOpen_iff U).mp hU).1 hz
    obtain ⟨a, ha, hap⟩ := exists_between (show ⊥ < p.2.val from p.2.property)
    obtain ⟨g, hg, hg0, hg1⟩ := CompletelyRegularSpace.completely_regular
      p.2.val (Iic a) isClosed_Iic (not_le.mpr hap)
    let F : X × PathlessConeHeight → unitInterval := fun q ↦ max (f q) (g q.2.val)
    have hF : Continuous F := hf.max (hg.comp (continuous_subtypeVal.comp continuous_snd))
    have hF1 (q : X × PathlessConeHeight) (hq : q.2.val < a) : F q = 1 := by
      change max (f q) (g q.2.val) = 1
      rw [hg1 hq.le]
      exact max_eq_right (unitInterval.le_one _)
    refine ⟨extendOne F, continuous_extendOne hF ha hF1, ?_, ?_⟩
    · change max (f p) (g p.2.val) = 0
      rw [hf0, hg0, max_self]
    · intro z hzU
      cases z with
      | none => rfl
      | some q =>
        change max (f q) (g q.2.val) = 1
        rw [hf1 hzU]
        exact max_eq_left (unitInterval.le_one _)

end TopologyByExample.PathlessCone
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PathlessConeConnected
section _Consolidated_006

/-!
# Connectedness and paths in the pathless cone

Each fibre together with the apex is a continuous image of the connected
lexicographic cube. Height is constant along every path; when the base is also
totally path disconnected, all paths in the cone are constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.PathlessCone

variable {X : Type*}

/-- Parametrize a fibre by the entire height cube, sending bottom to the apex. -/
def radial (x : X) (t : LexicographicHilbertCube) : PathlessCone X :=
  if h : ⊥ < t then of (x, ⟨t, h⟩) else apex

@[simp] theorem radial_bot (x : X) : radial x ⊥ = apex := by simp [radial]

/-- Height recovers the radial parameter. -/
@[simp] theorem height_radial (x : X) (t : LexicographicHilbertCube) :
    height (radial x t) = t := by
  dsimp only [radial]
  split_ifs with h
  · rfl
  · exact (le_antisymm (not_lt.mp h) bot_le).symm

variable [TopologicalSpace X]

/-- Each radial parametrization is continuous, including at its endpoint. -/
theorem continuous_radial (x : X) : Continuous (radial x) := by
  have hpositive : ContinuousOn (radial x) (Ioi ⊥) := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert continuous_of.comp (continuous_const.prodMk
      (continuous_id : Continuous (id : PathlessConeHeight → PathlessConeHeight))) using 1
    · funext t
      exact dite_eq_left t.property
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : ⊥ < t
  · exact (hpositive t ht).continuousAt (isOpen_Ioi.mem_nhds ht)
  · have ht0 : t = ⊥ := le_antisymm (not_lt.mp ht) bot_le
    subst t
    rw [continuousAt_def, radial_bot]
    intro U hU
    obtain ⟨ε, hε, hstrip⟩ := exists_strip_subset hU
    apply mem_of_superset ((isOpen_Iio (a := ε)).mem_nhds hε)
    intro s hs
    apply hstrip
    change height (radial x s) < ε
    rw [height_radial]
    exact hs

instance : ConnectedSpace (PathlessCone X) where
  toNonempty := ⟨apex⟩
  isPreconnected_univ := by
    apply isPreconnected_of_forall apex
    intro z _
    cases z with
    | none =>
      exact ⟨{apex}, subset_univ _, mem_singleton _, mem_singleton _,
        isPreconnected_singleton⟩
    | some p =>
      refine ⟨range (radial p.1), subset_univ _, ⟨⊥, radial_bot _⟩, ?_,
        isPreconnected_range (continuous_radial _)⟩
      exact ⟨p.2.val, dite_eq_left p.2.property⟩

/-- Local connectedness of the cone forces local connectedness of the base. -/
theorem locallyConnectedSpace_of [LocallyConnectedSpace (PathlessCone X)] :
    LocallyConnectedSpace X := by
  let : LocallyConnectedSpace (X × PathlessConeHeight) :=
    isOpenEmbedding_of.locallyConnectedSpace
  let : Nonempty PathlessConeHeight :=
    ⟨⟨⊤, show (⊥ : LexicographicHilbertCube) < ⊤ from bot_lt_top⟩⟩
  exact ((isOpenMap_fst (X := X) (Y := PathlessConeHeight)).isQuotientMap
    continuous_fst Prod.fst_surjective).isCoinducing.locallyConnectedSpace

/-- Height is constant along each path. -/
theorem height_eq_of_joined {z w : PathlessCone X} (h : Joined z w) : height z = height w :=
  TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_height)

/-- A positive-height path remains entirely in the cylinder. -/
theorem joinedIn_cylinder {p q : X × PathlessConeHeight} (h : Joined (of p) (of q)) :
    JoinedIn (range (of : X × PathlessConeHeight → PathlessCone X)) (of p) (of q) := by
  obtain ⟨γ⟩ := h
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  refine ⟨γ, fun t ↦ ?_⟩
  have hh : height (of p) = height (γ t) := by
    have hj := (PathConnectedSpace.joined (0 : unitInterval) t).map γ.continuous
    rw [γ.source] at hj
    exact height_eq_of_joined hj
  cases he : γ t with
  | none =>
    rw [he] at hh
    exact ((show ⊥ < p.2.val from p.2.property).ne' hh).elim
  | some r => exact ⟨r, rfl⟩

instance [TotallyPathDisconnectedSpace X] : TotallyPathDisconnectedSpace (PathlessCone X) := by
  constructor
  intro z w h
  have hh := height_eq_of_joined h
  cases z with
  | none =>
    cases w with
    | none => rfl
    | some q => exact ((show ⊥ < q.2.val from q.2.property).ne hh).elim
  | some p =>
    cases w with
    | none => exact ((show ⊥ < p.2.val from p.2.property).ne' hh).elim
    | some q =>
      have hj : JoinedIn (of '' univ) (of p) (of q) := by
        simpa only [image_univ] using joinedIn_cylinder h
      have hpq := (isOpenEmbedding_of.isEmbedding.isInducing.joinedIn_image
        (mem_univ p) (mem_univ q)).mp hj
      have hx := TotallyPathDisconnectedSpace.eq_of_joined _ _
        (hpq.joined.map continuous_fst)
      exact congrArg of (Prod.ext hx (Subtype.ext hh))

instance [Nonempty X] : Nontrivial (PathlessCone X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨⟨base x, apex, of_ne_apex _⟩⟩

/-- A fibre prevents the cone from being biconnected. -/
theorem not_biconnectedSpace [Nonempty X] [T2Space X] :
    ¬BiconnectedSpace (PathlessCone X) := by
  intro h
  let := h
  obtain ⟨x⟩ := ‹Nonempty X›
  have he := BiconnectedSpace.eq_of_continuous (continuous_radial x) ⊥ ⊤
  have hh := congrArg height he
  rw [height_radial, height_radial] at hh
  exact bot_ne_top hh

end TopologyByExample.PathlessCone
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.RealLineBiconnectedObstruction
section _Consolidated_007

/-!
# Real-line injections obstruct biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology
open scoped unitInterval

namespace TopologyByExample

/-- A space admitting a continuous injection of the real line is not biconnected. -/
theorem not_biconnected_of_continuous_injective_real {X : Type*} [TopologicalSpace X]
    (f : ℝ → X) (hf : Continuous f) (hi : Function.Injective f) : ¬ BiconnectedSpace X := by
  intro _
  let g (t : unitInterval) : X := f t.val
  let p : Path (g 0) (g 1) := ⟨⟨g, hf.comp continuous_subtypeVal⟩, rfl, rfl⟩
  exact BiconnectedSpace.not_injective_path p (hi.comp Subtype.val_injective)

/-- The embedded ordinary real line obstructs biconnectedness of the cocountable-point extension. -/
theorem RealsCocountablePoint.not_biconnected : ¬ BiconnectedSpace RealsCocountablePoint :=
  not_biconnected_of_continuous_injective_real ofReal continuous_ofReal ofReal_injective

end TopologyByExample
end

end _Consolidated_007
