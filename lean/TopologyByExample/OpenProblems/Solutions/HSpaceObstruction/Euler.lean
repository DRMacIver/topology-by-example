/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Leibniz
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.LeftScalar
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Transfer
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Unit
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Detect
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Fields
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Homeomorph.TransferInstance

/-!
# Euler characteristic of a connected H-space

Let k be the first positive degree with nonzero homology over the coefficient
field. Choose a class z of degree k and a dual functional a pairing to one.
Multiplication by z raises degree by k. The cap operation of a has a graded
commutator with multiplication by z whose diagonal acts as the identity. Its
alternating trace is zero by cyclicity, so the Euler characteristic vanishes
in the field. Only the unit homotopies are needed for the multiplication.

For a compact connected CW-complex the Euler characteristic is independent of
the field. Rational coefficients suffice unless all positive homology is torsion.
In that case a prime field detecting a nonzero integral group would have Euler
characteristic both zero and one.

The integral conclusion is the statement of Hatcher, *Algebraic Topology*,
§3.C, Exercise 9. Here we use a chain-level trace calculation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]


open CWComplexes

private theorem mul_boundary (F : Cross K X) (μ : C(X × X, X)) (x y : Total K X) :
    bd (mulChain F μ x y) = diff (mulChain F μ) x y := by
  simp only [mulChain, LinearMap.compr₂_apply, bd_push, F.boundary, diff_apply, map_add]

private theorem mul_degree (F : Cross K X) (μ : C(X × X, X)) (m n : ℕ) (x y : Total K X)
    (hx : part m x = x) (hy : part n y = y) :
    part (m + n) (mulChain F μ x y) = mulChain F μ x y := by
  simp only [mulChain, LinearMap.compr₂_apply, part_push, F.degree _ _ m n x y hx hy]

/-- A path-connected H-space with finite total homology over a field, nonzero
in some positive degree, has Euler characteristic zero in that field. -/
theorem euler_in_field [PathConnectedSpace X] [HSpace X] (N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (hpos : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology K X n)) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  classical
  let k := Nat.find hpos
  have hf : 0 < k ∧ Nontrivial (SingularHomology K X k) := Nat.find_spec hpos
  obtain ⟨hk, hn⟩ := hf
  have hmin (n : ℕ) (hn : 0 < n) (hlt : n < k) : Subsingleton (SingularHomology K X n) :=
    not_nontrivial_iff_subsingleton.mp fun h ↦ Nat.find_min hpos hlt ⟨hn, h⟩
  obtain ⟨F⟩ := exists_cross K X
  let μ : C(X × X, X) := HSpace.hmul
  let M := mulChain F μ
  let e : Total K X := pt HSpace.e
  have he : aug e = 1 := aug_pt _
  have he0 : part 0 e = e := part_gen 0 _
  obtain ⟨a, z, ha, hp, hz, hzk, haz, hprim⟩ :=
    primitive k hk hn hmin M (mul_boundary F μ) (mul_degree F μ)
      e he he0 (left_unit F k) (right_unit F k)
  obtain ⟨D⟩ := exists_cap a ha k hp HSpace.e
  let i := ContinuousMap.id X
  obtain ⟨hl, hlow⟩ := raise_parts k (M z) fun n x hx ↦ mul_degree F μ k n z x hzk hx
  have hpar : parity z = (-1 : K) ^ k • z := by
    have h := parity_inc k (proj k z)
    change parity (part k z) = (-1 : K) ^ k • part k z at h
    rwa [hzk] at h
  have hd (x : Total K X) : bd (M z x) = (-1 : K) ^ k • M z (bd x) := by
    simp only [M, mul_boundary, diff_apply, hz, hpar, map_zero, LinearMap.zero_apply,
      zero_add, map_smul, LinearMap.smul_apply]
  refine trace_of_chains k N hvan hfin (M z) (D.app i) hd (D.boundary i) hl hlow ?_
  intro n x hx hxn
  obtain ⟨w, hw⟩ := leibniz F μ D hprim z x hz hx
  change D.app i (M z x) - (M (D.app i z) x + M (twist k z) (D.app i x)) = bd w at hw
  have hw' := congrArg (hc n) hw
  rw [hc_bd, map_sub, map_add, twist_part k z hzk, map_smul, LinearMap.smul_apply,
    map_smul, sub_eq_zero] at hw'
  have hdz : bd (D.app i z) = 0 := by rw [D.boundary, hz, map_zero, smul_zero]
  have hau : aug (D.app i z) = 1 := by rw [D.augmentation, push_id, haz]
  rw [hw', left_scalar M (mul_boundary F μ) (mul_degree F μ) e he he0 n
    (left_unit F n) _ _ hdz hau hx hxn]

/-- The obstruction over coefficient fields forces an integrally nonacyclic compact connected
CW H-space to have zero Euler characteristic. -/
private theorem euler_of_hSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    [PreconnectedSpace X] [h : AdmitsHSpaceStructure X]
    (hnacyclic : ¬AcyclicSpace X) : EulerCharacteristicZeroSpace X := by
  obtain ⟨hX⟩ := h.out
  have : Nonempty X := ⟨HSpace.e⟩
  have hpath : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  by_cases hQ : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology ℚ X n)
  · obtain ⟨N, hvan, hfin, -, -, -⟩ := field_euler ℚ X
    refine ⟨N, hvan, hfin, Int.cast_injective (α := ℚ) ?_⟩
    push_cast
    exact euler_in_field N hvan hfin hQ
  · have hZ : ∃ n : ℕ, 0 < n ∧ Nontrivial (SingularHomology ℤ X n) := by
      by_contra hzero
      refine hnacyclic ⟨hpath, fun n hn ↦ not_nontrivial_iff_subsingleton.mp ?_⟩
      exact fun hnontriv ↦ hzero ⟨n, hn, hnontriv⟩
    obtain ⟨n, hn, hnontriv⟩ := hZ
    have : FinitelyGeneratedHomologySpace X := cw_compact_finitelyGeneratedHomology
    obtain ⟨K, _, hK⟩ := detect_field X n hnontriv
    obtain ⟨N, hKvan, hKfin, hQvan, -, hsum⟩ := field_euler K X
    have h0 : Module.finrank ℚ (SingularHomology ℚ X 0) = 1 := by
      rw [(pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq, Module.finrank_self]
    have hN : 0 < N := by
      by_contra hN
      have := hQvan 0 (by omega)
      have : Module.finrank ℚ (SingularHomology ℚ X 0) = 0 :=
        Module.finrank_eq_zero_of_subsingleton _ _
      omega
    have hQsum :
        (∑ n ∈ Finset.range N,
          (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ X n) : ℤ)) = 1 := by
      rw [Finset.sum_eq_single 0]
      · simp [h0]
      · intro m _ hm
        have : Subsingleton (SingularHomology ℚ X m) := not_nontrivial_iff_subsingleton.mp
          fun hnontriv ↦ hQ ⟨m, Nat.pos_of_ne_zero hm, hnontriv⟩
        simp [Module.finrank_eq_zero_of_subsingleton]
      · exact fun hmissing ↦ (hmissing (Finset.mem_range.mpr hN)).elim
    rw [hQsum] at hsum
    have heq := congrArg (Int.cast : ℤ → K) hsum
    push_cast at heq
    rw [euler_in_field N hKvan hKfin ⟨n, hn, hK⟩] at heq
    exact (zero_ne_one heq).elim

/-- If a compact connected CW-complex admits an H-space multiplication and
has nonzero reduced integral homology, its Euler characteristic vanishes. -/
theorem euler_zero_of_nonacyclic {Y : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [CWComplexSpace Y] [PreconnectedSpace Y] [AdmitsHSpaceStructure Y]
    (h : ¬AcyclicSpace Y) : EulerCharacteristicZeroSpace Y := by
  have : MetrizableSpace Y := cw_compact_metrizable
  let := metrizableSpaceMetric Y
  have : Nonempty Y := admitsHSpaceStructure_nonempty
  obtain ⟨f, hf⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := Y)
  have : Small.{0} Y := small_of_injective hf.injective
  let e := (equivShrink.{0} Y).symm
  let := e.topologicalSpace
  have : CWComplexSpace (Shrink.{0} Y) :=
    (Homeomorph.cwComplexSpace_iff e.homeomorph).mpr inferInstance
  have : CompactSpace (Shrink.{0} Y) :=
    (Homeomorph.compactSpace_iff e.homeomorph).mpr inferInstance
  have : PreconnectedSpace (Shrink.{0} Y) :=
    (Homeomorph.preconnectedSpace_iff e.homeomorph).mpr inferInstance
  have : AdmitsHSpaceStructure (Shrink.{0} Y) :=
    (Homeomorph.admitsHSpaceStructure_iff e.homeomorph).mpr inferInstance
  exact (Homeomorph.eulerCharacteristicZeroSpace_iff e.homeomorph).mp
    (euler_of_hSpace (mt (Homeomorph.acyclicSpace_iff e.homeomorph).mp h))

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
