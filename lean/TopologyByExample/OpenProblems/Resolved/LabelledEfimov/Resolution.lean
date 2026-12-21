/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Ladders
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# Compact resolutions of the first uncountable ordinal

The ordinal resolution from the solution to TBE-OP-4523 is adapted to
finite-to-one labels on prescribed interval partitions. At a countable height
the new coordinate is free, and at each lower height its value is prescribed
by the label of the corresponding block.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace OnePoint

namespace TopologyByExample.EfimovResolution

open CompactHausdorff

noncomputable section

/-- The point at infinity belongs to no bounded initial segment. -/
public theorem top_out (a : OmegaOne) : ∞ ∉ cut a := by
  rintro ⟨b, -, hb⟩
  exact OnePoint.coe_ne_infty b hb

/-- A lower block is contained in the initial segment through its stage. -/
public theorem Scheme.subset_cut (G : Scheme) (b : OmegaOne) (n : ℕ) :
    G.block b n ⊆ cut b := by
  intro t ht
  obtain ⟨a, hab, ha⟩ := G.below ⟨t, ht⟩
  exact image_mono (Iic_subset_Iic.mpr hab.le) (ha ht)

/-- No lower block contains its stage. -/
public theorem Scheme.out (G : Scheme) (b : OmegaOne) (n : ℕ) :
    OnePoint.some b ∉ G.block b n := by
  intro h
  obtain ⟨a, hab, ha⟩ := G.below ⟨_, h⟩
  exact hab.not_ge (cut_mem.mp (ha h))

variable (G : Scheme) {X : Type} [TopologicalSpace X] (f : ℕ ↪ X)

/-- The closed set of allowed coordinate assignments. -/
@[expose] public def graph : Set (Height × (OmegaOne → X)) :=
  {p | ∀ b : OmegaOne,
    (p.1 ∉ cut b → p.2 b = f 0) ∧ (∀ n, p.1 ∈ G.block b n → p.2 b = f (label n))}

/-- The space resolving each countable ordinal by a copy of the label space. -/
public abbrev Space := ↥(graph G f)

/-- The projection to the compact ordinal. -/
@[expose] public def height (p : Space G f) : Height := p.val.1

/-- The coordinate associated with a countable ordinal. -/
@[expose] public def coord (b : OmegaOne) (p : Space G f) : X := p.val.2 b

/-- The height projection is continuous. -/
public theorem height_cont : Continuous (height G f) :=
  continuous_fst.comp continuous_subtypeVal

/-- The coordinates are continuous. -/
public theorem coord_cont (b : OmegaOne) : Continuous (coord G f b) :=
  (continuous_apply b).comp (continuous_snd.comp continuous_subtypeVal)

omit [TopologicalSpace X] in
/-- Every height is represented. -/
public theorem height_surj : Surjective (height G f) := by
  classical
  intro t
  let g := fun b : OmegaOne ↦
    if h : ∃ n, t ∈ G.block b n then f (label h.choose) else f 0
  refine ⟨⟨(t, g), ?_⟩, rfl⟩
  intro b
  change (t ∉ cut b → g b = f 0) ∧ (∀ n, t ∈ G.block b n → g b = f (label n))
  constructor
  · intro h
    apply dite_eq_right
    rintro ⟨n, hn⟩
    exact h (G.subset_cut b n hn)
  · intro n hn
    have hex : ∃ i, t ∈ G.block b i := ⟨n, hn⟩
    rw [show g b = _ from dite_eq_left hex, G.unique hex.choose_spec hn]

omit [TopologicalSpace X] in
/-- Each height has at most one free coordinate, and infinity has none. -/
public theorem same_point {p q : Space G f} (he : height G f p = height G f q)
    (hc : ∀ b, height G f p = OnePoint.some b → coord G f b p = coord G f b q) : p = q := by
  refine Subtype.ext (Prod.ext he (funext fun b ↦ ?_))
  by_cases h : height G f p ∈ cut b
  · obtain ⟨t, ht, ht'⟩ := h
    rcases lt_or_eq_of_le (show t ≤ b from ht) with hlt | rfl
    · obtain ⟨n, hi⟩ := G.cover hlt
      exact ((p.property b).2 n (show height G f p ∈ G.block b n from ht' ▸ hi)).trans
        ((q.property b).2 n (show height G f q ∈ G.block b n from (ht'.trans he) ▸ hi)).symm
    exact hc _ ht'.symm
  exact ((p.property b).1 h).trans
    ((q.property b).1 (show height G f q ∉ cut b from he ▸ h)).symm

/-- Compactness follows because all prescriptions on the coordinates hold on clopen sets. -/
public instance [CompactSpace X] [T2Space X] : CompactSpace (Space G f) := by
  apply (isCompact_iff_compactSpace (s := graph G f)).mp
  apply IsClosed.isCompact
  apply isClosed_iff_clusterPt.mpr
  intro p hp b
  have hval (U : Set Height) (ho : IsOpen U) (hm : p.1 ∈ U) (x : X)
      (hx : ∀ q : Space G f, height G f q ∈ U → coord G f b q = x) : p.2 b = x := by
    by_contra h
    have hc : Continuous (fun q : Height × (OmegaOne → X) ↦ q.2 b) :=
      (continuous_apply b).comp continuous_snd
    obtain ⟨q, ⟨hq, hne⟩, hq'⟩ := mem_closure_iff_nhds.mp
      (mem_closure_iff_clusterPt.mpr hp) _
      (inter_mem ((ho.preimage continuous_fst).mem_nhds hm)
        ((isClosed_singleton.isOpen_compl.preimage hc).mem_nhds h))
    exact hne (hx ⟨q, hq'⟩ hq)
  exact ⟨fun h ↦ hval _ (cut_clopen b).isClosed.isOpen_compl h _ fun q ↦ (q.property b).1,
    fun n h ↦ hval _ (G.clopen b n).isOpen h _ fun q ↦ (q.property b).2 n⟩

/-- Countable tightness would transfer to the compact ordinal. -/
public theorem not_countablyTight [CompactSpace X] [T2Space X] :
    ¬ CountablyTightSpace (Space G f) := fun _ ↦
  TailCleanupMainClosures.not_countablyTightSpace_onePoint_omegaOne
    (countablyTightSpace_of_continuous_surjective_compact_t2 (height_cont G f) (height_surj G f))

/-- The clopen part of the space at heights at most `b`. -/
@[expose] public def initial (b : OmegaOne) : Set (Space G f) := height G f ⁻¹' cut b

/-- The clopen part of the space on one of the blocks below `b`. -/
@[expose] public def band (b : OmegaOne) (n : ℕ) : Set (Space G f) :=
  height G f ⁻¹' G.block b n

/-- The fibre over `b`. -/
@[expose] public def fibre (b : OmegaOne) : Set (Space G f) :=
  height G f ⁻¹' {OnePoint.some b}

/-- Each bounded initial segment is clopen. -/
public theorem initial_clopen (b : OmegaOne) : IsClopen (initial G f b) :=
  (cut_clopen b).preimage (height_cont G f)

/-- Each band is clopen. -/
public theorem band_clopen (b : OmegaOne) (n : ℕ) : IsClopen (band G f b n) :=
  (G.clopen b n).preimage (height_cont G f)

omit [TopologicalSpace X] in
/-- Initial segments decompose into the top fibre and the earlier bands. -/
public theorem initial_eq (b : OmegaOne) :
    initial G f b = fibre G f b ∪ ⋃ n, band G f b n := by
  ext p
  constructor
  · rintro ⟨a, ha, he⟩
    rcases lt_or_eq_of_le (show a ≤ b from ha) with hlt | rfl
    · obtain ⟨n, hn⟩ := G.cover hlt
      exact Or.inr (mem_iUnion.mpr ⟨n, show height G f p ∈ G.block b n from he ▸ hn⟩)
    exact Or.inl he.symm
  · rintro (h | h)
    · change height G f p = OnePoint.some b at h
      exact show height G f p ∈ cut b from h.symm ▸ cut_mem.mpr le_rfl
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact G.subset_cut b n hn

private theorem eventually_top {g : ℕ → Height} (hg : Tendsto g atTop (𝓝 ∞)) :
    ∀ᶠ n in atTop, g n = ∞ := by
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range g).preimage OnePoint.coe_injective)
  filter_upwards [hg.eventually ((cut_clopen a).isClosed.isOpen_compl.mem_nhds (top_out a))]
    with n hn
  cases he : g n with
  | none => rfl
  | some t =>
    exact (hn (he.symm ▸ cut_mem.mpr (ha ⟨n, he⟩))).elim

private theorem eventually_height {g : ℕ → Space G f} {p : Space G f} (b : OmegaOne)
    (hp : height G f p = OnePoint.some b) (hg : Tendsto g atTop (𝓝 p))
    (hs : ∀ᶠ n in atTop, coord G f b (g n) = coord G f b p) :
    ∀ᶠ n in atTop, height G f (g n) = OnePoint.some b := by
  have hin : p ∈ initial G f b := show height G f p ∈ cut b from hp.symm ▸ cut_mem.mpr le_rfl
  have hfin : {n | f (label n) = coord G f b p}.Finite := by
    by_cases h : ∃ i, f i = coord G f b p
    · obtain ⟨i, hi⟩ := h
      refine (finite_Iio ((i+1)^2)).subset fun n hn ↦ ?_
      exact (f.injective ((show f (label n) = _ from hn).trans hi.symm)) ▸ label_bound n
    exact finite_empty.subset fun n hn ↦ (h ⟨label n, hn⟩).elim
  have ho := (hfin.isClosed_biUnion fun n _ ↦ (band_clopen G f b n).isClosed).isOpen_compl
  have hp' : p ∈ (⋃ n ∈ {n | f (label n) = coord G f b p}, band G f b n)ᶜ := by
    intro h
    obtain ⟨n, -, hn⟩ := mem_iUnion₂.mp h
    exact G.out b n (hp ▸ (show height G f p ∈ G.block b n from hn))
  filter_upwards [hg.eventually ((initial_clopen G f b).isOpen.mem_nhds hin),
    hg.eventually (ho.mem_nhds hp'), hs] with n hn ho' he
  change g n ∈ initial G f b at hn
  rw [initial_eq] at hn
  rcases hn with h | h
  · exact h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact (ho' (mem_iUnion₂.mpr ⟨i, ((g n).property b |>.2 i hi).symm.trans he, hi⟩)).elim

/-- The resolution introduces no nontrivial countably indexed convergent sequence. -/
public theorem no_seq [T1Space X] (hx : ¬ HasNontrivialConvergentSequence X) :
    ¬ HasNontrivialConvergentSequence (Space G f) := by
  have := not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hx
  have : SequentiallyDiscreteSpace (Space G f) := by
    rw [sequentiallyDiscreteSpace_iff]
    intro g p hg
    have hs (b : OmegaOne) : ∀ᶠ n in atTop, coord G f b (g n) = coord G f b p :=
      SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
        (((coord_cont G f b).tendsto p).comp hg)
    cases he : height G f p with
    | none =>
      have ht := ((height_cont G f).tendsto p).comp hg
      rw [he] at ht
      filter_upwards [eventually_top ht] with n hn
      exact same_point G f (hn.trans he.symm)
        (fun b hb ↦ (OnePoint.coe_ne_infty b (hb.symm.trans hn)).elim)
    | some b =>
      filter_upwards [eventually_height G f b he hg (hs b), hs b] with n hn heq
      refine same_point G f (hn.trans he.symm) fun a ha ↦ ?_
      rw [OnePoint.coe_injective (ha.symm.trans hn)]
      exact heq
  exact sequentiallyDiscrete_not_hasNontrivialConvergentSequence

end

end TopologyByExample.EfimovResolution
