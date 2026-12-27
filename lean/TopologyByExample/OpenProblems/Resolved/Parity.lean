/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.Core
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.RaikovCompleteAbelian
import Mathlib.Data.Finsupp.Encodable
import Mathlib.Data.Finsupp.Weight
import Mathlib.Topology.Algebra.GroupCompletion

/-!
# TBE-OP-2428: an `ω`-narrow group and functions on its `G_δ`-closure

Let `L` be the Boolean group of finite subsets of `ω₁ × {0, 1}`, and for a countable ordinal `δ`
let `U_δ` be the subgroup of the sets with an even number of elements, all with first coordinate
at least `δ`. These subgroups form a base at zero of a Hausdorff group topology, and each has
countable index, so the group is `ω`-narrow. The singletons `{(γ, i)}` form a Cauchy net whose
limit `z` in the completion belongs to the `G_δ`-closure of `L`. The function which is one on the
sets with an odd number of elements that have an element `(γ, 1)` with `γ` the least first
coordinate, and zero elsewhere, is locally constant. It is one at all `{(γ, 1)}` and zero at all
`{(γ, 0)}`, so it has no continuous extension to `z`.

The question is Problem 6.13 in A. V. Arhangel'skii's survey in *Recent Progress in General
Topology II* (2002), for the property that every continuous real function extends to the
`G_δ`-closure in the Raĭkov completion.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.RecentProgress2

namespace TopologyByExample.OpenProblems.Resolved.Parity

/-- The Boolean group of finite subsets of `ω₁ × {0, 1}`. -/
private def L : Type := (OmegaOne × Bool) →₀ ZMod 2

private noncomputable instance : AddCommGroup L :=
  inferInstanceAs (AddCommGroup ((OmegaOne × Bool) →₀ ZMod 2))

/-- The coordinates of an element. -/
private def ev (g : L) (p : OmegaOne × Bool) : ZMod 2 :=
  (show (OmegaOne × Bool) →₀ ZMod 2 from g) p

/-- The parity of the number of elements. -/
private noncomputable def par : L →+ ZMod 2 :=
  (Finsupp.degree : ((OmegaOne × Bool) →₀ ZMod 2) →+ ZMod 2)

private theorem ev_add (g h : L) (p : OmegaOne × Bool) : ev (g + h) p = ev g p + ev h p := rfl

private theorem ev_neg (g : L) (p : OmegaOne × Bool) : ev (-g) p = -ev g p := rfl

private theorem ev_sub (g h : L) (p : OmegaOne × Bool) : ev (g - h) p = ev g p - ev h p := rfl

private theorem ev_zero (p : OmegaOne × Bool) : ev 0 p = 0 := rfl

private theorem ext {g h : L} (H : ∀ p, ev g p = ev h p) : g = h := Finsupp.ext H

/-- Every element vanishes beyond some countable ordinal. -/
private theorem exists_bound (g : L) : ∃ δ, ∀ p, ev g p ≠ 0 → p.1 < δ := by
  classical
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    ((Finsupp.support (show (OmegaOne × Bool) →₀ ZMod 2 from g)).finite_toSet.countable.image
      Prod.fst)
  obtain ⟨δ, hδ⟩ := exists_gt β
  exact ⟨δ, fun p hp ↦ (hβ ⟨p, Finsupp.mem_support_iff.2 hp, rfl⟩).trans_lt hδ⟩

/-- The subgroups of even sets beyond a countable ordinal. -/
private noncomputable def S : ZeroNhds.System L OmegaOne where
  U δ := {g | par g = 0 ∧ ∀ p : OmegaOne × Bool, p.1 < δ → ev g p = 0}
  ne := ⟨⊥⟩
  zero_mem _ := ⟨map_zero _, fun _ _ ↦ rfl⟩
  dir α β := ⟨max α β, fun _ hg ↦
    ⟨⟨hg.1, fun p hp ↦ hg.2 p (hp.trans_le (le_max_left _ _))⟩,
      ⟨hg.1, fun p hp ↦ hg.2 p (hp.trans_le (le_max_right _ _))⟩⟩⟩
  opn δ g hg := ⟨δ, fun u hu ↦ ⟨by rw [map_add, hg.1, hu.1, add_zero], fun p hp ↦ by
    rw [ev_add, hg.2 p hp, hu.2 p hp, add_zero]⟩⟩

private theorem mem_U {δ : OmegaOne} {g : L} :
    g ∈ S.U δ ↔ par g = 0 ∧ ∀ p : OmegaOne × Bool, p.1 < δ → ev g p = 0 := Iff.rfl

private noncomputable instance : TopologicalSpace L := S.top

private instance : IsTopologicalAddGroup L where
  continuous_add := S.continuous_add fun δ ↦ ⟨δ, fun u hu v hv ↦
    ⟨by rw [map_add, hu.1, hv.1, add_zero], fun p hp ↦ by
      rw [ev_add, hu.2 p hp, hv.2 p hp, add_zero]⟩⟩
  continuous_neg := S.continuous_neg fun δ ↦ ⟨δ, fun u hu ↦
    ⟨by rw [map_neg, hu.1, neg_zero], fun p hp ↦ by rw [ev_neg, hu.2 p hp, neg_zero]⟩⟩

private instance : T2Space L := S.t2 fun g hg ↦ by
  obtain ⟨δ, hδ⟩ := exists_bound g
  refine ⟨δ, fun u hu v hv h ↦ hg (ext fun p ↦ ?_)⟩
  by_contra hp
  have hlt := hδ p hp
  have := congrArg (ev · p) h
  simp only [ev_add, hu.2 p hlt, hv.2 p hlt, add_zero] at this
  exact hp this

private noncomputable instance : UniformSpace L := IsTopologicalAddGroup.rightUniformSpace L

private instance : IsUniformAddGroup L := isUniformAddGroup_of_addCommGroup

/-- The group is `ω`-narrow. -/
private theorem narrow : IsOmegaNarrowGroup (Multiplicative L) := by
  refine ⟨inferInstance, fun U hU h1 ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := S.mem_nhds_iff.1 (hU.mem_nhds h1 : U ∈ @nhds L S.top 0)
  have : Countable {p : OmegaOne × Bool // p.1 < δ} := by
    have := (OmegaOne.countable_Iio δ).to_subtype
    refine Injective.countable (f := fun p : {p : OmegaOne × Bool // p.1 < δ} ↦
      ((⟨p.val.1, p.property⟩ : Iio δ), p.val.2)) fun p q h ↦ ?_
    simp only [Prod.mk.injEq, Subtype.mk.injEq] at h
    exact Subtype.ext (Prod.ext h.1 h.2)
  let q : L → ZMod 2 × ({p : OmegaOne × Bool // p.1 < δ} →₀ ZMod 2) := fun g ↦
    (par g, Finsupp.subtypeDomain _ (show (OmegaOne × Bool) →₀ ZMod 2 from g))
  refine ⟨range fun y : range q ↦ Multiplicative.ofAdd y.property.choose, countable_range _,
    eq_univ_of_forall fun g ↦ ?_⟩
  let y : range q := ⟨q g.toAdd, mem_range_self _⟩
  have hy : q y.property.choose = q g.toAdd := y.property.choose_spec
  refine mem_iUnion₂.2
    ⟨_, mem_range_self y, Multiplicative.ofAdd (g.toAdd - y.property.choose), ?_, ?_⟩
  · have hm : g.toAdd - y.property.choose ∈ S.U δ := by
      refine ⟨by rw [map_sub, sub_eq_zero]; exact (congrArg Prod.fst hy).symm, fun p hp ↦ ?_⟩
      rw [ev_sub, sub_eq_zero]
      exact (DFunLike.congr_fun (congrArg Prod.snd hy) ⟨p, hp⟩).symm
    have := hδ _ hm
    rwa [zero_add] at this
  · exact add_sub_cancel (y.property.choose) g.toAdd

/-- The singletons. -/
private noncomputable def v (p : OmegaOne × Bool) : L :=
  (Finsupp.single p 1 : (OmegaOne × Bool) →₀ ZMod 2)

private theorem ev_v (p q : OmegaOne × Bool) : ev (v p) q = if p = q then 1 else 0 := by
  classical
  exact Finsupp.single_apply

private theorem par_v (p : OmegaOne × Bool) : par (v p) = 1 := Finsupp.degree_single _ _

/-- The filter of cofinal sets of singletons. -/
private noncomputable def l : Filter (OmegaOne × Bool) := comap Prod.fst atTop

private instance : l.NeBot := comap_neBot fun s hs ↦ by
  obtain ⟨a, ha⟩ := Filter.nonempty_of_mem hs
  exact ⟨(a, true), ha⟩

private theorem eventually_l (δ : OmegaOne) : ∀ᶠ p in l, δ ≤ p.1 :=
  (eventually_ge_atTop δ).comap _

private theorem tendsto_l (b : Bool) : Tendsto (fun γ : OmegaOne ↦ (γ, b)) atTop l :=
  tendsto_comap_iff.2 tendsto_id

private theorem cauchy_v : Cauchy (map v l) := by
  refine (IsUniformAddGroup.cauchy_map_iff_tendsto _ _).2 ⟨inferInstance, ?_⟩
  refine S.tendsto_iff.2 fun δ ↦ ?_
  filter_upwards [(eventually_l δ).prod_mk (eventually_l δ)] with p hp
  rw [sub_zero]
  refine ⟨by rw [map_sub, par_v, par_v, sub_self], fun q hq ↦ ?_⟩
  rw [ev_sub, ev_v, ev_v, ite_eq_right, ite_eq_right, sub_self]
  · rintro rfl
    exact absurd hq (not_lt.2 hp.2)
  · rintro rfl
    exact absurd hq (not_lt.2 hp.1)

/-- The odd sets whose least first coordinate `γ` occurs in an element `(γ, 1)`. -/
private def E : Set L :=
  {g | par g ≠ 0 ∧ ∃ γ, ev g (γ, true) ≠ 0 ∧ ∀ p : OmegaOne × Bool, p.1 < γ → ev g p = 0}

private theorem isClopen_E : IsClopen E := by
  have key (g : L) : ∃ δ, ∀ u ∈ S.U δ, (g + u ∈ E ↔ g ∈ E) := by
    obtain ⟨δ, hδ⟩ := exists_bound g
    refine ⟨δ, fun u hu ↦ ?_⟩
    have hp : par (g + u) = par g := by rw [map_add, hu.1, add_zero]
    have he (p : OmegaOne × Bool) (h : p.1 < δ) : ev (g + u) p = ev g p := by
      rw [ev_add, hu.2 p h, add_zero]
    change (par (g + u) ≠ 0 ∧ _) ↔ (par g ≠ 0 ∧ _)
    rw [hp]
    refine and_congr_right fun hg ↦ ?_
    constructor
    · rintro ⟨γ, h1, h2⟩
      obtain ⟨p, hp0⟩ : ∃ p, ev g p ≠ 0 := by
        by_contra! hc
        exact hg (by rw [show g = 0 from ext hc, map_zero])
      have hγ : γ < δ := by
        refine lt_of_le_of_lt (not_lt.1 fun hlt ↦ hp0 ?_) (hδ p hp0)
        rw [← he p (hδ p hp0)]
        exact h2 p hlt
      exact ⟨γ, by rwa [← he (γ, true) hγ], fun q hq ↦ by
        rw [← he q (hq.trans hγ)]
        exact h2 q hq⟩
    · rintro ⟨γ, h1, h2⟩
      have hγ : γ < δ := hδ _ h1
      exact ⟨γ, by rwa [he (γ, true) hγ], fun q hq ↦ by
        rw [he q (hq.trans hγ)]
        exact h2 q hq⟩
  refine ⟨⟨fun g hg ↦ ?_⟩, fun g hg ↦ ?_⟩
  · obtain ⟨δ, h⟩ := key g
    exact ⟨δ, fun u hu hm ↦ hg ((h u hu).1 hm)⟩
  · obtain ⟨δ, h⟩ := key g
    exact ⟨δ, fun u hu ↦ (h u hu).2 hg⟩

private theorem v_mem_E (γ : OmegaOne) (b : Bool) : v (γ, b) ∈ E ↔ b = true := by
  constructor
  · rintro ⟨-, δ, h, -⟩
    rw [ev_v] at h
    have : (γ, b) = (δ, true) := by
      by_contra hc
      exact h (ite_eq_right hc)
    exact (Prod.ext_iff.1 this).2
  · rintro rfl
    refine ⟨by rw [par_v]; decide, γ, by rw [ev_v, ite_eq_left rfl]; decide, fun p hp ↦ ?_⟩
    rw [ev_v, ite_eq_right]
    rintro rfl
    exact lt_irrefl _ hp

/-- The completion, written multiplicatively. -/
private abbrev R : Type := Multiplicative (UniformSpace.Completion L)

/-- The embedding into the completion. -/
private noncomputable def j : Multiplicative L →* R :=
  AddMonoidHom.toMultiplicative UniformSpace.Completion.toCompl

private theorem j_apply (g : L) :
    j (Multiplicative.ofAdd g) = Multiplicative.ofAdd (g : UniformSpace.Completion L) := rfl

private theorem isRaikovCompletion : IsRaikovCompletion (Multiplicative L) R j :=
  ⟨raikovCompleteGroup_multiplicative (UniformSpace.Completion L),
    (UniformSpace.Completion.isUniformEmbedding_coe L).isEmbedding,
    (UniformSpace.Completion.denseRange_coe : DenseRange ((↑) : L → UniformSpace.Completion L))⟩

/-- **TBE-OP-2428** is refuted: an `ω`-narrow Hausdorff group with a continuous real function that
does not extend to the `G_δ`-closure in the Raĭkov completion. -/
theorem op2428 : ¬ TkacenkoOmegaNarrowGroupIsPTGroup := by
  classical
  intro h
  obtain ⟨-, -, hE⟩ := h (Multiplicative L) inferInstance (inferInstanceAs (T2Space L)) narrow
  let f : Multiplicative L → ℝ := fun g ↦ if g.toAdd ∈ E then 1 else 0
  have hf : Continuous f := continuous_const.if
    (fun a ha ↦ by
      have : a ∈ frontier E := ha
      rw [isClopen_E.frontier_eq] at this
      exact absurd this (notMem_empty a)) continuous_const
  obtain ⟨g, hg, hgf⟩ := hE R j isRaikovCompletion f hf
  obtain ⟨z, hz⟩ : ∃ z : UniformSpace.Completion L,
      Tendsto (fun p ↦ (v p : UniformSpace.Completion L)) l (𝓝 z) := by
    have hc := cauchy_v.map (UniformSpace.Completion.uniformContinuous_coe L)
    exact cauchy_map_iff_exists_tendsto.1 (by rwa [Filter.map_map] at hc)
  have hzG : Multiplicative.ofAdd z ∈ gDeltaClosure (range j) := by
    rintro G ⟨T, hT, hTc, rfl⟩ hzT
    have hev (t : Set R) (ht : t ∈ T) :
        ∃ δ : OmegaOne, ∀ p : OmegaOne × Bool, δ ≤ p.1 → j (Multiplicative.ofAdd (v p)) ∈ t := by
      have h1 : ∀ᶠ p in l, j (Multiplicative.ofAdd (v p)) ∈ t :=
        hz ((hT t ht).mem_nhds (hzT t ht))
      obtain ⟨s, hs, hst⟩ := mem_comap.1 h1
      obtain ⟨δ, hδ⟩ := mem_atTop_sets.1 hs
      exact ⟨δ, fun p hp ↦ hst (hδ _ hp)⟩
    choose! δ hδ using hev
    obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hTc.image δ)
    exact ⟨j (Multiplicative.ofAdd (v (β, true))),
      fun t ht ↦ hδ t ht _ (hβ (mem_image_of_mem δ ht)), mem_range_self _⟩
  have hlim (b : Bool) : Tendsto (fun γ : OmegaOne ↦ f (Multiplicative.ofAdd (v (γ, b)))) atTop
      (𝓝 (g ⟨_, hzG⟩)) := by
    have h1 : Tendsto (fun γ : OmegaOne ↦ (⟨j (Multiplicative.ofAdd (v (γ, b))),
        fun _ _ h ↦ ⟨_, h, _, rfl⟩⟩ : gDeltaClosure (range j))) atTop (𝓝 ⟨_, hzG⟩) :=
      tendsto_subtype_rng.2 (hz.comp (tendsto_l b))
    exact ((hg.tendsto _).comp h1).congr fun γ ↦ hgf _
  have h1 := hlim true
  have h0 := hlim false
  have e1 (γ : OmegaOne) : f (Multiplicative.ofAdd (v (γ, true))) = 1 :=
    ite_eq_left ((v_mem_E γ true).2 rfl)
  have e0 (γ : OmegaOne) : f (Multiplicative.ofAdd (v (γ, false))) = 0 :=
    ite_eq_right fun h ↦ Bool.false_ne_true ((v_mem_E γ false).1 h)
  simp only [e1, e0] at h1 h0
  exact one_ne_zero ((tendsto_nhds_unique h1 tendsto_const_nhds).symm.trans
    (tendsto_nhds_unique h0 tendsto_const_nhds))

end TopologyByExample.OpenProblems.Resolved.Parity
