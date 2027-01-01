/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottAntichainSelections
public import TopologyByExample.Wip.ScottAntichainObstruction
import Mathlib.SetTheory.Ordinal.Rank
import Mathlib.Data.Finset.Max
import all TopologyByExample.Theorems.ScottRanks
import TopologyByExample.Theorems.SparseTwin051

/-!
# A rank obstruction for a universal sequence in a Scott dcpo

Consider an ordinal rank nonincreasing up the order and decreasing
strictly on extensions into a sufficiently late open set. Such a
rank exists whenever a sequence converges to every point without
an upper bound. In the first-countable locally compact Scott case,
for every such rank there is a countably cofinal limit at which
the lower rank cut is not a Gδ, even relative to a bounded compact
antichain in a prescribed nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Scott6120.Antichains

namespace TopologyByExample.ScottRankCuts

variable {X : Type} [TopologicalSpace X] {V : Set X}

/-- Extensions into a sufficiently late open set decrease the rank. -/
structure Falling (r : X → Ordinal.{0}) : Prop where
  anti : ∀ x y, SpecLE x y → r y ≤ r x
  drop : ∀ x, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧ ∀ y ∈ W, SpecLE x y → r y < r x

private theorem height_rank [DSpace X] (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i))
    (hm : Antitone U) (hn : ∀ i, (U i).Nonempty) (he : ¬ ∃ x, ∀ i, x ∈ U i) :
    ∃ r : X → Ordinal.{0}, Falling r := by
  let R (y x : X) := SpecLE x y ∧ ∃ i, x ∉ U i ∧ y ∈ U i
  have well : WellFounded R := by
    refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
    rintro ⟨a, ha⟩
    have mono (m n : ℕ) (h : m ≤ n) : SpecLE (a m) (a n) := by
      induction h with
      | refl => exact specLE_refl _
      | @step n _ ih => exact ih.trans (ha n).1
    have hd : DirectedOn SpecLE (range a) :=
      directedOn_range.mpr fun i j ↦
        ⟨max i j, mono _ _ (le_max_left _ _), mono _ _ (le_max_right _ _)⟩
    obtain ⟨z, hz, -⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty a) hd
    have deep (n) : a (n + 1) ∈ U n := by
      induction n with
      | zero =>
        obtain ⟨i, -, hi⟩ := (ha 0).2
        exact hm (Nat.zero_le _) hi
      | succ n ih =>
        obtain ⟨i, hi, hi'⟩ := (ha (n + 1)).2
        exact hm (show n + 1 ≤ i from lt_of_not_ge fun h ↦ hi (hm h ih)) hi'
    exact he ⟨z, fun i ↦ specLE_iff_forall_isOpen.mp (hz.1 _ (mem_range_self (i + 1)))
      _ (ho i) (deep i)⟩
  let : WellFounded R := well
  refine ⟨WellFounded.rank R, fun x y hxy ↦ ?_, fun x ↦ ?_⟩
  · rw [WellFounded.rank_eq R y]
    refine Ordinal.iSup_le fun z ↦ Order.succ_le_of_lt (WellFounded.rank_lt_of_rel ?_)
    obtain ⟨i, hi, hi'⟩ := z.property.2
    exact ⟨hxy.trans z.property.1, i,
      fun hx ↦ hi (specLE_iff_forall_isOpen.mp hxy _ (ho i) hx), hi'⟩
  · obtain ⟨i, hi⟩ := not_forall.mp (fun h ↦ he ⟨x, h⟩)
    exact ⟨U i, ho i, hn i, fun y hy hxy ↦
      WellFounded.rank_lt_of_rel (r := R) ⟨hxy, i, hi, hy⟩⟩

variable [FirstCountableTopology X] [LocallyCompactSpace X] (p : ℕ → X)
  (hp : ∀ x, Tendsto p atTop (𝓝 x))

include hp in
/-- The existence of a falling rank is automatic in the unbounded case. -/
theorem exists_falling [DSpace X] (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) :
    ∃ r : X → Ordinal.{0}, Falling r := by
  obtain ⟨K, -, ht, -, hn, hf⟩ := compact_layers p hp isOpen_univ ⟨p 0, trivial⟩
  refine height_rank (fun i ↦ interior (K i)) (fun _ ↦ isOpen_interior)
    (antitone_nat_of_succ_le fun i ↦ interior_subset.trans (ht i)) hn ?_
  rintro ⟨z, hz⟩
  refine hb ⟨z, fun i ↦ specLE_iff_forall_isOpen.mpr fun W hw hi ↦ ?_⟩
  obtain ⟨j, hj⟩ := hf W hw ⟨p i, hi⟩
  exact hj (interior_subset (hz j))

variable [ScottTopologySpace X] {r : X → Ordinal.{0}}

/-- A threshold that bounds the ranks on some nonempty open set. -/
private def Low (r : X → Ordinal.{0}) (x : X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ y ∈ U, r y ≤ r x

include hp in
private theorem late (hr : Falling r) (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ x ∈ W, ¬ Low r x := by
  by_contra! h
  have bad : (r '' {x | Low r x}).Nonempty := by
    obtain ⟨x, -, hx⟩ := h _ Subset.rfl hv hne
    exact ⟨_, x, hx, rfl⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ bad
  obtain ⟨U, hu, ⟨u, hU⟩, hb⟩ := ha
  obtain ⟨v, hv'⟩ := hne
  obtain ⟨k, hk⟩ := (((hp u).eventually (hu.mem_nhds hU)).and
    ((hp v).eventually (hv.mem_nhds hv'))).exists
  obtain ⟨K, hc, ht, hs, hn, hf⟩ := compact_layers p hp (hu.inter hv) ⟨p k, hk⟩
  have hant : Antitone K := antitone_nat_of_succ_le fun i ↦ (ht i).trans interior_subset
  choose y hy hy' using fun i ↦ h _ (interior_subset.trans ((hs i).trans inter_subset_right))
    isOpen_interior (hn i)
  obtain ⟨x, hx, hxy⟩ := SecondScott.lower_bound (hc 0) hu ((hs _).trans inter_subset_left) y
    (fun i ↦ hant (Nat.zero_le i) (interior_subset (hy i)))
  obtain ⟨O, ho, hO, hlt⟩ := hr.drop x
  obtain ⟨i, hi⟩ := hf O ho hO
  obtain ⟨j, hj, hj'⟩ := hxy i
  exact hmin _ (mem_image_of_mem r (hy' j))
    ((hlt _ (hi (hant hj (interior_subset (hy j)))) hj').trans_le (hb x hx))

omit [FirstCountableTopology X] [ScottTopologySpace X] [LocallyCompactSpace X] in
private theorem dense_finite (V : Set X) (hv : ∀ x ∈ V, ¬ Low r x) (T : Set X)
    (ht : T.Finite) (U : Set X) (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ y ∈ U, ∀ x ∈ T, x ∈ V → r x < r y := by
  rcases (T ∩ V).eq_empty_or_nonempty with he | he
  · obtain ⟨y, hy⟩ := hne
    exact ⟨y, hy, fun x hx hx' ↦ (he.subset (show x ∈ T ∩ V from ⟨hx, hx'⟩)).elim⟩
  obtain ⟨x, hx, hmax⟩ := (ht.inter_of_left V).toFinset.exists_max_image r
    (by simpa using he)
  simp only [Set.Finite.mem_toFinset] at hx hmax
  by_contra! h
  apply hv x hx.2
  refine ⟨U, hu, hne, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hz', hle⟩ := h y hy
  exact hle.trans (hmax z ⟨hz, hz'⟩)

omit [FirstCountableTopology X] in
private theorem dense (hr : Falling r) (V : Set X) (hv : ∀ x ∈ V, ¬ Low r x)
    (T : Set X) (ht : T.Countable) : Dense {y | ∀ x ∈ T, x ∈ V → r x < r y} := by
  rw [dense_iff_inter_open]
  intro U hu hn
  rcases T.eq_empty_or_nonempty with he | he
  · exact dense_finite V hv T (he ▸ finite_empty) U hu hn
  obtain ⟨f, hf⟩ := ht.exists_eq_range he
  subst T
  obtain ⟨x, hx⟩ := hn
  obtain ⟨L, hc, hl, hs⟩ := exists_compact_between (isCompact_singleton (x := x))
    hu (singleton_subset_iff.mpr hx)
  choose a ha ha' using fun n : ℕ ↦ dense_finite V hv (f '' Iic n) ((finite_Iic n).image f)
    _ isOpen_interior ⟨x, hl (mem_singleton _)⟩
  obtain ⟨z, hz, hza⟩ := SecondScott.lower_bound hc hu hs a (fun n ↦ interior_subset (ha n))
  refine ⟨z, hz, ?_⟩
  rintro _ ⟨i, rfl⟩ hi
  obtain ⟨j, hj, hj'⟩ := hza i
  exact (ha' j _ (mem_image_of_mem _ (show i ∈ Iic j from hj)) hi).trans_le (hr.anti z _ hj')

/-- The ranks on `S` have no largest member and their supremum gives
a relative cut which cannot be a countable intersection of opens. -/
@[expose] def Irregular (r : X → Ordinal.{0}) (K S : Set X) : Prop :=
  S.Countable ∧ S.Nonempty ∧ S ⊆ K ∧ (∀ x ∈ S, ∃ y ∈ S, r x < r y) ∧
    ¬ IsGδ {x : K | r x.val < ⨆ y : S, r y.val}

variable [DSpace X]

include hp in
/-- Every falling rank has a countably cofinal limit cut which fails
to be a Gδ on a bounded compact antichain in the given open set. -/
theorem irregular_cut (hr : Falling r) (hv : IsOpen V) (hne : V.Nonempty) :
    ∃ (z : X) (K S : Set X), IsCompact K ∧ K ⊆ V ∩ closure {z} ∧ IsAntichain SpecLE K ∧
      Irregular r K S := by
  obtain ⟨W, hw, ho, hn, hh⟩ := late p hp hr hv hne
  let D (x : X) := {y | x ∈ W → r x < r y}
  have hl (i x) (hx : x ∈ D i) (z) (hz : SpecLE z x) : z ∈ D i :=
    fun hi ↦ (hx hi).trans_le (hr.anti z x hz)
  obtain ⟨z, -, -, K, S, hk, hs, ha, hc, hS, hsub, hit, more, -⟩ :=
    ScottDenseLower.antichain hl (dense hr W hh) ho hn countable_empty
  have inc (x) (hx : x ∈ S) : ∃ y ∈ S, r x < r y := by
    obtain ⟨y, hy, hy'⟩ := more x hx
    exact ⟨y, hy, hy' (hs (hsub hx)).1⟩
  refine ⟨z, K, S, hk, fun _ h ↦ ⟨hw (hs h).1, (hs h).2⟩, ha, hc, hS, hsub, inc, ?_⟩
  intro hg
  let T := {x | r x < ⨆ y : S, r y.val}
  have ht : S ⊆ T := by
    intro x hx
    obtain ⟨y, hy, hlt⟩ := inc x hx
    exact hlt.trans_le (Ordinal.le_iSup (fun y : S ↦ r y.val) ⟨y, hy⟩)
  obtain ⟨x, hx, h⟩ := hit.relative hsub T hg ht
  obtain ⟨y, hy⟩ := Ordinal.lt_iSup_iff.mp hx.2
  exact hy.not_ge (h y.val y.property (hs (hsub y.property)).1).le

include hp in
/-- An unbounded universal sequence always yields a falling rank, and
every nonempty open exhibits the failure for that same rank. -/
theorem necessary (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) :
    ∃ r : X → Ordinal.{0}, Falling r ∧ ∀ V : Set X, IsOpen V → V.Nonempty →
      ∃ (z : X) (K S : Set X), IsCompact K ∧ K ⊆ V ∩ closure {z} ∧
        IsAntichain SpecLE K ∧ Irregular r K S := by
  obtain ⟨r, hr⟩ := exists_falling p hp hb
  exact ⟨r, hr, fun _ ↦ irregular_cut p hp hr⟩

end TopologyByExample.ScottRankCuts
