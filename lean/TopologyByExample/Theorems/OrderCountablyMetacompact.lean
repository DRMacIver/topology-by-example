/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.SetAccumulate
public import Mathlib.Topology.Order.T5
public import TopologyByExample.Theorems.NormalCountablyMetacompact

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
