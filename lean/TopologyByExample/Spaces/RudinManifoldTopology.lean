/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinManifoldCharts
public import TopologyByExample.Theorems.SeparatedRealSubsets
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalOrder

/-!
# The topology of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel

/-- Two disjoint squares. A lower point has negative ordinate in the planar
description and is recorded here with its absolute ordinate. -/
@[ext]
structure Space where
  /-- True on the lower square. -/
  below : Bool
  /-- Coordinates in the square. -/
  pos : D

/-- Inclusion of either square. -/
def incl (b : Bool) (d : D) : Space := ⟨b, d⟩

/-- Collapse the lower square onto the horizontal axis. -/
def flat (z : Space) := place z.below z.pos

/-- Parametrisation associated to a family of fibres. -/
def run (p : Panel) (d : D) : Space := incl (p d.1).1 (d.1, (p d.1).2 d.2)

/-- The upper chart or a chart centred at a lower abscissa. -/
def sheet : Option I → Panel
  | none => fun _ ↦ (false, id)
  | some a => (chart a).p

/-- Every chart has a regular parametrisation. -/
theorem sheet_good (i : Option I) : Good (sheet i) := by
  cases i with
  | some a => exact (chart a).good
  | none =>
    refine ⟨fun _ ↦ strictMono_id, ?_, ?_, ?_⟩
    · simp [supp, sheet]
    · exact continuous_subtypeVal.comp continuous_snd
    · simp [supp, sheet]

/-- Any chart meeting a lower fibre inherits its central parametrisation. -/
theorem sheet_inherits {i : Option I} {x : I} (h : x ∈ supp (sheet i)) :
    Inherits (sheet i) (chart x).p x := by
  cases i with
  | some a => exact inherits a x h
  | none => simp [supp, sheet] at h

/-- Distinct chart parameters give distinct points. -/
theorem run_inj {p : Panel} (hp : Good p) : Function.Injective (run p) := by
  rintro ⟨x, y⟩ ⟨z, w⟩ h
  have he : x = z := congrArg (fun u ↦ u.pos.1) h
  subst z
  exact Prod.ext rfl ((hp.mono _).injective (congrArg (fun u ↦ u.pos.2) h))

/-- The centred chart covers its whole lower fibre. -/
theorem run_anchor (a y : I) : run (sheet (some a)) (a, y) = incl true (a, y) := by
  simp [run, sheet, (chart a).anchor]

/-- The charts cover the two squares. -/
theorem run_cover (z : Space) : ∃ i d, run (sheet i) d = z := by
  rcases z with ⟨_ | _, x, y⟩
  · exact ⟨none, (x, y), rfl⟩
  · exact ⟨some x, (x, y), run_anchor _ _⟩

instance : Nontrivial Space :=
  ⟨incl false (mid, mid), incl true (mid, mid), fun h ↦ Bool.false_ne_true
    (congrArg Space.below h)⟩

instance : TopologicalSpace Space :=
  ⨆ i, TopologicalSpace.coinduced (run (sheet i)) inferInstance


/-- Continuity of each chart follows from the final topology. -/
theorem continuous_run (i : Option I) : Continuous (run (sheet i)) :=
  continuous_iSup_rng (i := i) continuous_coinduced_rng

/-- The collapsed coordinates are continuous. -/
theorem continuous_flat : Continuous flat := by
  apply continuous_iSup_dom.mpr
  intro i
  exact continuous_coinduced_dom.mpr (continuous_fst.prodMk (sheet_good i).cont)

private theorem vertical_ivt {l u : I} (hl : l ≤ u) {f : I → ℝ} (hf : Continuous f)
    {z : ℝ} (hz : z ∈ Icc (f l) (f u)) : ∃ t ∈ Icc l u, f t = z := by
  let g : Icc l.val u.val → I := fun t ↦ ⟨t, l.property.1.trans_le t.property.1,
    t.property.2.trans_lt u.property.2⟩
  have hg : Continuous g := continuous_subtypeVal.subtype_mk _
  have h : PreconnectedSpace (Icc l.val u.val) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  let a : Icc l.val u.val := ⟨_, le_rfl, hl⟩
  let b : Icc l.val u.val := ⟨_, hl, le_rfl⟩
  obtain ⟨t, -, ht⟩ := isPreconnected_univ.intermediate_value
    (mem_univ a) (mem_univ b) (hf.comp hg).continuousOn hz
  exact ⟨g t, t.property, ht⟩

private theorem upper_overlap {p q : Panel} (hp : Good p) (hq : Good q)
    {x y z : I} (hb : (p x).1 = false) (he : run p (x, y) = run q (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run q ⁻¹' (run p '' s) ∈ 𝓝 (x, z) := by
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp hs
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV
  obtain ⟨v, hlv, hv⟩ := exists_between hl
  obtain ⟨w, hw, hwu⟩ := exists_between hu
  have hlvl : level p x y = level q x z := congrArg (fun a ↦ (flat a).2) he
  have hm : StrictMono (level p x) := by
    intro a b h
    simp only [level, hb, Bool.false_eq_true, ↓reduceIte]
    exact hp.mono _ h
  have hc (t : I) : Continuous (fun d : D ↦ level p d.1 t) :=
    hp.cont.comp (continuous_fst.prodMk continuous_const)
  have h₁ := (hc v).continuousAt.eventually_lt (hq.cont.continuousAt (x := (x, z)))
    ((hm hv).trans_eq hlvl)
  have h₂ := (hq.cont.continuousAt (x := (x, z))).eventually_lt (hc w).continuousAt
    (hlvl.symm.trans_lt (hm hw))
  filter_upwards [(continuous_fst.tendsto (x, z)) hU, h₁, h₂] with d hd hv' hw'
  have h₃ : 0 < level q d.1 d.2 := (level_nonneg _ _ _).trans_lt hv'
  have h₄ : (p d.1).1 = false := by
    by_contra! hn
    simp [level, Bool.eq_true_of_not_eq_false hn] at hw'
    exact h₃.not_ge hw'.le
  have h₅ : (q d.1).1 = false := by
    by_contra! hn
    simp [level, Bool.eq_true_of_not_eq_false hn] at h₃
  have ht : Continuous (level p d.1) := hp.cont.comp (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht', he'⟩ := vertical_ivt (hv.trans hw).le ht ⟨le_of_lt hv', le_of_lt hw'⟩
  refine ⟨(d.1, t), hs' ⟨hd, hsub ⟨hlv.trans_le ht'.1, ht'.2.trans_lt hwu⟩⟩, ?_⟩
  change level p d.1 t = level q d.1 d.2 at he'
  simp [level, h₄, h₅] at he'
  simp [run, h₄, h₅, Subtype.ext he']

private theorem lower_overlap {i j : Option I} {x y z : I} (hb : (sheet i x).1 = true)
    (he : run (sheet i) (x, y) = run (sheet j) (x, z))
    {s : Set D} (hs : s ∈ 𝓝 (x, y)) : run (sheet j) ⁻¹' (run (sheet i) '' s) ∈ 𝓝 (x, z) := by
  have hb' : (sheet j x).1 = true := (congrArg Space.below he).symm.trans hb
  obtain ⟨e, he'⟩ := sheet_inherits (i := i) (x := x) hb
  obtain ⟨f, hf'⟩ := sheet_inherits (i := j) (x := x) hb'
  have heq : (sheet i x).2 y = (sheet j x).2 z := congrArg (fun a ↦ a.pos.2) he
  simp only [he'.eq_of_nhds, hf'.eq_of_nhds, reparam, (chart x).anchor,
    Function.comp_apply, id_eq] at heq
  let g : D → D := fun d ↦ (d.1, e.symm (f d.2))
  have hg : Continuous g := continuous_fst.prodMk
    (e.symm.continuous.comp (f.continuous.comp continuous_snd))
  have hg' : g (x, z) = (x, y) := by simp [g, ← heq]
  have ht : Tendsto g (𝓝 (x, z)) (𝓝 (x, y)) := hg' ▸ hg.tendsto _
  filter_upwards [ht hs, (continuous_fst.tendsto (x, z)).eventually he',
    (continuous_fst.tendsto (x, z)).eventually hf'] with d hd h₁ h₂
  refine ⟨g d, hd, ?_⟩
  simp [g, run, h₁, h₂, reparam]

/-- The overlap conditions make each chart an open map. -/
theorem open_run (i : Option I) : IsOpenMap (run (sheet i)) := by
  intro s hs
  apply isOpen_iSup_iff.mpr
  intro j
  apply isOpen_coinduced.mpr
  rw [isOpen_iff_mem_nhds]
  rintro ⟨x, z⟩ ⟨⟨u, y⟩, hy, he⟩
  have h : u = x := congrArg (fun t ↦ t.pos.1) he
  subst u
  cases hb : (sheet i x).1 with
  | false => exact upper_overlap (sheet_good i) (sheet_good j) hb he (hs.mem_nhds hy)
  | true => exact lower_overlap hb he (hs.mem_nhds hy)

/-- Each parametrisation identifies a square with an open subspace. -/
theorem embedding_run (i : Option I) : IsOpenEmbedding (run (sheet i)) :=
  .of_continuous_injective_isOpenMap (continuous_run i) (run_inj (sheet_good i)) (open_run i)


instance : T2Space Space where
  t2 := by
    intro x y hxy
    by_cases h : flat x = flat y
    · have hfst : x.pos.1 = y.pos.1 := congrArg (fun d : I × ℝ ↦ d.1) h
      have hsnd : (flat x).2 = (flat y).2 := congrArg Prod.snd h
      rcases x with ⟨_ | _, a, b⟩ <;> rcases y with ⟨_ | _, c, d⟩ <;>
        change a = c at hfst <;> subst c <;> simp only [flat, place, Bool.false_eq_true,
          ↓reduceIte] at hsnd
      · exact (hxy (by rw [show b = d from Subtype.ext hsnd])).elim
      · exact (b.property.1.ne hsnd.symm).elim
      · exact (d.property.1.ne hsnd).elim
      · have hn : (a, b) ≠ (a, d) := fun h ↦ hxy (congrArg (incl true) h)
        obtain ⟨U, V, hu, hv, hb, hd, hdis⟩ := t2_separation hn
        have ho := open_run (some a)
        exact ⟨_, _, ho _ hu, ho _ hv, ⟨_, hb, run_anchor _ _⟩,
          ⟨_, hd, run_anchor _ _⟩, disjoint_image_of_injective (run_inj (sheet_good _)) hdis⟩
    · obtain ⟨U, V, hu, hv, hx, hy, hdis⟩ := t2_separation h
      exact ⟨_, _, hu.preimage continuous_flat, hv.preimage continuous_flat,
        hx, hy, hdis.preimage flat⟩

instance : WeaklyLocallyCompactSpace Space where
  exists_compact_mem_nhds z := by
    have : LocallyCompactSpace I := isOpen_Ioo.locallyCompactSpace
    obtain ⟨i, d, rfl⟩ := run_cover z
    obtain ⟨K, hk, hd⟩ := exists_compact_mem_nhds d
    exact ⟨_, hk.image (continuous_run i), (open_run i).image_mem_nhds hd⟩

/-- A square chart has the whole plane as its model. -/
def plane : D ≃ₜ ℝ × ℝ :=
  (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).prodCongr
    (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one)

/-- Every point has an open chart of dimension two. -/
theorem locally_euclidean : LocalModels.Fixed false Space := by
  refine ⟨2, fun z ↦ ?_⟩
  obtain ⟨i, d, rfl⟩ := run_cover z
  exact (((LocalModels.self d).change plane).change
    _root_.Homeomorph.finTwoArrow.symm).push (embedding_run i)

/-- The upper plane rules out local orderability. -/
theorem not_locally_orderable : ¬LocallyOrderableSpace Space :=
  LocallyOrderableSpace.not_of_plane ((continuous_run none).comp plane.symm.continuous)
    ((run_inj (sheet_good none)).comp plane.symm.injective)

/-- Upper fibres are dense since each chart meets only countably many lower fibres. -/
theorem dense_upper : DenseRange (incl false) := by
  intro z
  obtain ⟨i, ⟨a, b⟩, rfl⟩ := run_cover z
  rw [mem_closure_iff]
  intro s hs h
  obtain ⟨U, hU, V, hV, hs'⟩ := mem_nhds_prod_iff.mp
    ((hs.preimage (continuous_run i)).mem_nhds h)
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨x, hx, he⟩ := (sheet_good i).gap (hl.trans hu)
  refine ⟨run (sheet i) (x, b), hs' ⟨hsub hx, mem_of_mem_nhds hV⟩,
    (x, (sheet i x).2 b), ?_⟩
  simp [run, he]

/-- A countable dense subset of the ordinary square suffices. -/
theorem separable : SeparableSpace Space := dense_upper.separableSpace (continuous_run none)

/-- The chart cover has no countable subcover. -/
theorem not_lindelof : ¬LindelofSpace Space := by
  intro h
  obtain ⟨J, hJ, hcover⟩ := isLindelof_univ.elim_countable_subcover
    (fun i ↦ range (run (sheet i))) (fun i ↦ (embedding_run i).isOpen_range)
    (fun x _ ↦ by obtain ⟨i, d, rfl⟩ := run_cover x; exact mem_iUnion.mpr ⟨i, d, rfl⟩)
  have hc : (univ : Set I).Countable := by
    refine (hJ.biUnion (fun i _ ↦ (sheet_good i).small)).mono ?_
    intro x _
    obtain ⟨i, hi, d, he⟩ := mem_iUnion₂.mp (hcover (mem_univ (incl true (x, mid))))
    have h₁ : d.1 = x := congrArg (fun t ↦ t.pos.1) he
    exact mem_iUnion₂.mpr ⟨i, hi, h₁ ▸ (show d.1 ∈ supp (sheet i) from
      congrArg Space.below he)⟩
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
    Cardinal.mk_Ioo_real zero_lt_one] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Metrizability would give a countable base and hence a countable subcover. -/
theorem not_metrizable : ¬MetrizableSpace Space := by
  intro h
  have := separable
  let := pseudoMetrizableSpaceUniformity Space
  have := pseudoMetrizableSpaceUniformity_countably_generated Space
  have := UniformSpace.secondCountable_of_separable Space
  exact not_lindelof inferInstance

end TopologyByExample.RudinManifold
