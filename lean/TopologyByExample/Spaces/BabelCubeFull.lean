/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Theorems.SeparationQuotientProduct
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Theorems.FiniteProducts

/-!
# The products of all nonempty finite spaces

`FullBabelCube` is the product of one copy of each nonempty finite topological space, one for
each homeomorphism class, and `FullConnectedBabelCube` the product over the classes of connected
spaces. Writing `I` for the indiscrete space `ℕ → WithTopology Bool ⊤`:

* `FullBabelCube.nonempty_homeomorph_prod`: `FullBabelCube` is homeomorphic to `BabelCube × I`;
* `FullConnectedBabelCube.nonempty_homeomorph_prod`: `FullConnectedBabelCube` is homeomorphic to
  `ConnectedBabelCube × I`.

Every inseparability class of the product is a product of inseparability classes of the factors,
and infinitely many factors are indiscrete with at least two points, so every class has the
cardinality of the continuum and the product splits as its Kolmogorov quotient times `I`. The
Kolmogorov quotient is the product of the Kolmogorov quotients of the factors, a countable product
of nonempty finite T₀ spaces in which every class occurs infinitely often (the quotient of
`T × J` is `T` for every indiscrete `J`), hence the (connected) Babel cube.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample

namespace FullBabelCube

/-! ### Codes for all nonempty finite spaces -/

/-- A code for a nonempty finite topological space: a natural number `n` and a topology on
`Fin (n + 1)`. -/
def FullCode : Type := Σ n : ℕ, TopologicalSpace (Fin (n + 1))

/-- The space described by a code. -/
def FullCode.Space (c : FullCode) : Type := Fin (c.1 + 1)

instance (c : FullCode) : TopologicalSpace c.Space := c.2
instance (c : FullCode) : Fintype c.Space := inferInstanceAs (Fintype (Fin _))
instance (c : FullCode) : Nonempty c.Space := inferInstanceAs (Nonempty (Fin _))

instance : Countable FullCode :=
  inferInstanceAs (Countable (Σ n : ℕ, TopologicalSpace (Fin (n + 1))))

/-- Codes are equivalent when their spaces are homeomorphic. -/
instance setoid : Setoid FullCode where
  r c d := Nonempty (c.Space ≃ₜ d.Space)
  iseqv := ⟨fun _ ↦ ⟨.refl _⟩, fun ⟨e⟩ ↦ ⟨e.symm⟩, fun ⟨e⟩ ⟨f⟩ ↦ ⟨e.trans f⟩⟩

/-- The homeomorphism classes of nonempty finite topological spaces. -/
def FullIndex : Type := Quotient setoid

instance : Countable FullIndex := inferInstanceAs (Countable (Quotient setoid))

/-- The chosen representative of a homeomorphism class. -/
def FullFactor (i : FullIndex) : Type := (Quotient.out i : FullCode).Space

instance (i : FullIndex) : TopologicalSpace (FullFactor i) :=
  inferInstanceAs (TopologicalSpace (Quotient.out i : FullCode).Space)
instance (i : FullIndex) : Fintype (FullFactor i) :=
  inferInstanceAs (Fintype (Quotient.out i : FullCode).Space)
instance (i : FullIndex) : Finite (FullFactor i) := Finite.of_fintype _
instance (i : FullIndex) : Nonempty (FullFactor i) :=
  inferInstanceAs (Nonempty (Quotient.out i : FullCode).Space)

/-- Every nonempty finite space is homeomorphic to a factor. -/
theorem exists_homeomorph (Y : Type*) [TopologicalSpace Y] [Finite Y] [Nonempty Y] :
    ∃ i : FullIndex, Nonempty (Y ≃ₜ FullFactor i) := by
  have hpos : 0 < Nat.card Y := Nat.card_pos
  let e : Y ≃ Fin (Nat.card Y - 1 + 1) :=
    (Finite.equivFin Y).trans (finCongr (Nat.succ_pred_eq_of_pos hpos).symm)
  let c : FullCode := ⟨Nat.card Y - 1, TopologicalSpace.induced e.symm ‹_›⟩
  let h : c.Space ≃ₜ Y :=
    @Equiv.toHomeomorphOfIsInducing c.Space Y c.2 _ e.symm (@IsInducing.mk _ _ c.2 _ _ rfl)
  let i : FullIndex := Quotient.mk setoid c
  obtain ⟨f⟩ : Quotient.out i ≈ c := Quotient.mk_out c
  exact ⟨i, ⟨h.symm.trans f.symm⟩⟩


/-! ### Generic lemmas -/

section Generic

/-- Homeomorphic spaces have homeomorphic separation quotients. -/
def separationQuotientCongr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : SeparationQuotient X ≃ₜ SeparationQuotient Y where
  toFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ e) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map e.continuous)
  invFun := SeparationQuotient.lift (SeparationQuotient.mk ∘ e.symm) fun _ _ h ↦
    SeparationQuotient.mk_eq_mk.2 (h.map e.symm.continuous)
  left_inv c := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk c
    simp
  right_inv c := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk c
    simp
  continuous_toFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp e.continuous)
  continuous_invFun := SeparationQuotient.continuous_lift
    (SeparationQuotient.continuous_mk.comp e.symm.continuous)

/-- Any two points of an indiscrete space are inseparable. -/
theorem inseparable_of_indiscreteTopology {J : Type*} [TopologicalSpace J] [IndiscreteTopology J]
    (a b : J) : Inseparable a b :=
  SeparationQuotient.mk_eq_mk.1 (Subsingleton.elim _ _)

/-- The separation quotient of the product of a T₀ space with a nonempty indiscrete space is
homeomorphic to the T₀ space. -/
def separationQuotientProdIndiscrete (T J : Type*) [TopologicalSpace T] [T0Space T]
    [TopologicalSpace J] [IndiscreteTopology J] [Nonempty J] :
    SeparationQuotient (T × J) ≃ₜ T :=
  letI : Unique (SeparationQuotient J) := uniqueOfSubsingleton (Classical.arbitrary _)
  SeparationQuotient.prodHomeomorph.trans
    ((SeparationQuotient.homeomorphOfT0Space.symm.prodCongr (.refl _)).trans
      (Homeomorph.prodUnique _ _))

/-- In a space homeomorphic to an indiscrete space, the inseparability class of every point is
the whole space. -/
theorem card_inseparable_of_homeomorph {J Y : Type*} [TopologicalSpace J] [IndiscreteTopology J]
    [TopologicalSpace Y] (e : J ≃ₜ Y) (a : Y) : Nat.card {b // Inseparable a b} = Nat.card J := by
  have h : ∀ b, Inseparable a b := fun b ↦ by
    rw [← e.symm.isInducing.inseparable_iff]
    exact inseparable_of_indiscreteTopology _ _
  rw [Nat.card_congr (Equiv.subtypeUnivEquiv h), Nat.card_congr e.toEquiv]

/-- The inseparability class of a point of a product is the product of the classes of its
coordinates. -/
def inseparableSubtypePiEquiv {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]
    (x : ∀ i, Z i) : {y // Inseparable x y} ≃ ∀ i, {b // Inseparable (x i) b} :=
  (Equiv.subtypeEquivRight fun _ ↦ inseparable_pi).trans Equiv.subtypePiEquivPi

/-- The countable power of the two-point indiscrete space has the cardinality of the
continuum. -/
theorem mk_pi_nat_indiscretePair :
    Cardinal.mk (ℕ → WithTopology Bool ⊤) = Cardinal.continuum := by
  have : Cardinal.mk (ℕ → WithTopology Bool ⊤) = Cardinal.mk (ℕ → Bool) :=
    Cardinal.mk_congr (Equiv.arrowCongr (.refl ℕ) (WithTopology.equiv Bool ⊤))
  rw [this, ← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.two_power_aleph0]

variable {ι : Type} [Countable ι] {Z : ι → Type} [∀ i, TopologicalSpace (Z i)]
  [∀ i, Finite (Z i)]

/-- In a countable product of finite spaces in which infinitely many factors have only
inseparability classes with at least two points, every inseparability class has the cardinality
of the continuum. -/
theorem mk_inseparable_pi
    (hbig : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}}.Infinite) (x : ∀ i, Z i) :
    Cardinal.mk {y // Inseparable x y} = Cardinal.continuum := by
  rw [Cardinal.mk_congr (inseparableSubtypePiEquiv x)]
  have : ∀ i, Nonempty {b // Inseparable (x i) b} := fun i ↦ ⟨⟨x i, .refl _⟩⟩
  have hsub : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}} ⊆
      {i | 2 ≤ Nat.card {b // Inseparable (x i) b}} := fun i hi ↦ hi (x i)
  exact BabelCube.mk_pi_eq_continuum (Z := fun i ↦ {b // Inseparable (x i) b}) (hbig.mono hsub)

/-- A countable product of finite spaces in which infinitely many factors have only
inseparability classes with at least two points is homeomorphic to the product of the separation
quotients of the factors times the indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_pi_prod_indiscrete
    (hbig : {i | ∀ a : Z i, 2 ≤ Nat.card {b // Inseparable a b}}.Infinite) :
    Nonempty ((∀ i, Z i) ≃ₜ
      (∀ i, SeparationQuotient (Z i)) × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨e⟩ := SeparationQuotient.nonempty_homeomorph_prod_of_lift_mk_eq (X := ∀ i, Z i)
    (K := ℕ → WithTopology Bool ⊤) fun x ↦ by
      simp only [Cardinal.lift_id, mk_inseparable_pi hbig, mk_pi_nat_indiscretePair]
  exact ⟨e.trans (SeparationQuotient.piHomeomorph.prodCongr (.refl _))⟩

end Generic

end FullBabelCube

open BabelCube FullBabelCube

/-- The product of one copy of each nonempty finite space. -/
def FullBabelCube : Type := ∀ i : FullIndex, FullFactor i

instance : TopologicalSpace FullBabelCube := Pi.topologicalSpace

/-- The classes of nonempty connected finite spaces. -/
abbrev FullBabelCube.FullConnectedIndex : Type := {i : FullIndex // ConnectedSpace (FullFactor i)}

instance (i : FullConnectedIndex) : ConnectedSpace (FullFactor i.val) := i.property

/-- The product of one copy of each nonempty connected finite space. -/
def FullConnectedBabelCube : Type := ∀ i : FullConnectedIndex, FullFactor i.val

instance : TopologicalSpace FullConnectedBabelCube := Pi.topologicalSpace

namespace FullBabelCube

/-- The indiscrete space with `n + 1` points. -/
abbrev Indiscrete (n : ℕ) : Type := WithTopology (Fin (n + 1)) ⊤

/-- The indiscrete space `Indiscrete n` has `n + 1` points. -/
theorem card_indiscrete (n : ℕ) : Nat.card (Indiscrete n) = n + 1 := by
  rw [Nat.card_congr (WithTopology.equiv (Fin (n + 1)) ⊤), Nat.card_fin]

/-- For each `n` a factor homeomorphic to the indiscrete space with `n + 2` points. -/
theorem exists_indiscrete (n : ℕ) :
    ∃ j : FullIndex, Nonempty (Indiscrete (n + 1) ≃ₜ FullFactor j) :=
  exists_homeomorph _

/-- The factors homeomorphic to `Indiscrete (n + 1)`, for the various `n`, are pairwise
different, and their inseparability classes have at least two points. -/
theorem indiscrete_index_spec :
    ∃ j : ℕ → FullIndex, Injective j ∧ (∀ n, Nonempty (Indiscrete (n + 1) ≃ₜ FullFactor (j n))) ∧
      ∀ n (a : FullFactor (j n)), 2 ≤ Nat.card {b // Inseparable a b} := by
  choose j hj using exists_indiscrete
  refine ⟨j, fun m n hmn ↦ ?_, hj, fun n a ↦ ?_⟩
  · have hm := Nat.card_congr (hj m).some.toEquiv
    have hn := Nat.card_congr (hj n).some.toEquiv
    rw [hmn, ← hn, card_indiscrete, card_indiscrete] at hm
    omega
  · rw [card_inseparable_of_homeomorph (hj n).some, card_indiscrete]
    omega

/-- For each class `i` of finite T₀ spaces, the factors whose separation quotient is homeomorphic
to `Factor i` form an infinite set: `Factor i × Indiscrete n` is one, for every `n`. -/
theorem exists_prod_indiscrete_index (i : Index) :
    ∃ j : ℕ → FullIndex, Injective j ∧
      ∀ n, Nonempty (Factor i × Indiscrete n ≃ₜ FullFactor (j n)) := by
  choose j hj using fun n ↦ exists_homeomorph (Factor i × Indiscrete n)
  refine ⟨j, fun m n hmn ↦ ?_, hj⟩
  have hm := Nat.card_congr (hj m).some.toEquiv
  have hn := Nat.card_congr (hj n).some.toEquiv
  rw [hmn, ← hn, Nat.card_prod, Nat.card_prod, card_indiscrete, card_indiscrete] at hm
  have hpos : 0 < Nat.card (Factor i) := Nat.card_pos
  have := Nat.eq_of_mul_eq_mul_left hpos hm
  omega

/-- The separation quotient of a factor homeomorphic to `T × Indiscrete n`, `T` T₀, is
homeomorphic to `T`. -/
theorem nonempty_separationQuotient_homeomorph {T Y : Type*} [TopologicalSpace T] [T0Space T]
    [TopologicalSpace Y] {n : ℕ} (e : T × Indiscrete n ≃ₜ Y) :
    Nonempty (SeparationQuotient Y ≃ₜ T) :=
  ⟨(separationQuotientCongr e).symm.trans (separationQuotientProdIndiscrete T (Indiscrete n))⟩

/-- The product of all nonempty finite spaces is homeomorphic to the Babel cube times the
indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_prod :
    Nonempty (FullBabelCube ≃ₜ BabelCube × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨j, hj, -, hbig⟩ := indiscrete_index_spec
  obtain ⟨e⟩ := nonempty_homeomorph_pi_prod_indiscrete (Z := FullFactor)
    (Set.infinite_of_injective_forall_mem hj hbig)
  obtain ⟨f⟩ := BabelCube.nonempty_homeomorph_normalForm_of_infinite
    (fun k : FullIndex ↦ SeparationQuotient (FullFactor k)) fun i ↦ by
      obtain ⟨j', hj', hj'e⟩ := exists_prod_indiscrete_index i
      exact Set.infinite_of_injective_forall_mem hj' fun n ↦
        nonempty_separationQuotient_homeomorph (hj'e n).some
  obtain ⟨g⟩ := BabelCube.nonempty_homeomorph_normalForm
  exact ⟨e.trans ((f.trans g.symm).prodCongr (.refl _))⟩

/-- The Babel cube times the indiscrete space `ℕ → WithTopology Bool ⊤` is coherent: it is a
product of finite spaces. -/
theorem coherentSpace_prod : CoherentSpace (BabelCube × (ℕ → WithTopology Bool ⊤)) :=
  have : CoherentSpace FullBabelCube := coherentSpace_pi_of_finite (Z := FullFactor)
  (Homeomorph.coherentSpace_iff nonempty_homeomorph_prod.some).1 this

end FullBabelCube

namespace FullConnectedBabelCube

/-- The product of all nonempty connected finite spaces is homeomorphic to the connected Babel
cube times the indiscrete space `ℕ → WithTopology Bool ⊤`. -/
theorem nonempty_homeomorph_prod :
    Nonempty (FullConnectedBabelCube ≃ₜ ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) := by
  obtain ⟨j, hj, hje, hbig⟩ := indiscrete_index_spec
  let jc : ℕ → FullConnectedIndex := fun n ↦
    ⟨j n, connectedSpace_of_homeomorph (hje n).some⟩
  obtain ⟨e⟩ := nonempty_homeomorph_pi_prod_indiscrete
    (Z := fun k : FullConnectedIndex ↦ FullFactor k.val)
    (Set.infinite_of_injective_forall_mem (f := jc)
      (fun m n h ↦ hj (congrArg Subtype.val h)) fun n ↦ hbig n)
  obtain ⟨f⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm_of_infinite
    (fun k : FullConnectedIndex ↦ SeparationQuotient (FullFactor k.val)) fun i ↦ by
      obtain ⟨j', hj', hj'e⟩ := exists_prod_indiscrete_index i.val
      let jc' : ℕ → FullConnectedIndex := fun n ↦
        ⟨j' n, connectedSpace_of_homeomorph (hj'e n).some⟩
      exact Set.infinite_of_injective_forall_mem (f := jc')
        (fun m n h ↦ hj' (congrArg Subtype.val h)) fun n ↦
          nonempty_separationQuotient_homeomorph (hj'e n).some
  obtain ⟨g⟩ := ConnectedBabelCube.nonempty_homeomorph_normalForm
  exact ⟨e.trans ((f.trans g.symm).prodCongr (.refl _))⟩

/-- The connected Babel cube times the indiscrete space `ℕ → WithTopology Bool ⊤` is coherent:
it is a product of finite spaces. -/
theorem coherentSpace_prod : CoherentSpace (ConnectedBabelCube × (ℕ → WithTopology Bool ⊤)) :=
  have : CoherentSpace FullConnectedBabelCube :=
    coherentSpace_pi_of_finite (Z := fun k : FullConnectedIndex ↦ FullFactor k.val)
  (Homeomorph.coherentSpace_iff nonempty_homeomorph_prod.some).1 this

end FullConnectedBabelCube

end TopologyByExample
