/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman (adapted portions), Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.SetTheory.Cardinal.Defs
public import Mathlib.Topology.Defs.Sequences
public import Mathlib.Topology.UnitInterval
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.Module.ModuleTopology
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer068

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer070`

DAG-level domain-clustered bundle of 8 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SorgenfreyProducts.lean
section _Consolidated_001

/-!
# No normal topological group contains a closed copy of the Sorgenfrey line

Suppose that e embeds the Sorgenfrey line as a closed subspace of G.
For 0 ≤ t ≤ 1 consider the products e(t)e(−t). As in Lucas Wiman's solution
of TBE-OP-0688, no free ultrafilter on the interval can make these products
converge. The two orientations force exactly one factor to converge, whereas
group operations would then give convergence of both factors.

This shows that every subset of the product image is closed, and that each
fiber is finite. Hence we have a closed discrete set of size continuum.
It lies in the closure of a separable subspace, the continuous image of the
Sorgenfrey plane under multiplication of the two embedded factors. Jones's
lemma on that closed separable subspace contradicts normality.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
The imported one-sided ultrafilter lemma and the free abelian group lemma
are due to Lucas Wiman's contributions. Parts of the cancellation argument
and the reductions to additive groups adapt his Lean proofs.
-/

open Filter Set Topology TopologicalSpace Cardinal Function
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.SorgenfreyProducts

private abbrev K := Icc (0 : ℝ) 1

private theorem lift_limit {G : Type} [TopologicalSpace G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) {F : Ultrafilter ℝ}
    {u : ℝ → SorgenfreyLine} {y : G} (hy : Tendsto (e ∘ u) F (𝓝 y)) :
    ∃ x, Tendsto u F (𝓝 x) := by
  obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
    (Eventually.of_forall fun t => mem_range_self (u t))
  exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- The anti-diagonal product can only converge along a principal ultrafilter. -/
private theorem principal {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {e : SorgenfreyLine → G} (he : IsClosedEmbedding e) (F : Ultrafilter ℝ)
    (hF : (F : Filter ℝ) ≤ 𝓟 K) (y : G)
    (hy : Tendsto (fun t : ℝ => e (toReal.symm t) * e (toReal.symm (-t))) F (𝓝 y)) :
    ∃ x : ℝ, ({x} : Set ℝ) ∈ (F : Filter ℝ) := by
  by_contra h
  have hfree (x : ℝ) : ({x}ᶜ : Set ℝ) ∈ (F : Filter ℝ) :=
    (F.mem_or_compl_mem {x}).resolve_left fun hx => h ⟨x, hx⟩
  obtain ⟨a, _, ha⟩ := isCompact_Icc.ultrafilter_le_nhds F hF
  let P (t : ℝ) := e (toReal.symm t)
  let N (t : ℝ) := e (toReal.symm (-t))
  rcases TbeOp0688.one_sided F a ha hfree with ⟨hp, hn⟩ | ⟨hn, hp⟩
  · have hP : Tendsto P F (𝓝 (P a)) := (he.continuous.tendsto _).comp hp
    have hN : Tendsto N F (𝓝 ((P a)⁻¹ * y)) := by
      simpa only [P, N, inv_mul_cancel_left] using hP.inv.mul hy
    obtain ⟨z, hz⟩ := lift_limit he hN
    exact hn z hz
  · have hN : Tendsto N F (𝓝 (N a)) := (he.continuous.tendsto _).comp hn
    have hP : Tendsto P F (𝓝 (y * (N a)⁻¹)) := by
      simpa only [P, N, mul_inv_cancel_right] using hy.mul hN.inv
    obtain ⟨z, hz⟩ := lift_limit he hP
    exact hp z hz

variable {X : Type} [TopologicalSpace X]

private def OnlyPrincipal (f : ℝ → X) := ∀ (F : Ultrafilter ℝ), (F : Filter ℝ) ≤ 𝓟 K →
  ∀ y, Tendsto f F (𝓝 y) → ∃ x : ℝ, ({x} : Set ℝ) ∈ (F : Filter ℝ)

private theorem closed_image [T2Space X] {f : ℝ → X} (h : OnlyPrincipal f)
    {s : Set ℝ} (hs : s ⊆ K) : IsClosed (f '' s) := by
  apply isClosed_of_closure_subset
  intro y hy
  have hm : MapClusterPt y (𝓟 s) f := by
    rw [MapClusterPt, map_principal]
    exact mem_closure_iff_clusterPt.mp hy
  obtain ⟨F, hF, hf⟩ := mapClusterPt_iff_ultrafilter.mp hm
  obtain ⟨x, hx⟩ := h F (hF.trans (principal_mono.mpr hs)) y hf
  have he : ∀ᶠ z in (F : Filter ℝ), z = x := hx
  have hb : ∀ᶠ z in (F : Filter ℝ), z ∈ s := le_principal_iff.mp hF
  obtain ⟨_, rfl, hx'⟩ := (he.and hb).exists
  exact ⟨_, hx', tendsto_nhds_unique (tendsto_const_nhds.congr' (he.mono fun z hz =>
    congrArg f hz.symm)) hf⟩

private theorem finite_fiber {f : ℝ → X} (h : OnlyPrincipal f) (y : X) :
    {x ∈ K | f x = y}.Finite := by
  let s := {x ∈ K | f x = y}
  by_contra hn
  have : NeBot (cofinite ⊓ 𝓟 s) := by
    apply frequently_mem_iff_neBot.mp
    intro he
    apply hn
    simpa [s] using mem_cofinite.mp (show sᶜ ∈ cofinite from he)
  obtain ⟨F, hF⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 s)
  have hs : ∀ᶠ z in (F : Filter ℝ), z ∈ s := le_principal_iff.mp (hF.trans inf_le_right)
  obtain ⟨x, hx⟩ := h F (le_principal_iff.mpr (hs.mono fun _ hz => hz.1)) y
    (tendsto_const_nhds.congr' (hs.mono fun _ hz => hz.2.symm))
  have hne : ∀ᶠ z in (F : Filter ℝ), z ≠ x :=
    (hF.trans inf_le_left) (show {x}ᶜ ∈ cofinite by simp)
  exact (hne.and (show ∀ᶠ z in (F : Filter ℝ), z = x from hx)).exists.elim
    fun _ hz => hz.1 hz.2

private theorem large_image {f : ℝ → X} (h : OnlyPrincipal f) : 𝔠 ≤ #(f '' K) := by
  have count (y : X) : Countable {x ∈ K | f x = y} := (finite_fiber h y).countable
  choose u hu using fun y => Countable.exists_injective_nat ↥{x ∈ K | f x = y}
  let g (x : K) : ↥(f '' K) × ℕ := (⟨f x, mem_image_of_mem f x.property⟩,
    u (f x) ⟨x.val, x.property, rfl⟩)
  have hg : Injective g := by
    intro x z he
    have e : f x = f z := congrArg (fun p => p.1.val) he
    have eq : ∀ (x : K) (y : X) (ey : f x = y), (g x).2 = u y ⟨x.val, x.property, ey⟩ :=
      by rintro x _ rfl; rfl
    have he' : (g x).2 = (g z).2 := congrArg Prod.snd he
    rw [eq x _ e, eq z _ rfl] at he'
    have hval := congrArg Subtype.val (hu _ he')
    exact Subtype.ext hval
  have hc := mk_le_of_injective hg
  rw [mk_Icc_real zero_lt_one, mk_prod, lift_id, lift_id, mk_nat] at hc
  exact (le_max_iff.mp (hc.trans (mul_le_max_of_aleph0_le_right le_rfl))).resolve_right
    aleph0_lt_continuum.not_ge

private theorem discrete_image [T2Space X] {f : ℝ → X} (h : OnlyPrincipal f) :
    IsDiscrete (f '' K) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro y hy
  have hc : IsClosed (f '' K \ {y}) := by
    rw [← image_sdiff_preimage]
    exact closed_image h sdiff_subset
  refine ⟨_, hc.isOpen_compl, ?_⟩
  ext x
  by_cases hxy : x = y
  · simp only [hxy, mem_inter_iff, mem_compl_iff, Set.mem_sdiff, hy, mem_singleton_iff,
      not_true_eq_false, and_false, not_false_eq_true, and_self]
  · simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_image, mem_Icc, mem_singleton_iff,
      hxy, not_false_eq_true, and_true, not_exists, not_and, and_imp, iff_false, imp_self]

/-- Apply Jones's lemma inside the closure of a countable set. -/
private theorem jones [NormalSpace X] {s : Set X}
    (hs : IsSeparable s) (hc : IsClosed s) (hd : IsDiscrete s) (hl : 𝔠 ≤ #s) : False := by
  obtain ⟨c, hcount, hsub⟩ := hs
  have : Countable c := hcount
  have : SeparableSpace (closure c) :=
    ((denseRange_inclusion_iff (subset_closure (s := c))).mpr subset_rfl).separableSpace
      (continuous_inclusion _)
  have : NormalSpace (closure c) := isClosed_closure.isClosedEmbedding_subtypeVal.normalSpace
  let D := (Subtype.val : closure c → X) ⁻¹' s
  let e (x : s) : D := ⟨⟨x.val, hsub x.property⟩, x.property⟩
  exact not_normalSpace_of_exists_closed_discrete_continuum_le
    ⟨D, hc.preimage continuous_subtypeVal,
      hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective,
      hl.trans (mk_le_of_injective (show Injective e from fun _ _ h =>
        Subtype.ext (congrArg (fun t => t.val.val) h)))⟩ ‹_›

open ArhangelskiiTkachenkoGroups1 ArhangelskiiTkachenkoGroups2
open Opit1MobiOrderedCpMauldin CpTheoryAndFunctionSpaces

/-- The Sorgenfrey line has no closed embedding into a normal Hausdorff group. -/
public theorem op0310 : ¬ At192SorgenfreyLineClosedInNormalGroup := by
  rintro ⟨G, _, _, e, _, _, _, he⟩
  let m (p : SorgenfreyLine × SorgenfreyLine) := e p.1 * e p.2
  let f (t : ℝ) := m (toReal.symm t, toReal.symm (-t))
  have h : OnlyPrincipal f := principal he
  have hm : Continuous m := (he.continuous.comp continuous_fst).mul
    (he.continuous.comp continuous_snd)
  have hs : IsSeparable (f '' K) := (isSeparable_range hm).mono (by
    rintro _ ⟨t, _, rfl⟩
    exact ⟨_, rfl⟩)
  exact jones hs (closed_image h subset_rfl) (discrete_image h) (large_image h)

/-! ## Consequences for closed embeddings -/

/-- Even a perfectly normal example cannot always be embedded as requested. -/
public theorem op0230 : ¬ At191NormalSpaceClosedInNormalGroup := by
  intro h
  exact op0310 (h SorgenfreyLine inferInstance inferInstance)

/-- Paracompactness of both spaces does not suffice either. -/
public theorem op0231 : ¬ At193ParacompactSpaceClosedInParacompactGroup := by
  intro h
  obtain ⟨G, g, t, e, hg, ht, _, he⟩ := h SorgenfreyLine inferInstance inferInstance
  exact op0310 ⟨G, g, t, e, hg, ht, inferInstance, he⟩

/-- In particular, the prescribed topology on the abstract free abelian group
need not exist. -/
public theorem op1940 : ¬ FreeAbelianGroupNormalSpaceNormalTopologyClosed := by
  intro h
  obtain ⟨t, ht, h₂, hn, he⟩ := h SorgenfreyLine _ _ inferInstance inferInstance
    (TbeOp1139.isAbstractFreeAbelianGroup_abelianization_freeGroup _)
  exact op0310 ⟨Group.Abelianization (FreeGroup SorgenfreyLine),
    inferInstance, t, _, ht, h₂, hn, he⟩

/-- Pointwise addition gives the same obstruction in every normal Cₚ space. -/
public theorem op1067 : ¬ SorgenfreyLineClosedInNormalCp := by
  rintro ⟨X, _, f, _, hn, hf⟩
  let A : AddSubgroup (X → ℝ) :=
    { carrier := {g | Continuous g}
      zero_mem' := continuous_const
      add_mem' := fun hx hy => hx.add hy
      neg_mem' := fun hx => hx.neg }
  have ht : IsTopologicalGroup (Multiplicative A) :=
    { continuous_mul := (continuous_add : Continuous fun p : A × A => p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : A => -x) }
  exact op0310 ⟨Multiplicative A, inferInstance, inferInstance, f, ht,
    inferInstanceAs (T2Space A), hn, hf⟩

private theorem no_tvs {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    {f : SorgenfreyLine → E} (ht : IsRealTvs E) (hn : NormalSpace E)
    (hf : IsClosedEmbedding f) : False := by
  have hg : IsTopologicalGroup (Multiplicative E) :=
    { continuous_mul := ht.2.1
      continuous_inv := ht.2.2.1 }
  exact op0310 ⟨Multiplicative E, inferInstance, inferInstance, f, hg, ht.1, hn, hf⟩

/-- The universal embedding assertion fails for normal linear spaces. -/
public theorem op1426 : ¬ EveryNormalClosedInNormalTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hn, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  exact no_tvs ht hn hf

/-- The universal embedding assertion fails for normal locally convex spaces. -/
public theorem op1425 : ¬ EveryNormalClosedInNormalLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hn, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  exact no_tvs ht.1 hn hf

/-- The universal embedding assertion fails for paracompact linear spaces. -/
public theorem op1428 : ¬ EveryParacompactClosedInParacompactTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, _, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  have : T2Space E := ht.1
  exact no_tvs ht inferInstance hf

/-- The universal embedding assertion fails for paracompact locally convex spaces. -/
public theorem op1427 : ¬ EveryParacompactClosedInParacompactLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, _, hf⟩ := h SorgenfreyLine inferInstance inferInstance
  have : T2Space E := ht.1.1
  exact no_tvs ht.1 inferInstance hf

private theorem line_cwn : IsCollectionwiseNormal SorgenfreyLine := by
  have : CollectionwiseNormalSpace SorgenfreyLine := collectionwiseNormalSpace_of_paracompactSpace
  intro ι H hc hd
  obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H hc hd
  exact ⟨U, fun i => ⟨ho i, hs i⟩, hp⟩

private theorem normal_of_cwn (h : IsCollectionwiseNormal X) : NormalSpace X := by
  have : CollectionwiseNormalSpace X := by
    constructor
    intro s hc hd
    obtain ⟨U, ho, hp⟩ := h s (fun x => x.val) (fun x => hc _ x.property) hd
    exact ⟨U, fun i => (ho i).1, fun i => (ho i).2, hp⟩
  infer_instance

/-- The universal embedding assertion fails for collectionwise normal linear spaces. -/
public theorem op1870 : ¬ EveryCwnClosedInCwnTvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hc, hf⟩ := h SorgenfreyLine inferInstance line_cwn
  exact no_tvs ht (normal_of_cwn hc) hf

/-- The same holds for collectionwise normal locally convex spaces. -/
public theorem op2284 : ¬ EveryCwnClosedInCwnLctvs := by
  intro h
  obtain ⟨E, _, _, _, f, ht, hc, hf⟩ := h SorgenfreyLine inferInstance line_cwn
  exact no_tvs ht.1 (normal_of_cwn hc) hf

/-- Collectionwise normality does not guarantee a closed embedding in a normal Cₚ. -/
public theorem op2285 : ¬ EveryCwnClosedInNormalCp := by
  intro h
  exact op1067 (h SorgenfreyLine inferInstance line_cwn)

end TopologyByExample.OpenProblems.Solutions.SorgenfreyProducts

end _Consolidated_001

-- Source: TbeOp0473/Consequences.lean
section _Consolidated_002

/-!
# Tightness and k-spaces

We record the implications used for the product questions, including the comparison
of the least infinite cardinal definition of o-tightness with its countable case.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open ArhangelskiiTkachenkoGroups1 Filter Cardinal

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable range witnesses tightness. -/
theorem tight_of_frechet (h : FrechetUrysohnSpace X) : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨s, hs, ht⟩ := h.closure_subset_seqClosure A hx
  exact ⟨range s, range_subset_iff.mpr hs, countable_range _, mem_closure_of_tendsto ht
    (Eventually.of_forall fun n ↦ mem_range_self n)⟩

/-- A convergent sequence with its limit is a compact test for closedness. -/
theorem kSpace_of_frechet (h : FrechetUrysohnSpace X) : IsKSpace X := by
  intro A hA
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨s, hs, ht⟩ := h.closure_subset_seqClosure A hx
  let K := insert x (range s)
  let u : ℕ → K := fun n ↦ ⟨s n, mem_insert_of_mem _ (mem_range_self n)⟩
  let y : K := ⟨x, mem_insert _ _⟩
  have hy : Tendsto u atTop (𝓝 y) := tendsto_subtype_rng.mpr ht
  exact (hA K ht.isCompact_insert_range).mem_of_tendsto hy (Eventually.of_forall hs)

/-- Select one member of the family through each point of a countable witness. -/
theorem o_tight_of_tight (h : CountablyTightSpace X) : IsCountablyOTight X := by
  intro U x _ hx
  obtain ⟨C, hC, hcount, hcl⟩ := h.out _ _ hx
  choose f hf hm using fun y : C ↦ mem_sUnion.mp (hC y.property)
  have := hcount.to_subtype
  refine ⟨range f, range_subset_iff.mpr hf, countable_range f, closure_mono ?_ hcl⟩
  exact fun y hy ↦ mem_sUnion.mpr ⟨_, mem_range_self (⟨y, hy⟩ : C), hm ⟨y, hy⟩⟩

/-- Transfer countable o-tightness from a product indexed by two elements to a square. -/
theorem o_tight_image (e : X ≃ₜ Y) (h : IsCountablyOTight X) : IsCountablyOTight Y := by
  intro U y hu hy
  have hpre : (⋃₀ ((fun A ↦ e ⁻¹' A) '' U)) = e ⁻¹' (⋃₀ U) := by
    ext x
    simp only [sUnion_image, mem_iUnion, mem_preimage, exists_prop, preimage_sUnion]
  have hcl : e.symm y ∈ closure (⋃₀ ((fun A ↦ e ⁻¹' A) '' U)) := by
    rw [hpre, ← e.preimage_closure]
    simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy
  obtain ⟨V, hV, hcnt, hx⟩ :=
    h _ _ (by rintro _ ⟨A, hA, rfl⟩; exact (hu A hA).preimage e.continuous) hcl
  refine ⟨(fun A ↦ e '' A) '' V, ?_, hcnt.image _, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    obtain ⟨A, hA, rfl⟩ := hV hB
    simpa only [image_preimage_eq A e.surjective] using hA
  · have hm := mem_image_of_mem e hx
    rw [e.image_closure, e.apply_symm_apply] at hm
    refine closure_mono ?_ hm
    rintro _ ⟨x, h, rfl⟩
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hA, mem_image_of_mem e hx⟩

/-- Countable o-tightness in the least-infinite-cardinal convention. -/
theorem ot_eq_aleph0_iff : topOTightness X = ℵ₀ ↔ IsCountablyOTight X := by
  let S : Set Cardinal := {κ | ℵ₀ ≤ κ ∧
    ∀ (U : Set (Set X)) (x : X), (∀ A ∈ U, IsOpen A) → x ∈ closure (⋃₀ U) →
      ∃ V ⊆ U, #V ≤ κ ∧ x ∈ closure (⋃₀ V)}
  have hS : S.Nonempty := by
    refine ⟨max ℵ₀ #(Set X), le_max_left _ _, fun U x _ hx ↦
      ⟨U, Subset.rfl, ?_, hx⟩⟩
    exact (Cardinal.mk_set_le U).trans (le_max_right _ _)
  have hmin := csInf_mem hS
  change sInf S = ℵ₀ ↔ _
  constructor
  · intro he U x hu hx
    obtain ⟨V, hV, hm, hcl⟩ := hmin.2 U x hu hx
    rw [he] at hm
    exact ⟨V, hV, countable_coe_iff.mp (mk_le_aleph0_iff.mp hm), hcl⟩
  · intro h
    refine le_antisymm (csInf_le' ?_) hmin.1
    refine ⟨le_rfl, fun U x hu hx ↦ ?_⟩
    obtain ⟨V, hV, hm, hcl⟩ := h U x hu hx
    exact ⟨V, hV, mk_le_aleph0_iff.mpr hm.to_subtype, hcl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end

end _Consolidated_002

-- Source: TbeOp0502/Bond.lean
section _Consolidated_003

/-!
# A degree-two map on the split continuum

The perturbed map sends a point of the lifted ray at parameter `t` to the point
at `u t`. The scalar fold identities determine the base image everywhere. Where
the target fibre splits, the itinerary shift uniquely specifies its label.
These two requirements define a closed graph. The first bond, of degree six,
gives a direct fixed-point obstruction for every permitted perturbation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

theorem width_first : width 1 = 6 := by
  have h : N 1 = 6 := by decide
  simp only [width, h, Nat.cast_ofNat]

theorem saw_zero (t : ℝ) : saw 0 t = fold t := by simp only [saw, width_zero, div_one, one_mul]

theorem height_core (x : core) : height x.val = atLevel 0 x := rfl

theorem saw_zero_shift (k : ℤ) (t : ℝ) : saw 0 t = saw 0 (t - 2 * k) := by
  have h := saw_period 0 k (t - 2 * k)
  rw [width_zero, mul_one, add_sub_cancel] at h
  exact h

theorem closed_tagged : IsClosed {p : Xm × Hm | Tagged p.1 p.2} :=
  isClosed_eq (continuous_fst.comp (continuous_snd.comp
    (continuous_subtypeVal.comp continuous_fst)))
    ((continuous_const.sub (height.continuous.comp continuous_fst)).smul
      (continuous_ι.comp continuous_snd))

variable (v : Scalar)

theorem Scalar.zero : v.u 0 = 0 := by
  have h := v.odd 0
  rw [neg_zero] at h
  linarith

theorem Scalar.abs_apply (x : ℝ) : |v.u (|x|)| = |v.u x| := by
  rcases le_total 0 x with h | h
  · rw [abs_of_nonneg h]
  · rw [abs_of_nonpos h, v.odd, abs_neg]

theorem Scalar.tail (t : Tail) : 1 < v.u t := by
  have h : (1 : ℝ) < t := t.property
  linarith [(abs_le.mp (v.near t)).1]

/-- If a perturbed image is near the left endpoint at level one, it comes
from the part of a lap where the image stays within one unit of the centre. -/
theorem Scalar.near_zero {t : ℝ} (h : saw 1 (v.u t) < 1) : |v.u (saw 0 t)| < 1 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff (saw_mem 1 (v.u t))).mp rfl
  let j : ℤ := 3 * k
  let b : ℝ := t - 2 * j
  have eq : |v.u b| = saw 1 (v.u t) := by
    have he : v.u t = 4 * j + v.u b := by
      rw [← v.period]
      congr 1
      unfold b
      ring
    have hd : 4 * (j : ℝ) = 2 * width 1 * k := by
      unfold j
      rw [width_first]
      push_cast
      ring
    have hp := (saw_mem 1 (v.u t)).1
    rcases hk with hk | hk
    · rw [show v.u b = saw 1 (v.u t) by linarith, abs_of_nonneg hp]
    · rw [show v.u b = -saw 1 (v.u t) by linarith, abs_neg, abs_of_nonneg hp]
  have hb : |b| ≤ width 0 := by
    have h₀ := abs_lt.mp (eq.trans_lt h)
    rw [width_zero, abs_le]
    constructor <;> linarith [abs_le.mp (v.near b)]
  rw [saw_zero_shift j t, saw_eq_abs hb, v.abs_apply, eq]
  exact h

/-- Every fixed coordinate at level one lies above a very small level zero value. -/
theorem Scalar.fixed_small {t : ℝ} (ht : t ∈ Icc 0 (width 1)) (h : saw 1 (v.u t) = t) :
    saw 0 t ≤ 1 / 8 := by
  obtain ⟨k, hk⟩ := (saw_eq_iff ht).mp h
  rw [width_first] at hk
  have hnear := abs_le.mp (v.near t)
  rcases hk with hk | hk
  · rw [saw_zero_shift (6 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith
  · rw [saw_zero_shift (2 * k)]
    apply (saw_le_abs _ _).trans
    rw [abs_le]
    push_cast
    constructor <;> linarith

/-- The defining equations for the perturbed map, including the label at a split fibre. -/
def Related (x y : core) : Prop :=
  (∀ i, atLevel i y = saw i (v.u (atLevel i x))) ∧
    (1 ≤ |v.u (height x.val)| ∨ ∃ z, Tagged x.val z ∧ Tagged y.val (rm z))

theorem related_closed : IsClosed {p : core × core | Related v p.1 p.2} := by
  let D : Set ((core × core) × Hm) :=
    {p | Tagged p.1.1.val p.2} ∩ {p | Tagged p.1.2.val (rm p.2)}
  have hd : IsClosed D := by
    exact (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)).prodMk
        continuous_snd)).inter (closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_snd.comp continuous_fst)).prodMk
        (rm.continuous.comp continuous_snd)))
  have he : {p : core × core | ∃ z, Tagged p.1.val z ∧ Tagged p.2.val (rm z)} =
      Prod.fst '' D := by
    ext p
    constructor
    · exact fun ⟨z, hz⟩ => ⟨(p, z), hz, rfl⟩
    · rintro ⟨⟨p, z⟩, hz, rfl⟩
      exact ⟨z, hz⟩
  simp only [Related, ofPred_and, ofPred_forall, ofPred_or, he]
  refine (isClosed_iInter fun i => isClosed_eq ((atLevel i).continuous.comp continuous_snd)
    ((continuous_saw i).comp (v.cont.comp ((atLevel i).continuous.comp continuous_fst)))).inter
    ((isClosed_le continuous_const ?_).union (isClosedMap_fst_of_compactSpace _ hd))
  exact (v.cont.comp (height.continuous.comp
    (continuous_subtypeVal.comp continuous_fst))).abs

/-- Existence on the dense set. The label is read at the nearest even integer
whenever its distance to the parameter is strictly less than one. -/
theorem related_tail (t : Tail) : Related v (tailPt t) (tailPt ⟨v.u t, v.tail t⟩) := by
  let t' : Tail := ⟨v.u t, v.tail t⟩
  have ht : height (tailPt t).val = fold t := by
    rw [height_core, atLevel_tailPt, saw_zero]
  constructor
  · intro i
    rw [atLevel_tailPt, atLevel_tailPt, v.saw_apply]
  suffices h₀ : ¬ 1 ≤ |v.u (height (tailPt t).val)| →
      ∃ z, Tagged (tailPt t).val z ∧ Tagged (tailPt t').val (rm z) from
      or_iff_not_imp_left.mpr h₀
  · intro h
    have hu : |v.u (fold t)| < 1 := by rwa [ht, not_le] at h
    have hs : fold t < 1 := by linarith [abs_lt.mp hu, abs_le.mp (v.near (fold t))]
    obtain ⟨k, hk⟩ := (fold_eq_iff (fold_mem_unitInterval t)).mp rfl
    have hdist : |2 * k - (t : ℝ)| < 1 := by
      rw [abs_lt]
      rcases hk with hk | hk <;> constructor <;> linarith [(fold_mem_unitInterval t).1]
    have hdist' : |2 * (2 * k) - v.u (t : ℝ)| < 1 := by
      rw [abs_lt]
      have hu' := abs_lt.mp hu
      rcases hk with hk | hk
      · have he := v.period k (fold t)
        rw [← hk] at he
        constructor <;> linarith
      · have he := v.period k (-fold t)
        rw [← sub_eq_add_neg, ← hk, v.odd] at he
        constructor <;> linarith
    have hpos : 0 < (2 * k : ℝ) := by
      linarith [(abs_lt.mp hdist).1, (show (1 : ℝ) < t from t.property)]
    let b : E' := ⟨ray (2 * k), ray_even k, ray_ne_e hpos⟩
    have hbg : gmap b.val ∈ E ∧ gmap b.val ≠ e :=
      ⟨gmap_mem_E b.property.1, fun e => b.property.2 ((gmap_eq_e_iff b.val).mp e)⟩
    refine ⟨wm b, tagged_of_close (central_tailLift t) b (ht.trans_lt hs) ?_, ?_⟩
    · intro i
      change |coord i (ray (2 * k)) - coord i (baseProj wm (tailLift t))| < 1
      rw [base_tailLift, coord_ray, coord_ray]
      exact (saw_lipschitz i _ _).trans_lt hdist
    · rw [rm_wm b hbg]
      have hd (i : ℕ) :
          |coord i (gmap b.val) - coord i (baseProj wm (tailLift t'))| < 1 := by
        change |coord i (gmap (ray (2 * k))) - _| < 1
        rw [base_tailLift, ray_double, coord_ray, coord_ray]
        exact (saw_lipschitz i _ _).trans_lt hdist'
      have hd0 := hd 0
      rw [coord_zero, show ((gmap b.val).val 0 : ℝ) = 0 from hbg.1] at hd0
      exact tagged_of_close (central_tailLift t') _ (by
        change coord 0 (baseProj wm (tailLift t')) < 1
        linarith [abs_lt.mp hd0]) hd

/-- Existence everywhere follows from closedness and compactness. -/
theorem exists_related (x : core) : ∃ y, Related v x y := by
  have h : range tailPt ⊆ Prod.fst '' {p : core × core | Related v p.1 p.2} := by
    rintro _ ⟨t, rfl⟩
    exact ⟨(_, _), related_tail v t, rfl⟩
  obtain ⟨⟨a, y⟩, hrel, rfl⟩ := closure_minimal h
    (isClosedMap_fst_of_compactSpace _ (related_closed v)) (denseRange_tailPt x)
  exact ⟨y, hrel⟩

theorem image_ambiguous {x x' y y' : core} (h : base x = base x')
    (a : Related v x y) (b : Related v x' y') (hne : y ≠ y') :
    |v.u (height x.val)| < 1 := by
  have hcoord (i : ℕ) : atLevel i x = atLevel i x' := congrArg (coord i) h
  have hm : base y = base y' := by
    apply coord_ext
    intro i
    change atLevel i y = atLevel i y'
    rw [a.1, b.1, hcoord]
  have hc : atLevel 1 y = height y.val ∧ height y.val < 1 :=
    central_ambiguity (core_central y) (core_central y') hm (fun e => hne (Subtype.ext e)) 1
  have he := hc.1.trans_lt hc.2
  rw [a.1] at he
  rw [height_core, atLevel_le (show 0 ≤ 1 by decide)]
  exact v.near_zero he

theorem unique_related {x y y' : core} (a : Related v x y) (b : Related v x y') :
    y = y' := by
  by_contra hn
  have hl := image_ambiguous v rfl a b hn
  obtain ⟨z, hz, hw⟩ := a.2.resolve_left hl.not_ge
  obtain ⟨z', hz', hw'⟩ := b.2.resolve_left hl.not_ge
  have he : z = z' := hz.unique hz' (by
    linarith [abs_lt.mp hl, abs_le.mp (v.near (height x.val))])
  subst z'
  apply hn
  refine Subtype.ext (central_ext (core_central y) (core_central y') ?_ hw hw')
  exact coord_ext fun i => (a.1 i).trans (b.1 i).symm

/-- The perturbed map on the closed subcontinuum. -/
def perturb : C(core, core) where
  toFun x := (exists_related v x).choose
  continuous_toFun := by
    apply continuous_of_isClosed_graph
    convert related_closed v using 1
    ext ⟨x, y⟩
    change (exists_related v x).choose = y ↔ Related v x y
    exact ⟨fun he => he ▸ (exists_related v x).choose_spec,
      unique_related v (exists_related v x).choose_spec⟩

theorem related_perturb (x : core) : Related v x (perturb v x) :=
  (exists_related v x).choose_spec

theorem atLevel_perturb (i : ℕ) (x : core) :
    atLevel i (perturb v x) = saw i (v.u (atLevel i x)) := (related_perturb v x).1 i

theorem atLevel_iterate (n i : ℕ) (x : core) :
    atLevel i ((perturb v)^[n] x) = saw i (v.u^[n] (atLevel i x)) := by
  induction n with
  | zero =>
    rw [iterate_zero_apply, iterate_zero_apply, saw_eq_self (atLevel_mem i x)]
  | succ n ih =>
    rw [iterate_succ_apply', iterate_succ_apply', atLevel_perturb, ih, v.saw_apply]

theorem perturb_surjective : Surjective (perturb v) := by
  apply range_eq_univ.mp
  apply eq_univ_of_full (isCompact_range (perturb v).continuous)
  intro i t ht
  have hp := width_pos i
  have hlarge : width i ≤ v.u (width i) := by
    linarith [width_one i, (abs_le.mp (v.near (width i))).1]
  have h : t ∈ Icc (v.u 0) (v.u (width i)) := ⟨by rw [v.zero]; exact ht.1,
    ht.2.trans hlarge⟩
  obtain ⟨s, hs, hu⟩ := intermediate_value_Icc hp.le v.cont.continuousOn h
  obtain ⟨x, hx⟩ := atLevel_full i hs
  exact ⟨perturb v x, mem_range_self _, by rw [atLevel_perturb, hx, hu, saw_eq_self ht]⟩

theorem perturb_no_fixed (x : core) : perturb v x ≠ x := by
  intro h
  have a := related_perturb v x
  rw [h] at a
  have hs := v.fixed_small (atLevel_mem 1 x) (a.1 1).symm
  rw [← atLevel_le (show 0 ≤ 1 by decide), ← height_core] at hs
  have hu : |v.u (height x.val)| < 1 := by
    rw [abs_lt]
    constructor <;> linarith [abs_le.mp (v.near (height x.val)), (height_mem x.val).1]
  obtain ⟨z, hz, hz'⟩ := a.2.resolve_left hu.not_ge
  exact itinShift_iterate_ne (k := 1) one_pos z (hz'.unique hz (by linarith))

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_003

-- Source: TbeOp0502/Crooked.lean
section _Consolidated_004

/-!
# Crooked iterates for lifts of the doubling map

We prove the approximation step of P. Minc, *A hereditarily indecomposable tree-like
continuum without the fixed point property*, §2, for real lifts. The perturbation here is
the identity plus an odd periodic wave. Its swing fixes the number of iterates needed,
while its step size can still be chosen arbitrarily small. At each iteration, overlapping
small intervals have approximately nested images by the return property of the walk.
As soon as one interval is large, its image contains almost all of a neighbourhood of
that interval. This bounds the loss in propagating approximate nesting.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

namespace Bend

variable {I J : Set ℝ} {r : ℝ} {f : ℝ → ℝ}

theorem near_common (ci : IsCompact I) (hz : (I ∩ J).Nonempty)
    (hi : diam I ≤ r) : Inside r I J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  intro x hx
  refine ⟨z,h₂,?_⟩
  rw [← Real.dist_eq]
  exact (dist_le_diam_of_mem ci.isBounded hx h₁).trans hi

theorem spread_bound (ci : IsCompact I) (cj : IsCompact J)
    (hz : (I ∩ J).Nonempty) : diam (I ∪ J) ≤ diam I + diam J := by
  obtain ⟨z,h₁,h₂⟩ := hz
  apply diam_le_of_forall_dist_le (add_nonneg diam_nonneg diam_nonneg)
  rintro x (hx | hx) y (hy | hy)
  · exact le_add_of_le_of_nonneg (dist_le_diam_of_mem ci.isBounded hx hy) diam_nonneg
  · exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hx h₁) (dist_le_diam_of_mem cj.isBounded h₂ hy))
  · rw [dist_comm]
    exact (dist_triangle _ z _).trans (add_le_add
      (dist_le_diam_of_mem ci.isBounded hy h₁) (dist_le_diam_of_mem cj.isBounded h₂ hx))
  · exact le_add_of_nonneg_of_le diam_nonneg (dist_le_diam_of_mem cj.isBounded hx hy)

variable (p : Wave)

theorem comparison (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r)
    (h : Comparable r I J) : Comparable (5 * r) (p.move '' I) (p.move '' J) := by
  have inc {A B : Set ℝ} (cb : IsCompact B) (hb : IsConnected B) (hB : p.t ≤ diam B)
      (k : Inside r A B) : Inside (5 * r) (p.move '' A) (p.move '' B) := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨y,hy,he⟩ := k _ hx
    obtain ⟨z,hz,he'⟩ := p.enlarge hb cb hB hy he
    exact ⟨z,hz,he'.trans (by linarith [p.ht])⟩
  have promote {A B : Set ℝ} (k : Inside (5 * p.t) A B) : Inside (5 * r) A B := by
    intro x hx
    obtain ⟨y,hy,e⟩ := k x hx
    exact ⟨y,hy,e.trans (by linarith)⟩
  have hz' : (J ∩ I).Nonempty := by rwa [inter_comm]
  rcases le_total p.t (diam I) with ei | ei
  · rcases le_total p.t (diam J) with ej | ej
    · exact h.imp (inc cj hj ej) (inc ci hi ei)
    exact .inr (inc ci hi ei (near_common cj hz' (ej.trans hr)))
  rcases le_total p.t (diam J) with ej | ej
  · exact .inl (inc cj hj ej (near_common ci hz (ei.trans hr)))
  exact (p.bend ci hi cj hj hz (by linarith [spread_bound ci cj hz])).imp promote promote

theorem inside_lip {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (h : Inside r I J) : Inside (L * r) (f '' I) (f '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨y,hy,he⟩ := h x hx
  exact ⟨_,mem_image_of_mem _ hy,(hl x y).trans
    (mul_le_mul_of_nonneg_left he (zero_le_one.trans hL))⟩

theorem propagate {L : ℝ} (hL : 1 ≤ L) (hl : ∀ x y, |f x - f y| ≤ L * |x - y|)
    (hf : Continuous f) (n : ℕ) (ci : IsCompact I) (hi : IsConnected I) (cj : IsCompact J)
    (hj : IsConnected J) (hz : (I ∩ J).Nonempty) (hr : p.t ≤ r) (h : Comparable r I J) :
    Comparable ((5 * L) ^ n * r) ((f ∘ p.move)^[n] '' I) ((f ∘ p.move)^[n] '' J) := by
  induction n generalizing I J r with
  | zero => simpa only [pow_zero, one_mul, iterate_zero, id_eq, image_id_eq] using h
  | succ n ih =>
    let g := f ∘ p.move
    have hg : Continuous g := hf.comp p.cont
    have h₁ := comparison p ci hi cj hj hz hr h
    have k : Comparable (L * (5 * r)) (g '' I) (g '' J) := by
      unfold g
      rw [image_comp, image_comp]
      exact h₁.imp (inside_lip hL hl) (inside_lip hL hl)
    obtain ⟨z,hz₁,hz₂⟩ := hz
    have kn := ih (ci.image hg) (hi.image _ hg.continuousOn) (cj.image hg)
      (hj.image _ hg.continuousOn)
      ⟨g z,mem_image_of_mem _ hz₁,mem_image_of_mem _ hz₂⟩
      (by linarith [le_mul_of_one_le_left (p.ht.le.trans hr) hL,p.ht]) k
    rw [iterate_succ, image_comp _ _ I, image_comp _ _ J, pow_succ, show
      (5 * L) ^ n * (5 * L) * r = (5 * L) ^ n * (L * (5 * r)) by ring]
    exact kn

theorem adjusted (hf : Stage f) : Stage (f ∘ p.move) := by
  obtain ⟨a,ha⟩ := hf.lip
  obtain ⟨b,hb⟩ := p.lip
  refine ⟨⟨_,ha.comp hb⟩, ?_, ?_, ?_⟩
  · intro x
    simp only [Function.comp_apply, p.odd, hf.odd]
  · intro k x
    simp only [Function.comp_apply, p.periodic, hf.period]
  intro I ci hi
  rw [image_comp]
  exact (mul_le_mul_of_nonneg_left (p.stretch ci hi) (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
    (hf.expands _ (ci.image p.cont) (hi.image _ p.cont.continuousOn))

theorem growth (hf : Stage f) (ci : IsCompact I) (hi : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * diam I ≤ diam (f^[n] '' I) := by
  induction n generalizing I with
  | zero => simp only [pow_zero, one_mul, iterate_zero, id_eq, image_id_eq, Std.le_refl]
  | succ n ih =>
    have hc := hf.lip.choose_spec.continuous
    rw [iterate_succ, image_comp, pow_succ, mul_assoc]
    exact (mul_le_mul_of_nonneg_left (hf.expands _ ci hi) (by positivity)).trans
      (ih (ci.image hc) (hi.image _ hc.continuousOn))

theorem bent {L μ : ℝ} (hL : 1 ≤ L) (hf : Stage f)
    (hl : ∀ x y, |f x - f y| ≤ L * |x - y|) (n : ℕ)
    (hμ : μ < (3 / 2) ^ n * (p.swing / 2)) :
    Bends ((f ∘ p.move)^[n + 1]) μ ((5 * L) ^ (n + 1) * p.t) := by
  intro I J ci hi cj hj hz e
  have cu := ci.union cj
  have hu := IsConnected.union hz hi hj
  have hs : diam (I ∪ J) ≤ p.t := by
    by_contra! h
    have h₁ := p.grow cu hu h.le
    have h₂ := hf.expands _ (cu.image p.cont) (hu.image _ p.cont.continuousOn)
    have h₃ := growth (adjusted p hf) (cu.image (hf.lip.choose_spec.continuous.comp p.cont))
      (hu.image _ (hf.lip.choose_spec.continuous.comp p.cont).continuousOn) n
    rw [iterate_succ, image_comp] at e
    have h₄ : p.swing / 2 ≤ diam ((f ∘ p.move) '' (I ∪ J)) := by
      rw [image_comp]
      linarith [diam_nonneg (s := p.move '' (I ∪ J))]
    exact hμ.not_ge ((mul_le_mul_of_nonneg_left h₄ (by positivity : 0 ≤ (3 / 2 : ℝ) ^ n)).trans
      (h₃.trans e))
  have hi' := (diam_mono (subset_union_left (s := I) (t := J)) cu.isBounded).trans hs
  exact propagate p hL hl hf.lip.choose_spec.continuous (n + 1) ci hi cj hj hz le_rfl
    (.inl (near_common ci hz hi'))

theorem wave_exists {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ p : Wave, p.swing = a ∧ p.t ≤ b := by
  obtain ⟨n,e⟩ := exists_nat_gt (a / b)
  have hn := (div_pos ha hb).trans e
  have ht := div_pos ha hn
  obtain ⟨q,hq⟩ := exists_nat_gt (64 / (a / n))
  have he := (div_lt_iff₀ ht).mp hq
  rw [mul_comm] at he
  refine ⟨⟨n,by exact_mod_cast hn,q,a / n,ht,he.le⟩, div_mul_cancel₀ _ hn.ne', ?_⟩
  change a / n ≤ b
  rw [div_le_iff₀ hn,mul_comm]
  exact ((div_lt_iff₀ hb).mp e).le

end Bend

/-- A perturbation as small as desired ensures crookedness of one iterate
for the prescribed image bound and tolerance. -/
theorem tune : Adjustment := by
  intro f hf μ δ η _ hδ hη
  obtain ⟨s,hs⟩ := hf.lip
  let L := max 1 (s : ℝ)
  have hL : 1 ≤ L := le_max_left _ _
  have hpos := zero_lt_one.trans_le hL
  have hl (x y : ℝ) : |f x - f y| ≤ L * |x - y| := by
    rw [← Real.dist_eq, ← Real.dist_eq]
    exact (hs.dist_le_mul _ _).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) dist_nonneg)
  let a := η / L
  have ha : 0 < a := div_pos hη hpos
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (μ / (a / 2)) (by norm_num : 1 < (3 / 2 : ℝ))
  rw [div_lt_iff₀ (half_pos ha)] at hn
  obtain ⟨p,he,ht⟩ := Bend.wave_exists ha
    (show 0 < δ / (5 * L) ^ (n + 1) from div_pos hδ (by positivity))
  have hsize : (5 * L) ^ (n + 1) * p.t ≤ δ := by
    rw [mul_comm]
    exact (le_div_iff₀ (by positivity)).mp ht
  refine ⟨f ∘ p.move, n + 1, Bend.adjusted p hf, ?_, ?_⟩
  · intro x
    refine (hl _ _).trans ((mul_le_mul_of_nonneg_left (p.move_bound x) hpos.le).trans ?_)
    rw [he,← mul_div_assoc,show L * a = η from mul_div_cancel₀ η hpos.ne']
    linarith
  intro I J ci hi cj hj hz hm
  have h := Bend.bent p hL hf hl n (by rwa [he]) I J ci hi cj hj hz hm
  have relax {A B : Set ℝ} (e : Bend.Inside ((5 * L) ^ (n + 1) * p.t) A B) :
      Bend.Inside δ A B := by
    intro x hx
    obtain ⟨y,hy,k⟩ := e x hx
    exact ⟨y,hy,k.trans hsize⟩
  exact h.imp relax relax

/-- There exists a degree-two lift close to doubling with crooked iterates
at every scale. -/
theorem exists_scalar : Nonempty Scalar := makeScalar tune

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_004

-- Source: TbeOp1070.lean
section _Consolidated_005

/-!
# TBE-OP-1070: a Lindelöf space that is closed in no Lindelöf locally convex space

We prove `disproved : ¬ EveryLindelofClosedInLindelofLctvs`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0632.disproved` it is not a closed subspace of any Lindelöf
Hausdorff locally convex real topological vector space (a corollary of `TbeOp0688.disproved`: the
Sorgenfrey line is not a closed subspace of any Lindelöf topological group). No published source
recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1070

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff locally convex
real topological vector space: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofLctvs := fun h =>
  TbeOp0632.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1070

end

end _Consolidated_005

-- Source: TbeOp1071.lean
section _Consolidated_006

/-!
# TBE-OP-1071: a Lindelöf space that is closed in no Lindelöf topological vector space

We prove `disproved : ¬ EveryLindelofClosedInLindelofTvs`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0433.disproved` it is not a closed subspace of any Lindelöf
Hausdorff real topological vector space (a corollary of `TbeOp0688.disproved`: the Sorgenfrey line
is not a closed subspace of any Lindelöf topological group). No published source recording this
answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1071

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff real
topological vector space: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.EveryLindelofClosedInLindelofTvs := fun h =>
  TbeOp0433.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1071

end

end _Consolidated_006

-- Source: TbeOp2720.lean
section _Consolidated_007

/-!
# TBE-OP-2720: a Lindelöf space that is closed in no Lindelöf `C_p(X)`

We prove `disproved : ¬ EveryLindelofClosedInLindelofCp`. The Sorgenfrey line is a Lindelöf
Tychonoff space, and by `TbeOp0432.disproved` it is not a closed subspace of any Lindelöf
`C_p(X)`. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2720

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf `C_p(X)`: the Sorgenfrey
line is a counterexample. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.EveryLindelofClosedInLindelofCp := by
  intro h
  exact TbeOp0432.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp2720

end

end _Consolidated_007

-- Source: WeakDimension/Reduction.lean
section _Consolidated_008

/-!
# A finite word formulation of the weak dimension question

TBE-OP-0090 and TBE-OP-0091 ask whether every weakly infinite-dimensional compact
metrizable space has property C. The equivalent statement `BinaryImpliesFull`
uses only equivalence relations on binary streams, finite words and graph colorings.

One direction uses the compact metrizable quotient associated to a relation.
For the converse the Hausdorff–Alexandroff theorem realizes every nonempty compact
metrizable space as a continuous image of binary streams.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

open Words

/-- If every pair of equally long prefixes admits related extensions,
the streams themselves are related. -/
def PrefixClosed (R : Bits → Bits → Prop) : Prop :=
  ∀ x y, (∀ n, Touch R (initial n x) (initial n y)) → R x y

/-- The combinatorial problem. The tests with two labels per row are assumed,
and the conclusion asks for the tests with distinct labels in each row. -/
def BinaryImpliesFull : Prop :=
  ∀ R : Bits → Bits → Prop, Equivalence R → PrefixClosed R →
    (wordDiagram R).Binary → (wordDiagram R).Full

private theorem closed_of_prefixClosed {R : Bits → Bits → Prop} (h : PrefixClosed R) :
    IsClosed {p : Bits × Bits | R p.1 p.2} := by
  let T (n : ℕ) := {p : Word n × Word n | Touch R p.1 p.2}
  let f (n : ℕ) (p : Bits × Bits) := (initial n p.1, initial n p.2)
  have he : {p : Bits × Bits | R p.1 p.2} = ⋂ n, f n ⁻¹' T n := by
    ext p
    exact ⟨fun hr ↦ mem_iInter.mpr fun _ ↦ ⟨p.1, p.2, rfl, rfl, hr⟩,
      fun hp ↦ h _ _ (mem_iInter.mp hp)⟩
  rw [he]
  exact isClosed_iInter fun n ↦ (isClosed_discrete (T n)).preimage
    (((initial_continuous n).comp continuous_fst).prodMk
      ((initial_continuous n).comp continuous_snd))

private theorem t2_of_closed_kernel {Y : Type} [TopologicalSpace Y] {q : Bits → Y}
    (hq : IsQuotientMap q) (h : IsClosed {p : Bits × Bits | q p.1 = q p.2}) :
    T2Space Y := by
  have hc : IsClosedMap q := by
    intro S hs
    apply hq.isCoinducing.isClosed_preimage.mp
    have he : q ⁻¹' (q '' S) =
        Prod.snd '' ((Prod.fst ⁻¹' S) ∩ {p : Bits × Bits | q p.1 = q p.2}) := by
      ext x
      constructor
      · rintro ⟨y, hy, he⟩
        exact ⟨(y, x), ⟨hy, he⟩, rfl⟩
      · rintro ⟨⟨y, z⟩, ⟨hy, he⟩, rfl⟩
        exact ⟨y, hy, he⟩
    rw [he]
    exact ((hs.preimage continuous_fst).inter h).isCompact.image continuous_snd |>.isClosed
  have hf (z : Y) : IsClosed (q ⁻¹' {z}) := by
    obtain ⟨x, rfl⟩ := hq.surjective z
    exact h.preimage (continuous_id.prodMk (continuous_const (y := x)))
  refine ⟨fun x y hxy ↦ ?_⟩
  have hd : Disjoint (q ⁻¹' {x}) (q ⁻¹' {y}) :=
    Set.disjoint_left.mpr fun _ hx hy ↦ hxy (Eq.trans (Eq.symm hx) hy)
  obtain ⟨A, B, ha, hb, hxa, hyb, hdab⟩ := normal_separation (hf x) (hf y) hd
  refine ⟨(q '' Aᶜ)ᶜ, (q '' Bᶜ)ᶜ, (hc _ ha.isClosed_compl).isOpen_compl,
    (hc _ hb.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, he⟩
    exact hz (hxa he)
  · rintro ⟨z, hz, he⟩
    exact hz (hyb he)
  · apply Set.disjoint_left.mpr
    intro z hz₁ hz₂
    obtain ⟨a, rfl⟩ := hq.surjective z
    exact Set.disjoint_left.mp hdab (Classical.byContradiction fun hn ↦ hz₁ ⟨a, hn, rfl⟩)
      (Classical.byContradiction fun hn ↦ hz₂ ⟨a, hn, rfl⟩)

/-- A prefix-closed equivalence relation has a compact metrizable realization. -/
theorem quotient_realization {R : Bits → Bits → Prop} (he : Equivalence R)
    (hr : PrefixClosed R) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : Bits → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ Continuous q ∧ Function.Surjective q ∧
      R = Function.onFun (· = ·) q := by
  let s : Setoid Bits := ⟨R, he⟩
  let q : Bits → Quotient s := Quotient.mk'
  have hq : IsQuotientMap q := isQuotientMap_quotient_mk'
  have hk : R = Function.onFun (· = ·) q :=
    funext fun x ↦ funext fun y ↦ propext (@Quotient.eq' Bits s x y).symm
  have hc := closed_of_prefixClosed hr
  rw [hk] at hc
  have := t2_of_closed_kernel hq hc
  have := secondCountable_of_compact_surjection hq.continuous hq.surjective
  exact ⟨Quotient s, inferInstance, q, inferInstance, metrizableSpace_of_t3_secondCountable _,
    hq.continuous, hq.surjective, hk⟩

/-- Kernel equivalence of a continuous map into a metrizable space is
determined by the pairs of words that have equivalent extensions. -/
theorem prefixClosed_of_continuous [MetrizableSpace X] {q : Bits → X} (hq : Continuous q) :
    PrefixClosed (Function.onFun (· = ·) q) := by
  let := metrizableSpaceMetric X
  intro x y h
  change q x = q y
  by_contra hn
  obtain ⟨n, hdist⟩ := small_prefix hq (half_pos (dist_pos.mpr hn))
  obtain ⟨a, b, ha, hb, he⟩ := h n
  change q a = q b at he
  have h₁ := hdist x a ha.symm
  have h₂ := hdist b y hb
  rw [he] at h₁
  linarith [dist_triangle (q x) (q b) (q y)]

/-- TBE-OP-0091 is equivalent to the binary word problem. -/
theorem tbe_op_0091_iff : WeaklyInfiniteDimCompactMetricIsCSpace ↔ BinaryImpliesFull := by
  constructor
  · intro h R he hr
    obtain ⟨Y, t, q, hc, hm, hq, hs, rfl⟩ := quotient_realization he hr
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact fun hb ↦ h₂.mp (h Y hc hm (h₁.mpr hb))
  · intro h Y t hc hm hw
    rcases isEmpty_or_nonempty Y with he | hne
    · exact fun _ _ ↦ ⟨fun _ ↦ ∅, fun _ ↦ ⟨by simp, by simp⟩, eq_univ_of_forall isEmptyElim⟩
    obtain ⟨q, hq, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace Y
    obtain ⟨h₁, h₂⟩ := word_tests hq hs
    exact h₂.mpr (h _ (Setoid.ker q).iseqv (prefixClosed_of_continuous hq) (h₁.mp hw))

/-- The two versions of the open-cover conclusion differ only in the
arrangement of the openness, refinement and pairwise disjointness conditions. -/
theorem propertyC_iff_isCSpace : RecentProgress2.HasPropertyC X ↔ IsCSpace X := by
  constructor
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ⟨(hv n).1 v hmv, (hv n).2.1 v hmv⟩, ?_⟩, hcov⟩
    intro v hvm w hwm hne
    exact (hv n).2.2 (i := ⟨v, hvm⟩) (j := ⟨w, hwm⟩) (fun e ↦ hne (congrArg Subtype.val e))
  · intro h U hu
    obtain ⟨V, hv, hcov⟩ := h U hu
    refine ⟨V, fun n ↦ ⟨fun v hmv ↦ ((hv n).1 v hmv).1, fun v hmv ↦ ((hv n).1 v hmv).2,
      ?_⟩, hcov⟩
    intro v w hne
    exact (hv n).2 v.property w.property (fun e ↦ hne (Subtype.ext e))

/-- TBE-OP-0090 is equivalent to the same binary word problem. -/
theorem tbe_op_0090_iff :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimCompactHasPropertyC ↔ BinaryImpliesFull := by
  rw [← tbe_op_0091_iff]
  exact ⟨fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mp (h X hc hm hw),
    fun h X _ hc hm hw ↦ propertyC_iff_isCSpace.mpr (h X hc hm hw)⟩

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_008
