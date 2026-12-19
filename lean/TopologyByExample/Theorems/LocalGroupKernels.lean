/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.LinearAlgebra.UnitaryGroup
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Topology.Connected.TotallyDisconnected
public import TopologyByExample.Theorems.CompactCubeProducts
import TopologyByExample.Theorems.CompactCharacterGroups
import Mathlib.Analysis.CStarAlgebra.Matrix

/-!
# Small subgroups of compact groups without a Hilbert cube

Every identity neighbourhood contains the common kernel of finitely many unitary
representations. Such a subgroup contains every element all of whose positive powers
stay in a suitable open neighbourhood of the subgroup. If no such kernel inside a
given neighbourhood is totally disconnected, successive arcs yield the Hilbert cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Matrix Topology TopologicalSpace

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A closed subgroup containing all the cyclic subgroups in some open neighbourhood
of itself. -/
@[expose] public def IsolatesPowers (H : Subgroup G) : Prop :=
  IsClosed (H : Set G) ∧ ∃ V : Set G, IsOpen V ∧ (H : Set G) ⊆ V ∧
    ∀ x : G, (∀ j : ℕ, x ^ j ∈ V) → x ∈ H

namespace IsolatesPowers

/-- The whole group isolates powers. -/
public theorem top : IsolatesPowers (⊤ : Subgroup G) :=
  ⟨isClosed_univ, univ, isOpen_univ, subset_univ _, fun _ _ ↦ Subgroup.mem_top _⟩

/-- Intersecting the witnessing open sets gives the corresponding result for intersections. -/
public theorem inf {H K : Subgroup G} (hH : IsolatesPowers H) (hK : IsolatesPowers K) :
    IsolatesPowers (H ⊓ K) := by
  obtain ⟨hc, V, ho, hsub, h⟩ := hH
  obtain ⟨kc, W, ko, ksub, k⟩ := hK
  exact ⟨hc.inter kc, V ∩ W, ho.inter ko, inter_subset_inter hsub ksub, fun x hx ↦
    ⟨h x fun j ↦ (hx j).1, k x fun j ↦ (hx j).2⟩⟩

open scoped Matrix.Norms.L2Operator

private theorem unitary_small {n : ℕ} (A : unitaryGroup (Fin n) ℂ)
    (h : ∀ j : ℕ, ‖(A ^ j).val - 1‖ < 1 / 2) : A = 1 := by
  let f (j : ℕ) := ‖(A ^ j).val - 1‖
  have hd (j) : (3 / 2 : ℝ) * f j ≤ f (j * 2) := by
    let B := (A ^ j).val
    have he : (2 : ℂ) • (B - 1) = (B * B - 1) - (B - 1) * (B - 1) := by
      rw [two_smul, sub_mul, mul_sub, mul_one, one_mul]
      abel
    have ht := norm_sub_le (B * B - 1) ((B - 1) * (B - 1))
    rw [← he, norm_smul, Complex.norm_ofNat] at ht
    have hj : ‖B - 1‖ < 1 / 2 := h j
    unfold f
    rw [pow_mul, pow_two, UnitaryGroup.mul_val]
    change 3 / 2 * ‖B - 1‖ ≤ ‖B * B - 1‖
    nlinarith [norm_mul_le (B - 1) (B - 1), norm_nonneg (B - 1)]
  have hg (r : ℕ) : (3 / 2 : ℝ) ^ r * f 1 ≤ f (2 ^ r) := by
    induction r with
    | zero => rw [pow_zero, pow_zero, one_mul]
    | succ r ih =>
      rw [pow_succ', mul_assoc, pow_succ]
      exact (mul_le_mul_of_nonneg_left ih (by norm_num)).trans (hd _)
  by_contra hne
  have hp : 0 < f 1 := by
    unfold f
    rw [pow_one]
    exact norm_pos_iff.mpr (sub_ne_zero.mpr fun he ↦ hne (Subtype.ext he))
  obtain ⟨r, hr⟩ := pow_unbounded_of_one_lt (1 / 2 / f 1) (by norm_num : (1 : ℝ) < 3 / 2)
  exact not_lt.mpr (hg r) ((h _).trans ((div_lt_iff₀ hp).mp hr))

/-- The kernel of a finite-dimensional continuous unitary representation isolates powers. -/
public theorem ker {n : ℕ} (ρ : G →* unitaryGroup (Fin n) ℂ) (hc : Continuous ρ) :
    IsolatesPowers ρ.ker := by
  refine ⟨isClosed_eq hc continuous_const, {x | ‖(ρ x).val - 1‖ < 1 / 2},
    isOpen_lt (hc.subtypeVal.sub continuous_const).norm continuous_const, ?_, ?_⟩
  · intro x hx
    change ‖(ρ x).val - 1‖ < 1 / 2
    rw [MonoidHom.mem_ker.mp hx, UnitaryGroup.one_val, sub_self, norm_zero]
    norm_num
  intro x hx
  apply MonoidHom.mem_ker.mpr
  exact unitary_small _ fun j ↦ by rw [← map_pow]; exact hx j

end IsolatesPowers

variable [IsTopologicalGroup G] [CompactSpace G] [T2Space G]

/-- Every identity neighbourhood of a compact Hausdorff group contains a closed subgroup
isolating powers. -/
public theorem exists_isolatesPowers {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ H : Subgroup G, IsolatesPowers H ∧ (H : Set G) ⊆ U := by
  classical
  obtain ⟨V, hVU, ho, h1⟩ := mem_nhds_iff.mp hU
  let S := {H : Subgroup G // IsolatesPowers H}
  let W (H : S) : Set G := (H.val : Set G)ᶜ
  have hcover : Vᶜ ⊆ ⋃ H, W H := by
    intro x hx
    obtain ⟨n, ρ, hc, he⟩ := CompactGroup.exists_unitary_detector x fun h ↦ hx (h.symm ▸ h1)
    exact mem_iUnion.mpr ⟨⟨ρ.ker, .ker ρ hc⟩, he⟩
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover W
    (fun H ↦ H.property.1.isOpen_compl) hcover
  refine ⟨s.inf Subtype.val, ?_, Subset.trans ?_ hVU⟩
  · clear hs
    induction s using Finset.induction_on with
    | empty =>
      rw [Finset.inf_empty]
      exact .top
    | @insert H s _ ih =>
      rw [Finset.inf_insert]
      exact H.property.inf ih
  intro x hx
  by_contra hn
  obtain ⟨H, hH, hout⟩ := mem_iUnion₂.mp (hs hn)
  exact hout ((Finset.inf_le (f := Subtype.val) hH : s.inf Subtype.val ≤ H.val) hx)

/-- Unless a compact first-countable Hausdorff group contains the Hilbert cube, there
are arbitrarily small totally disconnected closed subgroups isolating powers. -/
public theorem exists_totallyDisconnected_isolatesPowers [FirstCountableTopology G]
    (hno : ¬∃ f : C(ℕ → unitInterval, G), IsClosedEmbedding f) {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ H : Subgroup G, IsolatesPowers H ∧ (H : Set G) ⊆ V ∧ TotallyDisconnectedSpace H := by
  by_contra! h
  obtain ⟨U, hU, _⟩ := (𝓝 (1 : G)).exists_antitone_basis
  let S := {H : Subgroup G // IsolatesPowers H ∧ (H : Set G) ⊆ V}
  have step (n : ℕ) (H : S) : ∃ K : S, K.val ≤ H.val ∧ (K.val : Set G) ⊆ U n ∧
      ∃ γ : C(unitInterval, G), (∀ t, γ t ∈ H.val) ∧
        ∀ s t, (γ s)⁻¹ * γ t ∈ K.val → s = t := by
    obtain ⟨_, ρ, γ, hc, hγ, _, hi⟩ := CompactGroup.exists_arc_in_subgroup H.val
      H.property.1.1 (h _ H.property.1 H.property.2)
    obtain ⟨B, hB, hb⟩ := exists_isolatesPowers (hU.mem_of_mem (i := n) trivial)
    let K : S := ⟨H.val ⊓ B ⊓ ρ.ker, (H.property.1.inf hB).inf (.ker ρ hc),
      fun _ hz ↦ H.property.2 hz.1.1⟩
    refine ⟨K, fun _ h ↦ h.1.1, fun _ h ↦ hb h.1.2, γ, hγ, fun s t h ↦ hi ?_⟩
    have he := MonoidHom.mem_ker.mp h.2
    rwa [map_mul, map_inv, inv_mul_eq_one] at he
  choose nextH hd hs ha using step
  obtain ⟨B, hB⟩ := exists_isolatesPowers hv
  let H : ℕ → S := Nat.rec ⟨B, hB⟩ nextH
  refine hno (CompactGroup.exists_cube_of_arcs (fun n ↦ (H n).val)
    (fun n ↦ (H n).property.1.1) (fun n ↦ hd n (H n)) ?_ (fun n ↦ ha n (H n)))
  intro g hg
  by_contra hg1
  obtain ⟨n, _, hn⟩ := hU.mem_iff.mp (compl_singleton_mem_nhds (Ne.symm hg1))
  exact hn (hs n (H n) (hg (n + 1))) rfl

end TopologyByExample.LocalGroup
