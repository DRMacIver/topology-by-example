/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Chebyshev.Basic
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.NumberTheory.Primorial
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
public import TopologyByExample.Theorems.TinyBundle037
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.TreeLike`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TreeLike/InducedMap.lean
section _Consolidated_001

/-!
# Self-maps of inverse limits induced by commuting ladders

Let `f n : X (n + 1) → X n` be the bonding maps of an inverse sequence and let
`g n : X (n + 1) → X n` be maps with `f n ∘ g (n + 1) = g n ∘ f (n + 1)`. Then
`x ↦ (g n (x (n + 1)))ₙ` is a continuous self-map of the inverse limit (`inducedMap`).

Its iterates are computed by the composite maps `iter g k n : X (n + k) → X n`
(`projection_iterate_inducedMap`), and every point satisfies `x n = iter f k n (x (n + k))`.
Hence if, for some `k > 0` and some level `n`, the composites `iter f k n` and `iter g k n` have no
coincidence point, then the `k`-th iterate of the induced map has no fixed point
(`iterate_inducedMap_ne`). In particular the induced map has no periodic point as soon as this
holds for every `k > 0` (`not_periodic_inducedMap`); for `k = 1` it is the classical criterion that
`f 0` and `g 0` have no coincidence point.

Self-maps `h n` of the coordinate spaces commuting with the bonding maps also induce a self-map
(`levelMap`), a homeomorphism when every `h n` is one (`levelHomeomorph`). It has no periodic point
as soon as, for every `k > 0`, some `h n` has no point of period `k` (`not_periodic_levelMap`).

These are the general criteria by which inverse-limit constructions, such as Minc's tree-like
continua with self-maps and homeomorphisms without periodic points, verify the absence of periodic
points; no such construction is formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]

/-- The composite `X (n + k) → X n` of `k` consecutive maps `h (n + k - 1), …, h n`. -/
def iter (h : ∀ n, C(X (n + 1), X n)) : ∀ k n, C(X (n + k), X n)
  | 0, _ => ContinuousMap.id _
  | k + 1, n => (iter h k n).comp (h (n + k))

/-- The empty composite is the identity. -/
@[simp] theorem iter_zero (h : ∀ n, C(X (n + 1), X n)) (n : ℕ) (x : X (n + 0)) :
    iter h 0 n x = x := rfl

/-- A composite of `k + 1` maps first applies the bottom map `h (n + k)`. -/
theorem iter_succ (h : ∀ n, C(X (n + 1), X n)) (k n : ℕ) (x : X (n + (k + 1))) :
    iter h (k + 1) n x = iter h k n (h (n + k) x) := rfl

variable (f : ∀ n, C(X (n + 1), X n))

/-- Every point of the limit is recovered at level `n` from level `n + k` by the composite bonding
map. -/
theorem iter_projection (k n : ℕ) (x : Limit f) :
    iter f k n (projection f (n + k) x) = projection f n x := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [iter_succ]
    change iter f k n (f (n + k) (projection f (n + k + 1) x)) = _
    rw [bonding_projection, ih]

variable (g : ∀ n, C(X (n + 1), X n))

/-- The self-map of the inverse limit induced by a ladder of maps commuting with the bonding maps.
-/
def inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) : C(Limit f, Limit f) :=
  lift f (fun n ↦ (g n).comp (projection f (n + 1))) fun n x ↦ by
    change f n (g (n + 1) (projection f (n + 2) x)) = g n (projection f (n + 1) x)
    rw [hc, bonding_projection]

variable {f g}

/-- The coordinates of the induced map. -/
@[simp] theorem projection_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (n : ℕ) (x : Limit f) :
    projection f n (inducedMap f g hc x) = g n (projection f (n + 1) x) := rfl

/-- The coordinates of the iterates of the induced map. -/
theorem projection_iterate_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (k n : ℕ) (x : Limit f) :
    projection f n ((inducedMap f g hc)^[k] x) = iter g k n (projection f (n + k) x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, iter_succ]
    rfl

/-- If the `k`-fold composites of the bonding maps and of the ladder have no coincidence point at
some level, then the `k`-th iterate of the induced map has no fixed point. -/
theorem iterate_inducedMap_ne (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    {k n : ℕ} (hk : ∀ y : X (n + k), iter f k n y ≠ iter g k n y) (x : Limit f) :
    (inducedMap f g hc)^[k] x ≠ x := by
  intro hx
  apply hk (projection f (n + k) x)
  rw [iter_projection, ← projection_iterate_inducedMap hc, hx]

/-- The classical criterion: if the first bonding map and the first map of the ladder have no
coincidence point, the induced map has no fixed point. -/
theorem inducedMap_ne (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (h0 : ∀ y : X 1, f 0 y ≠ g 0 y) (x : Limit f) : inducedMap f g hc x ≠ x :=
  iterate_inducedMap_ne (k := 1) (n := 0) hc (fun y ↦ h0 y) x

/-- If for every `k > 0` the `k`-fold composites of the bonding maps and of the ladder have no
coincidence point at some level, the induced map has no periodic point. -/
theorem not_periodic_inducedMap (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y))
    (hk : ∀ k, 0 < k → ∃ n, ∀ y : X (n + k), iter f k n y ≠ iter g k n y) (x : Limit f) (k : ℕ)
    (hk0 : 0 < k) : (inducedMap f g hc)^[k] x ≠ x := by
  obtain ⟨n, hn⟩ := hk k hk0
  exact iterate_inducedMap_ne hc hn x

/-! ### Level-preserving ladders -/

variable (f) in
/-- The self-map of the inverse limit induced by self-maps `h n` of the coordinate spaces that
commute with the bonding maps. -/
def levelMap (h : ∀ n, C(X n, X n)) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    C(Limit f, Limit f) :=
  lift f (fun n ↦ (h n).comp (projection f n)) fun n x ↦ by
    change f n (h (n + 1) (projection f (n + 1) x)) = h n (projection f n x)
    rw [hc, bonding_projection]

/-- The coordinates of the iterates of a level-preserving induced map. -/
theorem projection_iterate_levelMap (h : ∀ n, C(X n, X n))
    (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) (k n : ℕ) (x : Limit f) :
    projection f n ((levelMap f h hc)^[k] x) = (h n)^[k] (projection f n x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply, ih, Function.iterate_succ_apply]
    rfl

/-- If for every `k > 0` some coordinate map `h n` has no point of period `k`, the induced
level-preserving map has no periodic point. -/
theorem not_periodic_levelMap (h : ∀ n, C(X n, X n))
    (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y))
    (hk : ∀ k, 0 < k → ∃ n, ∀ y : X n, (h n)^[k] y ≠ y) (x : Limit f) (k : ℕ) (hk0 : 0 < k) :
    (levelMap f h hc)^[k] x ≠ x := by
  obtain ⟨n, hn⟩ := hk k hk0
  intro hx
  apply hn (projection f n x)
  rw [← projection_iterate_levelMap h hc, hx]

variable (f) in
/-- Self-homeomorphisms of the coordinate spaces commuting with the bonding maps induce a
self-homeomorphism of the inverse limit: the conjugacy homeomorphism
`homeomorphOfConjugacy` of the inverse sequence with itself. -/
def levelHomeomorph (h : ∀ n, X n ≃ₜ X n) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    Limit f ≃ₜ Limit f :=
  homeomorphOfConjugacy f f h hc

variable (f) in
/-- The induced homeomorphism agrees with the induced level-preserving map. -/
theorem coe_levelHomeomorph (h : ∀ n, X n ≃ₜ X n) (hc : ∀ n y, f n (h (n + 1) y) = h n (f n y)) :
    (levelHomeomorph f h hc : Limit f → Limit f) =
      levelMap f (fun n ↦ (h n).toContinuousMap) hc := rfl

end TopologyByExample.TreeLike

end
end _Consolidated_001

-- Source: TreeLike/PeriodicPointFree/Itinerary.lean
section _Consolidated_002

/-!
# Itinerary spaces

For a self-map `g` of a space `Z` and an observable `o : Z → K`, the itinerary of a point `z` is
the sequence `t ↦ o (g^[t] z)` in `ℕ → K`. Itineraries intertwine `g` with the shift
(`itin_comp`), and the itinerary map is continuous when `g` and `o` are (`continuous_itin`).
The itinerary space `ItinSpace g o` is the closure of the set of itineraries; it is invariant
under the shift (`shift_mapsTo`), and it is compact, Hausdorff, metrizable or totally
disconnected whenever `K` is.
On it we get the restricted shift `itinShift` and the itinerary map `itinMap : C(Z, ItinSpace g o)`
with `itinShift ∘ itinMap = itinMap ∘ g` (`itinShift_comp_itinMap`). For metrizable `K`, points
of the itinerary space are exactly the limits of sequences of itineraries
(`mem_ItinSpace_iff_seq`), and convergence is coordinatewise (`tendsto_seq_iff`); for
coordinates in a discrete space this means each coordinate is eventually constant
(`tendsto_seq_iff_eventually_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open Filter Topology

variable {Z K : Type*} [TopologicalSpace K]

/-- The itinerary of `z`: the observations `o (g^[t] z)` along the orbit of `z`. -/
def itin (g : Z → Z) (o : Z → K) (z : Z) : ℕ → K := fun t ↦ o (g^[t] z)

/-- The itinerary map is continuous when the map and the observable are. -/
theorem continuous_itin [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    Continuous (itin g o) :=
  continuous_pi fun t ↦ ho.comp (hg.iterate t)

/-- The (one-sided) shift on sequences. -/
def shiftMap : C(ℕ → K, ℕ → K) where
  toFun κ t := κ (t + 1)
  continuous_toFun := continuous_pi fun t ↦ continuous_apply (t + 1)

@[simp] lemma shiftMap_apply (κ : ℕ → K) (t : ℕ) : shiftMap κ t = κ (t + 1) := rfl

/-- Itineraries intertwine the map with the shift. -/
theorem itin_comp (g : Z → Z) (o : Z → K) (z : Z) :
    itin g o (g z) = shiftMap (itin g o z) := by
  funext t
  simp only [itin, shiftMap_apply, Function.iterate_succ_apply]

/-- The itinerary space: the closure of the set of all itineraries. -/
def ItinSpace (g : Z → Z) (o : Z → K) : Set (ℕ → K) := closure (Set.range (itin g o))

/-- Itineraries lie in the itinerary space. -/
lemma itin_mem_ItinSpace (g : Z → Z) (o : Z → K) (z : Z) : itin g o z ∈ ItinSpace g o :=
  subset_closure (Set.mem_range_self z)

/-- The itinerary space is closed. -/
lemma isClosed_ItinSpace (g : Z → Z) (o : Z → K) : IsClosed (ItinSpace g o) :=
  isClosed_closure

/-- The shift maps the itinerary space into itself. -/
theorem shift_mapsTo (g : Z → Z) (o : Z → K) :
    Set.MapsTo shiftMap (ItinSpace g o) (ItinSpace g o) := by
  refine Set.MapsTo.closure ?_ shiftMap.continuous
  rintro _ ⟨z, rfl⟩
  rw [← itin_comp]
  exact Set.mem_range_self _

/-- The shift restricted to the itinerary space. -/
def itinShift (g : Z → Z) (o : Z → K) : C(ItinSpace g o, ItinSpace g o) where
  toFun κ := ⟨shiftMap κ.val, shift_mapsTo g o κ.property⟩
  continuous_toFun := (shiftMap.continuous.comp continuous_subtypeVal).subtype_mk _

@[simp] lemma itinShift_val (g : Z → Z) (o : Z → K) (κ : ItinSpace g o) :
    (itinShift g o κ).val = shiftMap κ.val := rfl

/-- The itinerary map, into the itinerary space. -/
def itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    C(Z, ItinSpace g o) where
  toFun z := ⟨itin g o z, itin_mem_ItinSpace g o z⟩
  continuous_toFun := (continuous_itin hg ho).subtype_mk _

@[simp] lemma itinMap_val [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o)
    (z : Z) : (itinMap hg ho z).val = itin g o z := rfl

/-- The restricted shift and the itinerary map intertwine `g`. -/
theorem itinShift_comp_itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o)
    (z : Z) : itinShift g o (itinMap hg ho z) = itinMap hg ho (g z) :=
  Subtype.ext (itin_comp g o z).symm

/-- The itinerary map has dense range. -/
lemma denseRange_itinMap [TopologicalSpace Z] {g : Z → Z} {o : Z → K}
    (hg : Continuous g) (ho : Continuous o) :
    DenseRange (itinMap hg ho) := by
  rw [DenseRange, Subtype.dense_iff, ← Set.range_comp]
  exact subset_rfl

instance [CompactSpace K] (g : Z → Z) (o : Z → K) : CompactSpace (ItinSpace g o) :=
  isCompact_iff_compactSpace.mp (isClosed_ItinSpace g o).isCompact

instance [T2Space K] (g : Z → Z) (o : Z → K) : T2Space (ItinSpace g o) := inferInstance

/-- A countable power of a metrizable space is metrizable. -/
theorem metrizableSpace_nat_pi [TopologicalSpace.MetrizableSpace K] :
    TopologicalSpace.MetrizableSpace (ℕ → K) := by
  let := TopologicalSpace.metrizableSpaceMetric K
  let := PiCountable.metricSpace (F := fun _ : ℕ ↦ K)
  infer_instance

instance [TopologicalSpace.MetrizableSpace K] (g : Z → Z) (o : Z → K) :
    TopologicalSpace.MetrizableSpace (ItinSpace g o) :=
  have := metrizableSpace_nat_pi (K := K)
  inferInstance

/-- Convergence of sequences of sequences is coordinatewise. -/
theorem tendsto_seq_iff {ι : Type*} {l : Filter ι} {κs : ι → ℕ → K} {κ : ℕ → K} :
    Tendsto κs l (𝓝 κ) ↔ ∀ t, Tendsto (fun i ↦ κs i t) l (𝓝 (κ t)) :=
  tendsto_pi_nhds

/-- In a discrete coordinate space, convergence means each coordinate is eventually constant. -/
theorem tendsto_seq_iff_eventually_eq [DiscreteTopology K] {ι : Type*} {l : Filter ι}
    {κs : ι → ℕ → K} {κ : ℕ → K} :
    Tendsto κs l (𝓝 κ) ↔ ∀ t, ∀ᶠ i in l, κs i t = κ t := by
  simp only [tendsto_pi_nhds, nhds_discrete, tendsto_pure]

instance [TotallyDisconnectedSpace K] (g : Z → Z) (o : Z → K) :
    TotallyDisconnectedSpace (ItinSpace g o) := inferInstance

/-- Convergence in `Bool` means eventual equality. -/
theorem tendsto_bool_iff {ι : Type*} {l : Filter ι} {f : ι → Bool} {b : Bool} :
    Tendsto f l (𝓝 b) ↔ ∀ᶠ i in l, f i = b := by
  simp only [nhds_discrete, tendsto_pure]

/-- If sequences with values in `E × Bool` converge, then each `Bool` coordinate is eventually
equal to that of the limit. -/
theorem eventually_snd_eq_of_tendsto {E : Type*} [TopologicalSpace E] {ι : Type*}
    {l : Filter ι} {κs : ι → ℕ → E × Bool} {κ : ℕ → E × Bool} (h : Tendsto κs l (𝓝 κ))
    (t : ℕ) : ∀ᶠ i in l, (κs i t).snd = (κ t).snd :=
  tendsto_bool_iff.mp ((continuous_snd.tendsto _).comp (tendsto_pi_nhds.mp h t))

/-- For metrizable `K`, the points of the itinerary space are the limits of sequences of
itineraries. -/
theorem mem_ItinSpace_iff_seq [TopologicalSpace.MetrizableSpace K] {g : Z → Z} {o : Z → K}
    {κ : ℕ → K} :
    κ ∈ ItinSpace g o ↔ ∃ z : ℕ → Z, Tendsto (fun i ↦ itin g o (z i)) atTop (𝓝 κ) := by
  rw [ItinSpace, mem_closure_iff_seq_limit]
  constructor
  · rintro ⟨x, hx, hlim⟩
    choose z hz using hx
    exact ⟨z, by simpa only [hz] using hlim⟩
  · rintro ⟨z, hz⟩
    exact ⟨_, fun i ↦ Set.mem_range_self (z i), hz⟩

end TopologyByExample.TreeLike.PeriodicPointFree

end
end _Consolidated_002

-- Source: TreeLike/PeriodicPointFree/Mechanical.lean
section _Consolidated_003

/-!
# Mechanical words and a frequency obstruction to periodicity

For a sequence of bits `b : ℕ → Bool`, `windowSum b j L` counts the ones among
`b j, …, b (j + L - 1)`. A sequence whose window sums from `0` of every length `L` lie in
`{⌊L α⌋, ⌊L α⌋ + 1}`, with `α` irrational, is not eventually-from-the-start periodic: a
`k`-periodic sequence with `c` ones per period has window sum `M c` at length `M k`, and
`|M c - M k α| ≤ 1` for every `M` forces `α = c / k` (`not_periodic_of_windowSum`).

The mechanical bits `mech x α t`, which record whether `⌊x + t α⌋` jumps between `t` and `t + 1`,
have telescoping window sums `⌊x + (j + L) α⌋ - ⌊x + j α⌋` (`windowSum_mech`), which lie in the
two-value set above (`windowSum_mech_mem`). The window-sum condition passes to pointwise limits
when the slopes converge to an irrational number (`windowSum_limit`). Finally, the bits read off
a phase that runs modulo `c` with rational slope `a / c` are again mechanical bits (`mech_mod`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.PeriodicPointFree

open Filter Topology

/-- The number of ones among `b j, …, b (j + L - 1)`. -/
def windowSum (b : ℕ → Bool) (j L : ℕ) : ℕ :=
  ∑ t ∈ Finset.range L, (b (j + t)).toNat

/-- The empty window has no ones. -/
@[simp] lemma windowSum_zero (b : ℕ → Bool) (j : ℕ) : windowSum b j 0 = 0 := by
  simp only [windowSum, Finset.range_zero, Finset.sum_empty]

/-- Extending a window by one bit. -/
lemma windowSum_succ (b : ℕ → Bool) (j L : ℕ) :
    windowSum b j (L + 1) = windowSum b j L + (b (j + L)).toNat := by
  simp [windowSum, Finset.sum_range_succ]

/-- Concatenating two adjacent windows. -/
lemma windowSum_add (b : ℕ → Bool) (j L L' : ℕ) :
    windowSum b j (L + L') = windowSum b j L + windowSum b (j + L) L' := by
  simp [windowSum, Finset.sum_range_add, add_assoc]

/-- Window sums only depend on the bits inside the window. -/
lemma windowSum_congr {b b' : ℕ → Bool} {j L : ℕ} (h : ∀ t < L, b (j + t) = b' (j + t)) :
    windowSum b j L = windowSum b' j L :=
  Finset.sum_congr rfl fun t ht ↦ by rw [h t (Finset.mem_range.mp ht)]

/-- For a `k`-periodic sequence, `M` periods contain `M` times the ones of one period. -/
lemma windowSum_mul_of_periodic {b : ℕ → Bool} {k : ℕ} (hb : ∀ t, b (t + k) = b t) (M : ℕ) :
    windowSum b 0 (M * k) = M * windowSum b 0 k := by
  have hper : ∀ m t, b (m * k + t) = b t := by
    intro m
    induction m with
    | zero => simp only [zero_mul, zero_add, implies_true]
    | succ m ih => intro t; rw [show (m + 1) * k + t = (m * k + t) + k by ring, hb, ih]
  induction M with
  | zero => simp only [zero_mul, windowSum_zero]
  | succ M ih =>
    have : windowSum b (M * k) k = windowSum b 0 k :=
      Finset.sum_congr rfl fun t _ ↦ by rw [hper, zero_add]
    rw [show (M + 1) * k = M * k + k by ring, windowSum_add, ih, zero_add, this]
    ring

/-- **Frequency obstruction.** If every window sum from `0` of length `L` is `⌊L α⌋` or
`⌊L α⌋ + 1`, with `α` irrational, then the sequence is not periodic. -/
theorem not_periodic_of_windowSum {α : ℝ} (hα : Irrational α) (b : ℕ → Bool)
    (hb : ∀ L : ℕ, (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ ∨
      (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ + 1) :
    ∀ k, 0 < k → ¬ ∀ t, b (t + k) = b t := by
  intro k hk hper
  set c : ℕ := windowSum b 0 k
  set δ : ℝ := c - k * α
  have hbound : ∀ M : ℕ, |(M : ℝ) * δ| ≤ 1 := by
    intro M
    have hM := hb (M * k)
    rw [windowSum_mul_of_periodic hper M] at hM
    have h1 := Int.floor_le ((((M * k : ℕ) : ℝ)) * α)
    have h2 := Int.lt_floor_add_one ((((M * k : ℕ) : ℝ)) * α)
    have hc : ((((M * windowSum b 0 k : ℕ) : ℤ)) : ℝ) = M * c := by push_cast; rfl
    rw [abs_le]
    rcases hM with hM | hM
    · have := congrArg (fun z : ℤ ↦ (z : ℝ)) hM
      simp only [hc] at this
      push_cast at this h1 h2
      constructor <;> nlinarith
    · have := congrArg (fun z : ℤ ↦ (z : ℝ)) hM
      simp only [hc] at this
      push_cast at this h1 h2
      constructor <;> nlinarith
  have hδ : δ = 0 := by
    by_contra hne
    obtain ⟨M, hM⟩ := exists_nat_gt (1 / |δ|)
    have := hbound M
    rw [abs_mul, Nat.abs_cast] at this
    have hpos : 0 < |δ| := abs_pos.mpr hne
    rw [div_lt_iff₀ hpos] at hM
    linarith
  apply hα
  refine ⟨(c : ℚ) / k, ?_⟩
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  push_cast
  field_simp
  linarith

/-- For real numbers `y`, `z`, the jump `⌊y + z⌋ - ⌊y⌋` is `⌊z⌋` or `⌊z⌋ + 1`. -/
lemma floor_add_sub_floor_mem (y z : ℝ) :
    ⌊y + z⌋ - ⌊y⌋ = ⌊z⌋ ∨ ⌊y + z⌋ - ⌊y⌋ = ⌊z⌋ + 1 := by
  have h1 := Int.le_floor_add y z
  have h2 := Int.le_floor_add_floor y z
  omega

/-- The mechanical bit at time `t`: whether `⌊x + t α⌋` jumps between `t` and `t + 1`. -/
noncomputable def mech (x α : ℝ) (t : ℕ) : Bool :=
  decide (⌊x + ((t : ℝ) + 1) * α⌋ ≠ ⌊x + (t : ℝ) * α⌋)

/-- For `0 ≤ α ≤ 1`, the jump of `⌊x + t α⌋` between `t` and `t + 1` is the mechanical bit. -/
lemma mech_toNat {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (t : ℕ) :
    ((mech x α t).toNat : ℤ) = ⌊x + ((t : ℝ) + 1) * α⌋ - ⌊x + (t : ℝ) * α⌋ := by
  have hle : ⌊x + (t : ℝ) * α⌋ ≤ ⌊x + ((t : ℝ) + 1) * α⌋ :=
    Int.floor_le_floor (by nlinarith)
  have hle' : ⌊x + ((t : ℝ) + 1) * α⌋ ≤ ⌊x + (t : ℝ) * α⌋ + 1 := by
    rw [← Int.floor_add_one]; exact Int.floor_le_floor (by nlinarith)
  unfold mech
  by_cases h : ⌊x + ((t : ℝ) + 1) * α⌋ = ⌊x + (t : ℝ) * α⌋
  · simp only [h, ne_eq, not_true_eq_false, decide_false, Bool.toNat_false, CharP.cast_eq_zero,
      sub_self]
  · simp only [ne_eq, h, not_false_eq_true, decide_true, Bool.toNat_true, Nat.cast_one]
    omega

/-- **Telescoping.** The window sums of mechanical bits are differences of floors. -/
theorem windowSum_mech {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (j L : ℕ) :
    (windowSum (mech x α) j L : ℤ) =
      ⌊x + ((j + L : ℕ) : ℝ) * α⌋ - ⌊x + (j : ℝ) * α⌋ := by
  induction L with
  | zero => simp only [windowSum_zero, CharP.cast_eq_zero, add_zero, sub_self]
  | succ L ih =>
    rw [windowSum_succ, Nat.cast_add, ih, mech_toNat hα0 hα1]
    push_cast
    ring_nf

/-- The window sums of mechanical bits of slope `α` take the two values `⌊L α⌋`, `⌊L α⌋ + 1`. -/
theorem windowSum_mech_mem {x α : ℝ} (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (j L : ℕ) :
    (windowSum (mech x α) j L : ℤ) = ⌊(L : ℝ) * α⌋ ∨
      (windowSum (mech x α) j L : ℤ) = ⌊(L : ℝ) * α⌋ + 1 := by
  rw [windowSum_mech hα0 hα1]
  have := floor_add_sub_floor_mem (x + (j : ℝ) * α) ((L : ℝ) * α)
  rwa [show x + (j : ℝ) * α + (L : ℝ) * α = x + ((j + L : ℕ) : ℝ) * α by push_cast; ring]
    at this

/-- If `L α` is not an integer and `a i → α`, then eventually `⌊L a i⌋ = ⌊L α⌋`. -/
lemma eventually_floor_eq {ι : Type*} {l : Filter ι} {a : ι → ℝ} {α : ℝ}
    (ha : Tendsto a l (𝓝 α)) (hα : Irrational α) (L : ℕ) :
    ∀ᶠ i in l, ⌊(L : ℝ) * a i⌋ = ⌊(L : ℝ) * α⌋ := by
  rcases Nat.eq_zero_or_pos L with rfl | hL
  · simp only [CharP.cast_eq_zero, zero_mul, Int.floor_zero, eventually_true]
  have hirr : Irrational ((L : ℝ) * α) := hα.natCast_mul hL.ne'
  have hlo : (⌊(L : ℝ) * α⌋ : ℝ) < (L : ℝ) * α :=
    lt_of_le_of_ne (Int.floor_le _) (hirr.ne_int _).symm
  have hhi : (L : ℝ) * α < ⌊(L : ℝ) * α⌋ + 1 := Int.lt_floor_add_one _
  have hT : Tendsto (fun i ↦ (L : ℝ) * a i) l (𝓝 ((L : ℝ) * α)) := ha.const_mul _
  filter_upwards [hT (Ioo_mem_nhds hlo hhi)] with i hi
  rw [Int.floor_eq_iff]
  exact ⟨hi.1.le, hi.2⟩

/-- **Limit stability.** If bit sequences `bs i` converge coordinatewise to `b` (each coordinate
eventually constant) and each `bs i` has window sums from `0` in `{⌊L a i⌋, ⌊L a i⌋ + 1}`, where
the slopes `a i` converge to an irrational `α`, then `b` has window sums in
`{⌊L α⌋, ⌊L α⌋ + 1}`. -/
theorem windowSum_limit {ι : Type*} {l : Filter ι} [l.NeBot] {bs : ι → ℕ → Bool}
    {b : ℕ → Bool} {a : ι → ℝ} {α : ℝ} (hα : Irrational α) (ha : Tendsto a l (𝓝 α))
    (hconv : ∀ t, ∀ᶠ i in l, bs i t = b t)
    (hbs : ∀ i L, (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * a i⌋ ∨
      (windowSum (bs i) 0 L : ℤ) = ⌊(L : ℝ) * a i⌋ + 1) (L : ℕ) :
    (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ ∨ (windowSum b 0 L : ℤ) = ⌊(L : ℝ) * α⌋ + 1 := by
  have hwin : ∀ᶠ i in l, windowSum (bs i) 0 L = windowSum b 0 L := by
    have : ∀ᶠ i in l, ∀ t ∈ Finset.range L, bs i t = b t :=
      (Finset.eventually_all (Finset.range L)).mpr fun t _ ↦ hconv t
    filter_upwards [this] with i hi
    exact windowSum_congr fun t ht ↦ by simpa only [zero_add] using hi t (Finset.mem_range.mpr ht)
  obtain ⟨i, hi1, hi2⟩ := (hwin.and (eventually_floor_eq ha hα L)).exists
  rw [← hi1, ← hi2]
  exact hbs i L

/-- **Rational phases.** For integers `a`, `c` with `0 < c`, the floor jumps
`⌊(φ + 1) a / c⌋ - ⌊φ a / c⌋` read at the phase `φ = (φ₀ + t) mod c` coincide with those of the
line `x + t (a / c)` with `x = φ₀ a / c`. -/
theorem floor_jump_mod (a c φ₀ : ℤ) (hc : 0 < c) (t : ℕ) :
    ⌊((((φ₀ + t) % c : ℤ) : ℝ) + 1) * a / c⌋ - ⌊(((φ₀ + t) % c : ℤ) : ℝ) * a / c⌋ =
      ⌊(φ₀ : ℝ) * a / c + ((t : ℝ) + 1) * (a / c)⌋ -
        ⌊(φ₀ : ℝ) * a / c + (t : ℝ) * (a / c)⌋ := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc.ne'
  set m : ℤ := φ₀ + t
  have hm : ((m % c : ℤ) : ℝ) + c * ((m / c : ℤ) : ℝ) = (m : ℝ) := by
    exact_mod_cast Int.emod_add_mul_ediv m c
  have e1 : (φ₀ : ℝ) * a / c + ((t : ℝ) + 1) * (a / c) =
      ((((m % c : ℤ) : ℝ) + 1) * a / c) + (((m / c) * a : ℤ) : ℝ) := by
    have : (m : ℝ) = φ₀ + t := by simp only [Int.cast_add, Int.cast_natCast, m]
    push_cast
    field_simp
    linear_combination (-(a : ℝ)) * hm - (a : ℝ) * this
  have e2 : (φ₀ : ℝ) * a / c + (t : ℝ) * (a / c) =
      ((((m % c : ℤ) : ℝ)) * a / c) + (((m / c) * a : ℤ) : ℝ) := by
    have : (m : ℝ) = φ₀ + t := by simp only [Int.cast_add, Int.cast_natCast, m]
    push_cast
    field_simp
    linear_combination (-(a : ℝ)) * hm - (a : ℝ) * this
  rw [e1, e2, Int.floor_add_intCast, Int.floor_add_intCast]
  ring

/-- **Rational phases, as bits.** The bit "the floor of `φ a / c` jumps at the phase
`φ = (φ₀ + t) mod c`" is the mechanical bit `mech (φ₀ a / c) (a / c) t`. -/
theorem mech_mod (a c φ₀ : ℤ) (hc : 0 < c) (t : ℕ) :
    decide (⌊((((φ₀ + t) % c : ℤ) : ℝ) + 1) * a / c⌋ ≠
        ⌊(((φ₀ + t) % c : ℤ) : ℝ) * a / c⌋) =
      mech ((φ₀ : ℝ) * a / c) ((a : ℝ) / c) t := by
  have h := floor_jump_mod a c φ₀ hc t
  unfold mech
  congr 1
  apply propext
  constructor <;> intro hne heq <;> apply hne <;> omega

end TopologyByExample.TreeLike.PeriodicPointFree

end
end _Consolidated_003

-- Source: TreeLike/SmallDisplacement/StairDef.lean
section _Consolidated_004

/-!
# Staircases

For a point `c` and a set `C` of a type `T`, `stair c C n` is the set of tuples
`v : Fin (n + 1) → T` for which some index `k` has `v j = c` for every `j < k` and `v j ∈ C` for
every `j > k`; the coordinate `v k` itself is arbitrary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.TreeLike.SmallDisplacement

/-- The staircase of `c` and `C` in `T ^ (n + 1)`: tuples equal to `c` before some index `k`
and lying in `C` after it. -/
def stair {T : Type*} (c : T) (C : Set T) (n : ℕ) : Set (Fin (n + 1) → T) :=
  {v | ∃ k : Fin (n + 1), (∀ j, j < k → v j = c) ∧ ∀ j, k < j → v j ∈ C}

end TopologyByExample.TreeLike.SmallDisplacement

end
end _Consolidated_004

-- Source: TreeLike/TreeCover.lean
section _Consolidated_005

/-!
# Tree covers and tree-like refinement

A *tree cover* of a space is a finite family of nonempty open sets covering it, no three of which
(with distinct indices) meet, together with a tree on the index set whose edges are exactly the
pairs of distinct indices whose sets meet. In other words, the nerve of the cover is the tree.

`HasTreeRefinements X` says that every finite open cover of `X` is refined by a finite open cover
whose nerve is a tree, written out with covers indexed by `Fin m`: no triple intersections, the
nerve is connected (every two indices are joined by a chain of meeting sets), and it has exactly
`m - 1` edges. The main result, `hasTreeRefinements_of_treeCovers`, reduces this to producing a tree
cover (over any finite index type) refining each finite open cover. Tree covers pull back along
continuous surjections (`IsTreeCover.preimage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {X : Type*} [TopologicalSpace X]

/-- Every finite open cover of `X` has a finite open refinement indexed by `Fin m` (`m > 0`) whose
nerve is a tree: no three distinct members meet, any two indices are joined by a chain of meeting
members, and exactly `m - 1` pairs of distinct indices meet. -/
def HasTreeRefinements (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
      (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
      (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
        p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
        ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
      {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- A finite family `U` of nonempty open sets covering `X` whose nerve is the tree `G`: distinct
indices are adjacent in `G` exactly when their sets meet, and no three distinct sets meet. -/
structure IsTreeCover {ι : Type*} (G : SimpleGraph ι) (U : ι → Set X) : Prop where
  /-- The index graph is a tree. -/
  isTree : G.IsTree
  /-- The members are open. -/
  isOpen : ∀ i, IsOpen (U i)
  /-- The members are nonempty. -/
  nonempty : ∀ i, (U i).Nonempty
  /-- The members cover the space. -/
  iUnion_eq : ⋃ i, U i = univ
  /-- Distinct indices are adjacent exactly when their members meet. -/
  adj_iff : ∀ i j, i ≠ j → (G.Adj i j ↔ (U i ∩ U j).Nonempty)
  /-- No three distinct members meet. -/
  inter_inter_eq_empty : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → U i ∩ U j ∩ U k = ∅

namespace IsTreeCover

variable {ι : Type*} {G : SimpleGraph ι} {U : ι → Set X}

/-- Reindexing a tree cover along a bijection of index types. -/
theorem comap_equiv {κ : Type*} (h : IsTreeCover G U) (e : κ ≃ ι) :
    IsTreeCover (G.comap e) (U ∘ e) where
  isTree := (SimpleGraph.Iso.comap e G).isTree_iff.mpr h.isTree
  isOpen i := h.isOpen (e i)
  nonempty i := h.nonempty (e i)
  iUnion_eq := by
    rw [← h.iUnion_eq]
    exact e.surjective.iUnion_comp U
  adj_iff i j hij := h.adj_iff (e i) (e j) (e.injective.ne hij)
  inter_inter_eq_empty i j k hij hjk hik :=
    h.inter_inter_eq_empty _ _ _ (e.injective.ne hij) (e.injective.ne hjk) (e.injective.ne hik)

/-- A tree cover pulls back to a tree cover along a continuous surjection. -/
theorem preimage {Y : Type*} [TopologicalSpace Y] (h : IsTreeCover G U) {p : Y → X}
    (hp : Continuous p) (hs : Function.Surjective p) :
    IsTreeCover G (fun i ↦ p ⁻¹' U i) where
  isTree := h.isTree
  isOpen i := hp.isOpen_preimage _ (h.isOpen i)
  nonempty i := (h.nonempty i).preimage hs
  iUnion_eq := by rw [← preimage_iUnion, h.iUnion_eq, preimage_univ]
  adj_iff i j hij := by
    rw [h.adj_iff i j hij, ← preimage_inter]
    exact ⟨fun hn ↦ hn.preimage hs, fun ⟨y, hy⟩ ↦ ⟨p y, hy⟩⟩
  inter_inter_eq_empty i j k hij hjk hik := by
    simp only [← preimage_inter, h.inter_inter_eq_empty i j k hij hjk hik, preimage_empty]

/-- A walk in the index graph gives a chain of consecutively meeting members. -/
theorem exists_chain (h : IsTreeCover G U) {a b : ι} (w : G.Walk a b) :
    ∃ (l : ℕ) (p : Fin (l + 1) → ι), p 0 = a ∧ p (Fin.last l) = b ∧
      ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty := by
  induction w with
  | nil => exact ⟨0, fun _ ↦ _, rfl, rfl, fun r ↦ r.elim0⟩
  | @cons u v c hadj w ih =>
    obtain ⟨l, p, hp0, hpl, hp⟩ := ih
    refine ⟨l + 1, Fin.cons u p, rfl, by simpa only [Fin.cons_last] using hpl, fun r ↦ ?_⟩
    refine Fin.cases ?_ (fun r ↦ ?_) r
    · simp only [Fin.castSucc_zero, Fin.cons_zero, Fin.succ_zero_eq_one, Fin.cons_one]
      rw [hp0]
      exact (h.adj_iff u v hadj.ne).mp hadj
    · simpa only [Fin.castSucc_succ, Fin.cons_succ] using hp r

end IsTreeCover

/-- Every finite open cover of `X` is refined by a tree cover over some finite index type. -/
def HasTreeCovers (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (ι : Type) (_ : Fintype ι) (G : SimpleGraph ι) (U : ι → Set X),
      IsTreeCover G U ∧ ∀ j, ∃ i, U j ⊆ W i

/-- If every finite open cover of `X` is refined by a tree cover (over some finite index type),
then `X` has tree refinements in the sense of `HasTreeRefinements`. -/
theorem hasTreeRefinements_of_treeCovers [Nonempty X] (h : HasTreeCovers X) :
    HasTreeRefinements X := by
  classical
  intro k W hWo hWc
  obtain ⟨ι, _, G₀, U₀, hT₀, hR₀⟩ := h k W hWo hWc
  set m := Fintype.card ι
  let e : Fin m ≃ ι := (Fintype.equivFin ι).symm
  set G := G₀.comap e
  set U := U₀ ∘ e
  have hT : IsTreeCover G U := hT₀.comap_equiv e
  have hm : 0 < m := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have hx : x ∈ ⋃ i, U₀ i := by rw [hT₀.iUnion_eq]; trivial
    obtain ⟨i, -⟩ := mem_iUnion.mp hx
    exact Fintype.card_pos_iff.mpr ⟨i⟩
  refine ⟨m, U, hm, fun j ↦ ⟨hT.isOpen j, hT.nonempty j, hR₀ (e j)⟩, hT.iUnion_eq,
    hT.inter_inter_eq_empty, fun a b ↦ ?_, ?_⟩
  · obtain ⟨w⟩ := hT.isTree.connected.preconnected a b
    obtain ⟨l, p, hp0, hpl, hp⟩ := hT.exists_chain w
    exact ⟨l, p, hp0, hpl, hp⟩
  · -- count the meeting pairs through the edge set of the tree
    have hcard := hT.isTree.card_edgeFinset
    rw [Fintype.card_fin] at hcard
    have key : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard =
        G.edgeFinset.card := by
      rw [← Set.ncard_coe_finset, SimpleGraph.coe_edgeFinset]
      refine Set.ncard_congr (fun e _ ↦ s(e.1, e.2)) ?_ ?_ ?_
      · rintro ⟨a, b⟩ ⟨hab, hn⟩
        exact (hT.adj_iff a b hab.ne).mpr hn
      · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨hab, -⟩ ⟨hcd, -⟩ hs
        rcases Sym2.eq_iff.mp hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rfl
        · exact absurd (hab.trans hcd) (lt_irrefl _)
      · intro s hs
        induction s using Sym2.ind with
        | _ a b =>
          have hadj : G.Adj a b := hs
          rcases lt_or_gt_of_ne hadj.ne with hab | hba
          · exact ⟨(a, b), ⟨hab, (hT.adj_iff a b hadj.ne).mp hadj⟩, rfl⟩
          · refine ⟨(b, a), ⟨hba, (hT.adj_iff b a hadj.symm.ne).mp hadj.symm⟩, Sym2.eq_swap⟩
    rw [key]
    omega

end TopologyByExample.TreeLike

end
end _Consolidated_005

-- Source: TreeLike/LevelCoincidence.lean
section _Consolidated_006

/-!
# Fixed points of iterates of induced maps and coincidences at every level

Let `f` be an inverse sequence of nonempty compact Hausdorff spaces with surjective bonding maps
and `g` a ladder commuting with it, inducing the self-map `inducedMap f g hc` of the limit. This
file proves the converse of `iterate_inducedMap_ne`: the `k`-th iterate of the induced map has a
fixed point if and only if, at every level `n`, the `k`-fold composites `iter f k n` and
`iter g k n` have a coincidence point (`exists_iterate_inducedMap_eq_iff`).

For the nontrivial direction, the points of the limit whose image under the `k`-th iterate agrees
with them in coordinate `n` form a decreasing sequence of closed sets, each nonempty because the
coordinate projections are surjective, so they have a common point by compactness, and that point
is fixed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable {f g : ∀ n, C(X (n + 1), X n)}

/-- The points of the limit whose image under the `k`-th iterate of the induced map agrees with them
in coordinate `n`. -/
def agreeSet (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k n : ℕ) : Set (Limit f) :=
  {x | projection f n ((inducedMap f g hc)^[k] x) = projection f n x}

/-- Agreement in a coordinate implies agreement in every earlier coordinate. -/
theorem agreeSet_antitone (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k : ℕ) :
    Antitone (agreeSet hc k) := by
  refine antitone_nat_of_succ_le fun n x hx ↦ ?_
  change projection f n _ = projection f n x
  rw [← bonding_projection, ← bonding_projection f n x]
  exact congrArg (f n) hx

/-- The agreement sets are closed. -/
theorem isClosed_agreeSet [∀ n, T2Space (X n)]
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k n : ℕ) :
    IsClosed (agreeSet hc k n) :=
  isClosed_eq ((projection f n).continuous.comp ((inducedMap f g hc).continuous.iterate k))
    (projection f n).continuous

/-- For nonempty compact Hausdorff coordinate spaces with surjective bonding maps, the `k`-th
iterate of an induced map has a fixed point if and only if `iter f k n` and `iter g k n` have a
coincidence point at every level `n`. -/
theorem exists_iterate_inducedMap_eq_iff [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (hc : ∀ n y, f n (g (n + 1) y) = g n (f (n + 1) y)) (k : ℕ) :
    (∃ x, (inducedMap f g hc)^[k] x = x) ↔
      ∀ n, ∃ y : X (n + k), iter f k n y = iter g k n y := by
  constructor
  · rintro ⟨x, hx⟩ n
    refine ⟨projection f (n + k) x, ?_⟩
    rw [iter_projection, ← projection_iterate_inducedMap hc, hx]
  · intro h
    have hne (n : ℕ) : (agreeSet hc k n).Nonempty := by
      obtain ⟨y, hy⟩ := h n
      obtain ⟨x, rfl⟩ := surjective_projection f hsurj (n + k) y
      refine ⟨x, ?_⟩
      change projection f n _ = projection f n x
      rw [projection_iterate_inducedMap hc, ← hy, iter_projection]
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (agreeSet hc k) (agreeSet_antitone hc k).directed_ge hne
      (fun n ↦ (isClosed_agreeSet hc k n).isCompact) (isClosed_agreeSet hc k)
    refine ⟨x, Subtype.ext (funext fun n ↦ ?_)⟩
    exact mem_iInter.mp hx n

end TopologyByExample.TreeLike

end
end _Consolidated_006

-- Source: TreeLike/PeriodicPointFree/Defs.lean
section _Consolidated_007

/-!
# The base continuum: an inverse limit of folds of varying degree

The fold `fold : ℝ → ℝ` is the even `2`-periodic function equal to `|y|` on `[-1, 1]`, written as
`arccos (cos (π y)) / π`. For `n : ℕ`, `gfold n` is the self-map `s ↦ fold (n s)` of the unit
interval; these maps compose multiplicatively (`gfold_comp`), by the Chebyshev identity
`cos (n θ) = T_n (cos θ)`.

The base continuum `Base` is the inverse limit of copies of the unit interval with bonding maps
`gfold (deg i)`, where `deg i` is the primorial of `i + 3` (an even number whose odd part is
squarefree and contains every odd prime up to `i + 3`). The fold `gfold 2` commutes with every
bonding map and induces the self-map `gmap` of `Base`; `e` is the constant thread `0`.

This is the base of the construction, in the style of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), §2 (read
directly), where a fixed degree is used. The varying degrees are the agents' own choice.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- The even `2`-periodic fold, equal to `|y|` on `[-1, 1]`. -/
def fold (y : ℝ) : ℝ := arccos (cos (π * y)) / π

/-- The fold is continuous. -/
theorem continuous_fold : Continuous fold := by
  unfold fold
  fun_prop

/-- The fold takes values in the unit interval. -/
theorem fold_mem_unitInterval (y : ℝ) : fold y ∈ unitInterval := by
  constructor
  · exact div_nonneg (arccos_nonneg _) pi_pos.le
  · rw [fold, div_le_one pi_pos]
    exact arccos_le_pi _

/-- The defining identity of the fold: `cos (π fold y) = cos (π y)`. -/
theorem cos_pi_mul_fold (y : ℝ) : cos (π * fold y) = cos (π * y) := by
  rw [fold, mul_div_cancel₀ _ pi_pos.ne', cos_arccos (neg_one_le_cos _) (cos_le_one _)]

/-- A value of the fold is determined by `cos (π ·)` of its argument. -/
theorem fold_eq_of_cos_eq {y z : ℝ} (h : cos (π * y) = cos (π * z)) : fold y = fold z := by
  rw [fold, fold, h]

/-- The fold of `n` times a fold is the fold of `n` times the argument. -/
theorem fold_natCast_mul_fold (n : ℕ) (y : ℝ) : fold (n * fold y) = fold (n * y) := by
  apply fold_eq_of_cos_eq
  have h1 := Polynomial.Chebyshev.T_real_cos (π * fold y) (n : ℤ)
  have h2 := Polynomial.Chebyshev.T_real_cos (π * y) (n : ℤ)
  rw [cos_pi_mul_fold] at h1
  push_cast at h1 h2
  rw [show π * (n * fold y) = n * (π * fold y) by ring,
    show π * (n * y) = n * (π * y) by ring, ← h1, ← h2]

/-- The fold of degree `n` on the unit interval: `s ↦ fold (n s)`. -/
def gfold (n : ℕ) : C(unitInterval, unitInterval) where
  toFun s := ⟨fold (n * s), fold_mem_unitInterval _⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_fold.comp (continuous_const.mul continuous_subtypeVal)

@[simp] theorem coe_gfold (n : ℕ) (s : unitInterval) : (gfold n s : ℝ) = fold (n * s) := rfl

/-- Folds compose multiplicatively. -/
theorem gfold_comp (m n : ℕ) (s : unitInterval) : gfold m (gfold n s) = gfold (m * n) s := by
  apply Subtype.ext
  simp only [coe_gfold]
  rw [fold_natCast_mul_fold, Nat.cast_mul, mul_assoc]

/-- Folds commute. -/
theorem gfold_comm (m n : ℕ) (s : unitInterval) : gfold m (gfold n s) = gfold n (gfold m s) := by
  rw [gfold_comp, gfold_comp, mul_comm]

/-- The fold is the identity on the unit interval. -/
theorem fold_of_mem {s : ℝ} (hs : s ∈ unitInterval) : fold s = s := by
  rw [fold, arccos_cos (mul_nonneg pi_pos.le hs.1) (by nlinarith [pi_pos, hs.2]),
    mul_div_cancel_left₀ _ pi_pos.ne']

/-- The degree of the `i`-th bonding map: the primorial of `i + 3`. -/
def deg (i : ℕ) : ℕ := primorial (i + 3)

/-- The total degree `N i = deg 0 * ⋯ * deg (i - 1)` of the composite bond from level `i` to
level `0`. -/
def N : ℕ → ℕ
  | 0 => 1
  | i + 1 => N i * deg i

/-- The degree of the composite bond from level `j + d` down to level `j`. -/
def Nrel (j d : ℕ) : ℕ := ∏ k ∈ Finset.range d, deg (j + k)

theorem N_add (j d : ℕ) : N (j + d) = N j * Nrel j d := by
  induction d with
  | zero => simp only [add_zero, Nrel, Finset.range_zero, Finset.prod_empty, mul_one]
  | succ d ih =>
    rw [← add_assoc, N, ih, Nrel, Nrel, Finset.prod_range_succ, mul_assoc]

theorem N_eq_Nrel (i : ℕ) : N i = Nrel 0 i := by
  simpa only [zero_add, N, one_mul] using N_add 0 i

/-- The `i`-th bonding map, from level `i + 1` to level `i`. -/
def bond (i : ℕ) : C(unitInterval, unitInterval) := gfold (deg i)

/-- The base continuum: the inverse limit of unit intervals with the bonds `gfold (deg i)`. -/
abbrev Base : Type := Limit (X := fun _ : ℕ ↦ unitInterval) bond

/-- The self-map of the base induced by the fold `gfold 2` at every level. -/
def gmap : C(Base, Base) :=
  levelMap bond (fun _ ↦ gfold 2) fun _ _ ↦ gfold_comm _ _ _

/-- The coordinates of `gmap`. -/
theorem gmap_apply (x : Base) (i : ℕ) : (gmap x).val i = gfold 2 (x.val i) := rfl

/-- The fold vanishes at `0`. -/
theorem fold_zero : fold 0 = 0 := by simp only [fold, mul_zero, cos_zero, arccos_one, zero_div]

/-- The constant thread `0`, the distinguished endpoint of the base. -/
def e : Base :=
  ⟨fun _ ↦ 0, fun i ↦ Subtype.ext (by simp [bond, fold_zero])⟩

/-- Coordinates of a thread are related by the composite bonds. -/
theorem coord_eq_gfold_Nrel (x : Base) (j d : ℕ) :
    x.val j = gfold (Nrel j d) (x.val (j + d)) := by
  induction d with
  | zero =>
    apply Subtype.ext
    simp only [Nrel, Finset.range_zero, Finset.prod_empty, add_zero, coe_gfold, Nat.cast_one,
      one_mul]
    exact (fold_of_mem (x.val j).property).symm
  | succ d ih =>
    rw [ih, Nrel, Nrel, Finset.prod_range_succ, ← gfold_comp, ← add_assoc]
    congr 1
    exact (x.property (j + d)).symm

/-- Coordinate `0` of a thread is the fold of total degree of coordinate `i`. -/
theorem coord_zero_eq_gfold (x : Base) (i : ℕ) : x.val 0 = gfold (N i) (x.val i) := by
  simpa only [N_eq_Nrel, zero_add] using coord_eq_gfold_Nrel x 0 i

/-- The threads with coordinate `0` equal to `0`. -/
def E : Set Base := {x | (x.val 0 : ℝ) = 0}

/-- The threads with coordinate `0` equal to `1 / 2`. -/
def A : Set Base := {x | (x.val 0 : ℝ) = 1 / 2}

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_007

-- Source: TreeLike/SmallDisplacement/StairPieces.lean
section _Consolidated_008

/-!
# Pieces of a staircase

Elementary facts about the staircase `stair c C n` (see `StairDef`), used to show that it has
tree covers by induction on `n`.

* `stair_zero`: the staircase in `T ^ 1` is everything.
* `isClosed_stair`: for closed `C` in a T1 space the staircase is closed (a finite union of
  closed sets).
* `stair_succ`: the staircase in `T ^ (n + 2)` is the union of `stairTop c n` (the tuples equal to
  `c` in every coordinate but the last) with the pieces `stairPiece c C n c'`, `c' ∈ C` (tuples
  whose initial part lies in the staircase in `T ^ (n + 1)` and whose last coordinate is `c'`).
* `stairTop_inter_stairPiece`, `stairPiece_inter_stairPiece`: the top meets each piece in the
  single tuple `Fin.snoc (fun _ ↦ c) c'`, and distinct pieces are disjoint.
* `stairTopHomeomorph`, `stairPieceHomeomorph`: the top is homeomorphic to `T` and each piece to
  the staircase in `T ^ (n + 1)`.

All of this is elementary.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike.SmallDisplacement

variable {T : Type*} (c : T) (C : Set T)

/-- The staircase in `T ^ 1` is the whole space. -/
theorem stair_zero : stair c C 0 = univ := by
  refine eq_univ_of_forall fun v ↦ ⟨0, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
  · exact absurd hj (Fin.not_lt_zero j)
  · exact absurd hj (by rw [Fin.fin_one_eq_zero j]; exact lt_irrefl _)

/-- The top of the staircase in `T ^ (n + 2)`: tuples equal to `c` except in the last
coordinate. -/
def stairTop (n : ℕ) : Set (Fin (n + 2) → T) :=
  {v | ∀ j : Fin (n + 1), v j.castSucc = c}

/-- A piece of the staircase in `T ^ (n + 2)`: tuples whose initial part lies in the staircase in
`T ^ (n + 1)` and whose last coordinate is `c'`. -/
def stairPiece (n : ℕ) (c' : T) : Set (Fin (n + 2) → T) :=
  {v | Fin.init v ∈ stair c C n ∧ v (Fin.last _) = c'}

/-- The constant tuple lies in the staircase. -/
theorem const_mem_stair (n : ℕ) : (fun _ ↦ c) ∈ stair c C n :=
  ⟨Fin.last n, fun _ _ ↦ rfl, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩

/-- The staircase in `T ^ (n + 2)` is its top together with its pieces. -/
theorem stair_succ (n : ℕ) :
    stair c C (n + 1) = stairTop c n ∪ ⋃ c' ∈ C, stairPiece c C n c' := by
  ext v
  simp only [mem_union, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨k, hlt, hgt⟩
    induction k using Fin.lastCases with
    | last => exact Or.inl fun j ↦ hlt _ (Fin.castSucc_lt_last j)
    | cast k =>
      refine Or.inr ⟨v (Fin.last _), hgt _ (Fin.castSucc_lt_last k), ⟨k, fun j hj ↦ ?_,
        fun j hj ↦ ?_⟩, rfl⟩
      · exact hlt _ (Fin.castSucc_lt_castSucc_iff.mpr hj)
      · exact hgt _ (Fin.castSucc_lt_castSucc_iff.mpr hj)
  · rintro (hv | ⟨c', hc', ⟨k, hlt, hgt⟩, hlast⟩)
    · refine ⟨Fin.last _, fun j hj ↦ ?_, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩
      induction j using Fin.lastCases with
      | last => exact absurd hj (lt_irrefl _)
      | cast j => exact hv j
    · refine ⟨k.castSucc, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
      · induction j using Fin.lastCases with
        | last => exact absurd (hj.trans (Fin.castSucc_lt_last k)) (lt_irrefl _)
        | cast j => exact hlt j (Fin.castSucc_lt_castSucc_iff.mp hj)
      · induction j using Fin.lastCases with
        | last => exact hlast ▸ hc'
        | cast j => exact hgt j (Fin.castSucc_lt_castSucc_iff.mp hj)

/-- The top meets each piece in a single tuple. -/
theorem stairTop_inter_stairPiece (n : ℕ) (c' : T) :
    stairTop c n ∩ stairPiece c C n c' = {Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) c'} := by
  ext v
  simp only [mem_inter_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hv, -, hlast⟩
    rw [← Fin.snoc_init_self v, hlast]
    congr 1
    funext j
    exact hv j
  · rintro rfl
    refine ⟨fun j ↦ by simp only [Fin.snoc_castSucc], ?_, by simp only [Fin.snoc_last]⟩
    rw [Fin.init_snoc]
    exact const_mem_stair c C n

/-- Distinct pieces are disjoint. -/
theorem stairPiece_inter_stairPiece (n : ℕ) {c' c'' : T} (h : c' ≠ c'') :
    stairPiece c C n c' ∩ stairPiece c C n c'' = ∅ :=
  eq_empty_of_forall_notMem fun _ ⟨⟨_, h'⟩, ⟨_, h''⟩⟩ ↦ h (h'.symm.trans h'')

variable [TopologicalSpace T]

/-- For closed `C` in a T1 space, the staircase is closed. -/
theorem isClosed_stair [T1Space T] {C : Set T} (hC : IsClosed C) (n : ℕ) :
    IsClosed (stair c C n) := by
  have : stair c C n = ⋃ k : Fin (n + 1),
      ((⋂ j, ⋂ (_ : j < k), {v : Fin (n + 1) → T | v j = c}) ∩
        ⋂ j, ⋂ (_ : k < j), {v : Fin (n + 1) → T | v j ∈ C}) := by
    ext v
    simp only [stair, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_iInter]
  rw [this]
  refine isClosed_iUnion_of_finite fun k ↦ IsClosed.inter ?_ ?_
  · exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      IsClosed.preimage (f := fun v : Fin (n + 1) → T ↦ v j) (continuous_apply j)
        (isClosed_singleton (x := c))
  · exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ hC.preimage (continuous_apply j)

/-- The top of the staircase is closed. -/
theorem isClosed_stairTop [T1Space T] (n : ℕ) : IsClosed (stairTop c n) := by
  rw [stairTop, ofPred_forall]
  exact isClosed_iInter fun j ↦ IsClosed.preimage (f := fun v : Fin (n + 2) → T ↦ v j.castSucc)
    (continuous_apply _) (isClosed_singleton (x := c))

/-- For closed `C` in a T1 space, each piece of the staircase is closed. -/
theorem isClosed_stairPiece [T1Space T] {C : Set T} (hC : IsClosed C) (n : ℕ) (c' : T) :
    IsClosed (stairPiece c C n c') := by
  have h1 : IsClosed (Fin.init ⁻¹' stair c C n : Set (Fin (n + 2) → T)) :=
    (isClosed_stair c hC n).preimage (Continuous.finInit (A := fun _ ↦ T) continuous_id)
  have h2 : IsClosed ((fun v : Fin (n + 2) → T ↦ v (Fin.last _)) ⁻¹' {c'}) :=
    isClosed_singleton.preimage (continuous_apply _)
  exact h1.inter h2

/-- The top of the staircase is homeomorphic to `T`, through the last coordinate. -/
def stairTopHomeomorph (n : ℕ) : stairTop c n ≃ₜ T where
  toFun v := (v : Fin (n + 2) → T) (Fin.last _)
  invFun t := ⟨Fin.snoc (α := fun _ ↦ T) (fun _ ↦ c) t, fun j ↦ by simp only [Fin.snoc_castSucc]⟩
  left_inv v := by
    ext1
    funext j
    induction j using Fin.lastCases with
    | last => simp only [Fin.snoc_last]
    | cast j => simpa only [Fin.snoc_castSucc] using (v.property j).symm
  right_inv t := by simp only [Fin.snoc_last]
  continuous_toFun := (continuous_apply _).comp continuous_subtypeVal
  continuous_invFun :=
    (Continuous.finSnoc (A := fun _ ↦ T) continuous_const continuous_id).subtype_mk _

/-- Each piece of the staircase is homeomorphic to the staircase one dimension down, through the
initial part. -/
def stairPieceHomeomorph (n : ℕ) (c' : T) : stairPiece c C n c' ≃ₜ stair c C n where
  toFun v := ⟨Fin.init (v : Fin (n + 2) → T), v.property.1⟩
  invFun w := ⟨Fin.snoc (α := fun _ ↦ T) (w : Fin (n + 1) → T) c',
    ⟨by rw [Fin.init_snoc]; exact w.property, by simp only [Fin.snoc_last]⟩⟩
  left_inv v := by
    ext1
    conv_rhs => rw [← Fin.snoc_init_self (v : Fin (n + 2) → T), v.property.2]
  right_inv w := by
    ext1
    simp only [Fin.init_snoc]
  continuous_toFun :=
    (Continuous.finInit (A := fun _ ↦ T) continuous_subtypeVal).subtype_mk _
  continuous_invFun :=
    (Continuous.finSnoc (A := fun _ ↦ T) continuous_subtypeVal continuous_const).subtype_mk _

end TopologyByExample.TreeLike.SmallDisplacement

end
end _Consolidated_008

-- Source: TreeLike/InverseLimit.lean
section _Consolidated_009

/-!
# Tree covers of inverse limits

For an inverse sequence of compact Hausdorff spaces with surjective bonding maps, every finite open
cover of the limit is refined by the preimage, under a single coordinate projection, of a finite
open cover of that coordinate space (`exists_projection_refinement`). Consequently, if every
coordinate space has tree covers refining its finite open covers, so does the limit
(`hasTreeCovers_limit`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A set determined by an open condition on one coordinate is also determined by an open condition
on any later coordinate. -/
theorem exists_open_preimage_projection {n N : ℕ} (hnN : n ≤ N) {U : Set (X n)} (hU : IsOpen U) :
    ∃ O : Set (X N), IsOpen O ∧ projection f n ⁻¹' U = projection f N ⁻¹' O := by
  induction N, hnN using Nat.le_induction with
  | base => exact ⟨U, hU, rfl⟩
  | succ N _ ih =>
    obtain ⟨O, hO, hEq⟩ := ih
    refine ⟨f N ⁻¹' O, (f N).continuous.isOpen_preimage _ hO, ?_⟩
    rw [hEq]
    ext x
    simp only [mem_preimage, bonding_projection]

/-- A finite cylinder of open sets is the preimage of an open set under one coordinate projection,
for any coordinate beyond those used by the cylinder. -/
theorem exists_open_cylinder_eq (s : Finset ℕ) (U : ∀ n, Set (X n)) (hU : ∀ n ∈ s, IsOpen (U n))
    (N : ℕ) (hN : ∀ n ∈ s, n ≤ N) :
    ∃ O : Set (X N), IsOpen O ∧ cylinder f s U = projection f N ⁻¹' O := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨univ, isOpen_univ, by ext x; simp⟩
  | insert a s ha ih =>
    obtain ⟨O, hO, hEq⟩ := ih (fun n hn ↦ hU n (Finset.mem_insert_of_mem hn))
      (fun n hn ↦ hN n (Finset.mem_insert_of_mem hn))
    obtain ⟨P, hP, hPEq⟩ := exists_open_preimage_projection f (hN a (Finset.mem_insert_self a s))
      (hU a (Finset.mem_insert_self a s))
    refine ⟨P ∩ O, hP.inter hO, ?_⟩
    have h1 : cylinder f (insert a s) U = projection f a ⁻¹' U a ∩ cylinder f s U := by
      ext x
      simp only [mem_cylinder, Finset.mem_insert, forall_eq_or_imp, mem_inter_iff, mem_preimage]
    rw [h1, hEq, hPEq, preimage_inter]

/-- Every point of an open subset of the limit lies in a smaller set determined by an open condition
on a single coordinate. -/
theorem exists_projection_nhds {W : Set (Limit f)} (hW : IsOpen W) {x : Limit f} (hx : x ∈ W) :
    ∃ (N : ℕ) (O : Set (X N)), IsOpen O ∧ x ∈ projection f N ⁻¹' O ∧
      projection f N ⁻¹' O ⊆ W := by
  obtain ⟨S, ⟨s, U, hU, rfl⟩, hxS, hSW⟩ :=
    (isTopologicalBasis_cylinders f).exists_subset_of_mem_open hx hW
  obtain ⟨O, hO, hEq⟩ := exists_open_cylinder_eq f s U hU (s.sup id)
    (fun n hn ↦ Finset.le_sup (f := id) hn)
  exact ⟨s.sup id, O, hO, hEq ▸ hxS, hEq ▸ hSW⟩

/-- For surjective bonding maps between compact Hausdorff spaces, every finite open cover of the
limit is refined by the preimage of a finite open cover of a single coordinate space, with the same
index set. -/
theorem exists_projection_refinement [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    {ι : Type*} (W : ι → Set (Limit f)) (hWo : ∀ i, IsOpen (W i)) (hWc : ⋃ i, W i = univ) :
    ∃ (N : ℕ) (V : ι → Set (X N)), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, projection f N ⁻¹' V i ⊆ W i := by
  classical
  have hmem (x : Limit f) : ∃ i, x ∈ W i := mem_iUnion.mp (hWc ▸ trivial)
  choose i hi using hmem
  have hloc (x : Limit f) := exists_projection_nhds f (hWo (i x)) (hi x)
  choose N O hO hxO hOW using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ projection f (N x) ⁻¹' O x)
    (fun x ↦ (projection f (N x)).continuous.isOpen_preimage _ (hO x))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxO x⟩)
  set M := t.sup N
  have hle (x : Limit f) (hx : x ∈ t) : N x ≤ M := Finset.le_sup (f := N) hx
  have hlift (x : Limit f) : ∃ P : Set (X M), IsOpen P ∧
      (x ∈ t → projection f (N x) ⁻¹' O x = projection f M ⁻¹' P) := by
    by_cases hx : x ∈ t
    · obtain ⟨P, hP, hEq⟩ := exists_open_preimage_projection f (hle x hx) (hO x)
      exact ⟨P, hP, fun _ ↦ hEq⟩
    · exact ⟨∅, isOpen_empty, fun h ↦ absurd h hx⟩
  choose P hP hPEq using hlift
  refine ⟨M, fun j ↦ ⋃ x ∈ t, ⋃ (_ : i x = j), P x, fun j ↦ ?_, ?_, fun j ↦ ?_⟩
  · exact isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦ hP x
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨z, rfl⟩ := surjective_projection f hsurj M y
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp (ht (mem_univ z))
    rw [hPEq x hx] at hzx
    exact mem_iUnion.mpr ⟨i x, mem_iUnion₂.mpr ⟨x, hx, mem_iUnion.mpr ⟨rfl, hzx⟩⟩⟩
  · intro z hz
    obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
    obtain ⟨rfl, hzP⟩ := mem_iUnion.mp hzx
    have hz' : z ∈ projection f M ⁻¹' P x := hzP
    rw [← hPEq x hx] at hz'
    exact hOW x hz'

/-- If every coordinate space of an inverse sequence of compact Hausdorff spaces with surjective
bonding maps has tree covers refining its finite open covers, then so does the limit. -/
theorem hasTreeCovers_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (h : ∀ n, HasTreeCovers (X n)) : HasTreeCovers (Limit f) := by
  intro k W hWo hWc
  obtain ⟨N, V, hVo, hVc, hVW⟩ := exists_projection_refinement f hsurj W hWo hWc
  obtain ⟨ι, _, G, U, hT, hR⟩ := h N k V hVo hVc
  refine ⟨ι, inferInstance, G, fun j ↦ projection f N ⁻¹' U j,
    hT.preimage (projection f N).continuous (surjective_projection f hsurj N), fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  exact ⟨i, (preimage_mono hi).trans (hVW i)⟩

end TopologyByExample.TreeLike

end
end _Consolidated_009

-- Source: TreeLike/Realization.lean
section _Consolidated_010

/-!
# Geometric realizations of finite graphs

For a finite simple graph `G` on `V`, the geometric realization `realization G` is the subset of
`V → ℝ` (with the sup metric) consisting of the probability vectors supported on a vertex or on an
edge of `G`: the union of the vertex points `Pi.single v 1` and of the closed segments joining the
two vertex points of each edge. It is a compact metric space (`Realization G`), path connected
when `G` is connected, and nontrivial when `G` has an edge.

A map of vertices `φ : V → W` sending each edge of `G` to a vertex or an edge of `H` induces a
continuous map `simplicialMap φ hφ` between the realizations, by adding up coordinates along the
fibres of `φ`. It sends vertex points to vertex points, is functorial, and is surjective when `φ`
is surjective and every edge of `H` is the image of an edge of `G`.

The main result, `hasTreeCovers_realization`, says that the realization of a finite tree has tree
covers refining every finite open cover. By a Lebesgue number argument
(`hasTreeCovers_of_forall_ball`) it suffices to find tree covers by arbitrarily small sets. These
are the subdivision covers: each edge is cut into `K + 1` equal parts, each vertex gets the open
star of radius `1 / (K + 1)` around it, and each of the `K` interior subdivision points of an edge
gets the open interval of radius `1 / (K + 1)` around it on that edge. The nerve of this cover is
the tree obtained from `G` by subdividing each edge `K` times (`isTreeCover_cover`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Finset Function

namespace TopologyByExample.TreeLike

variable {V : Type*}

section Basic

variable [Fintype V]

/-- The geometric realization of a finite graph `G`: the points `x : V → ℝ` with nonnegative
coordinates summing to `1`, supported on a vertex or on an edge of `G`. -/
def realization (G : SimpleGraph V) : Set (V → ℝ) :=
  {x | (∀ v, 0 ≤ x v) ∧ ∑ v, x v = 1 ∧
    ∃ a b, (a = b ∨ G.Adj a b) ∧ ∀ u, u ≠ a → u ≠ b → x u = 0}

/-- The geometric realization of a finite graph, as a (compact) metric space. -/
abbrev Realization (G : SimpleGraph V) : Type _ := realization G

variable {G : SimpleGraph V}

/-- Membership in the realization, coordinatewise. -/
theorem mem_realization {x : V → ℝ} :
    x ∈ realization G ↔ (∀ v, 0 ≤ x v) ∧ ∑ v, x v = 1 ∧
      ∃ a b, (a = b ∨ G.Adj a b) ∧ ∀ u, u ≠ a → u ≠ b → x u = 0 :=
  Iff.rfl

/-- The coordinates of a point of the realization are nonnegative. -/
theorem nonneg_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) (v : V) : 0 ≤ x v :=
  hx.1 v

/-- The coordinates of a point of the realization sum to `1`. -/
theorem sum_eq_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) : ∑ v, x v = 1 :=
  hx.2.1

/-- A coordinate of a point of the realization is at most `1`. -/
theorem le_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) (v : V) : x v ≤ 1 := by
  rw [← sum_eq_one_of_mem_realization hx]
  exact Finset.single_le_sum (fun u _ ↦ hx.1 u) (Finset.mem_univ v)

/-- Two distinct coordinates of a point of the realization add up to at most `1`. -/
theorem add_le_one_of_mem_realization {x : V → ℝ} (hx : x ∈ realization G) {u v : V}
    (huv : u ≠ v) : x u + x v ≤ 1 := by
  classical
  rw [← sum_eq_one_of_mem_realization hx, ← Finset.sum_pair huv]
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun w _ _ ↦ hx.1 w)

/-- The realization is a closed subset of `V → ℝ`. -/
theorem isClosed_realization : IsClosed (realization G) := by
  have h : realization G = {x : V → ℝ | ∀ v, 0 ≤ x v} ∩ {x | ∑ v, x v = 1} ∩
      ⋃ p : {p : V × V // p.1 = p.2 ∨ G.Adj p.1 p.2},
        {x : V → ℝ | ∀ u, u ≠ p.val.1 → u ≠ p.val.2 → x u = 0} := by
    ext x
    simp only [mem_realization, mem_inter_iff, mem_iUnion, mem_ofPred_eq, Subtype.exists,
      Prod.exists, exists_prop, and_assoc]
  rw [h]
  refine IsClosed.inter (IsClosed.inter ?_ ?_) (isClosed_iUnion_of_finite fun p ↦ ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun v ↦ isClosed_le continuous_const (continuous_apply v)
  · exact isClosed_eq (continuous_finsetSum _ fun v _ ↦ continuous_apply v) continuous_const
  · simp only [ofPred_forall]
    exact isClosed_iInter fun u ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply u) continuous_const

/-- The realization is a compact subset of `V → ℝ`. -/
theorem isCompact_realization : IsCompact (realization G) :=
  (isCompact_univ_pi fun _ ↦ isCompact_Icc).of_isClosed_subset isClosed_realization
    fun _ hx v _ ↦ ⟨hx.1 v, le_one_of_mem_realization hx v⟩

/-- The realization of a finite graph is compact. -/
instance : CompactSpace (Realization G) :=
  isCompact_iff_compactSpace.mp isCompact_realization

end Basic

section SegPoint

variable [DecidableEq V]

/-- The point at parameter `t` of the segment from the vertex point of `a` to that of `b`. -/
def segPoint (a b : V) (t : ℝ) : V → ℝ :=
  (1 - t) • Pi.single a 1 + t • Pi.single b 1

/-- The coordinates of `segPoint a b t`. -/
theorem segPoint_apply (a b : V) (t : ℝ) (u : V) :
    segPoint a b t u = (1 - t) * (Pi.single a 1 : V → ℝ) u + t * (Pi.single b 1 : V → ℝ) u := by
  simp only [segPoint, Pi.add_apply, Pi.smul_apply, smul_eq_mul]

/-- The coordinate of `segPoint a b t` at `a` is `1 - t`. -/
theorem segPoint_apply_left {a b : V} (hab : a ≠ b) (t : ℝ) : segPoint a b t a = 1 - t := by
  simp only [segPoint_apply, Pi.single_eq_same, mul_one, ne_eq, hab, not_false_eq_true,
      Pi.single_eq_of_ne, mul_zero, add_zero]

/-- The coordinate of `segPoint a b t` at `b` is `t`. -/
theorem segPoint_apply_right {a b : V} (hab : a ≠ b) (t : ℝ) : segPoint a b t b = t := by
  simp only [segPoint_apply, ne_eq, hab.symm, not_false_eq_true, Pi.single_eq_of_ne, mul_zero,
      Pi.single_eq_same, mul_one, zero_add]

/-- The coordinates of `segPoint a b t` away from `a` and `b` vanish. -/
theorem segPoint_apply_of_ne {a b u : V} (hua : u ≠ a) (hub : u ≠ b) (t : ℝ) :
    segPoint a b t u = 0 := by
  simp only [segPoint_apply, ne_eq, hua, not_false_eq_true, Pi.single_eq_of_ne, mul_zero, hub,
      add_zero]

/-- The segment point at parameter `0` is the vertex point of `a`. -/
theorem segPoint_zero (a b : V) : segPoint a b 0 = Pi.single a 1 := by
  simp only [segPoint, sub_zero, one_smul, zero_smul, add_zero]

/-- The segment point at parameter `1` is the vertex point of `b`. -/
theorem segPoint_one (a b : V) : segPoint a b 1 = Pi.single b 1 := by
  simp only [segPoint, sub_self, zero_smul, one_smul, zero_add]

end SegPoint

section Points

variable [Fintype V] [DecidableEq V] {G : SimpleGraph V}

/-- The vertex point `Pi.single v 1` lies in the realization. -/
theorem single_mem_realization (v : V) : (Pi.single v 1 : V → ℝ) ∈ realization G := by
  refine ⟨fun u ↦ ?_, Fintype.sum_pi_single' v (1 : ℝ), v, v, Or.inl rfl, fun u hu _ ↦ ?_⟩
  · rw [Pi.single_apply]; split_ifs <;> norm_num
  · simp only [ne_eq, hu, not_false_eq_true, Pi.single_eq_of_ne]

/-- A point of a closed edge segment lies in the realization. -/
theorem segPoint_mem_realization {a b : V} (hab : G.Adj a b) {t : ℝ} (ht0 : 0 ≤ t)
    (ht1 : t ≤ 1) : segPoint a b t ∈ realization G := by
  refine ⟨fun u ↦ ?_, ?_, a, b, Or.inr hab, fun u hua hub ↦ segPoint_apply_of_ne hua hub t⟩
  · rw [segPoint_apply, Pi.single_apply, Pi.single_apply]
    split_ifs <;> nlinarith
  · simp only [segPoint, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
      ← Finset.mul_sum, Fintype.sum_pi_single']
    ring

/-- The closed segment joining the vertex points of an edge lies in the realization. -/
theorem segment_subset_realization {a b : V} (hab : G.Adj a b) :
    segment ℝ (Pi.single a 1 : V → ℝ) (Pi.single b 1) ⊆ realization G := by
  rintro z ⟨s, t, hs, ht, hst, rfl⟩
  obtain rfl : s = 1 - t := by linarith
  exact segPoint_mem_realization hab ht (by linarith)

/-- The vertex points of adjacent vertices are joined by a path in the realization. -/
theorem joinedIn_single_of_adj {a b : V} (hab : G.Adj a b) :
    JoinedIn (realization G) (Pi.single a 1 : V → ℝ) (Pi.single b 1) :=
  (((convex_segment _ _).isPathConnected ⟨_, left_mem_segment ℝ _ _⟩).joinedIn _
    (left_mem_segment ℝ _ _) _ (right_mem_segment ℝ _ _)).mono (segment_subset_realization hab)

/-- The vertex points of vertices joined by a walk are joined by a path in the realization. -/
theorem joinedIn_single_of_reachable {a b : V} (h : G.Reachable a b) :
    JoinedIn (realization G) (Pi.single a 1 : V → ℝ) (Pi.single b 1) := by
  obtain ⟨w⟩ := h
  induction w with
  | nil => exact JoinedIn.refl (single_mem_realization _)
  | cons hadj _ ih => exact (joinedIn_single_of_adj hadj).trans ih

/-- A point of the realization supported on two distinct vertices is a point of the segment. -/
theorem eq_segPoint_of_support {x : V → ℝ} (hx : x ∈ realization G) {a b : V} (hab : a ≠ b)
    (hsupp : ∀ u, u ≠ a → u ≠ b → x u = 0) : x = segPoint a b (x b) := by
  have hsum : x a + x b = 1 := by
    rw [← sum_eq_one_of_mem_realization hx, Fintype.sum_eq_add a b hab]
    exact fun u ⟨hua, hub⟩ ↦ hsupp u hua hub
  funext u
  by_cases hua : u = a
  · subst hua; rw [segPoint_apply_left hab]; linarith
  by_cases hub : u = b
  · subst hub; rw [segPoint_apply_right hab]
  · rw [segPoint_apply_of_ne hua hub, hsupp u hua hub]

/-- A point of the realization supported on one vertex is that vertex point. -/
theorem eq_single_of_support {x : V → ℝ} (hx : x ∈ realization G) {a : V}
    (hsupp : ∀ u, u ≠ a → x u = 0) : x = Pi.single a 1 := by
  have hxa : x a = 1 := by
    rw [← sum_eq_one_of_mem_realization hx, Fintype.sum_eq_single a hsupp]
  funext u
  by_cases hua : u = a
  · subst hua; simp only [hxa, Pi.single_eq_same]
  · simp only [hsupp u hua, ne_eq, hua, not_false_eq_true, Pi.single_eq_of_ne]

/-- Every point of the realization is a vertex point or lies on a closed edge segment. -/
theorem eq_single_or_segPoint {x : V → ℝ} (hx : x ∈ realization G) :
    (∃ v, x = Pi.single v 1) ∨
      ∃ a b, G.Adj a b ∧ 0 ≤ x b ∧ x b ≤ 1 ∧ x = segPoint a b (x b) := by
  obtain ⟨-, -, a, b, hab, hsupp⟩ := id hx
  rcases hab with rfl | hab
  · exact Or.inl ⟨a, eq_single_of_support hx fun u hu ↦ hsupp u hu hu⟩
  · exact Or.inr ⟨a, b, hab, hx.1 b, le_one_of_mem_realization hx b,
      eq_segPoint_of_support hx hab.ne hsupp⟩

/-- Every point of the realization is joined by a path to some vertex point. -/
theorem exists_joinedIn_single {x : V → ℝ} (hx : x ∈ realization G) :
    ∃ a, JoinedIn (realization G) (Pi.single a 1 : V → ℝ) x := by
  rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨a, b, hab, h0, h1, hxe⟩
  · exact ⟨v, JoinedIn.refl hx⟩
  · refine ⟨a, ?_⟩
    set t := x b
    clear_value t
    subst hxe
    have hmem : segPoint a b t ∈ segment ℝ (Pi.single a 1 : V → ℝ) (Pi.single b 1) :=
      ⟨1 - t, t, by linarith, h0, by ring, rfl⟩
    exact (((convex_segment _ _).isPathConnected ⟨_, left_mem_segment ℝ _ _⟩).joinedIn _
      (left_mem_segment ℝ _ _) _ hmem).mono (segment_subset_realization hab)

/-- The vertex point of `v` in the realization. -/
def vertex (G : SimpleGraph V) (v : V) : Realization G :=
  ⟨Pi.single v 1, single_mem_realization v⟩

/-- The underlying point of `vertex G v`. -/
@[simp]
theorem coe_vertex (v : V) : (vertex G v : V → ℝ) = Pi.single v 1 :=
  rfl

/-- Distinct vertices have distinct vertex points. -/
theorem vertex_injective : Injective (vertex G) := by
  intro a b h
  have h' := congrFun (congrArg Subtype.val h) a
  by_contra hab
  simp only [vertex, Pi.single_eq_same, ne_eq, Ne.symm hab, not_false_eq_true, Pi.single_eq_of_ne',
      one_ne_zero] at h'

end Points

section Topology

variable [Fintype V] {G : SimpleGraph V}

/-- The realization of a connected graph is path connected. -/
theorem isPathConnected_realization (hG : G.Connected) : IsPathConnected (realization G) := by
  classical
  obtain ⟨v⟩ := hG.nonempty
  refine isPathConnected_iff.mpr ⟨⟨_, single_mem_realization v⟩, fun x hx y hy ↦ ?_⟩
  obtain ⟨a, ha⟩ := exists_joinedIn_single hx
  obtain ⟨b, hb⟩ := exists_joinedIn_single hy
  exact ha.symm.trans ((joinedIn_single_of_reachable (hG.preconnected a b)).trans hb)

/-- The realization of a graph on a nonempty vertex type is nonempty. -/
instance [Nonempty V] : Nonempty (Realization G) := by
  classical
  exact ⟨vertex G (Classical.arbitrary V)⟩

/-- The realization of a connected graph is a connected space. -/
theorem connectedSpace_realization (hG : G.Connected) : ConnectedSpace (Realization G) :=
  haveI := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_realization hG)
  inferInstance

/-- The realization of a graph with an edge has two distinct points. -/
theorem nontrivial_realization {a b : V} (hab : G.Adj a b) : Nontrivial (Realization G) := by
  classical
  exact ⟨⟨vertex G a, vertex G b, fun h ↦ hab.ne (vertex_injective h)⟩⟩

end Topology

section Simplicial

variable [Fintype V] {G : SimpleGraph V} {W : Type*} [DecidableEq W] {H : SimpleGraph W}

/-- The pushforward of coordinates along a map of vertices: the coordinate at `w` is the sum of
the coordinates over the fibre of `w`. -/
def pushforward (φ : V → W) (x : V → ℝ) : W → ℝ :=
  fun w ↦ ∑ v ∈ univ.filter (φ · = w), x v

/-- The coordinates of the pushforward. -/
theorem pushforward_apply (φ : V → W) (x : V → ℝ) (w : W) :
    pushforward φ x w = ∑ v ∈ univ.filter (φ · = w), x v :=
  rfl

/-- The pushforward is additive. -/
theorem pushforward_add (φ : V → W) (x y : V → ℝ) :
    pushforward φ (x + y) = pushforward φ x + pushforward φ y := by
  funext w
  simp only [pushforward_apply, Pi.add_apply, sum_add_distrib]

/-- The pushforward is homogeneous. -/
theorem pushforward_smul (φ : V → W) (c : ℝ) (x : V → ℝ) :
    pushforward φ (c • x) = c • pushforward φ x := by
  funext w
  simp only [pushforward_apply, Pi.smul_apply, smul_eq_mul, mul_sum]

/-- The pushforward of a vertex point is the vertex point of the image. -/
theorem pushforward_single [DecidableEq V] (φ : V → W) (v : V) :
    pushforward φ (Pi.single v 1) = Pi.single (φ v) 1 := by
  funext w
  rw [pushforward_apply, Finset.sum_pi_single', Pi.single_apply]
  simp only [eq_comm, mem_filter, Finset.mem_univ, true_and]

/-- The pushforward of a segment point is the segment point of the images. -/
theorem pushforward_segPoint [DecidableEq V] (φ : V → W) (a b : V) (t : ℝ) :
    pushforward φ (segPoint a b t) = segPoint (φ a) (φ b) t := by
  simp only [segPoint, pushforward_add, pushforward_smul, pushforward_single]

/-- Pushforwards compose. -/
theorem pushforward_pushforward [Fintype W] {U : Type*} [DecidableEq U] (φ : V → W)
    (ψ : W → U) (x : V → ℝ) : pushforward ψ (pushforward φ x) = pushforward (ψ ∘ φ) x := by
  funext u
  simp only [pushforward_apply, comp_apply]
  rw [← Finset.sum_fiberwise_of_maps_to (s := univ.filter fun v ↦ ψ (φ v) = u)
    (t := univ.filter fun w ↦ ψ w = u) (g := φ) (fun v hv ↦ by simpa using hv)]
  refine Finset.sum_congr rfl fun w hw ↦ ?_
  rw [Finset.filter_filter]
  refine Finset.sum_congr (Finset.filter_congr fun v _ ↦ ?_) fun _ _ ↦ rfl
  have hw' : ψ w = u := (Finset.mem_filter.mp hw).2
  constructor
  · intro h; exact ⟨h ▸ hw', h⟩
  · intro h; exact h.2

/-- The pushforward is continuous. -/
theorem continuous_pushforward (φ : V → W) : Continuous (pushforward φ) :=
  continuous_pi fun _ ↦ continuous_finsetSum _ fun v _ ↦ continuous_apply v

/-- The pushforward along a map sending edges to vertices or edges preserves the realization. -/
theorem pushforward_mem_realization [Fintype W] {φ : V → W}
    (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) {x : V → ℝ}
    (hx : x ∈ realization G) : pushforward φ x ∈ realization H := by
  obtain ⟨hnn, hsum, a, b, hab, hsupp⟩ := hx
  refine ⟨fun w ↦ Finset.sum_nonneg fun v _ ↦ hnn v, ?_, φ a, φ b, ?_, fun w hwa hwb ↦ ?_⟩
  · rw [← hsum]
    exact Finset.sum_fiberwise _ φ x
  · rcases hab with rfl | hab
    · exact Or.inl rfl
    · exact hφ a b hab
  · refine Finset.sum_eq_zero fun v hv ↦ hsupp v ?_ ?_
    · rintro rfl; exact hwa (Finset.mem_filter.mp hv).2.symm
    · rintro rfl; exact hwb (Finset.mem_filter.mp hv).2.symm

/-- The composite of two maps sending edges to vertices or edges again does so. -/
theorem comp_adj {V W U : Type*} {G : SimpleGraph V} {H : SimpleGraph W} {K : SimpleGraph U}
    {φ : V → W} {ψ : W → U}
    (hψ : ∀ a b, H.Adj a b → ψ a = ψ b ∨ K.Adj (ψ a) (ψ b))
    (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) :
    ∀ a b, G.Adj a b → (ψ ∘ φ) a = (ψ ∘ φ) b ∨ K.Adj ((ψ ∘ φ) a) ((ψ ∘ φ) b) := by
  intro a b hab
  rcases hφ a b hab with h | h
  · exact Or.inl (by simp only [comp_apply, h])
  · exact hψ _ _ h

variable [Fintype W]

/-- The continuous map of realizations induced by a map of vertices sending each edge to a vertex
or an edge. -/
def simplicialMap (φ : V → W) (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)) :
    C(Realization G, Realization H) where
  toFun x := ⟨pushforward φ x, pushforward_mem_realization hφ x.property⟩
  continuous_toFun :=
    ((continuous_pushforward φ).comp continuous_subtypeVal).subtype_mk _

variable {φ : V → W} {hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b)}

/-- The underlying point of the image under a simplicial map. -/
@[simp]
theorem coe_simplicialMap_apply (x : Realization G) :
    (simplicialMap φ hφ x : W → ℝ) = pushforward φ x :=
  rfl

/-- A simplicial map sends the vertex point of `v` to the vertex point of `φ v`. -/
@[simp]
theorem simplicialMap_vertex [DecidableEq V] (v : V) :
    simplicialMap φ hφ (vertex G v) = vertex H (φ v) :=
  Subtype.ext (pushforward_single φ v)

/-- Simplicial maps compose. -/
theorem simplicialMap_comp {U : Type*} [Fintype U] [DecidableEq U] {K : SimpleGraph U}
    {ψ : W → U} (hψ : ∀ a b, H.Adj a b → ψ a = ψ b ∨ K.Adj (ψ a) (ψ b)) :
    (simplicialMap ψ hψ).comp (simplicialMap φ hφ) = simplicialMap (ψ ∘ φ) (comp_adj hψ hφ) := by
  ext x : 1
  exact Subtype.ext (pushforward_pushforward φ ψ x)

/-- A simplicial map is surjective when the vertex map is surjective and every edge of the target
is the image of an edge of the source. -/
theorem simplicialMap_surjective (hs : Surjective φ)
    (he : ∀ c d, H.Adj c d → ∃ a b, G.Adj a b ∧ φ a = c ∧ φ b = d) :
    Surjective (simplicialMap φ hφ) := by
  classical
  rintro ⟨y, hy⟩
  rcases eq_single_or_segPoint hy with ⟨w, rfl⟩ | ⟨c, d, hcd, h0, h1, hye⟩
  · obtain ⟨v, rfl⟩ := hs w
    exact ⟨vertex G v, simplicialMap_vertex v⟩
  · obtain ⟨a, b, hab, rfl, rfl⟩ := he c d hcd
    refine ⟨⟨segPoint a b (y (φ b)), segPoint_mem_realization hab h0 h1⟩, Subtype.ext ?_⟩
    rw [coe_simplicialMap_apply, pushforward_segPoint, ← hye]

end Simplicial

/-- A compact metric space has tree covers refining its finite open covers as soon as it has tree
covers by sets of arbitrarily small size. -/
theorem hasTreeCovers_of_forall_ball {Y : Type*} [PseudoMetricSpace Y] [CompactSpace Y]
    (h : ∀ ε > 0, ∃ (n : ℕ) (S : SimpleGraph (Fin n)) (U : Fin n → Set Y),
      IsTreeCover S U ∧ ∀ j, ∃ y, U j ⊆ Metric.ball y ε) :
    HasTreeCovers Y := by
  intro k W hWo hWc
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hWo (by rw [hWc])
  obtain ⟨n, S, U, hT, hsmall⟩ := h δ hδ
  refine ⟨Fin n, inferInstance, S, U, hT, fun j ↦ ?_⟩
  obtain ⟨y, hy⟩ := hsmall j
  obtain ⟨i, hi⟩ := hball y (mem_univ y)
  exact ⟨i, hy.trans hi⟩

/-- Exchanging the endpoints of a segment reverses its parameter. -/
theorem segPoint_comm [DecidableEq V] (a b : V) (t : ℝ) :
    segPoint a b t = segPoint b a (1 - t) := by
  simp only [segPoint, sub_sub_cancel]
  exact add_comm _ _

/-- A positive coordinate of a vertex point is at that vertex. -/
theorem eq_of_single_pos [DecidableEq V] {v u : V}
    (h : 0 < (Pi.single v 1 : V → ℝ) u) : u = v := by
  by_contra huv
  rw [Pi.single_eq_of_ne huv] at h
  exact lt_irrefl _ h

/-- A positive coordinate of a segment point is at one of its endpoints. -/
theorem eq_or_eq_of_segPoint_pos [DecidableEq V] {a b u : V} {t : ℝ}
    (h : 0 < segPoint a b t u) : u = a ∨ u = b := by
  by_contra hu
  push Not at hu
  rw [segPoint_apply_of_ne hu.1 hu.2] at h
  exact lt_irrefl _ h

section TreeCovers

variable [LinearOrder V] (G : SimpleGraph V)

/-- An edge of `G`, with its endpoints listed in increasing order. -/
@[ext]
structure OEdge where
  /-- The smaller endpoint. -/
  src : V
  /-- The larger endpoint. -/
  tgt : V
  /-- The endpoints are adjacent. -/
  adj : G.Adj src tgt
  /-- The endpoints are listed in increasing order. -/
  lt : src < tgt

/-- A finite graph has finitely many ordered edges. -/
instance [Finite V] : Finite (OEdge G) :=
  Finite.of_injective (fun e : OEdge G ↦ (e.src, e.tgt)) fun e f h ↦ by
    simp only [Prod.mk.injEq] at h
    exact OEdge.ext h.1 h.2

/-- Ordered edges are equal when their endpoints are. -/
instance : DecidableEq (OEdge G) := fun e f ↦
  decidable_of_iff (e.src = f.src ∧ e.tgt = f.tgt)
    ⟨fun h ↦ OEdge.ext h.1 h.2, fun h ↦ h ▸ ⟨rfl, rfl⟩⟩

/-- The ordered edges are as many as the edges. -/
theorem card_oedge : Nat.card (OEdge G) = Nat.card G.edgeSet := by
  refine Nat.card_congr (Equiv.ofBijective (fun e ↦ ⟨s(e.src, e.tgt), e.adj⟩) ⟨?_, ?_⟩)
  · intro e f h
    rcases Sym2.eq_iff.mp (congrArg Subtype.val h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact OEdge.ext h1 h2
    · exact absurd (e.lt.trans (h2 ▸ h1 ▸ f.lt)) (lt_irrefl _)
  · rintro ⟨s, hs⟩
    induction s using Sym2.ind with
    | _ a b =>
      have hab : G.Adj a b := hs
      rcases lt_or_gt_of_ne hab.ne with h | h
      · exact ⟨⟨a, b, hab, h⟩, rfl⟩
      · exact ⟨⟨b, a, hab.symm, h⟩, Subtype.ext Sym2.eq_swap⟩

variable {G}

/-- Two edges are equal when both endpoints of the second are among those of the first. -/
theorem OEdge.eq_of_mem {e f : OEdge G} (h1 : f.src = e.src ∨ f.src = e.tgt)
    (h2 : f.tgt = e.src ∨ f.tgt = e.tgt) : f = e := by
  rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
  · exact absurd (h1.trans h2.symm) f.lt.ne
  · exact OEdge.ext h1 h2
  · exact absurd (h2 ▸ h1 ▸ f.lt) (not_lt.mpr e.lt.le)
  · exact absurd (h1.trans h2.symm) f.lt.ne

variable (G) (K : ℕ)

/-- The index set of the subdivision cover: the vertices of `G`, and `K` pieces on each edge. -/
abbrev CoverIndex : Type _ := V ⊕ (OEdge G × Fin K)

variable {G}

/-- The `m`-th node (`0 ≤ m ≤ K + 1`) of the subdivided edge `e`: its smaller endpoint, then the
`K` pieces of `e` in order, then its larger endpoint. -/
def node (e : OEdge G) (m : ℕ) : CoverIndex G K :=
  if h0 : m = 0 then .inl e.src else if h : m ≤ K then .inr (e, ⟨m - 1, by omega⟩) else .inl e.tgt

variable {K}

/-- The first node of a subdivided edge is its smaller endpoint. -/
theorem node_zero (e : OEdge G) : node K e 0 = .inl e.src := by
  simp only [node, ↓reduceDIte]

/-- The interior nodes of a subdivided edge are its pieces. -/
theorem node_succ (e : OEdge G) (i : Fin K) : node K e (i + 1) = .inr (e, i) := by
  simp only [node, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceDIte,
      Nat.succ_le_of_lt i.isLt, add_tsub_cancel_right, Fin.eta]

/-- The interior nodes of a subdivided edge are its pieces (natural-number index). -/
theorem node_succ' (e : OEdge G) {i : ℕ} (hi : i < K) : node K e (i + 1) = .inr (e, ⟨i, hi⟩) :=
  node_succ e ⟨i, hi⟩

/-- The last node of a subdivided edge is its larger endpoint. -/
theorem node_last (e : OEdge G) : node K e (K + 1) = .inl e.tgt := by
  simp only [node, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceDIte,
      add_le_iff_nonpos_right, nonpos_iff_eq_zero]

/-- A node index is the first, an interior, or the last index. -/
theorem node_index_cases {m : ℕ} (hm : m ≤ K + 1) :
    m = 0 ∨ (∃ i : Fin K, m = i + 1) ∨ m = K + 1 := by
  rcases Nat.eq_zero_or_pos m with h | h
  · exact Or.inl h
  · by_cases h' : m ≤ K
    · exact Or.inr (Or.inl ⟨⟨m - 1, by omega⟩, by simp only; omega⟩)
    · exact Or.inr (Or.inr (by omega))

variable (K)

/-- The nerve of the subdivision cover: consecutive nodes of each subdivided edge. -/
def nerve : SimpleGraph (CoverIndex G K) :=
  SimpleGraph.fromRel fun z w ↦ ∃ e m, m ≤ K ∧ z = node K e m ∧ w = node K e (m + 1)

variable {K}

/-- Adjacency in the nerve: distinct consecutive nodes of a subdivided edge. -/
theorem nerve_adj {z w : CoverIndex G K} : (nerve K).Adj z w ↔ z ≠ w ∧
    ((∃ e m, m ≤ K ∧ z = node K e m ∧ w = node K e (m + 1)) ∨
      ∃ e m, m ≤ K ∧ w = node K e m ∧ z = node K e (m + 1)) :=
  SimpleGraph.fromRel_adj _ _ _

/-- Consecutive nodes of a subdivided edge are distinct. -/
theorem node_ne_succ (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    node K e m ≠ node K e (m + 1) := by
  rcases node_index_cases (by omega : m ≤ K + 1) with rfl | ⟨i, rfl⟩ | rfl
  · rw [node_zero, node_succ' e hK]; simp only [ne_eq, reduceCtorEq, not_false_eq_true]
  · rw [node_succ]
    by_cases hi : (i : ℕ) + 1 < K
    · rw [node_succ' e hi]; simp only [ne_eq, Sum.inr.injEq, Prod.mk.injEq, Fin.ext_iff,
        Nat.left_eq_add, one_ne_zero, and_false, not_false_eq_true]
    · rw [show (i : ℕ) + 1 + 1 = K + 1 by omega, node_last]; simp only [ne_eq, reduceCtorEq,
        not_false_eq_true]
  · omega

/-- Consecutive nodes of a subdivided edge are adjacent in the nerve. -/
theorem nerve_adj_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    (nerve K).Adj (node K e m) (node K e (m + 1)) :=
  nerve_adj.mpr ⟨node_ne_succ hK e hm, Or.inl ⟨e, m, hm, rfl, rfl⟩⟩

/-- Every node of a subdivided edge is reachable from its first node. -/
theorem nerve_reachable_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K + 1) :
    (nerve K).Reachable (node K e 0) (node K e m) := by
  induction m with
  | zero => rfl
  | succ m ih => exact (ih (by omega)).trans (nerve_adj_node hK e (by omega)).reachable

/-- Adjacent vertices of `G` are joined in the nerve. -/
theorem nerve_reachable_of_adj (hK : 1 ≤ K) {a b : V} (hab : G.Adj a b) :
    (nerve K).Reachable (.inl a : CoverIndex G K) (.inl b) := by
  rcases lt_or_gt_of_ne hab.ne with h | h
  · have := nerve_reachable_node hK ⟨a, b, hab, h⟩ (le_refl (K + 1))
    rwa [node_zero, node_last] at this
  · have := nerve_reachable_node hK ⟨b, a, hab.symm, h⟩ (le_refl (K + 1))
    rw [node_zero, node_last] at this
    exact this.symm

/-- Vertices joined by a walk in `G` are joined in the nerve. -/
theorem nerve_reachable_of_reachable (hK : 1 ≤ K) {a b : V} (h : G.Reachable a b) :
    (nerve K).Reachable (.inl a : CoverIndex G K) (.inl b) := by
  obtain ⟨w⟩ := h
  induction w with
  | nil => rfl
  | cons hadj _ ih => exact (nerve_reachable_of_adj hK hadj).trans ih

/-- The nerve of the subdivision cover of a connected graph is connected. -/
theorem nerve_connected (hG : G.Connected) (hK : 1 ≤ K) :
    (nerve K : SimpleGraph (CoverIndex G K)).Connected := by
  obtain ⟨v⟩ := hG.nonempty
  refine (SimpleGraph.connected_iff_exists_forall_reachable _).mpr ⟨.inl v, fun z ↦ ?_⟩
  rcases z with w | ⟨e, i⟩
  · exact nerve_reachable_of_reachable hK (hG.preconnected v w)
  · have := nerve_reachable_node hK e (m := i + 1) (by omega)
    rw [node_zero, node_succ] at this
    exact (nerve_reachable_of_reachable hK (hG.preconnected v e.src)).trans this

variable (K)

/-- A code recovering, from the two ends of an edge of the nerve, the subdivided edge and the
position of the edge on it. -/
def edgeCode : CoverIndex G K → CoverIndex G K → Option (OEdge G × ℕ)
  | .inl _, .inl _ => none
  | .inl v, .inr (e, _) => some (e, if v = e.src then 0 else K)
  | .inr (e, _), .inl v => some (e, if v = e.src then 0 else K)
  | .inr (e, i), .inr (f, j) => if e = f then some (e, min (i : ℕ) j + 1) else none

variable {K}

/-- The edge code is symmetric. -/
theorem edgeCode_comm (z w : CoverIndex G K) : edgeCode K z w = edgeCode K w z := by
  rcases z with v | ⟨e, i⟩ <;> rcases w with u | ⟨f, j⟩
  · rfl
  · rfl
  · rfl
  · by_cases h : e = f
    · subst h; simp only [edgeCode, ↓reduceIte, min_comm]
    · simp only [edgeCode, h, ↓reduceIte, Ne.symm h]

/-- The edge code recovers a subdivided edge and a position on it. -/
theorem edgeCode_node (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    edgeCode K (node K e m) (node K e (m + 1)) = some (e, m) := by
  rcases node_index_cases (by omega : m ≤ K + 1) with rfl | ⟨i, rfl⟩ | rfl
  · rw [node_zero, node_succ' e hK]; simp only [edgeCode, ↓reduceIte]
  · rw [node_succ]
    by_cases hi : (i : ℕ) + 1 < K
    · rw [node_succ' e hi]; simp only [edgeCode, ↓reduceIte, le_add_iff_nonneg_right, zero_le,
        inf_of_le_left]
    · rw [show (i : ℕ) + 1 + 1 = K + 1 by omega, node_last]
      simp only [edgeCode, e.lt.ne', ↓reduceIte, show (i : ℕ) + 1 = K by omega]
  · omega

/-- The edges of the nerve, indexed by a subdivided edge and a position on it. -/
def nerveEdge (hK : 1 ≤ K) (p : OEdge G × Fin (K + 1)) :
    (nerve K : SimpleGraph (CoverIndex G K)).edgeSet :=
  ⟨s(node K p.1 p.2, node K p.1 (p.2 + 1)), nerve_adj_node hK p.1 (Nat.lt_succ_iff.mp p.2.isLt)⟩

/-- The indexing of the edges of the nerve is a bijection. -/
theorem nerveEdge_bijective (hK : 1 ≤ K) : Bijective (nerveEdge (G := G) hK) := by
  constructor
  · rintro ⟨e, m⟩ ⟨f, n⟩ h
    have hc1 := edgeCode_node hK e (Nat.lt_succ_iff.mp m.isLt)
    have hc2 := edgeCode_node hK f (Nat.lt_succ_iff.mp n.isLt)
    rcases Sym2.eq_iff.mp (congrArg Subtype.val h) with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [h1, h2, hc2] at hc1
      simp only [Option.some.injEq, Prod.mk.injEq] at hc1
      exact Prod.ext hc1.1.symm (Fin.ext hc1.2.symm)
    · rw [h1, h2, edgeCode_comm, hc2] at hc1
      simp only [Option.some.injEq, Prod.mk.injEq] at hc1
      exact Prod.ext hc1.1.symm (Fin.ext hc1.2.symm)
  · rintro ⟨s, hs⟩
    induction s using Sym2.ind with
    | _ z w =>
      obtain ⟨-, ⟨e, m, hm, rfl, rfl⟩ | ⟨e, m, hm, rfl, rfl⟩⟩ := nerve_adj.mp hs
      · exact ⟨(e, ⟨m, by omega⟩), rfl⟩
      · exact ⟨(e, ⟨m, by omega⟩), Subtype.ext Sym2.eq_swap⟩

/-- The nerve of the subdivision cover of a tree is a tree. -/
theorem isTree_nerve [Finite V] (hG : G.IsTree) (hK : 1 ≤ K) :
    (nerve K : SimpleGraph (CoverIndex G K)).IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨nerve_connected hG.connected hK, ?_⟩
  have hE := hG.ncard_edgeSet_add_one
  rw [← Nat.card_coe_set_eq, ← card_oedge] at hE
  rw [← Nat.card_congr (Equiv.ofBijective _ (nerveEdge_bijective hK)), Nat.card_prod,
    Nat.card_sum, Nat.card_prod, Nat.card_fin, Nat.card_fin, ← hE]
  ring

variable (K)

/-- The members of the subdivision cover, as subsets of `V → ℝ`: for a vertex `v`, the points
whose `v`-coordinate exceeds `K / (K + 1)`; for the `i`-th piece of an edge `e`, the points
positive at both ends of `e` whose coordinate at the larger end is within `1 / (K + 1)` of
`(i + 1) / (K + 1)`. -/
def coverSet : CoverIndex G K → Set (V → ℝ)
  | .inl v => {x | (K : ℝ) < (K + 1) * x v}
  | .inr (e, i) => {x | 0 < x e.src ∧ 0 < x e.tgt ∧ |(K + 1 : ℝ) * x e.tgt - ((i : ℕ) + 1)| < 1}

variable {K}

/-- The members of the subdivision cover are open. -/
theorem isOpen_coverSet (z : CoverIndex G K) : IsOpen (coverSet K z) := by
  rcases z with v | ⟨e, i⟩
  · change IsOpen {x : V → ℝ | (K : ℝ) < (K + 1) * x v}
    exact isOpen_lt continuous_const (by fun_prop)
  · change IsOpen {x : V → ℝ | 0 < x e.src ∧ 0 < x e.tgt ∧
      |(K + 1 : ℝ) * x e.tgt - ((i : ℕ) + 1)| < 1}
    exact (isOpen_lt continuous_const (continuous_apply _)).inter
      ((isOpen_lt continuous_const (continuous_apply _)).inter
        (isOpen_lt (((continuous_const.mul (continuous_apply e.tgt)).sub
          continuous_const).abs) continuous_const))

/-- A vertex point lies only in the member of its vertex. -/
theorem single_mem_coverSet_iff (v : V) (z : CoverIndex G K) :
    (Pi.single v 1 : V → ℝ) ∈ coverSet K z ↔ z = .inl v := by
  rcases z with w | ⟨e, i⟩
  · change (K : ℝ) < (K + 1) * (Pi.single v 1 : V → ℝ) w ↔ _
    by_cases h : w = v
    · subst h; simp only [Pi.single_eq_same, mul_one, lt_add_iff_pos_right, zero_lt_one]
    · rw [Pi.single_eq_of_ne h, mul_zero]
      simp only [Sum.inl.injEq, h, iff_false, not_lt]
      exact Nat.cast_nonneg K
  · simp only [reduceCtorEq, iff_false]
    rintro ⟨h1, h2, -⟩
    exact e.lt.ne ((eq_of_single_pos h1).trans (eq_of_single_pos h2).symm)

/-- The members containing an interior point of the segment of `e` at parameter `t` are the nodes
`m` of `e` with `(K + 1) t` within `1` of `m`. -/
theorem segPoint_mem_coverSet_iff (hK : 1 ≤ K) (e : OEdge G) {t : ℝ} (ht0 : 0 < t)
    (ht1 : t < 1) (z : CoverIndex G K) :
    segPoint e.src e.tgt t ∈ coverSet K z ↔
      ∃ m ≤ K + 1, z = node K e m ∧ |(K + 1 : ℝ) * t - m| < 1 := by
  have hne : e.src ≠ e.tgt := e.lt.ne
  have hK' : (1 : ℝ) ≤ K := by exact_mod_cast hK
  have hNt : 0 < (K + 1 : ℝ) * t := by positivity
  have hNt1 : (K + 1 : ℝ) * t < K + 1 := mul_lt_of_lt_one_right (by positivity) ht1
  have hring : (K + 1 : ℝ) * (1 - t) = (K + 1) - (K + 1) * t := by ring
  constructor
  · rcases z with w | ⟨f, i⟩
    · intro hw
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t w at hw
      by_cases h1 : w = e.src
      · subst h1
        rw [segPoint_apply_left hne] at hw
        refine ⟨0, by omega, (node_zero e).symm, ?_⟩
        rw [abs_lt]; push_cast; constructor <;> linarith
      by_cases h2 : w = e.tgt
      · subst h2
        rw [segPoint_apply_right hne] at hw
        refine ⟨K + 1, le_refl _, (node_last e).symm, ?_⟩
        rw [abs_lt]; push_cast; constructor <;> linarith
      · rw [segPoint_apply_of_ne h1 h2, mul_zero] at hw
        exact absurd hw (not_lt.mpr (Nat.cast_nonneg K))
    · rintro ⟨h1, h2, h3⟩
      obtain rfl := OEdge.eq_of_mem (eq_or_eq_of_segPoint_pos h1) (eq_or_eq_of_segPoint_pos h2)
      refine ⟨i + 1, by omega, (node_succ f i).symm, ?_⟩
      rw [segPoint_apply_right hne] at h3
      push_cast
      exact h3
  · rintro ⟨m, hm, rfl, habs⟩
    rw [abs_lt] at habs
    rcases node_index_cases hm with rfl | ⟨i, rfl⟩ | rfl
    · rw [node_zero]
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t e.src
      rw [segPoint_apply_left hne]
      push_cast at habs
      linarith
    · rw [node_succ]
      push_cast at habs
      refine ⟨?_, ?_, ?_⟩
      · rw [segPoint_apply_left hne]; linarith
      · rw [segPoint_apply_right hne]; linarith
      · rw [segPoint_apply_right hne, abs_lt]; exact habs
    · rw [node_last]
      change (K : ℝ) < (K + 1) * segPoint e.src e.tgt t e.tgt
      rw [segPoint_apply_right hne]
      push_cast at habs
      linarith

/-- `segPoint_mem_coverSet_iff` in terms of the rescaled parameter `s = (K + 1) t`. -/
theorem segPoint_div_mem_coverSet_iff (hK : 1 ≤ K) (e : OEdge G) {s : ℝ} (hs0 : 0 < s)
    (hs1 : s < K + 1) (z : CoverIndex G K) :
    segPoint e.src e.tgt (s / (K + 1)) ∈ coverSet K z ↔
      ∃ m ≤ K + 1, z = node K e m ∧ |s - m| < 1 := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  rw [segPoint_mem_coverSet_iff hK e (div_pos hs0 hN) ((div_lt_one hN).mpr hs1),
    mul_div_cancel₀ s hN.ne']

/-- Two naturals within distance `1` of a common real number differ by less than `2`. -/
theorem lt_add_two_of_abs_sub_lt {s : ℝ} {m n : ℕ} (hm : |s - m| < 1) (hn : |s - n| < 1) :
    m < n + 2 := by
  rw [abs_lt] at hm hn
  have : (m : ℝ) < ((n + 2 : ℕ) : ℝ) := by push_cast; linarith
  exact_mod_cast this

variable [Fintype V]

/-- Every point of the realization is a vertex point or an interior point of the segment of an
ordered edge. -/
theorem eq_single_or_segPoint_oedge {x : V → ℝ} (hx : x ∈ realization G) :
    (∃ v, x = Pi.single v 1) ∨
      ∃ (e : OEdge G) (t : ℝ), 0 < t ∧ t < 1 ∧ x = segPoint e.src e.tgt t := by
  rcases eq_single_or_segPoint hx with h | ⟨a, b, hab, h0, h1, hxe⟩
  · exact Or.inl h
  set t := x b
  clear_value t
  subst hxe
  rcases eq_or_lt_of_le h0 with rfl | h0
  · exact Or.inl ⟨a, segPoint_zero a b⟩
  rcases eq_or_lt_of_le h1 with rfl | h1
  · exact Or.inl ⟨b, segPoint_one a b⟩
  rcases lt_or_gt_of_ne hab.ne with h | h
  · exact Or.inr ⟨⟨a, b, hab, h⟩, t, h0, h1, rfl⟩
  · exact Or.inr ⟨⟨b, a, hab.symm, h⟩, 1 - t, by linarith, by linarith, segPoint_comm a b t⟩

/-- A point of the realization positive at both ends of an ordered edge lies on its segment. -/
theorem eq_segPoint_of_pos {x : V → ℝ} (hx : x ∈ realization G) {e : OEdge G}
    (h1 : 0 < x e.src) (h2 : 0 < x e.tgt) : x = segPoint e.src e.tgt (x e.tgt) := by
  rcases eq_single_or_segPoint_oedge hx with ⟨v, rfl⟩ | ⟨f, t, -, -, rfl⟩
  · exact absurd ((eq_of_single_pos h1).trans (eq_of_single_pos h2).symm) e.lt.ne
  · obtain rfl := OEdge.eq_of_mem (eq_or_eq_of_segPoint_pos h1) (eq_or_eq_of_segPoint_pos h2)
    rw [segPoint_apply_right e.lt.ne]

variable (K)

/-- The subdivision cover of the realization. -/
def cover (z : CoverIndex G K) : Set (Realization G) :=
  Subtype.val ⁻¹' coverSet K z

variable {K}

/-- The members of the subdivision cover are nonempty. -/
theorem nonempty_cover (hK : 1 ≤ K) (z : CoverIndex G K) : (cover K z).Nonempty := by
  rcases z with v | ⟨e, i⟩
  · exact ⟨vertex G v, (single_mem_coverSet_iff (G := G) v _).mpr rfl⟩
  · have hN : (0 : ℝ) < K + 1 := by positivity
    have hi : ((i : ℕ) : ℝ) + 1 < K + 1 := by
      have := i.isLt
      have : ((i : ℕ) : ℝ) < K := by exact_mod_cast this
      linarith
    have hs0 : (0 : ℝ) < (i : ℕ) + 1 := by positivity
    refine ⟨⟨segPoint e.src e.tgt (((i : ℕ) + 1) / (K + 1)),
      segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hi).le⟩, ?_⟩
    refine (segPoint_div_mem_coverSet_iff hK e hs0 hi _).mpr ⟨i + 1, by omega,
      (node_succ e i).symm, ?_⟩
    push_cast
    simp only [sub_self, abs_zero, zero_lt_one]

/-- The subdivision cover covers the realization. -/
theorem iUnion_cover (hK : 1 ≤ K) : ⋃ z, cover (G := G) K z = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
  · refine ⟨.inl v, ?_⟩
    change x.val ∈ coverSet (G := G) K (.inl v)
    rw [hv]
    exact (single_mem_coverSet_iff v _).mpr rfl
  · have hN : 0 ≤ (K + 1 : ℝ) * t := by positivity
    have hlt : (K + 1 : ℝ) * t < K + 1 := mul_lt_of_lt_one_right (by positivity) ht1
    set m := ⌊(K + 1 : ℝ) * t⌋₊
    have hm1 : (m : ℝ) ≤ (K + 1) * t := Nat.floor_le hN
    have hm2 : (K + 1 : ℝ) * t < m + 1 := Nat.lt_floor_add_one _
    have hmK : m ≤ K + 1 := by
      have : (m : ℝ) < ((K + 1 : ℕ) : ℝ) := by push_cast; linarith
      exact_mod_cast this.le
    refine ⟨node K e m, ?_⟩
    change x.val ∈ coverSet (G := G) K (node K e m)
    rw [hxe]
    refine (segPoint_mem_coverSet_iff hK e ht0 ht1 _).mpr ⟨m, hmK, rfl, ?_⟩
    rw [abs_lt]
    constructor <;> linarith

/-- The members of consecutive nodes of a subdivided edge meet. -/
theorem cover_inter_node_nonempty (hK : 1 ≤ K) (e : OEdge G) {m : ℕ} (hm : m ≤ K) :
    (cover K (node K e m) ∩ cover K (node K e (m + 1))).Nonempty := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  have hs0 : (0 : ℝ) < m + 1 / 2 := by positivity
  have hs1 : (m : ℝ) + 1 / 2 < K + 1 := by
    have : (m : ℝ) ≤ K := by exact_mod_cast hm
    linarith
  refine ⟨⟨segPoint e.src e.tgt ((m + 1 / 2) / (K + 1)),
    segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hs1).le⟩, ?_, ?_⟩
  · refine (segPoint_div_mem_coverSet_iff hK e hs0 hs1 _).mpr ⟨m, by omega, rfl, ?_⟩
    rw [abs_lt]; constructor <;> linarith
  · refine (segPoint_div_mem_coverSet_iff hK e hs0 hs1 _).mpr ⟨m + 1, by omega, rfl, ?_⟩
    rw [abs_lt]; push_cast; constructor <;> linarith

/-- The subdivision cover of the realization of a tree is a tree cover with nerve `nerve K`. -/
theorem isTreeCover_cover (hG : G.IsTree) (hK : 1 ≤ K) :
    IsTreeCover (nerve K) (cover (G := G) K) where
  isTree := isTree_nerve hG hK
  isOpen z := continuous_subtypeVal.isOpen_preimage _ (isOpen_coverSet z)
  nonempty := nonempty_cover hK
  iUnion_eq := iUnion_cover hK
  adj_iff z w hzw := by
    constructor
    · intro h
      obtain ⟨-, ⟨e, m, hm, rfl, rfl⟩ | ⟨e, m, hm, rfl, rfl⟩⟩ := nerve_adj.mp h
      · exact cover_inter_node_nonempty hK e hm
      · rw [inter_comm]; exact cover_inter_node_nonempty hK e hm
    · rintro ⟨x, hxz, hxw⟩
      change x.val ∈ coverSet K z at hxz
      change x.val ∈ coverSet K w at hxw
      rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
      · rw [hv, single_mem_coverSet_iff] at hxz hxw
        exact absurd (hxz.trans hxw.symm) hzw
      · rw [hxe, segPoint_mem_coverSet_iff hK e ht0 ht1] at hxz hxw
        obtain ⟨m, hm, rfl, h1⟩ := hxz
        obtain ⟨n, hn, rfl, h2⟩ := hxw
        have hmn : m ≠ n := by rintro rfl; exact hzw rfl
        have := lt_add_two_of_abs_sub_lt h1 h2
        have := lt_add_two_of_abs_sub_lt h2 h1
        refine nerve_adj.mpr ⟨hzw, ?_⟩
        rcases (by omega : n = m + 1 ∨ m = n + 1) with rfl | rfl
        · exact Or.inl ⟨e, m, by omega, rfl, rfl⟩
        · exact Or.inr ⟨e, n, by omega, rfl, rfl⟩
  inter_inter_eq_empty z₁ z₂ z₃ h12 h23 h13 := by
    refine eq_empty_of_forall_notMem fun x ⟨⟨hx1, hx2⟩, hx3⟩ ↦ ?_
    change x.val ∈ coverSet K _ at hx1 hx2 hx3
    rcases eq_single_or_segPoint_oedge x.property with ⟨v, hv⟩ | ⟨e, t, ht0, ht1, hxe⟩
    · rw [hv, single_mem_coverSet_iff] at hx1 hx2
      exact h12 (hx1.trans hx2.symm)
    · rw [hxe, segPoint_mem_coverSet_iff hK e ht0 ht1] at hx1 hx2 hx3
      obtain ⟨m₁, -, rfl, h1⟩ := hx1
      obtain ⟨m₂, -, rfl, h2⟩ := hx2
      obtain ⟨m₃, -, rfl, h3⟩ := hx3
      have := lt_add_two_of_abs_sub_lt h1 h2
      have := lt_add_two_of_abs_sub_lt h2 h1
      have := lt_add_two_of_abs_sub_lt h1 h3
      have := lt_add_two_of_abs_sub_lt h3 h1
      have := lt_add_two_of_abs_sub_lt h2 h3
      have := lt_add_two_of_abs_sub_lt h3 h2
      have h12' : m₁ ≠ m₂ := by rintro rfl; exact h12 rfl
      have h23' : m₂ ≠ m₃ := by rintro rfl; exact h23 rfl
      have h13' : m₁ ≠ m₃ := by rintro rfl; exact h13 rfl
      omega

/-- Every member of the subdivision cover lies in a ball of radius `1 / (K + 1)`. -/
theorem cover_subset_ball (z : CoverIndex G K) :
    ∃ y : Realization G, cover K z ⊆ Metric.ball y (1 / (K + 1)) := by
  have hN : (0 : ℝ) < K + 1 := by positivity
  rcases z with v | ⟨e, i⟩
  · refine ⟨vertex G v, fun x hx ↦ ?_⟩
    change (K : ℝ) < (K + 1) * x.val v at hx
    have h1 : 1 - x.val v < 1 / (K + 1) := by
      rw [lt_div_iff₀ hN]
      linarith
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff (by positivity)]
    intro u
    rw [Real.dist_eq, coe_vertex]
    by_cases hu : u = v
    · subst hu
      rw [Pi.single_eq_same, abs_of_nonpos (by linarith [le_one_of_mem_realization x.property u])]
      linarith
    · rw [Pi.single_eq_of_ne hu, sub_zero, abs_of_nonneg (x.property.1 u)]
      linarith [add_le_one_of_mem_realization x.property hu]
  · have hs0 : (0 : ℝ) < (i : ℕ) + 1 := by positivity
    have hi : ((i : ℕ) : ℝ) + 1 < K + 1 := by
      have := i.isLt
      have : ((i : ℕ) : ℝ) < K := by exact_mod_cast this
      linarith
    set t₀ : ℝ := ((i : ℕ) + 1) / (K + 1) with ht₀
    have hNt₀ : (K + 1 : ℝ) * t₀ = (i : ℕ) + 1 := mul_div_cancel₀ _ hN.ne'
    refine ⟨⟨segPoint e.src e.tgt t₀,
      segPoint_mem_realization e.adj (div_pos hs0 hN).le ((div_lt_one hN).mpr hi).le⟩,
      fun x hx ↦ ?_⟩
    obtain ⟨h1, h2, h3⟩ := hx
    have hxe := eq_segPoint_of_pos x.property h1 h2
    set t := x.val e.tgt
    have ht : |t - t₀| < 1 / (K + 1) := by
      rw [lt_div_iff₀ hN]
      have heq : (K + 1 : ℝ) * t - ((i : ℕ) + 1) = (t - t₀) * (K + 1) := by
        linear_combination hNt₀
      rwa [heq, abs_mul, abs_of_pos hN] at h3
    rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff (by positivity)]
    intro u
    rw [Real.dist_eq, hxe]
    have hne := e.lt.ne
    by_cases hu1 : u = e.src
    · subst hu1
      simp only [segPoint_apply_left hne]
      rw [show 1 - t - (1 - t₀) = -(t - t₀) by ring, abs_neg]
      exact ht
    by_cases hu2 : u = e.tgt
    · subst hu2
      simpa only [segPoint_apply_right hne] using ht
    · simp only [segPoint_apply_of_ne hu1 hu2, sub_zero, abs_zero]
      positivity

end TreeCovers

/-- The realization of a finite tree has tree covers refining all of its finite open covers. -/
theorem hasTreeCovers_realization [Fintype V]
    {G : SimpleGraph V} (hG : G.IsTree) : HasTreeCovers (Realization G) := by
  let _ : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  refine hasTreeCovers_of_forall_ball fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hK : 1 ≤ n + 1 := by omega
  let e := (Finite.equivFin (CoverIndex G (n + 1))).symm
  refine ⟨_, (nerve (n + 1)).comap e, cover (n + 1) ∘ e,
    (isTreeCover_cover hG hK).comap_equiv e, fun j ↦ ?_⟩
  obtain ⟨y, hy⟩ := cover_subset_ball (e j)
  refine ⟨y, hy.trans (Metric.ball_subset_ball ?_)⟩
  have : 1 / (((n + 1 : ℕ) : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by push_cast; linarith)
  linarith

end TopologyByExample.TreeLike

end
end _Consolidated_010

-- Source: TreeLike/TreeCoverOfRefinement.lean
section _Consolidated_011

/-!
# Tree refinements give tree covers

This is the converse of `hasTreeRefinements_of_treeCovers`. A refinement indexed by `Fin m` with no
triple intersections, a connected nerve and exactly `m - 1` meeting pairs is a tree cover for the
graph on `Fin m` in which distinct indices are adjacent when their members meet: that graph is
connected and has `m - 1` edges on `m` vertices, so it is a tree
(`hasTreeCovers_of_hasTreeRefinements`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {X : Type*}

/-- The nerve graph of a family of sets: distinct indices are adjacent when their sets meet. -/
def nerveGraph {ι : Type*} (U : ι → Set X) : SimpleGraph ι where
  Adj a b := a ≠ b ∧ (U a ∩ U b).Nonempty
  symm := ⟨fun a b h ↦ ⟨h.1.symm, by rw [inter_comm]; exact h.2⟩⟩
  loopless := ⟨fun a h ↦ h.1 rfl⟩

/-- A chain of consecutively meeting sets joins its endpoints in the nerve graph. -/
theorem reachable_of_chain {ι : Type*} (U : ι → Set X) {l : ℕ} (p : Fin (l + 1) → ι)
    (hp : ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) :
    ∀ i (hi : i < l + 1), (nerveGraph U).Reachable (p ⟨0, Nat.zero_lt_succ l⟩) (p ⟨i, hi⟩) := by
  intro i
  induction i with
  | zero => intro _; rfl
  | succ i ih =>
    intro hi
    refine (ih (by omega)).trans ?_
    have h := hp ⟨i, by omega⟩
    simp only [Fin.castSucc_mk, Fin.succ_mk] at h
    by_cases he : p ⟨i, by omega⟩ = p ⟨i + 1, hi⟩
    · rw [he]
    · exact SimpleGraph.Adj.reachable ⟨he, h⟩

/-- A space with tree refinements (indexed by `Fin m`) has tree covers. -/
theorem hasTreeCovers_of_hasTreeRefinements [TopologicalSpace X] (h : HasTreeRefinements X) :
    HasTreeCovers X := by
  classical
  intro k W hWo hWc
  obtain ⟨m, U, hm, hU, hcov, htri, hchain, hcard⟩ := h k W hWo hWc
  refine ⟨Fin m, inferInstance, nerveGraph U, U, ⟨?_, fun j ↦ (hU j).1, fun j ↦ (hU j).2.1,
    hcov, fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, htri⟩, fun j ↦ (hU j).2.2⟩
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨?_, ?_⟩
  · have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
    refine SimpleGraph.Connected.mk fun a b ↦ ?_
    obtain ⟨l, p, hp0, hpl, hp⟩ := hchain a b
    rw [← hp0, ← hpl]
    exact reachable_of_chain U p hp l (Nat.lt_succ_self l)
  · have key : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard =
        (nerveGraph U).edgeSet.ncard := by
      refine Set.ncard_congr (fun e _ ↦ s(e.1, e.2)) ?_ ?_ ?_
      · rintro ⟨a, b⟩ ⟨hab, hn⟩
        exact ⟨hab.ne, hn⟩
      · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨hab, -⟩ ⟨hcd, -⟩ hs
        rcases Sym2.eq_iff.mp hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rfl
        · exact absurd (hab.trans hcd) (lt_irrefl _)
      · intro s hs
        induction s using Sym2.ind with
        | _ a b =>
          have hadj : (nerveGraph U).Adj a b := hs
          rcases lt_or_gt_of_ne hadj.1 with hab | hba
          · exact ⟨(a, b), ⟨hab, hadj.2⟩, rfl⟩
          · exact ⟨(b, a), ⟨hba, hadj.symm.2⟩, Sym2.eq_swap⟩
    rw [Nat.card_coe_set_eq, ← key, hcard, Nat.card_eq_fintype_card, Fintype.card_fin]
    omega

end TopologyByExample.TreeLike

end
end _Consolidated_011

-- Source: TreeLike/PeriodicPointFree/Arcs.lean
section _Consolidated_012

/-!
# Arcs through the threads with coordinate `0` equal to `1 / 2`

On the unit interval the fold `gfold n` is affine on each lap `[m / n, (m + 1) / n]`, increasing
for `m` even and decreasing for `m` odd; `lapPoint n m s` is the point of the lap `m` at which it
takes the value `s`. A thread `a` of the base with coordinate `0` equal to `1 / 2` has every
coordinate at the centre of a lap of the composite fold (`coord_eq_lapPoint`). Moving every
coordinate along its lap gives the arc map `arc s a`: a thread with coordinate `0` equal to `s`,
continuous in `(s, a)`, with `arc (1 / 2) a = a`. Its ends are `eEnd a` (coordinate `0` equal to
`0`) and `dEnd a`.

The doubling fold `gmap` sends each half of such an arc onto another arc
(`gmap_arc_of_le`, `gmap_arc_of_ge`), through the threads `gm a` and `gp a`. The arc through `a`
meets the endpoint `e` only at its end `eEnd a`, and only for `a = a0` (`arc_eq_e_iff`); arcs
through distinct threads are disjoint away from their ends (`arc_inj_of_pos_of_lt_one`).

Finally, for a thread `y ≠ e`, `i0 y` is the first level with an interior coordinate. Two distinct
threads `a ≠ a'` with the same end `eEnd a = eEnd a'` lie on opposite sides of it at that level
(`side_ne`), so the end and the side determine the thread; the level and the side are locally
constant away from `a0`, and the level tends to infinity at `a0` (`eventually_le_i0`).

This follows the arcs of P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §§2-3, here with bonds of varying degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real Filter Topology TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic on laps -/

private theorem fold_add_two_mul_int (y : ℝ) (k : ℤ) : fold (y + 2 * k) = fold y := by
  apply fold_eq_of_cos_eq
  rw [show π * (y + 2 * k) = π * y + k * (2 * π) by ring, cos_add_int_mul_two_pi]

private theorem fold_neg_arcs (y : ℝ) : fold (-y) = fold y := by
  apply fold_eq_of_cos_eq
  rw [mul_neg, cos_neg]

/-- On the interval `[k, k + 1]` the fold is affine: increasing for `k` even, decreasing for `k`
odd. -/
theorem fold_eq_of_mem_Icc (k : ℕ) {y : ℝ} (h1 : (k : ℝ) ≤ y) (h2 : y ≤ k + 1) :
    fold y = 1 / 2 + (-1) ^ k * (y - k - 1 / 2) := by
  rcases Nat.even_or_odd k with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · rw [Even.neg_one_pow ⟨j, rfl⟩]
    have h := fold_add_two_mul_int (y - 2 * j) j
    rw [show y - 2 * (j : ℝ) + 2 * ((j : ℤ) : ℝ) = y by push_cast; ring] at h
    push_cast at h1 h2 ⊢
    rw [h, fold_of_mem ⟨by linarith, by linarith⟩]
    ring
  · rw [Odd.neg_one_pow ⟨j, rfl⟩]
    have h := fold_add_two_mul_int (-y) (j + 1)
    rw [fold_neg_arcs] at h
    push_cast at h1 h2 h ⊢
    rw [← h, fold_of_mem ⟨by linarith, by linarith⟩]
    ring

private theorem neg_one_pow_sq_arcs (m : ℕ) : ((-1 : ℝ) ^ m) ^ 2 = 1 := by
  rw [← pow_mul, mul_comm, pow_mul]
  norm_num

/-- The point of the lap `[m / n, (m + 1) / n]` at which the fold of degree `n` takes the value
`s`. -/
def lapPoint (n m : ℕ) (s : ℝ) : ℝ := (m + 1 / 2 + (-1) ^ m * (s - 1 / 2)) / n

/-- The defining formula of `lapPoint`, multiplied out. -/
theorem mul_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) (s : ℝ) :
    (n : ℝ) * lapPoint n m s = m + 1 / 2 + (-1) ^ m * (s - 1 / 2) := by
  rw [lapPoint, mul_div_cancel₀]
  exact_mod_cast hn.ne'

/-- `lapPoint n m s` lies in the lap `[m / n, (m + 1) / n]`. -/
theorem lapPoint_bounds {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (hs : s ∈ unitInterval) :
    (m : ℝ) ≤ n * lapPoint n m s ∧ (n : ℝ) * lapPoint n m s ≤ m + 1 := by
  rw [mul_lapPoint hn]
  rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> constructor <;> linarith [hs.1, hs.2]

/-- For `0 < s < 1`, `lapPoint n m s` lies in the interior of the lap `[m / n, (m + 1) / n]`. -/
theorem lapPoint_bounds_strict {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    (m : ℝ) < n * lapPoint n m s ∧ (n : ℝ) * lapPoint n m s < m + 1 := by
  rw [mul_lapPoint hn]
  rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> constructor <;> linarith

/-- `lapPoint n m s` lies in the unit interval when `m < n`. -/
theorem lapPoint_mem_unitInterval {n m : ℕ} (hn : 0 < n) (hm : m < n) {s : ℝ}
    (hs : s ∈ unitInterval) : lapPoint n m s ∈ unitInterval := by
  have hb := lapPoint_bounds hn m hs
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hm' : (m : ℝ) + 1 ≤ n := by exact_mod_cast hm
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  constructor
  · exact le_of_mul_le_mul_left (by rw [mul_zero]; linarith) hn'
  · exact le_of_mul_le_mul_left (by rw [mul_one]; linarith) hn'

/-- The fold of degree `n` sends `lapPoint n m s` to `s`. -/
theorem fold_mul_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) {s : ℝ} (hs : s ∈ unitInterval) :
    fold (n * lapPoint n m s) = s := by
  have hb := lapPoint_bounds hn m hs
  rw [fold_eq_of_mem_Icc m hb.1 hb.2, mul_lapPoint hn]
  linear_combination (s - 1 / 2) * neg_one_pow_sq_arcs m

/-- The fold of degree `n` is injective on each lap: a point of the lap `m` at which it takes the
value `s` is `lapPoint n m s`. -/
theorem eq_lapPoint {n m : ℕ} (hn : 0 < n) {t s : ℝ} (h1 : (m : ℝ) ≤ n * t)
    (h2 : (n : ℝ) * t ≤ m + 1) (h : fold (n * t) = s) : t = lapPoint n m s := by
  rw [fold_eq_of_mem_Icc m h1 h2] at h
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [lapPoint, eq_div_iff hn']
  linear_combination (-1) ^ m * h - (n * t - m - 1 / 2) * neg_one_pow_sq_arcs m

/-- Points of the interiors of two laps with the same fold value lie in the same lap. -/
theorem lapPoint_inj {n m m' : ℕ} (hn : 0 < n) {s : ℝ} (h0 : 0 < s) (h1 : s < 1)
    (h : lapPoint n m s = lapPoint n m' s) : m = m' := by
  have hb := lapPoint_bounds_strict hn m h0 h1
  have hb' := lapPoint_bounds_strict hn m' h0 h1
  rw [h] at hb
  have e1 : (m : ℝ) < m' + 1 := hb.1.trans hb'.2
  have e2 : (m' : ℝ) < m + 1 := hb'.1.trans hb.2
  have e1' : m < m' + 1 := by exact_mod_cast e1
  have e2' : m' < m + 1 := by exact_mod_cast e2
  omega

/-- Lap centres determine their laps. -/
theorem lapPoint_half_inj {n m m' : ℕ} (hn : 0 < n)
    (h : lapPoint n m (1 / 2) = lapPoint n m' (1 / 2)) : m = m' :=
  lapPoint_inj hn (by norm_num) (by norm_num) h

/-- The fold maps each lap of degree `n` (of any index) affinely onto a lap of index below `n`. -/
theorem exists_fold_lapPoint {n : ℕ} (hn : 0 < n) (M : ℕ) :
    ∃ m < n, ∀ s ∈ unitInterval, fold (lapPoint n M s) = lapPoint n m s := by
  obtain ⟨k, r, hr, rfl⟩ : ∃ k r, r < n ∧ M = n * k + r :=
    ⟨M / n, M % n, Nat.mod_lt _ hn, (Nat.div_add_mod M n).symm⟩
  obtain ⟨c, rfl⟩ : ∃ c, n = r + 1 + c := ⟨n - (r + 1), by omega⟩
  have hn' : (0 : ℝ) < r + 1 + c := by positivity
  have hsplit : ∀ s, lapPoint (r + 1 + c) ((r + 1 + c) * k + r) s =
      (k : ℝ) + (r + 1 / 2 + (-1) ^ ((r + 1 + c) * k + r) * (s - 1 / 2)) / (r + 1 + c) := by
    intro s
    simp only [lapPoint]
    push_cast
    field_simp
    ring
  have hu : ∀ (ε : ℝ), (ε = 1 ∨ ε = -1) → ∀ s ∈ unitInterval,
      (0 : ℝ) ≤ (r + 1 / 2 + ε * (s - 1 / 2)) / (r + 1 + c) ∧
      (r + 1 / 2 + ε * (s - 1 / 2)) / (r + 1 + c) ≤ 1 := by
    intro ε hε s hs
    have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
    have hc0 : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    constructor
    · apply div_nonneg _ hn'.le
      rcases hε with rfl | rfl <;> linarith [hs.1, hs.2]
    · rw [div_le_one hn']
      rcases hε with rfl | rfl <;> linarith [hs.1, hs.2]
  rcases Nat.even_or_odd k with ⟨j, rfl⟩ | ⟨j, rfl⟩
  · refine ⟨r, by omega, fun s hs ↦ ?_⟩
    have hpow : (-1 : ℝ) ^ ((r + 1 + c) * (j + j) + r) = (-1) ^ r := by
      rw [pow_add, show (r + 1 + c) * (j + j) = 2 * ((r + 1 + c) * j) by ring, pow_mul]
      norm_num
    rw [hsplit, hpow]
    obtain ⟨u0, u1⟩ := hu _ (neg_one_pow_eq_or ℝ r) s hs
    rw [fold_eq_of_mem_Icc (j + j) (by linarith) (by push_cast; linarith),
      Even.neg_one_pow ⟨j, rfl⟩, lapPoint]
    push_cast
    ring
  · refine ⟨c, by omega, fun s hs ↦ ?_⟩
    have hpow : (-1 : ℝ) ^ ((r + 1 + c) * (2 * j + 1) + r) = -(-1) ^ c := by
      rw [show (r + 1 + c) * (2 * j + 1) + r = 2 * ((r + 1 + c) * j + r) + 1 + c by ring,
        pow_add, pow_add, pow_mul]
      norm_num
    rw [hsplit, hpow]
    have hε : -(-1 : ℝ) ^ c = 1 ∨ -(-1 : ℝ) ^ c = -1 := by
      rcases neg_one_pow_eq_or ℝ c with h | h <;> rw [h] <;> norm_num
    obtain ⟨u0, u1⟩ := hu _ hε s hs
    rw [fold_eq_of_mem_Icc (2 * j + 1) (by push_cast; linarith) (by push_cast; linarith),
      Odd.neg_one_pow ⟨j, rfl⟩, lapPoint]
    push_cast
    field_simp
    ring

/-- Doubling sends the left half of a lap onto a lap (of twice the degree, written over the same
denominator). -/
theorem exists_two_mul_lapPoint_left (n m : ℕ) :
    ∃ M, ∀ s, 2 * lapPoint n m s = lapPoint n M (2 * s) := by
  rcases Nat.even_or_odd m with hm | hm
  · refine ⟨2 * m, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (even_two_mul m).neg_one_pow]
    push_cast
    ring
  · refine ⟨2 * m + 1, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (odd_two_mul_add_one m).neg_one_pow]
    push_cast
    ring

/-- Doubling sends the right half of a lap onto a lap, reversing it. -/
theorem exists_two_mul_lapPoint_right (n m : ℕ) :
    ∃ M, ∀ s, 2 * lapPoint n m s = lapPoint n M (2 - 2 * s) := by
  rcases Nat.even_or_odd m with hm | hm
  · refine ⟨2 * m + 1, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (odd_two_mul_add_one m).neg_one_pow]
    push_cast
    ring
  · refine ⟨2 * m, fun s ↦ ?_⟩
    simp only [lapPoint, hm.neg_one_pow, (even_two_mul m).neg_one_pow]
    push_cast
    ring

/-- The doubling fold maps the left half of each lap of degree `n` affinely onto a lap. -/
theorem exists_fold_two_mul_lapPoint_left {n : ℕ} (hn : 0 < n) (m : ℕ) :
    ∃ m' < n, ∀ s : ℝ, 0 ≤ s → s ≤ 1 / 2 → fold (2 * lapPoint n m s) = lapPoint n m' (2 * s) := by
  obtain ⟨M, hM⟩ := exists_two_mul_lapPoint_left n m
  obtain ⟨m', hm', h⟩ := exists_fold_lapPoint hn M
  exact ⟨m', hm', fun s h0 h1 ↦ by rw [hM, h _ ⟨by linarith, by linarith⟩]⟩

/-- The doubling fold maps the right half of each lap of degree `n` affinely onto a lap. -/
theorem exists_fold_two_mul_lapPoint_right {n : ℕ} (hn : 0 < n) (m : ℕ) :
    ∃ m' < n, ∀ s : ℝ, 1 / 2 ≤ s → s ≤ 1 →
      fold (2 * lapPoint n m s) = lapPoint n m' (2 - 2 * s) := by
  obtain ⟨M, hM⟩ := exists_two_mul_lapPoint_right n m
  obtain ⟨m', hm', h⟩ := exists_fold_lapPoint hn M
  exact ⟨m', hm', fun s h0 h1 ↦ by rw [hM, h _ ⟨by linarith, by linarith⟩]⟩

/-! ### Lap centres -/

/-- The total degrees are positive. -/
theorem N_pos_arcs (i : ℕ) : 0 < N i := by
  induction i with
  | zero => simp only [N, Order.lt_one_iff]
  | succ i ih => exact Nat.mul_pos ih (primorial_pos _)

/-- The bond degrees are even. -/
theorem two_dvd_deg (i : ℕ) : 2 ∣ deg i := by
  have := primorial_dvd_primorial (show 2 ≤ i + 3 by omega)
  rwa [primorial_two] at this

private theorem deg_mul_lapPoint (i M : ℕ) (s : ℝ) :
    (deg i : ℝ) * lapPoint (N (i + 1)) M s = lapPoint (N i) M s := by
  have h1 : (deg i : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
  have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  simp only [lapPoint, N, Nat.cast_mul]
  field_simp

/-- The lap index of the `i`-th coordinate of a thread, for the composite fold of degree `N i`. -/
def lapIdx (x : Base) (i : ℕ) : ℕ := ⌊(N i : ℝ) * (x.val i : ℝ)⌋₊

/-- Every coordinate of a thread in `A` is the centre of its lap. -/
theorem coord_eq_lapPoint {a : Base} (ha : a ∈ A) (i : ℕ) :
    (a.val i : ℝ) = lapPoint (N i) (lapIdx a i) (1 / 2) := by
  have h0 := congrArg Subtype.val (coord_zero_eq_gfold a i)
  rw [coe_gfold] at h0
  have hA : (a.val 0 : ℝ) = 1 / 2 := ha
  have hy0 : 0 ≤ (N i : ℝ) * (a.val i : ℝ) :=
    mul_nonneg (Nat.cast_nonneg _) (a.val i).property.1
  have h1 := Nat.floor_le hy0
  have h2 := Nat.lt_floor_add_one ((N i : ℝ) * (a.val i : ℝ))
  exact eq_lapPoint (N_pos_arcs i) h1 h2.le (by rw [← h0, hA])

/-- The `i`-th coordinate of a thread in `A`, multiplied by `N i`, is a half-integer. -/
theorem mul_coord_of_mem_A {a : Base} (ha : a ∈ A) (i : ℕ) :
    (N i : ℝ) * (a.val i : ℝ) = lapIdx a i + 1 / 2 := by
  rw [coord_eq_lapPoint ha i, mul_lapPoint (N_pos_arcs i)]
  ring

/-- The lap index of a coordinate of a thread in `A` is below the degree. -/
theorem lapIdx_lt {a : Base} (ha : a ∈ A) (i : ℕ) : lapIdx a i < N i := by
  have h := mul_coord_of_mem_A ha i
  have h1 : (N i : ℝ) * (a.val i : ℝ) ≤ N i :=
    mul_le_of_le_one_right (Nat.cast_nonneg _) (a.val i).property.2
  have : (lapIdx a i : ℝ) < N i := by linarith
  exact_mod_cast this

/-! ### The arc map -/

/-- The coordinate formula of the arc map: move `x` by `(s - 1 / 2) / n` in the direction in which
the fold of degree `n` increases at `x`. -/
def arcCoord (n : ℕ) (x s : ℝ) : ℝ := x + sin (π * n * x) * (s - 1 / 2) / n

/-- At a lap centre, the arc coordinate is `lapPoint`. -/
theorem arcCoord_lapPoint {n : ℕ} (hn : 0 < n) (m : ℕ) (s : ℝ) :
    arcCoord n (lapPoint n m (1 / 2)) s = lapPoint n m s := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have hsin : sin (π * n * lapPoint n m (1 / 2)) = (-1) ^ m := by
    rw [mul_assoc, mul_lapPoint hn, sub_self, mul_zero, add_zero,
      show π * (m + 1 / 2) = π / 2 + m * π by ring, sin_add_nat_mul_pi, sin_pi_div_two, mul_one]
  rw [arcCoord, hsin, lapPoint, lapPoint]
  field_simp
  ring

private theorem arcCoord_eq (a : A) (s : ℝ) (i : ℕ) :
    arcCoord (N i) ((a : Base).val i) s = lapPoint (N i) (lapIdx a i) s := by
  rw [coord_eq_lapPoint a.property i, arcCoord_lapPoint (N_pos_arcs i)]

private theorem arc_compat (s : unitInterval) (a : A) (i : ℕ) :
    fold (deg i * lapPoint (N (i + 1)) (lapIdx a (i + 1)) s) =
      lapPoint (N i) (lapIdx a i) s := by
  rw [deg_mul_lapPoint]
  obtain ⟨m', -, h⟩ := exists_fold_lapPoint (N_pos_arcs i) (lapIdx a (i + 1))
  rw [h s s.property]
  congr 1
  have ha := congrArg Subtype.val ((a : Base).property i)
  simp only [bond, coe_gfold] at ha
  rw [coord_eq_lapPoint a.property (i + 1), deg_mul_lapPoint,
    h _ ⟨by norm_num, by norm_num⟩, coord_eq_lapPoint a.property i] at ha
  exact lapPoint_half_inj (N_pos_arcs i) ha

/-- The arc map: the thread whose `i`-th coordinate is the point of the lap of `a_i` at which the
composite fold takes the value `s`. -/
def arc (s : unitInterval) (a : A) : Base :=
  ⟨fun i ↦ ⟨arcCoord (N i) ((a : Base).val i) s, by
      rw [arcCoord_eq]
      exact lapPoint_mem_unitInterval (N_pos_arcs i) (lapIdx_lt a.property i) s.property⟩,
    fun i ↦ Subtype.ext (by
      simp only [bond, coe_gfold]
      rw [arcCoord_eq, arcCoord_eq]
      exact arc_compat s a i)⟩

/-- The coordinates of the arc map. -/
theorem arc_coord (s : unitInterval) (a : A) (i : ℕ) :
    ((arc s a).val i : ℝ) = lapPoint (N i) (lapIdx a i) s :=
  arcCoord_eq a s i

/-- The arc map is jointly continuous. -/
theorem continuous_arc : Continuous fun p : unitInterval × A ↦ arc p.1 p.2 := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  apply Continuous.subtype_mk
  have hx : Continuous fun p : unitInterval × A ↦ (((p.2 : Base).val i : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply i).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))
  have hs : Continuous fun p : unitInterval × A ↦ ((p.1 : unitInterval) : ℝ) :=
    continuous_subtypeVal.comp continuous_fst
  unfold arcCoord
  fun_prop

/-- Coordinate `0` of `arc s a` is `s`. -/
theorem arc_coord_zero (s : unitInterval) (a : A) : ((arc s a).val 0 : ℝ) = s := by
  rw [arc_coord]
  have h := lapIdx_lt a.property 0
  simp only [N, Nat.lt_one_iff] at h
  rw [h, lapPoint]
  simp only [CharP.cast_eq_zero, one_div, zero_add, pow_zero, one_mul, add_sub_cancel, N,
      Nat.cast_one, div_one]

/-- The arc map depends only on the real value of the parameter. -/
theorem arc_congr {s s' : unitInterval} (h : (s : ℝ) = s') (a : A) : arc s a = arc s' a := by
  rw [Subtype.ext h]

/-- The point `1 / 2` of the unit interval. -/
def halfU : unitInterval := ⟨1 / 2, by constructor <;> norm_num⟩

/-- The point `1 / 4` of the unit interval. -/
def quarterU : unitInterval := ⟨1 / 4, by constructor <;> norm_num⟩

/-- The point `3 / 4` of the unit interval. -/
def threeQuarterU : unitInterval := ⟨3 / 4, by constructor <;> norm_num⟩

@[simp] theorem coe_halfU : (halfU : ℝ) = 1 / 2 := rfl
@[simp] theorem coe_quarterU : (quarterU : ℝ) = 1 / 4 := rfl
@[simp] theorem coe_threeQuarterU : (threeQuarterU : ℝ) = 3 / 4 := rfl

/-- The arc through `a` passes through `a` at the parameter `1 / 2`. -/
theorem arc_half (a : A) : arc halfU a = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [arc_coord, coe_halfU, ← coord_eq_lapPoint a.property i]

/-- The end of the arc at the parameter `0`. -/
def eEnd (a : A) : Base := arc 0 a

/-- The end of the arc at the parameter `1`. -/
def dEnd (a : A) : Base := arc 1 a

/-- The end `eEnd a` lies in `E`. -/
theorem eEnd_mem_E (a : A) : eEnd a ∈ E := by
  change ((arc 0 a).val 0 : ℝ) = 0
  rw [arc_coord_zero]
  rfl

/-- The end map `eEnd` is continuous. -/
theorem continuous_eEnd : Continuous eEnd :=
  continuous_arc.comp (continuous_const.prodMk continuous_id)

/-- The end map `dEnd` is continuous. -/
theorem continuous_dEnd : Continuous dEnd :=
  continuous_arc.comp (continuous_const.prodMk continuous_id)

/-- The doubling fold of the arc at `1 / 4` lies in `A`. -/
theorem gmap_arc_quarter_mem_A (a : A) : gmap (arc quarterU a) ∈ A := by
  change (((gmap (arc quarterU a)).val 0 : unitInterval) : ℝ) = 1 / 2
  rw [gmap_apply, coe_gfold, arc_coord_zero, coe_quarterU,
    fold_of_mem ⟨by norm_num, by norm_num⟩]
  norm_num

/-- The doubling fold of the arc at `3 / 4` lies in `A`. -/
theorem gmap_arc_threeQuarter_mem_A (a : A) : gmap (arc threeQuarterU a) ∈ A := by
  change (((gmap (arc threeQuarterU a)).val 0 : unitInterval) : ℝ) = 1 / 2
  rw [gmap_apply, coe_gfold, arc_coord_zero, coe_threeQuarterU,
    fold_eq_of_mem_Icc 1 (by norm_num) (by norm_num)]
  norm_num

/-- The image under the doubling fold of the point of the arc at `1 / 4`. -/
def gm (a : A) : A := ⟨gmap (arc quarterU a), gmap_arc_quarter_mem_A a⟩

/-- The image under the doubling fold of the point of the arc at `3 / 4`. -/
def gp (a : A) : A := ⟨gmap (arc threeQuarterU a), gmap_arc_threeQuarter_mem_A a⟩

/-- `gm` is continuous. -/
theorem continuous_gm : Continuous gm :=
  (gmap.continuous.comp (continuous_arc.comp (continuous_const.prodMk continuous_id))).subtype_mk _

/-- `gp` is continuous. -/
theorem continuous_gp : Continuous gp :=
  (gmap.continuous.comp (continuous_arc.comp (continuous_const.prodMk continuous_id))).subtype_mk _

/-- Doubling a parameter of the left half stays in the unit interval. -/
theorem two_mul_mem_of_le (s : unitInterval) (hs : (s : ℝ) ≤ 1 / 2) :
    2 * (s : ℝ) ∈ unitInterval :=
  ⟨by linarith [s.property.1], by linarith⟩

/-- Reflecting and doubling a parameter of the right half stays in the unit interval. -/
theorem two_sub_two_mul_mem_of_ge (s : unitInterval) (hs : 1 / 2 ≤ (s : ℝ)) :
    2 - 2 * (s : ℝ) ∈ unitInterval :=
  ⟨by linarith [s.property.2], by linarith⟩

/-- The doubling fold maps the left half of the arc through `a` onto the arc through `gm a`
(Minc's Proposition 3.1). -/
theorem gmap_arc_of_le (a : A) {s : unitInterval} (hs : (s : ℝ) ≤ 1 / 2) :
    gmap (arc s a) = arc ⟨2 * s, two_mul_mem_of_le s hs⟩ (gm a) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, arc_coord]
  obtain ⟨m', -, h⟩ := exists_fold_two_mul_lapPoint_left (N_pos_arcs i) (lapIdx a i)
  have hg : (((gm a : Base).val i : unitInterval) : ℝ) = lapPoint (N i) m' (1 / 2) := by
    change (((gmap (arc quarterU a)).val i : unitInterval) : ℝ) = _
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, coe_quarterU,
      h _ (by norm_num) (by norm_num)]
    norm_num
  rw [coord_eq_lapPoint (gm a).property i] at hg
  rw [h _ s.property.1 hs, lapPoint_half_inj (N_pos_arcs i) hg]

/-- The doubling fold maps the right half of the arc through `a` onto the arc through `gp a`,
reversing it (Minc's Proposition 3.1). -/
theorem gmap_arc_of_ge (a : A) {s : unitInterval} (hs : 1 / 2 ≤ (s : ℝ)) :
    gmap (arc s a) = arc ⟨2 - 2 * s, two_sub_two_mul_mem_of_ge s hs⟩ (gp a) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, arc_coord]
  obtain ⟨m', -, h⟩ := exists_fold_two_mul_lapPoint_right (N_pos_arcs i) (lapIdx a i)
  have hg : (((gp a : Base).val i : unitInterval) : ℝ) = lapPoint (N i) m' (1 / 2) := by
    change (((gmap (arc threeQuarterU a)).val i : unitInterval) : ℝ) = _
    rw [gmap_apply, coe_gfold, Nat.cast_ofNat, arc_coord, coe_threeQuarterU,
      h _ (by norm_num) (by norm_num)]
    norm_num
  rw [coord_eq_lapPoint (gp a).property i] at hg
  rw [h _ hs s.property.2, lapPoint_half_inj (N_pos_arcs i) hg]

/-- The doubling fold maps the end `eEnd a` to `eEnd (gm a)`. -/
theorem eEnd_gm (a : A) : eEnd (gm a) = gmap (eEnd a) := by
  rw [eEnd, eEnd, gmap_arc_of_le a (by simp)]
  exact arc_congr (by simp only [Icc.coe_zero, mul_zero]) _

/-- The doubling fold maps the end `dEnd a` to `eEnd (gp a)`. -/
theorem eEnd_gp (a : A) : eEnd (gp a) = gmap (dEnd a) := by
  rw [eEnd, dEnd, gmap_arc_of_ge a (by simp only [one_div, Icc.coe_one]; norm_num)]
  exact arc_congr (by simp only [Icc.coe_zero, Icc.coe_one, mul_one, sub_self]) _

/-- The doubling fold maps `a` to `dEnd (gm a)`. -/
theorem dEnd_gm (a : A) : dEnd (gm a) = gmap a := by
  conv_rhs => rw [← arc_half a]
  rw [dEnd, gmap_arc_of_le a (by simp)]
  exact arc_congr (by simp) _

/-- The doubling fold maps `a` to `dEnd (gp a)`. -/
theorem dEnd_gp (a : A) : dEnd (gp a) = gmap a := by
  conv_rhs => rw [← arc_half a]
  rw [dEnd, gmap_arc_of_ge a (by simp)]
  exact arc_congr (by simp; norm_num) _

/-! ### The endpoint `e` and the thread `a0` -/

private theorem fold_natCast_of_two_dvd {k : ℕ} (hk : 2 ∣ k) : fold k = 0 := by
  obtain ⟨j, rfl⟩ := hk
  have h := fold_add_two_mul_int 0 j
  push_cast at h ⊢
  simpa only [zero_add, fold_zero] using h

/-- The centre `1 / (2 N i)` of the first lap lies in the unit interval. -/
theorem a0_mem (i : ℕ) : (1 / (2 * N i) : ℝ) ∈ unitInterval := by
  have : (1 : ℝ) ≤ N i := by exact_mod_cast N_pos_arcs i
  constructor
  · positivity
  · rw [div_le_one (by positivity)]
    linarith

/-- The thread whose `i`-th coordinate is `1 / (2 N i)`, the centre of the first lap. -/
def a0Base : Base :=
  ⟨fun i ↦ ⟨1 / (2 * N i), a0_mem i⟩, fun i ↦ Subtype.ext (by
    have h1 : (deg i : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
    have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
    simp only [bond, coe_gfold]
    rw [show (deg i : ℝ) * (1 / (2 * N (i + 1))) = 1 / (2 * N i) by
      simp only [N, Nat.cast_mul]; field_simp, fold_of_mem (a0_mem i)])⟩

/-- The coordinates of `a0Base`. -/
theorem a0Base_coord (i : ℕ) : (a0Base.val i : ℝ) = 1 / (2 * N i) := rfl

/-- The thread `a0Base` lies in `A`. -/
theorem a0Base_mem_A : a0Base ∈ A := by
  change (1 / (2 * N 0) : ℝ) = 1 / 2
  simp only [N, Nat.cast_one, mul_one, one_div]

/-- The distinguished thread of `A`, whose arc ends at `e`. -/
def a0 : A := ⟨a0Base, a0Base_mem_A⟩

/-- A thread of `A` is `a0` exactly when all its lap indices vanish. -/
theorem eq_a0_iff (a : A) : a = a0 ↔ ∀ i, lapIdx a i = 0 := by
  constructor
  · rintro rfl i
    apply Nat.floor_eq_zero.mpr
    have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
    change (N i : ℝ) * (1 / (2 * N i)) < 1
    rw [show (N i : ℝ) * (1 / (2 * N i)) = 1 / 2 by field_simp]
    norm_num
  · intro h
    apply Subtype.ext
    apply Subtype.ext
    funext i
    apply Subtype.ext
    rw [coord_eq_lapPoint a.property i, h i]
    change lapPoint (N i) 0 (1 / 2) = 1 / (2 * N i)
    simp only [lapPoint, Nat.cast_zero, pow_zero]
    ring

/-- The lap indices of `a0` vanish. -/
theorem lapIdx_a0 (i : ℕ) : lapIdx a0 i = 0 := (eq_a0_iff a0).mp rfl i

/-- The coordinates of the end `eEnd a`. -/
theorem eEnd_coord (a : A) (i : ℕ) :
    ((eEnd a).val i : ℝ) = lapPoint (N i) (lapIdx a i) 0 :=
  arc_coord 0 a i

/-- The end of the arc through `a` is `e` exactly for `a = a0`. -/
theorem eEnd_eq_e_iff {a : A} : eEnd a = e ↔ a = a0 := by
  constructor
  · intro h
    rw [eq_a0_iff]
    intro i
    have h0 : lapPoint (N i) (lapIdx a i) 0 = 0 := by
      rw [← eEnd_coord, h]
      rfl
    have hm := mul_lapPoint (N_pos_arcs i) (lapIdx a i) 0
    rw [h0, mul_zero] at hm
    have hm0 : (0 : ℝ) ≤ lapIdx a i := Nat.cast_nonneg _
    have : (lapIdx a i : ℝ) = 0 := by
      rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h' | h' <;> rw [h'] at hm <;> linarith
    exact_mod_cast this
  · rintro rfl
    apply Subtype.ext
    funext i
    apply Subtype.ext
    rw [eEnd_coord, lapIdx_a0]
    change lapPoint (N i) 0 0 = 0
    simp only [lapPoint, CharP.cast_eq_zero, one_div, zero_add, pow_zero, zero_sub, mul_neg,
        one_mul, add_neg_cancel, zero_div]

/-- An end other than `e`. -/
theorem eEnd_ne_e {a : A} (ha : a ≠ a0) : eEnd a ≠ e := fun h ↦ ha (eEnd_eq_e_iff.mp h)

/-- The arc through `a` meets `e` only at its end `eEnd a`, and only for `a = a0`. -/
theorem arc_eq_e_iff {s : unitInterval} {a : A} : arc s a = e ↔ (s : ℝ) = 0 ∧ a = a0 := by
  constructor
  · intro h
    have hs : (s : ℝ) = 0 := by
      rw [← arc_coord_zero s a, h]
      rfl
    refine ⟨hs, eEnd_eq_e_iff.mp ?_⟩
    rw [eEnd, ← arc_congr (s := s) (s' := 0) (by simp only [hs, Icc.coe_zero]) a, h]
  · rintro ⟨hs, rfl⟩
    rw [arc_congr (s' := 0) (by simp only [hs, Icc.coe_zero])]
    exact eEnd_eq_e_iff.mpr rfl

/-- Away from their ends, arcs through distinct threads of `A` are disjoint. -/
theorem arc_inj_of_pos_of_lt_one {s : unitInterval} {a a' : A} (h0 : 0 < (s : ℝ))
    (h1 : (s : ℝ) < 1) (h : arc s a = arc s a') : a = a' := by
  apply Subtype.ext
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have h' := congrArg (fun x : Base ↦ ((x.val i : unitInterval) : ℝ)) h
  simp only [arc_coord] at h'
  rw [coord_eq_lapPoint a.property, coord_eq_lapPoint a'.property,
    lapPoint_inj (N_pos_arcs i) h0 h1 h']

private theorem arcs_eq_e_of_gmap {x : Base} (h : gmap x = e) : x = e := by
  have h01 : ∀ i, (x.val i : ℝ) = 0 ∨ (x.val i : ℝ) = 1 := by
    intro i
    have hi : fold (((2 : ℕ) : ℝ) * (x.val i : ℝ)) = 0 :=
      congrArg (fun y : Base ↦ ((y.val i : unitInterval) : ℝ)) h
    rw [Nat.cast_ofNat] at hi
    have hx := (x.val i).property
    by_cases hle : (x.val i : ℝ) ≤ 1 / 2
    · rw [fold_of_mem ⟨by linarith [hx.1], by linarith⟩] at hi
      left
      linarith
    · rw [fold_eq_of_mem_Icc 1 (by push_cast; linarith) (by push_cast; linarith [hx.2])] at hi
      right
      norm_num at hi
      linarith
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change (x.val i : ℝ) = 0
  have hx := congrArg Subtype.val (x.property i)
  simp only [bond, coe_gfold] at hx
  rw [← hx]
  rcases h01 (i + 1) with h' | h' <;> rw [h']
  · simp only [mul_zero, fold_zero]
  · rw [mul_one]
    exact fold_natCast_of_two_dvd (two_dvd_deg i)

/-- The doubling fold fixes `e`. -/
theorem gmap_e : gmap e = e := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change fold (((2 : ℕ) : ℝ) * 0) = 0
  simp only [Nat.cast_ofNat, mul_zero, fold_zero]

/-- The coordinate `0` of `dEnd a` is `1`. -/
theorem dEnd_coord_zero (a : A) : ((dEnd a).val 0 : ℝ) = 1 := by
  rw [dEnd, arc_coord_zero]
  rfl

/-- The thread `gp a` is never `a0`. -/
theorem gp_ne_a0 (a : A) : gp a ≠ a0 := by
  intro h
  have h1 := eEnd_gp a
  rw [h, eEnd_eq_e_iff.mpr rfl] at h1
  have h2 := dEnd_coord_zero a
  rw [arcs_eq_e_of_gmap h1.symm] at h2
  exact one_ne_zero h2.symm

/-- The thread `gm a` is `a0` exactly for `a = a0`. -/
theorem gm_eq_a0_iff {a : A} : gm a = a0 ↔ a = a0 := by
  rw [← eEnd_eq_e_iff, ← eEnd_eq_e_iff, eEnd_gm]
  constructor
  · exact arcs_eq_e_of_gmap
  · intro h
    rw [h, gmap_e]

/-! ### The first interior level and the side of a thread -/

/-- Lower coordinates are folds of higher ones. -/
theorem coord_eq_fold_succ (x : Base) (i : ℕ) :
    (x.val i : ℝ) = fold (deg i * (x.val (i + 1) : ℝ)) := by
  have hx := congrArg Subtype.val (x.property i)
  simp only [bond, coe_gfold] at hx
  exact hx.symm

private theorem coord_eq_zero_of_succ (x : Base) (i : ℕ)
    (h : (x.val (i + 1) : ℝ) = 0 ∨ (x.val (i + 1) : ℝ) = 1) : (x.val i : ℝ) = 0 := by
  rw [coord_eq_fold_succ]
  rcases h with h | h <;> rw [h]
  · simp only [mul_zero, fold_zero]
  · rw [mul_one]
    exact fold_natCast_of_two_dvd (two_dvd_deg i)

private theorem coord_succ_mem_Ioo (x : Base) (i : ℕ) (h : (x.val i : ℝ) ≠ 0) :
    0 < (x.val (i + 1) : ℝ) ∧ (x.val (i + 1) : ℝ) < 1 :=
  ⟨lt_of_le_of_ne (x.val (i + 1)).property.1
      fun h0 ↦ h (coord_eq_zero_of_succ x i (Or.inl h0.symm)),
    lt_of_le_of_ne (x.val (i + 1)).property.2
      fun h1 ↦ h (coord_eq_zero_of_succ x i (Or.inr h1))⟩

/-- A thread other than `e` has a coordinate in the open unit interval. -/
theorem exists_coord_mem_Ioo {y : Base} (hy : y ≠ e) :
    ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 := by
  have : ∃ j, (y.val j : ℝ) ≠ 0 := by
    by_contra h
    simp only [not_exists, not_not] at h
    exact hy (Subtype.ext (funext fun j ↦ Subtype.ext (h j)))
  obtain ⟨j, hj⟩ := this
  exact ⟨j + 1, coord_succ_mem_Ioo y j hj⟩

open Classical in
/-- The first level at which the thread `y` has a coordinate in the open unit interval (`0` if
there is none, that is, for `y = e`). -/
def i0 (y : Base) : ℕ :=
  if h : ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 then Nat.find h else 0

/-- At the level `i0 y` the coordinate of `y ≠ e` is interior. -/
theorem i0_spec {y : Base} (hy : y ≠ e) :
    0 < (y.val (i0 y) : ℝ) ∧ (y.val (i0 y) : ℝ) < 1 := by
  have h := exists_coord_mem_Ioo hy
  simp only [i0, h, ↓reduceDIte]
  exact Nat.find_spec h

/-- `i0 y` is at most every level with an interior coordinate. -/
theorem i0_le {y : Base} {k : ℕ} (h : 0 < (y.val k : ℝ) ∧ (y.val k : ℝ) < 1) : i0 y ≤ k := by
  have h' : ∃ i, 0 < (y.val i : ℝ) ∧ (y.val i : ℝ) < 1 := ⟨k, h⟩
  simp only [i0, h', ↓reduceDIte]
  exact Nat.find_min' _ h

/-- Below `i0 y` the coordinates of `y ≠ e` are not interior. -/
theorem le_i0_iff {y : Base} (hy : y ≠ e) (n : ℕ) :
    n ≤ i0 y ↔ ∀ k < n, ¬(0 < (y.val k : ℝ) ∧ (y.val k : ℝ) < 1) := by
  have h := exists_coord_mem_Ioo hy
  simp only [i0, h, ↓reduceDIte]
  exact Nat.le_find_iff h n

/-- From the level `i0 y` on, every coordinate of `y ≠ e` is interior. -/
theorem coord_mem_Ioo_of_i0_le {y : Base} (hy : y ≠ e) {j : ℕ} (hj : i0 y ≤ j) :
    0 < (y.val j : ℝ) ∧ (y.val j : ℝ) < 1 := by
  induction j, hj using Nat.le_induction with
  | base => exact i0_spec hy
  | succ k _ ih => exact coord_succ_mem_Ioo y k ih.1.ne'

/-- The level `i0` depends only on the coordinates up to it. -/
theorem i0_eq_of_coord_eq {y y' : Base} (hy : y ≠ e) (hy' : y' ≠ e)
    (h : ∀ k ≤ i0 y, (y.val k : ℝ) = y'.val k) : i0 y' = i0 y := by
  apply le_antisymm
  · apply i0_le
    rw [← h _ le_rfl]
    exact i0_spec hy
  · rw [le_i0_iff hy']
    intro k hk hP
    rw [← h k hk.le] at hP
    exact (le_i0_iff hy _).mp le_rfl k hk hP

/-- A thread of `A` lies at distance `1 / (2 N i)` from its end at level `i`, on the side given
by the parity of its lap. -/
theorem coord_sub_eEnd (a : A) (i : ℕ) :
    ((a : Base).val i : ℝ) - (eEnd a).val i = (-1) ^ (lapIdx a i) * (1 / (2 * N i)) := by
  have h2 : (N i : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs i).ne'
  rw [coord_eq_lapPoint a.property, eEnd_coord]
  simp only [lapPoint]
  field_simp
  ring

/-- A thread of `A` lies at distance `1 / (2 N i)` from its end at level `i`. -/
theorem abs_coord_sub_eEnd (a : A) (i : ℕ) :
    |((a : Base).val i : ℝ) - (eEnd a).val i| = 1 / (2 * N i) := by
  rw [coord_sub_eEnd, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (by have := N_pos_arcs i; positivity)]

/-- The coordinates of an end, multiplied by the degree, are integers. -/
theorem exists_mul_eEnd_coord (a : A) (i : ℕ) : ∃ K : ℕ, (N i : ℝ) * (eEnd a).val i = K := by
  rw [eEnd_coord, mul_lapPoint (N_pos_arcs i)]
  rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h | h
  · exact ⟨lapIdx a i, by rw [h]; ring⟩
  · exact ⟨lapIdx a i + 1, by rw [h]; push_cast; ring⟩

/-- The fold has no turning point at a point `K / n` with value in the open unit interval: it is
not symmetric about it at distance `1 / (2 n)`. -/
private theorem fold_turn_ne {n K : ℕ} (hn : 0 < n) {c : ℝ} (hc : (n : ℝ) * c = K)
    (h0 : 0 < fold c) (h1 : fold c < 1) :
    fold (c + 1 / (2 * n)) ≠ fold (c - 1 / (2 * n)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hc0 : 0 ≤ c := by
    have : (0 : ℝ) ≤ n * c := by rw [hc]; exact Nat.cast_nonneg K
    exact nonneg_of_mul_nonneg_right (by linarith) hn'
  set k := ⌊c⌋₊ with hk
  have hk1 : (k : ℝ) ≤ c := Nat.floor_le hc0
  have hk2 : c < k + 1 := Nat.lt_floor_add_one c
  have hck : (k : ℝ) ≠ c := by
    intro hkc
    rw [fold_eq_of_mem_Icc k hk1 hk2.le, ← hkc] at h0 h1
    rcases neg_one_pow_eq_or ℝ k with h | h <;> rw [h] at h0 h1 <;> linarith
  have hlt : (k : ℝ) < c := lt_of_le_of_ne hk1 hck
  have e1 : n * k < K := by
    have : (n : ℝ) * k < K := by rw [← hc]; exact mul_lt_mul_of_pos_left hlt hn'
    exact_mod_cast this
  have e2 : K < n * (k + 1) := by
    have : (K : ℝ) < n * (k + 1) := by rw [← hc]; exact mul_lt_mul_of_pos_left hk2 hn'
    exact_mod_cast this
  have f1 : (n : ℝ) * k + 1 ≤ K := by exact_mod_cast e1
  have f2 : (K : ℝ) + 1 ≤ n * (k + 1) := by exact_mod_cast e2
  have hh : (n : ℝ) * (1 / (2 * n)) = 1 / 2 := by field_simp
  have b1 : (k : ℝ) ≤ c - 1 / (2 * n) := by
    apply le_of_mul_le_mul_left _ hn'
    rw [mul_sub, hh]
    linarith
  have b2 : c + 1 / (2 * n) ≤ k + 1 := by
    apply le_of_mul_le_mul_left _ hn'
    rw [mul_add, hh]
    linarith
  intro heq
  rw [fold_eq_of_mem_Icc k (by linarith [b1, show (0 : ℝ) < 1 / (2 * n) by positivity]) b2,
    fold_eq_of_mem_Icc k b1 (by linarith [b2, show (0 : ℝ) < 1 / (2 * n) by positivity])] at heq
  have hpos : (0 : ℝ) < 1 / (2 * n) := by positivity
  rcases neg_one_pow_eq_or ℝ k with h | h <;> rw [h] at heq <;> linarith

private theorem no_turn (j : ℕ) {Y : ℝ} {K : ℕ} (hK : (N (j + 1) : ℝ) * Y = K)
    (h0 : 0 < fold (deg j * Y)) (h1 : fold (deg j * Y) < 1) :
    fold (deg j * (Y + 1 / (2 * N (j + 1)))) ≠ fold (deg j * (Y - 1 / (2 * N (j + 1)))) := by
  have hd : (deg j : ℝ) ≠ 0 := by exact_mod_cast (primorial_pos _).ne'
  have hN : (N j : ℝ) ≠ 0 := by exact_mod_cast (N_pos_arcs j).ne'
  have e1 : (deg j : ℝ) * (Y + 1 / (2 * N (j + 1))) = deg j * Y + 1 / (2 * N j) := by
    simp only [N, Nat.cast_mul]
    field_simp
  have e2 : (deg j : ℝ) * (Y - 1 / (2 * N (j + 1))) = deg j * Y - 1 / (2 * N j) := by
    simp only [N, Nat.cast_mul]
    field_simp
  rw [e1, e2]
  refine fold_turn_ne (N_pos_arcs j) (K := K) ?_ h0 h1
  rw [← hK]
  simp only [N, Nat.cast_mul]
  ring

private theorem coord_succ_eq_of_eEnd_eq {a a' : A} (h : eEnd a = eEnd a') {j : ℕ}
    (hy0 : 0 < ((eEnd a).val j : ℝ)) (hy1 : ((eEnd a).val j : ℝ) < 1)
    (hj : ((a : Base).val j : ℝ) = (a' : Base).val j) :
    ((a : Base).val (j + 1) : ℝ) = (a' : Base).val (j + 1) := by
  have d := coord_sub_eEnd a (j + 1)
  have d' := coord_sub_eEnd a' (j + 1)
  rw [← h] at d'
  obtain ⟨K, hK⟩ := exists_mul_eEnd_coord a (j + 1)
  rw [coord_eq_fold_succ (eEnd a)] at hy0 hy1
  rw [coord_eq_fold_succ, coord_eq_fold_succ (a' : Base)] at hj
  have key := no_turn j hK hy0 hy1
  rcases neg_one_pow_eq_or ℝ (lapIdx a (j + 1)) with h1 | h1 <;>
    rcases neg_one_pow_eq_or ℝ (lapIdx a' (j + 1)) with h2 | h2 <;>
    rw [h1] at d <;> rw [h2] at d'
  · linarith
  · exfalso
    apply key
    rw [show ((a : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) + 1 / (2 * N (j + 1)) by
        linarith,
      show ((a' : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) - 1 / (2 * N (j + 1)) by
        linarith] at hj
    exact hj
  · exfalso
    apply key
    rw [show ((a : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) - 1 / (2 * N (j + 1)) by
        linarith,
      show ((a' : Base).val (j + 1) : ℝ) = (eEnd a).val (j + 1) + 1 / (2 * N (j + 1)) by
        linarith] at hj
    exact hj.symm
  · linarith

/-- If two distinct threads of `A` have the same end `y`, their coordinates differ at every level
from `i0 y` on (where they are the centres of the two laps adjacent to `y_i`, by
`abs_coord_sub_eEnd`). -/
theorem coord_ne_of_eEnd_eq {a a' : A} (h : eEnd a = eEnd a') (hne : a ≠ a') {i : ℕ}
    (hi : i0 (eEnd a) ≤ i) : (a : Base).val i ≠ (a' : Base).val i := by
  have hy : eEnd a ≠ e := by
    intro he
    apply hne
    have he' : eEnd a' = e := h ▸ he
    rw [eEnd_eq_e_iff.mp he, eEnd_eq_e_iff.mp he']
  intro heq
  have hall : ∀ k, i ≤ k → (a : Base).val k = (a' : Base).val k := by
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => exact heq
    | succ k hk ih =>
      have hP := coord_mem_Ioo_of_i0_le hy (hi.trans hk)
      exact Subtype.ext (coord_succ_eq_of_eEnd_eq h hP.1 hP.2 (congrArg Subtype.val ih))
  apply hne
  apply Subtype.ext
  apply Subtype.ext
  funext k
  rw [coord_eq_gfold_Nrel (a : Base) k i, coord_eq_gfold_Nrel (a' : Base) k i,
    hall (k + i) (by omega)]

/-- The side of `a` relative to its end `eEnd a`, at the level `i0 (eEnd a)`: `true` when the
coordinate of `a` lies above that of the end. -/
def side (a : A) : Bool :=
  decide (((eEnd a).val (i0 (eEnd a)) : ℝ) < ((a : Base).val (i0 (eEnd a)) : ℝ))

/-- The side is the parity of the lap index at the level `i0 (eEnd a)`. -/
theorem side_eq (a : A) : side a = decide (Even (lapIdx a (i0 (eEnd a)))) := by
  unfold side
  rw [decide_eq_decide]
  have hd := coord_sub_eEnd a (i0 (eEnd a))
  have hpos : (0 : ℝ) < 1 / (2 * N (i0 (eEnd a))) := by
    have := N_pos_arcs (i0 (eEnd a))
    positivity
  rcases Nat.even_or_odd (lapIdx a (i0 (eEnd a))) with he | ho
  · rw [he.neg_one_pow] at hd
    simp only [he, iff_true]
    linarith
  · rw [ho.neg_one_pow] at hd
    simp only [Nat.not_even_iff_odd.mpr ho, iff_false, not_lt]
    linarith

/-- Two distinct threads of `A` with the same end lie on opposite sides of it. -/
theorem side_ne {a a' : A} (_ha : a ≠ a0) (h : eEnd a = eEnd a') (hne : a ≠ a') :
    side a ≠ side a' := by
  intro hs
  rw [side_eq, side_eq, ← h, decide_eq_decide] at hs
  apply coord_ne_of_eEnd_eq h hne le_rfl
  apply Subtype.ext
  have d := coord_sub_eEnd a (i0 (eEnd a))
  have d' := coord_sub_eEnd a' (i0 (eEnd a))
  rw [← h] at d'
  have hpow : (-1 : ℝ) ^ (lapIdx a (i0 (eEnd a))) = (-1) ^ (lapIdx a' (i0 (eEnd a))) := by
    rcases Nat.even_or_odd (lapIdx a (i0 (eEnd a))) with he | ho
    · rw [he.neg_one_pow, (hs.mp he).neg_one_pow]
    · have ho' : Odd (lapIdx a' (i0 (eEnd a))) :=
        Nat.not_even_iff_odd.mp fun h' ↦ Nat.not_even_iff_odd.mpr ho (hs.mpr h')
      rw [ho.neg_one_pow, ho'.neg_one_pow]
  rw [hpow] at d
  linarith

/-- A thread of `A` other than `a0` is determined by its end and its side. -/
theorem eq_of_eEnd_eq_of_side_eq {a a' : A} (h : eEnd a = eEnd a') (hs : side a = side a')
    (ha : a ≠ a0) : a = a' := by
  by_contra hne
  exact side_ne ha h hne hs

/-- The lap index of a coordinate is locally constant on `A`. -/
theorem isLocallyConstant_lapIdx (i : ℕ) : IsLocallyConstant fun a : A ↦ lapIdx a i := by
  rw [IsLocallyConstant.iff_isOpen_fiber]
  intro m
  have hc : Continuous fun a : A ↦ (N i : ℝ) * ((a : Base).val i : ℝ) :=
    continuous_const.mul (continuous_subtypeVal.comp ((continuous_apply i).comp
      (continuous_subtypeVal.comp continuous_subtypeVal)))
  convert (isOpen_Ioo (a := (m : ℝ)) (b := m + 1)).preimage hc using 1
  ext a
  simp only [mem_preimage, mem_singleton_iff, mem_Ioo, mul_coord_of_mem_A a.property]
  constructor
  · rintro rfl
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    have e1 : m < lapIdx a i + 1 := by
      exact_mod_cast (show (m : ℝ) < lapIdx a i + 1 by linarith)
    have e2 : lapIdx a i < m + 1 := by
      exact_mod_cast (show (lapIdx a i : ℝ) < m + 1 by linarith)
    omega

/-- Near any thread of `A`, the lap indices up to a given level are those of that thread. -/
theorem eventually_lapIdx_eq (a : A) (n : ℕ) :
    ∀ᶠ b : A in 𝓝 a, ∀ k ∈ Finset.range (n + 1), lapIdx b k = lapIdx a k :=
  (Filter.eventually_all_finset _).mpr fun k _ ↦ (isLocallyConstant_lapIdx k).eventually_eq a

/-- The first interior level of the end is locally constant away from `a0`. -/
theorem isLocallyConstant_i0 : IsLocallyConstant fun a : {a : A // a ≠ a0} ↦ i0 (eEnd a) := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro a
  have hev := eventually_lapIdx_eq (a : A) (i0 (eEnd a))
  filter_upwards [(continuous_subtypeVal.tendsto a).eventually hev] with b hb
  refine i0_eq_of_coord_eq (eEnd_ne_e a.property) (eEnd_ne_e b.property) fun k hk ↦ ?_
  rw [eEnd_coord, eEnd_coord, hb k (Finset.mem_range.mpr (by omega))]

/-- The side is locally constant away from `a0`. -/
theorem isLocallyConstant_side : IsLocallyConstant fun a : {a : A // a ≠ a0} ↦ side a := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro a
  have hev := eventually_lapIdx_eq (a : A) (i0 (eEnd a))
  filter_upwards [(continuous_subtypeVal.tendsto a).eventually hev,
    isLocallyConstant_i0.eventually_eq a] with b hb hi
  rw [side_eq, side_eq, hi, hb _ (Finset.self_mem_range_succ _)]

/-- The first interior level of the end tends to infinity at `a0`. -/
theorem eventually_le_i0 (n : ℕ) : ∀ᶠ a in 𝓝 a0, a ≠ a0 → n ≤ i0 (eEnd a) := by
  filter_upwards [eventually_lapIdx_eq a0 n] with b hb hne
  rw [le_i0_iff (eEnd_ne_e hne)]
  rintro k hk ⟨h0, -⟩
  rw [eEnd_coord, hb k (Finset.mem_range.mpr (by omega)), lapIdx_a0] at h0
  simp only [lapPoint, CharP.cast_eq_zero, one_div, zero_add, pow_zero, zero_sub, mul_neg, one_mul,
      add_neg_cancel, zero_div, lt_self_iff_false] at h0

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_012

-- Source: TreeLike/PeriodicPointFree/BaseDyn.lean
section _Consolidated_013

/-!
# Dynamics of the base map

Arithmetic of the fold (`fold_eq_iff` describes its level sets on the unit interval), the
divisibility properties of the bonding degrees, and the two dynamical facts about the base map
`gmap` that the construction uses: `e` is its only preimage of `e` (`gmap_eq_e_iff`), and `e` is
its only periodic point (`eq_e_of_iterate_gmap_eq`). Finally, the coordinates of a thread in the
fibre `E` are even multiples of `1 / N i` (`exists_nat_coord_of_mem_E`).

The varying degrees are what kill the periodic points: a periodic coordinate is a rational number
whose denominator divides `4 ^ k - 1`, and every prime factor of that number eventually divides
every bonding degree. This argument is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Real TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Fold arithmetic -/

/-- The fold is even. -/
theorem fold_neg (y : ℝ) : fold (-y) = fold y :=
  fold_eq_of_cos_eq (by rw [mul_neg, cos_neg])

/-- The fold is `2`-periodic. -/
theorem fold_add_two (y : ℝ) : fold (y + 2) = fold y :=
  fold_eq_of_cos_eq (by rw [mul_add, show π * 2 = 2 * π by ring, cos_add_two_pi])

/-- The fold vanishes at even integers. -/
theorem fold_intCast_mul_two (k : ℤ) : fold (2 * k) = 0 := by
  have : cos (π * (2 * k)) = cos (π * 0) := by
    rw [mul_zero, cos_zero, show π * (2 * k) = (k : ℝ) * (2 * π) by ring, cos_int_mul_two_pi]
  rw [fold_eq_of_cos_eq this, fold_zero]

/-- The fold equals `1` at odd integers. -/
theorem fold_two_mul_add_one (k : ℤ) : fold (2 * k + 1) = 1 := by
  have : cos (π * (2 * k + 1)) = cos (π * 1) := by
    rw [show π * (2 * k + 1) = π + (k : ℝ) * (2 * π) by ring, cos_add_int_mul_two_pi]
    simp only [cos_pi, mul_one]
  rw [fold_eq_of_cos_eq this, fold_of_mem ⟨zero_le_one, le_rfl⟩]

/-- The level sets of the fold: for `s` in the unit interval, `fold y = s` iff `y` is congruent
to `s` or to `-s` modulo `2`. -/
theorem fold_eq_iff {y s : ℝ} (hs : s ∈ unitInterval) :
    fold y = s ↔ ∃ k : ℤ, y = 2 * k + s ∨ y = 2 * k - s := by
  have hcos : fold y = s ↔ cos (π * s) = cos (π * y) := by
    constructor
    · intro h
      rw [← h, cos_pi_mul_fold]
    · intro h
      rw [← fold_of_mem hs]
      exact fold_eq_of_cos_eq h.symm
  rw [hcos, cos_eq_cos_iff]
  have hπ := pi_pos.ne'
  refine exists_congr fun k ↦ or_congr ?_ ?_
  · constructor
    · intro h
      apply mul_left_cancel₀ hπ
      linear_combination h
    · intro h
      rw [h]
      ring
  · constructor
    · intro h
      apply mul_left_cancel₀ hπ
      linear_combination h
    · intro h
      rw [h]
      ring

/-- The fold vanishes exactly at the even integers. -/
theorem fold_eq_zero_iff {y : ℝ} : fold y = 0 ↔ ∃ k : ℤ, y = 2 * k := by
  rw [fold_eq_iff ⟨le_rfl, zero_le_one⟩]
  simp only [add_zero, sub_zero, or_self]

/-- `fold (n * m) = 0` for an even natural number `n` and an integer `m`. -/
theorem fold_natCast_mul_intCast_of_even {n : ℕ} (hn : Even n) (m : ℤ) :
    fold (n * m) = 0 := by
  obtain ⟨r, rfl⟩ := hn
  rw [← fold_intCast_mul_two (r * m)]
  push_cast
  ring_nf

/-! ### Degrees -/

/-- The bonding degrees are positive. -/
theorem deg_pos (i : ℕ) : 0 < deg i := primorial_pos _

/-- A prime at most `i + 3` divides the degree `deg i`. -/
theorem prime_dvd_deg {p i : ℕ} (hp : p.Prime) (h : p ≤ i + 3) : p ∣ deg i :=
  hp.dvd_primorial_iff.mpr h

/-- The bonding degrees are even. -/
theorem even_deg (i : ℕ) : Even (deg i) :=
  even_iff_two_dvd.mpr (prime_dvd_deg Nat.prime_two (by omega))

/-- The bonding degrees are squarefree. -/
theorem squarefree_deg (i : ℕ) : Squarefree (deg i) := squarefree_primorial _

/-- The odd part `deg i / 2` of a bonding degree is odd. -/
theorem odd_deg_div_two (i : ℕ) : Odd (deg i / 2) := by
  rcases Nat.even_or_odd (deg i / 2) with h | h
  · exfalso
    have h4 : 2 * 2 ∣ deg i := by
      rw [← Nat.mul_div_cancel' (even_iff_two_dvd.mp (even_deg i))]
      exact Nat.mul_dvd_mul_left 2 (even_iff_two_dvd.mp h)
    exact Nat.prime_two.one_lt.ne' (Nat.isUnit_iff.mp (squarefree_deg i 2 h4))
  · exact h

/-- The bonding degrees increase for divisibility. -/
theorem deg_dvd_deg {i j : ℕ} (h : i ≤ j) : deg i ∣ deg j :=
  primorial_dvd_primorial (by omega)

/-- The total degrees are positive. -/
theorem N_pos (i : ℕ) : 0 < N i := by
  induction i with
  | zero => simp only [N, Order.lt_one_iff]
  | succ i ih => exact Nat.mul_pos ih (deg_pos i)

/-- The relative degrees are positive. -/
theorem Nrel_pos (j d : ℕ) : 0 < Nrel j d :=
  Finset.prod_pos fun _ _ ↦ deg_pos _

/-! ### Preimages of `e` -/

/-- A point of the unit interval whose double folds to `0` is `0` or `1`. -/
theorem eq_zero_or_one_of_fold_two_mul {t : ℝ} (ht : t ∈ unitInterval) (h : fold (2 * t) = 0) :
    t = 0 ∨ t = 1 := by
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h
  have htk : t = k := by linarith
  have h0 : (0 : ℝ) ≤ k := htk ▸ ht.1
  have h1 : (k : ℝ) ≤ 1 := htk ▸ ht.2
  have h0' : 0 ≤ k := by exact_mod_cast h0
  have h1' : k ≤ 1 := by exact_mod_cast h1
  rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl
  · left; simpa only [Int.cast_zero] using htk
  · right; simpa only [Int.cast_one] using htk

/-- A thread all of whose coordinates from some level on vanish is `e`. -/
theorem eq_e_of_coord_eq_zero {x : Base} (L : ℕ) (h : ∀ j, L ≤ j → (x.val j : ℝ) = 0) :
    x = e := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change (x.val i : ℝ) = 0
  rw [coord_eq_gfold_Nrel x i L, coe_gfold, h (i + L) (by omega), mul_zero, fold_zero]

/-- The only preimage of `e` under the base map is `e`. -/
theorem gmap_eq_e_iff (x : Base) : gmap x = e ↔ x = e := by
  constructor
  · intro hx
    have h01 : ∀ i, (x.val i : ℝ) = 0 ∨ (x.val i : ℝ) = 1 := fun i ↦ by
      have := congrArg (fun y : Base ↦ (y.val i : ℝ)) hx
      simp only [gmap_apply, coe_gfold, Nat.cast_ofNat] at this
      exact eq_zero_or_one_of_fold_two_mul (x.val i).property this
    refine eq_e_of_coord_eq_zero 0 fun j _ ↦ ?_
    rw [coord_eq_gfold_Nrel x j 1, coe_gfold]
    have hev : Even (Nrel j 1) := by simpa [Nrel] using even_deg j
    rcases h01 (j + 1) with h | h
    · rw [h, mul_zero, fold_zero]
    · rw [h, mul_one]
      simpa only [Int.cast_one, mul_one] using fold_natCast_mul_intCast_of_even hev 1
  · rintro rfl
    apply Subtype.ext
    funext i
    apply Subtype.ext
    simp only [e, gmap_apply, coe_gfold, Nat.cast_ofNat, Icc.coe_zero, mul_zero, fold_zero]

/-! ### Periodic points of the base map -/

/-- The coordinates of an iterate of the base map are folds of degree a power of `2`. -/
theorem iterate_gmap_apply (k : ℕ) (x : Base) (i : ℕ) :
    (gmap^[k] x).val i = gfold (2 ^ k) (x.val i) := by
  induction k with
  | zero =>
    apply Subtype.ext
    simp only [Function.iterate_zero, id_eq, pow_zero, coe_gfold, Nat.cast_one, one_mul,
        fold_of_mem (x.val i).property]
  | succ k ih =>
    rw [Function.iterate_succ_apply', gmap_apply, ih, gfold_comp, pow_succ']

/-- If every prime factor of `a` divides `b`, then `a` divides `b ^ a`. -/
theorem dvd_pow_self_of_prime_dvd {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (h : ∀ p, p.Prime → p ∣ a → p ∣ b) : a ∣ b ^ a := by
  rw [← Nat.factorization_le_iff_dvd ha (pow_ne_zero _ hb)]
  intro p
  rw [Nat.factorization_pow, Finsupp.smul_apply, smul_eq_mul]
  by_cases hp : p.Prime
  · by_cases hpa : p ∣ a
    · have h1 : 1 ≤ b.factorization p := hp.factorization_pos_of_dvd hb (h p hp hpa)
      have h2 : a.factorization p < a := Nat.factorization_lt p ha
      nlinarith
    · simp only [Nat.factorization_eq_zero_of_not_dvd hpa, zero_le]
  · simp only [Nat.factorization_eq_zero_of_not_prime a hp, zero_le]

/-- A power of a bonding degree divides the relative degree over as many levels. -/
theorem deg_pow_dvd_Nrel (j d : ℕ) : deg j ^ d ∣ Nrel j d := by
  have : deg j ^ d = ∏ _l ∈ Finset.range d, deg j := by simp only [Finset.prod_const,
      Finset.card_range]
  rw [this, Nrel]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun l _ ↦ deg_dvd_deg (Nat.le_add_right j l)

/-- Above level `4 ^ k`, the number `4 ^ k - 1` divides the relative degree over `4 ^ k - 1`
levels. -/
theorem four_pow_sub_one_dvd_Nrel {k j : ℕ} (hk : 0 < k) (hj : 4 ^ k ≤ j) :
    4 ^ k - 1 ∣ Nrel j (4 ^ k - 1) := by
  have hQ : 4 ^ k - 1 ≠ 0 := by
    have : 4 ≤ 4 ^ k := by
      calc 4 = 4 ^ 1 := by norm_num
        _ ≤ 4 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    omega
  refine (dvd_pow_self_of_prime_dvd hQ (deg_pos j).ne' fun p hp hpQ ↦ ?_).trans
    (deg_pow_dvd_Nrel j _)
  exact prime_dvd_deg hp (by have := Nat.le_of_dvd (Nat.pos_of_ne_zero hQ) hpQ; omega)

/-- A point of the unit interval fixed by the fold of degree `2 ^ k` is an even integer
divided by `4 ^ k - 1`. -/
theorem exists_mul_eq_of_fold_two_pow {k : ℕ} {t : ℝ} (ht : t ∈ unitInterval)
    (h : fold (2 ^ k * t) = t) : ∃ m : ℤ, ((4 ^ k - 1 : ℕ) : ℝ) * t = 2 * m := by
  have hcast : ((4 ^ k - 1 : ℕ) : ℝ) = (2 ^ k + 1) * (2 ^ k - 1) := by
    rw [Nat.cast_sub (Nat.one_le_pow _ _ (by norm_num))]
    push_cast
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, ← pow_mul, mul_comm 2 k, pow_mul]
    ring
  obtain ⟨m, hm | hm⟩ := (fold_eq_iff ht).mp h
  · refine ⟨m * (2 ^ k + 1), ?_⟩
    rw [hcast]
    push_cast
    linear_combination (2 ^ k + 1 : ℝ) * hm
  · refine ⟨m * (2 ^ k - 1), ?_⟩
    rw [hcast]
    push_cast
    linear_combination (2 ^ k - 1 : ℝ) * hm

/-- The base map has `e` as its only periodic point. -/
theorem eq_e_of_iterate_gmap_eq {k : ℕ} (hk : 0 < k) {x : Base} (hx : gmap^[k] x = x) :
    x = e := by
  have hfix : ∀ i, fold (2 ^ k * (x.val i : ℝ)) = x.val i := fun i ↦ by
    have := congrArg (fun y : Base ↦ (y.val i : ℝ)) hx
    simpa only [iterate_gmap_apply, coe_gfold, Nat.cast_pow, Nat.cast_ofNat] using this
  refine eq_e_of_coord_eq_zero (4 ^ k) fun j hj ↦ ?_
  obtain ⟨c, hc⟩ := four_pow_sub_one_dvd_Nrel hk hj
  obtain ⟨m, hm⟩ := exists_mul_eq_of_fold_two_pow (x.val (j + (4 ^ k - 1))).property
    (hfix _)
  rw [coord_eq_gfold_Nrel x j (4 ^ k - 1), coe_gfold, hc, Nat.cast_mul, mul_comm _ (c : ℝ),
    mul_assoc, hm, ← fold_intCast_mul_two (c * m)]
  push_cast
  ring_nf

/-! ### The fibre `E` -/

/-- The coordinates of a thread of `E` are even multiples of the reciprocal total degree. -/
theorem exists_nat_coord_of_mem_E {x : Base} (hx : x ∈ E) (i : ℕ) :
    ∃ J : ℕ, 2 * J ≤ N i ∧ (x.val i : ℝ) = 2 * J / N i := by
  have h0 : fold (N i * (x.val i : ℝ)) = 0 := by
    have := congrArg Subtype.val (coord_zero_eq_gfold x i)
    rw [coe_gfold] at this
    rw [← this]
    exact hx
  obtain ⟨k, hk⟩ := fold_eq_zero_iff.mp h0
  have hN : (0 : ℝ) < N i := by exact_mod_cast N_pos i
  have ht0 := (x.val i).property.1
  have ht1 := (x.val i).property.2
  have hk0 : (0 : ℝ) ≤ k := by nlinarith
  have hk0' : 0 ≤ k := by exact_mod_cast hk0
  refine ⟨k.toNat, ?_, ?_⟩
  · have : (2 * k.toNat : ℝ) ≤ N i := by
      rw [show ((k.toNat : ℕ) : ℝ) = (k : ℝ) by exact_mod_cast Int.toNat_of_nonneg hk0']
      nlinarith
    exact_mod_cast this
  · rw [show ((k.toNat : ℕ) : ℝ) = (k : ℝ) by exact_mod_cast Int.toNat_of_nonneg hk0',
      eq_div_iff hN.ne']
    linarith

/-- A thread of `E` other than `e` has a nonzero coordinate at some positive level. -/
theorem exists_coord_succ_ne_zero {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 := by
  by_contra h
  push Not at h
  refine hne (eq_e_of_coord_eq_zero 0 fun j _ ↦ ?_)
  rcases j with _ | ℓ
  · exact hx
  · exact h ℓ

open Classical in
/-- The depth of a thread: the last level `d` such that the coordinates at levels `0, …, d`
all vanish (defined as `0` when there is no nonzero coordinate). -/
def depth (x : Base) : ℕ :=
  if h : ∃ ℓ : ℕ, (x.val (ℓ + 1) : ℝ) ≠ 0 then Nat.find h else 0

/-- The coordinates of a thread of `E` vanish up to its depth. -/
theorem coord_eq_zero_of_le_depth {x : Base} (hx : x ∈ E) (hne : x ≠ e) {ℓ : ℕ}
    (hℓ : ℓ ≤ depth x) : (x.val ℓ : ℝ) = 0 := by
  have h := exists_coord_succ_ne_zero hx hne
  rcases ℓ with _ | ℓ
  · exact hx
  · simp only [depth, h, ↓reduceDIte] at hℓ
    have := Nat.find_min h (show ℓ < Nat.find h by omega)
    push Not at this
    exact this

/-- The coordinate of a thread of `E ∖ {e}` just above its depth is positive. -/
theorem coord_depth_succ_pos {x : Base} (hx : x ∈ E) (hne : x ≠ e) :
    0 < (x.val (depth x + 1) : ℝ) := by
  have h := exists_coord_succ_ne_zero hx hne
  have hspec := Nat.find_spec h
  simp only [depth, h, ↓reduceDIte]
  exact lt_of_le_of_ne (x.val _).property.1 (Ne.symm hspec)

end TopologyByExample.TreeLike.PeriodicPointFree

end
end
end _Consolidated_013

-- Source: TreeLike/TreeLikeLimit.lean
section _Consolidated_014

/-!
# Inverse limits with tree-cover refinements are tree-like

For an inverse sequence of nonempty compact metrizable spaces with surjective bonding maps, each of
which has tree covers refining its finite open covers, the limit is compact, metrizable and
Hausdorff, and every finite open cover of it has a refinement whose nerve is a tree, in the explicit
form `HasTreeRefinements`. If moreover the coordinate spaces are connected, so is the limit; and a
nontrivial such limit is a tree-like continuum (`treeLike_limit`, whose conclusion is, clause for
clause, the definition of a tree-like metric continuum by tree-shaped refinements of finite open
covers). Together with `hasTreeCovers_realization`, this applies to inverse limits of geometric
realizations of finite trees with surjective bonding maps.

This is general machinery about inverse limits of tree-like continua. It is motivated by Minc's
inverse-limit constructions of tree-like continua admitting self-maps and homeomorphisms without
periodic points; those constructions are not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- The limit of an inverse sequence of nonempty compact Hausdorff spaces with surjective bonding
maps, each having tree covers refining its finite open covers, has tree refinements. -/
theorem hasTreeRefinements_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
    [∀ n, Nonempty (X n)] (hsurj : ∀ n, Function.Surjective (f n))
    (h : ∀ n, HasTreeCovers (X n)) : HasTreeRefinements (Limit f) :=
  hasTreeRefinements_of_treeCovers (hasTreeCovers_limit f hsurj h)

/-- The full list of properties of a tree-like continuum for such a limit: nontrivial, compact,
connected, Hausdorff, metrizable, with tree refinements of its finite open covers. The conjuncts
are grouped as in the definition of a tree-like metric continuum (a metrizable continuum, together
with tree refinements), so the conclusion is definitionally that predicate. -/
theorem treeLike_limit [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [∀ n, ConnectedSpace (X n)] [∀ n, MetrizableSpace (X n)]
    (hsurj : ∀ n, Function.Surjective (f n)) (h : ∀ n, HasTreeCovers (X n))
    (hnt : Nontrivial (Limit f)) :
    ((Nontrivial (Limit f) ∧ CompactSpace (Limit f) ∧ ConnectedSpace (Limit f) ∧
      T2Space (Limit f)) ∧ MetrizableSpace (Limit f)) ∧ HasTreeRefinements (Limit f) :=
  ⟨⟨⟨hnt, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    hasTreeRefinements_limit f hsurj h⟩

end TopologyByExample.TreeLike

end
end _Consolidated_014

-- Source: TreeLike/SimplicialCoincidence.lean
section _Consolidated_015

/-!
# Coincidence points of simplicial maps

Let `φ ψ : V → W` be maps of vertices of finite graphs `G` and `H`, each sending every edge of `G`
to a vertex or an edge of `H`. The induced simplicial maps of the geometric realizations have a
coincidence point if and only if `φ` and `ψ` agree at some vertex, or some edge `a b` of `G` is
mapped by `φ` and `ψ` with its endpoints exchanged: `φ a = ψ b` and `φ b = ψ a`
(`exists_simplicialMap_eq_iff`). In the second case the midpoint of the edge is a coincidence
point. Conversely, a point of the realization is a vertex point or a point
`(1 - t) a + t b` of an edge, which both maps send to the corresponding combinations of the images
of the endpoints, and comparing coefficients gives one of the two alternatives.

For a sequence of vertex maps `h n : V (n + 1) → V n`, the composite vertex maps
`vIter h k n : V (n + k) → V n` induce the composites `iter` of the simplicial maps
(`iter_simplicialMap`). Together these reduce the absence of coincidence points of composite
simplicial maps, the hypothesis of `not_periodic_inducedMap`, to a finite combinatorial check.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.TreeLike

section Coincidence

variable {V W : Type*} [Fintype V] [Fintype W] [DecidableEq W]
variable {G : SimpleGraph V} {H : SimpleGraph W} {φ ψ : V → W}

/-- Two simplicial maps between realizations of finite graphs have a coincidence point if and only
if the vertex maps agree at a vertex or exchange the endpoints of an edge. -/
theorem exists_simplicialMap_eq_iff (hφ : ∀ a b, G.Adj a b → φ a = φ b ∨ H.Adj (φ a) (φ b))
    (hψ : ∀ a b, G.Adj a b → ψ a = ψ b ∨ H.Adj (ψ a) (ψ b)) :
    (∃ x : Realization G, simplicialMap φ hφ x = simplicialMap ψ hψ x) ↔
      (∃ v, φ v = ψ v) ∨ ∃ a b, G.Adj a b ∧ φ a = ψ b ∧ φ b = ψ a := by
  classical
  constructor
  · rintro ⟨⟨x, hx⟩, hxe⟩
    have h : pushforward φ x = pushforward ψ x := congrArg Subtype.val hxe
    rcases eq_single_or_segPoint hx with ⟨v, rfl⟩ | ⟨a, b, hab, h0, h1, hxe⟩
    · refine Or.inl ⟨v, ?_⟩
      rw [pushforward_single, pushforward_single] at h
      have h' := congrFun h (φ v)
      by_contra hv
      simp only [Pi.single_eq_same, ne_eq, hv, not_false_eq_true, Pi.single_eq_of_ne,
          one_ne_zero] at h'
    · set t := x b
      clear_value t
      subst hxe
      rw [pushforward_segPoint, pushforward_segPoint] at h
      by_cases ha : φ a = ψ a
      · exact Or.inl ⟨a, ha⟩
      by_cases hb : φ b = ψ b
      · exact Or.inl ⟨b, hb⟩
      refine Or.inr ⟨a, b, hab, ?_⟩
      have e1 := congrFun h (φ a)
      have e2 := congrFun h (φ b)
      simp only [segPoint_apply, Pi.single_apply, ha, hb] at e1 e2
      by_contra hs
      by_cases h3 : φ a = ψ b <;> by_cases h4 : φ b = ψ a <;>
        by_cases h5 : φ a = φ b <;> simp_all
  · rintro (⟨v, hv⟩ | ⟨a, b, hab, h1, h2⟩)
    · refine ⟨vertex G v, ?_⟩
      rw [simplicialMap_vertex, simplicialMap_vertex, hv]
    · refine ⟨⟨segPoint a b (1 / 2), segPoint_mem_realization hab (by norm_num) (by norm_num)⟩,
        Subtype.ext ?_⟩
      change pushforward φ (segPoint a b (1 / 2)) = pushforward ψ (segPoint a b (1 / 2))
      rw [pushforward_segPoint, pushforward_segPoint, h1, h2, segPoint_comm]
      norm_num

end Coincidence

section Composite

variable {V : ℕ → Type*}

/-- The composite `V (n + k) → V n` of `k` consecutive vertex maps `h (n + k - 1), …, h n`. -/
def vIter (h : ∀ n, V (n + 1) → V n) : ∀ k n, V (n + k) → V n
  | 0, _ => id
  | k + 1, n => vIter h k n ∘ h (n + k)

/-- The empty composite of vertex maps is the identity. -/
@[simp] theorem vIter_zero (h : ∀ n, V (n + 1) → V n) (n : ℕ) (v : V (n + 0)) :
    vIter h 0 n v = v := rfl

/-- A composite of `k + 1` vertex maps first applies the bottom map `h (n + k)`. -/
theorem vIter_succ (h : ∀ n, V (n + 1) → V n) (k n : ℕ) (v : V (n + (k + 1))) :
    vIter h (k + 1) n v = vIter h k n (h (n + k) v) := rfl

variable {G : ∀ n, SimpleGraph (V n)} {h : ∀ n, V (n + 1) → V n}

/-- Composites of vertex maps sending edges to vertices or edges again do so. -/
theorem vIter_adj (hh : ∀ n a b, (G (n + 1)).Adj a b → h n a = h n b ∨ (G n).Adj (h n a) (h n b)) :
    ∀ k n a b, (G (n + k)).Adj a b →
      vIter h k n a = vIter h k n b ∨ (G n).Adj (vIter h k n a) (vIter h k n b)
  | 0, _, _, _, hab => Or.inr hab
  | k + 1, n, a, b, hab => comp_adj (vIter_adj hh k n) (hh (n + k)) a b hab

variable [∀ n, Fintype (V n)] [∀ n, DecidableEq (V n)]

/-- The pushforward along the identity is the identity. -/
theorem pushforward_id {U : Type*} [Fintype U] [DecidableEq U] (x : U → ℝ) :
    pushforward id x = x := by
  funext w
  rw [pushforward_apply]
  simp only [id_eq, Finset.filter_eq', Finset.mem_univ, ↓reduceIte, Finset.sum_singleton]

/-- The composites of the simplicial maps induced by a sequence of vertex maps are the simplicial
maps induced by the composite vertex maps. -/
theorem iter_simplicialMap
    (hh : ∀ n a b, (G (n + 1)).Adj a b → h n a = h n b ∨ (G n).Adj (h n a) (h n b)) (k n : ℕ) :
    iter (X := fun n ↦ Realization (G n)) (fun n ↦ simplicialMap (h n) (hh n)) k n =
      simplicialMap (vIter h k n) (vIter_adj hh k n) := by
  induction k with
  | zero =>
    ext x : 1
    exact Subtype.ext (pushforward_id (x : V n → ℝ)).symm
  | succ k ih =>
    ext x : 1
    change iter (X := fun n ↦ Realization (G n)) (fun n ↦ simplicialMap (h n) (hh n)) k n
      (simplicialMap (h (n + k)) (hh (n + k)) x) = _
    rw [ih]
    exact Subtype.ext (pushforward_pushforward _ _ _)

end Composite

end TopologyByExample.TreeLike

end
end _Consolidated_015

-- Source: TreeLike/TreeCoverMerge.lean
section _Consolidated_016

/-!
# Merging members of tree covers

Elementary facts about spaces in which every finite open cover is refined by a tree
cover (`HasTreeCovers`); none of them is claimed as new.

* `hasTreeCovers_of_homeomorph`: the property passes along homeomorphisms.
* `exists_treeCover_unique_mem` (merge lemma): if a point `p` lies in two members of a tree cover,
  replacing those two adjacent members by their union gives a tree cover in which `p` lies in
  exactly one member. Contracting an edge of a tree gives a tree.

The combinatorial core is stated for families of sets without topology: merging two meeting
members of a family whose nerve is a tree (`isTree_nerveGraph_mergeFam`), and joining two such
families that meet in exactly one pair of members (`isTree_nerveGraph_sumElim`). In both cases the
new nerve is connected and has at most one edge fewer than vertices, so it is a tree. The joining
lemma is used for the one-point gluing lemma `hasTreeCovers_union` (`TreeCoverGluing`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

/-! ### Homeomorphisms -/

/-- Having tree covers is invariant under homeomorphism. -/
theorem hasTreeCovers_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : HasTreeCovers X) : HasTreeCovers Y := by
  intro n W hWo hWc
  obtain ⟨ι, hι, G, U, hT, hR⟩ := h n (fun i ↦ e ⁻¹' W i)
    (fun i ↦ (hWo i).preimage e.continuous) (by rw [← preimage_iUnion, hWc, preimage_univ])
  refine ⟨ι, hι, G, fun j ↦ e.symm ⁻¹' U j,
    hT.preimage e.symm.continuous e.symm.surjective, fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  refine ⟨i, fun y hy ↦ ?_⟩
  simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hi hy

/-! ### Combinatorics of nerves -/

section Comb

variable {X : Type*} {ι : Type*}

/-- No three members with distinct indices meet. -/
def NoTripleMeets (U : ι → Set X) : Prop :=
  ∀ i j k, i ≠ j → j ≠ k → i ≠ k → U i ∩ U j ∩ U k = ∅

/-- The graph of a tree cover is the nerve graph of the cover. -/
theorem eq_nerveGraph_of_isTreeCover [TopologicalSpace X] {G : SimpleGraph ι} {U : ι → Set X}
    (h : IsTreeCover G U) : G = nerveGraph U := by
  ext i j
  exact ⟨fun hij ↦ ⟨hij.ne, (h.adj_iff i j hij.ne).mp hij⟩,
    fun hij ↦ (h.adj_iff i j hij.1).mpr hij.2⟩

/-- A family of open nonempty sets covering the space, with no triple meets and whose nerve
graph is a tree, is a tree cover for its nerve graph. -/
theorem isTreeCover_nerveGraph [TopologicalSpace X] {U : ι → Set X}
    (hT : (nerveGraph U).IsTree) (ho : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hc : ⋃ i, U i = univ) (h3 : NoTripleMeets U) : IsTreeCover (nerveGraph U) U :=
  ⟨hT, ho, hne, hc, fun _ _ hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, h3⟩

/-- The nerve graph of the images of a family under an injective map is the nerve graph of the
family. -/
theorem nerveGraph_image {Y : Type*} {f : X → Y} (hf : Function.Injective f) (U : ι → Set X) :
    nerveGraph (fun i ↦ f '' U i) = nerveGraph U := by
  ext i j
  change (_ ∧ _) ↔ (_ ∧ _)
  rw [← image_inter hf, image_nonempty]

/-- Images under an injective map of a family with no triple meets have no triple meets. -/
theorem noTripleMeets_image {Y : Type*} {f : X → Y} (hf : Function.Injective f) {U : ι → Set X}
    (h : NoTripleMeets U) : NoTripleMeets (fun i ↦ f '' U i) := by
  intro i j k hij hjk hik
  simp only [← image_inter hf, h i j k hij hjk hik, image_empty]

variable [DecidableEq ι] {a b : ι}

/-- The map of index sets collapsing `b` onto `a`. -/
def mergeMap (hab : a ≠ b) (i : ι) : {i // i ≠ b} :=
  if h : i = b then ⟨a, hab⟩ else ⟨i, h⟩

/-- The family obtained by replacing the members `U a` and `U b` by their union, indexed by the
indices other than `b`. -/
def mergeFam (U : ι → Set X) (hab : a ≠ b) (k : {i // i ≠ b}) : Set X :=
  {x | ∃ i, mergeMap hab i = k ∧ x ∈ U i}

/-- `mergeMap` fixes every index other than `b`. -/
theorem mergeMap_of_ne (hab : a ≠ b) {i : ι} (h : i ≠ b) : mergeMap hab i = ⟨i, h⟩ := by
  simp only [ne_eq, mergeMap, h, ↓reduceDIte]

/-- `mergeMap` sends `b` to `a`. -/
theorem mergeMap_right (hab : a ≠ b) : mergeMap hab b = ⟨a, hab⟩ := by
  simp only [ne_eq, mergeMap, ↓reduceDIte]

/-- `mergeMap` restricts to the identity on the indices other than `b`. -/
theorem mergeMap_val (hab : a ≠ b) (k : {i // i ≠ b}) : mergeMap hab k.val = k := by
  simp only [ne_eq, mergeMap, k.property, ↓reduceDIte, Subtype.coe_eta]

/-- Each old member lies in the new member at its image index. -/
theorem subset_mergeFam (U : ι → Set X) (hab : a ≠ b) (i : ι) :
    U i ⊆ mergeFam U hab (mergeMap hab i) :=
  fun _ hx ↦ ⟨i, rfl, hx⟩

/-- The merged family: `U a ∪ U b` at `a`, and `U k` at every other index `k ≠ b`. -/
theorem mergeFam_eq (U : ι → Set X) (hab : a ≠ b) (k : {i // i ≠ b}) :
    mergeFam U hab k = if k.val = a then U a ∪ U b else U k.val := by
  ext x
  split_ifs with hk
  · constructor
    · rintro ⟨i, hi, hx⟩
      by_cases hib : i = b
      · subst hib
        exact Or.inr hx
      · rw [mergeMap_of_ne hab hib] at hi
        rw [← hk, ← hi]
        exact Or.inl hx
    · rintro (hx | hx)
      · exact ⟨a, (mergeMap_of_ne hab hab).trans (Subtype.ext hk.symm), hx⟩
      · exact ⟨b, (mergeMap_right hab).trans (Subtype.ext hk.symm), hx⟩
  · constructor
    · rintro ⟨i, hi, hx⟩
      by_cases hib : i = b
      · subst hib
        rw [mergeMap_right] at hi
        exact absurd (congrArg Subtype.val hi).symm hk
      · rw [mergeMap_of_ne hab hib] at hi
        rw [← hi]
        exact hx
    · exact fun hx ↦ ⟨k.val, mergeMap_val hab k, hx⟩

/-- Merging does not change the union of the family. -/
theorem iUnion_mergeFam (U : ι → Set X) (hab : a ≠ b) :
    ⋃ k, mergeFam U hab k = ⋃ i, U i := by
  ext x
  simp only [mem_iUnion]
  exact ⟨fun ⟨_, i, _, hx⟩ ↦ ⟨i, hx⟩, fun ⟨i, hx⟩ ↦ ⟨_, subset_mergeFam U hab i hx⟩⟩

/-- Merging a family of nonempty sets gives nonempty sets. -/
theorem mergeFam_nonempty {U : ι → Set X} (hab : a ≠ b) (hne : ∀ i, (U i).Nonempty)
    (k : {i // i ≠ b}) : (mergeFam U hab k).Nonempty :=
  (hne k.val).mono fun _ hx ↦ ⟨k.val, mergeMap_val hab k, hx⟩

/-- Merging preserves the absence of triple meets. -/
theorem noTripleMeets_mergeFam {U : ι → Set X} (hab : a ≠ b) (h3 : NoTripleMeets U) :
    NoTripleMeets (mergeFam U hab) := by
  intro x y z hxy hyz hxz
  refine eq_empty_of_forall_notMem fun t ⟨⟨⟨i, hi, hti⟩, ⟨j, hj, htj⟩⟩, ⟨k, hk, htk⟩⟩ ↦ ?_
  subst hi hj hk
  have h := h3 i j k (fun h ↦ hxy (congrArg _ h)) (fun h ↦ hyz (congrArg _ h))
    (fun h ↦ hxz (congrArg _ h))
  exact (eq_empty_iff_forall_notMem.mp h) t ⟨⟨hti, htj⟩, htk⟩

/-- Merging two meeting members of a family whose nerve graph is a finite tree gives a family
whose nerve graph is a tree (the contraction of the edge between them). -/
theorem isTree_nerveGraph_mergeFam [Finite ι] {U : ι → Set X} (hT : (nerveGraph U).IsTree)
    (hab : a ≠ b) (hm : (U a ∩ U b).Nonempty) : (nerveGraph (mergeFam U hab)).IsTree := by
  set G := nerveGraph U
  set G' := nerveGraph (mergeFam U hab)
  have hstep : ∀ i j, G.Adj i j → G'.Reachable (mergeMap hab i) (mergeMap hab j) := by
    intro i j hij
    by_cases he : mergeMap hab i = mergeMap hab j
    · rw [he]
    · obtain ⟨x, hxi, hxj⟩ := hij.2
      exact SimpleGraph.Adj.reachable
        ⟨he, x, subset_mergeFam U hab i hxi, subset_mergeFam U hab j hxj⟩
  have hwalk : ∀ i j (_ : G.Walk i j), G'.Reachable (mergeMap hab i) (mergeMap hab j) := by
    intro i j w
    induction w with
    | nil => rfl
    | cons h _ ih => exact (hstep _ _ h).trans ih
  have hconn : G'.Connected := by
    have : Nonempty {i // i ≠ b} := ⟨⟨a, hab⟩⟩
    refine SimpleGraph.Connected.mk fun x y ↦ ?_
    obtain ⟨w⟩ := hT.connected.preconnected x.val y.val
    simpa only [mergeMap_val] using hwalk _ _ w
  have hab' : mergeMap hab a = mergeMap hab b := by
    rw [mergeMap_right, mergeMap_of_ne hab hab]
  have hsub : G'.edgeSet ⊆ Sym2.map (mergeMap hab) '' (G.edgeSet \ {s(a, b)}) := by
    intro e he
    induction e using Sym2.ind with
    | _ x y =>
      obtain ⟨hxy, z, ⟨i, hi, hzi⟩, ⟨j, hj, hzj⟩⟩ := he
      have hij : i ≠ j := by
        rintro rfl
        exact hxy (hi.symm.trans hj)
      refine ⟨s(i, j), ⟨⟨hij, z, hzi, hzj⟩, fun hs ↦ hxy ?_⟩, by simp [hi, hj]⟩
      rw [← hi, ← hj]
      rcases Sym2.eq_iff.mp (mem_singleton_iff.mp hs) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact hab'
      · exact hab'.symm
  have h1 : G'.edgeSet.ncard ≤ G.edgeSet.ncard - 1 :=
    calc G'.edgeSet.ncard ≤ (Sym2.map (mergeMap hab) '' (G.edgeSet \ {s(a, b)})).ncard :=
          ncard_le_ncard hsub
      _ ≤ (G.edgeSet \ {s(a, b)}).ncard := ncard_image_le
      _ = G.edgeSet.ncard - 1 :=
          ncard_sdiff_singleton_of_mem (show s(a, b) ∈ G.edgeSet from ⟨hab, hm⟩)
  have h2 := hT.ncard_edgeSet_add_one
  have h3 := hconn.card_vert_le_card_edgeSet_add_one
  have h4 : Nat.card {i // i ≠ b} + 1 = Nat.card ι := by
    have := ncard_add_ncard_compl ({b} : Set ι)
    rw [ncard_singleton] at this
    rw [show Nat.card {i // i ≠ b} = ({b}ᶜ : Set ι).ncard from Nat.card_coe_set_eq ({b}ᶜ : Set ι)]
    omega
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨hconn, ?_⟩
  have h5 : 0 < Nat.card {i // i ≠ b} := by
    have : Nonempty {i // i ≠ b} := ⟨⟨a, hab⟩⟩
    exact Nat.card_pos
  rw [Nat.card_coe_set_eq] at h3 ⊢
  clear_value G G'
  omega

end Comb

section Join

variable {X : Type*} {ι κ : Type*}

/-- Two families with tree nerve graphs, meeting only in one pair of members (and there), join to
a family whose nerve graph is a tree. -/
theorem isTree_nerveGraph_sumElim [Finite ι] [Finite κ] {U : ι → Set X} {V : κ → Set X}
    (hU : (nerveGraph U).IsTree) (hV : (nerveGraph V).IsTree) {a : ι} {b : κ}
    (hab : (U a ∩ V b).Nonempty) (hcross : ∀ i j, (U i ∩ V j).Nonempty → i = a ∧ j = b) :
    (nerveGraph (Sum.elim U V)).IsTree := by
  set G := nerveGraph (Sum.elim U V)
  have hle : (nerveGraph U ⊕g nerveGraph V) ⊔ SimpleGraph.edge (.inl a) (.inr b) ≤ G := by
    intro x y hxy
    rw [SimpleGraph.sup_adj] at hxy
    rcases hxy with h | h
    · rcases x with x | x <;> rcases y with y | y
      · have h' := SimpleGraph.sum_adj_inl.mp h
        exact ⟨fun he ↦ h'.1 (Sum.inl_injective he), h'.2⟩
      · simp only [SimpleGraph.sum_adj] at h
      · simp only [SimpleGraph.sum_adj] at h
      · have h' := SimpleGraph.sum_adj_inr.mp h
        exact ⟨fun he ↦ h'.1 (Sum.inr_injective he), h'.2⟩
    · rw [SimpleGraph.edge_adj] at h
      obtain ⟨⟨rfl, rfl⟩ | ⟨rfl, rfl⟩, hne⟩ := h
      · exact ⟨hne, hab⟩
      · refine ⟨hne, ?_⟩
        change (V b ∩ U a).Nonempty
        rw [inter_comm]
        exact hab
  have hconn : G.Connected := (hU.connected.sum_sup_edge hV.connected).mono hle
  have hsub : G.edgeSet ⊆ (Sym2.map Sum.inl '' (nerveGraph U).edgeSet ∪
      Sym2.map Sum.inr '' (nerveGraph V).edgeSet) ∪ {s(.inl a, .inr b)} := by
    intro e he
    induction e using Sym2.ind with
    | _ x y =>
      obtain ⟨hxy, hn⟩ := he
      rcases x with x | x <;> rcases y with y | y
      · exact Or.inl (Or.inl ⟨s(x, y), ⟨fun h ↦ hxy (congrArg Sum.inl h), hn⟩, rfl⟩)
      · obtain ⟨rfl, rfl⟩ := hcross x y hn
        exact Or.inr rfl
      · obtain ⟨rfl, rfl⟩ := hcross y x (by rw [inter_comm]; exact hn)
        exact Or.inr Sym2.eq_swap
      · exact Or.inl (Or.inr ⟨s(x, y), ⟨fun h ↦ hxy (congrArg Sum.inr h), hn⟩, rfl⟩)
  have h1 : G.edgeSet.ncard ≤ (nerveGraph U).edgeSet.ncard + (nerveGraph V).edgeSet.ncard + 1 :=
    calc G.edgeSet.ncard ≤ _ := ncard_le_ncard hsub
      _ ≤ _ := ncard_union_le _ _
      _ ≤ (Sym2.map Sum.inl '' (nerveGraph U).edgeSet).ncard +
          (Sym2.map Sum.inr '' (nerveGraph V).edgeSet).ncard + 1 := by
          rw [ncard_singleton]
          exact Nat.add_le_add_right (ncard_union_le _ _) 1
      _ ≤ _ := by
          gcongr
          · exact ncard_image_le
          · exact ncard_image_le
  have h2 := hU.ncard_edgeSet_add_one
  have h2' := hV.ncard_edgeSet_add_one
  have h3 := hconn.card_vert_le_card_edgeSet_add_one
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨hconn, ?_⟩
  rw [Nat.card_coe_set_eq] at h3 ⊢
  rw [Nat.card_sum] at h3 ⊢
  clear_value G
  omega

/-- Joining two families without triple meets, which meet only in one pair of members, gives a
family without triple meets. -/
theorem noTripleMeets_sumElim {U : ι → Set X} {V : κ → Set X} (hU : NoTripleMeets U)
    (hV : NoTripleMeets V) {a : ι} {b : κ}
    (hcross : ∀ i j, (U i ∩ V j).Nonempty → i = a ∧ j = b) :
    NoTripleMeets (Sum.elim U V) := by
  have hc : ∀ i j t, t ∈ U i → t ∈ V j → i = a ∧ j = b := fun i j t hi hj ↦
    hcross i j ⟨t, hi, hj⟩
  rintro (x | x) (y | y) (z | z) hxy hyz hxz <;>
    refine eq_empty_of_forall_notMem fun t ⟨⟨hx, hy⟩, hz⟩ ↦ ?_
  · exact (eq_empty_iff_forall_notMem.mp (hU x y z (fun h ↦ hxy (h ▸ rfl))
      (fun h ↦ hyz (h ▸ rfl)) (fun h ↦ hxz (h ▸ rfl)))) t ⟨⟨hx, hy⟩, hz⟩
  · exact hxy (by rw [(hc x z t hx hz).1, (hc y z t hy hz).1])
  · exact hxz (by rw [(hc x y t hx hy).1, (hc z y t hz hy).1])
  · exact hyz (by rw [(hc x y t hx hy).2, (hc x z t hx hz).2])
  · exact hyz (by rw [(hc y x t hy hx).1, (hc z x t hz hx).1])
  · exact hxz (by rw [(hc y x t hy hx).2, (hc y z t hy hz).2])
  · exact hxy (by rw [(hc z x t hz hx).2, (hc z y t hz hy).2])
  · exact (eq_empty_iff_forall_notMem.mp (hV x y z (fun h ↦ hxy (h ▸ rfl))
      (fun h ↦ hyz (h ▸ rfl)) (fun h ↦ hxz (h ▸ rfl)))) t ⟨⟨hx, hy⟩, hz⟩

end Join

/-! ### The merge lemma -/

/-- Merge lemma: if a point lies in two members of a tree cover, merging them gives a tree cover
in which the point lies in exactly one member; each new member is an old member or lies in the
union of the old members containing the point. -/
theorem exists_treeCover_unique_mem {X : Type*} [TopologicalSpace X] {ι : Type} [Finite ι]
    {G : SimpleGraph ι} {U : ι → Set X} (hU : IsTreeCover G U) (p : X) :
    ∃ (κ : Type) (_ : Fintype κ) (G' : SimpleGraph κ) (U' : κ → Set X), IsTreeCover G' U' ∧
      (∀ j, ∃ i, U' j ⊆ U i ∨ U' j ⊆ ⋃ i' ∈ {i' | p ∈ U i'}, U i') ∧ ∃! j, p ∈ U' j := by
  classical
  have := Fintype.ofFinite ι
  have hG := eq_nerveGraph_of_isTreeCover hU
  subst hG
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hU.iUnion_eq ▸ mem_univ p : p ∈ ⋃ i, U i)
  by_cases hb : ∃ b, b ≠ a ∧ p ∈ U b
  · obtain ⟨b, hba, hpb⟩ := hb
    have hab : a ≠ b := hba.symm
    refine ⟨{i // i ≠ b}, inferInstance, nerveGraph (mergeFam U hab), mergeFam U hab,
      isTreeCover_nerveGraph (isTree_nerveGraph_mergeFam hU.isTree hab ⟨p, ha, hpb⟩)
        (fun k ↦ ?_) (mergeFam_nonempty hab hU.nonempty)
        (by rw [iUnion_mergeFam, hU.iUnion_eq]) (noTripleMeets_mergeFam hab
          hU.inter_inter_eq_empty), fun k ↦ ?_, ⟨⟨a, hab⟩, ⟨a, mergeMap_of_ne hab hab, ha⟩, ?_⟩⟩
    · rw [mergeFam_eq]
      split_ifs
      · exact (hU.isOpen a).union (hU.isOpen b)
      · exact hU.isOpen _
    · rw [mergeFam_eq]
      split_ifs
      · exact ⟨a, Or.inr (union_subset (subset_biUnion_of_mem (u := U) ha)
          (subset_biUnion_of_mem (u := U) hpb))⟩
      · exact ⟨k.val, Or.inl subset_rfl⟩
    · rintro k ⟨i, rfl, hpi⟩
      by_cases hib : i = b
      · subst hib
        exact mergeMap_right hab
      by_cases hia : i = a
      · subst hia
        exact mergeMap_of_ne hab hab
      have h := hU.inter_inter_eq_empty a b i hab (Ne.symm hib) (Ne.symm hia)
      exact absurd h (Nonempty.ne_empty ⟨p, ⟨ha, hpb⟩, hpi⟩)
  · push Not at hb
    refine ⟨ι, ‹_›, nerveGraph U, U, hU, fun j ↦ ⟨j, Or.inl subset_rfl⟩, ⟨a, ha, fun b hpb ↦ ?_⟩⟩
    by_contra h
    exact hb b h hpb

end TopologyByExample.TreeLike

end
end _Consolidated_016
