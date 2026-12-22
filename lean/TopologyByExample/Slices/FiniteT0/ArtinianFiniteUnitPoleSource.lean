/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPoleEuler
public import TopologyByExample.Theorems.ProjectionAttach
import TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Operators.TwoPoleTransfers
import all TopologyByExample.Theorems.BinaryHomology

/-!
# Finite suspensions with prescribed algebraic invariants

The five cases are a contractible suspension, an acyclic but
noncontractible one, a rationally acyclic one with integral torsion,
a graph, and a suspension with higher homology and freely chosen Euler
characteristic. The positive pointed-contraction case is represented
by a rooted equator so that the root can be retained under decoration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.FinitePoset.Extended.Poles

open IndependentProjection TwoPoleExtension
open CWComplexes hiding HasEuler

/-- Connected homotopy patterns used by the finite constructions. -/
inductive Kind
  /-- A contractible space with a given pointed contraction sign. -/
  | unit (p : Bool)
  /-- A weakly contractible but noncontractible space. -/
  | weak
  /-- A rationally acyclic space with integral torsion. -/
  | torsion
  /-- A graph with first Betti number `n + 1`. -/
  | circles (n : ℕ)
  /-- A space with first Betti number `n`, Euler characteristic `z`,
  nonzero higher rational homology, and torsion-free homology sign `t`. -/
  | higher (n : ℕ) (z : ℤ) (t : Bool)
  deriving DecidableEq

/-- The nine homotopy coordinates for a connected space. -/
def Kind.data : Kind → HomotopyValues
  | .unit _ | .weak => HomotopyValues.contractible
  | .torsion => values 0 false false true false
  | .circles n => values (n + 1) true false false true
  | .higher n _ t => values n false false false t

/-- Euler characteristic with its integer value. -/
def Kind.euler : Kind → ℤ
  | .unit _ | .weak | .torsion => 1
  | .circles n => -(n : ℤ)
  | .higher _ z _ => z

/-- The test for a unit on a connected suspension. -/
def Kind.unitSign : Kind → Bool
  | .unit _ => true
  | _ => false

/-- The sign of pointed contractions at every point. -/
def Kind.pointed : Kind → Bool
  | .unit p => p
  | _ => false

/-- Algebraic tests which pass along homotopy equivalences. -/
structure Signature (X : Type) [TopologicalSpace X] (k : Kind) : Prop where
  /-- The nine homotopy properties. -/
  data : k.data.Agrees X
  /-- The Euler number. -/
  euler : HasEuler X k.euler
  /-- Contractibility. -/
  unit : ContractibleSpace X ↔ k.unitSign = true

/-- A finite order with the prescribed suspension and either a root or
a witnessed failure of pointed contractions after suspension. -/
structure Source (V : Type) [PartialOrder V] (k : Kind) : Prop
    extends Signature (Suspension V) k where
  /-- A bottom element suffices when all pointed contractions are required. -/
  bottom : k.pointed = true → ∃ p : V, ∀ x, p ≤ x
  /-- Failure of pointed contractions passes to an order retracting onto this one. -/
  failure : k.pointed = false → ¬ Contracts (Suspension V)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {k : Kind}

/-- Transport the three tests together. -/
theorem Signature.transfer (h : Signature X k) (e : Y ≃ₕ X) : Signature Y k :=
  ⟨h.data.of_homotopyEquiv e, h.euler.of_homotopyEquiv e,
    e.contractibleSpace_iff.trans h.unit⟩



/-- An abstract finite order with the required suspension. -/
def Available (k : Kind) : Prop :=
  ∃ (V : Type) (_ : PartialOrder V) (_ : Finite V) (_ : Nonempty V), Source V k

private theorem nonunit [Nonempty X] [Finite X] [T0Space X]
    (h : Signature (TwoPoleExtension X) k) (hu : k.unitSign = false)
    (hp : k.pointed = false) : Available k := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  have hs := h.transfer (Suspension.homeomorph X).toHomotopyEquiv
  refine ⟨X, inferInstance, inferInstance, inferInstance, hs,
    fun l ↦ (Bool.false_ne_true (hp.symm.trans l)).elim, ?_⟩
  intro _ hc
  have hk : ContractibleSpace (Suspension X) :=
    (contractible_iff_id_nullhomotopic _).mpr
      ⟨Suspension.bot false, (hc _).homotopic⟩
  exact Bool.false_ne_true (hu.symm.trans (hs.unit.mp hk))

private theorem acyclicEuler [AcyclicSpace X] : HasEuler X 1 :=
  have := acyclic_rationallyAcyclic (X := X)
  hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic

private theorem unitSignature [ContractibleSpace X] (p : Bool) : Signature X (.unit p) :=
  have := contractible_acyclic (X := X)
  ⟨HomotopyValues.agrees_contractible _, acyclicEuler, iff_of_true inferInstance rfl⟩

theorem unit (p : Bool) : Available (.unit p) := by
  cases p with
  | false =>
    have : ContractibleSpace (Suspension SingleBeat.Space) :=
      Suspension.contractible_iff.mpr SingleBeat.contractible
    exact ⟨SingleBeat.Space, inferInstance, inferInstance, inferInstance, unitSignature false,
      fun k ↦ (Bool.false_ne_true k).elim, fun _ ↦ Suspension.exception⟩
  | true =>
    have : ContractibleSpace (Suspension (Fin 1)) :=
      (contractible_iff_id_nullhomotopic _).mpr
        ⟨Suspension.bot false, (Suspension.pointed _).homotopic⟩
    exact ⟨Fin 1, inferInstance, inferInstance, inferInstance, unitSignature true,
      fun _ ↦ ⟨⊥, fun _ ↦ bot_le⟩, fun k ↦ (Bool.false_ne_true k.symm).elim⟩

private theorem eulerOne [RationallyAcyclicSpace X] : HasEuler (TwoPoleExtension X) 1 := by
  have h : HasEuler X 1 := hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic
  exact hasEuler h

theorem weak : Available .weak := by
  have := core_acyclic
  have := core_acyclic.pathConnected
  have := acyclic_rationallyAcyclic (X := Core)
  have := acyclic_torsionFreeHomology (X := Core)
  have := acyclicSpace_iff.mpr core_acyclic
  have := simplyConnectedSpace_iff_pathConnectedSpace.mpr core_acyclic.pathConnected
  have := asphericalSpace_of_acyclic_simplyConnected (X := TwoPoleExtension Core)
  have h := agrees (n := 0) (X := Core) zeroRank (iff_of_true inferInstance rfl)
    (iff_of_true inferInstance rfl) (iff_of_true inferInstance rfl) (iff_of_true inferInstance rfl)
  exact nonunit (X := Core) ⟨h, eulerOne, iff_of_false
    (fun hc ↦ core_not_contractible (contractible_finite_iff.mp hc)) Bool.false_ne_true⟩ rfl rfl

theorem torsion : Available .torsion := by
  have := plane_rational
  have := plane_rational.pathConnected
  have ha : ¬ AcyclicSpace Plane := fun _ ↦ plane_torsion acyclic_torsionFreeHomology
  have h := agrees (n := 0) (X := Plane) zeroRank
    (iff_of_false (nonGraphOfConnected ha) Bool.false_ne_true)
    (iff_of_false ha Bool.false_ne_true) (iff_of_true plane_rational rfl)
    (iff_of_false plane_torsion Bool.false_ne_true)
  exact nonunit (X := Plane) ⟨h, eulerOne, iff_of_false
    (fun _ ↦ ha (acyclicSpace_iff.mp contractible_acyclic)) Bool.false_ne_true⟩ rfl rfl

private theorem nonrational [Nonempty X] [Finite X] [T0Space X]
    {n : ℕ} {s t : Bool} {z : ℤ}
    (hn : Module.finrank ℚ (SingularHomology ℚ X 0) = n + 1)
    (he : HasEuler X (2 - z))
    (hs : AsphericalSpace (TwoPoleExtension X) ↔ s = true)
    (hq : ¬ RationallyAcyclicSpace X)
    (ht : TorsionFreeHomologySpace X ↔ t = true)
    (hk : k.data = values n s false false t) (hz : k.euler = z)
    (hu : k.unitSign = false) (hp : k.pointed = false) : Available k := by
  have ha : ¬ AcyclicSpace X := fun _ ↦ hq acyclic_rationallyAcyclic
  refine nonunit (X := X) ⟨?_, ?_, ?_⟩ hu hp
  · rw [hk]
    exact agrees hn hs (iff_of_false ha Bool.false_ne_true)
      (iff_of_false hq Bool.false_ne_true) ht
  · have h := hasEuler he
    rwa [sub_sub_cancel, ← hz] at h
  rw [hu]
  exact iff_of_false (fun _ ↦ ha (acyclicSpace_iff.mp contractible_acyclic)) Bool.false_ne_true

theorem circles (n : ℕ) : Available (.circles n) := by
  apply nonrational (finRank (n + 2)) (z := -(n : ℤ)) (s := true) (t := true) _
    (iff_of_true graph rfl) _ (iff_of_true (finFree _) rfl) rfl rfl rfl rfl
  · convert finEuler (n + 2) using 1
    omega
  intro hq
  have := hq.pathConnected
  have h := zeroRank (X := Fin (n + 2))
  rw [finRank] at h
  omega

theorem higher (n : ℕ) (z : ℤ) (t : Bool) : Available (.higher n z t) := by
  obtain ⟨X, _, _, _, _, he, hq, ht⟩ := equator (2 - z - n) t
  have ha : ¬ AcyclicSpace X := fun _ ↦ hq acyclic_rationallyAcyclic
  have he' := he.sum (finEuler n)
  rw [sub_add_cancel] at he'
  refine nonrational (sumRank n) he' (iff_of_false (nonGraph ha n) Bool.false_ne_true)
    ?_ (sumFree ht n) rfl rfl rfl rfl
  intro h
  refine hq ⟨inferInstance, fun i hi ↦ ?_⟩
  exact ((sub_sum_iff ℚ i).mp (h.vanish i hi)).1

/-- Realise the five connected cases. -/
theorem available (k : Kind) : Available k := by
  cases k with
  | unit p => exact unit p
  | weak => exact weak
  | torsion => exact torsion
  | circles n => exact circles n
  | higher n z t => exact higher n z t

end TopologyByExample.FinitePoset.Extended.Poles
