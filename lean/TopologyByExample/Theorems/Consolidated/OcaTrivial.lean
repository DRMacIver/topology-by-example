/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Finite.List
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.Positivity.Finset
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.OcaTrivial`

Consolidated from 16 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
The extensions for indexed covers were written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

-- Source: OcaTrivial/Basic.lean
section _Consolidated_001

/-!
# Basic definitions for the proof that `OCA_T` implies all automorphisms of `P(ℕ)/Fin` are trivial

This file fixes the common vocabulary of the `OcaTrivial` development.

* The Cantor topology on `Set ℕ` (a scoped instance, induced from `ℕ → Bool` by characteristic
  functions), with the homeomorphism `PN.toBool : Set ℕ ≃ₜ (ℕ → Bool)` and its basic consequences
  (compact, Hausdorff, Baire, second countable, metrizable; membership of a point is clopen).
* `AlmostEq X Y` (notation `X =* Y`): the symmetric difference of `X` and `Y` is finite.
* `LiftedHom Φ`: `Φ : Set ℕ → Set ℕ` lifts an endomorphism of the Boolean algebra `P(ℕ)/Fin`;
  `LiftedAut Φ`: it lifts an automorphism.
* `LiftsOn Φ F A`: `F` agrees with `Φ` modulo finite sets on every subset of `A`; the ideals
  `Jcont Φ` (continuous liftings), `Jca Φ` (completely additive liftings) and `Jsigma Φ`
  (liftings covered by countably many continuous functions).
* `PerfectTL`: perfect tree-like almost disjoint families, given by pairwise disjoint finite sets
  `J s` indexed by finite binary strings with every branch infinite.
* `OCASharp`: the axiom `OCA#` of De Bondt, Farah and Vignati, in our indexing.

The notions follow B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), §§3–4, and I. Farah, *Biba's trick, with applications*,
arXiv:2412.09716 (preprint), §1. The generalised form of perfect tree-like families (empty pieces
allowed) and the indexing of `OCA#` by `ℕ → ℕ → Set (X × X)` are our own conventions.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

/-! ### The Cantor topology on `Set ℕ` -/

namespace PN

/-- The characteristic function of a set of natural numbers. -/
def chi (S : Set ℕ) : ℕ → Bool := fun n => @decide (n ∈ S) (Classical.dec _)

lemma chi_eq_true {S : Set ℕ} {n : ℕ} : chi S n = true ↔ n ∈ S := by simp only [chi,
    decide_eq_true_eq]

/-- The Cantor topology on `Set ℕ`, induced by characteristic functions. -/
scoped instance instTopologicalSpace : TopologicalSpace (Set ℕ) :=
  TopologicalSpace.induced chi inferInstance

/-- Characteristic functions as an equivalence. -/
def equivBool : Set ℕ ≃ (ℕ → Bool) where
  toFun := chi
  invFun f := {n | f n = true}
  left_inv S := by ext n; simp only [chi, decide_eq_true_eq, ofPred_mem_eq]
  right_inv f := by funext n; simp only [chi, mem_ofPred_eq, Bool.decide_eq_true]

lemma isInducing_chi : Topology.IsInducing chi := ⟨rfl⟩

/-- Characteristic functions as a homeomorphism `Set ℕ ≃ₜ (ℕ → Bool)`. -/
def toBool : Set ℕ ≃ₜ (ℕ → Bool) where
  toEquiv := equivBool
  continuous_toFun := isInducing_chi.continuous
  continuous_invFun := by
    rw [isInducing_chi.continuous_iff]
    have : chi ∘ equivBool.symm = id := funext equivBool.right_inv
    simpa only [Equiv.invFun_as_coe, this] using continuous_id

@[simp] lemma toBool_apply (S : Set ℕ) (n : ℕ) : toBool S n = chi S n := rfl

lemma continuous_chi : Continuous chi := isInducing_chi.continuous

/-- A map into `Set ℕ` is continuous iff each membership indicator is continuous. -/
lemma continuous_iff {X : Type*} [TopologicalSpace X] {f : X → Set ℕ} :
    Continuous f ↔ ∀ n, Continuous fun x => chi (f x) n := by
  rw [isInducing_chi.continuous_iff, continuous_pi_iff]
  rfl

instance : CompactSpace (Set ℕ) := toBool.symm.compactSpace
instance : T2Space (Set ℕ) := toBool.symm.t2Space
instance : SecondCountableTopology (Set ℕ) := toBool.secondCountableTopology
instance : TopologicalSpace.MetrizableSpace (Set ℕ) := toBool.isEmbedding.metrizableSpace
instance : BaireSpace (Set ℕ) := inferInstance
instance : TotallyDisconnectedSpace (Set ℕ) := toBool.symm.totallyDisconnectedSpace

lemma isClopen_mem (n : ℕ) : IsClopen {S : Set ℕ | n ∈ S} := by
  have h : {S : Set ℕ | n ∈ S} = (fun S => toBool S n) ⁻¹' {true} := by
    ext S; simp only [mem_ofPred_eq, toBool_apply, mem_preimage, mem_singleton_iff, chi_eq_true]
  rw [h]
  exact (isClopen_discrete _).preimage ((continuous_apply n).comp toBool.continuous)

lemma isOpen_mem (n : ℕ) : IsOpen {S : Set ℕ | n ∈ S} := (isClopen_mem n).isOpen

lemma isOpen_not_mem (n : ℕ) : IsOpen {S : Set ℕ | n ∉ S} := (isClopen_mem n).compl.isOpen

lemma continuous_chi_apply (n : ℕ) : Continuous fun S : Set ℕ => chi S n :=
  (continuous_apply n).comp continuous_chi

/-- A continuous map into `Set ℕ` assembled from continuous membership predicates. -/
lemma continuous_of_forall_isClopen {X : Type*} [TopologicalSpace X] {f : X → Set ℕ}
    (h : ∀ n, IsClopen {x | n ∈ f x}) : Continuous f := by
  rw [continuous_iff]
  intro n
  rw [continuous_discrete_rng]
  intro b
  cases b
  · convert (h n).compl.isOpen using 1
    ext x; simp only [chi, mem_preimage, mem_singleton_iff, decide_eq_false_iff_not, mem_compl_iff,
        mem_ofPred_eq]
  · convert (h n).isOpen using 1
    ext x; simp only [chi, mem_preimage, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq]

lemma isClopen_preimage_mem {X : Type*} [TopologicalSpace X] {f : X → Set ℕ}
    (hf : Continuous f) (n : ℕ) : IsClopen {x | n ∈ f x} :=
  (isClopen_mem n).preimage hf

lemma continuous_inter : Continuous fun p : Set ℕ × Set ℕ => p.1 ∩ p.2 :=
  continuous_of_forall_isClopen fun n => by
    simpa [ofPred_and] using
      ((isClopen_mem n).preimage continuous_fst).inter ((isClopen_mem n).preimage continuous_snd)

lemma continuous_union : Continuous fun p : Set ℕ × Set ℕ => p.1 ∪ p.2 :=
  continuous_of_forall_isClopen fun n => by
    simpa [ofPred_or] using
      ((isClopen_mem n).preimage continuous_fst).union ((isClopen_mem n).preimage continuous_snd)

lemma continuous_compl : Continuous fun S : Set ℕ => Sᶜ :=
  continuous_of_forall_isClopen fun n => by
    exact (isClopen_mem n).compl

lemma continuous_inter_const (A : Set ℕ) : Continuous fun S : Set ℕ => S ∩ A :=
  continuous_inter.comp (continuous_id.prodMk continuous_const)

lemma continuous_union_const (A : Set ℕ) : Continuous fun S : Set ℕ => S ∪ A :=
  continuous_union.comp (continuous_id.prodMk continuous_const)

lemma continuous_diff_const (A : Set ℕ) : Continuous fun S : Set ℕ => S \ A :=
  continuous_inter_const Aᶜ

/-- The basic clopen set of subsets agreeing with `t` on the finite window `d`. -/
def cyl (d t : Set ℕ) : Set (Set ℕ) := {S | S ∩ d = t ∩ d}

lemma isClopen_cyl {d : Set ℕ} (hd : d.Finite) (t : Set ℕ) : IsClopen (cyl d t) := by
  have : cyl d t = ⋂ n ∈ hd.toFinset, {S | (n ∈ S ↔ n ∈ t)} := by
    ext S
    simp only [cyl, mem_ofPred_eq, Finite.mem_toFinset, mem_iInter]
    constructor
    · intro h n hn
      have := congrArg (n ∈ ·) h
      simpa only [mem_inter_iff, hn, and_true, eq_iff_iff] using this
    · intro h
      ext n
      by_cases hn : n ∈ d <;> simp [hn, h n]
  rw [this]
  refine isClopen_biInter_finset fun n _ => ?_
  by_cases hnt : n ∈ t
  · simpa only [hnt, iff_true] using isClopen_mem n
  · simp only [hnt, iff_false]
    exact (isClopen_mem n).compl

end PN

open PN

/-! ### Almost equality -/

/-- `X =* Y`: the symmetric difference of `X` and `Y` is finite. -/
def AlmostEq (X Y : Set ℕ) : Prop := (symmDiff X Y).Finite

@[inherit_doc] scoped infix:50 " =* " => AlmostEq

lemma AlmostEq.refl (X : Set ℕ) : X =* X := by simp only [AlmostEq, symmDiff_self, bot_eq_empty,
    finite_empty]

lemma AlmostEq.symm {X Y : Set ℕ} (h : X =* Y) : Y =* X := by
  simpa only [AlmostEq, symmDiff_comm] using h

lemma AlmostEq.trans {X Y Z : Set ℕ} (h₁ : X =* Y) (h₂ : Y =* Z) : X =* Z :=
  (Set.Finite.union h₁ h₂).subset (symmDiff_triangle X Y Z)

lemma almostEq_iff {X Y : Set ℕ} : X =* Y ↔ (X \ Y).Finite ∧ (Y \ X).Finite := by
  simp only [AlmostEq, symmDiff_def, finite_union]

lemma AlmostEq.of_finite {X Y : Set ℕ} (hX : X.Finite) (hY : Y.Finite) : X =* Y :=
  (hX.union hY).subset fun _ hx => symmDiff_subset_union hx

lemma AlmostEq.inter {X X' Y Y' : Set ℕ} (h₁ : X =* X') (h₂ : Y =* Y') : X ∩ Y =* X' ∩ Y' := by
  refine (Set.Finite.union h₁ h₂).subset ?_
  intro n hn
  simp only [symmDiff_def, mem_union, Set.mem_sdiff, mem_inter_iff] at hn ⊢
  tauto

lemma AlmostEq.union {X X' Y Y' : Set ℕ} (h₁ : X =* X') (h₂ : Y =* Y') : X ∪ Y =* X' ∪ Y' := by
  refine (Set.Finite.union h₁ h₂).subset ?_
  intro n hn
  simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hn ⊢
  tauto

lemma AlmostEq.diff {X X' Y Y' : Set ℕ} (h₁ : X =* X') (h₂ : Y =* Y') : X \ Y =* X' \ Y' := by
  refine (Set.Finite.union h₁ h₂).subset ?_
  intro n hn
  simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hn ⊢
  tauto

/-! ### Lifted endomorphisms and automorphisms of `P(ℕ)/Fin` -/

/-- `Φ` lifts an endomorphism of `P(ℕ)/Fin`: it preserves finite unions, intersections and
relative complements modulo finite sets, and sends finite sets to finite sets. -/
structure LiftedHom (Φ : Set ℕ → Set ℕ) : Prop where
  union : ∀ X Y, Φ (X ∪ Y) =* Φ X ∪ Φ Y
  inter : ∀ X Y, Φ (X ∩ Y) =* Φ X ∩ Φ Y
  compl : ∀ X, Φ Xᶜ =* Φ univ \ Φ X
  finite : ∀ X, X.Finite → (Φ X).Finite

/-- `Φ` lifts an automorphism of `P(ℕ)/Fin`. -/
structure LiftedAut (Φ : Set ℕ → Set ℕ) : Prop extends LiftedHom Φ where
  univ_cofinite : (Φ univ)ᶜ.Finite
  injective : ∀ X, (Φ X).Finite → X.Finite
  surjective : ∀ T, ∃ S, Φ S =* T

/-- `F` lifts `Φ` on `P(A)`. -/
def LiftsOn (Φ F : Set ℕ → Set ℕ) (A : Set ℕ) : Prop := ∀ B ⊆ A, F B =* Φ B

/-- Sets on whose power set `Φ` has a continuous lifting. -/
def Jcont (Φ : Set ℕ → Set ℕ) : Set (Set ℕ) :=
  {A | ∃ F : Set ℕ → Set ℕ, Continuous F ∧ LiftsOn Φ F A}

/-- The completely additive map determined by `g`: `X ↦ ⋃ m ∈ X, g m`. -/
def addMap (g : ℕ → Set ℕ) (X : Set ℕ) : Set ℕ := ⋃ m ∈ X, g m

/-- Sets on whose power set `Φ` has a completely additive lifting with finite, pairwise
disjoint values vanishing off the set. -/
def Jca (Φ : Set ℕ → Set ℕ) : Set (Set ℕ) :=
  {A | ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ (∀ m ∉ A, g m = ∅) ∧
    Pairwise (Disjoint on g) ∧ LiftsOn Φ (addMap g) A}

/-- Sets on whose power set the graph of a lifting of `Φ` is covered by countably many continuous
functions. -/
def Jsigma (Φ : Set ℕ → Set ℕ) : Set (Set ℕ) :=
  {A | ∃ F : ℕ → Set ℕ → Set ℕ, (∀ k, Continuous (F k)) ∧ ∀ B ⊆ A, ∃ k, F k B =* Φ B}

/-! ### Perfect tree-like almost disjoint families -/

/-- The prefix of length `n` of an infinite binary sequence. -/
def pref (f : ℕ → Bool) (n : ℕ) : List Bool := List.ofFn fun i : Fin n => f i

/-- A perfect tree-like almost disjoint family: pairwise disjoint finite sets `J s` indexed by
finite binary strings, such that every branch `⋃ n, J (pref f n)` is infinite. -/
structure PerfectTL where
  /-- The finite piece attached to the node `s`. -/
  J : List Bool → Set ℕ
  finite : ∀ s, (J s).Finite
  disjoint : Pairwise (Disjoint on J)
  branch_infinite : ∀ f : ℕ → Bool, (⋃ n, J (pref f n)).Infinite

/-- The branch of a perfect tree-like family along `f`. -/
def PerfectTL.branch (𝒥 : PerfectTL) (f : ℕ → Bool) : Set ℕ := ⋃ n, 𝒥.J (pref f n)

/-! ### The axiom `OCA#` -/

/-- The length of the longest common prefix of two binary sequences (`Δ(a,b)` for `a ≠ b`). -/
def delta (a b : ℕ → Bool) : ℕ := by
  classical
  exact if h : ∃ n, a n ≠ b n then Nat.find h else 0

/-- `OCA#` (De Bondt–Farah–Vignati, Definition 3.2), with each countable family indexed by `ℕ`:
for a separable metrizable `X` and open symmetric irreflexive sets `V j k ⊆ X × X` whose unions
over `k` decrease in `j`, either `X` is a countable union of sets `X n` none of which contains
a pair in `⋃ k, V n k`, or there are an uncountable `Z ⊆ 2^ℕ`, an injection `f : Z → X` and an
index function `ρ` on finite strings with `(f a, f b) ∈ V |a ∧ b| (ρ (a ∧ b))` for distinct
`a, b ∈ Z`. -/
def OCASharp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TopologicalSpace.SeparableSpace X →
    TopologicalSpace.MetrizableSpace X →
    ∀ V : ℕ → ℕ → Set (X × X),
      (∀ j k, IsOpen (V j k)) → (∀ j k x y, (x, y) ∈ V j k → (y, x) ∈ V j k) →
      (∀ j k x, (x, x) ∉ V j k) → (∀ j, (⋃ k, V (j + 1) k) ⊆ ⋃ k, V j k) →
      (∃ C : ℕ → Set X, (⋃ n, C n) = univ ∧
          ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, ∀ k, (x, y) ∉ V n k) ∨
      (∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → X) (ρ : List Bool → ℕ),
          ¬ Z.Countable ∧ InjOn f Z ∧
          ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b →
            (f a, f b) ∈ V (delta a b) (ρ (pref a (delta a b))))

/-! ### Relative comeagerness in clopen pieces of `P(A)` -/

/-- The clopen piece of `P(A)` of subsets of `A` agreeing with `t` on the finite window `d`
(the whole of `P(A)` when `d = ∅`). As a subtype it is a compact Hausdorff space. -/
def Cyl (A d t : Set ℕ) : Set (Set ℕ) := {X | X ⊆ A ∧ X ∩ d = t ∩ d}

/-- `T` is relatively comeager in the subspace `U ⊆ P(ℕ)`. -/
def RelComeager (U T : Set (Set ℕ)) : Prop := {x : U | x.val ∈ T} ∈ residual U

/-- `T` is relatively meagre in the subspace `U ⊆ P(ℕ)`. -/
def RelMeagre (U T : Set (Set ℕ)) : Prop := IsMeagre {x : U | x.val ∈ T}

/-! ### Todorčević's open colouring axiom -/

/-- `OCA_T`, stated exactly as the library's `OpenColoringAxiom` (so that the final theorem can
use it by `exact`): for every separable metrizable `X` and open symmetric irreflexive
`G ⊆ X × X`, either `X` is a countable union of `G`-free sets or some uncountable set has all
its pairs of distinct points in `G`. -/
def OCAT : Prop :=
  ∀ (X : Type) [TopologicalSpace X], TopologicalSpace.SeparableSpace X →
    TopologicalSpace.MetrizableSpace X →
    ∀ G : Set (X × X), IsOpen G → (∀ x y, (x, y) ∈ G → (y, x) ∈ G) → (∀ x, (x, x) ∉ G) →
      (∃ C : ℕ → Set X, (⋃ n, C n = univ) ∧
        ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, (x, y) ∉ G) ∨
      (∃ H : Set X, ¬ H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ G)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_001

-- Source: OcaTrivial/AddBlocks.lean
section _Consolidated_002

/-!
# Approximate homomorphisms in block form are almost completely additive

This file contains the combinatorial half of the proof that a continuous lifting of a lifted
endomorphism of `P(ℕ)/Fin` on `P(A)` can be replaced by a completely additive one
(`Jcont Φ ⊆ Jca Φ`, proved in `TopologyByExample.OpenProblems.Solutions.OcaTrivial.Add`).

* `ApproxHom Ψ`: `Ψ : Set ℕ → Set ℕ` preserves binary unions and intersections modulo finite sets
  and sends finite sets to finite sets; `ApproxHom.restrict` produces one from a lifting of a
  lifted endomorphism on `P(A)`.
* `exists_addMap_of_blocks`: if `Θ` preserves binary unions modulo finite sets and, for pairwise
  disjoint finite input blocks `B i` and pairwise disjoint finite output blocks `O i` covering a
  final segment of `ℕ`, the part of `Θ X` in `O i` depends only on `X ∩ B i`, then
  `Θ X =* Θ ∅ ∪ ⋃ m ∈ X, g m` for some finite-valued `g` vanishing off the input blocks. All but
  finitely many blocks are exactly additive: infinitely many failures glue into a single pair of
  sets on which `Θ` fails to preserve the union modulo finite sets.
* `mem_Jca_of_addMap`: a completely additive lifting with finite values on `P(A)` can be made to
  vanish off `A` and to have pairwise disjoint values, by removing from each value the points
  already used by smaller indices.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Small facts about almost equality -/

/-- A set almost equal to a finite set is finite. -/
lemma AlmostEq.finite_of_finite {X Y : Set ℕ} (h : X =* Y) (hY : Y.Finite) : X.Finite :=
  (hY.union h).subset fun p hp => by
    by_cases hpY : p ∈ Y
    · exact Or.inl hpY
    · exact Or.inr (Or.inl ⟨hp, hpY⟩)

/-- Sets whose symmetric difference lies in a finite set are almost equal. -/
lemma AlmostEq.of_symmDiff_subset {X Y Z : Set ℕ} (hZ : Z.Finite) (h : symmDiff X Y ⊆ Z) :
    X =* Y :=
  hZ.subset h

/-! ### Approximate homomorphisms -/

/-- `Ψ` preserves binary unions and intersections modulo finite sets and maps finite sets to
finite sets. -/
structure ApproxHom (Ψ : Set ℕ → Set ℕ) : Prop where
  /-- Binary unions are preserved modulo finite sets. -/
  union : ∀ X Y, Ψ (X ∪ Y) =* Ψ X ∪ Ψ Y
  /-- Binary intersections are preserved modulo finite sets. -/
  inter : ∀ X Y, Ψ (X ∩ Y) =* Ψ X ∩ Ψ Y
  /-- Finite sets are sent to finite sets. -/
  finite : ∀ X, X.Finite → (Ψ X).Finite

namespace ApproxHom

variable {Ψ : Set ℕ → Set ℕ}

/-- Adding a finite set to the argument changes an approximate homomorphism only finitely. -/
lemma union_finite (hΨ : ApproxHom Ψ) (X : Set ℕ) {w : Set ℕ} (hw : w.Finite) :
    Ψ (X ∪ w) =* Ψ X := by
  have h := (hΨ.union X w).trans
    ((AlmostEq.refl (Ψ X)).union (AlmostEq.of_finite (hΨ.finite w hw) finite_empty))
  simpa only [empty_subset, sup_of_le_left] using h

/-- A lifting of a lifted endomorphism on `P(A)`, precomposed with `X ↦ X ∩ A`, is an
approximate homomorphism. -/
lemma restrict {Φ F : Set ℕ → Set ℕ} {A : Set ℕ} (hΦ : LiftedHom Φ) (hF : LiftsOn Φ F A) :
    ApproxHom fun X => F (X ∩ A) where
  union X Y := by
    have h1 := hF ((X ∪ Y) ∩ A) inter_subset_right
    have h2 := (hF (X ∩ A) inter_subset_right).union (hF (Y ∩ A) inter_subset_right)
    rw [union_inter_distrib_right] at h1 ⊢
    exact h1.trans ((hΦ.union _ _).trans h2.symm)
  inter X Y := by
    have h1 := hF ((X ∩ Y) ∩ A) inter_subset_right
    have h2 := (hF (X ∩ A) inter_subset_right).inter (hF (Y ∩ A) inter_subset_right)
    have hXY : (X ∩ Y) ∩ A = (X ∩ A) ∩ (Y ∩ A) := by
      ext p; simp only [mem_inter_iff]; tauto
    rw [hXY] at h1 ⊢
    exact h1.trans ((hΦ.inter _ _).trans h2.symm)
  finite X hX :=
    (hF (X ∩ A) inter_subset_right).finite_of_finite
      (hΦ.finite _ (hX.subset inter_subset_left))

end ApproxHom

/-! ### The block lemma -/

/-- The block `(B, O)` of `Θ` is good when `Θ`, cut down to `O`, is exactly additive on
subsets of `B`. -/
def BlockGood (Θ : Set ℕ → Set ℕ) (B O : Set ℕ) : Prop :=
  ∀ x y, x ⊆ B → y ⊆ B → Θ (x ∪ y) ∩ O = (Θ x ∪ Θ y) ∩ O

/-- On a good finite block, `Θ x` cut down to the output block is `Θ ∅` together with the
values on the singletons of `x`. -/
lemma BlockGood.eq_iUnion {Θ : Set ℕ → Set ℕ} {B O : Set ℕ} (hg : BlockGood Θ B O)
    (hB : B.Finite) {x : Set ℕ} (hx : x ⊆ B) :
    Θ x ∩ O = (Θ ∅ ∪ ⋃ m ∈ x, Θ {m}) ∩ O := by
  induction x, hB.subset hx using Set.Finite.induction_on with
  | empty => simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, empty_subset,
      sup_of_le_left]
  | @insert a s _ _ ih =>
    have hs : s ⊆ B := (subset_insert a s).trans hx
    have ha : {a} ⊆ B := singleton_subset_iff.2 (hx (mem_insert a s))
    rw [insert_eq, hg _ _ ha hs, union_inter_distrib_right, ih hs, biUnion_union,
      biUnion_singleton]
    ext p
    simp only [mem_inter_iff, mem_union]
    tauto

/-- **Gluing.** Only finitely many blocks of an approximate union homomorphism in block form
are bad. -/
lemma finite_not_blockGood {Θ : Set ℕ → Set ℕ} (hΘ : ∀ X Y, Θ (X ∪ Y) =* Θ X ∪ Θ Y)
    {B O : ℕ → Set ℕ} (hBd : Pairwise (Disjoint on B)) (hOd : Pairwise (Disjoint on O))
    (hdep : ∀ i X, Θ X ∩ O i = Θ (X ∩ B i) ∩ O i) :
    {i | ¬ BlockGood Θ (B i) (O i)}.Finite := by
  classical
  set S := {i | ¬ BlockGood Θ (B i) (O i)} with hS
  have hex : ∀ i ∈ S, ∃ x y, x ⊆ B i ∧ y ⊆ B i ∧
      Θ (x ∪ y) ∩ O i ≠ (Θ x ∪ Θ y) ∩ O i := by
    intro i hi
    simpa [S, BlockGood] using hi
  choose! x y hxB hyB hne using hex
  have hcut : ∀ (z : ℕ → Set ℕ), (∀ i ∈ S, z i ⊆ B i) →
      ∀ i ∈ S, (⋃ j ∈ S, z j) ∩ B i = z i := by
    intro z hz i hi
    ext p
    simp only [mem_inter_iff, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨⟨j, hj, hpj⟩, hpB⟩
      by_cases hji : j = i
      · exact hji ▸ hpj
      · exact absurd hpB (disjoint_left.mp (hBd hji) (hz j hj hpj))
    · intro hp
      exact ⟨⟨i, hi, hp⟩, hz i hi hp⟩
  set X := ⋃ j ∈ S, x j
  set Y := ⋃ j ∈ S, y j
  set D := symmDiff (Θ (X ∪ Y)) (Θ X ∪ Θ Y) with hD
  have hDf : D.Finite := hΘ X Y
  have hmeet : ∀ i ∈ S, (D ∩ O i).Nonempty := by
    intro i hi
    have hXY : (X ∪ Y) ∩ B i = x i ∪ y i := by
      rw [union_inter_distrib_right, hcut x hxB i hi, hcut y hyB i hi]
    have h1 : Θ (X ∪ Y) ∩ O i = Θ (x i ∪ y i) ∩ O i := by rw [hdep, hXY]
    have h2 : (Θ X ∪ Θ Y) ∩ O i = (Θ (x i) ∪ Θ (y i)) ∩ O i := by
      rw [union_inter_distrib_right, union_inter_distrib_right, hdep i X, hdep i Y,
        hcut x hxB i hi, hcut y hyB i hi]
    rw [hD, inf_symmDiff_distrib_right]
    change (symmDiff (Θ (X ∪ Y) ∩ O i) ((Θ X ∪ Θ Y) ∩ O i)).Nonempty
    rw [h1, h2, ← ne_empty_iff_nonempty]
    intro hempty
    exact hne i hi (symmDiff_eq_bot.mp hempty)
  refine (hDf.biUnion (t := fun p => {i | p ∈ O i}) fun p _ => Subsingleton.finite ?_).subset ?_
  · intro i hi j hj
    by_contra hij
    exact disjoint_left.mp (hOd hij) hi hj
  · intro i hi
    obtain ⟨p, hpD, hpO⟩ := hmeet i hi
    exact mem_biUnion hpD hpO

/-- **Block lemma.** An approximate union homomorphism whose output on each of a sequence of
disjoint finite output blocks (covering a final segment) depends only on the input in a
corresponding disjoint finite input block is, modulo finite sets, `Θ ∅` together with a
completely additive map with finite values. -/
theorem exists_addMap_of_blocks {Θ : Set ℕ → Set ℕ} (hΘ : ∀ X Y, Θ (X ∪ Y) =* Θ X ∪ Θ Y)
    {B O : ℕ → Set ℕ} (hB : ∀ i, (B i).Finite) (hO : ∀ i, (O i).Finite)
    (hBd : Pairwise (Disjoint on B)) (hOd : Pairwise (Disjoint on O)) {M : ℕ}
    (hcov : ∀ p, M ≤ p → ∃ i, p ∈ O i) (hdep : ∀ i X, Θ X ∩ O i = Θ (X ∩ B i) ∩ O i) :
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ (∀ m, (∀ i, m ∉ B i) → g m = ∅) ∧
      ∀ X, Θ X =* Θ ∅ ∪ addMap g X := by
  classical
  set g : ℕ → Set ℕ := fun m =>
    {p | ∃ i, BlockGood Θ (B i) (O i) ∧ m ∈ B i ∧ p ∈ Θ {m} ∧ p ∈ O i} with hg
  have hgB : ∀ m i, m ∈ B i → g m ⊆ O i := by
    rintro m i hmi p ⟨j, -, hmj, -, hpj⟩
    by_cases hji : j = i
    · exact hji ▸ hpj
    · exact absurd hmi (disjoint_left.mp (hBd hji) hmj)
  have hgnil : ∀ m, (∀ i, m ∉ B i) → g m = ∅ := by
    intro m hm
    ext p
    simp only [hg, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists, not_and]
    exact fun i _ hmi => absurd hmi (hm i)
  refine ⟨g, fun m => ?_, hgnil, fun X => ?_⟩
  · by_cases h : ∃ i, m ∈ B i
    · obtain ⟨i, hi⟩ := h
      exact (hO i).subset (hgB m i hi)
    · rw [hgnil m (by simpa only [not_exists] using h)]
      exact finite_empty
  · have hbad := finite_not_blockGood hΘ hBd hOd hdep
    refine AlmostEq.of_symmDiff_subset
      ((finite_Iio M).union (hbad.biUnion fun i _ => hO i)) fun p hp => ?_
    by_contra hcon
    simp only [mem_union, mem_Iio, mem_iUnion, mem_ofPred_eq, exists_prop, not_or, not_lt,
      not_exists, not_and] at hcon
    obtain ⟨hMp, hbadp⟩ := hcon
    obtain ⟨i, hpO⟩ := hcov p hMp
    have hgood : BlockGood Θ (B i) (O i) := by
      by_contra h
      exact hbadp i h hpO
    have h1 : p ∈ Θ X ↔ p ∈ Θ ∅ ∨ ∃ m ∈ X ∩ B i, p ∈ Θ {m} := by
      have := congrArg (p ∈ ·) ((hdep i X).trans
        (hgood.eq_iUnion (hB i) inter_subset_right))
      simpa only [mem_inter_iff, hpO, and_true, mem_union, mem_iUnion, exists_prop,
          eq_iff_iff] using this
    have h2 : p ∈ addMap g X ↔ ∃ m ∈ X ∩ B i, p ∈ Θ {m} := by
      simp only [addMap, mem_iUnion, exists_prop, hg, mem_ofPred_eq]
      constructor
      · rintro ⟨m, hmX, j, -, hmj, hpm, hpj⟩
        by_cases hji : j = i
        · subst hji
          exact ⟨m, ⟨hmX, hmj⟩, hpm⟩
        · exact absurd hpO (disjoint_left.mp (hOd hji) hpj)
      · rintro ⟨m, ⟨hmX, hmB⟩, hpm⟩
        exact ⟨m, hmX, i, hgood, hmB, hpm, hpO⟩
    rw [mem_symmDiff, mem_union, h1, h2] at hp
    rcases hp with ⟨h, h'⟩ | ⟨h, h'⟩ <;> exact h' h

/-! ### Disjointification -/

/-- A completely additive lifting with finite values on `P(A)` yields membership of `A` in
`Jca Φ`: cut the values down to `A` and remove from each value the points already used by
smaller indices. -/
theorem mem_Jca_of_addMap {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A : Set ℕ}
    {g : ℕ → Set ℕ} (hg : ∀ m, (g m).Finite) (hlift : LiftsOn Φ (addMap g) A) :
    A ∈ Jca Φ := by
  classical
  set h : ℕ → Set ℕ := fun m => {p | m ∈ A ∧ p ∈ g m ∧ ∀ m' < m, m' ∈ A → p ∉ g m'} with hh
  refine ⟨h, fun m => (hg m).subset fun p hp => hp.2.1, fun m hm => ?_, ?_, fun B hB => ?_⟩
  · ext p
    simp only [hh, hm, false_and, ofPred_false, mem_empty_iff_false]
  · intro m m' hmm'
    refine disjoint_left.mpr fun p hp hp' => ?_
    rcases lt_or_gt_of_ne hmm' with hlt | hlt
    · exact hp'.2.2 m hlt hp.1 hp.2.1
    · exact hp.2.2 m' hlt hp'.1 hp'.2.1
  · -- the points lost by the disjointification lie in two almost disjoint images
    have hsub : addMap h B ⊆ addMap g B := by
      simp only [addMap]
      exact biUnion_mono subset_rfl fun m _ p hp => hp.2.1
    have hloss : addMap g B \ addMap h B ⊆ addMap g B ∩ addMap g (A \ B) := by
      rintro p ⟨hpB, hph⟩
      refine ⟨hpB, ?_⟩
      simp only [addMap, mem_iUnion, exists_prop] at hpB hph ⊢
      obtain ⟨m, hmB, hpm⟩ := hpB
      have hex : ∃ m', m' ∈ A ∧ p ∈ g m' := ⟨m, hB hmB, hpm⟩
      refine ⟨Nat.find hex, ⟨(Nat.find_spec hex).1, fun hfB => hph ⟨Nat.find hex, hfB, ?_⟩⟩,
        (Nat.find_spec hex).2⟩
      exact ⟨(Nat.find_spec hex).1, (Nat.find_spec hex).2,
        fun m' hm' hm'A hpm' => Nat.find_min hex hm' ⟨hm'A, hpm'⟩⟩
    have hfin : (addMap g B ∩ addMap g (A \ B)).Finite := by
      have h1 := (hlift B hB).inter (hlift (A \ B) sdiff_subset)
      have h2 := (hΦ.inter B (A \ B)).symm
      rw [inter_sdiff_self] at h2
      exact (h1.trans h2).finite_of_finite (hΦ.finite ∅ finite_empty)
    have hAE : addMap h B =* addMap g B := by
      rw [almostEq_iff, sdiff_eq_empty.mpr hsub]
      exact ⟨finite_empty, hfin.subset hloss⟩
    exact hAE.trans (hlift B hB)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_002

-- Source: OcaTrivial/AlmostPerm.lean
section _Consolidated_003

/-!
# A completely additive lifting of an automorphism of `P(ℕ)/Fin` is an almost permutation

Let `Φ` lift an automorphism of `P(ℕ)/Fin` and suppose `Φ` is lifted, modulo finite sets, by the
completely additive map `X ↦ ⋃ m ∈ X, g m` with finite values `g m`. We show
(`exists_perm_of_addMap`) that `Φ` is then induced by a bijection `e` between cofinite subsets
of `ℕ`: `Φ S` agrees modulo finite sets with the set of points `a` of the domain of `e` with
`e a ∈ S`.

The argument is elementary combinatorics and is our own write-up of a standard fact (it is not
claimed as new); it is the step "completely additive liftings of automorphisms are almost
permutations" used in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*,
arXiv:2412.09716 (preprint).

* All but finitely many points lie in at most one `g m`: otherwise one finds infinitely many such
  points with pairwise separated pairs of indices, and the set `X` of first indices makes the
  images of `X` and of its complement meet in an infinite set.
* All but finitely many points lie in some `g m`, since the image of `ℕ` is cofinite.
* Only finitely many indices `m` carry two points lying in no other `g m'` (by surjectivity), and
  only finitely many `g m` contain no such point (by injectivity).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace AlmostPerm

variable {Φ : Set ℕ → Set ℕ} {g : ℕ → Set ℕ}

/-- For a lifted endomorphism, `Φ X` and `Φ Xᶜ` are almost disjoint. -/
lemma inter_compl_finite (hΦ : LiftedHom Φ) (X : Set ℕ) : (Φ X ∩ Φ Xᶜ).Finite := by
  refine Set.Finite.subset (hΦ.compl X) ?_
  rintro p ⟨h1, h2⟩
  exact mem_symmDiff.2 (Or.inl ⟨h2, fun h => h.2 h1⟩)

/-- Membership in `addMap g X`. -/
lemma mem_addMap {X : Set ℕ} {p : ℕ} : p ∈ addMap g X ↔ ∃ m ∈ X, p ∈ g m := by
  simp only [addMap, mem_iUnion, exists_prop]

/-- A point of `g m` with `m ∈ X` lies in `addMap g X`. -/
lemma mem_addMap_of {X : Set ℕ} {p m : ℕ} (hm : m ∈ X) (hp : p ∈ g m) : p ∈ addMap g X :=
  mem_addMap.2 ⟨m, hm, hp⟩

/-- An index of a point: some `m` with `p ∈ g m` if there is one. -/
def ix (g : ℕ → Set ℕ) (p : ℕ) : ℕ := by
  classical
  exact if h : ∃ m, p ∈ g m then h.choose else 0

/-- The points lying in exactly one of the sets `g m`. -/
def Good (g : ℕ → Set ℕ) : Set ℕ := {p | ∃ m, p ∈ g m ∧ ∀ m', p ∈ g m' → m' = m}

/-- A point of `Good g` lies in the set indexed by its index. -/
lemma mem_g_ix {p : ℕ} (hp : p ∈ Good g) : p ∈ g (ix g p) := by
  obtain ⟨m, hm, -⟩ := hp
  have h : ∃ m, p ∈ g m := ⟨m, hm⟩
  unfold ix
  split_ifs
  exact h.choose_spec

/-- A point of `Good g` lies in no set `g m` other than the one indexed by its index. -/
lemma eq_ix {p : ℕ} (hp : p ∈ Good g) {m : ℕ} (hm : p ∈ g m) : m = ix g p := by
  obtain ⟨m₀, hm₀, huniq⟩ := id hp
  rw [huniq m hm, huniq _ (mem_g_ix hp)]

/-- The indices carrying two distinct points of `Good g`. -/
def M (g : ℕ → Set ℕ) : Set ℕ :=
  {m | ∃ p q, p ∈ Good g ∧ q ∈ Good g ∧ p ≠ q ∧ ix g p = m ∧ ix g q = m}

section lift

variable (hΦ : LiftedAut Φ) (hg : ∀ m, (g m).Finite) (hlift : ∀ X, addMap g X =* Φ X)
include hΦ hlift

/-- The images of `X` and of `Xᶜ` under the additive lifting are almost disjoint. -/
lemma addMap_inter_compl_finite (X : Set ℕ) : (addMap g X ∩ addMap g Xᶜ).Finite := by
  refine (((Set.Finite.union (hlift X) (hlift Xᶜ))).union
    (inter_compl_finite hΦ.toLiftedHom X)).subset ?_
  rintro p ⟨h1, h2⟩
  by_cases a : p ∈ Φ X <;> by_cases b : p ∈ Φ Xᶜ <;> simp [mem_symmDiff, *]

/-- All but finitely many points lie in some `g m`. -/
lemma finite_noIndex : {p | ∀ m, p ∉ g m}.Finite := by
  refine (Set.Finite.union (hlift univ) hΦ.univ_cofinite).subset ?_
  intro p hp
  have : p ∉ addMap g univ := by simpa only [addMap, mem_univ, iUnion_true, mem_iUnion, not_exists,
      mem_ofPred_eq] using hp
  by_cases h : p ∈ Φ univ <;> simp [mem_symmDiff, *]

include hg in
/-- All but finitely many points lie in at most one `g m`. -/
lemma finite_twoIndices : {p | ∃ m m', m < m' ∧ p ∈ g m ∧ p ∈ g m'}.Finite := by
  by_contra hinf
  have hex : ∀ N : ℕ, ∃ q : ℕ × ℕ × ℕ, q.2.1 < q.2.2 ∧ q.1 ∈ g q.2.1 ∧ q.1 ∈ g q.2.2 ∧
      ∀ k ≤ N, q.1 ∉ g k := by
    intro N
    have hfin : (⋃ k ∈ Iic N, g k).Finite := (finite_Iic N).biUnion fun k _ => hg k
    obtain ⟨p, hpD, hpN⟩ := (Set.Infinite.sdiff hinf hfin).nonempty
    obtain ⟨m, m', hmm', hm, hm'⟩ := hpD
    exact ⟨(p, m, m'), hmm', hm, hm', fun k hk hpk => hpN (mem_biUnion (mem_Iic.2 hk) hpk)⟩
  choose nx hnx using hex
  let Q : ℕ → ℕ × ℕ × ℕ := fun i => Nat.rec (nx 0) (fun _ q => nx q.2.2) i
  have hQs : ∀ i, Q (i + 1) = nx (Q i).2.2 := fun i => rfl
  have hspec : ∀ i, ∃ N, Q i = nx N := fun i => by
    cases i with
    | zero => exact ⟨0, rfl⟩
    | succ i => exact ⟨_, hQs i⟩
  have h1 : ∀ i, (Q i).2.1 < (Q i).2.2 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).1
  have hm1 : ∀ i, (Q i).1 ∈ g (Q i).2.1 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).2.1
  have hm2 : ∀ i, (Q i).1 ∈ g (Q i).2.2 := fun i => by
    obtain ⟨N, hN⟩ := hspec i; rw [hN]; exact (hnx N).2.2.1
  have havoid : ∀ i, ∀ k ≤ (Q i).2.2, (Q (i + 1)).1 ∉ g k := fun i => by
    rw [hQs]; exact (hnx _).2.2.2
  have hstep : ∀ i, (Q i).2.2 < (Q (i + 1)).2.1 := fun i => by
    by_contra h
    exact havoid i _ (not_lt.1 h) (hm1 (i + 1))
  have hc : StrictMono fun i => (Q i).2.1 :=
    strictMono_nat_of_lt_succ fun i => (h1 i).trans (hstep i)
  have hd : StrictMono fun i => (Q i).2.2 :=
    strictMono_nat_of_lt_succ fun i => (hstep i).trans (h1 (i + 1))
  set X : Set ℕ := range fun i => (Q i).2.1 with hX
  have hdX : ∀ i, (Q i).2.2 ∉ X := by
    rintro i ⟨j, hj⟩
    have hj' : (Q j).2.1 = (Q i).2.2 := hj
    rcases le_or_gt j i with hji | hij
    · have : (Q j).2.1 ≤ (Q i).2.1 := hc.monotone hji
      have := h1 i
      omega
    · have : (Q (i + 1)).2.1 ≤ (Q j).2.1 := hc.monotone (Nat.succ_le_of_lt hij)
      have := hstep i
      omega
  have hmem : ∀ i, (Q i).1 ∈ addMap g X ∩ addMap g Xᶜ := fun i =>
    ⟨mem_addMap_of (mem_range_self i) (hm1 i), mem_addMap_of (hdX i) (hm2 i)⟩
  have hkey : ∀ i j, i < j → (Q i).1 ≠ (Q j).1 := by
    intro i j hij heq
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hij
    have hle : (Q i).2.1 ≤ (Q (i + k)).2.2 :=
      (h1 i).le.trans (hd.monotone (Nat.le_add_right i k))
    exact havoid (i + k) _ hle (heq ▸ hm1 i)
  have hinj : Injective fun i => (Q i).1 := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact absurd hij (hkey i j h)
    · exact h
    · exact absurd hij.symm (hkey j i h)
  exact ((infinite_range_of_injective hinj).mono (range_subset_iff.2 hmem))
    (addMap_inter_compl_finite hΦ hlift X)

include hg in
/-- All but finitely many points lie in exactly one `g m`. -/
lemma compl_good_finite : (Good g)ᶜ.Finite := by
  refine ((finite_noIndex hΦ hlift).union (finite_twoIndices hΦ hg hlift)).subset ?_
  intro p hp
  by_cases h : ∃ m, p ∈ g m
  · obtain ⟨m, hm⟩ := h
    right
    have : ∃ m', p ∈ g m' ∧ m' ≠ m := by
      by_contra hc
      push Not at hc
      exact hp ⟨m, hm, hc⟩
    obtain ⟨m', hm', hne⟩ := this
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact ⟨m', m, hlt, hm', hm⟩
    · exact ⟨m, m', hlt, hm, hm'⟩
  · left
    push Not at h
    exact h

/-- Only finitely many indices carry two distinct points of `Good g`. -/
lemma finite_M : (M g).Finite := by
  classical
  have hex : ∀ m ∈ M g, ∃ pq : ℕ × ℕ, pq.1 ∈ Good g ∧ pq.2 ∈ Good g ∧ pq.1 ≠ pq.2 ∧
      ix g pq.1 = m ∧ ix g pq.2 = m := by
    rintro m ⟨p, q, hp, hq, hpq, hpm, hqm⟩
    exact ⟨(p, q), hp, hq, hpq, hpm, hqm⟩
  choose! ts hts using hex
  set t : ℕ → ℕ := fun m => (ts m).1 with ht
  set s : ℕ → ℕ := fun m => (ts m).2 with hs
  have htinj : InjOn t (M g) := fun m₁ h₁ m₂ h₂ h => by
    rw [← (hts m₁ h₁).2.2.2.1, ← (hts m₂ h₂).2.2.2.1]
    exact congrArg (ix g) h
  have hsinj : InjOn s (M g) := fun m₁ h₁ m₂ h₂ h => by
    rw [← (hts m₁ h₁).2.2.2.2, ← (hts m₂ h₂).2.2.2.2]
    exact congrArg (ix g) h
  obtain ⟨X, hX⟩ := hΦ.surjective (t '' M g)
  have hX' : addMap g X =* t '' M g := AlmostEq.trans (hlift X) hX
  have hA : {m ∈ M g | t m ∉ addMap g X}.Finite := by
    refine Set.Finite.of_finite_image (Set.Finite.subset hX' ?_) (htinj.mono fun _ h => h.1)
    rintro _ ⟨m, ⟨hm, hmX⟩, rfl⟩
    exact mem_symmDiff.2 (Or.inr ⟨mem_image_of_mem t hm, hmX⟩)
  have hB : {m ∈ M g | t m ∈ addMap g X}.Finite := by
    refine Set.Finite.of_finite_image (Set.Finite.subset hX' ?_) (hsinj.mono fun _ h => h.1)
    rintro _ ⟨m, ⟨hm, hmX⟩, rfl⟩
    obtain ⟨htg, hsg, hne, hti, hsi⟩ := hts m hm
    obtain ⟨m', hm'X, htm'⟩ := mem_addMap.1 hmX
    have hm' : m' = m := (eq_ix htg htm').trans hti
    subst hm'
    refine mem_symmDiff.2 (Or.inl ⟨mem_addMap_of hm'X ?_, ?_⟩)
    · have := mem_g_ix hsg
      rwa [hsi] at this
    · rintro ⟨m'', hm'', heq⟩
      have h1 : m'' = m' := by
        rw [← (hts m'' hm'').2.2.2.1, ← hsi]
        exact congrArg (ix g) heq
      subst h1
      exact hne heq
  refine (hA.union hB).subset ?_
  intro m hm
  by_cases h : t m ∈ addMap g X
  · exact Or.inr ⟨hm, h⟩
  · exact Or.inl ⟨hm, h⟩

end lift

end AlmostPerm

open AlmostPerm in
/-- A lifted automorphism of `P(ℕ)/Fin` with a completely additive lifting by finite sets is
induced by a bijection `e : A ≃ B` between cofinite sets: `Φ S` agrees modulo finite sets with
`{a ∈ A | e a ∈ S}`. -/
theorem exists_perm_of_addMap {Φ : Set ℕ → Set ℕ} (hΦ : LiftedAut Φ) (g : ℕ → Set ℕ)
    (hg : ∀ m, (g m).Finite) (hlift : ∀ X, addMap g X =* Φ X) :
    ∃ (A B : Set ℕ) (e : A ≃ B), Aᶜ.Finite ∧ Bᶜ.Finite ∧
      ∀ S, Φ S =* Subtype.val '' (e ⁻¹' (Subtype.val ⁻¹' S)) := by
  classical
  set A : Set ℕ := {p | p ∈ Good g ∧ ∀ q ∈ Good g, ix g q = ix g p → q = p} with hAdef
  have hinj : InjOn (ix g) A := fun p hp q hq h => (hp.2 q hq.1 h.symm).symm
  have hAc : Aᶜ.Finite := by
    refine ((compl_good_finite hΦ hg hlift).union
      ((finite_M hΦ hlift).biUnion fun m _ => hg m)).subset ?_
    intro p hp
    by_cases hpg : p ∈ Good g
    · right
      have : ∃ q ∈ Good g, ix g q = ix g p ∧ q ≠ p := by
        by_contra hc
        push Not at hc
        exact hp ⟨hpg, hc⟩
      obtain ⟨q, hq, hqi, hqp⟩ := this
      exact mem_biUnion (show ix g p ∈ M g from ⟨q, p, hq, hpg, hqp, hqi, rfl⟩) (mem_g_ix hpg)
    · exact Or.inl hpg
  refine ⟨A, ix g '' A, Equiv.Set.imageOfInjOn (ix g) A hinj, hAc, ?_, ?_⟩
  · set Z : Set ℕ := {m | ∀ p ∈ g m, p ∉ Good g} with hZdef
    have hZ : Z.Finite := by
      apply hΦ.injective
      refine ((compl_good_finite hΦ hg hlift).union (hlift Z)).subset ?_
      intro p hp
      by_cases h : p ∈ addMap g Z
      · left
        obtain ⟨m, hm, hpm⟩ := mem_addMap.1 h
        exact hm p hpm
      · right
        exact mem_symmDiff.2 (Or.inr ⟨hp, h⟩)
    refine (hZ.union (finite_M hΦ hlift)).subset ?_
    intro m hm
    by_cases h : ∀ p ∈ g m, p ∉ Good g
    · exact Or.inl h
    · right
      push Not at h
      obtain ⟨p, hpm, hpg⟩ := h
      have hix : ix g p = m := (eq_ix hpg hpm).symm
      have hpA : p ∉ A := fun hpA => hm ⟨p, hpA, hix⟩
      have : ∃ q ∈ Good g, ix g q = ix g p ∧ q ≠ p := by
        by_contra hc
        push Not at hc
        exact hpA ⟨hpg, hc⟩
      obtain ⟨q, hq, hqi, hqp⟩ := this
      exact ⟨q, p, hq, hpg, hqp, hqi.trans hix, hix⟩
  · intro S
    refine AlmostEq.trans (hlift S).symm (Set.Finite.subset hAc ?_)
    intro p hp hpA
    have key : p ∈ addMap g S ↔
        p ∈ Subtype.val '' (Equiv.Set.imageOfInjOn (ix g) A hinj ⁻¹' (Subtype.val ⁻¹' S)) := by
      constructor
      · intro h
        obtain ⟨m, hmS, hpm⟩ := mem_addMap.1 h
        refine ⟨⟨p, hpA⟩, ?_, rfl⟩
        change ix g p ∈ S
        rwa [← eq_ix hpA.1 hpm]
      · rintro ⟨a, ha, rfl⟩
        exact mem_addMap_of (show ix g a ∈ S from ha) (mem_g_ix a.property.1)
    rcases mem_symmDiff.1 hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact h2 (key.1 h1)
    · exact h2 (key.2 h1)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_003

-- Source: OcaTrivial/CatBasic.lean
section _Consolidated_004

/-!
# Category facts on `P(ℕ)`: hereditary sets and comeagre sets in clopen pieces

For the Cantor topology on `P(ℕ)` this file proves:

* `exists_infinite_subset_mem`: a hereditary non-meagre family contains an infinite subset of
  every infinite set;
* `exists_blocks_of_isMeagre`: for a hereditary meagre family `H` there are pairwise disjoint
  nonempty finite sets `F j` such that no union of infinitely many of them lies in `H`;
* `exists_blocks_of_relComeager`: a relatively comeagre subset of a clopen piece `Cyl A d t` of
  `P(A)` contains every member of the piece that agrees with a fixed pattern `s n` on infinitely
  many of a sequence of consecutive intervals.

All three rest on one recursive construction of consecutive intervals (`exists_seq_blocks`),
which in turn rests on a single-step lemma (`block_step`): given a set `O` containing, densely in
the piece, the traces of basic cylinders, one can extend a finite pattern so that every member of
the piece following the pattern lies in `O`, whatever it does below the interval.

The first two facts are standard; the first is used in De Bondt–Farah–Vignati and the second is
the direction of the Jalali-Naini–Talagrand characterisation of meagre ideals that is needed
there. The proofs here follow the plan of B. De Bondt, I. Farah, A. Vignati, *Trivial
isomorphisms between reduced products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's
trick, with applications*, arXiv:2412.09716 (preprint); the uniform single-step construction is
our own arrangement of the standard arguments and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Convergence and basic cylinders -/

/-- Convergence in `P(ℕ)` is pointwise eventual agreement of membership. -/
lemma tendsto_nhds_iff_eventually_mem {α : Type*} {l : Filter α} {f : α → Set ℕ}
    {Y : Set ℕ} : Tendsto f l (𝓝 Y) ↔ ∀ n, ∀ᶠ j in l, (n ∈ f j ↔ n ∈ Y) := by
  rw [isInducing_chi.tendsto_nhds_iff, tendsto_pi_nhds]
  refine forall_congr' fun n => ?_
  rw [nhds_discrete, tendsto_pure]
  simp only [comp_apply, chi, decide_eq_decide]

/-- Membership in a cylinder, pointwise. -/
lemma mem_cyl_iff {d X Y : Set ℕ} : X ∈ cyl d Y ↔ ∀ n ∈ d, (n ∈ X ↔ n ∈ Y) := by
  simp only [cyl, mem_ofPred_eq, Set.ext_iff, mem_inter_iff]
  exact forall_congr' fun n => by by_cases hn : n ∈ d <;> simp [hn]

/-- A set lies in every cylinder around itself. -/
lemma mem_cyl_self (d Y : Set ℕ) : Y ∈ cyl d Y := mem_cyl_iff.2 fun _ _ => Iff.rfl

/-- Longer windows give smaller cylinders. -/
lemma cyl_Iio_mono {m m' : ℕ} (h : m ≤ m') (Y : Set ℕ) : cyl (Iio m') Y ⊆ cyl (Iio m) Y :=
  fun _ hX => mem_cyl_iff.2 fun n hn => mem_cyl_iff.1 hX n (lt_of_lt_of_le hn h)

/-- Every open neighbourhood of `Y` contains a basic cylinder around `Y`. -/
lemma exists_cyl_subset {W : Set (Set ℕ)} (hW : IsOpen W) {Y : Set ℕ} (hY : Y ∈ W) :
    ∃ m, cyl (Iio m) Y ⊆ W := by
  by_contra! h
  choose Z hZ hZW using fun m => not_subset.1 (h m)
  have hlim : Tendsto Z atTop (𝓝 Y) := by
    rw [tendsto_nhds_iff_eventually_mem]
    intro n
    filter_upwards [eventually_gt_atTop n] with m hm
    exact mem_cyl_iff.1 (hZ m) n hm
  obtain ⟨m, hm⟩ := (hlim.eventually (hW.mem_nhds hY)).exists
  exact hZW m hm

/-- A residual set contains the intersection of a decreasing sequence of dense open sets. -/
lemma exists_antitone_of_mem_residual {Z : Type*} [TopologicalSpace Z] {s : Set Z}
    (hs : s ∈ residual Z) : ∃ O : ℕ → Set Z, (∀ n, IsOpen (O n)) ∧ (∀ n, Dense (O n)) ∧
      Antitone O ∧ ⋂ n, O n ⊆ s := by
  obtain ⟨S, hSo, hSd, hSc, hS⟩ := mem_residual_iff.1 hs
  obtain ⟨f, hf⟩ := (hSc.insert univ).exists_eq_range (insert_nonempty _ _)
  have hfo : ∀ n, IsOpen (f n) ∧ Dense (f n) := fun n => by
    have : f n ∈ insert univ S := hf ▸ mem_range_self n
    rcases this with h | h
    · rw [h]; exact ⟨isOpen_univ, dense_univ⟩
    · exact ⟨hSo _ h, hSd _ h⟩
  have hopen : ∀ n, IsOpen (⋂ i ∈ Finset.range n, f i) := fun n =>
    isOpen_biInter_finset fun i _ => (hfo i).1
  refine ⟨fun n => ⋂ i ∈ Finset.range (n + 1), f i, fun n => hopen _, fun n => ?_, ?_, ?_⟩
  · induction n with
    | zero => simpa only [zero_add, Finset.range_one, Finset.mem_singleton,
        iInter_iInter_eq_left] using (hfo 0).2
    | succ k ih =>
      simp only at ih ⊢
      rw [Finset.range_add_one, Finset.set_biInter_insert]
      exact (hfo (k + 1)).2.inter_of_isOpen_left ih (hfo (k + 1)).1
  · intro m n hmn
    exact biInter_subset_biInter_left (by simpa using hmn)
  · intro x hx
    refine hS fun t ht => ?_
    have : t ∈ range f := hf ▸ mem_insert_of_mem _ ht
    obtain ⟨n, rfl⟩ := this
    exact mem_iInter₂.1 (mem_iInter.1 hx n) n (by simp)

/-! ### Cylinder-dense sets and the block construction -/

/-- `O` contains, densely in `U`, the traces on `U` of basic cylinders: every basic cylinder
around a point of `U` contains a point of `U` some basic cylinder around which has its trace on
`U` inside `O`. -/
def CylDense (U O : Set (Set ℕ)) : Prop :=
  ∀ Y ∈ U, ∀ n, ∃ Z ∈ U, Z ∈ cyl (Iio n) Y ∧ ∃ m ≥ n, ∀ X ∈ U, X ∈ cyl (Iio m) Z → X ∈ O

/-- The piece `Cyl univ ∅ ∅` is all of `P(ℕ)`. -/
lemma mem_Cyl_univ_empty (X : Set ℕ) : X ∈ Cyl univ ∅ ∅ := by simp [Cyl]

/-- A dense open subset of `P(ℕ)` is cylinder-dense in the whole space. -/
lemma cylDense_of_isOpen_of_dense {O : Set (Set ℕ)} (ho : IsOpen O) (hd : Dense O) :
    CylDense (Cyl univ ∅ ∅) O := by
  intro Y _ n
  obtain ⟨Z, hZc, hZO⟩ := hd.inter_open_nonempty _ (isClopen_cyl (finite_Iio n) Y).isOpen
    ⟨Y, mem_cyl_self _ _⟩
  obtain ⟨m, hm⟩ := exists_cyl_subset ho hZO
  exact ⟨Z, mem_Cyl_univ_empty Z, hZc, max n m, le_max_left _ _,
    fun X _ hX => hm (cyl_Iio_mono (le_max_right _ _) Z hX)⟩

/-- A dense open subset of a subspace `U` of `P(ℕ)` is cylinder-dense in `U`. -/
lemma cylDense_of_subtype {U : Set (Set ℕ)} {O : Set U} (ho : IsOpen O) (hd : Dense O) :
    CylDense U (Subtype.val '' O) := by
  intro Y hY n
  have hV : IsOpen (Subtype.val ⁻¹' cyl (Iio n) Y : Set U) :=
    (isClopen_cyl (finite_Iio n) Y).isOpen.preimage continuous_subtypeVal
  obtain ⟨z, hzV, hzO⟩ := hd.inter_open_nonempty _ hV ⟨⟨Y, hY⟩, mem_cyl_self _ _⟩
  obtain ⟨W, hW, hWO⟩ := isOpen_induced_iff.1 ho
  have hzW : z.val ∈ W := by rw [← hWO] at hzO; exact hzO
  obtain ⟨m, hm⟩ := exists_cyl_subset hW hzW
  refine ⟨z.val, z.property, hzV, max n m, le_max_left _ _, fun X hX hXc => ?_⟩
  refine ⟨⟨X, hX⟩, ?_, rfl⟩
  rw [← hWO]
  exact hm (cyl_Iio_mono (le_max_right _ _) _ hXc)

/-- One step of the block construction: inside the piece `Cyl A d t` with `d` below `a`, a finite
pattern `s0` on `[a, b0)` extends to a pattern `s` on some `[a, b)` such that every member of the
piece following `s` on `[a, b)` lies in `O`. -/
lemma block_step {A d t : Set ℕ} {O : Set (Set ℕ)} (hO : CylDense (Cyl A d t) O) {a b0 : ℕ}
    (hd : d ⊆ Iio a) (hab : a ≤ b0) {s0 : Set ℕ} (hs0 : s0 ⊆ A ∩ Ico a b0) :
    ∃ b ≥ b0, ∃ s ⊆ A ∩ Ico a b, s ∩ Iio b0 = s0 ∧
      ∀ X ∈ Cyl A d t, X ∩ Ico a b = s → X ∈ O := by
  have key : ∀ W : Set (Set ℕ), W.Finite → ∃ b ≥ b0, ∃ s ⊆ A ∩ Ico a b, s ∩ Iio b0 = s0 ∧
      ∀ X ∈ Cyl A d t, X ∩ Iio a ∈ W → X ∩ Ico a b = s → X ∈ O := by
    intro W hW
    induction W, hW using Set.Finite.induction_on with
    | empty =>
      refine ⟨b0, le_rfl, s0, hs0, inter_eq_left.2 fun n hn => (hs0 hn).2.2, ?_⟩
      intro X _ h
      exact absurd h (notMem_empty _)
    | @insert w W _ _ ih =>
      obtain ⟨b, hb, s, hsA, hs, hX⟩ := ih
      by_cases hw : ∃ Y ∈ Cyl A d t, Y ∩ Iio a = w
      · obtain ⟨Y, hY, rfl⟩ := hw
        have hY' : Y ∩ Iio a ∪ s ∈ Cyl A d t := by
          refine ⟨union_subset (inter_subset_left.trans hY.1) (hsA.trans inter_subset_left), ?_⟩
          rw [← hY.2]
          ext n
          simp only [mem_inter_iff, mem_union, mem_Iio]
          constructor
          · rintro ⟨h | h, hn⟩
            · exact ⟨h.1, hn⟩
            · exact absurd (hd hn) (not_lt.2 (hsA h).2.1)
          · rintro ⟨h, hn⟩
            exact ⟨Or.inl ⟨h, hd hn⟩, hn⟩
        obtain ⟨Z, hZ, hZc, m, hm, hZO⟩ := hO _ hY' b
        have hZc' := mem_cyl_iff.1 hZc
        refine ⟨m, hb.trans hm, Z ∩ Ico a m, fun n hn => ⟨hZ.1 hn.1, hn.2⟩, ?_, ?_⟩
        · ext n
          simp only [mem_inter_iff, mem_Ico, mem_Iio]
          constructor
          · rintro ⟨⟨hnZ, han, -⟩, hnb0⟩
            rcases (hZc' n (lt_of_lt_of_le hnb0 hb)).1 hnZ with h1 | h1
            · exact absurd h1.2 (not_lt.2 han)
            · rw [← hs]
              exact ⟨h1, hnb0⟩
          · intro hn
            have h0 := hs0 hn
            have hnb : n < b := lt_of_lt_of_le h0.2.2 hb
            refine ⟨⟨(hZc' n hnb).2 (Or.inr ?_), h0.2.1, lt_of_lt_of_le hnb hm⟩, h0.2.2⟩
            rw [← hs] at hn
            exact hn.1
        · rintro X hXU (hXw | hXW) hXs
          · apply hZO X hXU
            rw [mem_cyl_iff]
            intro n hn
            rw [mem_Iio] at hn
            by_cases han : n < a
            · have h1 := Set.ext_iff.1 hXw n
              simp only [mem_inter_iff, mem_Iio, han, and_true] at h1
              rw [h1, hZc' n (lt_of_lt_of_le han (hab.trans hb))]
              simp only [mem_union, mem_inter_iff, mem_Iio, han, and_true]
              exact ⟨Or.inl, fun h => h.elim id fun h' => absurd (hsA h').2.1 (not_le.2 han)⟩
            · have h1 := Set.ext_iff.1 hXs n
              simpa only [mem_inter_iff, mem_Ico, not_lt.1 han, hn, and_self, and_true] using h1
          · apply hX X hXU hXW
            ext n
            have h1 := Set.ext_iff.1 hXs n
            simp only [mem_inter_iff, mem_Ico] at h1 ⊢
            constructor
            · rintro ⟨hnX, han, hnb⟩
              have h2 := (h1.1 ⟨hnX, han, lt_of_lt_of_le hnb hm⟩).1
              rcases (hZc' n hnb).1 h2 with h3 | h3
              · exact absurd h3.2 (not_lt.2 han)
              · exact h3
            · intro hn
              have h0 := (hsA hn).2
              exact ⟨(h1.2 ⟨(hZc' n h0.2).2 (Or.inr hn), h0.1, lt_of_lt_of_le h0.2 hm⟩).1, h0⟩
      · refine ⟨b, hb, s, hsA, hs, ?_⟩
        rintro X hXU (h | h) hXs
        · exact absurd ⟨X, hXU, h⟩ hw
        · exact hX X hXU h hXs
  obtain ⟨b, hb, s, hsA, hs, hX⟩ := key (𝒫 (Iio a)) ((finite_Iio a).powerset)
  exact ⟨b, hb, s, hsA, hs, fun X hXU hXs => hX X hXU inter_subset_right hXs⟩

/-- The block construction: consecutive intervals `[a n, a (n + 1))` above `d` with patterns
`s n` such that every member of `Cyl A d t` following `s n` on the `n`-th interval lies in
`O n`; moreover `a n ∈ s n` whenever `a n ∈ A`. -/
lemma exists_seq_blocks {A d t : Set ℕ} {O : ℕ → Set (Set ℕ)}
    (hO : ∀ n, CylDense (Cyl A d t) (O n)) {a0 : ℕ} (hd : d ⊆ Iio a0) :
    ∃ a : ℕ → ℕ, StrictMono a ∧ a 0 = a0 ∧ ∃ s : ℕ → Set ℕ,
      (∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) ∧ (∀ n, a n ∈ A → a n ∈ s n) ∧
      ∀ n, ∀ X ∈ Cyl A d t, X ∩ Ico (a n) (a (n + 1)) = s n → X ∈ O n := by
  have step : ∀ n c : ℕ, ∃ p : ℕ × Set ℕ, a0 ≤ c → c < p.1 ∧ p.2 ⊆ A ∩ Ico c p.1 ∧
      (c ∈ A → c ∈ p.2) ∧ ∀ X ∈ Cyl A d t, X ∩ Ico c p.1 = p.2 → X ∈ O n := by
    intro n c
    by_cases hc : a0 ≤ c
    · obtain ⟨b, hb, s, hsA, hs, hX⟩ := block_step (hO n) (a := c) (b0 := c + 1)
        (fun x hx => lt_of_lt_of_le (hd hx) hc) (Nat.le_succ c) (s0 := A ∩ {c})
        (by rintro x ⟨hxA, rfl⟩; exact ⟨hxA, le_rfl, Nat.lt_succ_self x⟩)
      refine ⟨(b, s), fun _ => ⟨hb, hsA, fun hcA => ?_, hX⟩⟩
      have : c ∈ s ∩ Iio (c + 1) := by rw [hs]; exact ⟨hcA, rfl⟩
      exact this.1
    · exact ⟨(0, ∅), fun h => absurd h hc⟩
  choose f hf using step
  let a : ℕ → ℕ := fun n => Nat.rec a0 (fun k ak => (f k ak).1) n
  have ha : ∀ n, a (n + 1) = (f n (a n)).1 := fun n => rfl
  have ha0 : ∀ n, a0 ≤ a n := by
    intro n
    induction n with
    | zero => exact le_rfl
    | succ k ih => rw [ha]; exact ih.trans (hf k (a k) ih).1.le
  refine ⟨a, strictMono_nat_of_lt_succ fun n => ?_, rfl, fun n => (f n (a n)).2, fun n => ?_,
    fun n => ?_, fun n => ?_⟩
  · rw [ha]; exact (hf n (a n) (ha0 n)).1
  · rw [ha]; exact (hf n (a n) (ha0 n)).2.1
  · exact (hf n (a n) (ha0 n)).2.2.1
  · rw [ha]; exact (hf n (a n) (ha0 n)).2.2.2

/-- Distinct consecutive intervals of a strictly increasing sequence are disjoint. -/
lemma disjoint_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {i j : ℕ} (hij : i ≠ j) :
    Disjoint (Ico (a i) (a (i + 1))) (Ico (a j) (a (j + 1))) := by
  rw [Set.disjoint_left]
  rintro x ⟨hx1, hx2⟩ ⟨hx3, hx4⟩
  rcases lt_or_gt_of_ne hij with h | h
  · have := ha.monotone (show _ + 1 ≤ _ from h)
    omega
  · have := ha.monotone (show _ + 1 ≤ _ from h)
    omega

/-! ### Comeagre sets in clopen pieces -/

/-- **Step D(c).** A relatively comeagre subset `C` of the clopen piece `Cyl A d t` of `P(A)`
(with `d` finite) contains every member of the piece that follows the pattern `s n` on the
interval `[a n, a (n + 1))` for infinitely many `n`, for suitable consecutive intervals above `d`
and patterns `s n ⊆ A`. -/
theorem exists_blocks_of_relComeager {A d t : Set ℕ} (hd : d.Finite) {C : Set (Set ℕ)}
    (hC : RelComeager (Cyl A d t) C) : ∃ a : ℕ → ℕ, StrictMono a ∧ d ⊆ Iio (a 0) ∧
      ∃ s : ℕ → Set ℕ, (∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) ∧
        ∀ X ∈ Cyl A d t, (∀ N, ∃ n ≥ N, X ∩ Ico (a n) (a (n + 1)) = s n) → X ∈ C := by
  obtain ⟨O, hOo, hOd, hOa, hOC⟩ := exists_antitone_of_mem_residual hC
  obtain ⟨N, hN⟩ := hd.bddAbove
  have hdN : d ⊆ Iio (N + 1) := fun x hx => Nat.lt_succ_of_le (hN hx)
  obtain ⟨a, ha, ha0, s, hsA, -, hX⟩ :=
    exists_seq_blocks (fun n => cylDense_of_subtype (hOo n) (hOd n)) hdN
  refine ⟨a, ha, ha0 ▸ hdN, s, hsA, fun X hXU hinf => ?_⟩
  have hmem : (⟨X, hXU⟩ : Cyl A d t) ∈ ⋂ n, O n := by
    refine mem_iInter.2 fun k => ?_
    obtain ⟨n, hn, hXn⟩ := hinf k
    obtain ⟨y, hy, hyX⟩ := hX n X hXU hXn
    have : y = ⟨X, hXU⟩ := Subtype.ext hyX
    exact hOa hn (this ▸ hy)
  exact hOC hmem

/-! ### Hereditary families -/

/-- **Step D(a).** A hereditary non-meagre family of subsets of `ℕ` contains an infinite subset of
every infinite set. -/
theorem exists_infinite_subset_mem (H : Set (Set ℕ)) (hH : ∀ X ∈ H, ∀ Y ⊆ X, Y ∈ H)
    (hm : ¬ IsMeagre H) {D : Set ℕ} (hD : D.Infinite) : ∃ B ⊆ D, B.Infinite ∧ B ∈ H := by
  by_contra! h
  apply hm
  let N : ℕ → Set (Set ℕ) := fun k => ⋂ n ∈ D ∩ Ici k, {Y | n ∉ Y}
  have hNc : ∀ k, IsClosed (N k) := fun k =>
    isClosed_biInter fun n _ => (isClopen_mem n).compl.isClosed
  have hNd : ∀ k, IsNowhereDense (N k) := by
    intro k
    rw [(hNc k).isNowhereDense_iff, eq_empty_iff_forall_notMem]
    intro Y hY
    obtain ⟨m, hm⟩ := exists_cyl_subset isOpen_interior hY
    obtain ⟨n, hnD, hn⟩ := hD.exists_gt (max k m)
    have h1 : insert n Y ∈ cyl (Iio m) Y := mem_cyl_iff.2 fun x hx => by
      have : x ≠ n := by
        have := le_max_right k m
        rw [mem_Iio] at hx
        omega
      simp only [mem_insert_iff, this, false_or]
    have h2 := interior_subset (hm h1)
    simp only [N, mem_iInter] at h2
    exact h2 n ⟨hnD, (le_max_left k m).trans hn.le⟩ (mem_insert n Y)
  refine (isMeagre_iUnion fun k => (hNd k).isMeagre).mono fun Y hY => ?_
  have hfin : (Y ∩ D).Finite := by
    by_contra hinf
    exact h _ inter_subset_right hinf (hH Y hY _ inter_subset_left)
  obtain ⟨k, hk⟩ := hfin.bddAbove
  refine mem_iUnion.2 ⟨k + 1, ?_⟩
  simp only [N, mem_iInter, mem_inter_iff, mem_Ici]
  intro n ⟨hnD, hkn⟩ hnY
  have := hk ⟨hnY, hnD⟩
  omega

/-- **Step D(b).** For a hereditary meagre family `H` of subsets of `ℕ` there are pairwise
disjoint nonempty finite sets `F j` such that no union of infinitely many of them belongs to
`H`. (Heredity of `H` is not needed for this direction.) -/
theorem exists_blocks_of_isMeagre (H : Set (Set ℕ)) (_hH : ∀ X ∈ H, ∀ Y ⊆ X, Y ∈ H)
    (hm : IsMeagre H) : ∃ F : ℕ → Set ℕ, (∀ j, (F j).Finite ∧ (F j).Nonempty) ∧
      Pairwise (Function.onFun Disjoint F) ∧
      ∀ S : Set ℕ, S.Infinite → (⋃ j ∈ S, F j) ∉ H := by
  obtain ⟨O, hOo, hOd, hOa, hOH⟩ := exists_antitone_of_mem_residual hm
  obtain ⟨a, ha, -, s, hsA, has, hX⟩ := exists_seq_blocks
    (fun n => cylDense_of_isOpen_of_dense (hOo n) (hOd n)) (empty_subset (Iio 0))
  have hsI : ∀ j, s j ⊆ Ico (a j) (a (j + 1)) := fun j x hx => (hsA j hx).2
  refine ⟨s, fun j => ⟨(finite_Ico _ _).subset (hsI j), ⟨a j, has j trivial⟩⟩,
    fun i j hij => (disjoint_Ico_of_strictMono ha hij).mono (hsI i) (hsI j), ?_⟩
  intro S hS hYH
  set Y := ⋃ j ∈ S, s j with hYdef
  obtain ⟨k, hk⟩ : ∃ k, Y ∉ O k := by
    by_contra! h
    exact hOH (mem_iInter.2 h) hYH
  obtain ⟨j, hjS, hkj⟩ := hS.exists_gt k
  refine hk (hOa hkj.le (hX j Y (mem_Cyl_univ_empty Y) ?_))
  ext x
  simp only [hYdef, mem_inter_iff, mem_iUnion]
  constructor
  · rintro ⟨⟨i, hiS, hxi⟩, hx⟩
    by_cases hij : i = j
    · exact hij ▸ hxi
    · exact absurd hx (Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hij) (hsI i hxi))
  · intro hx
    exact ⟨⟨j, hjS, hx⟩, hsI j hx⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_004

-- Source: OcaTrivial/SharpPrelim.lean
section _Consolidated_005

/-!
# Elementary facts about `delta` and `pref`

Basic lemmas used in the proofs of `OCA_T → OCA#` and of the selector dichotomy: the longest
common prefix `delta a b` of two distinct binary sequences is characterised by agreement below it
and disagreement at it; prefixes of equal length coincide exactly when the sequences agree below
that length; and a continuous map into a discrete space pulls back every set to an open set.

These are routine facts, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- Two `List.ofFn` prefixes of the same length agree iff the functions agree below it. -/
lemma ofFn_eq_ofFn_iff {α : Type*} {f g : ℕ → α} {n : ℕ} :
    (List.ofFn fun i : Fin n => f i) = (List.ofFn fun i : Fin n => g i) ↔
      ∀ i < n, f i = g i := by
  rw [List.ofFn_inj]
  constructor
  · intro h i hi
    exact congrFun h ⟨i, hi⟩
  · intro h
    funext i
    exact h i i.isLt

/-- Prefixes of equal length agree iff the sequences agree below that length. -/
lemma pref_eq_pref_iff {a b : ℕ → Bool} {n : ℕ} : pref a n = pref b n ↔ ∀ i < n, a i = b i :=
  ofFn_eq_ofFn_iff

/-- The prefix of length `n` has length `n`. -/
@[simp] lemma length_pref (a : ℕ → Bool) (n : ℕ) : (pref a n).length = n := by
  simp only [pref, List.length_ofFn]

/-- Two distinct sequences disagree at `delta a b` and agree below it. -/
lemma delta_spec {a b : ℕ → Bool} (h : a ≠ b) :
    a (delta a b) ≠ b (delta a b) ∧ ∀ i < delta a b, a i = b i := by
  classical
  have hex : ∃ n, a n ≠ b n := by
    by_contra hc
    push Not at hc
    exact h (funext hc)
  have hd : delta a b = Nat.find hex := by
    unfold delta
    rw [dite_eq_left_of_eq_true (eq_true hex)]
  rw [hd]
  exact ⟨Nat.find_spec hex, fun i hi => not_not.1 (Nat.find_min hex hi)⟩

/-- `delta a b` is the first index at which `a` and `b` differ. -/
lemma delta_eq_of {a b : ℕ → Bool} {d : ℕ} (hlt : ∀ i < d, a i = b i) (hd : a d ≠ b d) :
    delta a b = d := by
  have hab : a ≠ b := fun h => hd (h ▸ rfl)
  obtain ⟨h1, h2⟩ := delta_spec hab
  rcases lt_trichotomy (delta a b) d with h | h | h
  · exact absurd (hlt _ h) h1
  · exact h
  · exact absurd (h2 _ h) hd

/-- Agreement below `n` forces `n ≤ delta a b` for distinct sequences. -/
lemma le_delta {a b : ℕ → Bool} (hab : a ≠ b) {n : ℕ} (hn : ∀ i < n, a i = b i) :
    n ≤ delta a b := by
  by_contra hlt
  push Not at hlt
  exact (delta_spec hab).1 (hn _ hlt)

/-- `delta` is symmetric. -/
lemma delta_comm (a b : ℕ → Bool) : delta a b = delta b a := by
  by_cases hab : a = b
  · rw [hab]
  · obtain ⟨h1, h2⟩ := delta_spec hab
    exact (delta_eq_of (fun i hi => (h2 i hi).symm) (Ne.symm h1)).symm

/-- The meets `pref a (delta a b)` and `pref b (delta b a)` coincide. -/
lemma pref_delta_comm {a b : ℕ → Bool} (hab : a ≠ b) :
    pref b (delta b a) = pref a (delta a b) := by
  rw [delta_comm b a, pref_eq_pref_iff]
  exact fun i hi => ((delta_spec hab).2 i hi).symm

/-- Preimages under a continuous map into a discrete space are open. -/
lemma isOpen_setOf_of_discrete {Z α : Type*} [TopologicalSpace Z] [TopologicalSpace α]
    [DiscreteTopology α] {g : Z → α} (hg : Continuous g) (p : α → Prop) :
    IsOpen {z | p (g z)} :=
  hg.isOpen_preimage {a | p a} (isOpen_discrete _)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_005

-- Source: OcaTrivial/TreeLex.lean
section _Consolidated_006

/-!
# A Baire measurable selector for closed subsets of `P(ℕ) × P(ℕ)`

For a closed set `Z ⊆ P(ℕ) × P(ℕ)` we define `Tree.lex Z X`, the lexicographically least element
of the section `{Y | (X, Y) ∈ Z}` (when the section is nonempty), by choosing its bits greedily:
the bit at `i` is `0` exactly when some element of the section has the bits chosen so far and
omits `i`. We prove:

* `Tree.lex_mem`: if the section at `X` is nonempty, then `(X, lex Z X) ∈ Z`;
* `Tree.baireMeasurableSet_mem_lex`: for a continuous `e : W → P(ℕ)` each set
  `{w | k ∈ lex Z (e w)}` is Baire measurable (it is a countable Boolean combination of
  projections of closed subsets of the compact space `P(ℕ) × P(ℕ)`, which are closed);
* `Tree.baireMeasurableSet_preimage_of_mem`: a map into `P(ℕ)` all of whose membership sets are
  Baire measurable has Baire measurable preimages of open sets.

This selector takes the place of the Jankov–von Neumann uniformization theorem in the proof of
I. Farah, *Biba's trick, with applications*, arXiv:2412.09716 (preprint), Lemma 3.4
(Veličković's argument), as applied in B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint). The replacement (possible because the
guessing sets are closed here) and the greedy coding are our own; they are not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

/-! ### Cylinders below a bound -/

/-- Membership in a cylinder on `Iio m`. -/
lemma mem_cyl_Iio {m : ℕ} {Y t : Set ℕ} : Y ∈ cyl (Iio m) t ↔ ∀ k < m, (k ∈ Y ↔ k ∈ t) := by
  simp only [cyl, mem_ofPred_eq, Set.ext_iff, mem_inter_iff, mem_Iio]
  exact forall_congr' fun k => by by_cases hk : k < m <;> simp [hk]

/-- Every open neighbourhood of `X` contains all sets agreeing with `X` below some bound. -/
lemma exists_cyl_Iio_subset {U : Set (Set ℕ)} (hU : IsOpen U) {X : Set ℕ} (hX : X ∈ U) :
    ∃ m, ∀ Y : Set ℕ, (∀ k < m, (k ∈ Y ↔ k ∈ X)) → Y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hV (chi X) hX
  refine ⟨I.sup id + 1, fun Y hY => hsub fun a ha => ?_⟩
  have ha' : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
  have hchi : chi Y a = chi X a := by
    rw [Bool.eq_iff_iff, chi_eq_true, chi_eq_true]
    exact hY a ha'
  change chi Y a ∈ u a
  rw [hchi]
  exact (hu a ha).2

/-! ### The greedy selector -/

variable (Z : Set (Set ℕ × Set ℕ))

/-- Some element of the section of `Z` at `X` agrees with `t` below `i + 1`. -/
def LexOK (i : ℕ) (t : Finset ℕ) (X : Set ℕ) : Prop :=
  ∃ Y, (X, Y) ∈ Z ∧ Y ∈ cyl (Iio (i + 1)) (t : Set ℕ)

open Classical in
/-- The greedily chosen bits below `i`, as a finite set. -/
def lexPre (X : Set ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | i + 1 => if LexOK Z i (lexPre X i) X then lexPre X i else insert i (lexPre X i)

/-- The lexicographically least element of the section of `Z` at `X` (when it is nonempty). -/
def lex (X : Set ℕ) : Set ℕ := {k | k ∈ lexPre Z X (k + 1)}

variable {Z}

/-- No bits are chosen below `0`. -/
lemma lexPre_zero (X : Set ℕ) : lexPre Z X 0 = ∅ := rfl

open Classical in
/-- The greedy step. -/
lemma lexPre_succ (X : Set ℕ) (i : ℕ) : lexPre Z X (i + 1) =
    if LexOK Z i (lexPre Z X i) X then lexPre Z X i else insert i (lexPre Z X i) := rfl

/-- The bits chosen below `i` are below `i`. -/
lemma lt_of_mem_lexPre {X : Set ℕ} : ∀ {i k : ℕ}, k ∈ lexPre Z X i → k < i
  | 0, k, h => by simp only [lexPre_zero, Finset.notMem_empty] at h
  | i + 1, k, h => by
    classical
    rw [lexPre_succ] at h
    split_ifs at h
    · exact (lt_of_mem_lexPre h).trans (Nat.lt_succ_self i)
    · rcases Finset.mem_insert.1 h with rfl | h
      · exact Nat.lt_succ_self _
      · exact (lt_of_mem_lexPre h).trans (Nat.lt_succ_self i)

/-- One greedy step does not change the bits below `i`. -/
lemma mem_lexPre_succ_iff {X : Set ℕ} {i k : ℕ} (hk : k < i) :
    k ∈ lexPre Z X (i + 1) ↔ k ∈ lexPre Z X i := by
  classical
  rw [lexPre_succ]
  split_ifs
  · exact Iff.rfl
  · rw [Finset.mem_insert]
    exact ⟨fun h => h.resolve_left (by omega), Or.inr⟩

/-- Later greedy steps do not change the bits below `i`. -/
lemma mem_lexPre_iff_of_le {X : Set ℕ} {i j k : ℕ} (hij : i ≤ j) (hk : k < i) :
    k ∈ lexPre Z X j ↔ k ∈ lexPre Z X i := by
  induction j, hij using Nat.le_induction with
  | base => exact Iff.rfl
  | succ j hij ih => exact (mem_lexPre_succ_iff (by omega)).trans ih

/-- `lex Z X` agrees with the greedy prefix below `i`. -/
lemma mem_lex_iff {X : Set ℕ} {i k : ℕ} (hk : k < i) : k ∈ lex Z X ↔ k ∈ lexPre Z X i :=
  (mem_lexPre_iff_of_le (by omega) (Nat.lt_succ_self k)).symm

/-- The invariant of the greedy choice: some element of a nonempty section agrees with the bits
chosen so far. -/
lemma exists_agree_lexPre {X Y₀ : Set ℕ} (hY₀ : (X, Y₀) ∈ Z) :
    ∀ i, ∃ Y, (X, Y) ∈ Z ∧ ∀ k < i, (k ∈ Y ↔ k ∈ lexPre Z X i)
  | 0 => ⟨Y₀, hY₀, fun k hk => absurd hk (Nat.not_lt_zero k)⟩
  | i + 1 => by
    classical
    obtain ⟨Y, hY, hYi⟩ := exists_agree_lexPre hY₀ i
    by_cases hok : LexOK Z i (lexPre Z X i) X
    · obtain ⟨Y', hY', hY'c⟩ := hok
      refine ⟨Y', hY', fun k hk => ?_⟩
      rw [lexPre_succ, ite_eq_left ⟨Y', hY', hY'c⟩]
      exact mem_cyl_Iio.1 hY'c k hk
    · have hiY : i ∈ Y := by
        by_contra hiY
        refine hok ⟨Y, hY, mem_cyl_Iio.2 fun k hk => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
        · exact hYi k hk
        · simp only [Finset.mem_coe]
          exact iff_of_false hiY fun h => (lt_irrefl _ (lt_of_mem_lexPre h))
      refine ⟨Y, hY, fun k hk => ?_⟩
      rw [lexPre_succ, ite_eq_right hok, Finset.mem_insert]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk | rfl
      · rw [hYi k hk]
        exact ⟨Or.inr, fun h => h.resolve_left (by omega)⟩
      · exact iff_of_true hiY (Or.inl rfl)

/-- **The selector selects.** If the section of the closed set `Z` at `X` is nonempty, then
`lex Z X` lies in it. -/
theorem lex_mem (hZ : IsClosed Z) {X Y₀ : Set ℕ} (hY₀ : (X, Y₀) ∈ Z) : (X, lex Z X) ∈ Z := by
  by_contra hnot
  have hopen : IsOpen {Y : Set ℕ | (X, Y) ∉ Z} :=
    (hZ.preimage (continuous_const.prodMk continuous_id)).isOpen_compl
  obtain ⟨m, hm⟩ := exists_cyl_Iio_subset hopen (show (X, lex Z X) ∉ Z from hnot)
  obtain ⟨Y, hY, hYm⟩ := exists_agree_lexPre hY₀ m
  exact hm Y (fun k hk => (hYm k hk).trans (mem_lex_iff hk).symm) hY

/-! ### Baire measurability of the selector -/

/-- The sets `{X | LexOK Z i t X}` are closed: they are projections of closed subsets of a
compact space. -/
lemma isClosed_lexOK (hZ : IsClosed Z) (i : ℕ) (t : Finset ℕ) : IsClosed {X | LexOK Z i t X} := by
  have hc : IsClosed (Z ∩ Prod.snd ⁻¹' cyl (Iio (i + 1)) (t : Set ℕ)) :=
    hZ.inter ((isClopen_cyl (finite_Iio _) _).isClosed.preimage continuous_snd)
  have heq : {X | LexOK Z i t X} =
      Prod.fst '' (Z ∩ Prod.snd ⁻¹' cyl (Iio (i + 1)) (t : Set ℕ)) := by
    ext X
    constructor
    · rintro ⟨Y, hY, hYc⟩
      exact ⟨(X, Y), ⟨hY, hYc⟩, rfl⟩
    · rintro ⟨⟨X', Y⟩, ⟨hY, hYc⟩, rfl⟩
      exact ⟨Y, hY, hYc⟩
  rw [heq]
  exact (hc.isCompact.image continuous_fst).isClosed

variable {W : Type*} [TopologicalSpace W]

/-- A set given by a constant proposition is Baire measurable. -/
lemma baireMeasurableSet_const (p : Prop) : BaireMeasurableSet {_w : W | p} := by
  by_cases hp : p
  · simpa only [hp, ofPred_true] using (isOpen_univ (X := W)).baireMeasurableSet
  · simpa only [hp, ofPred_false] using (isOpen_empty (X := W)).baireMeasurableSet

/-- Closed sets are Baire measurable. -/
lemma baireMeasurableSet_of_isClosed {s : Set W} (hs : IsClosed s) : BaireMeasurableSet s :=
  hs.isOpen_compl.baireMeasurableSet.of_compl

/-- The greedy prefixes are Baire measurable along a continuous map. -/
lemma baireMeasurableSet_lexPre_eq (hZ : IsClosed Z) {e : W → Set ℕ} (he : Continuous e) :
    ∀ (i : ℕ) (t : Finset ℕ), BaireMeasurableSet {w | lexPre Z (e w) i = t}
  | 0, t => by simpa only [lexPre_zero] using baireMeasurableSet_const (W := W) (∅ = t)
  | i + 1, t => by
    classical
    have heq : {w | lexPre Z (e w) (i + 1) = t} = ⋃ s : Finset ℕ,
        {w | lexPre Z (e w) i = s} ∩ (({w | LexOK Z i s (e w)} ∩ {_w | s = t}) ∪
          ({w | ¬ LexOK Z i s (e w)} ∩ {_w | insert i s = t})) := by
      ext w
      simp only [mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_union]
      constructor
      · intro h
        refine ⟨_, rfl, ?_⟩
        rw [lexPre_succ] at h
        split_ifs at h with hok
        · exact Or.inl ⟨hok, h⟩
        · exact Or.inr ⟨hok, h⟩
      · rintro ⟨s, rfl, h⟩
        rw [lexPre_succ]
        rcases h with ⟨hok, h⟩ | ⟨hok, h⟩
        · rw [ite_eq_left hok, h]
        · rw [ite_eq_right hok, h]
    rw [heq]
    refine BaireMeasurableSet.iUnion fun s => (baireMeasurableSet_lexPre_eq hZ he i s).inter ?_
    have hc : BaireMeasurableSet {w | LexOK Z i s (e w)} :=
      baireMeasurableSet_of_isClosed ((isClosed_lexOK hZ i s).preimage he)
    exact (hc.inter (baireMeasurableSet_const _)).union
      (hc.compl.inter (baireMeasurableSet_const _))

/-- **Measurability of the selector.** Along a continuous map `e`, each membership set of
`lex Z` is Baire measurable. -/
theorem baireMeasurableSet_mem_lex (hZ : IsClosed Z) {e : W → Set ℕ} (he : Continuous e)
    (k : ℕ) : BaireMeasurableSet {w | k ∈ lex Z (e w)} := by
  have heq : {w | k ∈ lex Z (e w)} =
      ⋃ t : Finset ℕ, {w | lexPre Z (e w) (k + 1) = t} ∩ {_w | k ∈ t} := by
    ext w
    simp only [lex, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    exact ⟨fun h => ⟨_, rfl, h⟩, fun ⟨t, ht, h⟩ => ht ▸ h⟩
  rw [heq]
  exact BaireMeasurableSet.iUnion fun t =>
    (baireMeasurableSet_lexPre_eq hZ he _ t).inter (baireMeasurableSet_const _)

/-- A map into `P(ℕ)` whose membership sets are Baire measurable has Baire measurable preimages
of open sets. -/
theorem baireMeasurableSet_preimage_of_mem {g : W → Set ℕ}
    (hg : ∀ k, BaireMeasurableSet {w | k ∈ g w}) {V : Set (Set ℕ)} (hV : IsOpen V) :
    BaireMeasurableSet {w | g w ∈ V} := by
  classical
  have hcyl : ∀ (m : ℕ) (t : Finset ℕ),
      BaireMeasurableSet {w | g w ∈ cyl (Iio m) (t : Set ℕ)} := by
    intro m t
    have heq : {w | g w ∈ cyl (Iio m) (t : Set ℕ)} =
        ⋂ k : ℕ, {w | k < m → (k ∈ g w ↔ k ∈ t)} := by
      ext w
      simp only [mem_ofPred_eq, mem_iInter, mem_cyl_Iio, Finset.mem_coe]
    rw [heq]
    refine BaireMeasurableSet.iInter fun k => ?_
    by_cases hk : k < m
    · by_cases hkt : k ∈ t
      · simpa only [hk, hkt, iff_true, forall_const] using hg k
      · simp only [hk, hkt, true_implies, iff_false]
        exact (hg k).compl
    · simpa only [hk, IsEmpty.forall_iff, ofPred_true] using baireMeasurableSet_const (W := W) True
  have heq : {w | g w ∈ V} = ⋃ p : ℕ × Finset ℕ,
      ⋃ (_ : cyl (Iio p.1) (p.2 : Set ℕ) ⊆ V), {w | g w ∈ cyl (Iio p.1) (p.2 : Set ℕ)} := by
    ext w
    simp only [mem_ofPred_eq, mem_iUnion]
    constructor
    · intro hw
      obtain ⟨m, hm⟩ := exists_cyl_Iio_subset hV hw
      set t : Finset ℕ := (Finset.range m).filter (· ∈ g w)
      have ht : ∀ k < m, (k ∈ (t : Set ℕ) ↔ k ∈ g w) := by
        intro k hk
        simp only [Finset.coe_filter, Finset.mem_range, mem_ofPred_eq, hk, true_and, t]
      refine ⟨(m, t), fun Y hY => hm Y fun k hk => ?_, mem_cyl_Iio.2 fun k hk => (ht k hk).symm⟩
      exact (mem_cyl_Iio.1 hY k hk).trans (ht k hk)
    · rintro ⟨p, hp, hw⟩
      exact hp hw
  rw [heq]
  exact BaireMeasurableSet.iUnion fun p => BaireMeasurableSet.iUnion fun _ => hcyl p.1 p.2

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_006

-- Source: OcaTrivial/AddCont.lean
section _Consolidated_007

/-!
# Continuity and category facts for continuous approximate homomorphisms

This file contains the topological half of the proof that a continuous lifting of a lifted
endomorphism of `P(ℕ)/Fin` on `P(A)` can be replaced by a completely additive one
(`Jcont Φ ⊆ Jca Φ`, proved in `TopologyByExample.OpenProblems.Solutions.OcaTrivial.Add`).
Here `P(ℕ) = Set ℕ` carries the Cantor topology.

* `AgreeOn d X Y`: `X` and `Y` contain the same points of `d`.
* `exists_agreeOn_Iio_subset`: every open set contains, around each of its points, the set of
  all `Y` agreeing with that point below some bound.
* `exists_uniform`: a continuous `f : Set ℕ → Set ℕ` is uniformly continuous: `f X` below `k` is
  determined by `X` below some `c`.
* `exists_stab`: for a continuous approximate homomorphism `Ψ` and each `n` there are `n' > n`, a
  pattern `u ⊆ [n, n')` and a bound `k` such that for every `X` following the pattern on
  `[n, n')`, changing `X` arbitrarily below `n` changes `Ψ X` only below `k`. This is proved by
  the Baire category theorem.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Agreement on a window -/

/-- `X` and `Y` contain the same points of `d`. -/
def AgreeOn (d X Y : Set ℕ) : Prop := ∀ p ∈ d, (p ∈ X ↔ p ∈ Y)

namespace AgreeOn

variable {d d' X Y Z : Set ℕ}

/-- Agreement is reflexive. -/
lemma refl (d X : Set ℕ) : AgreeOn d X X := fun _ _ => Iff.rfl

/-- Agreement is symmetric. -/
lemma symm (h : AgreeOn d X Y) : AgreeOn d Y X := fun p hp => (h p hp).symm

/-- Agreement is transitive. -/
lemma trans (h₁ : AgreeOn d X Y) (h₂ : AgreeOn d Y Z) : AgreeOn d X Z :=
  fun p hp => (h₁ p hp).trans (h₂ p hp)

/-- Agreement on a window implies agreement on a smaller window. -/
lemma mono (h : AgreeOn d X Y) (hd : d' ⊆ d) : AgreeOn d' X Y := fun p hp => h p (hd hp)

/-- Agreement on `d` is equality of the traces on `d`. -/
lemma iff_inter_eq : AgreeOn d X Y ↔ X ∩ d = Y ∩ d := by
  constructor
  · intro h
    ext p
    simp only [mem_inter_iff]
    constructor
    · exact fun ⟨hX, hd⟩ => ⟨(h p hd).1 hX, hd⟩
    · exact fun ⟨hY, hd⟩ => ⟨(h p hd).2 hY, hd⟩
  · intro h p hp
    have := congrArg (p ∈ ·) h
    simpa only [mem_inter_iff, hp, and_true, eq_iff_iff] using this

end AgreeOn

/-! ### Neighbourhoods and uniform continuity -/

/-- Characteristic functions agree at a point where the sets agree. -/
lemma chi_eq_chi {X Y : Set ℕ} {p : ℕ} (h : p ∈ X ↔ p ∈ Y) : chi X p = chi Y p := by
  rw [Bool.eq_iff_iff, chi_eq_true, chi_eq_true]
  exact h

/-- Every open subset of `Set ℕ` contains, around each of its points `X`, all sets agreeing with
`X` below some bound. -/
lemma exists_agreeOn_Iio_subset {U : Set (Set ℕ)} (hU : IsOpen U) {X : Set ℕ} (hX : X ∈ U) :
    ∃ c, ∀ Y, AgreeOn (Iio c) Y X → Y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hV (chi X) hX
  refine ⟨I.sup id + 1, fun Y hY => hsub fun a ha => ?_⟩
  have ha' : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
  rw [chi_eq_chi (hY a ha')]
  exact (hu a ha).2

/-- The sets agreeing with `X` on a finite window form an open set. -/
lemma isOpen_agreeOn (d : Set ℕ) (hd : d.Finite) (X : Set ℕ) :
    IsOpen {Y | AgreeOn d Y X} := by
  have : {Y | AgreeOn d Y X} = cyl d X := by
    ext Y
    exact AgreeOn.iff_inter_eq
  rw [this]
  exact (isClopen_cyl hd X).isOpen

/-- **Uniform continuity.** For continuous `f : Set ℕ → Set ℕ`, the part of `f X` below `k`
depends only on the part of `X` below some `c`. -/
lemma exists_uniform {f : Set ℕ → Set ℕ} (hf : Continuous f) (k : ℕ) :
    ∃ c, ∀ X Y, AgreeOn (Iio c) X Y → AgreeOn (Iio k) (f X) (f Y) := by
  classical
  have hc : ∀ X : Set ℕ, ∃ c, ∀ Y, AgreeOn (Iio c) Y X → AgreeOn (Iio k) (f Y) (f X) :=
    fun X => exists_agreeOn_Iio_subset (U := f ⁻¹' {Z | AgreeOn (Iio k) Z (f X)})
      ((isOpen_agreeOn _ (finite_Iio k) _).preimage hf) (AgreeOn.refl _ _)
  choose c hc using hc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun X => {Y | AgreeOn (Iio (c X)) Y X})
    (fun X => isOpen_agreeOn _ (finite_Iio _) X) fun Y _ => mem_iUnion.2 ⟨Y, AgreeOn.refl _ _⟩
  refine ⟨t.sup c, fun X Y hXY => ?_⟩
  obtain ⟨X₀, hX₀t, hYX₀⟩ := mem_iUnion₂.mp (ht (mem_univ Y))
  have hle : Iio (c X₀) ⊆ Iio (t.sup c) :=
    Iio_subset_Iio (Finset.le_sup (f := c) hX₀t)
  have hYX₀' : AgreeOn (Iio (c X₀)) Y X₀ := hYX₀
  have hXX₀ : AgreeOn (Iio (c X₀)) X X₀ := (hXY.mono hle).trans hYX₀'
  exact (hc X₀ X hXX₀).trans (hc X₀ Y hYX₀').symm

/-! ### The Baire category step -/

section Stab

variable {Ψ : Set ℕ → Set ℕ}

/-- The total change of `Ψ` caused by changes of the argument below `n`. -/
def changeSet (Ψ : Set ℕ → Set ℕ) (n : ℕ) (X : Set ℕ) : Set ℕ :=
  ⋃ w ∈ {w : Set ℕ | w ⊆ Iio n}, ⋃ w' ∈ {w : Set ℕ | w ⊆ Iio n},
    symmDiff (Ψ ((X \ Iio n) ∪ w)) (Ψ ((X \ Iio n) ∪ w'))

/-- The change set of an approximate homomorphism is finite. -/
lemma changeSet_finite (hΨ : ApproxHom Ψ) (n : ℕ) (X : Set ℕ) : (changeSet Ψ n X).Finite := by
  have hfs : {w : Set ℕ | w ⊆ Iio n}.Finite := (finite_Iio n).finite_subsets
  refine hfs.biUnion fun w hw => hfs.biUnion fun w' hw' => ?_
  exact (hΨ.union_finite _ ((finite_Iio n).subset hw)).trans
    (hΨ.union_finite _ ((finite_Iio n).subset hw')).symm

/-- The change set below `n` depends only on the part of the argument from `n` on. -/
lemma changeSet_congr (n : ℕ) {X Y : Set ℕ} (h : X \ Iio n = Y \ Iio n) :
    changeSet Ψ n X = changeSet Ψ n Y := by
  simp only [changeSet, h]

/-- Membership of a point in the symmetric difference of two continuous maps is clopen. -/
lemma isClopen_mem_symmDiff {f g : Set ℕ → Set ℕ} (hf : Continuous f) (hg : Continuous g)
    (p : ℕ) : IsClopen {X | p ∈ symmDiff (f X) (g X)} := by
  have h : {X | p ∈ symmDiff (f X) (g X)} =
      ({X | p ∈ f X} ∩ {X | p ∈ g X}ᶜ) ∪ ({X | p ∈ g X} ∩ {X | p ∈ f X}ᶜ) := by
    ext X
    simp only [mem_symmDiff, mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff]
  rw [h]
  exact ((isClopen_preimage_mem hf p).inter (isClopen_preimage_mem hg p).compl).union
    ((isClopen_preimage_mem hg p).inter (isClopen_preimage_mem hf p).compl)

/-- The sets whose change set lies below `k` form a closed set. -/
lemma isClosed_changeSet_subset (hc : Continuous Ψ) (n k : ℕ) :
    IsClosed {X | changeSet Ψ n X ⊆ Iio k} := by
  have hcont : ∀ w : Set ℕ, Continuous fun X => Ψ ((X \ Iio n) ∪ w) := fun w =>
    hc.comp ((continuous_union_const w).comp (continuous_diff_const _))
  have h : {X | changeSet Ψ n X ⊆ Iio k} = ⋂ p ∈ Ici k, ⋂ w ∈ {w : Set ℕ | w ⊆ Iio n},
      ⋂ w' ∈ {w : Set ℕ | w ⊆ Iio n},
        {X | p ∈ symmDiff (Ψ ((X \ Iio n) ∪ w)) (Ψ ((X \ Iio n) ∪ w'))}ᶜ := by
    ext X
    simp only [changeSet, subset_def, mem_iUnion, exists_prop, mem_Iio, mem_ofPred_eq,
      mem_iInter, mem_Ici, mem_compl_iff]
    constructor
    · intro hX p hp w hw w' hw' hpm
      exact absurd (hX p ⟨w, hw, w', hw', hpm⟩) (not_lt.mpr hp)
    · rintro hX p ⟨w, hw, w', hw', hpm⟩
      by_contra hpk
      exact hX p (not_lt.mp hpk) w hw w' hw' hpm
  rw [h]
  exact isClosed_biInter fun p _ => isClosed_biInter fun w _ => isClosed_biInter fun w' _ =>
    (isClopen_mem_symmDiff (hcont w) (hcont w') p).compl.isClosed

/-- **Stabilisation (Baire category).** For a continuous approximate homomorphism `Ψ` and each
`n` there are `n' > n`, a pattern `u ⊆ [n, n')` and a bound `k` such that, whenever `X` follows
the pattern on `[n, n')`, replacing the part of `X` below `n` by any `w` changes `Ψ X` only
below `k`. -/
theorem exists_stab (hc : Continuous Ψ) (hΨ : ApproxHom Ψ) (n : ℕ) :
    ∃ n', n < n' ∧ ∃ u ⊆ Ico n n', ∃ k, ∀ X, AgreeOn (Ico n n') X u →
      ∀ w ⊆ Iio n, symmDiff (Ψ X) (Ψ ((X \ Iio n) ∪ w)) ⊆ Iio k := by
  have hcover : ⋃ k, {X | changeSet Ψ n X ⊆ Iio k} = univ := by
    refine eq_univ_of_forall fun X => mem_iUnion.2 ?_
    obtain ⟨k, hk⟩ := (changeSet_finite hΨ n X).bddAbove
    exact ⟨k + 1, fun p hp => Nat.lt_succ_of_le (hk hp)⟩
  obtain ⟨k, X₀, hX₀⟩ :=
    nonempty_interior_of_iUnion_of_closed (isClosed_changeSet_subset hc n) hcover
  obtain ⟨c, hcX₀⟩ := exists_agreeOn_Iio_subset isOpen_interior hX₀
  refine ⟨max c (n + 1), by omega, X₀ ∩ Ico n (max c (n + 1)), inter_subset_right, k,
    fun X hX w hw => ?_⟩
  set X' := (X \ Iio n) ∪ (X₀ ∩ Iio n) with hX'
  have hX'X₀ : AgreeOn (Iio c) X' X₀ := by
    intro p hp
    by_cases hpn : p < n
    · simp only [hX', mem_union, mem_sdiff, mem_Iio, hpn, not_true_eq_false, and_false,
        mem_inter_iff, and_true, false_or]
    · have hpw : p ∈ Ico n (max c (n + 1)) := ⟨not_lt.mp hpn, lt_max_of_lt_left hp⟩
      have := hX p hpw
      simp only [hX', mem_union, Set.mem_sdiff, mem_Iio, hpn, not_false_eq_true, and_true,
        mem_inter_iff, and_false, or_false]
      simpa only [mem_inter_iff, hpw, and_true] using this
  have hD : changeSet Ψ n X ⊆ Iio k := by
    have h1 := interior_subset (hcX₀ X' hX'X₀)
    have h2 : X' \ Iio n = X \ Iio n := by
      ext p
      by_cases hpn : p < n <;> simp [hX', hpn]
    rwa [mem_ofPred_eq, changeSet_congr n h2] at h1
  refine Subset.trans ?_ hD
  have hXeq : X = (X \ Iio n) ∪ (X ∩ Iio n) := (sdiff_union_inter X _).symm
  intro p hp
  refine mem_biUnion (x := X ∩ Iio n) inter_subset_right (mem_biUnion (x := w) hw ?_)
  rwa [← hXeq]

end Stab

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_007

-- Source: OcaTrivial/CatKU.lean
section _Consolidated_008

/-!
# A light Kuratowski–Ulam theorem, and the clopen pieces `Cyl A d t`

General topology:

* `residual_sections_of_mem_residual` (and the symmetric
  `residual_sections_of_mem_residual'`): if `Q ⊆ X × Y` is comeagre and `Y` is second countable,
  then comeagre many vertical sections of `Q` are comeagre; no Baire hypothesis is needed;
* `isMeagre_sections_of_isMeagre`: the same for meagre sets;
* `mem_residual_of_sections`: conversely, a Baire measurable set with comeagre many comeagre
  sections is comeagre, for Baire spaces `X`, `Y` with `Y` second countable;
* `prod_mem_residual`: products of comeagre sets are comeagre.

Clopen pieces of `P(A)`: `Cyl A d t` is closed (hence a compact Baire space as a subtype), it is
nonempty iff `t ∩ d ⊆ A`, and a non-meagre Baire measurable subset of a piece with `d` finite is
relatively comeagre in some nonempty smaller piece `Cyl A d' t'` with `d ⊆ d'` finite
(`exists_relComeager_subCyl`).

These are standard facts (the Kuratowski–Ulam theorem in the light form needed by B. De Bondt,
I. Farah, A. Vignati, *Trivial isomorphisms between reduced products*, arXiv:2307.06731
(preprint)); the proofs here are the usual ones, written out in our own words, and are not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace Set.Notation

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

section KU

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Preimages of comeagre sets under homeomorphisms are comeagre. -/
lemma preimage_mem_residual_homeomorph {s : Set Y} (e : X ≃ₜ Y) (hs : s ∈ residual Y) :
    e ⁻¹' s ∈ residual X := by
  rw [← e.residual_map_eq] at hs
  exact hs

/-- For a dense open `O ⊆ X × Y` with `Y` second countable, comeagre many vertical sections of
`O` are dense. -/
lemma dense_sections_of_isOpen_of_dense [SecondCountableTopology Y] {O : Set (X × Y)}
    (ho : IsOpen O) (hd : Dense O) : {x | Dense {y | (x, y) ∈ O}} ∈ residual X := by
  set B := {V ∈ countableBasis Y | V.Nonempty}
  have hBc : B.Countable := (countable_countableBasis Y).mono fun _ h => h.1
  have hW : ∀ V ∈ B, Prod.fst '' (O ∩ univ ×ˢ V) ∈ residual X := by
    intro V hV
    refine residual_of_dense_open
      (isOpenMap_fst _ (ho.inter (isOpen_univ.prod (isOpen_of_mem_countableBasis hV.1)))) ?_
    rw [dense_iff_inter_open]
    intro U hU hUne
    obtain ⟨⟨x, y⟩, hxy, hO⟩ := hd.inter_open_nonempty _ (hU.prod
      (isOpen_of_mem_countableBasis hV.1)) (hUne.prod hV.2)
    exact ⟨x, hxy.1, ⟨(x, y), ⟨hO, mem_univ _, hxy.2⟩, rfl⟩⟩
  refine mem_of_superset ((countable_bInter_mem hBc).2 hW) fun x hx => ?_
  rw [mem_ofPred_eq, (isBasis_countableBasis Y).dense_iff]
  intro V hV hVne
  obtain ⟨⟨x', y⟩, ⟨hO, -, hy⟩, rfl⟩ := mem_iInter₂.1 hx V ⟨hV, hVne⟩
  exact ⟨y, hy, hO⟩

/-- **Kuratowski–Ulam, light form.** If `Q ⊆ X × Y` is comeagre and `Y` is second countable,
then comeagre many vertical sections of `Q` are comeagre. -/
theorem residual_sections_of_mem_residual [SecondCountableTopology Y] {Q : Set (X × Y)}
    (hQ : Q ∈ residual (X × Y)) : {x | {y | (x, y) ∈ Q} ∈ residual Y} ∈ residual X := by
  obtain ⟨S, hSo, hSd, hSc, hS⟩ := mem_residual_iff.1 hQ
  refine mem_of_superset ((countable_bInter_mem hSc).2 fun t ht =>
    dense_sections_of_isOpen_of_dense (hSo t ht) (hSd t ht)) fun x hx => ?_
  have hx' := mem_iInter₂.1 hx
  refine mem_of_superset ((countable_bInter_mem hSc).2 fun t ht => residual_of_dense_open
    ((hSo t ht).preimage (continuous_const.prodMk continuous_id)) (hx' t ht)) fun y hy => ?_
  exact hS fun t ht => mem_iInter₂.1 hy t ht

/-- **Kuratowski–Ulam, light form, horizontal sections.** If `Q ⊆ X × Y` is comeagre and `X` is
second countable, then comeagre many horizontal sections of `Q` are comeagre. -/
theorem residual_sections_of_mem_residual' [SecondCountableTopology X] {Q : Set (X × Y)}
    (hQ : Q ∈ residual (X × Y)) : {y | {x | (x, y) ∈ Q} ∈ residual X} ∈ residual Y :=
  residual_sections_of_mem_residual
    (preimage_mem_residual_homeomorph (Homeomorph.prodComm Y X) hQ)

/-- If `M ⊆ X × Y` is meagre and `Y` is second countable, then comeagre many vertical sections
of `M` are meagre. -/
theorem isMeagre_sections_of_isMeagre [SecondCountableTopology Y] {M : Set (X × Y)}
    (hM : IsMeagre M) : {x | IsMeagre {y | (x, y) ∈ M}} ∈ residual X :=
  residual_sections_of_mem_residual hM

/-- If `M ⊆ X × Y` is meagre and `X` is second countable, then comeagre many horizontal sections
of `M` are meagre. -/
theorem isMeagre_sections_of_isMeagre' [SecondCountableTopology X] {M : Set (X × Y)}
    (hM : IsMeagre M) : {y | IsMeagre {x | (x, y) ∈ M}} ∈ residual Y :=
  residual_sections_of_mem_residual' hM

/-- Products of comeagre sets are comeagre. -/
theorem prod_mem_residual {s : Set X} {t : Set Y} (hs : s ∈ residual X) (ht : t ∈ residual Y) :
    s ×ˢ t ∈ residual (X × Y) := by
  have h1 : Prod.fst ⁻¹' s ∈ residual (X × Y) :=
    tendsto_residual_of_isOpenMap continuous_fst isOpenMap_fst hs
  have h2 : Prod.snd ⁻¹' t ∈ residual (X × Y) :=
    tendsto_residual_of_isOpenMap continuous_snd isOpenMap_snd ht
  rw [Set.prod_eq]
  exact inter_mem h1 h2

/-- **Kuratowski–Ulam, converse direction.** In a product of Baire spaces with `Y` second
countable, a Baire measurable set comeagre many of whose vertical sections are comeagre is
comeagre. -/
theorem mem_residual_of_sections [BaireSpace X] [BaireSpace Y] [SecondCountableTopology Y]
    {E : Set (X × Y)} (hE : BaireMeasurableSet E)
    (h : {x | {y | (x, y) ∈ E} ∈ residual Y} ∈ residual X) : E ∈ residual (X × Y) := by
  by_contra hE'
  obtain ⟨U, hU, hEU⟩ := hE.compl.residualEq_isOpen
  obtain ⟨⟨x0, y0⟩, hp⟩ : U.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    apply hE'
    filter_upwards [hEU.mem_iff] with p hp
    simpa only [mem_compl_iff, mem_empty_iff_false, iff_false, not_not] using hp
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := isOpen_prod_iff.1 hU x0 y0 hp
  have hG : {p : X × Y | p ∈ Eᶜ ↔ p ∈ U} ∈ residual (X × Y) := hEU.mem_iff
  obtain ⟨x, hxu', hx1, hx2⟩ := (dense_of_mem_residual
    (inter_mem (residual_sections_of_mem_residual hG) h)).inter_open_nonempty u hu ⟨x0, hxu⟩
  obtain ⟨y, hyv', hy1, hy2⟩ := (dense_of_mem_residual (inter_mem hx1 hx2)).inter_open_nonempty
    v hv ⟨y0, hyv⟩
  exact (hy1.2 (huv ⟨hxu', hyv'⟩)) hy2

/-- **Kuratowski–Ulam, converse direction, on an open set.** If `E` is Baire measurable and
comeagre many `x ∈ U` (with `U` open) have comeagre vertical section, then comeagre many points of
`U × Y` lie in `E`. -/
theorem mem_residual_of_sections_on [BaireSpace X] [BaireSpace Y] [SecondCountableTopology Y]
    {E : Set (X × Y)} (hE : BaireMeasurableSet E) {U : Set X} (hU : IsOpen U)
    (h : ∀ᶠ x in residual X, x ∈ U → {y | (x, y) ∈ E} ∈ residual Y) :
    ∀ᶠ p in residual (X × Y), p.1 ∈ U → p ∈ E := by
  have hE' : BaireMeasurableSet (E ∪ Prod.fst ⁻¹' Uᶜ) :=
    hE.union (hU.preimage continuous_fst).baireMeasurableSet.compl
  have hres := mem_residual_of_sections hE' (by
    filter_upwards [h] with x hx
    by_cases hxU : x ∈ U
    · exact mem_of_superset (hx hxU) fun y hy => Or.inl hy
    · exact Filter.univ_mem' fun _ => Or.inr hxU)
  filter_upwards [hres] with p hp hpU
  exact hp.resolve_right (not_not.2 hpU)

end KU

/-! ### The clopen pieces `Cyl A d t` -/

/-- The pieces `Cyl A d t` are closed in `P(ℕ)` (for any `d`). -/
lemma isClosed_Cyl (A d t : Set ℕ) : IsClosed (Cyl A d t) := by
  have h : Cyl A d t = (⋂ n ∈ Aᶜ, {X : Set ℕ | n ∉ X}) ∩
      ⋂ n ∈ d, {X : Set ℕ | n ∈ X ↔ n ∈ t} := by
    ext X
    simp only [Cyl, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_compl_iff]
    rw [← mem_cyl_iff (d := d) (Y := t)]
    simp only [cyl, mem_ofPred_eq]
    exact and_congr_left' ⟨fun h n hn hnX => hn (h hnX), fun h n hnX => by_contra fun hn =>
      h n hn hnX⟩
  rw [h]
  refine (isClosed_biInter fun n _ => (isClopen_mem n).compl.isClosed).inter
    (isClosed_biInter fun n _ => ?_)
  by_cases hnt : n ∈ t
  · simpa only [hnt, iff_true] using (isClopen_mem n).isClosed
  · convert (isClopen_mem n).compl.isClosed using 1
    ext X
    simp only [hnt, iff_false, mem_ofPred_eq, mem_compl_iff]

/-- A closed subset of `P(ℕ)` is compact as a subspace. -/
lemma compactSpace_of_isClosed {S : Set (Set ℕ)} (hS : IsClosed S) : CompactSpace S :=
  isCompact_iff_compactSpace.1 hS.isCompact

/-- A closed subset of `P(ℕ)` is a Baire space. -/
lemma baireSpace_of_isClosed {S : Set (Set ℕ)} (hS : IsClosed S) : BaireSpace S :=
  haveI := compactSpace_of_isClosed hS
  inferInstance

/-- The pieces `Cyl A d t` are compact. -/
instance (A d t : Set ℕ) : CompactSpace (Cyl A d t) := compactSpace_of_isClosed (isClosed_Cyl _ _ _)

/-- The pieces `Cyl A d t` are Baire spaces. -/
instance (A d t : Set ℕ) : BaireSpace (Cyl A d t) := baireSpace_of_isClosed (isClosed_Cyl _ _ _)

/-- `t ∩ d` lies in `Cyl A d t` when it is a subset of `A`. -/
lemma inter_mem_Cyl {A d t : Set ℕ} (htA : t ∩ d ⊆ A) : t ∩ d ∈ Cyl A d t :=
  ⟨htA, by rw [inter_assoc, inter_self]⟩

/-- `Cyl A d t` is nonempty iff `t ∩ d ⊆ A`. -/
lemma Cyl_nonempty_iff {A d t : Set ℕ} : (Cyl A d t).Nonempty ↔ t ∩ d ⊆ A :=
  ⟨fun ⟨_, hXA, hX⟩ => hX ▸ inter_subset_left.trans hXA, fun h => ⟨_, inter_mem_Cyl h⟩⟩

/-- `Cyl A ∅ ∅` is the power set of `A`. -/
lemma Cyl_empty_empty (A : Set ℕ) : Cyl A ∅ ∅ = {X | X ⊆ A} := by
  ext X; simp [Cyl]

/-- A non-meagre Baire measurable subset of a clopen piece `Cyl A d t` (with `d` finite) is
relatively comeagre in some nonempty smaller piece `Cyl A d' t'` with `d ⊆ d'` finite. -/
theorem exists_relComeager_subCyl {A d t : Set ℕ} (hd : d.Finite) {T : Set (Set ℕ)}
    (hT : BaireMeasurableSet {x : Cyl A d t | x.val ∈ T}) (hm : ¬ RelMeagre (Cyl A d t) T) :
    ∃ d' t' : Set ℕ, d ⊆ d' ∧ d'.Finite ∧ Cyl A d' t' ⊆ Cyl A d t ∧ (Cyl A d' t').Nonempty ∧
      RelComeager (Cyl A d' t') T := by
  obtain ⟨W, hW, hTW⟩ := hT.residualEq_isOpen
  obtain ⟨z, hz⟩ : W.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    rintro rfl
    apply hm
    change _ ∈ residual _
    filter_upwards [hTW.mem_iff] with p hp
    simpa only [mem_compl_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false] using hp
  obtain ⟨W0, hW0, hW0W⟩ := isOpen_induced_iff.1 hW
  have hzW0 : z.val ∈ W0 := by rw [← hW0W] at hz; exact hz
  obtain ⟨m, hm⟩ := exists_cyl_subset hW0 hzW0
  have hsub : Cyl A (d ∪ Iio m) z.val ⊆ Cyl A d t := by
    rintro X ⟨hXA, hX⟩
    refine ⟨hXA, ?_⟩
    rw [← z.property.2]
    have h1 := mem_cyl_iff.1 (show X ∈ cyl (d ∪ Iio m) z.val from hX)
    exact mem_cyl_iff.2 fun n hn => h1 n (Or.inl hn)
  refine ⟨d ∪ Iio m, z.val, subset_union_left, hd.union (finite_Iio m), hsub,
    ⟨z.val, z.property.1, rfl⟩, ?_⟩
  have hopen : IsOpen (Cyl A d t ↓∩ Cyl A (d ∪ Iio m) z.val) := by
    have : Cyl A d t ↓∩ Cyl A (d ∪ Iio m) z.val =
        Subtype.val ⁻¹' cyl (d ∪ Iio m) z.val := by
      ext x
      exact ⟨fun h => h.2, fun h => ⟨x.property.1, h⟩⟩
    rw [this]
    exact (isClopen_cyl (hd.union (finite_Iio m)) _).isOpen.preimage continuous_subtypeVal
  have hemb := Topology.IsOpenEmbedding.inclusion hsub hopen
  have hG := tendsto_residual_of_isOpenMap hemb.continuous hemb.isOpenMap hTW.mem_iff
  unfold RelComeager
  filter_upwards [hG] with x hx
  have hxW : inclusion hsub x ∈ W := by
    rw [← hW0W]
    refine hm (mem_cyl_iff.2 fun n hn => ?_)
    exact mem_cyl_iff.1 (show x.val ∈ cyl (d ∪ Iio m) z.val from x.property.2) n (Or.inr hn)
  exact (hx.2 hxW : (inclusion hsub x).val ∈ T)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_008

-- Source: OcaTrivial/CatStab.lean
section _Consolidated_009

/-!
# Stabilization: from liftings on comeagre sets to liftings on all of `P(A)`

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` this file proves:

* `mem_Jcont_of_relComeager` (Step D(e)): if a continuous `G` agrees with `Φ` modulo finite
  sets on a relatively comeagre subset of a nonempty clopen piece `Cyl A d t` of `P(A)`, then
  `Φ` has a continuous lifting on all of `P(A)`;
* `mem_Jsigma_of_baireMeasurable` (Step D(f)): if countably many Baire measurable functions on
  `P(A)` together lift `Φ` on `P(A)` (each subset of `A` is lifted by one of them), then
  countably many continuous functions do;
* `continuousOn_residual_of_baireMeasurable`: a Baire measurable map into a second-countable
  space is continuous on a comeagre set.

Both stabilization results use the same even/odd trick: the comeagre set contains every member of
the piece following fixed patterns `s n` on infinitely many intervals `[a n, a (n + 1))`
(`exists_blocks_of_relComeager`); the subsets of the union `A0` of the even intervals are padded
with the odd patterns (and vice versa), and the two halves of the lifting are glued.

The argument follows B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*,
arXiv:2412.09716 (preprint). Working directly on the clopen piece rather than translating it to
all of `P(A)`, and using continuous instead of Borel functions in the definition of `Jsigma`,
are our own simplifications; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Small Boolean lemmas -/

/-- Adding a finite set is a finite modification. -/
lemma almostEq_union_finite {X F : Set ℕ} (hF : F.Finite) : X ∪ F =* X :=
  hF.subset fun m hm => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hm
    tauto

/-- Removing a finite set is a finite modification. -/
lemma almostEq_diff_finite {X F : Set ℕ} (hF : F.Finite) : X \ F =* X :=
  hF.subset fun m hm => by
    simp only [symmDiff_def, mem_union, Set.mem_sdiff] at hm
    tauto

/-- A lifted endomorphism respects almost equality. -/
lemma LiftedHom.congr {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {X Y : Set ℕ} (h : X =* Y) :
    Φ X =* Φ Y := by
  have key : ∀ X Y : Set ℕ, (X \ Y).Finite → Φ X =* Φ (X ∩ Y) := by
    intro X Y hXY
    have h1 : Φ X =* Φ (X ∩ Y) ∪ Φ (X \ Y) := by
      simpa only [sup_inf_sdiff] using hΦ.union (X ∩ Y) (X \ Y)
    exact h1.trans (almostEq_union_finite (hΦ.finite _ hXY))
  rw [almostEq_iff] at h
  have h2 := key Y X h.2
  rw [inter_comm] at h2
  exact (key X Y h.1).trans h2.symm

/-- Gluing two halves of a lifting. -/
lemma LiftedHom.glue {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A0 A1 B X0 X1 g0 g1 : Set ℕ}
    (h0 : g0 =* Φ X0) (h1 : g1 =* Φ X1) (he0 : X0 ∩ A0 =* B ∩ A0) (he1 : X1 ∩ A1 =* B ∩ A1)
    (hB : B ⊆ A0 ∪ A1) : (g0 ∩ Φ A0) ∪ (g1 ∩ Φ A1) =* Φ B := by
  have k0 : g0 ∩ Φ A0 =* Φ (B ∩ A0) :=
    ((h0.inter (AlmostEq.refl _)).trans (hΦ.inter X0 A0).symm).trans (hΦ.congr he0)
  have k1 : g1 ∩ Φ A1 =* Φ (B ∩ A1) :=
    ((h1.inter (AlmostEq.refl _)).trans (hΦ.inter X1 A1).symm).trans (hΦ.congr he1)
  have hB' : B ∩ A0 ∪ B ∩ A1 = B := by
    rw [← inter_union_distrib_left, inter_eq_left.2 hB]
  have k2 := (hΦ.union (B ∩ A0) (B ∩ A1)).symm
  rw [hB'] at k2
  exact (k0.union k1).trans k2

/-! ### The even/odd padding -/

/-- Padding a set `Y` that avoids the `Q`-intervals with the `Q`-patterns and with `t ∩ d`
gives a member of `Cyl A d t` following the patterns on every `Q`-interval, and changes the
trace on any set avoiding the `Q`-intervals only inside `d`. -/
lemma pad_spec {A d t : Set ℕ} (hd : d.Finite) (htA : t ∩ d ⊆ A) {a : ℕ → ℕ}
    (ha : StrictMono a) (hda : d ⊆ Iio (a 0)) {s : ℕ → Set ℕ}
    (hsA : ∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) (Q : ℕ → Prop) {Y P : Set ℕ} (hYA : Y ⊆ A)
    (hYd : ∀ m ∈ Y, m ∉ d) (hYQ : ∀ m ∈ Y, ∀ n, Q n → m ∉ Ico (a n) (a (n + 1)))
    (hPQ : ∀ m ∈ P, ∀ n, Q n → m ∉ Ico (a n) (a (n + 1))) :
    Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, Q n → (Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      (Y ∪ {m | ∃ k, Q k ∧ m ∈ s k} ∪ t ∩ d) ∩ P =* Y ∩ P := by
  have hlt : ∀ m ∈ d, ∀ n, m ∉ Ico (a n) (a (n + 1)) := fun m hm n hmn =>
    absurd (lt_of_lt_of_le (hda hm) (ha.monotone (Nat.zero_le n))) (not_lt.2 hmn.1)
  have huniq : ∀ m n k, m ∈ Ico (a n) (a (n + 1)) → m ∈ Ico (a k) (a (k + 1)) → n = k :=
    fun m n k h1 h2 => by_contra fun hnk =>
      Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hnk) h1 h2
  refine ⟨⟨union_subset (union_subset hYA fun m ⟨k, _, hm⟩ => (hsA k hm).1) htA, ?_⟩,
    fun n hn => ?_, ?_⟩
  · ext m
    simp only [mem_inter_iff, mem_union, mem_ofPred_eq]
    constructor
    · rintro ⟨(h | ⟨k, -, hk⟩) | h, hmd⟩
      · exact absurd hmd (hYd m h)
      · exact absurd (hsA k hk).2 (hlt m hmd k)
      · exact h
    · rintro ⟨hmt, hmd⟩
      exact ⟨Or.inr ⟨hmt, hmd⟩, hmd⟩
  · ext m
    simp only [mem_inter_iff, mem_union, mem_ofPred_eq]
    constructor
    · rintro ⟨(h | ⟨k, -, hk⟩) | h, hmn⟩
      · exact absurd hmn (hYQ m h n hn)
      · rwa [huniq m n k hmn (hsA k hk).2]
      · exact absurd hmn (hlt m h.2 n)
    · intro hm
      exact ⟨Or.inl (Or.inr ⟨n, hn, hm⟩), (hsA n hm).2⟩
  · refine hd.subset fun m hm => ?_
    simp only [symmDiff_def, mem_union, Set.mem_sdiff, mem_inter_iff, mem_ofPred_eq] at hm
    rcases hm with ⟨⟨(h | ⟨k, hk, hmk⟩) | h, hmP⟩, hn⟩ | ⟨⟨hmY, hmP⟩, hn⟩
    · exact absurd ⟨h, hmP⟩ hn
    · exact absurd (hsA k hmk).2 (hPQ m hmP k hk)
    · exact h.2
    · exact absurd ⟨Or.inl (Or.inl hmY), hmP⟩ hn

/-- The union of the even intervals `[a n, a (n + 1))`. -/
def evenBlocks (a : ℕ → ℕ) : Set ℕ := {m | ∃ n, Even n ∧ m ∈ Ico (a n) (a (n + 1))}

/-- The even/odd padding applied to both halves. With `A0 := A ∩ evenBlocks a` and
`A1 := A \ evenBlocks a`, the maps `f0 X := (X ∩ A0) ∪ C1 ∪ (t ∩ d)` and
`f1 X := (X ∩ A1 \ d) ∪ C0 ∪ (t ∩ d)`, with `C0`, `C1` the unions of the even and odd patterns,
land in `Cyl A d t`, follow the patterns on all odd (resp. even) intervals, and recover the trace
of `X` on `A0` (resp. `A1`) modulo finite sets. -/
lemma pad_both {A d t : Set ℕ} (hd : d.Finite) (htA : t ∩ d ⊆ A) {a : ℕ → ℕ}
    (ha : StrictMono a) (hda : d ⊆ Iio (a 0)) {s : ℕ → Set ℕ}
    (hsA : ∀ n, s n ⊆ A ∩ Ico (a n) (a (n + 1))) (X : Set ℕ) :
    let A0 := A ∩ evenBlocks a
    let A1 := A \ evenBlocks a
    let C0 := {m | ∃ k, Even k ∧ m ∈ s k}
    let C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
    (X ∩ A0 ∪ C1 ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, ¬ Even n → (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ A0 =* X ∩ A0) ∧
    ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d ∈ Cyl A d t ∧
      (∀ n, Even n → ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ Ico (a n) (a (n + 1)) = s n) ∧
      ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ A1 =* X ∩ A1) := by
  intro A0 A1 C0 C1
  have huniq : ∀ m n k, m ∈ Ico (a n) (a (n + 1)) → m ∈ Ico (a k) (a (k + 1)) → n = k :=
    fun m n k h1 h2 => by_contra fun hnk =>
      Set.disjoint_left.1 (disjoint_Ico_of_strictMono ha hnk) h1 h2
  have hA0 : ∀ m ∈ A0, ∀ n, ¬ Even n → m ∉ Ico (a n) (a (n + 1)) := by
    rintro m ⟨-, k, hk, hmk⟩ n hn hmn
    exact hn (huniq m k n hmk hmn ▸ hk)
  have hA1 : ∀ m ∈ A1, ∀ n, Even n → m ∉ Ico (a n) (a (n + 1)) :=
    fun m hm n hn hmn => hm.2 ⟨n, hn, hmn⟩
  have hA0d : ∀ m ∈ A0, m ∉ d := by
    rintro m ⟨-, k, -, hmk⟩ hmd
    exact absurd (lt_of_lt_of_le (hda hmd) (ha.monotone (Nat.zero_le k))) (not_lt.2 hmk.1)
  obtain ⟨h0c, h0m, h0e⟩ := pad_spec hd htA ha hda hsA (fun n => ¬ Even n) (Y := X ∩ A0)
    (P := A0) (inter_subset_right.trans inter_subset_left) (fun m hm => hA0d m hm.2)
    (fun m hm => hA0 m hm.2) hA0
  obtain ⟨h1c, h1m, h1e⟩ := pad_spec hd htA ha hda hsA Even (Y := (X ∩ A1) \ d) (P := A1)
    (sdiff_subset.trans (inter_subset_right.trans sdiff_subset)) (fun m hm => hm.2)
    (fun m hm => hA1 m hm.1.2) hA1
  refine ⟨⟨h0c, h0m, ?_⟩, ⟨h1c, h1m, ?_⟩⟩
  · rwa [inter_assoc, inter_self] at h0e
  · refine h1e.trans ?_
    have : (X ∩ A1) \ d ∩ A1 = (X ∩ A1) \ d := inter_eq_left.2 (sdiff_subset.trans
      inter_subset_right)
    rw [this]
    exact almostEq_diff_finite hd

/-- There are arbitrarily large odd numbers. -/
lemma exists_ge_odd (N : ℕ) : ∃ n ≥ N, ¬ Even n :=
  ⟨2 * N + 1, by omega, by simp only [Nat.not_even_bit1, not_false_eq_true]⟩

/-- There are arbitrarily large even numbers. -/
lemma exists_ge_even (N : ℕ) : ∃ n ≥ N, Even n := ⟨2 * N, by omega, even_two_mul N⟩

/-- A subset of `A` is covered by `A ∩ E` and `A \ E`. -/
lemma subset_A0_union_A1 {A B E : Set ℕ} (hB : B ⊆ A) : B ⊆ A ∩ E ∪ A \ E := by
  rwa [inter_union_sdiff]

/-- The first padding map is continuous. -/
lemma continuous_pad (A0 C D : Set ℕ) : Continuous fun X : Set ℕ => X ∩ A0 ∪ C ∪ D :=
  (continuous_union_const D).comp ((continuous_union_const C).comp (continuous_inter_const A0))

/-- The second padding map is continuous. -/
lemma continuous_pad' (A1 d C D : Set ℕ) : Continuous fun X : Set ℕ => (X ∩ A1) \ d ∪ C ∪ D :=
  (continuous_union_const D).comp ((continuous_union_const C).comp
    ((continuous_diff_const d).comp (continuous_inter_const A1)))

/-! ### Stabilization -/

/-- **Step D(e), stabilization.** If a continuous `G` agrees with the lifted endomorphism `Φ`
modulo finite sets on a relatively comeagre subset of a nonempty clopen piece `Cyl A d t` of
`P(A)`, then `Φ` has a continuous lifting on `P(A)`. -/
theorem mem_Jcont_of_relComeager {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A d t : Set ℕ}
    (hd : d.Finite) (htA : t ∩ d ⊆ A) {G : Set ℕ → Set ℕ} (hG : Continuous G)
    (hT : RelComeager (Cyl A d t) {X | G X =* Φ X}) : A ∈ Jcont Φ := by
  obtain ⟨a, ha, hda, s, hsA, hC⟩ := exists_blocks_of_relComeager hd hT
  set A0 := A ∩ evenBlocks a
  set A1 := A \ evenBlocks a
  set C0 := {m | ∃ k, Even k ∧ m ∈ s k}
  set C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
  refine ⟨fun X => G (X ∩ A0 ∪ C1 ∪ t ∩ d) ∩ Φ A0 ∪ G ((X ∩ A1) \ d ∪ C0 ∪ t ∩ d) ∩ Φ A1,
    ?_, fun B hB => ?_⟩
  · exact continuous_union.comp
      (((continuous_inter_const _).comp (hG.comp (continuous_pad _ _ _))).prodMk
        ((continuous_inter_const _).comp (hG.comp (continuous_pad' _ _ _ _))))
  · obtain ⟨⟨h0c, h0m, h0e⟩, ⟨h1c, h1m, h1e⟩⟩ := pad_both hd htA ha hda hsA B
    have hG0 : G (B ∩ A0 ∪ C1 ∪ t ∩ d) =* Φ (B ∩ A0 ∪ C1 ∪ t ∩ d) := hC _ h0c fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_odd N
      exact ⟨n, hn, h0m n hne⟩
    have hG1 : G ((B ∩ A1) \ d ∪ C0 ∪ t ∩ d) =* Φ ((B ∩ A1) \ d ∪ C0 ∪ t ∩ d) :=
      hC _ h1c fun N => by
        obtain ⟨n, hn, hne⟩ := exists_ge_even N
        exact ⟨n, hn, h1m n hne⟩
    exact hΦ.glue hG0 hG1 h0e h1e (subset_A0_union_A1 hB)

/-- A Baire measurable map into a second-countable space is continuous on a comeagre set. -/
theorem continuousOn_residual_of_baireMeasurable {X Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] [SecondCountableTopology Z] {f : X → Z}
    (hf : ∀ V : Set Z, IsOpen V → BaireMeasurableSet (f ⁻¹' V)) :
    ∃ R ∈ residual X, ContinuousOn f R := by
  have : ∀ V : countableBasis Z, ∃ W : Set X, IsOpen W ∧ f ⁻¹' (V : Set Z) =ᵇ W := fun V =>
    (hf V (isOpen_of_mem_countableBasis V.property)).residualEq_isOpen
  choose W hWo hW using this
  have : Countable (countableBasis Z) := (countable_countableBasis Z).to_subtype
  refine ⟨⋂ V : countableBasis Z, {x | x ∈ f ⁻¹' (V : Set Z) ↔ x ∈ W V},
    countable_iInter_mem.2 fun V => by exact (hW V).mem_iff, ?_⟩
  rw [continuousOn_iff_continuous_domRestrict, (isBasis_countableBasis Z).continuous_iff]
  intro V hV
  convert (hWo ⟨V, hV⟩).preimage continuous_subtypeVal using 1
  ext x
  exact mem_iInter.1 x.property ⟨V, hV⟩

/-- On a common residual set of continuity, pairs of Baire measurable selectors
give continuous selectors by padding alternate blocks. -/
theorem continuous_selectors_of_baireMeasurable {ι : Type}
    {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A : Set ℕ}
    (hadd : ∀ R : ι → Set (Cyl A ∅ ∅), (∀ i, R i ∈ residual _) → (⋂ i, R i) ∈ residual _)
    (Θ : ι → Set ℕ → Set ℕ)
    (hΘ : ∀ k, ∀ V : Set (Set ℕ), IsOpen V →
      BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V})
    (hcov : ∀ B ⊆ A, ∃ k, Θ k B =* Φ B) :
    ∃ F : ι × ι → Set ℕ → Set ℕ, (∀ k, Continuous (F k)) ∧ ∀ B ⊆ A, ∃ k, F k B =* Φ B := by
  choose R hR hRc using fun k => continuousOn_residual_of_baireMeasurable (hΘ k)
  have hRall : (⋂ k, R k) ∈ residual (Cyl A ∅ ∅) := hadd R hR
  have hRel : RelComeager (Cyl A ∅ ∅) (Subtype.val '' ⋂ k, R k) := by
    unfold RelComeager
    filter_upwards [hRall] with x hx
    exact ⟨x, hx, rfl⟩
  obtain ⟨a, ha, hda, s, hsA, hC⟩ := exists_blocks_of_relComeager finite_empty hRel
  have htA : (∅ : Set ℕ) ∩ ∅ ⊆ A := by simp only [Std.le_refl, inf_of_le_left, empty_subset]
  set A0 := A ∩ evenBlocks a
  set A1 := A \ evenBlocks a
  set C0 := {m | ∃ k, Even k ∧ m ∈ s k}
  set C1 := {m | ∃ k, ¬ Even k ∧ m ∈ s k}
  have hP := fun X => pad_both finite_empty htA ha hda hsA X
  -- the two padding maps, as maps into the piece, land in the comeagre set
  have hmem0 : ∀ X, (⟨X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅, (hP X).1.1⟩ : Cyl A ∅ ∅) ∈ ⋂ k, R k := by
    intro X
    obtain ⟨y, hy, hyX⟩ := hC _ (hP X).1.1 fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_odd N
      exact ⟨n, hn, (hP X).1.2.1 n hne⟩
    have : y = ⟨_, (hP X).1.1⟩ := Subtype.ext hyX
    exact this ▸ hy
  have hmem1 : ∀ X, (⟨(X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅, (hP X).2.1⟩ : Cyl A ∅ ∅) ∈ ⋂ k, R k := by
    intro X
    obtain ⟨y, hy, hyX⟩ := hC _ (hP X).2.1 fun N => by
      obtain ⟨n, hn, hne⟩ := exists_ge_even N
      exact ⟨n, hn, (hP X).2.2.1 n hne⟩
    have : y = ⟨_, (hP X).2.1⟩ := Subtype.ext hyX
    exact this ▸ hy
  have hc0 : ∀ k, Continuous fun X => Θ k (X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅) := fun k =>
    (hRc k).comp_continuous ((continuous_pad _ _ _).subtype_mk fun X => (hP X).1.1)
      fun X => mem_iInter.1 (hmem0 X) k
  have hc1 : ∀ k, Continuous fun X => Θ k ((X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅) := fun k =>
    (hRc k).comp_continuous ((continuous_pad' _ _ _ _).subtype_mk fun X => (hP X).2.1)
      fun X => mem_iInter.1 (hmem1 X) k
  refine ⟨fun p X => Θ p.1 (X ∩ A0 ∪ C1 ∪ ∅ ∩ ∅) ∩ Φ A0 ∪
      Θ p.2 ((X ∩ A1) \ ∅ ∪ C0 ∪ ∅ ∩ ∅) ∩ Φ A1, fun p => ?_, fun B hB => ?_⟩
  · exact continuous_union.comp (((continuous_inter_const _).comp (hc0 _)).prodMk
      ((continuous_inter_const _).comp (hc1 _)))
  · obtain ⟨⟨h0c, -, h0e⟩, ⟨h1c, -, h1e⟩⟩ := hP B
    obtain ⟨k, hk⟩ := hcov _ h0c.1
    obtain ⟨l, hl⟩ := hcov _ h1c.1
    exact ⟨(k,l), hΦ.glue hk hl h0e h1e (subset_A0_union_A1 hB)⟩

/-- **Step D(f).** If countably many functions `Θ k`, Baire measurable on `P(A)`, together lift
the lifted endomorphism `Φ` on `P(A)`, then countably many continuous functions do. -/
theorem mem_Jsigma_of_baireMeasurable {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A : Set ℕ}
    (Θ : ℕ → Set ℕ → Set ℕ)
    (hΘ : ∀ k, ∀ V : Set (Set ℕ), IsOpen V →
      BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V})
    (hcov : ∀ B ⊆ A, ∃ k, Θ k B =* Φ B) : A ∈ Jsigma Φ := by
  obtain ⟨F, hc, hF⟩ := continuous_selectors_of_baireMeasurable hΦ
    (fun _ hR => countable_iInter_mem.2 hR) Θ hΘ hcov
  refine ⟨fun n => F (Nat.unpair n), fun n => hc _, fun B hB => ?_⟩
  obtain ⟨⟨k,l⟩, h⟩ := hF B hB
  exact ⟨Nat.pair k l, by simpa only [Nat.unpair_pair] using h⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_009

-- Source: OcaTrivial/SelectorCode.lean
section _Consolidated_010

/-!
# The open colouring behind the selector dichotomy

For pairs `p = (g, A)` and `q = (h, B)` in `(ℕ → P(ℕ)) × P(ℕ)` (with the product of Cantor
topologies), `diffSet p q` is the set of `m ∈ A ∩ B` with `g m ≠ h m`. We code "`diffSet p q`
has at least `selN n` elements" by countably many open sets `selV F n k ⊆ F × F` (for any
`F ⊆ (ℕ → P(ℕ)) × P(ℕ)`): the code `k` is a list of triples `(l, k', b)` with distinct `l`,
of length `selN n`, and a pair lies in `selV F n k` when, for each triple, `l` lies in both
second coordinates and `k'` witnesses `g l ≠ h l` in the direction prescribed by `b` (or the
same with `p` and `q` swapped). The sets are open, symmetric and irreflexive, their unions over
`k` decrease in `n`, and a pair lies in some `selV F n k` iff `diffSet` has `selN n` elements.

This is the coding of the proof of Proposition 3.7 of B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint), with our own
choice of codes and of the function `selN`; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- The places where two selectors disagree inside their common domain. -/
def diffSet (p q : (ℕ → Set ℕ) × Set ℕ) : Set ℕ := {m | m ∈ p.2 ∧ m ∈ q.2 ∧ p.1 m ≠ q.1 m}

/-- `diffSet` is symmetric. -/
lemma diffSet_comm (p q : (ℕ → Set ℕ) × Set ℕ) : diffSet p q = diffSet q p := by
  ext m
  simp only [diffSet, mem_ofPred_eq]
  exact ⟨fun ⟨h1, h2, h3⟩ => ⟨h2, h1, Ne.symm h3⟩, fun ⟨h1, h2, h3⟩ => ⟨h2, h1, Ne.symm h3⟩⟩

/-- The number of disagreements coded at level `n`. -/
def selN (n : ℕ) : ℕ := n + 2 * 4 ^ n + 2 ^ n + 1

/-- `selN` is monotone. -/
lemma selN_mono {m n : ℕ} (h : m ≤ n) : selN m ≤ selN n := by
  unfold selN
  have h1 : 4 ^ m ≤ 4 ^ n := Nat.pow_le_pow_right (by norm_num) h
  have h2 : 2 ^ m ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) h
  omega

/-- The list of triples coded by `k`. -/
def selList (k : ℕ) : List (ℕ × ℕ × Bool) := (Encodable.decode k).getD []

/-- Decoding the code of a list gives the list back. -/
lemma selList_encode (L : List (ℕ × ℕ × Bool)) : selList (Encodable.encode L) = L := by
  simp only [selList, Encodable.encodek, Option.getD_some]

/-- For every triple `(l, k', b)` of `L`, `l` lies in both domains and `k'` lies in exactly one
of `p.1 l` and `q.1 l`, namely in `p.1 l` iff `b`. -/
def selW (L : List (ℕ × ℕ × Bool)) (p q : (ℕ → Set ℕ) × Set ℕ) : Prop :=
  ∀ e ∈ L, e.1 ∈ p.2 ∧ e.1 ∈ q.2 ∧ (e.2.1 ∈ p.1 e.1 ↔ e.2.2 = true) ∧
    (e.2.1 ∈ q.1 e.1 ↔ e.2.2 = false)

/-- The domains listed in a witness list lie in `diffSet`. -/
lemma mem_diffSet_of_selW {L : List (ℕ × ℕ × Bool)} {p q : (ℕ → Set ℕ) × Set ℕ}
    (h : selW L p q) {e : ℕ × ℕ × Bool} (he : e ∈ L) : e.1 ∈ diffSet p q := by
  obtain ⟨h1, h2, h3, h4⟩ := h e he
  refine ⟨h1, h2, fun heq => ?_⟩
  rw [heq] at h3
  cases e.2.2 <;> simp_all

/-- The open sets `V n k` of the selector colouring, on a subspace `F`. -/
def selV (F : Set ((ℕ → Set ℕ) × Set ℕ)) (n k : ℕ) : Set (F × F) :=
  {pq | (selList k).length = selN n ∧ ((selList k).map Prod.fst).Nodup ∧
    (selW (selList k) pq.1.val pq.2.val ∨ selW (selList k) pq.2.val pq.1.val)}

variable (F : Set ((ℕ → Set ℕ) × Set ℕ))

/-- The domains in a coded list form a subset of `diffSet` of size `selN n`. -/
lemma selV_finset {n k : ℕ} {pq : F × F} (h : pq ∈ selV F n k) :
    (↑((selList k).map Prod.fst).toFinset : Set ℕ) ⊆ diffSet pq.1.val pq.2.val ∧
      ((selList k).map Prod.fst).toFinset.card = selN n := by
  classical
  obtain ⟨hlen, hnd, hW⟩ := h
  refine ⟨fun l hl => ?_, ?_⟩
  · simp only [Finset.mem_coe, List.mem_toFinset, List.mem_map] at hl
    obtain ⟨e, he, rfl⟩ := hl
    rcases hW with hW | hW
    · exact mem_diffSet_of_selW hW he
    · rw [diffSet_comm]
      exact mem_diffSet_of_selW hW he
  · rw [List.toFinset_card_of_nodup hnd, List.length_map, hlen]

/-- A subset of `diffSet` of size at least `selN n` yields a code at level `n`. -/
lemma exists_selV {n : ℕ} {p q : F} (S : Finset ℕ) (hS : (↑S : Set ℕ) ⊆ diffSet p.val q.val)
    (hcard : selN n ≤ S.card) : ∃ k, (p, q) ∈ selV F n k := by
  classical
  obtain ⟨T, hTS, hT⟩ := Finset.exists_subset_card_eq hcard
  let wit : ℕ → ℕ := fun l =>
    if h : ∃ k', ¬ (k' ∈ p.val.1 l ↔ k' ∈ q.val.1 l) then h.choose else 0
  have hwit : ∀ l ∈ diffSet p.val q.val, ¬ (wit l ∈ p.val.1 l ↔ wit l ∈ q.val.1 l) := by
    intro l hl
    have hex : ∃ k', ¬ (k' ∈ p.val.1 l ↔ k' ∈ q.val.1 l) := by
      by_contra hc
      push Not at hc
      exact hl.2.2 (Set.ext hc)
    simp only [wit, dite_eq_left_of_eq_true (eq_true hex)]
    exact hex.choose_spec
  let L : List (ℕ × ℕ × Bool) := T.toList.map fun l => (l, wit l, decide (wit l ∈ p.val.1 l))
  refine ⟨Encodable.encode L, ?_⟩
  simp only [selV, mem_ofPred_eq, selList_encode]
  refine ⟨by simp [L, hT], by simpa [L, List.map_map, Function.comp_def] using T.nodup_toList,
    Or.inl ?_⟩
  intro e he
  simp only [L, List.mem_map, Finset.mem_toList] at he
  obtain ⟨l, hl, rfl⟩ := he
  have hld := hS (Finset.mem_coe.2 (hTS hl))
  have hw := hwit l hld
  refine ⟨hld.1, hld.2.1, by simp only [decide_eq_true_eq], ?_⟩
  simp only [decide_eq_false_iff_not]
  tauto

/-- A pair lies in some `selV F n k` iff `diffSet` has a subset of size `selN n`. -/
lemma exists_selV_iff {n : ℕ} {p q : F} : (∃ k, (p, q) ∈ selV F n k) ↔
    ∃ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p.val q.val ∧ selN n ≤ S.card := by
  constructor
  · rintro ⟨k, hk⟩
    obtain ⟨h1, h2⟩ := selV_finset F hk
    exact ⟨_, h1, h2.ge⟩
  · rintro ⟨S, hS, hc⟩
    exact exists_selV F S hS hc

section Topology

variable {Z : Type*} [TopologicalSpace Z]

/-- Membership of a fixed number, compared with a fixed truth value, is an open condition. -/
lemma isOpen_setOf_mem_iff (f : Z → Set ℕ) (hf : Continuous f) (k : ℕ) (b c : Bool) :
    IsOpen {z | (k ∈ f z ↔ b = c)} := by
  by_cases hbc : b = c
  · simpa only [hbc, iff_true, preimage_ofPred_eq] using (isOpen_mem k).preimage hf
  · simpa only [hbc, iff_false, preimage_ofPred_eq] using (isOpen_not_mem k).preimage hf

/-- Being witnessed by a fixed list is an open condition. -/
lemma isOpen_setOf_selW (g h : Z → (ℕ → Set ℕ) × Set ℕ) (hg : Continuous g)
    (hh : Continuous h) (L : List (ℕ × ℕ × Bool)) : IsOpen {z | selW L (g z) (h z)} := by
  induction L with
  | nil => simp only [selW, List.not_mem_nil, IsEmpty.forall_iff, implies_true, ofPred_true,
      isOpen_univ]
  | cons e L ih =>
    have he : IsOpen {z | e.1 ∈ (g z).2 ∧ e.1 ∈ (h z).2 ∧ (e.2.1 ∈ (g z).1 e.1 ↔ e.2.2 = true) ∧
        (e.2.1 ∈ (h z).1 e.1 ↔ e.2.2 = false)} := by
      simp only [ofPred_and]
      refine ((isOpen_mem e.1).preimage (by fun_prop)).inter
        (((isOpen_mem e.1).preimage (by fun_prop)).inter
        ((isOpen_setOf_mem_iff _ (by fun_prop) _ _ _).inter
        (isOpen_setOf_mem_iff _ (by fun_prop) _ _ _)))
    convert he.inter ih using 1
    ext z
    simp only [selW, List.mem_cons, forall_eq_or_imp, Prod.forall, Bool.forall_bool,
        Bool.false_eq_true, iff_false, iff_true, Bool.true_eq_false, mem_ofPred_eq, mem_inter_iff]

end Topology

/-- The sets `selV F n k` are open. -/
lemma isOpen_selV (n k : ℕ) : IsOpen (selV F n k) := by
  by_cases hc : (selList k).length = selN n ∧ ((selList k).map Prod.fst).Nodup
  · have h1 := isOpen_setOf_selW (fun pq : F × F => pq.1.val) (fun pq : F × F => pq.2.val)
      (by fun_prop) (by fun_prop) (selList k)
    have h2 := isOpen_setOf_selW (fun pq : F × F => pq.2.val) (fun pq : F × F => pq.1.val)
      (by fun_prop) (by fun_prop) (selList k)
    convert h1.union h2 using 1
    ext pq
    simp only [selV, hc.1, hc.2, true_and, mem_ofPred_eq, mem_union]
  · convert isOpen_empty (X := F × F) using 1
    ext pq
    simp only [selV, mem_ofPred_eq, mem_empty_iff_false, iff_false]
    exact fun h => hc ⟨h.1, h.2.1⟩

/-- The sets `selV F n k` are symmetric. -/
lemma selV_symm (n k : ℕ) (x y : F) (h : (x, y) ∈ selV F n k) : (y, x) ∈ selV F n k :=
  ⟨h.1, h.2.1, h.2.2.symm⟩

/-- The sets `selV F n k` are irreflexive. -/
lemma selV_irrefl (n k : ℕ) (x : F) : (x, x) ∉ selV F n k := by
  rintro ⟨hlen, -, hW⟩
  have hpos : 0 < (selList k).length := by rw [hlen]; exact Nat.succ_pos _
  obtain ⟨e, he⟩ := List.exists_mem_of_length_pos hpos
  have hW' : selW (selList k) x.val x.val := hW.elim id id
  obtain ⟨-, -, h3, h4⟩ := hW' e he
  cases e.2.2 <;> simp_all

/-- The unions `⋃ k, selV F n k` decrease in `n`. -/
lemma selV_antitone (j : ℕ) : (⋃ k, selV F (j + 1) k) ⊆ ⋃ k, selV F j k := by
  rintro ⟨p, q⟩ h
  obtain ⟨S, hS, hc⟩ := (exists_selV_iff F).1 (mem_iUnion.1 h)
  exact mem_iUnion.2 ((exists_selV_iff F).2 ⟨S, hS, (selN_mono (Nat.le_succ j)).trans hc⟩)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_010

-- Source: OcaTrivial/SelectorGreedy.lean
section _Consolidated_011

/-!
# A greedy choice of pairwise disjoint finite sets

Two combinatorial lemmas used in the proof of the selector dichotomy (De Bondt–Farah–Vignati,
Proposition 3.7, in our coding):

* `exists_disjoint_subsets`: given finite sets `A n` and sizes `c n` with
  `c n + ∑ i < n, c i ≤ |A n|` whenever `c n ≠ 0`, one can choose pairwise disjoint `B n ⊆ A n`
  with `|B n| = c n` (greedily, in the order of `ℕ`).
* `exists_disjoint_subsets_tree`: the same for finite binary strings `s` in a set `M`, with
  `|B s| = 2 ^ |s|`, provided `|A s| ≥ 2·4^|s| + 2^|s|`. Strings are enumerated by `idx`, the
  binary expansion of `1⌢s` read with the head of the list as the least significant digit, so that
  `2 ^ |s| ≤ idx s < 2 ^ (|s| + 1)`.

These replace Lemma 3.8 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint); the constants and the enumeration are our own choices. The
facts are elementary and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Greedy choice along `ℕ` -/

/-- One greedy step: a subset of `A n \ U` of size `c n` if there is one, else `∅`. -/
def greedyStep (A : ℕ → Finset ℕ) (c : ℕ → ℕ) (n : ℕ) (U : Finset ℕ) : Finset ℕ := by
  classical
  exact if h : ∃ T ⊆ A n \ U, T.card = c n then h.choose else ∅

/-- The union of the first `n` greedily chosen sets. -/
def greedyUnion (A : ℕ → Finset ℕ) (c : ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => greedyUnion A c n ∪ greedyStep A c n (greedyUnion A c n)

variable (A : ℕ → Finset ℕ) (c : ℕ → ℕ)

/-- A greedy step chooses inside `A n \ U`. -/
lemma greedyStep_subset (n : ℕ) (U : Finset ℕ) : greedyStep A c n U ⊆ A n \ U := by
  classical
  unfold greedyStep
  split_ifs with h
  · exact h.choose_spec.1
  · exact Finset.empty_subset _

/-- A greedy step has at most `c n` elements. -/
lemma card_greedyStep_le (n : ℕ) (U : Finset ℕ) : (greedyStep A c n U).card ≤ c n := by
  classical
  unfold greedyStep
  split_ifs with h
  · exact h.choose_spec.2.le
  · simp only [Finset.card_empty, zero_le]

/-- A greedy step has exactly `c n` elements when such a subset exists. -/
lemma card_greedyStep {n : ℕ} {U : Finset ℕ} (h : ∃ T ⊆ A n \ U, T.card = c n) :
    (greedyStep A c n U).card = c n := by
  classical
  unfold greedyStep
  rw [dite_eq_left_of_eq_true (eq_true h)]
  exact h.choose_spec.2

/-- The first `n` greedy choices have at most `∑ i < n, c i` elements in all. -/
lemma card_greedyUnion_le (n : ℕ) :
    (greedyUnion A c n).card ≤ ∑ i ∈ Finset.range n, c i := by
  classical
  induction n with
  | zero => simp only [greedyUnion, Finset.card_empty, Finset.range_zero, Finset.sum_empty,
      Std.le_refl]
  | succ n ih =>
    rw [greedyUnion, Finset.sum_range_succ]
    exact (Finset.card_union_le _ _).trans (add_le_add ih (card_greedyStep_le A c _ _))

/-- The unions of the greedy choices increase. -/
lemma greedyUnion_mono : Monotone (greedyUnion A c) := by
  classical
  refine monotone_nat_of_le_succ fun n => ?_
  rw [greedyUnion]
  exact Finset.subset_union_left

/-- **Greedy choice.** If `c n + ∑ i < n, c i ≤ |A n|` whenever `c n ≠ 0`, there are pairwise
disjoint `B n ⊆ A n` with `|B n| = c n`. -/
theorem exists_disjoint_subsets
    (h : ∀ n, c n ≠ 0 → c n + ∑ i ∈ Finset.range n, c i ≤ (A n).card) :
    ∃ B : ℕ → Finset ℕ, (∀ n, B n ⊆ A n) ∧ (∀ n, (B n).card = c n) ∧
      Pairwise (Disjoint on B) := by
  classical
  refine ⟨fun n => greedyStep A c n (greedyUnion A c n), fun n => ?_, fun n => ?_, ?_⟩
  · exact (greedyStep_subset A c n _).trans Finset.sdiff_subset
  · refine card_greedyStep A c ?_
    by_cases hc : c n = 0
    · exact ⟨∅, Finset.empty_subset _, by simp only [Finset.card_empty, hc]⟩
    · refine Finset.exists_subset_card_eq ?_
      have h1 := h n hc
      have h2 := card_greedyUnion_le A c n
      have h3 := Finset.le_card_sdiff (greedyUnion A c n) (A n)
      omega
  · have key : ∀ i j, i < j → Disjoint (greedyStep A c i (greedyUnion A c i))
        (greedyStep A c j (greedyUnion A c j)) := by
      intro i j hij
      have hi : greedyStep A c i (greedyUnion A c i) ⊆ greedyUnion A c j := by
        refine Finset.Subset.trans ?_ (greedyUnion_mono A c (Nat.succ_le_of_lt hij))
        rw [greedyUnion]
        exact Finset.subset_union_right
      have hj := greedyStep_subset A c j (greedyUnion A c j)
      refine Finset.disjoint_left.2 fun x hx hx' => ?_
      exact (Finset.mem_sdiff.1 (hj hx')).2 (hi hx)
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm

/-! ### Enumerating finite binary strings -/

/-- An injective enumeration of finite binary strings with `2 ^ |s| ≤ idx s < 2 ^ (|s| + 1)`:
the binary expansion of `1⌢s`, with the head of the list as the least significant digit. -/
def idx : List Bool → ℕ
  | [] => 1
  | b :: s => 2 * idx s + b.toNat

/-- Lower bound for `idx`. -/
lemma two_pow_le_idx (s : List Bool) : 2 ^ s.length ≤ idx s := by
  induction s with
  | nil => simp only [List.length_nil, pow_zero, idx, Std.le_refl]
  | cons b s ih =>
    simp only [idx, List.length_cons, pow_succ]
    omega

/-- Upper bound for `idx`. -/
lemma idx_lt (s : List Bool) : idx s < 2 ^ (s.length + 1) := by
  induction s with
  | nil => simp only [idx, List.length_nil, zero_add, pow_one, Order.lt_two_iff, Std.le_refl]
  | cons b s ih =>
    have hb : b.toNat ≤ 1 := Bool.toNat_le b
    simp only [idx, List.length_cons, pow_succ] at ih ⊢
    omega

/-- `idx` is injective. -/
lemma idx_injective : Injective idx := by
  intro s
  induction s with
  | nil =>
    intro t ht
    cases t with
    | nil => rfl
    | cons b t =>
      have := two_pow_le_idx t
      have h1 : 1 ≤ 2 ^ t.length := Nat.one_le_two_pow
      simp only [idx] at ht
      omega
  | cons b s ih =>
    intro t ht
    cases t with
    | nil =>
      have := two_pow_le_idx s
      have h1 : 1 ≤ 2 ^ s.length := Nat.one_le_two_pow
      simp only [idx] at ht
      omega
    | cons b' t =>
      simp only [idx] at ht
      have hb : b = b' ∧ idx s = idx t := by
        cases b <;> cases b' <;> simp only [Bool.toNat_false, Bool.toNat_true] at ht <;>
          first | exact ⟨rfl, by omega⟩ | omega
      rw [hb.1, ih hb.2]

/-- **Greedy choice along the binary tree.** For finite sets `A s` with
`2·4^|s| + 2^|s| ≤ |A s|` for `s ∈ M`, there are pairwise disjoint `B s ⊆ A s` with
`|B s| = 2^|s|` for `s ∈ M`. -/
theorem exists_disjoint_subsets_tree (M : Set (List Bool)) (A : List Bool → Finset ℕ)
    (hA : ∀ s ∈ M, 2 * 4 ^ s.length + 2 ^ s.length ≤ (A s).card) :
    ∃ B : List Bool → Finset ℕ, (∀ s, B s ⊆ A s) ∧ (∀ s ∈ M, (B s).card = 2 ^ s.length) ∧
      Pairwise (Disjoint on B) := by
  classical
  let sOf : ℕ → List Bool := fun n => if h : ∃ s, idx s = n then h.choose else []
  have hsOf : ∀ s, sOf (idx s) = s := fun s => by
    have h : ∃ t, idx t = idx s := ⟨s, rfl⟩
    simp only [sOf, dite_eq_left_of_eq_true (eq_true h)]
    exact idx_injective h.choose_spec
  let P : ℕ → Prop := fun n => ∃ s ∈ M, idx s = n
  let A' : ℕ → Finset ℕ := fun n => if P n then A (sOf n) else ∅
  let c' : ℕ → ℕ := fun n => if P n then 2 ^ (sOf n).length else 0
  have hc's : ∀ s ∈ M, c' (idx s) = 2 ^ s.length := fun s hs => by
    have hPs : P (idx s) := ⟨s, hs, rfl⟩
    simp only [c', hPs, ite_true, hsOf]
  have hA's : ∀ s ∈ M, A' (idx s) = A s := fun s hs => by
    have hPs : P (idx s) := ⟨s, hs, rfl⟩
    simp only [A', hPs, ite_true, hsOf]
  have hc'le : ∀ i, c' i ≤ i := by
    intro i
    by_cases hi : P i
    · have hi' := hi
      obtain ⟨s, -, rfl⟩ := hi'
      simp only [c', hi, ite_true, hsOf]
      exact two_pow_le_idx s
    · simp only [hi, ↓reduceIte, zero_le, c']
  obtain ⟨B', hB'A, hB'c, hB'd⟩ := exists_disjoint_subsets A' c' (by
    intro n hn
    have hP : P n := by
      by_contra hP
      exact hn (by simp only [hP, ↓reduceIte, c'])
    obtain ⟨s, hsM, rfl⟩ := hP
    rw [hc's s hsM, hA's s hsM]
    have hsum : ∑ i ∈ Finset.range (idx s), c' i ≤ 2 * 4 ^ s.length := by
      have h1 : ∑ i ∈ Finset.range (idx s), c' i ≤ ∑ i ∈ Finset.range (idx s), i :=
        Finset.sum_le_sum fun i _ => hc'le i
      have h2 := Finset.sum_range_id_mul_two (idx s)
      have h3 := idx_lt s
      have h4 : idx s * (idx s - 1) ≤ idx s * idx s := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      have h5 : idx s * idx s ≤ 2 ^ (s.length + 1) * 2 ^ (s.length + 1) :=
        Nat.mul_le_mul h3.le h3.le
      have h6 : 2 ^ (s.length + 1) * 2 ^ (s.length + 1) = 4 * 4 ^ s.length := by
        rw [← pow_add, show s.length + 1 + (s.length + 1) = 2 * s.length + 2 by ring, pow_add,
          pow_mul]
        norm_num
        ring
      omega
    have := hA s hsM
    omega)
  refine ⟨fun s => B' (idx s), fun s => ?_, fun s hs => ?_, ?_⟩
  · refine (hB'A (idx s)).trans ?_
    simp only [A']
    split_ifs
    · rw [hsOf]
    · exact Finset.empty_subset _
  · rw [hB'c (idx s)]
    exact hc's s hs
  · intro s t hst
    exact hB'd (idx_injective.ne hst)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_011

-- Source: OcaTrivial/Sharp.lean
section _Consolidated_012

/-!
# `OCA_T` implies `OCA#`

We prove `ocaSharp_of_ocat : OCAT → OCASharp`: Todorčević's open colouring axiom implies the
axiom `OCA#` of De Bondt, Farah and Vignati (in our indexing of `OCA#`, where each countable family
of open sets is indexed by `ℕ`).

The argument is that of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between reduced
products*, arXiv:2307.06731 (preprint), Theorem 3.3, adapting an argument of Moore. Given `X` and
`V`, we colour the separable metrizable space `Y = 2^ℕ × ℕ^ℕ × X` by the open graph `K₀` of pairs
`((a, μ, x), (b, ν, y))` with `a ≠ b`, `μ (Δ a b) = ν (Δ a b)` and
`(x, y) ∈ V (Δ a b) (μ (Δ a b))`.

* An uncountable `K₀`-homogeneous set yields the second alternative of `OCA#`, the index of a
  meet `s` being read off a chosen element of the homogeneous set extending `s⌢1`.
* A countable cover by `K₀`-free sets passes to closures; the Baire category theorem in
  `2^ℕ × ℕ^ℕ`, applied to each fibre over `x ∈ X`, gives a basic cylinder in the fibre of one
  closed piece, and sorting the points `x` by the piece and the cylinder gives the first
  alternative. Placing the piece of cylinder length `m` at an index `n ≥ m` (we use
  `Nat.pair m code`) and the monotonicity of `⋃ k, V n k` in `n` replace DFV's indexing; this
  re-indexing is our own bookkeeping.

The result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- The prefix of length `n` of a sequence of natural numbers. -/
def prefNat (μ : ℕ → ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n => μ i

/-- The open graph `K₀` on `2^ℕ × ℕ^ℕ × X` used to derive `OCA#` from `OCA_T`. -/
def sharpGraph {X : Type*} (V : ℕ → ℕ → Set (X × X)) :
    Set (((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X)) :=
  {pq | pq.1.1 ≠ pq.2.1 ∧ pq.1.2.1 (delta pq.1.1 pq.2.1) = pq.2.2.1 (delta pq.1.1 pq.2.1) ∧
    (pq.1.2.2, pq.2.2.2) ∈ V (delta pq.1.1 pq.2.1) (pq.1.2.1 (delta pq.1.1 pq.2.1))}

section Graph

variable {X : Type*} (V : ℕ → ℕ → Set (X × X))

/-- `K₀` as a union of explicitly open pieces. -/
lemma sharpGraph_eq_iUnion : sharpGraph V = ⋃ d, ⋃ k,
    ({pq : ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) |
      (∀ i < d, pq.1.1 i = pq.2.1 i) ∧ pq.1.1 d ≠ pq.2.1 d ∧ pq.1.2.1 d = k ∧
        pq.2.2.1 d = k} ∩ (fun pq => (pq.1.2.2, pq.2.2.2)) ⁻¹' V d k) := by
  ext ⟨⟨a, μ, x⟩, ⟨b, ν, y⟩⟩
  simp only [sharpGraph, mem_ofPred_eq, mem_iUnion, mem_inter_iff, mem_preimage]
  constructor
  · rintro ⟨hab, hμ, hV⟩
    obtain ⟨h1, h2⟩ := delta_spec hab
    exact ⟨delta a b, μ (delta a b), ⟨h2, h1, rfl, hμ.symm⟩, hV⟩
  · rintro ⟨d, k, ⟨h2, h1, hμ, hν⟩, hV⟩
    have hd : delta a b = d := delta_eq_of h2 h1
    refine ⟨fun h => h1 (h ▸ rfl), ?_, ?_⟩
    · rw [hd, hμ, hν]
    · rw [hd, hμ]
      exact hV

/-- `K₀` is open. -/
lemma isOpen_sharpGraph [TopologicalSpace X] (hVo : ∀ j k, IsOpen (V j k)) :
    IsOpen (sharpGraph V) := by
  rw [sharpGraph_eq_iUnion]
  refine isOpen_iUnion fun d => isOpen_iUnion fun k => IsOpen.inter ?_ ?_
  · have h1 : IsOpen {pq : ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) |
        ∀ i ∈ Finset.range d, pq.1.1 i = pq.2.1 i} := by
      simp only [ofPred_forall]
      refine isOpen_biInter_finset fun i _ => ?_
      exact isOpen_setOf_of_discrete (g := fun pq :
        ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) => (pq.1.1 i, pq.2.1 i))
        (by fun_prop) (fun u => u.1 = u.2)
    have h2 := isOpen_setOf_of_discrete (g := fun pq :
        ((ℕ → Bool) × (ℕ → ℕ) × X) × ((ℕ → Bool) × (ℕ → ℕ) × X) =>
          (pq.1.1 d, pq.2.1 d, pq.1.2.1 d, pq.2.2.1 d))
        (by fun_prop) (fun u => u.1 ≠ u.2.1 ∧ u.2.2.1 = k ∧ u.2.2.2 = k)
    convert h1.inter h2 using 1
    ext pq
    simp only [ne_eq, mem_ofPred_eq, Finset.mem_range, mem_inter_iff]
  · exact (hVo d k).preimage (by fun_prop)

/-- `K₀` is symmetric. -/
lemma sharpGraph_symm (hVs : ∀ j k x y, (x, y) ∈ V j k → (y, x) ∈ V j k) :
    ∀ p q, (p, q) ∈ sharpGraph V → (q, p) ∈ sharpGraph V := by
  rintro ⟨a, μ, x⟩ ⟨b, ν, y⟩ ⟨hab, hμ, hV⟩
  simp only at hab hμ hV
  refine ⟨Ne.symm hab, ?_, ?_⟩ <;> simp only [delta_comm b a]
  · exact hμ.symm
  · rw [← hμ]
    exact hVs _ _ _ _ hV

/-- `K₀` is irreflexive. -/
lemma sharpGraph_irrefl : ∀ p, (p, p) ∉ sharpGraph V := fun _ h => h.1 rfl

end Graph

/-- The homogeneous case of the proof of `OCA#` from `OCA_T`. -/
lemma ocaSharp_homogeneous {X : Type} {V : ℕ → ℕ → Set (X × X)}
    (hVi : ∀ j k x, (x, x) ∉ V j k) (H : Set ((ℕ → Bool) × (ℕ → ℕ) × X))
    (hHunc : ¬ H.Countable) (hH : ∀ p ∈ H, ∀ q ∈ H, p ≠ q → (p, q) ∈ sharpGraph V) :
    ∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → X) (ρ : List Bool → ℕ),
      ¬ Z.Countable ∧ InjOn f Z ∧
        ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (f a, f b) ∈ V (delta a b) (ρ (pref a (delta a b))) := by
  classical
  obtain ⟨p₀, -⟩ : H.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hHunc (h ▸ countable_empty)
  have : Nonempty ((ℕ → Bool) × (ℕ → ℕ) × X) := ⟨p₀⟩
  have hinj : InjOn Prod.fst H := by
    intro p hp q hq hpq
    by_contra hne
    exact (hH p hp q hq hne).1 hpq
  set Z : Set (ℕ → Bool) := Prod.fst '' H with hZdef
  set g : (ℕ → Bool) → (ℕ → Bool) × (ℕ → ℕ) × X := invFunOn Prod.fst H with hgdef
  have hgH : ∀ a ∈ Z, g a ∈ H := fun a ha => invFunOn_mem ha
  have hg1 : ∀ a ∈ Z, (g a).1 = a := fun a ha => invFunOn_eq ha
  have hK : ∀ u ∈ Z, ∀ v ∈ Z, u ≠ v →
      (g u).2.1 (delta u v) = (g v).2.1 (delta u v) ∧
        ((g u).2.2, (g v).2.2) ∈ V (delta u v) ((g u).2.1 (delta u v)) := by
    intro u hu v hv huv
    have hne : g u ≠ g v := fun h => huv (by rw [← hg1 u hu, ← hg1 v hv, h])
    obtain ⟨-, h1, h2⟩ := hH _ (hgH u hu) _ (hgH v hv) hne
    rw [hg1 u hu, hg1 v hv] at h1 h2
    exact ⟨h1, h2⟩
  refine ⟨Z, fun a => (g a).2.2, fun s => if h : ∃ c ∈ Z, pref c s.length = s ∧
      c s.length = true then (g h.choose).2.1 s.length else 0, ?_, ?_, ?_⟩
  · intro hZ
    exact hHunc (countable_of_injective_of_countable_image hinj hZ)
  · intro a ha b hb hab
    by_contra hne
    have h2 := (hK a ha b hb hne).2
    simp only at hab
    rw [hab] at h2
    exact hVi _ _ _ h2
  · intro a ha b hb hab
    set d := delta a b with hd
    obtain ⟨hdiff, hagree⟩ := delta_spec hab
    have hex : ∃ c ∈ Z, pref c (pref a d).length = pref a d ∧ c (pref a d).length = true := by
      rw [length_pref]
      cases hda : a d
      · refine ⟨b, hb, pref_eq_pref_iff.2 fun i hi => (hagree i hi).symm, ?_⟩
        rw [hda] at hdiff
        cases hdb : b d
        · exact absurd hdb.symm hdiff
        · rfl
      · exact ⟨a, ha, rfl, hda⟩
    beta_reduce
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    obtain ⟨hcZ, hcp, hct⟩ := hex.choose_spec
    set c := hex.choose
    rw [length_pref] at hcp hct ⊢
    have hca : ∀ i < d, c i = a i := pref_eq_pref_iff.1 hcp
    have hkey : (g c).2.1 d = (g a).2.1 d := by
      cases hda : a d
      · -- `c` and `a` first differ at `d`
        have hne : c ≠ a := fun h => by rw [h, hda] at hct; exact Bool.false_ne_true hct
        have hdc : delta c a = d := delta_eq_of hca (by rw [hct, hda]; decide)
        have := (hK c hcZ a ha hne).1
        rwa [hdc] at this
      · -- `c` and `b` first differ at `d`
        have hdb : b d = false := by
          rw [hda] at hdiff
          cases h : b d
          · rfl
          · exact absurd h.symm hdiff
        have hne : c ≠ b := fun h => by rw [h, hdb] at hct; exact Bool.false_ne_true hct
        have hdc : delta c b = d :=
          delta_eq_of (fun i hi => (hca i hi).trans (hagree i hi)) (by rw [hct, hdb]; decide)
        have h1 := (hK c hcZ b hb hne).1
        rw [hdc] at h1
        rw [h1, ← (hK a ha b hb hab).1]
    rw [hkey]
    exact (hK a ha b hb hab).2

/-- A neighbourhood of `x` in `ℕ → α`, for discrete `α`, contains all sequences agreeing with
`x` below some `m`. -/
lemma exists_cylinder_subset {α : Type*} [TopologicalSpace α] [DiscreteTopology α]
    {u : Set (ℕ → α)} {x : ℕ → α} (hu : u ∈ 𝓝 x) :
    ∃ m, ∀ y : ℕ → α, (∀ i < m, y i = x i) → y ∈ u := by
  obtain ⟨t, ⟨y, n, rfl⟩, hxt, htu⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ => α)).mem_nhds_iff.1 hu
  refine ⟨n, fun z hz => htu ?_⟩
  rw [PiNat.mem_cylinder_iff_eq] at hxt
  rw [← hxt]
  exact hz

/-- Baire category in a fibre: if closed sets `D k` cover `2^ℕ × ℕ^ℕ × X`, then for each `x` some
`D k` contains a whole cylinder of the fibre over `x`. -/
lemma exists_cylinder_fibre_indexed {ι : Type} {X : Type*} [TopologicalSpace X]
    (hcat : ∀ F : ι → Set ((ℕ → Bool) × (ℕ → ℕ)), (∀ k, IsClosed (F k)) →
      (⋃ k, F k) = univ → ∃ k, (interior (F k)).Nonempty)
    (D : ι → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hDc : ∀ k, IsClosed (D k))
    (hDU : ∀ p, ∃ k, p ∈ D k) (x : X) :
    ∃ (k : ι) (m : ℕ) (a : ℕ → Bool) (μ : ℕ → ℕ), ∀ (a' : ℕ → Bool) (μ' : ℕ → ℕ),
      (∀ i < m, a' i = a i) → (∀ i < m, μ' i = μ i) → (a', μ', x) ∈ D k := by
  have hc : ∀ k, IsClosed ((fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k) :=
    fun k => (hDc k).preimage (by fun_prop)
  have hU : ⋃ k, (fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k = univ :=
    eq_univ_of_forall fun w => mem_iUnion.2 (hDU _)
  obtain ⟨k, ⟨a₀, μ₀⟩, hw⟩ := hcat _ hc hU
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (isOpen_interior.mem_nhds hw)
  obtain ⟨m₁, hm₁⟩ := exists_cylinder_subset hu
  obtain ⟨m₂, hm₂⟩ := exists_cylinder_subset hv
  refine ⟨k, max m₁ m₂, a₀, μ₀, fun a' μ' ha hμ => ?_⟩
  exact interior_subset (s := (fun w : (ℕ → Bool) × (ℕ → ℕ) => (w.1, w.2, x)) ⁻¹' D k)
    (huv (show (a', μ') ∈ u ×ˢ v from ⟨hm₁ a' fun i hi => ha i (lt_max_of_lt_left hi),
      hm₂ μ' fun i hi => hμ i (lt_max_of_lt_right hi)⟩))

/-- Baire category in a fibre: if closed sets `D k` cover `2^ℕ × ℕ^ℕ × X`, then for each `x` some
`D k` contains a whole cylinder of the fibre over `x`. -/
lemma exists_cylinder_fibre {X : Type*} [TopologicalSpace X]
    (D : ℕ → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hDc : ∀ k, IsClosed (D k))
    (hDU : ∀ p, ∃ k, p ∈ D k) (x : X) :
    ∃ (k m : ℕ) (a : ℕ → Bool) (μ : ℕ → ℕ), ∀ (a' : ℕ → Bool) (μ' : ℕ → ℕ),
      (∀ i < m, a' i = a i) → (∀ i < m, μ' i = μ i) → (a', μ', x) ∈ D k := by
  exact exists_cylinder_fibre_indexed (fun _ => nonempty_interior_of_iUnion_of_closed) D hDc hDU x

/-- An indexed independent cover for the sharp graph gives a cover of the original
space, refining each piece into countably many levels. -/
lemma ocaSharp_cover_indexed {ι : Type} {X : Type} [TopologicalSpace X]
    {V : ℕ → ℕ → Set (X × X)}
    (hcat : ∀ F : ι → Set ((ℕ → Bool) × (ℕ → ℕ)), (∀ k, IsClosed (F k)) →
      (⋃ k, F k) = univ → ∃ k, (interior (F k)).Nonempty)
    (hVo : ∀ j k, IsOpen (V j k))
    (hmono : ∀ m n, m ≤ n → ∀ x y k, (x, y) ∈ V n k → ∃ k', (x, y) ∈ V m k')
    (C : ι → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hCU : ⋃ n, C n = univ)
    (hCfree : ∀ n, ∀ p ∈ C n, ∀ q ∈ C n, (p, q) ∉ sharpGraph V) :
    ∃ C' : ι × ℕ → Set X, (⋃ n, C' n) = univ ∧
      ∀ n, ∀ x ∈ C' n, ∀ y ∈ C' n, ∀ k, (x, y) ∉ V n.2 k := by
  classical
  have hDfree : ∀ n, ∀ p ∈ closure (C n), ∀ q ∈ closure (C n), (p, q) ∉ sharpGraph V := by
    intro n p hp q hq hpq
    have hdis : Disjoint (sharpGraph V) (C n ×ˢ C n) := by
      rw [Set.disjoint_left]
      rintro ⟨p', q'⟩ h ⟨hp', hq'⟩
      exact hCfree n p' hp' q' hq' h
    have := hdis.closure_right (isOpen_sharpGraph V hVo)
    rw [closure_prod_eq] at this
    exact Set.disjoint_left.1 this hpq ⟨hp, hq⟩
  have hfib := fun x => exists_cylinder_fibre_indexed hcat (fun n => closure (C n))
    (fun _ => isClosed_closure) (fun p => by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hCU ▸ mem_univ p)
      exact ⟨n, subset_closure hn⟩) x
  choose kx mx ax μx hx using hfib
  let key : X → ℕ × List Bool × List ℕ :=
    fun x => (mx x, pref (ax x) (mx x), prefNat (μx x) (mx x))
  refine ⟨fun n => {x | kx x = n.1 ∧ Nat.pair (mx x) (Encodable.encode (key x)) = n.2},
    ?_, ?_⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨(_, _), rfl, rfl⟩
  · rintro ⟨i,n⟩ x ⟨rfl,rfl⟩ y ⟨hk,hy⟩ k hxy
    obtain ⟨-, henc⟩ := Nat.pair_eq_pair.1 hy
    have hkey : key y = key x := Encodable.encode_injective henc
    simp only [key, Prod.mk.injEq] at hkey
    obtain ⟨hm, ha, hμ⟩ := hkey
    rw [hm] at ha hμ
    have ha' : ∀ i < mx x, ax y i = ax x i := pref_eq_pref_iff.1 ha
    have hμ' : ∀ i < mx x, μx y i = μx x i := ofFn_eq_ofFn_iff.1 hμ
    obtain ⟨k', hk'⟩ := hmono (mx x) _ (Nat.left_le_pair _ _) x y k hxy
    set m := mx x with hmdef
    let a' : ℕ → Bool := fun i => if i < m then ax x i else false
    let b' : ℕ → Bool := fun i => if i < m then ax x i else true
    let μ' : ℕ → ℕ := fun i => if i < m then μx x i else k'
    have h1 : (a', μ', x) ∈ closure (C (kx x)) :=
      hx x a' μ' (fun i hi => by simp [a', hmdef, hi]) (fun i hi => by simp [μ', hmdef, hi])
    have h2 : (b', μ', y) ∈ closure (C (kx x)) := by
      have := hx y b' μ'
      rw [hm, hk] at this
      exact this (fun i hi => by simp [b', hi, ha' i hi])
        (fun i hi => by simp only [hi, ↓reduceIte, hμ' i hi, μ'])
    have hd : delta a' b' = m :=
      delta_eq_of (fun i hi => by simp [a', b', hi]) (by simp [a', b'])
    refine hDfree (kx x) _ h1 _ h2 ?_
    simp only [sharpGraph, mem_ofPred_eq]
    rw [hd]
    refine ⟨fun h => ?_, by trivial, ?_⟩
    · have := congrFun h m
      simp [a', b'] at this
    · simpa [μ'] using hk'

/-- The covering case of the proof of `OCA#` from `OCA_T`. -/
lemma ocaSharp_cover {X : Type} [TopologicalSpace X] {V : ℕ → ℕ → Set (X × X)}
    (hVo : ∀ j k, IsOpen (V j k))
    (hmono : ∀ m n, m ≤ n → ∀ x y k, (x, y) ∈ V n k → ∃ k', (x, y) ∈ V m k')
    (C : ℕ → Set ((ℕ → Bool) × (ℕ → ℕ) × X)) (hCU : ⋃ n, C n = univ)
    (hCfree : ∀ n, ∀ p ∈ C n, ∀ q ∈ C n, (p, q) ∉ sharpGraph V) :
    ∃ C' : ℕ → Set X, (⋃ n, C' n) = univ ∧
      ∀ n, ∀ x ∈ C' n, ∀ y ∈ C' n, ∀ k, (x, y) ∉ V n k := by
  obtain ⟨A, hA, hf⟩ := ocaSharp_cover_indexed (fun _ => nonempty_interior_of_iUnion_of_closed)
    hVo hmono C hCU hCfree
  refine ⟨fun n => A (Nat.unpair n).swap, eq_univ_of_forall fun x => ?_, ?_⟩
  · obtain ⟨⟨i,m⟩, h⟩ := mem_iUnion.1 (hA ▸ mem_univ x)
    exact mem_iUnion.2 ⟨Nat.pair m i, by simpa only [Nat.unpair_pair, Prod.swap_prod_mk] using h⟩
  · intro n x hx y hy k hxy
    have hn : (Nat.unpair n).1 ≤ n := (Nat.left_le_pair _ _).trans_eq (Nat.pair_unpair n)
    obtain ⟨k', hk'⟩ := hmono _ _ hn x y k hxy
    exact hf _ x hx y hy k' hk'

/-- **`OCA_T` implies `OCA#`** (De Bondt–Farah–Vignati, Theorem 3.3). -/
theorem ocaSharp_of_ocat : OCAT → OCASharp := by
  intro hT X _ hsep hmet V hVo hVs hVi hVd
  have hmono : ∀ m n, m ≤ n → ∀ x y k, (x, y) ∈ V n k → ∃ k', (x, y) ∈ V m k' := by
    intro m n hmn
    induction hmn with
    | refl => exact fun x y k h => ⟨k, h⟩
    | step _ ih =>
      intro x y k h
      obtain ⟨k', hk'⟩ := mem_iUnion.1 (hVd _ (mem_iUnion.2 ⟨k, h⟩))
      exact ih x y k' hk'
  rcases hT ((ℕ → Bool) × (ℕ → ℕ) × X) inferInstance inferInstance (sharpGraph V)
      (isOpen_sharpGraph V hVo) (sharpGraph_symm V hVs) (sharpGraph_irrefl V) with
    ⟨C, hCU, hCfree⟩ | ⟨H, hHunc, hH⟩
  · exact Or.inl (ocaSharp_cover hVo hmono C hCU hCfree)
  · exact Or.inr (ocaSharp_homogeneous hVi H hHunc hH)

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_012

-- Source: OcaTrivial/TreeBasic.lean
section _Consolidated_013

/-!
# The colouring of Veličković's argument for perfect tree-like families

Fix a lifted endomorphism `Φ` of `P(ℕ)/Fin` and a perfect tree-like almost disjoint family `𝒥`.
This file sets up the first half of the proof that all but countably many branches of `𝒥` lie in
`Jsigma Φ`:

* the space `Tree.XJ Φ 𝒥` of tuples `(C, B, f, Φ C, Φ B)` with `C ⊆ B ⊆ 𝒥.branch f`, a subspace of
  a compact metrizable space (so separable and metrizable);
* tree-likeness: two distinct branches meet inside finitely many pieces, determined by a finite
  initial segment of the two sequences (`Tree.branch_inter_subset`);
* the open, symmetric, irreflexive, decreasing colourings `Tree.K0 Φ 𝒥 n`;
* Claim 1: the second alternative of `OCA#` fails for these colourings (`Tree.not_alt2`), so
  `OCA#` yields a cover by countably many `K0`-free pieces with countable dense subsets
  (`Tree.nonempty_coverData`);
* the ideal `Jsigma Φ` is closed under binary unions (`Tree.union_mem_Jsigma`).

The argument is that of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), Lemma 3.4 (Veličković's argument), as used in B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint). Our coding of the
colouring (a finite witness set for the size condition) is a routine choice, not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

/-! ### Tree-likeness -/

/-- Two distinct branches of a perfect tree-like family meet only inside the pieces along the
first sequence up to the length of the common prefix. -/
lemma branch_inter_subset (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    𝒥.branch f ∩ 𝒥.branch g ⊆ ⋃ i ∈ Iic (delta f g), 𝒥.J (pref f i) := by
  rintro k ⟨hf, hg⟩
  simp only [PerfectTL.branch, mem_iUnion] at hf hg
  obtain ⟨i, hi⟩ := hf
  obtain ⟨j, hj⟩ := hg
  have hij : pref f i = pref g j := by
    by_contra h
    exact Set.disjoint_left.1 (𝒥.disjoint h) hi hj
  have hlen : i = j := by simpa only [length_pref] using congrArg List.length hij
  subst hlen
  exact mem_biUnion (mem_Iic.2 (le_delta hfg (pref_eq_pref_iff.1 hij))) hi

/-- Finitely many pieces along a sequence form a finite set. -/
lemma finite_biUnion_J (𝒥 : PerfectTL) (f : ℕ → Bool) (d : ℕ) :
    (⋃ i ∈ Iic d, 𝒥.J (pref f i)).Finite :=
  (finite_Iic d).biUnion fun _ _ => 𝒥.finite _

/-- Distinct branches are almost disjoint. -/
lemma branch_inter_finite (𝒥 : PerfectTL) {f g : ℕ → Bool} (hfg : f ≠ g) :
    (𝒥.branch f ∩ 𝒥.branch g).Finite :=
  (finite_biUnion_J 𝒥 f _).subset (branch_inter_subset 𝒥 hfg)

/-- If `f ≠ g` have common prefix of length `d` and `f` agrees with `f₀` up to `d`, then the two
branches meet inside the pieces along `f₀` up to `d`. -/
lemma branch_inter_subset_of_agree (𝒥 : PerfectTL) {f g f₀ : ℕ → Bool} (hfg : f ≠ g) {d : ℕ}
    (hd : delta f g = d) (hf : ∀ i ∈ Iic d, f i = f₀ i) :
    𝒥.branch f ∩ 𝒥.branch g ⊆ ⋃ i ∈ Iic d, 𝒥.J (pref f₀ i) := by
  intro k hk
  have := branch_inter_subset 𝒥 hfg hk
  rw [hd] at this
  simp only [mem_iUnion, mem_Iic] at this ⊢
  obtain ⟨i, hi, hk⟩ := this
  refine ⟨i, hi, ?_⟩
  have : pref f i = pref f₀ i :=
    pref_eq_pref_iff.2 fun l hl => hf l (mem_Iic.2 (by omega))
  rwa [← this]

/-! ### The space `XJ` -/

/-- The ambient space of tuples `(C, B, f, C', B')`. -/
abbrev Amb : Type := Set ℕ × Set ℕ × (ℕ → Bool) × Set ℕ × Set ℕ

/-- The space of tuples `(C, B, f, Φ C, Φ B)` with `C ⊆ B ⊆ 𝒥.branch f`; the values `Φ C` and
`Φ B` are carried as coordinates, so that the topology sees them. -/
def XJ (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) : Set Amb :=
  {p | p.2.1 ⊆ 𝒥.branch p.2.2.1 ∧ p.1 ⊆ p.2.1 ∧ p.2.2.2.1 = Φ p.1 ∧ p.2.2.2.2 = Φ p.2.1}

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL}

/-- The `C`-coordinate. -/
def pC (x : XJ Φ 𝒥) : Set ℕ := x.val.1

/-- The `B`-coordinate. -/
def pB (x : XJ Φ 𝒥) : Set ℕ := x.val.2.1

/-- The branch coordinate. -/
def pF (x : XJ Φ 𝒥) : ℕ → Bool := x.val.2.2.1

/-- The coordinate `Φ C`. -/
def pC' (x : XJ Φ 𝒥) : Set ℕ := x.val.2.2.2.1

/-- The coordinate `Φ B`. -/
def pB' (x : XJ Φ 𝒥) : Set ℕ := x.val.2.2.2.2

/-- The `B`-coordinate lies in the branch. -/
lemma pB_subset (x : XJ Φ 𝒥) : pB x ⊆ 𝒥.branch (pF x) := x.property.1

/-- The `C`-coordinate lies in the `B`-coordinate. -/
lemma pC_subset_pB (x : XJ Φ 𝒥) : pC x ⊆ pB x := x.property.2.1

/-- The fourth coordinate is `Φ C`. -/
lemma pC'_eq (x : XJ Φ 𝒥) : pC' x = Φ (pC x) := x.property.2.2.1

/-- The fifth coordinate is `Φ B`. -/
lemma pB'_eq (x : XJ Φ 𝒥) : pB' x = Φ (pB x) := x.property.2.2.2

/-- The `C`-coordinate is continuous. -/
lemma continuous_pC : Continuous (pC : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp continuous_subtypeVal

/-- The `B`-coordinate is continuous. -/
lemma continuous_pB : Continuous (pB : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)

/-- The branch coordinate is continuous. -/
lemma continuous_pF : Continuous (pF : XJ Φ 𝒥 → ℕ → Bool) :=
  continuous_fst.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal))

/-- The `Φ C`-coordinate is continuous. -/
lemma continuous_pC' : Continuous (pC' : XJ Φ 𝒥 → Set ℕ) :=
  continuous_fst.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

/-- The `Φ B`-coordinate is continuous. -/
lemma continuous_pB' : Continuous (pB' : XJ Φ 𝒥 → Set ℕ) :=
  continuous_snd.comp
    (continuous_snd.comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

/-- The point `(C, B, f, Φ C, Φ B)` of `XJ`. -/
def mkPt (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) {C B : Set ℕ} {f : ℕ → Bool}
    (hB : B ⊆ 𝒥.branch f) (hC : C ⊆ B) : XJ Φ 𝒥 :=
  ⟨(C, B, f, Φ C, Φ B), hB, hC, rfl, rfl⟩

/-- `XJ` is separable. -/
instance : TopologicalSpace.SeparableSpace (XJ Φ 𝒥) := inferInstance

/-- `XJ` is metrizable. -/
instance : TopologicalSpace.MetrizableSpace (XJ Φ 𝒥) := inferInstance

/-! ### Neighbourhood facts -/

/-- A continuous map into `Set ℕ` is eventually constant on a finite window. -/
lemma eventually_inter_eq {Z : Type*} [TopologicalSpace Z] {g : Z → Set ℕ} (hg : Continuous g)
    {F : Set ℕ} (hF : F.Finite) (z₀ : Z) : ∀ᶠ z in 𝓝 z₀, g z ∩ F = g z₀ ∩ F :=
  hg.continuousAt.preimage_mem_nhds ((isClopen_cyl hF (g z₀)).isOpen.mem_nhds rfl)

/-- A continuous map into `ℕ → Bool` is eventually constant in each coordinate. -/
lemma eventually_apply_eq {Z : Type*} [TopologicalSpace Z] {g : Z → ℕ → Bool}
    (hg : Continuous g) (i : ℕ) (z₀ : Z) : ∀ᶠ z in 𝓝 z₀, g z i = g z₀ i :=
  ((continuous_apply i).comp hg).continuousAt.preimage_mem_nhds
    ((isOpen_discrete {g z₀ i}).mem_nhds rfl)

/-- An intersection inside `F` is the intersection of the traces on `F`. -/
lemma inter_eq_inter_inter {U V F : Set ℕ} (h : U ∩ V ⊆ F) : U ∩ V = (U ∩ F) ∩ (V ∩ F) := by
  ext k
  constructor
  · intro hk
    exact ⟨⟨hk.1, h hk⟩, hk.2, h hk⟩
  · rintro ⟨⟨a, -⟩, b, -⟩
    exact ⟨a, b⟩

/-- Intersections inside `F` depend only on the traces on `F`. -/
lemma inter_eq_of_agree {U V U₀ V₀ F : Set ℕ} (h : U ∩ V ⊆ F) (h₀ : U₀ ∩ V₀ ⊆ F)
    (hU : U ∩ F = U₀ ∩ F) (hV : V ∩ F = V₀ ∩ F) : U ∩ V = U₀ ∩ V₀ := by
  rw [inter_eq_inter_inter h, inter_eq_inter_inter h₀, hU, hV]

/-- Sets with the same trace on `F` have the same points in `F`. -/
lemma mem_iff_of_inter_eq {U U₀ F : Set ℕ} (h : U ∩ F = U₀ ∩ F) {k : ℕ} (hk : k ∈ F) :
    k ∈ U ↔ k ∈ U₀ := by
  constructor
  · intro hU
    have : k ∈ U ∩ F := ⟨hU, hk⟩
    rw [h] at this
    exact this.1
  · intro hU
    have : k ∈ U₀ ∩ F := ⟨hU, hk⟩
    rw [← h] at this
    exact this.1

/-! ### The colourings `K0` -/

/-- The colouring `K0^n`: distinct branch coordinates, `B x ∩ C y = C x ∩ B y`, and more than
`2 n` points in the symmetric difference of `Φ B x ∩ Φ C y` and `Φ C x ∩ Φ B y`. -/
def K0 (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) (n : ℕ) : Set (XJ Φ 𝒥 × XJ Φ 𝒥) :=
  {p | pF p.1 ≠ pF p.2 ∧ pB p.1 ∩ pC p.2 = pC p.1 ∩ pB p.2 ∧
    ∃ S : Finset ℕ, 2 * n < S.card ∧ ↑S ⊆ symmDiff (pB' p.1 ∩ pC' p.2) (pC' p.1 ∩ pB' p.2)}

/-- The colourings are symmetric. -/
lemma K0_symm {n : ℕ} {x y : XJ Φ 𝒥} (h : (x, y) ∈ K0 Φ 𝒥 n) : (y, x) ∈ K0 Φ 𝒥 n := by
  obtain ⟨hf, hBC, S, hS, hSs⟩ := h
  refine ⟨Ne.symm hf, ?_, S, hS, ?_⟩
  · change pB y ∩ pC x = pC y ∩ pB x
    rw [inter_comm (pB y), inter_comm (pC y)]
    exact hBC.symm
  · change ↑S ⊆ symmDiff (pB' y ∩ pC' x) (pC' y ∩ pB' x)
    rw [inter_comm (pB' y), inter_comm (pC' y), symmDiff_comm]
    exact hSs

/-- The colourings are irreflexive. -/
lemma K0_irrefl {n : ℕ} (x : XJ Φ 𝒥) : (x, x) ∉ K0 Φ 𝒥 n := fun h => h.1 rfl

/-- The colourings decrease with the level. -/
lemma K0_antitone (n : ℕ) : K0 Φ 𝒥 (n + 1) ⊆ K0 Φ 𝒥 n := by
  rintro p ⟨hf, hBC, S, hS, hSs⟩
  exact ⟨hf, hBC, S, by omega, hSs⟩

/-- The colourings are open: tree-likeness makes the equation `B x ∩ C y = C x ∩ B y` depend on
finitely many coordinates near any point with distinct branch coordinates. -/
lemma isOpen_K0 (n : ℕ) : IsOpen (K0 Φ 𝒥 n) := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x₀, y₀⟩ ⟨hf₀, hBC₀, S, hS, hSs⟩
  set d := delta (pF x₀) (pF y₀) with hd_def
  set F : Set ℕ := (⋃ i ∈ Iic d, 𝒥.J (pref (pF x₀) i)) ∪ ↑S with hF_def
  have hF : F.Finite := (finite_biUnion_J 𝒥 _ d).union S.finite_toSet
  have hcx := continuous_pF.comp (continuous_fst (X := XJ Φ 𝒥) (Y := XJ Φ 𝒥))
  have hcy := continuous_pF.comp (continuous_snd (X := XJ Φ 𝒥) (Y := XJ Φ 𝒥))
  have h1 : ∀ᶠ p in 𝓝 (x₀, y₀), ∀ i ∈ Iic d, pF p.1 i = pF x₀ i :=
    (eventually_all_finite (finite_Iic d)).2 fun i _ => eventually_apply_eq hcx i (x₀, y₀)
  have h2 : ∀ᶠ p in 𝓝 (x₀, y₀), ∀ i ∈ Iic d, pF p.2 i = pF y₀ i :=
    (eventually_all_finite (finite_Iic d)).2 fun i _ => eventually_apply_eq hcy i (x₀, y₀)
  have e1 := eventually_inter_eq (continuous_pB.comp continuous_fst) hF (x₀, y₀)
  have e2 := eventually_inter_eq (continuous_pC.comp continuous_fst) hF (x₀, y₀)
  have e3 := eventually_inter_eq (continuous_pB.comp continuous_snd) hF (x₀, y₀)
  have e4 := eventually_inter_eq (continuous_pC.comp continuous_snd) hF (x₀, y₀)
  have e5 := eventually_inter_eq (continuous_pB'.comp continuous_fst) hF (x₀, y₀)
  have e6 := eventually_inter_eq (continuous_pC'.comp continuous_fst) hF (x₀, y₀)
  have e7 := eventually_inter_eq (continuous_pB'.comp continuous_snd) hF (x₀, y₀)
  have e8 := eventually_inter_eq (continuous_pC'.comp continuous_snd) hF (x₀, y₀)
  filter_upwards [h1, h2, e1, e2, e3, e4, e5, e6, e7, e8] with p hp1 hp2 hp3 hp4 hp5 hp6 hp7 hp8
    hp9 hp10
  simp only [comp_apply] at hp3 hp4 hp5 hp6 hp7 hp8 hp9 hp10
  obtain ⟨hdne, hdlt⟩ := delta_spec hf₀
  have hdp : pF p.1 d ≠ pF p.2 d := by
    rw [hp1 d (mem_Iic.2 le_rfl), hp2 d (mem_Iic.2 le_rfl)]
    exact hdne
  have hfp : pF p.1 ≠ pF p.2 := fun h => hdp (h ▸ rfl)
  have hdeq : delta (pF p.1) (pF p.2) = d := by
    refine delta_eq_of (fun i hi => ?_) hdp
    rw [hp1 i (mem_Iic.2 hi.le), hp2 i (mem_Iic.2 hi.le)]
    exact hdlt i hi
  have hsubF : ∀ {f g f₀ : ℕ → Bool}, f ≠ g → delta f g = d → (∀ i ∈ Iic d, f i = f₀ i) →
      f₀ = pF x₀ → 𝒥.branch f ∩ 𝒥.branch g ⊆ F := by
    intro f g f₀ hfg hd hf hf₀'
    subst hf₀'
    exact (branch_inter_subset_of_agree 𝒥 hfg hd hf).trans subset_union_left
  have hbr : 𝒥.branch (pF p.1) ∩ 𝒥.branch (pF p.2) ⊆ F := hsubF hfp hdeq hp1 rfl
  have hbr₀ : 𝒥.branch (pF x₀) ∩ 𝒥.branch (pF y₀) ⊆ F :=
    hsubF hf₀ rfl (fun _ _ => rfl) rfl
  have hBC₁ : pB p.1 ∩ pC p.2 ⊆ F :=
    (inter_subset_inter (pB_subset _) ((pC_subset_pB _).trans (pB_subset _))).trans hbr
  have hBC₂ : pC p.1 ∩ pB p.2 ⊆ F :=
    (inter_subset_inter ((pC_subset_pB _).trans (pB_subset _)) (pB_subset _)).trans hbr
  have hBC₁₀ : pB x₀ ∩ pC y₀ ⊆ F :=
    (inter_subset_inter (pB_subset _) ((pC_subset_pB _).trans (pB_subset _))).trans hbr₀
  have hBC₂₀ : pC x₀ ∩ pB y₀ ⊆ F :=
    (inter_subset_inter ((pC_subset_pB _).trans (pB_subset _)) (pB_subset _)).trans hbr₀
  refine ⟨hfp, ?_, S, hS, ?_⟩
  · rw [inter_eq_of_agree hBC₁ hBC₁₀ hp3 hp6, inter_eq_of_agree hBC₂ hBC₂₀ hp4 hp5]
    exact hBC₀
  · intro k hk
    have hkF : k ∈ F := subset_union_right hk
    have := hSs hk
    simp only [mem_symmDiff, mem_inter_iff] at this ⊢
    rw [mem_iff_of_inter_eq hp7 hkF, mem_iff_of_inter_eq hp8 hkF, mem_iff_of_inter_eq hp9 hkF,
      mem_iff_of_inter_eq hp10 hkF]
    exact this

/-! ### Claim 1: the second alternative of `OCA#` fails -/

/-- The set-algebra step of Claim 1. -/
lemma symmDiff_subset_union_symmDiff (U V C₁ C₂ W : Set ℕ) :
    symmDiff (U ∩ C₂) (C₁ ∩ V) ⊆ symmDiff C₁ (W ∩ U) ∪ symmDiff C₂ (W ∩ V) := by
  intro k hk
  by_contra hk'
  simp only [mem_union, mem_symmDiff, mem_inter_iff] at hk hk'
  tauto

/-- **Claim 1.** No uncountable `Z ⊆ 2^ℕ` maps into `XJ` with every pair of distinct points
coloured by `K0` at the level of their common prefix. -/
theorem not_alt2 (hΦ : LiftedHom Φ) {Z : Set (ℕ → Bool)} {g : (ℕ → Bool) → XJ Φ 𝒥}
    (hZ : ¬ Z.Countable) (hK : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (g a, g b) ∈ K0 Φ 𝒥 (delta a b)) :
    False := by
  classical
  set C : Set ℕ := ⋃ z ∈ Z, pC (g z) with hC_def
  have hCB : ∀ z ∈ Z, C ∩ pB (g z) = pC (g z) := by
    intro z hz
    apply Subset.antisymm
    · rintro k ⟨hkC, hkB⟩
      simp only [hC_def, mem_iUnion] at hkC
      obtain ⟨z', hz', hk'⟩ := hkC
      by_cases hzz : z' = z
      · subst hzz
        exact hk'
      · have h := (hK z hz z' hz' (Ne.symm hzz)).2.1
        have hk2 : k ∈ pB (g z) ∩ pC (g z') := ⟨hkB, hk'⟩
        rw [h] at hk2
        exact hk2.1
    · intro k hk
      exact ⟨mem_biUnion hz hk, pC_subset_pB _ hk⟩
  set E : (ℕ → Bool) → Set ℕ := fun z => symmDiff (pC' (g z)) (Φ C ∩ pB' (g z)) with hE_def
  have hE : ∀ z ∈ Z, (E z).Finite := by
    intro z hz
    have h := hΦ.inter C (pB (g z))
    rw [hCB z hz] at h
    simp only [hE_def, pC'_eq, pB'_eq]
    exact h
  obtain ⟨N, hN⟩ : ∃ N, ¬ {z | z ∈ Z ∧ (E z).ncard ≤ N}.Countable := by
    by_contra! h
    apply hZ
    refine (countable_iUnion h).mono ?_
    intro z hz
    exact mem_iUnion.2 ⟨_, hz, le_rfl⟩
  have hinf : {z | z ∈ Z ∧ (E z).ncard ≤ N}.Infinite := fun hfin => hN hfin.countable
  obtain ⟨a, ⟨ha, haN⟩, b, ⟨hb, hbN⟩, hab, heq⟩ :=
    hinf.exists_ne_map_eq_of_mapsTo (f := fun z : ℕ → Bool => fun i : Fin N => z i)
      (mapsTo_univ _ _) finite_univ
  have hNd : N ≤ delta a b := le_delta hab fun i hi => congrFun heq ⟨i, hi⟩
  obtain ⟨-, -, S, hS, hSs⟩ := hK a ha b hb hab
  have hsub : (↑S : Set ℕ) ⊆ E a ∪ E b :=
    hSs.trans (symmDiff_subset_union_symmDiff _ _ _ _ _)
  have hcard : S.card ≤ (E a).ncard + (E b).ncard := by
    rw [← ncard_coe_finset]
    exact (ncard_le_ncard hsub ((hE a ha).union (hE b hb))).trans (ncard_union_le _ _)
  omega

/-! ### The cover given by the first alternative -/

/-- In a second-countable space every subset has a countable subset that is dense in it. -/
lemma exists_countable_dense_in {Y : Type*} [TopologicalSpace Y] [SecondCountableTopology Y]
    (s : Set Y) : ∃ D ⊆ s, D.Countable ∧
      ∀ x ∈ s, ∀ U : Set Y, IsOpen U → x ∈ U → ∃ d ∈ D, d ∈ U := by
  obtain ⟨D', hD'c, hD'd⟩ := TopologicalSpace.exists_countable_dense s
  refine ⟨Subtype.val '' D', fun _ ⟨y, _, hy⟩ => hy ▸ y.property, hD'c.image _, ?_⟩
  intro x hx U hU hxU
  obtain ⟨y, hyD, hyU⟩ :=
    hD'd.exists_mem_open (hU.preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hxU⟩
  exact ⟨y.val, mem_image_of_mem _ hyD, hyU⟩

/-- A sequence of `K0`-free pieces with countable dense subsets. -/
structure FreeData (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) where
  /-- The independent pieces. -/
  C : ℕ → Set (XJ Φ 𝒥)
  /-- Countable dense subsets of the pieces. -/
  D : ℕ → Set (XJ Φ 𝒥)
  free : ∀ n, ∀ x ∈ C n, ∀ y ∈ C n, (x, y) ∉ K0 Φ 𝒥 n
  D_sub : ∀ n, D n ⊆ C n
  D_countable : ∀ n, (D n).Countable
  D_dense : ∀ n, ∀ x ∈ C n, ∀ U : Set (XJ Φ 𝒥), IsOpen U → x ∈ U → ∃ d ∈ D n, d ∈ U

/-- The data supplied by the first alternative of `OCA#` cover all of `XJ`. -/
structure CoverData (Φ : Set ℕ → Set ℕ) (𝒥 : PerfectTL) extends FreeData Φ 𝒥 where
  cover : ∀ x, ∃ n, x ∈ C n

/-- Under `OCA#`, the colourings `K0` give a cover of `XJ` as in `CoverData`. -/
theorem nonempty_coverData (hO : OCASharp) (hΦ : LiftedHom Φ) (𝒥 : PerfectTL) :
    Nonempty (CoverData Φ 𝒥) := by
  rcases hO (XJ Φ 𝒥) inferInstance inferInstance (fun j _ => K0 Φ 𝒥 j)
      (fun j _ => isOpen_K0 j) (fun _ _ _ _ h => K0_symm h) (fun _ _ x => K0_irrefl x)
      (fun j => iUnion_subset fun _ =>
        (K0_antitone j).trans (subset_iUnion (fun _ : ℕ => K0 Φ 𝒥 j) 0)) with
    ⟨C, hC, hfree⟩ | ⟨Z, g, ρ, hZ, -, hK⟩
  · choose D hDsub hDc hDd using fun n => exists_countable_dense_in (C n)
    exact ⟨{ C := C, D := D
             cover := fun x => mem_iUnion.1 (hC ▸ mem_univ x)
             free := fun n x hx y hy => hfree n x hx y hy 0
             D_sub := hDsub, D_countable := hDc, D_dense := hDd }⟩
  · exact (not_alt2 hΦ hZ fun a ha b hb hab => hK a ha b hb hab).elim

/-! ### Binary unions in `Jsigma` -/

/-- `Jsigma Φ` is closed under binary unions. -/
theorem union_mem_Jsigma (hΦ : LiftedHom Φ) {A A' : Set ℕ} (hA : A ∈ Jsigma Φ)
    (hA' : A' ∈ Jsigma Φ) : A ∪ A' ∈ Jsigma Φ := by
  obtain ⟨F, hFc, hF⟩ := hA
  obtain ⟨F', hFc', hF'⟩ := hA'
  refine ⟨fun k X => F k.unpair.1 (X ∩ A) ∪ F' k.unpair.2 (X ∩ A'), fun k => ?_, fun X hX => ?_⟩
  · exact continuous_union.comp (((hFc _).comp (continuous_inter_const A)).prodMk
      ((hFc' _).comp (continuous_inter_const A')))
  · obtain ⟨k, hk⟩ := hF (X ∩ A) inter_subset_right
    obtain ⟨k', hk'⟩ := hF' (X ∩ A') inter_subset_right
    refine ⟨Nat.pair k k', ?_⟩
    simp only [Nat.unpair_pair]
    have hX' : (X ∩ A) ∪ (X ∩ A') = X := by
      rw [← inter_union_distrib_left, inter_eq_left.2 hX]
    have := (hk.union hk').trans (hΦ.union _ _).symm
    rwa [hX'] at this

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_013

-- Source: OcaTrivial/AddData.lean
section _Consolidated_014

/-!
# Stabilising blocks for a continuous approximate homomorphism

For a continuous approximate homomorphism `Ψ : Set ℕ → Set ℕ` we build (`exists_blockData`)
strictly increasing sequences `N i` (input cut points) and `K i` (output cut points), windows
`W i ⊆ [N i, N (i + 1))` and patterns `P i ⊆ W i` such that

* (stabilisation) if `X` follows the pattern `P i` on `W i`, then changing `X` below `N i`
  changes `Ψ X` only below `K i`;
* (continuity) `Ψ X` below `K i` depends only on `X` below `N (i + 1)`.

The consequence used later is `BlockData.agreeOn_window`: if `X` follows the pattern `P i`, then
`Ψ X` on `[K i, K (i + 2))` depends only on `X` on `[N i, N (i + 3))`.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Intervals cut out by a strictly increasing sequence -/

/-- Every point above `a 0` lies in some interval `[a j, a (j + 1))`. -/
lemma exists_mem_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {p : ℕ} (hp : a 0 ≤ p) :
    ∃ j, a j ≤ p ∧ p < a (j + 1) := by
  classical
  have hex : ∃ j, p < a (j + 1) := ⟨p, by have := ha.id_le (p + 1); simp at this; omega⟩
  refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
  rcases h : Nat.find hex with _ | j
  · exact hp
  · have := Nat.find_min hex (show j < Nat.find hex by omega)
    exact not_lt.mp this

/-- The intervals `[a j, a (j + 1))` are pairwise disjoint. -/
lemma eq_of_mem_Ico_of_strictMono {a : ℕ → ℕ} (ha : StrictMono a) {p j j' : ℕ}
    (h : a j ≤ p ∧ p < a (j + 1)) (h' : a j' ≤ p ∧ p < a (j' + 1)) : j = j' := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have := ha.monotone (show j + 1 ≤ j' by omega)
    omega
  · have := ha.monotone (show j' + 1 ≤ j by omega)
    omega

/-! ### Block data -/

/-- Stabilising block data for `Ψ`; see the module docstring. -/
structure BlockData (Ψ : Set ℕ → Set ℕ) where
  /-- Input cut points. -/
  N : ℕ → ℕ
  /-- Output cut points. -/
  K : ℕ → ℕ
  /-- Windows carrying the patterns. -/
  W : ℕ → Set ℕ
  /-- The patterns. -/
  P : ℕ → Set ℕ
  /-- The input cut points increase strictly. -/
  N_mono : StrictMono N
  /-- The output cut points increase strictly. -/
  K_mono : StrictMono K
  /-- The window `W i` lies in `[N i, N (i + 1))`. -/
  W_sub : ∀ i, W i ⊆ Ico (N i) (N (i + 1))
  /-- The pattern `P i` lies in the window `W i`. -/
  P_sub : ∀ i, P i ⊆ W i
  /-- Stabilisation: following the pattern, changes below `N i` matter only below `K i`. -/
  stab : ∀ i X, AgreeOn (W i) X (P i) →
    ∀ w ⊆ Iio (N i), symmDiff (Ψ X) (Ψ ((X \ Iio (N i)) ∪ w)) ⊆ Iio (K i)
  /-- Continuity: `Ψ X` below `K i` depends only on `X` below `N (i + 1)`. -/
  cont : ∀ i X Y, AgreeOn (Iio (N (i + 1))) X Y → AgreeOn (Iio (K i)) (Ψ X) (Ψ Y)

/-- A continuous approximate homomorphism has stabilising block data. -/
theorem exists_blockData {Ψ : Set ℕ → Set ℕ} (hc : Continuous Ψ) (hΨ : ApproxHom Ψ) :
    Nonempty (BlockData Ψ) := by
  classical
  choose n' hn' u hu k hk using exists_stab hc hΨ
  choose c hcont using exists_uniform hc
  set kt : ℕ → ℕ := fun n => (Finset.range (n + 1)).sup k + n with hkt
  have hk_le : ∀ n, k n ≤ kt n := fun n =>
    le_add_right (Finset.le_sup (f := k) (Finset.mem_range.2 (Nat.lt_succ_self n)))
  have hkt_mono : StrictMono kt := by
    refine strictMono_nat_of_lt_succ fun n => ?_
    have : (Finset.range (n + 1)).sup k ≤ (Finset.range (n + 1 + 1)).sup k :=
      Finset.sup_mono (Finset.range_subset_range.2 (Nat.le_succ _))
    simp only [hkt]
    omega
  set f : ℕ → ℕ := fun n => max (n' n) (c (kt n)) with hf
  set N : ℕ → ℕ := fun i => Nat.rec 0 (fun _ m => f m) i with hN
  have hNsucc : ∀ i, N (i + 1) = f (N i) := fun i => rfl
  have hN_mono : StrictMono N := by
    refine strictMono_nat_of_lt_succ fun i => ?_
    rw [hNsucc]
    exact lt_max_of_lt_left (hn' (N i))
  refine ⟨{
    N := N
    K := fun i => kt (N i)
    W := fun i => Ico (N i) (n' (N i))
    P := fun i => u (N i)
    N_mono := hN_mono
    K_mono := hkt_mono.comp hN_mono
    W_sub := fun i => ?_
    P_sub := fun i => hu (N i)
    stab := fun i X hX w hw => ?_
    cont := fun i X Y hXY => ?_ }⟩
  · rw [hNsucc]
    exact Ico_subset_Ico_right (le_max_left _ _)
  · exact (hk (N i) X hX w hw).trans (Iio_subset_Iio (hk_le _))
  · refine hcont _ X Y (hXY.mono (Iio_subset_Iio ?_))
    rw [hNsucc]
    exact le_max_right _ _

namespace BlockData

variable {Ψ : Set ℕ → Set ℕ} (D : BlockData Ψ)

/-- If `X` follows the pattern `P i`, then `Ψ X` on `[K i, K (i + 2))` depends only on `X` on
`[N i, N (i + 3))`. -/
lemma agreeOn_window {i : ℕ} {X Y : Set ℕ} (hX : AgreeOn (D.W i) X (D.P i))
    (hXY : AgreeOn (Ico (D.N i) (D.N (i + 3))) X Y) :
    AgreeOn (Ico (D.K i) (D.K (i + 2))) (Ψ X) (Ψ Y) := by
  set X'' := (X \ Iio (D.N i)) ∪ (Y ∩ Iio (D.N i)) with hX''
  have h1 : AgreeOn (Iio (D.N (i + 2 + 1))) X'' Y := by
    intro p hp
    by_cases hpn : p < D.N i
    · simp only [hX'', mem_union, mem_sdiff, mem_Iio, hpn, not_true_eq_false, and_false,
        mem_inter_iff, and_true, false_or]
    · have hpw : p ∈ Ico (D.N i) (D.N (i + 3)) := ⟨not_lt.mp hpn, hp⟩
      have := hXY p hpw
      simp only [hX'', mem_union, Set.mem_sdiff, mem_Iio, hpn, not_false_eq_true, and_true,
        mem_inter_iff, and_false, or_false]
      exact this
  have h2 := D.cont (i + 2) X'' Y h1
  have h3 := D.stab i X hX (Y ∩ Iio (D.N i)) inter_subset_right
  intro p hp
  have hpX : p ∈ Ψ X ↔ p ∈ Ψ X'' := by
    by_contra hne
    have : p ∈ symmDiff (Ψ X) (Ψ X'') := by
      rw [mem_symmDiff]
      tauto
    exact absurd (h3 this) (not_lt.mpr hp.1)
  exact hpX.trans (h2 p hp.2)

end BlockData

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_014

-- Source: OcaTrivial/UnionH1.lean
section _Consolidated_015

/-!
# From σ-continuous to continuous liftings, part 1: the continuous Lemma A.3′

For a lifted endomorphism `Φ` of `P(ℕ)/Fin` this file proves `UnionH.mem_Jcont_of_sections`,
a continuous form of Lemma A.3 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms
between reduced products*, arXiv:2307.06731 (preprint), Appendix A:

> Let `S` be a nonempty compact metrizable space and `H : P(ℕ) × S → P(ℕ)` continuous. If, for
> relatively comeagre many `a` in a nonempty clopen piece `Cyl A d t` of `P(A)`, comeagre many
> `b ∈ S` satisfy `H (a, b) =* Φ a`, then `Φ` has a continuous lifting on `P(A)`.

In the application `S` is a clopen piece of `P(B)` for some `B` disjoint from `A` and
`H (a, b) = F (a ∪ b) ∩ Φ A` for a continuous `F`. The set `E` of triples `(a, b, b')` with
`H (a, b) =* H (a, b')` is `F_σ`, hence has the Baire property; its sections are comeagre over the
comeagre set of good `a`; by the light Kuratowski–Ulam theorem (one use of the converse
direction, then two uses of the direct one) there is a single `b₀` such that `a ↦ H (a, b₀)`
lifts `Φ` on a relatively comeagre subset of the piece, and the stabilization lemma
`mem_Jcont_of_relComeager` finishes. This replaces the use of Novikov's theorem and the
Jankov–von Neumann uniformization theorem in De Bondt–Farah–Vignati; this continuous route is our
own arrangement of standard arguments, and nothing here is claimed as new.

The file also contains the small tools used by the recursion of `UnionH2` and `UnionH`:
almost equality as eventual agreement, the Baire property of `{z | f z =* g z}` for continuous
`f`, `g`, the splitting `Cyl A d (t ∩ A) × Cyl B d (t ∩ B) ≃ₜ Cyl (A ∪ B) d t` for disjoint `A`,
`B`, restriction of relative comeagreness to smaller pieces, and heredity of `Jsigma`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace Set.Notation

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace UnionH

/-! ### Almost equality as eventual agreement -/

/-- Almost equality is eventual agreement of membership. -/
lemma almostEq_iff_eventually {X Y : Set ℕ} :
    X =* Y ↔ ∃ N, ∀ m, N ≤ m → (m ∈ X ↔ m ∈ Y) := by
  unfold AlmostEq
  rw [Set.finite_iff_bddAbove]
  constructor
  · rintro ⟨N, hN⟩
    refine ⟨N + 1, fun m hm => ?_⟩
    by_contra h
    have hm' : m ∈ symmDiff X Y := by
      simp only [Set.mem_symmDiff]
      tauto
    have := hN hm'
    omega
  · rintro ⟨N, hN⟩
    refine ⟨N, fun m hm => ?_⟩
    by_contra h
    simp only [Set.mem_symmDiff] at hm
    have := hN m (not_le.1 h).le
    tauto

/-- Failure of almost equality: disagreement beyond every bound. -/
lemma not_almostEq_iff {X Y : Set ℕ} :
    ¬ X =* Y ↔ ∀ k, ∃ m, k ≤ m ∧ m ∈ symmDiff X Y := by
  rw [almostEq_iff_eventually]
  push Not
  refine forall_congr' fun k => exists_congr fun m => and_congr_right fun _ => ?_
  simp only [Set.mem_symmDiff]
  tauto

/-- Membership of a fixed point in the symmetric difference with a fixed set is clopen. -/
lemma isClopen_mem_symmDiff (c : Set ℕ) (m : ℕ) : IsClopen {S : Set ℕ | m ∈ symmDiff S c} := by
  by_cases hm : m ∈ c
  · convert (isClopen_mem m).compl using 1
    ext S
    simp only [mem_symmDiff, hm, not_true_eq_false, and_false, true_and, false_or, mem_ofPred_eq,
        mem_compl_iff]
  · convert isClopen_mem m using 1
    ext S
    simp only [mem_symmDiff, hm, not_false_eq_true, and_true, false_and, or_false, mem_ofPred_eq]

/-- For continuous `f`, `g`, agreement of `f z` and `g z` at a fixed point is clopen in `z`. -/
lemma isClopen_agree {Z : Type*} [TopologicalSpace Z] {f g : Z → Set ℕ} (hf : Continuous f)
    (hg : Continuous g) (m : ℕ) : IsClopen {z | (m ∈ f z ↔ m ∈ g z)} := by
  have h1 := isClopen_preimage_mem hf m
  have h2 := isClopen_preimage_mem hg m
  convert (h1.inter h2).union (h1.compl.inter h2.compl) using 1
  ext z
  simp only [mem_ofPred_eq, mem_union, mem_inter_iff, mem_compl_iff]
  tauto

/-- For continuous `f`, `g`, the set where `f z =* g z` has the Baire property (it is `F_σ`). -/
lemma baireMeasurableSet_almostEq {Z : Type*} [TopologicalSpace Z] {f g : Z → Set ℕ}
    (hf : Continuous f) (hg : Continuous g) : BaireMeasurableSet {z | f z =* g z} := by
  have h : {z | f z =* g z} = ⋃ N : ℕ, ⋂ m : ℕ, {z | N ≤ m → (m ∈ f z ↔ m ∈ g z)} := by
    ext z
    simp only [almostEq_iff_eventually, mem_ofPred_eq, mem_iUnion, mem_iInter]
  rw [h]
  refine BaireMeasurableSet.iUnion fun N => BaireMeasurableSet.iInter fun m => ?_
  by_cases hNm : N ≤ m
  · simp only [hNm, true_implies]
    exact (isClopen_agree hf hg m).isOpen.baireMeasurableSet
  · simp only [hNm, false_implies, ofPred_true]
    exact isOpen_univ.baireMeasurableSet

/-- For continuous `G` and a fixed set `c`, disagreement of `G y` and `c` beyond `k` is open. -/
lemma isOpen_disagree_beyond {G : Set ℕ → Set ℕ} (hG : Continuous G) (c : Set ℕ) (k : ℕ) :
    IsOpen {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (G y) c} := by
  have : {y | ∃ m, k ≤ m ∧ m ∈ symmDiff (G y) c} =
      ⋃ m, ⋃ (_ : k ≤ m), G ⁻¹' {S | m ∈ symmDiff S c} := by
    ext y
    simp only [mem_ofPred_eq, preimage_ofPred_eq, mem_iUnion, exists_prop]
  rw [this]
  exact isOpen_iUnion fun m => isOpen_iUnion fun _ =>
    (isClopen_mem_symmDiff c m).isOpen.preimage hG

/-! ### Splitting a piece along a disjoint union -/

/-- The union of members of the two halves of a split piece lies in the piece. -/
lemma union_mem_Cyl {A B d t a z : Set ℕ} (ht : t ∩ d ⊆ A ∪ B) (ha : a ∈ Cyl A d (t ∩ A))
    (hz : z ∈ Cyl B d (t ∩ B)) : a ∪ z ∈ Cyl (A ∪ B) d t := by
  obtain ⟨haA, had⟩ := ha
  obtain ⟨hzB, hzd⟩ := hz
  refine ⟨union_subset_union haA hzB, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 had m
  have h2 := Set.ext_iff.1 hzd m
  have h3 := @ht m
  have h4 := @haA m
  have h5 := @hzB m
  simp only [mem_inter_iff, mem_union] at h1 h2 h3 h4 h5 ⊢
  tauto

/-- The trace on `A` of a member of `Cyl (A ∪ B) d t` lies in `Cyl A d (t ∩ A)`. -/
lemma inter_mem_Cyl_left {A B d t z : Set ℕ} (hz : z ∈ Cyl (A ∪ B) d t) :
    z ∩ A ∈ Cyl A d (t ∩ A) := by
  refine ⟨inter_subset_right, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 hz.2 m
  simp only [mem_inter_iff] at h1 ⊢
  tauto

/-- The trace on `B` of a member of `Cyl (A ∪ B) d t` lies in `Cyl B d (t ∩ B)`. -/
lemma inter_mem_Cyl_right {A B d t z : Set ℕ} (hz : z ∈ Cyl (A ∪ B) d t) :
    z ∩ B ∈ Cyl B d (t ∩ B) := by
  refine ⟨inter_subset_right, ?_⟩
  ext m
  have h1 := Set.ext_iff.1 hz.2 m
  simp only [mem_inter_iff] at h1 ⊢
  tauto

/-- For disjoint `A` and `B`, the piece `Cyl (A ∪ B) d t` is the product of its traces
`Cyl A d (t ∩ A)` and `Cyl B d (t ∩ B)`, via `(a, b) ↦ a ∪ b`. -/
def unionHomeo {A B d t : Set ℕ} (hAB : Disjoint A B) (ht : t ∩ d ⊆ A ∪ B) :
    Cyl A d (t ∩ A) × Cyl B d (t ∩ B) ≃ₜ Cyl (A ∪ B) d t where
  toFun p := ⟨p.1.val ∪ p.2.val, union_mem_Cyl ht p.1.property p.2.property⟩
  invFun z := (⟨z.val ∩ A, inter_mem_Cyl_left z.property⟩,
    ⟨z.val ∩ B, inter_mem_Cyl_right z.property⟩)
  left_inv p := by
    obtain ⟨⟨a, haA, -⟩, ⟨z, hzB, -⟩⟩ := p
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_) <;> ext m <;>
    · have h4 := @haA m
      have h5 := @hzB m
      have h6 : m ∈ A → m ∉ B := fun h => Set.disjoint_left.1 hAB h
      simp only [mem_inter_iff, mem_union] at h4 h5 h6 ⊢
      tauto
  right_inv z := by
    obtain ⟨z, hzAB, -⟩ := z
    refine Subtype.ext ?_
    ext m
    have h4 := @hzAB m
    simp only [mem_inter_iff, mem_union] at h4 ⊢
    tauto
  continuous_toFun := (continuous_union.comp
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  continuous_invFun :=
    (((continuous_inter_const A).comp continuous_subtypeVal).subtype_mk _).prodMk
      (((continuous_inter_const B).comp continuous_subtypeVal).subtype_mk _)

/-- The splitting homeomorphism takes a pair to its union. -/
@[simp] lemma unionHomeo_apply_val {A B d t : Set ℕ} (hAB : Disjoint A B) (ht : t ∩ d ⊆ A ∪ B)
    (p : Cyl A d (t ∩ A) × Cyl B d (t ∩ B)) : (unionHomeo hAB ht p).val = p.1.val ∪ p.2.val :=
  rfl

/-! ### Relative comeagreness in pieces -/

/-- Relative comeagreness passes to smaller pieces with a finite window. -/
lemma relComeager_of_subset {C d t d' t' : Set ℕ} (hd' : d'.Finite)
    (hsub : Cyl C d' t' ⊆ Cyl C d t) {T : Set (Set ℕ)} (hT : RelComeager (Cyl C d t) T) :
    RelComeager (Cyl C d' t') T := by
  have hopen : IsOpen (Cyl C d t ↓∩ Cyl C d' t') := by
    have : Cyl C d t ↓∩ Cyl C d' t' = Subtype.val ⁻¹' cyl d' t' := by
      ext x
      exact ⟨fun h => h.2, fun h => ⟨x.property.1, h⟩⟩
    rw [this]
    exact (isClopen_cyl hd' _).isOpen.preimage continuous_subtypeVal
  have hemb := Topology.IsOpenEmbedding.inclusion hsub hopen
  exact tendsto_residual_of_isOpenMap hemb.continuous hemb.isOpenMap hT

/-- A relatively comeagre subset of a nonempty piece meets it. -/
lemma exists_mem_of_relComeager {C d t : Set ℕ} (hne : (Cyl C d t).Nonempty)
    {T : Set (Set ℕ)} (hT : RelComeager (Cyl C d t) T) : ∃ x ∈ Cyl C d t, x ∈ T := by
  have : Nonempty (Cyl C d t) := hne.to_subtype
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hT).nonempty
  exact ⟨x.val, x.property, hx⟩

/-- `Jsigma Φ` is hereditary. -/
lemma Jsigma_mono {Φ : Set ℕ → Set ℕ} {X Y : Set ℕ} (h : Y ⊆ X) (hX : X ∈ Jsigma Φ) :
    Y ∈ Jsigma Φ := by
  obtain ⟨F, hF, hc⟩ := hX
  exact ⟨F, hF, fun B hB => hc B (hB.trans h)⟩

/-! ### Lemma A.3′ -/

/-- **Lemma A.3′ (continuous form).** Let `S` be a nonempty compact Hausdorff second-countable
space and `H : Set ℕ × S → Set ℕ` continuous. If relatively comeagre many `a` in a nonempty piece
`Cyl A d t` (with `d` finite) have comeagre many `b ∈ S` with `H (a, b) =* Φ a`, then `Φ` has a
continuous lifting on `P(A)`. -/
theorem mem_Jcont_of_sections {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {A d t : Set ℕ}
    (hd : d.Finite) (htA : t ∩ d ⊆ A) {S : Type*} [TopologicalSpace S] [CompactSpace S]
    [T2Space S] [SecondCountableTopology S] [Nonempty S] {H : Set ℕ × S → Set ℕ}
    (hH : Continuous H)
    (hT : RelComeager (Cyl A d t) {a | {b : S | H (a, b) =* Φ a} ∈ residual S}) :
    A ∈ Jcont Φ := by
  let E : Set (Cyl A d t × (S × S)) := {p | H (p.1.val, p.2.1) =* H (p.1.val, p.2.2)}
  have hE : BaireMeasurableSet E := baireMeasurableSet_almostEq
    (hH.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_fst.comp continuous_snd)))
    (hH.comp ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_snd.comp continuous_snd)))
  have hsec : {x : Cyl A d t | {q : S × S | (x, q) ∈ E} ∈ residual (S × S)} ∈
      residual (Cyl A d t) := by
    filter_upwards [hT] with x hx
    refine mem_of_superset (prod_mem_residual hx hx) ?_
    rintro ⟨b, b'⟩ ⟨h1, h2⟩
    exact h1.trans h2.symm
  have hEres : E ∈ residual (Cyl A d t × (S × S)) := mem_residual_of_sections hE hsec
  have hE' : (Homeomorph.prodAssoc (Cyl A d t) S S) ⁻¹' E ∈ residual ((Cyl A d t × S) × S) :=
    preimage_mem_residual_homeomorph _ hEres
  have hR := residual_sections_of_mem_residual hE'
  have hR' := residual_sections_of_mem_residual' hR
  obtain ⟨b0, hb0⟩ := (dense_of_mem_residual hR').nonempty
  refine mem_Jcont_of_relComeager hΦ hd htA (G := fun a => H (a, b0))
    (hH.comp (continuous_id.prodMk continuous_const)) ?_
  unfold RelComeager
  filter_upwards [hT, hb0] with x hx1 hx2
  obtain ⟨b', hb'1, hb'2⟩ := (dense_of_mem_residual (inter_mem hx1 hx2)).nonempty
  exact (hb'2 : H (x.val, b0) =* H (x.val, b')).trans hb'1

end UnionH

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_015

-- Source: OcaTrivial/Selector.lean
section _Consolidated_016

/-!
# The selector dichotomy under `OCA#`

We prove `selector_dichotomy`: under `OCA#`, every family `F` of pairs `(g, A)` with
`g : ℕ → P(ℕ)` and `A ⊆ ℕ` either is covered by countably many pieces inside each of which the
sets `diffSet p q` have uniformly bounded size, or contains an uncountable subfamily, indexed by
`Z ⊆ 2^ℕ`, together with a perfect tree-like almost disjoint family `𝒥` such that `diffSet`
of any two distinct members meets every branch of `𝒥`.

This is Proposition 3.7 of B. De Bondt, I. Farah, A. Vignati, *Trivial isomorphisms between
reduced products*, arXiv:2307.06731 (preprint), in our coding. We apply `OCA#` to `F` with the
colouring `selV` of `SelectorCode`. The first alternative of `OCA#` gives the cover. From the
second we get, for each meet `s` of two distinct elements of `Z`, a set `A s` of `selN |s|`
points lying in `diffSet` of every pair with meet `s`. DFV pass to a tree-like family through
their Lemma 3.8; we instead choose greedily pairwise disjoint `B s ⊆ A s` of size `2 ^ |s|`
(`exists_disjoint_subsets_tree`), list `B s` as `k s t` for the strings `t` of length `|s|`, and
let the piece of `𝒥` at `t` be `{k s t : s a meet, |s| = |t|}`. Every branch meets every `B s`,
and it is infinite because the set of meets is infinite (an infinite `Z` cannot have only
finitely many meets) and the `B s` are pairwise disjoint. The constants, the greedy choice and
this way of building `𝒥` are our own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-- An infinite `Z ⊆ 2^ℕ` has infinitely many meets `pref a (delta a b)`. -/
lemma infinite_meets {Z : Set (ℕ → Bool)} (hZ : Z.Infinite) :
    {s | ∃ a ∈ Z, ∃ b ∈ Z, a ≠ b ∧ s = pref a (delta a b)}.Infinite := by
  intro hfin
  obtain ⟨L, hL⟩ := (hfin.image List.length).bddAbove
  obtain ⟨a, ha, b, hb, hab, heq⟩ := hZ.exists_ne_map_eq_of_mapsTo
    (f := fun a => pref a (L + 1)) (t := {l | l.length = L + 1})
    (fun a _ => length_pref a (L + 1)) (List.finite_length_eq Bool (L + 1))
  have h1 : L + 1 ≤ delta a b := le_delta hab (pref_eq_pref_iff.1 heq)
  have h2 : (pref a (delta a b)).length ≤ L := hL ⟨_, ⟨a, ha, b, hb, hab, rfl⟩, rfl⟩
  rw [length_pref] at h2
  omega

/-- The second alternative of `OCA#` for the selector colouring yields a perfect tree-like
family whose branches meet all the sets `diffSet`. -/
lemma selector_tree {F : Set ((ℕ → Set ℕ) × Set ℕ)} {Z : Set (ℕ → Bool)}
    (f : (ℕ → Bool) → F) (ρ : List Bool → ℕ) (hZ : ¬ Z.Countable)
    (hV : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b → (f a, f b) ∈ selV F (delta a b) (ρ (pref a (delta a b)))) :
    ∃ 𝒥 : PerfectTL, ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ∀ h : ℕ → Bool,
      (diffSet (f x).val (f y).val ∩ 𝒥.branch h).Nonempty := by
  classical
  set M : Set (List Bool) := {s | ∃ a ∈ Z, ∃ b ∈ Z, a ≠ b ∧ s = pref a (delta a b)} with hMdef
  let A : List Bool → Finset ℕ := fun s => ((selList (ρ s)).map Prod.fst).toFinset
  have hAZ : ∀ a ∈ Z, ∀ b ∈ Z, a ≠ b →
      (↑(A (pref a (delta a b))) : Set ℕ) ⊆ diffSet (f a).val (f b).val ∧
        (A (pref a (delta a b))).card = selN (delta a b) :=
    fun a ha b hb hab => selV_finset F (hV a ha b hb hab)
  have hAcard : ∀ s ∈ M, (A s).card = selN s.length := by
    rintro s ⟨a, ha, b, hb, hab, rfl⟩
    rw [length_pref]
    exact (hAZ a ha b hb hab).2
  obtain ⟨B, hBA, hBc, hBd⟩ := exists_disjoint_subsets_tree M A (fun s hs => by
    rw [hAcard s hs]
    unfold selN
    omega)
  -- enumerate `B s` by the strings of length `|s|`
  let k : List Bool → List Bool → ℕ := fun s t =>
    if h : (B s).card = 2 ^ s.length ∧ t.length = s.length then
      (B s).orderEmbOfFin h.1 ⟨idx t - 2 ^ t.length, by
        have h1 := idx_lt t
        have h2 := two_pow_le_idx t
        rw [pow_succ, h.2] at h1
        rw [h.2] at h2 ⊢
        omega⟩
    else 0
  have hk_mem : ∀ s ∈ M, ∀ t : List Bool, t.length = s.length → k s t ∈ B s := by
    intro s hs t ht
    have h : (B s).card = 2 ^ s.length ∧ t.length = s.length := ⟨hBc s hs, ht⟩
    simp only [k, dite_eq_left_of_eq_true (eq_true h)]
    exact Finset.orderEmbOfFin_mem _ _ _
  have hk_inj : ∀ s ∈ M, ∀ t t' : List Bool, t.length = s.length → t'.length = s.length →
      k s t = k s t' → t = t' := by
    intro s hs t t' ht ht' hkk
    have h : (B s).card = 2 ^ s.length ∧ t.length = s.length := ⟨hBc s hs, ht⟩
    have h' : (B s).card = 2 ^ s.length ∧ t'.length = s.length := ⟨hBc s hs, ht'⟩
    simp only [k, dite_eq_left_of_eq_true (eq_true h), dite_eq_left_of_eq_true (eq_true h')]
      at hkk
    have hfin := Fin.mk.inj_iff.1 (((B s).orderEmbOfFin h.1).injective hkk)
    have h1 := two_pow_le_idx t
    have h2 := two_pow_le_idx t'
    rw [ht] at h1 hfin
    rw [ht'] at h2 hfin
    exact idx_injective (by omega)
  -- two meets whose `B`-sets share a point coincide
  have hB_eq : ∀ s s' : List Bool, ∀ m, m ∈ B s → m ∈ B s' → s = s' := by
    intro s s' m hm hm'
    by_contra hne
    exact Finset.disjoint_left.1 (hBd hne) hm hm'
  let J : List Bool → Set ℕ := fun t => {m | ∃ s ∈ M, s.length = t.length ∧ k s t = m}
  have hJfin : ∀ t, (J t).Finite := by
    intro t
    refine ((List.finite_length_eq Bool t.length).image fun s => k s t).subset ?_
    rintro m ⟨s, -, hs, rfl⟩
    exact ⟨s, hs, rfl⟩
  have hJdisj : Pairwise (Disjoint on J) := by
    intro t t' htt'
    refine Set.disjoint_left.2 ?_
    rintro m ⟨s, hs, hst, rfl⟩ ⟨s', hs', hst', hm⟩
    have hss' : s' = s := hB_eq s' s _ (hm ▸ hk_mem s' hs' t' hst'.symm) (hk_mem s hs t hst.symm)
    subst hss'
    exact htt' (hk_inj s' hs t t' hst.symm hst'.symm hm.symm)
  have hMinf : M.Infinite := infinite_meets fun h => hZ h.countable
  have hbranch : ∀ h : ℕ → Bool, ∀ s ∈ M, k s (pref h s.length) ∈ ⋃ n, J (pref h n) := by
    intro h s hs
    exact mem_iUnion.2 ⟨s.length, s, hs, (length_pref h _).symm, rfl⟩
  refine ⟨⟨J, hJfin, hJdisj, fun h => ?_⟩, ?_⟩
  · refine Set.Infinite.mono ?_ (hMinf.image (f := fun s => k s (pref h s.length)) ?_)
    · rintro m ⟨s, hs, rfl⟩
      exact hbranch h s hs
    · intro s hs s' hs' hss'
      have e : k s (pref h s.length) = k s' (pref h s'.length) := hss'
      refine hB_eq s s' _ (hk_mem s hs _ (length_pref h _)) ?_
      rw [e]
      exact hk_mem s' hs' _ (length_pref h _)
  · intro x hx y hy hxy h
    have hs : pref x (delta x y) ∈ M := ⟨x, hx, y, hy, hxy, rfl⟩
    refine ⟨k (pref x (delta x y)) (pref h (pref x (delta x y)).length), ?_, ?_⟩
    · exact (hAZ x hx y hy hxy).1 (Finset.mem_coe.2 (hBA _ (hk_mem _ hs _ (length_pref h _))))
    · exact hbranch h _ hs

/-- **Selector dichotomy** (De Bondt–Farah–Vignati, Proposition 3.7, in our coding). Under
`OCA#`, a family `F` of pairs `(g, A)` is either covered by countably many pieces on which the
sets `diffSet p q` have bounded size, or has an uncountable subfamily indexed by `Z ⊆ 2^ℕ` and
a perfect tree-like family `𝒥` such that the `diffSet` of any two distinct members meets every
branch of `𝒥`. -/
theorem selector_dichotomy (hO : OCASharp) (F : Set ((ℕ → Set ℕ) × Set ℕ)) :
    (∃ C : ℕ → Set ((ℕ → Set ℕ) × Set ℕ), F ⊆ ⋃ n, C n ∧ ∀ n, ∃ N : ℕ, ∀ p ∈ C n, ∀ q ∈ C n,
      ∀ S : Finset ℕ, (↑S : Set ℕ) ⊆ diffSet p q → S.card ≤ N) ∨
    (∃ (Z : Set (ℕ → Bool)) (f : (ℕ → Bool) → (ℕ → Set ℕ) × Set ℕ) (𝒥 : PerfectTL),
      ¬ Z.Countable ∧ (∀ z ∈ Z, f z ∈ F) ∧ ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ∀ h : ℕ → Bool,
        (diffSet (f x) (f y) ∩ 𝒥.branch h).Nonempty) := by
  rcases hO F inferInstance inferInstance (selV F) (isOpen_selV F) (selV_symm F)
      (selV_irrefl F) (selV_antitone F) with ⟨C, hCU, hCfree⟩ | ⟨Z, f, ρ, hZ, -, hV⟩
  · refine Or.inl ⟨fun n => Subtype.val '' C n, fun p hp => ?_, fun n => ⟨selN n - 1, ?_⟩⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hCU ▸ mem_univ (⟨p, hp⟩ : F))
      exact mem_iUnion.2 ⟨n, ⟨p, hp⟩, hn, rfl⟩
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ S hS
      by_contra hc
      obtain ⟨k, hk⟩ := (exists_selV_iff F (n := n)).2 ⟨S, hS, by omega⟩
      exact hCfree n p hp q hq k hk
  · obtain ⟨𝒥, h𝒥⟩ := selector_tree f ρ hZ hV
    exact Or.inr ⟨Z, fun z => (f z).val, 𝒥, hZ, fun z _ => (f z).property, h𝒥⟩

end TopologyByExample.OpenProblems.Solutions.OcaTrivial

end
end _Consolidated_016
