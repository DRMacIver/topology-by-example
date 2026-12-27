/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoarseningSingular
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Algebraic invariants of sequentially equivalent spaces

The same convergent sequences with the same limits suffice for transporting
homotopies on first countable domains. In particular, this preserves weak
contractibility. We also record the consequences of the group and module
isomorphisms for finiteness, torsion, acyclicity and the Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.SeqEquiv

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (s : SeqEquiv X Y)

section Maps

variable {D : Type*} [TopologicalSpace D] [FirstCountableTopology D] {f g : C(D, X)}

/-- A homotopy remains continuous on postcomposing with a sequential equivalence. -/
theorem homotopic (h : f.Homotopic g) : (s.mapEquiv D f).Homotopic (s.mapEquiv D g) := by
  obtain ⟨H⟩ := h
  exact ⟨{
    toFun := s.e ∘ H
    continuous_toFun := s.continuous_comp H.continuous
    map_zero_left := fun d ↦ congrArg s.e (H.apply_zero d)
    map_one_left := fun d ↦ congrArg s.e (H.apply_one d)
  }⟩

/-- Homotopy of maps from a first countable space can be tested on either side. -/
theorem homotopic_iff :
    (s.mapEquiv D f).Homotopic (s.mapEquiv D g) ↔ f.Homotopic g := by
  refine ⟨fun h ↦ ?_, s.homotopic⟩
  have hh := s.symm.homotopic h
  change ((s.mapEquiv D).symm _).Homotopic ((s.mapEquiv D).symm _) at hh
  simpa only [Equiv.symm_apply_apply] using hh

/-- A nullhomotopy on a first countable domain transports with its endpoint. -/
theorem nullhomotopic (h : f.Nullhomotopic) : (s.mapEquiv D f).Nullhomotopic := by
  obtain ⟨x, hx⟩ := h
  exact ⟨s.e x, s.homotopic hx⟩

end Maps

include s

private theorem weak (h : LocalHomotopy.WeakContractible X) :
    LocalHomotopy.WeakContractible Y := by
  refine ⟨h.1.map s.e, fun n f ↦ ?_⟩
  obtain ⟨g, rfl⟩ := (s.mapEquiv _).surjective f
  exact s.nullhomotopic (h.2 n g)

/-- Weak contractibility is determined by sequences, including in degree zero. -/
theorem weakContractible_iff :
    LocalHomotopy.WeakContractible X ↔ LocalHomotopy.WeakContractible Y :=
  ⟨s.weak, s.symm.weak⟩

/-- A path can be carried across without a continuous map of ambient spaces. -/
theorem joined {x y : X} (h : Joined x y) : Joined (s.e x) (s.e y) := by
  obtain ⟨p⟩ := h
  exact ⟨⟨⟨s.e ∘ p, s.continuous_comp p.continuous⟩,
    congrArg s.e p.source, congrArg s.e p.target⟩⟩

/-- Path preconnectedness, with the empty space allowed. -/
theorem pathPreconnectedSpace_iff : PathPreconnectedSpace X ↔ PathPreconnectedSpace Y := by
  have aux {A B : Type u} [TopologicalSpace A] [TopologicalSpace B] (e : SeqEquiv A B)
      (h : PathPreconnectedSpace A) : PathPreconnectedSpace B := by
    refine ⟨fun a b ↦ ?_⟩
    obtain ⟨x, rfl⟩ := e.e.surjective a
    obtain ⟨y, rfl⟩ := e.e.surjective b
    exact e.joined (h.joined x y)
  exact ⟨aux s, aux s.symm⟩

/-- Nonempty path connectedness is preserved in both directions. -/
theorem pathConnectedSpace_iff : PathConnectedSpace X ↔ PathConnectedSpace Y :=
  ⟨fun h ↦ ⟨h.nonempty.map s.e, (s.pathPreconnectedSpace_iff.mp inferInstance).joined⟩,
    fun h ↦ ⟨h.nonempty.map s.e.symm, (s.pathPreconnectedSpace_iff.mpr inferInstance).joined⟩⟩

private theorem simply (h : SimplyConnectedSpace Y) : SimplyConnectedSpace X := by
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨s.pathConnectedSpace_iff.mpr inferInstance, fun x p ↦ ?_⟩
  have : Subsingleton (FundamentalGroup X x) := (s.fundamentalEquiv x).injective.subsingleton
  exact Quotient.exact (congrArg FundamentalGroup.toPath
    (Subsingleton.elim (.of ⟦p⟧ : FundamentalGroup X x) 1))

/-- Simple connectedness is determined by paths and their homotopies. -/
theorem simplyConnectedSpace_iff : SimplyConnectedSpace X ↔ SimplyConnectedSpace Y :=
  ⟨s.symm.simply, s.simply⟩

private theorem aspherical (h : AsphericalSpace Y) : AsphericalSpace X :=
  ⟨fun x n hn ↦
    have := h.out (s.e x) n hn
    (s.homotopyEquiv x n).subsingleton⟩

/-- Triviality of every higher homotopy group is unchanged. -/
theorem aspherical_iff : AsphericalSpace X ↔ AsphericalSpace Y :=
  ⟨s.symm.aspherical, s.aspherical⟩

private theorem finiteFundamental (h : FiniteFundamentalGroupSpace Y) :
    FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦
    have := h.out (s.e x)
    Finite.of_injective _ (s.fundamentalEquiv x).injective⟩

/-- Finiteness of the fundamental groups at all basepoints. -/
theorem finiteFundamental_iff : FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y :=
  ⟨s.symm.finiteFundamental, s.finiteFundamental⟩

private theorem fgFundamental (h : FinitelyGeneratedFundamentalGroupSpace Y) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.out (s.e x)
  let e := (s.fundamentalEquiv x).symm
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Finite generation of the fundamental groups at all basepoints. -/
theorem fgFundamental_iff :
    FinitelyGeneratedFundamentalGroupSpace X ↔ FinitelyGeneratedFundamentalGroupSpace Y :=
  ⟨s.symm.fgFundamental, s.fgFundamental⟩

private theorem abelian (h : AbelianFundamentalGroupSpace Y) : AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ ?_⟩
  apply (s.fundamentalEquiv x).injective
  rw [map_mul, map_mul]
  exact h.out _ _ _

/-- Commutativity of all fundamental groups. -/
theorem abelian_iff : AbelianFundamentalGroupSpace X ↔ AbelianFundamentalGroupSpace Y :=
  ⟨s.symm.abelian, s.abelian⟩

private theorem torsionFreeFundamental (h : TorsionFreeFundamentalGroupSpace Y) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  let e := s.fundamentalEquiv x
  apply e.injective
  rw [map_one]
  exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Torsion-freeness of all fundamental groups. -/
theorem torsionFreeFundamental_iff :
    TorsionFreeFundamentalGroupSpace X ↔ TorsionFreeFundamentalGroupSpace Y :=
  ⟨s.symm.torsionFreeFundamental, s.torsionFreeFundamental⟩

/-- Vanishing of singular homology in any one degree over a commutative ring. -/
theorem vanishing_iff (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R X n) ↔ Subsingleton (SingularHomology R Y n) :=
  ⟨fun _ ↦ (s.homEquiv R n).symm.toEquiv.subsingleton,
    fun _ ↦ (s.homEquiv R n).toEquiv.subsingleton⟩

/-- Finite generation of singular homology in any one degree over a commutative ring. -/
theorem finite_iff (R : Type) [CommRing R] (n : ℕ) :
    Module.Finite R (SingularHomology R X n) ↔ Module.Finite R (SingularHomology R Y n) :=
  ⟨fun _ ↦ Module.Finite.equiv (s.homEquiv R n),
    fun _ ↦ Module.Finite.equiv (s.homEquiv R n).symm⟩

/-- Vanishing of the first integral homology group. -/
theorem trivialFirst_iff : TrivialFirstHomologySpace X ↔ TrivialFirstHomologySpace Y :=
  ⟨fun h ↦ ⟨(s.vanishing_iff ℤ 1).mp h.out⟩, fun h ↦ ⟨(s.vanishing_iff ℤ 1).mpr h.out⟩⟩

/-- Integral acyclicity includes the nonempty path connectedness requirement. -/
theorem acyclic_iff : AcyclicSpace X ↔ AcyclicSpace Y :=
  ⟨fun h ↦ ⟨s.pathConnectedSpace_iff.mp h.pathConnected,
      fun n hn ↦ (s.vanishing_iff ℤ n).mp (h.vanish n hn)⟩,
    fun h ↦ ⟨s.pathConnectedSpace_iff.mpr h.pathConnected,
      fun n hn ↦ (s.vanishing_iff ℤ n).mpr (h.vanish n hn)⟩⟩

/-- Rational acyclicity is also unchanged. -/
theorem rational_iff : RationallyAcyclicSpace X ↔ RationallyAcyclicSpace Y :=
  ⟨fun h ↦ ⟨s.pathConnectedSpace_iff.mp h.pathConnected,
      fun n hn ↦ (s.vanishing_iff ℚ n).mp (h.vanish n hn)⟩,
    fun h ↦ ⟨s.pathConnectedSpace_iff.mpr h.pathConnected,
      fun n hn ↦ (s.vanishing_iff ℚ n).mpr (h.vanish n hn)⟩⟩

private theorem torsionFree (h : TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := s.homEquiv ℤ n
  apply e.injective
  rw [map_zero]
  exact h.out n (e x) k hk (by rw [← map_nsmul, hx, map_zero])

/-- Absence of torsion in all integral singular homology groups. -/
theorem torsionFree_iff : TorsionFreeHomologySpace X ↔ TorsionFreeHomologySpace Y :=
  ⟨s.symm.torsionFree, s.torsionFree⟩

private theorem fg (h : FinitelyGeneratedHomologySpace Y) : FinitelyGeneratedHomologySpace X := by
  obtain ⟨N, hv⟩ := h.bounded
  exact ⟨⟨N, fun n hn ↦ (s.vanishing_iff ℤ n).mpr (hv n hn)⟩,
    fun n ↦ (s.finite_iff ℤ n).mpr (h.fg n)⟩

/-- Boundedness and finite generation of integral homology. -/
theorem fg_iff : FinitelyGeneratedHomologySpace X ↔ FinitelyGeneratedHomologySpace Y :=
  ⟨s.symm.fg, s.fg⟩

private theorem euler (h : EulerCharacteristicZeroSpace Y) : EulerCharacteristicZeroSpace X := by
  obtain ⟨N, hv, hf, hs⟩ := h.out
  refine ⟨N, fun n hn ↦ (s.vanishing_iff ℚ n).mpr (hv n hn),
    fun n ↦ (s.finite_iff ℚ n).mpr (hf n), ?_⟩
  convert hs using 2 with n _
  rw [(s.homEquiv ℚ n).finrank_eq]

/-- Existence and vanishing of the finite rational Euler characteristic. -/
theorem euler_iff : EulerCharacteristicZeroSpace X ↔ EulerCharacteristicZeroSpace Y :=
  ⟨s.symm.euler, s.euler⟩

end TopologyByExample.SeqEquiv
