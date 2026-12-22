/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FinitePosetRefinement.Multiplicity
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Basic.Denumerable
import Mathlib.Data.Fintype.Sum

/-!
# Factorizing finite connected orders

Splitting nontrivial direct products decreases the size of each factor. A singleton
is represented by an empty product. Countable products in which every connected
indecomposable finite order occurs infinitely often agree up to reindexing.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Refinement

/-- The nontrivial finite connected indecomposables used in product representations. -/
structure PrimeOrder where
  /-- Underlying set. -/
  carrier : Type
  /-- Order on the factor. -/
  [order : PartialOrder carrier]
  /-- The factor is finite. -/
  [finite : Finite carrier]
  /-- Singletons are omitted. -/
  [nontrivial : Nontrivial carrier]
  /-- The factor is connected by zigzags. -/
  connected : ZigzagConnected carrier
  /-- There is no further nontrivial splitting. -/
  prime : Indecomposable carrier

attribute [instance] PrimeOrder.order PrimeOrder.finite PrimeOrder.nontrivial

instance (P : PrimeOrder) : TopologicalSpace P.carrier := Topology.upperSet _

instance (P : PrimeOrder) : Topology.IsUpperSet P.carrier := ⟨rfl⟩

variable {I J A B : Type}

/-- An order isomorphism from an order to a product of finite connected
indecomposable orders. -/
def Factorization (A : Type) [PartialOrder A] : Prop :=
  ∃ (I : Type) (X : I → PrimeOrder), Finite I ∧ Nonempty (A ≃o ∀ i, (X i).carrier)

private theorem prodFactorization [PartialOrder A] [PartialOrder B]
    (ha : Factorization A) (hb : Factorization B) : Factorization (A × B) := by
  obtain ⟨I, X, hi, ⟨f⟩⟩ := ha
  obtain ⟨J, Y, hj, ⟨g⟩⟩ := hb
  let Z := Sum.elim X Y
  let e : (∀ k, (Z k).carrier) ≃o (∀ i, (X i).carrier) × (∀ j, (Y j).carrier) :=
    { toEquiv := Equiv.sumPiEquivProdPi (fun k ↦ (Z k).carrier)
      map_rel_iff' := by
        intro x y
        exact ⟨fun h k ↦ by cases k with
          | inl i => exact h.1 i
          | inr j => exact h.2 j, fun h ↦ ⟨fun i ↦ h (.inl i), fun j ↦ h (.inr j)⟩⟩ }
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  exact ⟨I ⊕ J, Z, inferInstance, ⟨(f.prodCongr g).trans e.symm⟩⟩

private theorem imageConnected [PartialOrder A] [PartialOrder B] (ha : ZigzagConnected A)
    {f : A → B} (hm : Monotone f) (hs : Function.Surjective f) : ZigzagConnected B := by
  intro p hp x y
  obtain ⟨x, rfl⟩ := hs x
  obtain ⟨y, rfl⟩ := hs y
  exact ha (fun t ↦ p (f t)) (fun _ _ h ↦ hp _ _ (hm h)) x y

private theorem factorAux (n : ℕ) (A : Type) [PartialOrder A] [Finite A] [Nonempty A]
    (ha : ZigzagConnected A) (hn : Nat.card A = n) : Factorization A := by
  induction n using Nat.strong_induction_on generalizing A with
  | ind n ih =>
    obtain ⟨a⟩ : Nonempty A := inferInstance
    rcases subsingleton_or_nontrivial A with h | h
    · refine ⟨Empty, Empty.elim, inferInstance, ⟨?_⟩⟩
      exact { toFun := fun _ i ↦ i.elim
              invFun := fun _ ↦ a
              left_inv := fun _ ↦ Subsingleton.elim _ _
              right_inv := fun _ ↦ Subsingleton.elim _ _
              map_rel_iff' := iff_of_true le_of_subsingleton le_of_subsingleton }
    by_cases hprime : Indecomposable A
    · let P : PrimeOrder := { carrier := A, connected := ha, prime := hprime }
      refine ⟨Unit, fun _ ↦ P, inferInstance, ⟨?_⟩⟩
      exact { toFun := fun x _ ↦ x
              invFun := fun f ↦ f ()
              left_inv := fun _ ↦ rfl
              right_inv := fun _ ↦ funext fun _ ↦ rfl
              map_rel_iff' := ⟨fun h ↦ h (), fun h _ ↦ h⟩ }
    unfold Indecomposable at hprime
    push Not at hprime
    obtain ⟨U, V, _, _, f, hu, hv⟩ := hprime
    have su : Function.Surjective (fun x ↦ (f x).1) := by
      intro u
      obtain ⟨x, hx⟩ := f.surjective (u, (f a).2)
      exact ⟨x, by simp [hx]⟩
    have sv : Function.Surjective (fun x ↦ (f x).2) := by
      intro v
      obtain ⟨x, hx⟩ := f.surjective ((f a).1, v)
      exact ⟨x, by simp [hx]⟩
    have : Finite U := Finite.of_surjective _ su
    have : Finite V := Finite.of_surjective _ sv
    have hcard : n = Nat.card U * Nat.card V := by
      rw [← hn, Nat.card_congr f.toEquiv, Nat.card_prod]
    have lu : Nat.card U < n := by
      rw [hcard]
      simpa using Nat.mul_lt_mul_of_pos_left (Finite.one_lt_card (α := V)) (Nat.card_pos (α := U))
    have lv : Nat.card V < n := by
      rw [hcard, Nat.mul_comm]
      simpa using Nat.mul_lt_mul_of_pos_left (Finite.one_lt_card (α := U)) (Nat.card_pos (α := V))
    have tu := ih _ lu U (imageConnected ha (fun _ _ h ↦ (f.monotone h).1) su) rfl
    have tv := ih _ lv V (imageConnected ha (fun _ _ h ↦ (f.monotone h).2) sv) rfl
    obtain ⟨I, X, hi, ⟨g⟩⟩ := prodFactorization tu tv
    exact ⟨I, X, hi, ⟨f.trans g⟩⟩

/-- Every nonempty finite connected order factors into finitely many nontrivial
connected directly indecomposable orders. -/
theorem finite_factorization (A : Type) [PartialOrder A] [Finite A] [Nonempty A]
    (ha : ZigzagConnected A) : Factorization A :=
  factorAux _ A ha rfl

/-- Every connected finite indecomposable occurs at infinitely many indices. -/
def Abundant (X : I → PrimeOrder) : Prop :=
  ∀ D : PrimeOrder, Infinite {i // Nonempty ((X i).carrier ≃o D.carrier)}

/-- Splitting off each finite power forces infinite multiplicity of every factor. -/
theorem abundant_of_powers (X : I → PrimeOrder)
    (h : ∀ (D : PrimeOrder) (n : ℕ), ∃ (B : Type) (_ : PartialOrder B),
      Nonempty B ∧ Nonempty ((∀ i, (X i).carrier) ≃o (Fin n → D.carrier) × B)) : Abundant X := by
  intro D
  let K := {i // Nonempty ((X i).carrier ≃o D.carrier)}
  by_contra! hfin
  obtain ⟨B, _, hb, ⟨e⟩⟩ := h D (Nat.card K + 1)
  obtain ⟨f, hf⟩ := multiplicity e (fun i ↦ (X i).connected)
    D.connected (fun i ↦ (X i).prime) D.prime
  let g : Fin (Nat.card K + 1) → K := fun j ↦ ⟨f j, hf j⟩
  have hg : Function.Injective g := fun _ _ he ↦ f.injective (congrArg Subtype.val he)
  have t := Nat.card_le_card_of_injective g hg
  rw [Nat.card_fin] at t
  exact Nat.not_succ_le_self _ t

private def isoSetoid : Setoid PrimeOrder where
  r P Q := Nonempty (P.carrier ≃o Q.carrier)
  iseqv := ⟨fun _ ↦ ⟨OrderIso.refl _⟩, fun ⟨f⟩ ↦ ⟨f.symm⟩,
    fun ⟨f⟩ ⟨g⟩ ↦ ⟨f.trans g⟩⟩

private def label (X : I → PrimeOrder) (i : I) := Quotient.mk isoSetoid (X i)

private theorem label_infinite {X : I → PrimeOrder} (hx : Abundant X) (q : Quotient isoSetoid) :
    Infinite {i // label X i = q} := by
  induction q using Quotient.inductionOn with
  | h D =>
    have := hx D
    let f : {i // Nonempty ((X i).carrier ≃o D.carrier)} → {i // label X i = ⟦D⟧} :=
      fun i ↦ ⟨i.val, Quotient.sound i.property⟩
    exact Infinite.of_injective f fun _ _ h ↦ by
      have t := congrArg Subtype.val h
      exact Subtype.ext t

/-- Reindex two countable abundant families, respecting every isomorphism class. -/
theorem reindex [Countable I] [Countable J] {X : I → PrimeOrder} {Y : J → PrimeOrder}
    (hx : Abundant X) (hy : Abundant Y) :
    ∃ e : I ≃ J, ∀ i, Nonempty ((X i).carrier ≃o (Y (e i)).carrier) := by
  have fibers (q : Quotient isoSetoid) :
      Nonempty ({i // label X i = q} ≃ {j // label Y j = q}) := by
    have := label_infinite hx q
    have := label_infinite hy q
    exact nonempty_equiv_of_countable
  let f := fun q ↦ (fibers q).some
  let e := (Equiv.sigmaFiberEquiv (label X)).symm.trans
    ((Equiv.sigmaCongrRight f).trans (Equiv.sigmaFiberEquiv (label Y)))
  refine ⟨e, fun i ↦ ?_⟩
  have t : label X i = label Y (e i) := (f (label X i) ⟨i, rfl⟩).property.symm
  exact Quotient.exact t

private def asHomeomorph [PartialOrder A] [PartialOrder B] [TopologicalSpace A]
    [TopologicalSpace B] [Topology.IsUpperSet A] [Topology.IsUpperSet B] (e : A ≃o B) :
    A ≃ₜ B where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.symm.monotone

/-- The products of two countable abundant families are homeomorphic by matching factors. -/
theorem abundant_homeomorph [Countable I] [Countable J] {X : I → PrimeOrder} {Y : J → PrimeOrder}
    (hx : Abundant X) (hy : Abundant Y) :
    Nonempty ((∀ i, (X i).carrier) ≃ₜ ∀ j, (Y j).carrier) := by
  obtain ⟨e, he⟩ := reindex hx hy
  exact ⟨Homeomorph.piCongr e fun i ↦ asHomeomorph (he i).some⟩

private theorem le_iff_specializes (X : I → PrimeOrder) (x y : ∀ i, (X i).carrier) :
    x ≤ y ↔ y ⤳ x :=
  (forall_congr' fun _ ↦ Topology.IsUpperSet.specializes_iff_le.symm).trans specializes_pi.symm

/-- A finite product of the upper-set topologies has the upper-set topology. -/
theorem finiteProductUpper [Finite I] (X : I → PrimeOrder) :
    Topology.IsUpperSet (∀ i, (X i).carrier) := by
  let := Fintype.ofFinite I
  constructor
  ext s
  rw [isOpen_iff_forall_specializes]
  change _ ↔ IsUpperSet s
  exact ⟨fun h x y hxy ↦ h y x ((le_iff_specializes X x y).mp hxy),
    fun h y x hyx ↦ h ((le_iff_specializes X x y).mpr hyx)⟩

/-- Splitting every finite power of each connected finite indecomposable as a
topological direct factor. The complementary space is arbitrary. -/
def SplitsPowers (A : Type) [TopologicalSpace A] : Prop :=
  ∀ (D : PrimeOrder) (n : ℕ), ∃ (B : Type) (_ : TopologicalSpace B),
    Nonempty (A ≃ₜ (Fin n → D.carrier) × B)

private theorem lift_split (X : I → PrimeOrder) (D : PrimeOrder) (n : ℕ)
    [TopologicalSpace B] (e : (∀ i, (X i).carrier) ≃ₜ (Fin n → D.carrier) × B) :
    ∃ _ : PartialOrder B, Nonempty B ∧
      Nonempty ((∀ i, (X i).carrier) ≃o (Fin n → D.carrier) × B) := by
  obtain ⟨d⟩ : Nonempty D.carrier := inferInstance
  obtain ⟨x⟩ : Nonempty (∀ i, (X i).carrier) := inferInstance
  let f := fun b ↦ e.symm (fun _ ↦ d, b)
  let : PartialOrder B := PartialOrder.lift f (fun _ _ h ↦ congrArg Prod.snd (e.symm.injective h))
  have hb (a b : B) : a ≤ b ↔ b ⤳ a := by
    change f a ≤ f b ↔ _
    rw [le_iff_specializes]
    unfold f
    rw [e.symm.isInducing.specializes_iff, specializes_prod]
    exact and_iff_right (specializes_refl _)
  refine ⟨inferInstance, ⟨(e x).2⟩, ⟨⟨e.toEquiv, ?_⟩⟩⟩
  intro a b
  change (e a).1 ≤ (e b).1 ∧ (e a).2 ≤ (e b).2 ↔ a ≤ b
  rw [le_iff_specializes (fun _ ↦ D), hb, ← specializes_prod, Prod.mk.eta, Prod.mk.eta,
    e.isInducing.specializes_iff, le_iff_specializes]

/-- The direct-factor test forces infinite multiplicity in the original family. -/
theorem abundant_of_topological_splitting (X : I → PrimeOrder)
    (h : SplitsPowers (∀ i, (X i).carrier)) : Abundant X := by
  apply abundant_of_powers X
  intro D n
  obtain ⟨B, _, ⟨e⟩⟩ := h D n
  exact ⟨B, lift_split X D n e⟩

/-- Decompose the factors of a countable product into indecomposables and flatten
the resulting doubly indexed product. -/
theorem decompose_product [Countable I] (X : I → Type) [∀ i, PartialOrder (X i)]
    [∀ i, TopologicalSpace (X i)] [∀ i, Topology.IsUpperSet (X i)]
    [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] (hx : ∀ i, ZigzagConnected (X i)) :
    ∃ (J : Type) (Y : J → PrimeOrder), Countable J ∧
      Nonempty ((∀ i, X i) ≃ₜ ∀ j, (Y j).carrier) := by
  have h (i : I) := finite_factorization (X i) (hx i)
  unfold Factorization at h
  choose K F hf he using h
  let J := Σ i, K i
  let Y : J → PrimeOrder := fun j ↦ F j.1 j.2
  let g : (∀ j, (Y j).carrier) ≃ₜ ∀ i k, (F i k).carrier :=
    { toEquiv := Equiv.piCurry (fun i k ↦ (F i k).carrier)
      continuous_toFun := continuous_pi fun i ↦ continuous_pi fun k ↦ continuous_apply (⟨i, k⟩ : J)
      continuous_invFun := continuous_pi fun j ↦
        (continuous_apply j.2).comp (continuous_apply j.1) }
  have hu : ∀ i, Topology.IsUpperSet (∀ k, (F i k).carrier) := fun i ↦ finiteProductUpper (F i)
  let f := Homeomorph.piCongrRight fun i ↦ asHomeomorph (he i).some
  exact ⟨J, Y, inferInstance, ⟨f.trans g.symm⟩⟩

/-- A countable abundant product absorbs any countable product of the same kinds of
factors, including products with missing isomorphism classes. -/
theorem absorb [Countable I] [Countable J] {X : I → PrimeOrder}
    (hx : Abundant X) (Y : J → PrimeOrder) :
    Nonempty ((∀ i, (X i).carrier) ≃ₜ (∀ j, (Y j).carrier) × (∀ i, (X i).carrier)) := by
  let Z := Sum.elim Y X
  have hz : Abundant Z := by
    intro D
    have := hx D
    let f : {i // Nonempty ((X i).carrier ≃o D.carrier)} →
        {k // Nonempty ((Z k).carrier ≃o D.carrier)} := fun i ↦ ⟨.inr i.val, i.property⟩
    apply Infinite.of_injective f
    intro a b h
    have t := congrArg Subtype.val h
    exact Subtype.ext (Sum.inr.inj t)
  obtain ⟨e⟩ := abundant_homeomorph hx hz
  exact ⟨e.trans (Homeomorph.sumPiEquivProdPi J I (fun k ↦ (Z k).carrier))⟩

end TopologyByExample.FinitePoset.Refinement
