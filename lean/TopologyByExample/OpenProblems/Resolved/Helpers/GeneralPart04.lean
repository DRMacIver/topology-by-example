/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.List.Lex
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Free
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Defs.Sequences
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.LocallyClosed
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Sets.OpenCover
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart03
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.GeneralPart09
public import TopologyByExample.Theorems.Consolidated.GeneralPart10
public import TopologyByExample.Theorems.Consolidated.GeneralPart12
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle09
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart04`

Consolidated from 20 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0263/Cut.lean
section _Consolidated_001

/-!
# Cutting a closure-preserving family by an open neighborhood

For a closed family with closed subunions, choose an open neighborhood of a given
closed set such that on each member of the family, taking the trace commutes with
taking the closure of the neighborhood. To do this, process one incidence level at
a time. Enlarge two disjoint open sides and ensure that every point of their common
boundary already has the required approximation from the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

namespace Stratification

variable (S : Stratification X)

include S in
/-- Enlarge separated sets to disjoint open sets, allowing their closures to touch
only where the original closures do. -/
theorem separate {A B : Set X} (ha : A ⊆ (closure B)ᶜ) (hb : B ⊆ (closure A)ᶜ) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U ⊆ Vᶜ ∧ A ⊆ U ∧ B ⊆ V ∧
      closure U ∩ closure V ⊆ closure A ∩ closure B := by
  let U := S.expand A (closure B)ᶜ
  have hu : closure U ⊆ (closure B)ᶜ ∪ closure A := S.closure_expand_subset _ _
  have hbu : B ⊆ (closure U)ᶜ := by
    intro x hx hx'
    exact (hu hx').elim (fun h => h (subset_closure hx)) (fun h => hb hx h)
  let V := S.expand B (closure U)ᶜ
  refine ⟨U, V, S.isOpen_expand _ _, S.isOpen_expand _ _, subset_compl_comm.mpr ?_,
    S.subset_expand isClosed_closure.isOpen_compl ha,
    S.subset_expand isClosed_closure.isOpen_compl hbu, ?_⟩
  · exact (S.expand_subset _ _).trans (compl_subset_compl.mpr subset_closure)
  · rintro x ⟨hx, hy⟩
    have hxb : x ∈ closure B :=
      (S.closure_expand_subset B (closure U)ᶜ hy).resolve_left fun hn => hn hx
    exact ⟨(hu hx).resolve_left fun hn => hn hxb, hxb⟩

end Stratification

/-! ## Inductive choice of the two open sides -/

namespace Cut

variable {K : ι → Set X}

/-- The point is approximated from inside `U` within each incident member of `K`. -/
def Approached (K : ι → Set X) (U : Set X) (x : X) : Prop :=
  ∀ i, x ∈ K i → x ∈ closure (U ∩ K i)

/-- Previously established approximations persist on enlarging the open side. -/
theorem Approached.mono {U V : Set X} {x : X} (h : Approached K U x) (hu : U ⊆ V) :
    Approached K V x := fun i hi => closure_mono (inter_subset_inter_left _ hu) (h i hi)

/-- Disjoint open sides with control of their common boundary. -/
structure Sides (K : ι → Set X) where
  /-- The side from which to approximate. -/
  u : Set X
  /-- The side to be avoided. -/
  v : Set X
  /-- Openness on the first side. -/
  left : IsOpen u
  /-- Openness on the second side. -/
  right : IsOpen v
  /-- The sides are disjoint. -/
  disj : u ⊆ vᶜ
  /-- The common boundary is already approached on each incident member. -/
  good : ∀ ⦃x⦄, x ∈ closure u → x ∈ closure v → Approached K u x

/-- Both sides are enlarged and the next level is dealt with. -/
def Step (D : Strata K) (m : ℕ) (a b : Sides K) : Prop :=
  a.u ⊆ b.u ∧ a.v ⊆ b.v ∧
    ∀ ⦃x⦄, x ∈ ⋃ P, D.d m P → x ∉ b.v → Approached K b.u x

variable (S : Stratification X) (D : Strata K)

include S in
/-- Start with disjoint closures. -/
theorem start {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ a : Sides K, F ⊆ a.u ∧ Wᶜ ⊆ a.v := by
  have ha : F ⊆ (closure Wᶜ)ᶜ := by rwa [hw.isClosed_compl.closure_eq, compl_compl]
  have hb : Wᶜ ⊆ (closure F)ᶜ := by rw [hf.closure_eq]; exact compl_subset_compl.mpr h
  obtain ⟨U, V, hu, hv, hd, hfu, hwv, hc⟩ := S.separate ha hb
  refine ⟨⟨U, V, hu, hv, hd, ?_⟩, hfu, hwv⟩
  intro x hx hy
  have hh := hc ⟨hx, hy⟩
  rw [hf.closure_eq, hw.isClosed_compl.closure_eq] at hh
  exact (hh.2 (h hh.1)).elim

include S in
/-- Decide the next level by a relatively open part on the first side, and the
complement of its relative closure on the second. The only new points of contact
lie in that closure. -/
theorem step (m : ℕ) (a : Sides K) : ∃ b : Sides K, Step D m a b := by
  let L := ⋃ P, D.d m P
  let C := closure a.u \ closure a.v
  let E := closure a.v \ closure a.u
  let W := S.expand C (closure a.v)ᶜ
  have hw : IsOpen W := S.isOpen_expand _ _
  have hcw : C ⊆ W := S.subset_expand isClosed_closure.isOpen_compl fun _ h => h.2
  have hwe : E ⊆ (closure W)ᶜ := by
    intro x hx hh
    rcases S.closure_expand_subset C (closure a.v)ᶜ hh with h | h
    · exact h hx.1
    · exact hx.2 (closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure h)
  let A := C ∪ (W ∩ L)
  let B := E ∪ (L \ closure A)
  have haw : A ⊆ W := union_subset hcw inter_subset_left
  have ha : A ⊆ (closure B)ᶜ := by
    refine haw.trans (avoids_closure hw ?_)
    intro x hx hh
    rcases hh with h | h
    · exact hwe h (subset_closure hx)
    · exact h.2 (subset_closure (.inr ⟨hx, h.1⟩))
  have hb : B ⊆ (closure A)ᶜ :=
    union_subset (hwe.trans (compl_subset_compl.mpr (closure_mono haw))) fun _ h => h.2
  obtain ⟨U, V, hu, hv, hd, hau, hbv, hc⟩ := S.separate ha hb
  have hleft : a.u ⊆ U := by
    intro x hx
    exact hau (.inl ⟨subset_closure hx, avoids_closure a.left a.disj hx⟩)
  have hright : a.v ⊆ V := by
    intro x hx
    exact hbv (.inl ⟨subset_closure hx, avoids_closure a.right (subset_compl_comm.mp a.disj) hx⟩)
  have hgood : ∀ ⦃x⦄, x ∈ closure A → Approached K U x := by
    intro x hx
    change x ∈ closure (C ∪ W ∩ L) at hx
    rw [closure_union] at hx
    rcases hx with hx | hx
    · have hxu := closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure hx
      by_cases hxv : x ∈ closure a.v
      · exact (a.good hxu hxv).mono hleft
      · exact fun i hi => subset_closure ⟨hau (.inl ⟨hxu, hxv⟩), hi⟩
    · have hxl : x ∈ L := closure_minimal inter_subset_right (D.closed_level m) hx
      intro i hi
      obtain ⟨N, hn, hxn, hnK⟩ := D.local_subset hxl hi
      refine closure_mono ?_ (hn.inter_closure ⟨hxn, hx⟩)
      exact fun y hy => ⟨hau (.inr hy.2), hnK ⟨hy.1, hy.2.2⟩⟩
  refine ⟨⟨U, V, hu, hv, hd, fun _ hx hy => hgood (hc ⟨hx, hy⟩).1⟩, hleft, hright, ?_⟩
  intro x hx hx'
  apply hgood
  by_contra hh
  exact hx' (hbv (.inr ⟨hx, hh⟩))

end Cut

/-- The union of the first sides is open, avoids every second side, and has the
specified approximation property everywhere on its closure. -/
theorem exists_cut (S : Stratification X) {K : ι → Set X} (D : Strata K)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ ∀ ⦃x⦄, x ∈ closure U → Cut.Approached K U x := by
  obtain ⟨a, hfa, hwa⟩ := Cut.start (K := K) S hf hw h
  choose next hnext using Cut.step S D
  let b : ℕ → Cut.Sides K := Nat.rec a next
  have hs (m : ℕ) : Cut.Step D m (b m) (b (m + 1)) := hnext m (b m)
  have hum : Monotone fun m => (b m).u := monotone_nat_of_le_succ fun m => (hs m).1
  have hvm : Monotone fun m => (b m).v := monotone_nat_of_le_succ fun m => (hs m).2.1
  let U := ⋃ m, (b m).u
  have hdis (n : ℕ) : (b n).v ⊆ (closure U)ᶜ := by
    refine avoids_closure (b n).right (subset_compl_comm.mpr (iUnion_subset ?_))
    intro m x hx hy
    exact (b (max m n)).disj (hum (le_max_left _ _) hx) (hvm (le_max_right _ _) hy)
  refine ⟨U, isOpen_iUnion fun m => (b m).left, hfa.trans (subset_iUnion (fun m => (b m).u) 0),
    ?_, ?_⟩
  · intro x hx
    by_contra hh
    exact hdis 0 (hwa hh) (subset_closure hx)
  · intro x hx
    obtain ⟨m, P, hp⟩ := D.cover x
    have hh := (hs m).2.2 (mem_iUnion.mpr ⟨P, hp⟩) (fun hv => hdis (m + 1) hv hx)
    exact hh.mono (subset_iUnion (fun m => (b m).u) (m + 1))

/-- At any one closure-preserving level, the neighborhood can be chosen so that
intersecting with it preserves closure preservation. -/
theorem exists_cp_cut (S : Stratification X) {B : ι → Set X} (hcp : IsClosurePreserving B)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ IsClosurePreserving (fun i => U ∩ B i) := by
  obtain ⟨D⟩ := exists_strata S.exhaustion (fun _ => isClosed_closure) (closed_subunion hcp)
  obtain ⟨U, hu, hfu, huw, happ⟩ := exists_cut S D hf hw h
  refine ⟨U, hu, hfu, huw, cp_of_subset ?_⟩
  intro J x hx
  have hxU : x ∈ closure U := closure_mono (iUnion₂_subset fun _ _ => inter_subset_left) hx
  have hxB : x ∈ closure (⋃ i ∈ J, B i) :=
    closure_mono (iUnion₂_mono fun _ _ => inter_subset_right) hx
  rw [hcp J] at hxB
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxB
  exact mem_iUnion₂.mpr ⟨i, hi, closure_minimal hu.inter_closure isClosed_closure
    (happ hxU i hxi)⟩

end TopologyByExample.OpenProblems.Op0263

end
end _Consolidated_001

-- Source: TbeOp0311/Coordinates.lean
section _Consolidated_002

/-!
# Successive choices of group coordinates

Well order a family of continuous homomorphisms to compact metric groups.
The parameters at each coordinate lie in the image of the common kernel of
the earlier homomorphisms. Choose a section of the possible next values,
then multiply by the parameter at this coordinate. The section is evaluated
on parameters truncated just before this coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i)

/-- Possible values at one coordinate when all its predecessors are trivial. -/
def layer (i : I) : Set (M i) := q i '' {g | ∀ j < i, q j g = 1}

/-- For a compact set of possible lifts, realizing every closed initial segment
suffices to realize all the coordinates at once. -/
theorem realize {K : Set G} (hk : IsCompact K) (hn : K.Nonempty)
    (hq : ∀ i, Continuous (q i)) (S : Set I) (a : ∀ j : S, M j)
    (hp : ∀ j : S, ∃ g ∈ K, ∀ l : S, l ≤ j → q l g = a l) :
    ∃ g ∈ K, ∀ j : S, q j g = a j := by
  let C (j : S) := {g | q j g = a j}
  have hc (j : S) : IsClosed (C j) := isClosed_eq (hq j) continuous_const
  have hf (u : Finset S) : (K ∩ ⋂ i ∈ u, C i).Nonempty := by
    rcases u.eq_empty_or_nonempty with rfl | h
    · simpa using hn
    obtain ⟨x, hx, he⟩ := hp (u.max' h)
    exact ⟨x, hx, mem_iInter₂.mpr fun j hj => he j (u.le_max' j hj)⟩
  obtain ⟨x, hx, hx'⟩ := hk.inter_iInter_nonempty C hc hf
  exact ⟨x, hx, mem_iInter.mp hx'⟩

/-- Replacing this and later coordinates by their base points preserves finite support. -/
def truncate {D : I → Type} (e : ∀ i, D i) (i : I) (p : Param e) : Param e :=
  ⟨fun j => if j < i then p.val j else e j, p.property.subset fun j hj => by
    change (if j < i then p.val j else e j) ≠ e j at hj
    split at hj
    · exact hj
    · contradiction⟩

theorem continuous_truncate {D : I → Type} [∀ i, MetricSpace (D i)]
    (e : ∀ i, D i) (i : I) : Continuous (truncate e i) := by
  apply IsEmbedding.subtypeVal.continuous_iff.mpr
  refine continuous_pi fun j => ?_
  change Continuous (fun p : Param e => if j < i then p.val j else e j)
  by_cases h : j < i
  · simpa [h] using
      (show Continuous (fun p : Param e => p.val j) from
        (continuous_apply j).comp continuous_subtypeVal)
  · simpa [h] using (continuous_const : Continuous fun _ : Param e => e j)

theorem truncate_congr {D : I → Type} (e : ∀ i, D i) (i : I) (p t : Param e)
    (h : ∀ j < i, p.val j = t.val j) : truncate e i p = truncate e i t := by
  apply Subtype.ext
  funext j
  by_cases hj : j < i
  · simp [truncate, hj, h j hj]
  · simp [truncate, hj]

variable [IsTopologicalGroup G] [CompactSpace G] [∀ i, CompactSpace (M i)]

private theorem choose_next (hq : ∀ i, Continuous (q i))
    {P : Type} [TopologicalSpace P] [ZeroDimensionalSpace P] [LindelofSpace P]
    (i : I) (a : P → ∀ j : Iio i, M j) (ha : Continuous a)
    (hr : ∀ p, ∃ g, ∀ j : Iio i, q j g = a p j) :
    ∃ s : C(P, M i), ∀ p, ∃ g, (∀ j : Iio i, q j g = a p j) ∧ q i g = s p := by
  let b (g : G) (j : Iio i) := q j g
  have hb : Continuous b := continuous_pi fun j => hq j
  let R (p : P) (m : M i) := ∃ g, b g = a p ∧ q i g = m
  have hn (p) : ∃ m, R p m := by
    obtain ⟨g, hg⟩ := hr p
    exact ⟨_, g, funext hg, rfl⟩
  have hc (p) : IsClosed {m | R p m} :=
    ((isClosed_eq hb (continuous_const (y := a p))).isCompact.image (hq i)).isClosed
  have ho (U : Set (M i)) (hU : IsOpen U) : IsOpen {p | ∃ m ∈ U, R p m} := by
    let W := {x : G | ∃ y, q i y ∈ U ∧ b y = b x}
    have hW : IsOpen W := by
      apply isOpen_iff_mem_nhds.mpr
      rintro x ⟨y, hy, he⟩
      let k := x⁻¹ * y
      have ht : Continuous (fun z : G => q i (z * k)) :=
        (hq i).comp (continuous_id.mul continuous_const)
      have hv : q i (x * k) ∈ U := by simpa [k] using hy
      filter_upwards [(hU.preimage ht).mem_nhds hv] with z hz
      refine ⟨z * k, hz, funext fun j => ?_⟩
      have hj : q j y = q j x := congrFun he j
      simp [b, k, hj]
    have he : {p | ∃ m ∈ U, R p m} = a ⁻¹' (b '' Wᶜ)ᶜ := by
      ext p
      constructor
      · rintro ⟨_, hm, y, hy, rfl⟩ ⟨z, hz, hz'⟩
        exact hz ⟨y, hm, hy.trans hz'.symm⟩
      · intro hp
        obtain ⟨g, hg⟩ := hr p
        have hw : g ∈ W := by
          by_contra h
          exact hp ⟨g, h, funext hg⟩
        obtain ⟨y, hy, he⟩ := hw
        exact ⟨_, hy, y, he.trans (funext hg), rfl⟩
    rw [he]
    exact (hW.isClosed_compl.isCompact.image hb).isClosed.isOpen_compl.preimage ha
  obtain ⟨s, hs, h⟩ := selection R hn hc ho
  refine ⟨⟨s, hs⟩, fun p => ?_⟩
  obtain ⟨g, hg, hg'⟩ := h p
  exact ⟨g, congrFun hg, hg'⟩

variable [∀ i, IsTopologicalGroup (M i)]

/-- Jointly realize the triangular coordinate formulas. The sections need only
be continuous on the parameter space. -/
theorem triangular [WellFoundedLT I] (hq : ∀ i, Continuous (q i))
    (D : ∀ i, Set (M i)) [∀ i, Countable (D i)] (e : ∀ i, D i)
    (hd : ∀ i, D i ⊆ layer q i) :
    ∃ (f : Param e → G) (s : ∀ i, C(Param e, M i)),
      ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val := by
  classical
  let A (i : I) := C(Param e, M i)
  let B (i : I) := ∀ j, j < i → A j
  let a (i : I) (t : B i) (p : Param e) (j : Iio i) :=
    t j j.property (truncate e j p) * (p.val j).val
  have ha (i) (t : B i) : Continuous (a i t) :=
    continuous_pi fun j => ((t j j.property).continuous.comp (continuous_truncate e j)).mul
      (continuous_subtypeVal.comp ((continuous_apply j.val).comp continuous_subtypeVal))
  let valid (i : I) (t : B i) := ∀ p, ∃ g, ∀ j : Iio i, q j g = a i t p j
  have step (i) (t : B i) : ∃ u : A i, valid i t →
      ∀ p, ∃ g, (∀ j : Iio i, q j g = a i t p j) ∧ q i g = u p := by
    by_cases h : valid i t
    · obtain ⟨u, hu⟩ := choose_next q hq i (a i t) (ha i t) h
      exact ⟨u, fun _ => hu⟩
    · exact ⟨ContinuousMap.const _ 1, fun h' => (h h').elim⟩
  choose F hF using step
  let s : ∀ i, A i := wellFounded_lt.fix (C := A) F
  let value (p : Param e) (i : I) := s i (truncate e i p) * (p.val i).val
  have lift (i : I) : ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j := by
    refine wellFounded_lt.induction (C := fun i => ∀ p, ∃ g, ∀ j ≤ i, q j g = value p j) i ?_
    intro i ih p
    let t : B i := fun j _ => s j
    have hv : valid i t := by
      intro r
      obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq (Iio i) (a i t r)
        (fun j => by
          obtain ⟨g, hg⟩ := ih j j.property r
          exact ⟨g, mem_univ _, fun l hl => hg l hl⟩)
      exact ⟨g, hg⟩
    obtain ⟨g, hg, hg'⟩ := hF i t hv (truncate e i p)
    obtain ⟨k, hk, hk'⟩ := hd i (p.val i).property
    refine ⟨g * k, fun j hj => ?_⟩
    rw [map_mul]
    rcases hj.eq_or_lt with rfl | hji
    · have hs : s j = F j t := wellFounded_lt.fix_eq (C := A) F j
      unfold value
      rw [hg', hk', hs]
    · have hr : truncate e j (truncate e i p) = truncate e j p :=
        truncate_congr e j _ _ fun l hl => by simp [truncate, hl.trans hji]
      have he : q j g = s j (truncate e j (truncate e i p)) *
          ((truncate e i p).val j).val := hg ⟨j, hji⟩
      have hp : (truncate e i p).val j = p.val j := by simp [truncate, hji]
      rw [he, hr, hp, hk j hji, mul_one]
  have full (p) : ∃ g, ∀ j, q j g = value p j := by
    obtain ⟨g, -, hg⟩ := realize q isCompact_univ univ_nonempty hq univ
      (fun j => value p j) (fun i => by
        obtain ⟨x, hx⟩ := lift i p
        exact ⟨x, mem_univ _, fun j hj => hx j hj⟩)
    exact ⟨g, fun j => hg ⟨j, mem_univ _⟩⟩
  choose f hf using full
  exact ⟨f, s, hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end
end _Consolidated_002

-- Source: TbeOp0508/Contractions.lean
section _Consolidated_003

/-!
# Controlled fillings from local contractions

For a compact metric space with fine covers of bounded multiplicity, only a
bounded number of dimensions require metric estimates when filling the faces.
Choose the allowable errors in descending order of dimension and then choose
a sufficiently fine cover. Faces with no common point require only a global
contraction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {Y : Type} [MetricSpace Y]

/-- A contraction on a subset, given by a homotopy on the ambient space. -/
def Contracts (H : I × Y → Y) (U : Set Y) : Prop :=
  Continuous H ∧ (∀ x, H (0, x) = x) ∧ ∀ x ∈ U, ∀ y ∈ U, H (1, x) = H (1, y)

/-- Each point has a neighborhood contracting to it by a homotopy fixing the point. -/
def Local (Y : Type) [MetricSpace Y] : Prop :=
  ∀ a : Y, ∃ (U : Set Y) (H : I × Y → Y), IsOpen U ∧ a ∈ U ∧
    Contracts H U ∧ ∀ t, H (t, a) = a

/-- The covers have multiplicity at most `m`, independently of the mesh. -/
def Fine (Y : Type) [MetricSpace Y] (m : ℕ) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ (ι : Type) (_ : Finite ι) (U : ι → Set Y),
    (∀ i, IsOpen (U i)) ∧ (∀ y, ∃ i, y ∈ U i) ∧
    (∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y ≤ η) ∧
    ∀ s : Finset ι, ∀ y, (∀ i ∈ s, y ∈ U i) → s.card ≤ m

/-- A uniform radius suffices for contractions near any point. -/
private def Shrinks (Y : Type) [MetricSpace Y] (δ ε : ℝ) : Prop :=
  ∀ a : Y, ∃ H : I × Y → Y, Contracts H (closedBall a δ) ∧
    ∀ t, ∀ x ∈ closedBall a δ, dist (H (t, x)) a ≤ ε

variable [CompactSpace Y]

private theorem uniform_shrink (hl : Local Y) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ Shrinks Y δ ε := by
  have h (a : Y) : ∃ (V : Set Y) (H : I × Y → Y), IsOpen V ∧ a ∈ V ∧
      Contracts H V ∧ ∀ t, ∀ x ∈ V, dist (H (t, x)) a < ε / 2 := by
    obtain ⟨U, H, ho, ha, ⟨hc, h0, h1⟩, hfix⟩ := hl a
    have hs : (univ : Set I) ×ˢ {a} ⊆ H ⁻¹' ball a (ε / 2) := by
      rintro ⟨t, x⟩ ⟨_, hx⟩
      change x = a at hx
      subst x
      exact mem_preimage.mpr (by rw [hfix]; exact mem_ball_self (half_pos hε))
    obtain ⟨S, V, _, hv, hS, hV, hsub⟩ := generalized_tube_lemma isCompact_univ
      isCompact_singleton (isOpen_ball.preimage hc) hs
    exact ⟨U ∩ V, H, ho.inter hv, ⟨ha, hV rfl⟩,
      ⟨hc, h0, fun x hx y hy ↦ h1 x hx.1 y hy.1⟩,
      fun t x hx ↦ hsub (show (t, x) ∈ S ×ˢ V from ⟨hS (mem_univ _), hx.2⟩)⟩
  choose V H ho ha hc hd using h
  obtain ⟨δ, hδ, hn⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, ha x⟩)
  refine ⟨δ / 2, half_pos hδ, fun x ↦ ?_⟩
  obtain ⟨a, hsub⟩ := hn x (mem_univ x)
  have hs := (closedBall_subset_ball (half_lt_self hδ)).trans hsub
  refine ⟨H a, ⟨(hc a).1, (hc a).2.1, fun u hu v hv ↦ (hc a).2.2 u (hs hu) v (hs hv)⟩,
    fun t y hy ↦ ?_⟩
  have hxa := hd a 0 x (hsub (mem_ball_self hδ))
  rw [(hc a).2.1] at hxa
  exact (dist_triangle_right _ _ a).trans
    ((add_le_add (hd a t y (hs hy)).le hxa.le).trans_eq (add_halves ε))

private theorem radii (hl : Local Y) (m : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ (η : ℝ) (r : ℕ → ℝ), 0 < η ∧ (∀ k, 2 * η ≤ r k ∧ r k ≤ ε) ∧
      ∀ k, 2 ≤ k → k ≤ m → Shrinks Y (r (k - 1)) (r k / 2) := by
  induction m generalizing ε with
  | zero =>
    exact ⟨ε / 2, fun _ ↦ ε, half_pos hε, fun _ ↦ ⟨by linarith, le_rfl⟩,
      fun k hk hk' ↦ by omega⟩
  | succ m ih =>
    obtain ⟨δ, hδ, hs⟩ := uniform_shrink hl (half_pos hε)
    obtain ⟨η, r, hη, hr, hctrl⟩ := ih (lt_min hδ hε)
    let R (k : ℕ) := if k ≤ m then r k else ε
    have le (k : ℕ) : r k ≤ ε := (hr k).2.trans (min_le_right _ _)
    refine ⟨η, R, hη, fun k ↦ ?_, fun k hk hkm ↦ ?_⟩
    · dsimp [R]
      split
      · exact ⟨(hr k).1, le k⟩
      · exact ⟨(hr k).1.trans (le k), le_rfl⟩
    · simp only [R, ite_eq_left (show k - 1 ≤ m by omega)]
      by_cases h : k ≤ m
      · rw [ite_eq_left h]
        exact hctrl k hk h
      rw [ite_eq_right h]
      intro a
      obtain ⟨H, ⟨hc, h0, h1⟩, hdist⟩ := hs a
      have hsub : closedBall a (r (k - 1)) ⊆ closedBall a δ :=
        closedBall_subset_closedBall ((hr _).2.trans (min_le_left _ _))
      exact ⟨H, ⟨hc, h0, fun x hx y hy ↦ h1 x (hsub hx) y (hsub hy)⟩,
        fun t x hx ↦ hdist t x (hsub hx)⟩

/-- A globally contractible compact metric space with local contractions and
finite multiplicity bounds for arbitrarily fine covers has the fixed-point property. -/
theorem fixedPoint_of_contractions [Nonempty Y] {m : ℕ} (hc : Fine Y m)
    (hl : Local Y) (hg : ∃ H : I × Y → Y, Contracts H univ) : HasFixedPointProperty Y := by
  classical
  apply fixedPoint_of_faces
  intro ε hε
  obtain ⟨η, r, hη, hr, hk⟩ := radii hl m hε
  obtain ⟨ι, hι, U, ho, hcov, hmesh, hmult⟩ := hc η hη
  refine ⟨ι, hι, U, r, ho, hcov, fun k ↦ (hr k).2, ?_, ?_⟩
  · intro i
    by_cases h : (U i).Nonempty
    · obtain ⟨y, hy⟩ := h
      exact ⟨y, fun z hz ↦ (hmesh i y hy z hz).trans (by linarith [(hr 1).1])⟩
    · exact ⟨Classical.arbitrary Y, fun z hz ↦ (h ⟨z, hz⟩).elim⟩
  · intro s hs f hf hd
    let P (y : Y) := ∀ z, (∀ i ∈ s, z ∈ U i) → dist y z ≤ r s.card
    have hf' : Continuous fun p : I × ↥(rim s) ↦ (p.1, f p.2.val) :=
      continuous_fst.prodMk ((continuousOn_iff_continuous_domRestrict.mp hf).comp continuous_snd)
    by_cases h : ∃ a, ∀ i ∈ s, a ∈ U i
    · obtain ⟨a, ha⟩ := h
      obtain ⟨H, ⟨hH, h0, h1⟩, hb⟩ := hk _ hs (hmult s a ha) a
      have hx (x : ↥(rim s)) : f x.val ∈ closedBall a (r (s.card - 1)) :=
        hd _ x.property _ ha
      refine extend_face hs (P := P) (fun p ↦ H (p.1, f p.2.val)) (hH.comp hf')
        (fun x ↦ h0 _) (fun x y ↦ h1 _ (hx x) _ (hx y)) ?_
      intro t x z hz
      obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < s.card by omega)
      exact (dist_triangle _ a _).trans
        ((add_le_add (hb t _ (hx x)) (hmesh i _ (ha i hi) _ (hz i hi))).trans
          (by linarith [(hr s.card).1]))
    · obtain ⟨H, hH, h0, h1⟩ := hg
      exact extend_face hs (P := P) (fun p ↦ H (p.1, f p.2.val)) (hH.comp hf')
        (fun x ↦ h0 _) (fun _ _ ↦ h1 _ (mem_univ _) _ (mem_univ _))
        (fun _ _ z hz ↦ (h ⟨z, hz⟩).elim)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_003

-- Source: TbeOp0906/Family.lean
section _Consolidated_004

/-!
# The almost disjoint family of Hrušák and Martínez-Ruiz

We work on the binary tree `List Bool`, coded into `ℕ`. Two comparable nodes are compared
through the universal tournament `tau` on their lengths, two incomparable nodes
lexicographically (this is the tournament of Lemma 2.5 of Hrušák and Martínez-Ruiz,
*Selections and weak orderability*, Fund. Math. 203, 2009). Each strict linear order `r` on `ℕ`
is coded by a branch of the tree; pulling `r` back to the nodes of that branch and applying
`exists_pair` gives two sets of nodes on it. The family `family` of all these sets is almost
disjoint, the tournament is almost aligned on it, and it defeats every linear order
(`family_spec`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems.Solutions.TbeOp0906.PsiSpace

/-! ### Lexicographic comparison of incomparable lists -/

theorem append_lt_append_iff : ∀ (u v w w' : List Bool), ¬ u <+: v → ¬ v <+: u →
    (u ++ w < v ++ w' ↔ u < v)
  | [], _, _, _, h, _ => absurd (List.nil_prefix) h
  | _ :: _, [], _, _, _, h => absurd (List.nil_prefix) h
  | a :: u, b :: v, w, w', h₁, h₂ => by
    by_cases hab : a = b
    · subst hab
      simp only [List.cons_prefix_cons, true_and] at h₁ h₂
      simp only [List.cons_append, List.cons_lt_cons_iff, true_and, lt_self_iff_false,
        false_or]
      exact append_lt_append_iff u v w w' h₁ h₂
    · simp only [List.cons_append, List.cons_lt_cons_iff, hab, false_and, or_false]

/-! ### Branches -/

/-- The node of length `k` on the branch `f`. -/
def pre (f : ℕ → Bool) (k : ℕ) : List Bool := (List.range k).map f

@[simp] theorem length_pre (f : ℕ → Bool) (k : ℕ) : (pre f k).length = k := by
  simp [pre]

theorem getElem_pre (f : ℕ → Bool) {k i : ℕ} (hi : i < (pre f k).length) :
    (pre f k)[i] = f i := by
  simp [pre]

theorem pre_prefix (f : ℕ → Bool) {k l : ℕ} (h : k ≤ l) : pre f k <+: pre f l := by
  rw [List.prefix_iff_eq_take, length_pre, pre, pre, ← List.map_take, List.take_range,
    min_eq_left h]

theorem pre_comparable (f : ℕ → Bool) (k l : ℕ) : pre f k <+: pre f l ∨ pre f l <+: pre f k := by
  rcases le_total k l with h | h
  · exact Or.inl (pre_prefix f h)
  · exact Or.inr (pre_prefix f h)

/-- Nodes on two branches past a point where the branches differ are incomparable. -/
theorem not_pre_prefix {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k) :
    ¬ pre f k <+: pre g l := by
  intro h
  have h' := h.getElem (i := m) (by simpa using hk)
  rw [getElem_pre, getElem_pre] at h'
  exact hm h'

theorem pre_lt_pre_iff {f g : ℕ → Bool} {m k l : ℕ} (hm : f m ≠ g m) (hk : m < k)
    (hl : m < l) : pre f k < pre g l ↔ pre f (m + 1) < pre g (m + 1) := by
  obtain ⟨w, hw⟩ := pre_prefix f (Nat.succ_le_of_lt hk)
  obtain ⟨w', hw'⟩ := pre_prefix g (Nat.succ_le_of_lt hl)
  rw [← hw, ← hw']
  exact append_lt_append_iff _ _ _ _ (not_pre_prefix hm (Nat.lt_succ_self m))
    (not_pre_prefix (Ne.symm hm) (Nat.lt_succ_self m))

theorem pre_injective (f : ℕ → Bool) : Function.Injective (pre f) := by
  intro k l h
  simpa using congrArg List.length h

/-! ### The tournament on the tree -/

/-- The tournament on nodes: `tau` on lengths for comparable nodes, lexicographic for
incomparable ones. -/
def tree (u v : List Bool) : Prop :=
  ((u <+: v ∨ v <+: u) ∧ tau u.length v.length) ∨ (¬ (u <+: v ∨ v <+: u) ∧ u < v)

theorem tree_of_comparable {u v : List Bool} (h : u <+: v ∨ v <+: u) :
    tree u v ↔ tau u.length v.length := by
  simp [tree, h]

theorem tree_of_incomparable {u v : List Bool} (h : ¬ (u <+: v ∨ v <+: u)) :
    tree u v ↔ u < v := by
  simp only [tree, h, false_and, not_false_eq_true, true_and, false_or]

theorem isTournament_tree : IsTournament tree := by
  intro u v huv
  by_cases h : u <+: v ∨ v <+: u
  · have h' : v <+: u ∨ u <+: v := h.symm
    rw [tree_of_comparable h, tree_of_comparable h']
    apply isTournament_tau
    intro hl
    rcases h with h | h
    · exact huv (h.eq_of_length hl)
    · exact huv (h.eq_of_length hl.symm).symm
  · have h' : ¬ (v <+: u ∨ u <+: v) := fun h'' => h h''.symm
    rw [tree_of_incomparable h, tree_of_incomparable h']
    constructor
    · exact fun h₁ h₂ => lt_asymm h₁ h₂
    · intro h₁
      rcases lt_trichotomy u v with h₂ | h₂ | h₂
      · exact h₂
      · exact absurd h₂ huv
      · exact absurd h₂ h₁

/-- A coding of the nodes by natural numbers. -/
noncomputable def code : List Bool ≃ ℕ :=
  @Denumerable.eqv _ (Denumerable.ofEncodableOfInfinite (List Bool))

/-- The tournament on `ℕ` used for the counterexample. -/
def tt (a b : ℕ) : Prop := tree (code.symm a) (code.symm b)

theorem isTournament_tt : IsTournament tt := fun _ _ hab =>
  isTournament_tree _ _ (fun h => hab (code.symm.injective h))

theorem tt_code (u v : List Bool) : tt (code u) (code v) ↔ tree u v := by
  simp [tt]

/-- The coded nodes of the branch `f`. -/
noncomputable def node (f : ℕ → Bool) (k : ℕ) : ℕ := code (pre f k)

theorem node_injective (f : ℕ → Bool) : Function.Injective (node f) :=
  code.injective.comp (pre_injective f)

/-- Almost disjointness of distinct branches. -/
theorem inter_node_finite {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    (node f '' K ∩ node g '' K').Finite := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  apply ((finite_Iic m).image (node f)).subset
  rintro _ ⟨⟨k, -, rfl⟩, ⟨l, -, hl⟩⟩
  refine ⟨k, ?_, rfl⟩
  have hpre : pre g l = pre f k := code.injective hl
  have hkl : l = k := by simpa using congrArg List.length hpre
  subst hkl
  by_contra hmk
  exact not_pre_prefix (l := l) hm (not_le.mp hmk) (hpre ▸ List.prefix_refl (pre g l))

/-- Distinct branches are almost aligned. -/
theorem dom_node {f g : ℕ → Bool} {m : ℕ} (hm : f m ≠ g m)
    (hlt : pre f (m + 1) < pre g (m + 1)) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') := by
  refine ⟨node f '' Iic m ∪ node g '' Iic m, ((finite_Iic m).image _).union
    ((finite_Iic m).image _), ?_⟩
  rintro _ ⟨k, -, rfl⟩ _ ⟨l, -, rfl⟩ hk hl
  have hk' : m < k := by
    by_contra h
    exact hk (Or.inl ⟨k, not_lt.mp h, rfl⟩)
  have hl' : m < l := by
    by_contra h
    exact hl (Or.inr ⟨l, not_lt.mp h, rfl⟩)
  rw [node, node, tt_code, tree_of_incomparable (fun h => h.elim
    (not_pre_prefix hm hk') (not_pre_prefix (Ne.symm hm) hl'))]
  exact (pre_lt_pre_iff hm hk' hl').mpr hlt

theorem dom_node_or {f g : ℕ → Bool} (hfg : f ≠ g) (K K' : Set ℕ) :
    Dom tt (node f '' K) (node g '' K') ∨ Dom tt (node g '' K') (node f '' K) := by
  obtain ⟨m, hm⟩ := Function.ne_iff.mp hfg
  rcases lt_trichotomy (pre f (m + 1)) (pre g (m + 1)) with h | h | h
  · exact Or.inl (dom_node hm h K K')
  · exfalso
    exact not_pre_prefix (l := m + 1) hm (Nat.lt_succ_self m) (h ▸ List.prefix_refl _)
  · exact Or.inr (dom_node (Ne.symm hm) h K' K)

/-- A set of nodes on one branch, almost aligned for `tau` in positions, is almost aligned
with every node. -/
theorem aligned_node (f : ℕ → Bool) {K : Set ℕ} (hK : Aligned tau K) (a : ℕ) :
    {x ∈ node f '' K | ¬ tt a x}.Finite ∨ {x ∈ node f '' K | ¬ tt x a}.Finite := by
  set u := code.symm a with hu
  have ha : a = code u := by simp [hu]
  -- reduce to positions
  have himg : ∀ p : ℕ → Prop, {k ∈ K | p k}.Finite →
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p k}.Finite := by
    intro p hp
    apply (hp.image (node f)).subset
    rintro _ ⟨-, k, hk, rfl, hpk⟩
    exact ⟨k, ⟨hk, hpk⟩, rfl⟩
  have hsub : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p a x} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p a (node f k)} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  have hsub' : ∀ p : ℕ → ℕ → Prop, {x ∈ node f '' K | p x a} ⊆
      {x ∈ node f '' K | ∃ k ∈ K, x = node f k ∧ p (node f k) a} := by
    rintro p _ ⟨⟨k, hk, rfl⟩, hp⟩
    exact ⟨⟨k, hk, rfl⟩, k, hk, rfl, hp⟩
  suffices h : {k ∈ K | ¬ tree u (pre f k)}.Finite ∨ {k ∈ K | ¬ tree (pre f k) u}.Finite by
    rcases h with h | h
    · refine Or.inl ((himg _ h).subset ((hsub (fun a x => ¬ tt a x)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
    · refine Or.inr ((himg _ h).subset ((hsub' (fun x a => ¬ tt x a)).trans ?_))
      rintro _ ⟨hx, k, hk, rfl, hp⟩
      refine ⟨hx, k, hk, rfl, ?_⟩
      rwa [ha, node, tt_code] at hp
  set j := u.length
  by_cases hon : u = pre f j
  · -- the node lies on the branch: use the alignment of positions
    have hcomp : ∀ k, (tree u (pre f k) ↔ tau j k) ∧ (tree (pre f k) u ↔ tau k j) := by
      intro k
      rw [hon]
      exact ⟨by rw [tree_of_comparable (pre_comparable f j k), length_pre, length_pre],
        by rw [tree_of_comparable (pre_comparable f k j), length_pre, length_pre]⟩
    rcases hK j with h | h
    · exact Or.inl (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).1.mpr h')⟩)
    · exact Or.inr (h.subset fun k hk => ⟨hk.1, fun h' => hk.2 ((hcomp k).2.mpr h')⟩)
  · -- off the branch: the comparison is eventually constant
    have hinc : ¬ u <+: pre f j := fun h => hon (h.eq_of_length (by simp [j]))
    have hinc' : ¬ pre f j <+: u := fun h => hon (h.eq_of_length (by simp [j])).symm
    have hfar : ∀ k, j < k → ¬ (u <+: pre f k ∨ pre f k <+: u) := by
      intro k hk h
      rcases h with h | h
      · exact hinc (List.prefix_of_prefix_length_le h (pre_prefix f hk.le) (by simp [j]))
      · have := h.length_le
        simp only [length_pre] at this
        omega
    have hdecomp : ∀ k, j < k → ∃ w, pre f k = pre f j ++ w := fun k hk =>
      let ⟨w, hw⟩ := pre_prefix f hk.le
      ⟨w, hw.symm⟩
    rcases lt_trichotomy u (pre f j) with hlt | heq | hgt
    · refine Or.inl ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      rw [tree_of_incomparable (hfar k hkj')]
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa using (append_lt_append_iff u (pre f j) [] w hinc hinc').mpr hlt
    · exact absurd heq hon
    · refine Or.inr ((finite_Iic j).subset ?_)
      intro k hk
      by_contra hkj
      have hkj' : j < k := not_le.mp hkj
      apply hk.2
      have hfar' : ¬ (pre f k <+: u ∨ u <+: pre f k) := fun h => hfar k hkj' h.symm
      rw [tree_of_incomparable hfar']
      obtain ⟨w, hw⟩ := hdecomp k hkj'
      rw [hw]
      simpa using (append_lt_append_iff (pre f j) u w [] hinc' hinc).mpr hgt

/-! ### Coding linear orders by branches -/

/-- The branch coding a relation on `ℕ`. -/
noncomputable def branch (r : ℕ → ℕ → Prop) : ℕ → Bool := fun k =>
  @decide (r k.unpair.1 k.unpair.2) (Classical.propDecidable _)

theorem branch_injective : Function.Injective branch := by
  intro r s h
  funext a b
  have := congrFun h (Nat.pair a b)
  simp only [branch, Nat.unpair_pair] at this
  exact propext (by simpa using this)

/-- The strict linear orders on `ℕ`. -/
abbrev Orders := {r : ℕ → ℕ → Prop // IsStrictLinear r}

/-- The order `r` pulled back to positions on its own branch. -/
def posOrder (r : Orders) (k l : ℕ) : Prop := r.val (node (branch r.val) k) (node (branch r.val) l)

theorem isStrictLinear_posOrder (r : Orders) : IsStrictLinear (posOrder r) :=
  ⟨fun _ => r.property.irrefl _, fun _ _ _ => r.property.trans _ _ _,
    fun _ _ hab => r.property.total _ _ fun h => hab (node_injective _ h)⟩

theorem exists_pair_posOrder (r : Orders) :
    ∃ K : Bool → Set ℕ, (K false).Infinite ∧ (K true).Infinite ∧ Disjoint (K false) (K true) ∧
      (∀ a ∈ K false, ∀ b ∈ K true, tau a b) ∧ Aligned tau (K false) ∧ Aligned tau (K true) ∧
      (FinPred (posOrder r) (K false ∪ K true) ∨
        FinPred (fun a b => posOrder r b a) (K false ∪ K true)) := by
  obtain ⟨K₀, K₁, h⟩ := exists_pair isTournament_tau univ_tau (isStrictLinear_posOrder r)
  exact ⟨fun b => if b then K₁ else K₀, h⟩

/-- The two position sets chosen for the order `r`. -/
noncomputable def posSets (r : Orders) : Bool → Set ℕ := (exists_pair_posOrder r).choose

theorem posSets_spec (r : Orders) :
    (posSets r false).Infinite ∧ (posSets r true).Infinite ∧
      Disjoint (posSets r false) (posSets r true) ∧
      (∀ a ∈ posSets r false, ∀ b ∈ posSets r true, tau a b) ∧
      Aligned tau (posSets r false) ∧ Aligned tau (posSets r true) ∧
      (FinPred (posOrder r) (posSets r false ∪ posSets r true) ∨
        FinPred (fun a b => posOrder r b a) (posSets r false ∪ posSets r true)) :=
  (exists_pair_posOrder r).choose_spec

/-- The member of the family attached to the order `r` and the index `b`. -/
noncomputable def member (r : Orders) (b : Bool) : Set ℕ := node (branch r.val) '' posSets r b

/-- The almost disjoint family. -/
noncomputable def family : Set (Set ℕ) := range fun q : Orders × Bool => member q.1 q.2

theorem posSets_infinite (r : Orders) (b : Bool) : (posSets r b).Infinite := by
  cases b
  · exact (posSets_spec r).1
  · exact (posSets_spec r).2.1

theorem posSets_aligned (r : Orders) (b : Bool) : Aligned tau (posSets r b) := by
  cases b
  · exact (posSets_spec r).2.2.2.2.1
  · exact (posSets_spec r).2.2.2.2.2.1

theorem posSets_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (posSets r b) (posSets r b') := by
  cases b <;> cases b'
  · exact absurd rfl h
  · exact (posSets_spec r).2.2.1
  · exact (posSets_spec r).2.2.1.symm
  · exact absurd rfl h

theorem member_infinite (r : Orders) (b : Bool) : (member r b).Infinite :=
  (posSets_infinite r b).image (node_injective _).injOn

theorem member_disjoint (r : Orders) {b b' : Bool} (h : b ≠ b') :
    Disjoint (member r b) (member r b') :=
  (disjoint_image_iff (node_injective _)).mpr (posSets_disjoint r h)

theorem dom_member_same (r : Orders) : Dom tt (member r false) (member r true) := by
  refine ⟨∅, finite_empty, ?_⟩
  rintro _ ⟨k, hk, rfl⟩ _ ⟨l, hl, rfl⟩ - -
  have hkl : k ≠ l := fun h => Set.disjoint_left.mp (posSets_spec r).2.2.1 hk (h ▸ hl)
  rw [node, node, tt_code, tree_of_comparable (pre_comparable _ k l), length_pre, length_pre]
  exact (posSets_spec r).2.2.2.1 k hk l hl

theorem family_infinite : ∀ S ∈ family, S.Infinite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩
  exact member_infinite r b

theorem family_pairwise : family.Pairwise fun S S' => (S ∩ S').Finite := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    rw [(member_disjoint r hb).inter_eq]
    exact finite_empty
  · exact inter_node_finite (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_dom : ∀ S ∈ family, ∀ S' ∈ family, S ≠ S' → Dom tt S S' ∨ Dom tt S' S := by
  rintro _ ⟨⟨r, b⟩, rfl⟩ _ ⟨⟨s, b'⟩, rfl⟩ hne
  by_cases hrs : r = s
  · subst hrs
    have hb : b ≠ b' := fun h => hne (by subst h; rfl)
    cases b <;> cases b'
    · exact absurd rfl hb
    · exact Or.inl (dom_member_same r)
    · exact Or.inr (dom_member_same r)
    · exact absurd rfl hb
  · exact dom_node_or (fun h => hrs (Subtype.ext (branch_injective h))) _ _

theorem family_aligned : ∀ m, ∀ S ∈ family, {x ∈ S | ¬ tt m x}.Finite ∨
    {x ∈ S | ¬ tt x m}.Finite := by
  rintro m _ ⟨⟨r, b⟩, rfl⟩
  exact aligned_node _ (posSets_aligned r b) m

theorem finPred_image {r : ℕ → ℕ → Prop} (g : ℕ → ℕ) {W : Set ℕ}
    (h : FinPred (fun k l => r (g k) (g l)) W) : FinPred r (g '' W) := by
  rintro _ ⟨l, hl, rfl⟩
  apply ((h l hl).image g).subset
  rintro _ ⟨⟨k, hk, rfl⟩, hr⟩
  exact ⟨k, ⟨hk, hr⟩, rfl⟩

theorem family_defeats : ∀ r : ℕ → ℕ → Prop, IsStrictLinear r → ∃ S₀ ∈ family, ∃ S₁ ∈ family,
    S₀ ≠ S₁ ∧ (FinPred r (S₀ ∪ S₁) ∨ FinPred (fun a b => r b a) (S₀ ∪ S₁)) := by
  intro r hr
  let o : Orders := ⟨r, hr⟩
  refine ⟨member o false, ⟨(o, false), rfl⟩, member o true, ⟨(o, true), rfl⟩, ?_, ?_⟩
  · intro h
    obtain ⟨x, hx⟩ := (member_infinite o false).nonempty
    exact Set.disjoint_left.mp (member_disjoint o (by decide)) hx (h ▸ hx)
  · rw [member, member, ← image_union]
    rcases (posSets_spec o).2.2.2.2.2.2 with h | h
    · exact Or.inl (finPred_image _ h)
    · exact Or.inr (finPred_image (r := fun a b => r b a) _ h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0906

end
end _Consolidated_004

-- Source: TbeOp0898/Criterion.lean
section _Consolidated_005

/-!
# The closed-graph criterion for minimality in a compact group

`minimal_of_essential`: a dense essential subgroup of a compact Hausdorff group is minimal (the
converse is `essential_of_minimal`). Given a coarser Hausdorff group topology, the closure of
the graph of the identity map in `H × K` meets `{1} × K` in a closed normal subgroup which misses
`G`, hence is trivial; so the inverse map has closed graph into the compact space `K` and is
continuous.

`minimal_square_of_compact_subgroups` combines this with `square_essential`.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

private theorem inverse_continuous {K H : Type} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) (f : G →* H) (hf : Continuous f) (bij : Bijective f) :
    Continuous (fun h ↦ ((Equiv.ofBijective f bij).symm h).val) := by
  let p := f.prod G.subtype
  let R := p.range.topologicalClosure
  let N := R.comap (MonoidHom.inr H K)
  have rc : IsClosed (R : Set (H × K)) := p.range.isClosed_topologicalClosure
  have nc : IsClosed (N : Set K) := rc.preimage (continuous_const.prodMk continuous_id)
  have normal : N.Normal := by
    constructor
    intro n hn k
    let S := {k : K | k * n * k⁻¹ ∈ N}
    have hs : IsClosed S := nc.preimage ((continuous_id.mul continuous_const).mul continuous_id.inv)
    apply closure_minimal (s := (G : Set K)) (t := S) _ hs (hd k)
    intro a ha
    let z : G := ⟨a, ha⟩
    have mem := p.range.le_topologicalClosure (show p z ∈ p.range from ⟨z, rfl⟩)
    have conj := R.mul_mem (R.mul_mem mem hn) (R.inv_mem mem)
    change (f z * 1 * (f z)⁻¹, a * n * a⁻¹) ∈ R at conj
    change (1, a * n * a⁻¹) ∈ R
    simpa using conj
  have onG (g : G) : g.val ∈ N → g = 1 := by
    intro hg
    let q (w : H × G) := (w.1, w.2.val)
    have indu : IsInducing q := IsInducing.id.prodMap (show IsInducing G.subtype from ⟨rfl⟩)
    let S := {w : H × G | w.1 = f w.2}
    have hs : IsClosed S := isClosed_eq continuous_fst (hf.comp continuous_snd)
    have img : q '' S = (p.range : Set (H × K)) := by
      ext y
      constructor
      · rintro ⟨⟨u, z⟩, hz, rfl⟩
        exact ⟨z, Prod.ext hz.symm rfl⟩
      · rintro ⟨z, rfl⟩
        exact ⟨(f z, z), rfl, rfl⟩
    have h : (1, g) ∈ closure S := by
      rw [indu.closure_eq_preimage_closure_image, img]
      exact hg
    rw [hs.closure_eq] at h
    exact bij.1 (h.symm.trans (map_one f).symm)
  have trivial : N = ⊥ := by
    by_contra ne
    obtain ⟨k, hk, hg, hne⟩ := ess N normal nc ne
    exact hne (congrArg Subtype.val (onG ⟨k, hg⟩ hk))
  let inv (h : H) := ((Equiv.ofBijective f bij).symm h).val
  apply continuous_of_isClosed_graph
  have eqn : inv.graph = (R : Set (H × K)) := by
    ext w
    obtain ⟨h, k⟩ := w
    obtain ⟨z, rfl⟩ := bij.2 h
    have iz : inv (f z) = z.val :=
      congrArg Subtype.val ((Equiv.ofBijective f bij).symm_apply_apply z)
    have mem : (f z, z.val) ∈ R := p.range.le_topologicalClosure ⟨z, rfl⟩
    change inv (f z) = k ↔ (f z, k) ∈ R
    rw [iz]
    constructor
    · rintro rfl
      exact mem
    · intro h
      have m := R.mul_mem (R.inv_mem mem) h
      change ((f z)⁻¹ * f z, z.val⁻¹ * k) ∈ R at m
      rw [inv_mul_cancel] at m
      have mn : z.val⁻¹ * k ∈ N := m
      rw [trivial, Subgroup.mem_bot] at mn
      exact (inv_mul_eq_one.mp mn)
  exact eqn ▸ rc

/-- A dense essential subgroup of a compact Hausdorff group is minimal. -/
theorem minimal_of_essential {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K) (hd : Dense (G : Set K))
    (ess : Essential G) : IsMinimalGroup G := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro t hle hg ht
  have back := @inverse_continuous K G _ _ _ _ _ t hg ht G hd ess (MonoidHom.id G)
    (continuous_id_iff_le.mpr hle) bijective_id
  have h : @Continuous G K t _ Subtype.val := back.congr fun x ↦
    congrArg Subtype.val ((Equiv.ofBijective (MonoidHom.id G) bijective_id).symm_apply_apply x)
  exact le_antisymm (continuous_iff_le_induced.mp h) hle

/-- The subgroup square is minimal under the compact subgroup condition on the center
of the completion squared. -/
theorem minimal_square_of_compact_subgroups {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] [IsTopologicalGroup K] [CompactSpace K] (G : Subgroup K)
    (hd : Dense (G : Set K)) (minG : IsMinimalGroup G) (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    IsMinimalGroup (G.prod G) :=
  minimal_of_essential _ (hd.prod hd)
    (square_essential G (essential_of_minimal G hd minG) hcc small)

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_005

-- Source: TbeOp1292/Space.lean
section _Consolidated_006

/-!
# Dow's countable regular Fréchet–Urysohn space of uncountable `π`-weight

For a `DowScale` `g` we build Dow's topology `τ` on the finite sequences of naturals: its
subbase consists of the cones `[s]`, their complements, the sets `U (g α)`, and for every set
`A` the set `Uset A`, the complement of the union of the cones over the points of Dow's
`A^(1)` (`Lim0 A`). Every subbasic set is clopen, so the space is regular; the cones separate
points, so it is `T₁`; it is countable. Every set converging in the coarser topology `τ_g`
converges in `τ` (this uses `Lim0_Lim0`), which gives the Fréchet–Urysohn property; and the
sets `U (g α)` force every `π`-base to be uncountable (Dow's Lemma 2.2, in the form needed for
a countable `π`-base).

Reference: A. Dow, `π`-weight and the Fréchet–Urysohn property, Topology Appl. 174 (2014) 56–61,
Theorem 3.5 (preprint read in full). Dow proves `π`-weight at least `𝔟`; we prove only that it is
uncountable, which is what Juhász's question asks. Dow's preprint does not spell out regularity
(it is stated in his abstract); the clopen-subbase argument here is the agents' own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1292

variable {ι : Type*} [LinearOrder ι] (D : DowScale ι)

/-- The union of the cones over the points of `A^(1)`. -/
def Wset (A : Set (List ℕ)) : Set (List ℕ) := {x | ∃ s ∈ Lim0 D A, s <:+ x}

/-- Dow's set `U_A`: the complement of `Wset A`. -/
def Uset (A : Set (List ℕ)) : Set (List ℕ) := (Wset D A)ᶜ

/-- The subbase of Dow's topology `τ`. -/
def subbase : Set (Set (List ℕ)) :=
  range cone ∪ range (fun s ↦ (cone s)ᶜ) ∪ range (fun α ↦ U (D.g α)) ∪ range (Uset D)

/-- Dow's space: finite sequences of naturals with the topology `τ`. -/
def DowSpace (_D : DowScale ι) : Type := List ℕ

/-- Dow's topology `τ`, generated by `subbase`. -/
instance : TopologicalSpace (DowSpace D) := generateFrom (subbase D)

/-- Dow's space is countable. -/
instance : Countable (DowSpace D) := inferInstanceAs (Countable (List ℕ))

/-- Subbasic sets are open. -/
theorem isOpen_of_mem_subbase {V : Set (DowSpace D)} (h : V ∈ subbase D) : IsOpen V :=
  isOpen_generateFrom_of_mem h

/-- Cones are open. -/
theorem isOpen_cone (s : List ℕ) : @IsOpen (DowSpace D) _ (cone s) :=
  isOpen_of_mem_subbase D (Or.inl (Or.inl (Or.inl ⟨s, rfl⟩)))

/-- Complements of cones are open. -/
theorem isOpen_compl_cone (s : List ℕ) : @IsOpen (DowSpace D) _ (cone s)ᶜ :=
  isOpen_of_mem_subbase D (Or.inl (Or.inl (Or.inr ⟨s, rfl⟩)))

/-- The sets `U (g α)` are open. -/
theorem isOpen_U (α : ι) : @IsOpen (DowSpace D) _ (U (D.g α)) :=
  isOpen_of_mem_subbase D (Or.inl (Or.inr ⟨α, rfl⟩))

/-- The sets `Uset A` are open. -/
theorem isOpen_Uset (A : Set (List ℕ)) : @IsOpen (DowSpace D) _ (Uset D A) :=
  isOpen_of_mem_subbase D (Or.inr ⟨A, rfl⟩)

/-- Every subbasic set of `τ` is closed. -/
theorem isClosed_of_mem_subbase {V : Set (DowSpace D)} (h : V ∈ subbase D) : IsClosed V := by
  rcases h with ((⟨s, rfl⟩ | ⟨s, rfl⟩) | ⟨α, rfl⟩) | ⟨A, rfl⟩
  · exact isOpen_compl_iff.mp (isOpen_compl_cone D s)
  · exact isClosed_compl_iff.mpr (isOpen_cone D s)
  · refine isClosed_compl_iff.mpr ?_
    rw [W_eq_iUnion]
    exact isOpen_iUnion fun u ↦ isOpen_cone D _
  · refine isClosed_compl_iff.mpr ?_
    have : Wset D A = ⋃ s ∈ Lim0 D A, cone s := by
      ext x
      simp [Wset, cone]
    change @IsOpen (DowSpace D) _ (Wset D A)
    rw [this]
    exact isOpen_biUnion fun s _ ↦ isOpen_cone D s

/-- Dow's space is regular: its subbasic sets are clopen. -/
instance : RegularSpace (DowSpace D) := by
  have hB := isTopologicalBasis_of_subbasis
    (t := (inferInstance : TopologicalSpace (DowSpace D))) (s := subbase D) rfl
  refine RegularSpace.of_hasBasis (fun a ↦ hB.nhds_hasBasis) ?_
  rintro a _ ⟨⟨f, ⟨-, hfs⟩, rfl⟩, -⟩
  exact isClosed_sInter fun V hV ↦ isClosed_of_mem_subbase D (hfs hV)

/-- Dow's space is `T₁`: cones and their complements separate points. -/
instance : T1Space (DowSpace D) := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  by_cases h : x <:+ y
  · refine ⟨(cone y)ᶜ, isOpen_compl_cone D y, fun hx ↦ hxy ?_, fun hy ↦ hy (List.suffix_refl y)⟩
    exact h.eq_of_length (le_antisymm h.length_le (mem_cone.mp hx).length_le)
  · exact ⟨cone x, isOpen_cone D x, List.suffix_refl x, h⟩

variable {D}

/-- A set converging to `t` in `τ_g` is almost contained in every `Uset A` that contains `t`
(the core of Dow's Theorem 3.5). -/
theorem finite_diff_Uset_of_conv0 [WellFoundedLT ι] [Nonempty ι] {I : Set (List ℕ)}
    {t : List ℕ} (h : Conv0 D I t) (A : Set (List ℕ)) (ht : t ∈ Uset D A) :
    (I \ Uset D A).Finite := by
  have hF : (down I ∩ Lim0 D A).Finite := by
    by_contra hinf
    have : t ∈ Lim0 D (Lim0 D A) :=
      mem_Lim0_of inter_subset_right hinf (h.down.mono inter_subset_left)
    exact ht ⟨t, Lim0_Lim0 A this, List.suffix_refl t⟩
  refine (hF.biUnion fun s hs ↦ h.not_cone s fun hst ↦ ht ⟨s, hs.2, hst⟩).subset ?_
  rintro x ⟨hxI, hxW⟩
  obtain ⟨s, hs, hsx⟩ := not_not.mp hxW
  exact mem_biUnion (x := s) ⟨⟨x, hxI, hsx⟩, hs⟩ ⟨hxI, hsx⟩

/-- Membership in the cofinite filter restricted to `I`. -/
theorem mem_cofinite_inf_principal {X : Type*} {V I : Set X} :
    V ∈ cofinite ⊓ 𝓟 I ↔ (I \ V).Finite := by
  rw [mem_inf_principal, mem_cofinite]
  have : {x | x ∈ I → x ∈ V}ᶜ = I \ V := by
    ext x
    simp
  rw [this]

/-- A set converging to `t` in `τ_g` converges to `t` in `τ`. -/
theorem finite_diff_of_conv0_of_mem_nhds [WellFoundedLT ι] [Nonempty ι] {I : Set (List ℕ)}
    {t : List ℕ} (h : Conv0 D I t) {V : Set (DowSpace D)} (hV : V ∈ @nhds (DowSpace D) _ t) :
    (I \ V).Finite := by
  have hT : Tendsto id (cofinite ⊓ 𝓟 I) (@nhds (DowSpace D) _ t) := by
    refine tendsto_nhds_generateFrom_iff.2 fun V hV htV ↦ ?_
    rw [preimage_id, mem_cofinite_inf_principal]
    rcases hV with ((⟨s, rfl⟩ | ⟨s, rfl⟩) | ⟨α, rfl⟩) | ⟨A, rfl⟩
    · exact h.cone_of_suffix s htV
    · exact (h.not_cone s htV).subset fun y hy ↦ ⟨hy.1, not_not.mp hy.2⟩
    · exact h.U_mem α htV
    · exact finite_diff_Uset_of_conv0 h A htV
  exact mem_cofinite_inf_principal.mp (hT hV)

/-- An infinite set converging to `t` in `τ_g` yields a sequence converging to `t` in `τ`. -/
theorem exists_seq_of_conv0 [WellFoundedLT ι] [Nonempty ι] {I : Set (List ℕ)} {t : List ℕ}
    (h : Conv0 D I t) (hI : I.Infinite) :
    ∃ u : ℕ → DowSpace D, (∀ n, u n ∈ I) ∧ Tendsto u atTop (@nhds (DowSpace D) _ t) := by
  have hinj : Function.Injective fun n ↦ (hI.natEmbedding _ n : List ℕ) :=
    fun a b hab ↦ (hI.natEmbedding _).injective (Subtype.ext hab)
  refine ⟨fun n ↦ (hI.natEmbedding _ n : List ℕ), fun n ↦ (hI.natEmbedding _ n).property, ?_⟩
  intro V hV
  exact eventually_of_finite (((finite_diff_of_conv0_of_mem_nhds h hV).preimage hinj.injOn).subset
    fun n hn ↦ ⟨(hI.natEmbedding _ n).property, hn⟩)

/-- Dow's space is Fréchet–Urysohn (Dow, Theorem 3.5). -/
instance [WellFoundedLT ι] [Nonempty ι] : FrechetUrysohnSpace (DowSpace D) := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  let A' : Set (DowSpace D) := A ∩ cone x
  have hx' : x ∈ @closure (DowSpace D) _ A' := by
    rw [mem_closure_iff] at hx ⊢
    intro o ho hxo
    obtain ⟨y, hyo, hyA⟩ := hx (o ∩ cone x) (ho.inter (isOpen_cone D x))
      ⟨hxo, List.suffix_refl x⟩
    exact ⟨y, hyo.1, hyA, hyo.2⟩
  have hlim : x ∈ Lim0 D A' := by
    by_contra hnot
    have hxU : x ∈ Uset D A' := by
      rintro ⟨s, hs, hsx⟩
      have hxs : x <:+ s := Lim0_subset_cone (D := D) inter_subset_right hs
      have hsx' : s = x := hsx.eq_of_length (le_antisymm hsx.length_le hxs.length_le)
      exact hnot (hsx' ▸ hs)
    rw [mem_closure_iff] at hx'
    obtain ⟨y, hyU, hyA⟩ := hx' _ (isOpen_Uset D A') hxU
    exact hyU ⟨y, subset_Lim0 _ hyA, List.suffix_refl y⟩
  rcases hlim with h | ⟨I, hIA, hIinf, hI⟩
  · exact absurd h.1 hxA
  · obtain ⟨u, hu, hut⟩ := exists_seq_of_conv0 hI hIinf
    exact ⟨u, fun n ↦ (hIA (hu n)).1, hut⟩

/-- Only finitely many immediate successors of a point of an open set lie outside it. -/
theorem finite_cons_not_mem [WellFoundedLT ι] [Nonempty ι] {V : Set (DowSpace D)}
    (hV : IsOpen V) {t : List ℕ} (ht : (t : DowSpace D) ∈ V) :
    {j | ((j :: t : List ℕ) : DowSpace D) ∉ V}.Finite := by
  have hinj : Function.Injective fun j : ℕ ↦ j :: t := fun a b h ↦ (List.cons.inj h).1
  exact ((finite_diff_of_conv0_of_mem_nhds (conv0_cons (D := D) t) (hV.mem_nhds ht)).preimage
    hinj.injOn).subset fun j hj ↦ ⟨mem_range_self j, hj⟩

/-- Dow's Lemma 2.2 for a countable family: no `π`-base of `τ` is countable. -/
theorem not_countable_of_piBase [WellFoundedLT ι] [Nonempty ι] (P : Set (Set (DowSpace D)))
    (hP : ∀ V ∈ P, IsOpen V ∧ V.Nonempty)
    (hcov : ∀ V : Set (DowSpace D), IsOpen V → V.Nonempty → ∃ W ∈ P, W ⊆ V) :
    ¬ P.Countable := by
  intro hPc
  choose Vα hVαP hVαU using fun α ↦
    hcov (U (D.g α) : Set (DowSpace D)) (isOpen_U D α) ⟨[], nil_mem_U _⟩
  have hfib : ∃ V ∈ P, ∀ β, ∃ α, Vα α = V ∧ β ≤ α := by
    by_contra! h
    choose! bd hbd using h
    obtain ⟨β, hβ⟩ := D.exists_upper_bound (hPc.image bd)
    exact absurd (hβ _ (mem_image_of_mem bd (hVαP β))) (not_le.mpr (hbd _ (hVαP β) β rfl))
  obtain ⟨V, hVP, hcof⟩ := hfib
  have hunb := D.unbounded_of_cofinal (Γ := {α | Vα α = V}) hcof
  have hk : ∃ k, ∀ N, ∃ α, Vα α = V ∧ N < D.g α k := by
    by_contra! h
    choose N hN using h
    refine hunb ⟨N, ?_⟩
    rintro _ ⟨α, hα, rfl⟩
    exact Eventually.of_forall fun k ↦ hN k α hα
  obtain ⟨k, hk⟩ := hk
  obtain ⟨hVo, t0, ht0⟩ := hP V hVP
  obtain ⟨B, hB⟩ := (finite_cons_not_mem hVo ht0).bddAbove
  have ht : ((max k (B + 1) :: t0 : List ℕ) : DowSpace D) ∈ V := by
    by_contra hnot
    have := hB hnot
    omega
  set t : List ℕ := max k (B + 1) :: t0 with ht_def
  have hkt : k ≤ idx t := (le_max_left _ _).trans (lt_idx_cons _ _).le
  obtain ⟨B', hB'⟩ := (finite_cons_not_mem hVo ht).bddAbove
  obtain ⟨α, hα, hlt⟩ := hk B'
  have hmem : (((D.g α (idx t) + 1) :: t : List ℕ) : DowSpace D) ∉ V := fun hmem ↦
    cons_not_mem_U (D.g α) t (hVαU α (hα ▸ hmem))
  have := hB' hmem
  have := D.mono α hkt
  omega

/-- Dow's space has uncountable `π`-weight. -/
theorem aleph0_lt_topPiWeight [WellFoundedLT ι] [Nonempty ι] :
    ℵ₀ < topPiWeight (DowSpace D) := by
  unfold topPiWeight
  have hne : {κ : Cardinal | ∃ P : Set (Set (DowSpace D)),
      (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}.Nonempty :=
    ⟨_, {V | IsOpen V ∧ V.Nonempty}, fun V hV ↦ hV,
      fun V hV hne ↦ ⟨V, ⟨hV, hne⟩, subset_rfl⟩, rfl⟩
  obtain ⟨P, hP, hcov, hκ⟩ := csInf_mem hne
  rw [← hκ]
  exact lt_of_not_ge fun h ↦
    not_countable_of_piBase P hP hcov (Cardinal.le_aleph0_iff_set_countable.mp h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1292

end
end _Consolidated_006

-- Source: TbeOp1772/Images.lean
section _Consolidated_007

/-!
# Increasing open covers and the Hurewicz property

Initial finite unions turn every countable open family into an increasing sequence.
An eventual selection from these sequences bounds every continuous Baire-space image, which
gives the Hurewicz covering property through its continuous-image characterization.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function Topology
open TopologyByExample.CardinalCharacteristics
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Replace each entry by its union with the earlier entries in its row. -/
def normalize (V : LuzinGeneric.OpenSequences Z) : Array where
  U n m := ⋃ k ∈ Finset.range (m + 1), (V n k : Set Z)
  op n m := isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ (V n k).isOpen
  mono n _ _ h z hz := by
    obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr ((Finset.mem_range.mp hk).trans_le
      (Nat.succ_le_succ h)), hz⟩

/-- Eventual selections bound every continuous Baire-space image. -/
theorem bounded_images {X : Set Z} (h : ∀ V : LuzinGeneric.OpenSequences Z,
    (normalize V).Covers X → (normalize V).Captures X)
    (f : X → ℕ → ℕ) (hf : Continuous f) : IsEventuallyBounded (range f) := by
  classical
  have ho (n m : ℕ) : IsOpen {z : X | f z n ≤ m} :=
    (isOpen_discrete (Set.Iic m)).preimage ((continuous_apply n).comp hf)
  choose W hW heq using fun n m ↦ isOpen_induced_iff.mp (ho n m)
  let V : LuzinGeneric.OpenSequences Z := fun n m ↦ ⟨W n m, hW n m⟩
  have hv (z : X) (n m : ℕ) : z.val ∈ W n m ↔ f z n ≤ m := Set.ext_iff.mp (heq n m) z
  obtain ⟨g, hg⟩ := h V (fun z hz n ↦ by
    let m := f ⟨z, hz⟩ n
    exact ⟨m, mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_self m),
      (hv ⟨z, hz⟩ n m).mpr le_rfl⟩⟩)
  refine ⟨g, ?_⟩
  rintro _ ⟨z, rfl⟩
  filter_upwards [hg z z.property] with n hn
  obtain ⟨k, hk, hz⟩ := mem_iUnion₂.mp hn
  exact ((hv z n k).mp hz).trans (Nat.le_of_lt_succ (Finset.mem_range.mp hk))

/-- A zero-dimensional real copy inherits the Hurewicz property from bounded images. -/
theorem image_hurewicz {X : Set Z} {S : Set ℝ} (e : X ≃ₜ S) [ZeroDimensionalSpace S]
    (h : ∀ f : X → ℕ → ℕ, Continuous f → IsEventuallyBounded (range f)) :
    OpenProblems.IsHurewiczSpace S := by
  have hh : SelectionPrinciples.Hurewicz S :=
    SelectionPrinciples.hurewicz_of_continuous_images_bounded (fun f hf ↦ by
      have hbound := h (f ∘ e) (hf.comp e.continuous)
      rwa [e.surjective.range_comp] at hbound)
  intro U hU
  obtain ⟨F, hF, hG⟩ := hh U (fun n ↦ (hU n).1) (fun n ↦ (hU n).2)
  exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772

end
end _Consolidated_007

-- Source: TbeOp4200/KeyLemma.lean
section _Consolidated_008

/-!
# The key lemma of Brandenburg and Mysior

Let `Z` split the sequences `ℕ → α` into classes so that every set of the family `fam R` of full
cardinality `λ = #(ℕ → α)` meets every class in `λ` points, and suppose `#R` is below the
cofinality of `λ`. If `g` maps the neighbourhood data `nd Z` continuously into a Hausdorff space
`R`, with limit `ya` at the lower end and `yb` at the upper end, then `ya = yb` (`key`).

This is Lemma 2 of H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (read in full), whose argument we follow: a pigeonhole step in a class near the
lower end gives a value `y0` taken on `λ` diagonal points of that class, and an induction carries
this to every later class, using the separation of `y0` from each other value by disjoint open
sets. The paper concludes through `f(+∞) ∈ V` for every neighbourhood `V` of `f(-∞)`; here the
same contradiction is reached from disjoint neighbourhoods of `ya` and `yb`. In place of the
paper's family of intersections of at most `κ` sets of type `F_σ`, the partition is taken for the
family `fam R` of intersections, indexed by `R`, of countable unions of closed sets described by
sets of finite prefixes, which is all the induction uses.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.BrandenburgMysior

section Prefix

variable {α : Type}

/-- The finite prefixes of the members of a set of sequences. -/
def prefixes (S : Set (ℕ → α)) : Set (List α) := {L | ∃ x ∈ S, L = prefixList L.length x}

/-- A set lies in the closed set described by its prefixes. -/
theorem subset_closedOf_prefixes (S : Set (ℕ → α)) : S ⊆ closedOf (prefixes S) :=
  fun x hx k => ⟨x, hx, by simp [prefixList]⟩

/-- A point of the closure of `S` agrees with some member of `S` on any initial segment. -/
theorem agree_of_mem_closedOf_prefixes {S : Set (ℕ → α)} {z : ℕ → α}
    (hz : z ∈ closedOf (prefixes S)) (k : ℕ) : ∃ x ∈ S, Agree k z x := by
  obtain ⟨x, hx, he⟩ := hz k
  refine ⟨x, hx, fun i hi => ?_⟩
  simp only [prefixList, List.length_ofFn] at he
  have := congrFun (List.ofFn_inj.1 he) ⟨i, hi⟩
  simpa using this

/-- A set of infinite cardinality is nonempty. -/
theorem nonempty_of_mk_eq {S : Set α} {c : Cardinal} (h : #S = c) (hc : ℵ₀ ≤ c) :
    S.Nonempty := by
  rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, h]
  exact (aleph0_pos.trans_le hc).ne'

end Prefix

variable {α R : Type} [TopologicalSpace R] [T2Space R] {Z : (ℕ → α) → ℤ}

/-- The induction step of the key lemma. -/
theorem key_step
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (y0 : R) (l : ℤ) (h : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l})) = #(ℕ → α)) :
    #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1})) = #(ℕ → α) := by
  classical
  -- disjoint open sets separating `y0` from each other value
  have hsep : ∀ y, y ≠ y0 → ∃ W W' : Set R, IsOpen W ∧ IsOpen W' ∧ y0 ∈ W ∧ y ∈ W' ∧
      Disjoint W W' := fun y hy => by
    obtain ⟨W, W', hW, hW', h0, h1, hd⟩ := t2_separation (Ne.symm hy)
    exact ⟨W, W', hW, hW', h0, h1, hd⟩
  choose! W W' hW hW' hW0 hW'1 hWd using hsep
  let A0 : Set (ℕ → α) := {x | g (x, x) = y0} ∩ Z ⁻¹' {l}
  let An : R → ℕ → Set (ℕ → α) := fun y n => {x | x ∈ A0 ∧ ∀ t ∈ U Z n x, g t ∈ W y}
  let c : R → ℕ → Set (List α) := fun y n => if y = y0 then univ else prefixes (An y n)
  have hA0 : A0 ⊆ fam R c := by
    intro x hx
    refine mem_iInter.2 fun y => ?_
    by_cases hy : y = y0
    · exact mem_iUnion.2 ⟨0, fun k => by simp [c, hy]⟩
    · have hgx : g (x, x) = y0 := hx.1
      obtain ⟨n, hn⟩ := hii (x, x) (W y) ((hW y hy).mem_nhds (hgx ▸ hW0 y hy))
      refine mem_iUnion.2 ⟨n, ?_⟩
      simp only [c, hy, ↓reduceIte]
      refine subset_closedOf_prefixes _ ⟨hx, fun t ht => hn t ?_⟩
      rwa [nd_B_diag]
  have hG : #(fam R c) = #(ℕ → α) :=
    le_antisymm (mk_set_le _) (h ▸ mk_le_mk_of_subset hA0)
  have hsub : fam R c ∩ Z ⁻¹' {l + 1} ⊆ {x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1} := by
    rintro z ⟨hzG, hzl⟩
    refine ⟨?_, hzl⟩
    by_contra hy
    set y := g (z, z) with hydef
    have hy' : y ≠ y0 := hy
    have hzc := mem_iInter.1 hzG y
    obtain ⟨n, hn⟩ := mem_iUnion.1 hzc
    simp only [c, hy', ↓reduceIte] at hn
    obtain ⟨m, hm⟩ := hii (z, z) (W' y) ((hW' y hy').mem_nhds (hW'1 y hy'))
    obtain ⟨x, ⟨⟨hx0, hxl⟩, hxW⟩, hxz⟩ :=
      agree_of_mem_closedOf_prefixes hn (max m n)
    have hZx : Z x = l := hxl
    have hZz : Z z = l + 1 := hzl
    have h1 : g (x, z) ∈ W y :=
      hxW _ (horiz_mem_U (by omega) (hxz.symm.mono (le_max_right _ _)))
    have h2 : g (x, z) ∈ W' y := hm _ (by
      rw [nd_B_diag]
      exact vert_mem_U (by omega) (hxz.mono (le_max_left _ _)))
    exact disjoint_left.1 (hWd y hy') h1 h2
  exact le_antisymm (mk_set_le _) ((hZ c hG (l + 1)).symm.le.trans (mk_le_mk_of_subset hsub))

/-- Lemma 2 of Brandenburg and Mysior, for the neighbourhood data `nd Z`. -/
theorem key (hlam : ℵ₀ ≤ #(ℕ → α)) (hcof : #R < (#(ℕ → α)).ord.cof)
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R) (ya yb : R)
    (hi : ∀ V ∈ 𝓝 ya, ∃ n, ∀ s ∈ (nd Z).Um n, g s ∈ V)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (hiii : ∀ V ∈ 𝓝 yb, ∃ n, ∀ s ∈ (nd Z).Up n, g s ∈ V) : ya = yb := by
  by_contra hab
  obtain ⟨V, V', hV, hV', ha, hb, hd⟩ := t2_separation hab
  obtain ⟨n, hn⟩ := hi V (hV.mem_nhds ha)
  obtain ⟨n', hn'⟩ := hiii V' (hV'.mem_nhds hb)
  set i0 : ℤ := -(n : ℤ) - 1
  have hfam : fam R (fun _ _ => (Set.univ : Set (List α))) = Set.univ := by
    ext z
    simp [fam, closedOf]
  have hZi0 : #(↥(Z ⁻¹' {i0})) = #(ℕ → α) := by
    have := hZ (fun _ _ => Set.univ) (by rw [hfam, mk_univ]) i0
    rwa [hfam, univ_inter] at this
  obtain ⟨y0, hy0⟩ := infinite_pigeonhole_card (fun x : ↥(Z ⁻¹' {i0}) => g (x.val, x.val))
    (#(ℕ → α)) hZi0.ge hlam hcof
  have hA : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0})) = #(ℕ → α) := by
    refine le_antisymm (mk_set_le _) (hy0.trans ?_)
    exact mk_le_of_injective (f := fun x => ⟨x.val.val, x.property, x.val.property⟩)
      fun x y he => Subtype.ext (Subtype.ext (by simpa using congrArg Subtype.val he))
  have hall : ∀ k : ℕ, #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0 + k})) = #(ℕ → α) := by
    intro k
    induction k with
    | zero => simpa using hA
    | succ k ih =>
      have := key_step hZ g hii y0 _ ih
      rwa [Nat.cast_succ, ← add_assoc]
  obtain ⟨x, hx1, hx2⟩ := nonempty_of_mk_eq hA hlam
  have hy0V : y0 ∈ V := by
    rw [← (hx1 : g (x, x) = y0)]
    exact hn _ (diag_mem_nd_Um (by rw [(hx2 : Z x = i0)]; omega))
  obtain ⟨x', hx1', hx2'⟩ := nonempty_of_mk_eq (hall (n' + n + 2)) hlam
  have hy0V' : y0 ∈ V' := by
    rw [← (hx1' : g (x', x') = y0)]
    refine hn' _ (diag_mem_nd_Up ?_)
    rw [(hx2' : Z x' = i0 + ((n' + n + 2 : ℕ) : ℤ))]
    push_cast
    omega
  exact disjoint_left.1 hd hy0V hy0V'

end TopologyByExample.BrandenburgMysior

end
end _Consolidated_008

-- Source: TbeOp4715/Bridge.lean
section _Consolidated_009

/-!
# `π`-weight and density: attainment lemmas

The `π`-weight `topPiWeight X` and the density `topDensity X` of the open-problem catalogue are
infima of cardinals; since cardinals are well-ordered, both are attained. This file records the
attainment and the comparison lemmas used by the Juhász–Shelah theorem: a dense subset of a dense
subspace is dense in the whole space, and a dense subspace `Y` has density at most the `π`-weight.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4715

open Set Cardinal TopologyByExample.OpenProblems

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The `π`-weight is attained by some `π`-base. -/
theorem exists_isPiBase_mk_eq_topPiWeight :
    ∃ P : Set (Set X), IsPiBase P ∧ #P = topPiWeight X := by
  have hne : {κ : Cardinal.{u} | ∃ P : Set (Set X), (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
      (∀ V, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧ #P = κ}.Nonempty :=
    ⟨_, openNonempty X, fun U hU ↦ hU, fun V hV hVne ↦ ⟨V, ⟨hV, hVne⟩, le_rfl⟩, rfl⟩
  obtain ⟨P, h1, h2, h3⟩ := csInf_mem hne
  exact ⟨P, ⟨h1, h2⟩, h3⟩

/-- Every `π`-base has at least `topPiWeight X` members. -/
theorem topPiWeight_le_mk {P : Set (Set X)} (hP : IsPiBase P) : topPiWeight X ≤ #P :=
  csInf_le' ⟨P, hP.1, hP.2, rfl⟩

/-- The density is attained by some dense subset. -/
theorem exists_dense_mk_eq_topDensity (Y : Type u) [TopologicalSpace Y] :
    ∃ D : Set Y, Dense D ∧ #D = topDensity Y := by
  have hne : {κ : Cardinal.{u} | ∃ D : Set Y, Dense D ∧ #D = κ}.Nonempty :=
    ⟨_, univ, dense_univ, rfl⟩
  exact csInf_mem hne

/-- A dense subset has at least `topDensity` members. -/
theorem topDensity_le_mk {Y : Type u} [TopologicalSpace Y] {D : Set Y} (hD : Dense D) :
    topDensity Y ≤ #D :=
  csInf_le' ⟨D, hD, rfl⟩

/-- A dense subset of a dense subspace is dense in the whole space. -/
theorem Dense.dense_image_subtypeVal {Y : Set X} (hY : Dense Y) {D : Set Y} (hD : Dense D) :
    Dense (Subtype.val '' D) :=
  hY.denseRange_subtypeVal.dense_image continuous_subtypeVal hD

/-- A dense subspace has density at most the `π`-weight. -/
theorem topDensity_le_topPiWeight {Y : Set X} (hY : Dense Y) : topDensity Y ≤ topPiWeight X := by
  obtain ⟨P, hP, hPc⟩ := exists_isPiBase_mk_eq_topPiWeight (X := X)
  have hpick : ∀ U : P, ∃ y : Y, (y : X) ∈ (U : Set X) := fun U ↦ by
    obtain ⟨y, hyU, hyY⟩ := hY.inter_open_nonempty _ (hP.1 _ U.property).1
      (hP.1 _ U.property).2
    exact ⟨⟨y, hyY⟩, hyU⟩
  choose pick hpick using hpick
  have hD : Dense (range pick) := by
    rw [dense_iff_inter_open]
    rintro V hV ⟨v, hv⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hV
    obtain ⟨U, hU, hUW⟩ := hP.2 W hW ⟨v, hv⟩
    exact ⟨pick ⟨U, hU⟩, hUW (hpick ⟨U, hU⟩), mem_range_self _⟩
  exact (topDensity_le_mk hD).trans (mk_range_le.trans hPc.le)

end TopologyByExample.OpenProblems.Solutions.TbeOp4715

end
end _Consolidated_009

-- Source: WeakSelections/Order.lean
section _Consolidated_010

/-!
# Weak orderability from ray-local uniformity

Let `R` be a tournament on `X` (`Basic.lean`) whose closed rays `{y | R y x}` and `{y | R x y}`
are closed, and which is ray-locally uniform in both directions (`RayLU R` and `RayLU (flip R)`,
`RayUniform.lean`). Then `X` is weakly orderable (`isWeaklyOrderable_of_rayLU`).

This is Steps 1 and 2 of the Motooka–Yamauchi proof of the van Mill–Wattel theorem
(K. Motooka and T. Yamauchi, *Another proof of a theorem of van Mill and Wattel on weak
selections*, Colloq. Math. 152 (2018), Thm 3.1, as cited by Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 2.5). The Colloquium Mathematicum paper
was not read. We read only the authors' announcement (in Japanese) in RIMS Kôkyûroku 2064
(2018), which carries out Steps 1 and 2 for locally uniform weak selections, states in its
Thm 4.4 that the same argument applies to selection-local uniformity, states Facts 3.1–3.5,
proves Facts 3.2, 3.3 and 3.5, and gives only a proof sketch for Fact 3.4. The proofs of
Fact 3.4 below (`not_le_of_mem_PU`, `le_of_mem_closure`) are a reconstruction from that sketch,
made for this file. The hypothesis of the source is local uniformity with respect to the
selection topology; the argument uses it only at the open rays, which is what `RayLU` states.

Fix a well-order `r` of `X`. By recursion along `r` we define closed sets `L x` and `U x`
(formula (3.1) of the source): with `E x` the set of `y` before `x` with `x ∈ U y`, and `F x` the
set of `y` before `x` with `x ∈ L y`,

* `L x = ((⋃ y ∈ E x, L y) ∪ {z | R z x}) \ ⋃ y ∈ F x, U y`,
* `U x = ((⋃ y ∈ F x, U y) ∪ {z | R x z}) \ ⋃ y ∈ E x, L y`.

The formula for `U` is the formula for `L` for the reversed tournament `flip R` with the roles
of `L` and `U` exchanged; every statement about `U` is obtained from the one about `L` this way.
By induction along `r`, `L x ∪ U x = X`, `L x ∩ U x = {x}`, and both sets are closed. Then
`x ≤ y :↔ x ∈ L y` is a linear order whose closed rays `L x` and `U x` are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X]

section Formula

variable (R r : X → X → Prop)

/-- The union of the sets `L y` over the points `y` before `x` with `x ∈ U y`. -/
def PL (L U : X → Set X) (x : X) : Set X := ⋃ y ∈ {y | r y x ∧ x ∈ U y}, L y

/-- The recursion formula for `L x`; the formula for `U x` is `Lf (flip R) r U L x`. -/
def Lf (L U : X → Set X) (x : X) : Set X := (PL r L U x ∪ {z | R z x}) \ PL r U L x

variable {R r}

omit [TopologicalSpace X] in
/-- Membership in `PL`. -/
theorem mem_PL {L U : X → Set X} {x z : X} :
    z ∈ PL r L U x ↔ ∃ y, r y x ∧ x ∈ U y ∧ z ∈ L y := by
  simp [PL, and_assoc]

omit [TopologicalSpace X] in
/-- `PL` at `x` only depends on the values before `x`. -/
theorem PL_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : PL r L U x = PL r L' U' x := by
  ext z
  simp only [mem_PL]
  constructor
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, hU y hy ▸ h1, hL y hy ▸ h2⟩
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, (hU y hy).symm ▸ h1, (hL y hy).symm ▸ h2⟩

omit [TopologicalSpace X] in
/-- The recursion formula at `x` only depends on the values before `x`. -/
theorem Lf_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : Lf R r L U x = Lf R r L' U' x := by
  simp only [Lf, PL_congr hL hU, PL_congr hU hL]

end Formula

section Stage

variable {R r : X → X → Prop}

/-- The invariants of a single point `y`: condition (1) of the source, the recursion equations
for `L y` and `U y`, and closedness. -/
structure Ok (R r : X → X → Prop) (L U : X → Set X) (y : X) : Prop where
  /-- `L y ∪ U y` is everything. -/
  cover : ∀ z, z ∈ L y ∨ z ∈ U y
  /-- `L y ∩ U y ⊆ {y}`. -/
  inter : ∀ z, z ∈ L y → z ∈ U y → z = y
  /-- `y ∈ L y`. -/
  memL : y ∈ L y
  /-- `y ∈ U y`. -/
  memU : y ∈ U y
  /-- The recursion equation for `L y`. -/
  eqL : L y = Lf R r L U y
  /-- The recursion equation for `U y`. -/
  eqU : U y = Lf (flip R) r U L y
  /-- `L y` is closed. -/
  closedL : IsClosed (L y)
  /-- `U y` is closed. -/
  closedU : IsClosed (U y)

/-- The invariants are symmetric under reversing `R` and exchanging `L` and `U`. -/
theorem Ok.swap {L U : X → Set X} {y : X} (h : Ok R r L U y) : Ok (flip R) r U L y :=
  ⟨fun z => (h.cover z).symm, fun z h1 h2 => h.inter z h2 h1, h.memU, h.memL, h.eqU, h.eqL,
    h.closedU, h.closedL⟩

/-- Outside `U y` means inside `L y` and different from `y`. -/
theorem Ok.compl_U {L U : X → Set X} {y : X} (h : Ok R r L U y) (z : X) :
    z ∉ U y ↔ z ∈ L y ∧ z ≠ y := by
  constructor
  · intro hz
    exact ⟨(h.cover z).resolve_right hz, fun e => hz (e ▸ h.memU)⟩
  · rintro ⟨hz, hne⟩ hzU
    exact hne (h.inter z hz hzU)

variable [IsWellOrder X r] {L U : X → Set X}

omit [IsWellOrder X r] in
/-- Condition (2) of the source, for a point `z` after `y`. -/
theorem D2 {y z w : X} (hyz : r y z) (hy : Ok R r L U y) (hz : Ok R r L U z) (hzy : z ∈ L y)
    (hw : w ∈ L z) : w ∈ L y ∧ w ≠ y := by
  rw [hz.eqL] at hw
  refine (hy.compl_U w).1 fun hwU => hw.2 ?_
  exact mem_PL.2 ⟨y, hyz, hzy, hwU⟩

/-- Nesting of the sets `L`: if `y ∈ L z` and `y ≠ z`, then `L y ⊆ L z \ {z}`. -/
theorem N1 {y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hyz : y ∈ L z) (hne : y ≠ z)
    (hw : w ∈ L y) : w ∈ L z ∧ w ≠ z := by
  rcases trichotomous_of r y z with h | h | h
  · have hzU : z ∈ U y := by
      by_contra hzU
      have := D2 h hy hz ((hy.cover z).resolve_right hzU) hyz
      exact this.2 rfl
    have hD3 := fun w' (hw' : w' ∈ U z) => D2 (R := flip R) h hy.swap hz.swap hzU hw'
    refine (hz.compl_U w).1 fun hwU => ?_
    have := hD3 w hwU
    exact this.2 (hy.inter w hw this.1)
  · exact absurd h hne
  · exact D2 h hz hy hyz hw

/-- The sets `L y` (for `y` with `x ∈ U y`) and `U z` (for `z` with `x ∈ L z`) are disjoint
(Fact 3.2 (ii) of the source). -/
theorem disjoint_LU {x y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hryx : r y x)
    (hxU : x ∈ U y) (hxL : x ∈ L z) (hwL : w ∈ L y) (hwU : w ∈ U z) : False := by
  have hne : y ≠ z := by
    rintro rfl
    have := hy.inter x hxL hxU
    subst this
    exact irrefl _ hryx
  rcases hz.cover y with h | h
  · have := N1 hy hz h hne hwL
    exact this.2 (hz.inter w this.1 hwU)
  · have := N1 (R := flip R) hy.swap hz.swap h hne hxU
    exact this.2 (hz.inter x hxL this.1)

/-- `PL` and its dual `PU` are disjoint. -/
theorem disjoint_PL {x w : X} (hbelow : ∀ y, r y x → Ok R r L U y) (h1 : w ∈ PL r L U x)
    (h2 : w ∈ PL r U L x) : False := by
  obtain ⟨y, hyx, hxU, hwL⟩ := mem_PL.1 h1
  obtain ⟨z, hzx, hxL, hwU⟩ := mem_PL.1 h2
  exact disjoint_LU (hbelow y hyx) (hbelow z hzx) hyx hxU hxL hwL hwU

/-- `x` itself lies outside `PL` (Fact 3.2 (iii) of the source). -/
theorem not_mem_PL {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) : x ∉ PL r L U x := by
  intro h
  obtain ⟨y, hyx, hxU, hxL⟩ := mem_PL.1 h
  have := (hbelow y hyx).inter x hxL hxU
  subst this
  exact irrefl _ hyx

/-- Condition (1) of the source at the new point `x`: covering. -/
theorem cover_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) (w : X) :
    w ∈ Lf R r L U x ∨ w ∈ Lf (flip R) r U L x := by
  by_cases h1 : w ∈ PL r L U x
  · exact Or.inl ⟨Or.inl h1, fun h2 => disjoint_PL hbelow h1 h2⟩
  by_cases h2 : w ∈ PL r U L x
  · exact Or.inr ⟨Or.inl h2, h1⟩
  rcases hR.total w x with h | h
  · exact Or.inl ⟨Or.inr h, h2⟩
  · exact Or.inr ⟨Or.inr h, h1⟩

omit [TopologicalSpace X] [IsWellOrder X r] in
/-- Condition (1) of the source at the new point `x`: intersection. -/
theorem inter_step (hR : IsTourn R) {x w : X} (h1 : w ∈ Lf R r L U x)
    (h2 : w ∈ Lf (flip R) r U L x) : w = x := by
  rcases h1 with ⟨h1 | h1, h1'⟩
  · exact absurd h1 h2.2
  rcases h2 with ⟨h2 | h2, -⟩
  · exact absurd h2 h1'
  exact hR.antisymm _ _ h1 h2

/-- The new point `x` lies in the new set `L x`. -/
theorem self_mem_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) :
    x ∈ Lf R r L U x :=
  ⟨Or.inr (hR.refl x), not_mem_PL (L := U) (U := L) fun y hy => (hbelow y hy).swap⟩

omit [IsWellOrder X r] in
/-- A point of `U z`, for `z` before `x` with `x ∈ L z`, other than `z` itself, lies in the
interior of `PU`. -/
theorem mem_interior_PU {x z a : X} (hz : Ok R r L U z) (hzx : r z x) (hxL : x ∈ L z)
    (haU : a ∈ U z) (hne : a ≠ z) : a ∈ interior (PL r U L x) := by
  refine mem_interior.2 ⟨(L z)ᶜ, fun w hw => ?_, hz.closedL.isOpen_compl, ?_⟩
  · exact mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hw⟩
  · intro haL
    exact hne (hz.inter a haL haU)

/-- Fact 3.4 (i) of the source: a point of `PU` outside its interior is not below `x`. -/
theorem not_le_of_mem_PU (hR : IsTourn R) {x a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (ha : a ∈ PL r U L x) (hint : a ∉ interior (PL r U L x)) : ¬ R a x := by
  obtain ⟨z, hzx, hxL, haU⟩ := mem_PL.1 ha
  have hz := hbelow z hzx
  have haz : a = z := by
    by_contra hne
    exact hint (mem_interior_PU hz hzx hxL haU hne)
  subst haz
  intro hax
  have hxa : R x a := by
    have hx := hxL
    rw [hz.eqL] at hx
    rcases hx with ⟨hx | hx, -⟩
    · exfalso
      obtain ⟨y, hya, haU', hxLy⟩ := mem_PL.1 hx
      have hyx : r y x := _root_.trans hya hzx
      have hne : a ≠ y := fun e => irrefl _ (e ▸ hya)
      exact hint (mem_interior_PU (hbelow y hyx) hyx hxLy haU' hne)
    · exact hx
  have := hR.antisymm _ _ hax hxa
  subst this
  exact irrefl _ hzx

/-- A point in the closure of `PL` which lies in some `U z` with `z` before `x` and `x ∈ L z`
equals `z`. -/
theorem eq_of_mem_closure {x z a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (hcl : a ∈ closure (PL r L U x)) (hzx : r z x) (hxL : x ∈ L z) (haU : a ∈ U z) : a = z := by
  by_contra hne
  have hz := hbelow z hzx
  obtain ⟨w, hwU, hwP⟩ := mem_closure_iff.1 hcl (L z)ᶜ hz.closedL.isOpen_compl
    fun haL => hne (hz.inter a haL haU)
  exact disjoint_PL hbelow hwP (mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hwU⟩)

/-- Fact 3.4 (ii) of the source: a point in the closure of `PL` but not in `PL` is below `x`. -/
theorem le_of_mem_closure (hR : IsTourn R) (hLU : RayLU R) {x a : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) (hcl : a ∈ closure (PL r L U x))
    (ha : a ∉ PL r L U x) : R a x := by
  by_contra hax
  obtain ⟨hxa, hne⟩ := hR.not_iff.1 hax
  obtain ⟨V, hV, hVp⟩ := hLU x a hxa hne
  obtain ⟨z₀', hz₀'V, hz₀'P⟩ := mem_closure_iff_nhds.1 hcl V hV
  obtain ⟨y₁, hy₁x, hxU₁, hz₁⟩ := mem_PL.1 hz₀'P
  -- the `r`-least `y ∈ E x` with `V ∩ L y` nonempty
  set S : Set X := {y | (r y x ∧ x ∈ U y) ∧ (V ∩ L y).Nonempty}
  obtain ⟨y₀, ⟨⟨hy₀x, hxU₀⟩, z₀, hz₀V, hz₀L⟩, hmin⟩ :=
    (IsWellOrder.wf (r := r)).has_min S ⟨y₁, ⟨hy₁x, hxU₁⟩, z₀', hz₀'V, hz₁⟩
  have hy₀ := hbelow y₀ hy₀x
  -- `L y₀ ⊆ L y` whenever `y` is before `y₀` with `y₀ ∈ L y`
  have hsub : ∀ y, r y y₀ → y₀ ∈ L y → z₀ ∈ L y := fun y hy hy₀L =>
    (D2 hy (hbelow y (_root_.trans hy hy₀x)) hy₀ hy₀L hz₀L).1
  -- a `y` before `y₀` with `z₀ ∈ L y` cannot have `x ∈ U y`
  have hnotE : ∀ y, r y y₀ → z₀ ∈ L y → x ∈ U y → False := fun y hy hz hxU =>
    hmin y ⟨⟨_root_.trans hy hy₀x, hxU⟩, z₀, hz₀V, hz⟩ hy
  -- (α) `z₀` is below `y₀`
  have hα : R z₀ y₀ := by
    have h := hz₀L
    rw [hy₀.eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀U, hz₀Ly⟩ := mem_PL.1 h
      have hy := hbelow y (_root_.trans hyy₀ hy₀x)
      have := D2 (R := flip R) hyy₀ hy.swap hy₀.swap hy₀U hxU₀
      exact hnotE y hyy₀ hz₀Ly this.1
    · exact h
  -- (β) `y₀` is below `x`
  have hβ : R y₀ x := by
    have h := hxU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀L, hxUy⟩ := mem_PL.1 h
      exact hnotE y hyy₀ (hsub y hyy₀ hy₀L) hxUy
    · exact h
  -- (γ) `a` is strictly below `y₀`
  have hγ : R a y₀ ∧ a ≠ y₀ := by
    rcases hVp y₀ hβ with h | h
    · exact absurd (hR.antisymm _ _ (h z₀ hz₀V).1 hα) (h z₀ hz₀V).2
    · exact h a (mem_of_mem_nhds hV)
  -- (δ) `a ∈ U y`, for some `y` before `y₀` with `y₀ ∈ L y`
  have haL₀ : a ∉ L y₀ := fun h => ha (mem_PL.2 ⟨y₀, hy₀x, hxU₀, h⟩)
  have haU₀ : a ∈ U y₀ := (hy₀.cover a).resolve_left haL₀
  have hδ : ∃ y, r y y₀ ∧ y₀ ∈ L y ∧ a ∈ U y := by
    have h := haU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exact mem_PL.1 h
    · exact absurd (hR.antisymm _ _ hγ.1 h) hγ.2
  obtain ⟨y, hyy₀, hy₀L, haU⟩ := hδ
  have hyx : r y x := _root_.trans hyy₀ hy₀x
  -- (ε) `x ∈ L y`
  have hε : x ∈ L y := by
    rcases (hbelow y hyx).cover x with h | h
    · exact h
    · exact (hnotE y hyy₀ (hsub y hyy₀ hy₀L) h).elim
  -- (ζ) `a = y`
  have hζ := eq_of_mem_closure hbelow hcl hyx hε haU
  subst hζ
  -- (η) `y₀` is below `a`
  have hη : R y₀ a := by
    have h := hy₀L
    rw [(hbelow a hyx).eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨z, hza, haUz, hy₀Lz⟩ := mem_PL.1 h
      have hzy₀ : r z y₀ := _root_.trans hza hyy₀
      have hzx : r z x := _root_.trans hzy₀ hy₀x
      have hxLz : x ∈ L z := by
        rcases (hbelow z hzx).cover x with h' | h'
        · exact h'
        · exact (hnotE z hzy₀ (hsub z hzy₀ hy₀Lz) h').elim
      have := eq_of_mem_closure hbelow hcl hzx hxLz haUz
      subst this
      exact irrefl _ hza
    · exact h
  exact hγ.2 (hR.antisymm _ _ hγ.1 hη)

/-- Fact 3.5 of the source: the new set `L x` is closed. -/
theorem isClosed_step (hR : IsTourn R) (hS : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R) {x : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) : IsClosed (Lf R r L U x) := by
  have heq : Lf R r L U x =
      (closure (PL r L U x) ∪ {z | R z x}) \ interior (PL r U L x) := by
    ext w
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1.imp_left (fun h => subset_closure h), fun h => h2 (interior_subset h)⟩
    · rintro ⟨h1, h2⟩
      have hnPU : w ∉ PL r U L x := by
        intro hw
        have hn := not_le_of_mem_PU hR hbelow hw h2
        have hcl : w ∈ closure (PL r L U x) := h1.resolve_right hn
        exact hn (le_of_mem_closure hR hLU hbelow hcl fun h => disjoint_PL hbelow h hw)
      refine ⟨?_, hnPU⟩
      by_cases hw : w ∈ PL r L U x
      · exact Or.inl hw
      · rcases h1 with h1 | h1
        · exact Or.inr (le_of_mem_closure hR hLU hbelow h1 hw)
        · exact Or.inr h1
  rw [heq]
  exact (isClosed_closure.union (hS x)).sdiff isOpen_interior

end Stage

section Construction

/-- The pair `(L x, U x)`, defined by well-founded recursion along `r`. -/
noncomputable def LU (R r : X → X → Prop) [IsWellOrder X r] :
    X → Set X × Set X :=
  (IsWellOrder.wf (r := r)).fix fun x IH =>
    letI := Classical.propDecidable
    (Lf R r (fun y => if h : r y x then (IH y h).1 else ∅)
        (fun y => if h : r y x then (IH y h).2 else ∅) x,
      Lf (flip R) r (fun y => if h : r y x then (IH y h).2 else ∅)
        (fun y => if h : r y x then (IH y h).1 else ∅) x)

/-- The recursively defined set `L x`. -/
noncomputable def Lset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).1

/-- The recursively defined set `U x`. -/
noncomputable def Uset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).2

omit [TopologicalSpace X] in
/-- The unfolding equation of the recursion. -/
theorem LU_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) : LU R r x =
    (Lf R r (Lset R r) (Uset R r) x, Lf (flip R) r (Uset R r) (Lset R r) x) := by
  rw [LU, WellFounded.fix_eq]
  have h1 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).1 else ∅) = Lset R r y := fun y hy => by
    simp [hy, Lset]
  have h2 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).2 else ∅) = Uset R r y := fun y hy => by
    simp [hy, Uset]
  exact Prod.ext (Lf_congr h1 h2) (Lf_congr h2 h1)

omit [TopologicalSpace X] in
/-- The recursion equation for `L x`. -/
theorem Lset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Lset R r x = Lf R r (Lset R r) (Uset R r) x := by
  rw [Lset, LU_eq]

omit [TopologicalSpace X] in
/-- The recursion equation for `U x`. -/
theorem Uset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Uset R r x = Lf (flip R) r (Uset R r) (Lset R r) x := by
  rw [Uset, LU_eq]

/-- Every point satisfies all the invariants. -/
theorem ok_all {R r : X → X → Prop} [IsWellOrder X r] (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x})
    (hLU : RayLU R) (hLU' : RayLU (flip R)) (x : X) : Ok R r (Lset R r) (Uset R r) x := by
  induction x using (IsWellOrder.wf (r := r)).induction with
  | _ x ih =>
    have hb' : ∀ y, r y x → Ok (flip R) r (Uset R r) (Lset R r) y := fun y hy => (ih y hy).swap
    refine ⟨fun w => ?_, fun w h1 h2 => ?_, ?_, ?_, Lset_eq R r x, Uset_eq R r x, ?_, ?_⟩
    · rw [Lset_eq, Uset_eq]; exact cover_step hR ih w
    · rw [Lset_eq] at h1; rw [Uset_eq] at h2; exact inter_step hR h1 h2
    · rw [Lset_eq]; exact self_mem_step hR ih
    · rw [Uset_eq]; exact self_mem_step hR.flip hb'
    · rw [Lset_eq]; exact isClosed_step hR hB hLU ih
    · rw [Uset_eq]; exact isClosed_step hR.flip hA hLU' hb'

end Construction

/-- **Motooka–Yamauchi.** A tournament with closed closed rays which is ray-locally uniform in
both directions makes the space weakly orderable. -/
theorem isWeaklyOrderable_of_rayLU {R : X → X → Prop} (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R)
    (hLU' : RayLU (flip R)) : TopologyByExample.OpenProblems.IsWeaklyOrderable X := by
  classical
  let r : X → X → Prop := WellOrderingRel
  have hok := ok_all (r := r) hR hA hB hLU hLU'
  set L := Lset R r
  set U := Uset R r
  have hnest : ∀ y z w, y ∈ L z → w ∈ L y → w ∈ L z := fun y z w hyz hw => by
    by_cases hne : y = z
    · exact hne ▸ hw
    · exact (N1 (hok y) (hok z) hyz hne hw).1
  have hanti : ∀ y z, y ∈ L z → z ∈ L y → y = z := fun y z h1 h2 => by
    by_contra hne
    exact (N1 (hok y) (hok z) h1 hne h2).2 rfl
  have htotal : ∀ y z, y ∈ L z ∨ z ∈ L y := fun y z => by
    by_cases h : y ∈ L z
    · exact Or.inl h
    · right
      have hyU : y ∈ U z := ((hok z).cover y).resolve_left h
      have hne : y ≠ z := fun e => h (e ▸ (hok z).memL)
      by_contra hz
      have := N1 (R := flip R) (hok y).swap (hok z).swap hyU hne
        (((hok y).cover z).resolve_left hz)
      exact this.2 rfl
  let o : LinearOrder X :=
    { le := fun y z => y ∈ L z
      le_refl := fun y => (hok y).memL
      le_trans := fun y z w h1 h2 => hnest z w y h2 h1
      le_antisymm := hanti
      le_total := htotal
      toDecidableLE := Classical.decRel _ }
  refine ⟨o, fun a => ⟨?_, ?_⟩⟩
  · have : {y | o.lt y a} = (U a)ᶜ := by
      ext y
      change (y ∈ L a ∧ a ∉ L y) ↔ y ∉ U a
      rw [(hok a).compl_U]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun e => h2 (e ▸ (hok y).memL)⟩
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun h => h2 (hanti y a h1 h)⟩
    rw [this]
    exact (hok a).closedU.isOpen_compl
  · have : {y | o.lt a y} = (L a)ᶜ := by
      ext y
      change (a ∈ L y ∧ y ∉ L a) ↔ y ∉ L a
      exact ⟨fun h => h.2, fun h => ⟨(htotal a y).resolve_right h, h⟩⟩
    rw [this]
    exact (hok a).closedL.isOpen_compl

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end
end _Consolidated_010

-- Source: TbeOp2435/Construction.lean
section _Consolidated_011

/-!
# Shakhmatov's dense subgroup of a symmetric group whose countable subsets are discrete

This file carries out, for `κ = ω₁`, the construction in §3 of D. Shakhmatov, *Convergent
sequences in minimal groups* (arXiv:0901.0175): a subgroup `Γ` of `Equiv.Perm X`, dense in the
topology of pointwise convergence, in which every countable subset is discrete.

Let `W` be the initial ordinal of `ℵ₁`, viewed as a type. The set `X` is the disjoint union of
copies of the free group `FreeGroup ℕ`, one layer for each `γ : W`. A generator is a pair
`(α, s)` of `α : W` and a finite set `s` of pairs of points in the layers below `α`; for each
layer `γ ≥ α` the countably many generators with first coordinate `≤ γ` are numbered injectively
by `j γ`. The permutation `f (α, s)` acts below `α` as a fixed permutation of the lower layers
extending the partial map `s` (when one exists), and on each layer `γ ≥ α` as left
multiplication by the free generator `j γ (α, s)`. The group `Γ` is generated by these
permutations.

Compared with Shakhmatov's text, we use the alphabet `ℕ` in every layer (rather than the ordinal
`γ`), and we index generators directly by finite partial maps (rather than enumerating finitary
permutations by ordinals below `α`); the arguments are those of his Claims 2–6.

* Claim 2 (`thetaLe_apply_layer`): a word in generators with first coordinate `≤ γ` acts on the
  layer `γ` as left multiplication by its image under `J γ = FreeGroup.map (j γ)`.
* Claims 3–4 (`eq_of_apply_base_eq`): on the subgroup `Γ γ` generated by these generators, the map
  `g ↦ g (γ, 1)` is injective, since `J γ` is injective.
* Claim 5 (`exists_le_rangeLe`): every countable subset of `Γ` lies in some `Γ γ`.
* Claim 6 (`isPointwiseDense_gamma`): `Γ` is dense.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Equiv Equiv.Perm
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

/-! ### The index type `W = ω₁` -/

/-- The initial ordinal of `ℵ₁`, as a type. -/
abbrev W : Type := (Cardinal.aleph.{0} 1).ord.ToType

/-- Each initial segment of `W` is countable. -/
theorem countable_Iio (w : W) : (Iio w).Countable := by
  have h : #(Iio w) < #W :=
    Cardinal.mk_Iio_lt w (by rw [Cardinal.mk_ord_toType, Ordinal.type_toType])
  rw [Cardinal.mk_ord_toType, Cardinal.lt_aleph_one_iff] at h
  exact Cardinal.le_aleph0_iff_set_countable.1 h

theorem countable_Iic (w : W) : (Iic w).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio w).insert w

/-- `W` is uncountable. -/
theorem not_countable_W : ¬ Countable W := by
  intro h
  have := Cardinal.mk_le_aleph0 (α := W)
  rw [Cardinal.mk_ord_toType] at this
  exact (not_le.2 Cardinal.aleph0_lt_aleph_one) this

/-- A countable subset of `W` is strictly bounded above. -/
theorem exists_gt_of_countable {s : Set W} (hs : s.Countable) : ∃ a, ∀ x ∈ s, x < a := by
  by_contra! H
  apply not_countable_W
  rw [← countable_univ_iff]
  refine (hs.biUnion fun x _ => countable_Iic x).mono fun y _ => ?_
  obtain ⟨x, hx, hxy⟩ := H y
  exact mem_biUnion hx hxy

instance : Nonempty W := ⟨Classical.choice (by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_W inferInstance)⟩

/-! ### The space `X` and the generators -/

/-- The underlying set: one copy of `FreeGroup ℕ` for each `γ : W`. -/
abbrev X : Type := Σ _ : W, FreeGroup ℕ

/-- The points in the layers below `α`. -/
abbrev Below (α : W) : Type := {x : X // x.1 < α}

instance (α : W) : Countable (Below α) := by
  have : Countable (Iio α) := (countable_Iio α).to_subtype
  let e : Below α → Σ γ : Iio α, FreeGroup ℕ := fun x => ⟨⟨x.val.1, x.property⟩, x.val.2⟩
  refine Function.Injective.countable (f := e) ?_
  rintro ⟨⟨γ, v⟩, hγ⟩ ⟨⟨γ', v'⟩, hγ'⟩ h
  simp only [e, Sigma.mk.inj_iff] at h
  obtain ⟨h1, h2⟩ := h
  cases congrArg Subtype.val h1
  cases eq_of_heq h2
  rfl

instance : Infinite X :=
  Infinite.of_injective (fun v : FreeGroup ℕ => (⟨Classical.arbitrary W, v⟩ : X))
  fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.1 h).2

/-- The generators: a stage `α` and a finite partial map on the layers below `α`. -/
abbrev Gen : Type := Σ α : W, Finset (Below α × Below α)

/-- The generators with stage at most `γ`. -/
abbrev GenLe (γ : W) : Type := {g : Gen // g.1 ≤ γ}

instance (γ : W) : Countable (GenLe γ) := by
  have : Countable (Iic γ) := (countable_Iic γ).to_subtype
  let e : GenLe γ → Σ α : Iic γ, Finset (Below α × Below α) :=
    fun g => ⟨⟨g.val.1, g.property⟩, g.val.2⟩
  refine Function.Injective.countable (f := e) ?_
  rintro ⟨⟨α, s⟩, hα⟩ ⟨⟨α', s'⟩, hα'⟩ h
  simp only [e, Sigma.mk.inj_iff] at h
  obtain ⟨h1, h2⟩ := h
  cases congrArg Subtype.val h1
  cases eq_of_heq h2
  rfl

/-- An injective numbering of the generators with stage at most `γ`. -/
def j (γ : W) : GenLe γ → ℕ := Classical.choose (exists_injective_nat (GenLe γ))

theorem j_injective (γ : W) : Function.Injective (j γ) :=
  Classical.choose_spec (exists_injective_nat (GenLe γ))

open scoped Classical in
/-- A permutation of the lower layers extending the finite partial map `s`, if there is one. -/
def ext (α : W) (s : Finset (Below α × Below α)) : Perm (Below α) :=
  if h : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2 then Classical.choose h else 1

theorem ext_spec {α : W} {s : Finset (Below α × Below α)}
    (h : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2) : ∀ q ∈ s, ext α s q.1 = q.2 := by
  classical
  unfold ext
  split_ifs
  exact Classical.choose_spec h

/-- The layer part of a generator: left multiplication by `j γ g` on each layer `γ ≥ g.1`. -/
def layerPerm (g : Gen) : Perm X :=
  Equiv.sigmaCongrRight fun γ =>
    if h : g.1 ≤ γ then Equiv.mulLeft (FreeGroup.of (j γ ⟨g, h⟩)) else Equiv.refl _

theorem layerPerm_apply_of_le (g : Gen) {γ : W} (h : g.1 ≤ γ) (v : FreeGroup ℕ) :
    layerPerm g ⟨γ, v⟩ = ⟨γ, FreeGroup.of (j γ ⟨g, h⟩) * v⟩ := by
  simp [layerPerm, h]

theorem layerPerm_apply_of_lt (g : Gen) {γ : W} (h : γ < g.1) (v : FreeGroup ℕ) :
    layerPerm g ⟨γ, v⟩ = ⟨γ, v⟩ := by
  simp [layerPerm, not_le.2 h]

/-- The permutation of `X` attached to a generator. -/
def f (g : Gen) : Perm X := ofSubtype (ext g.1 g.2) * layerPerm g

theorem f_apply_of_le (g : Gen) {γ : W} (h : g.1 ≤ γ) (v : FreeGroup ℕ) :
    f g ⟨γ, v⟩ = ⟨γ, FreeGroup.of (j γ ⟨g, h⟩) * v⟩ := by
  rw [f, Perm.coe_mul, Function.comp_apply, layerPerm_apply_of_le g h]
  exact ofSubtype_apply_of_not_mem _ (not_lt.2 h)

theorem f_apply_of_lt (g : Gen) (x : Below g.1) : f g x = ext g.1 g.2 x := by
  obtain ⟨⟨γ, v⟩, hγ⟩ := x
  rw [f, Perm.coe_mul, Function.comp_apply, layerPerm_apply_of_lt g hγ]
  exact ofSubtype_apply_of_mem (p := fun x : X => x.1 < g.1) (a := ⟨γ, v⟩) _ hγ

/-- The homomorphism from the free group on the generators. -/
def theta : FreeGroup Gen →* Perm X := FreeGroup.lift f

/-- The group `Γ` generated by the permutations `f g`. -/
def gamma : Subgroup (Perm X) := theta.range

/-- The homomorphism from the free group on the generators with stage at most `γ`. -/
def thetaLe (γ : W) : FreeGroup (GenLe γ) →* Perm X := FreeGroup.lift fun g => f g.val

/-- The image `Γ γ` of `thetaLe γ`. -/
def rangeLe (γ : W) : Subgroup (Perm X) := (thetaLe γ).range

/-- The numbering of free generators on the layer `γ`, as a homomorphism of free groups. -/
def J (γ : W) : FreeGroup (GenLe γ) →* FreeGroup ℕ := FreeGroup.map (j γ)

theorem J_injective (γ : W) : Function.Injective (J γ) := FreeGroup.map_injective (j_injective γ)

/-- **Claim 2.** A word in generators of stage `≤ γ` acts on the layer `γ` by left
multiplication by its image under `J γ`. -/
theorem thetaLe_apply_layer (γ : W) (w : FreeGroup (GenLe γ)) (v : FreeGroup ℕ) :
    thetaLe γ w ⟨γ, v⟩ = ⟨γ, J γ w * v⟩ := by
  induction w using FreeGroup.induction_on generalizing v with
  | one => simp
  | of g =>
    rw [thetaLe, FreeGroup.lift_apply_of, J, FreeGroup.map.of, f_apply_of_le g.val g.property]
  | inv_of g ih =>
    rw [map_inv, Perm.inv_eq_iff_eq, ih, map_inv, mul_inv_cancel_left]
  | mul a b iha ihb =>
    rw [map_mul, Perm.coe_mul, Function.comp_apply, ihb, iha, map_mul, mul_assoc]

/-- **Claims 3–4.** On `Γ γ`, the map `g ↦ g (γ, 1)` is injective. -/
theorem eq_of_apply_base_eq {γ : W} {p q : Perm X} (hp : p ∈ rangeLe γ) (hq : q ∈ rangeLe γ)
    (h : p ⟨γ, 1⟩ = q ⟨γ, 1⟩) : p = q := by
  obtain ⟨a, rfl⟩ := hp
  obtain ⟨b, rfl⟩ := hq
  rw [thetaLe_apply_layer, thetaLe_apply_layer] at h
  simp only [mul_one, Sigma.mk.inj_iff, heq_eq_eq, true_and] at h
  rw [J_injective γ h]

theorem rangeLe_mono {γ γ' : W} (h : γ ≤ γ') : rangeLe γ ≤ rangeLe γ' := by
  rintro _ ⟨a, rfl⟩
  refine ⟨FreeGroup.map (fun g : GenLe γ => (⟨g.val, g.property.trans h⟩ : GenLe γ')) a, ?_⟩
  change ((thetaLe γ').comp (FreeGroup.map _)) a = thetaLe γ a
  congr 1
  exact FreeGroup.ext_hom _ _ fun g => by simp [thetaLe]

theorem rangeLe_le_gamma (γ : W) : rangeLe γ ≤ gamma := by
  rintro _ ⟨a, rfl⟩
  refine ⟨FreeGroup.map Subtype.val a, ?_⟩
  change (theta.comp (FreeGroup.map _)) a = thetaLe γ a
  congr 1
  exact FreeGroup.ext_hom _ _ fun g => by simp [theta, thetaLe]

/-- Every element of `Γ` lies in some `Γ γ`. -/
theorem exists_mem_rangeLe {p : Perm X} (hp : p ∈ gamma) : ∃ γ, p ∈ rangeLe γ := by
  obtain ⟨w, rfl⟩ := hp
  induction w using FreeGroup.induction_on with
  | one => exact ⟨Classical.arbitrary W, Subgroup.one_mem _⟩
  | of g => exact ⟨g.1, FreeGroup.of ⟨g, le_rfl⟩, by simp [theta, thetaLe]⟩
  | inv_of g ih =>
    obtain ⟨γ, hγ⟩ := ih
    exact ⟨γ, by rw [map_inv]; exact Subgroup.inv_mem _ hγ⟩
  | mul a b iha ihb =>
    obtain ⟨γ, hγ⟩ := iha
    obtain ⟨γ', hγ'⟩ := ihb
    refine ⟨max γ γ', ?_⟩
    rw [map_mul]
    exact Subgroup.mul_mem _ (rangeLe_mono (le_max_left _ _) hγ)
      (rangeLe_mono (le_max_right _ _) hγ')

/-- **Claim 5.** Every countable subset of `Γ` lies in some `Γ γ`. -/
theorem exists_le_rangeLe {D : Set (Perm X)} (hD : D.Countable) (hDΓ : D ⊆ gamma) :
    ∃ γ, D ⊆ rangeLe γ := by
  choose! c hc using fun p (hp : p ∈ D) => exists_mem_rangeLe (hDΓ hp)
  obtain ⟨a, ha⟩ := exists_gt_of_countable (hD.image c)
  exact ⟨a, fun p hp => rangeLe_mono (ha _ (mem_image_of_mem c hp)).le (hc p hp)⟩

/-! ### Density -/

/-- A finite partial injection extends to a permutation. -/
theorem exists_perm_eqOn {Y : Type*} (A : Finset Y) (φ : Y → Y) (hφ : InjOn φ A) :
    ∃ h : Perm Y, ∀ y ∈ A, h y = φ y := by
  classical
  let e : {y // y ∈ A} ≃ {y // y ∈ A.image φ} :=
    Equiv.ofBijective (fun y => ⟨φ y.val, Finset.mem_image_of_mem φ y.property⟩) (by
      constructor
      · intro y z hyz
        exact Subtype.ext (hφ y.property z.property (congrArg Subtype.val hyz))
      · rintro ⟨y, hy⟩
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.1 hy
        exact ⟨⟨x, hx⟩, rfl⟩)
  exact ⟨e.extendSubtype, fun y hy => extendSubtype_apply_of_mem e y hy⟩

/-- **Claim 6.** The group `Γ` is dense in the pointwise topology. -/
theorem isPointwiseDense_gamma : IsPointwiseDense gamma := by
  classical
  intro p F
  obtain ⟨α, hα⟩ := exists_gt_of_countable
    (Finset.countable_toSet ((F ∪ F.image p).image fun x : X => x.1))
  have hF : ∀ x ∈ F, x.1 < α := fun x hx =>
    hα _ (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_union_left _ hx)))
  have hpF : ∀ x ∈ F, (p x).1 < α := fun x hx => hα _ (Finset.mem_coe.2
    (Finset.mem_image_of_mem (fun x : X => x.1)
      (Finset.mem_union_right _ (Finset.mem_image_of_mem p hx))))
  let A : Finset (Below α) := F.subtype fun x => x.1 < α
  let φ : Below α → Below α := fun y => if h : (p y).1 < α then ⟨p y, h⟩ else y
  have hφ : ∀ y (hy : y ∈ A), φ y = ⟨p y, hpF y (Finset.mem_subtype.1 hy)⟩ := by
    intro y hy
    simp [φ, hpF y (Finset.mem_subtype.1 hy)]
  have hinj : InjOn φ A := by
    intro y hy z hz hyz
    rw [hφ y hy, hφ z hz] at hyz
    exact Subtype.ext (p.injective (congrArg Subtype.val hyz))
  let s : Finset (Below α × Below α) := A.image fun y => (y, φ y)
  have hs : ∃ h : Perm (Below α), ∀ q ∈ s, h q.1 = q.2 := by
    obtain ⟨h, hh⟩ := exists_perm_eqOn A φ hinj
    refine ⟨h, fun q hq => ?_⟩
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.1 hq
    exact hh y hy
  refine ⟨f ⟨α, s⟩, ⟨FreeGroup.of ⟨α, s⟩, FreeGroup.lift_apply_of⟩, fun x hx => ?_⟩
  have hxA : (⟨x, hF x hx⟩ : Below α) ∈ A := Finset.mem_subtype.2 hx
  have := ext_spec hs (⟨x, hF x hx⟩, φ ⟨x, hF x hx⟩) (Finset.mem_image_of_mem _ hxA)
  rw [show x = ((⟨x, hF x hx⟩ : Below α) : X) from rfl, f_apply_of_lt ⟨α, s⟩ ⟨x, hF x hx⟩]
  change ((ext α s ⟨x, hF x hx⟩ : Below α) : X) = p x
  rw [this, hφ _ hxA]

/-- The group `Γ` is infinite. -/
theorem infinite_gamma : Infinite gamma := by
  classical
  let x₀ : X := ⟨Classical.arbitrary W, 1⟩
  have key : ∀ y : X, ∃ g ∈ gamma, g x₀ = y := fun y => by
    obtain ⟨g, hg, hgF⟩ := isPointwiseDense_gamma (swap x₀ y) {x₀}
    exact ⟨g, hg, by simpa using hgF x₀ (Finset.mem_singleton_self x₀)⟩
  choose c hc hcy using key
  refine Infinite.of_injective (fun y => (⟨c y, hc y⟩ : gamma)) fun y z hyz => ?_
  have := congrArg (fun g : gamma => (g : Perm X) x₀) hyz
  simp only at this
  rwa [hcy, hcy] at this

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end
end _Consolidated_011

-- Source: TbeOp0263/Outer.lean
section _Consolidated_012

/-!
# Closure-preserving outer bases in an M₁-space

We prove the outer-base theorem of T. Mizokami (*On closed subsets of M₁-spaces*,
Topology and its Applications 141 (2004), 197–206), also stated in G. Gruenhage,
*Are stratifiable spaces M₁?*, Theorem 1.4. Cut the levels of a given base
down to open neighborhoods of the closed set so that, away from the closed set,
only finitely many levels matter locally. Each cut preserves closure preservation
by the trace construction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- At a point one neighborhood detects which members of a closure-preserving
family can be met. -/
theorem cp_neighborhood {B : ι → Set X} (h : IsClosurePreserving B) (x : X) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ i, (W ∩ B i).Nonempty → x ∈ closure (B i) := by
  let J := {i | x ∉ closure (B i)}
  refine ⟨(⋃ i ∈ J, closure (B i))ᶜ, (closed_subunion h J).isOpen_compl, ?_, ?_⟩
  · intro hx
    obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp hx
    exact hi hx'
  · rintro i ⟨y, hy, hyi⟩
    by_contra hx
    exact hy (mem_iUnion₂.mpr ⟨i, hx, subset_closure hyi⟩)

/-- The converse of `cp_neighborhood`. -/
theorem cp_of_neighborhood {B : ι → Set X}
    (h : ∀ x, ∃ W, IsOpen W ∧ x ∈ W ∧ ∀ i, (W ∩ B i).Nonempty → x ∈ closure (B i)) :
    IsClosurePreserving B := by
  apply cp_of_subset
  intro J x hx
  obtain ⟨W, hw, hxw, hd⟩ := h x
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx W hw hxw
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hy'
  exact mem_iUnion₂.mpr ⟨i, hi, hd i ⟨y, hy, hyi⟩⟩

/-- Combine basic sets from any levels into neighborhoods of `F`, assuming that
away from `F` each point has a neighborhood avoiding all sufficiently high levels. -/
theorem cp_of_cut_levels {F : Set X} {I : ℕ → Type*} {B : ∀ n, I n → Set X}
    (hcp : ∀ n, IsClosurePreserving (B n))
    (hfin : ∀ x ∉ F, ∃ m W, IsOpen W ∧ x ∈ W ∧ ∀ n ≥ m, ∀ i, W ⊆ (B n i)ᶜ)
    {H : ι → Set X} (hF : ∀ j, F ⊆ H j)
    (hb : ∀ j, ∀ x ∈ H j, ∃ n i, x ∈ B n i ∧ B n i ⊆ H j) :
    IsClosurePreserving H := by
  apply cp_of_neighborhood
  intro x
  by_cases hx : x ∈ F
  · exact ⟨univ, isOpen_univ, mem_univ x, fun j _ => subset_closure (hF j hx)⟩
  obtain ⟨m, V, hv, hxv, htail⟩ := hfin x hx
  choose W hw hxw hdet using fun n => cp_neighborhood (hcp n) x
  refine ⟨V ∩ ⋂ n ∈ Iic m, W n,
    hv.inter ((finite_Iic m).isOpen_biInter fun n _ => hw n),
    ⟨hxv, mem_iInter₂.mpr fun n _ => hxw n⟩, ?_⟩
  rintro j ⟨y, ⟨hyv, hyw⟩, hy⟩
  obtain ⟨n, i, hyi, hi⟩ := hb j y hy
  rcases le_total n m with hnm | hmn
  · exact closure_mono hi (hdet n i ⟨y, mem_iInter₂.mp hyw n hnm, hyi⟩)
  · exact (htail n hmn i hyv hyi).elim

/-- Open neighborhoods of `F` within the prescribed open set `W`. -/
abbrev Outer (F W : Set X) := {U : Set X // IsOpen U ∧ F ⊆ U ∧ U ⊆ W}

/-- Mizokami's outer-base theorem. Each open neighborhood can be refined to another
one, with all the refinements together closure-preserving. The optional upper bound
`W` permits use on one level of a discrete network. -/
theorem cp_outer_base (h : IsM1Space X) {F : Set X} (hf : IsClosed F) (W : Set X) :
    ∃ H : Outer F W → Set X, IsClosurePreserving H ∧
      ∀ U, IsOpen (H U) ∧ F ⊆ H U ∧ H U ⊆ U.val := by
  obtain ⟨S⟩ := stratification_of_m1 h
  obtain ⟨_, _, I, B, hcp, hb⟩ := h
  have hsep (n : ℕ) : F ⊆ (closure (S.s n Fᶜ))ᶜ :=
    subset_compl_comm.mpr (S.small n _)
  choose V hv hfv hvs hc using fun n =>
    exists_cp_cut S (hcp n) hf isClosed_closure.isOpen_compl (hsep n)
  let C (n : ℕ) (i : I n) := V n ∩ B n i
  let H (U : Outer F W) := ⋃ n, ⋃ i ∈ {i | B n i ⊆ U.val}, C n i
  have hfc (U : Outer F W) : F ⊆ H U := by
    intro x hx
    obtain ⟨T, ht, hxT, htU⟩ := hb.exists_subset_of_mem_open (U.property.2.1 hx) U.property.1
    obtain ⟨n, i, rfl⟩ := mem_iUnion.mp ht
    exact mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, htU, hfv n hx, hxT⟩⟩
  refine ⟨H, cp_of_cut_levels (B := C) hc ?_ hfc ?_, ?_⟩
  · intro x hx
    obtain ⟨m, hm⟩ := S.cover hf.isOpen_compl hx
    refine ⟨m, S.s m Fᶜ, S.isOpen _ _, hm, ?_⟩
    intro n hmn i y hy hyi
    exact hvs n hyi.1 (subset_closure (S.mono hmn Subset.rfl hy))
  · intro U x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hn
    exact ⟨n, i, hxi, fun _ hy => mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨i, hi, hy⟩⟩⟩
  · intro U
    refine ⟨isOpen_iUnion fun n => isOpen_biUnion fun i _ => (hv n).inter ?_, hfc U,
      iUnion_subset fun n => iUnion₂_subset fun i hi => inter_subset_right.trans hi⟩
    exact hb.isOpen (mem_iUnion.mpr ⟨n, i, rfl⟩)

/-- A discrete closed family admits discrete open expansions. First use disjoint
expansions, then shrink their union about the closed union of the original family. -/
theorem discrete_expansion (h : IsM1Space X) {F : ι → Set X} (hf : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) :
    ∃ W : ι → Set X, IsDiscreteFamily W ∧ ∀ i, IsOpen (W i) ∧ F i ⊆ W i := by
  obtain ⟨S⟩ := stratification_of_m1 h
  have hu (i : ι) : F i ⊆ (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ := by
    intro x hx hx'
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx'
    obtain ⟨U, _, hxu, he⟩ := hd x
    exact hj (he j i ⟨x, hxu, hxj⟩ ⟨x, hxu, hx⟩)
  let U (i : ι) := (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ
  let O (i : ι) := S.expand (F i) (U i)
  have ho (i : ι) : IsOpen (O i) := S.isOpen_expand _ _
  have hfo (i : ι) : F i ⊆ O i :=
    S.subset_expand (closed_union_of_discrete hd hf _).isOpen_compl (hu i)
  have hdis (i j : ι) (x : X) (hxi : x ∈ O i) (hxj : x ∈ O j) : i = j := by
    by_contra hij
    have hsub (k l : ι) (hkl : k ≠ l) : U k ⊆ (F l)ᶜ :=
      fun _ hx hy => hx (mem_iUnion₂.mpr ⟨l, Ne.symm hkl, hy⟩)
    exact disjoint_left.mp (S.disjoint_expand (hf i) (hf j) (hsub i j hij)
      (hsub j i (Ne.symm hij))) hxi hxj
  let V := S.expand (⋃ i, F i) (⋃ i, O i)
  have hvo : closure V ⊆ ⋃ i, O i := by
    have hfc : IsClosed (⋃ i, F i) := by
      simpa using closed_union_of_discrete hd hf univ
    refine (S.closure_expand_subset _ _).trans (union_subset Subset.rfl ?_)
    rw [hfc.closure_eq]
    exact iUnion_mono hfo
  have hfv : (⋃ i, F i) ⊆ V := S.subset_expand (isOpen_iUnion ho) (iUnion_mono hfo)
  refine ⟨fun i => O i ∩ V, ?_, fun i => ⟨(ho i).inter (S.isOpen_expand _ _),
    subset_inter (hfo i) ((subset_iUnion F i).trans hfv)⟩⟩
  intro x
  by_cases hx : x ∈ closure V
  · obtain ⟨k, hk⟩ := mem_iUnion.mp (hvo hx)
    refine ⟨O k, ho k, hk, ?_⟩
    rintro i j ⟨y, hy, hyi, _⟩ ⟨z, hz, hzj, _⟩
    exact (hdis i k y hyi hy).trans (hdis k j z hz hzj)
  · refine ⟨(closure V)ᶜ, isClosed_closure.isOpen_compl, hx, ?_⟩
    rintro i j ⟨y, hy, _, hyv⟩ _
    exact (hy (subset_closure hyv)).elim

/-- Closure preservation of families combined within a discrete expansion. -/
theorem cp_sigma {W : ι → Set X} (hd : IsDiscreteFamily W)
    {I : ι → Type*} {B : ∀ i, I i → Set X}
    (h : ∀ i, IsClosurePreserving (B i)) (hsub : ∀ i j, B i j ⊆ W i) :
    IsClosurePreserving (fun p : Σ i, I i => B p.1 p.2) := by
  apply cp_of_neighborhood
  intro x
  obtain ⟨V, hv, hxv, hu⟩ := hd x
  by_cases ht : ∃ i, (V ∩ W i).Nonempty
  · obtain ⟨i, hi⟩ := ht
    obtain ⟨U, hu', hxu, hcp⟩ := cp_neighborhood (h i) x
    refine ⟨V ∩ U, hv.inter hu', ⟨hxv, hxu⟩, ?_⟩
    rintro ⟨j, k⟩ ⟨y, ⟨hy, hy'⟩, hyk⟩
    have he := hu i j hi ⟨y, hy, hsub j k hyk⟩
    subst j
    exact hcp k ⟨y, hy', hyk⟩
  · refine ⟨V, hv, hxv, ?_⟩
    rintro ⟨j, k⟩ ⟨y, hy, hyk⟩
    exact (ht ⟨j, y, hy, hsub j k hyk⟩).elim

universe u

/-- All neighborhoods needed for one discrete family of closed sets can be refined
simultaneously by a single closure-preserving family. -/
theorem discrete_outer_base {Z : Type u} [TopologicalSpace Z] {I : Type u}
    (h : IsM1Space Z) {F : I → Set Z} (hf : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) :
    ∃ (J : Type u) (B : J → Set Z), IsClosurePreserving B ∧ (∀ j, IsOpen (B j)) ∧
      ∀ i V, IsOpen V → F i ⊆ V → ∃ j, F i ⊆ B j ∧ B j ⊆ V := by
  obtain ⟨W, hw, he⟩ := discrete_expansion h hf hd
  choose H hc ht using fun i => cp_outer_base h (hf i) (W i)
  refine ⟨Σ i, Outer (F i) (W i), fun p => H p.1 p.2, cp_sigma hw hc ?_,
    fun p => (ht p.1 p.2).1, ?_⟩
  · exact fun i U => (ht i U).2.2.trans U.property.2.2
  · intro i V hv hfv
    let U : Outer (F i) (W i) := ⟨V ∩ W i, hv.inter (he i).1,
      subset_inter hfv (he i).2, inter_subset_right⟩
    exact ⟨⟨i, U⟩, (ht i U).2.1, (ht i U).2.2.trans inter_subset_left⟩

end TopologyByExample.OpenProblems.Op0263

end
end _Consolidated_012

-- Source: TbeOp0311/Embedding.lean
section _Consolidated_013

/-!
# Density and continuity of the inverse

The triangular equations recover each parameter continuously from the group
coordinates. To prove density, project the closure of the range to each initial
segment. Varying a single parameter shows that this projection contains full
fibers over its projection onto the preceding coordinates. Compactness then
handles arbitrary initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {I : Type} [LinearOrder I] {G : Type} [Group G] [TopologicalSpace G]
    {M : I → Type} [∀ i, Group (M i)] [∀ i, MetricSpace (M i)]
    (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    {D : ∀ i, Set (M i)} {e : ∀ i, D i}
    (f : Param e → G) (s : ∀ i, C(Param e, M i))
    (h : ∀ p i, q i (f p) = s i (truncate e i p) * (p.val i).val)

include hq h

private theorem embedding [WellFoundedLT I] [CompactSpace G] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : IsEmbedding f := by
  let b (g : G) (i : I) := q i g
  have hb := (continuous_pi hq).isClosedEmbedding (f := b) fun x y he =>
    hsep x y (congrFun he)
  have hf : Continuous f := by
    apply hb.isEmbedding.continuous_iff.mpr
    refine continuous_pi fun i => ?_
    change Continuous (fun p => q i (f p))
    simp only [h]
    exact ((s i).continuous.comp (continuous_truncate e i)).mul
      (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))
  apply IsInducing.isEmbedding
  refine isInducing_iff_nhds.mpr fun p =>
    le_antisymm (map_le_iff_le_comap.mp (hf.tendsto p)) ?_
  let L := comap f (𝓝 (f p))
  have ht : Tendsto f L (𝓝 (f p)) := tendsto_comap
  have recover (i : I) : Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i)) := by
    refine wellFounded_lt.induction
      (C := fun i => Tendsto (fun t : Param e => t.val i) L (𝓝 (p.val i))) i ?_
    intro i ih
    have hr : Tendsto (truncate e i) L (𝓝 (truncate e i p)) := by
      rw [tendsto_subtype_rng, tendsto_pi_nhds]
      intro j
      by_cases hj : j < i
      · simpa [truncate, hj] using ih j hj
      · simpa [truncate, hj] using
          (show Tendsto (fun _ : Param e => e j) L (𝓝 (e j)) from tendsto_const_nhds)
    have hu := (((s i).continuous.tendsto _).comp hr).inv.mul (((hq i).tendsto _).comp ht)
    apply tendsto_subtype_rng.mpr
    simpa only [comp_apply, h, inv_mul_cancel_left] using hu
  exact tendsto_id'.mp (tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr recover))

variable [CompactSpace G]

private theorem shift [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (p : Param e) (i : I) (k : G) (hk : ∀ j < i, q j k = 1) :
    ∃ x ∈ closure (range f), ∀ j ≤ i, q j x = q j (f p * k) := by
  classical
  let A := {x | ∀ j < i, q j x = q j (f p)}
  have hA : IsClosed A := by
    simpa only [A, ofPred_forall] using
      isClosed_iInter fun j => isClosed_iInter fun _ : j < i =>
        isClosed_eq (hq j) (continuous_const (y := q j (f p)))
  let v := s i (truncate e i p)
  let T := q i '' (closure (range f) ∩ A)
  have hc : IsClosed T := ((isClosed_closure.inter hA).isCompact.image (hq i)).isClosed
  have hv : D i ⊆ (fun m => v * m) ⁻¹' T := by
    intro m hm
    let u := update p.val i (⟨m, hm⟩ : D i)
    have hu (j : I) (hj : j ≠ i) : u j = p.val j := update_of_ne hj _ _
    have hfin : {j | u j ≠ e j}.Finite := by
      refine (p.property.insert i).subset fun j hj => ?_
      by_cases he : j = i
      · exact Or.inl he
      · exact Or.inr (show p.val j ≠ e j by rwa [← hu j he])
    let t : Param e := ⟨u, hfin⟩
    have hr (j) (hj : j ≤ i) : truncate e j t = truncate e j p :=
      truncate_congr e j _ _ fun l hl => hu l (hl.trans_le hj).ne
    refine ⟨f t, ⟨subset_closure (mem_range_self t), ?_⟩, ?_⟩
    · intro j hj
      have he : t.val j = p.val j := hu j hj.ne
      rw [h, h, hr j hj.le, he]
    · have he : t.val i = ⟨m, hm⟩ := update_self ..
      rw [h, hr i le_rfl, he]
  have hw : (p.val i).val * q i k ∈ layer q i := by
    obtain ⟨g, hg, he⟩ := hsub i (p.val i).property
    refine ⟨g * k, fun j hj => ?_, by rw [map_mul, he]⟩
    rw [map_mul, hg j hj, hk j hj, one_mul]
  have ht : v * ((p.val i).val * q i k) ∈ T :=
    closure_minimal hv (hc.preimage (continuous_const.mul continuous_id)) (hd i hw)
  obtain ⟨x, ⟨hx, ha⟩, he⟩ := ht
  refine ⟨x, hx, fun j hj => ?_⟩
  rw [map_mul]
  rcases hj.eq_or_lt with rfl | hji
  · rw [he, h, mul_assoc]
  · rw [ha j hji, hk j hji, mul_one]

private theorem dense [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, IsTopologicalGroup (M i)] (hd : ∀ i, layer q i ⊆ closure (D i))
    (hsub : ∀ i, D i ⊆ layer q i)
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) : Dense (range f) := by
  let K := closure (range f)
  have hK : IsCompact K := isClosed_closure.isCompact
  have hn : K.Nonempty := by
    let p : Param e := ⟨e, by simp⟩
    exact ⟨f p, subset_closure (mem_range_self p)⟩
  intro g
  have initial (i : I) : ∃ x ∈ K, ∀ j ≤ i, q j x = q j g := by
    refine wellFounded_lt.induction
      (C := fun i => ∃ x ∈ K, ∀ j ≤ i, q j x = q j g) i ?_
    intro i ih
    obtain ⟨y, hy, he⟩ := realize q hK hn hq (Iio i) (fun j => q j g)
      (fun j => by
        obtain ⟨x, hx, hx'⟩ := ih j j.property
        exact ⟨x, hx, fun l hl => hx' l hl⟩)
    let k := y⁻¹ * g
    have hk (j) (hj : j < i) : q j k = 1 := by
      have he' : q j y = q j g := he ⟨j, hj⟩
      simp [k, he']
    let b (x : G) (j : Iic i) := q j x
    have hb : Continuous b := continuous_pi fun j => hq j
    have hv : range f ⊆ (fun z => b (z * k)) ⁻¹' (b '' K) := by
      rintro _ ⟨p, rfl⟩
      obtain ⟨x, hx, hx'⟩ := shift q hq f s h hd hsub p i k hk
      exact ⟨x, hx, funext fun j => hx' j j.property⟩
    have ht : b (y * k) ∈ b '' K := closure_minimal hv
      ((hK.image hb).isClosed.preimage (hb.comp (continuous_id.mul continuous_const))) hy
    obtain ⟨x, hx, hx'⟩ := ht
    rw [show y * k = g by simp [k]] at hx'
    exact ⟨x, hx, fun j hj => congrFun hx' ⟨j, hj⟩⟩
  obtain ⟨x, hx, hx'⟩ := realize q hK hn hq univ (fun j => q j g) (fun i => by
    obtain ⟨x, hx, he⟩ := initial i
    exact ⟨x, hx, fun j hj => he j hj⟩)
  exact hsep x g (fun j => hx' ⟨j, mem_univ _⟩) ▸ hx

omit h in
/-- A compact group separated by continuous homomorphisms to compact metric
groups has a dense Fréchet–Urysohn subspace. -/
theorem frechet_of_coordinates [WellFoundedLT I] [IsTopologicalGroup G]
    [∀ i, CompactSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  have hD (i : I) : ∃ D : Set (M i), D.Countable ∧ 1 ∈ D ∧
      D ⊆ layer q i ∧ layer q i ⊆ closure D := by
    obtain ⟨U, hu, hd⟩ := exists_countable_dense (layer q i)
    refine ⟨insert 1 (Subtype.val '' U), (hu.image _).insert _, mem_insert _ _, ?_, ?_⟩
    · rintro _ (rfl | ⟨a, -, rfl⟩)
      · exact ⟨1, fun j _ => map_one _, map_one _⟩
      · exact a.property
    · intro a ha
      apply closure_mono (subset_insert _ _)
      exact image_closure_subset_closure_image continuous_subtypeVal
        ⟨⟨a, ha⟩, hd _, rfl⟩
  choose D hc he hsub hd using hD
  let e (i : I) : D i := ⟨1, he i⟩
  let : ∀ i, Countable (D i) := fun i => (hc i).to_subtype
  obtain ⟨u, t, hu⟩ := triangular q hq D e hsub
  have hEmb := embedding q hq u t hu hsep
  exact ⟨range u, dense q hq u t hu hd hsub hsep,
    hEmb.toHomeomorph.symm.isInducing.frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end
end _Consolidated_013

-- Source: TbeOp2212/Refinement.lean
section _Consolidated_014

/-!
# Pulling a covering-dimension refinement through partitioned fibers

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T2Space X]
  [T2Space Y] {k : ℕ} {U : Fin k → Set X} {f : X → Y}

private theorem partition_neighborhood (hf : Continuous f) (hU : ∀ i, IsOpen (U i)) (y : Y)
    {m : ℕ} (K : Fin m → Set X) (hK : ∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i)
    (hdis : Pairwise (Disjoint on K)) (hcov : f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (O : Set Y) (W : Fin m → Set X), IsOpen O ∧ y ∈ O ∧
      (∀ j, IsOpen (W j) ∧ ∃ i, W j ⊆ U i) ∧ Pairwise (Disjoint on W) ∧
      f ⁻¹' O ⊆ ⋃ j, W j := by
  classical
  obtain ⟨V, hV, hKV, hd⟩ := TbeOp1242.exists_pairwise_disjoint_open_nhds
    K (fun j ↦ (hK j).1) hdis
  choose b hb using fun j ↦ (hK j).2
  let W (j) := V j ∩ U (b j)
  have hW (j) : IsOpen (W j) := (hV j).inter (hU _)
  let O := (f '' (⋃ j, W j)ᶜ)ᶜ
  refine ⟨O, W, (hf.isClosedMap _ (isOpen_iUnion hW).isClosed_compl).isOpen_compl, ?_,
    fun j ↦ ⟨hW j, b j, inter_subset_right⟩,
    fun i j hij ↦ (hd hij).mono inter_subset_left inter_subset_left, ?_⟩
  · rintro ⟨x, hx, hxy⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov hxy)
    exact hx (mem_iUnion.mpr ⟨j, hKV j hj, hb j hj⟩)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩

/-- Finite closed disjoint partitions refining a given cover on each fiber give an ambient
refinement of order bounded by the covering dimension of the compact Hausdorff base. -/
theorem refine_of_fiber_partitions [CompactSpace Y] {n : ℕ} (hf : Continuous f)
    (hdim : CoveringDimLe n Y) (hU : ∀ i, IsOpen (U i))
    (hpart : ∀ y, ∃ (m : ℕ) (K : Fin m → Set X),
      (∀ j, IsClosed (K j) ∧ ∃ i, K j ⊆ U i) ∧ Pairwise (Disjoint on K) ∧
        f ⁻¹' {y} ⊆ ⋃ j, K j) :
    ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j) = univ ∧
        ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1 := by
  classical
  choose m K hK hd hc using hpart
  choose O W hO hyO hW hdW hcov using
    fun y ↦ partition_neighborhood hf hU y (K y) (hK y) (hd y) (hc y)
  have hu : (⋃ y, O y) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨y, hyO y⟩
  obtain ⟨s, hs⟩ := (IsOpenCover.of_sets hO hu).exists_finite_of_compactSpace
  obtain ⟨l, P, hP, hPc, ho⟩ := TbeOp1242.coveringDimLe_exists_refinement hdim
    (fun b : s ↦ O b.val) (fun _ ↦ hO _) hs.iSup_set_eq_univ
  choose b hb using fun j ↦ (hP j).2
  let κ := (j : Fin l) × Fin (m (b j).val)
  let V (a : κ) := f ⁻¹' P a.1 ∩ W (b a.1).val a.2
  refine ⟨κ, inferInstance, V, fun a ↦ ⟨((hP _).1.preimage hf).inter (hW _ _).1, ?_⟩,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨i, hi⟩ := (hW (b a.1).val a.2).2
    exact ⟨i, inter_subset_right.trans hi⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hPc ▸ mem_univ (f x))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (b j).val (hb j hj))
    exact mem_iUnion.mpr ⟨⟨j, i⟩, hj, hi⟩
  · apply le_trans _ (ho (f x))
    apply ncard_le_ncard_of_injOn (s := {a : κ | x ∈ V a}) (t := {j | f x ∈ P j})
      (fun a : κ ↦ a.1) (fun _ ha ↦ ha.1)
    rintro ⟨j, i⟩ hi ⟨j', i'⟩ hi' he
    change j = j' at he
    subst j'
    have h : i = i' := by
      by_contra hn
      exact disjoint_left.1 (hdW (b j).val hn) hi.2 hi'.2
    cases h
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2212

end
end _Consolidated_014

-- Source: DowOne.lean
section _Consolidated_015

/-!
# Adaptive selection in Dow's space

Use the space of A. Dow, π-weight and the Fréchet–Urysohn property,
Topology Appl. 174 (2014), Theorem 3.5, as formalized by Lucas Wiman
and Claude for TBE-OP-1292. Choose responses uniformly over all possible finite histories.
Each row specifies a history and a target node. One cut in the scale controls all rows.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.DowGame

open TbeOp1292

variable {ι : Type} [LinearOrder ι] (D : DowScale ι)
variable {R : Type} [Countable R]

-- Every row beats its prescribed cost infinitely often at one common index.
private theorem beat (k : R → ℕ → ℕ) (hk : ∀ r, Function.Injective (k r))
    (H : R → ℕ → ℕ) :
    ∃ a, ∀ r, {j | H r j < D.g a (k r j)}.Infinite := by
  choose b hb using fun r ↦ D.exists_infinite_le univ infinite_univ (hk r) (fun j ↦ H r j + 1)
  obtain ⟨a, ha⟩ := D.exists_upper_bound (countable_range b)
  refine ⟨a, fun r ↦ ?_⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp (D.le _ _ (ha _ (mem_range_self r)))
  refine ((hb r).sdiff ((finite_Iio m).preimage (hk r).injOn)).mono ?_
  rintro j ⟨⟨_, h⟩, hj⟩
  exact Nat.lt_of_succ_le (h.trans (hm _ (not_lt.mp hj)))

variable [WellFoundedLT ι]

/-- Below μ the parameter l eventually exceeds each prescribed threshold, uniformly in
the row. At and above μ the cost of the choice is eventually below the scale value. -/
theorem diagonal (k : R → ℕ → ℕ) (hk : ∀ r, Function.Injective (k r))
    (cost : R → ℕ → ℕ → ℕ) (f : ι → R → ℕ → ℕ) :
    ∃ (μ : ι) (j l : ℕ → R → ℕ), (∀ n r, n ≤ j n r ∧ n ≤ k r (j n r)) ∧
      (∀ n r, cost r (j n r) (l n r) < D.g μ (k r (j n r))) ∧
      ∀ β < μ, ∀ᶠ n in atTop, ∀ r, f β r (j n r) ≤ l n r := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (R × ℕ)
  let T (β : ι) := Function.extend e (fun p ↦ f β p.1 p.2) (fun _ ↦ 0)
  choose F hF using fun α ↦ D.small α T
  choose a ha using fun b : ℕ → ℕ ↦
    beat D k hk (fun r j ↦ cost r j (b (e (r, j))))
  let b : ℕ → ℕ → ℕ := Nat.rec (fun _ ↦ 0) (fun _ u i ↦ max (u i) (F (a u) i))
  have mono : Monotone b :=
    monotone_nat_of_le_succ fun _ _ ↦ le_max_left _ _
  obtain ⟨μ, hμ, hcof⟩ := D.exists_lub (fun n ↦ a (b n))
  have pick (n : ℕ) (r : R) : ∃ j, (n ≤ j ∧ n ≤ k r j) ∧ n ≤ e (r, j) ∧
      cost r j (b n (e (r, j))) < D.g μ (k r j) := by
    have hi : Function.Injective (fun j ↦ e (r, j)) := fun _ _ h ↦ (Prod.mk.inj (he h)).2
    obtain ⟨m, hm⟩ := eventually_atTop.mp (D.le _ _ (hμ n))
    have bad := (finite_Iio n).union (((finite_Iio (max n m)).preimage (hk r).injOn).union
      ((finite_Iio n).preimage hi.injOn))
    obtain ⟨j, hj, h⟩ := ((ha (b n) r).sdiff bad).nonempty
    have h1 : n ≤ j := not_lt.mp (fun hl ↦ h (.inl hl))
    have h2 : max n m ≤ k r j := not_lt.mp (fun hl ↦ h (.inr (.inl hl)))
    have h3 : n ≤ e (r, j) := not_lt.mp (fun hl ↦ h (.inr (.inr hl)))
    exact ⟨j, ⟨h1, (le_max_left _ _).trans h2⟩, h3,
      lt_of_lt_of_le hj (hm _ ((le_max_right _ _).trans h2))⟩
  choose j hj hcode hcost using pick
  refine ⟨μ, j, fun n r ↦ b n (e (r, j n r)), hj, hcost, ?_⟩
  intro β hβ
  obtain ⟨m, hm⟩ := hcof β hβ
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hF _ _ hm)
  filter_upwards [eventually_ge_atTop (m + 1), eventually_ge_atTop N] with n hn hn'
  intro r
  let i := e (r, j n r)
  have ht : T β i = f β r (j n r) := he.extend_apply _ _ _
  rw [← ht]
  exact (hN i (hn'.trans (hcode n r))).trans
    (le_trans (show F (a (b m)) i ≤ b (m + 1) i from le_max_right _ _) (mono hn i))

-- The selected children escape every finite list of indices. The corresponding
-- points therefore miss each cone away from t all but finitely often.
private theorem hits [Nonempty ι] (t : List ℕ) (e : ℕ → List ℕ) (j : ℕ → ℕ)
    (hj : ∀ n, n ≤ j n) (hc : ∀ n, j n :: t <:+ e n)
    (hu : ∀ β, t ∈ U (D.g β) → ∀ᶠ n in atTop, e n ∈ U (D.g β))
    (V : Set (DowSpace D)) (hv : IsOpen V) (ht : (t : DowSpace D) ∈ V) :
    ∃ n, (e n : DowSpace D) ∈ V := by
  have ext (n : ℕ) : t <:+ e n := (List.suffix_cons _ t).trans (hc n)
  have conv : Conv0 D (range e) t := by
    constructor
    · intro s hs
      refine finite_empty.subset ?_
      rintro _ ⟨⟨n, rfl⟩, h⟩
      exact h (hs.trans (ext n))
    · intro s hs
      by_cases h : t <:+ s
      · obtain ⟨b, hb⟩ := exists_cons_suffix h (fun h ↦ hs (by rw [h]))
        refine ((finite_Iic b).image e).subset ?_
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, (hj n).trans_eq (eq_of_cons_suffix (hc n) (hb.trans hn)), rfl⟩
      · refine finite_empty.subset ?_
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact (List.suffix_or_suffix_of_suffix (mem_cone.mp hn) (ext n)).elim hs h
    · intro β hβ
      refine ((finite_of_eventually (hu β hβ)).image e).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, hn, rfl⟩
  obtain ⟨N, hN⟩ := ((finite_diff_of_conv0_of_mem_nhds conv (hv.mem_nhds ht)).image idx).bddAbove
  refine ⟨N, Classical.byContradiction fun hn ↦ ?_⟩
  exact (lt_of_le_of_lt (hj N) ((lt_idx_cons _ _).trans_le (idx_le_of_suffix (hc N)))).not_ge
    (hN (mem_image_of_mem _ ⟨mem_range_self N, hn⟩))

private def play {X : Type} (m : ∀ n : ℕ, (Fin n → X) → X) (n : ℕ) : X :=
  m n (fun i ↦ play m i.val)
termination_by n
decreasing_by exact i.isLt

variable [Nonempty ι]

/-- Every strategy of dense offers has a legal play with dense range. -/
theorem selection (A : ∀ n : ℕ, (Fin n → DowSpace D) → Set (DowSpace D))
    (hA : ∀ n h, Dense (A n h)) :
    ∃ x : ℕ → DowSpace D, (∀ n, x n ∈ A n (fun i ↦ x i.val)) ∧ Dense (range x) := by
  classical
  obtain ⟨v, hv⟩ := exists_surjective_nat (List ℕ)
  let t (n : ℕ) := v (Nat.unpair n).1
  let H := Σ n : ℕ, Fin n → DowSpace D
  let z (r : H) (j : ℕ) := j :: t r.1
  have seq (r : H) (j : ℕ) : ∃ y : ℕ → DowSpace D,
      (∀ l, y l ∈ A r.1 r.2 ∩ cone (z r j)) ∧ Tendsto y atTop (𝓝 (z r j : DowSpace D)) := by
    apply mem_closure_iff_seq_limit.mp
    refine mem_closure_iff.mpr fun W ho hw ↦ ?_
    obtain ⟨x, hx, ha⟩ := dense_iff_inter_open.mp (hA r.1 r.2) (W ∩ cone (z r j))
      (ho.inter (isOpen_cone D _)) ⟨z r j, hw, List.suffix_refl _⟩
    exact ⟨x, hx.1, ha, hx.2⟩
  choose y hy hyc using seq
  have threshold (β : ι) (r : H) (j : ℕ) : ∃ N, ∀ l ≥ N,
      z r j ∈ U (D.g β) → y r j l ∈ U (D.g β) := by
    by_cases h : z r j ∈ U (D.g β)
    · obtain ⟨N, hN⟩ := eventually_atTop.mp ((hyc r j).eventually ((isOpen_U D β).mem_nhds h))
      exact ⟨N, fun l hl _ ↦ hN l hl⟩
    exact ⟨0, fun _ _ hz ↦ (h hz).elim⟩
  choose f hf using threshold
  obtain ⟨μ, j, l, hj, low, high⟩ := diagonal D (fun r i ↦ idx (z r i))
    (fun _ _ _ h ↦ (List.cons.inj (idx_injective h)).1) (fun r i a ↦ idx (y r i a)) f
  let m (n : ℕ) (h : Fin n → DowSpace D) :=
    y ⟨n, h⟩ (j n ⟨n, h⟩) (l n ⟨n, h⟩)
  let x := play m
  let row (n : ℕ) : H := ⟨n, fun i ↦ x i.val⟩
  have eq (n : ℕ) : x n = y (row n) (j n (row n)) (l n (row n)) := by
    change play m n = _
    rw [play]
  refine ⟨x, fun n ↦ ?_, dense_iff_inter_open.mpr ?_⟩
  · rw [eq n]
    exact (hy (row n) _ _).1
  intro V ho hne
  obtain ⟨q, hq⟩ := hne
  obtain ⟨a, ha⟩ := hv q
  let p := Nat.pair a
  have visit (n : ℕ) : t (p n) = q := by simpa only [t, p, Nat.unpair_pair] using ha
  have hn (n : ℕ) : n ≤ p n := Nat.right_le_pair _ _
  let J (n : ℕ) := j (p n) (row (p n))
  have hJ (n : ℕ) : n ≤ J n := (hn n).trans (hj _ _).1
  have hz (n : ℕ) : z (row (p n)) (J n) = J n :: q := by
    change J n :: t (p n) = _
    rw [visit]
  have hc (n : ℕ) : J n :: (q : List ℕ) <:+ x (p n) := by
    rw [← hz n, eq (p n)]
    exact (hy _ _ _).2
  have hu (β : ι) (hβ : (q : List ℕ) ∈ U (D.g β)) :
      ∀ᶠ n in atTop, x (p n) ∈ U (D.g β) := by
    have ne : ∀ᶠ n in atTop, J n ≠ D.g β (idx q) + 1 := by
      filter_upwards [eventually_gt_atTop (D.g β (idx q) + 1)] with n h
      exact (h.trans_le (hJ n)).ne'
    rcases lt_or_ge β μ with h | h
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (high β h)
      filter_upwards [ne, eventually_ge_atTop N] with n hne hn'
      rw [eq (p n)]
      apply hf β _ _ _ (hN _ (hn'.trans (hn n)) _)
      rw [show j (p n) (row (p n)) = J n from rfl, hz]
      rintro ⟨u, hu⟩
      rcases List.suffix_cons_iff.mp hu with h | h
      · obtain ⟨h1, rfl⟩ := List.cons.inj h
        exact hne h1.symm
      · exact hβ ⟨u, h⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (D.le _ _ h)
      filter_upwards [ne, eventually_ge_atTop N] with n hne hn'
      apply mem_U_of_idx_lt (D.mono β) hβ hne (hc n)
      rw [← hz n, eq (p n)]
      exact (low _ _).trans_le (hN _ ((hn'.trans (hn n)).trans (hj _ _).2))
  obtain ⟨n, h⟩ := hits D q (fun n ↦ x (p n)) J hJ hc hu V ho hq
  exact ⟨x (p n), h, mem_range_self _⟩

end TopologyByExample.OpenProblems.Solutions.DowGame

end
end _Consolidated_015

-- Source: TbeOp0375/Space.lean
section _Consolidated_016

/-!
# Kunen's locally compact linearly Lindelöf space that is not Lindelöf

Let `Lim` be the inverse limit of the spaces `β (K n)` of ultrafilters on the levels, under the
maps induced by the first projections, and let `P = (p n)_n ∈ Lim`. Following Kunen
(*Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002)), the
space `Space = Lim \ {P}` is locally compact and Hausdorff, linearly Lindelöf, and not Lindelöf.

Our proofs of the last two facts are arranged differently from Kunen's, who shows that `P` has
uncountable character and that no `κ`-sequence with `κ` regular uncountable converges to `P`.

* Not Lindelöf: the complements of the basic neighbourhoods `{x | A ∈ x n}` of `P` cover
  `Space`. For countably many of them, every finite intersection of the neighbourhoods contains
  a thread of principal ultrafilters; their level-`1` points form a countable set `C`, which is
  not in `p 1` because `p 1` is a weak `P`-point; compactness then gives a point other than `P`
  in all the neighbourhoods.
* Linearly Lindelöf: let `𝒰` be an increasing open cover with no countable subcover. For each
  basic neighbourhood `(k, A)` some member `U (k, A)` of `𝒰` contains its complement, and we
  pick `q (k, A) ∉ U (k, A)`. Call `(k, A)` good at `n` if `k ≤ n` and `q (k, A)` differs from
  `P` at level `n + 2`. If for every `n` the members `U (k, A)` good at `n` were bounded in `𝒰`,
  countably many bounds would cover `Space`. So for some `n` they are cofinal, and then `p (n + 2)`
  lies in the closure of at most `|K (n + 1)|` other ultrafilters, contradicting the weak
  `P`-point property of `p (n + 2)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- The map induced on ultrafilters by a function is continuous. -/
theorem continuous_ultrafilter_map {α β : Type} (f : α → β) :
    Continuous (Ultrafilter.map f : Ultrafilter α → Ultrafilter β) := by
  rw [ultrafilterBasis_is_basis.continuous_iff]
  rintro _ ⟨s, rfl⟩
  exact ultrafilter_isOpen_basic (f ⁻¹' s)

/-- Sequences of ultrafilters, one on each level, with the product topology. -/
abbrev Seq := ∀ n, Ultrafilter (K n)

/-- The inverse limit. -/
def Lim : Set Seq := {x | ∀ n, (x (n + 1)).map Prod.fst = x n}

theorem isClosed_lim : IsClosed Lim := by
  simp only [Lim, ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq
    ((continuous_ultrafilter_map _).comp (continuous_apply _)) (continuous_apply _)

/-- The point removed: the sequence of chosen ultrafilters. -/
def P : Seq := p

theorem P_mem : P ∈ Lim := map_fst_p

/-- The underlying set of the space. -/
def Ys : Set Seq := Lim ∩ {P}ᶜ

/-- **Kunen's space**: the inverse limit with the point `P` removed. -/
abbrev Space := ↥Ys

instance : LocallyCompactSpace Space :=
  (isClosed_lim.isLocallyClosed.inter isOpen_compl_singleton.isLocallyClosed).locallyCompactSpace

/-- The basic clopen sets. -/
def bas (n : ℕ) (A : Set (K n)) : Set Seq := {x | A ∈ x n}

theorem isOpen_bas (n : ℕ) (A : Set (K n)) : IsOpen (bas n A) :=
  (continuous_apply (A := fun n ↦ Ultrafilter (K n)) n).isOpen_preimage _
    (ultrafilter_isOpen_basic A)

theorem isClosed_bas (n : ℕ) (A : Set (K n)) : IsClosed (bas n A) :=
  (ultrafilter_isClosed_basic A).preimage (continuous_apply (A := fun n ↦ Ultrafilter (K n)) n)

/-- A point of the limit that differs from `P` at some level differs at all higher levels. -/
theorem ne_of_le {x : Seq} (hx : x ∈ Lim) {m n : ℕ} (hmn : m ≤ n) (h : x m ≠ p m) :
    x n ≠ p n := by
  induction hmn with
  | refl => exact h
  | step _ ih =>
    intro he
    apply ih
    rw [← hx, he, map_fst_p]

/-- A point of the limit other than `P` lies outside some basic neighbourhood of `P`. -/
theorem exists_level_ne {x : Seq} (hx : x ≠ P) : ∃ n, x n ≠ p n := by
  by_contra hc
  push Not at hc
  exact hx (funext hc)

/-! ### Threads -/

/-- The point of the limit given by a thread of principal ultrafilters. -/
def threadPt {N : ℕ} (a : K N) : Seq := fun m ↦ pure (thread a m)

theorem threadPt_mem {N : ℕ} (a : K N) : threadPt a ∈ Lim := by
  intro m
  simp only [threadPt, Ultrafilter.map_pure, thread_fst]

/-- Projecting `p N` to a lower level along threads gives the chosen ultrafilter there. -/
theorem map_thread_p (d m : ℕ) :
    (p (m + d)).map (fun a : K (m + d) ↦ thread a m) = p m := by
  induction d generalizing m with
  | zero =>
    have : (fun a : K (m + 0) ↦ thread a m) = id := funext fun a ↦ thread_self a
    rw [this, Ultrafilter.map_id]
    rfl
  | succ d ih =>
    rw [show m + (d + 1) = m + 1 + d by omega]
    have hf : (fun a : K (m + 1 + d) ↦ thread a m) =
        Prod.fst ∘ (fun a : K (m + 1 + d) ↦ thread a (m + 1)) :=
      funext fun a ↦ (thread_fst a m).symm
    rw [hf, ← Ultrafilter.map_map, ih, map_fst_p]

/-- The set of points of level `N` whose thread passes through a member of `p m` at level `m`
is a member of `p N`. -/
theorem mem_p_thread {m N : ℕ} (h : m ≤ N) {A : Set (K m)} (hA : A ∈ p m) :
    {a : K N | thread a m ∈ A} ∈ p N := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [← map_thread_p d m, Ultrafilter.mem_map] at hA
  exact hA

/-! ### Not Lindelöf -/

/-- Indices of basic neighbourhoods of `P`. -/
abbrev Ix := Σ k : ℕ, {A : Set (K k) // A ∈ p k}

/-- The complement in the space of the basic neighbourhood with index `i`. -/
def cpl (i : Ix) : Set Space := {y | i.2.val ∉ y.val i.1}

theorem isOpen_cpl (i : Ix) : IsOpen (cpl i) :=
  ((isClosed_bas i.1 i.2.val).isOpen_compl).preimage continuous_subtypeVal

theorem iUnion_cpl : (⋃ i, cpl i) = Set.univ := by
  refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
  obtain ⟨n, hn⟩ := exists_level_ne y.property.2
  obtain ⟨A, hA, hAy⟩ := exists_mem_notMem_of_ne hn
  exact ⟨⟨n, A, hA⟩, hAy⟩

theorem card_K_zero_lt_one : ℵ₀ < #(K 1) := by
  have := card_K_lt_succ 0
  simpa using this

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  obtain ⟨r, hr, hcov⟩ := isLindelof_univ.elim_countable_subcover cpl isOpen_cpl
    iUnion_cpl.symm.subset
  let i₀ : Ix := ⟨0, Set.univ, univ_mem⟩
  obtain ⟨f, hf⟩ := (hr.insert i₀).exists_eq_range (insert_nonempty _ _)
  -- A thread through every finite intersection of the neighbourhoods.
  have hthread : ∀ j : ℕ, ∃ N, ∃ a : K N, ∀ k < j, (f k).2.val ∈ threadPt a (f k).1 := by
    intro j
    let N := (Finset.range j).sup fun k ↦ (f k).1
    have hle : ∀ k < j, (f k).1 ≤ N := fun k hk ↦
      Finset.le_sup (f := fun k ↦ (f k).1) (Finset.mem_range.mpr hk)
    have hmem : ∀ k < j, {a : K N | thread a (f k).1 ∈ (f k).2.val} ∈ p N := fun k hk ↦
      mem_p_thread (hle k hk) (f k).2.property
    have hall : {a : K N | ∀ k < j, thread a (f k).1 ∈ (f k).2.val} ∈ p N := by
      have : {a : K N | ∀ k < j, thread a (f k).1 ∈ (f k).2.val} =
          ⋂ k ∈ Finset.range j, {a : K N | thread a (f k).1 ∈ (f k).2.val} := by
        ext a; simp
      rw [this]
      exact (biInter_finset_mem _).mpr fun k hk ↦ hmem k (Finset.mem_range.mp hk)
    obtain ⟨a, ha⟩ := (p N).nonempty_of_mem hall
    exact ⟨N, a, fun k hk ↦ by simpa [threadPt] using ha k hk⟩
  choose N a ha using hthread
  -- The level-one points of these threads form a countable set outside `p 1`.
  let C : Set (K 1) := range fun j ↦ thread (a j) 1
  have hC : C ∉ p 1 := by
    obtain ⟨A, hA, hAC⟩ := p_avoid 0 (pure '' C) (fun ⟨c, _, hc⟩ ↦ p_ne_pure 1 c hc.symm)
      (mk_image_le.trans_lt (mk_range_le.trans_lt (by simpa using card_K_zero_lt_one)))
    intro hCp
    obtain ⟨c, hcA, hcC⟩ := (p 1).nonempty_of_mem (inter_mem hA hCp)
    exact hAC _ ⟨c, hcC, rfl⟩ (by simpa using hcA)
  -- Compactness gives a point other than `P` in all the neighbourhoods.
  let T : ℕ → Set Seq := fun j ↦
    Lim ∩ bas 1 C ∩ ⋂ k ∈ Finset.range j, bas (f k).1 (f k).2.val
  have hTc : ∀ j, IsClosed (T j) := fun j ↦
    (isClosed_lim.inter (isClosed_bas _ _)).inter
      (isClosed_biInter fun k _ ↦ isClosed_bas _ _)
  have hTne : ∀ j, (T j).Nonempty := by
    intro j
    refine ⟨threadPt (a j), ⟨threadPt_mem _, ?_⟩, ?_⟩
    · change C ∈ (pure (thread (a j) 1) : Ultrafilter (K 1))
      exact mem_range_self j
    · simp only [mem_iInter, Finset.mem_range]
      exact fun k hk ↦ ha j k hk
  have hTanti : ∀ j, T (j + 1) ⊆ T j := by
    intro j x hx
    obtain ⟨h1, h2⟩ := hx
    refine ⟨h1, ?_⟩
    simp only [mem_iInter, Finset.mem_range] at h2 ⊢
    exact fun k hk ↦ h2 k (by omega)
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed T hTanti
    hTne (hTc 0).isCompact hTc
  have hz' : ∀ j, z ∈ T j := mem_iInter.mp hz
  have hzP : z ≠ P := fun h ↦ hC (by have := (hz' 0).1.2; rw [h] at this; exact this)
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hcov (mem_univ (⟨z, (hz' 0).1.1, hzP⟩ : Space)))
  have hir : i ∈ range f := hf ▸ mem_insert_of_mem _ hi
  obtain ⟨k, rfl⟩ := hir
  have := (hz' (k + 1)).2
  simp only [mem_iInter, Finset.mem_range] at this
  exact hzi (this k (by omega))

/-! ### Linearly Lindelöf -/

/-- The complement of a basic neighbourhood of `P` is compact. -/
theorem isCompact_cpl (i : Ix) : IsCompact (cpl i) := by
  rw [Subtype.isCompact_iff]
  have : Subtype.val '' cpl i = Lim ∩ (bas i.1 i.2.val)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property.1, hy⟩
    · rintro ⟨hx, hxA⟩
      refine ⟨⟨x, hx, fun h ↦ hxA ?_⟩, hxA, rfl⟩
      rw [mem_singleton_iff.mp h]
      exact i.2.property
  rw [this]
  exact (isClosed_lim.inter (isOpen_bas _ _).isClosed_compl).isCompact

theorem card_Ix_le (n : ℕ) : #{i : Ix // i.1 ≤ n} ≤ #(K (n + 1)) := by
  have h1 : #{i : Ix // i.1 ≤ n} ≤ #(Σ k : Fin (n + 1), Set (K k)) := by
    refine mk_le_of_injective
      (f := fun i ↦ ⟨⟨i.val.1, Nat.lt_succ_of_le i.property⟩, i.val.2.val⟩) ?_
    rintro ⟨⟨k, A, hA⟩, hk⟩ ⟨⟨k', A', hA'⟩, hk'⟩ h
    simp only [Sigma.mk.injEq, Fin.mk.injEq] at h
    obtain ⟨rfl, h⟩ := h
    simp only [heq_eq_eq] at h
    subst h
    rfl
  refine h1.trans ?_
  rw [mk_sigma]
  refine (sum_le_sum _ (fun _ ↦ #(K (n + 1))) fun k ↦ ?_).trans ?_
  · rw [← card_K_succ]
    exact card_K_mono (by omega)
  · rw [sum_const', mk_fin]
    refine (mul_le_mul' (natCast_lt_aleph0 (n := n + 1)).le le_rfl).trans ?_
    rw [aleph0_mul_eq (aleph0_le_mk _)]

/-- The space is linearly Lindelöf. -/
theorem linearlyLindelofSpace : LinearlyLindelofSpace Space := by
  intro 𝒰 hopen hcover hchain
  by_contra hno
  push Not at hno
  -- No single member is everything.
  have hne_univ : ∀ U ∈ 𝒰, U ≠ Set.univ := fun U hU hUu ↦
    hno {U} (by simpa using hU) (countable_singleton U) (by simpa using hUu)
  have h𝒰ne : 𝒰.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hno ∅ (empty_subset _) countable_empty (by simpa [h] using hcover)
  have : Nonempty 𝒰 := h𝒰ne.to_subtype
  -- A member of the cover containing each compact complement.
  have hU : ∀ i : Ix, ∃ U ∈ 𝒰, cpl i ⊆ U := by
    intro i
    obtain ⟨U, hU⟩ := (isCompact_cpl i).elim_directed_cover (fun U : 𝒰 ↦ (U : Set Space))
      (fun U ↦ hopen U U.property) (by rw [← sUnion_eq_iUnion, hcover]; exact subset_univ _)
      (fun U V ↦ by
        rcases hchain U U.property V V.property with h | h
        · exact ⟨V, h, le_rfl⟩
        · exact ⟨U, le_rfl, h⟩)
    exact ⟨U, U.property, hU⟩
  choose U hU𝒰 hcplU using hU
  have hq : ∀ i, ∃ q : Space, q ∉ U i := fun i ↦ by
    by_contra h
    push Not at h
    exact hne_univ _ (hU𝒰 i) (eq_univ_of_forall h)
  choose q hqU using hq
  -- Every member of the cover lies below some `U i`.
  have hcof : ∀ W ∈ 𝒰, ∃ i, W ⊆ U i := by
    intro W hW
    by_contra h
    push Not at h
    apply hne_univ W hW
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (iUnion_cpl ▸ mem_univ y : y ∈ ⋃ i, cpl i)
    rcases hchain W hW (U i) (hU𝒰 i) with h' | h'
    · exact absurd h' (h i)
    · exact h' (hcplU i hi)
  let good : ℕ → Ix → Prop := fun n i ↦ i.1 ≤ n ∧ (q i).val (n + 2) ≠ p (n + 2)
  -- For some `n`, the members `U i` good at `n` are cofinal in the cover.
  have hn : ∃ n, ∀ W ∈ 𝒰, ∃ i, good n i ∧ W ⊆ U i := by
    by_contra h
    push Not at h
    choose V hV𝒰 hV using h
    apply hno (range V) (by rintro _ ⟨n, rfl⟩; exact hV𝒰 n) (countable_range V)
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨W, hW, hyW⟩ := mem_sUnion.mp (hcover ▸ mem_univ y : y ∈ ⋃₀ 𝒰)
    obtain ⟨i, hWi⟩ := hcof W hW
    obtain ⟨j, hj⟩ := exists_level_ne (q i).property.2
    let n := i.1 + j
    have hgood : good n i :=
      ⟨by omega, ne_of_le (q i).property.1 (by omega) hj⟩
    have hUV : U i ⊆ V n := by
      rcases hchain (U i) (hU𝒰 i) (V n) (hV𝒰 n) with h' | h'
      · exact h'
      · exact absurd h' (hV n i hgood)
    exact mem_sUnion.mpr ⟨V n, ⟨n, rfl⟩, hUV (hWi hyW)⟩
  obtain ⟨n, hn⟩ := hn
  -- The level `n + 2` coordinates of the good points accumulate at `p (n + 2)`.
  let S : Set (Ultrafilter (K (n + 2))) := {u | ∃ i, good n i ∧ u = (q i).val (n + 2)}
  have hpS : p (n + 2) ∉ S := by
    rintro ⟨i, hi, he⟩
    exact hi.2 he.symm
  have hS : #S < #(K (n + 2)) := by
    have hsub : S ⊆ range fun i : {i : Ix // i.1 ≤ n} ↦ (q i.val).val (n + 2) := by
      rintro _ ⟨i, hi, rfl⟩
      exact ⟨⟨i, hi.1⟩, rfl⟩
    exact (mk_le_mk_of_subset hsub).trans_lt (mk_range_le.trans_lt
      ((card_Ix_le n).trans_lt (card_K_lt_succ _)))
  obtain ⟨B, hB, hBS⟩ := p_avoid (n + 1) S hpS hS
  obtain ⟨i, hi, hsub⟩ := hn (U ⟨n + 2, B, hB⟩) (hU𝒰 _)
  have hqi : q i ∉ cpl ⟨n + 2, B, hB⟩ := fun h ↦ hqU i (hsub (hcplU _ h))
  exact hBS _ ⟨i, hi, rfl⟩ (by simpa [cpl] using hqi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_016

-- Source: TbeOp0677/Group.lean
section _Consolidated_017

/-!
# An ω-bounded Boolean group from a matrix

Encode each entry above the diagonal as a nonzero pair of bits. The two bit rows
at each index are elements of the group. In general an element is obtained by
applying an additive functional to every column. We require the functional to
depend on a countable set of rows, but it need not be continuous. The elements
with a given countable support form a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section
open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

/-- Each entry of the matrix is a pair of bits. -/
abbrev Pair := ZMod 2 × ZMod 2

/-- The three possible entries above the diagonal. -/
abbrev Color := {z : Pair // z ≠ 0}

/-- The interval admits a surjection onto the three colors. -/
theorem exists_decode : ∃ q : unitInterval → Color, Function.Surjective q := by
  have : Nonempty Color := ⟨⟨(1, 0), by decide⟩⟩
  obtain ⟨e⟩ : Nonempty (Color ↪ unitInterval) :=
    (Cardinal.le_def _ _).mp (mk_le_aleph0.trans (aleph0_lt_continuum.le.trans_eq
      mk_unitInterval.symm))
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Decode the interval values of the pattern theorem into nonzero pairs. -/
def decode : unitInterval → Color := exists_decode.choose

/-- Each nonzero pair is represented by an interval value. -/
theorem decode_surjective : Function.Surjective decode := exists_decode.choose_spec

variable (c : Index → Index → unitInterval)

/-- Below and on the diagonal, both bits vanish. -/
def column (β α : Index) : Pair := if α < β then decode (c α β) else 0

/-- The elements represented by additive functionals depending only on rows in `S`. -/
def piece (S : Set Index) : Set (Index → ZMod 2) :=
  {x | ∃ f : (Index → Pair) →+ ZMod 2,
    (∀ u v, EqOn u v S → f u = f v) ∧ ∀ β, x β = f (column c β)}

/-- Enlarging a support preserves every represented group element. -/
theorem piece_mono {R S : Set Index} (h : R ⊆ S) : piece c R ⊆ piece c S := by
  rintro x ⟨f, hf, he⟩
  exact ⟨f, fun u v huv ↦ hf u v (huv.mono h), he⟩

/-- The defining equations on functionals are closed in the topology of pointwise
convergence. Evaluating at the columns preserves compactness. -/
theorem compact_piece (S : Set Index) : IsCompact (piece c S) := by
  let F : Set ((Index → Pair) → ZMod 2) :=
    {f | (∀ u v, f (u + v) = f u + f v) ∧ (∀ u v, EqOn u v S → f u = f v)}
  have hF : IsClosed F := by
    have eval (u : Index → Pair) : Continuous fun f : (Index → Pair) → ZMod 2 ↦ f u :=
      continuous_apply u
    simp only [F, ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ ?_
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦
        isClosed_eq (eval _) ((eval u).add (eval v)))
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
        isClosed_eq (eval u) (eval v))
  let ev := fun f : (Index → Pair) → ZMod 2 ↦ fun β ↦ f (column c β)
  have he : piece c S = ev '' F := by
    ext x
    constructor
    · rintro ⟨f, hf, hx⟩
      exact ⟨f, ⟨map_add f, hf⟩, (funext hx).symm⟩
    · rintro ⟨f, ⟨ha, hf⟩, rfl⟩
      exact ⟨AddMonoidHom.mk' f ha, hf, fun _ ↦ rfl⟩
  rw [he]
  exact hF.isCompact.image (continuous_pi fun _ ↦ continuous_apply _)

/-- The union of the compact pieces over countable supports. -/
def subgroup : AddSubgroup (Index → ZMod 2) where
  carrier := {x | ∃ S : Set Index, S.Countable ∧ x ∈ piece c S}
  zero_mem' := ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, fun _ ↦ rfl⟩
  neg_mem' := by
    rintro x ⟨S, hs, f, hf, hx⟩
    exact ⟨S, hs, -f, fun u v h ↦ congrArg Neg.neg (hf u v h),
      fun β ↦ congrArg Neg.neg (hx β)⟩
  add_mem' := by
    rintro x y ⟨S, hs, f, hf, hx⟩ ⟨T, ht, g, hg, hy⟩
    refine ⟨S ∪ T, hs.union ht, f + g, fun u v huv ↦ ?_, fun β ↦ congrArg₂ (· + ·) (hx β) (hy β)⟩
    exact congrArg₂ (· + ·) (hf u v (huv.mono subset_union_left))
      (hg u v (huv.mono subset_union_right))

/-- The Boolean group with its subspace topology. -/
abbrev G := ↥(subgroup c)

/-- Every countable set lies in a compact piece. -/
theorem omegaBounded (A : Set (G c)) (hA : A.Countable) : IsCompact (closure A) := by
  have := hA.to_subtype
  choose S hs hx using fun x : A ↦
    (show ∃ S : Set Index, S.Countable ∧ x.val.val ∈ piece c S from x.val.property)
  let T := ⋃ x : A, S x
  have ht : T.Countable := countable_iUnion hs
  let C : Set (G c) := Subtype.val ⁻¹' piece c T
  have hc : IsCompact C := by
    apply IsEmbedding.subtypeVal.isCompact_iff.mpr
    have he : Subtype.val '' C = piece c T := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      exact fun x h ↦ ⟨⟨x, T, ht, h⟩, h, rfl⟩
    rw [he]
    exact compact_piece c T
  have ha : A ⊆ C := fun x h ↦ piece_mono c (subset_iUnion S ⟨x, h⟩) (hx ⟨x, h⟩)
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal ha hc.isClosed)

/-- Countable compactness follows from the compactness of countable closures. -/
theorem countablyCompact : CountablyCompactSpace (G c) :=
  countablyCompactSpace_of_omegaBounded (omegaBounded c)

/-- Every neighbourhood contains all group elements agreeing with its centre
on a suitable finite set of coordinates. -/
theorem finite_test {U : Set (G c)} (hu : IsOpen U) {x : G c} (hx : x ∈ U) :
    ∃ F : Finset Index, ∀ y : G c, EqOn y.val x.val F → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, h, hf⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, fun y hy ↦ hf ?_⟩
  intro j hj
  rw [hy hj]
  exact (h j hj).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end
end
end _Consolidated_017

-- Source: TbeOp0677/Matching.lean
section _Consolidated_018

/-!
# Matching the later point on countably many coordinates

Fix one additive functional and one column. We can replace the column by a
vector with the same value under the functional, agreeing on all root rows
and nonzero everywhere else. This uses three summands and only two possible
output values.

For a family of points and countable sets of tests, apply the pattern theorem
to the unions of the supports and the tests. Thin to make both the point values
and the replacement matrices constant in the common enumeration. The pattern
theorem now realizes the required nonzero entries between two different blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

private theorem replace_column (f : (Index → Pair) →+ ZMod 2) (R : Set Index)
    (x : Index → Pair) :
    ∃ y, EqOn y x R ∧ (∀ α ∉ R, y α ≠ 0) ∧ f y = f x := by
  let good (α : Index) (z : Pair) := (α ∈ R → z = x α) ∧ (α ∉ R → z ≠ 0)
  have h (α : Index) : ∃ a b d, good α a ∧ good α b ∧ good α d ∧ a + b + d = x α := by
    by_cases hg : good α (x α)
    · exact ⟨_, _, _, hg, hg, hg, (by decide : ∀ z : Pair, z + z + z = z) _⟩
    have hx : x α = 0 := by_contra fun hn ↦ hg ⟨fun _ ↦ rfl, fun _ ↦ hn⟩
    have hr : α ∉ R := fun hr ↦ hg ⟨fun _ ↦ rfl, fun hn ↦ (hn hr).elim⟩
    refine ⟨(0, 1), (1, 0), (1, 1), ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · rw [hx]
      decide
  choose a b d ha hb hd he using h
  have hv : f a + f b + f d = f x := by
    rw [← map_add, ← map_add, (show a + b + d = x from funext he)]
  have bit : ∀ s t u : ZMod 2, s = s + t + u ∨ t = s + t + u ∨ u = s + t + u := by decide
  rw [← hv]
  rcases bit (f a) (f b) (f d) with h | h | h
  · exact ⟨a, fun {i} ↦ (ha i).1, fun i ↦ (ha i).2, h⟩
  · exact ⟨b, fun {i} ↦ (hb i).1, fun i ↦ (hb i).2, h⟩
  · exact ⟨d, fun {i} ↦ (hd i).1, fun i ↦ (hd i).2, h⟩

private theorem encode_entries : ∃ e : Pair → unitInterval, ∀ z ≠ 0, (decode (e z)).val = z := by
  have h (z : Pair) : ∃ r : unitInterval, z ≠ 0 → (decode r).val = z := by
    by_cases hz : z = 0
    · exact ⟨0, fun h ↦ (h hz).elim⟩
    obtain ⟨r, hr⟩ := decode_surjective ⟨z, hz⟩
    exact ⟨r, fun _ ↦ congrArg Subtype.val hr⟩
  exact Classical.axiomOfChoice h

private theorem countable_table {A B : Type} [Countable A] [Countable B] :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (mk_le_aleph0.trans aleph0_lt_continuum.le)).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- An earlier point agrees with a later point on all the later point's tests. -/
public theorem match_points {c : Index → Index → unitInterval} (hc : Patterns c)
    (x : Index → G c) (F : Index → Set Index) (hF : ∀ i, (F i).Countable) :
    ∃ i j, i < j ∧ EqOn (x i).val (x j).val (F j) := by
  choose H hH hx using fun i ↦
    (show ∃ S : Set Index, S.Countable ∧ (x i).val ∈ piece c S from (x i).property)
  choose f hf hfx using hx
  let U (i : Index) := insert i (H i ∪ F i)
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hcross⟩ :=
    hc U (fun i ↦ ((hH i).union (hF i)).insert i) (fun _ ↦ mem_insert _ _)
  have := hr.to_subtype
  let J := ↥R ⊕ P
  let b (i : Index) : J → Index := Sum.elim Subtype.val (a i)
  choose y hy hn he using fun i β ↦ replace_column (f i) R (column c β)
  let values (i : Index) (s : J) := (x i).val (b i s)
  let matrix (i : Index) (p : J × J) := y i (b i p.1) (b i p.2)
  let test (i : Index) := (values i, matrix i)
  have hcard : #((J → ZMod 2) × (J × J → Pair)) < L := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le aleph0_lt_continuum.le countable_table countable_table).trans_lt
      ((Order.lt_succ 𝔠).trans ((Order.lt_succ K).trans (Order.lt_succ M)))
  obtain ⟨⟨v, z⟩, hs⟩ := thin ht test hcard
  obtain ⟨e, henc⟩ := encode_entries
  let m (u p : P) := e (z (.inr p, .inr u))
  obtain ⟨i, hi, j, hj, hij, hm⟩ := hcross _ inter_subset_left hs m
  have hvi : values i = v := congrArg Prod.fst (show test i = (v, z) from hi.2)
  have hvj : values j = v := congrArg Prod.fst (show test j = (v, z) from hj.2)
  have hzi : matrix i = z := congrArg Prod.snd (show test i = (v, z) from hi.2)
  have hzj : matrix j = z := congrArg Prod.snd (show test j = (v, z) from hj.2)
  have hv := congrFun (hvi.trans hvj.symm)
  refine ⟨i, j, hij, ?_⟩
  intro β hβ
  have hb : β ∈ U j := mem_insert_of_mem _ (Or.inr hβ)
  rw [(ha j hj.1).1] at hb
  rcases hb with h | ⟨p, rfl⟩
  · exact hv (.inl ⟨β, h⟩)
  refine Eq.trans ?_ (hv (.inr p))
  change (x i).val (a j p) = (x i).val (a i p)
  rw [hfx, hfx, ← he i (a i p)]
  apply hf
  intro α hα
  have hu : α ∈ U i := mem_insert_of_mem _ (Or.inl hα)
  rw [(ha i hi.1).1] at hu
  rcases hu with hr' | ⟨u, rfl⟩
  · exact ((hy j (a j p) hr').symm).trans
      (congrFun (hzj.trans hzi.symm) (.inr p, .inl ⟨α, hr'⟩))
  have hne : a i u ∉ R := fun h ↦ ((ha i hi.1).2.2 u).not_gt (hR i hi.1 _ h)
  rw [column, ite_eq_left (hm u p).1, (hm u p).2]
  unfold m
  rw [← hzi]
  exact henc _ (hn i (a i p) (a i u) hne)

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end _Consolidated_018

-- Source: TbeOp0677/Square.lean
section _Consolidated_019

/-!
# Tightness in the square

The two bits of a row vanish together at every coordinate up to its index
and never vanish together afterwards. Thus the origin is in the closure of
all row pairs, while any bounded family of rows misses a neighbourhood of it.
Finite tests give the matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

variable (c : Index → Index → unitInterval)

/-- Applying a fixed additive projection to one row gives a group element. -/
private noncomputable def row (α : Index) (p : Pair →+ ZMod 2) : G c :=
  ⟨fun β ↦ p (column c β α), {α}, countable_singleton _,
    p.comp (Pi.evalAddMonoidHom (fun _ ↦ Pair) α),
    fun _ _ h ↦ congrArg p (h (mem_singleton α)), fun _ ↦ rfl⟩

private noncomputable def rows (α : Index) : G c × G c :=
  (row c α (AddMonoidHom.fst _ _), row c α (AddMonoidHom.snd _ _))

private def bits (x : G c × G c) (β : Index) : Pair := (x.1.val β, x.2.val β)

private theorem closure_iff {A : Set (G c × G c)} {x : G c × G c} :
    x ∈ closure A ↔ ∀ F : Finset Index, ∃ y ∈ A, EqOn (bits c y) (bits c x) F := by
  classical
  constructor
  · intro hx F
    let U (β : Index) := {y | bits c y β = bits c x β}
    have hu (β : Index) : IsOpen (U β) := by
      have he : Continuous fun x : G c ↦ x.val β :=
        (continuous_apply β).comp continuous_subtypeVal
      exact (isOpen_discrete ({bits c x β} : Set Pair)).preimage
        ((he.comp continuous_fst).prodMk (he.comp continuous_snd))
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (isOpen_biInter_finset (s := F)
      fun β _ ↦ hu β) (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨y, ha, fun {_} hb ↦ mem_iInter₂.mp hy _ hb⟩
  intro h
  apply mem_closure_iff.mpr
  intro W hw hz
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw x.1 x.2 hz
  obtain ⟨F, hf⟩ := finite_test c hu hU
  obtain ⟨H, hh⟩ := finite_test c hv hV
  obtain ⟨y, hy, he⟩ := h (F ∪ H)
  refine ⟨y, hs ⟨hf _ ?_, hh _ ?_⟩, hy⟩
  · exact fun {_} hβ ↦ congrArg Prod.fst (he (Finset.mem_union_left _ hβ))
  · exact fun {_} hβ ↦ congrArg Prod.snd (he (Finset.mem_union_right _ hβ))

private theorem zero_mem : (0 : G c × G c) ∈ closure (range (rows c)) := by
  apply (closure_iff c).mpr
  intro F
  obtain ⟨α, ha⟩ := gt_countable F.countable_toSet
  refine ⟨rows c α, mem_range_self α, ?_⟩
  intro β hb
  change column c β α = 0
  rw [column, ite_eq_right (ha β hb).not_gt]

/-- At any coordinate strictly above all the chosen rows, a nonzero pair of bits
separates every chosen point from the origin. -/
public theorem square_large : M < topTightness (G c × G c) := by
  apply lt_of_not_ge
  intro h
  obtain ⟨B, hb, hB, hz⟩ := TbeOp0434.topTightness_le_iff.mp h _ _ (zero_mem c)
  choose r hr using fun x : B ↦ (show ∃ α, rows c α = x.val from hb x.property)
  obtain ⟨β, hβ⟩ := gt_small (κ := L) (S := range r)
    (mk_range_le.trans_lt (hB.trans_lt (Order.lt_succ M)))
  obtain ⟨x, hxb, hx⟩ := (closure_iff c).mp hz {β}
  let y : B := ⟨x, hxb⟩
  have he : bits c x β = 0 := hx (Finset.mem_singleton_self β)
  rw [← show rows c (r y) = x from hr y] at he
  change column c β (r y) = 0 at he
  rw [column, ite_eq_left (hβ _ (mem_range_self y))] at he
  exact (decode _).property he

/-- The number of finite tests bounds tightness from above, so the lower bound
for the square is sharp. -/
public theorem square_tightness : topTightness (G c × G c) = L := by
  refine le_antisymm ?_ (Order.succ_le_iff.mpr (square_large c))
  refine TbeOp0434.topTightness_le_iff.mpr fun A x hx ↦ ?_
  choose y hy he using (closure_iff c).mp hx
  refine ⟨range y, range_subset_iff.mpr hy, mk_range_le.trans ?_, (closure_iff c).mpr ?_⟩
  · rw [mk_finset_of_infinite, mk_ix]
  · exact fun F ↦ ⟨y F, mem_range_self F, he F⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end _Consolidated_019

-- Source: TbeOp3453/Power.lean
section _Consolidated_020

/-!
# The countable power of the complement of a `λ′`-set

Let `Y ⊆ ℕ → Bool` be closed under tail equivalence, without eventually constant members, with the
`λ′` covering property (for every countable `C`, the points of `Y` outside `C` lie in countably many
closed sets disjoint from `C`), and uncountable. Put `X = Yᶜ`.

* `X` is not a `G_δ`: otherwise `Y` would be an uncountable `F_σ`, so it would contain a nonempty
  perfect compact set `Q`; applying the covering property to a countable dense subset of `Q`
  writes `Q` as a countable union of closed nowhere dense subsets, against the Baire category
  theorem.
* `X^ℕ` is countable dense homogeneous: inside `ℕ → ℕ → Bool` the set of sequences with all rows
  in `X` is closed under moves (tail saturation) and countably controlled (the covering property,
  row by row), so the matching theorem applies, and the homeomorphism restricts to `X^ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

variable {Y : Set Cantor}

/-- The sequences of rows all lying outside `Y`. -/
def rows (Y : Set Cantor) : Set Z := {z | ∀ i, z i ∉ Y}

theorem move_mem_rows (hs : TailSaturated Y) (qs ps : List (List Bool)) {z : Z}
    (hz : z ∈ rows Y) : move qs ps z ∈ rows Y :=
  fun i hy ↦ hz i (hs (tailEq_move qs ps z i) hy)

/-- The set `rows Y` is countably controlled. -/
theorem rows_control (hL : LambdaPrime Y) (D : Set Z) (hD : D.Countable) (hDP : D ⊆ rows Y) :
    ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧ (∀ j, Disjoint (K j) D) ∧
      ∀ z ∉ rows Y, ∃ j, z ∈ K j := by
  have h : ∀ i, ∃ K : ℕ → Set Cantor, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) ((fun z : Z ↦ z i) '' D)) ∧
      ∀ y ∈ Y, y ∉ (fun z : Z ↦ z i) '' D → ∃ j, y ∈ K j := fun i ↦ hL _ (hD.image _)
  choose K hKc hKd hKY using h
  refine ⟨fun n ↦ (fun z : Z ↦ z n.unpair.1) ⁻¹' K n.unpair.1 n.unpair.2,
    fun n ↦ (hKc _ _).preimage (continuous_apply _), fun n ↦ ?_, fun z hz ↦ ?_⟩
  · exact disjoint_left.2 fun z hz hzD ↦ disjoint_left.1 (hKd _ _) hz ⟨z, hzD, rfl⟩
  · simp only [rows, Set.mem_ofPred_eq, not_forall, not_not] at hz
    obtain ⟨i, hi⟩ := hz
    obtain ⟨j, hj⟩ := hKY i (z i) hi fun ⟨w, hw, hwz⟩ ↦
      hDP hw i (by rw [show w i = z i from hwz]; exact hi)
    exact ⟨Nat.pair i j, by simpa [Nat.unpair_pair] using hj⟩

theorem dense_compl (hY : NoEventuallyConst Y) : Dense Yᶜ := by
  refine dense_iff_inter_open.2 fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  let z : Cantor := fun i ↦ if i < I.sup id + 1 then x i else false
  refine ⟨z, hsub fun i hi ↦ ?_, fun hzY ↦ ?_⟩
  · have hlt := lt_finset_sup_succ (I := I) (by exact_mod_cast hi)
    have : z i = x i := ite_eq_left hlt
    rw [this]
    exact (hu i hi).2
  · obtain ⟨i, hi, hzi⟩ := hY z hzY true (I.sup id + 1)
    simp only [z, show ¬ i < I.sup id + 1 by omega] at hzi
    simp at hzi

theorem dense_rows (hY : NoEventuallyConst Y) : Dense (rows Y) := by
  have : rows Y = univ.pi fun _ ↦ Yᶜ := by ext; simp [rows]
  rw [this]
  exact dense_pi _ fun _ _ ↦ dense_compl hY

/-- The complement of an uncountable `λ′`-set is not a `G_δ`. -/
theorem not_isGδ_compl (hL : LambdaPrime Y) (hc : ¬ Y.Countable) : ¬ IsGδ Yᶜ := by
  rintro ⟨T, hTo, hTc, hT⟩
  have hY : Y = ⋃ t ∈ T, tᶜ := by
    rw [← compl_compl Y, hT, compl_sInter, sUnion_image]
  obtain ⟨t, htT, htc⟩ : ∃ t ∈ T, ¬ (tᶜ).Countable := by
    by_contra h
    simp only [not_exists, not_and, not_not] at h
    exact hc (hY ▸ hTc.biUnion h)
  obtain ⟨Q, hQp, hQne, hQsub⟩ :=
    exists_perfect_nonempty_of_isClosed_of_not_countable (hTo t htT).isClosed_compl htc
  have hQY : Q ⊆ Y := fun q hq ↦ hY ▸ mem_biUnion htT (hQsub hq)
  obtain ⟨C₀, hC₀c, hC₀d⟩ := exists_countable_dense Q
  obtain ⟨K, hKc, hKd, hKY⟩ := hL (Subtype.val '' C₀) (hC₀c.image _)
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQp.isClosed.isCompact
  have : Nonempty Q := hQne.to_subtype
  have : BaireSpace Q := BaireSpace.of_t2Space_locallyCompactSpace
  let f : ℕ ⊕ C₀ → Set Q := Sum.elim (fun j ↦ Subtype.val ⁻¹' K j) fun c ↦ {c.val}
  have hfc : ∀ i, IsClosed (f i) := by
    rintro (j | c)
    · exact (hKc j).preimage continuous_subtypeVal
    · exact isClosed_singleton
  have hfU : ⋃ i, f i = univ := by
    refine eq_univ_of_forall fun q ↦ ?_
    by_cases hq : q ∈ C₀
    · exact mem_iUnion.2 ⟨Sum.inr ⟨q, hq⟩, rfl⟩
    · obtain ⟨j, hj⟩ := hKY q.val (hQY q.property) fun ⟨c, hc, hcq⟩ ↦ hq (Subtype.ext hcq ▸ hc)
      exact mem_iUnion.2 ⟨Sum.inl j, hj⟩
  have : Countable C₀ := hC₀c.to_subtype
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hfc hfU
  rcases i with j | c
  · obtain ⟨c, hci, hcC⟩ := hC₀d.inter_open_nonempty _ isOpen_interior hi
    have h₁ : (c : Cantor) ∈ K j := interior_subset (s := f (Sum.inl j)) hci
    exact disjoint_left.1 (hKd j) h₁ ⟨c, hcC, rfl⟩
  · obtain ⟨q, hq⟩ := hi
    have hqc : q = c.val := interior_subset hq
    subst hqc
    obtain ⟨V, hV, hVeq⟩ := isOpen_induced_iff.1 (isOpen_interior (s := f (Sum.inr c)))
    have hqV : (c.val : Cantor) ∈ V := by
      have : c.val ∈ Subtype.val ⁻¹' V := hVeq ▸ hq
      exact this
    obtain ⟨y, ⟨hyV, hyQ⟩, hyq⟩ :=
      accPt_iff_nhds.1 (hQp.preperfect c.val c.val.property) V (hV.mem_nhds hqV)
    have : (⟨y, hyQ⟩ : Q) ∈ f (Sum.inr c) := by
      apply interior_subset
      rw [← hVeq]
      exact hyV
    exact hyq (congrArg Subtype.val this)

/-- The embedding of `X^ℕ` into `ℕ → ℕ → Bool`. -/
def incl (Y : Set Cantor) (w : ℕ → (Yᶜ : Set Cantor)) : Z := fun i ↦ (w i).val

theorem continuous_incl : Continuous (incl Y) :=
  continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)

theorem incl_injective : Function.Injective (incl Y) :=
  fun _ _ h ↦ funext fun i ↦ Subtype.ext (congrFun h i)

theorem range_incl : range (incl Y) = rows Y := by
  ext z
  exact ⟨fun ⟨w, hw⟩ i ↦ hw ▸ (w i).property, fun hz ↦ ⟨fun i ↦ ⟨z i, hz i⟩, rfl⟩⟩

/-- The countable power of the complement of `Y` is countable dense homogeneous. -/
theorem cdh_power (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    IsCountablyDenseHomogeneous (ℕ → (Yᶜ : Set Cantor)) := by
  refine ⟨inferInstance, fun D₁ D₂ h₁ hd₁ h₂ hd₂ ↦ ?_⟩
  have hdr : DenseRange (incl Y) := by
    rw [DenseRange, range_incl]
    exact dense_rows hY
  obtain ⟨h, hP, hAB⟩ := exists_homeomorph_match (P := rows Y) (A := incl Y '' D₁)
    (B := incl Y '' D₂) (fun qs ps _ hz ↦ move_mem_rows hs qs ps hz)
    (range_incl (Y := Y) ▸ image_subset_range _ _) (range_incl (Y := Y) ▸ image_subset_range _ _)
    (h₁.image _) (h₂.image _) (hdr.dense_image continuous_incl hd₁)
    (hdr.dense_image continuous_incl hd₂) (rows_control hL)
  have hrow : ∀ w, incl Y w ∈ rows Y := fun w ↦ range_incl (Y := Y) ▸ mem_range_self w
  have hmem : ∀ w i, h (incl Y w) i ∈ (Yᶜ : Set Cantor) := fun w ↦ by
    have := mem_image_of_mem h (hrow w)
    rw [hP] at this
    exact this
  have hmem' : ∀ w i, h.symm (incl Y w) i ∈ (Yᶜ : Set Cantor) := by
    intro w
    obtain ⟨x, hx, hxw⟩ : incl Y w ∈ h '' rows Y := hP.symm ▸ hrow w
    rw [← hxw, h.symm_apply_apply]
    exact hx
  let Φ : (ℕ → (Yᶜ : Set Cantor)) ≃ₜ (ℕ → (Yᶜ : Set Cantor)) :=
    { toFun := fun w i ↦ ⟨h (incl Y w) i, hmem w i⟩
      invFun := fun w i ↦ ⟨h.symm (incl Y w) i, hmem' w i⟩
      left_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h.symm (h (incl Y w)) i = (w i).val
        rw [h.symm_apply_apply]
        rfl
      right_inv := fun w ↦ funext fun i ↦ Subtype.ext <| by
        change h (h.symm (incl Y w)) i = (w i).val
        rw [h.apply_symm_apply]
        rfl
      continuous_toFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.continuous.comp continuous_incl)) _
      continuous_invFun := continuous_pi fun i ↦ Continuous.subtype_mk
        ((continuous_apply i).comp (h.symm.continuous.comp continuous_incl)) _ }
  refine ⟨Φ, incl_injective.image_injective ?_⟩
  rw [image_image, ← hAB, image_image]
  rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_020
