/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib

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

lemma chi_eq_true {S : Set ℕ} {n : ℕ} : chi S n = true ↔ n ∈ S := by simp [chi]

/-- The Cantor topology on `Set ℕ`, induced by characteristic functions. -/
scoped instance instTopologicalSpace : TopologicalSpace (Set ℕ) :=
  TopologicalSpace.induced chi inferInstance

/-- Characteristic functions as an equivalence. -/
def equivBool : Set ℕ ≃ (ℕ → Bool) where
  toFun := chi
  invFun f := {n | f n = true}
  left_inv S := by ext n; simp [chi]
  right_inv f := by funext n; simp [chi]

lemma isInducing_chi : Topology.IsInducing chi := ⟨rfl⟩

/-- Characteristic functions as a homeomorphism `Set ℕ ≃ₜ (ℕ → Bool)`. -/
def toBool : Set ℕ ≃ₜ (ℕ → Bool) where
  toEquiv := equivBool
  continuous_toFun := isInducing_chi.continuous
  continuous_invFun := by
    rw [isInducing_chi.continuous_iff]
    have : chi ∘ equivBool.symm = id := funext equivBool.right_inv
    simpa [this] using continuous_id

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
    ext S; simp [chi_eq_true]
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
    ext x; simp [chi]
  · convert (h n).isOpen using 1
    ext x; simp [chi]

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
      simpa [hn] using this
    · intro h
      ext n
      by_cases hn : n ∈ d <;> simp [hn, h n]
  rw [this]
  refine isClopen_biInter_finset fun n _ => ?_
  by_cases hnt : n ∈ t
  · simpa [hnt] using isClopen_mem n
  · simp only [hnt, iff_false]
    exact (isClopen_mem n).compl

end PN

open PN

/-! ### Almost equality -/

/-- `X =* Y`: the symmetric difference of `X` and `Y` is finite. -/
def AlmostEq (X Y : Set ℕ) : Prop := (symmDiff X Y).Finite

@[inherit_doc] scoped infix:50 " =* " => AlmostEq

lemma AlmostEq.refl (X : Set ℕ) : X =* X := by simp [AlmostEq]

lemma AlmostEq.symm {X Y : Set ℕ} (h : X =* Y) : Y =* X := by
  simpa [AlmostEq, symmDiff_comm] using h

lemma AlmostEq.trans {X Y Z : Set ℕ} (h₁ : X =* Y) (h₂ : Y =* Z) : X =* Z :=
  (Set.Finite.union h₁ h₂).subset (symmDiff_triangle X Y Z)

lemma almostEq_iff {X Y : Set ℕ} : X =* Y ↔ (X \ Y).Finite ∧ (Y \ X).Finite := by
  simp [AlmostEq, symmDiff_def, finite_union]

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
