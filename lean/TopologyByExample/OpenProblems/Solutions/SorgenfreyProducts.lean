/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Portions adapted from TbeOp0688.lean, TbeOp0432.lean and TbeOp0433.lean.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman (adapted portions)
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.OpenProblems.Solutions.TbeOp0688.OneSided
import TopologyByExample.OpenProblems.Solutions.TbeOp1139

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
  · simp [hxy, hy]
  · simp [hxy]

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
