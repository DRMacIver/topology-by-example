/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HomotopyGroupProduct
public import TopologyByExample.Slices.FiniteT0.McCordLift
public import TopologyByExample.Spaces.BabelCubeSelfSimilar
public import TopologyByExample.Theorems.FiniteT0

/-!
# Homotopy groups of finite spaces

The homotopy groups of a finite space are those of a finite order complex:

* `genLoop_homotopic_of_inseparable`: generalized loops with pointwise inseparable values are
  homotopic relative to the boundary;
* `homotopyGroupMap_bijective_of_inseparable`, `homotopyGroupMulEquivOfInseparable`: a map with
  a right inverse `g` such that `g ∘ f` moves every point to an inseparable point induces
  isomorphisms of homotopy groups;
* `homotopyGroupMulEquivOfHomeomorph`, `homotopyGroupProdIndiscreteMulEquiv`,
  `homotopyGroupSeparationQuotientMulEquiv`: homeomorphisms, the projection from a product with
  an indiscrete space and the Kolmogorov quotient map induce isomorphisms of homotopy groups;
* `FiniteT0.homeomorphWithUpperSet`: an Alexandrov-discrete T₀ space is its specialization order
  with the upper set topology;
* `exists_homotopyGroup_mulEquiv_realization`: every homotopy group `π_{n+1}(X, x)` of a finite
  space is isomorphic to `π_{n+1}` of the order complex of a finite partial order, and conversely
  (`exists_homotopyGroup_mulEquiv_of_realization`);
* for the connected Babel cube, `ConnectedBabelCube.exists_homotopyGroup_mulEquiv_realization`
  identifies the homotopy group of each factor with that of a connected finite order complex,
  and `ConnectedBabelCube.infinite_setOf_homotopyGroup_mulEquiv_realization` and
  `ConnectedBabelCube.infinite_setOf_exists_homotopyGroup_mulEquiv_realization` show that every
  connected finite order complex occurs for infinitely many factors: at the given point for
  some point of the complex, and at some point of the factor for any given point of the
  complex.

With `ConnectedBabelCube.homotopyGroupMulEquiv`, the group `π_{n+1}` of the connected Babel cube
is the product of the groups `π_{n+1}` of its factors, and these are the groups `π_{n+1}` of
connected finite order complexes, each occurring for infinitely many factors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

universe u

namespace TopologyByExample

section Inseparable

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two generalized loops whose values are pointwise inseparable are homotopic relative to the
boundary: the homotopy is the first loop at time `0` and the second loop afterwards. -/
theorem genLoop_homotopic_of_inseparable {x : X} {p q : GenLoop N X x}
    (h : ∀ t, Inseparable (p t) (q t)) : GenLoop.Homotopic p q := by
  classical
  refine ⟨{ toFun := fun s ↦ if s.1 = 0 then p s.2 else q s.2
            continuous_toFun := ?_
            map_zero_left := fun t ↦ by simp
            map_one_left := fun t ↦ by simp
            prop' := fun τ t ht ↦ ?_ }⟩
  · rw [continuous_def]
    intro W hW
    convert (hW.preimage p.val.continuous).preimage continuous_snd using 1
    ext s
    simp only [mem_preimage]
    split_ifs
    · rfl
    · exact ((h s.2).mem_open_iff hW).symm
  · change (if τ = 0 then p t else q t) = p t
    split_ifs
    · rfl
    · exact (q.property t ht).trans (p.property t ht).symm

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous map
`f`, as a generalized loop at a point `y` equal to `f x`. -/
def genLoopMapOfEq (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x) :
    GenLoop N Y y :=
  ⟨f.comp p.val, fun t ht ↦ by rw [ContinuousMap.comp_apply, p.property t ht, h]⟩

@[simp]
theorem genLoopMapOfEq_apply (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x)
    (t : N → I) : genLoopMapOfEq f h p t = f (p t) :=
  rfl

/-- If `f ∘ g` is the identity and `g ∘ f` moves every point to an inseparable point, then `f`
induces a bijection of homotopy groups. -/
theorem homotopyGroupMap_bijective_of_inseparable (f : C(X, Y)) (g : C(Y, X)) {x : X}
    (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    Bijective (homotopyGroupMap (N := N) f x) := by
  refine ⟨fun a b hab ↦ ?_, fun b ↦ ?_⟩
  · induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    have hab' : (⟦genLoopMap f x p⟧ : HomotopyGroup N Y (f x)) = ⟦genLoopMap f x q⟧ := hab
    have h : GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) := Quotient.exact hab'
    have h' : GenLoop.Homotopic (genLoopMapOfEq g hx (genLoopMap f x p))
        (genLoopMapOfEq g hx (genLoopMap f x q)) :=
      ContinuousMap.HomotopicRel.comp_continuousMap h g
    exact Quotient.sound <|
      ((genLoop_homotopic_of_inseparable fun t ↦ (hgf (p t)).symm).trans h').trans
        (genLoop_homotopic_of_inseparable fun t ↦ hgf (q t))
  · induction b using Quotient.inductionOn with | h q => ?_
    refine ⟨⟦genLoopMapOfEq g hx q⟧, ?_⟩
    exact congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup N Y (f x)))
      (GenLoop.ext _ _ fun t ↦ hfg (q t))

/-- The bijection of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupEquivOfInseparable (f : C(X, Y)) (g : C(Y, X)) {x : X} (hx : g (f x) = x)
    (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃ HomotopyGroup N Y (f x) :=
  Equiv.ofBijective _ (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

/-- The isomorphism of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupMulEquivOfInseparable [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (f x) :=
  MulEquiv.ofBijective (homotopyGroupMapHom f x)
    (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

@[simp]
theorem homotopyGroupMulEquivOfInseparable_apply [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) (a : HomotopyGroup N X x) :
    homotopyGroupMulEquivOfInseparable f g hx hfg hgf a = homotopyGroupMap f x a :=
  rfl

/-- A homeomorphism induces an isomorphism of homotopy groups. -/
def homotopyGroupMulEquivOfHomeomorph [DecidableEq N] [Nonempty N] (e : X ≃ₜ Y) (x : X) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (e x) :=
  homotopyGroupMulEquivOfInseparable e.toContinuousMap e.symm.toContinuousMap
    (e.symm_apply_apply x) e.apply_symm_apply fun z ↦ congrArg 𝓝 (e.symm_apply_apply z)

/-- The projection from the product with an indiscrete space induces an isomorphism of
homotopy groups. -/
def homotopyGroupProdIndiscreteMulEquiv [DecidableEq N] [Nonempty N] {Z : Type*}
    [TopologicalSpace Z] [IndiscreteTopology Z] (y : Y) (z : Z) :
    HomotopyGroup N (Y × Z) (y, z) ≃* HomotopyGroup N Y y :=
  homotopyGroupMulEquivOfInseparable (ContinuousMap.fst : C(Y × Z, Y))
    ⟨fun y' ↦ (y', z), by fun_prop⟩ rfl (fun _ ↦ rfl)
    fun _ ↦ Inseparable.prod (Inseparable.refl _) (Inseparable.all _ _)

end Inseparable

/-! ### The Kolmogorov quotient -/

section SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

open SeparationQuotient

open Classical in
/-- A section of the Kolmogorov quotient map sending the class of `x` to `x`. -/
def separationQuotientSection (x : X) : SeparationQuotient X → X := fun z ↦
  if z = mk x then x else surjInv surjective_mk z

theorem mk_separationQuotientSection (x : X) (z : SeparationQuotient X) :
    mk (separationQuotientSection x z) = z := by
  unfold separationQuotientSection
  split_ifs with h
  · exact h.symm
  · exact surjInv_eq surjective_mk z

@[simp]
theorem separationQuotientSection_mk (x : X) : separationQuotientSection x (mk x) = x := by
  simp [separationQuotientSection]

/-- Every section of the Kolmogorov quotient map is continuous; in particular
`separationQuotientSection x` is. -/
theorem continuous_separationQuotientSection (x : X) :
    Continuous (separationQuotientSection x) := by
  rw [continuous_def]
  intro U hU
  convert isOpenMap_mk U hU using 1
  ext z
  constructor
  · intro hz
    exact ⟨_, hz, mk_separationQuotientSection x z⟩
  · rintro ⟨u, hu, rfl⟩
    exact ((mk_eq_mk.1 (mk_separationQuotientSection x (mk u))).mem_open_iff hU).2 hu

/-- The section `separationQuotientSection x` as a continuous map. -/
def separationQuotientSectionMap (x : X) : C(SeparationQuotient X, X) :=
  ⟨separationQuotientSection x, continuous_separationQuotientSection x⟩

/-- The Kolmogorov quotient map induces a bijection of homotopy groups in every degree. -/
def homotopyGroupSeparationQuotientEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n (SeparationQuotient X) (mk x) :=
  homotopyGroupEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

/-- The Kolmogorov quotient map induces an isomorphism `π_{n+1}(X, x) ≃* π_{n+1}(X/~, [x])`. -/
def homotopyGroupSeparationQuotientMulEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (SeparationQuotient X) (mk x) :=
  homotopyGroupMulEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

@[simp]
theorem homotopyGroupSeparationQuotientMulEquiv_apply (n : ℕ) (x : X)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyGroupSeparationQuotientMulEquiv n x a = homotopyGroupMap ⟨mk, continuous_mk⟩ x a :=
  rfl

end SeparationQuotient

/-! ### Finite T₀ spaces as order spaces -/

namespace FiniteT0

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to its
specialization order with the upper set topology. -/
def homeomorphWithUpperSet (X : Type*) [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X] :
    letI := specializationOrder X
    X ≃ₜ WithUpperSet X :=
  letI := specializationOrder X
  letI := isUpperSet_specializationOrder X
  Topology.IsUpperSet.WithUpperSetHomeomorph.symm

/-- An Alexandrov-discrete (for instance, finite) T₀ space is homeomorphic to a partial order on
the same set with the upper set topology. -/
theorem exists_homeomorph_withUpperSet (X : Type*) [TopologicalSpace X] [T0Space X]
    [AlexandrovDiscrete X] : ∃ _ : PartialOrder X, Nonempty (X ≃ₜ WithUpperSet X) :=
  ⟨specializationOrder X, ⟨homeomorphWithUpperSet X⟩⟩

end FiniteT0

/-! ### Finite spaces and finite order complexes -/

section Finite

/-- The homotopy groups of a finite space are those of a finite partial order with the upper
set topology (its Kolmogorov quotient with the specialization order); a connected space gives
a connected order space. -/
private theorem exists_withUpperSet_aux (X : Type u) [TopologicalSpace X] [Finite X] (x : X)
    (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      (ConnectedSpace X → ConnectedSpace (WithUpperSet α)) ∧
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  let Q := SeparationQuotient X
  have : Finite Q := Finite.of_surjective _ SeparationQuotient.surjective_mk
  let : PartialOrder Q := specializationOrder Q
  let : Fintype Q := Fintype.ofFinite Q
  let e := FiniteT0.homeomorphWithUpperSet Q
  refine ⟨Q, inferInstance, inferInstance, e (SeparationQuotient.mk x), fun _ ↦ ?_,
    ⟨(homotopyGroupSeparationQuotientMulEquiv n x).trans
      (homotopyGroupMulEquivOfHomeomorph e _)⟩⟩
  have : ConnectedSpace Q :=
    SeparationQuotient.surjective_mk.connectedSpace SeparationQuotient.continuous_mk
  exact e.surjective.connectedSpace e.continuous

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
a finite partial order with the upper set topology. -/
theorem exists_homotopyGroup_mulEquiv_withUpperSet (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (a : WithUpperSet α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) := by
  obtain ⟨α, i₁, i₂, a, -, h⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, a, h⟩

/-- A homotopy group of a finite partial order with the upper set topology is a homotopy group of
its order complex. -/
private theorem exists_realization_of_withUpperSet {α : Type u} [PartialOrder α] [Fintype α]
    {G : Type*} [Group G] (n : ℕ) (a : WithUpperSet α)
    (E : G ≃* HomotopyGroup.Pi (n + 1) (WithUpperSet α) a) :
    ∃ w : McCord.Realization α,
      Nonempty (G ≃* HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨w, hw⟩ := McCord.Realization.comparison_surjective a
  have M := McCord.Realization.homotopyGroupMulEquiv n w
  rw [hw] at M
  exact ⟨w, ⟨E.trans M.symm⟩⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a finite space is isomorphic to the homotopy group of
the order complex of a finite partial order. -/
theorem exists_homotopyGroup_mulEquiv_realization (X : Type u) [TopologicalSpace X] [Finite X]
    (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α) (w : McCord.Realization α),
      Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, -, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  obtain ⟨w, h⟩ := exists_realization_of_withUpperSet n a E
  exact ⟨α, i₁, i₂, w, h⟩

/-- Every homotopy group `π_{n+1}(X, x)` of a connected finite space is isomorphic to the
homotopy group of the order complex of a finite partial order whose upper set topology is
connected. -/
theorem exists_homotopyGroup_mulEquiv_realization_of_connectedSpace (X : Type u)
    [TopologicalSpace X] [Finite X] [ConnectedSpace X] (x : X) (n : ℕ) :
    ∃ (α : Type u) (_ : PartialOrder α) (_ : Fintype α), ConnectedSpace (WithUpperSet α) ∧
      ∃ w : McCord.Realization α, Nonempty (HomotopyGroup.Pi (n + 1) X x ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  obtain ⟨α, i₁, i₂, a, hc, ⟨E⟩⟩ := exists_withUpperSet_aux X x n
  exact ⟨α, i₁, i₂, hc inferInstance, exists_realization_of_withUpperSet n a E⟩

/-- Conversely, every homotopy group `π_{n+1}` of the order complex of a finite partial order is
isomorphic to a homotopy group of a finite space, namely the partial order with the upper set
topology. -/
theorem exists_homotopyGroup_mulEquiv_of_realization {α : Type u} [PartialOrder α] [Fintype α]
    (w : McCord.Realization α) (n : ℕ) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : Finite X) (x : X),
      Nonempty (HomotopyGroup.Pi (n + 1) (McCord.Realization α) w ≃*
        HomotopyGroup.Pi (n + 1) X x) :=
  ⟨WithUpperSet α, inferInstance, inferInstanceAs (Finite α),
    McCord.Realization.comparison w, ⟨McCord.Realization.homotopyGroupMulEquiv n w⟩⟩

end Finite

/-! ### The connected Babel cube -/

namespace ConnectedBabelCube

open BabelCube

/-- The homotopy group `π_{n+1}` of each factor of the connected Babel cube is isomorphic to the
homotopy group of the order complex of a finite partial order whose upper set topology is
connected. -/
theorem exists_homotopyGroup_mulEquiv_realization (x : ConnectedBabelCube) (i : ConnectedIndex)
    (n : ℕ) :
    ∃ (α : Type) (_ : PartialOrder α) (_ : Fintype α), ConnectedSpace (WithUpperSet α) ∧
      ∃ w : McCord.Realization α, Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w) := by
  have : ConnectedSpace (Factor i.val) := i.property
  exact exists_homotopyGroup_mulEquiv_realization_of_connectedSpace (Factor i.val) (x i) n

/-- For a connected finite order space `α`, the connected factors homeomorphic to the products
of `α` with the indiscrete spaces form an infinite set; so does every set of connected classes
containing them. -/
private theorem infinite_of_homeomorph_prod_indiscrete (α : Type) [PartialOrder α] [Fintype α]
    [ConnectedSpace (WithUpperSet α)] {p : ConnectedIndex → Prop}
    (hp : ∀ m i, Nonempty (WithUpperSet α × Indiscrete m ≃ₜ Factor i.val) → p i) :
    {i | p i}.Infinite := by
  have : Finite (WithUpperSet α) := inferInstanceAs (Finite α)
  choose idx hidx using fun m ↦ exists_homeomorph (WithUpperSet α × Indiscrete m)
  refine Set.infinite_of_injective_forall_mem (f := idx) (fun m k h ↦ ?_)
    fun m ↦ hp m _ (hidx m)
  have h₁ := Nat.card_congr (hidx m).some.toEquiv
  have h₂ := Nat.card_congr (hidx k).some.toEquiv
  rw [h] at h₁
  rw [Nat.card_prod, card_indiscrete] at h₁ h₂
  have hpos : 0 < Nat.card (WithUpperSet α) := Nat.card_pos
  have := Nat.eq_of_mul_eq_mul_left hpos (h₁.trans h₂.symm)
  omega

/-- For every finite partial order `α` whose upper set topology is connected and every point `x`
of the connected Babel cube, there are infinitely many connected classes `i` for which
`π_{n+1}(Factor i, x i)` is isomorphic to `π_{n+1}` of the order complex of `α` at some point. -/
theorem infinite_setOf_homotopyGroup_mulEquiv_realization (x : ConnectedBabelCube) (n : ℕ)
    (α : Type) [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)] :
    {i : ConnectedIndex | ∃ w : McCord.Realization α,
      Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) (x i) ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  refine infinite_of_homeomorph_prod_indiscrete α fun m i ⟨e⟩ ↦ ?_
  let y := e.symm (x i)
  exact exists_realization_of_withUpperSet n y.1
    (((homotopyGroupMulEquivOfHomeomorph e.symm (x i)).trans
      (homotopyGroupProdIndiscreteMulEquiv y.1 y.2)))

/-- For every finite partial order `α` whose upper set topology is connected and every point `w`
of its order complex, there are infinitely many connected classes `i` such that
`π_{n+1}(Factor i, y)` is isomorphic to `π_{n+1}(|α|, w)` for some point `y` of `Factor i`. -/
theorem infinite_setOf_exists_homotopyGroup_mulEquiv_realization (n : ℕ) (α : Type)
    [PartialOrder α] [Fintype α] [ConnectedSpace (WithUpperSet α)] (w : McCord.Realization α) :
    {i : ConnectedIndex | ∃ y : Factor i.val,
      Nonempty (HomotopyGroup.Pi (n + 1) (Factor i.val) y ≃*
        HomotopyGroup.Pi (n + 1) (McCord.Realization α) w)}.Infinite := by
  refine infinite_of_homeomorph_prod_indiscrete α fun m i ⟨e⟩ ↦ ?_
  let b : Indiscrete m := Classical.arbitrary _
  exact ⟨e (McCord.Realization.comparison w, b),
    ⟨(homotopyGroupMulEquivOfHomeomorph e _).symm.trans
      ((homotopyGroupProdIndiscreteMulEquiv _ b).trans
        (McCord.Realization.homotopyGroupMulEquiv n w).symm)⟩⟩

end ConnectedBabelCube

end TopologyByExample
