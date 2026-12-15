/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Theorems.SmallClasses
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# Failure of well-filteredness without convergent sequences of distinct terms

Delete a point p from the square of βℕ. Give the remainder X the topology
whose nonempty opens are the traces of open neighbourhoods of p.
The traces of closed neighbourhoods of p are compact. Indeed, an
ultrafilter that converges to p in the square converges to every point
of X in the new topology. These traces form a filtered family with
empty intersection.

A sequence converging to x in X can be split using disjoint open
neighbourhoods of p and x. Terms outside the neighbourhood of x
would have to converge to p in the square, so there are only finitely
many of them. The sequence therefore converges to x in the square and
is eventually constant. The same obstruction to well-filteredness
persists in the rigid envelope of X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.PuncturedSquare

open FrontierMined DoubleUltrafilter

noncomputable section

private abbrev B := Ultrafilter ℕ
private abbrev K := B × B
private def p : K := (point, point)

private structure X where
  val : K
  ne : val ≠ p

private theorem inj : Function.Injective X.val := fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by
  cases h
  rfl

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ p ∈ V ∧ x.val ∈ V ∧ X.val ⁻¹' V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, trivial, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨A, ha, hp, hxA, huA⟩ := hu x hx.1
    obtain ⟨C, hc, hq, hxC, hvC⟩ := hv x hx.2
    exact ⟨A ∩ C, ha.inter hc, ⟨hp, hq⟩, ⟨hxA, hxC⟩, fun _ h ↦ ⟨huA h.1, hvC h.2⟩⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨V, hv, hp, hxV, h⟩ := hf U hu x hx
    exact ⟨V, hv, hp, hxV, h.trans (subset_sUnion_of_mem hu)⟩

private theorem trace_open {V : Set K} (hv : IsOpen V) (hp : p ∈ V) :
    IsOpen (X.val ⁻¹' V) :=
  fun _ hx ↦ ⟨V, hv, hp, hx, Subset.rfl⟩

private instance : T1Space X where
  t1 x := by
    apply isOpen_compl_iff.mp
    exact fun _ hy ↦ ⟨{x.val}ᶜ, isClosed_singleton.isOpen_compl, x.ne.symm, inj.ne hy,
      fun _ h e ↦ h (congrArg X.val e)⟩

private theorem principal_ne (n : ℕ) : (pure n : B) ≠ point :=
  fun e ↦ point_notMem_range_pure ⟨n, e⟩

private def grid (a : ℕ × ℕ) : X :=
  ⟨(pure a.1, pure a.2), fun e ↦ principal_ne a.1 (congrArg Prod.fst e)⟩

private theorem nearby {S : Set K} (hs : S ∈ 𝓝 p) : ∃ a, (grid a).val ∈ S := by
  have h : DenseRange (Prod.map (pure : ℕ → B) (pure : ℕ → B)) :=
    denseRange_pure.prodMap denseRange_pure
  obtain ⟨_, hx, a, rfl⟩ := mem_closure_iff_nhds.mp (h p) S hs
  exact ⟨a, hx⟩

private theorem grid_dense : DenseRange grid := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hp, -, hs⟩ := hu x hx
  obtain ⟨a, ha⟩ := nearby (hv.mem_nhds hp)
  exact ⟨_, hs ha, mem_range_self a⟩

private instance : SeparableSpace X := ⟨range grid, countable_range _, grid_dense⟩

private theorem compact_trace {F : Set K} (hc : IsClosed F) :
    IsCompact (X.val ⁻¹' F) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
  obtain ⟨r, hr, hl⟩ := hc.isCompact.ultrafilter_le_nhds' (f.map X.val) hf
  obtain ⟨x, hx, he⟩ : ∃ x ∈ X.val ⁻¹' F, r = p ∨ r = x.val := by
    by_cases h : r = p
    · obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show X.val ⁻¹' F ∈ (f : Filter X) from hf)
      exact ⟨x, hx, .inl h⟩
    · exact ⟨⟨r, h⟩, hr, .inr rfl⟩
  refine ⟨x, hx, le_nhds_iff.mpr fun U hxU hu ↦ ?_⟩
  obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hxU
  have hrV : r ∈ V := he.elim (fun e ↦ e.symm ▸ hp) (fun e ↦ e.symm ▸ hxV)
  exact mem_of_superset (show X.val ⁻¹' V ∈ (f : Filter X) from hl (hv.mem_nhds hrV)) hs

private theorem obstruction {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : X → Y} (hi : Function.Injective i) (hc : Continuous i) : ¬WellFilteredSpace Y := by
  intro h
  let F := (fun V ↦ i '' (X.val ⁻¹' V)) '' {V : Set K | V ∈ 𝓝 p ∧ IsClosed V}
  have hn : F.Nonempty := ⟨_, univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨U, ⟨hu, hcu⟩, rfl⟩ _ ⟨V, ⟨hv, hcv⟩, rfl⟩
    exact ⟨_, ⟨U ∩ V, ⟨inter_mem hu hv, hcu.inter hcv⟩, rfl⟩,
      image_mono (preimage_mono inter_subset_left), image_mono (preimage_mono inter_subset_right)⟩
  have hk : ∀ A ∈ F, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨V, ⟨-, hv⟩, rfl⟩
    exact ⟨(compact_trace hv).image hc, SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ F ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨x, -, rfl⟩ := hy _ ⟨univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
    obtain ⟨V, hv, hcv, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_singleton.isOpen_compl.mem_nhds (show p ∈ {x.val}ᶜ from x.ne.symm))
    exact hs (hi.mem_set_image.mp (hy _ ⟨V, ⟨hv, hcv⟩, rfl⟩)) rfl
  obtain ⟨_, ⟨V, ⟨hv, -⟩, rfl⟩, hempty⟩ :=
    h.exists_subset_of_sInter_subset F hn hd hk ∅ isOpen_empty he
  obtain ⟨a, ha⟩ := nearby hv
  exact hempty (mem_image_of_mem i (show grid a ∈ X.val ⁻¹' V from ha))

private theorem bad : ¬WellFilteredSpace X := obstruction Function.injective_id continuous_id

private theorem square_constant {u : ℕ → K} {x : K} (h : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace B := SequentiallyDiscreteSpace.of_extremallyDisconnected
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_fst.tendsto x).comp h),
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto x).comp h)] with n h₁ h₂
  exact Prod.ext h₁ h₂

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    classical
    obtain ⟨U, V, hu, hv, hx, hp, hd⟩ := t2_separation x.ne
    let w (n : ℕ) := if (u n).val ∈ U then p else (u n).val
    have hw : Tendsto w atTop (𝓝 p) := by
      apply tendsto_nhds.mpr
      intro W ho hpW
      filter_upwards [h.eventually ((trace_open (hu.union ho) (.inr hpW)).mem_nhds
        (show x.val ∈ U ∪ W from .inl hx))] with n hn
      change w n ∈ W
      unfold w
      split
      · exact hpW
      · exact Or.resolve_left hn ‹_›
    have ht : Tendsto (X.val ∘ u) atTop (𝓝 x.val) := by
      apply tendsto_nhds.mpr
      intro W ho hxW
      filter_upwards [square_constant hw, h.eventually
        ((trace_open (ho.union hv) (.inr hp)).mem_nhds (show x.val ∈ W ∪ V from .inl hxW))]
        with n hn hmem
      have hU : (u n).val ∈ U := by
        by_contra hnU
        exact (u n).ne (by simpa only [w, ite_eq_right hnU] using hn)
      exact Or.resolve_right hmem (disjoint_left.mp hd hU)
    exact (square_constant ht).mono fun _ hn ↦ inj hn


private instance : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨A, ha, hn⟩ := (CompactHausdorff.separable_regular_weightAtMostContinuum (X := K)).out
  let g (a : A × A) := X.val ⁻¹' (a.1.val ∪ a.2.val)
  refine ⟨g '' {a | p ∈ a.1.val}, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨⟨u, v⟩, h, rfl⟩
    exact trace_open ((ha.isOpen u.property).union (ha.isOpen v.property)) (.inl h)
  · intro x U hx hu
    obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hx
    obtain ⟨W, hw, hpW, hW⟩ := ha.isOpen_iff.mp hv _ hp
    obtain ⟨T, ht, hxT, hT⟩ := ha.isOpen_iff.mp hv _ hxV
    exact ⟨_, ⟨(⟨W, hw⟩, ⟨T, ht⟩), hpW, rfl⟩, Or.inr hxT,
      (preimage_mono (union_subset hW hT)).trans hs⟩
  · refine mk_image_le.trans ((mk_subtype_le _).trans ?_)
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hn hn).trans_eq (mul_eq_self aleph0_le_continuum)

private def row (b : B) : X :=
  ⟨(b, pure 0), fun e ↦ principal_ne 0 (congrArg Prod.snd e)⟩

private theorem row_continuous : Continuous row := by
  apply continuous_def.mpr
  intro S hs
  apply isOpen_iff_forall_mem_open.mpr
  intro b hb
  obtain ⟨V, hv, -, hx, h⟩ := hs (row b) hb
  exact ⟨_, fun _ hy ↦ h hy, hv.preimage (isEmbedding_prodMkLeft (pure 0 : B)).continuous, hx⟩

private theorem row_embedding : IsEmbedding row := by
  have hc : IsClosedEmbedding row := by
    refine .of_continuous_injective_isClosedMap row_continuous
      (fun _ _ h ↦ congrArg (Prod.fst ∘ X.val) h) ?_
    intro S hs
    let f : B → K := fun b ↦ (b, pure 0)
    have ho := (hs.isCompact.image (show Continuous f from
      (isEmbedding_prodMkLeft (pure 0 : B)).continuous)).isClosed.isOpen_compl
    have hp : p ∉ f '' S := by
      rintro ⟨b, -, e⟩
      exact (row b).ne e
    have he : (row '' S)ᶜ = X.val ⁻¹' (f '' S)ᶜ := by
      ext x
      exact not_congr ⟨fun ⟨b, hb, he⟩ ↦ ⟨b, hb, congrArg X.val he⟩,
        fun ⟨b, hb, he⟩ ↦ ⟨b, hb, inj he⟩⟩
    exact isOpen_compl_iff.mp (he.symm ▸ trace_open ho hp)
  exact hc.isEmbedding

private theorem isolated (n : ℕ) : IsOpen ({pure n} : Set B) := by
  have he : ({pure n} : Set B) = {u | {n} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro h
      obtain ⟨m, hm, hu⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) h
      exact (mem_singleton_iff.mp hm) ▸ hu
  rw [he]
  exact ultrafilter_isOpen_basic _

private theorem insert_grid (a : ℕ × ℕ) {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    IsOpen (insert (grid a) U) := by
  obtain ⟨x, hx⟩ := hn
  rintro y (rfl | hy)
  · obtain ⟨V, hv, hp, -, h⟩ := hu x hx
    refine ⟨_, hv.union ((isolated a.1).prod (isolated a.2)), .inl hp,
      .inr ⟨rfl, rfl⟩, ?_⟩
    rintro z (hz | hz)
    · exact .inr (h hz)
    exact .inl (inj (Prod.ext hz.1 hz.2))
  · obtain ⟨V, hv, hp, hyV, hs⟩ := hu y hy
    exact ⟨V, hv, hp, hyV, hs.trans (subset_insert _ _)⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e, he⟩ := h.out (range grid) (insert (row point) (range grid)) (countable_range _)
    grid_dense ((countable_range _).insert _)
    (fun x ↦ closure_mono (subset_insert _ _) (grid_dense x))
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ : row point ∈ e '' range grid := he.symm ▸ mem_insert _ _
  let U := X.val ⁻¹' {z : K | z.2 ≠ pure 0}
  have hu : IsOpen U :=
    trace_open (isClosed_singleton.isOpen_compl.preimage continuous_snd) (principal_ne 0).symm
  have hn : (e ⁻¹' U).Nonempty :=
    ⟨e.symm (grid (0, 1)), by
      rw [mem_preimage, e.apply_symm_apply]
      exact Ultrafilter.pure_injective.ne one_ne_zero⟩
  have ho := e.isOpenMap _ (insert_grid a (hu.preimage e.continuous) hn)
  rw [image_insert_eq, ha, e.surjective.image_preimage] at ho
  have hrow : row ⁻¹' (insert (row point) U) = {point} := by
    ext b
    exact ⟨fun h ↦ row_embedding.injective (Or.resolve_right h (fun hn ↦ hn rfl)),
      fun h ↦ Or.inl (congrArg row h)⟩
  have hs := ho.preimage row_continuous
  rw [hrow] at hs
  obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hs (singleton_nonempty _)
  exact principal_ne n hn

open Spaces.RigidEnvelope

private abbrev Y := Space X

private instance : Fact (#X ≤ 2 ^ 𝔠) := by
  constructor
  refine (mk_le_of_injective inj).trans ?_
  unfold K B
  rw [mk_prod, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  exact (Cardinal.mul_eq_self (aleph0_le_continuum.trans (cantor 𝔠).le)).le

private instance : ContainsBetaNat Y :=
  ⟨Space.base ∘ row, baseEmbedding.isEmbedding.comp row_embedding⟩

private instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem bad_rigid : ¬WellFilteredSpace Y :=
  obstruction baseEmbedding.injective baseEmbedding.continuous

private theorem nonsober : ¬SoberSpace Y := fun _ ↦ bad_rigid wellFilteredSpace_of_soberSpace

private theorem small : ¬¬IsMeagre (univ : Set Y) := fun h ↦ h meagre

end


public section

/-- TBE-OP-7100. Rigid, sequentially discrete, fails well-filteredness. -/
theorem op7100 : Curated100Frontier7100 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7513. Sequentially discrete, meagre, fails well-filteredness. -/
theorem op7513 : Curated100Frontier7513 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7598. Unique sequential limits, meagre, fails well-filteredness. -/
theorem op7598 : Curated100Frontier7598 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7757. No nontrivial convergent sequence, meagre, fails well-filteredness. -/
theorem op7757 : Curated100Frontier7757 :=
  ⟨Y, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, small, bad_rigid⟩

/-- TBE-OP-7783. Rigid, unique sequential limits, fails well-filteredness. -/
theorem op7783 : Curated100Frontier7783 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7791. Rigid, totally path disconnected, fails well-filteredness. -/
theorem op7791 : Curated100Frontier7791 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8206. Rigid, T₁, fails well-filteredness. -/
theorem op8206 : Curated100Frontier8206 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8374. Rigid, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op8374 : Curated100Frontier8374 :=
  ⟨Y, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad_rigid⟩

/-- TBE-OP-8738. Contains βℕ, rigid, fails well-filteredness. -/
theorem op8738 : Curated100Frontier8738 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-9072. Sequentially discrete, weight at most the continuum, fails well-filteredness. -/
theorem op9072 : Curated100Frontier9072 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9111. Sequentially discrete, non-CDH, fails well-filteredness. -/
theorem op9111 : Curated100Frontier9111 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-9157. Separable, sequentially discrete, fails well-filteredness. -/
theorem op9157 : Curated100Frontier9157 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9281. Separable, unique sequential limits, fails well-filteredness. -/
theorem op9281 : Curated100Frontier9281 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9325. Contains βℕ, rigid, not sober. -/
theorem op9325 : Curated100Frontier9325 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, nonsober⟩

/-- TBE-OP-9919. Unique sequential limits, non-CDH, fails well-filteredness. -/
theorem op9919 : Curated100Frontier9919 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-10019. D-space, rigid, fails well-filteredness. -/
theorem op10019 : Curated100Frontier10019 :=
  ⟨Y, inferInstance, dSpace_of_t1Space, inferInstance, bad_rigid⟩

/-- TBE-OP-10035. Unique sequential limits, weight at most the continuum,
fails well-filteredness. -/
theorem op10035 : Curated100Frontier10035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10389. Weight at most the continuum, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op10389 : Curated100Frontier10389 :=
  ⟨X, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad⟩

end

end TopologyByExample.OpenProblems.Solutions.PuncturedSquare
