/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Slices.FiniteT0.McCordLift
public import TopologyByExample.Slices.FiniteT0.Profile

/-!
# A finite poset and its opposite

A *weak comparison* from `Z` to `X` is a surjection together with bijections of all homotopy
groups at corresponding basepoints, isomorphisms of singular homology with every coefficient
ring, and agreement of connectedness and path-connectedness. Homeomorphisms and McCord's map
from the order complex of a finite poset are weak comparisons, and every coordinate of the finite
T₀ profile that depends only on the weak homotopy type (connectedness, the fundamental-group
coordinates, asphericity and the homology coordinates) agrees along one.

The order complex of a finite poset depends only on its comparability relation, so a bijection
of finite posets that preserves and reflects comparability, in particular an anti-isomorphism,
induces a homeomorphism of order complexes. Hence a finite T₀ space and the space with its open
and closed sets swapped (the opposite order) agree on all of these coordinates. An
anti-isomorphism also conjugates monotone self-maps to monotone self-maps, so the fixed-point
coordinates and the coordinates of the homeomorphism group agree as well.

## Main results

* `TopologyByExample.FinitePoset.WeakComparison.holds_iff`: transfer of a weakly invariant
  coordinate along a weak comparison.
* `TopologyByExample.McCord.Realization.congr`: the order complex depends only on comparability.
* `TopologyByExample.FinitePoset.sameWeakHomotopyCoordinates_of_comparability`: finite posets
  with the same comparability graph agree on every weakly invariant coordinate.
* `TopologyByExample.FinitePoset.holds_iff_of_anti`: a finite poset and its opposite agree on
  every coordinate in `Property.dualInvariant`.

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4
  (McCord's theorem, and the observation that a finite T₀ space and its opposite have the same
  associated simplicial complex).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.FinitePoset

universe u v w

/-! ### Weakly invariant coordinates -/

/-- A simply connected space is a path-connected space with trivial fundamental groups. -/
theorem simplyConnectedSpace_iff_fundamentalGroup {Y : Type u} [TopologicalSpace Y] :
    SimplyConnectedSpace Y ↔
      PathConnectedSpace Y ∧ ∀ y : Y, Subsingleton (FundamentalGroup Y y) := by
  refine ⟨fun _ ↦ ⟨inferInstance, fun _ ↦ inferInstance⟩, fun ⟨hpc, h⟩ ↦ ?_⟩
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨hpc, fun y γ ↦ ?_⟩
  have := h y
  have he : FundamentalGroup.fromPath (⟦γ⟧ : Path.Homotopic.Quotient y y) =
      FundamentalGroup.fromPath ⟦Path.refl y⟧ := Subsingleton.elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath he)

/-- The coordinates of the profile that depend only on the weak homotopy type. -/
def Property.weakHomotopyInvariant : Property → Bool
  | .connected | .simplyConnected | .aspherical | .abelianFundamentalGroup
  | .finiteFundamentalGroup | .torsionFreeFundamentalGroup | .acyclic | .rationallyAcyclic
  | .torsionFreeHomology | .trivialFirstHomology | .eulerCharacteristicZero => true
  | _ => false

/-- A weak comparison: a surjection inducing bijections on all homotopy groups and
isomorphisms on singular homology, which detects connectedness and path-connectedness. -/
structure WeakComparison (Z : Type u) (X : Type v) [TopologicalSpace Z] [TopologicalSpace X] where
  /-- The underlying map. -/
  toFun : Z → X
  /-- Every point of the target is hit. -/
  surjective : Function.Surjective toFun
  /-- Connectedness agrees. -/
  preconnectedSpace_iff : PreconnectedSpace Z ↔ PreconnectedSpace X
  /-- Path-connectedness agrees. -/
  pathConnectedSpace_iff : PathConnectedSpace Z ↔ PathConnectedSpace X
  /-- Fundamental groups at corresponding basepoints are isomorphic. -/
  fundamentalGroupEquiv : ∀ z, FundamentalGroup Z z ≃* FundamentalGroup X (toFun z)
  /-- Homotopy groups at corresponding basepoints are in bijection. -/
  homotopyGroupEquiv : ∀ (n : ℕ) (z : Z), HomotopyGroup.Pi n Z z ≃ HomotopyGroup.Pi n X (toFun z)
  /-- Singular homology agrees for every coefficient ring and in every degree. -/
  homologyEquiv : ∀ (R : Type) [CommRing R] (n : ℕ),
    SingularHomology R Z n ≃ₗ[R] SingularHomology R X n

namespace WeakComparison

variable {Z : Type u} {X : Type v} [TopologicalSpace Z] [TopologicalSpace X]
  (c : WeakComparison Z X)

/-- A homeomorphism is a weak comparison. -/
def ofHomeomorph (e : Z ≃ₜ X) : WeakComparison Z X where
  toFun := e
  surjective := e.surjective
  preconnectedSpace_iff := ⟨fun _ ↦ e.surjective.denseRange.preconnectedSpace e.continuous,
    fun _ ↦ e.symm.surjective.denseRange.preconnectedSpace e.symm.continuous⟩
  pathConnectedSpace_iff := ⟨fun _ ↦ e.surjective.pathConnectedSpace e.continuous,
    fun _ ↦ e.symm.surjective.pathConnectedSpace e.symm.continuous⟩
  fundamentalGroupEquiv z := Homeomorph.fundamentalGroupMulEquiv e z
  homotopyGroupEquiv n z := Homeomorph.homotopyGroupEquiv e n z
  homologyEquiv R _ n := Homeomorph.singularHomologyEquiv R e n

include c

theorem simplyConnectedSpace_iff : SimplyConnectedSpace Z ↔ SimplyConnectedSpace X := by
  rw [simplyConnectedSpace_iff_fundamentalGroup, simplyConnectedSpace_iff_fundamentalGroup,
    c.pathConnectedSpace_iff]
  refine and_congr_right fun _ ↦ ⟨fun h x ↦ ?_, fun h z ↦ ?_⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    exact (c.fundamentalGroupEquiv z).symm.injective.subsingleton
  · exact (c.fundamentalGroupEquiv z).injective.subsingleton

theorem asphericalSpace_iff : AsphericalSpace Z ↔ AsphericalSpace X := by
  refine ⟨fun h ↦ ⟨fun x n hn ↦ ?_⟩, fun h ↦ ⟨fun z n hn ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    have := h.out z n hn
    exact (c.homotopyGroupEquiv n z).symm.injective.subsingleton
  · have := h.out (c.toFun z) n hn
    exact (c.homotopyGroupEquiv n z).injective.subsingleton

theorem abelianFundamentalGroupSpace_iff :
    AbelianFundamentalGroupSpace Z ↔ AbelianFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x a b ↦ ?_⟩, fun h ↦ ⟨fun z a b ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    let e := c.fundamentalGroupEquiv z
    apply e.symm.injective
    simpa only [map_mul] using h.out z (e.symm a) (e.symm b)
  · let e := c.fundamentalGroupEquiv z
    apply e.injective
    simpa only [map_mul] using h.out _ (e a) (e b)

theorem finiteFundamentalGroupSpace_iff :
    FiniteFundamentalGroupSpace Z ↔ FiniteFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h ↦ ⟨fun z ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    have := h.out z
    exact Finite.of_equiv _ (c.fundamentalGroupEquiv z).toEquiv
  · have := h.out (c.toFun z)
    exact Finite.of_equiv _ (c.fundamentalGroupEquiv z).toEquiv.symm

theorem torsionFreeFundamentalGroupSpace_iff :
    TorsionFreeFundamentalGroupSpace Z ↔ TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x g n hn hg ↦ ?_⟩, fun h ↦ ⟨fun z g n hn hg ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    let e := c.fundamentalGroupEquiv z
    apply e.symm.injective
    rw [map_one]
    exact h.out z (e.symm g) n hn (by rw [← map_pow, hg, map_one])
  · let e := c.fundamentalGroupEquiv z
    apply e.injective
    rw [map_one]
    exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

theorem acyclicSpace_iff : AcyclicSpace Z ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ⟨c.pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩,
    fun h ↦ ⟨c.pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩⟩
  · have := h.vanish n hn
    exact (c.homologyEquiv ℤ n).toEquiv.symm.subsingleton
  · have := h.vanish n hn
    exact (c.homologyEquiv ℤ n).toEquiv.subsingleton

theorem rationallyAcyclicSpace_iff : RationallyAcyclicSpace Z ↔ RationallyAcyclicSpace X := by
  refine ⟨fun h ↦ ⟨c.pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩,
    fun h ↦ ⟨c.pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩⟩
  · have := h.vanish n hn
    exact (c.homologyEquiv ℚ n).toEquiv.symm.subsingleton
  · have := h.vanish n hn
    exact (c.homologyEquiv ℚ n).toEquiv.subsingleton

theorem trivialFirstHomologySpace_iff :
    TrivialFirstHomologySpace Z ↔ TrivialFirstHomologySpace X := by
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ ⟨?_⟩⟩
  · have := h.out
    exact (c.homologyEquiv ℤ 1).toEquiv.symm.subsingleton
  · have := h.out
    exact (c.homologyEquiv ℤ 1).toEquiv.subsingleton

theorem torsionFreeHomologySpace_iff :
    TorsionFreeHomologySpace Z ↔ TorsionFreeHomologySpace X := by
  refine ⟨fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩, fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩⟩
  · let φ := (c.homologyEquiv ℤ n).symm
    apply φ.injective
    rw [map_zero]
    exact h.out n (φ y) k hk (by rw [← map_nsmul, hky, map_zero])
  · let φ := c.homologyEquiv ℤ n
    apply φ.injective
    rw [map_zero]
    exact h.out n (φ y) k hk (by rw [← map_nsmul, hky, map_zero])

theorem eulerCharacteristicZeroSpace_iff :
    EulerCharacteristicZeroSpace Z ↔ EulerCharacteristicZeroSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨N, hvan, hfin, hsum⟩ := h.out
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (c.homologyEquiv ℚ n).toEquiv.symm.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (c.homologyEquiv ℚ n)
    · rw [← hsum]
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [(c.homologyEquiv ℚ n).finrank_eq]
  · obtain ⟨N, hvan, hfin, hsum⟩ := h.out
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (c.homologyEquiv ℚ n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (c.homologyEquiv ℚ n).symm
    · rw [← hsum]
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [(c.homologyEquiv ℚ n).finrank_eq]

/-- Every weakly invariant coordinate agrees along a weak comparison. -/
theorem holds_iff {p : Property} (hp : p.weakHomotopyInvariant = true) :
    p.holds Z ↔ p.holds X := by
  cases p <;> first
    | exact absurd hp (by decide)
    | exact c.preconnectedSpace_iff
    | exact c.simplyConnectedSpace_iff
    | exact c.asphericalSpace_iff
    | exact c.abelianFundamentalGroupSpace_iff
    | exact c.finiteFundamentalGroupSpace_iff
    | exact c.torsionFreeFundamentalGroupSpace_iff
    | exact c.acyclicSpace_iff
    | exact c.rationallyAcyclicSpace_iff
    | exact c.torsionFreeHomologySpace_iff
    | exact c.trivialFirstHomologySpace_iff
    | exact c.eulerCharacteristicZeroSpace_iff

end WeakComparison

/-- Two spaces agree on every coordinate that depends only on the weak homotopy type. -/
def SameWeakHomotopyCoordinates (X : Type u) (Y : Type v) [TopologicalSpace X]
    [TopologicalSpace Y] : Prop :=
  ∀ p : Property, p.weakHomotopyInvariant = true → (p.holds X ↔ p.holds Y)

namespace SameWeakHomotopyCoordinates

variable {X : Type u} {Y : Type v} {W : Type w} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace W]

theorem refl (X : Type u) [TopologicalSpace X] : SameWeakHomotopyCoordinates X X :=
  fun _ _ ↦ Iff.rfl

theorem symm (h : SameWeakHomotopyCoordinates X Y) : SameWeakHomotopyCoordinates Y X :=
  fun p hp ↦ (h p hp).symm

theorem trans (h : SameWeakHomotopyCoordinates X Y) (h' : SameWeakHomotopyCoordinates Y W) :
    SameWeakHomotopyCoordinates X W :=
  fun p hp ↦ (h p hp).trans (h' p hp)

theorem of_weakComparison (c : WeakComparison X Y) : SameWeakHomotopyCoordinates X Y :=
  fun _ hp ↦ c.holds_iff hp

theorem of_homeomorph (e : X ≃ₜ Y) : SameWeakHomotopyCoordinates X Y :=
  of_weakComparison (WeakComparison.ofHomeomorph e)

end SameWeakHomotopyCoordinates

end TopologyByExample.FinitePoset

/-! ### The order complex depends only on comparability -/

namespace TopologyByExample.McCord.Realization

open TopologyByExample.FinitePoset

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [Fintype α] [PartialOrder β] [Fintype β]

/-- Relabel barycentric coordinates along a bijection that preserves and reflects
comparability. -/
def congrFun (φ : α ≃ β) (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a))
    (w : Realization α) : Realization β :=
  ⟨fun b ↦ w.val (φ.symm b), fun b ↦ w.property.1 _,
    (φ.symm.sum_comp w.val).trans w.property.2.1, fun a b ha hb ↦ by
      simpa only [Equiv.apply_symm_apply] using
        (hφ (φ.symm a) (φ.symm b)).mpr (w.property.2.2 ha hb)⟩

theorem continuous_congrFun (φ : α ≃ β)
    (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    Continuous (congrFun φ hφ) :=
  continuous_induced_rng.2 (continuous_pi fun b ↦ continuous_weight (φ.symm b))

/-- A bijection of finite posets preserving and reflecting comparability induces a
homeomorphism of order complexes. -/
def congr (φ : α ≃ β) (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    Realization α ≃ₜ Realization β where
  toFun := congrFun φ hφ
  invFun := congrFun φ.symm fun a b ↦ by
    simpa only [Equiv.apply_symm_apply] using (hφ (φ.symm a) (φ.symm b)).symm
  left_inv w := Subtype.ext <| funext fun a ↦ by simp [congrFun]
  right_inv w := Subtype.ext <| funext fun b ↦ by simp [congrFun]
  continuous_toFun := continuous_congrFun φ hφ
  continuous_invFun := continuous_congrFun _ _

/-- Path-connectedness agrees between the order complex and the finite space. -/
theorem pathConnectedSpace_iff :
    PathConnectedSpace (Realization α) ↔ PathConnectedSpace (WithUpperSet α) := by
  rw [pathConnectedSpace_iff_zerothHomotopy, pathConnectedSpace_iff_zerothHomotopy]
  exact and_congr (zerothHomotopyEquiv.nonempty_congr) zerothHomotopyEquiv.subsingleton_congr

/-- Connectedness agrees between the order complex and the finite space. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (Realization α) ↔ PreconnectedSpace (WithUpperSet α) := by
  refine ⟨fun _ ↦ comparison_surjective.denseRange.preconnectedSpace comparison.continuous,
    fun h ↦ ?_⟩
  cases isEmpty_or_nonempty α with
  | inl _ =>
    have : IsEmpty (Realization α) := ⟨fun w ↦ by simpa using w.sum_weight⟩
    infer_instance
  | inr hne =>
    obtain ⟨a⟩ := hne
    have hc : pathComponent (WithUpperSet.toUpperSet a) = univ := by
      rw [FiniteT0.pathComponent_eq_connectedComponent,
        PreconnectedSpace.connectedComponent_eq_univ]
    have : PathConnectedSpace (WithUpperSet α) := by
      rw [pathConnectedSpace_iff_univ, ← hc]
      exact isPathConnected_pathComponent
    have := pathConnectedSpace_iff.mpr this
    infer_instance

/-- McCord's map is a weak comparison. -/
def weakComparison : WeakComparison (Realization α) (WithUpperSet α) where
  toFun := comparison
  surjective := comparison_surjective
  preconnectedSpace_iff := preconnectedSpace_iff
  pathConnectedSpace_iff := pathConnectedSpace_iff
  fundamentalGroupEquiv := fundamentalGroupMulEquiv
  homotopyGroupEquiv := homotopyGroupEquiv
  homologyEquiv R _ n :=
    have := isIso_singularHomologyMap_comparison (α := α) R n
    (asIso (singularHomologyMap R (comparison (α := α)) n)).toLinearEquiv

end TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β]

/-! ### Maps under an anti-isomorphism -/

section Anti

variable (φ : α ≃ β)

/-- Conjugate a permutation of `β` to one of `α`. -/
def conjPerm (e : Equiv.Perm β) : Equiv.Perm α := φ.trans (e.trans φ.symm)

omit [PartialOrder α] [PartialOrder β] in
theorem conjPerm_apply_eq_iff (e : Equiv.Perm β) (a : α) :
    conjPerm φ e a = a ↔ e (φ a) = φ a := by
  simp only [conjPerm, Equiv.trans_apply, Equiv.symm_apply_eq]

variable (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a)
include hφ

theorem symm_le_symm_iff_of_anti (a b : β) : φ.symm a ≤ φ.symm b ↔ b ≤ a := by
  simpa only [Equiv.apply_symm_apply] using (hφ (φ.symm b) (φ.symm a)).symm

theorem orderFixedPointProperty_of_anti (h : OrderFixedPointProperty α) :
    OrderFixedPointProperty β := by
  intro f hf
  obtain ⟨a, ha⟩ := h (fun a ↦ φ.symm (f (φ a))) fun a b hab ↦
    (symm_le_symm_iff_of_anti φ hφ _ _).mpr (hf _ _ ((hφ b a).mpr hab))
  exact ⟨φ a, by simpa using congrArg φ ha⟩

theorem preservesOrder_conjPerm {e : Equiv.Perm β} (he : PreservesOrder e) :
    PreservesOrder (conjPerm φ e) := fun a b ↦ by
  simp only [conjPerm, Equiv.trans_apply]
  rw [symm_le_symm_iff_of_anti φ hφ, he, hφ]

theorem orderAutomorphismFixedPointProperty_of_anti
    (h : OrderAutomorphismFixedPointProperty α) : OrderAutomorphismFixedPointProperty β := by
  intro e he
  obtain ⟨a, ha⟩ := h _ (preservesOrder_conjPerm φ hφ he)
  exact ⟨φ a, (conjPerm_apply_eq_iff φ e a).mp ha⟩

theorem orderRigid_of_anti (h : OrderRigid α) : OrderRigid β := by
  intro e he b
  have := (conjPerm_apply_eq_iff φ e (φ.symm b)).mp (h _ (preservesOrder_conjPerm φ hφ he) _)
  simpa using this

theorem orderAutomorphismsCommute_of_anti (h : OrderAutomorphismsCommute α) :
    OrderAutomorphismsCommute β := by
  intro e f he hf b
  have := h _ _ (preservesOrder_conjPerm φ hφ he) (preservesOrder_conjPerm φ hφ hf) (φ.symm b)
  simp only [conjPerm, Equiv.trans_apply, Equiv.apply_symm_apply] at this
  exact φ.symm.injective this

end Anti

section Topological

variable [TopologicalSpace α] [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- A finite space with the upper-set topology agrees with its order complex on every
weakly invariant coordinate. -/
theorem sameWeakHomotopyCoordinates_realization [Fintype α] :
    SameWeakHomotopyCoordinates α (McCord.Realization α) :=
  (SameWeakHomotopyCoordinates.of_homeomorph
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := α)).symm).trans
    (SameWeakHomotopyCoordinates.of_weakComparison McCord.Realization.weakComparison).symm

/-- Finite posets with isomorphic comparability graphs, with their upper-set topologies, agree on
every coordinate that depends only on the weak homotopy type. -/
theorem sameWeakHomotopyCoordinates_of_comparability [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    SameWeakHomotopyCoordinates α β := by
  let := Fintype.ofFinite α
  let := Fintype.ofFinite β
  exact sameWeakHomotopyCoordinates_realization.trans
    ((SameWeakHomotopyCoordinates.of_homeomorph (McCord.Realization.congr φ hφ)).trans
      sameWeakHomotopyCoordinates_realization.symm)

/-- An anti-isomorphism of finite posets preserves the weakly invariant coordinates. -/
theorem sameWeakHomotopyCoordinates_of_anti [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a) : SameWeakHomotopyCoordinates α β :=
  sameWeakHomotopyCoordinates_of_comparability φ fun a b ↦ by rw [hφ, hφ, or_comm]

/-- The coordinates shared by a finite poset and its opposite that are proved here. -/
def Property.dualInvariant (p : Property) : Bool :=
  p.weakHomotopyInvariant || match p with
    | .empty | .sizeOne | .rigid | .abelianHomeomorphismGroup | .fixedPointProperty
    | .homeomorphismFixedPointProperty => true
    | _ => false

private theorem holds_of_anti [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a) {p : Property} (hp : p.dualInvariant = true) :
    p.holds α → p.holds β := by
  by_cases hw : p.weakHomotopyInvariant = true
  · exact (sameWeakHomotopyCoordinates_of_anti φ hφ p hw).mp
  cases p
  all_goals first
    | exact absurd (by decide) hw
    | exact absurd hp (by decide)
    | simp only [Property.holds]
  · exact fun h ↦ ⟨fun b ↦ h.false (φ.symm b)⟩
  · exact fun h ↦ (Nat.card_congr φ).symm.trans h
  · rw [rigidSpace_iff, rigidSpace_iff]
    exact orderRigid_of_anti φ hφ
  · rw [abelianHomeomorphismGroup_iff, abelianHomeomorphismGroup_iff]
    exact orderAutomorphismsCommute_of_anti φ hφ
  · rw [fixedPointProperty_iff, fixedPointProperty_iff]
    exact orderFixedPointProperty_of_anti φ hφ
  · rw [homeomorphismFixedPointProperty_iff, homeomorphismFixedPointProperty_iff]
    exact orderAutomorphismFixedPointProperty_of_anti φ hφ

/-- A finite poset and its opposite (given by an anti-isomorphism), with their upper-set
topologies, agree on every coordinate of `Property.dualInvariant`. -/
theorem holds_iff_of_anti [Finite α] [Finite β] (φ : α ≃ β) (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a)
    {p : Property} (hp : p.dualInvariant = true) : p.holds α ↔ p.holds β :=
  ⟨holds_of_anti φ hφ hp, holds_of_anti φ.symm (symm_le_symm_iff_of_anti φ hφ) hp⟩

end Topological

end TopologyByExample.FinitePoset
