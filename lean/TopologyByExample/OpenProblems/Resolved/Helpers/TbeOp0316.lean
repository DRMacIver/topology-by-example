/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242Part02
public import TopologyByExample.Theorems.Consolidated.TbeOp0316
import all TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import all TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer013
import Mathlib.Topology.UniformSpace.OfCompactT2
import Mathlib.Topology.UniformSpace.Pi

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316`

Consolidated from 12 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0316/Comparisons/Cozero.lean
section _Consolidated_001

/-!
# Covering dimension and the Stone–Čech compactification of a normal space

Extend a finite cover using a shrinking and Urysohn functions. The extended sets cover
the compactification and each trace lies in the corresponding original member. Density
bounds the multiplicity of the extended cover by that of the original cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

private theorem extend_cover {k : ℕ} (U : Fin k → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) :
    ∃ V : Fin k → Set (StoneCech X), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      (∀ i, stoneCechUnit ⁻¹' V i ⊆ U i) := by
  obtain ⟨W, hw, _, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ => toFinite _) hc
  choose f hf₀ hf₁ hf using fun i => exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl isClosed_closure (disjoint_compl_left_iff_subset.mpr (hs i))
  let g (i : Fin k) (x : X) : unitInterval := ⟨f i x, hf i x⟩
  have hg (i : Fin k) : Continuous (g i) := (f i).continuous.subtype_mk _
  let p (i : Fin k) (z : StoneCech X) : ℝ := (stoneCechExtend (hg i) z).val
  have hp (i : Fin k) : Continuous (p i) :=
    continuous_subtypeVal.comp (continuous_stoneCechExtend (hg i))
  have htrace (i : Fin k) (x : X) : p i (stoneCechUnit x) = f i x := by
    simp only [stoneCechExtend_stoneCechUnit, p, g]
  refine ⟨fun i => {z | p i z ≠ 0}, fun i => isOpen_ne_fun (hp i) continuous_const, ?_, ?_⟩
  · have hclosed : IsClosed (⋃ i, {z | p i z = 1}) :=
      isClosed_iUnion_of_finite fun i => isClosed_eq (hp i) continuous_const
    refine eq_univ_of_forall fun z => ?_
    have hz : z ∈ ⋃ i, {z | p i z = 1} := by
      refine denseRange_stoneCechUnit.induction_on z hclosed fun x => ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, (htrace i x).trans (hf₁ i (subset_closure hi))⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i, (show p i z = 1 from hi).trans_ne one_ne_zero⟩
  · intro i x hx
    by_contra h
    exact hx ((htrace i x).trans (hf₀ i h))

/-- For a normal space the finite open cover dimension is unchanged by
taking the Stone–Čech compactification. -/
public theorem cozero_iff {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} :
    CozeroCoveringDimLe n X ↔ CoveringDimLe n X := by
  constructor
  · intro h k U ho hc
    obtain ⟨V, hv, hcv, hs⟩ := extend_cover U ho hc
    obtain ⟨m, P, hp, hcp, horder⟩ := h k V hv hcv
    refine ⟨m, fun j => stoneCechUnit ⁻¹' P j, fun j => ?_, ?_, fun x => horder (stoneCechUnit x)⟩
    · obtain ⟨i, hi⟩ := (hp j).2
      exact ⟨(hp j).1.preimage continuous_stoneCechUnit, i, (preimage_mono hi).trans (hs i)⟩
    · rw [← preimage_iUnion, hcp, preimage_univ]
  · intro h k U ho hc
    obtain ⟨W, hw, hwo, hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ => toFinite _) hc
    obtain ⟨m, P, hp, hcp, horder⟩ := h k (fun i => stoneCechUnit ⁻¹' W i)
      (fun i => (hwo i).preimage continuous_stoneCechUnit) (by rw [← preimage_iUnion, hw,
        preimage_univ])
    obtain ⟨V, hv, hcv, hsub⟩ := extend_cover P (fun i => (hp i).1) hcp
    refine ⟨m, V, fun j => ⟨hv j, ?_⟩, hcv, fun z => ?_⟩
    · obtain ⟨i, hi⟩ := (hp j).2
      refine ⟨i, (Dense.open_subset_closure_inter denseRange_stoneCechUnit (hv j)).trans
        ((closure_mono ?_).trans (hs i))⟩
      rintro _ ⟨hx, x, rfl⟩
      exact hi (hsub j hx)
    · let S := {i | z ∈ V i}
      obtain ⟨x, hx⟩ := denseRange_stoneCechUnit.exists_mem_open
        (isOpen_iInter_of_finite fun i : S => hv i.val)
        ⟨z, mem_iInter.mpr fun i => i.property⟩
      refine (ncard_le_ncard (s := S) (t := {i | x ∈ P i}) ?_).trans (horder x)
      exact fun i hi => hsub i (mem_iInter.mp hx ⟨i, hi⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end _Consolidated_001

-- Source: TbeOp0316/Continuum.lean
section _Consolidated_002


/-!
# A dimension bound for products of continua

We prove the dimension lemma of Banakh and Zdomskyy, *Closed locally path-connected
subspaces of finite-dimensional groups are locally compact*, Lemma 2.1. Each continuum
can be traversed by a function of arbitrarily small local oscillation. Composing an
open cover with the product of such functions and taking interiors gives a cover of
the cube to which the face argument of TBE-OP-0692 applies.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Filter Topology Set Uniformity

/-- Join two points by a step function whose local oscillations lie in the given entourage. -/
private theorem traverse {X : Type} [UniformSpace X] [ConnectedSpace X]
    (E : Set (X × X)) (hE : E ∈ 𝓤 X) (a b : X) :
    ∃ p : unitInterval → X, p 0 = a ∧ p 1 = b ∧
      ∀ t, ∀ᶠ u in 𝓝 t, (p t, p u) ∈ E := by
  let P (x y : X) := ∃ p : unitInterval → X, p 0 = x ∧ p 1 = y ∧
    ∀ t, ∀ᶠ u in 𝓝 t, (p t, p u) ∈ E
  have near {x y : X} (h : (x, y) ∈ E) (h' : (y, x) ∈ E) : P x y := by
    refine ⟨fun t ↦ if t = 0 then x else y, ite_eq_left rfl, ite_eq_right one_ne_zero,
      fun t ↦ Eventually.of_forall fun u ↦ ?_⟩
    dsimp only
    split <;> split <;> first | assumption | exact refl_mem_uniformity hE
  refine PreconnectedSpace.induction₂' P ?_ ⟨?_⟩ a b
  · intro x
    rw [nhds_eq_comap_uniformity]
    exact mem_comap.mpr ⟨E ∩ Prod.swap ⁻¹' E, inter_mem hE (symm_le_uniformity hE),
      fun y hy ↦ ⟨near hy.1 hy.2, near hy.2 hy.1⟩⟩
  rintro x y z ⟨p, hp, hp', hpE⟩ ⟨q, hq, hq', hqE⟩
  let l (t : unitInterval) := projIcc (0 : ℝ) 1 zero_le_one (2 * t.val)
  let r (t : unitInterval) := projIcc (0 : ℝ) 1 zero_le_one (2 * t.val - 1)
  have hl : Continuous l := continuous_projIcc.comp (continuous_const.mul continuous_subtypeVal)
  have hr : Continuous r :=
    continuous_projIcc.comp ((continuous_const.mul continuous_subtypeVal).sub continuous_const)
  let g (t : unitInterval) := if 2 * t.val < 1 then p (l t) else q (r t)
  refine ⟨g, ?_, ?_, fun t ↦ ?_⟩
  · have h₀ : l 0 = 0 := by
      exact projIcc_of_le_left _ (by simp)
    simpa [g, h₀] using hp
  · have h₁ : r 1 = 1 := by
      exact projIcc_of_right_le _ (by norm_num)
    simpa [g, h₁] using hq'
  have hc : Continuous fun u : unitInterval ↦ 2 * u.val :=
    continuous_const.mul continuous_subtypeVal
  have hl' := (hl.tendsto t).eventually (hpE (l t))
  have hr' := (hr.tendsto t).eventually (hqE (r t))
  rcases lt_trichotomy (2 * t.val) 1 with h | h | h
  · filter_upwards [hl', (hc.tendsto t).eventually (gt_mem_nhds h)] with u hu hu'
    simpa only [g, ite_eq_left h, ite_eq_left (show 2 * u.val < 1 from hu')] using hu
  · have eq : p (l t) = q (r t) := by
      have h₁ : l t = 1 := projIcc_of_right_le _ h.ge
      have h₀ : r t = 0 := projIcc_of_le_left _ (by linarith)
      rw [h₁, h₀, hp', hq]
    filter_upwards [hl', hr'] with u hu hv
    simp only [g, ite_eq_right h.not_lt]
    rw [eq] at hu
    split <;> assumption
  · filter_upwards [hr', (hc.tendsto t).eventually (lt_mem_nhds h)] with u hu hu'
    have huv : 1 < 2 * u.val := hu'
    simpa only [g, ite_eq_right h.not_gt, ite_eq_right huv.not_gt] using hu

/-- Sample an open cover with the local oscillation small enough for the
interiors of the inverse images still to cover. -/
private theorem sample {d : ℕ} {X : Fin d → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)] (a b : ∀ i, X i)
    (V : Fin (d + 1) → Set (∀ i, X i)) (ho : ∀ i, IsOpen (V i))
    (hc : ∀ x, ∃ i, x ∈ V i) :
    ∃ p : ∀ i, unitInterval → X i, (∀ i, p i 0 = a i) ∧ (∀ i, p i 1 = b i) ∧
      ∀ x : Fin d → unitInterval, ∃ j,
        x ∈ interior ((fun y i ↦ p i (y i)) ⁻¹' V j) := by
  let _ : ∀ i, UniformSpace (X i) := fun _ ↦ uniformSpaceOfCompactR1
  obtain ⟨E, hE, he⟩ := lebesgue_number_lemma isCompact_univ ho
    (fun x _ ↦ mem_iUnion.mpr (hc x))
  rw [Pi.uniformity, mem_iInf_of_finite] at hE
  obtain ⟨t, ht, rfl⟩ := hE
  choose W hw hs using fun i ↦ mem_comap.mp (ht i)
  choose p hp hq h using
    fun i ↦ traverse (Prod.swap ⁻¹' W i) (symm_le_uniformity (hw i)) (a i) (b i)
  refine ⟨p, hp, hq, fun x ↦ ?_⟩
  obtain ⟨j, hj⟩ := he (fun i ↦ p i (x i)) (mem_univ _)
  refine ⟨j, mem_interior_iff_mem_nhds.mpr ?_⟩
  have he' : ∀ᶠ y in 𝓝 x, ∀ i, (p i (y i), p i (x i)) ∈ W i :=
    eventually_all.mpr fun i ↦ ((continuous_apply i).tendsto x).eventually (h i (x i))
  filter_upwards [he'] with y hy
  exact hj (mem_iInter.mpr fun i ↦ hs i (hy i))

/-- A continuous image separating all pairs of marked faces of a product of
continua has covering dimension at least the number of factors. -/
public theorem no_product {n : ℕ} {G : Type} [TopologicalSpace G] [T2Space G]
    (hG : CoveringDimLe n G) {X : Fin (n + 1) → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)]
    (a b : ∀ i, X i) (F : (∀ i, X i) → G) (hf : Continuous F)
    (hsep : ∀ (i : Fin (n + 1)) (x y : ∀ j, X j), x i = a i → y i = b i → F x ≠ F y) :
    False := by
  classical
  let d := n + 1
  let face (i : Fin d) (t : X i) := F '' {x | x i = t}
  have hface (i t) : IsClosed (face i t) :=
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  have hdis (i) : Disjoint (face i (a i)) (face i (b i)) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hsep i x y hx hy he.symm
  let U (j : Fin (d + 1)) :=
    (⋂ i : {i : Fin d // i.val = j.val}, (face i.val (a i.val))ᶜ) ∩
    (⋂ i : {i : Fin d // i.val < j.val}, (face i.val (b i.val))ᶜ)
  have ho (j : Fin (d + 1)) : IsOpen (U j) :=
    (isOpen_iInter_of_finite fun i : {i : Fin d // i.val = j.val} ↦
      (hface i.val (a i.val)).isOpen_compl).inter
      (isOpen_iInter_of_finite fun i : {i : Fin d // i.val < j.val} ↦
        (hface i.val (b i.val)).isOpen_compl)
  have hcov : (⋃ j, U j) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter fun i : Fin d ↦ x ∈ face i (b i)
    by_cases hs : S.Nonempty
    · let j := S.min' hs
      have hx : x ∈ face j (b j) := (Finset.mem_filter.mp (S.min'_mem hs)).2
      refine ⟨j.castSucc, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · rw [show i.val = j from Fin.ext i.property]
        exact fun h ↦ disjoint_left.mp (hdis j) h hx
      · intro hi
        exact (not_le.mpr (show i.val < j from i.property))
          (S.min'_le i.val (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩))
    · refine ⟨Fin.last d, mem_iInter.mpr fun i ↦ ?_, mem_iInter.mpr fun i ↦ ?_⟩
      · exact False.elim (i.val.isLt.ne i.property)
      · exact fun h ↦ hs ⟨i.val, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩⟩
  obtain ⟨V, hVo, hVU, hVc, hV⟩ := TbeOp0692.small_cover hG U ho hcov
  obtain ⟨p, hp, hq, hv⟩ := sample a b (fun j ↦ F ⁻¹' V j)
    (fun j ↦ (hVo j).preimage hf) (fun x ↦ hVc (F x))
  let g (x : Fin d → unitInterval) (i : Fin d) := p i (x i)
  obtain ⟨x, hx⟩ := TbeOp0692.meet (d := d) (fun j ↦ interior (g ⁻¹' F ⁻¹' V j))
    (fun _ ↦ isOpen_interior) hv
    (fun i x hx h ↦ mem_iInter.mp (hVU _ (show x ∈ g ⁻¹' F ⁻¹' V _ from interior_subset h)).1
      ⟨i, rfl⟩ ⟨g x, by change p i (x i) = a i; rw [hx, hp], rfl⟩)
    (fun i x hx j hj h ↦ mem_iInter.mp (hVU _ (show x ∈ g ⁻¹' F ⁻¹' V _ from interior_subset h)).2
      ⟨i, hj⟩ ⟨g x, by change p i (x i) = b i; rw [hx, hq], rfl⟩)
  exact hV (F (g x)) fun i ↦ (show x ∈ g ⁻¹' F ⁻¹' V i from interior_subset (hx i))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_002

-- Source: TbeOp0316/Enrich.lean
section _Consolidated_003

/-!
# Closed maps to their ranges with compact fibers

Adding continuous coordinates preserves these two properties for maps into Hausdorff
spaces. They are also preserved under restriction to a closed subspace and a change
of codomain to any subspace containing the restricted image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology Function

private theorem range_fiber {X Y : Type} (p : X → Y) (y : range p) :
    rangeFactorization p ⁻¹' {y} = p ⁻¹' {y.val} := by
  ext x
  exact Subtype.ext_iff

/-- A continuous map into a Hausdorff space that refines a perfect map onto its
range is itself perfect onto its range. -/
theorem enrich {X Y M : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace M] [T2Space M] (π : X → Y) (hπ : Continuous π)
    (hc : IsClosedMap (rangeFactorization π)) (hk : ∀ y, IsCompact (π ⁻¹' {y}))
    (f : X → M) (hf : Continuous f) (q : M → Y) (hq : Continuous q)
    (he : ∀ x, q (f x) = π x) :
    IsClosedMap (rangeFactorization f) ∧ ∀ m, IsCompact (f ⁻¹' {m}) := by
  have hqπ (z : range f) : q z.val ∈ range π := by
    obtain ⟨x, hx⟩ := z.property
    exact ⟨x, by rw [← hx, he]⟩
  let Q : range f → range π := fun z ↦ ⟨q z.val, hqπ z⟩
  have hQ : Continuous Q := (hq.comp continuous_subtypeVal).subtype_mk _
  have eq : Q ∘ rangeFactorization f = rangeFactorization π :=
    funext fun x ↦ Subtype.ext (he x)
  have hcomp : IsProperMap (Q ∘ rangeFactorization f) := by
    rw [eq]
    exact isProperMap_iff_isClosedMap_and_compact_fibers.mpr
      ⟨hπ.rangeFactorization, hc, fun y ↦ by rw [range_fiber]; exact hk y.val⟩
  have h := isProperMap_of_comp_of_t2 hf.rangeFactorization hQ hcomp
  refine ⟨h.isClosedMap, fun m ↦ ?_⟩
  by_cases hm : m ∈ range f
  · rw [← range_fiber f ⟨m, hm⟩]
    exact h.isCompact_preimage isCompact_singleton
  · have he : f ⁻¹' {m} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hm ⟨x, hx⟩
    rw [he]
    exact isCompact_empty

/-- Restricting a closed map onto its range with compact fibers to a closed
subspace preserves both properties. -/
theorem perfect_restrict {X M : Type} [TopologicalSpace X] [TopologicalSpace M]
    (f : X → M) (hc : IsClosedMap (rangeFactorization f))
    (hk : ∀ m, IsCompact (f ⁻¹' {m})) (F : Set X) (hF : IsClosed F)
    (T : Set M) (hT : MapsTo f F T) :
    IsClosedMap (rangeFactorization (MapsTo.restrict f F T hT)) ∧
      ∀ m, IsCompact ((MapsTo.restrict f F T hT) ⁻¹' {m}) := by
  let g := MapsTo.restrict f F T hT
  have hg (y : range g) : y.val.val ∈ range f := by
    obtain ⟨x, hx⟩ := y.property
    exact ⟨x.val, congrArg Subtype.val hx⟩
  let i : range g → range f := fun y ↦ ⟨y.val.val, hg y⟩
  have hi : Continuous i := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  constructor
  · intro C hC
    have he : rangeFactorization g '' C =
        i ⁻¹' (rangeFactorization f '' (Subtype.val '' C)) := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.val, ⟨x, hx, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨x, hx, rfl⟩, he⟩
        exact ⟨x, hx, Subtype.ext (Subtype.ext (congrArg (Subtype.val : range f → M) he))⟩
    change IsClosed (rangeFactorization g '' C)
    rw [he]
    exact (hc _ (hF.isClosedEmbedding_subtypeVal.isClosedMap C hC)).preimage hi
  · intro m
    have he : g ⁻¹' {m} = (Subtype.val : F → X) ⁻¹' (f ⁻¹' {m.val}) := by
      ext x
      exact Subtype.ext_iff
    change IsCompact (g ⁻¹' {m})
    rw [he]
    exact hF.isClosedEmbedding_subtypeVal.isCompact_preimage (hk m.val)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_003

-- Source: TbeOp0316/Comparisons.lean
section _Consolidated_004


/-!
# Comparing small inductive dimension with covering dimension

In a regular Lindelöf space, refine an open cover by countably many neighborhoods with
low-dimensional frontiers. Removing the closures of all earlier neighborhoods gives a
disjoint open family. The uncovered set lies in the union of the frontiers, so the
countable closed sum theorem bounds its dimension. A refinement near this remainder,
joined to the disjoint family, has the required multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology TopologicalSpace

open TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X] {k n : ℕ}

private theorem remainder [LindelofSpace X] [Nonempty X] (U : Fin k → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (P : Set X → Prop)
    (hb : ∀ (x : X) (O : Set X), IsOpen O → x ∈ O →
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ O ∧ P (frontier V)) :
    ∃ (D : Fin k → Set X) (B : ℕ → Set X),
      (∀ i, IsOpen (D i) ∧ D i ⊆ U i) ∧
      (∀ x, {i | x ∈ D i}.ncard ≤ 1) ∧
      (⋃ i, D i)ᶜ ⊆ ⋃ j, B j ∧ ∀ j, IsClosed (B j) ∧ P (B j) := by
  classical
  choose a ha using fun x : X => mem_iUnion.mp (show x ∈ ⋃ i, U i from hc ▸ mem_univ x)
  choose V hV hxV hsV hPV using fun x => hb x (U (a x)) (ho (a x)) (ha x)
  obtain ⟨s, hs, hsub⟩ := isLindelof_univ.elim_countable_subcover V hV
    (fun x _ => mem_iUnion.mpr ⟨x, hxV x⟩)
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨y₀, hy₀, _⟩ := mem_iUnion₂.mp (hsub (mem_univ x₀))
  obtain ⟨e, he⟩ := hs.exists_eq_range ⟨y₀, hy₀⟩
  let W j := V (e j)
  have hW (j : ℕ) : IsOpen (W j) := hV _
  have hcover (x : X) : ∃ j, x ∈ W j := by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hsub (mem_univ x))
    obtain ⟨j, rfl⟩ := show y ∈ range e from he ▸ hy
    exact ⟨j, hxy⟩
  let R (j : ℕ) := W j \ ⋃ l ∈ Iio j, closure (W l)
  let D (i : Fin k) := ⋃ j, ⋃ (_ : a (e j) = i), R j
  refine ⟨D, fun j => frontier (W j), fun i => ⟨?_, ?_⟩, fun x => ?_, ?_,
    fun j => ⟨isClosed_frontier, hPV _⟩⟩
  · exact isOpen_iUnion fun j => isOpen_iUnion fun _ =>
      (hW j).sdiff ((finite_Iio j).isClosed_biUnion fun _ _ => isClosed_closure)
  · intro x hx
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hx
    exact hsV _ hj.1
  · refine ncard_le_one_iff_subsingleton.mpr ?_
    intro i hi t ht
    obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.mp hi
    obtain ⟨l, rfl, hl⟩ := mem_iUnion₂.mp ht
    rcases lt_trichotomy j l with h | h | h
    · exact (hl.2 (mem_iUnion₂.mpr ⟨j, h, subset_closure hj.1⟩)).elim
    · rw [h]
    · exact (hj.2 (mem_iUnion₂.mpr ⟨l, h, subset_closure hl.1⟩)).elim
  · intro x hx
    let j := Nat.find (hcover x)
    have hj : x ∈ W j := Nat.find_spec (hcover x)
    have hmiss : x ∈ ⋃ l ∈ Iio j, closure (W l) := by
      by_contra h
      exact hx (mem_iUnion.mpr ⟨a (e j), mem_iUnion₂.mpr ⟨j, rfl, hj, h⟩⟩)
    obtain ⟨l, hl, hcl⟩ := mem_iUnion₂.mp hmiss
    refine mem_iUnion.mpr ⟨l, ?_⟩
    rw [(hW l).frontier_eq]
    exact ⟨hcl, Nat.find_min (hcover x) hl⟩

private theorem remainder_dim [NormalSpace X] (F : Set X) (hF : IsClosed F)
    (B : ℕ → Set X) (hs : F ⊆ ⋃ j, B j)
    (hb : ∀ j, IsClosed (B j) ∧ CoveringDimLe n (B j)) : CoveringDimLe n F := by
  have : NormalSpace F := hF.isClosedEmbedding_subtypeVal.normalSpace
  let K (j : ℕ) : Set F := Subtype.val ⁻¹' B j
  refine DimensionSum.coveringDimLe_of_closed_cover K
    (fun j => (hb j).1.preimage continuous_subtypeVal) ?_ (fun j => ?_)
  · refine eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hs x.property)
    exact mem_iUnion.mpr ⟨j, hj⟩
  · let E : Set (B j) := Subtype.val ⁻¹' F
    let e : E ≃ₜ K j :=
      { toFun := fun x => ⟨⟨x.val.val, x.property⟩, x.val.property⟩
        invFun := fun y => ⟨⟨y.val.val, y.property⟩, y.val.property⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    exact coveringDimLe_of_homeomorph e (coveringDimLe_subspace_of_isClosed
      (hb j).2 (hF.preimage continuous_subtypeVal))

private theorem add_remainder [NormalSpace X] (U D : Fin k → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hd : ∀ i, IsOpen (D i) ∧ D i ⊆ U i)
    (hd₁ : ∀ x, {i | x ∈ D i}.ncard ≤ 1)
    (hF : CoveringDimLe n ((⋃ i, D i)ᶜ : Set X)) :
    ∃ V : Fin k → Set X, (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = univ) ∧ ∀ x, {j | x ∈ V j}.ncard ≤ n + 1 + 1 := by
  let F := (⋃ i, D i)ᶜ
  have hcl : IsClosed F := (isOpen_iUnion fun i => (hd i).1).isClosed_compl
  obtain ⟨W, _, hw, hs, horder⟩ := DimensionSum.shrinkAlong U ho hc F hcl hF
  let C i := F ∩ closure (W i)
  have hbound (x : X) : {i | x ∈ C i}.ncard ≤ n + 1 := by
    by_cases hx : x ∈ F
    · exact (ncard_le_ncard (s := {i | x ∈ C i}) (t := {i | x ∈ closure (W i)})
        fun _ h => h.2).trans (horder x hx)
    · simp only [mem_inter_iff, hx, false_and, ofPred_false, ncard_empty, le_add_iff_nonneg_left,
        zero_le, C]
  obtain ⟨V, hv, hcv, hsub, hV⟩ := DimensionSum.expand C U
    (fun _ => hcl.inter isClosed_closure) (fun i => inter_subset_right.trans (hs i)) ho hbound
  refine ⟨fun i => V i ∪ D i, fun i => ⟨(hv i).union (hd i).1, i,
    union_subset (hsub i) (hd i).2⟩, eq_univ_of_forall fun x => ?_, fun x => ?_⟩
  · by_cases hx : x ∈ ⋃ i, D i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i, Or.inr hi⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, Or.inl (hcv i ⟨hx, subset_closure hi⟩)⟩
  · exact (ncard_union_le {i | x ∈ V i} {i | x ∈ D i}).trans (Nat.add_le_add (hV x) (hd₁ x))

/-- In a regular Lindelöf Hausdorff space a bound on the small inductive dimension
also bounds the covering dimension. -/
public theorem dim_of_small [T2Space X] [RegularSpace X] [LindelofSpace X] {n : ℕ}
    (h : SmallInductiveDimLe n X) : CoveringDimLe n X := by
  induction n generalizing X with
  | zero =>
    intro k U ho hc
    cases isEmpty_or_nonempty X with
    | inl hempty => exact ⟨k, U, fun i => ⟨ho i, i, Subset.rfl⟩, hc, hempty.elim⟩
    | inr hne =>
      obtain ⟨D, B, hd, hbound, hmiss, hb⟩ :=
        remainder U ho hc (fun s => s = ∅) (by simpa only [SmallInductiveDimLe] using h)
      have he : ⋃ i, B i = ∅ := iUnion_eq_empty.mpr fun i => (hb i).2
      refine ⟨k, D, fun i => ⟨(hd i).1, i, (hd i).2⟩, ?_, hbound⟩
      simpa only [he, union_empty] using compl_subset_iff_union.mp hmiss
  | succ n ih =>
    intro k U ho hc
    cases isEmpty_or_nonempty X with
    | inl hempty => exact ⟨k, U, fun i => ⟨ho i, i, Subset.rfl⟩, hc, hempty.elim⟩
    | inr hne =>
      obtain ⟨D, B, hd, hbound, hmiss, hb⟩ := remainder U ho hc
        (fun s => SmallInductiveDimLe n s) (by simpa only [SmallInductiveDimLe] using h)
      have hcl := (isOpen_iUnion fun i => (hd i).1).isClosed_compl
      have hdim := remainder_dim (n := n) _ hcl B hmiss fun j => by
        have : LindelofSpace (B j) := isLindelof_iff_lindelofSpace.mp (hb j).1.isLindelof
        exact ⟨(hb j).1, ih (hb j).2⟩
      exact ⟨k, add_remainder U D ho hc hd hbound hdim⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end _Consolidated_004

-- Source: TbeOp0316/Bounding.lean
section _Consolidated_005

/-!
# Bounding small continua by one compact set

We use the maximal product argument of Banakh and Zdomskyy, §3 of their paper on
finite-dimensional groups. The map on the product need only separate opposite faces.
Repeating the argument with second-countable factors gives a bound whose nonidentity
part is σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- No product of `n + 1` continua maps into the space separating all opposite marked faces. -/
def ExcludesProducts (n : ℕ) (G : Type) [TopologicalSpace G] : Prop :=
  ∀ {X : Fin (n + 1) → Type} [∀ i, TopologicalSpace (X i)] [∀ i, T2Space (X i)]
    [∀ i, CompactSpace (X i)] [∀ i, ConnectedSpace (X i)]
    (a b : ∀ i, X i) (F : (∀ i, X i) → G), Continuous F →
    (∀ (i : Fin (n + 1)) (x y : ∀ j, X j), x i = a i → y i = b i → F x ≠ F y) → False

/-- Restrict to the compact range so a bound on compact subsets suffices. -/
theorem excludesProducts_of_coveringDimLe {G : Type} [TopologicalSpace G] [T2Space G]
    {n : ℕ} (h : CoveringDimLe n G) : ExcludesProducts n G := by
  intro X _ _ _ _ a b F hf hsep
  have hr := TbeOp1242.coveringDimLe_subspace_of_isClosed h (isCompact_range hf).isClosed
  exact no_product hr a b _ hf.rangeFactorization fun i x y hx hy he ↦
    hsep i x y hx hy (congrArg Subtype.val he)

private structure Factor (small : Prop) where
  space : Type
  [top : TopologicalSpace space]
  [t2 : T2Space space]
  [compact : CompactSpace space]
  [connected : ConnectedSpace space]
  countable : small → SecondCountableTopology space

attribute [local instance] Factor.top Factor.t2 Factor.compact Factor.connected

private structure Box (small : Prop) (G : Type) [TopologicalSpace G] (r : ℕ) where
  X : Fin r → Factor small
  a : ∀ i, (X i).space
  b : ∀ i, (X i).space
  f : (∀ i, (X i).space) → G
  cont : Continuous f
  sep : ∀ (i : Fin r) (x y : ∀ j, (X j).space), x i = a i → y i = b i → f x ≠ f y

variable {small : Prop} {G : Type} [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [T2Space G] {r n : ℕ}

namespace Box

private abbrev domain (b : Box small G r) : Type := ∀ i : Fin r, (b.X i).space

private def diff (B : Box small G r) (p : B.domain × B.domain) : G := (B.f p.1)⁻¹ * B.f p.2

omit [T2Space G] in
private theorem diff_cont (B : Box small G r) : Continuous B.diff :=
  (B.cont.comp continuous_fst).inv.mul (B.cont.comp continuous_snd)

private theorem diff_small (B : Box small G r) (h : small) :
    IsSigmaCompact (range B.diff ∩ {1}ᶜ) := by
  let : ∀ i, SecondCountableTopology (B.X i).space := fun i ↦ (B.X i).countable h
  rw [inter_comm, ← image_preimage_eq_inter_range]
  apply IsSigmaCompact.image B.diff_cont
  let := (isClosed_singleton.isOpen_compl.preimage B.diff_cont
    (t := ({1} : Set G)ᶜ)).locallyCompactSpace
  exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance

private def face (B : Box small G r) (i : Fin r) : Set (B.domain × B.domain) :=
  {p | p.1 i = B.a i ∧ p.2 i = B.b i}

omit [Group G] [IsTopologicalGroup G] [T2Space G] in
private theorem face_compact (B : Box small G r) (i : Fin r) : IsCompact (B.face i) :=
  ((isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).inter
    (isClosed_eq ((continuous_apply i).comp continuous_snd) continuous_const)).isCompact

private theorem stable (B : Box small G r) :
    ∃ U ∈ 𝓝 (1 : G), ∀ (i : Fin r) (x y : B.domain), x i = B.a i → y i = B.b i →
      ∀ u ∈ U, ∀ v ∈ U, B.f x * u ≠ B.f y * v := by
  let A := ⋃ i, B.diff '' B.face i
  have hA : IsClosed A :=
    (isCompact_iUnion fun i ↦ (B.face_compact i).image B.diff_cont).isClosed
  have ho : (1 : G) ∈ Aᶜ := by
    rintro h
    obtain ⟨i, p, hp, he⟩ := mem_iUnion.mp h
    exact B.sep i p.1 p.2 hp.1 hp.2 (inv_mul_eq_one.mp he)
  have hm : {p : G × G | p.1 * p.2⁻¹ ∈ Aᶜ} ∈ 𝓝 ((1 : G), (1 : G)) :=
    (continuous_fst.mul continuous_snd.inv).continuousAt
      (hA.isOpen_compl.mem_nhds (by simpa using ho))
  obtain ⟨S, hs, T, ht, hst⟩ := mem_nhds_prod_iff.mp hm
  refine ⟨S ∩ T, inter_mem hs ht, fun i x y hx hy u hu v hv he ↦ ?_⟩
  apply hst (show (u,v) ∈ S ×ˢ T from ⟨hu.1, hv.2⟩)
  refine mem_iUnion.mpr ⟨i, (x,y), ⟨hx, hy⟩, ?_⟩
  change (B.f x)⁻¹ * B.f y = u * v⁻¹
  rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, he, mul_inv_cancel_right]

omit [T2Space G] in
private theorem extend (B : Box small G r) (C : Factor small) (a b : C.space) (u : C.space → G)
    (hu : Continuous u) (h0 : u a = 1) (h1 : u b ∉ range B.diff)
    (old : ∀ (i : Fin r) (x y : B.domain), x i = B.a i → y i = B.b i →
      ∀ s t, B.f x * u s ≠ B.f y * u t) :
    Nonempty (Box small G (r + 1)) := by
  let Y : Fin (r + 1) → Factor small := Fin.cons C B.X
  let tail (p : ∀ i, (Y i).space) : B.domain := fun i ↦ p i.succ
  have ht : Continuous tail := continuous_pi fun i ↦ continuous_apply i.succ
  let f (p : ∀ i, (Y i).space) := B.f (tail p) * u (p 0)
  refine ⟨Y, Fin.cons a B.a, Fin.cons b B.b, f,
    (B.cont.comp ht).mul (hu.comp (continuous_apply 0)), ?_⟩
  intro i x y hx hy
  cases i using Fin.cases with
  | zero =>
    change x 0 = a at hx
    change y 0 = b at hy
    change B.f (tail x) * u (x 0) ≠ B.f (tail y) * u (y 0)
    rw [hx, hy, h0, mul_one]
    exact fun he ↦ h1 ⟨(tail y, tail x), inv_mul_eq_iff_eq_mul.mpr he⟩
  | succ j => exact old j (tail x) (tail y) hx hy (x 0) (y 0)

end Box

/-- All sufficiently small continua through the identity lie in one compact set.
With second-countable factors the punctured bound can be chosen σ-compact. -/
theorem compact_bound (small : Prop) (h : ExcludesProducts n G) :
    ∃ U ∈ 𝓝 (1 : G), ∃ D : Set G, IsCompact D ∧ (small → IsSigmaCompact (D ∩ {1}ᶜ)) ∧
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X] [ConnectedSpace X],
        (small → SecondCountableTopology X) → ∀ (u : X → G), Continuous u →
          ∀ a : X, u a = 1 → range u ⊆ U → range u ⊆ D := by
  classical
  let P (k : ℕ) := Nonempty (Box small G k)
  have h0 : P 0 := by
    exact ⟨Fin.elim0, (fun i ↦ i.elim0), (fun i ↦ i.elim0), fun _ ↦ 1, continuous_const,
      fun i ↦ i.elim0⟩
  have step : ∃ r, P r ∧ ¬ P (r + 1) := by
    let r := Nat.findGreatest P n
    refine ⟨r, Nat.findGreatest_spec (Nat.zero_le n) h0, ?_⟩
    by_cases hr : r < n
    · exact Nat.findGreatest_is_greatest (Nat.lt_succ_self _) hr
    · have heq : r = n := le_antisymm (Nat.findGreatest_le _) (le_of_not_gt hr)
      rw [heq]
      rintro ⟨B⟩
      exact h (X := fun i ↦ (B.X i).space) B.a B.b B.f B.cont B.sep
  obtain ⟨r, ⟨B⟩, hmax⟩ := step
  obtain ⟨U, hU, hsep⟩ := B.stable
  refine ⟨U, hU, range B.diff, isCompact_range B.diff_cont, B.diff_small, ?_⟩
  intro X _ _ _ _ hsc u hu a ha hs
  rintro _ ⟨b, rfl⟩
  by_contra hb
  let C : Factor small := { space := X, countable := hsc }
  exact hmax (B.extend C a b u hu ha hb fun i x y hx hy s t ↦
    hsep i x y hx hy _ (hs ⟨s, rfl⟩) _ (hs ⟨t, rfl⟩))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_005

-- Source: TbeOp0316/Factorization.lean
section _Consolidated_006

/-!
# A compact second-countable factor preserving a dimension bound

The countable case of Mardešić's factorization uses finite refinements recorded
as positivity sets of new coordinates. A compactness argument shows that every
cover of the resulting image is visible at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

namespace Factorization

variable {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K] {n : ℕ}

private def ev (S : Set C(K, unitInterval)) (x : K) (u : S) := u.val x

omit [T2Space K] [CompactSpace K] in
private theorem ev_cont (S : Set C(K, unitInterval)) : Continuous (ev S) :=
  continuous_pi fun u ↦ u.val.continuous

/-- Record a low-order refinement by nonzero sets of functions. -/
private theorem witnesses (h : CoveringDimLe n K) {ι : Type} [Finite ι]
    (U : ι → Set K) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ (m : ℕ) (g : Fin m → C(K, unitInterval)),
      (∀ j, ∃ i, ∀ x, g j x ≠ 0 → x ∈ U i) ∧
      (∀ x, ∃ j, g j x ≠ 0) ∧ ∀ x, {j | g j x ≠ 0}.ncard ≤ n + 1 := by
  obtain ⟨m, V, hv, hvc, hvo⟩ := TbeOp1242.coveringDimLe_exists_refinement h U ho hc
  obtain ⟨W, hw, _, hs⟩ :=
    exists_iUnion_eq_closure_subset (fun j ↦ (hv j).1) (fun _ ↦ toFinite _) hvc
  have witness (j : Fin m) : ∃ g : C(K, unitInterval),
      (∀ x ∈ W j, g x ≠ 0) ∧ ∀ x, g x ≠ 0 → x ∈ V j := by
    obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed
      (hv j).1.isClosed_compl isClosed_closure
      (disjoint_compl_left.mono_right (hs j))
    let g : C(K, unitInterval) := ⟨fun x ↦ ⟨f x, hf x⟩, f.continuous.subtype_mk _⟩
    refine ⟨g, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · have hfx : g x = 1 := Subtype.ext (h1 (subset_closure hx))
      exact hfx.symm ▸ one_ne_zero
    · by_contra hn
      exact hx (Subtype.ext (h0 hn))
  choose g h1 h2 using witness
  refine ⟨m, g, fun j ↦ ?_, fun x ↦ ?_, fun x ↦
    (ncard_le_ncard (fun j hj ↦ h2 j x hj)).trans (hvo x)⟩
  · obtain ⟨i, hi⟩ := (hv j).2
    exact ⟨i, fun x hx ↦ hi (h2 j x hx)⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
    exact ⟨j, h1 j x hj⟩

private def Records (n : ℕ) (S T : Set C(K, unitInterval)) : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set (S → unitInterval)),
    (∀ i, IsOpen (U i)) → (∀ x, ∃ i, ev S x ∈ U i) →
    ∃ (m : ℕ) (g : Fin m → C(K, unitInterval)), (∀ j, g j ∈ T) ∧
      (∀ j, ∃ i, ∀ x, g j x ≠ 0 → ev S x ∈ U i) ∧
      (∀ x, ∃ j, g j x ≠ 0) ∧ ∀ x, {j | g j x ≠ 0}.ncard ≤ n + 1

private theorem stage (h : CoveringDimLe n K) (S : Set C(K, unitInterval)) (hc : S.Countable) :
    ∃ T : Set C(K, unitInterval), T.Countable ∧ S ⊆ T ∧ Records n S T := by
  classical
  let : Countable S := hc.to_subtype
  let B := countableBasis (S → unitInterval)
  let : Countable B := (countable_countableBasis _).to_subtype
  let P := {F : Finset B // ∀ x, ∃ b ∈ F, ev S x ∈ b.val}
  let test (F : P) (j : F.val) : Set K := ev S ⁻¹' j.val.val
  have ho (F : P) (j : F.val) : IsOpen (test F j) :=
    (isOpen_of_mem_countableBasis j.val.prop).preimage (ev_cont S)
  have ht (F : P) : ⋃ j, test F j = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨b, hb, hx⟩ := F.prop x
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hx⟩
  choose m g hsub hcover hord using fun F : P ↦ witnesses h (test F) (ho F) (ht F)
  refine ⟨S ∪ ⋃ F, range (g F), hc.union (countable_iUnion fun F ↦ countable_range _),
    subset_union_left, ?_⟩
  intro k U hU hcov
  have localBasis (x : K) : ∃ b : B, ev S x ∈ b.val ∧ ∃ i, b.val ⊆ U i := by
    obtain ⟨i, hi⟩ := hcov x
    obtain ⟨b, hb, hx, hs⟩ :=
      (isBasis_countableBasis _).exists_subset_of_mem_open hi (hU i)
    exact ⟨⟨b, hb⟩, hx, i, hs⟩
  choose a ha hu using localBasis
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ ev S ⁻¹' (a x).val)
    (fun x ↦ (isOpen_of_mem_countableBasis (a x).prop).preimage (ev_cont S))
    (fun x _ ↦ mem_iUnion.mpr ⟨x, ha x⟩)
  let F : P := ⟨s.image a, fun x ↦ by
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨a z, Finset.mem_image_of_mem a hz, hx⟩⟩
  refine ⟨m F, g F, fun j ↦ Or.inr (mem_iUnion.mpr ⟨F, mem_range_self j⟩),
    fun j ↦ ?_, hcover F, hord F⟩
  obtain ⟨b, hb⟩ := hsub F j
  obtain ⟨z, _, he⟩ := Finset.mem_image.mp (show b.val ∈ s.image a from b.prop)
  obtain ⟨i, hi⟩ := hu z
  rw [he] at hi
  exact ⟨i, fun x hx ↦ hi (hb x hx)⟩


omit [T2Space K] [CompactSpace K] in
private theorem ev_restrict {S T : Set C(K, unitInterval)} (hst : S ⊆ T)
    {x y : K} (he : ev T x = ev T y) : ev S x = ev S y :=
  funext fun u ↦ congrFun he ⟨u.val, hst u.prop⟩

/- Compactness puts each finite cover at a single stage of the construction. -/
omit [T2Space K] in
private theorem earlier (T : ℕ → Set C(K, unitInterval)) (hT : Monotone T)
    {k : ℕ} (U : Fin k → Set K) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ)
    (hs : ∀ i x y, ev (⋃ j, T j) x = ev (⋃ j, T j) y → x ∈ U i → y ∈ U i) :
    ∃ (l : ℕ) (V : Fin k → Set (T l → unitInterval)),
      (∀ i, IsOpen (V i)) ∧ (∀ x, ∃ i, ev (T l) x ∈ V i) ∧
      (∀ i, ev (T l) ⁻¹' V i ⊆ U i) := by
  let V (l : ℕ) (i : Fin k) := (ev (T l) '' (U i)ᶜ)ᶜ
  have hV (l : ℕ) (i : Fin k) : IsOpen (V l i) :=
    ((ho i).isClosed_compl.isCompact.image (ev_cont _)).isClosed.isOpen_compl
  let W (l : ℕ) := ⋃ i, ev (T l) ⁻¹' V l i
  have hW (l : ℕ) : IsOpen (W l) :=
    isOpen_iUnion fun i ↦ (hV l i).preimage (ev_cont _)
  have mon : Monotone W := by
    intro i j hij x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨a, ?_⟩
    rintro ⟨y, hy, he⟩
    exact ha ⟨y, hy, ev_restrict (hT hij) he⟩
  have hall : univ ⊆ ⋃ j, W j := by
    intro x _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ▸ mem_univ x)
    let D (l : ℕ) := {y | ev (T l) y ≠ ev (T l) x}
    have hd (l : ℕ) : IsOpen (D l) :=
      (isClosed_eq (ev_cont _) continuous_const).isOpen_compl
    have hmon : Monotone D :=
      fun _ _ hij _ hne he ↦ hne (ev_restrict (hT hij) he)
    have hh : (U i)ᶜ ⊆ ⋃ l, D l := by
      intro y hy
      by_contra h
      apply hy
      apply hs i x y _ hi
      funext u
      obtain ⟨l, hl⟩ := mem_iUnion.mp u.prop
      have he : ev (T l) y = ev (T l) x :=
        by_contra fun hne ↦ h (mem_iUnion.mpr ⟨l, hne⟩)
      exact congrFun he.symm ⟨u.val, hl⟩
    obtain ⟨l, hl⟩ := (ho i).isClosed_compl.isCompact.elim_directed_cover D hd hh hmon.directed_le
    refine mem_iUnion.mpr ⟨l, mem_iUnion.mpr ⟨i, ?_⟩⟩
    rintro ⟨y, hy, he⟩
    exact hl hy he
  obtain ⟨l, hl⟩ := isCompact_univ.elim_directed_cover W hW hall mon.directed_le
  refine ⟨l, V l, hV l, fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hl (mem_univ x))
    exact ⟨i, hi⟩, fun i x hx ↦ ?_⟩
  by_contra h
  exact hx ⟨x, h, rfl⟩

omit [T2Space K] in
private theorem dim_range (T : ℕ → Set C(K, unitInterval)) (hT : Monotone T)
    (h : ∀ j, Records n (T j) (T (j + 1))) :
    CoveringDimLe n (range (ev (⋃ j, T j))) := by
  let S := ⋃ j, T j
  let f := rangeFactorization (ev S)
  have hf : Continuous f := (ev_cont S).rangeFactorization
  have hsur : Function.Surjective f := Set.rangeFactorization_surjective
  intro k U ho hc
  obtain ⟨l, V, hV, hvc, hvu⟩ := earlier T hT (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (ho i).preimage hf) (by rw [← preimage_iUnion, hc, preimage_univ]) (by
      intro i x y he hx
      have hh : f x = f y := Subtype.ext he
      exact show f y ∈ U i from hh ▸ (show f x ∈ U i from hx))
  obtain ⟨m, g, hg, hsub, hcov, hord⟩ := h l k V hV hvc
  let a (j : Fin m) : S := ⟨g j, mem_iUnion.mpr ⟨l + 1, hg j⟩⟩
  let P (j : Fin m) := {z : range (ev S) | z.val (a j) ≠ 0}
  refine ⟨m, P, fun j ↦ ⟨?_, ?_⟩, ?_, ?_⟩
  · exact (isClosed_eq ((continuous_apply (a j)).comp continuous_subtypeVal)
      continuous_const).isOpen_compl
  · obtain ⟨i, hi⟩ := hsub j
    refine ⟨i, fun z ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hsur z
    exact fun hx ↦ hvu i (hi x hx)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨x, rfl⟩ := hsur z
    exact mem_iUnion.mpr (hcov x)
  · intro z
    obtain ⟨x, rfl⟩ := hsur z
    exact hord x

end Factorization

open Factorization

/-- A countable family on a finite-dimensional compactum factors through a compact
second-countable space with the same covering dimension bound. -/
theorem factor {K : Type} [TopologicalSpace K] [T2Space K] [CompactSpace K] {n : ℕ}
    (hdim : CoveringDimLe n K) (S : Set C(K, unitInterval)) (hS : S.Countable) :
    ∃ (M : Type) (_ : TopologicalSpace M), T2Space M ∧ CompactSpace M ∧
      SecondCountableTopology M ∧ CoveringDimLe n M ∧
      ∃ f : K → M, Continuous f ∧ Function.Surjective f ∧
        ∀ u ∈ S, ∃ g : M → unitInterval, Continuous g ∧ ∀ x, g (f x) = u x := by
  let A := {E : Set C(K, unitInterval) // E.Countable}
  have step (E : A) : ∃ F : A, E.val ⊆ F.val ∧ Records n E.val F.val := by
    obtain ⟨F, hc, hs, h⟩ := stage hdim E.val E.prop
    exact ⟨⟨F, hc⟩, hs, h⟩
  let L : ℕ → A := Nat.rec ⟨S, hS⟩ fun _ E ↦ (step E).choose
  let T (i : ℕ) := (L i).val
  have hT : Monotone T := monotone_nat_of_le_succ fun i ↦ (step (L i)).choose_spec.1
  have hr (j : ℕ) : Records n (T j) (T (j + 1)) := (step (L j)).choose_spec.2
  let D := ⋃ i, T i
  let : Countable D := (countable_iUnion fun i ↦ (L i).prop).to_subtype
  let : CompactSpace (range (ev D)) :=
    isCompact_iff_compactSpace.mp (isCompact_range (ev_cont D))
  refine ⟨range (ev D), inferInstance, inferInstance, inferInstance, inferInstance,
    dim_range T hT hr, rangeFactorization (ev D), (ev_cont D).rangeFactorization,
    Set.rangeFactorization_surjective, fun u hu ↦ ?_⟩
  let i : D := ⟨u, mem_iUnion.mpr ⟨0, hu⟩⟩
  exact ⟨fun z ↦ z.val i, (continuous_apply i).comp continuous_subtypeVal, fun _ ↦ rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_006

-- Source: TbeOp0316/Subgroup.lean
section _Consolidated_007

/-!
# Excluding nontrivial continua from a closed subgroup

Choose a closed subgroup containing a countable intersection of identity neighborhoods,
using two bounds on the size of continua through the identity. All compact connected
subsets of the subgroup through the identity together generate a relatively compact
connected subgroup. A nonconstant path in its closure would violate the second bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

omit [T2Space G] in
private theorem small_subgroup (V : ℕ → Set G) (hV : ∀ n, V n ∈ 𝓝 (1 : G)) :
    ∃ (N : Subgroup G) (W : ℕ → Set G), IsClosed (N : Set G) ∧
      (∀ n, IsOpen (W n) ∧ (1 : G) ∈ W n) ∧ (⋂ i, W i) ⊆ (N : Set G) ∧
      (N : Set G) ⊆ ⋂ n, V n := by
  let Y := {U : Set G // U ∈ 𝓝 (1 : G) ∧ IsClosed U}
  obtain ⟨Z, hZ, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hV 0)
  have step (i : ℕ) (U : Y) : ∃ B : Y, B.val ⊆ V (i + 1) ∧
      ∀ x ∈ B.val, ∀ y ∈ B.val, x * y⁻¹ ∈ U.val := by
    have h : {p : G × G | p.1 * p.2⁻¹ ∈ U.val} ∈ 𝓝 ((1 : G), (1 : G)) :=
      (continuous_fst.mul continuous_snd.inv).continuousAt (by simpa using U.prop.1)
    obtain ⟨S, hS, T, hT, hST⟩ := mem_nhds_prod_iff.mp h
    obtain ⟨B, hb, hbc, hbs⟩ :=
      exists_mem_nhds_isClosed_subset (inter_mem (hV (i + 1)) (inter_mem hS hT))
    exact ⟨⟨B, hb, hbc⟩, fun _ hx ↦ (hbs hx).1, fun x hx y hy ↦
      hST (show (x, y) ∈ S ×ˢ T from ⟨(hbs hx).2.1, (hbs hy).2.2⟩)⟩
  let L : ℕ → Y := Nat.rec ⟨Z, hZ, hc⟩ fun i U ↦ (step i U).choose
  let P := ⋂ i, (L i).val
  have he : (1 : G) ∈ P := mem_iInter.mpr fun i ↦ mem_of_mem_nhds (L i).prop.1
  have hd : ∀ x ∈ P, ∀ y ∈ P, x * y⁻¹ ∈ P := by
    intro x hx y hy
    exact mem_iInter.mpr fun i ↦ (step i (L i)).choose_spec.2 x
      (mem_iInter.mp hx (i + 1)) y (mem_iInter.mp hy (i + 1))
  refine ⟨Subgroup.ofDiv P ⟨1, he⟩ hd, fun i ↦ interior (L i).val,
    isClosed_iInter fun i ↦ (L i).prop.2,
    fun i ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (L i).prop.1⟩,
    iInter_mono fun _ ↦ interior_subset, ?_⟩
  refine iInter_mono fun i ↦ ?_
  cases i with
  | zero => exact hs
  | succ j => exact (step j (L j)).choose_spec.1

private def continuumPart (N : Subgroup G) : Set G :=
  {x | ∃ C : Set G, IsCompact C ∧ IsConnected C ∧ 1 ∈ C ∧ C ⊆ (N : Set G) ∧ x ∈ C}

omit [T2Space G] in
private theorem part_subgroup (N : Subgroup G) :
    ∃ H : Subgroup G, (H : Set G) = continuumPart N ∧ IsConnected (H : Set G) ∧ H ≤ N := by
  have he : (1 : G) ∈ continuumPart N :=
    ⟨{1}, isCompact_singleton, isConnected_singleton, rfl, singleton_subset_iff.mpr N.one_mem, rfl⟩
  have hd : ∀ x ∈ continuumPart N, ∀ y ∈ continuumPart N, x * y⁻¹ ∈ continuumPart N := by
    rintro x ⟨C, hc, hcc, hc1, hcs, hx⟩ y ⟨D, hd, hdc, hd1, hds, hy⟩
    let f (p : G × G) := p.1 * p.2⁻¹
    have hf : Continuous f := continuous_fst.mul continuous_snd.inv
    refine ⟨f '' (C ×ˢ D), (hc.prod hd).image hf,
      (hcc.prod hdc).image f hf.continuousOn, ⟨(1, 1), ⟨hc1, hd1⟩, by simp [f]⟩,
      ?_, ⟨(x, y), ⟨hx, hy⟩, rfl⟩⟩
    rintro _ ⟨p, hp, rfl⟩
    exact N.mul_mem (hcs hp.1) (N.inv_mem (hds hp.2))
  refine ⟨Subgroup.ofDiv _ ⟨1, he⟩ hd, rfl, ⟨⟨1, he⟩, ?_⟩, ?_⟩
  · apply isPreconnected_of_forall (1 : G)
    rintro x ⟨C, hc, hcc, hc1, hcs, hx⟩
    exact ⟨C, fun _ hz ↦ ⟨C, hc, hcc, hc1, hcs, hz⟩, hc1, hx, hcc.2⟩
  · rintro x ⟨C, _, _, _, hcs, hx⟩
    exact hcs hx

/-- Subgroup form of the path property used in the compactness argument. -/
def CompactSubgroupPaths (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (H : Subgroup G) [CompactSpace H] [ConnectedSpace H] [Nontrivial H],
    ∃ γ : C(unitInterval, H), γ 0 = 1 ∧ γ 1 ≠ 1

/-- There is a subgroup containing a countable intersection of identity neighborhoods
in which no nontrivial continuum can pass through the identity. -/
theorem subgroup_without_continua {n : ℕ} (hdim : CoveringDimLe n G)
    (paths : CompactSubgroupPaths G) :
    ∃ (N : Subgroup G) (W : ℕ → Set G),
      (∀ i, IsOpen (W i) ∧ (1 : G) ∈ W i) ∧ (⋂ i, W i) ⊆ (N : Set G) ∧
      ∀ C : Set G, IsCompact C → IsConnected C → 1 ∈ C → C ⊆ (N : Set G) →
        ∀ x ∈ C, x = 1 := by
  obtain ⟨U, hU, D, hD, _, hbound⟩ := compact_bound False (excludesProducts_of_coveringDimLe hdim)
  obtain ⟨T, hT, E, _, hE, hsmall⟩ := compact_bound True (excludesProducts_of_coveringDimLe hdim)
  obtain ⟨K, hK, hc⟩ := hE trivial
  let V (i : ℕ) := U ∩ T ∩ (K i)ᶜ
  have hV (i : ℕ) : V i ∈ 𝓝 (1 : G) := by
    refine inter_mem (inter_mem hU hT) ((hK i).isClosed.isOpen_compl.mem_nhds ?_)
    intro h
    have hh : 1 ∈ ⋃ j, K j := mem_iUnion.mpr ⟨i, h⟩
    rw [hc] at hh
    exact hh.2 rfl
  obtain ⟨N, W, hN, hW, hWN, hNV⟩ := small_subgroup V hV
  have hNU : (N : Set G) ⊆ U := fun _ hx ↦ (mem_iInter.mp (hNV hx) 0).1.1
  have hNT : (N : Set G) ⊆ T := fun _ hx ↦ (mem_iInter.mp (hNV hx) 0).1.2
  have hNE (x : G) (hx : x ∈ N) (he : x ∈ E) : x = 1 := by
    by_contra hn
    have hh : x ∈ E ∩ {1}ᶜ := ⟨he, hn⟩
    rw [← hc] at hh
    obtain ⟨i, hi⟩ := mem_iUnion.mp hh
    exact (mem_iInter.mp (hNV hx) i).2 hi
  obtain ⟨H, hH, hconn, hHN⟩ := part_subgroup N
  have hHD : (H : Set G) ⊆ D := by
    rw [hH]
    rintro x ⟨C, hC, hcc, h1, hsub, hx⟩
    let : CompactSpace C := isCompact_iff_compactSpace.mp hC
    let : ConnectedSpace C := isConnected_iff_connectedSpace.mp hcc
    exact hbound C (fun h ↦ h.elim) Subtype.val continuous_subtypeVal ⟨1, h1⟩ rfl
      (by rw [Subtype.range_coe]; exact hsub.trans hNU) ⟨⟨x, hx⟩, rfl⟩
  have hcl := H.topologicalClosure_minimal hHN hN
  let : CompactSpace H.topologicalClosure := isCompact_iff_compactSpace.mp
    (hD.of_isClosed_subset H.isClosed_topologicalClosure (closure_minimal hHD hD.isClosed))
  let : ConnectedSpace H.topologicalClosure := isConnected_iff_connectedSpace.mp hconn.closure
  refine ⟨N, W, hW, hWN, ?_⟩
  intro C hC hcc h1 hsub x hx
  have hxH : x ∈ H := by
    change x ∈ (H : Set G)
    rw [hH]
    exact ⟨C, hC, hcc, h1, hsub, hx⟩
  by_contra hne
  let : Nontrivial H.topologicalClosure :=
    ⟨⟨⟨x, H.le_topologicalClosure hxH⟩, 1, fun he ↦ hne (congrArg Subtype.val he)⟩⟩
  obtain ⟨γ, hγ, hγ1⟩ := paths H.topologicalClosure
  let f (t : unitInterval) : G := γ t
  have hf : Continuous f := continuous_subtypeVal.comp γ.continuous
  have hft : range f ⊆ T := by
    rintro _ ⟨t, rfl⟩
    exact hNT (hcl (γ t).prop)
  have h0 : f 0 = 1 := congrArg Subtype.val hγ
  have hxE := hsmall unitInterval (fun _ ↦ inferInstance) f hf 0 h0 hft (mem_range_self 1)
  exact hγ1 (Subtype.ext (hNE (f 1) (hcl (γ 1).prop) hxE))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_007

-- Source: TbeOp0316/Fiber.lean
section _Consolidated_008

/-!
# Splitting neighborhoods of compact fibers

A map which collapses no nontrivial continuum on a compact Hausdorff domain
has zero-dimensional fibers. Disjoint refinements on fibers persist over neighborhoods
of their values.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {X Y : Type} [TopologicalSpace X]

/-- A compact fiber on which no continuum is nondegenerate is totally disconnected. -/
theorem light_fiber {p : X → Y}
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {y : Y} (hc : IsCompact (p ⁻¹' {y})) : TotallyDisconnectedSpace (p ⁻¹' {y}) := by
  let F := p ⁻¹' {y}
  let : CompactSpace F := isCompact_iff_compactSpace.mp hc
  apply totallyDisconnectedSpace_iff_connectedComponent_subsingleton.mpr
  intro x a ha b hb
  have hs : (Subtype.val '' connectedComponent x : Set X).Subsingleton := by
    apply hlight _
      (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
    rintro _ ⟨u, _, rfl⟩ _ ⟨v, _, rfl⟩
    exact (show p u = y from u.prop).trans (show p v = y from v.prop).symm
  exact Subtype.ext (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)

/-- A finite open cover splits over a neighborhood of a compact totally disconnected
fiber of a closed map. -/
theorem split_at [T2Space X] [TopologicalSpace Y] [NormalSpace X]
    (p : X → Y) (hclosed : IsClosedMap p)
    {k : ℕ} (U : Fin k → Set X) (hu : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ)
    (y : Y) (hc : IsCompact (p ⁻¹' {y})) (ht : TotallyDisconnectedSpace (p ⁻¹' {y})) :
    ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ ∃ V : Fin k → Set X,
      (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      p ⁻¹' W ⊆ ⋃ i, V i := by
  let F := p ⁻¹' {y}
  let : CompactSpace F := isCompact_iff_compactSpace.mp hc
  obtain ⟨P, hP, hPU, hpc, hpo⟩ :=
    PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := F) k
      (fun i ↦ Subtype.val ⁻¹' U i) (fun i ↦ (hu i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hcov, preimage_univ])
  obtain ⟨Q, hqc, _, hqp⟩ := exists_iUnion_eq_closure_subset hP (fun _ ↦ toFinite _) hpc
  let C (i : Fin k) : Set X := Subtype.val '' closure (Q i)
  have hC (i : Fin k) : IsClosed (C i) :=
    (isClosed_closure.isCompact.image continuous_subtypeVal).isClosed
  have hd : Pairwise (fun i j ↦ Disjoint (C i) (C j)) := by
    intro i j hij
    exact disjoint_image_of_injective Subtype.val_injective
      ((TbeOp1242.disjoint_of_ncard_le_one hpo hij).mono (hqp i) (hqp j))
  obtain ⟨B, ho, hcb, hdb⟩ := TbeOp1242.exists_pairwise_disjoint_open_nhds C hC hd
  let V (i : Fin k) := B i ∩ U i
  have hV (i : Fin k) : IsOpen (V i) := (ho i).inter (hu i)
  have hv : F ⊆ ⋃ i, V i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hqc ▸ mem_univ (⟨x, hx⟩ : F))
    exact mem_iUnion.mpr ⟨i, hcb i ⟨_, subset_closure hi, rfl⟩, hPU i (hqp i (subset_closure hi))⟩
  refine ⟨(p '' (⋃ i, V i)ᶜ)ᶜ, (hclosed _ (isOpen_iUnion hV).isClosed_compl).isOpen_compl,
    ?_, V, fun i ↦ ⟨hV i, inter_subset_right⟩, fun i j hij ↦
      (hdb hij).mono inter_subset_left inter_subset_left, ?_⟩
  · rintro ⟨x, hx, he⟩
    exact hx (hv he)
  · intro x hx
    by_contra h
    exact hx ⟨x, h, rfl⟩

/-- On a compact domain, the noncollapse of continua gives local splittings
over the countable cube. -/
theorem local_split [T2Space X] [CompactSpace X] (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {k : ℕ} (U : Fin k → Set X) (hu : ∀ i, IsOpen (U i)) (hcov : ⋃ i, U i = univ)
    (y : ℕ → unitInterval) :
    ∃ W : Set (ℕ → unitInterval), IsOpen W ∧ y ∈ W ∧ ∃ V : Fin k → Set X,
      (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧ Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧
      p ⁻¹' W ⊆ ⋃ i, V i := by
  have hc : IsCompact (p ⁻¹' {y}) := (isClosed_singleton.preimage hp).isCompact
  exact split_at p hp.isClosedMap U hu hcov y hc (light_fiber hlight hc)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_008

-- Source: TbeOp0316/Projections.lean
section _Consolidated_009

/-!
# A countable family of functions separating cosets

The Lindelöf property of the square reduces the family to a sequence. No normality
assumption on the subgroup is needed, since the coordinates need not be homomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LindelofSpace (G × G)]

private theorem separate_pairs (W : ℕ → Set G) (hW : ∀ i, IsOpen (W i) ∧ 1 ∈ W i) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧
      ∀ x y, p x = p y → x⁻¹ * y ∈ ⋂ i, W i := by
  let : LindelofSpace G := LindelofSpace.of_continuous_surjective
    (continuous_fst (Y := G) (X := G)) (fun x ↦ ⟨(x, x), rfl⟩)
  let A (f : C(G, unitInterval)) := {z : G × G | f z.1 ≠ f z.2}
  have hopen (f : C(G, unitInterval)) : IsOpen (A f) :=
    (isClosed_eq (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)).isOpen_compl
  let R (i : ℕ) := {z : G × G | z.1⁻¹ * z.2 ∉ W i}
  have hR (i : ℕ) : IsClosed (R i) :=
    (hW i).1.isClosed_compl.preimage (continuous_fst.inv.mul continuous_snd)
  have hcov (i : ℕ) : R i ⊆ ⋃ f, A f := by
    rintro ⟨x, y⟩ hxy
    have hne : x ∉ ({y} : Set G) := by
      rintro (rfl : x = y)
      apply hxy
      simpa only [inv_mul_cancel] using (hW i).2
    obtain ⟨f, hf, h0, h1⟩ :=
      CompletelyRegularSpace.completely_regular x {y} isClosed_singleton hne
    refine mem_iUnion.mpr ⟨⟨f, hf⟩, show f x ≠ f y from ?_⟩
    rw [h0, show f y = 1 from h1 (mem_singleton y)]
    exact zero_ne_one
  choose F hF using fun i ↦ (hR i).isLindelof.indexed_countable_subcover A hopen (hcov i)
  let p (x : G) (k : ℕ) := F (Nat.unpair k).1 (Nat.unpair k).2 x
  refine ⟨p, continuous_pi fun k ↦ (F _ _).continuous, ?_⟩
  intro x y he
  apply mem_iInter.mpr
  intro i
  by_contra h
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hF i (show (x, y) ∈ R i from h))
  exact hj (by simpa [p] using congrFun he (Nat.pair i j))

/-- A continuous map to the countable cube which collapses no nondegenerate continuum. -/
theorem light_map {n : ℕ} (hdim : CoveringDimLe n G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧
      ∀ C : Set G, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton := by
  have paths : CompactSubgroupPaths G := fun H _ _ _ ↦ exists_path H
  obtain ⟨N, W, hW, hN, hC⟩ := subgroup_without_continua hdim paths
  obtain ⟨p, hp, hsep⟩ := separate_pairs W hW
  refine ⟨p, hp, ?_⟩
  intro C hc hconn he x hx y hy
  let f (z : G) := x⁻¹ * z
  have hf : Continuous f := continuous_const.mul continuous_id
  have hs : f '' C ⊆ (N : Set G) := by
    rintro _ ⟨z, hz, rfl⟩
    exact hN (hsep x z (he x hx z hz))
  exact inv_mul_eq_one.mp (hC _ (hc.image hf) (hconn.image f hf.continuousOn)
    ⟨x, hx, inv_mul_cancel x⟩ hs (f y) ⟨y, hy, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_009

-- Source: TbeOp0316/Lower.lean
section _Consolidated_010

/-!
# Small inductive dimension under perfect maps with totally disconnected fibers

Over a neighborhood of the value at a prescribed point, split the inverse image into
two disjoint open sets so that the side containing the point lies inside the prescribed
neighborhood. On this side the frontier of the lift of any smaller open set maps into
its frontier. The dimension bound follows by induction on these frontiers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Topology

private theorem split_neighborhood {X Y : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [TopologicalSpace Y] (p : X → Y) (hp : Continuous p)
    (hc : IsClosedMap (rangeFactorization p)) (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    (x : X) (U : Set X) (hu : IsOpen U) (hx : x ∈ U) :
    ∃ (W : Set X) (O : Set Y), IsOpen W ∧ x ∈ W ∧ W ⊆ U ∧ IsOpen O ∧ p x ∈ O ∧
      ∀ V ⊆ O, IsOpen V → MapsTo p (frontier (W ∩ p ⁻¹' V)) (frontier V) := by
  let f := rangeFactorization p
  have hk' : IsCompact (f ⁻¹' {f x}) := by
    have he : f ⁻¹' {f x} = p ⁻¹' {p x} := by ext; exact Subtype.ext_iff
    rw [he]
    exact hk _
  have hl' (C : Set X) (hK : IsCompact C) (hC : IsConnected C)
      (he : ∀ u ∈ C, ∀ v ∈ C, f u = f v) : C.Subsingleton :=
    hl C hK hC fun u h v h' ↦ congrArg Subtype.val (he u h v h')
  let A (i : Fin 2) := if i = 0 then U else {x}ᶜ
  have ha (i) : IsOpen (A i) := by
    unfold A
    split
    · exact hu
    · exact isClosed_singleton.isOpen_compl
  have hcov : ⋃ i, A i = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z = x
    · exact mem_iUnion.mpr ⟨0, by simpa [A, hz] using hx⟩
    · exact mem_iUnion.mpr ⟨1, by simp [A, hz]⟩
  obtain ⟨O, ho, hxo, B, hb, hd, hB⟩ :=
    split_at f hc A ha hcov (f x) hk' (light_fiber hl' hk')
  obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp ho
  subst O
  have hxB : x ∈ B 0 := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hB hxo)
    by_cases h : i = 0
    · exact h ▸ hi
    · have hin := (hb i).2 hi
      simp only [Fin.isValue, h, ↓reduceIte, mem_compl_iff, mem_singleton_iff, not_true_eq_false,
          A] at hin
  refine ⟨B 0, T, (hb 0).1, hxB, by simpa [A] using (hb 0).2, ht, hxo, ?_⟩
  intro V hVT hv
  let S := B 0 ∩ p ⁻¹' V
  have hs : IsOpen S := (hb 0).1.inter (hv.preimage hp)
  have hcl : closure S ⊆ p ⁻¹' closure V :=
    closure_minimal (inter_subset_right.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage hp)
  change MapsTo p (frontier S) (frontier V)
  rw [hs.frontier_eq, hv.frontier_eq]
  intro z hz
  refine ⟨hcl hz.1, fun hin ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hB (show f z ∈ Subtype.val ⁻¹' T from hVT hin))
  by_cases he : i = 0
  · exact hz.2 ⟨he ▸ hi, hin⟩
  · have hsi : S ⊆ (B i)ᶜ := inter_subset_left.trans (hd (Ne.symm he)).subset_compl_right
    exact (closure_minimal hsi (hb i).1.isClosed_compl hz.1) hi

/-- A continuous map of a normal Hausdorff space which is perfect onto its range
and collapses no nondegenerate continuum reflects small inductive dimension bounds. -/
public theorem small_of_perfect_light {X Y : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [TopologicalSpace Y] {n : ℕ} (h : SmallInductiveDimLe n Y)
    (p : X → Y) (hp : Continuous p) (hc : IsClosedMap (rangeFactorization p))
    (hk : ∀ y, IsCompact (p ⁻¹' {y}))
    (hl : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) : SmallInductiveDimLe n X := by
  induction n generalizing X Y with
  | zero =>
    intro x U hu hx
    obtain ⟨W, O, hw, hxw, hwu, ho, hxo, hs⟩ :=
      split_neighborhood p hp hc hk hl x U hu hx
    obtain ⟨V, hv, hxv, hvo, he⟩ := h (p x) O ho hxo
    refine ⟨W ∩ p ⁻¹' V, hw.inter (hv.preimage hp), ⟨hxw, hxv⟩,
      inter_subset_left.trans hwu, eq_empty_of_forall_notMem fun z hz ↦ ?_⟩
    have hm := hs V hvo hv hz
    rw [he] at hm
    exact hm
  | succ n ih =>
    intro x U hu hx
    obtain ⟨W, O, hw, hxw, hwu, ho, hxo, hs⟩ :=
      split_neighborhood p hp hc hk hl x U hu hx
    obtain ⟨V, hv, hxv, hvo, he⟩ := h (p x) O ho hxo
    let S := frontier (W ∩ p ⁻¹' V)
    refine ⟨W ∩ p ⁻¹' V, hw.inter (hv.preimage hp), ⟨hxw, hxv⟩,
      inter_subset_left.trans hwu, ?_⟩
    have : NormalSpace S := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    let g := MapsTo.restrict p S (frontier V) (hs V hvo hv)
    have hg : Continuous g := (hp.comp continuous_subtypeVal).subtype_mk _
    obtain ⟨hc', hk'⟩ := perfect_restrict p hc hk S isClosed_frontier (frontier V) (hs V hvo hv)
    refine ih he g hg hc' hk' fun C hK hC hq ↦ ?_
    have he' : (Subtype.val '' C : Set X).Subsingleton := by
      refine hl _ (hK.image continuous_subtypeVal)
        (hC.image _ continuous_subtypeVal.continuousOn) ?_
      rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩
      exact congrArg Subtype.val (hq u hu v hv)
    exact fun _ hu _ hv ↦ Subtype.ext (he' (mem_image_of_mem _ hu) (mem_image_of_mem _ hv))

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_010

-- Source: TbeOp0316/Separator.lean
section _Consolidated_011

/-!
# Separators for spaces with a light map into the countable cube

Successively separate the closed sides of a neighborhood while lowering the multiplicity
of a countable family of test covers on the eventual frontier. On each compact piece, the
totally disconnected fibers allow one to split a suitable test refinement into pieces
subordinate to an arbitrary finite open cover, without increasing multiplicity. The closed
sum theorem then applies to the whole frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- A finite refinement by ambient open sets with the required bound on the indicated
subset. It need only cover that subset. -/
private def Passes (n : ℕ) (C : Set (Set X)) (E : Set X) : Prop :=
  ∃ (m : ℕ) (V : Fin m → Set X), (∀ j, IsOpen (V j) ∧ ∃ U ∈ C, V j ⊆ U) ∧
    E ⊆ ⋃ j, V j ∧ ∀ x ∈ E, {j | x ∈ V j}.ncard ≤ n + 1

private structure Sides (X : Type) [TopologicalSpace X] where
  left : Set X
  right : Set X
  cl : IsClosed left
  cr : IsClosed right
  sep : Disjoint left right

private def Next (n : ℕ) (C : Set (Set X)) (s t : Sides X) : Prop :=
  s.left ⊆ interior t.left ∧ s.right ⊆ interior t.right ∧
    (⋃₀ C = univ → Passes n C (t.leftᶜ ∩ t.rightᶜ))

/-- Refine the test cover jointly with a cover separating the two closed sides.
Where both colors occur, retaining just the left color saves one unit of multiplicity. -/
private theorem advance [NormalSpace X] (hdim : CoveringDimLe (n + 1) X)
    (C : Set (Set X)) (hc : C.Finite) (ho : ∀ U ∈ C, IsOpen U)
    (s : Sides X) : ∃ t : Sides X, Next n C s t := by
  classical
  obtain ⟨A, ha, hsa, hab⟩ :=
    normal_exists_closure_subset s.cl s.cr.isOpen_compl s.sep.subset_compl_right
  obtain ⟨B, hb, hsb, hba⟩ := normal_exists_closure_subset s.cr isClosed_closure.isOpen_compl
    (show s.right ⊆ (closure A)ᶜ from fun _ hx hy ↦ hab hy hx)
  by_cases hC : ⋃₀ C = univ
  swap
  · exact ⟨⟨closure A, closure B, isClosed_closure, isClosed_closure,
      Set.disjoint_left.mpr fun _ hx hy ↦ hba hy hx⟩,
      hsa.trans (interior_maximal subset_closure ha),
      hsb.trans (interior_maximal subset_closure hb),
      fun h ↦ (hC h).elim⟩
  have : Finite C := hc.to_subtype
  let U (p : C × Bool) := p.1.val ∩ if p.2 then (closure B)ᶜ else (closure A)ᶜ
  have hu (p : C × Bool) : IsOpen (U p) := by
    refine (ho _ p.1.property).inter ?_
    split <;> exact isClosed_closure.isOpen_compl
  have huc : ⋃ p, U p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, huC, hxu⟩ := mem_sUnion.mp (hC ▸ mem_univ x)
    by_cases hx : x ∈ closure A
    · exact mem_iUnion.mpr ⟨(⟨u, huC⟩, true), hxu, fun hy ↦ hba hy hx⟩
    · exact mem_iUnion.mpr ⟨(⟨u, huC⟩, false), hxu, hx⟩
  obtain ⟨m, W, hw, hwc, hwo⟩ := coveringDimLe_exists_refinement hdim U hu huc
  choose a haW using fun j ↦ (hw j).2
  let L (j : Fin m) := if (a j).2 then W j else ∅
  let R (j : Fin m) := if (a j).2 then ∅ else W j
  have hL (j) : IsOpen (L j) := by unfold L; split <;> simp [(hw j).1]
  have hR (j) : IsOpen (R j) := by unfold R; split <;> simp [(hw j).1]
  have hd : Disjoint (⋃ j, R j)ᶜ (⋃ j, L j)ᶜ := by
    refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hwc ▸ mem_univ x)
    by_cases he : (a j).2 = true
    · exact hy (mem_iUnion.mpr ⟨j, by simpa [L, he] using hj⟩)
    · exact hx (mem_iUnion.mpr ⟨j, by simpa [R, he] using hj⟩)
  let t : Sides X := ⟨_, _, (isOpen_iUnion hR).isClosed_compl,
    (isOpen_iUnion hL).isClosed_compl, hd⟩
  refine ⟨t, hsa.trans (interior_maximal ?_ ha), hsb.trans (interior_maximal ?_ hb), fun _ ↦ ?_⟩
  · intro x hx hxr
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxr
    by_cases he : (a j).2 = true
    · simp only [he, ↓reduceIte, mem_empty_iff_false, R] at hj
    · have h := (haW j (show x ∈ W j by simpa [R, he] using hj)).2
      exact (show x ∉ closure A by simpa [he] using h) (subset_closure hx)
  · intro x hx hxl
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxl
    by_cases he : (a j).2 = true
    · have h := (haW j (show x ∈ W j by simpa [L, he] using hj)).2
      exact (show x ∉ closure B by simpa [he] using h) (subset_closure hx)
    · simp only [he, Bool.false_eq_true, ↓reduceIte, mem_empty_iff_false, L] at hj
  · have hLW (j : Fin m) : L j ⊆ W j := by unfold L; split <;> simp
    refine ⟨m, L, fun j ↦ ⟨hL j, (a j).1.val, (a j).1.property,
      (hLW j).trans ((haW j).trans inter_subset_left)⟩, ?_, ?_⟩
    · exact fun x hx ↦ not_not.mp hx.2
    intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ i, R i from not_not.mp hx.1)
    have he : (a j).2 ≠ true := by intro h; simp [R, h] at hj
    have hs : {i | x ∈ L i} ⊂ {i | x ∈ W i} := by
      refine (ssubset_iff_of_subset (fun i hi ↦ hLW i hi)).mpr ⟨j, ?_, ?_⟩
      · simpa [R, he] using hj
      · simp [L, he]
    exact Nat.le_of_lt_succ ((ncard_lt_ncard hs).trans_le (hwo x))

private theorem simultaneous [NormalSpace X] (hdim : CoveringDimLe (n + 1) X)
    {I : Type} [Nonempty I] [Countable I] (C : I → Set (Set X))
    (hc : ∀ i, (C i).Finite) (ho : ∀ i, ∀ U ∈ C i, IsOpen U)
    (A O : Set X) (hA : IsClosed A) (hO : IsOpen O) (hAO : A ⊆ O) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ V ⊆ O ∧
      ∀ i, ⋃₀ C i = univ → Passes n (C i) (frontier V) := by
  classical
  obtain ⟨f, hf⟩ := exists_surjective_nat I
  let s₀ : Sides X := ⟨A, Oᶜ, hA, hO.isClosed_compl,
    Set.disjoint_left.mpr fun _ hx hy ↦ hy (hAO hx)⟩
  let step (i : ℕ) (s : Sides X) := advance hdim (C (f i)) (hc _) (ho _) s
  let s : ℕ → Sides X := Nat.rec s₀ (fun i t ↦ (step i t).choose)
  have hs (i : ℕ) : Next n (C (f i)) (s i) (s (i + 1)) := (step i (s i)).choose_spec
  have hm : Monotone (fun i ↦ (s i).left) :=
    monotone_nat_of_le_succ fun i ↦ (hs i).1.trans interior_subset
  have hn : Monotone (fun i ↦ (s i).right) :=
    monotone_nat_of_le_succ fun i ↦ (hs i).2.1.trans interior_subset
  let V := ⋃ i, (s i).left
  have hv : IsOpen V := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp ((hs i).1 hi))
      (subset_iUnion (fun j ↦ (s j).left) (i + 1))
  have hd (i : ℕ) : Disjoint (closure V) (s i).right := by
    have hl : V ⊆ (interior (s (i + 1)).right)ᶜ := by
      intro x hx hy
      obtain ⟨j, hj⟩ := mem_iUnion.mp hx
      exact Set.disjoint_left.mp (s (max j (i + 1))).sep (hm (le_max_left _ _) hj)
        (hn (le_max_right _ _) (interior_subset hy))
    have hcl := closure_minimal hl isOpen_interior.isClosed_compl
    exact Set.disjoint_left.mpr fun _ hx hy ↦ hcl hx ((hs i).2.1 hy)
  refine ⟨V, hv, subset_iUnion (fun i ↦ (s i).left) 0, ?_, ?_⟩
  · intro x hx
    by_contra hxo
    exact Set.disjoint_left.mp (hd 0) (subset_closure hx) hxo
  intro i hi
  obtain ⟨j, rfl⟩ := hf i
  obtain ⟨m, U, hu, huc, huo⟩ := (hs j).2.2 hi
  have hsub : frontier V ⊆ (s (j + 1)).leftᶜ ∩ (s (j + 1)).rightᶜ := by
    rw [hv.frontier_eq]
    exact fun x hx ↦ ⟨fun h ↦ hx.2 (mem_iUnion.mpr ⟨j + 1, h⟩),
      Set.disjoint_left.mp (hd (j + 1)) hx.1⟩
  exact ⟨m, U, hu, hsub.trans huc, fun x hx ↦ huo x (hsub hx)⟩

private abbrev Cube := ℕ → unitInterval

private def test (p : X → Cube) (F : Finset (countableBasis Cube)) : Set (Set X) :=
  (fun B : countableBasis Cube ↦ p ⁻¹' B.val) '' (F : Set (countableBasis Cube))

/-- For each cover of a compact domain, a finite basic cover of the entire cube suffices.
This includes neighborhoods of values outside the image, whose fibers are empty. -/
private theorem basic_splitting {E : Type} [TopologicalSpace E] [T2Space E] [CompactSpace E]
    (q : E → Cube) (hq : Continuous q)
    (hlight : ∀ C : Set E, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, q x = q y) → C.Subsingleton)
    {k : ℕ} (U : Fin k → Set E) (hu : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ F : Finset (countableBasis Cube), (∀ y : Cube, ∃ B ∈ F, y ∈ B.val) ∧
      ∀ B ∈ F, ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
        Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ q ⁻¹' B.val ⊆ ⋃ i, V i := by
  classical
  have localBasis (y : Cube) : ∃ B : countableBasis Cube, y ∈ B.val ∧
      ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
        Pairwise (fun i j ↦ Disjoint (V i) (V j)) ∧ q ⁻¹' B.val ⊆ ⋃ i, V i := by
    obtain ⟨W, hw, hy, V, hv, hd, hcov⟩ := local_split q hq hlight U hu hc y
    obtain ⟨B, hB, hyB, hb⟩ := (isBasis_countableBasis Cube).exists_subset_of_mem_open hy hw
    exact ⟨⟨B, hB⟩, hyB, V, hv, hd, (preimage_mono hb).trans hcov⟩
  choose a ha hv using localBasis
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun y ↦ (a y).val)
    (fun y ↦ isOpen_of_mem_countableBasis (a y).property)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, ha y⟩)
  refine ⟨s.image a, fun y ↦ ?_, fun B hB ↦ ?_⟩
  · obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨a z, Finset.mem_image_of_mem a hz, hy⟩
  · obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hB
    exact hv y

/-- Split each member of the ambient refinement by a disjoint family on the compact piece.
At each point, the projection onto the original indices is injective on the covering indices. -/
private theorem piece_dim {E : Type} [TopologicalSpace E] [T2Space E] [CompactSpace E]
    (p : X → Cube) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    {S : Set X} (hpass : ∀ F, ⋃₀ test p F = univ → Passes n (test p F) S)
    (r : E → X) (hr : Continuous r) (hi : Injective r) (hs : ∀ e, r e ∈ S) :
    CoveringDimLe n E := by
  classical
  have hl (C : Set E) (hc : IsCompact C) (hd : IsConnected C)
      (he : ∀ x ∈ C, ∀ y ∈ C, (p ∘ r) x = (p ∘ r) y) : C.Subsingleton := by
    have hsub : (r '' C).Subsingleton := by
      refine hlight _ (hc.image hr) (hd.image r hr.continuousOn) ?_
      rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact he x hx y hy
    exact fun _ hx _ hy ↦ hi (hsub (mem_image_of_mem r hx) (mem_image_of_mem r hy))
  refine coveringDimLe_of_finite_refinement fun k U hu hc ↦ ?_
  obtain ⟨F, hf, hsplit⟩ := basic_splitting (p ∘ r) (hp.comp hr) hl U hu hc
  have hfc : ⋃₀ test p F = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨B, hB, hx⟩ := hf (p x)
    exact mem_sUnion.mpr ⟨p ⁻¹' B.val, ⟨B, hB, rfl⟩, hx⟩
  obtain ⟨m, W, hw, hwc, hwo⟩ := hpass F hfc
  have each (j : Fin m) : ∃ V : Fin k → Set E, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      Pairwise (fun i l ↦ Disjoint (V i) (V l)) ∧ r ⁻¹' W j ⊆ ⋃ i, V i := by
    obtain ⟨_, ⟨B, hB, rfl⟩, hsub⟩ := (hw j).2
    obtain ⟨V, hv, hd, hvC⟩ := hsplit B hB
    exact ⟨V, hv, hd, fun _ h ↦ hvC (hsub h)⟩
  choose V hv hd hvC using each
  let Q (a : Fin m × Fin k) := r ⁻¹' W a.1 ∩ V a.1 a.2
  refine ⟨Fin m × Fin k, inferInstance, Q, fun a ↦ ⟨((hw a.1).1.preimage hr).inter
    (hv a.1 a.2).1, a.2, inter_subset_right.trans (hv a.1 a.2).2⟩, ?_, fun e ↦ ?_⟩
  · refine eq_univ_of_forall fun e ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hwc (hs e))
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hvC j hj)
    exact mem_iUnion.mpr ⟨(j, i), hj, hi⟩
  · refine (ncard_le_ncard_of_injOn (s := {a | e ∈ Q a}) (t := {j | r e ∈ W j})
      Prod.fst (fun a ha ↦ ha.1) ?_).trans
      (hwo (r e) (hs e))
    rintro ⟨j, i⟩ ha ⟨j', i'⟩ hb (he : j = j')
    subst j'
    have h : i = i' := by
      by_contra hne
      exact Set.disjoint_left.mp (hd j hne) ha.2 hb.2
    rw [h]

/-- A normal σ-compact space of dimension at most `n + 1` admitting a continuous map
to the countable cube which collapses no nondegenerate continuum has neighborhoods with
frontier of dimension at most `n`. -/
public theorem light_separator {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
    [SigmaCompactSpace X] {n : ℕ} (hdim : CoveringDimLe (n + 1) X)
    (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton)
    (A O : Set X) (hA : IsClosed A) (hO : IsOpen O) (hAO : A ⊆ O) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ V ⊆ O ∧ CoveringDimLe n (frontier V) := by
  have hc (F : Finset (countableBasis Cube)) : (test p F).Finite :=
    F.finite_toSet.image _
  have ho (F : Finset (countableBasis Cube)) : ∀ U ∈ test p F, IsOpen U := by
    rintro _ ⟨B, _, rfl⟩
    exact (isOpen_of_mem_countableBasis B.property).preimage hp
  obtain ⟨V, hv, ha, hvo, hpass⟩ := simultaneous hdim (test p) hc ho A O hA hO hAO
  refine ⟨V, hv, ha, hvo, ?_⟩
  have : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
  have : SigmaCompactSpace (frontier V) := isClosed_frontier.sigmaCompactSpace
  refine DimensionSum.coveringDimLe_of_closed_cover (compactCovering (frontier V))
    (fun i ↦ (isCompact_compactCovering _ i).isClosed) (iUnion_compactCovering _) (fun i ↦ ?_)
  have : CompactSpace (compactCovering (frontier V) i) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering _ i)
  exact piece_dim p hp hlight hpass (fun x ↦ x.val.val)
    (continuous_subtypeVal.comp continuous_subtypeVal)
    (Subtype.val_injective.comp Subtype.val_injective) (fun x ↦ x.val.property)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_011

-- Source: TbeOp0316/Inductive.lean
section _Consolidated_012

/-!
# Inductive dimension from the countable cube projection

The countable map supplied by the group lemma restricts to each closed frontier.
This suffices to lift covering dimension bounds to large inductive dimension bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The large inductive dimension bound for a σ-compact space mapping to the
countable cube without collapsing any nondegenerate continuum. -/
theorem large_of_countable_map {X : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [SigmaCompactSpace X] {n : ℕ} (hdim : CoveringDimLe n X)
    (p : X → (ℕ → unitInterval)) (hp : Continuous p)
    (hlight : ∀ C : Set X, IsCompact C → IsConnected C →
      (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton) :
    LargeInductiveDimLe n X := by
  induction n generalizing X with
  | zero => exact TbeOp1242.largeInductiveDimLe_zero_of_coveringDimLe_zero hdim
  | succ n ih =>
    intro A O hA hO hAO
    obtain ⟨V, hv, hav, hvo, hd⟩ := light_separator hdim p hp hlight A O hA hO hAO
    let : NormalSpace (frontier V) := isClosed_frontier.isClosedEmbedding_subtypeVal.normalSpace
    let : SigmaCompactSpace (frontier V) := isClosed_frontier.sigmaCompactSpace
    refine ⟨V, hv, hav, hvo, ih hd (p ∘ Subtype.val) (hp.comp continuous_subtypeVal) ?_⟩
    intro C hc hconn he
    have h := hlight (Subtype.val '' C) (hc.image continuous_subtypeVal)
      (hconn.image _ continuous_subtypeVal.continuousOn) (by
        rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
        exact he x hx y hy)
    intro x hx y hy
    exact Subtype.ext (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- A covering dimension bound implies the corresponding large inductive dimension
bound for σ-compact Hausdorff topological groups. -/
theorem sigma_large {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [SigmaCompactSpace G] {n : ℕ} (h : CoveringDimLe n G) :
    LargeInductiveDimLe n G := by
  obtain ⟨p, hp, hl⟩ := light_map h
  exact large_of_countable_map h p hp hl

/-- The compact second-countable case, used on metric factors. -/
theorem compact_large {M : Type} [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [SecondCountableTopology M] {n : ℕ} (h : CoveringDimLe n M) :
    LargeInductiveDimLe n M := by
  let := TopologicalSpace.metrizableSpaceMetric M
  obtain ⟨p, hp⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := M)
  exact large_of_countable_map h p hp.continuous fun _ _ _ he x hx y hy ↦
    hp.injective (he x hx y hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end
end _Consolidated_012
