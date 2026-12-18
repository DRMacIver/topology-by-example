/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Topology.Homotopy.LocallyContractible
public import TopologyByExample.Theorems.CWCompactTheorems
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Lefschetz`

Consolidated from 17 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Lefschetz/Basic.lean
section _Consolidated_001

/-!
# Rational chains and support conditions

We use the concrete singular complex augmented by summing coefficients.
A chain supported in a subset uses only simplices lying entirely in it.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

/-- A singular simplex. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

/-- A rational singular chain. -/
abbrev Ch (X : Type*) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℚ X n

/-- The rational boundary operator. -/
abbrev bd (X : Type*) [TopologicalSpace X] (n : ℕ) := concreteBoundary ℚ X n

/-- The augmentation of degree-zero chains. -/
def aug (X : Type*) [TopologicalSpace X] : Ch X 0 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ fun _ ↦ LinearMap.id

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

@[simp] theorem aug_single (s : Simplex X 0) (q : ℚ) :
    aug X (Finsupp.single s q) = q := by simp only [aug, Nat.reduceAdd, Finsupp.coe_lsum,
        LinearMap.id_coe, id_eq, Finsupp.sum_single_index]

/-- A cycle in the augmented complex. -/
def Cycle : ∀ {j : ℕ}, Ch X j → Prop
  | 0, c => aug X c = 0
  | j + 1, c => bd X j c = 0

/-- All simplices occurring with nonzero coefficient have image in the given set. -/
def Supported (U : Set X) (c : Ch X n) : Prop :=
  ∀ s ∈ c.support, range s ⊆ U

end TopologyByExample.Lefschetz

end
end _Consolidated_001

-- Source: Lefschetz/Local.lean
section _Consolidated_002

/-!
# Local contractibility of compact CW complexes

On adjoining a cell, the punctured space deforms onto the previous
complex while fixing it pointwise. Near any old point this deformation
can be restricted to stay inside a prescribed neighbourhood. New points
have Euclidean neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample.Lefschetz

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes

/-- Induction over a compact CW complex by peeling off cells of maximal
dimension. The property can be transferred along homeomorphisms. -/
private theorem compactCW_induction (P : ∀ (Y : Type u) [TopologicalSpace Y], Prop)
    (empty : ∀ (Y : Type u) [TopologicalSpace Y] [IsEmpty Y], P Y)
    (iso : ∀ {Y Z : Type u} [TopologicalSpace Y] [TopologicalSpace Z],
      (Y ≃ₜ Z) → P Z → P Y)
    (attach : ∀ {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
      {A : Set Y} {n : ℕ}, CellAttach Y A n → P A → P Y)
    (X : Type u) [TopologicalSpace X] [h : CWComplexSpace X] [CompactSpace X] :
    P X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  have : Finite (Σ n, cw.cell n) :=
    Topology.CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let U (S : Finset (Σ n, cw.cell n)) := ⋃ c ∈ S, cwOpenCell c.1 c.2
  have aux (S : Finset (Σ n, cw.cell n)) (hs : IsClosed (U S)) : P (U S) := by
    induction S using Finset.strongInductionOn with
    | _ S ih =>
      rcases S.eq_empty_or_nonempty with hS | hS
      · have : IsEmpty (U S) := ⟨fun z ↦ by simpa [U, hS] using z.property⟩
        exact empty _
      obtain ⟨c, hc, _, ht, ⟨ca⟩⟩ := cw_peel_max_cell S hS hs
      have hsub : U (S.erase c) ⊆ U S :=
        iUnion₂_subset fun _ hu _ hz ↦ mem_biUnion (Finset.mem_of_mem_erase hu) hz
      have : CompactSpace (U S) := isCompact_iff_compactSpace.mp hs.isCompact
      have hprev := ih (S.erase c) (Finset.erase_ssubset hc) ht
      exact attach ca (iso (subcomplexSubtypeHomeomorph hsub) hprev)
  have hU : U Finset.univ = univ := by
    simp only [U, Finset.mem_univ, iUnion_true, iUnion_sigma]
    exact Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  exact iso ((Homeomorph.setCongr hU).trans (Homeomorph.Set.univ X)).symm
    (aux Finset.univ (by rw [hU]; exact isClosed_univ))

private theorem transfer {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Y → X) (he : IsOpenEmbedding e) (y : Y)
    (r : C(Y, Z)) (j : C(Z, X)) (H : C(I × Y, X))
    (h₀ : ∀ z, H (0, z) = e z) (h₁ : ∀ z, H (1, z) = j (r z))
    (hfix : ∀ t, H (t, y) = e y) (hz : LocallyContractibleSpace Z)
    (U : Set X) (hu : U ∈ 𝓝 (e y)) :
    ∃ (V : Set X) (h : V ⊆ U), V ∈ 𝓝 (e y) ∧ (ContinuousMap.inclusion h).Nullhomotopic := by
  obtain ⟨T, hT, ho, hy⟩ := mem_nhds_iff.mp hu
  have hall : (univ : Set I) ×ˢ {y} ⊆ H ⁻¹' T := by
    rintro ⟨t, w⟩ ⟨_, hw⟩
    change w = y at hw
    subst w
    simpa only [mem_preimage, hfix] using hy
  obtain ⟨D, W, _, hw, hd, hyw, hdw⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (ho.preimage H.continuous) hall
  have htrack (t : I) (w : Y) (hm : w ∈ W) : H (t, w) ∈ U :=
    hT (hdw ⟨hd (mem_univ t), hm⟩)
  obtain ⟨V, hV, hv, hn⟩ := hz (r y) (j ⁻¹' U)
    (j.continuous.continuousAt.preimage_mem_nhds (by rwa [← h₁, hfix]))
  let B := W ∩ r ⁻¹' V
  let S := e '' B
  have hs : S ∈ 𝓝 (e y) := he.isOpenMap.image_mem_nhds
    (inter_mem (hw.mem_nhds (hyw rfl)) (r.continuous.continuousAt.preimage_mem_nhds hv))
  have hsU : S ⊆ U := by
    rintro _ ⟨w, h, rfl⟩
    rw [← h₀]
    exact htrack 0 w h.1
  choose b hb hb' using fun s : S ↦ s.property
  have hbc : Continuous b := he.isEmbedding.continuous_iff.mpr
    (continuous_subtypeVal.congr fun s ↦ (hb' s).symm)
  let g : C(S, V) := ⟨fun s ↦ ⟨r (b s), (hb s).2⟩,
    (r.continuous.comp hbc).subtype_mk _⟩
  let k : C(↥(j ⁻¹' U), U) :=
    ⟨fun z ↦ ⟨j z.val, z.property⟩, (j.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let F := k.comp ((ContinuousMap.inclusion hV).comp g)
  have hhom : (ContinuousMap.inclusion hsU).Homotopic F := by
    refine ⟨⟨⟨fun p ↦ ⟨H (p.1, b p.2), htrack _ _ (hb p.2).1⟩,
      (H.continuous.comp (continuous_fst.prodMk (hbc.comp continuous_snd))).subtype_mk _⟩,
      fun s ↦ Subtype.ext ((h₀ (b s)).trans (hb' s)), fun s ↦ Subtype.ext (h₁ (b s))⟩⟩
  obtain ⟨z, hz'⟩ := (hn.comp_left g).comp_right k
  exact ⟨S, hsU, hs, z, hhom.trans hz'⟩

private theorem on_open {Y : Type*} [TopologicalSpace Y] {e : Y → X}
    (he : IsOpenEmbedding e) (h : LocallyContractibleSpace Y) (y : Y)
    (U : Set X) (hu : U ∈ 𝓝 (e y)) :
    ∃ (V : Set X) (h : V ⊆ U), V ∈ 𝓝 (e y) ∧ (ContinuousMap.inclusion h).Nullhomotopic :=
  transfer e he y (.id _) ⟨e, he.continuous⟩
    ⟨fun p ↦ e p.2, he.continuous.comp continuous_snd⟩
    (fun _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl) h U hu

private theorem lc_homeomorph {Y : Type*} [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : LocallyContractibleSpace Y) : LocallyContractibleSpace X := by
  intro x U hu
  simpa using on_open e.symm.isOpenEmbedding h (e x) U (by simpa using hu)

private theorem lc_vector (n : ℕ) : LocallyContractibleSpace (Fin n → ℝ) := by
  intro x U hu
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hu
  have : ContractibleSpace (Metric.ball x ε) :=
    (convex_ball x ε).contractibleSpace ⟨x, Metric.mem_ball_self hε⟩
  exact ⟨_, h, Metric.ball_mem_nhds x hε, (id_nullhomotopic _).comp_right (.inclusion h)⟩

private theorem lc_attach [T2Space X] {A : Set X} {n : ℕ} (ca : CellAttach X A n)
    (ha : LocallyContractibleSpace A) : LocallyContractibleSpace X := by
  intro x U hu
  by_cases hx : x ∈ A
  · cases n with
    | zero =>
      have ho : IsOpen A := isClosed_compl_iff.mp (by
        rw [ca.compl_eq_singleton_zero]; exact isClosed_singleton)
      exact on_open ho.isOpenEmbedding_subtypeVal ha ⟨x, hx⟩ U hu
    | succ n =>
      let B : Set X := {ca.center}ᶜ
      let y : B := ⟨x, fun he ↦ ca.center_mem_compl ((show x = ca.center from he) ▸ hx)⟩
      obtain ⟨H, h₀, h₁, hfix⟩ := ca.puncturedStrongDeformationRetract
      let r : C(B, A) :=
        ⟨fun z ↦ ⟨(H (1, z)).val, h₁ z⟩,
          (continuous_subtypeVal.comp (H.continuous.comp
            (continuous_const.prodMk continuous_id))).subtype_mk _⟩
      exact transfer Subtype.val isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal y
        r ⟨Subtype.val, continuous_subtypeVal⟩
        ⟨fun p ↦ (H p).val, continuous_subtypeVal.comp H.continuous⟩
        (fun z ↦ congrArg Subtype.val (h₀ z)) (fun _ ↦ rfl)
        (fun t ↦ congrArg Subtype.val (hfix t y hx)) ha U hu
  · have lc := lc_homeomorph (Homeomorph.unitBall.trans ca.eBall).symm (lc_vector n)
    exact on_open ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal lc ⟨x, hx⟩ U hu

/-- Every compact CW complex is locally contractible. -/
theorem cw_locallyContractibleSpace (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [CWComplexSpace X] : LocallyContractibleSpace X :=
  compactCW_induction LocallyContractibleSpace (fun _ _ _ x ↦ isEmptyElim x)
    (fun e h ↦ lc_homeomorph e h) (fun ca ↦ lc_attach ca) X

/-- A sufficiently small neighbourhood contracts in any prescribed neighbourhood. -/
theorem cw_local {X : Type*} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]
    (x : X) (U : Set X) (hu : U ∈ 𝓝 x) :
    ∃ V : Set X, V ∈ 𝓝 x ∧ ∃ h : V ⊆ U,
      (⟨Set.inclusion h, continuous_inclusion h⟩ : C(↥V, ↥U)).Nullhomotopic := by
  obtain ⟨V, h, hv, hn⟩ := cw_locallyContractibleSpace X x U hu
  exact ⟨V, hv, h, hn⟩

end TopologyByExample.Lefschetz

end
end _Consolidated_002

-- Source: Lefschetz/LocalLabels.lean
section _Consolidated_003

/-!
# Local labels of bounded multiplicity

Pull back a cover by small balls under a self-map. A refinement of bounded
multiplicity and a Lebesgue number provide labels which take few values
near any given point. Each of these labels specifies a nearby image point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology Metric

namespace TopologyByExample.Lefschetz

/-- At most `D + 1` labels occur on any sufficiently small ball, and their
representatives lie close to the image of the centre. -/
public theorem label_cover {X : Type*} [MetricSpace X] [CompactSpace X] (f : C(X, X))
    {D : ℕ} (hD : CoveringDimLe X D) {ρ : ℝ} (hr : 0 < ρ) :
    ∃ (m : ℕ) (c : Fin m → X) (a : X → Fin m) (δ : ℝ), 0 < δ ∧
      ∀ x : X, (a '' ball x δ).ncard ≤ D + 1 ∧ ∀ z ∈ ball x δ, dist (c (a z)) (f x) < ρ := by
  classical
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun y ↦ f ⁻¹' ball y ρ)
    (fun _ ↦ isOpen_ball.preimage f.continuous)
    (fun x _ ↦ mem_iUnion.mpr ⟨f x, mem_ball_self hr⟩)
  let e := Fintype.equivFin s
  let c (i : Fin (Fintype.card s)) := (e.symm i).val
  have hcov : (⋃ i, f ⁻¹' ball (c i) ρ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact mem_iUnion.mpr ⟨e ⟨y, hy⟩, by simpa [c] using hx⟩
  obtain ⟨V, ho, hv, hc, hb⟩ := hD _ (fun i ↦ f ⁻¹' ball (c i) ρ)
    (fun _ ↦ isOpen_ball.preimage f.continuous) hcov
  obtain ⟨δ, hδ, h⟩ := lebesgue_number_lemma_of_metric isCompact_univ ho hc.ge
  choose a ha using fun z ↦ h z (mem_univ z)
  refine ⟨_, c, a, δ, hδ, fun x ↦ ?_⟩
  have hin : a '' ball x δ ⊆ {i | x ∈ V i} := by
    rintro _ ⟨z, hz, rfl⟩
    exact ha z (by rwa [mem_ball, dist_comm, ← mem_ball])
  refine ⟨(ncard_le_ncard hin).trans (hb x), fun z hz ↦ ?_⟩
  rw [dist_comm]
  exact hv (a z) (hin (mem_image_of_mem _ hz))

end TopologyByExample.Lefschetz

end _Consolidated_003

-- Source: Lefschetz/Number.lean
section _Consolidated_004

/-!
# The rational Lefschetz number

Take the alternating trace of the induced maps on rational singular homology.
The finite sum formula applies when the homology vanishes above a given bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

/-- The rational Lefschetz number, intended for spaces with finite-dimensional
rational homology vanishing in high degrees. -/
def number (f : C(X, X)) : ℚ :=
  ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * LinearMap.trace ℚ (SingularHomology ℚ X n)
    (singularHomologyMap ℚ f n).hom

/-- Compute the number using any upper bound for the nonzero homology degrees. -/
theorem number_eq_sum (f : C(X, X)) (d : ℕ)
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    number f = ∑ n ∈ Finset.range (d + 1), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom := by
  apply finsum_eq_sum_of_support_subset
  intro n hn
  apply Finset.mem_range.mpr
  by_contra! h
  have := hv n h
  have hz : (singularHomologyMap ℚ f n).hom = 0 :=
    LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  exact hn (by simp [hz])

/-- Every partial alternating sum of homology traces is one on a rationally acyclic space. -/
theorem acyclic_trace (X : Type*) [TopologicalSpace X] [h : RationallyAcyclicSpace X]
    (f : C(X, X)) (d : ℕ) :
    ∑ n ∈ Finset.range (d + 1), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom = 1 := by
  rw [Finset.sum_eq_single_of_mem 0 (Finset.mem_range.mpr (Nat.succ_pos _))]
  · have := h.pathConnected
    let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
    have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
    have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
      LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
    rw [h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one, pow_zero, one_mul]
  · intro n _ hn
    have := h.vanish n (Nat.one_le_iff_ne_zero.mpr hn)
    have hz : (singularHomologyMap ℚ f n).hom = 0 :=
      LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    rw [hz, map_zero, mul_zero]

/-- On a rationally acyclic space the Lefschetz number is always one. -/
theorem number_acyclic [h : RationallyAcyclicSpace X] (f : C(X, X)) : number f = 1 :=
  (number_eq_sum f 0 h.vanish).trans (acyclic_trace X f 0)

end TopologyByExample.Lefschetz

end
end _Consolidated_004

-- Source: Lefschetz/Trace.lean
section _Consolidated_005

/-!
# Cancellation of the homological supertrace

For finite-dimensional spaces in each degree, the trace of an endomorphism factoring
through a free chain module equals a sum of finitely many chain diagonal entries.
Diagonal identities with a finitely supported degree-raising operator then force
the alternating sum of these traces to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Lefschetz

universe u v

private theorem linearMap_apply_eq_sum {α β : Type*} (f : (α →₀ ℚ) →ₗ[ℚ] (β →₀ ℚ))
    {x : α →₀ ℚ} {s : Finset α} (hx : x.support ⊆ s) (j : β) :
    f x j = ∑ i ∈ s, x i * f (Finsupp.single i 1) j := by
  have hsum : x = ∑ i ∈ s, x i • Finsupp.single i (1 : ℚ) := by
    calc
      x = ∑ i ∈ x.support, Finsupp.single i (x i) := (Finsupp.sum_single x).symm
      _ = ∑ i ∈ s, Finsupp.single i (x i) :=
        Finset.sum_subset hx fun i _ hi => by simp only [Finsupp.notMem_support_iff.mp hi,
            Finsupp.single_zero]
      _ = ∑ i ∈ s, x i • Finsupp.single i (1 : ℚ) := by
        simp only [Finsupp.smul_single_one]
  nth_rw 1 [hsum]
  simp only [map_sum, map_smul, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul]

private theorem sum_diagonal_comm {α β : Type*}
    (d : (β →₀ ℚ) →ₗ[ℚ] (α →₀ ℚ)) (R : (α →₀ ℚ) →ₗ[ℚ] (β →₀ ℚ))
    {s : Finset α} {t v : Finset β} (hR : ∀ x, (R x).support ⊆ t)
    (hd : ∀ j ∈ t, (d (Finsupp.single j 1)).support ⊆ s) (htv : t ⊆ v) :
    ∑ i ∈ s, d (R (Finsupp.single i 1)) i = ∑ j ∈ v, R (d (Finsupp.single j 1)) j := by
  calc
    ∑ i ∈ s, d (R (Finsupp.single i 1)) i =
        ∑ i ∈ s, ∑ j ∈ t, R (Finsupp.single i 1) j * d (Finsupp.single j 1) i :=
      Finset.sum_congr rfl fun i _ => linearMap_apply_eq_sum d (hR _) i
    _ = ∑ j ∈ t, ∑ i ∈ s, d (Finsupp.single j 1) i * R (Finsupp.single i 1) j := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ =>
        Finset.sum_congr rfl fun i _ => mul_comm _ _
    _ = ∑ j ∈ t, R (d (Finsupp.single j 1)) j :=
      Finset.sum_congr rfl fun j hj => (linearMap_apply_eq_sum R (hd j hj) j).symm
    _ = ∑ j ∈ v, R (d (Finsupp.single j 1)) j :=
      Finset.sum_subset htv fun j _ hj =>
        Finsupp.notMem_support_iff.mp fun h => hj (hR _ h)

private noncomputable def traceSupport {A V : Type*} [AddCommGroup V] [Module ℚ V]
    [Module.Finite ℚ V] (j : V →ₗ[ℚ] (A →₀ ℚ)) : Finset A := by
  classical
  exact Finset.univ.biUnion (fun k => (j (Module.finBasis ℚ V k)).support)

private theorem trace_eq_sum_diagonal {A V : Type*} [AddCommGroup V] [Module ℚ V]
    [Module.Finite ℚ V] (p : (A →₀ ℚ) →ₗ[ℚ] V) (j : V →ₗ[ℚ] (A →₀ ℚ))
    {s : Finset A} (hs : traceSupport j ⊆ s) :
    LinearMap.trace ℚ V (p.comp j) = ∑ i ∈ s, j (p (Finsupp.single i 1)) i := by
  classical
  let b := Module.finBasis ℚ V
  let j' := j.comp b.repr.symm.toLinearMap
  let p' := b.repr.toLinearMap.comp p
  have hcolumn k : (j' (Finsupp.single k 1)).support ⊆ s := by
    simp only [j', LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, b.repr_symm_single, one_smul]
    intro i hi
    exact hs (Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, hi⟩)
  have hcomm := (sum_diagonal_comm j' p' (s := s) (t := Finset.univ)
    (fun x => Finset.subset_univ (p' x).support) (fun k _ => hcolumn k) Finset.Subset.rfl).symm
  rw [LinearMap.trace_eq_matrix_trace ℚ b]
  simpa only [j', p', LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, b.repr_symm_single,
    one_smul, Matrix.trace, Matrix.diag, LinearMap.toMatrix_apply, LinearEquiv.symm_apply_apply]
    using hcomm

/-- A degreewise diagonal identity with a finitely supported chain homotopy forces the
alternating sum of homological traces to vanish up to any cutoff containing the homotopy. -/
theorem supertrace (α : ℕ → Type u)
    (d : ∀ n, (α (n + 1) →₀ ℚ) →ₗ[ℚ] (α n →₀ ℚ))
    (R : ∀ n, (α n →₀ ℚ) →ₗ[ℚ] (α (n + 1) →₀ ℚ))
    (hr : ∀ n, ∃ t : Finset (α (n + 1)), ∀ x, (R n x).support ⊆ t)
    (H : ℕ → Type v) [∀ n, AddCommGroup (H n)] [∀ n, Module ℚ (H n)]
    [∀ n, Module.Finite ℚ (H n)]
    (p : ∀ n, (α n →₀ ℚ) →ₗ[ℚ] H n) (j : ∀ n, H n →ₗ[ℚ] (α n →₀ ℚ))
    (h0 : ∀ i : α 0, (d 0 (R 0 (Finsupp.single i 1)) + j 0 (p 0 (Finsupp.single i 1))) i = 0)
    (hs : ∀ n (i : α (n + 1)),
      (d (n + 1) (R (n + 1) (Finsupp.single i 1)) + R n (d n (Finsupp.single i 1)) +
        j (n + 1) (p (n + 1) (Finsupp.single i 1))) i = 0)
    (N : ℕ) (hN : ∀ n, N ≤ n + 1 → R n = 0) :
    ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n * LinearMap.trace ℚ (H n) ((p n).comp (j n)) = 0 := by
  classical
  choose t ht using hr
  let boundarySupport (n : ℕ) : Finset (α n) :=
    (t n).biUnion (fun k => (d n (Finsupp.single k 1)).support)
  let requiredSupport (n : ℕ) := traceSupport (j n) ∪ boundarySupport n
  let s : ∀ n, Finset (α n)
    | 0 => requiredSupport 0
    | n + 1 => t n ∪ requiredSupport (n + 1)
  have hrequired (n : ℕ) : requiredSupport n ⊆ s n := by
    cases n with
    | zero => exact Finset.Subset.rfl
    | succ n => exact Finset.subset_union_right
  let tr (n : ℕ) : ℚ := ∑ i ∈ s n, d n (R n (Finsupp.single i 1)) i
  let homTrace (n : ℕ) : ℚ := LinearMap.trace ℚ (H n) ((p n).comp (j n))
  have hhom (n : ℕ) : homTrace n = ∑ i ∈ s n, j n (p n (Finsupp.single i 1)) i :=
    trace_eq_sum_diagonal (p n) (j n) (Finset.subset_union_left.trans (hrequired n))
  have hcomm (n : ℕ) : tr n = ∑ k ∈ s (n + 1), R n (d n (Finsupp.single k 1)) k :=
    sum_diagonal_comm (d n) (R n) (ht n)
      (fun k hk i hi => hrequired n (Finset.mem_union_right _
        (Finset.mem_biUnion.mpr ⟨k, hk, hi⟩))) Finset.subset_union_left
  have htrace_zero : tr 0 + homTrace 0 = 0 := by
    rw [hhom 0]
    simp only [tr, ← Finset.sum_add_distrib, ← Finsupp.add_apply, h0, Finset.sum_const_zero]
  have htrace_succ (n : ℕ) : tr (n + 1) + tr n + homTrace (n + 1) = 0 := by
    rw [hcomm n, hhom (n + 1)]
    simp only [tr, ← Finset.sum_add_distrib, ← Finsupp.add_apply, hs, Finset.sum_const_zero]
  have hsum (m : ℕ) :
      (∑ n ∈ Finset.range (m + 1), (-1 : ℚ) ^ n * homTrace n) =
        -((-1 : ℚ) ^ m * tr m) := by
    induction m with
    | zero =>
      simpa only [zero_add, Finset.sum_range_one, pow_zero, one_mul] using
        eq_neg_of_add_eq_zero_right htrace_zero
    | succ m ih =>
      rw [Finset.sum_range_succ, ih, eq_neg_of_add_eq_zero_right (htrace_succ m), pow_succ]
      ring
  cases N with
  | zero => simp only [Finset.range_zero, Finset.sum_empty]
  | succ m =>
    change (∑ n ∈ Finset.range (m + 1), (-1 : ℚ) ^ n * homTrace n) = 0
    rw [hsum m]
    simp only [hN m (Nat.le_refl _), LinearMap.zero_apply, map_zero, Finsupp.coe_zero,
        Pi.zero_apply, Finset.sum_const_zero, mul_zero, neg_zero, tr]

end TopologyByExample.Lefschetz

end
end _Consolidated_005

-- Source: Lefschetz/Fill.lean
section _Consolidated_006

/-!
# Local fillings of rational cycles

For an inclusion homotopic to a constant map, augmented cycles of
the smaller space bound in the larger one. Over a field we can choose
the fillings linearly.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory Set Convexity

namespace TopologyByExample.Lefschetz

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_range {A B : Type*} [AddCommGroup A] [Module ℚ A]
    [AddCommGroup B] [Module ℚ B] (F : A →ₗ[ℚ] B) :
    ∃ L : B →ₗ[ℚ] A, ∀ b ∈ LinearMap.range F, F (L b) = b := by
  obtain ⟨S, hS⟩ := F.rangeRestrict.exists_rightInverse_of_surjective F.range_rangeRestrict
  refine ⟨S.comp F.range.subtype.leftInverse, fun b hb ↦ ?_⟩
  let v : F.range := ⟨b, hb⟩
  change F (S (F.range.subtype.leftInverse (F.range.subtype v))) = v.val
  rw [LinearMap.leftInverse_apply_of_inj
    (LinearMap.ker_eq_bot.mpr F.range.subtype_injective)]
  exact congrArg Subtype.val (LinearMap.congr_fun hS v)

/-- Paths from one base point to the images of all points fill augmented zero cycles. -/
private theorem fill_zero (f : C(X, Y)) (y : Y) (γ : ∀ x, Path y (f x))
    (c : Ch X 0) (hc : aug X c = 0) : concreteMapChain ℚ f 0 c ∈ (bd Y 0).range := by
  let p (s : Simplex X 0) := pathToSimplex (γ (s (.single 0)))
  let T : Ch X 0 →ₗ[ℚ] Ch Y 1 := Finsupp.lsum ℚ fun s ↦ Finsupp.lsingle (p s)
  have he : (bd Y 0).comp T = concreteMapChain ℚ f 0 -
      (Finsupp.lsingle (constSimplex 0 y)).comp (aug X) := by
    refine Finsupp.lhom_ext fun s r ↦ ?_
    have h₁ : (p s).comp (stdFaceMap (0 : Fin 2)) = f.comp s := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim t _
      rw [ht]
      simp only [Nat.reduceAdd, pathToSimplex, Fin.isValue, stdFaceMap, Fin.succAbove_zero,
          ContinuousMap.comp_assoc, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
          StdSimplex.map_single, Fin.succ_zero_eq_one, Homeomorph.coe_toContinuousMap,
          StdSimplex.homeomorphI_single_one, Path.coe_toContinuousMap, Path.target, p]
    have h₀ : (p s).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 y := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim t _
      rw [ht]
      simp only [Nat.reduceAdd, pathToSimplex, Fin.isValue, stdFaceMap, ContinuousMap.comp_assoc,
          ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_single, ne_eq,
          one_ne_zero, not_false_eq_true, Fin.succAbove_ne_zero_zero,
          Homeomorph.coe_toContinuousMap, StdSimplex.homeomorphI_single_zero,
          Path.coe_toContinuousMap, Path.source, constSimplex, ContinuousMap.const_apply, p]
    have hmul : ∀ (a : Simplex Y 0) (c : ℚ),
        Finsupp.single a (1 : ℚ) * Finsupp.single a c = Finsupp.single a c := fun a c ↦ by
      classical
      ext b
      by_cases h : a = b <;> simp [h]
    simp only [Nat.reduceAdd, bd, LinearMap.coe_comp, Finsupp.coe_lsum, Function.comp_apply,
        Finsupp.lsingle_apply, Finsupp.single_zero, Finsupp.sum_single_index,
        concreteBoundary_single, Finsupp.smul_single, smul_eq_mul, Finsupp.single_mul,
        Fin.sum_univ_two, Fin.isValue, h₁, Fin.coe_ofNat_eq_mod, Nat.zero_mod, pow_zero, hmul, h₀,
        Nat.mod_succ, pow_one, Finsupp.single_neg, neg_mul, sub_eq_add_neg, LinearMap.add_apply,
        concreteMapChain_single, LinearMap.neg_apply, aug_single, T]
  refine ⟨T c, ?_⟩
  simpa only [Nat.reduceAdd, LinearMap.coe_comp, Function.comp_apply, LinearMap.sub_apply, hc,
      Finsupp.lsingle_apply, Finsupp.single_zero, sub_zero] using LinearMap.congr_fun he c

private abbrev K (X : Type u) [TopologicalSpace X] := concreteSingularChainComplex ℚ X

private theorem d_succ (n : ℕ) (c : Ch X (n + 1)) :
    (K X).d (n + 1) n c = bd X n c :=
  congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    (concreteSingularChainComplex_d_succ ℚ X n)

private theorem concrete_zero (f : C(X, Y)) (n : ℕ)
    (hf : singularHomologyMap ℚ f n = 0) :
    HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n = 0 := by
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality ℚ f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap ℚ f n ≫ (singularHomologyIsoConcrete ℚ Y n).hom =
      (singularHomologyIsoConcrete ℚ X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n := he
  apply (cancel_epi (singularHomologyIsoConcrete ℚ X n).hom).mp
  rw [← hh, hf, Limits.zero_comp, Limits.comp_zero]

private theorem fill_pos (f : C(X, Y)) (n : ℕ)
    (hf : singularHomologyMap ℚ f (n + 1) = 0)
    (c : Ch X (n + 1)) (hc : bd X n c = 0) :
    concreteMapChain ℚ f (n + 1) c ∈ (bd Y (n + 1)).range := by
  let m := n + 1
  let S := ShortComplex.mk ((K X).iCycles m) ((K X).d m n) ((K X).iCycles_d m n)
  have hs := S.exact_of_f_is_kernel ((K X).cyclesIsKernel m n (ChainComplex.next_nat_succ n))
  have hmem : c ∈ LinearMap.range S.f.hom := by
    rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hs]
    exact (d_succ n c).trans hc
  obtain ⟨z, hz⟩ := hmem
  change (K X).iCycles m z = c at hz
  let g := concreteSingularChainMap ℚ f
  let z' := HomologicalComplex.cyclesMap g m z
  have hz' : (K Y).homologyπ m z' = 0 := by
    have he := HomologicalComplex.homologyπ_naturality g m
    rw [show HomologicalComplex.homologyMap g m = 0 from concrete_zero f m hf,
      Limits.comp_zero] at he
    exact congrArg (fun a : (K X).cycles m ⟶ (K Y).homology m ↦ a z) he.symm
  let T := ShortComplex.mk ((K Y).toCycles (m + 1) m) ((K Y).homologyπ m)
    ((K Y).toCycles_comp_homologyπ (m + 1) m)
  have ht := T.exact_of_g_is_cokernel ((K Y).homologyIsCokernel (m + 1) m (ChainComplex.prev ℕ m))
  have hmem' : z' ∈ LinearMap.range T.f.hom := by
    rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker T).mp ht]
    exact hz'
  obtain ⟨w, hw⟩ := hmem'
  change (K Y).toCycles (m + 1) m w = z' at hw
  refine ⟨w, ?_⟩
  calc
    bd Y m w = (K Y).d (m + 1) m w := (d_succ m w).symm
    _ = (K Y).iCycles m ((K Y).toCycles (m + 1) m w) :=
      congrArg (fun a : (K Y).X (m + 1) ⟶ (K Y).X m ↦ a w) ((K Y).toCycles_i (m + 1) m).symm
    _ = (K Y).iCycles m z' := by rw [hw]
    _ = concreteMapChain ℚ f m ((K X).iCycles m z) :=
      congrArg (fun a : (K X).cycles m ⟶ (K Y).X m ↦ a z)
        (HomologicalComplex.cyclesMap_i g m)
    _ = _ := by rw [hz]

private theorem null_fill (f : C(X, Y)) (hh : f.Nullhomotopic) {n : ℕ}
    (c : Ch X n) (hc : Cycle c) : concreteMapChain ℚ f n c ∈ (bd Y n).range := by
  obtain ⟨y, h⟩ := hh
  cases n with
  | zero => exact fill_zero f y (fun x ↦ (h.some.evalAt x).symm) c hc
  | succ n =>
    refine fill_pos f n ?_ c hc
    rw [singularHomologyMap_congr_homotopic ℚ h]
    let a : C(X, PUnit.{u + 1}) := .const _ PUnit.unit
    let b : C(PUnit.{u + 1}, Y) := .const _ y
    rw [show ContinuousMap.const X y = b.comp a from rfl, singularHomologyMap_comp]
    have : Subsingleton (SingularHomology ℚ (PUnit.{u + 1}) (n + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos n)
    have hz : singularHomologyMap ℚ a (n + 1) = 0 :=
      ModuleCat.hom_ext (LinearMap.ext fun _ ↦ Subsingleton.elim _ _)
    rw [hz, Limits.zero_comp]

private theorem inc_injective (U : Set X) (n : ℕ) :
    Function.Injective (fun s : Simplex U n ↦ (mvInclUToX U).comp s) := by
  intro s t h
  apply ContinuousMap.ext
  intro x
  exact Subtype.ext (congrArg (fun g : Simplex X n ↦ g x) h)

private theorem supported_iff {U : Set X} {n : ℕ} (c : Ch X n) :
    Supported U c ↔ c ∈ (concreteMapChain ℚ (mvInclUToX U) n).range := by
  change Supported U c ↔ c ∈ range (Finsupp.mapDomain (fun s : Simplex U n ↦ (mvInclUToX U).comp s))
  rw [Finsupp.mem_range_mapDomain_iff _ (inc_injective U n)]
  constructor
  · intro h s hs
    by_contra hne
    have hm : ∀ x, s x ∈ U := fun x ↦ h s (Finsupp.mem_support_iff.mpr hne) (mem_range_self _)
    exact hs ⟨⟨fun x ↦ ⟨s x, hm x⟩, s.continuous.subtype_mk _⟩, rfl⟩
  · intro h s hs
    have hs' : s ∈ range (fun t : Simplex U n ↦ (mvInclUToX U).comp t) :=
      by_contra fun hn ↦ (Finsupp.mem_support_iff.mp hs) (h s hn)
    obtain ⟨t, rfl⟩ := hs'
    rintro _ ⟨x, rfl⟩
    exact (t x).property

private theorem cycle_of_inc (U : Set X) {n : ℕ} (c : Ch U n)
    (hc : Cycle (concreteMapChain ℚ (mvInclUToX U) n c)) : Cycle c := by
  cases n with
  | zero =>
    have he : (aug X).comp (concreteMapChain ℚ (mvInclUToX U) 0) = aug U :=
      Finsupp.lhom_ext fun s r ↦ by simp only [Nat.reduceAdd, LinearMap.coe_comp,
          Function.comp_apply, concreteMapChain_single, aug_single]
    exact (LinearMap.congr_fun he c).symm.trans hc
  | succ n =>
    have hi : Function.Injective (concreteMapChain ℚ (mvInclUToX U) n) :=
      Finsupp.mapDomain_injective (inc_injective U n)
    apply hi
    rw [map_zero]
    exact (LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ (mvInclUToX U) n) c).symm.trans hc

/-- A null-homotopic inclusion gives linear fillings in the larger set for
augmented cycles supported in the smaller one. -/
theorem local_fill {U V : Set X} (h : V ⊆ U)
    (hh : (⟨Set.inclusion h, continuous_inclusion h⟩ : C(↥V, ↥U)).Nullhomotopic) (n : ℕ) :
    ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), ∀ c, Supported V c → Cycle c →
      bd X n (L c) = c ∧ Supported U (L c) := by
  let i := mvInclUToX U
  let j : C(↥V, ↥U) := ⟨Set.inclusion h, continuous_inclusion h⟩
  let m := concreteMapChain ℚ i (n + 1)
  obtain ⟨S, hS⟩ := lift_range ((bd X n).comp m)
  refine ⟨m.comp S, fun c hs hc ↦ ⟨hS c ?_, (supported_iff _).mpr ⟨S c, rfl⟩⟩⟩
  obtain ⟨v, rfl⟩ := (supported_iff c).mp hs
  obtain ⟨w, hw⟩ := null_fill j hh v (cycle_of_inc V v hc)
  refine ⟨w, ?_⟩
  calc
    bd X n (m w) = concreteMapChain ℚ i n (bd U n w) :=
      LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ i n) w
    _ = concreteMapChain ℚ i n (concreteMapChain ℚ j n v) := by rw [hw]
    _ = concreteMapChain ℚ (i.comp j) n v :=
      (LinearMap.congr_fun (concreteMapChain_comp ℚ i j n) v).symm
    _ = _ := rfl

end TopologyByExample.Lefschetz

end
end _Consolidated_006

-- Source: Lefschetz/Subdivision.lean
section _Consolidated_007

/-!
# Size and support of iterated singular subdivision

Subdivision keeps the images of the new simplices inside the original simplex. In a compact
metric space, a sufficiently high subdivision puts each new simplex inside a ball of
any prescribed positive radius.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology Convexity

namespace TopologyByExample.Lefschetz

/-- Every simplex in the subdivision of a single simplex has image in that simplex's image. -/
theorem sd_range {X : Type*} [TopologicalSpace X] {n : ℕ} (s : Simplex X n) (k : ℕ)
    (t : Simplex X n)
    (ht : t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support) :
    Set.range t ⊆ Set.range s := by
  classical
  rw [sdSingular_pow_single] at ht
  obtain ⟨g, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support ht)
  rintro _ ⟨p, rfl⟩
  exact ⟨g p, rfl⟩

/-- Iterated subdivision eventually puts each simplex inside a ball of the prescribed radius. -/
theorem eventually_small {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ} (hd : 0 < δ)
    {n : ℕ} (s : Simplex X n) :
    ∀ᶠ k : ℕ in Filter.atTop,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k) (Finsupp.single s 1)).support,
        ∃ x : X, Set.range t ⊆ Metric.ball x δ := by
  classical
  obtain ⟨centers, hcenters⟩ := isCompact_univ.elim_finite_subcover
    (fun x : X => Metric.ball x (δ / 2)) (fun _ => Metric.isOpen_ball)
    (fun x _ => mem_iUnion.mpr ⟨x, Metric.mem_ball_self (half_pos hd)⟩)
  have hcover (x : X) : Metric.ball x δ ∪ (Metric.closedBall x (δ / 2))ᶜ = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ Metric.closedBall x (δ / 2)
    · exact Or.inl (Metric.closedBall_subset_ball (half_lt_self hd) hy)
    · exact Or.inr hy
  choose K hK using fun x : X =>
    exists_sdSingular_pow_small_single ℚ Metric.isOpen_ball Metric.isClosed_closedBall.isOpen_compl
      (hcover x) s
  refine eventually_atTop.mpr ⟨centers.sup K, fun k hk t ht => ?_⟩
  let p : StdSimplex ℝ (Fin (n + 1)) := .single 0
  obtain ⟨x, hx⟩ := mem_iUnion.mp (hcenters (mem_univ (t p)))
  obtain ⟨hxcenters, hxball⟩ := mem_iUnion.mp hx
  have hle : K x ≤ k := (Finset.le_sup hxcenters).trans hk
  have hpow : ((sdSingular ℚ X n) ^ k) (Finsupp.single s 1) =
      ((sdSingular ℚ X n) ^ (k - K x))
        (((sdSingular ℚ X n) ^ (K x)) (Finsupp.single s 1)) := by
    rw [← mul_apply_eq_comp, ← pow_add, Nat.sub_add_cancel hle]
  rw [hpow] at ht
  rcases sdSingular_pow_preserves_small ℚ (k - K x) (hK x) t ht with hin | hout
  · exact ⟨x, hin⟩
  · exact ((hout (mem_range_self p)) (Metric.ball_subset_closedBall hxball)).elim

end TopologyByExample.Lefschetz

end
end _Consolidated_007

-- Source: Lefschetz/Support.lean
section _Consolidated_008

/-!
# Finite support for maps of singular chains

We will approximate a self-map by a chain operator whose values in
each degree are supported on a common finite set of singular simplices.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {A B C X : Type*} [TopologicalSpace X] {n : ℕ}

/-- The basis vector indexed by a simplex or another label. -/
def vec (a : A) : A →₀ ℚ := Finsupp.single a 1

theorem expand (c : A →₀ ℚ) : c = ∑ i ∈ c.support, c i • vec i := by
  simp only [vec, Finsupp.smul_single, smul_eq_mul, mul_one]
  exact (Finsupp.sum_single c).symm

/-- A nonzero coefficient in the image must come from some basis vector
in the support of the input. -/
theorem mem_image_support (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) {c : A →₀ ℚ}
    {b : B} (hb : b ∈ (L c).support) : ∃ a ∈ c.support, b ∈ (L (vec a)).support := by
  classical
  by_contra! h
  have he := expand c
  apply Finsupp.mem_support_iff.mp hb
  rw [he, map_sum, Finsupp.finsetSum_apply]
  exact Finset.sum_eq_zero fun i hi ↦ by
    rw [map_smul, Finsupp.smul_apply, Finsupp.notMem_support_iff.mp (h i hi), smul_zero]

/-- Finite support uniformly over all inputs. -/
def FiniteOutput (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) : Prop :=
  ∃ t : Finset B, ∀ x, (L x).support ⊆ t

theorem finiteOutput_of_columns (L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)) (s : Finset B)
    (h : ∀ a, (L (vec a)).support ⊆ s) : FiniteOutput L := by
  refine ⟨s, fun x b hb ↦ ?_⟩
  obtain ⟨a, _, ha⟩ := mem_image_support L hb
  exact h a ha

theorem FiniteOutput.post {L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)} (h : FiniteOutput L)
    (M : (B →₀ ℚ) →ₗ[ℚ] (C →₀ ℚ)) : FiniteOutput (M.comp L) := by
  classical
  obtain ⟨t, ht⟩ := h
  refine ⟨t.biUnion fun b ↦ (M (vec b)).support, fun x i hi ↦ ?_⟩
  obtain ⟨b, hb, hu⟩ := mem_image_support M (c := L x) hi
  exact Finset.mem_biUnion.mpr ⟨b, ht _ hb, hu⟩

theorem FiniteOutput.pre {L : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ)} (h : FiniteOutput L)
    (M : (C →₀ ℚ) →ₗ[ℚ] (A →₀ ℚ)) : FiniteOutput (L.comp M) := by
  obtain ⟨t, ht⟩ := h
  exact ⟨t, fun x ↦ ht (M x)⟩

/-- A column-by-column choice among finitely many operators preserves the bound. -/
theorem finiteOutput_choice {ι : Type*} [Finite ι] (L : ι → (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ))
    (h : ∀ i, FiniteOutput (L i)) (M : (A →₀ ℚ) →ₗ[ℚ] (B →₀ ℚ))
    (hm : ∀ a, ∃ i, M (vec a) = L i (vec a)) : FiniteOutput M := by
  classical
  let := Fintype.ofFinite ι
  choose t ht using h
  apply finiteOutput_of_columns M (Finset.univ.biUnion t)
  intro a b hb
  obtain ⟨i, hi⟩ := hm a
  rw [hi] at hb
  exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, ht i _ hb⟩

theorem Supported.mono {U W : Set X} {c : Ch X n} (h : Supported U c) (hw : U ⊆ W) :
    Supported W c := fun s hs ↦ (h s hs).trans hw

/-- Every simplex in a boundary is a face of a simplex in the chain. -/
theorem mem_boundary {c : Ch X (n + 1)} {t : Simplex X n} (ht : t ∈ (bd X n c).support) :
    ∃ s ∈ c.support, ∃ i : Fin (n + 2), s.comp (stdFaceMap i) = t := by
  obtain ⟨s, hs, h⟩ := mem_image_support _ ht
  refine ⟨s, hs, ?_⟩
  classical
  by_contra! he
  apply Finsupp.mem_support_iff.mp h
  rw [vec, bd, concreteBoundary_single, Finsupp.finsetSum_apply]
  exact Finset.sum_eq_zero fun i _ ↦ by
    rw [Finsupp.smul_apply, Finsupp.single_eq_of_ne (he i).symm, smul_zero]

theorem face_support {s : Simplex X (n + 1)} {t : Simplex X n}
    (ht : t ∈ (bd X n (vec s)).support) : ∃ i : Fin (n + 2), s.comp (stdFaceMap i) = t := by
  obtain ⟨u, hu, h⟩ := mem_boundary ht
  have : u = s := by simpa only [vec, ne_eq, one_ne_zero, not_false_eq_true,
      Finsupp.support_single, Finset.mem_singleton] using hu
  exact this ▸ h

theorem Supported.boundary {U : Set X} {c : Ch X (n + 1)} (h : Supported U c) :
    Supported U (bd X n c) := by
  intro t ht
  obtain ⟨s, hs, i, rfl⟩ := mem_boundary ht
  exact fun _ ⟨x, hx⟩ ↦ h _ hs ⟨stdFaceMap i x, hx⟩

/-- Two linear maps that agree on the columns occurring in a chain agree on the chain. -/
theorem eq_on_support {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L M : (A →₀ ℚ) →ₗ[ℚ] V) {c : A →₀ ℚ}
    (h : ∀ a ∈ c.support, L (vec a) = M (vec a)) : L c = M c := by
  have he := expand c
  rw [he, map_sum, map_sum]
  exact Finset.sum_congr rfl fun i hi ↦ by rw [map_smul, map_smul, h i hi]

end TopologyByExample.Lefschetz

end
end _Consolidated_008

-- Source: Lefschetz/LocalScale.lean
section _Consolidated_009

/-!
# Uniform scales for local contractions

Choose a common radius by applying the Lebesgue number lemma to
neighbourhoods which contract in balls of a prescribed radius.
Iterating backwards gives a finite sequence of contraction scales.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Topology Metric

namespace TopologyByExample.Lefschetz

private theorem shrink {X : Type*} [MetricSpace X] [CompactSpace X]
    (lc : LocallyContractibleSpace X)
    {ε : ℝ} (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ ε ∧ ∀ x : X, ∃ h : ball x (2 * δ) ⊆ ball x (ε / 2),
      (ContinuousMap.inclusion h).Nullhomotopic := by
  choose V hs hv hn using fun x : X ↦ lc x (ball x (ε / 4))
    (ball_mem_nhds x (by positivity))
  have hcov : univ ⊆ ⋃ x, interior (V x) :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hv x)⟩
  obtain ⟨d, hd, hc⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun _ ↦ isOpen_interior) hcov
  refine ⟨min (d / 2) ε, by positivity, min_le_right _ _, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := hc x trivial
  have h₁ : ball x (2 * min (d / 2) ε) ⊆ V y :=
    (ball_subset_ball (by linarith [min_le_left (d / 2) ε] :
      2 * min (d / 2) ε ≤ d)).trans (hy.trans interior_subset)
  have hxy : dist y x < ε / 4 := by
    rw [dist_comm]
    exact hs y (interior_subset (hy (mem_ball_self hd)))
  have h₂ : ball y (ε / 4) ⊆ ball x (ε / 2) := by
    intro z hz
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle z y x]
  exact ⟨h₁.trans ((hs y).trans h₂), ((hn y).comp_left (.inclusion h₁)).comp_right (.inclusion h₂)⟩

/-- Inclusions of nested balls that contract over a finite number of stages. -/
public theorem scales {X : Type*} [MetricSpace X] [CompactSpace X] (lc : LocallyContractibleSpace X)
    (D : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ r : ℕ → ℝ, (∀ n, 0 < r n) ∧ Monotone r ∧ r D ≤ ε ∧ ∀ n < D, ∀ x : X,
      ∃ h : ball x (2 * r n) ⊆ ball x (r (n + 1) / 2),
        (⟨Set.inclusion h, continuous_inclusion h⟩ :
          C(↥(ball x (2 * r n)), ↥(ball x (r (n + 1) / 2)))).Nullhomotopic := by
  induction D with
  | zero => exact ⟨fun _ ↦ ε, fun _ ↦ he, monotone_const, le_rfl, by simp⟩
  | succ D ih =>
    obtain ⟨s, hs, hm, hD, hc⟩ := ih
    obtain ⟨δ, hd, hle, hδ⟩ := shrink lc (hs 0)
    let r : ℕ → ℝ := fun n ↦ Nat.casesOn n δ s
    refine ⟨r, ?_, monotone_nat_of_le_succ ?_, hD, ?_⟩
    · rintro (_ | n)
      · exact hd
      · exact hs n
    · rintro (_ | n)
      · exact hle
      · exact hm (Nat.le_succ n)
    · rintro (_ | n) h
      · exact hδ
      · exact hc n (Nat.lt_of_succ_lt_succ h)

end TopologyByExample.Lefschetz

end _Consolidated_009

-- Source: Lefschetz/Columns.lean
section _Consolidated_010

/-!
# A finite approximation indexed by vertex labels

For each nonempty set of vertex labels we choose a centre and a linear
filling operator. The approximate image of a simplex is obtained by
filling the approximate image of its boundary. Linearity forces the
latter to vanish when a label repeats. Indeed, all faces with fewer
labels already have zero input, and the others use the same operator,
which can be pulled out of the sum over faces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X] {m n : ℕ}

/-- The labels of the vertices of a singular simplex. -/
def labels (a : X → Fin m) (s : Simplex X n) : Finset (Fin m) :=
  Finset.univ.image fun i ↦ a (s (.single i))

theorem labels_nonempty (a : X → Fin m) (s : Simplex X n) : (labels a s).Nonempty :=
  ⟨_, Finset.mem_image.mpr ⟨0, Finset.mem_univ _, rfl⟩⟩

theorem labels_mono (a : X → Fin m) {s : Simplex X (n + 1)} {t : Simplex X n}
    (ht : t ∈ (bd X n (vec s)).support) : labels a t ⊆ labels a s := by
  obtain ⟨i, rfl⟩ := face_support ht
  intro j hj
  obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hj
  exact Finset.mem_image.mpr ⟨i.succAbove k, Finset.mem_univ _,
    by simp [stdFaceMap, StdSimplex.map_single]⟩

theorem aug_bd (c : Ch X 1) : aug X (bd X 0 c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp only [Nat.reduceAdd, map_zero]
  | add x y hx hy => simp only [Nat.reduceAdd, map_add, hx, hy, add_zero]
  | single s q =>
    have hmul : ∀ (a : Simplex X 0) (c : ℚ),
        Finsupp.single a (1 : ℚ) * Finsupp.single a c = Finsupp.single a c := fun a c ↦ by
      classical
      ext b
      by_cases h : a = b <;> simp [h]
    simp only [Nat.reduceAdd, bd, concreteBoundary_single, Finsupp.smul_single, smul_eq_mul,
        Finsupp.single_mul, Fin.sum_univ_two, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.zero_mod,
        pow_zero, hmul, Nat.mod_succ, pow_one, Finsupp.single_neg, neg_mul, map_add, aug_single,
        map_neg, add_neg_cancel]

theorem bd_bd (c : Ch X (n + 2)) : bd X n (bd X (n + 1) c) = 0 :=
  LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℚ X n) c

/-- Data for a recursive replacement of simplices by singular chains. -/
structure Scheme (X : Type*) [TopologicalSpace X] (m : ℕ) where
  /-- A vertex receives one of finitely many labels. -/
  label : X → Fin m
  /-- Centre associated to each set of labels. -/
  center : Finset (Fin m) → X
  /-- A choice of filling in each dimension and for each set of labels. -/
  fill : ∀ n : ℕ, Finset (Fin m) → Ch X n →ₗ[ℚ] Ch X (n + 1)

namespace Scheme

variable (P : Scheme X m)

/-- Replace vertices by centres and successively fill the boundaries. -/
def approx : ∀ j : ℕ, Ch X j →ₗ[ℚ] Ch X j
  | 0 => Finsupp.linearCombination ℚ fun s ↦ vec (constSimplex 0 (P.center (labels P.label s)))
  | j + 1 => Finsupp.linearCombination ℚ fun s ↦
    P.fill j (labels P.label s) (approx j (bd X j (vec s)))

theorem approx_zero (s : Simplex X 0) :
    P.approx 0 (vec s) = vec (constSimplex 0 (P.center (labels P.label s))) := by
  rw [approx, vec, Finsupp.linearCombination_single, one_smul]

theorem approx_succ (s : Simplex X (n + 1)) :
    P.approx (n + 1) (vec s) = P.fill n (labels P.label s) (P.approx n (bd X n (vec s))) := by
  rw [approx, vec, Finsupp.linearCombination_single, one_smul]
  rfl

theorem approx_aug (c : Ch X 0) : aug X (P.approx 0 c) = aug X c := by
  apply eq_on_support ((aug X).comp (P.approx 0)) (aug X)
  intro s _
  rw [LinearMap.comp_apply, approx_zero, vec, vec, aug_single, aug_single]

theorem finite_approx (j : ℕ) : FiniteOutput (P.approx j) := by
  classical
  induction j with
  | zero =>
    apply finiteOutput_of_columns _ (Finset.univ.image fun a ↦ constSimplex 0 (P.center a))
    intro s
    rw [approx_zero, vec, Finsupp.support_single _ one_ne_zero]
    exact Finset.singleton_subset_iff.mpr (Finset.mem_image.mpr ⟨_, Finset.mem_univ _, rfl⟩)
  | succ j ih =>
    refine finiteOutput_choice (fun a ↦ (P.fill j a).comp ((P.approx j).comp (bd X j)))
      (fun a ↦ (ih.pre _).post _) _ (fun s ↦ ⟨labels P.label s, P.approx_succ s⟩)

private theorem same_labels {s : Simplex X 1} (h : (labels P.label s).card ≤ 1)
    {t : Simplex X 0} (ht : t ∈ (bd X 0 (vec s)).support) :
    labels P.label t = labels P.label s := by
  have hsub := labels_mono P.label ht
  have hp := Finset.card_pos.mpr (labels_nonempty P.label t)
  exact Finset.eq_of_subset_of_card_le hsub (h.trans hp)

/-- A simplex with repeated vertex label has zero approximate boundary.
This does not require any chain map identity for the filling operators. -/
theorem boundary_zero (j : ℕ) (s : Simplex X (j + 1)) (h : (labels P.label s).card ≤ j + 1) :
    P.approx j (bd X j (vec s)) = 0 := by
  induction j with
  | zero =>
    let u := vec (constSimplex 0 (P.center (labels P.label s)))
    have he := eq_on_support (P.approx 0) ((aug X).smulRight u)
      (c := bd X 0 (vec s)) (by
        intro t ht
        rw [approx_zero, P.same_labels h ht, LinearMap.smulRight_apply,
          show aug X (vec t) = 1 from aug_single t 1, one_smul])
    rw [he, LinearMap.smulRight_apply, aug_bd, zero_smul]
  | succ j ih =>
    let M := (P.fill j (labels P.label s)).comp ((P.approx j).comp (bd X j))
    have he := eq_on_support (P.approx (j + 1)) M (c := bd X (j + 1) (vec s)) (by
      intro t ht
      change P.approx (j + 1) (vec t) = P.fill j _ (P.approx j (bd X j (vec t)))
      rw [approx_succ]
      by_cases heq : labels P.label t = labels P.label s
      · rw [heq]
      have hlt := Finset.card_lt_card (show labels P.label t ⊂ labels P.label s from
        ⟨labels_mono P.label ht, fun hst ↦ heq (Finset.Subset.antisymm
          (labels_mono P.label ht) hst)⟩)
      rw [ih t (by omega), map_zero, map_zero])
    rw [he]
    simp only [M, LinearMap.comp_apply, bd_bd, map_zero]

end Scheme

end TopologyByExample.Lefschetz

end
end _Consolidated_010

-- Source: Lefschetz/Retract.lean
section _Consolidated_011

/-!
# A chain retraction onto rational homology

Choose cycle representatives for every homology class and a projection
which on cycles takes the homology class. A chain homotopy measures the
difference between the resulting projection onto representatives and
the identity on chains.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

/-- The cycle condition for ordinary (unaugmented) homology. -/
def ClosedChain {X : Type*} [TopologicalSpace X] : ∀ {n : ℕ}, Ch X n → Prop
  | 0, _ => True
  | n + 1, c => bd X n c = 0

/-- A splitting of the singular chain complex, natural on homology. -/
structure Retraction (X : Type*) [TopologicalSpace X] where
  /-- Projection extending the homology class map on cycles. -/
  proj : ∀ n, Ch X n →ₗ[ℚ] SingularHomology ℚ X n
  /-- Chosen representatives. -/
  rep : ∀ n, SingularHomology ℚ X n →ₗ[ℚ] Ch X n
  /-- Chain homotopy from the identity to projection onto representatives. -/
  hom : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)
  /-- Representatives have the prescribed class. -/
  proj_rep : ∀ n z, proj n (rep n z) = z
  /-- Every representative is a cycle. -/
  closed_rep : ∀ n z, ClosedChain (rep n z)
  /-- Boundaries have zero class. -/
  proj_bd : ∀ n c, proj n (bd X n c) = 0
  /-- The homotopy identity at degree zero. -/
  zero : ∀ c, bd X 0 (hom 0 c) + rep 0 (proj 0 c) = c
  /-- The homotopy identity in positive degree. -/
  succ : ∀ n c, bd X (n + 1) (hom (n + 1) c) + hom n (bd X n c) +
    rep (n + 1) (proj (n + 1) c) = c
  /-- The homology class of a pushed-forward cycle. -/
  naturality : ∀ (f : C(X, X)) n (c : Ch X n), ClosedChain c →
    proj n (concreteMapChain ℚ f n c) = singularHomologyMap ℚ f n (proj n c)

end TopologyByExample.Lefschetz

end
end _Consolidated_011

-- Source: Lefschetz/Uniform.lean
section _Consolidated_012

/-!
# A common subdivision depth for finitely supported operators

A family of chain operators with finite output support in finitely many degrees admits
one subdivision depth at which all its output simplices have small images.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter

namespace TopologyByExample.Lefschetz

/-- Subdivide chains carried by a prescribed finite set of simplices uniformly. -/
theorem eventually_small_on {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ}
    (hd : 0 < δ) {n : ℕ} (t : Finset (Simplex X n)) :
    ∀ᶠ k : ℕ in atTop, ∀ c : Ch X n, c.support ⊆ t →
      ∀ u ∈ (((sdSingular ℚ X n) ^ k) c).support, ∃ x, Set.range u ⊆ Metric.ball x δ := by
  have h : ∀ᶠ k : ℕ in atTop, ∀ s ∈ t, ∀ u ∈ (((sdSingular ℚ X n) ^ k) (vec s)).support,
      ∃ x, Set.range u ⊆ Metric.ball x δ :=
    t.finite_toSet.eventually_all.mpr fun s _ ↦ eventually_small hd s
  filter_upwards [h] with k hk c hc u hu
  obtain ⟨s, hs, hsu⟩ := mem_image_support ((sdSingular ℚ X n) ^ k) hu
  exact hk s (hc hs) u hsu

/-- If the operators have finite output support and vanish in high degrees, sufficiently many
subdivisions put every simplex in every output chain inside a ball of the prescribed radius. -/
theorem uniform_small {X : Type*} [MetricSpace X] [CompactSpace X] {δ : ℝ} (hd : 0 < δ)
    (L : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) (hfin : ∀ n, FiniteOutput (L n))
    (ht : ∃ D, ∀ n ≥ D, L n = 0) :
    ∀ᶠ k : ℕ in atTop, ∀ n c, ∀ t ∈ (((sdSingular ℚ X (n + 1)) ^ k) (L n c)).support,
      ∃ x, Set.range t ⊆ Metric.ball x δ := by
  classical
  obtain ⟨D, hD⟩ := ht
  choose support hsupport using hfin
  have hsmall := (Finset.range D).finite_toSet.eventually_all.mpr
    (fun n _ ↦ eventually_small_on hd (support n))
  filter_upwards [hsmall] with k hk n c t ht
  by_cases hn : n < D
  · exact hk n (Finset.mem_range.mpr hn) (L n c) (hsupport n c) t ht
  · simp only [hD n (Nat.le_of_not_gt hn), LinearMap.zero_apply, map_zero, Finsupp.support_zero,
      Finset.notMem_empty] at ht

end TopologyByExample.Lefschetz

end
end _Consolidated_012

-- Source: Lefschetz/Control.lean
section _Consolidated_013

/-!
# Local chain identities for a labelled approximation

We work on simplices contained in small balls. When the dimension
increases by one, the approximate boundary is supported close enough
to the chosen centre to be filled in the next ball. Above the dimension
bound on the cover, repeated labels make the approximate boundary zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] {m D : ℕ}

/-- Metric control on the centres, labels and fillings in a scheme. -/
structure Control (P : Scheme X m) (f : C(X, X)) (D : ℕ) (r : ℕ → ℝ) (δ : ℝ) : Prop where
  /-- The radii are positive. -/
  pos : ∀ n, 0 < r n
  /-- More room is allowed in higher degrees. -/
  mono : Monotone r
  /-- A ball of radius δ has at most D + 1 labels. -/
  order : ∀ x, (P.label '' ball x δ).ncard ≤ D + 1
  /-- Any nonempty subset of the nearby labels gives a centre close to the image of x. -/
  close : ∀ x (A : Finset (Fin m)), A.Nonempty → ↑A ⊆ P.label '' ball x δ →
    dist (P.center A) (f x) < r 0 / 2
  /-- The chosen linear operators fill sufficiently small cycles. -/
  fills : ∀ n < D, ∀ A c, Supported (ball (P.center A) (2 * r n)) c → Cycle c →
    bd X n (P.fill n A c) = c ∧ Supported (ball (P.center A) (r (n + 1) / 2)) (P.fill n A c)

namespace Control

variable {P : Scheme X m} {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (h : Control P f D r δ)

theorem nearby {n : ℕ} {s : Simplex X n} {x : X} (hs : range s ⊆ ball x δ) :
    ↑(labels P.label s) ⊆ P.label '' ball x δ := by
  intro i hi
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
  exact ⟨s (.single j), hs ⟨_, rfl⟩, rfl⟩

private theorem face_nearby {n : ℕ} {s : Simplex X (n + 1)} {t : Simplex X n} {x : X}
    (hs : range s ⊆ ball x δ) (ht : t ∈ (bd X n (vec s)).support) :
    range t ⊆ ball x δ := by
  obtain ⟨i, rfl⟩ := face_support ht
  exact fun _ ⟨u, hu⟩ ↦ hs ⟨stdFaceMap i u, hu⟩

private def Respects (P : Scheme X m) : ∀ n, Simplex X n → Prop
  | 0, _ => True
  | n + 1, s => bd X n (P.approx (n + 1) (vec s)) = P.approx n (bd X n (vec s))

private theorem cycle_of_faces {n : ℕ} (s : Simplex X (n + 1))
    (he : ∀ t ∈ (bd X n (vec s)).support, Respects P n t) :
    Cycle (P.approx n (bd X n (vec s))) := by
  cases n with
  | zero => rw [Cycle, P.approx_aug, aug_bd]
  | succ n =>
    have heq := eq_on_support ((bd X n).comp (P.approx (n + 1)))
      ((P.approx n).comp (bd X n)) (c := bd X (n + 1) (vec s)) he
    rw [Cycle]
    simpa only [LinearMap.comp_apply, bd_bd, map_zero] using heq

include h

private theorem control (n : ℕ) (hn : n ≤ D) (s : Simplex X n) (x : X)
    (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (P.approx n (vec s)) ∧ Respects P n s := by
  induction n with
  | zero =>
    refine ⟨?_, trivial⟩
    rw [P.approx_zero]
    intro t ht z hz
    have ht' : t = constSimplex 0 (P.center (labels P.label s)) := by
      simpa only [Nat.reduceAdd, vec, ne_eq, one_ne_zero, not_false_eq_true,
          Finsupp.support_single, Finset.mem_singleton] using ht
    subst t
    obtain ⟨u, rfl⟩ := hz
    change dist (P.center (labels P.label s)) (f x) < r 0
    exact (h.close x _ (labels_nonempty _ _) (nearby hs)).trans (half_lt_self (h.pos 0))
  | succ n ih =>
    let A := labels P.label s
    have hnear := h.close x A (labels_nonempty _ _) (nearby hs)
    have hr := h.mono (Nat.zero_le n)
    have hr' := h.mono (Nat.zero_le (n + 1))
    have hi := fun t ht ↦ ih (Nat.le_of_succ_le hn) t (face_nearby hs ht)
    have hc := cycle_of_faces s (fun t ht ↦ (hi t ht).2)
    have hsupp : Supported (ball (P.center A) (2 * r n)) (P.approx n (bd X n (vec s))) := by
      intro u hu z hz
      obtain ⟨t, ht, htu⟩ := mem_image_support (P.approx n) hu
      have hz' := mem_ball.mp ((hi t ht).1 u htu hz)
      rw [mem_ball]
      linarith [dist_triangle_right z (P.center A) (f x), h.pos 0]
    obtain ⟨hb, hf⟩ := h.fills n hn A _ hsupp hc
    rw [Respects, P.approx_succ]
    refine ⟨hf.mono ?_, hb⟩
    intro z hz
    rw [mem_ball] at hz ⊢
    linarith [dist_triangle z (P.center A) (f x)]

/-- The approximation stays in a prescribed ball around the image. -/
theorem supported (n : ℕ) (hn : n ≤ D) (s : Simplex X n) (x : X)
    (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (P.approx n (vec s)) :=
  (h.control n hn s x hs).1

/-- Keep only the first D + 1 degrees of the approximation. -/
def truncate (P : Scheme X m) (D n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  if n ≤ D then P.approx n else 0

theorem chain (n : ℕ) (s : Simplex X (n + 1)) (hs : ∃ x, range s ⊆ ball x δ) :
    bd X n (truncate P D (n + 1) (vec s)) = truncate P D n (bd X n (vec s)) := by
  obtain ⟨x, hx⟩ := hs
  by_cases hl : n + 1 ≤ D
  · rw [truncate, ite_eq_left hl, truncate, ite_eq_left (Nat.le_of_succ_le hl)]
    exact (h.control _ hl s x hx).2
  rw [truncate, ite_eq_right hl, LinearMap.zero_apply, map_zero, truncate]
  split
  · symm
    apply P.boundary_zero
    rw [← ncard_coe_finset]
    exact (ncard_le_ncard (nearby hx)).trans ((h.order x).trans (by omega))
  · rfl

/-- If the displacement is at least the two error bounds then every simplex
in the approximation is disjoint from its input simplex. -/
theorem separate (hm : ∀ x, r D + δ ≤ dist (f x) x) (n : ℕ) (s : Simplex X n)
    (hs : ∃ x, range s ⊆ ball x δ) :
    ∀ t ∈ (truncate P D n (vec s)).support, Disjoint (range s) (range t) := by
  obtain ⟨x, hx⟩ := hs
  rw [truncate]
  split
  · rename_i hn
    intro t ht
    apply disjoint_left.mpr
    intro z hz hzt
    have h₁ := mem_ball.mp (hx hz)
    have h₂ := mem_ball.mp ((h.control n hn s x hx).1 t ht hzt)
    linarith [dist_triangle_left (f x) x z, h.mono hn, hm x]
  · simp only [LinearMap.zero_apply, Finsupp.support_zero, Finset.notMem_empty, IsEmpty.forall_iff,
      implies_true]

end Control

end TopologyByExample.Lefschetz

end
end _Consolidated_013

-- Source: Lefschetz/UniformRep.lean
section _Consolidated_014

/-!
# A common subdivision depth for homology representatives

A finite basis of each homology group bounds the support of every chosen representative
in that degree. When homology vanishes in high degrees, one subdivision depth suffices
to make all chosen representatives small.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter

namespace TopologyByExample.Lefschetz

/-- In finite-dimensional, bounded homology, sufficiently many subdivisions make
all chosen representatives small. -/
theorem uniform_rep {X : Type*} [MetricSpace X] [CompactSpace X] {d : ℕ} {δ : ℝ}
    (A : Retraction X) (hd : 0 < δ) (hf : ∀ n, Module.Finite ℚ (SingularHomology ℚ X n))
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    ∀ᶠ k : ℕ in atTop, ∀ n z,
      ∀ t ∈ (((sdSingular ℚ X n) ^ k) (A.rep n z)).support,
        ∃ x, Set.range t ⊆ Metric.ball x δ := by
  classical
  let (n : ℕ) : Module.Finite ℚ (SingularHomology ℚ X n) := hf n
  let b (n : ℕ) := Module.finBasis ℚ (SingularHomology ℚ X n)
  let B (n : ℕ) := (A.rep n).comp (b n).repr.symm.toLinearMap
  let support (n : ℕ) : Finset (Simplex X n) :=
    Finset.univ.biUnion fun i => (A.rep n (b n i)).support
  have hsupport (n : ℕ) (z : SingularHomology ℚ X n) : (A.rep n z).support ⊆ support n := by
    intro t ht
    have ht' : t ∈ (B n ((b n).repr z)).support := by simpa [B] using ht
    obtain ⟨i, _, hi⟩ := mem_image_support (B n) ht'
    exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ _, by simpa [B, vec] using hi⟩
  have hsmall : ∀ᶠ k : ℕ in atTop, ∀ n ∈ Finset.range (d + 1),
      ∀ c : Ch X n, c.support ⊆ support n →
        ∀ t ∈ (((sdSingular ℚ X n) ^ k) c).support, ∃ x, Set.range t ⊆ Metric.ball x δ :=
    ((Finset.range (d + 1)).finite_toSet.eventually_all).mpr fun n _ =>
      eventually_small_on hd (support n)
  filter_upwards [hsmall] with k hk n z t ht
  by_cases hn : n ≤ d
  · exact hk n (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)) _ (hsupport n z) t ht
  · let : Subsingleton (SingularHomology ℚ X n) := hv n (Nat.lt_of_not_ge hn)
    have hz : z = 0 := Subsingleton.elim _ _
    simp only [hz, map_zero, Finsupp.support_zero, Finset.notMem_empty] at ht

end TopologyByExample.Lefschetz

end
end _Consolidated_014

-- Source: Lefschetz/Choose.lean
section _Consolidated_015

/-!
# A controlled scheme from a dimension bound

Choose successively smaller radii for local contractions, then choose
a finite labelling so that nearby points have close images. For each
set of labels, one of its centres determines a local filling operator.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Choose a controlled approximation through degree D with at most q + 1
labels near each point. The two bounds are kept separate for use in higher degrees. -/
theorem choose_scheme [Nonempty X] (lc : LocallyContractibleSpace X)
    (f : C(X, X)) {q D : ℕ} (hD : CoveringDimLe X q) (hle : q ≤ D)
    {ε : ℝ} (he : 0 < ε) :
    ∃ (m : ℕ) (P : Scheme X m) (r : ℕ → ℝ) (δ : ℝ),
      0 < δ ∧ r D + δ ≤ ε ∧ Control P f D r δ ∧
        (∀ x, (P.label '' ball x δ).ncard ≤ q + 1) ∧
        (∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0) := by
  classical
  obtain ⟨r, hr, hm, htop, hb⟩ := scales lc D (half_pos he)
  obtain ⟨m, c, a, d, hd, ha⟩ := label_cover f hD (half_pos (hr 0))
  let δ := min d (ε / 2)
  have hδ (x : X) : ball x δ ⊆ ball x d := ball_subset_ball (min_le_left _ _)
  let u (A : Finset (Fin m)) := if h : A.Nonempty then c h.choose else Classical.arbitrary X
  have hex (n : ℕ) (A : Finset (Fin m)) :
      ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), n < D → ∀ z,
        Supported (ball (u A) (2 * r n)) z → Cycle z →
          bd X n (L z) = z ∧ Supported (ball (u A) (r (n + 1) / 2)) (L z) := by
    by_cases hn : n < D
    · obtain ⟨h, hh⟩ := hb n hn (u A)
      obtain ⟨L, hL⟩ := local_fill h hh n
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨0, fun h ↦ (hn h).elim⟩
  choose L hL using hex
  have ho (x : X) : (a '' ball x δ).ncard ≤ q + 1 :=
    (ncard_le_ncard (image_mono (hδ x))).trans (ha x).1
  refine ⟨m, ⟨a, u, L⟩, r, δ, lt_min hd (half_pos he),
    by linarith [show δ ≤ ε / 2 from min_le_right _ _],
    ⟨hr, hm, fun x ↦ (ho x).trans (Nat.add_le_add_right hle 1), ?_,
      fun n hn A ↦ hL n A hn⟩, ho, ?_⟩
  · intro x A hA hs
    change dist (u A) (f x) < r 0 / 2
    dsimp only [u]
    rw [dite_eq_left hA]
    obtain ⟨z, hz, heq⟩ := hs hA.choose_spec
    rw [← heq]
    exact (ha x).2 z (hδ x hz)
  · intro x z hz
    have h₁ := (ha x).2 z (hδ x hz)
    have h₂ := (ha z).2 z (mem_ball_self hd)
    linarith [dist_triangle_left (f z) (f x) (c (a z))]

end TopologyByExample.Lefschetz

end
end _Consolidated_015

-- Source: Lefschetz/Comparison.lean
section _Consolidated_016

/-!
# Comparing a labelled approximation with the induced singular map

On a small simplex, subtract the homotopy already constructed on its
boundary from the difference of the two images. The resulting cycle
lies in the ball used for the next filling and so bounds there. This
constructs a comparison on cycles degree by degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Metric Convexity

namespace TopologyByExample.Lefschetz

private theorem supported_sub {X : Type*} [TopologicalSpace X] {U : Set X} {n : ℕ}
    {a b : Ch X n} (ha : Supported U a) (hb : Supported U b) : Supported U (a - b) := by
  intro s hs
  by_cases h : s ∈ a.support
  · exact ha s h
  apply hb
  rw [Finsupp.mem_support_iff, Finsupp.sub_apply, Finsupp.notMem_support_iff.mp h] at hs
  simpa only [Finsupp.mem_support_iff, ne_eq, zero_sub, neg_eq_zero] using hs

namespace Control

variable {X : Type*} [MetricSpace X] {m D : ℕ} {P : Scheme X m}
  {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (h : Control P f D r δ)

private def difference (P : Scheme X m) (f : C(X, X)) (n : ℕ) : Ch X n →ₗ[ℚ] Ch X n :=
  P.approx n - concreteMapChain ℚ f n

include h

private theorem difference_supported
    (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    {n : ℕ} (hn : n ≤ D) (s : Simplex X n) (x : X) (hs : range s ⊆ ball x δ) :
    Supported (ball (f x) (r n)) (difference P f n (vec s)) := by
  refine supported_sub (h.supported n hn s x hs) ?_
  intro t ht z hz
  have he : t = f.comp s := by simpa only [vec, concreteMapChain_single, ne_eq, one_ne_zero,
      not_false_eq_true, Finsupp.support_single, Finset.mem_singleton] using ht
  subst t
  obtain ⟨u, rfl⟩ := hz
  exact lt_of_lt_of_le (hf x _ (hs ⟨u, rfl⟩)) (h.mono (Nat.zero_le n))

private theorem fill_columns {n : ℕ} (hn : n < D) (L : Ch X n →ₗ[ℚ] Ch X n)
    (hl : ∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
      Supported (ball (f x) (r n)) (L (vec s)) ∧ Cycle (L (vec s))) :
    ∃ J : Ch X n →ₗ[ℚ] Ch X (n + 1),
      (∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
        Supported (ball (f x) (r (n + 1))) (J (vec s))) ∧
      ∀ c : Ch X n, (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) → bd X n (J c) = L c := by
  let J : Ch X n →ₗ[ℚ] Ch X (n + 1) :=
    Finsupp.linearCombination ℚ fun s ↦ P.fill n (labels P.label s) (L (vec s))
  have hJ (s : Simplex X n) (x : X) (hs : range s ⊆ ball x δ) :
      Supported (ball (f x) (r (n + 1))) (J (vec s)) ∧ bd X n (J (vec s)) = L (vec s) := by
    let A := labels P.label s
    have hA : ↑A ⊆ P.label '' ball x δ := by
      intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact ⟨s (.single j), hs ⟨_, rfl⟩, rfl⟩
    have hc := h.close x A (labels_nonempty _ _) hA
    obtain ⟨hu, hv⟩ := hl s x hs
    have hb : ball (f x) (r n) ⊆ ball (P.center A) (2 * r n) := by
      intro y hy
      rw [mem_ball] at hy ⊢
      linarith [dist_triangle_right y (P.center A) (f x), h.mono (Nat.zero_le n), h.pos 0]
    obtain ⟨he, ht⟩ := h.fills n hn A _ (hu.mono hb) hv
    have hvec : J (vec s) = P.fill n A (L (vec s)) := by
      rw [show J = _ from rfl, vec, Finsupp.linearCombination_single, one_smul]
      rfl
    rw [hvec]
    refine ⟨ht.mono ?_, he⟩
    intro y hy
    rw [mem_ball] at hy ⊢
    linarith [dist_triangle y (P.center A) (f x), h.mono (Nat.zero_le (n + 1))]
  refine ⟨J, fun s x hs ↦ (hJ s x hs).1, fun c hs ↦ ?_⟩
  apply eq_on_support ((bd X n).comp J) L
  intro s hmem
  obtain ⟨x, hx⟩ := hs s hmem
  exact (hJ s x hx).2

private theorem compare_columns (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    (n : ℕ) (hn : n < D) :
    ∃ J : Ch X n →ₗ[ℚ] Ch X (n + 1),
      (∀ (s : Simplex X n) (x : X), range s ⊆ ball x δ →
        Supported (ball (f x) (r (n + 1))) (J (vec s))) ∧
      ∀ c : Ch X n, ClosedChain c → (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) →
        bd X n (J c) = difference P f n c := by
  induction n with
  | zero =>
    have hc (s : Simplex X 0) (x : X) (hs : range s ⊆ ball x δ) :
        Supported (ball (f x) (r 0)) (difference P f 0 (vec s)) ∧
        Cycle (difference P f 0 (vec s)) := by
      refine ⟨h.difference_supported hf hn.le s x hs, ?_⟩
      rw [Cycle, difference, LinearMap.sub_apply, map_sub, P.approx_aug, vec,
        concreteMapChain_single, aug_single, aug_single, sub_self]
    obtain ⟨J, hu, hv⟩ := h.fill_columns hn _ hc
    exact ⟨J, hu, fun c _ ↦ hv c⟩
  | succ n ih =>
    obtain ⟨J, hu, hv⟩ := ih (Nat.lt_of_succ_lt hn)
    let L := difference P f (n + 1) - J.comp (bd X n)
    have hl (s : Simplex X (n + 1)) (x : X) (hs : range s ⊆ ball x δ) :
        Supported (ball (f x) (r (n + 1))) (L (vec s)) ∧ Cycle (L (vec s)) := by
      have hfaces (t) (ht : t ∈ (bd X n (vec s)).support) : range t ⊆ ball x δ := by
        obtain ⟨i, rfl⟩ := face_support ht
        exact fun _ ⟨u, hz⟩ ↦ hs ⟨stdFaceMap i u, hz⟩
      constructor
      · refine supported_sub (h.difference_supported hf hn.le s x hs) ?_
        intro u hmem
        obtain ⟨t, ht, htu⟩ := mem_image_support J (c := bd X n (vec s)) hmem
        exact hu t x (hfaces t ht) u htu
      · have hc : ClosedChain (bd X n (vec s)) := by
          cases n with
          | zero => trivial
          | succ n => exact bd_bd _
        have hbd := hv _ hc (fun t ht ↦ ⟨x, hfaces t ht⟩)
        have he := h.chain n s ⟨x, hs⟩
        rw [truncate, ite_eq_left hn.le, truncate, ite_eq_left (Nat.le_of_succ_le hn.le)] at he
        have hm := LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f n) (vec s)
        rw [Cycle, show L = difference P f (n + 1) - J.comp (bd X n) from rfl,
          LinearMap.sub_apply, LinearMap.comp_apply, map_sub, hbd]
        change bd X n (P.approx (n + 1) (vec s) - concreteMapChain ℚ f (n + 1) (vec s)) -
          (P.approx n (bd X n (vec s)) - concreteMapChain ℚ f n (bd X n (vec s))) = 0
        rw [map_sub, he]
        exact sub_eq_zero.mpr (congrArg (P.approx n (bd X n (vec s)) - ·) hm)
    obtain ⟨K, hk, he⟩ := h.fill_columns hn L hl
    refine ⟨K, hk, fun c hc hs ↦ ?_⟩
    rw [he c hs, show L = difference P f (n + 1) - J.comp (bd X n) from rfl,
      LinearMap.sub_apply, LinearMap.comp_apply, show bd X n c = 0 from hc, map_zero, sub_zero]

/-- On small cycles the approximation and pushforward by the original map
differ by a boundary. -/
theorem comparison (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0)
    (n : ℕ) (hn : n < D) (c : Ch X n) (hc : ClosedChain c)
    (hs : ∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) :
    ∃ w : Ch X (n + 1), bd X n w = P.approx n c - concreteMapChain ℚ f n c := by
  obtain ⟨J, _, he⟩ := h.compare_columns hf n hn
  exact ⟨J c, he c hc hs⟩

end Control

end TopologyByExample.Lefschetz

end
end _Consolidated_016

-- Source: Lefschetz/Classes.lean
section _Consolidated_017

/-!
# The homology action of a finite approximation

Subdivision replaces a representative by a homologous cycle. Once each
simplex is small enough for comparison, the approximation of this cycle
represents the image of the original class under the continuous map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Metric

namespace TopologyByExample.Lefschetz

section Subdivision

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

/-- Subdivision preserves cycles. -/
theorem ClosedChain.subdivide {c : Ch X n} (hc : ClosedChain c) (k : ℕ) :
    ClosedChain (((sdSingular ℚ X n) ^ k) c) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n c = 0 at hc
    change bd X n (((sdSingular ℚ X (n + 1)) ^ k) c) = 0
    have h := LinearMap.congr_fun (concreteBoundary_comp_sdSingular_pow ℚ X n k) c
    refine h.trans ?_
    change ((sdSingular ℚ X n) ^ k) (bd X n c) = 0
    rw [hc, map_zero]

/-- Subdivision preserves the class of a cycle. -/
theorem Retraction.proj_subdivide (A : Retraction X) {c : Ch X n} (hc : ClosedChain c)
    (k : ℕ) : A.proj n (((sdSingular ℚ X n) ^ k) c) = A.proj n c := by
  cases n with
  | zero =>
    rw [sdSingular_zero, ← Module.End.one_eq_id, one_pow, Module.End.one_eq_id,
      LinearMap.id_apply]
  | succ n =>
    change bd X n c = 0 at hc
    have h := LinearMap.congr_fun (homotopySingularIter_identity ℚ X n k) c
    change bd X (n + 1) (homotopySingularIter ℚ X (n + 1) k c) +
      homotopySingularIter ℚ X n k (bd X n c) = c - ((sdSingular ℚ X (n + 1)) ^ k) c at h
    rw [hc, map_zero, add_zero] at h
    symm
    rw [← sub_eq_zero, ← map_sub, ← h, A.proj_bd]

end Subdivision

/-- The approximation on sufficiently subdivided representatives induces the original
continuous map on homology in each degree below the control bound. -/
theorem Retraction.approx_class {X : Type*} [MetricSpace X] {m D : ℕ} {P : Scheme X m}
    {f : C(X, X)} {r : ℕ → ℝ} {δ : ℝ} (A : Retraction X) (h : Control P f D r δ)
    (hf : ∀ x z, z ∈ ball x δ → dist (f z) (f x) < r 0) (n : ℕ) (hn : n < D)
    (k : ℕ) (z : SingularHomology ℚ X n)
    (hs : ∀ s ∈ (((sdSingular ℚ X n) ^ k) (A.rep n z)).support, ∃ x, range s ⊆ ball x δ) :
    A.proj n (P.approx n (((sdSingular ℚ X n) ^ k) (A.rep n z))) =
      singularHomologyMap ℚ f n z := by
  have hc := (A.closed_rep n z).subdivide k
  obtain ⟨w, hw⟩ := h.comparison hf n hn _ hc hs
  have he := A.proj_bd n w
  rw [hw, map_sub, sub_eq_zero, A.naturality f n _ hc,
    A.proj_subdivide (A.closed_rep n z), A.proj_rep] at he
  exact he

end TopologyByExample.Lefschetz

end
end _Consolidated_017
