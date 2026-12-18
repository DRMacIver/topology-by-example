/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Order.PiLex
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.Consolidated.FreeBoolean
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Dimension`

Consolidated from 10 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Dimension/LindelofProd.lean
section _Consolidated_001

/-!
# Products of Lindelöf and σ-compact spaces

The product of a Lindelöf set and a compact set is Lindelöf (`IsLindelof.prod_isCompact`): cover
each slice `{x} × t` by finitely many members, thicken it to a tube `u × t` by the tube lemma, and
use countably many tubes. Hence the product of a Lindelöf space and a σ-compact space is Lindelöf
(`lindelofSpace_prod_of_sigmaCompactSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Dimension

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The product of a Lindelöf set and a compact set is Lindelöf. -/
theorem IsLindelof.prod_isCompact {s : Set X} {t : Set Y} (hs : IsLindelof s)
    (ht : IsCompact t) : IsLindelof (s ×ˢ t) := by
  refine isLindelof_of_countable_subcover fun {ι} U hUo hcov => ?_
  -- finitely many members cover each slice, and then a tube around it
  have hslice : ∀ x ∈ s, ∃ F : Finset ι, ∃ u : Set X, IsOpen u ∧ x ∈ u ∧
      u ×ˢ t ⊆ ⋃ i ∈ F, U i := by
    intro x hx
    have hc : IsCompact ({x} ×ˢ t) := isCompact_singleton.prod ht
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover U hUo
      (fun p hp => hcov (mk_mem_prod (mem_singleton_iff.1 hp.1 ▸ hx) hp.2))
    obtain ⟨u, v, hu, -, hxu, htv, huv⟩ := generalized_tube_lemma isCompact_singleton ht
      (isOpen_biUnion fun i _ => hUo i) hF
    exact ⟨F, u, hu, hxu (mem_singleton x), (prod_mono le_rfl htv).trans huv⟩
  choose! F u hu hxu hut using hslice
  obtain ⟨r, hrs, hrc, hsr⟩ : ∃ r ⊆ s, r.Countable ∧ s ⊆ ⋃ x ∈ r, u x := by
    obtain ⟨r, hrc, hsr⟩ := hs.elim_countable_subcover (fun x : s => u x)
      (fun x => hu x x.property) (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hxu x hx⟩)
    refine ⟨Subtype.val '' r, by simp, hrc.image _, ?_⟩
    rw [biUnion_image]
    exact hsr
  refine ⟨⋃ x ∈ r, (F x : Set ι), hrc.biUnion fun x _ => (F x).countable_toSet, ?_⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain ⟨x, hxr, hax⟩ := mem_iUnion₂.1 (hsr ha)
  obtain ⟨i, hiF, hi⟩ := mem_iUnion₂.1 (hut x (hrs hxr) (mk_mem_prod hax hb))
  exact mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨x, hxr, hiF⟩, hi⟩

/-- The product of a Lindelöf space and a σ-compact space is Lindelöf. -/
theorem lindelofSpace_prod_of_sigmaCompactSpace [LindelofSpace X] [SigmaCompactSpace Y] :
    LindelofSpace (X × Y) := by
  refine ⟨?_⟩
  have : (univ : Set (X × Y)) = ⋃ n, (univ : Set X) ×ˢ compactCovering Y n := by
    rw [← prod_iUnion, iUnion_compactCovering, univ_prod_univ]
  rw [this]
  exact isLindelof_iUnion fun n =>
    IsLindelof.prod_isCompact isLindelof_univ (isCompact_compactCovering Y n)

end TopologyByExample.Dimension

end
end _Consolidated_001

-- Source: Dimension/WageNCardinality.lean
section _Consolidated_002

/-!
# n-cardinality of closed sets in finite powers of a Polish space

A set `K` of `n`-tuples of points of `X` is *`n`-countable* if some countable set of points of
`X` meets every tuple of `K` in at least one coordinate. For `n = 1` this is ordinary
countability. We prove that a closed subset of `X ^ n`, for a Polish space `X`, which is not
`n`-countable cannot be blocked by fewer than continuum many points: for every `Z ⊆ X` of
cardinality below the continuum some tuple of `K` has no coordinate in `Z`.

The proof first removes from `K` the union of the basic open sets in which `K` is
`n`-countable; what remains is a nonempty closed set whose nonempty relatively open subsets are
all not `n`-countable. In such a set, any point `p` is followed by a point `q` none of whose
coordinates is a coordinate of `p`, and small closed neighbourhoods of `p` and `q` then have
disjoint coordinate sets. Iterating this splitting along a Cantor scheme in a complete metric
for `X` gives a family of tuples of `K` indexed by `ℕ → Bool`, with pairwise disjoint coordinate
sets. Each point of `Z` is a coordinate of at most one of them, so fewer than continuum many of
them meet `Z`.

## Main definitions

* `IsNCountable K`: the set `K ⊆ Fin n → X` is `n`-countable.

## Main results

* `exists_mem_forall_notMem_of_not_isNCountable`: a closed, not `n`-countable subset of
  `Fin n → X`, for `X` Polish, contains a tuple avoiding any given set of fewer than continuum
  many points.
* `exists_mem_notMem_of_not_countable`: the case of a closed uncountable subset of `X`.

## References

* T. C. Przymusiński, *Topological properties of product spaces and the notion of
  `n`-cardinality*, Topology Proc. 2 (1977), 233–241 (the notion of `n`-cardinality, and
  Theorem 1 there, stated for Borel sets, of which the result above for closed sets is a
  consequence; the proof above is a direct Cantor-scheme argument).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.Dimension

/-- A subset `K` of `Fin n → X` is *`n`-countable* if countably many points of `X` meet every
point of `K` in some coordinate. -/
def IsNCountable {X : Type*} {n : ℕ} (K : Set (Fin n → X)) : Prop :=
  ∃ Z : Set X, Z.Countable ∧ ∀ p ∈ K, ∃ i, p i ∈ Z

section NCountable

variable {X : Type*} {n : ℕ}

/-- A subset of an `n`-countable set is `n`-countable. -/
theorem IsNCountable.mono {K L : Set (Fin n → X)} (h : IsNCountable L) (hKL : K ⊆ L) :
    IsNCountable K := by
  obtain ⟨Z, hZ, hL⟩ := h
  exact ⟨Z, hZ, fun p hp => hL p (hKL hp)⟩

/-- The empty set is `n`-countable. -/
theorem isNCountable_empty : IsNCountable (∅ : Set (Fin n → X)) :=
  ⟨∅, countable_empty, fun _ hp => hp.elim⟩

/-- The union of two `n`-countable sets is `n`-countable. -/
theorem IsNCountable.union {K L : Set (Fin n → X)} (hK : IsNCountable K)
    (hL : IsNCountable L) : IsNCountable (K ∪ L) := by
  obtain ⟨Z, hZ, hK⟩ := hK
  obtain ⟨W, hW, hL⟩ := hL
  refine ⟨Z ∪ W, hZ.union hW, ?_⟩
  rintro p (hp | hp)
  · obtain ⟨i, hi⟩ := hK p hp
    exact ⟨i, Or.inl hi⟩
  · obtain ⟨i, hi⟩ := hL p hp
    exact ⟨i, Or.inr hi⟩

/-- A countable union of `n`-countable sets is `n`-countable. -/
theorem isNCountable_sUnion {𝒮 : Set (Set (Fin n → X))} (h𝒮 : 𝒮.Countable)
    (h : ∀ S ∈ 𝒮, IsNCountable S) : IsNCountable (⋃₀ 𝒮) := by
  choose Z hZ hS using h
  have := h𝒮.to_subtype
  refine ⟨⋃ S : 𝒮, Z S S.property, countable_iUnion fun S => hZ S S.property, ?_⟩
  rintro p ⟨S, hS𝒮, hpS⟩
  obtain ⟨i, hi⟩ := hS S hS𝒮 p hpS
  exact ⟨i, mem_iUnion.2 ⟨⟨S, hS𝒮⟩, hi⟩⟩

/-- A set which is not `n`-countable contains a tuple sharing no coordinate with a given
tuple. -/
theorem exists_mem_forall_notMem_range {K : Set (Fin n → X)} (hK : ¬ IsNCountable K)
    (p : Fin n → X) : ∃ q ∈ K, ∀ i, q i ∉ range p := by
  by_contra! h
  exact hK ⟨range p, countable_range p, h⟩

end NCountable

section Metric

variable {X : Type*} {n : ℕ}

/-- A set of tuples is *`n`-perfect* if it is closed and none of its nonempty relatively open
subsets is `n`-countable. -/
def IsNPerfect [TopologicalSpace X] (S : Set (Fin n → X)) : Prop :=
  IsClosed S ∧ ∀ U, IsOpen U → (S ∩ U).Nonempty → ¬ IsNCountable (S ∩ U)

/-- Two sets of tuples are *coordinate-disjoint* if no coordinate of a tuple of the first is a
coordinate of a tuple of the second. -/
def CoordDisjoint (S T : Set (Fin n → X)) : Prop :=
  ∀ p ∈ S, ∀ q ∈ T, ∀ i j, p i ≠ q j

/-- Coordinate-disjointness is symmetric. -/
theorem CoordDisjoint.symm {S T : Set (Fin n → X)} (h : CoordDisjoint S T) :
    CoordDisjoint T S :=
  fun p hp q hq i j hpq => h q hq p hp j i hpq.symm

variable [MetricSpace X]

/-- The closure of the trace of an open ball centred in an `n`-perfect set is a nonempty
`n`-perfect subset of it, inside the closed ball. -/
theorem IsNPerfect.closure_ball_inter {S : Set (Fin n → X)} (hS : IsNPerfect S)
    {x : Fin n → X} (hx : x ∈ S) {r : ℝ} (hr : 0 < r) :
    IsNPerfect (closure (Metric.ball x r ∩ S)) ∧ (closure (Metric.ball x r ∩ S)).Nonempty ∧
      closure (Metric.ball x r ∩ S) ⊆ S ∧
      closure (Metric.ball x r ∩ S) ⊆ Metric.closedBall x r := by
  refine ⟨⟨isClosed_closure, fun U hU hne => ?_⟩, ⟨x, subset_closure ⟨Metric.mem_ball_self hr,
    hx⟩⟩, closure_minimal inter_subset_right hS.1,
    closure_minimal (inter_subset_left.trans Metric.ball_subset_closedBall)
      Metric.isClosed_closedBall⟩
  rw [closure_inter_open_nonempty_iff hU] at hne
  have hne' : (S ∩ (Metric.ball x r ∩ U)).Nonempty := by
    obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := hne
    exact ⟨y, hy2, hy1, hy3⟩
  intro hc
  refine hS.2 _ (Metric.isOpen_ball.inter hU) hne' (hc.mono ?_)
  rintro y ⟨hy1, hy2, hy3⟩
  exact ⟨subset_closure ⟨hy2, hy1⟩, hy3⟩

/-- Diameter bound for the closure of the trace of a ball. -/
theorem ediam_closure_ball_inter_le (S : Set (Fin n → X)) (x : Fin n → X) (r : ℝ) :
    Metric.ediam (closure (Metric.ball x r ∩ S)) ≤ 2 * ENNReal.ofReal r := by
  rw [Metric.ediam_closure]
  exact (Metric.ediam_mono inter_subset_left).trans Metric.ediam_ball_le

/-- A nonempty `n`-perfect set contains two nonempty `n`-perfect subsets of small diameter
which are coordinate-disjoint. -/
theorem IsNPerfect.splitting {S : Set (Fin n → X)} (hS : IsNPerfect S) (hne : S.Nonempty)
    {ε : ENNReal} (hε : 0 < ε) :
    ∃ S₀ S₁ : Set (Fin n → X),
      (IsNPerfect S₀ ∧ S₀.Nonempty ∧ S₀ ⊆ S ∧ Metric.ediam S₀ ≤ ε) ∧
      (IsNPerfect S₁ ∧ S₁.Nonempty ∧ S₁ ⊆ S ∧ Metric.ediam S₁ ≤ ε) ∧ CoordDisjoint S₀ S₁ := by
  obtain ⟨p, hp⟩ := hne
  have hS' : ¬ IsNCountable S := by
    simpa using hS.2 univ isOpen_univ (by simpa using ⟨p, hp⟩)
  obtain ⟨q, hq, hqp⟩ := exists_mem_forall_notMem_range hS' p
  have hpos : ∀ i j, 0 < dist (p i) (q j) := fun i j =>
    dist_pos.2 fun h => hqp j ⟨i, h⟩
  have hev : ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r ∧ 2 * ENNReal.ofReal r < ε ∧
      ∀ i j, 3 * r < dist (p i) (q j) := by
    refine (eventually_mem_nhdsWithin.mono fun r (hr : r ∈ Ioi 0) => hr).and
      (Filter.Eventually.and ?_ ?_)
    · have h0 : Tendsto (fun r : ℝ => ENNReal.ofReal r) (𝓝[>] 0) (𝓝 0) := by
        simpa using (ENNReal.continuous_ofReal.tendsto 0).mono_left nhdsWithin_le_nhds
      have : Tendsto (fun r : ℝ => 2 * ENNReal.ofReal r) (𝓝[>] 0) (𝓝 0) := by
        simpa using ENNReal.Tendsto.const_mul h0 (Or.inr (by simp))
      exact this.eventually (gt_mem_nhds hε)
    · rw [eventually_all]
      intro i
      rw [eventually_all]
      intro j
      have : Tendsto (fun r : ℝ => 3 * r) (𝓝[>] 0) (𝓝 0) := by
        simpa only [
            mul_zero] using ((continuous_const_mul (3 : ℝ)).tendsto 0).mono_left nhdsWithin_le_nhds
      exact this.eventually (gt_mem_nhds (hpos i j))
  obtain ⟨r, hr, hrε, hrd⟩ := hev.exists
  obtain ⟨P0, N0, sub0, ball0⟩ := hS.closure_ball_inter hp hr
  obtain ⟨P1, N1, sub1, ball1⟩ := hS.closure_ball_inter hq hr
  refine ⟨_, _, ⟨P0, N0, sub0, (ediam_closure_ball_inter_le S p r).trans hrε.le⟩,
    ⟨P1, N1, sub1, (ediam_closure_ball_inter_le S q r).trans hrε.le⟩, ?_⟩
  intro a ha b hb i j hab
  have ha' : dist (a i) (p i) ≤ r :=
    (dist_le_pi_dist a p i).trans (Metric.mem_closedBall.1 (ball0 ha))
  have hb' : dist (b j) (q j) ≤ r :=
    (dist_le_pi_dist b q j).trans (Metric.mem_closedBall.1 (ball1 hb))
  have htri : dist (p i) (q j) ≤ dist (a i) (p i) + dist (b j) (q j) := by
    calc dist (p i) (q j) ≤ dist (p i) (a i) + dist (a i) (q j) := dist_triangle _ _ _
      _ = dist (a i) (p i) + dist (b j) (q j) := by rw [dist_comm, hab]
  linarith [hrd i j]

open CantorScheme in
/-- The Cantor scheme step: a nonempty `n`-perfect set in a complete metric space contains a
family of tuples, indexed by `ℕ → Bool`, any two distinct members of which have disjoint
coordinate sets. -/
theorem IsNPerfect.exists_nat_bool_coordDisjoint [CompleteSpace X] {C : Set (Fin n → X)}
    (hC : IsNPerfect C) (hnonempty : C.Nonempty) :
    ∃ f : (ℕ → Bool) → Fin n → X, range f ⊆ C ∧
      ∀ x y i j, f x i = f y j → x = y := by
  obtain ⟨u, -, upos', hu⟩ := exists_seq_strictAnti_tendsto' (zero_lt_one' ENNReal)
  have upos := fun n => (upos' n).1
  let P := Subtype fun E : Set (Fin n → X) => IsNPerfect E ∧ E.Nonempty
  choose C0 C1 h0 h1 hdisj using
    fun {C : Set (Fin n → X)} (hC : IsNPerfect C) (hnonempty : C.Nonempty) {ε : ENNReal}
      (hε : 0 < ε) => hC.splitting hnonempty hε
  let DP : List Bool → P := fun l => by
    induction l with
    | nil => exact ⟨C, ⟨hC, hnonempty⟩⟩
    | cons a l ih =>
      cases a
      · use C0 ih.property.1 ih.property.2 (upos (l.length + 1))
        exact ⟨(h0 _ _ _).1, (h0 _ _ _).2.1⟩
      use C1 ih.property.1 ih.property.2 (upos (l.length + 1))
      exact ⟨(h1 _ _ _).1, (h1 _ _ _).2.1⟩
  let D : List Bool → Set (Fin n → X) := fun l => (DP l).val
  have hanti : ClosureAntitone D := by
    refine Antitone.closureAntitone ?_ fun l => (DP l).property.1.1
    intro l a
    cases a
    · exact (h0 _ _ _).2.2.1
    exact (h1 _ _ _).2.2.1
  have hdiam : VanishingDiam D := by
    intro x
    apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
    · simp only [zero_le, eventually_atTop, implies_true, exists_const]
    rw [eventually_atTop]
    refine ⟨1, fun m (hm : 1 ≤ m) => ?_⟩
    rw [Nat.one_le_iff_ne_zero] at hm
    rcases Nat.exists_eq_succ_of_ne_zero hm with ⟨n, rfl⟩
    dsimp only [Nat.succ_eq_add_one, PiNat.res_succ]
    cases x n
    · convert (h0 _ _ _).2.2.2
      rw [PiNat.res_length]
    convert (h1 _ _ _).2.2.2
    rw [PiNat.res_length]
  have hdisj' : ∀ l (a b : Bool), a ≠ b → CoordDisjoint (D (a :: l)) (D (b :: l)) := by
    rintro l (a | a) (b | b) hab <;> try contradiction
    · exact hdisj _ _ _
    exact (hdisj _ _ _).symm
  have hdom : ∀ {x : ℕ → Bool}, x ∈ (inducedMap D).1 := fun {x} => by
    rw [hanti.map_of_vanishingDiam hdiam fun l => (DP l).property.2]
    apply mem_univ
  refine ⟨fun x => (inducedMap D).2 ⟨x, hdom⟩, ?_, ?_⟩
  · rintro y ⟨x, rfl⟩
    exact map_mem ⟨_, hdom⟩ 0
  intro x y i j hxy
  apply PiNat.res_injective
  ext k : 1
  induction k with
  | zero => simp only [PiNat.res_zero]
  | succ k ih =>
    simp only [PiNat.res_succ, List.cons.injEq]
    refine ⟨?_, ih⟩
    by_contra hne
    have hx : (inducedMap D).2 ⟨x, hdom⟩ ∈ D (x k :: PiNat.res x k) := by
      rw [← PiNat.res_succ]
      exact map_mem ⟨x, hdom⟩ (k + 1)
    have hy : (inducedMap D).2 ⟨y, hdom⟩ ∈ D (y k :: PiNat.res x k) := by
      rw [ih, ← PiNat.res_succ]
      exact map_mem ⟨y, hdom⟩ (k + 1)
    exact hdisj' _ _ _ hne _ hx _ hy i j hxy

end Metric

section Kernel

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X] {n : ℕ}

/-- A closed set of tuples which is not `n`-countable contains a nonempty `n`-perfect set. -/
theorem exists_isNPerfect_subset {K : Set (Fin n → X)} (hK : IsClosed K)
    (hunc : ¬ IsNCountable K) : ∃ K' ⊆ K, IsNPerfect K' ∧ K'.Nonempty := by
  obtain ⟨𝓑, h𝓑c, -, h𝓑⟩ := TopologicalSpace.exists_countable_basis (Fin n → X)
  set 𝒞 := {B ∈ 𝓑 | IsNCountable (K ∩ B)} with h𝒞
  set K' := K \ ⋃₀ 𝒞 with hK'
  have hrest : IsNCountable (K \ K') := by
    refine (isNCountable_sUnion ((h𝓑c.mono (show 𝒞 ⊆ 𝓑 from sep_subset _ _)).image (K ∩ ·))
      ?_).mono ?_
    · rintro _ ⟨B, hB, rfl⟩
      exact hB.2
    · rintro p ⟨hpK, hpK'⟩
      have : p ∈ ⋃₀ 𝒞 := by
        by_contra h
        exact hpK' ⟨hpK, h⟩
      obtain ⟨B, hB, hpB⟩ := this
      exact ⟨K ∩ B, ⟨B, hB, rfl⟩, hpK, hpB⟩
  have hK'c : IsClosed K' := by
    refine hK.sdiff (isOpen_sUnion fun B hB => h𝓑.isOpen hB.1)
  have hK'unc : ¬ IsNCountable K' := fun h => hunc ((h.union hrest).mono (by
    intro p hp
    by_cases h : p ∈ K'
    · exact Or.inl h
    · exact Or.inr ⟨hp, h⟩))
  refine ⟨K', sdiff_subset, ⟨hK'c, fun U hU hne h => ?_⟩, ?_⟩
  · obtain ⟨p, hpK', hpU⟩ := hne
    obtain ⟨B, hB, hpB, hBU⟩ := h𝓑.exists_subset_of_mem_open hpU hU
    have hB' : IsNCountable (K ∩ B) := by
      refine (h.union hrest).mono ?_
      rintro y ⟨hyK, hyB⟩
      by_cases hy : y ∈ K'
      · exact Or.inl ⟨hy, hBU hyB⟩
      · exact Or.inr ⟨hyK, hy⟩
    exact hpK'.2 ⟨B, ⟨hB, hB'⟩, hpB⟩
  · by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hK'unc (h ▸ isNCountable_empty)

end Kernel

/-- The Cantor space `ℕ → Bool` has the cardinality of the continuum. -/
theorem mk_nat_bool : #(ℕ → Bool) = 𝔠 := by
  rw [← power_def, mk_bool, mk_nat, two_power_aleph0]

/-- **A form of Przymusiński's `n`-cardinality theorem.** If `K` is a closed subset of
`Fin n → X`, for `X` Polish, which is not `n`-countable, then for every set `Z` of fewer than
continuum many points some point of `K` has no coordinate in `Z`. -/
theorem exists_mem_forall_notMem_of_not_isNCountable {X : Type} [TopologicalSpace X]
    [PolishSpace X] {n : ℕ} {K : Set (Fin n → X)} (hK : IsClosed K) (hunc : ¬ IsNCountable K)
    {Z : Set X} (hZ : #Z < 𝔠) : ∃ p ∈ K, ∀ i, p i ∉ Z := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable X
  obtain ⟨K', hK'K, hK', hne⟩ := exists_isNPerfect_subset hK hunc
  obtain ⟨f, hfK, hf⟩ := hK'.exists_nat_bool_coordDisjoint hne
  by_contra! h
  have hmeet : ∀ x, ∃ i, f x i ∈ Z := fun x => h (f x) (hK'K (hfK ⟨x, rfl⟩))
  choose g hg using hmeet
  have hinj : Function.Injective fun x => (⟨f x (g x), hg x⟩ : Z) := by
    intro x y hxy
    exact hf x y (g x) (g y) (congrArg Subtype.val hxy)
  have := (mk_le_of_injective hinj).trans_lt hZ
  rw [mk_nat_bool] at this
  exact this.false

/-- A closed uncountable subset of a Polish space contains a point outside any given set of
fewer than continuum many points. -/
theorem exists_mem_notMem_of_not_countable {X : Type} [TopologicalSpace X] [PolishSpace X]
    {K : Set X} (hK : IsClosed K) (hunc : ¬ K.Countable) {Z : Set X} (hZ : #Z < 𝔠) :
    ∃ x ∈ K, x ∉ Z := by
  obtain ⟨f, hfK, -, hf⟩ := hK.exists_nat_bool_injection_of_not_countable hunc
  by_contra! h
  have hinj : Function.Injective fun x => (⟨f x, h _ (hfK ⟨x, rfl⟩)⟩ : Z) := by
    intro x y hxy
    exact hf (congrArg Subtype.val hxy)
  have := (mk_le_of_injective hinj).trans_lt hZ
  rw [mk_nat_bool] at this
  exact this.false

end TopologyByExample.Dimension

end
end _Consolidated_002

-- Source: Dimension/WageSup.lean
section _Consolidated_003

/-!
# The supremum function on the Cantor space and its graph topology

Points of the Cantor space `ℕ → Bool` are read as sets of indices of an enumeration
`rat01 : ℕ → ℝ` of the rationals in `(0, 1)`. The function `sup01` sends a point to the supremum
of `0` and the enumerated rationals it contains. It is lower semicontinuous, so the *graph
topology* `rho` (the coarsest topology finer than the Cantor topology making `sup01` continuous)
is Polish.

Two properties of `rho` are proved; they are the analytic heart of the proof, formalized here,
that M. Wage's two Lindelöf zero-dimensional spaces have a product that is not strongly
zero-dimensional. They follow the reconstruction of that proof described in `WageExample`.

* `exists_fat_level`: every `rho`-neighbourhood of a point `y` with `0 < sup01 y` contains an
  uncountable Cantor-closed set on which `sup01` is constant.
* `not_countable_frontier`: a `rho`-open set containing a point of height in `(0, b)` and no
  point of height `b` has uncountable `rho`-frontier. The proof climbs along increasing chains of
  points: the height can only be raised continuously by adding rationals just above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### An enumeration of the rationals in `(0, 1)` -/

/-- The rationals strictly between `0` and `1`, as real numbers. -/
def rat01Set : Set ℝ := range ((↑) : ℚ → ℝ) ∩ Ioo 0 1

theorem rat01Set_countable : rat01Set.Countable :=
  (countable_range _).mono inter_subset_left

theorem rat01Set_nonempty : rat01Set.Nonempty :=
  ⟨((1 / 2 : ℚ) : ℝ), ⟨_, rfl⟩, by norm_num, by norm_num⟩

/-- An enumeration of the rationals strictly between `0` and `1`. -/
def rat01 : ℕ → ℝ := (rat01Set_countable.exists_eq_range rat01Set_nonempty).choose

theorem range_rat01 : range rat01 = rat01Set :=
  (rat01Set_countable.exists_eq_range rat01Set_nonempty).choose_spec.symm

theorem rat01_mem (n : ℕ) : rat01 n ∈ Ioo (0 : ℝ) 1 := by
  have h : rat01 n ∈ rat01Set := range_rat01 ▸ mem_range_self n
  exact h.2

theorem rat01_pos (n : ℕ) : 0 < rat01 n := (rat01_mem n).1

theorem rat01_lt_one (n : ℕ) : rat01 n < 1 := (rat01_mem n).2

/-- Every nonempty open subinterval of `[0, 1]` contains infinitely many enumerated rationals. -/
theorem infinite_setOf_rat01_mem {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    {n | rat01 n ∈ Ioo a b}.Infinite := by
  intro hfin
  obtain ⟨p, hap, hpb⟩ := exists_rat_btwn hab
  obtain ⟨q, hpq, hqb⟩ := exists_rat_btwn hpb
  have hpq' : p < q := by exact_mod_cast hpq
  have hinf : ((↑) '' Ioo p q : Set ℝ).Infinite :=
    (Ioo_infinite hpq').image Rat.cast_injective.injOn
  apply hinf ((hfin.image rat01).subset _)
  rintro _ ⟨t, ⟨hpt, htq⟩, rfl⟩
  have hpt' : (p : ℝ) < t := by exact_mod_cast hpt
  have htq' : (t : ℝ) < q := by exact_mod_cast htq
  have hmem : (t : ℝ) ∈ rat01Set :=
    ⟨⟨t, rfl⟩, by linarith, by linarith⟩
  rw [← range_rat01] at hmem
  obtain ⟨n, hn⟩ := hmem
  exact ⟨n, ⟨by rw [hn]; linarith, by rw [hn]; linarith⟩, hn⟩

/-- Beyond any index there is an enumerated rational in any open subinterval of `[0, 1]`. -/
theorem exists_rat01_mem {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) (N : ℕ) :
    ∃ n, N ≤ n ∧ rat01 n ∈ Ioo a b := by
  obtain ⟨n, hn, hNn⟩ := (infinite_setOf_rat01_mem ha hab hb).exists_gt N
  exact ⟨n, hNn.le, hn⟩

/-! ### The supremum function -/

/-- The `n`-th term of the supremum defining `sup01`. -/
def supTerm (x : ℕ → Bool) (n : ℕ) : ℝ := if x n = true then rat01 n else 0

theorem supTerm_nonneg (x : ℕ → Bool) (n : ℕ) : 0 ≤ supTerm x n := by
  unfold supTerm; split_ifs
  · exact (rat01_pos n).le
  · exact le_rfl

theorem supTerm_le_one (x : ℕ → Bool) (n : ℕ) : supTerm x n ≤ 1 := by
  unfold supTerm; split_ifs
  · exact (rat01_lt_one n).le
  · exact zero_le_one

theorem bddAbove_supTerm (x : ℕ → Bool) : BddAbove (range (supTerm x)) :=
  ⟨1, by rintro _ ⟨n, rfl⟩; exact supTerm_le_one x n⟩

/-- The supremum of `0` and of the enumerated rationals whose indices belong to `x`. -/
def sup01 (x : ℕ → Bool) : ℝ := ⨆ n, supTerm x n

theorem le_sup01 {x : ℕ → Bool} {n : ℕ} (h : x n = true) : rat01 n ≤ sup01 x :=
  le_ciSup_of_le (bddAbove_supTerm x) n (by simp only [supTerm, h, ↓reduceIte, Std.le_refl])

theorem sup01_nonneg (x : ℕ → Bool) : 0 ≤ sup01 x :=
  le_ciSup_of_le (bddAbove_supTerm x) 0 (supTerm_nonneg x 0)

theorem sup01_le {x : ℕ → Bool} {c : ℝ} (hc : 0 ≤ c) (h : ∀ n, x n = true → rat01 n ≤ c) :
    sup01 x ≤ c := by
  refine ciSup_le fun n => ?_
  unfold supTerm; split_ifs with hn
  · exact h n hn
  · exact hc

theorem sup01_le_one (x : ℕ → Bool) : sup01 x ≤ 1 :=
  sup01_le zero_le_one fun n _ => (rat01_lt_one n).le

theorem sup01_mono {x y : ℕ → Bool} (h : ∀ n, x n = true → y n = true) : sup01 x ≤ sup01 y :=
  sup01_le (sup01_nonneg y) fun n hn => le_sup01 (h n hn)

theorem exists_lt_rat01_of_lt_sup01 {x : ℕ → Bool} {c : ℝ} (hc0 : 0 ≤ c) (hc : c < sup01 x) :
    ∃ n, x n = true ∧ c < rat01 n := by
  by_contra! H
  exact (sup01_le hc0 H).not_gt hc

theorem sup01_update_true (x : ℕ → Bool) (n : ℕ) :
    sup01 (Function.update x n true) = max (sup01 x) (rat01 n) := by
  apply le_antisymm
  · refine sup01_le ((sup01_nonneg x).trans (le_max_left _ _)) fun m hm => ?_
    rcases eq_or_ne m n with rfl | hmn
    · exact le_max_right _ _
    · rw [Function.update_of_ne hmn] at hm
      exact (le_sup01 hm).trans (le_max_left _ _)
  · refine max_le (sup01_mono fun m hm => ?_) (le_sup01 (by simp only [Function.update_self]))
    rcases eq_or_ne m n with rfl | hmn
    · simp only [Function.update_self]
    · rwa [Function.update_of_ne hmn]

theorem lowerSemicontinuous_sup01 : LowerSemicontinuous sup01 := by
  refine lowerSemicontinuous_ciSup bddAbove_supTerm fun n => ?_
  have hc : Continuous fun x : ℕ → Bool => supTerm x n :=
    (continuous_of_discreteTopology (f := fun b : Bool => if b = true then rat01 n else 0)).comp
      (continuous_apply n)
  exact hc.lowerSemicontinuous

/-- If two points agree off a set of indices whose rationals lie below half the height of the
first, they have the same height. -/
theorem sup01_eq_of_eqOn {x y : ℕ → Bool} (hx : 0 < sup01 x)
    (h : ∀ n, x n ≠ y n → rat01 n < sup01 x / 2) : sup01 y = sup01 x := by
  apply le_antisymm
  · refine sup01_le (sup01_nonneg x) fun n hn => ?_
    by_cases hxy : x n = y n
    · exact le_sup01 (hxy.trans hn)
    · linarith [h n hxy]
  · by_contra! hlt
    have hhalf : sup01 x / 2 ≤ sup01 y := by
      by_contra! H
      obtain ⟨n, hn, hlt'⟩ := exists_lt_rat01_of_lt_sup01 (by linarith) (half_lt_self hx)
      by_cases hxy : x n = y n
      · have := le_sup01 (hxy ▸ hn : y n = true); linarith
      · linarith [h n hxy]
    obtain ⟨n, hn, hlt'⟩ := exists_lt_rat01_of_lt_sup01 (sup01_nonneg y) hlt
    by_cases hxy : x n = y n
    · have := le_sup01 (hxy ▸ hn : y n = true); linarith
    · linarith [h n hxy]

/-! ### The graph topology -/

/-- The graph topology: the coarsest topology on the Cantor space finer than the product
topology for which `sup01` is continuous. -/
@[reducible] def rho : TopologicalSpace (ℕ → Bool) :=
  TopologicalSpace.induced (fun x => (x, sup01 x)) inferInstance

theorem rho_le : rho ≤ (inferInstance : TopologicalSpace (ℕ → Bool)) := by
  intro s hs
  exact ⟨s ×ˢ univ, hs.prod isOpen_univ, by ext; simp⟩

theorem continuous_sup01_rho : Continuous[rho, inferInstance] sup01 := by
  have h : Continuous[rho, inferInstance] (fun x : ℕ → Bool => (x, sup01 x)) :=
    continuous_induced_dom
  exact @Continuous.snd _ _ _ rho _ _ _ h

theorem continuous_id_rho : Continuous[rho, inferInstance] (id : (ℕ → Bool) → (ℕ → Bool)) :=
  continuous_id_of_le rho_le

/-- In the Cantor space, cylinders form a neighbourhood basis. -/
theorem mem_nhds_cantor_iff {x : ℕ → Bool} {W : Set (ℕ → Bool)} :
    W ∈ 𝓝 x ↔ ∃ N, PiNat.cylinder x N ⊆ W := by
  constructor
  · intro hW
    obtain ⟨t, ⟨y, N, rfl⟩, hxt, htW⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).mem_nhds_iff.mp hW
    exact ⟨N, by rwa [(PiNat.mem_cylinder_iff_eq.mp hxt)]⟩
  · rintro ⟨N, hN⟩
    exact Filter.mem_of_superset
      ((PiNat.isOpen_cylinder (fun _ : ℕ => Bool) x N).mem_nhds (PiNat.self_mem_cylinder x N)) hN

/-- The basic `rho`-neighbourhoods: agree on an initial segment, and nearly the same height. -/
def basicNhd (x : ℕ → Bool) (N : ℕ) (ε : ℝ) : Set (ℕ → Bool) :=
  {y | (∀ n < N, y n = x n) ∧ |sup01 y - sup01 x| < ε}

theorem nhds_rho (x : ℕ → Bool) :
    @nhds _ rho x = 𝓝 x ⊓ Filter.comap sup01 (𝓝 (sup01 x)) := by
  change @nhds _ (TopologicalSpace.induced (fun x : ℕ → Bool => (x, sup01 x)) inferInstance) x = _
  rw [nhds_induced, nhds_prod_eq, Filter.comap_prod]
  simp only [Function.comp_def, Filter.comap_id']

theorem mem_nhds_rho_iff {x : ℕ → Bool} {W : Set (ℕ → Bool)} :
    W ∈ @nhds _ rho x ↔ ∃ N, ∃ ε > 0, basicNhd x N ε ⊆ W := by
  rw [nhds_rho]
  constructor
  · intro hW
    obtain ⟨U, hU, V, hV, hUV⟩ := Filter.mem_inf_iff_superset.mp hW
    obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp hU
    obtain ⟨S, hS, hSV⟩ := Filter.mem_comap.mp hV
    obtain ⟨ε, hε, hεS⟩ := Metric.mem_nhds_iff.mp hS
    refine ⟨N, ε, hε, fun y hy => hUV ⟨hN (PiNat.mem_cylinder_iff.mpr hy.1), hSV ?_⟩⟩
    exact hεS (by rw [Metric.mem_ball, Real.dist_eq]; exact hy.2)
  · rintro ⟨N, ε, hε, hW⟩
    refine Filter.mem_of_superset (Filter.inter_mem_inf
      (mem_nhds_cantor_iff.mpr ⟨N, subset_rfl⟩)
      (Filter.preimage_mem_comap (Metric.ball_mem_nhds _ hε))) ?_
    rintro y ⟨hy1, hy2⟩
    refine hW ⟨PiNat.mem_cylinder_iff.mp hy1, ?_⟩
    rwa [Set.mem_preimage, Metric.mem_ball, Real.dist_eq] at hy2

theorem basicNhd_mem_nhds_rho (x : ℕ → Bool) (N : ℕ) {ε : ℝ} (hε : 0 < ε) :
    basicNhd x N ε ∈ @nhds _ rho x :=
  mem_nhds_rho_iff.mpr ⟨N, ε, hε, subset_rfl⟩

/-- The graph of `sup01` is a `G_δ` subset of `(ℕ → Bool) × ℝ`. -/
theorem isGδ_graph_sup01 : IsGδ (range fun x : ℕ → Bool => (x, sup01 x)) := by
  have hrange : (range fun x : ℕ → Bool => (x, sup01 x)) =
      {p : (ℕ → Bool) × ℝ | sup01 p.1 ≤ p.2} ∩
        ⋂ m : ℕ, {p : (ℕ → Bool) × ℝ | p.2 - 1 / (m + 1) < sup01 p.1} := by
    ext ⟨x, t⟩
    simp only [mem_range, Prod.mk.injEq, mem_inter_iff, mem_ofPred_eq, mem_iInter]
    constructor
    · rintro ⟨y, rfl, rfl⟩
      refine ⟨le_rfl, fun m => ?_⟩
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · rintro ⟨h1, h2⟩
      refine ⟨x, rfl, le_antisymm h1 ?_⟩
      by_contra! hlt
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hlt)
      linarith [h2 m]
  rw [hrange]
  have : PolishSpace ((ℕ → Bool) × ℝ) := { }
  refine IsGδ.inter (IsClosed.isGδ ?_) (IsGδ.iInter_of_isOpen fun m => ?_)
  · exact lowerSemicontinuous_iff_isClosed_epigraph.mp lowerSemicontinuous_sup01
  · have hlsc : LowerSemicontinuous fun p : (ℕ → Bool) × ℝ => sup01 p.1 - p.2 :=
      LowerSemicontinuous.add (fun p y hy => (continuous_fst.tendsto p).eventually
        (lowerSemicontinuous_sup01 p.1 y hy) : LowerSemicontinuous fun p : (ℕ → Bool) × ℝ =>
          sup01 p.1)
        (continuous_snd.neg.lowerSemicontinuous)
    have := hlsc.isOpen_preimage (-(1 / ((m : ℝ) + 1)))
    convert this using 1
    ext p
    simp only [mem_ofPred_eq, mem_preimage, mem_Ioi]
    constructor <;> intro h <;> linarith

theorem polishSpace_rho : @PolishSpace (ℕ → Bool) rho := by
  have : PolishSpace ((ℕ → Bool) × ℝ) := { }
  have : PolishSpace (range fun x : ℕ → Bool => (x, sup01 x)) := isGδ_graph_sup01.polishSpace
  have hinj : Function.Injective fun x : ℕ → Bool => (x, sup01 x) :=
    fun x y h => (Prod.mk.inj h).1
  have h := (Equiv.ofInjective _ hinj).polishSpace_induced
  have e : rho = TopologicalSpace.induced (Equiv.ofInjective _ hinj)
      (TopologicalSpace.induced Subtype.val inferInstance) := by
    rw [induced_compose]; rfl
  rw [e]
  exact h

end TopologyByExample.Dimension.Wage

end
end _Consolidated_003

-- Source: Dimension/WageData.lean
section _Consolidated_004

/-!
# The combinatorial data of Wage's example

`WageData` collects what the transfinite construction of M. Wage's example provides, on the
Cantor space `ℕ → Bool` with its graph topology `rho` (see `WageSup`):

* a set `A` meeting every uncountable `rho`-closed set in more than countably many points, whose
  complement meets every closed `n`-uncountable subset of `(ℕ → Bool)ⁿ` in an `n`-tuple
  (Przymusiński's weak `n`-Bernstein property, used to make the finite powers of the refined
  space Lindelöf);
* a countable `rho`-dense set `D ⊆ A`;
* for every point of `A`, a sequence in `D` converging to it in `rho` (constant on `D`), such
  that every splitting of `D` whose two halves have uncountably many common `rho`-closure points
  is realised by the two parities of the sequence at some point of `A \ D`.

The refined space and the product counterexample are built from any such data; the data are
constructed in `WageRecursion`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- The data from which Wage's refined Cantor space and its metrizable partner are built. -/
structure WageData where
  /-- The set of points refined by convergent-sequence neighbourhoods; also the metrizable
  factor. -/
  A : Set (ℕ → Bool)
  /-- A countable `rho`-dense subset of `A`; its points become isolated. -/
  D : Set (ℕ → Bool)
  /-- The convergent sequences attached to the points of `A`. -/
  seq : (ℕ → Bool) → ℕ → (ℕ → Bool)
  /-- `D` is contained in `A`. -/
  D_subset : D ⊆ A
  /-- `D` is countable. -/
  D_countable : D.Countable
  /-- `D` is dense in the graph topology. -/
  D_dense : ∀ x, x ∈ closure[rho] D
  /-- `A` meets every uncountable `rho`-closed set outside every countable set. -/
  A_fat : ∀ F : Set (ℕ → Bool), IsClosed[rho] F → ¬ F.Countable →
    ∀ G : Set (ℕ → Bool), G.Countable → ∃ x ∈ A ∩ F, x ∉ G
  /-- The complement of `A` is weakly `n`-Bernstein for every `n`. -/
  compl_bernstein : ∀ (n : ℕ) (K : Set (Fin n → ℕ → Bool)), IsClosed K →
    (∀ p ∈ K, ∃ i, p i ∈ A) → IsNCountable K
  /-- The sequences attached to points of `A` lie in `D`. -/
  seq_mem : ∀ x ∈ A, ∀ m, seq x m ∈ D
  /-- The sequence attached to a point of `A` converges to it in the graph topology. -/
  seq_tendsto : ∀ x ∈ A, Tendsto (seq x) atTop (@nhds _ rho x)
  /-- The sequence attached to a point of `D` is constant. -/
  seq_of_mem_D : ∀ x ∈ D, ∀ m, seq x m = x
  /-- Every splitting of `D` with uncountably many common closure points is realised by a
  sequence that is frequently in each half. -/
  split : ∀ E ⊆ D, ¬ (closure[rho] E ∩ closure[rho] (D \ E)).Countable →
    ∃ x ∈ A \ D, ∀ N, (∃ m ≥ N, seq x m ∈ E) ∧ (∃ m ≥ N, seq x m ∉ E)

end TopologyByExample.Dimension.Wage

end
end _Consolidated_004

-- Source: Dimension/WageFrontier.lean
section _Consolidated_005

/-!
# Fat levels and large frontiers for the graph topology of the supremum

For the graph topology `rho` of `sup01` on the Cantor space:

* `exists_fat_level`: every point of positive height has, inside each of its basic
  `rho`-neighbourhoods, an uncountable Cantor-closed set of points of the same height.
* `not_countable_frontier`: a `rho`-open set `W` containing a point of height in `(0, b)` and no
  point of height `b` has uncountably many `rho`-closure points outside `W`.

For the second statement, fix the values of a point of `W` on an infinite set `P` of indices of
small rationals. If no closure point of `W` with these values lay outside `W`, a maximizing
increasing chain inside `W` would converge to a point of `W` of height `t < b`; adding one
rational just above `t` gives a point of `W` above the whole chain, contradicting maximality.
Different values on `P` give different closure points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Dimension.Wage

/-! ### Points agreeing with a given point off an infinite set -/

/-- The points agreeing with `y` outside the index set `P`. -/
def agreeOff (P : Set ℕ) (y : ℕ → Bool) : Set (ℕ → Bool) := {z | ∀ n ∉ P, z n = y n}

theorem isClosed_agreeOff (P : Set ℕ) (y : ℕ → Bool) : IsClosed (agreeOff P y) := by
  have : agreeOff P y = ⋂ n ∈ Pᶜ, {z : ℕ → Bool | z n = y n} := by
    ext z; simp only [agreeOff, mem_ofPred_eq, mem_compl_iff, mem_iInter]
  rw [this]
  exact isClosed_biInter fun n _ => isClosed_eq (continuous_apply n) continuous_const

theorem self_mem_agreeOff (P : Set ℕ) (y : ℕ → Bool) : y ∈ agreeOff P y := fun _ _ => rfl

open Classical in
/-- Fill the indices of `P` with the values of `π`, in increasing order, keeping `y` elsewhere. -/
def fillOff (P : Set ℕ) (y : ℕ → Bool) (π : ℕ → Bool) : ℕ → Bool :=
  fun n => if n ∈ P then π (Nat.count (· ∈ P) n) else y n

theorem fillOff_mem (P : Set ℕ) (y π : ℕ → Bool) : fillOff P y π ∈ agreeOff P y := by
  intro n hn
  simp only [fillOff, hn, ↓reduceIte]

theorem fillOff_injective {P : Set ℕ} (hP : P.Infinite) (y : ℕ → Bool) :
    Function.Injective (fillOff P y) := by
  classical
  intro π π' h
  funext k
  have hk : Nat.nth (· ∈ P) k ∈ P := Nat.nth_mem_of_infinite hP k
  have := congrFun h (Nat.nth (· ∈ P) k)
  simp only [fillOff, hk, ite_true] at this
  convert this using 2 <;> exact (Nat.count_nth_of_infinite hP k).symm

theorem not_countable_nat_bool : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  have h1 := Cardinal.mk_le_aleph0_iff.mpr (Set.countable_univ_iff.mp h)
  rw [mk_nat_bool] at h1
  exact aleph0_lt_continuum.not_ge h1

theorem not_countable_agreeOff {P : Set ℕ} (hP : P.Infinite) (y : ℕ → Bool) :
    ¬ (agreeOff P y).Countable := by
  intro h
  apply not_countable_nat_bool
  have : (univ : Set (ℕ → Bool)) ⊆ fillOff P y ⁻¹' agreeOff P y :=
    fun π _ => fillOff_mem P y π
  exact (h.preimage (fillOff_injective hP y)).mono this

/-- The indices beyond `N` of the rationals below `c`, for `0 < c ≤ 1`, form an infinite set. -/
theorem infinite_lowIndices {c : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (N : ℕ) :
    {n | N ≤ n ∧ rat01 n < c}.Infinite := by
  refine Set.infinite_of_forall_exists_gt fun M => ?_
  obtain ⟨n, hn, hmem⟩ := exists_rat01_mem le_rfl hc hc1 (max N (M + 1))
  exact ⟨n, ⟨(le_max_left _ _).trans hn, hmem.2⟩, by omega⟩

theorem sup01_of_mem_agreeOff {N : ℕ} {y z : ℕ → Bool} (hy : 0 < sup01 y)
    (hz : z ∈ agreeOff {n | N ≤ n ∧ rat01 n < sup01 y / 2} y) : sup01 z = sup01 y := by
  refine sup01_eq_of_eqOn hy fun n hn => ?_
  by_contra h
  exact hn (hz n fun hP => h hP.2).symm

/-- **Fat levels.** Inside every basic `rho`-neighbourhood of a point of positive height there
is an uncountable Cantor-closed set of points of the same height. -/
theorem exists_fat_level {y : ℕ → Bool} (hy : 0 < sup01 y) (N : ℕ) :
    ∃ K : Set (ℕ → Bool), IsClosed K ∧ ¬ K.Countable ∧
      ∀ z ∈ K, (∀ n < N, z n = y n) ∧ sup01 z = sup01 y := by
  refine ⟨agreeOff {n | N ≤ n ∧ rat01 n < sup01 y / 2} y, isClosed_agreeOff _ _,
    not_countable_agreeOff (infinite_lowIndices (by linarith)
      (by linarith [sup01_le_one y]) N) y, fun z hz => ⟨fun n hn => hz n ?_,
      sup01_of_mem_agreeOff hy hz⟩⟩
  intro h
  exact absurd h.1 (by omega)

/-! ### Large frontiers -/

/-- The order of the Cantor space viewed as subsets of `ℕ`. -/
def Below (y y' : ℕ → Bool) : Prop := ∀ n, y n = true → y' n = true

theorem Below.trans {y y' y'' : ℕ → Bool} (h : Below y y') (h' : Below y' y'') : Below y y'' :=
  fun n hn => h' n (h n hn)

section Chain

variable (W : Set (ℕ → Bool)) (P : Set ℕ) (z₀ : ℕ → Bool) (b : ℝ)

/-- The points of `W` with the values of `z₀` on `P` and height at most `b`. -/
def Good : Set (ℕ → Bool) := {y | y ∈ W ∧ (∀ n ∈ P, y n = z₀ n) ∧ sup01 y ≤ b}

/-- The largest height reachable from `y` by going up inside `Good`. -/
def reach (y : ℕ → Bool) : ℝ := sSup (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y y'})

theorem bddAbove_reach (y : ℕ → Bool) :
    BddAbove (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y y'}) :=
  ⟨1, by rintro _ ⟨y', -, rfl⟩; exact sup01_le_one y'⟩

theorem le_reach {y y' : ℕ → Bool} (hy' : y' ∈ Good W P z₀ b) (h : Below y y') :
    sup01 y' ≤ reach W P z₀ b y :=
  le_csSup (bddAbove_reach W P z₀ b y) ⟨y', ⟨hy', h⟩, rfl⟩

theorem exists_step (y : Good W P z₀ b) (j : ℕ) :
    ∃ y' : Good W P z₀ b, Below y.val y'.val ∧
      reach W P z₀ b y.val - 1 / (j + 1) < sup01 y'.val := by
  have hne : (sup01 '' {y' | y' ∈ Good W P z₀ b ∧ Below y.val y'}).Nonempty :=
    ⟨_, ⟨y.val, ⟨y.property, fun _ h => h⟩, rfl⟩⟩
  have hlt : reach W P z₀ b y.val - 1 / (j + 1) < reach W P z₀ b y.val := by
    have : (0 : ℝ) < 1 / (j + 1) := by positivity
    linarith
  obtain ⟨_, ⟨y', ⟨hy', hb⟩, rfl⟩, hlt'⟩ := exists_lt_of_lt_csSup hne hlt
  exact ⟨⟨y', hy'⟩, hb, hlt'⟩

/-- A maximizing increasing chain in `Good`, starting at a given point. -/
def chain (y₀ : Good W P z₀ b) : ℕ → Good W P z₀ b
  | 0 => y₀
  | j + 1 => (exists_step W P z₀ b (chain y₀ j) j).choose

theorem chain_succ_spec (y₀ : Good W P z₀ b) (j : ℕ) :
    Below (chain W P z₀ b y₀ j).val (chain W P z₀ b y₀ (j + 1)).val ∧
      reach W P z₀ b (chain W P z₀ b y₀ j).val - 1 / (j + 1) <
        sup01 (chain W P z₀ b y₀ (j + 1)).val :=
  (exists_step W P z₀ b (chain W P z₀ b y₀ j) j).choose_spec

theorem chain_mono (y₀ : Good W P z₀ b) {i j : ℕ} (hij : i ≤ j) :
    Below (chain W P z₀ b y₀ i).val (chain W P z₀ b y₀ j).val := by
  induction hij with
  | refl => exact fun _ h => h
  | step _ ih => exact ih.trans (chain_succ_spec W P z₀ b y₀ _).1

/-- The union of the chain. -/
def chainLim (y₀ : Good W P z₀ b) : ℕ → Bool :=
  open Classical in fun n => decide (∃ j, (chain W P z₀ b y₀ j).val n = true)

theorem chainLim_eq_true (y₀ : Good W P z₀ b) (n : ℕ) :
    chainLim W P z₀ b y₀ n = true ↔ ∃ j, (chain W P z₀ b y₀ j).val n = true := by
  classical
  simp only [chainLim, decide_eq_true_eq]

theorem below_chainLim (y₀ : Good W P z₀ b) (j : ℕ) :
    Below (chain W P z₀ b y₀ j).val (chainLim W P z₀ b y₀) :=
  fun n hn => (chainLim_eq_true W P z₀ b y₀ n).mpr ⟨j, hn⟩

theorem eventually_chain_apply (y₀ : Good W P z₀ b) (n : ℕ) :
    ∀ᶠ j in atTop, (chain W P z₀ b y₀ j).val n = chainLim W P z₀ b y₀ n := by
  by_cases h : ∃ j, (chain W P z₀ b y₀ j).val n = true
  · obtain ⟨j₀, hj₀⟩ := h
    filter_upwards [eventually_ge_atTop j₀] with j hj
    rw [chain_mono W P z₀ b y₀ hj n hj₀]
    exact ((chainLim_eq_true W P z₀ b y₀ n).mpr ⟨j₀, hj₀⟩).symm
  · refine Eventually.of_forall fun j => ?_
    have h1 : (chain W P z₀ b y₀ j).val n = false := by
      push Not at h; simpa only [ne_eq, Bool.not_eq_true] using h j
    have h2 : chainLim W P z₀ b y₀ n = false := by
      cases hc : chainLim W P z₀ b y₀ n
      · rfl
      · exact absurd ((chainLim_eq_true W P z₀ b y₀ n).mp hc) h
    rw [h1, h2]

theorem tendsto_sup01_chain (y₀ : Good W P z₀ b) :
    Tendsto (fun j => sup01 (chain W P z₀ b y₀ j).val) atTop
      (𝓝 (sup01 (chainLim W P z₀ b y₀))) := by
  have hmono : Monotone fun j => sup01 (chain W P z₀ b y₀ j).val :=
    fun i j hij => sup01_mono (chain_mono W P z₀ b y₀ hij)
  have hbdd : BddAbove (range fun j => sup01 (chain W P z₀ b y₀ j).val) :=
    ⟨1, by rintro _ ⟨j, rfl⟩; exact sup01_le_one _⟩
  have heq : sup01 (chainLim W P z₀ b y₀) = ⨆ j, sup01 (chain W P z₀ b y₀ j).val := by
    apply le_antisymm
    · refine sup01_le ((sup01_nonneg _).trans (le_ciSup hbdd 0)) fun n hn => ?_
      obtain ⟨j, hj⟩ := (chainLim_eq_true W P z₀ b y₀ n).mp hn
      exact (le_sup01 hj).trans (le_ciSup hbdd j)
    · exact ciSup_le fun j => sup01_mono (below_chainLim W P z₀ b y₀ j)
  rw [heq]
  exact tendsto_atTop_ciSup hmono hbdd

theorem tendsto_chain_rho (y₀ : Good W P z₀ b) :
    Tendsto (fun j => (chain W P z₀ b y₀ j).val) atTop (@nhds _ rho (chainLim W P z₀ b y₀)) := by
  intro U hU
  rw [Filter.mem_map]
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp hU
  have hcoord : ∀ᶠ j in atTop, ∀ n ∈ Finset.range N,
      (chain W P z₀ b y₀ j).val n = chainLim W P z₀ b y₀ n :=
    (Finset.range N).eventually_all.mpr fun n _ => eventually_chain_apply W P z₀ b y₀ n
  have hsup : ∀ᶠ j in atTop,
      |sup01 (chain W P z₀ b y₀ j).val - sup01 (chainLim W P z₀ b y₀)| < ε := by
    have := (tendsto_sup01_chain W P z₀ b y₀).eventually (Metric.ball_mem_nhds _ hε)
    filter_upwards [this] with j hj
    rwa [Real.dist_eq] at hj
  filter_upwards [hcoord, hsup] with j hj1 hj2
  exact hsub ⟨fun n hn => hj1 n (Finset.mem_range.mpr hn), hj2⟩

end Chain

/-- The key step for large frontiers: a closure point outside `W` with prescribed values on `P`.
-/
theorem exists_frontier_point {W : Set (ℕ → Bool)} (hW : IsOpen[rho] W) {b : ℝ} (hb : b ≤ 1)
    (hWb : ∀ z ∈ W, sup01 z ≠ b) {P : Set ℕ} {z₀ : ℕ → Bool} (hz₀W : z₀ ∈ W)
    (hz₀b : sup01 z₀ < b) (hP : ∀ n ∈ P, rat01 n ≤ sup01 z₀) :
    ∃ w, w ∈ closure[rho] W ∧ w ∉ W ∧ ∀ n ∈ P, w n = z₀ n := by
  by_contra! H
  let y₀ : Good W P z₀ b := ⟨z₀, hz₀W, fun _ _ => rfl, hz₀b.le⟩
  set x := chainLim W P z₀ b y₀ with hx
  have hxP : ∀ n ∈ P, x n = z₀ n := by
    intro n hn
    cases hz : z₀ n
    · cases hc : x n
      · rfl
      obtain ⟨j, hj⟩ := (chainLim_eq_true W P z₀ b y₀ n).mp hc
      rw [(chain W P z₀ b y₀ j).property.2.1 n hn, hz] at hj
      exact (Bool.false_ne_true hj).elim
    · exact (chainLim_eq_true W P z₀ b y₀ n).mpr ⟨0, hz⟩
  have hxcl : x ∈ closure[rho] W :=
    @mem_closure_of_tendsto _ rho _ _ _ _ _ _ (tendsto_chain_rho W P z₀ b y₀)
      (Eventually.of_forall fun j => (chain W P z₀ b y₀ j).property.1)
  have hxW : x ∈ W := by
    by_contra hxW
    obtain ⟨n, hn, hne⟩ := H x hxcl hxW
    exact hne (hxP n hn)
  have htb : sup01 x ≤ b :=
    le_of_tendsto' (tendsto_sup01_chain W P z₀ b y₀) fun j => (chain W P z₀ b y₀ j).property.2.2
  have htb' : sup01 x < b := lt_of_le_of_ne htb (hWb x hxW)
  have hz₀x : sup01 z₀ ≤ sup01 x := sup01_mono (below_chainLim W P z₀ b y₀ 0)
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp (@IsOpen.mem_nhds _ rho _ _ hW hxW)
  have hlt : sup01 x < min b (sup01 x + ε) := lt_min htb' (by linarith)
  obtain ⟨n, hNn, hn⟩ := exists_rat01_mem (sup01_nonneg x) hlt
    ((min_le_left _ _).trans hb) N
  have hnb : rat01 n < b := hn.2.trans_le (min_le_left _ _)
  have hnε : rat01 n < sup01 x + ε := hn.2.trans_le (min_le_right _ _)
  have hnP : n ∉ P := fun h => by linarith [hP n h, hn.1]
  set x' := Function.update x n true with hx'
  have hsupx' : sup01 x' = rat01 n := by
    rw [hx', sup01_update_true, max_eq_right hn.1.le]
  have hx'W : x' ∈ W := by
    refine hsub ⟨fun m hm => ?_, ?_⟩
    · rw [hx', Function.update_of_ne (by omega)]
    · rw [hsupx', abs_lt]; constructor <;> linarith [hn.1]
  have hx'good : x' ∈ Good W P z₀ b := by
    refine ⟨hx'W, fun m hm => ?_, by rw [hsupx']; exact hnb.le⟩
    rw [hx', Function.update_of_ne (by rintro rfl; exact hnP hm)]
    exact hxP m hm
  have hbelow : ∀ j, Below (chain W P z₀ b y₀ j).val x' := by
    intro j m hm
    rcases eq_or_ne m n with rfl | hmn
    · simp only [hx', Function.update_self]
    · rw [hx', Function.update_of_ne hmn]
      exact below_chainLim W P z₀ b y₀ j m hm
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (sub_pos.mpr hn.1)
  have h1 := (chain_succ_spec W P z₀ b y₀ j).2
  have h2 := le_reach W P z₀ b hx'good (hbelow j)
  have h3 : sup01 (chain W P z₀ b y₀ (j + 1)).val ≤ sup01 x :=
    sup01_mono (below_chainLim W P z₀ b y₀ (j + 1))
  rw [hsupx'] at h2
  linarith

/-- **Large frontiers.** A `rho`-open set containing a point of height in `(0, b)` and no point of
height `b` has uncountably many `rho`-closure points outside itself. -/
theorem not_countable_closure_diff {W : Set (ℕ → Bool)} (hW : IsOpen[rho] W) {b : ℝ}
    (hb : b ≤ 1) (hWb : ∀ z ∈ W, sup01 z ≠ b) {x : ℕ → Bool} (hxW : x ∈ W)
    (hx0 : 0 < sup01 x) (hxb : sup01 x < b) :
    ¬ (closure[rho] W \ W).Countable := by
  obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp (@IsOpen.mem_nhds _ rho _ _ hW hxW)
  set P := {n | N ≤ n ∧ rat01 n < sup01 x / 2} with hPdef
  have hPinf : P.Infinite := infinite_lowIndices (by linarith) (by linarith [sup01_le_one x]) N
  have hK : ∀ z ∈ agreeOff P x, z ∈ W ∧ sup01 z = sup01 x := by
    intro z hz
    have hs := sup01_of_mem_agreeOff hx0 hz
    refine ⟨hsub ⟨fun n hn => hz n fun h => absurd h.1 (by omega), ?_⟩, hs⟩
    rw [hs, sub_self, abs_zero]; exact hε
  have hpt : ∀ z ∈ agreeOff P x, ∃ w, w ∈ closure[rho] W ∧ w ∉ W ∧ ∀ n ∈ P, w n = z n := by
    intro z hz
    obtain ⟨hzW, hzs⟩ := hK z hz
    refine exists_frontier_point hW hb hWb hzW (by rw [hzs]; exact hxb) fun n hn => ?_
    rw [hzs]; linarith [hn.2]
  choose! w hw using hpt
  intro hcount
  apply not_countable_agreeOff hPinf x
  refine MapsTo.countable_of_injOn (f := w) (t := closure[rho] W \ W)
    (fun z hz => ⟨(hw z hz).1, (hw z hz).2.1⟩) ?_ hcount
  intro z hz z' hz' he
  funext n
  by_cases hn : n ∈ P
  · rw [← (hw z hz).2.2 n hn, ← (hw z' hz').2.2 n hn, he]
  · rw [hz n hn, hz' n hn]

end TopologyByExample.Dimension.Wage

end
end _Consolidated_005

-- Source: Dimension/WageInfConv.lean
section _Consolidated_006

/-!
# Inf-convolutions of the supremum function

On the Cantor space `ℕ → Bool` with the first-difference distance `cdist`, the inf-convolution
`convS t y = ⨅ z, sup01 z + cdist y z / t` (for `t > 0`) is a continuous approximation of the
lower semicontinuous function `sup01` from below:

* `convS_le_sup01`, `convS_nonneg`: `0 ≤ convS t y ≤ sup01 y`;
* `abs_convS_sub_le`: an explicit modulus of continuity in `(t, y)` for `t` bounded below;
* `exists_lt_convS`: as `y → x` and `t → 0⁺`, `convS t y` is eventually above `sup01 x - ε`
  (this uses only lower semicontinuity of `sup01`).

These are the ingredients for the continuous function on Wage's product whose two level sets
cannot be separated by a clopen set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### The first-difference distance -/

/-- The first-difference distance `(1/2)^n` on the Cantor space, `n` the first index of
disagreement. -/
def cdist (x y : ℕ → Bool) : ℝ := @dist _ PiNat.dist x y

theorem cdist_self (x : ℕ → Bool) : cdist x x = 0 := PiNat.dist_self x

theorem cdist_comm (x y : ℕ → Bool) : cdist x y = cdist y x := PiNat.dist_comm x y

theorem cdist_nonneg (x y : ℕ → Bool) : 0 ≤ cdist x y := PiNat.dist_nonneg x y

theorem cdist_le_one (x y : ℕ → Bool) : cdist x y ≤ 1 := PiNat.dist_le_one x y

theorem cdist_triangle (x y z : ℕ → Bool) : cdist x z ≤ cdist x y + cdist y z :=
  PiNat.dist_triangle x y z

theorem cdist_pos {x y : ℕ → Bool} (h : x ≠ y) : 0 < cdist x y :=
  lt_of_le_of_ne (cdist_nonneg x y) fun h' => h (PiNat.eq_of_dist_eq_zero x y h'.symm)

/-- Small `cdist`-balls are Cantor neighbourhoods. -/
theorem eventually_cdist_lt (x : ℕ → Bool) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ y in 𝓝 x, cdist y x < ε := by
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  refine Filter.mem_of_superset ((PiNat.isOpen_cylinder (fun _ : ℕ => Bool) x N).mem_nhds
    (PiNat.self_mem_cylinder x N)) fun y hy => ?_
  exact lt_of_le_of_lt (PiNat.mem_cylinder_iff_dist_le.mp hy) hN

/-- `cdist`-balls refine Cantor neighbourhoods. -/
theorem exists_cdist_lt_subset {x : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : U ∈ 𝓝 x) :
    ∃ δ > 0, ∀ y, cdist y x < δ → y ∈ U := by
  obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp hU
  refine ⟨(1 / 2) ^ N, by positivity, fun y hy => hN ?_⟩
  exact PiNat.mem_cylinder_iff_dist_le.mpr hy.le

theorem continuous_cdist : Continuous fun p : (ℕ → Bool) × (ℕ → Bool) => cdist p.1 p.2 := by
  rw [continuous_iff_continuousAt]
  rintro ⟨x, y⟩
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  have h1 := (eventually_cdist_lt x (half_pos hε)).prod_nhds (eventually_cdist_lt y (half_pos hε))
  filter_upwards [h1] with p hp
  obtain ⟨hp1, hp2⟩ := hp
  rw [Real.dist_eq, abs_lt]
  have t1 := cdist_triangle p.1 x p.2
  have t2 := cdist_triangle x y p.2
  have t3 := cdist_triangle x p.1 y
  have t4 := cdist_triangle p.1 p.2 y
  have c1 := cdist_comm p.2 y
  have c2 := cdist_comm x p.1
  constructor <;> linarith

/-! ### The inf-convolution -/

/-- The inf-convolution of `sup01` at scale `t`. -/
def convS (t : ℝ) (y : ℕ → Bool) : ℝ := ⨅ z, (sup01 z + cdist y z / t)

theorem bddBelow_convS {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) :
    BddBelow (range fun z => sup01 z + cdist y z / t) :=
  ⟨0, by rintro _ ⟨z, rfl⟩; exact add_nonneg (sup01_nonneg z) (div_nonneg (cdist_nonneg _ _)
    ht.le)⟩

theorem convS_le {t : ℝ} (ht : 0 < t) (y z : ℕ → Bool) :
    convS t y ≤ sup01 z + cdist y z / t :=
  ciInf_le (bddBelow_convS ht y) z

theorem convS_le_sup01 {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) : convS t y ≤ sup01 y := by
  simpa only [cdist_self, zero_div, add_zero] using convS_le ht y y

theorem le_convS {t c : ℝ} {y : ℕ → Bool} (h : ∀ z, c ≤ sup01 z + cdist y z / t) :
    c ≤ convS t y :=
  le_ciInf h

theorem convS_nonneg {t : ℝ} (ht : 0 < t) (y : ℕ → Bool) : 0 ≤ convS t y :=
  le_convS fun z => add_nonneg (sup01_nonneg z) (div_nonneg (cdist_nonneg _ _) ht.le)

/-- One-sided modulus of continuity of the inf-convolution. -/
theorem convS_le_convS_add {t t' : ℝ} (ht : 0 < t) (y y' : ℕ → Bool) :
    convS t y ≤ convS t' y' + cdist y y' / t + |1 / t - 1 / t'| := by
  have key : ∀ z, convS t y - cdist y y' / t - |1 / t - 1 / t'| ≤ sup01 z + cdist y' z / t' := by
    intro z
    have h1 := convS_le ht y z
    have htri : cdist y z / t ≤ cdist y y' / t + cdist y' z / t := by
      rw [← add_div]; exact div_le_div_of_nonneg_right (cdist_triangle _ _ _) ht.le
    have h2 : cdist y' z / t ≤ cdist y' z / t' + |1 / t - 1 / t'| := by
      have hd := cdist_nonneg y' z
      have hd1 := cdist_le_one y' z
      have e : cdist y' z / t - cdist y' z / t' = cdist y' z * (1 / t - 1 / t') := by ring
      have : cdist y' z * (1 / t - 1 / t') ≤ |1 / t - 1 / t'| := by
        calc cdist y' z * (1 / t - 1 / t') ≤ cdist y' z * |1 / t - 1 / t'| :=
              mul_le_mul_of_nonneg_left (le_abs_self _) hd
          _ ≤ 1 * |1 / t - 1 / t'| := mul_le_mul_of_nonneg_right hd1 (abs_nonneg _)
          _ = |1 / t - 1 / t'| := one_mul _
      linarith
    linarith
  have := le_convS (t := t') key
  linarith

/-- Two-sided modulus of continuity of the inf-convolution. -/
theorem abs_convS_sub_le {t t' : ℝ} (ht : 0 < t) (ht' : 0 < t') (y y' : ℕ → Bool) :
    |convS t y - convS t' y'| ≤ cdist y y' / t + cdist y y' / t' + |1 / t - 1 / t'| := by
  have h1 := convS_le_convS_add (t' := t') ht y y'
  have h2 := convS_le_convS_add (t' := t) ht' y' y
  rw [cdist_comm y' y, abs_sub_comm (1 / t') (1 / t)] at h2
  have p1 : 0 ≤ cdist y y' / t := div_nonneg (cdist_nonneg _ _) ht.le
  have p2 : 0 ≤ cdist y y' / t' := div_nonneg (cdist_nonneg _ _) ht'.le
  rw [abs_le]; constructor <;> linarith

/-- Joint continuity of the inf-convolution in the scale and the point, along any filter, for a
positive limiting scale. -/
theorem tendsto_convS {α : Type*} {l : Filter α} {t : α → ℝ} {y : α → ℕ → Bool} {t₀ : ℝ}
    {y₀ : ℕ → Bool} (ht₀ : 0 < t₀) (ht : Tendsto t l (𝓝 t₀)) (hy : Tendsto y l (𝓝 y₀)) :
    Tendsto (fun a => convS (t a) (y a)) l (𝓝 (convS t₀ y₀)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hpos : ∀ᶠ a in l, t₀ / 2 < t a := ht.eventually (lt_mem_nhds (half_lt_self ht₀))
  have hinv : Tendsto (fun a => 1 / t a) l (𝓝 (1 / t₀)) :=
    (tendsto_const_nhds.div ht ht₀.ne')
  have hinv' : ∀ᶠ a in l, |1 / t a - 1 / t₀| < ε / 3 := by
    have := hinv.eventually (Metric.ball_mem_nhds _ (by positivity : 0 < ε / 3))
    filter_upwards [this] with a ha
    rwa [Real.dist_eq] at ha
  have δpos : 0 < ε * t₀ / 12 := by positivity
  have hd : ∀ᶠ a in l, cdist (y a) y₀ < ε * t₀ / 12 :=
    hy.eventually (eventually_cdist_lt y₀ δpos)
  filter_upwards [hpos, hinv', hd] with a hta hia hda
  have hta0 : 0 < t a := by linarith
  have key := abs_convS_sub_le hta0 ht₀ (y a) y₀
  rw [Real.dist_eq]
  have e1 : cdist (y a) y₀ / t a ≤ ε / 6 := by
    rw [div_le_iff₀ hta0]
    have : ε / 6 * (t₀ / 2) ≤ ε / 6 * t a := by
      apply mul_le_mul_of_nonneg_left hta.le; positivity
    nlinarith
  have e2 : cdist (y a) y₀ / t₀ ≤ ε / 6 := by
    rw [div_le_iff₀ ht₀]; nlinarith
  rw [abs_sub_comm (1 / t a) (1 / t₀)] at key
  rw [abs_sub_comm (1 / t₀) (1 / t a)] at key
  linarith

/-- **Lower bound near the diagonal.** As `y → x` and `t → 0⁺`, the inf-convolution at `y` is
eventually above `sup01 x - ε`. -/
theorem exists_lt_convS (x : ℕ → Bool) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y t, cdist y x < δ → 0 < t → t < δ → sup01 x - ε < convS t y := by
  have hlsc := lowerSemicontinuous_sup01 x (sup01 x - ε / 2) (by linarith)
  obtain ⟨δ, hδ, hball⟩ := exists_cdist_lt_subset hlsc
  refine ⟨min (δ / 2) (δ / 4), by positivity, fun y t hy ht htδ => ?_⟩
  have hy' : cdist y x < δ / 2 := hy.trans_le (min_le_left _ _)
  have ht' : t < δ / 4 := htδ.trans_le (min_le_right _ _)
  have key : ∀ z, sup01 x - ε / 2 ≤ sup01 z + cdist y z / t := by
    intro z
    by_cases hz : cdist z x < δ
    · have := hball z hz
      have : 0 ≤ cdist y z / t := div_nonneg (cdist_nonneg _ _) ht.le
      simp only [mem_ofPred_eq] at *
      linarith
    · push Not at hz
      have hyz : δ / 2 ≤ cdist y z := by
        have := cdist_triangle z y x
        rw [cdist_comm z y] at this
        linarith
      have h2 : 1 ≤ cdist y z / t := by
        rw [le_div_iff₀ ht]; linarith
      have := sup01_le_one x
      have := sup01_nonneg z
      linarith
  have := le_convS key
  linarith

end TopologyByExample.Dimension.Wage

end
end _Consolidated_006

-- Source: Dimension/WageRecursion.lean
section _Consolidated_007

/-!
# Constructing the data of Wage's example

We construct a `WageData` by a transfinite recursion of length continuum. A countable
`rho`-dense set `D` is fixed first. The obligations are enumerated in order type `𝔠`:

* each uncountable `rho`-closed set, repeated continuum many times, asks for one point;
* each closed subset of `(ℕ → Bool)ⁿ` which is not `n`-countable asks for an `n`-tuple;
* each splitting of `D` whose halves have uncountably many common `rho`-closure points asks
  for one such common closure point.

At each stage a tuple is chosen in the prescribed set with no coordinate in `D` and no
coordinate among the earlier choices; this is possible since fewer than continuum many points
have been used. The set `A` consists of `D` and the points chosen for obligations of the first
and third kinds; the tuples chosen for the second kind lie outside `A`. Each point of `A \ D`
gets a sequence in `D` converging to it, alternating between the two halves of the splitting
it was chosen for (if any).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BernsteinRecursion (Index cardinal_index cardinal_initial)

namespace TopologyByExample.Dimension.Wage

/-! ### Fresh tuples -/

section Fresh

variable {X : Type} (n : Index → ℕ) (S : ∀ a, Set (Fin (n a) → X)) (D : Set X)
  (hS : ∀ a (Z : Set X), #Z < 𝔠 → ∃ p ∈ S a, ∀ i, p i ∉ Z) (hD : D.Countable)

include hS hD in
/-- One stage of the recursion: a tuple in the prescribed set avoiding `D` and all coordinates
of the earlier tuples. -/
theorem exists_fresh_stage (a : Index) (old : ∀ b, b < a → Fin (n b) → X) :
    ∃ p ∈ S a, (∀ i, p i ∉ D) ∧ ∀ b (hb : b < a) i j, p i ≠ old b hb j := by
  let Z : Set X := D ∪ ⋃ b : Iio a, range (old b.val b.property)
  have hfin : (⨆ b : Iio a, #(range (old b.val b.property))) ≤ ℵ₀ :=
    ciSup_le' fun b => (lt_aleph0_of_finite _).le
  have hZ : #Z < 𝔠 := by
    have := hD.to_subtype
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_ ?_)
    · exact mk_le_aleph0.trans_lt aleph0_lt_continuum
    · exact (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a)
        (hfin.trans_lt aleph0_lt_continuum))
  obtain ⟨p, hp, hpZ⟩ := hS a Z hZ
  refine ⟨p, hp, fun i h => hpZ i (Or.inl h), fun b hb i j h => hpZ i (Or.inr ?_)⟩
  exact mem_iUnion.mpr ⟨⟨b, hb⟩, j, h.symm⟩

/-- The tuples chosen by the recursion. -/
noncomputable def freshTuples : ∀ a, Fin (n a) → X :=
  wellFounded_lt.fix (C := fun a => Fin (n a) → X)
    fun a old => (exists_fresh_stage n S D hS hD a old).choose

/-- The chosen tuples lie in the prescribed sets, avoid `D`, and avoid earlier tuples. -/
theorem freshTuples_spec (a : Index) :
    freshTuples n S D hS hD a ∈ S a ∧ (∀ i, freshTuples n S D hS hD a i ∉ D) ∧
      ∀ b < a, ∀ i j, freshTuples n S D hS hD a i ≠ freshTuples n S D hS hD b j := by
  rw [freshTuples, WellFounded.fix_eq]
  exact (exists_fresh_stage n S D hS hD a _).choose_spec

/-- Distinct stages have no coordinate in common. -/
theorem eq_of_freshTuples_eq {a b : Index} {i j}
    (h : freshTuples n S D hS hD a i = freshTuples n S D hS hD b j) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · exact absurd h.symm ((freshTuples_spec n S D hS hD b).2.2 a hab j i)
  · exact hab
  · exact absurd h ((freshTuples_spec n S D hS hD a).2.2 b hab i j)

end Fresh

/-! ### Counting closed sets -/

/-- A second-countable space has at most continuum many closed sets. -/
theorem mk_isClosed_le {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y] :
    #{F : Set Y // IsClosed F} ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis Y
  have : Countable B := hBc.to_subtype
  let code : {F : Set Y // IsClosed F} → Set B := fun F => {b | (b : Set Y) ⊆ F.valᶜ}
  have hi : Function.Injective code := by
    intro F G he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff F.property.isOpen_compl G.property.isOpen_compl
    intro U hU
    exact Set.ext_iff.mp he ⟨U, hU⟩
  calc
    #{F : Set Y // IsClosed F} ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

/-! ### The dense set and the obligations -/

/-- The graph topology is second countable. -/
theorem secondCountable_rho : @SecondCountableTopology (ℕ → Bool) rho :=
  polishSpace_rho.toSecondCountableTopology

/-- The graph topology is separable. -/
theorem exists_countable_dense_rho :
    ∃ s : Set (ℕ → Bool), s.Countable ∧ @Dense _ rho s :=
  @exists_countable_dense _ rho
    (@SecondCountableTopology.to_separableSpace _ rho secondCountable_rho)

/-- A countable `rho`-dense set. -/
noncomputable def denseSet : Set (ℕ → Bool) := exists_countable_dense_rho.choose

/-- The dense set is countable. -/
theorem denseSet_countable : denseSet.Countable := exists_countable_dense_rho.choose_spec.1

/-- The dense set is `rho`-dense. -/
theorem mem_closure_denseSet (x : ℕ → Bool) : x ∈ closure[rho] denseSet :=
  exists_countable_dense_rho.choose_spec.2 x

/-- Uncountable `rho`-closed sets. -/
abbrev BigClosed := {F : Set (ℕ → Bool) // IsClosed[rho] F ∧ ¬ F.Countable}

/-- Closed subsets of the finite powers of the Cantor space which are not `n`-countable. -/
abbrev BigTuples := Σ n : ℕ, {K : Set (Fin n → ℕ → Bool) // IsClosed K ∧ ¬ IsNCountable K}

/-- Splittings of `denseSet` whose halves have uncountably many common closure points. -/
abbrev BigSplit := {E : Set (ℕ → Bool) // E ⊆ denseSet ∧
  ¬ (closure[rho] E ∩ closure[rho] (denseSet \ E)).Countable}

/-- The obligations of the recursion. -/
abbrev Obl := (BigClosed × Index) ⊕ BigTuples ⊕ BigSplit

/-- The length of the tuple asked for by an obligation. -/
def Obl.dim : Obl → ℕ
  | .inl _ => 1
  | .inr (.inl K) => K.fst
  | .inr (.inr _) => 1

/-- The set in which an obligation asks for a tuple. -/
def Obl.target : (o : Obl) → Set (Fin o.dim → ℕ → Bool)
  | .inl F => {p | p ⟨0, zero_lt_one⟩ ∈ F.fst.val}
  | .inr (.inl K) => K.snd.val
  | .inr (.inr E) => {p | p ⟨0, zero_lt_one⟩ ∈
      closure[rho] E.val ∩ closure[rho] (denseSet \ E.val)}

/-- The obligations whose chosen point is put into `A`. -/
def Obl.IsPoint : Obl → Prop
  | .inr (.inl _) => False
  | _ => True

/-- The Cantor space is uncountable. -/
theorem not_countable_univ : ¬ (univ : Set (ℕ → Bool)).Countable := by
  intro h
  have := countable_univ_iff.mp h
  have := (mk_le_aleph0 (α := ℕ → Bool)).trans_lt aleph0_lt_continuum
  rw [mk_nat_bool] at this
  exact this.false

/-- The whole space, as an uncountable `rho`-closed set. -/
def bigUniv : BigClosed := ⟨univ, @isClosed_univ _ rho, not_countable_univ⟩

/-- There are continuum many obligations. -/
theorem mk_obl : #Obl = 𝔠 := by
  apply le_antisymm
  · have h1 : #(BigClosed × Index) ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, cardinal_index]
      have : #BigClosed ≤ 𝔠 :=
        (mk_le_of_injective (f := fun F : BigClosed =>
          (⟨F.val, F.property.1⟩ : {F : Set (ℕ → Bool) // IsClosed[rho] F}))
          fun F G h => Subtype.ext (by have := congrArg Subtype.val h; exact this)).trans
          (@mk_isClosed_le _ rho secondCountable_rho)
      exact (mul_le_mul_left this _).trans continuum_mul_self.le
    have h2 : #BigTuples ≤ 𝔠 := by
      rw [mk_sigma]
      refine (sum_le_sum _ (fun _ => 𝔠) fun m => ?_).trans ?_
      · exact (mk_le_of_injective (f := fun K : {K : Set (Fin m → ℕ → Bool) //
          IsClosed K ∧ ¬ IsNCountable K} => (⟨K.val, K.property.1⟩ :
            {K : Set (Fin m → ℕ → Bool) // IsClosed K}))
          fun F G h => Subtype.ext (by have := congrArg Subtype.val h; exact this)).trans
          mk_isClosed_le
      · rw [sum_const, lift_id, lift_id, mk_nat, aleph0_mul_continuum]
    have h3 : #BigSplit ≤ 𝔠 := by
      have := denseSet_countable.to_subtype
      let code : BigSplit → Set denseSet := fun E => {d | d.val ∈ E.val}
      have hi : Function.Injective code := by
        intro E F he
        apply Subtype.ext
        ext x
        constructor
        · intro hx
          have : (⟨x, E.property.1 hx⟩ : denseSet) ∈ code F := he ▸ hx
          exact this
        · intro hx
          have : (⟨x, F.property.1 hx⟩ : denseSet) ∈ code E := he ▸ hx
          exact this
      calc
        #BigSplit ≤ #(Set denseSet) := mk_le_of_injective hi
        _ = 2 ^ #denseSet := mk_set
        _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
        _ = 𝔠 := two_power_aleph0
    rw [mk_sum, mk_sum, lift_id, lift_id, lift_id, lift_id]
    calc
      _ ≤ 𝔠 + (𝔠 + 𝔠) := add_le_add h1 (add_le_add h2 h3)
      _ = 𝔠 := by rw [continuum_add_self, continuum_add_self]
  · rw [← cardinal_index]
    refine mk_le_of_injective (f := fun k : Index => (.inl (bigUniv, k) : Obl)) ?_
    intro k l h
    simpa only [Sum.inl.injEq, Prod.mk.injEq, true_and] using h

/-- A continuum-length enumeration of the obligations. -/
noncomputable def enum : Index ≃ Obl :=
  (Cardinal.eq.mp (cardinal_index.trans mk_obl.symm)).some

/-- Each obligation's target meets the complement of every set of fewer than continuum
points in a tuple whose coordinates avoid that set. -/
theorem obl_big (o : Obl) (Z : Set (ℕ → Bool)) (hZ : #Z < 𝔠) :
    ∃ p ∈ o.target, ∀ i, p i ∉ Z := by
  rcases o with ⟨F, k⟩ | ⟨m, K⟩ | E
  · obtain ⟨x, hx, hxZ⟩ := @exists_mem_notMem_of_not_countable _ rho polishSpace_rho F.val
      F.property.1 F.property.2 Z hZ
    exact ⟨fun _ => x, hx, fun _ => hxZ⟩
  · have : PolishSpace (ℕ → Bool) := { }
    exact exists_mem_forall_notMem_of_not_isNCountable K.property.1 K.property.2 hZ
  · have hc : IsClosed[rho] (closure[rho] E.val ∩ closure[rho] (denseSet \ E.val)) :=
      letI : TopologicalSpace (ℕ → Bool) := rho
      isClosed_closure.inter isClosed_closure
    obtain ⟨x, hx, hxZ⟩ := @exists_mem_notMem_of_not_countable _ rho polishSpace_rho _ hc
      E.property.2 Z hZ
    exact ⟨fun _ => x, hx, fun _ => hxZ⟩

/-- The tuples chosen for the enumerated obligations. -/
noncomputable def tuples : ∀ a, Fin (enum a).dim → ℕ → Bool :=
  freshTuples (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable

/-- The chosen tuples meet their obligations, avoid the dense set, and avoid earlier tuples. -/
theorem tuples_spec (a : Index) :
    tuples a ∈ (enum a).target ∧ (∀ i, tuples a i ∉ denseSet) ∧
      ∀ b < a, ∀ i j, tuples a i ≠ tuples b j :=
  freshTuples_spec (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable a

/-- Distinct stages share no coordinate. -/
theorem eq_of_tuples_eq {a b : Index} {i j} (h : tuples a i = tuples b j) : a = b :=
  eq_of_freshTuples_eq (fun a => (enum a).dim) (fun a => (enum a).target) denseSet
    (fun a Z hZ => obl_big (enum a) Z hZ) denseSet_countable h

/-- The points used at stage `a`. -/
noncomputable def coords (a : Index) : Set (ℕ → Bool) := range (tuples a)

/-- A point is used at only one stage. -/
theorem eq_of_mem_coords {a b : Index} {x : ℕ → Bool} (ha : x ∈ coords a)
    (hb : x ∈ coords b) : a = b := by
  obtain ⟨i, rfl⟩ := ha
  obtain ⟨j, hj⟩ := hb
  exact (eq_of_tuples_eq hj).symm

/-- The points used at the stages lie outside the dense set. -/
theorem notMem_denseSet_of_mem_coords {a : Index} {x : ℕ → Bool} (ha : x ∈ coords a) :
    x ∉ denseSet := by
  obtain ⟨i, rfl⟩ := ha
  exact (tuples_spec a).2.1 i

/-- Each obligation is met by a tuple whose coordinates are exactly the points used at its stage. -/
theorem exists_tuple (o : Obl) : ∃ p ∈ o.target, range p = coords (enum.symm o) := by
  have : ∀ a o, enum a = o → ∃ p ∈ o.target, range p = coords a := by
    rintro a _ rfl
    exact ⟨tuples a, (tuples_spec a).1, rfl⟩
  exact this _ o (enum.apply_symm_apply o)

/-- A family indexed by `Fin m` with `m ≤ 1` is constant. -/
theorem eq_of_le_one {m : ℕ} (hm : m ≤ 1) {Y : Type} (p : Fin m → Y) (i j : Fin m) :
    p i = p j := by
  congr 1
  ext
  have := i.isLt
  have := j.isLt
  omega

/-- The point chosen for an uncountable closed set lies in it. -/
theorem mem_of_mem_coords_closed (F : BigClosed) (k : Index) {x : ℕ → Bool}
    (hx : x ∈ coords (enum.symm (.inl (F, k)))) : x ∈ F.val := by
  obtain ⟨p, hp, hr⟩ := exists_tuple (.inl (F, k))
  rw [← hr] at hx
  obtain ⟨i, rfl⟩ := hx
  rw [eq_of_le_one le_rfl p i ⟨0, zero_lt_one⟩]
  exact hp

/-- The point chosen for a splitting is a common closure point of its halves. -/
theorem mem_of_mem_coords_split (E : BigSplit) {x : ℕ → Bool}
    (hx : x ∈ coords (enum.symm (.inr (.inr E)))) :
    x ∈ closure[rho] E.val ∩ closure[rho] (denseSet \ E.val) := by
  obtain ⟨p, hp, hr⟩ := exists_tuple (.inr (.inr E))
  rw [← hr] at hx
  obtain ⟨i, rfl⟩ := hx
  rw [eq_of_le_one le_rfl p i ⟨0, zero_lt_one⟩]
  exact hp

/-! ### The set `A` -/

/-- The set `A`: the dense set together with the points chosen for the obligations of the first
and third kinds. -/
def wageSet : Set (ℕ → Bool) :=
  {x | x ∈ denseSet ∨ ∃ a, (enum a).IsPoint ∧ x ∈ coords a}

/-- `A` meets every uncountable `rho`-closed set outside every countable set. -/
theorem wageSet_fat (F : Set (ℕ → Bool)) (hF : IsClosed[rho] F) (hFc : ¬ F.Countable)
    (G : Set (ℕ → Bool)) (hG : G.Countable) : ∃ x ∈ wageSet ∩ F, x ∉ G := by
  by_contra! h
  let F' : BigClosed := ⟨F, hF, hFc⟩
  have key : ∀ k : Index, ∃ x, x ∈ coords (enum.symm (.inl (F', k))) := fun k => by
    obtain ⟨p, -, hr⟩ := exists_tuple (.inl (F', k))
    exact ⟨p ⟨0, zero_lt_one⟩, hr ▸ mem_range_self _⟩
  choose x hxc using key
  have hxF : ∀ k, x k ∈ F := fun k => mem_of_mem_coords_closed F' k (hxc k)
  have hxA : ∀ k, x k ∈ wageSet := fun k => Or.inr ⟨_, by
    rw [Equiv.apply_symm_apply]; trivial, hxc k⟩
  have hinj : Function.Injective fun k => (⟨x k, h _ ⟨hxA k, hxF k⟩⟩ : G) := by
    intro k l hkl
    have hkl' : x k = x l := congrArg Subtype.val hkl
    have := enum.symm.injective (eq_of_mem_coords (hxc k) (hkl' ▸ hxc l))
    simpa only [Sum.inl.injEq, Prod.mk.injEq, true_and] using this
  have := hG.to_subtype
  have := (mk_le_of_injective hinj).trans mk_le_aleph0
  rw [cardinal_index] at this
  exact this.not_gt aleph0_lt_continuum

/-- The complement of `A` is weakly `n`-Bernstein. -/
theorem wageSet_compl_bernstein (n : ℕ) (K : Set (Fin n → ℕ → Bool)) (hK : IsClosed K)
    (hA : ∀ p ∈ K, ∃ i, p i ∈ wageSet) : IsNCountable K := by
  by_contra hunc
  obtain ⟨p, hpK, hr⟩ := exists_tuple (.inr (.inl ⟨n, ⟨K, hK, hunc⟩⟩))
  obtain ⟨i, hi⟩ := hA p hpK
  have hc : p i ∈ coords (enum.symm (.inr (.inl ⟨n, ⟨K, hK, hunc⟩⟩))) :=
    hr ▸ mem_range_self i
  rcases hi with hD | ⟨a, ha, hac⟩
  · exact notMem_denseSet_of_mem_coords hc hD
  · have := eq_of_mem_coords hac hc
    subst this
    rw [Equiv.apply_symm_apply] at ha
    exact ha

/-! ### The sequences -/

/-- The graph topology is first countable. -/
theorem firstCountable_rho : @FirstCountableTopology (ℕ → Bool) rho :=
  @SecondCountableTopology.to_firstCountableTopology _ rho secondCountable_rho

/-- Each point has a decreasing countable `rho`-neighbourhood basis. -/
theorem exists_antitone_basis_rho (x : ℕ → Bool) :
    ∃ U : ℕ → Set (ℕ → Bool), (@nhds _ rho x).HasAntitoneBasis U :=
  @Filter.exists_antitone_basis _ _
    (@FirstCountableTopology.nhds_generated_countable _ rho firstCountable_rho x)

/-- A decreasing countable `rho`-neighbourhood basis at each point. -/
noncomputable def nbhd (x : ℕ → Bool) : ℕ → Set (ℕ → Bool) :=
  (exists_antitone_basis_rho x).choose

/-- `nbhd x` is a decreasing `rho`-neighbourhood basis at `x`. -/
theorem nbhd_basis (x : ℕ → Bool) : (@nhds _ rho x).HasAntitoneBasis (nbhd x) :=
  (exists_antitone_basis_rho x).choose_spec

open Classical in
/-- The two sets a point of `A \ D` is approached from: the halves of the splitting it was
chosen for, or `D` twice. -/
noncomputable def halves (x : ℕ → Bool) : Set (ℕ → Bool) × Set (ℕ → Bool) :=
  if h : ∃ E : BigSplit, x ∈ coords (enum.symm (.inr (.inr E))) then
    (h.choose.val, denseSet \ h.choose.val)
  else (denseSet, denseSet)

/-- Every point is in the `rho`-closure of both of its halves, which are subsets of `D`. -/
theorem halves_spec (x : ℕ → Bool) :
    x ∈ closure[rho] (halves x).fst ∧ x ∈ closure[rho] (halves x).snd ∧
      (halves x).fst ⊆ denseSet ∧ (halves x).snd ⊆ denseSet := by
  unfold halves
  split_ifs with h
  · have := mem_of_mem_coords_split _ h.choose_spec
    exact ⟨this.1, this.2, h.choose.property.1, sdiff_subset⟩
  · exact ⟨mem_closure_denseSet x, mem_closure_denseSet x, subset_rfl, subset_rfl⟩

/-- The halves of the point chosen for a splitting are the two halves of that splitting. -/
theorem halves_eq (E : BigSplit) {x : ℕ → Bool} (hx : x ∈ coords (enum.symm (.inr (.inr E)))) :
    halves x = (E.val, denseSet \ E.val) := by
  have h : ∃ E : BigSplit, x ∈ coords (enum.symm (.inr (.inr E))) := ⟨E, hx⟩
  have hE : h.choose = E := by
    have := enum.symm.injective (eq_of_mem_coords h.choose_spec hx)
    simpa only [Sum.inr.injEq] using this
  unfold halves
  rw [dite_eq_left h, hE]

open Classical in
/-- A point of `nbhd x k ∩ T`, if there is one. -/
noncomputable def approx (T : Set (ℕ → Bool)) (x : ℕ → Bool) (k : ℕ) : ℕ → Bool :=
  if h : (nbhd x k ∩ T).Nonempty then h.some else x

/-- If `x` is in the `rho`-closure of `T`, the approximant lies in `nbhd x k ∩ T`. -/
theorem approx_mem {T : Set (ℕ → Bool)} {x : ℕ → Bool} (hx : x ∈ closure[rho] T) (k : ℕ) :
    approx T x k ∈ nbhd x k ∩ T := by
  have h : (nbhd x k ∩ T).Nonempty :=
    (@mem_closure_iff_nhds _ rho _ _).mp hx _ ((nbhd_basis x).mem_of_mem trivial)
  unfold approx
  rw [dite_eq_left h]
  exact h.some_mem

open Classical in
/-- The sequences: constant on `D`, and otherwise alternating between the two halves. -/
noncomputable def wageSeq (x : ℕ → Bool) (m : ℕ) : ℕ → Bool :=
  if x ∈ denseSet then x
  else approx (if m % 2 = 0 then (halves x).fst else (halves x).snd) x (m / 2)

/-- Off `D`, the `m`-th term lies in `nbhd x (m / 2)` and in `D`. -/
theorem wageSeq_spec {x : ℕ → Bool} (hx : x ∉ denseSet) (m : ℕ) :
    wageSeq x m ∈ nbhd x (m / 2) ∧ wageSeq x m ∈ denseSet := by
  obtain ⟨h0, h1, s0, s1⟩ := halves_spec x
  unfold wageSeq
  rw [ite_eq_right hx]
  split_ifs
  · exact ⟨(approx_mem h0 _).1, s0 (approx_mem h0 _).2⟩
  · exact ⟨(approx_mem h1 _).1, s1 (approx_mem h1 _).2⟩

/-- Each sequence converges to its point in `rho`. -/
theorem wageSeq_tendsto (x : ℕ → Bool) : Tendsto (wageSeq x) atTop (@nhds _ rho x) := by
  by_cases hx : x ∈ denseSet
  · have : wageSeq x = fun _ => x := funext fun m => by simp only [wageSeq, hx, ↓reduceIte]
    rw [this]
    let : TopologicalSpace (ℕ → Bool) := rho
    exact tendsto_const_nhds
  · refine (nbhd_basis x).tendsto_right_iff.mpr fun k _ => eventually_atTop.mpr
      ⟨2 * k, fun m hm => (nbhd_basis x).antitone (show k ≤ m / 2 by omega)
        (wageSeq_spec hx m).1⟩

/-- Every splitting of `D` with uncountably many common closure points is realised. -/
theorem wageSet_split (E : Set (ℕ → Bool)) (hE : E ⊆ denseSet)
    (hunc : ¬ (closure[rho] E ∩ closure[rho] (denseSet \ E)).Countable) :
    ∃ x ∈ wageSet \ denseSet,
      ∀ N, (∃ m ≥ N, wageSeq x m ∈ E) ∧ (∃ m ≥ N, wageSeq x m ∉ E) := by
  let E' : BigSplit := ⟨E, hE, hunc⟩
  obtain ⟨p, -, hr⟩ := exists_tuple (.inr (.inr E'))
  have hx : p ⟨0, zero_lt_one⟩ ∈ coords (enum.symm (.inr (.inr E'))) := hr ▸ mem_range_self _
  set x := p ⟨0, zero_lt_one⟩
  have hxD := notMem_denseSet_of_mem_coords hx
  have hcl := mem_of_mem_coords_split E' hx
  have hhalf := halves_eq E' hx
  refine ⟨x, ⟨Or.inr ⟨_, by rw [Equiv.apply_symm_apply]; trivial, hx⟩, hxD⟩, fun N => ?_⟩
  refine ⟨⟨2 * N, by omega, ?_⟩, ⟨2 * N + 1, by omega, ?_⟩⟩
  · have e1 : 2 * N % 2 = 0 := by omega
    have e2 : 2 * N / 2 = N := by omega
    simp only [wageSeq, ite_eq_right hxD, e1, e2, ite_true, hhalf]
    exact (approx_mem hcl.1 N).2
  · have e1 : (2 * N + 1) % 2 = 1 := by omega
    have e2 : (2 * N + 1) / 2 = N := by omega
    simp only [wageSeq, ite_eq_right hxD, e1, e2, hhalf, one_ne_zero, ite_false]
    exact (approx_mem hcl.2 N).2.2

/-! ### The data -/

/-- Wage's data exist. -/
theorem nonempty_wageData : Nonempty WageData :=
  ⟨{ A := wageSet
     D := denseSet
     seq := wageSeq
     D_subset := fun _ hx => Or.inl hx
     D_countable := denseSet_countable
     D_dense := mem_closure_denseSet
     A_fat := wageSet_fat
     compl_bernstein := wageSet_compl_bernstein
     seq_mem := fun x _ m => by
       by_cases hx : x ∈ denseSet
       · simp only [wageSeq, hx, ↓reduceIte]
       · exact (wageSeq_spec hx m).2
     seq_tendsto := fun x _ => wageSeq_tendsto x
     seq_of_mem_D := fun x hx m => by simp only [wageSeq, hx, ↓reduceIte]
     split := wageSet_split }⟩

/-- A fixed choice of Wage's data. -/
noncomputable def wageData : WageData := Classical.choice nonempty_wageData

end TopologyByExample.Dimension.Wage

end
end _Consolidated_007

-- Source: Dimension/WageSpace.lean
section _Consolidated_008

/-!
# Wage's refined Cantor space

Given `d : WageData`, the refined space `Refined d` is the Cantor space `ℕ → Bool` with a finer
topology: a point outside `d.A` keeps its Cantor neighbourhoods, while a point `x ∈ d.A` gets the
neighbourhood filter `pure x ⊔ map (d.seq x) atTop`. Points of `d.D` (whose attached sequence is
constant) become isolated, and a point of `d.A \ d.D` has the tails of its sequence, together
with itself, as a neighbourhood base.

## Main results

* `nhds_toRefined`: the neighbourhood filters of the refined space.
* `continuous_toRefined_symm`: the refined topology is finer than the Cantor topology.
* `exists_isTopologicalBasis_isClosed_cantor`: the refined space has a basis of clopen sets that
  are closed in the Cantor topology; in particular it is Hausdorff and zero-dimensional.
* `lindelofSpace_pi`: every finite power of the refined space is Lindelöf, using the weak
  Bernstein property of the complement of `d.A` (the argument of O. Sipacheva, arXiv:2207.04961,
  Lemma 2, which goes back to T. Przymusiński).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

open Classical in
/-- The neighbourhood filters of the refined topology: a point of `d.A` is the limit of its
attached sequence only; other points keep their Cantor neighbourhoods. -/
noncomputable def nhdsRefined (d : WageData) (x : ℕ → Bool) : Filter (ℕ → Bool) :=
  if x ∈ d.A then pure x ⊔ map (d.seq x) atTop else 𝓝 x

/-- The refined Cantor space (a type synonym for `ℕ → Bool`). -/
def Refined (_d : WageData) : Type := ℕ → Bool

/-- The refined topology, generated by the neighbourhood filters `nhdsRefined d`. -/
noncomputable instance (d : WageData) : TopologicalSpace (Refined d) :=
  TopologicalSpace.mkOfNhds (nhdsRefined d)

/-- The identity from the Cantor space to the refined space. -/
def toRefined (d : WageData) : (ℕ → Bool) ≃ Refined d := Equiv.refl _

variable {d : WageData} {x : ℕ → Bool}

/-- The attached sequence of a point of `d.A` converges to it in the Cantor topology. -/
theorem tendsto_seq (hx : x ∈ d.A) : Tendsto (d.seq x) atTop (𝓝 x) :=
  (d.seq_tendsto x hx).mono_right (_root_.nhds_mono rho_le)

/-- The refined neighbourhood filter at a point of `d.A`. -/
theorem nhdsRefined_of_mem (hx : x ∈ d.A) :
    nhdsRefined d x = pure x ⊔ map (d.seq x) atTop := by
  simp only [nhdsRefined, hx, ↓reduceIte]

/-- The refined neighbourhood filter at a point outside `d.A`. -/
theorem nhdsRefined_of_notMem (hx : x ∉ d.A) : nhdsRefined d x = 𝓝 x := by
  simp only [nhdsRefined, hx, ↓reduceIte]

/-- Points of `d.D` are isolated in the refined topology. -/
theorem nhdsRefined_of_mem_D (hx : x ∈ d.D) : nhdsRefined d x = pure x := by
  rw [nhdsRefined_of_mem (d.D_subset hx)]
  have h : d.seq x = fun _ => x := funext (d.seq_of_mem_D x hx)
  rw [h, Filter.map_const, sup_idem]

/-- Every refined neighbourhood of a point contains it. -/
theorem pure_le_nhdsRefined (x : ℕ → Bool) : pure x ≤ nhdsRefined d x := by
  by_cases hx : x ∈ d.A
  · rw [nhdsRefined_of_mem hx]; exact le_sup_left
  · rw [nhdsRefined_of_notMem hx]; exact pure_le_nhds x

/-- Every Cantor neighbourhood is a refined neighbourhood. -/
theorem nhdsRefined_le_nhds (x : ℕ → Bool) : nhdsRefined d x ≤ 𝓝 x := by
  by_cases hx : x ∈ d.A
  · rw [nhdsRefined_of_mem hx]; exact sup_le (pure_le_nhds x) (tendsto_seq hx)
  · rw [nhdsRefined_of_notMem hx]

/-- A refined neighbourhood of `x` is a refined neighbourhood of every point near `x`. -/
theorem eventually_mem_nhdsRefined (x : ℕ → Bool) {s : Set (ℕ → Bool)}
    (hs : s ∈ nhdsRefined d x) : ∀ᶠ y in nhdsRefined d x, s ∈ nhdsRefined d y := by
  by_cases hx : x ∈ d.A
  · rw [nhdsRefined_of_mem hx] at hs ⊢
    refine eventually_sup.2 ⟨?_, ?_⟩
    · rw [eventually_pure, nhdsRefined_of_mem hx]; exact hs
    · rw [eventually_map]
      filter_upwards [mem_map.1 (mem_sup.1 hs).2] with m hm
      rw [nhdsRefined_of_mem_D (d.seq_mem x hx m)]
      exact mem_pure.2 hm
  · rw [nhdsRefined_of_notMem hx] at hs ⊢
    filter_upwards [eventually_eventually_nhds.2 hs] with y hy
    exact nhdsRefined_le_nhds y hy

variable (d) in
/-- The neighbourhood filters of the refined space. -/
theorem nhds_toRefined (x : ℕ → Bool) :
    𝓝 (toRefined d x) = map (toRefined d) (nhdsRefined d x) := by
  have h := TopologicalSpace.nhds_mkOfNhds (nhdsRefined d) x (fun y => pure_le_nhdsRefined y)
    (fun y _ hs => eventually_mem_nhdsRefined y hs)
  have hid : map (toRefined d) (nhdsRefined d x) = nhdsRefined d x := Filter.map_id
  rw [hid]
  exact h

/-- The refined neighbourhoods of a point of `d.A`. -/
theorem nhds_toRefined_of_mem (hx : x ∈ d.A) :
    𝓝 (toRefined d x) = map (toRefined d) (pure x ⊔ map (d.seq x) atTop) := by
  rw [nhds_toRefined, nhdsRefined_of_mem hx]

/-- The refined neighbourhoods of a point outside `d.A`. -/
theorem nhds_toRefined_of_notMem (hx : x ∉ d.A) :
    𝓝 (toRefined d x) = map (toRefined d) (𝓝 x) := by
  rw [nhds_toRefined, nhdsRefined_of_notMem hx]

/-- In the refined space, the attached sequence of a point of `d.A` converges to it. -/
theorem tendsto_toRefined_seq (hx : x ∈ d.A) :
    Tendsto (fun m => toRefined d (d.seq x m)) atTop (𝓝 (toRefined d x)) := by
  rw [nhds_toRefined_of_mem hx]
  exact tendsto_map.comp (tendsto_map.mono_right le_sup_right)

/-- At a point outside `d.A`, the identity from the Cantor space to the refined space is
continuous. -/
theorem continuousAt_toRefined_of_notMem (hx : x ∉ d.A) : ContinuousAt (toRefined d) x := by
  rw [ContinuousAt, nhds_toRefined_of_notMem hx]
  exact tendsto_map

variable (d) in
/-- The refined topology is finer than the Cantor topology. -/
theorem continuous_toRefined_symm : Continuous (toRefined d).symm := by
  refine continuous_iff_continuousAt.2 fun y => ?_
  obtain ⟨x, rfl⟩ := (toRefined d).surjective y
  rw [ContinuousAt, nhds_toRefined, Equiv.symm_apply_apply, tendsto_map'_iff,
    Equiv.symm_comp_self]
  exact tendsto_id'.2 (nhdsRefined_le_nhds x)

/-- The refined space is Hausdorff. -/
instance : T2Space (Refined d) :=
  T2Space.of_injective_continuous (toRefined d).symm.injective (continuous_toRefined_symm d)

/-- A set is open in the refined space iff it is a refined neighbourhood of each of its
points. -/
theorem isOpen_toRefined_image_iff {S : Set (ℕ → Bool)} :
    IsOpen (toRefined d '' S) ↔ ∀ x ∈ S, S ∈ nhdsRefined d x := by
  rw [isOpen_iff_mem_nhds, forall_mem_image]
  refine forall₂_congr fun x _ => ?_
  rw [nhds_toRefined, mem_map, (toRefined d).injective.preimage_image]

/-- A Cantor-open set is open in the refined space. -/
theorem isOpen_toRefined_image {S : Set (ℕ → Bool)} (hS : IsOpen S) :
    IsOpen (toRefined d '' S) :=
  isOpen_toRefined_image_iff.2 fun x hx => nhdsRefined_le_nhds x (hS.mem_nhds hx)

/-- A Cantor-closed set is closed in the refined space. -/
theorem isClosed_toRefined_image {S : Set (ℕ → Bool)} (hS : IsClosed S) :
    IsClosed (toRefined d '' S) := by
  rw [Equiv.image_eq_preimage_symm]
  exact hS.preimage (continuous_toRefined_symm d)

variable (d) in
/-- The `k`-th tail of the attached sequence of `x`, together with `x`. -/
def tail (x : ℕ → Bool) (k : ℕ) : Set (ℕ → Bool) :=
  insert x (range fun m => d.seq x (m + k))

/-- Tails are closed in the Cantor topology. -/
theorem isClosed_tail (hx : x ∈ d.A) (k : ℕ) : IsClosed (tail d x k) :=
  ((tendsto_add_atTop_iff_nat k).2 (tendsto_seq hx)).isCompact_insert_range.isClosed

/-- Tails are open in the refined space. -/
theorem isOpen_toRefined_tail (hx : x ∈ d.A) (k : ℕ) : IsOpen (toRefined d '' tail d x k) := by
  rw [isOpen_toRefined_image_iff]
  rintro y (rfl | ⟨m, rfl⟩)
  · rw [nhdsRefined_of_mem hx]
    refine mem_sup.2 ⟨mem_pure.2 (mem_insert _ _), ?_⟩
    rw [mem_map]
    filter_upwards [eventually_ge_atTop k] with j hj
    exact mem_insert_of_mem _ ⟨j - k, by simp only; rw [Nat.sub_add_cancel hj]⟩
  · rw [nhdsRefined_of_mem_D (d.seq_mem x hx _)]
    exact mem_pure.2 (mem_insert_of_mem _ ⟨m, rfl⟩)

variable (d) in
/-- The refined space has a basis of clopen sets that are closed in the Cantor topology: the
Cantor-clopen sets and the tails. -/
theorem exists_isTopologicalBasis_isClosed_cantor :
    ∃ B : Set (Set (Refined d)), IsTopologicalBasis B ∧
      ∀ U ∈ B, IsClopen U ∧ IsClosed ((toRefined d).symm '' U) := by
  refine ⟨{U | IsClopen U ∧ IsClosed ((toRefined d).symm '' U)},
    isTopologicalBasis_of_isOpen_of_nhds (fun U hU => hU.1.isOpen) ?_, fun U hU => hU⟩
  intro a u hau hu
  obtain ⟨x, rfl⟩ := (toRefined d).surjective a
  have hux : toRefined d ⁻¹' u ∈ nhdsRefined d x := by
    rw [← mem_map, ← nhds_toRefined]
    exact hu.mem_nhds hau
  have key : ∀ S : Set (ℕ → Bool), IsClosed S → IsOpen (toRefined d '' S) → x ∈ S →
      S ⊆ toRefined d ⁻¹' u → ∃ v ∈ {U | IsClopen U ∧ IsClosed ((toRefined d).symm '' U)},
        toRefined d x ∈ v ∧ v ⊆ u := by
    intro S hSc hSo hxS hSu
    refine ⟨toRefined d '' S, ⟨⟨isClosed_toRefined_image hSc, hSo⟩, ?_⟩,
      mem_image_of_mem _ hxS, image_subset_iff.2 hSu⟩
    rwa [Equiv.symm_image_image]
  by_cases hx : x ∈ d.A
  · rw [nhdsRefined_of_mem hx, mem_sup] at hux
    obtain ⟨k, hk⟩ := eventually_atTop.1 (mem_map.1 hux.2)
    refine key (tail d x k) (isClosed_tail hx k) (isOpen_toRefined_tail hx k)
      (mem_insert _ _) ?_
    rintro y (rfl | ⟨m, rfl⟩)
    · exact mem_pure.1 hux.1
    · exact hk _ (Nat.le_add_left k m)
  · rw [nhdsRefined_of_notMem hx] at hux
    obtain ⟨V, ⟨hVc, hxV⟩, hVu⟩ := (nhds_basis_isClopen x).mem_iff.1 hux
    exact key V hVc.isClosed (isOpen_toRefined_image hVc.isOpen) hxV hVu

/-- The refined space is zero-dimensional. -/
instance : ZeroDimensionalSpace (Refined d) := by
  obtain ⟨B, hB, hcl⟩ := exists_isTopologicalBasis_isClosed_cantor d
  exact ZeroDimensionalSpace.of_isTopologicalBasis (fun U hU => (hcl U hU).1) hB

/-- The coordinatewise identity from a power of the Cantor space to the same power of the
refined space is continuous at points with no coordinate in `d.A`. -/
theorem continuousAt_pi_toRefined {n : ℕ} {p : Fin n → ℕ → Bool} (hp : ∀ i, p i ∉ d.A) :
    ContinuousAt (fun q : Fin n → ℕ → Bool => fun i => toRefined d (q i)) p :=
  continuousAt_pi.2 fun i =>
    (continuousAt_toRefined_of_notMem (hp i)).comp (f := fun q : Fin n → ℕ → Bool => q i)
      (continuous_apply i).continuousAt

variable (d) in
/-- Every finite power of the refined space is Lindelöf (as a set). -/
theorem isLindelof_univ_pi : ∀ n : ℕ, IsLindelof (univ : Set (Fin n → Refined d))
  | 0 => subsingleton_univ.isLindelof
  | n + 1 => by
    have ih := isLindelof_univ_pi n
    rw [isLindelof_iff_countable_subcover]
    intro ι U hUo hcov
    set Φ : (Fin (n + 1) → ℕ → Bool) → (Fin (n + 1) → Refined d) :=
      fun q i => toRefined d (q i) with hΦ
    obtain ⟨T₀, hT₀, hT₀eq⟩ :=
      isOpen_iUnion_countable (fun j => interior (Φ ⁻¹' U j)) (fun _ => isOpen_interior)
    set O := ⋃ j, interior (Φ ⁻¹' U j) with hO
    have hgood : ∀ p, (∀ i, p i ∉ d.A) → p ∈ O := by
      intro p hp
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ (Φ p)))
      exact mem_iUnion.2
        ⟨j, mem_interior_iff_mem_nhds.2 (continuousAt_pi_toRefined hp ((hUo j).mem_nhds hj))⟩
    have hK : IsClosed Oᶜ := (isOpen_iUnion fun _ => isOpen_interior).isClosed_compl
    obtain ⟨Z, hZ, hZK⟩ := d.compl_bernstein (n + 1) Oᶜ hK fun p hp => by
      by_contra h
      push Not at h
      exact hp (hgood p h)
    set S : Fin (n + 1) × (ℕ → Bool) → Set (Fin (n + 1) → Refined d) := fun iz =>
      range fun r : Fin n → Refined d =>
        (Fin.insertNth iz.1 (toRefined d iz.2) r : Fin (n + 1) → Refined d) with hS
    have hSL : IsLindelof (⋃ iz ∈ (univ : Set (Fin (n + 1))) ×ˢ Z, S iz) :=
      ((countable_univ (α := Fin (n + 1))).prod hZ).isLindelof_biUnion fun iz _ => by
        rw [hS]
        beta_reduce
        rw [← image_univ]
        exact ih.image (continuous_const.finInsertNth iz.1 continuous_id)
    obtain ⟨T₁, hT₁, hT₁cov⟩ := hSL.elim_countable_subcover U hUo fun q _ => hcov (mem_univ q)
    refine ⟨T₀ ∪ T₁, hT₀.union hT₁, fun q _ => ?_⟩
    set p : Fin (n + 1) → ℕ → Bool := fun i => (toRefined d).symm (q i) with hp
    have hpq : Φ p = q := funext fun i => (toRefined d).apply_symm_apply (q i)
    by_cases hpO : p ∈ O
    · rw [← hT₀eq] at hpO
      obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.1 hpO
      have hpj' : Φ p ∈ U j := interior_subset (s := Φ ⁻¹' U j) hpj
      have hqj : q ∈ U j := hpq ▸ hpj'
      exact mem_biUnion (mem_union_left _ hj) hqj
    · obtain ⟨i, hi⟩ := hZK p hpO
      have hq : q ∈ S (i, p i) := by
        refine ⟨Fin.removeNth i q, ?_⟩
        have hqi : toRefined d (p i) = q i := (toRefined d).apply_symm_apply _
        simp only [hqi]
        exact Fin.insertNth_self_removeNth i q
      obtain ⟨j, hj, hqj⟩ :=
        mem_iUnion₂.1 (hT₁cov (mem_biUnion (mk_mem_prod (mem_univ i) hi) hq))
      exact mem_biUnion (mem_union_right _ hj) hqj

variable (d) in
/-- Every finite power of the refined space is Lindelöf. -/
theorem lindelofSpace_pi (n : ℕ) : LindelofSpace (Fin n → Refined d) :=
  ⟨isLindelof_univ_pi d n⟩

/-- The refined space is Lindelöf. -/
instance : LindelofSpace (Refined d) := by
  refine ⟨?_⟩
  have h := (isLindelof_univ_pi d 1).image (Homeomorph.funUnique (Fin 1) (Refined d)).continuous
  rwa [image_univ, (Homeomorph.funUnique (Fin 1) (Refined d)).surjective.range_eq] at h

end TopologyByExample.Dimension.Wage

end
end _Consolidated_008

-- Source: Dimension/WageCore.lean
section _Consolidated_009

/-!
# The core of Wage's argument in the graph topology

`core`: for data `d : WageData`, a splitting of `A` into two parts, each contained in the
`rho`-closure of its trace on `D`, with the level `1/3` of `sup01` on one side and the level
`2/3` on the other, has uncountably many common `rho`-closure points of the two traces. Indeed
otherwise the complement of the closure of the second part would be a `rho`-open set containing
points of height `1/3`, no point of height `2/3`, and only countably many closure points outside
itself, contradicting `not_countable_closure_diff`.

Also defined here: the function `hfun` on pairs of points, equal to `sup01` on the diagonal and to
an inf-convolution of `sup01` off it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### A point of every height -/

theorem exists_sup01_eq {c : ℝ} (hc0 : 0 < c) (hc1 : c ≤ 1) : ∃ x, sup01 x = c := by
  classical
  refine ⟨fun n => decide (rat01 n < c), le_antisymm ?_ ?_⟩
  · exact sup01_le hc0.le fun n hn => (of_decide_eq_true hn).le
  · by_contra! hlt
    obtain ⟨n, -, hn⟩ := exists_rat01_mem (sup01_nonneg _) hlt hc1 0
    have := le_sup01 (x := fun n => decide (rat01 n < c)) (n := n) (decide_eq_true hn.2)
    linarith [hn.1]

/-! ### The core argument in the graph topology -/

theorem isClosed_rho_of_isClosed {K : Set (ℕ → Bool)} (hK : IsClosed K) : IsClosed[rho] K :=
  @IsClosed.mk _ rho K (rho_le _ hK.isOpen_compl)

/-- A splitting of `A` into two parts, each in the `rho`-closure of its trace on `D`, with the
levels `1/3` and `2/3` on different sides, has uncountably many common `rho`-closure points of the
traces. -/
theorem core (d : WageData) {U U' : Set (ℕ → Bool)} (hcover : d.A ⊆ U ∪ U')
    (hU : U ⊆ closure[rho] (U ∩ d.D)) (hU' : U' ⊆ closure[rho] (U' ∩ d.D))
    (h13 : ∀ x ∈ d.A, sup01 x = 1 / 3 → x ∈ U) (h23 : ∀ x ∈ d.A, sup01 x = 2 / 3 → x ∈ U') :
    ¬ (closure[rho] (U ∩ d.D) ∩ closure[rho] (U' ∩ d.D)).Countable := by
  intro hF
  set F := closure[rho] (U ∩ d.D) ∩ closure[rho] (U' ∩ d.D) with hFdef
  -- the level `2/3` lies in the closure of `U'`
  have hlev : ∀ z, sup01 z = 2 / 3 → z ∈ closure[rho] U' := by
    intro z hz
    rw [@mem_closure_iff_nhds _ rho]
    intro W hW
    obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp hW
    obtain ⟨K, hKc, hKu, hK⟩ := exists_fat_level (y := z) (by rw [hz]; norm_num) N
    obtain ⟨w, ⟨hwA, hwK⟩, -⟩ := d.A_fat K (isClosed_rho_of_isClosed hKc) hKu ∅ countable_empty
    obtain ⟨hw1, hw2⟩ := hK w hwK
    refine ⟨w, hsub ⟨hw1, ?_⟩, h23 w hwA (hw2.trans hz)⟩
    rw [hw2, sub_self, abs_zero]; exact hε
  -- a point of height `1/3` in `A` outside `F`
  obtain ⟨x₀, hx₀⟩ := exists_sup01_eq (c := 1 / 3) (by norm_num) (by norm_num)
  have hlevel_closed : IsClosed[rho] (sup01 ⁻¹' {1 / 3}) :=
    (@IsClosed.preimage _ _ rho _ _ continuous_sup01_rho _ isClosed_singleton)
  have hlevel_unc : ¬ (sup01 ⁻¹' {(1 : ℝ) / 3}).Countable := by
    obtain ⟨K, -, hKu, hK⟩ := exists_fat_level (y := x₀) (by rw [hx₀]; norm_num) 0
    exact fun h => hKu (h.mono fun w hw => by
      rw [mem_preimage, mem_singleton_iff, (hK w hw).2, hx₀])
  obtain ⟨x, ⟨hxA, hx13⟩, hxF⟩ := d.A_fat _ hlevel_closed hlevel_unc F hF
  rw [mem_preimage, mem_singleton_iff] at hx13
  have hxU := h13 x hxA hx13
  -- closures of the parts
  have hclU' : closure[rho] U' ⊆ closure[rho] (U' ∩ d.D) :=
    @closure_minimal _ rho _ _ hU' (@isClosed_closure _ rho _)
  have hxW : x ∉ closure[rho] U' := fun h => hxF ⟨hU hxU, hclU' h⟩
  set W := (closure[rho] U')ᶜ with hWdef
  have hWo : IsOpen[rho] W := (@isClosed_closure _ rho _).isOpen_compl
  have hWb : ∀ z ∈ W, sup01 z ≠ 2 / 3 := fun z hz h => hz (hlev z h)
  have hWsub : W ⊆ closure[rho] (U ∩ d.D) := by
    intro w hw
    have hD : d.D ⊆ (U ∩ d.D) ∪ (U' ∩ d.D) := by
      intro y hy
      rcases hcover (d.D_subset hy) with h | h
      · exact Or.inl ⟨h, hy⟩
      · exact Or.inr ⟨h, hy⟩
    have hmono := @closure_mono _ rho _ _ hD
    have := hmono (d.D_dense w)
    rw [@closure_union _ rho] at this
    rcases this with h | h
    · exact h
    · have hmono' := @closure_mono _ rho _ _ (inter_subset_left (s := U') (t := d.D))
      exact absurd (hmono' h) hw
  have hfront : closure[rho] W \ W ⊆ F := by
    rintro z ⟨hz1, hz2⟩
    have hmin := @closure_minimal _ rho _ _ hWsub (@isClosed_closure _ rho _)
    refine ⟨hmin hz1, ?_⟩
    have : z ∈ closure[rho] U' := by simpa only [hWdef, mem_compl_iff, not_not] using hz2
    exact hclU' this
  exact not_countable_closure_diff hWo (by norm_num) hWb hxW (by rw [hx13]; norm_num)
    (by rw [hx13]; norm_num) (hF.mono hfront)

/-! ### The function on the product -/

open Classical in
/-- The function on pairs of points of the Cantor space: `sup01` on the diagonal, an
inf-convolution off it. The first argument is the refined coordinate. -/
def hfun (y x : ℕ → Bool) : ℝ := if x = y then sup01 x else convS (cdist x y) y

theorem hfun_self (x : ℕ → Bool) : hfun x x = sup01 x := by simp only [hfun, ↓reduceIte]

theorem hfun_le (y x : ℕ → Bool) : hfun y x ≤ sup01 y := by
  unfold hfun; split_ifs with h
  · rw [h]
  · exact convS_le_sup01 (cdist_pos h) y

end TopologyByExample.Dimension.Wage

end
end _Consolidated_009

-- Source: Dimension/TreeRetract.lean
section _Consolidated_010

/-!
# Retractions of free Boolean groups onto spaces with a coarser Cantor tree

Let `X` be a space with an injective map `a : X → ℕ → Bool` (a "coarser Cantor tree"): the
*cell* `cell a n x` is the set of points whose first `n` digits agree with those of `x`. Points
are ordered lexicographically by their digits. For a finite set `S ⊆ X` let `oddPart a S` be the
set of `x ∈ S` all of whose cells meet `S` in an odd number of points. It is nonempty exactly when
`S` has odd size, and the retraction `treeRetraction a x₀ : FreeBoolean X → X` sends `g` to the
lexicographically least point of `oddPart a (support g)` (and to `x₀` if there is none). It
fixes every generator `ι x`.

A set `F` is *tree-closed* if every point outside `F` has a cell disjoint from `F`. For such `F`,
`gammaSetoid a F` is the partition of `X` into `F` and the maximal cells disjoint from `F`. The
main theorem `continuous_treeRetraction` says: if the cells are open, the tree-closed sets in a
family `𝓑` form a neighbourhood base of `X`, and every subgroup `H(γ_F)`, `F ∈ 𝓑`, and the
subgroup of even elements are neighbourhoods of `1` in a group topology on `FreeBoolean X`, then
`treeRetraction a x₀` is continuous for that topology.

The key step: let `x` be the retraction of an odd `g`, let `W` be a cell of `x` meeting the
support of `g` only in `x`, and let `x ∈ F ⊆ W` be tree-closed. Multiplying `g` by an element of
`H(γ_F)` does not change the parity of the support on any union of classes of `γ_F`. This keeps
the cells of `x` odd, prevents odd points from appearing to the left of `W`, and forbids odd points
in `W ∖ F`; so the new retraction lies in `F`.

* `continuous_treeRetraction_linTopology`: if `a` has open cells and `X` has a base of open
  tree-closed sets, then `X` is a retract of the free Boolean group with the linear topology.

This follows the retraction of Gartside, Reznichenko and Sipacheva (Mal'tsev and retral spaces,
Topology Appl. 80 (1997), Theorem 7, version 2), specialised to binary trees, with a direct proof
of continuity.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean
noncomputable section

namespace TopologyByExample.Dimension

universe u

variable {X : Type u} (a : X → ℕ → Bool)

/-! ### Cells -/

/-- The cell of level `n` of `x`: the points whose first `n` digits agree with those of `x`. -/
def cell (n : ℕ) (x : X) : Set X := {y | ∀ i < n, a y i = a x i}

instance (n : ℕ) (x : X) : DecidablePred (· ∈ cell a n x) := fun y =>
  inferInstanceAs (Decidable (∀ i < n, a y i = a x i))

variable {a}

theorem mem_cell_self (n : ℕ) (x : X) : x ∈ cell a n x := fun _ _ => rfl

theorem cell_zero (x : X) : cell a 0 x = univ :=
  eq_univ_of_forall fun _ i hi => absurd hi (Nat.not_lt_zero i)

theorem cell_mono {m n : ℕ} (h : m ≤ n) (x : X) : cell a n x ⊆ cell a m x :=
  fun _ hy i hi => hy i (lt_of_lt_of_le hi h)

theorem cell_eq_of_mem {n : ℕ} {x y : X} (hy : y ∈ cell a n x) : cell a n y = cell a n x := by
  ext z
  exact ⟨fun hz i hi => (hz i hi).trans (hy i hi), fun hz i hi => (hz i hi).trans (hy i hi).symm⟩

theorem mem_cell_comm {n : ℕ} {x y : X} : y ∈ cell a n x ↔ x ∈ cell a n y :=
  ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem cell_succ (n : ℕ) (x : X) : cell a (n + 1) x = cell a n x ∩ {y | a y n = a x n} := by
  ext y
  simp only [cell, mem_inter_iff, mem_ofPred_eq]
  constructor
  · intro h
    exact ⟨fun i hi => h i (Nat.lt_succ_of_lt hi), h n (Nat.lt_succ_self n)⟩
  · rintro ⟨h, hn⟩ i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact h i hi
    · exact hn

/-- Two cells of the same level are equal or disjoint. -/
theorem cell_eq_or_disjoint (n : ℕ) (x y : X) :
    cell a n x = cell a n y ∨ Disjoint (cell a n x) (cell a n y) := by
  by_cases h : y ∈ cell a n x
  · exact Or.inl (cell_eq_of_mem h).symm
  · refine Or.inr (Set.disjoint_left.2 fun z hzx hzy => h ?_)
    rw [← cell_eq_of_mem hzx]
    exact mem_cell_comm.1 hzy

/-- Distinct points of a finite set are separated at some common level. -/
theorem exists_sep_level (ha : Function.Injective a) (S : Finset X) :
    ∃ N, ∀ p ∈ S, ∀ q ∈ S, q ∈ cell a N p → q = p := by
  have hdiff : ∀ p q : X, p ≠ q → ∃ i, a q i ≠ a p i := by
    intro p q hpq
    by_contra h
    push Not at h
    exact hpq (ha (funext h).symm)
  choose! idx hidx using hdiff
  refine ⟨(S ×ˢ S).sup (fun pq => idx pq.fst pq.snd) + 1, fun p hp q hq hqp => ?_⟩
  by_contra hne
  have hle : idx p q ≤ (S ×ˢ S).sup (fun pq => idx pq.fst pq.snd) :=
    Finset.le_sup (f := fun pq => idx pq.fst pq.snd) (Finset.mk_mem_product hp hq)
  exact hidx p q (Ne.symm hne) (hqp _ (Nat.lt_succ_of_le hle))

/-! ### The odd part of a finite set -/

variable (a) in
open Classical in
/-- The points of `S` all of whose cells meet `S` in an odd number of points. -/
def oddPart (S : Finset X) : Finset X :=
  S.filter fun x => ∀ n, Odd (S.filter (· ∈ cell a n x)).card

theorem mem_oddPart {S : Finset X} {x : X} :
    x ∈ oddPart a S ↔ x ∈ S ∧ ∀ n, Odd (S.filter (· ∈ cell a n x)).card := by
  classical
  simp only [oddPart, Finset.mem_filter]

theorem filter_cell_eq {S : Finset X} {n : ℕ} {x y : X} (hy : y ∈ cell a n x) :
    S.filter (· ∈ cell a n y) = S.filter (· ∈ cell a n x) :=
  Finset.filter_congr fun q _ => by rw [cell_eq_of_mem hy]

/-- If the cells of `z` up to level `k` all meet `S` oddly, some point of the odd part of `S`
lies in the cell of level `k` of `z`. -/
theorem exists_mem_oddPart (ha : Function.Injective a) (S : Finset X) {k : ℕ} {z : X}
    (hodd : ∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) :
    ∃ y ∈ oddPart a S, y ∈ cell a k z := by
  obtain ⟨N, hN⟩ := exists_sep_level ha S
  -- the case of a level at least `N`
  have base : ∀ k z, N ≤ k → (∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) →
      ∃ y ∈ oddPart a S, y ∈ cell a k z := by
    intro k z hk hodd
    obtain ⟨y, hy⟩ := Finset.card_pos.1 (hodd k le_rfl).pos
    rw [Finset.mem_filter] at hy
    refine ⟨y, mem_oddPart.2 ⟨hy.1, fun n => ?_⟩, hy.2⟩
    rcases le_or_gt n k with hnk | hnk
    · rw [filter_cell_eq (cell_mono hnk z hy.2)]
      exact hodd n hnk
    · have : S.filter (· ∈ cell a n y) = {y} := by
        ext q
        simp only [Finset.mem_filter, Finset.mem_singleton]
        constructor
        · rintro ⟨hq, hqy⟩
          exact hN y hy.1 q hq (cell_mono (hk.trans hnk.le) y hqy)
        · rintro rfl
          exact ⟨hy.1, mem_cell_self n q⟩
      rw [this, Finset.card_singleton]
      exact odd_one
  suffices h : ∀ d k z, N ≤ k + d → (∀ j ≤ k, Odd (S.filter (· ∈ cell a j z)).card) →
      ∃ y ∈ oddPart a S, y ∈ cell a k z from h N k z (Nat.le_add_left N k) hodd
  intro d
  induction d with
  | zero => exact fun k z hk => base k z hk
  | succ d ih =>
    intro k z hk hodd
    by_cases hNk : N ≤ k
    · exact base k z hNk hodd
    -- split the cell of level `k` according to the digit `k`
    have hsplit := Finset.card_filter_add_card_filter_not
      (s := S.filter (· ∈ cell a k z)) (fun q => a q k = true)
    have hodd' : Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = true)).card ∨
        Odd ((S.filter (· ∈ cell a k z)).filter (fun q => ¬ a q k = true)).card := by
      have h := hodd k le_rfl
      rw [← hsplit, Nat.odd_add] at h
      by_cases h1 : Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = true)).card
      · exact Or.inl h1
      · exact Or.inr (Nat.not_even_iff_odd.1 fun he => h1 (h.2 he))
    -- the odd half, as a cell of level `k + 1`
    have key : ∀ b : Bool,
        Odd ((S.filter (· ∈ cell a k z)).filter (fun q => a q k = b)).card →
        ∃ y ∈ oddPart a S, y ∈ cell a k z := by
      intro b hb
      obtain ⟨w, hw⟩ := Finset.card_pos.1 hb.pos
      simp only [Finset.mem_filter] at hw
      obtain ⟨⟨hwS, hwz⟩, hwb⟩ := hw
      have hfil : S.filter (· ∈ cell a (k + 1) w) =
          (S.filter (· ∈ cell a k z)).filter (fun q => a q k = b) := by
        ext q
        simp only [Finset.mem_filter, cell_succ, mem_inter_iff, mem_ofPred_eq,
          cell_eq_of_mem hwz, hwb]
        tauto
      obtain ⟨y, hy, hyw⟩ := ih (k + 1) w (by omega) (fun j hj => by
        rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le hj) with hj' | rfl
        · rw [filter_cell_eq (cell_mono (Nat.le_of_lt_succ hj') z hwz)]
          exact hodd j (Nat.le_of_lt_succ hj')
        · rw [hfil]
          exact hb)
      exact ⟨y, hy, by
        have := cell_mono (Nat.le_succ k) w hyw
        rwa [cell_eq_of_mem hwz] at this⟩
    rcases hodd' with h | h
    · exact key true h
    · exact key false (by simpa only [Bool.not_eq_true] using h)

theorem oddPart_nonempty_iff (ha : Function.Injective a) (S : Finset X) :
    (oddPart a S).Nonempty ↔ Odd S.card := by
  constructor
  · rintro ⟨x, hx⟩
    have := (mem_oddPart.1 hx).2 0
    simpa only [cell_zero, mem_univ, Finset.filter_true] using this
  · intro h
    obtain ⟨w, -⟩ := Finset.card_pos.1 h.pos
    obtain ⟨y, hy, -⟩ := exists_mem_oddPart (k := 0) (z := w) ha S
      (fun j hj => by
        rw [Nat.le_zero.1 hj]
        simpa only [cell_zero, mem_univ, Finset.filter_true] using h)
    exact ⟨y, hy⟩

/-! ### The retraction -/

variable (a) in
/-- The lexicographically least point of a nonempty odd part. -/
def treeMin (S : Finset X) (h : (oddPart a S).Nonempty) : X :=
  Classical.choose (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)

theorem treeMin_mem (S : Finset X) (h : (oddPart a S).Nonempty) : treeMin a S h ∈ oddPart a S :=
  (Classical.choose_spec (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)).1

theorem treeMin_le (S : Finset X) (h : (oddPart a S).Nonempty) {y : X} (hy : y ∈ oddPart a S) :
    toLex (a (treeMin a S h)) ≤ toLex (a y) :=
  (Classical.choose_spec (Finset.exists_min_image (oddPart a S) (fun x => toLex (a x)) h)).2 y hy

variable (a) in
/-- The retraction of `FreeBoolean X` onto `X`: the least point of the odd part of the support,
or `x₀` if the support has even size. -/
def treeRetraction (x₀ : X) (g : FreeBoolean X) : X :=
  if h : (oddPart a (support g)).Nonempty then treeMin a _ h else x₀

theorem treeRetraction_ι (x₀ x : X) : treeRetraction a x₀ (ι x) = x := by
  have hx : x ∈ oddPart a (support (ι x)) := by
    rw [support_ι, mem_oddPart]
    refine ⟨Finset.mem_singleton_self x, fun n => ?_⟩
    have : ({x} : Finset X).filter (· ∈ cell a n x) = {x} :=
      Finset.filter_true_of_mem fun q hq => by
        rw [Finset.mem_singleton.1 hq]; exact mem_cell_self n x
    rw [this, Finset.card_singleton]
    exact odd_one
  have hne : (oddPart a (support (ι x))).Nonempty := ⟨x, hx⟩
  rw [treeRetraction, dite_eq_left hne]
  have := (mem_oddPart.1 (treeMin_mem _ hne)).1
  generalize treeMin a _ hne = y at this ⊢
  rw [support_ι] at this
  exact Finset.mem_singleton.1 this

/-- The retraction maps every element into its support, or to `x₀`. -/
theorem treeRetraction_mem_support (x₀ : X) (g : FreeBoolean X) :
    treeRetraction a x₀ g ∈ support g ∨ treeRetraction a x₀ g = x₀ := by
  unfold treeRetraction
  split_ifs with h
  · exact Or.inl (mem_oddPart.1 (treeMin_mem _ h)).1
  · exact Or.inr rfl

/-! ### Parities on subsets -/

open Classical in
/-- The parity of the number of points of the support of `g` in `V`. -/
def parOn (V : Set X) (g : FreeBoolean X) : ZMod 2 := ((support g).filter (· ∈ V)).card

open Classical in
theorem parOn_eq_toFinsupp (V : Set X) (g : FreeBoolean X) :
    parOn V g = toFinsupp (FreeBoolean.map (fun x => decide (x ∈ V)) g) true := by
  classical
  rw [toFinsupp_map_apply, parOn]
  congr 2

theorem parOn_mul (V : Set X) (g h : FreeBoolean X) :
    parOn V (g * h) = parOn V g + parOn V h := by
  classical
  simp only [parOn_eq_toFinsupp, map_mul, toFinsupp_mul, Finsupp.coe_add, Pi.add_apply]

theorem odd_iff_parOn_ne_zero (V : Set X) [DecidablePred (· ∈ V)] (g : FreeBoolean X) :
    Odd ((support g).filter (· ∈ V)).card ↔ parOn V g ≠ 0 := by
  rw [parOn, Ne, ZMod.natCast_eq_zero_iff_even, Nat.not_even_iff_odd]
  convert Iff.rfl using 4

/-- On a union of classes of `s`, the elements of `H(s)` have even support. -/
theorem parOn_eq_zero_of_mem_partitionSubgroup {s : Setoid X} {V : Set X}
    (hV : ∀ y z, s z y → (z ∈ V ↔ y ∈ V)) {p : FreeBoolean X}
    (hp : p ∈ partitionSubgroup s) : parOn V p = 0 := by
  classical
  let f' : Quotient s → Bool :=
    Quotient.lift (fun x => decide (x ∈ V)) fun z y h => by
      simp only [decide_eq_decide]; exact hV y z h
  have hcomp : FreeBoolean.map (fun x => decide (x ∈ V)) =
      (FreeBoolean.map f').comp (FreeBoolean.map (Quotient.mk s)) :=
    map_comp (Quotient.mk s) f'
  rw [parOn_eq_toFinsupp, hcomp, MonoidHom.comp_apply]
  rw [partitionSubgroup, MonoidHom.mem_ker] at hp
  rw [hp, map_one, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply]

/-! ### The partition `γ_F` -/

/-- `F` is closed for the tree: every point outside `F` has a cell disjoint from `F`. -/
def TreeClosed (a : X → ℕ → Bool) (F : Set X) : Prop :=
  ∀ y ∉ F, ∃ n, ∀ z ∈ cell a n y, z ∉ F

variable {F : Set X}

open Classical in
/-- The level of the maximal cell of `y ∉ F` disjoint from `F` (`0` on `F`). -/
def gammaLevel (hF : TreeClosed a F) (y : X) : ℕ :=
  if h : y ∈ F then 0 else Nat.find (hF y h)

theorem gammaLevel_spec (hF : TreeClosed a F) {y : X} (hy : y ∉ F) :
    ∀ z ∈ cell a (gammaLevel hF y) y, z ∉ F := by
  classical
  rw [gammaLevel, dite_eq_right hy]
  exact Nat.find_spec (hF y hy)

theorem gammaLevel_min (hF : TreeClosed a F) {y : X} (hy : y ∉ F) {n : ℕ}
    (hn : n < gammaLevel hF y) : ∃ z ∈ cell a n y, z ∈ F := by
  classical
  rw [gammaLevel, dite_eq_right hy] at hn
  have := Nat.find_min (hF y hy) hn
  push Not at this
  exact this

/-- The level is determined by the cell: points of the maximal cell have the same level. -/
theorem gammaLevel_eq (hF : TreeClosed a F) {y z : X} (hy : y ∉ F)
    (hz : z ∈ cell a (gammaLevel hF y) y) : gammaLevel hF z = gammaLevel hF y := by
  classical
  have hzF : z ∉ F := gammaLevel_spec hF hy z hz
  have hcell : ∀ n ≤ gammaLevel hF y, cell a n z = cell a n y := fun n hn =>
    cell_eq_of_mem (cell_mono hn y hz)
  apply le_antisymm
  · rw [gammaLevel, dite_eq_right hzF]
    refine Nat.find_min' (hF z hzF) fun w hw => ?_
    rw [hcell _ le_rfl] at hw
    exact gammaLevel_spec hF hy w hw
  · by_contra hlt
    push Not at hlt
    obtain ⟨w, hw, hwF⟩ := gammaLevel_min hF hy hlt
    rw [← hcell _ hlt.le] at hw
    exact gammaLevel_spec hF hzF w hw hwF

open Classical in
/-- The key of a point for `γ_F`: `none` on `F`, else its maximal cell disjoint from `F`. -/
def gammaKey (hF : TreeClosed a F) (y : X) : Option (ℕ × (ℕ → Bool)) :=
  if y ∈ F then none
  else some (gammaLevel hF y, fun i => if i < gammaLevel hF y then a y i else false)

variable (a) in
/-- The partition `γ_F` of `X` into `F` and the maximal cells disjoint from `F`. -/
def gammaSetoid (hF : TreeClosed a F) : Setoid X := Setoid.ker (gammaKey hF)

theorem gammaSetoid_rel_iff (hF : TreeClosed a F) {y z : X} :
    gammaSetoid a hF z y ↔ (y ∈ F ∧ z ∈ F) ∨ (y ∉ F ∧ z ∈ cell a (gammaLevel hF y) y) := by
  change gammaKey hF z = gammaKey hF y ↔ _
  by_cases hy : y ∈ F
  · by_cases hz : z ∈ F
    · simp only [gammaKey, hz, ↓reduceIte, hy, and_self, not_true_eq_false, false_and, or_false]
    · simp only [gammaKey, hz, ↓reduceIte, Bool.ite_false_right, hy, reduceCtorEq, and_false,
        not_true_eq_false, false_and, or_self]
  · simp only [gammaKey, hy, ite_false, false_and, not_false_eq_true, true_and, false_or]
    by_cases hz : z ∈ F
    · simp only [hz, ite_true, reduceCtorEq, false_iff]
      intro hzc
      exact gammaLevel_spec hF hy z hzc hz
    · simp only [hz, ite_false, Option.some.injEq, Prod.mk.injEq]
      constructor
      · rintro ⟨hl, hseq⟩ i hi
        have := congrFun hseq i
        rw [hl] at this
        simpa only [hi, ↓reduceIte] using this
      · intro hzc
        have hl := gammaLevel_eq hF hy hzc
        refine ⟨hl, funext fun i => ?_⟩
        rw [hl]
        by_cases hi : i < gammaLevel hF y
        · simp only [hi, ↓reduceIte, hzc i hi]
        · simp only [hi, ↓reduceIte]

/-- A class of `γ_F` is saturated. -/
theorem gamma_sat_class (hF : TreeClosed a F) (w : X) :
    ∀ y z, gammaSetoid a hF z y →
      (z ∈ {v | gammaSetoid a hF v w} ↔ y ∈ {v | gammaSetoid a hF v w}) := by
  intro y z h
  exact ⟨fun hz => (gammaSetoid a hF).trans ((gammaSetoid a hF).symm h) hz,
    fun hy => (gammaSetoid a hF).trans h hy⟩

/-- The class of `y ∉ F` is its maximal cell disjoint from `F`. -/
theorem gamma_class_eq (hF : TreeClosed a F) {y : X} (hy : y ∉ F) :
    {v | gammaSetoid a hF v y} = cell a (gammaLevel hF y) y := by
  ext v
  simp only [gammaSetoid_rel_iff, hy, false_and, not_false_eq_true, true_and, false_or,
      ofPred_mem_eq]

/-- A cell containing a nonempty `F` is a union of classes of `γ_F`. -/
theorem gamma_sat_cell_of_subset (hF : TreeClosed a F) {j : ℕ} {w x : X} (hxF : x ∈ F)
    (hFw : F ⊆ cell a j w) :
    ∀ y z, gammaSetoid a hF z y → (z ∈ cell a j w ↔ y ∈ cell a j w) := by
  -- a point of the cell outside `F` has level at least `j`
  have hlev : ∀ v ∉ F, v ∈ cell a j w → j ≤ gammaLevel hF v := by
    intro v hv hvw
    by_contra hlt
    push Not at hlt
    have : x ∈ cell a (gammaLevel hF v) v := by
      apply cell_mono hlt.le v
      rw [cell_eq_of_mem hvw]
      exact hFw hxF
    exact gammaLevel_spec hF hv x this hxF
  intro y z h
  rcases (gammaSetoid_rel_iff hF).1 h with ⟨hy, hz⟩ | ⟨hy, hzc⟩
  · exact ⟨fun _ => hFw hy, fun _ => hFw hz⟩
  · have hzF : z ∉ F := gammaLevel_spec hF hy z hzc
    have hl := gammaLevel_eq hF hy hzc
    constructor
    · intro hzw
      have hj : j ≤ gammaLevel hF y := hl ▸ hlev z hzF hzw
      have := cell_mono hj y hzc
      rw [← cell_eq_of_mem hzw]
      exact mem_cell_comm.1 this
    · intro hyw
      have hj := hlev y hy hyw
      have := cell_mono hj y hzc
      rw [← cell_eq_of_mem hyw]
      exact this

/-- A cell disjoint from `F` all of whose proper ancestors meet `F` is a class of `γ_F`. -/
theorem gamma_sat_cell_of_disjoint (hF : TreeClosed a F) {k : ℕ} {w : X}
    (hdisj : ∀ v ∈ cell a k w, v ∉ F) (hanc : ∀ i < k, ∃ v ∈ cell a i w, v ∈ F) :
    ∀ y z, gammaSetoid a hF z y → (z ∈ cell a k w ↔ y ∈ cell a k w) := by
  classical
  -- every point of the cell has level exactly `k`
  have hlev : ∀ v ∈ cell a k w, gammaLevel hF v = k := by
    intro v hv
    have hvF := hdisj v hv
    apply le_antisymm
    · rw [gammaLevel, dite_eq_right hvF]
      exact Nat.find_min' (hF v hvF) fun u hu => hdisj u (by rwa [cell_eq_of_mem hv] at hu)
    · by_contra hlt
      push Not at hlt
      obtain ⟨u, hu, huF⟩ := hanc _ hlt
      have : u ∈ cell a (gammaLevel hF v) v := by
        rw [cell_eq_of_mem (cell_mono hlt.le w hv)]
        exact hu
      exact gammaLevel_spec hF hvF u this huF
  intro y z h
  constructor
  · intro hz
    have hzF := hdisj z hz
    have h' := (gammaSetoid a hF).symm h
    rcases (gammaSetoid_rel_iff hF).1 h' with ⟨hzF', -⟩ | ⟨-, hyc⟩
    · exact absurd hzF' hzF
    · rw [hlev z hz, cell_eq_of_mem hz] at hyc
      exact hyc
  · intro hy
    have hyF := hdisj y hy
    rcases (gammaSetoid_rel_iff hF).1 h with ⟨hyF', -⟩ | ⟨-, hzc⟩
    · exact absurd hyF' hyF
    · rw [hlev y hy, cell_eq_of_mem hy] at hzc
      exact hzc

/-! ### Continuity -/

/-- A map out of a topological group is continuous if at every point, every neighbourhood of the
value contains the image of a translate of a subgroup that is a neighbourhood of `1`. -/
theorem continuous_of_forall_subgroup {G Y : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [TopologicalSpace Y] (f : G → Y)
    (h : ∀ g, ∀ U ∈ 𝓝 (f g), ∃ P : Subgroup G, (P : Set G) ∈ 𝓝 1 ∧ ∀ p ∈ P, f (g * p) ∈ U) :
    Continuous f := by
  refine continuous_iff_continuousAt.2 fun g U hU => ?_
  obtain ⟨P, hP, hPU⟩ := h g U hU
  have hc : Filter.Tendsto (fun x => g⁻¹ * x) (𝓝 g) (𝓝 1) :=
    (show Continuous (fun x : G => g⁻¹ * x) from continuous_const.mul continuous_id).tendsto'
      g 1 (by simp only [inv_mul_cancel])
  change f ⁻¹' U ∈ 𝓝 g
  refine Filter.mem_of_superset (hc hP : (fun x => g⁻¹ * x) ⁻¹' P ∈ 𝓝 g) fun x hx => ?_
  have := hPU _ hx
  simpa only [mem_preimage, mul_inv_cancel_left] using this

theorem lex_lt_of_digit {u v : ℕ → Bool} {j : ℕ} (h : ∀ i < j, u i = v i) (hu : u j = false)
    (hv : v j = true) : toLex u < toLex v :=
  ⟨j, fun i hi => h i hi, by simp only [Pi.toLex_apply, hu, hv, Bool.false_lt_true]⟩

/-- **Continuity of the tree retraction.** -/
theorem continuous_treeRetraction (ha : Function.Injective a) (x₀ : X) [TopologicalSpace X]
    (hcell : ∀ n x, IsOpen (cell a n x)) (𝓑 : Set (Set X)) (h𝓑 : ∀ F ∈ 𝓑, TreeClosed a F)
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F ∈ 𝓑, x ∈ F ∧ F ⊆ U)
    (t : TopologicalSpace (FreeBoolean X)) (ht : @IsTopologicalGroup _ t _)
    (hγ : ∀ (F : Set X) (hF : F ∈ 𝓑),
      (partitionSubgroup (gammaSetoid a (h𝓑 F hF)) : Set (FreeBoolean X)) ∈ @nhds _ t 1)
    (htop : (partitionSubgroup (⊤ : Setoid X) : Set (FreeBoolean X)) ∈ @nhds _ t 1) :
    Continuous[t, _] (treeRetraction a x₀) := by
  refine @continuous_of_forall_subgroup (FreeBoolean X) X _ t ht _ _ fun g U hU => ?_
  by_cases hg : (oddPart a (support g)).Nonempty
  swap
  · -- even support: the retraction is constant on a coset of the even subgroup
    refine ⟨_, htop, fun p hp => ?_⟩
    have hval : treeRetraction a x₀ g = x₀ := by rw [treeRetraction, dite_eq_right hg]
    rw [hval] at hU
    have hp0 : parOn univ p = 0 :=
      parOn_eq_zero_of_mem_partitionSubgroup (fun _ _ _ => by simp only [mem_univ]) hp
    have hg0 : parOn univ g = 0 := by
      rw [← not_ne_iff, ← odd_iff_parOn_ne_zero]
      simpa only [mem_univ, Finset.filter_true, ← oddPart_nonempty_iff ha,
          Finset.not_nonempty_iff_eq_empty] using hg
    have hgp : ¬ (oddPart a (support (g * p))).Nonempty := by
      rw [oddPart_nonempty_iff ha]
      have : parOn univ (g * p) = 0 := by rw [parOn_mul, hp0, hg0, add_zero]
      rw [← not_ne_iff, ← odd_iff_parOn_ne_zero] at this
      simpa only [Nat.not_odd_iff_even, mem_univ, Finset.filter_true] using this
    rw [treeRetraction, dite_eq_right hgp]
    exact mem_of_mem_nhds hU
  -- odd support
  set S := support g with hS
  set x := treeMin a S hg with hx
  have hxS : x ∈ oddPart a S := treeMin_mem S hg
  have hval : treeRetraction a x₀ g = x := by rw [treeRetraction, dite_eq_left hg]
  rw [hval] at hU
  obtain ⟨N, hN⟩ := exists_sep_level ha S
  have hSW : ∀ q ∈ S, q ∈ cell a N x → q = x := fun q hq hqx =>
    hN x (mem_oddPart.1 hxS).1 q hq hqx
  obtain ⟨F, hF𝓑, hxF, hFU⟩ := hbase x (U ∩ cell a N x)
    (Filter.inter_mem hU ((hcell N x).mem_nhds (mem_cell_self N x)))
  have hFc := h𝓑 F hF𝓑
  refine ⟨_, hγ F hF𝓑, fun p hp => ?_⟩
  -- parities of `g * p` agree with those of `g` on unions of classes
  have hpar : ∀ V : Set X, (∀ y z, gammaSetoid a hFc z y → (z ∈ V ↔ y ∈ V)) →
      parOn V (g * p) = parOn V g := fun V hV => by
    rw [parOn_mul, parOn_eq_zero_of_mem_partitionSubgroup hV hp, add_zero]
  have hFW : F ⊆ cell a N x := fun v hv => (hFU hv).2
  -- the cells of `x` up to level `N` stay odd
  have hoddx : ∀ j ≤ N, Odd ((support (g * p)).filter (· ∈ cell a j x)).card := by
    intro j hj
    rw [odd_iff_parOn_ne_zero, hpar _ (gamma_sat_cell_of_subset hFc hxF
      (hFW.trans (cell_mono hj x))), ← odd_iff_parOn_ne_zero]
    exact (mem_oddPart.1 hxS).2 j
  obtain ⟨y, hy, hyW⟩ := exists_mem_oddPart ha (support (g * p)) hoddx
  have hne : (oddPart a (support (g * p))).Nonempty := ⟨y, hy⟩
  set z := treeMin a (support (g * p)) hne with hz
  have hzodd : z ∈ oddPart a (support (g * p)) := treeMin_mem _ hne
  have hzy : toLex (a z) ≤ toLex (a y) := treeMin_le _ hne hy
  have hgoal : treeRetraction a x₀ (g * p) = z := by rw [treeRetraction, dite_eq_left hne]
  rw [hgoal]
  -- `z` lies in the cell `W` of level `N` of `x`
  have hzW : z ∈ cell a N x := by
    by_contra hzW
    have hex : ∃ j, j < N ∧ a z j ≠ a x j := by
      by_contra h
      push Not at h
      exact hzW fun i hi => h i hi
    let j := Nat.find hex
    have hjN : j < N := (Nat.find_spec hex).1
    have hjne : a z j ≠ a x j := (Nat.find_spec hex).2
    have hbelow : ∀ i < j, a z i = a x i := fun i hi => by
      by_contra hne'
      exact Nat.find_min hex hi ⟨hi.trans hjN, hne'⟩
    cases hzj : a z j with
    | true =>
      -- then `y < z`, contradicting minimality
      have hxj : a x j = false := by
        rw [hzj] at hjne
        simpa only [ne_eq, Bool.not_eq_true] using hjne.symm
      have : toLex (a y) < toLex (a z) := lex_lt_of_digit
        (fun i hi => (hyW i (hi.trans hjN)).trans (hbelow i hi).symm)
        (by rw [hyW j hjN, hxj]) hzj
      exact absurd hzy (not_le.2 this)
    | false =>
      -- then the cell of level `j + 1` of `z` produces an odd point of `S` left of `x`
      have hxj : a x j = true := by
        rw [hzj] at hjne
        simpa only [ne_eq, Bool.not_eq_false] using hjne.symm
      have hdisj : ∀ v ∈ cell a (j + 1) z, v ∉ F := by
        intro v hv hvF
        have h1 : a v j = false := (hv j (Nat.lt_succ_self j)).trans hzj
        have h2 : a v j = true := (hFW hvF j hjN).trans hxj
        rw [h1] at h2
        exact Bool.false_ne_true h2
      have hanc : ∀ i < j + 1, ∃ v ∈ cell a i z, v ∈ F := by
        intro i hi
        refine ⟨x, fun l hl => ?_, hxF⟩
        exact (hbelow l (lt_of_lt_of_le hl (Nat.le_of_lt_succ hi))).symm
      have hsat := gamma_sat_cell_of_disjoint hFc hdisj hanc
      have hoddz : ∀ i ≤ j + 1, Odd (S.filter (· ∈ cell a i z)).card := by
        intro i hi
        rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le hi) with hi' | rfl
        · have hcz : z ∈ cell a i x := fun l hl =>
            hbelow l (lt_of_lt_of_le hl (Nat.le_of_lt_succ hi'))
          rw [filter_cell_eq hcz]
          exact (mem_oddPart.1 hxS).2 i
        · rw [odd_iff_parOn_ne_zero, ← hpar _ hsat, ← odd_iff_parOn_ne_zero]
          exact (mem_oddPart.1 hzodd).2 (j + 1)
      obtain ⟨y', hy', hy'z⟩ := exists_mem_oddPart ha S hoddz
      have hlt : toLex (a y') < toLex (a x) := lex_lt_of_digit
        (fun i hi => (hy'z i (Nat.lt_succ_of_lt hi)).trans (hbelow i hi))
        ((hy'z j (Nat.lt_succ_self j)).trans hzj) hxj
      exact absurd (treeMin_le S hg hy') (not_le.2 hlt)
  -- `z` lies in `F`
  refine (hFU ?_).1
  by_contra hzF
  obtain ⟨V, hV⟩ : ∃ V, V = cell a (gammaLevel hFc z) z := ⟨_, rfl⟩
  have hlevN : N ≤ gammaLevel hFc z := by
    by_contra hlt
    push Not at hlt
    have : x ∈ cell a (gammaLevel hFc z) z := by
      apply cell_mono hlt.le z
      rw [cell_eq_of_mem hzW]
      exact mem_cell_self N x
    exact gammaLevel_spec hFc hzF x this hxF
  have hVW : V ⊆ cell a N x := fun v hv => by
    rw [hV] at hv
    rw [← cell_eq_of_mem hzW]
    exact cell_mono hlevN z hv
  have hsatV : ∀ y z', gammaSetoid a hFc z' y → (z' ∈ V ↔ y ∈ V) := by
    rw [hV, ← gamma_class_eq hFc hzF]
    exact gamma_sat_class hFc z
  have hgV : parOn V g = 0 := by
    classical
    unfold parOn
    rw [Finset.card_eq_zero.2, Nat.cast_zero]
    refine Finset.filter_false_of_mem fun q hq hqV => ?_
    have hqx := hSW q hq (hVW hqV)
    rw [hqx, hV] at hqV
    exact gammaLevel_spec hFc hzF x hqV hxF
  have := (mem_oddPart.1 hzodd).2 (gammaLevel hFc z)
  rw [odd_iff_parOn_ne_zero, ← hV, hpar V hsatV, hgV] at this
  exact this rfl

/-! ### The linear topology -/

/-- If the cells are open and `X` has a base of open tree-closed sets, the tree retraction is
continuous on the free Boolean group with the linear topology. -/
theorem continuous_treeRetraction_linTopology [TopologicalSpace X] (ha : Function.Injective a)
    (x₀ : X) (hcell : ∀ n x, IsOpen (cell a n x))
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ F, IsOpen F ∧ TreeClosed a F ∧ x ∈ F ∧ F ⊆ U) :
    Continuous[linTopology X, _] (treeRetraction a x₀) := by
  refine continuous_treeRetraction ha x₀ hcell {F | IsOpen F ∧ TreeClosed a F}
    (fun F hF => hF.2) (fun x U hU => ?_) (linTopology X) isTopologicalGroup_linTopology
    (fun F hF => ?_) ?_
  · obtain ⟨F, hFo, hFc, hxF, hFU⟩ := hbase x U hU
    exact ⟨F, ⟨hFo, hFc⟩, hxF, hFU⟩
  · refine (@IsOpen.mem_nhds _ (linTopology X) _ _
      (isOpen_linTopology_partitionSubgroup ?_) (Subgroup.one_mem _))
    intro y
    by_cases hy : y ∈ F
    · have : {v | gammaSetoid a hF.2 v y} = F := by
        ext v
        simp only [gammaSetoid_rel_iff, hy, true_and, not_true_eq_false, false_and, or_false,
            ofPred_mem_eq]
      rw [this]
      exact hF.1
    · rw [gamma_class_eq hF.2 hy]
      exact hcell _ _
  · refine (@IsOpen.mem_nhds _ (linTopology X) _ _
      (isOpen_linTopology_partitionSubgroup ?_) (Subgroup.one_mem _))
    intro y
    have : {v | (⊤ : Setoid X) v y} = univ := eq_univ_of_forall fun v => trivial
    rw [this]
    exact isOpen_univ

end TopologyByExample.Dimension

end
end
end _Consolidated_010
