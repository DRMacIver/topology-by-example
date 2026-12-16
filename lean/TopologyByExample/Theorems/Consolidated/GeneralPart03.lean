/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Two
public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Basic.NNReal.Basic
public import Mathlib.Combinatorics.Hall.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Finset.Sum
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Nat.Init
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Setoid.Basic
public import Mathlib.Order.SuccPred.Fin
public import Mathlib.Order.SymmDiff
public import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Tactic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Order
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DerivedSet
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Pseudo.Constructions
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Ultrafilter
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Fusion
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Moves
public import TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Scale
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.FirstCountableWellFilteredSober
public import TopologyByExample.Theorems.PSets
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PuncturedLoops
public import TopologyByExample.Theorems.WellFilteredBridge

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart03`

Consolidated from 31 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0284/Hall.lean
section _Consolidated_001

/-!
# Compatibility by Hall's theorem

For two lists of disjoint blocks, give each block half its size in requests.
The requests on either side of a finite family use at most half its neighborhood.
A transversal thus gives globally disjoint subblocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

variable {I J : Type}

/-- One request for each pair of available places in a block. -/
private abbrev Request (D : I → Finset ℕ) := Σ i, Fin ((D i).card / 2)

/-- The requests from one list occupy at most half any union of their blocks. -/
private theorem half_bound (D : I → Finset ℕ) (hd : Pairwise (fun i j ↦ Disjoint (D i) (D j)))
    (s : Finset (Request D)) (b : Finset ℕ) (h : ∀ r ∈ s, D r.1 ⊆ b) :
    2 * s.card ≤ b.card := by
  classical
  let a := s.image Sigma.fst
  let R (i : I) := (Finset.univ : Finset (Fin ((D i).card / 2)))
  have sub : s ⊆ a.sigma R := by
    intro r hr
    exact Finset.mem_sigma.2 ⟨Finset.mem_image_of_mem _ hr, Finset.mem_univ _⟩
  have sub' : a.biUnion D ⊆ b := by
    intro k hk
    obtain ⟨i, hi, hki⟩ := Finset.mem_biUnion.1 hk
    obtain ⟨r, hr, rfl⟩ := Finset.mem_image.1 hi
    exact h r hr hki
  calc
    2 * s.card ≤ 2 * (a.sigma R).card := Nat.mul_le_mul_left _ (Finset.card_le_card sub)
    _ = ∑ i ∈ a, 2 * ((D i).card / 2) := by
      simp only [Finset.card_sigma, Finset.mul_sum, R, Finset.card_univ, Fintype.card_fin]
    _ ≤ ∑ i ∈ a, (D i).card := Finset.sum_le_sum fun i _ ↦ by omega
    _ = (a.biUnion D).card := (Finset.card_biUnion fun _ _ _ _ hne ↦ hd hne).symm
    _ ≤ b.card := Finset.card_le_card sub'

/-- Choose disjoint half-size subblocks simultaneously from both lists. -/
theorem disjoint_halves (D : I → Finset ℕ) (E : J → Finset ℕ)
    (hd : Pairwise (fun i j ↦ Disjoint (D i) (D j)))
    (he : Pairwise (fun i j ↦ Disjoint (E i) (E j))) :
    ∃ B : I ⊕ J → Finset ℕ, Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
      (∀ i, B i ⊆ Sum.elim D E i) ∧
      ∀ i, (B i).card = ((Sum.elim D E i).card / 2) := by
  classical
  let U : Request D ⊕ Request E → Finset ℕ :=
    Sum.elim (fun r ↦ D r.1) (fun r ↦ E r.1)
  have hall (s : Finset (Request D ⊕ Request E)) : s.card ≤ (s.biUnion U).card := by
    have left := half_bound D hd s.toLeft (s.biUnion U) fun r hr _ hk ↦
      Finset.mem_biUnion.2 ⟨Sum.inl r, Finset.mem_toLeft.1 hr, hk⟩
    have right := half_bound E he s.toRight (s.biUnion U) fun r hr _ hk ↦
      Finset.mem_biUnion.2 ⟨Sum.inr r, Finset.mem_toRight.1 hr, hk⟩
    have := Finset.card_toLeft_add_card_toRight (u := s)
    omega
  obtain ⟨f, hf, hmem⟩ :=
    (Finset.all_card_le_biUnion_card_iff_exists_injective U).1 hall
  let L (i : I) := Finset.univ.image fun k ↦ f (Sum.inl ⟨i, k⟩)
  let R (j : J) := Finset.univ.image fun k ↦ f (Sum.inr ⟨j, k⟩)
  let B := Sum.elim L R
  have pre (i : I ⊕ J) (k : ℕ) (hk : k ∈ B i) :
      ∃ r, f r = k ∧ Sum.elim (fun t ↦ Sum.inl t.1) (fun t ↦ Sum.inr t.1) r = i := by
    cases i with
    | inl i =>
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 (show k ∈ L i from hk)
      exact ⟨Sum.inl ⟨i, a⟩, rfl, rfl⟩
    | inr j =>
      obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 (show k ∈ R j from hk)
      exact ⟨Sum.inr ⟨j, b⟩, rfl, rfl⟩
  refine ⟨B, ?_, ?_, ?_⟩
  · intro i j hne
    apply Finset.disjoint_left.2
    intro k hi hj
    obtain ⟨r, hr, rfl⟩ := pre i k hi
    obtain ⟨s, hs, rfl⟩ := pre j k hj
    exact hne (congrArg _ (hf (hr.trans hs.symm)))
  · intro i k hk
    obtain ⟨r, rfl, rfl⟩ := pre i k hk
    cases r <;> exact hmem _
  · rintro (i | j)
    · have hinj : Function.Injective (fun k ↦ f (Sum.inl ⟨i, k⟩)) := by
        intro a b h
        exact eq_of_heq (Sigma.mk.inj_iff.1 (Sum.inl.inj (hf h))).2
      exact (Finset.card_image_of_injective Finset.univ hinj).trans
        (Finset.card_univ.trans (Fintype.card_fin _))
    · have hinj : Function.Injective (fun k ↦ f (Sum.inr ⟨j, k⟩)) := by
        intro a b h
        exact eq_of_heq (Sigma.mk.inj_iff.1 (Sum.inr.inj (hf h))).2
      exact (Finset.card_image_of_injective Finset.univ hinj).trans
        (Finset.card_univ.trans (Fintype.card_fin _))

end TopologyByExample.OpenProblems.Solutions.TbeOp0284

end
end _Consolidated_001

-- Source: TbeOp0328/Independence.lean
section _Consolidated_002

/-!
# Algebraic independence of a well-ordered family built by transcendental steps

If a family `x : J → A` indexed by a linear order is such that each `x i` is transcendental over
the subalgebra generated by the earlier members `x j`, `j < i`, then the family is algebraically
independent. This is the bookkeeping lemma behind the transfinite construction of a totally
disconnected topological field that is not zero-dimensional (TBE-OP-0328).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0328

variable {J R A : Type*} [LinearOrder J] [CommRing R] [CommRing A] [Algebra R A]

/-- A family in which every member is transcendental over the subalgebra generated by the
earlier members is algebraically independent. -/
theorem algebraicIndependent_of_transcendental_Iio (x : J → A)
    (hinj : Function.Injective (algebraMap R A))
    (h : ∀ i, Transcendental (Algebra.adjoin R (x '' Iio i)) (x i)) :
    AlgebraicIndependent R x := by
  classical
  refine algebraicIndependent_of_finite_type fun t ht => ?_
  suffices ∀ s : Finset J, AlgebraicIndepOn R x (s : Set J) by
    simpa [ht.coe_toFinset] using this ht.toFinset
  intro s
  induction s using Finset.induction_on_max with
  | empty =>
    have : IsEmpty ((∅ : Finset J) : Set J) := by simp
    exact algebraicIndependent_empty_type_iff.mpr hinj
  | insert a s hlt ih =>
    rw [Finset.coe_insert]
    refine ih.insert ?_
    have hsub : Algebra.adjoin R (x '' (s : Set J)) ≤ Algebra.adjoin R (x '' Iio a) :=
      Algebra.adjoin_mono (image_mono fun j hj => hlt j hj)
    intro halg
    exact h a (halg.tower_top_of_subalgebra_le hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp0328

end
end _Consolidated_002

-- Source: TbeOp0361/Whitman.lean
section _Consolidated_003

/-!
# Whitman's theorem, preserving `0` and `1`

Every bounded lattice `M` has a lattice embedding into the lattice `Setoid X` of equivalence
relations on some type `X` that sends `⊥` to the identity relation and `⊤` to the total relation
(`exists_setoid_embedding`). This is Whitman's theorem (1946); the proof here is in the style of
Jónsson's proof (1953), through lattice-valued distances.

## Proof

An `M`-valued distance on `A` vanishes on the diagonal, is symmetric, and satisfies
`dist x z ≤ dist x y ⊔ dist y z`. Given one, `a ↦ {(x, y) | dist x y ≤ a}` preserves meets; it
preserves joins once every `dist x y ≤ a ⊔ b` is witnessed by a path `x, z₀, z₁, z₂, y` whose steps
are at most `a, b, a, b`, and it is injective once every value of `M` is a distance.

Start with `M` itself, `dist x y = x ⊔ y` for `x ≠ y`, which realises every value. One extension
step adds, for every triple `x, y, a, b` with `dist x y ≤ a ⊔ b`, three points `z₀, z₁, z₂`
hanging from `x, x, y` at heights `a, a ⊔ b, b`; two points from different triples are at the
distance of the points they hang from, joined with their heights, and the three points of one
triple are at distances `b, a, a ⊔ b` (for `z₀z₁, z₁z₂, z₀z₂`). Iterating along `ℕ` and taking the
union gives a distance with the path property; points at distance `⊥` are then identified.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0361

/-- An `M`-valued distance on a type: it vanishes on the diagonal, is symmetric, and satisfies the
triangle inequality with `⊔` in place of addition. -/
structure DistSpace (M : Type) [Lattice M] [OrderBot M] where
  /-- The underlying type. -/
  carrier : Type
  /-- The distance. -/
  dist : carrier → carrier → M
  dist_self : ∀ x, dist x x = ⊥
  dist_comm : ∀ x y, dist x y = dist y x
  dist_triangle : ∀ x y z, dist x z ≤ dist x y ⊔ dist y z

/-- The three points added for one request. -/
inductive Idx
  | z0
  | z1
  | z2
  deriving DecidableEq

namespace DistSpace

variable {M : Type} [Lattice M] [OrderBot M] (S : DistSpace M)

/-- A request: two points `x, y` and two values `a, b` with `dist x y ≤ a ⊔ b`. -/
structure Req where
  /-- The first point. -/
  x : S.carrier
  /-- The second point. -/
  y : S.carrier
  /-- The first value. -/
  a : M
  /-- The second value. -/
  b : M
  le : S.dist x y ≤ a ⊔ b

/-- The distances between the three points added for one request `(x, y, a, b)`: they form,
with `x` and `y`, the cycle `x, z0, z1, z2, y` with steps `a, b, a, b`. -/
def tab (a b : M) : Idx → Idx → M
  | .z0, .z0 => ⊥
  | .z0, .z1 => b
  | .z0, .z2 => a ⊔ b
  | .z1, .z0 => b
  | .z1, .z1 => ⊥
  | .z1, .z2 => a
  | .z2, .z0 => a ⊔ b
  | .z2, .z1 => a
  | .z2, .z2 => ⊥

/-- The points of the one-step extension: the old points and three new points per request. -/
abbrev Pt := S.carrier ⊕ (S.Req × Idx)

/-- The old point a point of the extension hangs from. -/
def anc : S.Pt → S.carrier
  | .inl u => u
  | .inr (r, .z0) => r.x
  | .inr (r, .z1) => r.x
  | .inr (r, .z2) => r.y

/-- The distance from a point of the extension to the point it hangs from. -/
def off : S.Pt → M
  | .inl _ => ⊥
  | .inr (r, .z0) => r.a
  | .inr (r, .z1) => r.a ⊔ r.b
  | .inr (r, .z2) => r.b

/-- The distance between points of the extension that do not come from the same request. -/
def gen (p q : S.Pt) : M := S.dist (S.anc p) (S.anc q) ⊔ S.off p ⊔ S.off q

open scoped Classical in
/-- The distance on the one-step extension. -/
noncomputable def dist' : S.Pt → S.Pt → M
  | .inr (r, i), .inr (s, j) => if r = s then tab r.a r.b i j else S.gen (.inr (r, i)) (.inr (s, j))
  | .inl u, .inl v => S.gen (.inl u) (.inl v)
  | .inl u, .inr z => S.gen (.inl u) (.inr z)
  | .inr z, .inl v => S.gen (.inr z) (.inl v)

/-- Two points of the extension coming from the same request. -/
def Sib (p q : S.Pt) : Prop := ∃ r i j, p = .inr (r, i) ∧ q = .inr (r, j)

lemma gen_comm (p q : S.Pt) : S.gen p q = S.gen q p := by
  simp only [gen, S.dist_comm (S.anc p)]
  order

lemma gen_triangle (p q s : S.Pt) : S.gen p s ≤ S.gen p q ⊔ S.gen q s := by
  have := S.dist_triangle (S.anc p) (S.anc q) (S.anc s)
  simp only [gen]
  order

lemma dist'_of_not_sib {p q : S.Pt} (h : ¬ S.Sib p q) : S.dist' p q = S.gen p q := by
  rcases p with u | ⟨r, i⟩ <;> rcases q with v | ⟨s, j⟩
  · rfl
  · rfl
  · rfl
  · have hrs : r ≠ s := by rintro rfl; exact h ⟨r, i, j, rfl, rfl⟩
    simp [dist', hrs]

lemma dist'_sib (r : S.Req) (i j : Idx) :
    S.dist' (.inr (r, i)) (.inr (r, j)) = tab r.a r.b i j := by
  simp [dist']

lemma tab_le_gen (r : S.Req) (i j : Idx) :
    tab r.a r.b i j ≤ S.gen (.inr (r, i)) (.inr (r, j)) := by
  have h := r.le
  have h' := S.dist_comm r.x r.y
  cases i <;> cases j <;> simp only [tab, gen, anc, off] <;> order

lemma sib_le (r : S.Req) (i j : Idx) :
    S.dist (S.anc (.inr (r, i))) (S.anc (.inr (r, j))) ⊔ S.off (.inr (r, i)) ≤
      tab r.a r.b i j ⊔ S.off (.inr (r, j)) := by
  have h := r.le
  have h' := S.dist_comm r.x r.y
  cases i <;> cases j <;> simp only [tab, anc, off, S.dist_self] <;> order

lemma tab_triangle (a b : M) (i j k : Idx) : tab a b i k ≤ tab a b i j ⊔ tab a b j k := by
  cases i <;> cases j <;> cases k <;> simp only [tab] <;> order

lemma dist'_triangle (p q s : S.Pt) : S.dist' p s ≤ S.dist' p q ⊔ S.dist' q s := by
  by_cases hps : S.Sib p s
  · obtain ⟨r, i, j, rfl, rfl⟩ := hps
    rw [dist'_sib]
    by_cases hq : ∃ k, q = .inr (r, k)
    · obtain ⟨k, rfl⟩ := hq
      rw [dist'_sib, dist'_sib]
      exact tab_triangle _ _ _ _ _
    · have h1 : ¬ S.Sib (.inr (r, i)) q := by
        rintro ⟨r', i', j', h, rfl⟩
        cases h
        exact hq ⟨j', rfl⟩
      have h2 : ¬ S.Sib q (.inr (r, j)) := by
        rintro ⟨r', i', j', rfl, h⟩
        cases h
        exact hq ⟨i', rfl⟩
      rw [S.dist'_of_not_sib h1, S.dist'_of_not_sib h2]
      exact (S.tab_le_gen r i j).trans (S.gen_triangle _ _ _)
  · rw [S.dist'_of_not_sib hps]
    by_cases hpq : S.Sib p q
    · obtain ⟨r, i, j, rfl, rfl⟩ := hpq
      have hqs : ¬ S.Sib (.inr (r, j)) s := by
        rintro ⟨r', i', j', h, rfl⟩
        cases h
        exact hps ⟨r, i, j', rfl, rfl⟩
      rw [dist'_sib, S.dist'_of_not_sib hqs]
      have := S.sib_le r i j
      have := S.dist_triangle (S.anc (.inr (r, i))) (S.anc (.inr (r, j))) (S.anc s)
      simp only [gen] at *
      order
    · rw [S.dist'_of_not_sib hpq]
      by_cases hqs : S.Sib q s
      · obtain ⟨r, i, j, rfl, rfl⟩ := hqs
        rw [dist'_sib]
        have := S.sib_le r j i
        have := S.dist_triangle (S.anc p) (S.anc (.inr (r, i))) (S.anc (.inr (r, j)))
        have : tab r.a r.b j i = tab r.a r.b i j := by cases i <;> cases j <;> rfl
        have := S.dist_comm (S.anc (.inr (r, i))) (S.anc (.inr (r, j)))
        simp only [gen] at *
        order
      · rw [S.dist'_of_not_sib hqs]
        exact S.gen_triangle _ _ _

/-- The one-step extension: three new points for every request. -/
noncomputable def extend : DistSpace M where
  carrier := S.Pt
  dist := S.dist'
  dist_self p := by
    rcases p with u | ⟨r, i⟩
    · simp [dist', gen, anc, off, S.dist_self]
    · rw [dist'_sib]; cases i <;> rfl
  dist_comm p q := by
    by_cases h : S.Sib p q
    · obtain ⟨r, i, j, rfl, rfl⟩ := h
      rw [dist'_sib, dist'_sib]; cases i <;> cases j <;> rfl
    · have h' : ¬ S.Sib q p := fun ⟨r, i, j, h1, h2⟩ => h ⟨r, j, i, h2, h1⟩
      rw [S.dist'_of_not_sib h, S.dist'_of_not_sib h', gen_comm]
  dist_triangle := S.dist'_triangle

lemma extend_dist_inl (u v : S.carrier) :
    S.extend.dist (.inl u) (.inl v) = S.dist u v := by
  simp [extend, dist', gen, anc, off]

lemma extend_witness (r : S.Req) :
    S.extend.dist (.inl r.x) (.inr (r, .z0)) ≤ r.a ∧
    S.extend.dist (.inr (r, .z0)) (.inr (r, .z1)) ≤ r.b ∧
    S.extend.dist (.inr (r, .z1)) (.inr (r, .z2)) ≤ r.a ∧
    S.extend.dist (.inr (r, .z2)) (.inl r.y) ≤ r.b := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [extend, dist', gen, anc, off, tab, S.dist_self]

/-- A distance space has the *join property* if `dist x y ≤ a ⊔ b` is always witnessed by a path
`x, z0, z1, z2, y` with steps at most `a, b, a, b`. -/
def JoinProp : Prop :=
  ∀ x y a b, S.dist x y ≤ a ⊔ b →
    ∃ z0 z1 z2, S.dist x z0 ≤ a ∧ S.dist z0 z1 ≤ b ∧ S.dist z1 z2 ≤ a ∧ S.dist z2 y ≤ b

/-- Every value of `M` is a distance. -/
def Realizes : Prop := ∀ a, ∃ x y, S.dist x y = a

/-- The relation "at distance `⊥`". -/
def zeroSetoid : Setoid S.carrier where
  r x y := S.dist x y = ⊥
  iseqv :=
    ⟨S.dist_self, fun h => (S.dist_comm _ _).trans h, fun {x y z} h₁ h₂ =>
      le_bot_iff.1 ((S.dist_triangle x y z).trans (by simp [h₁, h₂]))⟩

lemma dist_congr {x₁ y₁ x₂ y₂ : S.carrier} (hx : S.dist x₁ x₂ = ⊥) (hy : S.dist y₁ y₂ = ⊥) :
    S.dist x₁ y₁ = S.dist x₂ y₂ := by
  have h1 := S.dist_triangle x₁ x₂ y₁
  have h2 := S.dist_triangle x₂ y₂ y₁
  have h3 := S.dist_triangle x₂ x₁ y₂
  have h4 := S.dist_triangle x₁ y₁ y₂
  have h5 := S.dist_comm x₁ x₂
  have h6 := S.dist_comm y₁ y₂
  have h7 := S.dist_comm y₂ y₁
  apply le_antisymm
  · rw [hx] at h1; rw [← h6, hy] at h2; order
  · rw [← h5, hx] at h3; rw [hy] at h4; order

/-- The quotient of a distance space by the relation "at distance `⊥`". -/
noncomputable def sep : DistSpace M where
  carrier := Quotient S.zeroSetoid
  dist := Quotient.lift₂ S.dist fun _ _ _ _ hx hy => S.dist_congr hx hy
  dist_self x := Quotient.inductionOn x S.dist_self
  dist_comm x y := Quotient.inductionOn₂ x y S.dist_comm
  dist_triangle x y z := Quotient.inductionOn₃ x y z S.dist_triangle

lemma sep_dist_mk (x y : S.carrier) : S.sep.dist ⟦x⟧ ⟦y⟧ = S.dist x y := rfl

lemma sep_eq_of_dist_eq_bot {x y : S.sep.carrier} (h : S.sep.dist x y = ⊥) : x = y := by
  induction x using Quotient.inductionOn
  induction y using Quotient.inductionOn
  exact Quotient.sound h

lemma sep_joinProp (h : S.JoinProp) : S.sep.JoinProp := by
  intro x y a b hxy
  induction x using Quotient.inductionOn with | h x => ?_
  induction y using Quotient.inductionOn with | h y => ?_
  obtain ⟨z0, z1, z2, h0, h1, h2, h3⟩ := h x y a b hxy
  exact ⟨⟦z0⟧, ⟦z1⟧, ⟦z2⟧, h0, h1, h2, h3⟩

lemma sep_realizes (h : S.Realizes) : S.sep.Realizes := fun a => by
  obtain ⟨x, y, hxy⟩ := h a
  exact ⟨⟦x⟧, ⟦y⟧, hxy⟩

/-- The equivalence relation "at distance at most `a`". -/
def ball (a : M) : Setoid S.carrier where
  r x y := S.dist x y ≤ a
  iseqv :=
    ⟨fun x => by simp [S.dist_self], fun {x y} h => (S.dist_comm y x).le.trans h,
      fun {x y z} h₁ h₂ => (S.dist_triangle x y z).trans (sup_le h₁ h₂)⟩

@[simp]
lemma ball_apply (a : M) (x y : S.carrier) : S.ball a x y ↔ S.dist x y ≤ a := Iff.rfl

lemma ball_inf (a b : M) : S.ball (a ⊓ b) = S.ball a ⊓ S.ball b := by
  ext x y
  simp [Setoid.inf_iff_and]

lemma ball_sup (h : S.JoinProp) (a b : M) : S.ball (a ⊔ b) = S.ball a ⊔ S.ball b := by
  apply le_antisymm
  · intro x y hxy
    obtain ⟨z0, z1, z2, h0, h1, h2, h3⟩ := h x y a b hxy
    have ha : S.ball a ≤ S.ball a ⊔ S.ball b := le_sup_left
    have hb : S.ball b ≤ S.ball a ⊔ S.ball b := le_sup_right
    exact (S.ball a ⊔ S.ball b).trans (ha h0)
      ((S.ball a ⊔ S.ball b).trans (hb h1) ((S.ball a ⊔ S.ball b).trans (ha h2) (hb h3)))
  · exact sup_le (fun x y h => le_sup_of_le_left h) (fun x y h => le_sup_of_le_right h)

lemma ball_bot (h : ∀ x y, S.dist x y = ⊥ → x = y) : S.ball ⊥ = ⊥ := by
  ext x y
  simp only [Setoid.bot_def]
  exact ⟨fun hxy => h x y (le_bot_iff.1 hxy), fun hxy => by subst hxy; simp⟩

lemma ball_top {M : Type} [Lattice M] [BoundedOrder M] (S : DistSpace M) : S.ball ⊤ = ⊤ :=
  top_unique fun _ _ _ => le_top

lemma ball_injective (h : S.Realizes) : Function.Injective S.ball := by
  intro a b hab
  apply le_antisymm
  · obtain ⟨x, y, hxy⟩ := h a
    have : S.ball a x y := hxy.le
    rw [hab, ball_apply, hxy] at this
    exact this
  · obtain ⟨x, y, hxy⟩ := h b
    have : S.ball b x y := hxy.le
    rw [← hab, ball_apply, hxy] at this
    exact this

end DistSpace

section Chain

open DistSpace

variable (M : Type) [Lattice M] [BoundedOrder M]

open scoped Classical in
/-- The starting space: `M` itself, with `dist x y = x ⊔ y` for `x ≠ y`. -/
noncomputable def base : DistSpace M where
  carrier := M
  dist x y := if x = y then ⊥ else x ⊔ y
  dist_self x := by simp
  dist_comm x y := by
    by_cases h : x = y
    · simp [h]
    · simp [h, Ne.symm h, sup_comm]
  dist_triangle x y z := by
    by_cases hxz : x = z
    · simp [hxz]
    by_cases hxy : x = y
    · subst hxy; simp [hxz]
    by_cases hyz : y = z
    · subst hyz; simp [hxy]
    simp only [hxz, hxy, hyz, ite_false]
    order

/-- The `n`-th stage of the construction. -/
noncomputable def stage : ℕ → DistSpace M
  | 0 => base M
  | n + 1 => (stage n).extend

variable {M}

/-- The inclusion of an earlier stage into a later one. -/
noncomputable def lift {n m : ℕ} (h : n ≤ m) : (stage M n).carrier → (stage M m).carrier :=
  Nat.leRecOn (motive := fun k => (stage M k).carrier) h fun {k} x => (Sum.inl x : (stage M k).Pt)

lemma lift_self {n : ℕ} (x : (stage M n).carrier) : lift (le_refl n) x = x :=
  Nat.leRecOn_self _

lemma lift_succ {n m : ℕ} (h : n ≤ m) (x : (stage M n).carrier) :
    lift (h.trans m.le_succ) x = (Sum.inl (lift h x) : (stage M m).Pt) :=
  Nat.leRecOn_succ h _

lemma lift_trans {n m k : ℕ} (h₁ : n ≤ m) (h₂ : m ≤ k) (x : (stage M n).carrier) :
    lift (h₁.trans h₂) x = lift h₂ (lift h₁ x) :=
  Nat.leRecOn_trans h₁ h₂ _

lemma dist_lift {n m : ℕ} (h : n ≤ m) (u v : (stage M n).carrier) :
    (stage M m).dist (lift h u) (lift h v) = (stage M n).dist u v := by
  induction m, h using Nat.le_induction with
  | base => rw [lift_self, lift_self]
  | succ m hm ih =>
    rw [lift_succ hm, lift_succ hm]
    exact ((stage M m).extend_dist_inl _ _).trans ih

/-- The distance between points of the union of all stages, computed at a common stage. -/
noncomputable def ldist (p q : Σ n, (stage M n).carrier) : M :=
  (stage M (max p.1 q.1)).dist (lift (le_max_left _ _) p.2) (lift (le_max_right _ _) q.2)

lemma ldist_eq (p q : Σ n, (stage M n).carrier) (N : ℕ) (hp : p.1 ≤ N) (hq : q.1 ≤ N) :
    ldist p q = (stage M N).dist (lift hp p.2) (lift hq q.2) := by
  have hm := max_le hp hq
  rw [ldist, ← dist_lift hm, ← lift_trans, ← lift_trans]

variable (M) in
/-- The union of all stages, as a distance space (distinct points may be at distance `⊥`). -/
noncomputable def limit : DistSpace M where
  carrier := Σ n, (stage M n).carrier
  dist := ldist
  dist_self p := by rw [ldist_eq p p p.1 le_rfl le_rfl]; exact (stage M p.1).dist_self _
  dist_comm p q := by
    rw [ldist_eq q p (max p.1 q.1) (le_max_right _ _) (le_max_left _ _), ldist]
    exact (stage M _).dist_comm _ _
  dist_triangle p q s := by
    have h₁ : p.1 ≤ max (max p.1 q.1) s.1 := (le_max_left _ _).trans (le_max_left _ _)
    have h₂ : q.1 ≤ max (max p.1 q.1) s.1 := (le_max_right _ _).trans (le_max_left _ _)
    have h₃ : s.1 ≤ max (max p.1 q.1) s.1 := le_max_right _ _
    rw [ldist_eq p s _ h₁ h₃, ldist_eq p q _ h₁ h₂, ldist_eq q s _ h₂ h₃]
    exact (stage M _).dist_triangle _ _ _

lemma limit_joinProp : (limit M).JoinProp := by
  rintro ⟨n, u⟩ ⟨m, v⟩ a b h
  let r : (stage M (max n m)).Req := ⟨lift (le_max_left n m) u, lift (le_max_right n m) v, a, b, h⟩
  have hN : max n m ≤ max n m + 1 := Nat.le_succ _
  obtain ⟨h0, h1, h2, h3⟩ := (stage M (max n m)).extend_witness r
  refine ⟨⟨max n m + 1, .inr (r, .z0)⟩, ⟨max n m + 1, .inr (r, .z1)⟩,
    ⟨max n m + 1, .inr (r, .z2)⟩, ?_, ?_, ?_, ?_⟩
  · change ldist _ _ ≤ a
    rw [ldist_eq _ _ (max n m + 1) ((le_max_left n m).trans hN) le_rfl,
      lift_succ (le_max_left n m), lift_self]
    exact h0
  · change ldist _ _ ≤ b
    rw [ldist_eq _ _ (max n m + 1) le_rfl le_rfl, lift_self, lift_self]
    exact h1
  · change ldist _ _ ≤ a
    rw [ldist_eq _ _ (max n m + 1) le_rfl le_rfl, lift_self, lift_self]
    exact h2
  · change ldist _ _ ≤ b
    rw [ldist_eq _ _ (max n m + 1) le_rfl ((le_max_right n m).trans hN),
      lift_succ (le_max_right n m), lift_self]
    exact h3

lemma limit_realizes : (limit M).Realizes := by
  intro a
  refine ⟨⟨0, by exact (⊥ : M)⟩, ⟨0, by exact a⟩, ?_⟩
  refine (ldist_eq ⟨0, by exact (⊥ : M)⟩ ⟨0, by exact a⟩ 0 le_rfl le_rfl).trans ?_
  rw [lift_self, lift_self]
  classical
  change (if (⊥ : M) = a then ⊥ else ⊥ ⊔ a) = a
  split_ifs with h
  · exact h
  · exact bot_sup_eq a

end Chain

/-- **Whitman's theorem, preserving `0` and `1`**: every bounded lattice has an embedding into the
lattice of equivalence relations on some type, sending `⊥` to the identity relation and `⊤` to the
total relation. -/
theorem exists_setoid_embedding (M : Type) [Lattice M] [BoundedOrder M] :
    ∃ (X : Type) (e : M → Setoid X), Function.Injective e ∧ e ⊥ = ⊥ ∧ e ⊤ = ⊤ ∧
      (∀ a b, e (a ⊓ b) = e a ⊓ e b) ∧ ∀ a b, e (a ⊔ b) = e a ⊔ e b := by
  let S := (limit M).sep
  exact ⟨S.carrier, S.ball, S.ball_injective ((limit M).sep_realizes limit_realizes),
    S.ball_bot fun _ _ => (limit M).sep_eq_of_dist_eq_bot, S.ball_top, S.ball_inf,
    S.ball_sup ((limit M).sep_joinProp limit_joinProp)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0361

end
end _Consolidated_003

-- Source: TbeOp0375/Independent.lean
section _Consolidated_004

/-!
# Independent families of functions modulo a filter

A family `h : Φ → M → V` is *independent* if every finite pattern of values is realized at some
point of `M`. For `|V| ≤ |M|` with `M` infinite there is such a family indexed by `Set M`
(Engelking and Karłowicz; we follow the short proof in Kunen, *Ultrafilters and independent
sets*, Trans. Amer. Math. Soc. 172 (1972), Theorem 3.4). For a filter `F` on a set `J` with a
coordinate map `c : J → M`, the family is independent modulo `F` on `Ψ ⊆ Φ` if every finite
pattern on `Ψ` meets every member of `F`.

Two steps preserve independence after removing finitely many functions: deciding a set
(Kunen 1972, Lemma 3.5) and refining a family of members indexed by pairs by a family indexed by
points (a pairwise form of Kunen 1972, Lemma 3.6).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {Φ M V J : Type}

/-- A family of functions is independent if every finite pattern of values is realized. -/
def FunIndependent (h : Φ → M → V) : Prop :=
  ∀ (E : Finset Φ) (v : Φ → V), ∃ m, ∀ φ ∈ E, h φ m = v φ

open scoped Classical in
/-- Finitely many distinct sets are separated by their traces on some finite set. -/
theorem exists_finset_injOn_trace (E : Finset (Set M)) :
    ∃ s : Finset M, InjOn (fun A : Set M ↦ {x ∈ s | x ∈ A}) (E : Set (Set M)) := by
  have hw : ∀ A B : Set M, A ≠ B → ∃ x, ¬ (x ∈ A ↔ x ∈ B) := by
    intro A B hAB
    by_contra hc
    push Not at hc
    exact hAB (Set.ext hc)
  let w : Set M × Set M → Finset M := fun p ↦
    if hp : p.1 ≠ p.2 then {(hw p.1 p.2 hp).choose} else ∅
  refine ⟨(E ×ˢ E).biUnion w, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hx := (hw A B hne).choose_spec
  set x := (hw A B hne).choose
  have hxs : x ∈ (E ×ˢ E).biUnion w :=
    Finset.mem_biUnion.mpr ⟨(A, B), Finset.mem_product.mpr ⟨hA, hB⟩, by simp [w, hne, x]⟩
  simp only at hAB
  have key : x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ A} ↔ x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ B} := by
    rw [hAB]
  simp only [Finset.mem_filter, hxs, true_and] at key
  exact hx key

open scoped Classical in
/-- **Engelking–Karłowicz.** For infinite `M` and `|V| ≤ |M|` there are `2^|M|` independent
functions from `M` to `V`. -/
theorem exists_funIndependent [Infinite M] [Nonempty V] (hV : #V ≤ #M) :
    ∃ h : Set M → M → V, FunIndependent h := by
  let Q := Finset M × Finset (Finset M × V)
  have hM : #M * #M = #M := mul_eq_self (aleph0_le_mk M)
  have h1 : #(Finset M × V) ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' le_rfl hV).trans hM.le
  have hQ : #Q ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite M,
      mk_finset_of_infinite (Finset M × V)]
    exact (mul_le_mul' le_rfl h1).trans hM.le
  obtain ⟨e⟩ := (Cardinal.le_def Q M).mp hQ
  let σ : M → Q := Function.invFun e
  have hσ : Function.Surjective σ := Function.invFun_surjective e.injective
  let h : Set M → M → V := fun A m ↦
    if hx : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 then hx.choose
    else Classical.arbitrary V
  refine ⟨h, fun E v ↦ ?_⟩
  obtain ⟨s, hs⟩ := exists_finset_injOn_trace E
  let R : Finset (Finset M × V) := E.image fun A ↦ ({x ∈ s | x ∈ A}, v A)
  obtain ⟨m, hm⟩ := hσ (s, R)
  refine ⟨m, fun A hA ↦ ?_⟩
  have key : ∀ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 ↔ w = v A := by
    rw [hm]
    intro w
    constructor
    · intro hw
      obtain ⟨B, hB, hBA⟩ := Finset.mem_image.mp hw
      simp only [Prod.mk.injEq] at hBA
      rw [← hBA.2, hs hB hA hBA.1]
    · rintro rfl
      exact Finset.mem_image.mpr ⟨A, hA, rfl⟩
  have hex : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 := ⟨v A, (key _).mpr rfl⟩
  simp only [h, dite_eq_left hex]
  exact (key _).mp hex.choose_spec

/-- The set of points realizing a finite pattern. -/
def pattern (h : Φ → M → V) (c : J → M) (E : Finset Φ) (v : Φ → V) : Set J :=
  {x | ∀ φ ∈ E, h φ (c x) = v φ}

/-- The functions indexed by `Ψ` are independent modulo `F`: every finite pattern on `Ψ` meets
every member of `F`. -/
def Ind (h : Φ → M → V) (c : J → M) (F : Filter J) (Ψ : Set Φ) : Prop :=
  ∀ E : Finset Φ, (E : Set Φ) ⊆ Ψ → ∀ v : Φ → V, ∀ X ∈ F, (X ∩ pattern h c E v).Nonempty

variable {h : Φ → M → V} {c : J → M} {F G : Filter J} {Ψ Ψ' : Set Φ}

/-- Independence passes to subfamilies. -/
theorem Ind.mono (hI : Ind h c F Ψ) (hΨ : Ψ' ⊆ Ψ) : Ind h c F Ψ' :=
  fun E hE ↦ hI E (hE.trans hΨ)

/-- Independence passes to weaker filters. -/
theorem Ind.of_le (hI : Ind h c G Ψ) (hGF : G ≤ F) : Ind h c F Ψ :=
  fun E hE v X hX ↦ hI E hE v X (hGF hX)

/-- A filter modulo which some family is independent is proper. -/
theorem Ind.neBot [Nonempty V] (hI : Ind h c F Ψ) : F.NeBot := by
  refine ⟨fun hbot ↦ ?_⟩
  obtain ⟨x, hx, -⟩ := hI ∅ (by simp) (fun _ ↦ Classical.arbitrary _) ∅ (by simp [hbot])
  exact hx

/-- Independence modulo each member of a directed family gives independence modulo its
infimum. -/
theorem Ind.iInf {ι : Type} [Nonempty ι] {F : ι → Filter J} (hI : ∀ i, Ind h c (F i) Ψ)
    (hd : Directed (· ≥ ·) F) : Ind h c (⨅ i, F i) Ψ := by
  intro E hE v X hX
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd X).mp hX
  exact hI i E hE v X hi

/-- An independent family stays independent modulo the pullback of a proper filter along the
other coordinate of a product. -/
theorem ind_comap_fst {B : Type} {h : Φ → M → V} (hh : FunIndependent h) (r : Filter B)
    [r.NeBot] : Ind h Prod.snd (comap Prod.fst r) univ := by
  intro E _ v X hX
  obtain ⟨Y, hY, hYX⟩ := mem_comap.mp hX
  obtain ⟨b, hb⟩ := r.nonempty_of_mem hY
  obtain ⟨m, hm⟩ := hh E v
  exact ⟨(b, m), hYX hb, hm⟩

/-- **Deciding a set** (Kunen 1972, Lemma 3.5): a set or its complement can be added after
removing finitely many functions. -/
theorem Ind.decide (hI : Ind h c F Ψ) (A : Set J) :
    ∃ F' ≤ F, ∃ E : Finset Φ, (E : Set Φ) ⊆ Ψ ∧ (A ∈ F' ∨ Aᶜ ∈ F') ∧
      Ind h c F' (Ψ \ E) := by
  classical
  by_cases hA : Ind h c (F ⊓ 𝓟 A) Ψ
  · exact ⟨F ⊓ 𝓟 A, inf_le_left, ∅, by simp,
      Or.inl (mem_inf_of_right (mem_principal_self A)), by simpa using hA⟩
  simp only [Ind, not_forall] at hA
  obtain ⟨E, hE, v, X, hX, hne⟩ := hA
  rw [not_nonempty_iff_eq_empty] at hne
  refine ⟨F ⊓ 𝓟 (pattern h c E v), inf_le_left, E, hE, Or.inr ?_, ?_⟩
  · rw [mem_inf_principal] at hX ⊢
    filter_upwards [hX] with x hx hxP hxA
    exact (Set.eq_empty_iff_forall_notMem.mp hne) x ⟨hx hxA, hxP⟩
  · intro E' hE' v' X' hX'
    rw [mem_inf_principal] at hX'
    obtain ⟨x, hx, hxp⟩ := hI (E ∪ E') (by
        rw [Finset.coe_union]; exact union_subset hE (hE'.trans sdiff_subset))
      (fun φ ↦ if φ ∈ E then v φ else v' φ) _ hX'
    have hxP : x ∈ pattern h c E v := fun φ hφ ↦ by
      simpa [hφ] using hxp φ (Finset.mem_union_left _ hφ)
    refine ⟨x, hx hxP, fun φ hφ ↦ ?_⟩
    have hφE : φ ∉ E := fun h' ↦ (hE' hφ).2 h'
    simpa [hφE] using hxp φ (Finset.mem_union_right _ hφ)

/-- The members of `G` attached to all pairs of distinct points of a finite set. -/
def pairMeet (G : J → J → Set J) (t : Finset J) : Set J :=
  {x | ∀ a ∈ t, ∀ b ∈ t, a ≠ b → x ∈ G a b}

/-- A finite meet of members of a filter is a member. -/
theorem pairMeet_mem {G : J → J → Set J} (hG : ∀ a b, G a b ∈ F) (t : Finset J) :
    pairMeet G t ∈ F := by
  classical
  have : pairMeet G t = ⋂ a ∈ t, ⋂ b ∈ t, {x | a ≠ b → x ∈ G a b} := by
    ext x; simp [pairMeet]
  rw [this, biInter_finset_mem]
  intro a _
  rw [biInter_finset_mem]
  intro b _
  by_cases hab : a = b
  · simp [hab]
  · simpa [hab] using hG a b

/-- **Pairwise refinement** (a pairwise form of Kunen 1972, Lemma 3.6): spending one function
whose values are finite subsets of `J`, a family of members of `F` indexed by pairs is refined by
a family indexed by points. -/
theorem Ind.refine {h : Φ → M → Finset J} {c : J → M} {F : Filter J} {Ψ : Set Φ}
    (hI : Ind h c F Ψ) {φ₀ : Φ} (hφ₀ : φ₀ ∈ Ψ) (G : J → J → Set J) (hG : ∀ a b, G a b ∈ F) :
    ∃ F' ≤ F, ∃ W : J → Set J, (∀ a, W a ∈ F') ∧ (∀ a b, a ≠ b → W a ∩ W b ⊆ G a b) ∧
      Ind h c F' (Ψ \ {φ₀}) := by
  classical
  let W' : Finset J → Set J := fun t ↦
    {x | t ⊆ h φ₀ (c x) ∧ x ∈ pairMeet G (h φ₀ (c x))}
  have hW'd : Directed (· ≥ ·) fun t ↦ 𝓟 (W' t) := by
    intro s t
    refine ⟨s ∪ t, ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono] <;> rintro x ⟨hx, hx'⟩
    · exact ⟨Finset.subset_union_left.trans hx, hx'⟩
    · exact ⟨Finset.subset_union_right.trans hx, hx'⟩
  refine ⟨F ⊓ ⨅ t, 𝓟 (W' t), inf_le_left, fun a ↦ W' {a}, fun a ↦
    mem_inf_of_right (mem_iInf_of_mem {a} (mem_principal_self _)), ?_, ?_⟩
  · rintro a b hab x ⟨⟨ha, hx⟩, ⟨hb, -⟩⟩
    exact hx a (ha (Finset.mem_singleton_self a)) b (hb (Finset.mem_singleton_self b)) hab
  · intro E hE v X hX
    obtain ⟨X₁, hX₁, X₂, hX₂, rfl⟩ := mem_inf_iff.mp hX
    obtain ⟨t, ht⟩ := (mem_iInf_of_directed hW'd X₂).mp hX₂
    rw [mem_principal] at ht
    obtain ⟨x, ⟨hx₁, hxP⟩, hxp⟩ := hI (insert φ₀ E)
      (by rw [Finset.coe_insert]; exact insert_subset hφ₀ (hE.trans sdiff_subset))
      (fun φ ↦ if φ = φ₀ then t else v φ) _ (inter_mem hX₁ (pairMeet_mem hG t))
    have h₀ : h φ₀ (c x) = t := by simpa using hxp φ₀ (Finset.mem_insert_self _ _)
    refine ⟨x, ⟨hx₁, ht ⟨h₀.ge, by rw [h₀]; exact hxP⟩⟩, fun φ hφ ↦ ?_⟩
    have hne : φ ≠ φ₀ := fun h' ↦ (hE hφ).2 h'
    simpa [hne] using hxp φ (Finset.mem_insert_of_mem hφ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_004

-- Source: TbeOp0454/Collision.lean
section _Consolidated_005

/-!
# A common pair for countably many countable partitions

For the matrix obstruction to countable tightness in TBE-OP-0454, the values of a
countable family of rows at a fixed index can be encoded by a sequence of naturals.
An extra coordinate records the bit coming from a lift of the diagonal matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

open Set Function

/-- A countable family of maps with countable ranges on the power set of Baire space
cannot separate all pairs, even with the help of one extra countable label. -/
theorem common_pair {D K Y : Type} [Countable D] [Countable K]
    (x : Set (ℕ → ℕ) → K) (row : D → Set (ℕ → ℕ) → Y)
    (h : ∀ d, (range (row d)).Countable) :
    ∃ i j, i ≠ j ∧ x i = x j ∧ ∀ d, row d i = row d j := by
  have : ∀ d, Countable (range (row d)) := fun d => (h d).to_subtype
  choose enc henc using fun d => Countable.exists_injective_nat (range (row d))
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat K
  obtain ⟨idx, hidx⟩ := Countable.exists_injective_nat D
  let labels (i : Set (ℕ → ℕ)) (d : D) := enc d ⟨row d i, mem_range_self i⟩
  let signature (i : Set (ℕ → ℕ)) : ℕ → ℕ :=
    fun n => Nat.casesOn n (code (x i)) (extend idx (labels i) 0)
  obtain ⟨i, j, eq, ne⟩ := not_injective_iff.mp (cantor_injective signature)
  refine ⟨i, j, ne, hcode (congrFun eq 0), fun d => ?_⟩
  have e : extend idx (labels i) 0 (idx d) = extend idx (labels j) 0 (idx d) :=
    congrFun eq (Nat.succ (idx d))
  rw [hidx.extend_apply, hidx.extend_apply] at e
  exact congrArg Subtype.val (henc d e)

end TopologyByExample.OpenProblems.Solutions.TbeOp0454

end
end _Consolidated_005

-- Source: TbeOp0461/Words.lean
section _Consolidated_006

/-!
# Thom's words in the free group on two generators

We define a doubly indexed family `thomWord n k` (`n : ℕ`, `k : ℤ`) of elements of
`FreeGroup (Fin 2)`, following the construction in the proof of Proposition 3.1 of A. Thom,
*Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013):

* `thomWord 0 k = c_k a^{e(k)} c_k⁻¹` with `e(k) ≥ 1` and `e(k) = k` for `k ≥ 1`;
* `thomWord (n + 1) k = c_k ⁅⁅thomWord n (k - 1), thomWord n k⁆, thomWord n (k + 1)⁆ c_k⁻¹`.

Thom uses conjugators `aˡ b a⁻ˡ` forming a free family; here the conjugators `c_k` depend only on
`k mod 3` (they are `a b`, `a⁻¹ b` and `b`). With this choice the words are reduced as written,
which gives a direct proof that they are nontrivial and that their lengths grow strictly
(`thomWord_ne_one`, `thomWord_injective`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- The letter relation defining reduced words: no letter is followed by its inverse. -/
theorem isReduced_iff_isChain (L : List (Fin 2 × Bool)) :
    IsReduced L ↔ L.IsChain fun a b => a.1 = b.1 → a.2 = b.2 := Iff.rfl

/-- The formal inverse of a reduced word is reduced. -/
theorem isReduced_invRev {L : List (Fin 2 × Bool)} (h : IsReduced L) : IsReduced (invRev L) := by
  rw [isReduced_iff_isChain] at h ⊢
  rw [invRev, List.isChain_reverse, List.isChain_map]
  refine h.imp fun x y hxy e => ?_
  simp only [Bool.not_inj_iff] at *
  exact (hxy e.symm).symm

/-- A *segment*: a reduced word with prescribed first and last letters. -/
def IsSeg (L : List (Fin 2 × Bool)) (h l : Fin 2 × Bool) : Prop :=
  IsReduced L ∧ L.head? = some h ∧ L.getLast? = some l

/-- The inverse of a letter. -/
def flipL (x : Fin 2 × Bool) : Fin 2 × Bool := (x.1, !x.2)

/-- Inverting a letter twice gives the letter back. -/
theorem flipL_flipL (x : Fin 2 × Bool) : flipL (flipL x) = x := by
  simp [flipL]

/-- Concatenation of segments whose junction does not cancel. -/
theorem IsSeg.append {L₁ L₂ : List (Fin 2 × Bool)} {h₁ l₁ h₂ l₂ : Fin 2 × Bool}
    (s₁ : IsSeg L₁ h₁ l₁) (s₂ : IsSeg L₂ h₂ l₂) (hj : h₂ ≠ flipL l₁) :
    IsSeg (L₁ ++ L₂) h₁ l₂ := by
  obtain ⟨r₁, a₁, b₁⟩ := s₁
  obtain ⟨r₂, a₂, b₂⟩ := s₂
  refine ⟨r₁.append r₂ ?_, ?_, ?_⟩
  · intro x hx y hy e
    rw [b₁, Option.mem_some_iff] at hx
    rw [a₂, Option.mem_some_iff] at hy
    subst hx hy
    by_contra hne
    apply hj
    rcases h₂ with ⟨c, d⟩
    rcases l₁ with ⟨c', d'⟩
    simp only at e hne
    subst e
    simp only [flipL, Prod.mk.injEq, true_and]
    cases d <;> cases d' <;> simp_all
  · cases L₁ with
    | nil => simp at a₁
    | cons _ _ => simpa using a₁
  · rcases L₂.eq_nil_or_concat with h | ⟨L, x, rfl⟩
    · subst h; simp at a₂
    · simpa [← List.append_assoc] using b₂

/-- The inverse of a segment. -/
theorem IsSeg.invRev {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (s : IsSeg L h l) :
    IsSeg (FreeGroup.invRev L) (flipL l) (flipL h) := by
  obtain ⟨r, a, b⟩ := s
  refine ⟨isReduced_invRev r, ?_, ?_⟩
  · simp only [FreeGroup.invRev, List.head?_reverse, List.getLast?_map, b]
    rfl
  · simp only [FreeGroup.invRev, List.getLast?_reverse, List.head?_map, a]
    rfl

/-- A segment is nonempty. -/
theorem IsSeg.ne_nil {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (s : IsSeg L h l) :
    L ≠ [] := by
  rintro rfl
  simp [IsSeg] at s

/-- Two reduced words representing the same element are equal. -/
theorem eq_of_isReduced {L₁ L₂ : List (Fin 2 × Bool)} (h₁ : IsReduced L₁) (h₂ : IsReduced L₂)
    (h : mk L₁ = mk L₂) : L₁ = L₂ := by
  rw [← h₁.reduce_eq, ← h₂.reduce_eq]
  exact reduce.sound h

/-! ### The words -/

/-- The residue class of `k` modulo `3`, as `0`, `1` or `2`. -/
theorem emod_three_cases (k : ℤ) : k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 := by omega

/-- First letter of the conjugator `c_k`: `a`, `a⁻¹` or `b` according to `k mod 3`. -/
def headL (k : ℤ) : Fin 2 × Bool :=
  if k % 3 = 0 then (0, true) else if k % 3 = 1 then (0, false) else (1, true)

/-- The conjugator `c_k` as a word: `a b`, `a⁻¹ b` or `b` according to `k mod 3`. -/
def conjList (k : ℤ) : List (Fin 2 × Bool) :=
  if k % 3 = 0 then [(0, true), (1, true)]
  else if k % 3 = 1 then [(0, false), (1, true)] else [(1, true)]

/-- The conjugator `c_k` is a segment from `headL k` to `b`. -/
theorem isSeg_conjList (k : ℤ) : IsSeg (conjList k) (headL k) (1, true) := by
  unfold conjList headL IsSeg
  split_ifs <;> simp [FreeGroup.IsReduced]

/-- The heads at `k - 1`, `k`, `k + 1` are pairwise distinct. -/
theorem headL_ne (k : ℤ) :
    headL (k - 1) ≠ headL k ∧ headL k ≠ headL (k + 1) ∧ headL (k - 1) ≠ headL (k + 1) := by
  rcases emod_three_cases k with h | h | h
  · have h1 : (k - 1) % 3 = 2 := by omega
    have h2 : (k + 1) % 3 = 1 := by omega
    simp [headL, h, h1, h2]
  · have h1 : (k - 1) % 3 = 0 := by omega
    have h2 : (k + 1) % 3 = 2 := by omega
    simp [headL, h, h1, h2]
  · have h1 : (k - 1) % 3 = 1 := by omega
    have h2 : (k + 1) % 3 = 0 := by omega
    simp [headL, h, h1, h2]

/-- No head is the letter `b⁻¹`. -/
theorem headL_ne_binv (k : ℤ) : headL k ≠ (1, false) := by
  unfold headL; split_ifs <;> simp

/-- The exponent of `a` in the base word at index `k`: `k` for `k ≥ 1`, `1 - k` otherwise. -/
def baseExp (k : ℤ) : ℕ := if 1 ≤ k then k.toNat else (1 - k).toNat

/-- The base exponents are positive. -/
theorem baseExp_pos (k : ℤ) : 0 < baseExp k := by
  unfold baseExp; split_ifs <;> omega

/-- For `k ≥ 1` the base exponent is `k`. -/
theorem baseExp_of_pos {k : ℤ} (hk : 1 ≤ k) : (baseExp k : ℤ) = k := by
  simp [baseExp, hk]
  omega

/-- The word `[[x, y], z] = x y x⁻¹ y⁻¹ z y x y⁻¹ x⁻¹ z⁻¹` of three words. -/
def commList (x y z : List (Fin 2 × Bool)) : List (Fin 2 × Bool) :=
  x ++ y ++ invRev x ++ invRev y ++ z ++ y ++ x ++ invRev y ++ invRev x ++ invRev z

/-- The words of Thom's construction (as lists of letters). -/
def thomList : ℕ → ℤ → List (Fin 2 × Bool)
  | 0, k => conjList k ++ List.replicate (baseExp k) (0, true) ++ invRev (conjList k)
  | n + 1, k => conjList k ++ commList (thomList n (k - 1)) (thomList n k) (thomList n (k + 1)) ++
      invRev (conjList k)

/-- The elements of Thom's construction. -/
def thomWord (n : ℕ) (k : ℤ) : FreeGroup (Fin 2) := mk (thomList n k)

/-- The conjugator `c_k`. -/
def thomConj (k : ℤ) : FreeGroup (Fin 2) := mk (conjList k)

/-- The word `commList x y z` represents the double commutator `⁅⁅x, y⁆, z⁆`. -/
theorem mk_commList (x y z : List (Fin 2 × Bool)) :
    mk (commList x y z) = ⁅⁅mk x, mk y⁆, mk z⁆ := by
  simp only [commList, ← mul_mk, ← inv_mk, commutatorElement_def, mul_assoc, mul_inv_rev,
    inv_inv]

/-- The base words: `c_k a^{e(k)} c_k⁻¹`. -/
theorem thomWord_zero (k : ℤ) :
    thomWord 0 k = thomConj k * of 0 ^ baseExp k * (thomConj k)⁻¹ := by
  simp only [thomWord, thomList, thomConj, ← mul_mk, ← inv_mk]
  congr 2
  induction baseExp k with
  | zero => rfl
  | succ m ih => rw [List.replicate_succ', ← mul_mk, ih, pow_succ]; rfl

/-- The recursion: `thomWord (n + 1) k = c_k ⁅⁅w (k - 1), w k⁆, w (k + 1)⁆ c_k⁻¹`. -/
theorem thomWord_succ (n : ℕ) (k : ℤ) :
    thomWord (n + 1) k = thomConj k *
      ⁅⁅thomWord n (k - 1), thomWord n k⁆, thomWord n (k + 1)⁆ * (thomConj k)⁻¹ := by
  simp only [thomWord, thomList, thomConj, ← mul_mk, ← inv_mk, mk_commList]

/-- A word conjugated by `c_k` is a segment, provided its ends do not cancel against `b^{±1}`. -/
theorem isSeg_conj {L : List (Fin 2 × Bool)} {h l : Fin 2 × Bool} (k : ℤ) (s : IsSeg L h l)
    (hh : h ≠ (1, false)) (hl : l ≠ (1, true)) :
    IsSeg (conjList k ++ L ++ invRev (conjList k)) (headL k) (flipL (headL k)) := by
  have hc := isSeg_conjList k
  have hc' : IsSeg (invRev (conjList k)) (1, false) (flipL (headL k)) := by
    simpa [flipL] using hc.invRev
  refine (hc.append s ?_).append hc' ?_
  · simpa [flipL] using hh
  · intro e
    apply hl
    have := congrArg flipL e
    exact (by simpa [flipL_flipL, flipL] using this : ((1 : Fin 2), true) = l).symm

/-- Every word `thomList n k` is a segment from `headL k` to its inverse. -/
theorem isSeg_thomList (n : ℕ) (k : ℤ) : IsSeg (thomList n k) (headL k) (flipL (headL k)) := by
  induction n generalizing k with
  | zero =>
    have hr : IsSeg (List.replicate (baseExp k) ((0 : Fin 2), true)) (0, true) (0, true) := by
      obtain ⟨m, hm⟩ : ∃ m, baseExp k = m + 1 := ⟨_, (Nat.succ_pred_eq_of_pos (baseExp_pos k)).symm⟩
      refine ⟨?_, ?_, ?_⟩
      · exact List.isChain_replicate_of_rel _ (fun _ => rfl)
      · simp [hm, List.replicate_succ]
      · simp [hm, List.replicate_succ']
    exact isSeg_conj k hr (by simp) (by simp)
  | succ n ih =>
    obtain ⟨h1, h2, h3⟩ := headL_ne k
    have h1' := h1.symm
    have h2' := h2.symm
    have h3' := h3.symm
    have sx := ih (k - 1)
    have sy := ih k
    have sz := ih (k + 1)
    have sx' := sx.invRev
    have sy' := sy.invRev
    have sz' := sz.invRev
    rw [flipL_flipL] at sx' sy' sz'
    have hc : IsSeg (commList (thomList n (k - 1)) (thomList n k) (thomList n (k + 1)))
        (headL (k - 1)) (flipL (headL (k + 1))) := by
      unfold commList
      refine ((((((((sx.append sy ?_).append sx' ?_).append sy' ?_).append sz ?_).append sy
        ?_).append sx ?_).append sy' ?_).append sx' ?_).append sz' ?_
      all_goals simp only [flipL_flipL]
      all_goals assumption
    refine isSeg_conj k hc (headL_ne_binv _) ?_
    intro e
    apply headL_ne_binv (k + 1)
    have := congrArg flipL e
    simpa [flipL_flipL, flipL] using this

/-- Thom's words are nontrivial. -/
theorem thomWord_ne_one (n : ℕ) (k : ℤ) : thomWord n k ≠ 1 := by
  intro h
  have s := isSeg_thomList n k
  have := eq_of_isReduced s.1 IsReduced.nil (by rw [← one_eq_mk]; exact h)
  exact s.ne_nil this

/-- The length of the words grows strictly with `n`. -/
theorem length_thomList_lt (n : ℕ) (k : ℤ) :
    (thomList n k).length < (thomList (n + 1) k).length := by
  have := List.length_pos_of_ne_nil (isSeg_thomList n k).ne_nil
  simp only [thomList, commList, List.length_append, invRev_length]
  omega

/-- For fixed `k`, the lengths of the words are strictly increasing in `n`. -/
theorem length_thomList_strictMono (k : ℤ) : StrictMono fun n => (thomList n k).length :=
  strictMono_nat_of_lt_succ fun n => length_thomList_lt n k

/-- Thom's words with a fixed `k` are pairwise distinct. -/
theorem thomWord_injective (k : ℤ) : Function.Injective fun n => thomWord n k := by
  intro m n h
  have := eq_of_isReduced (isSeg_thomList m k).1 (isSeg_thomList n k).1 h
  exact (length_thomList_strictMono k).injective (congrArg List.length this)

end TopologyByExample.OpenProblems.Solutions.TbeOp0461

end
end _Consolidated_006

-- Source: TbeOp0463/Color.lean
section _Consolidated_007

/-!
# A coloring lemma for Boolean groups

We assign a parity to each face of the cube spanned by a list of group elements.
The parity on a face is obtained from its boundary by selecting the side of the
smaller color. Summing over translated faces then gives a telescoping identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0463

variable {G : Type} [CommGroup G] {n d : ℕ} (a : Fin n → G) (c : G → Fin d)

private theorem hasColor (I : Finset (Fin n)) (x : G) :
    ∃ k : ℕ, ∃ J ⊆ I, (c (x * ∏ j ∈ J, a j)).val = k :=
  ⟨_, ∅, empty_subset _, rfl⟩

private noncomputable def least (I : Finset (Fin n)) (x : G) : ℕ := by
  classical
  exact Nat.find (hasColor a c I x)

private theorem least_spec (I : Finset (Fin n)) (x : G) :
    ∃ J ⊆ I, (c (x * ∏ j ∈ J, a j)).val = least a c I x := by
  classical
  exact Nat.find_spec (hasColor a c I x)

private theorem least_le {I J : Finset (Fin n)} (x : G) (h : J ⊆ I) :
    least a c I x ≤ (c (x * ∏ j ∈ J, a j)).val := by
  classical
  exact Nat.find_min' (hasColor a c I x) ⟨J, h, rfl⟩

private theorem antitone_least {I J : Finset (Fin n)} (h : J ⊆ I) (x : G) :
    least a c I x ≤ least a c J x := by
  obtain ⟨K, hK, he⟩ := least_spec a c J x
  rw [← he]
  exact least_le a c x (hK.trans h)

private theorem least_lt (I : Finset (Fin n)) (x : G) : least a c I x < d := by
  obtain ⟨J, _, he⟩ := least_spec a c I x
  rw [← he]
  exact Fin.isLt _

variable (hG : ∀ x : G, x * x = 1)
include hG

private theorem repeat_mul (x y : G) : x * y * y = x := by
  rw [mul_assoc, hG, mul_one]

private theorem least_mul {I : Finset (Fin n)} {i : Fin n} (hi : i ∈ I) (x : G) :
    least a c I (x * a i) = least a c I x := by
  have h (y : G) : least a c I y ≤ least a c I (y * a i) := by
    obtain ⟨J, hJ, he⟩ := least_spec a c I (y * a i)
    rw [← he, mul_assoc]
    by_cases hj : i ∈ J
    · have hp : a i * (∏ j ∈ J, a j) = ∏ j ∈ J.erase i, a j := by
        rw [mul_comm, ← prod_erase_mul J a hj, repeat_mul hG]
      rw [hp]
      exact least_le a c y ((erase_subset _ _).trans hJ)
    · rw [← prod_insert hj]
      exact least_le a c y (insert_subset hi hJ)
  exact le_antisymm (by simpa only [repeat_mul hG] using h (x * a i)) (h x)

private theorem combine {I J K : Finset (Fin n)} (hj : J ⊆ I) (hk : K ⊆ I) :
    ∃ L ⊆ I, (∏ j ∈ J, a j) * ∏ j ∈ K, a j = ∏ j ∈ L, a j := by
  have h : J ∩ K ⊆ J ∪ K := inter_subset_left.trans subset_union_left
  refine ⟨(J ∪ K) \ (J ∩ K), sdiff_subset.trans (union_subset hj hk), ?_⟩
  rw [← prod_union_inter, ← prod_sdiff (f := a) h, repeat_mul hG]

omit hG in
private def boundary (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n)) (x : G) :
    ZMod 2 := ∑ i ∈ I, (f (I.erase i) x + f (I.erase i) (x * a i))

omit hG in
private def value (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n)) (x : G) :
    ZMod 2 := if I = ∅ then 1 else boundary a f I x

omit hG in
private noncomputable def parity (g : G) (I : Finset (Fin n)) (x : G) : ZMod 2 :=
  if least a c I x < least a c I (x * g) then
    if I = ∅ then 1 else
      ∑ i ∈ I.attach, (parity g (I.erase i.val) x + parity g (I.erase i.val) (x * a i.val))
  else 0
termination_by I.card
decreasing_by all_goals exact card_erase_lt_of_mem i.property

omit hG in
private theorem parity_eq (g : G) (I : Finset (Fin n)) (x : G) :
    parity a c g I x =
      if least a c I x < least a c I (x * g) then value a (parity a c g) I x else 0 := by
  rw [parity, value, boundary, ← sum_attach I]

private theorem parity_mul (g : G) (I : Finset (Fin n)) (x : G) {i : Fin n} (hi : i ∈ I) :
    parity a c g I (x * a i) = parity a c g I x := by
  induction I using Finset.strongInductionOn generalizing i x with
  | _ I ih =>
    rw [parity_eq, parity_eq a c g I x, mul_right_comm x (a i) g, least_mul a c hG hi,
      least_mul a c hG hi]
    congr 1
    rw [value, value, ite_eq_right (ne_empty_of_mem hi), ite_eq_right (ne_empty_of_mem hi)]
    apply sum_congr rfl
    intro j hj
    by_cases hij : i = j
    · subst j
      rw [repeat_mul hG, add_comm]
    · have h := ih _ (erase_ssubset hj) (i := i)
      have h' := mem_erase.mpr ⟨hij, hi⟩
      rw [h x h', mul_right_comm x (a i) (a j), h _ h']

omit hG in
private theorem boundary_boundary (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G) : boundary a (boundary a f) I x = 0 := by
  simp only [boundary, ← sum_add_distrib]
  let R := (I ×ˢ I).filter fun p => p.1 ≠ p.2
  have hr (p : Fin n × Fin n) : p ∈ R ↔ p.1 ∈ I ∧ p.2 ∈ I.erase p.1 := by
    simp only [R, mem_filter, mem_product, mem_erase]
    tauto
  rw [← sum_finset_product' R I (fun i => I.erase i) hr]
  refine sum_involution (fun p _ => p.swap) ?_ ?_ ?_ ?_
  · rintro ⟨i, j⟩ _
    dsimp
    rw [erase_right_comm (a := j) (b := i), mul_right_comm x (a j) (a i)]
    have cancel (u v w z : ZMod 2) : u + v + (w + z) + (u + w + (v + z)) = 0 := by
      rw [add_add_add_comm u v w z, CharTwo.add_self_eq_zero]
    exact cancel _ _ _ _
  · rintro ⟨i, j⟩ h _
    exact fun e => (mem_filter.mp h).2 (congrArg Prod.snd e)
  · rintro ⟨i, j⟩ h
    obtain ⟨h', hne⟩ := mem_filter.mp h
    exact mem_filter.mpr ⟨mem_product.mpr (mem_product.mp h').symm, hne.symm⟩
  · intros
    rfl

omit hG in
private theorem boundary_value (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G) : boundary a (value a f) I x = 0 := by
  rw [← boundary_boundary a f I x]
  apply sum_congr rfl
  intro i _
  by_cases he : I.erase i = ∅
  · simp [he, value, boundary, CharTwo.add_self_eq_zero]
  · simp [value, he]

omit hG in
private theorem value_mul (g : G) (f : Finset (Fin n) → G → ZMod 2)
    (I : Finset (Fin n)) (x : G)
    (ih : ∀ J, J ⊂ I → ∀ y, f J y + f J (y * g) = value a f J y) :
    value a f I (x * g) = value a f I x := by
  by_cases he : I = ∅
  · simp only [value, ite_eq_left he]
  apply sub_eq_zero.mp
  rw [sub_eq_add_neg, CharTwo.neg_eq, add_comm, ← boundary_value a f I x]
  rw [value, value, ite_eq_right he, ite_eq_right he, boundary, boundary, ← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  rw [mul_right_comm x g (a i), add_add_add_comm, ih _ (erase_ssubset hi),
    ih _ (erase_ssubset hi)]

omit hG in
private theorem lower_face (f : Finset (Fin n) → G → ZMod 2) (I : Finset (Fin n))
    (x : G) (hn : I ≠ ∅) (hv : value a f I x ≠ 0) :
    ∃ i ∈ I, f (I.erase i) x ≠ 0 ∨ f (I.erase i) (x * a i) ≠ 0 := by
  rw [value, ite_eq_right hn, boundary] at hv
  obtain ⟨i, hi, h⟩ := exists_ne_zero_of_sum_ne_zero hv
  exact ⟨i, hi, or_iff_not_imp_left.mpr fun h₁ h₂ => h (by rw [not_not.mp h₁, h₂, zero_add])⟩

private theorem parity_spec (g : G)
    (h : ∀ I : Finset (Fin n), I.card ≤ d → ∀ x, least a c I x ≠ least a c I (x * g))
    (I : Finset (Fin n)) (x : G) :
    (parity a c g I x + parity a c g I (x * g) = value a (parity a c g) I x) ∧
    (parity a c g I x ≠ 0 → least a c I x + I.card < d) := by
  induction I using Finset.strongInductionOn generalizing x with
  | _ I ih =>
    have he := value_mul a g (parity a c g) I x (fun J hj y => (ih J hj y).1)
    have bound (y : G) (hy : value a (parity a c g) I y ≠ 0) (hn : I ≠ ∅) :
        least a c I y + I.card ≤ d := by
      obtain ⟨i, hi, hi'⟩ := lower_face a _ I y hn hy
      have step := card_erase_add_one hi
      rcases hi' with h₁ | h₂
      · have := (ih _ (erase_ssubset hi) y).2 h₁
        have := antitone_least a c (erase_subset i I) y
        omega
      · have := (ih _ (erase_ssubset hi) (y * a i)).2 h₂
        have hm := antitone_least a c (erase_subset i I) (y * a i)
        rw [least_mul a c hG hi] at hm
        omega
    rw [parity_eq, parity_eq a c g I (x * g), repeat_mul hG, he]
    by_cases hv : value a (parity a c g) I x = 0
    · simp [hv]
    have hd : I.card ≤ d := by
      by_cases hn : I = ∅
      · simp [hn]
      · exact le_trans (Nat.le_add_left _ _) (bound x hv hn)
    rcases lt_or_gt_of_ne (h I hd x) with hl | hl
    · rw [ite_eq_left hl, ite_eq_right (not_lt_of_ge hl.le), add_zero]
      refine ⟨rfl, fun _ => ?_⟩
      by_cases hn : I = ∅
      · simpa [hn] using least_lt a c I x
      · have hb := bound (x * g) (he.symm ▸ hv : value a (parity a c g) I (x * g) ≠ 0) hn
        omega
    · simp [hl, not_lt_of_ge hl.le]

omit hG in
private theorem path (I : Finset (Fin n)) :
    ∃ t : Fin n → G, ∀ F : G → ZMod 2,
      ∑ i ∈ I, (F (t i) + F (t i * a i)) = F 1 + F (∏ i ∈ I, a i) := by
  induction I using Finset.induction_on with
  | empty => exact ⟨fun _ => 1, fun F => by simp [CharTwo.add_self_eq_zero]⟩
  | @insert i I hi ih =>
    obtain ⟨t, ht⟩ := ih
    refine ⟨Function.update t i (∏ j ∈ I, a j), fun F => ?_⟩
    rw [sum_insert hi, Function.update_self, prod_insert hi]
    have he (j) (hj : j ∈ I) : Function.update t i (∏ k ∈ I, a k) j = t j :=
      Function.update_of_ne (ne_of_mem_of_not_mem hj hi) _ _
    rw [sum_congr (s₂ := I) (g := fun j => F (t j) + F (t j * a j)) rfl
      (fun j hj => by rw [he j hj]), ht, mul_comm _ (a i), add_comm, add_assoc, ← add_assoc
        (F (∏ j ∈ I, a j)), CharTwo.add_self_eq_zero, zero_add]

omit hG in
private theorem reindex (f : Finset (Fin n) → G → ZMod 2)
    (hf : ∀ I x i, i ∈ I → f I (x * a i) = f I x) (t : Fin n → G) :
    ∑ I, boundary a f I (∏ j ∈ I, t j) =
      ∑ L, ∑ i, (f L ((∏ j ∈ L, t j) * t i) + f L ((∏ j ∈ L, t j) * t i * a i)) := by
  let P (I : Finset (Fin n)) (i : Fin n) :=
    f (I.erase i) (∏ j ∈ I, t j) + f (I.erase i) ((∏ j ∈ I, t j) * a i)
  let Q (L : Finset (Fin n)) (i : Fin n) :=
    f L ((∏ j ∈ L, t j) * t i) + f L ((∏ j ∈ L, t j) * t i * a i)
  let R := (univ ×ˢ univ).filter fun p : Finset (Fin n) × Fin n => p.2 ∈ p.1
  have h (p : Finset (Fin n) × Fin n) : p ∈ R ↔ p.1 ∈ univ ∧ p.2 ∈ p.1 := by simp [R]
  let S := (univ ×ˢ univ).filter fun p : Finset (Fin n) × Fin n => p.2 ∉ p.1
  have k (p : Finset (Fin n) × Fin n) : p ∈ S ↔ p.1 ∈ univ ∧ p.2 ∈ univ \ p.1 := by
    simp [S]
  calc
    _ = ∑ p ∈ R, P p.1 p.2 := (sum_finset_product' R univ id h (f := P)).symm
    _ = ∑ p ∈ S, Q p.1 p.2 := by
      refine sum_bij' (fun p _ => (p.1.erase p.2, p.2))
        (fun p _ => (insert p.2 p.1, p.2)) ?_ ?_ ?_ ?_ ?_
      · simp [S]
      · simp [R]
      · rintro ⟨I, i⟩ hi
        simp only [insert_erase ((h _).mp hi).2]
      · rintro ⟨L, i⟩ hi
        simp only [erase_insert (mem_sdiff.mp ((k _).mp hi).2).2]
      · rintro ⟨I, i⟩ hi
        simp only [P, Q, prod_erase_mul I t ((h _).mp hi).2]
    _ = ∑ L, ∑ i ∈ univ \ L, Q L i :=
      sum_finset_product' S univ (fun L => univ \ L) k
    _ = _ := by
      apply sum_congr rfl
      intro L _
      apply sum_subset sdiff_subset
      intro i hi hni
      have hm : i ∈ L := by simpa [hi] using hni
      dsimp only [Q]
      rw [hf _ _ _ hm, CharTwo.add_self_eq_zero]

omit hG in
private theorem contradiction_of_parity (f : Finset (Fin n) → G → ZMod 2)
    (hf : ∀ I x i, i ∈ I → f I (x * a i) = f I x)
    (hg : ∀ I x, f I x + f I (x * ∏ j, a j) = value a f I x) : False := by
  obtain ⟨t, ht⟩ := path a univ
  have he : ∑ I, boundary a f I (∏ j ∈ I, t j) = ∑ I, value a f I (∏ j ∈ I, t j) := by
    rw [reindex a f hf t]
    apply sum_congr rfl
    intro L _
    have h := ht (fun z => f L ((∏ j ∈ L, t j) * z))
    simpa only [← mul_assoc, mul_one, hg] using h
  have hv (I : Finset (Fin n)) (x : G) :
      value a f I x = (if I = ∅ then 1 else 0) + boundary a f I x := by
    by_cases h : I = ∅ <;> simp [h, value, boundary]
  simp only [hv, sum_add_distrib, sum_ite_eq', mem_univ, ite_true] at he
  exact one_ne_zero (add_right_cancel ((zero_add _).trans he).symm)

omit hG in
/-- In a Boolean group, some two equally colored elements differ by the full product
of the given list times a subproduct of length at most the number of colors. -/
public theorem color {G : Type} [CommGroup G] (hG : ∀ x : G, x * x = 1)
    {n d : ℕ} (a : Fin n → G) (c : G → Fin d) :
    ∃ (x y : G) (J : Finset (Fin n)), c x = c y ∧ J.card ≤ d ∧
      y = x * (∏ j, a j) * ∏ j ∈ J, a j := by
  let g := ∏ i, a i
  by_contra hn
  have h (I : Finset (Fin n)) (hI : I.card ≤ d) (x : G) :
      least a c I x ≠ least a c I (x * g) := by
    intro he
    obtain ⟨J, hJ, hj⟩ := least_spec a c I x
    obtain ⟨K, hK, hk⟩ := least_spec a c I (x * g)
    obtain ⟨L, hL, hl⟩ := combine a hG hJ hK
    apply hn
    refine ⟨_, _, L, Fin.ext (hj.trans (he.trans hk.symm)), (card_le_card hL).trans hI, ?_⟩
    rw [← hl, mul_right_comm x _ g, ← mul_assoc, repeat_mul hG]
  exact contradiction_of_parity a (parity a c g)
    (fun I x _ hi => parity_mul a c hG g I x hi)
    (fun I x => (parity_spec a c hG g h I x).1)

end TopologyByExample.OpenProblems.Solutions.TbeOp0463

end _Consolidated_007

-- Source: TbeOp0465/Space.lean
section _Consolidated_008

/-!
# The space of iterated double fans

This file builds the underlying space of a variant of Pestov's example of a topological
transformation group with no nontrivial equivariant compactification (V. G. Pestov, *A
topological transformation group without non-trivial equivariant compactifications*, Adv. Math.
311 (2017), arXiv:1601.03084; full text read).

Pestov starts from a two-point space and, countably many times, attaches a Megrelishvili double
fan to every ordered pair of distinct points. We build the union of all stages at once as an
inductive type `Pt`: the two base points, and for all points `x y` and every edge `n : ℕ` the
points `fan x y n p` of the `n`-th edge of the double fan joining `x` to `y`, where `p : Pos` is
one of

* `Pos.tip`: the common endpoint of the two halves of the edge;
* `Pos.mark s k`: the `k`-th marked point on the half of side `s` (side `false` is the half
  starting at `x`, side `true` the half starting at `y`), at distance `2⁻¹ ^ (k + 1)` from the
  base point of that side;
* `Pos.slot s k j` (`j : ℤ`): the points strictly between the marked point `mark s k` and the next
  marked point outwards (`mark s (k - 1)`, or the tip when `k = 0`). As `j → -∞` they converge to
  `mark s k`, and as `j → +∞` to the outer one.

We allow fans for every ordered pair, including `x = y`; this does no harm. Pestov's rational
intervals between consecutive marked points are replaced by `ℤ`-indexed chains: the argument only
uses order-preserving shifts of these chains.

The topology is given by a tree ultrametric rather than Pestov's path pseudometrics. Every point
other than the root `base false` has a parent `par` and a positive weight `wt`; the distance
between two points is the largest weight in the symmetric difference of their sets of ancestors
`anc`. This is an ultrametric (`dist_le_max`), so `Pt` is a metric space; a point is at distance
`wt q` from its parent (`dist_par`), and a small ball around `p` consists of descendants of `p`
reached through points of small weight (`mem_anc_of_dist_lt`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open scoped symmDiff NNReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0465

/-- Positions on one edge of a double fan. -/
inductive Pos
  /-- The common endpoint of the two halves of the edge. -/
  | tip
  /-- The `k`-th marked point on the half of side `s`. -/
  | mark (s : Bool) (k : ℕ)
  /-- The `j`-th point between `mark s k` and the next marked point outwards. -/
  | slot (s : Bool) (k : ℕ) (j : ℤ)
  deriving DecidableEq

/-- The points of the space: two base points and the points of all iterated double fans. -/
inductive Pt
  /-- The two base points. -/
  | base (b : Bool)
  /-- The point at position `p` of the `n`-th edge of the double fan joining `x` to `y`. -/
  | fan (x y : Pt) (n : ℕ) (p : Pos)
  deriving DecidableEq

namespace Pt

/-- The base point of side `s` of the double fan joining `x` to `y`. -/
def side (s : Bool) (x y : Pt) : Pt := cond s y x

/-- The marked point (or tip) next outwards from `mark s k`. -/
def outerPos (s : Bool) : ℕ → Pos
  | 0 => .tip
  | k + 1 => .mark s k

/-- The parent of a point in the tree defining the metric. -/
def par : Pt → Pt
  | .base _ => .base false
  | .fan x _ _ .tip => x
  | .fan x y _ (.mark s _) => side s x y
  | .fan x y n (.slot s k j) => if j ≤ 0 then .fan x y n (.mark s k) else .fan x y n (outerPos s k)

/-- The weight of a point: its distance to its parent. -/
noncomputable def wt : Pt → ℝ≥0
  | .base _ => 1
  | .fan _ _ _ .tip => 1
  | .fan _ _ _ (.mark _ k) => 2⁻¹ ^ (k + 1)
  | .fan _ _ _ (.slot _ k j) => 2⁻¹ ^ (k + 2) * 2⁻¹ ^ j.natAbs

theorem wt_pos (q : Pt) : 0 < wt q := by
  cases q with
  | base b => simp [wt]
  | fan x y n p => cases p <;> simp [wt]

/-- Ancestor sets of marks and tips, given the ancestor sets `ax`, `ay` of `x` and `y`. -/
def ancMT (x y : Pt) (n : ℕ) (ax ay : Finset Pt) : Pos → Finset Pt
  | .tip => insert (.fan x y n .tip) ax
  | .mark s k => insert (.fan x y n (.mark s k)) (cond s ay ax)
  | .slot _ _ _ => ∅

/-- Ancestor sets of fan points, given the ancestor sets `ax`, `ay` of `x` and `y`. -/
def ancAt (x y : Pt) (n : ℕ) (ax ay : Finset Pt) : Pos → Finset Pt
  | .slot s k j => insert (.fan x y n (.slot s k j))
      (ancMT x y n ax ay (if j ≤ 0 then .mark s k else outerPos s k))
  | p => ancMT x y n ax ay p

/-- The set of ancestors of a point (including the point itself). -/
def anc : Pt → Finset Pt
  | .base b => if b then {.base true, .base false} else {.base false}
  | .fan x y n p => ancAt x y n (anc x) (anc y) p

/-- A rank that decreases along `par`. -/
def rank : Pt → ℕ
  | .base b => if b then 1 else 0
  | .fan x y _ p => 2 * (max (rank x) (rank y) + 1) +
      (match p with
        | .slot _ _ _ => 1
        | _ => 0)

theorem rank_par_lt {q : Pt} (hq : q ≠ .base false) : rank (par q) < rank q := by
  cases q with
  | base b => cases b <;> simp_all [par, rank]
  | fan x y n p =>
    cases p with
    | tip => simp only [par, rank]; omega
    | mark s k => cases s <;> simp only [par, rank, side, cond] <;> omega
    | slot s k j =>
      simp only [par]
      split_ifs
      · simp only [rank]; omega
      · cases k <;> simp only [outerPos, rank] <;> omega

theorem anc_eq {q : Pt} (hq : q ≠ .base false) : anc q = insert q (anc (par q)) := by
  cases q with
  | base b => cases b <;> simp [anc, par]
  | fan x y n p =>
    cases p with
    | tip => rfl
    | mark s k => cases s <;> rfl
    | slot s k j =>
      simp only [anc, ancAt, par]
      split_ifs
      · rfl
      · cases k <;> rfl

/-- Induction along the parent map. -/
theorem par_induction {P : Pt → Prop} (h0 : P (.base false))
    (hs : ∀ q, q ≠ .base false → P (par q) → P q) (q : Pt) : P q := by
  induction h : rank q using Nat.strong_induction_on generalizing q with
  | _ m ih =>
    by_cases hq : q = .base false
    · exact hq ▸ h0
    · exact hs q hq (ih _ (h ▸ rank_par_lt hq) _ rfl)

theorem mem_anc_self (q : Pt) : q ∈ anc q := by
  by_cases hq : q = .base false
  · subst hq; simp [anc]
  · rw [anc_eq hq]; exact Finset.mem_insert_self _ _

theorem root_mem_anc (q : Pt) : Pt.base false ∈ anc q := by
  induction q using par_induction with
  | h0 => exact mem_anc_self _
  | hs q hq ih => rw [anc_eq hq]; exact Finset.mem_insert_of_mem ih

theorem eq_or_rank_lt_of_mem_anc {r q : Pt} (h : r ∈ anc q) : r = q ∨ rank r < rank q := by
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at h
    exact Or.inl h
  | hs q hq ih =>
    rw [anc_eq hq, Finset.mem_insert] at h
    rcases h with h | h
    · exact Or.inl h
    · rcases ih h with h' | h'
      · exact Or.inr (h' ▸ rank_par_lt hq)
      · exact Or.inr (h'.trans (rank_par_lt hq))

theorem not_mem_anc_par {q : Pt} (hq : q ≠ .base false) : q ∉ anc (par q) := by
  intro h
  rcases eq_or_rank_lt_of_mem_anc h with h' | h'
  · have := rank_par_lt hq; have := congrArg rank h'; omega
  · have := rank_par_lt hq; omega

theorem anc_subset_of_mem {p q : Pt} (h : p ∈ anc q) : anc p ⊆ anc q := by
  induction q using par_induction with
  | h0 =>
    simp only [anc, Bool.false_eq_true, ↓reduceIte, Finset.mem_singleton] at h
    subst h; exact le_rfl
  | hs q hq ih =>
    rw [anc_eq hq, Finset.mem_insert] at h
    rcases h with h | h
    · subst h; exact le_rfl
    · rw [anc_eq hq]; exact (ih h).trans (Finset.subset_insert _ _)

/-- The tree ultrametric: the largest weight in the symmetric difference of ancestor sets. -/
noncomputable def D (p q : Pt) : ℝ≥0 := (anc p ∆ anc q).sup wt

theorem D_comm (p q : Pt) : D p q = D q p := by simp only [D, symmDiff_comm]

theorem D_le_max (p q r : Pt) : D p r ≤ max (D p q) (D q r) := by
  unfold D
  rw [← Finset.sup_union]
  exact Finset.sup_mono (symmDiff_triangle (anc p) (anc q) (anc r))

theorem eq_of_D_eq_zero {p q : Pt} (h : D p q = 0) : p = q := by
  have hempty : anc p ∆ anc q = ∅ := by
    by_contra hne
    obtain ⟨r, hr⟩ := Finset.ne_empty_iff_nonempty.1 hne
    have : wt r ≤ D p q := Finset.le_sup (f := wt) hr
    rw [h] at this
    exact (wt_pos r).not_ge this
  have heq : anc p = anc q := symmDiff_eq_bot.1 hempty
  have h1 : p ∈ anc q := heq ▸ mem_anc_self p
  have h2 : q ∈ anc p := heq ▸ mem_anc_self q
  rcases eq_or_rank_lt_of_mem_anc h1 with h1 | h1
  · exact h1
  rcases eq_or_rank_lt_of_mem_anc h2 with h2 | h2
  · exact h2.symm
  · omega

noncomputable instance : MetricSpace Pt where
  dist p q := D p q
  dist_self p := by simp [D]
  dist_comm p q := by rw [D_comm]
  dist_triangle p q r := by
    have := D_le_max p q r
    have h : (D p r : ℝ) ≤ max (D p q : ℝ) (D q r : ℝ) := by exact_mod_cast this
    exact h.trans (max_le_add_of_nonneg (D p q).property (D q r).property)
  eq_of_dist_eq_zero h := eq_of_D_eq_zero (by exact_mod_cast h)

theorem dist_eq (p q : Pt) : dist p q = D p q := rfl

/-- The ultrametric inequality. -/
theorem dist_le_max (p q r : Pt) : dist p r ≤ max (dist p q) (dist q r) := by
  simp only [dist_eq]; exact_mod_cast D_le_max p q r

theorem dist_par {q : Pt} (hq : q ≠ .base false) : dist q (par q) = wt q := by
  rw [dist_eq, D, anc_eq hq]
  have hn := not_mem_anc_par hq
  have : insert q (anc (par q)) ∆ anc (par q) = {q} := by
    ext r
    simp only [Finset.mem_symmDiff, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · rcases h1 with h1 | h1
        · exact h1
        · exact absurd h1 h2
      · exact absurd (Or.inr h1) h2
    · rintro rfl; exact Or.inl ⟨Or.inl rfl, hn⟩
  rw [this, Finset.sup_singleton]

/-- In a ball of radius `η ≤ wt p` around `p`, every point is a descendant of `p` reached through
points of weight less than `η`. -/
theorem mem_anc_of_dist_lt {p q : Pt} {η : ℝ} (h : dist q p < η) (hη : η ≤ wt p) :
    p ∈ anc q ∧ ∀ r ∈ anc q, r ∉ anc p → (wt r : ℝ) < η := by
  have key : ∀ r ∈ anc q ∆ anc p, (wt r : ℝ) < η := by
    intro r hr
    have : wt r ≤ D q p := Finset.le_sup (f := wt) hr
    exact lt_of_le_of_lt (by exact_mod_cast this) h
  refine ⟨?_, fun r hr hr' => key r (Finset.mem_symmDiff.2 (Or.inl ⟨hr, hr'⟩))⟩
  by_contra hp
  have := key p (Finset.mem_symmDiff.2 (Or.inr ⟨mem_anc_self p, hp⟩))
  exact (lt_irrefl _ (lt_of_lt_of_le this hη))

/-- Two children of the same parent are at distance at most the larger weight. -/
theorem dist_le_of_par_eq {q r : Pt} (hq : q ≠ .base false) (hr : r ≠ .base false)
    (h : par q = par r) : dist q r ≤ max (wt q : ℝ) (wt r) := by
  calc dist q r ≤ max (dist q (par q)) (dist (par q) r) := dist_le_max _ _ _
    _ = max (wt q : ℝ) (wt r) := by
      rw [dist_par hq, h, dist_comm, dist_par hr]

end Pt

end TopologyByExample.OpenProblems.Solutions.TbeOp0465

end
end _Consolidated_008

-- Source: TbeOp0532/Markers.lean
section _Consolidated_009

/-!
# Isolated points in a first-countable compact space

The outer copy of the interval in its Alexandroff duplicate supplies a family of clopen
singletons indexed by the countable ordinals.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers

/-- The isolated copy of the interval in its Alexandroff duplicate supplies the markers. -/
theorem exists_markers : ∃ (D : Type) (_ : TopologicalSpace D),
    CompactSpace D ∧ T2Space D ∧ FirstCountableTopology D ∧
      ∃ m : OmegaOne → D, Function.Injective m ∧ ∀ a, IsClopen ({m a} : Set D) := by
  have hcard : #OmegaOne ≤ #unitInterval := by
    rw [mk_unitInterval]
    change #(ω₁ : Ordinal.{0}).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  obtain ⟨e : OmegaOne ↪ unitInterval⟩ := hcard
  refine ⟨AlexandroffDuplicate unitInterval, inferInstance, inferInstance, inferInstance,
    inferInstance, fun a ↦ AlexandroffDuplicate.outer (e a), ?_, ?_⟩
  · exact fun _ _ h ↦ e.injective (AlexandroffDuplicate.outer_inj.mp h)
  · exact fun a ↦ AlexandroffDuplicate.isClopen_singleton_outer (e a)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Markers

end
end _Consolidated_009

-- Source: TbeOp0532/Tower.lean
section _Consolidated_010

/-!
# Eventually extending rows of finite words

For each countable ordinal α, form a sequence of finite words ending in α. Every earlier row is
eventually a prefix of the α-row. At each coordinate take a common extension for the largest
compatible initial segment of an enumeration of the predecessors, then append α.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter TopologyByExample
open scoped Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower

/-- A finite list of countable ordinals. -/
abbrev Word := List OmegaOne
/-- A sequence of words, one at each finite stage. -/
abbrev Row := ℕ → Word

/-- An initial segment of rows admits a common word at this coordinate. -/
def Compat (s : ℕ → Row) (k n : ℕ) : Prop := ∃ w : Word, ∀ j ≤ k, s j n <+: w

/-- The first row extends itself. -/
theorem compat_zero (s : ℕ → Row) (n : ℕ) : Compat s 0 n := by
  refine ⟨s 0 n, ?_⟩
  rintro j hj
  simp [Nat.eq_zero_of_le_zero hj]

/-- Choose the extension of the longest compatible initial segment tested at this coordinate. -/
noncomputable def diag (s : ℕ → Row) (n : ℕ) : Word := by
  classical
  let k := Nat.findGreatest (fun j ↦ Compat s j n) n
  exact (Nat.findGreatest_spec (P := fun j ↦ Compat s j n) (Nat.zero_le n) (compat_zero s n)).choose

/-- The chosen diagonal word extends every earlier row in the compatible segment. -/
theorem diag_spec (s : ℕ → Row) (j n : ℕ) (hjn : j ≤ n) (h : Compat s j n) :
    s j n <+: diag s n := by
  classical
  exact (Nat.findGreatest_spec (P := fun k ↦ Compat s k n) (Nat.zero_le n)
    (compat_zero s n)).choose_spec _ (Nat.le_findGreatest hjn h)

/-- Enumerate the predecessors of a nonzero countable ordinal. -/
noncomputable def enumerate (a : OmegaOne) [Nonempty (Iio a)] : ℕ → Iio a := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose

/-- Every predecessor occurs in the enumeration. -/
theorem enumerate_surjective (a : OmegaOne) [Nonempty (Iio a)] :
    Function.Surjective (enumerate a) := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact (exists_surjective_nat (Iio a)).choose_spec

/-- Take a diagonal extension of the earlier rows and append the current marker. -/
noncomputable def step (a : OmegaOne) (prev : (b : OmegaOne) → b < a → Row) : Row := by
  classical
  exact fun n ↦ (if h : Nonempty (Iio a) then
    diag (fun j ↦ prev (@enumerate a h j).val (@enumerate a h j).property) n else []) ++ [a]

/-- The rows constructed by well-founded recursion on the countable ordinals. -/
noncomputable def row : OmegaOne → Row := wellFounded_lt.fix step

/-- The recursion equation for a row. -/
theorem row_eq (a : OmegaOne) : row a = step a (fun b _ ↦ row b) :=
  wellFounded_lt.fix_eq _ _

/-- The ordinal indexing a row occurs in each of its words. -/
theorem mem_row (a : OmegaOne) (n : ℕ) : a ∈ row a n := by
  rw [row_eq]
  simp [step]

/-- Earlier rows eventually give prefixes of every later row. -/
theorem eventually_prefix (b : OmegaOne) : ∀ a < b, ∀ᶠ n in atTop, row a n <+: row b n := by
  classical
  induction b using (wellFounded_lt (α := OmegaOne)).induction with
  | h b ih =>
    intro a ab
    let : Nonempty (Iio b) := ⟨⟨a, ab⟩⟩
    obtain ⟨j,hj⟩ := enumerate_surjective b ⟨a,ab⟩
    let s (j : ℕ) := row (enumerate b j).val
    let L := (Finset.range (j+1)).image (fun i ↦ enumerate b i)
    have hn : L.Nonempty := ⟨enumerate b j, Finset.mem_image.mpr
      ⟨j,Finset.mem_range.mpr (Nat.lt_succ_self j),rfl⟩⟩
    let top := L.max' hn
    have hit (i : Fin (j+1)) : ∀ᶠ n in atTop, s i n <+: row top.val n := by
      have hi : enumerate b i ≤ top := Finset.le_max' L _
        (Finset.mem_image.mpr ⟨(i : ℕ),Finset.mem_range.mpr i.isLt,rfl⟩)
      rcases hi.lt_or_eq with h|h
      · exact ih top.val top.property _ h
      · exact Filter.Eventually.of_forall (fun _ ↦ by simp [s,h])
    filter_upwards [eventually_ge_atTop j, (Filter.eventually_all).mpr hit] with n jn h
    have ok : Compat s j n := ⟨row top.val n,fun i hi ↦ h ⟨i,Nat.lt_succ_of_le hi⟩⟩
    have hh := (diag_spec s j n jn ok).trans (List.prefix_append _ [b])
    change row (enumerate b j).val n <+: _ at hh
    rw [hj] at hh
    conv_rhs => rw [row_eq b]
    simpa [step, show Nonempty (Iio b) from inferInstance, s] using hh

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Tower

end
end _Consolidated_010

-- Source: TbeOp0635/CantorBendixson.lean
section _Consolidated_011

/-!
# Cantor–Bendixson levels of compact scattered sets

For a set `S` of a topological space we define the ordinal-indexed Cantor–Bendixson levels
`cbLevel S α`: the level `α` consists of the points of `S` that are accumulation points of every
earlier level. The *top level* `cbTop S` is the last nonempty level. For a nonempty compact
scattered set in a Hausdorff space the top level is a nonempty finite subset of `S`; moreover the
height and the top level are monotone in `S` in the sense needed by Avilés and Krupski's
Lemma 2.4 (the set `Z(F)` of their paper).

## References

* A. Avilés and M. Krupski, *Every Lindelöf scattered subspace of a Σ-product of real lines is
  σ-compact*, Topology Appl. 363 (2025) 109234 (arXiv:2411.10035), Section 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0635

universe u

variable {K : Type u} [TopologicalSpace K]

/-- A set is *scattered* if each of its nonempty subsets has a point isolated in it. -/
def IsScatteredSet (X : Set K) : Prop :=
  ∀ s ⊆ X, s.Nonempty → ∃ x ∈ s, ∃ O : Set K, IsOpen O ∧ O ∩ s = {x}

/-- Subsets of scattered sets are scattered. -/
theorem IsScatteredSet.mono {X Y : Set K} (hX : IsScatteredSet X) (hYX : Y ⊆ X) :
    IsScatteredSet Y :=
  fun s hs hne ↦ hX s (hs.trans hYX) hne

/-- The Cantor–Bendixson levels of a set `S`: `cbLevel S α` is the set of points of `S` which
are accumulation points of `cbLevel S β` for every `β < α`. -/
def cbLevel (S : Set K) (α : Ordinal.{u}) : Set K :=
  S ∩ ⋂ β : Iio α, derivedSet (cbLevel S β)
termination_by α
decreasing_by exact β.property

/-- The defining equation of `cbLevel`. -/
theorem cbLevel_eq (S : Set K) (α : Ordinal.{u}) :
    cbLevel S α = S ∩ ⋂ β : Iio α, derivedSet (cbLevel S β) := by
  rw [cbLevel]

/-- The Cantor–Bendixson height of `S`: the least `α` with `cbLevel S (α + 1)` empty. -/
def cbHeight (S : Set K) : Ordinal.{u} :=
  sInf {α | cbLevel S (Order.succ α) = ∅}

/-- The top Cantor–Bendixson level of `S` (the set `Z(S)` of Avilés and Krupski). -/
def cbTop (S : Set K) : Set K :=
  cbLevel S (cbHeight S)

/-- Every Cantor–Bendixson level of `S` is contained in `S`. -/
theorem cbLevel_subset (S : Set K) (α : Ordinal.{u}) : cbLevel S α ⊆ S := by
  rw [cbLevel_eq]
  exact inter_subset_left

/-- The Cantor–Bendixson levels decrease. -/
theorem cbLevel_antitone (S : Set K) {α β : Ordinal.{u}} (hβα : β ≤ α) :
    cbLevel S α ⊆ cbLevel S β := by
  intro x hx
  rw [cbLevel_eq] at hx ⊢
  refine ⟨hx.1, mem_iInter.2 fun γ ↦ ?_⟩
  exact mem_iInter.1 hx.2 ⟨γ.val, lt_of_lt_of_le γ.property hβα⟩

/-- The successor level consists of accumulation points of the previous level. -/
theorem cbLevel_succ_subset_derivedSet (S : Set K) (α : Ordinal.{u}) :
    cbLevel S (Order.succ α) ⊆ derivedSet (cbLevel S α) := by
  intro x hx
  rw [cbLevel_eq] at hx
  exact mem_iInter.1 hx.2 ⟨α, Order.lt_succ α⟩

/-- A point of a level which accumulates at that level lies in the next level. -/
theorem mem_cbLevel_succ {S : Set K} {α : Ordinal.{u}} {x : K} (hx : x ∈ cbLevel S α)
    (hd : x ∈ derivedSet (cbLevel S α)) : x ∈ cbLevel S (Order.succ α) := by
  rw [cbLevel_eq]
  refine ⟨cbLevel_subset S α hx, mem_iInter.2 fun γ ↦ ?_⟩
  have hγ : γ.val ≤ α := Order.lt_succ_iff.1 γ.property
  exact derivedSet_mono _ _ (cbLevel_antitone S hγ) hd

/-- The Cantor–Bendixson levels are monotone in the set. -/
theorem cbLevel_mono {S T : Set K} (hST : S ⊆ T) (α : Ordinal.{u}) :
    cbLevel S α ⊆ cbLevel T α := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro x hx
    rw [cbLevel_eq] at hx ⊢
    refine ⟨hST hx.1, mem_iInter.2 fun β ↦ ?_⟩
    exact derivedSet_mono _ _ (ih β.val β.property) (mem_iInter.1 hx.2 β)

/-- In a `T1` space the levels of a closed set are closed. -/
theorem isClosed_cbLevel [T1Space K] {S : Set K} (hS : IsClosed S) (α : Ordinal.{u}) :
    IsClosed (cbLevel S α) := by
  rw [cbLevel_eq]
  exact hS.inter (isClosed_iInter fun _ ↦ isClosed_derivedSet _)

/-- In a Hausdorff space the levels of a compact set are compact. -/
theorem isCompact_cbLevel [T2Space K] {S : Set K} (hS : IsCompact S) (α : Ordinal.{u}) :
    IsCompact (cbLevel S α) :=
  hS.of_isClosed_subset (isClosed_cbLevel hS.isClosed α) (cbLevel_subset S α)

/-- The levels of a scattered set eventually become empty. -/
theorem exists_cbLevel_succ_eq_empty {S : Set K} (hsc : IsScatteredSet S) :
    ∃ α : Ordinal.{u}, cbLevel S (Order.succ α) = ∅ := by
  have hni := not_injective_of_ordinal (cbLevel S)
  have key : ∀ a b : Ordinal.{u}, a < b → cbLevel S a = cbLevel S b →
      cbLevel S (Order.succ a) = ∅ := by
    intro a b hab heq
    have hsucc : cbLevel S (Order.succ a) = cbLevel S a := by
      refine (cbLevel_antitone S (Order.le_succ a)).antisymm ?_
      rw [heq]
      exact cbLevel_antitone S (Order.succ_le_of_lt hab)
    rw [hsucc]
    by_contra hne
    obtain ⟨x, hx, O, hO, hOx⟩ :=
      hsc _ (cbLevel_subset S a) (ne_empty_iff_nonempty.1 hne)
    have hacc := cbLevel_succ_subset_derivedSet S a (hsucc ▸ hx)
    obtain ⟨y, hy, hyx⟩ := accPt_iff_nhds.1 hacc O (hO.mem_nhds (hOx.ge rfl).1)
    exact hyx (hOx.le hy)
  by_contra h
  apply hni
  intro a b hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact h ⟨a, key a b hlt hab⟩
  · exact h ⟨b, key b a hlt hab.symm⟩

/-- For a scattered set, the level after the height is empty. -/
theorem cbLevel_succ_cbHeight {S : Set K} (hsc : IsScatteredSet S) :
    cbLevel S (Order.succ (cbHeight S)) = ∅ :=
  csInf_mem (s := {α | cbLevel S (Order.succ α) = ∅}) (exists_cbLevel_succ_eq_empty hsc)

/-- The top level lies in the set. -/
theorem cbTop_subset (S : Set K) : cbTop S ⊆ S := by
  exact cbLevel_subset S _

/-- The top level of a compact scattered set is finite. -/
theorem cbTop_finite [T2Space K] {S : Set K} (hS : IsCompact S) (hsc : IsScatteredSet S) :
    (cbTop S).Finite := by
  have hZ : IsCompact (cbTop S) := isCompact_cbLevel hS _
  refine hZ.finite ⟨discreteTopology_of_noAccPts fun x hx hacc ↦ ?_⟩
  have := mem_cbLevel_succ hx hacc
  rw [cbLevel_succ_cbHeight hsc] at this
  exact this

/-- The top level of a nonempty compact set is nonempty. -/
theorem cbTop_nonempty [T2Space K] {S : Set K} (hS : IsCompact S) (hne : S.Nonempty) :
    (cbTop S).Nonempty := by
  by_contra hZ
  rw [not_nonempty_iff_eq_empty] at hZ
  have hsucc : ∀ β : Iio (cbHeight S), (cbLevel S (Order.succ β.val)).Nonempty := by
    intro β
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact (csInf_le' h).not_gt (mem_Iio.1 β.property)
  let t : Option (Iio (cbHeight S)) → Set K := fun i ↦
    i.elim S fun β ↦ cbLevel S (Order.succ β.val)
  have htd : Directed (· ⊇ ·) t := by
    intro i j
    rcases i with _ | β <;> rcases j with _ | γ
    · exact ⟨none, le_rfl, le_rfl⟩
    · exact ⟨some γ, cbLevel_subset S _, le_rfl⟩
    · exact ⟨some β, le_rfl, cbLevel_subset S _⟩
    · rcases le_total β γ with h | h
      · exact ⟨some γ, cbLevel_antitone S (Order.succ_le_succ (Subtype.mono_coe _ h)), le_rfl⟩
      · exact ⟨some β, le_rfl, cbLevel_antitone S (Order.succ_le_succ (Subtype.mono_coe _ h))⟩
  have htn : ∀ i, (t i).Nonempty := by
    rintro (_ | β)
    · exact hne
    · exact hsucc β
  have htc : ∀ i, IsCompact (t i) := by
    rintro (_ | β)
    · exact hS
    · exact isCompact_cbLevel hS _
  have htcl : ∀ i, IsClosed (t i) := fun i ↦ (htc i).isClosed
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t htd htn htc htcl
  rw [mem_iInter] at hx
  have hmem : x ∈ cbTop S := by
    rw [cbTop, cbLevel_eq]
    exact ⟨hx none, mem_iInter.2 fun β ↦ cbLevel_succ_subset_derivedSet S β.val (hx (some β))⟩
  rw [hZ] at hmem
  exact hmem

/-- The height is monotone (the larger set scattered). -/
theorem cbHeight_mono {S T : Set K} (hST : S ⊆ T) (hTsc : IsScatteredSet T) :
    cbHeight S ≤ cbHeight T := by
  apply csInf_le'
  change cbLevel S (Order.succ (cbHeight T)) = ∅
  exact eq_empty_of_subset (cbLevel_mono hST _) (cbLevel_succ_cbHeight hTsc)

/-- For sets of equal height the top level is monotone. -/
theorem cbTop_mono {S T : Set K} (hST : S ⊆ T) (h : cbHeight S = cbHeight T) :
    cbTop S ⊆ cbTop T := by
  unfold cbTop
  rw [h]
  exact cbLevel_mono hST _

end TopologyByExample.OpenProblems.Solutions.TbeOp0635

end
end _Consolidated_011

-- Source: TbeOp0646/Graph.lean
section _Consolidated_012

/-!
# An infinite family of pairwise nonembeddable finite graphs

Join consecutive integers along the horizontal axis by three arcs, adding a fourth
arc at both ends of the chain. Every vertex is the root of a triod. At every other
point the horizontal projection is locally injective. Thus embeddings preserve
vertices. By the intermediate value theorem they also preserve adjacency and cannot
decrease the number of parallel arcs between adjacent vertices. Both ends must then
be used and the length of the chain is determined.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace Topology
open scoped unitInterval
noncomputable section

namespace TopologyByExample.OpenProblems.Op0646.Chain

private def width (n i : ℕ) : ℕ := if i = 0 ∨ i = n + 2 then 4 else 3

private theorem three_le (n i : ℕ) : 3 ≤ width n i := by
  unfold width
  split <;> decide

private def vertex (i : ℕ) : ℝ × ℝ := (i, 0)

private def arc (i k : ℕ) (t : I) : ℝ × ℝ :=
  (i + t.val, k * (t.val * (1 - t.val)))

private theorem arc_zero (i k : ℕ) : arc i k 0 = vertex i := by simp [arc, vertex]

private theorem arc_one (i k : ℕ) : arc i k 1 = vertex (i + 1) := by simp [arc, vertex]

private theorem continuous_arc (i k : ℕ) : Continuous (arc i k) :=
  (continuous_const.add continuous_subtypeVal).prodMk
    (continuous_const.mul (continuous_subtypeVal.mul (continuous_const.sub continuous_subtypeVal)))

private theorem arc_eq {i k l : ℕ} {t u : I} (ht : t ∈ Ioo (0 : I) 1)
    (h : arc i k t = arc i l u) : k = l := by
  have htu : t = u := Subtype.ext (add_left_cancel (congrArg Prod.fst h : (i : ℝ) + t.val =
    (i : ℝ) + u.val))
  subst u
  have hpos := mul_pos (unitInterval.coe_pos.mpr ht.1)
    (sub_pos.mpr (unitInterval.coe_lt_one.mpr ht.2))
  exact Nat.cast_injective (R := ℝ) (mul_right_cancel₀ hpos.ne' (congrArg Prod.snd h))

private def block (n i : ℕ) : Set (ℝ × ℝ) := ⋃ k : Fin (width n i), range (arc i k)

private theorem left_mem (n i : ℕ) : vertex i ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 0, arc_zero ..⟩

private theorem right_mem (n i : ℕ) : vertex (i + 1) ∈ block n i :=
  mem_iUnion.mpr ⟨⟨0, by have := three_le n i; omega⟩, 1, arc_one ..⟩

/-- The chain of length `n + 3` realized in the plane. -/
def graph (n : ℕ) : Set (ℝ × ℝ) := ⋃ i : Fin (n + 3), block n i

private theorem vertex_mem {n i : ℕ} (hi : i ≤ n + 3) : vertex i ∈ graph n := by
  rcases hi.eq_or_lt with rfl | h
  · exact mem_iUnion.mpr ⟨⟨n + 2, by omega⟩, right_mem n (n + 2)⟩
  · exact mem_iUnion.mpr ⟨⟨i, h⟩, left_mem n i⟩

private theorem arc_mem {n i k : ℕ} (hi : i < n + 3) (hk : k < width n i) (t : I) :
    arc i k t ∈ graph n :=
  mem_iUnion.mpr ⟨⟨i, hi⟩, mem_iUnion.mpr ⟨⟨k, hk⟩, t, rfl⟩⟩

private theorem mem_graph {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n) :
    ∃ (i : Fin (n + 3)) (k : Fin (width n i)) (t : I), arc i k t = p := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨k, hk⟩ := mem_iUnion.mp hi
  exact ⟨i, k, hk⟩

instance (n : ℕ) : CompactSpace (graph n) :=
  isCompact_iff_compactSpace.mp (isCompact_iUnion fun _ ↦
    isCompact_iUnion fun _ ↦ isCompact_range (continuous_arc ..))

instance (n : ℕ) : ConnectedSpace (graph n) := by
  refine isConnected_iff_connectedSpace.mp ⟨⟨vertex 0, vertex_mem (by omega)⟩, ?_⟩
  apply IsPreconnected.iUnion_of_chain
  · intro i
    exact isPreconnected_iUnion ⟨vertex i, mem_iInter.mpr fun _ ↦ ⟨0, arc_zero ..⟩⟩
      fun _ ↦ isPreconnected_range (continuous_arc ..)
  · intro i
    induction i using Fin.lastCases with
    | last =>
      rw [Fin.orderSucc_last]
      exact ⟨_, left_mem .., left_mem ..⟩
    | cast j =>
      rw [Fin.orderSucc_castSucc]
      exact ⟨_, right_mem .., left_mem ..⟩

instance (n : ℕ) : Nontrivial (graph n) := by
  refine ⟨⟨⟨vertex 0, vertex_mem (by omega)⟩, ⟨vertex 1, vertex_mem (by omega)⟩, fun h ↦ ?_⟩⟩
  have : vertex 0 = vertex 1 := congrArg Subtype.val h
  simp [vertex] at this

private theorem small_interval {U : Set I} (hU : U ∈ 𝓝 (0 : I)) :
    ∃ b : I, b ∈ Ioo (0 : I) 1 ∧ Icc 0 b ⊆ U := by
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨b, hb, hb'⟩ := exists_between (lt_min hε zero_lt_one)
  obtain ⟨hbε, hb1⟩ := lt_min_iff.mp hb'
  refine ⟨⟨b, hb.le, hb1.le⟩, ⟨hb, hb1⟩, fun t ht ↦ h ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, (show ((0 : I) : ℝ) = 0 from rfl),
    sub_zero, abs_of_nonneg t.prop.1]
  exact lt_of_le_of_lt ht.2 hbε

/-- A triod in the plane cannot have locally one-to-one horizontal projection at its root. -/
private theorem triod {G U : Set (ℝ × ℝ)} {p : ℝ × ℝ} (hU : IsOpen U) (hp : p ∈ U)
    (q : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (q k)) (hg : ∀ k t, q k t ∈ G)
    (hz : ∀ k, q k 0 = p) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, q k t ≠ p)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, q k t = q l u → k = l) :
    ¬ InjOn Prod.fst (G ∩ U) := by
  intro h
  choose b hb hu using fun k ↦ small_interval ((hc k).continuousAt.preimage_mem_nhds
    (hU.mem_nhds (show q k 0 ∈ U by rwa [hz])))
  let a (k : Fin 3) := (q k (b k)).1
  have hne (k) : a k ≠ p.1 := by
    apply mt (h (x₁ := q k (b k)) (x₂ := p)
      ⟨hg .., hu k (right_mem_Icc.mpr (hb k).1.le)⟩ ⟨hz k ▸ hg k 0, hp⟩)
    exact hn k _ (hb k)
  have cross (k : Fin 3) {r : ℝ} (hr : r ≠ p.1)
      (hbetween : p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) :
      ∃ t ∈ Ioo (0 : I) 1, q k t ∈ U ∧ (q k t).1 = r := by
    have hc' : Continuous (Prod.fst ∘ q k) := continuous_fst.comp (hc k)
    have he : r ∈ (Prod.fst ∘ q k) '' Icc 0 (b k) := by
      rcases hbetween with h1 | h2
      · apply intermediate_value_Icc (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h1
      · apply intermediate_value_Icc' (hb k).1.le hc'.continuousOn
        simpa only [mem_Icc, comp_apply, hz, a] using h2
    obtain ⟨t, ht, he⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne ht.1 fun h0 ↦ hr ?_, ht.2.trans_lt (hb k).2⟩, hu k ht, he⟩
    rw [← he, ← h0, comp_apply, hz]
  obtain ⟨k, l, hkl, he⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ decide (a i < p.1)) (by simp)
  have hex : ∃ r : ℝ, r ≠ p.1 ∧
      (p.1 ≤ r ∧ r ≤ a k ∨ a k ≤ r ∧ r ≤ p.1) ∧
      (p.1 ≤ r ∧ r ≤ a l ∨ a l ≤ r ∧ r ≤ p.1) := by
    have he' : a k < p.1 ↔ a l < p.1 := by simpa using he
    rcases (hne k).lt_or_gt with hlt | hgt
    · have hm := max_lt hlt (he'.mp hlt)
      exact ⟨_, hm.ne, .inr ⟨le_max_left .., hm.le⟩, .inr ⟨le_max_right .., hm.le⟩⟩
    · have hm := lt_min hgt ((hne l).lt_or_gt.resolve_left (mt he'.mpr hgt.not_gt))
      exact ⟨_, hm.ne', .inl ⟨hm.le, min_le_left ..⟩, .inl ⟨hm.le, min_le_right ..⟩⟩
  obtain ⟨r, hr, hk, hl⟩ := hex
  obtain ⟨t, ht, htU, hte⟩ := cross k hr hk
  obtain ⟨u, hu', huU, hue⟩ := cross l hr hl
  exact hkl (hd k l t ht u hu' (h ⟨hg .., htU⟩ ⟨hg .., huU⟩ (hte.trans hue.symm)))

private theorem same_index {i j : ℕ} {t : ℝ} {u : I} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : (i : ℝ) + t = j + u.val) : i = j := by
  have hi : i < j + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.1, u.prop.2]
  have hj : j < i + 1 := by
    rw [← Nat.cast_lt (α := ℝ), Nat.cast_add_one]
    linarith [ht.2, u.prop.1]
  omega

private theorem local_projection {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ graph n)
    (hn : ¬ ∃ i ≤ n + 3, p = vertex i) :
    ∃ U : Set (ℝ × ℝ), IsOpen U ∧ p ∈ U ∧ InjOn Prod.fst (graph n ∩ U) := by
  classical
  obtain ⟨i, k, t, ht⟩ := mem_graph hp
  have hit : t ∈ Ioo (0 : I) 1 := by
    refine ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h ↦ ?_⟩
    · exact hn ⟨i, i.isLt.le, by rw [← ht, ← h, arc_zero]⟩
    · exact hn ⟨i + 1, i.isLt, by rw [← ht, h, arc_one]⟩
  let W (j l : ℕ) := if p ∈ range (arc j l) then univ else (range (arc j l))ᶜ
  let U := ⋂ j : Fin (n + 3), ⋂ l : Fin (width n j), W j l
  have hW (j l : ℕ) : IsOpen (W j l) := by
    unfold W
    split
    · exact isOpen_univ
    · exact (isCompact_range (continuous_arc ..)).isClosed.isOpen_compl
  have hsub : graph n ∩ U ⊆ range (arc i k) := by
    intro q hq
    obtain ⟨j, l, v, hv⟩ := mem_graph hq.1
    have hp' : p ∈ range (arc j l) := by
      by_contra h
      have hw := mem_iInter.mp (mem_iInter.mp hq.2 j) l
      rw [show W j l = (range (arc j l))ᶜ from ite_eq_right h] at hw
      exact hw ⟨v, hv⟩
    obtain ⟨u, hu⟩ := hp'
    have he := ht.trans hu.symm
    have hij : i = j := Fin.ext (same_index ⟨unitInterval.coe_pos.mpr hit.1,
      unitInterval.coe_lt_one.mpr hit.2⟩ (congrArg Prod.fst he))
    subst j
    have hkl : k = l := Fin.ext (arc_eq hit he)
    subst l
    exact ⟨v, hv⟩
  refine ⟨U, isOpen_iInter_of_finite fun _ ↦ isOpen_iInter_of_finite fun _ ↦ hW ..,
    mem_iInter.mpr fun j ↦ mem_iInter.mpr fun l ↦ ?_, InjOn.mono hsub ?_⟩
  · unfold W
    split
    · exact mem_univ _
    · assumption
  · rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact congrArg (arc i k) (Subtype.ext (add_left_cancel
      (show (i.val : ℝ) + u.val = i.val + v.val from he)))

variable {n m : ℕ} {f : ℝ × ℝ → ℝ × ℝ}

private theorem vertex_of_triod (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {z : ℝ × ℝ}
    (p : Fin 3 → I → ℝ × ℝ) (hc : ∀ k, Continuous (p k)) (hg : ∀ k t, p k t ∈ graph n)
    (hz : ∀ k, p k 0 = z) (hn : ∀ k, ∀ t ∈ Ioo (0 : I) 1, p k t ≠ z)
    (hd : ∀ k l, ∀ t ∈ Ioo (0 : I) 1, ∀ u ∈ Ioo (0 : I) 1, p k t = p l u → k = l) :
    ∃ j ≤ m + 3, f z = vertex j := by
  have hzg : z ∈ graph n := hz 0 ▸ hg 0 0
  by_contra h
  obtain ⟨U, hU, hu, hπ⟩ := local_projection (ht hzg) h
  refine triod hU hu (fun k ↦ f ∘ p k) (fun k ↦ hf.comp_continuous (hc k) (hg k))
    (fun k t ↦ ht (hg k t)) (fun k ↦ congrArg f (hz k))
    (fun k t ht' he ↦ hn k t ht' (hi (hg ..) hzg he))
    (fun k l t h1 u h2 he ↦ hd k l t h1 u h2 (hi (hg ..) (hg ..) he)) hπ

private theorem vertex_image (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) (i : ℕ) (hle : i ≤ n + 3) :
    ∃ j ≤ m + 3, f (vertex i) = vertex j := by
  rcases hle.lt_or_eq with h | rfl
  · refine vertex_of_triod hf ht hi (fun k ↦ arc i k) (fun _ ↦ continuous_arc ..)
      (fun k t ↦ arc_mem h (k.isLt.trans_le (three_le ..)) t) (fun _ ↦ arc_zero ..)
      (fun k t ht' h0 ↦ ?_) (fun k l t h1 u _ he ↦ Fin.ext (arc_eq h1 he))
    have he : (i : ℝ) + t.val = i := congrArg Prod.fst h0
    linarith [unitInterval.coe_pos.mpr ht'.1]
  · have hσ (t : I) (h : t ∈ Ioo (0 : I) 1) : σ t ∈ Ioo (0 : I) 1 := by
      exact ⟨unitInterval.coe_pos.mp (sub_pos.mpr (unitInterval.coe_lt_one.mpr h.2)),
        unitInterval.coe_lt_one.mp (sub_lt_self _ (unitInterval.coe_pos.mpr h.1))⟩
    refine vertex_of_triod hf ht hi (fun k ↦ arc (n + 2) k ∘ σ)
      (fun _ ↦ (continuous_arc ..).comp unitInterval.continuous_symm)
      (fun k t ↦ arc_mem (by omega) (k.isLt.trans_le (three_le ..)) _)
      (fun k ↦ by rw [comp_apply, unitInterval.symm_zero, arc_one]) (fun k t ht' h0 ↦ ?_)
      (fun k l t h1 u _ he ↦ Fin.ext (arc_eq (hσ t h1) he))
    have he : ((n + 2 : ℕ) : ℝ) + (σ t).val = ((n + 3 : ℕ) : ℝ) := congrArg Prod.fst h0
    rw [Nat.cast_add_one (n + 2)] at he
    linarith [unitInterval.coe_lt_one.mpr (hσ t ht').2]

/-- Every first coordinate strictly between the image endpoints must accommodate
one distinct crossing per parallel arc. -/
private theorem crossing (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {r : ℝ}
    (hr : (f (vertex i)).1 < r ∧ r < (f (vertex (i + 1))).1 ∨
      (f (vertex (i + 1))).1 < r ∧ r < (f (vertex i)).1) :
    ∃ g : Fin (width n i) → ℝ × ℝ, (∀ k, g k ∈ graph m ∧ (g k).1 = r) ∧ Injective g := by
  have hit (k : Fin (width n i)) :
      ∃ t ∈ Ioo (0 : I) 1, (f (arc i k t)).1 = r := by
    have hc : Continuous (Prod.fst ∘ f ∘ arc i k) :=
      continuous_fst.comp (hf.comp_continuous (continuous_arc ..) (arc_mem h k.isLt))
    have he : r ∈ range (Prod.fst ∘ f ∘ arc i k) := by
      rcases hr with h₁ | h₂
      · apply intermediate_value_univ 0 1 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₁.1.le, h₁.2.le⟩
      · apply intermediate_value_univ 1 0 hc
        simp only [comp_apply, arc_zero, arc_one, mem_Icc]
        exact ⟨h₂.1.le, h₂.2.le⟩
    obtain ⟨t, ht⟩ := he
    refine ⟨t, ⟨lt_of_le_of_ne (show 0 ≤ t from t.prop.1) fun h0 ↦ ?_,
      lt_of_le_of_ne (show t ≤ 1 from t.prop.2) fun h1 ↦ ?_⟩, ht⟩
    · rw [← h0, comp_apply, comp_apply, arc_zero] at ht
      rcases hr with h | h
      · exact h.1.ne ht
      · exact h.2.ne' ht
    · rw [h1, comp_apply, comp_apply, arc_one] at ht
      rcases hr with h | h
      · exact h.2.ne' ht
      · exact h.1.ne ht
  choose t ht' he using hit
  refine ⟨fun k ↦ f (arc i k (t k)), fun k ↦ ⟨ht (arc_mem h k.isLt _), he k⟩, ?_⟩
  intro k l hkl
  exact Fin.ext (arc_eq (ht' k) (hi (arc_mem h k.isLt _) (arc_mem h l.isLt _) hkl))

private theorem integer_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ} (he : p.1 = j) :
    p = vertex j := by
  obtain ⟨i, k, t, rfl⟩ := mem_graph hp
  change (i.val : ℝ) + t.val = j at he
  have hlo : i.val ≤ j := by
    rw [← Nat.cast_le (α := ℝ)]
    linarith [t.prop.1]
  have hhi : j ≤ i.val + 1 := by
    rw [← Nat.cast_le (α := ℝ), Nat.cast_add_one]
    linarith [t.prop.2]
  refine Prod.ext he ?_
  rcases (show j = i.val ∨ j = i.val + 1 by omega) with rfl | rfl
  · have hz : t.val = 0 := by linarith
    simp [arc, vertex, hz]
  · rw [Nat.cast_add_one] at he
    have ho : t.val = 1 := by linarith
    simp [arc, vertex, ho]

private theorem half_fiber {p : ℝ × ℝ} (hp : p ∈ graph m) {j : ℕ}
    (he : p.1 = (j : ℝ) + 1 / 2) :
    ∃ k : Fin (width m j), p.2 = (k.val : ℝ) * (1 / 2 * (1 - 1 / 2)) := by
  obtain ⟨⟨i, hi⟩, k, t, rfl⟩ := mem_graph hp
  change (i : ℝ) + t.val = (j : ℝ) + 1 / 2 at he
  obtain rfl : j = i := same_index (by norm_num : (1 / 2 : ℝ) ∈ Ioo 0 1) he.symm
  have hh : t.val = 1 / 2 := add_left_cancel he
  exact ⟨k, by simp only [arc, hh]⟩

private theorem consecutive (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) {i : ℕ} (h : i < n + 3) {a b : ℕ}
    (ha : f (vertex i) = vertex a) (hb : f (vertex (i + 1)) = vertex b) :
    (a + 1 = b ∨ b + 1 = a) ∧ width n i ≤ width m (min a b) := by
  have hne : a ≠ b := by
    intro he
    have eq := hi (vertex_mem h.le) (vertex_mem h) (ha.trans ((congrArg vertex he).trans hb.symm))
    have : (i : ℝ) = ((i + 1 : ℕ) : ℝ) := congrArg Prod.fst eq
    rw [Nat.cast_add_one] at this
    linarith
  have hadj : a + 1 = b ∨ b + 1 = a := by
    by_contra hd
    let j := min a b + 1
    have hmid : a < j ∧ j < b ∨ b < j ∧ j < a := by unfold j; omega
    obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := j) (by
      rw [ha, hb]
      simpa only [vertex, Nat.cast_lt] using hmid)
    have hconst (k) := integer_fiber (hg k).1 (hg k).2
    have h3 := three_le n i
    have he : (⟨0, by omega⟩ : Fin (width n i)) = ⟨1, by omega⟩ :=
      hginj ((hconst _).trans (hconst _).symm)
    simp at he
  refine ⟨hadj, ?_⟩
  obtain ⟨g, hg, hginj⟩ := crossing hf ht hi h (r := ((min a b : ℕ) : ℝ) + 1 / 2) (by
    rw [ha, hb]
    simp only [vertex]
    rcases hadj with rfl | rfl
    · rw [min_eq_left (Nat.le_succ _), Nat.cast_add_one]
      left
      constructor <;> linarith
    · rw [min_eq_right (Nat.le_succ _), Nat.cast_add_one]
      right
      constructor <;> linarith)
  choose k hk using fun l ↦ half_fiber (hg l).1 (hg l).2
  have hki : Injective k := by
    intro x y he
    apply hginj
    exact Prod.ext ((hg x).2.trans (hg y).2.symm) (by rw [hk x, hk y, he])
  simpa using Fintype.card_le_of_injective k hki

private theorem equal_length (c : ℕ → ℕ) (hb : ∀ i ≤ n + 3, c i ≤ m + 3)
    (hi : InjOn c (Iic (n + 3)))
    (ha : ∀ i < n + 3, (c i + 1 = c (i + 1) ∨ c (i + 1) + 1 = c i) ∧
      width n i ≤ width m (min (c i) (c (i + 1)))) : n = m := by
  have hnm : n ≤ m := by
    let d : Fin (n + 4) → Fin (m + 4) := fun i ↦ ⟨c i, Nat.lt_succ_of_le (hb i
      (Nat.le_of_lt_succ i.isLt))⟩
    have hd : Injective d := fun i j h ↦ Fin.ext (hi (Nat.le_of_lt_succ i.isLt)
      (Nat.le_of_lt_succ j.isLt) (congrArg Fin.val h))
    have h := Fintype.card_le_of_injective d hd
    simp only [Fintype.card_fin] at h
    omega
  have end_hit (i : ℕ) (he : i = 0 ∨ i = n + 2) :
      ∃ j, (j = i ∨ j = i + 1) ∧ (c j = 0 ∨ c j = m + 3) := by
    obtain ⟨hadj, hw⟩ := ha i (by omega)
    have h : min (c i) (c (i + 1)) = 0 ∨ min (c i) (c (i + 1)) = m + 2 := by
      by_contra hn
      simp only [width, ite_eq_left he, ite_eq_right hn] at hw
      omega
    by_cases h₁ : c i = 0 ∨ c i = m + 3
    · exact ⟨i, .inl rfl, h₁⟩
    · exact ⟨i + 1, .inr rfl, by omega⟩
  have span (i j : ℕ) (h : i ≤ j) (hj : j ≤ n + 3) :
      c i + i ≤ c j + j ∧ c j + i ≤ c i + j := by
    induction j, h using Nat.le_induction with
    | base => exact ⟨le_rfl, le_rfl⟩
    | succ j h ih =>
      have := ih (by omega)
      have := (ha j (by omega)).1
      omega
  obtain ⟨a, ha', ha₀⟩ := end_hit 0 (.inl rfl)
  obtain ⟨b, hb', hb₀⟩ := end_hit (n + 2) (.inr rfl)
  have hne : c a ≠ c b := fun h ↦ (show a ≠ b by omega)
    (hi (show a ≤ n + 3 by omega) (show b ≤ n + 3 by omega) h)
  have := span a b (by omega) (by omega)
  omega

private theorem equal_of_mapsTo (hf : ContinuousOn f (graph n)) (ht : MapsTo f (graph n) (graph m))
    (hi : InjOn f (graph n)) : n = m := by
  choose! c hb hc using vertex_image hf ht hi
  refine equal_length c hb ?_ fun i h ↦ consecutive hf ht hi h (hc i h.le) (hc _ h)
  intro i (h : i ≤ n + 3) j (h' : j ≤ n + 3) he
  have eq := hi (vertex_mem h) (vertex_mem h')
    ((hc i h).trans ((congrArg vertex he).trans (hc j h').symm))
  exact Nat.cast_injective (R := ℝ) (congrArg Prod.fst eq)

/-- These connected compacta form an antichain under topological embedding. -/
theorem antichain (n m : ℕ) (g : graph n → graph m) (hc : Continuous g) (hi : Injective g) :
    n = m := by
  let f : ℝ × ℝ → ℝ × ℝ := extend Subtype.val (Subtype.val ∘ g) id
  have he (x : graph n) : f x = (g x).val :=
    Subtype.val_injective.extend_apply (Subtype.val ∘ g) id x
  apply equal_of_mapsTo (f := f)
  · rw [continuousOn_iff_continuous_domRestrict,
      show (graph n).domRestrict f = Subtype.val ∘ g from funext he]
    exact continuous_subtypeVal.comp hc
  · exact fun x hx ↦ (he ⟨x, hx⟩).symm ▸ (g ⟨x, hx⟩).property
  · intro x hx y hy h
    have he' := (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
    exact congrArg Subtype.val (hi (Subtype.ext he'))

end TopologyByExample.OpenProblems.Op0646.Chain

end
end
end _Consolidated_012

-- Source: TbeOp0688/LindelofLimits.lean
section _Consolidated_013

/-!
# Joint ultrafilter limits over an interval and a Lindelöf space

For every map `f` from the reals to a Lindelöf space there is an ultrafilter on `ℝ`, containing
no singleton and converging in the usual topology to a point of `[0, 1]`, along which `f`
converges. It is obtained by refining the cocountable filter on `[0, 1]`, which is closed under
countable intersections. This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-- A map from the reals to a Lindelöf space converges along a free ultrafilter which
also converges in the usual topology of the real line. -/
theorem exists_joint_limit {Y : Type} [TopologicalSpace Y] [LindelofSpace Y] (f : ℝ → Y) :
    ∃ (F : Ultrafilter ℝ) (a : ℝ) (y : Y), (F : Filter ℝ) ≤ 𝓝 a ∧
      Tendsto f F (𝓝 y) ∧ ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ) := by
  let K := Icc (0 : ℝ) 1
  let L := (cocountable : Filter ℝ) ⊓ 𝓟 K
  have : NeBot L := by
    apply frequently_mem_iff_neBot.mp
    intro h
    have hc := mem_cocountable.mp (show Kᶜ ∈ cocountable from h)
    have hc' : K.Countable := by simpa using hc
    norm_num [K] at hc'
  have : CountableInterFilter (cocountable : Filter ℝ) := by
    exact ⟨fun s hs h => mem_cocountable.mpr (by
      rw [compl_sInter, sUnion_image]
      exact hs.biUnion (fun t ht => mem_cocountable.mp (h t ht)))⟩
  obtain ⟨y, -, hy⟩ := isLindelof_univ (f := map f L) (by simp)
  obtain ⟨F, hF, hfy⟩ := mapClusterPt_iff_ultrafilter.mp (show MapClusterPt y L f from hy)
  obtain ⟨a, -, ha⟩ := isCompact_Icc.ultrafilter_le_nhds F (hF.trans inf_le_right :
    (F : Filter ℝ) ≤ 𝓟 K)
  exact ⟨F, a, y, ha, hfy, fun x => (hF.trans inf_le_left)
    (mem_cocountable.mpr (by simp))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

end
end _Consolidated_013

-- Source: TbeOp0688/OneSided.lean
section _Consolidated_014

/-!
# The two real orientations of a free ultrafilter on the Sorgenfrey line

If an ultrafilter on `ℝ` contains no singleton and converges in the usual topology to `a`, then
exactly one of `t` and `-t` converges in the Sorgenfrey line along it (to `a`, respectively
`-a`). This is a helper for TBE-OP-0688.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0688

private theorem lift_iff {F : Filter ℝ} [F.NeBot] (g : ℝ → ℝ) {a : ℝ}
    (ha : Tendsto g F (𝓝 a)) (b : SorgenfreyLine) :
    Tendsto (fun x => toReal.symm (g x)) F (𝓝 b) ↔
      toReal b = a ∧ ∀ᶠ x in F, a ≤ g x := by
  rw [nhds_eq_comap, tendsto_comap_iff]
  simp only [Function.comp_def, RingEquiv.apply_symm_apply, nhdsWithin, tendsto_inf,
    tendsto_principal, mem_Ici]
  constructor
  · rintro ⟨hb, hF⟩
    obtain rfl := tendsto_nhds_unique ha hb
    exact ⟨rfl, hF⟩
  · rintro ⟨he, hF⟩
    rw [he]
    exact ⟨ha, hF⟩

/-- Of the increasing and decreasing real parametrizations of the Sorgenfrey line,
exactly one converges along a free ultrafilter having a usual real limit. -/
theorem one_sided (F : Ultrafilter ℝ) (a : ℝ) (ha : (F : Filter ℝ) ≤ 𝓝 a)
    (hfree : ∀ x : ℝ, ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ)) :
    (Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 (toReal.symm a)) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 z)) ∨
    (Tendsto (fun x : ℝ => toReal.symm (-x)) F (𝓝 (toReal.symm (-a))) ∧
      ∀ z : SorgenfreyLine, ¬ Tendsto (fun x : ℝ => toReal.symm x) F (𝓝 z)) := by
  have h₁ : Tendsto (fun x : ℝ => x) F (𝓝 a) := tendsto_id'.mpr ha
  have h₂ : Tendsto (fun x : ℝ => -x) F (𝓝 (-a)) := h₁.neg
  have hn : ∀ᶠ x in (F : Filter ℝ), x ≠ a := hfree a
  rcases F.mem_or_compl_mem (Ici a) with hp | hm
  · refine .inl ⟨(lift_iff _ h₁ _).mpr ⟨by simp, hp⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₂ z).mp hz).2
    have hr : ∀ᶠ x in (F : Filter ℝ), a ≤ x := hp
    obtain ⟨x, hx, hx', hx''⟩ := (hn.and (hr.and hl)).exists
    exact hx (hx'.antisymm' (neg_le_neg_iff.mp hx''))
  · have hn' : ∀ᶠ x in (F : Filter ℝ), x < a := by
      filter_upwards [show (Ici a)ᶜ ∈ (F : Filter ℝ) from hm] with x hx
      exact lt_of_not_ge hx
    refine .inr ⟨(lift_iff _ h₂ _).mpr ⟨by simp, hn'.mono fun x hx => neg_le_neg hx.le⟩, ?_⟩
    intro z hz
    have hl := ((lift_iff _ h₁ z).mp hz).2
    obtain ⟨x, hx, hx'⟩ := (hn'.and hl).exists
    exact hx.not_ge hx'

end TopologyByExample.OpenProblems.Solutions.TbeOp0688

end
end _Consolidated_014

-- Source: TbeOp0793/Defs.lean
section _Consolidated_015

/-!
# P-sets and clopen separation

Shared notions for the formalization, in `TopologyByExample.OpenProblems.Solutions.TbeOp0793`,
of the separately continuous function of V. Mykhaylyuk and R. Pol on the product of a Baire
space and a compact space with no point of joint continuity.

P-sets are the library's `TopologyByExample.SpecialPoints.IsPSet` (the neighbourhood filter
`𝓝ˢ A` is closed under countable intersections). We record:

* `isPSet_iff`: `A` is a P-set if and only if every countable intersection of open sets
  containing `A` contains an open set containing `A`;
* `isPSet_empty`, `isPSet_union`, `isPSet_inter_isClopen`: closure properties used below;
* `HasFSep`: two disjoint countable unions of clopen sets are separated by a clopen set (a
  weak form of the `F`-space property, all that the construction uses).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.SpecialPoints

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0793

variable {Z : Type*} [TopologicalSpace Z]

/-- A set `A` is a P-set if and only if every countable intersection of open sets containing
`A` contains an open set containing `A`. -/
theorem isPSet_iff {A : Set Z} :
    IsPSet A ↔ ∀ G : ℕ → Set Z, (∀ n, IsOpen (G n)) → (∀ n, A ⊆ G n) →
      ∃ U, IsOpen U ∧ A ⊆ U ∧ U ⊆ ⋂ n, G n := by
  constructor
  · intro hA G hG hAG
    let : CountableInterFilter (𝓝ˢ A) := hA
    have hmem : (⋂ n, G n) ∈ 𝓝ˢ A :=
      countable_iInter_mem.2 fun n => (hG n).mem_nhdsSet.2 (hAG n)
    exact mem_nhdsSet_iff_exists.1 hmem
  · intro h
    refine ⟨fun S hS hSA => ?_⟩
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨f, rfl⟩ := hS.exists_eq_range hne
    have hO : ∀ n, ∃ O, IsOpen O ∧ A ⊆ O ∧ O ⊆ f n := fun n =>
      mem_nhdsSet_iff_exists.1 (hSA _ (mem_range_self n))
    choose O hOo hAO hOf using hO
    obtain ⟨U, hU, hAU, hUO⟩ := h O hOo hAO
    refine mem_nhdsSet_iff_exists.2 ⟨U, hU, hAU, fun x hx => ?_⟩
    rw [sInter_range]
    exact mem_iInter.2 fun n => hOf n (mem_iInter.1 (hUO hx) n)

/-- The empty set is a P-set. -/
theorem isPSet_empty : IsPSet (∅ : Set Z) :=
  isPSet_iff.2 fun _ _ _ => ⟨∅, isOpen_empty, subset_rfl, empty_subset _⟩

/-- The union of two P-sets is a P-set. -/
theorem isPSet_union {A B : Set Z} (hA : IsPSet A) (hB : IsPSet B) : IsPSet (A ∪ B) := by
  rw [isPSet_iff] at hA hB ⊢
  intro G hG hAB
  obtain ⟨U, hU, hAU, hUG⟩ := hA G hG fun n => subset_union_left.trans (hAB n)
  obtain ⟨V, hV, hBV, hVG⟩ := hB G hG fun n => subset_union_right.trans (hAB n)
  exact ⟨U ∪ V, hU.union hV, union_subset_union hAU hBV, union_subset hUG hVG⟩

/-- The intersection of a P-set with a clopen set is a P-set. -/
theorem isPSet_inter_isClopen {L C : Set Z} (hL : IsPSet L) (hC : IsClopen C) :
    IsPSet (L ∩ C) := by
  rw [isPSet_iff] at hL ⊢
  intro G hG hLG
  obtain ⟨U, hU, hLU, hUG⟩ := hL (fun n => G n ∪ Cᶜ)
    (fun n => (hG n).union hC.isClosed.isOpen_compl)
    (fun n x hx => by
      by_cases h : x ∈ C
      · exact Or.inl (hLG n ⟨hx, h⟩)
      · exact Or.inr h)
  refine ⟨U ∩ C, hU.inter hC.isOpen, fun x hx => ⟨hLU hx.1, hx.2⟩, fun x hx => ?_⟩
  refine mem_iInter.2 fun n => ?_
  rcases mem_iInter.1 (hUG hx.1) n with h | h
  · exact h
  · exact absurd hx.2 h

/-- A space has *clopen separation of countable clopen unions* if any two disjoint countable
unions of clopen sets are separated by a clopen set. -/
def HasFSep (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ U V : ℕ → Set Z, (∀ n, IsClopen (U n)) → (∀ n, IsClopen (V n)) →
    Disjoint (⋃ n, U n) (⋃ n, V n) →
    ∃ W, IsClopen W ∧ (⋃ n, U n) ⊆ W ∧ Disjoint W (⋃ n, V n)

end TopologyByExample.OpenProblems.Solutions.TbeOp0793

end
end _Consolidated_015

-- Source: TbeOp0801/Half.lean
section _Consolidated_016

/-!
# The complete metrizable vector space of half-summable real sequences

Use bounded partial sums to match the formulation of the absolute selector questions.
The compatible metric is the supremum of the partial sums for the difference.
No local convexity or normed space structure is used.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half

/-- Partial sums of the square roots of the absolute coordinates. -/
def mass (x : ℕ → ℝ) (m : ℕ) := ∑ i ∈ Finset.range m, Real.sqrt |x i|

theorem mass_add (x y : ℕ → ℝ) (m : ℕ) : mass (x + y) m ≤ mass x m + mass y m := by
  unfold mass
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [Pi.add_apply, Real.sqrt_le_left (by positivity)]
  have h := abs_add_le (x i) (y i)
  nlinarith [Real.sq_sqrt (abs_nonneg (x i)), Real.sq_sqrt (abs_nonneg (y i)),
    mul_nonneg (Real.sqrt_nonneg |x i|) (Real.sqrt_nonneg |y i|)]

theorem mass_smul (r : ℝ) (x : ℕ → ℝ) (m : ℕ) :
    mass (r • x) m = Real.sqrt |r| * mass x m := by
  simp only [mass, Pi.smul_apply, smul_eq_mul, abs_mul, Real.sqrt_mul (abs_nonneg r),
    Finset.mul_sum]

theorem mass_neg (x : ℕ → ℝ) (m : ℕ) : mass (-x) m = mass x m := by
  simp [mass]

/-- The underlying algebraic submodule of real sequences. -/
def sequences : Submodule ℝ (ℕ → ℝ) where
  carrier := {x | ∃ M, ∀ m, mass x m ≤ M}
  zero_mem' := ⟨0, by simp [mass]⟩
  add_mem' := by
    rintro x y ⟨M, hx⟩ ⟨N, hy⟩
    exact ⟨M + N, fun m => (mass_add x y m).trans (add_le_add (hx m) (hy m))⟩
  smul_mem' := by
    rintro r x ⟨M, hx⟩
    exact ⟨Real.sqrt |r| * M, fun m => by
      rw [mass_smul]
      exact mul_le_mul_of_nonneg_left (hx m) (Real.sqrt_nonneg _)⟩

/-- Half-summable sequences with their own metric topology. -/
def Space := ↥sequences

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup ↥sequences)
instance : Module ℝ Space := inferInstanceAs (Module ℝ ↥sequences)

/-- The sequence underlying a vector. -/
def coord (x : Space) : ℕ → ℝ := (x : ↥sequences).val

theorem coord_sub (x y : Space) : coord (x - y) = coord x - coord y := rfl

theorem coord_smul (r : ℝ) (x : Space) : coord (r • x) = r • coord x := rfl

/-- Supremum of the increasing partial sums. -/
def size (x : Space) := ⨆ m, mass (coord x) m

theorem mass_le_size (x : Space) (m : ℕ) : mass (coord x) m ≤ size x := by
  obtain ⟨M, hM⟩ := (x : ↥sequences).property
  apply le_ciSup _ m
  exact ⟨M, by rintro _ ⟨k, rfl⟩; exact hM k⟩

theorem sqrt_le_size (x : Space) (i : ℕ) : Real.sqrt |coord x i| ≤ size x :=
  (Finset.single_le_sum (f := fun j => Real.sqrt |coord x j|) (fun _ _ => Real.sqrt_nonneg _)
    (Finset.mem_range.mpr (Nat.lt_succ_self i))).trans (mass_le_size x (i + 1))

theorem size_add (x y : Space) : size (x + y) ≤ size x + size y :=
  ciSup_le fun m => (mass_add (coord x) (coord y) m).trans
    (add_le_add (mass_le_size x m) (mass_le_size y m))

theorem size_neg (x : Space) : size (-x) = size x := by
  exact congrArg iSup (funext (mass_neg (coord x)))

theorem size_smul (r : ℝ) (x : Space) : size (r • x) ≤ Real.sqrt |r| * size x := by
  apply ciSup_le
  intro m
  rw [coord_smul, mass_smul]
  exact mul_le_mul_of_nonneg_left (mass_le_size _ _) (Real.sqrt_nonneg _)

theorem size_zero : size 0 = 0 := by
  have hc : coord 0 = 0 := rfl
  simp [size, hc, mass]

instance : MetricSpace Space where
  dist x y := size (x - y)
  dist_self x := by rw [sub_self, size_zero]
  dist_comm x y := by rw [← size_neg, neg_sub]
  dist_triangle x y z := by
    simpa only [sub_add_sub_cancel] using size_add (x - y) (y - z)
  eq_of_dist_eq_zero := by
    intro x y h
    apply sub_eq_zero.mp
    apply Subtype.ext
    funext i
    have h' := sqrt_le_size (x - y) i
    rw [h, Real.sqrt_le_left le_rfl, zero_pow (by decide : 2 ≠ 0)] at h'
    exact abs_nonpos_iff.mp h'

theorem dist_def (x y : Space) : dist x y = size (x - y) := rfl

private theorem plus_bound (p q : Space × Space) :
    dist (p.1 + p.2) (q.1 + q.2) ≤ dist p.1 q.1 + dist p.2 q.2 := by
  rw [dist_def, add_sub_add_comm]
  exact size_add _ _

instance : IsTopologicalAddGroup Space where
  continuous_add := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => plus_bound q p)
    have hfst := tendsto_iff_dist_tendsto_zero.mp (continuous_fst.tendsto p)
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [add_zero] using hfst.add hsnd
  continuous_neg := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_iff_dist_tendsto_zero.mpr
    simpa only [id_eq, dist_def, neg_sub_neg, ← neg_sub _ x, size_neg] using
      (tendsto_iff_dist_tendsto_zero.mp (continuous_id.tendsto x))

private theorem scale_bound (p q : ℝ × Space) :
    dist (p.1 • p.2) (q.1 • q.2) ≤
      Real.sqrt |p.1| * dist p.2 q.2 + Real.sqrt |p.1 - q.1| * size q.2 := by
  apply (dist_triangle _ (p.1 • q.2) _).trans
  rw [dist_def, ← smul_sub, dist_def (p.1 • q.2), ← sub_smul]
  exact add_le_add (size_smul _ _) (size_smul _ _)

instance : ContinuousSMul ℝ Space where
  continuous_smul := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => scale_bound q p)
    have hfst := continuous_fst.tendsto p
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [sub_self, abs_zero, Real.sqrt_zero, zero_mul, mul_zero, add_zero] using
      (hfst.abs.sqrt.mul hsnd).add
        ((hfst.sub (tendsto_const_nhds (x := p.1))).abs.sqrt.mul
          (tendsto_const_nhds (x := size p.2)))

private theorem coord_cauchy {u : ℕ → Space} (hu : CauchySeq u) (i : ℕ) :
    CauchySeq fun n => coord (u n) i := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu (Real.sqrt ε) (Real.sqrt_pos.2 hε)
  refine ⟨N, fun j hj k hk => ?_⟩
  rw [Real.dist_eq, ← Real.sqrt_lt_sqrt_iff (abs_nonneg _)]
  exact (sqrt_le_size (u j - u k) i).trans_lt (hN j hj k hk)

instance : CompleteSpace Space := by
  apply Metric.complete_of_cauchySeq_tendsto
  intro u hu
  choose v hv using fun i => cauchySeq_tendsto_of_complete (coord_cauchy hu i)
  have h (ε : ℝ) (hε : 0 < ε) :
      ∃ N, ∀ j ≥ N, ∀ m, mass (coord (u j) - v) m ≤ ε := by
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    refine ⟨N, fun j hj m => ?_⟩
    have ht : Tendsto (fun k => mass (coord (u j) - coord (u k)) m)
        atTop (𝓝 (mass (coord (u j) - v) m)) := by
      unfold mass
      exact tendsto_finsetSum _ fun i _ =>
        ((tendsto_const_nhds (x := coord (u j) i)).sub (hv i)).abs.sqrt
    apply le_of_tendsto ht
    filter_upwards [eventually_ge_atTop N] with k hk
    exact (mass_le_size (u j - u k) m).trans (hN j hj k hk).le
  obtain ⟨N, hN⟩ := h 1 one_pos
  have hdiff : coord (u N) - v ∈ sequences := ⟨1, hN N le_rfl⟩
  have huN : coord (u N) ∈ sequences := (u N : ↥sequences).property
  have hv' : v ∈ sequences := by
    simpa only [sub_sub_cancel] using sequences.sub_mem huN hdiff
  let x : Space := (⟨v, hv'⟩ : ↥sequences)
  refine ⟨x, Metric.tendsto_nhds.mpr fun ε hε => ?_⟩
  obtain ⟨K, hK⟩ := h (ε / 2) (half_pos hε)
  filter_upwards [eventually_ge_atTop K] with j hj
  exact lt_of_le_of_lt (ciSup_le (hK j hj)) (half_lt_self hε)

/-- The topology used in the two questions about this sequence space. -/
abbrev statedTopology : TopologicalSpace Space := generateFrom
  {U : Set Space | ∃ x : Space, ∃ ε : ℝ, 0 < ε ∧
    U = {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r}}

private theorem ball_eq (x : Space) (ε : ℝ) : Metric.ball x ε =
    {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r} := by
  ext y
  rw [Metric.mem_ball, dist_comm]
  exact ⟨fun h => ⟨_, h, mass_le_size (x - y)⟩, fun ⟨_, hr, hm⟩ => (ciSup_le hm).trans_lt hr⟩

theorem statedTopology_eq : statedTopology = (inferInstance : TopologicalSpace Space) := by
  apply le_antisymm
  · intro V hV
    apply (@isOpen_iff_forall_mem_open Space statedTopology V).mpr
    intro x hx
    obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp hV x hx
    exact ⟨_, h, isOpen_generateFrom_of_mem ⟨x, ε, hε, ball_eq x ε⟩, Metric.mem_ball_self hε⟩
  · apply le_generateFrom
    rintro _ ⟨x, ε, _, rfl⟩
    rw [← ball_eq]
    exact Metric.isOpen_ball

theorem mass_atom (t : ℝ) (i m : ℕ) :
    mass (Pi.single i t) m ≤ Real.sqrt |t| := by
  simp only [mass, Pi.single_apply, apply_ite abs, abs_zero, apply_ite Real.sqrt, Real.sqrt_zero,
    Finset.sum_ite_eq', Finset.mem_range]
  split_ifs <;> first | exact le_rfl | exact Real.sqrt_nonneg _

/-- The sequence supported at one index. -/
def atom (t : ℝ) (i : ℕ) : Space :=
  (⟨Pi.single i t, Real.sqrt |t|, mass_atom t i⟩ : ↥sequences)

theorem atom_le (t : ℝ) (i : ℕ) : dist (atom t i) 0 ≤ Real.sqrt |t| := by
  rw [dist_def, sub_zero]
  exact ciSup_le (mass_atom t i)

private theorem coord_sum (f : ℕ → Space) (n : ℕ) :
    coord (∑ i ∈ Finset.range n, f i) = ∑ i ∈ Finset.range n, coord (f i) := by
  let h : Space →+ (ℕ → ℝ) := {
    toFun := coord
    map_zero' := rfl
    map_add' := fun _ _ => rfl }
  exact map_sum h f _

private theorem avg_far {n : ℕ} {c : ℝ} (hc : 0 ≤ c) (hs : (n : ℝ) * c = 1) :
    1 ≤ dist (∑ i ∈ Finset.range n, c • atom c i) 0 := by
  rw [dist_def, sub_zero]
  apply le_trans _ (mass_le_size _ n)
  rw [coord_sum]
  have h (j : ℕ) (hj : j ∈ Finset.range n) :
      Real.sqrt |(∑ i ∈ Finset.range n, coord (c • atom c i)) j| = c := by
    have hval : (∑ i ∈ Finset.range n, coord (c • atom c i)) j = c * c := by
      rw [Finset.sum_apply, Finset.sum_eq_single_of_mem j hj]
      · change c * (Pi.single j c : ℕ → ℝ) j = c * c
        rw [Pi.single_eq_same]
      · intro i _ hij
        change c * (Pi.single i c : ℕ → ℝ) j = 0
        rw [Pi.single_eq_of_ne hij.symm, mul_zero]
    rw [hval, abs_of_nonneg (mul_nonneg hc hc), Real.sqrt_mul_self hc]
  rw [mass, Finset.sum_congr rfl h, Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]

/-- No open convex zero neighborhood fits in the open unit ball. -/
theorem no_convex_nhds (V : Set Space) (hV : IsOpen V) (h0 : 0 ∈ V) (hc : Convex ℝ V) :
    ¬ V ⊆ Metric.ball 0 1 := by
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hV _ h0
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds (show 0 < ε ^ 2 by positivity))).exists
  let c := 1 / ((n : ℝ) + 1)
  have hp : 0 ≤ c := by unfold c; positivity
  have hs : ((n + 1 : ℕ) : ℝ) * c = 1 := by
    unfold c
    rw [Nat.cast_add, Nat.cast_one, mul_one_div_cancel (by positivity)]
  have ha (i : ℕ) : atom c i ∈ V := by
    apply hsub
    apply (atom_le c i).trans_lt
    rw [abs_of_nonneg hp, Real.sqrt_lt' hε]
    exact hn
  have hsum : ∑ _ ∈ Finset.range (n + 1), c = 1 := by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]
  intro hv
  have h := hv (hc.sum_mem (fun _ _ => hp) hsum (fun i _ => ha i))
  exact (avg_far hp hs).not_gt (Metric.mem_ball.mp h)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half

end
end
end _Consolidated_016

-- Source: TbeOp0801/Simplex.lean
section _Consolidated_017

/-!
# Face-preserving maps of a finite simplex

The fixed point theorem for the cube gives surjectivity by adding each coordinate's
deficit and renormalizing. This uses the face argument of Filippov's Example
(Comment. Math. Univ. Carolin. 45 (2004), pp. 735–736), also used for a product of
simplices in the solution to TBE-OP-0153.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.PolishSpaces
open scoped BigOperators
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

/-- Probability vectors on an arbitrary finite set. -/
def Delta (I : Type) [Fintype I] : Set (I → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1}

variable {I : Type} [Fintype I]

theorem coord_mem (x : Delta I) (i : I) : x.val i ∈ unitInterval := by
  refine ⟨x.property.1 i, ?_⟩
  rw [← x.property.2]
  exact Finset.single_le_sum (fun j _ => x.property.1 j) (Finset.mem_univ _)

instance : CompactSpace (Delta I) := by
  apply isCompact_iff_compactSpace.mp
  apply (isCompact_univ_pi fun _ => isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
  · have h : IsClosed {x : I → ℝ | ∀ i, 0 ≤ x i} := by
      simp only [ofPred_forall]
      exact isClosed_iInter fun i => isClosed_le continuous_const (continuous_apply i)
    exact h.inter (isClosed_eq (continuous_finsetSum _ fun i _ => continuous_apply i)
      continuous_const)
  · exact fun x hx => mem_univ_pi.mpr (coord_mem ⟨x, hx⟩)

private def normalize (w : I → ℝ) (hw : ∀ i, 0 ≤ w i) (hs : 1 ≤ ∑ i, w i) :
    Delta I :=
  ⟨fun i => w i / ∑ j, w j, fun i => div_nonneg (hw i) (zero_le_one.trans hs),
    by rw [← Finset.sum_div, div_self (zero_lt_one.trans_le hs).ne']⟩

private theorem continuous_normalize {A : Type} [TopologicalSpace A]
    (w : A → I → ℝ) (hw : ∀ a i, 0 ≤ w a i) (hs : ∀ a, 1 ≤ ∑ i, w a i)
    (hc : ∀ i, Continuous fun a => w a i) :
    Continuous fun a => normalize (w a) (hw a) (hs a) :=
  continuous_induced_rng.mpr (continuous_pi fun i =>
    (hc i).div (continuous_finsetSum _ fun j _ => hc j) fun a =>
      (zero_lt_one.trans_le (hs a)).ne')

private theorem simplex_fixed (b : Delta I) (g : Delta I → Delta I) (hg : Continuous g) :
    ∃ x, g x = x := by
  let c : Delta I → I → unitInterval := fun x i => ⟨x.val i, coord_mem x i⟩
  have hc : Continuous c := continuous_pi fun i =>
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  let w (p : I → unitInterval) (i : I) :=
    (p i : ℝ) + max 0 (1 - ∑ j, (p j : ℝ)) * b.val i
  have hw (p : I → unitInterval) (i : I) : 0 ≤ w p i :=
    add_nonneg (p i).property.1 (mul_nonneg (le_max_left _ _) (b.property.1 i))
  have hs (p : I → unitInterval) : 1 ≤ ∑ i, w p i := by
    dsimp [w]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, b.property.2, mul_one]
    exact sub_le_iff_le_add'.mp (le_max_right _ _)
  let r (p : I → unitInterval) := normalize (w p) (hw p) (hs p)
  have hr : Continuous r := by
    apply continuous_normalize
    intro i
    unfold w
    fun_prop
  have hrc (x : Delta I) : r (c x) = x := by
    have h : w (c x) = x.val := by
      funext i
      simp [w, c, x.property.2]
    apply Subtype.ext
    funext i
    change w (c x) i / (∑ j, w (c x) j) = x.val i
    rw [h, x.property.2, div_one]
  let e := Homeomorph.piCongrLeft (Y := fun _ => unitInterval) (Fintype.equivFin I)
  obtain ⟨p, hp⟩ := (fixedPointProperty_fin_unitInterval (Fintype.card I)).out
    (e ∘ c ∘ g ∘ r ∘ e.symm)
    (e.continuous.comp (hc.comp (hg.comp (hr.comp e.symm.continuous))))
  refine ⟨r (e.symm p), ?_⟩
  have h := congrArg (r ∘ e.symm) hp
  simpa only [Function.comp_apply, Homeomorph.symm_apply_apply, hrc] using h

/-- A simplex self-map taking each face into itself hits every prescribed point. -/
theorem hits_target (b : Delta I) (f : Delta I → Delta I) (hf : Continuous f)
    (hface : ∀ x : Delta I, ∀ i, x.val i = 0 → (f x).val i = 0) :
    ∃ x, f x = b := by
  let w (x : Delta I) (i : I) := max 0 (x.val i + b.val i - (f x).val i)
  have hw (x : Delta I) (i : I) : 0 ≤ w x i := le_max_left _ _
  have hs (x : Delta I) : 1 ≤ ∑ i, w x i := by
    calc
      1 = ∑ i, (x.val i + b.val i - (f x).val i) := by
        rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, x.property.2, b.property.2,
          (f x).property.2]
        norm_num
      _ ≤ _ := Finset.sum_le_sum fun _ _ => le_max_right _ _
  have hc : ∀ i, Continuous fun x => w x i := by
    intro i
    unfold w
    exact continuous_const.max ((((continuous_apply i).comp continuous_subtypeVal).add
      continuous_const).sub ((continuous_apply i).comp (continuous_subtypeVal.comp hf)))
  obtain ⟨x, hx⟩ := simplex_fixed b _ (continuous_normalize w hw hs hc)
  have hle (i : I) : (f x).val i ≤ b.val i := by
    by_cases hi : x.val i = 0
    · rw [hface x i hi]
      exact b.property.1 i
    have h : w x i / (∑ j, w x j) = x.val i := congrFun (congrArg Subtype.val hx) i
    have hxw : x.val i ≤ w x i := by
      rw [(div_eq_iff (zero_lt_one.trans_le (hs x)).ne').mp h]
      exact le_mul_of_one_le_right (x.property.1 i) (hs x)
    rcases le_max_iff.mp hxw with h₀ | h₁
    · exact (hi (le_antisymm h₀ (x.property.1 i))).elim
    · linarith
  refine ⟨x, Subtype.ext (funext fun i => ?_)⟩
  exact (Finset.sum_eq_sum_iff_of_le (fun j _ => hle j)).mp
    ((f x).property.2.trans b.property.2.symm) i (Finset.mem_univ _)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction

end
end
end _Consolidated_017

-- Source: TbeOp0831/Coloring.lean
section _Consolidated_018

/-!
# A rectangular coloring for the function space example

The argument uses the walks of A. Rinot, *Complicated colorings*, Math. Res. Lett.
21 (2014), 1367–1388, §3 (read in the author's preprint). Since only ω₁ colors
are needed, we select a maximizing pair of labels directly. Its second label
belongs to a prescribed stationary set. This avoids the full sequence decomposition
principle used for the stronger coloring in that paper.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

section Stationary

variable {α β : Type} [LinearOrder α] [WellFoundedLT α]

/-- Restrict a stationary set by fewer than `cof α` choices of data. -/
theorem stationary_fiber {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → β) (hb : #β < cof α) :
    ∃ b : β, IsStationary {a | a ∈ S ∧ f a = b} := by
  apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
  exact hS.mono fun a ha ↦ mem_iUnion.mpr ⟨f a, ha, rfl⟩

omit [WellFoundedLT α] in
/-- Small families of points are bounded. -/
theorem exists_bound_of_lt_cof {s : Set α} (h : #s < cof α) : ∃ a, ∀ x ∈ s, x < a := by
  by_contra! hf
  exact (h.trans_le (cof_le (show IsCofinal s from hf))).false

omit [WellFoundedLT α] in
/-- Pick a point of a stationary set strictly above an arbitrary bound. -/
theorem stationary_above [NoMaxOrder α] {s : Set α} (hs : IsStationary s) (a : α) :
    ∃ x ∈ s, a < x := by
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨x, hx, hbx⟩ := hs.isCofinal b
  exact ⟨x, hx, hb.trans_le hbx⟩

/-- Ulam's matrix gives stationary fibers on either successor cardinal. -/
private theorem levels [NoMaxOrder α] [Nonempty α] {S : Set α}
    (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (e : ∀ a : α, Iio a ↪ β) (hb : #β < cof α) (hl : ℵ₁ ≤ cof α) :
    ∃ p : α → Omega1, ∀ i, IsStationary {a | a ∈ S ∧ p a = i} := by
  classical
  let A (a : α) (b : β) : Set α :=
    {x | x ∈ S ∧ ∃ h : a < x, e x ⟨a, h⟩ = b}
  have hA (a : α) : ∃ b : β, IsStationary (A a b) := by
    apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
    intro C hC
    obtain ⟨x, hx, hxC, hax⟩ := hS (hC.inter_Ioi a)
    exact ⟨x, mem_iUnion.mpr ⟨e x ⟨a, hax⟩, hx, hax, rfl⟩, hxC⟩
  choose r hr using hA
  obtain ⟨b, hb'⟩ := stationary_fiber hc IsStationary.univ r hb
  obtain ⟨g⟩ := (le_def _ _).mp
    (mk_omega1.le.trans (hl.trans (cof_le hb'.isCofinal)))
  let B (i : Omega1) := A (g i).val b
  have hs (i : Omega1) : IsStationary (B i) := by
    have hi : r (g i).val = b := (g i).property.2
    simpa only [B, hi] using hr (g i).val
  let p (x : α) : Omega1 := if h : ∃ i, x ∈ B i then h.choose
    else Classical.choice (Cardinal.nonempty_ord_toType (aleph_pos 1).ne')
  refine ⟨p, fun i ↦ (hs i).mono ?_⟩
  intro x hx
  refine ⟨hx.1, ?_⟩
  have h : ∃ i, x ∈ B i := ⟨i, hx⟩
  rw [show p x = h.choose by simp only [p, h, ↓reduceDIte]]
  obtain ⟨_, h₁, he₁⟩ := h.choose_spec
  obtain ⟨_, h₂, he₂⟩ := hx
  exact g.injective (Subtype.ext (congrArg (fun z : Iio x ↦ z.val)
    ((e x).injective (he₁.trans he₂.symm))))

variable [IsRegularCardinalOrder α]

private theorem thin_finset {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → Finset α) (hlt : ∀ a ∈ S, ∀ x ∈ f a, x < a)
    (n : ℕ) (hn : ∀ a ∈ S, (f a).card = n) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ f a = r} := by
  induction n generalizing S f with
  | zero =>
    exact ⟨∅, hS.mono fun a ha ↦ ⟨ha, Finset.card_eq_zero.mp (hn a ha)⟩⟩
  | succ n ih =>
    let g (a : α) := if h : (f a).Nonempty then h.choose else a
    have hg (a : α) (ha : a ∈ S) : g a ∈ f a := by
      have h := Finset.card_pos.mp ((Nat.succ_pos n).trans_eq (hn a ha).symm)
      simpa only [g, h, ↓reduceDIte] using h.choose_spec
    obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton (f := g) hc.ne' hS
      (fun a ha ↦ hlt a ha _ (hg a ha))
    have hm (a : α) (ha : a ∈ S ∩ g ⁻¹' {b}) : b ∈ f a :=
      (show g a = b from ha.2) ▸ hg a ha.1
    obtain ⟨r, hr⟩ := ih hb (fun a ↦ (f a).erase b)
      (fun a ha x hx ↦ hlt a ha.1 x (Finset.mem_erase.mp hx).2)
      (fun a ha ↦ by rw [Finset.card_erase_of_mem (hm a ha), hn a ha.1, Nat.add_sub_cancel])
    refine ⟨insert b r, hr.mono fun a ha ↦ ⟨ha.1.1, ?_⟩⟩
    rw [← ha.2, Finset.insert_erase (hm a ha.1)]

/-- A finite set of ordinals indexed by `a` has a fixed part below `a` on a stationary set. -/
theorem stationary_root {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S) (f : α → Finset α) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ (f a).filter (· < a) = r} := by
  let g (a : α) := (f a).filter (· < a)
  obtain ⟨n, hn⟩ := stationary_fiber hc hS (fun a ↦ (g a).card) (mk_nat.trans_lt hc)
  obtain ⟨r, hr⟩ := thin_finset hc hn g (fun _ _ _ hx ↦ (Finset.mem_filter.mp hx).2)
    n (fun _ ha ↦ ha.2)
  exact ⟨r, hr.mono fun _ ha ↦ ⟨ha.1.1, ha.2⟩⟩

end Stationary

/-- Cofinality of the label set. -/
theorem cof_omega1 : cof Omega1 = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

/-- The label set has uncountable cofinality. -/
theorem aleph0_lt_cof_omega1 : ℵ₀ < cof Omega1 := aleph0_lt_aleph_one.trans_eq cof_omega1.symm

/-- The labels form a nonempty type. -/
scoped instance : Nonempty Omega1 := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'

/-- The ordering of labels has regular cardinal order type. -/
scoped instance : IsRegularCardinalOrder Omega1 where
  type_lt_le_ord_cof := by rw [cof_omega1, Ordinal.type_toType]

/-- There is no last label. -/
scoped instance : NoMaxOrder Omega1 where
  exists_gt a := by
    by_contra! h
    have hc := cof_eq_one_iff.mpr (show ∃ x : Omega1, IsTop x from ⟨a, h⟩)
    exact (aleph0_lt_cof_omega1.trans_le (hc.le.trans one_le_aleph0)).false

private def num (y : Omega1) : Iio y ↪ ℕ :=
  ((le_def _ _).mp ((le_aleph0_iff_set_countable.mpr (countable_Iio_omega1 y)).trans_eq
    mk_nat.symm)).some

private theorem has_num {x y : Omega1} (h : x < y) :
    ∃ n : ℕ, ∃ z : Iio y, x ≤ z.val ∧ num y z = n :=
  ⟨_, ⟨x, h⟩, le_rfl, rfl⟩

/-- Least code in the interval from the first label up to the second. -/
private def score (x y : Omega1) : ℕ := by
  classical
  exact if h : x < y then Nat.find (has_num h) else 0

private theorem score_spec {x y : Omega1} (h : x < y) :
    ∃ z : Iio y, x ≤ z.val ∧ num y z = score x y := by
  classical
  simp only [score, h, ↓reduceDIte]
  exact Nat.find_spec (has_num h)

private theorem score_mono {x y z : Omega1} (h : x ≤ y) (h' : y < z) :
    score x z ≤ score y z := by
  classical
  obtain ⟨a, hya, ha⟩ := score_spec h'
  have hx := h.trans_lt h'
  rw [show score x z = Nat.find (has_num hx) by simp only [score, hx, ↓reduceDIte]]
  exact Nat.find_min' _ ⟨a, h.trans hya, ha⟩

private def low (y : Omega1) (n : ℕ) : Finset Omega1 :=
  (((Set.finite_Iic n).preimage (num y).injective.injOn).image Subtype.val).toFinset

private theorem low_mem {y : Omega1} {n : ℕ} (z : Iio y) (h : num y z ≤ n) :
    z.val ∈ low y n := by
  rw [low, Set.Finite.mem_toFinset]
  exact ⟨z, h, rfl⟩

private def height (s : Finset Omega1) : ℕ := (s ×ˢ s).sup fun p ↦ score p.1 p.2

private theorem le_height {x y : Omega1} {s : Finset Omega1} (hx : x ∈ s) (hy : y ∈ s) :
    score x y ≤ height s :=
  Finset.le_sup (f := fun p : Omega1 × Omega1 ↦ score p.1 p.2)
    (Finset.mem_product.mpr (show (x, y).1 ∈ s ∧ (x, y).2 ∈ s from ⟨hx, hy⟩))

private theorem exists_peak (s : Finset Omega1) (hs : s.Nonempty) :
    ∃ y ∈ s, ∃ x ∈ s, height s ≤ score x y := by
  obtain ⟨⟨x, y⟩, h, e⟩ := Finset.exists_mem_eq_sup (s ×ˢ s) (hs.product hs)
    (fun p ↦ score p.1 p.2)
  exact ⟨y, (Finset.mem_product.mp h).2, x, (Finset.mem_product.mp h).1, e.le⟩

private def peak (s : Finset Omega1) : Omega1 :=
  if h : s.Nonempty then (exists_peak s h).choose else Classical.choice inferInstance

/-- A prescribed second label can be made the unique maximizing one even after
discarding all but a marked label from each of the two finite sets. -/
private theorem peak_pair (H : Omega1 → Finset Omega1) (hH : ∀ i, i ∈ H i)
    {S : Set Omega1} (hS : IsStationary S) :
    ∃ i j : Omega1, i < j ∧ j ∈ S ∧
      ∀ s : Finset Omega1, i ∈ s → j ∈ s → s ⊆ H i ∪ H j → peak s = j := by
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega1 hS
    (fun i ↦ height (H i)) (mk_nat.trans_lt aleph0_lt_cof_omega1)
  obtain ⟨r₀, hr₀⟩ := stationary_root aleph0_lt_cof_omega1 hm H
  let K (i : Omega1) := H i ∪ low i m
  obtain ⟨r, hr⟩ := stationary_root aleph0_lt_cof_omega1 hr₀ K
  obtain ⟨i, hi⟩ := hr.nonempty
  obtain ⟨b, hb⟩ := exists_bound_of_lt_cof
    ((lt_aleph0_iff_set_finite.mpr (K i).finite_toSet).trans aleph0_lt_cof_omega1)
  obtain ⟨j, hj, hbj⟩ := stationary_above hr b
  have hbelow (x) (hx : x ∈ H i) : x < j := (hb x (Finset.mem_union.mpr (.inl hx))).trans hbj
  have hij := hbelow i (hH i)
  have hsmall {x} (hx : x ∈ K j) (hxj : x < j) : x < i := by
    have hrx : x ∈ r := hj.2 ▸ Finset.mem_filter.mpr ⟨hx, hxj⟩
    rw [← hi.2] at hrx
    exact (Finset.mem_filter.mp hrx).2
  have high : m < score i j := by
    by_contra! h
    obtain ⟨z, hiz, hz⟩ := score_spec hij
    exact (hsmall (Finset.mem_union.mpr (.inr (low_mem z (hz.le.trans h)))) z.property).not_ge hiz
  refine ⟨i, j, hij, hj.1.1.1, ?_⟩
  intro s hsi hsj hs
  have hne : s.Nonempty := ⟨i, hsi⟩
  have hp : peak s ∈ s ∧ ∃ x ∈ s, height s ≤ score x (peak s) := by
    simpa only [peak, hne, ↓reduceDIte] using (exists_peak s hne).choose_spec
  obtain ⟨hy, x, hx, hxy⟩ := hp
  let y := peak s
  have hgt : m < score x y := high.trans_le ((le_height hsi hsj).trans hxy)
  have hlt : x < y := by
    by_contra hn
    simp [score, hn] at hgt
  have hnot (l : Omega1) (hl : height (H l) = m) (hxl : x ∈ H l) (hyl : y ∈ H l) :
      False := hgt.not_ge ((le_height hxl hyl).trans_eq hl)
  have hroot {z : Omega1} (hz : z ∈ H j) (hzj : z < j) : z ∈ H i := by
    have hrz : z ∈ r₀ := by
      rw [← hj.1.2]
      exact Finset.mem_filter.mpr ⟨hz, hzj⟩
    rw [← hi.1.2] at hrz
    exact (Finset.mem_filter.mp hrz).1
  rcases Finset.mem_union.mp (hs hy) with hyi | hyj
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · exact (hnot i hi.1.1.2 hxi hyi).elim
    · exact (hnot i hi.1.1.2 (hroot hxj (hlt.trans (hbelow y hyi))) hyi).elim
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · rcases lt_trichotomy y j with hylt | he | hygt
      · exact (hnot i hi.1.1.2 hxi (hroot hyj hylt)).elim
      · exact he
      · exact (hgt.not_ge ((score_mono (hbelow x hxi).le hygt).trans
          ((le_height (hH j) hyj).trans_eq hj.1.1.2))).elim
    · exact (hnot j hj.1.1.2 hxj hyj).elim

/-- The number of labels is strictly below the cofinality of the set of columns. -/
theorem aleph_one_lt_cof_omega2 : ℵ₁ < cof Omega2 := (lt_succ _).trans_eq cof_omega2.symm

/-- Intersecting a stationary set of column indices with a club preserves stationarity. -/
theorem stationary_inter_club {S C : Set Omega2} (hs : IsStationary S) (hC : IsClub C) :
    IsStationary (S ∩ C) := by
  intro D hD
  obtain ⟨a, ha, haC, haD⟩ := hs (hC.inter aleph0_lt_cof_omega2.ne' hD)
  exact ⟨a, ⟨ha, haC⟩, haD⟩

/-- Closure under any given choice of a larger bound holds on a club. -/
private theorem closed_under (f : Omega2 → Omega2) : IsClub {a | ∀ b < a, f b < a} :=
  IsClub.diag (f := fun b ↦ Ioi (f b)) aleph0_lt_cof_omega2.ne' (fun _ ↦ isClub_Ioi _)

/-- A finite family of columns admits a common upper bound. -/
private theorem fin_bound (s : Finset Omega2) : ∃ b, ∀ x ∈ s, x < b :=
  exists_bound_of_lt_cof ((lt_aleph0_iff_set_finite.mpr s.finite_toSet).trans aleph0_lt_cof_omega2)

section Walks

variable (p : Omega2 → Omega1)

/-- The set of labels on the walk from `b` down to but excluding `a`. -/
private def tags (a : Omega2) : Omega2 → Finset Omega1 :=
  wellFounded_lt.fix fun b ih ↦
    if h : a < b then insert (p b) (ih (nxt a b) (nxt_lt h)) else ∅

private theorem tags_of_lt {a b : Omega2} (h : a < b) :
    tags p a b = insert (p b) (tags p a (nxt a b)) := by
  rw [tags, WellFounded.fix_eq, dite_eq_left h]

private theorem tags_self (a : Omega2) : tags p a a = ∅ := by
  rw [tags, WellFounded.fix_eq, dite_eq_right (lt_irrefl a)]

private theorem split_tags {δ : Omega2} (hd : δ ∈ E) (b : Omega2) (hb : δ ≤ b) :
    ∃ c < δ, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  induction b using WellFoundedLT.induction with
  | _ b ih =>
    rcases hb.lt_or_eq with h | rfl
    · obtain ⟨u, hu, hs⟩ := nxt_stable hd h
      obtain ⟨v, hv, hv'⟩ := ih (nxt δ b) (nxt_lt h) (le_nxt h)
      refine ⟨max u v, max_lt hu hv, ?_⟩
      intro a ha haδ
      rw [tags_of_lt p (haδ.trans h), tags_of_lt p h,
        hs a (max_lt_iff.mp ha).1 haδ.le, hv' a (max_lt_iff.mp ha).2 haδ,
        Finset.union_insert]
    · obtain ⟨u, hu⟩ := exists_lt_of_mem_E hd
      exact ⟨u, hu, fun a _ _ ↦ by rw [tags_self, Finset.union_empty]⟩

private theorem split_family {δ : Omega2} (hd : δ ∈ E) (s : Finset Omega2)
    (hs : ∀ b ∈ s, δ < b) :
    ∃ c < δ, ∀ b ∈ s, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  choose u hu hu' using fun b : s ↦ split_tags p hd b (hs b b.property).le
  obtain ⟨c, hc', h⟩ := exists_bound_of_mem_E hd (countable_range u)
    (by rintro _ ⟨b, rfl⟩; exact hu b)
  exact ⟨c, hc', fun b hb a ha haδ ↦ hu' ⟨b, hb⟩ a
    ((h _ (mem_range_self (⟨b, hb⟩ : s))).trans ha) haδ⟩

/-- Above the central point, the walks from a common block can all be made to
visit the same prescribed label. -/
private theorem right_blocks (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) :
    ∃ ζ : Omega2, ∀ ε, ζ < ε → ∀ i, ∃ b, ε < b ∧ ∀ y ∈ X b, i ∈ tags p ε y := by
  classical
  choose! u hu hu' using fun a (ha : a ∈ E) ↦ split_family p ha (X a) (hX a)
  choose g hg using fun i ↦ exists_isStationary_preimage_singleton (f := u) aleph0_lt_cof_omega2.ne'
    (hp i) (fun _ h ↦ hu _ h.1)
  obtain ⟨ζ, hζ⟩ := exists_bound_of_lt_cof
    (mk_range_le.trans_lt (mk_omega1.trans_lt aleph_one_lt_cof_omega2) : #(range g) < cof Omega2)
  refine ⟨ζ, fun ε hε i ↦ ?_⟩
  obtain ⟨b, ⟨⟨hb, hpb⟩, hub⟩, heb⟩ := stationary_above (hg i) ε
  have hue : u b < ε := (show u b = g i from hub).trans_lt ((hζ _ (mem_range_self i)).trans hε)
  refine ⟨b, heb, fun y hy ↦ ?_⟩
  rw [hu' b hb y hy ε hue heb, tags_of_lt p heb, hpb]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

private theorem center (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) (ζ : Omega2) :
    ∃ ε ∈ E, ζ < ε ∧ ∀ j, ∀ c < ε, ∃ a, c < a ∧ a < ε ∧
      ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε := by
  choose f hf using fun a ↦ fin_bound (X a)
  choose g hg hg' using fun i c ↦
    stationary_above (stationary_inter_club (hp i) (closed_under f)) c
  have hD : IsClub (⋂ i, {a | ∀ b < a, g i b < a}) :=
    IsClub.iInter aleph0_lt_cof_omega2.ne'
      (lift_lt.mpr (mk_omega1.trans_lt aleph_one_lt_cof_omega2))
      (fun i ↦ closed_under (g i))
  obtain ⟨ε, ⟨hε, hDε⟩, hζ⟩ := stationary_above (stationary_inter_club isStationary_E hD) ζ
  refine ⟨ε, hε, hζ, fun j c hc' ↦ ?_⟩
  let δ := g j c
  have hδε : δ < ε := mem_iInter.mp hDε j c hc'
  obtain ⟨⟨hδ, hpδ⟩, hfδ⟩ := hg j c
  obtain ⟨u, hu, hs⟩ := split_tags p hδ ε hδε.le
  obtain ⟨a, ha, ha'⟩ := exists_bound_of_mem_E hδ (countable_singleton (max c u))
    (by simpa only [Set.forall_mem_singleton] using max_lt (hg' j c) hu)
  obtain ⟨hca, hua⟩ := max_lt_iff.mp (ha' _ (mem_singleton _))
  refine ⟨a, hca, ha.trans hδε, fun x hx ↦ ?_⟩
  have hxδ : x < δ := (hf _ x hx).trans (hfδ _ ha)
  refine ⟨hxδ.trans hδε, ?_⟩
  rw [hs x (hua.trans (hX a x hx)) hxδ, tags_of_lt p hxδ, hpδ]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

end Walks

/-- A walk coloring constant on some ordered pair of finite blocks, for each
prescribed color. The blocks need only occur arbitrarily high in ω₂. -/
private theorem rectangles :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ (X : Omega2 → Finset Omega2),
      (∀ a, ∀ b ∈ X a, a < b) → ∀ k, ∃ a b,
        a < b ∧ (∀ x ∈ X a, x < b) ∧ ∀ x ∈ X a, ∀ y ∈ X b, c x y = k := by
  obtain ⟨p, hp⟩ := levels aleph0_lt_cof_omega2 isStationary_E code
    (mk_omega1.trans_lt aleph_one_lt_cof_omega2) aleph_one_lt_cof_omega2.le
  obtain ⟨q, hq⟩ := levels aleph0_lt_cof_omega1 IsStationary.univ num
    (mk_nat.trans_lt aleph0_lt_cof_omega1) cof_omega1.ge
  refine ⟨fun x y ↦ q (peak (tags p x y)), ?_⟩
  intro X hX k
  obtain ⟨ζ, hζ⟩ := right_blocks p hp X hX
  obtain ⟨ε, hε, hζε, hleft⟩ := center p hp X hX ζ
  choose b hb hb' using hζ ε hζε
  choose t ht ht' using fun i ↦ split_family p hε (X (b i))
    (fun y hy ↦ (hb i).trans (hX _ y hy))
  have hl (j : Omega1) : ∃ a, a < ε ∧ ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε ∧
      ∀ i < j, t i < x := by
    obtain ⟨u, hu, hu'⟩ := exists_bound_of_mem_E hε ((countable_Iio_omega1 j).image t)
      (by rintro _ ⟨i, -, rfl⟩; exact ht i)
    obtain ⟨a, ha, h, ha'⟩ := hleft j u hu
    exact ⟨a, h, fun x hx ↦ ⟨(ha' x hx).1, (ha' x hx).2,
        fun i hi ↦ (hu' _ ⟨i, hi, rfl⟩).trans (ha.trans (hX a x hx))⟩⟩
  choose a ha ha' using hl
  let H (i : Omega1) := insert i ((X (a i)).biUnion (fun x ↦ tags p x ε) ∪
    (X (b i)).biUnion (fun y ↦ tags p ε y))
  obtain ⟨i, j, hij, hj, hpeak⟩ := peak_pair H (fun i ↦ Finset.mem_insert_self _ _) (hq k)
  refine ⟨a j, b i, (ha j).trans (hb i), fun x hx ↦ ((ha' j x hx).1.trans (hb i)), ?_⟩
  intro x hx y hy
  obtain ⟨hxε, hjx, htix⟩ := ha' j x hx
  change q (peak (tags p x y)) = k
  rw [ht' i y hy x (htix i hij) hxε]
  suffices peak (tags p x ε ∪ tags p ε y) = j by rw [this]; exact hj.2
  refine hpeak _ (Finset.mem_union.mpr (.inr (hb' i y hy)))
    (Finset.mem_union.mpr (.inl hjx)) ?_
  intro z hz
  rcases Finset.mem_union.mp hz with hz | hz
  · exact Finset.mem_union.mpr (.inr (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inl (Finset.mem_biUnion.mpr ⟨x, hx, hz⟩)))))
  · exact Finset.mem_union.mpr (.inl (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inr (Finset.mem_biUnion.mpr ⟨y, hy, hz⟩)))))

/-- A finite rectangle coloring on ω₂ with ω₁ colors. -/
theorem exists_coloring :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ x ∈ F a, a ≤ x) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ x ∈ F u, x < t) ∧
        ∀ x ∈ F u, ∀ y ∈ F t, c x y = k := by
  obtain ⟨c, hc'⟩ := rectangles
  refine ⟨c, ?_⟩
  intro S hS F hF k
  choose g hg hg' using stationary_above hS
  let X (a : Omega2) := insert (g a) (F (g a))
  have hX (a) (b) (h : b ∈ X a) : a < b := by
    rcases Finset.mem_insert.mp h with rfl | hb
    · exact hg' a
    · exact (hg' a).trans_le (hF _ (hg a) _ hb)
  obtain ⟨a, b, _, hlt, hrect⟩ := hc' X hX k
  exact ⟨g a, hg a, g b, hg b, (hlt _ (Finset.mem_insert_self _ _)).trans (hg' b),
    fun x hx ↦ (hlt x (Finset.mem_insert_of_mem hx)).trans (hg' b),
    fun x hx y hy ↦ hrect x (Finset.mem_insert_of_mem hx) y (Finset.mem_insert_of_mem hy)⟩

end TopologyByExample.OpenProblems.TierA.Op0831

end
end _Consolidated_018

-- Source: TbeOp0898/Completion.lean
section _Consolidated_019

/-!
# A countably compact group is a dense subgroup of a compact group

`exists_compact_completion`: a countably compact Hausdorff topological group `G` embeds as a
dense topological subgroup of a compact Hausdorff group.

Two sequence arguments use only that every sequence in `G` has a cluster point.

* `exists_conj_mem_of_countablyCompact`: `G` has small invariant neighbourhoods. If some
  neighbourhood `U` of `1` contained no conjugation-invariant neighbourhood, one could choose
  `g n`, `v n` with `g n * v n * (g n)⁻¹ ∉ U`, where each `v m` is chosen so close to `1` that
  its conjugates by the earlier `g i` are small. Two terms `g i`, `g m` (`i < m`) close to a
  cluster point of `(g n)` then give a contradiction.
* `totallyBounded_univ_of_countablyCompact`: `G` is totally bounded.

With small invariant neighbourhoods the right uniformity makes `G` a uniform group; its
completion (taken additively, as in the library) is complete and totally bounded, hence
compact, and contains `G` as a dense uniformly embedded subgroup.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a countably compact topological group, every sequence has two terms `u i`, `u m` with
`i < m` such that both `(u i)⁻¹ * u m` and `u m * (u i)⁻¹` lie in a given neighbourhood of
`1`. -/
theorem exists_lt_mem_of_countablyCompact [CountablyCompactSpace G] (u : ℕ → G) {W : Set G}
    (hW : W ∈ 𝓝 (1 : G)) : ∃ i m, i < m ∧ (u i)⁻¹ * u m ∈ W ∧ u m * (u i)⁻¹ ∈ W := by
  obtain ⟨x, -, hx⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := G)).seq_clusterPt u
    (Eventually.of_forall fun _ => mem_univ _)
  have hc : Tendsto (fun p : G × G => (p.2⁻¹ * p.1, p.1 * p.2⁻¹)) (𝓝 (x, x))
      (𝓝 ((1 : G), (1 : G))) := by
    have := (show Continuous fun p : G × G => (p.2⁻¹ * p.1, p.1 * p.2⁻¹) by fun_prop).tendsto
      (x, x)
    simpa using this
  have h := hc (prod_mem_nhds hW hW)
  rw [nhds_prod_eq] at h
  obtain ⟨O, hO, hOO⟩ := mem_prod_self_iff.mp h
  have hfreq : ∃ᶠ n in atTop, u n ∈ O := hx.frequently hO
  obtain ⟨i, -, hi⟩ := frequently_atTop.mp hfreq 0
  obtain ⟨m, hm, hm'⟩ := frequently_atTop.mp hfreq (i + 1)
  have := hOO (mk_mem_prod hm' hi)
  exact ⟨i, m, by omega, this.1, this.2⟩

/-- A countably compact topological group has small invariant neighbourhoods: every
neighbourhood of `1` contains a neighbourhood of `1` all of whose conjugates lie in it. -/
theorem exists_conj_mem_of_countablyCompact [CountablyCompactSpace G] {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ V ∈ 𝓝 (1 : G), ∀ g v, v ∈ V → g * v * g⁻¹ ∈ U := by
  by_contra! hbad
  -- a neighbourhood `B` with `B * B * B⁻¹ ⊆ U`
  have hc : Tendsto (fun p : G × G × G => p.1 * p.2.1 * p.2.2⁻¹)
      (𝓝 1 ×ˢ (𝓝 1 ×ˢ 𝓝 1)) (𝓝 1) := by
    rw [← nhds_prod_eq, ← nhds_prod_eq]
    have := (show Continuous fun p : G × G × G => p.1 * p.2.1 * p.2.2⁻¹ by fun_prop).tendsto
      (1, 1, 1)
    simpa using this
  obtain ⟨B₁, hB₁, T, hT, hBT⟩ := mem_prod_iff.mp (hc hU)
  obtain ⟨B₂, hB₂, B₃, hB₃, hB23⟩ := mem_prod_iff.mp hT
  set B := B₁ ∩ B₂ ∩ B₃ with hBdef
  have hB : B ∈ 𝓝 (1 : G) := inter_mem (inter_mem hB₁ hB₂) hB₃
  have hBU : ∀ a ∈ B, ∀ b ∈ B, ∀ c ∈ B, a * b * c⁻¹ ∈ U := fun a ha b hb c hc =>
    hBT (mk_mem_prod ha.1.1 (hB23 (mk_mem_prod hb.1.2 hc.2)))
  choose g v hv hgv using hbad
  have hconj : ∀ c : G, Tendsto (fun y => c * y * c⁻¹) (𝓝 1) (𝓝 1) := fun c => by
    have := (show Continuous fun y : G => c * y * c⁻¹ by fun_prop).tendsto 1
    simpa using this
  let W : ℕ → {V : Set G // V ∈ 𝓝 (1 : G)} := fun n => Nat.rec ⟨B, hB⟩
    (fun _ w => ⟨w.val ∩ (fun y => g w.val w.property * y * (g w.val w.property)⁻¹) ⁻¹' B,
      inter_mem w.property (hconj _ hB)⟩) n
  let gs : ℕ → G := fun n => g (W n).val (W n).property
  let vs : ℕ → G := fun n => v (W n).val (W n).property
  have hanti : Antitone fun n => (W n).val :=
    antitone_nat_of_succ_le fun n => inter_subset_left
  have hkey : ∀ i m, i < m → gs i * vs m * (gs i)⁻¹ ∈ B := by
    intro i m him
    have h1 : vs m ∈ (W m).val := hv _ _
    have h2 := hanti (show i + 1 ≤ m by omega) h1
    exact h2.2
  obtain ⟨i, m, him, -, hclose⟩ := exists_lt_mem_of_countablyCompact gs hB
  apply hgv (W m).val (W m).property
  have := hBU _ hclose _ (hkey i m him) _ hclose
  have e : gs m * (gs i)⁻¹ * (gs i * vs m * (gs i)⁻¹) * (gs m * (gs i)⁻¹)⁻¹ =
      gs m * vs m * (gs m)⁻¹ := by group
  rw [e] at this
  exact this

/-- In a countably compact group, the right uniformity makes the group a uniform group. -/
theorem isUniformGroup_of_countablyCompact [CountablyCompactSpace G] :
    @IsUniformGroup G (IsTopologicalGroup.rightUniformSpace G) _ := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsRightUniformGroup G := { uniformity_eq := rfl }
  have _ : IsLeftUniformGroup G := by
    refine { uniformity_eq := ?_ }
    change comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 1) = comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 1)
    apply le_antisymm
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := exists_conj_mem_of_countablyCompact hU
      refine mem_comap.mpr ⟨V, hV, fun p hp => hUS ?_⟩
      have := hVU p.1⁻¹ _ hp
      simp only [mem_preimage, inv_inv] at this ⊢
      convert this using 1
      group
    · intro S hS
      obtain ⟨U, hU, hUS⟩ := mem_comap.mp hS
      obtain ⟨V, hV, hVU⟩ := exists_conj_mem_of_countablyCompact hU
      refine mem_comap.mpr ⟨V, hV, fun p hp => hUS ?_⟩
      have := hVU p.1 _ hp
      simp only [mem_preimage] at this ⊢
      convert this using 1
      group
  exact IsUniformGroup.of_left_right

/-- A countably compact uniform group is totally bounded. -/
theorem totallyBounded_univ_of_countablyCompact {H : Type} [Group H] [UniformSpace H]
    [IsUniformGroup H] [CountablyCompactSpace H] : TotallyBounded (univ : Set H) := by
  rw [totallyBounded_iff_subset_finite_iUnion_nhds_one]
  intro U hU
  by_contra! h
  have h' : ∀ t : Set H, t.Finite → ∃ c, c ∉ ⋃ y ∈ t, y • U := fun t ht => by
    obtain ⟨c, -, hc⟩ := not_subset.mp (h t ht)
    exact ⟨c, hc⟩
  obtain ⟨u, hu⟩ := seq_of_forall_finite_exists h'
  obtain ⟨i, m, him, hclose, -⟩ := exists_lt_mem_of_countablyCompact u hU
  apply hu m
  refine mem_iUnion₂.mpr ⟨u i, ⟨i, him, rfl⟩, ?_⟩
  exact ⟨(u i)⁻¹ * u m, hclose, by simp⟩

/-- A countably compact Hausdorff topological group embeds as a dense topological subgroup of a
compact Hausdorff topological group. -/
theorem exists_compact_completion (G : Type) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G] :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_countablyCompact
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have htb : TotallyBounded (univ : Set C) := by
    have h0 : TotallyBounded (univ : Set (Additive G)) :=
      totallyBounded_univ_of_countablyCompact (H := G)
    have h1 := (h0.image (UniformSpace.Completion.uniformContinuous_coe (Additive G))).closure
    rwa [image_univ, (UniformSpace.Completion.denseRange_coe).closure_range] at h1
  have _ : CompactSpace C :=
    ⟨isCompact_iff_totallyBounded_isComplete.mpr ⟨htb, isComplete_univ⟩⟩
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  refine ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, ?_, ?_⟩
  · exact (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  · exact UniformSpace.Completion.denseRange_coe

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_019

-- Source: TbeOp0898/Metrizable.lean
section _Consolidated_020

/-!
# Nontrivial compact abelian groups have nontrivial metrizable closed subgroups

`exists_closed_firstCountable_subgroup`: a nontrivial compact Hausdorff abelian group `A`
contains a nontrivial closed subgroup that is first countable (indeed metrizable).

The proof uses that continuous characters separate the points of compact Hausdorff abelian
groups (`compactAbelianCharsSeparate`). Let `Γ` be the group of continuous characters and
`χ₀ ∈ Γ` nontrivial. A homomorphism `ρ : Γ → ℚ/ℤ` with `ρ χ₀ ≠ 0` exists because `ℚ/ℤ` is an
injective abelian group. Let `C` be the common kernel of the characters in `ker ρ`.

* `C` is metrizable: the restriction of a character to `C` depends only on its image under
  `ρ`, so countably many characters separate the points of `C`, and the compact group `C`
  embeds in a countable power of the circle.
* `C` is nontrivial: otherwise the characters in `ker ρ` separate the points of `A`. Then the
  image of `A` in a power of the circle, under `χ₀` together with the characters in `ker ρ`,
  is a closed subgroup avoiding the circle factor of `χ₀`. Separating the points of that
  circle factor from the image by characters of the product shows that some character of the
  product vanishing on the image has exponent `1` on the factor of `χ₀`; this writes `χ₀` as a
  product of characters in `ker ρ`, contradicting `ρ χ₀ ≠ 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

open CompactAbelian

/-- A point outside a closed subgroup of a compact Hausdorff abelian group is moved by a
continuous character that vanishes on the subgroup. -/
theorem exists_char_of_notMem {P : Type} [CommGroup P] [TopologicalSpace P]
    [IsTopologicalGroup P] [CompactSpace P] (S : Subgroup P) (hS : IsClosed (S : Set P))
    {x : P} (hx : x ∉ S) :
    ∃ ψ : ContinuousMonoidHom P Circle, (∀ s ∈ S, ψ s = 1) ∧ ψ x ≠ 1 := by
  have : IsClosed (S : Set P) := hS
  have hne : (QuotientGroup.mk x : P ⧸ S) ≠ 1 := by
    rwa [Ne, QuotientGroup.eq_one_iff]
  obtain ⟨χ, hχ⟩ := compactAbelianCharsSeparate (P ⧸ S) inferInstance inferInstance
    inferInstance _ hne
  let π : ContinuousMonoidHom P (P ⧸ S) := ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
  refine ⟨χ.comp π, fun s hs => ?_, hχ⟩
  change χ (QuotientGroup.mk s) = 1
  rw [(QuotientGroup.eq_one_iff s).mpr hs, map_one]

/-- If a family of continuous characters of a compact Hausdorff abelian group separates
points, every continuous character is a finite product of powers of members of the family
(stated for a subgroup `M` of the character group). -/
theorem mem_of_separating {A : Type} [CommGroup A] [TopologicalSpace A]
    [CompactSpace A] (M : Subgroup (ContinuousMonoidHom A Circle))
    (hsep : ∀ x : A, (∀ χ ∈ M, χ x = 1) → x = 1) (χ₀ : ContinuousMonoidHom A Circle) :
    χ₀ ∈ M := by
  classical
  let I := Option M
  let c : I → ContinuousMonoidHom A Circle := fun i => i.elim χ₀ Subtype.val
  let c' : I → ContinuousMonoidHom A Circle := fun i => i.elim 1 Subtype.val
  have hc' : ∀ i, c' i ∈ M := fun i => by cases i <;> simp [c', M.one_mem]
  let Φ := piHom c
  let Φ' := piHom c'
  have hΦ : ∀ x, Φ x = Pi.mulSingle none (χ₀ x) * Φ' x := fun x => by
    funext i
    cases i <;> simp [Φ, Φ', c, c']
  let Gr : Subgroup (I → Circle) := (Φ : A →* (I → Circle)).range
  have hGr : IsClosed (Gr : Set (I → Circle)) := by
    have : (Gr : Set (I → Circle)) = Set.range Φ := MonoidHom.coe_range _
    rw [this]
    exact (isCompact_range Φ.continuous).isClosed
  -- exponents on the `none` factor of characters vanishing on `Gr`
  let D : AddSubgroup ℤ :=
    { carrier := {e | ∃ ψ : ContinuousMonoidHom (I → Circle) Circle,
        (∀ g ∈ Gr, ψ g = 1) ∧ ∀ z, ψ (Pi.mulSingle none z) = z ^ e}
      zero_mem' := ⟨1, fun _ _ => rfl, fun _ => by simp⟩
      add_mem' := by
        rintro a b ⟨ψ, h1, h2⟩ ⟨φ, h3, h4⟩
        refine ⟨ψ * φ, fun g hg => ?_, fun z => ?_⟩
        · change ψ g * φ g = 1
          rw [h1 g hg, h3 g hg, one_mul]
        · change ψ _ * φ _ = _
          rw [h2, h4, zpow_add]
      neg_mem' := by
        rintro a ⟨ψ, h1, h2⟩
        refine ⟨ψ⁻¹, fun g hg => ?_, fun z => ?_⟩
        · change (ψ g)⁻¹ = 1
          rw [h1 g hg, inv_one]
        · change (ψ _)⁻¹ = _
          rw [h2, zpow_neg] }
  have hpow : ∀ φ : ContinuousMonoidHom Circle Circle, ∃ n : ℤ, ∀ h,
      φ h = ContinuousMonoidHom.id Circle h ^ n := fun φ => exists_zpow_of_circle_char φ
  -- every character of the product vanishing on `Gr` has an exponent in `D`
  have hD : ∀ ψ : ContinuousMonoidHom (I → Circle) Circle, (∀ g ∈ Gr, ψ g = 1) →
      ∃ e ∈ D, ∀ z, ψ (Pi.mulSingle none z) = z ^ e := by
    intro ψ hψ
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
    have key : ∀ z, ψ (Pi.mulSingle none z) = z ^ (if none ∈ F then n none else 0) := by
      intro z
      rw [hF]
      split_ifs with h
      · rw [Finset.prod_eq_single_of_mem none h]
        · simp
        · intro b _ hb
          simp [hb]
      · rw [Finset.prod_eq_one]
        · simp
        · intro b hb
          have : b ≠ none := fun e => h (e ▸ hb)
          simp [this]
    exact ⟨_, ⟨ψ, hψ, key⟩, key⟩
  -- the exponent `1` occurs
  have h1 : (1 : ℤ) ∈ D := by
    obtain ⟨⟨d, hd⟩, hgen⟩ := (AddSubgroup.isAddCyclic D).exists_generator
    have hDd : ∀ e ∈ D, ∃ k : ℤ, e = k * d := fun e he => by
      obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hgen ⟨e, he⟩)
      refine ⟨k, ?_⟩
      have := congrArg Subtype.val hk
      simpa [mul_comm] using this.symm
    by_cases hd1 : d.natAbs = 1
    · rcases Int.natAbs_eq_iff.mp hd1 with h | h
      · simpa [h] using hd
      · have := D.neg_mem hd
        simpa [h] using this
    · let p : ℕ := if d = 0 then 2 else d.natAbs
      have hp1 : 1 < p := by
        by_cases h0 : d = 0
        · simp [p, h0]
        · simp only [p, h0, ite_false]
          have := Int.natAbs_pos.mpr h0
          omega
      let ζ := circleRootGen p
      have hζ : ζ ≠ 1 := circleRootGen_ne_one hp1
      have hζd : ζ ^ d = 1 := by
        by_cases h0 : d = 0
        · simp [h0]
        · have hm : ζ ^ p = 1 := (mem_circleRoots).mp (circleRootGen_mem (by omega))
          simp only [p, h0, ite_false] at hm
          rcases Int.natAbs_eq d with h | h
          · rw [h, zpow_natCast]
            exact hm
          · rw [h, zpow_neg, zpow_natCast, hm, inv_one]
      have hnot : Pi.mulSingle none ζ ∉ Gr := by
        rintro ⟨x, hx⟩
        have hx1 : x = 1 := by
          refine hsep x fun χ hχ => ?_
          have := congrFun hx (some ⟨χ, hχ⟩)
          simpa [Φ, c] using this
        have := congrFun hx none
        simp [Φ, c, hx1] at this
        exact hζ this.symm
      obtain ⟨ψ, hψ, hψx⟩ := exists_char_of_notMem Gr hGr hnot
      obtain ⟨e, he, hez⟩ := hD ψ hψ
      obtain ⟨k, rfl⟩ := hDd e he
      apply absurd _ hψx
      rw [hez, mul_comm, zpow_mul, hζd, one_zpow]
  obtain ⟨ψ, hψ, hψz⟩ := h1
  obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
  let P : ContinuousMonoidHom A Circle := ∏ i ∈ F, c' i ^ n i
  have hP : P ∈ M := M.prod_mem fun i _ => M.zpow_mem (hc' i) _
  have hχ₀ : χ₀ = P⁻¹ := by
    ext x
    have h := hψ (Φ x) ⟨x, rfl⟩
    rw [hΦ, map_mul, hψz, zpow_one] at h
    have hPx : ψ (Φ' x) = P x := by
      rw [hF]
      change _ = evalHom x P
      simp only [P, map_prod, map_zpow, evalHom_apply]
      rfl
    rw [hPx] at h
    change (χ₀ x : ℂ) = ((P x)⁻¹ : Circle)
    rw [eq_inv_of_mul_eq_one_left h]
  rw [hχ₀]
  exact M.inv_mem hP

/-- A nontrivial compact Hausdorff abelian group contains a nontrivial closed first-countable
subgroup. -/
theorem exists_closed_firstCountable_subgroup {A : Type} [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] [T2Space A] {a : A} (ha : a ≠ 1) :
    ∃ C : Subgroup A, IsClosed (C : Set A) ∧ C ≠ ⊥ ∧ FirstCountableTopology C := by
  classical
  let Γ := ContinuousMonoidHom A Circle
  have sep := compactAbelianCharsSeparate A inferInstance inferInstance inferInstance
  obtain ⟨χ₀, hχ₀⟩ := sep a ha
  have hne : Additive.ofMul χ₀ ≠ 0 := fun h => hχ₀ (by
    have : χ₀ = 1 := Additive.ofMul.injective h
    rw [this]; rfl)
  obtain ⟨ρ, hρ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero hne
  let M : Subgroup Γ :=
    { carrier := {χ | ρ (Additive.ofMul χ) = 0}
      one_mem' := by simp
      mul_mem' := by
        intro x y hx hy
        simp only [mem_ofPred_eq] at hx hy ⊢
        rw [ofMul_mul, map_add, hx, hy, add_zero]
      inv_mem' := by
        intro x hx
        simp only [mem_ofPred_eq] at hx ⊢
        rw [ofMul_inv, map_neg, hx, neg_zero] }
  let C : Subgroup A :=
    { carrier := {x | ∀ χ ∈ M, χ x = 1}
      one_mem' := fun χ _ => map_one χ
      mul_mem' := fun hx hy χ hχ => by rw [map_mul, hx χ hχ, hy χ hχ, one_mul]
      inv_mem' := fun hx χ hχ => by rw [map_inv, hx χ hχ, inv_one] }
  have hC : IsClosed (C : Set A) := by
    have : (C : Set A) = ⋂ χ ∈ M, {x | χ x = 1} := by ext; simp [C]
    rw [this]
    exact isClosed_biInter fun χ _ => isClosed_eq χ.continuous continuous_const
  refine ⟨C, hC, ?_, ?_⟩
  · intro hbot
    apply hρ
    have := mem_of_separating M (fun x hx => by
      have : x ∈ C := hx
      rw [hbot] at this
      exact this) χ₀
    exact this
  · -- countably many characters separate the points of `C`
    let sel : AddCircle (1 : ℚ) → Γ := fun q =>
      if h : ∃ χ : Γ, ρ (Additive.ofMul χ) = q then h.choose else 1
    have hsel : ∀ χ : Γ, ρ (Additive.ofMul (sel (ρ (Additive.ofMul χ)))) =
        ρ (Additive.ofMul χ) := fun χ => by
      have h : ∃ ψ : Γ, ρ (Additive.ofMul ψ) = ρ (Additive.ofMul χ) := ⟨χ, rfl⟩
      simp only [sel, h, ↓reduceDIte]
      exact h.choose_spec
    let f : C → (AddCircle (1 : ℚ) → Circle) := fun x q => sel q x
    have hf : Continuous f := continuous_pi fun q => (sel q).continuous.comp continuous_subtypeVal
    have hinj : Injective f := by
      intro x y hxy
      have hall : ∀ χ : Γ, χ x = χ y := by
        intro χ
        let ψ := sel (ρ (Additive.ofMul χ))
        have hm : χ / ψ ∈ M := by
          change ρ (Additive.ofMul (χ / ψ)) = 0
          rw [ofMul_div, map_sub, hsel, sub_self]
        have e1 := x.property _ hm
        have e2 := y.property _ hm
        have e3 := congrFun hxy (ρ (Additive.ofMul χ))
        change (χ x) / (ψ x) = 1 at e1
        change (χ y) / (ψ y) = 1 at e2
        change ψ x = ψ y at e3
        rw [div_eq_one] at e1 e2
        rw [e1, e2, e3]
      by_contra hne
      have hxy' : (y : A)⁻¹ * x ≠ 1 := by
        intro h
        exact hne (Subtype.ext (inv_mul_eq_one.mp h).symm)
      obtain ⟨χ, hχ⟩ := sep _ hxy'
      apply hχ
      rw [map_mul, map_inv, hall χ, inv_mul_cancel]
    have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
    have hemb : IsEmbedding f := hf.isClosedEmbedding hinj |>.isEmbedding
    have : TopologicalSpace.MetrizableSpace C := hemb.metrizableSpace
    infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_020

-- Source: TbeOp0898/Square.lean
section _Consolidated_021

/-!
# Essentiality of the square in a compact group

Let `G` be a subgroup of a compact Hausdorff group `K`. Call `G` *essential* if it meets every
nontrivial closed normal subgroup of `K` nontrivially (`Essential`). `square_essential`: if `G`
is essential and countably compact, and every nontrivial closed central subgroup of `K × K`
contains a nontrivial compact first-countable subgroup, then `G × G` is essential in `K × K`.

A closed normal subgroup `N` of `K × K` meeting a coordinate axis nontrivially meets `G × G` by
essentiality of `G`. Otherwise `N` is central and both projections are injective on `N`. Take a
nontrivial compact first-countable subgroup `C` of `N`; essentiality of `G` gives an element of
`C` with first coordinate in `G` other than `1`. The elements of `C` with first coordinate in
`G` form a closed subgroup of `C` (a countably compact set has sequentially closed preimages),
and essentiality of `G` applied to its second projection finishes the proof.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and adapted by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A subgroup of a compact group is essential if it meets each nontrivial closed
normal subgroup nontrivially. -/
def Essential {K : Type} [Group K] [TopologicalSpace K] (G : Subgroup K) : Prop :=
  ∀ N : Subgroup K, N.Normal → IsClosed (N : Set K) → N ≠ ⊥ → ∃ x ∈ N, x ∈ G ∧ x ≠ 1

private theorem preimage_closed {C K : Type} [TopologicalSpace C] [SequentialSpace C]
    [TopologicalSpace K] [T2Space K] {B : Set K} (hb : IsCountablyCompact B)
    {f : C → K} (hf : Continuous f) : IsClosed (f ⁻¹' B) := by
  apply IsSeqClosed.isClosed
  intro v c hv hc
  obtain ⟨k, hk, hl⟩ := hb.seq_clusterPt (f ∘ v) (.of_forall hv)
  have eqn : k = f c := eq_of_nhds_neBot
    (ClusterPt.mono hl (hf.continuousAt.tendsto.comp hc)).neBot
  change f c ∈ B
  rwa [← eqn]

private theorem nonbot {K : Type} [Group K] {N : Subgroup K} {x : K} (hx : x ∈ N)
    (hn : x ≠ 1) : N ≠ ⊥ := fun eqn ↦ hn (Subgroup.mem_bot.mp (eqn ▸ hx))

private theorem meet_graph {K : Type} [Group K] [TopologicalSpace K] [T2Space K]
    (G : Subgroup K) (essential : Essential G) (count : IsCountablyCompact (G : Set K))
    (C : Subgroup (K × K)) (hc : IsCompact (C : Set (K × K))) [FirstCountableTopology C]
    (hn : C ≠ ⊥) (central : C ≤ Subgroup.center (K × K))
    (left : ∀ x : C, x.val.1 = 1 → x = 1) (right : ∀ x : C, x.val.2 = 1 → x = 1) :
    ∃ x ∈ C, x ∈ G.prod G ∧ x ≠ 1 := by
  let f := (MonoidHom.fst K K).comp C.subtype
  let g := (MonoidHom.snd K K).comp C.subtype
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have first (x : C) : f x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.fst (Subgroup.mem_center_iff.mp (central x.property) (z, 1))
  have second (x : C) : g x ∈ Subgroup.center K := by
    apply Subgroup.mem_center_iff.mpr
    intro z
    exact congrArg Prod.snd (Subgroup.mem_center_iff.mp (central x.property) (1, z))
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have range_normal : f.range.Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨x, rfl⟩
    exact first x)
  have ex : ∃ x ∈ C, x ≠ 1 := by
    by_contra! h
    exact hn (eq_bot_iff.mpr (fun x hx ↦ Subgroup.mem_bot.mpr (h x hx)))
  obtain ⟨x, hxc, hxn⟩ := ex
  let c : C := ⟨x, hxc⟩
  have hfx : f c ≠ 1 := fun h ↦ hxn (congrArg Subtype.val (left c h))
  obtain ⟨y, ⟨u, hu⟩, hy, hyn⟩ := essential f.range range_normal
    (isCompact_range hf).isClosed (nonbot (show f c ∈ f.range from ⟨c, rfl⟩) hfx)
  let B := G.comap f
  have ub : u ∈ B := (show f u ∈ G by rwa [hu])
  have gu : g u ≠ 1 := fun h ↦ hyn (hu ▸ (right u h ▸ map_one f))
  have bc : IsClosed (B : Set C) := preimage_closed count hf
  have bn : (B.map g).Normal := Subgroup.normal_of_le_center (by
    rintro _ ⟨z, _, rfl⟩
    exact second z)
  obtain ⟨v, ⟨z, hz, hv⟩, hG, hvn⟩ := essential (B.map g) bn (bc.isCompact.image hg).isClosed
    (nonbot (Subgroup.mem_map_of_mem g ub) gu)
  exact ⟨z.val, z.property, ⟨hz, (show g z ∈ G by rwa [hv])⟩,
    fun he ↦ hvn (hv ▸ congrArg Prod.snd he)⟩

/-- If every nontrivial closed central subgroup of `K × K` contains a nontrivial compact
first-countable subgroup, a countably compact essential subgroup of `K` has essential square. -/
theorem square_essential {K : Type} [Group K] [TopologicalSpace K]
    [T2Space K] (G : Subgroup K) (hG : Essential G)
    (hcc : IsCountablyCompact (G : Set K))
    (small : ∀ N : Subgroup (K × K), IsClosed (N : Set (K × K)) →
      N ≤ Subgroup.center (K × K) → N ≠ ⊥ → ∃ C : Subgroup (K × K), C ≤ N ∧ C ≠ ⊥ ∧
        IsCompact (C : Set (K × K)) ∧ FirstCountableTopology C) :
    Essential (G.prod G) := by
  intro N hn hc hne
  let A := N.comap (MonoidHom.inl K K)
  let B := N.comap (MonoidHom.inr K K)
  by_cases ha : A ≠ ⊥
  · obtain ⟨a, h, hg, h1⟩ := hG A (hn.comap _) (hc.preimage
      (continuous_id.prodMk continuous_const)) ha
    exact ⟨(a, 1), h, ⟨hg, G.one_mem⟩, fun he ↦ h1 (congrArg Prod.fst he)⟩
  by_cases hb : B ≠ ⊥
  · obtain ⟨b, h, hg, h1⟩ := hG B (hn.comap _) (hc.preimage
      (continuous_const.prodMk continuous_id)) hb
    exact ⟨(1, b), h, ⟨G.one_mem, hg⟩, fun he ↦ h1 (congrArg Prod.snd he)⟩
  have left (a : K) (h : (a, 1) ∈ N) : a = 1 := Subgroup.mem_bot.mp (not_not.mp ha ▸
    (show a ∈ A from h))
  have right (b : K) (h : (1, b) ∈ N) : b = 1 := Subgroup.mem_bot.mp (not_not.mp hb ▸
    (show b ∈ B from h))
  have cent : N ≤ Subgroup.center (K × K) := by
    intro x hx
    apply Subgroup.mem_center_iff.mpr
    intro y
    have cm (z : K × K) := N.mul_mem (hn.conj_mem x hx z) (N.inv_mem hx)
    apply Prod.ext
    · have mem := cm (y.1, 1)
      change (_, 1 * x.2 * 1⁻¹ * x.2⁻¹) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (left _ mem)))
    · have mem := cm (1, y.2)
      change (1 * x.1 * 1⁻¹ * x.1⁻¹, _) ∈ N at mem
      simp only [one_mul, inv_one, mul_one, mul_inv_cancel] at mem
      exact (mul_inv_eq_iff_eq_mul.mp (mul_inv_eq_one.mp (right _ mem)))
  obtain ⟨C, sub, nontriv, compact, _⟩ := small N hc cent hne
  obtain ⟨x, hx, hg, h1⟩ := meet_graph G hG hcc C compact nontriv (sub.trans cent)
    (fun x h ↦ Subtype.ext (Prod.ext h (right _ (h ▸ sub x.property))))
    (fun x h ↦ Subtype.ext (Prod.ext (left _ (h ▸ sub x.property)) h))
  exact ⟨x, sub hx, hg, h1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end
end _Consolidated_021

-- Source: TbeOp0920/CircleArc.lean
section _Consolidated_022

/-!
# An oriented arc in the torus

The second endpoint winds once around the circle. The first travels over a proper closed arc.
The forward differences of the endpoints stay strictly between zero and half a turn.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

/-- The first endpoint, lifted to an interval inside the open unit interval. -/
noncomputable def red (t : unitInterval) : AddCircle (1 : ℝ) := ↑(1 / 16 + 7 * t.val / 8 : ℝ)

/-- The second endpoint traverses a full turn. -/
noncomputable def blue (t : unitInterval) : AddCircle (1 : ℝ) := ↑(5 / 16 + t.val : ℝ)

/-- Continuity of the shorter coordinate arc. -/
theorem continuous_red : Continuous red := by
  unfold red
  fun_prop

/-- Continuity of the coordinate that traverses the circle. -/
theorem continuous_blue : Continuous blue := by
  unfold blue
  fun_prop

/-- The shorter coordinate arc avoids the point at the cut. -/
theorem red_ne_zero (t : unitInterval) : red t ≠ 0 := by
  have ht := t.property
  intro he
  have ha : (1 / 16 + 7 * t.val / 8 : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [ht.1, ht.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [ht.1]

/-- The longer coordinate visits every point of the circle. -/
theorem surjective_blue : Function.Surjective blue := by
  intro x
  let z := x - (↑(5 / 16 : ℝ) : AddCircle (1 : ℝ))
  let u := AddCircle.equivIco (1 : ℝ) 0 z
  have hu := u.property
  refine ⟨⟨u.val, hu.1, by linarith [hu.2]⟩, ?_⟩
  change (↑(5 / 16 + u.val : ℝ) : AddCircle (1 : ℝ)) = x
  rw [AddCircle.coe_add, show (↑u.val : AddCircle (1 : ℝ)) = z from AddCircle.coe_equivIco]
  dsimp [z]
  abel

private theorem displacement (t : unitInterval) :
    blue t - red t = (↑(1 / 4 + t.val / 8 : ℝ) : AddCircle (1 : ℝ)) := by
  rw [blue, red, ← AddCircle.coe_sub]
  congr 1
  ring

private theorem displacement_sum_ne_zero (s t : unitInterval) :
    (blue s - red s) + (blue t - red t) ≠ 0 := by
  rw [displacement, displacement, ← AddCircle.coe_add]
  intro he
  have ha : (1 / 4 + s.val / 8 + (1 / 4 + t.val / 8) : ℝ) ∈ Ico 0 (0 + 1) := by
    constructor <;> linarith [s.property.1, s.property.2, t.property.1, t.property.2]
  have hz : (0 : ℝ) ∈ Ico 0 (0 + 1) := by simp
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico ha hz).mp he
  linarith [s.property.1, t.property.1]

/-- Reversing either pair never gives another pair from the same arc. -/
theorem no_swap (s t : unitInterval) : ¬(red s = blue t ∧ blue s = red t) := by
  rintro ⟨hs, ht⟩
  apply displacement_sum_ne_zero s t
  rw [hs, ht]
  abel

/-- The endpoints of each pair are distinct. -/
theorem red_ne_blue (t : unitInterval) : red t ≠ blue t := fun h => no_swap t t ⟨h, h.symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0920

end
end _Consolidated_022

-- Source: TbeOp0920/Realization.lean
section _Consolidated_023

/-!
# Prescribing the diametrical pairs of a compatible metric

A nonempty compact relation disjoint from the diagonal of a compact metric space can prescribe
the pairs at maximum distance, up to reversal. A family of continuous real-valued functions
indexed by the relation supplies the metric.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0920

variable {X : Type} [MetricSpace X]

/-- Give a compact metrizable space a compatible metric whose diametrical pairs are exactly the
members of a prescribed compact relation and their reversals. -/
theorem realize_relation [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K)
    (hne : K.Nonempty) (hdiag : ∀ p ∈ K, p.1 ≠ p.2) :
    ∃ (Y : Type) (_ : MetricSpace Y) (e : X ≃ₜ Y) (r : ℝ), 0 < r ∧
      ∀ x y : X, r ≤ dist (e x) (e y) ↔ (x, y) ∈ K ∨ (y, x) ∈ K := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : Nonempty K := hne.to_subtype
  have : Nonempty (X × X) := hne.to_subtype.map Subtype.val
  obtain ⟨p, -, hmax⟩ := isCompact_univ.exists_isMaxOn
    (s := (univ : Set (X × X))) univ_nonempty
    (continuous_fst.dist continuous_snd).continuousOn
  let r := dist p.1 p.2 + 1
  have hr : 0 < r := by dsimp [r]; positivity
  have hbound (x y : X) : dist x y < r :=
    ((show dist x y ≤ dist p.1 p.2 from hmax (mem_univ (x, y)))).trans_lt (by dsimp [r]; linarith)
  have hden (x : X) (k : K) : 0 < dist x k.val.1 + dist x k.val.2 := by
    rcases eq_or_ne x k.val.1 with eq | ne
    · simpa [eq] using dist_pos.mpr (hdiag k.val k.property)
    · exact add_pos_of_pos_of_nonneg (dist_pos.mpr ne) dist_nonneg
  let u : C(X × K, ℝ) := {
    toFun := fun q =>
      r * (dist q.1 q.2.val.1 / (dist q.1 q.2.val.1 + dist q.1 q.2.val.2))
    continuous_toFun := by
      have h₁ : Continuous fun q : X × K => dist q.1 q.2.val.1 := by fun_prop
      have h₂ : Continuous fun q : X × K => dist q.1 q.2.val.2 := by fun_prop
      exact continuous_const.mul (h₁.div (h₁.add h₂) (fun q => (hden q.1 q.2).ne')) }
  have ub (x : X) (k : K) : 0 ≤ u (x, k) ∧ u (x, k) ≤ r := by
    refine ⟨mul_nonneg hr.le (div_nonneg dist_nonneg (hden x k).le), ?_⟩
    exact mul_le_of_le_one_right hr.le 
      ((div_le_one (hden x k)).2 (le_add_of_nonneg_right dist_nonneg))
  have uz (x : X) (k : K) : u (x, k) = 0 ↔ x = k.val.1 := by
    change r * (dist x k.val.1 / _) = 0 ↔ _
    simp [hr.ne', (hden x k).ne']
  have ur (x : X) (k : K) : u (x, k) = r ↔ x = k.val.2 := by
    change r * (dist x k.val.1 / _) = r ↔ _
    rw [mul_eq_left₀ hr.ne', div_eq_one_iff_eq (hden x k).ne']
    simp
  let g (x : X) := (x, u.curry x)
  let e : X ≃ₜ range g := (isEmbedding_graph u.curry.continuous).toHomeomorph
  refine ⟨range g, inferInstance, e, r, hr, fun x y => ?_⟩
  change r ≤ max (dist x y) (dist (u.curry x) (u.curry y)) ↔ _
  rw [le_max_iff, or_iff_right (hbound x y).not_ge]
  constructor
  · intro h
    have hex : ∃ k : K, r ≤ dist (u (x, k)) (u (y, k)) := by
      by_contra! hlt
      exact h.not_gt ((ContinuousMap.dist_lt_iff hr).2 hlt)
    obtain ⟨k, hk⟩ := hex
    rw [Real.dist_eq, le_abs] at hk
    obtain ⟨hx₀, hx₁⟩ := ub x k
    obtain ⟨hy₀, hy₁⟩ := ub y k
    rcases hk with hxy | hyx
    · right
      rw [(ur x k).mp (by linarith), (uz y k).mp (by linarith)]
      exact k.property
    · left
      rw [(uz x k).mp (by linarith), (ur y k).mp (by linarith)]
      exact k.property
  · have step (a b : X) (h : (a, b) ∈ K) : r ≤ dist (u.curry a) (u.curry b) := by
      let k : K := ⟨(a, b), h⟩
      have hle := ContinuousMap.dist_apply_le_dist (f := u.curry a) (g := u.curry b) k
      simpa only [ContinuousMap.curry_apply, (uz a k).mpr rfl, (ur b k).mpr rfl,
        Real.dist_eq, zero_sub, abs_neg, abs_of_pos hr] using hle
    rintro (h | h)
    · exact step x y h
    · simpa only [dist_comm (u.curry y)] using step y x h

/-- If a compact relation misses its transpose and a point in the first coordinate, then every
connected set of pairs sufficiently near maximum separation misses that point in one projection. -/
theorem orientation_threshold [CompactSpace X] (K : Set (X × X)) (hK : IsCompact K) (o : X)
    (hmiss : ∀ p ∈ K, p.1 ≠ o) (hrev : ∀ p ∈ K, p.swap ∉ K) (g : X × X → ℝ)
    (hg : Continuous g) {r : ℝ} (hr : 0 < r)
    (hfar : ∀ p, r ≤ g p → p ∈ K ∨ p.swap ∈ K) :
    ∃ δ : ℝ, 0 < δ ∧ δ < r ∧ ∀ Z : Set (X × X), IsPreconnected Z →
      (∀ p ∈ Z, δ ≤ g p) → (∀ p ∈ Z, p.1 ≠ o) ∨ (∀ p ∈ Z, p.2 ≠ o) := by
  let L := Prod.swap '' K
  have hL : IsCompact L := hK.image continuous_swap
  have hd : Disjoint K L := by
    refine disjoint_left.mpr ?_
    rintro _ hp ⟨q, hq, rfl⟩
    exact hrev q hq hp
  obtain ⟨U, T, hoU, hoT, hKU, hLT, hdUT⟩ := normal_separation hK.isClosed hL.isClosed hd
  let V := U ∩ {p : X × X | p.1 ≠ o}
  let W := T ∩ {p : X × X | p.2 ≠ o}
  have hoV : IsOpen V := hoU.inter (isOpen_ne_fun continuous_fst continuous_const)
  have hoW : IsOpen W := hoT.inter (isOpen_ne_fun continuous_snd continuous_const)
  have hs : IsCompact (V ∪ W)ᶜ := (hoV.union hoW).isClosed_compl.isCompact
  have hne : (V ∪ W)ᶜ.Nonempty := ⟨(o, o), fun h => h.elim (fun v => v.2 rfl)
    (fun w => w.2 rfl)⟩
  obtain ⟨p, hp, hmax⟩ := hs.exists_isMaxOn hne hg.continuousOn
  have hlt : g p < r := by
    by_contra! h
    rcases hfar p h with hk | hk
    · exact hp (Or.inl ⟨hKU hk, hmiss p hk⟩)
    · exact hp (Or.inr ⟨hLT ⟨p.swap, hk, rfl⟩, hmiss p.swap hk⟩)
  obtain ⟨δ, hd₁, hd₂⟩ := exists_between (max_lt hr hlt)
  refine ⟨δ, (le_max_left _ _).trans_lt hd₁, hd₂, fun Z hZ hsep => ?_⟩
  have hc : Z ⊆ V ∪ W := by
    intro q hq
    by_contra hbad
    have hle : g q ≤ g p := hmax hbad
    exact (not_lt_of_ge (hsep q hq)) (hle.trans_lt ((le_max_right _ _).trans_lt hd₁))
  have hdisj : Disjoint V W := hdUT.mono inter_subset_left inter_subset_left
  exact (hZ.subset_or_subset hoV hoW hdisj hc).imp (fun h p hp => (h hp).2)
    (fun h p hp => (h hp).2)

end TopologyByExample.OpenProblems.Solutions.TbeOp0920

end
end _Consolidated_023

-- Source: TbeOp1778/Fusion.lean
section _Consolidated_024

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Fusion`
-/

end _Consolidated_024

-- Source: TbeOp1778/Moves.lean
section _Consolidated_025

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Moves`
-/

end _Consolidated_025

-- Source: TbeOp1778/Scale.lean
section _Consolidated_026

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Scale`
-/

end _Consolidated_026

-- Source: TbeOp1852/Bridge.lean
section _Consolidated_027

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.WellFilteredBridge`
-/

end _Consolidated_027

-- Source: TbeOp4583/PuncturedLoops.lean
section _Consolidated_028

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.PuncturedLoops`
-/

end _Consolidated_028

-- Source: TbeOp4890/Sober.lean
section _Consolidated_029

/-!
# Thin wrapper re-exporting `FirstCountableWellFilteredSober` for TBE-OP-4890
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4890

/-- Every first-countable well-filtered space is quasi-sober. -/
theorem quasiSober_of_firstCountable_of_wellFiltered {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [WellFilteredSpace X] : QuasiSober X :=
  TopologyByExample.FirstCountableWellFilteredSober.quasiSober_of_firstCountable_of_wellFiltered

end TopologyByExample.OpenProblems.Solutions.TbeOp4890

end
end _Consolidated_029

-- Source: TbeOp4927/Basic.lean
section _Consolidated_030

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic`
-/

end _Consolidated_030

-- Source: TbeOp4927/Rigid.lean
section _Consolidated_031

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid`
-/

end _Consolidated_031
