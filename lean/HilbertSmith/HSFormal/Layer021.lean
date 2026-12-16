/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer006
public import HSFormal.Layer014
public import HSFormal.Layer016
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Piecewise
public import TauCeti.AlgebraicTopology.Part01
import all TauCeti.Topology.All

/-!
# `HSFormal.Layer021`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Montgomery
section _Consolidated_001

@[expose] public section

/-!
# Montgomery's theorem on pointwise periodic homeomorphisms, from Newman's theorem

This file proves `HSFormal.pointwisePeriodicIsPeriodic_of_uniformNewman`: the published input
`HSFormal.PointwisePeriodicIsPeriodic` ([Mon37]) follows from `HSFormal.UniformNewman`
([Pa18, Theorem (Newman)]), which is used only for finite cyclic groups acting on connected open
subsets of the manifold with *zero* displacement on an open set. No uniformity of `ε` is used.

Write `F N = Fix (f^[N])` (closed, `f`-invariant) and `O = ⋃ N, int F (N+1)`, the set of points
near which the period is bounded.

* `HSFormal.newman_rigidity` (Newman): a periodic homeomorphism of a connected open `D ⊆ M`
  that is the identity on a nonempty open subset of `D` is the identity on `D`. The cyclic group
  it generates is finite and discrete, hence a compact Lie group of dimension `0`, acting
  effectively on the connected manifold `D` with displacement `0 < ε` on the open set.
* `HSFormal.mem_interior_perSet_of_mem_closure`: if `y ∈ int F (K+1) ∩ closure (int F (N+1))`
  then `y ∈ int F (N+1)` (apply rigidity to `f^[N+1]` on the component of `y` in `int F (K+1)`).
* `HSFormal.boundedSet_eq_univ`: `O = M`. Otherwise Baire on the closed set `Z = M \ O` gives `k`
  and an open `V` with `∅ ≠ V ∩ Z ⊆ F (k+1)`. Let `g = f^[k+1]`, `y ∈ V ∩ Z`, and `D` the
  component of `y` in `int (O ∪ F (k+1))`; `g` maps `D` to itself and fixes `D ∩ Z`. Some
  `w ∈ D ∩ O` is moved by `g` (else `y ∈ O`); say `w ∈ int F (m+1)`, and `Ω = D ∩ int F (m+1)`.
  By the previous step `g` fixes `D ∩ frontier Ω`, so `h = g` on `Ω`, `id` off `Ω`, is a
  periodic homeomorphism of `D`. If `Ω` is not dense in `D`, rigidity gives `h = id`,
  contradicting `h w = g w ≠ w`; if it is dense, `g^[m+1] = id` on `D`, so `y ∈ O`.
* Finally each `int F (N+1)` is clopen in `M = O`, so `f^[N+1] = id` on the connected `M`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter Topology
open scoped Manifold ContDiff Topology

namespace HSFormal

/-- A discrete group is a Lie group (of dimension `0`). -/
theorem isLieGroup_of_discreteTopology (C : Type) [Group C] [TopologicalSpace C]
    [DiscreteTopology C] : IsLieGroup C := by
  let : ChartedSpace (EuclideanSpace ℝ (Fin 0)) C := ChartedSpace.ofDiscreteTopology
  refine ⟨0, this, ?_⟩
  have : IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin 0)) ∞ C := IsManifold.of_discreteTopology _
  exact { contMDiff_mul := contMDiff_of_discreteTopology,
          contMDiff_inv := contMDiff_of_discreteTopology }

/-- **Newman's rigidity** (from `HSFormal.UniformNewman` for finite cyclic groups): a map `h`
which restricts to a periodic homeomorphism of a connected open set `D` and is the identity on a
nonempty open subset of `D` is the identity on `D`. -/
theorem newman_rigidity (hN : UniformNewman) {n : ℕ} {M : Type} [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {D U : Set M} (hD : IsOpen D) (hDc : IsConnected D) (hU : IsOpen U)
    (hUD : (U ∩ D).Nonempty) {h : M → M} (hmaps : MapsTo h D D) (hcont : ContinuousOn h D)
    {m : ℕ} (hper : ∀ x ∈ D, h^[m + 1] x = x) (hfix : ∀ x ∈ U ∩ D, h x = x) :
    ∀ x ∈ D, h x = x := by
  set D' : TopologicalSpace.Opens M := ⟨D, hD⟩
  have : ConnectedSpace D' := isConnected_iff_connectedSpace.mp hDc
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace D' := TopologicalSpace.metrizableSpaceMetric D'
  let H : D' → D' := fun x => ⟨h x, hmaps x.2⟩
  have hHit : ∀ (k : ℕ) (x : D'), ((H^[k] x : D') : M) = h^[k] x := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih => intro x; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
  have hHper : ∀ x : D', H^[m + 1] x = x := fun x => Subtype.ext ((hHit _ x).trans (hper x x.2))
  have hHc : Continuous H := (hcont.domRestrict).subtype_mk _
  let σ : Equiv.Perm D' :=
    { toFun := H
      invFun := H^[m]
      left_inv := fun x => by
        rw [← Function.iterate_succ_apply H m x]; exact hHper x
      right_inv := fun x => by
        rw [← Function.iterate_succ_apply' H m x]; exact hHper x }
  have hσpow : ∀ k : ℕ, ⇑(σ ^ k) = H^[k] := fun k => Equiv.Perm.coe_pow σ k
  have hσfin : IsOfFinOrder σ := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨m + 1, Nat.succ_pos m, Equiv.ext fun x => by rw [hσpow]; exact hHper x⟩
  let C := Subgroup.zpowers σ
  let : TopologicalSpace C := ⊥
  have : DiscreteTopology C := ⟨rfl⟩
  have : Finite C := finite_zpowers.2 hσfin
  have hCcont : ∀ c : C, Continuous fun x : D' => c • x := by
    intro c
    obtain ⟨k, hk⟩ := (hσfin.mem_powers_iff_mem_zpowers).2 c.2
    have : (fun x : D' => c • x) = H^[k] := by
      funext x
      rw [Subgroup.smul_def, ← hk, Equiv.Perm.smul_def, hσpow]
    rw [this]
    exact hHc.iterate k
  have : ContinuousSMul C D' :=
    ⟨continuous_prod_of_discrete_left.2 fun c => hCcont c⟩
  set U' : Set D' := Subtype.val ⁻¹' U
  have hU' : IsOpen U' := hU.preimage continuous_subtypeVal
  have hU'ne : U'.Nonempty := by
    obtain ⟨x, hxU, hxD⟩ := hUD
    exact ⟨⟨x, hxD⟩, hxU⟩
  obtain ⟨ε, hε, hC⟩ := hN n D' U' hU' hU'ne
  have hstab : ∀ x ∈ U', ∀ c : C, c • x = x := by
    intro x hx c
    have hσx : σ ∈ MulAction.stabilizer (Equiv.Perm D') x :=
      Subtype.ext (hfix x ⟨hx, x.2⟩)
    have := (Subgroup.zpowers_le.2 hσx) c.2
    exact this
  have htriv := hC C (isLieGroup_of_discreteTopology C)
    (fun c x hx => by rw [hstab x hx c, dist_self]; exact hε)
  intro x hx
  have := htriv ⟨σ, Subgroup.mem_zpowers σ⟩ ⟨x, hx⟩
  exact congrArg Subtype.val this

section Montgomery

variable {M : Type} [TopologicalSpace M]

/-- The points fixed by `f^[N]`. -/
def perSet (f : M ≃ₜ M) (N : ℕ) : Set M := {x | f^[N] x = x}

theorem isClosed_perSet [T2Space M] (f : M ≃ₜ M) (N : ℕ) : IsClosed (perSet f N) :=
  isClosed_eq (f.continuous.iterate N) continuous_id

theorem mapsTo_perSet (f : M ≃ₜ M) (N : ℕ) : MapsTo f (perSet f N) (perSet f N) := by
  intro x hx
  change f^[N] (f x) = f x
  rw [← Function.iterate_succ_apply, Function.iterate_succ_apply', hx]

theorem mapsTo_interior_of_mapsTo (f : M ≃ₜ M) {S : Set M} (hS : MapsTo f S S) :
    MapsTo f (interior S) (interior S) := by
  intro x hx
  have : f '' interior S ⊆ interior S := by
    rw [f.image_interior]; exact interior_mono (image_subset_iff.2 hS)
  exact this (mem_image_of_mem f hx)

theorem iterate_mapsTo_interior_perSet (f : M ≃ₜ M) (N j : ℕ) :
    MapsTo f^[j] (interior (perSet f N)) (interior (perSet f N)) :=
  (mapsTo_interior_of_mapsTo f (mapsTo_perSet f N)).iterate j

/-- A point of period dividing `N` has period dividing every multiple of `N`. -/
theorem iterate_iterate_eq_of_mem_perSet (f : M ≃ₜ M) {N : ℕ} (j : ℕ) {x : M}
    (hx : x ∈ perSet f N) : (f^[j])^[N] x = x := by
  rw [← Function.iterate_mul, mul_comm]
  exact Function.IsPeriodicPt.mul_const hx j

/-- The set of points near which the period is bounded. -/
def boundedSet (f : M ≃ₜ M) : Set M := ⋃ N : ℕ, interior (perSet f (N + 1))

theorem interior_perSet_subset_boundedSet (f : M ≃ₜ M) {N : ℕ} (hN : 0 < N) :
    interior (perSet f N) ⊆ boundedSet f := by
  intro x hx
  obtain ⟨N', rfl⟩ := Nat.exists_eq_add_of_lt hN
  exact mem_iUnion.2 ⟨N', by simpa [add_comm] using hx⟩

/-- **Local closedness** (Newman). If `f^[K+1] = id` near `y` and `y` is a limit of points near
which `f^[N+1] = id`, then `f^[N+1] = id` near `y`. -/
theorem mem_interior_perSet_of_mem_closure (hN : UniformNewman) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) {K N : ℕ} {y : M}
    (hyK : y ∈ interior (perSet f (K + 1)))
    (hyN : y ∈ closure (interior (perSet f (N + 1)))) :
    y ∈ interior (perSet f (N + 1)) := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  set C := connectedComponentIn (interior (perSet f (K + 1))) y
  have hCo : IsOpen C := isOpen_interior.connectedComponentIn
  have hCc : IsConnected C := isConnected_connectedComponentIn_iff.2 hyK
  have hyC : y ∈ C := mem_connectedComponentIn hyK
  have hCsub : C ⊆ interior (perSet f (K + 1)) := connectedComponentIn_subset _ _
  set g := f^[N + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y :=
    (closure_minimal interior_subset (isClosed_perSet f (N + 1))) hyN
  have hgC : MapsTo g C C := by
    intro x hx
    have hsub : g '' C ⊆ C := by
      refine (hCc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyC, hgy⟩ ?_
      rintro _ ⟨z, hz, rfl⟩
      exact iterate_mapsTo_interior_perSet f (K + 1) (N + 1) (hCsub hz)
    exact hsub (mem_image_of_mem g hx)
  have hfix := newman_rigidity hN (n := n) hCo hCc isOpen_interior
      (by
        obtain ⟨z, hz⟩ := mem_closure_iff.1 hyN C hCo hyC
        exact ⟨z, hz.2, hz.1⟩)
      hgC hgc.continuousOn (m := K)
      (fun x hx => iterate_iterate_eq_of_mem_perSet f (N + 1) (interior_subset (hCsub hx)))
      (fun x hx => by have := interior_subset hx.1; exact this)
  have hCN : C ⊆ interior (perSet f (N + 1)) := interior_maximal (fun x hx => hfix x hx) hCo
  exact hCN hyC

theorem mapsTo_boundedSet (f : M ≃ₜ M) : MapsTo f (boundedSet f) (boundedSet f) := by
  intro x hx
  obtain ⟨N, hN⟩ := mem_iUnion.1 hx
  exact mem_iUnion.2 ⟨N, mapsTo_interior_of_mapsTo f (mapsTo_perSet f (N + 1)) hN⟩

/-- **Baire + Newman**: for a pointwise periodic homeomorphism, the period is bounded near every
point. -/
theorem boundedSet_eq_univ (hN : UniformNewman) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) (hf : ∀ x, ∃ k, 0 < k ∧ f^[k] x = x) : boundedSet f = univ := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  set O := boundedSet f
  by_contra hne
  obtain ⟨y₀, hy₀⟩ : (Oᶜ).Nonempty := by
    rw [nonempty_compl]; exact hne
  -- Baire on the closed set `Z = Oᶜ`.
  have hOo : IsOpen O := isOpen_iUnion fun _ => isOpen_interior
  set Z := Oᶜ
  have hZc : IsClosed Z := hOo.isClosed_compl
  have : LocallyCompactSpace Z := hZc.isClosedEmbedding_subtypeVal.locallyCompactSpace
  have : Nonempty Z := ⟨⟨y₀, hy₀⟩⟩
  obtain ⟨k, hk⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun k : ℕ => (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
    (fun k => (isClosed_perSet f (k + 1)).preimage continuous_subtypeVal)
    (by
      refine eq_univ_of_forall fun z => mem_iUnion.2 ?_
      obtain ⟨j, hj, hjz⟩ := hf z.1
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hj
      exact ⟨k, by simpa [perSet] using hjz⟩)
  obtain ⟨z, hz⟩ := hk
  obtain ⟨V, hVo, hV⟩ := isOpen_induced_iff.1 (isOpen_interior (s := (Subtype.val ⁻¹'
    perSet f (k + 1) : Set Z)))
  have hzV : z.1 ∈ V := by
    have : z ∈ Subtype.val ⁻¹' V := hV.symm ▸ hz
    exact this
  have hVZ : ∀ x ∈ V, x ∉ O → x ∈ perSet f (k + 1) := by
    intro x hxV hxO
    have : (⟨x, hxO⟩ : Z) ∈ interior (Subtype.val ⁻¹' perSet f (k + 1) : Set Z) := by
      rw [← hV]; exact hxV
    exact (interior_subset this : (⟨x, hxO⟩ : Z) ∈ (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
  -- the connected component `D` of `y` in `V' = int (O ∪ F_{k+1})`
  set y := z.1
  have hyO : y ∉ O := z.2
  set P := perSet f (k + 1)
  set V' := interior (O ∪ P)
  have hVV' : V ⊆ V' := interior_maximal (fun x hx => by
    by_cases hxO : x ∈ O
    · exact Or.inl hxO
    · exact Or.inr (hVZ x hx hxO)) hVo
  have hyV' : y ∈ V' := hVV' hzV
  set g := f^[k + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y := hVZ y hzV hyO
  have hgV' : MapsTo g V' V' :=
    (mapsTo_interior_of_mapsTo f ((mapsTo_boundedSet f).union_union (mapsTo_perSet f _))).iterate _
  have hV'Z : ∀ x ∈ V', x ∉ O → g x = x := by
    intro x hx hxO
    rcases interior_subset hx with h | h
    · exact absurd h hxO
    · exact h
  set D := connectedComponentIn V' y
  have hDo : IsOpen D := isOpen_interior.connectedComponentIn
  have hDc : IsConnected D := isConnected_connectedComponentIn_iff.2 hyV'
  have hyD : y ∈ D := mem_connectedComponentIn hyV'
  have hDsub : D ⊆ V' := connectedComponentIn_subset _ _
  have hgD : MapsTo g D D := by
    intro x hx
    have hsub : g '' D ⊆ D :=
      (hDc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyD, hgy⟩ (by rintro _ ⟨w, hw, rfl⟩; exact hgV' (hDsub hw))
    exact hsub (mem_image_of_mem g hx)
  -- some point of `D ∩ O` is moved by `g`
  obtain ⟨w, hwD, hwO, hgw⟩ : ∃ w ∈ D, w ∈ O ∧ g w ≠ w := by
    by_contra hcon
    push Not at hcon
    have hDP : D ⊆ interior P := interior_maximal (fun x hx => by
      by_cases hxO : x ∈ O
      · exact hcon x hx hxO
      · exact hV'Z x (hDsub hx) hxO) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.succ_pos k) (hDP hyD))
  obtain ⟨m, hwm⟩ := mem_iUnion.1 hwO
  set Ω := D ∩ interior (perSet f (m + 1))
  have hΩo : IsOpen Ω := hDo.inter isOpen_interior
  have hwΩ : w ∈ Ω := ⟨hwD, hwm⟩
  have hgΩ : MapsTo g Ω Ω := fun x hx =>
    ⟨hgD hx.1, iterate_mapsTo_interior_perSet f (m + 1) (k + 1) hx.2⟩
  have hΩper : ∀ x ∈ Ω, g^[m + 1] x = x := fun x hx =>
    iterate_iterate_eq_of_mem_perSet f (k + 1) (interior_subset hx.2)
  -- on the frontier of `Ω` inside `D`, `g` is the identity (local closedness)
  have hfront : ∀ x ∈ D, x ∈ closure Ω → x ∉ Ω → g x = x := by
    intro x hxD hxcl hxΩ
    by_cases hxO : x ∈ O
    · obtain ⟨K, hK⟩ := mem_iUnion.1 hxO
      have := mem_interior_perSet_of_mem_closure hN (n := n) f hK
        (closure_mono inter_subset_right hxcl)
      exact absurd ⟨hxD, this⟩ hxΩ
    · exact hV'Z x (hDsub hxD) hxO
  -- the periodic homeomorphism `h` of `D`: `g` on `Ω`, the identity elsewhere
  classical
  set h : M → M := Ω.piecewise g id
  have hhΩ : ∀ x ∈ Ω, h x = g x := fun x hx => Set.piecewise_eq_of_mem _ _ _ hx
  have hhnΩ : ∀ x ∉ Ω, h x = x := fun x hx => Set.piecewise_eq_of_notMem _ _ _ hx
  have hhc : ContinuousOn h D := by
    refine ContinuousOn.piecewise (fun x hx => ?_) hgc.continuousOn continuousOn_id
    rw [hΩo.frontier_eq] at hx
    exact hfront x hx.1 hx.2.1 hx.2.2
  have hhD : MapsTo h D D := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhΩ x hxΩ]; exact hgD hx
    · rw [hhnΩ x hxΩ]; exact hx
  have hhit : ∀ j : ℕ, ∀ x ∈ Ω, h^[j] x = g^[j] x := by
    intro j
    induction j with
    | zero => intro x _; rfl
    | succ j ih =>
      intro x hx
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih x hx,
        hhΩ _ (hgΩ.iterate j hx)]
  have hhper : ∀ x ∈ D, h^[m + 1] x = x := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhit _ x hxΩ]; exact hΩper x hxΩ
    · exact Function.iterate_fixed (hhnΩ x hxΩ) _
  by_cases hdense : D ⊆ closure Ω
  · -- then `g^[m+1] = id` on `D`, so `y ∈ O`
    have hDP : D ⊆ interior (perSet f ((k + 1) * (m + 1))) := interior_maximal (fun x hx => by
      change f^[(k + 1) * (m + 1)] x = x
      rw [Function.iterate_mul]
      by_cases hxΩ : x ∈ Ω
      · exact hΩper x hxΩ
      · exact Function.iterate_fixed (hfront x hx (hdense hx) hxΩ) _) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.mul_pos (Nat.succ_pos k)
      (Nat.succ_pos m)) (hDP hyD))
  · -- otherwise `h` is the identity on the open set `D \ closure Ω`: Newman's rigidity
    obtain ⟨x, hxD, hxcl⟩ := not_subset.1 hdense
    have hid := newman_rigidity hN (n := n) hDo hDc isClosed_closure.isOpen_compl
      ⟨x, hxcl, hxD⟩ hhD hhc hhper
      (fun x hx => hhnΩ x fun hxΩ => hx.1 (subset_closure hxΩ))
    exact hgw ((hhΩ w hwΩ).symm.trans (hid w hwD))

end Montgomery

/-- **Montgomery's theorem from Newman's theorem.** The uniform Newman theorem (used only for
finite cyclic groups, with zero displacement on an open set) implies that a pointwise periodic
homeomorphism of a connected manifold without boundary is periodic. -/
theorem pointwisePeriodicIsPeriodic_of_uniformNewman (h : UniformNewman) :
    PointwisePeriodicIsPeriodic := by
  intro n M _ _ _ _ _ f hf
  have hO := boundedSet_eq_univ h (n := n) f hf
  rcases isEmpty_or_nonempty M with hM | ⟨⟨x₀⟩⟩
  · exact ⟨1, one_pos, fun x => (IsEmpty.false x).elim⟩
  obtain ⟨N, hN⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ x₀ : x₀ ∈ boundedSet f)
  have hcl : IsClopen (interior (perSet f (N + 1))) := by
    refine ⟨closure_subset_iff_isClosed.1 fun y hy => ?_, isOpen_interior⟩
    obtain ⟨K, hK⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ y : y ∈ boundedSet f)
    exact mem_interior_perSet_of_mem_closure h (n := n) f hK hy
  have huniv := hcl.eq_univ ⟨x₀, hN⟩
  refine ⟨N + 1, Nat.succ_pos N, fun x => ?_⟩
  have hx : x ∈ interior (perSet f (N + 1)) := huniv.symm ▸ mem_univ x
  exact (interior_subset hx : x ∈ perSet f (N + 1))

end HSFormal

end

end _Consolidated_001

-- Source: HSFormal.Newman.CompactSupport
section _Consolidated_002

@[expose] public section

/-!
# N4. Compact supports (Newman blueprint, module N4)

Throughout, `𝔼 = EuclideanSpace ℝ (Fin (m + 1))`.

* `exists_singularHomologyMap_inclusion_eq`: every singular homology class of `V` comes from a
  member of an increasing cover of `V` by relatively open sets (from TauCeti's
  `isColimitMapCoconeSingularHomology` and `Concrete.isColimit_exists_rep`).
* `ConvexCover L`: finite families of compact convex sets whose union is a neighbourhood of `L`,
  directed by reverse inclusion of the unions (`ConvexCover.isDirected`), nonempty for compact `L`,
  and exhausting `𝔼 ∖ L` (`ConvexCover.exists_notMem`).
* **(E4)** `exists_res_eq_of_isCompact`: every `α ∈ H_{i+1}(𝔼 | L)`, `L` compact, is the
  restriction of a class on a finite union of compact convex sets whose interior contains `L`.
* **(V-all)** `vanishAbove_of_isCompact`: `H_i(𝔼 | L) = 0` for `i > m + 1`, `L` compact.
* **(LCS)** `exists_locallyConstant_res`: near `w₀ ∈ L`, the restrictions of
  `β ∈ H_{m+1}(𝔼 | L)` to points are `c • o_w` for one `c`.
* `ConvexPiece X m` (chart `e`, compact convex `C ⊆ e.target`, carrier `e.symm '' C`),
  `vanishAbove_of_subset_chart` (`V` for compacta inside one chart of a Hausdorff `X`) and
  `vanishAbove_pointInj_biUnion_pieces` / `vanishAbove_pointInj_iUnion_pieces`: `V ∧ P` in degree
  `m + 1` for finite unions of chart-convex pieces of a Hausdorff space.

## Deviations from the blueprint

* (E4) is proved with the *unreduced* long exact sequence of the pair `(𝔼, 𝔼 ∖ L)`: the
  connecting map `H_{i+1}(𝔼 | L) ⟶ H_i(𝔼 ∖ L)` is injective (`singularHomologyδ_injective`, `𝔼`
  contractible), and a class `y` of `H_i(𝔼 ∖ L')` with `δ α = ι y` dies in `H_i(𝔼)`, hence comes
  from `H_{i+1}(𝔼 | L')`. This treats degree `0` uniformly, so the blueprint's separate
  "kernel of `ε`" argument is not needed.
* `ConvexPiece.carrier` names the set `e.symm '' C`; the union lemma is stated for a `Finset` of
  indices (the `Fintype` form is the corollary `vanishAbove_pointInj_iUnion_pieces`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory Limits Topology Metric AlgebraicTopology

namespace HSFormal.Newman

section DirectedUnion

variable {R : Type} [CommRing R]

/-- **Compact supports, surjectivity.** For an increasing family `U j` of subsets of `V`, open in
`V` and covering `V`, every singular homology class of `V` comes from some `U j`. -/
theorem exists_singularHomologyMap_inclusion_eq (n : ℕ) {Y : TopCat.{0}} {J : Type} [Preorder J]
    [IsDirected J (· ≤ ·)] [Nonempty J] {U : J → Set Y} (hU : Monotone U) {V : Set Y}
    (hUV : ∀ j, U j ⊆ V) (hopen : ∀ j, IsOpen (Subtype.val ⁻¹' U j : Set V))
    (hcover : V ⊆ ⋃ j, U j)
    (x : ((singularHomologyFunctor (ModuleCat.{0} R) n).obj (coef R)).obj (TopCat.of V)) :
    ∃ j, ∃ y : ((singularHomologyFunctor (ModuleCat.{0} R) n).obj (coef R)).obj
        (TopCat.of (U j)),
      ((singularHomologyFunctor _ n).obj (coef R)).map
        (TopCat.ofHom (ContinuousMap.inclusion (hUV j))) y = x := by
  have : PreservesFilteredColimitsOfSize.{0, 0} (forget (ModuleCat.{0} R)) :=
    preservesSmallestFilteredColimits_of_preservesFilteredColimits _
  let c : Cocone ({ obj j := TopCat.of (U j)
                    map f := TopCat.ofHom (ContinuousMap.inclusion (hU f.le)) } : J ⥤ TopCat.{0}) :=
    { pt := TopCat.of V, ι := { app j := TopCat.ofHom (ContinuousMap.inclusion (hUV j)) } }
  have hK (K : Set c.pt) (hK : IsCompact K) : ∃ j, K ⊆ Set.range (c.ι.app j) := by
    obtain ⟨j, hj⟩ := hK.elim_directed_cover (fun j ↦ (Subtype.val ⁻¹' U j : Set V)) hopen
      (fun x _ ↦ Set.mem_iUnion.2 (Set.mem_iUnion.1 (hcover x.2) : ∃ j, x.1 ∈ U j))
      (Monotone.directed_le fun _ _ h ↦ Set.preimage_mono (hU h))
    exact ⟨j, fun x hx ↦ ⟨⟨x.1, hj hx⟩, rfl⟩⟩
  exact Concrete.isColimit_exists_rep _
    (TauCeti.isColimitMapCoconeSingularHomology (coef R) n c
      (fun j ↦ IsEmbedding.inclusion (hUV j)) hK) x

end DirectedUnion

section Covers

variable {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- Finite families of compact convex sets whose union is a neighbourhood of `L`. -/
def ConvexCover (L : Set 𝔼) : Type :=
  {S : Finset (Set 𝔼) // (∀ s ∈ S, Convex ℝ s ∧ IsCompact s) ∧ L ⊆ interior (⋃ s ∈ S, s)}

variable {L : Set (EuclideanSpace ℝ (Fin (m + 1)))}

/-- The union of a convex cover. -/
def ConvexCover.carrier (S : ConvexCover L) : Set 𝔼 := ⋃ s ∈ S.1, s

/-- Ordered by reverse inclusion of the unions. -/
instance ConvexCover.instPreorder : Preorder (ConvexCover L) := Preorder.lift fun S => OrderDual.toDual S.carrier

lemma ConvexCover.le_iff {S T : ConvexCover L} : S ≤ T ↔ T.carrier ⊆ S.carrier := Iff.rfl

lemma ConvexCover.isClosed_carrier (S : ConvexCover L) : IsClosed S.carrier :=
  isClosed_biUnion_finset fun s hs => (S.2.1 s hs).2.isClosed

lemma ConvexCover.subset_carrier (S : ConvexCover L) : L ⊆ S.carrier :=
  S.2.2.trans interior_subset

lemma ConvexCover.nonempty (hL : IsCompact L) : Nonempty (ConvexCover L) := by
  obtain ⟨r, hr⟩ := hL.isBounded.subset_ball (0 : 𝔼)
  refine ⟨⟨{closedBall 0 r}, by simpa using ⟨convex_closedBall _ _, isCompact_closedBall _ _⟩, ?_⟩⟩
  simp only [Finset.mem_singleton, Set.iUnion_iUnion_eq_left]
  exact hr.trans (interior_maximal ball_subset_closedBall isOpen_ball)

instance ConvexCover.isDirected : IsDirected (ConvexCover L) (· ≤ ·) := by
  classical
  refine ⟨fun S T => ?_⟩
  let W : Finset (Set 𝔼) := (S.1 ×ˢ T.1).image fun p => p.1 ∩ p.2
  have hW : (⋃ w ∈ W, w) = S.carrier ∩ T.carrier := by
    ext z
    simp only [W, ConvexCover.carrier, Set.mem_iUnion, Finset.mem_image, Finset.mem_product, Set.mem_inter_iff,
      exists_prop]
    constructor
    · rintro ⟨w, ⟨⟨s, t⟩, ⟨hs, ht⟩, rfl⟩, hzs, hzt⟩
      exact ⟨⟨s, hs, hzs⟩, ⟨t, ht, hzt⟩⟩
    · rintro ⟨⟨s, hs, hzs⟩, ⟨t, ht, hzt⟩⟩
      exact ⟨s ∩ t, ⟨⟨s, t⟩, ⟨hs, ht⟩, rfl⟩, hzs, hzt⟩
  have hWc : ∀ w ∈ W, Convex ℝ w ∧ IsCompact w := by
    intro w hw
    obtain ⟨⟨s, t⟩, hst, rfl⟩ := Finset.mem_image.1 hw
    obtain ⟨hs, ht⟩ := Finset.mem_product.1 hst
    exact ⟨(S.2.1 s hs).1.inter (T.2.1 t ht).1, (S.2.1 s hs).2.inter_right (T.2.1 t ht).2.isClosed⟩
  refine ⟨⟨W, hWc, ?_⟩, ?_, ?_⟩
  · rw [hW]
    exact interior_maximal (Set.inter_subset_inter interior_subset interior_subset)
      (isOpen_interior.inter isOpen_interior) |>.trans' fun z hz => ⟨S.2.2 hz, T.2.2 hz⟩
  · show (⋃ w ∈ W, w) ⊆ S.carrier
    rw [hW]; exact Set.inter_subset_left
  · show (⋃ w ∈ W, w) ⊆ T.carrier
    rw [hW]; exact Set.inter_subset_right

/-- Every point outside the compact set `L` lies outside some convex cover of `L`. -/
lemma ConvexCover.exists_notMem (hL : IsCompact L) {z : 𝔼} (hz : z ∉ L) :
    ∃ S : ConvexCover L, z ∉ S.carrier := by
  classical
  rcases L.eq_empty_or_nonempty with rfl | hne
  · exact ⟨⟨∅, by simp, by simp⟩, by simp [ConvexCover.carrier]⟩
  have hd : 0 < infDist z L := (hL.isClosed.notMem_iff_infDist_pos hne).1 hz
  set r := infDist z L / 2 with hr
  have hr0 : 0 < r := by positivity
  obtain ⟨t, htL, hcov⟩ := hL.elim_nhds_subcover (fun x => ball x r)
    (fun x _ => ball_mem_nhds x hr0)
  refine ⟨⟨t.image fun x => closedBall x r, ?_, ?_⟩, ?_⟩
  · intro s hs
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hs
    exact ⟨convex_closedBall _ _, isCompact_closedBall _ _⟩
  · refine hcov.trans (interior_maximal ?_ (isOpen_biUnion fun _ _ => isOpen_ball))
    rw [Finset.set_biUnion_finset_image]
    exact Set.iUnion₂_mono fun x _ => ball_subset_closedBall
  · simp only [ConvexCover.carrier, Finset.set_biUnion_finset_image, Set.mem_iUnion, mem_closedBall,
      not_exists, not_le]
    intro x hx
    have := infDist_le_dist_of_mem (htL x hx) (x := z)
    linarith

end Covers

section E4

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- The connecting map `H_{i+1}(𝔼 | L) ⟶ H_i(𝔼 ∖ L)` is injective (`𝔼` is contractible). -/
lemma singularHomologyδ_injective (L : Set 𝔼) (i : ℕ) :
    Function.Injective ((TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ).singularHomologyδ
      (coef R) (i + 1) i) := by
  let P := TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ
  have hex := P.singularHomology_exact_relative (coef R) (i + 1) i
  have hZ : IsZero ((TopPair.toSSetPair.obj P).right.homology (coef R) (i + 1)) :=
    TauCeti.isZero_singularHomologyFunctor_of_contractibleSpace (coef R) (TopCat.of 𝔼)
      (Nat.succ_ne_zero i)
  have : Mono (P.singularHomologyδ (coef R) (i + 1) i) := hex.mono_g (hZ.eq_of_src _ _)
  exact (ModuleCat.mono_iff_injective _).1 this

/-- **(E4) Compact supports.** Every class of `H_{i+1}(𝔼 | L)`, `L` compact, is the restriction
of a class of `H_{i+1}(𝔼 | L')` for a finite union `L'` of compact convex sets with
`L ⊆ interior L'`. -/
theorem exists_res_eq_of_isCompact {L : Set 𝔼} (hL : IsCompact L) {i : ℕ}
    (α : relH R (TopCat.of 𝔼) L (i + 1)) :
    ∃ S : Finset (Set 𝔼), ∃ _ : ∀ s ∈ S, Convex ℝ s ∧ IsCompact s,
      ∃ hLS : L ⊆ interior (⋃ s ∈ S, s), ∃ β : relH R (TopCat.of 𝔼) (⋃ s ∈ S, s) (i + 1),
        res R (hLS.trans interior_subset) (i + 1) β = α := by
  have := ConvexCover.nonempty hL
  let F := (singularHomologyFunctor (ModuleCat.{0} R) i).obj (coef R)
  let P := TopPair.ofSubset (X := TopCat.of 𝔼) Lᶜ
  have hmono : Monotone fun S : ConvexCover L => S.carrierᶜ :=
    fun S T hST => Set.compl_subset_compl.2 hST
  have hUV : ∀ S : ConvexCover L, S.carrierᶜ ⊆ Lᶜ := fun S =>
    Set.compl_subset_compl.2 S.subset_carrier
  have hopen : ∀ S : ConvexCover L, IsOpen (Subtype.val ⁻¹' S.carrierᶜ : Set ↥Lᶜ) := fun S =>
    S.isClosed_carrier.isOpen_compl.preimage continuous_subtypeVal
  have hcover : Lᶜ ⊆ ⋃ S : ConvexCover L, S.carrierᶜ := fun z hz => by
    obtain ⟨S, hS⟩ := ConvexCover.exists_notMem hL hz
    exact Set.mem_iUnion.2 ⟨S, hS⟩
  let δL := P.singularHomologyδ (coef R) (i + 1) i rfl
  let x := δL α
  let x' : F.obj (TopCat.of ↥Lᶜ) := x
  obtain ⟨S, y, hy⟩ := exists_singularHomologyMap_inclusion_eq (R := R) i (Y := TopCat.of 𝔼)
    (V := Lᶜ) hmono hUV hopen hcover x'
  let PS := TopPair.ofSubset (X := TopCat.of 𝔼) S.carrierᶜ
  -- `y` dies in `𝔼`, hence comes from `H_{i+1}(𝔼 | S.carrier)`.
  have hfac : TopCat.ofHom (ContinuousMap.inclusion (hUV S)) ≫ P.map = PS.map := rfl
  have hPx : F.map P.map x' = 0 := by
    have h0 : δL ≫ F.map P.map = 0 := P.singularHomologyδ_comp (coef R) (i + 1) i
    exact ConcreteCategory.congr_hom h0 α
  have hy0 : F.map PS.map y = 0 := by
    have e : F.map PS.map = F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) ≫
        F.map P.map :=
      F.map_comp (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) P.map
    refine (ConcreteCategory.congr_hom e y).trans ?_
    change F.map P.map (F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S))) y) = 0
    rw [hy]
    exact hPx
  have hexS := PS.singularHomology_exact_subspace (coef R) (i + 1) i
  obtain ⟨β, hβ⟩ := (ShortComplex.moduleCat_exact_iff _).1 hexS y hy0
  refine ⟨S.1, S.2.1, S.2.2, β, ?_⟩
  -- naturality of `δ` along `(𝔼, 𝔼 ∖ S.carrier) ⟶ (𝔼, 𝔼 ∖ L)`
  apply singularHomologyδ_injective (R := R) L i
  have hnat := TopPair.singularHomologyδ_naturality (coef R)
    (TopPair.ofSubsetMap (𝟙 (TopCat.of 𝔼)) (mapsTo_compl_of (𝟙 (TopCat.of 𝔼))
      (L := S.carrier) (L' := L) fun _ hx => S.subset_carrier hx)) (i + 1) i
  refine (ConcreteCategory.congr_hom hnat β).symm.trans ?_
  change F.map (TopCat.ofHom (ContinuousMap.inclusion (hUV S)))
    (PS.singularHomologyδ (coef R) (i + 1) i rfl β) = x'
  have hβ' : PS.singularHomologyδ (coef R) (i + 1) i rfl β = y := hβ
  rw [hβ']
  exact hy

/-- **(V-all)** `H_i(𝔼 | L) = 0` for `i > m + 1` and every compact `L`. -/
theorem vanishAbove_of_isCompact {L : Set 𝔼} (hL : IsCompact L) :
    VanishAbove R (TopCat.of 𝔼) L (m + 1) := by
  intro i hi
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  refine isZero_of_forall_eq_zero fun α => ?_
  obtain ⟨S, hS, hLS, β, rfl⟩ := exists_res_eq_of_isCompact hL α
  rw [eq_zero_of_isZero ((vanishAbove_pointInj_biUnion S hS).1 (k + 1) hi) β, map_zero]

/-- **(LCS) Local constancy of sections.** For `β ∈ H_{m+1}(𝔼 | L)`, `L` compact, and `w₀ ∈ L`,
the restrictions of `β` to the points of `L` near `w₀` are a common multiple of the orientation
classes. -/
theorem exists_locallyConstant_res {L : Set 𝔼} (hL : IsCompact L)
    (β : relH R (TopCat.of 𝔼) L (m + 1)) {w₀ : 𝔼} (hw₀ : w₀ ∈ L) :
    ∃ t > 0, ∃ c : R, ∀ w (hw : w ∈ L), dist w w₀ < t →
      res R (Set.singleton_subset_iff.2 hw) (m + 1) β = c • orient R m {w} := by
  obtain ⟨S, hS, hLS, β', rfl⟩ := exists_res_eq_of_isCompact hL β
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior w₀ (hLS hw₀)
  have hD : closedBall w₀ (ε / 2) ⊆ ⋃ s ∈ S, s :=
    (closedBall_subset_ball (by linarith)).trans (hball.trans interior_subset)
  obtain ⟨c, hc⟩ := exists_eq_smul_orient_convex (R := R) (convex_closedBall w₀ (ε / 2))
    isBounded_closedBall (nonempty_closedBall.2 (by linarith)) (res R hD (m + 1) β')
  refine ⟨ε / 2, by linarith, c, fun w hw hww => ?_⟩
  have hwD : {w} ⊆ closedBall w₀ (ε / 2) := Set.singleton_subset_iff.2 (le_of_lt hww)
  calc res R _ (m + 1) (res R _ (m + 1) β')
      = res R (hwD.trans hD) (m + 1) β' := res_res_apply _ _ _ _
    _ = res R hwD (m + 1) (res R hD (m + 1) β') := (res_res_apply hD hwD _ β').symm
    _ = c • orient R m {w} := by rw [hc, map_smul, res_orient isBounded_closedBall]

end E4

section Pieces

variable {R : Type} [CommRing R] {m : ℕ}

local notation "𝔼" => EuclideanSpace ℝ (Fin (m + 1))

/-- `V` for compacta inside a chart (by (V-all) and chart transport). -/
theorem vanishAbove_of_subset_chart {X : TopCat.{0}} [T2Space X]
    (e : OpenPartialHomeomorph X (EuclideanSpace ℝ (Fin (m + 1)))) {K : Set X} (hK : IsCompact K)
    (hKs : K ⊆ e.source) : VanishAbove R X K (m + 1) := by
  have hC : IsCompact (e '' K) := hK.image_of_continuousOn (e.continuousOn.mono hKs)
  have hCt : e '' K ⊆ e.target := e.mapsTo.image_subset.trans' (Set.image_mono hKs)
  have := (vanishAbove_chart_iff (R := R) e hC hCt).1 (vanishAbove_of_isCompact hC)
  have hKK : e.symm '' (e '' K) = K := e.toPartialEquiv.symm_image_image_of_subset_source hKs
  rwa [hKK] at this

/-- A *chart-convex piece* of `X`: the image `e.symm '' C` of a compact convex `C ⊆ e.target`
under the inverse of a chart `e`. -/
structure ConvexPiece (X : TopCat.{0}) (m : ℕ) where
  /-- the chart -/
  e : OpenPartialHomeomorph X (EuclideanSpace ℝ (Fin (m + 1)))
  /-- the convex set, in chart coordinates -/
  C : Set (EuclideanSpace ℝ (Fin (m + 1)))
  convex : Convex ℝ C
  compact : IsCompact C
  subset : C ⊆ e.target

/-- The subset `e.symm '' C` of `X` carried by a chart-convex piece. -/
def ConvexPiece.carrier {X : TopCat.{0}} (P : ConvexPiece X m) : Set X := P.e.symm '' P.C

lemma ConvexPiece.isCompact_carrier {X : TopCat.{0}} (P : ConvexPiece X m) :
    IsCompact P.carrier :=
  P.compact.image_of_continuousOn (P.e.continuousOn_symm.mono P.subset)

lemma ConvexPiece.carrier_subset_source {X : TopCat.{0}} (P : ConvexPiece X m) :
    P.carrier ⊆ P.e.source := by
  rintro _ ⟨c, hc, rfl⟩
  exact P.e.map_target (P.subset hc)

/-- **(CT) `V ∧ P` for finite unions of chart-convex pieces** of a Hausdorff space. -/
theorem vanishAbove_pointInj_biUnion_pieces {X : TopCat.{0}} [T2Space X] {ι : Type*}
    (S : Finset ι) (P : ι → ConvexPiece X m) :
    VanishAbove R X (⋃ j ∈ S, (P j).carrier) (m + 1) ∧
      PointInj R X (⋃ j ∈ S, (P j).carrier) (m + 1) := by
  classical
  induction S using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, Set.iUnion_of_empty, Set.iUnion_empty]
    exact ⟨vanishAbove_empty _, pointInj_empty _⟩
  | insert a S ha ih =>
    rw [Finset.set_biUnion_insert]
    have hV₁ : VanishAbove R X (P a).carrier (m + 1) :=
      (vanishAbove_chart_iff (P a).e (P a).compact (P a).subset).1
        (vanishAbove_convex (P a).convex (P a).compact.isBounded)
    have hP₁ : PointInj R X (P a).carrier (m + 1) :=
      (pointInj_chart_iff (P a).e (P a).compact (P a).subset).1
        (pointInj_convex (P a).convex (P a).compact.isBounded)
    have hc₁ : IsClosed (P a).carrier := (P a).isCompact_carrier.isClosed
    have hc₂ : IsClosed (⋃ j ∈ S, (P j).carrier) :=
      isClosed_biUnion_finset fun j _ => (P j).isCompact_carrier.isClosed
    have hVI : VanishAbove R X ((P a).carrier ∩ ⋃ j ∈ S, (P j).carrier) (m + 1) :=
      vanishAbove_of_subset_chart (P a).e ((P a).isCompact_carrier.inter_right hc₂)
        (Set.inter_subset_left.trans (P a).carrier_subset_source)
    exact ⟨hV₁.union hc₁ hc₂ ih.1 hVI, hP₁.union hc₁ hc₂ ih.2 (hVI _ (by omega))⟩

/-- The `Fintype`-indexed form of `vanishAbove_pointInj_biUnion_pieces`. -/
theorem vanishAbove_pointInj_iUnion_pieces {X : TopCat.{0}} [T2Space X] {ι : Type*} [Fintype ι]
    (P : ι → ConvexPiece X m) :
    VanishAbove R X (⋃ j, (P j).carrier) (m + 1) ∧ PointInj R X (⋃ j, (P j).carrier) (m + 1) := by
  have := vanishAbove_pointInj_biUnion_pieces (R := R) Finset.univ P
  simpa only [Finset.mem_univ, Set.iUnion_true] using this

end Pieces

end HSFormal.Newman

end

end _Consolidated_002
