/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.SetTheory.Cardinal.Continuum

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
        simpa using ((continuous_const_mul (3 : ℝ)).tendsto 0).mono_left nhdsWithin_le_nhds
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
    · simp
    rw [eventually_atTop]
    refine ⟨1, fun m (hm : 1 ≤ m) => ?_⟩
    rw [Nat.one_le_iff_ne_zero] at hm
    rcases Nat.exists_eq_succ_of_ne_zero hm with ⟨n, rfl⟩
    dsimp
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
  | zero => simp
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
