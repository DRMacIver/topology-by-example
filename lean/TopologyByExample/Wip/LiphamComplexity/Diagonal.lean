/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Infinite
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Separation.DisjointCover
import Mathlib.Tactic.Choose

/-!
# Avoiding coincidences on a compact zero-dimensional space

Let each set of positions be the union of the sections of countably many closed
partial graphs. Either countably many infinite sets refine the family, or we can
choose a parameter continuously at every position with just finitely many
coincidences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter PiNat

namespace TopologyByExample.LiphamComplexity
namespace Refinement

variable {Y : Type*} [TopologicalSpace Y] {T : Param → Set Y}

private theorem locally_constant_choice [CompactSpace Y] [ZeroDimensionalSpace Y]
    {M : Type*} (R : Y → M → Prop)
    (h : ∀ y, ∃ m, ∀ᶠ x in 𝓝 y, R x m) :
    ∃ f : Y → M, IsLocallyConstant f ∧ ∀ y, R y (f y) := by
  let U (m : M) := interior {y | R y m}
  have hu : ⋃ m, U m = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨m, hm⟩ := h y
    exact mem_iUnion.mpr ⟨m, mem_interior_iff_mem_nhds.mpr hm⟩
  obtain ⟨n, W, hw, hc, hd⟩ :=
    (IsOpenCover.of_sets (fun _ ↦ isOpen_interior) hu).exists_finite_nonempty_disjoint_clopen_cover
  choose m hm using fun j ↦ (hw j).2
  choose j hj using fun y ↦ mem_iUnion.mp (hc (mem_univ y))
  refine ⟨fun y ↦ m (j y), (IsLocallyConstant.iff_eventually_eq _).mpr ?_,
    fun y ↦ interior_subset (hm _ (hj y))⟩
  intro y
  filter_upwards [(W (j y)).isOpen.mem_nhds (hj y)] with x hx
  refine congrArg m ?_
  by_contra hn
  exact disjoint_left.mp (Clopens.coe_disjoint.mpr (hd hn)) (hj x) hx

/-- Each closed relation has at most one value above any given parameter. -/
structure Graphs (T : Param → Set Y) where
  /-- Sequence of closed partial graphs. -/
  rel : ℕ → Set (Param × Y)
  /-- Closedness allows the choice made in a cylinder to survive passage to the limit. -/
  closed : ∀ n, IsClosed (rel n)
  /-- Single-valuedness at a position already forced by the parent. -/
  unique : ∀ n z x y, (z, x) ∈ rel n → (z, y) ∈ rel n → x = y
  /-- The values over a parameter are exactly its set of positions. -/
  exact_iff : ∀ z y, y ∈ T z ↔ ∃ n, (z, y) ∈ rel n

namespace Graphs

variable (g : Graphs T)

private def Safe (n : ℕ) (p q : Node T) (y : Y) : Prop :=
  Refines n p q ∧
    (y ∈ forced T q.val → y ∈ forced T p.val) ∧
    ∀ z ∈ closure q.val, (z, y) ∈ g.rel n → y ∈ forced T p.val

private theorem away {P : Set Param} (hp : ¬Small T P) {y : Y} {n : ℕ}
    (h : ∀ z ∈ P, (z, y) ∉ g.rel n) :
    ∃ q : Node T, q.val ⊆ P ∧ (∃ z, q.val ⊆ cylinder z (n + 1)) ∧
      ∀ᶠ x in 𝓝 y, ∀ z ∈ closure q.val, (z, x) ∉ g.rel n := by
  have he (z : P) : ∃ V W, IsOpen V ∧ IsOpen W ∧ z.val ∈ V ∧ y ∈ W ∧
      closure V ×ˢ W ⊆ (g.rel n)ᶜ := by
    obtain ⟨V, W, hv, hw, hz, hy, hsub⟩ :=
      isOpen_prod_iff.mp (g.closed n).isOpen_compl z.val y (h z.val z.property)
    obtain ⟨D, hd, hdc, hD⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds hz)
    exact ⟨interior D, W, isOpen_interior, hw, mem_interior_iff_mem_nhds.mpr hd,
      hy, (prod_mono ((closure_minimal interior_subset hdc).trans hD) Subset.rfl).trans hsub⟩
  choose V W hv hw hz hy hsub using he
  obtain ⟨t, ht⟩ := positive_open hp V hv (fun z h ↦ mem_iUnion.mpr ⟨⟨z, h⟩, hz _⟩)
  obtain ⟨q, hq, u, hu⟩ := shorten ht n
  refine ⟨q, hq.trans inter_subset_left, ⟨u, hu⟩, ?_⟩
  filter_upwards [(hw t).mem_nhds (hy t)] with x hx
  intro z hzc
  have hsub' : q.val ⊆ V t := hq.trans inter_subset_right
  exact hsub t ⟨closure_mono hsub' hzc, hx⟩

variable [T1Space Y]

private theorem improve (n : ℕ) (p : Node T) (y : Y) :
    ∃ q : Node T, ∀ᶠ x in 𝓝 y, g.Safe n p q x := by
  have hpin (q : Node T) (h : y ∈ forced T q.val → y ∈ forced T p.val) :
      ∀ᶠ x in 𝓝 y, x ∈ forced T q.val → x ∈ forced T p.val := by
    have he : y ∉ forced T q.val \ forced T p.val := fun a ↦ a.2 (h a.1)
    filter_upwards [(finite_forced q.property).sdiff.isClosed.isOpen_compl.mem_nhds he]
      with x hx
    exact fun h' ↦ Classical.byContradiction fun hn ↦ hx ⟨h', hn⟩
  by_cases hy : y ∈ forced T p.val
  · let P := {z ∈ p.val | (z, y) ∈ g.rel n}
    by_cases hs : Small T P
    · obtain ⟨q, hq, hq', hh⟩ := g.away (positive_sdiff p.property hs)
        (y := y) (n := n) (fun _ h e ↦ h.2 ⟨h.1, e⟩)
      refine ⟨q, ?_⟩
      filter_upwards [hpin q (fun _ ↦ hy), hh] with x hx hx'
      exact ⟨⟨hq.trans sdiff_subset, hq'⟩, hx, fun z hz h ↦ (hx' z hz h).elim⟩
    · obtain ⟨q, hq, hq'⟩ := shorten hs n
      have hcl : IsClosed {z | (z, y) ∈ g.rel n} :=
        (g.closed n).preimage (continuous_id.prodMk continuous_const)
      have hzc : closure q.val ⊆ {z | (z, y) ∈ g.rel n} :=
        closure_minimal (fun _ hz ↦ (hq hz).2) hcl
      refine ⟨q, ?_⟩
      filter_upwards [hpin q (fun _ ↦ hy)] with x hx
      refine ⟨⟨fun _ hz ↦ (hq hz).1, hq'⟩, hx, fun z hz h ↦ ?_⟩
      rwa [g.unique n z x y h (hzc hz)]
  · have hp : ¬Small T {z ∈ p.val | y ∉ T z} := hy
    obtain ⟨q, hq, hq', hh⟩ := g.away hp (n := n) (y := y)
      (fun z h e ↦ h.2 ((g.exact_iff z y).mpr ⟨n, e⟩))
    have hn : y ∉ forced T q.val :=
      fun he ↦ q.property (Small.mono he fun z hz ↦ ⟨hz, (hq hz).2⟩)
    refine ⟨q, ?_⟩
    filter_upwards [hpin q (fun h ↦ (hn h).elim), hh] with x hx hx'
    exact ⟨⟨fun _ hz ↦ (hq hz).1, hq'⟩, hx, fun z hz h ↦ (hx' z hz h).elim⟩

omit [TopologicalSpace Y] [T1Space Y] in
private theorem chain_limit (a : ℕ → Node T) (ha : ∀ n, Refines n (a n) (a (n + 1)))
    (z : ℕ → Param) (hz : ∀ k, z k ∈ (a k).val) (n : ℕ) :
    (fun j ↦ z (j + 1) j) ∈ closure (a n).val := by
  have hsub : Antitone fun k ↦ (a k).val := antitone_nat_of_succ_le fun k ↦ (ha k).1
  apply mem_closure_iff.mpr
  intro U hu hU
  obtain ⟨_, ⟨x, k, rfl⟩, hx, hxu⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open hU hu
  let l := max k n
  refine ⟨z l, hxu (mem_cylinder_iff.mpr fun i hi ↦ ?_), hsub (le_max_right k n) (hz l)⟩
  obtain ⟨t, ht⟩ := (ha i).2
  have hil : i + 1 ≤ l := hi.trans_le (le_max_left k n)
  have hie := mem_cylinder_iff.mp (ht (hsub hil (hz l))) i (Nat.lt_succ_self _)
  have hie' := mem_cylinder_iff.mp (ht (hz _)) i (Nat.lt_succ_self _)
  exact (hie.trans hie'.symm).trans (mem_cylinder_iff.mp hx i hi)

include g in
/-- A family of countable sets which resists countable refinement admits a
continuous choice whose diagonal coincidences are confined to a finite set. -/
theorem finite_coincidences [CompactSpace Y] [ZeroDimensionalSpace Y]
    (hp : ¬Small T univ) :
    ∃ f : Y → Param, Continuous f ∧ {y | y ∈ T (f y)}.Finite := by
  let a : Node T := ⟨univ, hp⟩
  choose next hl hs using fun n p ↦
    locally_constant_choice (fun y q ↦ g.Safe n p q y) (g.improve n p)
  let branch (y : Y) : ℕ → Node T := Nat.rec a (fun n p ↦ next n p y)
  have hc (n : ℕ) : IsLocallyConstant (fun y ↦ branch y n) := by
    induction n with
    | zero => exact IsLocallyConstant.const _
    | succ n ih =>
      apply (IsLocallyConstant.iff_eventually_eq _).mpr
      intro y
      filter_upwards [ih.eventually_eq y, (hl n (branch y n)).eventually_eq y] with w hw hw'
      change next n (branch w n) w = next n (branch y n) y
      rw [show branch w n = branch y n from hw, hw']
  choose z hz using fun p : Node T ↦ nonempty_of_positive p.property
  let f (y : Y) (j : ℕ) := z (branch y (j + 1)) j
  refine ⟨f, continuous_pi fun j ↦ ((hc (j + 1)).comp (fun p ↦ z p j)).continuous,
    (finite_forced hp).subset ?_⟩
  intro y hy
  have ht (k : ℕ) : y ∈ forced T (branch y k).val → y ∈ forced T a.val := by
    induction k with
    | zero => exact id
    | succ k ih => exact fun hh ↦ ih ((hs k (branch y k) y).2.1 hh)
  obtain ⟨n, hn⟩ := (g.exact_iff (f y) y).mp hy
  apply ht n
  apply (hs n (branch y n) y).2.2 (f y) _ hn
  exact chain_limit (branch y) (fun k ↦ (hs k (branch y k) y).1)
    (fun k ↦ z (branch y k)) (fun k ↦ hz _) (n + 1)

end Graphs

end Refinement
end TopologyByExample.LiphamComplexity
