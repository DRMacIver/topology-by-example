/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.TailCleanupMainClosures
import TopologyByExample.Theorems.TinyBundle023

/-!
# Resolving the countable ordinals by an Efimov compactum

Over each countable ordinal put one copy of a given compactum. The earlier
heights are partitioned into clopen blocks, each bounded below this ordinal.
Each block carries a distinct prescribed value of the corresponding coordinate.
This prevents a sequence from converging to a strictly higher fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Resolved.EfimovOrdinalResolution

open CompactHausdorff

noncomputable section

private abbrev H := OnePoint OmegaOne

private def cut (a : OmegaOne) : Set H := OnePoint.some '' Iic a

private theorem cut_clopen (a : OmegaOne) : IsClopen (cut a) :=
  ⟨((OmegaOne.isCompact_Iic a).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic a)⟩

private theorem cut_mem {a b : OmegaOne} : OnePoint.some b ∈ cut a ↔ b ≤ a :=
  OnePoint.coe_injective.mem_set_image

private theorem top_out (a : OmegaOne) : ∞ ∉ cut a := by
  rintro ⟨b, -, hb⟩
  exact OnePoint.coe_ne_infty b hb

private def code (b : OmegaOne) : Iio b ↪ ℕ :=
  letI := (OmegaOne.countable_Iio b).to_subtype
  let h := Countable.exists_injective_nat (Iio b)
  ⟨h.choose, h.choose_spec⟩

private def block {b : OmegaOne} (a : Iio b) : Set H :=
  cut a.val \ ⋃ i ∈ (code b) ⁻¹' Iio (code b a), cut i.val

private theorem block_open {b : OmegaOne} (a : Iio b) : IsOpen (block a) :=
  (cut_clopen _).isOpen.sdiff
    (((finite_Iio _).preimage (code b).injective.injOn).isClosed_biUnion
      fun i _ ↦ (cut_clopen i.val).isClosed)

private theorem block_aux {b : OmegaOne} {a : Iio b} {t : H} (ha : t ∈ block a)
    {i : Iio b} (hi : t ∈ cut i.val) : code b a ≤ code b i :=
  le_of_not_gt fun h ↦ ha.2 (mem_iUnion₂.mpr ⟨i, h, hi⟩)

private theorem block_unique {b : OmegaOne} {a i : Iio b} {t : H}
    (ha : t ∈ block a) (hi : t ∈ block i) : a = i :=
  (code b).injective (le_antisymm (block_aux ha hi.1) (block_aux hi ha.1))

private theorem block_exists {b t : OmegaOne} (ht : t < b) :
    ∃ a : Iio b, OnePoint.some t ∈ block a := by
  let S := {a : Iio b | t ≤ a.val}
  have hS : S.Nonempty := ⟨⟨t, ht⟩, le_refl t⟩
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min (code b '' S)
    (hS.image _)
  obtain ⟨i, hi, rfl⟩ := ha
  refine ⟨i, cut_mem.mpr hi, fun h ↦ ?_⟩
  obtain ⟨j, hj, htj⟩ := mem_iUnion₂.mp h
  exact hmin _ ⟨j, cut_mem.mp htj, rfl⟩ hj

variable {X : Type} [TopologicalSpace X] (f : ℕ ↪ X)

private def space : Set (H × (OmegaOne → X)) :=
  {p | ∀ b : OmegaOne, (p.1 ∉ cut b → p.2 b = f 0) ∧
    (∀ a : Iio b, p.1 ∈ block a → p.2 b = f (code b a))}

private theorem closed_space [T2Space X] : IsClosed (space f) := by
  apply isClosed_iff_clusterPt.mpr
  intro p hp b
  have hval (U : Set H) (ho : IsOpen U) (hm : p.1 ∈ U) (x : X)
      (hx : ∀ q ∈ space f, q.1 ∈ U → q.2 b = x) : p.2 b = x := by
    by_contra h
    have hc : Continuous (fun q : H × (OmegaOne → X) ↦ q.2 b) :=
      (continuous_apply b).comp continuous_snd
    obtain ⟨q, ⟨hq, hne⟩, hq'⟩ := mem_closure_iff_nhds.mp
      (mem_closure_iff_clusterPt.mpr hp) _
      (inter_mem ((ho.preimage continuous_fst).mem_nhds hm)
        ((isClosed_singleton.isOpen_compl.preimage hc).mem_nhds h))
    exact hne (hx q hq' hq)
  exact ⟨fun h ↦ hval _ (cut_clopen b).isClosed.isOpen_compl h _ fun _ hq ↦ (hq b).1,
    fun a h ↦ hval _ (block_open a) h _ fun _ hq ↦ (hq b).2 a⟩

private def height (p : space f) : H := p.val.1

private def coord (b : OmegaOne) (p : space f) : X := p.val.2 b

private theorem height_cont : Continuous (height f) :=
  continuous_fst.comp continuous_subtypeVal

private theorem coord_cont (b : OmegaOne) : Continuous (coord f b) :=
  (continuous_apply b).comp (continuous_snd.comp continuous_subtypeVal)

omit [TopologicalSpace X] in
private theorem height_surj : Surjective (height f) := by
  classical
  intro t
  let g := fun b : OmegaOne ↦
    if h : ∃ a : Iio b, t ∈ block a then f (code b h.choose) else f 0
  refine ⟨⟨(t, g), ?_⟩, rfl⟩
  intro b
  change (t ∉ cut b → g b = f 0) ∧ (∀ a : Iio b, t ∈ block a → g b = f (code b a))
  constructor
  · intro h
    apply dite_eq_right
    rintro ⟨a, ha⟩
    exact h (image_mono (Iic_subset_Iic.mpr a.property.le) ha.1)
  · intro a ha
    have hex : ∃ i : Iio b, t ∈ block i := ⟨a, ha⟩
    rw [show g b = _ from dite_eq_left hex, block_unique hex.choose_spec ha]

omit [TopologicalSpace X] in
private theorem same_point {p q : space f} (he : height f p = height f q)
    (hc : ∀ b, height f p = OnePoint.some b → coord f b p = coord f b q) : p = q := by
  refine Subtype.ext (Prod.ext he (funext fun b ↦ ?_))
  by_cases h : height f p ∈ cut b
  · obtain ⟨t, ht, ht'⟩ := h
    rcases lt_or_eq_of_le (show t ≤ b from ht) with hlt | rfl
    · obtain ⟨i, hi⟩ := block_exists hlt
      exact ((p.property b).2 i (show height f p ∈ block i from ht' ▸ hi)).trans
        ((q.property b).2 i (show height f q ∈ block i from (ht'.trans he) ▸ hi)).symm
    · exact hc _ ht'.symm
  exact ((p.property b).1 h).trans ((q.property b).1 (show height f q ∉ cut b from he ▸ h)).symm

private theorem eventually_top {g : ℕ → H} (hg : Tendsto g atTop (𝓝 ∞)) :
    ∀ᶠ n in atTop, g n = ∞ := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range g).preimage OnePoint.coe_injective)
  filter_upwards [hg.eventually ((cut_clopen a).isClosed.isOpen_compl.mem_nhds (top_out a))]
    with n hn
  cases he : g n with
  | none => rfl
  | some t =>
    exact (hn (he.symm ▸ cut_mem.mpr (ha ⟨n, he⟩))).elim

private theorem eventually_height {g : ℕ → space f} {p : space f} (b : OmegaOne)
    (hp : height f p = OnePoint.some b) (hg : Tendsto g atTop (𝓝 p))
    (hs : ∀ᶠ n in atTop, coord f b (g n) = coord f b p) :
    ∀ᶠ n in atTop, height f (g n) = OnePoint.some b := by
  have ht := ((height_cont f).tendsto p).comp hg
  rw [hp] at ht
  have hin : ∀ᶠ n in atTop, height f (g n) ∈ cut b :=
    ht.eventually ((cut_clopen b).isOpen.mem_nhds (cut_mem.mpr le_rfl))
  have avoid : ∀ᶠ n in atTop, ∀ a : Iio b, f (code b a) = coord f b p →
      height f (g n) ∉ cut a.val := by
    by_cases h : ∃ a : Iio b, f (code b a) = coord f b p
    · obtain ⟨a, ha⟩ := h
      have hout : OnePoint.some b ∉ cut a.val := fun h ↦ a.property.not_ge (cut_mem.mp h)
      filter_upwards [ht.eventually ((cut_clopen a.val).isClosed.isOpen_compl.mem_nhds hout)]
        with n hn
      intro i hi
      rw [(code b).injective (f.injective (hi.trans ha.symm))]
      exact hn
    exact Eventually.of_forall fun _ a ha ↦ (h ⟨a, ha⟩).elim
  filter_upwards [hin, hs, avoid] with n hn hs' ha
  obtain ⟨t, htb, he⟩ := hn
  rcases lt_or_eq_of_le (show t ≤ b from htb) with hlt | rfl
  · obtain ⟨a, h⟩ := block_exists hlt
    have hm : height f (g n) ∈ block a := he ▸ h
    exact (ha a (((g n).property b).2 a hm |>.symm.trans hs') hm.1).elim
  exact he.symm

private theorem no_seq [SequentiallyDiscreteSpace X] :
    ¬ HasNontrivialConvergentSequence (space f) := by
  have : SequentiallyDiscreteSpace (space f) := by
    rw [sequentiallyDiscreteSpace_iff]
    intro g p hg
    have hs (b : OmegaOne) : ∀ᶠ n in atTop, coord f b (g n) = coord f b p :=
      SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (((coord_cont f b).tendsto p).comp hg)
    cases he : height f p with
    | none =>
      have ht := ((height_cont f).tendsto p).comp hg
      rw [he] at ht
      filter_upwards [eventually_top ht] with n hn
      exact same_point f (hn.trans he.symm)
        (fun b hb ↦ (OnePoint.coe_ne_infty b (hb.symm.trans hn)).elim)
    | some b =>
      filter_upwards [eventually_height f b he hg (hs b), hs b] with n hn heq
      refine same_point f (hn.trans he.symm) fun a ha ↦ ?_
      rw [OnePoint.coe_injective (ha.symm.trans hn)]
      exact heq
  exact sequentiallyDiscrete_not_hasNontrivialConvergentSequence

private theorem infinite_fibre (k : Ultrafilter ℕ → H) (hk : Continuous k)
    (hinj : ∀ u v, k u = ∞ → k v = ∞ → u = v) :
    ∃ a : OmegaOne, (k ⁻¹' {OnePoint.some a}).Infinite := by
  have hns := StoneCechNaturals.not_scatteredSpace
  rw [scatteredSpace_iff] at hns
  push Not at hns
  obtain ⟨S, hS, hn⟩ := hns
  let A : Set OmegaOne := {a | ∃ u ∈ S, k u = OnePoint.some a}
  have hA : A.Nonempty := by
    by_contra he
    have ht (u) (hu : u ∈ S) : k u = ∞ := by
      cases heq : k u with
      | none => rfl
      | some a => exact (he ⟨a, u, hu, heq⟩).elim
    obtain ⟨u, hu⟩ := hn
    obtain ⟨v, ⟨-, hv⟩, hne⟩ := preperfect_iff_nhds.mp hS u hu univ univ_mem
    exact hne (hinj _ _ (ht _ hv) (ht _ hu))
  obtain ⟨a, ⟨u, hu, hua⟩, hmin⟩ := wellFounded_lt.has_min A hA
  refine ⟨a, fun hfin ↦ ?_⟩
  have hcut : k u ∈ cut a := hua.symm ▸ cut_mem.mpr le_rfl
  have hnb := ((cut_clopen a).isOpen.preimage hk).mem_nhds (x := u) hcut
  have hout := (hfin.sdiff (t := {u})).isClosed.isOpen_compl.mem_nhds
    (x := u) (fun h ↦ h.2 rfl)
  obtain ⟨v, ⟨⟨hv, hv'⟩, hvS⟩, hne⟩ := preperfect_iff_nhds.mp hS u hu _
    (inter_mem hnb hout)
  obtain ⟨b, hb, he⟩ := hv
  have hba : b = a := le_antisymm hb (le_of_not_gt (hmin b ⟨v, hvS, he.symm⟩))
  exact hv' ⟨he.symm.trans (congrArg OnePoint.some hba), hne⟩

private theorem no_beta [T2Space X] (hx : ¬ ContainsBetaNat X) :
    ¬ ContainsBetaNat (space f) := by
  rintro ⟨e, he⟩
  let k := height f ∘ e
  have hk : Continuous k := (height_cont f).comp he.continuous
  obtain ⟨a, hi⟩ := infinite_fibre k hk (by
    intro u v hu hv
    exact he.injective (same_point f (hu.trans hv.symm)
      fun b hb ↦ (OnePoint.coe_ne_infty b (hb.symm.trans hu)).elim))
  obtain ⟨g, hg⟩ := StoneCechNaturals.exists_closedEmbedding_of_infinite_isClosed hi
    (isClosed_singleton.preimage hk)
  let j := e ∘ Subtype.val ∘ g
  have hj : IsEmbedding j := he.comp (IsEmbedding.subtypeVal.comp hg.isEmbedding)
  have hm (u) : height f (j u) = OnePoint.some a := (g u).property
  apply hx
  refine ⟨⟨coord f a ∘ j, (((coord_cont f a).comp hj.continuous).isClosedEmbedding
    (fun u v h ↦ hj.injective (same_point f ((hm u).trans (hm v).symm) ?_))).isEmbedding⟩⟩
  intro b hb
  rw [OnePoint.coe_injective (hb.symm.trans (hm u))]
  exact h

/-- TBE-OP-4523 is equivalent to a negative answer to TBE-OP-0001. -/
public theorem op4523_iff_not_op0001 :
    FrontierMined.ChFrontier03NotCountTightAndNotConvSeqAndNotBetaNat ↔
      ¬ SetTheoreticFlagship.EfimovProblem := by
  constructor
  · rintro ⟨Y, t, hK, hT, ht, hs, hb⟩ h
    have hi : Infinite Y := by
      by_contra! hfin
      exact ht ⟨fun s _ hx ↦ ⟨s, subset_rfl, s.toFinite.countable, hx⟩⟩
    exact (h Y hi hK hT).elim hs hb
  · intro h
    simp only [SetTheoreticFlagship.EfimovProblem, not_forall, not_or] at h
    obtain ⟨Y, t, hi, hK, hT, hs, hb⟩ := h
    let g := Infinite.natEmbedding Y
    have : CompactSpace (space g) := isCompact_iff_compactSpace.mp (closed_space g).isCompact
    have := not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hs
    exact ⟨space g, inferInstance, inferInstance, inferInstance,
      fun _ ↦ TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne
        (countablyTightSpace_of_continuous_surjective_compact_t2 (height_cont g) (height_surj g)),
      no_seq g, no_beta g hb⟩

end

end TopologyByExample.OpenProblems.Resolved.EfimovOrdinalResolution
