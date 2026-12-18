/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CorePowerTransfers
import all TopologyByExample.Spaces.KannanPropagation
public import TopologyByExample.Spaces.SparseTwin010
public import TopologyByExample.Theorems.CountableMapsPairs
import all TopologyByExample.Theorems.CoverGames

/-!
# `TopologyByExample.Spaces.LeafBundle027`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BabelCubeFull
section _Consolidated_001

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
    simp only [SeparationQuotient.lift_mk, comp_apply, Homeomorph.symm_apply_apply]
  right_inv c := by
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk c
    simp only [SeparationQuotient.lift_mk, comp_apply, Homeomorph.apply_symm_apply]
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

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.BabelCubePeano
section _Consolidated_002

/-!
# The connected Babel cube is a Peano space

The connected Babel cube is a continuous image of the unit interval. Each finite path connected
space is the image of a path through all of its points; a product of countably many such images
is an image of the Hilbert cube, which is itself an image of the interval by the
Hahn–Mazurkiewicz theorem.

## Results

* `TopologyByExample.ConnectedBabelCube.exists_surjective_path`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample

/-- A finite nonempty path connected space is a continuous image of the unit interval. -/
theorem exists_surjective_path_of_finite {X : Type*} [TopologicalSpace X] [Finite X]
    [PathConnectedSpace X] : ∃ f : C(unitInterval, X), Function.Surjective f := by
  classical
  have := Fintype.ofFinite X
  obtain ⟨a⟩ := (inferInstance : Nonempty X)
  have key : ∀ s : Finset X, ∃ γ : Path a a, (s : Set X) ⊆ range γ := by
    intro s
    induction s using Finset.induction_on with
    | empty => exact ⟨Path.refl a, by simp⟩
    | insert z s _ ih =>
      obtain ⟨γ, hγ⟩ := ih
      let p : Path a z := PathConnectedSpace.somePath a z
      refine ⟨(p.trans p.symm).trans γ, ?_⟩
      rw [Finset.coe_insert, Path.trans_range, Path.trans_range, Set.insert_subset_iff]
      exact ⟨Or.inl (Or.inl ⟨1, p.target⟩), hγ.trans (Set.subset_union_right)⟩
  obtain ⟨γ, hγ⟩ := key Finset.univ
  refine ⟨⟨γ, γ.continuous⟩, fun x ↦ ?_⟩
  exact hγ (by simp)

namespace ConnectedBabelCube

open BabelCube

/-- The connected Babel cube is a continuous image of the unit interval. -/
theorem exists_surjective_path :
    ∃ f : C(unitInterval, ConnectedBabelCube), Function.Surjective f := by
  have hf : ∀ i : ConnectedIndex, ∃ f : C(unitInterval, Factor i.val), Function.Surjective f :=
    fun i ↦ exists_surjective_path_of_finite
  choose f hf using hf
  let H := ConnectedIndex → unitInterval
  have : Nonempty H := ⟨fun _ ↦ 0⟩
  have : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace unitInterval := inferInstance
  have hlc : LocallyConnectedSpace H := inferInstance
  obtain ⟨g, hg⟩ := (Peano.hahn_mazurkiewicz (X := H)).2
    ⟨inferInstance, inferInstance, inferInstance, inferInstance, hlc⟩
  let F : C(H, ConnectedBabelCube) :=
    ⟨fun t i ↦ f i (t i), continuous_pi fun i ↦ (f i).continuous.comp (continuous_apply i)⟩
  refine ⟨F.comp g, fun y ↦ ?_⟩
  choose t ht using fun i ↦ hf i (y i)
  obtain ⟨s, hs⟩ := hg t
  exact ⟨s, by funext i; subst hs; exact ht i⟩

end ConnectedBabelCube

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.BabelCubeUniversal
section _Consolidated_003

/-!
# Universality of the Babel cubes

The spaces that embed in the connected Babel cube `ConnectedBabelCube` are exactly the second
countable T₀ spaces, and the same holds for the Babel cube `BabelCube`.

A second countable T₀ space `X` embeds in a countable power of Sierpiński space `Prop`, by
recording membership in the sets of a countable basis: the map induces the topology of `X`, and
it is injective because `X` is T₀. Sierpiński space is a connected finite T₀ space, so both cubes
absorb its countable powers, and the power embeds in them. Conversely both cubes are second
countable and T₀, and both properties pass to subspaces.

* `BabelCube.connectedSpace_prop`: Sierpiński space is connected;
* `BabelCube.exists_isEmbedding_prop`: the embedding into a power of Sierpiński space;
* `ConnectedBabelCube.nonempty_isEmbedding_iff`, `BabelCube.nonempty_isEmbedding_iff`: the
  universal embeddings;
* `BabelCube.exists_isEmbedding_connectedBabelCube`,
  `ConnectedBabelCube.exists_isEmbedding_babelCube`,
  `BabelCube.not_nonempty_homeomorph_connectedBabelCube`: each cube embeds in the other, and they
  are not homeomorphic (the Babel cube is not connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-- Sierpiński space is connected. -/
theorem connectedSpace_prop : ConnectedSpace Prop := by
  have hd : closure ({True} : Set Prop) = univ := by
    ext p
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff_nhds]
    intro U hU
    by_cases hp : p
    · obtain rfl : p = True := eq_true hp
      exact ⟨True, mem_of_mem_nhds hU, rfl⟩
    · obtain rfl : p = False := eq_false hp
      rw [nhds_false] at hU
      exact ⟨True, by rw [Filter.mem_top.1 hU]; trivial, rfl⟩
  have hirr : IsIrreducible (univ : Set Prop) := by
    rw [← hd]
    exact isIrreducible_singleton.closure
  have : IrreducibleSpace Prop := (irreducibleSpace_def Prop).2 hirr
  infer_instance

/-- A second countable space maps inducingly into a countable power of Sierpiński space, by
recording membership in the sets of a countable basis. -/
theorem exists_isInducing_prop (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsInducing g := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  have : Countable b := hbc.to_subtype
  refine ⟨b, inferInstance, fun x k ↦ x ∈ (k : Set X), ?_⟩
  have hcont : Continuous fun (x : X) (k : b) ↦ x ∈ (k : Set X) := by
    refine continuous_pi fun k ↦ continuous_Prop.2 ?_
    exact hb.isOpen k.property
  refine ⟨le_antisymm hcont.le_induced ?_⟩
  intro U hU
  rw [hb.isOpen_iff] at hU
  choose! V hV hxV hVU using hU
  have : U = ⋃ x ∈ U, V x := by
    refine Subset.antisymm (fun x hx ↦ mem_biUnion hx (hxV x hx)) ?_
    exact iUnion₂_subset hVU
  rw [isOpen_induced_iff]
  refine ⟨⋃ x : U, {P : b → Prop | P ⟨V x, hV x x.property⟩}, isOpen_iUnion fun x ↦ ?_, ?_⟩
  · have : {P : b → Prop | P ⟨V x, hV x x.property⟩} =
        (fun P : b → Prop ↦ P ⟨V x, hV x x.property⟩) ⁻¹' {True} := by
      ext P
      simp only [mem_ofPred_eq, preimage_singleton_true]
    rw [this]
    exact isOpen_singleton_true.preimage (continuous_apply _)
  · conv_rhs => rw [this]
    ext y
    simp only [iUnion_subtype, preimage_iUnion, preimage_ofPred_eq, ofPred_mem_eq, mem_iUnion,
        exists_prop]

/-- A second countable T₀ space embeds in a countable power of Sierpiński space. -/
theorem exists_isEmbedding_prop (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsEmbedding g := by
  obtain ⟨K, hK, g, hg⟩ := exists_isInducing_prop X
  exact ⟨K, hK, g, hg.isEmbedding⟩

/-- A space absorbing a factor `A` in a product admits an embedding of `A`. -/
theorem exists_isEmbedding_of_prod {C A : Type} [TopologicalSpace C] [TopologicalSpace A]
    [Nonempty C] (e : (C × A) ≃ₜ C) :
    ∃ f : A → C, IsEmbedding f := by
  obtain ⟨c⟩ := ‹Nonempty C›
  exact ⟨fun a ↦ e (c, a), e.isEmbedding.comp (isEmbedding_prodMkRight c)⟩

/-- Every second countable T₀ space embeds in the Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → BabelCube, IsEmbedding f := by
  obtain ⟨K, hK, g, hg⟩ := exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → BabelCube} (hf : IsEmbedding f) : SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- The spaces that embed in the Babel cube are exactly the second countable T₀ spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → BabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

end BabelCube

namespace ConnectedBabelCube

/-- Every second countable T₀ space embeds in the connected Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.connectedSpace_prop
  obtain ⟨K, hK, g, hg⟩ := BabelCube.exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := BabelCube.exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the connected Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- A space that embeds in the connected Babel cube is second countable and has at most
continuum many points. -/
theorem secondCountableTopology_and_mk_le_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ Cardinal.mk X ≤ Cardinal.continuum := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology,
    (Cardinal.mk_le_of_injective hf.injective).trans mk_eq_continuum.le⟩

/-- The spaces that embed in the connected Babel cube are exactly the second countable T₀
spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → ConnectedBabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

/-- The Babel cube embeds in the connected Babel cube. -/
theorem exists_isEmbedding_babelCube : ∃ f : BabelCube → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.secondCountableTopology
  exact exists_isEmbedding BabelCube

end ConnectedBabelCube

namespace BabelCube

/-- The connected Babel cube embeds in the Babel cube. -/
theorem exists_isEmbedding_connectedBabelCube :
    ∃ f : ConnectedBabelCube → BabelCube, IsEmbedding f := by
  have := ConnectedBabelCube.secondCountableTopology
  exact exists_isEmbedding ConnectedBabelCube

/-- The Babel cube and the connected Babel cube are not homeomorphic: the first is not connected,
the second is. -/
theorem not_nonempty_homeomorph_connectedBabelCube :
    ¬Nonempty (BabelCube ≃ₜ ConnectedBabelCube) := fun ⟨e⟩ ↦
  not_preconnectedSpace ⟨by simpa using
    (isPreconnected_univ (α := ConnectedBabelCube)).image e.symm e.symm.continuous.continuousOn⟩

end BabelCube

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.HewittCompactSets
section _Consolidated_004

/-!
# Compact sets in Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew
open DoubleJones

/-- A set meeting each original corkscrew in at most one ordinary point is closed. -/
theorem isClosed_of_injOn_index {s : Set Space} (h : s.InjOn Space.index) : IsClosed s := by
  apply isClosed_iff.mpr
  intro i
  let A := s ∩ Space.index ⁻¹' {i}
  have hA : A.Subsingleton := fun _ hx _ hy ↦ h hx.1 hy.1 (hx.2.trans hy.2.symm)
  apply Set.Finite.isClosed
  apply (((hA.finite.image ordinary).insert DoubleJones.Space.neg).insert .pos).subset
  rintro (_ | _ | ⟨k,y⟩) ht
  · simp only [mem_insert_iff, reduceCtorEq, mem_image, true_or, or_true]
  · simp only [mem_insert_iff, reduceCtorEq, mem_image, false_or, true_or]
  · exact Or.inr (Or.inr ⟨⟨i,k,y⟩, ⟨ht, rfl⟩, rfl⟩)

/-- A compact set meets only finitely many of the original ordinary parts. -/
theorem finite_indices_of_isCompact {K : Set Space} (hK : IsCompact K) :
    (Space.index '' K).Finite := by
  classical
  let I := Space.index '' K
  choose f hKf hf using fun i : I ↦ i.property
  have hi : (range f).InjOn Space.index := by
    rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ he
    exact congrArg f (Subtype.ext ((hf i).symm.trans (he.trans (hf j))))
  have hc := isClosed_of_injOn_index hi
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, isClosed_of_injOn_index (hi.mono hs), inter_eq_left.mpr hs⟩
  have hfin := (hK.of_isClosed_subset hc (range_subset_iff.mpr hKf)).finite hd
  apply (hfin.image Space.index).subset
  intro i hi
  exact ⟨f ⟨i,hi⟩, mem_range_self _, hf _⟩

private theorem isolate_in_copy (i : OmegaOne) {s : Set Space} (hs : s.Nonempty)
    (hsi : s ⊆ range (copy i)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  let E : Set Space := {copy i .neg, copy i .pos}
  have he : E.Finite := by simp only [finite_insert, finite_singleton, E]
  by_cases h : s ⊆ E
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨U, hU, hu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp
      (he.subset h).isDiscrete x hx
    exact ⟨x, hx, U, hU.mem_nhds (hu ▸ (mem_singleton x) : x ∈ U ∩ s).1, hu.subset⟩
  obtain ⟨p, hp⟩ := sdiff_nonempty.mpr h
  obtain ⟨t, rfl⟩ := hsi hp.1
  let _ := TychonoffCorkscrew.scatteredSpace
  obtain ⟨z, hz, W, hW, hw⟩ := ScatteredSpace.exists_isolated
    (s := copy i ⁻¹' (s \ E)) ⟨t, hp⟩
  obtain ⟨V, hVW, hV, hzV⟩ := mem_nhds_iff.mp hW
  let O := kernImage (copy i) V
  have hO : IsOpen O := isClosedMap_iff_kernImage.mp (isClosedMap_copy i) hV
  have hzo : copy i z ∈ O := by
    intro w hh
    cases w with
    | neg => exact (hz.2 (Or.inl hh.symm)).elim
    | pos => exact (hz.2 (Or.inr hh.symm)).elim
    | point k y =>
      cases z with
      | neg => exact (hz.2 (Or.inl rfl)).elim
      | pos => exact (hz.2 (Or.inr rfl)).elim
      | point l t =>
        have he : (DoubleJones.Space.point k y : TychonoffCorkscrew.Space) = .point l t :=
          congrArg ordinary hh
        exact he.symm ▸ hzV
  refine ⟨copy i z, hz.1, O ∩ Eᶜ, (hO.inter he.isClosed.isOpen_compl).mem_nhds ⟨hzo, hz.2⟩, ?_⟩
  rintro a ⟨⟨ha, hne⟩, has⟩
  obtain ⟨w, rfl⟩ := hsi has
  exact congrArg (copy i) (hw ⟨hVW (ha rfl), has, hne⟩)

private theorem isolate_in_finite_copies (F : Finset OmegaOne) {s : Set Space}
    (hs : s.Nonempty) (hsub : s ⊆ ⋃ i ∈ F, range (copy i)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  induction F using Finset.induction_on generalizing s with
  | empty => exact (hs.ne_empty (by simpa using hsub)).elim
  | insert i F _ ih =>
    by_cases h : s ⊆ range (copy i)
    · exact isolate_in_copy i hs h
    have hsub' : s \ range (copy i) ⊆ ⋃ j ∈ F, range (copy j) := by
      intro y hy
      obtain ⟨j,hj,hg⟩ := mem_iUnion₂.mp (hsub hy.1)
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (hy.2 hg).elim
      · exact mem_iUnion₂.mpr ⟨j,hj,hg⟩
    obtain ⟨x,hx,U,hu,hsU⟩ := ih (sdiff_nonempty.mpr h) hsub'
    refine ⟨x, hx.1, U ∩ (range (copy i))ᶜ, inter_mem hu
      ((isClosedMap_copy i).isClosed_range.isOpen_compl.mem_nhds hx.2), ?_⟩
    exact fun _ hz ↦ hsU ⟨hz.1.1, hz.2, hz.1.2⟩

/-- Every compact subspace of the condensed corkscrew is scattered. -/
theorem scatteredSpace_of_isCompact {K : Set Space} (hK : IsCompact K) : ScatteredSpace K := by
  classical
  let F := (finite_indices_of_isCompact hK).toFinset
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  have hsub : ((↑) : K → Space) '' s ⊆ ⋃ i ∈ F, range (copy i) := by
    rintro _ ⟨a, _, rfl⟩
    exact mem_iUnion₂.mpr ⟨a.val.index,
      (by simpa [F] using mem_image_of_mem Space.index a.property),
      ordinary a.val, rfl⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, U, hu, hUs⟩ := isolate_in_finite_copies F (hs.image _) hsub
  exact ⟨a, ha, Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu,
    fun b hb ↦ Subtype.ext (hUs ⟨hb.1, mem_image_of_mem _ hb.2⟩)⟩

/-- Every path in the condensed corkscrew is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let K := range p
  let _ := scatteredSpace_of_isCompact (isCompact_range p.continuous)
  let q (t : unitInterval) : K := ⟨p t, mem_range_self t⟩
  have hq : Continuous q := p.continuous.subtype_mk _
  have hs := (isPreconnected_range hq).subsingleton
  have he := congrArg Subtype.val (hs (mem_range_self (f := q) 0) (mem_range_self (f := q) 1))
  simpa [q] using he

end TopologyByExample.HewittCondensedCorkscrew

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.HyperKannan
section _Consolidated_005

/-!
# A hyperconnected Kannan space

Keep the nonempty open sets containing many entire odd layers, measured
by the product filter of two incomparable ultrafilters. The new topology
has the same continuous self-maps as the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.HyperKannan

open Kannan Kannan.Space

/-- The product filter from two distinct roots. -/
def G : Filter (D × D) := (u 0 [] : Filter D) ×ˢ (u 1 [] : Filter D)

instance : G.NeBot := by unfold G; infer_instance

/-- Encode pairs of letters by odd integers. -/
def index (p : D × D) : ℤ := 2 * reindex (D × D) ℤ p + 1

/-- The pair indexing the layer at an odd node, with arbitrary values elsewhere. -/
def read : Kannan.Space → D × D
  | .pt i _ => (reindex (D × D) ℤ).symm ((i - 1) / 2)
  | _ => default

private theorem read_layer {p : D × D} {x : Kannan.Space} (h : x ∈ layer (index p)) :
    read x = p := by
  obtain ⟨y, rfl⟩ := h
  simp only [read, index, add_sub_cancel_right, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
      mul_div_cancel_left₀, Equiv.symm_apply_apply]

private theorem no_map (i : ℤ) (x : Node) (g : D → D × D)
    (hg : Tendsto g (u i x : Filter D) G) : False := by
  by_cases he : pt i x = pt 0 []
  · apply u_ne (show pt i x ≠ pt 1 [] by simp [he]) (Prod.snd ∘ g)
    exact Ultrafilter.eq_of_le (tendsto_snd.comp hg)
  apply u_ne he (Prod.fst ∘ g)
  exact Ultrafilter.eq_of_le (tendsto_fst.comp hg)

/-- The points of the coarser topology. -/
def Space := Kannan.Space

/-- The original point set identified with the new one. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

instance : Nontrivial Space := old.injective.nontrivial
instance : Countable Space := old.surjective.countable

/-- A nonempty open set must contain whole layers on a filter-large set. -/
structure Open (U : Set Space) : Prop where
  /-- Openness in the original topology. -/
  orig : IsOpen (old ⁻¹' U)
  /-- The additional condition on odd layers. -/
  full : U.Nonempty → ∀ᶠ p in G, layer (index p) ⊆ old ⁻¹' U

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ subset_univ _⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.orig.inter hv.orig, ?_⟩
    rintro ⟨z, hz, hz'⟩
    filter_upwards [hu.full ⟨z, hz⟩, hv.full ⟨z, hz'⟩] with p h h'
    exact subset_inter h h'
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).orig
    rintro ⟨z, U, hu, hz⟩
    exact ((hs _ hu).full ⟨z, hz⟩).mono fun _ h ↦ h.trans (preimage_mono (subset_sUnion_of_mem hu))

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

/-- All nonempty opens share an odd layer in pairs. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv hne hne' ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := (((op.mp hu).full (hne.mono inter_subset_right)).and
    ((op.mp hv).full (hne'.mono inter_subset_right))).exists
  exact ⟨old (pt (index p) []), trivial, hp (mem_range_self _), hp' (mem_range_self _)⟩

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  refine op.mpr ⟨?_, fun _ ↦ ?_⟩
  · have he : old ⁻¹' {z} = {old.symm z} := by ext; simp only [mem_preimage, mem_singleton_iff,
      Equiv.eq_symm_apply]
    rw [preimage_compl, he]
    exact isOpen_compl_singleton
  have h : ∀ᶠ p in G, (read (old.symm z)).1.1 < p.1.1 :=
    tendsto_fst.eventually (late 0 [] _)
  filter_upwards [h] with p hp x hx
  intro he
  have e : old x = z := he
  rw [← e, Equiv.symm_apply_apply, read_layer hx] at hp
  exact lt_irrefl _ hp

private def extra (S : Set (D × D)) := ⋃ p ∈ S, layer (index p)

private theorem read_extra {S : Set (D × D)} {x : Kannan.Space}
    (h : x ∈ extra S) : read x ∈ S := by
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp h
  exact (read_layer hx).symm ▸ hp

private theorem enlarge {V : Set Kannan.Space} (hv : IsOpen V) {S : Set (D × D)}
    (hs : S ∈ G) : IsOpen (old.symm ⁻¹' (V ∪ extra S)) := by
  apply op.mpr
  have e : old ⁻¹' (old.symm ⁻¹' (V ∪ extra S)) = V ∪ extra S := by ext; simp only [preimage_union,
      Equiv.preimage_symm_preimage, mem_union]
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [e]
    exact hv.union (isOpen_biUnion fun p _ ↦ odd_open (by unfold index; omega))
  rw [e]
  filter_upwards [hs] with p hp x hx
  exact .inr (mem_iUnion₂.mpr ⟨p, hp, hx⟩)

private theorem test {ι : Type} {l : Filter ι} [l.IsCountablyGenerated]
    {V : Set Kannan.Space} (A : ι → Set Kannan.Space)
    (h : ∀ S ∈ G, ∀ᶠ i in l, A i ⊆ V ∪ extra S) : ∀ᶠ i in l, A i ⊆ V := by
  by_contra hn
  obtain ⟨w, hw, hbad⟩ := exists_seq_forall_of_frequently
    (show ∃ᶠ i in l, ¬ A i ⊆ V from not_eventually.mp hn)
  choose a ha hv using fun n ↦ not_subset.mp (hbad n)
  have ht : Tendsto (fun n ↦ read (a n)) atTop G := by
    intro S hs
    apply mem_map.mpr
    filter_upwards [hw.eventually (h S hs)] with n h'
    exact read_extra ((h' (ha n)).resolve_left (hv n))
  have hrow : Tendsto (fun d : D ↦ d.1) (u 0 [] : Filter D) atTop :=
    tendsto_atTop.2 fun n ↦ (late 0 [] n).mono fun _ h ↦ h.le
  exact no_map 0 [] _ (ht.comp hrow)

private theorem original {f : Space → Space} (hf : Continuous f) :
    Continuous (old.symm ∘ f ∘ old) := by
  apply continuous_def.mpr
  intro V hv
  let g := old.symm ∘ f ∘ old
  have ho (S) (hs : S ∈ G) : Kannan.Admissible (g ⁻¹' (V ∪ extra S)) :=
    Kannan.open_iff.mp (op.mp ((enlarge hv hs).preimage hf)).orig
  apply Kannan.open_iff.mpr
  constructor
  · intro i x hx
    by_contra hn
    have hn' : ∀ᶠ d in (u i x : Filter D), g (pt i (d :: x)) ∉ V :=
      Ultrafilter.compl_mem_iff_notMem.mpr hn
    apply no_map i x (fun d ↦ read (g (pt i (d :: x))))
    intro S hs
    apply mem_map.mpr
    filter_upwards [hn', (ho S hs).tree i x (.inl hx)] with d hd hd'
    exact read_extra (hd'.resolve_left hd)
  · intro i hi x hx hm s
    have : (cofinite : Filter Branch).IsCountablyGenerated := by
      rw [← (reindex Branch ℕ).injective.comap_cofinite_eq, Nat.cofinite_eq_atTop]
      infer_instance
    let A (b : Branch) := (g ∘ pt (adj i s)) '' {y | arm (port s x) b y}
    refine (test (l := cofinite) (V := V) A ?_).mono fun _ h y hy ↦ h (mem_image_of_mem _ hy)
    intro S hs
    filter_upwards [(ho S hs).bridge i hi x hx (.inl hm) s] with b hb
    rintro _ ⟨y, hy, rfl⟩
    exact hb y hy
  · intro hx
    refine (test (l := atBot) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).lower (.inl hx)] with i hi
    exact range_subset_iff.mpr hi
  · intro hx
    refine (test (l := atTop) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).upper (.inl hx)] with i hi
    exact range_subset_iff.mpr hi

/-- The coarsening introduces no new continuous self-maps. -/
theorem rigid (f : Space → Space) (hf : Continuous f) :
    f = id ∨ ∃ z, ∀ x, f x = z := by
  rcases Kannan.rigid _ (original hf) with he | ⟨t, ht⟩
  · exact .inl (funext fun x ↦ by simpa using congrArg old (congrFun he (old.symm x)))
  exact .inr ⟨old t, fun x ↦ by simpa using congrArg old (ht (old.symm x))⟩

/-- A countable list of maps suffices. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end TopologyByExample.HyperKannan

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.BranchFan
section _Consolidated_006

/-!
# The countably branching fan

The nodes of a countably branching tree are isolated. All branches converge
to one additional point. Deleting the minimal nodes outside each compact
set gives a k-cover which cannot be thinned to a countable k-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BranchFan

/-- Write words with the most recently chosen letter first. -/
abbrev Node := List ℕ

/-- The tree and its single limit point. -/
inductive Space
  | pt (s : Node)
  | tip

open Space

instance : Nontrivial Space := ⟨pt [], tip, by simp⟩

instance : Countable Space := by
  let f : Space → Option Node
    | pt x => some x
    | tip => none
  exact Function.Injective.countable (f := f) (by
    intro a b h
    cases a <;> cases b <;> simp_all [f])

/-- Each step adds a single letter. -/
def Branch (s : ℕ → Node) : Prop := ∀ n, ∃ a, s (n+1) = a :: s n

private theorem grows {s : ℕ → Node} (h : Branch s) {i j : ℕ} (hij : i < j) :
    s i <:+ s j ∧ (s i).length < (s j).length := by
  induction j, hij using Nat.le_induction with
  | base =>
    obtain ⟨a, ha⟩ := h i
    rw [ha]
    exact ⟨List.suffix_cons _ _, by simp⟩
  | succ j _ ih =>
    obtain ⟨a, ha⟩ := h j
    rw [ha]
    exact ⟨ih.1.trans (List.suffix_cons _ _), by simpa using ih.2.le⟩

instance : TopologicalSpace Space where
  IsOpen U := tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U
  isOpen_univ := fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter U V hu hv h s hs := (hu h.1 s hs).and (hv h.2 s hs)
  isOpen_sUnion U hu h s hs := by
    obtain ⟨V, hv, ht⟩ := mem_sUnion.mp h
    exact ((hu V hv) ht s hs).mono fun _ hm ↦ mem_sUnion.mpr ⟨_, hv, hm⟩

/-- Neighbourhoods of the tip contain tails of all branches. -/
theorem open_iff {U : Set Space} :
    IsOpen U ↔ tip ∈ U → ∀ s, Branch s → ∀ᶠ n in atTop, pt (s n) ∈ U := Iff.rfl

private theorem tendsto {s : ℕ → Node} (h : Branch s) :
    Tendsto (pt ∘ s) atTop (𝓝 tip) :=
  tendsto_nhds.mpr fun _ ho ht ↦ (open_iff.mp ho) ht s h

private theorem closed_antichain (A : Set Space)
    (h : ∀ s t : Node, pt s ∈ A → pt t ∈ A → s <:+ t → ¬s.length < t.length) :
    IsClosed A := by
  refine isOpen_compl_iff.mp (open_iff.mpr ?_)
  intro _ s hs
  by_cases he : ∃ i, pt (s i) ∈ A
  · obtain ⟨i, hi⟩ := he
    filter_upwards [eventually_gt_atTop i] with j hj
    exact fun hm ↦ h _ _ hi hm (grows hs hj).1 (grows hs hj).2
  exact Eventually.of_forall fun i hp ↦ he ⟨i, hp⟩

instance : T1Space Space := by
  constructor
  intro x
  apply closed_antichain
  intro s t hs ht
  have he : s = t := pt.inj (hs.trans ht.symm)
  simp only [he, List.suffix_rfl, lt_self_iff_false, not_false_eq_true, imp_self]

instance : AlmostDiscreteSpace Space := by
  refine ⟨tip, ?_, ?_⟩
  · intro h
    have hb : Branch (fun n ↦ List.replicate n 0) :=
      fun n ↦ ⟨0, List.replicate_succ⟩
    obtain ⟨n, hn⟩ := ((open_iff.mp h) (mem_singleton _) _ hb).exists
    simp only [mem_singleton_iff, reduceCtorEq] at hn
  rintro (s | _) h
  · exact open_iff.mpr (by simp)
  exact (h rfl).elim

private theorem missing_child {K : Set Space} (hk : IsCompact K) (s : Node) :
    ∃ a, pt (a :: s) ∉ K := by
  let C := range (fun a ↦ pt (a :: s))
  have hc (A : Set Space) (h : A ⊆ C) : IsClosed A := by
    apply closed_antichain
    intro x y hx hy
    obtain ⟨a, ha⟩ := h hx
    obtain ⟨b, hb⟩ := h hy
    rw [← pt.inj ha, ← pt.inj hb]
    simp only [List.length_cons, lt_self_iff_false, not_false_eq_true, implies_true]
  have hd : IsDiscrete C := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun A h ↦ ⟨A, hc _ h, inter_eq_self_of_subset_left h⟩
  have hi : C.Infinite := infinite_range_of_injective fun _ _ he ↦ by simpa only [pt.injEq,
      List.cons.injEq, and_true] using he
  by_contra! hall
  exact hi ((hk.of_isClosed_subset (hc _ Subset.rfl) (range_subset_iff.mpr hall)).finite hd)

/-- Remove exactly the minimal nodes outside the compact set. -/
private def neighbourhood (K : Set Space) : Set Space := insert tip
  {p | ∃ s, p = pt s ∧ (pt s ∈ K ∨ ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K)}

private theorem node_mem {s : Node} {K : Set Space} :
    pt s ∈ neighbourhood K ↔ pt s ∈ K ∨
      ∃ t : Node, t <:+ s ∧ t.length < s.length ∧ pt t ∉ K := by
  simp only [neighbourhood, mem_insert_iff, reduceCtorEq, mem_ofPred_eq, pt.injEq, exists_eq_left',
      false_or]

private theorem neighbourhood_open (K : Set Space) : IsOpen (neighbourhood K) := by
  apply isClosed_compl_iff.mp
  apply closed_antichain
  intro s t hs ht hst hlt
  exact ht (node_mem.mpr (.inr ⟨s, hst, hlt, fun h ↦ hs (node_mem.mpr (.inl h))⟩))

private theorem escape (K : ℕ → Set Space) (hk : ∀ n, IsCompact (K n)) :
    ∃ A : Set Space, IsCompact A ∧ ∀ n, ¬A ⊆ neighbourhood (K n) := by
  choose d hd using fun n s ↦ missing_child (hk n) s
  let s : ℕ → Node := Nat.rec [] fun n x ↦ d n x :: x
  have hs : Branch s := fun n ↦ ⟨d n (s n), rfl⟩
  refine ⟨_, (tendsto hs).isCompact_insert_range, fun n hn ↦ ?_⟩
  have ha (i : ℕ) := node_mem.mp (hn (Or.inr (mem_range_self i)))
  have h (i : ℕ) (t : Node) (ht : t <:+ s i) : pt t ∈ K n := by
    induction i generalizing t with
    | zero =>
      have he : t = [] := by simpa only [Nat.rec_zero, List.suffix_nil, s] using ht
      rw [he]
      simpa only [Nat.rec_zero, List.suffix_nil, List.length_nil, not_lt_zero, false_and,
          and_false, exists_const, or_false, s] using ha 0
    | succ i ih =>
      obtain ⟨a, he⟩ := hs i
      rw [he] at ht
      rcases List.suffix_cons_iff.mp ht with rfl | h'
      · rcases ha (i+1) with h' | ⟨y, hy, hy', hy''⟩
        · exact he ▸ h'
        rw [he] at hy hy'
        rcases List.suffix_cons_iff.mp hy with rfl | h''
        · exact (lt_irrefl _ hy').elim
        exact (hy'' (ih _ h'')).elim
      exact ih _ h'
  exact hd n (s n) (h (n+1) (s (n+1)) (by rfl))

/-- The neighbourhoods obtained by removing minimal omitted nodes form a k-cover,
but a single branch defeats any countable selection. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space := by
  intro h
  let U := neighbourhood '' {K | IsCompact K}
  have cover : CoverGames.Covers .compact U := by
    intro K hk
    refine ⟨_, ⟨K, hk, rfl⟩, ?_⟩
    rintro (s | _) hs
    · exact node_mem.mpr (.inl hs)
    exact mem_insert _ _
  have hu : CoverGames.Legal .compact U := by
    refine ⟨⟨_, ∅, isCompact_empty, rfl⟩, ?_, ?_, cover⟩
    · rintro _ ⟨K, _, rfl⟩
      exact neighbourhood_open _
    rintro _ ⟨K, hk, he⟩
    obtain ⟨A, _, ha⟩ := escape (fun _ ↦ K) (fun _ ↦ hk)
    exact ha 0 (he.symm ▸ subset_univ A)
  obtain ⟨V, hv, hc, hf⟩ := h.out U hu
  obtain ⟨v, hm, _⟩ := hf _ isCompact_empty
  have : Nonempty V := ⟨⟨v, hm⟩⟩
  have : Countable V := hc
  obtain ⟨e, he⟩ := exists_surjective_nat V
  choose K hk heq using fun n ↦ hv (e n).property
  obtain ⟨A, ha, hn⟩ := escape K hk
  obtain ⟨w, hw, hs⟩ := hf _ ha
  obtain ⟨n, hn'⟩ := he ⟨w, hw⟩
  exact hn n (by rw [heq, hn']; exact hs)

end TopologyByExample.BranchFan

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.KannanBranches
section _Consolidated_007

/-!
# The Kannan–Rajagopalan–Hart space with a branching fan of roots

Refine the topology at the upper end on the nonnegative roots only.
The propagation argument from KannanPropagation still works since an
open set meeting a layer meets it at a nonroot. The nonnegative roots
and the upper end now form a closed subspace failing the k-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

namespace CoverGames

/-- Extend a relative open set by including all points outside the closed subspace. -/
theorem kLindelof_closed {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) (h : CountableSubcover .compact Y) :
    CountableSubcover .compact X := by
  constructor
  intro U hu
  let enlarge (A : Set X) := (f '' Aᶜ)ᶜ
  have back (A) : f ⁻¹' enlarge A = A := by
    simp only [preimage_compl, hf.injective.preimage_image, compl_compl, enlarge]
  have hl : Legal .compact (enlarge '' U) := by
    refine ⟨hu.1.image _, ?_, ?_, ?_⟩
    · rintro _ ⟨A, ha, rfl⟩
      exact (hf.isClosedMap _ (hu.2.1 _ ha).isClosed_compl).isOpen_compl
    · rintro _ ⟨A, ha, he⟩
      have hu' := back A
      rw [he, preimage_univ] at hu'
      exact hu.2.2.1 (by simp) (hu'.symm ▸ ha)
    intro K hk
    obtain ⟨A, ha, hs⟩ := hu.2.2.2 _ (hf.isCompact_preimage hk)
    refine ⟨_, mem_image_of_mem _ ha, ?_⟩
    rintro _ h ⟨x, hx, rfl⟩
    exact hx (hs h)
  obtain ⟨V, hv, hc, cover⟩ := h.out _ hl
  refine ⟨Set.preimage f '' V, ?_, hc.image _, ?_⟩
  · rintro _ ⟨B, hb, rfl⟩
    obtain ⟨A, ha, rfl⟩ := hv hb
    rwa [show Set.preimage f (enlarge A) = A from back A]
  intro K hk
  obtain ⟨A, ha, hs⟩ := cover _ ((show IsCompact K from hk).image hf.continuous)
  exact ⟨_, mem_image_of_mem _ ha, image_subset_iff.mp hs⟩

end CoverGames

namespace KannanBranches

open Kannan Kannan.Space

/-- A numbering of the finite words. -/
def index := Kannan.reindex BranchFan.Node ℕ

/-- The fan points viewed in the original space. -/
def place : BranchFan.Space → Kannan.Space
  | .tip => top
  | .pt s => pt (index s) []

private theorem place_injective : Function.Injective place := by
  rintro (s | _) (t | _) h <;>
    simp only [place, pt.injEq, Nat.cast_inj, index.injective.eq_iff, and_true,
      BranchFan.Space.pt.injEq, reduceCtorEq] at *
  exact h

/-- The refined space has the same points. -/
def Space := Kannan.Space

/-- The identity on the underlying set. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

/-- The nonnegative roots and the positive end. -/
def embed : BranchFan.Space → Space := old ∘ place

instance : Countable Space := old.surjective.countable
instance : Nontrivial Space := old.injective.nontrivial

/-- Only the requirement on the nonnegative roots at the positive end changes. -/
structure Open (U : Set Space) : Prop where
  /-- Unchanged topology away from the upper end. -/
  away : IsOpen ((old ⁻¹' U) ∩ {top}ᶜ)
  /-- All sufficiently late nonroots still belong. -/
  high : old top ∈ U → ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], old (pt i x) ∈ U
  /-- On the nonnegative roots use the branching fan condition. -/
  roots : IsOpen (embed ⁻¹' U)

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨by simp,
    fun _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial, isOpen_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨?_, fun ht ↦ ?_, hu.roots.inter hv.roots⟩
    · rw [preimage_inter, inter_inter_distrib_right]
      exact hu.away.inter hv.away
    filter_upwards [hu.high ht.1, hv.high ht.2] with i hi hj
    exact fun x hx ↦ ⟨hi x hx, hj x hx⟩
  isOpen_sUnion U hu := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion, iUnion_inter]
      simp_rw [iUnion_inter]
      exact isOpen_biUnion fun V hv ↦ (hu _ hv).away
    · rintro ⟨V, hv, ht⟩
      exact ((hu _ hv).high ht).mono fun i hi x hx ↦ mem_sUnion_of_mem (hi x hx) hv
    rw [preimage_sUnion]
    exact isOpen_biUnion fun V hv ↦ (hu _ hv).roots

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

private theorem project_cont : Continuous old.symm := by
  refine continuous_def.mpr fun U hu ↦ op.mpr ⟨hu.inter isOpen_compl_singleton,
    fun ht ↦ ((open_iff.mp hu).upper ht).mono fun _ hi x _ ↦ hi x, BranchFan.open_iff.mpr ?_⟩
  intro ht s hs
  have hinj : Function.Injective s :=
    (strictMono_nat_of_lt_succ (f := fun n ↦ (s n).length) fun n ↦
      (BranchFan.grows hs (Nat.lt_succ_self n)).2).injective.of_comp
  have he := (show Tendsto (Nat.cast : ℕ → ℤ) atTop atTop from
    tendsto_natCast_atTop_atTop).comp (index.injective.comp hinj).nat_tendsto_atTop
  exact (he.eventually ((open_iff.mp hu).upper ht)).mono fun n hn ↦ hn []

instance : T2Space Space := T2Space.of_injective_continuous old.symm.injective project_cont

/-- On the nonnegative roots the fan is a closed subspace. -/
theorem closed_embedding : IsClosedEmbedding embed := by
  have hi : Function.Injective embed := old.injective.comp place_injective
  refine .of_continuous_injective_isClosedMap
    (continuous_def.mpr fun U hu ↦ (op.mp hu).roots) hi ?_
  intro A ha
  have miss {i : ℤ} {x : Node} (h : x ≠ [] ∨ i < 0) : old (pt i x) ∉ embed '' A := by
    rintro ⟨s, _, he⟩
    have he' : place s = pt i x := old.injective he
    cases s with
    | tip => cases he'
    | pt t =>
      obtain ⟨rfl, rfl⟩ := pt.inj he'
      simp only [ne_eq, not_true_eq_false, false_or] at h
      omega
  refine isOpen_compl_iff.mp (op.mpr ⟨open_iff.mpr ⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩)
  · exact fun i x _ ↦ Eventually.of_forall fun d ↦
      ⟨miss (.inl (by simp)), by simp⟩
  · intro i _ x _ _ s
    refine Eventually.of_forall fun b y hy ↦ ⟨miss (.inl ?_), by simp⟩
    rintro rfl
    simp only [arm, List.suffix_nil, reduceCtorEq] at hy
  · intro _
    filter_upwards [eventually_lt_atBot (0 : ℤ)] with i hi
    exact fun _ ↦ ⟨miss (.inr hi), by simp⟩
  · exact fun h ↦ (h.2 rfl).elim
  · exact fun _ ↦ Eventually.of_forall fun _ _ h ↦ miss (.inl h)
  rw [preimage_compl, hi.preimage_image]
  exact ha.isOpen_compl

/-- A k-cover witnessing the failure on the fan obstructs the same property here. -/
theorem not_kLindelof : ¬ CoverGames.CountableSubcover .compact Space :=
  fun h ↦ BranchFan.not_kLindelof (CoverGames.kLindelof_closed closed_embedding h)

private structure Good (f : Kannan.Space → Kannan.Space) : Prop where
  localAt : ∀ x, x ≠ top → ContinuousAt f x
  high : ∀ U : Set Kannan.Space, IsOpen U → f top ∈ U →
    ∀ᶠ i : ℤ in atTop, ∀ x ≠ [], f (pt i x) ∈ U

variable {f : Kannan.Space → Kannan.Space} {i j : ℤ} {t : Kannan.Space}

private theorem Good.restrict (hf : Good f) {V U : Set Kannan.Space} (hv : IsOpen V)
    (hm : ∀ z ∈ V, z ≠ top) (hu : IsOpen U) : IsOpen (V ∩ f ⁻¹' U) :=
  isOpen_iff_mem_nhds.mpr fun _ hz ↦
    inter_mem (hv.mem_nhds hz.1) (hf.localAt _ (hm _ hz.1) (hu.mem_nhds hz.2))

private theorem Good.moved (hf : Good f) :
    IsOpen {z | z ≠ top ∧ f z ≠ z} := by
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨U, V, hu, hv, hfz, hzv, hd⟩ := t2_separation hz.2
  filter_upwards [isOpen_compl_singleton.mem_nhds hz.1, hv.mem_nhds hzv,
    hf.localAt _ hz.1 (hu.mem_nhds hfz)] with w hw hwv hwu
  exact ⟨hw, fun he ↦ disjoint_left.mp hd (he ▸ hwu) hwv⟩

-- Propagate constant values as in KannanPropagation, with continuity only off the upper end.
private theorem constant_children (hf : Good f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.localAt (pt i x) (by simp)).tendsto.comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

private theorem one_layer (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (him : ∀ z, pt i z ∈ V → f (pt i z) ∈ layer j)
    {z : Node} (hz : pt i z ∈ V) : Patch f i (f (pt i z)) := by
  obtain ⟨y, hy⟩ := him z hz
  rw [← hy]
  refine ⟨{w | pt i w ∈ V ∧ f (pt i w) = pt j y}, ?_, ⟨z, hz, hy.symm⟩,
    fun _ hw ↦ hw.2⟩
  rintro w ⟨hw, he⟩
  have hl := (open_iff.mp hv).tree i w hw
  exact hl.and (constant_children hf he (fun e ↦ hsub _ hw (he.trans e.symm))
    (hl.mono fun _ h' ↦ him _ h'))

private theorem moved_patch (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hmv : ∀ z ∈ V, z ≠ top)
    (hsub : ∀ z ∈ V, f z ≠ z) (h : ∃ x, pt i x ∈ V) :
    ∃ x, pt i x ∈ V ∧ Patch f i (f (pt i x)) := by
  classical
  by_cases hodd : ∃ (z : Node) (k : ℤ), pt i z ∈ V ∧ k % 2 = 1 ∧ f (pt i z) ∈ layer k
  · obtain ⟨z, k, hz, hk, hm⟩ := hodd
    exact ⟨z, hz, one_layer hf (hf.restrict hv hmv (odd_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) (fun _ h' ↦ h'.2) ⟨hz, hm⟩⟩
  by_cases hfin : ∃ (z : Node) (k : ℤ) (y : Node), pt i z ∈ V ∧ f (pt i z) = pt k y
  · obtain ⟨z, k, y, hz, he⟩ := hfin
    have hk : k % 2 = 0 := by
      by_contra hn
      exact hodd ⟨z, k, hz, by omega, y, he.symm⟩
    refine ⟨z, hz, one_layer hf (hf.restrict hv hmv (band_open hk))
      (fun _ h' ↦ hsub _ h'.1) (j := k) ?_ ⟨hz, ?_⟩⟩
    · exact fun a ha ↦ even_image (fun l hl hm ↦ hodd ⟨a, l, ha.1, hl, hm⟩) hk ha.2
    rw [mem_preimage, he]
    exact ⟨by omega, by omega⟩
  push Not at hfin
  obtain ⟨x, hx⟩ := h
  have ends (w : Node) (hw : pt i w ∈ V) : f (pt i w) = top ∨ f (pt i w) = bot := by
    cases he : f (pt i w) with
    | pt k y => exact (hfin w k y hw he).elim
    | top => exact .inl rfl
    | bot => exact .inr rfl
  obtain ⟨b, hn, hb⟩ : ∃ b : Kannan.Space, f (pt i x) ≠ b ∧
      ∀ w, pt i w ∈ V → f (pt i w) ≠ b → f (pt i w) = f (pt i x) := by
    rcases ends x hx with h | h
    · exact ⟨bot, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_right hn).trans h.symm⟩
    exact ⟨top, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_left hn).trans h.symm⟩
  let W := V ∩ f ⁻¹' {b}ᶜ
  have hw : IsOpen W := hf.restrict hv hmv isOpen_compl_singleton
  exact ⟨x, hx, pt i ⁻¹' W, fun _ h' ↦ (open_iff.mp hw).tree _ _ h',
    ⟨x, hx, hn⟩, fun w h' ↦ hb w h'.1 h'.2⟩


private theorem neighbour (hf : Good f) (hi : i % 2 = 1)
    (hj : j = i + 1 ∨ j = i - 1) (h : Patch f i t) :
    ∃ x, pt j x ≠ t ∧ f (pt j x) = t := by
  obtain ⟨A, ha, hn, hh⟩ := h
  obtain ⟨x, hx, hc⟩ := hit_even hi hj ha hn t
  refine ⟨x, hx, ?_⟩
  by_contra he
  obtain ⟨_, hz, y, hy, rfl⟩ := mem_closure_iff_nhds.mp hc _
    (hf.localAt _ (by simp) (isOpen_compl_singleton.mem_nhds he))
  exact hz (hh _ hy)

private theorem joint (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) {a : Kannan.Space} (ha : a = top ∨ a = bot)
    {U W : Set Kannan.Space} (hu : IsOpen U) (hw : IsOpen W)
    (hfa : f a ∈ U) (hwa : a ∈ W) : ∃ z ∈ V, f z ∈ U ∧ z ∈ W := by
  rcases ha with rfl | rfl
  · obtain ⟨i, hi, hi'⟩ := ((hf.high _ hu hfa).and ((open_iff.mp hw).upper hwa)).exists
    obtain ⟨x, hx⟩ := hall i
    obtain ⟨d, hd⟩ := ((open_iff.mp hv).tree i _ hx).exists
    exact ⟨_, hd, hi _ (by simp), hi' _⟩
  obtain ⟨z, ⟨hz, hz'⟩, hzv⟩ := mem_closure_iff_nhds.mp (ends hall).2 _
    (inter_mem (hf.localAt bot (by simp) (hu.mem_nhds hfa)) (hw.mem_nhds hwa))
  exact ⟨z, hzv, hz, hz'⟩

private theorem ends_moved (hf : Good f) {x : Node} (hx : f (pt i x) ≠ pt i x) :
    f top = f (pt i x) ∧ f bot = f (pt i x) := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = f (pt i x) := by
    by_contra hn
    obtain ⟨S, T, hs, ht, hfa, hft, hd⟩ := t2_separation hn
    let V := {z | z ≠ top ∧ f z ≠ z} ∩ f ⁻¹' T
    have hv : IsOpen V := hf.restrict hf.moved (fun _ h ↦ h.1) ht
    have hall : ∀ k : ℤ, ∃ y, pt k y ∈ V := by
      refine all_layers hv ⟨x, ⟨by simp, hx⟩, hft⟩ ?_
      intro k hk hm j hj
      obtain ⟨z, hz, hp⟩ := moved_patch hf hv (fun _ h ↦ h.1.1) (fun _ h ↦ h.1.2) hm
      obtain ⟨w, hw, he⟩ := neighbour hf hk hj hp
      refine ⟨w, ⟨by simp, fun e ↦ hw (e.symm.trans he)⟩, ?_⟩
      change f (pt j w) ∈ T
      rw [he]
      exact hz.2
    obtain ⟨z, hz, hfz,_⟩ := joint hf hv hall ha hs isOpen_univ hfa (mem_univ _)
    exact disjoint_left.mp hd hfz hz.2
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem ends_fixed (hf : Good f) {V : Set Kannan.Space} (hv : IsOpen V)
    (hall : ∀ i : ℤ, ∃ x, pt i x ∈ V) (hfix : ∀ z ∈ V, f z = z) :
    f top = top ∧ f bot = bot := by
  have aux (a : Kannan.Space) (ha : a = top ∨ a = bot) : f a = a := by
    by_contra hn
    obtain ⟨U, W, hu, hw, hfa, hwa, hd⟩ := t2_separation hn
    obtain ⟨z, hz, hfz, hwz⟩ := joint hf hv hall ha hu hw hfa hwa
    exact disjoint_left.mp hd (hfix z hz ▸ hfz) hwz
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

private theorem classify (hf : Good f) : f = id ∨ ∃ t, ∀ z, f z = t := by
  by_cases he : ∀ i x, f (pt i x) = pt i x
  · have hall (i) : ∃ x, pt i x ∈ ({top, bot}ᶜ : Set Kannan.Space) := ⟨[], by simp⟩
    have hend := ends_fixed hf (show IsClosed ({top, bot} : Set Kannan.Space) from
      (finite_singleton bot).insert top |>.isClosed).isOpen_compl hall (by
      rintro (a | a | ⟨i, x⟩) h
      · simp only [mem_compl_iff, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_true,
          not_true_eq_false] at h
      · simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, reduceCtorEq, or_false,
          not_true_eq_false] at h
      exact he _ _)
    left
    funext z
    cases z with
    | top => exact hend.1
    | bot => exact hend.2
    | pt i x => exact he _ _
  push Not at he
  obtain ⟨i, x, hx⟩ := he
  obtain ⟨ht, hb⟩ := ends_moved hf hx
  let t := f (pt i x)
  refine .inr ⟨t, fun z ↦ ?_⟩
  by_contra hn
  let U := {top}ᶜ ∩ f ⁻¹' {t}ᶜ
  have hu : IsOpen U :=
    hf.restrict isOpen_compl_singleton (fun _ h ↦ h) isOpen_compl_singleton
  have fixed : ∀ a ∈ U, f a = a := by
    rintro (a | a | ⟨k, y⟩) ha
    · exact (ha.2 hb).elim
    · exact (ha.1 rfl).elim
    by_contra h
    exact ha.2 ((ends_moved hf h).1.symm.trans ht)
  have hz : z ∈ U := ⟨fun h ↦ hn ((show z = top from h).symm ▸ ht), hn⟩
  obtain ⟨k, _, hk⟩ := odd_meets hu ⟨z, hz⟩
  have hall : ∀ j : ℤ, ∃ y, pt j y ∈ U := by
    refine all_layers hu hk ?_
    intro l hl hm j hj
    have ha : TreeOpen l (pt l ⁻¹' U) := fun _ h ↦ (open_iff.mp hu).tree _ _ h
    obtain ⟨w, hw, hc⟩ := hit_even hl hj ha hm t
    refine ⟨w, by simp, fun e ↦ ?_⟩
    have hmov : pt j w ∈ {z | z ≠ top ∧ f z ≠ z} :=
      ⟨by simp, fun h ↦ hw (h.symm.trans e)⟩
    obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp (closure_mono (image_preimage_subset _ U) hc)
      _ hf.moved hmov
    exact hq.2 (fixed q hq')
  obtain ⟨ht', hb'⟩ := ends_fixed hf hu hall fixed
  exact Kannan.Space.noConfusion (ht'.symm.trans (ht.trans (hb.symm.trans hb')))

/-- As for the original Kannan space, every self-map is constant or the identity. -/
theorem rigid (g : Space → Space) (hg : Continuous g) :
    g = id ∨ ∃ t, ∀ z, g z = t := by
  let f := old.symm ∘ g ∘ old
  have hf : Good f := by
    constructor
    · intro x hx
      apply tendsto_nhds.mpr
      intro U hu hfx
      have ho := op.mp ((hu.preimage project_cont).preimage hg)
      exact mem_of_superset (ho.away.mem_nhds ⟨hfx, hx⟩) inter_subset_left
    intro U hu hft
    exact (op.mp ((hu.preimage project_cont).preimage hg)).high hft
  rcases classify hf with h | ⟨t, h⟩
  · exact .inl h
  exact .inr ⟨old t, h⟩

instance : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end KannanBranches

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.KannanRamp
section _Consolidated_008

/-!
# A contractible space without a multiplication with homotopy unit

At successive integer heights, collapse all labels to a single one. Sliding
one unit forward gives a map through the real line. Near any proposed
homotopy unit, one of the label coordinates would acquire a strict unit,
which is impossible by rigidity of the Kannan–Rajagopalan–Hart space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open scoped unitInterval

namespace TopologyByExample
namespace KannanRamp

/-- The space of labels. -/
abbrev Label := ℕ → Kannan.Space

/-- The distinguished label on the central line. -/
def origin : Label := fun _ ↦ Kannan.Space.bot

/-- An integer interval carries a fresh set of labels. -/
structure Space where
  /-- Real coordinate. -/
  height : ℝ
  /-- Label at the current level. -/
  label : Label

instance : Nontrivial Space := ⟨⟨0, origin⟩, ⟨1, origin⟩, by simp⟩

/-- At the top of the interval all labels collapse to the distinguished one. -/
def chart (x : ℤ × Label × I) : Space :=
  ⟨x.1 + (x.2.2 : ℝ), if x.2.2 = 1 then origin else x.2.1⟩

instance : TopologicalSpace Space := .coinduced chart inferInstance

private def frac (r : ℝ) : I :=
  ⟨r - ⌊r⌋, sub_nonneg.mpr (Int.floor_le r), by linarith [Int.lt_floor_add_one r]⟩

private theorem frac_ne (r : ℝ) : frac r ≠ 1 := by
  intro h
  have : r - ⌊r⌋ = 1 := congrArg Subtype.val h
  linarith [Int.lt_floor_add_one r]

private theorem recover (x : Space) :
    chart (⌊x.height⌋, x.label, frac x.height) = x := by
  cases x with
  | mk r d => simp only [chart, show (frac r : ℝ) = r - ⌊r⌋ from rfl, Int.self_sub_floor,
      Int.floor_add_fract, frac_ne, ↓reduceIte]

/-- The topology is the quotient topology from the labelled intervals. -/
theorem quotient : IsQuotientMap chart :=
  ⟨⟨rfl⟩, fun x ↦ ⟨_, recover x⟩⟩

/-- The height coordinate is continuous. -/
theorem height : Continuous Space.height := by
  rw [quotient.continuous_iff]
  change Continuous (fun z : ℤ × Label × I ↦ (z.1 : ℝ) + (z.2.2 : ℝ))
  exact ((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp continuous_fst).add
    (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))

private def line (r : ℝ) : Space := ⟨r, origin⟩

private theorem line_interval (n : ℤ) : ContinuousOn line (Icc (n : ℝ) (n + 1)) := by
  let u : ℝ → I := fun r ↦ projIcc 0 1 zero_le_one (r - (n : ℝ))
  have hu : Continuous u := continuous_projIcc.comp (continuous_id.sub continuous_const)
  apply (quotient.continuous.comp (continuous_const.prodMk
    (continuous_const.prodMk hu)) : Continuous fun r ↦ chart (n, origin, u r)).continuousOn.congr
  rintro r ⟨hr,hr'⟩
  have h : r - (n : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  simp only [line, comp_apply, chart, projIcc_of_mem zero_le_one h, add_sub_cancel, ite_self, u]

private theorem line_cont : Continuous line := by
  apply continuous_iff_continuousAt.mpr
  intro r
  have h₁ := line_interval (⌊r⌋ - 1)
  have h₂ := line_interval ⌊r⌋
  apply (h₁.union_of_isClosed h₂ isClosed_Icc isClosed_Icc).continuousAt
  have he : ((⌊r⌋ - 1 : ℤ) : ℝ) = (⌊r⌋ : ℝ) - 1 := by push_cast; rfl
  refine Filter.mem_of_superset (Ioo_mem_nhds
    (show (⌊r⌋ : ℝ) - 1 < r by linarith [Int.floor_le r]) (Int.lt_floor_add_one r)) ?_
  rintro z ⟨hz,hz'⟩
  rcases le_total z (⌊r⌋ : ℝ) with h | h
  · exact Or.inl ⟨by linarith, by linarith⟩
  exact Or.inr ⟨h, hz'.le⟩

private def move (t : I) (x : Space) : Space :=
  ⟨x.height + t, if x.height + t < (⌊x.height⌋ : ℝ) + 1 then x.label else origin⟩

private theorem chart_lt {t : I} (ht : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun he ↦ ht (Subtype.ext he)

private theorem floor_chart (n : ℤ) {t : I} (ht : t ≠ 1) :
    ⌊(n : ℝ) + t⌋ = n :=
  Int.floor_eq_iff.mpr ⟨le_add_of_nonneg_right t.property.1,
    add_lt_add_right (chart_lt ht) _⟩

private theorem move_chart (s : I) (n : ℤ) (d : Label) (t : I) :
    move s (chart (n, d, t)) =
      ⟨(n : ℝ) + ((t : ℝ) + s), if (t : ℝ) + s < 1 then d else origin⟩ := by
  by_cases ht : t = 1
  · subst t
    have h : ¬ (1 : ℝ) + s < 1 := by linarith [s.property.1]
    simp only [move, chart, Icc.coe_one, ↓reduceIte, add_assoc, Int.floor_add_one,
        Int.floor_intCast, Int.cast_add, Int.cast_one, add_lt_add_iff_left,
        unitInterval.coe_lt_one, ite_self, h]
  simp only [move, chart, ht, ↓reduceIte, add_assoc, floor_chart n ht, add_lt_add_iff_left]

private theorem move_cont : Continuous (fun p : I × Space ↦ move p.1 p.2) := by
  apply quotient.continuous_lift_prod_right
  let R := I × ℤ × Label × I
  let u : R → ℝ := fun p ↦ (p.2.2.2 : ℝ) + p.1
  have hu : Continuous u :=
    (continuous_subtypeVal.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))).add
      (continuous_subtypeVal.comp continuous_fst)
  apply continuousOn_univ.mp
  rw [show (univ : Set R) = u ⁻¹' Iic 1 ∪ u ⁻¹' Ici 1 from
    (eq_univ_of_forall fun p ↦ le_total (u p) 1).symm]
  apply ContinuousOn.union_of_isClosed _ _ (isClosed_Iic.preimage hu) (isClosed_Ici.preimage hu)
  · let c : R → I := fun p ↦ projIcc 0 1 zero_le_one (u p)
    have hc : Continuous c := continuous_projIcc.comp hu
    let k : R → ℤ × Label × I := fun p ↦ (p.2.1, p.2.2.1, c p)
    have hk : Continuous k := (continuous_fst.comp continuous_snd).prodMk
      ((continuous_fst.comp (continuous_snd.comp continuous_snd)).prodMk hc)
    apply (quotient.continuous.comp hk).continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    have h : (t : ℝ) + s ∈ Icc (0 : ℝ) 1 := ⟨add_nonneg t.property.1 s.property.1, hp⟩
    change move s (chart (n,d,t)) = chart (n,d,projIcc 0 1 zero_le_one ((t : ℝ) + s))
    rw [move_chart, projIcc_of_mem zero_le_one h]
    by_cases he : (t : ℝ) + s < 1
    · have hne : (⟨(t : ℝ) + s, h⟩ : I) ≠ 1 := fun h ↦ he.ne (congrArg Subtype.val h)
      simp only [he, ↓reduceIte, chart, hne]
    simp only [le_antisymm h.2 (not_lt.mp he), lt_self_iff_false, ↓reduceIte, chart, Icc.mk_one]
  · have h : Continuous (fun p : R ↦ line ((p.2.1 : ℝ) + u p)) :=
      line_cont.comp (((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp
        (continuous_fst.comp continuous_snd)).add hu)
    apply h.continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    change move s (chart (n,d,t)) = _
    rw [move_chart, ite_eq_right (not_lt.mpr (show (1 : ℝ) ≤ (t : ℝ) + s from hp))]
    rfl


/-- Sliding one level forward and contracting along the central line. -/
theorem contractible : ContractibleSpace Space := by
  let f : C(Space, Space) := ⟨fun x ↦ line (x.height + 1),
    line_cont.comp (height.add continuous_const)⟩
  have h : (ContinuousMap.id Space).Homotopic f := by
    refine ⟨{
      toFun := fun p ↦ move p.1 p.2
      continuous_toFun := move_cont
      map_zero_left := ?_
      map_one_left := ?_ }⟩
    · rintro ⟨r, d⟩
      simp only [move, Icc.coe_zero, add_zero, Int.lt_floor_add_one, ↓reduceIte,
          ContinuousMap.id_apply]
    rintro ⟨r, d⟩
    have hr := Int.floor_le r
    simp only [move, Icc.coe_one, add_lt_add_iff_right, line, ContinuousMap.coe_mk, Space.mk.injEq,
        ite_eq_right_iff, isEmpty_Prop, not_lt, hr, IsEmpty.forall_iff, and_self, f]
  apply (contractible_iff_id_nullhomotopic Space).mpr
  refine ⟨line 0, h.trans ⟨{
    toFun := fun p ↦ line ((1 - (p.1 : ℝ)) * (p.2.height + 1))
    continuous_toFun := line_cont.comp ((continuous_const.sub
      (continuous_subtypeVal.comp continuous_fst)).mul
      ((height.comp continuous_snd).add continuous_const))
    map_zero_left := fun x ↦ by simp only [Icc.coe_zero, sub_zero, one_mul, ContinuousMap.coe_mk, f]
    map_one_left := fun x ↦ by simp }⟩⟩

private def below (n : ℤ) : Set Space := {x | x.height < (n : ℝ) + 1}

private theorem open_below (n : ℤ) : IsOpen (below n) := isOpen_lt height continuous_const

private def read (n : ℤ) (x : Space) : Label :=
  if ⌊x.height⌋ = n then x.label else origin

private theorem read_cont (n : ℤ) : ContinuousOn (read n) (below n) := by
  rw [quotient.continuousOn_isOpen_iff (open_below n)]
  let A := {x : ℤ × Label × I | x.1 = n}
  have ha : IsClopen A := (isClopen_discrete {n}).preimage continuous_fst
  have h : Continuous (A.piecewise (fun x ↦ x.2.1) (fun _ ↦ origin)) :=
    Continuous.piecewise (by simp [ha.frontier_eq])
      (continuous_fst.comp continuous_snd) continuous_const
  apply h.continuousOn.congr
  rintro ⟨m, d, t⟩ hx
  by_cases ht : t = 1
  · subst t
    have hm : m ≠ n := by
      rintro rfl
      exact lt_irrefl _ (show (m : ℝ) + 1 < m + 1 from hx)
    simp only [comp_apply, read, chart, Icc.coe_one, ↓reduceIte, Int.floor_add_one,
        Int.floor_intCast, ite_self, piecewise, mem_ofPred_eq, hm, A]
  simp only [comp_apply, read, chart, ht, ↓reduceIte, floor_chart m ht, piecewise, mem_ofPred_eq, A]

private def vary (e : Space) (d : Label) : Space := ⟨e.height, d⟩

private theorem vary_cont (e : Space) : Continuous (vary e) := by
  have he : vary e = fun d ↦ chart (⌊e.height⌋, d, frac e.height) :=
    funext fun d ↦ (recover (vary e d)).symm
  rw [he]
  exact quotient.continuous.comp (continuous_const.prodMk
    (continuous_id.prodMk continuous_const))

private theorem free (e : Space) {V : Set Space} (hv : V ∈ 𝓝 e) :
    ∃ i : ℕ, ∀ a : Kannan.Space, vary e (update e.label i a) ∈ V := by
  by_contra! hn
  choose a ha using hn
  have h : Tendsto (fun i : ℕ ↦ update e.label i (a i)) atTop (𝓝 e.label) := by
    apply tendsto_pi_nhds.mpr
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (update_of_ne hi.ne _ _).symm
  have hv' : V ∈ 𝓝 (vary e e.label) := hv
  exact (h.eventually ((vary_cont e).continuousAt hv')).exists.elim fun i hi ↦ ha i hi


/-- The separated labels and the height distinguish any two points. -/
instance : T2Space Space := by
  constructor
  intro x y h
  by_cases he : x.height = y.height
  · have hd : x.label ≠ y.label := by
      intro e
      exact h (by cases x; cases y; congr)
    obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation hd
    let n := ⌊x.height⌋
    have ho := open_below n
    have hr := (continuousOn_open_iff ho).mp (read_cont n)
    refine ⟨_, _, hr A ha, hr B hb, ⟨Int.lt_floor_add_one x.height, ?_⟩, ⟨?_, ?_⟩,
      disjoint_left.mpr fun _ hu hv ↦ disjoint_left.mp hdis hu.2 hv.2⟩
    · simpa [n, read] using hx
    · exact (show y.height < (⌊x.height⌋ : ℝ) + 1 by rw [he]; exact Int.lt_floor_add_one _)
    simpa [n, read, he] using hy
  obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation he
  exact ⟨_, _, ha.preimage height, hb.preimage height, hx, hy, hdis.preimage _⟩

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem unit_tube {e : X} {U : Set X} (hu : IsOpen U) (he : e ∈ U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) :
    ∃ V ∈ 𝓝 e, ∀ x ∈ V, ∀ t, H (t, x) ∈ U := by
  have hs : (univ : Set I) ×ˢ {e} ⊆ H ⁻¹' U := by
    rintro ⟨t,x⟩ ⟨_, hx⟩
    have hxe : x = e := hx
    subst x
    have ht : H (t, e) = H (1, e) := (H.prop' t e rfl).trans (H.prop' 1 e rfl).symm
    change H (t, e) ∈ U
    rw [ht, H.apply_one]
    exact he
  obtain ⟨_, V, _, hv, h₁, h₂, h⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hu.preimage H.continuous) hs
  exact ⟨V, hv.mem_nhds (h₂ rfl), fun x hx t ↦ h ⟨h₁ trivial, hx⟩⟩

private theorem unit_read [TotallyPathDisconnectedSpace Y] {e : X}
    {U : Set X} {r : X → Y} (hr : ContinuousOn r U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) {x : X}
    (hx : ∀ t, H (t, x) ∈ U) : r (f x) = r x := by
  apply TotallyPathDisconnectedSpace.eq_of_joined
  exact ⟨{
    toFun := fun t ↦ r (H (t,x))
    continuous_toFun := hr.comp_continuous
      (H.continuous.comp (continuous_id.prodMk continuous_const)) hx
    source' := congrArg r (H.apply_zero x)
    target' := congrArg r (H.apply_one x) }⟩

/-- Arbitrarily small copies of a totally path disconnected space admitting left inverses
on a fixed neighbourhood of the unit inherit a multiplication with a strict unit. -/
theorem local_unit [TotallyPathDisconnectedSpace Y] (H : HSpace X) {U : Set X}
    (hu : IsOpen U) (he : H.e ∈ U)
    (h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Y, X)) (r : X → Y), ContinuousOn r U ∧
      LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V) :
    ∃ (u : Y) (m : C(Y × Y, Y)), ∀ y, m (u, y) = y ∧ m (y, u) = y := by
  obtain ⟨A, ha, ht⟩ := unit_tube hu he H.eHmul
  obtain ⟨B, hb, hs⟩ := unit_tube hu he H.hmulE
  have hm : H.hmul ⁻¹' U ∈ 𝓝 (H.e, H.e) :=
    (hu.preimage H.hmul.continuous).mem_nhds
      (show H.hmul (H.e, H.e) ∈ U by rw [H.hmul_e_e]; exact he)
  obtain ⟨L, hl, R, hr, hp⟩ := mem_nhds_prod_iff.mp hm
  obtain ⟨i, r, hrc, hi, ⟨u, hu⟩, hsub⟩ := h _
    (inter_mem (inter_mem ha hb) (inter_mem hl hr))
  let m : Y × Y → Y := fun p ↦ r (H.hmul (i p.1, i p.2))
  have hc : Continuous m := hrc.comp_continuous (H.hmul.continuous.comp
    ((i.continuous.comp continuous_fst).prodMk (i.continuous.comp continuous_snd)))
    (fun p ↦ hp ⟨(hsub (mem_range_self p.1)).2.1, (hsub (mem_range_self p.2)).2.2⟩)
  refine ⟨u, ⟨m, hc⟩, fun y ↦ ?_⟩
  change r (H.hmul (i u, i y)) = y ∧ r (H.hmul (i y, i u)) = y
  rw [hu]
  exact ⟨(unit_read hrc H.eHmul (ht _ (hsub (mem_range_self y)).1.1)).trans (hi y),
    (unit_read hrc H.hmulE (hs _ (hsub (mem_range_self y)).1.2)).trans (hi y)⟩

private theorem forbid (u : Kannan.Space) (m : C(Kannan.Space × Kannan.Space, Kannan.Space))
    (hu : ∀ y, m (u, y) = y ∧ m (y, u) = y) : False := by
  have h : ∃ x y : Kannan.Space, x ≠ u ∧ y ≠ u ∧ x ≠ y := by
    cases u with
    | bot => exact ⟨.top, .pt 0 [], by simp⟩
    | top => exact ⟨.bot, .pt 0 [], by simp⟩
    | pt i p => exact ⟨.bot, .top, by simp⟩
  obtain ⟨x, y, hx, hy, hxy⟩ := h
  have hl : m (x, y) = x := by
    rcases Kannan.rigid _ (m.continuous.comp (continuous_const.prodMk continuous_id) :
        Continuous fun z ↦ m (x,z)) with he | ⟨c, hc⟩
    · exact (hx ((hu x).2.symm.trans (congrFun he u))).elim
    exact (hc y).trans ((hc u).symm.trans (hu x).2)
  rcases Kannan.rigid _ (m.continuous.comp (continuous_id.prodMk continuous_const) :
      Continuous fun z ↦ m (z,y)) with he | ⟨c, hc⟩
  · exact hy ((hu y).1.symm.trans (congrFun he u))
  exact hxy (hl.symm.trans ((hc x).trans ((hc u).symm.trans (hu y).1)))

/-- The label factor admits no multiplication with homotopy unit. -/
theorem label_not_hspace : ¬AdmitsHSpaceStructure Kannan.Space := by
  rintro ⟨⟨H⟩⟩
  apply forbid H.e H.hmul
  intro y
  exact ⟨unit_read continuousOn_id H.eHmul (x := y) (U := univ) (fun _ ↦ trivial),
    unit_read continuousOn_id H.hmulE (x := y) (U := univ) (fun _ ↦ trivial)⟩

/-- No point can be a homotopy unit in the labelled line. -/
theorem not_hspace : ¬AdmitsHSpaceStructure Space := by
  rintro ⟨⟨H⟩⟩
  let n := ⌊H.e.height⌋
  suffices h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Kannan.Space, Space)) (r : Space → Kannan.Space),
      ContinuousOn r (below n) ∧ LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V by
    obtain ⟨u, m, hu⟩ := local_unit H (open_below n) (Int.lt_floor_add_one H.e.height) h
    exact forbid u m hu
  intro V hv
  obtain ⟨j, hj⟩ := free H.e hv
  let i (a : Kannan.Space) := vary H.e (update H.e.label j a)
  have hi : Continuous i := by
    apply (vary_cont H.e).comp
    apply continuous_pi
    intro k
    by_cases he : k = j
    · subst k
      simp only [update_self]
      exact continuous_id
    simpa only [ne_eq, he, not_false_eq_true,
        update_of_ne] using (continuous_const (y := H.e.label k) (X := Kannan.Space))
  refine ⟨⟨i, hi⟩, fun x ↦ read n x j, (continuous_apply _).comp_continuousOn (read_cont n),
    fun a ↦ ?_, ⟨H.e.label j, ?_⟩, range_subset_iff.mpr hj⟩
  · simp only [read, vary, ContinuousMap.coe_mk, ↓reduceIte, update_self, i, n]
  simp only [vary, ContinuousMap.coe_mk, update_eq_self, i]

end KannanRamp

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.NovakPartition
section _Consolidated_009

/-!
# Completing the Novák selection to a partition

The first selection avoids its involutive image. A matching argument gives a
second selection with range exactly the unused nonprincipal ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Filter

namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

private theorem inj : Function.Injective chosen :=
  NovakRecursion.points_injective κ aleph0_lt_kappa.le extension
    (fun a ↦ eligible (enumeration a)) (fun a ↦ (cardinal_eligible (enumeration a)).ge)

private def reflect (S : Family) : Family :=
  ⟨extension '' S.val, S.property.1.image _,
    S.property.2.image extension_involutive.injective.injOn⟩

private def first (S : Family) := chosen (enumeration.symm S)

private theorem eligible_first (S : Family) : first S ∈ eligible S := by
  simpa only [first, Equiv.apply_symm_apply] using chosen_mem (enumeration.symm S)

private def forward (S : Family) : ↥(underlyingᶜ) :=
  ⟨extension (first (reflect S)), by
    rintro (h | h)
    · exact (eligible_first (reflect S)).2 (Or.inr ((extension_mem_principals_iff _).mp h))
    · exact disjoint_left.mp selected_disjoint_image h ⟨_, mem_range_self _, rfl⟩⟩

private def backward (p : ↥(underlyingᶜ)) : Family :=
  adjoin ⟨extension p.val, fun h ↦ p.property (Or.inl ((extension_mem_principals_iff _).mp h))⟩

/-- The unused ultrafilters can be assigned bijectively to the countably infinite
subsets so that each is a new closure point of its assigned subset. -/
theorem complement_selection :
    ∃ y : Family ≃ ↥(underlyingᶜ), ∀ S, (y S).val ∈ eligible S := by
  have hf : Function.Injective forward := by
    intro S T he
    have h := extension_involutive.injective (congrArg Subtype.val he)
    have h' := enumeration.symm.injective (inj h)
    exact Subtype.ext (Set.image_injective.mpr extension_involutive.injective
      (congrArg Subtype.val h'))
  have hg : Function.Injective backward := by
    intro p q h
    exact Subtype.ext (extension_involutive.injective (congrArg Subtype.val (adjoin_injective h)))
  have hp : ∀ S, (forward S).val ∈ eligible S := by
    intro S
    have h := eligible_first (reflect S)
    refine ⟨?_, ?_⟩
    · have hc := image_closure_subset_closure_image continuous_extension
        (Set.mem_image_of_mem extension h.1)
      apply closure_mono _ hc
      rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      rwa [extension_involutive]
    · rintro (hs | hs)
      · apply h.2
        exact Or.inl ⟨_, hs, extension_involutive _⟩
      · exact (forward S).property (Or.inl hs)
  have hq : ∀ p : ↥(underlyingᶜ), p.val ∈ eligible (backward p) := by
    intro p
    refine ⟨closure_mono (subset_insert _ principals) (denseRange_pure p.val), ?_⟩
    rintro ((he | h) | h)
    · exact extension_ne p.val he.symm
    · exact p.property (Or.inl h)
    · exact p.property (Or.inl h)
  obtain ⟨f, hbij, h⟩ := Function.Embedding.schroeder_bernstein_of_rel hf hg
    (fun S p ↦ p.val ∈ eligible S) hp hq
  exact ⟨Equiv.ofBijective f hbij, h⟩

/-- Novák's selected part and its complement in the remainder are both indexed by
the countably infinite subsets of the ambient space, with each indexed point
in the closure of its index but outside the index itself. -/
theorem partition_selection :
    ∃ x : Family ≃ ↥selected, ∃ y : Family ≃ ↥(underlyingᶜ),
      ∀ S, (x S).val ∈ eligible S ∧ (y S).val ∈ eligible S := by
  obtain ⟨y, hy⟩ := complement_selection
  let x := enumeration.symm.trans (Equiv.ofInjective chosen inj)
  exact ⟨x, y, fun S ↦ ⟨eligible_first S, hy S⟩⟩

end TopologyByExample.NovakSpace

end
end _Consolidated_009
