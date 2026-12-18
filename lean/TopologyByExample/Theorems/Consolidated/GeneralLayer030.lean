/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Operator.Banach
public import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
public import Mathlib.Combinatorics.Compactness
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.RingTheory.AlgebraicIndependent.Transcendental
public import Mathlib.Topology.Algebra.Group.Units
public import Mathlib.Topology.Algebra.GroupCompletion
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer030`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineMinimality/Motion.lean
section _Consolidated_001

/-!
# Norm topology on the real affine group

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
variable (H : Type*) [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The affine group with coordinates its translation and its invertible linear part. -/
def Motion := H × (H →L[ℝ] H)ˣ
variable {H}
namespace Motion
/-- The translation part. -/
abbrev shift (x : Motion H) : H := x.1
/-- The invertible linear part. -/
abbrev operator (x : Motion H) : (H →L[ℝ] H)ˣ := x.2
/-- Apply just the linear part to a vector. -/
abbrev act (x : Motion H) (v : H) : H := (x.operator : H →L[ℝ] H) v
lemma motion_ext {x y : Motion H} (ha : x.shift = y.shift)
    (hb : x.operator = y.operator) : x = y :=
  Prod.ext ha hb
noncomputable instance : Group (Motion H) where
  one := (0,1)
  mul x y := (x.shift + x.act y.shift, x.operator * y.operator)
  inv x := (-(x.operator⁻¹.val : H →L[ℝ] H) x.shift, x.operator⁻¹)
  mul_assoc x y z := by
    apply motion_ext
    · change (x.shift + x.act y.shift) + x.act (y.act z.shift) =
          x.shift + x.act (y.shift + y.act z.shift)
      simp only [act, map_add, add_assoc]
    · exact mul_assoc ..
  one_mul x := motion_ext (zero_add _) (one_mul _)
  mul_one x := motion_ext (by change x.shift + x.operator.val 0 = x.shift; simp) (mul_one _)
  inv_mul_cancel x := motion_ext (neg_add_cancel _) (inv_mul_cancel _)
noncomputable instance : TopologicalSpace (Motion H) :=
  inferInstanceAs (TopologicalSpace (H × (H →L[ℝ] H)ˣ))
lemma continuous_shift : Continuous (shift : Motion H → H) := continuous_fst
lemma continuous_operator : Continuous (operator : Motion H → _) := continuous_snd
lemma continuous_linear : Continuous (fun x : Motion H => x.operator.val) :=
  Units.continuous_val.comp continuous_operator
noncomputable instance : IsTopologicalGroup (Motion H) where
  continuous_mul := by
    change Continuous (fun p : Motion H × Motion H =>
      (p.1.shift + p.1.act p.2.shift, p.1.operator * p.2.operator))
    refine Continuous.prodMk ?_ ((continuous_operator.comp continuous_fst).mul
      (continuous_operator.comp continuous_snd))
    exact (continuous_shift.comp continuous_fst).add
      ((continuous_linear.comp continuous_fst).clm_apply (continuous_shift.comp continuous_snd))
  continuous_inv := by
    change Continuous (fun x : Motion H =>
      (-((x.operator⁻¹.val : H →L[ℝ] H) x.shift), x.operator⁻¹))
    refine Continuous.prodMk ?_ continuous_operator.inv
    exact ((Units.continuous_val.comp continuous_operator.inv).clm_apply continuous_shift).neg
variable [CompleteSpace H]
/-- The affine coordinates, with the invertible maps given the operator-norm subspace topology. -/
noncomputable def coordinates : Motion H ≃ₜ H × {A : H →L[ℝ] H // Bijective A} :=
  (Homeomorph.refl H).prodCongr <|
    ((Units.isOpenEmbedding_val (R := H →L[ℝ] H)).toIsEmbedding.toHomeomorph).trans <|
    Homeomorph.setCongr (show Set.range (Units.val : (H →L[ℝ] H)ˣ → _) =
        {A : H →L[ℝ] H | Bijective A} by
      ext A
      exact ContinuousLinearMap.isUnit_iff_bijective (f := A))
@[simp] lemma coordinates_shift (x : Motion H) : (coordinates x).1 = x.shift := rfl
@[simp] lemma coordinates_operator (x : Motion H) : (coordinates x).2.val = x.operator.val := rfl
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end

end _Consolidated_001

-- Source: SeparateContinuity/Basic.lean
section _Consolidated_002

/-!
# Accumulation of open sets, Baire spaces and `Δ`-nonmeager spaces

A sequence of sets `M n` *accumulates* at a point `p` if every neighbourhood of `p` meets `M n`
for infinitely many `n`. We say that a space has *open accumulation* (`HasOpenAccumulation`) if
every sequence of nonempty open sets accumulates at some point; this is one of the standard
equivalent forms of feeble compactness, and it is all of feeble compactness that the arguments
below use.

A space `X` is `Δ`-nonmeager (`DeltaNonmeager`) if for every assignment `P` of a neighbourhood
`P x` to each point `x` there is a nonempty open set `W` such that any two nonempty open subsets
`A`, `B` of `W` contain points `a ∈ A`, `b ∈ B` with `b ∈ P a`. Equivalently: the set of pairs
`(x, y)` with `y ∈ P x` is dense in `W × W`. This is Reznichenko's definition, in the form used
in his preprint arXiv:2611.04891. His *Continuity of the inverse* uses instead, under the name
`Δ`-Baire, the stronger condition `W × W ⊆ P` for a semi-neighbourhood `P` of the diagonal; he
notes that for homogeneous spaces, in particular for groups, the two classes coincide. Below we
work only with the density form. Its role is that a group which is `Δ`-nonmeager as a space has
much better continuity of its operations.

## Main results

* `HasOpenAccumulation.baireSpace`: a regular space with open accumulation is a Baire space.
* `HasOpenAccumulation.deltaNonmeager`: a nonempty regular space with open accumulation is
  `Δ`-nonmeager.
* `DeltaNonmeager.of_homeomorph`: being `Δ`-nonmeager is a topological property.

## References

* E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
  in separable semitopological groups*, arXiv:2611.04891v2 (2026), preprint: Lemmas 2.1, 2.2 and
  Proposition 2.3 (read directly). Our proof of `baireSpace` is that of Lemma 2.2.
* E. Reznichenko, *Continuity of the inverse*, Moscow Univ. Math. Bull. 77 (2022) 199–203
  (arXiv:2106.01803), Theorem 2 and Proposition 1 (read directly). The proof of
  `deltaNonmeager` adapts the argument of Theorem 2 to the density form of the definition, with
  the game replaced by an explicit sequence; this adaptation was written for this development.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SeparateContinuity

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A sequence of sets `M` *accumulates* at `p` if every neighbourhood of `p` meets `M n` for
arbitrarily large `n`. -/
def AccumulatesAt (M : ℕ → Set X) (p : X) : Prop :=
  ∀ O ∈ 𝓝 p, ∀ N : ℕ, ∃ n, N ≤ n ∧ (O ∩ M n).Nonempty

/-- A space has *open accumulation* if every sequence of nonempty open sets accumulates at some
point (one of the equivalent forms of feeble compactness). -/
def HasOpenAccumulation (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ M : ℕ → Set X, (∀ n, IsOpen (M n)) → (∀ n, (M n).Nonempty) → ∃ p, AccumulatesAt M p

/-- A space is *`Δ`-nonmeager* if for every neighbourhood assignment `P` there is a nonempty open
set `W` such that any two nonempty open subsets `A`, `B` of `W` contain points `a ∈ A` and
`b ∈ B` with `b ∈ P a`. -/
def DeltaNonmeager (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ P : X → Set X, (∀ x, P x ∈ 𝓝 x) → ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
    ∀ A B : Set X, IsOpen A → IsOpen B → A.Nonempty → B.Nonempty → A ⊆ W → B ⊆ W →
      ∃ a ∈ A, ∃ b ∈ B, b ∈ P a

/-- If a sequence accumulates at `p` and its terms from some index on lie in `B`, then `p` lies in
the closure of `B`. -/
theorem AccumulatesAt.mem_closure {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p) {B : Set X}
    {m : ℕ} (hB : ∀ k, m ≤ k → M k ⊆ B) : p ∈ closure B := by
  rw [mem_closure_iff_nhds]
  intro O hO
  obtain ⟨n, hn, x, hxO, hxM⟩ := h O hO m
  exact ⟨x, hxO, hB n hn hxM⟩

/-- In a regular space, every nonempty open set contains a nonempty open set whose closure lies
inside it. -/
theorem exists_open_nonempty_closure_subset [RegularSpace X] {U : Set X} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  refine ⟨interior t, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 ht⟩, ?_⟩
  exact (closure_minimal interior_subset htc).trans htU

/-- The nonempty open subsets of `X`, as a type (used to build sequences by recursion). -/
abbrev NonemptyOpen (X : Type*) [TopologicalSpace X] : Type _ :=
  {U : Set X // IsOpen U ∧ U.Nonempty}

/-- An antitone sequence accumulating at `p` has `p` in the closure of each term. -/
theorem AccumulatesAt.mem_closure_of_antitone {M : ℕ → Set X} {p : X} (h : AccumulatesAt M p)
    (hM : Antitone M) (n : ℕ) : p ∈ closure (M n) :=
  h.mem_closure fun _ hk => hM hk

/-- **Reznichenko, Lemma 2.2.** A regular space with open accumulation is a Baire space. -/
theorem HasOpenAccumulation.baireSpace [RegularSpace X] (h : HasOpenAccumulation X) :
    BaireSpace X := by
  refine ⟨fun E hEo hEd => ?_⟩
  rw [dense_iff_inter_open]
  intro W₀ hW₀ hW₀ne
  -- shrink: from a nonempty open `W` and an index `n` get a nonempty open set whose closure lies
  -- in `W ∩ E n`
  have step : ∀ (W : NonemptyOpen X) (n : ℕ), ∃ W' : NonemptyOpen X,
      closure W'.val ⊆ W.val ∩ E n := by
    intro W n
    obtain ⟨V, hVo, hVne, hV⟩ := exists_open_nonempty_closure_subset
      (W.property.1.inter (hEo n)) ((hEd n).inter_open_nonempty W.val W.property.1 W.property.2)
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose F hF using step
  let S : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨W₀, hW₀, hW₀ne⟩ (fun k W => F W k) n
  have hS : ∀ n, closure (S (n + 1)).val ⊆ (S n).val ∩ E n := fun n => hF (S n) n
  have hanti : Antitone fun n => (S n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hS n).trans inter_subset_left)
  obtain ⟨p, hp⟩ := h (fun n => (S n).val) (fun n => (S n).property.1)
    (fun n => (S n).property.2)
  refine ⟨p, ?_, mem_iInter.2 fun n => ?_⟩
  · have := (hS 0) (hp.mem_closure_of_antitone hanti 1)
    exact this.1
  · exact ((hS n) (hp.mem_closure_of_antitone hanti (n + 1))).2

/-- **Nonempty regular spaces with open accumulation are `Δ`-nonmeager** (after Reznichenko,
*Continuity of the inverse*, Theorem 2 and Proposition 1). -/
theorem HasOpenAccumulation.deltaNonmeager [RegularSpace X] [Nonempty X]
    (h : HasOpenAccumulation X) : DeltaNonmeager X := by
  intro P hP
  by_contra! H
  -- `H`: every nonempty open `W` contains nonempty open `A`, `B` with `b ∉ P a` on `A × B`
  have step : ∀ W : NonemptyOpen X, ∃ A B : NonemptyOpen X, A.val ⊆ W.val ∧ B.val ⊆ W.val ∧
      ∀ a ∈ A.val, ∀ b ∈ B.val, b ∉ P a := by
    intro W
    obtain ⟨A, B, hA, hB, hAne, hBne, hAW, hBW, hAB⟩ := H W.val W.property.1 W.property.2
    exact ⟨⟨A, hA, hAne⟩, ⟨B, hB, hBne⟩, hAW, hBW, hAB⟩
  choose FA FB hFA hFB hFAB using step
  have shrink : ∀ W : NonemptyOpen X, ∃ W' : NonemptyOpen X, closure W'.val ⊆ (FA W).val := by
    intro W
    obtain ⟨V, hVo, hVne, hV⟩ :=
      exists_open_nonempty_closure_subset (FA W).property.1 (FA W).property.2
    exact ⟨⟨V, hVo, hVne⟩, hV⟩
  choose G hG using shrink
  let O : ℕ → NonemptyOpen X := fun n => Nat.rec ⟨univ, isOpen_univ, univ_nonempty⟩
    (fun _ W => G W) n
  have hO : ∀ n, closure (O (n + 1)).val ⊆ (FA (O n)).val := fun n => hG (O n)
  have hanti : Antitone fun n => (O n).val := by
    refine antitone_nat_of_succ_le fun n => ?_
    exact subset_closure.trans ((hO n).trans (hFA (O n)))
  obtain ⟨p, hp⟩ := h (fun n => (FB (O n)).val) (fun n => (FB (O n)).property.1)
    (fun n => (FB (O n)).property.2)
  have hpA : ∀ n, p ∈ (FA (O n)).val := by
    intro n
    refine hO n (hp.mem_closure (m := n + 1) fun k hk => ?_)
    exact (hFB (O k)).trans (hanti hk)
  obtain ⟨n, -, b, hbP, hbB⟩ := hp (P p) (hP p) 0
  exact hFAB (O n) p (hpA n) b hbB hbP

/-- Being `Δ`-nonmeager is preserved by homeomorphisms. -/
theorem DeltaNonmeager.of_homeomorph (e : X ≃ₜ Y) (h : DeltaNonmeager X) : DeltaNonmeager Y := by
  intro P hP
  obtain ⟨W, hWo, hWne, hW⟩ := h (fun x => e ⁻¹' P (e x)) fun x =>
    e.continuous.continuousAt.preimage_mem_nhds (hP (e x))
  refine ⟨e '' W, e.isOpenMap W hWo, hWne.image e, ?_⟩
  intro A B hA hB hAne hBne hAW hBW
  obtain ⟨a, ha, b, hb, hab⟩ := hW (e ⁻¹' A) (e ⁻¹' B) (hA.preimage e.continuous)
    (hB.preimage e.continuous) (hAne.preimage e.surjective) (hBne.preimage e.surjective)
    (fun x hx => by simpa using hAW hx) (fun x hx => by simpa using hBW hx)
  exact ⟨e a, ha, e b, hb, hab⟩

end TopologyByExample.SeparateContinuity

end

end _Consolidated_002

-- Source: TbeOp0328/Independence.lean
section _Consolidated_003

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
    simpa only [ht.coe_toFinset] using this ht.toFinset
  intro s
  induction s using Finset.induction_on_max with
  | empty =>
    have : IsEmpty ((∅ : Finset J) : Set J) := by simp only [Finset.coe_empty, isEmpty_coe_sort]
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

end _Consolidated_003

-- Source: TbeOp0361/Whitman.lean
section _Consolidated_004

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
    simp only [dist', hrs, ↓reduceIte]

lemma dist'_sib (r : S.Req) (i j : Idx) :
    S.dist' (.inr (r, i)) (.inr (r, j)) = tab r.a r.b i j := by
  simp only [dist', ↓reduceIte]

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
    · simp only [dist', gen, anc, S.dist_self, off, Std.le_refl, sup_of_le_left]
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
  simp only [extend, dist', gen, anc, off, bot_le, sup_of_le_left]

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
    ⟨fun x => by simp only [S.dist_self, bot_le], fun {x y} h => (S.dist_comm y x).le.trans h,
      fun {x y z} h₁ h₂ => (S.dist_triangle x y z).trans (sup_le h₁ h₂)⟩

@[simp]
lemma ball_apply (a : M) (x y : S.carrier) : S.ball a x y ↔ S.dist x y ≤ a := Iff.rfl

lemma ball_inf (a b : M) : S.ball (a ⊓ b) = S.ball a ⊓ S.ball b := by
  ext x y
  simp only [ball_apply, le_inf_iff, Setoid.inf_iff_and]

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
  exact ⟨fun hxy => h x y (le_bot_iff.1 hxy), fun hxy => by subst hxy; simp only [Setoid.refl]⟩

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
  dist_self x := by simp only [↓reduceIte]
  dist_comm x y := by
    by_cases h : x = y
    · simp only [h, ↓reduceIte]
    · simp only [h, ↓reduceIte, Ne.symm h, sup_comm]
  dist_triangle x y z := by
    by_cases hxz : x = z
    · simp only [hxz, ↓reduceIte, bot_le]
    by_cases hxy : x = y
    · subst hxy; simp only [hxz, ↓reduceIte, bot_le, sup_of_le_right, Std.le_refl]
    by_cases hyz : y = z
    · subst hyz; simp only [hxy, ↓reduceIte, bot_le, sup_of_le_left, Std.le_refl]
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

end _Consolidated_004

-- Source: TbeOp0461/Words.lean
section _Consolidated_005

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
  simp only [flipL, Bool.not_not, Prod.mk.eta]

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
    | nil => simp only [List.head?_nil, reduceCtorEq] at a₁
    | cons _ _ => simpa only [List.cons_append, List.head?_cons, Option.some.injEq] using a₁
  · rcases L₂.eq_nil_or_concat with h | ⟨L, x, rfl⟩
    · subst h; simp only [List.head?_nil, reduceCtorEq] at a₂
    · simpa only [List.concat_eq_append, ← List.append_assoc, List.getLast?_append,
        List.getLast?_singleton, Option.some_or, Option.some.injEq] using b₂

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
  simp only [IsSeg, IsReduced.nil, List.head?_nil, reduceCtorEq, List.getLast?_nil, and_self,
      and_false] at s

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
    simp only [headL, h1, OfNat.ofNat_ne_zero, ↓reduceIte, OfNat.ofNat_ne_one, Fin.isValue, h,
        ne_eq, Prod.mk.injEq, one_ne_zero, and_true, not_false_eq_true, h2, Bool.true_eq_false,
        and_false, and_self]
  · have h1 : (k - 1) % 3 = 0 := by omega
    have h2 : (k + 1) % 3 = 2 := by omega
    simp only [headL, h1, ↓reduceIte, Fin.isValue, h, one_ne_zero, ne_eq, Prod.mk.injEq,
        Bool.true_eq_false, and_false, not_false_eq_true, h2, OfNat.ofNat_ne_zero,
        OfNat.ofNat_ne_one, zero_ne_one, Bool.false_eq_true, and_self, and_true]
  · have h1 : (k - 1) % 3 = 1 := by omega
    have h2 : (k + 1) % 3 = 0 := by omega
    simp only [headL, h1, one_ne_zero, ↓reduceIte, Fin.isValue, h, OfNat.ofNat_ne_zero,
        OfNat.ofNat_ne_one, ne_eq, Prod.mk.injEq, zero_ne_one, Bool.false_eq_true, and_self,
        not_false_eq_true, h2, and_true, and_false]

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
  simp only [baseExp, hk, ↓reduceIte, Int.ofNat_toNat, sup_eq_left]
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
    simpa only [Fin.isValue, flipL, Bool.not_true] using hc.invRev
  refine (hc.append s ?_).append hc' ?_
  · simpa only [flipL, Fin.isValue, Bool.not_true, ne_eq] using hh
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
      · simp only [hm, Fin.isValue, List.replicate_succ, List.head?_cons]
      · simp only [hm, Fin.isValue, List.replicate_succ', List.getLast?_append,
          List.getLast?_singleton, Option.some_or]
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
    simpa only [Fin.isValue, flipL, Bool.not_not, Prod.mk.eta, Bool.not_true] using this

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

end _Consolidated_005

-- Source: TbeOp0898/Completion.lean
section _Consolidated_006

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
    simpa only [inv_mul_cancel, mul_inv_cancel] using this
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
    simpa only [mul_one, inv_one] using this
  obtain ⟨B₁, hB₁, T, hT, hBT⟩ := mem_prod_iff.mp (hc hU)
  obtain ⟨B₂, hB₂, B₃, hB₃, hB23⟩ := mem_prod_iff.mp hT
  set B := B₁ ∩ B₂ ∩ B₃ with hBdef
  have hB : B ∈ 𝓝 (1 : G) := inter_mem (inter_mem hB₁ hB₂) hB₃
  have hBU : ∀ a ∈ B, ∀ b ∈ B, ∀ c ∈ B, a * b * c⁻¹ ∈ U := fun a ha b hb c hc =>
    hBT (mk_mem_prod ha.1.1 (hB23 (mk_mem_prod hb.1.2 hc.2)))
  choose g v hv hgv using hbad
  have hconj : ∀ c : G, Tendsto (fun y => c * y * c⁻¹) (𝓝 1) (𝓝 1) := fun c => by
    have := (show Continuous fun y : G => c * y * c⁻¹ by fun_prop).tendsto 1
    simpa only [mul_one, mul_inv_cancel] using this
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
  exact ⟨(u i)⁻¹ * u m, hclose, by simp only [smul_eq_mul, mul_inv_cancel_left]⟩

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

end _Consolidated_006

-- Source: TbeOp1927/Hausdorff.lean
section _Consolidated_007

/-!
# Lindelöf Hausdorff paratopological groups have countable Hausdorff number

Let `L` be a Hausdorff paratopological group (multiplication jointly continuous) that is a
Lindelöf space, and let `U` be an open neighbourhood of `1`. We show that there is a countable
family `(W k)` of open neighbourhoods of `1` such that every `y` with `y ∈ W k * (W k)⁻¹` for all
`k` lies in `U`. In M. Tkachenko's terminology the *Hausdorff number* `Hs L` is countable; this
is stated in M. Tkachenko, *Topology Appl.* 156 (2009), Proposition 2.4, and quoted in
M. Tkachenko's 2019 report in *Questions Answers Gen. Topology* 37. We did not read the 2009
paper: the argument below is a reconstruction (outlined in a literature report written with
OpenAI Codex), not taken from it.

For `x ∉ U`, the Hausdorff property gives an open `V ∋ 1` with `x V ∩ V = ∅`, and joint
continuity gives an open `W ∋ 1` with `W W ⊆ V`; then no point of `x W` lies in `W W⁻¹`.
The closed set `Uᶜ` is Lindelöf, so countably many of the open sets `x W` cover it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1927

open Set Filter Topology

universe u

variable {L : Type u} [Group L] [TopologicalSpace L]

/-- In a Hausdorff group with jointly continuous multiplication, a point `x ≠ 1` has an open
neighbourhood `W` of `1` such that no point of `x W` lies in `W W⁻¹`. -/
theorem exists_nhd_not_mem_mul_inv [T2Space L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {x : L} (hx : x ≠ 1) :
    ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, x * w * b ≠ a := by
  obtain ⟨P, Q, hP, hQ, hxP, h1Q, hPQ⟩ := t2_separation hx
  have hleft : Continuous fun z : L => x * z := hL.comp (continuous_const.prodMk continuous_id)
  set V : Set L := Q ∩ (fun z => x * z) ⁻¹' P with hV
  have hVo : IsOpen V := hQ.inter (hP.preimage hleft)
  have h1V : (1 : L) ∈ V := ⟨h1Q, by simpa only [mem_preimage, mul_one] using hxP⟩
  have hmem : (fun p : L × L => p.1 * p.2) ⁻¹' V ∈ 𝓝 ((1 : L), (1 : L)) :=
    hL.continuousAt.preimage_mem_nhds (by simpa only [mul_one] using hVo.mem_nhds h1V)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hmem
  refine ⟨interior (u ∩ v), isOpen_interior,
    mem_interior_iff_mem_nhds.2 (inter_mem hu hv), ?_⟩
  intro w hw a ha b hb hab
  have hw' := interior_subset hw
  have ha' := interior_subset ha
  have hb' := interior_subset hb
  have hwb : w * b ∈ V := huv (mk_mem_prod hw'.1 hb'.2)
  have ha1 : a * 1 ∈ V := huv (mk_mem_prod ha'.1 (mem_of_mem_nhds hv))
  rw [mul_one] at ha1
  have hxP' : x * (w * b) ∈ P := hwb.2
  rw [← mul_assoc, hab] at hxP'
  exact hPQ.ne_of_mem hxP' ha1.1 rfl

/-- **Countable Hausdorff number.** In a Lindelöf Hausdorff group with jointly continuous
multiplication, every open neighbourhood `U` of `1` admits a countable family `W` of open
neighbourhoods of `1` such that `⋂ k, W k * (W k)⁻¹ ⊆ U` (stated with `y * b = a` in place of
`y = a * b⁻¹`). -/
theorem exists_countable_mul_inv_subset [T2Space L] [LindelofSpace L]
    (hL : Continuous fun p : L × L => p.1 * p.2) {U : Set L} (hU : IsOpen U) (h1U : (1 : L) ∈ U) :
    ∃ (κ : Type u) (_ : Countable κ) (W : κ → Set L), (∀ k, IsOpen (W k) ∧ (1 : L) ∈ W k) ∧
      ∀ y : L, (∀ k, ∃ a ∈ W k, ∃ b ∈ W k, y * b = a) → y ∈ U := by
  have hW : ∀ x : (Uᶜ : Set L), ∃ W : Set L, IsOpen W ∧ (1 : L) ∈ W ∧
      ∀ w ∈ W, ∀ a ∈ W, ∀ b ∈ W, (x : L) * w * b ≠ a := fun x =>
    exists_nhd_not_mem_mul_inv hL (fun h => x.property (h ▸ h1U))
  choose W hWo hW1 hWx using hW
  have hinv : ∀ x : L, Continuous fun z : L => x⁻¹ * z := fun x =>
    hL.comp (continuous_const.prodMk continuous_id)
  obtain ⟨r, hr, hcover⟩ := hU.isClosed_compl.isLindelof.elim_countable_subcover
    (fun x : (Uᶜ : Set L) => (fun z => (x : L)⁻¹ * z) ⁻¹' W x)
    (fun x => (hWo x).preimage (hinv x))
    (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, by simpa using hW1 ⟨x, hx⟩⟩)
  have : Countable r := hr.to_subtype
  refine ⟨r, inferInstance, fun k => W k, fun k => ⟨hWo k, hW1 k⟩, ?_⟩
  intro y hy
  by_contra hyU
  obtain ⟨x, hxr, hyx⟩ := mem_iUnion₂.1 (hcover hyU)
  obtain ⟨a, ha, b, hb, hab⟩ := hy ⟨x, hxr⟩
  refine hWx x _ hyx a ha b hb ?_
  simpa only [mul_inv_cancel_left] using hab

end TopologyByExample.OpenProblems.Solutions.TbeOp1927

end

end _Consolidated_007

-- Source: TbeOp2252/Refinement.lean
section _Consolidated_008

/-!
# Adjoining a closed set to a compact space

Every open cover in the finer topology covers the complement with finitely many members.
If the adjoined closed set was countably compact, the full space remains countably compact.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2252

variable {K : Type*} [TopologicalSpace K]

/-- A copy of the space in which the set `A` is declared closed. -/
structure Adjoined (A : Set K) where
  /-- The underlying point. -/
  val : K

namespace Adjoined

variable {A : Set K}

/-- The topology generated by the original opens and the complement of the adjoined set. -/
instance : TopologicalSpace (Adjoined A) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ x.val ∈ V ∧
    ∀ y : Adjoined A, y.val ∈ V → (x.val ∈ A ∨ y.val ∉ A) → y ∈ U
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ => trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨B, hB, hxB, hBU⟩ := hU x hx.1
    obtain ⟨C, hC, hxC, hCV⟩ := hV x hx.2
    exact ⟨B ∩ C, hB.inter hC, ⟨hxB, hxC⟩,
      fun y hy h => ⟨hBU y hy.1 h, hCV y hy.2 h⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hUS, hxU⟩ := hx
    obtain ⟨V, hV, hxV, ho⟩ := hS U hUS x hxU
    exact ⟨V, hV, hxV, fun y hy h => mem_sUnion_of_mem (ho y hy h) hUS⟩

/-- Every old open set remains open. -/
theorem continuous_val : Continuous (val : Adjoined A → K) := by
  refine continuous_def.mpr fun U hU x hx => ?_
  exact ⟨U, hU, hx, fun _ hy _ => hy⟩

/-- The complement of the adjoined set is open. -/
theorem isOpen_outside : IsOpen {x : Adjoined A | x.val ∉ A} := by
  intro x hx
  exact ⟨univ, isOpen_univ, trivial, fun _ _ h => h.resolve_left hx⟩

/-- The finer topology inherits Hausdorff separation from the original space. -/
instance [T2Space K] : T2Space (Adjoined A) :=
  T2Space.of_injective_continuous (fun x y h => by cases x; cases y; simp_all) continuous_val

/-- The adjoined closed set keeps its original subspace topology in the finer space. -/
theorem continuous_inclusion : Continuous (fun a : A => (⟨a.val⟩ : Adjoined A)) := by
  apply continuous_def.mpr
  intro U hU
  apply isOpen_iff_forall_mem_open.mpr
  intro a ha
  obtain ⟨V, hV, haV, hs⟩ := hU ⟨a.val⟩ ha
  exact ⟨Subtype.val ⁻¹' V, fun b hb => hs ⟨b.val⟩ hb (.inl a.property),
    hV.preimage continuous_subtypeVal, haV⟩

/-- Every open cover of the whole refinement covers its exterior by a finite subfamily. -/
theorem outside_finite_cover [CompactSpace K] {ι : Type*} (U : ι → Set (Adjoined A))
    (hU : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ t : Finset ι, ∀ x : Adjoined A, x.val ∉ A → ∃ i ∈ t, x ∈ U i := by
  classical
  choose i hi using fun k : K => hc ⟨k⟩
  choose V hVo hV hVU using fun k : K => hU (i k) ⟨k⟩ (hi k)
  have hcover : (univ : Set K) ⊆ ⋃ k, V k := fun k _ => mem_iUnion.mpr ⟨k, hV k⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V hVo hcover
  refine ⟨s.image i, fun x hx => ?_⟩
  obtain ⟨k, hk, hxV⟩ := mem_iUnion₂.mp (hs (mem_univ x.val))
  exact ⟨i k, Finset.mem_image_of_mem i hk, hVU k x hxV (.inr hx)⟩

/-- Adjoining a countably compact closed set to a compact space preserves countable compactness. -/
theorem countablyCompactSpace [CompactSpace K] (hA : IsCountablyCompact A) :
    CountablyCompactSpace (Adjoined A) := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover.mpr fun U hU hc => ?_⟩
  obtain ⟨s, hs⟩ := outside_finite_cover U hU fun x => mem_iUnion.mp (hc (mem_univ x))
  have hI := (isCountablyCompact_iff_isCountablyCompact_univ.mp hA).image continuous_inclusion
  obtain ⟨t, ht⟩ := hI.elim_finite_subcover hU (subset_univ _ |>.trans hc)
  refine ⟨s ∪ t, fun x _ => ?_⟩
  by_cases hx : x.val ∈ A
  · have hxi : x ∈ (fun a : A => (⟨a.val⟩ : Adjoined A)) '' univ :=
      ⟨⟨x.val, hx⟩, trivial, rfl⟩
    obtain ⟨n, hn, hnx⟩ := mem_iUnion₂.mp (ht hxi)
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_right _ hn, hnx⟩
  · obtain ⟨n, hn, hnx⟩ := hs x hx
    exact mem_iUnion₂.mpr ⟨n, Finset.mem_union_left _ hn, hnx⟩

/-- If the adjoined set was not already closed, the Hausdorff refinement is noncompact. -/
theorem not_compactSpace [T2Space K] (hA : ¬IsClosed A) : ¬CompactSpace (Adjoined A) := by
  intro h
  have hclosed : IsClosed (val ⁻¹' A : Set (Adjoined A)) :=
    isOpen_compl_iff.mp isOpen_outside
  have hi := continuous_val.isClosedMap _ hclosed
  have he : val '' (val ⁻¹' A : Set (Adjoined A)) = A :=
    image_preimage_eq _ (fun k => ⟨⟨k⟩, rfl⟩)
  exact hA (he ▸ hi)

end Adjoined

end TopologyByExample.OpenProblems.Solutions.TbeOp2252

end

end _Consolidated_008

-- Source: TbeOp3062/FreeSets.lean
section _Consolidated_009

/-!
# Countably many free sets for a finite set mapping

A *set mapping* on a set `ι` assigns to each `a : ι` a set `A a` with `a ∉ A a`; a set `H` is
*free* if no element of `H` lies in `A a` for some `a ∈ H`. For set mappings with finite values,
`ι` is the union of countably many free sets (a special case of a theorem of G. Fodor). In the
language of colourings: there is `c : ι → ℕ` with `c b ≠ c a` whenever `b ∈ A a`
(`exists_coloring`).

The proof here is the standard compactness argument. On a finite set, the vertices with
`#(A a) = k` span a graph oriented with out-degrees at most `k`, which has a vertex of
in-degree at most `k`; removing it and colouring greedily gives a colouring with colours at most
`2k` (`exists_finite_coloring`). Rado's selection lemma (`Finset.rado_selection`) glues these
finite colourings, and pairing the colour with `#(A a)` separates vertices of different
out-degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

variable {ι : Type*}

/-- The colouring condition on a finite set, restricted to vertices of equal out-degree. -/
private def GoodOn (A : ι → Finset ι) (s : Finset ι) (g : ι → ℕ) : Prop :=
  (∀ a, g a ≤ 2 * (A a).card) ∧
    ∀ a ∈ s, ∀ b ∈ s, b ∈ A a → (A a).card = (A b).card → g a ≠ g b

/-- A finite set has a vertex whose in-degree, counted among vertices of the same out-degree,
is at most its out-degree. -/
private theorem exists_low_indegree [DecidableEq ι] (A : ι → Finset ι) (s : Finset ι)
    (hs : s.Nonempty) :
    ∃ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤ (A v).card := by
  classical
  have key : ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤
      ∑ v ∈ s, (A v).card := by
    calc ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card
        = ∑ v ∈ s, ∑ u ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 := by
          simp only [Finset.card_filter]
      _ = ∑ u ∈ s, ∑ v ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 :=
          Finset.sum_comm
      _ ≤ ∑ u ∈ s, (A u).card := by
          refine Finset.sum_le_sum fun u _ => ?_
          calc ∑ v ∈ s, (if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0)
              ≤ ∑ v ∈ s, (if v ∈ A u then 1 else 0) :=
                Finset.sum_le_sum fun v _ => by split_ifs <;> simp_all
            _ = (s.filter (· ∈ A u)).card := by simp only [sum_ite_mem, sum_const,
                Nat.nsmul_eq_mul, mul_one, card_filter]
            _ ≤ (A u).card := Finset.card_le_card fun v hv => (Finset.mem_filter.1 hv).2
  obtain ⟨v, hv, h⟩ := Finset.exists_le_of_sum_le hs key
  exact ⟨v, hv, h⟩

private theorem exists_good (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∀ s : Finset ι, ∃ g, GoodOn A s g := by
  classical
  intro s
  induction s using Finset.strongInduction with
  | H s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hs
    · exact ⟨fun _ => 0, fun _ => Nat.zero_le _, by simp⟩
    obtain ⟨v, hv, hin⟩ := exists_low_indegree A s hs
    obtain ⟨g, hgb, hg⟩ := ih (s.erase v) (Finset.erase_ssubset hv)
    set k := (A v).card
    let N := (s.erase v).filter fun u => (u ∈ A v ∨ v ∈ A u) ∧ (A u).card = k
    have hN : N.card ≤ 2 * k := by
      have hsub : N ⊆ (A v) ∪ (s.filter fun u => v ∈ A u ∧ (A u).card = k) := by
        intro u hu
        obtain ⟨hu, h1 | h1, h2⟩ := Finset.mem_filter.1 hu
        · exact Finset.mem_union_left _ h1
        · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨Finset.mem_of_mem_erase hu, h1, h2⟩)
      calc N.card ≤ _ := Finset.card_le_card hsub
        _ ≤ (A v).card + _ := Finset.card_union_le _ _
        _ ≤ k + k := Nat.add_le_add_left hin _
        _ = 2 * k := by omega
    obtain ⟨c, hc, hcN⟩ : ∃ c ∈ Finset.range (2 * k + 1), c ∉ N.image g := by
      apply Finset.exists_mem_notMem_of_card_lt_card
      calc (N.image g).card ≤ N.card := Finset.card_image_le
        _ < 2 * k + 1 := by omega
        _ = _ := (Finset.card_range _).symm
    refine ⟨Function.update g v c, fun a => ?_, ?_⟩
    · by_cases h : a = v
      · subst h; simpa only [Function.update_self, mem_range, Order.lt_add_one_iff] using hc
      · simpa only [ne_eq, h, not_false_eq_true, Function.update_of_ne] using hgb a
    · intro a ha b hb hab hcard
      have hne : a ≠ b := fun h => hA a (h ▸ hab)
      by_cases hav : a = v
      · subst hav
        have hbv : b ≠ a := Ne.symm hne
        have hbN : b ∈ N := Finset.mem_filter.2
          ⟨Finset.mem_erase.2 ⟨hbv, hb⟩, Or.inl hab, hcard.symm⟩
        simp only [Function.update_self, Function.update_of_ne hbv]
        exact fun h => hcN (Finset.mem_image.2 ⟨b, hbN, h.symm⟩)
      · by_cases hbv : b = v
        · subst hbv
          have haN : a ∈ N := Finset.mem_filter.2
            ⟨Finset.mem_erase.2 ⟨hav, ha⟩, Or.inr hab, hcard⟩
          simp only [Function.update_self, Function.update_of_ne hav]
          exact fun h => hcN (Finset.mem_image.2 ⟨a, haN, h⟩)
        · simp only [Function.update_of_ne hav, Function.update_of_ne hbv]
          exact hg a (Finset.mem_erase.2 ⟨hav, ha⟩) b (Finset.mem_erase.2 ⟨hbv, hb⟩) hab hcard

/-- A finite set mapping has a colouring by natural numbers in which no point has the colour of
a point of its image: equivalently, its domain is a countable union of free sets. -/
theorem exists_coloring (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∃ c : ι → ℕ, ∀ a, ∀ b ∈ A a, c b ≠ c a := by
  classical
  have h := exists_good A hA
  choose g hg using h
  let g' : Finset ι → (a : ι) → Fin (2 * (A a).card + 1) :=
    fun s a => ⟨g s a, Nat.lt_succ_of_le ((hg s).1 a)⟩
  have : ∀ a, Finite (Fin (2 * (A a).card + 1)) := fun _ => Finite.of_fintype _
  obtain ⟨χ, hχ⟩ := Finset.rado_selection g'
  refine ⟨fun a => Nat.pair (A a).card (χ a), fun a b hb h => ?_⟩
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 h
  obtain ⟨t, hst, ht⟩ := hχ {a, b}
  have ha := ht a (by simp only [mem_insert, mem_singleton, true_or])
  have hb' := ht b (by simp only [mem_insert, mem_singleton, or_true])
  refine (hg t).2 a (hst (by simp)) b (hst (by simp)) hb h1.symm ?_
  have := congrArg Fin.val ha
  have := congrArg Fin.val hb'
  simp only [g'] at *
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end

end _Consolidated_009

-- Source: TbeOp3308/RowsNotGDeltaSigma.lean
section _Consolidated_010

/-!
# Matrices with finite rows do not form a `G_{δσ}` subset of Cantor space

View `x : ℕ → Bool` as a `0`–`1` matrix through the pairing `Nat.unpair`: the entry `x k` lies in
row `(Nat.unpair k).1`. The set `finiteRows` of those `x` all of whose rows are finite is not a
countable union of `G_δ` subsets of the Cantor space `ℕ → Bool`.

Suppose `finiteRows = ⋃ k, G k` with each `G k` a `G_δ`. A sequence of conditions is built: at
stage `k` the entries in rows `< k` and those of index `< n_k` are fixed to a template `a_k`
lying in `finiteRows`, and the remaining entries are free. The free entries form a copy of
Cantor space, through the continuous map `glue k n a`. In it the preimage of `G k` is not dense:
otherwise, by the Baire category theorem, it would contain a point that also has infinitely many
`true` entries in row `k`, outside `finiteRows`. A basic open set missing that preimage fixes
finitely many more entries; the next template fixes these, sets all other free entries of row
`k` to `false`, and the next condition misses `G k`. The limit of the templates lies in
`finiteRows` and in none of the `G k`.

The argument (coding the set of `0`–`1` matrices with finite rows into the circle, plus a
Baire-category proof that this set is not `G_{δσ}`) was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FiniteRowsCoding

/-- Row `i` of the `0`–`1` matrix `x`: the indices `k` with `(Nat.unpair k).1 = i` and
`x k = true`. -/
def row (x : ℕ → Bool) (i : ℕ) : Set ℕ := {k | (Nat.unpair k).1 = i ∧ x k = true}

/-- The `0`–`1` matrices all of whose rows are finite. -/
def finiteRows : Set (ℕ → Bool) := {x | ∀ i, (row x i).Finite}

/-- The entries in rows `< k` and those of index `< n` are taken from `a`, the others from
`b`. -/
def glue (k n : ℕ) (a b : ℕ → Bool) : ℕ → Bool :=
  fun j => if (Nat.unpair j).1 < k ∨ j < n then a j else b j

/-- For fixed `a`, the map `glue k n a` is continuous. -/
theorem continuous_glue (k n : ℕ) (a : ℕ → Bool) : Continuous (glue k n a) := by
  refine continuous_pi fun j => ?_
  by_cases h : (Nat.unpair j).1 < k ∨ j < n
  · simp only [glue, h, ↓reduceIte]
    exact continuous_const
  · simp only [glue, h, ↓reduceIte]
    exact continuous_apply j

/-- The matrices with a `true` entry in row `k` at some index `≥ N`. -/
def rowHit (k N : ℕ) : Set (ℕ → Bool) := {y | ∃ j, N ≤ j ∧ (Nat.unpair j).1 = k ∧ y j = true}

/-- The set `rowHit k N` is open. -/
theorem isOpen_rowHit (k N : ℕ) : IsOpen (rowHit k N) := by
  have : rowHit k N = ⋃ j ∈ {j : ℕ | N ≤ j ∧ (Nat.unpair j).1 = k}, {y | y j = true} := by
    ext y
    simp only [rowHit, mem_ofPred_eq, mem_iUnion, exists_prop, and_assoc]
  rw [this]
  exact isOpen_biUnion fun j _ =>
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply j :
      Continuous fun y : ℕ → Bool => y j)

/-- The set `rowHit k N` is dense. -/
theorem dense_rowHit (k N : ℕ) : Dense (rowHit k N) := by
  intro y
  have ht : Tendsto (fun M => Function.update y (Nat.pair k (N + M)) true) atTop (𝓝 y) := by
    refine tendsto_pi_nhds.2 fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with M hM
    have : i ≠ Nat.pair k (N + M) := by
      have := Nat.right_le_pair k (N + M)
      omega
    exact (Function.update_of_ne this _ _).symm
  refine mem_closure_of_tendsto ht (Eventually.of_forall fun M => ?_)
  refine ⟨Nat.pair k (N + M), ?_, by simp [Nat.unpair_pair], by simp⟩
  have := Nat.right_le_pair k (N + M)
  omega

/-- One stage of the construction: a `G_δ` set `G` of matrices with finite rows is avoided by
fixing all of row `k` and finitely many further entries. -/
theorem exists_step {G : Set (ℕ → Bool)} (hG : IsGδ G) (hGR : G ⊆ finiteRows) (k n : ℕ)
    (a : ℕ → Bool) :
    ∃ n', n ≤ n' ∧ ∃ b : ℕ → Bool, (∀ j, n' ≤ j → b j = false) ∧
      ∀ x : ℕ → Bool, (∀ j, (Nat.unpair j).1 < k + 1 ∨ j < n' → x j = glue k n a b j) →
        x ∉ G := by
  set g := glue k n a with hg
  have hgc : Continuous g := continuous_glue k n a
  have hnd : ¬ Dense (g ⁻¹' G) := by
    intro hd
    obtain ⟨O, hO, rfl⟩ := hG.eq_iInter_nat
    have hall : Dense (⋂ i : ℕ ⊕ ℕ, Sum.elim (fun m => g ⁻¹' O m)
        (fun N => rowHit k (N + n)) i) := by
      refine dense_iInter_of_isOpen (fun i => ?_) (fun i => ?_)
      · cases i with
        | inl m => exact (hO m).preimage hgc
        | inr N => exact isOpen_rowHit k (N + n)
      · cases i with
        | inl m => exact hd.mono (preimage_mono (iInter_subset _ m))
        | inr N => exact dense_rowHit k (N + n)
    obtain ⟨y, hy⟩ := hall.nonempty
    rw [mem_iInter] at hy
    have hgy : g y ∈ ⋂ m, O m := mem_iInter.2 fun m => hy (Sum.inl m)
    obtain ⟨B, hB⟩ := (hGR hgy k).bddAbove
    obtain ⟨j, hj, hjk, hyj⟩ := hy (Sum.inr (B + 1))
    have hjrow : j ∈ row (g y) k := by
      refine ⟨hjk, ?_⟩
      have hn : ¬((Nat.unpair j).1 < k ∨ j < n) := by omega
      simpa only [hg, glue, hn, ↓reduceIte] using hyj
    have := hB hjrow
    omega
  obtain ⟨y0, hy0⟩ : ∃ y0, y0 ∉ closure (g ⁻¹' G) := by
    by_contra h
    exact hnd (dense_iff_closure_eq.2 (eq_univ_of_forall fun y => not_not.1 fun hy => h ⟨y, hy⟩))
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 isClosed_closure.isOpen_compl y0 hy0
  have hI : ∀ j ∈ I, j < I.sup id + 1 := fun j hj => by
    have := Finset.le_sup (f := id) hj
    simp only [id] at this
    omega
  refine ⟨max n (I.sup id + 1), le_max_left _ _, fun j => if j ∈ I then y0 j else false,
    fun j hj => ?_, fun x hx hxG => ?_⟩
  · have : j ∉ I := fun h => by
      have := hI j h
      omega
    simp only [this, ↓reduceIte]
  · let y : ℕ → Bool := fun j => if (Nat.unpair j).1 < k ∨ j < n then y0 j else x j
    have hgy : g y = x := by
      funext j
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · rw [hx j (by omega)]
        simp only [hg, glue, h, ↓reduceIte]
      · simp only [hg, glue, h, ↓reduceIte, y]
    have hyI : y ∈ (I : Set ℕ).pi u := by
      intro j hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < n
      · simp only [y, h, ↓reduceIte]
        exact (hu j hj).2
      · have hxj : x j = y0 j := by
          rw [hx j (Or.inr (lt_of_lt_of_le (hI j hj) (le_max_right _ _)))]
          simp only [hg, Bool.ite_false_right, glue, h, ↓reduceIte, Finset.mem_coe.1 hj,
              decide_true, Bool.true_and]
        have hyx : y j = x j := by simp only [h, ↓reduceIte, y]
        rw [hyx, hxj]
        exact (hu j hj).2
    exact hIu hyI (subset_closure (show y ∈ g ⁻¹' G by rw [mem_preimage, hgy]; exact hxG))

/-- **Lemma A.** The set of `0`–`1` matrices with finite rows is not a countable union of `G_δ`
subsets of the Cantor space `ℕ → Bool`. -/
theorem finiteRows_ne_iUnion_isGδ (G : ℕ → Set (ℕ → Bool)) (hG : ∀ m, IsGδ (G m)) :
    finiteRows ≠ ⋃ m, G m := by
  intro hR
  have hGR : ∀ m, G m ⊆ finiteRows := fun m => hR ▸ subset_iUnion G m
  choose N hN b hb hZ using fun m => exists_step (hG m) (hGR m) m
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → ℕ × (ℕ → Bool), st 0 = (0, fun _ => false) ∧
      ∀ k, st (k + 1) = (N k (st k).1 (st k).2, glue k (st k).1 (st k).2
        (b k (st k).1 (st k).2)) :=
    ⟨fun m => Nat.rec (motive := fun _ => ℕ × (ℕ → Bool)) (0, fun _ => false)
      (fun k p => (N k p.1 p.2, glue k p.1 p.2 (b k p.1 p.2))) m, rfl, fun _ => rfl⟩
  have hmono : Monotone fun k => (st k).1 :=
    monotone_nat_of_le_succ fun k => by rw [hst]; exact hN _ _ _
  have hstep : ∀ k j, (Nat.unpair j).1 < k ∨ j < (st k).1 → (st (k + 1)).2 j = (st k).2 j := by
    intro k j h
    rw [hst]
    simp only [glue, h, ↓reduceIte]
  have hagree : ∀ k m, k ≤ m → ∀ j, (Nat.unpair j).1 < k ∨ j < (st k).1 →
      (st m).2 j = (st k).2 j := by
    intro k m hkm j hj
    induction m, hkm using Nat.le_induction with
    | base => rfl
    | succ m hkm ih =>
      rw [hstep m j, ih]
      rcases hj with hj | hj
      · exact Or.inl (by omega)
      · exact Or.inr (lt_of_lt_of_le hj (hmono hkm))
  have hfin : ∀ k, (st k).2 ∈ finiteRows := by
    intro k
    induction k with
    | zero => intro i; simp only [row, hst0, Bool.false_eq_true, and_false, ofPred_false,
        finite_empty]
    | succ k ih =>
      intro i
      refine ((ih i).union (finite_lt_nat (N k (st k).1 (st k).2))).subset ?_
      rintro j ⟨hji, hj⟩
      rw [hst] at hj
      by_cases h : (Nat.unpair j).1 < k ∨ j < (st k).1
      · simp only [glue, h, ↓reduceIte] at hj
        exact Or.inl ⟨hji, hj⟩
      · simp only [glue, h, ↓reduceIte] at hj
        refine Or.inr (show j < _ from ?_)
        by_contra hlt
        rw [hb _ _ _ j (not_lt.1 hlt)] at hj
        exact Bool.false_ne_true hj
  let x : ℕ → Bool := fun j => (st ((Nat.unpair j).1 + 1)).2 j
  have hxR : x ∈ finiteRows := by
    intro i
    refine (hfin (i + 1) i).subset ?_
    rintro j ⟨hji, hj⟩
    exact ⟨hji, by simpa only [hji, x] using hj⟩
  rw [hR, mem_iUnion] at hxR
  obtain ⟨k, hk⟩ := hxR
  refine hZ k (st k).1 (st k).2 x (fun j hj => ?_) hk
  have hs : (st (k + 1)).2 = glue k (st k).1 (st k).2 (b k (st k).1 (st k).2) := by rw [hst]
  rw [← hs]
  have h1 := hagree ((Nat.unpair j).1 + 1) (max ((Nat.unpair j).1 + 1) (k + 1))
    (le_max_left _ _) j (Or.inl (Nat.lt_succ_self _))
  have h2 := hagree (k + 1) (max ((Nat.unpair j).1 + 1) (k + 1)) (le_max_right _ _) j
    (by rw [hst]; exact hj)
  exact h1.symm.trans h2

end TopologyByExample.FiniteRowsCoding

end

end _Consolidated_010
