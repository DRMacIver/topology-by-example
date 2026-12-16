/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Maps.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.NhdsSet
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.DeLaVega.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.IndecomposableInverseLimits
public import TopologyByExample.Theorems.Morita.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle04
public import TopologyByExample.Theorems.SetTheoretic.Bundle06

/-!
# `TopologyByExample.Theorems.General.Bundle12`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CechPospisil
section _Consolidated_001

/-!
# The Čech–Pospíšil lower-character theorem

For uncountable kappa, transfinite recursion constructs closed G-delta cuts
at every binary prefix below the initial ordinal of kappa. A node cannot be
a singleton because fewer than kappa G-delta conditions give smaller local
character. Compactness supplies the limit nodes and all full branches. The
countable case uses perfect-set splitting. No regularity of kappa is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Cardinal Function
open scoped Ordinal

namespace TopologyByExample.CardinalFunctions

namespace CechPospisil

open BinaryClosedTree

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Stages run through the initial ordinal of the lower character bound. -/
abbrev Index (κ : Cardinal.{u}) := κ.ord.ToType

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- The index type has the prescribed cardinality. -/
theorem cardinal_index (κ : Cardinal.{u}) : #(Index κ) = κ := mk_ord_toType κ

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X] in
/-- Every proper initial segment has cardinality below the lower character bound. -/
theorem cardinal_initial (a : Index κ) : #(Iio a) < κ := by
  have he : Cardinal.ord #(Index κ) = typeLT (Index κ) := by
    rw [cardinal_index, Ordinal.type_toType]
  simpa only [cardinal_index] using Cardinal.mk_Iio_lt a he

/-- A valid history can be split at every prefix of its next level. -/
theorem exists_next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) :
    ∃ C : GdeltaSplitting.Cuts X, ∀ v, (piece old s ∩ C.carrier v).Nonempty := by
  apply GdeltaSplitting.exists_cuts_meeting
  exact nontrivial_iInter_gdelta hκ hχ (cardinal_initial a)
    (fun b => (old b (restrict s b)).carrier (s b))
    (fun b => (old b (restrict s b)).isGdelta (s b)) (piece_nonempty old hg s)

/-- Choose the next full level, with empty cuts only for invalid histories. -/
def next (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) : Prefix a → GdeltaSplitting.Cuts X := by
  classical
  exact if hg : Good old then fun s => (exists_next hκ hχ a old hg s).choose
    else fun _ => GdeltaSplitting.Cuts.empty

/-- Every cut chosen on a valid history meets its node on both sides. -/
theorem next_spec (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x)
    (a : Index κ) (old : History X a) (hg : Good old) (s : Prefix a) (v : Bool) :
    (piece old s ∩ (next hκ hχ a old s).carrier v).Nonempty := by
  simp only [next, dite_eq_left hg]
  exact (exists_next hκ hχ a old hg s).choose_spec v

/-- The actual transfinite binary splitting construction. -/
def cuts (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) : Tree (Index κ) X :=
  wellFounded_lt.fix fun a old => next hκ hχ a (fun b => old b.val b.property)

/-- The recursive equation at each level of the constructed tree. -/
theorem cuts_eq (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) (a : Index κ) :
    cuts hκ hχ a = next hκ hχ a (history (cuts hκ hχ) a) := by
  rw [cuts, WellFounded.fix_eq]
  rfl

/-- Well-founded induction validates every level, including singular-length limit histories. -/
theorem cuts_valid (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    Valid (cuts hκ hχ) := by
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Index κ → Index κ → Prop)).induction
      with
  | h a ih =>
    have hg : Good (history (cuts hκ hχ) a) := fun b s v => ih b.val b.property s v
    intro s v
    rw [cuts_eq]
    exact next_spec hκ hχ a (history (cuts hκ hχ) a) hg s v

/-- The uncountable instance of the lower-character theorem. -/
theorem two_power_le_cardinal (hκ : ℵ₀ < κ) (hχ : ∀ x : X, κ ≤ localCharacter x) :
    2 ^ κ ≤ #X := by
  have hinj := point_injective (cuts_valid hκ hχ)
  calc
    2 ^ κ = #(Index κ → Bool) := by simp
    _ ≤ #X := mk_le_of_injective hinj

end CechPospisil

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {κ : Cardinal.{u}}

/-- Čech–Pospíšil: compact Hausdorff spaces with character at least kappa everywhere have 2^kappa
points. -/
theorem two_power_le_cardinal_of_le_localCharacter (hκ : ℵ₀ ≤ κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) : 2 ^ κ ≤ #X := by
  rcases lt_or_eq_of_le hκ with hlt | heq
  · exact CechPospisil.two_power_le_cardinal hlt hχ
  · subst κ
    simpa only [two_power_aleph0] using continuum_le_cardinal_of_aleph0_le_localCharacter hχ

end TopologyByExample.CardinalFunctions

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DeLaVega
section _Consolidated_002

/-!
# Homogeneous compacta of countable tightness have at most `𝔠` points

Problem TBE-OP-0080 asks whether every compact Hausdorff homogeneous space of countable tightness
has cardinality at most `𝔠`, as Arhangel'skiĭ conjectured (the conjecture is recorded in Comfort's
chapter of *Open Problems in Topology* (1990), p. 320). The answer is yes, by R. de la Vega
(Topology Appl. 153 (2006); arXiv:math/0501076). His preprint proves exactly this countable case;
the journal version states the general bound `|X| ≤ 2 ^ t(X)` for homogeneous compacta.

De la Vega's proof uses elementary submodels. We follow instead the closing-off version of
Arhangel'skiĭ, van Mill and Ridderbos (Houston J. Math. 33 (2007), Section 3), for `κ = ω`:

1. (`exists_isClosed_isGδ_subset_closure_countable`, Juhász's lemma, with our own proof by a free
   sequence of length `ω₁`) a compact Hausdorff space of countable tightness has a nonempty closed
   `G_δ` set inside the closure of a countable set; by homogeneity every point lies in one.
2. (`exists_dense_mk_le_continuum`) closing off over `ω₁`, using pseudobases of size `𝔠` on closed
   subspaces of density at most `𝔠` (`exists_pseudobase`, `mk_range_inter_le`), the space has a
   dense subset of at most `𝔠` points;
3. (`mk_le_continuum_of_dense`, van Mill's counting argument) with Šapirovskiĭ's theorem that points
   of countably tight compacta have countable `π`-character, the closure of each countable set has
   at most `𝔠` points, and so does the space.

## Main results

* `mk_le_continuum_of_isHomogeneousSpace`: a homogeneous compact Hausdorff space of countable
  tightness has at most `𝔠` points.

De la Vega's arXiv preprint and the paper of Arhangel'skiĭ, van Mill and Ridderbos were read
directly in writing these files; the journal version of de la Vega's paper was not.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

/-- **De la Vega's theorem for countable tightness.** A homogeneous compact Hausdorff space of
countable tightness has at most `𝔠` points. -/
theorem mk_le_continuum_of_isHomogeneousSpace {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [CountablyTightSpace X] (hX : IsHomogeneousSpace X) : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with hE | ⟨⟨x₀⟩⟩
  · simp
  obtain ⟨D, hD, hdense⟩ :=
    exists_dense_mk_le_continuum x₀ (exists_mem_isClosed_isGδ_subset_closure_countable hX)
  exact mk_le_continuum_of_dense hX hD hdense

end TopologyByExample.OpenProblems.Solutions.TbeOp0080

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.HereditaryUnicoherence
section _Consolidated_003

/-!
# Restricting inverse systems and hereditary unicoherence

Compatible coordinate subsets give a genuine restricted inverse system.
Its inclusion identifies the limit with the coordinate conditions. In
particular, intersections of compact subsets are represented using the
intersections of all their coordinate images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

/-- Intersections of compact connected subsets are connected. -/
def HereditarilyUnicoherentSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    IsPreconnected (A ∩ B)

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))
variable (S : ∀ n, Set (X n)) (hS : ∀ n, MapsTo (f n) (S (n + 1)) (S n))

/-- Restrict the bonding maps to compatible coordinate subsets. -/
def restrictBonding (n : ℕ) : C(S (n + 1), S n) where
  toFun x := ⟨f n x, hS n x.property⟩
  continuous_toFun := ((f n).continuous.comp continuous_subtypeVal).subtype_mk _

/-- Include the restricted inverse limit into the original one. -/
def restrictInclusion : C(Limit (X := fun n ↦ S n) (restrictBonding f S hS), Limit f) where
  toFun x := ⟨fun n ↦ (x.val n).val, fun n ↦ congrArg Subtype.val (x.property n)⟩
  continuous_toFun := (continuous_pi fun n ↦ continuous_subtypeVal.comp
    ((projection (X := fun n ↦ S n) (restrictBonding f S hS) n).continuous)).subtype_mk _

/-- The inclusion of a restricted system is injective. -/
theorem injective_restrictInclusion : Function.Injective (restrictInclusion f S hS) := by
  intro x y he
  apply Subtype.ext
  funext n
  exact Subtype.ext (congrArg (fun z : Limit f ↦ z.val n) he)

/-- A point is in the restricted limit exactly when all its coordinates are in the restrictions. -/
theorem range_restrictInclusion :
    range (restrictInclusion f S hS) = {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ n
    exact (y.val n).property
  · intro hx
    refine ⟨⟨fun n ↦ ⟨x.val n, hx n⟩, fun n ↦ ?_⟩, rfl⟩
    exact Subtype.ext (x.property n)

include hS in
/-- Compact connected coordinate restrictions give a connected restricted part of the limit. -/
theorem isPreconnected_coordinate_conditions [∀ n, T2Space (X n)]
    (hc : ∀ n, IsCompact (S n)) (hconn : ∀ n, IsPreconnected (S n)) :
    IsPreconnected {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  classical
  by_cases hempty : ∃ n, S n = ∅
  · obtain ⟨n, hn⟩ := hempty
    have he : {x : Limit f | ∀ n, projection f n x ∈ S n} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      simpa only [hn, mem_empty_iff_false] using hx n
    rw [he]
    exact isPreconnected_empty
  · have hne : ∀ n, (S n).Nonempty := by
      intro n
      exact Set.ne_empty_iff_nonempty.mp (fun hn ↦ hempty ⟨n, hn⟩)
    let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp (hc n)
    let : ∀ n, ConnectedSpace (S n) := fun n ↦
      isConnected_iff_connectedSpace.mp ⟨hne n, hconn n⟩
    rw [← range_restrictInclusion f S hS]
    exact isPreconnected_range (restrictInclusion f S hS).continuous

variable [∀ n, T2Space (X n)]

/-- Intersections of compact subsets are determined by intersections of their coordinate images. -/
theorem inter_eq_coordinate_conditions {A B : Set (Limit f)} (hA : IsCompact A)
    (hB : IsCompact B) :
    A ∩ B = {x : Limit f | ∀ n, projection f n x ∈ projection f n '' A ∩ projection f n '' B} := by
  ext x
  simp only [mem_inter_iff, mem_ofPred_eq, mem_compact_iff_projections f hA x,
    mem_compact_iff_projections f hB x, forall_and]

omit [∀ n, T2Space (X n)] in
/-- Intersections of coordinate images are compatible with the bonding maps. -/
theorem mapsTo_inter_projection_images (A B : Set (Limit f)) (n : ℕ) :
    MapsTo (f n) (projection f (n + 1) '' A ∩ projection f (n + 1) '' B)
      (projection f n '' A ∩ projection f n '' B) := by
  rintro z ⟨⟨a, ha, rfl⟩, b, hb, he⟩
  exact ⟨⟨a, ha, (bonding_projection f n a).symm⟩,
    ⟨b, hb, (bonding_projection f n b).symm.trans (congrArg (f n) he)⟩⟩

/-- Hereditary unicoherence is preserved by inverse limits, without onto bonding maps. -/
theorem hereditarilyUnicoherentSpace
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n)) : HereditarilyUnicoherentSpace (Limit f) := by
  intro A B hAc hA hBc hB
  rw [inter_eq_coordinate_conditions f hAc hBc]
  apply isPreconnected_coordinate_conditions f
    (fun n ↦ projection f n '' A ∩ projection f n '' B)
    (mapsTo_inter_projection_images f A B)
  · intro n
    exact (hAc.image (projection f n).continuous).inter
      (hBc.image (projection f n).continuous)
  · intro n
    exact hX n _ _ (hAc.image (projection f n).continuous)
      (hA.image _ (projection f n).continuous.continuousOn)
      (hBc.image (projection f n).continuous)
      (hB.image _ (projection f n).continuous.continuousOn)

end SequentialInverseLimit
end TopologyByExample

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.InverseApproximationLimit
section _Consolidated_004

/-!
# Homeomorphisms from approximately commuting interval maps

Geometrically controlled changes of all earlier coordinates give uniform
limits of continuous maps. Their limits satisfy the bonding equations.
Surjectivity of the original interval maps makes the resulting limit map
onto, and quantitative point separation makes it injective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter unitInterval

namespace TopologyByExample.InverseApproximation

/-- Quantitative data for an approximately commuting sequence of interval maps. -/
structure ApproximateSystem (X : Type*) [TopologicalSpace X] where
  /-- The interval bonding maps. -/
  bonding : ℕ → C(I, I)
  /-- Surjective coordinate approximations. -/
  coordinate : ℕ → C(X, I)
  /-- A positive separation scale for each coordinate. -/
  radius : ℕ → ℝ
  /-- Every separation scale is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Every original coordinate map is onto. -/
  onto : ∀ i, Function.Surjective (coordinate i)
  /-- Each new coordinate changes earlier approximations by a summable amount. -/
  step_bound : ∀ i n, i ≤ n → ∀ x,
    dist (coordinateApproximation bonding coordinate i n x)
      (coordinateApproximation bonding coordinate i (n + 1) x) ≤ radius i / 2 / 2 ^ n
  /-- Some coordinate separates each distinct pair by more than twice its error bound. -/
  separates : ∀ x y, x ≠ y → ∃ i, 2 * radius i < dist (coordinate i x) (coordinate i y)

namespace ApproximateSystem

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] (D : ApproximateSystem X)

/-- The coordinate sequences satisfy their geometric increment bounds uniformly. -/
theorem dist_step_le (i n : ℕ) :
    dist (coordinateApproximation D.bonding D.coordinate i n)
      (coordinateApproximation D.bonding D.coordinate i (n + 1)) ≤ D.radius i / 2 / 2 ^ n := by
  have hr := D.radius_pos i
  by_cases hin : i ≤ n
  · exact (ContinuousMap.dist_le (by positivity)).mpr (D.step_bound i n hin)
  · rw [coordinateApproximation_eq_initial _ _ i n (by omega),
      coordinateApproximation_eq_initial _ _ i (n + 1) (by omega), dist_self]
    positivity

/-- Each coordinate row is a Cauchy sequence in the uniform metric. -/
theorem cauchy_coordinate (i : ℕ) :
    CauchySeq (coordinateApproximation D.bonding D.coordinate i) :=
  cauchySeq_of_le_geometric_two (C := D.radius i) (D.dist_step_le i)

/-- The continuous uniform limit of one coordinate row. -/
def limitCoordinate (i : ℕ) : C(X, I) :=
  (cauchySeq_tendsto_of_complete (D.cauchy_coordinate i)).choose

/-- Coordinate approximations converge uniformly to their chosen continuous limits. -/
theorem tendsto_limitCoordinate (i : ℕ) :
    Tendsto (coordinateApproximation D.bonding D.coordinate i) atTop (𝓝 (D.limitCoordinate i)) :=
  (cauchySeq_tendsto_of_complete (D.cauchy_coordinate i)).choose_spec

/-- The geometric tail controls the uniform approximation error. -/
theorem dist_limitCoordinate_le (i n : ℕ) :
    dist (coordinateApproximation D.bonding D.coordinate i n) (D.limitCoordinate i) ≤
      D.radius i / 2 ^ n :=
  dist_le_of_le_geometric_two_of_tendsto (C := D.radius i) (D.dist_step_le i)
    (D.tendsto_limitCoordinate i) n

/-- Original coordinate maps are uniformly within their specified separation error. -/
theorem dist_coordinate_limit_le (i : ℕ) (x : X) :
    dist (D.coordinate i x) (D.limitCoordinate i x) ≤ D.radius i := by
  have h := (ContinuousMap.dist_apply_le_dist x).trans (D.dist_limitCoordinate_le i 0)
  simpa only [coordinateApproximation_eq_initial _ _ i 0 (Nat.zero_le i), pow_zero,
    div_one] using h

/-- Uniform coordinate limits satisfy the actual bonding equations. -/
theorem bonding_limitCoordinate (i : ℕ) (x : X) :
    D.bonding i (D.limitCoordinate (i + 1) x) = D.limitCoordinate i x := by
  have hleft := (D.bonding i).continuous.continuousAt.tendsto.comp
    ((continuous_eval_const x).tendsto _ |>.comp (D.tendsto_limitCoordinate (i + 1)))
  have hright := (continuous_eval_const x).tendsto _ |>.comp (D.tendsto_limitCoordinate i)
  have he : (fun n ↦ D.bonding i (coordinateApproximation D.bonding D.coordinate (i + 1) n x))
      =ᶠ[atTop] (fun n ↦ coordinateApproximation D.bonding D.coordinate i n x) := by
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    exact congrArg (fun h : C(X, I) ↦ h x)
      (bonding_coordinateApproximation D.bonding D.coordinate i n hn)
  exact tendsto_nhds_unique (hleft.congr' he) hright

/-- The limiting continuous map into the actual inverse limit. -/
def limitMap : C(X, SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding) :=
  SequentialInverseLimit.lift D.bonding D.limitCoordinate D.bonding_limitCoordinate

/-- The coordinate separation bounds make the limiting map injective. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y he
  by_contra hxy
  obtain ⟨i, hi⟩ := D.separates x y hxy
  have he' : D.limitCoordinate i x = D.limitCoordinate i y :=
    congrArg (fun z : SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding ↦ z.val i) he
  have hbound := dist_triangle (D.coordinate i x) (D.limitCoordinate i x) (D.coordinate i y)
  rw [he', dist_comm (D.limitCoordinate i y)] at hbound
  have hxerr := D.dist_coordinate_limit_le i x
  rw [he'] at hxerr
  linarith [D.dist_coordinate_limit_le i y]

/-- Surjectivity of every approximate coordinate makes the actual limit map onto. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  apply (SequentialInverseLimit.mem_compact_iff_projections (X := fun _ ↦ I) D.bonding
    (isCompact_range D.limitMap.continuous) y).mpr
  intro i
  have hclosed : IsClosed (range (D.limitCoordinate i)) :=
    (isCompact_range (D.limitCoordinate i).continuous).isClosed
  have hy : y.val i ∈ range (D.limitCoordinate i) := by
    rw [← hclosed.closure_eq, Metric.mem_closure_iff]
    intro ε hε
    have ht : Tendsto (fun n : ℕ ↦ D.radius i / (2 : ℝ) ^ n) atTop (𝓝 0) := by
      simpa [div_eq_mul_inv, inv_pow] using
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
          (by norm_num : (1 : ℝ) / 2 < 1)).const_mul (D.radius i)
    obtain ⟨n, hn, hsmall⟩ := (eventually_ge_atTop i |>.and (ht.eventually (gt_mem_nhds hε))).exists
    obtain ⟨x, hx⟩ := D.onto n (y.val n)
    have hval : coordinateApproximation D.bonding D.coordinate i n x = y.val i := by
      rw [coordinateApproximation_eq_transition _ _ i n hn]
      change transition D.bonding i n (D.coordinate n x) = y.val i
      rw [hx]
      exact transition_projection D.bonding i n hn y
    refine ⟨D.limitCoordinate i x, mem_range_self x, ?_⟩
    have he := (ContinuousMap.dist_apply_le_dist x).trans (D.dist_limitCoordinate_le i n)
    rw [hval] at he
    exact he.trans_lt hsmall
  obtain ⟨x, hx⟩ := hy
  exact ⟨D.limitMap x, mem_range_self x, hx⟩

/-- Quantitatively controlled approximate interval systems produce an actual homeomorphism. -/
def homeomorph : X ≃ₜ SequentialInverseLimit.Limit (X := fun _ ↦ I) D.bonding :=
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective D.limitMap
    ⟨D.injective_limitMap, D.surjective_limitMap⟩) D.limitMap.continuous

end ApproximateSystem
end TopologyByExample.InverseApproximation

end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MonotoneMapsAndLimits
section _Consolidated_005

/-!
# Connected fibers and monotone inverse limits

Closed maps with connected fibers pull connected subsets of their range back
to connected sets. This supplies the monotonicity of inverse-limit projections
and the local connectedness of onto monotone inverse sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A map is monotone in the topological sense when all its fibers are connected. -/
def HasConnectedFibers {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ y, IsPreconnected (f ⁻¹' {y})

/-- A closed map with connected fibers pulls connected subsets of its range
back to connected sets. -/
theorem isPreconnected_preimage_of_connectedFibers {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsClosedMap f)
    (hconn : HasConnectedFibers f) {S : Set Y} (hS : IsPreconnected S)
    (hSf : S ⊆ range f) : IsPreconnected (f ⁻¹' S) := by
  apply isPreconnected_closed_iff.mpr
  intro U V hU hV hcover hneU hneV
  have himage : f '' (f ⁻¹' S) = S := image_preimage_eq_of_subset hSf
  obtain ⟨y, hyS, ⟨a, haU, hay⟩, b, hbV, hby⟩ :=
    isPreconnected_closed_iff.mp hS (f '' U) (f '' V) (hf U hU) (hf V hV)
      (by simpa only [himage, image_union] using image_mono (f := f) hcover)
      (by simpa only [image_preimage_inter] using hneU.image f)
      (by simpa only [image_preimage_inter] using hneV.image f)
  obtain ⟨z, hz, hzU, hzV⟩ := isPreconnected_closed_iff.mp (hconn y) U V hU hV
    (fun z hz ↦ hcover (show f z ∈ S from (mem_singleton_iff.mp hz) ▸ hyS))
    ⟨a, hay, haU⟩ ⟨b, hby, hbV⟩
  exact ⟨z, (show f z ∈ S from (mem_singleton_iff.mp hz) ▸ hyS), hzU, hzV⟩

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Coordinate restrictions fixing a chosen initial segment and then pulling its last fiber back. -/
def fiberRestrictions (n : ℕ) (x : Limit f) : (m : ℕ) → Set (X m)
  | 0 => {projection f 0 x}
  | m + 1 => if m < n then {projection f (m + 1) x}
      else f m ⁻¹' fiberRestrictions n x m

/-- Each restriction through the selected coordinate is a singleton. -/
theorem fiberRestrictions_eq_singleton (n : ℕ) (x : Limit f) (m : ℕ) (hm : m ≤ n) :
    fiberRestrictions f n x m = {projection f m x} := by
  cases m with
  | zero => rfl
  | succ m => simp [fiberRestrictions, show m < n by omega]

/-- The fiber restrictions are compatible with the bonding maps. -/
theorem mapsTo_fiberRestrictions (n : ℕ) (x : Limit f) (m : ℕ) :
    MapsTo (f m) (fiberRestrictions f n x (m + 1)) (fiberRestrictions f n x m) := by
  by_cases hm : m < n
  · rw [fiberRestrictions, ite_eq_left hm, fiberRestrictions_eq_singleton f n x m (by omega)]
    rintro y rfl
    exact bonding_projection f m x
  · rw [fiberRestrictions, ite_eq_right hm]
    exact fun _ h ↦ h

/-- All coordinate fiber restrictions recover exactly the specified projection fiber. -/
theorem coordinate_conditions_fiberRestrictions (n : ℕ) (x : Limit f) :
    {y : Limit f | ∀ m, projection f m y ∈ fiberRestrictions f n x m} =
      (projection f n) ⁻¹' {projection f n x} := by
  ext y
  constructor
  · intro hy
    simpa only [fiberRestrictions_eq_singleton f n x n le_rfl, mem_preimage] using hy n
  · intro hy m
    change projection f n y = projection f n x at hy
    induction m with
    | zero => exact projection_eq_of_le f (Nat.zero_le n) hy
    | succ m ih =>
      by_cases hm : m < n
      · simp only [fiberRestrictions, ite_eq_left hm, mem_singleton_iff]
        exact projection_eq_of_le f (by omega) hy
      · simpa only [fiberRestrictions, ite_eq_right hm, mem_preimage, bonding_projection] using ih

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]

/-- Onto monotone bonding maps have connected inverse-limit projection fibers. -/
theorem hasConnectedFibers_projection (hsurj : ∀ n, Function.Surjective (f n))
    (hconn : ∀ n, HasConnectedFibers (f n)) (n : ℕ) :
    HasConnectedFibers (projection f n) := by
  intro z
  by_cases hne : ((projection f n) ⁻¹' {z}).Nonempty
  · obtain ⟨x, hx⟩ := hne
    have hxz : projection f n x = z := hx
    rw [← hxz, ← coordinate_conditions_fiberRestrictions f n x]
    apply isPreconnected_coordinate_conditions f (fiberRestrictions f n x)
      (mapsTo_fiberRestrictions f n x)
    · intro m
      induction m with
      | zero => exact isCompact_singleton
      | succ m ih =>
        by_cases hm : m < n
        · simp only [fiberRestrictions, ite_eq_left hm]
          exact isCompact_singleton
        · simp only [fiberRestrictions, ite_eq_right hm]
          exact (ih.isClosed.preimage (f m).continuous).isCompact
    · intro m
      induction m with
      | zero => exact isPreconnected_singleton
      | succ m ih =>
        by_cases hm : m < n
        · simp only [fiberRestrictions, ite_eq_left hm]
          exact isPreconnected_singleton
        · simp only [fiberRestrictions, ite_eq_right hm]
          exact isPreconnected_preimage_of_connectedFibers (f m).continuous.isClosedMap
            (hconn m) ih (by simp [Set.range_eq_univ.mpr (hsurj m)])
  · rw [not_nonempty_iff_eq_empty.mp hne]
    exact isPreconnected_empty

/-- Every neighborhood in a compact inverse limit contains a single open coordinate cylinder. -/
theorem exists_coordinate_neighborhood (x : Limit f) {U : Set (Limit f)} (hU : U ∈ 𝓝 x) :
    ∃ (n : ℕ) (V : Set (X n)), IsOpen V ∧ projection f n x ∈ V ∧ projection f n ⁻¹' V ⊆ U := by
  have hK : IsCompact (interior U)ᶜ := isOpen_interior.isClosed_compl.isCompact
  have hx : x ∉ (interior U)ᶜ := not_not.mpr (mem_interior_iff_mem_nhds.mpr hU)
  rw [mem_compact_iff_projections f hK x] at hx
  push Not at hx
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, (projection f n '' (interior U)ᶜ)ᶜ,
    (hK.image (projection f n).continuous).isClosed.isOpen_compl, hn, ?_⟩
  intro y hy
  apply interior_subset
  by_contra h
  exact hy (mem_image_of_mem _ h)

/-- Onto monotone inverse sequences of locally connected compact Hausdorff spaces
are locally connected. -/
theorem locallyConnectedSpace_of_monotone [∀ n, LocallyConnectedSpace (X n)]
    (hsurj : ∀ n, Function.Surjective (f n)) (hconn : ∀ n, HasConnectedFibers (f n)) :
    LocallyConnectedSpace (Limit f) := by
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hU
  let : ∀ n, Nonempty (X n) := fun n ↦ ⟨projection f n x⟩
  obtain ⟨n, V, hV, hxV, hVU⟩ := exists_coordinate_neighborhood f x hU
  obtain ⟨W, hWV, hW, hxW, hWconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace (X n))
      (projection f n x) V (hV.mem_nhds hxV)
  refine ⟨projection f n ⁻¹' W, (preimage_mono hWV).trans hVU,
    hW.preimage (projection f n).continuous, hxW, ⟨⟨x, hxW⟩, ?_⟩⟩
  exact isPreconnected_preimage_of_connectedFibers (projection f n).continuous.isClosedMap
    (hasConnectedFibers_projection f hsurj hconn n) hWconn.isPreconnected
    (by simp [Set.range_eq_univ.mpr (surjective_projection f hsurj n)])

end SequentialInverseLimit
end TopologyByExample

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.HereditarilyUnicoherentSubcontinua
section _Consolidated_006

/-!
# Subcontinua of hereditarily unicoherent locally connected continua

Hereditary unicoherence is inherited by subspaces. In a compact Hausdorff
locally connected ambient space, each compact connected subset is locally
connected as well: intersections with closures of small connected ambient
neighborhoods provide a connected neighborhood basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Hereditary unicoherence is inherited by every subspace. -/
theorem HereditarilyUnicoherentSpace.subtype {X : Type*} [TopologicalSpace X]
    (hX : HereditarilyUnicoherentSpace X) (K : Set X) : HereditarilyUnicoherentSpace K := by
  intro A B hAc hA hBc hB
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  rw [Set.image_inter Subtype.val_injective]
  exact hX _ _ (hAc.image continuous_subtypeVal)
    (hA.image _ continuous_subtypeVal.continuousOn) (hBc.image continuous_subtypeVal)
    (hB.image _ continuous_subtypeVal.continuousOn)

/-- Compact connected subspaces of locally connected compact Hausdorff HUC spaces
are locally connected. -/
theorem HereditarilyUnicoherentSpace.locallyConnectedSpace_subtype {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [LocallyConnectedSpace X]
    (hX : HereditarilyUnicoherentSpace X) {K : Set X} (hKc : IsCompact K)
    (hK : IsPreconnected K) : LocallyConnectedSpace K := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro x U hU
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype K x U).mp hU
  obtain ⟨W, ⟨hWo, hW⟩, hxW, hWV⟩ :=
    (TopologicalSpace.IsTopologicalBasis.isOpen_isPreconnected (α := X)).exists_closure_subset hV
  refine ⟨Subtype.val ⁻¹' closure W, ?_, ?_, (preimage_mono hWV).trans hVU⟩
  · exact Filter.mem_of_superset ((hWo.preimage continuous_subtypeVal).mem_nhds hxW)
      (preimage_mono subset_closure)
  · apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_preimage_eq_inter_range, Subtype.range_val]
    exact hX _ _ isClosed_closure.isCompact hW.closure hKc hK

end TopologyByExample

end
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MonotoneInverseLimits
section _Consolidated_007

/-!
# Monotone inverse limits without onto bonding maps

The actual coordinate images are compact connected subspaces. Hereditary
unicoherence preserves connected fibers when bonding maps are restricted to
these images. Passing to this onto system proves local connectedness of the
original limit without imposing surjectivity on the original maps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- The bonding maps preserve the actual coordinate images of the inverse limit. -/
theorem mapsTo_projection_ranges (n : ℕ) :
    MapsTo (f n) (range (projection f (n + 1))) (range (projection f n)) := by
  rintro y ⟨x, rfl⟩
  exact ⟨x, (bonding_projection f n x).symm⟩

/-- Bonding maps restricted to the actual coordinate images are onto. -/
theorem surjective_restrict_projection_ranges (n : ℕ) :
    Function.Surjective
      (restrictBonding f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f) n) := by
  rintro ⟨y, x, rfl⟩
  exact ⟨⟨projection f (n + 1) x, ⟨x, rfl⟩⟩, Subtype.ext (bonding_projection f n x)⟩

/-- Restricting to the actual coordinate images loses no point of the inverse limit. -/
theorem surjective_restrictInclusion_projection_ranges :
    Function.Surjective
      (restrictInclusion f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f)) := by
  apply Set.range_eq_univ.mp
  rw [range_restrictInclusion]
  exact eq_univ_of_forall fun x n ↦ ⟨x, rfl⟩

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]
variable [∀ n, ConnectedSpace (X n)]

/-- Every actual coordinate image of a compact continuum inverse sequence is a continuum. -/
theorem isConnected_projection_range (n : ℕ) : IsConnected (range (projection f n)) :=
  isConnected_range (projection f n).continuous

/-- Monotonicity survives restriction to actual coordinate images when the factors are HUC. -/
theorem hasConnectedFibers_restrict_projection_ranges
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) (n : ℕ) :
    HasConnectedFibers
      (restrictBonding f (fun n ↦ range (projection f n)) (mapsTo_projection_ranges f) n) := by
  intro y
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val ''
      (restrictBonding f (fun n ↦ range (projection f n))
        (mapsTo_projection_ranges f) n ⁻¹' {y}) =
      f n ⁻¹' {y.val} ∩ range (projection f (n + 1)) := by
    ext z
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨congrArg Subtype.val (mem_singleton_iff.mp ha), a.property⟩
    · rintro ⟨hz, hr⟩
      exact ⟨⟨z, hr⟩, Subtype.ext (mem_singleton_iff.mp hz), rfl⟩
  rw [he]
  exact hX (n + 1) _ _ ((isClosed_singleton.preimage (f n).continuous).isCompact)
    (hconn n y.val) (isCompact_range (projection f (n + 1)).continuous)
    (isConnected_projection_range f (n + 1)).isPreconnected

/-- Non-onto monotone inverse sequences of locally connected HUC continua are locally connected. -/
theorem locallyConnectedSpace_of_monotone_nononto [∀ n, LocallyConnectedSpace (X n)]
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) : LocallyConnectedSpace (Limit f) := by
  let S : (n : ℕ) → Set (X n) := fun n ↦ range (projection f n)
  let g := restrictBonding f S (mapsTo_projection_ranges f)
  let : ∀ n, CompactSpace (S n) := fun n ↦
    isCompact_iff_compactSpace.mp (isCompact_range (projection f n).continuous)
  let : ∀ n, ConnectedSpace (S n) := fun n ↦
    isConnected_iff_connectedSpace.mp (isConnected_projection_range f n)
  let : ∀ n, LocallyConnectedSpace (S n) := fun n ↦
    (hX n).locallyConnectedSpace_subtype (isCompact_range (projection f n).continuous)
      (isConnected_projection_range f n).isPreconnected
  let : LocallyConnectedSpace (Limit (X := fun n ↦ S n) g) :=
    locallyConnectedSpace_of_monotone (X := fun n ↦ S n) g
      (surjective_restrict_projection_ranges f)
      (hasConnectedFibers_restrict_projection_ranges f hX hconn)
  let j := restrictInclusion f S (mapsTo_projection_ranges f)
  exact (j.continuous.isClosedMap.isQuotientMap j.continuous
    (surjective_restrictInclusion_projection_ranges f)).isCoinducing.locallyConnectedSpace

/-- A monotone inverse limit preserves the locally connected HUC continuum structure
without onto maps. -/
theorem huc_continuum_monotone_limit [∀ n, LocallyConnectedSpace (X n)]
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n))
    (hconn : ∀ n, HasConnectedFibers (f n)) :
    CompactSpace (Limit f) ∧ ConnectedSpace (Limit f) ∧
      LocallyConnectedSpace (Limit f) ∧ HereditarilyUnicoherentSpace (Limit f) :=
  ⟨inferInstance, inferInstance, locallyConnectedSpace_of_monotone_nononto f hX hconn,
    hereditarilyUnicoherentSpace f hX⟩

end TopologyByExample.SequentialInverseLimit

end
end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.NovakDisjointSupports
section _Consolidated_008

/-!
# Disjoint supports in an infinite set of ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.NovakDisjointSupports

/-- Every infinite collection of ultrafilters contains a disjointly supported sequence. -/
theorem exists_disjoint_supports {S : Set (Ultrafilter ℕ)} (hS : S.Infinite) :
    ∃ (p : ℕ → Ultrafilter ℕ) (A : ℕ → Set ℕ),
      (∀ n, p n ∈ S) ∧ (∀ n, A n ∈ p n) ∧
        Pairwise (fun a b ↦ Disjoint (A a) (A b)) := by
  obtain ⟨p, A, hpA, hA⟩ := StoneCechNaturals.exists_disjoint_supports hS
  exact ⟨fun n ↦ (p n).val, A, fun n ↦ (p n).property, hpA, hA⟩

/-- Every infinite closed subset of beta N has cardinality two to the continuum. -/
theorem cardinal_infinite_closed {S : Set (Ultrafilter ℕ)} (hS : IsClosed S)
    (hI : S.Infinite) : Cardinal.mk S = 2 ^ Cardinal.continuum := by
  obtain ⟨p, A, hpS, hpA, hA⟩ := exists_disjoint_supports hI
  exact NovakUltrafilterEmbedding.cardinal_closed_of_disjoint_supports hS p hpS A hA hpA

end TopologyByExample.NovakDisjointSupports

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.OpenProblemTheorems
section _Consolidated_009

/-!
# Canonical theorems integrated from solved open problems

This module exposes universe-polymorphic canonical versions of general topological theorems proved
in `TopologyByExample.OpenProblems.Solutions`:

1. **Xu–Shen–Xi–Zhao theorem (`TBE-OP-4890`)**: every first-countable well-filtered $T_0$ space is
   sober (`soberSpace_of_firstCountable_of_wellFiltered`).
2. **σ-compact CDH local compactness without Baire (`TBE-OP-4921`)**: every σ-compact
   second-countable Hausdorff countable dense homogeneous space is locally compact
   (`locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh`).
3. **Second-countable CDH spaces have open orbits (`TBE-OP-4916`)**: every second-countable
   countable dense homogeneous space has open homeomorphism orbits
   (`openOrbitsSpace_of_secondCountable_cdh`), whence every connected one is homogeneous.
4. **Compact scattered spaces are sequentially compact (`TBE-OP-4915`)**: without any separation
   assumption (`seqCompactSpace_of_compact_scattered`).
5. **Countable well-filtered locally compact spaces are first countable (`TBE-OP-4914`)**: without
   coherence or $T_0$ (`firstCountableTopology_of_countable_wellFiltered_locallyCompact`), whence
   every countable sober locally compact space is second countable.
6. **Disjoint sum reflects open homeomorphism orbits (`TBE-OP-4941`)**: a clopen subspace of a
   space with open orbits has open orbits, so `X ⊕ Y` has open orbits iff both `X` and `Y` do
   (`openOrbitsSpace_sum_iff`).
7. **Gryzlov's theorem for first-countable compact `T₁` spaces (`TBE-OP-4851`)**: every compact
   first-countable `T₁` space has cardinality at most `𝔠`
   (`gryzlov_compact_firstCountable_t1_card_le_continuum`).
8. **De la Vega's theorem (`TBE-OP-0080`)** and **Morita's conjectures M(a), M(b), M(c)
   (`TBE-OP-0019`, `TBE-OP-0042`, `TBE-OP-0066`)** re-exported as general theorems.

The proofs of (3)–(7) are universe-polymorphic adaptations of the corresponding proofs in
`TopologyByExample.OpenProblems.Solutions` (written under the direction of Lucas Wiman).
This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Ordinal

universe u

namespace TopologyByExample.OpenProblemTheorems

/-! ### 1. First-countable well-filtered `T₀` spaces are sober (TBE-OP-4890) -/

/-- Every first-countable, well-filtered, `T₀` space is sober (Xu–Shen–Xi–Zhao). -/
theorem soberSpace_of_firstCountable_of_wellFiltered {X : Type u} [TopologicalSpace X]
    [T0Space X] [FirstCountableTopology X] [WellFilteredSpace X] : SoberSpace X :=
  have : QuasiSober X :=
    TopologyByExample.FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered
  ⟨⟩

/-! ### 2. σ-compact second-countable Hausdorff CDH spaces are locally compact (TBE-OP-4921) -/

/-- Every σ-compact, second-countable, Hausdorff, countable dense homogeneous space is locally
compact, without a Baire hypothesis. -/
theorem locallyCompactSpace_of_sigmaCompact_secondCountable_t2_cdh {X : Type u}
    [TopologicalSpace X] [SigmaCompactSpace X] [SecondCountableTopology X] [T2Space X]
    [CountableDenseHomogeneousSpace X] : LocallyCompactSpace X :=
  TopologyByExample.CdhLocallyCompact.locallyCompactSpace

/-! ### 3. Second-countable CDH spaces have open orbits (TBE-OP-4916) -/

section SecondCountableCdh

private def cdhOrbit {X : Type u} [TopologicalSpace X] (x : X) : Set X :=
  {y | ∃ h : X ≃ₜ X, h x = y}

private theorem isOpen_cdhOrbit_of_nonempty_interior {X : Type u} [TopologicalSpace X]
    {x : X} (hx : (interior (cdhOrbit x)).Nonempty) : IsOpen (cdhOrbit x) := by
  obtain ⟨z, hz⟩ := hx
  obtain ⟨m, rfl⟩ := interior_subset hz
  refine isOpen_iff_forall_mem_open.2 ?_
  rintro _ ⟨k, rfl⟩
  let φ : X ≃ₜ X := m.symm.trans k
  refine ⟨φ '' interior (cdhOrbit x), ?_, φ.isOpenMap _ isOpen_interior, ⟨m x, hz, by simp [φ]⟩⟩
  rintro _ ⟨_, hw, rfl⟩
  obtain ⟨j, rfl⟩ := interior_subset hw
  exact ⟨j.trans φ, rfl⟩

/-- Every second-countable, countable dense homogeneous space has open homeomorphism orbits,
with no Baire or separation hypothesis. -/
theorem openOrbitsSpace_of_secondCountable_cdh {X : Type u} [TopologicalSpace X]
    [SecondCountableTopology X] [CountableDenseHomogeneousSpace X] : OpenOrbitsSpace X := by
  refine ⟨fun x ↦ isOpen_cdhOrbit_of_nonempty_interior ?_⟩
  by_contra hne
  rw [not_nonempty_iff_eq_empty, interior_eq_empty_iff_dense_compl] at hne
  obtain ⟨D, hDsub, hDc, hDd⟩ := hne.exists_countable_dense_subset
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out (insert x D) D
    (hDc.insert x) (hDd.mono (subset_insert _ _)) hDc hDd
  have : h x ∈ D := hh ▸ mem_image_of_mem h (mem_insert x D)
  exact hDsub this ⟨h, rfl⟩

end SecondCountableCdh

/-! ### 4. Compact scattered spaces are sequentially compact (TBE-OP-4915) -/

section CompactScattered

private def meetsSubsequences {X : Type u} [TopologicalSpace X] (u : ℕ → X) (K : Set X) : Prop :=
  ∀ φ : ℕ → ℕ, StrictMono φ → ∃ x ∈ K, MapClusterPt x atTop (u ∘ φ)

private theorem exists_minimal_closed {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (u : ℕ → X) : ∃ K, Minimal (fun K ↦ IsClosed K ∧ meetsSubsequences u K) K := by
  let S : Set (Set X) := {K | IsClosed K ∧ meetsSubsequences u K}
  have hu : univ ∈ S := ⟨isClosed_univ, fun φ _ ↦
    isCompact_univ.exists_clusterPt (f := map (u ∘ φ) atTop) (le_principal_iff.2 univ_mem)⟩
  refine (zorn_superset_nonempty S ?_ univ hu).imp fun _ h ↦ h.2
  intro C hCS hchain hne
  have : Nonempty C := hne.to_subtype
  refine ⟨⋂ c : C, (c : Set X), ⟨isClosed_iInter (fun c ↦ (hCS c.property).1), ?_⟩,
    fun c hc ↦ iInter_subset (fun d : C ↦ (d : Set X)) ⟨c, hc⟩⟩
  intro φ hφ
  let L : Set X := {x | MapClusterPt x atTop (u ∘ φ)}
  have hcL (c : C) : IsClosed ((c : Set X) ∩ L) :=
    (hCS c.property).1.inter isClosed_setOfPred_clusterPt
  have hrev : IsChain (· ⊇ ·) C := hchain.symm
  have hd := hrev.directedOn.directed_val
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun c : C ↦ (c : Set X) ∩ L)
    (fun c d ↦ by
      obtain ⟨e, hec, hed⟩ := hd c d
      exact ⟨e, inter_subset_inter_left _ hec, inter_subset_inter_left _ hed⟩)
    (fun c ↦ (hCS c.property).2 φ hφ) (fun c ↦ (hcL c).isCompact) hcL
  exact ⟨x, mem_iInter.2 (fun c ↦ (mem_iInter.1 hx c).1),
    (mem_iInter.1 hx ⟨hne.some, hne.some_mem⟩).2⟩

/-- Every compact scattered space is sequentially compact, with no separation assumption. -/
theorem seqCompactSpace_of_compact_scattered {X : Type u} [TopologicalSpace X] [CompactSpace X]
    [ScatteredSpace X] : SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨K, hK⟩ := exists_minimal_closed u
  obtain ⟨a, ha, -⟩ := hK.prop.2 id strictMono_id
  obtain ⟨x, hx, U, hU, hUK⟩ :=
    (scatteredSpace_iff_exists_isolated.1 ‹ScatteredSpace X›) K ⟨a, ha⟩
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
  have hremove : ¬ meetsSubsequences u (K \ V) := by
    intro h
    have heq := hK.eq_of_subset ⟨hK.prop.1.sdiff hV, h⟩ sdiff_subset
    exact ((heq.symm ▸ hx : x ∈ K \ V).2 hxV)
  unfold meetsSubsequences at hremove
  push Not at hremove
  obtain ⟨φ, hφ, hav⟩ := hremove
  refine ⟨x, mem_univ x, φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro W hW hxW
  by_contra h
  obtain ⟨ψ, hψ, hout⟩ := extraction_of_frequently_atTop (not_eventually.1 h)
  obtain ⟨y, hy, hcl⟩ := hK.prop.2 (φ ∘ ψ) (hφ.comp hψ)
  have hcl' : MapClusterPt y atTop ((u ∘ φ) ∘ ψ) := hcl
  have hyV : y ∈ V := by
    by_contra hyV
    exact hav y ⟨hy, hyV⟩ (hcl'.of_comp hψ.tendsto_atTop)
  have hyx : y = x := hUK ⟨hVU hyV, hy⟩
  exact (hW.isClosed_compl.mem_of_mapClusterPt hcl' (Eventually.of_forall hout)) (hyx ▸ hxW)

end CompactScattered

/-! ### 5. Countable well-filtered locally compact spaces are first countable (TBE-OP-4914) -/

/-- Every countable, well-filtered, locally compact space is first countable (and hence second
countable), without coherence or `T₀`. -/
theorem firstCountableTopology_of_countable_wellFiltered_locallyCompact {X : Type u}
    [TopologicalSpace X] [Countable X] [WellFilteredSpace X] [LocallyCompactSpace X] :
    FirstCountableTopology X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  let : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let V (n : ℕ) : Set X := if e n ⤳ x then univ else (closure {e n})ᶜ
  have hV (n : ℕ) : V n ∈ 𝓝 x := by
    dsimp only [V]
    split_ifs with hn
    · exact univ_mem
    · exact isClosed_closure.isOpen_compl.mem_nhds (fun hx ↦ hn (specializes_iff_mem_closure.2 hx))
  let C := {K : Set X // K ∈ 𝓝 x ∧ IsCompact K ∧ IsSaturated K}
  have shrink (U : Set X) (hU : U ∈ 𝓝 x) : ∃ K : C, K.val ⊆ U := by
    obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨K, hk, hKO, hc⟩ := LocallyCompactSpace.local_compact_nhds x O (hO.mem_nhds hx)
    refine ⟨⟨saturation K, mem_of_superset hk (subset_saturation K),
      IsCompact.saturation hc, isSaturated_saturation K⟩, ?_⟩
    exact fun y hy ↦ hOU (hy O ⟨hO, hKO⟩)
  let K : ℕ → C :=
    Nat.rec (shrink univ univ_mem).choose fun n prev ↦
      (shrink (prev.val ∩ V n) (inter_mem prev.property.1 (hV n))).choose
  have step (n : ℕ) : (K (n + 1)).val ⊆ (K n).val ∩ V n :=
    (shrink _ (inter_mem (K n).property.1 (hV n))).choose_spec
  have anti : Antitone (fun n ↦ (K n).val) :=
    antitone_nat_of_succ_le fun n ↦ (step n).trans inter_subset_left
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ (K n).val) := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
    · obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
      let 𝒦 : Set (Set X) := range fun n ↦ (K n).val
      have hcap : ⋂₀ 𝒦 ⊆ O := by
        intro y hy
        obtain ⟨n, rfl⟩ := he y
        by_contra hout
        have hn : ¬ e n ⤳ x := fun h ↦ hout (h.mem_open hO hx)
        have hyV := (step n (hy _ ⟨n + 1, rfl⟩)).2
        have hnot : e n ∉ closure {e n} := by simpa [V, hn] using hyV
        exact hnot (subset_closure (mem_singleton _))
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
        (range_nonempty _) anti.directed_ge.directedOn_range
        (fun _ ⟨k, h⟩ ↦ h ▸ (K k).property.2) O hO hcap
      exact ⟨n, trivial, hn.trans hOU⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset (K n).property.1 hn
  exact hb.isCountablyGenerated

/-! ### 6. Disjoint sum reflects open homeomorphism orbits (TBE-OP-4941) -/

section SumOpenOrbits

private theorem localize {X : Type u} [TopologicalSpace X] {C : Set X} (h : X ≃ₜ X)
    {D : Set X} (hD : IsClopen D) (hDC : D ⊆ C) (hinv : ∀ t, t ∈ D ↔ h t ∈ D)
    {x y : C} (hx : ↑x ∈ D) (hxy : h x = y) : ∃ k : C ≃ₜ C, k x = y := by
  classical
  have hsym t : h.symm t ∈ D ↔ t ∈ D := by simpa using hinv (h.symm t)
  let k : X ≃ₜ X :=
    { toFun := D.piecewise h id
      invFun := D.piecewise h.symm id
      left_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, (hinv t).1]
      right_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, hsym]
      continuous_toFun := h.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id
      continuous_invFun := h.symm.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id }
  have hC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ D.piecewise h id t ∈ C
    by_cases ht : t ∈ D
    · simp [piecewise, ht, hDC ht, hDC ((hinv t).1 ht)]
    · simp [piecewise, ht]
  exact ⟨k.subtype hC, Subtype.ext (by change D.piecewise h id x = ↑y; simp [piecewise, hx, hxy])⟩

private theorem exchange {X : Type u} [TopologicalSpace X] {C : Set X} (hC : IsClopen C)
    {x y : C} (h : X ≃ₜ X) (hxy : h x = y) {S : Set X} (hS : IsClopen S)
    (hx : ↑x ∈ S) (hy : ↑y ∉ S) : ∃ k : C ≃ₜ C, k x = y := by
  classical
  let U := (C ∩ S) ∩ h ⁻¹' (C ∩ Sᶜ)
  let V := h.symm ⁻¹' U
  have hU : IsClopen U := (hC.inter hS).inter ((hC.inter hS.compl).preimage h.continuous)
  have hV : IsClopen V := hU.preimage h.symm.continuous
  have hxU : ↑x ∈ U := ⟨⟨x.property, hx⟩, by simpa [hxy] using And.intro y.property hy⟩
  have hUV (t : X) (ht : t ∈ V) : t ∈ C ∩ Sᶜ := by
    have H : h (h.symm t) ∈ C ∩ Sᶜ := ht.2
    simpa using H
  have disj (t : X) (ht : t ∈ V) : t ∉ U := fun hu ↦ (hUV t ht).2 hu.1.2
  have move (t : X) (ht : t ∈ U) : h t ∈ V := by simpa [V] using ht
  let f := U.piecewise h (V.piecewise h.symm id)
  have cont : Continuous f := h.continuous.piecewise (by simp [hU.frontier_eq])
    (h.symm.continuous.piecewise (by simp [hV.frontier_eq]) continuous_id)
  have invol (t : X) : f (f t) = t := by
    by_cases hu : t ∈ U
    · simp [f, piecewise, hu, disj _ (move _ hu), move _ hu]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, hv']
    · simp [f, piecewise, hu, hv]
  let k : X ≃ₜ X := ⟨⟨f, f, invol, invol⟩, cont, cont⟩
  have invC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ f t ∈ C
    by_cases hu : t ∈ U
    · simp [f, hu, hu.1.1, (hUV _ (move _ hu)).1]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, (hUV _ hv).1, hv'.1.1]
    · simp [f, piecewise, hu, hv]
  exact ⟨k.subtype invC, Subtype.ext (by change f x = ↑y; simp [f, hxU, hxy])⟩

private theorem orbit_clopen {X : Type u} [TopologicalSpace X] [OpenOrbitsSpace X] (x : X) :
    IsClopen (cdhOrbit x) := by
  refine ⟨isOpen_compl_iff.mp ?_, OpenOrbitsSpace.out x⟩
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
  rintro z ⟨h, rfl⟩ ⟨g, hg⟩
  exact hy ⟨g.trans h.symm, by simp [hg]⟩

private theorem restrictOrbit {X : Type u} [TopologicalSpace X] [OpenOrbitsSpace X]
    {C : Set X} (hC : IsClopen C) (x y : C) (hy : ↑y ∈ cdhOrbit (x : X)) :
    ∃ k : C ≃ₜ C, k x = y := by
  classical
  let D := C ∩ cdhOrbit (x : X)
  have hD : IsClopen D := hC.inter (orbit_clopen _)
  have hxD : ↑x ∈ D := ⟨x.property, Homeomorph.refl X, rfl⟩
  have hyD : ↑y ∈ D := ⟨y.property, hy⟩
  obtain ⟨h, hxy⟩ := hy
  by_cases split : ∃ (S : Set X) (z : X), IsClopen S ∧ z ∈ D ∧ ↑x ∈ S ∧ z ∉ S
  · obtain ⟨S, z, hS, hzD, hxS, hzS⟩ := split
    by_cases hyS : ↑y ∈ S
    · obtain ⟨g, hg⟩ := hzD.2
      let z' : C := ⟨z, hzD.1⟩
      obtain ⟨a, ha⟩ := exchange (x := x) (y := z') hC g hg hS hxS hzS
      obtain ⟨b, hb⟩ := exchange (x := y) (y := z') hC (h.symm.trans g)
        (by simp [← hxy, hg, z']) hS hyS hzS
      exact ⟨a.trans b.symm, by simp [ha, ← hb]⟩
    · exact exchange hC h hxy hS hxS hyS
  · have all_mem {S : Set X} (hs : IsClopen S) (hxS : ↑x ∈ S) : D ⊆ S := by
      intro z hz
      by_contra h
      exact split ⟨S, z, hs, hz, hxS, h⟩
    have same {S : Set X} (hs : IsClopen S) (hyS : ↑y ∈ S) : ↑x ∈ S := by
      by_contra hxS
      exact (all_mem hs.compl hxS hyD) hyS
    have forward : D ⊆ h ⁻¹' D := all_mem (hD.preimage h.continuous) (by simpa [hxy] using hyD)
    have backward : D ⊆ h.symm ⁻¹' D := all_mem (hD.preimage h.symm.continuous)
      (same (hD.preimage h.symm.continuous) (by simpa [← hxy] using hxD))
    exact localize h hD inter_subset_left
      (fun t ↦ ⟨fun ht ↦ forward ht, fun ht ↦ by simpa using backward ht⟩) hxD hxy

/-- A clopen subspace of a space with open homeomorphism orbits has open homeomorphism orbits. -/
theorem openOrbitsSpace_of_isClopen {X : Type u} [TopologicalSpace X] [OpenOrbitsSpace X]
    {C : Set X} (hC : IsClopen C) : OpenOrbitsSpace C := by
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr fun y ⟨h, hxy⟩ ↦ ?_⟩
  have ho := (orbit_clopen (y : X)).isOpen.preimage (continuous_subtypeVal (p := (· ∈ C)))
  refine Filter.mem_of_superset (ho.mem_nhds (x := y) ⟨Homeomorph.refl X, rfl⟩) ?_
  intro z hz
  obtain ⟨k, hk⟩ := restrictOrbit hC y z hz
  exact ⟨h.trans k, by simp [hxy, hk]⟩

/-- A disjoint sum `X ⊕ Y` has open homeomorphism orbits if and only if both `X` and `Y` do. -/
theorem openOrbitsSpace_sum_iff {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    OpenOrbitsSpace (X ⊕ Y) ↔ OpenOrbitsSpace X ∧ OpenOrbitsSpace Y := by
  refine ⟨fun h ↦ ⟨?_, ?_⟩, fun ⟨hX, hY⟩ ↦ TopologyByExample.HomeoGroups.sum_openOrbits⟩
  · exact (Homeomorph.openOrbitsSpace_iff
      (IsOpenEmbedding.inl (Y := Y)).isEmbedding.toHomeomorph).mpr
      (openOrbitsSpace_of_isClopen isClopen_range_inl)
  · exact (Homeomorph.openOrbitsSpace_iff
      (IsOpenEmbedding.inr (X := X)).isEmbedding.toHomeomorph).mpr
      (openOrbitsSpace_of_isClopen isClopen_range_inr)

end SumOpenOrbits

/-! ### 7. Gryzlov's theorem for compact first-countable `T₁` spaces (TBE-OP-4851) -/

section Gryzlov

private theorem eq_univ_of_closed {X : Type u} [TopologicalSpace X] [CompactSpace X] [T1Space X]
    {M : Set X} (B : X → ℕ → Set X) (hBo : ∀ x n, IsOpen (B x n)) (hBx : ∀ x n, x ∈ B x n)
    (hBb : ∀ x, ∀ V ∈ 𝓝 x, ∃ n, B x n ⊆ V)
    (ha : ∀ s : Finset (X × ℕ), (∀ p ∈ s, p.1 ∈ M) → (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      ∃ w ∈ M, w ∉ ⋃ p ∈ s, B p.1 p.2)
    (hb : ∀ f : ℕ → X, (∀ n, f n ∈ M) → ∃ z ∈ M, MapClusterPt z atTop f) : M = univ := by
  classical
  by_contra hne
  obtain ⟨q, hq⟩ := nonempty_compl.2 hne
  have havoid : ∀ y : M, ∃ n, q ∉ B y n := fun y ↦ by
    obtain ⟨n, hn⟩ := hBb y.val {q}ᶜ
      (isOpen_compl_singleton.mem_nhds fun h ↦ hq (h ▸ y.property))
    exact ⟨n, fun h ↦ hn h rfl⟩
  choose idx hidx using havoid
  let g : M → Set X := fun y ↦ (B y (idx y))ᶜ
  let P : Set (Set (Set X)) :=
    {𝒦 | (∀ K ∈ 𝒦, IsClosed K) ∧ ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → (M ∩ ⋂₀ ↑t).Nonempty}
  have hK₀ : range g ∈ P := by
    refine ⟨?_, fun t ht ↦ ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact (hBo _ _).isClosed_compl
    · rw [← image_univ] at ht
      obtain ⟨t', -, rfl⟩ := Finset.subset_set_image_iff.1 ht
      by_contra hempty
      let s : Finset (X × ℕ) := t'.image fun y ↦ (y.val, idx y)
      have hsM : ∀ p ∈ s, p.1 ∈ M := by
        intro p hp
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact y.property
      have hsq : (⋃ p ∈ s, B p.1 p.2) ≠ univ := by
        intro h
        have hqU : q ∈ ⋃ p ∈ s, B p.1 p.2 := h ▸ mem_univ q
        obtain ⟨p, hp, hqp⟩ := mem_iUnion₂.1 hqU
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact hidx y hqp
      obtain ⟨w, hwM, hw⟩ := ha s hsM hsq
      refine hempty ⟨w, hwM, ?_⟩
      simp only [Finset.coe_image, sInter_image, mem_iInter₂]
      intro y hy hwy
      exact hw (mem_iUnion₂.2 ⟨(y.val, idx y), Finset.mem_image_of_mem _ hy, hwy⟩)
  obtain ⟨𝒦, h𝒦₀, h𝒦⟩ := zorn_subset_nonempty P (fun c hcP hc hcn ↦ by
    refine ⟨⋃₀ c, ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨𝒦, h𝒦c, hK𝒦⟩ := mem_sUnion.1 hK
      exact (hcP h𝒦c).1 K hK𝒦
    · obtain ⟨𝒦, h𝒦c, ht𝒦⟩ := hc.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hcn
        t.finite_toSet ht
      exact (hcP h𝒦c).2 t ht𝒦) (range g) hK₀
  have h𝒦P : 𝒦 ∈ P := h𝒦.prop
  let ι := {t : Finset (Set X) // ↑t ⊆ 𝒦}
  let F : Filter X := ⨅ t : ι, 𝓟 (M ∩ ⋂₀ ↑t.val)
  have : Nonempty ι := ⟨⟨∅, by simp⟩⟩
  have hF : NeBot F := by
    refine iInf_neBot_of_directed' (fun t₁ t₂ ↦ ?_) fun t ↦ ?_
    · refine ⟨⟨t₁.val ∪ t₂.val, ?_⟩, ?_, ?_⟩
      · rw [Finset.coe_union]
        exact union_subset t₁.property t₂.property
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
    · exact principal_neBot_iff.2 (h𝒦P.2 t.val t.property)
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace F
  have hyc : ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → y ∈ closure (M ∩ ⋂₀ ↑t) := fun t ht ↦
    hy.mem_closure_of_mem _ (mem_iInf_of_mem (⟨t, ht⟩ : ι) (mem_principal_self _))
  have hnot : ∀ n, (B y n)ᶜ ∉ 𝒦 := by
    intro n hn
    have h1 := hyc {(B y n)ᶜ} (by simpa using hn)
    simp only [Finset.coe_singleton, sInter_singleton] at h1
    exact closure_minimal inter_subset_right (hBo y n).isClosed_compl h1 (hBx y n)
  have hyM : y ∉ M := fun hyM ↦ hnot (idx ⟨y, hyM⟩) (h𝒦₀ ⟨⟨y, hyM⟩, rfl⟩)
  have hsep : ∀ n, ∃ t : Finset (Set X), ↑t ⊆ 𝒦 ∧ M ∩ ⋂₀ ↑t ⊆ B y n := by
    intro n
    by_contra hcon
    push Not at hcon
    refine hnot n (h𝒦.2 ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩ (subset_insert _ _) (mem_insert _ _))
    · rcases hK with rfl | hK
      · exact (hBo y n).isClosed_compl
      · exact h𝒦P.1 K hK
    · have ht' : ↑(t.erase (B y n)ᶜ) ⊆ 𝒦 := by
        intro K hK
        rw [Finset.coe_erase] at hK
        exact (ht hK.1).resolve_left hK.2
      obtain ⟨w, ⟨hwM, hw⟩, hwB⟩ := not_subset.1 (hcon _ ht')
      refine ⟨w, hwM, fun K hK ↦ ?_⟩
      by_cases hKe : K = (B y n)ᶜ
      · exact hKe ▸ hwB
      · exact hw K (Finset.mem_erase.2 ⟨hKe, hK⟩)
  choose t ht htB using hsep
  let T : ℕ → Finset (Set X) := fun n ↦ (Finset.range (n + 1)).biUnion t
  have hT : ∀ n, ↑(T n) ⊆ 𝒦 := by
    intro n K hK
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.1 hK
    exact ht k hk
  choose z hzM hzT using fun n ↦ h𝒦P.2 (T n) (hT n)
  obtain ⟨zl, hzlM, hzl⟩ := hb z hzM
  have hzlB : ∀ n, zl ∈ B y n := by
    intro n
    refine htB n ⟨hzlM, fun K hK ↦ ?_⟩
    have hKc : IsClosed K := h𝒦P.1 K (ht n hK)
    have hev : K ∈ map z atTop := by
      refine mem_map.2 (mem_atTop_sets.2 ⟨n, fun m hm ↦ hzT m K ?_⟩)
      exact Finset.mem_biUnion.2 ⟨n, Finset.mem_range.2 (by omega), hK⟩
    exact hKc.closure_eq ▸ hzl.mem_closure_of_mem _ hev
  have hzy : zl = y := by
    by_contra hne'
    obtain ⟨n, hn⟩ := hBb y {zl}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hne'))
    exact hn (hzlB n) rfl
  exact hyM (hzy ▸ hzlM)

private theorem mk_iUnion_le_mul_u {ι : Type} {α : Type u} (f : ι → Set α) {c : Cardinal.{u}}
    (hc : ∀ i, #(f i) ≤ c) : #(⋃ i, f i) ≤ Cardinal.lift.{u, 0} #ι * c := by
  have h1 : (⋃ i : ι, f i) = ⋃ i : ULift.{u} ι, f i.down := by
    ext x; simp
  rw [h1]
  refine mk_iUnion_le_sum_mk.trans ?_
  calc
    Cardinal.sum (fun i : ULift.{u} ι ↦ #(f i.down)) ≤ Cardinal.sum (fun _ : ULift.{u} ι ↦ c) :=
      Cardinal.sum_le_sum _ _ fun i ↦ hc i.down
    _ = #(ULift.{u} ι) * c := by simp
    _ = Cardinal.lift.{u, 0} #ι * c := by rw [mk_uLift]

private theorem mk_finset_le_continuum_u {α : Type u} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    exact mk_le_aleph0.trans aleph0_lt_continuum.le

private theorem lift_omegaOne_le_continuum : Cardinal.lift.{u, 0} #OmegaOne ≤ 𝔠 := by
  have hmk : #OmegaOne ≤ (𝔠 : Cardinal.{0}) := by
    have h : #OmegaOne = aleph 1 := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    rw [h]
    exact aleph_one_le_continuum
  have h1 := Cardinal.lift_le.{u, 0}.2 hmk
  rwa [Cardinal.lift_continuum] at h1

/-- **Gryzlov's theorem** for first-countable spaces: every compact, first-countable `T₁` space
has cardinality at most `𝔠`. -/
theorem gryzlov_compact_firstCountable_t1_card_le_continuum {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T1Space X] [FirstCountableTopology X] : #X ≤ 𝔠 := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
  obtain ⟨x₀⟩ := hn
  have hbase : ∀ x : X, ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ x ∈ B n) ∧
      ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
    intro x
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 x)
    choose B hBu hBo hxB using fun n ↦ mem_nhds_iff.1 (hu.mem n)
    refine ⟨B, fun n ↦ ⟨hBo n, hxB n⟩, fun V hV ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.mem_iff.1 hV
    exact ⟨n, (hBu n).trans hn⟩
  choose B hB hBb using hbase
  let pick : Finset (X × ℕ) → X := fun s ↦
    if h : (⋃ p ∈ s, B p.1 p.2) ≠ univ then Classical.choose (nonempty_compl.2 h) else x₀
  have hpick : ∀ s : Finset (X × ℕ), (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      pick s ∉ ⋃ p ∈ s, B p.1 p.2 := fun s h ↦ by
    simp only [pick, dite_eq_left_of_eq_true (eq_true h)]
    exact Classical.choose_spec (nonempty_compl.2 h)
  let clu : (ℕ → X) → X := fun f ↦ Classical.choose (exists_clusterPt_of_compactSpace (map f atTop))
  have hclu : ∀ f : ℕ → X, MapClusterPt (clu f) atTop f := fun f ↦
    Classical.choose_spec (exists_clusterPt_of_compactSpace (map f atTop))
  let step : Set X → Set X := fun S ↦
    S ∪ range (fun u : Finset (↥S × ℕ) ↦ pick (u.image fun p ↦ (p.1.val, p.2))) ∪
      range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)
  let F : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec ↦
      step (⋃ β : Iio α, rec β.val β.property)
  have hF_eq : ∀ α : OmegaOne, F α = step (⋃ β : Iio α, F β.val) := fun α ↦ by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hstep_sub : ∀ S : Set X, S ⊆ step S := fun S ↦ subset_union_left.trans subset_union_left
  have hF_sub : ∀ {β α : OmegaOne}, β < α → F β ⊆ F α := fun {β α} hβα ↦ by
    rw [hF_eq α]
    exact (subset_iUnion (fun γ : Iio α ↦ F γ.val) ⟨β, hβα⟩).trans (hstep_sub _)
  have hF_mono : Monotone F := fun β α hle ↦ by
    rcases hle.lt_or_eq with hlt | rfl
    · exact hF_sub hlt
    · exact Subset.rfl
  have hc_add : (𝔠 : Cardinal.{u}) + 𝔠 = 𝔠 := add_eq_self aleph0_lt_continuum.le
  have hc_mul : (𝔠 : Cardinal.{u}) * 𝔠 = 𝔠 := mul_eq_self aleph0_lt_continuum.le
  have hF_card : ∀ α : OmegaOne, #(F α) ≤ 𝔠 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      set S : Set X := ⋃ β : Iio α, F β.val
      have hIio : Cardinal.lift.{u, 0} #(Iio α) ≤ ℵ₀ := by
        have h0 : #(Iio α) ≤ (ℵ₀ : Cardinal.{0}) :=
          le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α)
        simpa using Cardinal.lift_le.{u, 0}.2 h0
      have hS : #S ≤ 𝔠 := by
        calc
          #S ≤ Cardinal.lift.{u, 0} #(Iio α) * 𝔠 := mk_iUnion_le_mul_u _ fun β ↦ ih β.val β.property
          _ ≤ ℵ₀ * 𝔠 := mul_le_mul' hIio le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := hc_mul
      have hprod : #(↥S × ℕ) ≤ 𝔠 := by
        rw [mk_prod, lift_id', mk_nat, lift_aleph0]
        calc
          #S * ℵ₀ ≤ 𝔠 * 𝔠 := mul_le_mul' hS aleph0_lt_continuum.le
          _ = 𝔠 := hc_mul
      have hseq : #(ℕ → ↥S) ≤ 𝔠 := by
        rw [mk_arrow, lift_id', mk_nat, lift_aleph0]
        calc
          #S ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hS
          _ = 𝔠 := continuum_power_aleph0
      calc
        #(step S) ≤ #((S ∪ range (fun u : Finset (↥S × ℕ) ↦
              pick (u.image fun p ↦ (p.1.val, p.2))) : Set X)) +
            #(range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)) := mk_union_le _ _
        _ ≤ (#S + #(Finset (↥S × ℕ))) + #(ℕ → ↥S) :=
            add_le_add ((mk_union_le _ _).trans (add_le_add le_rfl mk_range_le)) mk_range_le
        _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hS (mk_finset_le_continuum_u hprod)) hseq
        _ = 𝔠 := by rw [hc_add, hc_add]
  let M : Set X := ⋃ α : OmegaOne, F α
  have hcount : ∀ {ι : Type u} [Countable ι] (x : ι → X), (∀ i, x i ∈ M) →
      ∃ γ : OmegaOne, ∀ i, x i ∈ ⋃ β : Iio (Order.succ γ), F β.val := by
    intro ι _ x hx
    choose α hα using fun i ↦ mem_iUnion.1 (hx i)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    exact ⟨γ, fun i ↦ mem_iUnion.2 ⟨⟨γ, Order.lt_succ γ⟩, hF_mono (hγ ⟨i, rfl⟩) (hα i)⟩⟩
  have hMstep : ∀ γ : OmegaOne, step (⋃ β : Iio (Order.succ γ), F β.val) ⊆ M := fun γ ↦ by
    rw [← hF_eq]
    exact subset_iUnion F _
  have hMU : M = univ := by
    refine eq_univ_of_closed B (fun x n ↦ (hB x n).1) (fun x n ↦ (hB x n).2) hBb
      (fun s hs hsU ↦ ?_) (fun f hf ↦ ?_)
    · obtain ⟨γ, hγ⟩ := hcount (fun p : s ↦ p.val.1) fun p ↦ hs p.val p.property
      set S : Set X := ⋃ β : Iio (Order.succ γ), F β.val
      let u : Finset (↥S × ℕ) := s.attach.image fun p ↦ (⟨p.val.1, hγ p⟩, p.val.2)
      have hu : u.image (fun p ↦ (p.1.val, p.2)) = s := by
        ext p
        simp only [u, Finset.mem_image, Finset.mem_attach, true_and]
        constructor
        · rintro ⟨_, ⟨q, rfl⟩, rfl⟩
          exact q.property
        · intro hp
          exact ⟨_, ⟨⟨p, hp⟩, rfl⟩, rfl⟩
      refine ⟨pick s, hMstep γ (subset_union_left (subset_union_right ⟨u, ?_⟩)), hpick s hsU⟩
      exact congrArg pick hu
    · obtain ⟨γ, hγ⟩ := hcount (fun n : ULift.{u} ℕ ↦ f n.down) (fun n ↦ hf n.down)
      refine ⟨clu f, hMstep γ (subset_union_right ⟨fun n ↦ ⟨f n, hγ ⟨n⟩⟩, rfl⟩), hclu f⟩
  calc
    #X = #(univ : Set X) := mk_univ.symm
    _ = #M := by rw [hMU]
    _ ≤ Cardinal.lift.{u, 0} #OmegaOne * 𝔠 := mk_iUnion_le_mul_u F hF_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' lift_omegaOne_le_continuum le_rfl
    _ = 𝔠 := hc_mul

end Gryzlov

/-! ### 8. Classical general theorems re-exported from solved open problems -/

/-- **De la Vega's theorem** (`TBE-OP-0080`): every compact Hausdorff homogeneous space of
countable tightness has cardinality at most `𝔠`. -/
theorem deLaVega_compact_t2_homogeneous_countablyTight_card_le_continuum
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CountablyTightSpace X] [HomogeneousSpace X] : #X ≤ 𝔠 :=
  TopologyByExample.OpenProblems.Solutions.TbeOp0080.mk_le_continuum_of_isHomogeneousSpace
    fun x y ↦ HomogeneousSpace.out x y

/-- **Morita's conjecture M(a)** (`TBE-OP-0019`, Atsuji–Rudin): a `T₁` space whose product
with every normal `T₁` space is normal must be discrete. -/
theorem morita_M_a (X : Type) [TopologicalSpace X] [T1Space X]
    (hprod : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y → NormalSpace (X × Y)) :
    DiscreteTopology X :=
  KappaDowker.discrete_of_normal_products X hprod

/-- **Morita's conjecture M(b)** (`TBE-OP-0042`, Balogh–Rudin–Chiba–Przymusiński): a normal `T₁`
space whose product with every normal `T₁` P-space is normal must be metrizable. -/
theorem morita_M_b :
    TopologyByExample.Morita.MoritaConjectureB :=
  TopologyByExample.Morita.moritaConjectureB

/-- **Morita's conjecture M(c)** (`TBE-OP-0066`, Chiba–Przymusiński–Rudin): a normal `T₁` space
whose product with every normal `T₁` countably paracompact space is normal must be metrizable and
σ-locally compact. -/
theorem morita_M_c :
    TopologyByExample.Morita.MoritaConjectureC :=
  TopologyByExample.Morita.moritaConjectureC

end TopologyByExample.OpenProblemTheorems

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PSets
section _Consolidated_010

/-!
# P-sets and closed maps

A P-set has a neighborhood filter closed under countable intersections.
Closed continuous maps identify the neighborhood filter of a fibre with
the inverse image of the neighborhood filter of its image point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A P-set is a set whose neighborhoods are closed under countable intersections. -/
def IsPSet (F : Set X) : Prop := CountableInterFilter (𝓝ˢ F)

/-- The fibre of a closed continuous map over a P-point is a P-set. -/
theorem IsPPoint.isPSet_fibre {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f)
    {p : Y} (hp : IsPPoint p) : IsPSet (f ⁻¹' {p}) := by
  let : CountableInterFilter (𝓝 p) := hp
  change CountableInterFilter (𝓝ˢ (f ⁻¹' {p}))
  rw [← hf.comap_nhds_eq hc p]
  infer_instance

/-- A closed continuous surjection sends a P-set fibre to a P-point. -/
theorem IsPSet.isPPoint_image {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f)
    (hs : Function.Surjective f) {p : Y} (hp : IsPSet (f ⁻¹' {p})) : IsPPoint p := by
  let : CountableInterFilter (𝓝ˢ (f ⁻¹' {p})) := hp
  have he : map f (𝓝ˢ (f ⁻¹' {p})) = 𝓝 p := by
    rw [← hf.comap_nhds_eq hc p, map_comap_of_surjective hs]
  change CountableInterFilter (𝓝 p)
  rw [← he]
  infer_instance

/-- A compact P-set avoiding countably many clopens has a clopen neighborhood avoiding all. -/
theorem IsPSet.exists_clopen_avoiding [ZeroDimensionalSpace X] {F : Set X}
    (hp : IsPSet F) (hF : IsCompact F) (A : ℕ → Clopens X)
    (ha : ∀ n, Disjoint F (A n : Set X)) :
    ∃ C : Clopens X, F ⊆ C ∧ Disjoint (C : Set X) (⋃ n, (A n : Set X)) := by
  let : CountableInterFilter (𝓝ˢ F) := hp
  have hn : (⋂ n, (A n : Set X)ᶜ) ∈ 𝓝ˢ F :=
    countable_iInter_mem.mpr fun n ↦
      (A n).isClopen.compl.isOpen.mem_nhdsSet.mpr (ha n).subset_compl_right
  obtain ⟨O, hO, hFO, hOs⟩ := mem_nhdsSet_iff_exists.mp hn
  obtain ⟨C, hFC, hCO⟩ := ClopenPatterns.exists_clopen_between hF hO hFO
  refine ⟨C, hFC, disjoint_left.mpr ?_⟩
  intro x hx hxu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hxu
  exact (mem_iInter.mp (hOs (hCO hx)) n) hn

end TopologyByExample.SpecialPoints

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ClosedSetCollapse
section _Consolidated_011

/-!
# Collapsing a closed subset of a compact Hausdorff space

The quotient is the one-point compactification of the open complement.
The collapse map is continuous and closed; its exceptional fibre is exactly
the chosen closed set. A P-set becomes a P-point of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*}

/-- The quotient carrier obtained by compactifying the complement. -/
abbrev Space (F : Set X) := OnePoint ↥(Fᶜ)

/-- Collapse the chosen set to the added point. -/
def collapse (F : Set X) (x : X) : Space F := by
  classical
  exact if hx : x ∈ F then ∞ else (⟨x, hx⟩ : ↥(Fᶜ))

/-- A point of the complement is unchanged by the collapse map. -/
theorem collapse_compl (F : Set X) (x : ↥(Fᶜ)) : collapse F x.val = (x : Space F) := by
  simp only [collapse, dite_eq_right x.property]

/-- The exceptional fibre is exactly the chosen set. -/
theorem preimage_infty (F : Set X) : collapse F ⁻¹' {∞} = F := by
  ext x
  by_cases hx : x ∈ F <;> simp [collapse, hx]

/-- Each ordinary point has a singleton fibre. -/
theorem collapse_eq_coe_iff (F : Set X) (x : X) (y : ↥(Fᶜ)) :
    collapse F x = (y : Space F) ↔ x = y.val := by
  by_cases hx : x ∈ F
  · simp only [collapse, dite_eq_left hx, OnePoint.infty_ne_coe, false_iff]
    exact fun he ↦ y.property (he ▸ hx)
  · simp only [collapse, dite_eq_right hx, OnePoint.coe_injective.eq_iff, Subtype.ext_iff]

/-- A nonempty exceptional set makes the collapse onto. -/
theorem surjective {F : Set X} (hF : F.Nonempty) : Function.Surjective (collapse F) := by
  intro y
  induction y using OnePoint.rec with
  | infty =>
    obtain ⟨x, hx⟩ := hF
    exact ⟨x, by simp [collapse, hx]⟩
  | coe y => exact ⟨y.val, collapse_compl F y⟩

/-- Away from infinity inverse images are images under the open subspace inclusion. -/
theorem preimage_of_not_mem {F : Set X} {U : Set (Space F)} (hu : ∞ ∉ U) :
    collapse F ⁻¹' U = Subtype.val '' (((↑) : ↥(Fᶜ) → Space F) ⁻¹' U) := by
  ext x
  constructor
  · intro hx
    by_cases hxF : x ∈ F
    · exact (hu (by simpa [collapse, hxF] using hx)).elim
    · exact ⟨⟨x, hxF⟩, by simpa [collapse, hxF] using hx, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    simpa only [mem_preimage, collapse_compl] using hy

variable [TopologicalSpace X]

/-- Collapsing a closed subset of a compact Hausdorff space is continuous. -/
theorem continuous [T2Space X] {F : Set X} (hF : IsClosed F) :
    Continuous (collapse F) := by
  apply continuous_def.mpr
  intro U hU
  by_cases hi : ∞ ∈ U
  · have hn : ∞ ∉ Uᶜ := fun h ↦ h hi
    have hcomp := (OnePoint.isOpen_iff_of_mem hi).mp hU
    have he : collapse F ⁻¹' U =
        (Subtype.val '' (((↑) : ↥(Fᶜ) → Space F) ⁻¹' Uᶜ))ᶜ := by
      rw [← preimage_of_not_mem hn, preimage_compl, compl_compl]
    rw [he]
    exact (hcomp.2.image continuous_subtypeVal).isClosed.isOpen_compl
  · rw [preimage_of_not_mem hi]
    exact hF.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _
      (hU.preimage OnePoint.continuous_coe)

/-- The complement is locally compact. -/
theorem locallyCompact_compl [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F) :
    LocallyCompactSpace ↥(Fᶜ) := hF.isOpen_compl.locallyCompactSpace

/-- The collapse is a closed map. -/
theorem isClosedMap [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F) :
    IsClosedMap (collapse F) := by
  let := locallyCompact_compl hF
  exact (continuous hF).isClosedMap

/-- Collapsing a nonempty closed P-set produces a P-point. -/
theorem isPPoint_infty [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) (hp : SpecialPoints.IsPSet F) :
    SpecialPoints.IsPPoint (∞ : Space F) := by
  apply SpecialPoints.IsPSet.isPPoint_image (continuous hF) (isClosedMap hF) (surjective hn)
  rwa [preimage_infty]

end TopologyByExample.ClosedSetCollapse

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CollapseOnePoint
section _Consolidated_012

/-!
# The canonical collapse quotient as a one-point compactification

The one-point model used for a compact closed-set collapse is identified
with the existing quotient carrier, with the quotient maps commuting.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

/-- The collapse function factors through the canonical quotient relation. -/
def fromQuotient (F : Set X) : Collapse F → Space F :=
  Quotient.lift (collapse F) (by
    rintro x y (rfl | ⟨hx, hy⟩)
    · rfl
    · simp only [collapse, dite_eq_left hx, dite_eq_left hy])

omit [TopologicalSpace X] in
/-- The factorization commutes with the quotient map. -/
theorem fromQuotient_mk (F : Set X) (x : X) :
    fromQuotient F (Collapse.mk F x) = collapse F x := rfl

/-- The canonical quotient and the one-point complement model are homeomorphic. -/
def homeomorphQuotient [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) : Collapse F ≃ₜ Space F := by
  let := locallyCompact_compl hF
  have hi : Function.Injective (fromQuotient F) := by
    intro a b hab
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk a
    obtain ⟨y, rfl⟩ := Collapse.surjective_mk b
    change collapse F x = collapse F y at hab
    by_cases hx : x ∈ F
    · have hy : y ∈ F := by
        rw [← preimage_infty F]
        change collapse F y = ∞
        rw [← hab]
        simp [collapse, hx]
      exact Collapse.mk_eq_mk_of_mem hx hy
    · have he : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp
        (hab.symm.trans (collapse_compl F ⟨x, hx⟩))
      exact congrArg (Collapse.mk F) he.symm
  have hs : Function.Surjective (fromQuotient F) := by
    intro y
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨Collapse.mk F x, rfl⟩
  have hc : Continuous (fromQuotient F) :=
    Collapse.isQuotientMap_mk.continuous_iff.mpr (continuous hF)
  exact (Equiv.ofBijective (fromQuotient F) ⟨hi, hs⟩).toHomeomorphOfContinuousClosed
    hc hc.isClosedMap

/-- The homeomorphism preserves the collapse of every ambient point. -/
theorem homeomorphQuotient_mk [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) (x : X) :
    homeomorphQuotient hF hn (Collapse.mk F x) = collapse F x := rfl

end TopologyByExample.ClosedSetCollapse

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.SimpleClosedCurves
section _Consolidated_013

/-!
# Simple closed curves and hereditary unicoherence

A simple closed curve is the image of a continuous injective map from the
circle. Hereditary unicoherence excludes such a curve: the images of its two
semicircles would have a disconnected two-point intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- The space contains no simple closed curve. -/
def NoSimpleClosedCurve (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(Circle, X), ¬ Function.Injective f

/-- Hereditary unicoherence excludes simple closed curves in Hausdorff spaces. -/
theorem HereditarilyUnicoherentSpace.noSimpleClosedCurve {X : Type*}
    [TopologicalSpace X] [T2Space X] (hX : HereditarilyUnicoherentSpace X) :
    NoSimpleClosedCurve X := by
  intro f hf
  let a : Circle := 1
  let b : Circle := -1
  have hab : a ≠ b := (Circle.neg_ne_self 1).symm
  let A := range (Circle.path a b)
  let B := range (Circle.path b a)
  have hAc : IsCompact A := isCompact_range (Circle.path a b).continuous
  have hBc : IsCompact B := isCompact_range (Circle.path b a).continuous
  have hA : IsPreconnected A := isPreconnected_range (Circle.path a b).continuous
  have hB : IsPreconnected B := isPreconnected_range (Circle.path b a).continuous
  have hi := hX (f '' A) (f '' B) (hAc.image f.continuous)
    (hA.image _ f.continuous.continuousOn) (hBc.image f.continuous)
    (hB.image _ f.continuous.continuousOn)
  have he : f '' A ∩ f '' B = {f a, f b} := by
    rw [← Set.image_inter hf]
    change f '' (range (Circle.path a b) ∩ range (Circle.path b a)) = _
    rw [Circle.range_path_inter_range_path hab]
    simp
  rw [he] at hi
  have hsub := hi.isDiscrete_iff_subsingleton.mp (Set.toFinite {f a, f b}).isDiscrete
  exact hab (hf (hsub (by simp) (by simp)))

end TopologyByExample

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.SineResolution
section _Consolidated_014

/-!
# Radial sine resolution of a point

Replace a point of a metric space by a full interval, with the complement
lifted to the graph of the sine of the reciprocal distance to that point.
This constructs the replacement space itself, its compact monotone projection,
and the homeomorphism away from the inserted interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X]

/-- Heights of the inserted vertical interval. -/
abbrev Height := Set.Icc (-1 : ℝ) 1

/-- The radial sine graph with a full interval over its exceptional point. -/
def carrier (p : X) : Set (X × ℝ) :=
  {z | z.2 ∈ Icc (-1 : ℝ) 1 ∧ (z.1 = p ∨ z.2 = sin (dist z.1 p)⁻¹)}

/-- The actual point-resolution space with the product subspace metric. -/
abbrev Resolution (p : X) := carrier p

/-- The radial sine relation is closed even at its exceptional fibre. -/
theorem isClosed_carrier (p : X) : IsClosed (carrier p) := by
  have h := SineCurves.isClosed_setOf_le_or_eq.preimage
    ((continuous_fst.dist continuous_const).prodMk continuous_snd :
      Continuous (fun z : X × ℝ ↦ (dist z.1 p, z.2)))
  convert ((isClosed_Icc : IsClosed (Icc (-1 : ℝ) 1)).preimage continuous_snd).inter h using 1
  ext z
  simp [carrier, dist_le_zero]

/-- Resolving a point of a compact metric space gives a compact space. -/
theorem isCompact_carrier [CompactSpace X] (p : X) : IsCompact (carrier p) :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset (isClosed_carrier p)
    (fun _ hz ↦ ⟨mem_univ _, hz.1⟩)

instance [CompactSpace X] (p : X) : CompactSpace (Resolution p) :=
  isCompact_iff_compactSpace.mp (isCompact_carrier p)

/-- The continuous projection collapsing just the inserted interval. -/
def projection (p : X) : C(Resolution p, X) :=
  ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The sine graph supplies a point over every point of the original space. -/
def graphPoint (p x : X) : Resolution p :=
  ⟨(x, sin (dist x p)⁻¹), ⟨neg_one_le_sin _, sin_le_one _⟩, Or.inr rfl⟩

/-- Every point of the original space is in the image of the projection. -/
theorem surjective_projection (p : X) : Function.Surjective (projection p) :=
  fun x ↦ ⟨graphPoint p x, rfl⟩

/-- The inserted interval parametrized by its height. -/
def fiberEmbedding (p : X) : C(Height, Resolution p) :=
  ⟨fun t ↦ ⟨(p, t.val), t.property, Or.inl rfl⟩,
    (continuous_const.prodMk continuous_subtypeVal).subtype_mk _⟩

/-- The height parametrization is injective. -/
theorem injective_fiberEmbedding (p : X) : Function.Injective (fiberEmbedding p) := by
  intro s t h
  exact Subtype.ext (congrArg (fun z : Resolution p ↦ z.val.2) h)

/-- Exactly the fibre over the exceptional point is the inserted interval. -/
theorem range_fiberEmbedding (p : X) : range (fiberEmbedding p) = projection p ⁻¹' {p} := by
  ext z
  constructor
  · rintro ⟨t, rfl⟩
    rfl
  · intro hz
    refine ⟨⟨z.val.2, z.property.1⟩, ?_⟩
    apply Subtype.ext
    exact Prod.ext hz.symm rfl

/-- Every other projection fibre is a singleton. -/
theorem fiber_eq_singleton (p : X) {x : X} (hx : x ≠ p) :
    projection p ⁻¹' {x} = {graphPoint p x} := by
  ext z
  constructor
  · intro hz
    apply mem_singleton_iff.mpr
    apply Subtype.ext
    have he : z.val.1 = x := hz
    have hy := z.property.2.resolve_left (fun h ↦ hx (he.symm.trans h))
    exact Prod.ext he (by simpa [graphPoint, he] using hy)
  · rintro rfl
    rfl

/-- The projection has connected fibres. -/
theorem hasConnectedFibers_projection (p : X) : HasConnectedFibers (projection p) := by
  intro x
  by_cases hx : x = p
  · subst x
    rw [← range_fiberEmbedding]
    let : PreconnectedSpace Height := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    exact isPreconnected_range (fiberEmbedding p).continuous
  · rw [fiber_eq_singleton p hx]
    exact isPreconnected_singleton

instance [CompactSpace X] [ConnectedSpace X] (p : X) : ConnectedSpace (Resolution p) := by
  have h : IsPreconnected (univ : Set (Resolution p)) := by
    simpa using isPreconnected_preimage_of_connectedFibers (projection p).continuous.isClosedMap
      (hasConnectedFibers_projection p) isPreconnected_univ
      (by simp [range_eq_univ.mpr (surjective_projection p)])
  let : PreconnectedSpace (Resolution p) := preconnectedSpace_iff_univ.mpr h
  exact ⟨⟨graphPoint p p⟩⟩

/-- Away from the inserted interval, projection is an actual homeomorphism. -/
def offPointHomeomorph (p : X) :
    {z : Resolution p // projection p z ≠ p} ≃ₜ {x : X // x ≠ p} where
  toFun z := ⟨projection p z.val, z.property⟩
  invFun x := ⟨graphPoint p x.val, x.property⟩
  left_inv z := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext rfl (z.val.property.2.resolve_left z.property).symm
  right_inv _ := rfl
  continuous_toFun := ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    have hd : Continuous (fun x : {x : X // x ≠ p} ↦ dist x.val p) :=
      continuous_subtypeVal.dist continuous_const
    have hs : Continuous (fun x : {x : X // x ≠ p} ↦ sin (dist x.val p)⁻¹) :=
      continuous_sin.comp (hd.inv₀ fun x ↦ dist_ne_zero.mpr x.property)
    exact ((continuous_subtypeVal.prodMk hs).subtype_mk _).subtype_mk _

end TopologyByExample.SineInsertion

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.SineResolutionAtomic
section _Consolidated_015

/-!
# Subcontinua and paths in a radial sine resolution

A compact connected set meeting the inserted interval and its complement
contains that entire interval. Consequently every restriction of projection
to a subcontinuum has connected fibres. Paths cannot leave the inserted
interval, by the sine-curve obstruction already proved in the library.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (p : X)

/-- A subcontinuum crossing the exceptional fibre contains the entire inserted interval. -/
theorem fiber_subset_of_crossing {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) {a b : Resolution p} (ha : a ∈ S) (hb : b ∈ S)
    (hap : projection p a = p) (hbp : projection p b ≠ p) :
    projection p ⁻¹' {p} ⊆ S := by
  rw [← range_fiberEmbedding]
  rintro z ⟨t, rfl⟩
  rw [← hSc.isClosed.closure_eq, Metric.mem_closure_iff]
  intro ε hε
  have hbpos : 0 < dist (projection p b) p := dist_pos.mpr hbp
  obtain ⟨r, hr, hsin⟩ := SineCurves.exists_mem_Ioc_sin_inv_eq t.property
    (lt_min (half_pos hε) hbpos)
  let d : Resolution p → ℝ := fun w ↦ dist (projection p w) p
  have hd : Continuous d := (projection p).continuous.dist continuous_const
  have hzero : 0 ∈ d '' S := ⟨a, ha, by simp [d, hap]⟩
  have hright : d b ∈ d '' S := mem_image_of_mem d hb
  obtain ⟨w, hw, hwr⟩ := (hS.image d hd.continuousOn).Icc_subset hzero hright
    ⟨hr.1.le, hr.2.trans (min_le_right _ _)⟩
  have hwp : projection p w ≠ p := by
    intro he
    have hz : d w = 0 := by simp [d, he]
    linarith [hr.1]
  have hwy : w.val.2 = t.val := by
    rw [w.property.2.resolve_left hwp]
    change sin (d w)⁻¹ = t.val
    rw [hwr, hsin]
  refine ⟨w, hw, ?_⟩
  rw [dist_comm]
  change dist w.val (p, t.val) < ε
  rw [Prod.dist_eq, hwy, dist_self]
  have hwr' : dist w.val.1 p = r := hwr
  rw [hwr', max_eq_left hr.1.le]
  exact (hr.2.trans (min_le_left _ _)).trans_lt (half_lt_self hε)

/-- A subcontinuum meets each projection fibre in a connected set. -/
theorem isPreconnected_inter_fiber {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) (x : X) :
    IsPreconnected (S ∩ projection p ⁻¹' {x}) := by
  by_cases hx : x = p
  · subst x
    by_cases hsub : S ⊆ projection p ⁻¹' {p}
    · simpa only [inter_eq_left.mpr hsub] using hS
    · obtain ⟨b, hb, hbp⟩ := not_subset.mp hsub
      by_cases hne : (S ∩ projection p ⁻¹' {p}).Nonempty
      · obtain ⟨a, ha, hap⟩ := hne
        have hfull := fiber_subset_of_crossing p hSc hS ha hb hap hbp
        rw [inter_eq_right.mpr hfull]
        exact hasConnectedFibers_projection p p
      · rw [not_nonempty_iff_eq_empty.mp hne]
        exact isPreconnected_empty
  · rw [fiber_eq_singleton p hx]
    exact (show (S ∩ {graphPoint p x}).Subsingleton from
      fun _ ha _ hb ↦ (mem_singleton_iff.mp ha.2).trans
        (mem_singleton_iff.mp hb.2).symm).isPreconnected

/-- The projection restricted to any subcontinuum is again monotone. -/
theorem hasConnectedFibers_restriction {S : Set (Resolution p)} (hSc : IsCompact S)
    (hS : IsPreconnected S) : HasConnectedFibers (fun z : S ↦ projection p z.val) := by
  intro x
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ projection p z.val) ⁻¹' {x}) =
      S ∩ projection p ⁻¹' {x} := by
    ext z
    simp [and_comm]
  rw [he]
  exact isPreconnected_inter_fiber p hSc hS x

/-- A path that meets the inserted interval cannot leave it. -/
theorem projection_eq_of_joined {a b : Resolution p} (h : Joined a b)
    (ha : projection p a = p) : projection p b = p := by
  let F : Resolution p → ℝ × ℝ := fun z ↦ (dist (projection p z) p, z.val.2)
  have hF : Continuous F :=
    ((projection p).continuous.dist continuous_const).prodMk
      (continuous_snd.comp continuous_subtypeVal)
  have hj : JoinedIn (range F) (F a) (F b) := by
    simpa only [image_univ] using (joinedIn_univ.mpr h).map hF.continuousOn
  have hz := SineCurves.fst_eq_zero_of_joinedIn
    (X := range F) (fun z ⟨w, hw⟩ ↦ hw ▸ dist_nonneg)
    (by
      rintro z ⟨w, rfl⟩ hpos
      exact w.property.2.resolve_left (fun he ↦ by simp [F, projection, he] at hpos))
    hj (by simp [F, ha])
  exact dist_eq_zero.mp hz

/-- The exceptional-point predicate is constant along a path. -/
theorem projection_eq_iff_of_joined {a b : Resolution p} (h : Joined a b) :
    projection p a = p ↔ projection p b = p :=
  ⟨projection_eq_of_joined p h, projection_eq_of_joined p h.symm⟩

end TopologyByExample.SineInsertion

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.SimultaneousSineResolution
section _Consolidated_016

/-!
# Simultaneous sine resolution at a set of distinct points

Use one height coordinate for each point of the selected set. The resulting
closed subset of the product has an interval fibre over every selected point
and a singleton fibre elsewhere. Distinct point indices are essential: no
exceptional fibre becomes a product of several intervals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Real

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- The bounded sine height around a specified centre. -/
def sineHeight (p x : X) : Height :=
  ⟨sin (dist x p)⁻¹, neg_one_le_sin _, sin_le_one _⟩

/-- The actual simultaneous graph relation, indexed by distinct selected points. -/
def simultaneousCarrier : Set (X × (D → Height)) :=
  {z | ∀ d : D, z.1 = d.val ∨ (z.2 d).val = sin (dist z.1 d.val)⁻¹}

/-- Simultaneous resolution with its product subspace topology. -/
abbrev Simultaneous := simultaneousCarrier D

/-- The simultaneous graph relation is closed. -/
theorem isClosed_simultaneousCarrier : IsClosed (simultaneousCarrier D) := by
  have he : simultaneousCarrier D = ⋂ d : D,
      {z | z.1 = d.val ∨ (z.2 d).val = sin (dist z.1 d.val)⁻¹} := by
    ext z
    simp [simultaneousCarrier]
  rw [he]
  apply isClosed_iInter
  intro d
  have h := SineCurves.isClosed_setOf_le_or_eq.preimage
    ((continuous_fst.dist continuous_const).prodMk
      (continuous_subtypeVal.comp ((continuous_apply d).comp continuous_snd)) :
      Continuous (fun z : X × (D → Height) ↦ (dist z.1 d.val, (z.2 d).val)))
  simpa only [preimage_ofPred_eq, dist_le_zero] using h

instance [CompactSpace X] : CompactSpace (Simultaneous D) :=
  isCompact_iff_compactSpace.mp (isClosed_simultaneousCarrier D).isCompact

/-- Forget all the inserted height coordinates. -/
def simultaneousProjection : C(Simultaneous D, X) :=
  ⟨fun z ↦ z.val.1, continuous_fst.comp continuous_subtypeVal⟩

/-- The canonical sine graph point over any point of the original space. -/
def simultaneousGraphPoint (x : X) : Simultaneous D :=
  ⟨(x, fun d ↦ sineHeight d.val x), fun _ ↦ Or.inr rfl⟩

/-- Simultaneous projection is onto. -/
theorem surjective_simultaneousProjection : Function.Surjective (simultaneousProjection D) :=
  fun x ↦ ⟨simultaneousGraphPoint D x, rfl⟩

/-- One selected point's height varies while all its other coordinates remain forced. -/
def simultaneousFiberEmbedding (d : D) : C(Height, Simultaneous D) := by
  classical
  refine ⟨fun t ↦ ⟨(d.val, Function.update (fun e : D ↦ sineHeight e.val d.val) d t), ?_⟩, ?_⟩
  · intro e
    by_cases he : e = d
    · exact Or.inl (congrArg Subtype.val he.symm)
    · exact Or.inr (by simp [Function.update_of_ne he, sineHeight])
  · apply Continuous.subtype_mk
    apply continuous_const.prodMk
    apply continuous_pi
    intro e
    by_cases he : e = d
    · subst e
      exact (continuous_id : Continuous (fun t : Height ↦ t)).congr
        (fun t ↦ by simp only [Function.update_self, id_eq])
    · simpa only [Function.update_of_ne he] using
        (continuous_const : Continuous (fun _ : Height ↦ sineHeight e.val d.val))

/-- The exceptional interval parametrization is injective. -/
theorem injective_simultaneousFiberEmbedding (d : D) :
    Function.Injective (simultaneousFiberEmbedding D d) := by
  classical
  intro s t he
  simpa only [simultaneousFiberEmbedding, ContinuousMap.coe_mk, Function.update_self] using
    congrArg (fun z : Simultaneous D ↦ z.val.2 d) he

/-- The image of the interval parametrization is exactly the selected point's fibre. -/
theorem range_simultaneousFiberEmbedding (d : D) :
    range (simultaneousFiberEmbedding D d) = simultaneousProjection D ⁻¹' {d.val} := by
  classical
  ext z
  constructor
  · rintro ⟨t, rfl⟩
    rfl
  · intro hz
    change z.val.1 = d.val at hz
    refine ⟨z.val.2 d, ?_⟩
    apply Subtype.ext
    apply Prod.ext hz.symm
    funext e
    by_cases he : e = d
    · subst e
      simp [simultaneousFiberEmbedding]
    · apply Subtype.ext
      have hne : z.val.1 ≠ e.val := by
        intro h
        exact he (Subtype.ext (h.symm.trans hz))
      have hy := z.property e |>.resolve_left hne
      simpa [simultaneousFiberEmbedding, Function.update_of_ne he, sineHeight, hz] using hy.symm

/-- An unselected point has exactly one lift. -/
theorem simultaneousFiber_eq_singleton {x : X} (hx : x ∉ D) :
    simultaneousProjection D ⁻¹' {x} = {simultaneousGraphPoint D x} := by
  ext z
  constructor
  · intro hz
    change z.val.1 = x at hz
    apply mem_singleton_iff.mpr
    apply Subtype.ext
    apply Prod.ext hz
    funext d
    apply Subtype.ext
    have hne : z.val.1 ≠ d.val := fun he ↦ hx (he.symm.trans hz ▸ d.property)
    simpa [simultaneousGraphPoint, sineHeight, hz] using (z.property d).resolve_left hne
  · rintro rfl
    rfl

/-- All simultaneous projection fibres are connected. -/
theorem hasConnectedFibers_simultaneousProjection :
    HasConnectedFibers (simultaneousProjection D) := by
  intro x
  by_cases hx : x ∈ D
  · rw [← range_simultaneousFiberEmbedding D ⟨x, hx⟩]
    let : PreconnectedSpace Height := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    exact isPreconnected_range (simultaneousFiberEmbedding D ⟨x, hx⟩).continuous
  · rw [simultaneousFiber_eq_singleton D hx]
    exact isPreconnected_singleton

instance [CompactSpace X] [ConnectedSpace X] : ConnectedSpace (Simultaneous D) := by
  have h : IsPreconnected (univ : Set (Simultaneous D)) := by
    simpa using isPreconnected_preimage_of_connectedFibers
      (simultaneousProjection D).continuous.isClosedMap
      (hasConnectedFibers_simultaneousProjection D) isPreconnected_univ
      (by simp [range_eq_univ.mpr (surjective_simultaneousProjection D)])
  let : PreconnectedSpace (Simultaneous D) := preconnectedSpace_iff_univ.mpr h
  exact ⟨(surjective_simultaneousProjection D).nonempty⟩

/-- Forgetting all but one height gives the corresponding actual single-point resolution. -/
def singleCoordinate (d : D) : C(Simultaneous D, Resolution d.val) :=
  ⟨fun z ↦ ⟨(z.val.1, (z.val.2 d).val), (z.val.2 d).property, z.property d⟩,
    ((continuous_fst.comp continuous_subtypeVal).prodMk
      (continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal)))).subtype_mk _⟩

end TopologyByExample.SineInsertion

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SplitInverseSequences
section _Consolidated_017

/-!
# Retained stages in split inverse sequences

Continuous right inverses retain every stage in the actual inverse limit.
Projection images preserve nondegeneracy at later stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n)) (s : ∀ n, C(X n, X (n + 1)))

/-- Compose retained inclusions forward through a finite part of the system. -/
def forward (m n : ℕ) (hmn : m ≤ n) : C(X m, X n) :=
  Nat.leRecOn hmn (fun {k} g ↦ (s k).comp g) (ContinuousMap.id (X m))

/-- Forward inclusion into the same stage is the identity. -/
theorem forward_self (n : ℕ) : forward s n n le_rfl = ContinuousMap.id (X n) :=
  Nat.leRecOn_self _

/-- A forward inclusion to the next stage composes the last retained inclusion. -/
theorem forward_succ (m n : ℕ) (hmn : m ≤ n) :
    forward s m (n + 1) (Nat.le_succ_of_le hmn) = (s n).comp (forward s m n hmn) :=
  Nat.leRecOn_succ hmn _

variable [∀ n, Nonempty (X n)]

/-- The prescribed forward tail, before its earlier coordinates are filled backwards. -/
def forwardTail (m : ℕ) : C(X m, ∀ n, X n) where
  toFun x n := if h : m ≤ n then forward s m n h x else Classical.choice inferInstance
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : m ≤ n
    · simpa only [dite_eq_left h] using (forward s m n h).continuous
    · simp only [dite_eq_right h]
      exact continuous_const

variable (hfs : ∀ n x, f n (s n x) = x)

include hfs in
/-- Fill the earlier coordinates to obtain a genuine compatible point. -/
theorem fill_forwardTail_mem (m : ℕ) (x : X m) : fill f m (forwardTail s m x) ∈ carrier f := by
  intro n
  by_cases hn : n < m
  · exact fill_mem_prefix f m _ n hn
  · have hmn : m ≤ n := by omega
    rw [fill_eq_above f m _ (n + 1) (by omega), fill_eq_above f m _ n hmn]
    change f n (if h : m ≤ n + 1 then forward s m (n + 1) h x else _) =
      (if h : m ≤ n then forward s m n h x else _)
    rw [dite_eq_left (Nat.le_succ_of_le hmn), dite_eq_left hmn, forward_succ s m n hmn]
    exact hfs n _

/-- The actual continuous retained-stage embedding into the inverse limit. -/
def retainedStage (m : ℕ) : C(X m, Limit f) :=
  ⟨fun x ↦ ⟨fill f m (forwardTail s m x), fill_forwardTail_mem f s hfs m x⟩,
    ((continuous_fill f m).comp (forwardTail s m).continuous).subtype_mk _⟩

/-- Later coordinates of the retained stage are the prescribed forward inclusions. -/
theorem projection_retainedStage (m n : ℕ) (hmn : m ≤ n) (x : X m) :
    projection f n (retainedStage f s hfs m x) = forward s m n hmn x := by
  change fill f m (forwardTail s m x) n = _
  rw [fill_eq_above f m _ n hmn]
  exact dite_eq_left hmn

/-- Projection back to a retained stage is exactly the identity. -/
theorem projection_retainedStage_self (m : ℕ) (x : X m) :
    projection f m (retainedStage f s hfs m x) = x := by
  rw [projection_retainedStage f s hfs m m le_rfl, forward_self]
  rfl

/-- Every retained-stage map is injective. -/
theorem injective_retainedStage (m : ℕ) : Function.Injective (retainedStage f s hfs m) := by
  intro x y he
  have h := congrArg (projection f m) he
  simpa only [projection_retainedStage_self] using h

/-- Retaining a point after one inclusion gives the same point of the inverse limit. -/
theorem retainedStage_inclusion (m : ℕ) (x : X m) :
    retainedStage f s hfs (m + 1) (s m x) = retainedStage f s hfs m x := by
  have hforward (n : ℕ) (hmn : m + 1 ≤ n) :
      forward s (m + 1) n hmn (s m x) = forward s m n (by omega) x := by
    induction n, hmn using Nat.le_induction with
    | base =>
      rw [forward_self, forward_succ s m m le_rfl, forward_self]
      rfl
    | succ n hn ih =>
      rw [forward_succ s (m + 1) n hn, forward_succ s m n (by omega)]
      exact congrArg (s n) ih
  have hlater (n : ℕ) (hmn : m + 1 ≤ n) :
      projection f n (retainedStage f s hfs (m + 1) (s m x)) =
        projection f n (retainedStage f s hfs m x) := by
    rw [projection_retainedStage f s hfs (m + 1) n hmn,
      projection_retainedStage f s hfs m n (by omega)]
    exact hforward n hmn
  apply Subtype.ext
  funext n
  rcases le_total n (m + 1) with hn | hn
  · exact projection_eq_of_le f hn (hlater (m + 1) le_rfl)
  · exact hlater n hn

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A nondegenerate coordinate image stays nondegenerate in all later coordinates. -/
theorem not_subsingleton_projection_image_of_le {C : Set (Limit f)} {n m : ℕ}
    (hnm : n ≤ m) (hC : ¬(projection f n '' C).Subsingleton) :
    ¬(projection f m '' C).Subsingleton := by
  intro hm
  apply hC
  rintro x ⟨u, hu, rfl⟩ y ⟨v, hv, rfl⟩
  exact projection_eq_of_le f hnm (hm (mem_image_of_mem _ hu) (mem_image_of_mem _ hv))

/-- Applying one bond to a coordinate image gives exactly the preceding image. -/
theorem bonding_projection_image (C : Set (Limit f)) (n : ℕ) :
    f n '' (projection f (n + 1) '' C) = projection f n '' C := by
  rw [image_image]
  congr 1
  funext z
  exact bonding_projection f n z

/-- Every nondegenerate subset has a nondegenerate coordinate image. -/
theorem exists_not_subsingleton_projection_image {C : Set (Limit f)} (hC : ¬C.Subsingleton) :
    ∃ n, ¬(projection f n '' C).Subsingleton := by
  by_contra h
  push Not at h
  apply hC
  intro x hx y hy
  apply Subtype.ext
  funext n
  exact h n (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end TopologyByExample.SequentialInverseLimit

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SplitInverseSequenceDensity
section _Consolidated_018

/-!
# Density of the retained finite stages

In a split inverse sequence, retaining the nth projection of a point converges
to that point: every fixed earlier coordinate eventually agrees exactly.
Thus the increasing union of retained stages is dense. When the stages are
connected, deleting a point outside that union leaves a connected set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, Nonempty (X n)]
variable (f : ∀ n, C(X (n + 1), X n)) (s : ∀ n, C(X n, X (n + 1)))
variable (hfs : ∀ n x, f n (s n x) = x)

/-- Retained copies of the finite stages form an increasing family. -/
theorem monotone_retainedStage_range : Monotone (fun n ↦ range (retainedStage f s hfs n)) := by
  apply monotone_nat_of_le_succ
  intro n z hz
  obtain ⟨x, rfl⟩ := hz
  exact ⟨s n x, retainedStage_inclusion f s hfs n x⟩

/-- Retaining successive projections converges to the original inverse-limit point. -/
theorem tendsto_retainedStage_projection (z : Limit f) :
    Tendsto (fun n ↦ retainedStage f s hfs n (projection f n z)) atTop (𝓝 z) := by
  apply tendsto_subtype_rng.mpr
  apply tendsto_pi_nhds.mpr
  intro i
  have he : (fun n ↦ (retainedStage f s hfs n (projection f n z)).val i)
      =ᶠ[atTop] (fun _ ↦ z.val i) := by
    filter_upwards [eventually_ge_atTop i] with n hn
    exact projection_eq_of_le f hn (projection_retainedStage_self f s hfs n _)
  exact tendsto_const_nhds.congr' he.symm

/-- The retained-stage union is dense in the actual inverse limit. -/
theorem dense_retainedStage_union : Dense (⋃ n, range (retainedStage f s hfs n)) := by
  intro z
  exact mem_closure_of_tendsto (tendsto_retainedStage_projection f s hfs z)
    (Eventually.of_forall fun n ↦ mem_iUnion.mpr ⟨n, mem_range_self _⟩)

variable [∀ n, PreconnectedSpace (X n)]

/-- The increasing retained-stage union is connected. -/
theorem isPreconnected_retainedStage_union :
    IsPreconnected (⋃ n, range (retainedStage f s hfs n)) := by
  let x : X 0 := Classical.choice inferInstance
  apply isPreconnected_iUnion ⟨retainedStage f s hfs 0 x, ?_⟩
    (fun n ↦ isPreconnected_range (retainedStage f s hfs n).continuous)
  exact mem_iInter.mpr fun n ↦ monotone_retainedStage_range f s hfs
    (Nat.zero_le n) (mem_range_self x)

/-- A point outside every retained stage is an endpoint in the connected-complement sense. -/
theorem isPreconnected_puncture_of_not_retained {c : Limit f}
    (hc : c ∉ ⋃ n, range (retainedStage f s hfs n)) :
    IsPreconnected ({c}ᶜ : Set (Limit f)) := by
  apply (isPreconnected_retainedStage_union f s hfs).subset_closure
  · intro x hx he
    exact hc ((mem_singleton_iff.mp he) ▸ hx)
  · intro x _
    exact dense_retainedStage_union f s hfs x

end TopologyByExample.SequentialInverseLimit

end
end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.WeakPPoints
section _Consolidated_019

/-!
# A weak P-point which is not a P-point

The constructed OK ultrafilter is transported to the natural numbers and then
viewed as a point of their Stone–Čech remainder. Its OK property excludes
countable accumulation, while the preserved row-tail obstruction rules out
the P-point property. No additional set-theoretic hypothesis is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.LinkedFilters

/-- The combinatorial OK property is invariant under a bijection of the ground set. -/
theorem IsOKUltrafilter.map_equiv {ι α β : Type} {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (e : α ≃ β) : IsOKUltrafilter ι (u.map e) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := hu (fun n ↦ e ⁻¹' U n) hU
  refine ⟨fun x ↦ e '' V x, fun x ↦ ?_, fun E hE ↦ ?_⟩
  · change e ⁻¹' (e '' V x) ∈ u
    simpa using hV x
  · apply ((hVU E hE).image e).subset
    rintro z ⟨hzV, hzU⟩
    refine ⟨e.symm z, ⟨mem_iInter₂.mpr fun x hx ↦ ?_, ?_⟩, e.apply_symm_apply z⟩
    · obtain ⟨y, hy, hyz⟩ := mem_iInter₂.mp hzV x hx
      simpa only [← hyz, e.symm_apply_apply] using hy
    · simpa using hzU

/-- Combinatorial OK refinements give topological OK neighbourhoods in the remainder. -/
theorem IsOKUltrafilter.isOKPoint {ι : Type} {p : StoneCechRemainder}
    (hp : IsOKUltrafilter ι p.val) : SpecialPoints.IsOKPoint ι p := by
  classical
  intro U hU
  have hb (n : ℕ) : ∃ A : Set ℕ, A ∈ p.val ∧ StoneCechRemainder.basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp (hU n)
    exact ⟨A, hpA, hAU⟩
  choose A hA hAU using hb
  obtain ⟨V, hV, hVA⟩ := hp A hA
  refine ⟨fun x ↦ StoneCechRemainder.basicSet (V x), fun x ↦
    (StoneCechRemainder.isClopen_basicSet (V x)).isOpen.mem_nhds (hV x), ?_⟩
  intro E hE q hq
  apply hAU E.card
  apply (StoneCechRemainder.basic_subset_iff (finiteIntersection V E) (A E.card)).mpr
    (hVA E hE)
  change finiteIntersection V E ∈ q.val
  exact (biInter_mem E.finite_toSet).mpr fun x hx ↦ mem_iInter₂.mp hq x hx

end TopologyByExample.LinkedFilters

namespace TopologyByExample.SpecialPoints
open StoneCechRemainder LinkedFilters

/-- A topological P-point in the remainder has pseudointersections for all countable
families of members of its ultrafilter. -/
theorem IsPPoint.pseudointersection {p : StoneCechRemainder} (hp : IsPPoint p)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ p.val) :
    ∃ H ∈ p.val, ∀ n, (H \ A n).Finite := by
  let : CountableInterFilter (𝓝 p) := hp
  have hn : (⋂ n, basicSet (A n)) ∈ 𝓝 p := countable_iInter_mem.mpr fun n ↦
    (isClopen_basicSet (A n)).isOpen.mem_nhds (hA n)
  obtain ⟨_, ⟨H, rfl⟩, hpH, hH⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hn
  exact ⟨H, hpH, fun n ↦ (basic_subset_iff H (A n)).mp
    (fun _ hx ↦ mem_iInter.mp (hH hx) n)⟩

/-- There is a weak P-point of the Stone–Čech remainder which is not a P-point, in ZFC. -/
theorem exists_weakPPoint_not_pPoint :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ¬IsPPoint p := by
  classical
  obtain ⟨u, hu, hOK⟩ := LinkedMatrix.exists_row_ok_ultrafilter
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have hfree : (u.map e : Filter ℕ) ≤ cofinite := by
    intro s hs
    change e ⁻¹' s ∈ u
    apply hu
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hfree (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  let : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hpOK : IsOKPoint LinkedMatrix.Index p := (hOK.map_equiv e).isOKPoint
  refine ⟨p, hpOK.isWeakPPoint, fun hp ↦ ?_⟩
  let A (N : ℕ) : Set ℕ := e '' {z : LinkedMatrix.Ground | N ≤ z.1}
  have hA (N : ℕ) : A N ∈ p.val := by
    change e ⁻¹' A N ∈ u
    dsimp only [A]
    rw [e.preimage_image]
    exact hu (LinkedMatrix.row_tail_mem N)
  obtain ⟨H, hH, hHA⟩ := hp.pseudointersection A hA
  apply LinkedMatrix.no_row_pseudointersection hu
  refine ⟨e ⁻¹' H, hH, fun N ↦ ?_⟩
  have hf := (hHA N).preimage (f := e) e.injective.injOn
  simpa only [preimage_sdiff, A, e.preimage_image] using hf

/-- A fixed weak P-point which is not a P-point. -/
def weakNonPPoint : StoneCechRemainder := exists_weakPPoint_not_pPoint.choose

/-- The chosen point is a weak P-point. -/
theorem weakNonPPoint_isWeakPPoint : IsWeakPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.1

/-- The chosen point is not a P-point. -/
theorem weakNonPPoint_not_isPPoint : ¬IsPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.2

end TopologyByExample.SpecialPoints

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.WeightConstructions
section _Consolidated_020

/-!
# Weight bounds from subbases and products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite intersections of a subbasis preserve every infinite cardinal bound. -/
theorem WeightAtMost.of_subbasis {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    {S : Set (Set X)} (hS : ‹TopologicalSpace X› = generateFrom S) (hc : #S ≤ κ) :
    WeightAtMost X κ := by
  classical
  let B (F : Finset S) : Set X := ⋂ s ∈ F, (s : Set X)
  refine ⟨range B, ?_, ?_⟩
  · refine IsTopologicalBasis.of_isOpen_of_subset ?_ (isTopologicalBasis_of_subbasis hS) ?_
    · rintro _ ⟨F, rfl⟩
      apply isOpen_biInter_finset
      intro s _
      rw [hS]
      exact isOpen_generateFrom_of_mem s.property
    · rintro _ ⟨T, ⟨hTf, hTS⟩, rfl⟩
      let : Fintype T := hTf.fintype
      let f : T → S := fun t ↦ ⟨t.val, hTS t.property⟩
      refine ⟨Finset.univ.image f, ?_⟩
      ext x
      simp only [B, mem_iInter, Finset.mem_image, Finset.mem_univ, true_and,
        forall_exists_index, forall_apply_eq_imp_iff, mem_sInter]
      exact Subtype.forall
  · calc
      #(range B) ≤ #(Finset S) := mk_range_le
      _ ≤ #(List S) := mk_le_of_surjective List.toFinset_surjective
      _ ≤ max ℵ₀ #S := mk_list_le_max _
      _ ≤ κ := max_le hκ hc

/-- A linear order's order topology has weight bounded by its size and aleph zero. -/
theorem WeightAtMost.order [LinearOrder X] [OrderTopology X]
    {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hc : #X ≤ κ) : WeightAtMost X κ := by
  let S : Set (Set X) := {s | ∃ x, s = Ioi x ∨ s = Iio x}
  apply WeightAtMost.of_subbasis hκ (S := S) OrderTopology.topology_eq_generate_intervals
  have he : S = range (fun x ↦ Ioi x) ∪ range (fun x ↦ Iio x) := by
    ext s
    simp only [S, mem_ofPred_eq, mem_union, mem_range]
    constructor
    · rintro ⟨x, h | h⟩ <;> exact (by first | exact Or.inl ⟨x, h.symm⟩ | exact Or.inr ⟨x, h.symm⟩)
    · rintro (⟨x, rfl⟩ | ⟨x, rfl⟩) <;> exact ⟨x, by simp⟩
  rw [he]
  exact (mk_union_le _ _).trans ((add_le_add (mk_range_le.trans hc) (mk_range_le.trans hc)).trans
    (add_eq_self hκ).le)

/-- A finite product preserves every infinite weight bound. -/
theorem WeightAtMost.prod {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (hX : WeightAtMost X κ) (hY : WeightAtMost Y κ) : WeightAtMost (X × Y) κ := by
  obtain ⟨A, hA, hcA⟩ := hX
  obtain ⟨B, hB, hcB⟩ := hY
  exact ⟨image2 (· ×ˢ ·) A B, hA.prod hB,
    mk_image2_le.trans ((mul_le_mul' hcA hcB).trans (mul_eq_self hκ).le)⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_020
