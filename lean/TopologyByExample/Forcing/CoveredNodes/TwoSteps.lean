/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Runs
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.CoveredNodes.Decision
import TopologyByExample.Forcing.CoveredNodes.Delta
import Mathlib.Data.Set.Finite.Lattice

/-!
# Killing a tree with centred subfamilies kept

Fix a class of extensions of a countable transitive model `M` with the same `ω₁`. A poset of `M` has
the property `HasCentred` if each uncountable family of its conditions has, in some extension of the
class, an uncountable subfamily whose finite subsets have lower bounds in the poset. Such a poset
has no uncountable antichain, but it may add dominating reals.

Suppose that in the extensions of the class the elements of a tree order which has no uncountable
chain on a given set can be thinned to elements which are pairwise incomparable, for uncountable
families of finite sets and after passing to a further extension of the class. Let `P` have the
property `HasCentred`, and let a tree order on `ω₁` be given by a name. Then one of two posets has
the same property: the iteration of `P` with the tree, or the iteration of `P` with the finite
specialising functions on a set `{s i | f i ∈ G}` of nodes, where `f` and `s` are families of
conditions and of nodes. The nodes are given by an uncountable family of pairs `(f i, s i)` which
has no uncountable subfamily with lower bounds for finite subsets.

* `HasCentred`: uncountable families have centred uncountable subfamilies in some extension.
* `IsThinning`: the assumption on the class of extensions.
* `IsTreeName`: the conditions which decide a tree order on `ω₁`.
* `IsTreeName.branch_or_special`: one of the two iterations has the property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

/-- Each uncountable family of conditions has, in a model of the class `Nice`, an uncountable
subfamily whose finite subsets have lower bounds. -/
@[expose] def HasCentred (M : CTM.{u}) (Nice : CTM.{u} → Prop) (P : ForcingPoset M.carrier) :
    Prop :=
  ∀ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P f → ∀ I ∈ M.carrier,
    I ⊆ aleph1In M.carrier → IsCofinalAleph1In M.carrier I → ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ I ∧
      IsCofinalAleph1In N.carrier J ∧ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
        ∃ p ∈ P.P, ∀ i ∈ F, P.Le p (apply f i)

/-- The relation `R` on `ω₁` refines the order of the ordinals, and the predecessors of each element
form a chain. -/
structure IsTreeOrder (N : Set ZFSet.{u}) [TransitiveModel N] (R : ZFSet.{u}) : Prop where
  /-- The relation refines the order of the ordinals. -/
  lt : ∀ x y, ZFSet.pair x y ∈ R → x ∈ y ∧ y ∈ aleph1In N
  /-- The relation is transitive. -/
  trans : ∀ x y z, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R
  /-- Predecessors of the same element are comparable. -/
  pred : ∀ x y z, ZFSet.pair x z ∈ R → ZFSet.pair y z ∈ R → x ∈ y → ZFSet.pair x y ∈ R

/-- The class `Nice` consists of extensions of `M` with the same `ω₁`. If a tree order in a model of
the class has no uncountable chain in the union of an uncountable family of finite sets, then in a
larger model of the class there is an uncountable subfamily such that elements which belong to only
one of two members are incomparable with the elements which belong only to the other. The family is
given by a set `ρ` of pairs `(k, x)`. -/
structure IsThinning (M : CTM.{u}) (Nice : CTM.{u} → Prop) : Prop where
  /-- The models of the class are extensions. -/
  subset : ∀ N, Nice N → M.carrier ⊆ N.carrier
  /-- The first uncountable ordinal is the same. -/
  aleph1 : ∀ N, Nice N → aleph1In N.carrier = aleph1In M.carrier
  /-- Uncountable families of finite sets can be thinned. -/
  thin : ∀ N, Nice N → ∀ R ∈ N.carrier, IsTreeOrder N.carrier R → ∀ ρ ∈ N.carrier,
    ρ ⊆ ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) → ∀ K ∈ N.carrier,
      K ⊆ aleph1In N.carrier → IsCofinalAleph1In N.carrier K →
      (∀ k ∈ K, {x | ZFSet.pair k x ∈ ρ}.Finite) →
      (∀ C ∈ N.carrier, C ⊆ aleph1In N.carrier → (∀ x ∈ C, ∃ k ∈ K, ZFSet.pair k x ∈ ρ) →
        (∀ x ∈ C, ∀ y ∈ C, x ∈ y → ZFSet.pair x y ∈ R) → ¬ IsCofinalAleph1In N.carrier C) →
      ∃ N', Nice N' ∧ N.carrier ⊆ N'.carrier ∧ ∃ J ∈ N'.carrier, J ⊆ K ∧
        IsCofinalAleph1In N'.carrier J ∧ ∀ k ∈ J, ∀ l ∈ J, ∀ x y, ZFSet.pair k x ∈ ρ →
          ZFSet.pair l y ∈ ρ → ZFSet.pair l x ∉ ρ → ZFSet.pair k y ∉ ρ → ZFSet.pair x y ∉ R

/-- The sets `A` and `B` of pairs `(p, (x, y))` describe a name of a tree order on `ω₁` which
refines the order of the ordinals: `A` says that `p` forces `x` to be below `y`, and `B` says for
`x ∈ y` that `p` forces `x` and `y` to be incomparable. -/
structure IsTreeName (M : CTM.{u}) (P : ForcingPoset M.carrier) (A B : ZFSet.{u}) : Prop where
  /-- The first set belongs to the model. -/
  below_mem : A ∈ M.carrier
  /-- The second set belongs to the model. -/
  apart_mem : B ∈ M.carrier
  /-- Stronger conditions force the same relations. -/
  below_mono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ A → ZFSet.pair q z ∈ A
  /-- Stronger conditions force the same elements to be incomparable. -/
  apart_mono : ∀ p q z, P.Le q p → ZFSet.pair p z ∈ B → ZFSet.pair q z ∈ B
  /-- The conditions which decide the relation of two ordinals are dense. -/
  decide : ∀ p ∈ P.P, ∀ y ∈ aleph1In M.carrier, ∀ x ∈ y, ∃ q ∈ P.P, P.Le q p ∧
    (ZFSet.pair q (ZFSet.pair x y) ∈ A ∨ ZFSet.pair q (ZFSet.pair x y) ∈ B)
  /-- The order is transitive. -/
  trans : ∀ p x y z, ZFSet.pair p (ZFSet.pair x y) ∈ A → ZFSet.pair p (ZFSet.pair y z) ∈ A →
    ZFSet.pair p (ZFSet.pair x z) ∉ B
  /-- Predecessors of the same element are comparable. -/
  pred : ∀ p x y z, ZFSet.pair p (ZFSet.pair x z) ∈ A → ZFSet.pair p (ZFSet.pair y z) ∈ A →
    x ∈ y → ZFSet.pair p (ZFSet.pair x y) ∉ B

/-- The part below `p₀` of the iteration with the tree has the property of centred families. The
condition `(f i, s i)` consists of a condition of `P` and a node. Finitely many conditions have a
lower bound if some `p` forces their nodes to form a chain. -/
@[expose] def BranchCentred (M : CTM.{u}) (Nice : CTM.{u} → Prop) (P : ForcingPoset M.carrier)
    (A p₀ : ZFSet.{u}) : Prop :=
  ∀ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P f → ∀ s ∈ M.carrier,
    ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s → ∀ I ∈ M.carrier,
      I ⊆ aleph1In M.carrier → IsCofinalAleph1In M.carrier I → (∀ i ∈ I, P.Le (apply f i) p₀) →
        ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ I ∧ IsCofinalAleph1In N.carrier J ∧
          ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) → ∃ p ∈ P.P, (∀ i ∈ F, P.Le p (apply f i)) ∧
            ∀ i ∈ F, ∀ j ∈ F, apply s i ∈ apply s j →
              ZFSet.pair p (ZFSet.pair (apply s i) (apply s j)) ∈ A

/-- The set `g` of triples `(k, x, n)` gives for each `k ∈ K` a finite relation between `ω₁` and the
natural numbers. The condition `q k` puts each point `x` of the domain into the set
`{s i | i ∈ I, f i ∈ G}`, and it forces points with a common value to be incomparable. -/
structure IsSpecialFamily (M : CTM.{u}) (P : ForcingPoset M.carrier) (B f s I q g K : ZFSet.{u}) :
    Prop where
  /-- The family consists of relations between `ω₁` and `ω`. -/
  subset : g ⊆ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  /-- The relations are finite. -/
  finite : ∀ k ∈ K, {z | ZFSet.pair k z ∈ g}.Finite
  /-- The points of the domain are forced into the given set. -/
  dom : ∀ k ∈ K, ∀ x n, Tr g k x n → ∃ i ∈ I, apply s i = x ∧ P.Le (apply q k) (apply f i)
  /-- Points with a common value are forced to be incomparable. -/
  apart : ∀ k ∈ K, ∀ x y n, Tr g k x n → Tr g k y n → x ∈ y →
    ZFSet.pair (apply q k) (ZFSet.pair x y) ∈ B

/-- The iteration with the finite specialising functions on the set `{s i | i ∈ I, f i ∈ G}` has the
property of centred families. Finitely many conditions `(q k, g k)` have a lower bound if some `p`
below all `q k` forces points with a common value in the union of the `g k` to be incomparable. -/
@[expose] def SpecialCentred (M : CTM.{u}) (Nice : CTM.{u} → Prop) (P : ForcingPoset M.carrier)
    (B f s I : ZFSet.{u}) : Prop :=
  ∀ q ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P q → ∀ g ∈ M.carrier, ∀ K ∈ M.carrier,
    K ⊆ aleph1In M.carrier → IsCofinalAleph1In M.carrier K →
      IsSpecialFamily M P B f s I q g K → ∃ N, Nice N ∧ ∃ J ∈ N.carrier, J ⊆ K ∧
        IsCofinalAleph1In N.carrier J ∧ ∀ F : Finset ZFSet.{u}, (∀ k ∈ F, k ∈ J) → ∃ p ∈ P.P,
          (∀ k ∈ F, P.Le p (apply q k)) ∧ ∀ k ∈ F, ∀ l ∈ F, ∀ x n, Tr g k x n →
            ∀ y, Tr g l y n → x ∈ y → ZFSet.pair p (ZFSet.pair x y) ∈ B

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {P : ForcingPoset M.carrier}
  {A B p₀ f s q g I K : ZFSet.{u}}

/-- In a model of the class in which finitely many of the conditions `q k`, `k ∈ J`, have lower
bounds, there is a tree order each finite part of which is forced by such a lower bound. -/
theorem IsTreeName.exists_order (h : IsTreeName M P A B) {N : CTM.{u}}
    (hs : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
    (hq : q ∈ M.carrier) (hqf : ZFSet.IsFunc (aleph1In M.carrier) P.P q) {J : ZFSet.{u}}
    (hJ : J ∈ N.carrier) (hJs : J ⊆ aleph1In M.carrier)
    (hc : ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) → ∃ p ∈ P.P, ∀ i ∈ F, P.Le p (apply q i)) :
    ∃ R ∈ N.carrier, IsTreeOrder N.carrier R ∧ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
      ∀ E : Finset ZFSet.{u}, (∀ x ∈ E, x ∈ aleph1In M.carrier) → ∃ p ∈ P.P,
        (∀ i ∈ F, P.Le p (apply q i)) ∧ ∀ x ∈ E, ∀ y ∈ E, x ∈ y →
          (ZFSet.pair x y ∈ R → ZFSet.pair p (ZFSet.pair x y) ∈ A) ∧
            (ZFSet.pair x y ∉ R → ZFSet.pair p (ZFSet.pair x y) ∈ B) := by
  classical
  have hW := hs (aleph1In_mem (M := M.carrier))
  have hqN := hs hq
  have hP := hs P.P_mem
  have hqi := isFunction_of_isFunc hqf
  have hqp {i} (hi : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply q i) ∈ q :=
    pair_apply_mem hqi ((dom_eq_of_isFunc hqf).symm ▸ hi)
  let Z := ZFSet.sep (fun z ↦ ∃ x ∈ aleph1In M.carrier, ∃ y ∈ aleph1In M.carrier,
    z = ZFSet.pair x y ∧ x ∈ y) (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
  have hZ : Z ∈ N.carrier := sep_mem_of_definable (by zfdef) (prod_mem hW hW)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hZm {x y} (hy : y ∈ aleph1In M.carrier) (hxy : x ∈ y) : ZFSet.pair x y ∈ Z :=
    have hx := ho.isTransitive.mem_trans hxy hy
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, rfl, hxy⟩
  let C := ZFSet.sep (fun c ↦ ∃ k ∈ J, ZFSet.pair k c ∈ q) P.P
  have hC : C ∈ N.carrier := sep_mem_of_definable (by zfdef) hP
  have hqC {i} (hi : i ∈ J) : apply q i ∈ C :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hqf (hJs hi), i, hi, hqp (hJs hi)⟩
  obtain ⟨R, hR, hRZ, hd⟩ := exists_decision hP (hs P.le_mem) hZ (hs h.below_mem)
    (hs h.apart_mem) hC (fun _ _ _ h1 h2 ↦ P.le_trans h1 h2) h.below_mono h.apart_mono
    (fun p hp z hz ↦ by
      obtain ⟨-, x, -, y, hy, rfl, hxy⟩ := ZFSet.mem_sep.mp hz
      exact h.decide p hp y hy x hxy)
    fun F hF ↦ by
      choose! k hkJ hk using fun c hc ↦ (ZFSet.mem_sep.mp (hF c hc)).2
      obtain ⟨p, hp, hpF⟩ := hc (F.image k) fun i hi ↦ by
        obtain ⟨c, hc, rfl⟩ := Finset.mem_image.mp hi
        exact hkJ c hc
      refine ⟨p, hp, fun c hc ↦ ?_⟩
      have h' := hpF (k c) (Finset.mem_image_of_mem k hc)
      rwa [apply_eq_of_mem hqi (hk c hc)] at h'
  have hR' {x y} (hxy : ZFSet.pair x y ∈ R) : x ∈ y ∧ y ∈ aleph1In M.carrier := by
    obtain ⟨-, x', -, y', hy, he, hlt⟩ := ZFSet.mem_sep.mp (hRZ hxy)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hlt, hy⟩
  have h0 (E : Finset ZFSet.{u}) (hE : ∀ z ∈ E, z ∈ Z) := hd ∅ (by simp) E hE
  refine ⟨R, hR, ⟨fun x y hxy ↦ h1 ▸ hR' hxy, fun x y z hxy hyz ↦ ?_, fun x y z hxz hyz hxy ↦ ?_⟩,
    fun F hF E hE ↦ ?_⟩
  · by_contra hxz
    obtain ⟨h3, -⟩ := hR' hxy
    obtain ⟨h4, h5⟩ := hR' hyz
    have hxz' := (ho.mem h5).isTransitive.mem_trans h3 h4
    obtain ⟨p, -, -, h'⟩ := h0 {ZFSet.pair x y, ZFSet.pair y z, ZFSet.pair x z} (by
      simp only [Finset.mem_insert, Finset.mem_singleton]
      rintro _ (rfl | rfl | rfl)
      exacts [hRZ hxy, hRZ hyz, hZm h5 hxz'])
    exact h.trans p x y z ((h' _ (by simp)).1 hxy) ((h' _ (by simp)).1 hyz)
      ((h' _ (by simp)).2 hxz)
  · by_contra hno
    obtain ⟨h4, h5⟩ := hR' hyz
    obtain ⟨p, -, -, h'⟩ := h0 {ZFSet.pair x z, ZFSet.pair y z, ZFSet.pair x y} (by
      simp only [Finset.mem_insert, Finset.mem_singleton]
      rintro _ (rfl | rfl | rfl)
      exacts [hRZ hxz, hRZ hyz, hZm (ho.isTransitive.mem_trans h4 h5) hxy])
    exact h.pred p x y z ((h' _ (by simp)).1 hxz) ((h' _ (by simp)).1 hyz) hxy
      ((h' _ (by simp)).2 hno)
  · obtain ⟨p, hp, h2, h3⟩ := hd (F.image (apply q)) (fun c hc ↦ by
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
      exact hqC (hF i hi)) (((E ×ˢ E).filter fun z ↦ z.1 ∈ z.2).image fun z ↦
        ZFSet.pair z.1 z.2) fun z hz ↦ by
          obtain ⟨⟨x, y⟩, hxy, rfl⟩ := Finset.mem_image.mp hz
          obtain ⟨hxy, h'⟩ := Finset.mem_filter.mp hxy
          exact hZm (hE y (Finset.mem_product.mp hxy).2) h'
    refine ⟨p, hp, fun i hi ↦ h2 _ (Finset.mem_image_of_mem _ hi), fun x hx y hy hxy ↦ h3 _ ?_⟩
    exact Finset.mem_image.mpr ⟨(x, y), Finset.mem_filter.mpr
      ⟨Finset.mem_product.mpr ⟨hx, hy⟩, hxy⟩, rfl⟩

/-- A family of conditions with nodes has an uncountable subfamily with different nodes, if no
uncountable subfamily with one node is centred. -/
theorem exists_injective (hP : HasCentred M Nice P) (hf : f ∈ M.carrier)
    (hff : ZFSet.IsFunc (aleph1In M.carrier) P.P f) (hs : s ∈ M.carrier)
    (hsf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s) (hI : I ∈ M.carrier)
    (hIs : I ⊆ aleph1In M.carrier) (hIu : IsCofinalAleph1In M.carrier I)
    (hno : ∀ N, Nice N → ∀ J ∈ N.carrier, J ⊆ I → IsCofinalAleph1In N.carrier J →
      (∀ i ∈ J, ∀ j ∈ J, apply s i = apply s j) → ¬ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) →
        ∃ p ∈ P.P, ∀ i ∈ F, P.Le p (apply f i)) :
    ∃ I' ∈ M.carrier, I' ⊆ I ∧ IsCofinalAleph1In M.carrier I' ∧
      ∀ i ∈ I', ∀ j ∈ I', apply s i = apply s j → i = j := by
  have hW := aleph1In_mem (M := M.carrier)
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hsi := isFunction_of_isFunc hsf
  have hsp {i} (hi : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply s i) ∈ s :=
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hi)
  let E (i j : ZFSet.{u}) : Prop := ∃ x ∈ aleph1In M.carrier, ZFSet.pair i x ∈ s ∧
    ZFSet.pair j x ∈ s
  have hE {i j} (hi : i ∈ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier) :
      E i j ↔ apply s i = apply s j :=
    ⟨fun ⟨x, _, h1, h2⟩ ↦ (apply_eq_of_mem hsi h1).trans (apply_eq_of_mem hsi h2).symm,
      fun h ↦ ⟨_, apply_mem_codomain hsf hi, hsp hi, h ▸ hsp hj⟩⟩
  have hEd : Definable2 M.carrier E := by zfdef
  let I' := ZFSet.sep (fun i ↦ ∀ j ∈ I, j ∈ i → ¬ E i j) I
  have hI' : I' ∈ M.carrier := sep_mem_of_definable (by zfdef [hEd]) hI
  have hI'I : I' ⊆ I := ZFSet.sep_subset
  -- each member of the family has the same node as some member of the subfamily
  have hfirst (i : ZFSet.{u}) (hi : i ∈ I) : ∃ j ∈ I', E i j := by
    induction i using ZFSet.inductionOn with
    | h i ih =>
      by_cases h : ∃ j ∈ I, j ∈ i ∧ E i j
      · obtain ⟨j, hj, hji, hij⟩ := h
        obtain ⟨k, hk, hjk⟩ := ih j hji hj
        have hk1 := hIs (hI'I hk)
        exact ⟨k, hk, (hE (hIs hi) hk1).mpr
          (((hE (hIs hi) (hIs hj)).mp hij).trans ((hE (hIs hj) hk1).mp hjk))⟩
      · push Not at h
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, (hE (hIs hi) (hIs hi)).mpr rfl⟩
  refine ⟨I', hI', hI'I, isCofinal_of_uncountable hI' (fun i hi ↦ hIs (hI'I hi)) fun hc ↦ ?_,
    fun i hi j hj hij ↦ ?_⟩
  · obtain ⟨k, hk, hu⟩ := hIu.exists_fibre hI hIs hI' hc hEd hfirst
    have hkM := trans hI' hk
    have hk1 := hIs (hI'I hk)
    have hT : ZFSet.sep (fun i ↦ E i k) I ∈ M.carrier := sep_mem_of_definable (by zfdef [hEd]) hI
    obtain ⟨N, hN, J, hJ, hJT, hJu, h⟩ := hP f hf hff _ hT
      (fun i hi ↦ hIs (ZFSet.mem_sep.mp hi).1) hu
    have hJk (i) (hi : i ∈ J) : apply s i = apply s k :=
      have h := ZFSet.mem_sep.mp (hJT hi)
      (hE (hIs h.1) hk1).mp h.2
    exact hno N hN J hJ (fun i hi ↦ (ZFSet.mem_sep.mp (hJT hi)).1) hJu
      (fun i hi j hj ↦ (hJk i hi).trans (hJk j hj).symm) h
  · have hi1 := hIs (hI'I hi)
    have hj1 := hIs (hI'I hj)
    rcases (ho.mem hi1).mem_trichotomous (ho.mem hj1) with h | h | h
    · exact ((ZFSet.mem_sep.mp hj).2 i (hI'I hi) h ((hE hj1 hi1).mpr hij.symm)).elim
    · exact h
    · exact ((ZFSet.mem_sep.mp hi).2 j (hI'I hj) h ((hE hi1 hj1).mpr hij)).elim

/-- If a family of conditions with different nodes has no uncountable subfamily with lower bounds
for finite subsets, in no model of the class, then the iteration with the finite specialising
functions on its nodes has the property of centred families. -/
theorem IsTreeName.specialCentred (h : IsTreeName M P A B) (hN : IsThinning M Nice)
    (hP : HasCentred M Nice P) (hs : s ∈ M.carrier)
    (hsf : ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s) (hI : I ∈ M.carrier)
    (hIs : I ⊆ aleph1In M.carrier) (hinj : ∀ i ∈ I, ∀ j ∈ I, apply s i = apply s j → i = j)
    (hbad : ∀ N, Nice N → ∀ J ∈ N.carrier, J ⊆ I → IsCofinalAleph1In N.carrier J →
      ¬ ∀ F : Finset ZFSet.{u}, (∀ i ∈ F, i ∈ J) → ∃ p ∈ P.P, (∀ i ∈ F, P.Le p (apply f i)) ∧
        ∀ i ∈ F, ∀ j ∈ F, apply s i ∈ apply s j →
          ZFSet.pair p (ZFSet.pair (apply s i) (apply s j)) ∈ A) :
    SpecialCentred M Nice P B f s I := by
  classical
  intro q hq hqf g hg K hK hKs hKu hsp
  have hsi := isFunction_of_isFunc hsf
  obtain ⟨L, hL, hLK, hLu, r, -, -, hr, hra⟩ := exists_deltaSystem hK hKs hKu hg hsp.subset
    hsp.finite
  obtain ⟨N, hNn, J, hJ, hJL, hJu, hc⟩ := hP q hq hqf L hL (fun k hk ↦ hKs (hLK hk)) hLu
  have hMN := hN.subset N hNn
  have h1 := hN.aleph1 N hNn
  have hJs : J ⊆ aleph1In M.carrier := fun k hk ↦ hKs (hLK (hJL hk))
  obtain ⟨R, hR, hRt, hRd⟩ := h.exists_order hMN h1 hq hqf hJ hJs hc
  have hgm {k x n} (h : Tr g k x n) : k ∈ aleph1In M.carrier ∧ x ∈ aleph1In M.carrier ∧
      n ∈ ZFSet.omega :=
    (ZFSet.pair_mem_prod.mp (hsp.subset h)).imp_right ZFSet.pair_mem_prod.mp
  have hW := aleph1In_mem (M := M.carrier)
  have hgd : Definable3 M.carrier (Tr g) := by unfold Tr; zfdef
  -- the domains of the functions
  let ρ := ZFSet.pairSep (fun k x ↦ ∃ n ∈ ZFSet.omega, Tr g k x n) (aleph1In M.carrier)
    (aleph1In M.carrier)
  have hρ : ρ ∈ M.carrier := pairSep_mem (by zfdef [hgd]) hW hW
  have hρm {k x} : ZFSet.pair k x ∈ ρ ↔ ∃ n, Tr g k x n := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, n, _, h⟩ ↦ ?_, fun ⟨n, h⟩ ↦
      ⟨k, (hgm h).1, x, (hgm h).2.1, rfl, n, (hgm h).2.2, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨n, h⟩
  obtain ⟨N', hN', -, J', hJ', hJJ, hJu', hfree⟩ := hN.thin N hNn R hR hRt ρ (hMN hρ)
    (fun z hz ↦ h1 ▸ (ZFSet.mem_pairSep.mp hz).elim fun a ⟨ha, b, hb, he, _⟩ ↦
      he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) J hJ (h1 ▸ hJs) hJu (fun k hk ↦ by
        refine ((hsp.finite k (hLK (hJL hk))).image fun z ↦
          Classical.epsilon fun x ↦ ∃ n, z = ZFSet.pair x n).subset fun x hx ↦ ?_
        obtain ⟨n, hn⟩ := hρm.mp hx
        refine ⟨ZFSet.pair x n, hn, ?_⟩
        obtain ⟨m, hm⟩ := Classical.epsilon_spec
          (p := fun y ↦ ∃ m, ZFSet.pair x n = ZFSet.pair y m) ⟨x, n, rfl⟩
        exact (ZFSet.pair_inj.mp hm).1.symm) fun C hC hCs hCρ hCR hCu ↦ by
      -- a chain gives a subfamily with lower bounds
      have hsN := hMN hs
      have hIN := hMN hI
      let J₀ := ZFSet.sep (fun i ↦ ∃ x ∈ C, ZFSet.pair i x ∈ s) I
      have hJ₀ : J₀ ∈ N.carrier := sep_mem_of_definable (by zfdef) hIN
      have hJ₀C {i} (hi : i ∈ J₀) : apply s i ∈ C := by
        obtain ⟨-, x, hx, h⟩ := ZFSet.mem_sep.mp hi
        rwa [apply_eq_of_mem hsi h]
      have hdom {x} (hx : x ∈ C) : ∃ k ∈ J, ∃ i ∈ I, apply s i = x ∧
          P.Le (apply q k) (apply f i) := by
        obtain ⟨k, hk, hkx⟩ := hCρ x hx
        obtain ⟨n, hn⟩ := hρm.mp hkx
        obtain ⟨i, hi, h⟩ := hsp.dom k (hLK (hJL hk)) x n hn
        exact ⟨k, hk, i, hi, h⟩
      refine hbad N hNn J₀ hJ₀ ZFSet.sep_subset (isCofinal_of_uncountable hJ₀
        (fun i hi ↦ h1 ▸ hIs (ZFSet.mem_sep.mp hi).1) fun hJc ↦ ?_) fun F hF ↦ ?_
      · refine not_isCountableIn_of_cofinal hC hCs hCu (SouslinPair.countable_of_relation hC hJ₀ hJc
          (R := fun x i ↦ ZFSet.pair i x ∈ s) (by zfdef) (fun x hx ↦ ?_)
            fun x _ y _ i _ hx hy ↦ (apply_eq_of_mem hsi hx).symm.trans (apply_eq_of_mem hsi hy))
        obtain ⟨-, -, i, hi, he, -⟩ := hdom hx
        have hix : ZFSet.pair i x ∈ s :=
          he ▸ pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hIs hi)
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, x, hx, hix⟩, hix⟩
      · have hk (i) (hi : i ∈ F) : ∃ k ∈ J, P.Le (apply q k) (apply f i) := by
          obtain ⟨k, hk, i', hi', he, h⟩ := hdom (hJ₀C (hF i hi))
          exact ⟨k, hk, hinj i' hi' i (ZFSet.mem_sep.mp (hF i hi)).1 he ▸ h⟩
        choose! k hkJ hk using hk
        obtain ⟨p, hp, h2, h3⟩ := hRd (F.image k) (fun c hc ↦ by
          obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hc
          exact hkJ i hi) (F.image (apply s)) fun x hx ↦ by
            obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
            exact h1 ▸ hCs (hJ₀C (hF i hi))
        refine ⟨p, hp, fun i hi ↦ P.le_trans (h2 _ (Finset.mem_image_of_mem k hi)) (hk i hi),
          fun i hi j hj hij ↦ (h3 _ (Finset.mem_image_of_mem _ hi) _
            (Finset.mem_image_of_mem _ hj) hij).1 (hCR _ (hJ₀C (hF i hi)) _ (hJ₀C (hF j hj)) hij)⟩
  refine ⟨N', hN', J', hJ', fun k hk ↦ hLK (hJL (hJJ hk)), hJu', fun F hF ↦ ?_⟩
  have hFL (k) (hk : k ∈ F) : k ∈ L := hJL (hJJ (hF k hk))
  -- the points of the domains
  have hE : {x | ∃ k ∈ F, ∃ n, Tr g k x n}.Finite := by
    refine ((F.finite_toSet.biUnion fun k hk ↦ hsp.finite k (hLK (hFL k hk))).image fun z ↦
      Classical.epsilon fun x ↦ ∃ n, z = ZFSet.pair x n).subset fun x hx ↦ ?_
    obtain ⟨k, hk, n, hn⟩ := hx
    refine ⟨ZFSet.pair x n, Set.mem_biUnion hk hn, ?_⟩
    obtain ⟨m, hm⟩ := Classical.epsilon_spec
      (p := fun y ↦ ∃ m, ZFSet.pair x n = ZFSet.pair y m) ⟨x, n, rfl⟩
    exact (ZFSet.pair_inj.mp hm).1.symm
  obtain ⟨p, hp, h2, h3⟩ := hRd F (fun k hk ↦ hJJ (hF k hk)) hE.toFinset fun x hx ↦ by
    obtain ⟨k, -, n, hn⟩ := hE.mem_toFinset.mp hx
    exact (hgm hn).2.1
  -- the relations agree on the common part of their domains
  have hagree {k l x n m} (hk : k ∈ F) (hl : l ∈ F) (hn : Tr g k x n) (hm : Tr g l x m) :
      Tr g l x n := by
    by_cases hkl : k = l
    · exact hkl ▸ hn
    · exact hra k (hFL k hk) l (hFL l hl) x (hr k (hFL k hk) l (hFL l hl) hkl x n m hn hm) n hn
  refine ⟨p, hp, h2, fun k hk l hl x n hx y hy hxy ↦ ?_⟩
  by_cases hlx : ZFSet.pair l x ∈ ρ
  · obtain ⟨m, hm⟩ := hρm.mp hlx
    exact h.apart_mono _ _ _ (h2 l hl)
      (hsp.apart l (hLK (hFL l hl)) x y n (hagree hk hl hx hm) hy hxy)
  by_cases hky : ZFSet.pair k y ∈ ρ
  · obtain ⟨m, hm⟩ := hρm.mp hky
    exact h.apart_mono _ _ _ (h2 k hk)
      (hsp.apart k (hLK (hFL k hk)) x y n hx (hagree hl hk hy hm) hxy)
  exact (h3 x (hE.mem_toFinset.mpr ⟨k, hk, n, hx⟩) y (hE.mem_toFinset.mpr ⟨l, hl, n, hy⟩) hxy).2
    (hfree k (hF k hk) l (hF l hl) x y (hρm.mpr ⟨n, hx⟩) (hρm.mpr ⟨n, hy⟩) hlx hky)

/-- **A tree can be killed with centred families kept.** Let `P` have the property of centred
families, and let a tree order on `ω₁` be given by a name. Below each condition `p₀` either the
iteration of `P` with the tree has the property, or the iteration of `P` with the finite
specialising functions on a set `{s i | i ∈ I, f i ∈ G}` of nodes has it, for an uncountable `I`.
Here `f i` is below `p₀` and different indices have different nodes. -/
theorem IsTreeName.branch_or_special (h : IsTreeName M P A B) (hN : IsThinning M Nice)
    (hP : HasCentred M Nice P) (p₀ : ZFSet.{u}) : BranchCentred M Nice P A p₀ ∨
      ∃ f ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) P.P f ∧ ∃ s ∈ M.carrier,
        ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) s ∧ ∃ I ∈ M.carrier,
          I ⊆ aleph1In M.carrier ∧ IsCofinalAleph1In M.carrier I ∧
            (∀ i ∈ I, P.Le (apply f i) p₀) ∧
              (∀ i ∈ I, ∀ j ∈ I, apply s i = apply s j → i = j) ∧
                SpecialCentred M Nice P B f s I := by
  refine or_iff_not_imp_left.mpr fun hno ↦ ?_
  unfold BranchCentred at hno
  push Not at hno
  obtain ⟨f, hf, hff, s, hs, hsf, I, hI, hIs, hIu, hp₀, hno⟩ := hno
  obtain ⟨I', hI', hII, hIu', hinj⟩ := exists_injective hP hf hff hs hsf hI hIs hIu
    fun N hN J hJ hJI hJu hJs hc ↦ by
      obtain ⟨F, hF, h'⟩ := hno N hN J hJ hJI hJu
      obtain ⟨p, hp, h2⟩ := hc F hF
      obtain ⟨i, hi, j, hj, hij, -⟩ := h' p hp h2
      exact ZFSet.mem_irrefl _ (hJs i (hF i hi) j (hF j hj) ▸ hij)
  refine ⟨f, hf, hff, s, hs, hsf, I', hI', fun i hi ↦ hIs (hII hi), hIu', fun i hi ↦
    hp₀ i (hII hi), hinj, h.specialCentred hN hP hs hsf hI' (fun i hi ↦ hIs (hII hi)) hinj
      fun N hN J hJ hJI hJu hc ↦ ?_⟩
  obtain ⟨F, hF, h'⟩ := hno N hN J hJ (fun i hi ↦ hII (hJI hi)) hJu
  obtain ⟨p, hp, h2, h3⟩ := hc F hF
  obtain ⟨i, hi, j, hj, hij, h4⟩ := h' p hp h2
  exact h4 (h3 i hi j hj hij)

end TopologyByExample.Forcing.PnRows
