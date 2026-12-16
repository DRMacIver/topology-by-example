/-
Copyright (c) 2026 Lucas Alves de Almeida, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Alves de Almeida, David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Floor.Semifield
public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Data.Set.Card
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Order.ProjIcc
public import Mathlib.Topology.Path
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.Semicontinuity.Basic
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.DoubleMidset`

Consolidated from 15 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DoubleMidset/Classical/ArcMinimal.lean
section _Consolidated_001

/-!
# The arc theorem, part 1: a minimal set of parameters

For a continuous `g : ℝ → X` into a Hausdorff space, call a closed set `K ⊆ [0,1]` containing `0`
and `1` *admissible* if `g` takes equal values at the two end points of every gap of `K`
(`Adm`). Zorn's lemma gives a minimal admissible set (`exists_minimal_adm`); for it, any two
points of `K` with equal `g`-values bound a gap (`Minimal.gap_of_eq`).

This is the first half of the classical proof that two distinct points joined by a path in a
Hausdorff space are joined by an arc (EXT-ARC in `docs/MATHLIB_GAPS.md`).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/ArcMinimal.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; `haveI`/`letI`
replaced by `have`/`let`; unused section variables omitted via `omit ... in`; long lines wrapped
to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DoubleMidset.Arc

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- An admissible set of parameters for `g`. -/
def Adm (g : ℝ → X) (K : Set ℝ) : Prop :=
  IsClosed K ∧ K ⊆ Icc 0 1 ∧ (0 : ℝ) ∈ K ∧ (1 : ℝ) ∈ K ∧
    ∀ a ∈ K, ∀ b ∈ K, a < b → Ioo a b ∩ K = ∅ → g a = g b

omit [TopologicalSpace X] in
theorem adm_Icc (g : ℝ → X) : Adm g (Icc 0 1) := by
  refine ⟨isClosed_Icc, subset_rfl, ⟨le_rfl, zero_le_one⟩, ⟨zero_le_one, le_rfl⟩, ?_⟩
  intro a ha b hb hab h
  have hm : (a + b) / 2 ∈ Ioo a b ∩ Icc (0 : ℝ) 1 :=
    ⟨⟨by linarith, by linarith⟩, by linarith [ha.1], by linarith [hb.2]⟩
  rw [h] at hm
  exact absurd hm (Set.notMem_empty _)

/-- The intersection of a chain of admissible sets is admissible. -/
theorem adm_sInter [T2Space X] {g : ℝ → X} (hg : Continuous g) {c : Set (Set ℝ)}
    (hc : c ⊆ {K | Adm g K}) (hch : IsChain (· ⊆ ·) c) : Adm g (Icc 0 1 ∩ ⋂₀ c) := by
  set L := Icc (0 : ℝ) 1 ∩ ⋂₀ c
  have hLK : ∀ K ∈ c, L ⊆ K := fun K hK => fun x hx => hx.2 K hK
  refine ⟨isClosed_Icc.inter (isClosed_sInter fun K hK => (hc hK).1),
    inter_subset_left, ⟨⟨le_rfl, zero_le_one⟩, fun K hK => (hc hK).2.2.1⟩,
    ⟨⟨zero_le_one, le_rfl⟩, fun K hK => (hc hK).2.2.2.1⟩, ?_⟩
  intro a ha b hb hab hgap
  have hcne : c.Nonempty := by
    by_contra hce
    rw [not_nonempty_iff_eq_empty] at hce
    have hm : (a + b) / 2 ∈ Ioo a b ∩ L := by
      refine ⟨⟨by linarith, by linarith⟩, ⟨by linarith [ha.1.1], by linarith [hb.1.2]⟩, ?_⟩
      rw [hce]; exact fun K hK => absurd hK (Set.notMem_empty K)
    rw [hgap] at hm
    exact absurd hm (Set.notMem_empty _)
  have : Nonempty c := hcne.to_subtype
  -- for each small `ε`, a gap of some member of the chain, with end points within `ε`
  have key : ∀ ε : ℝ, 0 < ε → 2 * ε < b - a →
      ∃ a' b', a ≤ a' ∧ a' ≤ a + ε ∧ b - ε ≤ b' ∧ b' ≤ b ∧ g a' = g b' := by
    intro ε hε hεab
    obtain ⟨⟨K, hKc⟩, hK⟩ := (isCompact_Icc (a := a + ε) (b := b - ε)).elim_directed_family_closed
      (fun K : c => (K : Set ℝ)) (fun K => (hc K.property).1) (by
        rw [Set.disjoint_left]
        intro x hx hxK
        have hxL : x ∈ L := ⟨⟨by linarith [ha.1.1, hx.1], by linarith [hb.1.2, hx.2]⟩, by
          intro K hK; exact mem_iInter.1 hxK ⟨K, hK⟩⟩
        have : x ∈ Ioo a b ∩ L := ⟨⟨by linarith [hx.1], by linarith [hx.2]⟩, hxL⟩
        rw [hgap] at this
        exact this)
      (by
        intro K₁ K₂
        rcases hch.total K₁.property K₂.property with h | h
        · exact ⟨K₁, subset_rfl, h⟩
        · exact ⟨K₂, h, subset_rfl⟩)
    have hKa : Adm g K := hc hKc
    have haK : a ∈ K := hLK K hKc ha
    have hbK : b ∈ K := hLK K hKc hb
    set A := K ∩ Icc a (a + ε)
    set B := K ∩ Icc (b - ε) b
    have hA : IsClosed A := hKa.1.inter isClosed_Icc
    have hB : IsClosed B := hKa.1.inter isClosed_Icc
    have hAne : A.Nonempty := ⟨a, haK, le_rfl, by linarith⟩
    have hBne : B.Nonempty := ⟨b, hbK, by linarith, le_rfl⟩
    have hAbdd : BddAbove A := ⟨a + ε, fun x hx => hx.2.2⟩
    have hBbdd : BddBelow B := ⟨b - ε, fun x hx => hx.2.1⟩
    set a' := sSup A
    set b' := sInf B
    have ha'A : a' ∈ A := hA.csSup_mem hAne hAbdd
    have hb'B : b' ∈ B := hB.csInf_mem hBne hBbdd
    refine ⟨a', b', ha'A.2.1, ha'A.2.2, hb'B.2.1, hb'B.2.2,
      hKa.2.2.2.2 a' ha'A.1 b' hb'B.1 (by linarith [ha'A.2.2, hb'B.2.1]) ?_⟩
    refine Set.eq_empty_of_forall_notMem fun u hu => ?_
    obtain ⟨⟨hu1, hu2⟩, huK⟩ := hu
    by_cases h1 : u ≤ a + ε
    · have : u ≤ a' := le_csSup hAbdd ⟨huK, by linarith [ha'A.2.1], h1⟩
      linarith
    by_cases h2 : b - ε ≤ u
    · have : b' ≤ u := csInf_le hBbdd ⟨huK, h2, by linarith [hb'B.2.2]⟩
      linarith
    · exact hK.ne_of_mem ⟨by linarith, by linarith⟩ huK rfl
  -- pass to the limit
  let ε : ℕ → ℝ := fun n => (b - a) / (n + 3)
  have hε : ∀ n, 0 < ε n := fun n => div_pos (by linarith) (by positivity)
  have hε2 : ∀ n, 2 * ε n < b - a := fun n => by
    have h3 : (2 : ℝ) < n + 3 := by have := (Nat.cast_nonneg n : (0 : ℝ) ≤ n); linarith
    calc 2 * ε n = 2 * (b - a) / (n + 3) := by simp only [ε]; ring
      _ < (n + 3) * (b - a) / (n + 3) := by
          apply div_lt_div_of_pos_right _ (by positivity); nlinarith
      _ = b - a := by field_simp
  have hεt : Tendsto ε atTop (𝓝 0) := by
    have := (tendsto_const_div_atTop_nhds_zero_nat (b - a)).comp (tendsto_add_atTop_nat 3)
    refine this.congr fun n => ?_
    simp only [Function.comp_apply, ε]
    push_cast
    rfl
  choose a' b' ha1 ha2 hb1 hb2 hgab using fun n => key (ε n) (hε n) (hε2 n)
  have ta : Tendsto a' atTop (𝓝 a) := by
    have h1 : Tendsto (fun n => a + ε n) atTop (𝓝 a) := by simpa using tendsto_const_nhds.add hεt
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h1 ha1 ha2
  have tb : Tendsto b' atTop (𝓝 b) := by
    have h1 : Tendsto (fun n => b - ε n) atTop (𝓝 b) := by simpa using tendsto_const_nhds.sub hεt
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le h1 tendsto_const_nhds hb1 hb2
  have h1 := (hg.tendsto a).comp ta
  have h2 := (hg.tendsto b).comp tb
  have h3 : (g ∘ a') = (g ∘ b') := funext hgab
  rw [h3] at h1
  exact tendsto_nhds_unique h1 h2

/-- A minimal admissible set exists. -/
theorem exists_minimal_adm [T2Space X] {g : ℝ → X} (hg : Continuous g) :
    ∃ K, Minimal (Adm g) K := by
  obtain ⟨K, hK⟩ := zorn_superset {K | Adm g K} fun c hc hch =>
    ⟨Icc 0 1 ∩ ⋂₀ c, adm_sInter hg hc hch, fun K hK x hx => hx.2 K hK⟩
  exact ⟨K, hK⟩

omit [TopologicalSpace X] in
/-- In a minimal admissible set, two points with equal `g`-values bound a gap. -/
theorem Minimal.gap_of_eq {g : ℝ → X} {K : Set ℝ} (hK : Minimal (Adm g) K) {s t : ℝ}
    (hs : s ∈ K) (ht : t ∈ K) (hst : s < t) (heq : g s = g t) : Ioo s t ∩ K = ∅ := by
  have hA := hK.prop
  set K' := K \ Ioo s t
  have hs01 := hA.2.1 hs
  have ht01 := hA.2.1 ht
  have hK' : Adm g K' := by
    refine ⟨hA.1.inter isOpen_Ioo.isClosed_compl, sdiff_subset.trans hA.2.1,
      ⟨hA.2.2.1, fun h => by linarith [h.1, hs01.1]⟩,
      ⟨hA.2.2.2.1, fun h => by linarith [h.2, ht01.2]⟩, ?_⟩
    intro a ha b hb hab hgap
    by_cases hK0 : Ioo a b ∩ K = ∅
    · exact hA.2.2.2.2 a ha.1 b hb.1 hab hK0
    · obtain ⟨u, hu, huK⟩ := ne_empty_iff_nonempty.1 hK0
      have huI : u ∈ Ioo s t := by
        by_contra h
        have : u ∈ Ioo a b ∩ K' := ⟨hu, huK, h⟩
        rw [hgap] at this; exact this
      have has : a ≤ s := by
        by_contra h
        exact ha.2 ⟨lt_of_not_ge h, by linarith [hu.1, huI.2]⟩
      have htb : t ≤ b := by
        by_contra h
        exact hb.2 ⟨by linarith [hu.2, huI.1], lt_of_not_ge h⟩
      have hsa : a = s := by
        by_contra h
        have : s ∈ Ioo a b ∩ K' :=
          ⟨⟨lt_of_le_of_ne has h, by linarith⟩, hs, fun h' => lt_irrefl s h'.1⟩
        rw [hgap] at this; exact this
      have htb' : b = t := by
        by_contra h
        have : t ∈ Ioo a b ∩ K' :=
          ⟨⟨by linarith, lt_of_le_of_ne htb (Ne.symm h)⟩, ht, fun h' => lt_irrefl t h'.2⟩
        rw [hgap] at this; exact this
      rw [hsa, htb']
      exact heq
  have hsub : K ⊆ K' := hK.2 hK' sdiff_subset
  ext u
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hu huK
  exact (hsub huK).2 hu

end TopologyByExample.DoubleMidset.Arc

end
end _Consolidated_001

-- Source: DoubleMidset/Classical/Bump.lean
section _Consolidated_002

/-!
# Boundary bumping (Lemma 5.2)

Let `K` be a compact connected Hausdorff space and `U` an open subset of `K` with `U ≠ K`. Then
every component of `cl U` meets `cl U \ U`. (The article also assumes `U` nonempty; that is only
needed for `cl U` to have a component at all, and is implicit here in the point `x ∈ cl U`.)

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/Bump.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.DoubleMidset

/-- **Boundary bumping** (Lemma 5.2). -/
theorem boundary_bumping {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [ConnectedSpace K] {U : Set K} (hU : IsOpen U) (hUne : U ≠ univ) {x : K}
    (hx : x ∈ closure U) :
    (connectedComponentIn (closure U) x ∩ (closure U \ U)).Nonempty := by
  classical
  set A := closure U with hAdef
  have hAc : IsClosed A := isClosed_closure
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAc.isCompact
  let x' : A := ⟨x, hx⟩
  rw [connectedComponentIn_eq_image hx]
  by_contra hcon
  -- the component misses the compact set `B = A \ U`
  let B : Set A := (Subtype.val : A → K) ⁻¹' Uᶜ
  have hBc : IsCompact B := (hU.isClosed_compl.preimage continuous_subtypeVal).isCompact
  have hdisj : B ∩ ⋂ s : { s : Set A // IsClopen s ∧ x' ∈ s }, s.val = ∅ := by
    rw [← connectedComponent_eq_iInter_isClopen]
    refine eq_empty_of_forall_notMem fun c ⟨hcB, hcC⟩ => hcon ?_
    exact ⟨c, ⟨mem_image_of_mem _ hcC, c.property, hcB⟩⟩
  let ι := { s : Set A // IsClopen s ∧ x' ∈ s }
  obtain ⟨u, hu⟩ := hBc.elim_finite_subfamily_closed (fun s : ι => s.val)
    (fun s : ι => s.property.1.1)
    (Set.disjoint_iff_inter_eq_empty.2 hdisj)
  let E : Set A := ⋂ s ∈ u, (s : ι).val
  have hE : IsClopen E := isClopen_biInter_finset fun s _ => s.property.1
  have hxE : x' ∈ E := mem_iInter₂.2 fun s _ => s.property.2
  have hEU : ∀ e ∈ E, (e : K) ∈ U := fun e he => by
    by_contra h
    exact Set.disjoint_left.1 hu h he
  -- the image of `E` is clopen in `K`
  let E' : Set K := Subtype.val '' E
  have hE'c : IsClosed E' := hAc.isClosedEmbedding_subtypeVal.isClosedMap _ hE.1
  obtain ⟨W, hW, hWE⟩ := isOpen_induced_iff.1 hE.2
  have hE'o : IsOpen E' := by
    have : E' = W ∩ U := by
      ext y
      constructor
      · rintro ⟨e, he, rfl⟩
        exact ⟨by rw [← hWE] at he; exact he, hEU e he⟩
      · rintro ⟨hyW, hyU⟩
        refine ⟨⟨y, subset_closure hyU⟩, ?_, rfl⟩
        rw [← hWE]; exact hyW
    rw [this]; exact hW.inter hU
  rcases isClopen_iff.1 ⟨hE'c, hE'o⟩ with h | h
  · exact (h ▸ mem_image_of_mem _ hxE : x ∈ (∅ : Set K))
  · refine hUne (eq_univ_of_forall fun y => ?_)
    have : y ∈ E' := h ▸ mem_univ y
    obtain ⟨e, he, rfl⟩ := this
    exact hEU e he

end TopologyByExample.DoubleMidset

end
end _Consolidated_002

-- Source: DoubleMidset/Classical/PeanoChain.lean
section _Consolidated_003

/-!
# Peano continua are locally path connected, part 1: chains

* `exists_chain`: two points of a preconnected subset `C` of a metric space are joined by a
  finite `δ`-chain in `C`, for every `δ > 0`.
* `ulc_of_compact`: a compact, locally connected metric space is uniformly locally connected:
  points closer than some `δ` lie in a preconnected set inside the `ε`-ball about either.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/PeanoChain.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.DoubleMidset.Peano

variable {X : Type*} [MetricSpace X]

/-- A finite `δ`-chain in `C` from `a` to `b`. -/
def ChainIn (C : Set X) (δ : ℝ) (a b : X) : Prop :=
  ∃ (n : ℕ) (c : ℕ → X), c 0 = a ∧ c n = b ∧ (∀ i ≤ n, c i ∈ C) ∧
    ∀ i < n, dist (c i) (c (i + 1)) < δ

theorem ChainIn.refl {C : Set X} {δ : ℝ} {a : X} (ha : a ∈ C) : ChainIn C δ a a :=
  ⟨0, fun _ => a, rfl, rfl, fun _ _ => ha, fun i hi => absurd hi (Nat.not_lt_zero i)⟩

theorem ChainIn.extend {C : Set X} {δ : ℝ} {a x y : X} (h : ChainIn C δ a x) (hy : y ∈ C)
    (hxy : dist x y < δ) : ChainIn C δ a y := by
  classical
  obtain ⟨n, c, h0, hn, hC, hstep⟩ := h
  refine ⟨n + 1, fun i => if i ≤ n then c i else y, by simp [h0], by simp, fun i hi => ?_,
    fun i hi => ?_⟩
  · by_cases h : i ≤ n
    · simp only [h, ite_true]; exact hC i h
    · simp only [h, ite_false]; exact hy
  · by_cases h : i + 1 ≤ n
    · simp only [h, ite_true, show i ≤ n by omega]; exact hstep i (by omega)
    · have hi' : i = n := by omega
      subst hi'
      simp only [le_refl, ite_true, show ¬ (i + 1 ≤ i) by omega, ite_false, hn]
      exact hxy

/-- Two points of a preconnected set are joined by a `δ`-chain in it. -/
theorem exists_chain {C : Set X} (hC : IsPreconnected C) {δ : ℝ} (hδ : 0 < δ) {a b : X}
    (ha : a ∈ C) (hb : b ∈ C) : ChainIn C δ a b := by
  by_contra hab
  set R := {x | x ∈ C ∧ ChainIn C δ a x}
  have hRa : a ∈ R := ⟨ha, ChainIn.refl ha⟩
  obtain ⟨y, hyC, hyu, hyv⟩ := hC (⋃ x ∈ R, ball x δ) (⋃ x ∈ C \ R, ball x δ)
    (isOpen_biUnion fun _ _ => isOpen_ball) (isOpen_biUnion fun _ _ => isOpen_ball)
    (fun x hx => by
      by_cases h : x ∈ R
      · exact Or.inl (mem_biUnion h (mem_ball_self hδ))
      · exact Or.inr (mem_biUnion ⟨hx, h⟩ (mem_ball_self hδ)))
    ⟨a, ha, mem_biUnion hRa (mem_ball_self hδ)⟩
    ⟨b, hb, mem_biUnion ⟨hb, fun h => hab h.2⟩ (mem_ball_self hδ)⟩
  obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.1 hyu
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 hyv
  have hyR : ChainIn C δ a y := hr.2.extend hyC (by rw [mem_ball, dist_comm] at hyr; exact hyr)
  exact hx.2 ⟨hx.1, hyR.extend hx.1 (by rw [mem_ball] at hyx; exact hyx)⟩

/-- A compact, locally connected metric space is uniformly locally connected. -/
theorem ulc_of_compact [CompactSpace X] [LocallyConnectedSpace X] {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ a b : X, dist a b < δ →
      ∃ C : Set X, IsPreconnected C ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ ball a ε := by
  have hloc := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_›
  have hU : ∀ x : X, ∃ V : Set X, V ⊆ ball x (ε / 2) ∧ IsOpen V ∧ x ∈ V ∧ IsConnected V :=
    fun x => hloc x _ (ball_mem_nhds x (by linarith))
  choose V hVsub hVo hxV hVc using hU
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hVo
    (fun x _ => mem_iUnion.2 ⟨x, hxV x⟩)
  refine ⟨δ, hδ, fun a b hab => ?_⟩
  obtain ⟨x, hx⟩ := hleb a (mem_univ a)
  refine ⟨V x, (hVc x).isPreconnected, hx (mem_ball_self hδ),
    hx (by rw [mem_ball, dist_comm]; exact hab), ?_⟩
  intro z hz
  have h1 := hVsub x hz
  have h2 := hVsub x (hx (mem_ball_self hδ))
  rw [mem_ball] at h1 h2 ⊢
  calc dist z a ≤ dist z x + dist x a := dist_triangle _ _ _
    _ = dist z x + dist a x := by rw [dist_comm x a]
    _ < ε / 2 + ε / 2 := add_lt_add h1 h2
    _ = ε := by ring

end TopologyByExample.DoubleMidset.Peano

end
end _Consolidated_003

-- Source: DoubleMidset/Defs.lean
section _Consolidated_004

/-!
# Definitions

The definitions used in the statements of the paper "The Double Midset Conjecture for Metric
Continua" (Lucas Alves de Almeida, 22 November 2026). `Challenge.lean` copies this
file verbatim.

Conventions.

* A *continuum* is a nondegenerate compact connected metric space. For a type with a
  `MetricSpace` instance "compatible metric" is automatic: the topology is the one of the metric.
* The *midset* of `a` and `b` is `{x | d(x, a) = d(x, b)}`; cardinalities are `Set.encard`
  (with value `⊤` for infinite sets), so `encard = 2` means "exactly two points".
* Arcs, simple closed curves and simple triods are subsets homeomorphic to `[0,1]`, to the circle
  `Circle ⊆ ℂ`, and to the union of three arcs meeting only in a common end.
* The *order* of a point `p` is the number of components of `X \ {p}`, a value in `ℕ∞`
  (`⊤` stands for any infinite number).
* Vertices, open edges and edges of a finite tree are defined intrinsically: vertices are the tips
  and the branch points, open edges are the components of the complement of the set of vertices,
  and edges are the closures of open edges. Lemma 2.7 (`lemma_2_7`) shows that these edges have
  the properties the paper lists.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Defs.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; no statement of
the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.DoubleMidset

universe u

section Metric

variable {X : Type u} [MetricSpace X]

/-- The *midset* (equidistant set, bisector) of the sites `a` and `b`:
`M(a, b) = {x ∈ X : d(x, a) = d(x, b)}`. -/
def midset (a b : X) : Set X := {x | dist x a = dist x b}

/-- The *double midset property*: `|M(a, b)| = 2` for all distinct `a, b`. -/
def HasDMP (X : Type u) [MetricSpace X] : Prop :=
  ∀ a b : X, a ≠ b → (midset a b).encard = 2

/-- The upper bound `|M(a, b)| ≤ 2` for all distinct `a, b`. -/
def MidsetsAtMostTwo (X : Type u) [MetricSpace X] : Prop :=
  ∀ a b : X, a ≠ b → (midset a b).encard ≤ 2

/-- The sign function `f_{a,b}(y) = d(y, a) - d(y, b)` (Definition 2.1). -/
def sgnf (a b : X) (y : X) : ℝ := dist y a - dist y b

end Metric

section Topology

variable {X : Type u} [TopologicalSpace X]

/-- `A ⊆ X` is an *arc*: homeomorphic to `[0,1]`. -/
def IsArc (A : Set X) : Prop := Nonempty (A ≃ₜ unitInterval)

/-- `A` is an arc with ends `p` and `q`: the image of an embedding `f` of `[0,1]` with
`f 0 = p` and `f 1 = q`. -/
def IsArcBetween (A : Set X) (p q : X) : Prop :=
  ∃ f : unitInterval → X, IsEmbedding f ∧ range f = A ∧ f 0 = p ∧ f 1 = q

/-- `C ⊆ X` is a *simple closed curve*: homeomorphic to the circle. -/
def IsSimpleClosedCurve (C : Set X) : Prop := Nonempty (C ≃ₜ Circle)

/-- `Y ⊆ X` is a *simple triod*: the union of three arcs that pairwise meet only in a common
end `v`. -/
def IsSimpleTriod (Y : Set X) : Prop :=
  ∃ (v p₁ p₂ p₃ : X) (A₁ A₂ A₃ : Set X), IsArcBetween A₁ v p₁ ∧ IsArcBetween A₂ v p₂ ∧
    IsArcBetween A₃ v p₃ ∧ A₁ ∩ A₂ = {v} ∧ A₁ ∩ A₃ = {v} ∧ A₂ ∩ A₃ = {v} ∧ Y = A₁ ∪ A₂ ∪ A₃

/-- The *order* of a point `p`: the number of components of `X \ {p}`. -/
noncomputable def order (p : X) : ℕ∞ :=
  {C : Set X | ∃ x, x ≠ p ∧ C = connectedComponentIn {p}ᶜ x}.encard

/-- A *tip* (end): a point of order one. -/
def IsTip (p : X) : Prop := order p = 1

/-- A *branch point*: a point of order at least three. -/
def IsBranchPoint (p : X) : Prop := 3 ≤ order p

/-- A *continuum*: a nondegenerate compact connected metrizable space. -/
def IsContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ ConnectedSpace X ∧ Nontrivial X ∧ TopologicalSpace.MetrizableSpace X

/-- A *dendrite*: a locally connected continuum that contains no simple closed curve. -/
def IsDendrite (X : Type u) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧ LocallyConnectedSpace X ∧ ∀ C : Set X, ¬ IsSimpleClosedCurve C

/-- A *finite tree* (Definition 2.6): a dendrite with finitely many branch points, each of finite
order. -/
def IsFiniteTree (X : Type u) [TopologicalSpace X] : Prop :=
  IsDendrite X ∧ {p : X | IsBranchPoint p}.Finite ∧ ∀ p : X, IsBranchPoint p → order p ≠ ⊤

/-- The *vertices*: the tips and the branch points. -/
def vertices (X : Type u) [TopologicalSpace X] : Set X := {p | IsTip p ∨ IsBranchPoint p}

/-- The vertices of odd degree (order). -/
def oddVertices (X : Type u) [TopologicalSpace X] : Set X :=
  {p | p ∈ vertices X ∧ ∃ n : ℕ, order p = n ∧ Odd n}

/-- An *open edge*: a component of the complement of the set of vertices. -/
def IsOpenEdge (W : Set X) : Prop :=
  ∃ x, x ∉ vertices X ∧ W = connectedComponentIn (vertices X)ᶜ x

/-- An *edge*: the closure of an open edge. -/
def IsEdge (ℓ : Set X) : Prop := ∃ W, IsOpenEdge W ∧ ℓ = closure W

/-- An *open arc*: an open subset homeomorphic to an open interval. -/
def IsOpenArc (U : Set X) : Prop := IsOpen U ∧ Nonempty (U ≃ₜ Ioo (0 : ℝ) 1)

/-- A zero `y` of `g` that is an edge point is a *crossing* (Definition 5.3): for a small open
arc `J ∋ y` in its open edge with `J ∩ g⁻¹(0) = {y}`, `g` has opposite signs on the two sides of
`y` (the two components of `J \ {y}`). -/
def IsCrossing (g : X → ℝ) (y : X) : Prop :=
  y ∉ vertices X ∧ g y = 0 ∧ ∃ J : Set X, IsOpenArc J ∧ y ∈ J ∧ (∃ W, IsOpenEdge W ∧ J ⊆ W) ∧
    J ∩ g ⁻¹' {0} = {y} ∧
    ∀ z₁ ∈ J \ {y}, ∀ z₂ ∈ J \ {y},
      connectedComponentIn (J \ {y}) z₁ ≠ connectedComponentIn (J \ {y}) z₂ → g z₁ * g z₂ < 0

/-- A zero `y` of `g` that is an edge point is a *touch* (Definition 5.3): for a small open arc
`J ∋ y` in its open edge with `J ∩ g⁻¹(0) = {y}`, `g` has the same sign on the two sides of
`y`. -/
def IsTouch (g : X → ℝ) (y : X) : Prop :=
  y ∉ vertices X ∧ g y = 0 ∧ ∃ J : Set X, IsOpenArc J ∧ y ∈ J ∧ (∃ W, IsOpenEdge W ∧ J ⊆ W) ∧
    J ∩ g ⁻¹' {0} = {y} ∧
    ∀ z₁ ∈ J \ {y}, ∀ z₂ ∈ J \ {y},
      connectedComponentIn (J \ {y}) z₁ ≠ connectedComponentIn (J \ {y}) z₂ → 0 < g z₁ * g z₂

end Topology

section TreeMetric

variable {X : Type u} [MetricSpace X]

/-- A *strict pair* (Definition 5.2): distinct sites such that no vertex is equidistant from
them. -/
def IsStrictPair (a b : X) : Prop := a ≠ b ∧ ∀ u ∈ vertices X, sgnf a b u ≠ 0

/-- `N(a, b)`: the number of odd-degree vertices closer to `a` than to `b` (Definition 5.2). -/
noncomputable def oddCount (a b : X) : ℕ := {u | u ∈ oddVertices X ∧ sgnf a b u < 0}.ncard

/-- A *spherical arc* with center `x` and radius `r` (Definition 6.1): a (nondegenerate) arc
contained in the metric sphere `S(x, r)` with `r > 0`. -/
def IsSphericalArc (I : Set X) (x : X) (r : ℝ) : Prop :=
  IsArc I ∧ 0 < r ∧ I ⊆ sphere x r

/-- A *box* (Definition 6.4): two disjoint open arcs `U` and `V`, each contained in an open
edge. -/
def IsBox (U V : Set X) : Prop :=
  IsOpenArc U ∧ IsOpenArc V ∧ Disjoint U V ∧ (∃ W, IsOpenEdge W ∧ U ⊆ W) ∧
    ∃ W, IsOpenEdge W ∧ V ⊆ W

/-- An *odd box*: a box all of whose pairs are strict with `N` odd. -/
def IsOddBox (U V : Set X) : Prop :=
  IsBox U V ∧ ∀ a ∈ U, ∀ b ∈ V, IsStrictPair a b ∧ Odd (oddCount a b)

/-- A tip `e` *uses* the pair `{ℓ, ℓ'}` of edges at a branch point `v` (Definition 9.1): the
function `h_e = d(e, ·)` has the same direction on `ℓ` and on `ℓ'` in the direction away from
`v`. (By Proposition 8.2 (a), `h_e` is strictly monotone on each edge, so its direction on an edge
at `v` is decided by comparing `h_e(a)` with `h_e(v)` for any point `a ≠ v` of the edge.) -/
def UsesPair (e v : X) (ℓ ℓ' : Set X) : Prop :=
  ∀ a ∈ ℓ, ∀ a' ∈ ℓ', a ≠ v → a' ≠ v → (dist e v < dist e a ↔ dist e v < dist e a')

end TreeMetric

end TopologyByExample.DoubleMidset

end
end _Consolidated_004

-- Source: DoubleMidset/Classical/ArcParam.lean
section _Consolidated_005

/-!
# The arc theorem, part 2: collapsing the gaps

Let `K ⊆ [0,1]` be closed, contain `0` and `1`, and satisfy, for a continuous `g : ℝ → X`:
`g` takes equal values at the two end points of every gap of `K`, and two points of `K` with equal
`g`-values bound a gap. A monotone continuous `ψ : [0,1] → [0,1]` that is constant exactly on the
gaps is built from a countable order-dense subset `Q` of `K` and an order isomorphism `Q ≃o ℚ`
(Cantor's back-and-forth theorem, `Order.iso_of_countable_dense`). Then `g` factors as `f ∘ ψ`
on `K` with `f : [0,1] → X` continuous and injective (`exists_injective`).

Together with part 1 this proves the **arc theorem** (`exists_arc`): in a Hausdorff space, two
distinct points joined by a path are the end points of an arc contained in the image of the path.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/ArcParam.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; goal-changing
`show` replaced by `change`; `haveI`/`letI` replaced by `have`/`let`; unused section variables
omitted via `omit ... in`; `set_option linter.longDeclaration false in` added to declarations over
200 lines; explicit set/type annotations added for Lean 4.37 elaboration; long lines wrapped to
100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.DoubleMidset.Arc

variable {X : Type*} [TopologicalSpace X] {g : ℝ → X} {K : Set ℝ}

/-- Right end points of gaps of `K`. -/
def Rt (K : Set ℝ) : Set ℝ := {u | u ∈ K ∧ ∃ a ∈ K, a < u ∧ Ioo a u ∩ K = ∅}

/-- Left end points of gaps of `K`. -/
def Lt (K : Set ℝ) : Set ℝ := {u | u ∈ K ∧ ∃ b ∈ K, u < b ∧ Ioo u b ∩ K = ∅}

theorem countable_Lt : (Lt K).Countable := by
  have h : ∀ u : Lt K, ∃ r : ℚ, (u : ℝ) < r ∧ ∀ v ∈ K, (u : ℝ) < v → (r : ℝ) < v := by
    rintro ⟨u, -, b, hbK, hub, hgap⟩
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hub
    refine ⟨r, hr1, fun v hvK huv => lt_of_lt_of_le hr2 (not_lt.1 fun hvb => ?_)⟩
    have : v ∈ Ioo u b ∩ K := ⟨⟨huv, hvb⟩, hvK⟩
    rw [hgap] at this; exact this
  choose r hr1 hr2 using h
  have hinj : Injective r := by
    intro u u' he
    by_contra hne
    rcases lt_or_gt_of_ne (fun h => hne (Subtype.ext h)) with h | h
    · have h1 := hr2 u u' u'.property.1 h
      have h2 := hr1 u'
      rw [he] at h1; linarith
    · have h1 := hr2 u' u u.property.1 h
      have h2 := hr1 u
      rw [← he] at h1; linarith
  exact Set.countable_coe_iff.1 hinj.countable

section main

variable (hA : Adm g K) (hsep : ∀ s ∈ K, ∀ t ∈ K, s < t → g s = g t → Ioo s t ∩ K = ∅)
include hA hsep

omit [TopologicalSpace X] in
theorem not_Rt_of_Lt {u : ℝ} (hL : u ∈ Lt K) : u ∉ Rt K := by
  rintro ⟨huK, a, haK, hau, hga⟩
  obtain ⟨-, b, hbK, hub, hgb⟩ := hL
  have h1 := hA.2.2.2.2 a haK u huK hau hga
  have h2 := hA.2.2.2.2 u huK b hbK hub hgb
  have h3 := hsep a haK b hbK (hau.trans hub) (h1.trans h2)
  have : u ∈ Ioo a b ∩ K := ⟨⟨hau, hub⟩, huK⟩
  rw [h3] at this; exact this

end main

/-- A point of `K` that is not a right end point of a gap is approached by `K` from the left. -/
theorem nonempty_of_not_Rt {s q : ℝ} (hs : s ∈ K) (hq : q ∈ K) (hsq : s < q) (hR : q ∉ Rt K) :
    (Ioo s q ∩ K).Nonempty := by
  by_contra h
  exact hR ⟨hq, s, hs, hsq, not_nonempty_iff_eq_empty.1 h⟩

section param

variable [T2Space X] (hA : Adm g K)
  (hsep : ∀ s ∈ K, ∀ t ∈ K, s < t → g s = g t → Ioo s t ∩ K = ∅) (hne : g 0 ≠ g 1)
include hA hsep hne

set_option linter.longDeclaration false in
omit [T2Space X] in
/-- Existence of a continuous injective `f : [0,1] → X` with `f 0 = g 0`, `f 1 = g 1` and range
in `g '' K`. -/
theorem exists_injective (hg : Continuous g) :
    ∃ f : unitInterval → X, Continuous f ∧ Injective f ∧ f 0 = g 0 ∧ f 1 = g 1 ∧
      range f ⊆ g '' K := by
  have hK01 : ∀ {u}, u ∈ K → 0 ≤ u ∧ u ≤ 1 := fun hu => hA.2.1 hu
  -- a countable dense subset of `K`
  obtain ⟨Q₀', hQ₀c, hQ₀d⟩ := TopologicalSpace.exists_countable_dense K
  set Q₀ : Set ℝ := Subtype.val '' Q₀'
  have hQ₀K : Q₀ ⊆ K := by rintro _ ⟨x, -, rfl⟩; exact x.property
  have hQ₀ : ∀ s t, (Ioo s t ∩ K).Nonempty → (Ioo s t ∩ Q₀).Nonempty := by
    rintro s t ⟨u, hu, huK⟩
    obtain ⟨x, hxU, hxQ⟩ := hQ₀d.inter_open_nonempty {x : K | (x : ℝ) ∈ Ioo s t}
      (isOpen_Ioo.preimage continuous_subtypeVal) ⟨⟨u, huK⟩, hu⟩
    exact ⟨x, hxU, x, hxQ, rfl⟩
  set Q' : Set ℝ := (Q₀ \ Rt K) ∪ Lt K
  have hQ'K : Q' ⊆ K := fun q hq => hq.elim (fun h => hQ₀K h.1) (fun h => h.1)
  have hQ'R : ∀ q ∈ Q', q ∉ Rt K := fun q hq =>
    hq.elim (fun h => h.2) (fun h => not_Rt_of_Lt hA hsep h)
  have hQ'c : Q'.Countable := ((hQ₀c.image _).mono sdiff_subset).union countable_Lt
  -- every nonempty open portion of `K` between two points of `K` meets `Q'`
  have hD : ∀ s ∈ K, ∀ t ∈ K, s < t → (Ioo s t ∩ K).Nonempty → (Ioo s t ∩ Q').Nonempty := by
    intro s hs t ht hst hne'
    obtain ⟨q₀, hq₀I, hq₀Q⟩ := hQ₀ s t hne'
    by_cases hR : q₀ ∈ Rt K
    · obtain ⟨hq₀K, c, hcK, hcq, hcgap⟩ := hR
      have hsc : s ≤ c := by
        by_contra h
        have : s ∈ Ioo c q₀ ∩ K := ⟨⟨lt_of_not_ge h, hq₀I.1⟩, hs⟩
        rw [hcgap] at this; exact this
      rcases hsc.lt_or_eq with hsc | rfl
      · exact ⟨c, ⟨hsc, hcq.trans hq₀I.2⟩, Or.inr ⟨hcK, q₀, hq₀K, hcq, hcgap⟩⟩
      · -- `q₀` is not a left end point, so `K` accumulates at `q₀` from the right
        have hnL : q₀ ∉ Lt K := fun h => not_Rt_of_Lt hA hsep h ⟨hq₀K, s, hcK, hcq, hcgap⟩
        have hne2 : (Ioo q₀ t ∩ K).Nonempty := by
          by_contra h
          exact hnL ⟨hq₀K, t, ht, hq₀I.2, not_nonempty_iff_eq_empty.1 h⟩
        obtain ⟨q₁, hq₁I, hq₁Q⟩ := hQ₀ q₀ t hne2
        by_cases hR1 : q₁ ∈ Rt K
        · obtain ⟨hq₁K, c₁, hc₁K, hc₁q, hc₁gap⟩ := hR1
          have hc₁ : q₀ < c₁ := by
            rcases lt_trichotomy q₀ c₁ with h | h | h
            · exact h
            · exact absurd ⟨hq₀K, q₁, hq₁K, hq₁I.1, h ▸ hc₁gap⟩ hnL
            · have : q₀ ∈ Ioo c₁ q₁ ∩ K := ⟨⟨h, hq₁I.1⟩, hq₀K⟩
              rw [hc₁gap] at this; exact this.elim
          exact ⟨c₁, ⟨hcq.trans hc₁, hc₁q.trans hq₁I.2⟩, Or.inr ⟨hc₁K, q₁, hq₁K, hc₁q, hc₁gap⟩⟩
        · exact ⟨q₁, ⟨hcq.trans hq₁I.1, hq₁I.2⟩, Or.inl ⟨hq₁Q, hR1⟩⟩
    · exact ⟨q₀, hq₀I, Or.inl ⟨hq₀Q, hR⟩⟩
  -- the countable dense order `Q`
  set Q : Set ℝ := {q | q ∈ Q' ∧ (Ioo 0 q ∩ K).Nonempty ∧ (Ioo q 1 ∩ K).Nonempty}
  have hQK : Q ⊆ K := fun q hq => hQ'K hq.1
  have hQpos : ∀ q ∈ Q, 0 < q := fun q hq => by
    obtain ⟨u, hu, -⟩ := hq.2.1; linarith [hu.1, hu.2]
  have hQlt1 : ∀ q ∈ Q, q < 1 := fun q hq => by
    obtain ⟨u, hu, -⟩ := hq.2.2; linarith [hu.1, hu.2]
  have hK0 : (0 : ℝ) ∈ K := hA.2.2.1
  have hK1 : (1 : ℝ) ∈ K := hA.2.2.2.1
  have two : ∀ s ∈ K, ∀ t ∈ K, s < t → (Ioo s t ∩ K).Nonempty →
      ∃ q₀ ∈ Q, ∃ q₁ ∈ Q, s < q₀ ∧ q₀ < q₁ ∧ q₁ < t := by
    intro s hs t ht hst hne'
    obtain ⟨q, hqI, hqQ⟩ := hD s hs t ht hst hne'
    have hqK := hQ'K hqQ
    obtain ⟨q₁, hq₁I, hq₁Q⟩ :=
      hD s hs q hqK hqI.1 (nonempty_of_not_Rt hs hqK hqI.1 (hQ'R q hqQ))
    have hq₁K := hQ'K hq₁Q
    obtain ⟨q₀, hq₀I, hq₀Q⟩ :=
      hD s hs q₁ hq₁K hq₁I.1 (nonempty_of_not_Rt hs hq₁K hq₁I.1 (hQ'R q₁ hq₁Q))
    have hq₀K := hQ'K hq₀Q
    have hs0 := (hK01 hs).1
    have ht1 := (hK01 ht).2
    have hA0 : (Ioo 0 q₀ ∩ K).Nonempty := by
      obtain ⟨u, hu, huK⟩ := nonempty_of_not_Rt hs hq₀K hq₀I.1 (hQ'R q₀ hq₀Q)
      exact ⟨u, ⟨by linarith [hu.1], hu.2⟩, huK⟩
    have hq₀Q' : q₀ ∈ Q := ⟨hq₀Q, hA0, ⟨q₁, ⟨hq₀I.2, by linarith [hq₁I.2, hqI.2]⟩, hq₁K⟩⟩
    have hq₁Q' : q₁ ∈ Q := ⟨hq₁Q, ⟨q₀, ⟨by linarith [hq₀I.1], hq₀I.2⟩, hq₀K⟩,
      ⟨q, ⟨hq₁I.2, by linarith [hqI.2]⟩, hqK⟩⟩
    exact ⟨q₀, hq₀Q', q₁, hq₁Q', hq₀I.1, hq₀I.2, hq₁I.2.trans hqI.2⟩
  have hgap01 : (Ioo 0 1 ∩ K).Nonempty := by
    by_contra h
    exact hne (hA.2.2.2.2 0 hK0 1 hK1 zero_lt_one (not_nonempty_iff_eq_empty.1 h))
  -- order-theoretic instances on `Q`
  have : Countable Q := (hQ'c.mono (s₁ := Q) fun _ hq => hq.1).to_subtype
  have : Nonempty Q := by
    obtain ⟨q₀, hq₀, -⟩ := two 0 hK0 1 hK1 zero_lt_one hgap01
    exact ⟨⟨q₀, hq₀⟩⟩
  have : DenselyOrdered Q := ⟨fun a b hab => by
    obtain ⟨q₀, hq₀, q₁, -, h1, h2, h3⟩ := two a (hQK a.property) b (hQK b.property) hab
      (nonempty_of_not_Rt (hQK a.property) (hQK b.property) hab (hQ'R b b.property.1))
    exact ⟨⟨q₀, hq₀⟩, h1, show q₀ < (b : ℝ) by linarith⟩⟩
  have : NoMaxOrder Q := ⟨fun a => by
    obtain ⟨q₀, hq₀, -, -, h1, -, -⟩ :=
      two a (hQK a.property) 1 hK1 (hQlt1 a a.property) a.property.2.2
    exact ⟨⟨q₀, hq₀⟩, h1⟩⟩
  have : NoMinOrder Q := ⟨fun a => by
    obtain ⟨-, -, q₁, hq₁, -, -, h2⟩ :=
      two 0 hK0 a (hQK a.property) (hQpos a a.property) a.property.2.1
    exact ⟨⟨q₁, hq₁⟩, h2⟩⟩
  obtain ⟨ι⟩ := Order.iso_of_countable_dense Q ℚ
  let e := orderIsoIooNegOneOne ℝ
  let ν : Q → ℝ := fun q => ((e (ι q : ℝ) : ℝ) + 1) / 2
  have hν : StrictMono ν := by
    intro a b hab
    have h1 : ((ι a : ℚ) : ℝ) < ι b := by exact_mod_cast ι.strictMono hab
    have h2 : (e (ι a : ℝ) : ℝ) < e (ι b : ℝ) := e.strictMono h1
    simp only [ν]; linarith
  have hν01 : ∀ q, 0 < ν q ∧ ν q < 1 := fun q => by
    have := (e (ι q : ℝ)).property
    simp only [ν]; constructor <;> linarith [this.1, this.2]
  have hνdense : ∀ u v : ℝ, 0 ≤ u → u < v → v ≤ 1 → ∃ q, u < ν q ∧ ν q < v := by
    intro u v hu huv hv
    set w₁ : ℝ := 2 * u - 1 + (v - u) / 2
    set w₂ : ℝ := 2 * u - 1 + (v - u)
    have hw₁ : w₁ ∈ Ioo (-1 : ℝ) 1 := ⟨by simp only [w₁]; linarith, by simp only [w₁]; linarith⟩
    have hw₂ : w₂ ∈ Ioo (-1 : ℝ) 1 := ⟨by simp only [w₂]; linarith, by simp only [w₂]; linarith⟩
    have hw : (⟨w₁, hw₁⟩ : Ioo (-1 : ℝ) 1) < ⟨w₂, hw₂⟩ := by
      change w₁ < w₂; simp only [w₁, w₂]; linarith
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (e.symm.strictMono hw)
    refine ⟨ι.symm r, ?_, ?_⟩
    · have : (⟨w₁, hw₁⟩ : Ioo (-1 : ℝ) 1) < e (r : ℝ) := by
        simpa using e.strictMono hr1
      have h' : w₁ < e (r : ℝ) := this
      simp only [ν, OrderIso.apply_symm_apply]; simp only [w₁] at h'; linarith
    · have : e (r : ℝ) < (⟨w₂, hw₂⟩ : Ioo (-1 : ℝ) 1) := by
        simpa using e.strictMono hr2
      have h' : (e (r : ℝ) : ℝ) < w₂ := this
      simp only [ν, OrderIso.apply_symm_apply]; simp only [w₂] at h'; linarith
  -- the collapsing function
  let S : ℝ → Set ℝ := fun x => insert 0 (ν '' {q : Q | (q : ℝ) ≤ x})
  let ψ : ℝ → ℝ := fun x => sSup (S x)
  have hSbdd : ∀ x, BddAbove (S x) := fun x => ⟨1, by
    rintro _ (rfl | ⟨q, -, rfl⟩)
    · exact zero_le_one
    · exact (hν01 q).2.le⟩
  have hSne : ∀ x, (S x).Nonempty := fun x => ⟨0, mem_insert _ _⟩
  have hψ0 : ∀ x, 0 ≤ ψ x := fun x => le_csSup (hSbdd x) (mem_insert _ _)
  have hψ1 : ∀ x, ψ x ≤ 1 := fun x => csSup_le (hSne x) (by
    rintro _ (rfl | ⟨q, -, rfl⟩)
    · exact zero_le_one
    · exact (hν01 q).2.le)
  have hψmono : Monotone ψ := fun x y hxy => csSup_le_csSup (hSbdd y) (hSne x) (by
    rintro _ (rfl | ⟨q, hq, rfl⟩)
    · exact mem_insert _ _
    · exact Or.inr ⟨q, le_trans hq hxy, rfl⟩)
  have hψq : ∀ q : Q, ψ q = ν q := fun q => le_antisymm (csSup_le (hSne _) (by
      rintro _ (rfl | ⟨q', hq', rfl⟩)
      · exact (hν01 q).1.le
      · exact hν.monotone hq')) (le_csSup (hSbdd _) (Or.inr ⟨q, show (q : ℝ) ≤ q from le_rfl, rfl⟩))
  have hψlt : ∀ s ∈ K, ∀ t ∈ K, s < t → (Ioo s t ∩ K).Nonempty → ψ s < ψ t := by
    intro s hs t ht hst hne'
    obtain ⟨q₀, hq₀, q₁, hq₁, h1, h2, h3⟩ := two s hs t ht hst hne'
    have : ψ s ≤ ν ⟨q₀, hq₀⟩ := csSup_le (hSne _) (by
      rintro _ (rfl | ⟨q, hq, rfl⟩)
      · exact (hν01 _).1.le
      · exact (hν (show q < (⟨q₀, hq₀⟩ : Q) from show (q : ℝ) < q₀ from lt_of_le_of_lt hq h1)).le)
    calc ψ s ≤ ν ⟨q₀, hq₀⟩ := this
      _ < ν ⟨q₁, hq₁⟩ := hν (show (⟨q₀, hq₀⟩ : Q) < ⟨q₁, hq₁⟩ from h2)
      _ = ψ q₁ := (hψq ⟨q₁, hq₁⟩).symm
      _ ≤ ψ t := hψmono h3.le
  have hψeq : ∀ s x : ℝ, s ≤ x → (∀ q : Q, s < (q : ℝ) → (q : ℝ) ≤ x → False) → ψ s = ψ x := by
    intro s x hsx h
    have : S s = S x := by
      ext v
      constructor
      · rintro (rfl | ⟨q, hq, rfl⟩)
        · exact mem_insert _ _
        · exact Or.inr ⟨q, hq.trans hsx, rfl⟩
      · rintro (rfl | ⟨q, hq, rfl⟩)
        · exact mem_insert _ _
        · exact Or.inr ⟨q, not_lt.1 fun h' => h q h' hq, rfl⟩
    simp only [ψ, this]
  have hψ00 : ψ 0 = 0 := by
    have : S 0 = {0} := by
      ext v
      constructor
      · rintro (rfl | ⟨q, hq, rfl⟩)
        · rfl
        · exact absurd hq (not_le.2 (hQpos q q.property))
      · rintro rfl; exact mem_insert _ _
    simp only [ψ, this, csSup_singleton]
  have hψ11 : ψ 1 = 1 := by
    refine le_antisymm (hψ1 1) (le_of_forall_lt fun v hv => ?_)
    obtain ⟨q, hq1, -⟩ := hνdense (max v 0) 1 (le_max_right _ _) (max_lt hv zero_lt_one) le_rfl
    exact lt_of_lt_of_le (lt_of_le_of_lt (le_max_left _ _) hq1)
      (le_csSup (hSbdd 1) (Or.inr ⟨q, (hQlt1 q q.property).le, rfl⟩))
  -- continuity of `ψ` on `[0,1]`, via a monotone extension with dense range
  let Ψ : ℝ → ℝ := fun x => if x < 0 then x else if 1 < x then x else ψ x
  have hΨmono : Monotone Ψ := by
    intro x y hxy
    simp only [Ψ]
    split_ifs with h1 h2 h3 h4 h5 h6 <;> first
      | linarith | linarith [hψ0 y] | linarith [hψ1 x] | exact hψmono hxy
  have hΨ : Continuous Ψ :=
    hΨmono.continuous_of_denseRange (dense_of_exists_between fun u v huv => by
    by_cases hu : u < 0
    · refine ⟨(u + min v 0) / 2, ⟨(u + min v 0) / 2, ?_⟩, ?_, ?_⟩
      · have : (u + min v 0) / 2 < 0 := by linarith [min_le_right v 0]
        simp [Ψ, this]
      · linarith [lt_min huv hu]
      · linarith [min_le_left v 0, lt_min huv hu]
    by_cases hv : 1 < v
    · refine ⟨(max u 1 + v) / 2, ⟨(max u 1 + v) / 2, ?_⟩, ?_, ?_⟩
      · have h1 : 1 < (max u 1 + v) / 2 := by linarith [le_max_right u 1]
        have h0 : ¬ (max u 1 + v) / 2 < 0 := by linarith
        simp [Ψ, h1, h0]
      · linarith [le_max_left u 1, max_lt huv hv]
      · linarith [max_lt huv hv]
    · obtain ⟨q, hq1, hq2⟩ := hνdense u v (not_lt.1 hu) huv (not_lt.1 hv)
      refine ⟨ν q, ⟨q, ?_⟩, hq1, hq2⟩
      have h0 : ¬ (q : ℝ) < 0 := not_lt.2 (hQpos q q.property).le
      have h1 : ¬ 1 < (q : ℝ) := not_lt.2 (hQlt1 q q.property).le
      simp only [Ψ, h0, h1, ite_false]
      exact hψq q)
  have hΨψ : ∀ x, 0 ≤ x → x ≤ 1 → Ψ x = ψ x := fun x h0 h1 => by
    simp [Ψ, not_lt.2 h0, not_lt.2 h1]
  -- every value is attained on `K`
  have hsurj : ∀ u : ℝ, 0 ≤ u → u ≤ 1 → ∃ s ∈ K, ψ s = u := by
    intro u hu0 hu1
    obtain ⟨x, hx, hxu⟩ := intermediate_value_Icc zero_le_one hΨ.continuousOn
      (show u ∈ Icc (Ψ 0) (Ψ 1) by
        rw [hΨψ 0 le_rfl zero_le_one, hΨψ 1 zero_le_one le_rfl, hψ00, hψ11]; exact ⟨hu0, hu1⟩)
    rw [hΨψ x hx.1 hx.2] at hxu
    set A := K ∩ Icc 0 x
    have hAne : A.Nonempty := ⟨0, hK0, le_rfl, hx.1⟩
    have hAbdd : BddAbove A := ⟨x, fun y hy => hy.2.2⟩
    have hsA : sSup A ∈ A := (hA.1.inter isClosed_Icc).csSup_mem hAne hAbdd
    refine ⟨sSup A, hsA.1, ?_⟩
    rw [← hxu]
    refine hψeq _ _ hsA.2.2 fun q hq1 hq2 => ?_
    have : (q : ℝ) ≤ sSup A := le_csSup hAbdd ⟨hQK q.property, (hQpos q q.property).le, hq2⟩
    linarith
  -- equal `ψ`-values give equal `g`-values, and conversely
  have hW : ∀ s ∈ K, ∀ t ∈ K, ψ s = ψ t → g s = g t := by
    have aux : ∀ s ∈ K, ∀ t ∈ K, s < t → ψ s = ψ t → g s = g t := by
      intro s hs t ht hst he
      by_cases h : (Ioo s t ∩ K).Nonempty
      · exact absurd he (hψlt s hs t ht hst h).ne
      · exact hA.2.2.2.2 s hs t ht hst (not_nonempty_iff_eq_empty.1 h)
    intro s hs t ht he
    rcases lt_trichotomy s t with h | rfl | h
    · exact aux s hs t ht h he
    · rfl
    · exact (aux t ht s hs h he.symm).symm
  have hV : ∀ s ∈ K, ∀ t ∈ K, g s = g t → ψ s = ψ t := by
    have aux : ∀ s ∈ K, ∀ t ∈ K, s < t → g s = g t → ψ s = ψ t := by
      intro s hs t ht hst he
      have hgap := hsep s hs t ht hst he
      refine hψeq s t hst.le fun q hq1 hq2 => ?_
      rcases hq2.lt_or_eq with hq2 | hq2
      · have : (q : ℝ) ∈ Ioo s t ∩ K := ⟨⟨hq1, hq2⟩, hQK q.property⟩
        rw [hgap] at this; exact this
      · exact hQ'R q q.property.1 (hq2 ▸ ⟨ht, s, hs, hst, hgap⟩)
    intro s hs t ht he
    rcases lt_trichotomy s t with h | rfl | h
    · exact aux s hs t ht h he
    · rfl
    · exact (aux t ht s hs h he.symm).symm
  -- the arc
  choose sel hselK hsel using fun u : unitInterval => hsurj u u.property.1 u.property.2
  let f : unitInterval → X := fun u => g (sel u)
  have : CompactSpace K :=
    isCompact_iff_compactSpace.1 (isCompact_Icc.of_isClosed_subset hA.1 hA.2.1)
  let κ : K → unitInterval := fun s => ⟨ψ s, hψ0 s, hψ1 s⟩
  have hκ : Continuous κ := Continuous.subtype_mk ((hΨ.comp continuous_subtypeVal).congr
    fun s => by
      simp only [Function.comp_apply]
      exact hΨψ _ (hK01 s.property).1 (hK01 s.property).2) _
  have hκs : Surjective κ := fun u => ⟨⟨sel u, hselK u⟩, Subtype.ext (hsel u)⟩
  have hq : Topology.IsQuotientMap κ := hκ.isClosedMap.isQuotientMap hκ hκs
  have hfκ : f ∘ κ = g ∘ Subtype.val := funext fun s =>
    hW _ (hselK _) _ s.property (by rw [hsel])
  refine ⟨f, hq.continuous_iff.2 (hfκ ▸ hg.comp continuous_subtypeVal), ?_, ?_, ?_, ?_⟩
  · intro u v he
    exact Subtype.ext ((hsel u).symm.trans ((hV _ (hselK u) _ (hselK v) he).trans (hsel v)))
  · exact hW _ (hselK 0) 0 hK0 (by rw [hsel, hψ00]; rfl)
  · exact hW _ (hselK 1) 1 hK1 (by rw [hsel, hψ11]; rfl)
  · rintro _ ⟨u, rfl⟩
    exact ⟨sel u, hselK u, rfl⟩

end param

/-- **The arc theorem** (EXT-ARC): in a Hausdorff space, two distinct points joined by a path are
the end points of an arc (a topological embedding of `[0,1]`) contained in the image of the path. -/
theorem exists_arc [T2Space X] {x y : X} (γ : Path x y) (hxy : x ≠ y) :
    ∃ f : unitInterval → X, IsEmbedding f ∧ f 0 = x ∧ f 1 = y ∧ range f ⊆ range γ := by
  obtain ⟨K, hK⟩ := exists_minimal_adm γ.continuous_extend
  obtain ⟨f, hf, hinj, hf0, hf1, hfr⟩ := exists_injective hK.prop
    (fun s hs t ht hst he => Minimal.gap_of_eq hK hs ht hst he)
    (by rw [γ.extend_zero, γ.extend_one]; exact hxy) γ.continuous_extend
  refine ⟨f, (hf.isClosedEmbedding hinj).isEmbedding, by rw [hf0, γ.extend_zero],
    by rw [hf1, γ.extend_one], hfr.trans ?_⟩
  rw [← γ.extend_range]
  exact image_subset_range _ _

end TopologyByExample.DoubleMidset.Arc

end
end _Consolidated_005

-- Source: DoubleMidset/Classical/PeanoPath.lean
section _Consolidated_006

/-!
# Peano continua are locally path connected, part 2: paths as limits of chains

In a complete, uniformly locally connected metric space, points `a`, `b` closer than `δ₀` are
joined by a path staying within `2ε` of `a` (`exists_path_near`). The path is the limit of
refining chains: at stage `n` there are `2^{K_n}+1` points with consecutive points closer than
`δ_n`; each step is replaced by a `δ_{n+1}`-chain inside a preconnected set of radius `ε_n`,
padded to `2^k` steps. The path at `t` is the limit of the stage-`n` point with index
`⌊t·2^{K_n}⌋`.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/PeanoPath.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; numeric subtype
projections replaced by `.val`/`.property`; field docstrings added to `ULCData`; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.DoubleMidset.Peano

variable {X : Type*} [MetricSpace X]

/-- The data for the construction: radii `ε n` and step bounds `δ n ≤ ε n`. -/
structure ULCData (X : Type*) [MetricSpace X] where
  /-- Ball radii at each refinement stage. -/
  ε : ℕ → ℝ
  /-- Step bounds at each refinement stage. -/
  δ : ℕ → ℝ
  δpos : ∀ n, 0 < δ n
  δle : ∀ n, δ n ≤ ε n
  conn : ∀ n (a b : X), dist a b < δ n →
    ∃ C : Set X, IsPreconnected C ∧ a ∈ C ∧ b ∈ C ∧ C ⊆ ball a (ε n)

variable (P : ULCData X) (a b : X)

/-- A stage of the construction. -/
structure StageP (n K : ℕ) (g : ℕ → X) : Prop where
  zero : g 0 = a
  top : g (2 ^ K) = b
  step : ∀ i < 2 ^ K, dist (g i) (g (i + 1)) < P.δ n

theorem refine_stage {n K : ℕ} {g : ℕ → X} (h : StageP P a b n K g) :
    ∃ k, ∃ g' : ℕ → X, StageP P a b (n + 1) (K + k) g' ∧ (∀ i ≤ 2 ^ K, g' (i * 2 ^ k) = g i) ∧
      ∀ i < 2 ^ K, ∀ j ≤ 2 ^ k, dist (g i) (g' (i * 2 ^ k + j)) < P.ε n := by
  classical
  have : Nonempty X := ⟨a⟩
  have hch : ∀ i, i < 2 ^ K → ∃ (C : Set X) (m : ℕ) (c : ℕ → X), C ⊆ ball (g i) (P.ε n) ∧
      g (i + 1) ∈ C ∧ c 0 = g i ∧ c m = g (i + 1) ∧ (∀ j ≤ m, c j ∈ C) ∧
      ∀ j < m, dist (c j) (c (j + 1)) < P.δ (n + 1) := by
    intro i hi
    obtain ⟨C, hC, hiC, hi1C, hCsub⟩ := P.conn n _ _ (h.step i hi)
    obtain ⟨m, c, h0, hm, hcC, hstep⟩ := exists_chain hC (P.δpos (n + 1)) hiC hi1C
    exact ⟨C, m, c, hCsub, hi1C, h0, hm, hcC, hstep⟩
  choose! C m c hCsub hi1C hc0 hcm hcC hcstep using hch
  set M := (Finset.range (2 ^ K)).sup m
  have hmM : ∀ i < 2 ^ K, m i ≤ M := fun i hi => Finset.le_sup (Finset.mem_range.2 hi)
  set k := M + 1
  set L := 2 ^ k
  have hL : 0 < L := by positivity
  have hML : M < L - 1 := by
    have := Nat.lt_two_pow_self (n := M)
    have h2 : L = 2 * 2 ^ M := by simp [L, k, pow_succ, mul_comm]
    omega
  let d : ℕ → ℕ → X := fun i j => if j ≤ m i then c i j else g (i + 1)
  let g' : ℕ → X := fun p => if p / L < 2 ^ K then d (p / L) (p % L) else b
  have hdiv : ∀ i j, j < L → (i * L + j) / L = i ∧ (i * L + j) % L = j := fun i j hj => by
    constructor
    · rw [Nat.add_comm, Nat.add_mul_div_right _ _ hL, Nat.div_eq_of_lt hj, zero_add]
    · rw [Nat.add_comm, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hj]
  have hg'eq : ∀ i < 2 ^ K, ∀ j < L, g' (i * L + j) = d i j := fun i hi j hj => by
    simp only [g', (hdiv i j hj).1, (hdiv i j hj).2, hi, ite_true]
  have hd0 : ∀ i < 2 ^ K, d i 0 = g i := fun i hi => by simp [d, hc0 i hi]
  have hdlast : ∀ i < 2 ^ K, ∀ j, m i ≤ j → d i j = g (i + 1) := fun i hi j hj => by
    by_cases h' : j ≤ m i
    · have : j = m i := le_antisymm h' hj
      simp [d, this, hcm i hi]
    · simp [d, h']
  have hdC : ∀ i < 2 ^ K, ∀ j, d i j ∈ C i := fun i hi j => by
    by_cases h' : j ≤ m i
    · simp only [d, h', ite_true]; exact hcC i hi j h'
    · simp only [d, h', ite_false]; exact hi1C i hi
  have hcorner : ∀ i ≤ 2 ^ K, g' (i * L) = g i := fun i hi => by
    rcases hi.lt_or_eq with hi | rfl
    · rw [show i * L = i * L + 0 from rfl, hg'eq i hi 0 hL, hd0 i hi]
    · simp [g', Nat.mul_div_cancel _ hL, h.top]
  refine ⟨k, g', ⟨?_, ?_, ?_⟩, hcorner, ?_⟩
  · have := hcorner 0 (Nat.zero_le _)
    simpa [h.zero] using this
  · rw [pow_add]; exact (hcorner (2 ^ K) le_rfl).trans h.top
  · intro p hp
    have hpL : p / L < 2 ^ K := by
      rw [pow_add] at hp
      exact Nat.div_lt_of_lt_mul (by rwa [mul_comm] at hp)
    set i := p / L
    set j := p % L
    have hj : j < L := Nat.mod_lt _ hL
    have hp' : p = i * L + j := by rw [mul_comm]; exact (Nat.div_add_mod p L).symm
    rw [hp', hg'eq i hpL j hj]
    by_cases hj1 : j + 1 < L
    · rw [show i * L + j + 1 = i * L + (j + 1) by ring, hg'eq i hpL (j + 1) hj1]
      by_cases hjm : j < m i
      · have h1 : j ≤ m i := hjm.le
        have h2 : j + 1 ≤ m i := hjm
        simp only [d, h1, h2, ite_true]
        exact hcstep i hpL j hjm
      · rw [hdlast i hpL j (not_lt.1 hjm), hdlast i hpL (j + 1) (by omega), dist_self]
        exact P.δpos _
    · have hjL : j + 1 = L := by omega
      rw [show i * L + j + 1 = (i + 1) * L by rw [add_mul, one_mul, ← hjL]; ring,
        hcorner (i + 1) hpL, hdlast i hpL j (by have := hmM i hpL; omega), dist_self]
      exact P.δpos _
  · intro i hi j hj
    rcases hj.lt_or_eq with hj | rfl
    · rw [hg'eq i hi j hj, dist_comm]
      exact hCsub i hi (hdC i hi j)
    · rw [show i * L + L = (i + 1) * L by ring, hcorner (i + 1) hi, dist_comm]
      exact hCsub i hi (hi1C i hi)

/-- The refinement step packed with its properties. -/
noncomputable def nextStage (n : ℕ) (s : {p : ℕ × (ℕ → X) // StageP P a b n p.1 p.2}) :
    {q : ℕ × (ℕ → X) // ∃ k, q.1 = s.val.1 + k ∧ StageP P a b (n + 1) q.1 q.2 ∧
      (∀ i ≤ 2 ^ s.val.1, q.2 (i * 2 ^ k) = s.val.2 i) ∧
      ∀ i < 2 ^ s.val.1, ∀ j ≤ 2 ^ k, dist (s.val.2 i) (q.2 (i * 2 ^ k + j)) < P.ε n} :=
  let h := refine_stage P a b s.property
  ⟨(s.val.1 + h.choose, h.choose_spec.choose), h.choose, rfl, h.choose_spec.choose_spec.1,
    h.choose_spec.choose_spec.2.1, h.choose_spec.choose_spec.2.2⟩

/-- The sequence of stages. -/
noncomputable def stage (h0 : StageP P a b 0 0 (fun i => if i = 0 then a else b)) :
    (n : ℕ) → {p : ℕ × (ℕ → X) // StageP P a b n p.1 p.2}
  | 0 => ⟨(0, fun i => if i = 0 then a else b), h0⟩
  | n + 1 => ⟨(nextStage P a b n (stage h0 n)).val,
      (nextStage P a b n (stage h0 n)).property.choose_spec.2.1⟩

/-- **Paths from chains.** In a complete metric space with uniform local connectedness data
`P` (`ε n = ε / 2^(n+1)`), points closer than `δ 0` are joined by a path within `2ε` of `a`. -/
theorem exists_path_near [CompleteSpace X] {ε : ℝ} (hε : 0 < ε)
    (hPε : ∀ n, P.ε n = ε / 2 / 2 ^ n) (hab : dist a b < P.δ 0) :
    ∃ γ : Path a b, ∀ t, dist a (γ t) < 2 * ε := by
  classical
  have : Nonempty X := ⟨a⟩
  have h0 : StageP P a b 0 0 (fun i => if i = 0 then a else b) :=
    ⟨by simp, by simp, fun i hi => by
      have : i = 0 := by simpa using hi
      subst this; simpa using hab⟩
  let S := stage P a b h0
  let K : ℕ → ℕ := fun n => (S n).val.1
  let g : ℕ → ℕ → X := fun n => (S n).val.2
  have hS : ∀ n, StageP P a b n (K n) (g n) := fun n => (S n).property
  -- the relation between consecutive stages
  have hrel : ∀ n, ∃ k, K (n + 1) = K n + k ∧ (∀ i ≤ 2 ^ K n, g (n + 1) (i * 2 ^ k) = g n i) ∧
      ∀ i < 2 ^ K n, ∀ j ≤ 2 ^ k, dist (g n i) (g (n + 1) (i * 2 ^ k + j)) < P.ε n :=
    fun n => by
      obtain ⟨k, h1, -, h3, h4⟩ := (nextStage P a b n (S n)).property
      exact ⟨k, h1, h3, h4⟩
  choose k hk hkcorner hkloc using hrel
  -- indices
  let idx : ℕ → ℝ → ℕ := fun n t => ⌊t * 2 ^ K n⌋₊
  have hidx : ∀ n (t : unitInterval), idx n t ≤ 2 ^ K n := fun n t => by
    refine Nat.floor_le_of_le ?_
    have := t.property.2
    push_cast
    nlinarith [pow_pos (two_pos : (0 : ℝ) < 2) (K n)]
  have hidxsucc : ∀ n (t : unitInterval),
      idx (n + 1) t = idx n t * 2 ^ k n + idx (n + 1) t % 2 ^ k n
      ∧ idx (n + 1) t % 2 ^ k n ≤ 2 ^ k n := fun n t => by
    refine ⟨?_, (Nat.mod_lt _ (by positivity)).le⟩
    have h1 : idx (n + 1) t / 2 ^ k n = idx n t := by
      simp only [idx]
      rw [hk n, ← Nat.floor_div_natCast]
      congr 1
      push_cast
      rw [pow_add]
      field_simp
    conv_lhs => rw [← Nat.div_add_mod (idx (n + 1) t) (2 ^ k n), h1]
    ring
  let s : unitInterval → ℕ → X := fun t n => g n (idx n t)
  have hs : ∀ t n, dist (s t n) (s t (n + 1)) ≤ ε / 2 / 2 ^ n := fun t n => by
    obtain ⟨he, hle⟩ := hidxsucc n t
    simp only [s]
    rw [he]
    rcases (hidx n t).lt_or_eq with hlt | heq
    · rw [← hPε n]; exact (hkloc n _ hlt _ hle).le
    · -- `t = 1`: the index is the last one
      have : idx (n + 1) t % 2 ^ k n = 0 := by
        have h2 := hidx (n + 1) t
        rw [he, heq, hk n, pow_add] at h2
        omega
      rw [this, add_zero, heq, hkcorner n _ le_rfl, dist_self]
      positivity
  have hcauchy : ∀ t, CauchySeq (s t) := fun t => cauchySeq_of_le_geometric_two (hs t)
  let γf : unitInterval → X := fun t => limUnder atTop (s t)
  have hlim : ∀ t, Tendsto (s t) atTop (𝓝 (γf t)) := fun t => (hcauchy t).tendsto_limUnder
  have hnear : ∀ t n, dist (s t n) (γf t) ≤ ε / 2 ^ n := fun t n =>
    dist_le_of_le_geometric_two_of_tendsto (hs t) (hlim t) n
  -- continuity
  have hcont : Continuous γf := by
    refine Metric.uniformContinuous_iff.2 (fun η hη => ?_) |>.continuous
    obtain ⟨n, hn⟩ := exists_nat_gt (3 * ε / η)
    have hn' : 3 * ε / 2 ^ n < η := by
      have h2n : (n : ℝ) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
      rw [div_lt_iff₀ hη] at hn
      rw [div_lt_iff₀ (by positivity)]
      nlinarith
    have hp : (0 : ℝ) < 2 ^ K n := by positivity
    have key : ∀ u v : unitInterval, dist u v < 1 / 2 ^ K n → idx n u ≤ idx n v + 1 := by
      intro u v huv
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt] at huv
      refine Nat.le_of_lt_succ ((Nat.floor_lt' (by omega)).2 ?_)
      have e1 : ((u : ℝ)) * 2 ^ K n < (v : ℝ) * 2 ^ K n + 1 := by
        have := huv.2
        have : (u : ℝ) < v + 1 / 2 ^ K n := by linarith
        calc (u : ℝ) * 2 ^ K n < (v + 1 / 2 ^ K n) * 2 ^ K n := by gcongr
          _ = (v : ℝ) * 2 ^ K n + 1 := by field_simp
      have e2 := Nat.lt_floor_add_one ((v : ℝ) * 2 ^ K n)
      simp only [idx]
      push_cast
      linarith
    refine ⟨1 / 2 ^ K n, by positivity, fun {t t'} htt' => ?_⟩
    have hd : dist (s t n) (s t' n) ≤ ε / 2 ^ n := by
      have hdiff : idx n t ≤ idx n t' + 1 ∧ idx n t' ≤ idx n t + 1 :=
        ⟨key t t' htt', key t' t (by rwa [dist_comm])⟩
      have hstepb : ∀ i < 2 ^ K n, dist (g n i) (g n (i + 1)) ≤ ε / 2 ^ n := fun i hi => by
        have h1 := ((hS n).step i hi).le.trans (P.δle n)
        rw [hPε n] at h1
        refine h1.trans ?_
        rw [div_div]
        apply div_le_div_of_nonneg_left hε.le (by positivity)
        nlinarith [pow_pos (two_pos : (0:ℝ) < 2) n]
      change dist (g n (idx n t)) (g n (idx n t')) ≤ ε / 2 ^ n
      rcases lt_trichotomy (idx n t) (idx n t') with h | h | h
      · have e : idx n t' = idx n t + 1 := by omega
        have := hidx n t'
        rw [e]; exact hstepb _ (by omega)
      · rw [h, dist_self]; positivity
      · have e : idx n t = idx n t' + 1 := by omega
        have := hidx n t
        rw [e, dist_comm]; exact hstepb _ (by omega)
    calc dist (γf t) (γf t')
        ≤ dist (γf t) (s t n) + dist (s t n) (s t' n) + dist (s t' n) (γf t') :=
          dist_triangle4 _ _ _ _
      _ ≤ ε / 2 ^ n + ε / 2 ^ n + ε / 2 ^ n := by
          gcongr
          · rw [dist_comm]; exact hnear t n
          · exact hnear t' n
      _ = 3 * ε / 2 ^ n := by ring
      _ < η := hn'
  have hγ0 : γf 0 = a := by
    refine tendsto_nhds_unique (hlim 0) (tendsto_const_nhds.congr fun n => ?_)
    simp only [s, idx, Set.Icc.coe_zero, zero_mul, Nat.floor_zero]
    exact ((hS n).zero).symm
  have hγ1 : γf 1 = b := by
    refine tendsto_nhds_unique (hlim 1) (tendsto_const_nhds.congr fun n => ?_)
    simp only [s, idx, Set.Icc.coe_one, one_mul]
    rw [show ⌊(2 : ℝ) ^ K n⌋₊ = 2 ^ K n by exact_mod_cast Nat.floor_natCast (2 ^ K n)]
    exact ((hS n).top).symm
  refine ⟨⟨⟨γf, hcont⟩, hγ0, hγ1⟩, fun t => ?_⟩
  have h1 := hnear t 0
  simp only [pow_zero, div_one] at h1
  have h2 : dist a (s t 0) < ε := by
    have hK0 : K 0 = 0 := rfl
    have hle : ⌊(t : ℝ) * 2 ^ K 0⌋₊ ≤ 2 ^ K 0 := hidx 0 t
    have htop : g 0 (2 ^ K 0) = b := (hS 0).top
    change dist a (g 0 ⌊(t : ℝ) * 2 ^ K 0⌋₊) < ε
    rw [hK0, pow_zero, mul_one] at hle ⊢
    rw [hK0, pow_zero] at htop
    rcases Nat.le_one_iff_eq_zero_or_eq_one.1 hle with ht | ht
    · rw [ht, (hS 0).zero, dist_self]; exact hε
    · rw [ht, htop]
      refine lt_of_lt_of_le hab ((P.δle 0).trans ?_)
      rw [hPε 0]; simp only [pow_zero, div_one]; linarith
  calc dist a (γf t) ≤ dist a (s t 0) + dist (s t 0) (γf t) := dist_triangle _ _ _
    _ < ε + ε := by linarith
    _ = 2 * ε := by ring

end TopologyByExample.DoubleMidset.Peano

end
end _Consolidated_006

-- Source: DoubleMidset/Arc.lean
section _Consolidated_007

/-!
# Arcs and their real parametrizations

An arc is handled through a *real parametrization*: a continuous map `g : ℝ → X` which is
injective on `[0,1]` (`IsArcParam`). Its arc is `g '' [0,1]`. This file collects the operations
used throughout: passing between `IsArcBetween` and parametrizations, subarcs, reversal,
concatenation of two arcs meeting in a common end, and arcs joining points of a path connected
set (the arc theorem, `TopologyByExample.DoubleMidset.Arc.exists_arc`).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Arc.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; unused section
variables omitted via `omit ... in`; unused bound names prefixed with `_`; `congr 1; field_simp;
ring` rewritten as `exact congrArg g (by field_simp; ring)`; long lines wrapped to 100 columns; no
statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.DoubleMidset

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A real parametrization of an arc: continuous, and injective on `[0,1]`. -/
def IsArcParam (g : ℝ → X) : Prop := Continuous g ∧ InjOn g (Icc 0 1)

namespace IsArcParam

variable {g : ℝ → X}

theorem continuous (hg : IsArcParam g) : Continuous g := hg.1

theorem injOn (hg : IsArcParam g) : InjOn g (Icc 0 1) := hg.2

theorem isCompact_image (hg : IsArcParam g) {s t : ℝ} : IsCompact (g '' Icc s t) :=
  isCompact_Icc.image hg.1

theorem isConnected_image (hg : IsArcParam g) {s t : ℝ} (hst : s ≤ t) :
    IsConnected (g '' Icc s t) :=
  (isConnected_Icc hst).image _ hg.1.continuousOn

theorem isPreconnected_image (hg : IsArcParam g) {s t : ℝ} : IsPreconnected (g '' Icc s t) :=
  isPreconnected_Icc.image _ hg.1.continuousOn

theorem isPreconnected_image_Ioo (hg : IsArcParam g) {s t : ℝ} :
    IsPreconnected (g '' Ioo s t) :=
  isPreconnected_Ioo.image _ hg.1.continuousOn

theorem isPreconnected_image_Ico (hg : IsArcParam g) {s t : ℝ} :
    IsPreconnected (g '' Ico s t) :=
  isPreconnected_Ico.image _ hg.1.continuousOn

theorem isPreconnected_image_Ioc (hg : IsArcParam g) {s t : ℝ} :
    IsPreconnected (g '' Ioc s t) :=
  isPreconnected_Ioc.image _ hg.1.continuousOn

theorem ne (hg : IsArcParam g) : g 0 ≠ g 1 := fun h =>
  zero_ne_one (hg.2 (left_mem_Icc.2 zero_le_one) (right_mem_Icc.2 zero_le_one) h)

theorem eq_iff (hg : IsArcParam g) {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    g s = g t ↔ s = t :=
  ⟨fun h => hg.2 hs ht h, fun h => h ▸ rfl⟩

/-- The arc of a parametrization, as an arc between its ends. -/
theorem isArcBetween [T2Space X] (hg : IsArcParam g) :
    IsArcBetween (g '' Icc 0 1) (g 0) (g 1) := by
  refine ⟨fun x => g x, ?_, ?_, rfl, rfl⟩
  · have hc : Continuous fun x : unitInterval => g x := hg.1.comp continuous_subtypeVal
    exact (hc.isClosedEmbedding fun x y h => Subtype.ext (hg.2 x.property y.property h)).isEmbedding
  · ext x; constructor
    · rintro ⟨y, rfl⟩; exact ⟨y, y.property, rfl⟩
    · rintro ⟨y, hy, rfl⟩; exact ⟨⟨y, hy⟩, rfl⟩

/-- The reversed parametrization. -/
theorem symm (hg : IsArcParam g) : IsArcParam fun t => g (1 - t) := by
  refine ⟨hg.1.comp (continuous_const.sub continuous_id), fun s hs t ht h => ?_⟩
  have h1 : (1 - s) ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.2], by linarith [hs.1]⟩
  have h2 : (1 - t) ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have := hg.2 h1 h2 h
  linarith

omit [TopologicalSpace X] in
theorem symm_image (g : ℝ → X) : (fun t => g (1 - t)) '' Icc 0 1 = g '' Icc 0 1 := by
  ext x; constructor
  · rintro ⟨t, ht, rfl⟩; exact ⟨1 - t, ⟨by linarith [ht.2], by linarith [ht.1]⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩; exact ⟨1 - t, ⟨by linarith [ht.2], by linarith [ht.1]⟩, by simp⟩

/-- The affine reparametrization of the subarc `g '' [s, t]`. -/
theorem sub (hg : IsArcParam g) {s t : ℝ} (hs : 0 ≤ s) (hst : s < t) (ht : t ≤ 1) :
    IsArcParam fun u => g (s + u * (t - s)) := by
  refine ⟨hg.1.comp (continuous_const.add (continuous_id.mul continuous_const)),
    fun a ha b hb h => ?_⟩
  have hts : 0 < t - s := by linarith
  have hmem : ∀ c ∈ Icc (0 : ℝ) 1, s + c * (t - s) ∈ Icc (0 : ℝ) 1 := fun c hc =>
    ⟨by nlinarith [hc.1], by nlinarith [hc.2]⟩
  have := hg.2 (hmem a ha) (hmem b hb) h
  have : (a - b) * (t - s) = 0 := by linarith
  rcases mul_eq_zero.1 this with h1 | h1
  · linarith
  · linarith

omit [TopologicalSpace X] in
theorem sub_image (g : ℝ → X) {s t : ℝ} (hst : s ≤ t) :
    (fun u => g (s + u * (t - s))) '' Icc 0 1 = g '' Icc s t := by
  ext x; constructor
  · rintro ⟨u, hu, rfl⟩
    exact ⟨_, ⟨by nlinarith [hu.1], by nlinarith [hu.2]⟩, rfl⟩
  · rintro ⟨v, hv, rfl⟩
    rcases eq_or_lt_of_le hst with h | h
    · subst h
      refine ⟨0, ⟨le_rfl, zero_le_one⟩, ?_⟩
      have : v = s := le_antisymm hv.2 hv.1
      simp [this]
    · refine ⟨(v - s) / (t - s), ⟨div_nonneg (by linarith [hv.1]) (by linarith),
        (div_le_one (by linarith)).2 (by linarith [hv.2])⟩, ?_⟩
      exact congrArg g (by field_simp; ring)

end IsArcParam

/-- Every arc between `p` and `q` has a real parametrization. -/
theorem IsArcBetween.exists_param {A : Set X} {p q : X} (h : IsArcBetween A p q) :
    ∃ g : ℝ → X, IsArcParam g ∧ g '' Icc 0 1 = A ∧ g 0 = p ∧ g 1 = q := by
  obtain ⟨f, hf, rfl, rfl, rfl⟩ := h
  refine ⟨fun t => f (projIcc 0 1 zero_le_one t), ⟨hf.continuous.comp continuous_projIcc,
    fun s hs t ht hst => ?_⟩, ?_, ?_, ?_⟩
  · have := hf.injective hst
    rw [projIcc_of_mem _ hs, projIcc_of_mem _ ht] at this
    exact congrArg Subtype.val this
  · ext x; constructor
    · rintro ⟨t, -, rfl⟩; exact ⟨_, rfl⟩
    · rintro ⟨y, rfl⟩; exact ⟨y, y.property, by simp [projIcc_of_mem _ y.property]⟩
  · simp only [projIcc_left]; rfl
  · simp only [projIcc_right]; rfl

theorem isArcBetween_iff [T2Space X] {A : Set X} {p q : X} :
    IsArcBetween A p q ↔ ∃ g : ℝ → X, IsArcParam g ∧ g '' Icc 0 1 = A ∧ g 0 = p ∧ g 1 = q :=
  ⟨IsArcBetween.exists_param, fun ⟨_g, hg, hA, hp, hq⟩ => hA ▸ hp ▸ hq ▸ hg.isArcBetween⟩

theorem IsArcBetween.isArc {A : Set X} {p q : X} (h : IsArcBetween A p q) : IsArc A := by
  obtain ⟨f, hf, rfl, -, -⟩ := h
  exact ⟨(hf.toHomeomorph).symm⟩

theorem IsArcBetween.symm [T2Space X] {A : Set X} {p q : X} (h : IsArcBetween A p q) :
    IsArcBetween A q p := by
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := h.exists_param
  have := hg.symm.isArcBetween
  simpa [IsArcParam.symm_image] using this

theorem IsArcBetween.ne {A : Set X} {p q : X} (h : IsArcBetween A p q) : p ≠ q := by
  obtain ⟨g, hg, -, rfl, rfl⟩ := h.exists_param
  exact hg.ne

theorem IsArcBetween.left_mem {A : Set X} {p q : X} (h : IsArcBetween A p q) : p ∈ A := by
  obtain ⟨f, -, rfl, rfl, -⟩ := h; exact ⟨0, rfl⟩

theorem IsArcBetween.right_mem {A : Set X} {p q : X} (h : IsArcBetween A p q) : q ∈ A := by
  obtain ⟨f, -, rfl, -, rfl⟩ := h; exact ⟨1, rfl⟩

theorem IsArcBetween.isCompact {A : Set X} {p q : X} (h : IsArcBetween A p q) : IsCompact A := by
  obtain ⟨f, hf, rfl, -, -⟩ := h; exact isCompact_range hf.continuous

theorem IsArcBetween.isConnected {A : Set X} {p q : X} (h : IsArcBetween A p q) :
    IsConnected A := by
  obtain ⟨f, hf, rfl, -, -⟩ := h; exact isConnected_range hf.continuous

theorem IsArc.exists_isArcBetween {A : Set X} (h : IsArc A) : ∃ p q, IsArcBetween A p q := by
  obtain ⟨e⟩ := h
  refine ⟨e.symm 0, e.symm 1, fun t => (e.symm t : X), ?_, ?_, rfl, rfl⟩
  · exact IsEmbedding.subtypeVal.comp e.symm.isEmbedding
  · ext x; constructor
    · rintro ⟨t, rfl⟩; exact (e.symm t).property
    · intro hx; exact ⟨e ⟨x, hx⟩, by simp⟩

section Concat

variable {g h : ℝ → X}

/-- The concatenation of two parametrizations with `g 1 = h 0`. -/
noncomputable def concat (g h : ℝ → X) (t : ℝ) : X :=
  if t ≤ 1 / 2 then g (2 * t) else h (2 * t - 1)

omit [TopologicalSpace X] in
theorem concat_of_le {t : ℝ} (ht : t ≤ 1 / 2) : concat g h t = g (2 * t) := ite_eq_left ht

omit [TopologicalSpace X] in
theorem concat_of_lt {t : ℝ} (ht : 1 / 2 < t) : concat g h t = h (2 * t - 1) :=
  ite_eq_right (not_le.2 ht)

theorem continuous_concat (hg : Continuous g) (hh : Continuous h) (h1 : g 1 = h 0) :
    Continuous (concat g h) := by
  refine Continuous.if_le (hg.comp (continuous_const.mul continuous_id))
    (hh.comp ((continuous_const.mul continuous_id).sub continuous_const)) continuous_id
    continuous_const fun t ht => ?_
  rw [ht]; norm_num [h1]

omit [TopologicalSpace X] in
theorem concat_image (h1 : g 1 = h 0) :
    concat g h '' Icc 0 1 = g '' Icc 0 1 ∪ h '' Icc 0 1 := by
  ext x; constructor
  · rintro ⟨t, ht, rfl⟩
    by_cases h2 : t ≤ 1 / 2
    · left; rw [concat_of_le h2]; exact ⟨_, ⟨by linarith [ht.1], by linarith⟩, rfl⟩
    · right; rw [concat_of_lt (not_le.1 h2)]
      exact ⟨_, ⟨by linarith [not_le.1 h2], by linarith [ht.2]⟩, rfl⟩
  · rintro (⟨t, ht, rfl⟩ | ⟨t, ht, rfl⟩)
    · refine ⟨t / 2, ⟨by linarith [ht.1], by linarith [ht.2]⟩, ?_⟩
      rw [concat_of_le (by linarith [ht.2])]; congr 1; ring
    · rcases eq_or_lt_of_le ht.1 with h0 | h0
      · subst h0
        refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        rw [concat_of_le le_rfl]; norm_num [h1]
      · refine ⟨(t + 1) / 2, ⟨by linarith [ht.1], by linarith [ht.2]⟩, ?_⟩
        rw [concat_of_lt (by linarith)]; congr 1; ring

/-- Two arcs meeting only in a common end form an arc. -/
theorem IsArcParam.concat (hg : IsArcParam g) (hh : IsArcParam h) (h1 : g 1 = h 0)
    (hmeet : g '' Icc 0 1 ∩ h '' Icc 0 1 ⊆ {g 1}) :
    IsArcParam (TopologyByExample.DoubleMidset.concat g h) := by
  refine ⟨continuous_concat hg.1 hh.1 h1, fun s hs t ht hst => ?_⟩
  have key : ∀ s t : ℝ, s ∈ Icc (0 : ℝ) 1 → t ∈ Icc (0 : ℝ) 1 → s ≤ 1 / 2 → 1 / 2 < t →
      TopologyByExample.DoubleMidset.concat g h s =
        TopologyByExample.DoubleMidset.concat g h t → False := by
    intro s t hs ht h2 h3 he
    rw [concat_of_le h2, concat_of_lt h3] at he
    have hm : g (2 * s) ∈ g '' Icc 0 1 ∩ h '' Icc 0 1 :=
      ⟨⟨_, ⟨by linarith [hs.1], by linarith⟩, rfl⟩,
        ⟨_, ⟨by linarith, by linarith [ht.2]⟩, he.symm⟩⟩
    have hgs := hmeet hm
    rw [mem_singleton_iff] at hgs
    have e1 : 2 * s = 1 := hg.2 ⟨by linarith [hs.1], by linarith⟩
      ⟨zero_le_one, le_rfl⟩ hgs
    have e2 : 2 * t - 1 = 0 := hh.2 ⟨by linarith, by linarith [ht.2]⟩
      ⟨le_rfl, zero_le_one⟩ (by rw [← he, hgs, h1])
    linarith
  by_cases h2 : s ≤ 1 / 2 <;> by_cases h3 : t ≤ 1 / 2
  · rw [concat_of_le h2, concat_of_le h3] at hst
    have := hg.2 ⟨by linarith [hs.1], by linarith⟩ ⟨by linarith [ht.1], by linarith⟩ hst
    linarith
  · exact (key s t hs ht h2 (not_le.1 h3) hst).elim
  · exact (key t s ht hs h3 (not_le.1 h2) hst.symm).elim
  · rw [concat_of_lt (not_le.1 h2), concat_of_lt (not_le.1 h3)] at hst
    have := hh.2 ⟨by linarith [not_le.1 h2], by linarith [hs.2]⟩
      ⟨by linarith [not_le.1 h3], by linarith [ht.2]⟩ hst
    linarith

omit [TopologicalSpace X] in
theorem concat_zero : TopologyByExample.DoubleMidset.concat g h 0 = g 0 := by
  rw [concat_of_le (by norm_num)]; norm_num

omit [TopologicalSpace X] in
theorem concat_one : TopologyByExample.DoubleMidset.concat g h 1 = h 1 := by
  rw [concat_of_lt (by norm_num)]; norm_num

end Concat

/-- Two arcs `A` from `p` to `q` and `B` from `q` to `r` meeting only in `q` form an arc from
`p` to `r`. -/
theorem IsArcBetween.union [T2Space X] {A B : Set X} {p q r : X} (hA : IsArcBetween A p q)
    (hB : IsArcBetween B q r) (hAB : A ∩ B ⊆ {q}) : IsArcBetween (A ∪ B) p r := by
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := hA.exists_param
  obtain ⟨h, hh, rfl, hq, rfl⟩ := hB.exists_param
  have := (hg.concat hh hq.symm hAB).isArcBetween
  rwa [concat_image hq.symm, concat_zero, concat_one] at this

/-- **The arc theorem**, for sets: two distinct points of a path connected set in a Hausdorff
space are the ends of an arc contained in it. -/
theorem exists_isArcBetween_of_joinedIn [T2Space X] {S : Set X} {p q : X} (h : JoinedIn S p q)
    (hpq : p ≠ q) : ∃ A, IsArcBetween A p q ∧ A ⊆ S := by
  obtain ⟨f, hf, h0, h1, hr⟩ := Arc.exists_arc h.somePath hpq
  refine ⟨range f, ⟨f, hf, rfl, h0, h1⟩, hr.trans ?_⟩
  rintro _ ⟨t, rfl⟩; exact h.somePath_mem t

end TopologyByExample.DoubleMidset

end
end _Consolidated_007

-- Source: DoubleMidset/Classical/PeanoLPC.lean
section _Consolidated_008

/-!
# Peano continua are locally path connected, part 3

A compact, locally connected metrizable space is locally path connected
(`locallyPathConnectedSpace_of_compact`). Consequently every quasi-Peano subspace is locally
path connected (`IsQuasiPeano.locallyPathConnectedSpace`), and so is every Peano continuum.

This is the classical theorem that Peano continua are locally path connected (in the article it
is used through the Hahn–Mazurkiewicz theorem); Hahn–Mazurkiewicz itself is not needed.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Classical/PeanoLPC.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; no statement of
the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.DoubleMidset.Peano

/-- **Uniform local path connectedness.** In a compact, locally connected metric space, points
closer than some `δ` are joined by a path within `2ε` of the first point. -/
theorem exists_path_ball {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyConnectedSpace X]
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ a b : X, dist a b < δ → ∃ γ : Path a b, ∀ t, dist a (γ t) < 2 * ε := by
  have hpos : ∀ n : ℕ, 0 < ε / 2 / 2 ^ n := fun n => by positivity
  choose δ' hδ' hconn using fun n => ulc_of_compact (X := X) (hpos n)
  let P : ULCData X :=
    { ε := fun n => ε / 2 / 2 ^ n
      δ := fun n => min (δ' n) (ε / 2 / 2 ^ n)
      δpos := fun n => lt_min (hδ' n) (hpos n)
      δle := fun n => min_le_right _ _
      conn := fun n a b h => hconn n a b (lt_of_lt_of_le h (min_le_left _ _)) }
  exact ⟨P.δ 0, P.δpos 0, fun a b hab => exists_path_near P a b hε (fun n => rfl) hab⟩

theorem locallyPathConnectedSpace_of_compact_metric {X : Type*} [MetricSpace X] [CompactSpace X]
    [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hU
  rw [Metric.isOpen_iff]
  intro y hy
  have hyU : y ∈ U := pathComponentIn_subset hy
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hU y hyU
  obtain ⟨δ, hδ, hpath⟩ := exists_path_ball (X := X) (half_pos hr)
  refine ⟨δ, hδ, fun z hz => ?_⟩
  rw [mem_ball, dist_comm] at hz
  obtain ⟨γ, hγ⟩ := hpath y z hz
  have hyz : z ∈ pathComponentIn U y :=
    ⟨γ, fun t => hrU (by rw [mem_ball, dist_comm]; linarith [hγ t])⟩
  rwa [pathComponentIn_congr hy] at hyz

/-- **Compact, locally connected metrizable spaces are locally path connected.** -/
theorem locallyPathConnectedSpace_of_compact {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [LocallyConnectedSpace X] : LocallyPathConnectedSpace X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  exact locallyPathConnectedSpace_of_compact_metric

end TopologyByExample.DoubleMidset.Peano

end
end _Consolidated_008

-- Source: DoubleMidset/Circle.lean
section _Consolidated_009

/-!
# Simple closed curves

* `IsSimpleClosedCurve.exists_param`: a simple closed curve `C` is `c '' [0,1]` for a continuous
  `c : ℝ → X` of period one, injective on `[0,1)`.
* `isSimpleClosedCurve_union`: two arcs with the same ends that meet only in their ends form a
  simple closed curve.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Circle.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Real

namespace TopologyByExample.DoubleMidset

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The standard parametrization `t ↦ e⁻¹(exp(2πit))` of a simple closed curve. -/
theorem IsSimpleClosedCurve.exists_param {C : Set X} (hC : IsSimpleClosedCurve C) :
    ∃ c : ℝ → X, Continuous c ∧ (∀ t, c (t + 1) = c t) ∧ InjOn c (Ico 0 1) ∧
      c '' Icc 0 1 = C ∧ c '' Ico 0 1 = C := by
  obtain ⟨e⟩ := hC
  let c : ℝ → X := fun t => (e.symm (Circle.exp (2 * π * t)) : X)
  have hc : Continuous c :=
    continuous_subtypeVal.comp (e.symm.continuous.comp
      (Circle.exp.continuous.comp (continuous_const.mul continuous_id)))
  have hper : ∀ t, c (t + 1) = c t := fun t => by
    simp only [c, mul_add, mul_one, Circle.exp_add_two_pi]
  have hinj : InjOn c (Ico 0 1) := by
    intro s hs t ht hst
    have h1 : Circle.exp (2 * π * s) = Circle.exp (2 * π * t) :=
      e.symm.injective (Subtype.ext hst)
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h1
    have hpi : 0 < π := pi_pos
    have hm' : s - t = m := by
      have : 2 * π * (s - t) = 2 * π * m := by linarith
      exact mul_left_cancel₀ (by positivity) this
    have h2 : (m : ℝ) < 1 := by linarith [hs.2, ht.1]
    have h3 : (-1 : ℝ) < m := by linarith [hs.1, ht.2]
    have : m = 0 := by
      have := Int.cast_lt.1 (show (m : ℝ) < ((1 : ℤ) : ℝ) by simpa using h2)
      have := Int.cast_lt.1 (show ((-1 : ℤ) : ℝ) < (m : ℝ) by simpa using h3)
      omega
    subst this
    simp at hm'; linarith
  have hsurj : ∀ x ∈ C, ∃ t ∈ Ico (0 : ℝ) 1, c t = x := by
    intro x hx
    set z := e ⟨x, hx⟩
    have hpi : 0 < π := pi_pos
    have harg := Complex.arg_le_pi (z : ℂ)
    have harg' := Complex.neg_pi_lt_arg (z : ℂ)
    by_cases h0 : 0 ≤ Complex.arg (z : ℂ)
    · rcases eq_or_lt_of_le harg with hpi' | hlt
      · refine ⟨1 / 2, ⟨by norm_num, by norm_num⟩, ?_⟩
        have : Circle.exp (2 * π * (1 / 2)) = z := by
          rw [← Circle.exp_arg z, hpi']; ring_nf
        simp only [c, this, z, Homeomorph.symm_apply_apply]
      · refine ⟨Complex.arg z / (2 * π), ⟨by positivity, by
          rw [div_lt_one (by positivity)]; linarith⟩, ?_⟩
        have : Circle.exp (2 * π * (Complex.arg z / (2 * π))) = z := by
          rw [mul_div_cancel₀ _ (by positivity), Circle.exp_arg]
        simp only [c, this, z, Homeomorph.symm_apply_apply]
    · refine ⟨Complex.arg z / (2 * π) + 1, ⟨?_, ?_⟩, ?_⟩
      · have : -1 / 2 < Complex.arg z / (2 * π) := by
          rw [lt_div_iff₀ (by positivity)]; linarith
        linarith
      · have : Complex.arg z / (2 * π) < 0 := div_neg_of_neg_of_pos (not_le.1 h0) (by positivity)
        linarith
      · have : Circle.exp (2 * π * (Complex.arg z / (2 * π) + 1)) = z := by
          rw [mul_add, mul_div_cancel₀ _ (by positivity), mul_one, Circle.exp_add_two_pi,
            Circle.exp_arg]
        simp only [c, this, z, Homeomorph.symm_apply_apply]
  have hrange : ∀ t, c t ∈ C := fun t => (e.symm _).property
  have hIco : c '' Ico 0 1 = C := by
    refine Subset.antisymm (by rintro _ ⟨t, -, rfl⟩; exact hrange t) fun x hx => ?_
    obtain ⟨t, ht, rfl⟩ := hsurj x hx
    exact ⟨t, ht, rfl⟩
  refine ⟨c, hc, hper, hinj, Subset.antisymm (by rintro _ ⟨t, -, rfl⟩; exact hrange t) ?_, hIco⟩
  rw [← hIco]; exact image_mono Ico_subset_Icc_self

section Union

variable [T2Space X] {a b : ℝ → X}

private theorem circle_re_sq (z : Circle) : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
  have := Circle.normSq_coe z
  rw [Complex.normSq_apply] at this; nlinarith

private theorem circle_re_mem (z : Circle) : (z : ℂ).re ∈ Icc (-1 : ℝ) 1 := by
  have := circle_re_sq z
  constructor <;> nlinarith [sq_nonneg (z : ℂ).im, sq_nonneg ((z : ℂ).re + 1),
    sq_nonneg ((z : ℂ).re - 1)]

private theorem arccos_div_mem (x : ℝ) : arccos x / π ∈ Icc (0 : ℝ) 1 :=
  ⟨div_nonneg (arccos_nonneg x) pi_pos.le, (div_le_one pi_pos).2 (arccos_le_pi x)⟩

/-- The loop through two arcs with common ends. -/
noncomputable def twoArcLoop (a b : ℝ → X) (z : Circle) : X :=
  if (0 : ℝ) ≤ (z : ℂ).im then a (arccos (z : ℂ).re / π) else b (arccos (z : ℂ).re / π)

private theorem circle_eq_of (z w : Circle) (hre : (z : ℂ).re = (w : ℂ).re)
    (him : 0 ≤ (z : ℂ).im ∧ 0 ≤ (w : ℂ).im ∨ (z : ℂ).im ≤ 0 ∧ (w : ℂ).im ≤ 0) : z = w := by
  have h1 := circle_re_sq z
  have h2 := circle_re_sq w
  have : (z : ℂ).im ^ 2 = (w : ℂ).im ^ 2 := by rw [hre] at h1; linarith
  have him' : (z : ℂ).im = (w : ℂ).im := by
    rcases him with ⟨hz, hw⟩ | ⟨hz, hw⟩
    · exact (sq_eq_sq₀ hz hw).1 this
    · have := (sq_eq_sq₀ (neg_nonneg.2 hz) (neg_nonneg.2 hw)).1 (by simpa using this)
      linarith
  exact Circle.coe_injective (Complex.ext hre him')

private theorem im_eq_zero_of (z : Circle) (h : (z : ℂ).re = 1 ∨ (z : ℂ).re = -1) :
    (z : ℂ).im = 0 := by
  have := circle_re_sq z
  rcases h with h | h <;> rw [h] at this <;> nlinarith [sq_nonneg (z : ℂ).im]

theorem isSimpleClosedCurve_union (ha : IsArcParam a) (hb : IsArcParam b) (h0 : a 0 = b 0)
    (h1 : a 1 = b 1) (hmeet : a '' Icc 0 1 ∩ b '' Icc 0 1 ⊆ {a 0, a 1}) :
    IsSimpleClosedCurve (a '' Icc 0 1 ∪ b '' Icc 0 1) := by
  have hpi : 0 < π := pi_pos
  have hcont : Continuous (twoArcLoop a b) := by
    refine Continuous.if_le ?_ ?_ continuous_const
      (Complex.continuous_im.comp continuous_subtypeVal) fun z hz => ?_
    · exact ha.1.comp ((continuous_arccos.comp (Complex.continuous_re.comp
        continuous_subtypeVal)).div_const _)
    · exact hb.1.comp ((continuous_arccos.comp (Complex.continuous_re.comp
        continuous_subtypeVal)).div_const _)
    · have := circle_re_sq z
      rw [← hz] at this
      have hre : (z : ℂ).re = 1 ∨ (z : ℂ).re = -1 := by
        have : ((z : ℂ).re - 1) * ((z : ℂ).re + 1) = 0 := by nlinarith
        rcases mul_eq_zero.1 this with h | h
        · left; linarith
        · right; linarith
      rcases hre with h | h
      · rw [h, arccos_one, zero_div, h0]
      · rw [h, arccos_neg_one, div_self hpi.ne', h1]
  -- the value at a point of the closed upper / lower half
  have hupper : ∀ z : Circle, 0 ≤ (z : ℂ).im → twoArcLoop a b z = a (arccos (z : ℂ).re / π) :=
    fun z hz => ite_eq_left hz
  have hlower : ∀ z : Circle, (z : ℂ).im < 0 →
      twoArcLoop a b z = b (arccos (z : ℂ).re / π) := fun z hz => ite_eq_right (not_le.2 hz)
  have hre_of : ∀ z : Circle, arccos (z : ℂ).re / π = 0 → (z : ℂ).re = 1 := by
    intro z hz
    have : arccos (z : ℂ).re = 0 := by
      rcases div_eq_zero_iff.1 hz with h | h
      · exact h
      · exact absurd h hpi.ne'
    rw [← cos_arccos (circle_re_mem z).1 (circle_re_mem z).2, this, cos_zero]
  have hre_of' : ∀ z : Circle, arccos (z : ℂ).re / π = 1 → (z : ℂ).re = -1 := by
    intro z hz
    have : arccos (z : ℂ).re = π := by
      rw [div_eq_one_iff_eq hpi.ne'] at hz; exact hz
    rw [← cos_arccos (circle_re_mem z).1 (circle_re_mem z).2, this, cos_pi]
  have hinj : Injective (twoArcLoop a b) := by
    intro z w hzw
    have hinj_re : ∀ z w : Circle, arccos (z : ℂ).re / π = arccos (w : ℂ).re / π →
        (z : ℂ).re = (w : ℂ).re := by
      intro z w h
      have : arccos (z : ℂ).re = arccos (w : ℂ).re := by
        field_simp at h; linarith
      exact arccos_injOn (circle_re_mem z) (circle_re_mem w) this
    -- the mixed case: a point of `a` equal to a point of `b` is a common end
    have mixed : ∀ z w : Circle, 0 ≤ (z : ℂ).im → (w : ℂ).im < 0 →
        a (arccos (z : ℂ).re / π) = b (arccos (w : ℂ).re / π) → False := by
      intro z w hz hw he
      have hm : a (arccos (z : ℂ).re / π) ∈ a '' Icc 0 1 ∩ b '' Icc 0 1 :=
        ⟨⟨_, arccos_div_mem _, rfl⟩, ⟨_, arccos_div_mem _, he.symm⟩⟩
      rcases hmeet hm with h | h
      · have hw0 : arccos (w : ℂ).re / π = 0 :=
          hb.2 (arccos_div_mem _) ⟨le_rfl, zero_le_one⟩ (by rw [← he, h, h0])
        have := im_eq_zero_of w (Or.inl (hre_of w hw0))
        linarith
      · have hw1 : arccos (w : ℂ).re / π = 1 :=
          hb.2 (arccos_div_mem _) ⟨zero_le_one, le_rfl⟩ (by rw [← he, h, h1])
        have := im_eq_zero_of w (Or.inr (hre_of' w hw1))
        linarith
    by_cases hz : 0 ≤ (z : ℂ).im <;> by_cases hw : 0 ≤ (w : ℂ).im
    · rw [hupper z hz, hupper w hw] at hzw
      exact circle_eq_of z w (hinj_re z w (ha.2 (arccos_div_mem _) (arccos_div_mem _) hzw))
        (Or.inl ⟨hz, hw⟩)
    · rw [hupper z hz, hlower w (not_le.1 hw)] at hzw
      exact (mixed z w hz (not_le.1 hw) hzw).elim
    · rw [hlower z (not_le.1 hz), hupper w hw] at hzw
      exact (mixed w z hw (not_le.1 hz) hzw.symm).elim
    · rw [hlower z (not_le.1 hz), hlower w (not_le.1 hw)] at hzw
      exact circle_eq_of z w (hinj_re z w (hb.2 (arccos_div_mem _) (arccos_div_mem _) hzw))
        (Or.inr ⟨(not_le.1 hz).le, (not_le.1 hw).le⟩)
  have hrange : range (twoArcLoop a b) = a '' Icc 0 1 ∪ b '' Icc 0 1 := by
    apply Subset.antisymm
    · rintro _ ⟨z, rfl⟩
      by_cases hz : 0 ≤ (z : ℂ).im
      · rw [hupper z hz]; exact Or.inl ⟨_, arccos_div_mem _, rfl⟩
      · rw [hlower z (not_le.1 hz)]; exact Or.inr ⟨_, arccos_div_mem _, rfl⟩
    · rintro _ (⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩)
      · refine ⟨Circle.exp (π * s), ?_⟩
        have him : 0 ≤ ((Circle.exp (π * s) : Circle) : ℂ).im := by
          rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
          exact sin_nonneg_of_nonneg_of_le_pi (by nlinarith [hs.1]) (by nlinarith [hs.2])
        rw [hupper _ him, Circle.coe_exp, Complex.exp_ofReal_mul_I_re,
          arccos_cos (by nlinarith [hs.1]) (by nlinarith [hs.2]), mul_div_cancel_left₀ _ hpi.ne']
      · refine ⟨Circle.exp (-(π * s)), ?_⟩
        have hre : ((Circle.exp (-(π * s)) : Circle) : ℂ).re = cos (π * s) := by
          rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, cos_neg]
        by_cases him : 0 ≤ ((Circle.exp (-(π * s)) : Circle) : ℂ).im
        · rw [hupper _ him, hre, arccos_cos (by nlinarith [hs.1]) (by nlinarith [hs.2]),
            mul_div_cancel_left₀ _ hpi.ne']
          -- here `sin (π s) = 0`, so `s` is an end
          have hsin : sin (π * s) = 0 := by
            have h2 : ((Circle.exp (-(π * s)) : Circle) : ℂ).im = - sin (π * s) := by
              rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im, sin_neg]
            have h3 : 0 ≤ sin (π * s) :=
              sin_nonneg_of_nonneg_of_le_pi (by nlinarith [hs.1]) (by nlinarith [hs.2])
            linarith
          rcases eq_or_lt_of_le hs.1 with h | h
          · subst h; exact h0
          rcases eq_or_lt_of_le hs.2 with h' | h'
          · subst h'; exact h1
          · exact absurd hsin (sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)).ne'
        · rw [hlower _ (not_le.1 him), hre, arccos_cos (by nlinarith [hs.1]) (by nlinarith [hs.2]),
            mul_div_cancel_left₀ _ hpi.ne']
  have hemb : IsEmbedding (twoArcLoop a b) := (hcont.isClosedEmbedding hinj).isEmbedding
  rw [← hrange]
  exact ⟨(hemb.toHomeomorph).symm⟩

end Union

end TopologyByExample.DoubleMidset

end
end _Consolidated_009

-- Source: DoubleMidset/Dendrite.lean
section _Consolidated_010

/-!
# Dendrites: arcs, uniqueness of arcs, separation (Fact 2.3, Lemma 2.4)

In a compact, connected, locally connected metric space every two distinct points of an open
connected set are joined by an arc inside it. If moreover the space contains no simple closed
curve, the arc between two points is unique (`arc_unique`); we write `seg p q` for it (and
`seg p p = {p}`). From uniqueness:

* Lemma 2.4 (`sides_separate`): the two sides of an interior point `y` of an arc lie in
  different components of `X \ {y}`; so `y` has order at least two, and the center of a simple
  triod has order at least three.
* Fact 2.3 (D1) `seg_subset`: an arc between two points of a connected set lies in it, so
  connected sets are arcwise connected; (D2) `IsPreconnected.inter`: the intersection of two
  connected sets is connected; (D3) `isDendrite_of_subcontinuum`: subcontinua are dendrites;
  (D4) components of open sets are open (Mathlib).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Dendrite.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; numeric subtype projections replaced by `.val`/`.property`; unused section
variables omitted via `omit ... in`; unused bound names prefixed with `_`; long lines wrapped to
100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric

namespace TopologyByExample.DoubleMidset

universe u

section Subarc

variable {X : Type u} [TopologicalSpace X]

/-- A parametrization of the subarc of `g` between the parameters `α` and `β`. -/
theorem IsArcParam.exists_subarc {g : ℝ → X} (hg : IsArcParam g) {α β : ℝ}
    (hα : α ∈ Icc (0 : ℝ) 1) (hβ : β ∈ Icc (0 : ℝ) 1) (hne : α ≠ β) :
    ∃ k : ℝ → X, IsArcParam k ∧ k 0 = g α ∧ k 1 = g β ∧ k '' Icc 0 1 = g '' uIcc α β := by
  rcases lt_or_gt_of_ne hne with h | h
  · refine ⟨_, hg.sub hα.1 h hβ.2, by simp, by simp, ?_⟩
    rw [IsArcParam.sub_image g h.le, uIcc_of_le h.le]
  · refine ⟨_, (hg.sub hβ.1 h hα.2).symm, by simp, by simp, ?_⟩
    exact (IsArcParam.symm_image (fun u => g (β + u * (α - β)))).trans
      (by rw [IsArcParam.sub_image g h.le, uIcc_of_ge h.le])

end Subarc

open Classical in
/-- The arc between `p` and `q` chosen once and for all (`{p}` if there is none, in particular if
`p = q`). In a dendrite it is the unique arc between `p` and `q` (`seg_eq`). -/
noncomputable def seg {X : Type u} [TopologicalSpace X] (p q : X) : Set X :=
  if h : ∃ A, IsArcBetween A p q then h.choose else {p}

section Metric

variable {X : Type u} [MetricSpace X]

theorem seg_self (p : X) : seg p p = {p} := by
  rw [seg, dite_eq_right]; rintro ⟨A, hA⟩; exact hA.ne rfl

section LC

variable [CompactSpace X] [LocallyConnectedSpace X]

instance (priority := 100) locallyPathConnected_of_compact_lc : LocallyPathConnectedSpace X :=
  Peano.locallyPathConnectedSpace_of_compact_metric

/-- Two distinct points of an open connected set are joined by an arc inside it. -/
theorem exists_arc_in_open {U : Set X} (hU : IsOpen U) (hUc : IsPreconnected U) {p q : X}
    (hp : p ∈ U) (hq : q ∈ U) (hpq : p ≠ q) : ∃ A, IsArcBetween A p q ∧ A ⊆ U := by
  have hconn : IsConnected U := ⟨⟨p, hp⟩, hUc⟩
  have hpc := (hU.isConnected_iff_isPathConnected).1 hconn
  exact exists_isArcBetween_of_joinedIn (hpc.joinedIn p hp q hq) hpq

variable [ConnectedSpace X]

theorem exists_arc {p q : X} (hpq : p ≠ q) : ∃ A, IsArcBetween A p q := by
  obtain ⟨A, hA, -⟩ := exists_arc_in_open isOpen_univ isPreconnected_univ (mem_univ p)
    (mem_univ q) hpq
  exact ⟨A, hA⟩

theorem seg_isArcBetween {p q : X} (hpq : p ≠ q) : IsArcBetween (seg p q) p q := by
  have h := exists_arc hpq
  rw [seg, dite_eq_left h]; exact h.choose_spec

end LC

section Unique

/-- Two arcs with the same ends in a space without simple closed curves are equal. The first
point at which `B` leaves `A` and the first point at which it returns bound a subarc of `B`
which together with the subarc of `A` between them forms a simple closed curve. -/
theorem arc_subset_of_noSCC (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C) {A B : Set X} {p q : X}
    (hA : IsArcBetween A p q) (hB : IsArcBetween B p q) : B ⊆ A := by
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := hA.exists_param
  obtain ⟨h, hh, rfl, h0, h1⟩ := hB.exists_param
  intro z hz
  by_contra hzA
  obtain ⟨t0, ht0, rfl⟩ := hz
  have hAc : IsClosed (g '' Icc 0 1) := hg.isCompact_image.isClosed
  set K := {t | h t ∈ g '' Icc 0 1} with hK
  have hKc : IsClosed K := hAc.preimage hh.1
  have hK0 : (0 : ℝ) ∈ K := by rw [hK, mem_ofPred_eq, h0]; exact ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hK1 : (1 : ℝ) ∈ K := by rw [hK, mem_ofPred_eq, h1]; exact ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
  have ht0K : t0 ∉ K := hzA
  -- last point of `K` before `t0`
  set L := K ∩ Icc 0 t0
  have hLc : IsCompact L := Metric.isCompact_of_isClosed_isBounded (hKc.inter isClosed_Icc)
    ((Metric.isBounded_Icc 0 t0).subset inter_subset_right)
  have hLne : L.Nonempty := ⟨0, hK0, le_rfl, ht0.1⟩
  set s := sSup L
  have hsL : s ∈ L := hLc.sSup_mem hLne
  have hsle : ∀ t ∈ L, t ≤ s := fun t ht => le_csSup hLc.bddAbove ht
  -- first point of `K` after `t0`
  set R := K ∩ Icc t0 1
  have hRc : IsCompact R := Metric.isCompact_of_isClosed_isBounded (hKc.inter isClosed_Icc)
    ((Metric.isBounded_Icc t0 1).subset inter_subset_right)
  have hRne : R.Nonempty := ⟨1, hK1, ht0.2, le_rfl⟩
  set s' := sInf R
  have hs'R : s' ∈ R := hRc.sInf_mem hRne
  have hs'le : ∀ t ∈ R, s' ≤ t := fun t ht => csInf_le hRc.bddBelow ht
  have hst0 : s < t0 := lt_of_le_of_ne hsL.2.2 (fun he => ht0K (he ▸ hsL.1))
  have ht0s' : t0 < s' := lt_of_le_of_ne hs'R.2.1 (fun he => ht0K (he.symm ▸ hs'R.1))
  have hss' : s < s' := hst0.trans ht0s'
  have hs01 : s ∈ Icc (0 : ℝ) 1 := ⟨hsL.2.1, hsL.2.2.trans ht0.2⟩
  have hs'01 : s' ∈ Icc (0 : ℝ) 1 := ⟨ht0.1.trans hs'R.2.1, hs'R.2.2⟩
  -- between `s` and `s'` the arc `B` is off `A`
  have hoff : ∀ t ∈ Ioo s s', t ∉ K := by
    intro t ht htK
    rcases le_or_gt t t0 with htt | htt
    · have := hsle t ⟨htK, hs01.1.trans ht.1.le, htt⟩; linarith [ht.1]
    · have := hs'le t ⟨htK, htt.le, ht.2.le.trans hs'01.2⟩; linarith [ht.2]
  obtain ⟨α, hα, hαs⟩ := hsL.1
  obtain ⟨β, hβ, hβs'⟩ := hs'R.1
  have hne : h s ≠ h s' := fun he => hss'.ne (hh.2 hs01 hs'01 he)
  have hαβ : α ≠ β := fun he => hne (by rw [← hαs, ← hβs', he])
  obtain ⟨a, ha, ha0, ha1, haim⟩ := hg.exists_subarc hα hβ hαβ
  obtain ⟨b, hb, hb0, hb1, hbim⟩ := hh.exists_subarc hs01 hs'01 hss'.ne
  rw [hαs] at ha0; rw [hβs'] at ha1
  refine hD _ (isSimpleClosedCurve_union ha hb (by rw [ha0, hb0]) (by rw [ha1, hb1]) ?_)
  rintro x ⟨hxa, hxb⟩
  rw [haim] at hxa
  rw [hbim, uIcc_of_le hss'.le] at hxb
  obtain ⟨t, ht, rfl⟩ := hxb
  have hxA : h t ∈ g '' Icc 0 1 := by
    obtain ⟨c, hc, hce⟩ := hxa
    refine ⟨c, ?_, hce⟩
    rcases le_total α β with hab | hab
    · rw [uIcc_of_le hab] at hc; exact ⟨hα.1.trans hc.1, hc.2.trans hβ.2⟩
    · rw [uIcc_of_ge hab] at hc; exact ⟨hβ.1.trans hc.1, hc.2.trans hα.2⟩
  rcases eq_or_lt_of_le ht.1 with h' | h'
  · subst h'; left; exact ha0.symm
  rcases eq_or_lt_of_le ht.2 with h'' | h''
  · subst h''; right; exact ha1.symm
  exact (hoff t ⟨h', h''⟩ hxA).elim

theorem arc_unique (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C) {A B : Set X} {p q : X}
    (hA : IsArcBetween A p q) (hB : IsArcBetween B p q) : A = B :=
  Subset.antisymm (arc_subset_of_noSCC hD hB hA) (arc_subset_of_noSCC hD hA hB)

end Unique

section Dendrite

variable [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X]
  (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C)
include hD

theorem seg_eq {A : Set X} {p q : X} (hA : IsArcBetween A p q) : seg p q = A :=
  arc_unique hD (seg_isArcBetween hA.ne) hA

theorem seg_symm (p q : X) : seg p q = seg q p := by
  rcases eq_or_ne p q with rfl | h
  · rfl
  · exact seg_eq hD (seg_isArcBetween h.symm).symm

omit hD in
theorem left_mem_seg (p q : X) : p ∈ seg p q := by
  rcases eq_or_ne p q with rfl | h
  · rw [seg_self]; rfl
  · exact (seg_isArcBetween h).left_mem

theorem right_mem_seg (p q : X) : q ∈ seg p q := by
  rw [seg_symm hD]; exact left_mem_seg q p

omit hD in
theorem isConnected_seg (p q : X) : IsConnected (seg p q) := by
  rcases eq_or_ne p q with rfl | h
  · rw [seg_self]; exact isConnected_singleton
  · exact (seg_isArcBetween h).isConnected

omit hD in
theorem isCompact_seg (p q : X) : IsCompact (seg p q) := by
  rcases eq_or_ne p q with rfl | h
  · rw [seg_self]; exact isCompact_singleton
  · exact (seg_isArcBetween h).isCompact

omit [ConnectedSpace X] in
/-- **Lemma 2.4, core.** If `y = g t` is an interior point of the arc `g`, then points of the arc
on the two sides of `y` lie in different components of `X \ {y}`. -/
theorem sides_separate {g : ℝ → X} (hg : IsArcParam g) {s t s' : ℝ} (hs : 0 ≤ s) (hst : s < t)
    (hts' : t < s') (hs' : s' ≤ 1) :
    connectedComponentIn {g t}ᶜ (g s) ≠ connectedComponentIn {g t}ᶜ (g s') := by
  intro he
  have hgs : g s ∈ ({g t}ᶜ : Set X) := fun h' =>
    hst.ne (hg.2 ⟨hs, hst.le.trans (hts'.le.trans hs')⟩ ⟨hs.trans hst.le, hts'.le.trans hs'⟩ h')
  have hgs' : g s' ∈ ({g t}ᶜ : Set X) := fun h' =>
    hts'.ne' (hg.2 ⟨hs.trans (hst.le.trans hts'.le), hs'⟩ ⟨hs.trans hst.le, hts'.le.trans hs'⟩ h')
  have hU : IsOpen (connectedComponentIn {g t}ᶜ (g s)) :=
    isOpen_compl_singleton.connectedComponentIn
  have hmem' : g s' ∈ connectedComponentIn {g t}ᶜ (g s) := he ▸ mem_connectedComponentIn hgs'
  have hne : g s ≠ g s' := fun h' => (hst.trans hts').ne
    (hg.2 ⟨hs, (hst.trans hts').le.trans hs'⟩ ⟨hs.trans (hst.trans hts').le, hs'⟩ h')
  obtain ⟨B, hB, hBU⟩ := exists_arc_in_open hU isPreconnected_connectedComponentIn
    (mem_connectedComponentIn hgs) hmem' hne
  obtain ⟨k, hk, hk0, hk1, hkim⟩ := hg.exists_subarc ⟨hs, (hst.trans hts').le.trans hs'⟩
    ⟨hs.trans (hst.trans hts').le, hs'⟩ (hst.trans hts').ne
  have hAB := arc_unique hD (hkim ▸ hk0 ▸ hk1 ▸ hk.isArcBetween) hB
  have hy : g t ∈ B := by
    rw [← hAB, uIcc_of_le (hst.trans hts').le]; exact ⟨t, ⟨hst.le, hts'.le⟩, rfl⟩
  exact (connectedComponentIn_subset _ _ (hBU hy)) rfl

omit [ConnectedSpace X] in
/-- The ends of an arc lie in different components of the complement of any interior point. -/
theorem ends_separate {A : Set X} {p q y : X} (hA : IsArcBetween A p q) (hy : y ∈ A)
    (hyp : y ≠ p) (hyq : y ≠ q) : connectedComponentIn {y}ᶜ p ≠ connectedComponentIn {y}ᶜ q := by
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := hA.exists_param
  obtain ⟨t, ht, rfl⟩ := hy
  have h0 : 0 < t := lt_of_le_of_ne ht.1 (fun h => hyp (by rw [← h]))
  have h1 : t < 1 := lt_of_le_of_ne ht.2 (fun h => hyq (by rw [h]))
  exact sides_separate hD hg le_rfl h0 h1 le_rfl

/-- **(D1)** The arc between two points of a connected set lies in it. -/
theorem seg_subset {Y : Set X} (hY : IsPreconnected Y) {p q : X} (hp : p ∈ Y) (hq : q ∈ Y) :
    seg p q ⊆ Y := by
  rcases eq_or_ne p q with rfl | hpq
  · rw [seg_self]; exact singleton_subset_iff.2 hp
  intro z hz
  by_contra hzY
  have hzp : z ≠ p := fun h => hzY (h ▸ hp)
  have hzq : z ≠ q := fun h => hzY (h ▸ hq)
  have hsub : Y ⊆ {z}ᶜ := fun y hy h => hzY (h ▸ hy)
  have h1 := hY.subset_connectedComponentIn hp hsub
  exact ends_separate hD (seg_isArcBetween hpq) hz hzp hzq (connectedComponentIn_eq (h1 hq))

/-- **(D1)** Connected subsets of a dendrite are arcwise connected. -/
theorem exists_arc_in {Y : Set X} (hY : IsPreconnected Y) {p q : X} (hp : p ∈ Y) (hq : q ∈ Y)
    (hpq : p ≠ q) : ∃ A, IsArcBetween A p q ∧ A ⊆ Y :=
  ⟨seg p q, seg_isArcBetween hpq, seg_subset hD hY hp hq⟩

/-- A set is preconnected if any two of its points lie in a common preconnected subset. -/
theorem isPreconnected_of_segs {Y : Set X} (h : ∀ p ∈ Y, ∀ q ∈ Y, seg p q ⊆ Y) :
    IsPreconnected Y := by
  rcases Y.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isPreconnected_empty
  exact isPreconnected_of_forall x fun y hy =>
    ⟨seg x y, h x hx y hy, left_mem_seg x y, right_mem_seg hD x y,
      (isConnected_seg x y).isPreconnected⟩

/-- **(D2)** The intersection of two connected subsets of a dendrite is connected. -/
theorem IsPreconnected.inter_of_dendrite {Y Z : Set X} (hY : IsPreconnected Y)
    (hZ : IsPreconnected Z) : IsPreconnected (Y ∩ Z) :=
  isPreconnected_of_segs hD fun _p hp _q hq =>
    subset_inter (seg_subset hD hY hp.1 hq.1) (seg_subset hD hZ hp.2 hq.2)

omit hD [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
/-- Simple closed curves in a subspace are simple closed curves in the space. -/
theorem IsSimpleClosedCurve.image_val {K : Set X} {C : Set K} (hC : IsSimpleClosedCurve C) :
    IsSimpleClosedCurve ((Subtype.val : K → X) '' C) := by
  obtain ⟨e⟩ := hC
  let f : Circle → X := fun z => ((e.symm z : C) : K)
  have hf : Continuous f :=
    continuous_subtypeVal.comp (continuous_subtypeVal.comp e.symm.continuous)
  have hinj : Injective f := fun z w h => e.symm.injective (Subtype.ext (Subtype.ext h))
  have hemb := (hf.isClosedEmbedding hinj).isEmbedding
  have hr : range f = (Subtype.val : K → X) '' C := by
    ext x; constructor
    · rintro ⟨z, rfl⟩; exact ⟨_, (e.symm z).property, rfl⟩
    · rintro ⟨y, hy, rfl⟩; exact ⟨e ⟨y, hy⟩, by simp [f]⟩
  rw [← hr]; exact ⟨hemb.toHomeomorph.symm⟩

/-- **(D3)** A closed connected subset of a dendrite with at least two points is a dendrite. -/
theorem isDendrite_of_subcontinuum {K : Set X} (hKc : IsClosed K) (hK : IsPreconnected K)
    (hnt : K.Nontrivial) : IsDendrite K := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKc.isCompact
  have hne : K.Nonempty := hnt.nonempty
  refine ⟨⟨this, isConnected_iff_connectedSpace.1 ⟨hne, hK⟩, hnt.coe_sort, inferInstance⟩,
    ?_, fun C hC => hD _ hC.image_val⟩
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W', hW'o, hxW', hW'U⟩ : ∃ W' : Set X, IsOpen W' ∧ (x : X) ∈ W' ∧
      (Subtype.val ⁻¹' W' : Set K) ⊆ U := by
    obtain ⟨t, ht, hts⟩ := (mem_nhds_subtype _ _ _).1 hU
    obtain ⟨W', hW't, hW'o, hxW'⟩ := _root_.mem_nhds_iff.1 ht
    exact ⟨W', hW'o, hxW', fun y hy => hts (hW't hy)⟩
  obtain ⟨W, hWW', hWo, hxW, hWc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_›) (x : X) W' (hW'o.mem_nhds hxW')
  refine ⟨Subtype.val ⁻¹' W, (preimage_mono hWW').trans hW'U, hWo.preimage continuous_subtypeVal,
    hxW, ⟨x, hxW⟩, ?_⟩
  rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe]
  exact isPreconnected_of_segs hD fun p hp q hq =>
    subset_inter (seg_subset hD hK hp.1 hq.1) (seg_subset hD hWc.isPreconnected hp.2 hq.2)

end Dendrite

end Metric

end TopologyByExample.DoubleMidset

end
end _Consolidated_010

-- Source: DoubleMidset/Order.lean
section _Consolidated_011

/-!
# The order of a point; Lemma 2.4

`order p` is the number of components of `X \ {p}`. A set of points of `X \ {p}` lying in
pairwise different components has at most `order p` elements (`encard_le_order`), and there are
`order p` such points (`exists_points_of_le_order`).

Lemma 2.4 (`lemma_2_4_sides`, `two_le_order_of_mem_arc`, `three_le_order_of_triod`): in a
dendrite, the two components of `A \ {y}` for an interior point `y` of an arc `A` lie in different
components of `X \ {y}`; hence `y` has order at least two, and the center of a simple triod has
order at least three.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Order.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `haveI`/`letI`
replaced by `have`/`let`; unused section variables omitted via `omit ... in`; long lines wrapped
to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.DoubleMidset

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The set of components of `X \ {p}`. -/
def compsAt (p : X) : Set (Set X) := {C : Set X | ∃ x, x ≠ p ∧ C = connectedComponentIn {p}ᶜ x}

theorem order_eq (p : X) : order p = (compsAt p).encard := rfl

/-- Points of `X \ {p}` in pairwise different components number at most `order p`. -/
theorem encard_le_order {p : X} {S : Set X} (hS : S ⊆ {p}ᶜ)
    (hinj : InjOn (connectedComponentIn {p}ᶜ) S) : S.encard ≤ order p := by
  rw [← hinj.encard_image, order_eq]
  apply encard_le_encard
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x, hS hx, rfl⟩

/-- Conversely, `k ≤ order p` gives `k` points in pairwise different components. -/
theorem exists_points_of_le_order {p : X} {k : ℕ∞} (hk : k ≤ order p) :
    ∃ S : Set X, S ⊆ {p}ᶜ ∧ S.encard = k ∧ InjOn (connectedComponentIn {p}ᶜ) S := by
  obtain ⟨t, ht, htk⟩ := exists_subset_encard_eq hk
  have hrep : ∀ C ∈ t, ∃ x, x ≠ p ∧ C = connectedComponentIn {p}ᶜ x := fun C hC => ht hC
  have : Nonempty X := ⟨p⟩
  choose! r hr hrC using hrep
  have hinj : InjOn r t := fun C hC D hD h => by rw [hrC C hC, hrC D hD, h]
  refine ⟨r '' t, ?_, by rw [hinj.encard_image, htk], ?_⟩
  · rintro _ ⟨C, hC, rfl⟩; exact hr C hC
  · rintro _ ⟨C, hC, rfl⟩ _ ⟨D, hD, rfl⟩ h
    rw [← hrC C hC, ← hrC D hD] at h; rw [h]

theorem two_le_order {p x y : X} (hx : x ≠ p) (hy : y ≠ p)
    (h : connectedComponentIn {p}ᶜ x ≠ connectedComponentIn {p}ᶜ y) : 2 ≤ order p := by
  have hxy : x ≠ y := fun e => h (e ▸ rfl)
  rw [← encard_pair hxy]
  refine encard_le_order ?_ ?_
  · rintro z (rfl | rfl) <;> assumption
  · rintro a (rfl | rfl) b (rfl | rfl) e
    · rfl
    · exact (h e).elim
    · exact (h e.symm).elim
    · rfl

theorem three_le_order {p x y z : X} (hx : x ≠ p) (hy : y ≠ p) (hz : z ≠ p)
    (hxy : connectedComponentIn {p}ᶜ x ≠ connectedComponentIn {p}ᶜ y)
    (hxz : connectedComponentIn {p}ᶜ x ≠ connectedComponentIn {p}ᶜ z)
    (hyz : connectedComponentIn {p}ᶜ y ≠ connectedComponentIn {p}ᶜ z) : 3 ≤ order p := by
  have h1 : x ≠ y := fun e => hxy (e ▸ rfl)
  have h2 : x ≠ z := fun e => hxz (e ▸ rfl)
  have h3 : y ≠ z := fun e => hyz (e ▸ rfl)
  have : ({x, y, z} : Set X).encard = 3 := by
    rw [encard_insert_of_notMem (by simp [h1, h2]), encard_pair h3]; rfl
  rw [← this]
  refine encard_le_order ?_ ?_
  · rintro w (rfl | rfl | rfl) <;> assumption
  · rintro a (rfl | rfl | rfl) b (rfl | rfl | rfl) e <;> first | rfl | (exfalso; simp_all)

section Dendrite

variable {X : Type u} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  [LocallyConnectedSpace X] (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C)
include hD

omit [ConnectedSpace X] in
/-- **Lemma 2.4.** If `y` is a point of the arc `A` other than its ends, then points in different
components of `A \ {y}` lie in different components of `X \ {y}`. -/
theorem lemma_2_4_sides {A : Set X} {p q y : X} (hA : IsArcBetween A p q) (hy : y ∈ A)
    (hyp : y ≠ p) (hyq : y ≠ q) {y₁ y₂ : X} (h₁ : y₁ ∈ A \ {y}) (h₂ : y₂ ∈ A \ {y})
    (h : connectedComponentIn (A \ {y}) y₁ ≠ connectedComponentIn (A \ {y}) y₂) :
    connectedComponentIn {y}ᶜ y₁ ≠ connectedComponentIn {y}ᶜ y₂ := by
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := hA.exists_param
  obtain ⟨t, ht, rfl⟩ := hy
  obtain ⟨⟨s₁, hs₁, rfl⟩, hy₁⟩ := h₁
  obtain ⟨⟨s₂, hs₂, rfl⟩, hy₂⟩ := h₂
  have hne₁ : s₁ ≠ t := fun e => hy₁ (e ▸ rfl)
  have hne₂ : s₂ ≠ t := fun e => hy₂ (e ▸ rfl)
  -- points on the same side lie in one component of `A \ {y}`
  have same : ∀ a b : ℝ, a ∈ Icc (0 : ℝ) 1 → b ∈ Icc (0 : ℝ) 1 → a ≠ t → b ≠ t →
      (a < t ↔ b < t) →
      connectedComponentIn (g '' Icc 0 1 \ {g t}) (g a) =
        connectedComponentIn (g '' Icc 0 1 \ {g t}) (g b) := by
    intro a b ha hb hat hbt hab
    have hsub : g '' uIcc a b ⊆ g '' Icc 0 1 \ {g t} := by
      rintro _ ⟨c, hc, rfl⟩
      have hc01 : c ∈ Icc (0 : ℝ) 1 := by
        rcases le_total a b with h | h
        · rw [uIcc_of_le h] at hc; exact ⟨ha.1.trans hc.1, hc.2.trans hb.2⟩
        · rw [uIcc_of_ge h] at hc; exact ⟨hb.1.trans hc.1, hc.2.trans ha.2⟩
      refine ⟨⟨c, hc01, rfl⟩, fun e => ?_⟩
      have hct : c = t := hg.2 hc01 ht e
      rw [hct, mem_uIcc] at hc
      rcases lt_or_gt_of_ne hat with h' | h'
      · have hb' := hab.1 h'
        rcases hc with ⟨-, h3⟩ | ⟨-, h3⟩ <;> linarith
      · have hb' : t < b := lt_of_le_of_ne
          (not_lt.1 fun h3 => absurd (hab.2 h3) (not_lt.2 h'.le)) (Ne.symm hbt)
        rcases hc with ⟨h3, -⟩ | ⟨h3, -⟩ <;> linarith
    have hpc : IsPreconnected (g '' uIcc a b) := isPreconnected_uIcc.image _ hg.1.continuousOn
    have hb' : g b ∈ g '' uIcc a b := ⟨b, right_mem_uIcc, rfl⟩
    have ha' : g a ∈ g '' uIcc a b := ⟨a, left_mem_uIcc, rfl⟩
    exact connectedComponentIn_eq (hpc.subset_connectedComponentIn ha' hsub hb')
  -- so `s₁` and `s₂` lie on different sides of `t`
  have hside : s₁ < t ∧ t < s₂ ∨ s₂ < t ∧ t < s₁ := by
    rcases lt_or_gt_of_ne hne₁ with h1 | h1 <;> rcases lt_or_gt_of_ne hne₂ with h2 | h2
    · exact (h (same _ _ hs₁ hs₂ hne₁ hne₂ ⟨fun _ => h2, fun _ => h1⟩)).elim
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h2, h1⟩
    · exact (h (same _ _ hs₁ hs₂ hne₁ hne₂ ⟨fun h3 => absurd h3 (not_lt.2 h1.le),
        fun h3 => absurd h3 (not_lt.2 h2.le)⟩)).elim
  rcases hside with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact sides_separate hD hg hs₁.1 h1 h2 hs₂.2
  · exact (sides_separate hD hg hs₂.1 h1 h2 hs₁.2).symm

omit [ConnectedSpace X] in
/-- **Lemma 2.4**, second part: an interior point of an arc has order at least two. -/
theorem two_le_order_of_mem_arc {A : Set X} {p q y : X} (hA : IsArcBetween A p q) (hy : y ∈ A)
    (hyp : y ≠ p) (hyq : y ≠ q) : 2 ≤ order y :=
  two_le_order hyp.symm hyq.symm (ends_separate hD hA hy hyp hyq)

omit [ConnectedSpace X] in
/-- **Lemma 2.4**, third part: the center of a simple triod has order at least three. -/
theorem three_le_order_of_triod {v p₁ p₂ p₃ : X} {A₁ A₂ A₃ : Set X} (h₁ : IsArcBetween A₁ v p₁)
    (h₂ : IsArcBetween A₂ v p₂) (h₃ : IsArcBetween A₃ v p₃) (h₁₂ : A₁ ∩ A₂ = {v})
    (h₁₃ : A₁ ∩ A₃ = {v}) (h₂₃ : A₂ ∩ A₃ = {v}) : 3 ≤ order v := by
  have key : ∀ {B₁ B₂ : Set X} {q₁ q₂ : X}, IsArcBetween B₁ v q₁ → IsArcBetween B₂ v q₂ →
      B₁ ∩ B₂ = {v} → connectedComponentIn {v}ᶜ q₁ ≠ connectedComponentIn {v}ᶜ q₂ := by
    intro B₁ B₂ q₁ q₂ hB₁ hB₂ hB
    have hu := hB₁.symm.union hB₂ (by rw [hB])
    exact ends_separate hD hu (Or.inl hB₁.left_mem) hB₁.ne hB₂.ne
  exact three_le_order h₁.ne.symm h₂.ne.symm h₃.ne.symm (key h₁ h₂ h₁₂) (key h₁ h₃ h₁₃)
    (key h₂ h₃ h₂₃)

end Dendrite

end TopologyByExample.DoubleMidset

end
end _Consolidated_011

-- Source: DoubleMidset/NoBranch.lean
section _Consolidated_012

/-!
# A dendrite without branch points is an arc

This is the consequence of R. L. Moore's theorem (Fact 2.5) that the paper uses. It is proved
here directly:

* (attaching) if `A = [p, q]` is an arc and `z ∉ A`, the first point `w` at which the arc
  `[z, p]` meets `A` is an end of `A`, unless `w` is a branch point; in either case of an end, a
  strictly larger arc contains `A` and `z` (`exists_larger_seg`);
* (a maximal arc) for a dense sequence `xₙ`, the function `φ(K) = ∑ 2⁻ⁿ d(xₙ, K)` is strictly
  decreasing for inclusion (`phi_lt_of_ssubset`), and `(p, q) ↦ φ([p, q])` is lower semicontinuous
  on the compact space `X × X` because arcs between close points are small; a minimizer gives an
  arc that cannot be enlarged, hence is all of `X`.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/NoBranch.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; deprecated
Mathlib names updated; unused section variables omitted via `omit ... in`; unused bound names
prefixed with `_`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {X : Type u} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
  [LocallyConnectedSpace X] (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C)
include hD

/-- `K` has no branch point relative to `K`: no `w ∈ K` has three points of `K \ {w}` in pairwise
different components of `X \ {w}`. -/
def NoRelBranch (K : Set X) : Prop :=
  ∀ w ∈ K, ∀ z ∈ K, ∀ p ∈ K, ∀ q ∈ K, z ≠ w → p ≠ w → q ≠ w →
    connectedComponentIn {w}ᶜ z ≠ connectedComponentIn {w}ᶜ p →
    connectedComponentIn {w}ᶜ z ≠ connectedComponentIn {w}ᶜ q →
    connectedComponentIn {w}ᶜ p ≠ connectedComponentIn {w}ᶜ q → False

omit hD [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem noRelBranch_univ (hnb : ∀ p : X, ¬ IsBranchPoint p) : NoRelBranch (univ : Set X) :=
  fun w _ _z _ _p _ _q _ hz hp hq h1 h2 h3 => hnb w (three_le_order hz hp hq h1 h2 h3)

/-- **Attaching.** If `K` is connected without relative branch points, an arc `[p, q]` in `K` and
a point `z ∈ K` off it lie in a common larger arc in `K`. -/
theorem exists_larger_seg {K : Set X} (hK : IsPreconnected K) (hnb : NoRelBranch K) {p q z : X}
    (hp : p ∈ K) (hq : q ∈ K) (hzK : z ∈ K) (hpq : p ≠ q) (hz : z ∉ seg p q) :
    ∃ p' ∈ K, ∃ q' ∈ K, seg p q ⊆ seg p' q' ∧ z ∈ seg p' q' := by
  set A := seg p q with hAdef
  have hA : IsArcBetween A p q := seg_isArcBetween hpq
  have hzp : z ≠ p := fun h => hz (h ▸ hA.left_mem)
  obtain ⟨h, hh, hhim, h0, h1⟩ := (seg_isArcBetween hzp).exists_param
  have hAc : IsClosed A := hA.isCompact.isClosed
  set Kp := Icc (0 : ℝ) 1 ∩ {t | h t ∈ A} with hKp
  have hKpc : IsCompact Kp := Metric.isCompact_of_isClosed_isBounded
    (isClosed_Icc.inter (hAc.preimage hh.1)) ((Metric.isBounded_Icc 0 1).subset inter_subset_left)
  have hKpne : Kp.Nonempty :=
    ⟨1, ⟨zero_le_one, le_rfl⟩, by rw [mem_ofPred_eq, h1]; exact hA.left_mem⟩
  set s := sInf Kp
  have hsK : s ∈ Kp := hKpc.sInf_mem hKpne
  have hsle : ∀ t ∈ Kp, s ≤ t := fun t ht => csInf_le hKpc.bddBelow ht
  have hs0 : 0 < s := lt_of_le_of_ne hsK.1.1 (fun e => hz (by rw [← h0, e]; exact hsK.2))
  have hoff : ∀ t ∈ Ico 0 s, h t ∉ A := fun t ht htA =>
    absurd (hsle t ⟨⟨ht.1, ht.2.le.trans hsK.1.2⟩, htA⟩) (not_le.2 ht.2)
  set w := h s
  have hwA : w ∈ A := hsK.2
  -- the arc `P = h '' [0, s]` from `z` to `w`
  have hPk := hh.sub le_rfl hs0 hsK.1.2
  have hP : IsArcBetween (h '' Icc 0 s) z w := by
    have := hPk.isArcBetween
    rwa [IsArcParam.sub_image h hs0.le, show (0 : ℝ) + 0 * (s - 0) = 0 by ring,
      show (0 : ℝ) + 1 * (s - 0) = s by ring, h0] at this
  have hPA : h '' Icc 0 s ∩ A ⊆ {w} := by
    rintro _ ⟨⟨t, ht, rfl⟩, htA⟩
    rcases eq_or_lt_of_le ht.2 with e | e
    · rw [e]; rfl
    · exact (hoff t ⟨ht.1, e⟩ htA).elim
  have hzP : z ∈ h '' Icc 0 s := hP.left_mem
  by_cases hwp : w = p
  · refine ⟨z, hzK, q, hq, ?_, ?_⟩ <;> rw [seg_eq hD (hP.union (hwp ▸ hA) (hwp ▸ hPA))]
    · exact subset_union_right
    · exact Or.inl hzP
  by_cases hwq : w = q
  · refine ⟨z, hzK, p, hp, ?_, ?_⟩ <;> rw [seg_eq hD (hP.union (hwq ▸ hA.symm) (hwq ▸ hPA))]
    · exact subset_union_right
    · exact Or.inl hzP
  -- otherwise `w` is a branch point
  have hwK : w ∈ K := seg_subset hD hK hp hq hwA
  have hwz : w ≠ z := fun e => hz (e ▸ hwA)
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := hA.exists_param
  obtain ⟨α, hα, hαw⟩ : w ∈ g '' Icc 0 1 := hgim ▸ hwA
  have hα1 : α ≠ 1 := fun e => hwq (by rw [← hαw, e, hg1])
  obtain ⟨k, hk, hk0, hk1, hkim⟩ := hg.exists_subarc hα ⟨zero_le_one, le_rfl⟩ hα1
  have hB : IsArcBetween (k '' Icc 0 1) w q := by
    have := hk.isArcBetween; rwa [hk0, hk1, hαw, hg1] at this
  have hBA : k '' Icc 0 1 ⊆ A := by
    rw [hkim, ← hgim]; apply image_mono
    rw [uIcc_of_le hα.2]; exact Icc_subset_Icc hα.1 le_rfl
  have hPB : h '' Icc 0 s ∩ k '' Icc 0 1 ⊆ {w} :=
    (inter_subset_inter_right _ hBA).trans hPA
  have hzq := hP.union hB hPB
  refine (hnb w hwK z hzK p hp q hq hwz.symm (Ne.symm hwp) (Ne.symm hwq) ?_ ?_
    (ends_separate hD hA hwA hwp hwq)).elim
  · exact ends_separate hD (seg_isArcBetween hzp) (hhim ▸ ⟨s, hsK.1, rfl⟩) hwz hwp
  · exact ends_separate hD hzq (Or.inl hP.right_mem) hwz hwq

omit hD in
/-- Arcs between close points are small. -/
theorem seg_subset_ball {ε : ℝ} (hε : 0 < ε) (hD : ∀ C : Set X, ¬ IsSimpleClosedCurve C) :
    ∃ δ > 0, ∀ a b : X, dist a b < δ → seg a b ⊆ ball a ε := by
  obtain ⟨δ, hδ, hC⟩ := Peano.ulc_of_compact (X := X) hε
  refine ⟨δ, hδ, fun a b hab => ?_⟩
  obtain ⟨C, hCc, haC, hbC, hCb⟩ := hC a b hab
  exact (seg_subset hD hCc haC hbC).trans hCb

/-- The arc between `p'` and `q'` lies in the union of the arcs `[p', p]`, `[p, q]`, `[q, q']`. -/
theorem seg_subset_union (p q p' q' : X) :
    seg p' q' ⊆ seg p' p ∪ seg p q ∪ seg q q' := by
  apply seg_subset hD _ (Or.inl (Or.inl (left_mem_seg _ _))) (Or.inr (right_mem_seg hD _ _))
  refine IsPreconnected.union q ?_ (left_mem_seg _ _) ?_ (isConnected_seg _ _).isPreconnected
  · exact Or.inr (right_mem_seg hD _ _)
  · exact IsPreconnected.union p (right_mem_seg hD _ _) (left_mem_seg _ _)
      (isConnected_seg _ _).isPreconnected (isConnected_seg _ _).isPreconnected

omit hD in
/-- The weighted sum of distances from a sequence. -/
noncomputable def phi (x : ℕ → X) (K : Set X) : ℝ := ∑' n, ((1 : ℝ) / 2) ^ n * infDist (x n) K

omit hD [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem phi_summable (x : ℕ → X) {K : Set X} (hK : K.Nonempty) :
    Summable fun n => ((1 : ℝ) / 2) ^ n * infDist (x n) K := by
  obtain ⟨k, hk⟩ := hK
  have hb : Bornology.IsBounded (univ : Set X) := isCompact_univ.isBounded
  refine Summable.of_nonneg_of_le (fun n => mul_nonneg (by positivity) infDist_nonneg) (fun n => ?_)
    (summable_geometric_two.mul_right (diam (univ : Set X)))
  gcongr
  exact (infDist_le_dist_of_mem hk).trans (dist_le_diam_of_mem hb (mem_univ _) (mem_univ _))

omit hD [ConnectedSpace X] [LocallyConnectedSpace X] in
/-- `φ` is strictly decreasing for inclusion of compact sets. -/
theorem phi_lt_of_ssubset {x : ℕ → X} (hx : DenseRange x) {K K' : Set X} (hK : K.Nonempty)
    (hKc : IsClosed K) (hKK' : K ⊆ K') {y : X} (hy : y ∈ K') (hyK : y ∉ K) :
    phi x K' < phi x K := by
  have hδ : 0 < infDist y K := (infDist_pos_iff_notMem_closure hK).1 (by rwa [hKc.closure_eq])
  obtain ⟨n, hn⟩ := hx.exists_dist_lt y (by positivity : 0 < infDist y K / 3)
  refine Summable.tsum_lt_tsum (i := n) (fun m => ?_) ?_ (phi_summable x ⟨y, hy⟩)
    (phi_summable x hK)
  · gcongr; exact infDist_le_infDist_of_subset hKK' hK
  · rw [dist_comm] at hn
    have h1 : infDist (x n) K' ≤ dist (x n) y := infDist_le_dist_of_mem hy
    have h2 : infDist y K ≤ infDist (x n) K + dist y (x n) := infDist_le_infDist_add_dist
    rw [dist_comm] at h2
    have : infDist (x n) K' < infDist (x n) K := by linarith
    have hpos : (0 : ℝ) < (1 / 2) ^ n := by positivity
    exact mul_lt_mul_of_pos_left this hpos

omit hD [CompactSpace X] [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem infDist_le_add_of_forall {K K' : Set X} (hK' : K'.Nonempty) {ε : ℝ}
    (h : ∀ y ∈ K', infDist y K ≤ ε) (z : X) : infDist z K ≤ infDist z K' + ε := by
  refine le_of_forall_pos_lt_add fun η hη => ?_
  obtain ⟨y, hy, hzy⟩ := (infDist_lt_iff hK').1 (lt_add_of_pos_right (infDist z K') hη)
  have := infDist_le_infDist_add_dist (x := z) (y := y) (s := K)
  linarith [h y hy]

omit hD [ConnectedSpace X] [LocallyConnectedSpace X] in
theorem phi_le_add_of_forall {x : ℕ → X} {K K' : Set X} (hK : K.Nonempty) (hK' : K'.Nonempty)
    {ε : ℝ} (h : ∀ y ∈ K', infDist y K ≤ ε) : phi x K ≤ phi x K' + 2 * ε := by
  have hs : Summable fun n => ((1 : ℝ) / 2) ^ n * (infDist (x n) K' + ε) := by
    simp_rw [mul_add]
    exact (phi_summable x hK').add (summable_geometric_two.mul_right ε)
  calc phi x K ≤ ∑' n, ((1 : ℝ) / 2) ^ n * (infDist (x n) K' + ε) :=
        Summable.tsum_le_tsum (fun n => by gcongr; exact infDist_le_add_of_forall hK' h _)
          (phi_summable x hK) hs
    _ = phi x K' + 2 * ε := by
        simp_rw [mul_add]
        rw [Summable.tsum_add (phi_summable x hK') (summable_geometric_two.mul_right ε),
          tsum_mul_right, tsum_geometric_two]
        rfl

/-- `(p, q) ↦ φ([p, q])` is lower semicontinuous. -/
theorem lowerSemicontinuous_phi_seg (x : ℕ → X) :
    LowerSemicontinuous fun z : X × X => phi x (seg z.1 z.2) := by
  intro z c hc
  set ε := (phi x (seg z.1 z.2) - c) / 4
  have hε : 0 < ε := by simp only [ε]; linarith
  obtain ⟨δ, hδ, hball⟩ := seg_subset_ball hε hD
  filter_upwards [ball_mem_nhds z hδ] with w hw
  have hw' : dist w z < δ := hw
  rw [Prod.dist_eq] at hw'
  have h1 : dist w.1 z.1 < δ := (le_max_left _ _).trans_lt hw'
  have h2 : dist w.2 z.2 < δ := (le_max_right _ _).trans_lt hw'
  have hclose : ∀ y ∈ seg w.1 w.2, infDist y (seg z.1 z.2) ≤ ε := by
    intro y hy
    rcases seg_subset_union hD z.1 z.2 w.1 w.2 hy with (hy | hy) | hy
    · rw [seg_symm hD] at hy
      have := hball z.1 w.1 (by rw [dist_comm]; exact h1) hy
      rw [mem_ball] at this
      exact (infDist_le_dist_of_mem (left_mem_seg _ _)).trans this.le
    · rw [infDist_zero_of_mem hy]; exact hε.le
    · have := hball z.2 w.2 (by rw [dist_comm]; exact h2) hy
      rw [mem_ball] at this
      exact (infDist_le_dist_of_mem (right_mem_seg hD _ _)).trans this.le
  have := phi_le_add_of_forall (x := x) ⟨_, left_mem_seg z.1 z.2⟩ ⟨_, left_mem_seg w.1 w.2⟩ hclose
  simp only [ε] at this
  linarith

/-- **A closed connected set without relative branch points is an arc.** -/
theorem exists_seg_eq {K : Set X} (hKc : IsClosed K) (hK : IsPreconnected K) (hnt : K.Nontrivial)
    (hnb : NoRelBranch K) : ∃ p ∈ K, ∃ q ∈ K, p ≠ q ∧ seg p q = K := by
  obtain ⟨x, hx⟩ := TopologicalSpace.exists_dense_seq X
  have hKK : IsCompact (K ×ˢ K) := hKc.isCompact.prod hKc.isCompact
  obtain ⟨z, hzK, hz⟩ := (lowerSemicontinuous_phi_seg hD x).lowerSemicontinuousOn (K ×ˢ K)
    |>.exists_isMinOn (hnt.nonempty.prod hnt.nonempty) hKK
  have hmin : ∀ w ∈ K ×ˢ K, phi x (seg z.1 z.2) ≤ phi x (seg w.1 w.2) := fun w hw => hz hw
  have hne : z.1 ≠ z.2 := by
    intro he
    obtain ⟨q, hqK, hq⟩ := hnt.exists_ne z.1
    have := hmin (z.1, q) ⟨hzK.1, hqK⟩
    dsimp only at this
    rw [he, seg_self] at this
    have hlt := phi_lt_of_ssubset hx (singleton_nonempty z.2) isClosed_singleton
      (singleton_subset_iff.2 (he ▸ left_mem_seg z.1 q : z.2 ∈ seg z.1 q))
      (right_mem_seg hD z.1 q) (by rw [mem_singleton_iff, ← he]; exact hq)
    rw [he] at hlt
    linarith
  refine ⟨z.1, hzK.1, z.2, hzK.2, hne, Subset.antisymm (seg_subset hD hK hzK.1 hzK.2) ?_⟩
  intro y hyK
  by_contra hy
  obtain ⟨p', hp', q', hq', hsub, hy'⟩ := exists_larger_seg hD hK hnb hzK.1 hzK.2 hyK hne hy
  have := hmin (p', q') ⟨hp', hq'⟩
  have hlt := phi_lt_of_ssubset hx ⟨_, left_mem_seg z.1 z.2⟩ (isCompact_seg z.1 z.2).isClosed
    hsub hy' hy
  linarith

/-- **A dendrite without branch points is an arc** (the consequence of Fact 2.5 used in the
paper). -/
theorem isArcBetween_univ_of_noBranch [Nontrivial X] (hnb : ∀ p : X, ¬ IsBranchPoint p) :
    ∃ p q : X, IsArcBetween (univ : Set X) p q := by
  obtain ⟨p, -, q, -, hpq, h⟩ := exists_seg_eq hD isClosed_univ isPreconnected_univ
    nontrivial_univ (noRelBranch_univ hnb)
  exact ⟨p, q, h ▸ seg_isArcBetween hpq⟩

/-- A dendrite without branch points is homeomorphic to `[0,1]`. -/
theorem nonempty_homeomorph_of_noBranch [Nontrivial X] (hnb : ∀ p : X, ¬ IsBranchPoint p) :
    Nonempty (X ≃ₜ unitInterval) := by
  obtain ⟨p, q, f, hf, hr, -, -⟩ := isArcBetween_univ_of_noBranch hD hnb
  exact ⟨((Homeomorph.Set.univ X).symm.trans ((Homeomorph.setCongr hr).symm.trans
    hf.toHomeomorph.symm))⟩

end TopologyByExample.DoubleMidset

end
end _Consolidated_012

-- Source: DoubleMidset/Reduction.lean
section _Consolidated_013

/-!
# Reduction to dendrites (Section 3)

* `boundary_bumping_open`: a component of a proper open subset `U` of a continuum has a closure
  point outside `U` (the form of boundary bumping used in Proposition 3.1).
* **Proposition 3.1** (`prop_3_1`, Loveland–Wayment): a continuum all of whose midsets are finite
  is locally connected.
* **Proposition 3.2** (`prop_3_2`): if `|M(a, b)| ≤ 2` for all distinct `a, b`, a simple closed
  curve in `X` is all of `X`.
* **Corollary 3.4** (`cor_3_4`): a continuum with the DMP is a simple closed curve or a dendrite.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Reduction.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; numeric subtype projections replaced by
`.val`/`.property`; goal-changing `show` replaced by `change`; long lines wrapped to 100 columns;
no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {X : Type u} [MetricSpace X]

theorem sgnf_lipschitz_left (a a' b y : X) : |sgnf a' b y - sgnf a b y| ≤ dist a a' := by
  unfold sgnf
  have h1 := dist_triangle y a a'
  have h2 := dist_triangle y a' a
  rw [abs_le]; constructor <;> linarith [dist_comm a a']

theorem sgnf_lipschitz_right (a b b' y : X) : |sgnf a b' y - sgnf a b y| ≤ dist b b' := by
  unfold sgnf
  have h1 := dist_triangle y b b'
  have h2 := dist_triangle y b' b
  rw [abs_le]; constructor <;> linarith [dist_comm b b']

theorem continuous_sgnf (a b : X) : Continuous (sgnf a b) :=
  (continuous_id.dist continuous_const).sub (continuous_id.dist continuous_const)

theorem sgnf_eq_zero_iff {a b y : X} : sgnf a b y = 0 ↔ y ∈ midset a b := by
  unfold sgnf midset; rw [mem_ofPred_eq, sub_eq_zero]

/-- `f` is `2`-Lipschitz in the observer. -/
theorem abs_sgnf_sub_le (a b y z : X) : |sgnf a b y - sgnf a b z| ≤ 2 * dist y z := by
  unfold sgnf
  have h1 := dist_triangle y z a
  have h2 := dist_triangle z y a
  have h3 := dist_triangle y z b
  have h4 := dist_triangle z y b
  rw [abs_le]; constructor <;> linarith [dist_comm y z]

section Bumping

variable [CompactSpace X] [ConnectedSpace X]

/-- **Boundary bumping** for components of open sets: if `U ≠ X` is open and `x ∈ U`, the
closure of the component of `U` containing `x` meets `X \ U`. -/
theorem boundary_bumping_open {U : Set X} (hU : IsOpen U) (hUne : U ≠ univ) {x : X} (hx : x ∈ U) :
    (closure (connectedComponentIn U x) \ U).Nonempty := by
  set D := connectedComponentIn U x
  by_contra h
  have hclU : closure D ⊆ U := fun y hy => by by_contra hyU; exact h ⟨y, hy, hyU⟩
  have hclD : closure D ⊆ D :=
    isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure (mem_connectedComponentIn hx)) hclU
  have hDc : IsCompact D := (closure_subset_iff_isClosed.1 hclD).isCompact
  obtain ⟨δ, hδ, hδU⟩ := hDc.exists_thickening_subset_open hU
    ((subset_closure).trans hclU)
  set V := thickening (δ / 2) D
  have hVo : IsOpen V := isOpen_thickening
  have hDV : D ⊆ V := self_subset_thickening (by positivity) D
  have hclV : closure V ⊆ U :=
    (closure_thickening_subset_cthickening _ _).trans
      ((cthickening_subset_thickening' hδ (by linarith) D).trans hδU)
  have hVne : V ≠ univ := fun e => hUne (eq_univ_of_univ_subset (e ▸ subset_closure.trans hclV))
  obtain ⟨y, hy1, hy2⟩ := boundary_bumping hVo hVne (subset_closure (hDV
    (mem_connectedComponentIn hx)))
  have : connectedComponentIn (closure V) x ⊆ D :=
    isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn (subset_closure (hDV (mem_connectedComponentIn hx))))
      ((connectedComponentIn_subset _ _).trans hclV)
  exact hy2.2 (hDV (this hy1))

end Bumping

/-- **Proposition 3.1** (Loveland–Wayment). A continuum in which every midset of distinct points
is finite is locally connected. -/
theorem prop_3_1 [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    (hfin : ∀ a b : X, a ≠ b → (midset a b).Finite) : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  by_contra hnot
  push Not at hnot
  obtain ⟨W, hWo, x, hxW, hQ⟩ := hnot
  -- a point `p` of the component `Q` which is not interior to it
  obtain ⟨p, hpQ, hpint⟩ : ∃ p ∈ connectedComponentIn W x,
      connectedComponentIn W x ∉ 𝓝 p := by
    by_contra h; push Not at h; exact hQ (isOpen_iff_mem_nhds.2 h)
  have hpW : p ∈ W := connectedComponentIn_subset _ _ hpQ
  have hQp : connectedComponentIn W p = connectedComponentIn W x :=
    (connectedComponentIn_eq hpQ).symm
  obtain ⟨y₀, hy₀⟩ := exists_ne p
  obtain ⟨r, hr, hrW⟩ := Metric.isOpen_iff.1 hWo p hpW
  set ε := min r (dist p y₀)
  have hε : 0 < ε := lt_min hr (dist_pos.2 hy₀.symm)
  set U := ball p ε
  have hUW : U ⊆ W := (ball_subset_ball (min_le_left _ _)).trans hrW
  have hUne : U ≠ univ := fun e => by
    have : y₀ ∈ U := e ▸ mem_univ y₀
    rw [mem_ball, dist_comm] at this; exact (lt_irrefl _ (this.trans_le (min_le_right _ _)))
  have hpU : p ∈ U := mem_ball_self hε
  set C := connectedComponentIn U p
  have hCQ : C ⊆ connectedComponentIn W x := by
    rw [← hQp]
    exact isPreconnected_connectedComponentIn.subset_connectedComponentIn
      (mem_connectedComponentIn hpU) ((connectedComponentIn_subset _ _).trans hUW)
  -- components of `U` are closed in `U`
  have hcl : ∀ y ∈ U, ∀ z ∈ closure (connectedComponentIn U y), z ∈ U →
      z ∈ connectedComponentIn U y := by
    intro y hy z hz hzU
    have hpc : IsPreconnected (insert z (connectedComponentIn U y)) :=
      isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
        (insert_subset hz subset_closure)
    exact hpc.subset_connectedComponentIn (mem_insert_of_mem _ (mem_connectedComponentIn hy))
      (insert_subset hzU (connectedComponentIn_subset _ _)) (mem_insert z _)
  -- the family of other components coming within `ε / 4` of `p` is infinite
  set 𝒟 : Set (Set X) := {D | ∃ y ∈ U, D = connectedComponentIn U y ∧ D ≠ C ∧
    (D ∩ ball p (ε / 4)).Nonempty}
  have h𝒟 : 𝒟.Infinite := by
    intro hfin𝒟
    have hpK : p ∉ ⋃₀ (closure '' 𝒟) := by
      rintro ⟨_, ⟨D, ⟨y, hy, rfl, hne, -⟩, rfl⟩, h⟩
      exact hne (connectedComponentIn_eq (hcl y hy p h hpU))
    have hKc : IsClosed (⋃₀ (closure '' 𝒟)) :=
      (hfin𝒟.image closure).isClosed_sUnion fun _ ⟨D, _, hD⟩ => hD ▸ isClosed_closure
    obtain ⟨s₀, hs₀, hsub⟩ := Metric.isOpen_iff.1 hKc.isOpen_compl p hpK
    have hsD : ∀ D ∈ 𝒟, Disjoint (ball p s₀) D := fun D hD =>
      disjoint_left.2 fun z hz hzD => hsub hz ⟨_, ⟨D, hD, rfl⟩, subset_closure hzD⟩
    have hball : ball p (min s₀ (ε / 4)) ⊆ C := by
      intro z hz
      have hzU : z ∈ U := ball_subset_ball ((min_le_right _ _).trans (by linarith)) hz
      by_contra hzC
      have hD : connectedComponentIn U z ∈ 𝒟 := ⟨z, hzU, rfl, fun e => hzC (e ▸
        mem_connectedComponentIn hzU), z, mem_connectedComponentIn hzU,
          ball_subset_ball (min_le_right _ _) hz⟩
      exact disjoint_left.1 (hsD _ hD) (ball_subset_ball (min_le_left _ _) hz)
        (mem_connectedComponentIn hzU)
    exact hpint (Filter.mem_of_superset (ball_mem_nhds p (lt_min hs₀ (by positivity)))
      (hball.trans hCQ))
  -- an injective sequence of such components, and boundary points `q n`
  set e := h𝒟.natEmbedding
  have hmem : ∀ n, ∃ y ∈ U, (e n : Set X) = connectedComponentIn U y ∧
      ((e n : Set X) ∩ ball p (ε / 4)).Nonempty := by
    intro n
    obtain ⟨y, hy, he, -, hb⟩ := (e n).property
    exact ⟨y, hy, he, hb⟩
  choose y hyU hye hball using hmem
  have hq : ∀ n, ∃ q ∈ closure (e n : Set X), dist p q = ε := by
    intro n
    obtain ⟨q, hqcl, hqU⟩ := boundary_bumping_open isOpen_ball hUne (hyU n)
    refine ⟨q, (hye n).symm ▸ hqcl, ?_⟩
    have h1 : q ∈ closedBall p ε := closure_ball_subset_closedBall
      (closure_mono (connectedComponentIn_subset _ _) hqcl)
    rw [mem_closedBall, dist_comm] at h1
    rw [mem_ball, dist_comm] at hqU
    linarith
  choose q hqcl hqd using hq
  obtain ⟨q₀, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq q
  have hq₀ : dist p q₀ = ε := by
    have : Tendsto (fun n => dist p (q (φ n))) atTop (𝓝 (dist p q₀)) :=
      tendsto_const_nhds.dist hlim
    simp only [hqd] at this
    exact tendsto_nhds_unique this tendsto_const_nhds
  have hpq : p ≠ q₀ := fun h => by rw [← h, dist_self] at hq₀; linarith
  -- for large `n`, the component `e (φ n)` contains a zero of `f_{p,q₀}`
  have hev : ∀ᶠ n in atTop, dist (q (φ n)) q₀ < ε / 4 :=
    (tendsto_iff_dist_tendsto_zero.1 hlim).eventually (gt_mem_nhds (by positivity))
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  have hzero : ∀ n, N ≤ n → ∃ z ∈ (e (φ n) : Set X), z ∈ midset p q₀ := by
    intro n hn
    obtain ⟨a, haD, hap⟩ := hball (φ n)
    obtain ⟨b, hbD, hbq⟩ : ∃ b ∈ (e (φ n) : Set X), dist b q₀ < ε / 2 := by
      obtain ⟨b, hbD, hb⟩ := Metric.mem_closure_iff.1 (hqcl (φ n)) (ε / 4) (by positivity)
      refine ⟨b, hbD, ?_⟩
      have := hN n hn
      linarith [dist_triangle b (q (φ n)) q₀, dist_comm (q (φ n)) b]
    have hpc : IsPreconnected (e (φ n) : Set X) := by
      rw [hye]; exact isPreconnected_connectedComponentIn
    have hfa : sgnf p q₀ a < 0 := by
      have := abs_sgnf_sub_le p q₀ a p
      rw [mem_ball] at hap
      have hfp : sgnf p q₀ p = -ε := by unfold sgnf; rw [dist_self, hq₀]; ring
      rw [abs_le] at this; linarith
    have hfb : 0 < sgnf p q₀ b := by
      have := abs_sgnf_sub_le p q₀ b q₀
      have hfq : sgnf p q₀ q₀ = ε := by unfold sgnf; rw [dist_self, dist_comm, hq₀]; ring
      rw [abs_le] at this; linarith
    obtain ⟨z, hzD, hz⟩ := hpc.intermediate_value haD hbD (continuous_sgnf p q₀).continuousOn
      ⟨hfa.le, hfb.le⟩
    exact ⟨z, hzD, sgnf_eq_zero_iff.1 hz⟩
  choose! z hzD hzM using hzero
  -- the zeros are distinct, as the components are disjoint
  have hinj : InjOn z (Ici N) := by
    intro m hm n hn hmn
    by_contra hne
    have hφne : φ m ≠ φ n := fun h => hne (hφ.injective h)
    have hene : (e (φ m) : Set X) ≠ e (φ n) := fun h =>
      hφne (e.injective (Subtype.ext h))
    have hdisj : Disjoint (e (φ m) : Set X) (e (φ n)) := by
      rw [hye (φ m), hye (φ n)]
      by_contra hd
      obtain ⟨w, hw1, hw2⟩ := not_disjoint_iff.1 hd
      apply hene
      rw [hye (φ m), hye (φ n), connectedComponentIn_eq hw1, connectedComponentIn_eq hw2]
    exact disjoint_left.1 hdisj (hzD m hm) (hmn ▸ hzD n hn)
  have hinf : (z '' Ici N).Infinite := (Set.Ici_infinite N).image hinj
  exact hinf ((hfin p q₀ hpq).subset (by rintro _ ⟨n, hn, rfl⟩; exact hzM n hn))

theorem three_le_encard_midset {a b x y z : X} (hx : x ∈ midset a b) (hy : y ∈ midset a b)
    (hz : z ∈ midset a b) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) :
    3 ≤ (midset a b).encard := by
  have : ({x, y, z} : Set X).encard = 3 := by
    rw [encard_insert_of_notMem (by simp [hxy, hxz]), encard_pair hyz]; rfl
  rw [← this]
  exact encard_le_encard (by rintro w (rfl | rfl | rfl) <;> assumption)

/-- A continuous function on `[0, 1]` with equal values at the ends takes some value twice
on `[0, 1)`. -/
theorem exists_eq_of_eq_ends {g : ℝ → ℝ} (hg : Continuous g) (h01 : g 0 = g 1) :
    ∃ s t, 0 ≤ s ∧ s < t ∧ t < 1 ∧ g s = g t := by
  by_cases hc : ∀ t ∈ Ioo (0 : ℝ) 1, g t = g 0
  · exact ⟨1 / 3, 2 / 3, by norm_num, by norm_num, by norm_num,
      (hc _ ⟨by norm_num, by norm_num⟩).trans (hc _ ⟨by norm_num, by norm_num⟩).symm⟩
  push Not at hc
  obtain ⟨t, ht, hne⟩ := hc
  set v := (g 0 + g t) / 2
  have hivt : ∀ a b : ℝ, a ≤ b → (g a < v ∧ v < g b ∨ g b < v ∧ v < g a) →
      ∃ c ∈ Ioo a b, g c = v := by
    intro a b hab h
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · obtain ⟨c, hc, hcv⟩ := intermediate_value_Icc hab hg.continuousOn ⟨h1.le, h2.le⟩
      exact ⟨c, ⟨lt_of_le_of_ne hc.1 (fun e => by rw [← e] at hcv; linarith),
        lt_of_le_of_ne hc.2 (fun e => by rw [e] at hcv; linarith)⟩, hcv⟩
    · obtain ⟨c, hc, hcv⟩ := intermediate_value_Icc' hab hg.continuousOn ⟨h1.le, h2.le⟩
      exact ⟨c, ⟨lt_of_le_of_ne hc.1 (fun e => by rw [← e] at hcv; linarith),
        lt_of_le_of_ne hc.2 (fun e => by rw [e] at hcv; linarith)⟩, hcv⟩
  have hside : g 0 < v ∧ v < g t ∨ g t < v ∧ v < g 0 := by
    rcases lt_or_gt_of_ne hne with h | h
    · right; constructor <;> simp only [v] <;> linarith
    · left; constructor <;> simp only [v] <;> linarith
  obtain ⟨s₁, hs₁, hs₁v⟩ := hivt 0 t ht.1.le hside
  obtain ⟨s₂, hs₂, hs₂v⟩ := hivt t 1 ht.2.le (by rw [← h01]; tauto)
  exact ⟨s₁, s₂, hs₁.1.le, hs₁.2.trans hs₂.1, hs₂.2, hs₁v.trans hs₂v.symm⟩

/-- **Proposition 3.2.** If `|M(a, b)| ≤ 2` for all distinct `a, b`, every simple closed curve in
`X` is all of `X`. -/
theorem prop_3_2 (h2 : MidsetsAtMostTwo X) {C : Set X} (hC : IsSimpleClosedCurve C) : C = univ := by
  refine eq_univ_of_forall fun z => ?_
  by_contra hz
  obtain ⟨c, hc, hper, hinj, -, hIco⟩ := hC.exists_param
  have hcC : ∀ t, c t ∈ C := by
    intro t
    have : c (t - ⌊t⌋) = c t := by
      have key : ∀ n : ℕ, ∀ s, c (s + n) = c s := by
        intro n; induction n with
        | zero => intro s; simp
        | succ n ih => intro s; rw [Nat.cast_succ, ← add_assoc, hper, ih]
      rcases le_or_gt 0 ⌊t⌋ with h | h
      · obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le h
        have := key n (t - ⌊t⌋); rw [hn] at this ⊢; push_cast at this ⊢
        rw [← this]; ring_nf
      · obtain ⟨n, hn⟩ := Int.exists_eq_neg_ofNat h.le
        have := key n t; rw [hn]; push_cast; rw [← this]; ring_nf
    rw [← this, ← hIco]
    exact ⟨_, ⟨Int.fract_nonneg t, Int.fract_lt_one t⟩, rfl⟩
  -- two parameters at the same distance from `z`
  obtain ⟨s, t, hs0, hst, ht1, he⟩ := exists_eq_of_eq_ends
    (show Continuous fun t => dist z (c t) from continuous_const.dist hc)
    (by have h1 := hper 0; rw [zero_add] at h1; change dist z (c 0) = dist z (c 1); rw [h1])
  have hsI : s ∈ Ico (0 : ℝ) 1 := ⟨hs0, hst.trans ht1⟩
  have htI : t ∈ Ico (0 : ℝ) 1 := ⟨hs0.trans hst.le, ht1⟩
  set a := c s
  set b := c t
  have hab : a ≠ b := fun h => hst.ne (hinj hsI htI h)
  have hzM : z ∈ midset a b := by
    exact he
  have hfa : sgnf a b (c s) < 0 := by
    unfold sgnf; rw [dist_self, zero_sub, neg_neg_iff_pos]; exact dist_pos.2 hab
  have hfb : 0 < sgnf a b (c t) := by
    unfold sgnf; rw [dist_self, sub_zero]; exact dist_pos.2 hab.symm
  have hfa' : sgnf a b (c (s + 1)) < 0 := by rw [hper]; exact hfa
  have hcont : Continuous fun u => sgnf a b (c u) := (continuous_sgnf a b).comp hc
  obtain ⟨u₁, hu₁, hu₁0⟩ := intermediate_value_Icc hst.le hcont.continuousOn ⟨hfa.le, hfb.le⟩
  obtain ⟨u₂, hu₂, hu₂0⟩ := intermediate_value_Icc' (show t ≤ s + 1 by linarith)
    hcont.continuousOn ⟨hfa'.le, hfb.le⟩
  have hu₁' : s < u₁ ∧ u₁ < t := ⟨lt_of_le_of_ne hu₁.1 (fun e => by rw [← e] at hu₁0; linarith),
    lt_of_le_of_ne hu₁.2 (fun e => by rw [e] at hu₁0; linarith)⟩
  have hu₂' : t < u₂ ∧ u₂ < s + 1 := ⟨lt_of_le_of_ne hu₂.1 (fun e => by rw [← e] at hu₂0; linarith),
    lt_of_le_of_ne hu₂.2 (fun e => by rw [e] at hu₂0; linarith)⟩
  have hM₁ : c u₁ ∈ midset a b := sgnf_eq_zero_iff.1 hu₁0
  have hM₂ : c u₂ ∈ midset a b := sgnf_eq_zero_iff.1 hu₂0
  have hne : c u₁ ≠ c u₂ := by
    intro h
    rcases lt_or_ge u₂ 1 with h1 | h1
    · exact (hu₁'.2.trans hu₂'.1).ne (hinj ⟨hs0.trans hu₁'.1.le, hu₁'.2.trans ht1⟩
        ⟨(hs0.trans hst.le).trans hu₂'.1.le, h1⟩ h)
    · have : c (u₂ - 1) = c u₂ := by rw [← hper (u₂ - 1)]; ring_nf
      rw [← this] at h
      have := hinj ⟨hs0.trans hu₁'.1.le, hu₁'.2.trans ht1⟩ ⟨by linarith, by linarith⟩ h
      linarith [hu₂'.2]
  have h3 := three_le_encard_midset hzM hM₁ hM₂ (fun e => hz (e ▸ hcC u₁))
    (fun e => hz (e ▸ hcC u₂)) hne
  exact absurd (h3.trans (h2 a b hab)) (by decide)

/-- **Corollary 3.4.** A continuum with the double midset property is a simple closed curve or a
dendrite. -/
theorem cor_3_4 [CompactSpace X] [ConnectedSpace X] [Nontrivial X] (h : HasDMP X) :
    Nonempty (X ≃ₜ Circle) ∨ IsDendrite X := by
  have hlc : LocallyConnectedSpace X := prop_3_1 fun a b hab =>
    finite_of_encard_eq_coe (h a b hab)
  have h2 : MidsetsAtMostTwo X := fun a b hab => (h a b hab).le
  by_cases hC : ∃ C : Set X, IsSimpleClosedCurve C
  · obtain ⟨C, hC⟩ := hC
    have := prop_3_2 h2 hC
    obtain ⟨e⟩ := hC
    left
    exact ⟨(Homeomorph.Set.univ X).symm.trans ((Homeomorph.setCongr this).symm.trans e)⟩
  · push Not at hC
    exact Or.inr ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, hlc, hC⟩

end TopologyByExample.DoubleMidset

end
end _Consolidated_013

-- Source: DoubleMidset/TreeStructure.lean
section _Consolidated_014

/-!
# The structure of finite trees (Lemma 2.7)

Let `T` be a dendrite with finitely many branch points, each of finite order, and let `B` be the
set of branch points. The paper proves Lemma 2.7 by induction on `|B|`. Here the edges are
obtained directly from the components of `T \ B`:

* the closure `K` of a component `W` of `T \ B` has no branch point relative to itself, so it is
  an arc `[a, b]` (`exists_seg_eq` of `NoBranch.lean`); its points other than `a, b` lie in `W`
  and have order two; an end lying in `W` is a tip;
* `W ↦ (b, component of T \ {b} containing W)`, for a branch point `b ∈ K \ W`, is injective, so
  there are finitely many components, hence finitely many tips and vertices;
* the components of `T \ V` are the sets `K \ {a, b}`, so the edges (closures of components of
  `T \ V`, see `Defs.lean`) are exactly the arcs `K`;
* the edges containing a vertex `u` correspond to the components of `T \ {u}`, so the degree of
  `u` is its number of edges.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/TreeStructure.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; numeric subtype projections replaced by
`.val`/`.property`; goal-changing `show` replaced by `change`; unused section variables omitted
via `omit ... in`; explicit set/type annotations added for Lean 4.37 elaboration; long lines
wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] (hD : ∀ C : Set T, ¬ IsSimpleClosedCurve C)

/-- The set of branch points. -/
def branchSet (T : Type u) [TopologicalSpace T] : Set T := {p | IsBranchPoint p}

/-- The component of `T \ B` containing `x`. -/
noncomputable def bcomp (x : T) : Set T := connectedComponentIn (branchSet T)ᶜ x

section Components

variable (hBf : (branchSet T).Finite)
include hBf

omit [CompactSpace T] [ConnectedSpace T] in
theorem isOpen_bcomp (x : T) : IsOpen (bcomp x) :=
  hBf.isClosed.isOpen_compl.connectedComponentIn

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
theorem bcomp_subset (x : T) : bcomp x ⊆ (branchSet T)ᶜ := connectedComponentIn_subset _ _

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
theorem mem_bcomp {x : T} (hx : x ∉ branchSet T) : x ∈ bcomp x := mem_connectedComponentIn hx

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
theorem isPreconnected_bcomp (x : T) : IsPreconnected (bcomp x) :=
  isPreconnected_connectedComponentIn

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- A point of the closure of a component of `T \ B` that is not a branch point lies in the
component. -/
theorem mem_bcomp_of_mem_closure {x y : T} (hx : x ∉ branchSet T) (hy : y ∈ closure (bcomp x))
    (hyB : y ∉ branchSet T) : y ∈ bcomp x := by
  have hpc : IsPreconnected (insert y (bcomp x)) :=
    (isPreconnected_bcomp x).subset_closure (subset_insert _ _)
      (insert_subset hy subset_closure)
  exact hpc.subset_connectedComponentIn (mem_insert_of_mem _ (mem_bcomp hx))
    (insert_subset hyB (bcomp_subset x)) (mem_insert y _)

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
theorem bcomp_eq {x y : T} (hy : y ∈ bcomp x) : bcomp y = bcomp x :=
  (connectedComponentIn_eq hy).symm

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- Two components of `T \ B` are equal or disjoint. -/
theorem bcomp_disjoint_or_eq (x y : T) : bcomp x = bcomp y ∨ Disjoint (bcomp x) (bcomp y) := by
  by_cases h : (bcomp x ∩ bcomp y).Nonempty
  · obtain ⟨z, hzx, hzy⟩ := h
    left; rw [← bcomp_eq hzx, bcomp_eq hzy]
  · right; exact disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 h)

omit [CompactSpace T] in
theorem bcomp_nontrivial [Nontrivial T] {x : T} (hx : x ∉ branchSet T) : (bcomp x).Nontrivial := by
  by_contra h
  rw [not_nontrivial_iff] at h
  have hsub : bcomp x = {x} := h.eq_singleton_of_mem (mem_bcomp hx)
  have hopen : IsOpen ({x} : Set T) := hsub ▸ isOpen_bcomp hBf x
  have := IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ ⟨x, rfl⟩
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (this ▸ mem_univ y : y ∈ ({x} : Set T))

omit hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- Points of the closure of a component `W`, other than a given branch point `w`, lie in the
component of `T \ {w}` containing `W`. -/
theorem cc_eq_of_mem_closure_bcomp {x z w : T} (hx : x ∉ branchSet T) (hw : w ∈ branchSet T)
    (hz : z ∈ closure (bcomp x)) (hzw : z ≠ w) :
    connectedComponentIn {w}ᶜ z = connectedComponentIn {w}ᶜ x := by
  have hwW : w ∉ bcomp x := fun h => bcomp_subset x h hw
  have hpc : IsPreconnected (insert z (bcomp x)) :=
    (isPreconnected_bcomp x).subset_closure (subset_insert _ _)
      (insert_subset hz subset_closure)
  have hsub : insert z (bcomp x) ⊆ {w}ᶜ := by
    rintro y (rfl | hy)
    · exact hzw
    · rintro rfl; exact hwW hy
  exact (connectedComponentIn_eq (hpc.subset_connectedComponentIn (mem_insert_of_mem _
    (mem_bcomp hx)) hsub (mem_insert z _))).symm

end Components

/-- Natural-number arithmetic in `ℕ∞`: `2 ≤ o < 3` forces `o = 2`. -/
theorem enat_eq_two {o : ℕ∞} (h1 : 2 ≤ o) (h2 : ¬ 3 ≤ o) : o = 2 := by
  induction o using ENat.recTopCoe with
  | top => exact (h2 le_top).elim
  | coe n =>
    have h1' : 2 ≤ n := by exact_mod_cast h1
    have h2' : ¬ 3 ≤ n := fun h => h2 (by exact_mod_cast h)
    have : n = 2 := by omega
    rw [this]; rfl

omit [MetricSpace T] [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- The first parameter at which a path enters a closed set. -/
theorem exists_first_entry {X : Type*} [TopologicalSpace X] {h : ℝ → X} (hh : Continuous h)
    {K : Set X} (hK : IsClosed K) (h0 : h 0 ∉ K) (h1 : h 1 ∈ K) :
    ∃ s ∈ Ioc (0 : ℝ) 1, h s ∈ K ∧ ∀ t ∈ Ico 0 s, h t ∉ K := by
  set Kp := Icc (0 : ℝ) 1 ∩ h ⁻¹' K
  have hKpc : IsCompact Kp := Metric.isCompact_of_isClosed_isBounded
    (isClosed_Icc.inter (hK.preimage hh)) ((Metric.isBounded_Icc 0 1).subset inter_subset_left)
  have hne : Kp.Nonempty := ⟨1, ⟨zero_le_one, le_rfl⟩, h1⟩
  have hs := hKpc.sInf_mem hne
  have hle : ∀ t ∈ Kp, sInf Kp ≤ t := fun t ht => csInf_le hKpc.bddBelow ht
  have hpos : 0 < sInf Kp := lt_of_le_of_ne hs.1.1 fun e => h0 (by rw [e]; exact hs.2)
  exact ⟨sInf Kp, ⟨hpos, hs.1.2⟩, hs.2, fun t ht htK =>
    absurd (hle t ⟨⟨ht.1, ht.2.le.trans hs.1.2⟩, htK⟩) (not_le.2 ht.2)⟩

section Arcs

variable (hBf : (branchSet T).Finite)
include hD hBf

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] hD hBf in
theorem noRelBranch_closure_bcomp {x : T} (hx : x ∉ branchSet T) :
    NoRelBranch (closure (bcomp x)) := by
  intro w hw z hz p hp q hq hzw hpw hqw h1 h2 h3
  by_cases hwB : w ∈ branchSet T
  · exact h1 (by rw [cc_eq_of_mem_closure_bcomp hx hwB hz hzw,
      cc_eq_of_mem_closure_bcomp hx hwB hp hpw])
  · exact hwB (three_le_order hzw hpw hqw h1 h2 h3)

/-- The closure of a component of `T \ B` is an arc. -/
theorem exists_ends [Nontrivial T] {x : T} (hx : x ∉ branchSet T) :
    ∃ a b : T, a ≠ b ∧ seg a b = closure (bcomp x) := by
  obtain ⟨a, -, b, -, hab, h⟩ := exists_seg_eq hD isClosed_closure
    (isPreconnected_bcomp x).closure ((bcomp_nontrivial hBf hx).mono subset_closure)
    (noRelBranch_closure_bcomp hx)
  exact ⟨a, b, hab, h⟩

variable {x a b : T} (hx : x ∉ branchSet T) (hab : a ≠ b) (hK : seg a b = closure (bcomp x))
include hx hab hK

omit hD hBf hx hab in
theorem end_mem_closure_left : a ∈ closure (bcomp x) := hK ▸ left_mem_seg a b

omit hBf hx hab in
theorem end_mem_closure_right : b ∈ closure (bcomp x) := hK ▸ right_mem_seg hD a b

omit hBf in
/-- Points of the closure of a component other than its two ends lie in the component. -/
theorem mem_bcomp_of_ne_ends {y : T} (hy : y ∈ closure (bcomp x)) (hya : y ≠ a) (hyb : y ≠ b) :
    y ∈ bcomp x := by
  by_contra hyW
  have hyB : y ∈ branchSet T := by
    by_contra h; exact hyW (mem_bcomp_of_mem_closure hx hy h)
  apply ends_separate hD (seg_isArcBetween hab) (hK ▸ hy) hya hyb
  rw [cc_eq_of_mem_closure_bcomp hx hyB (end_mem_closure_left hK) hya.symm,
    cc_eq_of_mem_closure_bcomp hx hyB (end_mem_closure_right hD hK) hyb.symm]

omit hBf in
/-- Points of an edge other than its ends have order two. -/
theorem order_eq_two_of_ne_ends {y : T} (hy : y ∈ closure (bcomp x)) (hya : y ≠ a)
    (hyb : y ≠ b) : order y = 2 :=
  enat_eq_two (two_le_order_of_mem_arc hD (seg_isArcBetween hab) (hK ▸ hy) hya hyb)
    (fun h => bcomp_subset x (mem_bcomp_of_ne_ends hD hx hab hK hy hya hyb) h)

/-- An end of the arc `closure W` lying in `W` is a tip. -/
theorem isTip_of_end_mem (haW : a ∈ bcomp x) : IsTip a := by
  have key : ∀ y, y ≠ a → connectedComponentIn {a}ᶜ y = connectedComponentIn {a}ᶜ b := by
    intro y hya
    by_cases hyK : y ∈ closure (bcomp x)
    · -- along the arc from `y` to `b`
      obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hab).exists_param
      rw [hK] at hgim
      obtain ⟨s, hs, rfl⟩ : y ∈ g '' Icc 0 1 := hgim ▸ hyK
      have hs0 : s ≠ 0 := fun e => hya (by rw [e, hg0])
      have hsub : g '' Icc s 1 ⊆ {a}ᶜ := by
        rintro _ ⟨t, ht, rfl⟩ he
        have : t = 0 := hg.2 ⟨hs.1.trans ht.1, ht.2⟩ ⟨le_rfl, zero_le_one⟩ (he.trans hg0.symm)
        exact hs0 (le_antisymm (this ▸ ht.1) hs.1)
      have hpc : IsPreconnected (g '' Icc s 1) := hg.isPreconnected_image
      exact connectedComponentIn_eq (hpc.subset_connectedComponentIn ⟨s, ⟨le_rfl, hs.2⟩, rfl⟩
        hsub ⟨1, ⟨hs.2, le_rfl⟩, hg1⟩)
    · -- along the arc from `y` to `a`, which enters the closure at `b`
      obtain ⟨h, hh, -, h0, h1⟩ := (seg_isArcBetween hya).exists_param
      obtain ⟨s, hs, hsK, hbefore⟩ := exists_first_entry hh.1 isClosed_closure
        (by rw [h0]; exact hyK) (by rw [h1]; exact subset_closure haW)
      have hsW : h s ∉ bcomp x := by
        intro hW
        have hop : IsOpen (h ⁻¹' bcomp x) := (isOpen_bcomp hBf x).preimage hh.1
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hop s hW
        set t := max (s - ε / 2) (s / 2)
        have ht : t ∈ Ico 0 s := ⟨le_max_of_le_right (by linarith [hs.1]),
          max_lt (by linarith) (by linarith [hs.1])⟩
        have htb : t ∈ ball s ε := by
          rw [mem_ball, Real.dist_eq, abs_lt]
          constructor
          · linarith [le_max_left (s - ε / 2) (s / 2)]
          · linarith [ht.2]
        exact hbefore t ht (subset_closure (hball htb))
      have hsb : h s = b := by
        rcases (show h s = a ∨ h s = b by
          by_contra hc; push Not at hc
          exact hsW (mem_bcomp_of_ne_ends hD hx hab hK hsK hc.1 hc.2)) with e | e
        · exact (hsW (e ▸ haW)).elim
        · exact e
      have hsub : h '' Icc 0 s ⊆ {a}ᶜ := by
        rintro _ ⟨t, ht, rfl⟩ he
        rcases eq_or_lt_of_le ht.2 with e | e
        · rw [e, hsb] at he; exact hab he.symm
        · exact hbefore t ⟨ht.1, e⟩ (he ▸ subset_closure haW)
      have hpc : IsPreconnected (h '' Icc 0 s) := hh.isPreconnected_image
      have := hpc.subset_connectedComponentIn ⟨0, ⟨le_rfl, hs.1.le⟩, h0⟩ hsub
        ⟨s, ⟨hs.1.le, le_rfl⟩, hsb⟩
      exact connectedComponentIn_eq this
  have hcomps : compsAt a = {connectedComponentIn {a}ᶜ b} := by
    ext C; constructor
    · rintro ⟨y, hya, rfl⟩; exact key y hya
    · rintro rfl; exact ⟨b, hab.symm, rfl⟩
  rw [IsTip, order_eq, hcomps, encard_singleton]

/-- The ends of the arc `closure W` are vertices. -/
theorem end_mem_vertices_left : a ∈ vertices T := by
  by_cases haW : a ∈ bcomp x
  · exact Or.inl (isTip_of_end_mem hD hBf hx hab hK haW)
  · right
    by_contra h
    exact haW (mem_bcomp_of_mem_closure hx (end_mem_closure_left hK) h)


theorem end_mem_vertices_right : b ∈ vertices T :=
  end_mem_vertices_left hD hBf hx hab.symm (by rw [seg_symm hD]; exact hK)

omit hBf in
/-- The arc from a point of `W` to the end `a` of `closure W` stays in `W ∪ {a}`. -/
theorem seg_to_end_subset {y : T} (hy : y ∈ bcomp x) : seg y a ⊆ insert a (bcomp x) := by
  have hyK : y ∈ closure (bcomp x) := subset_closure hy
  have hcy : b ∈ seg y a → b = y := by
    intro hb
    rcases eq_or_ne y a with rfl | hya
    · rw [seg_self] at hb; exact hb
    obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hab).exists_param
    obtain ⟨s, hs, rfl⟩ : y ∈ g '' Icc 0 1 := hgim ▸ hK ▸ hyK
    have hs0 : (0 : ℝ) ≠ s := fun e => hya (by rw [← e, hg0])
    obtain ⟨k, hk, hk0, hk1, hkim⟩ := hg.exists_subarc ⟨le_rfl, zero_le_one⟩ hs hs0
    have hseg : seg (g s) a = g '' uIcc 0 s := by
      rw [seg_symm hD, seg_eq hD (show IsArcBetween (k '' Icc 0 1) a (g s) by
        have := hk.isArcBetween; rwa [hk0, hk1, hg0] at this), hkim]
    rw [hseg, uIcc_of_le hs.1] at hb
    obtain ⟨t, ht, hte⟩ := hb
    have : t = 1 := hg.2 ⟨ht.1, ht.2.trans hs.2⟩ ⟨zero_le_one, le_rfl⟩ (hte.trans hg1.symm)
    rw [← hg1, show s = 1 from le_antisymm hs.2 (this ▸ ht.2)]
  intro z hz
  have hzK : z ∈ closure (bcomp x) := seg_subset hD (isPreconnected_bcomp x).closure hyK
    (end_mem_closure_left hK) hz
  by_cases hza : z = a
  · exact Or.inl hza
  by_cases hzb : z = b
  · subst hzb; exact Or.inr (hcy hz ▸ hy)
  exact Or.inr (mem_bcomp_of_ne_ends hD hx hab hK hzK hza hzb)

end Arcs

/-- The graph of a finite tree on its vertices: two distinct vertices are adjacent if they lie
on a common edge. -/
def treeGraph (T : Type u) [MetricSpace T] : SimpleGraph (vertices T) where
  Adj u v := (u : T) ≠ v ∧ ∃ ℓ, IsEdge ℓ ∧ (u : T) ∈ ℓ ∧ (v : T) ∈ ℓ
  symm := ⟨fun _ _ ⟨h, ℓ, hℓ, hu, hv⟩ => ⟨h.symm, ℓ, hℓ, hv, hu⟩⟩
  loopless := ⟨fun _ ⟨h, _⟩ => h rfl⟩

/-- The set of components of `T \ B`. -/
def bcomps (T : Type u) [MetricSpace T] : Set (Set T) :=
  {W | ∃ x, x ∉ branchSet T ∧ W = bcomp x}

section Finite

variable [Nontrivial T] (hBf : (branchSet T).Finite)
include hD hBf

/-- Two components of `T \ B` with a common boundary point `w` lie in different components of
`T \ {w}`. -/
theorem bcomp_eq_of_cc_eq {x₁ x₂ w : T} (hx₁ : x₁ ∉ branchSet T) (hx₂ : x₂ ∉ branchSet T)
    (hw₁ : w ∈ closure (bcomp x₁)) (hw₁' : w ∉ bcomp x₁) (hw₂ : w ∈ closure (bcomp x₂))
    (hw₂' : w ∉ bcomp x₂) (h : connectedComponentIn {w}ᶜ x₁ = connectedComponentIn {w}ᶜ x₂) :
    bcomp x₁ = bcomp x₂ := by
  rcases bcomp_disjoint_or_eq x₁ x₂ with e | hdisj
  · exact e
  exfalso
  -- `w` is an end of both arcs
  have hend : ∀ {x : T}, x ∉ branchSet T → w ∈ closure (bcomp x) → w ∉ bcomp x →
      ∃ c, w ≠ c ∧ seg w c = closure (bcomp x) := by
    intro x hx hw hw'
    obtain ⟨a, b, hab, hK⟩ := exists_ends hD hBf hx
    by_cases hwa : w = a
    · subst hwa; exact ⟨b, hab, hK⟩
    by_cases hwb : w = b
    · subst hwb; exact ⟨a, hab.symm, by rw [seg_symm hD]; exact hK⟩
    exact (hw' (mem_bcomp_of_ne_ends hD hx hab hK hw hwa hwb)).elim
  obtain ⟨c₁, hwc₁, hK₁⟩ := hend hx₁ hw₁ hw₁'
  obtain ⟨c₂, hwc₂, hK₂⟩ := hend hx₂ hw₂ hw₂'
  have hs₁ := seg_to_end_subset hD hx₁ hwc₁ hK₁ (mem_bcomp hx₁)
  have hs₂ := seg_to_end_subset hD hx₂ hwc₂ hK₂ (mem_bcomp hx₂)
  have hxw₁ : x₁ ≠ w := fun e => hw₁' (e ▸ mem_bcomp hx₁)
  have hxw₂ : x₂ ≠ w := fun e => hw₂' (e ▸ mem_bcomp hx₂)
  have hmeet : seg x₁ w ∩ seg w x₂ ⊆ {w} := by
    rintro z ⟨hz₁, hz₂⟩
    rw [seg_symm hD] at hz₂
    rcases hs₁ hz₁ with e | h1
    · exact e
    rcases hs₂ hz₂ with e | h2
    · exact e
    exact (disjoint_left.1 hdisj h1 h2).elim
  have harc := (seg_isArcBetween hxw₁).union (seg_isArcBetween hxw₂.symm) hmeet
  exact ends_separate hD harc (Or.inl (right_mem_seg hD _ _)) hxw₁.symm hxw₂.symm h

/-- There are finitely many components of `T \ B`. -/
theorem bcomps_finite (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) : (bcomps T).Finite := by
  -- the target: pairs (branch point, component of its complement)
  set S : Set (T × Set T) := ⋃ b ∈ branchSet T, (fun C => (b, C)) '' compsAt b
  have hS : S.Finite := hBf.biUnion fun b hb =>
    (encard_ne_top_iff.1 (by rw [← order_eq]; exact hBo b hb)).image _
  -- components with nonempty boundary inject into `S`
  have hsplit : bcomps T ⊆ {univ} ∪ {W | W ∈ bcomps T ∧ (closure W \ W).Nonempty} := by
    intro W hW
    by_cases h : (closure W \ W).Nonempty
    · exact Or.inr ⟨hW, h⟩
    · left
      obtain ⟨x, hx, rfl⟩ := hW
      have hcl : closure (bcomp x) ⊆ bcomp x := fun y hy => by
        by_contra hyW; exact h ⟨y, hy, hyW⟩
      have := IsClopen.eq_univ ⟨closure_subset_iff_isClosed.1 hcl, isOpen_bcomp hBf x⟩
        ⟨x, mem_bcomp hx⟩
      exact this
  refine (finite_singleton _).union ?_ |>.subset hsplit
  have hchoice : ∀ W ∈ {W | W ∈ bcomps T ∧ (closure W \ W).Nonempty},
      ∃ p : T × Set T, p ∈ S ∧ ∃ x, x ∉ branchSet T ∧ W = bcomp x ∧ p.1 ∈ closure W \ W ∧
        p.2 = connectedComponentIn {p.1}ᶜ x := by
    rintro W ⟨⟨x, hx, rfl⟩, ⟨w, hw, hw'⟩⟩
    have hwB : w ∈ branchSet T := by
      by_contra h; exact hw' (mem_bcomp_of_mem_closure hx hw h)
    have hxw : x ≠ w := fun e => hw' (e ▸ mem_bcomp hx)
    exact ⟨(w, connectedComponentIn {w}ᶜ x), mem_biUnion hwB ⟨_, ⟨x, hxw, rfl⟩, rfl⟩,
      x, hx, rfl, ⟨hw, hw'⟩, rfl⟩
  choose! f hfS hf using hchoice
  refine Finite.of_finite_image (f := f) (hS.subset ?_) ?_
  · rintro _ ⟨W, hW, rfl⟩; exact hfS W hW
  · intro W₁ hW₁ W₂ hW₂ he
    obtain ⟨x₁, hx₁, rfl, hb₁, hc₁⟩ := hf W₁ hW₁
    obtain ⟨x₂, hx₂, rfl, hb₂, hc₂⟩ := hf W₂ hW₂
    rw [he] at hb₁ hc₁
    exact bcomp_eq_of_cc_eq hD hBf hx₁ hx₂ hb₁.1 hb₁.2 hb₂.1 hb₂.2 (hc₁.symm.trans hc₂)

/-- The set of vertices is finite. -/
theorem vertices_finite (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) : (vertices T).Finite := by
  have htips : {p : T | IsTip p}.Finite := by
    refine ((bcomps_finite hD hBf hBo).biUnion fun W hW =>
      (show {y | y ∈ closure W ∧ order y ≠ 2}.Finite from ?_)).subset ?_
    · obtain ⟨x, hx, rfl⟩ := hW
      obtain ⟨a, b, hab, hK⟩ := exists_ends hD hBf hx
      refine (toFinite {a, b}).subset fun y ⟨hy, hy2⟩ => ?_
      by_contra h
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at h
      exact hy2 (order_eq_two_of_ne_ends hD hx hab hK hy h.1 h.2)
    · intro y hy
      have hyB : y ∉ branchSet T := fun h => by
        have h' : (3 : ℕ∞) ≤ 1 := hy ▸ h
        exact absurd h' (by decide)
      refine mem_biUnion ⟨y, hyB, rfl⟩ ⟨subset_closure (mem_bcomp hyB), ?_⟩
      rw [show order y = 1 from hy]; decide
  exact (htips.union hBf).subset fun p hp => hp


omit [Nontrivial T] hD hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
theorem branchSet_subset_vertices : branchSet T ⊆ vertices T := fun _ h => Or.inr h

omit [Nontrivial T] hD hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- The open arc of a parametrization. -/
theorem seg_diff_ends_eq {a b : T} {g : ℝ → T} (hg : IsArcParam g) (hgim : g '' Icc 0 1 = seg a b)
    (hg0 : g 0 = a) (hg1 : g 1 = b) : seg a b \ {a, b} = g '' Ioo 0 1 := by
  rw [← hgim]; ext y; constructor
  · rintro ⟨⟨t, ht, rfl⟩, hy⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hy
    exact ⟨t, ⟨lt_of_le_of_ne ht.1 (fun e => hy.1 (by rw [← e, hg0])),
      lt_of_le_of_ne ht.2 (fun e => hy.2 (by rw [e, hg1]))⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩
    refine ⟨⟨t, Ioo_subset_Icc_self ht, rfl⟩, ?_⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or]
    exact ⟨fun e => ht.1.ne' (hg.2 ⟨ht.1.le, ht.2.le⟩ ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm)),
      fun e => ht.2.ne (hg.2 ⟨ht.1.le, ht.2.le⟩ ⟨zero_le_one, le_rfl⟩ (e.trans hg1.symm))⟩

omit [Nontrivial T] hD hBf in
theorem closure_seg_diff_ends {a b : T} (hab : a ≠ b) : closure (seg a b \ {a, b}) = seg a b := by
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hab).exists_param
  rw [seg_diff_ends_eq hg hgim hg0 hg1]
  apply Subset.antisymm
  · rw [← hgim]
    exact closure_minimal (image_mono Ioo_subset_Icc_self) hg.isCompact_image.isClosed
  · rw [← hgim, ← closure_Ioo (zero_ne_one' ℝ)]
    exact image_closure_subset_closure_image hg.1

omit [Nontrivial T] hD hBf in
theorem isPreconnected_seg_diff_ends {a b : T} (hab : a ≠ b) :
    IsPreconnected (seg a b \ {a, b}) := by
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hab).exists_param
  rw [seg_diff_ends_eq hg hgim hg0 hg1]; exact hg.isPreconnected_image_Ioo

omit [Nontrivial T] in
/-- **Open edges.** The component of `T \ V` containing an edge point `x` is the open arc of the
closure of the component of `T \ B` containing `x`. -/
theorem cc_vertices_eq {x a b : T} (hx : x ∉ vertices T) (hab : a ≠ b)
    (hK : seg a b = closure (bcomp x)) :
    connectedComponentIn (vertices T)ᶜ x = seg a b \ {a, b} := by
  have hxB : x ∉ branchSet T := fun h => hx (branchSet_subset_vertices h)
  have ha := end_mem_vertices_left hD hBf hxB hab hK
  have hb := end_mem_vertices_right hD hBf hxB hab hK
  have hsubV : seg a b \ {a, b} ⊆ (vertices T)ᶜ := by
    rintro y ⟨hy, hy'⟩ hyV
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hy'
    have h2 := order_eq_two_of_ne_ends hD hxB hab hK (hK ▸ hy) hy'.1 hy'.2
    rcases hyV with h | h
    · rw [IsTip, h2] at h; exact absurd h (by decide)
    · rw [IsBranchPoint, h2] at h; exact absurd h (by decide)
  have hxK : x ∈ seg a b \ {a, b} := by
    refine ⟨hK ▸ subset_closure (mem_bcomp hxB), ?_⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or]
    exact ⟨fun e => hx (e ▸ ha), fun e => hx (e ▸ hb)⟩
  apply Subset.antisymm
  · intro y hy
    have hyW : y ∈ bcomp x :=
      (isPreconnected_connectedComponentIn (F := (vertices T)ᶜ)
        (x := x)).subset_connectedComponentIn
        (mem_connectedComponentIn hx)
        (show connectedComponentIn (vertices T)ᶜ x ⊆ (branchSet T)ᶜ from
          fun _ hz hzB => (connectedComponentIn_subset _ _ hz : _ ∉ vertices T)
            (branchSet_subset_vertices hzB)) hy
    have hyV : y ∉ vertices T := connectedComponentIn_subset _ _ hy
    refine ⟨hK ▸ subset_closure hyW, ?_⟩
    simp only [mem_insert_iff, mem_singleton_iff, not_or]
    exact ⟨fun e => hyV (e ▸ ha), fun e => hyV (e ▸ hb)⟩
  · exact (isPreconnected_seg_diff_ends hab).subset_connectedComponentIn hxK hsubV

/-- **Edges** are the closures of the components of `T \ B`. -/
theorem isEdge_iff {ℓ : Set T} :
    IsEdge ℓ ↔ ∃ x, x ∉ branchSet T ∧ ℓ = closure (bcomp x) := by
  constructor
  · rintro ⟨W, ⟨x, hx, rfl⟩, rfl⟩
    have hxB : x ∉ branchSet T := fun h => hx (branchSet_subset_vertices h)
    obtain ⟨a, b, hab, hK⟩ := exists_ends hD hBf hxB
    refine ⟨x, hxB, ?_⟩
    rw [cc_vertices_eq hD hBf hx hab hK, closure_seg_diff_ends hab, hK]
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨a, b, hab, hK⟩ := exists_ends hD hBf hx
    obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hab).exists_param
    set y := g (1 / 2)
    have hyo : y ∈ seg a b \ {a, b} := by
      rw [seg_diff_ends_eq hg hgim hg0 hg1]; exact ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩
    have hyW : y ∈ bcomp x := by
      refine mem_bcomp_of_ne_ends hD hx hab hK (hK ▸ hyo.1) ?_ ?_ <;>
      · intro e; apply hyo.2; simp [e]
    have hyB : y ∉ branchSet T := bcomp_subset x hyW
    have hK' : seg a b = closure (bcomp y) := by rw [bcomp_eq hyW]; exact hK
    have hyV : y ∉ vertices T := by
      rintro (h | h)
      · have := order_eq_two_of_ne_ends hD hyB hab hK' (hK' ▸ hyo.1)
          (fun e => hyo.2 (by simp [e])) (fun e => hyo.2 (by simp [e]))
        rw [IsTip, this] at h; exact absurd h (by decide)
      · exact hyB h
    refine ⟨_, ⟨y, hyV, rfl⟩, ?_⟩
    rw [cc_vertices_eq hD hBf hyV hab hK', closure_seg_diff_ends hab, hK]

/-- Every edge is an arc whose only vertices are its two ends. -/
theorem edge_isArc {ℓ : Set T} (hℓ : IsEdge ℓ) :
    ∃ a b : T, a ≠ b ∧ seg a b = ℓ ∧ ℓ ∩ vertices T = {a, b} := by
  obtain ⟨x, hx, rfl⟩ := (isEdge_iff hD hBf).1 hℓ
  obtain ⟨a, b, hab, hK⟩ := exists_ends hD hBf hx
  refine ⟨a, b, hab, hK, Subset.antisymm ?_ ?_⟩
  · rintro y ⟨hy, hyV⟩
    by_contra h
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at h
    have h2 := order_eq_two_of_ne_ends hD hx hab hK hy h.1 h.2
    rcases hyV with h' | h'
    · rw [IsTip, h2] at h'; exact absurd h' (by decide)
    · rw [IsBranchPoint, h2] at h'; exact absurd h' (by decide)
  · rintro y (rfl | rfl)
    · exact ⟨end_mem_closure_left hK, end_mem_vertices_left hD hBf hx hab hK⟩
    · exact ⟨end_mem_closure_right hD hK, end_mem_vertices_right hD hBf hx hab hK⟩

/-- Two distinct edges meet only in vertices. -/
theorem edge_inter_subset {ℓ ℓ' : Set T} (hℓ : IsEdge ℓ) (hℓ' : IsEdge ℓ') (hne : ℓ ≠ ℓ') :
    ℓ ∩ ℓ' ⊆ vertices T := by
  obtain ⟨x, hx, rfl⟩ := (isEdge_iff hD hBf).1 hℓ
  obtain ⟨x', hx', rfl⟩ := (isEdge_iff hD hBf).1 hℓ'
  rintro y ⟨hy, hy'⟩
  by_contra hyV
  have hyB : y ∉ branchSet T := fun h => hyV (branchSet_subset_vertices h)
  have h1 := mem_bcomp_of_mem_closure hx hy hyB
  have h2 := mem_bcomp_of_mem_closure hx' hy' hyB
  exact hne (by rw [← bcomp_eq h1, ← bcomp_eq h2])

/-- Two distinct edges meet in at most one point. -/
theorem edge_inter_subsingleton {ℓ ℓ' : Set T} (hℓ : IsEdge ℓ) (hℓ' : IsEdge ℓ')
    (hne : ℓ ≠ ℓ') : (ℓ ∩ ℓ').Subsingleton := by
  intro y hy z hz
  by_contra hyz
  obtain ⟨a, b, hab, rfl, hV⟩ := edge_isArc hD hBf hℓ
  obtain ⟨a', b', hab', rfl, hV'⟩ := edge_isArc hD hBf hℓ'
  have hyV := edge_inter_subset hD hBf hℓ hℓ' hne hy
  have hzV := edge_inter_subset hD hBf hℓ hℓ' hne hz
  have hy1 : y = a ∨ y = b := by
    have : y ∈ seg a b ∩ vertices T := ⟨hy.1, hyV⟩; rw [hV] at this; exact this
  have hz1 : z = a ∨ z = b := by
    have : z ∈ seg a b ∩ vertices T := ⟨hz.1, hzV⟩; rw [hV] at this; exact this
  have hy2 : y = a' ∨ y = b' := by
    have : y ∈ seg a' b' ∩ vertices T := ⟨hy.2, hyV⟩; rw [hV'] at this; exact this
  have hz2 : z = a' ∨ z = b' := by
    have : z ∈ seg a' b' ∩ vertices T := ⟨hz.2, hzV⟩; rw [hV'] at this; exact this
  apply hne
  have e1 : seg a b = seg y z := by
    rcases hy1 with rfl | rfl <;> rcases hz1 with rfl | rfl
    · exact (hyz rfl).elim
    · rfl
    · exact seg_symm hD _ _
    · exact (hyz rfl).elim
  have e2 : seg a' b' = seg y z := by
    rcases hy2 with rfl | rfl <;> rcases hz2 with rfl | rfl
    · exact (hyz rfl).elim
    · rfl
    · exact seg_symm hD _ _
    · exact (hyz rfl).elim
  rw [e1, e2]

/-- The set of edges is finite. -/
theorem edges_finite (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) :
    {ℓ : Set T | IsEdge ℓ}.Finite := by
  refine ((bcomps_finite hD hBf hBo).image closure).subset ?_
  intro ℓ hℓ
  obtain ⟨x, hx, rfl⟩ := (isEdge_iff hD hBf).1 hℓ
  exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩

omit [CompactSpace T] [LocallyConnectedSpace T] hD hBf in
/-- The complement of a finite set is dense in a connected nontrivial space. -/
theorem dense_compl_finite {F : Set T} (hF : F.Finite) : Dense Fᶜ := by
  rw [dense_iff_inter_open]
  intro U hU ⟨u, hu⟩
  by_contra h
  have h' : U ⊆ F := fun y hy => by by_contra hyF; exact h ⟨y, hy, hyF⟩
  have hUf : U.Finite := hF.subset h'
  have hopen : IsOpen ({u} : Set T) := by
    have : ({u} : Set T) = U ∩ (U \ {u})ᶜ := by
      ext y; simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, mem_sdiff, not_and,
        not_not]
      constructor
      · rintro rfl; exact ⟨hu, fun _ => rfl⟩
      · rintro ⟨hy, h⟩; exact h hy
    rw [this]; exact hU.inter (hUf.subset sdiff_subset).isClosed.isOpen_compl
  have := IsClopen.eq_univ ⟨isClosed_singleton, hopen⟩ ⟨u, rfl⟩
  obtain ⟨y, hy⟩ := exists_ne u
  exact hy (this ▸ mem_univ y : y ∈ ({u} : Set T))

/-- The edges cover `T`. -/
theorem sUnion_edges (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) :
    ⋃₀ {ℓ : Set T | IsEdge ℓ} = univ := by
  refine eq_univ_of_forall fun y => ?_
  have hcl : closure (branchSet T)ᶜ = univ := (dense_compl_finite hBf).closure_eq
  have hunion : (branchSet T)ᶜ = ⋃ W ∈ bcomps T, W := by
    ext z; constructor
    · intro hz; exact mem_biUnion ⟨z, hz, rfl⟩ (mem_bcomp hz)
    · intro hz
      obtain ⟨W, ⟨x, hx, rfl⟩, hzW⟩ := mem_iUnion₂.1 hz
      exact bcomp_subset x hzW
  have hy : y ∈ closure (⋃ W ∈ bcomps T, W) := by rw [← hunion, hcl]; exact mem_univ y
  rw [(bcomps_finite hD hBf hBo).closure_biUnion] at hy
  obtain ⟨W, ⟨x, hx, rfl⟩, hyW⟩ := mem_iUnion₂.1 hy
  exact ⟨_, (isEdge_iff hD hBf).2 ⟨x, hx, rfl⟩, hyW⟩


/-- A vertex of an edge is one of its two ends; so an edge containing the vertex `u` is an arc
from `u`. -/
theorem edge_eq_seg_of_mem {ℓ : Set T} (hℓ : IsEdge ℓ) {u : T} (hu : u ∈ vertices T)
    (huℓ : u ∈ ℓ) : ∃ c, u ≠ c ∧ seg u c = ℓ := by
  obtain ⟨a, b, hab, rfl, hV⟩ := edge_isArc hD hBf hℓ
  have : u ∈ seg a b ∩ vertices T := ⟨huℓ, hu⟩
  rw [hV] at this
  rcases this with rfl | rfl
  · exact ⟨b, hab, rfl⟩
  · exact ⟨a, hab.symm, seg_symm hD _ _⟩

omit [Nontrivial T] hD hBf in
/-- An arc minus one end is connected. -/
theorem isPreconnected_seg_diff_left {u c : T} (huc : u ≠ c) : IsPreconnected (seg u c \ {u}) := by
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween huc).exists_param
  have : seg u c \ {u} = g '' Ioc 0 1 := by
    rw [← hgim]; ext y; constructor
    · rintro ⟨⟨t, ht, rfl⟩, hy⟩
      exact ⟨t, ⟨lt_of_le_of_ne ht.1 (fun e => hy (by rw [← e, hg0]; rfl)), ht.2⟩, rfl⟩
    · rintro ⟨t, ht, rfl⟩
      exact ⟨⟨t, Ioc_subset_Icc_self ht, rfl⟩, fun e => ht.1.ne'
        (hg.2 (Ioc_subset_Icc_self ht) ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm))⟩
  rw [this]; exact hg.isPreconnected_image_Ioc

omit [Nontrivial T] hD hBf [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] in
/-- A point of the closure of a component of `T \ {u}` other than `u` lies in it. -/
theorem mem_cc_of_mem_closure {u y z : T} (hz : z ∈ closure (connectedComponentIn {u}ᶜ y))
    (hzu : z ≠ u) (hyu : y ≠ u) : z ∈ connectedComponentIn {u}ᶜ y := by
  have hpc : IsPreconnected (insert z (connectedComponentIn {u}ᶜ y)) :=
    isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
      (insert_subset hz subset_closure)
  exact hpc.subset_connectedComponentIn (mem_insert_of_mem _ (mem_connectedComponentIn hyu))
    (insert_subset hzu (connectedComponentIn_subset _ _)) (mem_insert z _)

/-- **Degrees.** The order of a vertex equals the number of edges containing it. -/
theorem order_eq_encard_edges (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) {u : T}
    (hu : u ∈ vertices T) : order u = {ℓ : Set T | IsEdge ℓ ∧ u ∈ ℓ}.encard := by
  set E := {ℓ : Set T | IsEdge ℓ ∧ u ∈ ℓ}
  have hc : ∀ ℓ ∈ E, ∃ c, u ≠ c ∧ seg u c = ℓ := fun ℓ hℓ =>
    edge_eq_seg_of_mem hD hBf hℓ.1 hu hℓ.2
  choose! c hcu hcℓ using hc
  set Φ : Set T → Set T := fun ℓ => connectedComponentIn {u}ᶜ (c ℓ)
  -- every point of `ℓ \ {u}` lies in `Φ ℓ`
  have hΦ : ∀ ℓ ∈ E, ∀ y ∈ ℓ, y ≠ u → connectedComponentIn {u}ᶜ y = Φ ℓ := by
    intro ℓ hℓ y hy hyu
    have hpc := isPreconnected_seg_diff_left (hcu ℓ hℓ)
    have hsub : seg u (c ℓ) \ {u} ⊆ {u}ᶜ := fun z hz => hz.2
    have hcmem : c ℓ ∈ seg u (c ℓ) \ {u} := ⟨right_mem_seg hD _ _, (hcu ℓ hℓ).symm⟩
    have hymem : y ∈ seg u (c ℓ) \ {u} := ⟨(hcℓ ℓ hℓ).symm ▸ hy, hyu⟩
    exact connectedComponentIn_eq (hpc.subset_connectedComponentIn hymem hsub hcmem)
  have hinj : InjOn Φ E := by
    intro ℓ₁ h₁ ℓ₂ h₂ he
    by_contra hne
    have hint : seg u (c ℓ₁) ∩ seg u (c ℓ₂) ⊆ {u} := by
      intro z hz
      rw [hcℓ ℓ₁ h₁, hcℓ ℓ₂ h₂] at hz
      exact (edge_inter_subsingleton hD hBf h₁.1 h₂.1 hne) hz ⟨h₁.2, h₂.2⟩
    have harc := (seg_isArcBetween (hcu ℓ₁ h₁)).symm.union (seg_isArcBetween (hcu ℓ₂ h₂)) hint
    exact ends_separate hD harc (Or.inl (left_mem_seg u _)) (hcu ℓ₁ h₁) (hcu ℓ₂ h₂) he
  have himage : Φ '' E = compsAt u := by
    apply Subset.antisymm
    · rintro _ ⟨ℓ, hℓ, rfl⟩; exact ⟨c ℓ, (hcu ℓ hℓ).symm, rfl⟩
    · rintro C ⟨y, hyu, rfl⟩
      -- a neighbourhood of `u` covered by the edges at `u`
      set N := (⋃₀ {ℓ : Set T | IsEdge ℓ ∧ u ∉ ℓ})ᶜ ∩ (vertices T \ {u})ᶜ
      have hNo : IsOpen N := by
        refine IsOpen.inter ?_ ?_
        · refine (Finite.isClosed_sUnion ((edges_finite hD hBf hBo).subset
            (t := {ℓ : Set T | IsEdge ℓ ∧ u ∉ ℓ}) fun _ hℓ => hℓ.1) fun ℓ hℓ => ?_).isOpen_compl
          obtain ⟨a, b, -, rfl, -⟩ := edge_isArc hD hBf hℓ.1
          exact (isCompact_seg a b).isClosed
        · exact ((vertices_finite hD hBf hBo).subset sdiff_subset).isClosed.isOpen_compl
      have huN : u ∈ N := ⟨fun ⟨ℓ, hℓ, huℓ⟩ => hℓ.2 huℓ, fun h => h.2 rfl⟩
      have hucl : u ∈ closure (connectedComponentIn {u}ᶜ y) := by
        by_contra hucl
        have hcl : closure (connectedComponentIn {u}ᶜ y) ⊆ connectedComponentIn {u}ᶜ y :=
          fun z hz => mem_cc_of_mem_closure hz (fun e => hucl (e ▸ hz)) hyu
        have := IsClopen.eq_univ ⟨closure_subset_iff_isClosed.1 hcl,
          isOpen_compl_singleton.connectedComponentIn⟩ ⟨y, mem_connectedComponentIn hyu⟩
        exact (connectedComponentIn_subset _ _ (this ▸ mem_univ u : u ∈ _) : u ∈ ({u}ᶜ : Set T))
          rfl
      obtain ⟨z, hzN, hzC⟩ := mem_closure_iff.1 hucl N hNo huN
      have hzu : z ≠ u := connectedComponentIn_subset _ _ hzC
      have hzV : z ∉ vertices T := fun h => hzN.2 ⟨h, hzu⟩
      obtain ⟨ℓ, hℓ, hzℓ⟩ : z ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
        rw [sUnion_edges hD hBf hBo]; exact mem_univ z
      have huℓ : u ∈ ℓ := by
        by_contra h; exact hzN.1 ⟨ℓ, ⟨hℓ, h⟩, hzℓ⟩
      refine ⟨ℓ, ⟨hℓ, huℓ⟩, ?_⟩
      rw [← hΦ ℓ ⟨hℓ, huℓ⟩ z hzℓ hzu]
      exact (connectedComponentIn_eq hzC).symm
  rw [order_eq, ← himage, hinj.encard_image]


/-- An edge containing two distinct vertices is the arc between them. -/
theorem edge_eq_seg_of_two {ℓ : Set T} (hℓ : IsEdge ℓ) {u v : T} (hu : u ∈ vertices T)
    (hv : v ∈ vertices T) (huℓ : u ∈ ℓ) (hvℓ : v ∈ ℓ) (huv : u ≠ v) : seg u v = ℓ := by
  obtain ⟨a, b, hab, rfl, hV⟩ := edge_isArc hD hBf hℓ
  have h1 : u ∈ seg a b ∩ vertices T := ⟨huℓ, hu⟩
  have h2 : v ∈ seg a b ∩ vertices T := ⟨hvℓ, hv⟩
  rw [hV] at h1 h2
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl
  · exact (huv rfl).elim
  · rfl
  · exact seg_symm hD _ _
  · exact (huv rfl).elim

/-- The points of an edge other than its ends are not vertices. -/
theorem edge_diff_ends_inter_vertices {u v : T} (huv : u ≠ v) (hℓ : IsEdge (seg u v))
    (hu : u ∈ vertices T) (hv : v ∈ vertices T) : (seg u v \ {u, v}) ∩ vertices T = ∅ := by
  obtain ⟨a, b, hab, -, hV⟩ := edge_isArc hD hBf hℓ
  have hu' : u ∈ seg u v ∩ vertices T := ⟨left_mem_seg u v, hu⟩
  have hv' : v ∈ seg u v ∩ vertices T := ⟨right_mem_seg hD u v, hv⟩
  rw [hV] at hu' hv'
  have hends : ({u, v} : Set T) = {a, b} := by
    rcases hu' with rfl | rfl <;> rcases hv' with rfl | rfl
    · exact (huv rfl).elim
    · rfl
    · exact pair_comm _ _
    · exact (huv rfl).elim
  ext y; simp only [mem_inter_iff, mem_sdiff, mem_empty_iff_false, iff_false, not_and]
  intro hy hyV
  have : y ∈ seg u v ∩ vertices T := ⟨hy.1, hyV⟩
  rw [hV, ← hends] at this
  exact hy.2 this

theorem treeGraph_preconnected (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) :
    (treeGraph T).Preconnected := by
  intro u₀ v₀
  set R : Set T := {v | ∃ hv : v ∈ vertices T, (treeGraph T).Reachable u₀ ⟨v, hv⟩}
  have hR : ∀ ℓ, IsEdge ℓ → ∀ v ∈ R, v ∈ ℓ → ∀ w ∈ vertices T, w ∈ ℓ → w ∈ R := by
    rintro ℓ hℓ v ⟨hv, hr⟩ hvℓ w hw hwℓ
    by_cases hvw : v = w
    · subst hvw; exact ⟨hv, hr⟩
    exact ⟨hw, hr.trans (SimpleGraph.Adj.reachable ⟨hvw, ℓ, hℓ, hvℓ, hwℓ⟩)⟩
  set P := ⋃₀ {ℓ : Set T | IsEdge ℓ ∧ ∃ v ∈ R, v ∈ ℓ}
  set Q := ⋃₀ {ℓ : Set T | IsEdge ℓ ∧ ∀ v ∈ R, v ∉ ℓ}
  have hclosed : ∀ 𝒮 : Set (Set T), 𝒮 ⊆ {ℓ | IsEdge ℓ} → IsClosed (⋃₀ 𝒮) := fun 𝒮 h𝒮 =>
    Finite.isClosed_sUnion ((edges_finite hD hBf hBo).subset h𝒮) fun ℓ hℓ => by
      obtain ⟨a, b, -, rfl, -⟩ := edge_isArc hD hBf (h𝒮 hℓ)
      exact (isCompact_seg a b).isClosed
  have hPQ : Pᶜ = Q := by
    ext y; constructor
    · intro hy
      obtain ⟨ℓ, hℓ, hyℓ⟩ : y ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
        rw [sUnion_edges hD hBf hBo]; exact mem_univ y
      refine ⟨ℓ, ⟨hℓ, fun v hv hvℓ => hy ⟨ℓ, ⟨hℓ, v, hv, hvℓ⟩, hyℓ⟩⟩, hyℓ⟩
    · rintro ⟨ℓ', ⟨hℓ', hnot⟩, hyℓ'⟩ ⟨ℓ, ⟨hℓ, v, hv, hvℓ⟩, hyℓ⟩
      have hne : ℓ ≠ ℓ' := fun e => hnot v hv (e ▸ hvℓ)
      have hyV := edge_inter_subset hD hBf hℓ hℓ' hne ⟨hyℓ, hyℓ'⟩
      exact hnot y (hR ℓ hℓ v hv hvℓ y hyV hyℓ) hyℓ'
  have hPo : IsOpen P := by
    rw [← isClosed_compl_iff, hPQ]; exact hclosed _ fun ℓ hℓ => hℓ.1
  have hPc : IsClosed P := hclosed _ fun ℓ hℓ => hℓ.1
  have hP : P.Nonempty := by
    obtain ⟨ℓ, hℓ, hℓu⟩ : (u₀ : T) ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
      rw [sUnion_edges hD hBf hBo]; exact mem_univ _
    exact ⟨u₀, ℓ, ⟨hℓ, u₀, ⟨u₀.property, SimpleGraph.Reachable.refl _⟩, hℓu⟩, hℓu⟩
  have hPu := IsClopen.eq_univ ⟨hPc, hPo⟩ hP
  obtain ⟨ℓ, ⟨hℓ, v, hv, hvℓ⟩, hv₀ℓ⟩ : (v₀ : T) ∈ P := hPu ▸ mem_univ _
  obtain ⟨_, hr⟩ := hR ℓ hℓ v hv hvℓ v₀ v₀.property hv₀ℓ
  exact hr

theorem treeGraph_isAcyclic : (treeGraph T).IsAcyclic := by
  rw [SimpleGraph.isAcyclic_iff_forall_adj_isBridge]
  rintro v w ⟨hvw, ℓ, hℓ, hvℓ, hwℓ⟩
  rw [SimpleGraph.isBridge_iff]
  rintro ⟨p⟩
  have hseg : seg (v : T) w = ℓ := edge_eq_seg_of_two hD hBf hℓ v.property w.property hvℓ hwℓ hvw
  set O := seg (v : T) w \ {(v : T), (w : T)}
  have hO : (O ∩ vertices T) = ∅ :=
    edge_diff_ends_inter_vertices hD hBf hvw (hseg ▸ hℓ) v.property w.property
  -- along a walk avoiding the edge `vw`, there is a connected set avoiding its open part
  have key : ∀ {x y : vertices T} (q : ((treeGraph T).deleteEdges {s(v, w)}).Walk x y),
      ∃ S : Set T, IsPreconnected S ∧ (x : T) ∈ S ∧ (y : T) ∈ S ∧ S ∩ O = ∅ := by
    intro x y q
    induction q with
    | nil =>
      rename_i x
      refine ⟨{(x : T)}, isPreconnected_singleton, rfl, rfl, ?_⟩
      ext z; simp only [mem_inter_iff, mem_singleton_iff, mem_empty_iff_false, iff_false,
        not_and]
      rintro rfl hzO
      have : (x : T) ∈ O ∩ vertices T := ⟨hzO, x.property⟩
      rw [hO] at this; exact this
    | cons h q ih =>
      rename_i a b c
      obtain ⟨S, hS, hbS, hcS, hSO⟩ := ih
      rw [SimpleGraph.deleteEdges_adj] at h
      obtain ⟨⟨hab, ℓ', hℓ', haℓ', hbℓ'⟩, hnot⟩ := h
      have hℓ'eq : seg (a : T) b = ℓ' :=
        edge_eq_seg_of_two hD hBf hℓ' a.property b.property haℓ' hbℓ' hab
      have hne : ℓ' ≠ ℓ := by
        intro e
        apply hnot
        rw [mem_singleton_iff]
        have hav : (a : T) ∈ ℓ ∩ vertices T := ⟨e ▸ haℓ', a.property⟩
        have hbv : (b : T) ∈ ℓ ∩ vertices T := ⟨e ▸ hbℓ', b.property⟩
        obtain ⟨a', b', -, hab', hV⟩ := edge_isArc hD hBf hℓ
        have hv' : (v : T) ∈ ℓ ∩ vertices T := ⟨hvℓ, v.property⟩
        have hw' : (w : T) ∈ ℓ ∩ vertices T := ⟨hwℓ, w.property⟩
        rw [hV] at hav hbv hv' hw'
        have hav' : a = v ∨ a = w := by
          rcases hav with h1 | h1 <;> rcases hv' with h2 | h2 <;> rcases hw' with h3 | h3 <;>
            first
            | (left; exact Subtype.ext (h1.trans h2.symm))
            | (right; exact Subtype.ext (h1.trans h3.symm))
            | (exfalso; exact hvw (h2.trans h3.symm))
        have hbv' : b = v ∨ b = w := by
          rcases hbv with h1 | h1 <;> rcases hv' with h2 | h2 <;> rcases hw' with h3 | h3 <;>
            first
            | (left; exact Subtype.ext (h1.trans h2.symm))
            | (right; exact Subtype.ext (h1.trans h3.symm))
            | (exfalso; exact hvw (h2.trans h3.symm))
        rcases hav' with rfl | rfl <;> rcases hbv' with rfl | rfl
        · exact (hab rfl).elim
        · rfl
        · exact Sym2.eq_swap
        · exact (hab rfl).elim
      refine ⟨ℓ' ∪ S, IsPreconnected.union (b : T) hbℓ' hbS ?_ hS, Or.inl haℓ', Or.inr hcS, ?_⟩
      · rw [← hℓ'eq]; exact (isConnected_seg _ _).isPreconnected
      · ext z; simp only [mem_inter_iff, mem_union, mem_empty_iff_false, iff_false, not_and]
        rintro (hz | hz) hzO
        · have hzV := edge_inter_subset hD hBf hℓ' hℓ hne ⟨hz, hseg ▸ hzO.1⟩
          have : z ∈ O ∩ vertices T := ⟨hzO, hzV⟩
          rw [hO] at this; exact this
        · have : z ∈ S ∩ O := ⟨hz, hzO⟩
          rw [hSO] at this; exact this
  obtain ⟨S, hS, hvS, hwS, hSO⟩ := key p
  have hsub := seg_subset hD hS hvS hwS
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hvw).exists_param
  have hmid : g (1 / 2) ∈ O := by
    change g (1 / 2) ∈ seg (v : T) w \ {(v : T), (w : T)}
    rw [seg_diff_ends_eq hg hgim hg0 hg1]; exact ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩
  have : g (1 / 2) ∈ S ∩ O := ⟨hsub hmid.1, hmid⟩
  rw [hSO] at this; exact this

/-- **The number of edges is `|V| - 1`.** -/
theorem ncard_edges_add_one (hBo : ∀ p : T, IsBranchPoint p → order p ≠ ⊤) :
    {ℓ : Set T | IsEdge ℓ}.ncard + 1 = (vertices T).ncard := by
  have hVf := vertices_finite hD hBf hBo
  have : Finite (vertices T) := hVf.to_subtype
  have hne : Nonempty (vertices T) := by
    obtain ⟨y⟩ := (inferInstance : Nonempty T)
    obtain ⟨ℓ, hℓ, -⟩ : y ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
      rw [sUnion_edges hD hBf hBo]; exact mem_univ y
    obtain ⟨a, b, -, -, hV⟩ := edge_isArc hD hBf hℓ
    have : a ∈ ℓ ∩ vertices T := by rw [hV]; exact Or.inl rfl
    exact ⟨⟨a, this.2⟩⟩
  have htree : (treeGraph T).IsTree :=
    ⟨⟨treeGraph_preconnected hD hBf hBo⟩, treeGraph_isAcyclic hD hBf⟩
  have hcard := (SimpleGraph.isTree_iff_connected_and_card.1 htree).2
  rw [Nat.card_coe_set_eq, Nat.card_coe_set_eq] at hcard
  rw [← hcard]
  congr 1
  -- edges of the graph correspond to edges of the tree
  have hends : ∀ ℓ ∈ {ℓ : Set T | IsEdge ℓ}, ∃ e : Sym2 (vertices T),
      ∃ a b : vertices T, e = s(a, b) ∧ (a : T) ≠ b ∧ seg (a : T) b = ℓ := by
    intro ℓ hℓ
    obtain ⟨a, b, hab, he, hV⟩ := edge_isArc hD hBf hℓ
    have ha : a ∈ ℓ ∩ vertices T := by rw [hV]; exact Or.inl rfl
    have hb : b ∈ ℓ ∩ vertices T := by rw [hV]; exact Or.inr rfl
    exact ⟨s(⟨a, ha.2⟩, ⟨b, hb.2⟩), ⟨a, ha.2⟩, ⟨b, hb.2⟩, rfl, hab, he⟩
  have : Nonempty (Sym2 (vertices T)) := ⟨s(hne.some, hne.some)⟩
  choose! ψ hψ using hends
  have hinj : InjOn ψ {ℓ : Set T | IsEdge ℓ} := by
    intro ℓ hℓ ℓ' hℓ' he
    obtain ⟨a, b, h1, hab, rfl⟩ := hψ ℓ hℓ
    obtain ⟨a', b', h2, hab', rfl⟩ := hψ _ hℓ'
    rw [h1, h2, Sym2.eq_iff] at he
    rcases he with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact seg_symm hD _ _
  have himg : ψ '' {ℓ : Set T | IsEdge ℓ} = (treeGraph T).edgeSet := by
    apply Subset.antisymm
    · rintro _ ⟨ℓ, hℓ, rfl⟩
      obtain ⟨a, b, h1, hab, hseg⟩ := hψ ℓ hℓ
      rw [h1, SimpleGraph.mem_edgeSet]
      exact ⟨hab, ℓ, hℓ, hseg ▸ left_mem_seg _ _, hseg ▸ right_mem_seg hD _ _⟩
    · intro e he
      induction e using Sym2.ind with
      | _ x y =>
        rw [SimpleGraph.mem_edgeSet] at he
        obtain ⟨hxy, ℓ, hℓ, hxℓ, hyℓ⟩ := he
        refine ⟨ℓ, hℓ, ?_⟩
        obtain ⟨a, b, h1, hab, hseg⟩ := hψ ℓ hℓ
        rw [h1]
        have hxy' := edge_eq_seg_of_two hD hBf hℓ x.property y.property hxℓ hyℓ hxy
        obtain ⟨a₀, b₀, -, -, hV⟩ := edge_isArc hD hBf hℓ
        have hx : (x : T) ∈ ℓ ∩ vertices T := ⟨hxℓ, x.property⟩
        have hy : (y : T) ∈ ℓ ∩ vertices T := ⟨hyℓ, y.property⟩
        have ha : (a : T) ∈ ℓ ∩ vertices T := ⟨hseg ▸ left_mem_seg _ _, a.property⟩
        have hb : (b : T) ∈ ℓ ∩ vertices T := ⟨hseg ▸ right_mem_seg hD _ _, b.property⟩
        rw [hV] at hx hy ha hb
        rw [Sym2.eq_iff]
        rcases hx with hx | hx <;> rcases hy with hy | hy <;> rcases ha with ha | ha <;>
          rcases hb with hb | hb <;>
          first
          | (exfalso; exact hxy (hx.trans hy.symm))
          | (exfalso; exact hab (ha.trans hb.symm))
          | (left; exact ⟨Subtype.ext (ha.trans hx.symm), Subtype.ext (hb.trans hy.symm)⟩)
          | (right; exact ⟨Subtype.ext (ha.trans hy.symm), Subtype.ext (hb.trans hx.symm)⟩)
  rw [← himg, hinj.ncard_image]

end Finite

end TopologyByExample.DoubleMidset

end
end _Consolidated_014

-- Source: DoubleMidset/Extrema.lean
section _Consolidated_015

/-!
# Protected signs, local extrema and the grid lemma (Lemmas 2.2, 2.8, 2.9)

* **Lemma 2.2** (`lemma_2_2_a`, `lemma_2_2_b`, `three_le_encard_of_sets`): strict signs of
  `f_{a,b}` survive small moves of the sites; disjointly placed connected sets on which `f_{a,b}`
  changes sign force as many zeros.
* **Lemma 2.8** (`lemma_2_8_i`, `lemma_2_8_ii`, `lemma_2_8_iii`): for a function on an open
  interval, the values at local extrema form a countable set; the local extrema form a meagre set
  if the function is constant on no subinterval; a point that is not a local extremum has larger
  and smaller values arbitrarily close.
* **Lemma 2.9** (`lemma_2_9`, the grid lemma).

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Extrema.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; unused bound names prefixed with `_`;
long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

section Signs

variable {X : Type u} [MetricSpace X]

/-- **Lemma 2.2 (a)**: a strict sign of `f_{a,b}` at a test point `t` survives moving the sites by
less than `|f_{a,b}(t)|` in total. -/
theorem lemma_2_2_a {a b a' b' t : X} (h : dist a a' + dist b b' < |sgnf a b t|) :
    (0 < sgnf a b t → 0 < sgnf a' b' t) ∧ (sgnf a b t < 0 → sgnf a' b' t < 0) := by
  have h1 := sgnf_lipschitz_left a a' b t
  have h2 := sgnf_lipschitz_right a' b b' t
  rw [abs_le] at h1 h2
  constructor
  · intro hp; rw [abs_of_pos hp] at h; linarith [h1.1, h2.1]
  · intro hn; rw [abs_of_neg hn] at h; linarith [h1.2, h2.2]

/-- **Lemma 2.2 (b)**: if `A₁, …, A_k` are connected sets, each containing points where
`f_{a,b} < 0` and where `f_{a,b} > 0`, and no point of `M(a, b)` lies in two of them, then
`|M(a, b)| ≥ k`. -/
theorem lemma_2_2_b {a b : X} {k : ℕ} (A : Fin k → Set X) (hA : ∀ i, IsPreconnected (A i))
    (hneg : ∀ i, ∃ y ∈ A i, sgnf a b y < 0) (hpos : ∀ i, ∃ y ∈ A i, 0 < sgnf a b y)
    (hdisj : ∀ i j, i ≠ j → Disjoint (A i ∩ midset a b) (A j ∩ midset a b)) :
    (k : ℕ∞) ≤ (midset a b).encard := by
  have hz : ∀ i, ∃ z ∈ A i, z ∈ midset a b := by
    intro i
    obtain ⟨y, hy, hyn⟩ := hneg i
    obtain ⟨w, hw, hwp⟩ := hpos i
    obtain ⟨z, hz, hz0⟩ := (hA i).intermediate_value hy hw (continuous_sgnf a b).continuousOn
      ⟨hyn.le, hwp.le⟩
    exact ⟨z, hz, sgnf_eq_zero_iff.1 hz0⟩
  choose z hzA hzM using hz
  have hinj : Injective z := fun i j h => by
    by_contra hij
    exact disjoint_left.1 (hdisj i j hij) ⟨hzA i, hzM i⟩ (h ▸ ⟨hzA j, hzM j⟩)
  calc (k : ℕ∞) = (range z).encard := by
        rw [← image_univ, hinj.encard_image, encard_univ, ENat.card_eq_coe_fintype_card,
          Fintype.card_fin]
    _ ≤ _ := encard_le_encard (by rintro _ ⟨i, rfl⟩; exact hzM i)

/-- Three connected sets as in Lemma 2.2 (b) give three zeros. -/
theorem three_le_encard_of_sets {a b : X} {A₁ A₂ A₃ : Set X} (h₁ : IsPreconnected A₁)
    (h₂ : IsPreconnected A₂) (h₃ : IsPreconnected A₃)
    (hn₁ : ∃ y ∈ A₁, sgnf a b y < 0) (hp₁ : ∃ y ∈ A₁, 0 < sgnf a b y)
    (hn₂ : ∃ y ∈ A₂, sgnf a b y < 0) (hp₂ : ∃ y ∈ A₂, 0 < sgnf a b y)
    (hn₃ : ∃ y ∈ A₃, sgnf a b y < 0) (hp₃ : ∃ y ∈ A₃, 0 < sgnf a b y)
    (d₁₂ : Disjoint (A₁ ∩ midset a b) (A₂ ∩ midset a b))
    (d₁₃ : Disjoint (A₁ ∩ midset a b) (A₃ ∩ midset a b))
    (d₂₃ : Disjoint (A₂ ∩ midset a b) (A₃ ∩ midset a b)) : 3 ≤ (midset a b).encard := by
  have := lemma_2_2_b (k := 3) ![A₁, A₂, A₃] (fun i => by fin_cases i <;> assumption)
    (fun i => by fin_cases i <;> assumption) (fun i => by fin_cases i <;> assumption)
    (fun i j hij => by
      fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | assumption |
        exact Disjoint.symm (by assumption))
  exact_mod_cast this

/-- Three zeros contradict `|M| ≤ 2`. -/
theorem false_of_three {a b : X} (hab : a ≠ b) (h2 : MidsetsAtMostTwo X)
    (h : 3 ≤ (midset a b).encard) : False :=
  absurd (h.trans (h2 a b hab)) (by decide)

end Signs

section Extrema

variable {g : ℝ → ℝ} {α β : ℝ}

/-- **Lemma 2.8 (i)**: the values of `g` at its local extrema form a countable set. -/
theorem lemma_2_8_i (g : ℝ → ℝ) : (g '' {s | IsLocalExtr g s}).Countable := by
  have key : g '' {s | IsLocalExtr g s} ⊆
      ⋃ q : ℚ × ℚ, {sSup (g '' Icc (q.1 : ℝ) q.2), sInf (g '' Icc (q.1 : ℝ) q.2)} := by
    rintro _ ⟨s, hs, rfl⟩
    rcases hs with hs | hs
    · obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
      obtain ⟨q₁, hq₁⟩ := exists_rat_btwn (show s - ε < s by linarith)
      obtain ⟨q₂, hq₂⟩ := exists_rat_btwn (show s < s + ε by linarith)
      refine mem_iUnion.2 ⟨(q₁, q₂), Or.inr ?_⟩
      have hsI : s ∈ Icc (q₁ : ℝ) q₂ := ⟨hq₁.2.le, hq₂.1.le⟩
      have hl : IsLeast (g '' Icc (q₁ : ℝ) q₂) (g s) := by
        refine ⟨⟨s, hsI, rfl⟩, ?_⟩
        rintro _ ⟨y, hy, rfl⟩
        exact hball (show y ∈ ball s ε by
          rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hy.1, hy.2])
      exact hl.csInf_eq.symm
    · obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
      obtain ⟨q₁, hq₁⟩ := exists_rat_btwn (show s - ε < s by linarith)
      obtain ⟨q₂, hq₂⟩ := exists_rat_btwn (show s < s + ε by linarith)
      refine mem_iUnion.2 ⟨(q₁, q₂), Or.inl ?_⟩
      have hsI : s ∈ Icc (q₁ : ℝ) q₂ := ⟨hq₁.2.le, hq₂.1.le⟩
      have hl : IsGreatest (g '' Icc (q₁ : ℝ) q₂) (g s) := by
        refine ⟨⟨s, hsI, rfl⟩, ?_⟩
        rintro _ ⟨y, hy, rfl⟩
        exact hball (show y ∈ ball s ε by
          rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hy.1, hy.2])
      exact hl.csSup_eq.symm
  exact (countable_iUnion fun q => (countable_singleton _).insert _).mono key

/-- **Lemma 2.8 (ii)**: if `g` is continuous on the open interval `(α, β)` and constant on no
nondegenerate subinterval, its local extrema in `(α, β)` form a meagre set. -/
theorem lemma_2_8_ii (hg : ContinuousOn g (Ioo α β))
    (hnc : ∀ c d, c < d → Ioo c d ⊆ Ioo α β → ∃ y ∈ Ioo c d, ∃ z ∈ Ioo c d, g y ≠ g z) :
    IsMeagre {s | s ∈ Ioo α β ∧ IsLocalExtr g s} := by
  -- level sets of the maximum and minimum on rational subintervals of `(α, β)`
  classical
  set v : ℚ × ℚ → Bool → ℝ := fun q b => if b then sSup (g '' Icc (q.1 : ℝ) q.2)
    else sInf (g '' Icc (q.1 : ℝ) q.2)
  set L : ℚ × ℚ → Bool → Set ℝ := fun q b => if Icc (q.1 : ℝ) q.2 ⊆ Ioo α β then
    Icc (q.1 : ℝ) q.2 ∩ g ⁻¹' {v q b} else ∅
  have hnd : ∀ q b, IsMeagre (L q b) := by
    intro q b
    simp only [L]
    split_ifs with h
    · have hc : IsClosed (Icc (q.1 : ℝ) q.2 ∩ g ⁻¹' {v q b}) :=
        (hg.mono h).preimage_isClosed_of_isClosed isClosed_Icc isClosed_singleton
      have hint : interior (Icc (q.1 : ℝ) q.2 ∩ g ⁻¹' {v q b}) = ∅ := by
        by_contra hne
        obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.1 hne
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 isOpen_interior y hy
        have hsub : Ioo (y - ε) (y + ε) ⊆ Icc (q.1 : ℝ) q.2 ∩ g ⁻¹' {v q b} := fun z hz =>
          interior_subset (hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;>
            linarith [hz.1, hz.2]))
        obtain ⟨w, hw, w', hw', hne'⟩ := hnc (y - ε) (y + ε) (by linarith)
          (fun z hz => h (hsub hz).1)
        exact hne' ((hsub hw).2.trans (hsub hw').2.symm)
      exact (hc.isNowhereDense_iff.2 hint).isMeagre
    · exact IsMeagre.empty
  refine (isMeagre_iUnion fun q => isMeagre_iUnion fun b => hnd q b).mono ?_
  rintro s ⟨hsJ, hs⟩
  obtain ⟨r, hr, hrJ⟩ := Metric.isOpen_iff.1 isOpen_Ioo s hsJ
  have hext : ∀ {P : ℝ → Prop}, (∀ᶠ y in 𝓝 s, P y) → ∃ q : ℚ × ℚ, Icc (q.1 : ℝ) q.2 ⊆ Ioo α β ∧
      s ∈ Icc (q.1 : ℝ) q.2 ∧ ∀ y ∈ Icc (q.1 : ℝ) q.2, P y := by
    intro P hP
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hP
    set δ := min ε r
    obtain ⟨q₁, hq₁⟩ := exists_rat_btwn (show s - δ < s by linarith [lt_min hε hr])
    obtain ⟨q₂, hq₂⟩ := exists_rat_btwn (show s < s + δ by linarith [lt_min hε hr])
    have hmem : ∀ y ∈ Icc (q₁ : ℝ) q₂, dist y s < δ := fun y hy => by
      rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hy.1, hy.2]
    exact ⟨(q₁, q₂), fun y hy => hrJ (lt_of_lt_of_le (hmem y hy) (min_le_right _ _)),
      ⟨hq₁.2.le, hq₂.1.le⟩, fun y hy => hball (lt_of_lt_of_le (hmem y hy) (min_le_left _ _))⟩
  rcases hs with hs | hs
  · obtain ⟨q, hqJ, hsq, hq⟩ := hext hs
    refine mem_iUnion.2 ⟨q, mem_iUnion.2 ⟨false, ?_⟩⟩
    simp only [L, v, ite_eq_left hqJ]
    have hl : IsLeast (g '' Icc (q.1 : ℝ) q.2) (g s) :=
      ⟨⟨s, hsq, rfl⟩, by rintro _ ⟨y, hy, rfl⟩; exact hq y hy⟩
    exact ⟨hsq, by simp [hl.csInf_eq]⟩
  · obtain ⟨q, hqJ, hsq, hq⟩ := hext hs
    refine mem_iUnion.2 ⟨q, mem_iUnion.2 ⟨true, ?_⟩⟩
    simp only [L, v, ite_eq_left hqJ]
    have hl : IsGreatest (g '' Icc (q.1 : ℝ) q.2) (g s) :=
      ⟨⟨s, hsq, rfl⟩, by rintro _ ⟨y, hy, rfl⟩; exact hq y hy⟩
    exact ⟨hsq, by simp [hl.csSup_eq]⟩

/-- **Lemma 2.8 (iii)**: if `s` is not a local extremum of `g`, every neighbourhood of `s` contains
points with smaller and with larger values. -/
theorem lemma_2_8_iii {s : ℝ} (hs : ¬ IsLocalExtr g s) {N : Set ℝ} (hN : N ∈ 𝓝 s) :
    ∃ s' ∈ N, ∃ s'' ∈ N, g s' < g s ∧ g s < g s'' := by
  rw [IsLocalExtr, IsExtrFilter, not_or] at hs
  obtain ⟨hmin, hmax⟩ := hs
  have h1 : ∃ᶠ y in 𝓝 s, g y < g s := by
    rw [IsMinFilter, Filter.not_eventually] at hmin
    exact hmin.mono fun y hy => not_le.1 hy
  have h2 : ∃ᶠ y in 𝓝 s, g s < g y := by
    rw [IsMaxFilter, Filter.not_eventually] at hmax
    exact hmax.mono fun y hy => not_le.1 hy
  obtain ⟨s', hs', hs'N⟩ := (h1.and_eventually hN).exists
  obtain ⟨s'', hs'', hs''N⟩ := (h2.and_eventually hN).exists
  exact ⟨s', hs'N, s'', hs''N, hs', hs''⟩

/-- A value in a nondegenerate interval avoiding a countable set (used with Lemma 2.8 (i)). -/
theorem exists_mem_Ioo_notMem {S : Set ℝ} (hS : S.Countable) {a b : ℝ} (hab : a < b) :
    ∃ c ∈ Ioo a b, c ∉ S := by
  obtain ⟨c, hc, hac, hcb⟩ := (hS.dense_compl ℝ).exists_between hab
  exact ⟨c, ⟨hac, hcb⟩, hc⟩


/-- **Lemma 2.9 (grid lemma).** Let `U, V` be nonempty open intervals and `E ⊆ U`, `F ⊆ V`
meagre. Then `G = ((U \ E) × V) ∪ (U × (V \ F))` is connected and dense in `U × V`; consequently
a continuous function on `U × V` without zeros on `G` is either `≥ 0` or `≤ 0` on all of
`U × V`. -/
theorem lemma_2_9 {a b c d : ℝ} (hab : a < b) (hcd : c < d) {E F : Set ℝ} (_hE : E ⊆ Ioo a b)
    (_hF : F ⊆ Ioo c d) (hEm : IsMeagre E) (hFm : IsMeagre F) :
    IsConnected (((Ioo a b \ E) ×ˢ Ioo c d) ∪ (Ioo a b ×ˢ (Ioo c d \ F))) ∧
    Ioo a b ×ˢ Ioo c d ⊆ closure (((Ioo a b \ E) ×ˢ Ioo c d) ∪ (Ioo a b ×ˢ (Ioo c d \ F))) ∧
    ∀ g : ℝ × ℝ → ℝ, ContinuousOn g (Ioo a b ×ˢ Ioo c d) →
      (∀ z ∈ ((Ioo a b \ E) ×ˢ Ioo c d) ∪ (Ioo a b ×ˢ (Ioo c d \ F)), g z ≠ 0) →
      (∀ z ∈ Ioo a b ×ˢ Ioo c d, 0 ≤ g z) ∨ (∀ z ∈ Ioo a b ×ˢ Ioo c d, g z ≤ 0) := by
  set U := Ioo a b
  set V := Ioo c d
  set G := ((U \ E) ×ˢ V) ∪ (U ×ˢ (V \ F))
  have hEd : Dense Eᶜ := dense_of_mem_residual hEm
  have hFd : Dense Fᶜ := dense_of_mem_residual hFm
  have hUE : U ⊆ closure (U \ E) := by
    rw [sdiff_eq]; exact hEd.open_subset_closure_inter isOpen_Ioo
  have hVF : V ⊆ closure (V \ F) := by
    rw [sdiff_eq]; exact hFd.open_subset_closure_inter isOpen_Ioo
  obtain ⟨a₀, ha₀⟩ : (U \ E).Nonempty := by
    rw [sdiff_eq]; exact hEd.inter_open_nonempty U isOpen_Ioo (nonempty_Ioo.2 hab)
  obtain ⟨c₀, hc₀⟩ : (V \ F).Nonempty := by
    rw [sdiff_eq]; exact hFd.inter_open_nonempty V isOpen_Ioo (nonempty_Ioo.2 hcd)
  have hGpc : IsPreconnected G := by
    refine isPreconnected_of_forall (a₀, c₀) fun z hz => ?_
    rcases hz with ⟨hu, hv⟩ | ⟨hu, hv⟩
    · refine ⟨({z.1} ×ˢ V) ∪ (U ×ˢ {c₀}), ?_, Or.inr ⟨ha₀.1, rfl⟩,
        Or.inl ⟨rfl, hv⟩, ?_⟩
      · rintro w (⟨hw1, hw2⟩ | ⟨hw1, hw2⟩)
        · exact Or.inl ⟨(mem_singleton_iff.1 hw1) ▸ hu, hw2⟩
        · exact Or.inr ⟨hw1, (mem_singleton_iff.1 hw2) ▸ hc₀⟩
      · exact IsPreconnected.union (z.1, c₀) ⟨rfl, hc₀.1⟩ ⟨hu.1, rfl⟩
          (isPreconnected_singleton.prod isPreconnected_Ioo)
          (isPreconnected_Ioo.prod isPreconnected_singleton)
    · refine ⟨(U ×ˢ {z.2}) ∪ ({a₀} ×ˢ V), ?_, Or.inr ⟨rfl, hc₀.1⟩,
        Or.inl ⟨hu, rfl⟩, ?_⟩
      · rintro w (⟨hw1, hw2⟩ | ⟨hw1, hw2⟩)
        · exact Or.inr ⟨hw1, (mem_singleton_iff.1 hw2) ▸ hv⟩
        · exact Or.inl ⟨(mem_singleton_iff.1 hw1) ▸ ha₀, hw2⟩
      · exact IsPreconnected.union (a₀, z.2) ⟨ha₀.1, rfl⟩ ⟨rfl, hv.1⟩
          (isPreconnected_Ioo.prod isPreconnected_singleton)
          (isPreconnected_singleton.prod isPreconnected_Ioo)
  have hdense : U ×ˢ V ⊆ closure G := by
    intro z hz
    have : z ∈ closure ((U \ E) ×ˢ V) := by
      rw [closure_prod_eq]; exact ⟨hUE hz.1, subset_closure hz.2⟩
    exact closure_mono subset_union_left this
  refine ⟨⟨⟨(a₀, c₀), Or.inl ⟨ha₀, hc₀.1⟩⟩, hGpc⟩, hdense, fun g hg hg0 => ?_⟩
  have hGsub : G ⊆ U ×ˢ V := by
    rintro z (⟨hu, hv⟩ | ⟨hu, hv⟩)
    · exact ⟨hu.1, hv⟩
    · exact ⟨hu, hv.1⟩
  -- constant sign on `G`
  have hsign : (∀ z ∈ G, 0 < g z) ∨ (∀ z ∈ G, g z < 0) := by
    by_contra h
    push Not at h
    obtain ⟨⟨z₁, hz₁, h₁⟩, ⟨z₂, hz₂, h₂⟩⟩ := h
    obtain ⟨w, hw, hw0⟩ := hGpc.intermediate_value hz₁ hz₂ (hg.mono hGsub)
      ⟨h₁, h₂⟩
    exact hg0 w hw hw0
  have hopen : IsOpen (U ×ˢ V) := isOpen_Ioo.prod isOpen_Ioo
  rcases hsign with h | h
  · left
    intro z hz
    by_contra hneg; push Not at hneg
    have hca := (hg z hz).continuousAt (hopen.mem_nhds hz)
    have hN : {w | g w < 0} ∈ 𝓝 z := hca.preimage_mem_nhds (Iio_mem_nhds hneg)
    obtain ⟨w, hwN, hwG⟩ := mem_closure_iff_nhds.1 (hdense hz) _ hN
    exact absurd (h w hwG) (not_lt.2 hwN.le)
  · right
    intro z hz
    by_contra hpos; push Not at hpos
    have hca := (hg z hz).continuousAt (hopen.mem_nhds hz)
    have hN : {w | 0 < g w} ∈ 𝓝 z := hca.preimage_mem_nhds (Ioi_mem_nhds hpos)
    obtain ⟨w, hwN, hwG⟩ := mem_closure_iff_nhds.1 (hdense hz) _ hN
    exact absurd (h w hwG) (not_lt.2 hwN.le)

end Extrema

end TopologyByExample.DoubleMidset

end
end _Consolidated_015
