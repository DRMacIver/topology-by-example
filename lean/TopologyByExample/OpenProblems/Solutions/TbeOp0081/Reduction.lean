/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Segments
public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Mixing
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.ThmOne.Scheme

/-!
# A criterion for a dimension gap in a cosmic group

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

variable {J : Type} {S : Set (ℝ × ℝ)}

/-- Injective first projection turns the planar selection property into the
Cantor-set condition for the thinned graph. -/
theorem Rich.hitsCantor (h : Rich S) {E : Set (ℝ × ℝ)}
    (hc : IsClosed E) (hi : InjOn Prod.fst E) : HitsCantor (S ∩ E) := by
  intro f hf inj hs
  have hr := hs.trans (closure_minimal inter_subset_right hc)
  have hi' : Injective (Prod.fst ∘ f) :=
    fun x y he ↦ inj (hi (hr (mem_range_self x)) (hr (mem_range_self y)) he)
  have hcard : Cardinal.continuum ≤ Cardinal.mk (Prod.fst '' range f) := by
    rw [← range_comp, Cardinal.mk_range_eq _ hi', Cardinal.mk_arrow,
      Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
      Cardinal.two_power_aleph0]
  obtain ⟨_, hz, t, rfl⟩ := h _ (isCompact_range hf).measurableSet hcard
  exact ⟨t, hz, hr (mem_range_self t)⟩

/-- Geometric data for the remaining construction. All topologies mentioned in the
input are Euclidean. The refined topology and the group are constructed in the proof. -/
structure PlanarFamily (J : Type) (S : Set (ℝ × ℝ)) extends GraphFamily J where
  /-- The countable exceptional sets. -/
  D : J → Set (ℝ × ℝ)
  nodes : ∀ i, D i ⊆ E i
  countable : ∀ i, (D i).Countable
  ordinary : ∀ i, ∀ z ∈ S ∩ ⋃ j, E j, z ∉ D i →
    ContinuousWithinAt (g i) (S ∩ ⋃ j, E j) z
  irrational : ∀ i, ∀ z ∈ E i, Irrational z.1
  /-- The common countable cover on which all coordinates are continuous. -/
  layers : ∃ L : ℕ → Set (ℝ × ℝ), S ∩ (⋃ i, E i) ⊆ ⋃ n, L n ∧
    ∀ n i, ContinuousOn (g i) (L n)
  /-- Each trace has the prescribed vertical intervals and attached sequences. -/
  segments : ∀ i, Nonempty (Segments (S ∩ E i) (fun x ↦ g i x.val))
  /-- Every potential separator contains a support. -/
  hits : ∀ K : Set (ℝ × ℝ), IsCompact K → (interior (Prod.fst '' K)).Nonempty →
    ∃ i, E i ⊆ K

namespace PlanarFamily

variable (P : PlanarFamily J S)

/-- Underlying subset with its unrefined topology. -/
def base := S ∩ ⋃ i, P.E i

private def chart (z : ℝ × ℝ) : Bool ⊕ J → ℝ :=
  Sum.elim (fun b ↦ if b then z.1 else z.2) fun i ↦ P.g i z

private theorem chart_ordinary {z : ℝ × ℝ} {A : Set (ℝ × ℝ)} (i : Bool ⊕ J)
    (h : ∀ j, i = Sum.inr j → ContinuousWithinAt (P.g j) A z) :
    ContinuousWithinAt (fun x ↦ P.chart x i) A z := by
  rcases i with ((_ | _) | i)
  · exact continuous_snd.continuousWithinAt
  · exact continuous_fst.continuousWithinAt
  · exact h i rfl

private theorem cosmic {X : Type} [TopologicalSpace X] {p : X → ℝ × ℝ}
    (hp : Continuous p) (hr : ∀ x, p x ∈ P.base)
    (he : IsEmbedding (P.chart ∘ p)) : IsCosmicSpace X := by
  have := he.t35Space
  obtain ⟨L, hL, hc⟩ := P.layers
  let A (n) := p ⁻¹' L n
  have hA : ⋃ n, A n = univ := by
    rw [show (⋃ n, A n) = p ⁻¹' (⋃ n, L n) from (preimage_iUnion).symm]
    exact eq_univ_of_forall fun x ↦ hL (hr x)
  refine isCosmicSpace_of_iUnion A hA fun n ↦ ?_
  let q : A n → L n := fun x ↦ ⟨p x, x.prop⟩
  let g : L n → Bool ⊕ J → ℝ := fun z ↦ P.chart z
  have hq : Continuous q := (hp.comp continuous_subtypeVal).subtype_mk _
  have hg : Continuous g := continuous_pi fun i ↦
    (continuousOn_iff_continuous_domRestrict.mp
      (show ContinuousOn (fun z ↦ P.chart z i) (L n) from
        fun z hz ↦ P.chart_ordinary i fun j _ ↦ hc n j z hz))
  have := (IsInducing.of_comp hq hg (he.isInducing.comp
    (IsInducing.subtypeVal (t := A n)))).secondCountableTopology
  exact exists_countable_network_of_secondCountable

private theorem trace {X : Type} [TopologicalSpace X] {p : X → ℝ × ℝ}
    (hS : Rich S) (hp : Continuous p) (hr : ∀ z ∈ P.base, ∃ x, p x = z)
    (he : IsEmbedding (P.chart ∘ p)) (i : J)
    {K : Set (ℝ × ℝ)} (hK : P.E i ⊆ K) : ¬ ZeroDimensionalSpace (p ⁻¹' K) := by
  have ha : S ∩ P.E i ⊆ P.base := inter_subset_inter_right _ (subset_iUnion _ i)
  choose f hf using fun z : ↥(S ∩ P.E i) ↦ hr z (ha z.prop)
  have hhit := hS.hitsCantor (P.compact i).isClosed
    (P.horizontal.mono (subset_iUnion P.E i))
  refine nonzero_of_segments he.isInducing hp (inter_subset_right.trans hK) hhit f hf
    (.inr i) ?_ ?_
  · intro j hj
    simp only [comp_apply, hf]
    apply ContinuousOn.domRestrict (s := S ∩ P.E i) (f := fun z ↦ P.chart z j)
    intro z hz
    apply P.chart_ordinary
    intro b hb
    have hn : z ∉ P.D b := fun hm ↦ disjoint_left.mp
      (P.disjoint (show b ≠ i from fun heq ↦ hj (hb.trans (congrArg Sum.inr heq))))
      (P.nodes b hm) hz.2
    exact (P.ordinary b z (ha hz) hn).mono ha
  · simp only [comp_apply, hf]
    exact Classical.choice (P.segments i)

private theorem chart_planarAt {X : Type} {p : X → ℝ × ℝ} (hr : ∀ x, p x ∈ P.base)
    {x : X} {i : Bool ⊕ J} (h : ∀ j, i = Sum.inr j → p x ∉ P.D j) :
    PlanarAt p (fun y ↦ (P.chart ∘ p) y i) x := by
  have hc := P.chart_ordinary (A := P.base) (z := p x) i
    fun j hj ↦ P.ordinary j (p x) (hr x) (h j hj)
  intro U ho hu
  obtain ⟨V, hv, hx, hs⟩ := mem_nhdsWithin.mp
    (hc.preimage_mem_nhdsWithin (ho.mem_nhds hu))
  intro hcl
  obtain ⟨_, hy, y, hny, rfl⟩ := mem_closure_iff.mp hcl V hv hx
  exact hny (hs ⟨hy, hr y⟩)


private theorem ball_support (z : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ i, P.E i ⊆ Metric.ball z ε := by
  obtain ⟨i, hi⟩ := P.hits _ (isCompact_closedBall z (ε / 2))
    ⟨z.1, interior_maximal (image_mono Metric.ball_subset_closedBall)
      (isOpenMap_fst _ Metric.isOpen_ball) ⟨z, Metric.mem_ball_self (half_pos hε), rfl⟩⟩
  exact ⟨i, hi.trans (Metric.closedBall_subset_ball (half_lt_self hε))⟩

include P in
/-- Construct the refined topology and the counterexample group from the geometric data. -/
theorem disproof (hS : Rich S) (hA : AvoidsPairs S) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  obtain ⟨j₀, _⟩ := P.ball_support (0, 0) one_pos
  have : Nonempty J := ⟨j₀⟩
  let p : P.base → ℝ × ℝ := Subtype.val
  let t : TopologicalSpace P.base := induced (P.chart ∘ p) inferInstance
  have he : IsEmbedding (P.chart ∘ p) := IsEmbedding.induced (by
    intro x y he
    exact Subtype.ext (Prod.ext (congrFun he (.inl true)) (congrFun he (.inl false))))
  have hp : Continuous p :=
    ((continuous_apply (Sum.inl true : Bool ⊕ J)).comp he.continuous).prodMk
      ((continuous_apply (Sum.inl false : Bool ⊕ J)).comp he.continuous)
  have hr (x : P.base) : p x ∈ P.base := x.prop
  have hsurj : ∀ z ∈ P.base, ∃ x, p x = z := fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩
  have hc := P.cosmic hp hr he
  have hgr : IsEmbedding fun x i ↦ (p x, P.g i (p x)) := by
    let r (w : J → (ℝ × ℝ) × ℝ) : Bool ⊕ J → ℝ :=
      Sum.elim (fun b ↦ if b then (w j₀).1.1 else (w j₀).1.2) fun i ↦ (w i).2
    have cr : Continuous r := by
      refine continuous_pi ?_
      rintro ((_ | _) | i)
      · exact (continuous_apply j₀).fst.snd
      · exact (continuous_apply j₀).fst.fst
      · exact (continuous_apply i).snd
    exact .of_comp (continuous_pi fun i ↦ hp.prodMk ((continuous_apply (Sum.inr i : Bool ⊕ J)).comp
      he.continuous)) cr he
  have hi (x) : Irrational (p x).1 := by
    obtain ⟨i, h⟩ := mem_iUnion.mp (hr x).2
    exact P.irrational i _ h
  refine disproof_of_finite_powers hc
    (P.dim_powers hc hA p (fun x ↦ (hr x).1) hi (fun x ↦ (hr x).2) hgr)
    (not_smallInductiveDimLe_of_plane hc he.isInducing hp ?_ ?_ ?_ ?_)
  · intro z
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨i, hi⟩ := P.ball_support z hε
    obtain ⟨a, _⟩ := (Classical.choice (P.segments i)).root
    obtain ⟨x, hx⟩ := hsurj a ⟨a.prop.1, mem_iUnion.mpr ⟨i, a.prop.2⟩⟩
    exact ⟨_, mem_range_self x, by rw [hx, dist_comm]; exact hi a.prop.2⟩
  · rintro (b | i)
    · exact (countable_empty).mono fun _ hx ↦ hx (P.chart_planarAt hr fun _ hj ↦
        (Sum.inl_ne_inr hj).elim)
    · refine ((P.countable i).preimage (show Injective p from Subtype.val_injective)).mono
        fun x hx ↦ by_contra fun hn ↦ hx (P.chart_planarAt hr fun j hj ↦ ?_)
      exact Sum.inr.inj hj ▸ hn
  · have hn := P.trace hS hp hsurj he j₀ (Subset.refl _)
    have hne : ¬ p ⁻¹' P.E j₀ ⊆ p ⁻¹' P.D j₀ := by
      intro hsub
      have := hc.1
      have := hc.2.1
      exact hn (zeroDimensionalSpace_of_countable_set (((P.countable _).preimage
        (show Injective p from Subtype.val_injective)).mono hsub))
    obtain ⟨x, hx, hx'⟩ := not_subset.mp hne
    refine ⟨x, fun i ↦ P.chart_planarAt hr fun j _ hj ↦ ?_⟩
    by_cases h : j₀ = j
    · subst j
      exact hx' hj
    · exact disjoint_left.mp (P.disjoint h) hx (P.nodes j hj)
  · intro K hK hk
    obtain ⟨i, hi⟩ := P.hits K hK hk
    exact P.trace hS hp hsurj he i hi

end PlanarFamily

/-- Reduction to the existence of compatible compactly supported graphs on a planar
set meeting every Borel set with continuum many distinct first coordinates. -/
theorem disproof_of_planar_families
    (h : ∀ S : Set (ℝ × ℝ), Rich S → ∃ J : Type, Nonempty (PlanarFamily J S)) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  obtain ⟨S, hr, ha⟩ := exists_rich_avoidsPairs
  obtain ⟨_, ⟨P⟩⟩ := h S hr
  exact P.disproof hr ha

end TopologyByExample.OpenProblems.TierS.Op0081
