/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Product
import Mathlib.Topology.MetricSpace.Completion
public import TopologyByExample.Spaces.SparseTwin034
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.TinyBundle013`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SparseTwin090
section _Consolidated_001

/-!
# `TopologyByExample.Theorems.SparseTwin090`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SeparableCompression
section _Consolidated_001

/-!
# Separable metrizable compressions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample

/-- Some coarser topology on the space is both separable and metrizable. -/
class SeparableCompression (X : Type*) [τ : TopologicalSpace X] : Prop where
  /-- The compression topology and its properties. -/
  exists_topology : ∃ t : TopologicalSpace X, τ ≤ t ∧ @MetrizableSpace X t ∧ @SeparableSpace X t

variable {X Y : Type*} [τ : TopologicalSpace X] [σ : TopologicalSpace Y]

namespace SeparableCompression

private theorem second_countable [MetrizableSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  exact UniformSpace.secondCountable_of_separable X

private theorem of_homeomorph (e : X ≃ₜ Y) [h : SeparableCompression X] :
    SeparableCompression Y := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  let := τ
  let f : Y → X := e.symm
  have hf : Function.Injective f := e.symm.injective
  refine ⟨⟨t.induced e.symm, ?_, ?_⟩⟩
  · rw [← coinduced_le_iff_le_induced, e.symm.coinduced_eq]
    exact ht
  · let : TopologicalSpace X := t
    let : TopologicalSpace Y := t.induced f
    have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
    have := @second_countable X t hm hs
    have := he.isInducing.secondCountableTopology
    exact ⟨he.metrizableSpace, inferInstance⟩

/-- A separable metrizable compression witnesses submetrizability. -/
theorem submetrizable [h : SeparableCompression X] : SubmetrizableSpace X := by
  obtain ⟨t, ht, hm, _⟩ := h.exists_topology
  let := τ
  exact ⟨t, ht, hm⟩

/-- A coarser topology preserves separability. -/
theorem of_separable [h : SubmetrizableSpace X] [SeparableSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  exact ⟨t, ht, hm, @DenseRange.separableSpace X X τ _ t id
    (@Surjective.denseRange X t X id surjective_id) hc⟩

/-- A coarser topology preserves Lindelöfness, which implies separability for metric spaces. -/
theorem of_lindelof [h : SubmetrizableSpace X] [LindelofSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  refine ⟨t, ht, hm, ?_⟩
  have := @LindelofSpace.of_continuous_surjective X X τ t id _ hc surjective_id
  let : TopologicalSpace X := t
  infer_instance

/-- Coding a point by the basic sets containing it gives the continuum bound. -/
theorem cardinality {Z : Type*} [TopologicalSpace Z] [h : SeparableCompression Z] :
    #Z ≤ 𝔠 := by
  obtain ⟨t, _, hm, hs⟩ := h.exists_topology
  let : TopologicalSpace Z := t
  have := @second_countable Z t hm hs
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis Z
  let : Countable B := hB.to_subtype
  let code : Z → Set B := fun x ↦ {U | x ∈ (U : Set Z)}
  have hi : Injective code := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hu, hx, hsub⟩ := hb.mem_nhds_iff.mp (isOpen_compl_singleton.mem_nhds hne)
    exact hsub ((Set.ext_iff.mp hxy ⟨U, hu⟩).mp hx) rfl
  calc
    #Z ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

end SeparableCompression

/-- Existence of a separable metrizable compression is invariant under homeomorphism. -/
theorem Homeomorph.separableCompression_iff (e : X ≃ₜ Y) :
    SeparableCompression X ↔ SeparableCompression Y :=
  ⟨fun _ ↦ SeparableCompression.of_homeomorph e,
    fun _ ↦ SeparableCompression.of_homeomorph e.symm⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SubmetrizableTotallySeparated
section _Consolidated_002

/-!
# Second countable totally separated spaces are submetrizable

Fix a countable basis `B` of a totally separated space `X`. For each pair `(U, V)` of basic open
sets that can be separated by a clopen set (`U ⊆ C`, `V ⊆ Cᶜ`), choose such a clopen set. Two
distinct points are separated by some clopen set `C`, and choosing basic sets `x ∈ U ⊆ C` and
`y ∈ V ⊆ Cᶜ` shows that one of the countably many chosen clopen sets separates them. Their
indicator functions give a continuous injection of `X` into a countable power of `Bool`, and the
topology induced by it is a coarser metrizable topology.

Main result: `TopologyByExample.SecondCountableTotallySeparated.submetrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SecondCountableTotallySeparated

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A second countable totally separated space admits a continuous injection into a metrizable
space. -/
theorem exists_continuous_injective [SecondCountableTopology X] [TotallySeparatedSpace X] :
    ∃ (ι : Type u) (_ : Countable ι) (f : X → ι → Bool), Continuous f ∧ Function.Injective f := by
  classical
  let B := countableBasis X
  have hB : IsTopologicalBasis B := isBasis_countableBasis X
  have : Countable B := (countable_countableBasis X).to_subtype
  let P : B × B → Prop := fun p ↦
    ∃ C : Set X, IsClopen C ∧ (p.1 : Set X) ⊆ C ∧ (p.2 : Set X) ⊆ Cᶜ
  let C : B × B → Set X := fun p ↦ if h : P p then h.choose else ∅
  have hC : ∀ p, IsClopen (C p) := fun p ↦ by
    by_cases h : P p
    · simp only [C, h, dite_true]; exact h.choose_spec.1
    · simp only [C, h, dite_false]; exact isClopen_empty
  refine ⟨B × B, inferInstance, fun x p ↦ (C p).boolIndicator x,
    continuous_pi fun p ↦ (continuous_boolIndicator_iff_isClopen _).mpr (hC p), ?_⟩
  intro x y hxy
  by_contra hne
  obtain ⟨D, hD, hxD, hyD⟩ := exists_isClopen_of_totally_separated hne
  obtain ⟨U, hU, hxU, hUD⟩ := hB.exists_subset_of_mem_open hxD hD.isOpen
  obtain ⟨V, hV, hyV, hVD⟩ := hB.exists_subset_of_mem_open hyD hD.compl.isOpen
  let p : B × B := (⟨U, hU⟩, ⟨V, hV⟩)
  have hP : P p := ⟨D, hD, hUD, hVD⟩
  have hx : x ∈ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.1 hxU
  have hy : y ∉ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.2 hyV
  have := congrFun hxy p
  simp only at this
  rw [mem_iff_boolIndicator] at hx
  rw [mem_iff_boolIndicator, ← this, hx] at hy
  exact hy rfl

/-- A second countable totally separated space is submetrizable. -/
theorem submetrizableSpace [SecondCountableTopology X] [TotallySeparatedSpace X] :
    TopologyByExample.SubmetrizableSpace X := by
  obtain ⟨ι, _, f, hf, hinj⟩ := exists_continuous_injective (X := X)
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let _ : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ hinj).metrizableSpace

end TopologyByExample.SecondCountableTotallySeparated

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BinaryHomotopy
section _Consolidated_002

/-!
# Homotopy groups of disjoint sums

At a point of a clopen retract, the inclusion induces isomorphisms of all positive
homotopy groups. Apply this to both summands, retracting the other to the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology CategoryTheory Function
open scoped unitInterval

universe u

namespace TopologyByExample.CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem fixed {Z : Type*} [TopologicalSpace Z] [PreconnectedSpace Z]
    (i : C(X, Y)) (r : C(Y, X)) (hi : IsClopen (range i)) (hr : LeftInverse r i)
    {x : X} {f : Z → Y} (hf : Continuous f) {z : Z} (hz : f z = i x) (t : Z) :
    i (r (f t)) = f t := by
  have he : f ⁻¹' range i = univ := (hi.preimage hf).eq_univ ⟨z,x,hz.symm⟩
  obtain ⟨a,ha⟩ : f t ∈ range i := (show t ∈ f ⁻¹' range i by rw [he]; trivial)
  rw [← ha, hr a]

private noncomputable def fundamentalEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (i x) where
  toFun := FundamentalGroup.mapOfEq i (rfl : i x = i x)
  invFun := FundamentalGroup.mapOfEq r (hr x)
  left_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hr (γ t)).symm) rfl⟩
  right_inv g := by
    rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
    rcases g with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast
      (by ext t; exact (fixed i r hi hr γ.continuous γ.source t).symm) rfl⟩
  map_mul' := map_mul (FundamentalGroup.mapOfEq i (rfl : i x = i x))

private noncomputable def higherMap (n : ℕ) (i : C(X, Y)) {x : X} {y : Y} (h : i x = y) :
    HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y y :=
  Quotient.map
    (fun f ↦ ⟨i.comp f.val, fun u hu ↦ (congrArg i (f.property u hu)).trans h⟩)
    (fun _ _ ⟨H⟩ ↦ ⟨{
      toContinuousMap := i.comp H.toContinuousMap
      map_zero_left := fun u ↦ congrArg i (H.map_zero_left u)
      map_one_left := fun u ↦ congrArg i (H.map_one_left u)
      prop' := fun s u hu ↦ congrArg i (H.prop' s u hu)
    }⟩)

private theorem loop_eq {n : ℕ} {x : X} {f g : GenLoop (Fin n) X x}
    (he : ∀ u, f.val u = g.val u) : GenLoop.Homotopic f g := by
  have : f = g := Subtype.ext (ContinuousMap.ext he)
  exact this ▸ GenLoop.Homotopic.refl f

private noncomputable def higherEquiv (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) (n : ℕ) (hn : 2 ≤ n) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n Y (i x) where
  toFun := higherMap n i rfl
  invFun := higherMap n r (hr x)
  left_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    apply loop_eq
    intro u
    exact hr _
  right_inv q := by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    have h0 := f.property 0 ⟨⟨0, by omega⟩, Or.inl rfl⟩
    apply loop_eq
    intro u
    exact fixed i r hi hr f.val.continuous h0 u

private noncomputable def leftFG (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (X ⊕ Y) (.inl x) :=
  fundamentalEquiv ⟨Sum.inl, continuous_inl⟩
    ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
    isClopen_range_inl (fun _ ↦ rfl) x

private noncomputable def rightFG (y : Y) :
    FundamentalGroup Y y ≃* FundamentalGroup (X ⊕ Y) (.inr y) :=
  fundamentalEquiv ⟨Sum.inr, continuous_inr⟩
    ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
    isClopen_range_inr (fun _ ↦ rfl) y


omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem sum_forall {P : X ⊕ Y → Prop} {Q : X → Prop} {R : Y → Prop}
    (l : ∀ x, Q x ↔ P (.inl x)) (r : ∀ y, R y ↔ P (.inr y)) :
    (∀ z, P z) ↔ (∀ x, Q x) ∧ (∀ y, R y) :=
  ⟨fun h ↦ ⟨fun x ↦ (l x).mpr (h _), fun y ↦ (r y).mpr (h _)⟩,
    fun h ↦ Sum.rec (fun x ↦ (l x).mp (h.1 x)) (fun y ↦ (r y).mp (h.2 y))⟩

variable {G H : Type*} [Group G] [Group H]

private theorem abelian_of_equiv (e : G ≃* H) (h : ∀ a b : G, a * b = b * a) :
    ∀ a b : H, a * b = b * a := by
  intro a b
  apply e.symm.injective
  rw [map_mul, map_mul, h]

private theorem abelian_iff (e : G ≃* H) :
    (∀ a b : G, a * b = b * a) ↔ (∀ a b : H, a * b = b * a) :=
  ⟨abelian_of_equiv e, abelian_of_equiv e.symm⟩

private theorem fg_iff (e : G ≃* H) : Group.FG G ↔ Group.FG H :=
  ⟨fun _ ↦ Group.fg_of_surjective (f := e.toMonoidHom) e.surjective,
    fun _ ↦ Group.fg_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective⟩

private theorem torsionFree_of_equiv (e : G ≃* H)
    (h : ∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :
    ∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 := by
  intro a n hn ha
  apply e.symm.injective
  rw [map_one]
  exact h _ n hn (by rw [← map_pow, ha, map_one])

private theorem torsionFree_iff (e : G ≃* H) :
    (∀ (a : G) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) ↔
    (∀ (a : H) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1) :=
  ⟨torsionFree_of_equiv e, torsionFree_of_equiv e.symm⟩

private theorem higher_iff (i : C(X, Y)) (r : C(Y, X))
    (hi : IsClopen (range i)) (hr : LeftInverse r i) (x : X) :
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x)) ↔
    (∀ n : ℕ, 2 ≤ n → Subsingleton (HomotopyGroup.Pi n Y (i x))) :=
  forall_congr' fun n ↦ forall_congr' fun hn ↦
    (higherEquiv i r hi hr x n hn).subsingleton_congr


/-- `AbelianFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (X ⊕ Y) ↔
      AbelianFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AbelianFundamentalGroupSpace X ↔
      ∀ (x : X) (a b : FundamentalGroup X x), a * b = b * a :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ abelian_iff (leftFG (Y := Y) x))
    (fun y ↦ abelian_iff (rightFG (X := X) y))

/-- `FiniteFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finiteFundamentalGroup_iff :
    FiniteFundamentalGroupSpace (X ⊕ Y) ↔
      FiniteFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FiniteFundamentalGroupSpace X ↔
      ∀ x : X, Finite (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ Equiv.finite_iff (leftFG (Y := Y) x).toEquiv)
    (fun y ↦ Equiv.finite_iff (rightFG (X := X) y).toEquiv)

/-- `FinitelyGeneratedFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_finitelyGeneratedFundamentalGroup_iff :
    FinitelyGeneratedFundamentalGroupSpace (X ⊕ Y) ↔
      FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : FinitelyGeneratedFundamentalGroupSpace X ↔
      ∀ x : X, Group.FG (FundamentalGroup X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ fg_iff (leftFG (Y := Y) x))
    (fun y ↦ fg_iff (rightFG (X := X) y))

/-- `TorsionFreeFundamentalGroupSpace` is preserved and reflected by disjoint sums. -/
theorem sum_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (X ⊕ Y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : TorsionFreeFundamentalGroupSpace X ↔
      ∀ (x : X) (a : FundamentalGroup X x) (n : ℕ), n ≠ 0 → a ^ n = 1 → a = 1 :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ torsionFree_iff (leftFG (Y := Y) x))
    (fun y ↦ torsionFree_iff (rightFG (X := X) y))

/-- `AsphericalSpace` is preserved and reflected by disjoint sums. -/
theorem sum_aspherical_iff :
    AsphericalSpace (X ⊕ Y) ↔
      AsphericalSpace X ∧ AsphericalSpace Y := by
  have h (X : Type u) [TopologicalSpace X] : AsphericalSpace X ↔
      ∀ (x : X) (n : ℕ), 2 ≤ n → Subsingleton (HomotopyGroup.Pi n X x) :=
        ⟨fun p ↦ p.out, fun p ↦ ⟨p⟩⟩
  simp only [h]
  exact sum_forall (fun x ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inl, continuous_inl⟩
      ⟨Sum.elim id (fun _ ↦ x), continuous_id.sumElim continuous_const⟩
      isClopen_range_inl (fun _ ↦ rfl) x)
    (fun y ↦ higher_iff (Y := X ⊕ Y) ⟨Sum.inr, continuous_inr⟩
      ⟨Sum.elim (fun _ ↦ y) id, continuous_const.sumElim continuous_id⟩
      isClopen_range_inr (fun _ ↦ rfl) y)


/-- The fundamental group of a countable power, with arbitrary basepoint. -/
noncomputable def piNatFundamentalEquiv (x : ℕ → X) :
    FundamentalGroup (ℕ → X) x ≃* ((i : ℕ) → FundamentalGroup X (x i)) where
  toFun g i := FundamentalGroup.fromPath (Path.Homotopic.proj i g.toPath)
  invFun g := FundamentalGroup.fromPath (Path.Homotopic.pi fun i ↦ (g i).toPath)
  left_inv g := congrArg FundamentalGroup.fromPath (Path.Homotopic.pi_proj g.toPath)
  right_inv g := funext fun i ↦ congrArg FundamentalGroup.fromPath
    (Path.Homotopic.proj_pi i fun j ↦ (g j).toPath)
  map_mul' g h := funext fun i ↦ map_mul
    (FundamentalGroup.map ⟨_,continuous_apply i⟩ x) g h

/-- A countable power has abelian fundamental groups exactly when its factor does. -/
theorem piNat_abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (ℕ → X) ↔ AbelianFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a b ↦ ?_⟩
    have H := abelian_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) (fun _ ↦ b)) 0
  · intro h
    exact ⟨fun x ↦ abelian_of_equiv (piNatFundamentalEquiv x).symm
      (fun a b ↦ funext fun i ↦ h.out (x i) (a i) (b i))⟩

/-- A countable power has torsion-free fundamental groups exactly when its factor does. -/
theorem piNat_torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (ℕ → X) ↔ TorsionFreeFundamentalGroupSpace X := by
  constructor
  · intro h
    refine ⟨fun x a n hn ha ↦ ?_⟩
    have H := torsionFree_of_equiv (piNatFundamentalEquiv (fun _ ↦ x)) (h.out _)
    exact congrFun (H (fun _ ↦ a) n hn (funext fun _ ↦ ha)) 0
  · intro h
    exact ⟨fun x ↦ torsionFree_of_equiv (piNatFundamentalEquiv x).symm
      (fun a n hn ha ↦ funext fun i ↦ h.out (x i) (a i) n hn (congrFun ha i))⟩

private theorem sub_fg_power (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  obtain ⟨α,hα,f,hf⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp
    (h.out (fun _ ↦ x))
  have : Countable (FundamentalGroup (ℕ → X) (fun _ ↦ x)) := hf.countable
  have : Countable (ℕ → FundamentalGroup X x) :=
    (piNatFundamentalEquiv (fun _ ↦ x)).surjective.countable
  obtain ⟨g,hg⟩ := exists_surjective_nat (ℕ → FundamentalGroup X x)
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨n,hn⟩ := hg (fun i ↦ if g i i = a then b else a)
  have he := congrFun hn n
  split at he
  next h => exact h.symm.trans he
  next h => exact (h he).elim

/-- Finite generation in the power forces trivial fundamental groups at all basepoints. -/
theorem piNat_fg_trivial (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) :
    FiniteFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace X ∧
      TorsionFreeFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace (ℕ → X) := by
  have hs (x : ℕ → X) : Subsingleton (FundamentalGroup (ℕ → X) x) := by
    have : ∀ i : ℕ, Subsingleton (FundamentalGroup X (x i)) := fun i ↦ sub_fg_power h _
    exact (piNatFundamentalEquiv x).injective.subsingleton
  exact ⟨⟨fun x ↦ by have := sub_fg_power h x; infer_instance⟩,
    ⟨fun x _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x _ _ _ _ ↦ (sub_fg_power h x).elim _ _⟩,
    ⟨fun x ↦ by have := hs x; infer_instance⟩⟩

/-- For a nonempty path connected factor, finite generation in its countable power
forces simple connectedness of the factor. -/
theorem piNat_fg_simplyConnected [Nonempty X] (hp : PathPreconnectedSpace X)
    (h : FinitelyGeneratedFundamentalGroupSpace (ℕ → X)) : SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨⟨inferInstance,hp.joined⟩, fun x p ↦ ?_⟩
  exact Quotient.exact (congrArg FundamentalGroup.toPath
    ((sub_fg_power h x).elim (FundamentalGroup.fromPath ⟦p⟧)
      (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is simply connected exactly when its factor is. -/
theorem piNat_simplyConnected_iff :
    SimplyConnectedSpace (ℕ → X) ↔ SimplyConnectedSpace X := by
  constructor
  · intro h
    have : PathConnectedSpace X :=
      (show Surjective (fun z : ℕ → X ↦ z 0) from fun a ↦ ⟨fun _ ↦ a,rfl⟩).pathConnectedSpace
        (continuous_apply 0)
    have := PathConnectedSpace.nonempty (X := X)
    apply piNat_fg_simplyConnected ⟨PathConnectedSpace.joined⟩
    exact ⟨fun x ↦ inferInstance⟩
  · intro h
    rw [simply_connected_iff_loops_nullhomotopic]
    refine ⟨⟨inferInstance,fun x y ↦ Joined.pi fun i ↦ PathConnectedSpace.joined _ _⟩,
      fun x p ↦ ?_⟩
    have : Subsingleton (FundamentalGroup (ℕ → X) x) :=
      (piNatFundamentalEquiv x).injective.subsingleton
    exact Quotient.exact (congrArg FundamentalGroup.toPath
      (Subsingleton.elim (FundamentalGroup.fromPath ⟦p⟧)
        (FundamentalGroup.fromPath ⟦Path.refl x⟧)))

/-- A countable power is aspherical exactly when its factor is. -/
theorem piNat_aspherical_iff :
    AsphericalSpace (ℕ → X) ↔ AsphericalSpace X := by
  constructor
  · intro h
    refine ⟨fun x n hn ↦ ?_⟩
    let i : C(X,ℕ → X) := ⟨fun a _ ↦ a,continuous_pi fun _ ↦ continuous_id⟩
    let r : C(ℕ → X,X) := ⟨fun z ↦ z 0,continuous_apply 0⟩
    have := h.out (i x) n hn
    have hl : LeftInverse (higherMap n r (rfl : r (i x) = x))
        (higherMap n i (rfl : i x = i x)) := by
      intro q
      exact Quotient.inductionOn q fun _ ↦ rfl
    exact hl.injective.subsingleton
  · intro h
    refine ⟨fun x n hn ↦ ⟨fun p q ↦ ?_⟩⟩
    refine Quotient.inductionOn₂ p q fun f g ↦ ?_
    let proj (f : GenLoop (Fin n) (ℕ → X) x) (i : ℕ) : GenLoop (Fin n) X (x i) :=
      ⟨⟨fun u ↦ f.val u i, (continuous_apply i).comp f.val.continuous⟩,
        fun u hu ↦ congrFun (f.property u hu) i⟩
    have hh (i : ℕ) : GenLoop.Homotopic (proj f i) (proj g i) :=
      Quotient.exact ((h.out (x i) n hn).elim ⟦proj f i⟧ ⟦proj g i⟧)
    exact Quotient.sound ⟨ContinuousMap.HomotopyRel.pi fun i ↦ (hh i).some⟩

end TopologyByExample.CWComplexes
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.FixedPointProduct
section _Consolidated_003

/-!
# Products with the Fixed-Point Property and Retract Reflection of Homotopy Properties

This module establishes:

* `TopologyByExample.fixedPointProperty_prod_of_hyperconnected`: if `X` is a Hausdorff space with
  the fixed-point property and `Y` is a nonempty hyperconnected space (every two nonempty open sets
  intersect) with the fixed-point property, then `X × Y` has the fixed-point property.
* `TopologyByExample.torsionFreeFundamentalGroupSpace_of_retract`: a retract of a space with
  torsion-free fundamental group has torsion-free fundamental group.
* `TopologyByExample.asphericalSpace_of_retract`: a retract of an aspherical space is aspherical.
* Product corollaries `not_torsionFreeFundamentalGroupSpace_prod_left` and
  `not_asphericalSpace_prod_left`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

universe u v

/-- A continuous map from a hyperconnected space into a Hausdorff space is constant. -/
theorem continuous_const_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty)
    {g : Y → X} (hg : Continuous g) (y₁ y₂ : Y) : g y₁ = g y₂ := by
  by_contra hne
  obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
  obtain ⟨y, hyU, hyV⟩ := hhyp (g ⁻¹' U) (g ⁻¹' V) (hUo.preimage hg) (hVo.preimage hg)
    ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
  exact Set.disjoint_left.mp hdisj hyU hyV

/-- If `X` is Hausdorff with the fixed-point property and `Y` is nonempty, hyperconnected, and has
the fixed-point property, then `X × Y` has the fixed-point property. -/
theorem fixedPointProperty_prod_of_hyperconnected {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space X] [hX : FixedPointProperty X] [Nonempty Y] [hY : FixedPointProperty Y]
    (hhyp : ∀ U V : Set Y, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty → (U ∩ V).Nonempty) :
    FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x ↦
    continuous_const_of_hyperconnected hhyp
      (continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id)))
  have hfst : Continuous (fun x : X ↦ (f (x, y₀)).1) :=
    continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const))
  obtain ⟨x₀, hx₀⟩ := hX.out _ hfst
  have hsnd : Continuous (fun y : Y ↦ (f (x₀, y)).2) :=
    continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id))
  obtain ⟨y₁, hy₁⟩ := hY.out _ hsnd
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, y₀)).1 := hconst x₀ y₁ y₀
    _ = x₀ := hx₀

/-- A retract of a space with torsion-free fundamental group has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : TorsionFreeFundamentalGroupSpace Y] : TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let φ₁ : FundamentalGroup X x →* FundamentalGroup Y (i x) :=
    FundamentalGroup.mapOfEq i rfl
  let φ₂ : FundamentalGroup Y (i x) →* FundamentalGroup X x :=
    FundamentalGroup.mapOfEq r (hri x)
  have hcomp : ∀ h : FundamentalGroup X x, φ₂ (φ₁ h) = h := fun h ↦ by
    have h1 := FundamentalGroup.mapOfEq_apply i (rfl : i x = i x) h
    have h2 := FundamentalGroup.mapOfEq_apply r (hri x) (φ₁ h)
    change φ₂ (φ₁ h) = h
    rw [h2, h1]
    rcases h with ⟨p⟩
    refine Quotient.inductionOn p fun γ ↦ ?_
    apply congrArg CategoryTheory.End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl γ).cast (by ext t; exact (hri (γ t)).symm) rfl⟩
  have hφ₁_inj : Function.Injective φ₁ := fun a b hab ↦ by
    have := congrArg φ₂ hab
    rwa [hcomp, hcomp] at this
  apply hφ₁_inj
  rw [map_one]
  refine hY.out (i x) (φ₁ g) n hn ?_
  rw [← map_pow, hgn, map_one]

/-- A retract of an aspherical space is aspherical. -/
theorem asphericalSpace_of_retract {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (hri : ∀ x, r (i x) = x)
    [hY : AsphericalSpace Y] : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  let mapI : HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y (i x) :=
    Quotient.map'
      (fun f ↦ ⟨i.comp f.val, fun t ht ↦ by simp [f.property t ht]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := i.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_zero]
        map_one_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_one]
        prop' := fun s t ht ↦ by
          change i (H (s, t)) = i (f t)
          exact congrArg i (H.prop' s t ht)
      }⟩)
  let mapR : HomotopyGroup.Pi n Y (i x) → HomotopyGroup.Pi n X x :=
    Quotient.map'
      (fun f ↦ ⟨r.comp f.val, fun t ht ↦ by simp [f.property t ht, hri x]⟩)
      (fun f g ⟨H⟩ ↦ ⟨{
        toContinuousMap := r.comp H.toContinuousMap
        map_zero_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_zero]
        map_one_left := fun t ↦ by simp only [GenLoop.coe_coe, ContinuousMap.toFun_eq_coe,
            ContinuousMap.comp_apply, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_one]
        prop' := fun s t ht ↦ by
          change r (H (s, t)) = r (f t)
          exact congrArg r (H.prop' s t ht)
      }⟩)
  have hleft : ∀ q : HomotopyGroup.Pi n X x, mapR (mapI q) = q := fun q ↦ by
    refine Quotient.inductionOn q fun f ↦ ?_
    apply Quotient.sound
    refine ⟨{
      toContinuousMap := ContinuousMap.comp f.val ContinuousMap.snd
      map_zero_left := fun t ↦ by simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.comp_apply,
          ContinuousMap.snd_apply, GenLoop.coe_coe, hri]
      map_one_left := fun t ↦ by simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.comp_apply,
          ContinuousMap.snd_apply, GenLoop.coe_coe]
      prop' := fun s t ht ↦ by
        change f t = r (i (f t))
        exact (hri (f t)).symm
    }⟩
  have hsub := hY.out (i x) n hn
  refine ⟨fun a b ↦ ?_⟩
  rw [← hleft a, ← hleft b]
  exact congrArg mapR (Subsingleton.elim (mapI a) (mapI b))

/-- If `X` does not have torsion-free fundamental group and `Y` is nonempty, then `X × Y` does not
have torsion-free fundamental group. -/
theorem not_torsionFreeFundamentalGroupSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬TorsionFreeFundamentalGroupSpace X) :
    ¬TorsionFreeFundamentalGroupSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (torsionFreeFundamentalGroupSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

/-- If `X` is not aspherical and `Y` is nonempty, then `X × Y` is not aspherical. -/
theorem not_asphericalSpace_prod_left {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [Nonempty Y]
    (hX : ¬AsphericalSpace X) :
    ¬AsphericalSpace (X × Y) := by
  intro hXY
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact hX (asphericalSpace_of_retract
    ⟨fun x ↦ (x, y₀), continuous_id.prodMk continuous_const⟩
    ⟨Prod.fst, continuous_fst⟩ (fun _ ↦ rfl))

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HomogeneousMoreArithmetic
section _Consolidated_004

/-!
# Distinguishing points by intersections of closures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace ArithProgSpace

variable {X : Type*} [TopologicalSpace X] {M : ModulusSet}

private def traps (x y : X) (A : Set X) :=
  ∃ U ∈ 𝓝 x, ∃ V ∈ 𝓝 y, closure U ∩ closure V ⊆ A

private theorem pull {x y : X} {A : Set X} (e : X ≃ₜ X) (h : traps (e x) (e y) A) :
    traps x y (e ⁻¹' A) := by
  obtain ⟨U, hU, V, hV, h⟩ := h
  refine ⟨_, e.continuous.continuousAt.preimage_mem_nhds hU, _,
    e.continuous.continuousAt.preimage_mem_nhds hV, ?_⟩
  rw [← e.preimage_closure, ← e.preimage_closure]
  exact preimage_mono h

private def dominates (x y z : X) := ∀ A, traps x y A → traps x z A

private theorem push {x y z : X} (e : X ≃ₜ X) (h : dominates x y z) :
    dominates (e x) (e y) (e z) := by
  intro A hA
  have ht := h _ (pull e hA)
  have ht' : traps (e.symm (e x)) (e.symm (e z)) (e ⁻¹' A) := by simpa only [
      Homeomorph.symm_apply_apply] using ht
  have he : e.symm ⁻¹' (e ⁻¹' A) = A := by ext; simp only [mem_preimage,
      Homeomorph.apply_symm_apply]
  simpa only [he] using pull e.symm ht'

private def first (M : ModulusSet) := (mk 1 one_pos : ArithProgSpace M)
private def second (M : ModulusSet) := (mk 2 two_pos : ArithProgSpace M)
private def third (M : ModulusSet) := (mk 3 (by decide) : ArithProgSpace M)

private theorem closure_mod {x y : ArithProgSpace M} {a t : ℕ}
    (ht : M.Mem t) (hc : Nat.Coprime t x.val) (hd : t ∣ a) (hx : x ∈ closure (prog a y)) :
    x.val ≡ y.val [MOD t] := by
  obtain ⟨z, hz, hz'⟩ := (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).1 hx t ⟨ht, hc⟩
  exact (mem_prog.mp hz).symm.trans ((mem_prog.mp hz').of_dvd hd)

private theorem forces_coprime {x z : ArithProgSpace M} {t k d m : ℕ}
    (hk : ∀ p : ℕ, p.Prime → p ∣ m → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k)
    (hz : 1 < z.val) (hx : x ∈ closure (prog t (first M))) (hx' : x ∈ closure (prog t z))
    (hd : Nat.Coprime d x.val) : Nat.Coprime d m := by
  refine Nat.coprime_of_dvd fun p hp hpd hpm ↦ ?_
  obtain ⟨ht, ht', hlt⟩ := hk p hp hpm
  have hc := (Nat.Coprime.coprime_dvd_left hpd hd).pow_left k
  have he : 1 ≡ z.val [MOD p ^ k] :=
    (closure_mod ht hc ht' hx).symm.trans (closure_mod ht hc ht' hx')
  rw [Nat.ModEq, Nat.mod_eq_of_lt (hz.trans hlt), Nat.mod_eq_of_lt hlt] at he
  exact hz.ne he

private theorem dominates_of_moduli {y z : ArithProgSpace M} (hz : 1 < z.val)
    (h : ∀ m, M.Mem m → Nat.Coprime m y.val → ∃ t k r : ℕ, M.Mem t ∧ Nat.Coprime t z.val ∧
      (∀ p : ℕ, p.Prime → p ∣ r → M.Mem (p ^ k) ∧ p ^ k ∣ t ∧ z.val < p ^ k) ∧
      ∀ d w, Nat.Coprime d w → Nat.Coprime d r → w ≡ y.val [MOD Nat.gcd d m]) :
    dominates (first M) y z := by
  rintro A ⟨U, hu, V, hv, hA⟩
  obtain ⟨m, ⟨hm, hy⟩, hmV⟩ := (hasBasis_nhds y).mem_iff.1 hv
  obtain ⟨t, k, r, ht, htz, hk, hr⟩ := h m hm hy
  refine ⟨U ∩ prog t (first M), inter_mem hu ((hasBasis_nhds _).mem_of_mem
    ⟨ht, Nat.coprime_one_right _⟩), prog t z, (hasBasis_nhds _).mem_of_mem ⟨ht, htz⟩, ?_⟩
  rintro x ⟨hx, hx'⟩
  refine hA ⟨closure_mono inter_subset_left hx, closure_mono hmV ?_⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds x)).2 fun d ⟨hd, hdx⟩ ↦ ?_
  have hc := forces_coprime hk hz (closure_mono inter_subset_right hx) hx' hdx
  obtain ⟨w, hw, hw', hw''⟩ := exists_pos_modEq_modEq (M.pos hd) (M.pos hm) (hr d x.val hdx hc)
  exact ⟨mk w hw, hw', hw''⟩

private theorem detected {z y : ArithProgSpace M} (h : dominates (third M) y z)
    {k : ℕ} (hk : M.Mem (3 ^ k)) (hy : Nat.Coprime 3 y.val) :
    (if 3 ∣ z.val then 2 else z.val) ≡ y.val [MOD 3 ^ k] := by
  have ht := h (closure (prog (3 ^ k) y))
    ⟨univ, univ_mem, _, (hasBasis_nhds y).mem_of_mem ⟨hk, hy.pow_left k⟩, inter_subset_right⟩
  obtain ⟨U, hu, V, hv, hA⟩ := ht
  obtain ⟨a, ⟨ha, ha3⟩, haU⟩ := (hasBasis_nhds (third M)).mem_iff.1 hu
  obtain ⟨b, ⟨hb, hbz⟩, hbV⟩ := (hasBasis_nhds z).mem_iff.1 hv
  let r := if 3 ∣ z.val then 2 else z.val
  have hr : Nat.Coprime 3 r := by
    dsimp only [r]
    split
    · decide
    · exact Nat.prime_three.coprime_iff_not_dvd.2 ‹_›
  obtain ⟨j, t, ht3, rfl⟩ := Nat.exists_eq_pow_mul_and_not_dvd (M.pos hb).ne' 3 (by decide)
  have htc := Nat.prime_three.coprime_iff_not_dvd.2 ht3
  have hcop : Nat.Coprime (a * t) (3 ^ (k + j)) :=
    (Nat.Coprime.mul_right ha3.symm htc).symm.pow_right _
  have hat : 0 < a * t :=
    Nat.mul_pos (M.pos ha) (Nat.pos_of_ne_zero (fun he ↦ ht3 (he ▸ dvd_zero _)))
  obtain ⟨w, hw, hw0, hwr⟩ := exists_pos_modEq_modEq (u := 0) (v := r) hat
    (show 0 < 3 ^ (k + j) by positivity) (by simp [hcop.gcd_eq_one, Nat.ModEq, Nat.mod_one])
  have hd := Nat.modEq_zero_iff_dvd.mp hw0
  have hwj : w ≡ z.val [MOD 3 ^ j] := by
    by_cases hz : 3 ∣ z.val
    · have hj : j = 0 := by
        by_contra hj
        exact (Nat.prime_three.coprime_iff_not_dvd.mp
          (hbz.coprime_dvd_right hz).symm) ((dvd_pow_self 3 hj).trans (dvd_mul_right _ _))
      simp [hj, Nat.ModEq, Nat.mod_one]
    · simpa [r, hz] using hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_left j k))
  have hwV : mk w hw ∈ closure V := by
    apply closure_mono hbV
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).2 fun d ⟨hd', hdw⟩ ↦ ?_
    have htd : Nat.Coprime d t := hdw.coprime_dvd_right ((dvd_mul_left t a).trans hd)
    have hc : w ≡ z.val [MOD Nat.gcd d (3 ^ j * t)] := by
      rw [Nat.Coprime.gcd_mul_right_cancel_right _ htd.symm]
      exact hwj.of_dvd (Nat.gcd_dvd_right _ _)
    obtain ⟨v, hv, hv', hv''⟩ := exists_pos_modEq_modEq (M.pos hd') (M.pos hb) hc
    exact ⟨mk v hv, hv', hv''⟩
  have hwU : mk w hw ∈ closure U :=
    closure_mono haU (mem_closure_prog_of_dvd (M.pos ha) _ ((dvd_mul_right a t).trans hd))
  have hwk := hwr.of_dvd (pow_dvd_pow 3 (Nat.le_add_right k j))
  exact hwk.symm.trans (closure_mod (x := mk w hw) hk
    ((coprime_iff_of_modEq hwk).mpr (hr.pow_left k))
    dvd_rfl (hA ⟨hwU, hwV⟩))

private theorem golomb_dominates {y z : GolombSpace} (hz : 1 < z.val)
    (h : ∀ m, Nat.Coprime m y.val → Nat.Coprime m z.val) :
    dominates (first golombModuli) y z := by
  apply dominates_of_moduli hz
  intro m hm hy
  refine ⟨m ^ z.val, z.val, m, pow_pos (golombModuli.pos hm) _, (h m hy).pow_left _, ?_, ?_⟩
  · intro p hp hpm
    exact ⟨pow_pos hp.pos _, pow_dvd_pow_of_dvd hpm _,
      Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left hp.two_le _)⟩
  · intro d w _ hc
    simp only [Nat.ModEq, hc.gcd_eq_one, Nat.mod_one]

/-- The Golomb space is not homogeneous. -/
theorem _root_.TopologyByExample.GolombSpace.not_homogeneous : ¬ HomogeneousSpace GolombSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first golombModuli) (third golombModuli)
  let y := e.symm (first golombModuli)
  have hey : e y = first golombModuli := e.apply_symm_apply _
  have hy : 1 < y.val := by
    have hn : y.val ≠ 1 := by
      intro hn
      have h' : y = first golombModuli := val_injective hn
      rw [h', he] at hey
      exact absurd (congrArg val hey) (by decide)
    have := val_pos y
    omega
  let z : GolombSpace := mk (y.val ^ 2) (by positivity)
  have hz : y.val < z.val := by simp only [z, val_mk]; nlinarith
  have hd := push e (golomb_dominates (y := y) (hy.trans hz) fun _ hc ↦ hc.pow_right 2)
  rw [he, hey] at hd
  have hlt : (e z).val < 3 ^ (e z).val :=
    Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_left (by decide) _)
  have h1 : 1 < 3 ^ (e z).val := lt_of_le_of_lt (val_pos _) hlt
  have heq := detected hd (k := (e z).val) (show 0 < 3 ^ (e z).val by positivity) (by decide)
  change _ ≡ 1 [MOD 3 ^ (e z).val] at heq
  have h2 : 2 < 3 ^ (e z).val :=
    lt_of_lt_of_le (show 2 < 3 ^ 1 by decide) (Nat.pow_le_pow_right (by decide) (val_pos _))
  rw [Nat.ModEq, Nat.mod_eq_of_lt (show (if 3 ∣ (e z).val then 2 else (e z).val) < _ by
    split <;> assumption), Nat.mod_eq_of_lt h1] at heq
  split at heq
  · contradiction
  · exact hz.ne (congrArg val (e.injective (hey.trans (val_injective heq).symm)))

private theorem kirch_dominates (y : KirchSpace) :
    dominates (first kirchModuli) y (second kirchModuli) := by
  apply dominates_of_moduli (by decide)
  intro m hm hy
  change Squarefree m at hm
  let g := Nat.gcd m 2
  let t := m / g
  have hgt : g * t = m := Nat.mul_div_cancel' (Nat.gcd_dvd_left m 2)
  have ht : t ∣ m := hgt ▸ dvd_mul_left _ _
  have ht2 : Nat.Coprime t 2 := coprime_div_gcd_of_squarefree hm 2
  refine ⟨t, 1, t, hm.squarefree_of_dvd ht, ht2, ?_, ?_⟩
  · intro p hp hpt
    rw [pow_one]
    refine ⟨kirchModuli.prime_mem hp, hpt, ?_⟩
    have hne : p ≠ 2 := by
      rintro rfl
      exact Nat.prime_two.coprime_iff_not_dvd.mp ht2.symm hpt
    change 2 < p
    have := hp.two_le
    omega
  · intro d w hd hc
    rw [← hgt, Nat.Coprime.gcd_mul_right_cancel_right _ hc.symm]
    have h2 : Nat.gcd d g ∣ 2 := (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_right m 2)
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | he
    · simp only [Nat.ModEq, h1, Nat.mod_one]
    have hwd := hd.coprime_dvd_left (show 2 ∣ d by rw [← he]; exact Nat.gcd_dvd_left _ _)
    have hyt := hy.coprime_dvd_left (show 2 ∣ m by
      rw [← he]; exact (Nat.gcd_dvd_right d g).trans (Nat.gcd_dvd_left m 2))
    have := Nat.prime_two.coprime_iff_not_dvd.mp hwd
    have := Nat.prime_two.coprime_iff_not_dvd.mp hyt
    rw [he, Nat.ModEq]
    omega

/-- The Kirch space is not homogeneous. -/
theorem _root_.TopologyByExample.KirchSpace.not_homogeneous : ¬ HomogeneousSpace KirchSpace := by
  intro h
  obtain ⟨e, he⟩ := h.out (first kirchModuli) (third kirchModuli)
  have h' (y : KirchSpace) : dominates (third kirchModuli) y (e (second kirchModuli)) := by
    simpa only [he, e.apply_symm_apply] using push e (kirch_dominates (e.symm y))
  have hk : kirchModuli.Mem (3 ^ 1) := by rw [pow_one]; exact kirchModuli.prime_mem Nat.prime_three
  have h1 := detected (h' (first kirchModuli)) hk (by decide)
  have h2 := detected (h' (second kirchModuli)) hk (by decide)
  exact absurd (h1.symm.trans h2) (by decide)

end ArithProgSpace

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SparseTwin039
section _Consolidated_005

/-!
# `TopologyByExample.Theorems.SparseTwin039`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenHSpace
section _Consolidated_001

/-!
# Multiplication from a countable family of clopen sets

When a countable intersection of clopen sets is a singleton, take that point
as the identity. Return the argument first excluded by one of the sets, with
ties broken in favour of the first argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets isolating one point gives a strict unit. -/
theorem admitsHSpace_of_clopen_sequence (e : X) (U : ℕ → Set X)
    (hu : ∀ n, IsClopen (U n)) (he : ∀ n, e ∈ U n)
    (sep : ∀ x, x ≠ e → ∃ n, x ∉ U n) : AdmitsHSpaceStructure X := by
  classical
  let A := {p : X × X | ∃ n, p.1 ∉ U n ∧ ∀ j < n, p.2 ∈ U j}
  have op : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    rintro p ⟨n, hn, hm⟩
    refine ⟨(U n)ᶜ ×ˢ (⋂ j ∈ Finset.range n, U j), ?_,
      (hu n).compl.isOpen.prod (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen),
      hn, mem_iInter₂.mpr fun j hj ↦ hm j (Finset.mem_range.mp hj)⟩
    exact fun q hq ↦ ⟨n, hq.1, fun j hj ↦ mem_iInter₂.mp hq.2 j (Finset.mem_range.mpr hj)⟩
  have bd (p : X × X) (hp : p ∈ frontier A) : p.1 = p.2 := by
    have hn : p ∉ A := fun h ↦ hp.2 (op.interior_eq.symm ▸ h)
    have hy : p.2 = e := by
      by_contra h
      have hex := sep p.2 h
      let m := Nat.find hex
      have hm : p.2 ∉ U m := Nat.find_spec hex
      let B := (⋂ j ∈ Finset.range (m + 1), U j) ×ˢ (U m)ᶜ
      have hb : IsOpen B :=
        (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen).prod (hu m).compl.isOpen
      have hx : p ∈ B := by
        refine ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hm⟩
        by_contra hj'
        exact hn ⟨j, hj', fun i hi ↦ by
          by_contra hi'
          exact Nat.find_min hex (lt_of_lt_of_le hi
            (Nat.le_of_lt_succ (Finset.mem_range.mp hj))) hi'⟩
      obtain ⟨q, hq, n, hx', hy'⟩ := mem_closure_iff.mp hp.1 B hb hx
      rcases le_or_gt n m with hnm | hmn
      · exact hx' (mem_iInter₂.mp hq.1 n (Finset.mem_range.mpr (Nat.lt_succ_of_le hnm)))
      · exact hq.2 (hy' m hmn)
    rw [hy]
    by_contra h
    obtain ⟨n, hne⟩ := sep p.1 h
    exact hn ⟨n, hne, fun j _ ↦ hy.symm ▸ he j⟩
  let : MulOneClass X :=
    { one := e
      mul := fun x y ↦ if (x, y) ∈ A then x else y
      one_mul := fun x ↦ ite_eq_right (fun ⟨n, h, _⟩ ↦ h (he n))
      mul_one := fun x ↦ by
        by_cases hx : x = e
        · subst x
          exact ite_self e
        obtain ⟨n, hn⟩ := sep x hx
        exact ite_eq_left ⟨n, hn, fun j _ ↦ he j⟩ }
  let : ContinuousMul X := ⟨Continuous.if bd continuous_fst continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace X⟩⟩

/-- An isolated point in a T₁ space can be used as a strict unit. -/
theorem admitsHSpace_of_t1_isolated [T1Space X] [HasIsolatedPoint X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact admitsHSpace_of_clopen_sequence e (fun _ ↦ {e}) (fun _ ↦ ⟨isClosed_singleton, he⟩)
    (fun _ ↦ rfl) (fun _ h ↦ ⟨0, h⟩)

/-- In a nonempty first-countable zero-dimensional T₁ space every point can be a unit. -/
theorem admitsHSpace_of_firstCountable_zeroDimensional [Nonempty X]
    [FirstCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e⟩ := ‹Nonempty X›
  obtain ⟨B, hb⟩ := exists_antitone_basis (𝓝 e)
  have aux (n : ℕ) : ∃ U : Set X, IsClopen U ∧ e ∈ U ∧ U ⊆ B n := by
    obtain ⟨V, hv, ho, he⟩ := mem_nhds_iff.mp (hb.mem n)
    obtain ⟨U, hu, heu, huv⟩ := exists_isClopen_mem_of_isOpen ho he
    exact ⟨U, hu, heu, huv.trans hv⟩
  choose U hu he hs using aux
  refine admitsHSpace_of_clopen_sequence e U hu he fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show e ∈ ({x} : Set X)ᶜ from Ne.symm hx))
  exact ⟨n, fun h ↦ hn (hs n h) rfl⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathlessHomology
section _Consolidated_002

/-!
# Singular homology of totally path disconnected spaces

Every singular simplex is constant since its domain is path connected. The singular
simplicial set is therefore constant, and the boundary maps alternate between zero and
the identity. This computes singular homology without assuming total disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Limits AlgebraicTopology Convexity

namespace TopologyByExample.TotallyPathDisconnectedSpace

universe u

variable (X : Type u) [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Continuous maps from a path connected space to a totally path disconnected space
are precisely the constant maps. -/
def constantMapEquiv (Y : Type*) [TopologicalSpace Y] [PathConnectedSpace Y] :
    X ≃ C(Y, X) where
  toFun := ContinuousMap.const Y
  invFun f := f (Classical.arbitrary Y)
  left_inv _ := rfl
  right_inv f := ContinuousMap.ext fun y ↦ eq_of_joined _ _
    ((PathConnectedSpace.joined (Classical.arbitrary Y) y).map f.continuous)

/-- Constant simplices identify the constant simplicial set on the points with the
singular simplicial set. -/
def constantSingularIso :
    (Functor.const SimplexCategoryᵒᵖ).obj X ≅ TopCat.toSSet.obj (TopCat.of X) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    ((constantMapEquiv X (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
      ((TopCat.of X).toSSetObjEquiv n).symm))

/-- In the singular chain complex, each degree has one generator per point and
the differentials alternate between zero and the identity. -/
def singularChainsIso (R : Type) [CommRing R] :
    ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).obj (TopCat.of X) ≅
    ChainComplex.alternatingConst.obj (∐ fun _ : X ↦ ModuleCat.of R (ULift.{u} R)) :=
  ((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
    (ModuleCat.of R (ULift.{u} R))).mapIso (constantSingularIso X).symm ≪≫
      (alternatingFaceMapComplex _).mapIso (Functor.constComp _ _ _) ≪≫
      alternatingFaceMapComplexConst.app _

variable {X}

/-- All positive singular homology groups of a totally path disconnected space vanish. -/
theorem singularHomology_subsingleton (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  have h := HomologicalComplex.ExactAt.of_iso
    (ChainComplex.alternatingConst_exactAt _ n hn) (singularChainsIso X R).symm
  exact ModuleCat.isZero_iff_subsingleton.mp h.isZero_homology

/-- Every totally path disconnected space has trivial first integral homology. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace X :=
  ⟨singularHomology_subsingleton ℤ one_ne_zero⟩

end TopologyByExample.TotallyPathDisconnectedSpace

end
end _Consolidated_002

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ScatteredMetricGDelta
section _Consolidated_006

/-!
# Scattered subspaces of metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Metric TopologicalSpace
namespace TopologyByExample

/-- A metric subspace with neighbourhoods strictly decreasing a well-founded relation
is a countable intersection of open sets in its ambient space. -/
theorem isGδ_of_wellFounded_neighbourhoods {Y : Type*} [MetricSpace Y] {A : Set Y}
    {r : A → A → Prop} (hwell : WellFounded r) (ε : A → ℝ) (hε : ∀ x, 0 < ε x)
    (hlocal : ∀ x y : A, y ≠ x → dist (y : Y) x < ε x → r y x) : IsGδ A := by
  let U : ℕ → Set Y := fun n ↦ ⋃ x : A, ball (x : Y) (min (ε x) (1 / (n + 1 : ℝ)))
  have hEq : A = ⋂ n, U n := by
    apply Subset.antisymm
    · intro z hz
      apply mem_iInter.mpr
      intro n
      apply mem_iUnion.mpr
      refine ⟨⟨z, hz⟩, ?_⟩
      exact mem_ball_self (lt_min (hε _) (by positivity))
    · intro z hz
      by_contra hzA
      let B : Set A := {x | dist z (x : Y) < ε x}
      have hB : B.Nonempty := by
        obtain ⟨x, hx⟩ := mem_iUnion.mp (mem_iInter.mp hz 0)
        refine ⟨x, ?_⟩
        change dist z (x : Y) < ε x
        exact lt_of_lt_of_le (show dist z (x : Y) < min (ε x) _ from hx)
          (min_le_left _ _)
      obtain ⟨x, hx, hmin⟩ := hwell.has_min B hB
      have hxz : z ≠ (x : Y) := fun h ↦ hzA (h ▸ x.property)
      have hd : 0 < dist z (x : Y) := dist_pos.mpr hxz
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt
        (lt_min (sub_pos.mpr hx) hd)
      obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hz n)
      have hyB : y ∈ B := by
        change dist z (y : Y) < ε y
        exact lt_of_lt_of_le (show dist z (y : Y) < min (ε y) _ from hy)
          (min_le_left _ _)
      have hyz : dist z (y : Y) < 1 / (n + 1 : ℝ) :=
        lt_of_lt_of_le hy (min_le_right _ _)
      have hyx : y ≠ x := by
        intro he
        have hsmall := lt_of_lt_of_le hn (min_le_right _ _)
        rw [he] at hyz
        linarith
      have hnear : dist (y : Y) x < ε x := by
        have hsmall := lt_of_lt_of_le hn (min_le_left _ _)
        have htri := dist_triangle (y : Y) z (x : Y)
        rw [dist_comm (y : Y) z] at htri
        linarith
      exact hmin y hyB (hlocal x y hyx hnear)
  rw [hEq]
  exact IsGδ.iInter_of_isOpen (fun _ ↦ isOpen_iUnion (fun _ ↦ isOpen_ball))

/-- A point absent from a transfinite derivative disappears at a successor stage. -/
theorem exists_derivative_exit {X : Type*} [TopologicalSpace X] (x : X) :
    ∀ a : Ordinal, x ∉ iteratedDerivedSet (univ : Set X) a →
      ∃ b : Ordinal, x ∈ iteratedDerivedSet (univ : Set X) b ∧
        x ∉ iteratedDerivedSet (univ : Set X) (b + 1) := by
  intro a
  induction a using Ordinal.limitRecOn with
  | zero => simp only [iteratedDerivedSet_zero, mem_univ, not_true_eq_false, false_implies]
  | add_one a ih =>
    intro hx
    by_cases ha : x ∈ iteratedDerivedSet (univ : Set X) a
    · exact ⟨a, ha, hx⟩
    · exact ih ha
  | limit a ha ih =>
    intro hx
    rw [iteratedDerivedSet_limit ha] at hx
    simp only [mem_iInter, not_forall] at hx
    obtain ⟨b, hb, hxb⟩ := hx
    exact ih b hb hxb

/-- Every point of a scattered space is isolated at some derivative stage. -/
theorem exists_isolated_derivative_stage {X : Type*} [TopologicalSpace X]
    [ScatteredSpace X] (x : X) :
    ∃ a : Ordinal, x ∈ iteratedDerivedSet (univ : Set X) a ∧
      ¬AccPt x (Filter.principal (iteratedDerivedSet (univ : Set X) a)) := by
  obtain ⟨a, ha⟩ := iteratedDerivedSet_mem_fixedPoints (univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (univ : Set X) a) :=
    preperfect_iff_eq_relDerivedSet.mpr (Function.mem_fixedPoints_iff.mp ha).symm
  have hempty := ScatteredSpace.eq_empty_of_preperfect _ hp
  obtain ⟨b, hb, hb'⟩ := exists_derivative_exit x a (by rw [hempty]; exact notMem_empty x)
  refine ⟨b, hb, ?_⟩
  intro hacc
  apply hb'
  rw [iteratedDerivedSet_succ]
  exact ⟨hacc, hb⟩

/-- A scattered metric space has neighbourhoods decreasing a well-founded relation. -/
theorem exists_wellFounded_metric_neighbourhoods {X : Type*} [MetricSpace X]
    [ScatteredSpace X] :
    ∃ r : X → X → Prop, WellFounded r ∧ ∃ ε : X → ℝ,
      (∀ x, 0 < ε x) ∧ ∀ x y, y ≠ x → dist y x < ε x → r y x := by
  classical
  choose rank hmem hisol using (exists_isolated_derivative_stage (X := X))
  have hn (x : X) : ∃ ε > 0, ∀ y, y ≠ x → dist y x < ε → rank y < rank x := by
    have hi := hisol x
    rw [accPt_iff_nhds] at hi
    push Not at hi
    obtain ⟨U, hU, hUx⟩ := hi
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    refine ⟨ε, hε, fun y hy hd ↦ ?_⟩
    by_contra hlt
    have hym := iteratedDerivedSet_antitone (univ : Set X) (le_of_not_gt hlt) (hmem y)
    exact hy (hUx y ⟨hball hd, hym⟩)
  choose ε hε hlocal using hn
  exact ⟨fun y x ↦ rank y < rank x, InvImage.wf rank wellFounded_lt, ε, hε, hlocal⟩

/-- Every scattered subspace of a metric space is a countable intersection of open sets. -/
theorem isGδ_of_scatteredSpace {Y : Type*} [MetricSpace Y] (A : Set Y)
    [ScatteredSpace A] : IsGδ A := by
  obtain ⟨r, hr, ε, hε, hlocal⟩ := exists_wellFounded_metric_neighbourhoods (X := A)
  exact isGδ_of_wellFounded_neighbourhoods hr ε hε hlocal

/-- A scattered metrizable space admits a compatible complete metric. -/
theorem isCompletelyMetrizableSpace_of_scatteredSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] [ScatteredSpace X] : IsCompletelyMetrizableSpace X := by
  let := metrizableSpaceMetric X
  have he : IsEmbedding ((↑) : X → UniformSpace.Completion X) :=
    UniformSpace.Completion.isUniformEmbedding_coe X |>.isEmbedding
  have : ScatteredSpace (range ((↑) : X → UniformSpace.Completion X)) :=
    (Homeomorph.scatteredSpace_iff he.toHomeomorph).mp inferInstance
  have := (isGδ_of_scatteredSpace
    (range ((↑) : X → UniformSpace.Completion X))).isCompletelyMetrizableSpace
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he.toHomeomorph).mpr this

end TopologyByExample
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
section _Consolidated_007

/-!
# Homotopy groups of totally path disconnected spaces

A continuous map from a cube into a totally path disconnected space is constant.
In positive dimension the cube has a boundary point, so a based loop of any such dimension
is determined by its basepoint. This gives triviality of all positive homotopy groups,
including the fundamental group, without assumptions on the number of path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.TotallyPathDisconnectedSpace

variable {X : Type*} [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Every cubical loop with at least one coordinate is constant. -/
theorem genLoop_eq_basepoint {ι : Type*} [Nonempty ι] {x : X}
    (f : GenLoop ι X x) (y : ι → unitInterval) : f y = x := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have h := PathConnectedSpace.joined y (fun _ ↦ 0)
  exact (eq_of_joined _ _ (h.map f.val.continuous)).trans
    (f.property _ ⟨Classical.arbitrary ι, Or.inl rfl⟩)

/-- The homotopy groups in all positive dimensions are trivial. -/
theorem subsingleton_homotopyGroup {ι : Type*} [Nonempty ι] (x : X) :
    Subsingleton (HomotopyGroup ι X x) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦ ?_⟩
  have he : f = g := GenLoop.ext f g fun y ↦
    (genLoop_eq_basepoint f y).trans (genLoop_eq_basepoint g y).symm
  rw [he]

/-- A totally path disconnected space is aspherical. -/
theorem asphericalSpace : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  exact subsingleton_homotopyGroup x

/-- Each fundamental group of a totally path disconnected space is trivial. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup (ι := Fin 1) x
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- A totally path disconnected space has abelian fundamental groups. -/
theorem abelianFundamentalGroupSpace : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

/-- A totally path disconnected space has finite fundamental groups. -/
theorem finiteFundamentalGroupSpace : FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_fundamentalGroup x
  exact Finite.of_subsingleton

/-- A totally path disconnected space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup x).elim _ _⟩

end TopologyByExample.TotallyPathDisconnectedSpace
end

end _Consolidated_007
