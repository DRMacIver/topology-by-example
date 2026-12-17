/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart03
public import TopologyByExample.OpenProblems.Resolved.GeneralAndOrderedPart02
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer016
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer035
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer037
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer062
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch01To17Part02
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.PorterWoodsMonkSetTheoryPart02
public import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.BanachCK.Miljutin
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.PerfectNormal
public import TopologyByExample.Theorems.Consolidated.PerfectNormalPart02
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import TopologyByExample.Theorems.SparseTwin013

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer038`

DAG-level domain-clustered bundle of 13 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Glasner/Results.lean
section _Consolidated_001

/-!
# Glasner's monothetic group question and syndetic difference sets

An integer witness gives a counterexample on the infinite cyclic group itself.
Each continuous character is trivial, because each neighborhood of every point
meets every Bohr neighborhood of zero. The missed translate precludes extreme
amenability by the criterion for syndetic difference sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Topology Filter TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open scoped Pointwise

namespace TopologyByExample.Glasner

/-- The fixed point criterion for a topological group with a dense cyclic subgroup. -/
theorem extremely_iff {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k}) :
    IsExtremelyAmenable G ↔ ∀ S : Set ℤ, (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) →
      Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y}) :=
  ⟨dense_differences_of_extremely a ha, extremely_of_dense_differences a⟩

private abbrev Z := Multiplicative ℤ

@[instance_reducible]
private def basis {U : ℕ → Set ℤ} (h : IntegerBasis U) : GroupFilterBasis Z := by
  let B (n : ℕ) := {x : Z | x.toAdd ∈ U n}
  have anti : Antitone B := by
    apply antitone_nat_of_succ_le
    intro n x hx
    change x.toAdd ∈ U n
    simpa only [add_zero] using h.add n x.toAdd 0 hx (h.zero _)
  refine groupFilterBasisOfComm (range B) (range_nonempty B) ?_ ?_ ?_ ?_
  · rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
    exact ⟨_, ⟨max i j, rfl⟩, subset_inter (anti (le_max_left _ _)) (anti (le_max_right _ _))⟩
  · rintro _ ⟨n, rfl⟩
    exact h.zero n
  · rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n + 1, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩
    exact h.add n x.toAdd y.toAdd hx hy
  · rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, fun x hx ↦ h.neg n x.toAdd hx⟩

private theorem trivial {U : ℕ → Set ℤ} (h : IntegerBasis U) (χ : Z →* Circle)
    (hc : @Continuous Z Circle (basis h).topology _ χ) (x : Z) : χ x = 1 := by
  let := (basis h).topology
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hone, hd⟩ := t2_separation hn
  have he : (fun z : Z ↦ χ (x * z)) ⁻¹' V ∈ 𝓝 1 :=
    (hv.preimage (hc.comp (continuous_const.mul continuous_id))).mem_nhds (by simpa using hx)
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := (basis h).nhds_one_hasBasis.mem_iff.mp he
  let : TopologicalSpace ℤ := addBohrTopology ℤ
  let f (k : ℤ) := χ (.ofAdd k)
  have hf : Continuous f :=
    continuous_iff_le_induced.mpr (iInf_le _
      (⟨f, fun i j ↦ χ.map_mul (.ofAdd i) (.ofAdd j)⟩ :
        {f : ℤ → Circle // ∀ i j, f (i + j) = f i * f j}))
  have hD : f ⁻¹' W ∈ @nhds ℤ (addBohrTopology ℤ) 0 :=
    hf.continuousAt.preimage_mem_nhds (hw.mem_nhds (show χ 1 ∈ W by rwa [map_one]))
  obtain ⟨k, hk, hm⟩ := h.meets n x.toAdd _ hD
  have hm' : χ (x * (x⁻¹ * .ofAdd k)) ∈ V := hsub
    (show x⁻¹ * .ofAdd k ∈ {y : Z | y.toAdd ∈ U n} from
      show -x.toAdd + k ∈ U n by rwa [add_comm, ← sub_eq_add_neg])
  rw [mul_inv_cancel_left] at hm'
  exact disjoint_left.mp hd hm' hk

/-- TBE-OP-0079 is equivalent to a condition on sets of integers. -/
theorem glasner_iff_integerWitness : GlasnerMonotheticMapNotExtremelyAmenable ↔ IntegerWitness := by
  refine ⟨witness_of_glasner, ?_⟩
  rintro ⟨U, S, d, hu, hs, hmiss⟩
  let := (basis hu).topology
  have ht : T2Space Z := by
    apply IsTopologicalGroup.t2Space_of_one_sep
    intro x hx
    obtain ⟨n, hn⟩ := hu.separates x.toAdd hx
    exact ⟨_, (basis hu).mem_nhds_one (show {y : Z | y.toAdd ∈ U n} ∈ basis hu from
      ⟨n, rfl⟩), hn⟩
  let a : Z := .ofAdd 1
  have hp (k : ℤ) : (a ^ k).toAdd = k := by simp [a, toAdd_zpow]
  have ha : Dense {g : Z | ∃ k : ℤ, g = a ^ k} := by
    intro g
    exact subset_closure ⟨g.toAdd, Multiplicative.toAdd.injective (hp _).symm⟩
  refine ⟨Z, inferInstance, inferInstance, a, inferInstance, ht, ha, trivial hu, ?_⟩
  intro he
  have hd := (extremely_iff a ha).mp he S hs
  have hv : (fun y : Z ↦ a ^ d * y) '' {y : Z | y.toAdd ∈ U 0} ∈ 𝓝 (a ^ d) :=
    ((basis hu).nhds_hasBasis _).mem_of_mem ⟨0, rfl⟩
  obtain ⟨_, ⟨z, hz, heq⟩, _, ⟨x, hx, y, hy, rfl⟩, rfl⟩ :=
    mem_closure_iff_nhds.mp (hd _) _ hv
  have heq' : d + z.toAdd = x - y := by
    have := congrArg Multiplicative.toAdd heq
    simpa only [toAdd_mul, hp] using this
  exact hmiss x hx y hy (by rwa [← heq', add_comm, add_sub_cancel_right])

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0050. -/
theorem not_pestov_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  obtain ⟨U, S, d, hu, hs, hmiss⟩ := witness_of_glasner h
  intro hp
  obtain ⟨_, ⟨x, hx, y, hy, rfl⟩, hm⟩ := hu.meets 0 d _ (hp S hs)
  exact hmiss x hx y hy hm

/-- An affirmative answer to TBE-OP-0079 gives a negative answer to TBE-OP-0078. -/
theorem not_abelian_of_glasner (h : GlasnerMonotheticMapNotExtremelyAmenable) :
    ¬ GlasnerMinimallyAlmostPeriodicAbelianFixedPoint := by
  obtain ⟨G, g, t, a, htop, ht, _, hc, hn⟩ := h
  intro he
  apply hn
  intro X tx act hcompact ht₂ hne ha
  exact he G htop ht hc X act hne hcompact ht₂ ha

end TopologyByExample.Glasner

end

end _Consolidated_001

-- Source: PerfectNormal/Nonseparable.lean
section _Consolidated_002

/-!
# Independence of six nonseparability problems

The same two models disagree on all three sentences. The compact cut space
gives both positive nonseparability statements. For the countably compact
case in the other model, Weiss's theorem gives compactness, and the compact
separability theorem applies. The other four catalogue propositions are
equivalent to these two in the ambient set universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

open FrontierMined

/-- A single pair of models separates all three sentences. The positive model contains
both the ordinal example and the cut space. -/
theorem contrasting_models :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4864 ∧ Satisfies N.carrier sentence4829 ∧
      Satisfies N.carrier sentence4827) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4864 ∧ ¬ Satisfies N.carrier sentence4829 ∧
      ¬ Satisfies N.carrier sentence4827) := by
  obtain ⟨P, hd⟩ := exists_ctm_diamond.{0}
  have hw := diamond_witness4829 hd
  obtain ⟨N, hnc, hns⟩ := model4_joint
  exact ⟨⟨P, diamond_witness hd, hw, positive hw⟩, N, hnc, hns,
    fun h ↦ (cases4827 h).elim hns hnc⟩

/-- The two models disagree about compact nonseparable perfectly normal spaces. -/
theorem models4829 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4829) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4829) := by
  obtain ⟨⟨P, _, hp, _⟩, N, _, hn, _⟩ := contrasting_models
  exact ⟨⟨P, hp⟩, N, hn⟩

/-- The two models disagree about countably compact nonseparable perfectly normal spaces. -/
theorem models4827 :
    (∃ N : CTM.{0}, Satisfies N.carrier sentence4827) ∧
    (∃ N : CTM.{0}, ¬ Satisfies N.carrier sentence4827) := by
  obtain ⟨⟨P, _, _, hp⟩, N, _, _, hn⟩ := contrasting_models
  exact ⟨⟨P, hp⟩, N, hn⟩

/-- TBE-OP-4829, compact and nonseparable. -/
def independent4829 :
    IndependentOfZFC OtherPropsFrontier23T6AndNotSeparableAndCompact where
  sentence := sentence4829
  isSentence := closed4829
  faithful := faithful4829
  model := models4829.1
  model_not := models4829.2

/-- TBE-OP-4827, countably compact and nonseparable. -/
def independent4827 :
    IndependentOfZFC OtherPropsFrontier18T6AndNotSeparableAndCountCompact where
  sentence := sentence4827
  isSentence := closed4827
  faithful := faithful4827
  model := models4827.1
  model_not := models4827.2

/-- Neither direction of the compactness variant is derivable in the ZFC calculus. -/
theorem independent_sentence4829 :
    ¬ Provable zfcTheory sentence4829 ∧ ¬ Provable zfcTheory (.not sentence4829) :=
  independent4829.independent

/-- Neither direction of the countable compactness variant is derivable in the ZFC calculus. -/
theorem independent_sentence4827 :
    ¬ Provable zfcTheory sentence4827 ∧ ¬ Provable zfcTheory (.not sentence4827) :=
  independent4827.independent

/-- TBE-OP-4826, σ-compact and nonseparable. -/
def independent4826 :
    IndependentOfZFC OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  independent4829.congr op4826.symm

/-- TBE-OP-4828, sequentially compact and nonseparable. -/
def independent4828 :
    IndependentOfZFC OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  independent4827.congr op4828.symm

/-- TBE-OP-4945, compact Hausdorff and nonseparable. -/
def independent4945 :
    IndependentOfZFC CompactHausdorffFrontierNotSeparablePerfectlyNormal :=
  independent4829.congr op4945.symm

/-- TBE-OP-5001, compact Hausdorff and failing hereditary separability. -/
def independent5001 :
    IndependentOfZFC CompactHausdorffRowMUA2x006PerfectlyNormalAndNotHereditarilySeparable :=
  independent4829.congr op5001.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end

end _Consolidated_002

-- Source: TbeOp0138.lean
section _Consolidated_003

/-!
# Countable π-character or a copy of the Stone–Čech remainder

Nyikos's Related Problem (2) for Classic Problem I in Pearl, ed., *Problems from Topology
Proceedings* (2003), p. 70, agrees with the compact-space dichotomy in TBE-OP-2647.
The only additional spaces to check are finite nonempty Hausdorff spaces, where each
singleton is open. The equivalence with CH in TBE-OP-2647 uses Šapirovskiĭ's mapping theorem
and the weight obstruction to embedding the remainder in the Cantor cube of weight ℵ₁.

The independence certificate uses the set-theoretic sentence for CH. Its link to the
topological assertion is the equivalence in Lean's type theory in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0138

open Set TopologyByExample.Forcing PearlTopologyProceedings1 PearlTopologyProceedings2

/-- The dichotomy for infinite compacta is equivalent to the one for nonempty compacta. -/
theorem iff_rudinB3 :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔
      RudinB3CompactContainsBetaNatRemainderOrCountablePiChar := by
  constructor
  · intro h X _ hX hc ht
    rcases finite_or_infinite X with hfin | hinf
    · obtain ⟨x⟩ := hX
      refine Or.inr ⟨x, Sapirovskii.topPiCharacterAt_le_aleph0_iff.mpr
        ⟨{({x} : Set X)}, ⟨?_, ?_⟩, countable_singleton _⟩⟩
      · rintro U (rfl : U = {x})
        exact ⟨isOpen_discrete _, singleton_nonempty _⟩
      · exact fun _ _ hx ↦ ⟨{x}, mem_singleton _, singleton_subset_iff.mpr hx⟩
    · exact (h X hinf hc ht).symm
  · exact fun h X _ _ hc ht ↦ (h X inferInstance hc ht).symm

/-- The infinite compact-space dichotomy holds exactly under the continuum hypothesis. -/
theorem iff_ch :
    PearlClassic1CompactCountablePiBaseOrBetaNat ↔ Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  iff_rudinB3.trans TbeOp2647.iff_ch

/-- The sentence for CH represents the dichotomy in the ambient universe and is true
in one countable transitive model of ZFC and false in another. -/
def independentOfZFC : IndependentOfZFC PearlClassic1CompactCountablePiBaseOrBetaNat :=
  TbeOp2647.independentOfZFC.congr iff_rudinB3.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0138

end

end _Consolidated_003

-- Source: TbeOp0382.lean
section _Consolidated_004

/-!
# A non-pseudocompact ccc space without remote points

For Dow's question (TBE-OP-0382), use countably many copies of the same compact
space of edge labels. A remote point would force a bound on each label, varying
with the copy. The obstruction in `triangle_bounds` rules this out. The same
space is Lindelöf, giving a negative answer to TBE-OP-2153. It also refutes the
conclusion of TBE-OP-0985 in ZFC, so that implication is equivalent to the
negation of the continuum hypothesis.

For background on the finite choices for remote points and ultrapower cofinality,
see Alan Dow, *Two results on special points*, §§1–2.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0382

open Filter Set Topology Cardinal OpenProblems
open scoped _root_.OnePoint

variable {W : Type} {c : W → W → W → ℕ}

/-- In each copy, prescribe a single coordinate to be infinite. -/
private theorem infinite_nowhere_dense (e : ℕ → W × W) :
    IsNowhereDense {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
  have hclosed : IsClosed {z : ℕ × allowed c | z.2.val (e z.1) = ∞} := by
    apply isOpen_compl_iff.mp
    apply isOpen_prod_iff.mpr
    intro n x hx
    let O := {y : allowed c | y.val (e n) = ∞}
    have ho : IsClosed O :=
      isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
    refine ⟨{n}, Oᶜ, isOpen_discrete _, ho.isOpen_compl, rfl, hx, ?_⟩
    rintro ⟨m,y⟩ ⟨hm, hy⟩
    change m = n at hm
    subst m
    exact hy
  apply hclosed.isNowhereDense_iff.mpr
  apply eq_empty_of_forall_notMem
  rintro ⟨n,x⟩ hx
  obtain ⟨u, v, _, hv, hn, h, hsub⟩ := isOpen_prod_iff.mp isOpen_interior n x hx
  obtain ⟨y, hy, hfin⟩ := finite_label hv h (e n)
  exact hfin (interior_subset (hsub (show (n,y) ∈ u ×ˢ v from ⟨hn, hy⟩)))

/-- A compact subset of the label space avoiding infinity lies below a finite bound. -/
private theorem compact_bound {S : Set (OnePoint ℕ)} (hS : IsCompact S) (h : ∞ ∉ S) :
    ∃ m : ℕ, ∀ x ∈ S, ∃ k : ℕ, k ≤ m ∧ ↑k = x := by
  have hc := ((OnePoint.isClosed_iff_of_notMem h).mp hS.isClosed).2
  obtain ⟨m, hm⟩ := (isCompact_iff_finite.mp hc).bddAbove
  refine ⟨m, fun x hx => ?_⟩
  obtain ⟨k, rfl⟩ := OnePoint.ne_infty_iff_exists.mp (show x ≠ ∞ by
    intro he
    exact h (he ▸ hx))
  exact ⟨k, hm (show k ∈ OnePoint.some ⁻¹' S from hx), rfl⟩

/-- A remote limit of an ultrafilter would give a finite bound on a chosen edge,
depending only on the summand, on a member of the ultrafilter. -/
private theorem edge_bound {p : StoneCech (ℕ × allowed c)} (hp : IsRemotePoint p)
    {L : Ultrafilter (ℕ × allowed c)}
    (hL : Tendsto stoneCechUnit (L : Filter (ℕ × allowed c)) (𝓝 p))
    (e : ℕ → W × W) :
    ∃ f : ℕ → ℕ, ∀ᶠ z in (L : Filter (ℕ × allowed c)),
      ∃ k : ℕ, k ≤ f z.1 ∧ ↑k = z.2.val (e z.1) := by
  let D := {z : ℕ × allowed c | z.2.val (e z.1) = ∞}
  have hD : p ∉ closure (stoneCechUnit '' D) := hp.2 D (infinite_nowhere_dense e)
  obtain ⟨C, hC, hclosed, hsub⟩ :=
    exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hD)
  have hb (n : ℕ) : ∃ m : ℕ, ∀ x : allowed c, stoneCechUnit (n, x) ∈ C →
      ∃ k : ℕ, k ≤ m ∧ ↑k = x.val (e n) := by
    let A := {x : allowed c | stoneCechUnit (n, x) ∈ C}
    have hA : IsClosed A := hclosed.preimage
      (continuous_stoneCechUnit.comp (continuous_const.prodMk continuous_id))
    let g (x : allowed c) := x.val (e n)
    have hg : Continuous g := (continuous_apply _).comp continuous_subtypeVal
    have hn : ∞ ∉ g '' A := by
      rintro ⟨x, hx, he⟩
      exact hsub hx (subset_closure (mem_image_of_mem stoneCechUnit (show (n,x) ∈ D from he)))
    obtain ⟨m, hm⟩ := compact_bound (hA.isCompact.image hg) hn
    exact ⟨m, fun x hx => hm _ (mem_image_of_mem g hx)⟩
  choose f hf using hb
  refine ⟨f, ?_⟩
  filter_upwards [hL hC] with z hz
  exact hf _ _ hz

/-- An ultrafilter on the domain with a prescribed limit in its compactification. -/
private theorem lift_point {X : Type} [TopologicalSpace X] (p : StoneCech X) :
    ∃ L : Ultrafilter X, Tendsto stoneCechUnit (L : Filter X) (𝓝 p) := by
  have : (comap stoneCechUnit (𝓝 p)).NeBot := by
    rw [← map_neBot_iff stoneCechUnit, map_comap]
    exact denseRange_stoneCechUnit.nhdsWithin_neBot p
  exact ⟨Ultrafilter.of _, tendsto_iff_comap.mpr (Ultrafilter.of_le _)⟩

/-- Even for a countable sum of copies of one compact ccc Hausdorff space, there
need not be any remote point. -/
theorem compact_example :
    ∃ (K : Type) (_ : TopologicalSpace K), Nonempty K ∧ CompactSpace K ∧ T2Space K ∧
      topCellularity (ℕ × K) ≤ ℵ₀ ∧ ∀ p : StoneCech (ℕ × K), ¬ IsRemotePoint p := by
  obtain ⟨V, t, ht⟩ := triangle_bounds
  let c (i j k : ℕ × V) := t i.2 j.2 k.2 i.1
  let e (a b : V) (n : ℕ) : (ℕ × V) × (ℕ × V) := ((n, a), (n, b))
  refine ⟨allowed c, inferInstance, inferInstance, inferInstance, inferInstance,
    cellularity c, ?_⟩
  intro p hp
  obtain ⟨L, hL⟩ := lift_point p
  choose f hf using fun a b => edge_bound hp hL (e a b)
  obtain ⟨a, b, d, habd⟩ := ht (L.map Prod.fst) f
  rw [Ultrafilter.coe_map, eventually_map] at habd
  obtain ⟨z, h, ha, hb, hd⟩ :=
    (habd.and ((hf a b).and ((hf a d).and (hf b d)))).exists
  have hlow (i j : V) (hl : ∃ k : ℕ, k ≤ f i j z.1 ∧ ↑k = z.2.val (e i j z.1))
      (hlt : f i j z.1 < t a b d z.1) : z.2.val (e i j z.1) ∈ low (t a b d z.1) := by
    obtain ⟨k, hk, heq⟩ := hl
    exact ⟨k, hk.trans_lt hlt, heq⟩
  exact z.2.property (z.1,a) (z.1,b) (z.1,d)
    ⟨hlow a b ha h.1, hlow a d hb h.2.1, hlow b d hd h.2.2⟩

private theorem unbounded (K : Type) [TopologicalSpace K] [Nonempty K] :
    ¬ PseudocompactSpace (ℕ × K) := by
  intro h
  let f : C(ℕ × K, ℝ) :=
    ⟨fun z => z.1, (continuous_of_discreteTopology (f := Nat.cast)).comp continuous_fst⟩
  obtain ⟨r, hr⟩ := (h.bddAbove_and_bddBelow_range f).1
  obtain ⟨n, hn⟩ := exists_nat_gt r
  exact hn.not_ge (hr (mem_range_self (f := f) (n, Classical.arbitrary K)))

/-- TBE-OP-0382. -/
theorem ccc_nonpseudocompact_no_remote :
    BetaNatAndUltrafilters.CccNonPseudocompactNoRemotePoints := by
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  exact ⟨ℕ × K, inferInstance, inferInstance, hccc, unbounded K, hp⟩

/-- TBE-OP-2153. -/
theorem not_lindelof_noncompact_has_remote :
    ¬ PorterWoodsMonkSetTheory.LindelofNonCompactHasRemotePoint := by
  obtain ⟨K, hK, hne, hc, h₂, _, hp⟩ := compact_example
  intro h
  have hn : ¬ CompactSpace (ℕ × K) := fun _ => unbounded K inferInstance
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance inferInstance hn
  exact hp p hremote

private theorem ccc_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : topCellularity X ≤ ℵ₀) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : topCellularity Y ≤ ℵ₀ := by
  refine le_trans ?_ hX
  apply csSup_le'
  rintro _ ⟨F, hF, hdisj, rfl⟩
  apply le_csSup
  · refine ⟨#(Set X), ?_⟩
    rintro _ ⟨G, _, _, rfl⟩
    exact mk_set_le G
  refine ⟨preimage f '' F, ?_, ?_, mk_image_eq hs.preimage_injective⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨(hF _ hU).1.preimage hf, (hF _ hU).2.preimage hs⟩
  · apply pairwiseDisjoint_iff.mpr
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ ⟨x, hx, hy⟩
    exact congrArg (preimage f) (pairwiseDisjoint_iff.mp hdisj hU hV ⟨f x, hx, hy⟩)

/-- The conclusion in Dow's question fails in ZFC, hence also assuming CH. -/
theorem not_remote_of_open_ccc :
    ¬ ∀ (X : Type) [TopologicalSpace X], T35Space X → ¬ PseudocompactSpace X →
      (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topCellularity ↥U ≤ (ℵ₀ : Cardinal.{0}) ∧
        ¬ PseudocompactSpace ↥(closure U)) →
      ∃ p : StoneCech X, IsRemotePoint p := by
  intro h
  obtain ⟨K, hK, hne, hc, h₂, hccc, hp⟩ := compact_example
  let e := Homeomorph.Set.univ (ℕ × K)
  have hn : ¬ PseudocompactSpace (closure (univ : Set (ℕ × K))) := by
    rw [closure_univ]
    intro h'
    exact unbounded K (PseudocompactSpace.of_surjective e.continuous e.surjective)
  obtain ⟨p, hremote⟩ := h (ℕ × K) inferInstance (unbounded K)
    ⟨univ, isOpen_univ, univ_nonempty, ccc_image hccc e.symm.continuous e.symm.surjective, hn⟩
  exact hp p hremote

/-- Reduction for TBE-OP-0985. The whole space is the required open ccc subspace.
This identifies the conditional assertion with the failure of CH. -/
theorem dow_conditional_iff_not_ch :
    PearlTopologyProceedings1.PearlNewClassicDowChOpenCccHasRemotePoints ↔
      (𝔠 : Cardinal.{0}) ≠ Cardinal.aleph 1 := by
  exact ⟨fun h hCH => not_remote_of_open_ccc (h hCH), fun h hCH => False.elim (h hCH)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0382

end

end _Consolidated_004

-- Source: TbeOp0562/Faithfulness.lean
section _Consolidated_005

/-!
# Faithfulness and consistency for TBE-OP-0562

Decode the topological sentence in the ambient universe and combine that
equivalence with the countable transitive model satisfying the sentence.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open Cardinal Function Set Topology TopologicalSpace Filter PearlTopologyProceedings1
open TopologyByExample.Forcing PerfectNormal

variable {X : Type} [t : TopologicalSpace X] (e : X ↪ ZFSet.{0})

private theorem hausdorff_code :
    HausdorffIn (code e univ) (opensCode e) ↔ T2Space X := by
  simp only [HausdorffIn, opensCode, forall_code, exists_code, mem_code, mem_univ,
    forall_const, mem_ofPred_eq, ne_eq, e.injective.eq_iff]
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hx, hy, hd⟩ := h x y hxy
    exact ⟨U, V, hU, hV, hx, hy, disjoint_left.mpr fun z hz hz' ↦ hd z ⟨hz, hz'⟩⟩
  · intro h x y hxy
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨U, hU, V, hV, hx, hy, fun _ ⟨hz, hz'⟩ ↦ disjoint_left.mp hd hz hz'⟩

/-- An infinite set almost contained in each neighbourhood supplies an
injective convergent sequence by taking any countably infinite subset. -/
theorem converges_code :
    ConvergesIn univ (code e univ) (opensCode e) ↔ HasNontrivialConvergentSequence X := by
  simp only [ConvergesIn, opensCode, mem_univ, true_and, exists_code, forall_code,
    exists_subcode, finite_code, subset_univ, mem_code, mem_ofPred_eq]
  constructor
  · rintro ⟨p, A, ha, h⟩
    let f := Set.Infinite.natEmbedding A ha
    let u : ℕ → X := Subtype.val ∘ f
    have hi : Injective u := Subtype.val_injective.comp f.injective
    refine ⟨⟨u, p, hi, tendsto_nhds.mpr fun U hU hp ↦ ?_⟩⟩
    obtain ⟨F, -, hf, hF⟩ := h U hU hp
    rw [← Nat.cofinite_eq_atTop]
    exact (hf.preimage hi.injOn).subset fun n hn ↦
      (hF _ (f n).property).resolve_left hn
  · rintro ⟨⟨u, p, hi, ht⟩⟩
    refine ⟨p, range u, infinite_range_of_injective hi, fun U hU hp ↦ ?_⟩
    have hf : (u ⁻¹' U)ᶜ.Finite := by
      change u ⁻¹' U ∈ cofinite
      rw [Nat.cofinite_eq_atTop]
      exact tendsto_nhds.mp ht U hU hp
    refine ⟨_, image_subset_range _ _, hf.image u, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨n, hn, rfl⟩

private theorem family_code (D : Set (Set X)) :
    FamilyIn univ (code e univ) (opensCode e) (code (code e) D) ↔ CubeFamily D := by
  simp only [FamilyIn, opensCode, code_subset, exists_code, mem_ofPred_eq, forall_code,
    mem_code, mem_univ, forall_const, true_and, forall_subcode]
  constructor
  · rintro ⟨h, O, ho, hV, hpat⟩
    exact ⟨fun _ hU ↦ h hU, Oᶜ, ho.isClosed_compl, hV, hpat⟩
  · rintro ⟨h, K, hk, hV, hpat⟩
    refine ⟨fun _ hU ↦ h _ hU, Kᶜ, hk.isOpen_compl, ?_⟩
    simpa only [mem_compl_iff, not_not] using And.intro hV hpat

private theorem cube_code (b : Bool) :
    CubeIn univ (code e univ) (opensCode e) (TransitiveModel.powersetIn univ ZFSet.omega) b ↔
      ∃ D : Set (Set X), CubeFamily D ∧ (if b then 𝔠 ≤ #D else ¬ D.Countable) := by
  constructor
  · rintro ⟨D, -, hD, hc⟩
    obtain ⟨A, -, rfl⟩ := decode (code e) hD.1
    refine ⟨A, (family_code e A).mp hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc
  · rintro ⟨D, hD, hc⟩
    refine ⟨_, mem_univ _, (family_code e D).mpr hD, ?_⟩
    simpa only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
      card_code, countable_code] using hc

/-- In the ambient universe the closed first-order sentence expresses exactly
the original trilemma. -/
theorem faithful :
    Satisfies (univ : Set ZFSet.{0}) sentence ↔
      PearlC52CompactContainsBetaNatOrPiCharOrConvSeq := by
  rw [satisfies_sentence, iff_cubeFamilies]
  constructor
  · intro h X tX hc ht hn hs
    let e' := points X
    have hT : IsTopologyIn univ (code e' univ) (opensCode e') :=
      (topology_code e' _).mpr ⟨tX, rfl⟩
    exact (cube_code e' true).mp (h _ (mem_univ _) _ (mem_univ _) hT
      ((compact_code e').mpr hc) ((hausdorff_code e').mpr ht)
      (mt (converges_code e').mp hn) ((cube_code e' false).mpr hs))
  · intro h X _ T _ hT hc ht hn hs
    obtain ⟨Y, _, f, rfl, rfl⟩ := decode_space hT
    exact (cube_code f true).mpr (h Y ((compact_code f).mp hc) ((hausdorff_code f).mp ht)
      (mt (converges_code f).mpr hn) ((cube_code f false).mp hs))

/-- The CH model satisfies the cube-image sentence. Its equivalence to the
trilemma is established in the ambient universe by `faithful`, using
Šapirovskiĭ's mapping theorem and its converse. -/
def consistent : ConsistentWithZFC PearlC52CompactContainsBetaNatOrPiCharOrConvSeq where
  sentence := sentence
  isSentence := sentence_closed
  faithful := faithful
  model := model

/-- The library's ZFC calculus cannot refute the cube-image sentence. -/
theorem not_provable_not : ¬ Provable zfcTheory (.not sentence) :=
  consistent.not_provable_not

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_005

-- Source: TbeOp0769.lean
section _Consolidated_006

/-!
# TBE-OP-0769. A nonproper join of proper ideal forcings

We refute the proposition as formulated with Borel hulls and no descriptive
complexity hypothesis on the family of small sets. Both ideals have small
singletons and every positive condition splits. The space is the product
of Cantor space and the real line. The metric bridge follows TbeOp0573.

The catalogue attributes the question to J. Zapletal, *Forcing Idealized*.
The argument here concerns the stated hypotheses, without any additional
definability conventions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0769

open Set Function Filter Topology
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OrdinalCombinatorics

open TopologicalSpace

private theorem polish (X : Type) [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
    [SecondCountableTopology X] : IsPolishSpace X := by
  let := completelyMetrizableMetric X
  have := complete_completelyMetrizableMetric X
  refine ⟨inferInstance, dist, fun _ _ => dist_nonneg, fun _ _ => dist_eq_zero,
    dist_comm, dist_triangle, ?_, ?_⟩
  · intro U
    rw [Metric.isOpen_iff]
    refine forall₂_congr fun x _ => ?_
    constructor
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun y hy => h (by rwa [Metric.mem_ball, dist_comm])⟩
    · rintro ⟨r, hr, h⟩
      exact ⟨r, hr, fun {y} hy => h y (by rwa [Metric.mem_ball, dist_comm] at hy)⟩
  · intro u hu
    obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff.mpr hu)
    exact ⟨x, Metric.tendsto_atTop.mp hx⟩

/-- A positive set splits into two positive pieces along an open set.
In particular each condition admits incompatible refinements. -/
theorem splits {X : Type} [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]
    {I : Set (Set X)} (hi : IsSigmaIdealOn I) (hs : ∀ x : X, {x} ∈ I)
    (p : IdealPoset X I) : ∃ U, IsOpen U ∧ p.val ∩ U ∉ I ∧ p.val \ U ∉ I := by
  classical
  by_contra h
  obtain ⟨u, hu⟩ := ((countable_countableBasis X).insert ∅).exists_eq_range
    (insert_nonempty _ _)
  let f := fun n => if p.val ∩ u n ∈ I then p.val ∩ u n else p.val \ u n
  have hsmall (n) : f n ∈ I := by
    have hb : u n ∈ insert ∅ (countableBasis X) := hu.symm ▸ mem_range_self n
    have ho : IsOpen (u n) := by
      rcases hb with hn | hn
      · rw [hn]
        exact isOpen_empty
      · exact isOpen_of_mem_countableBasis hn
    unfold f
    split
    · assumption
    · exact Classical.byContradiction fun hn => h ⟨_, ho, by assumption, hn⟩
  have hU := hi.2.2.2 f hsmall
  have hex : ∃ x ∈ p.val, x ∉ ⋃ n, f n := by
    by_contra! hn
    exact p.property.2 (hi.2.2.1 _ _ hU fun x hx => hn x hx)
  obtain ⟨x, hx, hx'⟩ := hex
  apply p.property.2
  refine hi.2.2.1 _ _ (small_union hi (hs x) hU) ?_
  intro y hy
  by_cases hxy : x = y
  · exact Or.inl hxy.symm
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show x ∈ ({y} : Set X)ᶜ from hxy) isOpen_compl_singleton
  obtain ⟨n, rfl⟩ := (show V ∈ range u from hu ▸ mem_insert_of_mem ∅ hv)
  apply Or.inr
  apply mem_iUnion_of_mem n
  unfold f
  split
  next hmem =>
    apply (hx' (mem_iUnion.mpr ⟨n, ?_⟩)).elim
    unfold f
    rw [ite_eq_left hmem]
    exact ⟨hx, hxv⟩
  · exact ⟨hy, fun hmem => hsub hmem rfl⟩

/-- The concrete pair of Borel-generated σ-ideals. Both contain all singletons,
both force properly, and their nontrivial join fails properness. -/
theorem counterexample :
    ∃ I J : Set (Set (Base × ℝ)), IsBorelSigmaIdeal I ∧ IsBorelSigmaIdeal J ∧
      (∀ x, {x} ∈ I) ∧ (∀ x, {x} ∈ J) ∧
      IsProperIdealForcing (Base × ℝ) I ∧ IsProperIdealForcing (Base × ℝ) J ∧
      univ ∉ generated I J ∧ ¬IsProperIdealForcing (Base × ℝ) (generated I J) := by
  have hnt := nontrivial_generated inseparable
  have hi := fibres_ideal left_nonempty
  have hj := fibres_ideal right_nonempty
  refine ⟨fibres left, fibres right, hi, hj, singleton_small _, singleton_small _,
    fibres_proper left_nonempty, fibres_proper right_nonempty, hnt, ?_⟩
  refine not_proper_of_events (generated_sigma hi.1 hj.1 hnt)
    (fun s a => Prod.fst ⁻¹' event s a)
    (fun s a => (event_borel s a).preimage measurable_fst)
    (fun s a b x => event_unique s a b x.1) ?_
  intro a
  obtain ⟨C, hc, hleft, hright⟩ := separator a
  rw [← preimage_iUnion, ← preimage_compl]
  exact cylinder_small (MeasurableSet.iUnion fun s => event_borel s a).compl hc hleft hright

/-- TBE-OP-0769 is false for Borel-generated ideals as in the given statement. -/
theorem disproved : ¬UnionOfTwoProperIdealsGeneratesProperForcing := by
  intro h
  obtain ⟨I, J, hi, hj, _, _, hpi, hpj, hnt, hnp⟩ := counterexample
  exact hnp (h (Base × ℝ) I J (polish _) hi hj hpi hpj hnt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0769

end

end _Consolidated_006

-- Source: TbeOp0773.lean
section _Consolidated_007

/-!
# TBE-OP-0773: products of meagre-additive sets of reals are meagre-additive in the plane

Tsaban's survey of selection principles (Problem 12.5, category part) asks whether `X × Y` is
meagre-additive in `ℝ × ℝ` whenever `X, Y ⊆ ℝ` are meagre-additive in `ℝ`. T. Weiss answered yes
in ZFC (*On meager additive and null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull.
Pol. Acad. Sci. Math. 57 (2009), 91–99, Summary, Corollary 3, Theorem 10 and Remark 11; read
directly), as Update 18 of the survey records. The transfer step is the one formalized for
TBE-OP-1756, whose departures from Weiss's argument are stated in that file.

The proof here has Weiss's structure:

* a meagre-additive set of reals satisfies the real-line form of the Bartoszyński–Judah–Shelah
  combinatorial condition (`weissProp_of_meagreAdditive`, obtained through Weiss's transfer
  theorem to the Cantor group, formalized for TBE-OP-1756);
* a set satisfying that condition is meagre-additive "in the horizontal direction" of the plane:
  `X × {0} + M` is meagre for every meagre `M ⊆ ℝ²` (`isMeagre_hsum`; Weiss's Theorem 1 argument,
  which he says carries over to `X × {0}` in the proof of Corollary 3);
* `X × Y + M = X × {0} + ({0} × Y + M)`, and `{0} × Y + M` is meagre by symmetry (Corollary 3).

Weiss works with addition modulo one on `[0, 1)` and passes to `ℝ` at the end (Remark 11, via
Tsaban–Weiss); we work with real addition throughout and reduce to `[0, 1)` only inside the
transfer step, by fractional parts. The compactness step and the recursion choosing the levels
are arranged differently from Weiss's Claim 2 (see `Avoid.lean` and `Plane.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The vertical sum `{0} × Y + M` is meagre when `Y` has the Weiss property and `M` is
meagre. -/
lemma isMeagre_vsum {Y : Set ℝ} (hY : WeissProp Y) {M : Set (ℝ × ℝ)} (hM : IsMeagre M) :
    IsMeagre {q : ℝ × ℝ | ∃ y ∈ Y, ∃ m ∈ M, q = (m.1, y + m.2)} := by
  let sw : ℝ × ℝ ≃ₜ ℝ × ℝ := Homeomorph.prodComm ℝ ℝ
  have hM' : IsMeagre (sw ⁻¹' M) := hM.preimage_of_isOpenMap sw.continuous sw.isOpenMap
  have h := (isMeagre_hsum hY hM').preimage_of_isOpenMap sw.continuous sw.isOpenMap
  refine h.mono ?_
  rintro q ⟨y, hy, m, hm, rfl⟩
  refine ⟨y, hy, (m.2, m.1), ?_, ?_⟩
  · simpa [sw] using hm
  · simp [sw]

/-- **TBE-OP-0773** holds: if `X, Y ⊆ ℝ` are meagre-additive, then `X × Y` is meagre-additive in
`ℝ × ℝ`. -/
theorem proved : SelectionAndReals.MeagreAdditiveProductClosed := by
  intro X Y hX hY M hM
  have hWX := weissProp_of_meagreAdditive (X := X) hX
  have hWY := weissProp_of_meagreAdditive (X := Y) hY
  refine (isMeagre_hsum hWX (isMeagre_vsum hWY hM)).mono ?_
  rintro p ⟨q, ⟨hq₁, hq₂⟩, m, hm, rfl⟩
  exact ⟨q.1, hq₁, (m.1, q.2 + m.2), ⟨q.2, hq₂, m, hm, rfl⟩, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0773

end

end _Consolidated_007

-- Source: TbeOp1012.lean
section _Consolidated_008

/-!
# TBE-OP-1012 under the Continuum Hypothesis

Koszmider's question asks whether, for every compact Hausdorff space `K` of weight less than `𝔠`,
the space `C(K)` is Banach-isomorphic to `C(L)` for some totally disconnected compact Hausdorff
space `L`. The source poses it under `MA + ¬CH`; the catalogue statement drops that hypothesis.
Under `CH` the answer is yes, by a classical argument:

* weight less than `𝔠 = ℵ₁` means countable weight, so `K` is second countable, hence
  metrizable;
* a countable compact metrizable space is totally disconnected, and one takes `L = K`;
* for an uncountable compact metrizable `K`, Miljutin's theorem gives
  `C(K) ≃L C(ℕ → Bool)`, and the Cantor space is totally disconnected.

This establishes the consistency of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1012

open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- TBE-OP-1012: under `CH`, for every compact Hausdorff space `K` of weight less than `𝔠`,
`C(K)` is Banach-isomorphic to `C(L)` for a totally disconnected compact Hausdorff `L`. -/
theorem op1012 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    KoszmiderMaNotChSmallWeightCkBoolean := by
  intro K _ hc hT hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := Solutions.TypeBEasyHalves.secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace K := metrizableSpace_of_t3_secondCountable K
  by_cases hK : Countable K
  · have := totallyDisconnectedSpace_of_countable_metrizable K
    exact ⟨K, inferInstance, hc, hT, this,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE (ContinuousLinearEquiv.refl ℝ _)⟩
  · obtain ⟨e⟩ := BanachCK.nonempty_continuousLinearEquiv_cantorSpace (K := K) hK
    exact ⟨ℕ → Bool, inferInstance, inferInstance, inferInstance, inferInstance,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE e⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1012

end

end _Consolidated_008

-- Source: TbeOp1151.lean
section _Consolidated_009

/-!
# Evaluation need not induce an isomorphism of Bohr compactifications

We answer Wu's question in Galindo, Hernández and Wu, *Open Problems in Topology II*,
Chapter 42, Question 4. Use the discrete group of null-homotopic maps of the quaternionic
sphere from the counterexample to Question 3. Restriction to the compact family of point
representations defines a homomorphism from the Chu quasi-dual to the group of continuous
maps of the sphere. It takes the element constructed there to the identity map. A continuous
character on the mapping group detects this map and vanishes on every null-homotopic map.
It therefore distinguishes the two compactifications with their prescribed evaluation maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Opit2Ch38To55 TbeOp0464

/-- Restriction to the compact family of point representations as a homomorphism. -/
def traceHom : D →* C(ThreeSphere, ThreeSphere) where
  toFun a := traceMap (unpack a)
  map_one' := (traceMap_eval (unpack 1) 1 (epsilon_apply 1)).trans rfl
  map_mul' a b := by
    ext x : 1
    apply Function.LeftInverse.injective
      (show Function.LeftInverse firstRow quat from firstRow_quat)
    apply Subtype.ext
    rw [ContinuousMap.mul_apply, quat_mul, quat_traceMap, quat_traceMap, quat_traceMap]
    rfl

/-- No compatible isomorphism exists for the Bohr compactifications of this example. -/
theorem not_wuBohrCompactificationOfChuQuasiDual :
    ¬ WuBohrCompactificationOfChuQuasiDual := by
  intro hw
  obtain ⟨K, _, _, χ, _, _, _, hχ, hnull, hn⟩ := exists_character
  obtain ⟨B, _, _, i, hB, ht, hc, hi, hd, hu⟩ := exists_bohr G
  obtain ⟨C, _, _, j, hC, ht', hc', hj, hd', hv⟩ := exists_bohr D
  obtain ⟨Φ, hΦ, _, he⟩ := hw G inferInstance inferInstance inferInstance isMAP D unpack
    inferInstance (fun _ π ↦ π.property.1) (fun _ _ _ _ ↦ rfl) B C i j epsilon
    hB ht hc hC ht' hc' hi hd hj hd' epsilon_apply hu hv
  have htH : Continuous traceHom := traceMap.continuous.comp unpack.continuous
  obtain ⟨F, ⟨hF, hFj⟩, _⟩ := hv K (χ.comp traceHom) inferInstance inferInstance inferInstance
    (hχ.comp htH)
  have eq : (fun x ↦ F (Φ x)) = fun _ ↦ (1 : K) := by
    funext x
    exact EqOn.closure (s := range i) (by
      rintro _ ⟨g, rfl⟩
      change F (Φ (i g)) = 1
      rw [he g, hFj, MonoidHom.comp_apply]
      have e : traceHom (epsilon g) = g.toMap := traceMap_eval _ _ (epsilon_apply g)
      rw [e, hnull]) (hF.comp hΦ) (continuous_const (y := (1 : K))) (hd x)
  let p := unpack.symm patch
  have h : traceHom p = ContinuousMap.id ThreeSphere := traceMap_patch
  have ht := congrFun eq (Φ.symm (j p))
  change F (Φ (Φ.symm (j p))) = 1 at ht
  rw [Φ.apply_symm_apply, hFj, MonoidHom.comp_apply, h] at ht
  exact hn ht

end TopologyByExample.OpenProblems.Solutions.TbeOp1151

end

end _Consolidated_009

-- Source: TbeOp1757/Transfer.lean
section _Consolidated_010

/-!
# From box-null sets of reals to box-null sets of binary expansions

`cantorBoxNull_expansions`: if `X ⊆ ℝ` is box-null (`TbeOp1003.IsBoxNull`), then the set of all
binary expansions of the points of `X` (both expansions of a dyadic rational included) is
box-null in the Cantor space (`CantorBoxNull`).

The point is that a ball of radius `2⁻ᴸ` around `y` only meets expansions whose first `L` digits
give a partial sum `m / 2ᴸ` with `⌊2ᴸ y⌋ - 1 ≤ m ≤ ⌊2ᴸ y⌋ + 1`, and that the first `L` digits are
determined by that partial sum (`eq_of_psum_eq`). So `B` balls give at most `3 B` prefixes. This
is the counting step of the proof of Corollary 5.2 in O. Zindulka, *Null-additive sets and
packing measures* (preprint, arXiv:2610.05283), where the preimage of a set of diameter `δ` under
the binary-expansion map is covered by three sets of diameter at most `δ`; the details here are
our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Finset
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.Solutions.TbeOp1003 (IsBoxNull)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1757

/-- The partial sum `∑_{i<L} x i / 2^(i+1)` of a binary sequence, as in `IsBinaryExpansionOf`. -/
noncomputable def psum (L : ℕ) (x : ℕ → Bool) : ℝ :=
  (Finset.range L).sum (fun i => if x i then ((1 : ℝ) / 2) ^ (i + 1) else 0)

/-- Partial sums are nonnegative. -/
theorem psum_nonneg (L : ℕ) (x : ℕ → Bool) : 0 ≤ psum L x :=
  Finset.sum_nonneg fun i _ => by split_ifs <;> positivity

/-- Partial sums are at most `1 - 2⁻ᴸ`. -/
theorem psum_le (L : ℕ) (x : ℕ → Bool) : psum L x ≤ 1 - (1 / 2 : ℝ) ^ L := by
  induction L with
  | zero => simp [psum]
  | succ L ih =>
    simp only [psum, Finset.sum_range_succ] at ih ⊢
    have : (if x L then ((1 : ℝ) / 2) ^ (L + 1) else 0) ≤ (1 / 2 : ℝ) ^ (L + 1) := by
      split_ifs <;> first | exact le_rfl | positivity
    rw [pow_succ] at this ⊢
    linarith

/-- Peeling off the first digit. -/
theorem psum_succ (L : ℕ) (x : ℕ → Bool) :
    psum (L + 1) x = (if x 0 then 1 / 2 else 0) + psum L (fun i => x (i + 1)) / 2 := by
  simp only [psum, Finset.sum_range_succ', Finset.sum_div]
  rw [add_comm]
  congr 1
  · split_ifs <;> norm_num
  · refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> ring

/-- The first `L` digits are determined by the partial sum. -/
theorem eq_of_psum_eq {L : ℕ} {x x' : ℕ → Bool} (h : psum L x = psum L x') :
    ∀ i < L, x i = x' i := by
  induction L generalizing x x' with
  | zero => intro i hi; omega
  | succ L ih =>
    rw [psum_succ, psum_succ] at h
    have ha := psum_nonneg L (fun i => x (i + 1))
    have hb := psum_le L (fun i => x (i + 1))
    have ha' := psum_nonneg L (fun i => x' (i + 1))
    have hb' := psum_le L (fun i => x' (i + 1))
    have hp : (0 : ℝ) < (1 / 2) ^ L := by positivity
    have h0 : x 0 = x' 0 := by
      cases hx : x 0 <;> cases hx' : x' 0 <;> simp only [hx, hx'] at h ⊢ <;>
        simp at h <;> nlinarith
    rw [h0] at h
    have htail := ih (x := fun i => x (i + 1)) (x' := fun i => x' (i + 1)) (by linarith)
    intro i hi
    rcases i with _ | i
    · exact h0
    · exact htail i (by omega)

/-- `2ᴸ` times a partial sum is an integer. -/
theorem exists_int_psum (L : ℕ) (x : ℕ → Bool) : ∃ m : ℤ, psum L x * 2 ^ L = m := by
  induction L generalizing x with
  | zero => exact ⟨0, by simp [psum]⟩
  | succ L ih =>
    obtain ⟨m, hm⟩ := ih (fun i => x (i + 1))
    refine ⟨(if x 0 then 2 ^ L else 0) + m, ?_⟩
    rw [psum_succ, pow_succ]
    split_ifs
    · push_cast; rw [← hm]; ring
    · push_cast; rw [← hm]; ring

/-- `B k / 3 → ∞` when `B k → ∞`. -/
theorem tendsto_div_three {B : ℕ → ℕ} (hB : Tendsto B atTop atTop) :
    Tendsto (fun k => B k / 3) atTop atTop := by
  refine tendsto_atTop.2 fun m => ?_
  filter_upwards [tendsto_atTop.1 hB (3 * m)] with k hk
  exact (Nat.le_div_iff_mul_le (by norm_num)).2 (by omega)

/-- **Expansions of a box-null set of reals form a box-null subset of the Cantor space.** -/
theorem cantorBoxNull_expansions {X : Set ℝ} (hX : IsBoxNull X) :
    CantorBoxNull {x | ∃ r ∈ X, IsBinaryExpansionOf x r} := by
  classical
  intro ℓ B hB
  obtain ⟨S, hXS, hS⟩ := hX (fun k => (1 / 2 : ℝ) ^ ℓ k) (fun k => by positivity) _
    (tendsto_div_three hB)
  refine ⟨fun j => {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}, fun x ⟨r, hr, hxr⟩ => ?_,
    fun j => ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hXS hr)
    exact mem_iUnion.2 ⟨j, r, hj, hxr⟩
  filter_upwards [hS j] with k ⟨F, hF, hFS⟩
  set L := ℓ k
  set T : Set (ℕ → Bool) := {x | ∃ r ∈ S j, IsBinaryExpansionOf x r}
  -- a witness in `T` for each value of `2ᴸ · psum`
  have hw : ∀ m : ℤ, ∃ w : ℕ → Bool, (∃ x ∈ T, psum L x * 2 ^ L = m) → psum L w * 2 ^ L = m := by
    intro m
    by_cases hm : ∃ x ∈ T, psum L x * 2 ^ L = m
    · obtain ⟨x, -, hx⟩ := hm
      exact ⟨x, fun _ => hx⟩
    · exact ⟨fun _ => false, fun h' => absurd h' hm⟩
  choose w hw using hw
  refine ⟨(F ×ˢ range 3).image fun p => w (⌊p.1 * 2 ^ L⌋ + p.2 - 1), ?_, fun x hx => ?_⟩
  · calc _ ≤ (F ×ˢ range 3).card := Finset.card_image_le
      _ = F.card * 3 := by rw [Finset.card_product, Finset.card_range]
      _ ≤ B k / 3 * 3 := Nat.mul_le_mul_right _ hF
      _ ≤ B k := Nat.div_mul_le_self _ _
  obtain ⟨r, hr, hxr⟩ := hx
  obtain ⟨y, hy, hry⟩ := mem_iUnion₂.1 (hFS hr)
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hry
  obtain ⟨m, hm⟩ := exists_int_psum L x
  have h2L : (0 : ℝ) < 2 ^ L := by positivity
  have hhalf : (1 / 2 : ℝ) ^ L * 2 ^ L = 1 := by rw [← mul_pow]; norm_num
  have hlo : psum L x ≤ r := (hxr L).1
  have hhi : r ≤ psum L x + (1 / 2 : ℝ) ^ L := (hxr L).2
  -- `m` is within one of `⌊2ᴸ y⌋`
  have hm1 : (m : ℝ) ≤ r * 2 ^ L := by rw [← hm]; exact mul_le_mul_of_nonneg_right hlo h2L.le
  have hm2 : r * 2 ^ L ≤ m + 1 := by
    rw [← hm, ← hhalf, ← add_mul]; exact mul_le_mul_of_nonneg_right hhi h2L.le
  have hy1 : (r - y) * 2 ^ L < 1 := by rw [← hhalf]; exact mul_lt_mul_of_pos_right hry.2 h2L
  have hy2 : -1 < (r - y) * 2 ^ L := by
    rw [← hhalf, ← neg_mul]; exact mul_lt_mul_of_pos_right hry.1 h2L
  set f := ⌊y * 2 ^ L⌋
  have hf1 : (f : ℝ) ≤ y * 2 ^ L := Int.floor_le _
  have hf2 : y * 2 ^ L < f + 1 := Int.lt_floor_add_one _
  have hlow : f - 1 ≤ m := by
    have : (f : ℝ) - 2 < m := by nlinarith
    have : f - 2 < m := by exact_mod_cast this
    omega
  have hhigh : m ≤ f + 1 := by
    have : (m : ℝ) < f + 2 := by nlinarith
    have : m < f + 2 := by exact_mod_cast this
    omega
  refine ⟨w m, Finset.mem_image.2 ⟨(y, (m - f + 1).toNat), Finset.mem_product.2 ⟨hy,
    Finset.mem_range.2 (by omega)⟩, ?_⟩, ?_⟩
  · congr 1
    have : ((m - f + 1).toNat : ℤ) = m - f + 1 := Int.toNat_of_nonneg (by omega)
    simp only [this, f]; ring
  · have hwm := hw m ⟨x, ⟨r, hr, hxr⟩, hm⟩
    refine eq_of_psum_eq ?_
    have := hwm.trans hm.symm
    exact (mul_left_inj' h2L.ne').1 this.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp1757

end

end _Consolidated_010

-- Source: TbeOp2616.lean
section _Consolidated_011

/-!
# Countably compact Hausdorff spaces with a continuous weak selection are weakly orderable

Problem TBE-OP-2616 (Gutev, *Selections and hyperspaces*, in *Recent Progress in General
Topology III*, Problem 3.10, Hausdorff case, credited there to Artico, Marconi, Pelant, Rotter
and Tkachenko) asks whether every countably compact Hausdorff space with a continuous weak
selection is weakly orderable. Motooka proved that it is (K. Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 1.5; read in full), answering the question
in the form posed by Buhagiar and Gutev (Math. Slovaca 63 (2013), Question 1). Motooka notes
that the variant for separately continuous weak selections remains open; the problem formalized
here asks for a continuous one.

A space is weakly orderable when some linear order has all its open rays open, that is, when
its order topology is coarser than the given topology; this is the definition used by Artico et
al. and by Motooka. The hypothesis `HasWeakSelection` asks for a continuous symmetric selection
on `X × X`; the source asks for continuity on the hyperspace of at most two-point sets with the
Vietoris topology. Since `(x, y) ↦ {x, y}` is continuous, the source's hypothesis implies ours,
and the proof uses only continuity on `X × X`.

The proof follows Motooka's, with these departures:

* `WeakSelections/SeqCompact.lean`: the space is sequentially compact (van Douwen's theorem, as
  quoted by Motooka; van Douwen's paper was not read, and the proof there is a reconstruction
  made for this file, by the infinite Ramsey theorem for pairs);
* `WeakSelections/RayUniform.lean`: Motooka's Lemma 3.1, proved only for neighbourhoods that are
  open rays, without the regularity of the selection topology (Gutev and Nogura) that Motooka
  uses;
* `WeakSelections/Order.lean`: Motooka and Yamauchi's construction of a coarser linear order
  from (ray-)local uniformity, read only in the authors' RIMS Kôkyûroku announcement, where one
  step (Fact 3.4) is only sketched; its proof there is a reconstruction from the sketch.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2616

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.WeakSelections

/-- **Motooka.** A countably compact Hausdorff space with a continuous weak selection is weakly
orderable. -/
theorem isWeaklyOrderable_of_countablyCompact {X : Type*} [TopologicalSpace X] [T2Space X]
    [CountablyCompactSpace X] (h : HasWeakSelection X) : IsWeaklyOrderable X := by
  obtain ⟨R, hR, hS⟩ := exists_tourn_sep h
  have := seqCompactSpace_of_tourn hR hS
  exact isWeaklyOrderable_of_rayLU hR (hS.isClosed_ge hR) (hS.isClosed_le hR) (rayLU hR hS)
    (rayLU_flip hR hS)

/-- TBE-OP-2616 has a positive answer. -/
theorem proved : RecentProgress3Part2.ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable :=
  by
  intro X _ _ _ h
  exact isWeaklyOrderable_of_countablyCompact h

end TopologyByExample.OpenProblems.Solutions.TbeOp2616

end

end _Consolidated_011

-- Source: TbeOp3467.lean
section _Consolidated_012

/-!
# TBE-OP-3467: no compactified `Ψ`-space of size `ℵ₁` has a square of degree four

We prove `disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour`. For every family
`A ⊆ 𝒫(ℕ)` of size `ℵ₁`, the square of the one-point compactification of `Ψ(A)` is an
`LΣ(≤ 3)`-space by `TbeOp3468.psi_square_degree_three`, so it is never outside `LΣ(≤ 3)`.

The lemma `TbeOp3468.psi_square_degree_three` was written by OpenAI's Codex (GPT-6.2 Astra) and
checked by Claude agents and by Lean; this reduction was written by Claude.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3467

open TopologyByExample.OpenProblems.Opit2Ch01To17

/-- No almost disjoint family of size `ℵ₁` makes the square of the one-point compactification
of its `Ψ`-space fail to be `LΣ(≤ 3)`. -/
public theorem disproved : ¬ OkunevOnePointCompactificationPsiSquareDegreeFour := by
  rintro ⟨A, -, hA, hn⟩
  exact hn (TbeOp3468.psi_square_degree_three A hA).1

end TopologyByExample.OpenProblems.Solutions.TbeOp3467

end _Consolidated_012

-- Source: TreeLike/SmallDisplacement/Product.lean
section _Consolidated_013

/-!
# A product construction for small-displacement fixed-point-free maps

Let `B` be a compact metrizable Hausdorff space, `f : B → B` a continuous map without fixed
points, `Z ⊆ B` a closed set mapped into itself by `f`, and `ζ ∈ Z`. Inside the countable power
`ℕ → B` consider the set `seqSpace ζ Z` of sequences that equal `ζ` before some index `k` and lie
in `Z` after it (the coordinate `k` is free). This set is closed (`isClosed_seqSpace`), hence
compact metrizable.

For each `N` the map `seqMap f N` keeps the coordinates below `N`, applies `f` at the coordinate
`N` and puts `ζ` at the coordinates beyond `N`. It maps `seqSpace ζ Z` into itself (this is where
`f '' Z ⊆ Z` is used) and has no fixed point, since it moves the coordinate `N`. As it fixes the
coordinates below `N`, its displacement is uniformly small for large `N` in any compatible metric.

To see that `seqSpace ζ Z` is tree-like, take continuous surjections `σ m : B → T m` onto
Hausdorff spaces, each determined by the next and jointly separating points. Applying `σ m` to the
first `m + 1` coordinates maps `seqSpace ζ Z` onto the staircase `stair (σ m ζ) (σ m '' Z) m`
(`sigmaMap`, `sigmaMap_surjective`); these maps again form a separating sequence, so
`seqSpace ζ Z` has tree covers as soon as every staircase does (`hasTreeCovers_seqSpace`). The
conclusion `not_lewis28_of_fpf_of_stair` then gives a negative answer to Bellamy's question
whether a tree-like continuum has an `ε > 0` such that every map moving each point less than `ε`
has a fixed point.

The space and the maps follow the proof of Theorem 4.2 of P. Minc, *A tree-like continuum
admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992),
99-106, with a single factor `B` in place of the paper's sequence of factors (only
fixed-point-freeness is needed here, not the absence of periodic points of small period). The
proof of tree-likeness through maps onto staircases is the agents' own; it replaces the paper's
Proposition 4.1, whose proof rests on results of Case-Chamberlin and Sher that were not obtained.
The argument has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.SmallDisplacement

variable {B : Type*} [TopologicalSpace B]

/-- The sequences in `B` that equal `ζ` before some index `k` and lie in `Z` after it. -/
def seqSpace (ζ : B) (Z : Set B) : Set (ℕ → B) :=
  {x | ∃ k, (∀ j < k, x j = ζ) ∧ ∀ j, k < j → x j ∈ Z}

/-- If `ζ ∈ Z` and `Z` is closed in a T1 space, then `seqSpace ζ Z` is closed. -/
theorem isClosed_seqSpace [T1Space B] {ζ : B} {Z : Set B} (hZ : IsClosed Z) (hζ : ζ ∈ Z) :
    IsClosed (seqSpace ζ Z) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hex : ∃ k, x k ≠ ζ := by
    by_contra h
    push Not at h
    exact hx ⟨0, fun j hj ↦ absurd hj (Nat.not_lt_zero j), fun j _ ↦ (h j).symm ▸ hζ⟩
  let k := Nat.find hex
  have hk : x k ≠ ζ := Nat.find_spec hex
  have hbelow : ∀ j < k, x j = ζ := fun j hj ↦ by
    by_contra h
    exact Nat.find_min hex hj h
  obtain ⟨j, hkj, hj⟩ : ∃ j, k < j ∧ x j ∉ Z := by
    by_contra h
    push Not at h
    exact hx ⟨k, hbelow, h⟩
  refine ⟨{y | y k ≠ ζ ∧ y j ∉ Z}, ?_, ?_, ⟨hk, hj⟩⟩
  · rintro y ⟨hyk, hyj⟩ ⟨k', hk'1, hk'2⟩
    rcases lt_trichotomy k' k with h | h | h
    · exact hyj (hk'2 j (h.trans hkj))
    · exact hyj (hk'2 j (h ▸ hkj))
    · exact hyk (hk'1 k h)
  · exact ((isOpen_compl_singleton.preimage (continuous_apply k)).inter
      ((continuous_apply j : Continuous fun y : ℕ → B ↦ y j).isOpen_preimage _
        hZ.isOpen_compl))

/-- The underlying map of `seqMap`: keep the coordinates below `N`, apply `f` at `N`, and put `ζ`
beyond `N`. -/
def seqMapFun (f : B → B) (ζ : B) (N : ℕ) (x : ℕ → B) : ℕ → B :=
  fun j ↦ if j < N then x j else if j = N then f (x N) else ζ

/-- `seqMapFun f ζ N` is continuous when `f` is. -/
theorem continuous_seqMapFun {f : B → B} (hf : Continuous f) (ζ : B) (N : ℕ) :
    Continuous (seqMapFun f ζ N) := by
  refine continuous_pi fun j ↦ ?_
  unfold seqMapFun
  split_ifs
  · exact continuous_apply j
  · exact hf.comp (continuous_apply N)
  · exact continuous_const

omit [TopologicalSpace B] in
/-- `seqMapFun f ζ N` maps `seqSpace ζ Z` into itself when `f` maps `Z` into itself and `ζ ∈ Z`. -/
theorem mapsTo_seqMapFun {f : B → B} {ζ : B} {Z : Set B} (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) : MapsTo (seqMapFun f ζ N) (seqSpace ζ Z) (seqSpace ζ Z) := by
  rintro x ⟨k, hk1, hk2⟩
  by_cases hkN : k < N
  · refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left (hj.trans hkN), hk1 j hj]
    · simp only [seqMapFun]
      split_ifs with h1 h2
      · exact hk2 j hj
      · exact hfZ (hk2 N hkN)
      · exact hζ
  · refine ⟨N, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left hj]
      exact hk1 j (lt_of_lt_of_le hj (not_lt.mp hkN))
    · simp only [seqMapFun, ite_eq_right (not_lt.mpr hj.le), ite_eq_right hj.ne']
      exact hζ

/-- The self-map of `seqSpace ζ Z` that keeps the coordinates below `N`, applies `f` at the
coordinate `N` and puts `ζ` at the coordinates beyond `N`. -/
def seqMap {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z) (N : ℕ) :
    C(seqSpace ζ Z, seqSpace ζ Z) where
  toFun x := ⟨seqMapFun f ζ N x, mapsTo_seqMapFun hfZ hζ N x.property⟩
  continuous_toFun :=
    ((continuous_seqMapFun f.continuous ζ N).comp continuous_subtypeVal).subtype_mk _

/-- `seqMap` does not change the coordinates below `N`. -/
theorem seqMap_apply_of_lt {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    {N j : ℕ} (hj : j < N) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val j = x.val j := by
  change seqMapFun f ζ N x.val j = x.val j
  simp only [seqMapFun, ite_eq_left hj]

/-- `seqMap` applies `f` at the coordinate `N`. -/
theorem seqMap_apply_self {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val N = f (x.val N) := by
  change seqMapFun f ζ N x.val N = f (x.val N)
  simp only [seqMapFun, lt_irrefl, ite_false, ite_true]

/-- If `f` has no fixed point then neither has `seqMap`. -/
theorem seqMap_ne {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (hf : ∀ b, f b ≠ b) (N : ℕ) (x : seqSpace ζ Z) : seqMap f hfZ hζ N x ≠ x := by
  intro h
  apply hf (x.val N)
  rw [← seqMap_apply_self f hfZ hζ N x, h]

section Sigma

variable {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] {ζ : B} {Z : Set B}

/-- Applying `σ m` to the first `m + 1` coordinates maps `seqSpace ζ Z` into the staircase of
`σ m ζ` and `σ m '' Z`. -/
theorem mapsTo_sigma (σ : ∀ m, C(B, T m)) (m : ℕ) (x : ℕ → B) (hx : x ∈ seqSpace ζ Z) :
    (fun j : Fin (m + 1) ↦ σ m (x j)) ∈ stair (σ m ζ) (σ m '' Z) m := by
  obtain ⟨k, hk1, hk2⟩ := hx
  by_cases hkm : k ≤ m
  · refine ⟨⟨k, Nat.lt_succ_of_le hkm⟩, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [hk1 j hj]
    · exact mem_image_of_mem _ (hk2 j hj)
  · refine ⟨Fin.last m, fun j hj ↦ ?_, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩
    have hj' : (j : ℕ) < m := hj
    simp only [hk1 j (hj'.trans (not_le.mp hkm))]

/-- The map from `seqSpace ζ Z` to the staircase of `σ m ζ` and `σ m '' Z` applying `σ m` to the
first `m + 1` coordinates. -/
def sigmaMap (σ : ∀ m, C(B, T m)) (m : ℕ) : C(seqSpace ζ Z, stair (σ m ζ) (σ m '' Z) m) where
  toFun x := ⟨fun j ↦ σ m (x.val j), mapsTo_sigma σ m x.val x.property⟩
  continuous_toFun := (continuous_pi fun j : Fin (m + 1) ↦
    (σ m).continuous.comp ((continuous_apply (j : ℕ)).comp continuous_subtypeVal)).subtype_mk _

/-- The coordinates of `sigmaMap σ m x`. -/
theorem sigmaMap_apply (σ : ∀ m, C(B, T m)) (m : ℕ) (x : seqSpace ζ Z) (j : Fin (m + 1)) :
    (sigmaMap σ m x).val j = σ m (x.val j) := rfl

/-- If `σ m` is surjective and `ζ ∈ Z`, then `sigmaMap σ m` is surjective. -/
theorem sigmaMap_surjective (σ : ∀ m, C(B, T m)) (m : ℕ) (hs : Function.Surjective (σ m))
    (hζ : ζ ∈ Z) : Function.Surjective (sigmaMap (ζ := ζ) (Z := Z) σ m) := by
  classical
  rintro ⟨v, k, hk1, hk2⟩
  choose g hg using hs
  let zp : T m → B := fun t ↦ if h : t ∈ σ m '' Z then h.choose else ζ
  have hzpZ : ∀ t, zp t ∈ Z := fun t ↦ by
    by_cases h : t ∈ σ m '' Z
    · simp only [zp, dite_eq_left h]
      exact h.choose_spec.1
    · simp only [zp, dite_eq_right h]
      exact hζ
  have hzpσ : ∀ t ∈ σ m '' Z, σ m (zp t) = t := fun t h ↦ by
    simp only [zp, dite_eq_left h]
    exact h.choose_spec.2
  let x : ℕ → B := fun i ↦
    if h : i < m + 1 then
      (if (⟨i, h⟩ : Fin (m + 1)) < k then ζ
        else if (⟨i, h⟩ : Fin (m + 1)) = k then g (v k) else zp (v ⟨i, h⟩))
    else ζ
  have hx : x ∈ seqSpace ζ Z := by
    refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · have hjm : j < m + 1 := hj.trans k.isLt
      have hjk : (⟨j, hjm⟩ : Fin (m + 1)) < k := hj
      simp only [x, dite_eq_left hjm, ite_eq_left hjk]
    · by_cases hjm : j < m + 1
      · have hjk : k < (⟨j, hjm⟩ : Fin (m + 1)) := hj
        simp only [x, dite_eq_left hjm, ite_eq_right (not_lt.mpr hjk.le), ite_eq_right hjk.ne']
        exact hzpZ _
      · simp only [x, dite_eq_right hjm]
        exact hζ
  refine ⟨⟨x, hx⟩, Subtype.ext (funext fun j ↦ ?_)⟩
  rw [sigmaMap_apply]
  have hj : (j : ℕ) < m + 1 := j.isLt
  simp only [x, dite_eq_left hj, Fin.eta]
  split_ifs with h1 h2
  · exact (hk1 j h1).symm
  · rw [hg, h2]
  · exact hzpσ _ (hk2 j (lt_of_le_of_ne (not_lt.mp h1) (Ne.symm h2)))

/-- If `σ (m + 1)` determines `σ m`, then `sigmaMap σ (m + 1)` determines `sigmaMap σ m`. -/
theorem sigmaMap_mono (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') (m : ℕ) (x x' : seqSpace ζ Z)
    (h : sigmaMap σ (m + 1) x = sigmaMap σ (m + 1) x') : sigmaMap σ m x = sigmaMap σ m x' := by
  refine Subtype.ext (funext fun j ↦ ?_)
  rw [sigmaMap_apply, sigmaMap_apply]
  apply hmono
  have := congrArg (fun v ↦ v.val ⟨j, by omega⟩) h
  simpa only [sigmaMap_apply] using this

/-- Agreement under `σ n` implies agreement under `σ m` for `m ≤ n`, when each `σ (k + 1)`
determines `σ k`. -/
theorem sigma_eq_of_le (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') {m n : ℕ} (hmn : m ≤ n)
    {b b' : B} (h : σ n b = σ n b') : σ m b = σ m b' := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact ih (hmono n b b' h)

/-- If the `σ m` separate points of `B`, then the maps `sigmaMap σ m` separate points of
`seqSpace ζ Z`. -/
theorem sigmaMap_sep (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') (x x' : seqSpace ζ Z) (hne : x ≠ x') :
    ∃ m, sigmaMap σ m x ≠ sigmaMap σ m x' := by
  obtain ⟨j, hj⟩ : ∃ j, x.val j ≠ x'.val j := by
    by_contra h
    push Not at h
    exact hne (Subtype.ext (funext h))
  obtain ⟨m₀, hm₀⟩ := hsep _ _ hj
  refine ⟨max m₀ j, fun h ↦ hm₀ (sigma_eq_of_le σ hmono (le_max_left m₀ j) ?_)⟩
  have := congrArg (fun v ↦ v.val ⟨j, Nat.lt_succ_of_le (le_max_right m₀ j)⟩) h
  simpa only [sigmaMap_apply] using this

end Sigma

/-- `seqSpace ζ Z` has tree covers when `B` is compact metrizable, `Z` is closed and contains
`ζ`, and there is a separating sequence of continuous surjections `σ m` of `B` onto Hausdorff
spaces, each determined by the next, such that every staircase of `σ m ζ` and `σ m '' Z` has tree
covers. -/
theorem hasTreeCovers_seqSpace [CompactSpace B] [MetrizableSpace B]
    {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') {ζ : B} {Z : Set B} (hZ : IsClosed Z)
    (hζ : ζ ∈ Z) (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    HasTreeCovers (seqSpace ζ Z) := by
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  exact PeriodicPointFree.hasTreeCovers_of_separating (sigmaMap σ)
    (fun m ↦ sigmaMap_surjective σ m (hsurj m) hζ) (sigmaMap_mono σ hmono)
    (sigmaMap_sep σ hmono hsep) hstair

open TopologyByExample.OpenProblems in
/-- A negative answer to Bellamy's small-displacement question for tree-like continua, from one
compact metrizable Hausdorff space `B` with two points, a fixed-point-free self-map `f`, a closed
set `Z` mapped into itself by `f`, a point `ζ ∈ Z`, and a separating sequence of continuous
surjections `σ m` onto Hausdorff spaces, each determined by the next, whose staircases of `σ m ζ`
and `σ m '' Z` have tree covers. The space `seqSpace ζ Z` is then a tree-like continuum, and the
maps `seqMap f N` are fixed-point free with displacement tending to zero. The space and the maps
follow P. Minc (1992), Theorem 4.2, with one factor `B`. -/
theorem not_lewis28_of_fpf_of_stair {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [MetrizableSpace B] [Nontrivial B] (f : C(B, B)) (hf : ∀ b, f b ≠ b) {Z : Set B}
    (hZ : IsClosed Z) (hfZ : Set.MapsTo f Z Z) {ζ : B} (hζ : ζ ∈ Z)
    {T : ℕ → Type} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b')
    (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    ¬ PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp := by
  intro H
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  let e : B → seqSpace ζ Z := fun b ↦ ⟨fun j ↦ if j = 0 then b else ζ, 0,
    fun j hj ↦ absurd hj (Nat.not_lt_zero j),
    fun j hj ↦ by simp only [ite_eq_right hj.ne']; exact hζ⟩
  have : Nontrivial (seqSpace ζ Z) := by
    obtain ⟨b, b', hbb'⟩ := exists_pair_ne B
    refine ⟨e b, e b', fun h ↦ hbb' ?_⟩
    simpa [e] using congrArg (fun x : seqSpace ζ Z ↦ x.val 0) h
  have htree := hasTreeCovers_seqSpace σ hsurj hmono hsep hZ hζ hstair
  let M : MetricSpace (seqSpace ζ Z) := metrizableSpaceMetric (seqSpace ζ Z)
  obtain ⟨ε, hε, hfix⟩ :=
    H (seqSpace ζ Z) (PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers htree)
  obtain ⟨N, hN⟩ := exists_dist_lt_of_forall_lt_eq (fun n (x : seqSpace ζ Z) ↦ x.val n)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal)
    (fun x y h ↦ Subtype.ext (funext h)) hε
  obtain ⟨x, hx⟩ := hfix (seqMap f hfZ hζ N) (seqMap f hfZ hζ N).continuous
    fun x ↦ hN _ _ fun n hn ↦ (seqMap_apply_of_lt f hfZ hζ hn x).symm
  exact seqMap_ne f hfZ hζ hf N x hx

end TopologyByExample.TreeLike.SmallDisplacement

end

end _Consolidated_013
