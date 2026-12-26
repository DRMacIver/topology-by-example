/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SingularHomologyBase
public import TopologyByExample.Theorems.SparseTwin012
import all TopologyByExample.Theorems.AcyclicTransfers
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.LeafBundle001
import TopologyByExample.Theorems.WeakSphere

/-!
# Algebraic properties under comparison maps

Compare the groups at every point with those at its image and use surjectivity
on points to transfer the universal statements in both directions. The module
isomorphisms preserve the rational Betti numbers in all degrees. For quotient
maps reflecting the existence of paths, path components and preconnectedness
are controlled without local hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open CategoryTheory

namespace TopologyByExample

universe u

/-- The connectedness, homotopy and homology properties compared by a weak equivalence. -/
structure AlgebraicAgreement (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Prop where
  /-- Emptiness. -/
  empty : IsEmpty X ↔ IsEmpty Y
  /-- Connectedness with the empty space allowed. -/
  connected : PreconnectedSpace X ↔ PreconnectedSpace Y
  /-- Path connectedness. -/
  paths : PathConnectedSpace X ↔ PathConnectedSpace Y
  /-- Simple connectivity. -/
  simple : SimplyConnectedSpace X ↔ SimplyConnectedSpace Y
  /-- Vanishing of higher homotopy groups. -/
  aspherical : AsphericalSpace X ↔ AsphericalSpace Y
  /-- Weak contractibility. -/
  weak : LocalHomotopy.WeakContractible X ↔ LocalHomotopy.WeakContractible Y
  /-- Commutativity of all fundamental groups. -/
  abelian : AbelianFundamentalGroupSpace X ↔ AbelianFundamentalGroupSpace Y
  /-- Finiteness of all fundamental groups. -/
  finite : FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y
  /-- Torsion-freeness of all fundamental groups. -/
  torsionFree : TorsionFreeFundamentalGroupSpace X ↔ TorsionFreeFundamentalGroupSpace Y
  /-- Finite generation of all fundamental groups. -/
  fg : FinitelyGeneratedFundamentalGroupSpace X ↔ FinitelyGeneratedFundamentalGroupSpace Y
  /-- Integral acyclicity. -/
  acyclic : AcyclicSpace X ↔ AcyclicSpace Y
  /-- Rational acyclicity. -/
  rational : RationallyAcyclicSpace X ↔ RationallyAcyclicSpace Y
  /-- Triviality of first integral homology. -/
  first : TrivialFirstHomologySpace X ↔ TrivialFirstHomologySpace Y
  /-- Torsion-freeness of integral homology. -/
  torsionFreeHomology : TorsionFreeHomologySpace X ↔ TorsionFreeHomologySpace Y
  /-- Finite generation of total integral homology. -/
  fgHomology : FinitelyGeneratedHomologySpace X ↔ FinitelyGeneratedHomologySpace Y
  /-- Vanishing Euler characteristic. -/
  euler : EulerCharacteristicZeroSpace X ↔ EulerCharacteristicZeroSpace Y

namespace AlgebraicAgreement

open CWComplexes

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem simple_iff : SimplyConnectedSpace X ↔
    PathConnectedSpace X ∧ FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X :=
  ⟨fun _ ↦ ⟨inferInstance, simplyConnected_finiteFundamentalGroup,
    simplyConnected_torsionFreeFundamentalGroup⟩,
    fun ⟨_, _, _⟩ ↦ pathConnected_finite_torsionFree_simplyConnected⟩

private theorem weak_iff :
    LocalHomotopy.WeakContractible X ↔ SimplyConnectedSpace X ∧ AsphericalSpace X :=
  ⟨fun h ↦ ⟨LocalHomotopy.simplyConnected_of_weak h, LocalHomotopy.aspherical_of_weak h⟩,
    fun ⟨_, _⟩ ↦ ForbiddenTriples.weakContractible_of_simplyConnected_aspherical⟩

private theorem torsion_of_equiv {G H : Type u} [Group G] [Group H] (e : G ≃* H)
    (h : ∀ a : H, ∀ n : ℕ, n ≠ 0 → a ^ n = 1 → a = 1) :
    ∀ a : G, ∀ n : ℕ, n ≠ 0 → a ^ n = 1 → a = 1 := by
  intro a n hn he
  apply e.injective
  rw [map_one]
  exact h (e a) n hn (by rw [← map_pow, he, map_one])

private theorem abelian_of_equiv {G H : Type u} [Group G] [Group H] (e : G ≃* H)
    (h : ∀ a b : H, a * b = b * a) : ∀ a b : G, a * b = b * a :=
  fun a b ↦ e.injective (by rw [map_mul, map_mul, h (e a) (e b)])

/-- A continuous surjection reflecting preconnectedness and path connectedness
gives algebraic agreement if it induces isomorphisms on positive homotopy groups
and on integral and rational homology. -/
theorem of_surjective (r : C(X, Y)) (hs : Function.Surjective r)
    (hc : PreconnectedSpace Y → PreconnectedSpace X)
    (hj : PathConnectedSpace Y → PathConnectedSpace X)
    (hp : ∀ x n, Function.Bijective (homotopyGroupMapHom (N := Fin (n + 1)) r x))
    (hz : ∀ n, IsIso (singularHomologyMap ℤ r n))
    (hq : ∀ n, IsIso (singularHomologyMap ℚ r n)) :
    AlgebraicAgreement X Y := by
  have he : IsEmpty X ↔ IsEmpty Y :=
    ⟨fun _ ↦ Function.isEmpty (Function.surjInv hs), fun _ ↦ Function.isEmpty r⟩
  have hconn : PreconnectedSpace X ↔ PreconnectedSpace Y :=
    ⟨fun _ ↦ hs.denseRange.preconnectedSpace r.continuous, hc⟩
  have hpath : PathConnectedSpace X ↔ PathConnectedSpace Y :=
    ⟨fun _ ↦ hs.pathConnectedSpace r.continuous, hj⟩
  let e (x : X) : FundamentalGroup X x ≃* FundamentalGroup Y (r x) :=
    HomotopyGroup.pi1MulEquivFundamentalGroup.symm.trans
      ((MulEquiv.ofBijective _ (hp x 0)).trans HomotopyGroup.pi1MulEquivFundamentalGroup)
  have hf : FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y := by
    constructor
    · refine fun h ↦ ⟨fun y ↦ ?_⟩
      obtain ⟨x, rfl⟩ := hs y
      have := h.out x
      exact Finite.of_surjective _ (e x).surjective
    exact fun h ↦ ⟨fun x ↦ by
      have := h.out (r x)
      exact Finite.of_injective _ (e x).injective⟩
  have ht : TorsionFreeFundamentalGroupSpace X ↔ TorsionFreeFundamentalGroupSpace Y := by
    constructor
    · refine fun h ↦ ⟨fun y ↦ ?_⟩
      obtain ⟨x, rfl⟩ := hs y
      exact torsion_of_equiv (e x).symm (h.out x)
    exact fun h ↦ ⟨fun x ↦ torsion_of_equiv (e x) (h.out _)⟩
  have ha : AsphericalSpace X ↔ AsphericalSpace Y := by
    constructor
    · refine fun h ↦ ⟨fun y n hn ↦ ?_⟩
      obtain ⟨x, rfl⟩ := hs y
      obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
      exact (Equiv.ofBijective _ (hp x n)).subsingleton_congr.mp (h.out _ _ hn)
    refine fun h ↦ ⟨fun x n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
    exact (Equiv.ofBijective _ (hp x n)).subsingleton_congr.mpr (h.out _ _ hn)
  have hsimple := simple_iff.trans ((and_congr hpath (and_congr hf ht)).trans simple_iff.symm)
  let Z (n : ℕ) := have := hz n; (asIso (singularHomologyMap ℤ r n)).toLinearEquiv
  let Q (n : ℕ) := have := hq n; (asIso (singularHomologyMap ℚ r n)).toLinearEquiv
  refine ⟨he, hconn, hpath,
    hsimple, ha, weak_iff.trans ((and_congr hsimple ha).trans weak_iff.symm),
    ?_, hf, ht, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · constructor
    · refine fun h ↦ ⟨fun y ↦ ?_⟩
      obtain ⟨x, rfl⟩ := hs y
      exact abelian_of_equiv (e x).symm (h.out x)
    exact fun h ↦ ⟨fun x ↦ abelian_of_equiv (e x) (h.out _)⟩
  · constructor
    · refine fun h ↦ ⟨fun y ↦ ?_⟩
      obtain ⟨x, rfl⟩ := hs y
      have := h.out x
      exact Group.fg_of_surjective (f := (e x).toMonoidHom) (e x).surjective
    refine fun h ↦ ⟨fun x ↦ ?_⟩
    have := h.out (r x)
    exact Group.fg_of_surjective (f := (e x).symm.toMonoidHom) (e x).symm.surjective
  · exact ⟨fun h ↦ ⟨hpath.mp h.pathConnected,
      fun n hn ↦ (Z n).toEquiv.subsingleton_congr.mp (h.vanish n hn)⟩,
      fun h ↦ ⟨hpath.mpr h.pathConnected,
      fun n hn ↦ (Z n).toEquiv.subsingleton_congr.mpr (h.vanish n hn)⟩⟩
  · exact ⟨fun h ↦ ⟨hpath.mp h.pathConnected,
      fun n hn ↦ (Q n).toEquiv.subsingleton_congr.mp (h.vanish n hn)⟩,
      fun h ↦ ⟨hpath.mpr h.pathConnected,
      fun n hn ↦ (Q n).toEquiv.subsingleton_congr.mpr (h.vanish n hn)⟩⟩
  · have h := (Z 1).toEquiv.subsingleton_congr
    exact ⟨fun t ↦ ⟨h.mp t.out⟩, fun t ↦ ⟨h.mpr t.out⟩⟩
  · exact ⟨AcyclicFactor.torsionFree_of_equiv (fun n ↦ (Z n).symm),
      AcyclicFactor.torsionFree_of_equiv Z⟩
  · exact ⟨AcyclicFactor.finite_of_equiv Z,
      AcyclicFactor.finite_of_equiv fun n ↦ (Z n).symm⟩
  · exact ⟨AcyclicFactor.euler_of_equiv Q,
      AcyclicFactor.euler_of_equiv fun n ↦ (Q n).symm⟩

/-- For a quotient map reflecting the existence of paths between points, the
comparison of groups suffices without local connectedness assumptions. -/
theorem of_quotient (r : C(X, Y)) (hr : Topology.IsQuotientMap r)
    (hj : ∀ x y, Joined (r x) (r y) → Joined x y)
    (hp : ∀ x n, Function.Bijective (homotopyGroupMapHom (N := Fin (n + 1)) r x))
    (hz : ∀ n, IsIso (singularHomologyMap ℤ r n))
    (hq : ∀ n, IsIso (singularHomologyMap ℚ r n)) :
    AlgebraicAgreement X Y := by
  refine of_surjective r hr.surjective ?_ ?_ hp hz hq
  · intro h
    apply preconnectedSpace_of_forall_constant
    intro g hg x y
    let i := Function.surjInv hr.surjective
    have he (z : X) : g (i (r z)) = g z := by
      have hi : r (i (r z)) = r z := Function.surjInv_eq hr.surjective _
      obtain ⟨p⟩ := hj (i (r z)) z (by rw [hi])
      simpa using (hg.comp p.continuous).isConst_of_preconnectedSpace 0 1
    have hc : Continuous (g ∘ i) := hr.continuous_iff.mpr (by
      rw [show (g ∘ i) ∘ r = g from funext he]
      exact hg)
    exact (he x).symm.trans ((hc.isConst_of_preconnectedSpace (r x) (r y)).trans (he y))
  intro h
  exact ⟨h.nonempty.map (Function.surjInv hr.surjective),
    fun x y ↦ hj x y (h.joined (r x) (r y))⟩

/-- A retract preserving path components, homotopy groups and singular homology
preserves and reflects the corresponding algebraic properties. -/
theorem of_retraction [LocallyPathConnectedSpace X] [LocallyPathConnectedSpace Y]
    (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (hj : ∀ x, Joined x (i (r x)))
    (hp : ∀ x n, Function.Bijective (homotopyGroupMapHom (N := Fin (n + 1)) r x))
    (hh : ∀ (R : Type) [CommRing R] n, IsIso (singularHomologyMap R r n)) :
    AlgebraicAgreement X Y :=
  of_quotient r (.of_inverse i.continuous r.continuous hr)
    (fun x y h ↦ (hj x).trans ((h.map i.continuous).trans (hj y).symm))
    hp (hh ℤ) (hh ℚ)

end AlgebraicAgreement

end TopologyByExample
